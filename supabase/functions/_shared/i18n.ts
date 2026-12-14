// Delivery message strings (email, Telegram) per language. Keep in sync with src/lib/types.ts LANGS.
export type DLang = 'ko' | 'en' | 'ja' | 'zh' | 'es' | 'vi' | 'pt' | 'id' | 'fr' | 'th' | 'hi' | 'tw' | 'de' | 'it' | 'ru' | 'tr' | 'ms' | 'fil' | 'bn' | 'ar';
export const DLANGS: DLang[] = ['ko', 'en', 'ja', 'zh', 'es', 'vi', 'pt', 'id', 'fr', 'th', 'hi', 'tw', 'de', 'it', 'ru', 'tr', 'ms', 'fil', 'bn', 'ar'];
export const toDLang = (l: string | null | undefined): DLang => (DLANGS as string[]).includes(l ?? '') ? (l as DLang) : 'en';

interface Strings {
  subject: (s?: string | null) => string;
  from: (s: string) => string;
  share: string; visit: string; manage: string; footer: string;
  tgMore: string; tgSettings: string;
}

export const DELIVERY: Record<DLang, Strings> = {
  ko: { subject: (s) => (s ? `${s}님이 보낸 오늘의 인사카드 💌` : '오늘의 인사카드가 도착했어요 💌'), from: (s) => `- ${s} 드림 -`,
        share: '이 카드 다른 사람에게 보내기', visit: 'HelloCard365 방문하기', manage: '수신 시간 변경 · 수신 중지', footer: '이 메일은 수신에 동의하신 분께만 발송됩니다.',
        tgMore: '다른 인사카드 보기 · 보내기', tgSettings: '수신 설정 · 중지' },
  en: { subject: (s) => (s ? `A greeting card from ${s} 💌` : "Today's greeting card is here 💌"), from: (s) => `— From ${s}`,
        share: 'Send this card to someone', visit: 'Visit HelloCard365', manage: 'Change time · Unsubscribe', footer: 'You receive this email because you agreed to receive greeting cards.',
        tgMore: 'More cards · Send to someone', tgSettings: 'Settings · Unsubscribe' },
  ja: { subject: (s) => (s ? `${s}さんから今日のあいさつカード 💌` : '今日のあいさつカードが届きました 💌'), from: (s) => `— ${s}より`,
        share: 'このカードをほかの人に送る', visit: 'HelloCard365 を見る', manage: '受け取り時間の変更・受け取り停止', footer: 'このメールは受け取りに同意された方にのみ送信しています。',
        tgMore: 'ほかのカードを見る・送る', tgSettings: '受け取り設定・停止' },
  zh: { subject: (s) => (s ? `${s} 给你发来今日问候卡 💌` : '今日问候卡已送达 💌'), from: (s) => `—— ${s} 敬上`,
        share: '把这张卡片发给别人', visit: '访问 HelloCard365', manage: '更改接收时间 · 取消接收', footer: '此邮件仅发送给已同意接收的用户。',
        tgMore: '查看更多卡片 · 发送', tgSettings: '接收设置 · 取消' },
  tw: { subject: (s) => (s ? `${s} 給你發來今日問候卡 💌` : '今日問候卡已送達 💌'), from: (s) => `—— ${s} 敬上`,
        share: '把這張卡片發給別人', visit: '訪問 HelloCard365', manage: '更改接收時間 · 取消接收', footer: '此郵件僅傳送給已同意接收的使用者。',
        tgMore: '檢視更多卡片 · 傳送', tgSettings: '接收設定 · 取消' },
  es: { subject: (s) => (s ? `Una tarjeta de saludo de ${s} 💌` : 'Llegó tu tarjeta de hoy 💌'), from: (s) => `— Con cariño, ${s}`,
        share: 'Enviar esta tarjeta a alguien', visit: 'Visitar HelloCard365', manage: 'Cambiar hora · Darse de baja', footer: 'Recibes este correo porque aceptaste recibir tarjetas de saludo.',
        tgMore: 'Más tarjetas · Enviar', tgSettings: 'Ajustes · Darse de baja' },
  vi: { subject: (s) => (s ? `${s} gửi bạn thiệp chào hôm nay 💌` : 'Thiệp chào hôm nay đã đến 💌'), from: (s) => `— ${s}`,
        share: 'Gửi thiệp này cho người khác', visit: 'Ghé HelloCard365', manage: 'Đổi giờ nhận · Hủy nhận', footer: 'Email này chỉ gửi đến người đã đồng ý nhận thiệp.',
        tgMore: 'Xem thêm thiệp · Gửi', tgSettings: 'Cài đặt · Hủy nhận' },
  pt: { subject: (s) => (s ? `Um cartão de ${s} para você 💌` : 'Seu cartão de hoje chegou 💌'), from: (s) => `— Com carinho, ${s}`,
        share: 'Enviar este cartão para alguém', visit: 'Visitar o HelloCard365', manage: 'Mudar horário · Cancelar', footer: 'Você recebe este e-mail porque aceitou receber cartões.',
        tgMore: 'Mais cartões · Enviar', tgSettings: 'Configurações · Cancelar' },
  id: { subject: (s) => (s ? `Kartu ucapan dari ${s} 💌` : 'Kartu ucapan hari ini sudah tiba 💌'), from: (s) => `— Salam hangat, ${s}`,
        share: 'Kirim kartu ini ke orang lain', visit: 'Kunjungi HelloCard365', manage: 'Ubah jam · Berhenti berlangganan', footer: 'Email ini dikirim karena kamu setuju menerima kartu ucapan.',
        tgMore: 'Kartu lainnya · Kirim', tgSettings: 'Pengaturan · Berhenti' },
  fr: { subject: (s) => (s ? `Une carte de ${s} pour vous 💌` : 'Votre carte du jour est arrivée 💌'), from: (s) => `— Avec affection, ${s}`,
        share: 'Envoyer cette carte à quelqu’un', visit: 'Visiter HelloCard365', manage: 'Changer l’heure · Se désinscrire', footer: 'Vous recevez cet e-mail car vous avez accepté de recevoir des cartes.',
        tgMore: 'Plus de cartes · Envoyer', tgSettings: 'Réglages · Se désinscrire' },
  th: { subject: (s) => (s ? `การ์ดอวยพรจาก ${s} 💌` : 'การ์ดอวยพรวันนี้มาถึงแล้ว 💌'), from: (s) => `— ด้วยรัก ${s}`,
        share: 'ส่งการ์ดนี้ให้คนอื่น', visit: 'ไปที่ HelloCard365', manage: 'เปลี่ยนเวลารับ · ยกเลิกการรับ', footer: 'อีเมลนี้ส่งถึงผู้ที่ยินยอมรับการ์ดอวยพรเท่านั้น',
        tgMore: 'ดูการ์ดเพิ่ม · ส่ง', tgSettings: 'ตั้งค่า · ยกเลิก' },
  hi: { subject: (s) => (s ? `${s} की ओर से आपके लिए शुभकामना कार्ड 💌` : 'आज का शुभकामना कार्ड आ गया 💌'), from: (s) => `— प्यार सहित, ${s}`,
        share: 'यह कार्ड किसी और को भेजें', visit: 'HelloCard365 पर जाएँ', manage: 'समय बदलें · कार्ड पाना बंद करें', footer: 'यह ईमेल इसलिए भेजा गया है क्योंकि आपने शुभकामना कार्ड पाने की सहमति दी है।',
        tgMore: 'और कार्ड · भेजें', tgSettings: 'सेटिंग · बंद करें' },
  de: { subject: (s) => (s ? `Eine Grußkarte von ${s} 💌` : 'Die Grußkarte des Tages ist da 💌'), from: (s) => `— Herzlich, ${s}`,
        share: 'Diese Karte an jemanden senden', visit: 'HelloCard365 besuchen', manage: 'Zeit ändern · Abbestellen', footer: 'Sie erhalten diese E-Mail, weil Sie dem Empfang von Grußkarten zugestimmt haben.',
        tgMore: 'Weitere Karten · Senden', tgSettings: 'Einstellungen · Abbestellen' },
  it: { subject: (s) => (s ? `Una cartolina da ${s} 💌` : 'La cartolina di oggi è arrivata 💌'), from: (s) => `— Con affetto, ${s}`,
        share: 'Invia questa cartolina a qualcuno', visit: 'Visita HelloCard365', manage: 'Cambia orario · Annulla l’iscrizione', footer: 'Ricevi questa email perché hai acconsentito a ricevere cartoline di auguri.',
        tgMore: 'Altre cartoline · Invia', tgSettings: 'Impostazioni · Annulla l’iscrizione' },
  ru: { subject: (s) => (s ? `Открытка от ${s} 💌` : 'Открытка дня уже здесь 💌'), from: (s) => `— С любовью, ${s}`,
        share: 'Отправить эту открытку другому человеку', visit: 'Перейти на HelloCard365', manage: 'Изменить время · Отписаться', footer: 'Вы получили это письмо, потому что согласились получать открытки.',
        tgMore: 'Ещё открытки · Отправить', tgSettings: 'Настройки · Отписаться' },
  tr: { subject: (s) => (s ? `${s} size bir tebrik kartı gönderdi 💌` : 'Günün tebrik kartı geldi 💌'), from: (s) => `— Sevgiyle, ${s}`,
        share: 'Bu kartı başkasına gönder', visit: 'HelloCard365’i ziyaret et', manage: 'Saati değiştir · Aboneliği bırak', footer: 'Bu e-postayı tebrik kartı almayı kabul ettiğiniz için alıyorsunuz.',
        tgMore: 'Daha fazla kart · Gönder', tgSettings: 'Ayarlar · Aboneliği bırak' },
  ms: { subject: (s) => (s ? `Kad ucapan daripada ${s} 💌` : 'Kad ucapan hari ini telah tiba 💌'), from: (s) => `— Salam sayang, ${s}`,
        share: 'Hantar kad ini kepada seseorang', visit: 'Lawati HelloCard365', manage: 'Tukar masa · Berhenti melanggan', footer: 'Anda menerima e-mel ini kerana anda bersetuju menerima kad ucapan.',
        tgMore: 'Lagi kad · Hantar', tgSettings: 'Tetapan · Berhenti melanggan' },
  fil: { subject: (s) => (s ? `Greeting card mula kay ${s} 💌` : 'Narito na ang greeting card ngayong araw 💌'), from: (s) => `— Nagmamahal, ${s}`,
        share: 'Ipadala ang card na ito sa iba', visit: 'Bisitahin ang HelloCard365', manage: 'Palitan ang oras · Mag-unsubscribe', footer: 'Natatanggap mo ang email na ito dahil pumayag kang tumanggap ng mga greeting card.',
        tgMore: 'Iba pang card · Ipadala', tgSettings: 'Mga setting · Mag-unsubscribe' },
  bn: { subject: (s) => (s ? `${s}-এর পাঠানো একটি শুভেচ্ছা কার্ড 💌` : 'আজকের শুভেচ্ছা কার্ড এসেছে 💌'), from: (s) => `— ভালোবাসায়, ${s}`,
        share: 'এই কার্ড অন্য কাউকে পাঠান', visit: 'HelloCard365 দেখুন', manage: 'সময় বদলান · সাবস্ক্রিপশন বাতিল', footer: 'আপনি শুভেচ্ছা কার্ড পেতে সম্মত হয়েছেন বলে এই ইমেইল পাচ্ছেন।',
        tgMore: 'আরও কার্ড · পাঠান', tgSettings: 'সেটিংস · বাতিল করুন' },
  ar: { subject: (s) => (s ? `بطاقة تهنئة من ${s} 💌` : 'وصلت بطاقة تهنئة اليوم 💌'), from: (s) => `— مع المحبة، ${s}`,
        share: 'أرسل هذه البطاقة إلى شخص ما', visit: 'زيارة HelloCard365', manage: 'تغيير الوقت · إلغاء الاشتراك', footer: 'تصلك هذه الرسالة لأنك وافقت على استلام بطاقات التهنئة.',
        tgMore: 'المزيد من البطاقات · إرسال', tgSettings: 'الإعدادات · إلغاء الاشتراك' },
};
