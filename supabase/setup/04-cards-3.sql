-- HelloCard365 setup 4: card data part 3 of 9 (safe to run again)
begin;
insert into public.card_translations (card_id, language, title, body) values ('weekday-007', 'tw', '幸福的週日', '好好充電，享受週日。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-007', 'de', 'Schönen Sonntag', 'Tank Kraft und genieße deinen Sonntag.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-007', 'it', 'Buona domenica', 'Ricarica le energie e goditi la domenica.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-007', 'ru', 'Счастливого воскресенья', 'Наберитесь сил и наслаждайтесь воскресеньем.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-007', 'tr', 'Mutlu pazarlar', 'Şarj ol ve pazarın tadını çıkar.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-007', 'ms', 'Selamat hari Ahad', 'Cas semula tenaga dan nikmati hari Ahad anda.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-007', 'fil', 'Masayang Linggo', 'Mag-recharge at mag-enjoy sa Linggo mo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-007', 'bn', 'শুভ রবিবার', 'শক্তি সঞ্চয় করুন আর রবিবার উপভোগ করুন।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-007', 'ar', 'أحد سعيد', 'اشحن طاقتك واستمتع بيوم الأحد.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('weekday-007', 'background', null, '/cards/theme-wd-sunday.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('season-001', 'season', '{"theme":"golden","palette":["#FFF6DC","#F2C14E","#B8860B"],"seed":776062}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, true, null, 'new-year')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('season-001', 'ko', '새해 복 많이 받으세요', '새해에도 건강과 행복이 가득하길 바랍니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-001', 'en', 'Happy New Year', 'Wishing you health and happiness in the new year.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-001', 'ja', 'あけましておめでとう', '新しい年も健康と幸せに恵まれますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-001', 'zh', '新年快乐', '祝你新的一年健康幸福。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-001', 'es', 'Feliz Año Nuevo', 'Te deseo salud y felicidad en el nuevo año.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-001', 'vi', 'Chúc mừng năm mới', 'Chúc năm mới an khang, hạnh phúc.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-001', 'pt', 'Feliz Ano Novo', 'Desejo saúde e felicidade no ano novo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-001', 'id', 'Selamat Tahun Baru', 'Semoga sehat dan bahagia di tahun yang baru.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-001', 'fr', 'Bonne année', 'Je vous souhaite santé et bonheur pour la nouvelle année.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-001', 'th', 'สวัสดีปีใหม่', 'ขอให้มีสุขภาพดีและความสุขในปีใหม่')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-001', 'hi', 'नववर्ष की शुभकामनाएँ', 'नए साल में आपको सेहत और खुशियाँ मिलें।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-001', 'tw', '新年快樂', '祝你新的一年健康幸福。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-001', 'de', 'Frohes neues Jahr', 'Ich wünsche dir Gesundheit und Glück im neuen Jahr.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-001', 'it', 'Felice anno nuovo', 'Ti auguro salute e felicità nel nuovo anno.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-001', 'ru', 'С Новым годом', 'Желаю здоровья и счастья в новом году.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-001', 'tr', 'Mutlu yıllar', 'Yeni yılda sana sağlık ve mutluluk diliyorum.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-001', 'ms', 'Selamat Tahun Baru', 'Semoga anda sihat dan bahagia pada tahun baharu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-001', 'fil', 'Manigong Bagong Taon', 'Nais ko ang kalusugan at kaligayahan mo sa bagong taon.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-001', 'bn', 'শুভ নববর্ষ', 'নতুন বছরে আপনার স্বাস্থ্য ও সুখ কামনা করি।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-001', 'ar', 'سنة جديدة سعيدة', 'أتمنى لك الصحة والسعادة في العام الجديد.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('season-001', 'background', null, '/cards/season-001.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('season-002', 'season', '{"theme":"snow","palette":["#EAF4FF","#B8D8F8","#2C5F8A"],"seed":783981}'::jsonb, '{"font":"noto-sans","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, true, null, 'christmas')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('season-002', 'ko', '메리 크리스마스', '따뜻하고 행복한 성탄절 보내세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-002', 'en', 'Merry Christmas', 'Wishing you a warm and joyful Christmas.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-002', 'ja', 'メリークリスマス', '温かく楽しいクリスマスを。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-002', 'zh', '圣诞快乐', '祝你度过一个温暖快乐的圣诞节。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-002', 'es', 'Feliz Navidad', 'Que pases una Navidad cálida y llena de alegría.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-002', 'vi', 'Giáng sinh an lành', 'Chúc bạn một mùa Giáng sinh ấm áp và vui vẻ.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-002', 'pt', 'Feliz Natal', 'Tenha um Natal acolhedor e cheio de alegria.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-002', 'id', 'Selamat Natal', 'Semoga Natalmu hangat dan penuh sukacita.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-002', 'fr', 'Joyeux Noël', 'Un Noël chaleureux et plein de joie.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-002', 'th', 'สุขสันต์วันคริสต์มาส', 'ขอให้คริสต์มาสนี้อบอุ่นและสนุกสนาน')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-002', 'hi', 'मेरी क्रिसमस', 'आपका क्रिसमस गर्मजोशी और खुशियों से भरा हो।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-002', 'tw', '聖誕快樂', '祝你度過一個溫暖快樂的聖誕節。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-002', 'de', 'Frohe Weihnachten', 'Ich wünsche dir ein warmes und fröhliches Weihnachtsfest.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-002', 'it', 'Buon Natale', 'Ti auguro un Natale caloroso e gioioso.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-002', 'ru', 'С Рождеством', 'Желаю тёплого и радостного Рождества.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-002', 'tr', 'Mutlu Noeller', 'Sana sıcak ve neşeli bir Noel diliyorum.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-002', 'ms', 'Selamat Hari Krismas', 'Semoga Krismas anda hangat dan penuh kegembiraan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-002', 'fil', 'Maligayang Pasko', 'Nais ko ang mainit at masayang Pasko para sa iyo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-002', 'bn', 'শুভ বড়দিন', 'আপনাকে উষ্ণ ও আনন্দময় বড়দিনের শুভেচ্ছা।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-002', 'ar', 'عيد ميلاد مجيد', 'أتمنى لك عيد ميلاد دافئًا ومبهجًا.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('season-002', 'background', null, '/cards/season-002.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('season-003', 'season', '{"theme":"leaves","palette":["#FFF4E0","#F2A65A","#C0392B"],"seed":791900}'::jsonb, '{"font":"gowun","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'holiday')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('season-003', 'ko', '즐거운 명절 보내세요', '가족과 함께 풍성하고 행복한 명절 되세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-003', 'en', 'Happy Holidays', 'Enjoy a joyful holiday with your family.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-003', 'ja', '楽しい休日を', 'ご家族と楽しく豊かな休日をお過ごしください。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-003', 'zh', '节日快乐', '祝你和家人团圆美满，节日快乐。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-003', 'es', 'Felices fiestas', 'Disfruta unas fiestas alegres en familia.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-003', 'vi', 'Chúc lễ vui vẻ', 'Chúc bạn kỳ nghỉ lễ sum vầy, đầm ấm bên gia đình.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-003', 'pt', 'Boas festas', 'Aproveite festas alegres com sua família.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-003', 'id', 'Selamat hari raya', 'Nikmati hari raya yang ceria bersama keluarga.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-003', 'fr', 'Joyeuses fêtes', 'Profitez de belles fêtes en famille.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-003', 'th', 'สุขสันต์วันหยุด', 'ขอให้มีความสุขกับครอบครัวในวันหยุดนี้')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-003', 'hi', 'त्योहार की शुभकामनाएँ', 'परिवार के साथ खुशियों भरी छुट्टियाँ मनाएँ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-003', 'tw', '節日快樂', '祝你和家人團圓美滿，節日快樂。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-003', 'de', 'Schöne Feiertage', 'Genieße fröhliche Feiertage mit deiner Familie.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-003', 'it', 'Buone feste', 'Goditi feste gioiose con la tua famiglia.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-003', 'ru', 'Счастливых праздников', 'Проведите радостные праздники с семьёй.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-003', 'tr', 'İyi bayramlar', 'Ailenle neşeli bir tatil geçir.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-003', 'ms', 'Selamat bercuti', 'Nikmati cuti yang menggembirakan bersama keluarga.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-003', 'fil', 'Maligayang pista opisyal', 'Mag-enjoy sa masayang bakasyon kasama ang pamilya.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-003', 'bn', 'শুভ ছুটি', 'পরিবারের সঙ্গে আনন্দময় ছুটি উপভোগ করুন।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-003', 'ar', 'عطلة سعيدة', 'استمتع بعطلة مبهجة مع عائلتك.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('season-003', 'background', null, '/cards/season-003.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('good-day-001', 'good-day', '{"theme":"sunrise","palette":["#FFB36B","#FFDCA8","#FF7E5F"],"seed":799819}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, true, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('good-day-001', 'ko', '좋은 하루 되세요', '오늘 하루도 웃음 가득한 날 되세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-001', 'en', 'Have a Good Day', 'May your day be full of smiles.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-001', 'ja', '良い一日を', '今日も笑顔いっぱいの一日を。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-001', 'zh', '祝你今天愉快', '愿你今天笑容满面。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-001', 'es', 'Que tengas un buen día', 'Que tu día esté lleno de sonrisas.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-001', 'vi', 'Chúc một ngày tốt lành', 'Chúc ngày của bạn tràn ngập nụ cười.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-001', 'pt', 'Tenha um bom dia', 'Que seu dia seja cheio de sorrisos.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-001', 'id', 'Semoga harimu menyenangkan', 'Semoga harimu penuh senyuman.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-001', 'fr', 'Bonne journée', 'Que votre journée soit pleine de sourires.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-001', 'th', 'ขอให้เป็นวันที่ดี', 'ขอให้วันนี้เต็มไปด้วยรอยยิ้ม')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-001', 'hi', 'आपका दिन शुभ हो', 'आपका दिन मुस्कानों से भरा रहे।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-001', 'tw', '祝你今天愉快', '願你今天笑容滿面。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-001', 'de', 'Hab einen schönen Tag', 'Dein Tag soll voller Lächeln sein.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-001', 'it', 'Buona giornata', 'Che la tua giornata sia piena di sorrisi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-001', 'ru', 'Хорошего дня', 'Пусть ваш день будет полон улыбок.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-001', 'tr', 'İyi günler', 'Günün gülümsemelerle dolsun.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-001', 'ms', 'Semoga hari anda indah', 'Semoga hari anda penuh dengan senyuman.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-001', 'fil', 'Magandang araw', 'Nawa''y puno ng ngiti ang araw mo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-001', 'bn', 'শুভ দিন', 'আপনার দিন হাসিতে ভরা হোক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-001', 'ar', 'يومًا سعيدًا', 'ليكن يومك مليئًا بالابتسامات.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('good-day-001', 'background', null, '/cards/good-day-001.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('good-day-002', 'good-day', '{"theme":"flowers","palette":["#FFF1D6","#FFC857","#F28C8C"],"seed":807738}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, true, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('good-day-002', 'ko', '멋진 하루', '당신의 하루가 반짝반짝 빛나길.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-002', 'en', 'A Wonderful Day', 'May your day shine bright.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-002', 'ja', '素敵な一日', 'あなたの一日がきらきら輝きますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-002', 'zh', '美好的一天', '愿你的一天闪闪发光。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-002', 'es', 'Un día maravilloso', 'Que tu día brille mucho.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-002', 'vi', 'Một ngày tuyệt vời', 'Mong ngày của bạn thật rạng rỡ.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-002', 'pt', 'Um dia maravilhoso', 'Que seu dia brilhe muito.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-002', 'id', 'Hari yang luar biasa', 'Semoga harimu bersinar terang.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-002', 'fr', 'Une belle journée', 'Que votre journée brille de mille feux.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-002', 'th', 'วันที่แสนวิเศษ', 'ขอให้วันนี้สดใสเปล่งประกาย')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-002', 'hi', 'शानदार दिन', 'आपका दिन खूब चमके।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-002', 'tw', '美好的一天', '願你的一天閃閃發光。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-002', 'de', 'Ein wunderbarer Tag', 'Dein Tag soll hell erstrahlen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-002', 'it', 'Una giornata meravigliosa', 'Che la tua giornata brilli.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-002', 'ru', 'Чудесный день', 'Пусть ваш день сияет ярко.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-002', 'tr', 'Harika bir gün', 'Günün parlak bir şekilde ışıldasın.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-002', 'ms', 'Hari yang menakjubkan', 'Semoga hari anda bersinar cerah.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-002', 'fil', 'Isang kahanga-hangang araw', 'Nawa''y kuminang nang maliwanag ang araw mo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-002', 'bn', 'চমৎকার একটি দিন', 'আপনার দিন উজ্জ্বলভাবে ঝলমল করুক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-002', 'ar', 'يوم رائع', 'ليشرق يومك بإشراق.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('good-day-002', 'background', null, '/cards/good-day-002.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('good-day-003', 'good-day', '{"theme":"watercolor","palette":["#EFFAF4","#A8E6CF","#FFD3B6"],"seed":815657}'::jsonb, '{"font":"noto-sans","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('good-day-003', 'ko', '즐거운 하루', '좋은 일들이 하나씩 찾아오는 하루 되세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-003', 'en', 'A Joyful Day', 'May good things find you one by one.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-003', 'ja', '楽しい一日', 'いいことがひとつずつ訪れる一日を。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-003', 'zh', '快乐的一天', '愿好事一件件来找你。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-003', 'es', 'Un día alegre', 'Que las cosas buenas te encuentren una a una.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-003', 'vi', 'Một ngày vui vẻ', 'Mong điều tốt lành lần lượt tìm đến bạn.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-003', 'pt', 'Um dia alegre', 'Que as coisas boas te encontrem uma a uma.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-003', 'id', 'Hari yang ceria', 'Semoga hal baik datang satu per satu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-003', 'fr', 'Une journée joyeuse', 'Que les bonnes choses vous trouvent une à une.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-003', 'th', 'วันที่สนุกสนาน', 'ขอให้เรื่องดีๆ เข้ามาทีละเรื่อง')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-003', 'hi', 'आनंदमय दिन', 'अच्छी बातें एक-एक करके आपको मिलें।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-003', 'tw', '快樂的一天', '願好事一件件來找你。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-003', 'de', 'Ein fröhlicher Tag', 'Gutes soll dir eins nach dem anderen begegnen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-003', 'it', 'Una giornata gioiosa', 'Che le cose belle ti raggiungano una dopo l’altra.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-003', 'ru', 'Радостный день', 'Пусть хорошее находит вас одно за другим.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-003', 'tr', 'Neşeli bir gün', 'Güzel şeyler seni birer birer bulsun.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-003', 'ms', 'Hari yang gembira', 'Semoga perkara baik menemui anda satu demi satu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-003', 'fil', 'Isang masayang araw', 'Nawa''y isa-isang dumating sa iyo ang magagandang bagay.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-003', 'bn', 'আনন্দময় একটি দিন', 'একের পর এক ভালো কিছু আপনার কাছে আসুক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-003', 'ar', 'يوم مبهج', 'لتأتِك الأشياء الجميلة واحدة تلو الأخرى.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('good-day-003', 'background', null, '/cards/theme-gd2-picnic.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('good-day-004', 'good-day', '{"theme":"nature","palette":["#D7ECFF","#8FC1E8","#4E8C5E"],"seed":823576}'::jsonb, '{"font":"gowun","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('good-day-004', 'ko', '편안한 하루', '마음 편히 쉬어 가는 하루 되세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-004', 'en', 'A Relaxing Day', 'Take it easy and enjoy your day.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-004', 'ja', 'のんびりした一日', '心ゆくまでくつろげる一日を。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-004', 'zh', '轻松的一天', '放轻松，享受今天吧。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-004', 'es', 'Un día tranquilo', 'Tómalo con calma y disfruta tu día.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-004', 'vi', 'Một ngày thư thả', 'Cứ thong thả và tận hưởng ngày hôm nay nhé.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-004', 'pt', 'Um dia tranquilo', 'Vá com calma e aproveite o dia.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-004', 'id', 'Hari yang santai', 'Santai saja dan nikmati harimu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-004', 'fr', 'Une journée tranquille', 'Prenez votre temps et profitez de la journée.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-004', 'th', 'วันที่ผ่อนคลาย', 'ทำตัวสบายๆ และสนุกกับวันนี้')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-004', 'hi', 'आरामदायक दिन', 'आराम से रहें और दिन का आनंद लें।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-004', 'tw', '輕鬆的一天', '放輕鬆，享受今天吧。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-004', 'de', 'Ein entspannter Tag', 'Nimm es gelassen und genieße deinen Tag.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-004', 'it', 'Una giornata di relax', 'Prenditela con calma e goditi la giornata.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-004', 'ru', 'День отдыха', 'Не спешите и наслаждайтесь днём.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-004', 'tr', 'Rahat bir gün', 'Acele etme ve günün tadını çıkar.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-004', 'ms', 'Hari yang santai', 'Bertenanglah dan nikmati hari anda.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-004', 'fil', 'Isang nakakarelaks na araw', 'Dahan-dahan lang at mag-enjoy sa araw mo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-004', 'bn', 'আরামের একটি দিন', 'ধীরে চলুন আর দিনটি উপভোগ করুন।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-004', 'ar', 'يوم للراحة', 'خذ الأمر بهدوء واستمتع بيومك.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('good-day-004', 'background', null, '/cards/theme-gd2-balloons.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('good-day-005', 'good-day', '{"theme":"golden","palette":["#FFF6DC","#F2C14E","#B8860B"],"seed":831495}'::jsonb, '{"font":"jua","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('good-day-005', 'ko', '오늘도 화이팅', '좋은 하루 보내고 저녁에 웃으며 만나요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-005', 'en', 'You Got This Today', 'Have a great day and smile tonight.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-005', 'ja', '今日もファイト', '良い一日を過ごして、夜は笑顔で会おうね。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-005', 'zh', '今天也加油', '祝你今天顺利，晚上笑着见面。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-005', 'es', '¡Hoy puedes con todo!', 'Que tengas un gran día y sonrías esta noche.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-005', 'vi', 'Hôm nay cố lên nhé', 'Chúc một ngày thuận lợi, tối gặp lại với nụ cười.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-005', 'pt', 'Hoje você arrasa', 'Tenha um ótimo dia e sorria à noite.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-005', 'id', 'Semangat hari ini', 'Semoga harimu lancar dan sampai jumpa nanti malam dengan senyum.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-005', 'fr', 'Vous allez assurer', 'Belle journée, et on se retrouve ce soir avec le sourire.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-005', 'th', 'วันนี้สู้ๆ นะ', 'ขอให้วันนี้ราบรื่น แล้วเย็นนี้เจอกันพร้อมรอยยิ้ม')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-005', 'hi', 'आज आप कर लेंगे', 'आज बढ़िया दिन बिताएँ और रात को मुस्कुराएँ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-005', 'tw', '今天也加油', '祝你今天順利，晚上笑著見面。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-005', 'de', 'Du schaffst das heute', 'Hab einen tollen Tag und lächle heute Abend.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-005', 'it', 'Oggi ce la fai', 'Passa una gran giornata e sorridi stasera.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-005', 'ru', 'У вас всё получится сегодня', 'Хорошего дня, а вечером улыбнитесь.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-005', 'tr', 'Bugün yapabilirsin', 'Harika bir gün geçir, akşam gülümse.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-005', 'ms', 'Anda boleh hari ini', 'Semoga hari yang hebat dan tersenyumlah malam ini.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-005', 'fil', 'Kaya mo ''yan ngayon', 'Magkaroon ng magandang araw at ngumiti mamayang gabi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-005', 'bn', 'আজ আপনি পারবেন', 'দারুণ একটি দিন কাটান আর রাতে হাসুন।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-005', 'ar', 'أنت قادر اليوم', 'أتمنى لك يومًا رائعًا وابتسامة الليلة.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('good-day-005', 'background', null, '/cards/theme-gd2-tulips.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('love-001', 'love', '{"theme":"hearts","palette":["#FFE8EE","#FF8FAB","#E63E6D"],"seed":839414}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, true, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('love-001', 'ko', '사랑해요', '언제나 당신을 생각하고 있어요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-001', 'en', 'I Love You', 'You are always on my mind.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-001', 'ja', '愛しています', 'いつもあなたのことを想っています。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-001', 'zh', '我爱你', '我一直都在想着你。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-001', 'es', 'Te quiero', 'Siempre estás en mis pensamientos.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-001', 'vi', 'Yêu bạn thật nhiều', 'Bạn luôn ở trong tâm trí mình.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-001', 'pt', 'Eu te amo', 'Você está sempre nos meus pensamentos.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-001', 'id', 'Aku sayang kamu', 'Kamu selalu ada di pikiranku.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-001', 'fr', 'Je t’aime', 'Tu es toujours dans mes pensées.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-001', 'th', 'รักนะ', 'คิดถึงคุณอยู่เสมอ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-001', 'hi', 'आपसे बहुत प्यार है', 'आप हमेशा मेरे ख़यालों में रहते हैं।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-001', 'tw', '我愛你', '我一直都在想著你。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-001', 'de', 'Ich liebe dich', 'Du bist immer in meinen Gedanken.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-001', 'it', 'Ti amo', 'Sei sempre nei miei pensieri.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-001', 'ru', 'Я люблю тебя', 'Ты всегда в моих мыслях.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-001', 'tr', 'Seni seviyorum', 'Her zaman aklımdasın.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-001', 'ms', 'Saya cintakan awak', 'Awak sentiasa dalam fikiran saya.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-001', 'fil', 'Mahal kita', 'Lagi kang nasa isip ko.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-001', 'bn', 'আমি তোমাকে ভালোবাসি', 'তুমি সবসময় আমার মনে আছ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-001', 'ar', 'أحبك', 'أنت دائمًا في بالي.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('love-001', 'background', null, '/cards/love-001.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('love-002', 'love', '{"theme":"flowers","palette":["#FFF1D6","#FFC857","#F28C8C"],"seed":847333}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, true, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('love-002', 'ko', '사랑을 담아', '당신이 있어 매일이 행복합니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-002', 'en', 'With Love', 'Every day is happy because of you.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-002', 'ja', '愛を込めて', 'あなたがいるから、毎日が幸せです。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-002', 'zh', '满怀爱意', '因为有你，每天都很幸福。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-002', 'es', 'Con amor', 'Cada día es feliz gracias a ti.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-002', 'vi', 'Gửi trọn yêu thương', 'Mỗi ngày đều hạnh phúc vì có bạn.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-002', 'pt', 'Com amor', 'Todo dia é feliz por sua causa.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-002', 'id', 'Dengan cinta', 'Setiap hari bahagia karena kamu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-002', 'fr', 'Avec amour', 'Chaque jour est heureux grâce à toi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-002', 'th', 'ด้วยรัก', 'ทุกวันมีความสุขเพราะมีคุณ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-002', 'hi', 'प्यार सहित', 'आपकी वजह से हर दिन खुशनुमा है।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-002', 'tw', '滿懷愛意', '因為有你，每天都很幸福。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-002', 'de', 'In Liebe', 'Jeder Tag ist wegen dir glücklich.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-002', 'it', 'Con amore', 'Ogni giorno è felice grazie a te.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-002', 'ru', 'С любовью', 'Каждый день счастлив благодаря тебе.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-002', 'tr', 'Sevgiyle', 'Her gün senin sayende mutlu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-002', 'ms', 'Dengan kasih sayang', 'Setiap hari bahagia kerana awak.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-002', 'fil', 'Nang may pagmamahal', 'Masaya ang bawat araw dahil sa iyo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-002', 'bn', 'ভালোবাসায়', 'তোমার জন্য প্রতিটি দিন সুখের।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-002', 'ar', 'بكل حب', 'كل يوم سعيد بفضلك.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('love-002', 'background', null, '/cards/love-002.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('love-003', 'love', '{"theme":"hearts","palette":["#FFE8EE","#FF8FAB","#E63E6D"],"seed":855252}'::jsonb, '{"font":"noto-sans","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('love-003', 'ko', '보고 싶어요', '오늘도 당신이 많이 보고 싶어요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-003', 'en', 'I Miss You', 'I miss you so much today.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-003', 'ja', '会いたいな', '今日もあなたにとても会いたいです。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-003', 'zh', '好想你', '今天也非常想你。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-003', 'es', 'Te extraño', 'Hoy te extraño muchísimo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-003', 'vi', 'Nhớ bạn', 'Hôm nay mình nhớ bạn thật nhiều.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-003', 'pt', 'Saudade de você', 'Hoje estou morrendo de saudade.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-003', 'id', 'Aku rindu kamu', 'Hari ini aku sangat merindukanmu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-003', 'fr', 'Tu me manques', 'Tu me manques tellement aujourd’hui.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-003', 'th', 'คิดถึงนะ', 'วันนี้คิดถึงคุณมากๆ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-003', 'hi', 'आपकी याद आती है', 'आज आपकी बहुत याद आ रही है।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-003', 'tw', '好想你', '今天也非常想你。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-003', 'de', 'Ich vermisse dich', 'Ich vermisse dich heute so sehr.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-003', 'it', 'Mi manchi', 'Oggi mi manchi tantissimo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-003', 'ru', 'Я скучаю', 'Сегодня я так по тебе скучаю.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-003', 'tr', 'Seni özlüyorum', 'Bugün seni çok özledim.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-003', 'ms', 'Saya rindu awak', 'Saya sangat rindukan awak hari ini.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-003', 'fil', 'Miss na kita', 'Miss na miss na kita ngayon.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-003', 'bn', 'তোমাকে মিস করি', 'আজ তোমাকে খুব মিস করছি।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-003', 'ar', 'أشتاق إليك', 'اشتقت إليك كثيرًا اليوم.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('love-003', 'background', null, '/cards/theme-love2-heartcloud.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('love-004', 'love', '{"theme":"watercolor","palette":["#FDF2E9","#F8C8A8","#A8D8EA"],"seed":863171}'::jsonb, '{"font":"gowun","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('love-004', 'ko', '소중한 당신', '당신은 나의 가장 큰 행복입니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-004', 'en', 'My Dearest', 'You are my greatest happiness.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-004', 'ja', '大切なあなた', 'あなたは私のいちばんの幸せです。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-004', 'zh', '我最爱的你', '你是我最大的幸福。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-004', 'es', 'Mi amor', 'Eres mi mayor felicidad.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-004', 'vi', 'Người thương', 'Bạn là hạnh phúc lớn nhất của mình.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-004', 'pt', 'Meu amor', 'Você é a minha maior felicidade.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-004', 'id', 'Kesayanganku', 'Kamu adalah kebahagiaan terbesarku.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-004', 'fr', 'Mon amour', 'Tu es mon plus grand bonheur.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-004', 'th', 'ที่รัก', 'คุณคือความสุขที่ยิ่งใหญ่ที่สุดของฉัน')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-004', 'hi', 'मेरे सबसे प्यारे', 'आप ही मेरी सबसे बड़ी खुशी हैं।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-004', 'tw', '我最愛的你', '你是我最大的幸福。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-004', 'de', 'Mein Liebster', 'Du bist mein größtes Glück.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-004', 'it', 'Mio carissimo', 'Sei la mia più grande felicità.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-004', 'ru', 'Мой дорогой', 'Ты — моё самое большое счастье.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-004', 'tr', 'Biricik sevgilim', 'Sen benim en büyük mutluluğumsun.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-004', 'ms', 'Sayangku', 'Awak kebahagiaan terbesar saya.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-004', 'fil', 'Mahal ko', 'Ikaw ang pinakamalaki kong kaligayahan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-004', 'bn', 'প্রিয়তম', 'তুমি আমার সবচেয়ে বড় সুখ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-004', 'ar', 'يا حبيبي', 'أنت أعظم سعادة لي.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('love-004', 'background', null, '/cards/theme-love2-lattes.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('love-005', 'love', '{"theme":"hearts","palette":["#FFE8EE","#FF8FAB","#E63E6D"],"seed":871090}'::jsonb, '{"font":"jua","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('love-005', 'ko', '늘 고맙고 사랑해요', '곁에 있어 줘서 정말 고마워요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-005', 'en', 'Thank You, My Love', 'Thank you for being by my side.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-005', 'ja', 'いつもありがとう、大好き', 'そばにいてくれて本当にありがとう。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-005', 'zh', '谢谢你，亲爱的', '谢谢你一直在我身边。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-005', 'es', 'Gracias, mi amor', 'Gracias por estar a mi lado.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-005', 'vi', 'Cảm ơn người thương', 'Cảm ơn vì đã luôn ở bên mình.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-005', 'pt', 'Obrigado, meu amor', 'Obrigado por estar ao meu lado.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-005', 'id', 'Terima kasih, sayang', 'Terima kasih sudah selalu di sisiku.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-005', 'fr', 'Merci, mon amour', 'Merci d’être à mes côtés.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-005', 'th', 'ขอบคุณนะที่รัก', 'ขอบคุณที่อยู่ข้างกันเสมอ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-005', 'hi', 'शुक्रिया, मेरे प्यार', 'मेरे साथ रहने के लिए शुक्रिया।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-005', 'tw', '謝謝你，親愛的', '謝謝你一直在我身邊。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-005', 'de', 'Danke, mein Schatz', 'Danke, dass du an meiner Seite bist.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-005', 'it', 'Grazie, amore mio', 'Grazie di essere al mio fianco.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-005', 'ru', 'Спасибо, любимый', 'Спасибо, что ты рядом.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-005', 'tr', 'Teşekkürler, aşkım', 'Yanımda olduğun için teşekkürler.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-005', 'ms', 'Terima kasih, sayang', 'Terima kasih kerana berada di sisi saya.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-005', 'fil', 'Salamat, mahal ko', 'Salamat sa pagiging nasa tabi ko.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-005', 'bn', 'ধন্যবাদ, আমার প্রিয়', 'আমার পাশে থাকার জন্য ধন্যবাদ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-005', 'ar', 'شكرًا يا حبيبي', 'شكرًا لوجودك بجانبي.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('love-005', 'background', null, '/cards/theme-love2-bouquet.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('friendship-001', 'friendship', '{"theme":"flowers","palette":["#FFE4EC","#F7A8C0","#E85D8A"],"seed":879009}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, true, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('friendship-001', 'ko', '친구야, 고마워', '늘 곁에 있어 줘서 든든해.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-001', 'en', 'Thank You, Friend', 'I am grateful you are always there.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-001', 'ja', 'ありがとう、友よ', 'いつもそばにいてくれて心強いよ。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-001', 'zh', '谢谢你，朋友', '有你一直在身边，我很安心。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-001', 'es', 'Gracias, amigo', 'Qué bueno que siempre estás ahí.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-001', 'vi', 'Cảm ơn nhé, bạn', 'Có bạn luôn bên cạnh, mình thấy thật vững lòng.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-001', 'pt', 'Obrigado, amigo', 'Que bom que você está sempre por perto.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-001', 'id', 'Terima kasih, sobat', 'Senang rasanya kamu selalu ada.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-001', 'fr', 'Merci, mon ami', 'Merci d’être toujours là pour moi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-001', 'th', 'ขอบคุณนะเพื่อน', 'อุ่นใจที่มีเธออยู่ข้างๆ เสมอ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-001', 'hi', 'शुक्रिया, दोस्त', 'तुम हमेशा साथ रहते हो, इसका आभारी हूँ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-001', 'tw', '謝謝你，朋友', '有你一直在身邊，我很安心。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-001', 'de', 'Danke, Freund', 'Ich bin dankbar, dass du immer da bist.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-001', 'it', 'Grazie, amico', 'Sono grato che tu ci sia sempre.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-001', 'ru', 'Спасибо, друг', 'Я благодарен, что ты всегда рядом.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-001', 'tr', 'Teşekkürler, dostum', 'Her zaman yanımda olduğun için minnettarım.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-001', 'ms', 'Terima kasih, sahabat', 'Saya bersyukur awak sentiasa ada.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-001', 'fil', 'Salamat, kaibigan', 'Nagpapasalamat ako na lagi kang nariyan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-001', 'bn', 'ধন্যবাদ, বন্ধু', 'তুমি সবসময় পাশে আছ বলে আমি কৃতজ্ঞ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-001', 'ar', 'شكرًا يا صديقي', 'ممتن لأنك دائمًا موجود.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('friendship-001', 'background', null, '/cards/friendship-001.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('friendship-002', 'friendship', '{"theme":"animal","palette":["#EAF6FF","#9CC9EE","#5B4636"],"seed":886928}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, true, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('friendship-002', 'ko', '우리 우정 영원히', '오랜 친구가 최고의 선물이야.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-002', 'en', 'Friends Forever', 'An old friend is the best gift.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-002', 'ja', '友情よ永遠に', '古い友達は最高の贈り物。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-002', 'zh', '友谊长存', '老朋友是最好的礼物。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-002', 'es', 'Amigos para siempre', 'Un viejo amigo es el mejor regalo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-002', 'vi', 'Bạn bè mãi mãi', 'Bạn cũ là món quà quý nhất.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-002', 'pt', 'Amigos para sempre', 'Um velho amigo é o melhor presente.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-002', 'id', 'Sahabat selamanya', 'Teman lama adalah hadiah terbaik.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-002', 'fr', 'Amis pour toujours', 'Un vieil ami est le plus beau des cadeaux.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-002', 'th', 'เพื่อนกันตลอดไป', 'เพื่อนเก่าคือของขวัญที่ดีที่สุด')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-002', 'hi', 'हमेशा के दोस्त', 'पुराना दोस्त सबसे अच्छा तोहफ़ा है।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-002', 'tw', '友誼長存', '老朋友是最好的禮物。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-002', 'de', 'Freunde für immer', 'Ein alter Freund ist das schönste Geschenk.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-002', 'it', 'Amici per sempre', 'Un vecchio amico è il regalo più bello.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-002', 'ru', 'Друзья навсегда', 'Старый друг — лучший подарок.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-002', 'tr', 'Sonsuza dek dostuz', 'Eski bir dost en güzel hediyedir.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-002', 'ms', 'Sahabat selamanya', 'Sahabat lama ialah hadiah terbaik.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-002', 'fil', 'Magkaibigan magpakailanman', 'Ang matandang kaibigan ang pinakamagandang regalo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-002', 'bn', 'চিরকালের বন্ধু', 'পুরোনো বন্ধু সবচেয়ে সুন্দর উপহার।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-002', 'ar', 'أصدقاء إلى الأبد', 'الصديق القديم أفضل هدية.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('friendship-002', 'background', null, '/cards/friendship-002.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('friendship-003', 'friendship', '{"theme":"coffee","palette":["#F3E3CF","#C69C6D","#7B4A2A"],"seed":894847}'::jsonb, '{"font":"noto-sans","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('friendship-003', 'ko', '보고 싶다, 친구야', '조만간 차 한잔 하자.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-003', 'en', 'Miss You, Friend', 'Let us catch up over tea soon.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-003', 'ja', '会いたいな', '近いうちにお茶しようね。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-003', 'zh', '想你了，朋友', '改天一起喝杯茶吧。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-003', 'es', 'Te extraño, amigo', 'Tomemos un café pronto.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-003', 'vi', 'Nhớ bạn quá', 'Sớm hẹn nhau đi uống trà nhé.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-003', 'pt', 'Saudade, amigo', 'Vamos tomar um café em breve.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-003', 'id', 'Kangen, sobat', 'Yuk ngopi bareng sebentar lagi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-003', 'fr', 'Tu me manques', 'Prenons un café bientôt.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-003', 'th', 'คิดถึงนะเพื่อน', 'ไว้ไปนั่งจิบชากันนะ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-003', 'hi', 'याद आती है, दोस्त', 'जल्द ही चाय पर मिलते हैं।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-003', 'tw', '想你了，朋友', '改天一起喝杯茶吧。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-003', 'de', 'Ich vermisse dich, Freund', 'Lass uns bald bei einem Tee quatschen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-003', 'it', 'Mi manchi, amico', 'Presto ci vediamo per un tè e due chiacchiere.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-003', 'ru', 'Скучаю, друг', 'Давай скоро встретимся за чаем.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-003', 'tr', 'Özledim, dostum', 'Yakında çay eşliğinde sohbet edelim.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-003', 'ms', 'Rindu awak, sahabat', 'Mari berbual bersama teh tidak lama lagi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-003', 'fil', 'Miss na kita, kaibigan', 'Magkuwentuhan tayo sa tsaa sa lalong madaling panahon.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-003', 'bn', 'মিস করি, বন্ধু', 'চলো শিগগিরই চা খেতে খেতে আড্ডা দিই।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-003', 'ar', 'اشتقت إليك يا صديقي', 'لنلتقِ قريبًا على فنجان شاي.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('friendship-003', 'background', null, '/cards/theme-friendship2-picnic.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('friendship-004', 'friendship', '{"theme":"watercolor","palette":["#FDF2E9","#F8C8A8","#A8D8EA"],"seed":902766}'::jsonb, '{"font":"gowun","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('friendship-004', 'ko', '좋은 친구', '너와 함께라서 웃을 일이 많아.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-004', 'en', 'Good Friends', 'With you, there is always a reason to smile.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-004', 'ja', 'いい友達', '君と一緒だと、笑うことがたくさんあるよ。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-004', 'zh', '好朋友', '和你在一起，总有开心的事。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-004', 'es', 'Buenos amigos', 'Contigo siempre hay motivos para sonreír.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-004', 'vi', 'Bạn tốt', 'Bên bạn lúc nào cũng có chuyện để cười.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-004', 'pt', 'Bons amigos', 'Com você sempre há motivo para sorrir.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-004', 'id', 'Teman baik', 'Bersamamu selalu ada alasan untuk tersenyum.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-004', 'fr', 'De bons amis', 'Avec toi, il y a toujours une raison de sourire.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-004', 'th', 'เพื่อนที่ดี', 'อยู่กับเธอแล้วมีเรื่องให้ยิ้มเสมอ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-004', 'hi', 'अच्छे दोस्त', 'तुम्हारे साथ मुस्कुराने की हमेशा वजह होती है।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-004', 'tw', '好朋友', '和你在一起，總有開心的事。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-004', 'de', 'Gute Freunde', 'Mit dir gibt es immer einen Grund zu lächeln.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-004', 'it', 'Buoni amici', 'Con te c’è sempre un motivo per sorridere.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-004', 'ru', 'Хорошие друзья', 'С тобой всегда есть повод улыбнуться.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-004', 'tr', 'İyi dostlar', 'Seninle gülümsemek için hep bir sebep var.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-004', 'ms', 'Sahabat yang baik', 'Bersama awak sentiasa ada sebab untuk tersenyum.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-004', 'fil', 'Mabubuting kaibigan', 'Kasama ka, lagi may dahilan para ngumiti.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-004', 'bn', 'ভালো বন্ধু', 'তোমার সঙ্গে হাসার কারণ সবসময় থাকে।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-004', 'ar', 'أصدقاء طيبون', 'معك دائمًا ثمة سبب للابتسام.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('friendship-004', 'background', null, '/cards/theme-friendship2-bicycles.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('friendship-005', 'friendship', '{"theme":"nature","palette":["#CDEFD8","#7CC49A","#3E8E63"],"seed":910685}'::jsonb, '{"font":"jua","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('friendship-005', 'ko', '친구에게', '오늘도 행복한 하루 보내길 바라.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-005', 'en', 'To My Friend', 'Wishing you a happy day today.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-005', 'ja', '友達へ', '今日も幸せな一日になりますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-005', 'zh', '致我的朋友', '祝你今天过得开心。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-005', 'es', 'Para mi amigo', 'Que tengas un día feliz.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-005', 'vi', 'Gửi bạn của mình', 'Chúc bạn hôm nay thật vui.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-005', 'pt', 'Para meu amigo', 'Tenha um dia feliz.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-005', 'id', 'Untuk sahabatku', 'Semoga harimu bahagia.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-005', 'fr', 'À mon ami', 'Je te souhaite une belle journée.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-005', 'th', 'ถึงเพื่อนรัก', 'ขอให้วันนี้มีความสุขนะ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-005', 'hi', 'मेरे दोस्त के लिए', 'आज का दिन खुशियों भरा हो।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-005', 'tw', '致我的朋友', '祝你今天過得開心。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-005', 'de', 'Für meinen Freund', 'Ich wünsche dir heute einen glücklichen Tag.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-005', 'it', 'Al mio amico', 'Ti auguro una felice giornata.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-005', 'ru', 'Моему другу', 'Желаю тебе счастливого дня.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-005', 'tr', 'Dostuma', 'Bugün sana mutlu bir gün diliyorum.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-005', 'ms', 'Untuk sahabat saya', 'Semoga awak berbahagia hari ini.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-005', 'fil', 'Para sa aking kaibigan', 'Nais ko ang masayang araw para sa iyo ngayon.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-005', 'bn', 'আমার বন্ধুকে', 'আজ তোমার সুখের দিন কামনা করি।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-005', 'ar', 'إلى صديقي', 'أتمنى لك يومًا سعيدًا اليوم.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('friendship-005', 'background', null, '/cards/theme-friendship2-puppies.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('cheer-001', 'cheer', '{"theme":"golden","palette":["#FFF6DC","#F2C14E","#B8860B"],"seed":918604}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#3B2A14","position":"top","panel":true}'::jsonb, true, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('cheer-001', 'ko', '힘내세요!', '당신은 잘 해낼 수 있어요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-001', 'en', 'You Can Do It!', 'I believe in you.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-001', 'ja', 'がんばって！', 'あなたならきっとできます。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-001', 'zh', '加油！', '我相信你一定能做到。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-001', 'es', '¡Tú puedes!', 'Creo en ti.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-001', 'vi', 'Cố lên!', 'Mình tin bạn làm được.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-001', 'pt', 'Você consegue!', 'Eu acredito em você.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-001', 'id', 'Kamu pasti bisa!', 'Aku percaya padamu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-001', 'fr', 'Vous pouvez le faire !', 'Je crois en vous.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-001', 'th', 'สู้ๆ นะ', 'เชื่อว่าคุณทำได้')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-001', 'hi', 'आप कर सकते हैं!', 'मुझे आप पर पूरा भरोसा है।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-001', 'tw', '加油！', '我相信你一定能做到。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-001', 'de', 'Du schaffst das!', 'Ich glaube an dich.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-001', 'it', 'Ce la puoi fare!', 'Credo in te.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-001', 'ru', 'Ты справишься!', 'Я в тебя верю.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-001', 'tr', 'Yapabilirsin!', 'Sana inanıyorum.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-001', 'ms', 'Awak boleh!', 'Saya percaya pada awak.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-001', 'fil', 'Kaya mo ''yan!', 'Naniniwala ako sa iyo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-001', 'bn', 'তুমি পারবে!', 'আমি তোমাকে বিশ্বাস করি।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-001', 'ar', 'أنت قادر!', 'أؤمن بك.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('cheer-001', 'background', null, '/cards/photo-ch-summit.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Photo-style sample generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('cheer-002', 'cheer', '{"theme":"sunrise","palette":["#F9D976","#F39F86","#E9A23B"],"seed":926523}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, true, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('cheer-002', 'ko', '응원합니다', '당신의 모든 도전을 응원해요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-002', 'en', 'Cheering for You', 'I support every step you take.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-002', 'ja', '応援しています', 'あなたのすべての挑戦を応援しています。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-002', 'zh', '为你加油', '支持你的每一次挑战。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-002', 'es', 'Te apoyo', 'Te apoyo en cada paso que das.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-002', 'vi', 'Luôn cổ vũ bạn', 'Ủng hộ bạn trong mọi thử thách.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-002', 'pt', 'Torcendo por você', 'Apoio cada passo que você dá.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-002', 'id', 'Aku mendukungmu', 'Aku mendukung setiap langkahmu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-002', 'fr', 'Je vous encourage', 'Je vous soutiens à chaque pas.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-002', 'th', 'เป็นกำลังใจให้', 'สนับสนุนทุกก้าวของคุณ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-002', 'hi', 'आपके साथ हैं', 'आपके हर क़दम पर आपका साथ है।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-002', 'tw', '為你加油', '支援你的每一次挑戰。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-002', 'de', 'Ich drücke dir die Daumen', 'Ich unterstütze jeden deiner Schritte.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-002', 'it', 'Faccio il tifo per te', 'Sostengo ogni tuo passo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-002', 'ru', 'Болею за тебя', 'Я поддерживаю каждый твой шаг.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-002', 'tr', 'Senin için tezahürat yapıyorum', 'Attığın her adımı destekliyorum.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-002', 'ms', 'Menyokong awak', 'Saya menyokong setiap langkah awak.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-002', 'fil', 'Sinusuportahan kita', 'Sinusuportahan ko ang bawat hakbang mo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-002', 'bn', 'তোমার জন্য শুভকামনা', 'তোমার প্রতিটি পদক্ষেপে আমি পাশে আছি।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-002', 'ar', 'أشجعك', 'أدعم كل خطوة تخطوها.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('cheer-002', 'background', null, '/cards/cheer-002.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('cheer-003', 'cheer', '{"theme":"clover","palette":["#EAF8E6","#6BBF59","#2E7D32"],"seed":934442}'::jsonb, '{"font":"noto-sans","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('cheer-003', 'ko', '조금만 더 힘내요', '좋은 날이 곧 찾아올 거예요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-003', 'en', 'Hang In There', 'Better days are coming soon.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-003', 'ja', 'あと少しがんばろう', 'きっといい日がやってきます。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-003', 'zh', '再坚持一下', '好日子很快就会来。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-003', 'es', 'Aguanta un poco más', 'Vienen días mejores.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-003', 'vi', 'Cố thêm chút nữa', 'Những ngày tốt đẹp sắp đến rồi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-003', 'pt', 'Aguente firme', 'Dias melhores estão chegando.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-003', 'id', 'Bertahanlah sedikit lagi', 'Hari yang lebih baik akan segera datang.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-003', 'fr', 'Tenez bon', 'Des jours meilleurs arrivent.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-003', 'th', 'อดทนอีกนิดนะ', 'วันดีๆ กำลังจะมา')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-003', 'hi', 'हिम्मत रखें', 'अच्छे दिन जल्द ही आने वाले हैं।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-003', 'tw', '再堅持一下', '好日子很快就會來。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-003', 'de', 'Halte durch', 'Bessere Tage kommen bald.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-003', 'it', 'Tieni duro', 'Giorni migliori arriveranno presto.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-003', 'ru', 'Держись', 'Лучшие дни скоро придут.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-003', 'tr', 'Dayan', 'Daha güzel günler yakında geliyor.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-003', 'ms', 'Bertahanlah', 'Hari-hari yang lebih baik akan tiba tidak lama lagi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-003', 'fil', 'Kapit lang', 'Malapit nang dumating ang mas magagandang araw.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-003', 'bn', 'লেগে থাকো', 'ভালো দিন শিগগিরই আসছে।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-003', 'ar', 'اصبر وتمسك', 'أيام أفضل قادمة قريبًا.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('cheer-003', 'background', null, '/cards/theme-ch-summit.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('cheer-004', 'cheer', '{"theme":"golden","palette":["#2B2116","#E9A23B","#FFD27A"],"seed":942361}'::jsonb, '{"font":"gowun","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('cheer-004', 'ko', '당신을 믿어요', '지금처럼만 하면 충분해요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-004', 'en', 'I Believe in You', 'Just keep going — you are doing great.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-004', 'ja', 'あなたを信じています', '今のままで十分ですよ。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-004', 'zh', '我相信你', '就这样继续努力，你已经很棒了。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-004', 'es', 'Creo en ti', 'Sigue así, lo estás haciendo genial.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-004', 'vi', 'Mình tin bạn', 'Cứ tiếp tục như vậy, bạn đang làm rất tốt.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-004', 'pt', 'Acredito em você', 'Continue assim, você está indo muito bem.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-004', 'id', 'Aku percaya padamu', 'Terus seperti ini, kamu sudah hebat.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-004', 'fr', 'Je crois en vous', 'Continuez comme ça, vous faites du très bon travail.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-004', 'th', 'เชื่อในตัวคุณ', 'ทำแบบนี้ต่อไป คุณเก่งมากแล้ว')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-004', 'hi', 'आप पर भरोसा है', 'बस चलते रहिए, आप बहुत अच्छा कर रहे हैं।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-004', 'tw', '我相信你', '就這樣繼續努力，你已經很棒了。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-004', 'de', 'Ich glaube an dich', 'Mach einfach weiter – du machst das großartig.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-004', 'it', 'Credo in te', 'Continua così: stai andando alla grande.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-004', 'ru', 'Я верю в тебя', 'Просто иди вперёд — у тебя отлично получается.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-004', 'tr', 'Sana inanıyorum', 'Devam et — harika gidiyorsun.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-004', 'ms', 'Saya percaya pada awak', 'Teruskan — awak buat dengan hebat.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-004', 'fil', 'Naniniwala ako sa iyo', 'Magpatuloy ka lang — napakagaling mo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-004', 'bn', 'আমি তোমাকে বিশ্বাস করি', 'এগিয়ে যাও — তুমি দারুণ করছ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-004', 'ar', 'أؤمن بك', 'واصل — أنت تقوم بعمل رائع.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('cheer-004', 'background', null, '/cards/theme-ch-kite.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('cheer-005', 'cheer', '{"theme":"sunrise","palette":["#F9D976","#F39F86","#E9A23B"],"seed":950280}'::jsonb, '{"font":"jua","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('cheer-005', 'ko', '파이팅!', '오늘도 당신의 꿈을 향해!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-005', 'en', 'Go for It!', 'Keep reaching for your dreams!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-005', 'ja', 'ファイト！', '今日も夢に向かって！')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-005', 'zh', '冲啊！', '今天也朝着梦想前进！')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-005', 'es', '¡Adelante!', '¡Sigue persiguiendo tus sueños!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-005', 'vi', 'Tiến lên!', 'Hôm nay cũng hướng tới ước mơ nhé!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-005', 'pt', 'Vai lá!', 'Continue correndo atrás dos seus sonhos!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-005', 'id', 'Ayo!', 'Terus kejar impianmu!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-005', 'fr', 'Foncez !', 'Continuez à suivre vos rêves !')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-005', 'th', 'ลุยเลย', 'ไล่ตามความฝันต่อไปนะ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-005', 'hi', 'आगे बढ़िए!', 'अपने सपनों की ओर बढ़ते रहिए!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-005', 'tw', '衝啊！', '今天也朝著夢想前進！')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-005', 'de', 'Los geht’s!', 'Greif weiter nach deinen Träumen!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-005', 'it', 'Vai avanti!', 'Continua a inseguire i tuoi sogni!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-005', 'ru', 'Вперёд!', 'Продолжай тянуться к своим мечтам!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-005', 'tr', 'Hadi bakalım!', 'Hayallerine uzanmaya devam et!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-005', 'ms', 'Teruskan!', 'Teruslah mengejar impian awak!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-005', 'fil', 'Sige lang!', 'Ituloy mo ang pag-abot sa mga pangarap mo!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-005', 'bn', 'এগিয়ে যাও!', 'স্বপ্নের পেছনে ছুটতে থাকো!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-005', 'ar', 'هيا إلى الأمام!', 'واصل السعي نحو أحلامك!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('cheer-005', 'background', null, '/cards/theme-ch-sprout.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('comfort-001', 'comfort', '{"theme":"watercolor","palette":["#FDF2E9","#F8C8A8","#A8D8EA"],"seed":958199}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#FFFFFF","position":"top","panel":true}'::jsonb, true, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('comfort-001', 'ko', '괜찮아요', '힘든 날도 지나가요. 곁에 있을게요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-001', 'en', 'It Will Be Okay', 'Hard days pass. I am here for you.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-001', 'ja', '大丈夫だよ', 'つらい日もきっと過ぎていく。そばにいるよ。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-001', 'zh', '会好起来的', '难熬的日子总会过去，我在你身边。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-001', 'es', 'Todo estará bien', 'Los días difíciles pasan. Estoy aquí para ti.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-001', 'vi', 'Sẽ ổn thôi', 'Ngày khó khăn rồi sẽ qua. Mình luôn ở đây.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-001', 'pt', 'Vai ficar tudo bem', 'Dias difíceis passam. Estou aqui com você.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-001', 'id', 'Semua akan baik-baik saja', 'Hari yang berat pasti berlalu. Aku ada di sini.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-001', 'fr', 'Tout ira bien', 'Les jours difficiles passent. Je suis là.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-001', 'th', 'ทุกอย่างจะดีขึ้น', 'วันที่ยากลำบากจะผ่านไป ฉันอยู่ตรงนี้')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-001', 'hi', 'सब ठीक हो जाएगा', 'मुश्किल दिन भी गुज़र जाते हैं। मैं आपके साथ हूँ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-001', 'tw', '會好起來的', '難熬的日子總會過去，我在你身邊。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-001', 'de', 'Es wird gut', 'Schwere Tage gehen vorüber. Ich bin für dich da.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-001', 'it', 'Andrà tutto bene', 'I giorni difficili passano. Io ci sono per te.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-001', 'ru', 'Всё будет хорошо', 'Трудные дни проходят. Я рядом.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-001', 'tr', 'Her şey yoluna girecek', 'Zor günler geçer. Senin için buradayım.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-001', 'ms', 'Semuanya akan baik-baik saja', 'Hari yang sukar akan berlalu. Saya ada untuk awak.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-001', 'fil', 'Magiging maayos din ang lahat', 'Lumilipas ang mahihirap na araw. Nandito ako para sa iyo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-001', 'bn', 'সব ঠিক হয়ে যাবে', 'কঠিন দিন কেটে যায়। আমি তোমার পাশে আছি।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-001', 'ar', 'سيكون كل شيء بخير', 'الأيام الصعبة تمر. أنا بجانبك.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('comfort-001', 'background', null, '/cards/photo-cf-rain.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Photo-style sample generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('comfort-002', 'comfort', '{"theme":"nature","palette":["#D7ECFF","#8FC1E8","#4E8C5E"],"seed":966118}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, true, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('comfort-002', 'ko', '토닥토닥', '오늘 하루 정말 수고 많았어요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-002', 'en', 'There, There', 'You did so well today.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-002', 'ja', 'よしよし', '今日は本当によくがんばったね。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-002', 'zh', '抱抱你', '今天你真的很努力了。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-002', 'es', 'Ya, ya', 'Hoy lo hiciste muy bien.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-002', 'vi', 'Vỗ về bạn', 'Hôm nay bạn đã cố gắng nhiều rồi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-002', 'pt', 'Calma, calma', 'Você foi muito bem hoje.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-002', 'id', 'Sini, sini', 'Hari ini kamu sudah berjuang dengan baik.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-002', 'fr', 'Là, là', 'Vous avez été très courageux aujourd’hui.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-002', 'th', 'ไม่เป็นไรนะ', 'วันนี้เก่งมากแล้ว')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-002', 'hi', 'कोई बात नहीं', 'आज आपने बहुत अच्छा किया।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-002', 'tw', '抱抱你', '今天你真的很努力了。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-002', 'de', 'Alles gut', 'Du hast heute so viel geschafft.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-002', 'it', 'Su, su', 'Oggi sei stato bravissimo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-002', 'ru', 'Ну-ну', 'Ты сегодня так хорошо справился.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-002', 'tr', 'Tamam, tamam', 'Bugün çok iyi iş çıkardın.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-002', 'ms', 'Sabarlah', 'Awak sudah berusaha dengan baik hari ini.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-002', 'fil', 'Tahan na', 'Napakagaling mo ngayong araw.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-002', 'bn', 'আহা, থাক', 'আজ তুমি অনেক ভালো করেছ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-002', 'ar', 'هوّن عليك', 'لقد أبليت بلاءً حسنًا اليوم.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('comfort-002', 'background', null, '/cards/comfort-002.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('comfort-003', 'comfort', '{"theme":"simple","palette":["#FFFCF5","#E9A23B","#B9761A"],"seed":974037}'::jsonb, '{"font":"noto-sans","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('comfort-003', 'ko', '위로를 전해요', '마음이 조금이나마 편안해지길 바랍니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-003', 'en', 'Sending Comfort', 'I hope your heart feels a little lighter.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-003', 'ja', 'なぐさめを込めて', '少しでも心が軽くなりますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-003', 'zh', '送上安慰', '希望你的心能轻松一些。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-003', 'es', 'Te envío consuelo', 'Ojalá tu corazón se sienta un poco más ligero.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-003', 'vi', 'Gửi lời an ủi', 'Mong lòng bạn nhẹ nhõm hơn một chút.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-003', 'pt', 'Enviando conforto', 'Espero que seu coração fique um pouco mais leve.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-003', 'id', 'Kukirim penghiburan', 'Semoga hatimu sedikit lebih ringan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-003', 'fr', 'Tout mon réconfort', 'J’espère que votre cœur se sentira un peu plus léger.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-003', 'th', 'ส่งกำลังใจให้', 'ขอให้ใจของคุณเบาลงสักนิด')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-003', 'hi', 'सांत्वना भेज रहे हैं', 'आपका मन थोड़ा हल्का हो जाए।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-003', 'tw', '送上安慰', '希望你的心能輕鬆一些。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-003', 'de', 'Ich schicke dir Trost', 'Ich hoffe, dein Herz fühlt sich ein bisschen leichter an.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-003', 'it', 'Ti mando conforto', 'Spero che il tuo cuore si senta un po’ più leggero.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-003', 'ru', 'Посылаю утешение', 'Надеюсь, на сердце станет чуточку легче.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-003', 'tr', 'Teselli gönderiyorum', 'Umarım kalbin biraz hafifler.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-003', 'ms', 'Menghantar penghiburan', 'Saya harap hati awak terasa lebih ringan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-003', 'fil', 'Nagpapadala ng ginhawa', 'Sana''y gumaan nang kaunti ang puso mo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-003', 'bn', 'সান্ত্বনা পাঠাচ্ছি', 'আশা করি তোমার মন একটু হালকা হবে।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-003', 'ar', 'أرسل لك العزاء', 'آمل أن يخفّ ثقل قلبك قليلًا.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('comfort-003', 'background', null, '/cards/theme-cf-candle.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('comfort-004', 'comfort', '{"theme":"sea","palette":["#D8F1FF","#7FC8F8","#2E86C1"],"seed":981956}'::jsonb, '{"font":"gowun","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('comfort-004', 'ko', '함께할게요', '혼자가 아니에요. 언제든 이야기해요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-004', 'en', 'You Are Not Alone', 'I am always here to listen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-004', 'ja', 'ひとりじゃないよ', 'いつでも話を聞くからね。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-004', 'zh', '你并不孤单', '我随时愿意听你说。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-004', 'es', 'No estás solo', 'Siempre estoy aquí para escucharte.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-004', 'vi', 'Bạn không một mình', 'Mình luôn sẵn sàng lắng nghe.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-004', 'pt', 'Você não está sozinho', 'Estou sempre aqui para ouvir.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-004', 'id', 'Kamu tidak sendiri', 'Aku selalu siap mendengarkan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-004', 'fr', 'Vous n’êtes pas seul', 'Je suis toujours là pour vous écouter.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-004', 'th', 'คุณไม่ได้อยู่คนเดียว', 'พร้อมรับฟังเสมอ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-004', 'hi', 'आप अकेले नहीं हैं', 'आपकी बात सुनने के लिए मैं हमेशा हूँ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-004', 'tw', '你並不孤單', '我隨時願意聽你說。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-004', 'de', 'Du bist nicht allein', 'Ich höre dir jederzeit zu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-004', 'it', 'Non sei solo', 'Sono sempre qui ad ascoltarti.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-004', 'ru', 'Ты не один', 'Я всегда готов выслушать.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-004', 'tr', 'Yalnız değilsin', 'Dinlemek için her zaman buradayım.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-004', 'ms', 'Awak tidak keseorangan', 'Saya sentiasa di sini untuk mendengar.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-004', 'fil', 'Hindi ka nag-iisa', 'Lagi akong nandito para making.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-004', 'bn', 'তুমি একা নও', 'শোনার জন্য আমি সবসময় আছি।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-004', 'ar', 'أنت لست وحدك', 'أنا دائمًا هنا لأسمعك.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('comfort-004', 'background', null, '/cards/theme-cf-willow.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('comfort-005', 'comfort', '{"theme":"watercolor","palette":["#F4F1FF","#C7B8F5","#F9C6D3"],"seed":989875}'::jsonb, '{"font":"jua","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('comfort-005', 'ko', '따뜻한 마음을', '당신을 위해 기도합니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-005', 'en', 'Thinking of You', 'Keeping you in my thoughts and prayers.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-005', 'ja', 'あなたを想って', 'あなたのために祈っています。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-005', 'zh', '想着你', '我会一直为你祈祷。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-005', 'es', 'Pienso en ti', 'Te tengo presente en mis pensamientos y oraciones.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-005', 'vi', 'Nghĩ về bạn', 'Mình luôn cầu nguyện cho bạn.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-005', 'pt', 'Pensando em você', 'Você está nos meus pensamentos e orações.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-005', 'id', 'Memikirkanmu', 'Kamu selalu ada dalam pikiran dan doaku.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-005', 'fr', 'Je pense à vous', 'Vous êtes dans mes pensées et mes prières.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-005', 'th', 'คิดถึงคุณ', 'ส่งความห่วงใยและคำอธิษฐานให้คุณ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-005', 'hi', 'आपको याद कर रहे हैं', 'आप हमारी प्रार्थनाओं में हैं।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-005', 'tw', '想著你', '我會一直為你祈禱。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-005', 'de', 'Ich denke an dich', 'Du bist in meinen Gedanken und Gebeten.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-005', 'it', 'Ti penso', 'Ti tengo nei miei pensieri e nelle mie preghiere.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-005', 'ru', 'Думаю о тебе', 'Ты в моих мыслях и молитвах.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-005', 'tr', 'Seni düşünüyorum', 'Seni düşüncelerimde ve dualarımda tutuyorum.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-005', 'ms', 'Memikirkan awak', 'Awak ada dalam fikiran dan doa saya.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-005', 'fil', 'Iniisip kita', 'Nasa isip at panalangin kita.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-005', 'bn', 'তোমার কথা ভাবছি', 'তুমি আমার ভাবনা ও প্রার্থনায় আছ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-005', 'ar', 'أفكر فيك', 'أنت في أفكاري ودعائي.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('comfort-005', 'background', null, '/cards/theme-cf-sunray.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('celebrate-001', 'celebrate', '{"theme":"cake","palette":["#FFF0F5","#FFB6C1","#8E7CC3"],"seed":997794}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true,"style":"frame"}'::jsonb, true, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('celebrate-001', 'ko', '축하합니다!', '정말 기쁜 소식이에요. 진심으로 축하해요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-001', 'en', 'Congratulations!', 'What wonderful news — congratulations!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-001', 'ja', 'おめでとうございます！', 'とてもうれしい知らせです。心からおめでとう。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-001', 'zh', '恭喜！', '真是好消息，衷心祝贺你。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-001', 'es', '¡Felicidades!', '¡Qué gran noticia! Te felicito de corazón.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-001', 'vi', 'Chúc mừng!', 'Tin vui quá! Chân thành chúc mừng bạn.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-001', 'pt', 'Parabéns!', 'Que notícia maravilhosa! Parabéns de coração.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-001', 'id', 'Selamat!', 'Kabar yang luar biasa, selamat dari hati!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-001', 'fr', 'Félicitations !', 'Quelle merveilleuse nouvelle, toutes mes félicitations !')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-001', 'th', 'ยินดีด้วย', 'ข่าวดีจริงๆ ยินดีด้วยจากใจ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-001', 'hi', 'बधाई हो!', 'कितनी अच्छी ख़बर है, बहुत-बहुत बधाई!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-001', 'tw', '恭喜！', '真是好訊息，衷心祝賀你。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-001', 'de', 'Herzlichen Glückwunsch!', 'Was für wunderbare Neuigkeiten – herzlichen Glückwunsch!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-001', 'it', 'Congratulazioni!', 'Che notizia meravigliosa: congratulazioni!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-001', 'ru', 'Поздравляю!', 'Какая чудесная новость — поздравляю!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-001', 'tr', 'Tebrikler!', 'Ne harika bir haber — tebrikler!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-001', 'ms', 'Tahniah!', 'Berita yang menggembirakan — tahniah!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-001', 'fil', 'Congratulations!', 'Napakagandang balita — congratulations!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-001', 'bn', 'অভিনন্দন!', 'কী চমৎকার খবর — অভিনন্দন!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-001', 'ar', 'تهانينا!', 'يا له من خبر رائع — تهانينا!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('celebrate-001', 'background', null, '/cards/celebrate-001.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('celebrate-002', 'celebrate', '{"theme":"golden","palette":["#2B2116","#E9A23B","#FFD27A"],"seed":1005713}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#FFFFFF","position":"center","panel":true,"style":"frame"}'::jsonb, true, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('celebrate-002', 'ko', '합격 축하해요', '그동안의 노력이 빛을 발했네요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-002', 'en', 'Congrats on Passing', 'All your hard work paid off.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-002', 'ja', '合格おめでとう', 'これまでの努力が実りましたね。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-002', 'zh', '恭喜通过', '你的努力终于有了回报。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-002', 'es', '¡Felicidades por aprobar!', 'Todo tu esfuerzo valió la pena.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-002', 'vi', 'Chúc mừng thi đỗ', 'Bao nỗ lực đã được đền đáp.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-002', 'pt', 'Parabéns pela aprovação', 'Todo o seu esforço valeu a pena.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-002', 'id', 'Selamat atas kelulusannya', 'Semua kerja kerasmu terbayar.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-002', 'fr', 'Bravo pour la réussite', 'Tous vos efforts ont payé.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-002', 'th', 'ยินดีด้วยที่สอบผ่าน', 'ความพยายามของคุณสัมฤทธิ์ผลแล้ว')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-002', 'hi', 'सफलता की बधाई', 'आपकी सारी मेहनत रंग लाई।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-002', 'tw', '恭喜透過', '你的努力終於有了回報。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-002', 'de', 'Glückwunsch zur bestandenen Prüfung', 'All deine harte Arbeit hat sich gelohnt.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-002', 'it', 'Complimenti per l’esame', 'Tutto il tuo impegno ha dato i suoi frutti.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-002', 'ru', 'Поздравляю с успешной сдачей', 'Весь ваш труд принёс плоды.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-002', 'tr', 'Sınavı geçtiğin için tebrikler', 'Tüm emeklerin karşılığını verdi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-002', 'ms', 'Tahniah kerana lulus', 'Segala usaha keras anda membuahkan hasil.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-002', 'fil', 'Congrats sa pagpasa', 'Nagbunga ang lahat ng sipag mo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-002', 'bn', 'পাস করার জন্য অভিনন্দন', 'তোমার সব পরিশ্রম সার্থক হয়েছে।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-002', 'ar', 'مبروك النجاح', 'كل جهدك الشاق أثمر.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('celebrate-002', 'background', null, '/cards/celebrate-002.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('celebrate-003', 'celebrate', '{"theme":"flowers","palette":["#EEE6FF","#B79CFF","#F6A6C9"],"seed":1013632}'::jsonb, '{"font":"noto-sans","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true,"style":"frame"}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('celebrate-003', 'ko', '결혼 축하합니다', '두 분의 앞날에 행복이 가득하길.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-003', 'en', 'Happy Wedding', 'Wishing you a lifetime of happiness together.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-003', 'ja', 'ご結婚おめでとう', 'おふたりの未来が幸せでいっぱいになりますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-003', 'zh', '新婚快乐', '祝你们白头偕老，幸福美满。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-003', 'es', '¡Felicidades por la boda!', 'Les deseo toda una vida de felicidad juntos.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-003', 'vi', 'Chúc mừng hạnh phúc', 'Chúc hai bạn trăm năm hạnh phúc.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-003', 'pt', 'Felicidades aos noivos', 'Desejo uma vida inteira de felicidade a dois.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-003', 'id', 'Selamat menempuh hidup baru', 'Semoga bahagia selamanya berdua.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-003', 'fr', 'Félicitations aux mariés', 'Une vie entière de bonheur à deux.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-003', 'th', 'ยินดีกับคู่บ่าวสาว', 'ขอให้รักกันและมีความสุขตลอดไป')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-003', 'hi', 'शादी की बधाई', 'आप दोनों का जीवन खुशियों से भरा रहे।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-003', 'tw', '新婚快樂', '祝你們白頭偕老，幸福美滿。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-003', 'de', 'Alles Gute zur Hochzeit', 'Ich wünsche euch ein Leben lang gemeinsames Glück.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-003', 'it', 'Felice matrimonio', 'Vi auguro una vita di felicità insieme.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-003', 'ru', 'Счастливой свадьбы', 'Желаю вам счастья на всю жизнь вместе.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-003', 'tr', 'Mutlu bir evlilik', 'Birlikte ömür boyu mutluluk diliyorum.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-003', 'ms', 'Selamat pengantin baru', 'Semoga bahagia bersama seumur hidup.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-003', 'fil', 'Maligayang kasal', 'Nais ko ang habambuhay na kaligayahan ninyong dalawa.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-003', 'bn', 'শুভ বিবাহ', 'একসঙ্গে সারা জীবন সুখে থাকার কামনা করি।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-003', 'ar', 'زواج سعيد', 'أتمنى لكما عمرًا من السعادة معًا.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('celebrate-003', 'background', null, '/cards/theme-celebrate2-champagne.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('celebrate-004', 'celebrate', '{"theme":"hearts","palette":["#FFE8EE","#FF8FAB","#E63E6D"],"seed":1021551}'::jsonb, '{"font":"gowun","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true,"style":"frame"}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('celebrate-004', 'ko', '결혼기념일 축하해요', '함께한 날들보다 더 행복한 날들이 이어지길.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-004', 'en', 'Happy Anniversary', 'May the years ahead be even happier.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-004', 'ja', '結婚記念日おめでとう', 'これからもっと幸せな日々が続きますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-004', 'zh', '结婚纪念日快乐', '愿未来的日子更加幸福。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-004', 'es', 'Feliz aniversario', 'Que los años que vienen sean aún más felices.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-004', 'vi', 'Chúc mừng kỷ niệm ngày cưới', 'Mong những năm tháng tới còn hạnh phúc hơn.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-004', 'pt', 'Feliz aniversário de casamento', 'Que os próximos anos sejam ainda mais felizes.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-004', 'id', 'Selamat ulang tahun pernikahan', 'Semoga tahun-tahun ke depan makin bahagia.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-004', 'fr', 'Joyeux anniversaire de mariage', 'Que les années à venir soient encore plus heureuses.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-004', 'th', 'สุขสันต์วันครบรอบแต่งงาน', 'ขอให้ปีต่อๆ ไปมีความสุขยิ่งขึ้น')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-004', 'hi', 'सालगिरह मुबारक', 'आने वाले साल और भी खुशहाल हों।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-004', 'tw', '結婚紀念日快樂', '願未來的日子更加幸福。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-004', 'de', 'Alles Gute zum Jahrestag', 'Die kommenden Jahre sollen noch glücklicher werden.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-004', 'it', 'Buon anniversario', 'Che gli anni a venire siano ancora più felici.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-004', 'ru', 'С годовщиной', 'Пусть будущие годы будут ещё счастливее.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-004', 'tr', 'Mutlu yıl dönümü', 'Önümüzdeki yıllar daha da mutlu olsun.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-004', 'ms', 'Selamat ulang tahun', 'Semoga tahun-tahun akan datang lebih bahagia.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-004', 'fil', 'Maligayang anibersaryo', 'Nawa''y mas maging masaya ang mga susunod na taon.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-004', 'bn', 'শুভ বিবাহবার্ষিকী', 'আগামী বছরগুলো আরও সুখের হোক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-004', 'ar', 'ذكرى سنوية سعيدة', 'لتكن السنوات القادمة أسعد.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('celebrate-004', 'background', null, '/cards/theme-celebrate2-petals.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('celebrate-005', 'celebrate', '{"theme":"golden","palette":["#FFF6DC","#F2C14E","#B8860B"],"seed":1029470}'::jsonb, '{"font":"jua","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true,"style":"frame"}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('celebrate-005', 'ko', '새 출발을 응원해요', '새로운 시작을 진심으로 축하합니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-005', 'en', 'Congrats on Your New Start', 'Best wishes on your new beginning.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-005', 'ja', '新しい門出を応援します', '新たなスタートを心から祝福します。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-005', 'zh', '祝贺新的开始', '真心祝福你的新起点。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-005', 'es', 'Por tu nuevo comienzo', 'Mis mejores deseos en esta nueva etapa.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-005', 'vi', 'Chúc khởi đầu mới', 'Chân thành chúc mừng khởi đầu mới của bạn.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-005', 'pt', 'Pelo seu novo começo', 'Muito sucesso nesta nova fase.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-005', 'id', 'Selamat atas awal yang baru', 'Semoga sukses di babak baru ini.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-005', 'fr', 'Pour ce nouveau départ', 'Tous mes vœux pour ce nouveau chapitre.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-005', 'th', 'ยินดีกับการเริ่มต้นใหม่', 'ขอให้ประสบความสำเร็จในก้าวใหม่')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-005', 'hi', 'नई शुरुआत की बधाई', 'आपकी नई शुरुआत के लिए शुभकामनाएँ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-005', 'tw', '祝賀新的開始', '真心祝福你的新起點。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-005', 'de', 'Glückwunsch zum Neuanfang', 'Alles Gute für deinen Neubeginn.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-005', 'it', 'Complimenti per il nuovo inizio', 'I migliori auguri per il tuo nuovo inizio.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-005', 'ru', 'Поздравляю с новым началом', 'Всего наилучшего в вашем новом начале.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-005', 'tr', 'Yeni başlangıcın için tebrikler', 'Yeni başlangıcında en iyi dileklerimle.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-005', 'ms', 'Tahniah atas permulaan baharu', 'Semoga berjaya dalam permulaan baharu anda.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-005', 'fil', 'Congrats sa bagong simula', 'Pinakamahusay na hangad para sa bagong simula mo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-005', 'bn', 'নতুন শুরুর জন্য অভিনন্দন', 'তোমার নতুন শুরুর জন্য শুভকামনা।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-005', 'ar', 'مبروك البداية الجديدة', 'أطيب التمنيات لبدايتك الجديدة.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('celebrate-005', 'background', null, '/cards/theme-celebrate2-cake.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('good-night-001', 'good-night', '{"theme":"night","palette":["#0F1E3D","#24407A","#F7E27E"],"seed":1037389}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#FFFFFF","position":"top","panel":true}'::jsonb, true, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('good-night-001', 'ko', '좋은 밤 되세요', '오늘 밤 푹 주무시고 행복한 꿈 꾸세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-001', 'en', 'Good Night', 'Sleep well and have sweet dreams.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-001', 'ja', 'おやすみなさい', '今夜はぐっすり眠って、幸せな夢を。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-001', 'zh', '晚安', '今晚睡个好觉，做个甜美的梦。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-001', 'es', 'Buenas noches', 'Que duermas bien y tengas dulces sueños.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-001', 'vi', 'Chúc ngủ ngon', 'Ngủ thật ngon và mơ những giấc mơ đẹp nhé.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-001', 'pt', 'Boa noite', 'Durma bem e tenha bons sonhos.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-001', 'id', 'Selamat tidur', 'Tidur yang nyenyak dan mimpi indah.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-001', 'fr', 'Bonne nuit', 'Dormez bien et faites de beaux rêves.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-001', 'th', 'ราตรีสวัสดิ์', 'หลับให้สบายและฝันดีนะ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-001', 'hi', 'शुभ रात्रि', 'अच्छी नींद लें, मीठे सपने देखें।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-001', 'tw', '晚安', '今晚睡個好覺，做個甜美的夢。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-001', 'de', 'Gute Nacht', 'Schlaf gut und träum süß.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-001', 'it', 'Buonanotte', 'Dormi bene e fai sogni dolci.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-001', 'ru', 'Спокойной ночи', 'Спите крепко и видьте сладкие сны.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-001', 'tr', 'İyi geceler', 'İyi uyu ve tatlı rüyalar gör.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-001', 'ms', 'Selamat malam', 'Tidurlah nyenyak dan bermimpi indah.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-001', 'fil', 'Magandang gabi', 'Matulog nang mahimbing at managinip nang matamis.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-001', 'bn', 'শুভ রাত্রি', 'ভালো করে ঘুমাও আর মিষ্টি স্বপ্ন দেখো।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-001', 'ar', 'تصبح على خير', 'نم جيدًا واحلم أحلامًا حلوة.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('good-night-001', 'background', null, '/cards/photo-gn-moonlake.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Photo-style sample generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('good-night-002', 'good-night', '{"theme":"night","palette":["#1B1035","#3E2A78","#FFD27A"],"seed":1045308}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#FFFFFF","position":"center","panel":true}'::jsonb, true, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('good-night-002', 'ko', '편안한 밤', '하루의 피로가 모두 풀리길 바랍니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-002', 'en', 'A Peaceful Night', 'May all your tiredness melt away.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-002', 'ja', '穏やかな夜', '一日の疲れがすっかり取れますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-002', 'zh', '安宁的夜晚', '愿一天的疲惫都消散。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-002', 'es', 'Una noche tranquila', 'Que se te pase todo el cansancio.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-002', 'vi', 'Đêm bình yên', 'Mong mọi mệt mỏi đều tan biến.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-002', 'pt', 'Uma noite tranquila', 'Que todo o cansaço vá embora.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-002', 'id', 'Malam yang damai', 'Semoga semua lelahmu hilang.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-002', 'fr', 'Une nuit paisible', 'Que toute la fatigue s’envole.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-002', 'th', 'ค่ำคืนที่สงบ', 'ขอให้ความเหนื่อยล้าหายไปหมด')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-002', 'hi', 'शांत रात', 'आपकी सारी थकान दूर हो जाए।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-002', 'tw', '安寧的夜晚', '願一天的疲憊都消散。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-002', 'de', 'Eine friedliche Nacht', 'Alle Müdigkeit soll dahinschmelzen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-002', 'it', 'Una notte serena', 'Che tutta la tua stanchezza si sciolga.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-002', 'ru', 'Мирная ночь', 'Пусть вся усталость растает.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-002', 'tr', 'Huzurlu bir gece', 'Tüm yorgunluğun erisin.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-002', 'ms', 'Malam yang damai', 'Semoga semua keletihan anda hilang.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-002', 'fil', 'Isang payapang gabi', 'Nawa''y matunaw ang lahat ng pagod mo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-002', 'bn', 'শান্ত একটি রাত', 'সব ক্লান্তি মিলিয়ে যাক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-002', 'ar', 'ليلة هادئة', 'ليذوب كل تعبك.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('good-night-002', 'background', null, '/cards/good-night-002.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('good-night-003', 'good-night', '{"theme":"night","palette":["#0F1E3D","#24407A","#F7E27E"],"seed":1053227}'::jsonb, '{"font":"noto-sans","titleSize":84,"bodySize":50,"color":"#FFFFFF","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('good-night-003', 'ko', '잘 자요', '별빛이 당신의 꿈을 지켜줄 거예요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-003', 'en', 'Sweet Dreams', 'May the stars watch over your dreams.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-003', 'ja', 'おやすみ', '星の光があなたの夢を見守ってくれますよ。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-003', 'zh', '好梦', '星光会守护你的梦。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-003', 'es', 'Dulces sueños', 'Que las estrellas cuiden tus sueños.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-003', 'vi', 'Mơ đẹp nhé', 'Những vì sao sẽ canh giữ giấc mơ của bạn.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-003', 'pt', 'Bons sonhos', 'Que as estrelas cuidem dos seus sonhos.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-003', 'id', 'Mimpi indah', 'Semoga bintang-bintang menjaga mimpimu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-003', 'fr', 'Doux rêves', 'Que les étoiles veillent sur vos rêves.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-003', 'th', 'ฝันดี', 'ดวงดาวจะคอยดูแลความฝันของคุณ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-003', 'hi', 'मीठे सपने', 'तारे आपके सपनों की रखवाली करें।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-003', 'tw', '好夢', '星光會守護你的夢。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-003', 'de', 'Süße Träume', 'Die Sterne sollen über deine Träume wachen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-003', 'it', 'Sogni d’oro', 'Che le stelle veglino sui tuoi sogni.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-003', 'ru', 'Сладких снов', 'Пусть звёзды хранят ваши сны.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-003', 'tr', 'Tatlı rüyalar', 'Yıldızlar rüyalarına göz kulak olsun.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-003', 'ms', 'Mimpi indah', 'Semoga bintang menjaga mimpi anda.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-003', 'fil', 'Sweet dreams', 'Nawa''y bantayan ng mga bituin ang mga panaginip mo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-003', 'bn', 'মিষ্টি স্বপ্ন', 'তারারা তোমার স্বপ্ন পাহারা দিক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-003', 'ar', 'أحلام سعيدة', 'لتحرس النجوم أحلامك.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('good-night-003', 'background', null, '/cards/theme-gn2-moonlake.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('good-night-004', 'good-night', '{"theme":"snow","palette":["#EAF4FF","#B8D8F8","#2C5F8A"],"seed":1061146}'::jsonb, '{"font":"gowun","titleSize":84,"bodySize":50,"color":"#FFFFFF","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('good-night-004', 'ko', '포근한 밤 되세요', '따뜻한 이불 속에서 푹 쉬세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-004', 'en', 'Cozy Night', 'Rest well under a warm blanket.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-004', 'ja', 'ぬくぬくの夜を', '温かいお布団でゆっくり休んでね。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-004', 'zh', '温暖的夜', '盖好被子，好好休息。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-004', 'es', 'Noche acogedora', 'Descansa bien bajo una manta calentita.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-004', 'vi', 'Đêm ấm áp', 'Đắp chăn ấm và nghỉ ngơi thật tốt nhé.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-004', 'pt', 'Noite aconchegante', 'Descanse bem debaixo de um cobertor quentinho.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-004', 'id', 'Malam yang hangat', 'Istirahatlah di bawah selimut hangat.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-004', 'fr', 'Nuit douillette', 'Reposez-vous bien sous une couverture bien chaude.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-004', 'th', 'คืนที่อบอุ่น', 'ห่มผ้าอุ่นๆ แล้วพักผ่อนนะ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-004', 'hi', 'सुकून भरी रात', 'गरम कंबल में अच्छे से आराम करें।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-004', 'tw', '溫暖的夜', '蓋好被子，好好休息。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-004', 'de', 'Gemütliche Nacht', 'Ruh dich gut aus unter einer warmen Decke.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-004', 'it', 'Notte accogliente', 'Riposa bene sotto una coperta calda.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-004', 'ru', 'Уютная ночь', 'Хорошо отдохните под тёплым одеялом.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-004', 'tr', 'Sıcacık gece', 'Sıcak bir battaniyenin altında iyi dinlen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-004', 'ms', 'Malam yang selesa', 'Berehatlah dengan baik di bawah selimut hangat.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-004', 'fil', 'Maaliwalas na gabi', 'Magpahinga nang mabuti sa ilalim ng mainit na kumot.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-004', 'bn', 'আরামদায়ক রাত', 'গরম কম্বলের নিচে ভালো করে বিশ্রাম নাও।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-004', 'ar', 'ليلة دافئة', 'استرح جيدًا تحت غطاء دافئ.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('good-night-004', 'background', null, '/cards/theme-gn2-cloudmoon.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('good-night-005', 'good-night', '{"theme":"night","palette":["#0F1E3D","#24407A","#F7E27E"],"seed":1069065}'::jsonb, '{"font":"jua","titleSize":84,"bodySize":50,"color":"#FFFFFF","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('good-night-005', 'ko', '내일 또 만나요', '좋은 꿈 꾸고 상쾌한 아침 맞이하세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-005', 'en', 'See You Tomorrow', 'Dream well and wake up refreshed.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-005', 'ja', 'また明日ね', 'いい夢を見て、さわやかな朝を迎えてね。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-005', 'zh', '明天见', '做个好梦，迎接清爽的早晨。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-005', 'es', 'Hasta mañana', 'Que sueñes bonito y despiertes renovado.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-005', 'vi', 'Mai gặp lại nhé', 'Mơ đẹp và thức dậy thật sảng khoái.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-005', 'pt', 'Até amanhã', 'Sonhe bonito e acorde renovado.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-005', 'id', 'Sampai jumpa besok', 'Mimpi indah dan bangun dengan segar.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-005', 'fr', 'À demain', 'Faites de beaux rêves et réveillez-vous en forme.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-005', 'th', 'พรุ่งนี้เจอกัน', 'ฝันดีแล้วตื่นมาสดชื่นนะ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-005', 'hi', 'कल मिलते हैं', 'अच्छे सपने देखें और ताज़गी से उठें।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-005', 'tw', '明天見', '做個好夢，迎接清爽的早晨。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-005', 'de', 'Bis morgen', 'Träum schön und wach erfrischt auf.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-005', 'it', 'A domani', 'Fai bei sogni e svegliati riposato.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-005', 'ru', 'До завтра', 'Приятных снов и бодрого пробуждения.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-005', 'tr', 'Yarın görüşürüz', 'Güzel rüyalar gör ve dinlenmiş uyan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-005', 'ms', 'Jumpa esok', 'Bermimpilah indah dan bangun dengan segar.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-005', 'fil', 'Hanggang bukas', 'Managinip nang maganda at gumising nang presko.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-005', 'bn', 'কাল দেখা হবে', 'সুন্দর স্বপ্ন দেখো আর সতেজ হয়ে জেগে উঠো।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-005', 'ar', 'أراك غدًا', 'احلم أحلامًا جميلة واستيقظ منتعشًا.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('good-night-005', 'background', null, '/cards/theme-gn2-cottage.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('seasons-001', 'seasons', '{"theme":"flowers","palette":["#FFE4EC","#F7A8C0","#E85D8A"],"seed":1076984}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, true, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('seasons-001', 'ko', '따뜻한 봄날', '꽃향기 가득한 봄처럼 행복하세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-001', 'en', 'Hello, Spring', 'Be as happy as a spring full of flowers.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-001', 'ja', 'あたたかな春', '花の香りいっぱいの春のように幸せに。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-001', 'zh', '温暖的春天', '愿你像花香满溢的春天一样幸福。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-001', 'es', 'Hola, primavera', 'Sé tan feliz como una primavera llena de flores.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-001', 'vi', 'Mùa xuân ấm áp', 'Chúc bạn hạnh phúc như mùa xuân ngập hương hoa.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-001', 'pt', 'Olá, primavera', 'Seja feliz como uma primavera cheia de flores.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-001', 'id', 'Halo, musim semi', 'Semoga bahagia seperti musim semi yang penuh bunga.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-001', 'fr', 'Bonjour le printemps', 'Soyez heureux comme un printemps en fleurs.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-001', 'th', 'สวัสดีฤดูใบไม้ผลิ', 'ขอให้มีความสุขเหมือนฤดูที่ดอกไม้บาน')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-001', 'hi', 'नमस्ते, वसंत', 'फूलों भरे वसंत जैसे खुश रहें।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-001', 'tw', '溫暖的春天', '願你像花香滿溢的春天一樣幸福。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-001', 'de', 'Hallo, Frühling', 'Sei so glücklich wie ein Frühling voller Blumen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-001', 'it', 'Ciao, primavera', 'Sii felice come una primavera piena di fiori.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-001', 'ru', 'Здравствуй, весна', 'Будьте счастливы, как весна, полная цветов.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-001', 'tr', 'Merhaba, ilkbahar', 'Çiçeklerle dolu bir bahar kadar mutlu ol.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-001', 'ms', 'Helo, musim bunga', 'Berbahagialah seperti musim bunga yang penuh bunga.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-001', 'fil', 'Hello, Tagsibol', 'Maging kasing-saya ng tagsibol na puno ng mga bulaklak.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-001', 'bn', 'হ্যালো, বসন্ত', 'ফুলে ভরা বসন্তের মতো সুখী থাকো।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-001', 'ar', 'أهلًا بالربيع', 'كن سعيدًا كربيع مليء بالزهور.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('seasons-001', 'background', null, '/cards/seasons-001.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('seasons-002', 'seasons', '{"theme":"sea","palette":["#D8F1FF","#7FC8F8","#2E86C1"],"seed":1084903}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, true, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('seasons-002', 'ko', '시원한 여름', '무더위 건강 조심하시고 시원한 하루 보내세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-002', 'en', 'Hello, Summer', 'Stay cool and healthy this summer.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-002', 'ja', 'さわやかな夏', '暑さに気をつけて、涼しく過ごしてね。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-002', 'zh', '清凉的夏天', '注意防暑，祝你夏天清凉健康。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-002', 'es', 'Hola, verano', 'Mantente fresco y saludable este verano.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-002', 'vi', 'Mùa hè mát mẻ', 'Giữ gìn sức khỏe và mát mẻ suốt mùa hè nhé.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-002', 'pt', 'Olá, verão', 'Fique fresquinho e saudável neste verão.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-002', 'id', 'Halo, musim panas', 'Tetap sejuk dan sehat di musim panas ini.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-002', 'fr', 'Bonjour l’été', 'Restez au frais et en forme cet été.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-002', 'th', 'สวัสดีหน้าร้อน', 'ดูแลตัวเองให้เย็นสบายและแข็งแรงในหน้าร้อนนี้')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-002', 'hi', 'नमस्ते, गर्मी', 'इस गर्मी ठंडे और स्वस्थ रहें।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-002', 'tw', '清涼的夏天', '注意防暑，祝你夏天清涼健康。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-002', 'de', 'Hallo, Sommer', 'Bleib in diesem Sommer cool und gesund.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-002', 'it', 'Ciao, estate', 'Resta fresco e in salute quest’estate.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-002', 'ru', 'Здравствуй, лето', 'Оставайтесь бодрыми и здоровыми этим летом.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-002', 'tr', 'Merhaba, yaz', 'Bu yaz serin ve sağlıklı kal.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-002', 'ms', 'Helo, musim panas', 'Kekal sejuk dan sihat pada musim panas ini.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-002', 'fil', 'Hello, Tag-init', 'Manatiling presko at malusog ngayong tag-init.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-002', 'bn', 'হ্যালো, গ্রীষ্ম', 'এই গ্রীষ্মে শীতল ও সুস্থ থাকো।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-002', 'ar', 'أهلًا بالصيف', 'ابقَ منتعشًا وبصحة جيدة هذا الصيف.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('seasons-002', 'background', null, '/cards/seasons-002.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('seasons-003', 'seasons', '{"theme":"leaves","palette":["#FFF4E0","#F2A65A","#C0392B"],"seed":1092822}'::jsonb, '{"font":"noto-sans","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('seasons-003', 'ko', '풍성한 가을', '높고 푸른 하늘처럼 마음도 넉넉한 가을 되세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-003', 'en', 'Hello, Autumn', 'Wishing you a rich and beautiful autumn.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-003', 'ja', '実りの秋', '高く青い空のように、心も豊かな秋を。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-003', 'zh', '丰收的秋天', '愿你的秋天像蓝天一样开阔美好。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-003', 'es', 'Hola, otoño', 'Te deseo un otoño hermoso y lleno de abundancia.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-003', 'vi', 'Mùa thu đầy đặn', 'Chúc một mùa thu đẹp và đủ đầy.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-003', 'pt', 'Olá, outono', 'Desejo um outono bonito e cheio de fartura.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-003', 'id', 'Halo, musim gugur', 'Semoga musim gugurmu indah dan berlimpah.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-003', 'fr', 'Bonjour l’automne', 'Je vous souhaite un bel automne généreux.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-003', 'th', 'สวัสดีฤดูใบไม้ร่วง', 'ขอให้ฤดูนี้สวยงามและอุดมสมบูรณ์')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-003', 'hi', 'नमस्ते, पतझड़', 'आपका पतझड़ सुंदर और समृद्ध हो।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-003', 'tw', '豐收的秋天', '願你的秋天像藍天一樣開闊美好。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-003', 'de', 'Hallo, Herbst', 'Ich wünsche dir einen reichen und schönen Herbst.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-003', 'it', 'Ciao, autunno', 'Ti auguro un autunno ricco e bellissimo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-003', 'ru', 'Здравствуй, осень', 'Желаю богатой и красивой осени.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-003', 'tr', 'Merhaba, sonbahar', 'Sana bereketli ve güzel bir sonbahar diliyorum.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-003', 'ms', 'Helo, musim luruh', 'Semoga musim luruh anda kaya dan indah.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-003', 'fil', 'Hello, Taglagas', 'Nais ko ang masagana at magandang taglagas para sa iyo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-003', 'bn', 'হ্যালো, শরৎ', 'তোমার জন্য সমৃদ্ধ ও সুন্দর একটি শরৎ কামনা করি।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-003', 'ar', 'أهلًا بالخريف', 'أتمنى لك خريفًا غنيًا وجميلًا.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('seasons-003', 'background', null, '/cards/seasons-003.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('seasons-004', 'seasons', '{"theme":"snow","palette":["#EAF4FF","#B8D8F8","#2C5F8A"],"seed":1100741}'::jsonb, '{"font":"gowun","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('seasons-004', 'ko', '포근한 겨울', '추운 날씨에 감기 조심하시고 따뜻하게 보내세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-004', 'en', 'Hello, Winter', 'Stay warm and healthy this winter.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-004', 'ja', 'ぬくもりの冬', '寒さに負けず、暖かくしてお過ごしください。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-004', 'zh', '温暖的冬天', '天冷了，注意保暖，小心感冒。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-004', 'es', 'Hola, invierno', 'Abrígate y cuídate mucho este invierno.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-004', 'vi', 'Mùa đông ấm áp', 'Trời lạnh rồi, nhớ giữ ấm và cẩn thận cảm cúm nhé.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-004', 'pt', 'Olá, inverno', 'Agasalhe-se e cuide-se bem neste inverno.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-004', 'id', 'Halo, musim dingin', 'Tetap hangat dan sehat di musim dingin ini.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-004', 'fr', 'Bonjour l’hiver', 'Couvrez-vous bien et prenez soin de vous cet hiver.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-004', 'th', 'สวัสดีหน้าหนาว', 'ห่มให้อุ่นและดูแลสุขภาพในหน้าหนาวนี้')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-004', 'hi', 'नमस्ते, सर्दी', 'इस सर्दी गर्म और स्वस्थ रहें।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-004', 'tw', '溫暖的冬天', '天冷了，注意保暖，小心感冒。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-004', 'de', 'Hallo, Winter', 'Bleib in diesem Winter warm und gesund.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-004', 'it', 'Ciao, inverno', 'Resta al caldo e in salute quest’inverno.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-004', 'ru', 'Здравствуй, зима', 'Оставайтесь в тепле и здоровье этой зимой.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-004', 'tr', 'Merhaba, kış', 'Bu kış sıcak ve sağlıklı kal.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-004', 'ms', 'Helo, musim sejuk', 'Kekal hangat dan sihat pada musim sejuk ini.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-004', 'fil', 'Hello, Taglamig', 'Manatiling mainit at malusog ngayong taglamig.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-004', 'bn', 'হ্যালো, শীত', 'এই শীতে গরম ও সুস্থ থাকো।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-004', 'ar', 'أهلًا بالشتاء', 'ابقَ دافئًا وبصحة جيدة هذا الشتاء.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('seasons-004', 'background', null, '/cards/seasons-004.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('happiness-011', 'happiness', '{"theme":"flowers","palette":["#FFF1D6","#FFC857","#F28C8C"],"seed":1108660}'::jsonb, '{"font":"noto-sans","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('happiness-011', 'ko', '웃음 가득', '당신의 웃음이 모두를 행복하게 해요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-011', 'en', 'Full of Smiles', 'Your smile makes everyone happy.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-011', 'ja', '笑顔いっぱい', 'あなたの笑顔がみんなを幸せにします。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-011', 'zh', '笑容满满', '你的笑容让大家都很幸福。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-011', 'es', 'Lleno de sonrisas', 'Tu sonrisa hace felices a todos.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-011', 'vi', 'Ngập tràn nụ cười', 'Nụ cười của bạn làm mọi người hạnh phúc.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-011', 'pt', 'Cheio de sorrisos', 'Seu sorriso deixa todo mundo feliz.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-011', 'id', 'Penuh senyuman', 'Senyummu membuat semua orang bahagia.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-011', 'fr', 'Plein de sourires', 'Votre sourire rend tout le monde heureux.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-011', 'th', 'ยิ้มเต็มที่', 'รอยยิ้มของคุณทำให้ทุกคนมีความสุข')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-011', 'hi', 'मुस्कानों से भरा', 'आपकी मुस्कान सबको खुश कर देती है।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-011', 'tw', '笑容滿滿', '你的笑容讓大家都很幸福。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-011', 'de', 'Voller Lächeln', 'Dein Lächeln macht alle glücklich.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-011', 'it', 'Pieno di sorrisi', 'Il tuo sorriso rende felici tutti.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-011', 'ru', 'Полно улыбок', 'Ваша улыбка радует всех.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-011', 'tr', 'Gülümsemelerle dolu', 'Gülümsemen herkesi mutlu ediyor.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-011', 'ms', 'Penuh senyuman', 'Senyuman anda membahagiakan semua orang.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-011', 'fil', 'Puno ng ngiti', 'Pinasasaya ng ngiti mo ang lahat.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-011', 'bn', 'হাসিতে ভরা', 'তোমার হাসি সবাইকে খুশি করে।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-011', 'ar', 'مليء بالابتسامات', 'ابتسامتك تسعد الجميع.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('happiness-011', 'background', null, '/cards/happiness-003.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('happiness-012', 'happiness', '{"theme":"hearts","palette":["#FFE8EE","#FF8FAB","#E63E6D"],"seed":1116579}'::jsonb, '{"font":"gowun","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('happiness-012', 'ko', '행복은 가까이에', '오늘 작은 행복을 꼭 찾으세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-012', 'en', 'Happiness Is Near', 'Find a little happiness today.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-012', 'ja', '幸せはすぐそこに', '今日、小さな幸せを見つけてね。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-012', 'zh', '幸福就在身边', '今天一定要找到一点小幸福。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-012', 'es', 'La felicidad está cerca', 'Hoy busca un poquito de felicidad.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-012', 'vi', 'Hạnh phúc ở gần thôi', 'Hôm nay hãy tìm một niềm vui nhỏ nhé.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-012', 'pt', 'A felicidade está perto', 'Hoje, encontre um pouquinho de felicidade.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-012', 'id', 'Bahagia itu dekat', 'Temukan sedikit kebahagiaan hari ini.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-012', 'fr', 'Le bonheur est tout près', 'Trouvez un petit bonheur aujourd’hui.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-012', 'th', 'ความสุขอยู่ใกล้ๆ', 'วันนี้ลองหาความสุขเล็กๆ ดูนะ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-012', 'hi', 'खुशी पास ही है', 'आज थोड़ी सी खुशी ज़रूर ढूँढें।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-012', 'tw', '幸福就在身邊', '今天一定要找到一點小幸福。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-012', 'de', 'Das Glück ist nah', 'Finde heute ein bisschen Glück.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-012', 'it', 'La felicità è vicina', 'Trova oggi un po’ di felicità.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-012', 'ru', 'Счастье рядом', 'Найдите сегодня немного счастья.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-012', 'tr', 'Mutluluk yakın', 'Bugün biraz mutluluk bul.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-012', 'ms', 'Kebahagiaan dekat', 'Cari sedikit kebahagiaan hari ini.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-012', 'fil', 'Malapit na ang kaligayahan', 'Humanap ng kaunting saya ngayon.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-012', 'bn', 'সুখ কাছেই', 'আজ একটু সুখ খুঁজে নাও।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-012', 'ar', 'السعادة قريبة', 'ابحث عن قليل من السعادة اليوم.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('happiness-012', 'background', null, '/cards/happiness-001.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('happiness-013', 'happiness', '{"theme":"watercolor","palette":["#FDF2E9","#F8C8A8","#A8D8EA"],"seed":1124498}'::jsonb, '{"font":"jua","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('happiness-013', 'ko', '행복 배달', '오늘의 행복을 당신께 배달합니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-013', 'en', 'Happiness Delivery', 'Delivering today''s happiness to you.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-013', 'ja', '幸せのお届け', '今日の幸せをあなたにお届けします。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-013', 'zh', '幸福快递', '把今天的幸福送到你手中。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-013', 'es', 'Felicidad a domicilio', 'Te entrego la felicidad de hoy.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-013', 'vi', 'Giao hạnh phúc', 'Gửi đến bạn hạnh phúc của ngày hôm nay.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-013', 'pt', 'Entrega de felicidade', 'Entregando a felicidade de hoje para você.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-013', 'id', 'Kiriman bahagia', 'Mengantarkan kebahagiaan hari ini untukmu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-013', 'fr', 'Livraison de bonheur', 'Je vous livre le bonheur du jour.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-013', 'th', 'ส่งความสุขถึงบ้าน', 'ส่งความสุขของวันนี้ถึงคุณ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-013', 'hi', 'खुशियों की डिलीवरी', 'आज की खुशी आप तक पहुँचा रहे हैं।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-013', 'tw', '幸福快遞', '把今天的幸福送到你手中。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-013', 'de', 'Glückslieferung', 'Ich liefere dir das Glück von heute.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-013', 'it', 'Consegna di felicità', 'Ti consegno la felicità di oggi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-013', 'ru', 'Доставка счастья', 'Доставляю вам сегодняшнее счастье.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-013', 'tr', 'Mutluluk teslimatı', 'Bugünün mutluluğunu sana getiriyorum.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-013', 'ms', 'Penghantaran kebahagiaan', 'Menghantar kebahagiaan hari ini kepada anda.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-013', 'fil', 'Paghahatid ng kaligayahan', 'Inihahatid sa iyo ang kaligayahan ngayong araw.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-013', 'bn', 'সুখের ডেলিভারি', 'আজকের সুখ তোমার কাছে পৌঁছে দিচ্ছি।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-013', 'ar', 'توصيل السعادة', 'أوصل إليك سعادة اليوم.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('happiness-013', 'background', null, '/cards/theme-happiness2-balloons.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('birthday-006', 'birthday', '{"theme":"cake","palette":["#FFF8E1","#FFCC80","#4FC3F7"],"seed":1132417}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true,"style":"frame"}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('birthday-006', 'ko', '생일 축하해, 친구야', '오늘 하루 주인공은 너야!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-006', 'en', 'Happy Birthday, Friend', 'Today you are the star!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-006', 'ja', '誕生日おめでとう！', '今日の主役はあなたです！')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-006', 'zh', '朋友，生日快乐', '今天你就是主角！')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-006', 'es', '¡Feliz cumple, amigo!', '¡Hoy tú eres la estrella!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-006', 'vi', 'Sinh nhật vui nhé, bạn!', 'Hôm nay bạn là nhân vật chính!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-006', 'pt', 'Feliz aniversário, amigo!', 'Hoje a estrela é você!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-006', 'id', 'Selamat ulang tahun, sobat!', 'Hari ini kamu bintangnya!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-006', 'fr', 'Joyeux anniversaire, mon ami !', 'Aujourd’hui, la star, c’est toi !')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-006', 'th', 'สุขสันต์วันเกิดนะเพื่อน', 'วันนี้คุณคือดาวเด่น')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-006', 'hi', 'जन्मदिन मुबारक, दोस्त', 'आज तुम ही सितारे हो!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-006', 'tw', '朋友，生日快樂', '今天你就是主角！')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-006', 'de', 'Alles Gute zum Geburtstag, Freund', 'Heute bist du der Star!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-006', 'it', 'Buon compleanno, amico', 'Oggi sei tu la star!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-006', 'ru', 'С днём рождения, друг', 'Сегодня ты звезда!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-006', 'tr', 'Doğum günün kutlu olsun, dostum', 'Bugün yıldız sensin!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-006', 'ms', 'Selamat hari lahir, sahabat', 'Hari ini anda bintangnya!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-006', 'fil', 'Maligayang kaarawan, kaibigan', 'Ikaw ang bida ngayong araw!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-006', 'bn', 'শুভ জন্মদিন, বন্ধু', 'আজ তুমিই তারকা!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-006', 'ar', 'عيد ميلاد سعيد يا صديقي', 'اليوم أنت النجم!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('birthday-006', 'background', null, '/cards/theme-bd-peony.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('birthday-007', 'birthday', '{"theme":"hearts","palette":["#FFE8EE","#FF8FAB","#E63E6D"],"seed":1140336}'::jsonb, '{"font":"noto-sans","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true,"style":"frame"}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('birthday-007', 'ko', '생신 축하드립니다', '늘 건강하시고 행복하세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-007', 'en', 'Happy Birthday to You', 'Wishing you good health and happiness always.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-007', 'ja', 'お誕生日おめでとうございます', 'いつまでもお元気で、お幸せに。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-007', 'zh', '祝您生日快乐', '祝您身体健康，幸福安康。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-007', 'es', 'Feliz cumpleaños', 'Le deseo salud y felicidad siempre.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-007', 'vi', 'Chúc mừng sinh nhật', 'Kính chúc luôn mạnh khỏe và hạnh phúc.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-007', 'pt', 'Feliz aniversário', 'Desejo saúde e felicidade sempre.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-007', 'id', 'Selamat ulang tahun', 'Semoga selalu sehat dan bahagia.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-007', 'fr', 'Bon anniversaire', 'Je vous souhaite santé et bonheur pour toujours.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-007', 'th', 'สุขสันต์วันเกิด', 'ขอให้สุขภาพแข็งแรงและมีความสุขเสมอ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-007', 'hi', 'आपको जन्मदिन मुबारक', 'आप सदा स्वस्थ और खुश रहें।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-007', 'tw', '祝您生日快樂', '祝您身體健康，幸福安康。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-007', 'de', 'Alles Gute zum Geburtstag', 'Ich wünsche dir immer Gesundheit und Glück.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-007', 'it', 'Buon compleanno a te', 'Ti auguro sempre buona salute e felicità.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-007', 'ru', 'С днём рождения тебя', 'Желаю здоровья и счастья всегда.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-007', 'tr', 'Doğum günün kutlu olsun', 'Sana her zaman sağlık ve mutluluk diliyorum.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-007', 'ms', 'Selamat hari lahir untuk anda', 'Semoga anda sentiasa sihat dan bahagia.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-007', 'fil', 'Maligayang kaarawan sa iyo', 'Nais ko ang mabuting kalusugan at kaligayahan mo lagi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-007', 'bn', 'তোমাকে শুভ জন্মদিন', 'সবসময় তোমার সুস্বাস্থ্য ও সুখ কামনা করি।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-007', 'ar', 'عيد ميلاد سعيد لك', 'أتمنى لك الصحة الجيدة والسعادة دائمًا.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('birthday-007', 'background', null, '/cards/theme-bd-fireworks.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('birthday-008', 'birthday', '{"theme":"cake","palette":["#FFF8E1","#FFCC80","#4FC3F7"],"seed":1148255}'::jsonb, '{"font":"gowun","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true,"style":"frame"}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('birthday-008', 'ko', '특별한 오늘', '당신이 태어난 오늘이 정말 고마워요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-008', 'en', 'A Special Day', 'So grateful for the day you were born.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-008', 'ja', '特別な今日', 'あなたが生まれた今日に感謝しています。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-008', 'zh', '特别的今天', '很感谢你在这一天出生。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-008', 'es', 'Un día especial', 'Qué alegría que hayas nacido un día como hoy.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-008', 'vi', 'Một ngày đặc biệt', 'Thật biết ơn vì bạn đã ra đời vào ngày này.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-008', 'pt', 'Um dia especial', 'Que bom que você nasceu num dia como hoje.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-008', 'id', 'Hari yang istimewa', 'Sangat bersyukur kamu lahir di hari ini.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-008', 'fr', 'Un jour spécial', 'Si heureux que vous soyez né un jour comme celui-ci.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-008', 'th', 'วันพิเศษ', 'ขอบคุณที่คุณเกิดมาในวันนี้')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-008', 'hi', 'एक ख़ास दिन', 'आपके जन्म के दिन के लिए बहुत आभारी हूँ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-008', 'tw', '特別的今天', '很感謝你在這一天出生。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-008', 'de', 'Ein besonderer Tag', 'Ich bin so dankbar für den Tag, an dem du geboren wurdest.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-008', 'it', 'Un giorno speciale', 'Sono così grato per il giorno in cui sei nato.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-008', 'ru', 'Особенный день', 'Я так благодарен за тот день, когда ты родился.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-008', 'tr', 'Özel bir gün', 'Doğduğun gün için çok minnettarım.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-008', 'ms', 'Hari yang istimewa', 'Saya sungguh bersyukur atas hari anda dilahirkan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-008', 'fil', 'Isang espesyal na araw', 'Lubos akong nagpapasalamat sa araw ng pagsilang mo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-008', 'bn', 'একটি বিশেষ দিন', 'তোমার জন্মদিনের জন্য আমি খুব কৃতজ্ঞ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-008', 'ar', 'يوم مميز', 'ممتن جدًا ليوم ولادتك.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('birthday-008', 'background', null, '/cards/theme-bd-cupcakes.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('birthday-009', 'birthday', '{"theme":"golden","palette":["#FFF6DC","#F2C14E","#B8860B"],"seed":1156174}'::jsonb, '{"font":"jua","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true,"style":"frame"}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('birthday-009', 'ko', '생일 축하해요', '케이크처럼 달콤한 한 해 되세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-009', 'en', 'Happy Birthday', 'May your year be as sweet as cake.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-009', 'ja', 'お誕生日おめでとう', 'ケーキのように甘い一年になりますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-009', 'zh', '生日快乐', '愿你的这一年像蛋糕一样甜。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-009', 'es', 'Feliz cumpleaños', 'Que tu año sea tan dulce como un pastel.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-009', 'vi', 'Chúc mừng sinh nhật', 'Chúc tuổi mới ngọt ngào như chiếc bánh kem.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-009', 'pt', 'Feliz aniversário', 'Que seu ano seja doce como um bolo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-009', 'id', 'Selamat ulang tahun', 'Semoga tahunmu semanis kue.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-009', 'fr', 'Joyeux anniversaire', 'Que votre année soit aussi douce qu’un gâteau.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-009', 'th', 'สุขสันต์วันเกิด', 'ขอให้ปีนี้หวานเหมือนเค้ก')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-009', 'hi', 'जन्मदिन मुबारक', 'आपका साल केक जैसा मीठा हो।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-009', 'tw', '生日快樂', '願你的這一年像蛋糕一樣甜。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-009', 'de', 'Alles Gute zum Geburtstag', 'Dein Jahr soll so süß werden wie Kuchen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-009', 'it', 'Buon compleanno', 'Che il tuo anno sia dolce come una torta.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-009', 'ru', 'С днём рождения', 'Пусть ваш год будет сладким, как торт.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-009', 'tr', 'Doğum günün kutlu olsun', 'Yılın pasta kadar tatlı olsun.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-009', 'ms', 'Selamat hari lahir', 'Semoga tahun anda semanis kek.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-009', 'fil', 'Maligayang kaarawan', 'Nawa''y kasingtamis ng cake ang taon mo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-009', 'bn', 'শুভ জন্মদিন', 'তোমার বছরটি কেকের মতো মিষ্টি হোক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-009', 'ar', 'عيد ميلاد سعيد', 'ليكن عامك حلوًا كالكعك.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('birthday-009', 'background', null, '/cards/theme-bd-garland.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('birthday-010', 'birthday', '{"theme":"flowers","palette":["#FFE4EC","#F7A8C0","#E85D8A"],"seed":1164093}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true,"style":"frame"}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('birthday-010', 'ko', '즐거운 생일', '소원 빌고 촛불을 후~ 불어요!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-010', 'en', 'Have a Fun Birthday', 'Make a wish and blow out the candles!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-010', 'ja', '楽しい誕生日を', '願いごとをして、ろうそくをふーっと！')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-010', 'zh', '开心过生日', '许个愿，吹灭蜡烛吧！')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-010', 'es', '¡Que lo disfrutes!', '¡Pide un deseo y sopla las velas!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-010', 'vi', 'Sinh nhật thật vui', 'Ước một điều và thổi nến nào!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-010', 'pt', 'Aproveite seu dia!', 'Faça um pedido e sopre as velinhas!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-010', 'id', 'Ulang tahun yang seru', 'Ucapkan permohonan dan tiup lilinnya!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-010', 'fr', 'Bon anniversaire !', 'Fais un vœu et souffle les bougies !')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-010', 'th', 'วันเกิดแสนสนุก', 'อธิษฐานแล้วเป่าเทียนเลย')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-010', 'hi', 'मज़ेदार जन्मदिन हो', 'मन्नत माँगिए और मोमबत्तियाँ बुझाइए!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-010', 'tw', '開心過生日', '許個願，吹滅蠟燭吧！')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-010', 'de', 'Hab einen schönen Geburtstag', 'Wünsch dir was und puste die Kerzen aus!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-010', 'it', 'Divertiti per il compleanno', 'Esprimi un desiderio e soffia sulle candeline!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-010', 'ru', 'Весёлого дня рождения', 'Загадайте желание и задуйте свечи!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-010', 'tr', 'Eğlenceli bir doğum günü', 'Bir dilek tut ve mumları üfle!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-010', 'ms', 'Selamat hari lahir yang meriah', 'Buat hajat dan tiup lilin!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-010', 'fil', 'Masayang kaarawan', 'Humiling ka at hipan ang mga kandila!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-010', 'bn', 'মজার জন্মদিন কাটাও', 'ইচ্ছা করো আর মোমবাতি নিভিয়ে দাও!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-010', 'ar', 'عيد ميلاد ممتع', 'تمنَّ أمنية وأطفئ الشموع!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('birthday-010', 'background', null, '/cards/theme-bd-sunflower.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('weekday-008', 'weekday', '{"theme":"sunrise","palette":["#F9D976","#F39F86","#E9A23B"],"seed":1172012}'::jsonb, '{"font":"noto-sans","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, 1, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('weekday-008', 'ko', '월요일 화이팅', '이번 주도 좋은 일만 가득하길.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-008', 'en', 'Monday Motivation', 'Wishing you a week full of good things.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-008', 'ja', '月曜日もがんばろう', '今週もいいことがたくさんありますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-008', 'zh', '周一加油', '愿这一周好事多多。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-008', 'es', 'Lunes con ánimo', 'Te deseo una semana llena de cosas buenas.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-008', 'vi', 'Thứ Hai cố lên', 'Chúc một tuần ngập tràn điều tốt đẹp.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-008', 'pt', 'Segunda com ânimo', 'Desejo uma semana cheia de coisas boas.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-008', 'id', 'Semangat Senin', 'Semoga minggu ini penuh hal baik.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-008', 'fr', 'Lundi motivé', 'Je vous souhaite une semaine pleine de bonnes choses.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-008', 'th', 'วันจันทร์สู้ๆ', 'ขอให้สัปดาห์นี้มีแต่เรื่องดีๆ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-008', 'hi', 'सोमवार की प्रेरणा', 'आपका हफ़्ता अच्छी बातों से भरा रहे।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-008', 'tw', '週一加油', '願這一週好事多多。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-008', 'de', 'Montagsmotivation', 'Ich wünsche dir eine Woche voller schöner Dinge.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-008', 'it', 'Motivazione del lunedì', 'Ti auguro una settimana piena di cose belle.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-008', 'ru', 'Понедельник — заряд бодрости', 'Желаю недели, полной хорошего.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-008', 'tr', 'Pazartesi motivasyonu', 'Sana güzel şeylerle dolu bir hafta diliyorum.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-008', 'ms', 'Semangat hari Isnin', 'Semoga minggu anda penuh perkara baik.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-008', 'fil', 'Motibasyon sa Lunes', 'Nais ko ang linggong puno ng magagandang bagay.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-008', 'bn', 'সোমবারের অনুপ্রেরণা', 'ভালো কিছুতে ভরা একটি সপ্তাহ কামনা করি।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-008', 'ar', 'حماس الاثنين', 'أتمنى لك أسبوعًا مليئًا بالأشياء الجميلة.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('weekday-008', 'background', null, '/cards/weekday-002.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('weekday-009', 'weekday', '{"theme":"coffee","palette":["#F3E3CF","#C69C6D","#7B4A2A"],"seed":1179931}'::jsonb, '{"font":"gowun","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, 2, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('weekday-009', 'ko', '화요일 인사', '오늘도 웃음 가득한 하루 되세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-009', 'en', 'Tuesday Greetings', 'Have a day full of smiles.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-009', 'ja', '火曜日のあいさつ', '今日も笑顔あふれる一日を。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-009', 'zh', '周二问候', '祝你今天笑容满满。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-009', 'es', 'Saludos de martes', 'Que tengas un día lleno de sonrisas.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-009', 'vi', 'Chào thứ Ba', 'Chúc một ngày tràn ngập nụ cười.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-009', 'pt', 'Saudações de terça', 'Tenha um dia cheio de sorrisos.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-009', 'id', 'Salam hari Selasa', 'Semoga harimu penuh senyuman.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-009', 'fr', 'Bon mardi', 'Une journée pleine de sourires.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-009', 'th', 'ทักทายวันอังคาร', 'ขอให้วันนี้เต็มไปด้วยรอยยิ้ม')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-009', 'hi', 'मंगलवार का नमस्कार', 'आपका दिन मुस्कानों से भरा रहे।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-009', 'tw', '週二問候', '祝你今天笑容滿滿。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-009', 'de', 'Dienstagsgruß', 'Hab einen Tag voller Lächeln.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-009', 'it', 'Saluti del martedì', 'Passa una giornata piena di sorrisi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-009', 'ru', 'Привет во вторник', 'Пусть день будет полон улыбок.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-009', 'tr', 'Salı selamları', 'Gülümsemelerle dolu bir gün geçir.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-009', 'ms', 'Salam hari Selasa', 'Semoga hari anda penuh senyuman.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-009', 'fil', 'Bati sa Martes', 'Magkaroon ng araw na puno ng ngiti.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-009', 'bn', 'মঙ্গলবারের শুভেচ্ছা', 'হাসিতে ভরা একটি দিন কাটুক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-009', 'ar', 'تحية الثلاثاء', 'ليكن يومك مليئًا بالابتسامات.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('weekday-009', 'background', null, '/cards/weekday-001.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('weekday-010', 'weekday', '{"theme":"flowers","palette":["#FFE4EC","#F7A8C0","#E85D8A"],"seed":1187850}'::jsonb, '{"font":"jua","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, 3, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('weekday-010', 'ko', '수요일 응원', '벌써 한 주의 중간이에요. 힘내요!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-010', 'en', 'Wednesday Cheers', 'Already midweek — keep it up!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-010', 'ja', '水曜日の応援', 'もう週の半分です。がんばって！')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-010', 'zh', '周三加油', '已经到一周的中间了，加油！')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-010', 'es', 'Ánimo, es miércoles', 'Ya es mitad de semana, ¡tú puedes!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-010', 'vi', 'Cổ vũ thứ Tư', 'Đã giữa tuần rồi, cố lên nào!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-010', 'pt', 'Força, é quarta!', 'Já é meio da semana, você consegue!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-010', 'id', 'Semangat hari Rabu', 'Sudah pertengahan minggu, ayo semangat!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-010', 'fr', 'Courage, c’est mercredi', 'Déjà le milieu de la semaine, vous y êtes presque !')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-010', 'th', 'เชียร์วันพุธ', 'กลางสัปดาห์แล้ว สู้ๆ นะ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-010', 'hi', 'बुधवार की शुभकामनाएँ', 'आधा हफ़्ता बीत गया, लगे रहिए!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-010', 'tw', '週三加油', '已經到一週的中間了，加油！')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-010', 'de', 'Mittwochs-Prost', 'Schon Wochenmitte – weiter so!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-010', 'it', 'Brindisi del mercoledì', 'Siamo già a metà settimana: continua così!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-010', 'ru', 'Среда: так держать', 'Уже середина недели — продолжайте в том же духе!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-010', 'tr', 'Çarşamba şerefine', 'Haftanın ortası — devam et!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-010', 'ms', 'Bersorak hari Rabu', 'Sudah pertengahan minggu — teruskan!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-010', 'fil', 'Cheers sa Miyerkules', 'Kalagitnaan na ng linggo — ituloy mo!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-010', 'bn', 'বুধবারের চিয়ার্স', 'সপ্তাহের মাঝপথ — চালিয়ে যাও!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-010', 'ar', 'تحية الأربعاء', 'وصلنا منتصف الأسبوع بالفعل — واصل!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('weekday-010', 'background', null, '/cards/weekday-002.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('weekday-011', 'weekday', '{"theme":"clover","palette":["#EAF8E6","#6BBF59","#2E7D32"],"seed":1195769}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, 4, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('weekday-011', 'ko', '목요일의 여유', '커피 한 잔과 함께 잠시 쉬어 가요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-011', 'en', 'Easy Thursday', 'Take a short break with a cup of coffee.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-011', 'ja', 'ひと息つく木曜日', 'コーヒーを片手に少し休憩しましょう。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-011', 'zh', '悠闲的周四', '来杯咖啡，稍微休息一下吧。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-011', 'es', 'Jueves tranquilo', 'Tómate un descanso con un café.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-011', 'vi', 'Thứ Năm thong thả', 'Nghỉ tay một chút với tách cà phê nhé.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-011', 'pt', 'Quinta tranquila', 'Faça uma pausa com um cafezinho.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-011', 'id', 'Kamis yang santai', 'Istirahat sejenak dengan secangkir kopi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-011', 'fr', 'Jeudi tranquille', 'Faites une petite pause avec un café.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-011', 'th', 'วันพฤหัสสบายๆ', 'พักสักนิดกับกาแฟสักแก้ว')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-011', 'hi', 'आरामदायक गुरुवार', 'एक कप चाय के साथ थोड़ा विराम लें।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-011', 'tw', '悠閒的週四', '來杯咖啡，稍微休息一下吧。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-011', 'de', 'Entspannter Donnerstag', 'Mach eine kurze Pause bei einer Tasse Kaffee.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-011', 'it', 'Giovedì tranquillo', 'Fai una breve pausa con una tazza di caffè.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-011', 'ru', 'Лёгкий четверг', 'Сделайте небольшой перерыв с чашкой кофе.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-011', 'tr', 'Rahat bir perşembe', 'Bir fincan kahveyle kısa bir mola ver.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-011', 'ms', 'Khamis yang mudah', 'Berehat sebentar dengan secawan kopi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-011', 'fil', 'Madaling Huwebes', 'Magpahinga sandali kasama ang isang tasa ng kape.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-011', 'bn', 'সহজ বৃহস্পতিবার', 'এক কাপ কফি নিয়ে একটু বিরতি নাও।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-011', 'ar', 'خميس هادئ', 'خذ استراحة قصيرة مع فنجان قهوة.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('weekday-011', 'background', null, '/cards/weekday-001.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('weekday-012', 'weekday', '{"theme":"golden","palette":["#2B2116","#E9A23B","#FFD27A"],"seed":1203688}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, 5, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('weekday-012', 'ko', '반가운 금요일', '즐거운 주말 계획 세우세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-012', 'en', 'Hello, Friday', 'Time to plan a fun weekend.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-012', 'ja', 'うれしい金曜日', '楽しい週末の計画を立ててね。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-012', 'zh', '你好，周五', '计划一个快乐的周末吧。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-012', 'es', 'Hola, viernes', 'Es hora de planear un fin de semana divertido.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-012', 'vi', 'Chào thứ Sáu', 'Lên kế hoạch cho một cuối tuần vui nào.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-012', 'pt', 'Olá, sexta', 'Hora de planejar um fim de semana divertido.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-012', 'id', 'Halo, Jumat', 'Saatnya merencanakan akhir pekan yang seru.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-012', 'fr', 'Bonjour vendredi', 'C’est le moment de prévoir un week-end sympa.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-012', 'th', 'สวัสดีวันศุกร์', 'ได้เวลาวางแผนวันหยุดสนุกๆ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-012', 'hi', 'नमस्ते, शुक्रवार', 'मज़ेदार वीकेंड की योजना बनाने का समय।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-012', 'tw', '你好，週五', '計劃一個快樂的週末吧。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-012', 'de', 'Hallo, Freitag', 'Zeit, ein schönes Wochenende zu planen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-012', 'it', 'Ciao, venerdì', 'È ora di pianificare un weekend divertente.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-012', 'ru', 'Здравствуй, пятница', 'Пора планировать весёлые выходные.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-012', 'tr', 'Merhaba, cuma', 'Eğlenceli bir hafta sonu planlamanın zamanı.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-012', 'ms', 'Helo, Jumaat', 'Masa untuk merancang hujung minggu yang seronok.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-012', 'fil', 'Hello, Biyernes', 'Oras na para magplano ng masayang weekend.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-012', 'bn', 'হ্যালো, শুক্রবার', 'মজার সপ্তাহান্তের পরিকল্পনা করার সময়।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-012', 'ar', 'أهلًا بالجمعة', 'حان وقت التخطيط لعطلة نهاية أسبوع ممتعة.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('weekday-012', 'background', null, '/cards/weekday-002.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('weekday-013', 'weekday', '{"theme":"animal","palette":["#FFF5E6","#F4B183","#8B5E3C"],"seed":1211607}'::jsonb, '{"font":"noto-sans","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, 6, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('weekday-013', 'ko', '행복한 토요일', '소중한 사람들과 즐거운 시간 보내세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-013', 'en', 'Happy Saturday', 'Enjoy time with your loved ones.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-013', 'ja', 'ハッピーな土曜日', '大切な人と楽しい時間を。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-013', 'zh', '快乐的周六', '和心爱的人一起享受美好时光。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-013', 'es', 'Feliz sábado', 'Disfruta el tiempo con tus seres queridos.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-013', 'vi', 'Thứ Bảy hạnh phúc', 'Tận hưởng thời gian bên người thân yêu nhé.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-013', 'pt', 'Feliz sábado', 'Aproveite o tempo com quem você ama.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-013', 'id', 'Sabtu yang bahagia', 'Nikmati waktu bersama orang tersayang.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-013', 'fr', 'Joyeux samedi', 'Profitez de vos proches.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-013', 'th', 'วันเสาร์แสนสุข', 'ใช้เวลากับคนที่รัก')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-013', 'hi', 'शुभ शनिवार', 'अपनों के साथ समय बिताएँ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-013', 'tw', '快樂的週六', '和心愛的人一起享受美好時光。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-013', 'de', 'Schönen Samstag', 'Genieße die Zeit mit deinen Liebsten.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-013', 'it', 'Buon sabato', 'Goditi il tempo con le persone che ami.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-013', 'ru', 'Счастливой субботы', 'Наслаждайтесь временем с любимыми.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-013', 'tr', 'Mutlu cumartesi', 'Sevdiklerinle vaktin tadını çıkar.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-013', 'ms', 'Selamat hari Sabtu', 'Nikmati masa bersama orang tersayang.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-013', 'fil', 'Masayang Sabado', 'Mag-enjoy sa oras kasama ang mga mahal mo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-013', 'bn', 'শুভ শনিবার', 'প্রিয়জনদের সঙ্গে সময় উপভোগ করো।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-013', 'ar', 'سبت سعيد', 'استمتع بالوقت مع أحبابك.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('weekday-013', 'background', null, '/cards/weekday-001.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('weekday-014', 'weekday', '{"theme":"nature","palette":["#D7ECFF","#8FC1E8","#4E8C5E"],"seed":1219526}'::jsonb, '{"font":"gowun","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, 0, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('weekday-014', 'ko', '평온한 일요일', '푹 쉬고 새로운 한 주를 준비해요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-014', 'en', 'Peaceful Sunday', 'Rest well and get ready for a new week.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-014', 'ja', '穏やかな日曜日', 'ゆっくり休んで、新しい一週間に備えましょう。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-014', 'zh', '平静的周日', '好好休息，迎接新的一周。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-014', 'es', 'Domingo en paz', 'Descansa bien y prepárate para una nueva semana.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-014', 'vi', 'Chủ Nhật bình yên', 'Nghỉ ngơi thật tốt để đón tuần mới.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-014', 'pt', 'Domingo de paz', 'Descanse bem e prepare-se para uma nova semana.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-014', 'id', 'Minggu yang tenang', 'Istirahat yang cukup dan bersiap untuk minggu baru.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-014', 'fr', 'Dimanche paisible', 'Reposez-vous bien et préparez une nouvelle semaine.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-014', 'th', 'วันอาทิตย์สงบสุข', 'พักผ่อนให้เต็มที่และเตรียมพร้อมสัปดาห์ใหม่')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-014', 'hi', 'शांत रविवार', 'अच्छे से आराम करें और नए हफ़्ते के लिए तैयार हों।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-014', 'tw', '平靜的週日', '好好休息，迎接新的一週。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-014', 'de', 'Friedlicher Sonntag', 'Ruh dich gut aus und mach dich bereit für eine neue Woche.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-014', 'it', 'Domenica serena', 'Riposa bene e preparati a una nuova settimana.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-014', 'ru', 'Мирное воскресенье', 'Хорошо отдохните и готовьтесь к новой неделе.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-014', 'tr', 'Huzurlu pazar', 'İyi dinlen ve yeni bir haftaya hazırlan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-014', 'ms', 'Ahad yang damai', 'Berehat dengan baik dan bersedia untuk minggu baharu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-014', 'fil', 'Payapang Linggo', 'Magpahinga nang mabuti at maghanda para sa bagong linggo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-014', 'bn', 'শান্ত রবিবার', 'ভালো বিশ্রাম নাও আর নতুন সপ্তাহের জন্য প্রস্তুত হও।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-014', 'ar', 'أحد هادئ', 'استرح جيدًا واستعد لأسبوع جديد.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('weekday-014', 'background', null, '/cards/theme-wd-hammock.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('good-day-006', 'good-day', '{"theme":"sunrise","palette":["#FFC3A0","#FFAFBD","#FF8C6B"],"seed":1227445}'::jsonb, '{"font":"noto-sans","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('good-day-006', 'ko', '반가운 하루', '좋은 일이 가득한 하루 되세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-006', 'en', 'A Pleasant Day', 'May your day be full of good things.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-006', 'ja', 'うれしい一日', 'いいことでいっぱいの一日を。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-006', 'zh', '愉快的一天', '愿你今天好事多多。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-006', 'es', 'Un día agradable', 'Que tu día esté lleno de cosas buenas.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-006', 'vi', 'Một ngày dễ chịu', 'Chúc ngày của bạn đầy ắp điều tốt đẹp.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-006', 'pt', 'Um dia agradável', 'Que seu dia seja cheio de coisas boas.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-006', 'id', 'Hari yang menyenangkan', 'Semoga harimu penuh hal baik.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-006', 'fr', 'Une agréable journée', 'Que votre journée soit remplie de bonnes choses.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-006', 'th', 'วันที่น่ายินดี', 'ขอให้วันนี้มีแต่เรื่องดีๆ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-006', 'hi', 'सुहाना दिन', 'आपका दिन अच्छी बातों से भरा रहे।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-006', 'tw', '愉快的一天', '願你今天好事多多。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-006', 'de', 'Ein angenehmer Tag', 'Dein Tag soll voller guter Dinge sein.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-006', 'it', 'Una giornata piacevole', 'Che la tua giornata sia piena di cose belle.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-006', 'ru', 'Приятный день', 'Пусть день будет полон хорошего.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-006', 'tr', 'Güzel bir gün', 'Günün güzel şeylerle dolsun.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-006', 'ms', 'Hari yang menyenangkan', 'Semoga hari anda penuh perkara baik.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-006', 'fil', 'Isang kaaya-ayang araw', 'Nawa''y puno ng magagandang bagay ang araw mo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-006', 'bn', 'একটি মনোরম দিন', 'তোমার দিন ভালো কিছুতে ভরা হোক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-006', 'ar', 'يوم لطيف', 'ليكن يومك مليئًا بالأشياء الجميلة.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('good-day-006', 'background', null, '/cards/theme-gd2-butterflies.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('good-day-007', 'good-day', '{"theme":"flowers","palette":["#FFE4EC","#F7A8C0","#E85D8A"],"seed":1235364}'::jsonb, '{"font":"gowun","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('good-day-007', 'ko', '웃는 하루', '오늘은 많이 웃는 날이 되길 바라요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
commit;
