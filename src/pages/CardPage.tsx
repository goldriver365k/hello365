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
      {/* Mobile order: card → how to send → tools. Desktop: card + tools on the left, sending on the right. */}
      <div className="grid gap-6 md:grid-cols-2 md:items-start">
        <div className="md:col-start-1 md:row-start-1">
          <h1 className="sr-only">{text.title}</h1>
          <CardCanvas card={card} lang={lang} edits={edits} eager size={720} alt={`${text.title} — ${text.body}`} className="shadow-card" />
        </div>
        <div className="md:col-start-2 md:row-span-2 md:row-start-1 md:sticky md:top-24"><ShareSheet card={card} edits={edits} /></div>
        <div className="space-y-3 md:col-start-1 md:row-start-2">
          <div className="grid grid-cols-2 gap-3">
            <button type="button" onClick={() => fav.toggle(card.id)} aria-pressed={fav.has(card.id)}
              className="flex min-h-[56px] items-center justify-center gap-2 rounded-2xl border-2 border-sun-light bg-white text-lg font-bold">
              <HeartIcon filled={fav.has(card.id)} /> {fav.has(card.id) ? t.today.favorited : t.today.favorite}
            </button>
            <button type="button" aria-expanded={editing} onClick={() => setEditing((v) => !v)}
              className="min-h-[56px] rounded-2xl border-2 border-sun bg-white text-lg font-bold">
              ✏️ {editing ? t.card.hideEdit : t.card.editShort}
            </button>
          </div>
          {editing && <CardEditor card={card} edits={edits} onChange={setEdits} />}
          {card.license.status === 'placeholder' && <p className="text-base text-ink/80">ⓘ {t.card.placeholderNote}</p>}
        </div>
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
