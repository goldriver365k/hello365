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
import { Emoji } from '../components/Emoji';
import { HeartIcon } from '../components/Icons';
import { useToast } from '../components/Toast';
import { AdSlot } from '../components/AdSlot';
import type { GreetingCard } from '../lib/types';

export function HomePage() {
  const { t, lang, path } = useI18n();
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
  const rails = [
    { id: 'featured', title: t.popular.featured, emoji: 'sparkles', cards: CARDS.filter((c) => c.featured).slice(0, 12) },
    { id: 'popular', title: t.popular.popular, emoji: 'star', cards: byIds(popularIds) },
    { id: 'newest', title: t.popular.newest, emoji: 'gift', cards: [...CARDS].sort((a, b) => b.createdAt.localeCompare(a.createdAt)).slice(0, 12) },
    { id: 'season', title: t.popular.season, emoji: 'leaf', cards: seasonalCards(CARDS, new Date(), 12) },
    { id: 'weekday', title: t.popular.weekday, emoji: 'calendar', cards: weekdayCards(CARDS) },
    { id: 'favorites', title: t.popular.favorites, emoji: 'heart', cards: byIds(fav.ids), seeAll: path('favorites/') },
  ];

  // Seasonal occasions (e.g. Christmas · New Year in December) right under today's card.
  const occasionRails = featuredOccasions(new Date()).map((id) => CATEGORIES.find((c) => c.id === id)).filter(Boolean).map((c) => ({
    id: `occ-${c!.id}`, title: c!.name[lang], emoji: c!.emoji, cards: CARDS.filter((card) => card.category === c!.id), seeAll: path(`${c!.id}/`),
  }));

  async function onSave() {
    const r = await shareCard('save', today, lang, {}, t.share.message);
    if (r.kind === 'saved') toast(t.share.saved);
  }

  const services = [
    { to: path('cards/'), s: t.services.free, emoji: 'love-letter', bg: 'bg-free hover:bg-free-dark', fg: 'text-free-dark', Icon: Zap },
    { to: path('my/?tab=receive'), s: t.services.receive, emoji: 'sun-face', bg: 'bg-receive hover:bg-receive-dark', fg: 'text-receive-dark', Icon: UserCheck },
    { to: path('my/?tab=send'), s: t.services.send, emoji: 'dove', bg: 'bg-send hover:bg-send-dark', fg: 'text-send-dark', Icon: UserCheck },
  ];

  return (
    <div className="space-y-12">
      {/* Hero: today's card is the subject — a warm morning band, the date, and one clear action */}
      <section aria-labelledby="today-title" className="hero-glow relative -mx-4 overflow-hidden px-4 pb-8 pt-4 sm:mx-0 sm:rounded-[2rem] sm:px-8 sm:pt-8">
        <div className="grid gap-5 md:grid-cols-[1.05fr_1fr] md:grid-rows-[1fr_1fr] md:gap-x-10">
          <div className="space-y-2 md:col-start-1 md:row-start-1 md:self-end">
            <p className="text-[20px] font-bold text-sun-dark sm:text-[22px]">{new Date().toLocaleDateString(lang, { month: 'long', day: 'numeric', weekday: 'long' })}</p>
            <h1 id="today-title" className="font-display text-[34px] font-bold leading-[1.15] sm:text-[44px] lg:text-[50px]">{t.today.title}</h1>
            <p className="hidden max-w-prose text-lg sm:block sm:text-[20px]">{t.today.lead}</p>
          </div>
          <motion.div key={today.id} className="md:col-start-2 md:row-span-2 md:row-start-1 md:self-center" initial={{ opacity: 0, scale: 0.97 }} animate={{ opacity: 1, scale: 1 }} transition={{ duration: 0.35, ease: 'easeOut' }}>
            <Link to={path(`card/${today.id}/`)} className="block rounded-[1.5rem] shadow-[0_18px_40px_rgba(120,80,20,0.22)]" aria-label={t.today.send}>
              <CardCanvas card={today} lang={lang} eager animated size={720} alt={`${text.title} — ${text.body}`} className="rounded-[1.5rem]" />
            </Link>
          </motion.div>
          <div className="grid grid-cols-2 gap-3 md:col-start-1 md:row-start-2 md:self-start">
            <Link to={path(`card/${today.id}/`)} className="col-span-2 flex min-h-[68px] items-center justify-center gap-3 rounded-2xl bg-free text-btn font-bold text-white shadow-card transition-colors hover:bg-free-dark">
              <Send size={26} aria-hidden="true" /> {t.today.send}
            </Link>
            <button type="button" onClick={onSave} className="flex min-h-[60px] items-center justify-center gap-2 rounded-2xl border-2 border-free bg-white text-lg font-bold text-free transition-colors hover:bg-free/5">
              <Download size={22} aria-hidden="true" /> {t.today.save}
            </button>
            <button type="button" onClick={() => setOffset((o) => o + 1)} className="flex min-h-[60px] items-center justify-center gap-2 rounded-2xl border-2 border-sun bg-white text-lg font-bold transition-colors hover:bg-sun-light">
              <RefreshCw size={22} aria-hidden="true" /> {t.today.another}
            </button>
            <button type="button" onClick={() => fav.toggle(today.id)} aria-pressed={fav.has(today.id)}
              className="col-span-2 flex min-h-[60px] items-center justify-center gap-2 rounded-2xl border-2 border-sun-light bg-white text-lg font-bold transition-colors hover:border-sun">
              <HeartIcon filled={fav.has(today.id)} /> {fav.has(today.id) ? t.today.favorited : t.today.favorite}
            </button>
          </div>
        </div>
      </section>

      {occasionRails.map((r) => <CardRail key={r.id} {...r} />)}

      <section aria-labelledby="svc-title">
        <h2 id="svc-title" className="mb-4 text-[28px] font-bold">{t.services.title}</h2>
        <div className="grid gap-4 md:grid-cols-3">
          {services.map(({ to, s, emoji, bg, fg, Icon }) => (
            <Link key={to} to={to} className={`group flex min-w-0 items-start gap-3 rounded-3xl p-5 sm:gap-4 md:flex-col lg:flex-row text-white shadow-card transition-colors ${bg}`}>
              <span className="flex h-[60px] w-[60px] shrink-0 items-center justify-center rounded-2xl bg-white/90 sm:h-[72px] sm:w-[72px]"><Emoji name={emoji} size={48} /></span>
              <span className="min-w-0 flex-1">
                <span className="flex items-start justify-between gap-2 text-btn font-extrabold [overflow-wrap:anywhere]"><span className="min-w-0">{s.title}</span><ChevronRight size={26} aria-hidden="true" className="shrink-0 transition-transform group-hover:translate-x-1" /></span>
                <span className={`mt-2 inline-flex max-w-full items-center gap-1 whitespace-nowrap rounded-full bg-white md:whitespace-normal px-2.5 py-1 text-lg font-extrabold leading-tight shadow-sm ${fg}`} data-testid="svc-tag"><Icon size={18} strokeWidth={2.75} aria-hidden="true" className="shrink-0" />{s.tag}</span>
                <span className="mt-2 block text-lg">{s.desc}</span>
              </span>
            </Link>
          ))}
        </div>
      </section>

      <section aria-labelledby="cat-title">
        <h2 id="cat-title" className="mb-4 text-[28px] font-bold">{t.categories.title}</h2>
        <ul className="grid grid-cols-3 gap-3 sm:grid-cols-4 lg:grid-cols-5" role="list">
          {CATEGORIES.map((c) => (
            <li key={c.id}>
              <Link to={path(`${c.id}/`)} className="group flex min-h-[116px] flex-col items-center justify-center gap-2 rounded-2xl border border-sun-light/70 bg-white p-2 text-center shadow-sm transition-colors hover:border-sun hover:bg-sun-light/40">
                <Emoji name={c.emoji} size={52} className="transition-transform duration-200 group-hover:scale-110" />
                <span className="max-w-full text-[17px] font-bold leading-tight hyphens-auto [overflow-wrap:anywhere]">{c.name[lang]}</span>
              </Link>
            </li>
          ))}
        </ul>
      </section>

      <AdSlot slot="home_mid" />

      {rails.map((r) => <CardRail key={r.id} {...r} />)}
    </div>
  );
}
