import { describe, expect, it } from 'vitest';
import cards from '../data/cards.json';
import categories from '../data/categories.json';
import { MESSAGES } from '../i18n/messages';
import { LANGS } from './types';
import { wrapText } from './compose';

describe('multilingual content', () => {
  it('has 200 cards with title and message in every language', () => {
    expect(cards).toHaveLength(200);
    for (const c of cards as { id: string; text: Record<string, { title: string; body: string }> }[])
      for (const l of LANGS) {
        expect(c.text[l]?.title, `${c.id} ${l}`).toBeTruthy();
        expect(c.text[l]?.body, `${c.id} ${l}`).toBeTruthy();
      }
  });
  it('names every category in every language', () => {
    for (const c of categories as { id: string; name: Record<string, string>; seo: Record<string, { title: string }> }[])
      for (const l of LANGS) { expect(c.name[l], `${c.id} ${l}`).toBeTruthy(); expect(c.seo[l]?.title).toBeTruthy(); }
  });
  it('has a UI dictionary per language', () => {
    for (const l of LANGS) expect(MESSAGES[l].today.title).toBeTruthy();
  });
  it('never starts a wrapped CJK line with closing punctuation', () => {
    const lines = wrapText((s) => s.length * 10, 'おはようございます。今日も元気で。', 90);
    for (const line of lines.slice(1)) expect('。、！？').not.toContain(line[0]);
  });
});
