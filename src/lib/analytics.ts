import { safeStorage } from './storage';

/**
 * Google Analytics 4 — loaded only when VITE_GA_MEASUREMENT_ID is set AND the visitor allowed analytics cookies.
 * NEVER send personal data (emails, phone numbers, recipient names, message text) to GA.
 */
const GA_ID = import.meta.env.VITE_GA_MEASUREMENT_ID as string | undefined;
export const CONSENT_KEY = 'hc365.analytics-consent';
type Gtag = (...args: unknown[]) => void;
declare global { interface Window { dataLayer?: unknown[]; gtag?: Gtag } }

let loaded = false;
export const analyticsAvailable = !!GA_ID;
export function analyticsConsent(): 'granted' | 'denied' | null {
  const v = safeStorage.get(CONSENT_KEY);
  return v === 'granted' || v === 'denied' ? v : null;
}
export function setAnalyticsConsent(v: 'granted' | 'denied') {
  safeStorage.set(CONSENT_KEY, v);
  if (v === 'granted') initAnalytics();
}

export function initAnalytics() {
  if (loaded || !GA_ID || analyticsConsent() !== 'granted') return;
  loaded = true;
  const s = document.createElement('script');
  s.async = true;
  s.src = `https://www.googletagmanager.com/gtag/js?id=${encodeURIComponent(GA_ID)}`;
  document.head.appendChild(s);
  window.dataLayer = window.dataLayer || [];
  window.gtag = function gtag() { window.dataLayer!.push(arguments); } as Gtag;
  window.gtag('js', new Date());
  window.gtag('config', GA_ID, { anonymize_ip: true, send_page_view: false });
}

const ALLOWED_PARAMS = new Set(['card_id', 'category', 'channel', 'method', 'lang', 'page_path', 'result', 'plan']);
/** Track an event. Only whitelisted, non-personal parameters are forwarded. */
export function track(event: string, params: Record<string, string | number | undefined> = {}) {
  const clean = Object.fromEntries(Object.entries(params).filter(([k, v]) => ALLOWED_PARAMS.has(k) && v !== undefined));
  if (import.meta.env.DEV) console.debug('[track]', event, clean);
  if (loaded && window.gtag) window.gtag('event', event, clean);
}
export function trackPage(path: string, lang: string) {
  track('page_view', { page_path: path, lang });
}
