import { startTransition, useEffect, useMemo, useState } from 'react';
import { LOCALES } from '../lib/locales';
import { Link, useNavigate } from 'react-router-dom';
import { ChevronRight, Pencil, RefreshCw, Search, Send, UserCheck, Zap } from 'lucide-react';
import { useI18n } from '../i18n/I18nProvider';
import { CARDS, PRIMARY_CARDS, cardById } from '../data/cards';
import { CATEGORIES, isListedFor, listedCategories, regionOf } from '../data/categories';
import { featuredOccasions, seasonalCards, todaysCard, weekdayCards } from '../lib/daily';
import { useHead } from '../lib/head';
import { useAuth } from '../lib/auth';
import { useFavorites } from '../lib/favorites';
import { usePopularCardIds } from '../lib/popular';
import { shareCard } from '../lib/share';
import { CardCanvas } from '../components/CardCanvas';
import { CardRail } from '../components/CardRail';
import { CardGrid } from '../components/CardThumb';
import { Emoji } from '../components/Emoji';
import { HeartIcon } from '../components/Icons';
import { useToast } from '../components/Toast';
import { AdSlot } from '../components/AdSlot';
import { ChipStrip } from '../components/ChipStrip';
import { InstallCard } from '../components/InstallCard';
import { HelloLifeJoin } from '../components/HelloLifeJoin';
import type { GreetingCard } from '../lib/types';

export function HomePage() {
  const { t, lang, path } = useI18n();
  const { userId } = useAuth();
  const fav = useFavorites(userId);
  const toast = useToast();
  const popularIds = usePopularCardIds();
  const [offset, setOffset] = useState(0);
  const today = useMemo(() => todaysCard(PRIMARY_CARDS, new Date(), offset, regionOf(lang)), [offset, lang]);
  const text = today.text[lang];

  useHead({
    title: LOCALES[lang].home[0],
    description: LOCALES[lang].home[1],
    lang, path: `/${lang}/`,
  });

  const byIds = (ids: string[]) => ids.map((id) => cardById(id)).filter(Boolean) as GreetingCard[];
  // Each card (and each artwork) appears once on the home page: hero → season → popular.
  const used = new Set<string>([today.id, today.image ?? today.id]);
  const take = (list: GreetingCard[], n: number) => {
    const out: GreetingCard[] = [];
    for (const c of list) {
      const key = c.image ?? c.id;
      if (out.length >= n || used.has(c.id) || used.has(key)) continue;
      used.add(c.id); used.add(key); out.push(c);
    }
    return out;
  };
  // One row per upcoming occasion (e.g. December: a Christmas row, then a separate New Year row).
  const occ = featuredOccasions(new Date(), regionOf(lang)).map((id) => CATEGORIES.find((c) => c.id === id)).filter(Boolean) as typeof CATEGORIES;
  const seasons = occ.length
    ? occ.map((c) => ({ id: `season-${c.id}`, title: c.name[lang], emoji: c.emoji, cards: take(CARDS.filter((card) => card.category === c.id), 12), seeAll: path(`${c.id}/`) }))
    : [{ id: 'season', title: t.popular.season, emoji: 'leaf', cards: take(seasonalCards(CARDS, new Date(), 24), 12) }];
  const isListed = isListedFor(lang);
  const newest = take(CARDS.filter(isListed).sort((a, b) => b.createdAt.localeCompare(a.createdAt)), 12);
  const popular = take([...byIds(popularIds).filter(isListed), ...CARDS.filter((c) => c.featured && isListed(c)), ...weekdayCards(CARDS), ...CARDS.filter(isListed)], 8);

  const navigate = useNavigate();
  const [q, setQ] = useState('');
  async function onSave() {
    const r = await shareCard('save', today, lang, {});
    if (r.kind === 'saved') toast(t.share.saved);
  }

  const services = [
    { to: path('cards/'), s: t.services.free, emoji: 'love-letter', fg: 'text-free-dark', Icon: Zap },
    { to: path('my/?tab=receive'), s: t.services.receive, emoji: 'sun-face', fg: 'text-receive-dark', Icon: UserCheck },
    { to: path('my/?tab=send'), s: t.services.send, emoji: 'dove', fg: 'text-send-dark', Icon: UserCheck },
  ];

  const iconBtn = 'flex min-h-[80px] min-w-0 flex-col items-center justify-center gap-1 rounded-[20px] border border-sun-light bg-white px-1 py-2 text-center text-[18px] font-semibold leading-[1.2] text-ink transition-[transform,border-color] duration-150 [overflow-wrap:anywhere] [word-break:keep-all] hover:border-sun active:scale-[0.97]';
  const panel = 'paper -mx-4 px-4 py-10 sm:mx-0 sm:rounded-[28px] sm:px-8';
  const h2 = 'text-[26px] font-bold leading-[1.28] tracking-[-0.02em] sm:text-[30px]';
  const [rest, setRest] = useState(false);
  useEffect(() => { startTransition(() => setRest(true)); }, []);
  const dateLabel = new Date().toLocaleDateString(lang, { month: 'long', day: 'numeric', weekday: 'short' });

  return (
    <div className="space-y-10 sm:space-y-[72px]">
      {/* Hero (warm, quiet, card-first): title + search + category chips on the left, today's card on the right.
          On phones the search, the chips and today's card are all visible without scrolling. */}
      <section aria-labelledby="hero-title" className="relative grid gap-4 pt-1 md:grid-cols-[1fr_minmax(0,1.02fr)] md:items-center md:gap-12 md:pt-6">
        <div className="min-w-0 space-y-3 md:space-y-6">
          <div className="space-y-1">
            <p className="text-[15px] font-semibold tracking-[0.02em] text-sun-dark">{dateLabel} · {t.slogan}</p>
            <h1 id="hero-title" className="text-[26px] font-bold leading-[1.15] tracking-[-0.03em] sm:text-[40px] lg:text-[50px]">{t.home.heroTitle}</h1>
            <p className="hidden max-w-[34rem] text-[18px] leading-[1.6] text-[#5A4A33] md:block">{t.today.lead}</p>
          </div>
          <form role="search" onSubmit={(e) => { e.preventDefault(); navigate(path(`cards/${q.trim() ? `?q=${encodeURIComponent(q.trim())}` : ''}`)); }}
            className="flex min-h-[60px] items-center gap-2 rounded-full border border-sun-light bg-white p-1.5 pl-5 shadow-[0_4px_14px_rgba(120,80,20,0.08)] focus-within:border-sun">
            <Search size={22} aria-hidden="true" className="shrink-0 text-sun-deep" />
            <label htmlFor="home-search" className="sr-only">{t.list.search}</label>
            <input id="home-search" type="search" value={q} onChange={(e) => setQ(e.target.value)} placeholder={t.list.search} enterKeyHint="search"
              className="min-w-0 flex-1 bg-transparent text-[18px] placeholder:text-[#76664F] focus:outline-none" data-testid="home-search" />
            <button type="submit" className="flex min-h-[48px] shrink-0 items-center rounded-full bg-free px-5 text-[18px] font-bold text-white transition-transform duration-150 hover:bg-free-dark active:scale-[0.97]">{t.home.searchGo}</button>
          </form>
          <ChipStrip label={t.categories.title} prev={t.popular.prev} next={t.popular.next} activeKey="none">
            {listedCategories(lang).map((c) => (
              <Link key={c.id} to={path(`${c.id}/`)} className="flex min-h-touch shrink-0 snap-start items-center gap-2 rounded-full border border-sun-light bg-white py-1 pl-2 pr-4 text-[18px] font-semibold transition-colors hover:border-sun">
                <Emoji name={c.emoji} size={30} /> {c.name[lang]}
              </Link>
            ))}
          </ChipStrip>
        </div>
        <div key={today.id} className={`mx-auto w-full min-w-0 max-w-[min(100%,40vh)] md:max-w-[560px] md:justify-self-end ${offset > 0 ? 'motion-safe:animate-rise' : ''}`}>
          <h2 id="today-title" className="sr-only md:not-sr-only md:mb-2 md:block md:text-[22px] md:font-bold md:text-sun-deep">{t.today.title}</h2>
          <div className="print-stack">
          <Link to={path(`card/${today.id}/`)} className="print" aria-label={`${t.today.send}: ${text.title}`}>
            <CardCanvas card={today} lang={lang} eager animated size={720} alt={`${text.title} — ${text.body}`} />
          </Link>
          </div>
          {/* Send gets its own full-width row (it never wraps); save / another / favourite are labelled, not icon-only. */}
          <Link to={path(`card/${today.id}/`)} className="mt-3 flex min-h-[60px] sm:min-h-[64px] w-full items-center justify-center gap-2 rounded-[20px] bg-free px-4 text-[22px] font-bold text-white transition-[transform,background-color] duration-150 hover:bg-free-dark active:scale-[0.98]">
            <Send size={24} aria-hidden="true" className="shrink-0" /> <span className="min-w-0 text-center leading-[1.2] [word-break:keep-all]">{t.today.send}</span>
          </Link>
          <div className="mt-2 grid grid-cols-3 gap-2 sm:gap-3">
            <button type="button" onClick={onSave} className={iconBtn}><span aria-hidden="true" className="text-[26px] leading-none">📥</span><span>{t.today.save}</span></button>
            <button type="button" onClick={() => setOffset((o) => o + 1)} className={iconBtn}><RefreshCw size={26} aria-hidden="true" /><span>{t.today.another}</span></button>
            <button type="button" onClick={() => fav.toggle(today.id)} aria-pressed={fav.has(today.id)} className={iconBtn}><HeartIcon filled={fav.has(today.id)} /><span>{t.today.favorite}</span></button>
          </div>
          <p className="mt-2 text-[15px] text-[#5A4A33]">{t.auth.noPayment}</p>
        </div>
      </section>

      {/* Everything below the hero renders right after it, in small interruptible slices (startTransition), so the
          first screen is never held up by one long task. The placeholder keeps the footer below the fold meanwhile. */}
      {rest ? (<>
      <HelloLifeJoin />
      <InstallCard />

      <section aria-labelledby="cat-title" className={panel}>
        <h2 id="cat-title" className={`mb-5 ${h2}`}>{t.categories.title}</h2>
        <ul className="grid grid-cols-3 gap-2 min-[400px]:grid-cols-4 sm:gap-3 md:grid-cols-6 lg:grid-cols-9" role="list" id="home-cats">
          {listedCategories(lang).map((c) => (
            <li key={c.id}>
              <Link to={path(`${c.id}/`)} className="group flex min-h-[104px] flex-col items-center justify-center gap-1.5 rounded-[20px] border border-sun-light/70 bg-white p-1.5 text-center transition-colors duration-200 hover:border-sun">
                <Emoji name={c.emoji} size={44} />
                <span className="max-w-full text-[15px] font-bold leading-tight hyphens-auto [overflow-wrap:anywhere] sm:text-[17px]">{c.name[lang]}</span>
              </Link>
            </li>
          ))}
        </ul>
      </section>

      <section aria-labelledby="svc-title">
        <h2 id="svc-title" className={`mb-5 ${h2}`}>{t.services.title}</h2>
        <div className="grid gap-4 md:grid-cols-3">
          {services.map(({ to, s, emoji, fg, Icon }) => (
            <Link key={to} to={to} className="group flex min-w-0 items-start gap-3 rounded-[20px] border border-sun-light bg-white p-5 transition-colors duration-200 hover:border-sun sm:gap-4 md:flex-col lg:flex-row">
              <span className="flex h-[60px] w-[60px] shrink-0 items-center justify-center rounded-[14px] bg-[#FFF8EC] sm:h-[72px] sm:w-[72px]"><Emoji name={emoji} size={48} /></span>
              <span className="min-w-0 flex-1">
                <span className="flex items-start justify-between gap-2 text-[22px] font-extrabold leading-[1.35] text-ink [overflow-wrap:anywhere]"><span className="min-w-0">{s.title}</span><ChevronRight size={26} aria-hidden="true" className="shrink-0 text-sun-dark" /></span>
                <span className={`mt-2 inline-flex max-w-full items-center gap-1 rounded-full border border-current bg-white px-2.5 py-0.5 text-[15px] font-extrabold leading-tight ${fg}`} data-testid="svc-tag"><Icon size={16} strokeWidth={2.75} aria-hidden="true" className="shrink-0" />{s.tag}</span>
                <span className="mt-2 block text-[18px] text-[#5A4A33]">{s.desc}</span>
              </span>
            </Link>
          ))}
          <Link to={path(`card/${today.id}/?edit=1`)} className="group flex min-w-0 items-center gap-3 rounded-[20px] border border-dashed border-sun bg-[#FFF8EC] p-5 transition-colors hover:bg-sun-light/50 md:col-span-3">
            <span className="flex h-[60px] w-[60px] shrink-0 items-center justify-center rounded-[14px] bg-white"><Pencil size={28} aria-hidden="true" className="text-sun-deep" /></span>
            <span className="min-w-0 flex-1">
              <span className="block text-[22px] font-extrabold leading-[1.35]">{t.home.makeOwn}</span>
              <span className="block text-[18px] text-[#5A4A33]">{t.home.makeOwnDesc}</span>
            </span>
            <ChevronRight size={26} aria-hidden="true" className="shrink-0 text-sun-dark" />
          </Link>
        </div>
      </section>

      <CardRail id="newest" title={t.popular.newest} emoji="gift" cards={newest} seeAll={path('cards/?sort=new')} />

      {seasons.map((r) => r.cards.length > 0 && <CardRail key={r.id} {...r} />)}

      <section aria-labelledby="popular-title">
        <div className="mb-5 flex flex-wrap items-center justify-between gap-x-2 gap-y-1">
          <h2 id="popular-title" className={`flex min-w-0 items-center gap-2 ${h2}`}><Emoji name="star" size={36} />{t.popular.popular}</h2>
          <Link to={path('cards/?sort=popular')} className="flex min-h-touch shrink-0 items-center rounded-full px-3 text-[18px] font-semibold text-sun-deep hover:bg-sun-light">{t.popular.seeAll}<span className="sr-only">: {t.popular.popular}</span></Link>
        </div>
        <CardGrid cards={popular} />
      </section>

      <AdSlot slot="home_mid" />
      </>) : <div aria-hidden="true" className="min-h-[150vh]" />}
    </div>
  );
}
