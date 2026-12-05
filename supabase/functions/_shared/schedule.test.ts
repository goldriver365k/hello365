import { describe, expect, it } from 'vitest';
import { computeNextRun, deliveryKey, zonedTimeToUtc } from './schedule';
import { selectCard, type SelectableCard } from './cardSelection';

const daily = (tz: string, time = '07:00') => ({ frequency: 'custom_days' as const, days_of_week: [0, 1, 2, 3, 4, 5, 6], send_time: time, timezone: tz });

describe('computeNextRun', () => {
  it('Seoul 07:00 daily → 22:00 UTC previous day', () => {
    const next = computeNextRun(daily('Asia/Seoul'), new Date('2026-12-01T00:00:00Z'));
    expect(next?.toISOString()).toBe('2026-12-01T22:00:00.000Z');
  });
  it('same day if time not passed yet', () => {
    const next = computeNextRun(daily('Asia/Seoul'), new Date('2026-12-01T21:59:00Z'));
    expect(next?.toISOString()).toBe('2026-12-01T22:00:00.000Z');
  });
  it('strictly after: exactly at send time goes to the next day', () => {
    const next = computeNextRun(daily('Asia/Seoul'), new Date('2026-12-01T22:00:00Z'));
    expect(next?.toISOString()).toBe('2026-12-02T22:00:00.000Z');
  });
  it('handles US DST start (New York, 2026-03-08)', () => {
    const before = computeNextRun(daily('America/New_York'), new Date('2026-03-07T00:00:00Z'));
    expect(before?.toISOString()).toBe('2026-03-07T12:00:00.000Z'); // EST UTC-5
    const after = computeNextRun(daily('America/New_York'), new Date('2026-03-08T00:00:00Z'));
    expect(after?.toISOString()).toBe('2026-03-08T11:00:00.000Z'); // EDT UTC-4
  });
  it('handles EU DST end (Berlin, 2026-10-25)', () => {
    const next = computeNextRun(daily('Europe/Berlin', '08:00'), new Date('2026-10-25T00:00:00Z'));
    expect(next?.toISOString()).toBe('2026-10-25T07:00:00.000Z'); // CET UTC+1
  });
  it('time in spring-forward gap resolves after the gap', () => {
    const d = zonedTimeToUtc(2026, 3, 8, 2, 30, 'America/New_York');
    expect(d.toISOString()).toBe('2026-03-08T07:30:00.000Z');
  });
  it('weekdays only skips the weekend', () => {
    // 2026-12-05 is Saturday
    const next = computeNextRun({ ...daily('Asia/Seoul'), days_of_week: [1, 2, 3, 4, 5] }, new Date('2026-12-04T23:00:00Z'));
    expect(next?.toISOString()).toBe('2026-12-06T22:00:00.000Z'); // Monday 07:00 KST
  });
  it('once: fires on the date then never again', () => {
    const rule = { frequency: 'once' as const, days_of_week: [], send_time: '09:00', timezone: 'Asia/Seoul', once_date: '2026-12-25' };
    expect(computeNextRun(rule, new Date('2026-12-01T00:00:00Z'))?.toISOString()).toBe('2026-12-25T00:00:00.000Z');
    expect(computeNextRun(rule, new Date('2026-12-25T00:00:00Z'))).toBeNull();
  });
  it('yearly Feb 29 birthday → Feb 28 in non-leap years', () => {
    const rule = { frequency: 'yearly' as const, days_of_week: [], send_time: '09:00', timezone: 'UTC', once_date: '2000-02-29' };
    expect(computeNextRun(rule, new Date('2027-01-01T00:00:00Z'))?.toISOString()).toBe('2027-02-28T09:00:00.000Z');
    expect(computeNextRun(rule, new Date('2028-01-01T00:00:00Z'))?.toISOString()).toBe('2028-02-29T09:00:00.000Z');
  });
  it('monthly 31st → last day of short months', () => {
    const rule = { frequency: 'monthly' as const, days_of_week: [], send_time: '09:00', timezone: 'UTC', day_of_month: 31 };
    expect(computeNextRun(rule, new Date('2027-02-01T00:00:00Z'))?.toISOString()).toBe('2027-02-28T09:00:00.000Z');
  });
  it('rejects invalid time zones', () => {
    expect(() => computeNextRun(daily('Mars/Base'), new Date())).toThrow();
  });
  it('delivery key is stable', () => {
    expect(deliveryKey('s1', new Date('2026-12-01T22:00:00Z'))).toBe('s1:2026-12-01T22:00:00.000Z');
  });
});

describe('selectCard', () => {
  const cards: SelectableCard[] = [
    { id: 'gm-1', category: 'good-morning', languages: ['ko', 'en'] },
    { id: 'gm-2', category: 'good-morning', languages: ['ko', 'en'] },
    { id: 'h-1', category: 'health', languages: ['ko', 'en'] },
    { id: 'mon', category: 'weekday', weekday: 1, languages: ['ko', 'en'] },
  ];
  const now = new Date('2026-12-01T00:00:00Z');
  const base = { cards, language: 'ko', cardMode: 'new' as const, now, localWeekday: 2, seed: 1, history: [] };

  it('never sends invitations automatically', () => {
    const withInvites = [{ id: 'w-1', category: 'wedding', languages: ['ko'] }, { id: 'd-1', category: 'first-birthday', languages: ['ko'] }, ...cards];
    for (let seed = 0; seed < 40; seed++) expect(['w-1', 'd-1']).not.toContain(selectCard({ ...base, cards: withInvites, seed, categories: ['random'] }));
    expect(selectCard({ ...base, cards: withInvites, categories: ['wedding'] })).not.toBe('w-1');
  });
  it('respects categories', () => {
    expect(selectCard({ ...base, categories: ['health'] })).toBe('h-1');
  });
  it('excludes cards sent within 30 days', () => {
    const id = selectCard({ ...base, categories: ['good-morning'], history: [{ card_id: 'gm-1', sent_at: '2026-11-25T00:00:00Z' }] });
    expect(id).toBe('gm-2');
  });
  it('falls back to the least recently sent card', () => {
    const id = selectCard({
      ...base, categories: ['good-morning'],
      history: [{ card_id: 'gm-1', sent_at: '2026-11-20T00:00:00Z' }, { card_id: 'gm-2', sent_at: '2026-11-28T00:00:00Z' }],
    });
    expect(id).toBe('gm-1');
  });
  it('weekday cards only on their weekday', () => {
    expect(selectCard({ ...base, categories: ['weekday'], localWeekday: 1 })).toBe('mon');
    expect(selectCard({ ...base, categories: ['weekday'], localWeekday: 2 })).not.toBe('mon');
  });
  it('fixed mode repeats the chosen card', () => {
    expect(selectCard({ ...base, categories: ['random'], cardMode: 'fixed', fixedCardId: 'h-1' })).toBe('h-1');
  });
  it('sends festival cards only to people who picked that festival', () => {
    const withFest = [...cards, { id: 'diwali-001', category: 'diwali', occasion: 'diwali', languages: ['ko', 'hi'] }];
    for (let seed = 0; seed < 40; seed++) expect(selectCard({ ...base, cards: withFest, seed, categories: ['random'] })).not.toBe('diwali-001');
    expect(selectCard({ ...base, cards: withFest, language: 'hi', categories: ['diwali'] })).toBe('diwali-001');
  });
});
