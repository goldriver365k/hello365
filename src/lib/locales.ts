import data from '../data/locales.json';
import type { Lang } from './types';

export interface LocaleInfo {
  label: string; ogLocale: string;
  home: [string, string]; cards: [string, string];
  cardSuffix: string; from: string; to: string;
  fontSample: string; kakaoButton: string; region: string;
  /** html lang / hreflang when the site code is not a BCP 47 tag (tw → zh-Hant-TW / zh-TW…). */
  htmlLang?: string; hreflang?: string[];
  /** Text direction when not left-to-right (ar → rtl). */
  dir?: 'rtl';
}
/** Per-language metadata shared with scripts/prerender.mjs (src/data/locales.json). */
export const LOCALES = data as unknown as Record<Lang, LocaleInfo>;

/** Extra Google Fonts per language, loaded only when that language is opened (card-art fonts: registerCardFonts). */
const LANG_FONT_CSS: Partial<Record<Lang, string>> = {
  en: 'family=Noto+Serif:wght@700',
  ja: 'family=Noto+Sans+JP:wght@400;500;700&family=Noto+Serif+JP:wght@700',
  zh: 'family=Noto+Sans+SC:wght@400;500;700&family=Noto+Serif+SC:wght@700',
  tw: 'family=Noto+Sans+TC:wght@400;500;700&family=Noto+Serif+TC:wght@700',
  vi: 'family=Noto+Sans:wght@400;500;700&family=Noto+Serif:wght@700',
  es: 'family=Noto+Sans:wght@400;500;700&family=Noto+Serif:wght@700',
  pt: 'family=Noto+Sans:wght@400;500;700&family=Noto+Serif:wght@700',
  fr: 'family=Noto+Sans:wght@400;500;700&family=Noto+Serif:wght@700',
  id: 'family=Noto+Sans:wght@400;500;700&family=Noto+Serif:wght@700',
  th: 'family=Noto+Sans+Thai:wght@400;500;700&family=Noto+Serif+Thai:wght@700&family=Noto+Sans:wght@400;700',
  hi: 'family=Noto+Sans+Devanagari:wght@400;500;700&family=Noto+Serif+Devanagari:wght@700&family=Noto+Sans:wght@400;700',
  de: 'family=Noto+Sans:wght@400;500;700&family=Noto+Serif:wght@700',
  it: 'family=Noto+Sans:wght@400;500;700&family=Noto+Serif:wght@700',
  ru: 'family=Noto+Sans:wght@400;500;700&family=Noto+Serif:wght@700',
  tr: 'family=Noto+Sans:wght@400;500;700&family=Noto+Serif:wght@700',
  ms: 'family=Noto+Sans:wght@400;500;700&family=Noto+Serif:wght@700',
  fil: 'family=Noto+Sans:wght@400;500;700&family=Noto+Serif:wght@700',
  bn: 'family=Noto+Sans+Bengali:wght@400;500;700&family=Noto+Serif+Bengali:wght@700&family=Noto+Sans:wght@400;700',
  ar: 'family=Noto+Sans+Arabic:wght@400;500;700&family=Noto+Naskh+Arabic:wght@700&family=Noto+Sans:wght@400;700',
};
/** Card-art families for Korean cards and the watermark. Registered only when a card is drawn (see registerCardFonts). */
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
  return Promise.all([registerCardFonts(), q ? loadSheet(`fonts-${lang}`, q) : undefined]).then(() => undefined);
}

/**
 * The card-art families are only ever drawn on canvas, so they are registered as FontFace objects instead of
 * a stylesheet: nothing blocks or restyles the page, and each family downloads only the unicode-range slices
 * a card's text actually uses (document.fonts.load picks them). They get an "HC " prefix ("HC Jua", see FONTS in
 * compose.ts) so they never stand in for the page's own font stacks, which also name "Noto Sans KR".
 */
let cardFonts: Promise<void> | null = null;
function registerCardFonts(): Promise<void> {
  if (typeof document === 'undefined' || typeof FontFace === 'undefined') return Promise.resolve();
  cardFonts ??= Promise.race([
    fetch(`https://fonts.googleapis.com/css2?${CARD_FONT_CSS}&display=swap`)
      .then((r) => (r.ok ? r.text() : ''))
      .then((css) => {
        for (const face of parseFontFaces(css)) {
          try { document.fonts.add(new FontFace(`HC ${face.family}`, face.src, face.descriptors)); } catch { /* skip a bad rule */ }
        }
      })
      .catch(() => undefined),
    new Promise<void>((resolve) => setTimeout(resolve, 4000)), // never block drawing forever; system fonts are the fallback
  ]);
  return cardFonts;
}

/** Reads the @font-face rules of a Google Fonts stylesheet. */
export function parseFontFaces(css: string) {
  const out: { family: string; src: string; descriptors: FontFaceDescriptors }[] = [];
  for (const [, body] of css.matchAll(/@font-face\s*{([^}]*)}/g)) {
    const prop = (k: string) => new RegExp(`${k}\\s*:\\s*([^;]+);?`).exec(body)?.[1].trim();
    const family = prop('font-family')?.replace(/^['"]|['"]$/g, '');
    const src = prop('src');
    if (!family || !src) continue;
    const descriptors: FontFaceDescriptors = { display: 'swap' };
    const style = prop('font-style'); if (style) descriptors.style = style;
    const weight = prop('font-weight'); if (weight) descriptors.weight = weight;
    const range = prop('unicode-range'); if (range) descriptors.unicodeRange = range;
    out.push({ family, src, descriptors });
  }
  return out;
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
