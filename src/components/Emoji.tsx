/**
 * Microsoft Fluent Emoji (3D, MIT) — only the selected files in public/emoji/ are shipped (160px WebP, plus a 96px copy that small icons use).
 * Decorative by default (alt=""); pass `label` when the emoji carries meaning on its own.
 */
export const EMOJI_NAMES = [
  'sunrise', 'sun', 'sun-face', 'herb', 'smile', 'folded-hands', 'clover', 'heart', 'handshake', 'megaphone', 'hug', 'cake',
  'confetti', 'moon', 'night', 'calendar', 'leaf', 'party', 'love-letter', 'dove', 'sparkles', 'bouquet', 'blossom', 'star', 'gift', 'coffee',
  'red-envelope', 'full-moon', 'rose', 'books', 'christmas-tree', 'ewe', 'heart-ribbon', 'balloon',
  'diya', 'palette', 'ribbon', 'kite', 'elephant', 'bow-arrow', 'mosque', 'sheaf-of-rice', 'classical-building',
] as const;
export type EmojiName = (typeof EMOJI_NAMES)[number];
export const emojiSrc = (name: string) => `/emoji/${name}.webp`;

export function Emoji({ name, size = 40, label, className = '' }: { name: string; size?: number; label?: string; className?: string }) {
  return (
    <img src={emojiSrc(name)} srcSet={`/emoji/${name}-96.webp 96w, ${emojiSrc(name)} 160w`} sizes={`${size}px`} width={size} height={size} alt={label ?? ''} aria-hidden={label ? undefined : true}
      loading="lazy" decoding="async" draggable={false} className={`inline-block select-none ${className}`} style={{ width: size, height: size }} />
  );
}
