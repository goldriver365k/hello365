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
/** Card-art families for Korean cards and the watermark. Loaded only when a card is drawn (not render-blocking). */
const CARD_FONT_CSS = 'family=Noto+Sans+KR:wght@400;500;700;800&family=Noto+Serif+KR:wght@700&family=Gowun+Dodum&family=Nanum+Pen+Script&family=Jua';
const sheetLoads = new Map<string, Promise<void>>();
function loadSheet(id: string, q: string): Promise<void> {
  if (typeof document === 'undefined') return Promise.resolve();
  if (!sheetLoads.has(id)) {
    sheetLoads.set(id, new Promise((resolve) => {
      const existing = document.getElementById(id) as HTMLLinkElement | null;
      if (existing?.sheet) { existing.media = 'all'; return resolve(); }
      const link = existing ?? document.createElement('link');
      link.addEventListener('load', () => { link.media = 'all'; resolve(); }, { once: true });
      link.addEventListener('error', () => resolve(), { once: true });
      if (!existing) {
        link.id = id;
        link.rel = 'stylesheet';
        link.href = `https://fonts.googleapis.com/css2?${q}&display=swap`;
        document.head.appendChild(link);
      }
      setTimeout(resolve, 4000); // never block drawing forever; system fonts are the fallback
    }));
  }
  return sheetLoads.get(id)!;
}
/** Resolves once the @font-face rules a card in `lang` needs are present, so document.fonts.load can fetch them. */
export function loadCardFontCss(lang: Lang): Promise<void> {
  const q = LANG_FONT_CSS[lang];
  return Promise.all([loadSheet('fonts-card', CARD_FONT_CSS), q ? loadSheet(`fonts-${lang}`, q) : undefined]).then(() => undefined);
}

export function ensureLangFonts(lang: Lang) {
  const q = LANG_FONT_CSS[lang];
  if (!q || typeof document === 'undefined' || document.getElementById(`fonts-${lang}`)) return;
  const link = document.createElement('link');
  link.id = `fonts-${lang}`;
  link.rel = 'stylesheet';
  link.href = `https://fonts.googleapis.com/css2?${q}&display=swap`;
  document.head.appendChild(link);
}
