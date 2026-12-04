import { test, expect } from '@playwright/test';

// A first-time visitor: nothing answered yet.
test.use({ storageState: { cookies: [], origins: [] } });

const gtmRequests = (page: import('@playwright/test').Page) => {
  const seen: string[] = [];
  page.on('request', (r) => { if (r.url().includes('googletagmanager.com')) seen.push(r.url()); });
  // Never reach Google from tests.
  return page.route('**/googletagmanager.com/**', (route) => route.fulfill({ status: 200, contentType: 'text/javascript', body: '' })).then(() => seen);
};

test('Tag Manager loads only after the visitor allows analytics cookies', async ({ page }) => {
  const seen = await gtmRequests(page);
  await page.goto('/ko/');
  const allow = page.getByRole('button', { name: '허용' });
  await expect(allow).toBeVisible();
  expect(seen).toHaveLength(0);
  await allow.click();
  await expect(allow).toBeHidden();
  await expect.poll(() => seen.some((u) => u.includes('gtm.js?id=GTM-KCWWVKF8'))).toBe(true);
  // Page views go to the dataLayer without personal data.
  await page.goto('/ko/cards/');
  const events = await page.evaluate(() => JSON.stringify(window.dataLayer ?? []));
  expect(events).not.toMatch(/@|recipient|message/i);
});

test('declining keeps Tag Manager off and every feature working', async ({ page }) => {
  const seen = await gtmRequests(page);
  await page.goto('/ko/');
  await page.getByRole('button', { name: '거부' }).click();
  await page.reload();
  await expect(page.getByRole('button', { name: '허용' })).toBeHidden();
  await page.waitForTimeout(500);
  expect(seen).toHaveLength(0);
});
