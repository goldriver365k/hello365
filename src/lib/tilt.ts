import { useCallback, useRef, type PointerEvent } from 'react';
import { useMotionPref } from './motionPref';

/**
 * The top print of today's card leans toward the pointer (max 6°), like a card held in the hand.
 * Mouse/pen only (touch scrolls), and only when the member's motion preference allows it.
 */
export function useTilt(max = 6) {
  const ref = useRef<HTMLAnchorElement>(null);
  const [motion] = useMotionPref();
  const move = useCallback((e: PointerEvent<HTMLElement>) => {
    const el = ref.current;
    if (!el || !motion || e.pointerType === 'touch') return;
    const r = el.getBoundingClientRect();
    const x = (e.clientX - r.left) / r.width - 0.5;
    const y = (e.clientY - r.top) / r.height - 0.5;
    el.style.transition = 'transform .08s linear';
    el.style.transform = `rotateY(${(x * max * 2).toFixed(2)}deg) rotateX(${(-y * max * 2).toFixed(2)}deg) translateZ(0)`;
  }, [motion, max]);
  const reset = useCallback(() => {
    const el = ref.current;
    if (!el) return;
    el.style.transition = 'transform .5s cubic-bezier(.22,1,.36,1)';
    el.style.transform = '';
  }, []);
  return { ref, move, reset };
}
