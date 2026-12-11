# CLAUDE.md — HelloCard365 개발 규칙 (Claude Code · Codex 공통)

기준 문서: `PROJECT_SPEC.md` (작업지시서 원문 + **부록 A 무료 서비스 전환 수정지시서 — 충돌 시 우선**). 현황: `DEVELOPMENT_STATUS.md`. Codex는 `AGENTS.md`도 읽는다.

## 절대 규칙
1. 사용자 노출 브랜드는 **HelloCard365** (한국어 보조명 매일인사365). 저장소 이름 `hello365`는 유지.
2. **모든 서비스 무료.** 보기·편집·저장·공유·즐겨찾기는 회원가입 불필요. 매일 받아보기/보내기는 **무료 회원가입 후** 이용. 유료·프리미엄·구독료·결제 문구/버튼을 화면에 넣지 않는다.
3. 자동 발송은 ① 기능 플래그(`system_settings.features.auto_receive/auto_send`) ② 무료 한도(`free_limits`, 전체 일/월 발송량·비용 상한) ③ 수신자 동의(`consent_status='granted'`) ④ 활성 채널(`public_channels`/`enabled_channels`)을 **서버에서** 모두 만족할 때만. 기능이 꺼져 있으면 예약은 `waiting`.
4. 승인되지 않은 채널은 UI에 "준비 중", 서버에서 거부. 서버 코드 준비: email·telegram·push (관리자 운영 설정에서 공개). 카카오·WhatsApp·Messenger·SMS는 2차.
4-1. 유료 구독·결제는 비활성: `features.paid_subscriptions/payments=false`, DB 트리거 `memberships_block_paid`, `payment-webhook` 503. 대표자 별도 지시 전 활성화 금지.
4-2. 광고(AdSense)는 `AdSlot`만 사용, 카드 이미지·공유 영역 안에 넣지 않음, 승인+관리자 ON+쿠키 동의 시에만 로드.
5. 비밀 키는 Supabase Edge Function secrets에만. `VITE_` 변수에는 공개 값만. `.env`는 커밋 금지.
6. (향후) 구독 권한은 결제 웹훅만 부여한다. 프론트에서 절대 부여하지 않는다.
7. 작동하지 않는 기능을 완료로 보고하지 않는다. 임시 이미지는 `license.status = "placeholder"`.
8. 시니어 가독성: 본문 ≥18px, 주요 버튼 ≥22px, 터치 영역 ≥48px, 팝업 최소화.
9. GA4에는 개인정보를 보내지 않는다 (`track()`은 화이트리스트 파라미터만 전달).
10. 강제 푸시 금지, 기존 파일 무단 삭제 금지, 기능별 커밋.

## 작업 후 반드시
```bash
npm run build && npm test && npm run test:e2e
```
성능·품질 점검: `CHROME_PATH=/opt/pw-browsers/chromium npm run lhci` (Lighthouse CI, `lighthouserc.json` — 접근성·기술·SEO 100, 성능 ≥90 필수 / 목표 95+). `npm run serve:dist`는 Netlify처럼 gzip으로 dist를 서빙(로컬 측정용).
DB 변경 시 `npm run test:db`(로컬 PostgreSQL), Edge Function 변경 시 `deno check supabase/functions/*/index.ts`.

## 디자인 규칙
- 디자인 스킬: `.claude/skills/frontend-design`, `.claude/skills/ui-ux-pro-max` (UI 작업 시 사용)
- 이모티콘은 Microsoft Fluent Emoji 3D만 (`<Emoji name>` · `public/emoji/`), 스타일 혼합 금지. 새 이모티콘은 필요한 것만 160px WebP로 추가하고 THIRD_PARTY_LICENSES.md 갱신
- UI 아이콘은 lucide-react, SNS 로고는 `BrandIcons.tsx`(Simple Icons, 공식 색) — 이모지를 UI 아이콘으로 쓰지 않는다
- 채움(주요) 버튼은 `bg-free`(#1F6B45) 한 색만 사용(흰 글씨 대비 6.47:1). `bg-sun-dark`(#9C6212)는 로고·링크·아이브로우 등 장식용 — `bg-sun` 위에 흰 글씨 금지
- 움직임은 `CardCanvas animated`(큰 카드만)와 CSS 소형 전환(`motion-safe:animate-rise`/`animate-drop`, tailwind.config)만, `useMotionPref` 존중 — 첫 화면 속도를 위해 애니메이션 라이브러리는 쓰지 않는다
- 첫 화면 속도 규칙: 사이트 CSS는 prerender 페이지에 인라인, 쿠키 동의 띠는 prerender가 `#root` 밖에 미리 그리고 앱(`CookieBar`)은 그 요소를 그대로 쓴다. 카드 글꼴은 스타일시트가 아니라 FontFace로 `HC ` 접두 이름(`"HC Jua"` 등)으로 등록 — 페이지 글꼴 스택과 이름이 겹치면 화면이 밀린다(CLS). 손님(세션 없음)은 Supabase 라이브러리를 받지 않고 공개 데이터는 `restGet`/`restRpc`로 읽는다
- 첫 다운로드는 홈 화면만: 다른 페이지는 `App.tsx`의 `lazy()`, Supabase는 `getSupabase()`(`src/lib/supabaseConfig.ts`)로 필요할 때 불러온다. 홈에 무거운 import를 추가하지 않는다
- 변경 후 `npx playwright test design-audit --project=desktop` 통과 필수 (6개 너비, axe 심각 오류 0)

## 코드 위치
- 카드 합성: `src/lib/compose.ts` (텍스트는 배경과 분리, 공유 시 1080×1080 PNG로 합성)
- 임시 배경: `src/lib/cardArt.ts` (코드로 그린 배경, 저작권 문제 없음)
- 공유: `src/lib/share.ts` (공식 공유 URL / Web Share API / Kakao SDK만 사용)
- 다국어(ko·en·ja·zh·es·vi·pt·id·fr·th·hi·tw·de·it·ru·tr·ms·fil·bn·ar — tw는 대만 번체, html lang zh-Hant-TW·hreflang zh-TW/zh-HK; ar는 RTL(`locales.json`의 `dir`), fil의 브라우저 코드는 tl): UI `src/i18n/messages.ts`+`src/i18n/<lang>.ts`(같은 키, 타입이 누락 검사) · 언어 정보 `src/data/locales.json` · 카드 문구 `scripts/card-i18n/<lang>(-2).mjs` (빌드 시 `scripts/split-cards.mjs`가 언어별 파일로 나눠 필요한 언어만 내려받음) · 인사 종류 이름 `src/data/categories.json` · 발송 메시지 `supabase/functions/_shared/i18n.ts` · DB `languages` 마이그레이션
- 스케줄·카드선정 순수 로직: `supabase/functions/_shared/{schedule,cardSelection}.ts` (+ `schedule.test.ts`)
- DB: `supabase/migrations/*.sql`, 테스트 `supabase/tests/10_rls_test.sql`
- 카드 데이터 원본: `scripts/generate-cards.mjs` → `src/data/cards.json` → `npm run seed:cards` → `supabase/seed.sql`
