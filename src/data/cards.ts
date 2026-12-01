import raw from './cards.json';
import type { GreetingCard } from '../lib/types';

export const CARDS = raw as unknown as GreetingCard[];
export const cardById = (id: string) => CARDS.find((c) => c.id === id);
export const cardsInCategory = (cat: string) => CARDS.filter((c) => c.category === cat);
