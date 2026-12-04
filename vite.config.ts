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
        navigateFallback: '/index.html',
        skipWaiting: true,
        clientsClaim: true,
        cleanupOutdatedCaches: true,
        importScripts: ['/push-sw.js'], // Web Push handlers (public/push-sw.js)
        navigateFallbackDenylist: [/^\/admin/, /^\/api/, /^\/auth/],
        runtimeCaching: [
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
