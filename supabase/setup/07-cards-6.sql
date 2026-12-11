-- HelloCard365 setup 7: card data part 6 of 9 (safe to run again)
begin;
insert into public.card_translations (card_id, language, title, body) values ('evening-012', 'en', 'A Beautiful Sunset', 'May your heart glow like the evening sky.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-012', 'ja', '夕焼けのきれいな夜', '美しい夕焼けのように、心も温かく。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-012', 'zh', '晚霞很美', '愿你的心像晚霞一样温暖。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-012', 'es', 'Un atardecer precioso', 'Que tu corazón brille como el cielo de la tarde.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-012', 'vi', 'Hoàng hôn thật đẹp', 'Chúc lòng bạn ấm áp như bầu trời chiều.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-012', 'pt', 'Um pôr do sol lindo', 'Que seu coração brilhe como o céu da tarde.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-012', 'id', 'Senja yang indah', 'Semoga hatimu bersinar seperti langit senja.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-012', 'fr', 'Un beau coucher de soleil', 'Que votre cœur brille comme le ciel du soir.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-012', 'th', 'ยามเย็นแสนงาม', 'ขอให้ใจอบอุ่นเหมือนฟ้ายามเย็น')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-012', 'hi', 'सुंदर सूर्यास्त', 'आपका मन शाम के आसमान जैसा दमके।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-012', 'tw', '晚霞很美', '願你的心像晚霞一樣溫暖。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-012', 'de', 'Ein schöner Sonnenuntergang', 'Dein Herz soll leuchten wie der Abendhimmel.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-012', 'it', 'Un bel tramonto', 'Che il tuo cuore si accenda come il cielo della sera.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-012', 'ru', 'Красивый закат', 'Пусть ваше сердце светится, как вечернее небо.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-012', 'tr', 'Güzel bir gün batımı', 'Kalbin akşam göğü gibi parlasın.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-012', 'ms', 'Matahari terbenam yang indah', 'Semoga hati anda bercahaya seperti langit senja.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-012', 'fil', 'Magandang paglubog ng araw', 'Nawa''y kumislap ang puso mo tulad ng langit sa hapon.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-012', 'bn', 'সুন্দর একটি সূর্যাস্ত', 'সন্ধ্যার আকাশের মতো আপনার হৃদয় জ্বলজ্বল করুক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-012', 'ar', 'غروب جميل', 'ليتوهج قلبك كسماء المساء.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('evening-012', 'background', null, '/cards/theme-evening2-reedlake.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('evening-013', 'evening', '{"theme":"night","palette":["#0F1E3D","#24407A","#F7E27E"],"seed":2153968}'::jsonb, '{"font":"jua","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('evening-013', 'ko', '따뜻한 저녁', '가족과 함께 맛있는 저녁 드세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-013', 'en', 'A Warm Evening', 'Enjoy a delicious dinner with your family.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-013', 'ja', '温かい夜', 'ご家族とおいしい夕食を。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-013', 'zh', '温暖的夜晚', '和家人一起享用美味的晚餐。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-013', 'es', 'Una tarde cálida', 'Disfruta una rica cena en familia.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-013', 'vi', 'Buổi tối ấm áp', 'Thưởng thức bữa tối ngon miệng bên gia đình nhé.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-013', 'pt', 'Uma noite acolhedora', 'Aproveite um jantar gostoso com a família.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-013', 'id', 'Malam yang hangat', 'Nikmati makan malam lezat bersama keluarga.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-013', 'fr', 'Une soirée chaleureuse', 'Bon dîner en famille.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-013', 'th', 'ค่ำคืนที่อบอุ่น', 'ทานอาหารเย็นอร่อยๆ กับครอบครัวนะ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-013', 'hi', 'गरम शाम', 'परिवार के साथ स्वादिष्ट खाने का आनंद लें।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-013', 'tw', '溫暖的夜晚', '和家人一起享用美味的晚餐。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-013', 'de', 'Ein warmer Abend', 'Genieße ein leckeres Abendessen mit deiner Familie.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-013', 'it', 'Una serata calda', 'Goditi una cena deliziosa con la tua famiglia.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-013', 'ru', 'Тёплый вечер', 'Наслаждайтесь вкусным ужином с семьёй.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-013', 'tr', 'Sıcak bir akşam', 'Ailenle lezzetli bir akşam yemeğinin tadını çıkar.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-013', 'ms', 'Petang yang hangat', 'Nikmati makan malam yang lazat bersama keluarga.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-013', 'fil', 'Isang mainit na gabi', 'Mag-enjoy sa masarap na hapunan kasama ang pamilya.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-013', 'bn', 'একটি উষ্ণ সন্ধ্যা', 'পরিবারের সঙ্গে সুস্বাদু রাতের খাবার উপভোগ করুন।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-013', 'ar', 'مساء دافئ', 'استمتع بعشاء لذيذ مع عائلتك.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('evening-013', 'background', null, '/cards/evening-001.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('evening-014', 'evening', '{"theme":"night","palette":["#1B1035","#3E2A78","#FFD27A"],"seed":2161887}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('evening-014', 'ko', '오늘도 잘했어요', '하루를 잘 마친 당신을 칭찬해요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-014', 'en', 'Well Done Today', 'Proud of you for a day well done.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-014', 'ja', '今日もよくがんばったね', '一日をやり終えたあなたをほめたいです。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-014', 'zh', '今天做得很好', '为好好度过一天的你点赞。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-014', 'es', 'Bien hecho hoy', 'Orgulloso de ti por un gran día.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-014', 'vi', 'Hôm nay giỏi lắm', 'Tự hào về bạn vì một ngày trọn vẹn.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-014', 'pt', 'Bom trabalho hoje', 'Orgulho de você por um dia bem vivido.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-014', 'id', 'Hebat hari ini', 'Bangga padamu atas hari yang dijalani dengan baik.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-014', 'fr', 'Bravo pour aujourd’hui', 'Fier de vous pour cette journée bien remplie.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-014', 'th', 'วันนี้เก่งมาก', 'ภูมิใจในตัวคุณที่ผ่านวันนี้มาได้ดี')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-014', 'hi', 'आज बहुत अच्छा किया', 'अच्छे से बीते दिन पर आप पर गर्व है।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-014', 'tw', '今天做得很好', '為好好度過一天的你點贊。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-014', 'de', 'Gut gemacht heute', 'Ich bin stolz auf dich für einen gut gemeisterten Tag.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-014', 'it', 'Ben fatto oggi', 'Sono orgoglioso di te per una giornata ben vissuta.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-014', 'ru', 'Сегодня вы молодец', 'Горжусь вами за хорошо прожитый день.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-014', 'tr', 'Bugün aferin', 'İyi geçen bir gün için seninle gurur duyuyorum.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-014', 'ms', 'Syabas hari ini', 'Bangga dengan anda atas hari yang dilalui dengan baik.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-014', 'fil', 'Magaling ngayon', 'Ipinagmamalaki kita sa maayos na araw mo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-014', 'bn', 'আজ ভালো করেছেন', 'একটি ভালো দিন কাটানোর জন্য আপনাকে নিয়ে গর্বিত।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-014', 'ar', 'أحسنت اليوم', 'فخور بك على يوم أُنجز بإتقان.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('evening-014', 'background', null, '/cards/evening-002.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('evening-015', 'evening', '{"theme":"sea","palette":["#D8F1FF","#7FC8F8","#2E86C1"],"seed":2169806}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('evening-015', 'ko', '쉼이 있는 저녁', '오늘 밤은 푹 쉬고 충전하세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-015', 'en', 'An Evening to Rest', 'Rest well and recharge tonight.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-015', 'ja', '休息の夜', '今夜はぐっすり休んで充電してね。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-015', 'zh', '休息的夜晚', '今晚好好休息，充充电。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-015', 'es', 'Una tarde para descansar', 'Descansa y recarga energía esta noche.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-015', 'vi', 'Buổi tối nghỉ ngơi', 'Tối nay hãy nghỉ ngơi và nạp năng lượng nhé.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-015', 'pt', 'Noite para descansar', 'Descanse e recarregue as energias esta noite.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-015', 'id', 'Malam untuk beristirahat', 'Istirahat dan isi ulang tenaga malam ini.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-015', 'fr', 'Une soirée pour se reposer', 'Reposez-vous et rechargez-vous ce soir.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-015', 'th', 'ค่ำคืนแห่งการพักผ่อน', 'คืนนี้พักผ่อนให้เต็มที่นะ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-015', 'hi', 'आराम की शाम', 'आज रात अच्छे से आराम करें और ऊर्जा भरें।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-015', 'tw', '休息的夜晚', '今晚好好休息，充充電。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-015', 'de', 'Ein Abend zum Ausruhen', 'Ruh dich gut aus und lade heute Nacht deine Kräfte auf.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-015', 'it', 'Una sera per riposare', 'Riposa bene e ricarica le energie stanotte.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-015', 'ru', 'Вечер для отдыха', 'Хорошо отдохните и наберитесь сил этой ночью.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-015', 'tr', 'Dinlenme akşamı', 'İyi dinlen ve bu gece güç topla.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-015', 'ms', 'Petang untuk berehat', 'Berehatlah dengan baik dan cas semula tenaga malam ini.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-015', 'fil', 'Isang gabi para magpahinga', 'Magpahinga nang mabuti at mag-recharge ngayong gabi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-015', 'bn', 'বিশ্রামের একটি সন্ধ্যা', 'ভালো করে বিশ্রাম নিন আর আজ রাতে শক্তি সঞ্চয় করুন।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-015', 'ar', 'مساء للراحة', 'استرح جيدًا واشحن طاقتك الليلة.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('evening-015', 'background', null, '/cards/evening-001.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('love-011', 'love', '{"theme":"hearts","palette":["#FFE8EE","#FF8FAB","#E63E6D"],"seed":2177725}'::jsonb, '{"font":"noto-sans","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('love-011', 'ko', '당신이 좋아요', '함께 있으면 마음이 편안해요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-011', 'en', 'I Like Being with You', 'My heart is at ease when we are together.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-011', 'ja', 'あなたが好き', '一緒にいると心が落ち着きます。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-011', 'zh', '喜欢和你在一起', '和你在一起，心里很安稳。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-011', 'es', 'Me gusta estar contigo', 'Mi corazón está en paz cuando estamos juntos.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-011', 'vi', 'Thích ở bên bạn', 'Ở bên nhau lòng mình thấy bình yên.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-011', 'pt', 'Gosto de estar com você', 'Meu coração fica em paz quando estamos juntos.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-011', 'id', 'Senang bersamamu', 'Hatiku tenang saat kita bersama.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-011', 'fr', 'J’aime être avec toi', 'Mon cœur est apaisé quand nous sommes ensemble.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-011', 'th', 'ชอบอยู่กับคุณ', 'อยู่ด้วยกันแล้วใจสงบ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-011', 'hi', 'आपके साथ अच्छा लगता है', 'साथ होने पर मन को सुकून मिलता है।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-011', 'tw', '喜歡和你在一起', '和你在一起，心裡很安穩。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-011', 'de', 'Ich bin gern bei dir', 'Mein Herz ist ruhig, wenn wir zusammen sind.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-011', 'it', 'Mi piace stare con te', 'Il mio cuore è sereno quando siamo insieme.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-011', 'ru', 'Мне хорошо с тобой', 'На сердце спокойно, когда мы вместе.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-011', 'tr', 'Seninle olmak hoşuma gidiyor', 'Birlikteyken kalbim huzurlu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-011', 'ms', 'Saya suka bersama awak', 'Hati saya tenang apabila kita bersama.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-011', 'fil', 'Gusto kong kasama ka', 'Panatag ang puso ko kapag magkasama tayo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-011', 'bn', 'তোমার সঙ্গে থাকতে ভালো লাগে', 'আমরা একসঙ্গে থাকলে আমার মন শান্ত থাকে।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-011', 'ar', 'أحب أن أكون معك', 'قلبي مطمئن حين نكون معًا.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('love-011', 'background', null, '/cards/love-001.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('love-012', 'love', '{"theme":"flowers","palette":["#EEE6FF","#B79CFF","#F6A6C9"],"seed":2185644}'::jsonb, '{"font":"gowun","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('love-012', 'ko', '영원히 함께', '앞으로도 지금처럼 함께해요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-012', 'en', 'Forever Together', 'Let us stay together, just like now.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-012', 'ja', 'ずっと一緒に', 'これからも、今のように一緒にいようね。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-012', 'zh', '永远在一起', '以后也像现在这样在一起吧。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-012', 'es', 'Juntos para siempre', 'Sigamos juntos, igual que ahora.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-012', 'vi', 'Mãi bên nhau', 'Mình cứ bên nhau như bây giờ nhé.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-012', 'pt', 'Juntos para sempre', 'Vamos continuar juntos, assim como agora.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-012', 'id', 'Bersama selamanya', 'Mari tetap bersama seperti sekarang.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-012', 'fr', 'Ensemble pour toujours', 'Restons ensemble, comme aujourd’hui.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-012', 'th', 'อยู่ด้วยกันตลอดไป', 'อยู่ด้วยกันแบบนี้ต่อไปนะ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-012', 'hi', 'हमेशा साथ', 'आइए, ऐसे ही हमेशा साथ रहें।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-012', 'tw', '永遠在一起', '以後也像現在這樣在一起吧。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-012', 'de', 'Für immer zusammen', 'Lass uns zusammenbleiben, genau wie jetzt.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-012', 'it', 'Per sempre insieme', 'Restiamo insieme, proprio come ora.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-012', 'ru', 'Навсегда вместе', 'Давай оставаться вместе, как сейчас.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-012', 'tr', 'Sonsuza dek birlikte', 'Tıpkı şimdiki gibi birlikte kalalım.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-012', 'ms', 'Bersama selamanya', 'Marilah kita kekal bersama, seperti sekarang.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-012', 'fil', 'Magkasama magpakailanman', 'Manatili tayong magkasama, tulad ngayon.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-012', 'bn', 'চিরকাল একসঙ্গে', 'চলো, এখনকার মতোই একসঙ্গে থাকি।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-012', 'ar', 'معًا إلى الأبد', 'لنبقَ معًا كما نحن الآن.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('love-012', 'background', null, '/cards/love-002.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('love-013', 'love', '{"theme":"hearts","palette":["#FFE8EE","#FF8FAB","#E63E6D"],"seed":2193563}'::jsonb, '{"font":"jua","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('love-013', 'ko', '사랑이 가득', '오늘도 사랑 가득한 하루 보내요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-013', 'en', 'Full of Love', 'Have a day full of love.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-013', 'ja', '愛がいっぱい', '今日も愛にあふれた一日を。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-013', 'zh', '满满的爱', '祝你今天充满爱。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-013', 'es', 'Lleno de amor', 'Que tengas un día lleno de amor.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-013', 'vi', 'Ngập tràn yêu thương', 'Chúc một ngày đầy yêu thương.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-013', 'pt', 'Cheio de amor', 'Tenha um dia cheio de amor.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-013', 'id', 'Penuh cinta', 'Semoga harimu penuh cinta.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-013', 'fr', 'Plein d’amour', 'Une journée pleine d’amour.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-013', 'th', 'ความรักเต็มเปี่ยม', 'ขอให้วันนี้เต็มไปด้วยความรัก')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-013', 'hi', 'प्यार से भरा', 'आपका दिन प्यार से भरा रहे।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-013', 'tw', '滿滿的愛', '祝你今天充滿愛。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-013', 'de', 'Voller Liebe', 'Hab einen Tag voller Liebe.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-013', 'it', 'Pieno d’amore', 'Passa una giornata piena d’amore.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-013', 'ru', 'Полно любви', 'Пусть день будет полон любви.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-013', 'tr', 'Sevgi dolu', 'Sevgi dolu bir gün geçir.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-013', 'ms', 'Penuh kasih sayang', 'Semoga hari anda penuh kasih sayang.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-013', 'fil', 'Puno ng pagmamahal', 'Magkaroon ng araw na puno ng pagmamahal.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-013', 'bn', 'ভালোবাসায় ভরা', 'ভালোবাসায় ভরা একটি দিন কাটুক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-013', 'ar', 'مليء بالحب', 'أتمنى لك يومًا مليئًا بالحب.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('love-013', 'background', null, '/cards/love-001.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('love-014', 'love', '{"theme":"watercolor","palette":["#F4F1FF","#C7B8F5","#F9C6D3"],"seed":2201482}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('love-014', 'ko', '보고 싶은 당신', '빨리 만나서 얼굴 보고 싶어요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-014', 'en', 'Missing You', 'I cannot wait to see you.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-014', 'ja', '会いたいあなた', '早く会って顔が見たいな。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-014', 'zh', '想你', '好想快点见到你。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-014', 'es', 'Te echo de menos', 'Tengo muchas ganas de verte.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-014', 'vi', 'Nhớ bạn', 'Mong được gặp bạn thật sớm.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-014', 'pt', 'Com saudade', 'Não vejo a hora de te ver.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-014', 'id', 'Rindu kamu', 'Tak sabar ingin bertemu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-014', 'fr', 'Tu me manques', 'J’ai hâte de te voir.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-014', 'th', 'คิดถึงคุณ', 'อยากเจอเร็วๆ จัง')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-014', 'hi', 'आपकी याद आ रही है', 'आपसे मिलने का इंतज़ार नहीं होता।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-014', 'tw', '想你', '好想快點見到你。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-014', 'de', 'Ich vermisse dich', 'Ich kann es kaum erwarten, dich zu sehen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-014', 'it', 'Mi manchi', 'Non vedo l’ora di vederti.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-014', 'ru', 'Скучаю по тебе', 'Не могу дождаться встречи.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-014', 'tr', 'Seni özlüyorum', 'Seni görmek için sabırsızlanıyorum.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-014', 'ms', 'Rindu awak', 'Saya tidak sabar untuk berjumpa awak.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-014', 'fil', 'Miss na kita', 'Hindi na ako makapaghintay na makita ka.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-014', 'bn', 'তোমাকে মিস করছি', 'তোমাকে দেখার জন্য আর অপেক্ষা করতে পারছি না।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-014', 'ar', 'أشتاق إليك', 'لا أطيق الانتظار لرؤيتك.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('love-014', 'background', null, '/cards/love-002.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('love-015', 'love', '{"theme":"hearts","palette":["#FFE8EE","#FF8FAB","#E63E6D"],"seed":2209401}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('love-015', 'ko', '우리 사랑', '당신과 함께여서 매일이 선물이에요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-015', 'en', 'Our Love', 'Every day with you is a gift.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-015', 'ja', '私たちの愛', 'あなたといる毎日が贈り物です。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-015', 'zh', '我们的爱', '和你在一起的每一天都是礼物。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-015', 'es', 'Nuestro amor', 'Cada día contigo es un regalo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-015', 'vi', 'Tình yêu của chúng mình', 'Mỗi ngày bên bạn đều là một món quà.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-015', 'pt', 'Nosso amor', 'Cada dia com você é um presente.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-015', 'id', 'Cinta kita', 'Setiap hari bersamamu adalah hadiah.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-015', 'fr', 'Notre amour', 'Chaque jour avec toi est un cadeau.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-015', 'th', 'รักของเรา', 'ทุกวันที่มีคุณคือของขวัญ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-015', 'hi', 'हमारा प्यार', 'आपके साथ हर दिन एक तोहफ़ा है।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-015', 'tw', '我們的愛', '和你在一起的每一天都是禮物。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-015', 'de', 'Unsere Liebe', 'Jeder Tag mit dir ist ein Geschenk.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-015', 'it', 'Il nostro amore', 'Ogni giorno con te è un dono.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-015', 'ru', 'Наша любовь', 'Каждый день с тобой — подарок.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-015', 'tr', 'Aşkımız', 'Seninle her gün bir hediye.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-015', 'ms', 'Cinta kita', 'Setiap hari bersama awak ialah anugerah.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-015', 'fil', 'Ang pag-ibig natin', 'Regalo ang bawat araw na kasama ka.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-015', 'bn', 'আমাদের ভালোবাসা', 'তোমার সঙ্গে প্রতিটি দিন একটি উপহার।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-015', 'ar', 'حبنا', 'كل يوم معك هدية.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('love-015', 'background', null, '/cards/love-001.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('friendship-011', 'friendship', '{"theme":"flowers","palette":["#FFF1D6","#FFC857","#F28C8C"],"seed":2217320}'::jsonb, '{"font":"noto-sans","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('friendship-011', 'ko', '고마운 친구', '힘들 때 곁에 있어 줘서 고마워.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-011', 'en', 'A Friend Indeed', 'Thank you for being there when times were hard.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-011', 'ja', 'ありがとう、友よ', 'つらいときにそばにいてくれてありがとう。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-011', 'zh', '患难见真情', '谢谢你在我难过时陪在身边。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-011', 'es', 'Un amigo de verdad', 'Gracias por estar ahí en los momentos difíciles.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-011', 'vi', 'Bạn tốt lúc khó khăn', 'Cảm ơn vì đã ở bên mình những lúc khó khăn.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-011', 'pt', 'Amigo de verdade', 'Obrigado por estar ao meu lado nos momentos difíceis.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-011', 'id', 'Sahabat sejati', 'Terima kasih sudah ada saat masa sulit.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-011', 'fr', 'Un vrai ami', 'Merci d’avoir été là dans les moments difficiles.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-011', 'th', 'เพื่อนแท้', 'ขอบคุณที่อยู่ข้างกันในวันที่ยากลำบาก')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-011', 'hi', 'सच्चा दोस्त', 'मुश्किल समय में साथ देने के लिए धन्यवाद।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-011', 'tw', '患難見真情', '謝謝你在我難過時陪在身邊。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-011', 'de', 'Ein Freund in der Not', 'Danke, dass du in schweren Zeiten da warst.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-011', 'it', 'Un vero amico', 'Grazie di esserci stato nei momenti difficili.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-011', 'ru', 'Друг познаётся в беде', 'Спасибо, что был рядом в трудные времена.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-011', 'tr', 'Gerçek bir dost', 'Zor zamanlarda yanımda olduğun için teşekkürler.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-011', 'ms', 'Sahabat sejati', 'Terima kasih kerana ada ketika masa sukar.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-011', 'fil', 'Kaibigang tunay', 'Salamat sa pagiging nariyan nang mahirap ang panahon.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-011', 'bn', 'প্রকৃত বন্ধু', 'কঠিন সময়ে পাশে থাকার জন্য ধন্যবাদ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-011', 'ar', 'الصديق وقت الضيق', 'شكرًا لوقوفك بجانبي في الأوقات الصعبة.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('friendship-011', 'background', null, '/cards/friendship-001.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('friendship-012', 'friendship', '{"theme":"animal","palette":["#EAF6FF","#9CC9EE","#5B4636"],"seed":2225239}'::jsonb, '{"font":"gowun","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('friendship-012', 'ko', '우리 또 만나자', '맛있는 거 먹으면서 수다 떨자.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-012', 'en', 'Let''s Meet Again', 'Let us chat over something delicious.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-012', 'ja', 'また会おうね', 'おいしいものを食べながらおしゃべりしよう。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-012', 'zh', '我们再聚吧', '一起吃点好吃的，好好聊聊。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-012', 'es', 'Volvamos a vernos', 'Charlemos mientras comemos algo rico.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-012', 'vi', 'Gặp lại nhé', 'Cùng ăn món gì ngon và trò chuyện nhé.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-012', 'pt', 'Vamos nos ver de novo', 'Vamos conversar comendo algo gostoso.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-012', 'id', 'Ketemu lagi yuk', 'Ngobrol sambil makan yang enak-enak.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-012', 'fr', 'On se revoit ?', 'Discutons autour d’un bon repas.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-012', 'th', 'ไว้เจอกันอีกนะ', 'ไปกินของอร่อยแล้วคุยกันยาวๆ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-012', 'hi', 'फिर मिलते हैं', 'कुछ स्वादिष्ट खाते हुए गपशप करेंगे।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-012', 'tw', '我們再聚吧', '一起吃點好吃的，好好聊聊。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-012', 'de', 'Lass uns wieder treffen', 'Lass uns bei etwas Leckerem plaudern.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-012', 'it', 'Rivediamoci', 'Facciamo due chiacchiere davanti a qualcosa di buono.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-012', 'ru', 'Давай встретимся снова', 'Поболтаем за чем-нибудь вкусным.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-012', 'tr', 'Tekrar buluşalım', 'Lezzetli bir şeyler eşliğinde sohbet edelim.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-012', 'ms', 'Jom berjumpa lagi', 'Mari berbual sambil menikmati makanan sedap.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-012', 'fil', 'Magkita tayo ulit', 'Magkuwentuhan tayo habang may masarap na pagkain.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-012', 'bn', 'চলো আবার দেখা করি', 'কিছু সুস্বাদু খেতে খেতে গল্প করি।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-012', 'ar', 'لنلتقِ مجددًا', 'لنتحدث معًا على شيء لذيذ.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('friendship-012', 'background', null, '/cards/friendship-002.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('friendship-013', 'friendship', '{"theme":"coffee","palette":["#F3E3CF","#C69C6D","#7B4A2A"],"seed":2233158}'::jsonb, '{"font":"jua","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('friendship-013', 'ko', '친구야 사랑해', '네가 있어 매일이 즐거워.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-013', 'en', 'Love You, Friend', 'Every day is fun because of you.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-013', 'ja', '大好きな友だち', '君がいるから毎日が楽しいよ。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-013', 'zh', '朋友，爱你', '因为有你，每天都很开心。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-013', 'es', 'Te quiero, amigo', 'Cada día es divertido gracias a ti.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-013', 'vi', 'Thương bạn', 'Có bạn nên ngày nào cũng vui.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-013', 'pt', 'Te adoro, amigo', 'Todo dia é divertido por sua causa.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-013', 'id', 'Sayang kamu, sobat', 'Setiap hari seru karena kamu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-013', 'fr', 'Je t’adore, mon ami', 'Chaque jour est plus drôle grâce à toi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-013', 'th', 'รักนะเพื่อน', 'มีเธอแล้วทุกวันสนุก')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-013', 'hi', 'प्यारे दोस्त', 'तुम्हारी वजह से हर दिन मज़ेदार है।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-013', 'tw', '朋友，愛你', '因為有你，每天都很開心。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-013', 'de', 'Hab dich lieb, Freund', 'Jeder Tag macht wegen dir Spaß.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-013', 'it', 'Ti voglio bene, amico', 'Ogni giorno è divertente grazie a te.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-013', 'ru', 'Люблю тебя, друг', 'Каждый день весел благодаря тебе.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-013', 'tr', 'Seni seviyorum, dostum', 'Her gün senin sayende eğlenceli.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-013', 'ms', 'Sayang awak, sahabat', 'Setiap hari menyeronokkan kerana awak.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-013', 'fil', 'Mahal kita, kaibigan', 'Masaya ang bawat araw dahil sa iyo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-013', 'bn', 'ভালোবাসি, বন্ধু', 'তোমার জন্য প্রতিটি দিন মজার।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-013', 'ar', 'أحبك يا صديقي', 'كل يوم ممتع بفضلك.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('friendship-013', 'background', null, '/cards/friendship-001.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('friendship-014', 'friendship', '{"theme":"watercolor","palette":["#F4F1FF","#C7B8F5","#F9C6D3"],"seed":2241077}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('friendship-014', 'ko', '오랜 친구에게', '세월이 흘러도 변치 않는 우정을.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-014', 'en', 'To an Old Friend', 'A friendship that never fades.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-014', 'ja', '古い友へ', '時が流れても変わらない友情を。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-014', 'zh', '致老朋友', '岁月流转，友谊不变。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-014', 'es', 'Para un viejo amigo', 'Una amistad que nunca se apaga.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-014', 'vi', 'Gửi người bạn cũ', 'Một tình bạn không bao giờ phai.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-014', 'pt', 'Para um velho amigo', 'Uma amizade que nunca se apaga.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-014', 'id', 'Untuk sahabat lama', 'Persahabatan yang tak pernah pudar.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-014', 'fr', 'À un vieil ami', 'Une amitié qui ne s’efface jamais.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-014', 'th', 'ถึงเพื่อนเก่า', 'มิตรภาพที่ไม่เคยจางหาย')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-014', 'hi', 'पुराने दोस्त के लिए', 'ऐसी दोस्ती जो कभी फीकी नहीं पड़ती।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-014', 'tw', '致老朋友', '歲月流轉，友誼不變。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-014', 'de', 'An einen alten Freund', 'Eine Freundschaft, die nie verblasst.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-014', 'it', 'A un vecchio amico', 'Un’amicizia che non sbiadisce mai.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-014', 'ru', 'Старому другу', 'Дружба, которая никогда не угасает.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-014', 'tr', 'Eski bir dosta', 'Hiç solmayan bir dostluk.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-014', 'ms', 'Untuk sahabat lama', 'Persahabatan yang tidak pernah pudar.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-014', 'fil', 'Sa isang matandang kaibigan', 'Pagkakaibigang hindi kumukupas.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-014', 'bn', 'পুরোনো বন্ধুকে', 'যে বন্ধুত্ব কখনও ম্লান হয় না।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-014', 'ar', 'إلى صديق قديم', 'صداقة لا تذبل أبدًا.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('friendship-014', 'background', null, '/cards/friendship-002.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('friendship-015', 'friendship', '{"theme":"nature","palette":["#CDEFD8","#7CC49A","#3E8E63"],"seed":2248996}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('friendship-015', 'ko', '든든한 내 편', '언제든 기대도 괜찮아.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-015', 'en', 'Always Here for You', 'You can always lean on me.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-015', 'ja', 'いつでも味方', 'いつでも頼ってね。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-015', 'zh', '我永远支持你', '随时可以依靠我。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-015', 'es', 'Siempre aquí para ti', 'Siempre puedes contar conmigo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-015', 'vi', 'Luôn ở đây vì bạn', 'Bạn luôn có thể dựa vào mình.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-015', 'pt', 'Sempre aqui por você', 'Você sempre pode contar comigo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-015', 'id', 'Selalu ada untukmu', 'Kamu selalu bisa bersandar padaku.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-015', 'fr', 'Toujours là pour toi', 'Tu peux toujours compter sur moi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-015', 'th', 'อยู่ข้างเธอเสมอ', 'พึ่งพาฉันได้ตลอด')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-015', 'hi', 'हमेशा तुम्हारे लिए', 'तुम हमेशा मुझ पर भरोसा कर सकते हो।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-015', 'tw', '我永遠支援你', '隨時可以依靠我。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-015', 'de', 'Immer für dich da', 'Du kannst dich immer auf mich verlassen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-015', 'it', 'Sempre al tuo fianco', 'Puoi sempre contare su di me.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-015', 'ru', 'Всегда рядом', 'Ты всегда можешь на меня опереться.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-015', 'tr', 'Hep yanındayım', 'Bana her zaman yaslanabilirsin.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-015', 'ms', 'Sentiasa di sini untuk awak', 'Awak sentiasa boleh bersandar pada saya.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-015', 'fil', 'Laging nandito para sa iyo', 'Maaari kang laging sumandal sa akin.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-015', 'bn', 'সবসময় তোমার জন্য আছি', 'তুমি সবসময় আমার ওপর ভরসা করতে পারো।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-015', 'ar', 'دائمًا هنا من أجلك', 'يمكنك دائمًا الاعتماد عليّ.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('friendship-015', 'background', null, '/cards/friendship-001.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('cheer-011', 'cheer', '{"theme":"golden","palette":["#FFF6DC","#F2C14E","#B8860B"],"seed":2256915}'::jsonb, '{"font":"noto-sans","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('cheer-011', 'ko', '포기하지 마세요', '조금만 더 가면 꿈에 닿을 거예요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-011', 'en', 'Don''t Give Up', 'Your dream is just a little further.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-011', 'ja', 'あきらめないで', 'もう少しで夢に届きます。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-011', 'zh', '不要放弃', '再走一点点，就能触到梦想。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-011', 'es', 'No te rindas', 'Tu sueño está un poquito más allá.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-011', 'vi', 'Đừng bỏ cuộc', 'Ước mơ chỉ còn cách một chút nữa thôi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-011', 'pt', 'Não desista', 'Seu sonho está logo ali.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-011', 'id', 'Jangan menyerah', 'Impianmu tinggal sedikit lagi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-011', 'fr', 'N’abandonnez pas', 'Votre rêve n’est plus très loin.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-011', 'th', 'อย่ายอมแพ้', 'อีกนิดเดียวก็ถึงความฝันแล้ว')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-011', 'hi', 'हार मत मानिए', 'आपका सपना बस थोड़ी ही दूर है।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-011', 'tw', '不要放棄', '再走一點點，就能觸到夢想。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-011', 'de', 'Gib nicht auf', 'Dein Traum ist nur noch ein kleines Stück entfernt.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-011', 'it', 'Non mollare', 'Il tuo sogno è solo un po’ più in là.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-011', 'ru', 'Не сдавайся', 'Твоя мечта уже чуть-чуть ближе.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-011', 'tr', 'Pes etme', 'Hayalin biraz daha ileride.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-011', 'ms', 'Jangan putus asa', 'Impian awak hanya sedikit lagi jauhnya.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-011', 'fil', 'Huwag kang susuko', 'Medyo malayo na lang ang pangarap mo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-011', 'bn', 'হাল ছেড়ো না', 'তোমার স্বপ্ন আর একটু দূরে।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-011', 'ar', 'لا تستسلم', 'حلمك أبعد قليلًا فقط.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('cheer-011', 'background', null, '/cards/cheer-001.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('cheer-012', 'cheer', '{"theme":"sunrise","palette":["#FFC3A0","#FFAFBD","#FF8C6B"],"seed":2264834}'::jsonb, '{"font":"gowun","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('cheer-012', 'ko', '오늘도 파이팅', '당신의 열정을 응원합니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-012', 'en', 'Fighting Today!', 'Cheering for your passion.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-012', 'ja', '今日もファイト', 'あなたの情熱を応援しています。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-012', 'zh', '今天也加油', '为你的热情加油。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-012', 'es', '¡Ánimo hoy!', 'Te apoyo en tu pasión.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-012', 'vi', 'Hôm nay cố lên!', 'Cổ vũ đam mê của bạn.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-012', 'pt', 'Força hoje!', 'Torço pela sua paixão.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-012', 'id', 'Semangat hari ini!', 'Aku mendukung semangatmu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-012', 'fr', 'Courage aujourd’hui !', 'J’encourage votre passion.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-012', 'th', 'วันนี้ก็สู้ๆ', 'เป็นกำลังใจให้ความตั้งใจของคุณ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-012', 'hi', 'आज भी जोश से!', 'आपके जुनून के लिए शुभकामनाएँ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-012', 'tw', '今天也加油', '為你的熱情加油。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-012', 'de', 'Heute kämpfen wir!', 'Ich drücke deiner Leidenschaft die Daumen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-012', 'it', 'Forza oggi!', 'Faccio il tifo per la tua passione.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-012', 'ru', 'Сегодня в бой!', 'Болею за твой энтузиазм.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-012', 'tr', 'Bugün haydi!', 'Tutkun için tezahürat yapıyorum.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-012', 'ms', 'Semangat hari ini!', 'Menyokong semangat awak.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-012', 'fil', 'Laban ngayong araw!', 'Sinusuportahan ko ang sigla mo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-012', 'bn', 'আজ লড়াই!', 'তোমার আগ্রহের জন্য আমি শুভকামনা জানাই।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-012', 'ar', 'هيا اليوم!', 'أشجع حماسك.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('cheer-012', 'background', null, '/cards/cheer-002.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('cheer-013', 'cheer', '{"theme":"clover","palette":["#EAF8E6","#6BBF59","#2E7D32"],"seed":2272753}'::jsonb, '{"font":"jua","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('cheer-013', 'ko', '잘될 거예요', '당신이라면 분명 해낼 수 있어요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-013', 'en', 'It Will Work Out', 'I know you can do it.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-013', 'ja', 'きっとうまくいく', 'あなたならきっとできます。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-013', 'zh', '一定会顺利', '我知道你一定能做到。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-013', 'es', 'Todo saldrá bien', 'Sé que puedes lograrlo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-013', 'vi', 'Sẽ ổn thôi', 'Mình biết bạn làm được.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-013', 'pt', 'Vai dar certo', 'Eu sei que você consegue.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-013', 'id', 'Pasti berhasil', 'Aku tahu kamu bisa.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-013', 'fr', 'Ça va marcher', 'Je sais que vous pouvez y arriver.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-013', 'th', 'ต้องสำเร็จแน่นอน', 'รู้ว่าคุณทำได้')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-013', 'hi', 'सब अच्छा होगा', 'मुझे पता है, आप कर सकते हैं।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-013', 'tw', '一定會順利', '我知道你一定能做到。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-013', 'de', 'Es wird klappen', 'Ich weiß, dass du das schaffst.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-013', 'it', 'Andrà bene', 'So che ce la puoi fare.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-013', 'ru', 'Всё получится', 'Я знаю, что ты справишься.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-013', 'tr', 'Yoluna girecek', 'Yapabileceğini biliyorum.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-013', 'ms', 'Pasti menjadi', 'Saya tahu awak boleh melakukannya.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-013', 'fil', 'Magiging maayos din', 'Alam kong kaya mo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-013', 'bn', 'সব ঠিক হয়ে যাবে', 'আমি জানি তুমি পারবে।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-013', 'ar', 'سينجح الأمر', 'أعرف أنك قادر على ذلك.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('cheer-013', 'background', null, '/cards/cheer-001.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('cheer-014', 'cheer', '{"theme":"golden","palette":["#2B2116","#E9A23B","#FFD27A"],"seed":2280672}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('cheer-014', 'ko', '한 걸음씩', '천천히 가도 결국 도착해요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-014', 'en', 'Step by Step', 'Slow and steady gets you there.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-014', 'ja', '一歩ずつ', 'ゆっくりでも、必ずたどり着けます。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-014', 'zh', '一步一步来', '慢慢走，终会到达。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-014', 'es', 'Paso a paso', 'Despacio y con constancia se llega.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-014', 'vi', 'Từng bước một', 'Chậm mà chắc rồi sẽ tới.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-014', 'pt', 'Passo a passo', 'Devagar e sempre se chega lá.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-014', 'id', 'Selangkah demi selangkah', 'Pelan tapi pasti, kamu akan sampai.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-014', 'fr', 'Pas à pas', 'Doucement mais sûrement, on y arrive.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-014', 'th', 'ทีละก้าว', 'ช้าๆ ได้พร้าเล่มงาม')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-014', 'hi', 'क़दम-दर-क़दम', 'धीरे-धीरे चलकर भी मंज़िल मिलती है।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-014', 'tw', '一步一步來', '慢慢走，終會到達。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-014', 'de', 'Schritt für Schritt', 'Langsam und stetig kommst du ans Ziel.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-014', 'it', 'Passo dopo passo', 'Piano e con costanza si arriva.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-014', 'ru', 'Шаг за шагом', 'Медленно и верно — и ты придёшь к цели.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-014', 'tr', 'Adım adım', 'Yavaş ve istikrarlı ilerleyen hedefine varır.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-014', 'ms', 'Selangkah demi selangkah', 'Perlahan tetapi pasti akan sampai.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-014', 'fil', 'Hakbang-hakbang', 'Dahan-dahan pero tiyak na makakarating ka.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-014', 'bn', 'ধাপে ধাপে', 'ধীরে ও স্থির থাকলে তুমি পৌঁছাবেই।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-014', 'ar', 'خطوة خطوة', 'الهدوء والثبات يوصلانك.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('cheer-014', 'background', null, '/cards/cheer-002.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('cheer-015', 'cheer', '{"theme":"sunrise","palette":["#FFC3A0","#FFAFBD","#FF8C6B"],"seed":2288591}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('cheer-015', 'ko', '면접 잘 보세요', '당신의 진가를 보여 주세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-015', 'en', 'Good Luck at Your Interview', 'Show them who you really are.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-015', 'ja', '面接がんばって', 'あなたらしさを見せてきてね。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-015', 'zh', '面试顺利', '展现最真实的你。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-015', 'es', 'Suerte en tu entrevista', 'Muéstrales quién eres de verdad.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-015', 'vi', 'Phỏng vấn tốt nhé', 'Hãy cho họ thấy con người thật của bạn.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-015', 'pt', 'Boa entrevista', 'Mostre quem você realmente é.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-015', 'id', 'Semoga lancar wawancaranya', 'Tunjukkan dirimu yang sebenarnya.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-015', 'fr', 'Bonne chance pour l’entretien', 'Montrez-leur qui vous êtes vraiment.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-015', 'th', 'ขอให้สัมภาษณ์ผ่าน', 'แสดงตัวตนที่แท้จริงของคุณออกมา')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-015', 'hi', 'इंटरव्यू के लिए शुभकामनाएँ', 'उन्हें दिखाइए कि आप असल में कौन हैं।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-015', 'tw', '面試順利', '展現最真實的你。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-015', 'de', 'Viel Erfolg beim Vorstellungsgespräch', 'Zeig ihnen, wer du wirklich bist.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-015', 'it', 'In bocca al lupo per il colloquio', 'Mostra a tutti chi sei davvero.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-015', 'ru', 'Удачи на собеседовании', 'Покажи, кто ты на самом деле.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-015', 'tr', 'Mülakatında bol şans', 'Onlara gerçekte kim olduğunu göster.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-015', 'ms', 'Semoga berjaya dalam temu duga', 'Tunjukkan siapa awak yang sebenar.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-015', 'fil', 'Good luck sa interview mo', 'Ipakita sa kanila kung sino ka talaga.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-015', 'bn', 'ইন্টারভিউয়ে শুভকামনা', 'তুমি আসলে কে তা ওদের দেখিয়ে দাও।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-015', 'ar', 'حظًا سعيدًا في المقابلة', 'أظهر لهم حقيقتك.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('cheer-015', 'background', null, '/cards/cheer-001.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('comfort-011', 'comfort', '{"theme":"watercolor","palette":["#F4F1FF","#C7B8F5","#F9C6D3"],"seed":2296510}'::jsonb, '{"font":"noto-sans","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('comfort-011', 'ko', '마음을 다해 응원해요', '지금의 아픔도 곧 지나갈 거예요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-011', 'en', 'Thinking of You', 'This pain will pass too.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-011', 'ja', '心から応援しています', '今のつらさも、きっと過ぎていきます。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-011', 'zh', '真心为你加油', '现在的痛也会过去的。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-011', 'es', 'Pienso en ti', 'Este dolor también pasará.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-011', 'vi', 'Luôn nghĩ về bạn', 'Nỗi đau này rồi cũng sẽ qua.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-011', 'pt', 'Pensando em você', 'Essa dor também vai passar.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-011', 'id', 'Memikirkanmu', 'Rasa sakit ini pun akan berlalu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-011', 'fr', 'Je pense à vous', 'Cette douleur aussi passera.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-011', 'th', 'คิดถึงนะ', 'ความเจ็บปวดนี้จะผ่านไป')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-011', 'hi', 'आपको याद कर रहे हैं', 'यह दर्द भी बीत जाएगा।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-011', 'tw', '真心為你加油', '現在的痛也會過去的。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-011', 'de', 'Ich denke an dich', 'Auch dieser Schmerz wird vergehen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-011', 'it', 'Ti penso', 'Anche questo dolore passerà.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-011', 'ru', 'Думаю о тебе', 'Эта боль тоже пройдёт.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-011', 'tr', 'Seni düşünüyorum', 'Bu acı da geçecek.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-011', 'ms', 'Memikirkan awak', 'Kesakitan ini juga akan berlalu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-011', 'fil', 'Iniisip kita', 'Lilipas din ang sakit na ito.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-011', 'bn', 'তোমার কথা ভাবছি', 'এই কষ্টও কেটে যাবে।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-011', 'ar', 'أفكر فيك', 'هذا الألم سيزول أيضًا.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('comfort-011', 'background', null, '/cards/comfort-001.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('comfort-012', 'comfort', '{"theme":"nature","palette":["#D7ECFF","#8FC1E8","#4E8C5E"],"seed":2304429}'::jsonb, '{"font":"gowun","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('comfort-012', 'ko', '괜찮아, 다 잘될 거야', '오늘은 스스로를 꼭 안아 주세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-012', 'en', 'It''s Okay', 'Give yourself a hug today.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-012', 'ja', '大丈夫、きっとうまくいく', '今日は自分をぎゅっと抱きしめてあげてね。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-012', 'zh', '没关系，会好的', '今天好好抱抱自己吧。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-012', 'es', 'Está bien', 'Hoy date un abrazo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-012', 'vi', 'Không sao đâu', 'Hôm nay hãy tự ôm lấy mình nhé.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-012', 'pt', 'Está tudo bem', 'Hoje, dê um abraço em si mesmo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-012', 'id', 'Tidak apa-apa', 'Hari ini, peluklah dirimu sendiri.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-012', 'fr', 'Ça va aller', 'Aujourd’hui, prenez-vous dans vos bras.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-012', 'th', 'ไม่เป็นไรนะ', 'วันนี้กอดตัวเองแน่นๆ นะ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-012', 'hi', 'कोई बात नहीं', 'आज ख़ुद को एक प्यारी सी झप्पी दीजिए।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-012', 'tw', '沒關係，會好的', '今天好好抱抱自己吧。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-012', 'de', 'Es ist okay', 'Gönn dir heute eine Umarmung.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-012', 'it', 'Va bene così', 'Oggi regalati un abbraccio.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-012', 'ru', 'Всё в порядке', 'Сегодня обними себя.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-012', 'tr', 'Sorun yok', 'Bugün kendine sarıl.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-012', 'ms', 'Tidak mengapa', 'Peluk diri awak hari ini.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-012', 'fil', 'Ayos lang', 'Yakapin mo ang sarili mo ngayon.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-012', 'bn', 'ঠিক আছে', 'আজ নিজেকে একটু জড়িয়ে ধরো।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-012', 'ar', 'لا بأس', 'امنح نفسك عناقًا اليوم.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('comfort-012', 'background', null, '/cards/comfort-002.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('comfort-013', 'comfort', '{"theme":"simple","palette":["#FFFCF5","#E9A23B","#B9761A"],"seed":2312348}'::jsonb, '{"font":"jua","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('comfort-013', 'ko', '곁에 있을게요', '혼자 견디지 않아도 돼요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-013', 'en', 'I''ll Stay by You', 'You do not have to bear it alone.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-013', 'ja', 'そばにいるよ', 'ひとりで抱えなくていいんだよ。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-013', 'zh', '我会陪着你', '你不必独自承受。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-013', 'es', 'Me quedo a tu lado', 'No tienes que cargarlo solo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-013', 'vi', 'Mình sẽ ở bên', 'Bạn không phải chịu đựng một mình.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-013', 'pt', 'Fico ao seu lado', 'Você não precisa enfrentar isso sozinho.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-013', 'id', 'Aku tetap di sisimu', 'Kamu tidak harus menanggungnya sendiri.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-013', 'fr', 'Je reste près de vous', 'Vous n’avez pas à porter cela seul.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-013', 'th', 'จะอยู่ข้างๆ', 'ไม่ต้องแบกรับไว้คนเดียว')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-013', 'hi', 'मैं आपके साथ हूँ', 'आपको यह अकेले नहीं सहना है।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-013', 'tw', '我會陪著你', '你不必獨自承受。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-013', 'de', 'Ich bleibe bei dir', 'Du musst das nicht allein tragen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-013', 'it', 'Resto al tuo fianco', 'Non devi sopportarlo da solo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-013', 'ru', 'Я буду рядом', 'Тебе не нужно нести это в одиночку.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-013', 'tr', 'Yanında olacağım', 'Bunu tek başına taşımak zorunda değilsin.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-013', 'ms', 'Saya akan di sisi awak', 'Awak tidak perlu menanggungnya seorang diri.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-013', 'fil', 'Mananatili ako sa tabi mo', 'Hindi mo kailangang pasanin ito nang mag-isa.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-013', 'bn', 'আমি পাশে থাকব', 'একা এটা বহন করতে হবে না।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-013', 'ar', 'سأبقى بجانبك', 'لست مضطرًا لتحمل الأمر وحدك.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('comfort-013', 'background', null, '/cards/comfort-001.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('comfort-014', 'comfort', '{"theme":"sea","palette":["#D8F1FF","#7FC8F8","#2E86C1"],"seed":2320267}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('comfort-014', 'ko', '따뜻한 위로를', '당신의 마음에 평안이 깃들기를.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-014', 'en', 'Warm Comfort', 'May peace fill your heart.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-014', 'ja', '温かいなぐさめを', 'あなたの心に安らぎが訪れますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-014', 'zh', '温暖的安慰', '愿平安充满你的心。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-014', 'es', 'Un consuelo cálido', 'Que la paz llene tu corazón.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-014', 'vi', 'Lời an ủi ấm áp', 'Mong bình yên lấp đầy trái tim bạn.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-014', 'pt', 'Conforto carinhoso', 'Que a paz encha o seu coração.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-014', 'id', 'Penghiburan yang hangat', 'Semoga kedamaian memenuhi hatimu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-014', 'fr', 'Un doux réconfort', 'Que la paix remplisse votre cœur.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-014', 'th', 'กำลังใจอบอุ่น', 'ขอให้ใจของคุณสงบ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-014', 'hi', 'स्नेह भरी सांत्वना', 'आपका मन शांति से भर जाए।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-014', 'tw', '溫暖的安慰', '願平安充滿你的心。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-014', 'de', 'Warmer Trost', 'Frieden soll dein Herz erfüllen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-014', 'it', 'Un conforto caloroso', 'Che la pace riempia il tuo cuore.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-014', 'ru', 'Тёплое утешение', 'Пусть покой наполнит твоё сердце.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-014', 'tr', 'Sıcak bir teselli', 'Kalbine huzur dolsun.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-014', 'ms', 'Penghiburan yang hangat', 'Semoga ketenangan memenuhi hati awak.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-014', 'fil', 'Mainit na ginhawa', 'Nawa''y mapuno ng kapayapaan ang puso mo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-014', 'bn', 'উষ্ণ সান্ত্বনা', 'শান্তি তোমার হৃদয় ভরে দিক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-014', 'ar', 'عزاء دافئ', 'ليملأ السلام قلبك.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('comfort-014', 'background', null, '/cards/comfort-002.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('comfort-015', 'comfort', '{"theme":"watercolor","palette":["#EFFAF4","#A8E6CF","#FFD3B6"],"seed":2328186}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('comfort-015', 'ko', '쉬어 가도 괜찮아요', '지친 마음에 작은 쉼표를.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-015', 'en', 'It''s Okay to Rest', 'A little pause for a tired heart.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-015', 'ja', '休んでも大丈夫', '疲れた心に小さな休憩を。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-015', 'zh', '休息一下也没关系', '给疲惫的心一个小小的停顿。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-015', 'es', 'Está bien descansar', 'Una pequeña pausa para un corazón cansado.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-015', 'vi', 'Nghỉ ngơi cũng không sao', 'Một khoảng lặng nhỏ cho trái tim mệt mỏi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-015', 'pt', 'Tudo bem descansar', 'Uma pequena pausa para um coração cansado.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-015', 'id', 'Istirahat juga tidak apa-apa', 'Jeda kecil untuk hati yang lelah.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-015', 'fr', 'Se reposer, c’est permis', 'Une petite pause pour un cœur fatigué.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-015', 'th', 'พักบ้างก็ได้', 'จุดพักเล็กๆ สำหรับใจที่เหนื่อยล้า')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-015', 'hi', 'आराम करना ठीक है', 'थके मन के लिए थोड़ा सा विराम।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-015', 'tw', '休息一下也沒關係', '給疲憊的心一個小小的停頓。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-015', 'de', 'Ausruhen ist okay', 'Eine kleine Pause für ein müdes Herz.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-015', 'it', 'Va bene riposare', 'Una piccola pausa per un cuore stanco.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-015', 'ru', 'Отдыхать — это нормально', 'Небольшая пауза для уставшего сердца.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-015', 'tr', 'Dinlenmek normal', 'Yorgun bir kalbe küçük bir mola.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-015', 'ms', 'Tidak mengapa berehat', 'Sedikit rehat untuk hati yang letih.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-015', 'fil', 'Ayos lang magpahinga', 'Munting pahinga para sa pagod na puso.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-015', 'bn', 'বিশ্রাম নেওয়া ঠিক আছে', 'ক্লান্ত মনের জন্য একটু বিরতি।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-015', 'ar', 'لا بأس بالراحة', 'استراحة صغيرة لقلب متعب.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('comfort-015', 'background', null, '/cards/comfort-001.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('celebrate-011', 'celebrate', '{"theme":"cake","palette":["#FFF0F5","#FFB6C1","#8E7CC3"],"seed":2336105}'::jsonb, '{"font":"noto-sans","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true,"style":"frame"}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('celebrate-011', 'ko', '취업 축하해요', '새로운 시작을 진심으로 응원해요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-011', 'en', 'Congrats on the New Job', 'Cheering for your new beginning.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-011', 'ja', '就職おめでとう', '新しいスタートを心から応援しています。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-011', 'zh', '恭喜找到工作', '为你的新开始加油。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-011', 'es', 'Felicidades por el nuevo trabajo', 'Te animo en este nuevo comienzo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-011', 'vi', 'Chúc mừng công việc mới', 'Cổ vũ khởi đầu mới của bạn.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-011', 'pt', 'Parabéns pelo novo emprego', 'Torcendo pelo seu novo começo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-011', 'id', 'Selamat atas pekerjaan baru', 'Semangat untuk awal yang baru.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-011', 'fr', 'Bravo pour le nouveau travail', 'Tous mes encouragements pour ce nouveau départ.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-011', 'th', 'ยินดีด้วยกับงานใหม่', 'เป็นกำลังใจให้การเริ่มต้นใหม่')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-011', 'hi', 'नई नौकरी की बधाई', 'आपकी नई शुरुआत के लिए शुभकामनाएँ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-011', 'tw', '恭喜找到工作', '為你的新開始加油。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-011', 'de', 'Glückwunsch zum neuen Job', 'Ich drücke dir für deinen Neuanfang die Daumen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-011', 'it', 'Complimenti per il nuovo lavoro', 'Faccio il tifo per il tuo nuovo inizio.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-011', 'ru', 'Поздравляю с новой работой', 'Болею за твоё новое начало.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-011', 'tr', 'Yeni işin için tebrikler', 'Yeni başlangıcın için tezahürat yapıyorum.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-011', 'ms', 'Tahniah atas kerja baharu', 'Menyokong permulaan baharu awak.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-011', 'fil', 'Congrats sa bagong trabaho', 'Sinusuportahan ko ang bago mong simula.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-011', 'bn', 'নতুন চাকরির জন্য অভিনন্দন', 'তোমার নতুন শুরুর জন্য শুভকামনা।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-011', 'ar', 'مبروك الوظيفة الجديدة', 'أشجع بدايتك الجديدة.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('celebrate-011', 'background', null, '/cards/celebrate-001.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('celebrate-012', 'celebrate', '{"theme":"golden","palette":["#2B2116","#E9A23B","#FFD27A"],"seed":2344024}'::jsonb, '{"font":"gowun","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true,"style":"frame"}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('celebrate-012', 'ko', '이사 축하해요', '새 보금자리에서 행복하세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-012', 'en', 'Happy New Home', 'Be happy in your new home.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-012', 'ja', '引っ越しおめでとう', '新しいおうちで幸せに。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-012', 'zh', '乔迁之喜', '祝你在新家幸福快乐。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-012', 'es', 'Feliz nuevo hogar', 'Que seas feliz en tu nueva casa.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-012', 'vi', 'Chúc mừng nhà mới', 'Chúc bạn hạnh phúc ở tổ ấm mới.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-012', 'pt', 'Feliz casa nova', 'Seja feliz no seu novo lar.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-012', 'id', 'Selamat atas rumah baru', 'Semoga bahagia di rumah baru.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-012', 'fr', 'Joyeuse crémaillère', 'Soyez heureux dans votre nouveau chez-vous.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-012', 'th', 'ยินดีด้วยกับบ้านใหม่', 'ขอให้มีความสุขในบ้านหลังใหม่')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-012', 'hi', 'गृहप्रवेश की बधाई', 'नए घर में सदा खुश रहें।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-012', 'tw', '喬遷之喜', '祝你在新家幸福快樂。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-012', 'de', 'Alles Gute im neuen Zuhause', 'Sei glücklich in deinem neuen Heim.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-012', 'it', 'Buona nuova casa', 'Sii felice nella tua nuova casa.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-012', 'ru', 'С новосельем', 'Будьте счастливы в новом доме.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-012', 'tr', 'Yeni evin hayırlı olsun', 'Yeni evinde mutlu ol.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-012', 'ms', 'Selamat menghuni rumah baharu', 'Berbahagialah di rumah baharu anda.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-012', 'fil', 'Maligayang bagong tahanan', 'Maging masaya sa bago mong tahanan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-012', 'bn', 'নতুন বাড়ির শুভেচ্ছা', 'নতুন বাড়িতে সুখে থাকো।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-012', 'ar', 'مبروك المنزل الجديد', 'كن سعيدًا في منزلك الجديد.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('celebrate-012', 'background', null, '/cards/celebrate-002.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('celebrate-013', 'celebrate', '{"theme":"flowers","palette":["#FFE4EC","#F7A8C0","#E85D8A"],"seed":2351943}'::jsonb, '{"font":"jua","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true,"style":"frame"}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('celebrate-013', 'ko', '은퇴를 축하드립니다', '그동안 정말 수고 많으셨습니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-013', 'en', 'Happy Retirement', 'Thank you for all your years of hard work.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-013', 'ja', 'ご退職おめでとうございます', '長い間、本当にお疲れさまでした。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-013', 'zh', '祝贺退休', '这些年辛苦了，谢谢您的付出。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-013', 'es', 'Feliz jubilación', 'Gracias por todos estos años de trabajo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-013', 'vi', 'Chúc mừng nghỉ hưu', 'Cảm ơn bao năm tháng tận tụy.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-013', 'pt', 'Feliz aposentadoria', 'Obrigado por todos esses anos de dedicação.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-013', 'id', 'Selamat pensiun', 'Terima kasih atas pengabdian selama ini.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-013', 'fr', 'Bonne retraite', 'Merci pour toutes ces années de travail.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-013', 'th', 'ยินดีด้วยกับการเกษียณ', 'ขอบคุณที่ทุ่มเทมาตลอดหลายปี')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-013', 'hi', 'सेवानिवृत्ति की शुभकामनाएँ', 'बरसों की मेहनत के लिए धन्यवाद।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-013', 'tw', '祝賀退休', '這些年辛苦了，謝謝您的付出。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-013', 'de', 'Alles Gute zum Ruhestand', 'Danke für all die Jahre harter Arbeit.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-013', 'it', 'Buona pensione', 'Grazie per tutti gli anni di duro lavoro.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-013', 'ru', 'Счастливой пенсии', 'Спасибо за все годы упорного труда.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-013', 'tr', 'Mutlu emeklilikler', 'Tüm bu yılların emeği için teşekkürler.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-013', 'ms', 'Selamat bersara', 'Terima kasih atas kerja keras bertahun-tahun.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-013', 'fil', 'Maligayang pagreretiro', 'Salamat sa lahat ng taon ng pagsisikap.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-013', 'bn', 'শুভ অবসর', 'এত বছরের কঠোর পরিশ্রমের জন্য ধন্যবাদ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-013', 'ar', 'تقاعدًا سعيدًا', 'شكرًا على كل سنوات عملك الشاق.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('celebrate-013', 'background', null, '/cards/celebrate-001.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('celebrate-014', 'celebrate', '{"theme":"hearts","palette":["#FFE8EE","#FF8FAB","#E63E6D"],"seed":2359862}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true,"style":"frame"}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('celebrate-014', 'ko', '돌 축하해요', '아기의 첫 생일을 진심으로 축하합니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-014', 'en', 'Happy First Birthday, Baby', 'Congratulations on your little one''s first birthday.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-014', 'ja', '1歳のお誕生日おめでとう', '赤ちゃんの初めてのお誕生日、心からお祝いします。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-014', 'zh', '宝宝周岁快乐', '衷心祝贺宝宝一周岁生日。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-014', 'es', 'Feliz primer cumpleaños, bebé', 'Felicidades por el primer cumpleaños de su pequeño.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-014', 'vi', 'Mừng bé tròn một tuổi', 'Chúc mừng sinh nhật đầu tiên của bé.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-014', 'pt', 'Feliz primeiro aniversário, bebê', 'Parabéns pelo primeiro aninho do seu pequeno.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-014', 'id', 'Selamat ulang tahun pertama, si kecil', 'Selamat atas ulang tahun pertama buah hati.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-014', 'fr', 'Joyeux premier anniversaire, bébé', 'Félicitations pour le premier anniversaire de votre petit.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-014', 'th', 'สุขสันต์วันเกิดขวบแรก', 'ยินดีด้วยกับวันเกิดปีแรกของเจ้าตัวน้อย')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-014', 'hi', 'पहला जन्मदिन मुबारक', 'नन्हे के पहले जन्मदिन की बधाई।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-014', 'tw', '寶寶週歲快樂', '衷心祝賀寶寶一週歲生日。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-014', 'de', 'Alles Gute zum ersten Geburtstag, Baby', 'Herzlichen Glückwunsch zum ersten Geburtstag eures Kleinen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-014', 'it', 'Buon primo compleanno, piccolo', 'Congratulazioni per il primo compleanno del tuo piccolo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-014', 'ru', 'С первым днём рождения, малыш', 'Поздравляю с первым днём рождения вашего малыша.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-014', 'tr', 'Bebeğim, ilk yaşın kutlu olsun', 'Miniğinizin ilk yaş günü için tebrikler.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-014', 'ms', 'Selamat hari lahir pertama, sayang', 'Tahniah atas hari lahir pertama si kecil anda.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-014', 'fil', 'Maligayang unang kaarawan, baby', 'Congratulations sa unang kaarawan ng iyong munting anghel.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-014', 'bn', 'শুভ প্রথম জন্মদিন, সোনা', 'তোমার ছোট্ট সোনার প্রথম জন্মদিনের অভিনন্দন।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-014', 'ar', 'عيد ميلاد أول سعيد يا صغيري', 'تهانينا بعيد ميلاد طفلكم الأول.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('celebrate-014', 'background', null, '/cards/celebrate-002.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('celebrate-015', 'celebrate', '{"theme":"golden","palette":["#FFF6DC","#F2C14E","#B8860B"],"seed":2367781}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true,"style":"frame"}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('celebrate-015', 'ko', '수상 축하드려요', '노력의 결실을 진심으로 축하합니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-015', 'en', 'Congrats on Your Award', 'Your hard work has borne fruit.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-015', 'ja', '受賞おめでとう', '努力が実りましたね。心からおめでとう。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-015', 'zh', '恭喜获奖', '努力终于结出了果实。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-015', 'es', 'Felicidades por tu premio', 'Tu esfuerzo ha dado frutos.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-015', 'vi', 'Chúc mừng đạt giải', 'Nỗ lực của bạn đã đơm hoa kết trái.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-015', 'pt', 'Parabéns pelo prêmio', 'Seu esforço deu frutos.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-015', 'id', 'Selamat atas penghargaannya', 'Kerja kerasmu membuahkan hasil.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-015', 'fr', 'Bravo pour votre prix', 'Vos efforts ont porté leurs fruits.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-015', 'th', 'ยินดีด้วยกับรางวัล', 'ความพยายามของคุณผลิดอกออกผลแล้ว')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-015', 'hi', 'पुरस्कार की बधाई', 'आपकी मेहनत का फल मिला है।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-015', 'tw', '恭喜獲獎', '努力終於結出了果實。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-015', 'de', 'Glückwunsch zur Auszeichnung', 'Deine harte Arbeit hat Früchte getragen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-015', 'it', 'Complimenti per il premio', 'Il tuo duro lavoro ha dato i suoi frutti.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-015', 'ru', 'Поздравляю с наградой', 'Ваш упорный труд принёс плоды.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-015', 'tr', 'Ödülün için tebrikler', 'Emeğin meyvesini verdi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-015', 'ms', 'Tahniah atas anugerah anda', 'Kerja keras anda membuahkan hasil.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-015', 'fil', 'Congrats sa parangal mo', 'Nagbunga ang sipag mo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-015', 'bn', 'পুরস্কারের জন্য অভিনন্দন', 'তোমার কঠোর পরিশ্রম ফল দিয়েছে।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-015', 'ar', 'مبروك الجائزة', 'جهدك الشاق أثمر.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('celebrate-015', 'background', null, '/cards/celebrate-001.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('good-night-011', 'good-night', '{"theme":"night","palette":["#0F1E3D","#24407A","#F7E27E"],"seed":2375700}'::jsonb, '{"font":"noto-sans","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('good-night-011', 'ko', '잘 자요', '오늘 밤 꿈속에서 만나요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-011', 'en', 'Sleep Tight', 'See you in my dreams tonight.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-011', 'ja', 'おやすみ', '今夜、夢の中で会おうね。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-011', 'zh', '晚安', '今晚梦里见。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-011', 'es', 'Que duermas bien', 'Nos vemos en mis sueños esta noche.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-011', 'vi', 'Ngủ ngon nhé', 'Hẹn gặp trong giấc mơ đêm nay.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-011', 'pt', 'Durma bem', 'Até nos meus sonhos esta noite.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-011', 'id', 'Tidur nyenyak', 'Sampai jumpa di mimpi malam ini.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-011', 'fr', 'Dors bien', 'On se retrouve dans mes rêves ce soir.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-011', 'th', 'หลับฝันดีนะ', 'เจอกันในฝันคืนนี้')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-011', 'hi', 'चैन से सोइए', 'आज रात सपनों में मिलते हैं।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-011', 'tw', '晚安', '今晚夢裡見。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-011', 'de', 'Schlaf gut', 'Wir sehen uns heute Nacht in meinen Träumen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-011', 'it', 'Dormi bene', 'Ci vediamo stanotte nei miei sogni.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-011', 'ru', 'Спи крепко', 'Увидимся этой ночью во сне.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-011', 'tr', 'İyi uyu', 'Bu gece rüyalarımda görüşürüz.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-011', 'ms', 'Tidur nyenyak', 'Jumpa awak malam ini dalam mimpi saya.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-011', 'fil', 'Matulog nang mahimbing', 'Magkita tayo mamayang gabi sa panaginip ko.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-011', 'bn', 'নিশ্চিন্তে ঘুমাও', 'আজ রাতে আমার স্বপ্নে দেখা হবে।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-011', 'ar', 'نم هانئًا', 'أراك في أحلامي الليلة.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('good-night-011', 'background', null, '/cards/good-night-002.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('good-night-012', 'good-night', '{"theme":"night","palette":["#1B1035","#3E2A78","#FFD27A"],"seed":2383619}'::jsonb, '{"font":"gowun","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('good-night-012', 'ko', '평온한 밤', '모든 걱정 내려놓고 푹 쉬세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-012', 'en', 'A Peaceful Night', 'Put your worries down and rest well.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-012', 'ja', '安らかな夜', '心配ごとは置いて、ゆっくり休んでね。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-012', 'zh', '平静的夜', '放下所有烦恼，好好休息。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-012', 'es', 'Una noche en paz', 'Deja tus preocupaciones y descansa.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-012', 'vi', 'Đêm bình yên', 'Gác lại lo âu và nghỉ ngơi thật tốt.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-012', 'pt', 'Uma noite de paz', 'Deixe as preocupações de lado e descanse.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-012', 'id', 'Malam yang damai', 'Letakkan semua kekhawatiran dan istirahatlah.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-012', 'fr', 'Une nuit paisible', 'Posez vos soucis et reposez-vous bien.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-012', 'th', 'ค่ำคืนที่สงบ', 'วางความกังวลลงแล้วพักผ่อนนะ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-012', 'hi', 'शांत रात', 'चिंताएँ छोड़िए और अच्छे से आराम कीजिए।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-012', 'tw', '平靜的夜', '放下所有煩惱，好好休息。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-012', 'de', 'Eine friedliche Nacht', 'Leg deine Sorgen ab und ruh dich gut aus.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-012', 'it', 'Una notte serena', 'Deponi le tue preoccupazioni e riposa bene.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-012', 'ru', 'Спокойная ночь', 'Отложи тревоги и хорошо отдохни.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-012', 'tr', 'Huzurlu bir gece', 'Endişelerini bırak ve iyi dinlen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-012', 'ms', 'Malam yang damai', 'Letakkan kebimbangan dan berehatlah dengan baik.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-012', 'fil', 'Isang payapang gabi', 'Ibaba ang mga alalahanin at magpahinga nang mabuti.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-012', 'bn', 'একটি শান্ত রাত', 'দুশ্চিন্তা নামিয়ে রেখে ভালো করে বিশ্রাম নাও।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-012', 'ar', 'ليلة هادئة', 'ضع همومك جانبًا واسترح جيدًا.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('good-night-012', 'background', null, '/cards/good-night-001.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('good-night-013', 'good-night', '{"theme":"night","palette":["#0F1E3D","#24407A","#F7E27E"],"seed":2391538}'::jsonb, '{"font":"jua","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('good-night-013', 'ko', '포근한 꿈', '구름처럼 포근한 꿈 꾸세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-013', 'en', 'Cozy Dreams', 'Dream dreams as soft as clouds.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-013', 'ja', 'ふわふわの夢', '雲のようにやわらかい夢を見てね。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-013', 'zh', '柔软的梦', '做一个像云朵一样柔软的梦。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-013', 'es', 'Sueños suaves', 'Que tus sueños sean suaves como nubes.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-013', 'vi', 'Giấc mơ êm ái', 'Mơ những giấc mơ mềm như mây.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-013', 'pt', 'Sonhos macios', 'Sonhe sonhos macios como nuvens.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-013', 'id', 'Mimpi lembut', 'Semoga mimpimu selembut awan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-013', 'fr', 'Rêves tout doux', 'Des rêves aussi doux que des nuages.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-013', 'th', 'ฝันนุ่มนวล', 'ฝันดีนุ่มนิ่มเหมือนก้อนเมฆ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-013', 'hi', 'मुलायम सपने', 'बादलों जैसे नरम सपने देखें।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-013', 'tw', '柔軟的夢', '做一個像雲朵一樣柔軟的夢。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-013', 'de', 'Gemütliche Träume', 'Träum Träume, so weich wie Wolken.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-013', 'it', 'Sogni morbidi', 'Fai sogni soffici come nuvole.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-013', 'ru', 'Уютные сны', 'Пусть снятся сны, мягкие, как облака.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-013', 'tr', 'Rahat rüyalar', 'Bulutlar kadar yumuşak rüyalar gör.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-013', 'ms', 'Mimpi yang selesa', 'Bermimpilah mimpi selembut awan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-013', 'fil', 'Maaliwalas na panaginip', 'Managinip ng mga panaginip na kasinglambot ng mga ulap.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-013', 'bn', 'আরামের স্বপ্ন', 'মেঘের মতো নরম স্বপ্ন দেখো।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-013', 'ar', 'أحلام دافئة', 'احلم بأحلام ناعمة كالغيوم.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('good-night-013', 'background', null, '/cards/good-night-001.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('good-night-014', 'good-night', '{"theme":"snow","palette":["#EAF4FF","#B8D8F8","#2C5F8A"],"seed":2399457}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('good-night-014', 'ko', '오늘도 고마웠어요', '좋은 밤 보내고 내일 또 만나요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-014', 'en', 'Thanks for Today', 'Good night, and see you tomorrow.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-014', 'ja', '今日もありがとう', 'おやすみなさい、また明日ね。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-014', 'zh', '谢谢你今天的陪伴', '晚安，明天见。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-014', 'es', 'Gracias por hoy', 'Buenas noches, hasta mañana.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-014', 'vi', 'Cảm ơn vì hôm nay', 'Chúc ngủ ngon, mai gặp lại nhé.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-014', 'pt', 'Obrigado por hoje', 'Boa noite, até amanhã.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-014', 'id', 'Terima kasih untuk hari ini', 'Selamat malam, sampai jumpa besok.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-014', 'fr', 'Merci pour aujourd’hui', 'Bonne nuit, et à demain.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-014', 'th', 'ขอบคุณสำหรับวันนี้', 'ราตรีสวัสดิ์ พรุ่งนี้เจอกัน')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-014', 'hi', 'आज के लिए धन्यवाद', 'शुभ रात्रि, कल मिलते हैं।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-014', 'tw', '謝謝你今天的陪伴', '晚安，明天見。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-014', 'de', 'Danke für heute', 'Gute Nacht, bis morgen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-014', 'it', 'Grazie per oggi', 'Buonanotte, a domani.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-014', 'ru', 'Спасибо за сегодняшний день', 'Доброй ночи и до завтра.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-014', 'tr', 'Bugün için teşekkürler', 'İyi geceler, yarın görüşürüz.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-014', 'ms', 'Terima kasih untuk hari ini', 'Selamat malam, jumpa esok.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-014', 'fil', 'Salamat sa araw na ito', 'Magandang gabi, hanggang bukas.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-014', 'bn', 'আজকের জন্য ধন্যবাদ', 'শুভ রাত্রি, কাল দেখা হবে।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-014', 'ar', 'شكرًا على اليوم', 'تصبح على خير، وأراك غدًا.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('good-night-014', 'background', null, '/cards/good-night-002.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('good-night-015', 'good-night', '{"theme":"night","palette":["#0F1E3D","#24407A","#F7E27E"],"seed":2407376}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('good-night-015', 'ko', '달님이 지켜 줄 거예요', '편안하게 잠드세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-015', 'en', 'The Moon Is Watching Over You', 'Sleep peacefully.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-015', 'ja', 'お月さまが見守ってくれる', '安心してぐっすり眠ってね。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-015', 'zh', '月亮会守护你', '安心入睡吧。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-015', 'es', 'La luna te cuida', 'Duerme tranquilo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-015', 'vi', 'Trăng sẽ canh giấc cho bạn', 'Ngủ thật yên nhé.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-015', 'pt', 'A lua cuida de você', 'Durma em paz.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-015', 'id', 'Bulan menjagamu', 'Tidurlah dengan tenang.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-015', 'fr', 'La lune veille sur toi', 'Dors en paix.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-015', 'th', 'พระจันทร์จะคอยดูแล', 'หลับให้สบายนะ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-015', 'hi', 'चाँद आपकी रखवाली कर रहा है', 'चैन की नींद सोइए।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-015', 'tw', '月亮會守護你', '安心入睡吧。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-015', 'de', 'Der Mond wacht über dich', 'Schlaf friedlich.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-015', 'it', 'La luna veglia su di te', 'Dormi in pace.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-015', 'ru', 'Луна хранит тебя', 'Спи спокойно.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-015', 'tr', 'Ay sana göz kulak oluyor', 'Huzurla uyu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-015', 'ms', 'Bulan menjaga anda', 'Tidurlah dengan aman.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-015', 'fil', 'Binabantayan ka ng buwan', 'Matulog nang payapa.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-015', 'bn', 'চাঁদ তোমাকে পাহারা দিচ্ছে', 'শান্তিতে ঘুমাও।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-015', 'ar', 'القمر يحرسك', 'نم بسلام.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('good-night-015', 'background', null, '/cards/good-night-001.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('birthday-011', 'birthday', '{"theme":"cake","palette":["#FFF0F5","#FFB6C1","#8E7CC3"],"seed":2415295}'::jsonb, '{"font":"noto-sans","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true,"style":"frame"}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('birthday-011', 'ko', '생일 축하드려요', '태어나 주셔서 정말 감사합니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-011', 'en', 'Happy Birthday', 'So thankful that you were born.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-011', 'ja', 'お誕生日おめでとうございます', '生まれてきてくれて本当にありがとう。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-011', 'zh', '祝您生日快乐', '真心感谢你来到这个世界。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-011', 'es', 'Feliz cumpleaños', 'Qué alegría que hayas nacido.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-011', 'vi', 'Chúc mừng sinh nhật', 'Thật biết ơn vì bạn đã ra đời.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-011', 'pt', 'Feliz aniversário', 'Que bom que você nasceu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-011', 'id', 'Selamat ulang tahun', 'Sangat bersyukur kamu terlahir.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-011', 'fr', 'Joyeux anniversaire', 'Si heureux que vous soyez né.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-011', 'th', 'สุขสันต์วันเกิด', 'ขอบคุณที่เกิดมานะ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-011', 'hi', 'जन्मदिन मुबारक', 'आपका जन्म हुआ, इसके लिए बहुत आभारी हूँ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-011', 'tw', '祝您生日快樂', '真心感謝你來到這個世界。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-011', 'de', 'Alles Gute zum Geburtstag', 'So dankbar, dass es dich gibt.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-011', 'it', 'Buon compleanno', 'Sono così grato che tu sia nato.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-011', 'ru', 'С днём рождения', 'Так благодарен, что ты родился.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-011', 'tr', 'Doğum günün kutlu olsun', 'Doğduğun için çok minnettarım.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-011', 'ms', 'Selamat hari lahir', 'Sungguh bersyukur awak dilahirkan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-011', 'fil', 'Maligayang kaarawan', 'Lubos akong nagpapasalamat na ipinanganak ka.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-011', 'bn', 'শুভ জন্মদিন', 'তুমি জন্ম নিয়েছ বলে আমি খুব কৃতজ্ঞ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-011', 'ar', 'عيد ميلاد سعيد', 'شاكر جدًا أنك وُلدت.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('birthday-011', 'background', null, '/cards/birthday-002.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('birthday-012', 'birthday', '{"theme":"hearts","palette":["#FFE8EE","#FF8FAB","#E63E6D"],"seed":2423214}'::jsonb, '{"font":"gowun","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true,"style":"frame"}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('birthday-012', 'ko', '행복한 생일 보내세요', '오늘 하루 마음껏 축하받으세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-012', 'en', 'Have a Happy Birthday', 'Enjoy every bit of today.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-012', 'ja', '幸せな誕生日を', '今日は思いきりお祝いされてね。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-012', 'zh', '生日快乐', '今天尽情接受大家的祝福吧。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-012', 'es', 'Que pases un feliz cumpleaños', 'Disfruta cada momento de hoy.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-012', 'vi', 'Sinh nhật hạnh phúc', 'Tận hưởng trọn vẹn ngày hôm nay nhé.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-012', 'pt', 'Tenha um feliz aniversário', 'Aproveite cada pedacinho de hoje.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-012', 'id', 'Selamat ulang tahun yang bahagia', 'Nikmati setiap saat hari ini.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-012', 'fr', 'Passez un joyeux anniversaire', 'Profitez de chaque instant aujourd’hui.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-012', 'th', 'สุขสันต์วันเกิดนะ', 'สนุกกับทุกช่วงเวลาของวันนี้')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-012', 'hi', 'खुशियों भरा जन्मदिन हो', 'आज के हर पल का आनंद लें।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-012', 'tw', '生日快樂', '今天盡情接受大家的祝福吧。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-012', 'de', 'Hab einen schönen Geburtstag', 'Genieße jeden Moment des heutigen Tages.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-012', 'it', 'Passa un felice compleanno', 'Goditi ogni momento di oggi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-012', 'ru', 'Счастливого дня рождения', 'Наслаждайся каждым мгновением сегодняшнего дня.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-012', 'tr', 'Mutlu bir doğum günü geçir', 'Bugünün her anının tadını çıkar.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-012', 'ms', 'Selamat menyambut hari lahir', 'Nikmati setiap saat hari ini.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-012', 'fil', 'Magkaroon ng masayang kaarawan', 'Mag-enjoy sa bawat bahagi ng araw na ito.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-012', 'bn', 'সুখী একটি জন্মদিন কাটাও', 'আজকের প্রতিটি মুহূর্ত উপভোগ করো।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-012', 'ar', 'عيد ميلاد سعيد لك', 'استمتع بكل لحظة من اليوم.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('birthday-012', 'background', null, '/cards/birthday-001.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('birthday-013', 'birthday', '{"theme":"cake","palette":["#FFF0F5","#FFB6C1","#8E7CC3"],"seed":2431133}'::jsonb, '{"font":"jua","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true,"style":"frame"}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('birthday-013', 'ko', '생일 축하해, 사랑해', '네가 있어 내 세상이 빛나.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-013', 'en', 'Happy Birthday, I Love You', 'You make my world brighter.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-013', 'ja', '誕生日おめでとう、大好き', 'あなたがいるから私の世界は輝いています。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-013', 'zh', '生日快乐，我爱你', '有你，我的世界才这么明亮。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-013', 'es', 'Feliz cumpleaños, te quiero', 'Haces mi mundo más luminoso.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-013', 'vi', 'Sinh nhật vui vẻ, thương bạn', 'Bạn làm thế giới của mình sáng hơn.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-013', 'pt', 'Feliz aniversário, te amo', 'Você deixa meu mundo mais bonito.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-013', 'id', 'Selamat ulang tahun, sayang', 'Kamu membuat duniaku lebih cerah.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-013', 'fr', 'Joyeux anniversaire, je t’aime', 'Tu rends mon monde plus lumineux.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-013', 'th', 'สุขสันต์วันเกิด รักนะ', 'คุณทำให้โลกของฉันสดใส')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-013', 'hi', 'जन्मदिन मुबारक, ढेर सारा प्यार', 'आप मेरी दुनिया को और रोशन करते हैं।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-013', 'tw', '生日快樂，我愛你', '有你，我的世界才這麼明亮。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-013', 'de', 'Alles Gute zum Geburtstag, ich liebe dich', 'Du machst meine Welt heller.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-013', 'it', 'Buon compleanno, ti amo', 'Rendi il mio mondo più luminoso.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-013', 'ru', 'С днём рождения, люблю тебя', 'Ты делаешь мой мир ярче.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-013', 'tr', 'Doğum günün kutlu olsun, seni seviyorum', 'Dünyamı daha parlak yapıyorsun.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-013', 'ms', 'Selamat hari lahir, saya sayang awak', 'Awak menjadikan dunia saya lebih cerah.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-013', 'fil', 'Maligayang kaarawan, mahal kita', 'Pinasisigla mo ang mundo ko.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-013', 'bn', 'শুভ জন্মদিন, ভালোবাসি', 'তুমি আমার পৃথিবীকে আরও উজ্জ্বল করো।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-013', 'ar', 'عيد ميلاد سعيد، أحبك', 'أنت تجعل عالمي أكثر إشراقًا.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('birthday-013', 'background', null, '/cards/birthday-001.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('birthday-014', 'birthday', '{"theme":"golden","palette":["#2B2116","#E9A23B","#FFD27A"],"seed":2439052}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true,"style":"frame"}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('birthday-014', 'ko', '특별한 날 축하해요', '올해도 꿈꾸는 모든 것을 이루세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-014', 'en', 'Happy Special Day', 'May you achieve everything you dream of this year.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-014', 'ja', '特別な日おめでとう', '今年も夢をすべて叶えてね。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-014', 'zh', '特别的日子快乐', '愿你今年梦想成真。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-014', 'es', 'Feliz día especial', 'Que este año logres todo lo que sueñas.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-014', 'vi', 'Chúc mừng ngày đặc biệt', 'Chúc năm nay bạn đạt được mọi ước mơ.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-014', 'pt', 'Feliz dia especial', 'Que este ano você conquiste tudo o que sonha.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-014', 'id', 'Selamat di hari istimewa', 'Semoga tahun ini semua impianmu tercapai.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-014', 'fr', 'Joyeux jour spécial', 'Que cette année vous réalisiez tous vos rêves.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-014', 'th', 'สุขสันต์วันพิเศษ', 'ขอให้ปีนี้ทำทุกความฝันได้สำเร็จ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-014', 'hi', 'ख़ास दिन मुबारक', 'इस साल आपके सारे सपने पूरे हों।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-014', 'tw', '特別的日子快樂', '願你今年夢想成真。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-014', 'de', 'Einen schönen Ehrentag', 'Du sollst in diesem Jahr alles erreichen, wovon du träumst.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-014', 'it', 'Buon giorno speciale', 'Che quest’anno tu possa realizzare tutto ciò che sogni.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-014', 'ru', 'Счастливого особенного дня', 'Пусть в этом году исполнится всё, о чём ты мечтаешь.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-014', 'tr', 'Özel gününüz kutlu olsun', 'Bu yıl hayal ettiğin her şeye ulaşman dileğiyle.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-014', 'ms', 'Selamat hari istimewa', 'Semoga awak mencapai semua yang diimpikan tahun ini.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-014', 'fil', 'Maligayang espesyal na araw', 'Nawa''y makamit mo ang lahat ng pinapangarap mo ngayong taon.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-014', 'bn', 'শুভ বিশেষ দিন', 'এ বছর তুমি যা স্বপ্ন দেখো সবই অর্জন করো।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-014', 'ar', 'يوم مميز سعيد', 'لتحقق كل ما تحلم به هذا العام.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('birthday-014', 'background', null, '/cards/birthday-002.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('birthday-015', 'birthday', '{"theme":"flowers","palette":["#EEE6FF","#B79CFF","#F6A6C9"],"seed":2446971}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true,"style":"frame"}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('birthday-015', 'ko', '생일 축하합니다', '건강하고 행복한 한 해 되세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-015', 'en', 'Happy Birthday!', 'Wishing you a healthy, happy year.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-015', 'ja', 'お誕生日おめでとう', '健康で幸せな一年になりますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-015', 'zh', '生日快乐！', '祝你新的一年健康快乐。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-015', 'es', '¡Feliz cumpleaños!', 'Te deseo un año sano y feliz.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-015', 'vi', 'Chúc mừng sinh nhật!', 'Chúc một năm khỏe mạnh, hạnh phúc.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-015', 'pt', 'Feliz aniversário!', 'Desejo um ano saudável e feliz.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-015', 'id', 'Selamat ulang tahun!', 'Semoga setahun ke depan sehat dan bahagia.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-015', 'fr', 'Joyeux anniversaire !', 'Je vous souhaite une année heureuse et en bonne santé.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-015', 'th', 'สุขสันต์วันเกิด', 'ขอให้ปีนี้แข็งแรงและมีความสุข')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-015', 'hi', 'जन्मदिन मुबारक!', 'आपका साल स्वस्थ और खुशहाल हो।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-015', 'tw', '生日快樂！', '祝你新的一年健康快樂。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-015', 'de', 'Alles Gute zum Geburtstag!', 'Ich wünsche dir ein gesundes, glückliches Jahr.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-015', 'it', 'Buon compleanno!', 'Ti auguro un anno sano e felice.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-015', 'ru', 'С днём рождения!', 'Желаю здорового и счастливого года.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-015', 'tr', 'Doğum günün kutlu olsun!', 'Sana sağlıklı ve mutlu bir yıl diliyorum.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-015', 'ms', 'Selamat hari lahir!', 'Mendoakan tahun yang sihat dan bahagia.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-015', 'fil', 'Maligayang kaarawan!', 'Nais ko ang malusog at masayang taon para sa iyo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-015', 'bn', 'শুভ জন্মদিন!', 'সুস্থ ও সুখী একটি বছর কামনা করি।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-015', 'ar', 'عيد ميلاد سعيد!', 'أتمنى لك عامًا صحيًا وسعيدًا.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('birthday-015', 'background', null, '/cards/birthday-001.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('get-well-006', 'get-well', '{"theme":"nature","palette":["#D7ECFF","#8FC1E8","#4E8C5E"],"seed":2454890}'::jsonb, '{"font":"noto-sans","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('get-well-006', 'ko', '쾌유를 빕니다', '하루빨리 털고 일어나시길 바랍니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-006', 'en', 'Get Well Soon', 'Hoping you will be up and about very soon.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-006', 'ja', '一日も早いご回復を', '早く元気になられますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-006', 'zh', '祝你早日康复', '希望你很快就能好起来。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-006', 'es', 'Que te mejores pronto', 'Espero verte de pie muy pronto.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-006', 'vi', 'Chúc mau khỏe', 'Mong bạn sớm khỏe lại.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-006', 'pt', 'Melhoras', 'Espero ver você de pé muito em breve.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-006', 'id', 'Lekas sembuh', 'Semoga cepat bisa beraktivitas lagi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-006', 'fr', 'Bon rétablissement', 'J’espère vous voir sur pied très bientôt.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-006', 'th', 'ขอให้หายป่วยไวๆ', 'ขอให้ลุกขึ้นมาแข็งแรงเร็วๆ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-006', 'hi', 'जल्दी ठीक हो जाइए', 'आप बहुत जल्द फिर से चलने-फिरने लगें।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-006', 'tw', '祝你早日康復', '希望你很快就能好起來。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-006', 'de', 'Gute Besserung', 'Ich hoffe, du bist sehr bald wieder auf den Beinen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-006', 'it', 'Buona guarigione', 'Spero che presto sarai di nuovo in piedi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-006', 'ru', 'Выздоравливай скорее', 'Надеюсь, ты скоро будешь на ногах.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-006', 'tr', 'Geçmiş olsun', 'Umarım çok yakında ayağa kalkarsın.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-006', 'ms', 'Semoga cepat sembuh', 'Saya harap awak akan segera pulih.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-006', 'fil', 'Magpagaling ka na', 'Sana''y makabangon ka na sa lalong madaling panahon.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-006', 'bn', 'শিগগির সুস্থ হও', 'আশা করি খুব শিগগিরই উঠে দাঁড়াবে।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-006', 'ar', 'شفاء عاجل', 'آمل أن تعود إلى نشاطك قريبًا جدًا.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('get-well-006', 'background', null, '/cards/theme-get-well2-rainbow.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('get-well-007', 'get-well', '{"theme":"leaves","palette":["#FFF4E0","#F2A65A","#C0392B"],"seed":2462809}'::jsonb, '{"font":"gowun","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('get-well-007', 'ko', '푹 쉬세요', '지금은 몸을 돌보는 게 먼저예요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-007', 'en', 'Rest Well', 'Right now, taking care of yourself comes first.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-007', 'ja', 'ゆっくり休んでね', '今は体を大切にすることがいちばんです。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-007', 'zh', '好好休息', '现在最重要的是照顾好自己。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-007', 'es', 'Descansa', 'Ahora lo primero es cuidarte.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-007', 'vi', 'Nghỉ ngơi nhé', 'Lúc này chăm sóc bản thân là trên hết.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-007', 'pt', 'Descanse bem', 'Agora o mais importante é se cuidar.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-007', 'id', 'Istirahat yang cukup', 'Sekarang yang utama adalah merawat diri.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-007', 'fr', 'Reposez-vous bien', 'Pour l’instant, prendre soin de vous passe avant tout.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-007', 'th', 'พักผ่อนนะ', 'ตอนนี้ดูแลตัวเองสำคัญที่สุด')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-007', 'hi', 'अच्छे से आराम करें', 'अभी अपना ख़याल रखना सबसे ज़रूरी है।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-007', 'tw', '好好休息', '現在最重要的是照顧好自己。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-007', 'de', 'Ruh dich gut aus', 'Jetzt geht es zuerst darum, auf dich zu achten.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-007', 'it', 'Riposa bene', 'In questo momento prenderti cura di te viene prima di tutto.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-007', 'ru', 'Хорошо отдыхай', 'Сейчас забота о себе — на первом месте.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-007', 'tr', 'İyi dinlen', 'Şu anda kendine bakmak her şeyden önce geliyor.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-007', 'ms', 'Berehatlah dengan baik', 'Sekarang, menjaga diri adalah yang utama.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-007', 'fil', 'Magpahinga nang mabuti', 'Sa ngayon, mas mahalaga ang pag-aalaga sa sarili.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-007', 'bn', 'ভালো করে বিশ্রাম নাও', 'এখন নিজের যত্ন নেওয়াই সবার আগে।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-007', 'ar', 'استرح جيدًا', 'الآن، العناية بنفسك تأتي أولًا.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('get-well-007', 'background', null, '/cards/theme-get-well2-honeylemon.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('get-well-008', 'get-well', '{"theme":"watercolor","palette":["#F4F1FF","#C7B8F5","#F9C6D3"],"seed":2470728}'::jsonb, '{"font":"jua","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('get-well-008', 'ko', '수술 잘 되길', '모든 것이 잘될 거예요. 응원합니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-008', 'en', 'Wishing You a Good Surgery', 'Everything will be fine. I am cheering for you.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-008', 'ja', '手術の成功を祈って', 'きっと大丈夫。応援しています。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-008', 'zh', '祝手术顺利', '一切都会好的，我为你加油。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-008', 'es', 'Que salga muy bien la operación', 'Todo saldrá bien. Te estoy apoyando.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-008', 'vi', 'Chúc ca phẫu thuật thành công', 'Mọi chuyện sẽ ổn. Mình luôn cổ vũ bạn.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-008', 'pt', 'Boa cirurgia', 'Vai dar tudo certo. Estou torcendo por você.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-008', 'id', 'Semoga operasinya lancar', 'Semua akan baik-baik saja. Aku mendukungmu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-008', 'fr', 'Bonne opération', 'Tout va bien se passer. Je suis avec vous.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-008', 'th', 'ขอให้ผ่าตัดราบรื่น', 'ทุกอย่างจะเรียบร้อย เป็นกำลังใจให้นะ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-008', 'hi', 'ऑपरेशन के लिए शुभकामनाएँ', 'सब ठीक होगा, मेरी शुभकामनाएँ साथ हैं।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-008', 'tw', '祝手術順利', '一切都會好的，我為你加油。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-008', 'de', 'Alles Gute für die OP', 'Alles wird gut. Ich drücke dir die Daumen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-008', 'it', 'Buona fortuna per l’intervento', 'Andrà tutto bene. Faccio il tifo per te.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-008', 'ru', 'Удачной операции', 'Всё будет хорошо. Я болею за тебя.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-008', 'tr', 'Ameliyatın hayırlı olsun', 'Her şey yoluna girecek. Senin için tezahürat yapıyorum.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-008', 'ms', 'Semoga pembedahan berjaya', 'Semuanya akan baik-baik saja. Saya menyokong awak.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-008', 'fil', 'Good luck sa operasyon', 'Magiging maayos ang lahat. Sinusuportahan kita.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-008', 'bn', 'অপারেশনের জন্য শুভকামনা', 'সব ঠিক হয়ে যাবে। আমি তোমার জন্য শুভকামনা করছি।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-008', 'ar', 'أتمنى لك عملية ناجحة', 'سيكون كل شيء بخير. أنا أشجعك.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('get-well-008', 'background', null, '/cards/theme-get-well2-sprout.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('get-well-009', 'get-well', '{"theme":"sunrise","palette":["#FFC3A0","#FFAFBD","#FF8C6B"],"seed":2478647}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('get-well-009', 'ko', '기운 내세요', '따뜻한 마음으로 회복을 기원합니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-009', 'en', 'Keep Your Spirits Up', 'Wishing you a warm and speedy recovery.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-009', 'ja', '元気を出してね', '温かい気持ちで回復を祈っています。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-009', 'zh', '打起精神', '用温暖的心祝你早日康复。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-009', 'es', 'Ánimo', 'Te deseo una pronta y cálida recuperación.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-009', 'vi', 'Vững tinh thần nhé', 'Chúc bạn mau chóng bình phục.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-009', 'pt', 'Ânimo', 'Desejo uma recuperação rápida e tranquila.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-009', 'id', 'Tetap semangat', 'Semoga lekas pulih dengan hangat.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-009', 'fr', 'Gardez le moral', 'Je vous souhaite un prompt et doux rétablissement.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-009', 'th', 'สู้ๆ นะ', 'ขอให้หายดีโดยเร็ว')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-009', 'hi', 'हौसला बनाए रखें', 'आप जल्दी और पूरी तरह स्वस्थ हों।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-009', 'tw', '打起精神', '用溫暖的心祝你早日康復。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-009', 'de', 'Halte den Mut hoch', 'Ich wünsche dir eine herzliche und schnelle Genesung.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-009', 'it', 'Mantieni alto il morale', 'Ti auguro una guarigione serena e rapida.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-009', 'ru', 'Не падайте духом', 'Желаю тёплого и скорого выздоровления.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-009', 'tr', 'Moralini yüksek tut', 'Sıcak ve hızlı bir iyileşme diliyorum.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-009', 'ms', 'Tabahkan semangat', 'Mendoakan pemulihan yang hangat dan cepat.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-009', 'fil', 'Panatilihing mataas ang loob', 'Nais ko ang mainit at mabilis na paggaling mo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-009', 'bn', 'মনোবল ধরে রাখো', 'উষ্ণ ও দ্রুত আরোগ্য কামনা করি।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-009', 'ar', 'ارفع معنوياتك', 'أتمنى لك شفاءً دافئًا وسريعًا.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('get-well-009', 'background', null, '/cards/theme-get-well2-curtain.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('get-well-010', 'get-well', '{"theme":"simple","palette":["#FFF8F0","#D8B48A","#8B5E3C"],"seed":2486566}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('get-well-010', 'ko', '건강한 모습으로', '다시 웃으며 만날 날을 기다려요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-010', 'en', 'See You Well Again', 'Looking forward to smiling together again.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-010', 'ja', '元気な姿で', 'また笑顔で会える日を待っています。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-010', 'zh', '期待健康的你', '期待我们再次笑着见面。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-010', 'es', 'Hasta verte bien', 'Con ganas de volver a sonreír juntos.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-010', 'vi', 'Hẹn gặp bạn khỏe mạnh', 'Mong ngày lại cùng nhau cười vui.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-010', 'pt', 'Até logo, com saúde', 'Ansioso para sorrirmos juntos de novo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-010', 'id', 'Sampai jumpa dalam keadaan sehat', 'Menantikan saat kita tertawa bersama lagi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-010', 'fr', 'À bientôt en forme', 'J’ai hâte de sourire à nouveau ensemble.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-010', 'th', 'แล้วเจอกันตอนหายดี', 'รอวันที่จะได้ยิ้มด้วยกันอีกครั้ง')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-010', 'hi', 'फिर स्वस्थ मिलेंगे', 'साथ में फिर मुस्कुराने का इंतज़ार है।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-010', 'tw', '期待健康的你', '期待我們再次笑著見面。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-010', 'de', 'Bis bald, wieder gesund', 'Ich freue mich darauf, wieder gemeinsam zu lächeln.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-010', 'it', 'A presto in salute', 'Non vedo l’ora di sorridere di nuovo insieme.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-010', 'ru', 'До встречи здоровыми', 'Жду, когда мы снова улыбнёмся вместе.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-010', 'tr', 'Sağlıklı görüşmek üzere', 'Tekrar birlikte gülümsemeyi dört gözle bekliyorum.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-010', 'ms', 'Jumpa lagi dalam keadaan sihat', 'Menantikan untuk tersenyum bersama lagi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-010', 'fil', 'Kita tayo ulit na malusog ka na', 'Inaabangan kong ngumiti ulit tayong magkasama.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-010', 'bn', 'সুস্থ অবস্থায় আবার দেখা হোক', 'আবার একসঙ্গে হাসার অপেক্ষায় আছি।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-010', 'ar', 'أراك معافى مجددًا', 'أتطلع إلى أن نبتسم معًا من جديد.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('get-well-010', 'background', null, '/cards/theme-get-well2-lake.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('family-007', 'family', '{"theme":"flowers","palette":["#FFE4EC","#F7A8C0","#E85D8A"],"seed":2494485}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('family-007', 'ko', '사랑하는 가족에게', '늘 곁에 있어 줘서 고마워요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-007', 'en', 'To My Dear Family', 'Thank you for always being there.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-007', 'ja', '大好きな家族へ', 'いつもそばにいてくれてありがとう。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-007', 'zh', '致亲爱的家人', '谢谢你们一直在我身边。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-007', 'es', 'Para mi querida familia', 'Gracias por estar siempre ahí.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-007', 'vi', 'Gửi gia đình yêu thương', 'Cảm ơn vì luôn ở bên.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-007', 'pt', 'Para minha querida família', 'Obrigado por estarem sempre por perto.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-007', 'id', 'Untuk keluargaku tersayang', 'Terima kasih sudah selalu ada.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-007', 'fr', 'À ma chère famille', 'Merci d’être toujours là.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-007', 'th', 'ถึงครอบครัวที่รัก', 'ขอบคุณที่อยู่ข้างกันเสมอ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-007', 'hi', 'मेरे प्यारे परिवार के लिए', 'हमेशा साथ रहने के लिए धन्यवाद।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-007', 'tw', '致親愛的家人', '謝謝你們一直在我身邊。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-007', 'de', 'Für meine liebe Familie', 'Danke, dass ihr immer da seid.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-007', 'it', 'Alla mia cara famiglia', 'Grazie di esserci sempre.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-007', 'ru', 'Моей дорогой семье', 'Спасибо, что вы всегда рядом.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-007', 'tr', 'Sevgili ailem', 'Her zaman yanımda olduğunuz için teşekkürler.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-007', 'ms', 'Untuk keluarga tersayang', 'Terima kasih kerana sentiasa ada.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-007', 'fil', 'Para sa mahal kong pamilya', 'Salamat sa laging pagiging nariyan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-007', 'bn', 'আমার প্রিয় পরিবারকে', 'সবসময় পাশে থাকার জন্য ধন্যবাদ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-007', 'ar', 'إلى عائلتي الحبيبة', 'شكرًا لأنكم دائمًا بجانبي.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('family-007', 'background', null, '/cards/theme-family2-album.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('family-008', 'family', '{"theme":"hearts","palette":["#FFE8EE","#FF8FAB","#E63E6D"],"seed":2502404}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('family-008', 'ko', '형제자매에게', '어릴 때부터 함께해 줘서 고마워.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-008', 'en', 'To My Siblings', 'Thank you for being with me since we were little.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-008', 'ja', 'きょうだいへ', '小さいころから一緒にいてくれてありがとう。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-008', 'zh', '致兄弟姐妹', '谢谢你们从小一路陪伴我。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-008', 'es', 'Para mis hermanos', 'Gracias por acompañarme desde pequeños.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-008', 'vi', 'Gửi anh chị em', 'Cảm ơn vì đã bên nhau từ thuở nhỏ.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-008', 'pt', 'Para meus irmãos', 'Obrigado por estarem comigo desde pequenos.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-008', 'id', 'Untuk saudara-saudaraku', 'Terima kasih sudah bersamaku sejak kecil.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-008', 'fr', 'À mes frères et sœurs', 'Merci d’être avec moi depuis toujours.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-008', 'th', 'ถึงพี่น้อง', 'ขอบคุณที่อยู่ด้วยกันมาตั้งแต่เด็ก')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-008', 'hi', 'मेरे भाई-बहनों के लिए', 'बचपन से साथ रहने के लिए धन्यवाद।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-008', 'tw', '致兄弟姐妹', '謝謝你們從小一路陪伴我。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-008', 'de', 'Für meine Geschwister', 'Danke, dass ihr seit unserer Kindheit bei mir seid.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-008', 'it', 'Ai miei fratelli e sorelle', 'Grazie di essere con me fin da piccoli.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-008', 'ru', 'Моим братьям и сёстрам', 'Спасибо, что вы со мной с самого детства.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-008', 'tr', 'Kardeşlerime', 'Küçüklüğümüzden beri benimle olduğunuz için teşekkürler.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-008', 'ms', 'Untuk adik-beradik saya', 'Terima kasih kerana bersama saya sejak kecil.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-008', 'fil', 'Para sa mga kapatid ko', 'Salamat sa pagsama sa akin mula pagkabata.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-008', 'bn', 'আমার ভাইবোনদের', 'ছোটবেলা থেকে আমার সঙ্গে থাকার জন্য ধন্যবাদ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-008', 'ar', 'إلى إخوتي', 'شكرًا لأنكم معي منذ الصغر.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('family-008', 'background', null, '/cards/theme-family2-orchard.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('family-009', 'family', '{"theme":"watercolor","palette":["#EFFAF4","#A8E6CF","#FFD3B6"],"seed":2510323}'::jsonb, '{"font":"noto-sans","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('family-009', 'ko', '우리 집이 최고', '가족과 함께하는 시간이 가장 행복해요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-009', 'en', 'Home Sweet Home', 'Time with family is the happiest time.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-009', 'ja', 'わが家がいちばん', '家族と過ごす時間がいちばん幸せです。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-009', 'zh', '家是最好的地方', '和家人在一起的时光最幸福。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-009', 'es', 'Hogar, dulce hogar', 'El tiempo en familia es el más feliz.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-009', 'vi', 'Nhà là nơi tuyệt nhất', 'Thời gian bên gia đình là hạnh phúc nhất.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-009', 'pt', 'Lar, doce lar', 'O tempo em família é o mais feliz.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-009', 'id', 'Rumahku istanaku', 'Waktu bersama keluarga adalah yang paling bahagia.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-009', 'fr', 'Rien ne vaut la maison', 'Le temps en famille est le plus heureux.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-009', 'th', 'บ้านคือที่ที่ดีที่สุด', 'เวลากับครอบครัวคือความสุขที่สุด')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-009', 'hi', 'घर जैसा सुख कहीं नहीं', 'परिवार के साथ बिताया समय सबसे खुशनुमा है।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-009', 'tw', '家是最好的地方', '和家人在一起的時光最幸福。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-009', 'de', 'Zuhause ist es am schönsten', 'Zeit mit der Familie ist die glücklichste Zeit.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-009', 'it', 'Casa dolce casa', 'Il tempo con la famiglia è il più felice.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-009', 'ru', 'Дом, милый дом', 'Время с семьёй — самое счастливое.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-009', 'tr', 'Evim, güzel evim', 'Aileyle geçen zaman en mutlu zamandır.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-009', 'ms', 'Rumahku syurgaku', 'Masa bersama keluarga ialah masa paling bahagia.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-009', 'fil', 'Home sweet home', 'Ang oras kasama ang pamilya ang pinakamasayang oras.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-009', 'bn', 'নিজের ঘরের মতো আর কিছু নেই', 'পরিবারের সঙ্গে কাটানো সময়ই সবচেয়ে সুখের।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-009', 'ar', 'ما أحلى البيت', 'الوقت مع العائلة أسعد الأوقات.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('family-009', 'background', null, '/cards/theme-family2-jangdok.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('family-010', 'family', '{"theme":"coffee","palette":["#FBEBD9","#D9A97A","#6E4127"],"seed":2518242}'::jsonb, '{"font":"gowun","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('family-010', 'ko', '손주에게', '건강하고 씩씩하게 자라렴.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-010', 'en', 'To My Grandchild', 'Grow up healthy and strong.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-010', 'ja', 'かわいい孫へ', '元気にすくすく育ってね。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-010', 'zh', '给孙儿', '健健康康、开开心心地长大吧。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-010', 'es', 'Para mi nieto', 'Crece sano y fuerte.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-010', 'vi', 'Gửi cháu yêu', 'Lớn lên thật khỏe mạnh nhé.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-010', 'pt', 'Para meu neto', 'Cresça forte e saudável.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-010', 'id', 'Untuk cucuku', 'Tumbuhlah sehat dan kuat.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-010', 'fr', 'À mon petit-enfant', 'Grandis en bonne santé et plein de force.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-010', 'th', 'ถึงหลานรัก', 'โตขึ้นมาแข็งแรงนะ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-010', 'hi', 'मेरे प्यारे पोते-पोती के लिए', 'स्वस्थ और मज़बूत बनकर बड़े हो।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-010', 'tw', '給孫兒', '健健康康、開開心心地長大吧。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-010', 'de', 'Für mein Enkelkind', 'Wachse gesund und stark auf.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-010', 'it', 'Al mio nipotino', 'Cresci sano e forte.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-010', 'ru', 'Моему внуку', 'Расти здоровым и сильным.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-010', 'tr', 'Torunuma', 'Sağlıklı ve güçlü büyü.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-010', 'ms', 'Untuk cucu saya', 'Membesarlah dengan sihat dan kuat.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-010', 'fil', 'Para sa apo ko', 'Lumaking malusog at malakas.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-010', 'bn', 'আমার নাতি-নাতনিকে', 'সুস্থ ও সবল হয়ে বড় হও।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-010', 'ar', 'إلى حفيدي الحبيب', 'انمُ بصحة وقوة.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('family-010', 'background', null, '/cards/theme-family2-housestars.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('seasons-005', 'seasons', '{"theme":"flowers","palette":["#FFF1D6","#FFC857","#F28C8C"],"seed":2526161}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('seasons-005', 'ko', '봄꽃처럼', '봄꽃처럼 활짝 웃는 날들 되세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-005', 'en', 'Like Spring Flowers', 'May your days bloom with smiles.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-005', 'ja', '春の花のように', '春の花のように笑顔が咲く日々を。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-005', 'zh', '像春花一样', '愿你的日子像春花一样笑容绽放。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-005', 'es', 'Como flores de primavera', 'Que tus días florezcan con sonrisas.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-005', 'vi', 'Như hoa mùa xuân', 'Chúc những ngày của bạn nở rộ nụ cười.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-005', 'pt', 'Como flores da primavera', 'Que seus dias floresçam com sorrisos.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-005', 'id', 'Seperti bunga musim semi', 'Semoga hari-harimu mekar dengan senyuman.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-005', 'fr', 'Comme les fleurs du printemps', 'Que vos jours fleurissent de sourires.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-005', 'th', 'ดั่งดอกไม้ฤดูใบไม้ผลิ', 'ขอให้ทุกวันเบ่งบานด้วยรอยยิ้ม')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-005', 'hi', 'वसंत के फूलों जैसा', 'आपके दिन मुस्कानों से खिल उठें।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-005', 'tw', '像春花一樣', '願你的日子像春花一樣笑容綻放。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-005', 'de', 'Wie Frühlingsblumen', 'Deine Tage sollen voller Lächeln erblühen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-005', 'it', 'Come i fiori di primavera', 'Che i tuoi giorni fioriscano di sorrisi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-005', 'ru', 'Как весенние цветы', 'Пусть ваши дни расцветают улыбками.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-005', 'tr', 'Bahar çiçekleri gibi', 'Günlerin gülümsemelerle çiçek açsın.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-005', 'ms', 'Seperti bunga musim bunga', 'Semoga hari anda mekar dengan senyuman.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-005', 'fil', 'Tulad ng mga bulaklak sa tagsibol', 'Nawa''y mamukadkad ng mga ngiti ang mga araw mo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-005', 'bn', 'বসন্তের ফুলের মতো', 'তোমার দিনগুলো হাসিতে ফুটে উঠুক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-005', 'ar', 'كزهور الربيع', 'لتتفتح أيامك بالابتسامات.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('seasons-005', 'background', null, '/cards/theme-seasons2-tulips.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('seasons-006', 'seasons', '{"theme":"sea","palette":["#D8F1FF","#7FC8F8","#2E86C1"],"seed":2534080}'::jsonb, '{"font":"noto-sans","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('seasons-006', 'ko', '여름 건강 챙기세요', '시원한 물 자주 드시고 건강하세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-006', 'en', 'Stay Healthy This Summer', 'Drink plenty of cool water and stay well.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-006', 'ja', '夏も元気に', '冷たいお水をこまめに飲んで、元気に過ごしてね。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-006', 'zh', '夏天注意身体', '多喝凉开水，健健康康过夏天。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-006', 'es', 'Cuídate este verano', 'Toma mucha agua fresca y mantente sano.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-006', 'vi', 'Giữ sức khỏe mùa hè', 'Uống nhiều nước mát và giữ sức khỏe nhé.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-006', 'pt', 'Cuide-se neste verão', 'Beba bastante água fresca e fique bem.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-006', 'id', 'Jaga kesehatan di musim panas', 'Minum air dingin yang banyak dan tetap sehat.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-006', 'fr', 'Prenez soin de vous cet été', 'Buvez beaucoup d’eau fraîche et restez en forme.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-006', 'th', 'ดูแลสุขภาพหน้าร้อน', 'ดื่มน้ำเย็นบ่อยๆ และรักษาสุขภาพนะ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-006', 'hi', 'इस गर्मी स्वस्थ रहें', 'खूब ठंडा पानी पिएँ और स्वस्थ रहें।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-006', 'tw', '夏天注意身體', '多喝涼開水，健健康康過夏天。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-006', 'de', 'Bleib gesund in diesem Sommer', 'Trink viel kühles Wasser und bleib fit.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-006', 'it', 'Resta in salute quest’estate', 'Bevi tanta acqua fresca e stai bene.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-006', 'ru', 'Будьте здоровы этим летом', 'Пейте больше прохладной воды и берегите себя.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-006', 'tr', 'Bu yaz sağlıklı kal', 'Bol serin su iç ve sağlıklı kal.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-006', 'ms', 'Kekal sihat pada musim panas ini', 'Minum banyak air sejuk dan jaga diri.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-006', 'fil', 'Manatiling malusog ngayong tag-init', 'Uminom ng maraming malamig na tubig at mag-ingat.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-006', 'bn', 'এই গ্রীষ্মে সুস্থ থাকুন', 'প্রচুর ঠান্ডা পানি পান করুন আর ভালো থাকুন।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-006', 'ar', 'ابقَ بصحة جيدة هذا الصيف', 'اشرب الكثير من الماء البارد وابقَ بخير.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('seasons-006', 'background', null, '/cards/theme-seasons2-summersea.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('seasons-007', 'seasons', '{"theme":"leaves","palette":["#FFF4E0","#F2A65A","#C0392B"],"seed":2541999}'::jsonb, '{"font":"gowun","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('seasons-007', 'ko', '가을 하늘처럼', '높고 맑은 가을 하늘처럼 상쾌하세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-007', 'en', 'Like the Autumn Sky', 'Feel as fresh as the clear autumn sky.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-007', 'ja', '秋空のように', '高く澄んだ秋空のように、さわやかに。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-007', 'zh', '像秋天的天空', '愿你像清澈的秋日天空一样清爽。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-007', 'es', 'Como el cielo de otoño', 'Siéntete fresco como el cielo claro del otoño.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-007', 'vi', 'Như bầu trời thu', 'Chúc bạn sảng khoái như bầu trời thu trong xanh.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-007', 'pt', 'Como o céu de outono', 'Sinta-se leve como o céu limpo do outono.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-007', 'id', 'Seperti langit musim gugur', 'Segar seperti langit musim gugur yang cerah.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-007', 'fr', 'Comme le ciel d’automne', 'Aussi frais que le ciel clair d’automne.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-007', 'th', 'ดั่งท้องฟ้าฤดูใบไม้ร่วง', 'สดชื่นเหมือนท้องฟ้าใสในฤดูใบไม้ร่วง')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-007', 'hi', 'पतझड़ के आसमान जैसा', 'साफ़ आसमान जैसी ताज़गी महसूस करें।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-007', 'tw', '像秋天的天空', '願你像清澈的秋日天空一樣清爽。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-007', 'de', 'Wie der Herbsthimmel', 'Fühl dich so frisch wie der klare Herbsthimmel.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-007', 'it', 'Come il cielo d’autunno', 'Sentiti fresco come il limpido cielo autunnale.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-007', 'ru', 'Как осеннее небо', 'Почувствуйте свежесть ясного осеннего неба.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-007', 'tr', 'Sonbahar göğü gibi', 'Berrak sonbahar göğü kadar ferah hisset.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-007', 'ms', 'Seperti langit musim luruh', 'Rasa segar seperti langit musim luruh yang jernih.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-007', 'fil', 'Tulad ng langit sa taglagas', 'Maging presko tulad ng malinaw na langit sa taglagas.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-007', 'bn', 'শরতের আকাশের মতো', 'পরিষ্কার শরতের আকাশের মতো সতেজ বোধ করুন।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-007', 'ar', 'كسماء الخريف', 'اشعر بالانتعاش كسماء الخريف الصافية.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('seasons-007', 'background', null, '/cards/theme-seasons2-maple.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('seasons-008', 'seasons', '{"theme":"snow","palette":["#EAF4FF","#B8D8F8","#2C5F8A"],"seed":2549918}'::jsonb, '{"font":"jua","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('seasons-008', 'ko', '따뜻한 겨울 되세요', '추위에 건강 조심하시고 포근하게 지내세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-008', 'en', 'Have a Warm Winter', 'Stay warm and healthy in the cold.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-008', 'ja', '暖かい冬を', '寒さに気をつけて、ぬくぬく過ごしてね。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-008', 'zh', '祝你冬天温暖', '天冷注意保暖，温暖过冬。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-008', 'es', 'Que pases un invierno cálido', 'Abrígate y cuídate del frío.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-008', 'vi', 'Chúc mùa đông ấm áp', 'Giữ ấm và cẩn thận trời lạnh nhé.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-008', 'pt', 'Tenha um inverno quentinho', 'Agasalhe-se e cuide-se no frio.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-008', 'id', 'Musim dingin yang hangat', 'Tetap hangat dan jaga kesehatan saat dingin.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-008', 'fr', 'Un hiver bien au chaud', 'Couvrez-vous bien et prenez soin de vous.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-008', 'th', 'ขอให้หน้าหนาวอบอุ่น', 'ห่มให้อุ่นและดูแลสุขภาพในวันหนาว')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-008', 'hi', 'गरमाहट भरी सर्दी हो', 'ठंड में गरम और स्वस्थ रहें।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-008', 'tw', '祝你冬天溫暖', '天冷注意保暖，溫暖過冬。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-008', 'de', 'Hab einen warmen Winter', 'Bleib in der Kälte warm und gesund.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-008', 'it', 'Passa un inverno al caldo', 'Resta al caldo e in salute con il freddo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-008', 'ru', 'Тёплой зимы', 'Оставайтесь в тепле и здоровье в холода.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-008', 'tr', 'Sıcak bir kış geçir', 'Soğukta sıcak ve sağlıklı kal.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-008', 'ms', 'Semoga musim sejuk anda hangat', 'Kekal hangat dan sihat dalam kesejukan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-008', 'fil', 'Magkaroon ng mainit na taglamig', 'Manatiling mainit at malusog sa lamig.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-008', 'bn', 'একটি উষ্ণ শীত কাটুক', 'ঠান্ডায় উষ্ণ ও সুস্থ থাকুন।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-008', 'ar', 'شتاءً دافئًا', 'ابقَ دافئًا وبصحة جيدة في البرد.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('seasons-008', 'background', null, '/cards/theme-seasons2-wintercabin.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('christmas-021', 'christmas', '{"theme":"snow","palette":["#EAF4FF","#B8D8F8","#2C5F8A"],"seed":3064653}'::jsonb, '{"font":"noto-serif","titleSize":88,"bodySize":50,"color":"#F8E2A6","position":"center","panel":false,"shadow":true}'::jsonb, false, null, 'christmas')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('christmas-021', 'ko', '메리 크리스마스', '기쁨과 평화가 가득한 따뜻한 성탄절 되세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-021', 'en', 'Merry Christmas', 'Wishing you a warm Christmas full of joy and peace.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-021', 'ja', 'メリークリスマス', '喜びと平和に満ちた、温かいクリスマスを。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-021', 'zh', '圣诞快乐', '愿你度过一个充满喜乐与平安的温暖圣诞。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-021', 'es', 'Feliz Navidad', 'Te deseo una Navidad cálida, llena de alegría y paz.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-021', 'vi', 'Giáng sinh an lành', 'Chúc bạn một Giáng sinh ấm áp, tràn đầy niềm vui và bình an.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-021', 'pt', 'Feliz Natal', 'Desejo um Natal acolhedor, cheio de alegria e paz.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-021', 'id', 'Selamat Natal', 'Semoga Natalmu hangat, penuh sukacita dan damai.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-021', 'fr', 'Joyeux Noël', 'Je vous souhaite un Noël chaleureux, plein de joie et de paix.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-021', 'th', 'สุขสันต์วันคริสต์มาส', 'ขอให้คริสต์มาสนี้อบอุ่น เต็มไปด้วยความสุขและสันติ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-021', 'hi', 'मेरी क्रिसमस', 'आपका क्रिसमस खुशी और शांति से भरा हो।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-021', 'tw', '聖誕快樂', '願你度過一個充滿喜樂與平安的溫暖聖誕。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-021', 'de', 'Frohe Weihnachten', 'Ich wünsche dir ein warmes Weihnachtsfest voller Freude und Frieden.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-021', 'it', 'Buon Natale', 'Ti auguro un caldo Natale pieno di gioia e pace.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-021', 'ru', 'С Рождеством', 'Желаю тёплого Рождества, полного радости и мира.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-021', 'tr', 'Mutlu Noeller', 'Sana sevinç ve huzur dolu sıcak bir Noel diliyorum.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-021', 'ms', 'Selamat Hari Krismas', 'Semoga Krismas anda hangat dan penuh kegembiraan serta kedamaian.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-021', 'fil', 'Maligayang Pasko', 'Nais ko ang mainit na Pasko na puno ng saya at kapayapaan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-021', 'bn', 'শুভ বড়দিন', 'আনন্দ ও শান্তিতে ভরা একটি উষ্ণ বড়দিন কামনা করি।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-021', 'ar', 'عيد ميلاد مجيد', 'أتمنى لك عيد ميلاد دافئًا مليئًا بالفرح والسلام.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('christmas-021', 'background', null, '/cards/photo-xmas-velvet.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Photo-style 3D card generated 2026-12-04 via Canva (text-free background); commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('christmas-022', 'christmas', '{"theme":"golden","palette":["#2B2116","#E9A23B","#FFD27A"],"seed":3072572}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":48,"color":"#F8E2A6","position":"top","panel":false,"shadow":true}'::jsonb, false, null, 'christmas')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('christmas-022', 'ko', '메리 크리스마스', '사랑하는 사람들과 행복한 시간 보내세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-022', 'en', 'Merry Christmas', 'Have a happy time with the people you love.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-022', 'ja', 'メリークリスマス', '大切な人たちと幸せな時間をお過ごしください。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-022', 'zh', '圣诞快乐', '愿你和所爱的人共度幸福时光。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-022', 'es', 'Feliz Navidad', 'Disfruta momentos felices con las personas que amas.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-022', 'vi', 'Giáng sinh an lành', 'Chúc bạn có những giây phút hạnh phúc bên người thân yêu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-022', 'pt', 'Feliz Natal', 'Aproveite momentos felizes com quem você ama.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-022', 'id', 'Selamat Natal', 'Nikmati waktu bahagia bersama orang-orang tersayang.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-022', 'fr', 'Joyeux Noël', 'Passez de doux moments avec ceux que vous aimez.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-022', 'th', 'สุขสันต์วันคริสต์มาส', 'ขอให้มีช่วงเวลาแห่งความสุขกับคนที่คุณรัก')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-022', 'hi', 'मेरी क्रिसमस', 'अपनों के साथ खुशियों भरा समय बिताएँ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-022', 'tw', '聖誕快樂', '願你和所愛的人共度幸福時光。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-022', 'de', 'Frohe Weihnachten', 'Hab eine schöne Zeit mit den Menschen, die du liebst.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-022', 'it', 'Buon Natale', 'Passa momenti felici con le persone che ami.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-022', 'ru', 'С Рождеством', 'Проведите счастливое время с теми, кого любите.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-022', 'tr', 'Mutlu Noeller', 'Sevdiğin insanlarla mutlu vakit geçir.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-022', 'ms', 'Selamat Hari Krismas', 'Semoga anda gembira bersama orang yang anda sayangi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-022', 'fil', 'Maligayang Pasko', 'Magkaroon ng masayang oras kasama ang mga mahal mo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-022', 'bn', 'শুভ বড়দিন', 'যাদের ভালোবাসেন তাদের সঙ্গে সুখের সময় কাটান।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-022', 'ar', 'عيد ميلاد مجيد', 'قضِ وقتًا سعيدًا مع من تحب.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('christmas-022', 'background', null, '/cards/photo-xmas-globe.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Photo-style 3D card generated 2026-12-04 via Canva (text-free background); commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('christmas-001', 'christmas', '{"theme":"snow","palette":["#EAF4FF","#B8D8F8","#2C5F8A"],"seed":2557837}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#FFFFFF","position":"center","panel":true}'::jsonb, true, null, 'christmas')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('christmas-001', 'ko', '메리 크리스마스', '따뜻하고 행복한 성탄절 보내세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-001', 'en', 'Merry Christmas', 'Wishing you a warm and joyful Christmas.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-001', 'ja', 'メリークリスマス', '温かく幸せなクリスマスを。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-001', 'zh', '圣诞快乐', '祝你度过一个温暖幸福的圣诞节。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-001', 'es', 'Feliz Navidad', 'Te deseo una Navidad cálida y feliz.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-001', 'vi', 'Giáng sinh an lành', 'Chúc bạn một mùa Giáng sinh ấm áp và hạnh phúc.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-001', 'pt', 'Feliz Natal', 'Desejo um Natal acolhedor e feliz.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-001', 'id', 'Selamat Natal', 'Semoga Natalmu hangat dan bahagia.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-001', 'fr', 'Joyeux Noël', 'Je vous souhaite un Noël chaleureux et heureux.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-001', 'th', 'สุขสันต์วันคริสต์มาส', 'ขอให้คริสต์มาสนี้อบอุ่นและมีความสุข')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-001', 'hi', 'मेरी क्रिसमस', 'आपका क्रिसमस गर्मजोशी और आनंद से भरा हो।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-001', 'tw', '聖誕快樂', '祝你度過一個溫暖幸福的聖誕節。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-001', 'de', 'Frohe Weihnachten', 'Ich wünsche dir ein warmes und fröhliches Weihnachtsfest.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-001', 'it', 'Buon Natale', 'Ti auguro un Natale caloroso e gioioso.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-001', 'ru', 'С Рождеством', 'Желаю тёплого и радостного Рождества.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-001', 'tr', 'Mutlu Noeller', 'Sana sıcak ve neşeli bir Noel diliyorum.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-001', 'ms', 'Selamat Hari Krismas', 'Semoga Krismas anda hangat dan penuh kegembiraan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-001', 'fil', 'Maligayang Pasko', 'Nais ko ang mainit at masayang Pasko para sa iyo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-001', 'bn', 'শুভ বড়দিন', 'আপনাকে উষ্ণ ও আনন্দময় বড়দিনের শুভেচ্ছা।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-001', 'ar', 'عيد ميلاد مجيد', 'أتمنى لك عيد ميلاد دافئًا ومبهجًا.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('christmas-001', 'background', null, '/cards/theme-xmas-burgundy.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('christmas-002', 'christmas', '{"theme":"golden","palette":["#2B2116","#E9A23B","#FFD27A"],"seed":2565756}'::jsonb, '{"font":"noto-sans","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, true, null, 'christmas')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('christmas-002', 'ko', '성탄을 축하합니다', '사랑과 평화가 가득한 크리스마스 되세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-002', 'en', 'Season''s Greetings', 'May your Christmas be full of love and peace.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-002', 'ja', 'クリスマスおめでとう', '愛と平和に満ちたクリスマスになりますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-002', 'zh', '恭贺圣诞', '愿你的圣诞节充满爱与平安。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-002', 'es', 'Felices fiestas navideñas', 'Que tu Navidad esté llena de amor y paz.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-002', 'vi', 'Mừng Chúa Giáng sinh', 'Chúc Giáng sinh tràn đầy yêu thương và bình an.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-002', 'pt', 'Boas festas de Natal', 'Que seu Natal seja cheio de amor e paz.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-002', 'id', 'Selamat Hari Natal', 'Semoga Natalmu penuh cinta dan damai.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-002', 'fr', 'Bonnes fêtes de Noël', 'Que votre Noël soit rempli d’amour et de paix.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-002', 'th', 'เมอร์รี่คริสต์มาส', 'ขอให้คริสต์มาสเต็มไปด้วยความรักและความสงบสุข')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-002', 'hi', 'त्योहार की शुभकामनाएँ', 'आपका क्रिसमस प्यार और शांति से भरा हो।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-002', 'tw', '恭賀聖誕', '願你的聖誕節充滿愛與平安。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-002', 'de', 'Frohes Fest', 'Dein Weihnachtsfest soll voller Liebe und Frieden sein.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-002', 'it', 'Auguri di stagione', 'Che il tuo Natale sia pieno di amore e pace.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-002', 'ru', 'Праздничные поздравления', 'Пусть ваше Рождество будет полно любви и мира.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-002', 'tr', 'Mevsim selamları', 'Noelin sevgi ve huzurla dolu olsun.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-002', 'ms', 'Ucapan musim perayaan', 'Semoga Krismas anda penuh kasih sayang dan kedamaian.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-002', 'fil', 'Bati ng kapaskuhan', 'Nawa''y puno ng pagmamahal at kapayapaan ang Pasko mo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-002', 'bn', 'উৎসবের শুভেচ্ছা', 'আপনার বড়দিন ভালোবাসা ও শান্তিতে ভরা হোক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-002', 'ar', 'تحية العيد', 'ليكن عيد ميلادك مليئًا بالحب والسلام.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('christmas-002', 'background', null, '/cards/theme-xmas-window.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('christmas-003', 'christmas', '{"theme":"snow","palette":["#EAF4FF","#B8D8F8","#2C5F8A"],"seed":2573675}'::jsonb, '{"font":"gowun","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'christmas')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('christmas-003', 'ko', '행복한 크리스마스', '소중한 사람들과 즐거운 시간 보내세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-003', 'en', 'Happy Christmas', 'Enjoy wonderful moments with your loved ones.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-003', 'ja', 'ハッピークリスマス', '大切な人と楽しい時間を過ごしてね。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-003', 'zh', '快乐圣诞', '和心爱的人共度美好时光。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-003', 'es', 'Feliz Navidad', 'Disfruta momentos maravillosos con tus seres queridos.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-003', 'vi', 'Giáng sinh vui vẻ', 'Tận hưởng những phút giây tuyệt vời bên người thân yêu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-003', 'pt', 'Feliz Natal', 'Aproveite momentos lindos com quem você ama.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-003', 'id', 'Natal yang bahagia', 'Nikmati momen indah bersama orang tersayang.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-003', 'fr', 'Joyeux Noël', 'Profitez de beaux moments avec vos proches.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-003', 'th', 'คริสต์มาสแสนสุข', 'ใช้เวลาดีๆ กับคนที่รักนะ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-003', 'hi', 'हैप्पी क्रिसमस', 'अपनों के साथ सुंदर पलों का आनंद लें।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-003', 'tw', '快樂聖誕', '和心愛的人共度美好時光。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-003', 'de', 'Fröhliche Weihnachten', 'Genieße wunderbare Momente mit deinen Liebsten.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-003', 'it', 'Felice Natale', 'Goditi momenti meravigliosi con i tuoi cari.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-003', 'ru', 'Счастливого Рождества', 'Наслаждайтесь чудесными мгновениями с близкими.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-003', 'tr', 'Mutlu Noeller', 'Sevdiklerinle harika anların tadını çıkar.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-003', 'ms', 'Krismas yang bahagia', 'Nikmati saat indah bersama orang tersayang.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-003', 'fil', 'Masayang Pasko', 'Mag-enjoy sa mga kahanga-hangang sandali kasama ang mga mahal mo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-003', 'bn', 'সুখের বড়দিন', 'প্রিয়জনদের সঙ্গে চমৎকার মুহূর্ত উপভোগ করুন।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-003', 'ar', 'عيد ميلاد سعيد', 'استمتع بلحظات رائعة مع أحبائك.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('christmas-003', 'background', null, '/cards/theme-xmas-wreath.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('christmas-004', 'christmas', '{"theme":"golden","palette":["#2B2116","#E9A23B","#FFD27A"],"seed":2581594}'::jsonb, '{"font":"jua","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'christmas')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('christmas-004', 'ko', '따뜻한 성탄절', '당신의 마음에 따뜻한 불빛이 가득하길.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-004', 'en', 'A Warm Christmas', 'May your heart glow with warm light.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-004', 'ja', '温かいクリスマス', 'あなたの心が温かな灯りで満たされますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-004', 'zh', '温暖的圣诞', '愿温暖的灯光照亮你的心。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-004', 'es', 'Una Navidad cálida', 'Que tu corazón brille con una luz cálida.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-004', 'vi', 'Giáng sinh ấm áp', 'Mong trái tim bạn ngập tràn ánh sáng ấm áp.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-004', 'pt', 'Um Natal acolhedor', 'Que seu coração brilhe com uma luz quentinha.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-004', 'id', 'Natal yang hangat', 'Semoga hatimu bersinar dengan cahaya hangat.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-004', 'fr', 'Un Noël chaleureux', 'Que votre cœur brille d’une douce lumière.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-004', 'th', 'คริสต์มาสอบอุ่น', 'ขอให้ใจคุณสว่างด้วยแสงไฟอบอุ่น')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-004', 'hi', 'गर्मजोशी भरा क्रिसमस', 'आपका मन गरम रोशनी से जगमगाए।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-004', 'tw', '溫暖的聖誕', '願溫暖的燈光照亮你的心。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-004', 'de', 'Ein warmes Weihnachtsfest', 'Dein Herz soll in warmem Licht erstrahlen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-004', 'it', 'Un Natale caloroso', 'Che il tuo cuore brilli di luce calda.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-004', 'ru', 'Тёплое Рождество', 'Пусть ваше сердце светится тёплым светом.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-004', 'tr', 'Sıcak bir Noel', 'Kalbin sıcak bir ışıkla parlasın.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-004', 'ms', 'Krismas yang hangat', 'Semoga hati anda bercahaya dengan cahaya hangat.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-004', 'fil', 'Isang mainit na Pasko', 'Nawa''y kumislap ang puso mo sa mainit na liwanag.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-004', 'bn', 'একটি উষ্ণ বড়দিন', 'উষ্ণ আলোয় আপনার হৃদয় জ্বলজ্বল করুক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-004', 'ar', 'عيد ميلاد دافئ', 'ليتوهج قلبك بنور دافئ.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('christmas-004', 'background', null, '/cards/theme-xmas-gold.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('christmas-005', 'christmas', '{"theme":"snow","palette":["#EAF4FF","#B8D8F8","#2C5F8A"],"seed":2589513}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'christmas')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('christmas-005', 'ko', '메리 크리스마스', '올 한 해 정말 고마웠어요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-005', 'en', 'Merry Christmas', 'Thank you for everything this year.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-005', 'ja', 'メリークリスマス', '今年も本当にありがとう。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-005', 'zh', '圣诞快乐', '谢谢你这一年的陪伴。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-005', 'es', 'Feliz Navidad', 'Gracias por todo este año.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
commit;
