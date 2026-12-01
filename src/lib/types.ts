export type Lang = 'ko' | 'en';
export const LANGS: Lang[] = ['ko', 'en'];

export type ArtTheme =
  | 'sunrise' | 'coffee' | 'flowers' | 'nature' | 'watercolor' | 'sea' | 'leaves' | 'simple'
  | 'hearts' | 'golden' | 'animal' | 'clover' | 'night' | 'cake' | 'snow';

export type FontKey = 'noto-sans' | 'noto-serif' | 'gowun' | 'nanum-pen' | 'jua';
export type TextPosition = 'top' | 'center' | 'bottom';

export interface CardText { title: string; body: string }

export interface CardLayout {
  font: FontKey;
  titleSize: number; // px on a 1080 canvas
  bodySize: number;
  color: string;
  position: TextPosition;
  panel: boolean; // translucent panel behind text for legibility
}

export interface GreetingCard {
  id: string;
  category: string;
  art: { theme: ArtTheme; palette: string[]; seed: number };
  image: string | null; // final artwork path (WebP). null = procedural placeholder
  text: Record<Lang, CardText>;
  layout: CardLayout;
  featured?: boolean;
  createdAt: string;
  weekday?: number; // JS getDay(): 0=Sun..6=Sat
  occasion?: 'new-year' | 'christmas' | 'holiday';
  season?: 'spring' | 'summer' | 'autumn' | 'winter';
  license: { status: 'placeholder' | 'final'; source: string; note?: string };
}

export interface Category {
  id: string;
  icon: string;
  order: number;
  name: Record<Lang, string>;
  seo: Record<Lang, { title: string; description: string }>;
}

/** User edits applied on top of a card before composing the image. */
export interface CardEdits {
  title?: string;
  body?: string;
  font?: FontKey;
  titleSize?: number;
  bodySize?: number;
  color?: string;
  position?: TextPosition;
  from?: string; // sender name
  to?: string; // recipient name
}
