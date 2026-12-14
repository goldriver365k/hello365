import { useState } from 'react';
import { Clapperboard, Send } from 'lucide-react';
import { useI18n } from '../i18n/I18nProvider';
import { CHANNEL_ORDER, canCopyImage, canShareFiles, downloadFile, isIOS, kakaoConfigured, shareCard, type ShareChannel } from '../lib/share';
import { composeCardFile, renderCardLayers } from '../lib/compose';
import { effectFor, recordCardVideo, videoRecordingSupported } from '../lib/effects';
import { recordCardEvent } from '../lib/settings';
import { track } from '../lib/analytics';
import type { CardEdits, GreetingCard } from '../lib/types';
import { ChannelIcon } from './BrandIcons';
import { textPosOf } from './CardCanvas';
import { useToast } from './Toast';

const LINK_ONLY: ShareChannel[] = ['whatsapp', 'facebook', 'messenger', 'line', 'telegram', 'x', 'threads', 'email', 'sms'];

export function ShareSheet({ card, edits }: { card: GreetingCard; edits: CardEdits }) {
  const { t, lang } = useI18n();
  const toast = useToast();
  const [busy, setBusy] = useState<ShareChannel | 'video' | null>(null);
  const fileShare = typeof window !== 'undefined' && canShareFiles();
  // Phones send the finished picture through the system share sheet (big button); computers get a big "Save image"
  // button plus "Copy image" to paste into WhatsApp Web, LINE or Facebook.
  const primary: ShareChannel = fileShare ? 'device' : 'save';
  const copyImage = typeof window !== 'undefined' && !fileShare && canCopyImage();
  const order = CHANNEL_ORDER[lang].filter((c) => c !== primary && (c !== 'copyImage' || copyImage));
  const effect = effectFor(card.art.theme, card.category, !!card.image);
  const canVideo = typeof window !== 'undefined' && effect !== 'none' && videoRecordingSupported();

  async function onShare(ch: ShareChannel) {
    setBusy(ch);
    if (ch === 'kakao' && !kakaoConfigured) toast(t.share.kakaoFallback);
    const res = await shareCard(ch, card, lang, edits);
    setBusy(null);
    if (res.kind === 'saved') toast(isIOS() ? `${t.share.saved} · ${t.share.iosSaveHint}` : t.share.saved);
    else if (res.kind === 'copied') toast(t.share.copied);
    else if (res.kind === 'image-copied') toast(t.share.imageCopied);
    else if (res.kind === 'photo-file') toast(t.share.photoShared);
    else if (res.kind === 'fallback') toast(res.reason === 'no-file-share' ? `${t.share.saved} · ${t.share.copied}` : t.share.kakaoFallback);
    else if (res.kind === 'error') toast(t.common.error);
    else if (res.kind === 'shared' && LINK_ONLY.includes(ch)) toast(t.share.linkOnly);
  }

  /** Animated version: records a 4-second video (where the browser supports it) — a real file, not just a web animation. */
  async function onVideo() {
    setBusy('video');
    toast(t.share.videoMaking);
    try {
      const layers = await renderCardLayers(card, lang, edits, 720);
      const file = await recordCardVideo(layers, effect, card.art.seed, textPosOf(card, edits));
      track('share_click', { channel: 'video', card_id: card.id, category: card.category, lang });
      recordCardEvent(card.id, 'shares');
      if (navigator.canShare?.({ files: [file] })) await navigator.share({ files: [file] });
      else { downloadFile(file); toast(`${t.share.videoSaved} · ${t.share.videoNote}`); }
    } catch (e) {
      if (!(e instanceof DOMException && e.name === 'AbortError')) {
        downloadFile(await composeCardFile(card, lang, edits)); // fall back to the still image
        toast(t.share.saved);
      }
    } finally { setBusy(null); }
  }

  return (
    <section aria-labelledby="share-title" className="rounded-3xl border border-sun-light bg-white p-4 shadow-card sm:p-5">
      <h2 id="share-title" className="mb-4 text-[24px] font-bold">{t.card.choose}</h2>
      <button type="button" onClick={() => onShare(primary)} disabled={!!busy} data-action={primary}
        className="mb-4 flex w-full min-h-[64px] items-center justify-center gap-3 rounded-2xl bg-free px-4 text-btn font-bold text-white shadow-sm transition-colors hover:bg-free-dark disabled:opacity-60">
        {primary === 'device' ? <Send size={26} aria-hidden="true" /> : <span aria-hidden="true" className="text-[26px] leading-none">📥</span>}
        {busy === primary ? t.share.preparing : primary === 'device' ? t.today.send : t.share.save}
      </button>
      <ul className="grid grid-cols-2 gap-2 sm:gap-3 min-[400px]:grid-cols-3 sm:grid-cols-4 md:grid-cols-2 lg:grid-cols-3" role="list">
        {order.map((ch) => (
          <li key={ch}>
            <button type="button" onClick={() => onShare(ch)} disabled={!!busy} data-channel={ch}
              className="flex w-full min-h-[104px] flex-col items-center justify-center gap-2 rounded-2xl border-2 border-sun-light bg-cream px-1 py-3 transition-colors hover:border-sun hover:bg-white disabled:opacity-60">
              {busy === ch ? <span className="flex h-[52px] w-[52px] items-center justify-center text-2xl" aria-hidden="true">…</span> : <ChannelIcon channel={ch} />}
              <span className="max-w-full text-balance text-center text-[18px] font-bold leading-tight tracking-[-0.03em] hyphens-auto [overflow-wrap:anywhere]">{t.share[ch]}</span>
            </button>
          </li>
        ))}
      </ul>
      {canVideo && (
        <button type="button" onClick={onVideo} disabled={!!busy} data-channel="video"
          className="mt-4 flex w-full min-h-[56px] items-center justify-center gap-2 rounded-2xl border-2 border-sun bg-white px-3 text-lg font-bold transition-colors hover:bg-sun-light disabled:opacity-60">
          <Clapperboard size={24} aria-hidden="true" className="text-sun-dark" />
          {busy === 'video' ? t.share.videoMaking : t.share.video}
        </button>
      )}
    </section>
  );
}
