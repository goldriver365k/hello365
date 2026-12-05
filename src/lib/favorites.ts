import { useCallback, useEffect, useState } from 'react';
import { safeStorage } from './storage';
import { getSupabase } from './supabaseConfig';
import { track } from './analytics';
import { recordCardEvent } from './settings';

const KEY = 'hc365.favorites';
const EVENT = 'hc365:favorites';

export function getLocalFavorites(): string[] {
  return safeStorage.getJSON<string[]>(KEY, []);
}
function setLocalFavorites(ids: string[]) {
  safeStorage.setJSON(KEY, Array.from(new Set(ids)));
  window.dispatchEvent(new Event(EVENT));
}

/**
 * Favorites: LocalStorage for guests; Supabase `favorites` table for members (synced across devices).
 */
export function useFavorites(userId?: string | null) {
  const [ids, setIds] = useState<string[]>(getLocalFavorites);

  useEffect(() => {
    const onChange = () => setIds(getLocalFavorites());
    window.addEventListener(EVENT, onChange);
    window.addEventListener('storage', onChange);
    return () => {
      window.removeEventListener(EVENT, onChange);
      window.removeEventListener('storage', onChange);
    };
  }, []);

  useEffect(() => {
    if (!userId) return;
    void getSupabase().then((supabase) => supabase?.from('favorites').select('card_id')).then((r) => {
      if (r?.data) setIds(r.data.map((x: { card_id: string }) => x.card_id));
    });
  }, [userId]);

  const toggle = useCallback(
    async (cardId: string) => {
      const has = ids.includes(cardId);
      const next = has ? ids.filter((x) => x !== cardId) : [...ids, cardId];
      setIds(next);
      track(has ? 'favorite_remove' : 'favorite_add', { card_id: cardId });
      if (!has) recordCardEvent(cardId, 'favorites');
      const supabase = userId ? await getSupabase() : null;
      if (userId && supabase) {
        if (has) await supabase.from('favorites').delete().eq('card_id', cardId);
        else await supabase.from('favorites').insert({ user_id: userId, card_id: cardId });
      } else {
        setLocalFavorites(next);
      }
    },
    [ids, userId],
  );

  return { ids, has: (id: string) => ids.includes(id), toggle };
}

/** Moves guest favorites into the member account (called after login). */
export async function importLocalFavorites(userId: string) {
  const local = getLocalFavorites();
  const supabase = local.length ? await getSupabase() : null;
  if (!supabase || !local.length) return 0;
  const { error } = await supabase
    .from('favorites')
    .upsert(local.map((card_id) => ({ user_id: userId, card_id })), { onConflict: 'user_id,card_id', ignoreDuplicates: true });
  if (error) throw error;
  safeStorage.remove(KEY);
  return local.length;
}
