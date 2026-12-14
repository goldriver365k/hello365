export type Lang = 'ko' | 'en' | 'ja' | 'zh' | 'es' | 'vi' | 'pt' | 'id' | 'fr' | 'th' | 'hi' | 'tw' | 'de' | 'it' | 'ru' | 'tr' | 'ms' | 'fil' | 'bn' | 'ar';
export const LANGS: Lang[] = ['ko', 'en', 'ja', 'zh', 'es', 'vi', 'pt', 'id', 'fr', 'th', 'hi', 'tw', 'de', 'it', 'ru', 'tr', 'ms', 'fil', 'bn', 'ar'];

export type ArtTheme =
  | 'sunrise' | 'coffee' | 'flowers' | 'nature' | 'watercolor' | 'sea' | 'leaves' | 'simple'
  | 'hearts' | 'golden' | 'animal' | 'clover' | 'night' | 'cake' | 'snow';

export type FontKey = 'noto-sans' | 'noto-serif' | 'gowun' | 'nanum-pen' | 'jua';
export type TextPosition = 'top' | 'center' | 'bottom';
export type CardStyle = 'overlay' | 'frame';

export interface CardText { title: string; body: string; pic?: string; tag?: string } // pic: what the picture shows, tag: keeps page titles unique (src/lib/cardSeo.ts)

export interface CardLayout {
  font: FontKey;
  titleSize: number; // px on a 1080 canvas
  bodySize: number;
  color: string;
  position: TextPosition;
  panel: boolean; // translucent panel behind text for legibility
  shadow?: boolean; // soft text shadow (for photo cards without a panel)
  style?: CardStyle; // 'frame' = picture in a white frame, greeting written below it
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
  occasion?: 'new-year' | 'christmas' | 'holiday' | 'lunar-new-year' | 'chuseok' | 'parents-day' | 'teachers-day' | 'valentines' | 'childrens-day'
    | 'diwali' | 'holi' | 'raksha-bandhan' | 'india-independence' | 'ganesh-chaturthi' | 'navratri' | 'eid' | 'sankranti' | 'republic-day';
  season?: 'spring' | 'summer' | 'autumn' | 'winter';
  license: { status: 'placeholder' | 'final'; source: string; note?: string };
}

export interface Category {
  id: string;
  icon: string; // unicode fallback (text contexts)
  emoji: string; // Fluent 3D emoji file in public/emoji/<emoji>.webp
  order: number;
  name: Record<Lang, string>;
  seo: Record<Lang, { title: string; description: string }>;
  region?: string; // e.g. 'IN': a country's festival, listed all year on that country's language site (locales.json region)
  invite?: boolean; // invitations (wedding, first birthday): own photo, not in daily receiving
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
  textOffset?: { x: number; y: number }; // center of the text block on the 1080 canvas (drag-positioned)
  stickers?: Sticker[]; // emoji stickers placed in the editor
  bgCardId?: string; // borrow another card's background
  style?: CardStyle; // overlay (text on the picture) or frame (text below the picture)
  photo?: string; // the sender's own photo (data URL) — stays on the device, never put in links
}

export interface Sticker { name: string; x: number; y: number; size: number }
