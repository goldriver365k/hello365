// Renders PNG icons / OG image from SVG using the locally installed Playwright Chromium.
// Run locally (not on Netlify): npm run icons
import { chromium } from 'playwright';
import { readFileSync, mkdirSync } from 'node:fs';

// The owner's logo mark (233×188, transparent PNG cut out from the supplied artwork).
const markSrc = `data:image/png;base64,${readFileSync(new URL('../public/brand/mark.png', import.meta.url)).toString('base64')}`;
const mark = `<svg viewBox="0 0 233 233" xmlns="http://www.w3.org/2000/svg"><image y="22" width="233" height="188" href="${markSrc}"/></svg>`;
const logoFont = `data:font/woff2;base64,${readFileSync(new URL('../public/fonts/montserrat-logo-700.woff2', import.meta.url)).toString('base64')}`;
mkdirSync(new URL('../public/icons/', import.meta.url), { recursive: true });
const browser = await chromium.launch();
const page = await browser.newPage();

async function shot(html, w, h, out) {
  await page.setViewportSize({ width: w, height: h });
  await page.setContent(`<!doctype html><html><head><link href="https://fonts.googleapis.com/css2?family=Noto+Sans+KR:wght@700;800&display=swap" rel="stylesheet"><style>@font-face{font-family:'HC Logo';src:url(${logoFont}) format('woff2');font-weight:700}html,body{margin:0;width:${w}px;height:${h}px;overflow:hidden}</style></head><body>${html}</body></html>`);
  await page.waitForTimeout(400);
  await page.screenshot({ path: new URL(`../public/${out}`, import.meta.url).pathname, omitBackground: false });
}
const icon = (pad, bg = '#FFFCF5') => (s) =>
  `<div style="width:${s}px;height:${s}px;background:${bg};display:flex;align-items:center;justify-content:center"><div style="width:${s - pad * 2}px;height:${s - pad * 2}px">${mark.replace('<svg ', '<svg width="100%" height="100%" ')}</div></div>`;

for (const [s, name] of [[192, 'icons/icon-192.png'], [512, 'icons/icon-512.png'], [180, 'icons/apple-touch-icon.png'], [32, 'icons/favicon-32.png'], [48, 'icons/favicon-48.png'], [96, 'icons/favicon-96x96.png']]) {
  await shot(icon(Math.round(s * 0.08))(s), s, s, name);
}
await shot(icon(Math.round(512 * 0.2), '#FFF2D6')(512), 512, 512, 'icons/icon-maskable-512.png');
await shot(
  `<div style="width:1200px;height:630px;background:linear-gradient(160deg,#FFE3B3,#FFFCF5 55%,#F5E5C8);display:flex;align-items:center;justify-content:center;gap:48px;font-family:'Noto Sans KR',sans-serif">
     <div style="width:260px;height:260px">${mark.replace('<svg ', '<svg width="100%" height="100%" ')}</div>
     <div><div style="font-family:'HC Logo';font-size:92px;font-weight:700;color:#1B3354;letter-spacing:-2px">hellocard<span style="color:#B9924E">365</span></div>
     <div style="font-size:40px;color:#5B4A33;margin-top:12px">Share a little happiness, every day.</div>
     <div style="font-size:40px;color:#5B4A33;margin-top:6px">매일 전하는 작은 인사, 커지는 행복.</div></div></div>`,
  1200, 630, 'og-image.png');
// DigiStep365 promo banner (제30장)
await shot(
  `<div style="width:728px;height:90px;background:#E9A23B;display:flex;align-items:center;gap:16px;padding:0 20px;box-sizing:border-box;font-family:'Noto Sans KR',sans-serif;color:#fff">
     <div style="width:64px;height:64px;background:#fff;border-radius:12px;padding:4px;box-sizing:border-box">${mark.replace('<svg ', '<svg width="100%" height="100%" ')}</div>
     <div><div style="font-size:24px;font-weight:800">매일 아침 소중한 사람에게 따뜻한 인사를 보내세요.</div><div style="font-size:18px">무료 인사카드 서비스 HelloCard365</div></div></div>`,
  728, 90, 'brand/digistep-banner-728x90.png');
await browser.close();
console.log('icons rendered');
