import { useState } from 'react';
import { Check, PenLine } from 'lucide-react';
import { useI18n } from '../i18n/I18nProvider';
import { greetingsFor } from '../data/cards';
import type { CardEdits, GreetingCard } from '../lib/types';

const FIRST = 6;

/**
 * One picture, many messages: the greetings of this card's type, one tap puts a message on the card
 * (and into the shared link). "Write your own" opens the editor.
 */
export function GreetingPicker({ card, edits, onChange, onCustom }: {
  card: GreetingCard; edits: CardEdits; onChange: (e: CardEdits) => void; onCustom: () => void;
}) {
  const { t, lang, f } = useI18n();
  const all = greetingsFor(card, lang);
  const [open, setOpen] = useState(false);
  const own = card.text[lang];
  const current = { title: edits.title ?? own.title, body: edits.body ?? own.body };
  const activeIdx = all.findIndex((g) => g.title === current.title && g.body === current.body);
  // Keep the chosen message visible even when the list is short.
  const shown = open ? all : all.slice(0, Math.max(FIRST, activeIdx + 1));
  if (all.length < 2) return null;

  return (
    <section aria-labelledby="pick-title" className="rounded-[24px] border border-sun-light bg-white p-4 sm:p-5" data-testid="greeting-picker">
      <h2 id="pick-title" className="text-[22px] font-bold leading-[1.3]">{t.pick.title}</h2>
      <p className="mt-1 text-[18px] text-[#5A4A33]">{t.pick.hint}</p>
      <ul className="mt-3 space-y-2" role="list">
        {shown.map((g, i) => {
          const active = i === activeIdx;
          return (
            <li key={`${g.id}-${i}`}>
              <button type="button" aria-pressed={active} data-testid="greeting-option"
                onClick={() => onChange({ ...edits, ...(g.title === own.title && g.body === own.body ? { title: undefined, body: undefined } : { title: g.title, body: g.body }) })}
                className={`flex min-h-touch w-full items-start gap-3 rounded-[16px] border-2 px-4 py-3 text-left transition-colors duration-150 ${active ? 'border-free bg-[#EEF7F1]' : 'border-transparent bg-cream hover:border-sun-light'}`}>
                <span aria-hidden="true" className={`mt-0.5 flex h-6 w-6 shrink-0 items-center justify-center rounded-full border-2 ${active ? 'border-free bg-free text-white' : 'border-sun-light bg-white'}`}>
                  {active && <Check size={16} strokeWidth={3} />}
                </span>
                <span className="min-w-0 text-[18px] leading-[1.45] [overflow-wrap:anywhere]">
                  <strong className="block">{g.title}</strong>
                  <span className="text-[#5A4A33]">{g.body}</span>
                </span>
                {active && <span className="sr-only">{t.pick.chosen}</span>}
              </button>
            </li>
          );
        })}
      </ul>
      <div className="mt-3 flex flex-wrap gap-2">
        {!open && all.length > shown.length && (
          <button type="button" onClick={() => setOpen(true)} data-testid="greeting-more"
            className="min-h-touch rounded-full border-2 border-sun-light bg-white px-4 text-[18px] font-semibold hover:border-sun">
            {f(t.pick.more, { n: all.length - shown.length })}
          </button>
        )}
        <button type="button" onClick={onCustom} data-testid="greeting-custom"
          className="inline-flex min-h-touch items-center gap-2 rounded-full border-2 border-sun bg-white px-4 text-[18px] font-bold hover:bg-sun-light/40">
          <PenLine size={20} aria-hidden="true" className="text-sun-dark" /> {t.pick.custom}
        </button>
      </div>
    </section>
  );
}
