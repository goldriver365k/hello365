import { useEffect, useState, type FormEvent } from 'react';
import { Link, useSearchParams } from 'react-router-dom';
import { useI18n } from '../i18n/I18nProvider';
import { useAuth } from '../lib/auth';
import { useHead } from '../lib/head';
import { supabase, functionsUrl } from '../lib/supabase';
import { CATEGORIES } from '../data/categories';
import { PLANS, PLAN_NAME } from '../data/plans';
import { copyText } from '../lib/share';
import { useToast } from '../components/Toast';

type Tab = 'overview' | 'receive' | 'send' | 'recipients' | 'special' | 'history';
type Channel = 'email' | 'kakao' | 'whatsapp' | 'telegram' | 'messenger' | 'sms' | 'push';
/** Channels with a working, approved server integration. Everything else shows "준비 중". */
export const ACTIVE_CHANNELS: Channel[] = ['email'];
const ALL_CHANNELS: Channel[] = ['email', 'kakao', 'whatsapp', 'telegram', 'messenger', 'sms', 'push'];

interface Recipient {
  id: string; name: string; nickname: string | null; relation: string | null; email: string | null; language: string;
  timezone: string; birthday: string | null; consent_status: 'pending' | 'granted' | 'declined' | 'revoked'; consent_token: string; group_key: string | null;
}
interface Schedule {
  id: string; kind: 'self' | 'recipient'; recipient_id: string | null; channel: Channel; categories: string[]; frequency: string;
  days_of_week: number[]; send_time: string; timezone: string; status: 'draft' | 'active' | 'paused' | 'ended'; next_run_at: string | null; once_date: string | null;
}

const field = 'mt-1 w-full rounded-xl border-2 border-sun-light bg-white px-4 py-3 text-lg focus:border-sun focus:outline-none';
const label = 'block text-lg font-semibold';
const btn = (tone: 'free' | 'receive' | 'send' | 'plain' = 'plain') =>
  `min-h-touch rounded-xl px-5 text-lg font-bold ${tone === 'plain' ? 'border-2 border-ink/30 bg-white' : `bg-${tone} text-white`} disabled:opacity-50`;

export function MyPage() {
  const { t, lang, path } = useI18n();
  const { userId, ready } = useAuth();
  const [params, setParams] = useSearchParams();
  const tab = (params.get('tab') as Tab) || 'overview';
  useHead({ title: t.my.title, lang, path: `/${lang}/my/`, noindex: true });

  if (!ready) return <p className="py-10 text-center text-lg">{t.common.loading}</p>;
  if (!supabase || !userId) {
    const svc = tab === 'send' ? t.services.send : tab === 'receive' ? t.services.receive : null;
    return (
      <div className="mx-auto max-w-lg space-y-5 py-6 text-center">
        <h1 className="text-[30px] font-extrabold">{svc ? svc.title : t.my.title}</h1>
        {svc && <p className="text-lg">{svc.desc}</p>}
        <p className="rounded-2xl bg-white p-5 text-lg shadow-card">{supabase ? t.my.loginNeeded : t.auth.notConfigured}</p>
        <div className="flex justify-center gap-3">
          <Link to={path('login/')} className="flex min-h-touch items-center rounded-xl bg-sun px-6 text-lg font-bold text-white">{t.nav.login}</Link>
          <Link to={path('pricing/')} className="flex min-h-touch items-center rounded-xl border-2 border-sun bg-white px-6 text-lg font-bold">{t.nav.pricing}</Link>
        </div>
      </div>
    );
  }

  const tabs: [Tab, string][] = [
    ['overview', t.my.profile], ['receive', t.my.receive], ['send', t.my.send], ['recipients', t.my.recipients], ['special', t.my.special], ['history', t.my.history],
  ];
  return (
    <div className="space-y-5">
      <h1 className="text-[30px] font-extrabold">{t.my.title}</h1>
      <nav role="tablist" className="flex gap-2 overflow-x-auto pb-1">
        {tabs.map(([k, l]) => (
          <button key={k} role="tab" aria-selected={tab === k} onClick={() => setParams({ tab: k })}
            className={`min-h-touch shrink-0 rounded-full px-4 text-lg font-semibold ${tab === k ? 'bg-sun text-white' : 'bg-white'}`}>{l}</button>
        ))}
      </nav>
      {tab === 'overview' && <Overview />}
      {tab === 'receive' && <ScheduleForm kind="self" />}
      {tab === 'send' && <ScheduleForm kind="recipient" />}
      {tab === 'recipients' && <Recipients />}
      {tab === 'special' && <SpecialDates />}
      {tab === 'history' && <History />}
    </div>
  );
}

function Overview() {
  const { t, lang } = useI18n();
  const { profile, membership, isPremium, signOut, session } = useAuth();
  const planId = (membership?.plan_id ?? 'free') as keyof (typeof PLAN_NAME)['ko'];
  async function deleteAccount() {
    if (!window.confirm(t.my.deleteConfirm) || !functionsUrl || !session) return;
    const res = await fetch(`${functionsUrl}/delete-account`, { method: 'POST', headers: { Authorization: `Bearer ${session.access_token}` } });
    if (res.ok) await signOut();
    else alert(t.common.error);
  }
  return (
    <div className="grid gap-4 md:grid-cols-2">
      <section className="rounded-3xl bg-white p-5 shadow-card">
        <h2 className="mb-2 text-[24px] font-bold">{t.my.profile}</h2>
        <p className="text-lg">{profile?.display_name || session?.user.email}</p>
        <p className="text-lg">{session?.user.email}</p>
        <p className="text-lg">{profile?.timezone} · {profile?.country ?? ''}</p>
      </section>
      <section className="rounded-3xl bg-white p-5 shadow-card">
        <h2 className="mb-2 text-[24px] font-bold">{t.my.subscription}</h2>
        <p className="text-lg">{t.my.plan}: <strong>{PLAN_NAME[lang][planId]}</strong> {isPremium ? '✅' : ''}</p>
        {membership?.current_period_end && <p className="text-lg">~ {new Date(membership.current_period_end).toLocaleDateString(lang)}</p>}
        {!isPremium && <p className="mt-2 text-lg">{t.my.premiumOnly}</p>}
      </section>
      <section className="rounded-3xl bg-white p-5 shadow-card md:col-span-2">
        <button type="button" onClick={deleteAccount} className="min-h-touch rounded-xl border-2 border-[#B3261E] px-5 text-lg font-bold text-[#B3261E]">{t.my.deleteAccount}</button>
      </section>
    </div>
  );
}

function useRecipients() {
  const { userId } = useAuth();
  const [list, setList] = useState<Recipient[]>([]);
  const reload = () =>
    void supabase!.from('recipients').select('*').eq('user_id', userId!).order('created_at').then(({ data }) => setList((data as Recipient[]) ?? []));
  useEffect(reload, [userId]);
  return { list, reload };
}

function ScheduleForm({ kind }: { kind: 'self' | 'recipient' }) {
  const { t, lang } = useI18n();
  const { userId, isPremium, profile } = useAuth();
  const toast = useToast();
  const { list: recipients } = useRecipients();
  const [schedules, setSchedules] = useState<Schedule[]>([]);
  const [v, setV] = useState({
    categories: ['good-morning'] as string[], channel: 'email' as Channel, time: '07:00', freq: 'daily', days: [1, 2, 3, 4, 5] as number[],
    timezone: profile?.timezone ?? Intl.DateTimeFormat().resolvedOptions().timeZone, recipientId: '', onceDate: '', senderName: profile?.display_name ?? '', cardMode: 'new',
  });

  const reload = () =>
    void supabase!.from('sending_schedules').select('*').eq('user_id', userId!).eq('kind', kind).order('created_at', { ascending: false })
      .then(({ data }) => setSchedules((data as Schedule[]) ?? []));
  useEffect(reload, [userId, kind]);

  const toggleCat = (id: string) => setV((s) => ({ ...s, categories: s.categories.includes(id) ? s.categories.filter((x) => x !== id) : [...s.categories, id] }));
  const toggleDay = (d: number) => setV((s) => ({ ...s, days: s.days.includes(d) ? s.days.filter((x) => x !== d) : [...s.days, d].sort() }));
  const recipient = recipients.find((r) => r.id === v.recipientId);

  async function save(e: FormEvent, activate: boolean) {
    e.preventDefault();
    if (kind === 'recipient' && !recipient) return;
    const freq = v.freq;
    const days = freq === 'daily' ? [0, 1, 2, 3, 4, 5, 6] : freq === 'weekdays' ? [1, 2, 3, 4, 5] : freq === 'weekends' ? [0, 6] : v.days;
    const row = {
      user_id: userId, kind, recipient_id: kind === 'recipient' ? v.recipientId : null, channel: v.channel,
      categories: v.categories.length ? v.categories : ['random'], card_mode: v.cardMode,
      frequency: ['daily', 'weekdays', 'weekends'].includes(freq) ? 'custom_days' : freq, days_of_week: days,
      send_time: v.time, timezone: kind === 'recipient' && recipient ? recipient.timezone : v.timezone,
      once_date: freq === 'once' || freq === 'yearly' ? v.onceDate || null : null,
      sender_name: v.senderName.slice(0, 40) || null, language: kind === 'recipient' && recipient ? recipient.language : lang,
      status: activate ? 'active' : 'draft', next_run_at: null,
    };
    const { error } = await supabase!.from('sending_schedules').insert(row);
    if (error) toast(error.message.includes('premium') ? t.my.premiumOnly : error.message);
    else { toast(t.my.saved); reload(); }
  }

  async function setStatus(id: string, status: Schedule['status']) {
    const { error } = await supabase!.from('sending_schedules').update({ status, next_run_at: null }).eq('id', id);
    if (error) toast(error.message.includes('premium') ? t.my.premiumOnly : error.message);
    reload();
  }
  async function remove(id: string) {
    await supabase!.from('sending_schedules').delete().eq('id', id);
    reload();
  }

  const svc = kind === 'self' ? t.services.receive : t.services.send;
  const tone = kind === 'self' ? 'receive' : 'send';
  const canStart = isPremium && ACTIVE_CHANNELS.includes(v.channel) && (kind === 'self' || recipient?.consent_status === 'granted');

  return (
    <div className="space-y-5">
      <p className="text-lg">{svc.desc}</p>
      {!isPremium && <p className="rounded-2xl border-2 border-sun bg-white p-4 text-lg font-semibold">⭐ {t.my.premiumOnly}</p>}
      <form className="space-y-5 rounded-3xl bg-white p-5 shadow-card" onSubmit={(e) => save(e, false)}>
        {kind === 'recipient' && (
          <label className={label}>{t.schedule.recipient}
            <select className={field} value={v.recipientId} onChange={(e) => setV({ ...v, recipientId: e.target.value })} required>
              <option value="">—</option>
              {recipients.map((r) => (
                <option key={r.id} value={r.id}>{r.name} ({r.consent_status === 'granted' ? t.schedule.consentOk : t.schedule.consentPending})</option>
              ))}
            </select>
          </label>
        )}
        <fieldset>
          <legend className={label}>{t.schedule.categories}</legend>
          <div className="mt-2 flex flex-wrap gap-2">
            {[...CATEGORIES.map((c) => [c.id, `${c.icon} ${c.name[lang]}`]), ['random', `🎲 ${t.schedule.random}`]].map(([id, name]) => (
              <button key={id} type="button" aria-pressed={v.categories.includes(id)} onClick={() => toggleCat(id)}
                className={`min-h-touch rounded-xl border-2 px-3 text-lg ${v.categories.includes(id) ? 'border-sun bg-sun text-white' : 'border-sun-light bg-white'}`}>{name}</button>
            ))}
          </div>
        </fieldset>
        <fieldset>
          <legend className={label}>{kind === 'self' ? t.schedule.channel : t.schedule.sendChannel}</legend>
          <div className="mt-2 grid grid-cols-2 gap-2 sm:grid-cols-4">
            {ALL_CHANNELS.map((c) => {
              const enabled = ACTIVE_CHANNELS.includes(c);
              return (
                <button key={c} type="button" disabled={!enabled} aria-pressed={v.channel === c} onClick={() => setV({ ...v, channel: c })}
                  className={`min-h-[56px] rounded-xl border-2 px-2 text-lg ${v.channel === c ? 'border-sun bg-sun text-white' : 'border-sun-light bg-white'} disabled:opacity-60`}>
                  {t.channels[c]}{!enabled && <span className="block text-sm">({t.schedule.preparing})</span>}
                </button>
              );
            })}
          </div>
        </fieldset>
        <div className="grid gap-4 sm:grid-cols-2">
          <label className={label}>{t.schedule.time}
            <input type="time" className={field} value={v.time} onChange={(e) => setV({ ...v, time: e.target.value })} step={300} />
            <span className="mt-2 flex flex-wrap gap-2">
              {['05:00', '06:00', '07:00', '08:00', '09:00'].map((h) => (
                <button key={h} type="button" onClick={() => setV({ ...v, time: h })} className={`min-h-touch rounded-lg px-3 text-lg ${v.time === h ? 'bg-sun text-white' : 'bg-cream'}`}>{h}</button>
              ))}
            </span>
          </label>
          <label className={label}>{t.schedule.timezone}
            <input className={field} value={kind === 'recipient' && recipient ? recipient.timezone : v.timezone} disabled={kind === 'recipient'} onChange={(e) => setV({ ...v, timezone: e.target.value })} />
          </label>
        </div>
        <label className={label}>{t.schedule.frequency}
          <select className={field} value={v.freq} onChange={(e) => setV({ ...v, freq: e.target.value })}>
            <option value="daily">{t.schedule.everyday}</option>
            <option value="weekdays">{t.schedule.weekdays}</option>
            <option value="weekends">{t.schedule.weekends}</option>
            <option value="custom_days">{t.schedule.custom}</option>
            {kind === 'recipient' && <option value="once">{t.schedule.once}</option>}
            {kind === 'recipient' && <option value="yearly">{t.schedule.yearly}</option>}
          </select>
        </label>
        {v.freq === 'custom_days' && (
          <div className="flex flex-wrap gap-2">
            {t.schedule.dayNames.map((d, i) => (
              <button key={d} type="button" aria-pressed={v.days.includes(i)} onClick={() => toggleDay(i)}
                className={`h-12 w-12 rounded-full text-lg font-bold ${v.days.includes(i) ? 'bg-sun text-white' : 'bg-cream'}`}>{d}</button>
            ))}
          </div>
        )}
        {(v.freq === 'once' || v.freq === 'yearly') && (
          <label className={label}>{t.schedule.date}<input type="date" className={field} value={v.onceDate} onChange={(e) => setV({ ...v, onceDate: e.target.value })} required /></label>
        )}
        {kind === 'recipient' && (
          <label className={label}>{t.edit.from}<input className={field} value={v.senderName} maxLength={40} onChange={(e) => setV({ ...v, senderName: e.target.value })} /></label>
        )}
        <p className="text-base text-ink/80">{t.schedule.delayNote}</p>
        <div className="flex flex-wrap gap-3">
          <button type="submit" className={btn()}>{t.schedule.saveDraft}</button>
          <button type="button" disabled={!canStart} onClick={(e) => save(e as unknown as FormEvent, true)} className={btn(tone)}>{t.schedule.start}</button>
        </div>
        {kind === 'recipient' && recipient && recipient.consent_status !== 'granted' && <p className="text-lg">{t.schedule.consentHelp}</p>}
      </form>

      <section>
        <h2 className="mb-2 text-[24px] font-bold">{t.my.schedules}</h2>
        {schedules.length === 0 ? <p className="text-lg">{t.my.none}</p> : (
          <ul className="space-y-3">
            {schedules.map((s) => (
              <li key={s.id} className="flex flex-wrap items-center justify-between gap-2 rounded-2xl bg-white p-4 shadow-card">
                <span className="text-lg">
                  <strong>{s.send_time.slice(0, 5)}</strong> · {t.channels[s.channel]} · {s.days_of_week.map((d) => t.schedule.dayNames[d]).join(' ')}
                  {kind === 'recipient' && ` · ${recipients.find((r) => r.id === s.recipient_id)?.name ?? ''}`}
                  {' · '}<em>{s.status}</em>
                </span>
                <span className="flex gap-2">
                  {s.status === 'active'
                    ? <button className={btn()} onClick={() => setStatus(s.id, 'paused')}>{t.my.pause}</button>
                    : <button className={btn(tone)} disabled={!isPremium} onClick={() => setStatus(s.id, 'active')}>{t.my.resume}</button>}
                  <button className={btn()} onClick={() => remove(s.id)}>{t.my.remove}</button>
                </span>
              </li>
            ))}
          </ul>
        )}
      </section>
    </div>
  );
}

function Recipients() {
  const { t, lang, f } = useI18n();
  const { userId, membership, isPremium } = useAuth();
  const toast = useToast();
  const { list, reload } = useRecipients();
  const plan = PLANS.find((p) => p.id === (membership?.plan_id ?? 'free'))!;
  const limit = isPremium ? membership?.plan?.max_recipients ?? plan.maxRecipients : 0;
  const [v, setV] = useState({ name: '', nickname: '', relation: '', email: '', language: lang as string, timezone: Intl.DateTimeFormat().resolvedOptions().timeZone, birthday: '', group_key: 'family' });

  async function add(e: FormEvent) {
    e.preventDefault();
    const { error } = await supabase!.from('recipients').insert({
      user_id: userId, name: v.name.trim().slice(0, 40), nickname: v.nickname || null, relation: v.relation || null, email: v.email.trim() || null,
      language: v.language, timezone: v.timezone, birthday: v.birthday || null, group_key: v.group_key, channel: 'email',
    });
    if (error) toast(error.message.includes('limit') ? f(t.recipients.limit, { n: limit }) : error.message);
    else { setV({ ...v, name: '', nickname: '', relation: '', email: '', birthday: '' }); reload(); }
  }
  async function copyConsent(r: Recipient) {
    await copyText(`${window.location.origin}/${r.language === 'ko' ? 'ko' : 'en'}/consent/${r.consent_token}/`);
    toast(t.share.copied);
  }
  async function remove(id: string) { await supabase!.from('recipients').delete().eq('id', id); reload(); }

  return (
    <div className="space-y-5">
      <p className="text-lg">{f(t.recipients.limit, { n: limit })} · {t.schedule.consentHelp}</p>
      <ul className="space-y-3">
        {list.map((r) => (
          <li key={r.id} className="flex flex-wrap items-center justify-between gap-2 rounded-2xl bg-white p-4 shadow-card">
            <span className="text-lg"><strong>{r.name}</strong> {r.relation && `(${r.relation})`} · {r.consent_status === 'granted' ? `✅ ${t.schedule.consentOk}` : `⏳ ${t.schedule.consentPending}`}</span>
            <span className="flex gap-2">
              {r.consent_status !== 'granted' && <button className={btn('send')} onClick={() => copyConsent(r)}>{t.schedule.consentLink}</button>}
              <button className={btn()} onClick={() => remove(r.id)}>{t.my.remove}</button>
            </span>
          </li>
        ))}
      </ul>
      <form onSubmit={add} className="grid gap-4 rounded-3xl bg-white p-5 shadow-card sm:grid-cols-2">
        <h2 className="text-[24px] font-bold sm:col-span-2">{t.recipients.add}</h2>
        <label className={label}>{t.recipients.name} *<input className={field} required value={v.name} maxLength={40} onChange={(e) => setV({ ...v, name: e.target.value })} /></label>
        <label className={label}>{t.recipients.relation}<input className={field} value={v.relation} maxLength={20} onChange={(e) => setV({ ...v, relation: e.target.value })} /></label>
        <label className={label}>{t.recipients.email} *<input className={field} type="email" required value={v.email} onChange={(e) => setV({ ...v, email: e.target.value })} /></label>
        <label className={label}>{t.recipients.language}
          <select className={field} value={v.language} onChange={(e) => setV({ ...v, language: e.target.value })}><option value="ko">한국어</option><option value="en">English</option></select>
        </label>
        <label className={label}>{t.schedule.timezone}<input className={field} value={v.timezone} onChange={(e) => setV({ ...v, timezone: e.target.value })} /></label>
        <label className={label}>{t.recipients.birthday}<input className={field} type="date" value={v.birthday} onChange={(e) => setV({ ...v, birthday: e.target.value })} /></label>
        <label className={label}>{t.recipients.group}
          <select className={field} value={v.group_key} onChange={(e) => setV({ ...v, group_key: e.target.value })}>
            {Object.entries(t.recipients.groups).map(([k, l]) => <option key={k} value={k}>{l}</option>)}
          </select>
        </label>
        <div className="sm:col-span-2"><button type="submit" disabled={!isPremium || list.length >= limit} className={btn('send')}>{t.recipients.add}</button></div>
      </form>
    </div>
  );
}

function SpecialDates() {
  const { t, lang } = useI18n();
  const { userId, isPremium } = useAuth();
  const toast = useToast();
  const { list: recipients } = useRecipients();
  const [rows, setRows] = useState<{ id: string; title: string; date: string; repeat_yearly: boolean; recipient_id: string | null }[]>([]);
  const [v, setV] = useState({ title: '', date: '', repeat: true, recipientId: '' });
  const reload = () => void supabase!.from('special_dates').select('*').eq('user_id', userId!).order('date').then(({ data }) => setRows(data ?? []));
  useEffect(reload, [userId]);
  async function add(e: FormEvent) {
    e.preventDefault();
    const { error } = await supabase!.from('special_dates').insert({ user_id: userId, title: v.title.slice(0, 60), date: v.date, repeat_yearly: v.repeat, recipient_id: v.recipientId || null, kind: 'custom' });
    if (error) toast(error.message); else { setV({ title: '', date: '', repeat: true, recipientId: '' }); reload(); }
  }
  return (
    <div className="space-y-4">
      <ul className="space-y-3">
        {rows.length === 0 && <li className="text-lg">{t.my.none}</li>}
        {rows.map((r) => (
          <li key={r.id} className="rounded-2xl bg-white p-4 text-lg shadow-card">
            📅 <strong>{new Date(r.date + 'T00:00:00').toLocaleDateString(lang, { month: 'long', day: 'numeric' })}</strong> · {r.title}
            {r.recipient_id && ` · ${recipients.find((x) => x.id === r.recipient_id)?.name ?? ''}`} {r.repeat_yearly && `· ${t.schedule.yearly}`}
          </li>
        ))}
      </ul>
      <form onSubmit={add} className="grid gap-4 rounded-3xl bg-white p-5 shadow-card sm:grid-cols-2">
        <label className={label}>{t.edit.title} *<input className={field} required value={v.title} onChange={(e) => setV({ ...v, title: e.target.value })} /></label>
        <label className={label}>{t.schedule.date} *<input className={field} type="date" required value={v.date} onChange={(e) => setV({ ...v, date: e.target.value })} /></label>
        <label className={label}>{t.schedule.recipient}
          <select className={field} value={v.recipientId} onChange={(e) => setV({ ...v, recipientId: e.target.value })}>
            <option value="">—</option>{recipients.map((r) => <option key={r.id} value={r.id}>{r.name}</option>)}
          </select>
        </label>
        <label className="flex min-h-touch items-center gap-3 text-lg"><input type="checkbox" className="h-7 w-7" checked={v.repeat} onChange={(e) => setV({ ...v, repeat: e.target.checked })} />{t.schedule.yearly}</label>
        <div className="sm:col-span-2"><button type="submit" disabled={!isPremium} className={btn('send')}>{t.my.save}</button></div>
      </form>
    </div>
  );
}

function History() {
  const { t, lang } = useI18n();
  const { userId } = useAuth();
  const [rows, setRows] = useState<{ id: string; card_id: string; channel: string; status: string; sent_at: string; error_message: string | null }[]>([]);
  useEffect(() => {
    const since = new Date(Date.now() - 30 * 86400000).toISOString();
    void supabase!.from('delivery_history').select('id, card_id, channel, status, sent_at, error_message').eq('user_id', userId!).gte('sent_at', since)
      .order('sent_at', { ascending: false }).limit(200).then(({ data }) => setRows(data ?? []));
  }, [userId]);
  if (!rows.length) return <p className="text-lg">{t.my.none}</p>;
  return (
    <ul className="space-y-3">
      {rows.map((r) => (
        <li key={r.id} className="rounded-2xl bg-white p-4 text-lg shadow-card">
          {new Date(r.sent_at).toLocaleString(lang)} · {r.channel} · <Link className="underline" to={`/${lang}/card/${r.card_id}/`}>{r.card_id}</Link> · {r.status}
          {r.error_message && <span className="block text-base text-[#B3261E]">{r.error_message}</span>}
        </li>
      ))}
    </ul>
  );
}
