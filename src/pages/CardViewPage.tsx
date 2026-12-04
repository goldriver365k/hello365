import { useEffect } from 'react';
import { useLocation } from 'react-router-dom';
import { cardById } from '../data/cards';
import { editsFromSearch } from '../lib/share';
import { CardCanvas } from '../components/CardCanvas';
import { useI18n } from '../i18n/I18nProvider';

/**
 * What a recipient sees when they tap a shared link (…/card/<id>/?v=1): only the card picture,
 * full screen — no site header, menus or buttons. Press and hold to save the picture.
 */
export function CardViewPage({ id }: { id: string }) {
  const { lang } = useI18n();
  const loc = useLocation();
  const card = cardById(id);
  const edits = editsFromSearch(loc.search);
  const title = card ? (edits.title ?? card.text[lang].title) : '';

  useEffect(() => {
    if (title) document.title = title;
    document.body.style.background = '#111';
    return () => { document.body.style.background = ''; };
  }, [title]);

  if (!card) return <main className="grid min-h-[100dvh] place-items-center bg-[#111]" />;
  return (
    <main className="grid min-h-[100dvh] place-items-center bg-[#111] p-2" data-testid="card-view">
      <h1 className="sr-only">{title}</h1>
      <div className="w-[min(100%,calc(100dvh-16px))]">
        <CardCanvas card={card} lang={lang} edits={edits} size={1080} eager alt={`${title} — ${edits.body ?? card.text[lang].body}`} className="block w-full rounded-lg" />
      </div>
    </main>
  );
}
