import { lazy, Suspense, useEffect, useRef, useState, type ReactNode } from 'react';
import { LOCALES } from '../lib/locales';
import { ArrowDown, ArrowLeft, ArrowRight, ArrowUp, Camera, ImageIcon, Move, Palette, PenLine, Smile, Trash2, Type } from 'lucide-react';
import { useI18n } from '../i18n/I18nProvider';
import { CARD_SIZE, fontChoices, fontFor, renderCard, renderTextLayer } from '../lib/compose';
import type { CardEdits, GreetingCard, TextPosition } from '../lib/types';
import { CARDS } from '../data/cards';
import { Emoji } from './Emoji';

const DragEditor = lazy(() => import('./DragEditor'));
const COLORS = ['#3A2A14', '#FFFFFF', '#B9761A', '#1F6B45', '#2F5D8A', '#C0392B', '#6A1B9A'];
const STICKERS = ['heart', 'sparkles', 'blossom', 'bouquet', 'clover', 'star', 'sun-face', 'coffee', 'cake', 'gift', 'party', 'confetti', 'dove', 'love-letter', 'herb', 'leaf', 'moon', 'smile'];
/** One background per art theme, so people can swap the picture but keep their message. */
const BACKGROUNDS = Array.from(new Map(CARDS.map((c) => [c.art.theme, c])).values());

function Section({ icon, title, children }: { icon: ReactNode; title: string; children: ReactNode }) {
  return (
    <section className="space-y-3 border-t border-sun-light pt-5 first:border-0 first:pt-0">
      <h3 className="flex items-center gap-2 text-[22px] font-bold text-ink">{icon}{title}</h3>
      {children}
    </section>
  );
}

function BgThumb({ card, selected, onPick, label }: { card: GreetingCard; selected: boolean; onPick: () => void; label: string }) {
  const ref = useRef<HTMLCanvasElement>(null);
  useEffect(() => { if (ref.current) void renderCard(ref.current, card, 'ko', {}, 120, { text: false, stickers: false, watermark: false }); }, [card]);
  return (
    <button type="button" onClick={onPick} aria-pressed={selected} aria-label={label}
      className={`overflow-hidden rounded-xl border-4 ${selected ? 'border-sun' : 'border-transparent'}`}>
      <canvas ref={ref} width={120} height={120} className="block aspect-square w-full" />
    </button>
  );
}

export function CardEditor({ card, edits, onChange }: { card: GreetingCard; edits: CardEdits; onChange: (e: CardEdits) => void }) {
  const { t, lang } = useI18n();
  const [showLayout, setShowLayout] = useState(false);
  const base = card.text[lang];
  const set = (patch: CardEdits) => onChange({ ...edits, ...patch });
  const field = 'mt-1 w-full rounded-xl border-2 border-sun-light bg-white px-4 py-3 text-lg focus:border-sun focus:outline-none';
  const label = 'block text-lg font-semibold';
  const chip = (active: boolean) =>
    `min-h-touch rounded-xl border-2 px-4 text-lg font-semibold transition-colors ${active ? 'border-sun bg-free text-white' : 'border-sun-light bg-white hover:border-sun'}`;
  const addSticker = (name: string) => {
    const n = (edits.stickers ?? []).length;
    set({ stickers: [...(edits.stickers ?? []), { name, x: 200 + ((n * 170) % 680), y: 200 + Math.floor(n / 4) * 170, size: 170 }].slice(0, 8) });
    setShowLayout(true);
  };

  return (
    <div className="space-y-5 rounded-3xl bg-white p-4 shadow-card sm:p-5">
      <Section icon={<PenLine size={24} aria-hidden="true" className="text-sun-dark" />} title={t.edit.textSection}>
        <label className={label}>{t.edit.to}
          <input className={field} value={edits.to ?? ''} placeholder={t.edit.toPh} maxLength={40} onChange={(e) => set({ to: e.target.value })} />
        </label>
        <label className={label}>{t.edit.title}
          <input className={field} value={edits.title ?? base.title} maxLength={60} onChange={(e) => set({ title: e.target.value })} />
        </label>
        <label className={label}>{t.edit.body}
          <textarea className={field} rows={3} value={edits.body ?? base.body} maxLength={160} onChange={(e) => set({ body: e.target.value })} />
        </label>
        <label className={label}>{t.edit.from}
          <input className={field} value={edits.from ?? ''} placeholder={t.edit.fromPh} maxLength={40} onChange={(e) => set({ from: e.target.value })} />
        </label>
      </Section>

      <Section icon={<Smile size={24} aria-hidden="true" className="text-sun-dark" />} title={t.edit.stickers}>
        <div className="grid grid-cols-6 gap-2 sm:grid-cols-9">
          {STICKERS.map((n) => (
            <button key={n} type="button" onClick={() => addSticker(n)} aria-label={`${t.edit.addSticker}: ${n}`}
              className="flex aspect-square min-h-touch items-center justify-center rounded-xl bg-cream hover:bg-sun-light">
              <Emoji name={n} size={40} />
            </button>
          ))}
        </div>
      </Section>

      <Section icon={<ImageIcon size={24} aria-hidden="true" className="text-sun-dark" />} title={t.edit.background}>
        <div className="grid grid-cols-4 gap-2 sm:grid-cols-6">
          {BACKGROUNDS.map((c) => (
            <BgThumb key={c.id} card={c} label={`${t.edit.background} ${c.art.theme}`}
              selected={(edits.bgCardId ?? card.id) === c.id} onPick={() => set({ bgCardId: c.id === card.id ? undefined : c.id })} />
          ))}
        </div>
      </Section>

      <Section icon={<Move size={24} aria-hidden="true" className="text-sun-dark" />} title={t.edit.layout}>
        {showLayout ? (
          <Suspense fallback={<p className="text-lg">{t.common.loading}</p>}>
            <DragEditor card={card} edits={edits} onChange={onChange} />
          </Suspense>
        ) : (
          <button type="button" className={chip(false)} onClick={() => setShowLayout(true)}>{t.edit.openLayout}</button>
        )}
      </Section>

      <Section icon={<Palette size={24} aria-hidden="true" className="text-sun-dark" />} title={t.edit.style}>
        <div>
          <p className={label}>{t.edit.color}</p>
          <div className="mt-2 flex flex-wrap gap-3">
            {COLORS.map((c) => (
              <button key={c} type="button" aria-label={c} aria-pressed={(edits.color ?? card.layout.color) === c} onClick={() => set({ color: c })}
                className={`h-12 w-12 rounded-full border-4 ${(edits.color ?? card.layout.color) === c ? 'border-sun ring-2 ring-sun-dark' : 'border-sun-light'}`} style={{ background: c }} />
            ))}
          </div>
        </div>
        <div>
          <p className={label}>{t.edit.font}</p>
          <div className="mt-2 flex flex-wrap gap-2">
            {fontChoices(lang).map((k) => (
              <button key={k} type="button" className={chip((edits.font ?? card.layout.font) === k)} style={{ fontFamily: fontFor(k, lang).family }} onClick={() => set({ font: k })}>
                {LOCALES[lang].fontSample}
              </button>
            ))}
          </div>
        </div>
      </Section>

      <button type="button" className="min-h-touch w-full rounded-xl border-2 border-ink/30 text-lg" onClick={() => { onChange({}); setShowLayout(false); }}>{t.edit.reset}</button>
    </div>
  );
}

/** Text size and position — shown right under the card so it is easy to find (also carried in shared links). */
export function TextAdjust({ card, edits, onChange }: { card: GreetingCard; edits: CardEdits; onChange: (e: CardEdits) => void }) {
  const { t, lang } = useI18n();
  const set = (patch: CardEdits) => onChange({ ...edits, ...patch });
  const titleSize = edits.titleSize ?? card.layout.titleSize;
  const label = 'block text-lg font-semibold';
  const chip = (active: boolean) =>
    `min-h-touch rounded-xl border-2 px-4 text-lg font-semibold transition-colors ${active ? 'border-sun bg-free text-white' : 'border-sun-light bg-white hover:border-sun'}`;
  const sizePct = Math.round((titleSize / card.layout.titleSize) * 100);
  const resize = (dir: 1 | -1) => set({
    titleSize: Math.min(132, Math.max(44, titleSize + dir * 8)),
    bodySize: Math.min(80, Math.max(28, (edits.bodySize ?? card.layout.bodySize) + dir * 4)),
  });
  /** Nudge the text block by 40px on the 1080 canvas (starts from where it is drawn now). */
  const nudge = async (dx: number, dy: number) => {
    const from: { x: number; y: number } = edits.textOffset ?? await renderTextLayer(card, lang, edits).then((l) => ({ x: l.cx, y: l.cy }));
    const clamp = (v: number) => Math.min(CARD_SIZE - 100, Math.max(100, Math.round(v)));
    set({ textOffset: { x: clamp(from.x + dx), y: clamp(from.y + dy) } });
  };
  const arrow = 'flex min-h-touch min-w-[56px] items-center justify-center rounded-xl border-2 border-sun-light bg-white hover:border-sun';
  return (
    <section aria-labelledby="text-adjust-title" className="space-y-4 rounded-3xl bg-white p-4 shadow-card sm:p-5" data-testid="text-adjust">
      <h2 id="text-adjust-title" className="flex items-center gap-2 text-xl font-bold"><Type size={24} aria-hidden="true" className="text-sun-dark" /> {t.edit.sizePos}</h2>
        <div>
          <p className={label}>{t.edit.shape}</p>
          <div className="mt-2 flex flex-wrap gap-2" role="group" aria-label={t.edit.shape}>
            {(['overlay', 'frame'] as const).map((st) => {
              const active = (edits.style ?? card.layout.style ?? 'overlay') === st;
              return (
                <button key={st} type="button" aria-pressed={active} className={chip(active)} data-testid={`style-${st}`}
                  onClick={() => set({ style: st === (card.layout.style ?? 'overlay') ? undefined : st, textOffset: undefined })}>
                  {st === 'frame' ? t.edit.shapeFrame : t.edit.shapeOverlay}
                </button>
              );
            })}
          </div>
        </div>
        <div>
          <p className={label}>{t.edit.size}</p>
          <div className="mt-2 flex items-center gap-3">
            <button type="button" className={chip(false)} onClick={() => resize(-1)} data-testid="text-smaller">{t.edit.smaller} A-</button>
            <span className="min-w-[64px] text-center text-xl font-bold" data-testid="text-size" aria-live="polite">{sizePct}%</span>
            <button type="button" className={chip(false)} onClick={() => resize(1)} data-testid="text-larger">{t.edit.larger} A+</button>
          </div>
        </div>
        <div>
          <p className={label}>{t.edit.position}</p>
          <div className="mt-2 flex flex-wrap gap-2">
            {(['top', 'center', 'bottom'] as TextPosition[]).map((p) => (
              <button key={p} type="button" className={chip(!edits.textOffset && (edits.position ?? card.layout.position) === p)}
                onClick={() => set({ position: p, textOffset: undefined })}>{t.edit[p]}</button>
            ))}
          </div>
          <div className="mt-3 grid w-fit grid-cols-3 gap-2" role="group" aria-label={t.edit.position}>
            <span />
            <button type="button" className={arrow} onClick={() => void nudge(0, -40)} aria-label={t.edit.moveUp} data-testid="move-up"><ArrowUp size={26} aria-hidden="true" /></button>
            <span />
            <button type="button" className={arrow} onClick={() => void nudge(-40, 0)} aria-label={t.edit.moveLeft}><ArrowLeft size={26} aria-hidden="true" /></button>
            <button type="button" className={arrow} onClick={() => void nudge(0, 40)} aria-label={t.edit.moveDown} data-testid="move-down"><ArrowDown size={26} aria-hidden="true" /></button>
            <button type="button" className={arrow} onClick={() => void nudge(40, 0)} aria-label={t.edit.moveRight}><ArrowRight size={26} aria-hidden="true" /></button>
          </div>
        </div>
    </section>
  );
}

/** Reads a photo from the phone, shrinks it (longest side 1600px) and keeps it in memory only — never uploaded. */
async function readPhoto(file: File): Promise<string> {
  const url = URL.createObjectURL(file);
  try {
    const img = await new Promise<HTMLImageElement>((res, rej) => { const i = new Image(); i.onload = () => res(i); i.onerror = rej; i.src = url; });
    const k = Math.min(1, 1600 / Math.max(img.naturalWidth, img.naturalHeight));
    const c = document.createElement('canvas');
    c.width = Math.round(img.naturalWidth * k);
    c.height = Math.round(img.naturalHeight * k);
    c.getContext('2d')!.drawImage(img, 0, 0, c.width, c.height);
    return c.toDataURL('image/jpeg', 0.88);
  } finally { URL.revokeObjectURL(url); }
}

/** "Add my photo" — for invitations (wedding, first birthday) and any card. */
export function PhotoPicker({ edits, onChange, prominent = false }: { edits: CardEdits; onChange: (e: CardEdits) => void; prominent?: boolean }) {
  const { t } = useI18n();
  const [busy, setBusy] = useState(false);
  const btn = 'inline-flex min-h-touch cursor-pointer items-center justify-center gap-2 rounded-xl px-5 text-lg font-bold';
  return (
    <section aria-labelledby="photo-title" className={`space-y-3 rounded-3xl bg-white p-4 shadow-card sm:p-5 ${prominent ? 'ring-2 ring-free/40' : ''}`} data-testid="photo-picker">
      <h2 id="photo-title" className="flex items-center gap-2 text-xl font-bold"><Camera size={24} aria-hidden="true" className="text-sun-dark" /> {t.edit.photoAdd}</h2>
      <div className="flex flex-wrap gap-2">
        <label className={`${btn} bg-free text-white`}>
          <Camera size={22} aria-hidden="true" /> {edits.photo ? t.edit.photoChange : t.edit.photoAdd}
          <input type="file" accept="image/*" className="sr-only" data-testid="photo-input" disabled={busy}
            onChange={async (e) => {
              const f = e.target.files?.[0];
              e.target.value = '';
              if (!f) return;
              setBusy(true);
              try { onChange({ ...edits, photo: await readPhoto(f) }); } finally { setBusy(false); }
            }} />
        </label>
        {edits.photo && (
          <button type="button" className={`${btn} border-2 border-sun-light bg-white`} onClick={() => onChange({ ...edits, photo: undefined })} data-testid="photo-remove">
            <Trash2 size={22} aria-hidden="true" /> {t.edit.photoRemove}
          </button>
        )}
      </div>
      <p className="text-base text-ink/80">{t.edit.photoNote}</p>
    </section>
  );
}
