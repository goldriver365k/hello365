\pset tuples_only on
-- RLS / business-rule tests. Run via scripts/test-db.sh. Any failed assertion aborts with an error.
\set ON_ERROR_STOP on
-- two users (trigger creates profiles + free memberships)
insert into auth.users (id, email, raw_user_meta_data) values
  ('11111111-1111-1111-1111-111111111111', 'a@example.com', '{"display_name":"Alice","language":"ko","timezone":"Asia/Seoul","agreed_terms":true,"agreed_privacy":true}'),
  ('22222222-2222-2222-2222-222222222222', 'b@example.com', '{"display_name":"Bob","language":"en","timezone":"America/New_York"}');

do $$ begin
  assert (select count(*) from public.profiles) = 2, 'profiles created by trigger';
  assert (select plan_id from public.memberships where user_id = '11111111-1111-1111-1111-111111111111') = 'free', 'free membership created';
  assert (select count(*) from public.consent_history where user_id = '11111111-1111-1111-1111-111111111111') = 3, 'consent recorded';
end $$;

-- act as Alice
set role authenticated;
select set_config('request.jwt.claim.sub', '11111111-1111-1111-1111-111111111111', false), set_config('request.jwt.claim.role', 'authenticated', false);

do $$ begin
  assert (select count(*) from public.profiles) = 1, 'Alice sees only her profile';
  assert (select count(*) from public.memberships) = 1, 'Alice sees only her membership';
end $$;

-- cannot self-promote
update public.profiles set role = 'admin' where id = '11111111-1111-1111-1111-111111111111';
do $$ begin assert (select role from public.profiles) = 'member', 'self-promotion blocked'; end $$;

-- cannot grant herself premium
do $$ begin
  begin
    update public.memberships set plan_id = 'premium';
  exception when others then null; end;
end $$;
reset role;
do $$ begin assert (select plan_id from public.memberships where user_id = '11111111-1111-1111-1111-111111111111') = 'free', 'membership not writable by member'; end $$;
set role authenticated;

-- FREE SERVICE: members add up to 3 recipients without paying
insert into public.recipients (user_id, name, email) values ('11111111-1111-1111-1111-111111111111', 'Mom', 'mom@example.com');
do $$ begin
  assert (select consent_status from public.recipients where name = 'Mom') = 'pending', 'new recipient pending';
end $$;
-- member cannot fake consent
update public.recipients set consent_status = 'granted' where name = 'Mom';
do $$ begin assert (select consent_status from public.recipients where name = 'Mom') = 'pending', 'consent cannot be forged by member'; end $$;
insert into public.recipients (user_id, name, email) values ('11111111-1111-1111-1111-111111111111', 'Dad', 'dad@example.com'), ('11111111-1111-1111-1111-111111111111', 'Sis', 'sis@example.com');
do $$ declare failed boolean := false; begin
  begin
    insert into public.recipients (user_id, name, email) values ('11111111-1111-1111-1111-111111111111', 'Bro', 'bro@example.com');
  exception when others then failed := true; end;
  assert failed, 'free limit: max 3 recipients';
end $$;

-- self schedule: while auto_receive feature is off, activation becomes "waiting"
insert into public.sending_schedules (user_id, kind, frequency, status) values ('11111111-1111-1111-1111-111111111111', 'self', 'custom_days', 'draft');
update public.sending_schedules set status = 'active', next_run_at = now() - interval '1 day' where kind = 'self';
do $$ begin
  assert (select status from public.sending_schedules where kind = 'self') = 'waiting', 'feature off -> waiting';
  assert (select next_run_at from public.sending_schedules where kind = 'self') is null, 'member cannot set next_run_at';
end $$;
-- only one self schedule (하루 1회)
do $$ declare failed boolean := false; begin
  begin
    insert into public.sending_schedules (user_id, kind, frequency, status) values ('11111111-1111-1111-1111-111111111111', 'self', 'custom_days', 'active');
  exception when others then failed := true; end;
  assert failed, 'free limit: one self schedule';
end $$;
-- unavailable channel rejected
do $$ declare failed boolean := false; begin
  begin
    insert into public.sending_schedules (user_id, kind, frequency, status, channel) values ('11111111-1111-1111-1111-111111111111', 'self', 'custom_days', 'draft', 'whatsapp');
  exception when others then failed := true; end;
  assert failed, 'channel not available';
end $$;
-- recipient schedule: one daily schedule per recipient
insert into public.sending_schedules (user_id, kind, recipient_id, frequency, status)
  select '11111111-1111-1111-1111-111111111111', 'recipient', id, 'custom_days', 'active' from public.recipients where name = 'Mom';
do $$ declare failed boolean := false; begin
  begin
    insert into public.sending_schedules (user_id, kind, recipient_id, frequency, status)
      select '11111111-1111-1111-1111-111111111111', 'recipient', id, 'custom_days', 'active' from public.recipients where name = 'Mom';
  exception when others then failed := true; end;
  assert failed, 'free limit: one daily schedule per recipient';
end $$;
-- special dates max 10
insert into public.special_dates (user_id, title, date) select '11111111-1111-1111-1111-111111111111', 'd' || g, '2026-01-01' from generate_series(1, 10) g;
do $$ declare failed boolean := false; begin
  begin
    insert into public.special_dates (user_id, title, date) values ('11111111-1111-1111-1111-111111111111', 'd11', '2026-01-01');
  exception when others then failed := true; end;
  assert failed, 'free limit: 10 special dates';
end $$;
-- public settings readable, private ones not
do $$ begin
  assert (select count(*) from public.system_settings where key = 'features') = 1, 'features readable';
  assert (select count(*) from public.system_settings where key = 'delivery_paused') = 0, 'private settings hidden';
end $$;
-- card events: anonymous counters, invalid input ignored
select public.record_card_event('good-morning-001', 'shares');
select public.record_card_event('good-morning-001', 'drop table');
do $$ begin assert (select shares from public.card_stats_daily where card_id = 'good-morning-001') = 1, 'share counted'; end $$;

-- paid subscriptions are disabled even for the service role
reset role;
select set_config('request.jwt.claim.role', 'service_role', false);
do $$ declare failed boolean := false; begin
  begin
    update public.memberships set plan_id = 'personal', status = 'active' where user_id = '11111111-1111-1111-1111-111111111111';
  exception when others then failed := true; end;
  assert failed, 'paid membership blocked while paid_subscriptions=false';
end $$;
-- admin turns the free auto service on; waiting schedules are activated by the scheduler setup
update public.system_settings set value = jsonb_set(value, '{auto_receive}', 'true') where key = 'features';
update public.sending_schedules set status = 'active' where kind = 'self';
set role authenticated;
select set_config('request.jwt.claim.role', 'authenticated', false);
update public.sending_schedules set status = 'paused' where kind = 'self';
update public.sending_schedules set status = 'active' where kind = 'self';
do $$ begin assert (select status from public.sending_schedules where kind = 'self') = 'active', 'feature on -> member can resume'; end $$;
-- admin closes the email channel: the member can still pause the email booking, but not restart it
reset role;
select set_config('request.jwt.claim.role', 'service_role', false);
update public.system_settings set value = '["push"]' where key = 'public_channels';
set role authenticated;
select set_config('request.jwt.claim.role', 'authenticated', false);
update public.sending_schedules set status = 'paused' where kind = 'self';
do $$ begin assert (select status from public.sending_schedules where kind = 'self') = 'paused', 'pause allowed on closed channel'; end $$;
do $$ declare failed boolean := false; begin
  begin update public.sending_schedules set status = 'active' where kind = 'self'; exception when others then failed := true; end;
  assert failed, 'closed channel cannot be resumed';
end $$;
reset role;
select set_config('request.jwt.claim.role', 'service_role', false);
update public.system_settings set value = '["email"]' where key = 'public_channels';
update public.sending_schedules set status = 'active' where kind = 'self';
set role authenticated;
select set_config('request.jwt.claim.role', 'authenticated', false);

-- Bob sees nothing of Alice
select set_config('request.jwt.claim.sub', '22222222-2222-2222-2222-222222222222', false);
do $$ begin
  assert (select count(*) from public.recipients) = 0, 'Bob cannot see Alice recipients';
  assert (select count(*) from public.sending_schedules) = 0, 'Bob cannot see Alice schedules';
  assert (select count(*) from public.finance_entries) = 0, 'Bob cannot see finance';
  assert (select count(*) from public.favorites) = 0, 'Bob cannot see Alice favorites';
  assert (select count(*) from public.webhook_events) = 0, 'webhook events hidden';
end $$;
do $$ declare failed boolean := false; begin
  begin perform public.admin_dashboard_stats(); exception when others then failed := true; end;
  assert failed, 'dashboard stats admin only';
end $$;
-- anon can read public content
set role anon;
select set_config('request.jwt.claim.sub', '', false), set_config('request.jwt.claim.role', 'anon', false);
do $$ begin
  assert (select count(*) from public.plans) = 4, 'anon reads plans';
  assert (select count(*) from public.profiles) = 0, 'anon reads no profiles';
end $$;

-- scheduler claim (service role) + idempotency
reset role;
select set_config('request.jwt.claim.role', 'service_role', false);
do $$ begin
  assert (select count(*) from public.claim_due_schedules(10)) >= 1, 'due schedule claimed';
  assert (select count(*) from public.claim_due_schedules(10)) = 0, 'locked schedule not claimed twice';
end $$;
insert into public.delivery_queue (idempotency_key, user_id, channel, card_id, language, scheduled_for) values ('k1', '11111111-1111-1111-1111-111111111111', 'email', 'c', 'ko', now());
do $$ declare failed boolean := false; begin
  begin
    insert into public.delivery_queue (idempotency_key, user_id, channel, card_id, language, scheduled_for) values ('k1', '11111111-1111-1111-1111-111111111111', 'email', 'c', 'ko', now());
  exception when unique_violation then failed := true; end;
  assert failed, 'duplicate delivery blocked';
end $$;

-- admin
update public.profiles set role = 'admin' where id = '22222222-2222-2222-2222-222222222222';
set role authenticated;
select set_config('request.jwt.claim.sub', '22222222-2222-2222-2222-222222222222', false), set_config('request.jwt.claim.role', 'authenticated', false);
do $$ begin
  assert (public.admin_dashboard_stats()->>'total_members')::int = 2, 'admin dashboard works';
  assert (select count(*) from public.profiles) = 2, 'admin sees all profiles';
end $$;
update public.plans set price_monthly_krw = 3300 where id = 'personal';
reset role;
do $$ begin
  assert (select price_monthly_krw from public.plans where id = 'personal') = 3300, 'admin can edit plans';
  assert (select count(*) from public.admin_logs) >= 1, 'admin change logged';
end $$;
\echo 'ALL DB TESTS PASSED'
