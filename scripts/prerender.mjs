// Post-build static pre-rendering for SEO (제28장).
// Writes dist/<lang>/<route>/index.html for every public page with real <title>, meta description,
// canonical, hreflang, Open Graph, JSON-LD and readable body content. React replaces the body on load.
// Also generates sitemap.xml and robots.txt for SITE_URL (default https://hellocard365.com).
import { readFileSync, writeFileSync, mkdirSync } from 'node:fs';
import { dirname } from 'node:path';

const SITE = (process.env.VITE_SITE_URL || process.env.SITE_URL || 'https://hellocard365.com').replace(/\/$/, '');
const dist = new URL('../dist/', import.meta.url).pathname;
const template = readFileSync(`${dist}index.html`, 'utf8');
const cards = JSON.parse(readFileSync(new URL('../src/data/cards.json', import.meta.url), 'utf8'));
const categories = JSON.parse(readFileSync(new URL('../src/data/categories.json', import.meta.url), 'utf8'));
const LANGS = ['ko', 'en'];

const esc = (s) => String(s).replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/>/g, '&gt;').replace(/"/g, '&quot;');

const STATIC = {
  '': {
    ko: ['HelloCard365 매일인사365 · 무료 아침 인사 이미지와 인사카드', '좋은 아침 인사, 건강·행복·행운 인사말 이미지를 카카오톡으로 무료로 보내세요. 매일 새로운 인사카드를 자동으로 받고 보낼 수도 있어요.'],
    en: ['HelloCard365 — Free Good Morning Images & Daily Greeting Cards', 'Send free good morning images and daily greeting cards on WhatsApp, Facebook and more. Schedule daily cards for your loved ones.'],
  },
  'cards/': {
    ko: ['전체 인사카드 · 무료 인사카드 보내기', '아침 인사, 건강, 행복, 감사, 행운, 저녁 인사, 생일 축하 등 무료 인사카드 전체 모음.'],
    en: ['All Greeting Cards — Free Greeting Cards', 'Browse all free greeting cards: good morning, health, happiness, thank you, good luck, good night and birthday.'],
  },
  'pricing/': {
    ko: ['구독 요금 안내 · 자동 인사카드', '무료 인사카드는 언제나 무료. 매일 자동으로 받고 보내는 인사카드 구독 요금 안내.'],
    en: ['Pricing — Scheduled Greeting Cards', 'Free cards are always free. See plans for daily and scheduled greeting cards.'],
  },
  'about/': { ko: ['서비스 소개', 'HelloCard365(매일인사365)는 가족·친구에게 매일 따뜻한 인사를 전하는 글로벌 인사카드 서비스입니다.'], en: ['About HelloCard365', 'HelloCard365 is a global greeting card service for sending warm wishes every day.'] },
  'guide/': { ko: ['이용안내', 'HelloCard365 인사카드 보내는 방법과 홈 화면 추가 방법 안내.'], en: ['How it works', 'How to send a HelloCard365 greeting card and add it to your home screen.'] },
  'privacy/': { ko: ['개인정보처리방침', 'HelloCard365 개인정보처리방침'], en: ['Privacy Policy', 'HelloCard365 Privacy Policy'] },
  'terms/': { ko: ['서비스 이용약관', 'HelloCard365 서비스 이용약관'], en: ['Terms of Service', 'HelloCard365 Terms of Service'] },
  'copyright/': { ko: ['저작권 안내', 'HelloCard365 인사카드 이미지 저작권 안내'], en: ['Copyright', 'Copyright information for HelloCard365 greeting cards'] },
  'refund/': { ko: ['구독 취소 및 환불 정책', 'HelloCard365 구독 취소 및 환불 정책'], en: ['Cancellation & Refunds', 'HelloCard365 cancellation and refund policy'] },
};

function cardList(lang, list) {
  return `<ul>${list.map((c) => `<li><a href="/${lang}/card/${c.id}/">${esc(c.text[lang].title)} — ${esc(c.text[lang].body)}</a></li>`).join('')}</ul>`;
}
function catNav(lang) {
  return `<nav><ul>${categories.map((c) => `<li><a href="/${lang}/${c.id}/">${esc(c.name[lang])}</a></li>`).join('')}</ul></nav>`;
}

function page({ lang, rest, title, description, body, jsonLd }) {
  const full = title.includes('HelloCard365') ? title : `${title} | HelloCard365`;
  const url = `${SITE}/${lang}/${rest}`;
  const head = [
    `<link rel="canonical" href="${url}" />`,
    ...LANGS.map((l) => `<link rel="alternate" hreflang="${l}" href="${SITE}/${l}/${rest}" />`),
    `<link rel="alternate" hreflang="x-default" href="${SITE}/en/${rest}" />`,
    `<meta property="og:url" content="${url}" />`,
    `<meta property="og:locale" content="${lang === 'ko' ? 'ko_KR' : 'en_US'}" />`,
    `<meta property="og:description" content="${esc(description)}" />`,
    jsonLd ? `<script type="application/ld+json">${JSON.stringify(jsonLd).replace(/</g, '\\u003c')}</script>` : '',
  ].join('\n    ');
  let html = template
    .replace(/<html lang="[^"]*">/, `<html lang="${lang}">`)
    .replace(/<title>[^<]*<\/title>/, `<title>${esc(full)}</title>`)
    .replace(/<meta name="description" content="[^"]*" \/>/, `<meta name="description" content="${esc(description)}" />`)
    .replace(/<meta property="og:title" content="[^"]*" \/>/, `<meta property="og:title" content="${esc(full)}" />`)
    .replace('<!--head-extra-->', head)
    .replace('<!--prerender-->', `<div class="prerender"><header><a href="/${lang}/">HelloCard365</a></header><main><h1>${esc(title)}</h1><p>${esc(description)}</p>${body}</main></div>`);
  const out = `${dist}${lang}/${rest}index.html`;
  mkdirSync(dirname(out), { recursive: true });
  writeFileSync(out, html);
  return `${url}`;
}

const urls = [];
for (const lang of LANGS) {
  const orgLd = { '@context': 'https://schema.org', '@type': 'WebSite', name: 'HelloCard365', alternateName: '매일인사365', url: `${SITE}/${lang}/`, inLanguage: lang };
  for (const [rest, meta] of Object.entries(STATIC)) {
    const [title, description] = meta[lang];
    let body = catNav(lang);
    if (rest === '') body += cardList(lang, cards.filter((c) => c.featured));
    if (rest === 'cards/') body += cardList(lang, cards);
    urls.push(page({ lang, rest, title, description, body, jsonLd: rest === '' ? orgLd : null }));
  }
  for (const c of categories) {
    const list = cards.filter((x) => x.category === c.id);
    urls.push(page({
      lang, rest: `${c.id}/`, title: c.seo[lang].title, description: c.seo[lang].description,
      body: catNav(lang) + cardList(lang, list),
      jsonLd: { '@context': 'https://schema.org', '@type': 'CollectionPage', name: c.seo[lang].title, inLanguage: lang },
    }));
  }
  for (const c of cards) {
    const cat = categories.find((x) => x.id === c.category);
    const t = c.text[lang];
    urls.push(page({
      lang, rest: `card/${c.id}/`, title: `${t.title} — ${cat.name[lang]}`,
      description: `${t.body} ${lang === 'ko' ? '무료 인사카드를 카카오톡으로 보내 보세요.' : 'Send this free greeting card in one tap.'}`,
      body: `<p><a href="/${lang}/${cat.id}/">${esc(cat.name[lang])}</a></p>`,
      jsonLd: { '@context': 'https://schema.org', '@type': 'CreativeWork', name: t.title, text: t.body, inLanguage: lang, isAccessibleForFree: true },
    }));
  }
}

const today = new Date().toISOString().slice(0, 10);
writeFileSync(`${dist}sitemap.xml`, `<?xml version="1.0" encoding="UTF-8"?>
<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9" xmlns:xhtml="http://www.w3.org/1999/xhtml">
${urls.map((u) => {
  const rest = u.replace(`${SITE}/`, '').replace(/^(ko|en)\//, '');
  return `  <url><loc>${u}</loc><lastmod>${today}</lastmod>${LANGS.map((l) => `<xhtml:link rel="alternate" hreflang="${l}" href="${SITE}/${l}/${rest}"/>`).join('')}</url>`;
}).join('\n')}
</urlset>
`);
writeFileSync(`${dist}robots.txt`, `User-agent: *
Allow: /
Disallow: /admin
Disallow: /ko/my/
Disallow: /en/my/
Disallow: /ko/login/
Disallow: /en/login/
Disallow: /ko/favorites/
Disallow: /en/favorites/
Disallow: /ko/consent/
Disallow: /en/consent/

Sitemap: ${SITE}/sitemap.xml
`);
console.log(`prerendered ${urls.length} pages for ${SITE}`);
