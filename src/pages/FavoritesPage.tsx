import { useState } from 'react';
import { useI18n } from '../i18n/I18nProvider';
import { CARDS } from '../data/cards';
import { useAuth } from '../lib/auth';
import { getLocalFavorites, importLocalFavorites, useFavorites } from '../lib/favorites';
import { useHead } from '../lib/head';
import { CardGrid } from '../components/CardThumb';
import { useToast } from '../components/Toast';
import { Emoji } from '../components/Emoji';

export function FavoritesPage() {
  const { t, lang, f } = useI18n();
  const { userId } = useAuth();
  const fav = useFavorites(userId);
  const toast = useToast();
  const [localCount, setLocalCount] = useState(() => (userId ? getLocalFavorites().length : 0));
  useHead({ title: t.favorites.title, lang, path: `/${lang}/favorites/`, noindex: true });
  const cards = CARDS.filter((c) => fav.ids.includes(c.id));

  return (
    <div className="space-y-5">
      <h1 className="flex items-center gap-3 text-[30px] font-extrabold"><Emoji name="heart" size={44} />{t.favorites.title}</h1>
      {!userId && <p className="rounded-2xl bg-sun-light/60 p-4 text-lg">{t.favorites.localNote}</p>}
      {userId && localCount > 0 && (
        <button type="button" className="min-h-touch rounded-xl bg-free px-4 text-lg font-bold text-white"
          onClick={async () => { await importLocalFavorites(userId); setLocalCount(0); toast(t.favorites.imported); window.location.reload(); }}>
          {f(t.favorites.import, { n: localCount })}
        </button>
      )}
      {cards.length ? <CardGrid cards={cards} /> : <p className="py-10 text-center text-lg">{t.favorites.empty}</p>}
    </div>
  );
}
