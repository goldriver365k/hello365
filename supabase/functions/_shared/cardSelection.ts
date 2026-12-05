/**
 * Automatic card selection (제16장). Pure function shared by Edge Functions and tests.
 */
export interface SelectableCard { id: string; category: string; weekday?: number; occasion?: string | null; languages: string[] }
export interface SelectionInput {
  cards: SelectableCard[];
  categories: string[]; // may include 'random'
  language: string;
  cardMode: 'new' | 'fixed' | 'favorites' | 'category';
  fixedCardId?: string | null;
  favoriteIds?: string[];
  history: { card_id: string; sent_at: string }[]; // previous sends for this schedule/recipient
  now: Date;
  localWeekday: number; // weekday in the recipient's time zone
  seed: number; // deterministic per delivery (e.g. hash of delivery key)
  excludeDays?: number; // default 30
}

/** Invitations (wedding, first birthday) carry a sample date and place: never sent automatically. */
export const INVITE_CATEGORIES = ['wedding', 'first-birthday'];

function rand(seed: number) {
  let a = seed >>> 0;
  return () => {
    a = (a + 0x6d2b79f5) >>> 0;
    let t = Math.imul(a ^ (a >>> 15), a | 1);
    t ^= t + Math.imul(t ^ (t >>> 7), t | 61);
    return ((t ^ (t >>> 14)) >>> 0) / 4294967296;
  };
}
export function hashString(s: string) {
  let h = 2166136261;
  for (let i = 0; i < s.length; i++) h = Math.imul(h ^ s.charCodeAt(i), 16777619);
  return h >>> 0;
}

export function selectCard(input: SelectionInput): string | null {
  const { cards, language, history, now } = input;
  const usable = cards.filter((c) => c.languages.includes(language) && !INVITE_CATEGORIES.includes(c.category));
  if (!usable.length) return null;
  if (input.cardMode === 'fixed' && input.fixedCardId && usable.some((c) => c.id === input.fixedCardId)) return input.fixedCardId;

  let pool = usable;
  if (input.cardMode === 'favorites' && input.favoriteIds?.length) {
    const fav = usable.filter((c) => input.favoriteIds!.includes(c.id));
    if (fav.length) pool = fav;
  } else if (!input.categories.includes('random') && input.categories.length) {
    const byCat = usable.filter((c) => input.categories.includes(c.category));
    if (byCat.length) pool = byCat;
  }
  // Holiday and festival cards (Christmas, Diwali, Eid…) only for someone who picked that category, never at random.
  if (pool === usable) {
    const everyday = usable.filter((c) => !c.occasion);
    if (everyday.length) pool = everyday;
  }
  // Weekday cards only on their own weekday.
  pool = pool.filter((c) => c.weekday === undefined || c.weekday === null || c.weekday === input.localWeekday);
  if (!pool.length) pool = usable;

  const lastSent = new Map<string, number>();
  for (const h of history) {
    const t = new Date(h.sent_at).getTime();
    if (t > (lastSent.get(h.card_id) ?? 0)) lastSent.set(h.card_id, t);
  }
  const cutoff = now.getTime() - (input.excludeDays ?? 30) * 86400000;
  const fresh = pool.filter((c) => (lastSent.get(c.id) ?? 0) < cutoff);
  if (fresh.length) {
    const r = rand(input.seed);
    return fresh[Math.floor(r() * fresh.length)].id;
  }
  // Not enough fresh cards: pick the one sent longest ago, but never repeat the immediately previous card if avoidable.
  const sorted = [...pool].sort((a, b) => (lastSent.get(a.id) ?? 0) - (lastSent.get(b.id) ?? 0));
  return sorted[0].id;
}
