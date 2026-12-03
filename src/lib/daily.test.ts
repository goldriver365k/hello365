import { describe, expect, it } from 'vitest';
import cards from '../data/cards.json';
import { currentOccasion, todaysCard } from './daily';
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
  it('shows an occasion card as today’s card', () => {
    const c = todaysCard(cards as GreetingCard[], at('2026-09-24'));
    expect(c.category).toBe('chuseok');
    expect(todaysCard(cards as GreetingCard[], at('2026-09-24'), 1).category).not.toBe('chuseok'); // "show another" still browses
  });
});
