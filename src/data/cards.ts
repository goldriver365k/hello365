import raw from './generated/cards-base.json';
import type { GreetingCard, Lang } from '../lib/types';

/**
 * Card data without text; each language's titles/messages load on demand (see loadCardText),
 * built from src/data/cards.json by scripts/split-cards.mjs.
 */
export const CARDS = raw as unknown as GreetingCard[];
export const cardById = (id: string) => CARDS.find((c) => c.id === id);
export const cardsInCategory = (cat: string) => CARDS.filter((c) => c.category === cat);

const TEXT_FILES = import.meta.glob<Record<string, [string, string]>>('./generated/card-text-*.json', { import: 'default' });
const loaded = new Map<Lang, Promise<void>>();
export const cardTextReady = (lang: Lang) => CARDS.length > 0 && CARDS[0].text[lang] !== undefined;

/** Loads one language's card text into CARDS (once). */
export function loadCardText(lang: Lang): Promise<void> {
  if (!loaded.has(lang)) {
    const file = TEXT_FILES[`./generated/card-text-${lang}.json`];
    loaded.set(lang, (file ? file() : Promise.resolve({} as Record<string, [string, string]>)).then((t) => {
      for (const c of CARDS) { const v = t[c.id]; if (v) c.text[lang] = { title: v[0], body: v[1] }; }
    }));
  }
  return loaded.get(lang)!;
}
