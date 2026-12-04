/**
 * Free sharing. Only official, user-initiated share methods are used:
 *  - Web Share API Level 2 (navigator.share with files, guarded by navigator.canShare)
 *  - Official share URLs (wa.me, t.me/share, facebook sharer, mailto:, sms:)
 *  - Kakao JavaScript SDK (only when VITE_KAKAO_JS_KEY is configured)
 * Nothing is ever sent without the user confirming inside the target app.
 * Analytics records the CLICK only — never claims the message was delivered.
 */
import type { CardEdits, GreetingCard, Lang } from './types';
import { composeCardFile } from './compose';
import { LOCALES } from './locales';
import { track } from './analytics';
import { recordCardEvent } from './settings';

export type ShareChannel = 'kakao' | 'whatsapp' | 'facebook' | 'messenger' | 'telegram' | 'email' | 'sms' | 'device' | 'save' | 'copy';

export const CHANNEL_ORDER: Record<Lang, ShareChannel[]> = {
  ko: ['kakao', 'device', 'sms', 'save', 'whatsapp', 'facebook', 'messenger', 'telegram', 'email', 'copy'],
  en: ['whatsapp', 'device', 'facebook', 'messenger', 'telegram', 'sms', 'email', 'save', 'copy', 'kakao'],
  ja: ['device', 'save', 'sms', 'email', 'facebook', 'messenger', 'whatsapp', 'telegram', 'copy', 'kakao'],
  zh: ['device', 'save', 'copy', 'whatsapp', 'telegram', 'facebook', 'messenger', 'email', 'sms', 'kakao'],
  es: ['whatsapp', 'device', 'facebook', 'messenger', 'telegram', 'sms', 'email', 'save', 'copy', 'kakao'],
  vi: ['device', 'messenger', 'facebook', 'save', 'whatsapp', 'telegram', 'sms', 'email', 'copy', 'kakao'],
  pt: ['whatsapp', 'device', 'facebook', 'messenger', 'telegram', 'sms', 'email', 'save', 'copy', 'kakao'],
  id: ['whatsapp', 'device', 'facebook', 'messenger', 'telegram', 'save', 'sms', 'email', 'copy', 'kakao'],
  fr: ['whatsapp', 'device', 'messenger', 'facebook', 'sms', 'email', 'telegram', 'save', 'copy', 'kakao'],
  th: ['device', 'facebook', 'messenger', 'save', 'whatsapp', 'telegram', 'sms', 'email', 'copy', 'kakao'],
};

const EDIT_KEYS: (keyof CardEdits)[] = ['title', 'body', 'from', 'to'];

export function cardUrl(card: GreetingCard, lang: Lang, edits: CardEdits = {}, origin = window.location.origin) {
  const u = new URL(`/${lang}/card/${card.id}/`, origin);
  u.searchParams.set('v', '1'); // recipients see the picture alone (CardViewPage)
  for (const k of EDIT_KEYS) {
    const v = edits[k];
    if (typeof v === 'string' && v.trim()) u.searchParams.set(k, v.slice(0, 200));
  }
  return u.toString();
}

export function editsFromSearch(search: string): CardEdits {
  const p = new URLSearchParams(search);
  const e: CardEdits = {};
  for (const k of EDIT_KEYS) {
    const v = p.get(k);
    if (v) (e as Record<string, string>)[k] = v.slice(0, 200);
  }
  return e;
}

export function canShareFiles(): boolean {
  try {
    if (typeof navigator === 'undefined' || !navigator.canShare) return false;
    const f = new File([new Uint8Array([0])], 'x.png', { type: 'image/png' });
    return navigator.canShare({ files: [f] });
  } catch {
    return false;
  }
}

export function isIOS() {
  return /iPad|iPhone|iPod/.test(navigator.userAgent) || (navigator.platform === 'MacIntel' && navigator.maxTouchPoints > 1);
}
export function isMobile() {
  return /Android|iPhone|iPad|iPod|Mobile/i.test(navigator.userAgent) || isIOS();
}

export function downloadFile(file: File) {
  const url = URL.createObjectURL(file);
  const a = document.createElement('a');
  a.href = url;
  a.download = file.name;
  document.body.appendChild(a);
  a.click();
  a.remove();
  setTimeout(() => URL.revokeObjectURL(url), 10_000);
}

export async function copyText(text: string) {
  try {
    await navigator.clipboard.writeText(text);
    return true;
  } catch {
    const ta = document.createElement('textarea');
    ta.value = text;
    ta.style.position = 'fixed';
    ta.style.opacity = '0';
    document.body.appendChild(ta);
    ta.select();
    const ok = document.execCommand('copy');
    ta.remove();
    return ok;
  }
}

// ---- Kakao SDK (official) ----
const KAKAO_KEY = import.meta.env.VITE_KAKAO_JS_KEY as string | undefined;
interface KakaoSDK {
  isInitialized(): boolean;
  init(key: string): void;
  Share: {
    uploadImage(o: { file: File[] }): Promise<{ infos: { original: { url: string } } }>;
    sendDefault(o: unknown): void;
  };
}
declare global { interface Window { Kakao?: KakaoSDK } }
export const kakaoConfigured = !!KAKAO_KEY;

async function loadKakao(): Promise<KakaoSDK | null> {
  if (!KAKAO_KEY) return null;
  if (!window.Kakao) {
    await new Promise<void>((resolve, reject) => {
      const s = document.createElement('script');
      s.src = 'https://t1.kakaocdn.net/kakao_js_sdk/2.7.4/kakao.min.js';
      s.crossOrigin = 'anonymous';
      s.onload = () => resolve();
      s.onerror = () => reject(new Error('kakao sdk'));
      document.head.appendChild(s);
    });
  }
  const K = window.Kakao!;
  if (!K.isInitialized()) K.init(KAKAO_KEY);
  return K;
}

export type ShareOutcome =
  | { kind: 'shared' } // share sheet / app opened (delivery not confirmed)
  | { kind: 'saved' }
  | { kind: 'copied' }
  | { kind: 'cancelled' }
  | { kind: 'fallback'; reason: 'kakao-not-configured' | 'no-file-share' }
  | { kind: 'error' };

export async function shareCard(
  channel: ShareChannel,
  card: GreetingCard,
  lang: Lang,
  edits: CardEdits,
): Promise<ShareOutcome> {
  track('share_click', { channel, card_id: card.id, category: card.category, lang });
  recordCardEvent(card.id, channel === 'save' ? 'downloads' : 'shares'); // counts clicks, not confirmed deliveries
  const link = cardUrl(card, lang, edits);
  // Only the link is sent (no extra sentence) — the recipient sees the card picture in the link preview.
  const title = edits.title ?? card.text[lang].title;
  const open = (url: string) => window.open(url, '_blank', 'noopener,noreferrer');

  try {
    switch (channel) {
      case 'device':
      case 'kakao': {
        if (channel === 'kakao' && kakaoConfigured) {
          const K = await loadKakao();
          const file = await composeCardFile(card, lang, edits);
          const up = await K!.Share.uploadImage({ file: [file] });
          K!.Share.sendDefault({
            objectType: 'feed',
            content: {
              title,
              description: edits.body ?? card.text[lang].body,
              imageUrl: up.infos.original.url,
              imageWidth: 1080,
              imageHeight: 1080,
              link: { mobileWebUrl: link, webUrl: link },
            },
            buttons: [{ title: LOCALES[lang].kakaoButton, link: { mobileWebUrl: link, webUrl: link } }],
          });
          return { kind: 'shared' };
        }
        const file = await composeCardFile(card, lang, edits);
        if (navigator.canShare?.({ files: [file] })) {
          await navigator.share({ files: [file] });
          return channel === 'kakao' ? { kind: 'fallback', reason: 'kakao-not-configured' } : { kind: 'shared' };
        }
        if (navigator.share) {
          await navigator.share({ title, url: link });
          return { kind: 'shared' };
        }
        downloadFile(file);
        await copyText(link);
        return { kind: 'fallback', reason: 'no-file-share' };
      }
      case 'whatsapp':
        open(`https://wa.me/?text=${encodeURIComponent(link)}`);
        return { kind: 'shared' };
      case 'telegram':
        open(`https://t.me/share/url?url=${encodeURIComponent(link)}`);
        return { kind: 'shared' };
      case 'facebook':
        open(`https://www.facebook.com/sharer/sharer.php?u=${encodeURIComponent(link)}`);
        return { kind: 'shared' };
      case 'messenger': {
        const fbAppId = import.meta.env.VITE_FACEBOOK_APP_ID as string | undefined;
        if (isMobile()) window.location.href = `fb-messenger://share/?link=${encodeURIComponent(link)}`;
        else if (fbAppId)
          open(`https://www.facebook.com/dialog/send?app_id=${encodeURIComponent(fbAppId)}&link=${encodeURIComponent(link)}&redirect_uri=${encodeURIComponent(link)}`);
        else open(`https://www.facebook.com/sharer/sharer.php?u=${encodeURIComponent(link)}`);
        return { kind: 'shared' };
      }
      case 'email':
        window.location.href = `mailto:?subject=${encodeURIComponent(title)}&body=${encodeURIComponent(link)}`;
        return { kind: 'shared' };
      case 'sms': {
        const sep = isIOS() ? '&' : '?';
        window.location.href = `sms:${sep}body=${encodeURIComponent(link)}`;
        return { kind: 'shared' };
      }
      case 'save': {
        const file = await composeCardFile(card, lang, edits);
        downloadFile(file);
        track('save_image', { card_id: card.id, category: card.category });
        return { kind: 'saved' };
      }
      case 'copy':
        await copyText(link);
        return { kind: 'copied' };
    }
  } catch (e) {
    if (e instanceof DOMException && e.name === 'AbortError') return { kind: 'cancelled' };
    console.error(e);
    return { kind: 'error' };
  }
}
