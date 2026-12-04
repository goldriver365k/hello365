/**
 * naver-auth — "네이버로 계속하기". Supabase Auth has no built-in Naver provider, so:
 *   1. The browser sends the member to Naver's official login (client id is public) with a random `state`.
 *   2. Naver returns to https://hellocard365.com/auth/naver?code&state; the page checks `state` and POSTs here.
 *   3. This function exchanges the code with Naver (client secret stays in Edge Function secrets),
 *      reads the verified email, finds or creates the Supabase user, and returns a one-time login token hash.
 *   4. The browser calls supabase.auth.verifyOtp({ token_hash, type: 'magiclink' }) — no email is sent.
 * GET returns whether Naver login is configured, so the button appears only after setup.
 * Secrets: NAVER_CLIENT_ID, NAVER_CLIENT_SECRET (Naver Developers → 애플리케이션).
 */
import { adminClient, cors, env, json } from '../_shared/env.ts';

type Consent = { terms?: boolean; privacy?: boolean; marketing?: boolean; language?: string; country?: string; timezone?: string };

Deno.serve(async (req) => {
  if (req.method === 'OPTIONS') return new Response('ok', { headers: cors });
  const clientId = env('NAVER_CLIENT_ID');
  const clientSecret = env('NAVER_CLIENT_SECRET');
  if (req.method === 'GET') return json({ enabled: Boolean(clientId && clientSecret), clientId: clientId ?? null });
  if (req.method !== 'POST') return json({ error: 'method' }, 405);
  if (!clientId || !clientSecret) return json({ error: 'not_configured' }, 503);

  let body: { code?: string; state?: string; consent?: Consent };
  try { body = await req.json(); } catch { return json({ error: 'bad_request' }, 400); }
  const code = String(body.code ?? '').slice(0, 512);
  const state = String(body.state ?? '').slice(0, 128);
  if (!code || !state) return json({ error: 'bad_request' }, 400);

  // 1) code → access token (Naver Login API)
  const tokenUrl = new URL('https://nid.naver.com/oauth2.0/token');
  tokenUrl.search = new URLSearchParams({ grant_type: 'authorization_code', client_id: clientId, client_secret: clientSecret, code, state }).toString();
  const tok = await fetch(tokenUrl, { method: 'POST' }).then((r) => r.json()).catch(() => null) as { access_token?: string; error?: string } | null;
  if (!tok?.access_token) return json({ error: 'naver_token', detail: tok?.error ?? 'unknown' }, 401);

  // 2) profile (email must be agreed on Naver's consent screen)
  const me = await fetch('https://openapi.naver.com/v1/nid/me', { headers: { Authorization: `Bearer ${tok.access_token}` } })
    .then((r) => r.json()).catch(() => null) as { resultcode?: string; response?: { email?: string; name?: string; nickname?: string } } | null;
  const email = me?.response?.email?.trim().toLowerCase();
  if (me?.resultcode !== '00' || !email) return json({ error: 'no_email' }, 400);
  const name = (me.response?.nickname || me.response?.name || '').slice(0, 40);

  // 3) find or create the member (same email as an email/password account → same account)
  const db = adminClient();
  const c = body.consent ?? {};
  const { error: createErr } = await db.auth.admin.createUser({
    email,
    email_confirm: true,
    user_metadata: {
      display_name: name, language: String(c.language ?? 'ko').slice(0, 5), country: String(c.country ?? '').slice(0, 2).toUpperCase(),
      timezone: String(c.timezone ?? 'Asia/Seoul').slice(0, 64), agreed_terms: c.terms === true, agreed_privacy: c.privacy === true,
      marketing_opt_in: c.marketing === true, provider: 'naver',
    },
  });
  if (createErr && !/already|exists|registered/i.test(createErr.message)) return json({ error: 'create_user', detail: createErr.message }, 500);

  // 4) one-time login token (generateLink does not send any email)
  const { data, error } = await db.auth.admin.generateLink({ type: 'magiclink', email });
  const tokenHash = data?.properties?.hashed_token;
  if (error || !tokenHash) return json({ error: 'link', detail: error?.message }, 500);
  return json({ token_hash: tokenHash });
});
