import { defineConfig, devices } from '@playwright/test';

export default defineConfig({
  testDir: 'tests/e2e',
  timeout: 30_000,
  fullyParallel: true,
  reporter: [['list']],
  use: { baseURL: 'http://localhost:4173', trace: 'off' },
  webServer: { command: 'npm run preview', url: 'http://localhost:4173/ko/', reuseExistingServer: true, timeout: 60_000 },
  projects: [
    { name: 'galaxy', use: { ...devices['Galaxy S9+'], browserName: 'chromium', locale: 'ko-KR' } },
    { name: 'iphone-viewport', use: { ...devices['iPhone 13'], browserName: 'chromium', locale: 'ko-KR' } },
    { name: 'desktop', use: { ...devices['Desktop Chrome'], locale: 'en-US' } },
  ],
});
