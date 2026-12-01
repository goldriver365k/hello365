// Server-only configuration. Secrets come from `supabase secrets set ...` — never from the repo.
import { createClient } from 'npm:@supabase/supabase-js@2.46.1';

export const env = (k: string, fallback?: string) => Deno.env.get(k) ?? fallback;
export const SITE_URL = (env('SITE_URL', 'https://hellocard365.com') as string).replace(/\/$/, '');
export const SUPABASE_URL = env('SUPABASE_URL') as string;

export function adminClient() {
  return createClient(SUPABASE_URL, env('SUPABASE_SERVICE_ROLE_KEY') as string, { auth: { persistSession: false } });
}

export const cors = {
  'Access-Control-Allow-Origin': env('ALLOWED_ORIGIN', SITE_URL) as string,
  'Access-Control-Allow-Headers': 'authorization, content-type, x-client-info, apikey',
  'Access-Control-Allow-Methods': 'GET, POST, OPTIONS',
};
export const json = (body: unknown, status = 200) =>
  new Response(JSON.stringify(body), { status, headers: { ...cors, 'Content-Type': 'application/json' } });

export async function sha256Hex(s: string) {
  const buf = await crypto.subtle.digest('SHA-256', new TextEncoder().encode(s));
  return [...new Uint8Array(buf)].map((b) => b.toString(16).padStart(2, '0')).join('');
}
export const escapeHtml = (s: string) =>
  s.replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/>/g, '&gt;').replace(/"/g, '&quot;').replace(/'/g, '&#39;');
