import { safeStorage } from './storage';

/**
 * Google Tag Manager (GTM-KCWWVKF8, public ID) and optional direct GA4 — loaded only after the visitor
 * allowed analytics cookies. NEVER send personal data (emails, phone numbers, recipient names, message text):
 * track() forwards whitelisted parameters only, to gtag and to the GTM dataLayer alike.
 */
const GA_ID = import.meta.env.VITE_GA_MEASUREMENT_ID as string | undefined;
const GTM_ID = (import.meta.env.VITE_GTM_ID as string | undefined) ?? 'GTM-KCWWVKF8';
export const CONSENT_KEY = 'hc365.analytics-consent';
type Gtag = (...args: unknown[]) => void;
declare global { interface Window { dataLayer?: unknown[]; gtag?: Gtag } }

let loaded = false;
export const analyticsAvailable = !!GA_ID || !!GTM_ID;
export function analyticsConsent(): 'granted' | 'denied' | null {
  const v = safeStorage.get(CONSENT_KEY);
  return v === 'granted' || v === 'denied' ? v : null;
}
export function setAnalyticsConsent(v: 'granted' | 'denied') {
  safeStorage.set(CONSENT_KEY, v);
  if (v === 'granted') initAnalytics();
}

function addScript(src: string) {
  const s = document.createElement('script');
  s.async = true;
  s.src = src;
  document.head.appendChild(s);
}

export function initAnalytics() {
  if (loaded || !analyticsAvailable || analyticsConsent() !== 'granted') return;
  loaded = true;
  window.dataLayer = window.dataLayer || [];
  window.gtag = function gtag() { window.dataLayer!.push(arguments); } as Gtag;
  window.gtag('js', new Date());
  if (GTM_ID) {
    window.dataLayer.push({ 'gtm.start': Date.now(), event: 'gtm.js' });
    addScript(`https://www.googletagmanager.com/gtm.js?id=${encodeURIComponent(GTM_ID)}`);
  }
  if (GA_ID) {
    addScript(`https://www.googletagmanager.com/gtag/js?id=${encodeURIComponent(GA_ID)}`);
    window.gtag('config', GA_ID, { anonymize_ip: true, send_page_view: false });
  }
}

const ALLOWED_PARAMS = new Set(['card_id', 'category', 'channel', 'method', 'lang', 'page_path', 'result', 'plan']);
/** Track an event. Only whitelisted, non-personal parameters are forwarded. */
export function track(event: string, params: Record<string, string | number | undefined> = {}) {
  const clean = Object.fromEntries(Object.entries(params).filter(([k, v]) => ALLOWED_PARAMS.has(k) && v !== undefined));
  if (import.meta.env.DEV) console.debug('[track]', event, clean);
  if (!loaded) return;
  if (GA_ID && window.gtag) window.gtag('event', event, clean);
  // GTM: a dataLayer event per page view / action (SPA routes included); tags are set up in the GTM console.
  if (GTM_ID) window.dataLayer!.push({ event: event === 'page_view' ? 'virtual_page_view' : event, ...clean });
}
export function trackPage(path: string, lang: string) {
  track('page_view', { page_path: path, lang });
}
