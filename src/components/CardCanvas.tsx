import { useEffect, useRef, useState } from 'react';
import { renderCard, renderCardLayers } from '../lib/compose';
import { CardEffect, drawAnimatedFrame, effectFor } from '../lib/effects';
import { useMotionPref } from '../lib/motionPref';
import type { CardEdits, GreetingCard, Lang } from '../lib/types';

export const textPosOf = (card: GreetingCard, edits?: CardEdits) =>
  edits?.textOffset ? (edits.textOffset.y < 400 ? 'top' : edits.textOffset.y > 700 ? 'bottom' : 'center') : (edits?.position ?? card.layout.position);

/**
 * Renders a card to a <canvas>. Lazy: draws only when scrolled into view.
 * `animated` adds a light effect layer on top (large views only), honoring the motion preference.
 */
export function CardCanvas({
  card, lang, edits, size = 540, eager = false, alt, className = '', animated = false,
}: { card: GreetingCard; lang: Lang; edits?: CardEdits; size?: number; eager?: boolean; alt: string; className?: string; animated?: boolean }) {
  const ref = useRef<HTMLCanvasElement>(null);
  const fxRef = useRef<HTMLCanvasElement>(null);
  const [visible, setVisible] = useState(eager);
  const [onScreen, setOnScreen] = useState(eager);
  const [motionOn] = useMotionPref();
  const editsKey = JSON.stringify(edits ?? {});

  useEffect(() => {
    if (!ref.current) return;
    if (typeof IntersectionObserver === 'undefined') { setVisible(true); setOnScreen(true); return; }
    const io = new IntersectionObserver((entries) => {
      const v = entries.some((e) => e.isIntersecting);
      setOnScreen(v);
      if (v) setVisible(true);
    }, { rootMargin: '300px' });
    io.observe(ref.current);
    return () => io.disconnect();
  }, []);

  useEffect(() => {
    if (!visible || !ref.current) return;
    let cancelled = false;
    const off = document.createElement('canvas');
    renderCard(off, card, lang, edits, size).then(() => {
      if (cancelled || !ref.current) return;
      const c = ref.current;
      c.width = size;
      c.height = size;
      c.getContext('2d')!.drawImage(off, 0, 0);
    });
    return () => { cancelled = true; };
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [visible, card.id, lang, editsKey, size]);

  const kind = effectFor(card.art.theme, card.category, !!(edits?.bgCardId ? null : card.image));
  const runFx = animated && motionOn && onScreen && kind !== 'none';
  // Animated view: background → effect → text, so bold motion never hides the greeting.
  useEffect(() => {
    const c = fxRef.current;
    if (!runFx || !c) return;
    const px = Math.min(size, 600);
    let raf = 0, cancelled = false;
    const ctx = c.getContext('2d')!;
    void renderCardLayers(card, lang, edits, px).then((layers) => {
      if (cancelled) return;
      c.width = px; c.height = px;
      const fx = new CardEffect(kind, card.art.seed, textPosOf(card, edits));
      let last = performance.now(), acc = 0;
      const frame = (now: number) => {
        raf = requestAnimationFrame(frame);
        const dt = now - last; last = now; acc += dt;
        if (acc < 33 || document.hidden) return; // ~30 fps
        drawAnimatedFrame(ctx, px, layers, fx, Math.min(acc, 100));
        acc = 0;
      };
      raf = requestAnimationFrame(frame);
    });
    return () => { cancelled = true; cancelAnimationFrame(raf); ctx.setTransform(1, 0, 0, 1, 0, 0); ctx.clearRect(0, 0, c.width, c.height); };
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [runFx, kind, card.id, lang, editsKey, size]);

  return (
    <div className={`relative overflow-hidden rounded-2xl ${className}`}>
      <canvas ref={ref} width={size} height={size} {...(alt ? { role: 'img', 'aria-label': alt } : { 'aria-hidden': true })} className="block aspect-square w-full bg-sun-light" />
      {animated && <canvas ref={fxRef} aria-hidden="true" className="pointer-events-none absolute inset-0 h-full w-full" />}
    </div>
  );
}
