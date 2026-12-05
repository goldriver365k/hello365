import { Link } from 'react-router-dom';
import { useI18n } from '../i18n/I18nProvider';
import { useAuth } from '../lib/auth';
import { useFavorites } from '../lib/favorites';
import type { GreetingCard } from '../lib/types';
import { CardCanvas } from './CardCanvas';
import { HeartIcon } from './Icons';

export function CardThumb({ card }: { card: GreetingCard }) {
  const { lang, path, t } = useI18n();
  const { userId } = useAuth();
  const fav = useFavorites(userId);
  const text = card.text[lang];
  const on = fav.has(card.id);
  // One link (thumbnail + title) + one sibling heart button: 2 tab stops per card, the link is named by its title.
  // The heart sits beside the title, never on the picture, so it can't cover the card's own words.
  return (
    <div className="relative">
      <Link to={path(`card/${card.id}/`)} className="group block rounded-[14px]" data-testid="card-thumb">
        <span className="print">
          <CardCanvas card={card} lang={lang} size={400} alt="" />
        </span>
        <span className="mt-2 line-clamp-2 min-h-[2.8em] pl-0.5 pr-12 text-[18px] font-bold leading-[1.4] text-ink [overflow-wrap:anywhere] [word-break:keep-all] lg:text-[22px]" data-testid="card-title">{text.title}</span>
      </Link>
      <button
        type="button"
        onClick={() => fav.toggle(card.id)}
        aria-pressed={on}
        aria-label={`${on ? t.today.favorited : t.today.favorite}: ${text.title}`}
        className="absolute -right-1 bottom-0 flex h-12 w-12 items-center justify-center rounded-full transition-colors hover:bg-sun-light"
      >
        <HeartIcon filled={on} />
      </button>
    </div>
  );
}

export function CardGrid({ cards }: { cards: GreetingCard[] }) {
  return (
    <ul className="grid grid-cols-2 gap-4 sm:grid-cols-3 lg:grid-cols-4" role="list">
      {cards.map((c) => (
        <li key={c.id}><CardThumb card={c} /></li>
      ))}
    </ul>
  );
}
