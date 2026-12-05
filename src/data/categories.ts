import raw from './categories.json';
import type { Category } from '../lib/types';
import { categoryInSeason } from '../lib/daily';

/** Initial categories (src/data/categories.json). Admin JSON import/export uses the same shape. */
export const CATEGORIES = (raw as Category[]).sort((a, b) => a.order - b.order);
export const categoryById = (id: string) => CATEGORIES.find((c) => c.id === id);

/** Categories listed today: events more than two months away are hidden (see categoryInSeason). */
export const LISTED_CATEGORIES = CATEGORIES.filter((c) => categoryInSeason(c.id));
const listed = new Set(LISTED_CATEGORIES.map((c) => c.id));
/** Whether a card's category is listed today. */
export const isListed = (card: { category: string }) => listed.has(card.category);
