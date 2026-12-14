-- HelloCard365 setup 11: card data part 10 of 10 (safe to run again)
begin;
insert into public.card_translations (card_id, language, title, body) values ('eid-010', 'ja', 'イードのご挨拶', 'あなたとご家族に、温かいイードのご挨拶を。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-010', 'zh', '开斋节问候', '向您和家人致以温暖的开斋节祝福。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-010', 'es', 'Saludos de Eid', 'Cálidos deseos de Eid para ti y tu familia.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-010', 'vi', 'Lời chào ngày Eid', 'Gửi lời chúc Eid ấm áp đến bạn và gia đình.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-010', 'pt', 'Saudações de Eid', 'Calorosos votos de Eid a você e sua família.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-010', 'id', 'Ucapan Lebaran', 'Salam hangat Idulfitri untukmu dan keluarga. Mohon maaf lahir dan batin.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-010', 'fr', 'Vœux de l''Aïd', 'Chaleureux vœux de l''Aïd à vous et à votre famille.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-010', 'th', 'คำอวยพรวันอีด', 'ส่งคำอวยพรวันอีดอันอบอุ่นถึงคุณและครอบครัว')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-010', 'hi', 'ईद की मुबारकबाद', 'आपको और आपके परिवार को ईद की दिली मुबारकबाद।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-010', 'tw', '開齋節問候', '向您和家人致以溫暖的開齋節祝福。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-010', 'de', 'Eid-Grüße', 'Herzliche Eid-Wünsche an dich und deine Familie.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-010', 'it', 'Auguri di Eid', 'Calorosi auguri di Eid a te e alla tua famiglia.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-010', 'ru', 'Поздравления с Ид', 'Тёплые пожелания к Ид вам и вашей семье.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-010', 'tr', 'Bayram selamları', 'Sana ve ailene sıcak bayram dilekleri.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-010', 'ms', 'Ucapan hari raya', 'Ucapan hari raya yang hangat kepada anda dan keluarga.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-010', 'fil', 'Bati sa Eid', 'Mainit na hiling sa Eid para sa iyo at sa pamilya mo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-010', 'bn', 'ঈদের শুভেচ্ছা', 'আপনাকে ও আপনার পরিবারকে উষ্ণ ঈদের শুভেচ্ছা।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-010', 'ar', 'تحية العيد', 'أطيب تمنيات العيد لك ولعائلتك.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('eid-010', 'background', null, '/cards/eid-010.webp', 1080, 1080, 'webp', 'final', 'Canva AI (Magic Media)', 'imported 2026-12-05')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('sankranti-001', 'sankranti', '{"theme":"sunrise","palette":["#FFB36B","#FFDCA8","#FF7E5F"],"seed":3927824}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"bottom","panel":true}'::jsonb, true, null, 'sankranti')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('sankranti-001', 'ko', '행복한 마카르 상크란티', '하늘 높이 나는 연처럼 꿈도 높이 날아오르길 바랍니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-001', 'en', 'Happy Makar Sankranti', 'May your dreams soar as high as the kites today.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-001', 'ja', 'ハッピー・マカル・サンクランティ', '今日の凧のように、あなたの夢も高く舞い上がりますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-001', 'zh', '摩羯节快乐', '愿您的梦想像今天的风筝一样高高飞翔。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-001', 'es', 'Feliz Makar Sankranti', 'Que tus sueños vuelen hoy tan alto como las cometas.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-001', 'vi', 'Chúc mừng Makar Sankranti', 'Mong ước mơ của bạn bay cao như những cánh diều hôm nay.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-001', 'pt', 'Feliz Makar Sankranti', 'Que seus sonhos voem hoje tão alto quanto as pipas.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-001', 'id', 'Selamat Makar Sankranti', 'Semoga impian Anda terbang setinggi layang-layang hari ini.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-001', 'fr', 'Joyeux Makar Sankranti', 'Que vos rêves s’envolent aujourd’hui aussi haut que les cerfs-volants.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-001', 'th', 'สุขสันต์มกรสังกรานติ', 'ขอให้ความฝันของคุณลอยสูงเหมือนว่าวในวันนี้')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-001', 'hi', 'मकर संक्रांति की शुभकामनाएँ', 'आज पतंगों की तरह आपके सपने भी ऊँचे उड़ें।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-001', 'tw', '摩羯節快樂', '願您的夢想像今天的風箏一樣高高飛翔。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-001', 'de', 'Frohes Makar Sankranti', 'Mögen deine Träume heute so hoch fliegen wie die Drachen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-001', 'it', 'Buon Makar Sankranti', 'Che i tuoi sogni volino oggi in alto come gli aquiloni.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-001', 'ru', 'С Макар-Санкранти', 'Пусть ваши мечты взлетят сегодня так же высоко, как воздушные змеи.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-001', 'tr', 'Makar Sankranti kutlu olsun', 'Hayalleriniz bugün uçurtmalar kadar yükseklere uçsun.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-001', 'ms', 'Selamat Makar Sankranti', 'Semoga impian anda terbang setinggi wau hari ini.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-001', 'fil', 'Maligayang Makar Sankranti', 'Nawa''y lumipad nang kasintaas ng mga saranggola ang iyong mga pangarap ngayon.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-001', 'bn', 'শুভ মকর সংক্রান্তি', 'আজকের ঘুড়ির মতো আপনার স্বপ্নও আকাশে উড়ুক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-001', 'ar', 'ماكار سانكرانتي سعيد', 'لتحلّق أحلامك اليوم عاليًا مثل الطائرات الورقية.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('sankranti-001', 'background', null, '/cards/sankranti-001.webp', 1080, 1080, 'webp', 'final', 'Canva AI (Magic Media)', 'imported 2026-12-14')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('sankranti-002', 'sankranti', '{"theme":"golden","palette":["#2B2116","#E9A23B","#FFD27A"],"seed":3935743}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#FFFFFF","position":"center","panel":true}'::jsonb, true, null, 'sankranti')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('sankranti-002', 'ko', '행복한 퐁갈', '퐁갈 냄비가 넘치듯 집 안 가득 기쁨이 넘치길 바랍니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-002', 'en', 'Happy Pongal', 'May your home overflow with joy, just like the Pongal pot.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-002', 'ja', 'ハッピー・ポンガル', 'ポンガルの鍋があふれるように、お家が喜びであふれますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-002', 'zh', '彭格尔节快乐', '愿您的家像满溢的彭格尔锅一样充满喜悦。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-002', 'es', 'Feliz Pongal', 'Que tu hogar desborde de alegría, como la olla de Pongal.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-002', 'vi', 'Chúc mừng lễ Pongal', 'Mong nhà bạn tràn ngập niềm vui như nồi Pongal sôi trào.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-002', 'pt', 'Feliz Pongal', 'Que seu lar transborde de alegria, como a panela de Pongal.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-002', 'id', 'Selamat Pongal', 'Semoga rumah Anda melimpah sukacita, seperti periuk Pongal.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-002', 'fr', 'Joyeux Pongal', 'Que votre foyer déborde de joie, comme le pot de Pongal.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-002', 'th', 'สุขสันต์วันโพงกัล', 'ขอให้บ้านของคุณเปี่ยมด้วยความสุขเหมือนหม้อโพงกัลที่เดือดล้น')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-002', 'hi', 'पोंगल की शुभकामनाएँ', 'पोंगल के बर्तन की तरह आपका घर खुशियों से भर जाए।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-002', 'tw', '彭格爾節快樂', '願您的家像滿溢的彭格爾鍋一樣充滿喜悅。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-002', 'de', 'Frohes Pongal', 'Möge dein Zuhause vor Freude überfließen wie der Pongal-Topf.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-002', 'it', 'Buon Pongal', 'Che la tua casa trabocchi di gioia, come la pentola del Pongal.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-002', 'ru', 'С праздником Понгал', 'Пусть ваш дом переполняет радость, как горшок понгала.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-002', 'tr', 'Pongal kutlu olsun', 'Eviniz, taşan Pongal tenceresi gibi neşeyle dolsun.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-002', 'ms', 'Selamat Hari Ponggal', 'Semoga rumah anda melimpah kegembiraan, seperti periuk Ponggal.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-002', 'fil', 'Maligayang Pongal', 'Nawa''y mag-umapaw sa saya ang iyong tahanan, gaya ng palayok ng Pongal.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-002', 'bn', 'শুভ পোঙ্গল', 'পোঙ্গলের হাঁড়ির মতো আপনার ঘর আনন্দে উপচে পড়ুক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-002', 'ar', 'بونغال سعيد', 'ليفِض بيتك بالفرح مثل قدر البونغال.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('sankranti-002', 'background', null, '/cards/sankranti-002.webp', 1080, 1080, 'webp', 'final', 'Canva AI (Magic Media)', 'imported 2026-12-14')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('sankranti-003', 'sankranti', '{"theme":"night","palette":["#0F1E3D","#24407A","#F7E27E"],"seed":3943662}'::jsonb, '{"font":"noto-sans","titleSize":84,"bodySize":50,"color":"#FFFFFF","position":"top","panel":true}'::jsonb, false, null, 'sankranti')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('sankranti-003', 'ko', '행복한 로리', '모닥불의 온기가 집 안에 기쁨과 풍요를 가져다주길 바랍니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-003', 'en', 'Happy Lohri', 'May the warmth of the bonfire bring joy and plenty to your home.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-003', 'ja', 'ハッピー・ローリー', 'たき火のぬくもりが、お家に喜びと豊かさを運びますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-003', 'zh', '洛里节快乐', '愿篝火的温暖为您的家带来欢乐与富足。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-003', 'es', 'Feliz Lohri', 'Que el calor de la hoguera traiga alegría y abundancia a tu hogar.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-003', 'vi', 'Chúc mừng lễ Lohri', 'Mong hơi ấm của đống lửa mang niềm vui và sung túc đến nhà bạn.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-003', 'pt', 'Feliz Lohri', 'Que o calor da fogueira traga alegria e fartura ao seu lar.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-003', 'id', 'Selamat Lohri', 'Semoga hangatnya api unggun membawa sukacita dan kelimpahan ke rumah Anda.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-003', 'fr', 'Joyeux Lohri', 'Que la chaleur du feu de joie apporte bonheur et abondance à votre foyer.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-003', 'th', 'สุขสันต์วันโลห์รี', 'ขอให้ความอบอุ่นจากกองไฟนำความสุขและความอุดมสมบูรณ์มาสู่บ้านคุณ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-003', 'hi', 'लोहड़ी की लख-लख बधाइयाँ', 'अलाव की गर्माहट आपके घर में खुशियाँ और समृद्धि लाए।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-003', 'tw', '洛里節快樂', '願篝火的溫暖為您的家帶來歡樂與富足。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-003', 'de', 'Frohes Lohri', 'Möge die Wärme des Feuers Freude und Fülle in dein Zuhause bringen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-003', 'it', 'Buon Lohri', 'Che il calore del falò porti gioia e abbondanza nella tua casa.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-003', 'ru', 'С праздником Лори', 'Пусть тепло костра принесёт в ваш дом радость и достаток.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-003', 'tr', 'Lohri kutlu olsun', 'Şenlik ateşinin sıcaklığı evinize neşe ve bereket getirsin.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-003', 'ms', 'Selamat Lohri', 'Semoga kehangatan unggun api membawa kegembiraan dan kemewahan ke rumah anda.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-003', 'fil', 'Maligayang Lohri', 'Nawa''y magdala ng saya at kasaganaan sa iyong tahanan ang init ng siga.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-003', 'bn', 'শুভ লোহরি', 'আগুনের উষ্ণতা আপনার ঘরে আনন্দ আর প্রাচুর্য আনুক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-003', 'ar', 'لوهري سعيد', 'لتجلب حرارة النار الفرح والخير إلى بيتك.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('sankranti-003', 'background', null, '/cards/sankranti-003.webp', 1080, 1080, 'webp', 'final', 'Canva AI (Magic Media)', 'imported 2026-12-14')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('sankranti-004', 'sankranti', '{"theme":"flowers","palette":["#FFE4EC","#F7A8C0","#E85D8A"],"seed":3951581}'::jsonb, '{"font":"gowun","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"bottom","panel":true}'::jsonb, false, null, 'sankranti')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('sankranti-004', 'ko', '달콤한 틸굴 인사', '달콤하게 먹고 달콤하게 말하며 달콤한 한 해 보내세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-004', 'en', 'Til-Gul Sweet Wishes', 'Eat sweet, speak sweet, and have a sweet year ahead.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-004', 'ja', '甘いティルグルのごあいさつ', '甘いものを食べて、やさしい言葉で、甘い一年を。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-004', 'zh', '芝麻糖的甜蜜祝福', '吃甜的，说甜的，愿您一整年甜甜蜜蜜。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-004', 'es', 'Dulces deseos de til-gul', 'Come dulce, habla dulce y que tengas un año dulce.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-004', 'vi', 'Lời chúc ngọt ngào til-gul', 'Ăn ngọt, nói ngọt và có một năm thật ngọt ngào.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-004', 'pt', 'Doces votos de til-gul', 'Coma doce, fale doce e tenha um ano doce.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-004', 'id', 'Ucapan Manis Til-Gul', 'Makan yang manis, bicara yang manis, dan semoga setahun penuh manis.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-004', 'fr', 'Doux vœux de til-gul', 'Mangez sucré, parlez doux et passez une douce année.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-004', 'th', 'คำอวยพรหวานๆ แบบติลกุฬ', 'กินหวาน พูดหวาน และมีปีที่หวานชื่น')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-004', 'hi', 'तिल-गुड़ की मिठास', 'तिल-गुड़ खाओ, मीठा-मीठा बोलो, और साल भर मीठे रहो।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-004', 'tw', '芝麻糖的甜蜜祝福', '吃甜的，說甜的，願您一整年甜甜蜜蜜。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-004', 'de', 'Süße Til-Gul-Grüße', 'Iss Süßes, sprich Süßes und hab ein süßes Jahr.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-004', 'it', 'Dolci auguri di til-gul', 'Mangia dolce, parla dolce e passa un anno dolce.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-004', 'ru', 'Сладкие пожелания тил-гул', 'Ешьте сладкое, говорите ласково, и пусть год будет сладким.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-004', 'tr', 'Til-gul tadında dilekler', 'Tatlı yiyin, tatlı konuşun ve tatlı bir yıl geçirin.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-004', 'ms', 'Ucapan Manis Til-Gul', 'Makan yang manis, cakap yang manis, dan semoga setahun penuh manis.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-004', 'fil', 'Matamis na Pagbati ng Til-Gul', 'Kumain ng matamis, magsalita nang matamis, at magkaroon ng matamis na taon.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-004', 'bn', 'তিল-গুড়ের মিষ্টি শুভেচ্ছা', 'মিষ্টি খান, মিষ্টি কথা বলুন, আর বছরটা মিষ্টি কাটুক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-004', 'ar', 'تمنيات حلوة بالسمسم والسكر', 'كُل حلوًا، وقل كلامًا حلوًا، ولتكن سنتك حلوة.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('sankranti-004', 'background', null, '/cards/sankranti-004.webp', 1080, 1080, 'webp', 'final', 'Canva AI (Magic Media)', 'imported 2026-12-14')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('sankranti-005', 'sankranti', '{"theme":"sunrise","palette":["#F9D976","#F39F86","#E9A23B"],"seed":3959500}'::jsonb, '{"font":"jua","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'sankranti')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('sankranti-005', 'ko', '행복의 수확', '이번 수확철이 달콤함과 풍요를 가져다주길 바랍니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-005', 'en', 'A Harvest of Happiness', 'May this harvest season bring you sweetness and plenty.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-005', 'ja', '幸せの実り', 'この収穫の季節が、甘さと豊かさを届けてくれますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-005', 'zh', '幸福的丰收', '愿这个丰收季节为您带来甜蜜与富足。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-005', 'es', 'Una cosecha de felicidad', 'Que esta temporada de cosecha te traiga dulzura y abundancia.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-005', 'vi', 'Mùa gặt hạnh phúc', 'Mong mùa gặt này mang đến cho bạn ngọt ngào và sung túc.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-005', 'pt', 'Uma colheita de felicidade', 'Que esta época de colheita traga doçura e fartura para você.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-005', 'id', 'Panen Kebahagiaan', 'Semoga musim panen ini membawa rasa manis dan kelimpahan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-005', 'fr', 'Une récolte de bonheur', 'Que cette saison des récoltes vous apporte douceur et abondance.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-005', 'th', 'เก็บเกี่ยวความสุข', 'ขอให้ฤดูเก็บเกี่ยวนี้นำความหวานและความอุดมสมบูรณ์มาให้คุณ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-005', 'hi', 'खुशियों की फ़सल', 'फ़सल का यह मौसम आपके जीवन में मिठास और समृद्धि लाए।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-005', 'tw', '幸福的豐收', '願這個豐收季節為您帶來甜蜜與富足。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-005', 'de', 'Eine Ernte voller Glück', 'Möge dir diese Erntezeit Süße und Fülle bringen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-005', 'it', 'Un raccolto di felicità', 'Che questa stagione del raccolto ti porti dolcezza e abbondanza.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-005', 'ru', 'Урожай счастья', 'Пусть этот сезон урожая принесёт вам сладость и изобилие.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-005', 'tr', 'Mutluluk hasadı', 'Bu hasat mevsimi size tatlılık ve bereket getirsin.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-005', 'ms', 'Tuaian Kebahagiaan', 'Semoga musim menuai ini membawa kemanisan dan kemewahan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-005', 'fil', 'Ani ng Kaligayahan', 'Nawa''y magdala sa iyo ang panahon ng anihan ng tamis at kasaganaan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-005', 'bn', 'সুখের ফসল', 'ফসলের এই মৌসুম আপনার জীবনে মিষ্টতা আর প্রাচুর্য আনুক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-005', 'ar', 'حصاد من السعادة', 'ليجلب لك موسم الحصاد هذا الحلاوة والخير الوفير.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('sankranti-005', 'background', null, '/cards/sankranti-005.webp', 1080, 1080, 'webp', 'final', 'Canva AI (Magic Media)', 'imported 2026-12-14')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('sankranti-006', 'sankranti', '{"theme":"golden","palette":["#2B2116","#E9A23B","#FFD27A"],"seed":3967419}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#FFFFFF","position":"top","panel":true}'::jsonb, false, null, 'sankranti')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('sankranti-006', 'ko', '퐁갈 인사', '풍성한 수확과 행복한 가정을 기원합니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-006', 'en', 'Pongal Greetings', 'Wishing you a bountiful harvest and a happy home.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-006', 'ja', 'ポンガルのごあいさつ', '豊かな実りと、幸せなお家をお祈りします。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-006', 'zh', '彭格尔节问候', '祝您五谷丰登，家庭幸福。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-006', 'es', 'Saludos de Pongal', 'Te deseo una cosecha abundante y un hogar feliz.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-006', 'vi', 'Lời chào lễ Pongal', 'Chúc bạn mùa màng bội thu và gia đình hạnh phúc.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-006', 'pt', 'Saudações de Pongal', 'Desejo uma colheita farta e um lar feliz.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-006', 'id', 'Salam Pongal', 'Semoga panen melimpah dan rumah penuh bahagia.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-006', 'fr', 'Vœux de Pongal', 'Je vous souhaite une récolte abondante et un foyer heureux.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-006', 'th', 'ส่งความสุขวันโพงกัล', 'ขอให้ผลผลิตอุดมสมบูรณ์และครอบครัวมีความสุข')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-006', 'hi', 'पोंगल की बधाई', 'भरपूर फ़सल और खुशहाल घर की कामना।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-006', 'tw', '彭格爾節問候', '祝您五穀豐收，家庭幸福。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-006', 'de', 'Pongal-Grüße', 'Ich wünsche dir eine reiche Ernte und ein glückliches Zuhause.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-006', 'it', 'Auguri di Pongal', 'Ti auguro un raccolto abbondante e una casa felice.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-006', 'ru', 'Поздравления с Понгалом', 'Желаю богатого урожая и счастливого дома.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-006', 'tr', 'Pongal tebrikleri', 'Bereketli bir hasat ve mutlu bir yuva dilerim.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-006', 'ms', 'Salam Ponggal', 'Semoga hasil tuaian melimpah dan rumah penuh bahagia.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-006', 'fil', 'Pagbati sa Pongal', 'Hangad ko ang masaganang ani at masayang tahanan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-006', 'bn', 'পোঙ্গলের শুভেচ্ছা', 'ভরা ফসল আর সুখী ঘরের কামনা করি।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-006', 'ar', 'تهاني البونغال', 'أتمنى لك حصادًا وفيرًا وبيتًا سعيدًا.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('sankranti-006', 'background', null, '/cards/sankranti-006.webp', 1080, 1080, 'webp', 'final', 'Canva AI (Magic Media)', 'imported 2026-12-14')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('sankranti-007', 'sankranti', '{"theme":"night","palette":["#0F1E3D","#24407A","#F7E27E"],"seed":3975338}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#FFFFFF","position":"bottom","panel":true}'::jsonb, false, null, 'sankranti')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('sankranti-007', 'ko', '연 날리러 가요', '재미와 웃음이 가득한 알록달록한 우타라얀 보내세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-007', 'en', 'Let''s Fly Kites', 'Have a colourful Uttarayan full of fun and laughter.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-007', 'ja', '凧を揚げよう', '楽しさと笑いいっぱいの、色とりどりのウッタラヤンを。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-007', 'zh', '一起放风筝', '祝您度过一个充满欢笑的缤纷北行节。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-007', 'es', '¡A volar cometas!', 'Que tengas un Uttarayan colorido, lleno de diversión y risas.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-007', 'vi', 'Cùng thả diều nào', 'Chúc bạn một lễ Uttarayan rực rỡ, đầy niềm vui và tiếng cười.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-007', 'pt', 'Vamos soltar pipa', 'Tenha um Uttarayan colorido, cheio de diversão e risadas.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-007', 'id', 'Ayo Main Layangan', 'Selamat merayakan Uttarayan yang penuh warna, keceriaan, dan tawa.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-007', 'fr', 'Faisons voler des cerfs-volants', 'Passez un Uttarayan coloré, plein de jeux et de rires.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-007', 'th', 'ไปเล่นว่าวกัน', 'ขอให้มีวันอุตตรายันที่สดใส เต็มไปด้วยความสนุกและเสียงหัวเราะ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-007', 'hi', 'चलो पतंग उड़ाएँ', 'मस्ती और हँसी से भरी रंग-बिरंगी उत्तरायण मनाएँ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-007', 'tw', '一起放風箏', '祝您度過一個充滿歡笑的繽紛北行節。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-007', 'de', 'Lass uns Drachen steigen lassen', 'Hab ein buntes Uttarayan voller Spaß und Lachen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-007', 'it', 'Facciamo volare gli aquiloni', 'Buon Uttarayan colorato, pieno di divertimento e risate.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-007', 'ru', 'Запускаем воздушных змеев', 'Яркого Уттараяна, полного веселья и смеха!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-007', 'tr', 'Haydi uçurtma uçuralım', 'Eğlence ve kahkaha dolu, rengârenk bir Uttarayan geçirin.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-007', 'ms', 'Jom Main Wau', 'Selamat menyambut Uttarayan yang penuh warna, keseronokan dan gelak tawa.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-007', 'fil', 'Tara, Magpalipad ng Saranggola', 'Isang makulay na Uttarayan na puno ng saya at tawanan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-007', 'bn', 'চলো ঘুড়ি ওড়াই', 'মজা আর হাসিতে ভরা রঙিন উত্তরায়ণ কাটুক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-007', 'ar', 'هيا نطيّر الطائرات الورقية', 'أتمنى لك أوتارايان ملوّنًا مليئًا بالمرح والضحك.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('sankranti-007', 'background', null, '/cards/sankranti-007.webp', 1080, 1080, 'webp', 'final', 'Canva AI (Magic Media)', 'imported 2026-12-14')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('sankranti-008', 'sankranti', '{"theme":"flowers","palette":["#FFF1D6","#FFC857","#F28C8C"],"seed":3983257}'::jsonb, '{"font":"noto-sans","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'sankranti')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('sankranti-008', 'ko', '수확에 감사하며', '우리를 먹여 살리는 농부와 소들에게 감사를 전합니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-008', 'en', 'Thankful for the Harvest', 'With thanks to the farmers and cattle who feed us all.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-008', 'ja', '実りに感謝して', '私たちを支えてくれる農家の人と牛たちに感謝を込めて。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-008', 'zh', '感恩丰收', '感谢养育我们的农民和牛儿。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-008', 'es', 'Gracias por la cosecha', 'Con gratitud a los agricultores y al ganado que nos alimentan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-008', 'vi', 'Biết ơn mùa màng', 'Biết ơn những người nông dân và đàn bò đã nuôi sống chúng ta.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-008', 'pt', 'Gratidão pela colheita', 'Com gratidão aos agricultores e ao gado que nos alimentam.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-008', 'id', 'Bersyukur atas Panen', 'Terima kasih kepada para petani dan ternak yang memberi kita makan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-008', 'fr', 'Merci pour la récolte', 'Avec gratitude envers les agriculteurs et le bétail qui nous nourrissent.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-008', 'th', 'ขอบคุณผลผลิต', 'ขอบคุณชาวนาและวัวที่เลี้ยงดูพวกเรา')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-008', 'hi', 'फ़सल के लिए धन्यवाद', 'हमें अन्न देने वाले किसानों और पशुओं को धन्यवाद।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-008', 'tw', '感恩豐收', '感謝養育我們的農民和牛兒。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-008', 'de', 'Dankbar für die Ernte', 'Mit Dank an die Bauern und Rinder, die uns alle ernähren.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-008', 'it', 'Grazie per il raccolto', 'Con gratitudine ai contadini e al bestiame che ci nutrono.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-008', 'ru', 'Спасибо за урожай', 'С благодарностью фермерам и коровам, которые нас кормят.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-008', 'tr', 'Hasat için şükran', 'Bizi besleyen çiftçilere ve hayvanlara teşekkürler.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-008', 'ms', 'Bersyukur atas Tuaian', 'Terima kasih kepada petani dan lembu yang memberi kita makan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-008', 'fil', 'Salamat sa Ani', 'Salamat sa mga magsasaka at hayop na nagpapakain sa ating lahat.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-008', 'bn', 'ফসলের জন্য কৃতজ্ঞতা', 'যে কৃষক আর গবাদি পশু আমাদের অন্ন জোগায়, তাদের ধন্যবাদ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-008', 'ar', 'شكرًا على الحصاد', 'مع الشكر للمزارعين والماشية الذين يطعموننا جميعًا.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('sankranti-008', 'background', null, '/cards/sankranti-008.webp', 1080, 1080, 'webp', 'final', 'Canva AI (Magic Media)', 'imported 2026-12-14')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('sankranti-009', 'sankranti', '{"theme":"sunrise","palette":["#FFC3A0","#FFAFBD","#FF8C6B"],"seed":3991176}'::jsonb, '{"font":"gowun","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"top","panel":true}'::jsonb, false, null, 'sankranti')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('sankranti-009', 'ko', '달콤한 상크란티 인사', '해가 새 여정을 시작하듯 건강과 성공이 함께하길 바랍니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-009', 'en', 'Sweet Sankranti Wishes', 'As the sun begins its new journey, may health and success be yours.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-009', 'ja', '甘いサンクランティのごあいさつ', '太陽の新しい旅立ちとともに、健康と成功が訪れますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-009', 'zh', '甜蜜的摩羯节祝福', '太阳开启新的旅程，愿健康与成功与您同在。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-009', 'es', 'Dulces deseos de Sankranti', 'Ahora que el sol comienza su nuevo viaje, te deseo salud y éxito.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-009', 'vi', 'Lời chúc Sankranti ngọt ngào', 'Khi mặt trời bắt đầu hành trình mới, chúc bạn sức khỏe và thành công.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-009', 'pt', 'Doces votos de Sankranti', 'Enquanto o sol começa sua nova jornada, desejo saúde e sucesso.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-009', 'id', 'Ucapan Manis Sankranti', 'Saat matahari memulai perjalanan barunya, semoga sehat dan sukses menyertai Anda.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-009', 'fr', 'Doux vœux de Sankranti', 'Alors que le soleil commence son nouveau voyage, je vous souhaite santé et réussite.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-009', 'th', 'คำอวยพรสังกรานติแสนหวาน', 'เมื่อดวงอาทิตย์เริ่มการเดินทางใหม่ ขอให้คุณมีสุขภาพดีและประสบความสำเร็จ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-009', 'hi', 'संक्रांति की मीठी शुभकामनाएँ', 'सूर्य की नई यात्रा के साथ आपको सेहत और सफलता मिले।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-009', 'tw', '甜蜜的摩羯節祝福', '太陽展開新的旅程，願健康與成功與您同在。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-009', 'de', 'Süße Sankranti-Grüße', 'Wenn die Sonne ihre neue Reise beginnt, wünsche ich dir Gesundheit und Erfolg.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-009', 'it', 'Dolci auguri di Sankranti', 'Mentre il sole inizia il suo nuovo viaggio, ti auguro salute e successo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-009', 'ru', 'Сладкие пожелания на Санкранти', 'Солнце начинает новый путь — пусть с вами будут здоровье и успех.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-009', 'tr', 'Tatlı Sankranti dilekleri', 'Güneş yeni yolculuğuna başlarken sağlık ve başarı sizinle olsun.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-009', 'ms', 'Ucapan Manis Sankranti', 'Ketika matahari memulakan perjalanan baharu, semoga sihat dan berjaya.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-009', 'fil', 'Matamis na Pagbati ng Sankranti', 'Sa pagsisimula ng bagong paglalakbay ng araw, nawa''y sumaiyo ang kalusugan at tagumpay.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-009', 'bn', 'সংক্রান্তির মিষ্টি শুভেচ্ছা', 'সূর্যের নতুন যাত্রার সঙ্গে আপনার সুস্বাস্থ্য ও সাফল্য আসুক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-009', 'ar', 'تمنيات سانكرانتي الحلوة', 'مع بداية رحلة الشمس الجديدة، أتمنى لك الصحة والنجاح.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('sankranti-009', 'background', null, '/cards/sankranti-009.webp', 1080, 1080, 'webp', 'final', 'Canva AI (Magic Media)', 'imported 2026-12-14')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('sankranti-010', 'sankranti', '{"theme":"golden","palette":["#2B2116","#E9A23B","#FFD27A"],"seed":3999095}'::jsonb, '{"font":"jua","titleSize":84,"bodySize":50,"color":"#FFFFFF","position":"bottom","panel":true}'::jsonb, false, null, 'sankranti')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('sankranti-010', 'ko', '로리의 밤', '모닥불 곁에 모여 좋은 날들을 함께 맞이해요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-010', 'en', 'Lohri Night', 'Gather around the fire and welcome good times together.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-010', 'ja', 'ローリーの夜', '火を囲んで集まり、いい日々を一緒に迎えましょう。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-010', 'zh', '洛里节之夜', '围着篝火相聚，一起迎接美好时光。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-010', 'es', 'Noche de Lohri', 'Reunámonos junto al fuego para dar la bienvenida a los buenos tiempos.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-010', 'vi', 'Đêm Lohri', 'Cùng quây quần bên lửa và chào đón những ngày tốt đẹp.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-010', 'pt', 'Noite de Lohri', 'Vamos nos reunir ao redor da fogueira para receber bons tempos.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-010', 'id', 'Malam Lohri', 'Mari berkumpul di sekitar api dan menyambut hari-hari baik.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-010', 'fr', 'Nuit de Lohri', 'Réunissons-nous autour du feu pour accueillir les beaux jours.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-010', 'th', 'ค่ำคืนโลห์รี', 'มารวมตัวรอบกองไฟและต้อนรับวันดีๆ ด้วยกัน')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-010', 'hi', 'लोहड़ी की रात', 'अलाव के चारों ओर मिलकर अच्छे दिनों का स्वागत करें।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-010', 'tw', '洛里節之夜', '圍著篝火相聚，一起迎接美好時光。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-010', 'de', 'Lohri-Nacht', 'Lass uns am Feuer zusammenkommen und gute Zeiten begrüßen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-010', 'it', 'Notte di Lohri', 'Riuniamoci intorno al fuoco per accogliere i bei tempi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-010', 'ru', 'Ночь Лори', 'Соберёмся у огня и встретим добрые времена.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-010', 'tr', 'Lohri gecesi', 'Ateşin etrafında toplanıp güzel günleri birlikte karşılayalım.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-010', 'ms', 'Malam Lohri', 'Mari berkumpul di sekeliling api dan sambut hari-hari baik.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-010', 'fil', 'Gabi ng Lohri', 'Magtipon tayo sa paligid ng apoy at salubungin ang magagandang araw.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-010', 'bn', 'লোহরির রাত', 'আগুন ঘিরে একসঙ্গে বসে সুদিনকে স্বাগত জানাই।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('sankranti-010', 'ar', 'ليلة لوهري', 'لنجتمع حول النار ونستقبل الأيام الطيبة معًا.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('sankranti-010', 'background', null, '/cards/sankranti-010.webp', 1080, 1080, 'webp', 'final', 'Canva AI (Magic Media)', 'imported 2026-12-14')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('republic-day-001', 'republic-day', '{"theme":"sunrise","palette":["#FFB36B","#FFDCA8","#FF7E5F"],"seed":4007014}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"top","panel":true}'::jsonb, true, null, 'republic-day')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('republic-day-001', 'ko', '행복한 공화국의 날', '삼색기가 언제나 높이, 자랑스럽게 휘날리길 바랍니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-001', 'en', 'Happy Republic Day', 'May our tricolour always fly high and proud.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-001', 'ja', '共和国記念日おめでとう', '三色旗がいつまでも高く誇らしくはためきますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-001', 'zh', '共和国日快乐', '愿三色旗永远高高飘扬，充满自豪。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-001', 'es', 'Feliz Día de la República', 'Que la bandera tricolor ondee siempre alta y orgullosa.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-001', 'vi', 'Chúc mừng Ngày Cộng hòa', 'Mong lá cờ ba màu luôn tung bay cao và kiêu hãnh.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-001', 'pt', 'Feliz Dia da República', 'Que a bandeira tricolor tremule sempre alta e orgulhosa.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-001', 'id', 'Selamat Hari Republik', 'Semoga bendera tiga warna selalu berkibar tinggi dan bangga.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-001', 'fr', 'Joyeuse fête de la République', 'Que le drapeau tricolore flotte toujours haut et fier.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-001', 'th', 'สุขสันต์วันสาธารณรัฐ', 'ขอให้ธงสามสีโบกสะบัดสูงอย่างภาคภูมิตลอดไป')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-001', 'hi', 'गणतंत्र दिवस की शुभकामनाएँ', 'हमारा तिरंगा सदा ऊँचा और शान से लहराता रहे।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-001', 'tw', '共和國日快樂', '願三色旗永遠高高飄揚，充滿驕傲。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-001', 'de', 'Frohen Tag der Republik', 'Möge die Trikolore immer hoch und stolz wehen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-001', 'it', 'Buona Festa della Repubblica', 'Che il tricolore sventoli sempre alto e fiero.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-001', 'ru', 'С Днём Республики', 'Пусть трёхцветный флаг всегда гордо развевается высоко.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-001', 'tr', 'Cumhuriyet Günü kutlu olsun', 'Üç renkli bayrak hep yükseklerde, gururla dalgalansın.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-001', 'ms', 'Selamat Hari Republik', 'Semoga bendera tiga warna sentiasa berkibar tinggi dan megah.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-001', 'fil', 'Maligayang Araw ng Republika', 'Nawa''y laging iwagayway nang mataas at buong pagmamalaki ang tatlong-kulay na watawat.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-001', 'bn', 'শুভ প্রজাতন্ত্র দিবস', 'আমাদের তেরঙা সবসময় উঁচুতে গর্বের সঙ্গে উড়ুক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-001', 'ar', 'يوم جمهورية سعيد', 'ليبقَ العلم ثلاثي الألوان خفّاقًا عاليًا بكل فخر.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('republic-day-001', 'background', null, '/cards/republic-day-001.webp', 1080, 1080, 'webp', 'final', 'Canva AI (Magic Media)', 'imported 2026-12-14')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('republic-day-002', 'republic-day', '{"theme":"flowers","palette":["#FFF1D6","#FFC857","#F28C8C"],"seed":4014933}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"bottom","panel":true}'::jsonb, true, null, 'republic-day')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('republic-day-002', 'ko', '공화국의 날을 축하합니다', '당신과 가족에게 기쁜 공화국의 날이 되길 바랍니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-002', 'en', 'Warm Republic Day Wishes', 'Wishing you and your family a joyful Republic Day.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-002', 'ja', '共和国記念日のお祝い', 'あなたとご家族に、喜びあふれる共和国記念日を。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-002', 'zh', '共和国日的温馨祝福', '祝您和家人度过一个欢乐的共和国日。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-002', 'es', 'Saludos del Día de la República', 'Te deseo a ti y a tu familia un alegre Día de la República.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-002', 'vi', 'Lời chúc Ngày Cộng hòa', 'Chúc bạn và gia đình một Ngày Cộng hòa thật vui.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-002', 'pt', 'Votos do Dia da República', 'Desejo a você e à sua família um alegre Dia da República.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-002', 'id', 'Salam Hari Republik', 'Semoga Anda dan keluarga merayakan Hari Republik dengan gembira.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-002', 'fr', 'Vœux de la fête de la République', 'Je vous souhaite, à vous et à votre famille, une joyeuse fête de la République.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-002', 'th', 'ส่งความสุขวันสาธารณรัฐ', 'ขอให้คุณและครอบครัวมีความสุขในวันสาธารณรัฐ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-002', 'hi', 'गणतंत्र दिवस की हार्दिक बधाई', 'आपको और आपके परिवार को गणतंत्र दिवस की ढेरों खुशियाँ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-002', 'tw', '共和國日的溫馨祝福', '祝您和家人度過一個歡樂的共和國日。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-002', 'de', 'Herzliche Grüße zum Tag der Republik', 'Ich wünsche dir und deiner Familie einen fröhlichen Tag der Republik.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-002', 'it', 'Auguri per la Festa della Repubblica', 'Auguro a te e alla tua famiglia una gioiosa Festa della Repubblica.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-002', 'ru', 'Тёплые поздравления с Днём Республики', 'Желаю вам и вашей семье радостного Дня Республики.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-002', 'tr', 'Cumhuriyet Günü tebrikleri', 'Size ve ailenize neşeli bir Cumhuriyet Günü dilerim.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-002', 'ms', 'Salam Hari Republik', 'Semoga anda sekeluarga menyambut Hari Republik dengan gembira.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-002', 'fil', 'Pagbati sa Araw ng Republika', 'Isang masayang Araw ng Republika para sa iyo at sa iyong pamilya.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-002', 'bn', 'প্রজাতন্ত্র দিবসের শুভেচ্ছা', 'আপনাকে ও আপনার পরিবারকে আনন্দময় প্রজাতন্ত্র দিবসের শুভেচ্ছা।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-002', 'ar', 'تهاني يوم الجمهورية', 'أتمنى لك ولعائلتك يوم جمهورية مليئًا بالفرح.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('republic-day-002', 'background', null, '/cards/republic-day-002.webp', 1080, 1080, 'webp', 'final', 'Canva AI (Magic Media)', 'imported 2026-12-14')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('republic-day-003', 'republic-day', '{"theme":"sea","palette":["#D8F1FF","#7FC8F8","#2E86C1"],"seed":4022852}'::jsonb, '{"font":"noto-sans","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'republic-day')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('republic-day-003', 'ko', '공화국의 날을 함께 축하해요', '나라를 아끼는 마음으로 함께 기쁘게 축하해요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-003', 'en', 'Celebrate the Republic', 'Let''s celebrate the spirit of our nation with joy.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-003', 'ja', '共和国をお祝いしよう', '国を思う気持ちを、みんなで楽しくお祝いしましょう。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-003', 'zh', '欢庆共和国日', '让我们满怀喜悦，一起庆祝这个节日。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-003', 'es', 'Celebremos la República', 'Celebremos con alegría el espíritu de la nación.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-003', 'vi', 'Cùng mừng Ngày Cộng hòa', 'Hãy cùng vui mừng chào đón tinh thần của đất nước.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-003', 'pt', 'Vamos celebrar a República', 'Vamos celebrar com alegria o espírito da nação.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-003', 'id', 'Mari Rayakan Republik', 'Mari rayakan semangat bangsa dengan penuh suka cita.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-003', 'fr', 'Célébrons la République', 'Célébrons avec joie l’esprit de la nation.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-003', 'th', 'ร่วมฉลองวันสาธารณรัฐ', 'มาร่วมฉลองจิตวิญญาณของชาติด้วยความยินดีกันเถอะ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-003', 'hi', 'गणतंत्र का उत्सव', 'आइए, देश की भावना को खुशी से मनाएँ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-003', 'tw', '歡慶共和國日', '讓我們滿懷喜悅，一起慶祝這個節日。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-003', 'de', 'Feiern wir die Republik', 'Lass uns den Geist der Nation mit Freude feiern.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-003', 'it', 'Celebriamo la Repubblica', 'Festeggiamo con gioia lo spirito della nazione.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-003', 'ru', 'Празднуем День Республики', 'Давайте с радостью отметим этот праздник.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-003', 'tr', 'Cumhuriyeti kutlayalım', 'Ülkenin ruhunu sevinçle kutlayalım.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-003', 'ms', 'Mari Raikan Republik', 'Mari raikan semangat negara dengan penuh gembira.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-003', 'fil', 'Ipagdiwang ang Republika', 'Sama-sama nating ipagdiwang nang masaya ang diwa ng bansa.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-003', 'bn', 'প্রজাতন্ত্রের উৎসব', 'আসুন, আনন্দের সঙ্গে দেশের চেতনাকে উদযাপন করি।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-003', 'ar', 'لنحتفل بالجمهورية', 'لنحتفل بروح الوطن بكل فرح.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('republic-day-003', 'background', null, '/cards/republic-day-003.webp', 1080, 1080, 'webp', 'final', 'Canva AI (Magic Media)', 'imported 2026-12-14')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('republic-day-004', 'republic-day', '{"theme":"night","palette":["#1B1035","#3E2A78","#FFD27A"],"seed":4030771}'::jsonb, '{"font":"gowun","titleSize":84,"bodySize":50,"color":"#FFFFFF","position":"top","panel":true}'::jsonb, false, null, 'republic-day')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('republic-day-004', 'ko', '자랑스러운 인도', '자부심과 기쁨을 담아 공화국의 날 인사를 보냅니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-004', 'en', 'Proud to Be Indian', 'Sending you Republic Day greetings full of pride and joy.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-004', 'ja', '誇り高きインド', '誇りと喜びを込めて、共和国記念日のごあいさつを送ります。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-004', 'zh', '为印度骄傲', '送上满怀自豪与喜悦的共和国日祝福。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-004', 'es', 'Orgullo indio', 'Te envío saludos del Día de la República llenos de orgullo y alegría.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-004', 'vi', 'Tự hào Ấn Độ', 'Gửi bạn lời chúc Ngày Cộng hòa đầy tự hào và niềm vui.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-004', 'pt', 'Orgulho da Índia', 'Envio saudações do Dia da República cheias de orgulho e alegria.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-004', 'id', 'Bangga dengan India', 'Salam Hari Republik penuh kebanggaan dan kegembiraan untuk Anda.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-004', 'fr', 'Fierté indienne', 'Je vous envoie mes vœux de fête de la République, pleins de fierté et de joie.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-004', 'th', 'ภูมิใจในอินเดีย', 'ส่งคำอวยพรวันสาธารณรัฐที่เต็มไปด้วยความภาคภูมิใจและความสุข')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-004', 'hi', 'गर्व है भारतीय होने पर', 'गर्व और खुशी से भरी गणतंत्र दिवस की शुभकामनाएँ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-004', 'tw', '為印度驕傲', '送上滿懷自豪與喜悅的共和國日祝福。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-004', 'de', 'Stolz auf Indien', 'Grüße zum Tag der Republik voller Stolz und Freude.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-004', 'it', 'Orgoglio indiano', 'Ti mando auguri per la Festa della Repubblica pieni di orgoglio e gioia.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-004', 'ru', 'Гордость за Индию', 'Поздравляю с Днём Республики — с гордостью и радостью.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-004', 'tr', 'Hindistan ile gurur', 'Gurur ve sevinç dolu Cumhuriyet Günü tebriklerimi gönderiyorum.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-004', 'ms', 'Bangga dengan India', 'Salam Hari Republik yang penuh kebanggaan dan kegembiraan untuk anda.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-004', 'fil', 'Ipinagmamalaki ang India', 'Pagbati sa Araw ng Republika na puno ng pagmamalaki at saya.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-004', 'bn', 'ভারতের গর্ব', 'গর্ব আর আনন্দে ভরা প্রজাতন্ত্র দিবসের শুভেচ্ছা পাঠালাম।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-004', 'ar', 'فخر بالهند', 'أرسل إليك تهاني يوم الجمهورية مليئة بالفخر والفرح.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('republic-day-004', 'background', null, '/cards/republic-day-004.webp', 1080, 1080, 'webp', 'final', 'Canva AI (Magic Media)', 'imported 2026-12-14')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('republic-day-005', 'republic-day', '{"theme":"sunrise","palette":["#F9D976","#F39F86","#E9A23B"],"seed":4038690}'::jsonb, '{"font":"jua","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"bottom","panel":true}'::jsonb, false, null, 'republic-day')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('republic-day-005', 'ko', '주황, 하양, 초록', '용기와 평화, 성장이 날마다 함께하길 바랍니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-005', 'en', 'Saffron, White and Green', 'Courage, peace and growth for every day ahead.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-005', 'ja', 'サフラン、白、緑', '勇気と平和と成長が、毎日あなたと共にありますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-005', 'zh', '橙、白、绿', '愿勇气、和平与成长伴您每一天。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-005', 'es', 'Azafrán, blanco y verde', 'Valor, paz y crecimiento para cada día que viene.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-005', 'vi', 'Cam, trắng và xanh lá', 'Chúc bạn can đảm, bình an và phát triển mỗi ngày.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-005', 'pt', 'Açafrão, branco e verde', 'Coragem, paz e crescimento para todos os dias que virão.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-005', 'id', 'Jingga, Putih, dan Hijau', 'Keberanian, kedamaian, dan kemajuan untuk setiap hari.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-005', 'fr', 'Safran, blanc et vert', 'Courage, paix et croissance pour chaque jour à venir.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-005', 'th', 'ส้ม ขาว และเขียว', 'ขอให้มีความกล้าหาญ สันติ และความก้าวหน้าทุกวัน')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-005', 'hi', 'केसरिया, सफ़ेद और हरा', 'हर दिन साहस, शांति और प्रगति आपके साथ रहे।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-005', 'tw', '橙、白、綠', '願勇氣、和平與成長伴您每一天。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-005', 'de', 'Safran, Weiß und Grün', 'Mut, Frieden und Wachstum für jeden kommenden Tag.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-005', 'it', 'Zafferano, bianco e verde', 'Coraggio, pace e crescita per ogni giorno che verrà.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-005', 'ru', 'Шафран, белый и зелёный', 'Смелости, мира и роста — каждый день.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-005', 'tr', 'Safran, beyaz ve yeşil', 'Önümüzdeki her gün için cesaret, barış ve gelişim.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-005', 'ms', 'Jingga, Putih dan Hijau', 'Keberanian, keamanan dan kemajuan untuk setiap hari.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-005', 'fil', 'Saffron, Puti at Berde', 'Tapang, kapayapaan at pag-unlad sa bawat araw.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-005', 'bn', 'গেরুয়া, সাদা আর সবুজ', 'প্রতিটি দিন হোক সাহস, শান্তি আর অগ্রগতিতে ভরা।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-005', 'ar', 'زعفراني وأبيض وأخضر', 'شجاعة وسلام ونماء في كل يوم قادم.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('republic-day-005', 'background', null, '/cards/republic-day-005.webp', 1080, 1080, 'webp', 'final', 'Canva AI (Magic Media)', 'imported 2026-12-14')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('republic-day-006', 'republic-day', '{"theme":"flowers","palette":["#EEE6FF","#B79CFF","#F6A6C9"],"seed":4046609}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'republic-day')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('republic-day-006', 'ko', '영웅들을 기억하며', '공화국을 세운 모든 분께 감사의 마음을 전합니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-006', 'en', 'Remembering Our Heroes', 'With gratitude to everyone who built our republic.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-006', 'ja', '英雄たちを思って', '共和国を築いたすべての人に感謝を込めて。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-006', 'zh', '缅怀英雄', '感谢每一位建设共和国的人。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-006', 'es', 'Recordando a nuestros héroes', 'Con gratitud a todos los que construyeron la república.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-006', 'vi', 'Tưởng nhớ những người anh hùng', 'Biết ơn tất cả những người đã xây dựng nền cộng hòa.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-006', 'pt', 'Lembrando nossos heróis', 'Com gratidão a todos que construíram a república.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-006', 'id', 'Mengenang Para Pahlawan', 'Terima kasih untuk semua yang membangun republik ini.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-006', 'fr', 'En mémoire de nos héros', 'Avec gratitude envers tous ceux qui ont bâti la république.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-006', 'th', 'รำลึกถึงวีรบุรุษ', 'ขอบคุณทุกคนที่ร่วมสร้างสาธารณรัฐ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-006', 'hi', 'वीरों को नमन', 'हमारे गणतंत्र को बनाने वाले हर व्यक्ति को धन्यवाद।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-006', 'tw', '緬懷英雄', '感謝每一位建設共和國的人。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-006', 'de', 'Im Gedenken an unsere Helden', 'Mit Dank an alle, die die Republik aufgebaut haben.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-006', 'it', 'In ricordo dei nostri eroi', 'Con gratitudine a tutti coloro che hanno costruito la repubblica.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-006', 'ru', 'Память о героях', 'С благодарностью всем, кто строил республику.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-006', 'tr', 'Kahramanları anarak', 'Cumhuriyeti kuran herkese şükranla.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-006', 'ms', 'Mengenang Para Wira', 'Terima kasih kepada semua yang membina republik ini.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-006', 'fil', 'Inaalala ang Ating mga Bayani', 'Salamat sa lahat ng nagtayo ng republika.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-006', 'bn', 'বীরদের স্মরণে', 'যাঁরা আমাদের প্রজাতন্ত্র গড়েছেন, তাঁদের সবাইকে কৃতজ্ঞতা।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-006', 'ar', 'تذكّرًا للأبطال', 'مع الامتنان لكل من بنى الجمهورية.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('republic-day-006', 'background', null, '/cards/republic-day-006.webp', 1080, 1080, 'webp', 'final', 'Canva AI (Magic Media)', 'imported 2026-12-14')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('republic-day-007', 'republic-day', '{"theme":"sea","palette":["#D8F1FF","#7FC8F8","#2E86C1"],"seed":4054528}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"top","panel":true}'::jsonb, false, null, 'republic-day')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('republic-day-007', 'ko', '다양함 속의 하나', '여러 언어, 여러 색깔, 하나의 인도.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-007', 'en', 'Unity in Diversity', 'Many languages, many colours, one India.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-007', 'ja', '多様性の中の統一', 'たくさんの言葉、たくさんの色、ひとつのインド。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-007', 'zh', '多元中的统一', '多种语言，多种色彩，一个印度。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-007', 'es', 'Unidad en la diversidad', 'Muchas lenguas, muchos colores, una sola India.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-007', 'vi', 'Thống nhất trong đa dạng', 'Nhiều ngôn ngữ, nhiều sắc màu, một Ấn Độ.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-007', 'pt', 'Unidade na diversidade', 'Muitas línguas, muitas cores, uma só Índia.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-007', 'id', 'Bersatu dalam Keberagaman', 'Banyak bahasa, banyak warna, satu India.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-007', 'fr', 'L’unité dans la diversité', 'Beaucoup de langues, beaucoup de couleurs, une seule Inde.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-007', 'th', 'เอกภาพในความหลากหลาย', 'หลายภาษา หลายสีสัน หนึ่งอินเดีย')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-007', 'hi', 'अनेकता में एकता', 'अनेक भाषाएँ, अनेक रंग, एक भारत।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-007', 'tw', '多元中的團結', '多種語言，多種色彩，一個印度。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-007', 'de', 'Einheit in Vielfalt', 'Viele Sprachen, viele Farben, ein Indien.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-007', 'it', 'Unità nella diversità', 'Tante lingue, tanti colori, una sola India.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-007', 'ru', 'Единство в многообразии', 'Много языков, много красок — одна Индия.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-007', 'tr', 'Çeşitlilikte birlik', 'Birçok dil, birçok renk, tek bir Hindistan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-007', 'ms', 'Perpaduan dalam Kepelbagaian', 'Banyak bahasa, banyak warna, satu India.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-007', 'fil', 'Pagkakaisa sa Pagkakaiba-iba', 'Maraming wika, maraming kulay, iisang India.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-007', 'bn', 'বৈচিত্র্যের মাঝে ঐক্য', 'অনেক ভাষা, অনেক রং, এক ভারত।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-007', 'ar', 'الوحدة في التنوع', 'لغات كثيرة، وألوان كثيرة، وهند واحدة.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('republic-day-007', 'background', null, '/cards/republic-day-007.webp', 1080, 1080, 'webp', 'final', 'Canva AI (Magic Media)', 'imported 2026-12-14')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('republic-day-008', 'republic-day', '{"theme":"night","palette":["#1B1035","#3E2A78","#FFD27A"],"seed":4062447}'::jsonb, '{"font":"noto-sans","titleSize":84,"bodySize":50,"color":"#FFFFFF","position":"bottom","panel":true}'::jsonb, false, null, 'republic-day')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('republic-day-008', 'ko', '평화와 자유', '평화와 화합이 나라와 당신의 집에 가득하길 바랍니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-008', 'en', 'Peace and Freedom', 'May peace and harmony fill our country and your home.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-008', 'ja', '平和と自由', '国にもあなたのお家にも、平和と調和が満ちますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-008', 'zh', '和平与自由', '愿和平与和谐充满国家，也充满您的家。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-008', 'es', 'Paz y libertad', 'Que la paz y la armonía llenen el país y tu hogar.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-008', 'vi', 'Hòa bình và tự do', 'Mong hòa bình và hòa hợp tràn đầy đất nước và ngôi nhà bạn.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-008', 'pt', 'Paz e liberdade', 'Que a paz e a harmonia encham o país e o seu lar.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-008', 'id', 'Damai dan Merdeka', 'Semoga kedamaian dan kerukunan memenuhi negeri dan rumah Anda.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-008', 'fr', 'Paix et liberté', 'Que la paix et l’harmonie remplissent le pays et votre foyer.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-008', 'th', 'สันติภาพและเสรีภาพ', 'ขอให้สันติและความสามัคคีเต็มเปี่ยมทั้งในประเทศและในบ้านของคุณ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-008', 'hi', 'शांति और स्वतंत्रता', 'देश में और आपके घर में शांति और सद्भाव बना रहे।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-008', 'tw', '和平與自由', '願和平與和諧充滿國家，也充滿您的家。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-008', 'de', 'Frieden und Freiheit', 'Mögen Frieden und Harmonie das Land und dein Zuhause erfüllen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-008', 'it', 'Pace e libertà', 'Che pace e armonia riempiano il paese e la tua casa.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-008', 'ru', 'Мир и свобода', 'Пусть мир и согласие наполнят страну и ваш дом.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-008', 'tr', 'Barış ve özgürlük', 'Barış ve uyum ülkeyi ve evinizi doldursun.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-008', 'ms', 'Damai dan Merdeka', 'Semoga kedamaian dan keharmonian memenuhi negara dan rumah anda.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-008', 'fil', 'Kapayapaan at Kalayaan', 'Nawa''y mapuno ng kapayapaan at pagkakasundo ang bansa at ang iyong tahanan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-008', 'bn', 'শান্তি ও স্বাধীনতা', 'দেশে আর আপনার ঘরে শান্তি ও সম্প্রীতি থাকুক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-008', 'ar', 'السلام والحرية', 'ليملأ السلام والوئام البلاد وبيتك.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('republic-day-008', 'background', null, '/cards/republic-day-008.webp', 1080, 1080, 'webp', 'final', 'Canva AI (Magic Media)', 'imported 2026-12-14')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('republic-day-009', 'republic-day', '{"theme":"sunrise","palette":["#FFC3A0","#FFAFBD","#FF8C6B"],"seed":4070366}'::jsonb, '{"font":"gowun","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'republic-day')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('republic-day-009', 'ko', '자이 힌드', '당신과 사랑하는 사람들에게 행복한 공화국의 날 되세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-009', 'en', 'Jai Hind', 'Happy Republic Day to you and your loved ones.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-009', 'ja', 'ジャイ・ヒンド', 'あなたと大切な人たちに、すてきな共和国記念日を。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-009', 'zh', '印度万岁', '祝您和您所爱的人共和国日快乐。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-009', 'es', 'Jai Hind', 'Feliz Día de la República para ti y tus seres queridos.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-009', 'vi', 'Jai Hind', 'Chúc bạn và người thân một Ngày Cộng hòa hạnh phúc.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-009', 'pt', 'Jai Hind', 'Feliz Dia da República para você e quem você ama.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-009', 'id', 'Jai Hind', 'Selamat Hari Republik untuk Anda dan orang-orang tersayang.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-009', 'fr', 'Jai Hind', 'Joyeuse fête de la République à vous et à vos proches.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-009', 'th', 'ชัย ฮินด์', 'สุขสันต์วันสาธารณรัฐแด่คุณและคนที่คุณรัก')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-009', 'hi', 'जय हिंद', 'आपको और आपके अपनों को गणतंत्र दिवस मुबारक।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-009', 'tw', '印度萬歲', '祝您和您所愛的人共和國日快樂。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-009', 'de', 'Jai Hind', 'Einen schönen Tag der Republik für dich und deine Lieben.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-009', 'it', 'Jai Hind', 'Buona Festa della Repubblica a te e ai tuoi cari.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-009', 'ru', 'Джай Хинд', 'С Днём Республики вас и ваших близких!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-009', 'tr', 'Jai Hind', 'Size ve sevdiklerinize mutlu bir Cumhuriyet Günü.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-009', 'ms', 'Jai Hind', 'Selamat Hari Republik untuk anda dan orang tersayang.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-009', 'fil', 'Jai Hind', 'Maligayang Araw ng Republika sa iyo at sa iyong mga mahal sa buhay.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-009', 'bn', 'জয় হিন্দ', 'আপনাকে ও আপনার প্রিয়জনদের প্রজাতন্ত্র দিবসের শুভেচ্ছা।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-009', 'ar', 'جاي هند', 'يوم جمهورية سعيد لك ولأحبائك.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('republic-day-009', 'background', null, '/cards/republic-day-009.webp', 1080, 1080, 'webp', 'final', 'Canva AI (Magic Media)', 'imported 2026-12-14')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('republic-day-010', 'republic-day', '{"theme":"flowers","palette":["#FFE4EC","#F7A8C0","#E85D8A"],"seed":4078285}'::jsonb, '{"font":"jua","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"top","panel":true}'::jsonb, false, null, 'republic-day')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('republic-day-010', 'ko', '밝은 미래', '나라와 당신의 삶이 해마다 더 밝게 빛나길 바랍니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-010', 'en', 'A Bright Future', 'May our nation and your life grow brighter every year.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-010', 'ja', '明るい未来', '国もあなたの人生も、年ごとにもっと輝きますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-010', 'zh', '光明的未来', '愿国家和您的生活一年比一年更加光明。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-010', 'es', 'Un futuro brillante', 'Que la nación y tu vida brillen más cada año.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-010', 'vi', 'Tương lai tươi sáng', 'Mong đất nước và cuộc sống của bạn mỗi năm một rạng rỡ hơn.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-010', 'pt', 'Um futuro brilhante', 'Que a nação e a sua vida brilhem mais a cada ano.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-010', 'id', 'Masa Depan yang Cerah', 'Semoga bangsa dan hidup Anda makin cerah setiap tahun.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-010', 'fr', 'Un avenir radieux', 'Que la nation et votre vie brillent un peu plus chaque année.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-010', 'th', 'อนาคตที่สดใส', 'ขอให้ประเทศและชีวิตของคุณสดใสยิ่งขึ้นทุกปี')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-010', 'hi', 'उज्ज्वल भविष्य', 'हमारा देश और आपका जीवन हर साल और उज्ज्वल हो।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-010', 'tw', '光明的未來', '願國家和您的生活一年比一年更加光明。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-010', 'de', 'Eine helle Zukunft', 'Mögen das Land und dein Leben jedes Jahr heller strahlen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-010', 'it', 'Un futuro luminoso', 'Che la nazione e la tua vita brillino di più ogni anno.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-010', 'ru', 'Светлое будущее', 'Пусть страна и ваша жизнь становятся светлее с каждым годом.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-010', 'tr', 'Parlak bir gelecek', 'Ülke ve hayatınız her yıl daha da parlasın.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-010', 'ms', 'Masa Depan yang Cerah', 'Semoga negara dan hidup anda semakin cerah setiap tahun.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-010', 'fil', 'Maliwanag na Kinabukasan', 'Nawa''y lalong lumiwanag ang bansa at ang iyong buhay bawat taon.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-010', 'bn', 'উজ্জ্বল ভবিষ্যৎ', 'দেশ আর আপনার জীবন প্রতি বছর আরও উজ্জ্বল হোক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('republic-day-010', 'ar', 'مستقبل مشرق', 'ليزدد الوطن وحياتك إشراقًا عامًا بعد عام.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('republic-day-010', 'background', null, '/cards/republic-day-010.webp', 1080, 1080, 'webp', 'final', 'Canva AI (Magic Media)', 'imported 2026-12-14')
  on conflict (card_id, kind, language) do nothing;
commit;
