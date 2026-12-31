import { describe, expect, it } from 'vitest';
import { homeMeta, isNewYearSeason } from './seasonSeo';

const base: [string, string] = ['Home', 'Desc'];
const ny = { title: 'Happy New Year 2027 Cards', description: 'New Year wishes' };

describe('home search text in the New Year season', () => {
  it('runs from Dec 26 through Jan 15', () => {
    expect(isNewYearSeason(new Date(2026, 11, 25))).toBe(false);
    expect(isNewYearSeason(new Date(2026, 11, 26))).toBe(true);
    expect(isNewYearSeason(new Date(2027, 0, 15))).toBe(true);
    expect(isNewYearSeason(new Date(2027, 0, 16))).toBe(false);
  });
  it('Korean home is about 새해 인사카드 with the coming year', () => {
    const [t, d] = homeMeta('ko', base, ny, new Date(2026, 11, 31));
    expect(t).toContain('새해 인사카드');
    expect(t).toContain('2027');
    expect(d).toContain('새해 인사말');
    expect(homeMeta('ko', base, ny, new Date(2027, 0, 3))[0]).toContain('2027');
  });
  it('other languages use the New Year page text; outside the season the usual text', () => {
    expect(homeMeta('en', base, ny, new Date(2027, 0, 1))).toEqual(['Happy New Year 2027 Cards · HelloCard365', 'New Year wishes']);
    expect(homeMeta('ko', base, ny, new Date(2027, 2, 1))).toEqual(base);
  });
});
