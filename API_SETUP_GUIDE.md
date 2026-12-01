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
supabase functions deploy dispatch-deliveries recipient-consent delete-account payment-webhook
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

## 6. 결제 — 🔒 결정 필요
후보: 국내 정기결제(토스페이먼츠 빌링, PortOne), 해외(Stripe — 국내 사업자 직접 가입 제한 확인 필요, Paddle 등 MoR). 결정 후:
```bash
supabase secrets set PAYMENT_PROVIDER=<name> PAYMENT_WEBHOOK_SECRET=<서명 비밀>
```
그리고 `supabase/functions/payment-webhook/index.ts`의 `verifySignature`/`normalize`를 해당 사의 공식 방식으로 교체.

## 7. 추후 채널 (승인 전 비활성)
| 채널 | 필요한 것 |
|---|---|
| Telegram | @BotFather로 봇 생성 → `TELEGRAM_BOT_TOKEN` (연결 플로우 개발 필요) |
| 웹 푸시 | VAPID 키 쌍 생성 (구현 필요) |
| 카카오 알림톡 | 카카오 비즈니스 채널 + 딜러사 계약 + 템플릿 심사 (정기 인사 허용 여부 확인) |
| WhatsApp | Meta Business 인증 + WhatsApp Business Platform + 마케팅 템플릿 비용 |
| SMS/MMS | 발신번호 등록 + 문자 사업자 계약 |

## 8. Netlify · 도메인 — `DEPLOYMENT_GUIDE.md` 참조
