import { lazy, Suspense, useEffect, useRef, useState, type ReactNode } from 'react';
import { ImageIcon, Move, Palette, PenLine, Smile } from 'lucide-react';
import { useI18n } from '../i18n/I18nProvider';
import { FONTS, renderCard } from '../lib/compose';
import type { CardEdits, FontKey, GreetingCard, TextPosition } from '../lib/types';
import { CARDS, cardsInCategory } from '../data/cards';
import { Emoji } from './Emoji';

const DragEditor = lazy(() => import('./DragEditor'));
const COLORS = ['#3A2A14', '#FFFFFF', '#B9761A', '#1F6B45', '#2F5D8A', '#C0392B', '#6A1B9A'];
const STICKERS = ['heart', 'sparkles', 'blossom', 'bouquet', 'clover', 'star', 'sun-face', 'coffee', 'cake', 'gift', 'party', 'confetti', 'dove', 'love-letter', 'herb', 'leaf', 'moon', 'smile'];
/** One background per art theme, so people can swap the picture but keep their message. */
const BACKGROUNDS = Array.from(new Map(CARDS.map((c) => [`${c.art.theme}-${c.art.palette[0]}`, c])).values()).slice(0, 18);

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
  const titleSize = edits.titleSize ?? card.layout.titleSize;
  const suggestions = cardsInCategory(card.category).filter((c) => c.id !== card.id).slice(0, 5);
  const field = 'mt-1 w-full rounded-xl border-2 border-sun-light bg-white px-4 py-3 text-lg focus:border-sun focus:outline-none';
  const label = 'block text-lg font-semibold';
  const chip = (active: boolean) =>
    `min-h-touch rounded-xl border-2 px-4 text-lg font-semibold transition-colors ${active ? 'border-sun bg-sun-dark text-white' : 'border-sun-light bg-white hover:border-sun'}`;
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
        {suggestions.length > 0 && (
          <div>
            <p className={label}>{t.edit.suggestions}</p>
            <ul className="mt-2 space-y-2">
              {suggestions.map((s) => (
                <li key={s.id}>
                  <button type="button" className="w-full rounded-xl bg-cream px-4 py-3 text-left text-lg hover:bg-sun-light"
                    onClick={() => set({ title: s.text[lang].title, body: s.text[lang].body })}>
                    <strong>{s.text[lang].title}</strong> — {s.text[lang].body}
                  </button>
                </li>
              ))}
            </ul>
          </div>
        )}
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
        <div>
          <p className={label}>{t.edit.position}</p>
          <div className="mt-2 flex flex-wrap gap-2">
            {(['top', 'center', 'bottom'] as TextPosition[]).map((p) => (
              <button key={p} type="button" className={chip(!edits.textOffset && (edits.position ?? card.layout.position) === p)}
                onClick={() => set({ position: p, textOffset: undefined })}>{t.edit[p]}</button>
            ))}
          </div>
        </div>
      </Section>

      <Section icon={<Palette size={24} aria-hidden="true" className="text-sun-dark" />} title={t.edit.style}>
        <div>
          <p className={label}>{t.edit.size}</p>
          <div className="mt-2 flex gap-3">
            <button type="button" className={chip(false)} onClick={() => set({ titleSize: Math.max(48, titleSize - 8), bodySize: Math.max(32, (edits.bodySize ?? card.layout.bodySize) - 4) })}>{t.edit.smaller} A-</button>
            <button type="button" className={chip(false)} onClick={() => set({ titleSize: Math.min(120, titleSize + 8), bodySize: Math.min(72, (edits.bodySize ?? card.layout.bodySize) + 4) })}>{t.edit.larger} A+</button>
          </div>
        </div>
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
            {(Object.keys(FONTS) as FontKey[]).map((k) => (
              <button key={k} type="button" className={chip((edits.font ?? card.layout.font) === k)} style={{ fontFamily: FONTS[k].family }} onClick={() => set({ font: k })}>
                {lang === 'ko' ? '가나다 Aa' : 'Hello Aa'}
              </button>
            ))}
          </div>
        </div>
      </Section>

      <button type="button" className="min-h-touch w-full rounded-xl border-2 border-ink/30 text-lg" onClick={() => { onChange({}); setShowLayout(false); }}>{t.edit.reset}</button>
    </div>
  );
}
