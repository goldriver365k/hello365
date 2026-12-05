import { useEffect, useState } from 'react';
import { getSupabase, isSupabaseConfigured } from './supabaseConfig';
import { setWatermark } from './compose';

/**
 * Public, admin-editable settings (system_settings rows readable by anyone).
 * Defaults below are used until Supabase is connected. Server-side rules never trust these values.
 */
export interface SiteSettings {
  features: { free_cards: boolean; signup: boolean; auto_receive: boolean; auto_send: boolean; accept_new_auto: boolean; ads: boolean; paid_subscriptions: boolean; payments: boolean };
  free_limits: { self_daily: number; max_recipients: number; per_recipient_daily: number; max_special_dates: number };
  card_watermark: { show: boolean; text: string; size: number };
  ads: { slots: Record<AdSlotId, boolean> };
  public_channels: string[];
}
export type AdSlotId = 'home_mid' | 'category_below' | 'list_mid' | 'card_bottom' | 'footer' | 'desktop_side';

export const DEFAULT_SETTINGS: SiteSettings = {
  features: { free_cards: true, signup: true, auto_receive: false, auto_send: false, accept_new_auto: true, ads: false, paid_subscriptions: false, payments: false },
  free_limits: { self_daily: 1, max_recipients: 3, per_recipient_daily: 1, max_special_dates: 10 },
  card_watermark: { show: true, text: 'HelloCard365', size: 30 },
  ads: { slots: { home_mid: true, category_below: true, list_mid: true, card_bottom: true, footer: true, desktop_side: false } },
  public_channels: ['email'],
};

let cache: SiteSettings | null = null;
let pending: Promise<SiteSettings> | null = null;
const listeners = new Set<(s: SiteSettings) => void>();

export function loadSettings(): Promise<SiteSettings> {
  if (cache) return Promise.resolve(cache);
  if (!isSupabaseConfigured) return Promise.resolve((cache = DEFAULT_SETTINGS));
  if (!pending) {
    pending = getSupabase().then((supabase) =>
      supabase!.from('system_settings').select('key, value').in('key', ['features', 'free_limits', 'card_watermark', 'ads', 'public_channels']),
    ).then(({ data }) => {
      const s: SiteSettings = structuredClone(DEFAULT_SETTINGS);
      for (const row of data ?? []) {
        const k = row.key as keyof SiteSettings;
        const v = row.value as never;
        (s as unknown as Record<string, unknown>)[k] = Array.isArray(v) ? v : { ...(DEFAULT_SETTINGS[k] as object), ...(v as object) };
      }
      cache = s;
      setWatermark(s.card_watermark);
      listeners.forEach((l) => l(s));
      return s;
    }).catch(() => (cache = DEFAULT_SETTINGS));
  }
  return pending;
}

export function useSettings(): SiteSettings {
  const [s, setS] = useState<SiteSettings>(cache ?? DEFAULT_SETTINGS);
  useEffect(() => {
    listeners.add(setS);
    void loadSettings().then(setS);
    return () => { listeners.delete(setS); };
  }, []);
  return s;
}

/** Anonymous card usage counters (no personal data). */
export function recordCardEvent(cardId: string, kind: 'views' | 'shares' | 'downloads' | 'favorites') {
  if (!isSupabaseConfigured) return;
  void getSupabase().then((supabase) => supabase?.rpc('record_card_event', { p_card_id: cardId, p_kind: kind })).then(() => {}, () => {});
}
