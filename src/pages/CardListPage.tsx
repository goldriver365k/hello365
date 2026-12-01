import { Link, useParams } from 'react-router-dom';
import { useI18n } from '../i18n/I18nProvider';
import { CARDS, cardsInCategory } from '../data/cards';
import { CATEGORIES, categoryById } from '../data/categories';
import { useHead } from '../lib/head';
import { CardGrid } from '../components/CardThumb';
import { AdSlot } from '../components/AdSlot';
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
      <h1 className="text-[30px] font-extrabold">{cat ? `${cat.icon} ${cat.name[lang]}` : t.nav.all}</h1>
      <p className="text-lg">{t.card.step} · {f(t.categories.count, { n: cards.length })}</p>
      <nav aria-label="categories" className="flex gap-2 overflow-x-auto pb-1">
        <Link to={path('cards/')} className={`min-h-touch flex shrink-0 items-center rounded-full px-4 text-lg font-semibold ${all ? 'bg-sun text-white' : 'bg-white'}`}>{t.categories.all}</Link>
        {CATEGORIES.map((c) => (
          <Link key={c.id} to={path(`${c.id}/`)} className={`min-h-touch flex shrink-0 items-center rounded-full px-4 text-lg font-semibold ${cat?.id === c.id ? 'bg-sun text-white' : 'bg-white'}`}>
            {c.icon} {c.name[lang]}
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
