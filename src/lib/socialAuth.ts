import { useEffect, useState } from 'react';
import { functionsUrl, getSupabase } from './supabaseConfig';
import type { Lang } from './types';

/**
 * Social sign-in (Google via Supabase Auth, Naver via the naver-auth Edge Function).
 * Buttons appear only when the provider is actually configured on the server, so nothing
 * half-finished is ever shown: Google ↔ Supabase /auth/v1/settings, Naver ↔ naver-auth GET.
 */
export type SocialProvider = 'google' | 'kakao' | 'naver';
export type PendingConsent = { terms: boolean; privacy: boolean; marketing: boolean; language: Lang; country: string; timezone: string; name?: string };

const PENDING = 'hc365-pending-consent';
const NAVER_STATE = 'hc365-naver-state';
export const NAVER_CALLBACK = '/auth/naver';

let cache: Promise<{ providers: SocialProvider[]; naverClientId: string | null }> | null = null;

function loadProviders() {
  const url = import.meta.env.VITE_SUPABASE_URL as string | undefined;
  const key = import.meta.env.VITE_SUPABASE_ANON_KEY as string | undefined;
  if (!url || !key || !functionsUrl) return Promise.resolve({ providers: [] as SocialProvider[], naverClientId: null });
  const auth = fetch(`${url}/auth/v1/settings`, { headers: { apikey: key } }).then((r) => r.json()).catch(() => ({})) as Promise<{ external?: Record<string, boolean> }>;
  const naver = fetch(`${functionsUrl}/naver-auth`).then((r) => (r.ok ? r.json() : {})).catch(() => ({})) as Promise<{ enabled?: boolean; clientId?: string | null }>;
  return Promise.all([auth, naver]).then(([a, n]) => {
    const providers: SocialProvider[] = [];
    if (a.external?.google) providers.push('google');
    if (n.enabled && n.clientId) providers.push('naver');
    if (a.external?.kakao) providers.push('kakao');
    return { providers, naverClientId: n.enabled ? n.clientId ?? null : null };
  });
}

export function useSocialProviders() {
  const [state, setState] = useState<{ providers: SocialProvider[]; naverClientId: string | null }>({ providers: [], naverClientId: null });
  useEffect(() => {
    let alive = true;
    cache ??= loadProviders();
    void cache.then((v) => { if (alive) setState(v); });
    return () => { alive = false; };
  }, []);
  return state;
}

function save(key: string, value: unknown) { try { localStorage.setItem(key, JSON.stringify(value)); } catch { /* private mode */ } }
function take<T>(key: string): T | null {
  try { const v = localStorage.getItem(key); localStorage.removeItem(key); return v ? (JSON.parse(v) as T) : null; } catch { return null; }
}
export const takePendingConsent = () => take<PendingConsent & { at: number }>(PENDING);

export async function startSocial(provider: SocialProvider, consent: PendingConsent, naverClientId: string | null) {
  save(PENDING, { ...consent, at: Date.now() });
  const back = `${window.location.origin}/${consent.language}/my/`;
  if (provider === 'naver') {
    if (!naverClientId) return;
    const state = crypto.getRandomValues(new Uint32Array(4)).join('');
    save(NAVER_STATE, state);
    const u = new URL('https://nid.naver.com/oauth2.0/authorize');
    u.search = new URLSearchParams({ response_type: 'code', client_id: naverClientId, redirect_uri: `${window.location.origin}${NAVER_CALLBACK}`, state }).toString();
    window.location.assign(u.toString());
    return;
  }
  await (await getSupabase())?.auth.signInWithOAuth({ provider, options: { redirectTo: back } });
}

/** Naver returned to /auth/naver?code&state — finish on the server and open a Supabase session. */
export async function finishNaver(code: string, state: string): Promise<{ ok: true; lang: Lang } | { ok: false; reason: 'state' | 'no_email' | 'fail'; lang: Lang }> {
  const expected = take<string>(NAVER_STATE);
  const consent = take<PendingConsent & { at: number }>(PENDING);
  const lang = (consent?.language ?? 'ko') as Lang;
  const supabase = await getSupabase();
  if (!expected || expected !== state || !supabase || !functionsUrl) return { ok: false, reason: 'state', lang };
  const res = await fetch(`${functionsUrl}/naver-auth`, {
    method: 'POST', headers: { 'Content-Type': 'application/json' }, body: JSON.stringify({ code, state, consent }),
  }).catch(() => null);
  const body = (await res?.json().catch(() => null)) as { token_hash?: string; error?: string } | null;
  if (!res?.ok || !body?.token_hash) return { ok: false, reason: body?.error === 'no_email' ? 'no_email' : 'fail', lang };
  const { error } = await supabase.auth.verifyOtp({ token_hash: body.token_hash, type: 'magiclink' });
  return error ? { ok: false, reason: 'fail', lang } : { ok: true, lang };
}
