import { useEffect, useState } from 'react';
import { Smartphone, X } from 'lucide-react';
import { useI18n } from '../i18n/I18nProvider';
import { safeStorage } from '../lib/storage';
import { track } from '../lib/analytics';

const DISMISS_KEY = 'hc365.install-dismissed';
interface InstallPromptEvent extends Event { prompt: () => Promise<void>; userChoice: Promise<{ outcome: string }> }

const isStandalone = () =>
  window.matchMedia?.('(display-mode: standalone)').matches || (navigator as Navigator & { standalone?: boolean }).standalone === true;
const isIOS = () => /iPhone|iPad|iPod/.test(navigator.userAgent) || (navigator.userAgent.includes('Mac') && navigator.maxTouchPoints > 1);
const isMobile = () => /Android|iPhone|iPad|iPod|Mobile/i.test(navigator.userAgent) || navigator.maxTouchPoints > 1;

/**
 * "Add HelloCard365 to your home screen" — one quiet card on the home page (no popup), so visitors come back
 * every morning with one tap. Hidden once installed or closed.
 */
export function InstallCard() {
  const { t } = useI18n();
  const [prompt, setPrompt] = useState<InstallPromptEvent | null>(null);
  const [show, setShow] = useState(false);

  useEffect(() => {
    if (isStandalone() || safeStorage.get(DISMISS_KEY)) return;
    setShow(isMobile());
    const onPrompt = (e: Event) => { e.preventDefault(); setPrompt(e as InstallPromptEvent); setShow(true); };
    const onInstalled = () => { setShow(false); track('app_installed'); };
    window.addEventListener('beforeinstallprompt', onPrompt);
    window.addEventListener('appinstalled', onInstalled);
    return () => { window.removeEventListener('beforeinstallprompt', onPrompt); window.removeEventListener('appinstalled', onInstalled); };
  }, []);

  if (!show) return null;
  const close = () => { safeStorage.set(DISMISS_KEY, '1'); setShow(false); };
  const install = async () => {
    if (!prompt) return;
    await prompt.prompt();
    const { outcome } = await prompt.userChoice;
    track('install_prompt', { result: outcome });
    setPrompt(null);
    if (outcome === 'accepted') setShow(false);
  };

  return (
    <section aria-labelledby="install-title" data-testid="install-card"
      className="relative flex items-start gap-3 rounded-[24px] border border-sun-light bg-white p-4 pr-14 sm:p-5 sm:pr-16">
      <span aria-hidden="true" className="flex h-12 w-12 shrink-0 items-center justify-center rounded-2xl bg-[#EEF7F1] text-free">
        <Smartphone size={28} />
      </span>
      <div className="min-w-0 flex-1">
        <h2 id="install-title" className="text-[22px] font-bold leading-[1.3]">{t.install.title}</h2>
        <p className="mt-1 text-[18px] leading-[1.5] text-[#5A4A33] [overflow-wrap:anywhere]">
          {prompt ? t.install.optional : isIOS() ? t.install.ios : t.install.android}
        </p>
        {prompt && (
          <button type="button" onClick={install} data-testid="install-button"
            className="mt-3 min-h-touch rounded-xl bg-free px-5 text-[22px] font-bold text-white">
            {t.install.button}
          </button>
        )}
      </div>
      <button type="button" onClick={close} aria-label={t.nav.close} data-testid="install-close"
        className="absolute right-2 top-2 flex h-12 w-12 items-center justify-center rounded-full text-ink/70 hover:bg-cream">
        <X size={24} aria-hidden="true" />
      </button>
    </section>
  );
}
