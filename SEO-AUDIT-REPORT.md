# HelloCard365 Google SEO 전수검사 보고서

점검일 2026년 12월 9일 KST · 기준 커밋 `48d54d3` · 검토 브랜치 `seo/search-and-image-audit`

## 변경 전 상태와 수정 사항

| 중요도 | 항목 | 상태 | 확인 및 조치 |
| --- | --- | --- | --- |
| 높음 | 이미지 검색 | 수정 완료 | 카드 상세 5,940개는 초기 HTML에 카드 이미지가 없었다. 실제 WebP 원본, 기존 540px 썸네일, 현지 카드명과 카테고리를 사용한 ALT, 크기·반응형 속성, 카드 문구를 HTML에 넣었다. 393개 원본과 공유 이미지의 경로 및 파일명을 유지했다. |
| 높음 | 검색 제목·설명 | 수정 완료 | 언어별로 같은 제목 462건과 같은 설명 78건이 있었다. 중복 카드에는 실제 인사말의 짧은 구절이나 카드·카테고리 이름을 덧붙였다. SPA 진입과 정적 HTML이 같은 생성 로직을 사용한다. |
| 높음 | 비공개 화면의 색인 | 수정 완료 | 운영 로그인 응답에 초기 HTML `noindex`가 없었다. 공용 앱 셸에 `noindex`를 넣고 공개 정적 HTML을 만들 때 제거한다. 크롤러가 제외 지시를 읽을 수 있도록 robots.txt 차단을 정리했고 관리자 HTTP 헤더와 기존 인증을 유지했다. |
| 높음 | 서버 접근 및 오류 | 정상 | 운영 HTTP와 www 주소가 HTTPS 대표 호스트로 이동했다. 대표 URL은 200, 잘못된 URL은 404, 카드 WebP는 200이었다. 미리보기에서도 12개 언어 홈·감사 카드·카드 상세·대표 이미지가 200, 없는 주소가 404였다. Googlebot 문자열을 사용한 표본 요청과 실제 Googlebot 로그는 별도다. |
| 높음 | 언어 선택과 대표 주소 | 수정 완료 | Netlify의 루트 전용 브라우저 언어 조건을 정리해 `/`가 `x-default`인 `/en/`으로 이동한다. 직접 접속 가능한 12개 언어 주소와 언어 선택 메뉴를 유지했다. 한국어 요청 헤더로 미리보기에서 확인했다. |
| 높음 | 사이트맵 | 수정 완료 | 하나의 기존 `/sitemap.xml`을 유지한다. 카드 이미지 확장과 XML의 `x-default`를 추가하고, 수정일 근거가 없는 모든 URL에 빌드 날짜를 넣던 `lastmod`를 제거했다. 빌드 시 자동 생성한다. |
| 중간 | 내부 링크 | 수정 완료 | JavaScript 실행 전에도 읽을 수 있는 정적 카드 변형·관련 카드·정보 페이지 링크를 추가했다. 기존 앱 탐색과 카드 선택 방식은 유지했다. |
| 중간 | 구조화 데이터·공유 | 수정 완료 | 기존 `WebSite`, `CollectionPage`, `CreativeWork`를 유지하면서 실제 `Organization` 연결, 카드의 `ImageObject` 및 `BreadcrumbList`를 추가했다. Twitter 제목·설명·이미지를 채우고 편집 카드 링크의 Twitter와 Open Graph 설명이 일치하도록 했다. |
| 중간 | 모바일 성능 | 추가 개선 필요 | 아래 Lighthouse 표에서 모바일 90점과 LCP 2.5초 목표 달성 여부를 구분했다. 실사용 INP 및 CWV는 현장 데이터 확인이 필요하다. |
| 중간 | 콘텐츠·권리 | 관리자 확인 필요 | 원본 카탈로그·기존 사용권 표기 및 시즌 URL, 안내·연락처·약관·개인정보 화면을 유지했다. 원본별 권리 증빙, 법률 문서 번역 승인, 언어별 문구의 원어민 검수 및 국가별 검색 수요는 별도 확인이 필요하다. |

## 언어 및 공개 URL

| 언어 | 접두 경로 | HTML lang | URL 수 |
| --- | --- | --- | ---: |
| 한국어 | `/ko/` | `ko` | 538 |
| 영어 | `/en/` | `en` | 538 |
| 일본어 | `/ja/` | `ja` | 538 |
| 중국어 간체 | `/zh/` | `zh-Hans` | 538 |
| 대만 번체 | `/tw/` | `zh-Hant-TW` | 538 |
| 스페인어 | `/es/` | `es` | 538 |
| 베트남어 | `/vi/` | `vi` | 538 |
| 포르투갈어 | `/pt/` | `pt` | 538 |
| 인도네시아어 | `/id/` | `id` | 538 |
| 프랑스어 | `/fr/` | `fr` | 538 |
| 태국어 | `/th/` | `th` | 538 |
| 힌디어 | `/hi/` | `hi` | 538 |

언어별 홈·정보 페이지 7개, 카테고리 36개, 카드 495개로 총 6,456개다. HTML에서 기존 자기 참조 canonical과 언어 간 상호 참조를 유지한다. 법률 문서의 기존 영어 대체 표시(예를 들어 일부 힌디어 문서)는 유지했다.

## 전수 검사 전후

| 검사 | 변경 전 | 변경 후 |
| --- | ---: | ---: |
| 정적 HTML 및 사이트맵 공개 URL | 6,456 | 6,456 |
| HTML 언어·canonical·hreflang 불일치 | 0 | 0 |
| 사이트맵 `x-default` 누락 | 6,456 | 0 |
| 빌드 날짜를 수정일로 기록한 URL | 6,456 | 0 |
| 같은 언어에서 제목 / 설명 중복 | 462 / 78 | 0 / 0 |
| 카드 상세 HTML 이미지·ALT·크기 포함 | 0 | 5,940 |
| 사이트맵 이미지 항목 | 0 | 5,940 |
| Twitter 이미지 누락 | 516 | 0 |

수정 후 검색 대상 전체에서 정적 HTML로 도달하는 내부 링크를 확인했다. 6,456개 내부 링크 대상 및 1,180개 검사 대상 이미지 파일에 누락이 없었다. 이미지 1,180개는 393개 원본, 393개 썸네일, 393개 카드 공유 이미지와 기본 공유 이미지 1개를 뜻한다. 원본 및 썸네일의 실제 크기를 각각 1080×1080과 540×540으로 확인했다.

## Lighthouse 전후 측정

로컬 정적 서버에서 같은 두 경로를 모바일·데스크톱으로 측정했다. 수정 후 두 번의 측정 범위를 표시한다. 네 조합의 SEO·접근성·권장사항 점수는 전후 모두 100이었다.

| 환경 및 경로 | 성능 전 → 후 | LCP 전 → 후 | CLS 전 → 후 |
| --- | --- | --- | --- |
| 모바일 `/fr/thanks/` | 54 → 60–63 | 6.38초 → 3.24–3.31초 | 0.066 → 0–0.066 |
| 모바일 `/en/card/good-morning-003/` | 93 → 69–94 | 2.26초 → 2.56–2.98초 | 0.066 → 0–0.066 |
| 데스크톱 `/fr/thanks/` | 99 → 99 | 0.50초 → 0.40–0.49초 | 0.064 → 0.064 |
| 데스크톱 `/en/card/good-morning-003/` | 98 → 96–97 | 0.49초 → 0.54–0.62초 | 0.095 → 0.095–0.117 |

프랑스어 감사 카드 목록의 모바일 LCP는 단축됐지만 목표에 미달했다. 영어 카드 상세의 모바일 성능 점수는 반복 측정에서 편차가 있었고 LCP는 두 측정 모두 기준보다 느렸다. 데스크톱 카드 상세의 수정 후 측정 한 번에서 CLS가 0.1을 넘었다. 운영 적용 전 추가 반복 측정이 필요한 항목이다. Lighthouse 실험실 수치와 실사용 CWV는 구분한다.

Google PageSpeed Insights API 요청은 운영 프랑스어 감사 카드에서 모바일과 데스크톱 모두 HTTP 429를 반환했다. API 기반 점수와 CrUX의 실사용 LCP·INP·CLS는 검증 불가다.

## 구조화 데이터 및 기능 검증

- Schema Markup Validator에서 미리보기 영어 카드의 `BreadcrumbList`, `CreativeWork`를 검사했다. 오류 0개, 경고 0개였다.
- Google Rich Results Test가 같은 카드에서 유효한 탐색경로 항목 1개를 감지했다. URL 검사 자체는 크롤링 실패 상태였으며 미리보기 응답에는 Netlify가 `X-Robots-Tag: noindex`를 붙인다. 운영 색인과 리치 결과 노출을 이 결과로 판정하지 않았다. [Google 테스트의 탐색경로 항목](https://search.google.com/test/rich-results/result/r%2Fbreadcrumbs?id=6K07yFq9gAtA4JGl-2uFBw)
- 로컬 Windows에서 `npm run build`가 TypeScript·Vite·정적 생성 전체를 완료했다. 단위 테스트 50개가 통과했다. Netlify 검토용 환경에서도 빌드가 게시됐다.
- JavaScript를 끈 Chromium 360px 및 1440px에서 공개 카드의 이미지, ALT, 본문과 가로 넘침을 확인했다. Playwright 개별 결과는 통과 172건, 설정상 건너뜀 14건이었다. 마지막 개별 결과 이후 Windows 테스트 서버 종료가 지연되어 실행기를 종료했다.
- 운영 회원 계정·정기 발송 및 실제 SNS 전송은 검증 불가다. 자동 테스트는 카드 선택·편집·다운로드, 공유 대상 및 미리보기, PWA, 메뉴와 언어, 동의 전후 GTM 및 광고 미노출을 검증한다. DB 검사에는 로컬 `psql`이 필요하다.
- 이전 요청의 프랑스어 감사 카드 화면 제목 수정은 로컬 작업본에 남아 있으며 이 SEO PR에는 포함하지 않았다. Lighthouse의 로컬 전후 측정에는 동일하게 적용됐고, 미리보기의 HTTP·구조화 데이터 검증은 실제 PR 빌드를 대상으로 했다.

## 관리자 확인 항목

- Search Console 사이트맵 화면에서 기존 `https://hellocard365.com/sitemap.xml` ‘성공’, 최종 읽음 2026년 12월 8일, 발견 6,456개를 직접 확인했다. 이 수치는 색인 완료 수가 아니다. 운영 반영 후 대표 언어별 URL 검사와 이미지 검색 노출을 확인해야 한다.
- 기존 GTM·GA4 설정과 동의, 광고 및 소유권 인증 관련 코드는 유지했다. 코드상 `virtual_page_view`, `save_image`, `share_click`과 공유 채널 확인이 가능하다. 카드 상세 조회는 앱 집계 호출도 있으며 별도의 GA4 카드 선택 이벤트와 운영 컨테이너 매핑은 확인이 필요하다. GA4 실시간·국가별·언어별 보고서, 유입 채널 및 운영 태그 중복은 관리자 확인이 필요하다.
- 검색 유입과 이미지 노출, 시즌별·국가별 수요, 모바일 CWV는 실적이 쌓인 후 비교한다. 개별 카드의 사진 소재를 더 구체적으로 설명하려면 실제 그림과 일치하는 언어별 원본 설명 데이터를 검수해 확장할 수 있다.

## 변경 파일과 참고 자료

- `index.html`, `netlify.toml` — 검색 제외 기본값과 루트 이동
- `scripts/prerender.mjs` — 정적 이미지·관련 링크·공유 메타·구조화 데이터·사이트맵 및 Windows 경로
- `src/lib/cardSeo.ts`, `src/lib/head.ts`, `src/pages/CardPage.tsx`, `src/lib/cardPreview.ts` — 카드 메타데이터 및 공유 일치
- `tests/e2e/seo-pwa.spec.ts` — 이미지·사이트맵·제외 지시 회귀 검사

[검토용 PR](https://github.com/goldriver365k/hello365/pull/1) · [Google HTML 이미지 가이드](https://developers.google.com/search/docs/appearance/google-images) · [이미지 사이트맵](https://developers.google.com/search/docs/crawling-indexing/sitemaps/image-sitemaps) · [현지화된 페이지](https://developers.google.com/search/docs/specialty/international/localized-versions) · [noindex](https://developers.google.com/search/docs/crawling-indexing/block-indexing) · [사이트맵 생성](https://developers.google.com/search/docs/crawling-indexing/sitemaps/build-sitemap) · [탐색경로](https://developers.google.com/search/docs/appearance/structured-data/breadcrumb)
