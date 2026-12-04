import { useState, type FormEvent } from 'react';
import { LOCALES } from '../lib/locales';
import { Navigate, useSearchParams } from 'react-router-dom';
import { useI18n } from '../i18n/I18nProvider';
import { useAuth } from '../lib/auth';
import { useHead } from '../lib/head';
import { supabase } from '../lib/supabase';
import { track } from '../lib/analytics';
import { Emoji } from '../components/Emoji';

// External logins are shown only after the official provider setup is finished (flags set in Netlify env).
const OAUTH = (['google', 'kakao', 'apple'] as const).filter((p) => import.meta.env[`VITE_AUTH_${p.toUpperCase()}`] === 'true');

export function LoginPage() {
  const { t, lang, path } = useI18n();
  const { userId } = useAuth();
  const tz = Intl.DateTimeFormat().resolvedOptions().timeZone || 'UTC';
  // Country/time zone are auto-detected from the browser and can be edited.
  const region = (navigator.languages ?? [navigator.language]).map((l) => l.split('-')[1]).find((r) => r && r.length === 2)?.toUpperCase();
  const [values, setValues] = useState({ name: '', email: '', country: region ?? LOCALES[lang].region, timezone: tz, terms: false, privacy: false, marketing: false });
  const [params] = useSearchParams();
  // Returning members (e.g. signed up on a computer, now on a phone) only need their email.
  const [mode, setMode] = useState<'login' | 'signup'>(params.get('signup') === '1' ? 'signup' : 'login');
  const [state, setState] = useState<'idle' | 'sending' | 'sent' | 'error'>('idle');
  const [err, setErr] = useState('');
  const [code, setCode] = useState('');
  const [verifying, setVerifying] = useState(false);
  useHead({ title: t.auth.title, lang, path: `/${lang}/login/`, noindex: true });
  if (userId) return <Navigate to={path('my/')} replace />;

  async function oauth(provider: (typeof OAUTH)[number]) {
    if (!values.terms || !values.privacy) { setErr(t.auth.required); return; }
    await supabase?.auth.signInWithOAuth({ provider, options: { redirectTo: `${window.location.origin}${path('my/')}` } });
  }

  async function submit(e: FormEvent) {
    e.preventDefault();
    const login = mode === 'login';
    if (!values.email || (!login && (!values.terms || !values.privacy))) { setErr(t.auth.required); return; }
    if (!supabase) return;
    setState('sending');
    setErr('');
    const { error } = await supabase.auth.signInWithOtp({
      email: values.email.trim(),
      options: login ? {
        emailRedirectTo: `${window.location.origin}${path('my/')}`,
        // Log in only: never create an account without the required consents.
        shouldCreateUser: false,
      } : {
        emailRedirectTo: `${window.location.origin}${path('my/')}`,
        // Saved to auth.users.raw_user_meta_data; the handle_new_user() trigger copies it into `profiles`.
        data: {
          display_name: values.name.trim().slice(0, 40), language: lang, country: values.country.slice(0, 2).toUpperCase(),
          timezone: values.timezone, agreed_terms: true, agreed_privacy: true, marketing_opt_in: values.marketing,
        },
      },
    });
    if (error) {
      setState('error');
      if (login && (error.code === 'otp_disabled' || /signups not allowed|user not found/i.test(error.message))) { setErr(t.auth.notMember); return; }
      // Until a custom SMTP sender is set up, Supabase only mails project members and rate-limits mail — show a friendly note instead of a raw English error.
      const mailIssue = ['email_address_not_authorized', 'over_email_send_rate_limit'].includes(error.code ?? '') || error.status === 429 || (error.status ?? 0) >= 500;
      setErr(mailIssue ? t.auth.emailNotReady : error.message);
      return;
    }
    track(login ? 'login_request' : 'sign_up_request', { method: 'email' });
    setState('sent');
  }

  // The same email also carries a one-time number code when the email template includes it;
  // entering it here logs in on this browser even if the link opened in a different app.
  async function verify(e: FormEvent) {
    e.preventDefault();
    const token = code.replace(/\D/g, '');
    if (!supabase || token.length < 6) { setErr(t.auth.codeWrong); return; }
    setVerifying(true);
    setErr('');
    const { error } = await supabase.auth.verifyOtp({ email: values.email.trim(), token, type: 'email' });
    setVerifying(false);
    if (error) setErr(t.auth.codeWrong);
  }

  function switchMode(next: 'login' | 'signup') { setMode(next); setErr(''); setState('idle'); }

  const field = 'mt-1 w-full rounded-xl border-2 border-sun-light bg-white px-4 py-3 text-lg focus:border-sun focus:outline-none';
  return (
    <div className="mx-auto max-w-lg space-y-5">
      <h1 className="flex items-center gap-3 text-[30px] font-extrabold"><Emoji name="love-letter" size={48} />{t.auth.title}</h1>
      <p className="text-lg">{t.auth.intro}</p>
      {!supabase && <p role="alert" className="rounded-2xl border-2 border-sun bg-white p-4 text-lg font-semibold">ⓘ {t.auth.notConfigured}</p>}
      <div className="grid grid-cols-2 gap-2" role="group" aria-label={t.auth.title}>
        {(['login', 'signup'] as const).map((m) => (
          <button key={m} type="button" aria-pressed={mode === m} onClick={() => switchMode(m)} data-testid={`auth-mode-${m}`}
            className={`min-h-touch rounded-2xl px-3 text-lg font-bold ${mode === m ? 'bg-free text-white' : 'border-2 border-ink/20 bg-white'}`}>
            {m === 'login' ? t.auth.loginTab : t.auth.signupTab}
          </button>
        ))}
      </div>
      {state === 'sent' ? (
        <div className="space-y-4">
          <p role="status" className="rounded-2xl bg-free p-5 text-lg font-bold text-white">✉️ {t.auth.sent}</p>
          <form onSubmit={verify} className="space-y-3 rounded-3xl bg-white p-5 shadow-card" noValidate>
            <p className="text-lg">{t.auth.codeHint}</p>
            <label className="block text-lg font-semibold">{t.auth.codeLabel}
              <input className={`${field} tracking-[0.3em]`} value={code} onChange={(e) => setCode(e.target.value)} inputMode="numeric" autoComplete="one-time-code" maxLength={10} />
            </label>
            {err && <p role="alert" className="text-lg font-semibold text-[#B3261E]">{err}</p>}
            <button type="submit" disabled={verifying} className="min-h-[60px] w-full rounded-2xl bg-free text-btn font-bold text-white disabled:opacity-50">
              {verifying ? t.common.loading : t.auth.codeSubmit}
            </button>
            <button type="button" onClick={() => { setState('idle'); setCode(''); setErr(''); }} className="min-h-touch w-full text-lg font-semibold underline underline-offset-4">{t.auth.resend}</button>
          </form>
        </div>
      ) : mode === 'login' ? (
        <form onSubmit={submit} className="space-y-4 rounded-3xl bg-white p-5 shadow-card" noValidate>
          <p className="text-lg">{t.auth.loginIntro}</p>
          <label className="block text-lg font-semibold">{t.auth.email} *
            <input className={field} type="email" required value={values.email} onChange={(e) => setValues({ ...values, email: e.target.value })} autoComplete="email" inputMode="email" />
          </label>
          {err && <p role="alert" className="text-lg font-semibold text-[#B3261E]">{err}</p>}
          <button type="submit" disabled={!supabase || state === 'sending'} className="min-h-[60px] w-full rounded-2xl bg-free text-btn font-bold text-white disabled:opacity-50">
            {state === 'sending' ? t.common.loading : t.auth.loginSubmit}
          </button>
          {err === t.auth.notMember && (
            <button type="button" onClick={() => switchMode('signup')} className="min-h-touch w-full rounded-2xl border-2 border-free bg-white text-lg font-bold text-free">{t.auth.signupTab}</button>
          )}
        </form>
      ) : (
        <form onSubmit={submit} className="space-y-4 rounded-3xl bg-white p-5 shadow-card" noValidate>
          <label className="block text-lg font-semibold">{t.auth.name}
            <input className={field} value={values.name} maxLength={40} onChange={(e) => setValues({ ...values, name: e.target.value })} autoComplete="nickname" />
          </label>
          <label className="block text-lg font-semibold">{t.auth.email} *
            <input className={field} type="email" required value={values.email} onChange={(e) => setValues({ ...values, email: e.target.value })} autoComplete="email" inputMode="email" />
          </label>
          <div className="grid grid-cols-2 gap-3">
            <label className="block text-lg font-semibold">{t.auth.country}
              <input className={field} value={values.country} maxLength={2} placeholder="KR" onChange={(e) => setValues({ ...values, country: e.target.value })} />
            </label>
            <label className="block text-lg font-semibold">{t.auth.timezone}
              <input className={field} value={values.timezone} onChange={(e) => setValues({ ...values, timezone: e.target.value })} />
            </label>
          </div>
          {(['terms', 'privacy', 'marketing'] as const).map((k) => (
            <label key={k} className="flex min-h-touch items-center gap-3 text-lg">
              <input type="checkbox" className="h-7 w-7 accent-[#E9A23B]" checked={values[k]} onChange={(e) => setValues({ ...values, [k]: e.target.checked })} />
              {k === 'terms' ? t.auth.agreeTerms : k === 'privacy' ? t.auth.agreePrivacy : t.auth.agreeMarketing}
            </label>
          ))}
          {err && <p role="alert" className="text-lg font-semibold text-[#B3261E]">{err}</p>}
          <button type="submit" disabled={!supabase || state === 'sending'} className="min-h-[60px] w-full rounded-2xl bg-free text-btn font-bold text-white disabled:opacity-50">
            {state === 'sending' ? t.common.loading : t.auth.submit}
          </button>
          <p className="text-lg font-semibold text-free">✓ {t.auth.noPayment}</p>
          {OAUTH.length > 0 ? (
            <div className="grid gap-2">
              {OAUTH.map((p) => (
                <button key={p} type="button" onClick={() => oauth(p)} className="min-h-[56px] rounded-2xl border-2 border-ink/20 bg-white text-lg font-bold">
                  {p === 'google' ? t.auth.google : p === 'kakao' ? t.auth.kakao : t.auth.apple}
                </button>
              ))}
            </div>
          ) : <p className="text-base text-ink/80">{t.auth.oauthSoon}</p>}
        </form>
      )}
    </div>
  );
}
