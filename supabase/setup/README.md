# Supabase 대시보드에서 설정하기 (CLI 없이)

`node scripts/make-setup-sql.mjs`가 만드는 파일입니다. Supabase → **SQL Editor** → **New query**에 순서대로 붙여넣고 **Run**.

1. `01-schema.sql` — 표·보안 규칙·설정. **처음 한 번만** 실행합니다 (이미 만든 DB에 다시 실행하면 "already exists" 오류).
2. `02-cards-1.sql` ~ `07-cards-6.sql` — 인사 종류 36개·카드 495장, 12개 언어 (다시 실행해도 안전)

카드를 바꾼 뒤에는 `npm run seed:cards && node scripts/make-setup-sql.mjs`로 다시 만들고 카드 파일만 다시 실행합니다.

## 이미 운영 중인 DB에 새 언어를 더할 때

01을 다시 실행하지 말고, `supabase/migrations/`의 해당 언어 파일 내용만 SQL Editor에서 실행한 뒤 카드 파일(02~07)을 실행합니다.

- 힌디어: `20261205120000_languages_hi.sql`
- 대만 번체: `20261205130000_languages_tw.sql`
