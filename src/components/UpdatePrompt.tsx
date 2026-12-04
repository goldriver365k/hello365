import { useEffect } from 'react';

/**
 * Registers the service worker (production only). Updates apply automatically (registerType 'autoUpdate'):
 * when a new version is deployed the page reloads once onto it, so nobody keeps seeing old cards.
 */
export function UpdatePrompt() {
  useEffect(() => {
    if (!import.meta.env.PROD || !('serviceWorker' in navigator)) return;
    import('virtual:pwa-register').then(({ registerSW }) => {
      const update = registerSW({ immediate: true });
      // Check for a new version when the visitor comes back to the tab, not only on first load.
      const onVisible = () => { if (document.visibilityState === 'visible') navigator.serviceWorker.getRegistration().then((r) => r?.update()).catch(() => {}); };
      document.addEventListener('visibilitychange', onVisible);
      void update;
    }).catch(() => {});
  }, []);
  return null;
}
