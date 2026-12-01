# AGENTS.md — Codex 검증 가이드

Codex는 **검증 및 오류 수정** 담당입니다. 규칙은 `CLAUDE.md`와 동일하게 적용하고, 요구사항 원문은 `PROJECT_SPEC.md`를 기준으로 합니다.

## 환경
- Node 20+ (22 권장). `npm ci`
- E2E: Playwright 1.63 Chromium (`npx playwright install chromium` — 이미 설치된 환경이면 생략)
- DB 테스트: PostgreSQL 14+ 로컬 인스턴스. `PGHOST=… PGPORT=… PGUSER=postgres npm run test:db`
- Edge Functions 타입 검사: Deno 2 — `deno check supabase/functions/*/index.ts`

## 검증 체크리스트
1. `npm run build` 성공 (tsc strict, 경고 없이)
2. `npm test` — 17개 단위 테스트 (시간대/DST/2월 29일/중복키/카드 30일 제외)
3. `npm run test:e2e` — 3개 기기 프로필 × 16개 시나리오 (유료 문구 부재, 17개 인사 종류, 광고 미노출 포함)
4. `npm run test:db` — RLS·무료 한도(수신자 3명/본인 1건/수신자당 1건/기념일 10건)·기능 꺼짐→waiting·유료 구독 서버 차단·동의 위조 방지·중복 발송 방지·관리자 권한
5. 수동 검증: `DEVELOPMENT_STATUS.md`의 "실제 기기 테스트 필요" 항목
6. 보안: `SECURITY_GUIDE.md` 체크리스트 (비밀키 grep: `git grep -nE "sk_live|re_[A-Za-z0-9]{16}|eyJhbGciOi"`)

## 알려진 설계 결정 (변경 시 대표자 확인)
- 무료 카드 데이터는 정적 JSON(빠른 로딩·SEO). 서버 발송은 동일 데이터를 `seed.sql`로 DB에 적재해 사용.
- 서버 발송 이미지 = 관리자 페이지에서 사전 합성 후 Storage `card-composites/{lang}/{id}.png` 업로드 (제16장 "사전 합성 이미지 방식").
- **무료 서비스 단계**: 유료 구독·결제는 서버에서 차단(`features`, DB 트리거, 웹훅 503). 해제는 대표자 별도 지시로만.
- 결제사 미정 → `payment-webhook`은 일반 HMAC 서명 + 정규화 이벤트(향후용).
- 수익·비용은 실제 금액만 `finance_entries`에 입력, 예상 수익 표시 금지.
- `DELIVERY_ENABLED` secret이 `true`가 아니면 스케줄러는 아무것도 발송하지 않음 (테스트 환경 보호).

## 보고 형식
문제 발견 시: 파일:줄, 재현 절차, 기대/실제, 수정 커밋. 수정 후 위 1~4 재실행 결과를 `TEST_REPORT.md`에 추가.
