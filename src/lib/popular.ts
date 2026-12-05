import { useEffect, useState } from 'react';
import { getSupabase } from './supabaseConfig';

/** Most shared/downloaded cards of the last 7 days (anonymous counters). Empty until Supabase is connected. */
export function usePopularCardIds(limit = 10) {
  const [ids, setIds] = useState<string[]>([]);
  useEffect(() => {
    void getSupabase().then((supabase) => supabase?.from('popular_cards').select('card_id').limit(limit))
      .then((r) => { if (r) setIds((r.data ?? []).map((x: { card_id: string }) => x.card_id)); }, () => {});
  }, [limit]);
  return ids;
}
