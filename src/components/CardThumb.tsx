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
  return (
    <div>
      <Link to={path(`card/${card.id}/`)} className="block rounded-2xl shadow-card transition-transform duration-200 hover:-translate-y-0.5 focus-visible:outline focus-visible:outline-4 focus-visible:outline-sun-dark" data-testid="card-thumb">
        <CardCanvas card={card} lang={lang} size={400} alt={`${text.title} — ${text.body}`} />
      </Link>
      <div className="mt-1 flex items-center justify-between gap-1">
        <Link to={path(`card/${card.id}/`)} className="flex min-h-touch min-w-0 flex-1 items-center truncate text-[17px] font-semibold">{text.title}</Link>
        <button
          type="button"
          onClick={() => fav.toggle(card.id)}
          aria-pressed={on}
          aria-label={on ? t.today.favorited : t.today.favorite}
          className="flex h-12 w-12 shrink-0 items-center justify-center rounded-full border border-sun-light bg-white shadow-sm transition-colors hover:border-sun"
        >
          <HeartIcon filled={on} />
        </button>
      </div>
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
