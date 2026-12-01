import { useState } from 'react';
import { useI18n } from '../i18n/I18nProvider';
import { CHANNEL_ORDER, canShareFiles, isIOS, kakaoConfigured, shareCard, type ShareChannel } from '../lib/share';
import type { CardEdits, GreetingCard } from '../lib/types';
import { CHANNEL_STYLE } from './Icons';
import { useToast } from './Toast';

const LINK_ONLY: ShareChannel[] = ['whatsapp', 'facebook', 'messenger', 'telegram', 'email', 'sms'];

export function ShareSheet({ card, edits }: { card: GreetingCard; edits: CardEdits }) {
  const { t, lang } = useI18n();
  const toast = useToast();
  const [busy, setBusy] = useState<ShareChannel | null>(null);
  const fileShare = typeof window !== 'undefined' && canShareFiles();
  const order = CHANNEL_ORDER[lang];

  async function onShare(ch: ShareChannel) {
    setBusy(ch);
    if (ch === 'kakao' && !kakaoConfigured) toast(t.share.kakaoFallback);
    const res = await shareCard(ch, card, lang, edits, t.share.message);
    setBusy(null);
    if (res.kind === 'saved') toast(isIOS() ? `${t.share.saved} · ${t.share.iosSaveHint}` : t.share.saved);
    else if (res.kind === 'copied') toast(t.share.copied);
    else if (res.kind === 'fallback') toast(res.reason === 'no-file-share' ? `${t.share.saved} · ${t.share.copied}` : t.share.kakaoFallback);
    else if (res.kind === 'error') toast(t.common.error);
    else if (res.kind === 'shared' && LINK_ONLY.includes(ch)) toast(t.share.linkOnly);
  }

  return (
    <section aria-labelledby="share-title" className="rounded-3xl bg-white p-4 shadow-card">
      <h2 id="share-title" className="mb-3 text-[24px] font-bold">{t.card.choose}</h2>
      {fileShare && (
        <button
          type="button"
          onClick={() => onShare('device')}
          disabled={!!busy}
          className="mb-4 flex w-full min-h-[64px] items-center justify-center gap-3 rounded-2xl bg-free px-4 text-btn font-bold text-white hover:bg-free-dark disabled:opacity-60"
        >
          <span aria-hidden="true">📤</span>
          {busy === 'device' ? t.share.preparing : t.today.send}
        </button>
      )}
      <ul className="grid grid-cols-3 gap-3 sm:grid-cols-4 md:grid-cols-3 lg:grid-cols-4" role="list">
        {order.filter((c) => !(fileShare && c === 'device')).map((ch) => {
          const st = CHANNEL_STYLE[ch];
          return (
            <li key={ch}>
              <button
                type="button"
                onClick={() => onShare(ch)}
                disabled={!!busy}
                data-channel={ch}
                className="flex w-full min-h-[96px] flex-col items-center justify-center gap-2 rounded-2xl border-2 border-sun-light bg-cream px-1 py-2 text-[17px] font-semibold hover:border-sun disabled:opacity-60"
              >
                <span aria-hidden="true" className="flex h-12 w-12 items-center justify-center rounded-full text-[24px] font-black" style={{ background: st.bg, color: st.fg }}>
                  {busy === ch ? '…' : st.glyph}
                </span>
                <span className="whitespace-nowrap text-center leading-tight">{t.share[ch]}</span>
              </button>
            </li>
          );
        })}
      </ul>
    </section>
  );
}
