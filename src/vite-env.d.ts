/// <reference types="vite/client" />
interface ImportMetaEnv {
  readonly VITE_SUPABASE_URL?: string;
  readonly VITE_SUPABASE_ANON_KEY?: string;
  readonly VITE_GA_MEASUREMENT_ID?: string;
  readonly VITE_GTM_ID?: string;
  readonly VITE_KAKAO_JS_KEY?: string;
  readonly VITE_FACEBOOK_APP_ID?: string;
  readonly VITE_SITE_URL?: string;
  readonly VITE_ADSENSE_CLIENT?: string;
  readonly VITE_ADSENSE_SLOT_HOME_MID?: string;
  readonly VITE_ADSENSE_SLOT_CATEGORY_BELOW?: string;
  readonly VITE_ADSENSE_SLOT_LIST_MID?: string;
  readonly VITE_ADSENSE_SLOT_CARD_BOTTOM?: string;
  readonly VITE_ADSENSE_SLOT_FOOTER?: string;
  readonly VITE_ADSENSE_SLOT_DESKTOP_SIDE?: string;
  readonly VITE_TELEGRAM_BOT_USERNAME?: string;
  readonly VITE_VAPID_PUBLIC_KEY?: string;
  readonly VITE_AUTH_GOOGLE?: string;
  readonly VITE_AUTH_KAKAO?: string;
  readonly VITE_AUTH_APPLE?: string;
}
