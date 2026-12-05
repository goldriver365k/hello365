# Supabase 대시보드에서 설정하기 (CLI 없이)

`node scripts/make-setup-sql.mjs`가 만드는 파일입니다. Supabase → **SQL Editor** → **New query**에 순서대로 붙여넣고 **Run**.

1. `01-schema.sql` — 표·보안 규칙·설정 (처음 한 번)
2. `02-cards-1.sql` ~ `06-cards-5.sql` — 인사 종류 29개·카드 425장, 11개 언어 (다시 실행해도 안전)

카드를 바꾼 뒤에는 `npm run seed:cards && node scripts/make-setup-sql.mjs`로 다시 만들고 카드 파일만 다시 실행합니다.
