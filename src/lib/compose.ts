/**
 * Card composition: background (final image or procedural art) + localized greeting text
 * merged into ONE image with the Canvas API. Text is never baked into the background,
 * so the same background works for every language.
 */
import { drawArt } from './cardArt';
import { LOCALES, loadCardFontCss } from './locales';
import type { CardEdits, FontKey, GreetingCard, Lang } from './types';
import { cardById } from '../data/cards';

export const CARD_SIZE = 1080;

/** Small brand mark on shared cards (never an ad). Admin-controlled via system_settings.card_watermark. */
let watermark = { show: true, text: 'HelloCard365', size: 30 };
export function setWatermark(w: { show: boolean; text: string; size: number }) {
  watermark = { show: !!w.show, text: String(w.text || 'HelloCard365').slice(0, 40), size: Math.min(48, Math.max(18, Number(w.size) || 30)) };
}

export const FONTS: Record<FontKey, { family: string; weight: number; scale: number; label: string }> = {
  'noto-sans': { family: '"HC Noto Sans KR", "Noto Sans", sans-serif', weight: 700, scale: 1, label: 'Noto Sans KR' },
  'noto-serif': { family: '"HC Noto Serif KR", serif', weight: 700, scale: 1, label: 'Noto Serif KR' },
  gowun: { family: '"HC Gowun Dodum", sans-serif', weight: 400, scale: 1.02, label: 'Gowun Dodum' },
  'nanum-pen': { family: '"HC Nanum Pen Script", cursive', weight: 400, scale: 1.35, label: 'Nanum Pen Script' },
  jua: { family: '"HC Jua", sans-serif', weight: 400, scale: 1.05, label: 'Jua' },
};

type FontSpec = { family: string; weight: number; scale: number; label: string };
/** Korean display fonts have no Japanese/Chinese/Vietnamese glyphs — use Noto families for those languages. */
const LANG_FONTS: Partial<Record<Lang, { sans: string; serif: string }>> = {
  ja: { sans: '"Noto Sans JP", sans-serif', serif: '"Noto Serif JP", serif' },
  zh: { sans: '"Noto Sans SC", sans-serif', serif: '"Noto Serif SC", serif' },
  tw: { sans: '"Noto Sans TC", sans-serif', serif: '"Noto Serif TC", serif' },
  vi: { sans: '"Noto Sans", sans-serif', serif: '"Noto Serif", serif' },
  es: { sans: '"Noto Sans", sans-serif', serif: '"Noto Serif", serif' },
  pt: { sans: '"Noto Sans", sans-serif', serif: '"Noto Serif", serif' },
  fr: { sans: '"Noto Sans", sans-serif', serif: '"Noto Serif", serif' },
  id: { sans: '"Noto Sans", sans-serif', serif: '"Noto Serif", serif' },
  th: { sans: '"Noto Sans Thai", "Noto Sans", sans-serif', serif: '"Noto Serif Thai", "Noto Serif", serif' },
  hi: { sans: '"Noto Sans Devanagari", "Noto Sans", sans-serif', serif: '"Noto Serif Devanagari", "Noto Serif", serif' },
  de: { sans: '"Noto Sans", sans-serif', serif: '"Noto Serif", serif' },
  it: { sans: '"Noto Sans", sans-serif', serif: '"Noto Serif", serif' },
  ru: { sans: '"Noto Sans", sans-serif', serif: '"Noto Serif", serif' },
  tr: { sans: '"Noto Sans", sans-serif', serif: '"Noto Serif", serif' },
  ms: { sans: '"Noto Sans", sans-serif', serif: '"Noto Serif", serif' },
  fil: { sans: '"Noto Sans", sans-serif', serif: '"Noto Serif", serif' },
  bn: { sans: '"Noto Sans Bengali", "Noto Sans", sans-serif', serif: '"Noto Serif Bengali", "Noto Serif", serif' },
  ar: { sans: '"Noto Sans Arabic", "Noto Sans", sans-serif', serif: '"Noto Naskh Arabic", "Noto Serif", serif' },
};
/** Font choices shown in the editor: languages without Korean display fonts get sans + serif only. */
export function fontChoices(lang: Lang): FontKey[] {
  return LANG_FONTS[lang] ? ['noto-sans', 'noto-serif'] : (Object.keys(FONTS) as FontKey[]);
}
export function fontFor(font: FontKey, lang: Lang): FontSpec {
  const base = FONTS[font] ?? FONTS['noto-sans'];
  const alt = LANG_FONTS[lang];
  if (!alt) return base;
  const serif = font === 'noto-serif' || font === 'gowun';
  return { family: serif ? alt.serif : alt.sans, weight: font === 'nanum-pen' ? 500 : 700, scale: 1, label: base.label };
}

const imageCache = new Map<string, Promise<HTMLImageElement>>();
function loadImage(src: string) {
  if (!imageCache.has(src)) {
    imageCache.set(
      src,
      new Promise((resolve, reject) => {
        const img = new Image();
        img.crossOrigin = 'anonymous';
        img.onload = () => resolve(img);
        img.onerror = reject;
        img.src = src;
      }),
    );
  }
  return imageCache.get(src)!;
}

export async function ensureFont(font: FontKey, sample: string, lang: Lang = 'ko') {
  if (typeof document === 'undefined' || !document.fonts) return;
  const f = fontFor(font, lang);
  try {
    await loadCardFontCss(lang);
    await document.fonts.load(`${f.weight} 60px ${f.family}`, sample);
  } catch {
    /* fall back to system font */
  }
}

/**
 * Wrap text to lines that fit maxWidth.
 * Words come from Intl.Segmenter when the text has Thai/Japanese/Chinese (no spaces between words),
 * otherwise from spaces. A word wider than a line is split by grapheme (never inside a Thai syllable mark).
 * A line never starts with closing punctuation.
 */
const NO_LINE_START = '。、，．！？：；」』）】〉》…ー〜,.!?:;)';
const NO_SPACE_SCRIPT = /[\u0E00-\u0E7F\u3040-\u30FF\u3400-\u9FFF\uF900-\uFAFF]/;
type Seg = { segment(s: string): Iterable<{ segment: string }> };
const SegmenterCtor = (globalThis as { Intl?: { Segmenter?: new (l?: string, o?: { granularity: string }) => Seg } }).Intl?.Segmenter;
const wordSeg = SegmenterCtor ? new SegmenterCtor(undefined, { granularity: 'word' }) : null;
const graphemeSeg = SegmenterCtor ? new SegmenterCtor(undefined, { granularity: 'grapheme' }) : null;
function tokens(para: string): string[] {
  if (wordSeg && NO_SPACE_SCRIPT.test(para)) return [...wordSeg.segment(para)].map((x) => x.segment);
  return para.split(/( )/).filter(Boolean);
}
const graphemes = (w: string) => (graphemeSeg ? [...graphemeSeg.segment(w)].map((x) => x.segment) : [...w]);
export function wrapText(measure: (s: string) => number, text: string, maxWidth: number): string[] {
  const lines: string[] = [];
  for (const para of text.split('\n')) {
    let line = '';
    const push = () => { lines.push(line.trimEnd()); line = ''; };
    for (const tok of tokens(para)) {
      if (!line && tok === ' ') continue;
      if (measure(line + tok) <= maxWidth || (line && NO_LINE_START.includes(tok[0]))) { line += tok; continue; }
      if (line) push();
      if (tok === ' ') continue;
      if (measure(tok) <= maxWidth) { line = tok; continue; }
      for (const g of graphemes(tok)) {
        if (line && measure(line + g) > maxWidth && !NO_LINE_START.includes(g)) push();
        line += g;
      }
    }
    lines.push(line.trimEnd());
  }
  return lines.filter((l, i, a) => l !== '' || (i > 0 && i < a.length - 1));
}

function roundRect(ctx: CanvasRenderingContext2D, x: number, y: number, w: number, h: number, r: number) {
  ctx.beginPath();
  ctx.moveTo(x + r, y);
  ctx.arcTo(x + w, y, x + w, y + h, r);
  ctx.arcTo(x + w, y + h, x, y + h, r);
  ctx.arcTo(x, y + h, x, y, r);
  ctx.arcTo(x, y, x + w, y, r);
  ctx.closePath();
}

function isLight(hex: string) {
  const h = hex.replace('#', '');
  const n = parseInt(h.length === 3 ? h.split('').map((x) => x + x).join('') : h, 16);
  const [r, g, b] = [(n >> 16) & 255, (n >> 8) & 255, n & 255];
  return 0.299 * r + 0.587 * g + 0.114 * b > 150;
}

export function resolveText(card: GreetingCard, lang: Lang, edits: CardEdits = {}) {
  const base = card.text[lang] ?? card.text.en;
  return {
    title: edits.title ?? base.title,
    body: edits.body ?? base.body,
  };
}

export function signature(lang: Lang, from?: string) {
  if (!from?.trim()) return '';
  return LOCALES[lang].from.replace('{name}', from.trim());
}
export function salutation(lang: Lang, to?: string) {
  if (!to?.trim()) return '';
  return LOCALES[lang].to.replace('{name}', to.trim());
}

interface TextBlock {
  lines: { text: string; px: number; weight: number; gap: number }[];
  width: number; // including panel padding
  height: number;
  color: string;
  panel: boolean;
  shadow?: boolean;
  fam: (px: number, w?: number) => string;
}
const PAD_X = 60, PAD_Y = 46;
/** 'frame' style: the picture sits in a white paper frame and the greeting is written below it. */
export const FRAME = { x: 56, y: 56, w: 968, h: 612, paper: '#FBF8F2', ink: '#2B2116', textTop: 668 };
const isFrame = (card: GreetingCard, edits: CardEdits) => (edits.style ?? card.layout.style) === 'frame';

/** Measures the greeting text block (salutation, title, message, signature) on the 1080 canvas. */
async function measureText(card: GreetingCard, lang: Lang, edits: CardEdits, waitFonts = true): Promise<{ block: TextBlock; cy: number }> {
  const layout = { ...card.layout, ...stripUndef(edits) };
  const font = fontFor(layout.font as FontKey, lang);
  const { title, body } = resolveText(card, lang, edits);
  const sal = salutation(lang, edits.to);
  const sig = signature(lang, edits.from);
  if (waitFonts) await ensureFont(layout.font as FontKey, `${title}${body}${sal}${sig}`, lang);

  const m = document.createElement('canvas').getContext('2d')!;
  const fam = (px: number, w = font.weight) => `${w} ${px}px ${font.family}`;
  const frame = layout.style === 'frame';
  const roomH = CARD_SIZE - FRAME.textTop - 24; // free paper below the picture
  let fs = frame ? 0.8 : 1;
  for (let pass = 0; ; pass++) {
  const maxW = frame ? 900 : 820;
  const titlePx = Math.round(layout.titleSize * font.scale * fs);
  const bodyPx = Math.round(layout.bodySize * font.scale * fs);
  const smallPx = Math.round(40 * font.scale * fs);
  const light = Math.min(font.weight, 500);
  m.font = fam(titlePx);
  const titleLines = wrapText((t) => m.measureText(t).width, title, maxW);
  m.font = fam(bodyPx, light);
  const bodyLines = wrapText((t) => m.measureText(t).width, body, maxW);

  const lines: TextBlock['lines'] = [];
  if (sal) lines.push({ text: sal, px: smallPx, weight: light, gap: 24 });
  titleLines.forEach((t, i) => lines.push({ text: t, px: titlePx, weight: font.weight, gap: i === titleLines.length - 1 ? 34 : 12 }));
  bodyLines.forEach((t) => lines.push({ text: t, px: bodyPx, weight: light, gap: 14 }));
  if (sig) {
    lines[lines.length - 1].gap = 30;
    lines.push({ text: sig, px: smallPx, weight: light, gap: 0 });
  }
  const textH = lines.reduce((h, b, i) => h + b.px * 1.15 + (i < lines.length - 1 ? b.gap : 0), 0);
  let widest = 0;
  for (const b of lines) { m.font = fam(b.px, b.weight); widest = Math.max(widest, m.measureText(b.text).width); }
  const block: TextBlock = {
    lines, fam,
    color: frame && !edits.color ? FRAME.ink : layout.color,
    panel: frame ? false : layout.panel, shadow: frame ? false : layout.shadow,
    width: Math.min(CARD_SIZE - 80, widest + PAD_X * 2), height: textH + PAD_Y * 2,
  };
  // Frame style: shrink long greetings until they fit on the paper below the picture.
  if (frame && !edits.textOffset && textH > roomH && pass < 4) { fs *= Math.max(0.6, roomH / textH); continue; }
  const cy = edits.textOffset ? edits.textOffset.y
    : frame ? FRAME.textTop + (CARD_SIZE - FRAME.textTop) / 2
    : layout.position === 'top' ? 110 - PAD_Y + block.height / 2
    : layout.position === 'bottom' ? CARD_SIZE - 140 + PAD_Y - block.height / 2
    : CARD_SIZE / 2;
  return { block, cy };
  }
}

function drawTextBlock(ctx: CanvasRenderingContext2D, b: TextBlock, cx: number, cy: number) {
  const left = cx - b.width / 2, top = cy - b.height / 2;
  if (b.panel) {
    ctx.save();
    ctx.shadowColor = 'rgba(0,0,0,0.12)';
    ctx.shadowBlur = 30;
    roundRect(ctx, left, top, b.width, b.height, 40);
    ctx.fillStyle = isLight(b.color) ? 'rgba(20,20,40,0.38)' : 'rgba(255,255,255,0.78)';
    ctx.fill();
    ctx.restore();
  }
  ctx.save();
  if (b.shadow && !b.panel) {
    ctx.shadowColor = isLight(b.color) ? 'rgba(20,0,0,0.85)' : 'rgba(255,255,255,0.9)';
    ctx.shadowBlur = 14;
    ctx.shadowOffsetY = 3;
  }
  ctx.textAlign = 'center';
  ctx.textBaseline = 'top';
  ctx.fillStyle = b.color;
  let y = top + PAD_Y;
  for (const l of b.lines) {
    ctx.font = b.fam(l.px, l.weight);
    ctx.fillText(l.text, cx, y);
    y += l.px * 1.15 + l.gap;
  }
  ctx.restore();
}

/** Text block as its own transparent canvas (used by the drag editor). Returns 1080-space size. */
/** Where the message sits now (card pixels) — answered at once with the fonts already loaded, for the move buttons. */
export async function textCenter(card: GreetingCard, lang: Lang, edits: CardEdits) {
  const { cy } = await measureText(card, lang, edits, false);
  return { x: edits.textOffset?.x ?? CARD_SIZE / 2, y: cy };
}

export async function renderTextLayer(card: GreetingCard, lang: Lang, edits: CardEdits, scale = 1) {
  const { block, cy } = await measureText(card, lang, edits);
  const c = document.createElement('canvas');
  c.width = Math.ceil(block.width * scale);
  c.height = Math.ceil(block.height * scale);
  const ctx = c.getContext('2d')!;
  ctx.setTransform(scale, 0, 0, scale, 0, 0);
  drawTextBlock(ctx, block, block.width / 2, block.height / 2);
  return { canvas: c, width: block.width, height: block.height, cx: edits.textOffset?.x ?? CARD_SIZE / 2, cy };
}

export function backgroundCard(card: GreetingCard, edits: CardEdits = {}) {
  return (edits.bgCardId && cardById(edits.bgCardId)) || card;
}

/**
 * Draws a complete card onto `canvas` at `size`×`size`: background → stickers → text → brand mark.
 * Options let the drag editor render the background alone.
 */
export async function renderCard(
  canvas: HTMLCanvasElement,
  card: GreetingCard,
  lang: Lang,
  edits: CardEdits = {},
  size = CARD_SIZE,
  opts: { watermark?: boolean; text?: boolean; stickers?: boolean; background?: boolean } = {},
) {
  const bgCard = backgroundCard(card, edits);
  const text = opts.text !== false ? await measureText(card, lang, edits) : null;
  let bg: HTMLImageElement | null = null;
  if (edits.photo) {
    try { bg = await loadImage(edits.photo); } catch { bg = null; }
  }
  if (!bg && bgCard.image) {
    // On-screen cards up to 720 backing pixels (phones) use the 540px variant; larger screens and
    // shares/downloads (1080²) use the full image.
    const src = size <= 720 ? bgCard.image.replace(/\.webp$/, '-540.webp') : bgCard.image;
    try { bg = await loadImage(src); } catch {
      try { bg = await loadImage(bgCard.image); } catch { bg = null; /* fall back to procedural art */ }
    }
  }
  const stickers = opts.stickers !== false && edits.stickers?.length
    ? await Promise.all(edits.stickers.map(async (s) => ({ s, img: await loadImage(`/emoji/${s.name}.webp`).catch(() => null) })))
    : [];

  canvas.width = size;
  canvas.height = size;
  const ctx = canvas.getContext('2d')!;
  ctx.setTransform(size / CARD_SIZE, 0, 0, size / CARD_SIZE, 0, 0);
  ctx.clearRect(0, 0, CARD_SIZE, CARD_SIZE);
  const frame = isFrame(card, edits);
  if (opts.background === false) { /* transparent foreground layer */ }
  else if (frame) {
    ctx.fillStyle = FRAME.paper;
    ctx.fillRect(0, 0, CARD_SIZE, CARD_SIZE);
    ctx.save();
    ctx.beginPath();
    ctx.rect(FRAME.x, FRAME.y, FRAME.w, FRAME.h);
    ctx.clip();
    if (bg) drawCover(ctx, bg, FRAME.x, FRAME.y, FRAME.w, FRAME.h);
    else {
      ctx.translate(FRAME.x, FRAME.y - (CARD_SIZE * (FRAME.w / CARD_SIZE) - FRAME.h) * 0.4);
      ctx.scale(FRAME.w / CARD_SIZE, FRAME.w / CARD_SIZE);
      drawArt(ctx, bgCard.art.theme, bgCard.art.palette, bgCard.art.seed, 'center');
    }
    ctx.restore();
  }
  else if (bg) drawCover(ctx, bg, 0, 0, CARD_SIZE, CARD_SIZE);
  else drawArt(ctx, bgCard.art.theme, bgCard.art.palette, bgCard.art.seed, edits.textOffset ? (edits.textOffset.y < 400 ? 'top' : 'center') : (edits.position ?? card.layout.position));

  for (const { s, img } of stickers) if (img) ctx.drawImage(img, s.x - s.size / 2, s.y - s.size / 2, s.size, s.size);
  if (text) drawTextBlock(ctx, text.block, edits.textOffset?.x ?? CARD_SIZE / 2, text.cy);

  if (opts.watermark !== false && watermark.show) {
    try { await document.fonts?.load(`700 ${watermark.size}px "HC Noto Sans KR"`, watermark.text); } catch { /* system font */ }
    ctx.font = `700 ${watermark.size}px "HC Noto Sans KR", sans-serif`;
    ctx.textAlign = 'right';
    ctx.textBaseline = 'alphabetic';
    if (frame) {
      ctx.fillStyle = 'rgba(43,33,22,0.45)'; // on the paper, below the picture
      ctx.fillText(watermark.text, CARD_SIZE - 36, CARD_SIZE - 26);
    } else {
      ctx.fillStyle = 'rgba(255,255,255,0.85)';
      ctx.strokeStyle = 'rgba(0,0,0,0.25)';
      ctx.lineWidth = 4;
      ctx.strokeText(watermark.text, CARD_SIZE - 36, CARD_SIZE - 32);
      ctx.fillText(watermark.text, CARD_SIZE - 36, CARD_SIZE - 32);
    }
  }
  return canvas;
}

/** Fills the box with the picture without stretching (crops the overflow; keeps the middle, slightly favouring the top). */
function drawCover(ctx: CanvasRenderingContext2D, img: HTMLImageElement, x: number, y: number, w: number, h: number) {
  const iw = img.naturalWidth || img.width, ih = img.naturalHeight || img.height;
  const scale = Math.max(w / iw, h / ih);
  const sw = w / scale, sh = h / scale;
  ctx.drawImage(img, (iw - sw) / 2, (ih - sh) * 0.4, sw, sh, x, y, w, h);
}

function stripUndef<T extends object>(o: T): Partial<T> {
  const textKeys = ['title', 'body', 'from', 'to', 'textOffset', 'stickers', 'bgCardId', 'photo'];
  return Object.fromEntries(Object.entries(o).filter(([k, v]) => v !== undefined && !textKeys.includes(k))) as Partial<T>;
}

export function canvasToBlob(canvas: HTMLCanvasElement, type = 'image/png', quality = 0.92): Promise<Blob> {
  return new Promise((resolve, reject) =>
    canvas.toBlob((b) => (b ? resolve(b) : reject(new Error('toBlob failed'))), type, quality),
  );
}

export async function composeCardFile(card: GreetingCard, lang: Lang, edits: CardEdits = {}) {
  const canvas = document.createElement('canvas');
  await renderCard(canvas, card, lang, edits, CARD_SIZE);
  const blob = await canvasToBlob(canvas, 'image/png');
  return new File([blob], `HelloCard365-${card.id}.png`, { type: 'image/png' });
}

/**
 * Two layers for animated cards: the effect is drawn BETWEEN them, so motion can be bold
 * while the greeting text (and stickers, brand mark) always stays crisp on top.
 */
export async function renderCardLayers(card: GreetingCard, lang: Lang, edits: CardEdits = {}, size = 540) {
  const bg = document.createElement('canvas');
  const fg = document.createElement('canvas');
  await Promise.all([
    renderCard(bg, card, lang, edits, size, { text: false, stickers: false, watermark: false }),
    renderCard(fg, card, lang, edits, size, { background: false }),
  ]);
  return { bg, fg };
}
