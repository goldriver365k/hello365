import { useI18n } from '../i18n/I18nProvider';
import { FONTS } from '../lib/compose';
import type { CardEdits, FontKey, GreetingCard, TextPosition } from '../lib/types';
import { cardsInCategory } from '../data/cards';

const COLORS = ['#3A2A14', '#FFFFFF', '#B9761A', '#1F6B45', '#2F5D8A', '#C0392B', '#6A1B9A'];

export function CardEditor({ card, edits, onChange }: { card: GreetingCard; edits: CardEdits; onChange: (e: CardEdits) => void }) {
  const { t, lang } = useI18n();
  const base = card.text[lang];
  const set = (patch: CardEdits) => onChange({ ...edits, ...patch });
  const titleSize = edits.titleSize ?? card.layout.titleSize;
  const suggestions = cardsInCategory(card.category).filter((c) => c.id !== card.id).slice(0, 5);
  const field = 'mt-1 w-full rounded-xl border-2 border-sun-light bg-white px-4 py-3 text-lg focus:border-sun focus:outline-none';
  const label = 'block text-lg font-semibold';
  const chip = (active: boolean) =>
    `min-h-touch rounded-xl border-2 px-4 text-lg font-semibold ${active ? 'border-sun bg-sun text-white' : 'border-sun-light bg-white'}`;

  return (
    <div className="space-y-5 rounded-3xl bg-white p-4 shadow-card">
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
            <button key={c} type="button" aria-label={c} onClick={() => set({ color: c })}
              className={`h-12 w-12 rounded-full border-4 ${(edits.color ?? card.layout.color) === c ? 'border-sun' : 'border-sun-light'}`} style={{ background: c }} />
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

      <div>
        <p className={label}>{t.edit.position}</p>
        <div className="mt-2 flex gap-2">
          {(['top', 'center', 'bottom'] as TextPosition[]).map((p) => (
            <button key={p} type="button" className={chip((edits.position ?? card.layout.position) === p)} onClick={() => set({ position: p })}>{t.edit[p]}</button>
          ))}
        </div>
      </div>

      <button type="button" className="min-h-touch w-full rounded-xl border-2 border-ink/30 text-lg" onClick={() => onChange({})}>{t.edit.reset}</button>
    </div>
  );
}
