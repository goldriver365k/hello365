import { createContext, useContext, useEffect, useState, type ReactNode } from 'react';
import type { Session } from '@supabase/supabase-js';
import { supabase } from './supabase';

export interface Profile {
  id: string;
  display_name: string | null;
  language: string;
  country: string | null;
  timezone: string;
  role: 'member' | 'admin';
}
export interface Membership {
  plan_id: string;
  status: 'active' | 'trialing' | 'past_due' | 'canceled' | 'expired';
  current_period_end: string | null;
  plan?: { name_ko: string; name_en: string; max_recipients: number; monthly_send_limit: number };
}

interface AuthValue {
  ready: boolean;
  session: Session | null;
  userId: string | null;
  profile: Profile | null;
  membership: Membership | null;
  isPremium: boolean;
  isAdmin: boolean;
  refresh: () => Promise<void>;
  signOut: () => Promise<void>;
}
const AuthContext = createContext<AuthValue | null>(null);

export function AuthProvider({ children }: { children: ReactNode }) {
  const [ready, setReady] = useState(!supabase);
  const [session, setSession] = useState<Session | null>(null);
  const [profile, setProfile] = useState<Profile | null>(null);
  const [membership, setMembership] = useState<Membership | null>(null);

  async function load(s: Session | null) {
    if (!supabase || !s) {
      setProfile(null);
      setMembership(null);
      return;
    }
    const [{ data: p }, { data: m }] = await Promise.all([
      supabase.from('profiles').select('id, display_name, language, country, timezone, role').eq('id', s.user.id).maybeSingle(),
      supabase
        .from('memberships')
        .select('plan_id, status, current_period_end, plan:plans(name_ko, name_en, max_recipients, monthly_send_limit)')
        .eq('user_id', s.user.id)
        .maybeSingle(),
    ]);
    setProfile((p as Profile) ?? null);
    setMembership((m as unknown as Membership) ?? null);
  }

  useEffect(() => {
    if (!supabase) return;
    supabase.auth.getSession().then(async ({ data }) => {
      setSession(data.session);
      await load(data.session);
      setReady(true);
    });
    const { data: sub } = supabase.auth.onAuthStateChange((_e, s) => {
      setSession(s);
      void load(s);
    });
    return () => sub.subscription.unsubscribe();
  }, []);

  // Premium is decided by the server-maintained `memberships` row (written only by verified payment webhooks).
  const isPremium = !!membership && ['active', 'trialing'].includes(membership.status) && membership.plan_id !== 'free';
  const value: AuthValue = {
    ready,
    session,
    userId: session?.user.id ?? null,
    profile,
    membership,
    isPremium,
    isAdmin: profile?.role === 'admin', // UI hint only — admin data is protected by RLS / server checks
    refresh: () => load(session),
    signOut: async () => {
      await supabase?.auth.signOut();
    },
  };
  return <AuthContext.Provider value={value}>{children}</AuthContext.Provider>;
}

export function useAuth() {
  const v = useContext(AuthContext);
  if (!v) throw new Error('useAuth outside provider');
  return v;
}
