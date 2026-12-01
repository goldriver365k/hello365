import { useI18n } from '../i18n/I18nProvider';
import { useHead } from '../lib/head';
import type { Lang } from '../lib/types';
import { NotFoundPage } from './NotFoundPage';

const CONTACT = 'goldriver365@gmail.com';
type Doc = { title: string; description: string; sections: [string, string[]][]; draft?: boolean };

const DRAFT_NOTE: Record<Lang, string> = {
  ko: '※ 본 문서는 서비스 출시 전 초안입니다. 결제·자동 발송 기능 운영 전 법률 검토 후 확정됩니다.',
  en: '※ This is a pre-launch draft. It will be finalized after legal review before paid and automated features go live.',
};

export const DOCS: Record<string, Record<Lang, Doc>> = {
  about: {
    ko: { title: '서비스 소개', description: 'HelloCard365(매일인사365)는 가족·친구에게 매일 따뜻한 인사를 전하는 글로벌 인사카드 서비스입니다.', sections: [
      ['HelloCard365는', ['매일 전하는 작은 인사, 커지는 행복. HelloCard365(매일인사365)는 누구나 쉽게 아름다운 인사카드를 골라 카카오톡, WhatsApp, 문자 등으로 보낼 수 있는 서비스입니다.', '큰 글씨와 단순한 화면으로 어르신들도 쉽게 이용할 수 있도록 만들었습니다.']],
      ['무료로 이용할 수 있는 기능', ['인사카드 전체 보기, 인사말 수정, 이미지 저장, SNS 공유, 즐겨찾기는 회원가입 없이 무료입니다.']],
      ['유료 구독 기능 (준비 중)', ['매일 원하는 시간에 인사카드를 자동으로 받거나, 동의한 가족·친구에게 자동으로 보내는 기능을 준비하고 있습니다.']],
    ] },
    en: { title: 'About HelloCard365', description: 'HelloCard365 is a global greeting card service for sending warm wishes to family and friends every day.', sections: [
      ['What is HelloCard365?', ['Share a little happiness, every day. HelloCard365 lets anyone pick a beautiful greeting card and send it via WhatsApp, Facebook, Telegram, text message and more.', 'Large text and a simple layout make it easy for everyone, including seniors.']],
      ['Free features', ['Browsing all cards, editing messages, saving images, sharing and favorites are free — no account needed.']],
      ['Premium (coming soon)', ['Receive a new card automatically every day, or send scheduled cards to family and friends who have agreed to receive them.']],
    ] },
  },
  guide: {
    ko: { title: '이용안내', description: 'HelloCard365 인사카드 보내는 방법과 홈 화면 추가 방법 안내.', sections: [
      ['인사카드 보내는 방법', ['1. 원하는 인사 종류를 누르세요.', '2. 마음에 드는 카드를 누르세요.', '3. 카카오톡, 문자 등 보낼 방법을 누르세요.', '4. 열린 앱에서 받는 사람을 고르고 전송하세요.']],
      ['글자 바꾸기', ['카드 아래 "글자 바꾸기" 버튼을 누르면 인사말, 이름, 글자 크기와 색을 바꿀 수 있습니다.']],
      ['이미지 저장', ['"이미지 저장"을 누르면 사진으로 저장됩니다. 아이폰은 이미지를 길게 눌러 "사진 앱에 저장"을 선택하세요.']],
      ['홈 화면에 추가하기 (선택)', ['갤럭시(삼성 인터넷·크롬): 메뉴(⋮ 또는 ≡) → "홈 화면에 추가"', '아이폰(사파리): 공유 버튼(□↑) → "홈 화면에 추가"', '설치하지 않아도 그대로 이용할 수 있어요.']],
      ['카카오톡으로 이미지가 안 보내질 때', ['"이미지 저장" 후 카카오톡 대화방에서 사진으로 첨부하시거나, "다른 앱으로"를 눌러 카카오톡을 선택해 주세요.']],
    ] },
    en: { title: 'How it works', description: 'How to send a HelloCard365 greeting card and add the app to your home screen.', sections: [
      ['Sending a card', ['1. Tap a greeting type.', '2. Tap the card you like.', '3. Tap how you want to send it (WhatsApp, text, …).', '4. Choose the person in that app and send.']],
      ['Changing the text', ['Tap "Change the text" under the card to edit the message, names, text size and color.']],
      ['Saving the image', ['Tap "Save image". On iPhone, press and hold the image and choose "Save to Photos".']],
      ['Add to Home Screen (optional)', ['Android: menu (⋮) → "Add to Home screen"', 'iPhone (Safari): Share (□↑) → "Add to Home Screen"', 'Installing is optional.']],
    ] },
  },
  privacy: {
    ko: { title: '개인정보처리방침', description: 'HelloCard365 개인정보처리방침', draft: true, sections: [
      ['1. 수집하는 개인정보', ['비회원: 개인정보를 수집하지 않습니다. 즐겨찾기·언어 설정은 이용자 기기(LocalStorage)에만 저장됩니다.', '회원: 이메일 주소, 이름 또는 닉네임, 이용 언어, 국가, 시간대, 약관 동의 기록.', '자동 발송 이용 시: 회원이 등록한 받는 사람의 이름, 이메일 등 연락 채널, 생일·기념일(선택), 수신 동의 기록.', '결제 시: 결제대행사가 결제 정보를 처리하며 HelloCard365는 카드번호 등 금융정보를 저장하지 않습니다.']],
      ['2. 이용 목적', ['회원 식별, 인사카드 자동 발송, 구독 관리, 고객 문의 응대, 서비스 개선을 위한 통계(개인 식별 정보 제외).']],
      ['3. 보관 기간', ['회원 탈퇴 시 지체 없이 삭제합니다. 단, 관계 법령에 따라 보관이 필요한 결제 기록은 해당 기간 동안 보관합니다.', '발송 기록은 최근 일정 기간(기본 90일)만 보관합니다.']],
      ['4. 받는 사람 정보', ['받는 사람 정보는 인사카드 발송 목적 외에 사용하지 않으며, 받는 사람이 동의한 경우에만 자동 발송합니다. 받는 사람은 언제든지 수신을 거부할 수 있습니다.', '인사카드 수신 동의와 광고성 정보 수신 동의는 별도로 관리합니다.']],
      ['5. 처리 위탁 및 국외 이전', ['클라우드 데이터베이스(Supabase), 이메일 발송(Resend 등), 웹 호스팅(Netlify), 방문 통계(Google Analytics, 동의 시)를 이용합니다. 실제 위탁사와 이전 국가는 서비스 운영 전 확정하여 고지합니다.']],
      ['6. 이용자의 권리', ['마이페이지에서 개인정보 조회·수정·삭제(회원 탈퇴)를 할 수 있습니다.']],
      ['7. 문의', [`개인정보 관련 문의: ${CONTACT}`]],
    ] },
    en: { title: 'Privacy Policy', description: 'HelloCard365 Privacy Policy', draft: true, sections: [
      ['1. Information we collect', ['Guests: none. Favorites and language are stored only on your device (LocalStorage).', 'Members: email, name or nickname, language, country, time zone and consent records.', 'Scheduled sending: recipient names and contact channel you register, optional birthdays, and recipient consent records.', 'Payments: handled by the payment provider. We never store card numbers.']],
      ['2. Purpose', ['Account identification, scheduled card delivery, subscription management, support, and aggregate statistics without personal identifiers.']],
      ['3. Retention', ['Deleted promptly when you close your account, except payment records that law requires us to keep.', 'Delivery logs are kept for a limited period (default 90 days).']],
      ['4. Recipient data', ['Used only to deliver greeting cards and only after the recipient agrees. Recipients can unsubscribe anytime. Greeting consent and marketing consent are managed separately.']],
      ['5. Processors', ['Supabase (database), an email provider such as Resend, Netlify (hosting) and Google Analytics (only with consent). The final list will be published before launch.']],
      ['6. Your rights', ['View, edit or delete your data (close your account) from My Page.']],
      ['7. Contact', [CONTACT]],
    ] },
  },
  terms: {
    ko: { title: '서비스 이용약관', description: 'HelloCard365 서비스 이용약관', draft: true, sections: [
      ['제1조 (목적)', ['본 약관은 HelloCard365가 제공하는 인사카드 서비스의 이용 조건을 정합니다.']],
      ['제2조 (무료 서비스)', ['인사카드 보기, 수정, 저장, 공유 기능은 회원가입 없이 무료로 제공됩니다.']],
      ['제3조 (유료 서비스)', ['자동 받아보기·자동 보내기 등 유료 서비스는 구독 결제 완료 후 이용할 수 있으며, 가격·이용 기간·자동 갱신 및 해지 조건은 결제 전에 고지합니다.']],
      ['제4조 (이용자의 의무)', ['이용자는 받는 사람의 동의 없이 자동 발송을 설정할 수 없으며, 스팸·광고·불법 정보 발송에 서비스를 이용할 수 없습니다.', '위반 시 서비스 이용이 제한될 수 있습니다.']],
      ['제5조 (발송 지연)', ['외부 메시지 서비스 사정으로 발송이 지연되거나 실패할 수 있으며, 외부 서비스의 실제 수신 여부를 보장하지 않습니다.']],
      ['제6조 (문의)', [CONTACT]],
    ] },
    en: { title: 'Terms of Service', description: 'HelloCard365 Terms of Service', draft: true, sections: [
      ['1. Purpose', ['These terms govern use of the HelloCard365 greeting card service.']],
      ['2. Free service', ['Browsing, editing, saving and sharing cards are free without an account.']],
      ['3. Paid service', ['Scheduled delivery requires an active subscription. Price, period, auto-renewal and cancellation terms are shown before payment.']],
      ['4. Your responsibilities', ['You may not schedule cards to anyone who has not agreed, or use the service for spam, advertising or unlawful content.']],
      ['5. Delivery', ['Delivery may be delayed or fail due to external providers. We cannot guarantee receipt inside third-party apps.']],
      ['6. Contact', [CONTACT]],
    ] },
  },
  copyright: {
    ko: { title: '저작권 안내', description: 'HelloCard365 인사카드 이미지 저작권 안내', sections: [
      ['인사카드 이미지', ['HelloCard365의 인사카드 배경은 자체 제작 이미지, 상업적 이용이 허용된 이미지 및 적법하게 이용할 수 있는 AI 생성 이미지만 사용합니다.', '현재 표시되는 일부 카드는 코드로 생성한 임시 디자인이며 정식 이미지로 교체될 예정입니다.']],
      ['개인적인 이용', ['인사카드는 가족·친구에게 보내는 개인적·비상업적 목적으로 자유롭게 공유할 수 있습니다. 카드 이미지를 판매하거나 상업적으로 재배포할 수 없습니다.']],
      ['글꼴', ['Noto Sans KR, Noto Serif KR, Gowun Dodum, Nanum Pen Script, Jua 등 SIL Open Font License 글꼴을 사용합니다.']],
      ['권리 침해 신고', [`저작권 관련 문의: ${CONTACT}`]],
    ] },
    en: { title: 'Copyright', description: 'Copyright information for HelloCard365 greeting cards', sections: [
      ['Card images', ['HelloCard365 uses only original artwork, commercially licensed images and lawfully usable AI-generated images.', 'Some cards currently show temporary code-generated designs that will be replaced with final artwork.']],
      ['Personal use', ['You may freely share cards for personal, non-commercial purposes. Selling or commercially redistributing card images is not permitted.']],
      ['Fonts', ['Fonts are licensed under the SIL Open Font License (Noto Sans KR, Noto Serif KR, Gowun Dodum, Nanum Pen Script, Jua).']],
      ['Reports', [CONTACT]],
    ] },
  },
  refund: {
    ko: { title: '구독 취소 및 환불 정책', description: 'HelloCard365 구독 취소 및 환불 정책', draft: true, sections: [
      ['구독 해지', ['마이페이지에서 언제든지 자동 갱신을 해지할 수 있습니다. 해지 후에도 이미 결제한 기간이 끝날 때까지 유료 기능을 이용할 수 있습니다.', '구독이 끝나면 새로운 자동 발송은 중단되며, 무료 기능은 계속 이용할 수 있습니다.']],
      ['환불', ['결제 후 7일 이내 유료 기능을 이용하지 않은 경우 전액 환불을 요청할 수 있습니다. 그 밖의 환불 기준은 관련 법령과 결제 서비스 정책에 따라 운영 전 확정합니다.']],
      ['문의', [CONTACT]],
    ] },
    en: { title: 'Cancellation & Refunds', description: 'HelloCard365 cancellation and refund policy', draft: true, sections: [
      ['Cancelling', ['You can turn off auto-renewal anytime from My Page. Paid features stay available until the end of the paid period. Free features always remain available.']],
      ['Refunds', ['You may request a full refund within 7 days of payment if you have not used paid features. Other terms will be finalized before launch in line with applicable law.']],
      ['Contact', [CONTACT]],
    ] },
  },
};

export function InfoPage({ doc }: { doc: keyof typeof DOCS }) {
  const { lang } = useI18n();
  const d = DOCS[doc]?.[lang];
  useHead({ title: d?.title ?? '404', description: d?.description, lang, path: `/${lang}/${doc}/` });
  if (!d) return <NotFoundPage />;
  return (
    <article className="mx-auto max-w-3xl space-y-6">
      <h1 className="text-[30px] font-extrabold">{d.title}</h1>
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
