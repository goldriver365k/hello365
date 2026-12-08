/**
 * Link previews for shared cards that carry the sender's own changes (?title=…&body=…&to=…&from=…&bg=…).
 * WhatsApp, Facebook, LINE, Telegram, KakaoTalk and SMS apps read only the static HTML (og:title / og:description /
 * og:image), so without this the preview would show the default card text. Used by the Netlify edge function
 * netlify/edge-functions/card-preview.ts — no imports, so it runs both there (Deno) and in vitest.
 */
export interface PreviewData {
  /** card id → absolute og:image URL (written by scripts/prerender.mjs into /share-preview.json) */
  og: Record<string, string>;
  /** language → "Dear {name}" / "— {name}" (src/data/locales.json `to` / `from`) */
  to: Record<string, string>;
  from: Record<string, string>;
}

const EDIT_KEYS = ['title', 'body', 'to', 'from', 'bg'] as const;

/** True when the shared link changes something a preview shows (text or background). */
export function hasPreviewEdits(params: URLSearchParams): boolean {
  return EDIT_KEYS.some((k) => !!params.get(k)?.trim());
}

const esc = (s: string) => s.replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/>/g, '&gt;').replace(/"/g, '&quot;');
const clean = (v: string | null) => (v ?? '').replace(/\s+/g, ' ').trim().slice(0, 200);

function setMeta(html: string, attr: 'property' | 'name', key: string, value: string): string {
  const re = new RegExp(`(<meta ${attr}="${key.replace(/[:]/g, '\\:')}" content=")[^"]*(")`);
  return re.test(html) ? html.replace(re, (_m, a: string, b: string) => `${a}${esc(value)}${b}`) : html;
}
const getMeta = (html: string, attr: string, key: string) =>
  html.match(new RegExp(`<meta ${attr}="${key}" content="([^"]*)"`))?.[1]
    ?.replace(/&quot;/g, '"').replace(/&lt;/g, '<').replace(/&gt;/g, '>').replace(/&amp;/g, '&') ?? '';

/** Rewrites the preview tags of a prerendered card page for the sender's link. Unknown or bad values are ignored. */
export function personalizeCardHtml(html: string, url: URL, data: PreviewData): string {
  const p = url.searchParams;
  const lang = url.pathname.split('/')[1] ?? '';
  const title = clean(p.get('title'));
  const body = clean(p.get('body'));
  const to = clean(p.get('to'));
  const from = clean(p.get('from'));
  const bg = p.get('bg') ?? '';
  let out = html;

  if (title) {
    out = setMeta(out, 'property', 'og:title', title);
    out = setMeta(out, 'name', 'twitter:title', title);
    out = out.replace(/<title>[^<]*<\/title>/, `<title>${esc(title)}</title>`);
  }
  if (body || to || from) {
    const fill = (fmt: string | undefined, name: string) => (fmt ?? '{name}').replace('{name}', name);
    const text = [to && fill(data.to[lang], to), body || getMeta(out, 'property', 'og:description'), from && fill(data.from[lang], from)]
      .filter(Boolean).join(' ');
    out = setMeta(out, 'property', 'og:description', text);
    out = setMeta(out, 'name', 'twitter:description', text);
    out = setMeta(out, 'name', 'description', text);
  }
  if (/^[a-z0-9-]{1,40}$/.test(bg) && data.og[bg]) {
    out = setMeta(out, 'property', 'og:image', data.og[bg]);
    out = setMeta(out, 'name', 'twitter:image', data.og[bg]);
  }
  // Facebook re-reads the page named in og:url — point it at this exact link, or it would show the default card.
  if (out !== html) out = setMeta(out, 'property', 'og:url', url.toString());
  return out;
}
