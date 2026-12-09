import { defineConfig } from 'vite';
import react from '@vitejs/plugin-react';
import { VitePWA } from 'vite-plugin-pwa';

export default defineConfig({
  plugins: [
    react(),
    VitePWA({
      registerType: 'autoUpdate', // new versions apply on their own: visitors never stay on an old card set
      injectRegister: false,
      manifestFilename: 'manifest.webmanifest',
      includeAssets: ['favicon.svg', 'offline.html'],
      manifest: {
        name: 'HelloCard365',
        short_name: 'HelloCard365',
        description: 'Share a little happiness, every day. 매일 전하는 작은 인사, 커지는 행복.',
        theme_color: '#E9A23B',
        background_color: '#FFFCF5',
        display: 'standalone',
        start_url: '/',
        scope: '/',
        icons: [
          { src: '/icons/icon-192.png', sizes: '192x192', type: 'image/png' },
          { src: '/icons/icon-512.png', sizes: '512x512', type: 'image/png' },
          { src: '/icons/icon-maskable-512.png', sizes: '512x512', type: 'image/png', purpose: 'maskable' },
        ],
      },
      workbox: {
        globPatterns: ['**/*.{js,css,html,svg,png,webp,woff2}'],
        globIgnores: ['og-image.png', 'brand/**', 'cards/**', '**/node_modules/**', '**/PretendardVariable.subset.*', '**/card-text-*'], // card photos are cached on first view (runtimeCaching below)
        // Pages come from the network first (each has its own pre-rendered HTML, and a new deploy shows at once);
        // the cached app page is used only offline (runtimeCaching 'pages' below).
        navigateFallback: null,
        skipWaiting: true,
        clientsClaim: true,
        cleanupOutdatedCaches: true,
        importScripts: ['/push-sw.js'], // Web Push handlers (public/push-sw.js)
        runtimeCaching: [
          {
            urlPattern: ({ request, url }) => request.mode === 'navigate' && !/^\/(admin|api|auth)/.test(url.pathname),
            handler: 'NetworkFirst',
            options: { cacheName: 'pages', networkTimeoutSeconds: 5, expiration: { maxEntries: 30, maxAgeSeconds: 60 * 60 * 24 * 7 }, precacheFallback: { fallbackURL: '/index.html' } },
          },
          {
            // Card images only. Supabase API/auth/payment responses are never cached.
            urlPattern: ({ url }) => /\/cards\/.*\.(webp|png|jpg)$/.test(url.pathname),
            handler: 'CacheFirst',
            options: { cacheName: 'card-images', expiration: { maxEntries: 300, maxAgeSeconds: 60 * 60 * 24 * 30 } },
          },
          {
            // Card text for one language (loaded when that language is opened)
            urlPattern: ({ url }) => /\/assets\/card-text-[a-z]+-.*\.js$/.test(url.pathname),
            handler: 'StaleWhileRevalidate',
            options: { cacheName: 'card-text', expiration: { maxEntries: 20 } },
          },
          {
            // Pretendard subsets (92 files, only the ones a page needs are downloaded) — cached on first use
            urlPattern: ({ url }) => /\/assets\/PretendardVariable\.subset\./.test(url.pathname),
            handler: 'CacheFirst',
            options: { cacheName: 'ui-font', expiration: { maxEntries: 100, maxAgeSeconds: 60 * 60 * 24 * 365 } },
          },
          {
            urlPattern: ({ url }) => url.origin === 'https://fonts.gstatic.com' || url.origin === 'https://fonts.googleapis.com',
            handler: 'StaleWhileRevalidate',
            options: { cacheName: 'google-fonts', expiration: { maxEntries: 40 } },
          },
          {
            urlPattern: ({ url }) => url.hostname.endsWith('.supabase.co'),
            handler: 'NetworkOnly',
          },
        ],
      },
    }),
  ],
  test: {
    include: ['src/**/*.test.ts', 'supabase/functions/_shared/**/*.test.ts', 'scripts/**/*.test.mjs'],
    environment: 'node',
  },
} as never);
