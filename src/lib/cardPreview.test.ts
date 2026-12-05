import { describe, expect, it } from 'vitest';
import { existsSync } from 'node:fs';
import cards from '../data/cards.json';
import { hasPreviewEdits, personalizeCardHtml, type PreviewData } from './cardPreview';

const PAGE = `<html lang="ko"><head><title>좋은 아침 | HelloCard365</title>
<meta name="description" content="기본 설명" />
<meta property="og:title" content="좋은 아침 | HelloCard365" />
<meta property="og:image" content="https://hellocard365.com/og/a.jpg" />
<meta property="og:url" content="https://hellocard365.com/ko/card/good-morning-003/" />
<meta property="og:description" content="당신의 하루에 따뜻한 햇살이 가득하길 바랍니다." />
<meta name="twitter:image" content="https://hellocard365.com/og/a.jpg" />
</head></html>`;
const DATA: PreviewData = {
  og: { 'love-001': 'https://hellocard365.com/og/b.jpg' },
  to: { ko: '{name}님께' },
  from: { ko: '— {name} 드림' },
};
const at = (q: string) => new URL(`https://hellocard365.com/ko/card/good-morning-003/?v=1&${q}`);

describe('shared-link previews (card-preview edge function)', () => {
  it('leaves links without edits alone', () => {
    expect(hasPreviewEdits(at('').searchParams)).toBe(false);
    expect(hasPreviewEdits(at('c=FF0000&ts=80').searchParams)).toBe(false);
    expect(personalizeCardHtml(PAGE, at(''), DATA)).toBe(PAGE);
  });

  it("shows the sender's title, message, to and from", () => {
    const out = personalizeCardHtml(PAGE, at('title=사랑하는 엄마&body=늘 건강하세요&to=엄마&from=민수'), DATA);
    expect(out).toContain('<meta property="og:title" content="사랑하는 엄마" />');
    expect(out).toContain('<title>사랑하는 엄마</title>');
    expect(out).toContain('<meta property="og:description" content="엄마님께 늘 건강하세요 — 민수 드림" />');
    expect(out).toContain('og:url" content="https://hellocard365.com/ko/card/good-morning-003/?v=1&amp;title=');
  });

  it('keeps the default message when only to/from change, and swaps a known background picture', () => {
    const out = personalizeCardHtml(PAGE, at('to=할머니&bg=love-001'), DATA);
    expect(out).toContain('content="할머니님께 당신의 하루에 따뜻한 햇살이 가득하길 바랍니다."');
    expect(out).toContain('<meta property="og:image" content="https://hellocard365.com/og/b.jpg" />');
    expect(out).toContain('<meta name="twitter:image" content="https://hellocard365.com/og/b.jpg" />');
  });

  it('escapes what senders type and ignores unknown backgrounds', () => {
    const out = personalizeCardHtml(PAGE, at(`title=${encodeURIComponent('"><script>x</script>')}&bg=../../etc`), DATA);
    expect(out).not.toContain('<script>');
    expect(out).toContain('content="&quot;&gt;&lt;script&gt;x&lt;/script&gt;"');
    expect(out).toContain('https://hellocard365.com/og/a.jpg');
  });
});

describe('link-preview pictures', () => {
  it('every card picture has a JPEG preview in public/og (run scripts/make-og.py after adding pictures)', () => {
    const missing = [...new Set((cards as { image?: string }[]).map((c) => c.image).filter(Boolean) as string[])]
      .map((img) => img.split('/').pop()!.replace(/\.[a-z]+$/, '.jpg'))
      .filter((name) => !existsSync(`public/og/${name}`));
    expect(missing).toEqual([]);
  });
});
