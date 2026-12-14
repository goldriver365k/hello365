-- HelloCard365 setup 1: tables, security rules and settings (run once, first)
-- ===== 20261201000000_init.sql =====
-- HelloCard365 initial schema (제24장)
-- Apply with: supabase db push   (or paste into the Supabase SQL editor)
-- Principles: RLS on every table; members see only their own rows; admins via public.is_admin();
-- delivery/payment tables are written only by the service role (Edge Functions).

create extension if not exists pgcrypto;

-- ───────────────────────── helpers ─────────────────────────
create or replace function public.touch_updated_at() returns trigger language plpgsql as $$
begin new.updated_at = now(); return new; end $$;

-- ───────────────────────── reference data ─────────────────────────
create table public.languages (
  code text primary key,                 -- 'ko', 'en', ...
  name text not null,
  native_name text not null,
  rtl boolean not null default false,
  enabled boolean not null default true,
  sort_order int not null default 0
);

create table public.categories (
  id text primary key,                   -- 'good-morning'
  icon text,
  sort_order int not null default 0,
  names jsonb not null default '{}',     -- {"ko":"좋은 아침","en":"Good Morning"}
  seo jsonb not null default '{}',
  cover_card_id text,
  is_active boolean not null default true,
  created_at timestamptz not null default now()
);

create table public.greeting_cards (
  id text primary key,                   -- 'good-morning-001'
  category_id text not null references public.categories(id) on update cascade,
  art jsonb not null default '{}',       -- procedural placeholder spec
  layout jsonb not null default '{}',    -- font, sizes, color, position, panel
  featured boolean not null default false,
  weekday smallint check (weekday between 0 and 6),
  occasion text,
  recommend_from date,
  recommend_to date,
  is_public boolean not null default true,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
create index greeting_cards_category_idx on public.greeting_cards(category_id) where is_public;

create table public.card_translations (
  card_id text not null references public.greeting_cards(id) on delete cascade,
  language text not null references public.languages(code),
  title text not null,
  body text not null,
  primary key (card_id, language)
);

create table public.card_assets (
  id uuid primary key default gen_random_uuid(),
  card_id text not null references public.greeting_cards(id) on delete cascade,
  kind text not null check (kind in ('background', 'composite')),
  language text references public.languages(code),       -- composite images are per language
  storage_path text not null,
  width int, height int, format text,
  license_status text not null default 'placeholder' check (license_status in ('placeholder', 'final')),
  license_source text,
  license_note text,
  created_at timestamptz not null default now(),
  unique (card_id, kind, language)
);

-- ───────────────────────── members ─────────────────────────
create table public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  display_name text check (char_length(display_name) <= 40),
  language text not null default 'ko',
  country text check (country is null or char_length(country) = 2),
  timezone text not null default 'Asia/Seoul',
  role text not null default 'member' check (role in ('member', 'admin')),
  status text not null default 'active' check (status in ('active', 'suspended')),
  marketing_opt_in boolean not null default false,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
create trigger profiles_touch before update on public.profiles for each row execute function public.touch_updated_at();

create or replace function public.is_admin() returns boolean
language sql stable security definer set search_path = public as $$
  select exists (select 1 from public.profiles where id = auth.uid() and role = 'admin' and status = 'active');
$$;

-- Members may not promote themselves or un-suspend themselves.
create or replace function public.protect_profile_columns() returns trigger language plpgsql as $$
begin
  if not public.is_admin() and auth.role() <> 'service_role' then
    new.role := old.role;
    new.status := old.status;
  end if;
  return new;
end $$;
create trigger profiles_protect before update on public.profiles for each row execute function public.protect_profile_columns();

create table public.consent_history (
  id bigint generated always as identity primary key,
  user_id uuid not null references auth.users(id) on delete cascade,
  consent_type text not null check (consent_type in ('terms', 'privacy', 'marketing', 'analytics')),
  granted boolean not null,
  version text not null default '2026-12-draft',
  created_at timestamptz not null default now()
);
create index consent_history_user_idx on public.consent_history(user_id);

-- New auth user → profile + consent records + free membership.
create or replace function public.handle_new_user() returns trigger
language plpgsql security definer set search_path = public as $$
declare meta jsonb := coalesce(new.raw_user_meta_data, '{}');
begin
  insert into public.profiles (id, display_name, language, country, timezone, marketing_opt_in)
  values (
    new.id,
    nullif(left(meta->>'display_name', 40), ''),
    coalesce(nullif(meta->>'language', ''), 'ko'),
    nullif(upper(left(meta->>'country', 2)), ''),
    coalesce(nullif(meta->>'timezone', ''), 'Asia/Seoul'),
    coalesce((meta->>'marketing_opt_in')::boolean, false)
  );
  insert into public.consent_history (user_id, consent_type, granted) values
    (new.id, 'terms', coalesce((meta->>'agreed_terms')::boolean, false)),
    (new.id, 'privacy', coalesce((meta->>'agreed_privacy')::boolean, false)),
    (new.id, 'marketing', coalesce((meta->>'marketing_opt_in')::boolean, false));
  insert into public.memberships (user_id, plan_id, status) values (new.id, 'free', 'active');
  return new;
end $$;

-- ───────────────────────── plans & billing ─────────────────────────
create table public.plans (
  id text primary key,                   -- free | personal | family | premium
  name_ko text not null,
  name_en text not null,
  price_monthly_krw int not null default 0,
  price_yearly_krw int,
  prices jsonb not null default '{}',    -- other currencies {"USD":{"monthly":2.49}}
  max_recipients int not null default 0,
  monthly_send_limit int not null default 0,
  channel_limits jsonb not null default '{}',
  overage_price_krw int,
  trial_days int not null default 0,
  is_public boolean not null default true,
  sort_order int not null default 0,
  provider_price_ids jsonb not null default '{}', -- payment provider price IDs once decided
  updated_at timestamptz not null default now()
);

create table public.memberships (
  user_id uuid primary key references auth.users(id) on delete cascade,
  plan_id text not null references public.plans(id),
  status text not null default 'active' check (status in ('active', 'trialing', 'past_due', 'canceled', 'expired')),
  billing_cycle text check (billing_cycle in ('monthly', 'yearly')),
  current_period_end timestamptz,
  cancel_at_period_end boolean not null default false,
  provider text,
  provider_customer_id text,
  provider_subscription_id text unique,
  updated_at timestamptz not null default now()
);
create trigger memberships_touch before update on public.memberships for each row execute function public.touch_updated_at();

create trigger on_auth_user_created after insert on auth.users for each row execute function public.handle_new_user();

create or replace function public.has_active_membership(uid uuid) returns boolean
language sql stable security definer set search_path = public as $$
  select exists (
    select 1 from public.memberships m
    where m.user_id = uid and m.plan_id <> 'free' and m.status in ('active', 'trialing')
      and (m.current_period_end is null or m.current_period_end > now())
  );
$$;

create table public.payments (
  id uuid primary key default gen_random_uuid(),
  user_id uuid references auth.users(id) on delete set null,
  plan_id text references public.plans(id),
  amount int not null,
  currency text not null default 'KRW',
  status text not null check (status in ('paid', 'failed', 'refunded', 'pending')),
  provider text not null,
  provider_payment_id text unique,
  receipt_url text,
  is_test boolean not null default true,
  paid_at timestamptz,
  created_at timestamptz not null default now()
);
create index payments_user_idx on public.payments(user_id, created_at desc);

create table public.webhook_events (
  id uuid primary key default gen_random_uuid(),
  source text not null,                  -- 'payment:<provider>', 'email:resend', ...
  event_id text not null,
  event_type text,
  payload jsonb not null,
  signature_valid boolean not null,
  processed_at timestamptz,
  error text,
  created_at timestamptz not null default now(),
  unique (source, event_id)              -- idempotent webhook processing
);

-- ───────────────────────── favorites & preferences ─────────────────────────
create table public.favorites (
  user_id uuid not null references auth.users(id) on delete cascade,
  card_id text not null,
  created_at timestamptz not null default now(),
  primary key (user_id, card_id)
);

create table public.user_preferences (
  user_id uuid primary key references auth.users(id) on delete cascade,
  preferred_categories text[] not null default '{}',
  preferred_themes text[] not null default '{}',
  default_sender_name text,
  updated_at timestamptz not null default now()
);

-- ───────────────────────── recipients ─────────────────────────
create table public.recipients (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  name text not null check (char_length(name) between 1 and 40),
  nickname text,
  relation text,
  country text,
  language text not null default 'ko',
  timezone text not null default 'Asia/Seoul',
  channel text not null default 'email',
  email text check (email is null or email ~* '^[^@\s]+@[^@\s]+\.[^@\s]+$'),
  channel_address jsonb not null default '{}',  -- official channel link info (telegram chat id, etc.)
  birthday date,
  anniversary date,
  preferred_categories text[] not null default '{}',
  group_key text,
  consent_status text not null default 'pending' check (consent_status in ('pending', 'granted', 'declined', 'revoked')),
  consent_token uuid not null unique default gen_random_uuid(),
  consent_updated_at timestamptz,
  created_at timestamptz not null default now()
);
create index recipients_user_idx on public.recipients(user_id);

-- Members cannot change consent themselves (only the recipient via Edge Function / service role).
create or replace function public.protect_recipient_consent() returns trigger language plpgsql as $$
begin
  if auth.role() <> 'service_role' then
    if tg_op = 'INSERT' then
      new.consent_status := 'pending';
      new.consent_updated_at := null;
    else
      new.consent_status := old.consent_status;
      new.consent_token := old.consent_token;
      new.consent_updated_at := old.consent_updated_at;
      -- Changing the address invalidates consent.
      if new.email is distinct from old.email or new.channel is distinct from old.channel then
        new.consent_status := 'pending';
        new.consent_token := gen_random_uuid();
      end if;
    end if;
  end if;
  return new;
end $$;
create trigger recipients_protect before insert or update on public.recipients for each row execute function public.protect_recipient_consent();

-- Plan-based recipient limit.
create or replace function public.enforce_recipient_limit() returns trigger
language plpgsql security definer set search_path = public as $$
declare lim int; cnt int;
begin
  if auth.role() = 'service_role' then return new; end if;
  select case when public.has_active_membership(new.user_id) then p.max_recipients else 0 end into lim
    from public.memberships m join public.plans p on p.id = m.plan_id where m.user_id = new.user_id;
  select count(*) into cnt from public.recipients where user_id = new.user_id;
  if cnt >= coalesce(lim, 0) then
    raise exception 'recipient limit reached (%)', coalesce(lim, 0) using errcode = 'P0001';
  end if;
  return new;
end $$;
create trigger recipients_limit before insert on public.recipients for each row execute function public.enforce_recipient_limit();

create table public.recipient_groups (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  name text not null,
  kind text not null default 'custom' check (kind in ('family', 'friends', 'work', 'acquaintance', 'alumni', 'custom')),
  created_at timestamptz not null default now()
);
create index recipient_groups_user_idx on public.recipient_groups(user_id);

create table public.recipient_group_members (
  group_id uuid not null references public.recipient_groups(id) on delete cascade,
  recipient_id uuid not null references public.recipients(id) on delete cascade,
  primary key (group_id, recipient_id)
);

create table public.recipient_consents (
  id bigint generated always as identity primary key,
  recipient_id uuid not null references public.recipients(id) on delete cascade,
  status text not null check (status in ('granted', 'declined', 'revoked')),
  method text not null default 'link',
  ip_hash text,                          -- sha256 of IP, never the raw IP
  user_agent text,
  created_at timestamptz not null default now()
);
create index recipient_consents_recipient_idx on public.recipient_consents(recipient_id);

-- ───────────────────────── channels ─────────────────────────
create table public.delivery_channels (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  channel text not null check (channel in ('email', 'kakao', 'whatsapp', 'telegram', 'messenger', 'sms', 'push')),
  address jsonb not null default '{}',   -- e.g. {"email": "..."} or push subscription
  verified boolean not null default false,
  consented_at timestamptz,
  created_at timestamptz not null default now(),
  unique (user_id, channel)
);

-- ───────────────────────── schedules & delivery ─────────────────────────
create table public.sending_schedules (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  kind text not null check (kind in ('self', 'recipient', 'group')),
  recipient_id uuid references public.recipients(id) on delete cascade,
  group_id uuid references public.recipient_groups(id) on delete cascade,
  channel text not null default 'email',
  categories text[] not null default '{random}',
  card_mode text not null default 'new' check (card_mode in ('new', 'fixed', 'favorites', 'category')),
  fixed_card_id text,
  frequency text not null check (frequency in ('custom_days', 'weekly', 'once', 'monthly', 'yearly')),
  days_of_week smallint[] not null default '{0,1,2,3,4,5,6}',
  send_time time not null default '07:00',
  timezone text not null default 'Asia/Seoul',
  once_date date,
  day_of_month smallint check (day_of_month between 1 and 31),
  language text not null default 'ko',
  sender_name text check (char_length(sender_name) <= 40),
  status text not null default 'draft' check (status in ('draft', 'active', 'paused', 'ended')),
  next_run_at timestamptz,
  last_run_at timestamptz,
  locked_until timestamptz,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  check ((kind = 'recipient') = (recipient_id is not null)),
  check ((kind = 'group') = (group_id is not null))
);
create index sending_schedules_due_idx on public.sending_schedules(next_run_at) where status = 'active';
create index sending_schedules_user_idx on public.sending_schedules(user_id);
create trigger sending_schedules_touch before update on public.sending_schedules for each row execute function public.touch_updated_at();

-- Activation requires an active paid membership; members cannot set next_run_at themselves.
create or replace function public.guard_schedule() returns trigger
language plpgsql security definer set search_path = public as $$
begin
  if auth.role() = 'service_role' then return new; end if;
  if new.status = 'active' and not public.has_active_membership(new.user_id) then
    raise exception 'premium subscription required to activate schedules' using errcode = 'P0001';
  end if;
  if new.recipient_id is not null and not exists (select 1 from public.recipients r where r.id = new.recipient_id and r.user_id = new.user_id) then
    raise exception 'recipient not found';
  end if;
  new.next_run_at := null;               -- scheduler recomputes server-side
  new.locked_until := null;
  return new;
end $$;
create trigger sending_schedules_guard before insert or update on public.sending_schedules for each row execute function public.guard_schedule();

create table public.delivery_queue (
  id uuid primary key default gen_random_uuid(),
  idempotency_key text not null unique,  -- schedule_id:scheduled_for — prevents duplicate sends
  schedule_id uuid references public.sending_schedules(id) on delete set null,
  user_id uuid references auth.users(id) on delete cascade,
  recipient_id uuid references public.recipients(id) on delete set null,
  channel text not null,
  card_id text not null,
  language text not null,
  scheduled_for timestamptz not null,
  status text not null default 'pending' check (status in ('pending', 'processing', 'sent', 'failed', 'skipped')),
  attempts int not null default 0,
  next_attempt_at timestamptz not null default now(),
  last_error text,
  provider_message_id text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
create index delivery_queue_pending_idx on public.delivery_queue(next_attempt_at) where status in ('pending', 'processing');
create trigger delivery_queue_touch before update on public.delivery_queue for each row execute function public.touch_updated_at();

create table public.delivery_history (
  id uuid primary key default gen_random_uuid(),
  queue_id uuid references public.delivery_queue(id) on delete set null,
  schedule_id uuid references public.sending_schedules(id) on delete set null,
  user_id uuid references auth.users(id) on delete cascade,
  recipient_id uuid references public.recipients(id) on delete set null,
  channel text not null,
  card_id text not null,
  -- 'accepted' = provider API accepted; 'delivered' = provider confirmed delivery (webhook)
  status text not null check (status in ('accepted', 'delivered', 'failed', 'bounced', 'complained', 'skipped')),
  error_message text,
  provider_message_id text,
  sent_at timestamptz not null default now()
);
create index delivery_history_user_idx on public.delivery_history(user_id, sent_at desc);
create index delivery_history_recipient_idx on public.delivery_history(recipient_id, sent_at desc);

create table public.special_dates (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  recipient_id uuid references public.recipients(id) on delete cascade,
  kind text not null default 'custom' check (kind in ('birthday', 'wedding', 'family', 'friend', 'holiday', 'christmas', 'new-year', 'custom')),
  title text not null check (char_length(title) <= 60),
  date date not null,
  repeat_yearly boolean not null default true,
  send_time time not null default '09:00',
  schedule_id uuid references public.sending_schedules(id) on delete set null,
  created_at timestamptz not null default now()
);
create index special_dates_user_idx on public.special_dates(user_id);

create table public.usage_limits (
  plan_id text not null references public.plans(id) on delete cascade,
  channel text not null,
  monthly_limit int not null,
  primary key (plan_id, channel)
);

create table public.usage_records (
  user_id uuid not null references auth.users(id) on delete cascade,
  period text not null,                  -- 'YYYY-MM'
  channel text not null,
  sent_count int not null default 0,
  cost_krw numeric(12, 2) not null default 0,
  primary key (user_id, period, channel)
);

create or replace function public.increment_usage(uid uuid, ch text, cost numeric default 0) returns int
language sql security definer set search_path = public as $$
  insert into public.usage_records (user_id, period, channel, sent_count, cost_krw)
  values (uid, to_char(now() at time zone 'UTC', 'YYYY-MM'), ch, 1, cost)
  on conflict (user_id, period, channel) do update set sent_count = usage_records.sent_count + 1, cost_krw = usage_records.cost_krw + excluded.cost_krw
  returning sent_count;
$$;

-- Atomically claim due schedules (SKIP LOCKED prevents two scheduler runs from processing the same row).
create or replace function public.claim_due_schedules(batch int default 100) returns setof public.sending_schedules
language sql security definer set search_path = public as $$
  update public.sending_schedules s set locked_until = now() + interval '5 minutes'
  where s.id in (
    select id from public.sending_schedules
    where status = 'active' and (next_run_at is null or next_run_at <= now())
      and (locked_until is null or locked_until < now())
    order by next_run_at nulls first
    limit batch
    for update skip locked
  )
  returning s.*;
$$;

-- ───────────────────────── admin & system ─────────────────────────
create table public.admin_logs (
  id bigint generated always as identity primary key,
  admin_id uuid references auth.users(id) on delete set null,
  action text not null,
  target text,
  details jsonb,
  created_at timestamptz not null default now()
);

create table public.system_settings (
  key text primary key,
  value jsonb not null,
  updated_at timestamptz not null default now()
);

create or replace function public.log_admin_change() returns trigger
language plpgsql security definer set search_path = public as $$
begin
  if public.is_admin() then
    insert into public.admin_logs (admin_id, action, target, details)
    values (auth.uid(), tg_op || ' ' || tg_table_name,
            coalesce(to_jsonb(new)->>'id', to_jsonb(new)->>'key', to_jsonb(old)->>'id', to_jsonb(old)->>'key'),
            coalesce(to_jsonb(new), to_jsonb(old)));
  end if;
  return coalesce(new, old);
end $$;
create trigger plans_audit after insert or update or delete on public.plans for each row execute function public.log_admin_change();
create trigger settings_audit after insert or update or delete on public.system_settings for each row execute function public.log_admin_change();
create trigger cards_audit after insert or update or delete on public.greeting_cards for each row execute function public.log_admin_change();

create or replace function public.admin_dashboard_stats() returns jsonb
language plpgsql stable security definer set search_path = public as $$
declare today timestamptz := date_trunc('day', now() at time zone 'Asia/Seoul') at time zone 'Asia/Seoul';
begin
  if not public.is_admin() then raise exception 'forbidden' using errcode = '42501'; end if;
  return jsonb_build_object(
    'total_members', (select count(*) from public.profiles),
    'new_members_today', (select count(*) from public.profiles where created_at >= today),
    'paid_members', (select count(*) from public.memberships where plan_id <> 'free' and status in ('active', 'trialing')),
    'members_by_plan', (select coalesce(jsonb_object_agg(plan_id, c), '{}') from (select plan_id, count(*) c from public.memberships group by plan_id) x),
    'deliveries_today', (select count(*) from public.delivery_history where sent_at >= today),
    'deliveries_success_today', (select count(*) from public.delivery_history where sent_at >= today and status in ('accepted', 'delivered')),
    'deliveries_failed_today', (select count(*) from public.delivery_history where sent_at >= today and status in ('failed', 'bounced')),
    'active_schedules', (select count(*) from public.sending_schedules where status = 'active'),
    'monthly_revenue_krw', (select coalesce(sum(amount), 0) from public.payments where status = 'paid' and not is_test and currency = 'KRW' and paid_at >= date_trunc('month', now())),
    'monthly_send_cost_krw', (select coalesce(sum(cost_krw), 0) from public.usage_records where period = to_char(now(), 'YYYY-MM'))
  );
end $$;

-- ───────────────────────── RLS ─────────────────────────
alter table public.languages enable row level security;
alter table public.categories enable row level security;
alter table public.greeting_cards enable row level security;
alter table public.card_translations enable row level security;
alter table public.card_assets enable row level security;
alter table public.profiles enable row level security;
alter table public.consent_history enable row level security;
alter table public.plans enable row level security;
alter table public.memberships enable row level security;
alter table public.payments enable row level security;
alter table public.webhook_events enable row level security;
alter table public.favorites enable row level security;
alter table public.user_preferences enable row level security;
alter table public.recipients enable row level security;
alter table public.recipient_groups enable row level security;
alter table public.recipient_group_members enable row level security;
alter table public.recipient_consents enable row level security;
alter table public.delivery_channels enable row level security;
alter table public.sending_schedules enable row level security;
alter table public.delivery_queue enable row level security;
alter table public.delivery_history enable row level security;
alter table public.special_dates enable row level security;
alter table public.usage_limits enable row level security;
alter table public.usage_records enable row level security;
alter table public.admin_logs enable row level security;
alter table public.system_settings enable row level security;

-- Public content: anyone can read; only admins write.
create policy "public read" on public.languages for select using (true);
create policy "public read" on public.categories for select using (is_active or public.is_admin());
create policy "public read" on public.greeting_cards for select using (is_public or public.is_admin());
create policy "public read" on public.card_translations for select using (true);
create policy "public read" on public.card_assets for select using (true);
create policy "public read" on public.plans for select using (is_public or public.is_admin());
create policy "admin write" on public.languages for all using (public.is_admin()) with check (public.is_admin());
create policy "admin write" on public.categories for all using (public.is_admin()) with check (public.is_admin());
create policy "admin write" on public.greeting_cards for all using (public.is_admin()) with check (public.is_admin());
create policy "admin write" on public.card_translations for all using (public.is_admin()) with check (public.is_admin());
create policy "admin write" on public.card_assets for all using (public.is_admin()) with check (public.is_admin());
create policy "admin write" on public.plans for all using (public.is_admin()) with check (public.is_admin());
create policy "admin write" on public.usage_limits for all using (public.is_admin()) with check (public.is_admin());
create policy "public read" on public.usage_limits for select using (true);

-- Own-row access.
create policy "own profile read" on public.profiles for select using (id = auth.uid() or public.is_admin());
create policy "own profile update" on public.profiles for update using (id = auth.uid() or public.is_admin()) with check (id = auth.uid() or public.is_admin());
create policy "own consents" on public.consent_history for select using (user_id = auth.uid() or public.is_admin());
create policy "own consents insert" on public.consent_history for insert with check (user_id = auth.uid());
create policy "own membership" on public.memberships for select using (user_id = auth.uid() or public.is_admin());
create policy "own payments" on public.payments for select using (user_id = auth.uid() or public.is_admin());
create policy "own favorites" on public.favorites for all using (user_id = auth.uid()) with check (user_id = auth.uid());
create policy "own prefs" on public.user_preferences for all using (user_id = auth.uid()) with check (user_id = auth.uid());
create policy "own recipients" on public.recipients for all using (user_id = auth.uid()) with check (user_id = auth.uid());
create policy "admin recipients read" on public.recipients for select using (public.is_admin());
create policy "own groups" on public.recipient_groups for all using (user_id = auth.uid()) with check (user_id = auth.uid());
create policy "own group members" on public.recipient_group_members for all
  using (exists (select 1 from public.recipient_groups g where g.id = group_id and g.user_id = auth.uid()))
  with check (exists (select 1 from public.recipient_groups g where g.id = group_id and g.user_id = auth.uid())
              and exists (select 1 from public.recipients r where r.id = recipient_id and r.user_id = auth.uid()));
create policy "own recipient consents" on public.recipient_consents for select
  using (exists (select 1 from public.recipients r where r.id = recipient_id and r.user_id = auth.uid()) or public.is_admin());
create policy "own channels" on public.delivery_channels for all using (user_id = auth.uid()) with check (user_id = auth.uid() and verified = false);
create policy "own schedules" on public.sending_schedules for all using (user_id = auth.uid()) with check (user_id = auth.uid());
create policy "admin schedules" on public.sending_schedules for select using (public.is_admin());
create policy "own history" on public.delivery_history for select using (user_id = auth.uid() or public.is_admin());
create policy "admin queue" on public.delivery_queue for select using (public.is_admin());
create policy "own special dates" on public.special_dates for all using (user_id = auth.uid()) with check (user_id = auth.uid());
create policy "own usage" on public.usage_records for select using (user_id = auth.uid() or public.is_admin());
create policy "admin logs" on public.admin_logs for select using (public.is_admin());
create policy "admin settings" on public.system_settings for all using (public.is_admin()) with check (public.is_admin());
-- webhook_events: no policies → service role only.

-- ───────────────────────── storage ─────────────────────────
insert into storage.buckets (id, name, public) values ('card-backgrounds', 'card-backgrounds', true), ('card-composites', 'card-composites', true)
on conflict (id) do nothing;
create policy "card images public read" on storage.objects for select using (bucket_id in ('card-backgrounds', 'card-composites'));
create policy "card images admin write" on storage.objects for insert with check (bucket_id in ('card-backgrounds', 'card-composites') and public.is_admin());
create policy "card images admin update" on storage.objects for update using (bucket_id in ('card-backgrounds', 'card-composites') and public.is_admin());
create policy "card images admin delete" on storage.objects for delete using (bucket_id in ('card-backgrounds', 'card-composites') and public.is_admin());

-- ───────────────────────── seed ─────────────────────────
insert into public.languages (code, name, native_name, sort_order) values ('ko', 'Korean', '한국어', 1), ('en', 'English', 'English', 2);

insert into public.plans (id, name_ko, name_en, price_monthly_krw, price_yearly_krw, prices, max_recipients, monthly_send_limit, sort_order) values
  ('free', '무료', 'Free', 0, 0, '{"USD":{"monthly":0}}', 0, 0, 0),
  ('personal', '개인 구독', 'Personal', 2900, 29000, '{"USD":{"monthly":2.49}}', 3, 200, 1),
  ('family', '가족 구독', 'Family', 4900, 49000, '{"USD":{"monthly":3.99}}', 10, 500, 2),
  ('premium', '프리미엄 구독', 'Premium', 9900, 99000, '{"USD":{"monthly":7.99}}', 30, 1500, 3);

insert into public.system_settings (key, value) values
  ('delivery_paused', 'false'),                 -- global emergency stop
  ('paused_channels', '[]'),                    -- e.g. ["email"]
  ('enabled_channels', '["email"]'),            -- only officially connected channels
  ('payments_live', 'false'),                   -- test mode until approved
  ('max_attempts', '3'),
  ('monthly_cost_cap_krw', '100000');

-- ===== 20261202000000_free_service.sql =====
-- HelloCard365 무료 서비스 전환 (수정지시서 2026-12)
-- * 자동 수신/발송은 "가입 회원 무료" — 유료 구독 게이트 제거, 서버 기능 플래그 + 무료 이용 한도로 대체
-- * 유료 구독/결제는 서버에서 비활성 (plans/memberships/payments 구조는 향후 확장용으로 유지)
-- * 공개 설정(기능 플래그·한도·워터마크·광고)은 누구나 읽기 가능, 수정은 관리자만
-- * 카드 공유/다운로드 집계, 광고 수익·운영비 수동 입력, Telegram/푸시 채널 준비

-- ───────────── 설정 기본값 ─────────────
insert into public.system_settings (key, value) values
  ('features', '{"free_cards":true,"signup":true,"auto_receive":false,"auto_send":false,"accept_new_auto":true,"ads":false,"paid_subscriptions":false,"payments":false}'),
  ('free_limits', '{"self_daily":1,"max_recipients":3,"per_recipient_daily":1,"max_special_dates":10,"global_daily_sends":500,"global_monthly_sends":10000,"daily_cost_cap_krw":5000,"monthly_cost_cap_krw":100000,"channel_daily":{"email":500,"telegram":500,"push":1000}}'),
  ('card_watermark', '{"show":true,"text":"HelloCard365","size":30}'),
  ('ads', '{"slots":{"home_mid":true,"category_below":true,"list_mid":true,"card_bottom":true,"footer":true,"desktop_side":false}}'),
  ('public_channels', '["email"]')
on conflict (key) do nothing;
update public.system_settings set value = 'false' where key = 'payments_live';

create or replace function public.setting(k text) returns jsonb
language sql stable security definer set search_path = public as $$
  select value from public.system_settings where key = k;
$$;
create or replace function public.feature_on(f text) returns boolean
language sql stable security definer set search_path = public as $$
  select coalesce((public.setting('features')->>f)::boolean, false);
$$;
create or replace function public.free_limit(k text, fallback int) returns int
language sql stable security definer set search_path = public as $$
  select coalesce((public.setting('free_limits')->>k)::int, fallback);
$$;

-- 공개 설정 읽기 (비밀 정보는 이 키들에 절대 저장하지 않음)
create policy "public settings read" on public.system_settings for select
  using (key in ('features', 'free_limits', 'card_watermark', 'ads', 'public_channels'));

-- ───────────── 예약: 유료 게이트 → 무료 한도 + 기능 플래그 ─────────────
alter table public.sending_schedules drop constraint if exists sending_schedules_status_check;
alter table public.sending_schedules add constraint sending_schedules_status_check
  check (status in ('draft', 'waiting', 'active', 'paused', 'ended'));
alter table public.sending_schedules add column if not exists start_date date;
alter table public.sending_schedules add column if not exists end_date date;
alter table public.sending_schedules add column if not exists preferred_themes text[] not null default '{}';

create or replace function public.guard_schedule() returns trigger
language plpgsql security definer set search_path = public as $$
declare
  feature text := case when new.kind = 'self' then 'auto_receive' else 'auto_send' end;
  cnt int;
begin
  if auth.role() = 'service_role' then return new; end if;
  if new.recipient_id is not null and not exists (select 1 from public.recipients r where r.id = new.recipient_id and r.user_id = new.user_id) then
    raise exception 'recipient not found';
  end if;
  if new.channel <> all (array(select jsonb_array_elements_text(coalesce(public.setting('public_channels'), '["email"]')))) then
    raise exception 'channel % not available yet', new.channel using errcode = 'P0001';
  end if;
  if new.status in ('active', 'waiting') then
    -- 무료 한도: 본인 수신 하루 1회 = 활성 본인 예약 1개 / 수신자별 하루 1회 = 수신자당 활성 예약 1개
    if new.kind = 'self' then
      select count(*) into cnt from public.sending_schedules
        where user_id = new.user_id and kind = 'self' and status in ('active', 'waiting') and id <> new.id;
      if cnt >= public.free_limit('self_daily', 1) then
        raise exception 'free limit: self schedules (%)', public.free_limit('self_daily', 1) using errcode = 'P0001';
      end if;
    elsif new.kind = 'recipient' and new.frequency = 'custom_days' then
      select count(*) into cnt from public.sending_schedules
        where recipient_id = new.recipient_id and frequency = 'custom_days' and status in ('active', 'waiting') and id <> new.id;
      if cnt >= public.free_limit('per_recipient_daily', 1) then
        raise exception 'free limit: one daily schedule per recipient' using errcode = 'P0001';
      end if;
    end if;
    -- 서비스 준비 전이거나 신규 신청 제한 시 → 대기 상태
    if new.status = 'active' and (not public.feature_on(feature)
        or (not public.feature_on('accept_new_auto') and (tg_op = 'INSERT' or old.status not in ('active', 'paused')))) then
      new.status := 'waiting';
    end if;
  end if;
  new.next_run_at := null;
  new.locked_until := null;
  return new;
end $$;

-- 수신자 한도: 요금제 → 무료 한도
create or replace function public.enforce_recipient_limit() returns trigger
language plpgsql security definer set search_path = public as $$
declare lim int := public.free_limit('max_recipients', 3); cnt int;
begin
  if auth.role() = 'service_role' then return new; end if;
  select count(*) into cnt from public.recipients where user_id = new.user_id;
  if cnt >= lim then
    raise exception 'recipient limit reached (%)', lim using errcode = 'P0001';
  end if;
  return new;
end $$;

-- 기념일 한도
create or replace function public.enforce_special_date_limit() returns trigger
language plpgsql security definer set search_path = public as $$
declare lim int := public.free_limit('max_special_dates', 10); cnt int;
begin
  if auth.role() = 'service_role' then return new; end if;
  select count(*) into cnt from public.special_dates where user_id = new.user_id;
  if cnt >= lim then
    raise exception 'special date limit reached (%)', lim using errcode = 'P0001';
  end if;
  return new;
end $$;
create trigger special_dates_limit before insert on public.special_dates for each row execute function public.enforce_special_date_limit();

-- 관리자: 대기 중 예약을 활성화 (자동 발송 서비스 시작 시)
create or replace function public.activate_waiting_schedules(kind_filter text default null) returns int
language plpgsql security definer set search_path = public as $$
declare n int;
begin
  if not public.is_admin() then raise exception 'forbidden' using errcode = '42501'; end if;
  update public.sending_schedules set status = 'active', next_run_at = null
    where status = 'waiting' and (kind_filter is null or kind = kind_filter);
  get diagnostics n = row_count;
  insert into public.admin_logs (admin_id, action, target, details) values (auth.uid(), 'activate waiting schedules', kind_filter, jsonb_build_object('count', n));
  return n;
end $$;

-- 결제 비활성: 서버에서도 유료 구독 반영을 막는다 (웹훅 함수도 별도로 차단)
create or replace function public.block_paid_membership() returns trigger language plpgsql as $$
begin
  if new.plan_id <> 'free' and not public.feature_on('paid_subscriptions') then
    raise exception 'paid subscriptions are disabled' using errcode = 'P0001';
  end if;
  return new;
end $$;
create trigger memberships_block_paid before insert or update on public.memberships for each row execute function public.block_paid_membership();

-- ───────────── 카드 공유·다운로드 집계 (개인정보 없음) ─────────────
create table public.card_stats_daily (
  card_id text not null,
  day date not null default (now() at time zone 'UTC')::date,
  views int not null default 0,
  shares int not null default 0,
  downloads int not null default 0,
  favorites int not null default 0,
  primary key (card_id, day)
);
alter table public.card_stats_daily enable row level security;
create policy "public read" on public.card_stats_daily for select using (true);

create or replace function public.record_card_event(p_card_id text, p_kind text) returns void
language plpgsql security definer set search_path = public as $$
begin
  if p_kind not in ('views', 'shares', 'downloads', 'favorites') then return; end if;
  if p_card_id !~ '^[a-z0-9-]{3,60}$' then return; end if;
  if not exists (select 1 from public.greeting_cards where id = p_card_id) then return; end if;
  execute format(
    'insert into public.card_stats_daily (card_id, %1$I) values ($1, 1)
     on conflict (card_id, day) do update set %1$I = card_stats_daily.%1$I + 1', p_kind) using p_card_id;
end $$;
grant execute on function public.record_card_event(text, text) to anon, authenticated;

create or replace view public.popular_cards with (security_invoker = true) as
  select card_id, sum(shares) as shares, sum(downloads) as downloads, sum(views) as views, sum(favorites) as favorites
  from public.card_stats_daily where day >= (now() at time zone 'UTC')::date - 7
  group by card_id order by sum(shares) + sum(downloads) desc;

-- ───────────── 수익·운영비 (실제 금액만 입력) ─────────────
create table public.finance_entries (
  id uuid primary key default gen_random_uuid(),
  day date not null,
  kind text not null check (kind in ('ad_revenue', 'server_cost', 'delivery_cost', 'other_cost')),
  amount numeric(14, 2) not null check (amount >= 0),
  currency text not null default 'KRW',
  source text not null default 'manual' check (source in ('manual', 'adsense_report', 'provider_invoice')),
  note text,
  created_by uuid references auth.users(id) on delete set null,
  created_at timestamptz not null default now()
);
create index finance_entries_day_idx on public.finance_entries(day);
alter table public.finance_entries enable row level security;
create policy "admin finance" on public.finance_entries for all using (public.is_admin()) with check (public.is_admin());
create trigger finance_audit after insert or update or delete on public.finance_entries for each row execute function public.log_admin_change();

-- ───────────── 채널 연결 (Telegram·푸시) ─────────────
alter table public.delivery_channels drop constraint if exists delivery_channels_user_id_channel_key;
alter table public.delivery_channels add column if not exists link_token uuid not null default gen_random_uuid();
create unique index if not exists delivery_channels_link_token_idx on public.delivery_channels(link_token);
create unique index if not exists delivery_channels_user_channel_idx on public.delivery_channels(user_id, channel) where channel <> 'push';
-- 회원은 연결 요청 행만 만들 수 있고 verified/address 는 서버(웹훅)만 채운다. 푸시 구독은 본인이 직접 저장.
drop policy if exists "own channels" on public.delivery_channels;
create policy "own channels read" on public.delivery_channels for select using (user_id = auth.uid());
create policy "own channels delete" on public.delivery_channels for delete using (user_id = auth.uid());
create policy "own channels insert" on public.delivery_channels for insert
  with check (user_id = auth.uid() and (verified = false or channel = 'push'));

-- ───────────── 대시보드 (무료 서비스 지표) ─────────────
create or replace function public.admin_dashboard_stats() returns jsonb
language plpgsql stable security definer set search_path = public as $$
declare
  today timestamptz := date_trunc('day', now() at time zone 'Asia/Seoul') at time zone 'Asia/Seoul';
  month_start timestamptz := date_trunc('month', now() at time zone 'Asia/Seoul') at time zone 'Asia/Seoul';
begin
  if not public.is_admin() then raise exception 'forbidden' using errcode = '42501'; end if;
  return jsonb_build_object(
    'total_members', (select count(*) from public.profiles),
    'new_members_today', (select count(*) from public.profiles where created_at >= today),
    'members_by_country', (select coalesce(jsonb_object_agg(coalesce(country, '??'), c), '{}') from (select country, count(*) c from public.profiles group by country) x),
    'auto_receive_members', (select count(distinct user_id) from public.sending_schedules where kind = 'self' and status in ('active', 'waiting')),
    'auto_send_members', (select count(distinct user_id) from public.sending_schedules where kind <> 'self' and status in ('active', 'waiting')),
    'active_schedules', (select count(*) from public.sending_schedules where status = 'active'),
    'waiting_schedules', (select count(*) from public.sending_schedules where status = 'waiting'),
    'deliveries_today', (select count(*) from public.delivery_history where sent_at >= today and status <> 'skipped'),
    'deliveries_success_today', (select count(*) from public.delivery_history where sent_at >= today and status in ('accepted', 'delivered')),
    'deliveries_failed_today', (select count(*) from public.delivery_history where sent_at >= today and status in ('failed', 'bounced')),
    'deliveries_month', (select count(*) from public.delivery_history where sent_at >= month_start and status in ('accepted', 'delivered')),
    'deliveries_by_channel_month', (select coalesce(jsonb_object_agg(channel, c), '{}') from (select channel, count(*) c from public.delivery_history where sent_at >= month_start and status in ('accepted', 'delivered') group by channel) x),
    'delivery_cost_month_krw', (select coalesce(sum(cost_krw), 0) from public.usage_records where period = to_char(now(), 'YYYY-MM')),
    'shares_7d', (select coalesce(sum(shares), 0) from public.card_stats_daily where day >= current_date - 7),
    'downloads_7d', (select coalesce(sum(downloads), 0) from public.card_stats_daily where day >= current_date - 7),
    'ad_revenue_month', (select coalesce(sum(amount), 0) from public.finance_entries where kind = 'ad_revenue' and currency = 'KRW' and day >= month_start::date),
    'costs_month', (select coalesce(sum(amount), 0) from public.finance_entries where kind <> 'ad_revenue' and currency = 'KRW' and day >= month_start::date)
  );
end $$;

-- ===== 20261203000000_more_languages.sql =====
-- Japanese, Chinese (Simplified), Spanish and Vietnamese (UI, card text, delivery messages).
insert into public.languages (code, name, native_name, sort_order) values
  ('ja', 'Japanese', '日本語', 3),
  ('zh', 'Chinese (Simplified)', '中文', 4),
  ('es', 'Spanish', 'Español', 5),
  ('vi', 'Vietnamese', 'Tiếng Việt', 6)
on conflict (code) do update set name = excluded.name, native_name = excluded.native_name, sort_order = excluded.sort_order;

-- ===== 20261204000000_languages_pt_id_fr_th.sql =====
-- Portuguese, Indonesian, French and Thai (UI, card text, delivery messages).
insert into public.languages (code, name, native_name, sort_order) values
  ('pt', 'Portuguese', 'Português', 7),
  ('id', 'Indonesian', 'Bahasa Indonesia', 8),
  ('fr', 'French', 'Français', 9),
  ('th', 'Thai', 'ภาษาไทย', 10)
on conflict (code) do update set name = excluded.name, native_name = excluded.native_name, sort_order = excluded.sort_order;

-- ===== 20261205000000_pause_closed_channel.sql =====
-- Members can pause/end a booking even after its channel was closed by the admin (e.g. email turned off).
create or replace function public.guard_schedule() returns trigger
language plpgsql security definer set search_path = public as $$
declare
  feature text := case when new.kind = 'self' then 'auto_receive' else 'auto_send' end;
  cnt int;
begin
  if auth.role() = 'service_role' then return new; end if;
  if new.recipient_id is not null and not exists (select 1 from public.recipients r where r.id = new.recipient_id and r.user_id = new.user_id) then
    raise exception 'recipient not found';
  end if;
  -- New bookings and active ones need an open channel; pausing or ending an existing booking on a closed channel is always allowed.
  if (tg_op = 'INSERT' or new.status in ('active', 'waiting')) and new.channel <> all (array(select jsonb_array_elements_text(coalesce(public.setting('public_channels'), '["email"]')))) then
    raise exception 'channel % not available yet', new.channel using errcode = 'P0001';
  end if;
  if new.status in ('active', 'waiting') then
    -- 무료 한도: 본인 수신 하루 1회 = 활성 본인 예약 1개 / 수신자별 하루 1회 = 수신자당 활성 예약 1개
    if new.kind = 'self' then
      select count(*) into cnt from public.sending_schedules
        where user_id = new.user_id and kind = 'self' and status in ('active', 'waiting') and id <> new.id;
      if cnt >= public.free_limit('self_daily', 1) then
        raise exception 'free limit: self schedules (%)', public.free_limit('self_daily', 1) using errcode = 'P0001';
      end if;
    elsif new.kind = 'recipient' and new.frequency = 'custom_days' then
      select count(*) into cnt from public.sending_schedules
        where recipient_id = new.recipient_id and frequency = 'custom_days' and status in ('active', 'waiting') and id <> new.id;
      if cnt >= public.free_limit('per_recipient_daily', 1) then
        raise exception 'free limit: one daily schedule per recipient' using errcode = 'P0001';
      end if;
    end if;
    -- 서비스 준비 전이거나 신규 신청 제한 시 → 대기 상태
    if new.status = 'active' and (not public.feature_on(feature)
        or (not public.feature_on('accept_new_auto') and (tg_op = 'INSERT' or old.status not in ('active', 'paused')))) then
      new.status := 'waiting';
    end if;
  end if;
  new.next_run_at := null;
  new.locked_until := null;
  return new;
end $$;

-- ===== 20261205120000_languages_hi.sql =====
-- Hindi (UI, card text, delivery messages) for India.
insert into public.languages (code, name, native_name, sort_order) values
  ('hi', 'Hindi', 'हिन्दी', 11)
on conflict (code) do update set name = excluded.name, native_name = excluded.native_name, sort_order = excluded.sort_order;

-- ===== 20261205130000_languages_tw.sql =====
-- Traditional Chinese for Taiwan (UI, card text, delivery messages). Site code `tw`, html lang zh-Hant-TW.
insert into public.languages (code, name, native_name, sort_order) values
  ('tw', 'Chinese (Traditional, Taiwan)', '繁體中文', 12)
on conflict (code) do update set name = excluded.name, native_name = excluded.native_name, sort_order = excluded.sort_order;

-- ===== 20261211120000_languages_de_it_ru_tr_ms_fil_bn_ar.sql =====
-- Eight more languages: German, Italian, Russian, Turkish, Malay, Filipino, Bengali, Arabic (UI, cards, delivery messages).
insert into public.languages (code, name, native_name, sort_order) values
  ('de', 'German', 'Deutsch', 13),
  ('it', 'Italian', 'Italiano', 14),
  ('ru', 'Russian', 'Русский', 15),
  ('tr', 'Turkish', 'Türkçe', 16),
  ('ms', 'Malay', 'Bahasa Melayu', 17),
  ('fil', 'Filipino', 'Filipino', 18),
  ('bn', 'Bengali', 'বাংলা', 19),
  ('ar', 'Arabic', 'العربية', 20)
on conflict (code) do update set name = excluded.name, native_name = excluded.native_name, sort_order = excluded.sort_order;
