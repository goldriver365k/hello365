import { createClient, type SupabaseClient } from '@supabase/supabase-js';
import { announceSupabase } from './supabaseConfig';

const url = import.meta.env.VITE_SUPABASE_URL as string | undefined;
const anonKey = import.meta.env.VITE_SUPABASE_ANON_KEY as string | undefined;

/**
 * Supabase client — null until VITE_SUPABASE_URL / VITE_SUPABASE_ANON_KEY are configured.
 * Only the public anon key is ever used in the browser. The service-role key lives in Edge Functions only.
 */
export const supabase: SupabaseClient | null = url && anonKey ? createClient(url, anonKey) : null;
export { isSupabaseConfigured, functionsUrl } from './supabaseConfig';
if (supabase) announceSupabase(supabase);
