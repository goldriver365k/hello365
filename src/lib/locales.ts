import data from '../data/locales.json';
import type { Lang } from './types';

export interface LocaleInfo {
  label: string; ogLocale: string;
  home: [string, string]; cards: [string, string];
  cardSuffix: string; from: string; to: string;
  fontSample: string; kakaoButton: string; region: string;
}
/** Per-language metadata shared with scripts/prerender.mjs (src/data/locales.json). */
export const LOCALES = data as unknown as Record<Lang, LocaleInfo>;

/** Extra Google Fonts per language, loaded only when that language is opened (Korean fonts load from index.html). */
const LANG_FONT_CSS: Partial<Record<Lang, string>> = {
  en: 'family=Noto+Serif:wght@700',
  ja: 'family=Noto+Sans+JP:wght@400;500;700&family=Noto+Serif+JP:wght@700',
  zh: 'family=Noto+Sans+SC:wght@400;500;700&family=Noto+Serif+SC:wght@700',
  vi: 'family=Noto+Sans:wght@400;500;700&family=Noto+Serif:wght@700',
  es: 'family=Noto+Sans:wght@400;500;700&family=Noto+Serif:wght@700',
  pt: 'family=Noto+Sans:wght@400;500;700&family=Noto+Serif:wght@700',
  fr: 'family=Noto+Sans:wght@400;500;700&family=Noto+Serif:wght@700',
  id: 'family=Noto+Sans:wght@400;500;700&family=Noto+Serif:wght@700',
  th: 'family=Noto+Sans+Thai:wght@400;500;700&family=Noto+Serif+Thai:wght@700&family=Noto+Sans:wght@400;700',
};
export function ensureLangFonts(lang: Lang) {
  const q = LANG_FONT_CSS[lang];
  if (!q || typeof document === 'undefined' || document.getElementById(`fonts-${lang}`)) return;
  const link = document.createElement('link');
  link.id = `fonts-${lang}`;
  link.rel = 'stylesheet';
  link.href = `https://fonts.googleapis.com/css2?${q}&display=swap`;
  document.head.appendChild(link);
}
