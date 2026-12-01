/**
 * telegram-webhook — receives updates from the HelloCard365 bot.
 *  /start u_<link_token>     → links the member's own Telegram for "매일 받아보기"
 *  /start r_<consent_token>  → a recipient agrees to receive cards via Telegram (no account needed)
 *  /stop                     → unsubscribes this chat everywhere
 * Protected by the secret token Telegram sends in X-Telegram-Bot-Api-Secret-Token.
 * Register: https://api.telegram.org/bot<TOKEN>/setWebhook?url=<FUNCTION_URL>&secret_token=<TELEGRAM_WEBHOOK_SECRET>
 */
import { adminClient, env, json } from '../_shared/env.ts';
import { tgCall } from '../_shared/telegram.ts';

const db = adminClient();
const UUID = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i;
const reply = (chat_id: number, text: string) => tgCall('sendMessage', { chat_id, text });

Deno.serve(async (req) => {
  const secret = env('TELEGRAM_WEBHOOK_SECRET');
  if (!secret || req.headers.get('X-Telegram-Bot-Api-Secret-Token') !== secret) return json({ error: 'unauthorized' }, 401);
  const update = await req.json().catch(() => null);
  const msg = update?.message;
  if (!msg?.chat?.id || typeof msg.text !== 'string') return json({ ok: true });
  const chatId: number = msg.chat.id;
  const text = msg.text.trim();

  if (text.startsWith('/start')) {
    const param = text.split(/\s+/)[1] ?? '';
    const [kind, token] = [param.slice(0, 2), param.slice(2)];
    if (kind === 'u_' && UUID.test(token)) {
      const { data } = await db.from('delivery_channels')
        .update({ address: { chat_id: chatId }, verified: true, consented_at: new Date().toISOString() })
        .eq('link_token', token).eq('channel', 'telegram').select('user_id').maybeSingle();
      await reply(chatId, data ? '✅ HelloCard365 매일 받아보기가 Telegram에 연결되었습니다. / Connected! Send /stop to unsubscribe.' : '연결 링크가 만료되었습니다. / Link expired.');
      return json({ ok: true });
    }
    if (kind === 'r_' && UUID.test(token)) {
      const { data: r } = await db.from('recipients').select('id, channel_address').eq('consent_token', token).maybeSingle();
      if (!r) { await reply(chatId, '링크가 올바르지 않습니다. / Invalid link.'); return json({ ok: true }); }
      await db.from('recipients').update({
        channel: 'telegram', channel_address: { ...(r.channel_address ?? {}), telegram_chat_id: chatId },
        consent_status: 'granted', consent_updated_at: new Date().toISOString(),
      }).eq('id', r.id);
      await db.from('recipient_consents').insert({ recipient_id: r.id, status: 'granted', method: 'telegram' });
      await reply(chatId, '✅ 인사카드 수신에 동의하셨습니다. 그만 받으려면 /stop 을 보내세요. / You will receive greeting cards. Send /stop anytime.');
      return json({ ok: true });
    }
    await reply(chatId, 'HelloCard365 — https://hellocard365.com');
    return json({ ok: true });
  }

  if (text === '/stop') {
    await db.from('delivery_channels').update({ verified: false, address: {} }).eq('channel', 'telegram').contains('address', { chat_id: chatId });
    const { data: rs } = await db.from('recipients').select('id').eq('channel', 'telegram').contains('channel_address', { telegram_chat_id: chatId });
    for (const r of rs ?? []) {
      await db.from('recipients').update({ consent_status: 'revoked', consent_updated_at: new Date().toISOString() }).eq('id', r.id);
      await db.from('recipient_consents').insert({ recipient_id: r.id, status: 'revoked', method: 'telegram' });
      await db.from('sending_schedules').update({ status: 'paused' }).eq('recipient_id', r.id).eq('status', 'active');
    }
    await reply(chatId, '수신이 중지되었습니다. / Unsubscribed.');
  }
  return json({ ok: true });
});
