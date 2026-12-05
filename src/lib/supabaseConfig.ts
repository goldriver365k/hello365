import type { SupabaseClient } from '@supabase/supabase-js';

const url = import.meta.env.VITE_SUPABASE_URL as string | undefined;
const anonKey = import.meta.env.VITE_SUPABASE_ANON_KEY as string | undefined;

/** Public Supabase settings, without loading the Supabase library (it stays out of the first download). */
export const isSupabaseConfigured = !!(url && anonKey);
export const functionsUrl = url ? `${url}/functions/v1` : null;

/** The shared Supabase client, loaded on first use; null when Supabase is not configured. */
export const getSupabase = (): Promise<SupabaseClient | null> =>
  isSupabaseConfigured ? import('./supabase').then((m) => m.supabase) : Promise.resolve(null);
