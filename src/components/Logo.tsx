import { useId } from 'react';

/** HelloCard365 mark (owner's logo: gold infinity loop with greeting cards and sparkles), redrawn as SVG. */
export function LogoMark({ size = 40 }: { size?: number }) {
  const gid = `hc-g-${useId().replace(/:/g, '')}`;
  return (
    <svg width={size * 1.2} height={size} viewBox="0 0 120 100" aria-hidden="true">
      <defs><linearGradient id={gid} gradientUnits="userSpaceOnUse" x1="10" y1="0" x2="110" y2="100"><stop offset="0" stopColor="#E2BE72"/><stop offset=".55" stopColor="#C4963F"/><stop offset="1" stopColor="#9C7330"/></linearGradient></defs><g fill="none" stroke={`url(#${gid})`} strokeLinecap="round" strokeLinejoin="round"><path strokeWidth="6.5" d="M60 66C52 54 42 48 32 48 20 48 13 57 13 66s7 18 19 18c10 0 20-6 28-18 8-12 18-18 28-18 12 0 19 9 19 18s-7 18-19 18c-10 0-20-6-28-18z"/><path strokeWidth="5" d="M37 56v20"/><path strokeWidth="5" d="M42 49V36l30-12h14v46c0 5-3 8-8 8"/><path strokeWidth="4.5" d="M58 29l24-10h14v27"/></g><g fill={`url(#${gid})`}><path d="M38 12l2.2 5.8L46 20l-5.8 2.2L38 28l-2.2-5.8L30 20l5.8-2.2z"/><path d="M49 5l1.3 3.4L53.7 10l-3.4 1.3L49 14.7l-1.3-3.4L44.3 10l3.4-1.3z"/></g>
    </svg>
  );
}

/** Logo lock-up: mark + "hellocard" (navy) "365" (gold), as in the owner's logo. */
export function Logo({ compact = false }: { compact?: boolean }) {
  return (
    <span className="inline-flex items-center gap-2">
      <LogoMark size={compact ? 34 : 40} />
      <span className="text-[21px] font-semibold leading-none tracking-[-0.01em] min-[400px]:text-[23px] sm:text-[25px]">
        <span className="text-brand-navy">hellocard</span>
        <span className="text-brand-gold">365</span>
      </span>
    </span>
  );
}
