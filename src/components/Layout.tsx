import { useEffect, useRef, useState, type ReactNode } from 'react';
import { Link, NavLink, useLocation, useNavigate } from 'react-router-dom';
import { BookOpen, ChevronDown, ExternalLink, Globe, Heart, Home, LayoutGrid, LogIn, LogOut, Mail, Menu, Sparkles, User, UserPlus, X, type LucideIcon } from 'lucide-react';
import { useI18n, LANG_KEY } from '../i18n/I18nProvider';
import { useAuth } from '../lib/auth';
import { safeStorage } from '../lib/storage';
import { LANGS } from '../lib/types';
import { LOCALES } from '../lib/locales';
import { analyticsAvailable, analyticsConsent, initAnalytics, setAnalyticsConsent, track, trackPage } from '../lib/analytics';
import { adConsent, adsConfigured, setAdConsent } from '../lib/ads';
import { useMotionPref } from '../lib/motionPref';
import { AdSlot } from './AdSlot';
import { Logo } from './Logo';
import { UpdatePrompt } from './UpdatePrompt';

const CONTACT = 'goldriver365@gmail.com';
const DIGISTEP = 'https://digistep365.com/?utm_source=hellocard365&utm_medium=referral&utm_campaign=crosspromo';

function MenuItem({ to, icon: Icon, label, onClick }: { to?: string; icon: LucideIcon; label: string; onClick?: () => void }) {
  const cls = 'flex min-h-[56px] w-full items-center gap-3 rounded-2xl bg-cream px-4 text-lg font-semibold transition-colors hover:bg-sun-light';
  const inner = <><Icon size={24} aria-hidden="true" className="shrink-0 text-sun-dark" />{label}</>;
  return to ? <Link className={cls} to={to}>{inner}</Link> : <button type="button" className={cls} onClick={onClick}>{inner}</button>;
}

// HelloLife365 홈으로 가는 줄(맨 위). 문구는 이 파일 안에서 20개 언어로 관리한다.
const HL_BACK: Record<string, string> = {
  ko: '홈으로 가기', en: 'Back to home', ja: 'ホームへ', zh: '返回首页', tw: '回首頁', es: 'Ir al inicio', vi: 'Về trang chủ', pt: 'Voltar ao início',
  id: 'Ke beranda', fr: "Retour à l'accueil", th: 'กลับหน้าแรก', hi: 'होम पर जाएँ', de: 'Zur Startseite', it: 'Vai alla home', ru: 'На главную',
  tr: 'Ana sayfaya dön', ms: 'Kembali ke laman utama', fil: 'Bumalik sa home', bn: 'হোমে ফিরুন', ar: 'العودة إلى الرئيسية',
};

function HomeBar() {
  const { lang } = useI18n();
  const label = HL_BACK[lang] ?? HL_BACK.en;
  return (
    <div className="hl-bar">
      <a href="https://hellolife365.com" aria-label={`HelloLife365 ${label}`}>
        <span className="hl-txt">
          <span className="hl-t">
            <span aria-hidden="true">🏠</span>
            <b>HelloLife365</b>{' '}
            <span className="hl-sub">{label}</span>
          </span>
          <span className="hl-run" aria-hidden="true">
            <svg className="hl-rab" viewBox="0 0 56 56" width="44" height="44" focusable="false">
              <ellipse cx="20" cy="14" rx="5" ry="12" fill="#fff" stroke="#18483F" strokeWidth="2.5" />
              <ellipse cx="36" cy="14" rx="5" ry="12" fill="#fff" stroke="#18483F" strokeWidth="2.5" />
              <ellipse cx="20" cy="15" rx="2" ry="7" fill="#FFB7C3" />
              <ellipse cx="36" cy="15" rx="2" ry="7" fill="#FFB7C3" />
              <circle cx="28" cy="35" r="17" fill="#fff" stroke="#18483F" strokeWidth="2.5" />
              <circle cx="22" cy="33" r="2.2" fill="#18483F" />
              <circle cx="34" cy="33" r="2.2" fill="#18483F" />
              <path d="M25 40q3 3 6 0" fill="none" stroke="#18483F" strokeWidth="2.2" strokeLinecap="round" />
              <path d="M14 46q14 8 28 0" fill="none" stroke="#F2B100" strokeWidth="5" strokeLinecap="round" />
            </svg>
          </span>
        </span>
      </a>
    </div>
  );
}

function Header() {
  const { t, lang, path } = useI18n();
  const { userId, signOut } = useAuth();
  const [open, setOpen] = useState(false);
  const nav = useNavigate();
  const loc = useLocation();

  useEffect(() => setOpen(false), [loc.pathname]);

  function switchLang(next: string) {
    safeStorage.set(LANG_KEY, next);
    track('language_change', { lang: next });
    nav(loc.pathname.replace(new RegExp(`^/(${LANGS.join('|')})(?=/|$)`), `/${next}`) + loc.search);
  }

  return (
    <header className="sticky top-0 z-40 border-b border-sun-light/80 bg-cream">
      <div className="mx-auto flex max-w-6xl items-center justify-between gap-2 px-3 py-2 min-[400px]:px-4">
        <Link to={path()} aria-label="HelloCard365 home" className="hl-sign flex min-h-touch shrink-0 items-center"><Logo compact /></Link>
        <nav aria-label="main" className={`hidden items-center gap-1 ${NAV_FROM[lang] ?? 'xl:flex'}`}>
          {([['', t.nav.home, Home], ['cards/', t.nav.all, LayoutGrid], ['favorites/', t.nav.favorites, Heart], ['guide/', t.nav.guide, BookOpen]] as const).map(([to, l, Icon]) => (
            <NavLink key={to} to={path(to)} end={to === ''}
              className={({ isActive }) => `flex min-h-touch items-center gap-1.5 whitespace-nowrap rounded-full px-3 text-lg font-semibold transition-colors ${isActive ? 'bg-sun-light text-sun-deep' : 'hover:bg-white'}`}>
              <Icon size={20} aria-hidden="true" />{l}
            </NavLink>
          ))}
        </nav>
        <div className="flex shrink-0 items-center gap-1.5 min-[400px]:gap-2">
          <label className="sr-only" htmlFor="lang-select">{t.nav.language}</label>
          {/* Compact language picker: globe + native select (sized to the current language, not the longest name). */}
          <span className="relative flex items-center">
            <Globe size={20} aria-hidden="true" className="pointer-events-none absolute left-2.5 hidden text-sun-dark sm:block" />
            <select id="lang-select" value={lang} onChange={(e) => switchLang(e.target.value)}
              className="min-h-touch w-[88px] cursor-pointer rounded-xl border-2 border-sun-light bg-white px-1 text-lg transition-colors hover:border-sun sm:w-[168px] sm:appearance-none sm:pl-9 sm:pr-7">
              {LANGS.map((l) => <option key={l} value={l}>{LOCALES[l].label}</option>)}
            </select>
            <ChevronDown size={18} aria-hidden="true" className="pointer-events-none absolute right-2 hidden text-ink/60 sm:block" />
          </span>
          <Link to={path(userId ? 'my/' : 'login/')} className="hidden min-h-touch items-center gap-2 rounded-xl bg-white px-3 text-lg font-semibold shadow-sm sm:flex">
            {userId ? <User size={20} aria-hidden="true" /> : <LogIn size={20} aria-hidden="true" />}{userId ? t.nav.my : t.nav.login}
          </Link>
          <button type="button" aria-expanded={open} aria-controls="main-menu" onClick={() => setOpen((v) => !v)} aria-label={t.nav.menu}
            className="flex min-h-touch min-w-touch items-center justify-center gap-1 whitespace-nowrap rounded-[14px] border-2 border-sun-light bg-white px-3 text-[18px] font-bold text-ink transition-colors hover:border-sun">
            {open ? <X size={24} aria-hidden="true" /> : <Menu size={24} aria-hidden="true" />}<span className="hidden sm:inline">{t.nav.menu}</span>
          </button>
        </div>
      </div>
        {open && (
          <nav id="main-menu"
            className="border-t border-sun-light bg-white shadow-card motion-safe:animate-drop">
            <ul className="mx-auto grid max-w-6xl grid-cols-1 gap-2 p-4 sm:grid-cols-2 lg:grid-cols-3">
              <li><MenuItem to={path('cards/')} icon={LayoutGrid} label={t.nav.all} /></li>
              <li><MenuItem to={path('favorites/')} icon={Heart} label={t.nav.favorites} /></li>
              <li><MenuItem to={path('guide/')} icon={BookOpen} label={t.nav.guide} /></li>
              {userId ? (
                <>
                  <li><MenuItem to={path('my/')} icon={User} label={t.nav.my} /></li>
                  <li><MenuItem icon={LogOut} label={t.nav.logout} onClick={() => signOut()} /></li>
                </>
              ) : (
                <>
                  <li><MenuItem to={path('login/')} icon={LogIn} label={t.nav.login} /></li>
                  <li><MenuItem to={path('login/?signup=1')} icon={UserPlus} label={t.nav.signup} /></li>
                </>
              )}
            </ul>
          </nav>
        )}
    </header>
  );
}

function BottomNav() {
  const { t, path } = useI18n();
  const items = [
    { to: path(), label: t.nav.home, Icon: Home, end: true },
    { to: path('cards/'), label: t.nav.all, Icon: LayoutGrid },
    { to: path('favorites/'), label: t.nav.favorites, Icon: Heart },
    { to: path('my/'), label: t.nav.my, Icon: User },
  ];
  return (
    <nav aria-label="bottom" className="fixed inset-x-0 bottom-0 z-40 border-t border-sun-light bg-white pb-[env(safe-area-inset-bottom)] shadow-[0_-4px_16px_rgba(120,80,20,0.08)] xl:hidden">
      <ul className="mx-auto grid max-w-5xl grid-cols-4">
        {items.map(({ to, label, Icon, end }) => (
          <li key={to}>
            <NavLink to={to} end={end}
              className={({ isActive }) => `flex min-h-[64px] flex-col items-center justify-center gap-1 text-[16px] font-semibold ${isActive ? 'text-sun-dark' : 'text-ink'}`}>
              {({ isActive }) => (
                <>
                  <span className={`flex h-8 w-14 items-center justify-center rounded-full transition-colors ${isActive ? 'bg-sun-light' : ''}`}>
                    <Icon size={24} aria-hidden="true" strokeWidth={isActive ? 2.6 : 2} />
                  </span>
                  {label}
                </>
              )}
            </NavLink>
          </li>
        ))}
      </ul>
    </nav>
  );
}

/** Width from which the inline menu fits, per language (label length differs a lot); below it the Menu button covers it. */
const NAV_FROM: Partial<Record<string, string>> = { ja: 'min-[1400px]:flex', id: 'min-[1400px]:flex', th: 'min-[1400px]:flex', hi: 'min-[1400px]:flex', es: '2xl:flex', vi: '2xl:flex', pt: '2xl:flex', fr: 'min-[1600px]:flex', de: '2xl:flex', it: '2xl:flex', ru: 'min-[1600px]:flex', tr: '2xl:flex', ms: '2xl:flex', fil: 'min-[1600px]:flex', bn: 'min-[1600px]:flex', ar: '2xl:flex' };

export function MotionToggle({ className = '' }: { className?: string }) {
  const { t } = useI18n();
  const [on, set] = useMotionPref();
  return (
    <button type="button" onClick={() => set(!on)} aria-pressed={on}
      className={`inline-flex min-h-touch items-center gap-2 rounded-xl border-2 border-sun-light bg-white px-4 text-lg font-semibold transition-colors hover:border-sun ${className}`}>
      <Sparkles size={22} aria-hidden="true" className={on ? 'text-sun-dark' : 'text-ink/50'} />
      {on ? t.share.motionOff : t.share.motionOn}
    </button>
  );
}

function Footer() {
  const { t, path, lang } = useI18n();
  const links: [string, string][] = [
    ['about/', t.footer.about], ['guide/', t.footer.guide], ['privacy/', t.footer.privacy],
    ['terms/', t.footer.terms], ['copyright/', t.footer.copyright],
  ];
  return (
    <footer className="mt-16 border-t border-sun-light bg-[#FFF8EC] pb-28 pt-10 xl:pb-12">
      <div className="mx-auto max-w-6xl space-y-5 px-4">
        <AdSlot slot="footer" className="mt-0" />
        <div className="flex flex-col gap-3 sm:flex-row sm:items-end sm:justify-between">
          <div className="space-y-2"><Logo /><p className="text-lg">{t.slogan}</p></div>
          <MotionToggle className="self-start sm:self-auto" />
        </div>
        <ul className="flex flex-wrap gap-x-5 gap-y-3 text-lg">
          {links.map(([to, label]) => <li key={to}><Link className="underline decoration-sun underline-offset-4 hover:text-sun-dark" to={path(to)}>{label}</Link></li>)}
        </ul>
        <p className="flex flex-wrap items-center gap-2 text-lg"><Mail size={20} aria-hidden="true" /> {t.footer.contact}: <a className="underline" href={`mailto:${CONTACT}`}>{CONTACT}</a></p>
        <a href={DIGISTEP} target="_blank" rel="noopener" onClick={() => track('outbound_digistep', { lang })}
          className="inline-flex min-h-touch items-center gap-2 rounded-xl bg-white px-4 text-lg font-semibold shadow-sm">
          {t.footer.digistep} <ExternalLink size={18} aria-hidden="true" />
        </a>
        <p className="text-base text-ink/80">© {new Date().getFullYear()} HelloCard365 · Emoji: Microsoft Fluent Emoji (MIT)</p>
      </div>
    </footer>
  );
}

const undecided = () => (analyticsAvailable && analyticsConsent() === null) || (adsConfigured && adConsent() === null);
const choose = (v: 'granted' | 'denied') => { if (analyticsAvailable) setAnalyticsConsent(v); if (adsConfigured) setAdConsent(v); };

function CookieBar() {
  const { t, lang } = useI18n();
  const [show, setShow] = useState(undecided);
  // Pre-rendered pages already painted this bar (scripts/prerender.mjs, outside #root). The app keeps that element
  // while the language matches, so the page does not paint the same bar twice; its buttons report the choice here.
  const [pre, setPre] = useState(() => (typeof document === 'undefined' ? null : document.getElementById('pre-cookie')));
  useEffect(() => { initAnalytics(); }, []);
  useEffect(() => {
    if (!pre) return;
    if (pre.dataset.lang !== lang) { pre.remove(); setPre(null); return; }
    const onPick = (e: Event) => { choose((e as CustomEvent<'granted' | 'denied'>).detail); setShow(false); };
    window.addEventListener('hc365:consent', onPick);
    return () => window.removeEventListener('hc365:consent', onPick);
  }, [pre, lang]);
  if (!show || (pre && pre.dataset.lang === lang)) return null;
  // One simple bar for analytics + ad cookies (no full-screen popup). Declining keeps every feature working.
  const pick = (v: 'granted' | 'denied') => { choose(v); setShow(false); };
  return (
    <div className="fixed inset-x-0 bottom-[72px] z-40 px-3 xl:bottom-4">
      <div className="mx-auto flex max-w-3xl flex-col gap-3 rounded-2xl bg-white p-4 shadow-card sm:flex-row sm:items-center">
        <p className="flex-1 text-lg">{t.cookie.text}</p>
        <div className="flex gap-2">
          <button className="min-h-touch rounded-xl bg-free px-5 text-lg font-bold text-white" onClick={() => pick('granted')}>{t.cookie.accept}</button>
          <button className="min-h-touch rounded-xl border-2 border-ink/30 px-5 text-lg" onClick={() => pick('denied')}>{t.cookie.decline}</button>
        </div>
      </div>
    </div>
  );
}

export function Layout({ children }: { children: ReactNode }) {
  const loc = useLocation();
  const { lang } = useI18n();
  useEffect(() => { window.scrollTo(0, 0); trackPage(loc.pathname, lang); }, [loc.pathname, lang]);
  // Soft fade between pages — only after the visitor moves (the first page appears at once) and only when motion is on.
  const firstPath = useRef(loc.pathname);
  const [motion] = useMotionPref();
  const fade = motion && loc.pathname !== firstPath.current;
  return (
    <>
      <div className="min-h-screen bg-cream text-ink">
        <a href="#main" className="sr-only focus:not-sr-only focus:absolute focus:z-50 focus:bg-white focus:p-3">Skip to content</a>
        <HomeBar />
        <Header />
        <main id="main" key={fade ? loc.pathname : undefined} className={`mx-auto max-w-6xl px-4 pb-8 pt-4 ${fade ? 'page-in' : ''}`}>{children}</main>
        <Footer />
        <BottomNav />
        <CookieBar />
        <UpdatePrompt />
      </div>
    </>
  );
}
