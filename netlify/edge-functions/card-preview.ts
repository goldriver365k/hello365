// Netlify Edge Function: link previews (og:title / og:description / og:image) that show the sender's own message
// when a card link with edits is shared to WhatsApp, Facebook, LINE, Telegram, KakaoTalk or SMS.
// Links without edits pass straight through untouched (no extra work, cached as before).
import { hasPreviewEdits, personalizeCardHtml, type PreviewData } from '../../src/lib/cardPreview.ts';

let data: PreviewData | null = null;

async function previewData(origin: string): Promise<PreviewData> {
  if (!data) {
    const res = await fetch(`${origin}/share-preview.json`);
    if (!res.ok) throw new Error(`share-preview.json ${res.status}`);
    data = (await res.json()) as PreviewData;
  }
  return data;
}

export default async (req: Request, context: { next: () => Promise<Response> }) => {
  const url = new URL(req.url);
  if (!hasPreviewEdits(url.searchParams)) return; // continue to the static page
  const res = await context.next();
  try {
    if (!res.ok || !(res.headers.get('content-type') ?? '').includes('text/html')) return res;
    const html = await res.clone().text();
    const out = personalizeCardHtml(html, url, await previewData(url.origin));
    if (out === html) return res;
    const headers = new Headers(res.headers);
    headers.delete('content-length');
    headers.delete('etag');
    return new Response(out, { status: res.status, headers });
  } catch (e) {
    console.error('card-preview', e);
    return res; // never break the page because of a preview
  }
};

export const config = { path: '/*/card/*' };
