import { useState } from 'react';
import { Link } from 'react-router-dom';
import { usePopularCardIds } from '../lib/popular';
import { useI18n } from '../i18n/I18nProvider';
import { CARDS } from '../data/cards';
import { useAuth } from '../lib/auth';
import { getLocalFavorites, importLocalFavorites, useFavorites } from '../lib/favorites';
import { useHead } from '../lib/head';
import { CardGrid } from '../components/CardThumb';
import { useToast } from '../components/Toast';
import { Emoji } from '../components/Emoji';

export function FavoritesPage() {
  const { t, lang, f, path } = useI18n();
  const { userId } = useAuth();
  const fav = useFavorites(userId);
  const toast = useToast();
  const [localCount, setLocalCount] = useState(() => (userId ? getLocalFavorites().length : 0));
  useHead({ title: t.favorites.title, lang, path: `/${lang}/favorites/`, noindex: true });
  const cards = CARDS.filter((c) => fav.ids.includes(c.id));
  const popularIds = usePopularCardIds(8);
  const seen = new Set<string>();
  const suggestions = [...popularIds.map((id) => CARDS.find((c) => c.id === id)), ...CARDS.filter((c) => c.featured)]
    .filter((c): c is (typeof CARDS)[number] => !!c && !seen.has(c.image ?? c.id) && !!seen.add(c.image ?? c.id)).slice(0, 4);

  return (
    <div className="space-y-5">
      <h1 className="flex items-center gap-3 text-[30px] font-extrabold"><Emoji name="heart" size={44} />{t.favorites.title}</h1>
      {!userId && cards.length > 0 && <p className="rounded-[20px] bg-sun-light/60 p-4 text-[18px]">{t.favorites.localNote}</p>}
      {userId && localCount > 0 && (
        <button type="button" className="min-h-touch rounded-xl bg-free px-4 text-lg font-bold text-white"
          onClick={async () => { await importLocalFavorites(userId); setLocalCount(0); toast(t.favorites.imported); window.location.reload(); }}>
          {f(t.favorites.import, { n: localCount })}
        </button>
      )}
      {cards.length ? <CardGrid cards={cards} /> : (
        <>
          <section className="rounded-[32px] bg-[#FFF8EC] px-5 py-8 text-center" aria-labelledby="fav-empty">
            <h2 id="fav-empty" className="text-[22px] font-bold leading-[1.35]">{t.favorites.empty.split(/[.。]/)[0]}</h2>
            <p className="mt-2 text-[18px]">{t.favorites.emptyHint}</p>
            <div className="mt-5 flex flex-col gap-3 sm:flex-row sm:justify-center">
              <Link to={path('cards/')} className="flex min-h-[60px] items-center justify-center rounded-[20px] bg-free px-8 text-[22px] font-bold text-white hover:bg-free-dark">{t.favorites.browse}</Link>
              <Link to={path()} className="flex min-h-[60px] items-center justify-center rounded-[20px] border-2 border-sun-light bg-white px-8 text-[22px] font-bold hover:border-sun">{t.nav.home}</Link>
            </div>
            {!userId && <p className="mt-4 text-[15px]"><Link to={path('login/')} className="font-semibold text-sun-deep underline underline-offset-4">{t.favorites.loginKeep}</Link></p>}
          </section>
          <section aria-labelledby="fav-suggest" className="space-y-4">
            <h2 id="fav-suggest" className="text-[26px] font-bold leading-[1.28] sm:text-[30px]">{t.favorites.suggest}</h2>
            <CardGrid cards={suggestions} />
          </section>
        </>
      )}
    </div>
  );
}
