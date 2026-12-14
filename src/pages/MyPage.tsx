import { useEffect, useMemo, useState, type FormEvent } from 'react';
import { LOCALES } from '../lib/locales';
import { LANGS, type Lang } from '../lib/types';
import { Link, useSearchParams } from 'react-router-dom';
import { useI18n } from '../i18n/I18nProvider';
import { useAuth } from '../lib/auth';
import { useHead } from '../lib/head';
import { supabase, functionsUrl } from '../lib/supabase';
import { useSettings } from '../lib/settings';
import { listedCategories } from '../data/categories';
import { cardById } from '../data/cards';
import { copyText } from '../lib/share';
import { matchesDate, type Frequency } from '../../supabase/functions/_shared/schedule';
import { CardCanvas } from '../components/CardCanvas';
import { useToast } from '../components/Toast';
import { Emoji } from '../components/Emoji';
import { CalendarDays, Gift, History as HistoryIcon, LogOut, Send, Sun, User as UserIcon, Users, type LucideIcon } from 'lucide-react';

/**
 * Free member services (수정지시서 §8–§10, §15). Everything here is free; there are no plan/payment menus.
 * The server enforces free limits, consent and channel availability — the UI only mirrors them.
 */
type Tab = 'overview' | 'receive' | 'send' | 'recipients' | 'calendar' | 'special' | 'history';
type Channel = 'email' | 'kakao' | 'whatsapp' | 'telegram' | 'messenger' | 'sms' | 'push';
const ALL_CHANNELS: Channel[] = ['email', 'telegram', 'push', 'kakao', 'whatsapp', 'messenger', 'sms'];
const SELF_ONLY: Channel[] = ['push'];
const TELEGRAM_BOT = import.meta.env.VITE_TELEGRAM_BOT_USERNAME as string | undefined;
// Web Push public key (public value; the matching private key lives only in Supabase Edge Function secrets).
const VAPID = (import.meta.env.VITE_VAPID_PUBLIC_KEY as string | undefined) || 'BIehcoATOOFDYSr4si5s0zpJWCLddwhkQUt5sP1F1ZaxU-0uW3nXWr73lPVpKEVx6hQKBDh88vy3ZM4pbXZgpEs';

interface Recipient {
  id: string; name: string; nickname: string | null; relation: string | null; email: string | null; language: string; channel: string;
  timezone: string; birthday: string | null; consent_status: 'pending' | 'granted' | 'declined' | 'revoked'; consent_token: string; group_key: string | null;
}
interface Schedule {
  id: string; kind: 'self' | 'recipient'; recipient_id: string | null; channel: Channel; categories: string[]; card_mode: string; frequency: Frequency;
  days_of_week: number[]; send_time: string; timezone: string; status: 'draft' | 'waiting' | 'active' | 'paused' | 'ended';
  once_date: string | null; start_date: string | null; end_date: string | null; sender_name: string | null;
}
interface SpecialDate { id: string; title: string; date: string; repeat_yearly: boolean; recipient_id: string | null; kind: string }

const field = 'mt-1 w-full rounded-xl border-2 border-sun-light bg-white px-4 py-3 text-lg focus:border-sun focus:outline-none';
const label = 'block text-lg font-semibold';
const TONE = { free: 'bg-free text-white', receive: 'bg-free text-white', send: 'bg-free text-white', plain: 'border-2 border-ink/30 bg-white' } as const;
const btn = (tone: keyof typeof TONE = 'plain') => `min-h-touch rounded-xl px-5 text-lg font-bold ${TONE[tone]} disabled:opacity-50`;
const errText = (m: string, t: ReturnType<typeof useI18n>['t'], f: ReturnType<typeof useI18n>['f'], lim: { r: number; d: number }) =>
  /limit/.test(m) ? f(t.my.freeLimits, lim) : /channel/.test(m) ? t.schedule.preparing : t.common.error;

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
        {svc && <p className="text-lg"><strong>{svc.tag}</strong> · {svc.desc}</p>}
        <p className="rounded-2xl bg-white p-5 text-lg shadow-card">{supabase ? t.my.loginNeeded : t.auth.notConfigured}</p>
        <div className="flex justify-center gap-3">
          <Link to={path('login/')} className="flex min-h-touch items-center rounded-xl bg-free px-6 text-lg font-bold text-white">{t.nav.login}</Link>
          <Link to={path('login/?signup=1')} className="flex min-h-touch items-center rounded-xl border-2 border-sun bg-white px-6 text-lg font-bold">{t.nav.signup}</Link>
        </div>
      </div>
    );
  }

  const tabs: [Tab, string, LucideIcon][] = [
    ['overview', t.my.profile, UserIcon], ['receive', t.my.receive, Sun], ['send', t.my.send, Send], ['recipients', t.my.recipients, Users],
    ['calendar', t.my.calendar, CalendarDays], ['special', t.my.special, Gift], ['history', t.my.history, HistoryIcon],
  ];
  return (
    <div className="space-y-5">
      <h1 className="flex items-center gap-3 text-[30px] font-extrabold">
        <Emoji name={tab === 'receive' ? 'sun-face' : tab === 'send' ? 'dove' : 'love-letter'} size={48} />
        {tab === 'receive' ? t.services.receive.title : tab === 'send' ? t.services.send.title : t.my.title}
      </h1>
      <nav role="tablist" className="-mx-4 flex gap-2 overflow-x-auto px-4 pb-2">
        {tabs.map(([k, l, Icon]) => (
          <button key={k} role="tab" aria-selected={tab === k} onClick={() => setParams({ tab: k })}
            className={`flex min-h-touch shrink-0 items-center gap-2 rounded-full border-2 px-4 text-lg font-semibold transition-colors ${tab === k ? 'border-free bg-free text-white' : 'border-sun-light bg-white hover:border-sun'}`}>
            <Icon size={20} aria-hidden="true" />{l}
          </button>
        ))}
      </nav>
      {tab === 'overview' && <Overview />}
      {tab === 'receive' && <ScheduleForm kind="self" />}
      {tab === 'send' && <ScheduleForm kind="recipient" />}
      {tab === 'recipients' && <Recipients />}
      {tab === 'calendar' && <Calendar />}
      {tab === 'special' && <SpecialDates />}
      {tab === 'history' && <History />}
    </div>
  );
}

function useLimits() {
  const s = useSettings();
  return { r: s.free_limits.max_recipients, d: s.free_limits.max_special_dates };
}

function useTable<T>(table: string, order = 'created_at') {
  const { userId } = useAuth();
  const [rows, setRows] = useState<T[]>([]);
  const reload = () => void supabase!.from(table).select('*').eq('user_id', userId!).order(order).then(({ data }) => setRows((data as T[]) ?? []));
  useEffect(reload, [userId, table, order]);
  return { rows, reload };
}

function Overview() {
  const { t, f } = useI18n();
  const { profile, signOut, session } = useAuth();
  const lim = useLimits();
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
        <p className="mt-3 rounded-xl bg-cream p-3 text-lg">{f(t.my.freeLimits, lim)}</p>
        <button type="button" onClick={() => signOut()} data-testid="my-logout"
          className="mt-4 flex min-h-touch items-center gap-2 rounded-xl border-2 border-ink/20 bg-white px-5 text-lg font-bold">
          <LogOut size={22} aria-hidden="true" />{t.nav.logout}
        </button>
      </section>
      <ChannelConnections />
      <SetPassword />
      <section className="rounded-3xl bg-white p-5 shadow-card md:col-span-2">
        <button type="button" onClick={deleteAccount} className="min-h-touch rounded-xl border-2 border-[#B3261E] px-5 text-lg font-bold text-[#B3261E]">{t.my.deleteAccount}</button>
      </section>
    </div>
  );
}

// Members who joined with an email link (or reset their password by email) set a password here,
// then log in on any device with email + password.
function SetPassword() {
  const { t } = useI18n();
  const toast = useToast();
  const [pw, setPw] = useState('');
  const [err, setErr] = useState('');
  const [busy, setBusy] = useState(false);
  async function save(e: FormEvent) {
    e.preventDefault();
    if (pw.length < 6) { setErr(t.auth.pwShort); return; }
    setBusy(true); setErr('');
    const { error } = await supabase!.auth.updateUser({ password: pw });
    setBusy(false);
    if (error) { setErr(error.code === 'weak_password' ? t.auth.pwShort : error.code === 'same_password' ? t.auth.pwSaved : t.common.error); return; }
    setPw(''); toast(t.auth.pwSaved);
  }
  return (
    <form onSubmit={save} className="space-y-3 rounded-3xl bg-white p-5 shadow-card" noValidate data-testid="set-password">
      <h2 className="text-[24px] font-bold">{t.auth.setPwTitle}</h2>
      <p className="text-lg">{t.auth.setPwDesc}</p>
      <label className="block text-lg font-semibold">{t.auth.password}
        <input type="password" className="mt-1 w-full rounded-xl border-2 border-sun-light bg-white px-4 py-3 text-lg focus:border-sun focus:outline-none" value={pw} minLength={6} onChange={(e) => setPw(e.target.value)} autoComplete="new-password" />
      </label>
      {err && <p role="alert" className="text-lg font-semibold text-[#B3261E]">{err}</p>}
      <button type="submit" disabled={busy} className="min-h-touch rounded-xl bg-free px-6 text-lg font-bold text-white disabled:opacity-50">{busy ? t.common.loading : t.auth.setPwSave}</button>
    </form>
  );
}

function urlBase64ToUint8Array(b64: string) {
  const pad = '='.repeat((4 - (b64.length % 4)) % 4);
  const raw = atob((b64 + pad).replace(/-/g, '+').replace(/_/g, '/'));
  return Uint8Array.from(raw, (c) => c.charCodeAt(0));
}

/** Telegram & push connections for "매일 받아보기". Only shown as active when the channel is officially enabled. */
function ChannelConnections() {
  const { t } = useI18n();
  const { userId } = useAuth();
  const settings = useSettings();
  const toast = useToast();
  const { rows, reload } = useTable<{ id: string; channel: string; verified: boolean; link_token: string }>('delivery_channels');
  const tg = rows.find((r) => r.channel === 'telegram');
  const pushOn = rows.some((r) => r.channel === 'push' && r.verified);
  const telegramAvailable = settings.public_channels.includes('telegram') && !!TELEGRAM_BOT;
  const pushAvailable = settings.public_channels.includes('push') && !!VAPID;

  async function connectTelegram() {
    let token = tg?.link_token;
    if (!token) {
      const { data, error } = await supabase!.from('delivery_channels').insert({ user_id: userId, channel: 'telegram' }).select('link_token').single();
      if (error) return toast(t.common.error);
      token = data.link_token;
      reload();
    }
    window.open(`https://t.me/${TELEGRAM_BOT}?start=u_${token}`, '_blank', 'noopener');
    toast(t.schedule.telegramHelp);
  }
  async function enablePush() {
    if (!('serviceWorker' in navigator) || !('PushManager' in window)) return toast(t.schedule.pushUnsupported);
    const perm = await Notification.requestPermission();
    if (perm !== 'granted') return toast(t.schedule.pushDenied);
    const reg = await navigator.serviceWorker.ready;
    const sub = await reg.pushManager.subscribe({ userVisibleOnly: true, applicationServerKey: urlBase64ToUint8Array(VAPID!) });
    const { error } = await supabase!.from('delivery_channels').insert({ user_id: userId, channel: 'push', address: sub.toJSON(), verified: true, consented_at: new Date().toISOString() });
    toast(error ? t.common.error : t.schedule.pushConnected);
    reload();
  }

  return (
    <section className="space-y-3 rounded-3xl bg-white p-5 shadow-card">
      <h2 className="text-[24px] font-bold">{t.my.channels}</h2>
      <p className="text-lg">✉️ {t.channels.email} ✅</p>
      {telegramAvailable ? (
        tg?.verified ? <p className="text-lg">✈️ {t.schedule.telegramConnected} ✅</p>
          : <button type="button" className={btn('send')} onClick={connectTelegram}>✈️ {t.schedule.connectTelegram}</button>
      ) : <p className="text-lg text-ink/70">✈️ {t.channels.telegram} ({t.schedule.preparing})</p>}
      {pushAvailable ? (
        pushOn ? <p className="text-lg">🔔 {t.schedule.pushConnected} ✅</p>
          : <button type="button" className={btn('receive')} onClick={enablePush}>🔔 {t.schedule.enablePush}</button>
      ) : <p className="text-lg text-ink/70">🔔 {t.channels.push} ({t.schedule.preparing})</p>}
    </section>
  );
}

const emptyForm = (tz: string, sender: string) => ({
  id: '' as string, categories: ['good-morning'] as string[], mode: 'new', channel: 'email' as Channel, time: '07:00', freq: 'daily', days: [1, 2, 3, 4, 5] as number[],
  timezone: tz, recipientId: '', onceDate: '', startDate: '', endDate: '', senderName: sender,
});

function ScheduleForm({ kind }: { kind: 'self' | 'recipient' }) {
  const { t, lang, f } = useI18n();
  const { userId, profile } = useAuth();
  const settings = useSettings();
  const toast = useToast();
  const lim = useLimits();
  const { rows: recipients } = useTable<Recipient>('recipients');
  const { rows: all, reload } = useTable<Schedule>('sending_schedules');
  const schedules = all.filter((s) => s.kind === kind);
  const tz = profile?.timezone ?? Intl.DateTimeFormat().resolvedOptions().timeZone;
  const [v, setV] = useState(() => emptyForm(tz, profile?.display_name ?? ''));
  const featureOn = kind === 'self' ? settings.features.auto_receive : settings.features.auto_send;

  const toggleCat = (id: string) => setV((s) => ({ ...s, categories: s.categories.includes(id) ? s.categories.filter((x) => x !== id) : [...s.categories, id] }));
  const toggleDay = (d: number) => setV((s) => ({ ...s, days: s.days.includes(d) ? s.days.filter((x) => x !== d) : [...s.days, d].sort() }));
  const recipient = recipients.find((r) => r.id === v.recipientId);
  const channels = ALL_CHANNELS.filter((c) => kind === 'self' || !SELF_ONLY.includes(c));

  async function save(e: FormEvent) {
    e.preventDefault();
    if (kind === 'recipient' && !recipient) return;
    const freq = v.freq;
    const days = freq === 'daily' ? [0, 1, 2, 3, 4, 5, 6] : freq === 'weekdays' ? [1, 2, 3, 4, 5] : freq === 'weekends' ? [0, 6] : v.days;
    const row = {
      user_id: userId, kind, recipient_id: kind === 'recipient' ? v.recipientId : null, channel: v.channel,
      categories: v.mode === 'random' || !v.categories.length ? ['random'] : v.categories,
      card_mode: v.mode === 'favorites' ? 'favorites' : v.mode === 'category' ? 'category' : 'new',
      frequency: ['daily', 'weekdays', 'weekends', 'custom_days'].includes(freq) ? 'custom_days' : freq, days_of_week: days,
      send_time: v.time, timezone: kind === 'recipient' && recipient ? recipient.timezone : v.timezone,
      once_date: freq === 'once' || freq === 'yearly' ? v.onceDate || null : null,
      start_date: v.startDate || null, end_date: v.endDate || null,
      sender_name: v.senderName.slice(0, 40) || null, language: kind === 'recipient' && recipient ? recipient.language : lang,
      status: 'active', // the server turns this into "waiting" until delivery is launched, and enforces free limits
    };
    const { error } = v.id
      ? await supabase!.from('sending_schedules').update(row).eq('id', v.id)
      : await supabase!.from('sending_schedules').insert(row);
    if (error) toast(errText(error.message, t, f, lim));
    else { toast(t.my.saved); setV(emptyForm(tz, v.senderName)); reload(); }
  }
  function loadForEdit(s: Schedule) {
    const allDays = s.days_of_week.length === 7, wk = s.days_of_week.join() === '1,2,3,4,5', we = s.days_of_week.join() === '0,6';
    setV({
      id: s.id, categories: s.categories.filter((c) => c !== 'random'), mode: s.card_mode === 'favorites' ? 'favorites' : s.categories.includes('random') ? 'random' : s.card_mode,
      channel: s.channel, time: s.send_time.slice(0, 5), freq: s.frequency !== 'custom_days' ? s.frequency : allDays ? 'daily' : wk ? 'weekdays' : we ? 'weekends' : 'custom_days',
      days: s.days_of_week, timezone: s.timezone, recipientId: s.recipient_id ?? '', onceDate: s.once_date ?? '', startDate: s.start_date ?? '', endDate: s.end_date ?? '', senderName: s.sender_name ?? '',
    });
    window.scrollTo({ top: 0, behavior: 'smooth' });
  }
  async function setStatus(id: string, status: Schedule['status']) {
    const { error } = await supabase!.from('sending_schedules').update({ status }).eq('id', id);
    if (error) toast(errText(error.message, t, f, lim));
    reload();
  }
  async function remove(id: string) { await supabase!.from('sending_schedules').delete().eq('id', id); reload(); }

  const svc = kind === 'self' ? t.services.receive : t.services.send;
  const tone = kind === 'self' ? 'receive' : 'send';
  const statusLabel = (s: Schedule['status']) =>
    ({ active: t.my.statusActive, waiting: t.my.waiting, paused: t.my.statusPaused, draft: t.my.statusDraft, ended: t.my.statusEnded })[s];

  return (
    <div className="space-y-5">
      <p className="text-lg"><strong>{svc.tag}</strong> · {svc.desc}</p>
      <p className="rounded-2xl bg-cream p-3 text-lg">{f(t.my.freeLimits, lim)}</p>
      {!featureOn && <p className="rounded-2xl border-2 border-sun bg-white p-4 text-lg font-semibold">⏳ {t.my.waiting} — {t.my.waitingHelp}</p>}
      <form className="space-y-5 rounded-3xl bg-white p-5 shadow-card" onSubmit={save}>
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
          <legend className={label}>1. {t.schedule.categories}</legend>
          <div className="mt-2 flex flex-wrap gap-2">
            {listedCategories(lang).filter((c) => !c.invite).map((c) => (
              <button key={c.id} type="button" aria-pressed={v.categories.includes(c.id)} onClick={() => toggleCat(c.id)}
                className={`min-h-touch rounded-xl border-2 px-3 text-lg ${v.categories.includes(c.id) ? 'border-sun bg-free text-white' : 'border-sun-light bg-white'}`}>{c.icon} {c.name[lang]}</button>
            ))}
          </div>
        </fieldset>
        <label className={label}>2. {t.schedule.cardMode}
          <select className={field} value={v.mode} onChange={(e) => setV({ ...v, mode: e.target.value })}>
            <option value="new">{t.schedule.modeNew}</option>
            <option value="category">{t.schedule.modeCategory}</option>
            <option value="random">{t.schedule.modeRandom}</option>
            <option value="favorites">{t.schedule.modeFavorites}</option>
          </select>
        </label>
        <fieldset>
          <legend className={label}>3. {kind === 'self' ? t.schedule.channel : t.schedule.sendChannel}</legend>
          <div className="mt-2 grid grid-cols-2 gap-2 sm:grid-cols-4">
            {channels.map((c) => {
              const enabled = settings.public_channels.includes(c);
              return (
                <button key={c} type="button" disabled={!enabled} aria-pressed={v.channel === c} onClick={() => setV({ ...v, channel: c })}
                  className={`min-h-[56px] rounded-xl border-2 px-2 text-lg ${v.channel === c ? 'border-sun bg-free text-white' : 'border-sun-light bg-white'} disabled:opacity-60`}>
                  {t.channels[c]}{!enabled && <span className="block text-base">({t.schedule.preparing})</span>}
                </button>
              );
            })}
          </div>
        </fieldset>
        <div className="grid gap-4 sm:grid-cols-2">
          <label className={label}>4. {t.schedule.time}
            <input type="time" className={field} value={v.time} onChange={(e) => setV({ ...v, time: e.target.value })} step={300} />
            <span className="mt-2 flex flex-wrap gap-2">
              {['05:00', '06:00', '07:00', '08:00', '09:00'].map((h) => (
                <button key={h} type="button" onClick={() => setV({ ...v, time: h })} className={`min-h-touch rounded-lg px-3 text-lg ${v.time === h ? 'bg-free text-white' : 'bg-cream'}`}>{h}</button>
              ))}
            </span>
          </label>
          <label className={label}>{t.schedule.timezone}
            <input className={field} value={kind === 'recipient' && recipient ? recipient.timezone : v.timezone} disabled={kind === 'recipient'} onChange={(e) => setV({ ...v, timezone: e.target.value })} />
          </label>
        </div>
        <label className={label}>5. {t.schedule.frequency}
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
                className={`h-12 w-12 rounded-full text-lg font-bold ${v.days.includes(i) ? 'bg-free text-white' : 'bg-cream'}`}>{d}</button>
            ))}
          </div>
        )}
        {(v.freq === 'once' || v.freq === 'yearly') && (
          <label className={label}>{t.schedule.date}<input type="date" className={field} value={v.onceDate} onChange={(e) => setV({ ...v, onceDate: e.target.value })} required /></label>
        )}
        <div className="grid gap-4 sm:grid-cols-2">
          <label className={label}>{t.schedule.startDate}<input type="date" className={field} value={v.startDate} onChange={(e) => setV({ ...v, startDate: e.target.value })} /></label>
          <label className={label}>{t.schedule.endDate}<input type="date" className={field} value={v.endDate} onChange={(e) => setV({ ...v, endDate: e.target.value })} /></label>
        </div>
        {kind === 'recipient' && (
          <label className={label}>{t.edit.from}<input className={field} value={v.senderName} maxLength={40} onChange={(e) => setV({ ...v, senderName: e.target.value })} /></label>
        )}
        <p className="text-base text-ink/80">{t.schedule.delayNote}</p>
        <div className="flex flex-wrap gap-3">
          <button type="submit" className={btn(tone)}>{kind === 'self' ? t.schedule.save : t.schedule.saveSend}</button>
          {v.id && <button type="button" className={btn()} onClick={() => setV(emptyForm(tz, v.senderName))}>{t.nav.close}</button>}
        </div>
        {kind === 'recipient' && recipient && recipient.consent_status !== 'granted' && <p className="text-lg">⏳ {t.schedule.consentHelp}</p>}
      </form>

      <section>
        <h2 className="mb-2 text-[24px] font-bold">{t.my.schedules}</h2>
        {schedules.length === 0 ? <p className="text-lg">{t.my.none}</p> : (
          <ul className="space-y-3">
            {schedules.map((s) => (
              <li key={s.id} className="flex flex-wrap items-center justify-between gap-2 rounded-2xl bg-white p-4 shadow-card">
                <span className="text-lg">
                  <strong>{s.send_time.slice(0, 5)}</strong> · {t.channels[s.channel]} · {s.frequency === 'custom_days' ? s.days_of_week.map((d) => t.schedule.dayNames[d]).join(' ') : s.once_date}
                  {kind === 'recipient' && ` · ${recipients.find((r) => r.id === s.recipient_id)?.name ?? ''}`}
                  {' · '}<em>{statusLabel(s.status)}</em>
                </span>
                <span className="flex flex-wrap gap-2">
                  <button className={btn()} onClick={() => loadForEdit(s)}>{t.my.edit}</button>
                  {s.status === 'active' || s.status === 'waiting'
                    ? <button className={btn()} onClick={() => setStatus(s.id, 'paused')}>{t.my.pause}</button>
                    : <button className={btn(tone)} onClick={() => setStatus(s.id, 'active')}>{t.my.resume}</button>}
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

const KIND_KEYS = ['birthday', 'wedding', 'family', 'holiday', 'new-year', 'christmas', 'custom'];
const KIND_LABELS: Record<Lang, string[]> = {
  ko: ['생일', '결혼기념일', '가족 기념일', '명절', '새해', '크리스마스', '직접 지정'],
  en: ['Birthday', 'Wedding anniversary', 'Family day', 'Holiday', 'New Year', 'Christmas', 'Custom'],
  ja: ['誕生日', '結婚記念日', '家族の記念日', '祝日', 'お正月', 'クリスマス', 'その他'],
  zh: ['生日', '结婚纪念日', '家庭纪念日', '节日', '新年', '圣诞节', '自定义'],
  tw: ['生日', '結婚紀念日', '家庭紀念日', '節日', '新年', '聖誕節', '自定義'],
  es: ['Cumpleaños', 'Aniversario de boda', 'Día familiar', 'Festivo', 'Año Nuevo', 'Navidad', 'Personalizado'],
  vi: ['Sinh nhật', 'Kỷ niệm ngày cưới', 'Ngày gia đình', 'Ngày lễ', 'Năm mới', 'Giáng sinh', 'Tùy chọn'],
  pt: ['Aniversário', 'Aniversário de casamento', 'Dia da família', 'Feriado', 'Ano Novo', 'Natal', 'Personalizado'],
  id: ['Ulang tahun', 'Ulang tahun pernikahan', 'Hari keluarga', 'Hari raya', 'Tahun Baru', 'Natal', 'Lainnya'],
  fr: ['Anniversaire', 'Anniversaire de mariage', 'Fête de famille', 'Jour férié', 'Nouvel An', 'Noël', 'Autre'],
  th: ['วันเกิด', 'วันครบรอบแต่งงาน', 'วันครอบครัว', 'วันหยุดเทศกาล', 'ปีใหม่', 'คริสต์มาส', 'กำหนดเอง'],
  hi: ['जन्मदिन', 'शादी की सालगिरह', 'पारिवारिक दिन', 'त्योहार', 'नया साल', 'क्रिसमस', 'अपनी तारीख़'],
  de: ['Geburtstag', 'Hochzeitstag', 'Familientag', 'Feiertag', 'Neujahr', 'Weihnachten', 'Eigener Termin'],
  it: ['Compleanno', 'Anniversario di nozze', 'Giornata di famiglia', 'Festività', 'Capodanno', 'Natale', 'Personalizzato'],
  ru: ['День рождения', 'Годовщина свадьбы', 'Семейная дата', 'Праздник', 'Новый год', 'Рождество', 'Своя дата'],
  tr: ['Doğum günü', 'Evlilik yıl dönümü', 'Aile günü', 'Bayram', 'Yılbaşı', 'Noel', 'Özel'],
  ms: ['Hari lahir', 'Ulang tahun perkahwinan', 'Hari keluarga', 'Hari perayaan', 'Tahun Baru', 'Krismas', 'Tersuai'],
  fil: ['Kaarawan', 'Anibersaryo ng kasal', 'Araw ng pamilya', 'Pista opisyal', 'Bagong Taon', 'Pasko', 'Pasadya'],
  bn: ['জন্মদিন', 'বিবাহবার্ষিকী', 'পারিবারিক দিন', 'উৎসব', 'নতুন বছর', 'বড়দিন', 'নিজের তারিখ'],
  ar: ['عيد ميلاد', 'ذكرى الزواج', 'يوم عائلي', 'عطلة رسمية', 'رأس السنة', 'عيد الميلاد المجيد', 'مخصص'],
};
const SPECIAL_KINDS = Object.fromEntries(Object.entries(KIND_LABELS).map(([l, names]) => [l, KIND_KEYS.map((key, i) => [key, names[i]] as [string, string])])) as Record<Lang, [string, string][]>;

const emptyRecipient = (lang: string) => ({ id: '', name: '', nickname: '', relation: '', email: '', language: lang, timezone: Intl.DateTimeFormat().resolvedOptions().timeZone, birthday: '', group_key: 'family' });

function Recipients() {
  const { t, lang, f } = useI18n();
  const { userId } = useAuth();
  const settings = useSettings();
  const toast = useToast();
  const lim = useLimits();
  const { rows: list, reload } = useTable<Recipient>('recipients');
  const [v, setV] = useState(() => emptyRecipient(lang));
  const telegramAvailable = settings.public_channels.includes('telegram') && !!TELEGRAM_BOT;

  async function save(e: FormEvent) {
    e.preventDefault();
    const row = {
      user_id: userId, name: v.name.trim().slice(0, 40), nickname: v.nickname || null, relation: v.relation || null, email: v.email.trim() || null,
      language: v.language, timezone: v.timezone, birthday: v.birthday || null, group_key: v.group_key,
    };
    const { error } = v.id ? await supabase!.from('recipients').update(row).eq('id', v.id) : await supabase!.from('recipients').insert({ ...row, channel: 'email' });
    if (error) toast(errText(error.message, t, f, lim));
    else { setV(emptyRecipient(lang)); reload(); toast(t.my.saved); }
  }
  const consentUrl = (r: Recipient) => `${window.location.origin}/${(LANGS as string[]).includes(r.language) ? r.language : 'en'}/consent/${r.consent_token}/`;
  async function copyConsent(r: Recipient) { await copyText(consentUrl(r)); toast(t.share.copied); }
  async function copyTelegram(r: Recipient) { await copyText(`https://t.me/${TELEGRAM_BOT}?start=r_${r.consent_token}`); toast(t.share.copied); }
  async function stop(r: Recipient) {
    await supabase!.from('sending_schedules').update({ status: 'paused' }).eq('recipient_id', r.id).in('status', ['active', 'waiting']);
    toast(t.my.saved);
  }
  async function remove(id: string) { await supabase!.from('recipients').delete().eq('id', id); reload(); }

  return (
    <div className="space-y-5">
      <p className="text-lg">{f(t.recipients.limit, { n: lim.r })} · {t.schedule.consentHelp}</p>
      <ul className="space-y-3">
        {list.map((r) => (
          <li key={r.id} className="space-y-2 rounded-2xl bg-white p-4 shadow-card">
            <p className="text-lg"><strong>{r.name}</strong> {r.relation && `(${r.relation})`} · {t.channels[r.channel as Channel] ?? r.channel} · {r.consent_status === 'granted' ? `✅ ${t.schedule.consentOk}` : `⏳ ${t.schedule.consentPending}`}</p>
            <div className="flex flex-wrap gap-2">
              {r.consent_status !== 'granted' && <button className={btn('send')} onClick={() => copyConsent(r)}>{t.schedule.consentLink}</button>}
              {r.consent_status !== 'granted' && telegramAvailable && <button className={btn('send')} onClick={() => copyTelegram(r)}>✈️ {t.schedule.telegramConsent}</button>}
              <button className={btn()} onClick={() => setV({ id: r.id, name: r.name, nickname: r.nickname ?? '', relation: r.relation ?? '', email: r.email ?? '', language: r.language, timezone: r.timezone, birthday: r.birthday ?? '', group_key: r.group_key ?? 'family' })}>{t.my.edit}</button>
              <button className={btn()} onClick={() => stop(r)}>{t.my.stopRecipient}</button>
              <button className={btn()} onClick={() => remove(r.id)}>{t.my.remove}</button>
            </div>
          </li>
        ))}
      </ul>
      <form onSubmit={save} className="grid gap-4 rounded-3xl bg-white p-5 shadow-card sm:grid-cols-2">
        <h2 className="text-[24px] font-bold sm:col-span-2">{v.id ? t.my.edit : t.recipients.add}</h2>
        <label className={label}>{t.recipients.name} *<input className={field} required value={v.name} maxLength={40} onChange={(e) => setV({ ...v, name: e.target.value })} /></label>
        <label className={label}>{t.recipients.relation}<input className={field} value={v.relation} maxLength={20} onChange={(e) => setV({ ...v, relation: e.target.value })} /></label>
        <label className={label}>{t.recipients.email}<input className={field} type="email" value={v.email} onChange={(e) => setV({ ...v, email: e.target.value })} /></label>
        <label className={label}>{t.recipients.language}
          <select className={field} value={v.language} onChange={(e) => setV({ ...v, language: e.target.value })}>{LANGS.map((l) => <option key={l} value={l}>{LOCALES[l].label}</option>)}</select>
        </label>
        <label className={label}>{t.schedule.timezone}<input className={field} value={v.timezone} onChange={(e) => setV({ ...v, timezone: e.target.value })} /></label>
        <label className={label}>{t.recipients.birthday}<input className={field} type="date" value={v.birthday} onChange={(e) => setV({ ...v, birthday: e.target.value })} /></label>
        <label className={label}>{t.recipients.group}
          <select className={field} value={v.group_key} onChange={(e) => setV({ ...v, group_key: e.target.value })}>
            {Object.entries(t.recipients.groups).map(([k, l]) => <option key={k} value={k}>{l}</option>)}
          </select>
        </label>
        <div className="flex gap-3 sm:col-span-2">
          <button type="submit" disabled={!v.id && list.length >= lim.r} className={btn('send')}>{v.id ? t.my.save : t.recipients.add}</button>
          {v.id && <button type="button" className={btn()} onClick={() => setV(emptyRecipient(lang))}>{t.nav.close}</button>}
        </div>
      </form>
    </div>
  );
}

/** Month view of scheduled sends and special dates (예약 발송 달력). */
function Calendar() {
  const { t, lang } = useI18n();
  const { rows: schedules } = useTable<Schedule>('sending_schedules');
  const { rows: special } = useTable<SpecialDate>('special_dates', 'date');
  const { rows: recipients } = useTable<Recipient>('recipients');
  const [offset, setOffset] = useState(0);
  const base = new Date();
  const first = new Date(base.getFullYear(), base.getMonth() + offset, 1);
  const y = first.getFullYear(), m = first.getMonth() + 1;
  const days = new Date(y, m, 0).getDate();
  const name = (id: string | null) => (id ? recipients.find((r) => r.id === id)?.name ?? '' : t.my.receive);

  const cells = useMemo(() => {
    const out: { d: number; items: string[] }[] = [];
    for (let d = 1; d <= days; d++) {
      const wd = new Date(y, m - 1, d).getDay();
      const iso = `${y}-${String(m).padStart(2, '0')}-${String(d).padStart(2, '0')}`;
      const items: string[] = [];
      for (const s of schedules) {
        if (!['active', 'waiting'].includes(s.status)) continue;
        if ((s.start_date && iso < s.start_date) || (s.end_date && iso > s.end_date)) continue;
        if (matchesDate({ frequency: s.frequency, days_of_week: s.days_of_week, send_time: s.send_time, timezone: s.timezone, once_date: s.once_date }, y, m, d, wd))
          items.push(`${s.send_time.slice(0, 5)} ${name(s.recipient_id)}`);
      }
      for (const sd of special) {
        const [sy, sm, sdd] = sd.date.split('-').map(Number);
        if ((sd.repeat_yearly || sy === y) && sm === m && sdd === d) items.push(`🎉 ${sd.title}`);
      }
      out.push({ d, items });
    }
    return out;
  }, [schedules, special, recipients, y, m, days]);

  const lead = first.getDay();
  return (
    <div className="space-y-3">
      <div className="flex items-center justify-between">
        <button className={btn()} onClick={() => setOffset((o) => o - 1)} aria-label="previous month">←</button>
        <h2 className="text-[24px] font-bold">{first.toLocaleDateString(lang, { year: 'numeric', month: 'long' })}</h2>
        <button className={btn()} onClick={() => setOffset((o) => o + 1)} aria-label="next month">→</button>
      </div>
      <div className="grid grid-cols-7 gap-1 text-center text-lg font-bold">{t.schedule.dayNames.map((d) => <div key={d}>{d}</div>)}</div>
      <div className="grid grid-cols-7 gap-1">
        {Array.from({ length: lead }).map((_, i) => <div key={`e${i}`} />)}
        {cells.map((c) => (
          <div key={c.d} className={`min-h-[72px] rounded-xl p-1 text-left ${c.items.length ? 'bg-sun-light' : 'bg-white'}`}>
            <div className="text-lg font-bold">{c.d}</div>
            {c.items.slice(0, 2).map((it) => <div key={it} className="truncate text-sm">{it}</div>)}
            {c.items.length > 2 && <div className="text-sm">+{c.items.length - 2}</div>}
          </div>
        ))}
      </div>
    </div>
  );
}

function SpecialDates() {
  const { t, lang, f } = useI18n();
  const { userId } = useAuth();
  const toast = useToast();
  const lim = useLimits();
  const { rows: recipients } = useTable<Recipient>('recipients');
  const { rows, reload } = useTable<SpecialDate>('special_dates', 'date');
  const [v, setV] = useState({ title: '', date: '', repeat: true, recipientId: '', kind: 'birthday' });
  const kinds = SPECIAL_KINDS[lang];
  async function add(e: FormEvent) {
    e.preventDefault();
    const { error } = await supabase!.from('special_dates').insert({ user_id: userId, title: v.title.slice(0, 60), date: v.date, repeat_yearly: v.repeat, recipient_id: v.recipientId || null, kind: v.kind });
    if (error) toast(errText(error.message, t, f, lim)); else { setV({ ...v, title: '', date: '' }); reload(); }
  }
  async function remove(id: string) { await supabase!.from('special_dates').delete().eq('id', id); reload(); }
  return (
    <div className="space-y-4">
      <p className="text-lg">{rows.length} / {lim.d}</p>
      <ul className="space-y-3">
        {rows.length === 0 && <li className="text-lg">{t.my.none}</li>}
        {rows.map((r) => (
          <li key={r.id} className="flex flex-wrap items-center justify-between gap-2 rounded-2xl bg-white p-4 text-lg shadow-card">
            <span>📅 <strong>{new Date(r.date + 'T00:00:00').toLocaleDateString(lang, { month: 'long', day: 'numeric' })}</strong> · {r.title}
              {r.recipient_id && ` · ${recipients.find((x) => x.id === r.recipient_id)?.name ?? ''}`} · {r.repeat_yearly ? t.schedule.yearly : t.schedule.once}</span>
            <button className={btn()} onClick={() => remove(r.id)}>{t.my.remove}</button>
          </li>
        ))}
      </ul>
      <form onSubmit={add} className="grid gap-4 rounded-3xl bg-white p-5 shadow-card sm:grid-cols-2">
        <label className={label}>{t.edit.title} *<input className={field} required value={v.title} onChange={(e) => setV({ ...v, title: e.target.value })} /></label>
        <label className={label}>{t.schedule.date} *<input className={field} type="date" required value={v.date} onChange={(e) => setV({ ...v, date: e.target.value })} /></label>
        <label className={label}>{t.schedule.frequency}
          <select className={field} value={v.kind} onChange={(e) => setV({ ...v, kind: e.target.value })}>{kinds.map(([k, l]) => <option key={k} value={k}>{l}</option>)}</select>
        </label>
        <label className={label}>{t.schedule.recipient}
          <select className={field} value={v.recipientId} onChange={(e) => setV({ ...v, recipientId: e.target.value })}>
            <option value="">—</option>{recipients.map((r) => <option key={r.id} value={r.id}>{r.name}</option>)}
          </select>
        </label>
        <label className="flex min-h-touch items-center gap-3 text-lg"><input type="checkbox" className="h-7 w-7" checked={v.repeat} onChange={(e) => setV({ ...v, repeat: e.target.checked })} />{t.schedule.yearly}</label>
        <div className="sm:col-span-2"><button type="submit" disabled={rows.length >= lim.d} className={btn('send')}>{t.my.save}</button></div>
      </form>
    </div>
  );
}

function History() {
  const { t, lang } = useI18n();
  const { userId } = useAuth();
  const [rows, setRows] = useState<{ id: string; card_id: string; channel: string; status: string; sent_at: string; error_message: string | null; recipient_id: string | null }[]>([]);
  useEffect(() => {
    const since = new Date(Date.now() - 30 * 86400000).toISOString();
    void supabase!.from('delivery_history').select('id, card_id, channel, status, sent_at, error_message, recipient_id').eq('user_id', userId!).gte('sent_at', since)
      .neq('status', 'skipped').order('sent_at', { ascending: false }).limit(200).then(({ data }) => setRows(data ?? []));
  }, [userId]);
  const block = (title: string, list: typeof rows) => (
    <section>
      <h2 className="mb-2 text-[24px] font-bold">{title}</h2>
      {list.length === 0 ? <p className="text-lg">{t.my.none}</p> : (
        <ul className="grid grid-cols-2 gap-3 sm:grid-cols-4">
          {list.map((r) => {
            const card = cardById(r.card_id);
            return (
              <li key={r.id} className="rounded-2xl bg-white p-2 shadow-card">
                {card && <Link to={`/${lang}/card/${card.id}/`}><CardCanvas card={card} lang={lang} size={300} alt={card.text[lang].title} /></Link>}
                <p className="mt-1 text-base">{new Date(r.sent_at).toLocaleDateString(lang)} · {r.channel} · {r.status}</p>
                {r.error_message && <p className="text-base text-[#B3261E]">{r.error_message}</p>}
              </li>
            );
          })}
        </ul>
      )}
    </section>
  );
  return (
    <div className="space-y-6">
      {block(t.my.received, rows.filter((r) => !r.recipient_id))}
      {block(t.my.sent, rows.filter((r) => r.recipient_id))}
    </div>
  );
}
