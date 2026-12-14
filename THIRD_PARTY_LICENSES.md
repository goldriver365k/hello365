# THIRD_PARTY_LICENSES — HelloCard365

Checked 2026-12-01 (updated 2026-12-03). "Ships" = included in the website delivered to visitors. Commercial use is allowed for everything listed under "used".
Only selected files are bundled (no full asset libraries).

## Runtime libraries (ship)
| Package | Version | License | Use |
|---|---|---|---|
| react / react-dom | 18.3.1 | MIT | UI |
| react-router-dom | 7.18.7 | MIT | Routing |
| @supabase/supabase-js | 2.120.0 | MIT | Members, database |
| lucide-react | 1.85.0 | ISC | UI icons (navigation, buttons, email/SMS/share actions) — only the imported icons are bundled |
| konva / react-konva | 10.12.0 / 18.2.16 | MIT | Drag-and-drop card layout editor (lazy-loaded only when the detailed editor opens) |
| workbox-window (via vite-plugin-pwa) | 7.4.1 | MIT | PWA service worker |

## Images and icons (ship)
| Source | Version | License | What we use | Location |
|---|---|---|---|---|
| Microsoft Fluent Emoji — https://github.com/microsoft/fluentui-emoji | commit 1ffb34c (2026-08-24) | MIT | 43 selected **3D** emoji, resized to 160px WebP (~200 KB total), each also as a 96px copy (`<name>-96.webp`) that small icons load via srcset: sunrise, sun, sun-face, herb, smile, folded-hands, clover, heart, handshake, megaphone, hug, cake, confetti, moon, night, calendar, leaf, party, love-letter, dove, sparkles, bouquet, blossom, star, gift, coffee, red-envelope, full-moon, rose, books, christmas-tree, ewe, heart-ribbon, balloon, diya, palette, ribbon, kite, elephant, bow-arrow, mosque, sheaf-of-rice, classical-building | `public/emoji/` (license: `public/emoji/LICENSE-fluentui-emoji.txt`) |
| Simple Icons — https://github.com/simple-icons/simple-icons | 16.39.0 | CC0-1.0 (icon data) | SVG paths for KakaoTalk, WhatsApp, Facebook, Messenger, LINE, Telegram, X, Threads only | `src/components/BrandIcons.tsx` |
| Canva AI image generation (in the owner's Canva account) | generated 2026-12-02 | Canva Content License & AI Product Terms (commercial use permitted for generated outputs; owner to keep account terms) | Final card backgrounds (text-free, 1080px + 540px WebP). Each card's `license.source/note` in `src/data/cards.json` records it. All cards with final pictures. 43 theme backgrounds (2026-12-02) plus dedicated backgrounds for Get well, Family, Lunar New Year, Chuseok, Parents' Day and Teachers' Day (2026-12-03), plus 8 for Christmas (burgundy, window, wreath, gold) and New Year of the Red Goat 2027 (plum, babies, sunrise, pine), Valentine's Day (roses, ribbon) and Children's Day (balloons, meadow) (2026-12-03), plus 16 Christmas (`theme-xmas-*`) and 16 New Year (`theme-ny-*`) backgrounds so every Christmas and New Year card has its own picture (2026-12-04, files `public/cards/theme-*.webp`), plus 64 more for everyday greetings — 8 each for Good morning (`theme-gm2-*`), Good night (`theme-gn2-*`), Good day (`theme-gd2-*`), Weekday (`theme-wd-*`, one per day), Thanks (`theme-th-*`), Birthday (`theme-bd-*`), Cheer (`theme-ch-*`) and Comfort (`theme-cf-*`) (2026-12-04), plus 4 photo-style Christmas and New Year 2027 backgrounds (`photo-xmas-*`, `photo-ny-*`) and 4 invitation backgrounds for Wedding (`photo-wedding-*`) and First birthday (`photo-dol-*`) (2026-12-04), plus 146 more so every greeting kind shows at least 10 different pictures — Health, Happiness, Luck, Love, Friendship, Celebrate, Evening, Seasons, Season greetings, Get well, Family, Lunar New Year, Chuseok, Parents' Day, Teachers' Day, Valentine's Day, Children's Day, Wedding and First birthday (`theme-<kind>2-*`, 2026-12-05) | `public/cards/` |
| Pretendard Variable — https://github.com/orioncactus/pretendard (npm `pretendard`) | 1.3.9 | SIL OFL 1.1 | Site UI text for Korean and English (dynamic subsets: 92 woff2 files, a page downloads only the pieces it uses; cached on first use, not pre-downloaded). Not used for card images or for ja/zh/es/vi, whose letters it does not fully cover | bundled from `node_modules/pretendard/dist/web/variable/` (license in the CSS header and `node_modules/pretendard/LICENSE`) |
| Google Fonts: Noto Sans KR, Noto Serif KR, Gowun Dodum, Nanum Pen Script, Jua; Noto Sans JP / Noto Serif JP (ja), Noto Sans SC / Noto Serif SC (zh), Noto Sans / Noto Serif (es, vi, pt, fr, id), Noto Sans Thai / Noto Serif Thai (th) | — | SIL OFL 1.1 | Site and card text (language fonts load only on that language's pages) | loaded from fonts.googleapis.com |

**Trademarks:** KakaoTalk, WhatsApp, Facebook, Messenger, LINE and Telegram logos are trademarks of their owners. CC0 covers the SVG drawings, not the trademarks. We use each logo only to point to that service's official share function, unmodified, in the official color (Kakao share button guide: #FEE500 background with a black symbol; Meta brand resources for WhatsApp/Facebook/Messenger; Telegram #26A5E4; LINE brand guidelines #06C755), with the service name written under it. We do not imply endorsement. Email, SMS and the other generic actions use Lucide icons, not brand logos.

## Development tools (do not ship)
| Package / repo | Version | License | Use |
|---|---|---|---|
| vite, vitest, typescript, tailwindcss | 6.4.6 / 5.1.2 / 5.6.3 / 3.4.15 | MIT / MIT / Apache-2.0 / MIT | Build and test |
| @playwright/test | 1.63.0 | Apache-2.0 | Browser tests |
| @axe-core/playwright (axe-core) | 4.14.1 | MPL-2.0 | Accessibility tests (test-only; not modified or distributed) |
| Claude Code skill: **frontend-design** — https://github.com/anthropics/skills | commit e4bb5d9 (2026-11-16) | Apache-2.0 | Design guidance for the AI developer | `.claude/skills/frontend-design/` (LICENSE.txt kept) |
| Claude Code skill: **ui-ux-pro-max** — https://github.com/nextlevelbuilder/ui-ux-pro-max-skill | commit b9f48bb (2026-12-01) | MIT | Design/UX/accessibility guidance + local search data (tests folder removed) | `.claude/skills/ui-ux-pro-max/` (LICENSE kept) |

## Reviewed and not installed
| Project | License | Why not |
|---|---|---|
| Taste Skill (Leonxlnx/taste-skill) | MIT | 40 MB, and it auto-registers a Stop hook that runs Node scripts at the end of every session; targets photo-led corporate sites — poor fit, unnecessary risk |
| shadcn/ui | MIT | Copies Radix-based components and a CSS-variable theme system; our senior-specific Tailwind components already cover the needs. Its patterns (focus rings, accessible states) were applied instead |
| Swiper | MIT | Native CSS scroll-snap rails do finger swiping with no extra 40 KB+ JS, and work with screen readers and keyboards |
| Motion (motion.dev) | MIT | Used until 2026-12-05, then removed for page speed (~35 KB gzipped in the first download). Its ideas stay: two small CSS entrance/page-fade transitions (`tailwind.config.js` keyframes, `.page-in`) that respect reduced motion |
| Magic UI (magicui.design) | MIT | Copy-paste animated components (shimmer/shine borders, marquees, particles, blur-fade). Reviewed 2026-12-05: decorative motion that conflicts with the "no unnecessary animation" and senior-readability rules, so none copied |
| React Bits (reactbits.dev) | MIT + Commons Clause | Text/background animation components. Not used: decorative motion only, and the Commons Clause adds terms we do not need |
| lottie-web / Noto Emoji Animation | MIT / Noto Animated Emoji: CC BY 4.0 | Code-drawn canvas effects cover the requested animations (rising sun, swaying flowers, twinkling stars, hearts, clovers, confetti, golden sparkles) without a 250 KB player or attribution-bound JSON files; mixing the Noto style with Fluent 3D would also break visual consistency |
| Fabric.js | MIT | Konva chosen (one library only): smaller, first-class React binding, good touch dragging |
| Noto Emoji (static) | OFL 1.1 / Apache-2.0 | Fluent 3D chosen as the single emoji style (no style mixing) |
| SVG-Edit (SVG-Edit/svgedit) | MIT | A browser drawing app, not website code. The logo is a small hand-written SVG (`public/favicon.svg`, `public/brand/logo.svg`) and is edited directly |
| Penpot (penpot/penpot) | MPL-2.0 | A self-hosted design tool (server app), not website code. Useful later for the owner to keep logo/color/type references; nothing to install in this repository |
| RealFaviconGenerator | — (web service; its libraries are MIT) | Its current recommended favicon set was followed (`favicon.ico` 16/32/48, 96px PNG, SVG, 180px Apple icon, 192/512 + maskable). Files are rendered from our own logo by `scripts/render-icons.mjs`, so no extra dependency or upload of the logo to an outside service |

## Security notes
- All npm packages pinned to exact versions; `npm audit --omit=dev`: 0 vulnerabilities (2026-12-01).
- Skill files were read before installing: no network calls in the ui-ux-pro-max scripts (subprocess only in its removed tests), no hooks, no credential access.
- No third-party script is loaded at runtime except Google Fonts, and (only when configured and consented) Google Analytics, Google AdSense and the Kakao share SDK.

## Brand logo

| Montserrat (Bold, subset of the letters in "hellocard365.com") — https://github.com/JulietaUla/Montserrat via @fontsource/montserrat 5.3.0 | SIL Open Font License 1.1 | Logo wordmark | `public/fonts/montserrat-logo-700.woff2` |

The HelloCard365 logo (infinity loop with rising cards, `public/favicon.svg`, `public/brand/logo.svg`, `src/components/Logo.tsx`) was provided by the site owner on 2026-12-03. The gold mark is cut out of the owner's artwork (`public/brand/mark.webp`/`.png`); the wordmark uses Montserrat Bold. All rights to the logo belong to the owner.

- **Sign-in buttons:** the Google "G" mark and the Naver "N" mark on the login page (`src/pages/LoginPage.tsx`) are trademarks of Google LLC and NAVER Corp. They are used unmodified only on the official "Continue with Google / Naver" buttons, following each company's sign-in button guidelines.
