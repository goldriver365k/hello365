import { Suspense, lazy, useEffect, useState } from 'react';
import { Navigate, Outlet, Route, Routes, useLocation, useParams } from 'react-router-dom';
import { I18nProvider, detectLang } from './i18n/I18nProvider';
import { LANGS, type Lang } from './lib/types';
import { cardTextReady, loadCardText } from './data/cards';
import { Layout } from './components/Layout';
import { HomePage } from './pages/HomePage';

// Only the home page ships in the first download; every other page loads when it is opened
// (and is fetched in the background as soon as the visitor starts using the page, so moving on stays instant).
const loadCardListPage = () => import('./pages/CardListPage').then((m) => ({ default: m.CardListPage }));
const CardListPage = lazy(loadCardListPage);
const loadCardPage = () => import('./pages/CardPage').then((m) => ({ default: m.CardPage }));
const CardPage = lazy(loadCardPage);
const loadCardViewPage = () => import('./pages/CardViewPage').then((m) => ({ default: m.CardViewPage }));
const CardViewPage = lazy(loadCardViewPage);
const loadFavoritesPage = () => import('./pages/FavoritesPage').then((m) => ({ default: m.FavoritesPage }));
const FavoritesPage = lazy(loadFavoritesPage);
const loadLoginPage = () => import('./pages/LoginPage').then((m) => ({ default: m.LoginPage }));
const LoginPage = lazy(loadLoginPage);
const loadMyPage = () => import('./pages/MyPage').then((m) => ({ default: m.MyPage }));
const MyPage = lazy(loadMyPage);
const loadConsentPage = () => import('./pages/ConsentPage').then((m) => ({ default: m.ConsentPage }));
const ConsentPage = lazy(loadConsentPage);
const loadAdminPage = () => import('./pages/AdminPage').then((m) => ({ default: m.AdminPage }));
const AdminPage = lazy(loadAdminPage);
const loadNotFoundPage = () => import('./pages/NotFoundPage').then((m) => ({ default: m.NotFoundPage }));
const NotFoundPage = lazy(loadNotFoundPage);
const loadNaverCallbackPage = () => import('./pages/NaverCallbackPage').then((m) => ({ default: m.NaverCallbackPage }));
const NaverCallbackPage = lazy(loadNaverCallbackPage);

// About, guide and legal pages carry long text in 10 languages — loaded only when opened.
const loadInfoPage = () => import('./pages/InfoPage').then((m) => ({ default: m.InfoPage }));
const InfoPage = lazy(loadInfoPage);
const INFO_DOCS = ['about', 'guide', 'privacy', 'terms', 'copyright'] as const;

/**
 * Fetches the code of the page a visitor lands on before the first render (main.tsx), so the page appears
 * complete in one go instead of a placeholder that then pushes the footer down.
 */
export function preloadRoute(pathname: string, search: string): Promise<unknown> {
  const [first, second] = pathname.split('/').filter(Boolean);
  if (first === 'admin') return loadAdminPage();
  if (first === 'auth') return loadNaverCallbackPage();
  if (!first || !(LANGS as string[]).includes(first)) return Promise.resolve();
  if (second === 'card') return new URLSearchParams(search).get('v') === '1' ? loadCardViewPage() : loadCardPage();
  const page: Record<string, () => Promise<unknown>> = { cards: loadCardListPage, favorites: loadFavoritesPage, login: loadLoginPage, my: loadMyPage, consent: loadConsentPage };
  if (!second) return Promise.resolve();
  if ((INFO_DOCS as readonly string[]).includes(second)) return loadInfoPage();
  return (page[second] ?? loadCardListPage)();
}

// Placeholder while a page's code loads; tall enough that the footer never jumps into view and back.
const WAIT = <p role="status" className="min-h-[70vh] py-16 text-center text-lg">…</p>;

function LangShell() {
  const { lang } = useParams();
  const loc = useLocation();
  // Shared links (…/card/<id>/?v=1) open the picture alone, without the site layout.
  const viewId = new URLSearchParams(loc.search).get('v') === '1' ? /\/card\/([^/]+)\/?$/.exec(loc.pathname)?.[1] : undefined;
  const valid = !!lang && (LANGS as string[]).includes(lang);
  // Readiness is checked on every render, so a page never renders in a language whose text is not loaded yet.
  const [, rerender] = useState(0);
  const ready = valid && cardTextReady(lang as Lang);
  useEffect(() => {
    if (valid && !ready) void loadCardText(lang as Lang).finally(() => rerender((n) => n + 1));
  }, [lang, valid, ready]);
  if (!valid) return <Navigate to={`/${detectLang()}/`} replace />;
  return (
    <I18nProvider lang={lang as Lang}>
      {viewId ? (ready ? <Suspense fallback={null}><CardViewPage id={viewId} /></Suspense> : null) : <Layout>{ready ? <Suspense fallback={WAIT}><Outlet /></Suspense> : WAIT}</Layout>}
    </I18nProvider>
  );
}

export function App() {
  useEffect(() => {
    // Warm up the pages people open next once the visitor starts using the page (first touch, click, key or scroll),
    // so the code is ready by the time they tap a card — and nothing competes with the first load.
    const events = ['pointerdown', 'keydown', 'scroll'] as const;
    const warm = () => { events.forEach((e) => window.removeEventListener(e, warm)); void loadCardPage(); void loadCardListPage(); };
    events.forEach((e) => window.addEventListener(e, warm, { once: true, passive: true }));
    return () => events.forEach((e) => window.removeEventListener(e, warm));
  }, []);
  return (
    <Suspense fallback={WAIT}>
    <Routes>
      <Route path="/" element={<Navigate to={`/${detectLang()}/`} replace />} />
      <Route path="/auth/naver" element={<NaverCallbackPage />} />
      <Route path="/admin/*" element={<I18nProvider lang="ko"><AdminPage /></I18nProvider>} />
      <Route path="/:lang" element={<LangShell />}>
        <Route index element={<HomePage />} />
        <Route path="cards" element={<CardListPage all />} />
        <Route path="card/:id" element={<CardPage />} />
        <Route path="favorites" element={<FavoritesPage />} />
        {/* Paid plans are disabled in the free-service phase: old links go to the guide. */}
        <Route path="pricing" element={<Navigate to="../guide" relative="path" replace />} />
        <Route path="refund" element={<Navigate to="../guide" relative="path" replace />} />
        <Route path="login" element={<LoginPage />} />
        <Route path="my" element={<MyPage />} />
        <Route path="consent/:token" element={<ConsentPage />} />
        {INFO_DOCS.map((d) => (
          <Route key={d} path={d} element={<InfoPage doc={d} />} />
        ))}
        <Route path=":category" element={<CardListPage />} />
        <Route path="*" element={<NotFoundPage />} />
      </Route>
    </Routes>
    </Suspense>
  );
}
