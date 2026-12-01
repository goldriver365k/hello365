/**
 * recipient-consent — public endpoint used by /:lang/consent/:token (no login).
 * GET  ?token=…            → { sender, status }   (reveals only the sender's display name)
 * POST { token, decision } → grant | decline. Declining/revoking stops all scheduled sends to that recipient.
 */
import { adminClient, cors, json, sha256Hex } from '../_shared/env.ts';

const db = adminClient();
const UUID = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i;

Deno.serve(async (req) => {
  if (req.method === 'OPTIONS') return new Response('ok', { headers: cors });
  const url = new URL(req.url);
  const body = req.method === 'POST' ? await req.json().catch(() => ({})) : {};
  const token = (url.searchParams.get('token') ?? body.token ?? '') as string;
  if (!UUID.test(token)) return json({ error: 'invalid' }, 400);

  const { data: r } = await db.from('recipients').select('id, user_id, consent_status').eq('consent_token', token).maybeSingle();
  if (!r) return json({ error: 'not found' }, 404);

  if (req.method === 'GET') {
    const { data: p } = await db.from('profiles').select('display_name').eq('id', r.user_id).maybeSingle();
    return json({ sender: p?.display_name || 'HelloCard365', status: r.consent_status });
  }
  if (req.method !== 'POST') return json({ error: 'method' }, 405);

  const decision = body.decision === 'grant' ? 'granted' : body.decision === 'decline' ? (r.consent_status === 'granted' ? 'revoked' : 'declined') : null;
  if (!decision) return json({ error: 'invalid decision' }, 400);

  await db.from('recipients').update({ consent_status: decision, consent_updated_at: new Date().toISOString() }).eq('id', r.id);
  await db.from('recipient_consents').insert({
    recipient_id: r.id, status: decision, method: 'link',
    ip_hash: await sha256Hex(req.headers.get('x-forwarded-for') ?? ''), user_agent: (req.headers.get('user-agent') ?? '').slice(0, 200),
  });
  if (decision !== 'granted') {
    await db.from('sending_schedules').update({ status: 'paused' }).eq('recipient_id', r.id).eq('status', 'active');
    await db.from('delivery_queue').update({ status: 'skipped', last_error: 'recipient opted out' }).eq('recipient_id', r.id).eq('status', 'pending');
  }
  return json({ ok: true, status: decision });
});
