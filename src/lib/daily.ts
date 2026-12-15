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

/** Lunar-calendar holidays (Gregorian dates of the main day), 2026–2035. */
const LUNAR_NEW_YEAR: Record<number, string> = {
  2026: '02-17', 2027: '02-06', 2028: '01-26', 2029: '02-13', 2030: '02-03', 2031: '01-23', 2032: '02-11', 2033: '01-31', 2034: '02-19', 2035: '02-08',
};
const CHUSEOK: Record<number, string> = {
  2026: '09-25', 2027: '09-15', 2028: '10-03', 2029: '09-22', 2030: '09-12', 2031: '10-01', 2032: '09-19', 2033: '09-08', 2034: '09-27', 2035: '09-16',
};
/**
 * India festivals (Gregorian date of the main day), 2026–2030. Lunar/lunisolar dates from published Hindu calendars
 * (Drik Panchang and others); Eid al-Fitr in India depends on the moon sighting and may move by a day.
 * Navratri is listed by its last day (Dussehra / Vijayadashami); the nine nights begin about 9 days earlier.
 */
const INDIA_FESTIVALS: Record<string, Record<number, string>> = {
  holi: { 2026: '03-04', 2027: '03-22', 2028: '03-11', 2029: '03-01', 2030: '03-20' },
  eid: { 2026: '03-20', 2027: '03-10', 2028: '02-26', 2029: '02-14', 2030: '02-04' },
  'raksha-bandhan': { 2026: '08-28', 2027: '08-17', 2028: '08-05', 2029: '08-23', 2030: '08-13' },
  'ganesh-chaturthi': { 2026: '09-14', 2027: '09-04', 2028: '08-23', 2029: '09-11', 2030: '09-01' },
  navratri: { 2026: '10-20', 2027: '10-09', 2028: '09-27', 2029: '10-16', 2030: '10-06' },
  diwali: { 2026: '11-08', 2027: '10-29', 2028: '10-17', 2029: '11-05', 2030: '10-26' },
};
export const INDIA_FESTIVAL_IDS = ['diwali', 'holi', 'raksha-bandhan', 'india-independence', 'ganesh-chaturthi', 'navratri', 'eid', 'sankranti', 'republic-day'];
/** Days before a festival from which it becomes today's card (Navratri: its nine nights). */
const LEAD: Record<string, number> = { navratri: 10 };
/** Days after the main day it stays today's card (Sankranti: Lohri on the 13th, Pongal through the 16th/17th). */
const TAIL: Record<string, number> = { sankranti: 3 };

/** India festival coming up within ~10 days (or just passed), for the Indian site's today card. */
function indiaOccasion(d: Date): GreetingCard['occasion'] | null {
  let best: string | null = null, bestDays = Infinity;
  for (const id of INDIA_FESTIVAL_IDS) {
    const days = daysToEvent(id, d, LEAD[id] ?? 7, TAIL[id] ?? 1);
    if (days !== null && Math.abs(days) < bestDays) { best = id; bestDays = Math.abs(days); } // the nearest one when two overlap
  }
  return best as GreetingCard['occasion'] | null;
}

/** True when `d` is from `before` days ahead of the holiday through `after` days past it. */
function near(d: Date, mmdd: string | undefined, before = 10, after = 2) {
  if (!mmdd) return false;
  const [m, day] = mmdd.split('-').map(Number);
  const diff = (Date.UTC(d.getFullYear(), m - 1, day) - Date.UTC(d.getFullYear(), d.getMonth(), d.getDate())) / 86400000;
  return diff <= before && diff >= -after;
}

/** Upcoming occasion within the next ~10 days (or just passed). */
export function currentOccasion(d = new Date(), region = ''): GreetingCard['occasion'] | null {
  if (region === 'IN') { const o = indiaOccasion(d); if (o) return o; }
  const m = d.getMonth() + 1, day = d.getDate(), y = d.getFullYear();
  if (near(d, LUNAR_NEW_YEAR[y])) return 'lunar-new-year';
  if (near(d, CHUSEOK[y])) return 'chuseok';
  if (m === 2 && day >= 7 && day <= 14) return 'valentines'; // Feb 14
  if ((m === 4 && day >= 28) || (m === 5 && day <= 5)) return 'childrens-day'; // Korea/Japan 5/5
  if (m === 5 && day >= 6 && day <= 8) return 'parents-day'; // Korea 5/8 (Mother's Day falls on the 2nd Sunday of May in many countries)
  if (m === 5 && day >= 9 && day <= 15) return 'teachers-day'; // Korea 5/15
  if ((m === 12 && day >= 26) || (m === 1 && day <= 7)) return 'new-year';
  if (m === 12 && day >= 10 && day <= 25) return 'christmas';
  return null;
}

/**
 * Occasion categories to feature on the home page right under today's card, a few weeks ahead of each date
 * (most relevant first, at most 2). December → Christmas + New Year.
 */
export function featuredOccasions(d = new Date(), region = ''): string[] {
  const m = d.getMonth() + 1, day = d.getDate(), y = d.getFullYear();
  const out: string[] = [];
  const add = (id: string) => { if (!out.includes(id)) out.push(id); };
  // India: the next festival within three weeks comes first.
  if (region === 'IN') for (const id of INDIA_FESTIVAL_IDS) if (near(d, eventDate(id, y), 21, 1) || near(d, eventDate(id, y + 1), 21, 1)) add(id);
  if ((m === 11 && day >= 15) || (m === 12 && day <= 25)) { add('christmas'); add('new-year'); }
  if ((m === 12 && day >= 26) || (m === 1 && day <= 15)) add('new-year');
  if (near(d, LUNAR_NEW_YEAR[y], 21, 2) || near(d, LUNAR_NEW_YEAR[y + 1], 21, 2)) add('lunar-new-year');
  if ((m === 1 && day >= 25) || (m === 2 && day <= 14)) add('valentines');
  if ((m === 4 && day >= 20) || (m === 5 && day <= 5)) add('childrens-day');
  if (m === 5 && day <= 8) add('parents-day');
  if (m === 5 && day >= 6 && day <= 15) add('teachers-day');
  if (near(d, CHUSEOK[y], 21, 2)) add('chuseok');
  return out.slice(0, 2);
}

/**
 * Today's card: deterministic per local date so everyone in the same day sees the same card.
 * Evening (18:00+) shows an evening card; otherwise a good‑morning card.
 * `offset` lets "show another" step through the pool.
 */
export function todaysCard(cards: GreetingCard[], d = new Date(), offset = 0, region = ''): GreetingCard {
  const occ = currentOccasion(d, region);
  const occasionCards = occ ? cards.filter((c) => c.occasion === occ) : [];
  if (occasionCards.length && offset === 0) return occasionCards[localDayIndex(d) % occasionCards.length];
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

/** Main date (MM-DD) of each event category in year `y`. Categories not listed are always shown. */
function eventDate(id: string, y: number): string | undefined {
  if (INDIA_FESTIVALS[id]) return INDIA_FESTIVALS[id][y];
  switch (id) {
    case 'india-independence': return '08-15';
    // Makar Sankranti is on 14 January (some years the 15th); Pongal runs 14–17 Jan, Lohri is the 13th.
    case 'sankranti': return '01-14';
    case 'republic-day': return '01-26';
    case 'lunar-new-year': return LUNAR_NEW_YEAR[y];
    case 'chuseok': return CHUSEOK[y];
    case 'valentines': return '02-14';
    case 'childrens-day': return '05-05';
    case 'parents-day': return '05-08';
    case 'teachers-day': return '05-15';
    case 'christmas': return '12-25';
    case 'new-year': return '01-01';
    default: return undefined;
  }
}
/** An event category is listed from this many days before its date… */
export const EVENT_SHOW_BEFORE = 60;
/** …until this many days after it. */
export const EVENT_SHOW_AFTER = 7;

/**
 * Whether a category is listed today: events far away (e.g. Children's Day in December) are hidden
 * from menus and card lists. Their pages still open from a shared link.
 */
export function categoryInSeason(id: string, d = new Date()): boolean {
  if (!eventDate(id, d.getFullYear()) && !INDIA_FESTIVALS[id]) return true;
  return daysToEvent(id, d) !== null;
}

/** Days until the event's next date within the listing window (negative = just passed), else null. */
export function daysToEvent(id: string, d = new Date(), before = EVENT_SHOW_BEFORE, after = EVENT_SHOW_AFTER): number | null {
  const today = Date.UTC(d.getFullYear(), d.getMonth(), d.getDate());
  for (const y of [d.getFullYear() - 1, d.getFullYear(), d.getFullYear() + 1]) {
    const mmdd = eventDate(id, y);
    if (!mmdd) continue;
    const [m, day] = mmdd.split('-').map(Number);
    const diff = (Date.UTC(y, m - 1, day) - today) / 86400000;
    if (diff <= before && diff >= -after) return diff;
  }
  return null;
}
