import { useEffect, useMemo, useRef, useState, type ReactNode } from 'react';
import { Link, useParams, useSearchParams } from 'react-router-dom';
import { LOCALES } from '../lib/locales';
import { useI18n } from '../i18n/I18nProvider';
import { CARDS, cardsInCategory, uniqueByImage } from '../data/cards';
import { CATEGORIES, categoryById } from '../data/categories';
import { useHead } from '../lib/head';
import { CardGrid } from '../components/CardThumb';
import { AdSlot } from '../components/AdSlot';
import { Emoji } from '../components/Emoji';
import { ChevronLeft, ChevronRight, LayoutGrid, Search } from 'lucide-react';
import { usePopularCardIds } from '../lib/popular';
import type { GreetingCard } from '../lib/types';
import { NotFoundPage } from './NotFoundPage';

export function CardListPage({ all = false }: { all?: boolean }) {
  const { category = '' } = useParams();
  const { t, lang, path, f } = useI18n();
  const cat = all ? null : categoryById(category);
  const base = cat ? cardsInCategory(cat.id) : CARDS;
  const [params, setParams] = useSearchParams();
  const sort = (['popular', 'new', 'name'] as const).find((v) => v === params.get('sort')) ?? 'default';
  const q = (params.get('q') ?? '').trim();
  const pageParam = Number(params.get('page') ?? '1');
  const popularIds = usePopularCardIds(50);
  const [draft, setDraft] = useState(q);
  useEffect(() => setDraft(q), [q]);
  // Debounced search: the query lives in the URL (?q=) so refresh, back and shared links keep it.
  useEffect(() => {
    if (draft.trim() === q) return;
    const id = setTimeout(() => setParam({ q: draft.trim() || null, page: null }, true), 250);
    return () => clearTimeout(id);
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [draft]);

  function setParam(next: Record<string, string | null>, replace = false) {
    const p = new URLSearchParams(params);
    for (const [k, v] of Object.entries(next)) { if (v === null || v === '') p.delete(k); else p.set(k, v); }
    setParams(p, { replace, preventScrollReset: true });
  }

  const cards = useMemo(() => {
    const needle = q.toLocaleLowerCase();
    let list: GreetingCard[] = needle
      ? base.filter((c) => `${c.text[lang].title} ${c.text[lang].body} ${categoryById(c.category)?.name[lang] ?? ''}`.toLocaleLowerCase().includes(needle))
      : base;
    if (sort === 'new') list = [...list].sort((a, b) => b.createdAt.localeCompare(a.createdAt));
    if (sort === 'name') list = [...list].sort((a, b) => a.text[lang].title.localeCompare(b.text[lang].title, lang));
    if (sort === 'popular') {
      const rank = (c: GreetingCard) => { const i = popularIds.indexOf(c.id); return i >= 0 ? i : c.featured ? 1000 : 2000; };
      list = [...list].sort((a, b) => rank(a) - rank(b));
    }
    // One card per picture: other messages for the same picture are chosen on the card page.
    return uniqueByImage(list);
  }, [base, q, sort, lang, popularIds]);

  // Progressive list: 48 cards first on wider screens, 24 on phones, then 36 more per "Show more" (a real link: ?page=N).
  const first = typeof window !== 'undefined' && window.matchMedia?.('(min-width: 640px)').matches ? 48 : 24;
  const STEP = 36;
  const lastPage = Math.max(1, 1 + Math.ceil(Math.max(0, cards.length - first) / STEP));
  const page = Number.isInteger(pageParam) && pageParam >= 1 ? pageParam : 1;
  const outOfRange = params.has('page') && (page !== pageParam || page > lastPage || pageParam === 1);
  useEffect(() => { if (outOfRange) setParam({ page: null }, true); });
  const shown = Math.min(cards.length, first + (page - 1) * STEP);
  const moreHref = (() => { const p = new URLSearchParams(params); p.set('page', String(page + 1)); return `?${p}`; })();

  const missing = !all && !cat;
  useHead({
    title: missing ? t.notFound.title : cat ? cat.seo[lang].title : LOCALES[lang].cards[0],
    description: missing ? undefined : cat ? cat.seo[lang].description : LOCALES[lang].cards[1],
    lang, path: `/${lang}/${cat ? cat.id : 'cards'}/`, noindex: missing,
  });
  if (missing) return <NotFoundPage />;

  return (
    <div className="space-y-6">
      <header className="flex items-center gap-4 rounded-3xl bg-gradient-to-r from-sun-light/70 to-transparent p-4 sm:p-6">
        <span className="flex h-20 w-20 shrink-0 items-center justify-center rounded-2xl bg-white shadow-sm">
          {cat ? <Emoji name={cat.emoji} size={60} /> : <LayoutGrid size={40} aria-hidden="true" className="text-sun-dark" />}
        </span>
        <div>
          <h1 className="text-[30px] font-extrabold sm:text-[34px]">{cat ? cat.name[lang] : t.nav.all}</h1>
          <p className="text-lg">{t.card.step} · {f(t.categories.count, { n: base.length })}</p>
        </div>
      </header>
      <ChipStrip label={t.categories.title} prev={t.popular.prev} next={t.popular.next} activeKey={cat?.id ?? 'all'}>
        <Link to={path('cards/')} aria-current={all ? 'page' : undefined}
          className={`min-h-touch flex shrink-0 snap-start items-center rounded-full border-2 px-4 text-[18px] font-semibold transition-colors ${all ? 'border-free bg-free text-white' : 'border-sun-light bg-white hover:border-sun'}`}>{t.categories.all}</Link>
        {CATEGORIES.map((c) => (
          <Link key={c.id} to={path(`${c.id}/`)} aria-current={cat?.id === c.id ? 'page' : undefined}
            className={`min-h-touch flex shrink-0 snap-start items-center gap-2 rounded-full border-2 py-1 pl-2 pr-4 text-[18px] font-semibold transition-colors ${cat?.id === c.id ? 'border-free bg-free text-white' : 'border-sun-light bg-white hover:border-sun'}`}>
            <Emoji name={c.emoji} size={30} /> {c.name[lang]}
          </Link>
        ))}
      </ChipStrip>
      <AdSlot slot="category_below" />
      <div className="flex flex-col gap-3 sm:flex-row sm:items-center">
        <label className="relative flex-1">
          <span className="sr-only">{t.list.search}</span>
          <Search size={22} aria-hidden="true" className="pointer-events-none absolute left-4 top-1/2 -translate-y-1/2 text-sun-deep" />
          <input type="search" value={draft} onChange={(e) => setDraft(e.target.value)} placeholder={t.list.search} enterKeyHint="search"
            className="min-h-[56px] w-full rounded-[14px] border-2 border-sun-light bg-white pl-12 pr-4 text-[18px] placeholder:text-[#76664F] focus:border-sun" data-testid="list-search" />
        </label>
        <label className="flex items-center gap-2 text-[18px] font-semibold">
          <span className="shrink-0">{t.list.sort}</span>
          <select value={sort} onChange={(e) => setParam({ sort: e.target.value === 'default' ? null : e.target.value, page: null })}
            className="min-h-[56px] flex-1 rounded-[14px] border-2 border-sun-light bg-white px-3 text-[18px] sm:flex-none" data-testid="list-sort">
            <option value="default">{t.list.sortDefault}</option>
            <option value="popular">{t.list.sortPopular}</option>
            <option value="new">{t.list.sortNew}</option>
            <option value="name">{t.list.sortName}</option>
          </select>
        </label>
      </div>
      {cards.length === 0 ? (
        <div className="space-y-4 rounded-[20px] bg-[#FFF8EC] p-6 text-center" role="status">
          <p className="text-[18px]">{f(t.list.empty, { q })}</p>
          <button type="button" onClick={() => { setDraft(''); setParam({ q: null, page: null }); }} className="min-h-[56px] rounded-[20px] bg-free px-6 text-[20px] font-bold text-white hover:bg-free-dark">{t.list.reset}</button>
        </div>
      ) : (
        <>
          <CardGrid cards={cards.slice(0, Math.min(12, shown))} />
          {shown > 12 && (
            <>
              <AdSlot slot="list_mid" />
              <CardGrid cards={cards.slice(12, shown)} />
            </>
          )}
          <div className="flex flex-col items-center gap-3 pt-2">
            <p className="text-[18px]" aria-live="polite">{f(t.list.shown, { n: shown, total: cards.length })}</p>
            {shown < cards.length && (
              <Link to={moreHref} preventScrollReset onClick={(e) => { e.preventDefault(); setParam({ page: String(page + 1) }); }}
                className="flex min-h-[60px] items-center justify-center rounded-[20px] border-2 border-sun-light bg-white px-8 text-[20px] font-bold hover:border-sun" data-testid="list-more">
                {t.list.more}
              </Link>
            )}
          </div>
        </>
      )}
    </div>
  );
}

/** Horizontal category chips: right/left fade while more chips are hidden, arrows on wide screens, arrow keys when focused. */
function ChipStrip({ label, prev, next, activeKey, children }: { label: string; prev: string; next: string; activeKey: string; children: ReactNode }) {
  const ref = useRef<HTMLDivElement>(null);
  const [edge, setEdge] = useState({ start: true, end: false });
  const update = () => {
    const el = ref.current;
    if (!el) return;
    setEdge({ start: el.scrollLeft <= 4, end: el.scrollLeft + el.clientWidth >= el.scrollWidth - 4 });
  };
  useEffect(() => {
    const el = ref.current;
    el?.querySelector('[aria-current="page"]')?.scrollIntoView({ block: 'nearest', inline: 'center' });
    update();
  }, [activeKey]);
  const by = (dir: 1 | -1) => ref.current?.scrollBy({ left: dir * ref.current.clientWidth * 0.7, behavior: 'smooth' });
  const mask = edge.start && edge.end ? 'none'
    : `linear-gradient(90deg, ${edge.start ? '#000 0' : 'transparent 0, #000 8%'}, ${edge.end ? '#000 100%' : '#000 88%, transparent 100%'})`;
  const arrow = 'hidden h-12 w-12 shrink-0 items-center justify-center rounded-full border-2 border-sun-light bg-white hover:border-sun disabled:opacity-40 md:flex';
  return (
    <nav aria-label={label} className="flex items-center gap-2">
      <button type="button" className={arrow} onClick={() => by(-1)} disabled={edge.start} aria-label={prev}><ChevronLeft size={26} aria-hidden="true" /></button>
      <div ref={ref} onScroll={update} tabIndex={0} aria-label={label} data-testid="chip-strip"
        onKeyDown={(e) => { if (e.key === 'ArrowRight') by(1); if (e.key === 'ArrowLeft') by(-1); }}
        style={{ maskImage: mask, WebkitMaskImage: mask }}
        className="-mx-4 flex min-w-0 flex-1 snap-x snap-proximity gap-2 overflow-x-auto px-4 pb-2 after:block after:w-6 after:shrink-0 after:content-[''] md:mx-0 md:px-1">
        {children}
      </div>
      <button type="button" className={arrow} onClick={() => by(1)} disabled={edge.end} aria-label={next}><ChevronRight size={26} aria-hidden="true" /></button>
    </nav>
  );
}
