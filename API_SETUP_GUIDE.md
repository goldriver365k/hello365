# API_SETUP_GUIDE — 대표자가 직접 해야 할 외부 설정

> 키는 절대 채팅·GitHub에 붙여 넣지 마세요. 아래 지정 위치(Netlify 환경변수 / Supabase secrets)에만 입력합니다.

## 1. Supabase (회원·DB·자동 발송) — 필수
1. https://supabase.com 에서 프로젝트 생성 (리전: Northeast Asia (Seoul) 권장)
2. Settings → API: `Project URL`, `anon public key` → **Netlify 환경변수** `VITE_SUPABASE_URL`, `VITE_SUPABASE_ANON_KEY`
3. `service_role key`는 어디에도 복사하지 않음 (Edge Functions에 자동 주입)
4. Authentication → URL Configuration: Site URL `https://hellocard365.com`, Redirect URLs에 Netlify 테스트 주소 추가
5. Authentication → Emails: 운영 전 자체 SMTP(Resend SMTP) 설정 권장 (기본 메일은 발송량 제한)
6. DB 적용·관리자 지정: `DATABASE_GUIDE.md`
7. Edge Functions 배포:
```bash
supabase functions deploy dispatch-deliveries recipient-consent delete-account telegram-webhook payment-webhook
```
```bash
supabase secrets set SITE_URL=https://hellocard365.com ALLOWED_ORIGIN=https://hellocard365.com CRON_SECRET=<임의의 긴 문자열> DELIVERY_ENABLED=false
```

## 2. Resend (이메일 자동 발송) — MVP 필수
1. https://resend.com 가입 → Domains에 `hellocard365.com` 추가
2. 안내되는 DNS 레코드(SPF `TXT`, DKIM `CNAME/TXT`) 등록, DMARC `_dmarc TXT "v=DMARC1; p=none; rua=mailto:goldriver365@gmail.com"` 추가
3. API Key 생성 →
```bash
supabase secrets set RESEND_API_KEY=<키> EMAIL_FROM="HelloCard365 <cards@hellocard365.com>"
```
4. 관리자 페이지 → 인사카드 관리 → "전체 완성 이미지 업로드" (서버 발송 이미지 준비)
5. 테스트 후 `DELIVERY_ENABLED=true`

## 3. Google Analytics 4 — 선택
GA4 속성 생성 → 측정 ID(G-XXXX) → Netlify `VITE_GA_MEASUREMENT_ID`. 방문자가 쿠키 동의한 경우에만 수집됩니다.

## 4. Kakao (카카오톡 공식 공유) — 권장
1. https://developers.kakao.com 앱 생성 → 플랫폼 Web에 `https://hellocard365.com` 및 테스트 도메인 등록
2. JavaScript 키 → Netlify `VITE_KAKAO_JS_KEY`
3. 카카오 로그인/알림톡(자동 발송)은 별도 비즈니스 심사 필요 — 현재 비활성

## 5. Facebook Messenger 공유 — 선택
Meta for Developers 앱 생성 → App ID → `VITE_FACEBOOK_APP_ID` (PC에서 Send Dialog 사용)

## 6. Google AdSense (광고 수익) — 초기 수익 모델
1. 운영 도메인(hellocard365.com) 연결 후 https://adsense.google.com 가입 → 사이트 추가 → 승인 대기(정책 페이지·콘텐츠 필요, 보통 수일~수주)
2. 승인 후 게시자 ID(`ca-pub-…`) → Netlify `VITE_ADSENSE_CLIENT`
3. 광고 단위(디스플레이, 반응형) 생성 → 단위 ID를 위치별로 Netlify에 입력:
   `VITE_ADSENSE_SLOT_HOME_MID`, `VITE_ADSENSE_SLOT_CATEGORY_BELOW`, `VITE_ADSENSE_SLOT_LIST_MID`, `VITE_ADSENSE_SLOT_CARD_BOTTOM`, `VITE_ADSENSE_SLOT_FOOTER` (PC 측면은 예약)
4. 재배포하면 `ads.txt`가 자동 생성됨 → 관리자 → 운영 설정 → "광고 표시" ON
5. EEA·영국·스위스 방문자: AdSense → 개인정보 보호 및 메시지에서 Google 인증 CMP(동의 메시지) 활성화 필요
6. 수익은 AdSense 보고서 금액을 관리자 → 광고·수익에 입력(실제 금액만)

## 7. Telegram (자동 발송 1차 채널)
1. Telegram에서 @BotFather → `/newbot` → 이름 `HelloCard365`, 사용자명 예: `HelloCard365Bot` → 토큰 발급
2. 비밀 값 저장:
```bash
supabase secrets set TELEGRAM_BOT_TOKEN=<토큰> TELEGRAM_WEBHOOK_SECRET=<임의의 긴 문자열>
```
```bash
supabase functions deploy telegram-webhook
```
3. 웹훅 등록 (브라우저 주소창에 1회, 값 치환): `https://api.telegram.org/bot<토큰>/setWebhook?url=https://<PROJECT_REF>.supabase.co/functions/v1/telegram-webhook&secret_token=<TELEGRAM_WEBHOOK_SECRET>`
4. Netlify `VITE_TELEGRAM_BOT_USERNAME=HelloCard365Bot` → 관리자 → 운영 설정 → 채널 공개에서 telegram ON
5. 비용: Telegram Bot API 무료 (초당 약 30건 제한)

## 8. 웹 푸시 (자동 발송 1차 채널)
1. VAPID 키 생성 (로컬 PC에서 1회):
```bash
npx web-push generate-vapid-keys
```
2. 공개 키 → Netlify `VITE_VAPID_PUBLIC_KEY`, 비공개 키 → Supabase secrets:
```bash
supabase secrets set VAPID_PUBLIC_KEY=<공개키> VAPID_PRIVATE_KEY=<비공개키> VAPID_SUBJECT=mailto:goldriver365@gmail.com
```
3. 관리자 → 운영 설정 → 채널 공개에서 push ON. 아이폰은 iOS 16.4+에서 홈 화면에 추가한 경우만 지원. 비용 무료.

## 9. 결제 — 초기 비활성 (설정하지 마세요)
무료 서비스 단계에서는 결제를 연결하지 않습니다. 서버에서도 차단되어 있습니다(`features.payments=false`, DB 트리거, 웹훅 503). 향후 유료 서비스 별도 지시 시 결제사를 선정합니다.

## 10. 2차 채널 (승인 전 비활성)
| 채널 | 필요한 것 |
|---|---|
| 카카오 알림톡 | 카카오 비즈니스 채널 + 딜러사 계약 + 템플릿 심사 (정기 인사 허용 여부 확인) |
| WhatsApp | Meta Business 인증 + WhatsApp Business Platform + 마케팅 템플릿 비용 |
| SMS/MMS | 발신번호 등록 + 문자 사업자 계약 |

## 11. Netlify · 도메인 — `DEPLOYMENT_GUIDE.md` 참조
