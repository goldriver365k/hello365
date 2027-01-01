import { expect, test } from '@playwright/test';

// The HelloLife365 sign-up endpoint is always mocked here — tests never add rows to the real member list.
const HL = 'https://uffrpnqfmecwzwuauktn.supabase.co/rest/v1/signups';

test('home HelloLife365 box adds the visitor to the HelloLife365 list', async ({ page }) => {
  const bodies: Record<string, unknown>[] = [];
  await page.route(HL, async (route) => {
    expect(route.request().headers().apikey).toMatch(/^sb_publishable_/);
    bodies.push(route.request().postDataJSON());
    await route.fulfill({ status: 201, body: '' });
  });
  await page.goto('/ko/');
  const box = page.getByTestId('hellolife-join');
  await expect(box.getByRole('heading', { name: '무료 회원가입' })).toBeVisible();
  // HelloLife365 itself is only a shortcut.
  await expect(page.getByTestId('home-search')).toHaveCount(0);
  await expect(page.getByTestId('hl-visit')).toHaveAttribute('href', 'https://hellolife365.com/');
  // At the very bottom of the home page, after the popular cards.
  const [popTop, boxTop] = await Promise.all(['#popular-title', '[data-testid=hellolife-join]'].map((q) => page.locator(q).evaluate((e) => e.getBoundingClientRect().top)));
  expect(boxTop).toBeGreaterThan(popTop);
  await box.getByTestId('hl-submit').click();
  await expect(page.getByTestId('hl-msg')).toHaveText('이름을 입력해 주세요.');
  await page.getByTestId('hl-name').fill('홍길동');
  await page.getByTestId('hl-contact').fill('Hong@Example.com');
  await box.getByTestId('hl-submit').click();
  await expect(page.getByTestId('hl-msg')).toHaveText('홍길동님, 가입해 주셔서 감사합니다!');
  expect(bodies).toEqual([{ name: '홍길동', email: 'hong@example.com', phone: null, lang: 'ko', source: 'hellocard365' }]);
  // Remembered in this browser: the box says "already joined" next time.
  await page.reload();
  await expect(page.getByTestId('hl-msg')).toHaveText('홍길동님, 이미 가입해 주셨어요. 감사합니다!');
  await expect(page.getByTestId('hl-submit')).toHaveCount(0);
});

test('phone numbers get the country code; a repeat sign-up is "already joined"', async ({ page }) => {
  const bodies: Record<string, unknown>[] = [];
  await page.route(HL, async (route) => { bodies.push(route.request().postDataJSON()); await route.fulfill({ status: 409, body: '{}' }); });
  await page.goto('/zh/');
  await page.getByTestId('hl-name').fill('Li');
  await page.getByTestId('hl-contact').fill('+86 138 0000 1234');
  await page.getByTestId('hl-submit').click();
  await expect(page.getByTestId('hl-msg')).toContainText('Li');
  expect(bodies[0]).toMatchObject({ phone: '+8613800001234', email: null, lang: 'zhs', source: 'hellocard365' });
});

test('sign-up screen says a new account also joins HelloLife365', async ({ page }) => {
  await page.goto('/en/login/');
  await page.getByTestId('auth-mode-signup').click();
  await expect(page.getByTestId('hl-note')).toContainText('HelloLife365');
});
