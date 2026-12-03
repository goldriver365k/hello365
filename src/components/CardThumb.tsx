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
  return (
    <div className="relative">
      <Link to={path(`card/${card.id}/`)} className="group block rounded-[20px]" data-testid="card-thumb">
        <span className="block overflow-hidden rounded-[20px] border border-[rgba(120,80,20,0.10)] bg-white shadow-[0_4px_14px_rgba(120,80,20,0.10)] transition-[transform,box-shadow] duration-200 ease-out group-hover:shadow-card-hover motion-safe:group-hover:scale-[1.02] motion-safe:group-active:scale-[0.99]">
          <CardCanvas card={card} lang={lang} size={400} alt="" className="!rounded-[20px]" />
        </span>
        <span className="mt-2 line-clamp-2 min-h-[2.8em] px-0.5 text-[18px] font-bold leading-[1.4] text-ink [overflow-wrap:anywhere] [word-break:keep-all] lg:text-[22px]" data-testid="card-title">{text.title}</span>
      </Link>
      <button
        type="button"
        onClick={() => fav.toggle(card.id)}
        aria-pressed={on}
        aria-label={`${on ? t.today.favorited : t.today.favorite}: ${text.title}`}
        className="absolute right-2 top-2 flex h-12 w-12 items-center justify-center rounded-full border border-[rgba(120,80,20,.12)] bg-white/95 shadow-[0_2px_6px_rgba(120,80,20,.10)] transition-colors hover:border-sun"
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
