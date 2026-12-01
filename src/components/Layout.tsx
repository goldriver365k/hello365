import { useEffect, useState, type ReactNode } from 'react';
import { Link, NavLink, useLocation, useNavigate } from 'react-router-dom';
import { useI18n, LANG_KEY } from '../i18n/I18nProvider';
import { useAuth } from '../lib/auth';
import { safeStorage } from '../lib/storage';
import { LANGS } from '../lib/types';
import { analyticsAvailable, analyticsConsent, initAnalytics, setAnalyticsConsent, track, trackPage } from '../lib/analytics';
import { adConsent, adsConfigured, setAdConsent } from '../lib/ads';
import { AdSlot } from './AdSlot';
import { Logo } from './Logo';
import { UpdatePrompt } from './UpdatePrompt';

const CONTACT = 'goldriver365@gmail.com';
const DIGISTEP = 'https://digistep365.com/?utm_source=hellocard365&utm_medium=referral&utm_campaign=crosspromo';
const LANG_LABEL = { ko: '한국어', en: 'English' } as const;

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
    nav(loc.pathname.replace(/^\/(ko|en)(?=\/|$)/, `/${next}`) + loc.search);
  }

  return (
    <header className="sticky top-0 z-40 border-b border-sun-light bg-cream/95 backdrop-blur">
      <div className="mx-auto flex max-w-5xl items-center justify-between gap-2 px-4 py-2">
        <Link to={path()} aria-label="HelloCard365 home" className="min-h-touch flex items-center"><Logo compact /></Link>
        <nav aria-label="main" className="hidden items-center gap-1 lg:flex">
          {[['', t.nav.home], ['cards/', t.nav.all], ['favorites/', t.nav.favorites], ['guide/', t.nav.guide]].map(([to, l]) => (
            <NavLink key={to} to={path(to)} end={to === ''}
              className={({ isActive }) => `flex min-h-touch items-center rounded-xl px-3 text-lg font-semibold ${isActive ? 'bg-sun-light text-sun-dark' : 'hover:bg-white'}`}>{l}</NavLink>
          ))}
        </nav>
        <div className="flex items-center gap-2">
          <label className="sr-only" htmlFor="lang-select">{t.nav.language}</label>
          <select id="lang-select" value={lang} onChange={(e) => switchLang(e.target.value)}
            className="min-h-touch rounded-xl border-2 border-sun-light bg-white px-2 text-lg">
            {LANGS.map((l) => <option key={l} value={l}>{LANG_LABEL[l]}</option>)}
          </select>
          {userId ? (
            <Link to={path('my/')} className="hidden min-h-touch items-center rounded-xl bg-white px-3 text-lg font-semibold sm:flex">
              {t.nav.my}
            </Link>
          ) : (
            <Link to={path('login/')} className="hidden min-h-touch items-center rounded-xl bg-white px-3 text-lg font-semibold sm:flex">{t.nav.login}</Link>
          )}
          <button type="button" aria-expanded={open} aria-controls="main-menu" onClick={() => setOpen((v) => !v)}
            aria-label={t.nav.menu} className="flex min-h-touch min-w-touch items-center justify-center whitespace-nowrap rounded-xl bg-sun px-3 text-lg font-bold text-white">
            ☰ <span className="ml-1 hidden sm:inline">{t.nav.menu}</span>
          </button>
        </div>
      </div>
      {open && (
        <nav id="main-menu" className="border-t border-sun-light bg-white">
          <ul className="mx-auto grid max-w-5xl grid-cols-2 gap-2 p-4 text-lg font-semibold">
            <li><Link className="block rounded-xl bg-cream px-4 py-3" to={path('cards/')}>{t.nav.all}</Link></li>
            <li><Link className="block rounded-xl bg-cream px-4 py-3" to={path('favorites/')}>{t.nav.favorites}</Link></li>
            <li><Link className="block rounded-xl bg-cream px-4 py-3" to={path('guide/')}>{t.nav.guide}</Link></li>
            {userId ? (
              <>
                <li><Link className="block rounded-xl bg-cream px-4 py-3" to={path('my/')}>{t.nav.my}</Link></li>
                <li><button type="button" className="w-full rounded-xl bg-cream px-4 py-3 text-left" onClick={() => signOut()}>{t.nav.logout}</button></li>
              </>
            ) : (
              <>
                <li><Link className="block rounded-xl bg-cream px-4 py-3" to={path('login/')}>{t.nav.login}</Link></li>
                <li><Link className="block rounded-xl bg-cream px-4 py-3" to={path('login/?signup=1')}>{t.nav.signup}</Link></li>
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
    { to: path(), label: t.nav.home, icon: '🏠', end: true },
    { to: path('cards/'), label: t.nav.all, icon: '🖼️' },
    { to: path('favorites/'), label: t.nav.favorites, icon: '♡' },
    { to: path('my/'), label: t.nav.my, icon: '👤' },
  ];
  return (
    <nav aria-label="bottom" className="fixed inset-x-0 bottom-0 z-40 border-t border-sun-light bg-white pb-[env(safe-area-inset-bottom)] lg:hidden">
      <ul className="mx-auto grid max-w-5xl grid-cols-4">
        {items.map((it) => (
          <li key={it.to}>
            <NavLink to={it.to} end={it.end}
              className={({ isActive }) => `flex min-h-[64px] flex-col items-center justify-center text-[16px] font-semibold ${isActive ? 'text-sun-dark' : 'text-ink'}`}>
              <span aria-hidden="true" className="text-[24px] leading-none">{it.icon}</span>
              {it.label}
            </NavLink>
          </li>
        ))}
      </ul>
    </nav>
  );
}

function Footer() {
  const { t, path, lang } = useI18n();
  const links: [string, string][] = [
    ['about/', t.footer.about], ['guide/', t.footer.guide], ['privacy/', t.footer.privacy],
    ['terms/', t.footer.terms], ['copyright/', t.footer.copyright],
  ];
  return (
    <footer className="mt-12 border-t border-sun-light bg-sun-light/40 pb-28 pt-8 lg:pb-10">
      <div className="mx-auto max-w-5xl space-y-4 px-4">
        <AdSlot slot="footer" className="mt-0" />
        <Logo />
        <p className="text-lg">{t.slogan}</p>
        <ul className="flex flex-wrap gap-x-5 gap-y-3 text-lg">
          {links.map(([to, label]) => <li key={to}><Link className="underline underline-offset-4" to={path(to)}>{label}</Link></li>)}
        </ul>
        <p className="text-lg">{t.footer.contact}: <a className="underline" href={`mailto:${CONTACT}`}>{CONTACT}</a></p>
        <a href={DIGISTEP} target="_blank" rel="noopener" onClick={() => track('outbound_digistep', { lang })}
          className="inline-flex min-h-touch items-center rounded-xl bg-white px-4 text-lg font-semibold shadow">
          {t.footer.digistep} ↗
        </a>
        <p className="text-base text-ink/80">© {new Date().getFullYear()} HelloCard365</p>
      </div>
    </footer>
  );
}

function CookieBar() {
  const { t } = useI18n();
  const [show, setShow] = useState((analyticsAvailable && analyticsConsent() === null) || (adsConfigured && adConsent() === null));
  useEffect(() => { initAnalytics(); }, []);
  if (!show) return null;
  // One simple bar for analytics + ad cookies (no full-screen popup). Declining keeps every feature working.
  const choose = (v: 'granted' | 'denied') => { if (analyticsAvailable) setAnalyticsConsent(v); if (adsConfigured) setAdConsent(v); setShow(false); };
  return (
    <div className="fixed inset-x-0 bottom-[72px] z-40 px-3">
      <div className="mx-auto flex max-w-3xl flex-col gap-3 rounded-2xl bg-white p-4 shadow-card sm:flex-row sm:items-center">
        <p className="flex-1 text-lg">{t.cookie.text}</p>
        <div className="flex gap-2">
          <button className="min-h-touch rounded-xl bg-free px-5 text-lg font-bold text-white" onClick={() => choose('granted')}>{t.cookie.accept}</button>
          <button className="min-h-touch rounded-xl border-2 border-ink/30 px-5 text-lg" onClick={() => choose('denied')}>{t.cookie.decline}</button>
        </div>
      </div>
    </div>
  );
}

export function Layout({ children }: { children: ReactNode }) {
  const loc = useLocation();
  const { lang } = useI18n();
  useEffect(() => { window.scrollTo(0, 0); trackPage(loc.pathname, lang); }, [loc.pathname, lang]);
  return (
    <div className="min-h-screen bg-cream text-ink">
      <a href="#main" className="sr-only focus:not-sr-only focus:absolute focus:z-50 focus:bg-white focus:p-3">Skip to content</a>
      <Header />
      <main id="main" className="mx-auto max-w-5xl px-4 pb-8 pt-4">{children}</main>
      <Footer />
      <BottomNav />
      <CookieBar />
      <UpdatePrompt />
    </div>
  );
}
