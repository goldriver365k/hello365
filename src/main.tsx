import { StrictMode } from 'react';
import { createRoot } from 'react-dom/client';
import { BrowserRouter } from 'react-router-dom';
import { App, preloadRoute } from './App';
import { loadCardText } from './data/cards';
import { detectLang } from './i18n/I18nProvider';
import { LANGS, type Lang } from './lib/types';
import { AuthProvider } from './lib/auth';
import { ToastProvider } from './components/Toast';
// Pretendard (github.com/orioncactus/pretendard, OFL-1.1): Korean/English UI text. Dynamic subsets load only the glyphs a page uses.
// Part of the site stylesheet, which pre-rendered pages carry inline — the fonts start loading with the first paint,
// so text does not jump when the app takes over.
import 'pretendard/dist/web/variable/pretendardvariable-dynamic-subset.css';
import './styles/index.css';

// Load the card text for the language in the URL (and the code of the page itself) before the first render,
// so the pre-rendered page is replaced by a complete one (no empty flash).
const first = window.location.pathname.split('/')[1];
const initialLang: Lang = (LANGS as string[]).includes(first) ? (first as Lang) : first === 'admin' ? 'ko' : detectLang();
Promise.all([loadCardText(initialLang), preloadRoute(window.location.pathname, window.location.search)]).catch(() => undefined).finally(() => {
  createRoot(document.getElementById('root')!).render(
    <StrictMode>
      <BrowserRouter>
        <AuthProvider>
          <ToastProvider>
            <App />
          </ToastProvider>
        </AuthProvider>
      </BrowserRouter>
    </StrictMode>,
  );
});
