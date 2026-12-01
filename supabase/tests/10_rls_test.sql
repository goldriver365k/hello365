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

-- free user cannot add recipients (limit 0)
do $$ declare failed boolean := false; begin
  begin
    insert into public.recipients (user_id, name, email) values ('11111111-1111-1111-1111-111111111111', 'Mom', 'mom@example.com');
  exception when others then failed := true; end;
  assert failed, 'free plan cannot add recipients';
end $$;

-- free user can save a draft schedule but cannot activate it
insert into public.sending_schedules (user_id, kind, frequency, status) values ('11111111-1111-1111-1111-111111111111', 'self', 'custom_days', 'draft');
do $$ declare failed boolean := false; begin
  begin
    update public.sending_schedules set status = 'active';
  exception when others then failed := true; end;
  assert failed, 'activation requires premium';
end $$;

-- favorites isolated
insert into public.favorites (user_id, card_id) values ('11111111-1111-1111-1111-111111111111', 'good-morning-001');
do $$ declare failed boolean := false; begin
  begin
    insert into public.favorites (user_id, card_id) values ('22222222-2222-2222-2222-222222222222', 'x');
  exception when others then failed := true; end;
  assert failed, 'cannot write favorites for another user';
end $$;

-- service role upgrades Alice (as a verified payment webhook would)
reset role;
select set_config('request.jwt.claim.role', 'service_role', false);
update public.memberships set plan_id = 'personal', status = 'active', current_period_end = now() + interval '30 days' where user_id = '11111111-1111-1111-1111-111111111111';

set role authenticated;
select set_config('request.jwt.claim.role', 'authenticated', false);
insert into public.recipients (user_id, name, email) values ('11111111-1111-1111-1111-111111111111', 'Mom', 'mom@example.com');
do $$ begin
  assert (select consent_status from public.recipients where name = 'Mom') = 'pending', 'new recipient pending';
end $$;
-- member cannot fake consent
update public.recipients set consent_status = 'granted' where name = 'Mom';
do $$ begin assert (select consent_status from public.recipients where name = 'Mom') = 'pending', 'consent cannot be forged by member'; end $$;
-- limit 3
insert into public.recipients (user_id, name, email) values ('11111111-1111-1111-1111-111111111111', 'Dad', 'dad@example.com'), ('11111111-1111-1111-1111-111111111111', 'Sis', 'sis@example.com');
do $$ declare failed boolean := false; begin
  begin
    insert into public.recipients (user_id, name, email) values ('11111111-1111-1111-1111-111111111111', 'Bro', 'bro@example.com');
  exception when others then failed := true; end;
  assert failed, 'personal plan limited to 3 recipients';
end $$;
-- now activation works, and next_run_at is forced to null
update public.sending_schedules set status = 'active', next_run_at = now() - interval '1 day';
do $$ begin
  assert (select status from public.sending_schedules) = 'active', 'premium can activate';
  assert (select next_run_at from public.sending_schedules) is null, 'member cannot set next_run_at';
end $$;

-- Bob sees nothing of Alice
select set_config('request.jwt.claim.sub', '22222222-2222-2222-2222-222222222222', false);
do $$ begin
  assert (select count(*) from public.recipients) = 0, 'Bob cannot see Alice recipients';
  assert (select count(*) from public.sending_schedules) = 0, 'Bob cannot see Alice schedules';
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
  assert (select count(*) from public.claim_due_schedules(10)) = 1, 'due schedule claimed';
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
