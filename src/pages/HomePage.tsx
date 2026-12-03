import { useMemo, useState } from 'react';
import { LOCALES } from '../lib/locales';
import { Link } from 'react-router-dom';
import { motion } from 'motion/react';
import { ChevronRight, Download, RefreshCw, Send, UserCheck, Zap } from 'lucide-react';
import { useI18n } from '../i18n/I18nProvider';
import { CARDS, cardById } from '../data/cards';
import { CATEGORIES } from '../data/categories';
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
import type { GreetingCard } from '../lib/types';

export function HomePage() {
  const { t, lang, path, f } = useI18n();
  const { userId } = useAuth();
  const fav = useFavorites(userId);
  const toast = useToast();
  const popularIds = usePopularCardIds();
  const [offset, setOffset] = useState(0);
  const today = useMemo(() => todaysCard(CARDS, new Date(), offset), [offset]);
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
  // One seasonal row (e.g. Christmas · New Year in December) right under today's card.
  const occ = featuredOccasions(new Date()).map((id) => CATEGORIES.find((c) => c.id === id)).filter(Boolean) as typeof CATEGORIES;
  const season = occ.length ? {
    id: 'season', title: occ.map((c) => c.name[lang]).join(' · '), emoji: occ[0].emoji,
    cards: take(occ.flatMap((c) => CARDS.filter((card) => card.category === c.id)), 16), seeAll: path(`${occ[0].id}/`),
  } : { id: 'season', title: t.popular.season, emoji: 'leaf', cards: take(seasonalCards(CARDS, new Date(), 24), 12) };
  const popular = take([...byIds(popularIds), ...CARDS.filter((c) => c.featured), ...weekdayCards(CARDS), ...CARDS], 8);
  const [allCats, setAllCats] = useState(false);
  const cats = allCats ? CATEGORIES : CATEGORIES.slice(0, 8);

  async function onSave() {
    const r = await shareCard('save', today, lang, {}, t.share.message);
    if (r.kind === 'saved') toast(t.share.saved);
  }

  const services = [
    { to: path('cards/'), s: t.services.free, emoji: 'love-letter', fg: 'text-free-dark', Icon: Zap },
    { to: path('my/?tab=receive'), s: t.services.receive, emoji: 'sun-face', fg: 'text-receive-dark', Icon: UserCheck },
    { to: path('my/?tab=send'), s: t.services.send, emoji: 'dove', fg: 'text-send-dark', Icon: UserCheck },
  ];

  const iconBtn = 'flex min-h-[68px] w-[48px] shrink-0 items-center justify-center rounded-[20px] border-2 border-sun-light bg-white transition-colors hover:border-sun sm:w-[56px]';
  const panel = '-mx-4 bg-[#FFF8EC] px-4 py-10 sm:mx-0 sm:rounded-[32px] sm:px-8';
  const h2 = 'text-[26px] font-bold leading-[1.28] tracking-[-0.02em] sm:text-[30px]';

  return (
    <div className="space-y-14 sm:space-y-[72px]">
      {/* Hero: what the service is (H1) + today's card + one primary action and three icon actions */}
      <section aria-labelledby="hero-title" className="hero-glow relative -mx-4 overflow-hidden px-4 pb-6 pt-3 sm:mx-0 sm:rounded-[32px] sm:px-8 sm:pb-8 sm:pt-8">
        <div className="grid gap-3 sm:gap-5 md:grid-cols-[1.05fr_1fr] md:grid-rows-[1fr_auto_1fr] md:gap-x-10">
          <div className="space-y-1 sm:space-y-2 md:col-start-1 md:row-start-1 md:self-end">
            <p className="text-[15px] font-semibold tracking-[0.02em] text-sun-dark">{t.slogan}</p>
            <h1 id="hero-title" className="font-display text-[34px] font-bold leading-[1.12] tracking-[-0.02em] lg:text-[50px]">{t.home.heroTitle}</h1>
            <p className="max-w-prose text-[18px] leading-[1.5] sm:text-[20px]">{t.today.lead}</p>
          </div>
          <motion.div key={today.id} className="mx-auto w-full max-w-[min(100%,58vh)] md:col-start-2 md:row-span-3 md:row-start-1 md:max-w-none md:self-center" initial={{ opacity: 0, scale: 0.97 }} animate={{ opacity: 1, scale: 1 }} transition={{ duration: 0.35, ease: 'easeOut' }}>
            <h2 id="today-title" className="mb-2 flex items-baseline justify-between gap-2 text-[18px] font-bold text-sun-deep sm:text-[22px]">
              <span>{t.today.title}</span>
              <span className="shrink-0 text-[15px] font-semibold">{new Date().toLocaleDateString(lang, { month: 'long', day: 'numeric', weekday: 'short' })}</span>
            </h2>
            <Link to={path(`card/${today.id}/`)} className="block rounded-[20px] shadow-[0_18px_40px_rgba(120,80,20,0.22)]" aria-label={`${t.today.send}: ${text.title}`}>
              <CardCanvas card={today} lang={lang} eager animated size={720} alt={`${text.title} — ${text.body}`} className="!rounded-[20px]" />
            </Link>
          </motion.div>
          <div className="flex min-w-0 gap-2 sm:gap-3 md:col-start-1 md:row-start-2 md:self-start">
            <Link to={path(`card/${today.id}/`)} className="flex min-h-[68px] min-w-0 flex-1 items-center justify-center gap-2 rounded-[20px] bg-free px-3 text-[22px] font-bold text-white shadow-card transition-colors hover:bg-free-dark">
              <Send size={26} aria-hidden="true" className="hidden shrink-0 min-[420px]:block" /> <span className="min-w-0 text-center leading-[1.15] [overflow-wrap:anywhere] [word-break:keep-all]">{t.today.send}</span>
            </Link>
            <button type="button" onClick={onSave} aria-label={t.today.save} className={iconBtn}><Download size={26} aria-hidden="true" /></button>
            <button type="button" onClick={() => setOffset((o) => o + 1)} aria-label={t.today.another} className={iconBtn}><RefreshCw size={26} aria-hidden="true" /></button>
            <button type="button" onClick={() => fav.toggle(today.id)} aria-pressed={fav.has(today.id)} aria-label={t.today.favorite} className={iconBtn}><HeartIcon filled={fav.has(today.id)} /></button>
          </div>
          <p className="text-[15px] text-[#5A4A33] md:col-start-1 md:row-start-3 md:self-start">{t.auth.noPayment}</p>
        </div>
      </section>

      {season.cards.length > 0 && <CardRail {...season} />}

      <section aria-labelledby="cat-title" className={panel}>
        <h2 id="cat-title" className={`mb-5 ${h2}`}>{t.categories.title}</h2>
        <ul className="grid grid-cols-4 gap-2 sm:gap-3 lg:grid-cols-8" role="list" id="home-cats">
          {cats.map((c) => (
            <li key={c.id}>
              <Link to={path(`${c.id}/`)} className="group flex min-h-[104px] flex-col items-center justify-center gap-1.5 rounded-[20px] border border-sun-light/70 bg-white p-1.5 text-center shadow-sm transition-colors hover:border-sun hover:bg-sun-light/40">
                <Emoji name={c.emoji} size={44} className="transition-transform duration-200 motion-safe:group-hover:scale-110" />
                <span className="max-w-full text-[15px] font-bold leading-tight hyphens-auto [overflow-wrap:anywhere] sm:text-[18px]">{c.name[lang]}</span>
              </Link>
            </li>
          ))}
        </ul>
        <button type="button" onClick={() => setAllCats((v) => !v)} aria-expanded={allCats} aria-controls="home-cats"
          className="mx-auto mt-5 flex min-h-[56px] items-center gap-2 rounded-full border-2 border-sun-light bg-white px-6 text-[18px] font-bold hover:border-sun">
          {allCats ? t.home.lessCats : f(t.home.allCats, { n: CATEGORIES.length })}
          <ChevronRight size={22} aria-hidden="true" className={`transition-transform ${allCats ? '-rotate-90' : 'rotate-90'}`} />
        </button>
      </section>

      <section aria-labelledby="popular-title">
        <div className="mb-5 flex items-center justify-between gap-2">
          <h2 id="popular-title" className={`flex items-center gap-2 ${h2}`}><Emoji name="star" size={36} />{t.popular.popular}</h2>
          <Link to={path('cards/?sort=popular')} className="flex min-h-touch shrink-0 items-center rounded-full px-3 text-[18px] font-semibold text-sun-deep hover:bg-sun-light">{t.popular.seeAll}</Link>
        </div>
        <CardGrid cards={popular} />
      </section>

      <AdSlot slot="home_mid" />

      <section aria-labelledby="svc-title" className={panel}>
        <h2 id="svc-title" className={`mb-5 ${h2}`}>{t.services.title}</h2>
        <div className="grid gap-4 md:grid-cols-3">
          {services.map(({ to, s, emoji, fg, Icon }) => (
            <Link key={to} to={to} className="group flex min-w-0 items-start gap-3 rounded-[20px] border border-sun-light bg-white p-5 shadow-sm transition-colors hover:border-sun sm:gap-4 md:flex-col lg:flex-row">
              <span className="flex h-[60px] w-[60px] shrink-0 items-center justify-center rounded-[14px] bg-[#FFF8EC] sm:h-[72px] sm:w-[72px]"><Emoji name={emoji} size={48} /></span>
              <span className="min-w-0 flex-1">
                <span className="flex items-start justify-between gap-2 text-[22px] font-extrabold leading-[1.35] text-ink [overflow-wrap:anywhere]"><span className="min-w-0">{s.title}</span><ChevronRight size={26} aria-hidden="true" className="shrink-0 text-sun-dark transition-transform motion-safe:group-hover:translate-x-1" /></span>
                <span className={`mt-2 inline-flex max-w-full items-center gap-1 whitespace-nowrap rounded-full border border-current bg-white px-2.5 py-0.5 text-[15px] font-extrabold leading-tight md:whitespace-normal ${fg}`} data-testid="svc-tag"><Icon size={16} strokeWidth={2.75} aria-hidden="true" className="shrink-0" />{s.tag}</span>
                <span className="mt-2 block text-[18px] text-[#5A4A33]">{s.desc}</span>
              </span>
            </Link>
          ))}
        </div>
      </section>
    </div>
  );
}
