import { useEffect, useRef, useState } from 'react';
import { renderCard } from '../lib/compose';
import type { CardEdits, GreetingCard, Lang } from '../lib/types';

/**
 * Renders a card to a <canvas>. Lazy: draws only when scrolled into view.
 * `size` is the internal pixel size (display size is controlled by CSS).
 */
export function CardCanvas({
  card, lang, edits, size = 540, eager = false, alt, className = '',
}: { card: GreetingCard; lang: Lang; edits?: CardEdits; size?: number; eager?: boolean; alt: string; className?: string }) {
  const ref = useRef<HTMLCanvasElement>(null);
  const [visible, setVisible] = useState(eager);
  const editsKey = JSON.stringify(edits ?? {});

  useEffect(() => {
    if (visible || !ref.current) return;
    if (typeof IntersectionObserver === 'undefined') return setVisible(true);
    const io = new IntersectionObserver((entries) => {
      if (entries.some((e) => e.isIntersecting)) {
        setVisible(true);
        io.disconnect();
      }
    }, { rootMargin: '300px' });
    io.observe(ref.current);
    return () => io.disconnect();
  }, [visible]);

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

  return (
    <canvas
      ref={ref}
      width={size}
      height={size}
      role="img"
      aria-label={alt}
      className={`block w-full aspect-square rounded-2xl bg-sun-light ${className}`}
    />
  );
}
