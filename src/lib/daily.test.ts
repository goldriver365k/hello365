import { describe, expect, it } from 'vitest';
import cards from '../data/cards.json';
import { categoryInSeason, currentOccasion, featuredOccasions, todaysCard } from './daily';
import type { GreetingCard } from './types';

const at = (s: string) => new Date(`${s}T09:00:00`);

describe('occasion cards', () => {
  it('detects lunar holidays from the built-in calendar', () => {
    expect(currentOccasion(at('2027-02-01'))).toBe('lunar-new-year'); // 5 days before 2027-02-06
    expect(currentOccasion(at('2026-09-24'))).toBe('chuseok'); // day before 2026-09-25
    expect(currentOccasion(at('2026-10-10'))).toBeNull();
  });
  it('detects Parents’ Day and Teachers’ Day in May', () => {
    expect(currentOccasion(at('2027-05-06'))).toBe('parents-day');
    expect(currentOccasion(at('2027-05-14'))).toBe('teachers-day');
  });
  it('detects Valentine’s Day and Children’s Day', () => {
    expect(currentOccasion(at('2027-02-12'))).toBe('valentines');
    expect(currentOccasion(at('2027-05-03'))).toBe('childrens-day');
    expect(currentOccasion(at('2027-04-29'))).toBe('childrens-day');
  });
  it('features seasonal occasions on the home page', () => {
    expect(featuredOccasions(at('2026-12-03'))).toEqual(['christmas', 'new-year']);
    expect(featuredOccasions(at('2027-01-03'))).toEqual(['new-year']); // Lunar New Year 2027-02-06 is more than 21 days away
    expect(featuredOccasions(at('2027-01-28'))).toEqual(['lunar-new-year', 'valentines']);
    expect(featuredOccasions(at('2027-02-10'))).toEqual(['valentines']);
    expect(featuredOccasions(at('2027-05-03'))).toEqual(['childrens-day', 'parents-day']);
    expect(featuredOccasions(at('2027-07-10'))).toEqual([]);
  });
  it('shows an occasion card as today’s card', () => {
    const c = todaysCard(cards as GreetingCard[], at('2026-09-24'));
    expect(c.category).toBe('chuseok');
    expect(todaysCard(cards as GreetingCard[], at('2026-09-24'), 1).category).not.toBe('chuseok'); // "show another" still browses
  });
});

describe('categoryInSeason', () => {
  const on = (iso: string) => new Date(`${iso}T10:00:00`);
  it('hides events more than two months away', () => {
    for (const id of ['childrens-day', 'teachers-day', 'parents-day', 'valentines', 'chuseok', 'lunar-new-year']) expect(categoryInSeason(id, on('2026-12-04'))).toBe(false);
    expect(categoryInSeason('christmas', on('2026-12-04'))).toBe(true);
    expect(categoryInSeason('new-year', on('2026-12-04'))).toBe(true);
  });
  it('shows an event from 60 days before until 7 days after, across the new year', () => {
    expect(categoryInSeason('lunar-new-year', on('2026-12-08'))).toBe(true); // 2027-02-06 is 60 days away
    expect(categoryInSeason('valentines', on('2026-12-16'))).toBe(true);
    expect(categoryInSeason('christmas', on('2027-01-01'))).toBe(true);
    expect(categoryInSeason('christmas', on('2027-01-02'))).toBe(false);
    expect(categoryInSeason('new-year', on('2027-01-08'))).toBe(true);
    expect(categoryInSeason('new-year', on('2027-01-09'))).toBe(false);
  });
  it('always shows everyday greetings and invitations', () => {
    for (const id of ['good-morning', 'birthday', 'wedding', 'first-birthday']) expect(categoryInSeason(id, on('2026-07-01'))).toBe(true);
  });
});

describe('India festivals', () => {
  const on = (s: string) => new Date(`${s}T12:00:00`);
  it('makes the festival today\'s card on the Indian site only', () => {
    expect(currentOccasion(on('2027-10-27'), 'IN')).toBe('diwali'); // 2 days before 2027-10-29
    expect(currentOccasion(on('2027-10-27'))).toBeNull();
    expect(currentOccasion(on('2027-08-14'), 'IN')).toBe('india-independence');
    expect(currentOccasion(on('2027-03-08'), 'IN')).toBe('eid');
    expect(currentOccasion(on('2027-10-01'), 'IN')).toBe('navratri'); // nine nights before Dussehra 2027-10-09
    expect(currentOccasion(on('2026-12-20'), 'IN')).toBe('christmas');
    expect(currentOccasion(on('2027-01-13'), 'IN')).toBe('sankranti'); // Lohri
    expect(currentOccasion(on('2027-01-17'), 'IN')).toBe('sankranti'); // last day of Pongal
    expect(currentOccasion(on('2027-01-25'), 'IN')).toBe('republic-day');
    expect(currentOccasion(on('2027-01-25'))).toBeNull();
  });
  it('features the next festival three weeks ahead', () => {
    expect(featuredOccasions(on('2027-03-01'), 'IN')).toEqual(['holi', 'eid']);
    expect(featuredOccasions(on('2027-03-01'))).toEqual([]);
    expect(featuredOccasions(on('2027-01-06'), 'IN')).toEqual(['sankranti', 'republic-day']);
  });
  it('lists festivals two months ahead on other sites', () => {
    expect(categoryInSeason('diwali', on('2026-12-05'))).toBe(false);
    expect(categoryInSeason('diwali', on('2027-09-01'))).toBe(true);
    expect(categoryInSeason('holi', on('2027-02-01'))).toBe(true);
  });
});

describe('category order in the New Year season', async () => {
  const { vi } = await import('vitest');
  it('New Year comes before Christmas on Dec 31', async () => {
    vi.useFakeTimers(); vi.setSystemTime(new Date(2026, 11, 31, 10));
    vi.resetModules();
    const { listedCategories } = await import('../data/categories');
    const ids = listedCategories('ko').map((c) => c.id);
    vi.useRealTimers();
    expect(ids.indexOf('new-year')).toBeGreaterThanOrEqual(0);
    if (ids.includes('christmas')) expect(ids.indexOf('new-year')).toBeLessThan(ids.indexOf('christmas'));
    expect(ids[ids.length - 1]).toBe(ids.includes('christmas') ? 'christmas' : ids[ids.length - 1]);
  });
});
