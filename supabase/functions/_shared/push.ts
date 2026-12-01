// Web Push (VAPID). Sends only to subscriptions the member created by allowing notifications.
import webpush from 'npm:web-push@3.6.7';
import { env } from './env.ts';

let ready = false;
export const pushConfigured = () => !!(env('VAPID_PUBLIC_KEY') && env('VAPID_PRIVATE_KEY'));

export async function sendPush(subscription: unknown, payload: { title: string; body: string; url: string; image?: string }) {
  if (!pushConfigured()) return { ok: false as const, error: 'push not configured', retryable: false, gone: false };
  if (!ready) {
    webpush.setVapidDetails(env('VAPID_SUBJECT', 'mailto:goldriver365@gmail.com')!, env('VAPID_PUBLIC_KEY')!, env('VAPID_PRIVATE_KEY')!);
    ready = true;
  }
  try {
    const r = await webpush.sendNotification(subscription as webpush.PushSubscription, JSON.stringify(payload), { TTL: 6 * 3600 });
    return { ok: true as const, id: String(r.statusCode) };
  } catch (e) {
    const code = (e as { statusCode?: number }).statusCode ?? 0;
    return { ok: false as const, error: `push ${code}`, retryable: code === 429 || code >= 500, gone: code === 404 || code === 410 };
  }
}
