import { useEffect } from 'react';
import { LANGS, type Lang } from './types';
import { LOCALES } from './locales';

export const SITE_URL = ((import.meta.env.VITE_SITE_URL as string | undefined) || 'https://hellocard365.com').replace(/\/$/, '');

function setMeta(attr: 'name' | 'property', key: string, content: string) {
  let el = document.head.querySelector<HTMLMetaElement>(`meta[${attr}="${key}"]`);
  if (!el) {
    el = document.createElement('meta');
    el.setAttribute(attr, key);
    document.head.appendChild(el);
  }
  el.content = content;
}
function setLink(rel: string, href: string, hreflang?: string) {
  const sel = hreflang ? `link[rel="${rel}"][hreflang="${hreflang}"]` : `link[rel="${rel}"]:not([hreflang])`;
  let el = document.head.querySelector<HTMLLinkElement>(sel);
  if (!el) {
    el = document.createElement('link');
    el.rel = rel;
    if (hreflang) el.hreflang = hreflang;
    document.head.appendChild(el);
  }
  el.href = href;
}

/** Client-side head management (mirrors what scripts/prerender.mjs writes into static HTML). */
export function useHead(o: { title: string; description?: string; lang?: Lang; path?: string; noindex?: boolean; image?: string }) {
  useEffect(() => {
    const full = o.title.includes('HelloCard365') ? o.title : `${o.title} | HelloCard365`;
    document.title = full;
    if (o.description) {
      setMeta('name', 'description', o.description);
      setMeta('property', 'og:description', o.description);
      setMeta('name', 'twitter:description', o.description);
    }
    setMeta('property', 'og:title', full);
    setMeta('name', 'twitter:title', full);
    const image = o.image ?? `${SITE_URL}/og-image.png`;
    setMeta('property', 'og:image', image);
    setMeta('name', 'twitter:image', image);
    setMeta('name', 'robots', o.noindex ? 'noindex, nofollow' : 'index, follow');
    if (o.path !== undefined && o.lang) {
      const rest = o.path.replace(new RegExp(`^/(${LANGS.join('|')})/`), '');
      setLink('canonical', `${SITE_URL}/${o.lang}/${rest}`);
      setMeta('property', 'og:url', `${SITE_URL}/${o.lang}/${rest}`);
      for (const l of LANGS) for (const h of LOCALES[l].hreflang ?? [l]) setLink('alternate', `${SITE_URL}/${l}/${rest}`, h);
      setLink('alternate', `${SITE_URL}/en/${rest}`, 'x-default');
    }
  }, [o.title, o.description, o.lang, o.path, o.noindex, o.image]);
}
