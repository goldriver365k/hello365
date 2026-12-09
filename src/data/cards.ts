import raw from './generated/cards-base.json';
import type { GreetingCard, Lang } from '../lib/types';
import { loadMessages, messagesReady } from '../i18n/messages';

/**
 * Card data without text; each language's titles/messages load on demand (see loadCardText),
 * built from src/data/cards.json by scripts/split-cards.mjs.
 */
export const CARDS = raw as unknown as GreetingCard[];
export const cardById = (id: string) => CARDS.find((c) => c.id === id);
export const cardsInCategory = (cat: string) => CARDS.filter((c) => c.category === cat);

const TEXT_FILES = import.meta.glob<Record<string, [string, string, string?, string?]>>('./generated/card-text-*.json', { import: 'default' });
const loaded = new Map<Lang, Promise<void>>();
export const cardTextReady = (lang: Lang) => CARDS.length > 0 && CARDS[0].text[lang] !== undefined && messagesReady(lang);

/** Loads one language's card text into CARDS (once). */
export function loadCardText(lang: Lang): Promise<void> {
  if (!loaded.has(lang)) {
    const file = TEXT_FILES[`./generated/card-text-${lang}.json`];
    // The UI dictionary for that language loads alongside, so one readiness check covers both.
    loaded.set(lang, Promise.all([(file ? file() : Promise.resolve({} as Record<string, [string, string, string?, string?]>)).then((t) => {
      for (const c of CARDS) { const v = t[c.id]; if (v) c.text[lang] = { title: v[0], body: v[1], pic: v[2], tag: v[3] }; }
    }), loadMessages(lang)]).then(() => undefined));
  }
  return loaded.get(lang)!;
}

/** The picture a card uses; cards that share a picture differ only in their message. */
export const imageKey = (c: GreetingCard) => c.image ?? c.id;

/** Keeps the first card of each picture, so lists never show the same image twice. */
export function uniqueByImage(list: GreetingCard[]): GreetingCard[] {
  const seen = new Set<string>();
  return list.filter((c) => { const k = imageKey(c); if (seen.has(k)) return false; seen.add(k); return true; });
}

/** One card per picture, in the original order (lists, search, today's card). */
export const PRIMARY_CARDS = uniqueByImage(CARDS);

/** All messages of a card's greeting type (its own first), without repeats, for the message chooser. */
export function greetingsFor(card: GreetingCard, lang: Lang): { id: string; title: string; body: string }[] {
  const out: { id: string; title: string; body: string }[] = [];
  const seen = new Set<string>();
  for (const c of [card, ...cardsInCategory(card.category)]) {
    const t = c.text[lang];
    if (!t) continue;
    const k = `${t.title}\n${t.body}`;
    if (seen.has(k)) continue;
    seen.add(k); out.push({ id: c.id, title: t.title, body: t.body });
  }
  return out;
}
