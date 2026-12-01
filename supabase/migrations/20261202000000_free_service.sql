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
