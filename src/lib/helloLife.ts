/**
 * HelloLife365 member list (the same list as the sign-up box on hellolife365.com's front page).
 * One shared list for both sites: name + email or phone, no password. HelloLife365's own Supabase project
 * (Seoul) lets anyone ADD a row and nobody READ the list with this key (RLS: insert-only for anon), so the
 * publishable key below is a public value — the same one hellolife365.com ships in assets/join-config.js.
 */
const HL_URL = 'https://uffrpnqfmecwzwuauktn.supabase.co';
const HL_KEY = 'sb_publishable_2kcT5KK3T6lriBImLkpMLw_HdzzJvM3';
export const HELLOLIFE_HOME = 'https://hellolife365.com/';
export const HELLOLIFE_PRIVACY = 'https://hellolife365.com/privacy/';

/** Where the sign-up came from (HelloLife365's `signups.source`). */
export type HelloLifeSource = 'hellocard365' | 'hellocard365-account';

// The visitor's country calling code, guessed from the device time zone, then the browser language region
// (no outside service), else Korea — the same rule as hellolife365.com.
const TZ: Record<string, string> = {
  'Asia/Seoul': '82', 'Asia/Tokyo': '81', 'Asia/Shanghai': '86', 'Asia/Chongqing': '86', 'Asia/Taipei': '886', 'Asia/Hong_Kong': '852',
  'Asia/Ho_Chi_Minh': '84', 'Asia/Saigon': '84', 'Asia/Bangkok': '66', 'Asia/Jakarta': '62', 'Asia/Makassar': '62', 'Asia/Jayapura': '62',
  'Asia/Kuala_Lumpur': '60', 'Asia/Manila': '63', 'Asia/Singapore': '65', 'Asia/Kolkata': '91', 'Asia/Calcutta': '91', 'Asia/Dhaka': '880',
  'Australia/Sydney': '61', 'Australia/Melbourne': '61', 'Australia/Brisbane': '61', 'Australia/Perth': '61', 'Australia/Adelaide': '61',
  'Australia/Darwin': '61', 'Australia/Hobart': '61', 'Pacific/Auckland': '64', 'Europe/London': '44', 'Europe/Berlin': '49', 'Europe/Paris': '33',
  'Europe/Madrid': '34', 'Europe/Rome': '39', 'Europe/Lisbon': '351', 'Europe/Moscow': '7', 'Europe/Istanbul': '90', 'Asia/Riyadh': '966',
  'Asia/Dubai': '971', 'Africa/Cairo': '20', 'America/Sao_Paulo': '55', 'America/Mexico_City': '52',
};
const RG: Record<string, string> = {
  KR: '82', JP: '81', CN: '86', TW: '886', HK: '852', VN: '84', TH: '66', ID: '62', MY: '60', PH: '63', SG: '65', IN: '91', BD: '880',
  AU: '61', NZ: '64', GB: '44', DE: '49', FR: '33', ES: '34', IT: '39', PT: '351', RU: '7', TR: '90', SA: '966', AE: '971', EG: '20',
  BR: '55', MX: '52', US: '1', CA: '1',
};
export function dialCode(): string {
  try {
    const z = Intl.DateTimeFormat().resolvedOptions().timeZone || '';
    if (TZ[z]) return TZ[z];
    if (/^America\/(New_York|Chicago|Denver|Los_Angeles|Phoenix|Anchorage|Detroit|Toronto|Vancouver|Edmonton|Halifax)|^Pacific\/Honolulu/.test(z)) return '1';
  } catch { /* ignore */ }
  for (const l of navigator.languages ?? [navigator.language ?? '']) {
    const m = /[-_]([A-Za-z]{2})$/.exec(l);
    if (m && RG[m[1].toUpperCase()]) return RG[m[1].toUpperCase()];
  }
  return '82';
}

/** Email → lower case; phone → +<country code><digits>. null when it is neither. */
export function parseContact(v: string, code = dialCode()): { email: string } | { phone: string } | null {
  v = v.trim();
  if (v.indexOf('@') > 0) return /^[^\s@]+@[^\s@]+\.[^\s@]{2,}$/.test(v) && v.length <= 80 ? { email: v.toLowerCase() } : null;
  if (!/^[+\d\s\-().]+$/.test(v)) return null;
  let d = v.replace(/\D/g, '');
  if (v.charAt(0) === '+') d = d.replace(/^00/, '');
  else { if (code !== '39') d = d.replace(/^0/, ''); d = code + d; }
  return /^\d{9,15}$/.test(d) ? { phone: `+${d}` } : null;
}

// HelloLife365 names its two Chinese languages zhs / zht.
const HL_LANG: Record<string, string> = { zh: 'zhs', tw: 'zht' };

export type JoinResult = 'ok' | 'dup' | 'fail' | 'net';

/** Adds one person to the HelloLife365 member list. A second sign-up with the same email/phone is 'dup'. */
export async function joinHelloLife(p: { name: string; email?: string | null; phone?: string | null; lang: string; source: HelloLifeSource }): Promise<JoinResult> {
  const name = p.name.trim().slice(0, 40);
  if (!name || (!p.email && !p.phone)) return 'fail';
  try {
    const r = await fetch(`${HL_URL}/rest/v1/signups`, {
      method: 'POST',
      headers: { 'Content-Type': 'application/json', apikey: HL_KEY, Prefer: 'return=minimal' },
      body: JSON.stringify({ name, email: p.email ?? null, phone: p.phone ?? null, lang: HL_LANG[p.lang] ?? p.lang, source: p.source }),
    });
    return r.ok ? 'ok' : r.status === 409 ? 'dup' : 'fail';
  } catch {
    return 'net';
  }
}

// Remembered in this browser so the box shows "already joined" (like hellolife365.com's hl_joined).
const JOINED = 'hc365.hellolife-joined';
export function joinedName(): string | null { try { return localStorage.getItem(JOINED); } catch { return null; } }
export function rememberJoined(name: string) { try { localStorage.setItem(JOINED, name); } catch { /* private mode */ } }

/**
 * A HelloCard365 account created a moment ago (email, Google, Kakao or Naver) is added to the HelloLife365
 * list once — the sign-up screen says so. Accounts older than 30 minutes (members from before) are not added.
 */
export async function linkNewAccount(user: { id: string; email?: string | null; created_at: string; user_metadata?: Record<string, unknown> }, displayName: string | null, lang: string) {
  if (!user.email || Date.now() - new Date(user.created_at).getTime() > 30 * 60_000) return;
  const key = `hc365.hellolife-linked.${user.id}`;
  try { if (localStorage.getItem(key)) return; } catch { /* private mode: HelloLife365 turns a repeat into 'dup' */ }
  const meta = user.user_metadata ?? {};
  const name = [displayName, meta.display_name, meta.full_name, meta.name, user.email.split('@')[0]].find((v) => typeof v === 'string' && v.trim()) as string;
  const r = await joinHelloLife({ name, email: user.email.toLowerCase(), lang, source: 'hellocard365-account' });
  if (r === 'ok' || r === 'dup') { try { localStorage.setItem(key, '1'); } catch { /* ignore */ } rememberJoined(name); }
}
