import { Link } from 'react-router-dom';
import { useI18n } from '../i18n/I18nProvider';
import { useHead } from '../lib/head';

export function NotFoundPage() {
  const { t, path, lang } = useI18n();
  useHead({ title: '404', lang, noindex: true });
  return (
    <div className="py-16 text-center">
      <p className="text-[64px]" aria-hidden="true">🌤️</p>
      <h1 className="text-[28px] font-bold">{t.card.notFound}</h1>
      <Link to={path()} className="mt-6 inline-flex min-h-touch items-center rounded-xl bg-sun-dark px-6 text-lg font-bold text-white">{t.nav.home}</Link>
    </div>
  );
}
