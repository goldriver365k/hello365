# HelloCard365 (매일인사365)

> Share a little happiness, every day. · 매일 전하는 작은 인사, 커지는 행복.

HelloCard365는 전 세계 누구나 **무료**로 이용하는 글로벌 인사카드 서비스입니다. 시니어도 쉽게 쓸 수 있도록 큰 글씨와 단순한 화면으로 만들었습니다. 운영은 홈페이지 광고 수익으로 합니다.

- 인사카드 보내기 — 무료 · 회원가입 없이 이용: 카드 고르기 → 보낼 앱 고르기 → 전송
- 매일 받아보기 / 매일 보내기 — 무료 · 회원가입 후 이용 (동의한 가족·친구에게만 자동 발송)
- 유료 구독·결제: 초기 비운영 (서버에서도 비활성)

사이트: https://hellocard365.com (예전 주소 hello365.netlify.app은 자동으로 이동)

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
| `npm run build` | 타입 검사 → Vite 빌드 → 공개 페이지 326개 사전 렌더링, sitemap/robots(/ads.txt) 생성 |
| `npm test` | 단위 테스트 (스케줄·시간대·카드 선정) |
| `npm run test:e2e` | Playwright E2E (먼저 `npm run build`) |
| `npm run test:db` | 마이그레이션 + RLS 테스트 (로컬 PostgreSQL 필요, `PGHOST/PGPORT/PGUSER`) |
| `npm run generate:cards` | 카드 139장(초기 100 + 추가 39) `src/data/cards.json` 재생성 |
| `npm run seed:cards` | 카드 데이터를 `supabase/seed.sql`로 변환 |
| `npm run icons` | 아이콘·OG 이미지·DigiStep365 배너 PNG 렌더링 |

## 구조

```
src/
  components/   Layout(헤더·하단메뉴·푸터), CardCanvas, ShareSheet, CardEditor …
  pages/        Home, CardList, Card, Favorites, Login, MyPage, Consent, Info, Admin
  lib/          compose.ts(Canvas 합성) cardArt.ts(임시 배경) share.ts(공유) settings.ts(공개 설정) ads.ts(광고) auth.tsx favorites.ts analytics.ts head.ts
  i18n/         messages.ts (ko/en), I18nProvider
  data/         cards.json(139장) categories.json(17종)
supabase/
  migrations/   전체 스키마 + RLS
  functions/    dispatch-deliveries(이메일·Telegram·푸시), telegram-webhook, recipient-consent, delete-account, payment-webhook(비활성), _shared
  tests/        RLS 테스트
scripts/        generate-cards, prerender, seed-cards, render-icons, test-db
tests/e2e/      Playwright
```

## 문서

[PROJECT_SPEC.md](PROJECT_SPEC.md) (작업지시서 원문) · [DEVELOPMENT_STATUS.md](DEVELOPMENT_STATUS.md) · [CLAUDE.md](CLAUDE.md) · [AGENTS.md](AGENTS.md) ·
[DATABASE_GUIDE.md](DATABASE_GUIDE.md) · [API_SETUP_GUIDE.md](API_SETUP_GUIDE.md) · [CONTENT_GUIDE.md](CONTENT_GUIDE.md) · [DEPLOYMENT_GUIDE.md](DEPLOYMENT_GUIDE.md) ·
[SECURITY_GUIDE.md](SECURITY_GUIDE.md) · [TEST_REPORT.md](TEST_REPORT.md) · [CHANGELOG.md](CHANGELOG.md)

문의: goldriver365@gmail.com
