// Telegram Bot API (official). Only chats that started the HelloCard365 bot themselves are messaged.
import { env } from './env.ts';

export const telegramConfigured = () => !!env('TELEGRAM_BOT_TOKEN');
const api = (method: string) => `https://api.telegram.org/bot${env('TELEGRAM_BOT_TOKEN')}/${method}`;

export async function tgCall(method: string, body: Record<string, unknown>) {
  const res = await fetch(api(method), { method: 'POST', headers: { 'Content-Type': 'application/json' }, body: JSON.stringify(body) });
  const data = await res.json().catch(() => ({}));
  return { ok: res.ok && data.ok, status: res.status, data };
}

export async function sendTelegramCard(o: { chatId: string | number; imageUrl: string | null; caption: string; buttons: { text: string; url: string }[] }) {
  if (!telegramConfigured()) return { ok: false as const, error: 'telegram not configured', retryable: false };
  const reply_markup = { inline_keyboard: o.buttons.map((b) => [{ text: b.text, url: b.url }]) };
  // With a finished card image: a photo message. Without one: a text message whose buttons open the card on the site.
  const r = o.imageUrl
    ? await tgCall('sendPhoto', { chat_id: o.chatId, photo: o.imageUrl, caption: o.caption.slice(0, 1000), reply_markup })
    : await tgCall('sendMessage', { chat_id: o.chatId, text: o.caption.slice(0, 4000), reply_markup, link_preview_options: { is_disabled: true } });
  if (r.ok) return { ok: true as const, id: String(r.data.result?.message_id ?? '') };
  // 403 = user blocked the bot → final (treated as opt-out)
  return { ok: false as const, error: `telegram ${r.status}: ${JSON.stringify(r.data).slice(0, 200)}`, retryable: r.status === 429 || r.status >= 500, blocked: r.status === 403 };
}
