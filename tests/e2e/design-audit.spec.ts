import { expect, test } from '@playwright/test';
import AxeBuilder from '@axe-core/playwright';

/**
 * Design audit (작업지시서 §9): 7 widths × key pages in every language.
 * - axe-core WCAG 2.1 A/AA: no serious/critical violations
 * - no horizontal page scroll, no clipped button/label text
 * - interactive targets ≥ 44px (inline text links inside sentences excluded)
 */
const WIDTHS = [360, 390, 430, 768, 1024, 1280, 1440];
const PAGES = ['/ko/', '/en/', '/ko/good-morning/', '/ko/card/love-001/', '/ko/login/', '/ko/my/?tab=receive', '/ko/my/?tab=send', '/ko/favorites/', '/ko/guide/', '/admin',
  ...['ja', 'zh', 'es', 'vi', 'pt', 'id', 'fr', 'th', 'hi', 'tw', 'de', 'it', 'ru', 'tr', 'ms', 'fil', 'bn', 'ar'].flatMap((l) => [`/${l}/`, `/${l}/card/family-001/`, `/${l}/login/`])];

test.describe('design audit', () => {
  test.beforeEach(({}, info) => { test.skip(info.project.name !== 'desktop', 'runs once with explicit viewports'); });

  for (const w of WIDTHS) {
    test(`layout & accessibility @${w}px`, async ({ browser }) => {
      test.setTimeout(300_000); // ~34 pages in 10 languages
      const ctx = await browser.newContext({ viewport: { width: w, height: 860 }, locale: 'ko-KR', isMobile: w < 768, hasTouch: w < 1024 });
      const page = await ctx.newPage();
      const problems: string[] = [];
      for (const url of PAGES) {
        await page.goto(url, { waitUntil: 'networkidle' });
        await page.waitForTimeout(300);

        const overflow = await page.evaluate(() => document.documentElement.scrollWidth - window.innerWidth);
        if (overflow > 1) problems.push(`${url}: horizontal scroll ${overflow}px`);

        const clipped = await page.evaluate(() =>
          [...document.querySelectorAll<HTMLElement>('button, a, label, h1, h2, h3')]
            .filter((el) => el.offsetParent && !el.closest('.sr-only') && getComputedStyle(el).overflowX !== 'auto' && !el.closest('[class*="overflow-x-auto"]') && !el.classList.contains('truncate'))
            .filter((el) => el.scrollWidth - el.clientWidth > 2)
            .map((el) => (el.textContent || '').trim().slice(0, 30)));
        for (const c of clipped) problems.push(`${url}: clipped text "${c}"`);

        const small = await page.evaluate(() =>
          [...document.querySelectorAll<HTMLElement>('main button, main a, header button, header a, header select, nav a')]
            .filter((el) => el.offsetParent && !el.closest('p, li.inline, footer') && getComputedStyle(el).display !== 'inline')
            .map((el) => ({ t: (el.textContent || el.getAttribute('aria-label') || '').trim().slice(0, 25), r: el.getBoundingClientRect() }))
            .filter(({ r }) => r.width > 0 && (r.height < 44 || r.width < 44))
            .map(({ t, r }) => `${t} ${Math.round(r.width)}x${Math.round(r.height)}`));
        for (const s of small) problems.push(`${url}: small target ${s}`);

        const axe = await new AxeBuilder({ page }).withTags(['wcag2a', 'wcag2aa', 'wcag21a', 'wcag21aa']).analyze();
        for (const v of axe.violations.filter((v) => v.impact === 'serious' || v.impact === 'critical'))
          problems.push(`${url}: axe ${v.id} (${v.impact}) ×${v.nodes.length} — ${v.nodes[0]?.target.join(' ')}`);
      }
      await ctx.close();
      expect(problems, problems.join('\n')).toEqual([]);
    });
  }
});
