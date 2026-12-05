import { useRef } from 'react';
import { Link } from 'react-router-dom';
import { ChevronLeft, ChevronRight } from 'lucide-react';
import { useI18n } from '../i18n/I18nProvider';
import type { GreetingCard } from '../lib/types';
import { CardThumb } from './CardThumb';
import { Emoji } from './Emoji';

/**
 * Horizontal, finger-swipeable card row. Native CSS scroll-snap (no carousel library):
 * smooth on low-end phones, works with screen readers and keyboard; arrow buttons for mouse users.
 */
export function CardRail({ id, title, emoji, cards, seeAll }: { id: string; title: string; emoji?: string; cards: GreetingCard[]; seeAll?: string }) {
  const { t } = useI18n();
  const ref = useRef<HTMLUListElement>(null);
  if (!cards.length) return null;
  const scroll = (dir: 1 | -1) => ref.current?.scrollBy({ left: dir * ref.current.clientWidth * 0.85, behavior: 'smooth' });
  return (
    <section id={id} aria-labelledby={`${id}-title`} className="space-y-3">
      <div className="flex items-center justify-between gap-2">
        <h2 id={`${id}-title`} className="flex items-center gap-2 text-[26px] font-bold leading-[1.28] tracking-[-0.02em] sm:text-[30px]">{emoji && <Emoji name={emoji} size={36} />}{title}</h2>
        <div className="flex shrink-0 items-center gap-2">
          {seeAll && <Link to={seeAll} className="hidden min-h-touch items-center rounded-full px-3 text-lg font-semibold text-sun-deep hover:bg-sun-light sm:flex">{t.popular.seeAll}<span className="sr-only">: {title}</span></Link>}
          <button type="button" onClick={() => scroll(-1)} aria-label={t.popular.prev} className="hidden h-12 w-12 items-center justify-center rounded-full border-2 border-sun-light bg-white hover:border-sun md:flex"><ChevronLeft size={26} aria-hidden="true" /></button>
          <button type="button" onClick={() => scroll(1)} aria-label={t.popular.next} className="hidden h-12 w-12 items-center justify-center rounded-full border-2 border-sun-light bg-white hover:border-sun md:flex"><ChevronRight size={26} aria-hidden="true" /></button>
        </div>
      </div>
      <ul ref={ref} role="list" aria-label={`${title} — ${t.popular.swipe}`}
        className="-mx-4 flex snap-x snap-mandatory scroll-px-4 gap-4 overflow-x-auto scroll-smooth px-4 pb-3 [scrollbar-width:none] md:[scrollbar-width:thin]">
        {cards.map((c) => (
          <li key={c.id} className="w-[44%] shrink-0 snap-start sm:w-[30%] lg:w-[23%]"><CardThumb card={c} /></li>
        ))}
      </ul>
    </section>
  );
}
