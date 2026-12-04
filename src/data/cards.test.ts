/// <reference types="node" />
import { createHash } from 'node:crypto';
import { readFileSync } from 'node:fs';
import { describe, expect, it } from 'vitest';
import { CARDS, PRIMARY_CARDS, greetingsFor, imageKey, uniqueByImage } from './cards';

describe('one picture, many messages', () => {
  it('each picture file is referenced by a single path (no copies under other names)', () => {
    const byHash = new Map<string, string>();
    for (const path of new Set(CARDS.map((c) => c.image).filter(Boolean) as string[])) {
      const h = createHash('md5').update(readFileSync(`public${path}`)).digest('hex');
      expect(byHash.get(h) ?? path, `${path} is a copy of ${byHash.get(h)}`).toBe(path);
      byHash.set(h, path);
    }
  });

  it('lists keep the first card of each picture', () => {
    const keys = PRIMARY_CARDS.map(imageKey);
    expect(new Set(keys).size).toBe(keys.length);
    expect(uniqueByImage([...CARDS].reverse()).length).toBe(PRIMARY_CARDS.length);
  });

  it('the chooser offers every message of the greeting type, the card’s own first', () => {
    const card = CARDS.find((c) => c.id === 'good-day-007')!;
    for (const c of CARDS) c.text.ko ??= { title: c.id, body: c.id };
    const list = greetingsFor(card, 'ko');
    expect(list[0].id).toBe('good-day-007');
    expect(list.length).toBe(CARDS.filter((c) => c.category === 'good-day').length);
  });
});
