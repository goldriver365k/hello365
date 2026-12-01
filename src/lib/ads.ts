import { safeStorage } from './storage';

/**
 * Ad module. Google AdSense first; other networks / direct sponsors can be added as providers.
 * Ads load ONLY when: VITE_ADSENSE_CLIENT is set (after AdSense approval) AND admin enabled ads
 * (features.ads) AND the visitor accepted ad cookies. Ads are never placed inside card images
 * and never gate sharing or downloading.
 */
export const ADSENSE_CLIENT = (import.meta.env.VITE_ADSENSE_CLIENT as string | undefined) || ''; // ca-pub-XXXXXXXXXXXXXXXX
const SLOT_IDS: Record<string, string | undefined> = {
  home_mid: import.meta.env.VITE_ADSENSE_SLOT_HOME_MID,
  category_below: import.meta.env.VITE_ADSENSE_SLOT_CATEGORY_BELOW,
  list_mid: import.meta.env.VITE_ADSENSE_SLOT_LIST_MID,
  card_bottom: import.meta.env.VITE_ADSENSE_SLOT_CARD_BOTTOM,
  footer: import.meta.env.VITE_ADSENSE_SLOT_FOOTER,
  desktop_side: import.meta.env.VITE_ADSENSE_SLOT_DESKTOP_SIDE,
};
export const adSlotId = (slot: string) => SLOT_IDS[slot] || '';
export const adsConfigured = /^ca-pub-\d{10,20}$/.test(ADSENSE_CLIENT);

export const AD_CONSENT_KEY = 'hc365.ads-consent';
export function adConsent(): 'granted' | 'denied' | null {
  const v = safeStorage.get(AD_CONSENT_KEY);
  return v === 'granted' || v === 'denied' ? v : null;
}
export function setAdConsent(v: 'granted' | 'denied') {
  safeStorage.set(AD_CONSENT_KEY, v);
  window.dispatchEvent(new Event('hc365:ads-consent'));
}

let scriptLoaded = false;
export function loadAdSense() {
  if (scriptLoaded || !adsConfigured) return;
  scriptLoaded = true;
  const s = document.createElement('script');
  s.async = true;
  s.crossOrigin = 'anonymous';
  s.src = `https://pagead2.googlesyndication.com/pagead/js/adsbygoogle.js?client=${encodeURIComponent(ADSENSE_CLIENT)}`;
  document.head.appendChild(s);
}
