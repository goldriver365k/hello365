import { Link } from 'react-router-dom';
import { useI18n } from '../i18n/I18nProvider';
import { PLANS, PLAN_NAME } from '../data/plans';
import { useAuth } from '../lib/auth';
import { useHead } from '../lib/head';

export function PricingPage() {
  const { t, lang, path } = useI18n();
  const { membership } = useAuth();
  const current = membership?.plan_id ?? 'free';
  useHead({
    title: lang === 'ko' ? '구독 요금 안내 · 자동 인사카드' : 'Pricing — Scheduled Greeting Cards',
    description: lang === 'ko' ? '무료 인사카드는 언제나 무료. 매일 자동으로 받고 보내는 인사카드 구독 요금 안내.' : 'Free cards are always free. See plans for daily and scheduled greeting cards.',
    lang, path: `/${lang}/pricing/`,
  });
  const price = (p: (typeof PLANS)[number]) =>
    lang === 'ko' ? `${p.priceKrw.toLocaleString('ko-KR')}원` : `$${p.priceUsd.toFixed(2)}`;

  return (
    <div className="space-y-6">
      <h1 className="text-[30px] font-extrabold">{t.pricing.title}</h1>
      <p className="rounded-2xl border-2 border-sun bg-white p-4 text-lg font-semibold" role="note">⚠️ {t.pricing.note}</p>
      <ul className="grid gap-4 md:grid-cols-2 lg:grid-cols-4" role="list">
        {PLANS.map((p) => (
          <li key={p.id} className={`flex flex-col rounded-3xl bg-white p-5 shadow-card ${p.id === 'family' ? 'ring-4 ring-sun' : ''}`}>
            <h2 className="text-[24px] font-bold">{PLAN_NAME[lang][p.id]}</h2>
            <p className="my-2 text-[30px] font-extrabold text-sun-dark">{price(p)}<span className="text-lg font-semibold text-ink">{t.pricing.month}</span></p>
            <ul className="mb-4 flex-1 space-y-1 text-lg">{p.features[lang].map((x) => <li key={x}>✓ {x}</li>)}</ul>
            {p.id === 'free' ? (
              <Link to={path('cards/')} className="flex min-h-touch items-center justify-center rounded-xl bg-free text-lg font-bold text-white">{t.pricing.freeCta}</Link>
            ) : current === p.id ? (
              <span className="flex min-h-touch items-center justify-center rounded-xl bg-sun-light text-lg font-bold">{t.pricing.current}</span>
            ) : (
              <button type="button" disabled className="min-h-touch rounded-xl bg-ink/20 text-lg font-bold" title={t.pricing.note}>{t.pricing.choose}</button>
            )}
          </li>
        ))}
      </ul>
      <p className="text-lg">{t.pricing.autoRenew}</p>
    </div>
  );
}
