// SEO audit of the built site (dist/): what search engines read in the static HTML, before any script runs.
// usage: node scripts/seo-audit.mjs [--json out.json]
// Counts pages, titles, canonicals, hreflang, images (<img> + alt), image sitemap entries and broken image paths.
import { readFileSync, readdirSync, statSync, existsSync, writeFileSync } from 'node:fs';
import { join } from 'node:path';

const dist = new URL('../dist/', import.meta.url).pathname;
const SITE = (process.env.VITE_SITE_URL || process.env.SITE_URL || 'https://hellocard365.com').replace(/\/$/, '');
const locales = JSON.parse(readFileSync(new URL('../src/data/locales.json', import.meta.url), 'utf8'));
const LANGS = Object.keys(locales);
const expectHreflang = new Set([...LANGS.flatMap((l) => locales[l].hreflang ?? [l]), 'x-default']);

function walk(dir, out = []) {
  for (const f of readdirSync(dir)) {
    const p = join(dir, f);
    if (statSync(p).isDirectory()) walk(p, out);
    else if (f === 'index.html') out.push(p);
  }
  return out;
}
const attr = (tag, name) => tag.match(new RegExp(`${name}="([^"]*)"`))?.[1];
const pages = LANGS.flatMap((l) => (existsSync(`${dist}${l}`) ? walk(`${dist}${l}`) : []));

const r = {
  pages: pages.length, indexable: 0, noindex: 0, missingTitle: 0, missingDescription: 0, missingH1: 0,
  canonicalErrors: [], htmlLangErrors: [], hreflangErrors: [], duplicateTitles: 0, duplicateTitleExamples: [],
  imgTags: 0, imgWithAlt: 0, imgEmptyAlt: 0, imgBroken: [], pagesWithImg: 0, cardPages: 0, cardPagesWithImg: 0,
  imageObjectLd: 0, perLang: {},
};
const titles = {};
for (const file of pages) {
  const html = readFileSync(file, 'utf8');
  const rel = file.slice(dist.length).replace(/index\.html$/, '');
  const lang = rel.split('/')[0];
  const url = `${SITE}/${rel}`;
  const pl = (r.perLang[lang] ??= { pages: 0, withImg: 0, imgs: 0, alt: 0, title: 0, description: 0, canonicalOk: 0, hreflangOk: 0 });
  pl.pages++;
  const robots = html.match(/<meta name="robots" content="([^"]*)"/)?.[1] ?? '';
  if (/noindex/.test(robots)) { r.noindex++; continue; }
  r.indexable++;
  const title = html.match(/<title>([^<]*)<\/title>/)?.[1] ?? '';
  if (!title) r.missingTitle++; else pl.title++;
  (titles[lang] ??= {})[title] = [...(titles[lang][title] ?? []), rel];
  const desc = html.match(/<meta name="description" content="([^"]*)"/)?.[1] ?? '';
  if (!desc) r.missingDescription++; else pl.description++;
  if (!/<h1[\s>]/.test(html)) r.missingH1++;
  const canon = html.match(/<link rel="canonical" href="([^"]*)"/)?.[1];
  if (canon !== url) r.canonicalErrors.push(`${rel} → ${canon}`); else pl.canonicalOk++;
  const htmlLang = html.match(/<html lang="([^"]*)"/)?.[1];
  if (htmlLang !== (locales[lang].htmlLang ?? lang)) r.htmlLangErrors.push(`${rel}: ${htmlLang}`);
  // hreflang: every language + x-default, each pointing at the same path in that language, and that page exists
  const alts = [...html.matchAll(/<link rel="alternate" hreflang="([^"]+)" href="([^"]+)"/g)].map((m) => [m[1], m[2]]);
  const got = new Set(alts.map((a) => a[0]));
  const rest = rel.slice(lang.length + 1);
  let ok = [...expectHreflang].every((h) => got.has(h));
  for (const [, href] of alts) {
    const p = href.replace(SITE + '/', '');
    if (!p.endsWith(rest) || !existsSync(`${dist}${p}index.html`)) ok = false;
  }
  if (!alts.some(([h, href]) => href === url && (locales[lang].hreflang ?? [lang]).includes(h))) ok = false; // self reference
  if (!ok) r.hreflangErrors.push(rel); else pl.hreflangOk++;
  // images in the static HTML (inside the prerendered body, i.e. what a crawler sees without running scripts)
  const imgs = [...html.matchAll(/<img\b[^>]*>/g)].map((m) => m[0]);
  if (imgs.length) { r.pagesWithImg++; pl.withImg++; }
  const isCard = rest.startsWith('card/');
  if (isCard) { r.cardPages++; if (imgs.length) r.cardPagesWithImg++; }
  for (const tag of imgs) {
    r.imgTags++; pl.imgs++;
    const alt = attr(tag, 'alt');
    if (alt) { r.imgWithAlt++; pl.alt++; } else r.imgEmptyAlt++;
    const src = attr(tag, 'src') ?? '';
    const path = src.replace(SITE, '').replace(/^\//, '').split('?')[0];
    if (src.startsWith('/') || src.startsWith(SITE)) { if (!existsSync(`${dist}${path}`)) r.imgBroken.push(`${rel}: ${src}`); }
  }
  if (/"@type":"ImageObject"/.test(html)) r.imageObjectLd++;
}
for (const [lang, m] of Object.entries(titles)) for (const [t, list] of Object.entries(m)) if (list.length > 1) {
  r.duplicateTitles += list.length;
  if (r.duplicateTitleExamples.length < 8) r.duplicateTitleExamples.push(`${lang}: "${t}" ×${list.length}`);
}
// sitemaps: every file named sitemap*.xml
const sitemapFiles = readdirSync(dist).filter((f) => /^sitemap.*\.xml$/.test(f));
let sitemapUrls = 0, sitemapImages = 0;
for (const f of sitemapFiles) {
  const x = readFileSync(`${dist}${f}`, 'utf8');
  sitemapUrls += (x.match(/<url>/g) ?? []).length;
  sitemapImages += (x.match(/<image:image>/g) ?? []).length;
}
// orphan card pages: no link from the language's list pages (home, all cards, greeting types)
let orphanCards = 0;
for (const lang of LANGS) {
  const cardIds = readdirSync(`${dist}${lang}/card`);
  const linked = new Set();
  for (const d of readdirSync(`${dist}${lang}`)) {
    if (d === 'card' || !existsSync(`${dist}${lang}/${d}/index.html`)) continue;
    for (const m of readFileSync(`${dist}${lang}/${d}/index.html`, 'utf8').matchAll(new RegExp(`href="/${lang}/card/([\\w-]+)/"`, 'g'))) linked.add(m[1]);
  }
  orphanCards += cardIds.filter((id) => !linked.has(id)).length;
}
const robots = existsSync(`${dist}robots.txt`) ? readFileSync(`${dist}robots.txt`, 'utf8') : '';
const cardFiles = readdirSync(`${dist}cards`).filter((f) => f.endsWith('.webp') && !f.endsWith('-540.webp'));
// pictures used by cards that have no motif list yet (their alt text falls back to the greeting type only)
const motifs = JSON.parse(readFileSync(new URL('../src/data/imageMotifs.json', import.meta.url), 'utf8'));
const usedPictures = [...new Set(JSON.parse(readFileSync(new URL('../src/data/cards.json', import.meta.url), 'utf8')).map((c) => c.image).filter(Boolean))];
const undescribed = usedPictures.filter((i) => !motifs[i.split('/').pop().replace(/\.[a-z]+$/, '')]);
const summary = {
  pages: r.pages, indexable: r.indexable, noindex: r.noindex,
  sitemapFiles, sitemapUrls, sitemapImages,
  pictures: cardFiles.length, picturesUsed: usedPictures.length, picturesWithoutDescription: undescribed.length,
  imgTags: r.imgTags, imgAltRate: r.imgTags ? +(100 * r.imgWithAlt / r.imgTags).toFixed(1) : 0,
  pagesWithImg: r.pagesWithImg, cardPages: r.cardPages, cardPagesWithImg: r.cardPagesWithImg,
  imageObjectLd: r.imageObjectLd, imgBroken: r.imgBroken.length,
  missingTitle: r.missingTitle, missingDescription: r.missingDescription, missingH1: r.missingH1,
  orphanCards,
  duplicateTitles: r.duplicateTitles, duplicateTitleExamples: r.duplicateTitleExamples,
  canonicalErrors: r.canonicalErrors.length, htmlLangErrors: r.htmlLangErrors.length, hreflangErrors: r.hreflangErrors.length,
  robotsBlocksImages: /Disallow:\s*\/(cards|og)\b/.test(robots) || /noimageindex/.test(robots),
  robotsSitemaps: (robots.match(/^Sitemap:/gm) ?? []).length,
  perLang: Object.fromEntries(Object.entries(r.perLang).map(([l, m]) => [l, {
    pages: m.pages, imgPagesPct: +(100 * m.withImg / m.pages).toFixed(1), altPct: m.imgs ? +(100 * m.alt / m.imgs).toFixed(1) : 0,
    canonicalPct: +(100 * m.canonicalOk / m.pages).toFixed(1), hreflangPct: +(100 * m.hreflangOk / m.pages).toFixed(1),
  }])),
  examples: { canonical: r.canonicalErrors.slice(0, 5), hreflang: r.hreflangErrors.slice(0, 5), htmlLang: r.htmlLangErrors.slice(0, 5), imgBroken: r.imgBroken.slice(0, 5) },
};
const i = process.argv.indexOf('--json');
if (i > 0) writeFileSync(process.argv[i + 1], JSON.stringify(summary, null, 1));
console.log(JSON.stringify(summary, null, 1));
