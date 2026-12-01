import { Link, useParams } from 'react-router-dom';
import { useI18n } from '../i18n/I18nProvider';
import { CARDS, cardsInCategory } from '../data/cards';
import { CATEGORIES, categoryById } from '../data/categories';
import { useHead } from '../lib/head';
import { CardGrid } from '../components/CardThumb';
import { AdSlot } from '../components/AdSlot';
import { Emoji } from '../components/Emoji';
import { LayoutGrid } from 'lucide-react';
import { NotFoundPage } from './NotFoundPage';

export function CardListPage({ all = false }: { all?: boolean }) {
  const { category = '' } = useParams();
  const { t, lang, path, f } = useI18n();
  const cat = all ? null : categoryById(category);
  const cards = cat ? cardsInCategory(cat.id) : CARDS;

  useHead({
    title: cat ? cat.seo[lang].title : lang === 'ko' ? '전체 인사카드 · 무료 인사카드 보내기' : 'All Greeting Cards — Free Greeting Cards',
    description: cat ? cat.seo[lang].description : lang === 'ko' ? '아침 인사, 건강, 행복, 감사, 행운, 저녁 인사, 생일 축하 등 무료 인사카드 전체 모음.' : 'Browse all free greeting cards: good morning, health, happiness, thank you, good luck, good night and birthday.',
    lang, path: `/${lang}/${cat ? cat.id : 'cards'}/`,
  });
  if (!all && !cat) return <NotFoundPage />;

  return (
    <div className="space-y-6">
      <header className="flex items-center gap-4 rounded-3xl bg-gradient-to-r from-sun-light/70 to-transparent p-4 sm:p-6">
        <span className="flex h-20 w-20 shrink-0 items-center justify-center rounded-2xl bg-white shadow-sm">
          {cat ? <Emoji name={cat.emoji} size={60} /> : <LayoutGrid size={40} aria-hidden="true" className="text-sun-dark" />}
        </span>
        <div>
          <h1 className="text-[30px] font-extrabold sm:text-[34px]">{cat ? cat.name[lang] : t.nav.all}</h1>
          <p className="text-lg">{t.card.step} · {f(t.categories.count, { n: cards.length })}</p>
        </div>
      </header>
      <nav aria-label="categories" className="-mx-4 flex snap-x gap-2 overflow-x-auto px-4 pb-2">
        <Link to={path('cards/')} aria-current={all ? 'page' : undefined}
          className={`min-h-touch flex shrink-0 snap-start items-center rounded-full border-2 px-4 text-lg font-semibold transition-colors ${all ? 'border-sun-dark bg-sun-dark text-white' : 'border-sun-light bg-white hover:border-sun'}`}>{t.categories.all}</Link>
        {CATEGORIES.map((c) => (
          <Link key={c.id} to={path(`${c.id}/`)} aria-current={cat?.id === c.id ? 'page' : undefined}
            className={`min-h-touch flex shrink-0 snap-start items-center gap-2 rounded-full border-2 py-1 pl-2 pr-4 text-lg font-semibold transition-colors ${cat?.id === c.id ? 'border-sun-dark bg-sun-dark text-white' : 'border-sun-light bg-white hover:border-sun'}`}>
            <Emoji name={c.emoji} size={30} /> {c.name[lang]}
          </Link>
        ))}
      </nav>
      <AdSlot slot="category_below" />
      <CardGrid cards={cards.slice(0, 12)} />
      {cards.length > 12 && (
        <>
          <AdSlot slot="list_mid" />
          <CardGrid cards={cards.slice(12)} />
        </>
      )}
    </div>
  );
}
