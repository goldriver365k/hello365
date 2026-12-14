import { takePendingConsent } from './socialAuth';
import { linkNewAccount } from './helloLife';
import { createContext, useContext, useEffect, useState, type ReactNode } from 'react';
import type { Session, SupabaseClient } from '@supabase/supabase-js';
import { getSupabase, isSupabaseConfigured, mayHaveSession, whenSupabaseLoaded } from './supabaseConfig';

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

// After a first Google sign-in the account was created by Supabase without our sign-up form, so the consent
// shown beside the button (and the browser's language/time zone) is recorded here, once, for new accounts only.
async function recordSocialConsent(supabase: SupabaseClient, s: Session) {
  if (!s.user.app_metadata?.provider || s.user.app_metadata.provider === 'email') return;
  const c = takePendingConsent();
  if (!c || Date.now() - c.at > 30 * 60_000) return;
  if (Date.now() - new Date(s.user.created_at).getTime() > 30 * 60_000) return;
  await supabase.from('consent_history').insert([
    { user_id: s.user.id, consent_type: 'terms', granted: c.terms },
    { user_id: s.user.id, consent_type: 'privacy', granted: c.privacy },
    { user_id: s.user.id, consent_type: 'marketing', granted: c.marketing },
  ]);
  await supabase.from('profiles').update({ language: c.language, country: c.country.slice(0, 2).toUpperCase() || null, timezone: c.timezone, marketing_opt_in: c.marketing }).eq('id', s.user.id);
}

export function AuthProvider({ children }: { children: ReactNode }) {
  // Guests (no stored session) are ready at once; the Supabase library loads only for members or once a page needs it.
  const [ready, setReady] = useState(() => !isSupabaseConfigured || !mayHaveSession());
  const [session, setSession] = useState<Session | null>(null);
  const [profile, setProfile] = useState<Profile | null>(null);
  const [membership, setMembership] = useState<Membership | null>(null);

  async function load(s: Session | null) {
    const supabase = s ? await getSupabase() : null;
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
    // A brand-new account (email, Google, Kakao, Naver) joins the HelloLife365 member list once.
    void linkNewAccount(s.user, (p as Profile | null)?.display_name ?? null, (p as Profile | null)?.language ?? 'ko');
    setMembership((m as unknown as Membership) ?? null);
  }

  useEffect(() => {
    // The Supabase library loads after the first render, so it never delays the page — and only when this browser
    // may hold a session; otherwise we subscribe as soon as some page (login, my page) loads it.
    let off: (() => void) | undefined;
    let gone = false;
    const stopWaiting = whenSupabaseLoaded((supabase) => {
      if (gone) return;
      supabase.auth.getSession().then(async ({ data }) => {
        setSession(data.session);
        await load(data.session);
        setReady(true);
      });
      const { data: sub } = supabase.auth.onAuthStateChange((e, s) => {
        setSession(s);
        if (e === 'SIGNED_IN' && s) void recordSocialConsent(supabase, s).then(() => load(s));
        else void load(s);
      });
      off = () => sub.subscription.unsubscribe();
    });
    if (isSupabaseConfigured && mayHaveSession()) void getSupabase();
    return () => { gone = true; stopWaiting(); off?.(); };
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
      await (await getSupabase())?.auth.signOut();
    },
  };
  return <AuthContext.Provider value={value}>{children}</AuthContext.Provider>;
}

export function useAuth() {
  const v = useContext(AuthContext);
  if (!v) throw new Error('useAuth outside provider');
  return v;
}
