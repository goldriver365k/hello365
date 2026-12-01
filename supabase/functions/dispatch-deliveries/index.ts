/**
 * dispatch-deliveries — invoked every 5 minutes by Supabase Cron (see supabase/cron.sql.example).
 * 1) claims due schedules (SKIP LOCKED), checks subscription / usage limit / consent / channel,
 *    selects a card and enqueues ONE delivery per (schedule, scheduled time) — idempotency key prevents duplicates.
 * 2) processes the queue: sends via the channel provider with limited retries and exponential backoff.
 * Requires header `Authorization: Bearer <CRON_SECRET>`.
 */
import { adminClient, env, json, SITE_URL, SUPABASE_URL } from '../_shared/env.ts';
import { computeNextRun, deliveryKey, zonedParts, type ScheduleRule } from '../_shared/schedule.ts';
import { hashString, selectCard, type SelectableCard } from '../_shared/cardSelection.ts';
import { sendEmail } from '../_shared/email.ts';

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

async function enqueue(now: Date) {
  const stats = { initialized: 0, enqueued: 0, skipped: 0, ended: 0 };
  const enabled = await setting<string[]>('enabled_channels', ['email']);
  const pausedChannels = await setting<string[]>('paused_channels', []);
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
      const { data: active } = await db.rpc('has_active_membership', { uid: s.user_id });
      if (!active) { await skip('subscription inactive', true); continue; }
      if (!enabled.includes(s.channel) || pausedChannels.includes(s.channel)) { await skip(`channel ${s.channel} not enabled`); continue; }

      // usage limit
      const period = now.toISOString().slice(0, 7);
      const [{ data: usage }, { data: m }] = await Promise.all([
        db.from('usage_records').select('sent_count').eq('user_id', s.user_id).eq('period', period),
        db.from('memberships').select('plan:plans(monthly_send_limit)').eq('user_id', s.user_id).single(),
      ]);
      const used = (usage ?? []).reduce((n, r) => n + r.sent_count, 0);
      const limit = (m?.plan as { monthly_send_limit?: number } | null)?.monthly_send_limit ?? 0;
      if (used >= limit) { await skip('monthly send limit reached'); continue; }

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
      if (!next) stats.ended++;
      await advance();
    } catch (e) {
      console.error('schedule', s.id, e);
      await finish({}); // unlock; will retry next run
    }
  }
  return stats;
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
      let to: string | null = null;
      let manageUrl = `${SITE_URL}/${item.language}/my/?tab=receive`;
      if (item.recipient_id) {
        const { data: r } = await db.from('recipients').select('email, consent_status, consent_token').eq('id', item.recipient_id).single();
        if (r?.consent_status !== 'granted') throw Object.assign(new Error('consent revoked before send'), { final: true });
        to = r.email;
        manageUrl = `${SITE_URL}/${item.language}/consent/${r.consent_token}/`;
      } else {
        const { data: u } = await db.auth.admin.getUserById(item.user_id);
        to = u.user?.email ?? null;
      }
      if (!to) throw Object.assign(new Error('no address'), { final: true });
      if (item.channel !== 'email') throw Object.assign(new Error(`channel ${item.channel} not implemented`), { final: true });

      const t = catalog!.text.get(`${item.card_id}:${item.language}`) ?? { title: 'HelloCard365', body: '' };
      const res = await sendEmail({
        to, lang: item.language === 'ko' ? 'ko' : 'en', title: t.title, body: t.body,
        imageUrl: `${SUPABASE_URL}/storage/v1/object/public/card-composites/${item.language}/${item.card_id}.png`,
        cardUrl: `${SITE_URL}/${item.language}/card/${item.card_id}/?utm_source=email&utm_medium=scheduled`,
        senderName: sched?.kind === 'recipient' ? sched.sender_name : null, manageUrl, idempotencyKey: item.idempotency_key,
      });
      if (!res.ok) throw Object.assign(new Error(res.error), { final: !res.retryable });

      await db.from('delivery_queue').update({ status: 'sent', attempts, provider_message_id: res.id, last_error: null }).eq('id', id);
      await db.from('delivery_history').insert({
        queue_id: id, schedule_id: item.schedule_id, user_id: item.user_id, recipient_id: item.recipient_id,
        channel: item.channel, card_id: item.card_id, status: 'accepted', provider_message_id: res.id,
      });
      await db.rpc('increment_usage', { uid: item.user_id, ch: item.channel, cost: Number(env('EMAIL_COST_KRW', '1')) });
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
