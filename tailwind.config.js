/** @type {import('tailwindcss').Config} */
export default {
  content: ['./index.html', './src/**/*.{ts,tsx}'],
  safelist: ['bg-free', 'bg-receive', 'bg-send'],
  theme: {
    extend: {
      // Small entry transitions in plain CSS (used with motion-safe:, so reduced-motion users get none).
      keyframes: { rise: { from: { opacity: '0', transform: 'translateY(8px)' }, to: { opacity: '1', transform: 'none' } }, drop: { from: { opacity: '0', transform: 'translateY(-8px)' }, to: { opacity: '1', transform: 'none' } } },
      animation: { rise: 'rise .25s cubic-bezier(.22,1,.36,1) both', drop: 'drop .18s ease-out both' },
      colors: {
        cream: '#FFFCF5',
        sun: { DEFAULT: '#E9A23B', dark: '#9C6212', deep: '#6E430A', light: '#F5E5C8' },
        brand: { navy: '#1B3354', gold: '#A8813E' }, // owner's logo colours (gold 3.4:1 — logo text is bold ≥21px, WCAG large text)
        dawn: { DEFAULT: '#FFE2A8', light: '#FFF3DA' }, // hero morning glow // DEFAULT = brand (backgrounds, borders); dark = text & white-text buttons (WCAG AA)
        ink: '#333333',
        free: { DEFAULT: '#1F6B45', dark: '#174F33' },
        receive: { DEFAULT: '#A8590B', dark: '#8A4B0C' }, // clear honey (white text 5.1:1); hover 6.8:1
        send: { DEFAULT: '#2F5D8A', dark: '#234769' },
      },
      fontFamily: {
        logo: ['"HC Logo"', 'Montserrat', '"Pretendard Variable"', 'system-ui', 'sans-serif'],
        sans: ['"Pretendard Variable"', 'Pretendard', '"Pretendard Fallback"', '"Noto Sans KR"', '"Noto Sans"', 'system-ui', 'sans-serif'],
      },
      fontSize: {
        base: ['18px', '1.65'],
        lg: ['20px', '1.6'],
        btn: ['22px', '1.3'],
      },
      minHeight: { touch: '48px' },
      minWidth: { touch: '48px' },
      boxShadow: { card: '0 4px 18px rgba(120, 80, 20, 0.12)', 'card-hover': '0 12px 28px rgba(120, 80, 20, 0.18)' },
    },
  },
  plugins: [],
};
