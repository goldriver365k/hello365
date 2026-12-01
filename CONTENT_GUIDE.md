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
