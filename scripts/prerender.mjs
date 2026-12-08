// Post-build static pre-rendering for SEO (제28장).
// Writes dist/<lang>/<route>/index.html for every public page with real <title>, meta description,
// canonical, hreflang, Open Graph, JSON-LD and readable body content. React replaces the body on load.
// Also generates sitemap.xml and robots.txt for SITE_URL (default https://hellocard365.com).
import { readFileSync, writeFileSync, mkdirSync, existsSync, readdirSync } from 'node:fs';
import { dirname } from 'node:path';
import { createHash } from 'node:crypto';
import { fileURLToPath } from 'node:url';
import { cardSearchMetadata } from '../src/lib/cardSeo.ts';

const SITE = (process.env.VITE_SITE_URL || process.env.SITE_URL || 'https://hellocard365.com').replace(/\/$/, '');
const dist = fileURLToPath(new URL('../dist/', import.meta.url));
// The site stylesheet is small (~7 KB gzipped), so every page carries it inline: the first paint needs no
// extra round trip. (dist/index.html, the offline/SPA fallback the service worker precaches, keeps its <link>.)
const inlineCss = (html) => html.replace(/<link rel="stylesheet" crossorigin href="(\/assets\/index-[\w-]+\.css)">/, (_, href) =>
  `<style>${readFileSync(`${dist}${href.slice(1)}`, 'utf8').replace(/<\/style/gi, '<\\/style')}</style>`);
const template = inlineCss(readFileSync(`${dist}index.html`, 'utf8'));
const cards = JSON.parse(readFileSync(new URL('../src/data/cards.json', import.meta.url), 'utf8'));
// Lists show one card per picture (the other messages are chosen on the card page); every card page is still built.
const uniqueByImage = (list) => { const seen = new Set(); return list.filter((c) => { const k = c.image ?? c.id; if (seen.has(k)) return false; seen.add(k); return true; }); };
const categories = JSON.parse(readFileSync(new URL('../src/data/categories.json', import.meta.url), 'utf8'));
const cardsByCategory = new Map(categories.map((category) => [
  category.id, cards.filter((card) => card.category === category.id),
]));
const images = new Map([...new Set(cards.map((card) => card.image).filter(Boolean))].map((image) => {
  if (!existsSync(`${dist}${image.slice(1)}`)) throw new Error(`Missing card image: ${image}`);
  const thumbnail = image.replace(/\.webp$/, '-540.webp');
  return [image, existsSync(`${dist}${thumbnail.slice(1)}`) && thumbnail !== image ? thumbnail : null];
}));
const locales = JSON.parse(readFileSync(new URL('../src/data/locales.json', import.meta.url), 'utf8'));
const LANGS = Object.keys(locales);

// Each page starts fetching its language's card text (and UI dictionary) together with the main script,
// instead of after it has run — the first real render happens sooner.
const assetFiles = readdirSync(`${dist}assets`);
const langChunks = Object.fromEntries(LANGS.map((l) => [l, assetFiles.filter((f) => f.startsWith(`card-text-${l}-`) || new RegExp(`^${l}-[\\w-]{8}\\.js$`).test(f))]));
const pageChunk = (name) => assetFiles.find((f) => new RegExp(`^${name}-[\\w-]{8}\\.js$`).test(f));
const routeChunk = (rest) => (rest === '' ? null : rest.startsWith('card/') ? pageChunk('CardPage')
  : ['about/', 'guide/', 'privacy/', 'terms/', 'copyright/'].includes(rest) ? pageChunk('InfoPage') : pageChunk('CardListPage'));
const preloads = (lang, rest) => [...langChunks[lang], routeChunk(rest)].filter(Boolean).map((f) => `<link rel="modulepreload" href="/assets/${f}" />`);

// The cookie question is part of the first paint (same markup as CookieBar in Layout.tsx), so it does not pop in
// late when the app starts. A tiny inline script shows it only when no choice is saved yet; its buttons already
// work (they save the choice exactly like the app does, and the app then keeps the bar closed).
const adsConfigured = /^ca-pub-\d{10,20}$/.test(process.env.VITE_ADSENSE_CLIENT || '');
const { messagesFor } = await import('../src/i18n/messages.ts');
const cookieText = {};
for (const l of LANGS) cookieText[l] = (l === 'ko' || l === 'en' ? messagesFor(l) : (await import(`../src/i18n/${l}.ts`))[l]).cookie;
const cookieBar = (lang) => {
  const c = cookieText[lang];
  const keys = JSON.stringify(['hc365.analytics-consent', ...(adsConfigured ? ['hc365.ads-consent'] : [])]);
  const pick = (v) => `try{${keys}.forEach(function(k){localStorage.setItem(k,'${v}')})}catch(e){}document.getElementById('pre-cookie').hidden=true;window.dispatchEvent(new CustomEvent('hc365:consent',{detail:'${v}'}))`;
  return `<div id="pre-cookie" data-lang="${lang}" hidden class="fixed inset-x-0 bottom-[72px] z-40 px-3 xl:bottom-4"><div class="mx-auto flex max-w-3xl flex-col gap-3 rounded-2xl bg-white p-4 shadow-card sm:flex-row sm:items-center"><p class="flex-1 text-lg">${esc(c.text)}</p><div class="flex gap-2"><button type="button" class="min-h-touch rounded-xl bg-free px-5 text-lg font-bold text-white" onclick="${esc(pick('granted'))}">${esc(c.accept)}</button><button type="button" class="min-h-touch rounded-xl border-2 border-ink/30 px-5 text-lg" onclick="${esc(pick('denied'))}">${esc(c.decline)}</button></div></div></div>`
    + `<script>try{if(${keys}.some(function(k){var v=localStorage.getItem(k);return v!=='granted'&&v!=='denied'}))document.getElementById('pre-cookie').hidden=false}catch(e){}</script>`;
};

const esc = (s) => String(s).replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/>/g, '&gt;').replace(/"/g, '&quot;');

const STATIC = {
  '': Object.fromEntries(LANGS.map((l) => [l, locales[l].home])),
  'cards/': Object.fromEntries(LANGS.map((l) => [l, locales[l].cards])),
  'about/': { ko: ['서비스 소개', 'HelloCard365(매일인사365)는 누구나 무료로 이용하는 글로벌 인사카드 서비스입니다. 매일 아침 인사를 무료로 보내고 받아보세요.'], en: ['About HelloCard365', 'HelloCard365 is a global greeting card service for sending warm wishes every day.'],
    ja: ['HelloCard365 について', 'HelloCard365 は、家族や友だちに毎日温かいあいさつを届ける、世界向けの無料あいさつカードサービスです。'],
    zh: ['关于 HelloCard365', 'HelloCard365 是面向全球的免费问候卡服务，每天为家人和朋友送上温暖问候。'],
    tw: ['關於 HelloCard365', 'HelloCard365 是面向全球的免費問候卡服務，每天為家人和朋友送上溫暖問候。'],
    es: ['Acerca de HelloCard365', 'HelloCard365 es un servicio global y gratuito de tarjetas de saludo para enviar buenos deseos cada día.'],
    vi: ['Giới thiệu HelloCard365', 'HelloCard365 là dịch vụ thiệp chào miễn phí toàn cầu để gửi lời chúc ấm áp mỗi ngày.'],
    pt: ['Sobre o HelloCard365', 'O HelloCard365 é um serviço global e gratuito de cartões para enviar carinho todos os dias.'],
    id: ['Tentang HelloCard365', 'HelloCard365 adalah layanan kartu ucapan global gratis untuk mengirim salam hangat setiap hari.'],
    fr: ['À propos de HelloCard365', 'HelloCard365 est un service mondial et gratuit de cartes pour envoyer chaque jour un mot chaleureux.'],
    th: ['เกี่ยวกับ HelloCard365', 'HelloCard365 คือบริการการ์ดอวยพรฟรีระดับโลกสำหรับส่งความอบอุ่นทุกวัน'],
    hi: ['HelloCard365 के बारे में', 'HelloCard365 परिवार और दोस्तों को हर दिन प्यार भरी शुभकामनाएँ भेजने की वैश्विक, मुफ़्त कार्ड सेवा है।'] },
  'guide/': { ko: ['이용안내', 'HelloCard365 인사카드 보내는 방법과 홈 화면 추가 방법 안내.'], en: ['How it works', 'How to send a HelloCard365 greeting card and add it to your home screen.'],
    ja: ['使い方', 'HelloCard365 のカードの送り方と、ホーム画面への追加方法。'],
    zh: ['使用说明', 'HelloCard365 问候卡的发送方法和添加到主屏幕的方法。'],
    tw: ['使用說明', 'HelloCard365 問候卡的傳送方法和新增到主螢幕的方法。'],
    es: ['Cómo funciona', 'Cómo enviar una tarjeta de HelloCard365 y añadirla a la pantalla de inicio.'],
    vi: ['Hướng dẫn', 'Cách gửi thiệp HelloCard365 và thêm vào màn hình chính.'],
    pt: ['Como funciona', 'Como enviar um cartão do HelloCard365 e adicioná-lo à tela inicial.'],
    id: ['Panduan', 'Cara mengirim kartu HelloCard365 dan menambahkannya ke layar utama.'],
    fr: ['Mode d’emploi', 'Comment envoyer une carte HelloCard365 et l’ajouter à l’écran d’accueil.'],
    th: ['วิธีใช้', 'วิธีส่งการ์ด HelloCard365 และเพิ่มไว้ที่หน้าจอโฮม'],
    hi: ['कैसे इस्तेमाल करें', 'HelloCard365 से शुभकामना कार्ड भेजने और इसे होम स्क्रीन पर जोड़ने का तरीक़ा।'] },
  'privacy/': { ko: ['개인정보처리방침', 'HelloCard365 개인정보처리방침'], en: ['Privacy Policy', 'HelloCard365 Privacy Policy'],
    ja: ["プライバシーポリシー", "HelloCard365 プライバシーポリシー"],
    zh: ["隐私政策", "HelloCard365 隐私政策"],
    tw: ["隱私政策", "HelloCard365 隱私政策"],
    es: ["Política de privacidad", "Política de privacidad de HelloCard365"],
    vi: ["Chính sách quyền riêng tư", "Chính sách quyền riêng tư của HelloCard365"],
    pt: ["Política de privacidade", "Política de privacidade do HelloCard365"],
    id: ["Kebijakan Privasi", "Kebijakan Privasi HelloCard365"],
    fr: ["Politique de confidentialité", "Politique de confidentialité de HelloCard365"],
    th: ["นโยบายความเป็นส่วนตัว", "นโยบายความเป็นส่วนตัวของ HelloCard365"] },
  'terms/': { ko: ['서비스 이용약관', 'HelloCard365 서비스 이용약관'], en: ['Terms of Service', 'HelloCard365 Terms of Service'],
    ja: ["利用規約", "HelloCard365 利用規約"],
    zh: ["服务条款", "HelloCard365 服务条款"],
    tw: ["服務條款", "HelloCard365 服務條款"],
    es: ["Condiciones de uso", "Condiciones de uso de HelloCard365"],
    vi: ["Điều khoản sử dụng", "Điều khoản sử dụng HelloCard365"],
    pt: ["Termos de uso", "Termos de uso do HelloCard365"],
    id: ["Ketentuan Layanan", "Ketentuan Layanan HelloCard365"],
    fr: ["Conditions d’utilisation", "Conditions d’utilisation de HelloCard365"],
    th: ["ข้อกำหนดการใช้บริการ", "ข้อกำหนดการใช้บริการ HelloCard365"] },
  'copyright/': { ko: ['저작권 안내', 'HelloCard365 인사카드 이미지 저작권 안내'], en: ['Copyright', 'Copyright information for HelloCard365 greeting cards'],
    ja: ["著作権について", "HelloCard365 あいさつカード画像の著作権について"],
    zh: ["版权说明", "HelloCard365 问候卡图片版权说明"],
    tw: ["版權說明", "HelloCard365 問候卡圖片版權說明"],
    es: ["Derechos de autor", "Información de derechos de autor de las tarjetas de HelloCard365"],
    vi: ["Bản quyền", "Thông tin bản quyền thiệp HelloCard365"],
    pt: ["Direitos autorais", "Informações de direitos autorais dos cartões HelloCard365"],
    id: ["Hak Cipta", "Informasi hak cipta kartu ucapan HelloCard365"],
    fr: ["Droits d’auteur", "Informations sur les droits d’auteur des cartes HelloCard365"],
    th: ["ลิขสิทธิ์", "ข้อมูลลิขสิทธิ์ภาพการ์ดอวยพร HelloCard365"] },
};

function cardList(lang, list) {
  return `<ul>${list.map((c) => `<li><a href="/${lang}/card/${c.id}/">${esc(c.text[lang].title)} — ${esc(c.text[lang].body)}</a></li>`).join('')}</ul>`;
}
function catNav(lang) {
  return `<nav><ul>${categories.map((c) => `<li><a href="/${lang}/${c.id}/">${esc(c.name[lang])}</a></li>`).join('')}</ul></nav>`;
}

function siteFooter(lang) {
  const links = ['cards/', 'about/', 'guide/', 'privacy/', 'terms/', 'copyright/'];
  return `<footer><ul>${links.map((rest) => `<li><a href="/${lang}/${rest}">${esc((STATIC[rest][lang] ?? STATIC[rest].en)[0])}</a></li>`).join('')}</ul></footer>`;
}

// url -> short hash of what search engines read on that page (IndexNow sends only pages whose hash changed).
const pageHashes = {};
const sitemapImages = new Map();
/** Link-preview picture for a card (public/og/<picture>.jpg, made by scripts/make-og.py); null → site default. */
function ogImageFor(card) {
  if (!card.image) return null;
  const name = card.image.split('/').pop().replace(/\.[a-z]+$/, '.jpg');
  return existsSync(`${dist}og/${name}`) ? `${SITE}/og/${name}` : null;
}

/** hreflang values for a language site (locales.json `hreflang`, e.g. tw → zh-TW, zh-HK, zh-Hant). */
const hreflangs = (l) => locales[l].hreflang ?? [l];

function page({ lang, rest, title, heading = title, description, body, jsonLd, cardImage = null, image = null, imageAlt = '', ogDescription = description }) {
  const full = title.includes('HelloCard365') ? title : `${title} | HelloCard365`;
  const url = `${SITE}/${lang}/${rest}`;
  const head = [
    ...preloads(lang, rest),
    `<link rel="canonical" href="${url}" />`,
    ...LANGS.flatMap((l) => hreflangs(l).map((h) => `<link rel="alternate" hreflang="${h}" href="${SITE}/${l}/${rest}" />`)),
    `<link rel="alternate" hreflang="x-default" href="${SITE}/en/${rest}" />`,
    `<meta property="og:url" content="${url}" />`,
    `<meta property="og:locale" content="${locales[lang].ogLocale}" />`,
    `<meta property="og:description" content="${esc(ogDescription)}" />`,
    `<meta name="twitter:title" content="${esc(full)}" />`,
    `<meta name="twitter:description" content="${esc(ogDescription)}" />`,
    `<meta name="twitter:image" content="${image ?? `${SITE}/og-image.png`}" />`,
    image ? [`<meta property="og:image:secure_url" content="${image}" />`, '<meta property="og:image:type" content="image/jpeg" />',
      '<meta property="og:image:width" content="600" />', '<meta property="og:image:height" content="600" />',
      `<meta property="og:image:alt" content="${esc(imageAlt)}" />`,
      `<meta name="twitter:image:alt" content="${esc(imageAlt)}" />`].join('\n    ') : '',
    jsonLd ? `<script type="application/ld+json">${JSON.stringify(jsonLd).replace(/</g, '\\u003c')}</script>` : '',
  ].join('\n    ');
  let html = template
    .replace(/<html lang="[^"]*">/, `<html lang="${locales[lang].htmlLang ?? lang}">`)
    .replace(/<title>[^<]*<\/title>/, `<title>${esc(full)}</title>`)
    .replace(/<meta name="description" content="[^"]*" \/>/, `<meta name="description" content="${esc(description)}" />`)
    .replace(/<meta property="og:title" content="[^"]*" \/>/, `<meta property="og:title" content="${esc(full)}" />`)
    .replace(/<meta property="og:image" content="[^"]*" \/>/, `<meta property="og:image" content="${image ?? `${SITE}/og-image.png`}" />`)
    .replace('<meta name="robots" content="noindex" />', '')
    .replace('<!--head-extra-->', head)
    // the cookie bar sits outside #root, so the app keeps this very element instead of painting a second copy (CookieBar in Layout.tsx)
    .replace('<!--prerender--></div>', () => `<!--prerender--></div>${cookieBar(lang)}`)
    .replace('<!--prerender-->', `<div class="prerender"><header><a href="/${lang}/">HelloCard365</a></header><main><h1>${esc(heading)}</h1><p>${esc(description)}</p>${body}</main>${siteFooter(lang)}</div>`);
  const out = `${dist}${lang}/${rest}index.html`;
  mkdirSync(dirname(out), { recursive: true });
  writeFileSync(out, html);
  pageHashes[url] = createHash('sha1').update(JSON.stringify([full, description, body, jsonLd, image])).digest('hex').slice(0, 12);
  if (cardImage) sitemapImages.set(url, `${SITE}${cardImage}`);
  return `${url}`;
}

const urls = [];
for (const lang of LANGS) {
  const inLanguage = locales[lang].htmlLang ?? lang;
  const orgLd = {
    '@context': 'https://schema.org',
    '@graph': [
      { '@type': 'Organization', '@id': `${SITE}/#organization`, name: 'HelloCard365', url: `${SITE}/en/` },
      { '@type': 'WebSite', name: 'HelloCard365', alternateName: '매일인사365', url: `${SITE}/${lang}/`,
        inLanguage, publisher: { '@id': `${SITE}/#organization` } },
    ],
  };
  for (const [rest, meta] of Object.entries(STATIC)) {
    const [title, description] = meta[lang] ?? meta.en; // legal pages: English until translated
    let body = catNav(lang);
    if (rest === '') body += cardList(lang, uniqueByImage(cards.filter((c) => c.featured)));
    if (rest === 'cards/') body += cardList(lang, uniqueByImage(cards));
    urls.push(page({ lang, rest, title, description, body, jsonLd: rest === '' ? orgLd : null }));
  }
  for (const c of categories) {
    const list = uniqueByImage(cardsByCategory.get(c.id));
    urls.push(page({
      lang, rest: `${c.id}/`, title: c.seo[lang].title, description: c.seo[lang].description,
      body: catNav(lang) + cardList(lang, list),
      jsonLd: { '@context': 'https://schema.org', '@type': 'CollectionPage', name: c.seo[lang].title, inLanguage },
    }));
  }
  for (const c of cards) {
    const cat = categories.find((x) => x.id === c.category);
    const t = c.text[lang];
    const metadata = cardSearchMetadata(c, lang, cat.name[lang], locales[lang].cardSuffix, cards);
    const imageAlt = t.title === cat.name[lang] ? t.title : `${t.title} — ${cat.name[lang]}`;
    const thumbnail = images.get(c.image);
    const picture = c.image ? `<figure><img src="${esc(c.image)}" ${thumbnail ? `srcset="${esc(thumbnail)} 540w, ${esc(c.image)} 1080w" sizes="(max-width: 640px) 90vw, 540px" ` : ''}alt="${esc(imageAlt)}" width="1080" height="1080" loading="lazy" decoding="async" style="width:100%;max-width:540px;height:auto" /><figcaption>${esc(t.body)}</figcaption></figure>` : '';
    const siblings = cardsByCategory.get(cat.id).filter((card) => card.id !== c.id);
    const variants = c.image ? siblings.filter((card) => card.image === c.image) : [];
    const related = [...variants, ...uniqueByImage(siblings.filter((card) => card.image !== c.image)).slice(0, 2)];
    const trail = [
      ['HelloCard365', `/${lang}/`],
      [cat.name[lang], `/${lang}/${cat.id}/`],
      [t.title, `/${lang}/card/${c.id}/`],
    ];
    urls.push(page({
      lang, rest: `card/${c.id}/`, ...metadata,
      heading: imageAlt,
      body: `${picture}<p><a href="/${lang}/${cat.id}/">${esc(cat.name[lang])}</a></p>${cardList(lang, related)}`,
      jsonLd: { '@context': 'https://schema.org', '@graph': [
        { '@type': 'CreativeWork', name: t.title, text: t.body, inLanguage, isAccessibleForFree: true,
          ...(c.image ? { image: { '@type': 'ImageObject', contentUrl: `${SITE}${c.image}`, caption: imageAlt, width: 1080, height: 1080 } } : {}) },
        { '@type': 'BreadcrumbList', itemListElement: trail.map(([name, path], i) => ({
          '@type': 'ListItem', position: i + 1, name, item: `${SITE}${path}`,
        })) },
      ] },
      cardImage: c.image,
      image: ogImageFor(c),
      imageAlt,
      ogDescription: t.body, // link previews show only the card message, no site promotion
    }));
  }
}

// Data for netlify/edge-functions/card-preview.ts: previews of shared links that carry the sender's own text/background.
writeFileSync(`${dist}share-preview.json`, JSON.stringify({
  og: Object.fromEntries(cards.map((c) => [c.id, ogImageFor(c)]).filter(([, u]) => u)),
  to: Object.fromEntries(LANGS.map((l) => [l, locales[l].to])),
  from: Object.fromEntries(LANGS.map((l) => [l, locales[l].from])),
}));

// ads.txt (AdSense) — only when the publisher ID is configured after approval
const adClient = process.env.VITE_ADSENSE_CLIENT || '';
if (/^ca-pub-\d{10,20}$/.test(adClient)) {
  writeFileSync(`${dist}ads.txt`, `google.com, ${adClient.replace('ca-', '')}, DIRECT, f08c47fec0942fa0\n`);
  console.log('ads.txt written');
}

writeFileSync(`${dist}indexnow-manifest.json`, JSON.stringify(pageHashes));
writeFileSync(`${dist}sitemap.xml`, `<?xml version="1.0" encoding="UTF-8"?>
<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9" xmlns:xhtml="http://www.w3.org/1999/xhtml" xmlns:image="http://www.google.com/schemas/sitemap-image/1.1">
${urls.map((u) => {
  const rest = u.replace(`${SITE}/`, '').replace(new RegExp(`^(${LANGS.join('|')})/`), '');
  const image = sitemapImages.get(u);
  return `  <url><loc>${esc(u)}</loc>${LANGS.flatMap((l) => hreflangs(l).map((h) => `<xhtml:link rel="alternate" hreflang="${h}" href="${esc(`${SITE}/${l}/${rest}`)}"/>`)).join('')}<xhtml:link rel="alternate" hreflang="x-default" href="${esc(`${SITE}/en/${rest}`)}"/>${image ? `<image:image><image:loc>${esc(image)}</image:loc></image:image>` : ''}</url>`;
}).join('\n')}
</urlset>
`);
writeFileSync(`${dist}robots.txt`, `User-agent: *
Allow: /
Sitemap: ${SITE}/sitemap.xml
`);
// Real 404: Netlify serves dist/404.html with status 404 for unmatched paths; the app then renders NotFoundPage.
writeFileSync(`${dist}404.html`, template
  .replace(/<title>[^<]*<\/title>/, '<title>Page not found · HelloCard365</title>')
  .replace('<!--head-extra-->', ''));
console.log(`prerendered ${urls.length} pages for ${SITE}`);
