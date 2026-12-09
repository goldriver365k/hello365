import { describe, expect, it } from 'vitest';
import cards from '../data/cards.json';
import categories from '../data/categories.json';
import locales from '../data/locales.json';
import motifs from '../data/imageMotifs.json';
// @ts-expect-error plain JS build helper
import { buildCardSeo, imageName } from '../../scripts/seo/card-seo.mjs';
// @ts-expect-error plain JS build helper
import { MOTIF_WORDS } from '../../scripts/seo/motif-words.mjs';
import { cardImageAlt, cardImageSrc, cardSeoTitle } from './cardSeo';

const LANGS = Object.keys(locales);
const seo = buildCardSeo(cards, categories, LANGS) as Record<string, Record<string, { pic: string; tag: string }>>;
const catName = Object.fromEntries(categories.map((c) => [c.id, c.name as Record<string, string>]));

describe('card search texts', () => {
  it('every card picture has motifs, and every motif has a word in every language', () => {
    const missing = cards.filter((c) => c.image && !(motifs as Record<string, string[]>)[imageName(c.image)]).map((c) => c.image);
    expect(missing).toEqual([]);
    for (const list of Object.values(motifs as Record<string, string[]>)) for (const m of list) {
      for (const l of LANGS) expect(MOTIF_WORDS[m]?.[l], `${m}/${l}`).toBeTruthy();
    }
  });

  it('page titles are unique in every language', () => {
    for (const l of LANGS) {
      const titles = cards.map((c) => cardSeoTitle((c.text as Record<string, { title: string }>)[l].title, catName[c.category][l], seo[l][c.id].tag));
      expect(titles.length - new Set(titles).size, l).toBe(0);
    }
  });

  it('picture descriptions are in the page language and name the greeting type', () => {
    expect(seo.en['good-morning-001'].pic).toBe('Good Morning card with coffee and a window');
    expect(seo.ko['good-morning-001'].pic).toBe('커피와 창가 그림의 좋은 아침 인사카드');
    expect(seo.fr['christmas-003'].pic).toContain('Noël');
    for (const l of LANGS) for (const c of cards) expect(seo[l][c.id].pic).toContain(catName[c.category][l]);
  });

  it('alt text and picture size match what the app draws', () => {
    expect(cardImageAlt('Bonjour !', 'Carte')).toBe('Bonjour ! — Carte');
    expect(cardImageAlt('Bonjour !')).toBe('Bonjour !');
    expect(cardImageSrc('/cards/a.webp', 720)).toBe('/cards/a-540.webp');
    expect(cardImageSrc('/cards/a.webp', 1080)).toBe('/cards/a.webp');
    expect(cardSeoTitle('Good Morning', 'Good Morning')).toBe('Good Morning');
    expect(cardSeoTitle('Hi', 'Good Morning', 'tea')).toBe('Hi (tea) — Good Morning');
  });
});
