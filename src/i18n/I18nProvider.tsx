import { createContext, useContext, useEffect, type ReactNode } from 'react';
import { messagesFor, format, type Messages } from './messages';
import { LANGS, type Lang } from '../lib/types';
import { safeStorage } from '../lib/storage';
import { ensureLangFonts, LOCALES } from '../lib/locales';

interface I18nValue { lang: Lang; t: Messages; f: typeof format; path: (p?: string) => string }
const I18nContext = createContext<I18nValue | null>(null);

export const LANG_KEY = 'hc365.lang';

export function detectLang(): Lang {
  const saved = safeStorage.get(LANG_KEY);
  if (saved && (LANGS as string[]).includes(saved)) return saved as Lang;
  const nav = typeof navigator !== 'undefined' ? navigator.languages ?? [navigator.language] : [];
  for (const l of nav) {
    if (/^zh-(tw|hk|mo|hant)/i.test(l)) return 'tw'; // Taiwan / Hong Kong / Macau read Traditional Chinese
    const code = ({ tl: 'fil' } as Record<string, string>)[l.toLowerCase().split('-')[0]] ?? l.toLowerCase().split('-')[0];
    if ((LANGS as string[]).includes(code)) return code as Lang;
  }
  return 'en';
}

export function I18nProvider({ lang, children }: { lang: Lang; children: ReactNode }) {
  useEffect(() => {
    document.documentElement.lang = LOCALES[lang].htmlLang ?? lang;
    ensureLangFonts(lang);
    document.documentElement.dir = LOCALES[lang].dir ?? 'ltr'; // RTL for Arabic (locales.json `dir`)
  }, [lang]);
  const value: I18nValue = {
    lang,
    t: messagesFor(lang),
    f: format,
    path: (p = '') => `/${lang}/${p.replace(/^\//, '')}`,
  };
  return <I18nContext.Provider value={value}>{children}</I18nContext.Provider>;
}

export function useI18n() {
  const v = useContext(I18nContext);
  if (!v) throw new Error('useI18n outside provider');
  return v;
}
