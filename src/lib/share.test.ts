import { describe, expect, it } from 'vitest';
import { cardUrl, editsFromSearch } from './share';
import type { CardEdits, GreetingCard } from './types';

const card = { id: 'christmas-021' } as GreetingCard;

describe('shared link carries the sender\'s changes', () => {
  it('round-trips text, size, position, color, font, background and emoji', () => {
    const edits: CardEdits = {
      title: '엄마 사랑해요', from: '민수', titleSize: 108, bodySize: 60, textOffset: { x: 540, y: 300 },
      color: '#FFFFFF', font: 'gowun', bgCardId: 'good-morning-003', style: 'frame', stickers: [{ name: 'red-heart', x: 200, y: 220, size: 170 }],
    };
    const url = new URL(cardUrl(card, 'ko', edits, 'https://hellocard365.com'));
    expect(url.pathname).toBe('/ko/card/christmas-021/');
    expect(url.searchParams.get('v')).toBe('1');
    expect(editsFromSearch(url.search)).toEqual(edits);
  });

  it('keeps a preset position when the text was not dragged', () => {
    const url = cardUrl(card, 'en', { position: 'bottom' }, 'https://hellocard365.com');
    expect(editsFromSearch(new URL(url).search)).toEqual({ position: 'bottom' });
  });

  it('ignores or clamps hand-made values', () => {
    expect(editsFromSearch('?ts=9999&bs=-5&x=5000&y=abc&pos=left&c=red&f=comic&bg=../x&st=<b>~1~2~3')).toEqual({ titleSize: 132, bodySize: 28 });
  });
});
