import { Navigate, Outlet, Route, Routes, useParams } from 'react-router-dom';
import { I18nProvider, detectLang } from './i18n/I18nProvider';
import { LANGS, type Lang } from './lib/types';
import { Layout } from './components/Layout';
import { HomePage } from './pages/HomePage';
import { CardListPage } from './pages/CardListPage';
import { CardPage } from './pages/CardPage';
import { FavoritesPage } from './pages/FavoritesPage';
import { LoginPage } from './pages/LoginPage';
import { MyPage } from './pages/MyPage';
import { ConsentPage } from './pages/ConsentPage';
import { InfoPage } from './pages/InfoPage';
import { AdminPage } from './pages/AdminPage';
import { NotFoundPage } from './pages/NotFoundPage';

function LangShell() {
  const { lang } = useParams();
  if (!lang || !(LANGS as string[]).includes(lang)) return <Navigate to={`/${detectLang()}/`} replace />;
  return (
    <I18nProvider lang={lang as Lang}>
      <Layout><Outlet /></Layout>
    </I18nProvider>
  );
}

export function App() {
  return (
    <Routes>
      <Route path="/" element={<Navigate to={`/${detectLang()}/`} replace />} />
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
          <Route key={d} path={d} element={<InfoPage doc={d} />} />
        ))}
        <Route path=":category" element={<CardListPage />} />
        <Route path="*" element={<NotFoundPage />} />
      </Route>
    </Routes>
  );
}
