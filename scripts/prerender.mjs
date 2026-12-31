// Post-build static pre-rendering for SEO (제28장).
// Writes dist/<lang>/<route>/index.html for every public page with real <title>, meta description,
// canonical, hreflang, Open Graph, JSON-LD and readable body content. React replaces the body on load.
// Also generates sitemap.xml and robots.txt for SITE_URL (default https://hellocard365.com).
import { readFileSync, writeFileSync, mkdirSync, existsSync, readdirSync } from 'node:fs';
import { dirname } from 'node:path';
import { createHash } from 'node:crypto';

const SITE = (process.env.VITE_SITE_URL || process.env.SITE_URL || 'https://hellocard365.com').replace(/\/$/, '');
const dist = new URL('../dist/', import.meta.url).pathname;
// The site stylesheet is small (~7 KB gzipped), so every page carries it inline: the first paint needs no
// extra round trip. (dist/index.html, the offline/SPA fallback the service worker precaches, keeps its <link>.)
const inlineCss = (html) => html.replace(/<link rel="stylesheet" crossorigin href="(\/assets\/index-[\w-]+\.css)">/, (_, href) =>
  `<style>${readFileSync(`${dist}${href.slice(1)}`, 'utf8').replace(/<\/style/gi, '<\\/style')}</style>`);
const template = inlineCss(readFileSync(`${dist}index.html`, 'utf8'));
const cards = JSON.parse(readFileSync(new URL('../src/data/cards.json', import.meta.url), 'utf8'));
// Lists show one card per picture (the other messages are chosen on the card page); every card page is still built.
const uniqueByImage = (list) => { const seen = new Set(); return list.filter((c) => { const k = c.image ?? c.id; if (seen.has(k)) return false; seen.add(k); return true; }); };
const categories = JSON.parse(readFileSync(new URL('../src/data/categories.json', import.meta.url), 'utf8'));
const locales = JSON.parse(readFileSync(new URL('../src/data/locales.json', import.meta.url), 'utf8'));
const LANGS = Object.keys(locales);
const { buildCardSeo, imageName } = await import('./seo/card-seo.mjs');
const { cardSeoTitle, cardImageAlt } = await import('../src/lib/cardSeo.ts');
const cardSeo = buildCardSeo(cards, categories, LANGS);
const catOf = Object.fromEntries(categories.map((c) => [c.id, c]));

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
const { homeMeta, isNewYearSeason } = await import('../src/lib/seasonSeo.ts');
// New Year season (Dec 26 – Jan 15 at build time): New Year cards first, Christmas last, home search text about New Year cards.
const NEW_YEAR = isNewYearSeason(new Date());
const seasonOrder = (list) => (NEW_YEAR ? [...list.filter((c) => c.id === 'new-year'), ...list.filter((c) => c.id !== 'new-year' && c.id !== 'christmas'), ...list.filter((c) => c.id === 'christmas')] : list);
const ui = {};
for (const l of LANGS) ui[l] = l === 'ko' || l === 'en' ? messagesFor(l) : (await import(`../src/i18n/${l}.ts`))[l];
const cookieText = Object.fromEntries(LANGS.map((l) => [l, ui[l].cookie]));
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
    hi: ['HelloCard365 के बारे में', 'HelloCard365 परिवार और दोस्तों को हर दिन प्यार भरी शुभकामनाएँ भेजने की वैश्विक, मुफ़्त कार्ड सेवा है।'],
    de: ["Über HelloCard365", "HelloCard365 ist ein weltweiter, kostenloser Grußkartendienst, mit dem Sie jeden Tag herzliche Grüße verschicken."],
    it: ["Chi siamo – HelloCard365", "HelloCard365 è un servizio gratuito e globale di cartoline per mandare ogni giorno un saluto affettuoso."],
    ru: ["О HelloCard365", "HelloCard365 — бесплатный сервис открыток для всего мира: отправляйте тёплые поздравления каждый день."],
    tr: ["HelloCard365 Hakkında", "HelloCard365, her gün sıcak selamlar göndermek için dünya çapında ücretsiz bir tebrik kartı hizmetidir."],
    ms: ["Tentang HelloCard365", "HelloCard365 ialah perkhidmatan kad ucapan global percuma untuk menghantar ucapan mesra setiap hari."],
    fil: ["Tungkol sa HelloCard365", "Ang HelloCard365 ay libreng pandaigdigang serbisyo ng greeting card para magpadala ng mainit na bati araw-araw."],
    bn: ["HelloCard365 সম্পর্কে", "HelloCard365 প্রতিদিন উষ্ণ শুভেচ্ছা পাঠানোর জন্য একটি বৈশ্বিক, বিনামূল্যের শুভেচ্ছা কার্ড পরিষেবা।"],
    ar: ["عن HelloCard365", "HelloCard365 خدمة بطاقات تهنئة عالمية مجانية لإرسال تحية دافئة كل يوم."], },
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
    hi: ['कैसे इस्तेमाल करें', 'HelloCard365 से शुभकामना कार्ड भेजने और इसे होम स्क्रीन पर जोड़ने का तरीक़ा।'],
    de: ["So funktioniert’s", "So senden Sie eine HelloCard365-Karte und fügen die Seite zum Startbildschirm hinzu."],
    it: ["Come funziona", "Come inviare una cartolina HelloCard365 e aggiungerla alla schermata Home."],
    ru: ["Как это работает", "Как отправить открытку HelloCard365 и добавить сайт на экран «Домой»."],
    tr: ["Nasıl çalışır", "HelloCard365 kartı nasıl gönderilir ve ana ekrana nasıl eklenir."],
    ms: ["Cara ia berfungsi", "Cara menghantar kad HelloCard365 dan menambahkannya ke skrin utama."],
    fil: ["Paano ito gumagana", "Paano magpadala ng HelloCard365 card at idagdag ito sa home screen."],
    bn: ["কীভাবে কাজ করে", "HelloCard365 কার্ড কীভাবে পাঠাবেন এবং হোম স্ক্রিনে যোগ করবেন।"],
    ar: ["كيف يعمل", "كيفية إرسال بطاقة HelloCard365 وإضافتها إلى الشاشة الرئيسية."], },
  'privacy/': { ko: ['개인정보처리방침', 'HelloCard365 개인정보처리방침'], en: ['Privacy Policy', 'HelloCard365 Privacy Policy'],
    ja: ["プライバシーポリシー", "HelloCard365 プライバシーポリシー"],
    zh: ["隐私政策", "HelloCard365 隐私政策"],
    tw: ["隱私政策", "HelloCard365 隱私政策"],
    es: ["Política de privacidad", "Política de privacidad de HelloCard365"],
    vi: ["Chính sách quyền riêng tư", "Chính sách quyền riêng tư của HelloCard365"],
    pt: ["Política de privacidade", "Política de privacidade do HelloCard365"],
    id: ["Kebijakan Privasi", "Kebijakan Privasi HelloCard365"],
    fr: ["Politique de confidentialité", "Politique de confidentialité de HelloCard365"],
    th: ["นโยบายความเป็นส่วนตัว", "นโยบายความเป็นส่วนตัวของ HelloCard365"],
    de: ["Datenschutzerklärung", "Datenschutzerklärung von HelloCard365"],
    it: ["Informativa sulla privacy", "Informativa sulla privacy di HelloCard365"],
    ru: ["Политика конфиденциальности", "Политика конфиденциальности HelloCard365"],
    tr: ["Gizlilik Politikası", "HelloCard365 Gizlilik Politikası"],
    ms: ["Dasar Privasi", "Dasar Privasi HelloCard365"],
    fil: ["Patakaran sa Privacy", "Patakaran sa Privacy ng HelloCard365"],
    bn: ["গোপনীয়তা নীতি", "HelloCard365 গোপনীয়তা নীতি"],
    ar: ["سياسة الخصوصية", "سياسة الخصوصية في HelloCard365"], },
  'terms/': { ko: ['서비스 이용약관', 'HelloCard365 서비스 이용약관'], en: ['Terms of Service', 'HelloCard365 Terms of Service'],
    ja: ["利用規約", "HelloCard365 利用規約"],
    zh: ["服务条款", "HelloCard365 服务条款"],
    tw: ["服務條款", "HelloCard365 服務條款"],
    es: ["Condiciones de uso", "Condiciones de uso de HelloCard365"],
    vi: ["Điều khoản sử dụng", "Điều khoản sử dụng HelloCard365"],
    pt: ["Termos de uso", "Termos de uso do HelloCard365"],
    id: ["Ketentuan Layanan", "Ketentuan Layanan HelloCard365"],
    fr: ["Conditions d’utilisation", "Conditions d’utilisation de HelloCard365"],
    th: ["ข้อกำหนดการใช้บริการ", "ข้อกำหนดการใช้บริการ HelloCard365"],
    de: ["Nutzungsbedingungen", "Nutzungsbedingungen von HelloCard365"],
    it: ["Condizioni d’uso", "Condizioni d’uso di HelloCard365"],
    ru: ["Условия использования", "Условия использования HelloCard365"],
    tr: ["Kullanım Koşulları", "HelloCard365 Kullanım Koşulları"],
    ms: ["Terma Perkhidmatan", "Terma Perkhidmatan HelloCard365"],
    fil: ["Mga Tuntunin ng Serbisyo", "Mga Tuntunin ng Serbisyo ng HelloCard365"],
    bn: ["পরিষেবার শর্ত", "HelloCard365 পরিষেবার শর্ত"],
    ar: ["شروط الخدمة", "شروط الخدمة في HelloCard365"], },
  'copyright/': { ko: ['저작권 안내', 'HelloCard365 인사카드 이미지 저작권 안내'], en: ['Copyright', 'Copyright information for HelloCard365 greeting cards'],
    ja: ["著作権について", "HelloCard365 あいさつカード画像の著作権について"],
    zh: ["版权说明", "HelloCard365 问候卡图片版权说明"],
    tw: ["版權說明", "HelloCard365 問候卡圖片版權說明"],
    es: ["Derechos de autor", "Información de derechos de autor de las tarjetas de HelloCard365"],
    vi: ["Bản quyền", "Thông tin bản quyền thiệp HelloCard365"],
    pt: ["Direitos autorais", "Informações de direitos autorais dos cartões HelloCard365"],
    id: ["Hak Cipta", "Informasi hak cipta kartu ucapan HelloCard365"],
    fr: ["Droits d’auteur", "Informations sur les droits d’auteur des cartes HelloCard365"],
    th: ["ลิขสิทธิ์", "ข้อมูลลิขสิทธิ์ภาพการ์ดอวยพร HelloCard365"],
    de: ["Urheberrecht", "Urheberrechtshinweise zu den Grußkarten von HelloCard365"],
    it: ["Copyright", "Informazioni sul copyright delle cartoline HelloCard365"],
    ru: ["Авторские права", "Информация об авторских правах на открытки HelloCard365"],
    tr: ["Telif Hakkı", "HelloCard365 tebrik kartlarına ilişkin telif hakkı bilgileri"],
    ms: ["Hak Cipta", "Maklumat hak cipta kad ucapan HelloCard365"],
    fil: ["Copyright", "Impormasyon sa copyright ng mga greeting card ng HelloCard365"],
    bn: ["কপিরাইট", "HelloCard365 শুভেচ্ছা কার্ডের কপিরাইট তথ্য"],
    ar: ["حقوق النشر", "معلومات حقوق النشر لبطاقات تهنئة HelloCard365"], },
};

// Lists stay text: their pictures would start downloading before the app (slower first screen on phones), and each
// card page already shows its own picture as a real <img> (plus the image sitemap). The app's thumbnails are <img> too.
function cardList(lang, list) {
  return `<ul>${list.map((c) => `<li><a href="/${lang}/card/${c.id}/">${esc(c.text[lang].title)} — ${esc(c.text[lang].body)}</a></li>`).join('')}</ul>`;
}
/** Other pictures of the same greeting type (one card per picture), for the card page's related links. */
function relatedCards(card, n = 6) {
  const same = uniqueByImage(cards.filter((x) => x.category === card.category && x.image !== card.image));
  const i = Math.max(0, same.findIndex((x) => x.id > card.id));
  return [...same.slice(i), ...same.slice(0, i)].slice(0, n);
}
function catNav(lang) {
  return `<nav><ul>${seasonOrder(categories).map((c) => `<li><a href="/${lang}/${c.id}/">${esc(c.name[lang])}</a></li>`).join('')}</ul></nav>`;
}

// url -> short hash of what search engines read on that page (IndexNow sends only pages whose hash changed).
const pageHashes = {};
/** Link-preview picture for a card (public/og/<picture>.jpg, made by scripts/make-og.py); null → site default. */
function ogImageFor(card) {
  if (!card.image) return null;
  const name = card.image.split('/').pop().replace(/\.[a-z]+$/, '.jpg');
  return existsSync(`${dist}og/${name}`) ? `${SITE}/og/${name}` : null;
}

/** The same page in every other language, as plain links (the app's language menu is a script control). */
const langNav = (lang, rest) => `<footer><nav aria-label="Language"><ul>${LANGS.filter((l) => l !== lang).map((l) =>
  `<li><a href="/${l}/${rest}" hreflang="${hreflangs(l)[0]}" lang="${locales[l].htmlLang ?? l}">${esc(locales[l].label)}</a></li>`).join('')}</ul></nav></footer>`;
const h2 = (text) => `<h2>${esc(text)}</h2>`;
const itemList = (lang, list) => ({ '@type': 'ItemList', numberOfItems: list.length,
  itemListElement: list.map((x, i) => ({ '@type': 'ListItem', position: i + 1, url: `${SITE}/${lang}/card/${x.id}/`, name: x.text[lang].title })) });

/** hreflang values for a language site (locales.json `hreflang`, e.g. tw → zh-TW, zh-HK, zh-Hant). */
const hreflangs = (l) => locales[l].hreflang ?? [l];

function page({ lang, rest, title, description, body, jsonLd, extra = '', image = null, imageAlt = '', ogDescription = description, images = [] }) {
  const full = title.includes('HelloCard365') ? title : `${title} | HelloCard365`;
  const url = `${SITE}/${lang}/${rest}`;
  const head = [
    ...preloads(lang, rest),
    `<link rel="canonical" href="${url}" />`,
    ...LANGS.flatMap((l) => hreflangs(l).map((h) => `<link rel="alternate" hreflang="${h}" href="${SITE}/${l}/${rest}" />`)),
    `<link rel="alternate" hreflang="x-default" href="${SITE}/en/${rest}" />`,
    // RSS auto-discovery on the Korean home page (Naver Search Advisor)
    lang === 'ko' && rest === '' ? '<link rel="alternate" type="application/rss+xml" title="HelloCard365 매일인사365 RSS" href="https://hellocard365.com/rss.xml" />' : '',
    `<meta property="og:url" content="${url}" />`,
    `<meta property="og:locale" content="${locales[lang].ogLocale}" />`,
    `<meta property="og:description" content="${esc(ogDescription)}" />`,
    image ? [`<meta property="og:image:secure_url" content="${image}" />`, '<meta property="og:image:type" content="image/jpeg" />',
      '<meta property="og:image:width" content="600" />', '<meta property="og:image:height" content="600" />',
      `<meta property="og:image:alt" content="${esc(imageAlt)}" />`, `<meta name="twitter:image" content="${image}" />`,
      `<meta name="twitter:image:alt" content="${esc(imageAlt)}" />`].join('\n    ') : '',
    jsonLd ? `<script type="application/ld+json">${JSON.stringify(jsonLd).replace(/</g, '\\u003c')}</script>` : '',
  ].join('\n    ');
  let html = template
    .replace(/<html lang="[^"]*">/, `<html lang="${locales[lang].htmlLang ?? lang}">`)
    .replace(/<title>[^<]*<\/title>/, `<title>${esc(full)}</title>`)
    .replace(/<meta name="description" content="[^"]*" \/>/, `<meta name="description" content="${esc(description)}" />`)
    .replace(/<meta property="og:title" content="[^"]*" \/>/, `<meta property="og:title" content="${esc(full)}" />`)
    .replace(/<meta property="og:image" content="[^"]*" \/>/, (m) => (image ? `<meta property="og:image" content="${image}" />` : m))
    .replace('<!--head-extra-->', head)
    // the cookie bar sits outside #root, so the app keeps this very element instead of painting a second copy (CookieBar in Layout.tsx)
    .replace('<!--prerender--></div>', () => `<!--prerender--></div>${cookieBar(lang)}`)
    .replace('<!--prerender-->', `<div class="prerender"><header><a href="/${lang}/">HelloCard365</a></header><main><h1>${esc(title)}</h1><p>${esc(description)}</p>${body}</main>${langNav(lang, rest)}</div>`);
  const out = `${dist}${lang}/${rest}index.html`;
  mkdirSync(dirname(out), { recursive: true });
  writeFileSync(out, html);
  pageHashes[url] = createHash('sha1').update(JSON.stringify([full, description, body, jsonLd, extra])).digest('hex').slice(0, 12);
  return { url, lang, rest, images };
}

const urls = [];
for (const lang of LANGS) {
  const org = { '@type': 'Organization', '@id': `${SITE}/#org`, name: 'HelloCard365', alternateName: '매일인사365', url: SITE, logo: `${SITE}/icons/icon-512.png` };
  const homeLd = { '@context': 'https://schema.org', '@graph': [org, { '@type': 'WebSite', name: 'HelloCard365', alternateName: '매일인사365',
    url: `${SITE}/${lang}/`, inLanguage: locales[lang].htmlLang ?? lang, publisher: { '@id': `${SITE}/#org` },
    potentialAction: { '@type': 'SearchAction', target: { '@type': 'EntryPoint', urlTemplate: `${SITE}/${lang}/cards/?q={search_term_string}` }, 'query-input': 'required name=search_term_string' } }] };
  for (const [rest, meta] of Object.entries(STATIC)) {
    const [title, description] = rest === '' ? homeMeta(lang, meta[lang], categories.find((c) => c.id === 'new-year')?.seo[lang]) : meta[lang] ?? meta.en; // legal pages: English until translated
    const t = ui[lang];
    let body = h2(t.categories.title) + catNav(lang);
    let jsonLd = null;
    if (rest === '') {
      if (NEW_YEAR) { const ny = categories.find((c) => c.id === 'new-year'); body = h2(ny.seo[lang].title) + cardList(lang, cards.filter((c) => c.category === 'new-year')) + body; }
      body += h2(t.popular.featured) + cardList(lang, uniqueByImage(cards.filter((c) => c.featured && !(NEW_YEAR && (c.category === 'christmas' || c.occasion === 'christmas')))));
      jsonLd = homeLd;
    }
    if (rest === 'cards/') {
      // every card page is linked here (cards that share a picture differ in their message)
      body += h2(`${t.nav.all} · ${t.categories.count.replace('{n}', cards.length)}`) + cardList(lang, cards);
      jsonLd = { '@context': 'https://schema.org', '@type': 'CollectionPage', name: title, description, inLanguage: locales[lang].htmlLang ?? lang,
        url: `${SITE}/${lang}/cards/`, isPartOf: { '@type': 'WebSite', url: `${SITE}/${lang}/` }, mainEntity: itemList(lang, cards) };
    }
    urls.push(page({ lang, rest, title, description, body, jsonLd }));
  }
  for (const c of categories) {
    // all cards of the type, so every card page has a link (the app lists one card per picture)
    const list = cards.filter((x) => x.category === c.id);
    urls.push(page({
      lang, rest: `${c.id}/`, title: c.seo[lang].title, description: c.seo[lang].description,
      body: h2(`${c.name[lang]} · ${ui[lang].categories.count.replace('{n}', list.length)}`) + cardList(lang, list) + h2(ui[lang].categories.title) + catNav(lang),
      jsonLd: { '@context': 'https://schema.org', '@type': 'CollectionPage', name: c.seo[lang].title, description: c.seo[lang].description,
        inLanguage: locales[lang].htmlLang ?? lang, url: `${SITE}/${lang}/${c.id}/`, mainEntity: itemList(lang, list) },
      images: [...new Set(list.filter((x) => x.image).map((x) => `${SITE}${x.image}`))],
    }));
  }
  for (const c of cards) {
    const cat = catOf[c.category];
    const t = c.text[lang];
    const seo = cardSeo[lang][c.id];
    const alt = cardImageAlt(t.title, seo.pic);
    const url = `${SITE}/${lang}/card/${c.id}/`;
    const imgUrl = c.image ? `${SITE}${c.image}` : null;
    const related = relatedCards(c);
    const figure = c.image
      ? `<figure><img src="${c.image}" srcset="${c.image.replace(/\.webp$/, '-540.webp')} 540w, ${c.image} 1080w" sizes="(max-width: 768px) 70vw, 540px" width="1080" height="1080" fetchpriority="high" decoding="async" alt="${esc(alt)}" /><figcaption><strong>${esc(t.title)}</strong> ${esc(t.body)}</figcaption></figure>`
      : `<p><strong>${esc(t.title)}</strong> ${esc(t.body)}</p>`;
    const crumbs = `<nav aria-label="breadcrumb"><a href="/${lang}/">HelloCard365</a> › <a href="/${lang}/${cat.id}/">${esc(cat.name[lang])}</a></nav>`;
    const siblings = cards.filter((x) => x.image && x.image === c.image && x.id !== c.id);
    const about = `<p class="card-about">${esc(ui[lang].card.about.replace('{pic}', seo.pic))}</p>`;
    // Like the app's message picker: other cards with this picture (links), then other messages of the type that fit it.
    const shownIds = new Set([c.id, ...siblings.map((x) => x.id), ...related.map((x) => x.id)]);
    const seen = new Set([c, ...siblings, ...related].map((x) => `${x.text[lang].title}\n${x.text[lang].body}`));
    const pool = cards.filter((x) => x.category === c.category);
    const start = Math.max(0, pool.findIndex((x) => x.id > c.id));
    const extra = [];
    for (const x of [...pool.slice(start), ...pool.slice(0, start)]) {
      const k = `${x.text[lang].title}\n${x.text[lang].body}`;
      if (shownIds.has(x.id) || seen.has(k) || siblings.length + extra.length >= 6) continue;
      seen.add(k); extra.push(x);
    }
    const msgs = extra.map((x) => `<li>${esc(x.text[lang].title)} — ${esc(x.text[lang].body)}</li>`).join('');
    const same = siblings.length || extra.length
      ? `<section>${h2(ui[lang].pick.title)}${siblings.length ? cardList(lang, siblings) : ''}${msgs ? `<ul>${msgs}</ul>` : ''}</section>` : '';
    const more = related.length ? `<section><h2>${esc(cat.seo[lang].title)}</h2>${cardList(lang, related)}<p><a href="/${lang}/${cat.id}/">${esc(cat.name[lang])}</a></p></section>` : '';
    urls.push(page({
      lang, rest: `card/${c.id}/`, title: cardSeoTitle(t.title, cat.name[lang], seo.tag),
      description: `${t.body} ${locales[lang].cardSuffix}`,
      body: crumbs + figure + about + same + more,
      jsonLd: { '@context': 'https://schema.org', '@graph': [
        { '@type': 'CreativeWork', '@id': `${url}#card`, name: t.title, text: t.body, inLanguage: locales[lang].htmlLang ?? lang, isAccessibleForFree: true, url,
          genre: cat.name[lang], ...(imgUrl ? { image: { '@id': `${url}#image` } } : {}) },
        ...(imgUrl ? [{ '@type': 'ImageObject', '@id': `${url}#image`, contentUrl: imgUrl, url: imgUrl, width: 1080, height: 1080,
          encodingFormat: 'image/webp', name: t.title, caption: alt, description: seo.pic, inLanguage: locales[lang].htmlLang ?? lang,
          thumbnailUrl: `${SITE}${c.image.replace(/\.webp$/, '-540.webp')}`, isAccessibleForFree: true,
          creator: { '@type': 'Organization', name: 'HelloCard365', url: SITE }, creditText: 'HelloCard365', copyrightNotice: '© HelloCard365',
          license: `${SITE}/${lang}/copyright/`, acquireLicensePage: `${SITE}/${lang}/copyright/` }] : []),
        { '@type': 'BreadcrumbList', itemListElement: [
          { '@type': 'ListItem', position: 1, name: 'HelloCard365', item: `${SITE}/${lang}/` },
          { '@type': 'ListItem', position: 2, name: cat.name[lang], item: `${SITE}/${lang}/${cat.id}/` },
          { '@type': 'ListItem', position: 3, name: t.title, item: url }] },
      ] },
      extra: c.image ?? '', // a new picture counts as a change
      image: ogImageFor(c),
      imageAlt: alt,
      ogDescription: t.body, // link previews show only the card message, no site promotion
      images: c.image ? [imgUrl] : [],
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

const today = new Date().toISOString().slice(0, 10);
writeFileSync(`${dist}indexnow-manifest.json`, JSON.stringify(pageHashes));
// Sitemaps: sitemap.xml is the index (the address already registered in Search Console); one file per language
// lists its pages with their language alternates and the card pictures each page shows (Google image sitemap).
const xmlEsc = (v) => v.replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/>/g, '&gt;');
for (const lang of LANGS) {
  writeFileSync(`${dist}sitemap-${lang}.xml`, `<?xml version="1.0" encoding="UTF-8"?>
<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9" xmlns:xhtml="http://www.w3.org/1999/xhtml" xmlns:image="http://www.google.com/schemas/sitemap-image/1.1">
${urls.filter((u) => u.lang === lang).map((u) => `  <url><loc>${xmlEsc(u.url)}</loc><lastmod>${today}</lastmod>${
  LANGS.flatMap((l) => hreflangs(l).map((h) => `<xhtml:link rel="alternate" hreflang="${h}" href="${SITE}/${l}/${u.rest}"/>`)).join('')
}<xhtml:link rel="alternate" hreflang="x-default" href="${SITE}/en/${u.rest}"/>${
  [...new Set(u.images)].map((i) => `<image:image><image:loc>${xmlEsc(i)}</image:loc></image:image>`).join('')}</url>`).join('\n')}
</urlset>
`);
}
writeFileSync(`${dist}sitemap.xml`, `<?xml version="1.0" encoding="UTF-8"?>
<sitemapindex xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">
${LANGS.map((l) => `  <sitemap><loc>${SITE}/sitemap-${l}.xml</loc><lastmod>${today}</lastmod></sitemap>`).join('\n')}
</sitemapindex>
`);
// RSS 2.0 (Korean): the 100 most recently published cards, for Naver Search Advisor and feed readers.
// Publish date = the day the card's final picture went live (license.note "imported YYYY-MM-DD", which matches
// the git history of public/cards/), shown in Korean time. Links always use the public domain.
{
  const RSS_SITE = 'https://hellocard365.com';
  const cdata = (v) => `<![CDATA[${String(v).replace(/]]>/g, ']]]]><![CDATA[>')}]]>`;
  const published = (c) => (c.license?.note ?? '').match(/\d{4}-\d{2}-\d{2}/)?.[0] ?? c.createdAt.slice(0, 10);
  const DAYS = ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'];
  const MONTHS = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
  const rfc822 = (ymd) => { const d = new Date(`${ymd}T00:00:00Z`); return `${DAYS[d.getUTCDay()]}, ${String(d.getUTCDate()).padStart(2, '0')} ${MONTHS[d.getUTCMonth()]} ${d.getUTCFullYear()} 00:00:00 +0900`; };
  const items = cards.map((c, i) => ({ c, i, date: published(c) })).filter(({ c }) => c.image && c.text.ko)
    .sort((a, b) => b.date.localeCompare(a.date) || b.i - a.i).slice(0, 100);
  const item = ({ c, date }) => {
    const t = c.text.ko, cat = catOf[c.category], seo = cardSeo.ko[c.id];
    const url = `${RSS_SITE}/ko/card/${c.id}/`, img = `${RSS_SITE}${c.image}`;
    const size = existsSync(`${dist}${c.image.slice(1)}`) ? readFileSync(`${dist}${c.image.slice(1)}`).length : 0;
    const html = `<p><img src="${img}" alt="${esc(cardImageAlt(t.title, seo.pic))}" width="1080" height="1080" /></p>`
      + `<p><strong>${esc(t.title)}</strong></p><p>${esc(t.body)}</p><p>${esc(seo.pic)}</p>`
      + `<p><a href="${url}">회원가입 없이 무료로 카드 보내기</a></p>`;
    return `    <item>
      <title>${xmlEsc(cardSeoTitle(t.title, cat.name.ko, seo.tag))}</title>
      <link>${url}</link>
      <guid isPermaLink="true">${url}</guid>
      <pubDate>${rfc822(date)}</pubDate>
      <category>${xmlEsc(cat.name.ko)}</category>
      <description>${cdata(html)}</description>
      <enclosure url="${img}" length="${size}" type="image/webp" />
    </item>`;
  };
  writeFileSync(`${dist}rss.xml`, `<?xml version="1.0" encoding="UTF-8"?>
<rss version="2.0" xmlns:atom="http://www.w3.org/2005/Atom">
  <channel>
    <title>${xmlEsc(locales.ko.home[0])}</title>
    <link>${RSS_SITE}/ko/</link>
    <description>${xmlEsc(locales.ko.home[1])}</description>
    <language>ko</language>
    <lastBuildDate>${rfc822(items[0].date)}</lastBuildDate>
    <atom:link href="${RSS_SITE}/rss.xml" rel="self" type="application/rss+xml" />
    <image><url>${RSS_SITE}/icons/icon-192.png</url><title>${xmlEsc(locales.ko.home[0])}</title><link>${RSS_SITE}/ko/</link></image>
${items.map(item).join('\n')}
  </channel>
</rss>
`);
}
writeFileSync(`${dist}robots.txt`, `User-agent: *
Allow: /
Disallow: /admin
${LANGS.flatMap((l) => ['my', 'login', 'favorites', 'consent'].map((p) => `Disallow: /${l}/${p}/`)).join('\n')}

Sitemap: ${SITE}/sitemap.xml
`);
// Real 404: Netlify serves dist/404.html with status 404 for unmatched paths; the app then renders NotFoundPage.
writeFileSync(`${dist}404.html`, template
  .replace(/<title>[^<]*<\/title>/, '<title>Page not found · HelloCard365</title>')
  .replace('<!--head-extra-->', '<meta name="robots" content="noindex" />'));
console.log(`prerendered ${urls.length} pages for ${SITE} (${urls.reduce((n, u) => n + u.images.length, 0)} image entries in ${LANGS.length} language sitemaps)`);
