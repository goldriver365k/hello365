import type { SupabaseClient } from '@supabase/supabase-js';

const url = import.meta.env.VITE_SUPABASE_URL as string | undefined;
const anonKey = import.meta.env.VITE_SUPABASE_ANON_KEY as string | undefined;

/** Public Supabase settings, without loading the Supabase library (it stays out of the first download). */
export const isSupabaseConfigured = !!(url && anonKey);
export const functionsUrl = url ? `${url}/functions/v1` : null;

/** The shared Supabase client, loaded on first use; null when Supabase is not configured. */
export const getSupabase = (): Promise<SupabaseClient | null> =>
  isSupabaseConfigured ? import('./supabase').then((m) => m.supabase) : Promise.resolve(null);

// Lets the auth provider hear about the client as soon as any page loads it (e.g. the login page).
const loadedListeners = new Set<(c: SupabaseClient) => void>();
let loadedClient: SupabaseClient | null = null;
export function whenSupabaseLoaded(cb: (c: SupabaseClient) => void): () => void {
  if (loadedClient) cb(loadedClient);
  else loadedListeners.add(cb);
  return () => { loadedListeners.delete(cb); };
}
/** Called once by ./supabase when the client is created. */
export function announceSupabase(c: SupabaseClient) {
  loadedClient = c;
  loadedListeners.forEach((cb) => cb(c));
  loadedListeners.clear();
}

/**
 * True when this browser may hold a member session (Supabase keeps it in localStorage as sb-<project>-auth-token)
 * or is coming back from a sign-in link. Guests never need the Supabase library for the public pages.
 */
export function mayHaveSession(): boolean {
  if (typeof window === 'undefined') return false;
  try {
    for (let i = 0; i < localStorage.length; i++) { const k = localStorage.key(i); if (k?.startsWith('sb-') && k.endsWith('-auth-token')) return true; }
  } catch { /* storage blocked */ }
  return /[?#&](code|access_token|token_hash|error_description)=/.test(window.location.search + window.location.hash);
}

const restHeaders = () => ({ apikey: anonKey!, Authorization: `Bearer ${anonKey}` });
/** Anonymous read from the public REST API (same anon key and row-level security as the Supabase client). */
export async function restGet<T>(path: string): Promise<T> {
  if (!isSupabaseConfigured) throw new Error('supabase not configured');
  const r = await fetch(`${url}/rest/v1/${path}`, { headers: restHeaders() });
  if (!r.ok) throw new Error(`rest ${r.status}`);
  return r.json() as Promise<T>;
}
/** Anonymous call of a public database function. */
export async function restRpc(fn: string, args: Record<string, unknown>): Promise<void> {
  if (!isSupabaseConfigured) return;
  await fetch(`${url}/rest/v1/rpc/${fn}`, { method: 'POST', headers: { ...restHeaders(), 'Content-Type': 'application/json' }, body: JSON.stringify(args), keepalive: true });
}
