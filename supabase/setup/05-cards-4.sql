-- HelloCard365 setup 5: card data part 4 of 9 (safe to run again)
begin;
insert into public.card_translations (card_id, language, title, body) values ('good-day-007', 'en', 'A Day of Smiles', 'May today bring you lots of laughter.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-007', 'ja', '笑顔の一日', '今日はたくさん笑える日になりますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-007', 'zh', '微笑的一天', '愿今天给你带来很多欢笑。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-007', 'es', 'Un día de sonrisas', 'Que hoy te traiga muchas risas.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-007', 'vi', 'Một ngày rạng rỡ nụ cười', 'Mong hôm nay mang đến cho bạn thật nhiều tiếng cười.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-007', 'pt', 'Um dia de sorrisos', 'Que hoje traga muitas risadas.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-007', 'id', 'Hari penuh senyum', 'Semoga hari ini membawa banyak tawa.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-007', 'fr', 'Une journée de sourires', 'Que la journée vous apporte beaucoup de rires.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-007', 'th', 'วันแห่งรอยยิ้ม', 'ขอให้วันนี้มีเสียงหัวเราะมากมาย')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-007', 'hi', 'मुस्कानों भरा दिन', 'आज आपको खूब हँसी मिले।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-007', 'tw', '微笑的一天', '願今天給你帶來很多歡笑。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-007', 'de', 'Ein Tag voller Lächeln', 'Heute soll dir viel Lachen bringen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-007', 'it', 'Una giornata di sorrisi', 'Che oggi ti porti tante risate.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-007', 'ru', 'День улыбок', 'Пусть сегодня будет много смеха.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-007', 'tr', 'Gülümseme dolu bir gün', 'Bugün sana bol kahkaha getirsin.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-007', 'ms', 'Hari penuh senyuman', 'Semoga hari ini membawa banyak ketawa.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-007', 'fil', 'Isang araw ng ngiti', 'Nawa''y magdala ng maraming tawa ang araw na ito.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-007', 'bn', 'হাসির একটি দিন', 'আজ প্রচুর হাসি নিয়ে আসুক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-007', 'ar', 'يوم الابتسامات', 'ليحمل لك اليوم كثيرًا من الضحك.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('good-day-007', 'background', null, '/cards/theme-gd2-bicycle.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('good-day-008', 'good-day', '{"theme":"watercolor","palette":["#F4F1FF","#C7B8F5","#F9C6D3"],"seed":1243283}'::jsonb, '{"font":"jua","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('good-day-008', 'ko', '활기찬 하루', '힘차게 시작하고 기분 좋게 마무리하세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-008', 'en', 'An Energetic Day', 'Start strong and finish happy.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-008', 'ja', '元気な一日', '元気にスタートして、気持ちよく締めくくってね。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-008', 'zh', '活力的一天', '元气满满地开始，开开心心地结束。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-008', 'es', 'Un día con energía', 'Empieza con fuerza y termina feliz.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-008', 'vi', 'Một ngày năng động', 'Khởi đầu mạnh mẽ, kết thúc vui vẻ.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-008', 'pt', 'Um dia com energia', 'Comece com força e termine feliz.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-008', 'id', 'Hari penuh semangat', 'Mulai dengan semangat, akhiri dengan bahagia.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-008', 'fr', 'Une journée dynamique', 'Commencez fort et terminez heureux.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-008', 'th', 'วันที่มีพลัง', 'เริ่มอย่างมีพลังและจบอย่างมีความสุข')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-008', 'hi', 'ऊर्जा भरा दिन', 'जोश से शुरू करें, खुशी से ख़त्म करें।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-008', 'tw', '活力的一天', '元氣滿滿地開始，開開心心地結束。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-008', 'de', 'Ein energiegeladener Tag', 'Starte stark und beende den Tag glücklich.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-008', 'it', 'Una giornata piena di energia', 'Parti con grinta e finisci con gioia.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-008', 'ru', 'Энергичный день', 'Начните сильно и закончите счастливо.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-008', 'tr', 'Enerjik bir gün', 'Güçlü başla, mutlu bitir.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-008', 'ms', 'Hari yang bertenaga', 'Mulakan dengan kuat dan akhiri dengan gembira.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-008', 'fil', 'Isang masiglang araw', 'Magsimula nang malakas at magtapos nang masaya.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-008', 'bn', 'প্রাণবন্ত একটি দিন', 'জোরদার শুরু করো আর সুখে শেষ করো।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-008', 'ar', 'يوم مليء بالنشاط', 'ابدأ بقوة وانتهِ بسعادة.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('good-day-008', 'background', null, '/cards/theme-gd2-rainbow.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('good-day-009', 'good-day', '{"theme":"nature","palette":["#CDEFD8","#7CC49A","#3E8E63"],"seed":1251202}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('good-day-009', 'ko', '빛나는 오늘', '당신의 오늘이 누구보다 빛나길.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-009', 'en', 'A Shining Today', 'May your day shine brighter than ever.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-009', 'ja', '輝く今日', 'あなたの今日が誰よりも輝きますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-009', 'zh', '闪耀的今天', '愿你的今天比任何时候都闪耀。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-009', 'es', 'Un hoy brillante', 'Que tu día brille más que nunca.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-009', 'vi', 'Hôm nay rực rỡ', 'Mong hôm nay của bạn tỏa sáng hơn bao giờ hết.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-009', 'pt', 'Um hoje brilhante', 'Que seu dia brilhe mais do que nunca.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-009', 'id', 'Hari ini bersinar', 'Semoga harimu bersinar lebih dari biasanya.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-009', 'fr', 'Un jour qui brille', 'Que votre journée brille plus que jamais.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-009', 'th', 'วันนี้สดใส', 'ขอให้วันนี้เปล่งประกายกว่าที่เคย')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-009', 'hi', 'चमकता आज', 'आपका दिन पहले से भी ज़्यादा चमके।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-009', 'tw', '閃耀的今天', '願你的今天比任何時候都閃耀。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-009', 'de', 'Ein strahlendes Heute', 'Dein Tag soll heller strahlen als je zuvor.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-009', 'it', 'Un oggi splendente', 'Che la tua giornata brilli più che mai.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-009', 'ru', 'Сияющий день', 'Пусть ваш день сияет ярче, чем когда-либо.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-009', 'tr', 'Parlak bir bugün', 'Günün her zamankinden daha parlak ışıldasın.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-009', 'ms', 'Hari ini yang bersinar', 'Semoga hari anda bersinar lebih terang berbanding sebelumnya.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-009', 'fil', 'Isang kumikinang na ngayon', 'Nawa''y mas maliwanag pa ang sikat ng araw mo kaysa dati.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-009', 'bn', 'ঝলমলে একটি আজ', 'তোমার দিন আগের চেয়ে আরও উজ্জ্বল হোক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-009', 'ar', 'يوم متألق', 'ليشرق يومك أكثر من أي وقت مضى.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('good-day-009', 'background', null, '/cards/theme-gd2-lemon.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('good-day-010', 'good-day', '{"theme":"golden","palette":["#2B2116","#E9A23B","#FFD27A"],"seed":1259121}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('good-day-010', 'ko', '감사한 하루', '소소한 행복에 감사하는 하루 되세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-010', 'en', 'A Thankful Day', 'Enjoy the little joys of today.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-010', 'ja', '感謝の一日', 'ささやかな幸せに感謝する一日を。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-010', 'zh', '感恩的一天', '珍惜今天的小小幸福。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-010', 'es', 'Un día para agradecer', 'Disfruta las pequeñas alegrías de hoy.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-010', 'vi', 'Một ngày biết ơn', 'Trân trọng những niềm vui nhỏ của hôm nay.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-010', 'pt', 'Um dia para agradecer', 'Aproveite as pequenas alegrias de hoje.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-010', 'id', 'Hari penuh syukur', 'Nikmati kebahagiaan kecil hari ini.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-010', 'fr', 'Une journée de gratitude', 'Savourez les petits bonheurs du jour.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-010', 'th', 'วันแห่งความขอบคุณ', 'ชื่นชมความสุขเล็กๆ ในวันนี้')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-010', 'hi', 'आभार भरा दिन', 'आज की छोटी-छोटी खुशियों का आनंद लें।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-010', 'tw', '感恩的一天', '珍惜今天的小小幸福。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-010', 'de', 'Ein dankbarer Tag', 'Genieße die kleinen Freuden des Tages.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-010', 'it', 'Una giornata di gratitudine', 'Goditi le piccole gioie di oggi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-010', 'ru', 'День благодарности', 'Наслаждайтесь маленькими радостями сегодняшнего дня.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-010', 'tr', 'Şükran dolu bir gün', 'Bugünün küçük sevinçlerinin tadını çıkar.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-010', 'ms', 'Hari yang penuh syukur', 'Nikmati kegembiraan kecil hari ini.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-010', 'fil', 'Isang araw ng pasasalamat', 'Mag-enjoy sa maliliit na saya ngayon.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-010', 'bn', 'কৃতজ্ঞতার একটি দিন', 'আজকের ছোট ছোট আনন্দ উপভোগ করো।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-010', 'ar', 'يوم الامتنان', 'استمتع بأفراح اليوم الصغيرة.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('good-day-010', 'background', null, '/cards/theme-gd2-hillroad.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('love-006', 'love', '{"theme":"hearts","palette":["#FFE8EE","#FF8FAB","#E63E6D"],"seed":1267040}'::jsonb, '{"font":"noto-sans","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('love-006', 'ko', '당신만 생각해요', '하루 종일 당신 생각뿐이에요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-006', 'en', 'Thinking of You', 'You are on my mind all day.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-006', 'ja', 'あなたのことばかり', '一日中、あなたのことを考えています。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-006', 'zh', '想你', '一整天脑海里都是你。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-006', 'es', 'Pienso en ti', 'Estás en mi mente todo el día.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-006', 'vi', 'Nghĩ về bạn', 'Cả ngày mình chỉ nghĩ về bạn.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-006', 'pt', 'Pensando em você', 'Você não sai da minha cabeça o dia todo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-006', 'id', 'Memikirkanmu', 'Seharian aku memikirkanmu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-006', 'fr', 'Je pense à toi', 'Je pense à toi toute la journée.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-006', 'th', 'คิดถึงคุณ', 'คิดถึงคุณทั้งวันเลย')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-006', 'hi', 'आपके बारे में सोच रहे हैं', 'दिन भर आप ही मेरे ख़यालों में हैं।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-006', 'tw', '想你', '一整天腦海裡都是你。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-006', 'de', 'Ich denke an dich', 'Du bist den ganzen Tag in meinen Gedanken.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-006', 'it', 'Ti penso', 'Sei nella mia mente tutto il giorno.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-006', 'ru', 'Думаю о тебе', 'Ты в моих мыслях весь день.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-006', 'tr', 'Seni düşünüyorum', 'Bütün gün aklımdasın.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-006', 'ms', 'Memikirkan awak', 'Awak ada dalam fikiran saya sepanjang hari.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-006', 'fil', 'Iniisip kita', 'Nasa isip kita buong araw.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-006', 'bn', 'তোমার কথা ভাবছি', 'সারাদিন তুমি আমার মনে আছ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-006', 'ar', 'أفكر فيك', 'أنت في بالي طوال اليوم.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('love-006', 'background', null, '/cards/theme-love2-swans.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('love-007', 'love', '{"theme":"flowers","palette":["#FFE4EC","#F7A8C0","#E85D8A"],"seed":1274959}'::jsonb, '{"font":"gowun","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('love-007', 'ko', '내 마음을 담아', '이 카드에 사랑을 가득 담았어요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-007', 'en', 'From My Heart', 'This card is filled with my love.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-007', 'ja', '私の気持ちを込めて', 'このカードに愛をいっぱい込めました。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-007', 'zh', '用心送给你', '这张卡片装满了我的爱。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-007', 'es', 'De todo corazón', 'Esta tarjeta va llena de mi amor.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-007', 'vi', 'Từ trái tim mình', 'Tấm thiệp này chứa đầy yêu thương của mình.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-007', 'pt', 'De todo o coração', 'Este cartão vai cheio do meu amor.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-007', 'id', 'Dari hatiku', 'Kartu ini penuh dengan cintaku.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-007', 'fr', 'Du fond du cœur', 'Cette carte est remplie de mon amour.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-007', 'th', 'จากใจ', 'การ์ดใบนี้เต็มไปด้วยความรัก')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-007', 'hi', 'दिल से', 'यह कार्ड मेरे प्यार से भरा है।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-007', 'tw', '用心送給你', '這張卡片裝滿了我的愛。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-007', 'de', 'Von Herzen', 'Diese Karte ist voller Liebe.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-007', 'it', 'Dal profondo del cuore', 'Questo biglietto è pieno del mio amore.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-007', 'ru', 'От всего сердца', 'Эта открытка полна моей любви.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-007', 'tr', 'Kalbimden', 'Bu kart sevgimle dolu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-007', 'ms', 'Dari hati saya', 'Kad ini penuh dengan kasih sayang saya.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-007', 'fil', 'Mula sa puso ko', 'Puno ng pagmamahal ko ang card na ito.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-007', 'bn', 'হৃদয় থেকে', 'এই কার্ডটি আমার ভালোবাসায় ভরা।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-007', 'ar', 'من قلبي', 'هذه البطاقة مليئة بحبي.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('love-007', 'background', null, '/cards/theme-love2-balloons.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('love-008', 'love', '{"theme":"hearts","palette":["#FFE8EE","#FF8FAB","#E63E6D"],"seed":1282878}'::jsonb, '{"font":"jua","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('love-008', 'ko', '함께라서 행복해', '당신과 함께하는 모든 순간이 소중해요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-008', 'en', 'Happy Together', 'Every moment with you is precious.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-008', 'ja', '一緒だから幸せ', 'あなたと過ごすすべての時間が宝物です。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-008', 'zh', '在一起真幸福', '和你在一起的每一刻都很珍贵。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-008', 'es', 'Felices juntos', 'Cada momento contigo es un tesoro.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-008', 'vi', 'Hạnh phúc bên nhau', 'Mỗi phút giây bên bạn đều quý giá.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-008', 'pt', 'Felizes juntos', 'Cada momento com você é precioso.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-008', 'id', 'Bahagia bersama', 'Setiap momen bersamamu sangat berharga.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-008', 'fr', 'Heureux ensemble', 'Chaque instant avec toi est précieux.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-008', 'th', 'มีความสุขที่ได้อยู่ด้วยกัน', 'ทุกช่วงเวลากับคุณมีค่าเสมอ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-008', 'hi', 'साथ में खुश', 'आपके साथ हर पल अनमोल है।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-008', 'tw', '在一起真幸福', '和你在一起的每一刻都很珍貴。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-008', 'de', 'Glücklich zusammen', 'Jeder Moment mit dir ist kostbar.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-008', 'it', 'Felici insieme', 'Ogni momento con te è prezioso.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-008', 'ru', 'Счастливы вместе', 'Каждое мгновение с тобой драгоценно.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-008', 'tr', 'Birlikte mutlu', 'Seninle her an değerli.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-008', 'ms', 'Bahagia bersama', 'Setiap saat bersama awak amat berharga.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-008', 'fil', 'Masayang magkasama', 'Mahalaga ang bawat sandaling kasama ka.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-008', 'bn', 'একসঙ্গে সুখী', 'তোমার সঙ্গে প্রতিটি মুহূর্ত মূল্যবান।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-008', 'ar', 'سعداء معًا', 'كل لحظة معك ثمينة.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('love-008', 'background', null, '/cards/theme-love2-bench.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('love-009', 'love', '{"theme":"watercolor","palette":["#EFFAF4","#A8E6CF","#FFD3B6"],"seed":1290797}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('love-009', 'ko', '사랑합니다', '오늘도, 내일도 변함없이.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-009', 'en', 'I Love You', 'Today, tomorrow and always.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-009', 'ja', '愛しています', '今日も明日も、ずっと変わらずに。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-009', 'zh', '我爱你', '今天、明天，永远不变。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-009', 'es', 'Te amo', 'Hoy, mañana y siempre.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-009', 'vi', 'Yêu thương mãi mãi', 'Hôm nay, ngày mai và mãi mãi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-009', 'pt', 'Te amo', 'Hoje, amanhã e sempre.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-009', 'id', 'Aku cinta kamu', 'Hari ini, esok, dan selamanya.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-009', 'fr', 'Je t’aime', 'Aujourd’hui, demain et pour toujours.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-009', 'th', 'รักเธอ', 'วันนี้ พรุ่งนี้ และตลอดไป')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-009', 'hi', 'आपसे बहुत प्यार है', 'आज, कल और हमेशा।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-009', 'tw', '我愛你', '今天、明天，永遠不變。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-009', 'de', 'Ich liebe dich', 'Heute, morgen und für immer.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-009', 'it', 'Ti amo', 'Oggi, domani e per sempre.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-009', 'ru', 'Я люблю тебя', 'Сегодня, завтра и всегда.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-009', 'tr', 'Seni seviyorum', 'Bugün, yarın ve her zaman.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-009', 'ms', 'Saya cintakan awak', 'Hari ini, esok dan selamanya.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-009', 'fil', 'Mahal kita', 'Ngayon, bukas, at magpakailanman.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-009', 'bn', 'আমি তোমাকে ভালোবাসি', 'আজ, কাল এবং চিরকাল।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-009', 'ar', 'أحبك', 'اليوم وغدًا ودائمًا.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('love-009', 'background', null, '/cards/theme-love2-letter.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('love-010', 'love', '{"theme":"hearts","palette":["#FFE8EE","#FF8FAB","#E63E6D"],"seed":1298716}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('love-010', 'ko', '고마운 내 사람', '내 곁에 있어 줘서 고마워요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-010', 'en', 'My Dear One', 'Thank you for staying by my side.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-010', 'ja', '大切な人へ', 'そばにいてくれてありがとう。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-010', 'zh', '亲爱的人', '谢谢你留在我身边。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-010', 'es', 'Mi persona favorita', 'Gracias por quedarte a mi lado.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-010', 'vi', 'Người thân yêu', 'Cảm ơn vì đã ở lại bên mình.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-010', 'pt', 'Meu bem', 'Obrigado por ficar ao meu lado.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-010', 'id', 'Orang tersayang', 'Terima kasih tetap di sisiku.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-010', 'fr', 'Mon cœur', 'Merci de rester à mes côtés.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-010', 'th', 'คนสำคัญ', 'ขอบคุณที่อยู่ข้างกัน')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-010', 'hi', 'मेरे प्रिय', 'मेरे साथ बने रहने के लिए शुक्रिया।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-010', 'tw', '親愛的人', '謝謝你留在我身邊。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-010', 'de', 'Mein Liebling', 'Danke, dass du bei mir bleibst.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-010', 'it', 'Mio caro', 'Grazie per restare al mio fianco.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-010', 'ru', 'Мой родной', 'Спасибо, что ты рядом.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-010', 'tr', 'Canım', 'Yanımda kaldığın için teşekkürler.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-010', 'ms', 'Orang tersayang', 'Terima kasih kerana kekal di sisi saya.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-010', 'fil', 'Mahal kong sinta', 'Salamat sa pananatili sa tabi ko.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-010', 'bn', 'আমার প্রিয়', 'আমার পাশে থাকার জন্য ধন্যবাদ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('love-010', 'ar', 'يا عزيزي', 'شكرًا لبقائك بجانبي.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('love-010', 'background', null, '/cards/theme-love2-wisteria.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('friendship-006', 'friendship', '{"theme":"flowers","palette":["#EEE6FF","#B79CFF","#F6A6C9"],"seed":1306635}'::jsonb, '{"font":"noto-sans","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('friendship-006', 'ko', '오랜만이야', '문득 네 생각이 나서 인사 보내.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-006', 'en', 'Long Time No See', 'You crossed my mind, so I am saying hi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-006', 'ja', '久しぶり', 'ふと君のことを思い出して、あいさつを送るよ。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-006', 'zh', '好久不见', '突然想起你，来打个招呼。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-006', 'es', '¡Cuánto tiempo!', 'Me acordé de ti y quise saludarte.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-006', 'vi', 'Lâu rồi không gặp', 'Chợt nhớ đến bạn nên gửi lời chào.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-006', 'pt', 'Quanto tempo!', 'Lembrei de você e quis mandar um oi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-006', 'id', 'Lama tak jumpa', 'Tiba-tiba ingat kamu, jadi kukirim salam.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-006', 'fr', 'Ça fait longtemps !', 'J’ai pensé à toi, alors je te fais un petit coucou.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-006', 'th', 'ไม่ได้เจอกันนาน', 'นึกถึงเธอขึ้นมาเลยส่งคำทักทาย')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-006', 'hi', 'बहुत दिनों बाद', 'तुम्हारी याद आई, तो सोचा नमस्ते कह दूँ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-006', 'tw', '好久不見', '突然想起你，來打個招呼。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-006', 'de', 'Lange nicht gesehen', 'Du bist mir eingefallen, deshalb sage ich Hallo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-006', 'it', 'Quanto tempo', 'Mi sei venuto in mente, così ti saluto.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-006', 'ru', 'Давно не виделись', 'Ты пришёл мне на ум, вот и здороваюсь.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-006', 'tr', 'Uzun zamandır görüşemedik', 'Aklıma geldin, o yüzden selam veriyorum.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-006', 'ms', 'Lama tak jumpa', 'Awak terlintas di fikiran saya, jadi saya menyapa.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-006', 'fil', 'Matagal na tayong hindi nagkita', 'Pumasok ka sa isip ko, kaya nangungumusta ako.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-006', 'bn', 'অনেকদিন দেখা নেই', 'তোমার কথা মনে পড়ল, তাই হ্যালো বলছি।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-006', 'ar', 'لم نلتقِ منذ زمن', 'خطرتَ ببالي، فجئت أحييك.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('friendship-006', 'background', null, '/cards/theme-friendship2-birds.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('friendship-007', 'friendship', '{"theme":"animal","palette":["#FFF5E6","#F4B183","#8B5E3C"],"seed":1314554}'::jsonb, '{"font":"gowun","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('friendship-007', 'ko', '최고의 친구', '너는 내 인생의 선물이야.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-007', 'en', 'Best Friend', 'You are a gift in my life.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-007', 'ja', '最高の友達', '君は人生の贈り物だよ。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-007', 'zh', '最好的朋友', '你是我人生中的礼物。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-007', 'es', 'Mejor amigo', 'Eres un regalo en mi vida.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-007', 'vi', 'Bạn thân nhất', 'Bạn là món quà của cuộc đời mình.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-007', 'pt', 'Melhor amigo', 'Você é um presente na minha vida.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-007', 'id', 'Sahabat terbaik', 'Kamu adalah hadiah dalam hidupku.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-007', 'fr', 'Meilleur ami', 'Tu es un cadeau dans ma vie.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-007', 'th', 'เพื่อนที่ดีที่สุด', 'เธอคือของขวัญในชีวิต')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-007', 'hi', 'सबसे अच्छा दोस्त', 'तुम मेरी ज़िंदगी का तोहफ़ा हो।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-007', 'tw', '最好的朋友', '你是我人生中的禮物。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-007', 'de', 'Bester Freund', 'Du bist ein Geschenk in meinem Leben.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-007', 'it', 'Migliore amico', 'Sei un dono nella mia vita.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-007', 'ru', 'Лучший друг', 'Ты — подарок в моей жизни.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-007', 'tr', 'En iyi dost', 'Sen hayatımda bir hediyesin.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-007', 'ms', 'Sahabat baik', 'Awak hadiah dalam hidup saya.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-007', 'fil', 'Matalik na kaibigan', 'Isa kang regalo sa buhay ko.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-007', 'bn', 'সেরা বন্ধু', 'তুমি আমার জীবনের একটি উপহার।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-007', 'ar', 'أفضل صديق', 'أنت هدية في حياتي.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('friendship-007', 'background', null, '/cards/theme-friendship2-beach.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('friendship-008', 'friendship', '{"theme":"coffee","palette":["#FBEBD9","#D9A97A","#6E4127"],"seed":1322473}'::jsonb, '{"font":"jua","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('friendship-008', 'ko', '언제나 네 편', '무슨 일이 있어도 나는 네 편이야.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-008', 'en', 'Always on Your Side', 'Whatever happens, I am with you.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-008', 'ja', 'いつも味方だよ', '何があっても、私は君の味方。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-008', 'zh', '永远支持你', '无论发生什么，我都站在你这边。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-008', 'es', 'Siempre de tu lado', 'Pase lo que pase, cuentas conmigo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-008', 'vi', 'Luôn về phía bạn', 'Dù có chuyện gì, mình vẫn luôn ở bên bạn.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-008', 'pt', 'Sempre do seu lado', 'Aconteça o que acontecer, pode contar comigo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-008', 'id', 'Selalu di pihakmu', 'Apa pun yang terjadi, aku ada untukmu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-008', 'fr', 'Toujours de ton côté', 'Quoi qu’il arrive, je suis là.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-008', 'th', 'อยู่ข้างเธอเสมอ', 'ไม่ว่าจะเกิดอะไรขึ้น ฉันอยู่ข้างเธอ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-008', 'hi', 'हमेशा तुम्हारे साथ', 'चाहे कुछ भी हो, मैं तुम्हारे साथ हूँ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-008', 'tw', '永遠支援你', '無論發生什麼，我都站在你這邊。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-008', 'de', 'Immer an deiner Seite', 'Was auch passiert, ich bin bei dir.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-008', 'it', 'Sempre dalla tua parte', 'Qualunque cosa accada, io sono con te.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-008', 'ru', 'Всегда на твоей стороне', 'Что бы ни случилось, я с тобой.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-008', 'tr', 'Hep yanındayım', 'Ne olursa olsun, seninleyim.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-008', 'ms', 'Sentiasa di sisi awak', 'Walau apa pun berlaku, saya bersama awak.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-008', 'fil', 'Laging nasa panig mo', 'Anuman ang mangyari, kasama mo ako.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-008', 'bn', 'সবসময় তোমার পাশে', 'যা-ই ঘটুক, আমি তোমার সঙ্গে আছি।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-008', 'ar', 'دائمًا بجانبك', 'مهما حدث، أنا معك.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('friendship-008', 'background', null, '/cards/theme-friendship2-umbrellas.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('friendship-009', 'friendship', '{"theme":"watercolor","palette":["#EFFAF4","#A8E6CF","#FFD3B6"],"seed":1330392}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('friendship-009', 'ko', '친구야 힘내', '힘들 땐 언제든 연락해.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-009', 'en', 'Chin Up, Friend', 'Call me anytime you need me.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-009', 'ja', '元気出して', 'つらいときはいつでも連絡してね。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-009', 'zh', '朋友，加油', '难过的时候随时找我。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-009', 'es', 'Ánimo, amigo', 'Llámame cuando me necesites.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-009', 'vi', 'Cố lên nhé, bạn', 'Lúc nào khó khăn cứ gọi cho mình.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-009', 'pt', 'Força, amigo', 'Me liga sempre que precisar.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-009', 'id', 'Semangat, sobat', 'Hubungi aku kapan saja kamu butuh.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-009', 'fr', 'Courage, mon ami', 'Appelle-moi quand tu veux.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-009', 'th', 'สู้ๆ นะเพื่อน', 'เหนื่อยเมื่อไหร่โทรหาได้เลย')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-009', 'hi', 'हौसला रखो, दोस्त', 'जब भी ज़रूरत हो, मुझे फ़ोन करना।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-009', 'tw', '朋友，加油', '難過的時候隨時找我。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-009', 'de', 'Kopf hoch, Freund', 'Ruf mich an, wann immer du mich brauchst.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-009', 'it', 'Su con la vita, amico', 'Chiamami ogni volta che hai bisogno.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-009', 'ru', 'Не вешай нос, друг', 'Звони в любое время, когда нужна помощь.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-009', 'tr', 'Başını dik tut, dostum', 'İhtiyacın olduğunda beni ara.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-009', 'ms', 'Bertabahlah, sahabat', 'Hubungi saya bila-bila masa awak perlukan saya.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-009', 'fil', 'Ayos lang, kaibigan', 'Tawagan mo ako anumang oras na kailangan mo ako.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-009', 'bn', 'মন খারাপ কোরো না, বন্ধু', 'যখন দরকার আমাকে ফোন করো।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-009', 'ar', 'اصبر يا صديقي', 'اتصل بي في أي وقت تحتاجني.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('friendship-009', 'background', null, '/cards/theme-friendship2-hillmugs.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('friendship-010', 'friendship', '{"theme":"nature","palette":["#D7ECFF","#8FC1E8","#4E8C5E"],"seed":1338311}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('friendship-010', 'ko', '함께 웃던 날들', '우리 추억처럼 행복한 하루 보내.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-010', 'en', 'Days We Laughed', 'Have a day as happy as our memories.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-010', 'ja', '一緒に笑った日々', '私たちの思い出のように幸せな一日を。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-010', 'zh', '一起欢笑的日子', '祝你今天像我们的回忆一样快乐。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-010', 'es', 'Días de risas', 'Que tu día sea tan feliz como nuestros recuerdos.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-010', 'vi', 'Những ngày cùng cười', 'Chúc bạn một ngày vui như kỷ niệm của chúng mình.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-010', 'pt', 'Dias de risadas', 'Que seu dia seja feliz como nossas lembranças.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-010', 'id', 'Hari-hari penuh tawa', 'Semoga harimu sebahagia kenangan kita.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-010', 'fr', 'Nos fous rires', 'Une journée aussi joyeuse que nos souvenirs.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-010', 'th', 'วันที่เราหัวเราะด้วยกัน', 'ขอให้วันนี้มีความสุขเหมือนความทรงจำของเรา')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-010', 'hi', 'हँसी के वो दिन', 'हमारी यादों जैसा खुशनुमा दिन हो।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-010', 'tw', '一起歡笑的日子', '祝你今天像我們的回憶一樣快樂。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-010', 'de', 'Tage, an denen wir lachten', 'Hab einen Tag so glücklich wie unsere Erinnerungen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-010', 'it', 'Giorni di risate', 'Passa una giornata felice come i nostri ricordi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-010', 'ru', 'Дни, когда мы смеялись', 'Пусть день будет счастливым, как наши воспоминания.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-010', 'tr', 'Güldüğümüz günler', 'Anılarımız kadar mutlu bir gün geçir.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-010', 'ms', 'Hari kita ketawa', 'Semoga hari anda sebahagia kenangan kita.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-010', 'fil', 'Mga araw na tumawa tayo', 'Magkaroon ng araw na kasingsaya ng ating mga alaala.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-010', 'bn', 'আমাদের হাসির দিনগুলো', 'আমাদের স্মৃতির মতো সুখী একটি দিন কাটুক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('friendship-010', 'ar', 'أيام ضحكنا', 'ليكن يومك سعيدًا كذكرياتنا.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('friendship-010', 'background', null, '/cards/theme-friendship2-campfire.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('cheer-006', 'cheer', '{"theme":"golden","palette":["#2B2116","#E9A23B","#FFD27A"],"seed":1346230}'::jsonb, '{"font":"noto-sans","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('cheer-006', 'ko', '할 수 있어요', '한 걸음씩, 천천히 가도 괜찮아요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-006', 'en', 'You''ve Got This', 'One step at a time is perfectly fine.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-006', 'ja', 'きっとできる', '一歩ずつ、ゆっくりで大丈夫。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-006', 'zh', '你可以的', '一步一步慢慢来，没关系。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-006', 'es', 'Lo vas a lograr', 'Paso a paso está perfecto.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-006', 'vi', 'Bạn làm được mà', 'Từng bước một, chậm cũng không sao.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-006', 'pt', 'Você vai conseguir', 'Um passo de cada vez está ótimo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-006', 'id', 'Kamu bisa', 'Pelan-pelan, selangkah demi selangkah tidak apa-apa.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-006', 'fr', 'Vous allez y arriver', 'Un pas à la fois, c’est parfait.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-006', 'th', 'คุณทำได้', 'ค่อยๆ ไปทีละก้าวก็ไม่เป็นไร')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-006', 'hi', 'आप कर लेंगे', 'एक-एक क़दम चलना भी बिल्कुल ठीक है।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-006', 'tw', '你可以的', '一步一步慢慢來，沒關係。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-006', 'de', 'Du schaffst das', 'Ein Schritt nach dem anderen ist völlig in Ordnung.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-006', 'it', 'Ce la fai', 'Un passo alla volta va benissimo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-006', 'ru', 'У тебя получится', 'Шаг за шагом — это совершенно нормально.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-006', 'tr', 'Başarabilirsin', 'Adım adım ilerlemek gayet yeterli.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-006', 'ms', 'Awak boleh lakukan', 'Satu langkah demi satu langkah sudah cukup.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-006', 'fil', 'Kaya mo ''yan', 'Ayos lang ang isang hakbang sa bawat pagkakataon.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-006', 'bn', 'তুমি পারবে', 'এক পা এক পা করে এগোলেই চলবে।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-006', 'ar', 'أنت قادر', 'خطوة واحدة في كل مرة تكفي تمامًا.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('cheer-006', 'background', null, '/cards/theme-ch-sailboat.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('cheer-007', 'cheer', '{"theme":"sunrise","palette":["#FFB36B","#FFDCA8","#FF7E5F"],"seed":1354149}'::jsonb, '{"font":"gowun","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('cheer-007', 'ko', '최고예요', '지금도 충분히 잘하고 있어요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-007', 'en', 'You''re Amazing', 'You are already doing so well.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-007', 'ja', '最高です', '今でも十分よくがんばっています。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-007', 'zh', '你最棒', '你现在已经做得很好了。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-007', 'es', 'Eres increíble', 'Ya lo estás haciendo muy bien.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-007', 'vi', 'Bạn tuyệt lắm', 'Bây giờ bạn đã làm rất tốt rồi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-007', 'pt', 'Você é incrível', 'Você já está indo muito bem.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-007', 'id', 'Kamu luar biasa', 'Kamu sudah melakukannya dengan sangat baik.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-007', 'fr', 'Vous êtes formidable', 'Vous vous débrouillez déjà très bien.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-007', 'th', 'คุณเยี่ยมมาก', 'ตอนนี้ก็ทำได้ดีมากแล้ว')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-007', 'hi', 'आप कमाल हैं', 'आप पहले से ही बहुत अच्छा कर रहे हैं।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-007', 'tw', '你最棒', '你現在已經做得很好了。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-007', 'de', 'Du bist großartig', 'Du machst das schon so gut.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-007', 'it', 'Sei fantastico', 'Stai già andando così bene.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-007', 'ru', 'Ты удивителен', 'Ты уже так хорошо справляешься.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-007', 'tr', 'Harikasın', 'Şimdiden çok iyi gidiyorsun.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-007', 'ms', 'Awak hebat', 'Awak sudah melakukannya dengan baik.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-007', 'fil', 'Kahanga-hanga ka', 'Napakagaling mo na.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-007', 'bn', 'তুমি অসাধারণ', 'তুমি ইতিমধ্যেই দারুণ করছ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-007', 'ar', 'أنت مدهش', 'أنت تبلي بلاءً حسنًا بالفعل.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('cheer-007', 'background', null, '/cards/theme-ch-eagle.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('cheer-008', 'cheer', '{"theme":"clover","palette":["#F3FBEF","#8ED16F","#3B8F2F"],"seed":1362068}'::jsonb, '{"font":"jua","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('cheer-008', 'ko', '꿈을 응원해요', '당신의 꿈이 꼭 이루어지길.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-008', 'en', 'Chasing Your Dreams', 'I hope your dreams come true.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-008', 'ja', '夢を応援しています', 'あなたの夢がきっと叶いますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-008', 'zh', '为你的梦想加油', '愿你的梦想一定实现。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-008', 'es', 'Persigue tus sueños', 'Ojalá tus sueños se hagan realidad.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-008', 'vi', 'Cổ vũ ước mơ của bạn', 'Mong ước mơ của bạn nhất định thành hiện thực.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-008', 'pt', 'Atrás dos seus sonhos', 'Torço para que seus sonhos se realizem.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-008', 'id', 'Kejar impianmu', 'Semoga impianmu terwujud.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-008', 'fr', 'Suivez vos rêves', 'J’espère que vos rêves se réaliseront.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-008', 'th', 'เป็นกำลังใจให้ความฝัน', 'ขอให้ความฝันของคุณเป็นจริง')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-008', 'hi', 'सपनों की ओर', 'आपके सपने सच हों, यही दुआ है।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-008', 'tw', '為你的夢想加油', '願你的夢想一定實現。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-008', 'de', 'Deinen Träumen hinterher', 'Ich hoffe, deine Träume werden wahr.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-008', 'it', 'Alla ricerca dei tuoi sogni', 'Spero che i tuoi sogni si avverino.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-008', 'ru', 'К своей мечте', 'Надеюсь, твои мечты сбудутся.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-008', 'tr', 'Hayallerinin peşinde', 'Umarım hayallerin gerçek olur.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-008', 'ms', 'Mengejar impian anda', 'Saya harap impian anda menjadi kenyataan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-008', 'fil', 'Hinahabol ang mga pangarap mo', 'Sana''y matupad ang mga pangarap mo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-008', 'bn', 'স্বপ্নের পেছনে ছুটছ', 'আশা করি তোমার স্বপ্ন সত্যি হবে।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-008', 'ar', 'في سبيل أحلامك', 'آمل أن تتحقق أحلامك.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('cheer-008', 'background', null, '/cards/theme-ch-stairs.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('cheer-009', 'cheer', '{"theme":"golden","palette":["#FFF6DC","#F2C14E","#B8860B"],"seed":1369987}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('cheer-009', 'ko', '오늘도 힘내요', '당신의 노력은 결코 헛되지 않아요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-009', 'en', 'Keep Going Today', 'Your effort will never be wasted.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-009', 'ja', '今日もがんばって', 'あなたの努力は決して無駄になりません。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-009', 'zh', '今天也加油', '你的努力绝不会白费。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-009', 'es', 'Ánimo hoy también', 'Tu esfuerzo nunca será en vano.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-009', 'vi', 'Hôm nay cũng cố lên', 'Nỗ lực của bạn sẽ không bao giờ uổng phí.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-009', 'pt', 'Força hoje também', 'Seu esforço nunca será em vão.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-009', 'id', 'Semangat hari ini', 'Usahamu tidak akan sia-sia.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-009', 'fr', 'Courage aujourd’hui', 'Vos efforts ne seront jamais vains.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-009', 'th', 'วันนี้ก็สู้ๆ', 'ความพยายามของคุณจะไม่สูญเปล่า')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-009', 'hi', 'आज भी लगे रहिए', 'आपकी मेहनत कभी बेकार नहीं जाएगी।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-009', 'tw', '今天也加油', '你的努力絕不會白費。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-009', 'de', 'Weiter so heute', 'Deine Mühe ist nie umsonst.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-009', 'it', 'Avanti anche oggi', 'Il tuo impegno non andrà mai sprecato.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-009', 'ru', 'Не сдавайся сегодня', 'Твои усилия не пропадут даром.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-009', 'tr', 'Bugün de devam', 'Emeğin asla boşa gitmeyecek.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-009', 'ms', 'Teruskan hari ini', 'Usaha anda tidak akan sia-sia.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-009', 'fil', 'Ituloy ngayong araw', 'Hindi masasayang ang pagsisikap mo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-009', 'bn', 'আজও চালিয়ে যাও', 'তোমার প্রচেষ্টা কখনও বৃথা যাবে না।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-009', 'ar', 'واصل اليوم', 'جهدك لن يضيع أبدًا.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('cheer-009', 'background', null, '/cards/theme-ch-rainbow.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('cheer-010', 'cheer', '{"theme":"sunrise","palette":["#FFB36B","#FFDCA8","#FF7E5F"],"seed":1377906}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('cheer-010', 'ko', '시험 잘 보세요', '준비한 만큼 좋은 결과 있을 거예요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-010', 'en', 'Good Luck on Your Exam', 'Your preparation will pay off.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-010', 'ja', '試験がんばって', '準備した分だけ、きっといい結果が出ますよ。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-010', 'zh', '考试顺利', '付出多少努力，就会有多好的结果。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-010', 'es', 'Suerte en tu examen', 'Tu preparación dará frutos.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-010', 'vi', 'Thi tốt nhé', 'Bạn đã chuẩn bị kỹ, kết quả sẽ thật tốt.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-010', 'pt', 'Boa prova!', 'Sua preparação vai dar resultado.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-010', 'id', 'Semoga sukses ujiannya', 'Persiapanmu pasti membuahkan hasil.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-010', 'fr', 'Bonne chance pour l’examen', 'Votre préparation va payer.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-010', 'th', 'ขอให้สอบผ่าน', 'เตรียมตัวมาดี ผลต้องออกมาดีแน่')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-010', 'hi', 'परीक्षा के लिए शुभकामनाएँ', 'आपकी तैयारी ज़रूर रंग लाएगी।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-010', 'tw', '考試順利', '付出多少努力，就會有多好的結果。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-010', 'de', 'Viel Erfolg bei der Prüfung', 'Deine Vorbereitung wird sich auszahlen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-010', 'it', 'In bocca al lupo per l’esame', 'La tua preparazione darà i suoi frutti.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-010', 'ru', 'Удачи на экзамене', 'Твоя подготовка окупится.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-010', 'tr', 'Sınavında bol şans', 'Hazırlığın karşılığını verecek.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-010', 'ms', 'Semoga berjaya dalam peperiksaan', 'Persediaan anda akan membuahkan hasil.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-010', 'fil', 'Good luck sa exam mo', 'Sulit ang paghahanda mo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-010', 'bn', 'পরীক্ষার জন্য শুভকামনা', 'তোমার প্রস্তুতি সার্থক হবে।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('cheer-010', 'ar', 'حظًا سعيدًا في الامتحان', 'استعدادك سيؤتي ثماره.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('cheer-010', 'background', null, '/cards/theme-ch-sunfield.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('comfort-006', 'comfort', '{"theme":"watercolor","palette":["#EFFAF4","#A8E6CF","#FFD3B6"],"seed":1385825}'::jsonb, '{"font":"noto-sans","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('comfort-006', 'ko', '힘든 시간도 지나가요', '곧 맑은 날이 올 거예요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-006', 'en', 'This Too Shall Pass', 'Brighter days are coming.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-006', 'ja', 'つらい時もきっと過ぎる', 'もうすぐ晴れた日が来ますよ。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-006', 'zh', '一切都会过去', '晴朗的日子很快就会到来。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-006', 'es', 'Esto también pasará', 'Vienen días más luminosos.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-006', 'vi', 'Rồi mọi chuyện sẽ qua', 'Những ngày tươi sáng sắp đến.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-006', 'pt', 'Isso também vai passar', 'Dias mais claros estão chegando.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-006', 'id', 'Ini pun akan berlalu', 'Hari yang lebih cerah akan datang.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-006', 'fr', 'Cela aussi passera', 'Des jours plus lumineux arrivent.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-006', 'th', 'แล้วมันจะผ่านไป', 'วันที่สดใสกำลังจะมา')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-006', 'hi', 'यह समय भी बीत जाएगा', 'उजले दिन आने वाले हैं।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-006', 'tw', '一切都會過去', '晴朗的日子很快就會到來。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-006', 'de', 'Auch das geht vorbei', 'Hellere Tage kommen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-006', 'it', 'Anche questo passerà', 'Arriveranno giorni più luminosi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-006', 'ru', 'И это пройдёт', 'Скоро наступят светлые дни.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-006', 'tr', 'Bu da geçecek', 'Daha parlak günler geliyor.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-006', 'ms', 'Ini pun akan berlalu', 'Hari yang lebih cerah akan tiba.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-006', 'fil', 'Lilipas din ito', 'Darating ang mas maliwanag na mga araw.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-006', 'bn', 'এ-ও কেটে যাবে', 'উজ্জ্বলতর দিন আসছে।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-006', 'ar', 'وهذا أيضًا سيمر', 'أيام أكثر إشراقًا قادمة.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('comfort-006', 'background', null, '/cards/theme-cf-lavender.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('comfort-007', 'comfort', '{"theme":"nature","palette":["#CDEFD8","#7CC49A","#3E8E63"],"seed":1393744}'::jsonb, '{"font":"gowun","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('comfort-007', 'ko', '마음을 다해 위로해요', '깊은 슬픔에 위로를 전합니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-007', 'en', 'With Deepest Sympathy', 'Sending comfort in your time of sorrow.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-007', 'ja', '心よりお悔やみ申し上げます', '深い悲しみの中にいるあなたに、慰めを。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-007', 'zh', '深表哀悼', '在你悲伤的时刻，送上真心的安慰。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-007', 'es', 'Mi más sentido pésame', 'Te acompaño en este momento de dolor.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-007', 'vi', 'Xin chia buồn sâu sắc', 'Gửi lời an ủi trong lúc bạn đau buồn.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-007', 'pt', 'Meus sentimentos', 'Envio conforto neste momento de dor.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-007', 'id', 'Turut berduka cita', 'Kukirim penghiburan di saat dukamu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-007', 'fr', 'Sincères condoléances', 'Tout mon réconfort dans ce moment de peine.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-007', 'th', 'ขอแสดงความเสียใจ', 'ส่งกำลังใจในช่วงเวลาแห่งความเศร้า')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-007', 'hi', 'गहरी संवेदना', 'दुख की इस घड़ी में आपके साथ हैं।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-007', 'tw', '深表哀悼', '在你悲傷的時刻，送上真心的安慰。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-007', 'de', 'Mein tiefes Mitgefühl', 'Ich schicke dir Trost in deiner Trauer.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-007', 'it', 'Con profonda partecipazione', 'Ti mando conforto nel tuo dolore.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-007', 'ru', 'Глубокие соболезнования', 'Посылаю утешение в час скорби.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-007', 'tr', 'Başsağlığı dilerim', 'Üzüntülü gününde sana teselli gönderiyorum.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-007', 'ms', 'Ucapan takziah', 'Menghantar penghiburan dalam saat kesedihan anda.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-007', 'fil', 'Taos-pusong pakikiramay', 'Nagpapadala ng ginhawa sa panahon ng pighati mo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-007', 'bn', 'গভীর সমবেদনা', 'তোমার দুঃখের সময়ে সান্ত্বনা পাঠাচ্ছি।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-007', 'ar', 'خالص التعازي', 'أرسل لك العزاء في وقت حزنك.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('comfort-007', 'background', null, '/cards/theme-cf-hydrangea.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('comfort-008', 'comfort', '{"theme":"simple","palette":["#FFF8F0","#D8B48A","#8B5E3C"],"seed":1401663}'::jsonb, '{"font":"jua","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('comfort-008', 'ko', '천천히 쉬어 가요', '오늘은 마음 편히 쉬세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-008', 'en', 'Take Your Time', 'Let your heart rest today.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-008', 'ja', 'ゆっくり休んでね', '今日は心をゆったり休めてください。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-008', 'zh', '慢慢来', '今天就让心好好休息吧。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-008', 'es', 'Tómate tu tiempo', 'Deja descansar tu corazón hoy.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-008', 'vi', 'Cứ thong thả thôi', 'Hôm nay hãy để lòng mình nghỉ ngơi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-008', 'pt', 'No seu tempo', 'Deixe seu coração descansar hoje.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-008', 'id', 'Pelan-pelan saja', 'Biarkan hatimu beristirahat hari ini.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-008', 'fr', 'Prenez votre temps', 'Laissez votre cœur se reposer aujourd’hui.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-008', 'th', 'ค่อยๆ พักนะ', 'วันนี้ให้ใจได้พักบ้าง')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-008', 'hi', 'जल्दबाज़ी न करें', 'आज अपने मन को आराम दीजिए।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-008', 'tw', '慢慢來', '今天就讓心好好休息吧。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-008', 'de', 'Lass dir Zeit', 'Gönn deinem Herzen heute Ruhe.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-008', 'it', 'Prenditi il tempo che ti serve', 'Lascia riposare il tuo cuore oggi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-008', 'ru', 'Не торопись', 'Дай сегодня сердцу отдохнуть.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-008', 'tr', 'Acele etme', 'Bugün kalbini dinlendir.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-008', 'ms', 'Ambil masa anda', 'Biarkan hati anda berehat hari ini.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-008', 'fil', 'Dahan-dahan lang', 'Hayaang magpahinga ang puso mo ngayon.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-008', 'bn', 'সময় নাও', 'আজ তোমার মনকে বিশ্রাম দাও।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-008', 'ar', 'خذ وقتك', 'دع قلبك يستريح اليوم.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('comfort-008', 'background', null, '/cards/theme-cf-shore.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('comfort-009', 'comfort', '{"theme":"sea","palette":["#D8F1FF","#7FC8F8","#2E86C1"],"seed":1409582}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('comfort-009', 'ko', '당신 곁에 있어요', '필요할 때 언제든 불러 주세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-009', 'en', 'I''m Here for You', 'Call me whenever you need me.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-009', 'ja', 'そばにいるよ', '必要なときはいつでも呼んでね。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-009', 'zh', '我在你身边', '需要的时候随时叫我。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-009', 'es', 'Aquí estoy para ti', 'Llámame cuando me necesites.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-009', 'vi', 'Mình ở đây', 'Cần gì cứ gọi mình bất cứ lúc nào.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-009', 'pt', 'Estou aqui por você', 'Me chame sempre que precisar.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-009', 'id', 'Aku ada untukmu', 'Panggil aku kapan pun kamu butuh.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-009', 'fr', 'Je suis là pour vous', 'Appelez-moi dès que vous en avez besoin.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-009', 'th', 'ฉันอยู่ตรงนี้', 'ต้องการเมื่อไหร่เรียกได้เสมอ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-009', 'hi', 'मैं आपके साथ हूँ', 'जब भी ज़रूरत हो, मुझे फ़ोन कीजिए।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-009', 'tw', '我在你身邊', '需要的時候隨時叫我。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-009', 'de', 'Ich bin für dich da', 'Ruf mich an, wann immer du mich brauchst.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-009', 'it', 'Io ci sono', 'Chiamami ogni volta che hai bisogno.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-009', 'ru', 'Я рядом', 'Звони, когда понадоблюсь.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-009', 'tr', 'Yanındayım', 'İhtiyacın olduğunda beni ara.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-009', 'ms', 'Saya ada untuk awak', 'Hubungi saya bila-bila masa awak perlukan saya.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-009', 'fil', 'Nandito ako para sa iyo', 'Tawagan mo ako anumang oras na kailangan mo ako.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-009', 'bn', 'আমি তোমার পাশে আছি', 'যখন দরকার আমাকে ফোন করো।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-009', 'ar', 'أنا بجانبك', 'اتصل بي متى احتجتني.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('comfort-009', 'background', null, '/cards/theme-cf-forest.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('comfort-010', 'comfort', '{"theme":"watercolor","palette":["#FDF2E9","#F8C8A8","#A8D8EA"],"seed":1417501}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('comfort-010', 'ko', '잘하고 있어요', '스스로를 조금 더 아껴 주세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-010', 'en', 'You''re Doing Fine', 'Be a little kinder to yourself.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-010', 'ja', 'よくがんばってるよ', '自分をもう少しいたわってあげてね。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-010', 'zh', '你做得很好', '对自己好一点吧。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-010', 'es', 'Lo estás haciendo bien', 'Sé un poquito más amable contigo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-010', 'vi', 'Bạn đang làm tốt lắm', 'Hãy thương bản thân mình thêm một chút.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-010', 'pt', 'Você está indo bem', 'Seja um pouquinho mais gentil consigo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-010', 'id', 'Kamu sudah baik', 'Sayangi dirimu sedikit lebih banyak.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-010', 'fr', 'Vous faites de votre mieux', 'Soyez un peu plus doux avec vous-même.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-010', 'th', 'คุณทำได้ดีแล้ว', 'ใจดีกับตัวเองอีกสักนิดนะ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-010', 'hi', 'आप ठीक कर रहे हैं', 'अपने साथ थोड़ा और नरमी से पेश आइए।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-010', 'tw', '你做得很好', '對自己好一點吧。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-010', 'de', 'Du machst das gut', 'Sei ein bisschen freundlicher zu dir selbst.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-010', 'it', 'Stai andando bene', 'Sii un po’ più gentile con te stesso.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-010', 'ru', 'У тебя всё хорошо', 'Будь чуточку добрее к себе.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-010', 'tr', 'İyi gidiyorsun', 'Kendine biraz daha nazik ol.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-010', 'ms', 'Awak buat dengan baik', 'Berlembutlah sedikit dengan diri sendiri.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-010', 'fil', 'Ayos ka lang', 'Maging mas mabait nang kaunti sa sarili mo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-010', 'bn', 'তুমি ঠিকই আছ', 'নিজের প্রতি একটু দয়ালু হও।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('comfort-010', 'ar', 'أنت بخير', 'كن ألطف مع نفسك قليلًا.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('comfort-010', 'background', null, '/cards/theme-cf-nest.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('celebrate-006', 'celebrate', '{"theme":"cake","palette":["#FFF8E1","#FFCC80","#4FC3F7"],"seed":1425420}'::jsonb, '{"font":"noto-sans","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true,"style":"frame"}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('celebrate-006', 'ko', '졸업 축하해요', '새로운 꿈을 향한 출발을 응원해요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-006', 'en', 'Happy Graduation', 'Cheering you on toward new dreams.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-006', 'ja', '卒業おめでとう', '新しい夢への出発を応援しています。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-006', 'zh', '毕业快乐', '为你迈向新梦想的出发加油。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-006', 'es', 'Feliz graduación', 'Te animo en el camino hacia nuevos sueños.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-006', 'vi', 'Chúc mừng tốt nghiệp', 'Cổ vũ bạn trên hành trình đến ước mơ mới.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-006', 'pt', 'Feliz formatura', 'Torcendo por você rumo a novos sonhos.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-006', 'id', 'Selamat wisuda', 'Semangat menuju impian baru.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-006', 'fr', 'Félicitations pour le diplôme', 'En route vers de nouveaux rêves !')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-006', 'th', 'ยินดีด้วยที่เรียนจบ', 'เป็นกำลังใจสู่ความฝันใหม่')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-006', 'hi', 'दीक्षांत की बधाई', 'नए सपनों की ओर बढ़ने के लिए शुभकामनाएँ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-006', 'tw', '畢業快樂', '為你邁向新夢想的出發加油。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-006', 'de', 'Alles Gute zum Abschluss', 'Ich drücke dir die Daumen auf dem Weg zu neuen Träumen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-006', 'it', 'Buona laurea', 'Faccio il tifo per te verso nuovi sogni.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-006', 'ru', 'С выпускным', 'Болею за тебя на пути к новым мечтам.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-006', 'tr', 'Mezuniyetin kutlu olsun', 'Yeni hayallerine doğru seni destekliyorum.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-006', 'ms', 'Selamat bergraduat', 'Menyokong anda ke arah impian baharu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-006', 'fil', 'Maligayang pagtatapos', 'Sinusuportahan kita tungo sa mga bagong pangarap.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-006', 'bn', 'শুভ স্নাতক', 'নতুন স্বপ্নের পথে তোমার জন্য শুভকামনা।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-006', 'ar', 'مبروك التخرج', 'أشجعك نحو أحلام جديدة.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('celebrate-006', 'background', null, '/cards/theme-celebrate2-laurel.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('celebrate-007', 'celebrate', '{"theme":"golden","palette":["#FFF6DC","#F2C14E","#B8860B"],"seed":1433339}'::jsonb, '{"font":"gowun","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true,"style":"frame"}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('celebrate-007', 'ko', '승진 축하드립니다', '그동안의 노력이 인정받았네요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-007', 'en', 'Congrats on Your Promotion', 'Your hard work has been recognized.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-007', 'ja', 'ご昇進おめでとうございます', 'これまでの努力が認められましたね。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-007', 'zh', '恭喜升职', '你的努力得到了认可。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-007', 'es', 'Felicidades por el ascenso', 'Tu esfuerzo ha sido reconocido.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-007', 'vi', 'Chúc mừng thăng chức', 'Nỗ lực của bạn đã được ghi nhận.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-007', 'pt', 'Parabéns pela promoção', 'Seu esforço foi reconhecido.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-007', 'id', 'Selamat atas promosinya', 'Kerja kerasmu sudah diakui.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-007', 'fr', 'Bravo pour la promotion', 'Votre travail a été reconnu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-007', 'th', 'ยินดีด้วยที่ได้เลื่อนตำแหน่ง', 'ความทุ่มเทของคุณได้รับการยอมรับแล้ว')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-007', 'hi', 'पदोन्नति की बधाई', 'आपकी मेहनत को पहचान मिली है।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-007', 'tw', '恭喜升職', '你的努力得到了認可。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-007', 'de', 'Glückwunsch zur Beförderung', 'Deine harte Arbeit wurde anerkannt.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-007', 'it', 'Complimenti per la promozione', 'Il tuo duro lavoro è stato riconosciuto.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-007', 'ru', 'Поздравляю с повышением', 'Ваш труд оценили.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-007', 'tr', 'Terfiin için tebrikler', 'Emeğin takdir edildi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-007', 'ms', 'Tahniah atas kenaikan pangkat', 'Kerja keras anda telah diiktiraf.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-007', 'fil', 'Congrats sa promotion mo', 'Kinilala ang sipag mo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-007', 'bn', 'পদোন্নতির জন্য অভিনন্দন', 'তোমার কঠোর পরিশ্রম স্বীকৃতি পেয়েছে।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-007', 'ar', 'مبروك الترقية', 'جهدك الشاق نال التقدير.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('celebrate-007', 'background', null, '/cards/theme-celebrate2-trophy.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('celebrate-008', 'celebrate', '{"theme":"flowers","palette":["#FFF1D6","#FFC857","#F28C8C"],"seed":1441258}'::jsonb, '{"font":"jua","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true,"style":"frame"}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('celebrate-008', 'ko', '출산 축하해요', '귀한 아기의 탄생을 진심으로 축하합니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-008', 'en', 'Welcome, Little One', 'Congratulations on your precious baby.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-008', 'ja', 'ご出産おめでとう', '大切な赤ちゃんの誕生を心からお祝いします。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-008', 'zh', '恭喜喜得贵子', '衷心祝贺宝宝平安降生。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-008', 'es', 'Bienvenido, bebé', 'Felicidades por la llegada de su precioso bebé.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-008', 'vi', 'Chào mừng em bé', 'Chúc mừng gia đình đón thiên thần nhỏ.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-008', 'pt', 'Bem-vindo, bebê', 'Parabéns pela chegada do seu bebê.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-008', 'id', 'Selamat datang, si kecil', 'Selamat atas kelahiran bayi tercinta.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-008', 'fr', 'Bienvenue, petit bébé', 'Félicitations pour la naissance de votre bébé.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-008', 'th', 'ยินดีต้อนรับเจ้าตัวน้อย', 'ยินดีด้วยกับสมาชิกใหม่ของครอบครัว')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-008', 'hi', 'नन्हे मेहमान का स्वागत', 'आपके प्यारे शिशु के लिए बधाई।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-008', 'tw', '恭喜喜得貴子', '衷心祝賀寶寶平安降生。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-008', 'de', 'Willkommen, Kleine/r', 'Herzlichen Glückwunsch zu eurem kostbaren Baby.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-008', 'it', 'Benvenuto, piccolo', 'Congratulazioni per il tuo prezioso bambino.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-008', 'ru', 'Добро пожаловать, малыш', 'Поздравляю с вашим драгоценным малышом.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-008', 'tr', 'Hoş geldin, minik', 'Değerli bebeğiniz için tebrikler.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-008', 'ms', 'Selamat datang, si kecil', 'Tahniah atas bayi anda yang berharga.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-008', 'fil', 'Maligayang pagdating, munting anghel', 'Congratulations sa mahalaga mong sanggol.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-008', 'bn', 'স্বাগতম, ছোট্ট সোনা', 'তোমাদের মূল্যবান শিশুর জন্য অভিনন্দন।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-008', 'ar', 'أهلًا بك أيها الصغير', 'تهانينا بمولودكم الغالي.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('celebrate-008', 'background', null, '/cards/theme-celebrate2-gifts.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('celebrate-009', 'celebrate', '{"theme":"hearts","palette":["#FFE8EE","#FF8FAB","#E63E6D"],"seed":1449177}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true,"style":"frame"}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('celebrate-009', 'ko', '개업 축하합니다', '번창하고 날로 발전하시길 바랍니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-009', 'en', 'Congrats on Your Opening', 'Wishing you great success and growth.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-009', 'ja', '開業おめでとうございます', 'ますますのご繁栄をお祈りします。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-009', 'zh', '开业大吉', '祝生意兴隆，蒸蒸日上。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-009', 'es', 'Felicidades por la apertura', 'Les deseo mucho éxito y crecimiento.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-009', 'vi', 'Chúc mừng khai trương', 'Chúc làm ăn phát đạt, ngày càng thịnh vượng.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-009', 'pt', 'Parabéns pela inauguração', 'Desejo muito sucesso e crescimento.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-009', 'id', 'Selamat atas pembukaannya', 'Semoga sukses dan makin berkembang.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-009', 'fr', 'Félicitations pour l’ouverture', 'Je vous souhaite beaucoup de succès.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-009', 'th', 'ยินดีด้วยกับการเปิดร้าน', 'ขอให้ค้าขายรุ่งเรือง')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-009', 'hi', 'नए व्यवसाय की बधाई', 'आपको खूब सफलता और तरक़्क़ी मिले।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-009', 'tw', '開業大吉', '祝生意興隆，蒸蒸日上。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-009', 'de', 'Glückwunsch zur Eröffnung', 'Ich wünsche dir großen Erfolg und Wachstum.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-009', 'it', 'Complimenti per l’inaugurazione', 'Ti auguro grande successo e crescita.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-009', 'ru', 'Поздравляю с открытием', 'Желаю большого успеха и роста.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-009', 'tr', 'Açılışın için tebrikler', 'Sana büyük başarı ve büyüme diliyorum.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-009', 'ms', 'Tahniah atas pembukaan', 'Semoga berjaya dan berkembang maju.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-009', 'fil', 'Congrats sa pagbubukas mo', 'Nais ko ang malaking tagumpay at paglago.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-009', 'bn', 'উদ্বোধনের জন্য অভিনন্দন', 'তোমার বড় সাফল্য ও প্রসার কামনা করি।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-009', 'ar', 'مبروك الافتتاح', 'أتمنى لك نجاحًا كبيرًا ونموًا.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('celebrate-009', 'background', null, '/cards/theme-celebrate2-gardenlights.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('celebrate-010', 'celebrate', '{"theme":"golden","palette":["#2B2116","#E9A23B","#FFD27A"],"seed":1457096}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true,"style":"frame"}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('celebrate-010', 'ko', '입학 축하해요', '즐겁고 신나는 학교생활 되길.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-010', 'en', 'Congrats on Starting School', 'Have a fun and exciting school life.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-010', 'ja', '入学おめでとう', '楽しくわくわくする学校生活を。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-010', 'zh', '恭喜入学', '祝你校园生活快乐又精彩。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-010', 'es', '¡A la escuela!', 'Que tengas una vida escolar divertida y emocionante.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-010', 'vi', 'Chúc mừng nhập học', 'Chúc con có những ngày đi học vui vẻ.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-010', 'pt', 'Parabéns pelo início das aulas', 'Tenha uma vida escolar divertida e animada.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-010', 'id', 'Selamat masuk sekolah', 'Semoga sekolahnya menyenangkan dan seru.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-010', 'fr', 'Bonne rentrée', 'Une année scolaire joyeuse et passionnante.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-010', 'th', 'ยินดีด้วยที่ได้เข้าเรียน', 'ขอให้สนุกกับการเรียนนะ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-010', 'hi', 'स्कूल शुरू होने की बधाई', 'स्कूल का समय मज़ेदार और रोमांचक हो।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-010', 'tw', '恭喜入學', '祝你校園生活快樂又精彩。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-010', 'de', 'Glückwunsch zum Schulstart', 'Hab ein schönes und aufregendes Schulleben.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-010', 'it', 'Complimenti per l’inizio della scuola', 'Passa una vita scolastica divertente ed entusiasmante.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-010', 'ru', 'Поздравляю с началом учёбы', 'Пусть школьная жизнь будет весёлой и интересной.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-010', 'tr', 'Okula başlaman kutlu olsun', 'Eğlenceli ve heyecanlı bir okul hayatı geçir.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-010', 'ms', 'Tahniah memulakan persekolahan', 'Semoga kehidupan sekolah anda seronok dan menyeronokkan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-010', 'fil', 'Congrats sa pagpasok sa eskuwela', 'Magkaroon ng masaya at kapana-panabik na buhay-eskuwela.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-010', 'bn', 'স্কুল শুরুর জন্য অভিনন্দন', 'মজার ও উত্তেজনাপূর্ণ স্কুলজীবন কাটুক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('celebrate-010', 'ar', 'مبروك بدء الدراسة', 'ليكن عيشك المدرسي ممتعًا ومثيرًا.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('celebrate-010', 'background', null, '/cards/theme-celebrate2-balloons.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('good-night-006', 'good-night', '{"theme":"night","palette":["#1B1035","#3E2A78","#FFD27A"],"seed":1465015}'::jsonb, '{"font":"noto-sans","titleSize":84,"bodySize":50,"color":"#FFFFFF","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('good-night-006', 'ko', '달콤한 꿈 꾸세요', '오늘 밤 행복한 꿈만 꾸시길.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-006', 'en', 'Sweet Dreams', 'May only happy dreams visit you tonight.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-006', 'ja', '甘い夢を', '今夜は幸せな夢だけを見られますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-006', 'zh', '甜蜜的梦', '愿今晚只有幸福的梦。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-006', 'es', 'Dulces sueños', 'Que esta noche solo tengas sueños felices.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-006', 'vi', 'Giấc mơ ngọt ngào', 'Mong đêm nay chỉ có những giấc mơ hạnh phúc.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-006', 'pt', 'Doces sonhos', 'Que esta noite você tenha só sonhos felizes.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-006', 'id', 'Mimpi manis', 'Semoga malam ini hanya ada mimpi bahagia.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-006', 'fr', 'Fais de beaux rêves', 'Que cette nuit ne t’apporte que des rêves heureux.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-006', 'th', 'ฝันหวาน', 'ขอให้คืนนี้มีแต่ฝันดี')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-006', 'hi', 'मीठे सपने', 'आज रात सिर्फ़ खुशी भरे सपने आएँ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-006', 'tw', '甜蜜的夢', '願今晚只有幸福的夢。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-006', 'de', 'Süße Träume', 'Heute Nacht sollen dich nur glückliche Träume besuchen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-006', 'it', 'Sogni d’oro', 'Che stanotte ti visitino solo sogni felici.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-006', 'ru', 'Сладких снов', 'Пусть этой ночью вас навестят только счастливые сны.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-006', 'tr', 'Tatlı rüyalar', 'Bu gece sana yalnızca mutlu rüyalar gelsin.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-006', 'ms', 'Mimpi indah', 'Semoga hanya mimpi bahagia menemui anda malam ini.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-006', 'fil', 'Sweet dreams', 'Nawa''y puro masasayang panaginip lang ang dumalaw sa iyo ngayong gabi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-006', 'bn', 'মিষ্টি স্বপ্ন', 'আজ রাতে শুধু সুখের স্বপ্নই তোমার কাছে আসুক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-006', 'ar', 'أحلام سعيدة', 'لتزرك الأحلام السعيدة فقط الليلة.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('good-night-006', 'background', null, '/cards/theme-gn2-sleepcat.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('good-night-007', 'good-night', '{"theme":"night","palette":["#0F1E3D","#24407A","#F7E27E"],"seed":1472934}'::jsonb, '{"font":"gowun","titleSize":84,"bodySize":50,"color":"#FFFFFF","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('good-night-007', 'ko', '고요한 밤', '마음까지 편안한 밤 되세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-007', 'en', 'A Quiet Night', 'Have a night of peace and calm.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-007', 'ja', '静かな夜', '心まで安らぐ夜を。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-007', 'zh', '宁静的夜', '祝你度过一个平静安详的夜晚。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-007', 'es', 'Una noche serena', 'Que tengas una noche de paz y calma.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-007', 'vi', 'Đêm tĩnh lặng', 'Chúc một đêm bình yên, thư thái.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-007', 'pt', 'Uma noite serena', 'Tenha uma noite de paz e calma.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-007', 'id', 'Malam yang tenang', 'Semoga malammu damai dan tenang.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-007', 'fr', 'Une nuit calme', 'Une nuit de paix et de sérénité.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-007', 'th', 'คืนที่เงียบสงบ', 'ขอให้คืนนี้สงบและผ่อนคลาย')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-007', 'hi', 'शांत रात', 'आपकी रात शांति और सुकून से भरी हो।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-007', 'tw', '寧靜的夜', '祝你度過一個平靜安詳的夜晚。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-007', 'de', 'Eine ruhige Nacht', 'Hab eine Nacht voller Frieden und Ruhe.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-007', 'it', 'Una notte tranquilla', 'Passa una notte di pace e calma.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-007', 'ru', 'Тихая ночь', 'Пусть ночь будет полна мира и покоя.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-007', 'tr', 'Sakin bir gece', 'Huzurlu ve sakin bir gece geçir.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-007', 'ms', 'Malam yang sunyi', 'Semoga malam anda penuh kedamaian dan ketenangan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-007', 'fil', 'Isang tahimik na gabi', 'Magkaroon ng gabing puno ng kapayapaan at katahimikan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-007', 'bn', 'নিস্তব্ধ রাত', 'শান্তি ও প্রশান্তির একটি রাত কাটুক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-007', 'ar', 'ليلة هادئة', 'ليكن ليلك مليئًا بالسلام والسكينة.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('good-night-007', 'background', null, '/cards/theme-gn2-lantern.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('good-night-008', 'good-night', '{"theme":"night","palette":["#1B1035","#3E2A78","#FFD27A"],"seed":1480853}'::jsonb, '{"font":"jua","titleSize":84,"bodySize":50,"color":"#FFFFFF","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('good-night-008', 'ko', '오늘도 수고했어요', '푹 자고 내일 웃으며 만나요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-008', 'en', 'You Did Well Today', 'Sleep tight and see you with a smile.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-008', 'ja', '今日もお疲れさま', 'ぐっすり眠って、明日笑顔で会おうね。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-008', 'zh', '今天辛苦了', '好好睡一觉，明天笑着见。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-008', 'es', 'Hoy lo hiciste bien', 'Duerme bien y nos vemos con una sonrisa.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-008', 'vi', 'Hôm nay vất vả rồi', 'Ngủ ngon và mai gặp lại với nụ cười nhé.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-008', 'pt', 'Você foi bem hoje', 'Durma bem e até amanhã com um sorriso.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-008', 'id', 'Hari ini kamu hebat', 'Tidur nyenyak dan sampai jumpa besok dengan senyum.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-008', 'fr', 'Bravo pour aujourd’hui', 'Dors bien, et à demain avec le sourire.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-008', 'th', 'วันนี้เก่งมาก', 'หลับฝันดีแล้วพรุ่งนี้เจอกันพร้อมรอยยิ้ม')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-008', 'hi', 'आज अच्छा किया', 'चैन से सोइए, कल मुस्कान के साथ मिलते हैं।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-008', 'tw', '今天辛苦了', '好好睡一覺，明天笑著見。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-008', 'de', 'Du hast es heute gut gemacht', 'Schlaf gut, bis wir uns lächelnd wiedersehen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-008', 'it', 'Hai fatto bene oggi', 'Dormi bene, ci vediamo con un sorriso.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-008', 'ru', 'Ты сегодня молодец', 'Спи крепко — увидимся с улыбкой.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-008', 'tr', 'Bugün iyi iş çıkardın', 'İyi uyu, gülümseyerek görüşürüz.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-008', 'ms', 'Anda hebat hari ini', 'Tidur lena dan berjumpa dengan senyuman.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-008', 'fil', 'Magaling ka ngayong araw', 'Matulog nang mahimbing at magkita tayong may ngiti.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-008', 'bn', 'আজ তুমি ভালো করেছ', 'নিশ্চিন্তে ঘুমাও, হাসিমুখে দেখা হবে।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-008', 'ar', 'أحسنت اليوم', 'نم قرير العين ونلتقي بابتسامة.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('good-night-008', 'background', null, '/cards/theme-gn2-aurora.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('good-night-009', 'good-night', '{"theme":"snow","palette":["#EAF4FF","#B8D8F8","#2C5F8A"],"seed":1488772}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('good-night-009', 'ko', '별이 빛나는 밤', '별빛처럼 반짝이는 꿈 꾸세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-009', 'en', 'A Starry Night', 'Dream dreams that sparkle like stars.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-009', 'ja', '星の輝く夜', '星のようにきらめく夢を見てね。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-009', 'zh', '星光闪耀的夜', '做一个像星星一样闪亮的梦。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-009', 'es', 'Noche estrellada', 'Que sueñes sueños que brillen como estrellas.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-009', 'vi', 'Đêm đầy sao', 'Chúc bạn mơ những giấc mơ lấp lánh như sao.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-009', 'pt', 'Noite estrelada', 'Sonhe sonhos que brilham como estrelas.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-009', 'id', 'Malam berbintang', 'Semoga mimpimu berkilau seperti bintang.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-009', 'fr', 'Nuit étoilée', 'Des rêves qui brillent comme les étoiles.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-009', 'th', 'คืนที่ดาวพราว', 'ฝันดีระยิบระยับเหมือนดวงดาว')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-009', 'hi', 'तारों भरी रात', 'तारों जैसे चमकते सपने देखें।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-009', 'tw', '星光閃耀的夜', '做一個像星星一樣閃亮的夢。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-009', 'de', 'Eine Sternennacht', 'Träum Träume, die wie Sterne funkeln.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-009', 'it', 'Una notte stellata', 'Fai sogni che brillano come stelle.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-009', 'ru', 'Звёздная ночь', 'Пусть вам снятся сны, сверкающие как звёзды.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-009', 'tr', 'Yıldızlı bir gece', 'Yıldızlar gibi parıldayan rüyalar gör.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-009', 'ms', 'Malam berbintang', 'Bermimpilah mimpi yang berkilau seperti bintang.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-009', 'fil', 'Isang gabing maraming bituin', 'Mangarap ng mga pangarap na kumikinang tulad ng mga bituin.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-009', 'bn', 'তারাভরা রাত', 'তারার মতো ঝলমলে স্বপ্ন দেখো।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-009', 'ar', 'ليلة مرصعة بالنجوم', 'احلم أحلامًا تتلألأ كالنجوم.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('good-night-009', 'background', null, '/cards/theme-gn2-owl.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('good-night-010', 'good-night', '{"theme":"night","palette":["#1B1035","#3E2A78","#FFD27A"],"seed":1496691}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#FFFFFF","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('good-night-010', 'ko', '굿나잇', '따뜻하고 포근한 밤 보내세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-010', 'en', 'Good Night', 'Have a warm and cozy night.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-010', 'ja', 'グッドナイト', '温かく心地よい夜を。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-010', 'zh', '晚安', '祝你度过一个温暖舒适的夜晚。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-010', 'es', 'Buenas noches', 'Que pases una noche cálida y acogedora.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-010', 'vi', 'Chúc ngủ ngon', 'Chúc một đêm ấm áp và dễ chịu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-010', 'pt', 'Boa noite', 'Tenha uma noite quentinha e aconchegante.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-010', 'id', 'Selamat malam', 'Semoga malammu hangat dan nyaman.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-010', 'fr', 'Bonne nuit', 'Une nuit chaude et douillette.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-010', 'th', 'ราตรีสวัสดิ์', 'ขอให้คืนนี้อบอุ่นและสบาย')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-010', 'hi', 'शुभ रात्रि', 'आपकी रात गरम और सुकून भरी हो।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-010', 'tw', '晚安', '祝你度過一個溫暖舒適的夜晚。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-010', 'de', 'Gute Nacht', 'Hab eine warme und gemütliche Nacht.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-010', 'it', 'Buonanotte', 'Passa una notte calda e accogliente.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-010', 'ru', 'Доброй ночи', 'Пусть ночь будет тёплой и уютной.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-010', 'tr', 'İyi geceler', 'Sıcak ve rahat bir gece geçir.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-010', 'ms', 'Selamat malam', 'Semoga malam anda hangat dan selesa.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-010', 'fil', 'Magandang gabi', 'Magkaroon ng mainit at maaliwalas na gabi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-010', 'bn', 'শুভ রাত্রি', 'উষ্ণ ও আরামদায়ক একটি রাত কাটুক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-night-010', 'ar', 'تصبح على خير', 'ليكن ليلك دافئًا ومريحًا.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('good-night-010', 'background', null, '/cards/theme-gn2-milkyway.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('get-well-001', 'get-well', '{"theme":"nature","palette":["#CDEFD8","#7CC49A","#3E8E63"],"seed":1504610}'::jsonb, '{"font":"noto-sans","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, true, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('get-well-001', 'ko', '쾌차하세요', '하루빨리 건강을 되찾으시길 바랍니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-001', 'en', 'Get Well Soon', 'Hoping you feel better very soon.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-001', 'ja', '早く良くなりますように', '一日も早いご回復をお祈りしています。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-001', 'zh', '早日康复', '希望你尽快恢复健康。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-001', 'es', 'Que te mejores pronto', 'Espero que te recuperes muy pronto.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-001', 'vi', 'Mau khỏe nhé', 'Mong bạn sớm bình phục.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-001', 'pt', 'Melhoras', 'Espero que você se recupere logo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-001', 'id', 'Semoga lekas sembuh', 'Semoga kamu cepat pulih.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-001', 'fr', 'Bon rétablissement', 'J’espère que vous irez mieux très vite.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-001', 'th', 'ขอให้หายไวๆ', 'ขอให้กลับมาแข็งแรงโดยเร็ว')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-001', 'hi', 'जल्दी ठीक हो जाइए', 'आप बहुत जल्द बेहतर महसूस करें।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-001', 'tw', '早日康復', '希望你儘快恢復健康。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-001', 'de', 'Gute Besserung', 'Ich hoffe, es geht dir sehr bald besser.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-001', 'it', 'Buona guarigione', 'Spero che ti rimetta presto.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-001', 'ru', 'Выздоравливайте скорее', 'Надеюсь, вам станет лучше совсем скоро.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-001', 'tr', 'Geçmiş olsun', 'Umarım çok yakında kendini daha iyi hissedersin.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-001', 'ms', 'Semoga cepat sembuh', 'Saya harap anda segera pulih.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-001', 'fil', 'Magpagaling ka na', 'Sana''y gumaling ka na sa lalong madaling panahon.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-001', 'bn', 'দ্রুত সুস্থ হয়ে ওঠো', 'আশা করি খুব শিগগিরই ভালো বোধ করবে।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-001', 'ar', 'شفاء عاجل', 'آمل أن تشعر بتحسن قريبًا جدًا.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('get-well-001', 'background', null, '/cards/theme-getwell-window.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('get-well-002', 'get-well', '{"theme":"leaves","palette":["#EAF7E5","#8BC34A","#4C8C2B"],"seed":1512529}'::jsonb, '{"font":"gowun","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, true, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('get-well-002', 'ko', '빨리 나으세요', '푹 쉬시고 기운 내세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-002', 'en', 'Feel Better Soon', 'Rest well and regain your strength.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-002', 'ja', '早く治ってね', 'ゆっくり休んで、元気を取り戻してね。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-002', 'zh', '快点好起来', '好好休息，早日恢复元气。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-002', 'es', 'Mejórate pronto', 'Descansa mucho y recupera tus fuerzas.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-002', 'vi', 'Mau lành bệnh nhé', 'Nghỉ ngơi thật nhiều để lấy lại sức nhé.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-002', 'pt', 'Fique bom logo', 'Descanse bastante e recupere as forças.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-002', 'id', 'Cepat sembuh ya', 'Istirahat yang cukup dan pulihkan tenagamu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-002', 'fr', 'Remets-toi vite', 'Repose-toi bien et reprends des forces.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-002', 'th', 'หายไวๆ นะ', 'พักผ่อนให้มากและเรียกพลังกลับมา')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-002', 'hi', 'जल्द स्वस्थ हों', 'अच्छे से आराम करें और ताक़त वापस पाएँ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-002', 'tw', '快點好起來', '好好休息，早日恢復元氣。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-002', 'de', 'Werde bald gesund', 'Ruh dich aus und gewinne deine Kräfte zurück.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-002', 'it', 'Rimettiti presto', 'Riposa bene e recupera le forze.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-002', 'ru', 'Поправляйтесь', 'Хорошо отдыхайте и набирайтесь сил.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-002', 'tr', 'Çabuk iyileş', 'İyi dinlen ve gücünü geri kazan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-002', 'ms', 'Cepat sembuh', 'Berehat dengan baik dan pulihkan tenaga anda.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-002', 'fil', 'Gumaling ka agad', 'Magpahinga nang mabuti at bawiin ang lakas mo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-002', 'bn', 'শিগগির সুস্থ হও', 'ভালো করে বিশ্রাম নাও আর শক্তি ফিরে পাও।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-002', 'ar', 'تحسن سريعًا', 'استرح جيدًا واستعد قوتك.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('get-well-002', 'background', null, '/cards/theme-getwell-garden.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('get-well-003', 'get-well', '{"theme":"watercolor","palette":["#EFFAF4","#A8E6CF","#FFD3B6"],"seed":1520448}'::jsonb, '{"font":"jua","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('get-well-003', 'ko', '회복을 기원해요', '건강한 모습으로 곧 만나요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-003', 'en', 'Wishing You a Speedy Recovery', 'See you healthy again soon.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-003', 'ja', 'ご回復をお祈りします', '元気な姿でまた会いましょう。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-003', 'zh', '祝你康复', '期待很快再见到健康的你。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-003', 'es', 'Pronta recuperación', 'Espero verte sano muy pronto.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-003', 'vi', 'Chúc sớm bình phục', 'Mong sớm gặp lại bạn khỏe mạnh.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-003', 'pt', 'Pronta recuperação', 'Até logo, já com saúde.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-003', 'id', 'Semoga cepat pulih', 'Sampai jumpa lagi dalam keadaan sehat.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-003', 'fr', 'Prompt rétablissement', 'À très bientôt, en pleine forme.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-003', 'th', 'ขอให้หายป่วยเร็วๆ', 'แล้วเจอกันตอนแข็งแรงนะ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-003', 'hi', 'शीघ्र स्वस्थ होने की कामना', 'जल्द ही आपको फिर से स्वस्थ देखेंगे।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-003', 'tw', '祝你康復', '期待很快再見到健康的你。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-003', 'de', 'Schnelle Genesung', 'Bis bald, wieder gesund!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-003', 'it', 'Ti auguro una pronta guarigione', 'A presto, di nuovo in salute.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-003', 'ru', 'Скорейшего выздоровления', 'До скорой встречи здоровыми.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-003', 'tr', 'Acil şifalar', 'Yakında yine sağlıklı görüşürüz.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-003', 'ms', 'Semoga cepat pulih', 'Jumpa lagi dalam keadaan sihat.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-003', 'fil', 'Mabilis na paggaling', 'Kita tayo ulit na malusog ka na.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-003', 'bn', 'দ্রুত আরোগ্য কামনা', 'শিগগিরই আবার সুস্থ অবস্থায় দেখা হবে।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-003', 'ar', 'أتمنى لك الشفاء العاجل', 'أراك معافى قريبًا.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('get-well-003', 'background', null, '/cards/theme-get-well2-tulipstea.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('get-well-004', 'get-well', '{"theme":"sunrise","palette":["#FFB36B","#FFDCA8","#FF7E5F"],"seed":1528367}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('get-well-004', 'ko', '힘내세요', '당신의 회복을 위해 기도합니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-004', 'en', 'Stay Strong', 'Praying for your recovery.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-004', 'ja', 'がんばってね', 'あなたの回復を祈っています。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-004', 'zh', '加油', '我在为你的康复祈祷。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-004', 'es', 'Mucha fuerza', 'Rezo por tu recuperación.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-004', 'vi', 'Cố lên nhé', 'Mình cầu mong bạn mau khỏe lại.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-004', 'pt', 'Força', 'Estou rezando pela sua recuperação.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-004', 'id', 'Tetap semangat', 'Aku mendoakan kesembuhanmu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-004', 'fr', 'Courage', 'Je prie pour votre guérison.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-004', 'th', 'สู้ๆ นะ', 'อธิษฐานให้คุณหายดีเร็วๆ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-004', 'hi', 'हिम्मत रखें', 'आपके स्वस्थ होने की प्रार्थना कर रहे हैं।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-004', 'tw', '加油', '我在為你的康復祈禱。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-004', 'de', 'Bleib stark', 'Ich bete für deine Genesung.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-004', 'it', 'Stai forte', 'Prego per la tua guarigione.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-004', 'ru', 'Держитесь', 'Молюсь о вашем выздоровлении.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-004', 'tr', 'Güçlü kal', 'İyileşmen için dua ediyorum.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-004', 'ms', 'Kekal kuat', 'Mendoakan kesembuhan anda.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-004', 'fil', 'Magpakatatag ka', 'Nananalangin ako para sa paggaling mo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-004', 'bn', 'শক্ত থাকো', 'তোমার সুস্থতার জন্য প্রার্থনা করছি।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-004', 'ar', 'ابقَ قويًا', 'أدعو لك بالشفاء.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('get-well-004', 'background', null, '/cards/theme-get-well2-daisy.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('get-well-005', 'get-well', '{"theme":"simple","palette":["#FFFCF5","#E9A23B","#B9761A"],"seed":1536286}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('get-well-005', 'ko', '건강하게 돌아와요', '모두가 당신을 기다리고 있어요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-005', 'en', 'Come Back Healthy', 'Everyone is waiting for you.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-005', 'ja', '元気に戻ってきてね', 'みんながあなたを待っています。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-005', 'zh', '健康归来', '大家都在等着你。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-005', 'es', 'Vuelve con salud', 'Todos te estamos esperando.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-005', 'vi', 'Khỏe mạnh trở lại nhé', 'Mọi người đều đang chờ bạn.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-005', 'pt', 'Volte com saúde', 'Todos estão esperando por você.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-005', 'id', 'Kembali sehat ya', 'Semua orang menunggumu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-005', 'fr', 'Reviens en forme', 'Tout le monde t’attend.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-005', 'th', 'กลับมาแข็งแรงนะ', 'ทุกคนรอคุณอยู่')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-005', 'hi', 'स्वस्थ होकर लौटिए', 'सब आपका इंतज़ार कर रहे हैं।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-005', 'tw', '健康歸來', '大家都在等著你。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-005', 'de', 'Komm gesund zurück', 'Alle warten auf dich.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-005', 'it', 'Torna in salute', 'Tutti ti aspettano.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-005', 'ru', 'Возвращайтесь здоровыми', 'Все вас ждут.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-005', 'tr', 'Sağlıkla dön', 'Herkes seni bekliyor.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-005', 'ms', 'Kembalilah dengan sihat', 'Semua orang menanti anda.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-005', 'fil', 'Bumalik kang malusog', 'Hinihintay ka ng lahat.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-005', 'bn', 'সুস্থ হয়ে ফিরে এসো', 'সবাই তোমার অপেক্ষায়।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('get-well-005', 'ar', 'عُد معافى', 'الجميع في انتظارك.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('get-well-005', 'background', null, '/cards/theme-get-well2-herbs.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('family-001', 'family', '{"theme":"flowers","palette":["#FFE4EC","#F7A8C0","#E85D8A"],"seed":1544205}'::jsonb, '{"font":"noto-sans","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, true, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('family-001', 'ko', '사랑하는 엄마께', '낳아 주시고 길러 주셔서 감사합니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-001', 'en', 'To My Dear Mom', 'Thank you for everything you have given me.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-001', 'ja', '大好きなお母さんへ', '育ててくれて、本当にありがとう。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-001', 'zh', '致亲爱的妈妈', '谢谢您给予我的一切。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-001', 'es', 'Para mi querida mamá', 'Gracias por todo lo que me has dado.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-001', 'vi', 'Gửi mẹ yêu', 'Cảm ơn mẹ vì tất cả những gì mẹ đã dành cho con.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-001', 'pt', 'Para minha querida mãe', 'Obrigado por tudo o que você me deu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-001', 'id', 'Untuk ibuku tersayang', 'Terima kasih atas semua yang Ibu berikan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-001', 'fr', 'À ma chère maman', 'Merci pour tout ce que tu m’as donné.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-001', 'th', 'ถึงแม่ที่รัก', 'ขอบคุณสำหรับทุกสิ่งที่แม่มอบให้')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-001', 'hi', 'प्यारी माँ के लिए', 'आपने जो कुछ दिया, उसके लिए धन्यवाद।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-001', 'tw', '致親愛的媽媽', '謝謝您給予我的一切。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-001', 'de', 'Für meine liebe Mama', 'Danke für alles, was du mir gegeben hast.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-001', 'it', 'Alla mia cara mamma', 'Grazie per tutto quello che mi hai dato.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-001', 'ru', 'Моей дорогой маме', 'Спасибо за всё, что ты мне дала.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-001', 'tr', 'Sevgili anneme', 'Bana verdiğin her şey için teşekkürler.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-001', 'ms', 'Untuk ibu tersayang', 'Terima kasih untuk segala yang ibu berikan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-001', 'fil', 'Para sa mahal kong Nanay', 'Salamat sa lahat ng ibinigay mo sa akin.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-001', 'bn', 'প্রিয় মাকে', 'আমাকে যা কিছু দিয়েছ তার জন্য ধন্যবাদ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-001', 'ar', 'إلى أمي الحبيبة', 'شكرًا لكل ما منحتني إياه.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('family-001', 'background', null, '/cards/theme-family-home.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('family-002', 'family', '{"theme":"hearts","palette":["#FFE8EE","#FF8FAB","#E63E6D"],"seed":1552124}'::jsonb, '{"font":"gowun","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, true, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('family-002', 'ko', '사랑하는 아빠께', '늘 든든한 버팀목이 되어 주셔서 고마워요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-002', 'en', 'To My Dear Dad', 'Thank you for always being my rock.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-002', 'ja', '大好きなお父さんへ', 'いつも頼もしい支えでいてくれてありがとう。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-002', 'zh', '致亲爱的爸爸', '谢谢您一直是我坚强的依靠。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-002', 'es', 'Para mi querido papá', 'Gracias por ser siempre mi apoyo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-002', 'vi', 'Gửi bố yêu', 'Cảm ơn bố vì luôn là chỗ dựa vững chắc của con.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-002', 'pt', 'Para meu querido pai', 'Obrigado por ser sempre meu porto seguro.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-002', 'id', 'Untuk ayahku tersayang', 'Terima kasih sudah selalu menjadi sandaranku.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-002', 'fr', 'À mon cher papa', 'Merci d’être toujours mon roc.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-002', 'th', 'ถึงพ่อที่รัก', 'ขอบคุณที่เป็นที่พึ่งให้เสมอ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-002', 'hi', 'प्यारे पापा के लिए', 'हमेशा मेरा सहारा बनने के लिए धन्यवाद।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-002', 'tw', '致親愛的爸爸', '謝謝您一直是我堅強的依靠。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-002', 'de', 'Für meinen lieben Papa', 'Danke, dass du immer mein Fels bist.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-002', 'it', 'Al mio caro papà', 'Grazie di essere sempre il mio punto fermo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-002', 'ru', 'Моему дорогому папе', 'Спасибо, что ты всегда моя опора.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-002', 'tr', 'Sevgili babama', 'Her zaman dayanağım olduğun için teşekkürler.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-002', 'ms', 'Untuk ayah tersayang', 'Terima kasih kerana sentiasa menjadi tempat saya bergantung.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-002', 'fil', 'Para sa mahal kong Tatay', 'Salamat sa pagiging matibay kong sandigan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-002', 'bn', 'প্রিয় বাবাকে', 'সবসময় আমার ভরসা হয়ে থাকার জন্য ধন্যবাদ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-002', 'ar', 'إلى أبي الحبيب', 'شكرًا لأنك دائمًا سندي.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('family-002', 'background', null, '/cards/theme-family-tree.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('family-003', 'family', '{"theme":"watercolor","palette":["#EFFAF4","#A8E6CF","#FFD3B6"],"seed":1560043}'::jsonb, '{"font":"jua","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('family-003', 'ko', '부모님 감사합니다', '부모님의 사랑에 늘 감사드립니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-003', 'en', 'Thank You, Mom and Dad', 'Grateful for your endless love.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-003', 'ja', 'お父さん、お母さん、ありがとう', 'たくさんの愛にいつも感謝しています。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-003', 'zh', '谢谢爸爸妈妈', '感谢你们无尽的爱。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-003', 'es', 'Gracias, mamá y papá', 'Agradezco su amor infinito.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-003', 'vi', 'Cảm ơn bố mẹ', 'Con biết ơn tình yêu vô bờ của bố mẹ.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-003', 'pt', 'Obrigado, mãe e pai', 'Grato pelo amor sem fim de vocês.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-003', 'id', 'Terima kasih, Ayah dan Ibu', 'Bersyukur atas kasih sayang kalian yang tak terbatas.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-003', 'fr', 'Merci, maman et papa', 'Merci pour votre amour infini.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-003', 'th', 'ขอบคุณพ่อกับแม่', 'ขอบคุณสำหรับความรักที่ไม่มีที่สิ้นสุด')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-003', 'hi', 'धन्यवाद, माँ और पापा', 'आपके असीम प्यार के लिए आभारी हूँ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-003', 'tw', '謝謝爸爸媽媽', '感謝你們無盡的愛。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-003', 'de', 'Danke, Mama und Papa', 'Dankbar für eure unendliche Liebe.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-003', 'it', 'Grazie, mamma e papà', 'Grato per il vostro amore infinito.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-003', 'ru', 'Спасибо, мама и папа', 'Благодарен за вашу бесконечную любовь.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-003', 'tr', 'Teşekkürler, anne ve baba', 'Sonsuz sevginiz için minnettarım.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-003', 'ms', 'Terima kasih, ibu dan ayah', 'Bersyukur atas kasih sayang yang tidak berkesudahan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-003', 'fil', 'Salamat, Nanay at Tatay', 'Nagpapasalamat sa walang katapusan ninyong pagmamahal.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-003', 'bn', 'ধন্যবাদ, মা ও বাবা', 'তোমাদের অফুরন্ত ভালোবাসার জন্য কৃতজ্ঞ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-003', 'ar', 'شكرًا يا أمي وأبي', 'ممتن لحبكما اللامحدود.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('family-003', 'background', null, '/cards/theme-family2-meal.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('family-004', 'family', '{"theme":"coffee","palette":["#FBEBD9","#D9A97A","#6E4127"],"seed":1567962}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('family-004', 'ko', '우리 가족 사랑해', '가족이 있어 언제나 든든해요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-004', 'en', 'I Love My Family', 'With my family, I always feel safe.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-004', 'ja', '家族が大好き', '家族がいるから、いつも心強いです。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-004', 'zh', '我爱我的家', '有家人在，我永远安心。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-004', 'es', 'Quiero a mi familia', 'Con mi familia siempre me siento seguro.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-004', 'vi', 'Yêu gia đình mình', 'Có gia đình, mình luôn thấy bình yên.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-004', 'pt', 'Amo minha família', 'Com minha família, sempre me sinto seguro.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-004', 'id', 'Sayang keluargaku', 'Bersama keluarga, aku selalu merasa aman.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-004', 'fr', 'J’aime ma famille', 'Avec ma famille, je me sens toujours en sécurité.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-004', 'th', 'รักครอบครัว', 'มีครอบครัวอยู่ข้างๆ อุ่นใจเสมอ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-004', 'hi', 'मुझे अपने परिवार से प्यार है', 'परिवार के साथ हमेशा सुरक्षित महसूस होता है।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-004', 'tw', '我愛我的家', '有家人在，我永遠安心。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-004', 'de', 'Ich liebe meine Familie', 'Bei meiner Familie fühle ich mich immer geborgen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-004', 'it', 'Amo la mia famiglia', 'Con la mia famiglia mi sento sempre al sicuro.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-004', 'ru', 'Я люблю свою семью', 'Рядом с семьёй я всегда чувствую себя в безопасности.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-004', 'tr', 'Ailemi seviyorum', 'Ailemle her zaman kendimi güvende hissediyorum.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-004', 'ms', 'Saya sayang keluarga saya', 'Bersama keluarga, saya sentiasa rasa selamat.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-004', 'fil', 'Mahal ko ang pamilya ko', 'Kasama ang pamilya, lagi akong ligtas.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-004', 'bn', 'আমি আমার পরিবারকে ভালোবাসি', 'পরিবারের সঙ্গে আমি সবসময় নিরাপদ বোধ করি।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-004', 'ar', 'أحب عائلتي', 'مع عائلتي أشعر دائمًا بالأمان.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('family-004', 'background', null, '/cards/theme-family2-fireplace.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('family-005', 'family', '{"theme":"sunrise","palette":["#F9D976","#F39F86","#E9A23B"],"seed":1575881}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('family-005', 'ko', '할머니 할아버지께', '오래오래 건강하게 곁에 계셔 주세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-005', 'en', 'To Grandma and Grandpa', 'Please stay healthy and with us for many years.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-005', 'ja', 'おじいちゃん、おばあちゃんへ', 'いつまでも元気でそばにいてね。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-005', 'zh', '致爷爷奶奶', '愿您健康长寿，一直陪伴我们。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-005', 'es', 'Para los abuelos', 'Sigan sanos y con nosotros por muchos años.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-005', 'vi', 'Gửi ông bà', 'Chúc ông bà mạnh khỏe, sống lâu bên con cháu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-005', 'pt', 'Para vovó e vovô', 'Fiquem com saúde e ao nosso lado por muitos anos.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-005', 'id', 'Untuk Kakek dan Nenek', 'Semoga selalu sehat dan bersama kami bertahun-tahun lagi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-005', 'fr', 'À papi et mamie', 'Restez en forme et près de nous pendant longtemps.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-005', 'th', 'ถึงคุณตาคุณยาย', 'ขอให้แข็งแรงและอยู่กับเราไปนานๆ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-005', 'hi', 'दादा-दादी के लिए', 'आप स्वस्थ रहें और बरसों तक हमारे साथ रहें।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-005', 'tw', '致爺爺奶奶', '願您健康長壽，一直陪伴我們。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-005', 'de', 'Für Oma und Opa', 'Bleibt gesund und noch viele Jahre bei uns.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-005', 'it', 'Ai nonni', 'State in salute e restate con noi per tanti anni.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-005', 'ru', 'Бабушке и дедушке', 'Будьте здоровы и оставайтесь с нами много лет.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-005', 'tr', 'Anneanne ve dedeme', 'Sağlıklı kalın, uzun yıllar bizimle olun.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-005', 'ms', 'Untuk nenek dan datuk', 'Kekal sihat dan bersama kami untuk bertahun-tahun.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-005', 'fil', 'Para kina Lola at Lolo', 'Manatili kayong malusog at kasama namin sa maraming taon.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-005', 'bn', 'দাদা-দাদি ও নানা-নানিকে', 'সুস্থ থাকুন আর অনেক বছর আমাদের সঙ্গে থাকুন।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-005', 'ar', 'إلى الجدة والجد', 'ابقيا بصحة جيدة ومعنا سنوات طويلة.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('family-005', 'background', null, '/cards/theme-family2-boots.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('family-006', 'family', '{"theme":"hearts","palette":["#FFE8EE","#FF8FAB","#E63E6D"],"seed":1583800}'::jsonb, '{"font":"noto-sans","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('family-006', 'ko', '사랑하는 우리 아이', '너는 우리의 가장 큰 기쁨이야.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-006', 'en', 'To Our Dear Child', 'You are our greatest joy.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-006', 'ja', '大切なわが子へ', 'あなたは私たちのいちばんの喜びです。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-006', 'zh', '致亲爱的孩子', '你是我们最大的快乐。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-006', 'es', 'Para nuestro hijo querido', 'Eres nuestra mayor alegría.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-006', 'vi', 'Gửi con yêu', 'Con là niềm vui lớn nhất của bố mẹ.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-006', 'pt', 'Para nosso filho querido', 'Você é a nossa maior alegria.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-006', 'id', 'Untuk anak kami tersayang', 'Kamu adalah kebahagiaan terbesar kami.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-006', 'fr', 'À notre enfant chéri', 'Tu es notre plus grande joie.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-006', 'th', 'ถึงลูกรัก', 'ลูกคือความสุขที่ยิ่งใหญ่ที่สุดของเรา')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-006', 'hi', 'हमारे प्यारे बच्चे के लिए', 'तुम हमारी सबसे बड़ी खुशी हो।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-006', 'tw', '致親愛的孩子', '你是我們最大的快樂。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-006', 'de', 'Für unser liebes Kind', 'Du bist unsere größte Freude.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-006', 'it', 'Al nostro caro bambino', 'Sei la nostra gioia più grande.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-006', 'ru', 'Нашему дорогому ребёнку', 'Ты — наша самая большая радость.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-006', 'tr', 'Sevgili çocuğumuza', 'Sen bizim en büyük sevincimizsin.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-006', 'ms', 'Untuk anak kesayangan kami', 'Anda kegembiraan terbesar kami.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-006', 'fil', 'Para sa mahal naming anak', 'Ikaw ang pinakamalaki naming saya.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-006', 'bn', 'আমাদের প্রিয় সন্তানকে', 'তুমি আমাদের সবচেয়ে বড় আনন্দ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('family-006', 'ar', 'إلى طفلنا الحبيب', 'أنت أكبر فرحة لنا.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('family-006', 'background', null, '/cards/theme-family2-swing.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('lunar-new-year-001', 'lunar-new-year', '{"theme":"golden","palette":["#FFF6DC","#F2C14E","#B8860B"],"seed":1591719}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, true, null, 'lunar-new-year')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-001', 'ko', '새해 복 많이 받으세요', '설날 아침, 온 가족이 건강하고 행복하시길 바랍니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-001', 'en', 'Happy Lunar New Year', 'Wishing your whole family health and happiness this New Year.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-001', 'ja', '旧正月おめでとう', 'ご家族みなさまの健康と幸せをお祈りします。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-001', 'zh', '春节快乐', '祝全家新春健康幸福。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-001', 'es', 'Feliz Año Nuevo Lunar', 'Salud y felicidad para toda tu familia en este Año Nuevo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-001', 'vi', 'Chúc mừng năm mới', 'Chúc cả nhà năm mới an khang, hạnh phúc.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-001', 'pt', 'Feliz Ano Novo Lunar', 'Saúde e felicidade para toda a sua família neste Ano Novo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-001', 'id', 'Selamat Tahun Baru Imlek', 'Semoga seluruh keluarga sehat dan bahagia di tahun baru.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-001', 'fr', 'Bonne année lunaire', 'Santé et bonheur à toute votre famille pour cette nouvelle année.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-001', 'th', 'สุขสันต์วันตรุษจีน', 'ขอให้ทุกคนในครอบครัวสุขภาพแข็งแรงและมีความสุขในปีใหม่')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-001', 'hi', 'चंद्र नववर्ष की शुभकामनाएँ', 'नए साल में पूरे परिवार को सेहत और खुशियाँ मिलें।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-001', 'tw', '春節快樂', '祝全家新春健康幸福。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-001', 'de', 'Frohes Mondneujahr', 'Ich wünsche deiner ganzen Familie Gesundheit und Glück zum Neujahr.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-001', 'it', 'Buon Capodanno lunare', 'Ti auguro salute e felicità per tutta la famiglia in questo nuovo anno.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-001', 'ru', 'С Лунным Новым годом', 'Желаю вашей семье здоровья и счастья в новом году.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-001', 'tr', 'Mutlu Ay Yeni Yılı', 'Yeni yılda tüm ailenize sağlık ve mutluluk diliyorum.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-001', 'ms', 'Selamat Tahun Baru Cina', 'Semoga seluruh keluarga anda sihat dan bahagia pada Tahun Baru ini.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-001', 'fil', 'Maligayang Lunar New Year', 'Nais ko ang kalusugan at kaligayahan ng buong pamilya mo ngayong Bagong Taon.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-001', 'bn', 'শুভ চান্দ্র নববর্ষ', 'এই নববর্ষে আপনার পুরো পরিবারের স্বাস্থ্য ও সুখ কামনা করি।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-001', 'ar', 'رأس سنة قمرية سعيد', 'أتمنى لعائلتك كلها الصحة والسعادة في هذا العام الجديد.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('lunar-new-year-001', 'background', null, '/cards/theme-lny-lanterns.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('lunar-new-year-002', 'lunar-new-year', '{"theme":"flowers","palette":["#FFF1D6","#FFC857","#F28C8C"],"seed":1599638}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, true, null, 'lunar-new-year')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-002', 'ko', '즐거운 설날 보내세요', '가족과 함께 따뜻하고 넉넉한 설 명절 되세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-002', 'en', 'Happy New Year Holiday', 'Enjoy a warm and plentiful holiday with your family.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-002', 'ja', '楽しい旧正月を', 'ご家族と温かく豊かなお正月をお過ごしください。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-002', 'zh', '过年好', '和家人一起度过一个温暖丰盛的春节。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-002', 'es', 'Felices fiestas de Año Nuevo', 'Disfruta unas fiestas cálidas y abundantes en familia.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-002', 'vi', 'Tết vui vẻ', 'Chúc bạn đón Tết ấm áp, đủ đầy bên gia đình.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-002', 'pt', 'Boas festas de Ano Novo', 'Aproveite festas acolhedoras e fartas com a família.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-002', 'id', 'Selamat merayakan Imlek', 'Nikmati liburan yang hangat dan berlimpah bersama keluarga.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-002', 'fr', 'Joyeuses fêtes du Nouvel An', 'Profitez de fêtes chaleureuses et généreuses en famille.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-002', 'th', 'ตรุษจีนสุขสันต์', 'ขอให้มีความสุขอบอุ่นพร้อมหน้ากับครอบครัว')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-002', 'hi', 'नववर्ष के त्योहार की बधाई', 'परिवार के साथ गर्मजोशी भरा त्योहार मनाएँ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-002', 'tw', '過年好', '和家人一起度過一個溫暖豐盛的春節。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-002', 'de', 'Schöne Neujahrsfeiertage', 'Genieße warme und reichhaltige Feiertage mit deiner Familie.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-002', 'it', 'Buone feste di Capodanno', 'Goditi feste calde e abbondanti con la tua famiglia.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-002', 'ru', 'Счастливых новогодних праздников', 'Проведите тёплые и щедрые праздники с семьёй.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-002', 'tr', 'Mutlu yeni yıl tatili', 'Ailenle sıcak ve bereketli bir tatil geçir.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-002', 'ms', 'Selamat bercuti Tahun Baru', 'Nikmati cuti yang hangat dan melimpah bersama keluarga.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-002', 'fil', 'Masayang bakasyon sa Bagong Taon', 'Mag-enjoy sa mainit at masaganang bakasyon kasama ang pamilya.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-002', 'bn', 'শুভ নববর্ষের ছুটি', 'পরিবারের সঙ্গে উষ্ণ ও প্রাচুর্যে ভরা ছুটি উপভোগ করুন।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-002', 'ar', 'عطلة رأس السنة السعيدة', 'استمتع بعطلة دافئة ووافرة مع عائلتك.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('lunar-new-year-002', 'background', null, '/cards/theme-lny-sunrise.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('lunar-new-year-003', 'lunar-new-year', '{"theme":"golden","palette":["#FFF6DC","#F2C14E","#B8860B"],"seed":1607557}'::jsonb, '{"font":"noto-sans","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'lunar-new-year')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-003', 'ko', '복 많이 받으세요', '올해는 좋은 일만 가득하시길 바랍니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-003', 'en', 'Many Blessings', 'May this year bring you only good things.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-003', 'ja', '福がたくさん来ますように', '今年はいいことばかりの一年になりますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-003', 'zh', '福气满满', '愿今年好事连连。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-003', 'es', 'Muchas bendiciones', 'Que este año te traiga solo cosas buenas.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-003', 'vi', 'Vạn sự như ý', 'Chúc năm nay toàn điều tốt lành.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-003', 'pt', 'Muitas bênçãos', 'Que este ano traga só coisas boas.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-003', 'id', 'Penuh berkah', 'Semoga tahun ini membawa hal-hal baik saja.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-003', 'fr', 'Tous mes vœux', 'Que cette année ne vous apporte que du bon.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-003', 'th', 'ขอให้โชคดีมีชัย', 'ขอให้ปีนี้มีแต่เรื่องดีๆ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-003', 'hi', 'ढेरों आशीर्वाद', 'यह साल आपके लिए सिर्फ़ अच्छा लेकर आए।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-003', 'tw', '福氣滿滿', '願今年好事連連。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-003', 'de', 'Viel Segen', 'Dieses Jahr soll dir nur Gutes bringen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-003', 'it', 'Tante benedizioni', 'Che quest’anno ti porti solo cose belle.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-003', 'ru', 'Много благословений', 'Пусть этот год принесёт только хорошее.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-003', 'tr', 'Pek çok bereket', 'Bu yıl sana yalnızca güzellikler getirsin.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-003', 'ms', 'Banyak keberkatan', 'Semoga tahun ini membawa hanya perkara baik.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-003', 'fil', 'Maraming biyaya', 'Nawa''y puro magagandang bagay lang ang dalhin ng taong ito.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-003', 'bn', 'অনেক আশীর্বাদ', 'এই বছর আপনার জন্য শুধু ভালো কিছুই নিয়ে আসুক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-003', 'ar', 'بركات كثيرة', 'ليحمل لك هذا العام كل ما هو جميل فقط.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('lunar-new-year-003', 'background', null, '/cards/theme-lunar-new-year2-pouch.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('lunar-new-year-004', 'lunar-new-year', '{"theme":"snow","palette":["#EAF4FF","#B8D8F8","#2C5F8A"],"seed":1615476}'::jsonb, '{"font":"gowun","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'lunar-new-year')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-004', 'ko', '새해 소망을 담아', '바라시는 모든 일이 이루어지는 한 해 되세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-004', 'en', 'New Year Wishes', 'May all your hopes come true this year.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-004', 'ja', '新年の願いを込めて', '願いがすべて叶う一年になりますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-004', 'zh', '新年心愿', '愿你今年心想事成。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-004', 'es', 'Deseos de Año Nuevo', 'Que todos tus deseos se cumplan este año.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-004', 'vi', 'Ước nguyện đầu năm', 'Chúc mọi mong ước của bạn thành hiện thực trong năm nay.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-004', 'pt', 'Desejos de Ano Novo', 'Que todos os seus desejos se realizem este ano.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-004', 'id', 'Harapan tahun baru', 'Semoga semua harapanmu terwujud tahun ini.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-004', 'fr', 'Vœux de Nouvel An', 'Que tous vos souhaits se réalisent cette année.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-004', 'th', 'คำอวยพรปีใหม่', 'ขอให้ทุกความหวังเป็นจริงในปีนี้')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-004', 'hi', 'नववर्ष की कामनाएँ', 'इस साल आपकी सारी उम्मीदें पूरी हों।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-004', 'tw', '新年心願', '願你今年心想事成。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-004', 'de', 'Neujahrswünsche', 'Alle deine Hoffnungen sollen sich in diesem Jahr erfüllen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-004', 'it', 'Auguri di Capodanno', 'Che tutte le tue speranze si avverino quest’anno.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-004', 'ru', 'Новогодние пожелания', 'Пусть в этом году сбудутся все ваши надежды.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-004', 'tr', 'Yeni yıl dilekleri', 'Bu yıl tüm umutların gerçek olsun.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-004', 'ms', 'Harapan Tahun Baru', 'Semoga semua harapan anda tercapai tahun ini.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-004', 'fil', 'Mga hiling sa Bagong Taon', 'Nawa''y matupad ang lahat ng pag-asa mo ngayong taon.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-004', 'bn', 'নববর্ষের শুভেচ্ছা', 'এ বছর আপনার সব আশা পূরণ হোক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-004', 'ar', 'أمنيات العام الجديد', 'لتتحقق كل آمالك هذا العام.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('lunar-new-year-004', 'background', null, '/cards/theme-lunar-new-year2-kite.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('lunar-new-year-005', 'lunar-new-year', '{"theme":"golden","palette":["#FFF6DC","#F2C14E","#B8860B"],"seed":1623395}'::jsonb, '{"font":"jua","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'lunar-new-year')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-005', 'ko', '건강한 새해', '새해에는 더 건강하고 웃음 가득하시길.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-005', 'en', 'A Healthy New Year', 'Wishing you more health and laughter this year.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-005', 'ja', '健やかな新年を', '今年はもっと元気で、笑顔いっぱいに。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-005', 'zh', '新春安康', '祝你新的一年更健康、更多欢笑。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-005', 'es', 'Un Año Nuevo saludable', 'Te deseo más salud y más risas este año.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-005', 'vi', 'Năm mới khỏe mạnh', 'Chúc năm mới thêm sức khỏe, thêm tiếng cười.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-005', 'pt', 'Um Ano Novo saudável', 'Desejo mais saúde e mais risadas neste ano.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-005', 'id', 'Tahun baru yang sehat', 'Semoga tahun ini makin sehat dan penuh tawa.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-005', 'fr', 'Une année en bonne santé', 'Plus de santé et plus de rires cette année.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-005', 'th', 'ปีใหม่สุขภาพดี', 'ขอให้ปีนี้แข็งแรงและมีเสียงหัวเราะมากขึ้น')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-005', 'hi', 'स्वस्थ नववर्ष', 'इस साल और ज़्यादा सेहत और हँसी मिले।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-005', 'tw', '新春安康', '祝你新的一年更健康、更多歡笑。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-005', 'de', 'Ein gesundes neues Jahr', 'Ich wünsche dir in diesem Jahr mehr Gesundheit und Lachen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-005', 'it', 'Un anno nuovo in salute', 'Ti auguro più salute e più risate quest’anno.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-005', 'ru', 'Здорового нового года', 'Желаю больше здоровья и смеха в этом году.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-005', 'tr', 'Sağlıklı bir yeni yıl', 'Bu yıl sana daha çok sağlık ve kahkaha diliyorum.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-005', 'ms', 'Tahun Baru yang sihat', 'Semoga anda lebih sihat dan ceria tahun ini.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-005', 'fil', 'Isang malusog na Bagong Taon', 'Nais ko ang higit pang kalusugan at tawa ngayong taon.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-005', 'bn', 'সুস্থ একটি নতুন বছর', 'এ বছর আরও স্বাস্থ্য ও হাসি কামনা করি।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-005', 'ar', 'عام جديد صحي', 'أتمنى لك مزيدًا من الصحة والضحك هذا العام.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('lunar-new-year-005', 'background', null, '/cards/theme-lunar-new-year2-tteokguk.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('lunar-new-year-006', 'lunar-new-year', '{"theme":"flowers","palette":["#EEE6FF","#B79CFF","#F6A6C9"],"seed":1631314}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'lunar-new-year')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-006', 'ko', '부모님, 새해 복 많이 받으세요', '늘 감사드리며 건강하시길 기원합니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-006', 'en', 'Happy New Year, Mom and Dad', 'Always grateful, and wishing you good health.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-006', 'ja', 'お父さん、お母さん、新年おめでとう', 'いつも感謝しています。どうかお元気で。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-006', 'zh', '爸妈，新年快乐', '一直感谢你们，祝你们身体健康。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-006', 'es', 'Feliz Año Nuevo, mamá y papá', 'Siempre agradecido, les deseo mucha salud.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-006', 'vi', 'Chúc bố mẹ năm mới vui vẻ', 'Con luôn biết ơn và chúc bố mẹ thật khỏe.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-006', 'pt', 'Feliz Ano Novo, mãe e pai', 'Sempre grato, desejo muita saúde a vocês.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-006', 'id', 'Selamat tahun baru, Ayah dan Ibu', 'Selalu bersyukur, semoga Ayah dan Ibu sehat selalu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-006', 'fr', 'Bonne année, maman et papa', 'Toujours reconnaissant, je vous souhaite une bonne santé.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-006', 'th', 'สวัสดีปีใหม่ค่ะพ่อแม่', 'ขอบคุณเสมอ และขอให้พ่อแม่สุขภาพแข็งแรง')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-006', 'hi', 'नया साल मुबारक, माँ-पापा', 'सदा आभारी हूँ, आप स्वस्थ रहें।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-006', 'tw', '爸媽，新年快樂', '一直感謝你們，祝你們身體健康。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-006', 'de', 'Frohes neues Jahr, Mama und Papa', 'Immer dankbar und mit besten Wünschen für eure Gesundheit.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-006', 'it', 'Buon anno, mamma e papà', 'Sempre grato, e vi auguro buona salute.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-006', 'ru', 'С Новым годом, мама и папа', 'Всегда благодарен и желаю вам крепкого здоровья.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-006', 'tr', 'Mutlu yıllar, anne ve baba', 'Hep minnettarım ve size iyi sağlıklar diliyorum.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-006', 'ms', 'Selamat Tahun Baru, ibu dan ayah', 'Sentiasa bersyukur dan mendoakan kesihatan yang baik.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-006', 'fil', 'Manigong Bagong Taon, Nanay at Tatay', 'Laging nagpapasalamat, at nais ko ang mabuting kalusugan ninyo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-006', 'bn', 'শুভ নববর্ষ, মা ও বাবা', 'সবসময় কৃতজ্ঞ, আর আপনাদের সুস্বাস্থ্য কামনা করি।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-006', 'ar', 'سنة جديدة سعيدة يا أمي وأبي', 'ممتن دائمًا، وأتمنى لكما صحة جيدة.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('lunar-new-year-006', 'background', null, '/cards/theme-lunar-new-year2-envelope.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('lunar-new-year-007', 'lunar-new-year', '{"theme":"golden","palette":["#FFF6DC","#F2C14E","#B8860B"],"seed":1639233}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'lunar-new-year')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-007', 'ko', '행복한 설 명절', '고향 가는 길 안전하고 즐거운 시간 보내세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-007', 'en', 'Happy Holidays', 'Safe travels and happy times with family.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-007', 'ja', '楽しい休日を', '帰省は安全に、家族と楽しい時間を。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-007', 'zh', '节日快乐', '回家路上平安，和家人共享欢乐时光。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-007', 'es', 'Felices fiestas', 'Buen viaje y felices momentos en familia.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-007', 'vi', 'Chúc mừng ngày lễ', 'Thượng lộ bình an và sum vầy bên gia đình.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-007', 'pt', 'Boas festas', 'Boa viagem e momentos felizes em família.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-007', 'id', 'Selamat berlibur', 'Hati-hati di jalan dan bahagia bersama keluarga.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-007', 'fr', 'Joyeuses fêtes', 'Bon voyage et de beaux moments en famille.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-007', 'th', 'สุขสันต์วันหยุด', 'เดินทางปลอดภัยและมีความสุขกับครอบครัว')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-007', 'hi', 'त्योहार की शुभकामनाएँ', 'सुरक्षित यात्रा करें और परिवार के साथ खुश रहें।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-007', 'tw', '節日快樂', '回家路上平安，和家人共享歡樂時光。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-007', 'de', 'Schöne Feiertage', 'Gute Reise und glückliche Zeiten mit der Familie.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-007', 'it', 'Buone feste', 'Buon viaggio e momenti felici in famiglia.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-007', 'ru', 'Счастливых праздников', 'Счастливого пути и радостного времени с семьёй.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-007', 'tr', 'İyi bayramlar', 'Güvenli yolculuklar ve ailenle mutlu zamanlar.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-007', 'ms', 'Selamat bercuti', 'Selamat jalan dan masa yang gembira bersama keluarga.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-007', 'fil', 'Maligayang bakasyon', 'Ligtas na biyahe at masasayang oras kasama ang pamilya.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-007', 'bn', 'শুভ ছুটি', 'নিরাপদ যাত্রা ও পরিবারের সঙ্গে সুখের সময় কাটুক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-007', 'ar', 'عطلة سعيدة', 'سفرًا آمنًا وأوقاتًا سعيدة مع العائلة.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('lunar-new-year-007', 'background', null, '/cards/theme-lunar-new-year2-snowhanok.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('lunar-new-year-008', 'lunar-new-year', '{"theme":"snow","palette":["#EAF4FF","#B8D8F8","#2C5F8A"],"seed":1647152}'::jsonb, '{"font":"noto-sans","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'lunar-new-year')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-008', 'ko', '새해에도 함께해요', '올해도 잘 부탁드립니다. 늘 고맙습니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-008', 'en', 'Together Again This Year', 'Thank you for everything — here is to another year together.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-008', 'ja', '今年もよろしく', 'いつもありがとう。今年も一緒に過ごしましょう。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-008', 'zh', '新的一年也请多关照', '谢谢你的一切，新的一年继续同行。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-008', 'es', 'Juntos otro año más', 'Gracias por todo; brindemos por otro año juntos.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-008', 'vi', 'Năm mới lại bên nhau', 'Cảm ơn vì tất cả — cùng nhau thêm một năm nữa nhé.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-008', 'pt', 'Juntos mais um ano', 'Obrigado por tudo; a mais um ano juntos.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-008', 'id', 'Bersama lagi tahun ini', 'Terima kasih untuk semuanya, mari bersama setahun lagi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-008', 'fr', 'Ensemble encore cette année', 'Merci pour tout ; à une nouvelle année ensemble.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-008', 'th', 'ปีนี้ก็อยู่ด้วยกันนะ', 'ขอบคุณสำหรับทุกอย่าง แล้วไปด้วยกันอีกปีนะ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-008', 'hi', 'इस साल भी साथ-साथ', 'हर चीज़ के लिए धन्यवाद, एक और साल साथ में।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-008', 'tw', '新的一年也請多關照', '謝謝你的一切，新的一年繼續同行。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-008', 'de', 'Dieses Jahr wieder zusammen', 'Danke für alles – auf ein weiteres gemeinsames Jahr.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-008', 'it', 'Ancora insieme quest’anno', 'Grazie di tutto: ad un altro anno insieme.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-008', 'ru', 'Снова вместе в этом году', 'Спасибо за всё — за ещё один год вместе.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-008', 'tr', 'Bu yıl yine birlikte', 'Her şey için teşekkürler — bir yıl daha birlikte.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-008', 'ms', 'Bersama lagi tahun ini', 'Terima kasih untuk segalanya — ke tahun lain bersama.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-008', 'fil', 'Magkakasama ulit ngayong taon', 'Salamat sa lahat — para sa isa pang taon na magkasama.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-008', 'bn', 'এ বছরও একসঙ্গে', 'সবকিছুর জন্য ধন্যবাদ — আরও একটি বছর একসঙ্গে।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-008', 'ar', 'معًا من جديد هذا العام', 'شكرًا لكل شيء — إلى عام آخر معًا.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('lunar-new-year-008', 'background', null, '/cards/theme-lunar-new-year2-yut.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('chuseok-001', 'chuseok', '{"theme":"golden","palette":["#FFF6DC","#F2C14E","#B8860B"],"seed":1655071}'::jsonb, '{"font":"jua","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, true, null, 'chuseok')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('chuseok-001', 'ko', '풍성한 한가위 되세요', '보름달처럼 넉넉하고 행복한 추석 보내세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-001', 'en', 'Happy Harvest Moon', 'Wishing you a holiday as full and bright as the moon.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-001', 'ja', '実り豊かな秋夕を', '満月のように満ち足りた幸せな休日を。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-001', 'zh', '中秋快乐', '愿你的节日像满月一样圆满明亮。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-001', 'es', 'Feliz luna de la cosecha', 'Que tu fiesta sea tan llena y brillante como la luna.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-001', 'vi', 'Trung thu vui vẻ', 'Chúc ngày lễ tròn đầy và sáng như trăng rằm.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-001', 'pt', 'Feliz lua da colheita', 'Que sua festa seja cheia e brilhante como a lua.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-001', 'id', 'Selamat Festival Bulan Purnama', 'Semoga hari rayamu seterang dan sepenuh bulan purnama.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-001', 'fr', 'Joyeuse lune des moissons', 'Que votre fête soit aussi pleine et lumineuse que la lune.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-001', 'th', 'สุขสันต์คืนจันทร์เต็มดวง', 'ขอให้วันหยุดนี้สว่างไสวและเต็มเปี่ยมเหมือนพระจันทร์')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-001', 'hi', 'पूर्णिमा की शुभकामनाएँ', 'आपका त्योहार पूरे चाँद जैसा भरा-पूरा और उजला हो।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-001', 'tw', '中秋快樂', '願你的節日像滿月一樣圓滿明亮。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-001', 'de', 'Frohes Erntemondfest', 'Ich wünsche dir Feiertage, so voll und hell wie der Mond.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-001', 'it', 'Buona Luna del raccolto', 'Ti auguro feste piene e luminose come la luna.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-001', 'ru', 'Счастливой луны урожая', 'Желаю праздника, полного и яркого, как луна.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-001', 'tr', 'Mutlu hasat ayı', 'Ay kadar dolu ve parlak bir tatil diliyorum.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-001', 'ms', 'Selamat Bulan Menuai', 'Semoga cuti anda penuh dan terang seperti bulan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-001', 'fil', 'Maligayang Harvest Moon', 'Nais ko ang bakasyong kasingpuno at kasingliwanag ng buwan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-001', 'bn', 'শুভ ফসলের চাঁদ', 'চাঁদের মতো পূর্ণ ও উজ্জ্বল একটি ছুটি কামনা করি।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-001', 'ar', 'قمر الحصاد السعيد', 'أتمنى لك عطلة مليئة ومشرقة كالقمر.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('chuseok-001', 'background', null, '/cards/theme-chuseok-moon.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('chuseok-002', 'chuseok', '{"theme":"night","palette":["#1B1035","#3E2A78","#FFD27A"],"seed":1662990}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, true, null, 'chuseok')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('chuseok-002', 'ko', '즐거운 추석 보내세요', '가족과 함께 웃음 가득한 명절 되세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-002', 'en', 'Happy Chuseok', 'Enjoy a holiday full of laughter with your family.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-002', 'ja', '楽しい秋夕を', 'ご家族と笑顔あふれる休日をお過ごしください。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-002', 'zh', '节日快乐', '和家人一起度过欢声笑语的节日。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-002', 'es', 'Feliz Chuseok', 'Disfruta unas fiestas llenas de risas en familia.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-002', 'vi', 'Chúc mừng Trung thu', 'Chúc bạn ngày lễ rộn tiếng cười bên gia đình.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-002', 'pt', 'Feliz Chuseok', 'Aproveite festas cheias de risadas com a família.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-002', 'id', 'Selamat Chuseok', 'Nikmati hari raya penuh tawa bersama keluarga.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-002', 'fr', 'Joyeux Chuseok', 'Profitez de fêtes pleines de rires en famille.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-002', 'th', 'สุขสันต์วันชูซอก', 'ขอให้วันหยุดนี้เต็มไปด้วยเสียงหัวเราะกับครอบครัว')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-002', 'hi', 'चुसॉक की शुभकामनाएँ', 'परिवार के साथ हँसी भरा त्योहार मनाएँ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-002', 'tw', '節日快樂', '和家人一起度過歡聲笑語的節日。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-002', 'de', 'Frohes Chuseok', 'Genieße Feiertage voller Lachen mit deiner Familie.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-002', 'it', 'Buon Chuseok', 'Goditi feste piene di risate con la tua famiglia.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-002', 'ru', 'С Чхусок', 'Проведите праздник, полный смеха, с семьёй.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-002', 'tr', 'Mutlu Chuseok', 'Ailenle kahkahalarla dolu bir tatil geçir.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-002', 'ms', 'Selamat Chuseok', 'Nikmati cuti penuh ketawa bersama keluarga.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-002', 'fil', 'Maligayang Chuseok', 'Mag-enjoy sa bakasyong puno ng tawa kasama ang pamilya.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-002', 'bn', 'শুভ চুসোক', 'পরিবারের সঙ্গে হাসিতে ভরা ছুটি উপভোগ করুন।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-002', 'ar', 'تشوسوك سعيد', 'استمتع بعطلة مليئة بالضحك مع عائلتك.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('chuseok-002', 'background', null, '/cards/theme-chuseok-night.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('chuseok-003', 'chuseok', '{"theme":"leaves","palette":["#FFF4E0","#F2A65A","#C0392B"],"seed":1670909}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'chuseok')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('chuseok-003', 'ko', '한가위만 같아라', '오늘처럼 매일 풍성하고 행복하시길.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-003', 'en', 'May Every Day Be Like Today', 'May every day be as rich and happy as this holiday.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-003', 'ja', '毎日が今日のように', '毎日がこの休日のように豊かで幸せでありますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-003', 'zh', '天天如今日', '愿每一天都像这个节日一样丰盛幸福。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-003', 'es', 'Que cada día sea como hoy', 'Que cada día sea tan rico y feliz como esta fiesta.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-003', 'vi', 'Ngày nào cũng như hôm nay', 'Chúc mỗi ngày đều đủ đầy, hạnh phúc như dịp lễ này.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-003', 'pt', 'Que todo dia seja como hoje', 'Que cada dia seja farto e feliz como esta festa.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-003', 'id', 'Semoga setiap hari seperti hari ini', 'Semoga setiap hari berlimpah dan bahagia seperti hari raya ini.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-003', 'fr', 'Que chaque jour soit comme aujourd’hui', 'Que chaque jour soit aussi riche et heureux que cette fête.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-003', 'th', 'ขอให้ทุกวันเป็นเหมือนวันนี้', 'ขอให้ทุกวันอุดมสมบูรณ์และมีความสุขเหมือนเทศกาลนี้')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-003', 'hi', 'हर दिन आज जैसा हो', 'हर दिन इस त्योहार जैसा समृद्ध और खुशहाल हो।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-003', 'tw', '天天如今日', '願每一天都像這個節日一樣豐盛幸福。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-003', 'de', 'Möge jeder Tag so sein wie heute', 'Jeder Tag soll so reich und glücklich sein wie diese Feiertage.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-003', 'it', 'Che ogni giorno sia come oggi', 'Che ogni giorno sia ricco e felice come queste feste.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-003', 'ru', 'Пусть каждый день будет как сегодня', 'Пусть каждый день будет таким же богатым и счастливым, как этот праздник.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-003', 'tr', 'Her gün bugün gibi olsun', 'Her gün bu tatil kadar bereketli ve mutlu olsun.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-003', 'ms', 'Semoga setiap hari seperti hari ini', 'Semoga setiap hari sekaya dan sebahagia cuti ini.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-003', 'fil', 'Nawa''y maging tulad ngayon ang bawat araw', 'Nawa''y maging kasingsagana at kasingsaya ng bakasyong ito ang bawat araw.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-003', 'bn', 'প্রতিটি দিন আজকের মতো হোক', 'প্রতিটি দিন এই ছুটির মতোই সমৃদ্ধ ও সুখের হোক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-003', 'ar', 'ليكن كل يوم مثل اليوم', 'ليكن كل يوم غنيًا وسعيدًا كهذه العطلة.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('chuseok-003', 'background', null, '/cards/theme-chuseok2-songpyeon.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('chuseok-004', 'chuseok', '{"theme":"golden","palette":["#2B2116","#E9A23B","#FFD27A"],"seed":1678828}'::jsonb, '{"font":"noto-sans","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'chuseok')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('chuseok-004', 'ko', '보름달에 소원을', '둥근 달님께 당신의 소원을 함께 빕니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-004', 'en', 'Make a Wish on the Moon', 'Wishing on the full moon for your dreams to come true.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-004', 'ja', '満月に願いを', 'まんまるのお月さまに、あなたの願いを一緒に祈ります。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-004', 'zh', '对月许愿', '向圆月许愿，愿你梦想成真。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-004', 'es', 'Pide un deseo a la luna', 'Le pido a la luna llena que tus sueños se cumplan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-004', 'vi', 'Ước nguyện dưới trăng', 'Cầu chúc dưới trăng rằm cho ước mơ của bạn thành hiện thực.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-004', 'pt', 'Faça um pedido à lua', 'Peço à lua cheia que seus sonhos se realizem.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-004', 'id', 'Ucapkan harapan pada bulan', 'Kudoakan di bawah bulan purnama agar impianmu terwujud.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-004', 'fr', 'Un vœu à la lune', 'Je demande à la pleine lune de réaliser vos rêves.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-004', 'th', 'อธิษฐานกับพระจันทร์', 'ขอพรพระจันทร์เต็มดวงให้ความฝันของคุณเป็นจริง')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-004', 'hi', 'चाँद से मन्नत माँगें', 'पूरे चाँद से आपके सपने सच होने की दुआ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-004', 'tw', '對月許願', '向圓月許願，願你夢想成真。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-004', 'de', 'Wünsch dir was vom Mond', 'Beim Vollmond wünsche ich mir, dass deine Träume wahr werden.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-004', 'it', 'Esprimi un desiderio alla luna', 'Esprimo un desiderio alla luna piena perché i tuoi sogni si avverino.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-004', 'ru', 'Загадай желание на луну', 'Загадываю желание на полную луну, чтобы твои мечты сбылись.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-004', 'tr', 'Ay’a dilek tut', 'Dolunaya hayallerinin gerçek olması için dilek tutuyorum.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-004', 'ms', 'Buat hajat pada bulan', 'Berhajat pada bulan purnama agar impian anda menjadi kenyataan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-004', 'fil', 'Humiling sa buwan', 'Humihiling ako sa bilog na buwan na matupad ang mga pangarap mo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-004', 'bn', 'চাঁদের কাছে ইচ্ছা করো', 'পূর্ণিমার চাঁদের কাছে তোমার স্বপ্ন পূরণের প্রার্থনা করছি।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-004', 'ar', 'تمنَّ أمنية للقمر', 'أتمنى للقمر المكتمل أن تتحقق أحلامك.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('chuseok-004', 'background', null, '/cards/theme-chuseok2-cosmos.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('chuseok-005', 'chuseok', '{"theme":"golden","palette":["#FFF6DC","#F2C14E","#B8860B"],"seed":1686747}'::jsonb, '{"font":"gowun","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'chuseok')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('chuseok-005', 'ko', '넉넉한 명절 되세요', '마음까지 풍요로운 추석 되시길 바랍니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-005', 'en', 'A Bountiful Holiday', 'May your heart be full this holiday.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-005', 'ja', '豊かな休日を', '心まで豊かな秋夕になりますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-005', 'zh', '丰盛佳节', '愿你的心在这个节日里满满当当。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-005', 'es', 'Unas fiestas abundantes', 'Que tu corazón esté lleno en estas fiestas.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-005', 'vi', 'Ngày lễ đủ đầy', 'Chúc lòng bạn thật ấm áp trong dịp lễ này.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-005', 'pt', 'Festas fartas', 'Que seu coração fique cheio nestas festas.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-005', 'id', 'Hari raya yang berlimpah', 'Semoga hatimu penuh sukacita di hari raya ini.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-005', 'fr', 'De belles fêtes généreuses', 'Que votre cœur soit comblé pendant ces fêtes.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-005', 'th', 'เทศกาลที่อุดมสมบูรณ์', 'ขอให้ใจของคุณอิ่มเอมในเทศกาลนี้')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-005', 'hi', 'भरपूर त्योहार', 'इस त्योहार आपका मन भरा-पूरा रहे।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-005', 'tw', '豐盛佳節', '願你的心在這個節日裡滿滿當當。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-005', 'de', 'Ein reichhaltiges Fest', 'Dein Herz soll an diesen Feiertagen erfüllt sein.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-005', 'it', 'Una festa abbondante', 'Che il tuo cuore sia colmo in queste feste.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-005', 'ru', 'Щедрый праздник', 'Пусть ваше сердце будет полно в эти дни.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-005', 'tr', 'Bereketli bir bayram', 'Bu tatilde kalbin dolu olsun.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-005', 'ms', 'Cuti yang melimpah', 'Semoga hati anda penuh pada cuti ini.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
commit;
