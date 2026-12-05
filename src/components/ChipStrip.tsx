import { useEffect, useRef, useState, type ReactNode } from 'react';
import { ChevronLeft, ChevronRight } from 'lucide-react';

/** Horizontal category chips: right/left fade while more chips are hidden, arrows on wide screens, arrow keys when focused. */
export function ChipStrip({ label, prev, next, activeKey, children }: { label: string; prev: string; next: string; activeKey: string; children: ReactNode }) {
  const ref = useRef<HTMLDivElement>(null);
  const [edge, setEdge] = useState({ start: true, end: false });
  const update = () => {
    const el = ref.current;
    if (!el) return;
    setEdge({ start: el.scrollLeft <= 4, end: el.scrollLeft + el.clientWidth >= el.scrollWidth - 4 });
  };
  useEffect(() => {
    const el = ref.current;
    el?.querySelector('[aria-current="page"]')?.scrollIntoView({ block: 'nearest', inline: 'center' });
    update();
  }, [activeKey]);
  const by = (dir: 1 | -1) => ref.current?.scrollBy({ left: dir * ref.current.clientWidth * 0.7, behavior: 'smooth' });
  const mask = edge.start && edge.end ? 'none'
    : `linear-gradient(90deg, ${edge.start ? '#000 0' : 'transparent 0, #000 8%'}, ${edge.end ? '#000 100%' : '#000 88%, transparent 100%'})`;
  const arrow = 'hidden h-12 w-12 shrink-0 items-center justify-center rounded-full border-2 border-sun-light bg-white hover:border-sun disabled:opacity-40 md:flex';
  return (
    <nav aria-label={label} className="flex items-center gap-2">
      <button type="button" className={arrow} onClick={() => by(-1)} disabled={edge.start} aria-label={prev}><ChevronLeft size={26} aria-hidden="true" /></button>
      <div ref={ref} onScroll={update} tabIndex={0} aria-label={label} data-testid="chip-strip"
        onKeyDown={(e) => { if (e.key === 'ArrowRight') by(1); if (e.key === 'ArrowLeft') by(-1); }}
        style={{ maskImage: mask, WebkitMaskImage: mask }}
        className="-mx-4 flex min-w-0 flex-1 snap-x snap-proximity gap-2 overflow-x-auto px-4 pb-2 [scrollbar-width:none] after:block after:w-6 after:shrink-0 after:content-[''] md:mx-0 md:px-1">
        {children}
      </div>
      <button type="button" className={arrow} onClick={() => by(1)} disabled={edge.end} aria-label={next}><ChevronRight size={26} aria-hidden="true" /></button>
    </nav>
  );
}
