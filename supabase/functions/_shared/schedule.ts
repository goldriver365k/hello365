/**
 * Pure scheduling logic shared by the Edge Functions (Deno) and unit tests (Vitest / Node).
 * No runtime-specific APIs — only Intl, so DST-aware IANA time zones work in both.
 */
export type Frequency = 'custom_days' | 'weekly' | 'once' | 'monthly' | 'yearly';

export interface ScheduleRule {
  frequency: Frequency;
  days_of_week: number[]; // 0=Sun..6=Sat (custom_days / weekly)
  send_time: string; // "HH:MM" or "HH:MM:SS" local wall-clock time
  timezone: string; // IANA, e.g. "Asia/Seoul"
  once_date?: string | null; // YYYY-MM-DD (once / yearly)
  day_of_month?: number | null; // monthly
}

interface Parts { y: number; m: number; d: number; hh: number; mm: number; ss: number; wd: number }
const fmtCache = new Map<string, Intl.DateTimeFormat>();
function fmt(tz: string) {
  let f = fmtCache.get(tz);
  if (!f) {
    f = new Intl.DateTimeFormat('en-US', {
      timeZone: tz, hourCycle: 'h23', year: 'numeric', month: '2-digit', day: '2-digit',
      hour: '2-digit', minute: '2-digit', second: '2-digit', weekday: 'short',
    });
    fmtCache.set(tz, f);
  }
  return f;
}
const WD: Record<string, number> = { Sun: 0, Mon: 1, Tue: 2, Wed: 3, Thu: 4, Fri: 5, Sat: 6 };

export function isValidTimeZone(tz: string) {
  try { fmt(tz); return true; } catch { return false; }
}

/** Wall-clock parts of an instant in a time zone. */
export function zonedParts(date: Date, tz: string): Parts {
  const p = Object.fromEntries(fmt(tz).formatToParts(date).map((x) => [x.type, x.value]));
  return { y: +p.year, m: +p.month, d: +p.day, hh: +p.hour % 24, mm: +p.minute, ss: +p.second, wd: WD[p.weekday] };
}

function offsetMs(instant: number, tz: string) {
  const p = zonedParts(new Date(instant), tz);
  return Date.UTC(p.y, p.m - 1, p.d, p.hh, p.mm, p.ss) - Math.floor(instant / 1000) * 1000;
}

/**
 * Converts a local wall-clock time in `tz` to a UTC Date (DST-aware).
 * Times inside a spring-forward gap resolve to the instant just after the gap.
 */
export function zonedTimeToUtc(y: number, m: number, d: number, hh: number, mm: number, tz: string): Date {
  const guess = Date.UTC(y, m - 1, d, hh, mm);
  const a = guess - offsetMs(guess, tz);
  const b = guess - offsetMs(a, tz);
  const ok = (u: number) => { const p = zonedParts(new Date(u), tz); return p.d === d && p.hh === hh && p.mm === mm; };
  if (ok(b)) return new Date(b);
  if (ok(a)) return new Date(a);
  return new Date(Math.max(a, b)); // nonexistent local time (DST gap)
}

export const daysInMonth = (y: number, m: number) => new Date(Date.UTC(y, m, 0)).getUTCDate();
export const isLeap = (y: number) => (y % 4 === 0 && y % 100 !== 0) || y % 400 === 0;

/** Whether the local calendar date matches the rule. */
export function matchesDate(rule: ScheduleRule, y: number, m: number, d: number, wd: number): boolean {
  switch (rule.frequency) {
    case 'custom_days':
    case 'weekly':
      return rule.days_of_week.includes(wd);
    case 'once': {
      if (!rule.once_date) return false;
      const [oy, om, od] = rule.once_date.split('-').map(Number);
      return oy === y && om === m && od === d;
    }
    case 'monthly': {
      const want = rule.day_of_month ?? 1;
      return d === Math.min(want, daysInMonth(y, m)); // 31st → last day in short months
    }
    case 'yearly': {
      if (!rule.once_date) return false;
      const [, om, od] = rule.once_date.split('-').map(Number);
      // Feb 29 birthdays are celebrated on Feb 28 in non-leap years.
      if (om === 2 && od === 29 && !isLeap(y)) return m === 2 && d === 28;
      return om === m && od === d;
    }
  }
}

/** Next send instant strictly after `after`, or null if the rule will never fire again. */
export function computeNextRun(rule: ScheduleRule, after: Date): Date | null {
  if (!isValidTimeZone(rule.timezone)) throw new Error(`invalid timezone ${rule.timezone}`);
  const [hh, mm] = rule.send_time.split(':').map(Number);
  const start = zonedParts(after, rule.timezone);
  let cursor = Date.UTC(start.y, start.m - 1, start.d);
  for (let i = 0; i < 400; i++, cursor += 86400000) {
    const c = new Date(cursor);
    const y = c.getUTCFullYear(), m = c.getUTCMonth() + 1, d = c.getUTCDate(), wd = c.getUTCDay();
    if (!matchesDate(rule, y, m, d, wd)) continue;
    const at = zonedTimeToUtc(y, m, d, hh, mm, rule.timezone);
    if (at.getTime() > after.getTime()) return at;
  }
  return null;
}

/** Idempotency key: one delivery per schedule per scheduled instant (prevents duplicate sends). */
export function deliveryKey(scheduleId: string, scheduledFor: Date) {
  return `${scheduleId}:${scheduledFor.toISOString()}`;
}
