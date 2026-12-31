// Home page title/description in a season (shared by the app and scripts/prerender.mjs so both write the same text).
// New Year (Dec 26 – Jan 15): the home page is about New Year greeting cards — the words people search for then.

/** True from Dec 26 through Jan 15 (the same window as featuredOccasions' New Year). */
export function isNewYearSeason(d = new Date()): boolean {
  const m = d.getMonth() + 1, day = d.getDate();
  return (m === 12 && day >= 26) || (m === 1 && day <= 15);
}

/**
 * Home title + description for `lang` on date `d`. Korean gets its own wording around "새해 인사카드";
 * other languages use their New Year card page's search text. Outside the season: the usual home text.
 */
export function homeMeta(lang: string, base: [string, string], newYearSeo: { title: string; description: string } | undefined, d = new Date()): [string, string] {
  if (!isNewYearSeason(d)) return base;
  const y = d.getMonth() === 11 ? d.getFullYear() + 1 : d.getFullYear();
  if (lang === 'ko') {
    return [`새해 인사카드 무료 · ${y} 새해 복 많이 받으세요 | HelloCard365 매일인사365`,
      `${y} 새해 인사카드와 새해 인사말 이미지를 회원가입 없이 무료로 카카오톡에 보내세요. 새해 복 많이 받으세요 카드, 신년 덕담 카드 모음.`];
  }
  return newYearSeo ? [`${newYearSeo.title} · HelloCard365`, newYearSeo.description] : base;
}
