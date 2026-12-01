# DATABASE_GUIDE

스키마: `supabase/migrations/20261201000000_init.sql` · 카드 시드: `supabase/seed.sql` (생성: `npm run seed:cards`) · 테스트: `supabase/tests/10_rls_test.sql`

## 적용
```bash
supabase link --project-ref <PROJECT_REF>
```
```bash
supabase db push
```
```bash
psql "$SUPABASE_DB_URL" -f supabase/seed.sql
```
크론 등록: `supabase/cron.sql.example`의 값을 바꿔 SQL 편집기에서 1회 실행.

첫 관리자 지정 (SQL 편집기, 서비스 권한):
```sql
update public.profiles set role = 'admin' where id = (select id from auth.users where email = 'goldriver365@gmail.com');
```

## 테이블 요약
| 영역 | 테이블 | 쓰기 권한 |
|---|---|---|
| 콘텐츠 | languages, categories, greeting_cards, card_translations, card_assets | 관리자 (읽기 공개) |
| 회원 | profiles(가입 트리거로 생성), consent_history, user_preferences, favorites | 본인 (role/status는 관리자만) |
| 구독 | plans(관리자), memberships, payments, webhook_events | **서비스 권한만** (웹훅) |
| 수신자 | recipients, recipient_groups, recipient_group_members | 본인 (동의 상태는 서비스 권한만) |
| 동의 | recipient_consents | 서비스 권한 (recipient-consent 함수) |
| 발송 | delivery_channels, sending_schedules(본인), delivery_queue, delivery_history, usage_records | 큐/이력/사용량은 서비스 권한만 |
| 기념일 | special_dates | 본인 |
| 운영 | usage_limits, admin_logs, system_settings | 관리자 |

## 핵심 규칙 (트리거/함수)
- `handle_new_user`: auth 가입 → profiles + 동의 기록 3건 + free membership
- `protect_profile_columns`: 회원이 role/status 변경 불가
- `protect_recipient_consent`: 회원이 동의 상태 위조 불가, 주소 변경 시 동의 초기화·토큰 재발급
- `enforce_recipient_limit`: 요금제 `max_recipients` 초과 불가 (무료 0명)
- `guard_schedule`: `status='active'`는 유료 구독만, 회원이 `next_run_at` 조작 불가
- `claim_due_schedules`: `FOR UPDATE SKIP LOCKED` + 5분 잠금 → 동시 실행 충돌 방지
- `delivery_queue.idempotency_key` UNIQUE(`schedule_id:예약시각`) → 중복 발송 방지
- `increment_usage`: 월별 채널 사용량·비용 집계
- `admin_dashboard_stats()`: 관리자만 호출 가능
- 관리자 변경(plans/system_settings/greeting_cards) → `admin_logs` 자동 기록

## system_settings 키
`delivery_paused`(비상 중지), `paused_channels`, `enabled_channels`(기본 `["email"]`), `payments_live`(false), `max_attempts`(3), `monthly_cost_cap_krw`

## 시간 처리
- 모든 시각은 `timestamptz`(UTC 저장), 예약은 `send_time`(현지 벽시계) + `timezone`(IANA)
- 다음 발송 시각은 서버(`_shared/schedule.ts`)가 계산 — DST 공백 시각은 공백 직후, 2월 29일은 평년 2월 28일, 매월 31일은 말일
