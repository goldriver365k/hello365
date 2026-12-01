import { useEffect, useState } from 'react';
import { Link, useLocation, useNavigate, useParams } from 'react-router-dom';
import { useI18n } from '../i18n/I18nProvider';
import { cardById, cardsInCategory } from '../data/cards';
import { categoryById } from '../data/categories';
import { useHead } from '../lib/head';
import { useAuth } from '../lib/auth';
import { useFavorites } from '../lib/favorites';
import { editsFromSearch } from '../lib/share';
import type { CardEdits } from '../lib/types';
import { CardCanvas } from '../components/CardCanvas';
import { CardEditor } from '../components/CardEditor';
import { ShareSheet } from '../components/ShareSheet';
import { CardGrid } from '../components/CardThumb';
import { HeartIcon } from '../components/Icons';
import { NotFoundPage } from './NotFoundPage';
import { AdSlot } from '../components/AdSlot';
import { recordCardEvent } from '../lib/settings';

export function CardPage() {
  const { id = '' } = useParams();
  const loc = useLocation();
  const nav = useNavigate();
  const { t, lang, path } = useI18n();
  const { userId } = useAuth();
  const fav = useFavorites(userId);
  const card = cardById(id);
  const [edits, setEdits] = useState<CardEdits>(() => editsFromSearch(loc.search));
  const [editing, setEditing] = useState(false);
  const cat = card ? categoryById(card.category) : undefined;

  useHead({
    title: card ? `${card.text[lang].title} — ${cat?.name[lang] ?? ''}` : t.card.notFound,
    description: card ? `${card.text[lang].body} ${lang === 'ko' ? '무료 인사카드를 카카오톡으로 보내 보세요.' : 'Send this free greeting card in one tap.'}` : undefined,
    lang, path: `/${lang}/card/${id}/`,
  });
  useEffect(() => { if (card) recordCardEvent(card.id, 'views'); }, [card]);
  if (!card) return <NotFoundPage />;
  const text = { title: edits.title ?? card.text[lang].title, body: edits.body ?? card.text[lang].body };

  return (
    <div className="space-y-6">
      <button type="button" onClick={() => (window.history.length > 1 ? nav(-1) : nav(path(`${card.category}/`)))} className="min-h-touch rounded-xl bg-white px-4 text-lg font-semibold shadow">
        ← {t.card.back}
      </button>
      <div className="grid gap-6 md:grid-cols-2">
        <div className="space-y-3">
          <h1 className="sr-only">{text.title}</h1>
          <div className="relative">
            <CardCanvas card={card} lang={lang} edits={edits} eager size={720} alt={`${text.title} — ${text.body}`} className="shadow-card" />
            <button type="button" onClick={() => fav.toggle(card.id)} aria-pressed={fav.has(card.id)} aria-label={fav.has(card.id) ? t.today.favorited : t.today.favorite}
              className="absolute right-3 top-3 flex h-14 w-14 items-center justify-center rounded-full bg-white/90 shadow">
              <HeartIcon filled={fav.has(card.id)} />
            </button>
          </div>
          {card.license.status === 'placeholder' && <p className="text-base text-ink/80">ⓘ {t.card.placeholderNote}</p>}
          <button type="button" aria-expanded={editing} onClick={() => setEditing((v) => !v)}
            className="min-h-[56px] w-full rounded-2xl border-2 border-sun bg-white text-lg font-bold">
            ✏️ {editing ? t.card.hideEdit : t.card.edit}
          </button>
          {editing && <CardEditor card={card} edits={edits} onChange={setEdits} />}
        </div>
        <div><ShareSheet card={card} edits={edits} /></div>
      </div>
      <AdSlot slot="card_bottom" />
      <section>
        <h2 className="mb-3 text-[26px] font-bold">{t.card.similar}</h2>
        <CardGrid cards={cardsInCategory(card.category).filter((c) => c.id !== card.id).slice(0, 4)} />
        {cat && <Link to={path(`${cat.id}/`)} className="mt-4 inline-flex min-h-touch items-center rounded-xl bg-white px-4 text-lg font-semibold shadow">{cat.icon} {cat.name[lang]} →</Link>}
      </section>
    </div>
  );
}
