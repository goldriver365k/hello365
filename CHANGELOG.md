# CHANGELOG

## [0.1.0] — 2026-12-01
첫 개발 버전 (빈 저장소에서 시작).

### 추가
- React 18 + TypeScript + Vite 6 + Tailwind CSS 프로젝트, 시니어 친화 디자인 시스템(18px 본문, 48px 터치, 지정 색상)
- HelloCard365 로고·파비콘·PWA 아이콘·OG 이미지·DigiStep365 배너
- 한국어/영어 i18n, 언어별 URL(/ko/, /en/), 브라우저 언어 감지
- 초기 인사카드 100종(제7장 수량), 코드 생성 임시 배경 15가지 테마, Canvas 합성(텍스트·배경 분리)
- 무료 공유: 카카오톡·WhatsApp·Facebook·Messenger·Telegram·이메일·문자·기기 공유·이미지 저장·링크 복사
- 카드 편집(문구·추천 문구·이름·크기·색·글꼴·위치), 즐겨찾기(LocalStorage/DB)
- 오늘의 인사카드, 추천 탭, 카테고리, 하단 고정 메뉴, 정책 페이지 6종(초안)
- Supabase 스키마 26개 테이블 + RLS + 트리거 + 시드, RLS 테스트
- Edge Functions: dispatch-deliveries(스케줄러·이메일), recipient-consent, delete-account, payment-webhook(골격)
- 이메일 로그인, 마이페이지(받아보기·보내기·받는 사람·기념일·발송 내역·탈퇴), 수신 동의 페이지
- 요금제 페이지(초기 검토값, 결제 비활성), /admin(대시보드·카드·회원·요금제·발송 관리)
- PWA(manifest, 서비스워커, 업데이트, 오프라인), SEO(사전 렌더링 236쪽, sitemap, robots, hreflang, JSON-LD), GA4(동의 기반)
- Netlify 설정, 문서 13종, 단위·E2E·DB 테스트
