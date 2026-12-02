# CONTENT_GUIDE — 인사카드 콘텐츠 제작 (ChatGPT 이미지 담당 참고)

## 데이터 구조
카드 1장 = 배경 + 언어별 문구 + 레이아웃 (`src/data/cards.json`, 타입 `src/lib/types.ts`)
```json
{
  "id": "good-morning-001",
  "category": "good-morning",
  "art": { "theme": "sunrise", "palette": ["#FFB36B","#FFDCA8","#FF7E5F"], "seed": 7919 },
  "image": null,
  "text": { "ko": { "title": "좋은 아침입니다", "body": "…" }, "en": { "title": "Good Morning!", "body": "…" } },
  "layout": { "font": "noto-sans", "titleSize": 84, "bodySize": 50, "color": "#3A2A14", "position": "center", "panel": true },
  "license": { "status": "placeholder", "source": "HelloCard365 procedural artwork (code-generated)" }
}
```
- `image: null` → 코드로 그린 **임시 배경**(화면에 "임시 디자인" 안내 표시)
- 정식 이미지가 준비되면 `public/cards/<id>.webp` 저장 → `image: "/cards/<id>.webp"`, `license.status: "final"`, `license.source`에 출처·라이선스 기재

## 정식 배경 이미지 규격
- 1080×1080 px, WebP(품질 80, 200KB 이하 권장), **글자를 넣지 않은 배경만**
- 문구가 들어갈 자리(위/가운데/아래)를 비워 두고 `layout.position`을 맞춤
- 금지: 인터넷 이미지 무단 사용, 실존 인물, 상표·로고, 타 캐릭터
- AI 생성 이미지는 이용 약관상 상업 이용 가능한 도구만 사용하고, 사용 도구·생성일을 `license.note`에 기록

## 정식 배경 이미지 넣기 (자동)
1. 카드 id 이름으로 저장한 이미지 폴더 준비 (예: `good-morning-002.png`, 글자 없는 정사각형)
2. 변환·연결:
```bash
python3 -I scripts/import_backgrounds.py <폴더> --source "Canva AI image generation" --note "생성일·도구"
```
3. `npm run seed:cards` → 빌드·테스트 → 커밋
- 1080px(공유용)과 540px(목록용) WebP가 `public/cards/`에 생성되고, 카드의 `license.status`가 `final`로 바뀝니다(임시 이미지 안내 문구 자동 제거).
- `npm run generate:cards`를 다시 실행해도 정식 이미지와 레이아웃은 유지됩니다.
- Canva 작업 방법: AI 이미지 생성(정사각형, 글자 없음, 중앙 여백) → 정사각형 디자인에 꽉 채워 넣기 → PNG 1080×1080 내보내기.

## 언어 (한국어·English·日本語·中文·Español·Tiếng Việt·Português·Bahasa Indonesia·Français·ภาษาไทย)
- 카드 문구: 한국어·영어는 `scripts/generate-cards.mjs`, 나머지 언어는 `scripts/card-i18n/<언어>.mjs`(+ 추가분 `<언어>-2.mjs`, 카드 id → [제목, 본문]). 한 언어라도 빠지면 생성 스크립트가 멈춥니다.
- 화면은 카드 문구를 언어별로 나눈 파일(`src/data/generated/`, 빌드 때 자동 생성)에서 그 언어만 내려받습니다.
- 기념일 카드(설날·추석·어버이날·스승의날)는 날짜가 가까워지면 홈의 '오늘의 카드'로 자동 표시됩니다. 설날·추석은 음력이라 `src/lib/daily.ts`에 2026~2035년 날짜가 들어 있습니다(2036년부터 추가 필요).
- 새 카드를 넣을 때는 6개 언어 문구를 모두 쓰세요. 번역이 아니라 그 나라에서 자연스러운 인사로.
- 새 언어 추가: `src/lib/types.ts`의 `LANGS` → `src/i18n/<언어>.ts` 사전 → `src/data/locales.json` → `categories.json` 이름·SEO → `scripts/card-i18n/<언어>.mjs` → `supabase/functions/_shared/i18n.ts` → `languages` 마이그레이션. TypeScript가 빠진 곳을 알려 줍니다.

## 카드 추가·수정 절차
1. 초기 100장 재생성: `scripts/generate-cards.mjs`의 문구 목록 수정 → `npm run generate:cards`
2. 개별 조정: `/admin` → 인사카드 관리(개발 모드는 `npm run dev` 후 `/admin`)에서 편집 → **JSON 내보내기** → `src/data/cards.json` 교체 → 커밋
3. 서버 발송 반영: `npm run seed:cards` → `supabase/seed.sql` 적용 → 관리자 페이지에서 "전체 완성 이미지 업로드"

## 문구 작성 원칙
- 번역이 아닌 각 언어권에서 자연스러운 인사 (예: 한국어 "복 많이 받으세요" ↔ 영어 "Many blessings")
- 종교 색채가 강한 문구는 해당 카테고리(크리스마스 등)에서만
- 제목 15자/본문 40자(한국어) 이내 권장 — 시니어가 읽기 쉬운 길이
- 새 카테고리: `src/data/categories.json`에 추가(이름·SEO 제목/설명 ko/en)

## 글꼴 (모두 SIL OFL, 상업 이용 가능)
Noto Sans KR, Noto Serif KR, Gowun Dodum, Nanum Pen Script, Jua (Google Fonts)

## 브랜드 에셋
`public/favicon.svg`, `public/brand/logo.svg`, `public/icons/*`, `public/og-image.png`, DigiStep365 배너 `public/brand/digistep-banner-728x90.png` (재생성: `npm run icons`)
