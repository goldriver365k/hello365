/** @type {import('tailwindcss').Config} */
export default {
  content: ['./index.html', './src/**/*.{ts,tsx}'],
  safelist: ['bg-free', 'bg-receive', 'bg-send'],
  theme: {
    extend: {
      colors: {
        cream: '#FFFCF5',
        sun: { DEFAULT: '#E9A23B', dark: '#B9761A', light: '#F5E5C8' },
        ink: '#333333',
        free: { DEFAULT: '#1F6B45', dark: '#174F33' },
        receive: { DEFAULT: '#C98A1E', dark: '#9C6A12' },
        send: { DEFAULT: '#2F5D8A', dark: '#234769' },
      },
      fontFamily: {
        sans: ['"Noto Sans KR"', '"Noto Sans"', 'system-ui', 'sans-serif'],
      },
      fontSize: {
        base: ['18px', '1.65'],
        lg: ['20px', '1.6'],
        btn: ['22px', '1.3'],
      },
      minHeight: { touch: '48px' },
      minWidth: { touch: '48px' },
      boxShadow: { card: '0 4px 18px rgba(120, 80, 20, 0.12)' },
    },
  },
  plugins: [],
};
