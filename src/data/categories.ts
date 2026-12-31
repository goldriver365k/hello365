import raw from './categories.json';
import locales from './locales.json';
import type { Category, Lang } from '../lib/types';
import { categoryInSeason, daysToEvent, featuredOccasions } from '../lib/daily';

/** Initial categories (src/data/categories.json). Admin JSON import/export uses the same shape. */
export const CATEGORIES = (raw as Category[]).sort((a, b) => a.order - b.order);
export const categoryById = (id: string) => CATEGORIES.find((c) => c.id === id);

/** Country of a language site (locales.json `region`, e.g. hi → IN). */
export const regionOf = (lang: Lang) => (locales as Record<string, { region?: string }>)[lang]?.region ?? '';

const cache = new Map<string, Category[]>();
/**
 * Categories listed today on a language site: events more than two months away are hidden (see categoryInSeason).
 * A country's own festivals (`region`) are listed all year on that country's site, the next one first, right before the other events.
 */
export function listedCategories(lang: Lang): Category[] {
  const region = regionOf(lang);
  const hit = cache.get(region);
  if (hit) return hit;
  const today = new Date();
  const own = CATEGORIES.filter((c) => c.region && c.region === region)
    .map((c) => ({ c, days: daysToEvent(c.id, today, 366, 7) ?? 999 }))
    .sort((a, b) => a.days - b.days)
    .map((x) => x.c);
  // Events: the ones featured now (e.g. New Year) first, ones whose day has just passed (e.g. Christmas on Dec 27) last.
  const featured = featuredOccasions(today, region);
  const rank = (c: Category) => c.order < 20 ? 0 : featured.includes(c.id) ? 1 : (daysToEvent(c.id, today) ?? 0) < 0 ? 3 : 2;
  const rest = CATEGORIES.filter((c) => !own.includes(c) && categoryInSeason(c.id, today))
    .map((c, i) => ({ c, i })).sort((a, b) => rank(a.c) - rank(b.c) || (featured.indexOf(a.c.id) - featured.indexOf(b.c.id)) || a.i - b.i).map((x) => x.c);
  const at = rest.findIndex((c) => c.order >= 20); // first event category (Lunar New Year onward)
  const list = own.length ? [...rest.slice(0, at < 0 ? rest.length : at), ...own, ...rest.slice(at < 0 ? rest.length : at)] : rest;
  cache.set(region, list);
  return list;
}
/** Whether a card's category is listed today on this language site. */
export const isListedFor = (lang: Lang) => {
  const ids = new Set(listedCategories(lang).map((c) => c.id));
  return (card: { category: string }) => ids.has(card.category);
};
