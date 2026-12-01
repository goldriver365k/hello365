# CLAUDE.md — HelloCard365 개발 규칙 (Claude Code · Codex 공통)

기준 문서: `PROJECT_SPEC.md` (작업지시서 원문). 현황: `DEVELOPMENT_STATUS.md`. Codex는 `AGENTS.md`도 읽는다.

## 절대 규칙
1. 사용자 노출 브랜드는 **HelloCard365** (한국어 보조명 매일인사365). 저장소 이름 `hello365`는 유지.
2. 무료 기능(보기·편집·저장·공유·즐겨찾기)은 회원가입·결제를 요구하지 않는다.
3. 자동 발송은 ① 유료 구독(서버 `memberships`) ② 수신자 동의(`recipients.consent_status='granted'`) ③ 활성 채널(`system_settings.enabled_channels`) 세 조건을 **서버에서** 모두 만족할 때만.
4. 승인되지 않은 채널은 UI에 "준비 중"으로 표시하고 서버에서 발송하지 않는다. 현재 활성 채널: `email` 만 (`ACTIVE_CHANNELS` in `src/pages/MyPage.tsx`, DB `enabled_channels`).
5. 비밀 키는 Supabase Edge Function secrets에만. `VITE_` 변수에는 공개 값만. `.env`는 커밋 금지.
6. 구독 권한은 결제 웹훅(`payment-webhook`, 서명 검증)만 부여한다. 프론트에서 절대 부여하지 않는다.
7. 작동하지 않는 기능을 완료로 보고하지 않는다. 임시 이미지는 `license.status = "placeholder"`.
8. 시니어 가독성: 본문 ≥18px, 주요 버튼 ≥22px, 터치 영역 ≥48px, 팝업 최소화.
9. GA4에는 개인정보를 보내지 않는다 (`track()`은 화이트리스트 파라미터만 전달).
10. 강제 푸시 금지, 기존 파일 무단 삭제 금지, 기능별 커밋.

## 작업 후 반드시
```bash
npm run build && npm test && npm run test:e2e
```
DB 변경 시 `npm run test:db`(로컬 PostgreSQL), Edge Function 변경 시 `deno check supabase/functions/*/index.ts`.

## 코드 위치
- 카드 합성: `src/lib/compose.ts` (텍스트는 배경과 분리, 공유 시 1080×1080 PNG로 합성)
- 임시 배경: `src/lib/cardArt.ts` (코드로 그린 배경, 저작권 문제 없음)
- 공유: `src/lib/share.ts` (공식 공유 URL / Web Share API / Kakao SDK만 사용)
- 다국어: `src/i18n/messages.ts` (새 언어 = 같은 키의 사전 추가, 타입이 누락을 검사)
- 스케줄·카드선정 순수 로직: `supabase/functions/_shared/{schedule,cardSelection}.ts` (+ `schedule.test.ts`)
- DB: `supabase/migrations/*.sql`, 테스트 `supabase/tests/10_rls_test.sql`
- 카드 데이터 원본: `scripts/generate-cards.mjs` → `src/data/cards.json` → `npm run seed:cards` → `supabase/seed.sql`
