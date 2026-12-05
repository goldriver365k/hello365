/** HelloCard365 mark: the owner's logo (gold infinity loop with greeting cards and sparkles), cut out from the supplied artwork. */
export function LogoMark({ size = 40 }: { size?: number }) {
  // Artwork is 233×188 — sharp at up to ~4× the header size.
  return <img src="/brand/mark.webp" width={Math.round(size * 233 / 188)} height={size} alt="" aria-hidden="true" decoding="async" className="select-none" draggable={false} />;
}

/** Logo lock-up as in the owner's logo: mark + "hellocard" (navy) "365" (gold), geometric bold lettering. */
export function Logo({ compact = false }: { compact?: boolean }) {
  return (
    <span className="inline-flex shrink-0 items-center gap-2">
      {/* On the narrowest phones (<360px) the compact header shows the wordmark only, so nothing overflows. */}
      <span className={compact ? 'max-[359px]:hidden' : undefined}><LogoMark size={compact ? 36 : 46} /></span>
      <span className="font-logo whitespace-nowrap text-[20px] font-bold leading-none tracking-[-0.02em] min-[400px]:text-[22px] sm:text-[25px]">
        <span className="text-brand-navy">hellocard</span>
        <span className="text-brand-gold">365</span>
      </span>
    </span>
  );
}
