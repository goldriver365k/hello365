/**
 * payment-webhook — the ONLY place that grants paid membership (제19장).
 * The payment provider is not chosen yet, so this function:
 *  - refuses everything unless PAYMENT_PROVIDER and PAYMENT_WEBHOOK_SECRET are set,
 *  - verifies an HMAC-SHA256 signature of the raw body (header `x-signature`, hex) in constant time,
 *  - stores every event idempotently in webhook_events,
 *  - applies a NORMALIZED event shape. When a provider is chosen (e.g. Stripe, PortOne, Toss Payments, Paddle),
 *    replace verifySignature() and normalize() with that provider's official verification and payload mapping.
 * Payments stay in test mode (is_test = true) until system_settings.payments_live = true.
 * FREE SERVICE PHASE: paid subscriptions are DISABLED. This function refuses all requests unless
 * system_settings.features.payments = true (admin-approved), and the DB trigger memberships_block_paid
 * independently rejects any paid plan while features.paid_subscriptions = false.
 */
import { adminClient, env, json } from '../_shared/env.ts';

interface NormalizedEvent {
  id: string;
  type: 'subscription.activated' | 'subscription.renewed' | 'subscription.canceled' | 'subscription.expired' | 'payment.failed' | 'payment.refunded';
  user_id: string;
  plan_id?: 'personal' | 'family' | 'premium';
  billing_cycle?: 'monthly' | 'yearly';
  current_period_end?: string;
  amount?: number;
  currency?: string;
  payment_id?: string;
  subscription_id?: string;
}

async function verifySignature(raw: string, signature: string | null, secret: string) {
  if (!signature) return false;
  const key = await crypto.subtle.importKey('raw', new TextEncoder().encode(secret), { name: 'HMAC', hash: 'SHA-256' }, false, ['sign']);
  const mac = new Uint8Array(await crypto.subtle.sign('HMAC', key, new TextEncoder().encode(raw)));
  const expected = [...mac].map((b) => b.toString(16).padStart(2, '0')).join('');
  if (expected.length !== signature.length) return false;
  let diff = 0;
  for (let i = 0; i < expected.length; i++) diff |= expected.charCodeAt(i) ^ signature.charCodeAt(i);
  return diff === 0;
}
const normalize = (payload: unknown) => payload as NormalizedEvent;

Deno.serve(async (req) => {
  const provider = env('PAYMENT_PROVIDER');
  const secret = env('PAYMENT_WEBHOOK_SECRET');
  if (!provider || !secret) return json({ error: 'payments not configured' }, 503);
  if (req.method !== 'POST') return json({ error: 'method' }, 405);
  const { data: features } = await adminClient().from('system_settings').select('value').eq('key', 'features').maybeSingle();
  if (features?.value?.payments !== true) return json({ error: 'payments disabled' }, 503);

  const raw = await req.text();
  const valid = await verifySignature(raw, req.headers.get('x-signature'), secret);
  const db = adminClient();
  let payload: unknown;
  try { payload = JSON.parse(raw); } catch { return json({ error: 'bad json' }, 400); }
  const ev = normalize(payload);
  const source = `payment:${provider}`;

  const { error: dupErr } = await db.from('webhook_events').insert({ source, event_id: String(ev?.id ?? crypto.randomUUID()), event_type: ev?.type, payload, signature_valid: valid });
  if (!valid) return json({ error: 'invalid signature' }, 401);
  if (dupErr?.code === '23505') return json({ ok: true, duplicate: true });

  const { data: live } = await db.from('system_settings').select('value').eq('key', 'payments_live').maybeSingle();
  const isTest = live?.value !== true;
  try {
    switch (ev.type) {
      case 'subscription.activated':
      case 'subscription.renewed':
        await db.from('memberships').upsert({
          user_id: ev.user_id, plan_id: ev.plan_id, status: 'active', billing_cycle: ev.billing_cycle ?? 'monthly',
          current_period_end: ev.current_period_end, cancel_at_period_end: false, provider, provider_subscription_id: ev.subscription_id,
        });
        if (ev.amount) await db.from('payments').insert({ user_id: ev.user_id, plan_id: ev.plan_id, amount: ev.amount, currency: ev.currency ?? 'KRW', status: 'paid', provider, provider_payment_id: ev.payment_id, is_test: isTest, paid_at: new Date().toISOString() });
        break;
      case 'subscription.canceled':
        await db.from('memberships').update({ cancel_at_period_end: true }).eq('user_id', ev.user_id);
        break;
      case 'subscription.expired':
        await db.from('memberships').update({ status: 'expired', plan_id: 'free' }).eq('user_id', ev.user_id);
        await db.from('sending_schedules').update({ status: 'paused' }).eq('user_id', ev.user_id).eq('status', 'active');
        break;
      case 'payment.failed':
        await db.from('memberships').update({ status: 'past_due' }).eq('user_id', ev.user_id);
        await db.from('payments').insert({ user_id: ev.user_id, plan_id: ev.plan_id, amount: ev.amount ?? 0, currency: ev.currency ?? 'KRW', status: 'failed', provider, provider_payment_id: ev.payment_id, is_test: isTest });
        break;
      case 'payment.refunded':
        await db.from('payments').update({ status: 'refunded' }).eq('provider_payment_id', ev.payment_id);
        break;
    }
    await db.from('webhook_events').update({ processed_at: new Date().toISOString() }).eq('source', source).eq('event_id', String(ev.id));
    return json({ ok: true });
  } catch (e) {
    await db.from('webhook_events').update({ error: (e as Error).message }).eq('source', source).eq('event_id', String(ev.id));
    return json({ error: 'processing failed' }, 500);
  }
});
