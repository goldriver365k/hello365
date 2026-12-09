// Search texts for a card, shared by the app and scripts/prerender.mjs so both write the same title.
// The picture description (`pic`) and the title tag (`tag`) are made at build time by scripts/seo/card-seo.mjs.

/** Page title of a card: its greeting title, a short tag when another card of that language has the same title, its greeting type. */
export function cardSeoTitle(title: string, categoryName: string, tag?: string): string {
  const head = tag ? `${title} (${tag})` : title;
  return title === categoryName && !tag ? title : `${head} — ${categoryName}`;
}

/** Alt text of a card picture: greeting title + what the picture shows. */
export function cardImageAlt(title: string, pic?: string): string {
  return pic ? `${title} — ${pic}` : title;
}

/** URL of a card picture at the size compose.ts draws it (≤720 backing pixels use the 540px file). */
export function cardImageSrc(image: string, px: number): string {
  return px <= 720 ? image.replace(/\.webp$/, '-540.webp') : image;
}
