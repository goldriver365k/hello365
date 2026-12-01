import type { GreetingCard } from './types';

/** Number of days since 1970-01-01 in the user's LOCAL calendar. */
export function localDayIndex(d = new Date()) {
  return Math.floor(Date.UTC(d.getFullYear(), d.getMonth(), d.getDate()) / 86400000);
}

export type Season = 'spring' | 'summer' | 'autumn' | 'winter';
export function seasonOf(d = new Date(), southern = false): Season {
  const m = d.getMonth();
  const s: Season = m >= 2 && m <= 4 ? 'spring' : m >= 5 && m <= 7 ? 'summer' : m >= 8 && m <= 10 ? 'autumn' : 'winter';
  if (!southern) return s;
  return ({ spring: 'autumn', summer: 'winter', autumn: 'spring', winter: 'summer' } as const)[s];
}

/** Upcoming occasion within the next ~2 weeks (or just passed for New Year). */
export function currentOccasion(d = new Date()): GreetingCard['occasion'] | null {
  const m = d.getMonth() + 1, day = d.getDate();
  if ((m === 12 && day >= 26) || (m === 1 && day <= 7)) return 'new-year';
  if (m === 12 && day >= 10 && day <= 25) return 'christmas';
  return null;
}

/**
 * Today's card: deterministic per local date so everyone in the same day sees the same card.
 * Evening (18:00+) shows an evening card; otherwise a good‑morning card.
 * `offset` lets "show another" step through the pool.
 */
export function todaysCard(cards: GreetingCard[], d = new Date(), offset = 0): GreetingCard {
  const occ = currentOccasion(d);
  const occasionCard = occ ? cards.find((c) => c.occasion === occ) : undefined;
  if (occasionCard && offset === 0) return occasionCard;
  const pool = cards.filter((c) => c.category === (d.getHours() >= 18 ? 'evening' : 'good-morning'));
  const list = pool.length ? pool : cards;
  const idx = (localDayIndex(d) + offset) % list.length;
  return list[(idx + list.length) % list.length];
}

const SEASON_THEMES: Record<Season, string[]> = {
  spring: ['flowers', 'watercolor', 'clover'],
  summer: ['sea', 'nature', 'sunrise'],
  autumn: ['leaves', 'coffee', 'golden'],
  winter: ['snow', 'coffee', 'night', 'golden'],
};
export function seasonalCards(cards: GreetingCard[], d = new Date(), limit = 6) {
  const themes = SEASON_THEMES[seasonOf(d)];
  return cards.filter((c) => themes.includes(c.art.theme)).slice(0, limit);
}
export function weekdayCards(cards: GreetingCard[], d = new Date()) {
  const wd = d.getDay();
  const exact = cards.filter((c) => c.weekday === wd);
  return [...exact, ...cards.filter((c) => c.category === 'good-morning' && c.id.endsWith(String(wd + 1).padStart(3, '0')))].slice(0, 4);
}
