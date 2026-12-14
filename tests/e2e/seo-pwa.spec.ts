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
  // sitemap.xml is the index of one sitemap per language
  const index = await (await request.get('/sitemap.xml')).text();
  const files = [...index.matchAll(/<loc>https:\/\/hellocard365\.com\/(sitemap-[\w]+\.xml)<\/loc>/g)].map((m) => m[1]);
  expect(files).toHaveLength(20);
  let pages = 0, images = 0;
  for (const f of files) {
    const sm = await (await request.get(`/${f}`)).text();
    pages += (sm.match(/<url>/g) ?? []).length;
    images += (sm.match(/<image:loc>/g) ?? []).length;
    expect(sm).not.toContain('/pricing/');
    expect(sm).not.toContain('/admin');
    expect(sm).toContain('hreflang="x-default"');
  }
  expect(pages).toBe(11200); // (7 pages + 38 categories + 515 cards) × 20 languages
  expect(images).toBeGreaterThan(5940); // every card page's picture, plus the pictures on greeting-type pages
  const robots = await (await request.get('/robots.txt')).text();
  expect(robots).toContain('Disallow: /admin');
  expect(robots).toContain('Disallow: /th/my/'); // every language's private pages
  expect(robots).toContain('Disallow: /hi/my/');
  expect(robots).toContain('Disallow: /tw/my/');
  expect(robots).toContain('Sitemap: https://hellocard365.com/sitemap.xml');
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
  // page loads go to the network first (each page's own HTML, new deploys at once); the cached app page is only the offline fallback
  const sw = await (await request.get('/sw.js')).text();
  expect(sw).not.toContain('createHandlerBoundToURL');
  expect(sw).toContain('NetworkFirst');
});

test('every card page is linked from a list page; language sites link to each other; Naver verification tag', async ({ request }) => {
  const cats = await (await request.get('/ko/good-morning/')).text();
  expect(cats).toContain('href="/ko/card/good-morning-015/"'); // shares a picture with another card
  expect(cats).toContain('href="/tw/good-morning/"');
  expect(cats).toMatch(/<h2>/);
  const all = await (await request.get('/en/cards/')).text();
  expect((all.match(/href="\/en\/card\//g) ?? []).length).toBe(515);
  expect(all).toContain('"@type":"CollectionPage"');
  const home = await (await request.get('/ko/')).text();
  expect(home).toContain('content="c701609638d9ccb6c1dbd5546d565c1f0bb50a4a"');
  expect(home).toContain('"@type":"SearchAction"');
  expect((await request.get('/llms.txt')).status()).toBe(200);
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
  expect(html).not.toContain('og-image.jpg');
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

test('card pictures are real images with a description in the page language (static HTML and the running app)', async ({ page, request }) => {
  const html = await (await request.get('/fr/card/good-morning-001/')).text();
  expect(html).toContain('<img src="/cards/photo-gm-coffee.webp"');
  expect(html).toContain('alt="Bonjour ! — Carte « Bonjour » avec café et une fenêtre"');
  expect(html).toContain('"@type":"ImageObject"');
  expect(html).toContain('href="/fr/card/good-morning-002/"'); // related cards
  expect(html).toContain('<p class="card-about">Carte « Bonjour » avec café et une fenêtre. Envoyez-la'); // visible picture description + how to send
  await page.goto('/fr/card/good-morning-001/');
  const img = page.getByTestId('card-img').first();
  await expect(img).toHaveAttribute('alt', /café et une fenêtre/);
  await expect(img).toHaveAttribute('src', /\/cards\/photo-gm-coffee(-540)?\.webp$/);
  await expect(page.getByTestId('card-about')).toContainText('avec café et une fenêtre. Envoyez-la');
  await page.goto('/pt/good-morning/');
  await expect(page.getByTestId('card-img').first()).toHaveAttribute('alt', /Cartão de “Bom dia” com/);
});

test('Korean RSS feed for Naver: 100 newest cards with picture, date and the public domain', async ({ request }) => {
  const res = await request.get('/rss.xml');
  expect(res.status()).toBe(200);
  const xml = await res.text();
  expect(xml.startsWith('<?xml version="1.0" encoding="UTF-8"?>\n<rss version="2.0"')).toBe(true);
  expect(xml).toContain('<language>ko</language>');
  expect((xml.match(/<item>/g) ?? []).length).toBe(100);
  const links = [...xml.matchAll(/<link>([^<]+)<\/link>/g)].map((m) => m[1]);
  expect(links.every((l) => l.startsWith('https://hellocard365.com/'))).toBe(true);
  expect(xml).toMatch(/<guid isPermaLink="true">https:\/\/hellocard365\.com\/ko\/card\/[\w-]+\/<\/guid>/);
  expect(xml).toMatch(/<pubDate>\w{3}, \d{2} \w{3} \d{4} 00:00:00 \+0900<\/pubDate>/);
  expect(xml).toMatch(/<enclosure url="https:\/\/hellocard365\.com\/cards\/[\w-]+\.webp" length="\d+" type="image\/webp" \/>/);
  expect(xml).toContain('<![CDATA[<p><img src="https://hellocard365.com/cards/');
  const home = await (await request.get('/ko/')).text();
  expect(home).toContain('<link rel="alternate" type="application/rss+xml" title="HelloCard365 매일인사365 RSS" href="https://hellocard365.com/rss.xml" />');
});
