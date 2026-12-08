import type { GreetingCard, Lang } from './types';

/** Distinguish cards with the same displayed name using their actual greeting. */
export function cardSearchMetadata(
  card: GreetingCard, lang: Lang, categoryName: string, suffix: string, catalog: GreetingCard[],
) {
  const { title, body } = card.text[lang];
  const label = title === categoryName ? title : `${title} — ${categoryName}`;
  const titleRepeated = catalog.some((other) => other.id !== card.id && other.category === card.category && other.text[lang]?.title === title);
  const bodyRepeated = catalog.some((other) => other.id !== card.id && other.text[lang]?.body === body);
  // Prefer a complete phrase when it fits the title.
  let pageTitle = label;
  if (titleRepeated) {
    const phrase = body.match(/^.+?[.!?。！？](?=\s|$)/u)?.[0] ?? body;
    const chars = Array.from(phrase.normalize());
    const prefix = chars.slice(0, 43).join('');
    const lastSpace = prefix.lastIndexOf(' ');
    const detail = chars.length > 43 ? `${lastSpace > 20 ? prefix.slice(0, lastSpace) : prefix}…` : phrase;
    pageTitle = `${label} · ${detail}`;
  }
  return {
    title: pageTitle,
    description: bodyRepeated ? `${label}. ${body} ${suffix}` : `${body} ${suffix}`,
  };
}
