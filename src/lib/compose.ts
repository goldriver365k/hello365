/**
 * Card composition: background (final image or procedural art) + localized greeting text
 * merged into ONE image with the Canvas API. Text is never baked into the background,
 * so the same background works for every language.
 */
import { drawArt } from './cardArt';
import type { CardEdits, FontKey, GreetingCard, Lang } from './types';

export const CARD_SIZE = 1080;

/** Small brand mark on shared cards (never an ad). Admin-controlled via system_settings.card_watermark. */
let watermark = { show: true, text: 'HelloCard365', size: 30 };
export function setWatermark(w: { show: boolean; text: string; size: number }) {
  watermark = { show: !!w.show, text: String(w.text || 'HelloCard365').slice(0, 40), size: Math.min(48, Math.max(18, Number(w.size) || 30)) };
}

export const FONTS: Record<FontKey, { family: string; weight: number; scale: number; label: string }> = {
  'noto-sans': { family: '"Noto Sans KR", "Noto Sans", sans-serif', weight: 700, scale: 1, label: 'Noto Sans KR' },
  'noto-serif': { family: '"Noto Serif KR", serif', weight: 700, scale: 1, label: 'Noto Serif KR' },
  gowun: { family: '"Gowun Dodum", sans-serif', weight: 400, scale: 1.02, label: 'Gowun Dodum' },
  'nanum-pen': { family: '"Nanum Pen Script", cursive', weight: 400, scale: 1.35, label: 'Nanum Pen Script' },
  jua: { family: '"Jua", sans-serif', weight: 400, scale: 1.05, label: 'Jua' },
};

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

export async function ensureFont(font: FontKey, sample: string) {
  if (typeof document === 'undefined' || !document.fonts) return;
  const f = FONTS[font];
  try {
    await document.fonts.load(`${f.weight} 60px ${f.family}`, sample);
  } catch {
    /* fall back to system font */
  }
}

/** Wrap text to lines that fit maxWidth. Splits on spaces, then by character for long words (CJK). */
export function wrapText(measure: (s: string) => number, text: string, maxWidth: number): string[] {
  const lines: string[] = [];
  for (const para of text.split('\n')) {
    const words = para.split(' ');
    let line = '';
    for (const word of words) {
      const candidate = line ? `${line} ${word}` : word;
      if (measure(candidate) <= maxWidth) {
        line = candidate;
        continue;
      }
      if (line) lines.push(line);
      if (measure(word) <= maxWidth) {
        line = word;
      } else {
        line = '';
        for (const ch of word) {
          if (measure(line + ch) > maxWidth && line) {
            lines.push(line);
            line = ch;
          } else line += ch;
        }
      }
    }
    lines.push(line);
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
  return lang === 'ko' ? `- ${from.trim()} 드림 -` : `— From ${from.trim()}`;
}
export function salutation(lang: Lang, to?: string) {
  if (!to?.trim()) return '';
  return lang === 'ko' ? `${to.trim()}께` : `Dear ${to.trim()},`;
}

/**
 * Draws a complete card onto `canvas` at `size`×`size`.
 * Returns once background images & fonts are ready.
 */
export async function renderCard(
  canvas: HTMLCanvasElement,
  card: GreetingCard,
  lang: Lang,
  edits: CardEdits = {},
  size = CARD_SIZE,
  opts: { watermark?: boolean } = {},
) {
  const layout = { ...card.layout, ...stripUndef(edits) };
  const font = FONTS[layout.font as FontKey] ?? FONTS['noto-sans'];
  const { title, body } = resolveText(card, lang, edits);
  const sal = salutation(lang, edits.to);
  const sig = signature(lang, edits.from);

  await ensureFont(layout.font as FontKey, `${title}${body}${sal}${sig}`);
  let bg: HTMLImageElement | null = null;
  if (card.image) {
    try {
      bg = await loadImage(card.image);
    } catch {
      bg = null; // fall back to procedural art
    }
  }

  canvas.width = size;
  canvas.height = size;
  const ctx = canvas.getContext('2d')!;
  ctx.setTransform(size / CARD_SIZE, 0, 0, size / CARD_SIZE, 0, 0);
  ctx.clearRect(0, 0, CARD_SIZE, CARD_SIZE);
  if (bg) ctx.drawImage(bg, 0, 0, CARD_SIZE, CARD_SIZE);
  else drawArt(ctx, card.art.theme, card.art.palette, card.art.seed);

  // ---- text block measurement ----
  const maxW = 820;
  const titlePx = Math.round(layout.titleSize * font.scale);
  const bodyPx = Math.round(layout.bodySize * font.scale);
  const smallPx = Math.round(40 * font.scale);
  const fam = (px: number, w = font.weight) => `${w} ${px}px ${font.family}`;

  ctx.font = fam(titlePx);
  const titleLines = wrapText((s) => ctx.measureText(s).width, title, maxW);
  ctx.font = fam(bodyPx, Math.min(font.weight, 500));
  const bodyLines = wrapText((s) => ctx.measureText(s).width, body, maxW);

  const blocks: { text: string; px: number; weight: number; gap: number }[] = [];
  if (sal) blocks.push({ text: sal, px: smallPx, weight: Math.min(font.weight, 500), gap: 24 });
  titleLines.forEach((t, i) => blocks.push({ text: t, px: titlePx, weight: font.weight, gap: i === titleLines.length - 1 ? 34 : 12 }));
  bodyLines.forEach((t) => blocks.push({ text: t, px: bodyPx, weight: Math.min(font.weight, 500), gap: 14 }));
  if (sig) {
    blocks[blocks.length - 1].gap = 30;
    blocks.push({ text: sig, px: smallPx, weight: Math.min(font.weight, 500), gap: 0 });
  }
  const totalH = blocks.reduce((h, b, i) => h + b.px * 1.15 + (i < blocks.length - 1 ? b.gap : 0), 0);

  let top: number;
  if (layout.position === 'top') top = 110;
  else if (layout.position === 'bottom') top = CARD_SIZE - 140 - totalH;
  else top = (CARD_SIZE - totalH) / 2;

  const textColor = layout.color;
  if (layout.panel) {
    const padX = 60, padY = 46;
    let widest = 0;
    for (const b of blocks) {
      ctx.font = fam(b.px, b.weight);
      widest = Math.max(widest, ctx.measureText(b.text).width);
    }
    const w = Math.min(CARD_SIZE - 80, widest + padX * 2);
    ctx.save();
    ctx.shadowColor = 'rgba(0,0,0,0.12)';
    ctx.shadowBlur = 30;
    roundRect(ctx, (CARD_SIZE - w) / 2, top - padY, w, totalH + padY * 2, 40);
    ctx.fillStyle = isLight(textColor) ? 'rgba(20,20,40,0.38)' : 'rgba(255,255,255,0.78)';
    ctx.fill();
    ctx.restore();
  }

  ctx.textAlign = 'center';
  ctx.textBaseline = 'top';
  ctx.fillStyle = textColor;
  let y = top;
  for (const b of blocks) {
    ctx.font = fam(b.px, b.weight);
    ctx.fillText(b.text, CARD_SIZE / 2, y);
    y += b.px * 1.15 + b.gap;
  }

  if (opts.watermark !== false && watermark.show) {
    ctx.font = `700 ${watermark.size}px "Noto Sans KR", sans-serif`;
    ctx.textAlign = 'right';
    ctx.textBaseline = 'alphabetic';
    ctx.fillStyle = 'rgba(255,255,255,0.85)';
    ctx.strokeStyle = 'rgba(0,0,0,0.25)';
    ctx.lineWidth = 4;
    ctx.strokeText(watermark.text, CARD_SIZE - 36, CARD_SIZE - 32);
    ctx.fillText(watermark.text, CARD_SIZE - 36, CARD_SIZE - 32);
  }
  return canvas;
}

function stripUndef<T extends object>(o: T): Partial<T> {
  return Object.fromEntries(Object.entries(o).filter(([k, v]) => v !== undefined && !['title', 'body', 'from', 'to'].includes(k))) as Partial<T>;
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
