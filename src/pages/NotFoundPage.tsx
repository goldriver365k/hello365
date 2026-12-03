import { Link } from 'react-router-dom';
import { useI18n } from '../i18n/I18nProvider';
import { useHead } from '../lib/head';
import { Emoji } from '../components/Emoji';

/** Shown for unknown paths. Netlify serves it with HTTP 404 (dist/404.html), so crawlers see a real 404. */
export function NotFoundPage() {
  const { t, path, lang } = useI18n();
  useHead({ title: t.notFound.title, lang, noindex: true });
  return (
    <div className="mx-auto max-w-xl py-12 text-center">
      <Emoji name="sun-face" size={96} />
      <h1 className="mt-4 text-[30px] font-bold leading-[1.28]">{t.notFound.title}</h1>
      <p className="mt-3 text-[18px]">{t.notFound.desc}</p>
      <div className="mt-8 flex flex-col gap-3 sm:flex-row sm:justify-center">
        <Link to={path('cards/')} className="flex min-h-[60px] items-center justify-center rounded-[20px] bg-free px-8 text-[22px] font-bold text-white hover:bg-free-dark">{t.notFound.all}</Link>
        <Link to={path()} className="flex min-h-[60px] items-center justify-center rounded-[20px] border-2 border-sun-light bg-white px-8 text-[22px] font-bold hover:border-sun">{t.nav.home}</Link>
      </div>
    </div>
  );
}
