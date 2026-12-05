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
// One thumbnail drawing at a time, each started in a fresh task (after a macrotask break).
let turn: Promise<unknown> = Promise.resolve();
function inTurn<T>(job: () => Promise<T>): Promise<T> {
  const next = turn.then(() => new Promise<void>((r) => setTimeout(r, 0))).then(job);
  turn = next.catch(() => undefined);
  return next;
}

export function CardCanvas({
  card, lang, edits, size = 540, eager = false, alt, className = '', animated = false,
}: { card: GreetingCard; lang: Lang; edits?: CardEdits; size?: number; eager?: boolean; alt: string; className?: string; animated?: boolean }) {
  const ref = useRef<HTMLCanvasElement>(null);
  const fxRef = useRef<HTMLCanvasElement>(null);
  const [visible, setVisible] = useState(eager);
  const [onScreen, setOnScreen] = useState(eager);
  const [motionOn] = useMotionPref();
  // Backing-store pixels follow the displayed size × device pixel ratio (max 2), so cards stay sharp on phones.
  // `size` is only the first guess before layout is measured. Saving/sharing renders separately at 1080².
  const [px, setPx] = useState(size);
  const [drawn, setDrawn] = useState(false);
  useEffect(() => {
    const el = ref.current;
    if (!el || typeof ResizeObserver === 'undefined') return;
    let t: ReturnType<typeof setTimeout> | undefined;
    const measure = () => {
      const w = el.offsetWidth; // layout width (ignores entrance transforms)
      if (!w) return;
      const next = Math.min(1080, Math.max(160, Math.round(w * Math.min(window.devicePixelRatio || 1, 2))));
      setPx((cur) => (next > cur || (cur - next) / cur > 0.1 ? next : cur)); // never below the displayed size
    };
    const ro = new ResizeObserver(() => { clearTimeout(t); t = setTimeout(measure, 100); });
    measure();
    ro.observe(el);
    return () => { clearTimeout(t); ro.disconnect(); };
  }, []);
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
    // Thumbnails take turns (one drawing per task) so a row of cards never becomes one long main-thread task.
    (eager ? renderCard(off, card, lang, edits, px) as Promise<unknown> : inTurn<unknown>(() => (cancelled ? Promise.resolve() : renderCard(off, card, lang, edits, px)))).then(() => {
      if (cancelled || !ref.current) return;
      const c = ref.current;
      c.width = px;
      c.height = px;
      c.getContext('2d')!.drawImage(off, 0, 0);
      setDrawn(true);
    });
    return () => { cancelled = true; };
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [visible, card.id, lang, editsKey, px]);

  const kind = effectFor(card.art.theme, card.category, !!(edits?.bgCardId ? null : card.image));
  const runFx = animated && motionOn && onScreen && kind !== 'none';
  // Animated view: background → effect → text, so bold motion never hides the greeting.
  useEffect(() => {
    const c = fxRef.current;
    if (!runFx || !c) return;
    const fxPx = Math.min(px, 720);
    let raf = 0, cancelled = false;
    const ctx = c.getContext('2d')!;
    void renderCardLayers(card, lang, edits, fxPx).then((layers) => {
      if (cancelled) return;
      c.width = fxPx; c.height = fxPx;
      const fx = new CardEffect(kind, card.art.seed, textPosOf(card, edits));
      let last = performance.now(), acc = 0;
      const frame = (now: number) => {
        raf = requestAnimationFrame(frame);
        const dt = now - last; last = now; acc += dt;
        if (acc < 33 || document.hidden) return; // ~30 fps
        drawAnimatedFrame(ctx, fxPx, layers, fx, Math.min(acc, 100));
        acc = 0;
      };
      raf = requestAnimationFrame(frame);
    });
    return () => { cancelled = true; cancelAnimationFrame(raf); ctx.setTransform(1, 0, 0, 1, 0, 0); ctx.clearRect(0, 0, c.width, c.height); };
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [runFx, kind, card.id, lang, editsKey, px]);

  return (
    <div className={`relative overflow-hidden rounded-2xl ${className}`}>
      <canvas ref={ref} width={size} height={size} {...(alt ? { role: 'img', 'aria-label': alt } : { 'aria-hidden': true })} className={`block aspect-square w-full bg-sun-light transition-opacity duration-300 motion-reduce:transition-none ${drawn ? 'opacity-100' : 'opacity-90'}`} />
      {animated && <canvas ref={fxRef} aria-hidden="true" className="pointer-events-none absolute inset-0 h-full w-full" />}
    </div>
  );
}
