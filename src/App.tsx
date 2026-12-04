import { Suspense, lazy, useEffect, useState } from 'react';
import { Navigate, Outlet, Route, Routes, useLocation, useParams } from 'react-router-dom';
import { I18nProvider, detectLang } from './i18n/I18nProvider';
import { LANGS, type Lang } from './lib/types';
import { cardTextReady, loadCardText } from './data/cards';
import { Layout } from './components/Layout';
import { HomePage } from './pages/HomePage';
import { CardListPage } from './pages/CardListPage';
import { CardPage } from './pages/CardPage';
import { CardViewPage } from './pages/CardViewPage';
import { FavoritesPage } from './pages/FavoritesPage';
import { LoginPage } from './pages/LoginPage';
import { MyPage } from './pages/MyPage';
import { ConsentPage } from './pages/ConsentPage';
import { AdminPage } from './pages/AdminPage';
import { NotFoundPage } from './pages/NotFoundPage';
import { NaverCallbackPage } from './pages/NaverCallbackPage';

// About, guide and legal pages carry long text in 10 languages — loaded only when opened.
const InfoPage = lazy(() => import('./pages/InfoPage').then((m) => ({ default: m.InfoPage })));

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
      {viewId ? (ready ? <CardViewPage id={viewId} /> : null) : <Layout>{ready ? <Outlet /> : <p role="status" className="py-16 text-center text-lg">…</p>}</Layout>}
    </I18nProvider>
  );
}

export function App() {
  return (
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
        {(['about', 'guide', 'privacy', 'terms', 'copyright'] as const).map((d) => (
          <Route key={d} path={d} element={<Suspense fallback={<p role="status" className="py-16 text-center text-lg">…</p>}><InfoPage doc={d} /></Suspense>} />
        ))}
        <Route path=":category" element={<CardListPage />} />
        <Route path="*" element={<NotFoundPage />} />
      </Route>
    </Routes>
  );
}
