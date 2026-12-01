import { useEffect, useState } from 'react';
import { supabase } from './supabase';

/** Most shared/downloaded cards of the last 7 days (anonymous counters). Empty until Supabase is connected. */
export function usePopularCardIds(limit = 10) {
  const [ids, setIds] = useState<string[]>([]);
  useEffect(() => {
    if (!supabase) return;
    void supabase.from('popular_cards').select('card_id').limit(limit).then(({ data }) => setIds((data ?? []).map((r: { card_id: string }) => r.card_id)), () => {});
  }, [limit]);
  return ids;
}
