import { useEffect, useState } from 'react';
import { LOCALES } from '../lib/locales';
import { Link, useLocation, useNavigate, useParams } from 'react-router-dom';
import { useI18n } from '../i18n/I18nProvider';
import { cardById, cardsInCategory, imageKey, uniqueByImage } from '../data/cards';
import { GreetingPicker } from '../components/GreetingPicker';
import { categoryById } from '../data/categories';
import { SITE_URL, useHead } from '../lib/head';
import { useAuth } from '../lib/auth';
import { useFavorites } from '../lib/favorites';
import { editsFromSearch } from '../lib/share';
import type { CardEdits } from '../lib/types';
import { CardCanvas } from '../components/CardCanvas';
import { cardSeoTitle } from '../lib/cardSeo';
import { CardEditor, PhotoPicker, TextAdjust } from '../components/CardEditor';
import { ShareSheet } from '../components/ShareSheet';
import { CardGrid } from '../components/CardThumb';
import { HeartIcon } from '../components/Icons';
import { NotFoundPage } from './NotFoundPage';
import { AdSlot } from '../components/AdSlot';
import { MotionToggle } from '../components/Layout';
import { Emoji } from '../components/Emoji';
import { ArrowLeft, ChevronRight, Pencil } from 'lucide-react';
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
  const [editing, setEditing] = useState(() => new URLSearchParams(loc.search).get('edit') === '1');
  const cat = card ? categoryById(card.category) : undefined;

  useHead({
    title: card ? cardSeoTitle(card.text[lang].title, cat?.name[lang] ?? '', card.text[lang].tag) : t.notFound.title,
    description: card ? `${card.text[lang].body} ${LOCALES[lang].cardSuffix}` : undefined,
    lang, path: `/${lang}/card/${id}/`, noindex: !card,
    // Same preview picture as the prerendered page (public/og, checked by cardPreview.test.ts).
    image: card?.image ? `${SITE_URL}/og/${card.image.split('/').pop()!.replace(/\.[a-z]+$/, '.jpg')}` : undefined,
  });
  useEffect(() => { if (card) recordCardEvent(card.id, 'views'); }, [card]);
  if (!card) return <NotFoundPage />;
  const text = { title: edits.title ?? card.text[lang].title, body: edits.body ?? card.text[lang].body };

  return (
    <div className="space-y-6">
      <button type="button" onClick={() => (window.history.length > 1 ? nav(-1) : nav(path(`${card.category}/`)))} className="inline-flex min-h-touch items-center gap-2 rounded-xl bg-white px-4 text-lg font-semibold shadow-sm">
        <ArrowLeft size={22} aria-hidden="true" /> {t.card.back}
      </button>
      {/* Mobile order: card → how to send → tools. Desktop: card + tools on the left, sending on the right. */}
      <div className="grid gap-6 md:grid-cols-2 md:items-start">
        <div className="min-w-0 md:col-start-1 md:row-start-1">
          <div className="rounded-[24px] border border-[rgba(120,80,20,0.10)] bg-white p-2 shadow-[0_10px_30px_rgba(120,80,20,0.14)]">
            <CardCanvas card={card} lang={lang} edits={edits} eager animated size={720} alt={`${text.title} — ${text.body}`} className="!rounded-[18px]" />
          </div>
          <div className="mt-3 flex flex-wrap items-center justify-between gap-x-3 gap-y-1">
            <h1 className="min-w-0 text-[24px] font-bold leading-[1.3] tracking-[-0.02em] sm:text-[28px] [overflow-wrap:anywhere] [word-break:keep-all]">{text.title}</h1>
            {cat && <Link to={path(`${cat.id}/`)} className="inline-flex min-h-touch min-w-touch items-center justify-center rounded-full border border-sun-light bg-white px-4 text-[18px] font-semibold text-sun-deep transition-colors duration-150 hover:border-sun">{cat.name[lang]}</Link>}
          </div>
          {card.text[lang].pic && <p data-testid="card-about" className="mt-3 text-[18px] leading-[1.6] text-ink/80">{t.card.about.replace('{pic}', card.text[lang].pic!)}</p>}
          {cat?.invite && <div className="mt-4"><PhotoPicker edits={edits} onChange={setEdits} prominent /></div>}
          <div className="mt-4"><TextAdjust card={card} edits={edits} onChange={setEdits} /></div>
          <div className="mt-4"><GreetingPicker card={card} edits={edits} onChange={setEdits} onCustom={() => { setEditing(true); setTimeout(() => document.getElementById('card-editor')?.scrollIntoView({ behavior: 'smooth', block: 'start' }), 50); }} /></div>
        </div>
        <div className="min-w-0 md:col-start-2 md:row-span-2 md:row-start-1 md:sticky md:top-24"><ShareSheet card={card} edits={edits} /></div>
        <div className="min-w-0 space-y-3 md:col-start-1 md:row-start-2">
          <div className="grid grid-cols-2 gap-3">
            <button type="button" onClick={() => fav.toggle(card.id)} aria-pressed={fav.has(card.id)}
              className="flex min-h-[56px] items-center justify-center gap-2 rounded-2xl border-2 border-sun-light bg-white text-lg font-bold">
              <HeartIcon filled={fav.has(card.id)} /> {fav.has(card.id) ? t.today.favorited : t.today.favorite}
            </button>
            <button type="button" aria-expanded={editing} onClick={() => setEditing((v) => !v)}
              className="flex min-h-[56px] items-center justify-center gap-2 rounded-2xl border-2 border-sun bg-white text-lg font-bold">
              <Pencil size={22} aria-hidden="true" className="text-sun-dark" /> {editing ? t.card.hideEdit : t.card.editShort}
            </button>
          </div>
          {editing && <div id="card-editor" className="scroll-mt-24"><CardEditor card={card} edits={edits} onChange={setEdits} /></div>}
          {editing && !cat?.invite && <PhotoPicker edits={edits} onChange={setEdits} />}
          <MotionToggle className="w-full justify-center" />
          {card.license.status === 'placeholder' && <p className="text-base text-ink/80">ⓘ {t.card.placeholderNote}</p>}
        </div>
      </div>
      <AdSlot slot="card_bottom" />
      <section>
        <h2 className="mb-3 text-[26px] font-bold leading-[1.28] sm:text-[30px]">{t.card.similar}</h2>
        <CardGrid cards={uniqueByImage(cardsInCategory(card.category)).filter((c) => imageKey(c) !== imageKey(card)).slice(0, 4)} />
        {cat && <Link to={path(`${cat.id}/`)} className="mt-4 inline-flex min-h-touch items-center gap-2 rounded-xl bg-white px-4 text-lg font-semibold shadow-sm"><Emoji name={cat.emoji} size={30} /> {cat.name[lang]} <ChevronRight size={22} aria-hidden="true" /></Link>}
      </section>
    </div>
  );
}
