# SECURITY_GUIDE

## 비밀 정보
| 값 | 위치 | 브라우저 노출 |
|---|---|---|
| Supabase URL / anon key | Netlify `VITE_*` | 예 (공개용, RLS로 보호) |
| GA4 ID, Kakao JS key, FB App ID | Netlify `VITE_*` | 예 (공개용, 도메인 제한 설정) |
| service_role key | Supabase가 Edge Function에 자동 주입 | **절대 아니오** |
| RESEND_API_KEY, PAYMENT_WEBHOOK_SECRET, CRON_SECRET, TELEGRAM_BOT_TOKEN | `supabase secrets set` | **절대 아니오** |

`.env*`는 `.gitignore`. 커밋 전 확인: `git grep -nE "sk_live|re_[A-Za-z0-9]{16}|eyJhbGciOi"` → 결과 없어야 함.

## 구현된 보호
- **RLS 전 테이블 적용**, 본인 행만 접근, 관리자는 `is_admin()` (서버에서 role 확인). 관리자 비밀번호 없음(이메일 로그인 + DB role)
- 회원이 role/status·구독·동의 상태·`next_run_at`을 바꿀 수 없음 (트리거) — `supabase/tests/10_rls_test.sql`로 검증
- 구독 권한은 서명 검증된 결제 웹훅만 부여 (상수 시간 비교, 이벤트 멱등 저장)
- 수신자 동의: 추측 불가 UUID 토큰, 회원가입 없이 동의/거부, IP는 해시만 저장, 철회 즉시 예약 중지
- 자동 발송 안전장치: `DELIVERY_ENABLED`, 관리자 비상 중지, 채널 화이트리스트, 요금제별 수신자/월간 발송 한도, 재시도 최대 3회
- 스팸 방지: 동의자에게만 발송, 모든 이메일에 수신 중지 링크 + `List-Unsubscribe` 헤더, 인사 수신 동의 ≠ 광고 동의 (별도 관리)
- XSS: React 자동 이스케이프, `dangerouslySetInnerHTML` 미사용, 이메일 HTML은 `escapeHtml`, 사전 렌더링 HTML 이스케이프, 공유 링크 입력 200자 제한
- 크론 함수는 `CRON_SECRET` Bearer 필요, CORS는 `ALLOWED_ORIGIN`만
- 서비스워커: Supabase API 응답 캐시 안 함(NetworkOnly), `/admin` 내비게이션 fallback 제외
- 보안 헤더(netlify.toml), 관리자·회원 페이지 noindex
- GA4: 동의 후 로드, 화이트리스트 파라미터만 (이메일·이름·메시지 전송 불가)
- 탈퇴 시 auth 사용자 삭제 → 개인 데이터 CASCADE 삭제

## 운영 전 추가 필요 ⏳
- Supabase Auth 설정: CAPTCHA(hCaptcha/Turnstile) 활성화(가입 남용 방지), 이메일 발송 rate limit 확인
- Edge Function 요청 횟수 제한(동의 엔드포인트) — Supabase/Cloudflare 레벨 설정
- 개인정보처리방침·약관 법률 검토 (현재 초안 표시), 국외 이전 고지, 정보통신망법 광고성 정보 규정 검토
- 개인정보 접근 기록: 관리자 데이터 변경은 `admin_logs`에 기록되나 조회(SELECT) 기록은 미구현
- CSP 헤더 (Google Fonts/GA/Kakao 도메인 허용 목록 확정 후)
