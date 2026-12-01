import { useEffect, useRef, useState } from 'react';
import { useI18n } from '../i18n/I18nProvider';
import { adConsent, adSlotId, adsConfigured, ADSENSE_CLIENT, loadAdSense } from '../lib/ads';
import { useSettings, type AdSlotId } from '../lib/settings';

declare global { interface Window { adsbygoogle?: unknown[] } }

/**
 * A clearly labelled ad area, visually separated from cards and buttons.
 * Renders nothing until ads are approved, enabled by the admin and consented to.
 */
export function AdSlot({ slot, className = '' }: { slot: AdSlotId; className?: string }) {
  const { t } = useI18n();
  const settings = useSettings();
  const ref = useRef<HTMLModElement>(null);
  const [consent, setConsent] = useState(adConsent());
  const unit = adSlotId(slot);
  const enabled = adsConfigured && !!unit && settings.features.ads && settings.ads.slots[slot] !== false && consent === 'granted';

  useEffect(() => {
    const on = () => setConsent(adConsent());
    window.addEventListener('hc365:ads-consent', on);
    return () => window.removeEventListener('hc365:ads-consent', on);
  }, []);
  useEffect(() => {
    if (!enabled) return;
    loadAdSense();
    try { (window.adsbygoogle = window.adsbygoogle || []).push({}); } catch { /* ignore */ }
  }, [enabled]);

  if (!enabled) return null;
  return (
    <aside aria-label={t.ads.label} className={`my-8 rounded-2xl border border-dashed border-ink/20 bg-white/60 p-3 ${className}`} data-ad-slot-name={slot}>
      <p className="mb-1 text-center text-base text-ink/70">{t.ads.label}</p>
      <ins ref={ref} className="adsbygoogle block" style={{ display: 'block', minHeight: 100 }}
        data-ad-client={ADSENSE_CLIENT} data-ad-slot={unit} data-ad-format="auto" data-full-width-responsive="true" />
    </aside>
  );
}
