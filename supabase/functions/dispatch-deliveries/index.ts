/**
 * dispatch-deliveries — invoked every 5 minutes by Supabase Cron (see supabase/cron.sql.example).
 * FREE SERVICE: members use automatic delivery for free within admin-configured limits (system_settings.free_limits).
 * 1) claims due schedules (SKIP LOCKED), checks feature flags / global caps / consent / channel,
 *    selects a card and enqueues ONE delivery per (schedule, scheduled time) — idempotency key prevents duplicates.
 * 2) processes the queue: sends via the channel provider with limited retries and exponential backoff.
 * Requires header `Authorization: Bearer <CRON_SECRET>`.
 */
import { adminClient, env, json, SITE_URL, SUPABASE_URL } from '../_shared/env.ts';
import { computeNextRun, deliveryKey, zonedParts, type ScheduleRule } from '../_shared/schedule.ts';
import { hashString, selectCard, type SelectableCard } from '../_shared/cardSelection.ts';
import { sendEmail } from '../_shared/email.ts';
import { DELIVERY, toDLang } from '../_shared/i18n.ts';
import { sendTelegramCard } from '../_shared/telegram.ts';
import { sendPush } from '../_shared/push.ts';

interface FreeLimits { global_daily_sends: number; global_monthly_sends: number; daily_cost_cap_krw: number; monthly_cost_cap_krw: number; channel_daily: Record<string, number> }
const COST_KRW: Record<string, number> = { email: Number(env('EMAIL_COST_KRW', '1')), telegram: 0, push: 0 };

const STALE_MS = 6 * 3600_000; // runs missed by >6h (outage) are skipped, not sent late
const db = adminClient();

async function setting<T>(key: string, fallback: T): Promise<T> {
  const { data } = await db.from('system_settings').select('value').eq('key', key).maybeSingle();
  return (data?.value as T) ?? fallback;
}

async function loadCatalog(): Promise<{ cards: SelectableCard[]; text: Map<string, { title: string; body: string }> }> {
  const { data: cards } = await db.from('greeting_cards').select('id, category_id, weekday, occasion').eq('is_public', true);
  const { data: tr } = await db.from('card_translations').select('card_id, language, title, body');
  const langs = new Map<string, string[]>();
  const text = new Map<string, { title: string; body: string }>();
  for (const t of tr ?? []) {
    langs.set(t.card_id, [...(langs.get(t.card_id) ?? []), t.language]);
    text.set(`${t.card_id}:${t.language}`, { title: t.title, body: t.body });
  }
  return {
    cards: (cards ?? []).map((c) => ({ id: c.id, category: c.category_id, weekday: c.weekday ?? undefined, occasion: c.occasion, languages: langs.get(c.id) ?? [] })),
    text,
  };
}

/** Global free-service caps (daily/monthly sends and cost, per-channel daily) so costs never exceed the budget. */
class Budget {
  reason = '';
  private constructor(private l: FreeLimits, private day: number, private month: number, private dayCost: number, private monthCost: number, private byChannel: Record<string, number>) {}
  static async load(now: Date) {
    const l = await setting<FreeLimits>('free_limits', { global_daily_sends: 500, global_monthly_sends: 10000, daily_cost_cap_krw: 5000, monthly_cost_cap_krw: 100000, channel_daily: {} });
    const dayStart = new Date(now.getTime() - 86400000).toISOString();
    const monthStart = new Date(Date.UTC(now.getUTCFullYear(), now.getUTCMonth(), 1)).toISOString();
    const [{ data: d }, { data: m }] = await Promise.all([
      db.from('delivery_queue').select('channel').gte('created_at', dayStart).neq('status', 'skipped'),
      db.from('delivery_queue').select('channel').gte('created_at', monthStart).neq('status', 'skipped'),
    ]);
    const byChannel: Record<string, number> = {};
    let dayCost = 0, monthCost = 0;
    for (const r of d ?? []) { byChannel[r.channel] = (byChannel[r.channel] ?? 0) + 1; dayCost += COST_KRW[r.channel] ?? 0; }
    for (const r of m ?? []) monthCost += COST_KRW[r.channel] ?? 0;
    return new Budget(l, d?.length ?? 0, m?.length ?? 0, dayCost, monthCost, byChannel);
  }
  blocked(ch: string) {
    const c = COST_KRW[ch] ?? 0;
    if (this.day >= this.l.global_daily_sends) this.reason = 'global daily sends';
    else if (this.month >= this.l.global_monthly_sends) this.reason = 'global monthly sends';
    else if (this.dayCost + c > this.l.daily_cost_cap_krw) this.reason = 'daily cost cap';
    else if (this.monthCost + c > this.l.monthly_cost_cap_krw) this.reason = 'monthly cost cap';
    else if ((this.byChannel[ch] ?? 0) >= (this.l.channel_daily?.[ch] ?? Infinity)) this.reason = `${ch} daily cap`;
    else return false;
    return true;
  }
  count(ch: string) { this.day++; this.month++; this.dayCost += COST_KRW[ch] ?? 0; this.monthCost += COST_KRW[ch] ?? 0; this.byChannel[ch] = (this.byChannel[ch] ?? 0) + 1; }
}

async function enqueue(now: Date) {
  const stats = { initialized: 0, enqueued: 0, skipped: 0, ended: 0 };
  const enabled = await setting<string[]>('enabled_channels', ['email']);
  const pausedChannels = await setting<string[]>('paused_channels', []);
  const features = await setting<Record<string, boolean>>('features', {});
  const budget = await Budget.load(now);
  const { data: due, error } = await db.rpc('claim_due_schedules', { batch: 200 });
  if (error) throw error;
  if (!due?.length) return stats;
  const catalog = await loadCatalog();

  for (const s of due) {
    const rule: ScheduleRule = { frequency: s.frequency, days_of_week: s.days_of_week, send_time: s.send_time, timezone: s.timezone, once_date: s.once_date, day_of_month: s.day_of_month };
    const finish = async (patch: Record<string, unknown>) => db.from('sending_schedules').update({ ...patch, locked_until: null }).eq('id', s.id);
    let next: Date | null;
    try {
      // First run after (re)activation: just compute the next send time.
      if (!s.next_run_at) {
        next = computeNextRun(rule, now);
        await finish(next ? { next_run_at: next.toISOString() } : { status: 'ended' });
        stats.initialized++;
        continue;
      }
      const scheduledFor = new Date(s.next_run_at);
      next = computeNextRun(rule, now); // due rows have scheduledFor <= now; missed extra occurrences are not replayed
      const advance = () => finish(next ? { next_run_at: next.toISOString(), last_run_at: now.toISOString() } : { status: 'ended', last_run_at: now.toISOString() });

      const skip = async (reason: string, pause = false) => {
        stats.skipped++;
        await db.from('delivery_history').insert({ schedule_id: s.id, user_id: s.user_id, recipient_id: s.recipient_id, channel: s.channel, card_id: '-', status: 'skipped', error_message: reason });
        if (pause) await finish({ status: 'paused' });
        else await advance();
      };

      if (now.getTime() - scheduledFor.getTime() > STALE_MS) { await skip('missed: scheduler outage'); continue; }
      const feature = s.kind === 'self' ? 'auto_receive' : 'auto_send';
      if (features[feature] !== true) { await skip(`${feature} disabled`); continue; }
      if (!enabled.includes(s.channel) || pausedChannels.includes(s.channel)) { await skip(`channel ${s.channel} not enabled`); continue; }
      if (budget.blocked(s.channel)) { await skip(`free delivery cap reached: ${budget.reason}`); continue; }
      if (s.start_date && s.start_date > scheduledFor.toISOString().slice(0, 10)) { await advance(); continue; }
      if (s.end_date && s.end_date < scheduledFor.toISOString().slice(0, 10)) { await finish({ status: 'ended' }); continue; }

      let language = s.language;
      let localTz = s.timezone;
      if (s.kind === 'recipient') {
        const { data: r } = await db.from('recipients').select('consent_status, language, timezone').eq('id', s.recipient_id).single();
        if (!r || r.consent_status !== 'granted') { await skip('recipient consent missing'); continue; }
        language = r.language;
        localTz = r.timezone;
      }

      const key = deliveryKey(s.id, scheduledFor);
      const { data: history } = await db.from('delivery_history').select('card_id, sent_at')
        .eq('schedule_id', s.id).gte('sent_at', new Date(now.getTime() - 60 * 86400000).toISOString());
      let favoriteIds: string[] = [];
      if (s.card_mode === 'favorites') {
        const { data: f } = await db.from('favorites').select('card_id').eq('user_id', s.user_id);
        favoriteIds = (f ?? []).map((x) => x.card_id);
      }
      const cardId = selectCard({
        cards: catalog.cards, categories: s.categories, language, cardMode: s.card_mode, fixedCardId: s.fixed_card_id, favoriteIds,
        history: history ?? [], now, localWeekday: zonedParts(scheduledFor, localTz).wd, seed: hashString(key),
      });
      if (!cardId) { await skip('no card available for language'); continue; }

      const { error: qErr } = await db.from('delivery_queue').insert({
        idempotency_key: key, schedule_id: s.id, user_id: s.user_id, recipient_id: s.recipient_id, channel: s.channel,
        card_id: cardId, language, scheduled_for: scheduledFor.toISOString(),
      });
      if (qErr && qErr.code !== '23505') throw qErr; // 23505 = already enqueued (duplicate prevented)
      stats.enqueued++;
      budget.count(s.channel);
      if (!next) stats.ended++;
      await advance();
    } catch (e) {
      console.error('schedule', s.id, e);
      await finish({}); // unlock; will retry next run
    }
  }
  return stats;
}

// Finished card images are uploaded by the admin page (card-composites bucket). If one is missing the message still
// goes out — text plus a button to the card page — instead of showing a broken image.
const compositeCache = new Map<string, string | null>();
async function compositeUrl(lang: string, cardId: string): Promise<string | null> {
  const url = `${SUPABASE_URL}/storage/v1/object/public/card-composites/${lang}/${cardId}.png`;
  if (!compositeCache.has(url)) {
    let ok = false;
    try { ok = (await fetch(url, { method: 'HEAD' })).ok; } catch { /* treat as missing */ }
    compositeCache.set(url, ok ? url : null);
  }
  return compositeCache.get(url)!;
}

async function processQueue(now: Date) {
  const stats = { sent: 0, failed: 0, retried: 0 };
  const maxAttempts = Number(await setting<number>('max_attempts', 3));
  const { data: pending } = await db.from('delivery_queue').select('id').eq('status', 'pending').lte('next_attempt_at', now.toISOString()).limit(50);
  const catalog = pending?.length ? await loadCatalog() : null;

  for (const { id } of pending ?? []) {
    // claim (compare-and-set) so concurrent runs never send the same item twice
    const { data: item } = await db.from('delivery_queue').update({ status: 'processing' }).eq('id', id).eq('status', 'pending').select('*').maybeSingle();
    if (!item) continue;
    const attempts = item.attempts + 1;
    try {
      const { data: sched } = await db.from('sending_schedules').select('kind, sender_name').eq('id', item.schedule_id).maybeSingle();
      const lang = toDLang(item.language);
      const t = catalog!.text.get(`${item.card_id}:${lang}`) ?? { title: 'HelloCard365', body: '' };
      const imageUrl = await compositeUrl(lang, item.card_id);
      const cardUrl = `${SITE_URL}/${lang}/card/${item.card_id}/?utm_source=${item.channel}&utm_medium=scheduled`;
      const sender = sched?.kind === 'recipient' ? sched.sender_name : null;
      let manageUrl = `${SITE_URL}/${lang}/my/?tab=receive`;
      let recipient: { email: string | null; consent_status: string; consent_token: string; channel_address: Record<string, unknown> } | null = null;
      if (item.recipient_id) {
        const { data: r } = await db.from('recipients').select('email, consent_status, consent_token, channel_address').eq('id', item.recipient_id).single();
        if (r?.consent_status !== 'granted') throw Object.assign(new Error('consent revoked before send'), { final: true });
        recipient = r;
        manageUrl = `${SITE_URL}/${lang}/consent/${r.consent_token}/`;
      }
      const userChannel = async (ch: string) =>
        (await db.from('delivery_channels').select('id, address').eq('user_id', item.user_id).eq('channel', ch).eq('verified', true)).data ?? [];

      let res: { ok: true; id: string } | { ok: false; error: string; retryable: boolean };
      if (item.channel === 'email') {
        const to = recipient ? recipient.email : (await db.auth.admin.getUserById(item.user_id)).data.user?.email ?? null;
        if (!to) throw Object.assign(new Error('no email address'), { final: true });
        res = await sendEmail({ to, lang, title: t.title, body: t.body, imageUrl, cardUrl, senderName: sender, manageUrl, idempotencyKey: item.idempotency_key });
      } else if (item.channel === 'telegram') {
        const chatId = recipient ? recipient.channel_address?.telegram_chat_id : (await userChannel('telegram'))[0]?.address?.chat_id;
        if (!chatId) throw Object.assign(new Error('telegram not connected'), { final: true });
        // Self "daily receive" = a reminder that brings the member to today's card on the site, where they send it on.
        const head = recipient ? '' : `${DELIVERY[lang].subject(null)}\n\n`;
        const caption = `${head}${t.title}\n${t.body}${sender ? `\n${DELIVERY[lang].from(sender)}` : ''}\n\nHelloCard365`;
        res = await sendTelegramCard({ chatId: chatId as string, imageUrl, caption, buttons: [
          { text: DELIVERY[lang].tgMore, url: cardUrl },
          { text: DELIVERY[lang].tgSettings, url: manageUrl },
        ] });
      } else if (item.channel === 'push' && !recipient) {
        const subs = await userChannel('push');
        if (!subs.length) throw Object.assign(new Error('no push subscription'), { final: true });
        let anyOk = false; let lastErr = 'push failed';
        for (const sub of subs) {
          const r = await sendPush(sub.address, { title: DELIVERY[lang].subject(null), body: `${t.title} — ${t.body}`, url: cardUrl, image: imageUrl ?? undefined });
          if (r.ok) anyOk = true; else { lastErr = r.error; if (r.gone) await db.from('delivery_channels').delete().eq('id', sub.id); }
        }
        res = anyOk ? { ok: true, id: 'push' } : { ok: false, error: lastErr, retryable: false };
      } else {
        throw Object.assign(new Error(`channel ${item.channel} not available`), { final: true });
      }
      if (!res.ok) throw Object.assign(new Error(res.error), { final: !res.retryable });

      await db.from('delivery_queue').update({ status: 'sent', attempts, provider_message_id: res.id, last_error: null }).eq('id', id);
      await db.from('delivery_history').insert({
        queue_id: id, schedule_id: item.schedule_id, user_id: item.user_id, recipient_id: item.recipient_id,
        channel: item.channel, card_id: item.card_id, status: 'accepted', provider_message_id: res.id,
      });
      await db.rpc('increment_usage', { uid: item.user_id, ch: item.channel, cost: COST_KRW[item.channel] ?? 0 });
      stats.sent++;
    } catch (e) {
      const final = (e as { final?: boolean }).final || attempts >= maxAttempts;
      const msg = (e as Error).message.slice(0, 500);
      if (final) {
        await db.from('delivery_queue').update({ status: 'failed', attempts, last_error: msg }).eq('id', id);
        await db.from('delivery_history').insert({
          queue_id: id, schedule_id: item.schedule_id, user_id: item.user_id, recipient_id: item.recipient_id,
          channel: item.channel, card_id: item.card_id, status: 'failed', error_message: msg,
        });
        stats.failed++;
      } else {
        const backoff = 5 * 60_000 * 2 ** (attempts - 1);
        await db.from('delivery_queue').update({ status: 'pending', attempts, last_error: msg, next_attempt_at: new Date(Date.now() + backoff).toISOString() }).eq('id', id);
        stats.retried++;
      }
    }
  }
  return stats;
}

Deno.serve(async (req) => {
  const secret = env('CRON_SECRET');
  if (!secret || req.headers.get('Authorization') !== `Bearer ${secret}`) return json({ error: 'unauthorized' }, 401);
  if (env('DELIVERY_ENABLED', 'false') !== 'true') return json({ ok: true, note: 'DELIVERY_ENABLED is not true (test environment) — nothing sent' });
  if ((await setting<boolean>('delivery_paused', false)) === true) return json({ ok: true, note: 'delivery paused by admin' });
  const now = new Date();
  const enq = await enqueue(now);
  const sent = await processQueue(now);
  return json({ ok: true, ...enq, ...sent });
});
