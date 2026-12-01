import { useMemo, useState } from 'react';
import { Link } from 'react-router-dom';
import { useI18n } from '../i18n/I18nProvider';
import { CARDS } from '../data/cards';
import { CATEGORIES } from '../data/categories';
import { seasonalCards, todaysCard, weekdayCards } from '../lib/daily';
import { useHead } from '../lib/head';
import { useAuth } from '../lib/auth';
import { useFavorites } from '../lib/favorites';
import { shareCard } from '../lib/share';
import { CardCanvas } from '../components/CardCanvas';
import { CardGrid } from '../components/CardThumb';
import { HeartIcon } from '../components/Icons';
import { useToast } from '../components/Toast';
import { AdSlot } from '../components/AdSlot';

type Tab = 'featured' | 'newest' | 'season' | 'weekday';

export function HomePage() {
  const { t, lang, path } = useI18n();
  const { userId } = useAuth();
  const fav = useFavorites(userId);
  const toast = useToast();
  const [offset, setOffset] = useState(0);
  const [tab, setTab] = useState<Tab>('featured');
  const today = useMemo(() => todaysCard(CARDS, new Date(), offset), [offset]);
  const text = today.text[lang];

  useHead({
    title: lang === 'ko' ? 'HelloCard365 매일인사365 · 무료 인사카드와 아침 인사 이미지' : 'HelloCard365 — Free Greeting Cards & Good Morning Images',
    description: lang === 'ko'
      ? '무료 인사카드와 좋은 아침 인사 이미지를 회원가입 없이 카카오톡으로 보내세요. 무료 회원가입 후 매일 아침 인사카드를 자동으로 받고 보낼 수 있어요.'
      : 'Free greeting cards and good morning images — no sign-up needed. Share on WhatsApp, Facebook and more, or get free automatic daily greetings.',
    lang, path: `/${lang}/`,
  });

  const lists: Record<Tab, typeof CARDS> = {
    featured: CARDS.filter((c) => c.featured).slice(0, 8),
    newest: [...CARDS].sort((a, b) => b.createdAt.localeCompare(a.createdAt)).slice(0, 8),
    season: seasonalCards(CARDS, new Date(), 8),
    weekday: weekdayCards(CARDS),
  };

  async function onSave() {
    const r = await shareCard('save', today, lang, {}, t.share.message);
    if (r.kind === 'saved') toast(t.share.saved);
  }

  return (
    <div className="space-y-10">
      <section aria-labelledby="today-title">
        <p className="mb-1 text-lg text-sun-dark font-semibold">{t.slogan}</p>
        <h1 id="today-title" className="mb-4 text-[30px] font-extrabold">{t.today.title}</h1>
        <div className="grid gap-5 md:grid-cols-2 md:items-center">
          <Link to={path(`card/${today.id}/`)} className="block shadow-card rounded-2xl" aria-label={t.today.send}>
            <CardCanvas card={today} lang={lang} eager size={720} alt={`${text.title} — ${text.body}`} />
          </Link>
          <div className="grid grid-cols-2 gap-3">
            <div className="col-span-2 space-y-1">
              <p className="text-[22px] font-bold text-sun-dark">{new Date().toLocaleDateString(lang, { month: 'long', day: 'numeric', weekday: 'long' })}</p>
              <p className="text-lg">{t.today.lead}</p>
            </div>
            <Link to={path(`card/${today.id}/`)} className="col-span-2 flex min-h-[68px] items-center justify-center rounded-2xl bg-free text-btn font-bold text-white hover:bg-free-dark">
              📤 {t.today.send}
            </Link>
            <button type="button" onClick={onSave} className="min-h-[60px] rounded-2xl border-2 border-free bg-white text-lg font-bold text-free">⬇ {t.today.save}</button>
            <button type="button" onClick={() => setOffset((o) => o + 1)} className="min-h-[60px] rounded-2xl border-2 border-sun bg-white text-lg font-bold">🔄 {t.today.another}</button>
            <button type="button" onClick={() => fav.toggle(today.id)} aria-pressed={fav.has(today.id)}
              className="col-span-2 flex min-h-[60px] items-center justify-center gap-2 rounded-2xl border-2 border-sun-light bg-white text-lg font-bold">
              <HeartIcon filled={fav.has(today.id)} /> {fav.has(today.id) ? t.today.favorited : t.today.favorite}
            </button>
          </div>
        </div>
      </section>

      <section aria-labelledby="svc-title">
        <h2 id="svc-title" className="mb-4 text-[28px] font-bold">{t.services.title}</h2>
        <div className="grid gap-4 md:grid-cols-3">
          <Link to={path('cards/')} className="block rounded-3xl bg-free p-5 text-white shadow-card hover:bg-free-dark">
            <span className="block text-btn font-extrabold">💌 {t.services.free.title}</span>
            <span className="mt-1 block w-fit rounded-lg bg-white/25 px-2 py-0.5 text-lg font-bold">{t.services.free.tag}</span>
            <p className="mt-2 text-lg">{t.services.free.desc}</p>
          </Link>
          <Link to={path('my/?tab=receive')} className="block rounded-3xl bg-receive p-5 text-white shadow-card hover:bg-receive-dark">
            <span className="block text-btn font-extrabold">☀️ {t.services.receive.title}</span>
            <span className="mt-1 block w-fit rounded-lg bg-white/25 px-2 py-0.5 text-lg font-bold">{t.services.receive.tag}</span>
            <p className="mt-2 text-lg">{t.services.receive.desc}</p>
          </Link>
          <Link to={path('my/?tab=send')} className="block rounded-3xl bg-send p-5 text-white shadow-card hover:bg-send-dark">
            <span className="block text-btn font-extrabold">🕊️ {t.services.send.title}</span>
            <span className="mt-1 block w-fit rounded-lg bg-white/25 px-2 py-0.5 text-lg font-bold">{t.services.send.tag}</span>
            <p className="mt-2 text-lg">{t.services.send.desc}</p>
          </Link>
        </div>
      </section>

      <section aria-labelledby="cat-title">
        <h2 id="cat-title" className="mb-4 text-[28px] font-bold">{t.categories.title}</h2>
        <ul className="grid grid-cols-3 gap-3 sm:grid-cols-4 lg:grid-cols-6" role="list">
          {CATEGORIES.map((c) => (
            <li key={c.id}>
              <Link to={path(`${c.id}/`)} className="flex min-h-[104px] flex-col items-center justify-center gap-1 rounded-2xl bg-white p-2 text-center shadow-card hover:bg-sun-light">
                <span aria-hidden="true" className="text-[36px] leading-none">{c.icon}</span>
                <span className="text-[17px] font-bold leading-tight">{c.name[lang]}</span>
              </Link>
            </li>
          ))}
        </ul>
      </section>

      <AdSlot slot="home_mid" />

      <section aria-labelledby="pop-title">
        <h2 id="pop-title" className="mb-3 text-[28px] font-bold">{t.popular.title}</h2>
        <div role="tablist" className="mb-4 flex gap-2 overflow-x-auto pb-1">
          {(['featured', 'newest', 'season', 'weekday'] as Tab[]).map((k) => (
            <button key={k} role="tab" aria-selected={tab === k} onClick={() => setTab(k)}
              className={`min-h-touch shrink-0 rounded-full px-4 text-lg font-semibold ${tab === k ? 'bg-sun text-white' : 'bg-white'}`}>
              {t.popular[k]}
            </button>
          ))}
        </div>
        <CardGrid cards={lists[tab]} />
      </section>
    </div>
  );
}
