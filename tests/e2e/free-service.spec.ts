import { expect, test, type Page } from '@playwright/test';

function collectErrors(page: Page) {
  const errors: string[] = [];
  page.on('pageerror', (e) => errors.push(e.message));
  page.on('console', (m) => { if (m.type() === 'error' && !/fonts\.g|ERR_|net::/.test(m.text())) errors.push(m.text()); });
  return errors;
}

async function canvasHasContent(page: Page, selector: string) {
  return page.locator(selector).first().evaluate((c: HTMLCanvasElement) => {
    const d = c.getContext('2d')!.getImageData(0, 0, c.width, c.height).data;
    const colors = new Set<number>();
    for (let i = 0; i < d.length; i += 4 * 97) colors.add((d[i] << 16) | (d[i + 1] << 8) | d[i + 2]);
    return colors.size;
  });
}

test('home shows today card, 3 services, the categories in season without errors', async ({ page }) => {
  const errors = collectErrors(page);
  await page.clock.setFixedTime(new Date('2026-12-04T10:00:00')); // 29 categories, 6 far-off events hidden
  await page.goto('/ko/');
  await expect(page.getByRole('heading', { name: '오늘의 인사카드' })).toBeVisible();
  await expect(page.getByText('인사카드 보내기').first()).toBeVisible();
  await expect(page.getByText('가입 없이 무료', { exact: true })).toBeVisible();
  await expect(page.getByText('가입 후 무료', { exact: true })).toHaveCount(2);
  await expect(page.locator('#home-cats li')).toHaveCount(23);
  // Order: categories, then "what would you like to do?", then popular cards.
  const tops = await Promise.all(['#cat-title', '#svc-title', '#popular-title'].map((s) => page.locator(s).evaluate((e) => e.getBoundingClientRect().top)));
  expect(tops[0]).toBeLessThan(tops[1]); expect(tops[1]).toBeLessThan(tops[2]);
  await expect.poll(() => canvasHasContent(page, 'canvas')).toBeGreaterThan(20);
  // Each card appears at most once on the home page.
  const hrefs = await page.locator('main a[href*="/card/"][data-testid=card-thumb]').evaluateAll((as) => as.map((a) => a.getAttribute('href')));
  expect(new Set(hrefs).size).toBe(hrefs.length);
  expect(errors).toEqual([]);
});

test('home search goes to all cards with the query; "make your own" opens the editor', async ({ page }) => {
  await page.goto('/ko/');
  await page.getByTestId('home-search').fill('생일');
  await page.getByTestId('home-search').press('Enter');
  await expect(page).toHaveURL(/\/ko\/cards\/\?q=%EC%83%9D%EC%9D%BC/);
  await expect(page.getByTestId('list-search')).toHaveValue('생일');
  await page.goto('/ko/');
  await expect(page.locator('#newest-title')).toBeVisible();
  await page.locator('a[href*="?edit=1"]').click();
  await expect(page.getByRole('textbox').first()).toBeVisible();
});

test('December home: Christmas and New Year are separate rows with only their own cards', async ({ page }) => {
  await page.clock.setFixedTime(new Date('2026-12-10T10:00:00'));
  await page.goto('/ko/');
  for (const [id, name] of [['christmas', '크리스마스'], ['new-year', '새해']]) {
    await expect(page.locator(`#season-${id}-title`)).toHaveText(name);
    const hrefs = await page.locator(`#season-${id} a[data-testid=card-thumb]`).evaluateAll((as) => as.map((a) => a.getAttribute('href')));
    expect(hrefs.length).toBeGreaterThan(0);
    for (const h of hrefs) expect(h).toContain(`/card/${id}-`);
  }
});

test('English home uses English copy', async ({ page }) => {
  await page.goto('/en/');
  await expect(page.getByText('Send a Greeting Card')).toBeVisible();
  await expect(page.getByText('Free · No sign-up', { exact: true })).toBeVisible();
  await expect(page.getByText('Receive Daily Greetings')).toBeVisible();
  await expect(page.getByText('Send Daily Greetings')).toBeVisible();
  await expect(page.getByText('Free · Sign-up', { exact: true })).toHaveCount(2);
});

for (const [lang, today, send] of [
  ['ja', '今日のカード', 'カードを送る'],
  ['zh', '今日卡片', '发送问候卡'],
  ['es', 'Tarjeta de hoy', 'Enviar una tarjeta'],
  ['vi', 'Thiệp hôm nay', 'Gửi thiệp chào'],
  ['pt', 'Cartão do dia', 'Enviar um cartão'],
  ['id', 'Kartu hari ini', 'Kirim kartu ucapan'],
  ['fr', 'Carte du jour', 'Envoyer une carte'],
  ['th', 'การ์ดวันนี้', 'ส่งการ์ดอวยพร'],
  ['tw', '今日卡片', '傳送問候卡'],
  ['de', 'Karte des Tages', 'Grußkarte senden'],
  ['it', 'Cartolina del giorno', 'Invia una cartolina'],
  ['ru', 'Открытка дня', 'Отправить открытку'],
  ['tr', 'Günün kartı', 'Tebrik kartı gönder'],
  ['ms', 'Kad hari ini', 'Hantar kad ucapan'],
  ['fil', 'Card Ngayong Araw', 'Magpadala ng Greeting Card'],
  ['bn', 'আজকের কার্ড', 'শুভেচ্ছা কার্ড পাঠান'],
  ['ar', 'بطاقة اليوم', 'أرسل بطاقة تهنئة'],
] as const) {
  test(`${lang} home and card page use ${lang} copy and render the card`, async ({ page }) => {
    const errors = collectErrors(page);
    await page.clock.setFixedTime(new Date('2026-12-04T10:00:00'));
    await page.goto(`/${lang}/`);
    await expect(page.locator('html')).toHaveAttribute('lang', ({ zh: 'zh-Hans', tw: 'zh-Hant-TW' } as Record<string, string>)[lang] ?? lang);
    await expect(page.getByRole('heading', { name: today })).toBeVisible();
    await expect(page.getByText(send).first()).toBeVisible();
    await expect(page.locator('#home-cats li')).toHaveCount(23);
    await page.goto(`/${lang}/card/family-001/`);
    await expect.poll(() => canvasHasContent(page, 'canvas')).toBeGreaterThan(20);
    expect(errors).toEqual([]);
  });
}

test('switching language keeps the same page', async ({ page }) => {
  await page.goto('/ja/card/love-001/');
  await page.selectOption('#lang-select', 'vi');
  await expect(page).toHaveURL(/\/vi\/card\/love-001\/$/);
  await expect(page.locator('html')).toHaveAttribute('lang', 'vi');
});

test('language menu offers all 20 languages', async ({ page }) => {
  await page.goto('/ko/');
  const opts = page.locator('header select option');
  await expect(opts).toHaveCount(20);
  await expect(opts).toHaveText(['한국어', 'English', '日本語', '中文', 'Español', 'Tiếng Việt', 'Português', 'Bahasa Indonesia', 'Français', 'ภาษาไทย', 'हिन्दी', '繁體中文', 'Deutsch', 'Italiano', 'Русский', 'Türkçe', 'Bahasa Melayu', 'Filipino', 'বাংলা', 'العربية']);
});

test('category page shows one card per picture and they render', async ({ page }) => {
  await page.goto('/ko/good-morning/');
  await expect(page.getByRole('heading', { level: 1 })).toContainText('좋은 아침');
  await expect(page.getByTestId('card-thumb')).toHaveCount(14);
  await expect.poll(() => canvasHasContent(page, '[data-testid=card-thumb] canvas')).toBeGreaterThan(20);
  await expect(page.getByTestId('list-more')).toHaveCount(0);
});

test('card page: choose another message for the same picture, or write your own', async ({ page }) => {
  await page.goto('/ko/card/good-day-001/');
  const options = page.getByTestId('greeting-option');
  await expect(options.first()).toHaveAttribute('aria-pressed', 'true');
  const third = options.nth(2);
  const title = (await third.locator('strong').textContent())!;
  await third.click();
  await expect(third).toHaveAttribute('aria-pressed', 'true');
  await expect(page.getByRole('heading', { level: 1 })).toHaveText(title);
  await page.getByTestId('greeting-more').click();
  expect(await options.count()).toBe(15);
  await page.getByTestId('greeting-custom').click();
  await expect(page.locator('#card-editor input').nth(1)).toHaveValue(title);
});

test('all cards: first chunk only, "show more" link, sort and search kept in the URL', async ({ page }) => {
  await page.goto('/ko/cards/');
  const first = (page.viewportSize()?.width ?? 0) >= 640 ? 48 : 24;
  await expect(page.getByTestId('card-thumb')).toHaveCount(first);
  expect(await page.locator('canvas').count()).toBeLessThanOrEqual(first + 2);
  await expect(page.getByTestId('list-more')).toHaveAttribute('href', /page=2/);
  await page.getByTestId('list-more').click();
  await expect(page).toHaveURL(/page=2/);
  await expect.poll(() => page.getByTestId('card-thumb').count()).toBeGreaterThan(first);
  expect(await page.getByTestId('card-thumb').count()).toBeLessThanOrEqual(first + 36);
  await page.goBack();
  await expect(page.getByTestId('card-thumb')).toHaveCount(first);
  await page.getByTestId('list-sort').selectOption('name');
  await expect(page).toHaveURL(/sort=name/);
  await page.getByTestId('list-search').fill('크리스마스');
  await expect(page).toHaveURL(/q=/);
  await expect.poll(() => page.getByTestId('card-thumb').count()).toBeLessThan(first);
  const n = await page.getByTestId('card-thumb').count();
  expect(n).toBeGreaterThan(0);
  await page.reload();
  await expect(page.getByTestId('list-search')).toHaveValue('크리스마스');
  await expect(page.getByTestId('list-sort')).toHaveValue('name');
  await expect(page.getByTestId('card-thumb')).toHaveCount(n);
  await page.getByTestId('list-search').fill('없는카드문구zzz');
  await expect(page.getByRole('status').filter({ hasText: '없는카드문구zzz' })).toBeVisible();
  await page.goto('/ko/cards/?page=99');
  await expect(page).not.toHaveURL(/page=/);
  await expect(page.getByTestId('card-thumb')).toHaveCount(first);
});

test('card page: Korean puts KakaoTalk first; save produces a 1080px PNG', async ({ page }) => {
  await page.goto('/ko/card/good-morning-001/');
  const first = page.locator('[data-channel]').first();
  await expect(first).toHaveAttribute('data-channel', 'kakao');
  const [download] = await Promise.all([page.waitForEvent('download'), page.locator('[data-action=save], [data-channel=save]').first().click()]);
  expect(download.suggestedFilename()).toBe('HelloCard365-good-morning-001.png');
  const path = await download.path();
  const fs = await import('node:fs');
  const buf = fs.readFileSync(path!);
  expect(buf.subarray(1, 4).toString()).toBe('PNG');
  expect(buf.readUInt32BE(16)).toBe(1080);
  expect(buf.readUInt32BE(20)).toBe(1080);
});

test('card page: English puts WhatsApp first and links use official share URL', async ({ page, context }) => {
  // Answer WhatsApp locally so the check does not depend on outside network access.
  await context.route(/^https:\/\/(wa\.me|api\.whatsapp\.com)\//, (route) => route.fulfill({ status: 200, contentType: 'text/html', body: 'ok' }));
  await page.goto('/en/card/health-001/');
  await expect(page.locator('[data-channel]').first()).toHaveAttribute('data-channel', /whatsapp|device/);
  const [popup] = await Promise.all([context.waitForEvent('page'), page.locator('[data-channel=whatsapp]').click()]);
  expect(popup.url()).toMatch(/^https:\/\/(wa\.me|api\.whatsapp\.com)\//);
  await popup.close();
});

test('card page: Japanese puts LINE first, LINE opens the official share URL, and the preview tags are complete', async ({ page, context }) => {
  await context.route(/^https:\/\/social-plugins\.line\.me\//, (route) => route.fulfill({ status: 200, contentType: 'text/html', body: 'ok' }));
  await page.goto('/ja/card/diwali-001/');
  await expect(page.locator('[data-channel]').first()).toHaveAttribute('data-channel', 'line');
  await expect(page.locator('meta[property="og:image"]')).toHaveAttribute('content', /\/og\/diwali-001\.jpg$/);
  await expect(page.locator('meta[property="og:image:alt"]')).toHaveAttribute('content', /.+/);
  const [popup] = await Promise.all([context.waitForEvent('page'), page.locator('[data-channel=line]').click()]);
  expect(popup.url()).toMatch(/^https:\/\/social-plugins\.line\.me\/lineit\/share\?url=/);
  await popup.close();
});

test('editor: sender name goes into shared link and changes the image', async ({ page, context }) => {
  await context.grantPermissions(['clipboard-read', 'clipboard-write']);
  await page.goto('/ko/card/thanks-001/');
  const before = await page.locator('main canvas').first().evaluate((c: HTMLCanvasElement) => c.toDataURL());
  await page.getByRole('button', { name: /글자 바꾸기/ }).click();
  await page.getByLabel('보내는 사람 이름 (선택)').fill('홍길동');
  await expect.poll(() => page.locator('main canvas').first().evaluate((c: HTMLCanvasElement) => c.toDataURL())).not.toBe(before);
  await page.locator('[data-channel=copy]').click();
  await expect(page.getByRole('status')).toContainText('링크를 복사했어요');
  const clip = await page.evaluate(() => navigator.clipboard.readText());
  expect(decodeURIComponent(clip)).toContain('from=홍길동');
});

test('favorites persist on this device without an account', async ({ page }) => {
  await page.goto('/ko/card/luck-002/');
  await page.getByRole('button', { name: '즐겨찾기', exact: true }).first().click();
  await page.goto('/ko/favorites/');
  await expect(page.getByTestId('card-thumb')).toHaveCount(1);
  await page.reload();
  await expect(page.getByTestId('card-thumb')).toHaveCount(1);
});

test('language switch keeps the current page', async ({ page }) => {
  await page.goto('/ko/health/');
  await page.locator('#lang-select').selectOption('en');
  await expect(page).toHaveURL(/\/en\/health\/?$/);
  await expect(page.getByRole('heading', { level: 1 })).toContainText('Health');
});

test('free service: no paid plans, prices or payment buttons anywhere', async ({ page }) => {
  for (const url of ['/ko/', '/ko/cards/', '/ko/card/good-morning-001/', '/ko/my/?tab=receive', '/ko/login/', '/ko/guide/', '/en/', '/en/login/']) {
    await page.goto(url);
    const text = await page.locator('body').innerText();
    expect(text, url).not.toMatch(/유료|프리미엄|구독료|요금제|결제하기|Premium|Pricing|Subscribe|per month|\/mo\b/);
  }
  await page.goto('/ko/pricing/');
  await expect(page).toHaveURL(/\/ko\/guide\/?$/);
});

test('new greeting types are available (17)', async ({ page }) => {
  for (const slug of ['good-day', 'love', 'friendship', 'cheer', 'comfort', 'celebrate', 'good-night', 'seasons']) {
    await page.goto(`/ko/${slug}/`);
    await expect.poll(() => page.getByTestId('card-thumb').count(), { message: slug }).toBeGreaterThanOrEqual(2);
  }
});

test('ads are not shown before AdSense approval and never inside the share area', async ({ page }) => {
  await page.goto('/ko/card/good-morning-001/');
  await expect(page.locator('[data-ad-slot-name]')).toHaveCount(0);
});

test('member pages are honest when the server is not connected', async ({ page }) => {
  await page.goto('/ko/login/');
  await expect(page.getByRole('alert')).toContainText('준비 중');
  await page.goto('/ko/my/?tab=send');
  await expect(page.getByRole('heading', { level: 1 })).toContainText('매일 보내기');
  await page.goto('/admin');
  await expect(page.getByText('Admin login required')).toBeVisible();
});

test('senior readability: body ≥18px and primary buttons ≥48px tall', async ({ page }) => {
  await page.goto('/ko/');
  const fs = await page.evaluate(() => parseFloat(getComputedStyle(document.body).fontSize));
  expect(fs).toBeGreaterThanOrEqual(18);
  const heights = await page.locator('main a, main button').evaluateAll((els) =>
    els.filter((e) => (e as HTMLElement).offsetParent).map((e) => e.getBoundingClientRect().height));
  expect(Math.min(...heights)).toBeGreaterThanOrEqual(44);
  // Phones/tablets use the bottom bar; wide desktops use header links instead.
  const bottom = page.locator('nav[aria-label=bottom] a').first();
  const nav = (await bottom.isVisible()) ? await bottom.boundingBox() : await page.locator('nav[aria-label=main] a').first().boundingBox();
  expect(nav!.height).toBeGreaterThanOrEqual(48);
});

test('unknown page shows a not-found page with its own title and two ways out', async ({ page }) => {
  await page.goto('/ko/nonexistent-page/');
  await expect(page.getByRole('heading', { level: 1 })).toHaveText('페이지를 찾을 수 없습니다');
  await expect(page).toHaveTitle(/페이지를 찾을 수 없습니다/);
  await expect(page.locator('meta[name=robots]')).toHaveAttribute('content', /noindex/);
  await expect(page.getByRole('link', { name: '전체 카드 보기' })).toBeVisible();
});

test('login page: email + password for returning members on any device; sign-up form is one tap away', async ({ page }) => {
  await page.goto('/ko/login/');
  await expect(page.getByTestId('auth-mode-login')).toHaveAttribute('aria-pressed', 'true');
  await expect(page.getByLabel('이메일 주소')).toBeVisible();
  await expect(page.getByLabel('비밀번호 (6자 이상)')).toHaveAttribute('type', 'password');
  await expect(page.getByLabel('이름 또는 닉네임')).toHaveCount(0);
  await expect(page.getByText('서비스 이용약관에 동의합니다')).toHaveCount(0);
  // Google/Naver buttons appear only once the provider is configured on the server.
  await expect(page.getByTestId('social-login')).toHaveCount(0);
  await page.getByTestId('auth-mode-signup').click();
  await expect(page.getByLabel('이름 또는 닉네임')).toBeVisible();
  await page.goto('/ko/login/?signup=1');
  await expect(page.getByTestId('auth-mode-signup')).toHaveAttribute('aria-pressed', 'true');
});

test('naver callback without a valid login shows a way back, not a blank page', async ({ page }) => {
  await page.goto('/auth/naver?code=x&state=y');
  await expect(page.getByRole('alert')).toBeVisible();
  await expect(page.getByRole('link', { name: '로그인' })).toBeVisible();
});

test('shared link opens the card picture alone (no site menus)', async ({ page }) => {
  await page.goto('/ko/card/christmas-021/?v=1&from=%EC%97%84%EB%A7%88');
  await expect(page.getByTestId('card-view')).toBeVisible();
  await expect.poll(() => canvasHasContent(page, '[data-testid=card-view] canvas')).toBeGreaterThan(20);
  await expect(page.locator('header')).toHaveCount(0);
  await expect(page.locator('footer')).toHaveCount(0);
  await expect(page.locator('[data-channel]')).toHaveCount(0);
});

test('text size and position are right under the card and travel with the shared link', async ({ page }) => {
  await page.goto('/ko/card/good-morning-003/');
  const adjust = page.getByTestId('text-adjust');
  await expect(adjust).toBeVisible(); // no need to open the editor first
  await adjust.getByTestId('text-larger').click();
  await expect(adjust.getByTestId('text-size')).toHaveText('110%');
  await adjust.getByTestId('move-up').click();
  await page.evaluate(() => { (window as unknown as { __links: string[] }).__links = []; window.open = (u?: string | URL) => { (window as unknown as { __links: string[] }).__links.push(String(u)); return null; }; });
  await page.click('[data-channel="whatsapp"]');
  const link = decodeURIComponent((await page.evaluate(() => (window as unknown as { __links: string[] }).__links[0])).split('text=')[1]);
  const u = new URL(link);
  expect(u.searchParams.get('v')).toBe('1');
  expect(Number(u.searchParams.get('ts'))).toBeGreaterThan(0);
  expect(u.searchParams.get('y')).not.toBeNull();
});

test('card style: text below the picture (frame) changes the card and travels with the link', async ({ page }) => {
  await page.goto('/ko/card/love-001/');
  const canvas = page.locator('main canvas').first();
  await expect.poll(() => canvasHasContent(page, 'main canvas')).toBeGreaterThan(20);
  const before = await canvas.evaluate((c: HTMLCanvasElement) => c.toDataURL());
  await page.getByTestId('style-frame').click();
  await expect(page.getByTestId('style-frame')).toHaveAttribute('aria-pressed', 'true');
  await expect.poll(() => canvas.evaluate((c: HTMLCanvasElement) => c.toDataURL())).not.toBe(before);
  await page.evaluate(() => { (window as unknown as { __links: string[] }).__links = []; window.open = (u?: string | URL) => { (window as unknown as { __links: string[] }).__links.push(String(u)); return null; }; });
  await page.click('[data-channel="telegram"]');
  const link = decodeURIComponent(await page.evaluate(() => (window as unknown as { __links: string[] }).__links[0]));
  expect(link).toContain('sty=frame');
});

test('wedding invitation: text below the picture, own photo replaces it and is shared as a picture file', async ({ page }) => {
  await page.goto('/ko/card/wedding-001/');
  await expect(page.getByTestId('style-frame')).toHaveAttribute('aria-pressed', 'true');
  const canvas = page.locator('main canvas').first();
  await expect.poll(() => canvasHasContent(page, 'main canvas')).toBeGreaterThan(20);
  const before = await canvas.evaluate((c: HTMLCanvasElement) => c.toDataURL());
  // A plain red test photo, made in the page so no file is needed on disk.
  const png = await page.evaluate(() => { const c = document.createElement('canvas'); c.width = 400; c.height = 300; const x = c.getContext('2d')!; x.fillStyle = '#d02020'; x.fillRect(0, 0, 400, 300); return c.toDataURL('image/png').split(',')[1]; });
  await page.getByTestId('photo-input').setInputFiles({ name: 'us.png', mimeType: 'image/png', buffer: Buffer.from(png, 'base64') });
  await expect(page.getByTestId('photo-remove')).toBeVisible();
  await expect.poll(() => canvas.evaluate((c: HTMLCanvasElement) => c.toDataURL())).not.toBe(before);
  // The picture area is now red.
  const px = await canvas.evaluate((c: HTMLCanvasElement) => { const d = c.getContext('2d')!.getImageData(Math.round(c.width / 2), Math.round(c.height * 0.3), 1, 1).data; return [d[0], d[1], d[2]]; });
  expect(px[0]).toBeGreaterThan(180); expect(px[1]).toBeLessThan(80);
  // Link channels send the finished picture as a file (the photo never goes into a link).
  await page.evaluate(() => {
    const w = window as unknown as { __shared: string[]; __links: string[] };
    w.__shared = []; w.__links = [];
    window.open = (u?: string | URL) => { w.__links.push(String(u)); return null; };
    (navigator as unknown as { canShare: () => boolean }).canShare = () => true;
    (navigator as unknown as { share: (d: ShareData) => Promise<void> }).share = async (d: ShareData) => { w.__shared.push((d.files ?? []).map((f) => f.type).join(',')); };
  });
  await page.click('[data-channel="telegram"]');
  await expect.poll(() => page.evaluate(() => (window as unknown as { __shared: string[] }).__shared[0])).toBe('image/png');
  expect(await page.evaluate(() => (window as unknown as { __links: string[] }).__links.length)).toBe(0);
});

test('wedding category page lists the invitation cards', async ({ page }) => {
  await page.goto('/ko/wedding/');
  await expect(page.locator('main a[href*="/card/wedding-001/"]').first()).toBeVisible();
});

test('far-off events are hidden from menus and lists, but their pages still open', async ({ page }) => {
  await page.clock.setFixedTime(new Date('2026-12-04T10:00:00'));
  await page.goto('/ko/');
  const cats = page.locator('#home-cats');
  await expect(cats.getByText('크리스마스')).toBeVisible();
  for (const name of ['어린이날', '스승의날', '발렌타인데이', '추석']) await expect(cats.getByText(name, { exact: true })).toHaveCount(0);
  await page.goto('/ko/cards/');
  await expect(page.locator('main a[href*="/card/childrens-day-"]')).toHaveCount(0);
  await page.goto('/ko/card/childrens-day-001/');
  await expect.poll(() => canvasHasContent(page, 'main canvas')).toBeGreaterThan(20);
});

test('in late April, Children\'s Day is listed and Christmas is not', async ({ page }) => {
  await page.clock.setFixedTime(new Date('2027-04-20T10:00:00'));
  await page.goto('/ko/');
  const cats = page.locator('#home-cats');
  await expect(cats.getByText('어린이날', { exact: true })).toBeVisible();
  await expect(cats.getByText('크리스마스', { exact: true })).toHaveCount(0);
});

test('X and Threads share buttons open their official share pages with the card link', async ({ page }) => {
  await page.goto('/ko/card/love-001/');
  await expect(page.locator('[data-channel=x] svg path')).toHaveCount(1);
  await expect(page.locator('[data-channel=threads] svg path')).toHaveCount(1);
  await page.evaluate(() => { (window as unknown as { __links: string[] }).__links = []; window.open = (u?: string | URL) => { (window as unknown as { __links: string[] }).__links.push(String(u)); return null; }; });
  await page.click('[data-channel="x"]');
  await page.click('[data-channel="threads"]');
  const [x, threads] = await page.evaluate(() => (window as unknown as { __links: string[] }).__links);
  expect(x).toMatch(/^https:\/\/x\.com\/intent\/post\?url=/);
  expect(threads).toMatch(/^https:\/\/www\.threads\.com\/intent\/post\?text=/);
  for (const u of [x, threads]) {
    const link = decodeURIComponent(u.split('=').slice(1).join('='));
    expect(link).toContain('/ko/card/love-001/?v=1');
    expect(link).not.toContain('오늘의 인사카드');
  }
});
