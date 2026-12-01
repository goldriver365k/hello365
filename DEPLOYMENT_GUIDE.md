# DEPLOYMENT_GUIDE — Netlify

## 1. 연결 (대표자)
1. https://app.netlify.com → Add new site → Import from GitHub → `goldriver365k/hello365`
2. Branch: 테스트는 개발 브랜치, 운영은 `main` (검증된 코드만 병합)
3. Build command `npm run build`, Publish `dist` (이미 `netlify.toml`에 설정됨, Node 22)
4. Site configuration → Environment variables (공개 값만):
   `VITE_SITE_URL`, `VITE_SUPABASE_URL`, `VITE_SUPABASE_ANON_KEY`, `VITE_GA_MEASUREMENT_ID`, `VITE_KAKAO_JS_KEY`, `VITE_FACEBOOK_APP_ID`,
   `VITE_ADSENSE_CLIENT` + `VITE_ADSENSE_SLOT_*`(승인 후), `VITE_TELEGRAM_BOT_USERNAME`, `VITE_VAPID_PUBLIC_KEY`, `VITE_AUTH_GOOGLE/KAKAO/APPLE` (전체 목록 `.env.example`)
   - 테스트 사이트에서는 `VITE_SITE_URL`을 테스트 주소로 두면 canonical/sitemap이 테스트 주소로 생성됨
5. Deploy → 발급된 `https://<name>.netlify.app`에서 확인

## 2. 도메인
1. hellocard365.com 등록(가비아·Cloudflare·Namecheap 등) 🔒
2. Netlify → Domain management → Add domain → 안내된 DNS(Netlify DNS 또는 A/CNAME) 설정 → HTTPS 자동 발급
3. `VITE_SITE_URL=https://hellocard365.com`으로 재배포 → sitemap 제출(Google Search Console, 네이버 서치어드바이저, Bing Webmaster)

## 3. netlify.toml 내용
- `/` → Accept-Language가 한국어면 `/ko/`, 아니면 `/en/`
- 사전 렌더링 페이지(`/ko/good-morning/` 등) 우선, 나머지는 SPA fallback
- 보안 헤더(HSTS, nosniff, X-Frame-Options, Referrer-Policy), `/assets/*` 1년 캐시, `sw.js` no-cache, `/admin`·`/*/my/*` noindex + no-store

## 4. 운영 기능 활성화 순서 (테스트 환경 보호)
1. Supabase 연결 후 회원가입/로그인 확인
2. Resend 도메인 인증 → 관리자 테스트 계정으로 예약 → `DELIVERY_ENABLED=true` 1회 확인 → 결과 확인
3. 관리자 → 운영 설정에서 "무료 자동 수신/발송" ON → 자동 발송 탭 "대기 중 예약 모두 활성화"
4. Telegram·푸시: 키 설정 후 운영 설정 → 채널 공개
5. 광고: AdSense 승인 → 환경변수 → 운영 설정 "광고 표시" ON
6. 결제: 무료 서비스 단계에서는 연결하지 않음 (서버 차단)
7. 문제가 생기면 관리자 페이지 → 자동 발송 → "전체 발송 비상 중지"
