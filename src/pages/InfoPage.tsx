import { useI18n } from '../i18n/I18nProvider';
import { useHead } from '../lib/head';
import type { Lang } from '../lib/types';
import { NotFoundPage } from './NotFoundPage';
import { DOCS_EXTRA, DRAFT_NOTE_EXTRA, LEGAL_FALLBACK_NOTE } from './infoDocsI18n';
import { DOCS_EXTRA2 } from './infoDocsI18n2';
import { DOCS_EXTRA3, DRAFT_NOTE3, LEGAL_FALLBACK_NOTE3 } from './infoDocsI18n3';
import { LEGAL_DOCS } from './legalDocsI18n';

const CONTACT = 'goldriver365@gmail.com';
type Doc = { title: string; description: string; sections: [string, string[]][]; draft?: boolean };

const DRAFT_NOTE: Record<Lang, string> = {
  ...DRAFT_NOTE_EXTRA,
  ...DRAFT_NOTE3,
  ko: '※ 본 문서는 서비스 출시 전 초안입니다. 자동 발송 기능 운영 전 법률 검토 후 확정됩니다.',
  en: '※ This is a pre-launch draft. It will be finalized after legal review before automated delivery goes live.',
};

// ko/en originals here; the other 8 languages come from infoDocsI18n(2) and legalDocsI18n. A missing language falls back to English with a notice.
export const DOCS: Record<string, Partial<Record<Lang, Doc>>> = {
  about: {
    ko: { title: '서비스 소개', description: 'HelloCard365(매일인사365)는 가족·친구에게 매일 따뜻한 인사를 전하는 글로벌 인사카드 서비스입니다.', sections: [
      ['HelloCard365는', ['매일 전하는 작은 인사, 커지는 행복. HelloCard365(매일인사365)는 누구나 쉽게 아름다운 인사카드를 골라 카카오톡, WhatsApp, 문자 등으로 보낼 수 있는 서비스입니다.', '큰 글씨와 단순한 화면으로 어르신들도 쉽게 이용할 수 있도록 만들었습니다.']],
      ['누구나 무료', ['HelloCard365의 모든 서비스는 무료입니다. 회원가입을 해도 이용 요금이나 결제 정보를 요구하지 않습니다.', '홈페이지 광고 수익으로 운영하며, 광고는 인사카드 이미지에 넣지 않고 공유·저장을 막지 않습니다.']],
      ['회원가입 없이 이용', ['오늘의 인사카드, 전체 인사카드 보기, 인사말 수정, 이미지 저장, 카카오톡·SNS·이메일로 보내기, 즐겨찾기(이 기기에 저장).']],
      ['무료 회원가입 후 이용', ['매일 받아보기(원하는 시간에 매일 새 인사카드), 매일 보내기(동의한 가족·친구에게 자동 발송), 받는 사람·생일·기념일 관리, 발송 내역, 계정에 즐겨찾기 저장.', '자동 발송은 정식 연결이 끝난 채널부터 순서대로 시작합니다.']],
    ] },
    en: { title: 'About HelloCard365', description: 'HelloCard365 is a global greeting card service for sending warm wishes to family and friends every day.', sections: [
      ['What is HelloCard365?', ['Share a little happiness, every day. HelloCard365 lets anyone pick a beautiful greeting card and send it via WhatsApp, Facebook, Telegram, text message and more.', 'Large text and a simple layout make it easy for everyone, including seniors.']],
      ['Free for everyone', ['Every HelloCard365 service is free. Signing up never asks for payment details.', 'The site is supported by ads. Ads are never placed in card images and never block sharing or saving.']],
      ['No sign-up needed', ['Today\'s card, all cards, editing, saving images, sharing via WhatsApp, Facebook, email and more, and favorites on this device.']],
      ['Free account', ['Receive daily greetings at your chosen time, send daily greetings to people who agreed, manage recipients and special dates, delivery history and account favorites.', 'Automatic delivery starts channel by channel once each official connection is ready.']],
    ] },
  },
  guide: {
    ko: { title: '이용안내', description: 'HelloCard365 인사카드 보내는 방법과 홈 화면 추가 방법 안내.', sections: [
      ['인사카드 보내는 방법', ['1. 원하는 인사 종류를 누르세요.', '2. 마음에 드는 카드를 누르세요.', '3. 카카오톡, 문자 등 보낼 방법을 누르세요.', '4. 열린 앱에서 받는 사람을 고르고 전송하세요.']],
      ['글자 바꾸기', ['카드 아래 "글자 바꾸기" 버튼을 누르면 인사말, 이름, 글자 크기와 색을 바꿀 수 있습니다.']],
      ['이미지 저장', ['"이미지 저장"을 누르면 사진으로 저장됩니다. 아이폰은 이미지를 길게 눌러 "사진 앱에 저장"을 선택하세요.']],
      ['홈 화면에 추가하기 (선택)', ['갤럭시(삼성 인터넷·크롬): 메뉴(⋮ 또는 ≡) → "홈 화면에 추가"', '아이폰(사파리): 공유 버튼(□↑) → "홈 화면에 추가"', '설치하지 않아도 그대로 이용할 수 있어요.']],
      ['매일 받아보기 · 매일 보내기 (무료 회원)', ['무료 회원가입 후 마이페이지에서 인사 종류 → 받을(보낼) 방법 → 시간 → 요일을 고르고 저장하세요.', '다른 분께 보낼 때는 받는 분이 동의 링크에서 "동의"를 눌러야 발송됩니다. 받는 분은 언제든지 수신을 거부할 수 있습니다.', '무료 이용 한도: 본인 받아보기 하루 1회, 받는 사람 최대 3명(1명당 하루 1회), 기념일 최대 10건. 운영 상황에 따라 바뀔 수 있으며 바뀌기 전에 안내합니다.']],
      ['카카오톡으로 이미지가 안 보내질 때', ['"이미지 저장" 후 카카오톡 대화방에서 사진으로 첨부하시거나, "다른 앱으로"를 눌러 카카오톡을 선택해 주세요.']],
    ] },
    en: { title: 'How it works', description: 'How to send a HelloCard365 greeting card and add the app to your home screen.', sections: [
      ['Sending a card', ['1. Tap a greeting type.', '2. Tap the card you like.', '3. Tap how you want to send it (WhatsApp, text, …).', '4. Choose the person in that app and send.']],
      ['Changing the text', ['Tap "Change the text" under the card to edit the message, names, text size and color.']],
      ['Saving the image', ['Tap "Save image". On iPhone, press and hold the image and choose "Save to Photos".']],
      ['Add to Home Screen (optional)', ['Android: menu (⋮) → "Add to Home screen"', 'iPhone (Safari): Share (□↑) → "Add to Home Screen"', 'Installing is optional.']],
      ['Daily greetings (free account)', ['After signing up, open My Page, choose greeting types, how to receive or send, time and days, then save.', 'Cards to other people are sent only after they tap "Agree" on the consent link. They can unsubscribe anytime.', 'Free limits: one daily card for yourself, up to 3 recipients (once a day each) and 10 special dates. Limits may change with notice.']],
    ] },
  },
  privacy: {
    ko: { title: '개인정보처리방침', description: 'HelloCard365 개인정보처리방침', draft: true, sections: [
      ['1. 수집하는 개인정보', ['비회원: 개인정보를 수집하지 않습니다. 즐겨찾기·언어 설정은 이용자 기기(LocalStorage)에만 저장됩니다.', '회원: 이메일 주소, 이름 또는 닉네임, 이용 언어, 국가, 시간대, 약관 동의 기록.', '자동 발송 이용 시: 회원이 등록한 받는 사람의 이름, 이메일 등 연락 채널, 생일·기념일(선택), 수신 동의 기록.']],
      ['2. 이용 목적', ['회원 식별, 인사카드 자동 발송, 수신 설정 관리, 고객 문의 응대, 서비스 개선을 위한 통계(개인 식별 정보 제외).']],
      ['3. 보관 기간', ['회원 탈퇴 시 지체 없이 삭제합니다. 단, 관계 법령에 따라 보관이 필요한 기록은 해당 기간 동안 보관합니다.', '발송 기록은 최근 일정 기간(기본 90일)만 보관합니다.']],
      ['4. 받는 사람 정보', ['받는 사람 정보는 인사카드 발송 목적 외에 사용하지 않으며, 받는 사람이 동의한 경우에만 자동 발송합니다. 받는 사람은 언제든지 수신을 거부할 수 있습니다.', '인사카드 수신 동의와 광고성 정보 수신 동의는 별도로 관리합니다.']],
      ['5. 처리 위탁 및 국외 이전', ['클라우드 데이터베이스(Supabase), 이메일 발송(Resend 등), 웹 호스팅(Netlify), Telegram 봇·웹 푸시(연결한 경우), 방문 통계(Google Analytics·네이버 애널리틱스, 동의 시), 광고(Google AdSense, 동의 시)를 이용합니다. 실제 위탁사와 이전 국가는 서비스 운영 전 확정하여 고지합니다.']],
      ['5-1. 광고 및 쿠키', ['서비스를 무료로 운영하기 위해 광고를 표시할 수 있습니다. 분석·광고 쿠키는 이용자가 동의한 경우에만 사용하며, 거부해도 모든 기능을 이용할 수 있습니다.', '회원 이메일, 받는 사람 정보, 인사말 내용은 광고·분석 서비스에 제공하지 않습니다.']],
      ['6. 이용자의 권리', ['마이페이지에서 개인정보 조회·수정·삭제(회원 탈퇴)를 할 수 있습니다.']],
      ['7. 문의', [`개인정보 관련 문의: ${CONTACT}`]],
    ] },
    en: { title: 'Privacy Policy', description: 'HelloCard365 Privacy Policy', draft: true, sections: [
      ['1. Information we collect', ['Guests: none. Favorites and language are stored only on your device (LocalStorage).', 'Members: email, name or nickname, language, country, time zone and consent records.', 'Scheduled sending: recipient names and contact channel you register, optional birthdays, and recipient consent records.']],
      ['2. Purpose', ['Account identification, scheduled card delivery, delivery settings, support, and aggregate statistics without personal identifiers.']],
      ['3. Retention', ['Deleted promptly when you close your account, except records that law requires us to keep.', 'Delivery logs are kept for a limited period (default 90 days).']],
      ['4. Recipient data', ['Used only to deliver greeting cards and only after the recipient agrees. Recipients can unsubscribe anytime. Greeting consent and marketing consent are managed separately.']],
      ['5. Processors', ['Supabase (database), an email provider such as Resend, Netlify (hosting), Telegram bot and web push (if you connect them), Google Analytics, Naver Analytics and Google AdSense (only with consent). The final list will be published before launch.']],
      ['5-1. Ads and cookies', ['We may show ads to keep the service free. Analytics and ad cookies are used only with your consent; everything works if you decline.', 'Member emails, recipient details and message text are never shared with ad or analytics services.']],
      ['6. Your rights', ['View, edit or delete your data (close your account) from My Page.']],
      ['7. Contact', [CONTACT]],
    ] },
  },
  terms: {
    ko: { title: '서비스 이용약관', description: 'HelloCard365 서비스 이용약관', draft: true, sections: [
      ['제1조 (목적)', ['본 약관은 HelloCard365가 제공하는 인사카드 서비스의 이용 조건을 정합니다.']],
      ['제2조 (무료 서비스)', ['인사카드 보기, 수정, 저장, 공유 기능은 회원가입 없이 무료로 제공됩니다.']],
      ['제3조 (무료 회원 서비스)', ['매일 받아보기·매일 보내기 등 회원 서비스는 무료 회원가입 후 무료로 이용할 수 있습니다. 운영 비용 관리를 위해 무료 이용 한도를 둘 수 있으며, 이용 조건을 변경할 경우 사전에 안내합니다.', '서비스는 광고 수익으로 운영됩니다. 현재 유료 서비스와 결제 기능은 제공하지 않습니다.']],
      ['제4조 (이용자의 의무)', ['이용자는 받는 사람의 동의 없이 자동 발송을 설정할 수 없으며, 스팸·광고·불법 정보 발송에 서비스를 이용할 수 없습니다.', '위반 시 서비스 이용이 제한될 수 있습니다.']],
      ['제5조 (발송 지연)', ['외부 메시지 서비스 사정으로 발송이 지연되거나 실패할 수 있으며, 외부 서비스의 실제 수신 여부를 보장하지 않습니다.']],
      ['제6조 (문의)', [CONTACT]],
    ] },
    en: { title: 'Terms of Service', description: 'HelloCard365 Terms of Service', draft: true, sections: [
      ['1. Purpose', ['These terms govern use of the HelloCard365 greeting card service.']],
      ['2. Free service', ['Browsing, editing, saving and sharing cards are free without an account.']],
      ['3. Free member services', ['Daily greetings and scheduled sending are free with a free account. Free usage limits may apply; we will notify you before changing them.', 'The service is supported by ads. No paid plans or payments are offered at this time.']],
      ['4. Your responsibilities', ['You may not schedule cards to anyone who has not agreed, or use the service for spam, advertising or unlawful content.']],
      ['5. Delivery', ['Delivery may be delayed or fail due to external providers. We cannot guarantee receipt inside third-party apps.']],
      ['6. Contact', [CONTACT]],
    ] },
  },
  copyright: {
    ko: { title: '저작권 안내', description: 'HelloCard365 인사카드 이미지 저작권 안내', sections: [
      ['인사카드 이미지', ['HelloCard365의 인사카드 배경은 상업적 이용이 허용된 AI 생성 이미지(Canva)와 자체 제작 이미지 등 적법하게 이용할 수 있는 이미지만 사용합니다.', '카드 배경에는 글자가 없으며, 인사말은 이용자가 바꿀 수 있도록 따로 얹습니다.']],
      ['개인적인 이용', ['인사카드는 가족·친구에게 보내는 개인적·비상업적 목적으로 자유롭게 공유할 수 있습니다. 카드 이미지를 판매하거나 상업적으로 재배포할 수 없습니다.']],
      ['글꼴', ['Pretendard, Noto Sans·Noto Serif(한국어·일본어·중국어·태국어 등), Gowun Dodum, Nanum Pen Script, Jua 등 SIL Open Font License 글꼴을 사용합니다.']],
      ['이모티콘·아이콘', ['이모티콘: Microsoft Fluent Emoji (MIT 라이선스). 아이콘: Lucide (ISC), Simple Icons (CC0). 카카오톡·WhatsApp·Facebook·Messenger·Telegram 로고는 각 회사의 상표이며, 해당 서비스로 공유하는 버튼을 표시하는 데에만 사용합니다.']],
      ['권리 침해 신고', [`저작권 관련 문의: ${CONTACT}`]],
    ] },
    en: { title: 'Copyright', description: 'Copyright information for HelloCard365 greeting cards', sections: [
      ['Card images', ['HelloCard365 uses only lawfully usable images: AI-generated images licensed for commercial use (Canva) and original artwork.', 'Backgrounds contain no text; the greeting is placed on top so you can change it.']],
      ['Personal use', ['You may freely share cards for personal, non-commercial purposes. Selling or commercially redistributing card images is not permitted.']],
      ['Fonts', ['Fonts are licensed under the SIL Open Font License (Pretendard, Noto Sans and Noto Serif for Korean, Japanese, Chinese, Thai and Latin, Gowun Dodum, Nanum Pen Script, Jua).']],
      ['Emoji & icons', ['Emoji: Microsoft Fluent Emoji (MIT). Icons: Lucide (ISC), Simple Icons (CC0). KakaoTalk, WhatsApp, Facebook, Messenger and Telegram logos are trademarks of their owners, used only to label share buttons.']],
      ['Reports', [CONTACT]],
    ] },
  },
};

Object.assign(DOCS.about, DOCS_EXTRA.about);
Object.assign(DOCS.guide, DOCS_EXTRA.guide);
Object.assign(DOCS.about, DOCS_EXTRA2.about as unknown as Partial<Record<Lang, Doc>>);
Object.assign(DOCS.guide, DOCS_EXTRA2.guide as unknown as Partial<Record<Lang, Doc>>);
Object.assign(DOCS.about, DOCS_EXTRA3.about);
Object.assign(DOCS.guide, DOCS_EXTRA3.guide);
Object.assign(DOCS.privacy, LEGAL_DOCS.privacy);
Object.assign(DOCS.terms, LEGAL_DOCS.terms);
Object.assign(DOCS.copyright, LEGAL_DOCS.copyright);

export function InfoPage({ doc }: { doc: keyof typeof DOCS }) {
  const { lang } = useI18n();
  const own = DOCS[doc]?.[lang];
  const d = own ?? DOCS[doc]?.en;
  useHead({ title: d?.title ?? '404', description: d?.description, lang, path: `/${lang}/${doc}/` });
  if (!d) return <NotFoundPage />;
  return (
    <article className="mx-auto max-w-3xl space-y-6">
      <h1 className="text-[30px] font-extrabold">{d.title}</h1>
      {!own && lang !== 'en' && lang !== 'ko' && <p className="rounded-2xl border-2 border-sun-light bg-white p-4 text-lg">{{ ...LEGAL_FALLBACK_NOTE, ...LEGAL_FALLBACK_NOTE3 }[lang]}</p>}
      {d.draft && <p className="rounded-2xl border-2 border-sun bg-white p-4 text-lg">{DRAFT_NOTE[lang]}</p>}
      {d.sections.map(([h, ps]) => (
        <section key={h} className="space-y-2">
          <h2 className="text-[24px] font-bold">{h}</h2>
          {ps.map((p) => <p key={p} className="text-lg">{p}</p>)}
        </section>
      ))}
    </article>
  );
}
