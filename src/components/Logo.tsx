/** HelloCard365 logo: a greeting card with a rising sun + wordmark. */
export function LogoMark({ size = 40 }: { size?: number }) {
  return (
    <svg width={size} height={size} viewBox="0 0 64 64" aria-hidden="true">
      <rect x="4" y="8" width="56" height="48" rx="10" fill="#FFFFFF" stroke="#E9A23B" strokeWidth="4" />
      <clipPath id="lm-clip"><rect x="6" y="10" width="52" height="44" rx="8" /></clipPath>
      <g clipPath="url(#lm-clip)">
        <circle cx="32" cy="44" r="13" fill="#E9A23B" />
        <g stroke="#E9A23B" strokeWidth="3.5" strokeLinecap="round">
          <line x1="32" y1="16" x2="32" y2="24" />
          <line x1="13" y1="25" x2="18.5" y2="30.5" />
          <line x1="51" y1="25" x2="45.5" y2="30.5" />
        </g>
        <rect x="0" y="44" width="64" height="20" fill="#F5E5C8" />
      </g>
    </svg>
  );
}

export function Logo({ compact = false }: { compact?: boolean }) {
  return (
    <span className="inline-flex items-center gap-2">
      <LogoMark size={compact ? 36 : 42} />
      <span className="font-extrabold tracking-tight text-[20px] min-[400px]:text-[22px] sm:text-[24px] leading-none">
        <span className="text-ink">HelloCard</span>
        <span className="text-sun-dark">365</span>
      </span>
    </span>
  );
}
