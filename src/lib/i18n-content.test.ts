import { describe, expect, it } from 'vitest';
import cards from '../data/cards.json';
import categories from '../data/categories.json';
import { loadMessages, messagesFor } from '../i18n/messages';
import { LANGS } from './types';
import { wrapText } from './compose';

describe('multilingual content', () => {
  it('has 300+ cards with title and message in every language', () => {
    expect(cards.length).toBeGreaterThanOrEqual(300);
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
  it('has a UI dictionary per language', async () => {
    for (const l of LANGS) { await loadMessages(l); expect(messagesFor(l).today.title, l).toBeTruthy(); }
    expect(messagesFor('ja')).not.toBe(messagesFor('en'));
  });
  it('never starts a wrapped CJK line with closing punctuation', () => {
    const lines = wrapText((s) => s.length * 10, 'おはようございます。今日も元気で。', 90);
    for (const line of lines.slice(1)) expect('。、！？').not.toContain(line[0]);
  });
});

describe('line wrapping for scripts without spaces', () => {
  it('breaks Thai between words, never inside a syllable', () => {
    const lines = wrapText((s) => s.length * 10, 'ขอให้วันนี้เป็นวันที่สดใสและมีความสุข', 100);
    expect(lines.length).toBeGreaterThan(1);
    // no line may start with a Thai combining vowel/tone mark (U+0E31, U+0E34–U+0E3A, U+0E47–U+0E4E)
    for (const l of lines) expect(/^[ัิ-ฺ็-๎]/.test(l)).toBe(false);
    expect(lines.join('')).toBe('ขอให้วันนี้เป็นวันที่สดใสและมีความสุข');
  });
  it('keeps Latin words whole', () => {
    expect(wrapText((s) => s.length * 10, 'Bonne journée à vous', 120)).toEqual(['Bonne', 'journée à', 'vous']);
  });
});

describe('card font registration', () => {
  it('reads family, weight and unicode-range from a Google Fonts stylesheet', async () => {
    const { parseFontFaces } = await import('./locales');
    const css = `/* [0] */\n@font-face {\n  font-family: 'Noto Sans KR';\n  font-style: normal;\n  font-weight: 700;\n  font-display: swap;\n  src: url(https://fonts.gstatic.com/s/a.woff2) format('woff2');\n  unicode-range: U+f9ca-fa0b, U+ff03-ff05;\n}\n@font-face {\n  font-family: 'Jua';\n  src: url(https://fonts.gstatic.com/s/j.woff2) format('woff2');\n}`;
    const faces = parseFontFaces(css);
    expect(faces).toHaveLength(2);
    expect(faces[0]).toMatchObject({ family: 'Noto Sans KR', descriptors: { weight: '700', style: 'normal', unicodeRange: 'U+f9ca-fa0b, U+ff03-ff05' } });
    expect(faces[0].src).toContain("format('woff2')");
    expect(faces[1].family).toBe('Jua');
  });
});
