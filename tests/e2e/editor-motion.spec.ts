import { expect, test } from '@playwright/test';

test('detailed editor: emoji sticker + background change + drag layout, then 1080px PNG', async ({ page }) => {
  await page.goto('/ko/card/thanks-001/');
  const main = page.locator('main canvas').first();
  const before = await main.evaluate((c: HTMLCanvasElement) => c.toDataURL());
  await page.getByRole('button', { name: '글자 바꾸기', exact: true }).click();
  await page.getByRole('button', { name: /이모티콘 추가: heart/ }).click();
  // Konva stage appears (lazy chunk) once a sticker is added
  await expect(page.locator('.konvajs-content canvas').first()).toBeVisible({ timeout: 15000 });
  await expect.poll(() => main.evaluate((c: HTMLCanvasElement) => c.toDataURL())).not.toBe(before);
  const withSticker = await main.evaluate((c: HTMLCanvasElement) => c.toDataURL());
  await page.getByRole('button', { name: /배경 그림 바꾸기 night/ }).first().click();
  await expect.poll(() => main.evaluate((c: HTMLCanvasElement) => c.toDataURL())).not.toBe(withSticker);
  // drag the text block on the Konva stage
  const stage = page.locator('.konvajs-content').first();
  const box = (await stage.boundingBox())!;
  await page.mouse.move(box.x + box.width / 2, box.y + box.height * 0.5);
  await page.mouse.down();
  await page.mouse.move(box.x + box.width / 2, box.y + box.height * 0.25, { steps: 8 });
  await page.mouse.up();
  const [download] = await Promise.all([page.waitForEvent('download'), page.locator('[data-action=save], [data-channel=save]').first().click()]);
  const fs = await import('node:fs');
  const buf = fs.readFileSync((await download.path())!);
  expect(buf.readUInt32BE(16)).toBe(1080);
});

test('motion effects can be turned off and the choice is remembered', async ({ page }) => {
  await page.goto('/ko/card/love-001/');
  const fx = page.locator('main canvas[aria-hidden="true"]').first();
  await expect(fx).toHaveCount(1);
  const toggle = page.getByRole('button', { name: '움직임 끄기' }).first();
  await toggle.click();
  await expect(page.getByRole('button', { name: '움직임 켜기' }).first()).toBeVisible();
  await page.reload();
  await expect(page.getByRole('button', { name: '움직임 켜기' }).first()).toBeVisible();
});

test('3D emoji and brand share icons load', async ({ page }) => {
  await page.clock.setFixedTime(new Date('2026-12-04T10:00:00'));
  await page.goto('/ko/');
  const imgs = page.locator('#home-cats img');
  await expect(imgs).toHaveCount(25); // Sankranti (14 Jan) and Republic Day (26 Jan) are within two months
  expect(await imgs.first().evaluate((i: HTMLImageElement) => i.src)).toContain('/emoji/');
  await page.goto('/ko/card/love-001/');
  await expect(page.locator('[data-channel=kakao] svg')).toHaveCount(1);
  await expect(page.locator('[data-channel=whatsapp] svg path')).toHaveCount(1);
});
