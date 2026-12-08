import { expect, test } from '@playwright/test';

test('pre-rendered category HTML is readable without JavaScript', async ({ request }) => {
  const html = await (await request.get('/ko/good-morning/')).text();
  expect(html).toContain('<title>좋은 아침 인사 이미지');
  expect(html).toContain('rel="canonical" href="https://hellocard365.com/ko/good-morning/"');
  expect(html).toContain('hreflang="en" href="https://hellocard365.com/en/good-morning/"');
  expect(html).toContain('application/ld+json');
  expect(html).toContain('오늘도 건강하고 행복한 하루 보내세요.');
});

test('sitemap and robots', async ({ request }) => {
  const sm = await (await request.get('/sitemap.xml')).text();
  expect((sm.match(/<loc>/g) ?? []).length).toBe(6456); // (7 pages + 36 categories + 495 cards) × 12 languages
  expect(sm).not.toContain('/pricing/');
  expect(sm).not.toContain('/admin');
  const robots = await (await request.get('/robots.txt')).text();
  expect(robots).not.toContain('Disallow:'); // crawlers can read the noindex on the app shell
  expect(robots).toContain('Sitemap: https://hellocard365.com/sitemap.xml');
  const shell = await (await request.get('/index.html')).text();
  expect(shell).toContain('<meta name="robots" content="noindex"');
  expect(sm).not.toContain('<lastmod>');
  expect(sm).toContain('<image:image><image:loc>https://hellocard365.com/cards/');
  expect(sm).toContain('hreflang="x-default" href="https://hellocard365.com/en/"');
});

test('a prerendered card exposes its image and references without JavaScript', async ({ request }) => {
  const response = await request.get('/en/card/good-morning-003/');
  expect(response.ok()).toBe(true);
  const html = await response.text();
  expect(html).not.toContain('<meta name="robots" content="noindex"');
  expect(html).toMatch(/<img src="\/cards\/[^"]+"[^>]* alt="[^"]+" width="1080" height="1080"/);
  expect(html).toContain('"@type":"BreadcrumbList"');
  expect(html).toContain('"@type":"ImageObject"');
  expect(html).toContain('name="twitter:title"');
});

test('favicon.ico is a real icon, not the app page', async ({ request }) => {
  const r = await request.get('/favicon.ico');
  expect(r.status()).toBe(200);
  expect(r.headers()['content-type']).not.toContain('text/html');
  expect((await r.body()).subarray(0, 4)).toEqual(Buffer.from([0, 0, 1, 0]));
});

test('PWA manifest and service worker', async ({ page, request }) => {
  const m = await (await request.get('/manifest.webmanifest')).json();
  expect(m.name).toBe('HelloCard365');
  expect(m.icons.length).toBeGreaterThanOrEqual(3);
  await page.goto('/ko/');
  await expect.poll(() => page.evaluate(async () => !!(await navigator.serviceWorker.getRegistration())), { timeout: 15_000 }).toBe(true);
});

test('home shows a quiet add-to-home-screen card on phones only, and it stays closed', async ({ page }, testInfo) => {
  await page.goto('/ko/');
  const card = page.getByTestId('install-card');
  if (testInfo.project.name === 'desktop') {
    await expect(card).toHaveCount(0);
    return;
  }
  await expect(card).toBeVisible();
  await page.getByTestId('install-close').click();
  await expect(card).toHaveCount(0);
  await page.reload();
  await expect(page.getByRole('heading', { level: 1 })).toBeVisible();
  await expect(card).toHaveCount(0);
});

test('card pages carry their own picture as the link preview (SMS, KakaoTalk, Facebook)', async ({ request }) => {
  const html = await (await request.get('/ko/card/christmas-021/')).text();
  expect(html).toContain('<meta property="og:image" content="https://hellocard365.com/og/photo-xmas-velvet.jpg" />');
  expect(html).not.toContain('og-image.png');
  expect(html).toContain('<meta property="og:description" content="기쁨과 평화가 가득한 따뜻한 성탄절 되세요." />');
  const img = await request.get('/og/photo-xmas-velvet.jpg');
  expect(img.status()).toBe(200);
  expect(img.headers()['content-type']).toContain('image/jpeg');
  // The title does not repeat the category name when the card title is the same.
  const gm = await (await request.get('/ko/card/good-morning-003/')).text();
  expect(gm).not.toMatch(/<title>([^<—]+) — \1 \|/);
});

test('India festival cards: listed all year on the Hindi site, season-gated elsewhere', async ({ page, request }) => {
  const html = await (await request.get('/hi/diwali/')).text();
  expect(html).toContain('href="/hi/card/diwali-001/"');
  await page.goto('/hi/cards/');
  await expect(page.locator('a[href="/hi/diwali/"]').first()).toBeVisible();
  await page.goto('/en/cards/');
  await expect(page.locator('a[href="/en/christmas/"]').first()).toBeVisible();
  await expect(page.locator('a[href="/en/holi/"]')).toHaveCount(0); // Holi (March) is more than two months away in December
});

test('Taiwan site: Traditional Chinese pages tagged zh-Hant-TW, linked as zh-TW/zh-HK', async ({ request }) => {
  const html = await (await request.get('/tw/good-morning/')).text();
  expect(html).toContain('<html lang="zh-Hant-TW">');
  expect(html).toContain('<meta property="og:locale" content="zh_TW" />');
  expect(html).toContain('hreflang="zh-TW" href="https://hellocard365.com/tw/good-morning/"');
  expect(html).toContain('hreflang="zh-HK" href="https://hellocard365.com/tw/good-morning/"');
  expect(html).toContain('hreflang="zh-Hans" href="https://hellocard365.com/zh/good-morning/"');
  expect(html).toContain('早安');
  expect(html).not.toContain('早上好图片');
});

test('a Taiwan browser opens the Traditional Chinese site', async ({ browser }) => {
  const ctx = await browser.newContext({ locale: 'zh-TW' });
  const page = await ctx.newPage();
  await page.goto('/');
  await expect(page).toHaveURL(/\/tw\/$/);
  await expect(page.locator('html')).toHaveAttribute('lang', 'zh-Hant-TW');
  await ctx.close();
});
