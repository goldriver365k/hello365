// Netlify build plugin: after a successful PRODUCTION deploy, ping IndexNow with the pages that changed.
// Compares dist/indexnow-manifest.json with the one the live site still serves (the previous deploy).
// Never fails the build: any problem is only logged.
import { readFileSync } from 'node:fs';
import { changedUrls, submit } from '../../scripts/indexnow.mjs';

const SITE = 'https://hellocard365.com';

export const onSuccess = async ({ constants }) => {
  if (process.env.CONTEXT !== 'production') return console.log('IndexNow: skipped (not a production deploy)');
  try {
    const next = JSON.parse(readFileSync(`${constants.PUBLISH_DIR}/indexnow-manifest.json`, 'utf8'));
    let prev = null;
    try {
      const r = await fetch(`${SITE}/indexnow-manifest.json`, { cache: 'no-store' });
      if (r.ok) prev = await r.json();
    } catch { /* first run: send everything */ }
    const urls = changedUrls(prev, next);
    if (!urls.length) return console.log('IndexNow: no changed pages');
    const statuses = await submit(SITE, urls);
    console.log(`IndexNow: ${urls.length} changed page(s) sent → HTTP ${statuses.join(', ')}`);
  } catch (e) {
    console.log(`IndexNow: not sent (${e instanceof Error ? e.message : e})`);
  }
};
