import { useEffect, useState } from 'react';
import { isSupabaseConfigured, restGet } from './supabaseConfig';

/** Most shared/downloaded cards of the last 7 days (anonymous counters). Empty until Supabase is connected. */
export function usePopularCardIds(limit = 10) {
  const [ids, setIds] = useState<string[]>([]);
  useEffect(() => {
    if (!isSupabaseConfigured) return;
    void restGet<{ card_id: string }[]>(`popular_cards?select=card_id&limit=${limit}`)
      .then((rows) => setIds(rows.map((x) => x.card_id)), () => {});
  }, [limit]);
  return ids;
}
