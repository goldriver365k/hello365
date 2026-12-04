// IndexNow (https://www.indexnow.org): tells Bing, Naver, Yandex, Seznam … which pages changed.
// The key is public by design and is served at https://hellocard365.com/2f455e51b166f916e6ba09e94b23968c.txt (public/).
export const INDEXNOW_KEY = '2f455e51b166f916e6ba09e94b23968c';
export const ENDPOINT = 'https://api.indexnow.org/indexnow'; // shared: one ping reaches every participating engine
const MAX_PER_REQUEST = 10000;

/** URLs whose content hash is new or different from the previous deploy's manifest. */
export function changedUrls(prev, next) {
  return Object.keys(next).filter((u) => !prev || prev[u] !== next[u]);
}

/** POST the URLs in batches. Returns the HTTP statuses (200/202 = accepted). */
export async function submit(site, urls, fetchImpl = fetch) {
  const host = new URL(site).host;
  const statuses = [];
  for (let i = 0; i < urls.length; i += MAX_PER_REQUEST) {
    const res = await fetchImpl(ENDPOINT, {
      method: 'POST',
      headers: { 'Content-Type': 'application/json; charset=utf-8' },
      body: JSON.stringify({ host, key: INDEXNOW_KEY, keyLocation: `${site}/${INDEXNOW_KEY}.txt`, urlList: urls.slice(i, i + MAX_PER_REQUEST) }),
    });
    statuses.push(res.status);
  }
  return statuses;
}

// Manual use: node scripts/indexnow.mjs https://hellocard365.com/ko/ https://hellocard365.com/en/
if (import.meta.url === `file://${process.argv[1]}`) {
  const urls = process.argv.slice(2);
  if (!urls.length) { console.log('usage: node scripts/indexnow.mjs <url> [url…]'); process.exit(1); }
  submit(new URL(urls[0]).origin, urls).then((s) => console.log('IndexNow:', s.join(', ')), (e) => { console.error(e); process.exit(1); });
}
