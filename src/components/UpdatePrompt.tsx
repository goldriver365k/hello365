import { useEffect, useState } from 'react';
import { useI18n } from '../i18n/I18nProvider';

/** Registers the service worker (production only) and offers a reload when a new version is ready. */
export function UpdatePrompt() {
  const { t } = useI18n();
  const [update, setUpdate] = useState<null | ((reload?: boolean) => Promise<void>)>(null);
  const [need, setNeed] = useState(false);

  useEffect(() => {
    if (!import.meta.env.PROD || !('serviceWorker' in navigator)) return;
    import('virtual:pwa-register').then(({ registerSW }) => {
      const fn = registerSW({ onNeedRefresh: () => setNeed(true) });
      setUpdate(() => fn);
    }).catch(() => {});
  }, []);

  if (!need || !update) return null;
  return (
    <div className="fixed inset-x-0 top-20 z-50 flex justify-center px-3">
      <div className="flex items-center gap-3 rounded-2xl bg-ink px-4 py-3 text-lg text-white shadow-card">
        {t.update.available}
        <button className="min-h-touch rounded-xl bg-sun px-4 font-bold" onClick={() => update(true)}>{t.update.reload}</button>
      </div>
    </div>
  );
}
