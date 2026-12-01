import type { ShareChannel } from '../lib/share';

/** Simple, recognizable channel badges (brand-color circles with a glyph; no trademarked logos embedded). */
export const CHANNEL_STYLE: Record<ShareChannel, { bg: string; fg: string; glyph: string }> = {
  kakao: { bg: '#FEE500', fg: '#191919', glyph: '💬' },
  whatsapp: { bg: '#25D366', fg: '#FFFFFF', glyph: '📞' },
  facebook: { bg: '#1877F2', fg: '#FFFFFF', glyph: 'f' },
  messenger: { bg: '#0084FF', fg: '#FFFFFF', glyph: '⚡' },
  telegram: { bg: '#26A5E4', fg: '#FFFFFF', glyph: '✈' },
  email: { bg: '#5F6B7A', fg: '#FFFFFF', glyph: '✉' },
  sms: { bg: '#34A853', fg: '#FFFFFF', glyph: '✆' },
  device: { bg: '#E9A23B', fg: '#FFFFFF', glyph: '⇪' },
  save: { bg: '#1F6B45', fg: '#FFFFFF', glyph: '⬇' },
  copy: { bg: '#8A6D3B', fg: '#FFFFFF', glyph: '🔗' },
};

export function HeartIcon({ filled }: { filled: boolean }) {
  return (
    <svg width="28" height="28" viewBox="0 0 24 24" aria-hidden="true">
      <path
        d="M12 21s-7.5-4.6-9.6-9.2C.9 8.4 3 4.5 6.7 4.5c2.1 0 3.6 1.2 4.3 2.4.7-1.2 2.2-2.4 4.3-2.4 3.7 0 5.8 3.9 4.3 7.3C19.5 16.4 12 21 12 21z"
        fill={filled ? '#E63E6D' : 'none'}
        stroke={filled ? '#E63E6D' : '#5B4A33'}
        strokeWidth="2"
      />
    </svg>
  );
}
