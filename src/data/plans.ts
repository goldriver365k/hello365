/**
 * DRAFT plans (제18장). Not final — prices/limits must be confirmed after cost review.
 * Source of truth in production is the `plans` table (editable by admins); this mirrors the seed.
 */
export interface Plan {
  id: 'free' | 'personal' | 'family' | 'premium';
  priceKrw: number;
  priceUsd: number;
  maxRecipients: number;
  monthlySendLimit: number;
  features: { ko: string[]; en: string[] };
}
export const PLANS: Plan[] = [
  { id: 'free', priceKrw: 0, priceUsd: 0, maxRecipients: 0, monthlySendLimit: 0,
    features: { ko: ['전체 인사카드 이용', '이미지 저장', 'SNS 직접 공유', '인사말 수정', '즐겨찾기'], en: ['All greeting cards', 'Save images', 'Share on any app', 'Edit messages', 'Favorites'] } },
  { id: 'personal', priceKrw: 2900, priceUsd: 2.49, maxRecipients: 3, monthlySendLimit: 200,
    features: { ko: ['무료 기능 전체', '본인 자동 수신', '최대 3명 예약 발송', '생일·기념일 예약', '발송 기록 관리'], en: ['Everything in Free', 'Daily cards for yourself', 'Schedule for up to 3 people', 'Birthday & anniversary sends', 'Delivery history'] } },
  { id: 'family', priceKrw: 4900, priceUsd: 3.99, maxRecipients: 10, monthlySendLimit: 500,
    features: { ko: ['개인 구독 기능 전체', '최대 10명 예약 발송', '수신자별 맞춤 인사', '가족 및 친구 그룹 관리'], en: ['Everything in Personal', 'Schedule for up to 10 people', 'Personalized greetings per recipient', 'Family & friend groups'] } },
  { id: 'premium', priceKrw: 9900, priceUsd: 7.99, maxRecipients: 30, monthlySendLimit: 1500,
    features: { ko: ['가족 구독 기능 전체', '최대 30명 예약 발송', '맞춤형 발송 일정', '그룹별 발송 관리'], en: ['Everything in Family', 'Schedule for up to 30 people', 'Custom schedules', 'Group sending'] } },
];
export const PLAN_NAME = {
  ko: { free: '무료', personal: '개인 구독', family: '가족 구독', premium: '프리미엄 구독' },
  en: { free: 'Free', personal: 'Personal', family: 'Family', premium: 'Premium' },
} as const;
