# HelloCard365 (매일인사365)

> Share a little happiness, every day. · 매일 전하는 작은 인사, 커지는 행복.

HelloCard365는 가족·친구에게 매일 따뜻한 인사카드를 보내는 글로벌 인사카드 서비스입니다. 시니어도 쉽게 쓸 수 있도록 큰 글씨와 단순한 화면으로 만들었습니다.

- 무료: 카드 고르기 → 보낼 앱 고르기 → 전송 (회원가입 불필요)
- 유료(준비 중): 매일 자동 받아보기 / 동의한 가족·친구에게 자동 보내기

## 빠른 시작

```bash
npm install
```

```bash
npm run dev
```

http://localhost:5173 을 엽니다. Supabase 환경변수가 없어도 무료 기능은 모두 동작합니다.

| 명령 | 설명 |
|---|---|
| `npm run build` | 타입 검사 → Vite 빌드 → 공개 페이지 236개 사전 렌더링, sitemap/robots 생성 |
| `npm test` | 단위 테스트 (스케줄·시간대·카드 선정) |
| `npm run test:e2e` | Playwright E2E (먼저 `npm run build`) |
| `npm run test:db` | 마이그레이션 + RLS 테스트 (로컬 PostgreSQL 필요, `PGHOST/PGPORT/PGUSER`) |
| `npm run generate:cards` | 초기 카드 100종 `src/data/cards.json` 재생성 |
| `npm run seed:cards` | 카드 데이터를 `supabase/seed.sql`로 변환 |
| `npm run icons` | 아이콘·OG 이미지·DigiStep365 배너 PNG 렌더링 |

## 구조

```
src/
  components/   Layout(헤더·하단메뉴·푸터), CardCanvas, ShareSheet, CardEditor …
  pages/        Home, CardList, Card, Favorites, Pricing, Login, MyPage, Consent, Info, Admin
  lib/          compose.ts(Canvas 합성) cardArt.ts(임시 배경) share.ts(공유) auth.tsx favorites.ts analytics.ts head.ts
  i18n/         messages.ts (ko/en), I18nProvider
  data/         cards.json(100장) categories.json plans.ts
supabase/
  migrations/   전체 스키마 + RLS
  functions/    dispatch-deliveries, recipient-consent, delete-account, payment-webhook, _shared
  tests/        RLS 테스트
scripts/        generate-cards, prerender, seed-cards, render-icons, test-db
tests/e2e/      Playwright
```

## 문서

[PROJECT_SPEC.md](PROJECT_SPEC.md) (작업지시서 원문) · [DEVELOPMENT_STATUS.md](DEVELOPMENT_STATUS.md) · [CLAUDE.md](CLAUDE.md) · [AGENTS.md](AGENTS.md) ·
[DATABASE_GUIDE.md](DATABASE_GUIDE.md) · [API_SETUP_GUIDE.md](API_SETUP_GUIDE.md) · [CONTENT_GUIDE.md](CONTENT_GUIDE.md) · [DEPLOYMENT_GUIDE.md](DEPLOYMENT_GUIDE.md) ·
[SECURITY_GUIDE.md](SECURITY_GUIDE.md) · [TEST_REPORT.md](TEST_REPORT.md) · [CHANGELOG.md](CHANGELOG.md)

문의: goldriver365@gmail.com
