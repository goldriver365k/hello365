/**
 * Free sharing. Only official, user-initiated share methods are used:
 *  - Web Share API Level 2 (navigator.share with files, guarded by navigator.canShare)
 *  - Official share URLs (wa.me, t.me/share, facebook sharer, mailto:, sms:)
 *  - Kakao JavaScript SDK (only when VITE_KAKAO_JS_KEY is configured)
 * Nothing is ever sent without the user confirming inside the target app.
 * Analytics records the CLICK only — never claims the message was delivered.
 */
import type { CardEdits, GreetingCard, Lang } from './types';
import { FONTS, composeCardFile } from './compose';
import { LOCALES } from './locales';
import { track } from './analytics';
import { recordCardEvent } from './settings';

export type ShareChannel = 'kakao' | 'whatsapp' | 'facebook' | 'messenger' | 'line' | 'telegram' | 'x' | 'threads' | 'email' | 'sms' | 'device' | 'save' | 'copyImage' | 'copy';

export const CHANNEL_ORDER: Record<Lang, ShareChannel[]> = {
  ko: ['kakao', 'device', 'sms', 'save', 'copyImage', 'whatsapp', 'facebook', 'messenger', 'x', 'threads', 'telegram', 'line', 'email', 'copy'],
  en: ['whatsapp', 'device', 'facebook', 'messenger', 'x', 'threads', 'telegram', 'sms', 'email', 'save', 'copyImage', 'line', 'copy', 'kakao'],
  ja: ['line', 'device', 'save', 'copyImage', 'sms', 'email', 'facebook', 'messenger', 'x', 'threads', 'whatsapp', 'telegram', 'copy', 'kakao'],
  zh: ['device', 'save', 'copyImage', 'copy', 'whatsapp', 'telegram', 'facebook', 'messenger', 'line', 'x', 'threads', 'email', 'sms', 'kakao'],
  es: ['whatsapp', 'device', 'facebook', 'messenger', 'x', 'threads', 'telegram', 'sms', 'email', 'save', 'copyImage', 'line', 'copy', 'kakao'],
  vi: ['device', 'messenger', 'x', 'threads', 'facebook', 'save', 'copyImage', 'whatsapp', 'telegram', 'line', 'sms', 'email', 'copy', 'kakao'],
  pt: ['whatsapp', 'device', 'facebook', 'messenger', 'x', 'threads', 'telegram', 'sms', 'email', 'save', 'copyImage', 'line', 'copy', 'kakao'],
  id: ['whatsapp', 'device', 'facebook', 'messenger', 'line', 'x', 'threads', 'telegram', 'save', 'copyImage', 'sms', 'email', 'copy', 'kakao'],
  fr: ['whatsapp', 'device', 'messenger', 'x', 'threads', 'facebook', 'sms', 'email', 'telegram', 'save', 'copyImage', 'line', 'copy', 'kakao'],
  th: ['line', 'device', 'facebook', 'messenger', 'x', 'threads', 'save', 'copyImage', 'whatsapp', 'telegram', 'sms', 'email', 'copy', 'kakao'],
  tw: ['line', 'device', 'save', 'copyImage', 'facebook', 'messenger', 'copy', 'sms', 'email', 'x', 'threads', 'whatsapp', 'telegram', 'kakao'],
  hi: ['whatsapp', 'device', 'facebook', 'save', 'copyImage', 'x', 'telegram', 'messenger', 'threads', 'sms', 'email', 'line', 'copy', 'kakao'],
  de: ['whatsapp', 'device', 'facebook', 'messenger', 'x', 'threads', 'telegram', 'sms', 'email', 'save', 'copyImage', 'line', 'copy', 'kakao'],
  it: ['whatsapp', 'device', 'facebook', 'messenger', 'telegram', 'x', 'threads', 'sms', 'email', 'save', 'copyImage', 'line', 'copy', 'kakao'],
  ru: ['telegram', 'whatsapp', 'device', 'facebook', 'messenger', 'x', 'threads', 'sms', 'email', 'save', 'copyImage', 'line', 'copy', 'kakao'],
  tr: ['whatsapp', 'device', 'facebook', 'messenger', 'x', 'threads', 'telegram', 'sms', 'email', 'save', 'copyImage', 'line', 'copy', 'kakao'],
  ms: ['whatsapp', 'device', 'facebook', 'telegram', 'messenger', 'x', 'threads', 'sms', 'email', 'save', 'copyImage', 'line', 'copy', 'kakao'],
  fil: ['messenger', 'device', 'facebook', 'whatsapp', 'x', 'threads', 'telegram', 'sms', 'email', 'save', 'copyImage', 'line', 'copy', 'kakao'],
  bn: ['whatsapp', 'device', 'facebook', 'messenger', 'save', 'copyImage', 'telegram', 'x', 'threads', 'sms', 'email', 'line', 'copy', 'kakao'],
  ar: ['whatsapp', 'device', 'telegram', 'facebook', 'x', 'threads', 'messenger', 'save', 'copyImage', 'sms', 'email', 'line', 'copy', 'kakao'],
};

const EDIT_KEYS: (keyof CardEdits)[] = ['title', 'body', 'from', 'to'];

/**
 * Shared link = card + the sender's changes, so the recipient sees exactly the card that was made:
 * text (title/body/from/to), size (ts/bs), position (pos or x,y), color (c), font (f), background (bg), emoji (st), card style (sty).
 */
export function cardUrl(card: GreetingCard, lang: Lang, edits: CardEdits = {}, origin = window.location.origin) {
  const u = new URL(`/${lang}/card/${card.id}/`, origin);
  u.searchParams.set('v', '1'); // recipients see the picture alone (CardViewPage)
  for (const k of EDIT_KEYS) {
    const v = edits[k];
    if (typeof v === 'string' && v.trim()) u.searchParams.set(k, v.slice(0, 200));
  }
  if (edits.titleSize) u.searchParams.set('ts', String(Math.round(edits.titleSize)));
  if (edits.bodySize) u.searchParams.set('bs', String(Math.round(edits.bodySize)));
  if (edits.textOffset) { u.searchParams.set('x', String(Math.round(edits.textOffset.x))); u.searchParams.set('y', String(Math.round(edits.textOffset.y))); }
  else if (edits.position) u.searchParams.set('pos', edits.position);
  if (edits.color) u.searchParams.set('c', edits.color.replace('#', ''));
  if (edits.font) u.searchParams.set('f', edits.font);
  if (edits.bgCardId) u.searchParams.set('bg', edits.bgCardId);
  if (edits.style) u.searchParams.set('sty', edits.style);
  if (edits.stickers?.length) u.searchParams.set('st', edits.stickers.slice(0, 8).map((s) => [s.name, Math.round(s.x), Math.round(s.y), Math.round(s.size)].join('~')).join('_'));
  return u.toString();
}

const num = (v: string | null, min: number, max: number) => {
  const n = Number(v);
  return v !== null && v !== '' && Number.isFinite(n) ? Math.min(max, Math.max(min, Math.round(n))) : undefined;
};

/** Reads a shared link back into edits. Every value is checked, so a hand-made link cannot break the card. */
export function editsFromSearch(search: string): CardEdits {
  const p = new URLSearchParams(search);
  const e: CardEdits = {};
  for (const k of EDIT_KEYS) {
    const v = p.get(k);
    if (v) (e as Record<string, string>)[k] = v.slice(0, 200);
  }
  const ts = num(p.get('ts'), 44, 132); if (ts) e.titleSize = ts;
  const bs = num(p.get('bs'), 28, 80); if (bs) e.bodySize = bs;
  const x = num(p.get('x'), 100, 980), y = num(p.get('y'), 100, 980);
  if (x !== undefined && y !== undefined) e.textOffset = { x, y };
  const pos = p.get('pos'); if (pos === 'top' || pos === 'center' || pos === 'bottom') e.position = pos;
  const c = p.get('c'); if (c && /^[0-9a-fA-F]{6}$/.test(c)) e.color = `#${c.toUpperCase()}`;
  const f = p.get('f'); if (f && f in FONTS) e.font = f as CardEdits['font'];
  const bg = p.get('bg'); if (bg && /^[a-z0-9-]{1,40}$/.test(bg)) e.bgCardId = bg;
  const sty = p.get('sty'); if (sty === 'frame' || sty === 'overlay') e.style = sty;
  const st = p.get('st');
  if (st) {
    const list = st.split('_').slice(0, 8).map((part) => {
      const [name, sx, sy, size] = part.split('~');
      const xx = num(sx ?? null, 0, 1080), yy = num(sy ?? null, 0, 1080), ss = num(size ?? null, 40, 600);
      return name && /^[a-z0-9-]{1,40}$/.test(name) && xx !== undefined && yy !== undefined && ss !== undefined ? { name, x: xx, y: yy, size: ss } : null;
    }).filter((v): v is NonNullable<typeof v> => v !== null);
    if (list.length) e.stickers = list;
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

/** Whether the browser can put a picture on the clipboard (desktop Chrome, Edge, Safari, Firefox 127+). */
export function canCopyImage(): boolean {
  try {
    return typeof ClipboardItem !== 'undefined' && !!navigator.clipboard?.write && (!('supports' in ClipboardItem) || (ClipboardItem as unknown as { supports: (t: string) => boolean }).supports('image/png'));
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
  | { kind: 'photo-file' }
  | { kind: 'shared' } // share sheet / app opened (delivery not confirmed)
  | { kind: 'saved' }
  | { kind: 'image-copied' }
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
    // A card with the sender's own photo cannot travel as a link (the photo never leaves the device):
    // every link channel sends the finished picture file instead.
    if (edits.photo && ['whatsapp', 'telegram', 'facebook', 'messenger', 'line', 'x', 'threads', 'email', 'sms', 'copy'].includes(channel)) {
      const file = await composeCardFile(card, lang, edits);
      if (navigator.canShare?.({ files: [file] })) { await navigator.share({ files: [file] }); return { kind: 'photo-file' }; }
      downloadFile(file);
      return { kind: 'saved' };
    }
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
      case 'line': // LINE Social Plugins share URL (official); opens the LINE app on phones
        open(`https://social-plugins.line.me/lineit/share?url=${encodeURIComponent(link)}`);
        return { kind: 'shared' };
      case 'telegram':
        open(`https://t.me/share/url?url=${encodeURIComponent(link)}`);
        return { kind: 'shared' };
      case 'x':
        open(`https://x.com/intent/post?url=${encodeURIComponent(link)}`);
        return { kind: 'shared' };
      case 'threads':
        open(`https://www.threads.com/intent/post?text=${encodeURIComponent(link)}`);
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
      case 'copyImage': {
        // Computers: put the finished picture on the clipboard, ready to paste into WhatsApp Web, LINE, Facebook…
        const file = await composeCardFile(card, lang, edits);
        try {
          await navigator.clipboard.write([new ClipboardItem({ [file.type]: file })]);
          return { kind: 'image-copied' };
        } catch {
          downloadFile(file);
          return { kind: 'saved' };
        }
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
