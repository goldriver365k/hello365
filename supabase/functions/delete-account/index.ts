/**
 * delete-account — the signed-in member deletes their account and personal data (제20장, 제26장).
 * Deleting auth.users cascades to profiles, recipients, schedules, favorites, history, etc.
 * Payment records keep amounts only (user_id set null) as required for accounting.
 */
import { createClient } from 'npm:@supabase/supabase-js@2.46.1';
import { adminClient, cors, env, json } from '../_shared/env.ts';

Deno.serve(async (req) => {
  if (req.method === 'OPTIONS') return new Response('ok', { headers: cors });
  if (req.method !== 'POST') return json({ error: 'method' }, 405);
  const jwt = req.headers.get('Authorization')?.replace('Bearer ', '');
  if (!jwt) return json({ error: 'unauthorized' }, 401);
  const userClient = createClient(env('SUPABASE_URL')!, env('SUPABASE_ANON_KEY')!, { global: { headers: { Authorization: `Bearer ${jwt}` } } });
  const { data: { user } } = await userClient.auth.getUser();
  if (!user) return json({ error: 'unauthorized' }, 401);

  const db = adminClient();
  const { data: m } = await db.from('memberships').select('plan_id, status').eq('user_id', user.id).maybeSingle();
  if (m && m.plan_id !== 'free' && m.status === 'active') {
    // TODO(payment provider): cancel the provider subscription here before deleting.
    console.warn('deleting user with active paid membership', user.id);
  }
  await db.from('admin_logs').insert({ admin_id: null, action: 'self-delete account', target: user.id });
  const { error } = await db.auth.admin.deleteUser(user.id);
  if (error) return json({ error: error.message }, 500);
  return json({ ok: true });
});
