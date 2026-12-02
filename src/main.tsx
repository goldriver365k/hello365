import { StrictMode } from 'react';
import { createRoot } from 'react-dom/client';
import { BrowserRouter } from 'react-router-dom';
import { App } from './App';
import { loadCardText } from './data/cards';
import { detectLang } from './i18n/I18nProvider';
import { LANGS, type Lang } from './lib/types';
import { AuthProvider } from './lib/auth';
import { ToastProvider } from './components/Toast';
// Pretendard (github.com/orioncactus/pretendard, OFL-1.1): Korean/English UI text. Dynamic subsets load only the glyphs a page uses.
import 'pretendard/dist/web/variable/pretendardvariable-dynamic-subset.css';
import './styles/index.css';

// Load the card text for the language in the URL before the first render,
// so the pre-rendered page is replaced by a complete one (no empty flash).
const first = window.location.pathname.split('/')[1];
const initialLang: Lang = (LANGS as string[]).includes(first) ? (first as Lang) : first === 'admin' ? 'ko' : detectLang();
loadCardText(initialLang).catch(() => undefined).finally(() => {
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
