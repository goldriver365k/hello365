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

