import { useState, type FormEvent } from 'react';
import { LOCALES } from '../lib/locales';
import { Navigate, useNavigate, useSearchParams } from 'react-router-dom';
import { useI18n } from '../i18n/I18nProvider';
import { useAuth } from '../lib/auth';
import { useHead } from '../lib/head';
import { supabase } from '../lib/supabase';
import { track } from '../lib/analytics';
import { Emoji } from '../components/Emoji';
import { linkNewAccount } from '../lib/helloLife';
import { startSocial, useSocialProviders, type SocialProvider } from '../lib/socialAuth';


export function LoginPage() {
  const { t, lang, path } = useI18n();
  const { userId } = useAuth();
  const tz = Intl.DateTimeFormat().resolvedOptions().timeZone || 'UTC';
  // Country/time zone are auto-detected from the browser and can be edited.
  const region = (navigator.languages ?? [navigator.language]).map((l) => l.split('-')[1]).find((r) => r && r.length === 2)?.toUpperCase();
  const [values, setValues] = useState({ name: '', email: '', country: region ?? LOCALES[lang].region, timezone: tz, terms: false, privacy: false, marketing: false });
  const [params] = useSearchParams();
  // Email + password, no confirmation mail: a member who signed up on a computer logs in on a phone the same way.
  const [mode, setMode] = useState<'login' | 'signup'>(params.get('signup') === '1' ? 'signup' : 'login');
  const [password, setPassword] = useState('');
  const [state, setState] = useState<'idle' | 'sending' | 'sent' | 'error'>('idle');
  const [err, setErr] = useState('');
  const { providers, naverClientId } = useSocialProviders();
  const navigate = useNavigate();
  useHead({ title: t.auth.title, lang, path: `/${lang}/login/`, noindex: true });
  if (userId) return <Navigate to={path('my/')} replace />;

  // Social buttons: the consent line beside them is the agreement for a first sign-in (recorded after return).
  async function social(provider: SocialProvider) {
    setErr('');
    await startSocial(provider, {
      terms: true, privacy: true, marketing: mode === 'signup' && values.marketing,
      language: lang, country: values.country, timezone: values.timezone, name: values.name.trim() || undefined,
    }, naverClientId);
  }

  async function submit(e: FormEvent) {
    e.preventDefault();
    const login = mode === 'login';
    const email = values.email.trim();
    if (!email || !password || (!login && (!values.terms || !values.privacy))) { setErr(t.auth.required); return; }
    if (password.length < 6) { setErr(t.auth.pwShort); return; }
    if (!supabase) return;
    setState('sending');
    setErr('');
    if (login) {
      const { error } = await supabase.auth.signInWithPassword({ email, password });
      if (error) { setState('error'); setErr(error.code === 'invalid_credentials' || error.status === 400 ? t.auth.notMember : error.message); return; }
      track('login', { method: 'password' });
      navigate(path('my/'), { replace: true });
      return;
    }
    const { data, error } = await supabase.auth.signUp({
      email, password,
      options: {
        emailRedirectTo: `${window.location.origin}${path('my/')}`,
        // Saved to auth.users.raw_user_meta_data; the handle_new_user() trigger copies it into `profiles`.
        data: {
          display_name: values.name.trim().slice(0, 40), language: lang, country: values.country.slice(0, 2).toUpperCase(),
          timezone: values.timezone, agreed_terms: true, agreed_privacy: true, marketing_opt_in: values.marketing,
        },
      },
    });
    // An existing email comes back as an error or as a user with no identities.
    if (error?.code === 'user_already_exists' || (!error && data.user && data.user.identities?.length === 0)) {
      setState('error'); setErr(t.auth.alreadyMember); setMode('login'); return;
    }
    if (error) { setState('error'); setErr(error.code === 'weak_password' ? t.auth.pwShort : error.message); return; }
    track('sign_up', { method: 'password' });
    // The sign-up screen says so: a new account also joins the HelloLife365 member list (name + email).
    if (data.user) void linkNewAccount(data.user, values.name, lang);
    if (data.session) navigate(path('my/'), { replace: true });
    else setState('sent'); // only if the project still requires email confirmation
  }

  async function forgot() {
    const email = values.email.trim();
    if (!email) { setErr(t.auth.required); return; }
    if (!supabase) return;
    const { error } = await supabase.auth.resetPasswordForEmail(email, { redirectTo: `${window.location.origin}${path('my/')}` });
    if (error) {
      const mailIssue = ['email_address_not_authorized', 'over_email_send_rate_limit'].includes(error.code ?? '') || error.status === 429 || (error.status ?? 0) >= 500;
      setErr(mailIssue ? t.auth.emailNotReady : error.message); return;
    }
    setErr(''); setState('sent');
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
      {providers.length > 0 && state !== 'sent' && (
        <div className="space-y-3 rounded-3xl bg-white p-5 shadow-card" data-testid="social-login">
          {providers.map((p) => (
            <button key={p} type="button" onClick={() => void social(p)}
              className="flex min-h-[60px] w-full items-center justify-center gap-3 rounded-2xl border-2 border-ink/20 bg-white px-4 text-lg font-bold text-ink hover:border-ink/40">
              <SocialLogo provider={p} />
              {p === 'google' ? t.auth.google : p === 'naver' ? t.auth.naver : t.auth.kakao}
            </button>
          ))}
          <p className="text-base text-ink/80">{t.auth.socialNote}</p>
          <p className="text-base text-ink/80" data-testid="hl-note-social">{t.auth.hlNote}</p>
          <p className="flex items-center gap-3 pt-1 text-lg text-ink/70" aria-hidden="true"><span className="h-px flex-1 bg-ink/15" />{t.auth.or}<span className="h-px flex-1 bg-ink/15" /></p>
        </div>
      )}
      {state === 'sent' ? (
        <p role="status" className="rounded-2xl bg-free p-5 text-lg font-bold text-white">✉️ {mode === 'login' ? t.auth.resetSent : t.auth.sent}</p>
      ) : mode === 'login' ? (
        <form onSubmit={submit} className="space-y-4 rounded-3xl bg-white p-5 shadow-card" noValidate>
          <p className="text-lg">{t.auth.loginIntro}</p>
          <label className="block text-lg font-semibold">{t.auth.email} *
            <input className={field} type="email" required value={values.email} onChange={(e) => setValues({ ...values, email: e.target.value })} autoComplete="email" inputMode="email" />
          </label>
          <label className="block text-lg font-semibold">{t.auth.password} *
            <input className={field} type="password" required minLength={6} value={password} onChange={(e) => setPassword(e.target.value)} autoComplete="current-password" />
          </label>
          {err && <p role="alert" className="text-lg font-semibold text-[#B3261E]">{err}</p>}
          <button type="submit" disabled={!supabase || state === 'sending'} className="min-h-[60px] w-full rounded-2xl bg-free text-btn font-bold text-white disabled:opacity-50">
            {state === 'sending' ? t.common.loading : t.auth.loginSubmit}
          </button>
          {err === t.auth.notMember && (
            <button type="button" onClick={() => switchMode('signup')} className="min-h-touch w-full rounded-2xl border-2 border-free bg-white text-lg font-bold text-free">{t.auth.signupTab}</button>
          )}
          <button type="button" onClick={forgot} className="min-h-touch w-full text-lg font-semibold underline underline-offset-4">{t.auth.forgot}</button>
        </form>
      ) : (
        <form onSubmit={submit} className="space-y-4 rounded-3xl bg-white p-5 shadow-card" noValidate>
          <p className="text-lg">{t.auth.signupIntro}</p>
          <label className="block text-lg font-semibold">{t.auth.name}
            <input className={field} value={values.name} maxLength={40} onChange={(e) => setValues({ ...values, name: e.target.value })} autoComplete="nickname" />
          </label>
          <label className="block text-lg font-semibold">{t.auth.email} *
            <input className={field} type="email" required value={values.email} onChange={(e) => setValues({ ...values, email: e.target.value })} autoComplete="email" inputMode="email" />
          </label>
          <label className="block text-lg font-semibold">{t.auth.password} *
            <input className={field} type="password" required minLength={6} value={password} onChange={(e) => setPassword(e.target.value)} autoComplete="new-password" />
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
            {state === 'sending' ? t.common.loading : t.auth.signupSubmit}
          </button>
          <p className="text-lg font-semibold text-free">✓ {t.auth.noPayment}</p>
          <p className="text-lg text-ink/80" data-testid="hl-note">{t.auth.hlNote}</p>
        </form>
      )}
    </div>
  );
}

/** Official marks, unmodified: Google "G" (four colours) and the Naver "N" on Naver green. */
function SocialLogo({ provider }: { provider: SocialProvider }) {
  if (provider === 'google') return (
    <svg width="26" height="26" viewBox="0 0 48 48" aria-hidden="true">
      <path fill="#EA4335" d="M24 9.5c3.54 0 6.71 1.22 9.21 3.6l6.85-6.85C35.9 2.38 30.47 0 24 0 14.62 0 6.51 5.38 2.56 13.22l7.98 6.19C12.43 13.72 17.74 9.5 24 9.5z" />
      <path fill="#4285F4" d="M46.98 24.55c0-1.57-.15-3.09-.38-4.55H24v9.02h12.94c-.58 2.96-2.26 5.48-4.78 7.18l7.73 6c4.51-4.18 7.09-10.36 7.09-17.65z" />
      <path fill="#FBBC05" d="M10.53 28.59c-.48-1.45-.76-2.99-.76-4.59s.27-3.14.76-4.59l-7.98-6.19C.92 16.46 0 20.12 0 24c0 3.88.92 7.54 2.56 10.78l7.97-6.19z" />
      <path fill="#34A853" d="M24 48c6.48 0 11.93-2.13 15.89-5.81l-7.73-6c-2.15 1.45-4.92 2.3-8.16 2.3-6.26 0-11.57-4.22-13.47-9.91l-7.98 6.19C6.51 42.62 14.62 48 24 48z" />
    </svg>
  );
  if (provider === 'naver') return (
    <span className="flex h-[26px] w-[26px] items-center justify-center rounded-[5px] bg-[#03C75A]" aria-hidden="true">
      <svg width="14" height="14" viewBox="0 0 24 24"><path fill="#FFFFFF" d="M16.273 12.845 7.376 0H0v24h7.726V11.156L16.624 24H24V0h-7.727v12.845Z" /></svg>
    </span>
  );
  return (
    <span className="flex h-[26px] w-[26px] items-center justify-center rounded-[5px] bg-[#FEE500]" aria-hidden="true">
      <svg width="16" height="16" viewBox="0 0 24 24"><path fill="#191919" d="M12 3C6.48 3 2 6.58 2 11c0 2.85 1.86 5.35 4.66 6.77-.15.53-.97 3.4-1 3.63 0 0-.02.17.09.24.11.06.24.01.24.01.32-.04 3.66-2.4 4.24-2.81.57.08 1.16.12 1.77.12 5.52 0 10-3.58 10-8S17.52 3 12 3z" /></svg>
    </span>
  );
}
