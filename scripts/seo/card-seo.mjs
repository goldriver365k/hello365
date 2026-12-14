// Builds the search texts for every card and language: picture description (alt text) and a title tag that
// keeps page titles unique. Used by scripts/split-cards.mjs (app data) and scripts/prerender.mjs (static pages).
// New pictures: add their motifs to src/data/imageMotifs.json; until then the description falls back to the
// greeting type (scripts/seo-audit.mjs reports pictures without motifs).
import { readFileSync } from 'node:fs';
import { MOTIF_WORDS } from './motif-words.mjs';

const read = (p) => JSON.parse(readFileSync(new URL(p, import.meta.url), 'utf8'));
export const IMAGE_MOTIFS = read('../../src/data/imageMotifs.json');

const AND = { ko: ', ', en: ' and ', ja: 'と', zh: '和', tw: '和', es: ' y ', vi: ' và ', pt: ' e ', id: ' dan ', fr: ' et ', th: 'และ', hi: ' और ', de: ' und ', it: ' e ', ru: ' и ', tr: ' ve ', ms: ' dan ', fil: ' at ', bn: ' ও ', ar: ' و' };
const SEP = { ja: '、', zh: '、', tw: '、', th: ' ' };
// Korean "and": 과 after a final consonant, 와 after a vowel (커피와 창가, 크리스마스 리스와 문)
const koAnd = (w) => { const c = w.charCodeAt(w.length - 1) - 0xac00; return c >= 0 && c < 11172 && c % 28 ? '과 ' : '와 '; };
const join = (lang, words) => {
  if (words.length < 2) return words.join('');
  const head = words.slice(0, -1).join(SEP[lang] ?? ', ');
  return head + (lang === 'ko' ? koAnd(head) : AND[lang]) + words.at(-1);
};

// {cat} = greeting type name, {m} = what the picture shows
const WITH = {
  ko: '{m} 그림의 {cat} 인사카드', en: '{cat} card with {m}', ja: '{m}の{cat}カード', zh: '有{m}的{cat}问候卡', tw: '有{m}的{cat}問候卡',
  es: 'Tarjeta de «{cat}» con {m}', vi: 'Thiệp {cat} với {m}', pt: 'Cartão de “{cat}” com {m}', id: 'Kartu {cat} dengan {m}',
  fr: 'Carte « {cat} » avec {m}', th: 'การ์ด{cat} ภาพ{m}', hi: '{m} वाला {cat} कार्ड',
  de: '{cat}-Karte mit {m}', it: 'Cartolina «{cat}» con {m}', ru: 'Открытка «{cat}» с изображением: {m}', tr: '{m} görselli {cat} kartı', ms: 'Kad {cat} dengan {m}', fil: '{cat} card na may {m}', bn: '{m} সহ {cat} কার্ড', ar: 'بطاقة {cat} مع {m}',
};
const PLAIN = {
  ko: '{cat} 인사카드', en: '{cat} greeting card', ja: '{cat}のあいさつカード', zh: '{cat}问候卡', tw: '{cat}問候卡', es: 'Tarjeta de «{cat}»',
  vi: 'Thiệp {cat}', pt: 'Cartão de “{cat}”', id: 'Kartu ucapan {cat}', fr: 'Carte « {cat} »', th: 'การ์ดอวยพร{cat}', hi: '{cat} शुभकामना कार्ड',
  de: '{cat}-Grußkarte', it: 'Cartolina «{cat}»', ru: 'Открытка «{cat}»', tr: '{cat} tebrik kartı', ms: 'Kad ucapan {cat}', fil: '{cat} greeting card', bn: '{cat} শুভেচ্ছা কার্ড', ar: 'بطاقة تهنئة {cat}',
};
const fill = (tpl, vars) => tpl.replace(/\{(\w+)\}/g, (_, k) => vars[k]);

export const imageName = (image) => (image ? image.split('/').pop().replace(/\.[a-z]+$/, '') : null);
export const motifsOf = (image) => IMAGE_MOTIFS[imageName(image)] ?? [];

/** What a picture shows, in `lang` (e.g. "Good Morning card with coffee and a window"). */
export function pictureDescription(image, catName, lang) {
  const words = motifsOf(image).map((m) => MOTIF_WORDS[m]?.[lang]).filter(Boolean);
  return words.length ? fill(WITH[lang], { cat: catName, m: join(lang, words) }) : fill(PLAIN[lang], { cat: catName });
}

/**
 * Per language and card: { pic, tag }. `tag` is set only when the card's title repeats another card's title in that
 * language — first the picture's motifs, then the start of the message, then a number keep the page titles unique.
 */
export function buildCardSeo(cards, categories, langs) {
  const catName = Object.fromEntries(categories.map((c) => [c.id, c.name]));
  const out = {};
  for (const lang of langs) {
    const res = {};
    const byTitle = new Map();
    for (const c of cards) {
      res[c.id] = { pic: pictureDescription(c.image, catName[c.category][lang], lang), tag: '' };
      const key = `${c.text[lang].title}\n${c.category}`;
      byTitle.set(key, [...(byTitle.get(key) ?? []), c]);
    }
    for (const group of byTitle.values()) {
      if (group.length < 2) continue;
      const tags = group.map((c) => join(lang, motifsOf(c.image).slice(0, 2).map((m) => MOTIF_WORDS[m]?.[lang]).filter(Boolean)));
      group.forEach((c, i) => {
        let tag = tags[i];
        if (!tag || tags.filter((t) => t === tag).length > 1) {
          const body = c.text[lang].body;
          const snippet = [...body].length > 24 ? `${[...body].slice(0, 22).join('').trimEnd()}…` : body;
          tag = tag ? `${tag} · ${snippet}` : snippet;
        }
        res[c.id].tag = tag;
      });
      // still equal (same picture and same opening words): number them
      const seen = new Map();
      for (const c of group) {
        const t = res[c.id].tag;
        const n = (seen.get(t) ?? 0) + 1;
        seen.set(t, n);
        if (n > 1) res[c.id].tag = `${t} ${n}`;
      }
    }
    out[lang] = res;
  }
  return out;
}
