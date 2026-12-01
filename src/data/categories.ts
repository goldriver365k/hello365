import raw from './categories.json';
import type { Category } from '../lib/types';

/** Initial categories (src/data/categories.json). Admin JSON import/export uses the same shape. */
export const CATEGORIES = (raw as Category[]).sort((a, b) => a.order - b.order);
export const categoryById = (id: string) => CATEGORIES.find((c) => c.id === id);
