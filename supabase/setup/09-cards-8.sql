-- HelloCard365 setup 9: card data part 8 of 9 (safe to run again)
begin;
insert into public.card_translations (card_id, language, title, body) values ('new-year-016', 'vi', 'Chim khách báo tin vui', 'Chúc năm mới chỉ toàn tin vui.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-016', 'pt', 'Boas notícias das pegas', 'Que o ano novo traga só boas notícias.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-016', 'id', 'Kabar Baik dari Burung Murai', 'Semoga tahun baru hanya membawa kabar baik.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-016', 'fr', 'Bonnes nouvelles des pies', 'Que la nouvelle année n’apporte que de bonnes nouvelles.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-016', 'th', 'นกกางเขนนำข่าวดี', 'ขอให้ปีใหม่มีแต่ข่าวดี')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-016', 'hi', 'शुभ समाचार', 'नया साल आपके लिए सिर्फ़ अच्छी ख़बरें लाए।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-016', 'tw', '喜鵲報喜', '願新的一年只有好訊息。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-016', 'de', 'Gute Nachrichten von den Elstern', 'Das neue Jahr soll dir nur gute Nachrichten bringen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-016', 'it', 'Buone notizie dalle gazze', 'Che il nuovo anno ti porti solo buone notizie.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-016', 'ru', 'Добрые вести от сорок', 'Пусть новый год принесёт вам только добрые вести.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-016', 'tr', 'Saksağanlardan müjde', 'Yeni yıl sana yalnızca iyi haberler getirsin.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-016', 'ms', 'Khabar baik daripada burung murai', 'Semoga tahun baharu membawa hanya khabar baik kepada anda.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-016', 'fil', 'Magandang balita mula sa mga magpie', 'Nawa''y puro magagandang balita ang dalhin ng bagong taon.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-016', 'bn', 'ম্যাগপাইদের শুভ সংবাদ', 'নতুন বছর আপনার জন্য শুধু ভালো খবর নিয়ে আসুক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-016', 'ar', 'أخبار سارة من العقعق', 'ليحمل لك العام الجديد أخبارًا سارة فقط.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('new-year-016', 'background', null, '/cards/theme-ny-magpies.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('new-year-017', 'new-year', '{"theme":"golden","palette":["#FFF6DC","#F2C14E","#B8860B"],"seed":3032977}'::jsonb, '{"font":"jua","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'new-year')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('new-year-017', 'ko', '건강한 새해 되세요', '올 한 해도 늘 건강하시길 기원합니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-017', 'en', 'A Healthy New Year', 'Wishing you good health all year long.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-017', 'ja', '健康な新年を', '今年も一年、お元気でいらっしゃいますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-017', 'zh', '祝你新年健康', '愿你这一年身体健康。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-017', 'es', 'Un Año Nuevo con salud', 'Te deseo buena salud todo el año.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-017', 'vi', 'Năm mới khỏe mạnh', 'Chúc bạn luôn khỏe mạnh suốt cả năm.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-017', 'pt', 'Um Ano Novo com saúde', 'Desejo muita saúde o ano inteiro.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-017', 'id', 'Tahun Baru yang Sehat', 'Semoga sehat selalu sepanjang tahun.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-017', 'fr', 'Une bonne année en santé', 'Je vous souhaite une bonne santé toute l’année.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-017', 'th', 'ปีใหม่สุขภาพแข็งแรง', 'ขอให้สุขภาพแข็งแรงตลอดทั้งปี')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-017', 'hi', 'स्वस्थ नववर्ष', 'पूरे साल आपकी सेहत अच्छी रहे।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-017', 'tw', '祝你新年健康', '願你這一年身體健康。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-017', 'de', 'Ein gesundes neues Jahr', 'Ich wünsche dir das ganze Jahr über gute Gesundheit.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-017', 'it', 'Un anno nuovo in salute', 'Ti auguro buona salute per tutto l’anno.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-017', 'ru', 'Здоровый Новый год', 'Желаю крепкого здоровья весь год.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-017', 'tr', 'Sağlıklı bir yeni yıl', 'Yıl boyu sana sağlık diliyorum.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-017', 'ms', 'Tahun Baru yang sihat', 'Mendoakan kesihatan yang baik sepanjang tahun.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-017', 'fil', 'Isang malusog na Bagong Taon', 'Nais ko ang mabuting kalusugan mo sa buong taon.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-017', 'bn', 'সুস্থ একটি নতুন বছর', 'সারা বছর আপনার সুস্বাস্থ্য কামনা করি।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-017', 'ar', 'عام جديد صحي', 'أتمنى لك صحة جيدة طوال العام.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('new-year-017', 'background', null, '/cards/theme-ny-goatridge.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('new-year-018', 'new-year', '{"theme":"sunrise","palette":["#FFC3A0","#FFAFBD","#FF8C6B"],"seed":3040896}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'new-year')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('new-year-018', 'ko', '웃음 가득한 새해', '2027년, 매일 웃는 일만 가득하세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-018', 'en', 'A Year Full of Smiles', 'May every day of 2027 bring you a smile.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-018', 'ja', '笑顔あふれる新年', '2027年、毎日が笑顔でいっぱいになりますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-018', 'zh', '笑声满满的新年', '愿2027年每天都有笑容。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-018', 'es', 'Un año lleno de sonrisas', 'Que cada día de 2027 te regale una sonrisa.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-018', 'vi', 'Năm mới tràn tiếng cười', 'Chúc mỗi ngày năm 2027 đều có nụ cười.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-018', 'pt', 'Um ano cheio de sorrisos', 'Que cada dia de 2027 traga um sorriso.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-018', 'id', 'Tahun Penuh Senyum', 'Semoga setiap hari di 2027 membawa senyum.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-018', 'fr', 'Une année pleine de sourires', 'Que chaque jour de 2027 vous apporte un sourire.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-018', 'th', 'ปีใหม่ที่เต็มไปด้วยรอยยิ้ม', 'ขอให้ทุกวันในปี 2027 มีรอยยิ้ม')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-018', 'hi', 'मुस्कानों भरा साल', '2027 का हर दिन आपको मुस्कान दे।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-018', 'tw', '笑聲滿滿的新年', '願2027年每天都有笑容。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-018', 'de', 'Ein Jahr voller Lächeln', 'Jeder Tag 2027 soll dir ein Lächeln bringen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-018', 'it', 'Un anno pieno di sorrisi', 'Che ogni giorno del 2027 ti porti un sorriso.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-018', 'ru', 'Год, полный улыбок', 'Пусть каждый день 2027 года дарит вам улыбку.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-018', 'tr', 'Gülümseme dolu bir yıl', '2027’nin her günü sana bir gülümseme getirsin.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-018', 'ms', 'Tahun penuh senyuman', 'Semoga setiap hari pada 2027 membawa senyuman kepada anda.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-018', 'fil', 'Isang taong puno ng ngiti', 'Nawa''y bawat araw ng 2027 ay magdala sa iyo ng ngiti.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-018', 'bn', 'হাসিতে ভরা একটি বছর', '২০২৭-এর প্রতিটি দিন আপনার জন্য একটি হাসি নিয়ে আসুক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-018', 'ar', 'عام مليء بالابتسامات', 'ليحمل لك كل يوم من 2027 ابتسامة.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('new-year-018', 'background', null, '/cards/theme-ny-confetti.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('new-year-019', 'new-year', '{"theme":"golden","palette":["#FFF6DC","#F2C14E","#B8860B"],"seed":3048815}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'new-year')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('new-year-019', 'ko', '새해 복 가득', '복주머니 가득 행복을 담아 드려요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-019', 'en', 'A Pouch Full of Blessings', 'Sending you a pouch full of happiness.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-019', 'ja', '福いっぱいの新年', '福袋いっぱいの幸せをお届けします。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-019', 'zh', '新年福满满', '送你一个装满幸福的福袋。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-019', 'es', 'Un saco lleno de bendiciones', 'Te envío un saquito lleno de felicidad.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-019', 'vi', 'Năm mới đầy phúc lộc', 'Gửi bạn túi phúc đầy ắp hạnh phúc.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-019', 'pt', 'Uma bolsinha de bênçãos', 'Envio uma bolsinha cheia de felicidade.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-019', 'id', 'Kantong Penuh Berkah', 'Kukirimkan kantong penuh kebahagiaan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-019', 'fr', 'Une bourse pleine de bonheur', 'Je vous envoie une bourse remplie de bonheur.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-019', 'th', 'ปีใหม่โชคดีเต็มถุง', 'ส่งถุงแห่งความสุขเต็มใบให้คุณ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-019', 'hi', 'आशीर्वादों की पोटली', 'खुशियों से भरी पोटली भेज रहे हैं।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-019', 'tw', '新年福滿滿', '送你一個裝滿幸福的福袋。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-019', 'de', 'Ein Beutel voller Segen', 'Ich schicke dir einen Beutel voller Glück.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-019', 'it', 'Un sacchetto pieno di benedizioni', 'Ti mando un sacchetto pieno di felicità.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-019', 'ru', 'Мешочек, полный благословений', 'Посылаю вам мешочек, полный счастья.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-019', 'tr', 'Bereket dolu bir kese', 'Sana mutluluk dolu bir kese gönderiyorum.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-019', 'ms', 'Sebuah kantung penuh keberkatan', 'Menghantar sebuah kantung penuh kebahagiaan kepada anda.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-019', 'fil', 'Isang supot na puno ng biyaya', 'Nagpapadala ng supot na puno ng kaligayahan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-019', 'bn', 'আশীর্বাদে ভরা একটি থলে', 'সুখে ভরা একটি থলে আপনাকে পাঠাচ্ছি।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-019', 'ar', 'كيس مليء بالبركات', 'أرسل لك كيسًا مليئًا بالسعادة.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('new-year-019', 'background', null, '/cards/theme-ny-pouch.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('new-year-020', 'new-year', '{"theme":"flowers","palette":["#FFF1D6","#FFC857","#F28C8C"],"seed":3056734}'::jsonb, '{"font":"noto-sans","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'new-year')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('new-year-020', 'ko', '새해 건배', '새로운 시작을 함께 축하해요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-020', 'en', 'Cheers to the New Year', 'Let us celebrate a fresh start together.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-020', 'ja', '新年に乾杯', '新しい始まりを一緒にお祝いしましょう。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-020', 'zh', '为新年干杯', '让我们一起庆祝新的开始。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-020', 'es', 'Brindemos por el Año Nuevo', 'Celebremos juntos un nuevo comienzo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-020', 'vi', 'Nâng ly mừng năm mới', 'Cùng nhau mừng một khởi đầu mới.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-020', 'pt', 'Um brinde ao Ano Novo', 'Vamos celebrar juntos um novo começo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-020', 'id', 'Bersulang untuk Tahun Baru', 'Mari rayakan awal yang baru bersama.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-020', 'fr', 'Trinquons à la nouvelle année', 'Célébrons ensemble un nouveau départ.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-020', 'th', 'ชนแก้วรับปีใหม่', 'มาฉลองการเริ่มต้นใหม่ด้วยกัน')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-020', 'hi', 'नए साल के नाम', 'आइए, साथ मिलकर नई शुरुआत का जश्न मनाएँ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-020', 'tw', '為新年乾杯', '讓我們一起慶祝新的開始。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-020', 'de', 'Prost aufs neue Jahr', 'Lass uns gemeinsam einen frischen Anfang feiern.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-020', 'it', 'Brindiamo all’anno nuovo', 'Festeggiamo insieme un nuovo inizio.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-020', 'ru', 'За новый год', 'Давайте вместе отметим новое начало.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-020', 'tr', 'Yeni yıla kadeh kaldır', 'Taze bir başlangıcı birlikte kutlayalım.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-020', 'ms', 'Bersulang untuk tahun baharu', 'Mari kita raikan permulaan baharu bersama-sama.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-020', 'fil', 'Cheers sa Bagong Taon', 'Ipagdiwang natin nang magkasama ang bagong simula.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-020', 'bn', 'নতুন বছরের চিয়ার্স', 'আসুন, একসঙ্গে নতুন শুরু উদযাপন করি।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-020', 'ar', 'نخب العام الجديد', 'لنحتفل ببداية جديدة معًا.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('new-year-020', 'background', null, '/cards/theme-ny-plumframe.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('wedding-001', 'wedding', '{"theme":"flowers","palette":["#FFE4EC","#F7A8C0","#E85D8A"],"seed":3096329}'::jsonb, '{"font":"noto-serif","titleSize":80,"bodySize":44,"color":"#2B2116","position":"center","panel":false,"style":"frame"}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('wedding-001', 'ko', '저희 결혼합니다', '2027년 5월 15일 토요일 오후 1시, 행복웨딩홀에서 축복해 주세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-001', 'en', 'We Are Getting Married', 'Please bless us on Saturday, May 15, 2027 at 1 PM, Happiness Wedding Hall.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-001', 'ja', '私たち、結婚します', '2027年5月15日(土)午後1時、ハッピーウェディングホールで祝福してください。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-001', 'zh', '我们要结婚了', '2027年5月15日（星期六）下午1点，诚邀您在幸福婚礼堂为我们祝福。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-001', 'es', 'Nos casamos', 'Acompáñanos el sábado 15 de mayo de 2027 a la 1 p. m. en el Salón Felicidad.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-001', 'vi', 'Chúng tôi kết hôn', 'Xin hãy chúc phúc cho chúng tôi lúc 13 giờ thứ Bảy, 15/5/2027 tại Nhà hàng tiệc cưới Hạnh Phúc.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-001', 'pt', 'Vamos nos casar', 'Abençoe-nos no sábado, 15 de maio de 2027, às 13h, no Salão Felicidade.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-001', 'id', 'Kami Akan Menikah', 'Mohon doa restu pada Sabtu, 15 Mei 2027 pukul 13.00 di Gedung Bahagia.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-001', 'fr', 'Nous nous marions', 'Venez nous bénir le samedi 15 mai 2027 à 13 h, à la salle Bonheur.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-001', 'th', 'เราจะแต่งงานกัน', 'ขอเชิญร่วมอวยพรวันเสาร์ที่ 15 พฤษภาคม 2027 เวลา 13.00 น. ณ ห้องจัดเลี้ยงแฮปปี้')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-001', 'hi', 'हमारी शादी है', 'शनिवार, 15 मई 2027, दोपहर 1 बजे, हैप्पीनेस वेडिंग हॉल में आशीर्वाद देने पधारें।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-001', 'tw', '我們要結婚了', '2027年5月15日（星期六）下午1點，誠邀您在幸福婚禮堂為我們祝福。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-001', 'de', 'Wir heiraten', 'Bitte segnet uns am Samstag, den 15. Mai 2027, um 13 Uhr, Hochzeitssaal „Glück“.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-001', 'it', 'Ci sposiamo', 'Benediteci sabato 15 maggio 2027 alle 13:00, sala ricevimenti Felicità.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-001', 'ru', 'Мы женимся', 'Благословите нас в субботу, 15 мая 2027 года, в 13:00, свадебный зал «Счастье».')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-001', 'tr', 'Evleniyoruz', '15 Mayıs 2027 Cumartesi saat 13.00’te Mutluluk Düğün Salonu’nda bizi kutsayın.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-001', 'ms', 'Kami akan berkahwin', 'Sudilah memberkati kami pada Sabtu, 15 Mei 2027, jam 1 petang, Dewan Perkahwinan Kebahagiaan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-001', 'fil', 'Ikakasal na kami', 'Pagpalain ninyo kami sa Sabado, Mayo 15, 2027, ika-1 ng hapon, Happiness Wedding Hall.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-001', 'bn', 'আমরা বিয়ে করছি', '২০২৭ সালের ১৫ মে শনিবার দুপুর ১টায়, হ্যাপিনেস ওয়েডিং হলে আমাদের আশীর্বাদ করুন।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-001', 'ar', 'سنتزوج', 'باركوا لنا السبت 15 مايو 2027 الساعة 1 ظهرًا، قاعة السعادة للأفراح.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('wedding-001', 'background', null, '/cards/photo-wedding-bouquet.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Photo-style invitation background generated 2026-12-04 via Canva (text-free); commercial use per Canva Content License / AI terms. Senders can replace it with their own photo.')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('wedding-002', 'wedding', '{"theme":"hearts","palette":["#FFE8EE","#FF8FAB","#E63E6D"],"seed":3104248}'::jsonb, '{"font":"noto-serif","titleSize":80,"bodySize":44,"color":"#2B2116","position":"center","panel":false,"style":"frame"}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('wedding-002', 'ko', '결혼식에 초대합니다', '두 사람이 사랑으로 하나 되는 날, 함께해 주세요. 2027년 5월 15일 오후 1시 · 행복웨딩홀')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-002', 'en', 'You Are Invited to Our Wedding', 'Join us as two become one in love. May 15, 2027, 1 PM · Happiness Wedding Hall')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-002', 'ja', '結婚式のご招待', 'ふたりが愛でひとつになる日に、ぜひお越しください。2027年5月15日 午後1時・ハッピーウェディングホール')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-002', 'zh', '婚礼邀请', '在我们因爱结合的日子，敬请光临。2027年5月15日 下午1点 · 幸福婚礼堂')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-002', 'es', 'Te invitamos a nuestra boda', 'Acompáñanos el día en que dos se unen por amor. 15 de mayo de 2027, 1 p. m. · Salón Felicidad')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-002', 'vi', 'Trân trọng kính mời dự lễ cưới', 'Mời bạn đến chung vui trong ngày hai chúng tôi nên duyên. 15/5/2027, 13 giờ · Nhà hàng Hạnh Phúc')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-002', 'pt', 'Convite de casamento', 'Venha celebrar o dia em que dois se tornam um no amor. 15 de maio de 2027, 13h · Salão Felicidade')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-002', 'id', 'Undangan Pernikahan', 'Hadirlah di hari kami bersatu dalam cinta. 15 Mei 2027, 13.00 · Gedung Bahagia')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-002', 'fr', 'Invitation à notre mariage', 'Rejoignez-nous le jour où deux cœurs s''unissent. 15 mai 2027, 13 h · Salle Bonheur')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-002', 'th', 'ขอเชิญร่วมงานแต่งงาน', 'ขอเชิญร่วมยินดีในวันที่เราสองคนรวมเป็นหนึ่งด้วยความรัก 15 พฤษภาคม 2027 เวลา 13.00 น.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-002', 'hi', 'विवाह का निमंत्रण', 'दो दिलों के एक होने के पल में शामिल हों। 15 मई 2027, दोपहर 1 बजे · हैप्पीनेस वेडिंग हॉल')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-002', 'tw', '婚禮邀請', '在我們因愛結合的日子，敬請光臨。2027年5月15日 下午1點 · 幸福婚禮堂')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-002', 'de', 'Du bist zu unserer Hochzeit eingeladen', 'Feiere mit uns, wenn aus zwei eins werden. 15. Mai 2027, 13 Uhr · Hochzeitssaal „Glück“')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-002', 'it', 'Sei invitato al nostro matrimonio', 'Unisciti a noi mentre due diventano uno nell’amore. 15 maggio 2027, ore 13:00 · Sala ricevimenti Felicità')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-002', 'ru', 'Приглашаем вас на нашу свадьбу', 'Будьте с нами, когда двое станут одним в любви. 15 мая 2027, 13:00 · Свадебный зал «Счастье»')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-002', 'tr', 'Düğünümüze davetlisiniz', 'İki kişi bir olurken bize katılın. 15 Mayıs 2027, 13.00 · Mutluluk Düğün Salonu')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-002', 'ms', 'Anda dijemput ke majlis perkahwinan kami', 'Sertailah kami apabila dua menjadi satu dalam cinta. 15 Mei 2027, 1 petang · Dewan Perkahwinan Kebahagiaan')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-002', 'fil', 'Inaanyayahan kayo sa aming kasal', 'Samahan kami habang nagiging isa ang dalawa sa pag-ibig. Mayo 15, 2027, 1 PM · Happiness Wedding Hall')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-002', 'bn', 'আমাদের বিয়েতে আপনি আমন্ত্রিত', 'দুই জন যখন ভালোবাসায় এক হবে, আমাদের সঙ্গে থাকুন। ১৫ মে, ২০২৭, দুপুর ১টা · হ্যাপিনেস ওয়েডিং হল')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-002', 'ar', 'أنتم مدعوون إلى زفافنا', 'شاركونا لحظة يصبح فيها اثنان واحدًا في الحب. 15 مايو 2027، 1 ظهرًا · قاعة السعادة للأفراح')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('wedding-002', 'background', null, '/cards/photo-wedding-garden.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Photo-style invitation background generated 2026-12-04 via Canva (text-free); commercial use per Canva Content License / AI terms. Senders can replace it with their own photo.')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('first-birthday-001', 'first-birthday', '{"theme":"cake","palette":["#FFF0F5","#FFB6C1","#8E7CC3"],"seed":3112167}'::jsonb, '{"font":"noto-serif","titleSize":80,"bodySize":44,"color":"#2B2116","position":"center","panel":false,"style":"frame"}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-001', 'ko', '돌잔치에 초대합니다', '우리 아기의 첫 생일을 함께 축하해 주세요. 2027년 3월 20일 낮 12시 · 행복뷔페')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-001', 'en', 'First Birthday Party', 'Please celebrate our baby''s first birthday with us. March 20, 2027, 12 PM · Happiness Buffet')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-001', 'ja', '1歳の誕生日会のご招待', '赤ちゃんの初めての誕生日を一緒にお祝いしてください。2027年3月20日 正午・ハッピービュッフェ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-001', 'zh', '周岁宴邀请', '请和我们一起庆祝宝宝的第一个生日。2027年3月20日 中午12点 · 幸福自助餐厅')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-001', 'es', 'Primer cumpleaños', 'Celebra con nosotros el primer cumpleaños de nuestro bebé. 20 de marzo de 2027, 12 h · Buffet Felicidad')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-001', 'vi', 'Mời dự tiệc thôi nôi', 'Mời bạn cùng mừng sinh nhật đầu tiên của bé. 20/3/2027, 12 giờ trưa · Nhà hàng Hạnh Phúc')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-001', 'pt', 'Primeiro aniversário', 'Comemore conosco o primeiro aniversário do nosso bebê. 20 de março de 2027, 12h · Buffet Felicidade')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-001', 'id', 'Undangan Ulang Tahun Pertama', 'Rayakan ulang tahun pertama buah hati kami bersama kami. 20 Maret 2027, 12.00 · Restoran Bahagia')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-001', 'fr', 'Premier anniversaire', 'Fêtez avec nous le premier anniversaire de notre bébé. 20 mars 2027, 12 h · Buffet Bonheur')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-001', 'th', 'ขอเชิญร่วมงานวันเกิดครบ 1 ขวบ', 'มาร่วมฉลองวันเกิดปีแรกของลูกน้อยกับเรา 20 มีนาคม 2027 เวลา 12.00 น. · ร้านแฮปปี้บุฟเฟต์')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-001', 'hi', 'पहले जन्मदिन का उत्सव', 'हमारे शिशु के पहले जन्मदिन पर पधारें। 20 मार्च 2027, दोपहर 12 बजे · हैप्पीनेस बुफ़े')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-001', 'tw', '週歲宴邀請', '請和我們一起慶祝寶寶的第一個生日。2027年3月20日 中午12點 · 幸福自助餐廳')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-001', 'de', 'Feier zum ersten Geburtstag', 'Bitte feiert mit uns den ersten Geburtstag unseres Babys. 20. März 2027, 12 Uhr · Buffet „Glück“')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-001', 'it', 'Festa del primo compleanno', 'Festeggiate con noi il primo compleanno del nostro bambino. 20 marzo 2027, ore 12:00 · Buffet Felicità')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-001', 'ru', 'Праздник первого дня рождения', 'Отпразднуйте с нами первый день рождения нашего малыша. 20 марта 2027, 12:00 · Буфет «Счастье»')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-001', 'tr', 'İlk yaş günü partisi', 'Bebeğimizin ilk yaş gününü bizimle kutlayın. 20 Mart 2027, 12.00 · Mutluluk Büfe')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-001', 'ms', 'Majlis hari lahir pertama', 'Sudilah meraikan hari lahir pertama bayi kami bersama kami. 20 Mac 2027, 12 tengah hari · Bufet Kebahagiaan')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-001', 'fil', 'Party sa unang kaarawan', 'Pakisamahan kami sa pagdiriwang ng unang kaarawan ng aming baby. Marso 20, 2027, 12 PM · Happiness Buffet')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-001', 'bn', 'প্রথম জন্মদিনের অনুষ্ঠান', 'আমাদের শিশুর প্রথম জন্মদিন আমাদের সঙ্গে উদযাপন করুন। ২০ মার্চ, ২০২৭, দুপুর ১২টা · হ্যাপিনেস বুফে')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-001', 'ar', 'حفل عيد الميلاد الأول', 'احتفلوا معنا بعيد ميلاد طفلنا الأول. 20 مارس 2027، 12 ظهرًا · مطعم السعادة')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('first-birthday-001', 'background', null, '/cards/photo-dol-cake.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Photo-style invitation background generated 2026-12-04 via Canva (text-free); commercial use per Canva Content License / AI terms. Senders can replace it with their own photo.')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('first-birthday-002', 'first-birthday', '{"theme":"flowers","palette":["#FFF1D6","#FFC857","#F28C8C"],"seed":3120086}'::jsonb, '{"font":"noto-serif","titleSize":80,"bodySize":44,"color":"#2B2116","position":"center","panel":false,"style":"frame"}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-002', 'ko', '첫 번째 생일', '건강하게 자라 준 우리 아기의 돌잔치에 초대합니다. 2027년 3월 20일 낮 12시')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-002', 'en', 'Our Baby Turns One', 'You are invited to the first birthday party of our healthy, growing baby. March 20, 2027, 12 PM')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-002', 'ja', 'はじめての誕生日', 'すくすく育ったわが子の1歳の誕生日会にご招待します。2027年3月20日 正午')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-002', 'zh', '第一个生日', '诚邀您参加健康成长的宝宝的周岁宴。2027年3月20日 中午12点')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-002', 'es', 'Nuestro bebé cumple un año', 'Te invitamos al primer cumpleaños de nuestro bebé, que crece sano. 20 de marzo de 2027, 12 h')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-002', 'vi', 'Sinh nhật đầu tiên', 'Trân trọng kính mời dự tiệc thôi nôi của bé yêu khỏe mạnh. 20/3/2027, 12 giờ trưa')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-002', 'pt', 'Nosso bebê faz um ano', 'Convidamos você para o primeiro aniversário do nosso bebê, que cresce com saúde. 20 de março de 2027, 12h')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-002', 'id', 'Ulang Tahun Pertama', 'Kami mengundang Anda ke ulang tahun pertama buah hati kami yang tumbuh sehat. 20 Maret 2027, 12.00')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-002', 'fr', 'Notre bébé a un an', 'Nous vous invitons au premier anniversaire de notre bébé qui grandit en bonne santé. 20 mars 2027, 12 h')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-002', 'th', 'วันเกิดปีแรก', 'ขอเชิญร่วมงานวันเกิดครบ 1 ขวบของลูกน้อยที่เติบโตแข็งแรง 20 มีนาคม 2027 เวลา 12.00 น.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-002', 'hi', 'हमारा शिशु एक साल का हुआ', 'हमारे स्वस्थ, बढ़ते शिशु के पहले जन्मदिन पर आप आमंत्रित हैं। 20 मार्च 2027, दोपहर 12 बजे')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-002', 'tw', '第一個生日', '誠邀您參加健康成長的寶寶的週歲宴。2027年3月20日 中午12點')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-002', 'de', 'Unser Baby wird eins', 'Du bist zur Feier des ersten Geburtstags unseres gesunden, wachsenden Babys eingeladen. 20. März 2027, 12 Uhr')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-002', 'it', 'Il nostro bambino compie un anno', 'Sei invitato alla festa del primo compleanno del nostro bambino sano e in crescita. 20 marzo 2027, ore 12:00')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-002', 'ru', 'Нашему малышу исполняется год', 'Приглашаем вас на первый день рождения нашего здорового, растущего малыша. 20 марта 2027, 12:00')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-002', 'tr', 'Bebeğimiz bir yaşına giriyor', 'Sağlıkla büyüyen bebeğimizin ilk yaş günü partisine davetlisiniz. 20 Mart 2027, 12.00')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-002', 'ms', 'Bayi kami berusia setahun', 'Anda dijemput ke majlis hari lahir pertama bayi kami yang sihat dan membesar. 20 Mac 2027, 12 tengah hari')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-002', 'fil', 'Isang taon na ang aming baby', 'Inaanyayahan kayo sa unang kaarawan ng aming malusog at lumalaking baby. Marso 20, 2027, 12 PM')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-002', 'bn', 'আমাদের শিশুর এক বছর পূর্ণ', 'আমাদের সুস্থ, বেড়ে ওঠা শিশুর প্রথম জন্মদিনের অনুষ্ঠানে আপনি আমন্ত্রিত। ২০ মার্চ, ২০২৭, দুপুর ১২টা')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-002', 'ar', 'طفلنا يبلغ عامه الأول', 'أنتم مدعوون إلى حفل عيد ميلاد طفلنا الأول الذي ينمو بصحة جيدة. 20 مارس 2027، 12 ظهرًا')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('first-birthday-002', 'background', null, '/cards/photo-dol-table.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Photo-style invitation background generated 2026-12-04 via Canva (text-free); commercial use per Canva Content License / AI terms. Senders can replace it with their own photo.')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('season-004', 'season', '{"theme":"golden","palette":["#2B2116","#E9A23B","#FFD27A"],"seed":3128005}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'holiday')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('season-004', 'ko', '즐거운 명절 보내세요', '가족과 함께 따뜻하고 넉넉한 명절 되세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-004', 'en', 'Happy Holidays', 'Have a warm and plentiful holiday with your family.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-004', 'ja', '楽しい連休を', 'ご家族とあたたかく豊かな連休をお過ごしください。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-004', 'zh', '节日快乐', '愿您与家人共度温暖丰盈的佳节。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-004', 'es', 'Felices fiestas', 'Que pases unas fiestas cálidas y abundantes en familia.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-004', 'vi', 'Chúc ngày lễ vui vẻ', 'Chúc bạn có kỳ nghỉ lễ ấm áp, đủ đầy bên gia đình.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-004', 'pt', 'Boas festas', 'Tenha um feriado acolhedor e farto com a sua família.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-004', 'id', 'Selamat Hari Raya', 'Semoga hari raya Anda hangat dan berlimpah bersama keluarga.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-004', 'fr', 'Bonnes fêtes', 'Passez des fêtes chaleureuses et généreuses en famille.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-004', 'th', 'สุขสันต์วันหยุดเทศกาล', 'ขอให้มีวันหยุดที่อบอุ่นและอิ่มเอมกับครอบครัว')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-004', 'hi', 'त्योहार की शुभकामनाएँ', 'परिवार के साथ गर्मजोशी भरा, भरपूर त्योहार मनाएँ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-004', 'tw', '節日快樂', '願您與家人共度溫暖豐盈的佳節。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-004', 'de', 'Schöne Feiertage', 'Hab warme und reichhaltige Feiertage mit deiner Familie.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-004', 'it', 'Buone feste', 'Passa feste calde e abbondanti con la tua famiglia.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-004', 'ru', 'Счастливых праздников', 'Проведите тёплые и щедрые праздники с семьёй.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-004', 'tr', 'İyi bayramlar', 'Ailenle sıcak ve bereketli bir tatil geçir.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-004', 'ms', 'Selamat bercuti', 'Nikmati cuti yang hangat dan melimpah bersama keluarga.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-004', 'fil', 'Maligayang bakasyon', 'Magkaroon ng mainit at masaganang bakasyon kasama ang pamilya.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-004', 'bn', 'শুভ ছুটি', 'পরিবারের সঙ্গে উষ্ণ ও প্রাচুর্যে ভরা ছুটি কাটান।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-004', 'ar', 'عطلة سعيدة', 'أتمنى لك عطلة دافئة ووافرة مع عائلتك.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('season-004', 'background', null, '/cards/theme-season2-hanok.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('season-005', 'season', '{"theme":"snow","palette":["#EAF4FF","#B8D8F8","#2C5F8A"],"seed":3135924}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'holiday')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('season-005', 'ko', '풍성한 한가위 되세요', '보름달처럼 둥글고 넉넉한 마음 가득하시길 바랍니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-005', 'en', 'Have a Bountiful Harvest Festival', 'May your heart be full and round like the full moon.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-005', 'ja', '実り豊かな秋夕を', '満月のように丸く豊かな心で満たされますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-005', 'zh', '中秋丰盈', '愿您的心像满月一样圆满富足。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-005', 'es', 'Feliz fiesta de la cosecha', 'Que tu corazón esté lleno y redondo como la luna llena.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-005', 'vi', 'Chúc Trung thu sung túc', 'Chúc lòng bạn tròn đầy như trăng rằm.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-005', 'pt', 'Feliz festa da colheita', 'Que seu coração esteja cheio e redondo como a lua cheia.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-005', 'id', 'Selamat Festival Panen', 'Semoga hati Anda penuh dan bulat seperti bulan purnama.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-005', 'fr', 'Belle fête des récoltes', 'Que votre cœur soit plein et rond comme la pleine lune.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-005', 'th', 'ขอให้มีเทศกาลเก็บเกี่ยวที่อุดมสมบูรณ์', 'ขอให้หัวใจเต็มเปี่ยมและกลมกลืนดั่งพระจันทร์เต็มดวง')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-005', 'hi', 'फ़सल उत्सव की शुभकामनाएँ', 'आपका मन पूरे चाँद जैसा भरा-पूरा रहे।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-005', 'tw', '中秋豐盈', '願您的心像滿月一樣圓滿富足。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-005', 'de', 'Ein reiches Erntefest', 'Dein Herz soll voll und rund sein wie der Vollmond.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-005', 'it', 'Una festa del raccolto abbondante', 'Che il tuo cuore sia pieno e rotondo come la luna piena.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-005', 'ru', 'Богатого праздника урожая', 'Пусть ваше сердце будет полным и круглым, как полная луна.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-005', 'tr', 'Bereketli bir hasat bayramı', 'Kalbin dolunay gibi dolu ve yuvarlak olsun.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-005', 'ms', 'Perayaan menuai yang melimpah', 'Semoga hati anda penuh dan bulat seperti bulan purnama.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-005', 'fil', 'Isang masaganang pista ng ani', 'Nawa''y mapuno at maging bilog ang puso mo tulad ng kabilugan ng buwan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-005', 'bn', 'প্রাচুর্যে ভরা ফসল উৎসব', 'আপনার হৃদয় পূর্ণিমার চাঁদের মতো পূর্ণ ও গোল হোক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-005', 'ar', 'عيد حصاد وفير', 'ليمتلئ قلبك مستديرًا كالبدر.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('season-005', 'background', null, '/cards/theme-season2-moon.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('season-006', 'season', '{"theme":"leaves","palette":["#EAF7E5","#8BC34A","#4C8C2B"],"seed":3143843}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'holiday')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('season-006', 'ko', '복 많이 받으세요', '새해에는 좋은 일만 가득하길 기원합니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-006', 'en', 'Wishing You Many Blessings', 'May the new year bring you nothing but good things.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-006', 'ja', '福がたくさん訪れますように', '新しい年が良いことでいっぱいになりますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-006', 'zh', '福气满满', '愿新的一年好事连连。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-006', 'es', 'Muchas bendiciones', 'Que el nuevo año te traiga solo cosas buenas.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-006', 'vi', 'Chúc bạn nhiều phúc lành', 'Chúc năm mới chỉ toàn điều tốt đẹp.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-006', 'pt', 'Muitas bênçãos', 'Que o novo ano traga somente coisas boas.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-006', 'id', 'Semoga Penuh Berkah', 'Semoga tahun baru hanya membawa hal-hal baik.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-006', 'fr', 'Plein de bonheur', 'Que la nouvelle année ne vous apporte que de bonnes choses.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-006', 'th', 'ขอให้ได้รับพรมากมาย', 'ขอให้ปีใหม่มีแต่สิ่งดี ๆ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-006', 'hi', 'ढेरों आशीर्वाद', 'नया साल आपके लिए सिर्फ़ अच्छा लेकर आए।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-006', 'tw', '福氣滿滿', '願新的一年好事連連。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-006', 'de', 'Ich wünsche dir viel Segen', 'Das neue Jahr soll dir nur Gutes bringen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-006', 'it', 'Ti auguro tante benedizioni', 'Che il nuovo anno ti porti solo cose belle.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-006', 'ru', 'Желаю вам множества благословений', 'Пусть новый год принесёт вам только хорошее.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-006', 'tr', 'Sana pek çok bereket diliyorum', 'Yeni yıl sana yalnızca güzellikler getirsin.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-006', 'ms', 'Semoga anda mendapat banyak keberkatan', 'Semoga tahun baharu membawa hanya perkara baik kepada anda.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-006', 'fil', 'Nais ko ang maraming biyaya mo', 'Nawa''y puro magagandang bagay ang dalhin ng bagong taon.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-006', 'bn', 'অনেক আশীর্বাদ কামনা করি', 'নতুন বছর আপনার জন্য শুধু ভালো কিছুই নিয়ে আসুক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-006', 'ar', 'أتمنى لك بركات كثيرة', 'ليحمل لك العام الجديد كل خير.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('season-006', 'background', null, '/cards/theme-season2-plumpouch.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('season-007', 'season', '{"theme":"golden","palette":["#FFF6DC","#F2C14E","#B8860B"],"seed":3151762}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'holiday')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('season-007', 'ko', '따뜻한 연말 보내세요', '한 해 동안 고마웠어요. 행복한 연말 되세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-007', 'en', 'Warm Year-End Wishes', 'Thank you for this year. Have a happy end of the year.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-007', 'ja', 'あたたかい年末を', '一年間ありがとうございました。幸せな年末をお過ごしください。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-007', 'zh', '温暖的年末', '感谢这一年的陪伴，祝您年末幸福。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-007', 'es', 'Feliz fin de año', 'Gracias por este año. Que tengas un cálido fin de año.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-007', 'vi', 'Chúc cuối năm ấm áp', 'Cảm ơn bạn suốt một năm qua. Chúc cuối năm hạnh phúc.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-007', 'pt', 'Feliz fim de ano', 'Obrigado por este ano. Tenha um fim de ano feliz e acolhedor.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-007', 'id', 'Selamat Akhir Tahun', 'Terima kasih untuk tahun ini. Semoga akhir tahun Anda bahagia.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-007', 'fr', 'Douce fin d’année', 'Merci pour cette année. Passez une heureuse fin d’année.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-007', 'th', 'ขอให้ช่วงสิ้นปีอบอุ่น', 'ขอบคุณสำหรับตลอดปีที่ผ่านมา ขอให้มีความสุขช่วงสิ้นปี')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-007', 'hi', 'साल के अंत की शुभकामनाएँ', 'इस साल के लिए धन्यवाद। साल का अंत खुशनुमा हो।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-007', 'tw', '溫暖的年末', '感謝這一年的陪伴，祝您年末幸福。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-007', 'de', 'Herzliche Jahresendwünsche', 'Danke für dieses Jahr. Hab einen schönen Jahresausklang.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-007', 'it', 'Calorosi auguri di fine anno', 'Grazie per quest’anno. Passa una felice fine d’anno.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-007', 'ru', 'Тёплые пожелания к концу года', 'Спасибо за этот год. Счастливого завершения года.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-007', 'tr', 'Sıcak yıl sonu dilekleri', 'Bu yıl için teşekkürler. Mutlu bir yıl sonu geçir.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-007', 'ms', 'Ucapan hangat hujung tahun', 'Terima kasih untuk tahun ini. Semoga hujung tahun anda bahagia.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-007', 'fil', 'Mainit na bati sa katapusan ng taon', 'Salamat sa taong ito. Magkaroon ng masayang pagtatapos ng taon.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-007', 'bn', 'বছরশেষের উষ্ণ শুভেচ্ছা', 'এ বছরের জন্য ধন্যবাদ। বছরের শেষটা সুখে কাটুক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-007', 'ar', 'أطيب تمنيات نهاية العام', 'شكرًا على هذا العام. أتمنى لك نهاية سعيدة للعام.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('season-007', 'background', null, '/cards/theme-season2-xmasribbon.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('season-008', 'season', '{"theme":"snow","palette":["#EAF4FF","#B8D8F8","#2C5F8A"],"seed":3159681}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'holiday')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('season-008', 'ko', '축하합니다', '특별한 날, 반짝이는 기쁨이 함께하길 바랍니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-008', 'en', 'Celebrate!', 'May sparkling joy be with you on this special day.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-008', 'ja', 'おめでとうございます', '特別な日に、きらめく喜びがありますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-008', 'zh', '恭喜恭喜', '愿闪耀的喜悦伴您度过这特别的日子。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-008', 'es', '¡A celebrar!', 'Que una alegría brillante te acompañe en este día especial.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-008', 'vi', 'Chúc mừng', 'Chúc niềm vui lấp lánh bên bạn trong ngày đặc biệt này.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-008', 'pt', 'Vamos celebrar!', 'Que uma alegria brilhante esteja com você neste dia especial.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-008', 'id', 'Selamat Merayakan', 'Semoga kebahagiaan berkilau menyertai Anda di hari istimewa ini.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-008', 'fr', 'Félicitations', 'Que la joie scintille pour vous en ce jour spécial.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-008', 'th', 'ขอแสดงความยินดี', 'ขอให้ความสุขที่เปล่งประกายอยู่กับคุณในวันพิเศษนี้')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-008', 'hi', 'जश्न मनाइए!', 'इस ख़ास दिन पर जगमगाती खुशी आपके साथ रहे।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-008', 'tw', '恭喜恭喜', '願閃耀的喜悅伴您度過這特別的日子。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-008', 'de', 'Feiern wir!', 'Funkelnde Freude soll dich an diesem besonderen Tag begleiten.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-008', 'it', 'Festeggiamo!', 'Che una gioia scintillante sia con te in questo giorno speciale.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-008', 'ru', 'Празднуем!', 'Пусть сверкающая радость будет с вами в этот особенный день.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-008', 'tr', 'Kutlayalım!', 'Bu özel günde parıldayan sevinç seninle olsun.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-008', 'ms', 'Mari meraikan!', 'Semoga kegembiraan berkilauan bersama anda pada hari istimewa ini.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-008', 'fil', 'Magdiwang tayo!', 'Nawa''y sumaiyo ang kumikinang na saya sa espesyal na araw na ito.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-008', 'bn', 'উদযাপন করুন!', 'এই বিশেষ দিনে ঝলমলে আনন্দ আপনার সঙ্গে থাকুক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-008', 'ar', 'احتفل!', 'لتكن معك فرحة متلألئة في هذا اليوم المميز.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('season-008', 'background', null, '/cards/theme-season2-fireworks.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('season-009', 'season', '{"theme":"leaves","palette":["#FFF4E0","#F2A65A","#C0392B"],"seed":3167600}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'holiday')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('season-009', 'ko', '부처님 오신 날을 축하합니다', '자비와 평안이 늘 함께하길 바랍니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-009', 'en', 'Happy Buddha''s Birthday', 'May compassion and peace always be with you.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-009', 'ja', 'お釈迦様の誕生日おめでとうございます', '慈悲と安らぎがいつも共にありますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-009', 'zh', '佛诞快乐', '愿慈悲与平安常伴您左右。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-009', 'es', 'Feliz cumpleaños de Buda', 'Que la compasión y la paz te acompañen siempre.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-009', 'vi', 'Mừng Đại lễ Phật đản', 'Chúc từ bi và bình an luôn ở bên bạn.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-009', 'pt', 'Feliz aniversário de Buda', 'Que a compaixão e a paz estejam sempre com você.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-009', 'id', 'Selamat Hari Waisak', 'Semoga welas asih dan kedamaian selalu menyertai Anda.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-009', 'fr', 'Joyeux anniversaire de Bouddha', 'Que la compassion et la paix vous accompagnent toujours.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-009', 'th', 'สุขสันต์วันวิสาขบูชา', 'ขอให้ความเมตตาและความสงบอยู่กับคุณเสมอ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-009', 'hi', 'बुद्ध पूर्णिमा की शुभकामनाएँ', 'करुणा और शांति सदा आपके साथ रहें।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-009', 'tw', '佛誕快樂', '願慈悲與平安常伴您左右。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-009', 'de', 'Frohes Buddha-Geburtstagsfest', 'Mitgefühl und Frieden sollen immer bei dir sein.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-009', 'it', 'Buon compleanno di Buddha', 'Che compassione e pace siano sempre con te.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-009', 'ru', 'С днём рождения Будды', 'Пусть сострадание и мир всегда будут с вами.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-009', 'tr', 'Mutlu Buda’nın doğum günü', 'Şefkat ve huzur hep seninle olsun.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-009', 'ms', 'Selamat Hari Lahir Buddha', 'Semoga belas kasihan dan kedamaian sentiasa bersama anda.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-009', 'fil', 'Maligayang kaarawan ni Buddha', 'Nawa''y laging sumaiyo ang habag at kapayapaan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-009', 'bn', 'শুভ বুদ্ধ জন্মদিন', 'করুণা ও শান্তি সবসময় আপনার সঙ্গে থাকুক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-009', 'ar', 'عيد بوذا سعيد', 'لتكن الرحمة والسلام معك دائمًا.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('season-009', 'background', null, '/cards/theme-season2-lanterns.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('season-010', 'season', '{"theme":"golden","palette":["#2B2116","#E9A23B","#FFD27A"],"seed":3175519}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'holiday')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('season-010', 'ko', '넉넉한 가을 되세요', '결실의 계절, 마음도 풍성하시길 바랍니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-010', 'en', 'Have a Plentiful Autumn', 'In this season of harvest, may your heart be rich too.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-010', 'ja', '実りの秋を', '実りの季節、心も豊かでありますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-010', 'zh', '丰收的秋天', '在这收获的季节，愿您的心也丰盈满满。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-010', 'es', 'Feliz otoño abundante', 'En esta estación de cosecha, que tu corazón también se llene.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-010', 'vi', 'Chúc mùa thu đủ đầy', 'Mùa của trái ngọt, chúc lòng bạn cũng thật sung túc.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-010', 'pt', 'Um outono farto', 'Nesta estação de colheita, que seu coração também transborde.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-010', 'id', 'Selamat Musim Gugur', 'Di musim panen ini, semoga hati Anda pun berlimpah.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-010', 'fr', 'Bel automne généreux', 'En cette saison des récoltes, que votre cœur soit comblé.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-010', 'th', 'ขอให้ฤดูใบไม้ร่วงอุดมสมบูรณ์', 'ในฤดูแห่งการเก็บเกี่ยว ขอให้หัวใจอิ่มเอมเช่นกัน')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-010', 'hi', 'भरपूर पतझड़', 'फ़सल के इस मौसम में आपका मन भी समृद्ध हो।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-010', 'tw', '豐收的秋天', '在這收穫的季節，願您的心也豐盈滿滿。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-010', 'de', 'Einen reichen Herbst', 'In dieser Erntezeit soll auch dein Herz reich sein.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-010', 'it', 'Un autunno abbondante', 'In questa stagione del raccolto, che anche il tuo cuore sia ricco.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-010', 'ru', 'Щедрой осени', 'В этот сезон урожая пусть и ваше сердце будет богатым.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-010', 'tr', 'Bereketli bir sonbahar', 'Bu hasat mevsiminde kalbin de zengin olsun.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-010', 'ms', 'Semoga musim luruh anda melimpah', 'Pada musim menuai ini, semoga hati anda turut kaya.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-010', 'fil', 'Magkaroon ng masaganang taglagas', 'Sa panahong ito ng ani, nawa''y yumaman din ang puso mo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-010', 'bn', 'সমৃদ্ধ একটি শরৎ কাটুক', 'এই ফসলের ঋতুতে আপনার হৃদয়ও সমৃদ্ধ হোক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('season-010', 'ar', 'خريف وفير', 'في موسم الحصاد هذا، ليكن قلبك غنيًا أيضًا.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('season-010', 'background', null, '/cards/theme-season2-persimmon.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('seasons-009', 'seasons', '{"theme":"flowers","palette":["#EEE6FF","#B79CFF","#F6A6C9"],"seed":3183438}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('seasons-009', 'ko', '봄날의 인사', '벚꽃 흩날리는 봄날, 당신의 하루도 꽃처럼 피어나길.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-009', 'en', 'Spring Greetings', 'On this day of falling cherry blossoms, may your day bloom like a flower.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-009', 'ja', '春のごあいさつ', '桜舞う春の日、あなたの一日も花のように咲きますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-009', 'zh', '春日问候', '樱花飘落的春日，愿您的每一天都如花绽放。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-009', 'es', 'Saludos de primavera', 'En este día de cerezos en flor, que tu día florezca como una flor.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-009', 'vi', 'Lời chào mùa xuân', 'Ngày xuân hoa anh đào bay, chúc ngày của bạn nở rộ như hoa.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-009', 'pt', 'Saudações de primavera', 'Neste dia de cerejeiras em flor, que seu dia floresça como uma flor.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-009', 'id', 'Salam Musim Semi', 'Di hari bunga sakura berguguran, semoga hari Anda mekar seperti bunga.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-009', 'fr', 'Salut printanier', 'Sous les cerisiers en fleurs, que votre journée s’épanouisse comme une fleur.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-009', 'th', 'สวัสดีฤดูใบไม้ผลิ', 'ในวันที่ดอกซากุระโปรยปราย ขอให้วันของคุณเบ่งบานดั่งดอกไม้')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-009', 'hi', 'वसंत का नमस्कार', 'झरते फूलों के इस दिन आपका दिन फूल सा खिले।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-009', 'tw', '春日問候', '櫻花飄落的春日，願您的每一天都如花綻放。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-009', 'de', 'Frühlingsgrüße', 'An diesem Tag der fallenden Kirschblüten soll dein Tag wie eine Blume erblühen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-009', 'it', 'Saluti di primavera', 'In questo giorno di petali di ciliegio, che la tua giornata sbocci come un fiore.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-009', 'ru', 'Весенние приветствия', 'В этот день падающих лепестков сакуры пусть ваш день расцветёт, как цветок.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-009', 'tr', 'Bahar selamları', 'Kiraz çiçeklerinin döküldüğü bu günde günün çiçek gibi açsın.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-009', 'ms', 'Salam musim bunga', 'Pada hari kelopak sakura gugur ini, semoga hari anda mekar seperti bunga.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-009', 'fil', 'Bati sa tagsibol', 'Sa araw na ito ng nalalaglag na bulaklak ng cherry, nawa''y mamukadkad ang araw mo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-009', 'bn', 'বসন্তের শুভেচ্ছা', 'চেরি ফুল ঝরার এই দিনে আপনার দিন ফুলের মতো ফুটে উঠুক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-009', 'ar', 'تحية الربيع', 'في يوم تساقط أزهار الكرز، ليتفتح يومك كالزهرة.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('seasons-009', 'background', null, '/cards/theme-seasons2-cherry.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('seasons-010', 'seasons', '{"theme":"sea","palette":["#D8F1FF","#7FC8F8","#2E86C1"],"seed":3191357}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('seasons-010', 'ko', '시원한 여름 보내세요', '해바라기처럼 환하게 웃는 여름 되세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-010', 'en', 'Have a Cool Summer', 'May your summer be bright and smiling like a sunflower.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-010', 'ja', '涼やかな夏を', 'ひまわりのように明るく笑う夏になりますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-010', 'zh', '清凉一夏', '愿您的夏天像向日葵一样灿烂微笑。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-010', 'es', 'Feliz verano fresco', 'Que tu verano sea luminoso y sonriente como un girasol.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-010', 'vi', 'Chúc mùa hè mát mẻ', 'Chúc mùa hè rạng rỡ, tươi cười như hoa hướng dương.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-010', 'pt', 'Um verão refrescante', 'Que seu verão seja luminoso e sorridente como um girassol.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-010', 'id', 'Selamat Musim Panas', 'Semoga musim panas Anda cerah dan ceria seperti bunga matahari.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-010', 'fr', 'Bel été rafraîchissant', 'Que votre été soit lumineux et souriant comme un tournesol.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-010', 'th', 'ขอให้ฤดูร้อนสดชื่น', 'ขอให้ฤดูร้อนสดใสและยิ้มแย้มดั่งดอกทานตะวัน')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-010', 'hi', 'ठंडी-ठंडी गर्मी हो', 'आपकी गर्मी सूरजमुखी जैसी उजली और मुस्कुराती हो।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-010', 'tw', '清涼一夏', '願您的夏天像向日葵一樣燦爛微笑。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-010', 'de', 'Hab einen kühlen Sommer', 'Dein Sommer soll hell und lächelnd sein wie eine Sonnenblume.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-010', 'it', 'Passa un’estate fresca', 'Che la tua estate sia luminosa e sorridente come un girasole.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-010', 'ru', 'Прохладного лета', 'Пусть ваше лето будет ярким и улыбчивым, как подсолнух.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-010', 'tr', 'Serin bir yaz geçir', 'Yazın ayçiçeği gibi parlak ve gülümseyen olsun.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-010', 'ms', 'Semoga musim panas anda sejuk', 'Semoga musim panas anda cerah dan tersenyum seperti bunga matahari.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-010', 'fil', 'Magkaroon ng malamig na tag-init', 'Nawa''y maging maliwanag at nakangiti ang tag-init mo tulad ng sunflower.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-010', 'bn', 'শীতল একটি গ্রীষ্ম কাটুক', 'আপনার গ্রীষ্ম সূর্যমুখীর মতো উজ্জ্বল ও হাস্যোজ্জ্বল হোক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('seasons-010', 'ar', 'صيف منعش', 'ليكن صيفك مشرقًا مبتسمًا كعباد الشمس.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('seasons-010', 'background', null, '/cards/theme-seasons2-sunflower.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('lunar-new-year-009', 'lunar-new-year', '{"theme":"golden","palette":["#FFF6DC","#F2C14E","#B8860B"],"seed":3199276}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'lunar-new-year')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-009', 'ko', '까치가 전하는 새해 소식', '반가운 까치 소리처럼 기쁜 일이 찾아오길 바랍니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-009', 'en', 'New Year News from the Magpie', 'Like the cheerful call of a magpie, may joyful news come your way.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-009', 'ja', 'カササギが運ぶ新年の便り', 'うれしいカササギの声のように、喜ばしいことが訪れますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-009', 'zh', '喜鹊报新春', '愿喜事如喜鹊欢鸣般来到您身边。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-009', 'es', 'Noticias de año nuevo de la urraca', 'Como el alegre canto de la urraca, que te lleguen buenas noticias.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-009', 'vi', 'Chim khách báo tin năm mới', 'Như tiếng chim khách vui tai, chúc niềm vui gõ cửa nhà bạn.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-009', 'pt', 'Notícias de ano-novo da pega', 'Como o canto alegre da pega, que boas notícias cheguem até você.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-009', 'id', 'Kabar Tahun Baru dari Burung Murai', 'Seperti kicau murai yang riang, semoga kabar gembira datang kepada Anda.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-009', 'fr', 'La pie annonce la nouvelle année', 'Comme le chant joyeux de la pie, que de bonnes nouvelles vous arrivent.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-009', 'th', 'นกสาลิกาส่งข่าวปีใหม่', 'ขอให้ข่าวดีมาถึงคุณ ดั่งเสียงร้องของนกสาลิกาที่น่ายินดี')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-009', 'hi', 'नववर्ष की शुभ ख़बर', 'चिड़ियों की चहचहाहट की तरह खुशख़बरी आपके पास आए।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-009', 'tw', '喜鵲報新春', '願喜事如喜鵲歡鳴般來到您身邊。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-009', 'de', 'Neujahrsnachricht von der Elster', 'Wie der fröhliche Ruf einer Elster soll dich freudige Nachricht erreichen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-009', 'it', 'Notizie di Capodanno dalla gazza', 'Come il canto allegro di una gazza, ti arrivi una notizia gioiosa.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-009', 'ru', 'Новогодняя весть от сороки', 'Как весёлый крик сороки, пусть к вам придут радостные вести.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-009', 'tr', 'Saksağandan yeni yıl müjdesi', 'Bir saksağanın neşeli sesi gibi sevinçli haberler sana ulaşsın.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-009', 'ms', 'Berita Tahun Baru daripada burung murai', 'Seperti kicauan ceria burung murai, semoga berita gembira datang kepada anda.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-009', 'fil', 'Balita ng Bagong Taon mula sa magpie', 'Tulad ng masayang huni ng magpie, nawa''y dumating sa iyo ang masayang balita.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-009', 'bn', 'ম্যাগপাইয়ের নববর্ষের সংবাদ', 'ম্যাগপাইয়ের আনন্দময় ডাকের মতো সুখবর আপনার কাছে আসুক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-009', 'ar', 'أخبار العام الجديد من العقعق', 'كنداء العقعق المرح، لتصلك أخبار سارة.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('lunar-new-year-009', 'background', null, '/cards/theme-lunar-new-year2-magpie.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('lunar-new-year-010', 'lunar-new-year', '{"theme":"flowers","palette":["#FFE4EC","#F7A8C0","#E85D8A"],"seed":3207195}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'lunar-new-year')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-010', 'ko', '새해 첫 해처럼', '새해 첫 해처럼 밝고 힘찬 한 해 되세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-010', 'en', 'Like the Year''s First Sunrise', 'May your year be bright and strong like the new year''s first sunrise.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-010', 'ja', '初日の出のように', '初日の出のように明るく力強い一年になりますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-010', 'zh', '如新年第一缕阳光', '愿您的一年像新年第一缕阳光般明亮有力。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-010', 'es', 'Como el primer amanecer del año', 'Que tu año sea luminoso y fuerte como el primer amanecer.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-010', 'vi', 'Như bình minh đầu năm', 'Chúc một năm rực rỡ, mạnh mẽ như mặt trời đầu năm mới.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-010', 'pt', 'Como o primeiro nascer do sol do ano', 'Que seu ano seja luminoso e forte como o primeiro nascer do sol.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-010', 'id', 'Seperti Matahari Pertama Tahun Baru', 'Semoga tahun Anda cerah dan penuh semangat seperti matahari pertama.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-010', 'fr', 'Comme le premier lever de soleil', 'Que votre année soit lumineuse et forte comme le premier soleil de l’an.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-010', 'th', 'ดั่งพระอาทิตย์แรกของปีใหม่', 'ขอให้ปีนี้สดใสและแข็งแรงดั่งพระอาทิตย์ดวงแรกของปีใหม่')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-010', 'hi', 'साल के पहले सूर्योदय जैसा', 'आपका साल पहले सूर्योदय जैसा उजला और मज़बूत हो।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-010', 'tw', '如新年第一縷陽光', '願您的一年像新年第一縷陽光般明亮有力。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-010', 'de', 'Wie der erste Sonnenaufgang des Jahres', 'Dein Jahr soll hell und kraftvoll sein wie der erste Sonnenaufgang des neuen Jahres.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-010', 'it', 'Come la prima alba dell’anno', 'Che il tuo anno sia luminoso e forte come la prima alba del nuovo anno.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-010', 'ru', 'Как первый рассвет года', 'Пусть ваш год будет ярким и сильным, как первый рассвет нового года.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-010', 'tr', 'Yılın ilk gün doğumu gibi', 'Yılın yeni yılın ilk gün doğumu gibi parlak ve güçlü olsun.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-010', 'ms', 'Seperti matahari terbit pertama tahun ini', 'Semoga tahun anda cerah dan kuat seperti matahari terbit pertama tahun baharu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-010', 'fil', 'Tulad ng unang pagsikat ng taon', 'Nawa''y maging maliwanag at malakas ang taon mo tulad ng unang pagsikat ng bagong taon.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-010', 'bn', 'বছরের প্রথম সূর্যোদয়ের মতো', 'নতুন বছরের প্রথম সূর্যোদয়ের মতো আপনার বছর উজ্জ্বল ও শক্তিশালী হোক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('lunar-new-year-010', 'ar', 'كأول شروق في العام', 'ليكن عامك ساطعًا وقويًا كأول شروق في العام الجديد.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('lunar-new-year-010', 'background', null, '/cards/theme-lunar-new-year2-sunriseplum.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('chuseok-009', 'chuseok', '{"theme":"golden","palette":["#FFF6DC","#F2C14E","#B8860B"],"seed":3215114}'::jsonb, '{"font":"jua","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'chuseok')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('chuseok-009', 'ko', '달토끼의 한가위 인사', '둥근 달 아래 온 가족이 웃음 가득한 추석 되세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-009', 'en', 'The Moon Rabbit''s Chuseok Greeting', 'Under the round moon, may your whole family share a Chuseok full of laughter.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-009', 'ja', '月のうさぎの秋夕あいさつ', 'まんまるの月の下、家族みんなが笑顔あふれる秋夕になりますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-009', 'zh', '玉兔的中秋问候', '圆月之下，愿全家共度欢声笑语的中秋。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-009', 'es', 'Saludo de Chuseok del conejo lunar', 'Bajo la luna llena, que toda tu familia comparta un Chuseok lleno de risas.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-009', 'vi', 'Thỏ ngọc chúc Trung thu', 'Dưới trăng tròn, chúc cả nhà một mùa Trung thu rộn tiếng cười.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-009', 'pt', 'Saudação de Chuseok do coelho da lua', 'Sob a lua cheia, que toda a família tenha um Chuseok cheio de risos.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-009', 'id', 'Salam Chuseok dari Kelinci Bulan', 'Di bawah bulan purnama, semoga seluruh keluarga menikmati Chuseok penuh tawa.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-009', 'fr', 'Le lapin de la lune vous salue', 'Sous la lune ronde, que toute la famille vive un Chuseok plein de rires.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-009', 'th', 'กระต่ายบนดวงจันทร์อวยพรวันชูซอก', 'ใต้แสงจันทร์เต็มดวง ขอให้ทั้งครอบครัวมีวันชูซอกที่เต็มไปด้วยเสียงหัวเราะ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-009', 'hi', 'चाँद के खरगोश की शुभकामना', 'पूरे चाँद के नीचे पूरा परिवार हँसी भरा त्योहार मनाए।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-009', 'tw', '玉兔的中秋問候', '圓月之下，願全家共度歡聲笑語的中秋。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-009', 'de', 'Der Mondhase wünscht frohes Chuseok', 'Unter dem runden Mond soll deine ganze Familie ein Chuseok voller Lachen teilen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-009', 'it', 'Gli auguri di Chuseok del coniglio lunare', 'Sotto la luna piena, che tutta la tua famiglia condivida un Chuseok pieno di risate.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-009', 'ru', 'Чхусок от лунного кролика', 'Под круглой луной пусть вся ваша семья разделит Чхусок, полный смеха.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-009', 'tr', 'Ay tavşanından Chuseok selamı', 'Yuvarlak ayın altında tüm ailen kahkahalarla dolu bir Chuseok paylaşsın.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-009', 'ms', 'Ucapan Chuseok daripada arnab bulan', 'Di bawah bulan yang bulat, semoga seluruh keluarga anda berkongsi Chuseok yang penuh ketawa.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-009', 'fil', 'Bati ng Chuseok mula sa kuneho ng buwan', 'Sa ilalim ng bilog na buwan, nawa''y magbahagi ng Chuseok na puno ng tawa ang buong pamilya mo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-009', 'bn', 'চাঁদের খরগোশের চুসোক শুভেচ্ছা', 'গোল চাঁদের নিচে আপনার পুরো পরিবার হাসিতে ভরা একটি চুসোক উপভোগ করুক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-009', 'ar', 'تحية تشوسوك من أرنب القمر', 'تحت القمر المستدير، لتشاركوا عائلتكم تشوسوك مليئًا بالضحك.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('chuseok-009', 'background', null, '/cards/theme-chuseok2-moonrabbit.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('chuseok-010', 'chuseok', '{"theme":"night","palette":["#1B1035","#3E2A78","#FFD27A"],"seed":3223033}'::jsonb, '{"font":"jua","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'chuseok')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('chuseok-010', 'ko', '넉넉한 한가위', '잘 익은 감처럼 풍성하고 달콤한 추석 보내세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-010', 'en', 'A Plentiful Chuseok', 'Have a Chuseok as rich and sweet as a ripe persimmon.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-010', 'ja', '豊かな秋夕', 'よく熟した柿のように、豊かで甘い秋夕をお過ごしください。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-010', 'zh', '丰盈的中秋', '愿您的中秋像熟透的柿子一样丰盈甜美。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-010', 'es', 'Un Chuseok abundante', 'Que tengas un Chuseok rico y dulce como un caqui maduro.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-010', 'vi', 'Trung thu sung túc', 'Chúc Trung thu đủ đầy, ngọt ngào như trái hồng chín.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-010', 'pt', 'Um Chuseok farto', 'Tenha um Chuseok rico e doce como um caqui maduro.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-010', 'id', 'Chuseok yang Berlimpah', 'Semoga Chuseok Anda berlimpah dan manis seperti kesemek matang.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-010', 'fr', 'Un Chuseok généreux', 'Passez un Chuseok riche et doux comme un kaki bien mûr.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-010', 'th', 'วันชูซอกที่อุดมสมบูรณ์', 'ขอให้วันชูซอกอุดมและหวานฉ่ำดั่งลูกพลับสุกงอม')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-010', 'hi', 'भरपूर चुसॉक', 'आपका त्योहार पके फल जैसा मीठा और समृद्ध हो।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-010', 'tw', '豐盈的中秋', '願您的中秋像熟透的柿子一樣豐盈甜美。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-010', 'de', 'Ein reiches Chuseok', 'Hab ein Chuseok, so reich und süß wie eine reife Kaki.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-010', 'it', 'Un Chuseok abbondante', 'Passa un Chuseok ricco e dolce come un cachi maturo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-010', 'ru', 'Щедрый Чхусок', 'Желаю Чхусок, богатого и сладкого, как спелая хурма.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-010', 'tr', 'Bereketli bir Chuseok', 'Olgun bir hurma kadar zengin ve tatlı bir Chuseok geçir.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-010', 'ms', 'Chuseok yang melimpah', 'Semoga Chuseok anda sekaya dan semanis kesemak yang masak.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-010', 'fil', 'Isang masaganang Chuseok', 'Magkaroon ng Chuseok na kasingyaman at kasingtamis ng hinog na persimmon.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-010', 'bn', 'প্রাচুর্যে ভরা চুসোক', 'পাকা খেজুর-ফলের মতো সমৃদ্ধ ও মিষ্টি একটি চুসোক কাটান।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-010', 'ar', 'تشوسوك وافر', 'ليكن تشوسوك غنيًا وحلوًا كالكاكي الناضج.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('chuseok-010', 'background', null, '/cards/theme-chuseok2-persimmonmoon.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('teachers-day-009', 'teachers-day', '{"theme":"flowers","palette":["#EEE6FF","#B79CFF","#F6A6C9"],"seed":3230952}'::jsonb, '{"font":"gowun","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'teachers-day')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-009', 'ko', '꿈을 날려 주신 선생님', '선생님 덕분에 더 높이 꿈꿀 수 있었습니다. 감사합니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-009', 'en', 'The Teacher Who Helped My Dreams Fly', 'Thanks to you, I could dream higher. Thank you.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-009', 'ja', '夢を飛ばしてくれた先生', '先生のおかげで、もっと高く夢を見ることができました。ありがとうございます。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-009', 'zh', '让梦想起飞的老师', '因为有您，我才能把梦想放得更高。谢谢您。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-009', 'es', 'Maestro que hizo volar mis sueños', 'Gracias a usted pude soñar más alto. Muchas gracias.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-009', 'vi', 'Người thầy chắp cánh ước mơ', 'Nhờ thầy cô, em đã dám mơ cao hơn. Em cảm ơn ạ.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-009', 'pt', 'Professor que fez meus sonhos voarem', 'Graças a você, pude sonhar mais alto. Obrigado.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-009', 'id', 'Guru yang Menerbangkan Mimpiku', 'Berkat Bapak/Ibu, saya bisa bermimpi lebih tinggi. Terima kasih.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-009', 'fr', 'Merci d’avoir fait voler mes rêves', 'Grâce à vous, j’ai pu rêver plus haut. Merci.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-009', 'th', 'คุณครูผู้ส่งความฝันให้โบยบิน', 'เพราะคุณครู ทำให้หนูกล้าฝันได้สูงขึ้น ขอบคุณค่ะ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-009', 'hi', 'मेरे सपनों को पंख देने वाले गुरु', 'आपकी वजह से ऊँचे सपने देखने की हिम्मत मिली। धन्यवाद।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-009', 'tw', '讓夢想起飛的老師', '因為有您，我才能把夢想放得更高。謝謝您。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-009', 'de', 'Die Lehrkraft, die meine Träume fliegen ließ', 'Dank dir konnte ich höher träumen. Danke.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-009', 'it', 'L’insegnante che ha fatto volare i miei sogni', 'Grazie a te ho potuto sognare più in alto. Grazie.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-009', 'ru', 'Учителю, давшему крылья моим мечтам', 'Благодаря вам я смог мечтать выше. Спасибо.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-009', 'tr', 'Hayallerimi uçuran öğretmen', 'Sayenizde daha yükseği hayal edebildim. Teşekkürler.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-009', 'ms', 'Guru yang membuat impian saya terbang', 'Berkat cikgu, saya dapat bermimpi lebih tinggi. Terima kasih.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-009', 'fil', 'Gurong nagpalipad sa mga pangarap ko', 'Dahil sa iyo, nakapangarap ako nang mas mataas. Salamat.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-009', 'bn', 'যে শিক্ষক আমার স্বপ্নকে উড়তে শিখিয়েছেন', 'আপনার জন্যই আমি আরও উঁচুতে স্বপ্ন দেখতে পেরেছি। ধন্যবাদ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-009', 'ar', 'المعلم الذي ساعد أحلامي على التحليق', 'بفضلك استطعت أن أحلم أعلى. شكرًا لك.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('teachers-day-009', 'background', null, '/cards/theme-teachers-day2-airplane.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('teachers-day-010', 'teachers-day', '{"theme":"watercolor","palette":["#FDF2E9","#F8C8A8","#A8D8EA"],"seed":3238871}'::jsonb, '{"font":"gowun","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'teachers-day')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-010', 'ko', '스승의 은혜에 감사드립니다', '늘 따뜻하게 가르쳐 주셔서 고맙습니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-010', 'en', 'Grateful for Your Teaching', 'Thank you for always teaching with such warmth.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-010', 'ja', '先生のご恩に感謝します', 'いつもあたたかく教えてくださりありがとうございます。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-010', 'zh', '感谢师恩', '谢谢您一直温暖地教导我。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-010', 'es', 'Gracias por sus enseñanzas', 'Gracias por enseñar siempre con tanto cariño.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-010', 'vi', 'Biết ơn công lao thầy cô', 'Cảm ơn thầy cô đã luôn dạy dỗ thật ấm áp.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-010', 'pt', 'Grato por seus ensinamentos', 'Obrigado por sempre ensinar com tanto carinho.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-010', 'id', 'Terima Kasih atas Jasa Guru', 'Terima kasih telah selalu mengajar dengan penuh kehangatan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-010', 'fr', 'Merci pour votre enseignement', 'Merci d’avoir toujours enseigné avec tant de chaleur.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-010', 'th', 'ขอบพระคุณในพระคุณครู', 'ขอบคุณที่สอนด้วยความอบอุ่นเสมอมา')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-010', 'hi', 'आपकी शिक्षा के लिए आभार', 'हमेशा इतने स्नेह से पढ़ाने के लिए धन्यवाद।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-010', 'tw', '感謝師恩', '謝謝您一直溫暖地教導我。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-010', 'de', 'Dankbar für deinen Unterricht', 'Danke, dass du immer so herzlich unterrichtest.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-010', 'it', 'Grato per il tuo insegnamento', 'Grazie per insegnare sempre con tanto calore.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-010', 'ru', 'Благодарен за ваши уроки', 'Спасибо, что всегда учите с такой теплотой.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-010', 'tr', 'Öğretiminiz için minnettarım', 'Hep bu kadar sıcak öğrettiğiniz için teşekkürler.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-010', 'ms', 'Bersyukur atas ajaran cikgu', 'Terima kasih kerana sentiasa mengajar dengan begitu penuh kasih.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-010', 'fil', 'Nagpapasalamat sa pagtuturo mo', 'Salamat sa laging pagtuturo nang may init.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-010', 'bn', 'আপনার শিক্ষার জন্য কৃতজ্ঞ', 'সবসময় এত উষ্ণতার সঙ্গে শেখানোর জন্য ধন্যবাদ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-010', 'ar', 'ممتن لتعليمك', 'شكرًا لأنك تعلّم دائمًا بهذا الدفء.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('teachers-day-010', 'background', null, '/cards/theme-teachers-day2-booksapple.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('wedding-003', 'wedding', '{"theme":"flowers","palette":["#EEE6FF","#B79CFF","#F6A6C9"],"seed":3246790}'::jsonb, '{"font":"noto-serif","titleSize":80,"bodySize":44,"color":"#2B2116","position":"center","panel":false,"style":"frame"}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('wedding-003', 'ko', '사랑의 약속', '꽃길 위에서 평생을 약속합니다. 2027년 5월 15일 토요일 오후 1시 · 행복웨딩홀')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-003', 'en', 'A Promise of Love', 'On a path of flowers, we promise a lifetime together. Saturday, May 15, 2027, 1 PM · Happiness Wedding Hall')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-003', 'ja', '愛の約束', '花の道の上で、生涯を誓います。2027年5月15日(土) 午後1時・ハッピーウェディングホール')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-003', 'zh', '爱的约定', '在鲜花铺就的路上，我们许下一生的承诺。2027年5月15日（星期六）下午1点 · 幸福婚礼堂')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-003', 'es', 'Una promesa de amor', 'Sobre un camino de flores, nos prometemos toda la vida. Sábado 15 de mayo de 2027, 1 p. m. · Salón Felicidad')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-003', 'vi', 'Lời hẹn ước yêu thương', 'Trên con đường hoa, chúng tôi hẹn ước trọn đời. 13 giờ thứ Bảy, 15/5/2027 · Nhà hàng Hạnh Phúc')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-003', 'pt', 'Uma promessa de amor', 'Num caminho de flores, prometemos uma vida inteira juntos. Sábado, 15 de maio de 2027, 13h · Salão Felicidade')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-003', 'id', 'Janji Cinta', 'Di jalan penuh bunga, kami berjanji sehidup semati. Sabtu, 15 Mei 2027, 13.00 · Gedung Bahagia')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-003', 'fr', 'Une promesse d’amour', 'Sur un chemin de fleurs, nous nous promettons une vie entière. Samedi 15 mai 2027, 13 h · Salle Bonheur')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-003', 'th', 'คำสัญญาแห่งรัก', 'บนเส้นทางดอกไม้ เราขอสัญญาจะรักกันตลอดไป วันเสาร์ที่ 15 พฤษภาคม 2027 เวลา 13.00 น. · ห้องจัดเลี้ยงแฮปปี้')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-003', 'hi', 'प्यार का वादा', 'फूलों की राह पर हम जीवन भर साथ का वादा करते हैं। शनिवार, 15 मई 2027, दोपहर 1 बजे · हैप्पीनेस वेडिंग हॉल')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-003', 'tw', '愛的約定', '在鮮花鋪就的路上，我們許下一生的承諾。2027年5月15日（星期六）下午1點 · 幸福婚禮堂')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-003', 'de', 'Ein Versprechen der Liebe', 'Auf einem Blumenpfad versprechen wir uns ein Leben lang. Samstag, 15. Mai 2027, 13 Uhr · Hochzeitssaal „Glück“')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-003', 'it', 'Una promessa d’amore', 'Su un sentiero di fiori ci promettiamo una vita insieme. Sabato 15 maggio 2027, ore 13:00 · Sala ricevimenti Felicità')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-003', 'ru', 'Обещание любви', 'На дорожке из цветов мы обещаем друг другу жизнь вместе. Суббота, 15 мая 2027, 13:00 · Свадебный зал «Счастье»')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-003', 'tr', 'Bir aşk sözü', 'Çiçekli bir yolda ömür boyu birlikte olacağımıza söz veriyoruz. 15 Mayıs 2027 Cumartesi, 13.00 · Mutluluk Düğün Salonu')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-003', 'ms', 'Janji cinta', 'Di jalan yang berbunga, kami berjanji untuk hidup bersama seumur hayat. Sabtu, 15 Mei 2027, 1 petang · Dewan Perkahwinan Kebahagiaan')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-003', 'fil', 'Isang pangako ng pag-ibig', 'Sa landas ng mga bulaklak, nangangako kaming magsasama habambuhay. Sabado, Mayo 15, 2027, 1 PM · Happiness Wedding Hall')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-003', 'bn', 'ভালোবাসার প্রতিশ্রুতি', 'ফুলে সাজানো পথে আমরা সারা জীবন একসঙ্গে থাকার প্রতিজ্ঞা করছি। ১৫ মে, ২০২৭ শনিবার, দুপুর ১টা · হ্যাপিনেস ওয়েডিং হল')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-003', 'ar', 'وعد بالحب', 'على طريق من الزهور، نعدكم بحياة معًا. السبت 15 مايو 2027، 1 ظهرًا · قاعة السعادة للأفراح')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('wedding-003', 'background', null, '/cards/theme-wedding2-rosearch.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('wedding-004', 'wedding', '{"theme":"hearts","palette":["#FFE8EE","#FF8FAB","#E63E6D"],"seed":3254709}'::jsonb, '{"font":"noto-serif","titleSize":80,"bodySize":44,"color":"#2B2116","position":"center","panel":false,"style":"frame"}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('wedding-004', 'ko', '기쁜 날에 초대합니다', '저희 두 사람의 새로운 시작을 축복해 주세요. 2027년 5월 15일 오후 1시')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-004', 'en', 'Join Us on Our Happy Day', 'Please bless the new beginning of the two of us. May 15, 2027, 1 PM')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-004', 'ja', 'よろこびの日にご招待します', 'ふたりの新しい門出を祝福してください。2027年5月15日 午後1時')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-004', 'zh', '诚邀您共享喜悦', '请为我们两人的新开始送上祝福。2027年5月15日 下午1点')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-004', 'es', 'Te invitamos a nuestro gran día', 'Bendice el nuevo comienzo de nosotros dos. 15 de mayo de 2027, 1 p. m.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-004', 'vi', 'Mời bạn đến ngày vui', 'Xin hãy chúc phúc cho khởi đầu mới của hai chúng tôi. 15/5/2027, 13 giờ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-004', 'pt', 'Convite para o nosso grande dia', 'Abençoe o novo começo de nós dois. 15 de maio de 2027, 13h')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-004', 'id', 'Undangan Hari Bahagia', 'Mohon doa restu untuk awal baru kami berdua. 15 Mei 2027, 13.00')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-004', 'fr', 'Invitation à notre jour de joie', 'Bénissez le nouveau départ de nous deux. 15 mai 2027, 13 h')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-004', 'th', 'ขอเชิญร่วมวันแห่งความสุข', 'ขอเชิญร่วมอวยพรการเริ่มต้นใหม่ของเราสองคน 15 พฤษภาคม 2027 เวลา 13.00 น.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-004', 'hi', 'हमारी खुशी में शामिल हों', 'हम दोनों की नई शुरुआत को आशीर्वाद दें। 15 मई 2027, दोपहर 1 बजे')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-004', 'tw', '誠邀您共享喜悅', '請為我們兩人的新開始送上祝福。2027年5月15日 下午1點')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-004', 'de', 'Feiere mit uns unseren glücklichen Tag', 'Bitte segnet den Neubeginn von uns beiden. 15. Mai 2027, 13 Uhr')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-004', 'it', 'Unisciti a noi nel nostro giorno felice', 'Benedite il nuovo inizio di noi due. 15 maggio 2027, ore 13:00')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-004', 'ru', 'Разделите с нами наш счастливый день', 'Благословите новое начало нас двоих. 15 мая 2027, 13:00')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-004', 'tr', 'Mutlu günümüzde bize katılın', 'İkimizin yeni başlangıcını kutsayın. 15 Mayıs 2027, 13.00')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-004', 'ms', 'Sertai kami pada hari bahagia kami', 'Sudilah memberkati permulaan baharu kami berdua. 15 Mei 2027, 1 petang')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-004', 'fil', 'Samahan kami sa aming masayang araw', 'Pagpalain ang bagong simula naming dalawa. Mayo 15, 2027, 1 PM')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-004', 'bn', 'আমাদের সুখের দিনে সঙ্গে থাকুন', 'আমাদের দুজনের নতুন শুরুকে আশীর্বাদ করুন। ১৫ মে, ২০২৭, দুপুর ১টা')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-004', 'ar', 'انضموا إلى يومنا السعيد', 'باركوا بداية جديدة لنا نحن الاثنين. 15 مايو 2027، 1 ظهرًا')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('wedding-004', 'background', null, '/cards/theme-wedding2-chapel.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('wedding-005', 'wedding', '{"theme":"flowers","palette":["#FFF1D6","#FFC857","#F28C8C"],"seed":3262628}'::jsonb, '{"font":"noto-serif","titleSize":80,"bodySize":44,"color":"#2B2116","position":"center","panel":false,"style":"frame"}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('wedding-005', 'ko', '평생을 함께하겠습니다', '서로를 아끼며 살겠습니다. 귀한 걸음으로 축복해 주세요. 2027년 5월 15일 오후 1시 · 행복웨딩홀')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-005', 'en', 'Together for a Lifetime', 'We will cherish each other always. Please come and bless us. May 15, 2027, 1 PM · Happiness Wedding Hall')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-005', 'ja', '生涯を共に歩みます', 'お互いを大切にして生きていきます。ぜひお越しいただき祝福してください。2027年5月15日 午後1時・ハッピーウェディングホール')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-005', 'zh', '携手一生', '我们会彼此珍惜，相伴一生。敬请光临为我们祝福。2027年5月15日 下午1点 · 幸福婚礼堂')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-005', 'es', 'Juntos para toda la vida', 'Nos cuidaremos siempre el uno al otro. Ven a bendecirnos. 15 de mayo de 2027, 1 p. m. · Salón Felicidad')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-005', 'vi', 'Bên nhau trọn đời', 'Chúng tôi sẽ luôn trân trọng nhau. Kính mời bạn đến chung vui. 15/5/2027, 13 giờ · Nhà hàng Hạnh Phúc')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-005', 'pt', 'Juntos para a vida toda', 'Vamos cuidar um do outro para sempre. Venha nos abençoar. 15 de maio de 2027, 13h · Salão Felicidade')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-005', 'id', 'Bersama Seumur Hidup', 'Kami akan saling menyayangi selamanya. Mohon hadir dan doakan kami. 15 Mei 2027, 13.00 · Gedung Bahagia')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-005', 'fr', 'Ensemble pour la vie', 'Nous prendrons soin l’un de l’autre. Venez nous bénir. 15 mai 2027, 13 h · Salle Bonheur')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-005', 'th', 'เราจะอยู่เคียงข้างกันตลอดไป', 'เราจะดูแลกันและกันตลอดไป ขอเชิญมาร่วมอวยพร 15 พฤษภาคม 2027 เวลา 13.00 น. · ห้องจัดเลี้ยงแฮปปี้')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-005', 'hi', 'जीवन भर का साथ', 'हम सदा एक-दूसरे का साथ निभाएँगे। आशीर्वाद देने पधारें। 15 मई 2027, दोपहर 1 बजे · हैप्पीनेस वेडिंग हॉल')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-005', 'tw', '攜手一生', '我們會彼此珍惜，相伴一生。敬請光臨為我們祝福。2027年5月15日 下午1點 · 幸福婚禮堂')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-005', 'de', 'Ein Leben lang zusammen', 'Wir werden einander immer wertschätzen. Bitte kommt und segnet uns. 15. Mai 2027, 13 Uhr · Hochzeitssaal „Glück“')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-005', 'it', 'Insieme per una vita', 'Ci prenderemo sempre cura l’uno dell’altra. Venite a benedirci. 15 maggio 2027, ore 13:00 · Sala ricevimenti Felicità')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-005', 'ru', 'Вместе на всю жизнь', 'Мы будем всегда беречь друг друга. Приходите благословить нас. 15 мая 2027, 13:00 · Свадебный зал «Счастье»')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-005', 'tr', 'Ömür boyu birlikte', 'Birbirimizi hep değerli tutacağız. Gelip bizi kutsayın. 15 Mayıs 2027, 13.00 · Mutluluk Düğün Salonu')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-005', 'ms', 'Bersama seumur hidup', 'Kami akan sentiasa menyayangi satu sama lain. Datanglah memberkati kami. 15 Mei 2027, 1 petang · Dewan Perkahwinan Kebahagiaan')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-005', 'fil', 'Magkasama habambuhay', 'Pahahalagahan namin ang isa''t isa palagi. Pumunta kayo at pagpalain kami. Mayo 15, 2027, 1 PM · Happiness Wedding Hall')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-005', 'bn', 'আজীবন একসঙ্গে', 'আমরা সবসময় একে অপরকে আগলে রাখব। এসে আমাদের আশীর্বাদ করুন। ১৫ মে, ২০২৭, দুপুর ১টা · হ্যাপিনেস ওয়েডিং হল')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-005', 'ar', 'معًا مدى الحياة', 'سنعتز ببعضنا دائمًا. تفضلوا وباركوا لنا. 15 مايو 2027، 1 ظهرًا · قاعة السعادة للأفراح')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('wedding-005', 'background', null, '/cards/theme-wedding2-ringbox.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('wedding-006', 'wedding', '{"theme":"hearts","palette":["#FFE8EE","#FF8FAB","#E63E6D"],"seed":3270547}'::jsonb, '{"font":"noto-serif","titleSize":80,"bodySize":44,"color":"#2B2116","position":"center","panel":false,"style":"frame"}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('wedding-006', 'ko', '두 사람이 하나 되는 날', '소중한 분들을 모시고 결혼합니다. 2027년 5월 15일 토요일 오후 1시')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-006', 'en', 'The Day Two Become One', 'We are getting married in the company of those dear to us. Saturday, May 15, 2027, 1 PM')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-006', 'ja', 'ふたりがひとつになる日', '大切な皆さまをお招きして結婚式を挙げます。2027年5月15日(土) 午後1時')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-006', 'zh', '两人合二为一的日子', '我们将在亲友的见证下举行婚礼。2027年5月15日（星期六）下午1点')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-006', 'es', 'El día en que dos se hacen uno', 'Nos casamos rodeados de las personas que queremos. Sábado 15 de mayo de 2027, 1 p. m.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-006', 'vi', 'Ngày hai ta là một', 'Chúng tôi kết hôn bên những người thân yêu. 13 giờ thứ Bảy, 15/5/2027')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-006', 'pt', 'O dia em que dois se tornam um', 'Vamos nos casar ao lado de quem amamos. Sábado, 15 de maio de 2027, 13h')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-006', 'id', 'Hari Dua Menjadi Satu', 'Kami menikah bersama orang-orang tersayang. Sabtu, 15 Mei 2027, 13.00')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-006', 'fr', 'Le jour où deux deviennent un', 'Nous nous marions entourés de ceux qui nous sont chers. Samedi 15 mai 2027, 13 h')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-006', 'th', 'วันที่สองเรารวมเป็นหนึ่ง', 'เราจะแต่งงานท่ามกลางคนที่เรารัก วันเสาร์ที่ 15 พฤษภาคม 2027 เวลา 13.00 น.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-006', 'hi', 'जब दो दिल एक होते हैं', 'अपनों की उपस्थिति में हम विवाह कर रहे हैं। शनिवार, 15 मई 2027, दोपहर 1 बजे')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-006', 'tw', '兩人合二為一的日子', '我們將在親友的見證下舉行婚禮。2027年5月15日（星期六）下午1點')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-006', 'de', 'Der Tag, an dem zwei eins werden', 'Wir heiraten im Kreis unserer Liebsten. Samstag, 15. Mai 2027, 13 Uhr')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-006', 'it', 'Il giorno in cui due diventano uno', 'Ci sposiamo in compagnia delle persone che amiamo. Sabato 15 maggio 2027, ore 13:00')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-006', 'ru', 'День, когда двое становятся одним', 'Мы женимся в кругу самых близких. Суббота, 15 мая 2027, 13:00')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-006', 'tr', 'İkimizin bir olduğu gün', 'Sevdiklerimizin yanında evleniyoruz. 15 Mayıs 2027 Cumartesi, 13.00')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-006', 'ms', 'Hari dua menjadi satu', 'Kami akan berkahwin bersama orang tersayang. Sabtu, 15 Mei 2027, 1 petang')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-006', 'fil', 'Ang araw na nagiging isa ang dalawa', 'Ikakasal kami kasama ang mga mahal namin. Sabado, Mayo 15, 2027, 1 PM')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-006', 'bn', 'যে দিনে দুজন এক হয়', 'আমাদের প্রিয়জনদের সঙ্গে আমরা বিয়ে করছি। ১৫ মে, ২০২৭ শনিবার, দুপুর ১টা')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-006', 'ar', 'اليوم الذي يصبح فيه اثنان واحدًا', 'سنتزوج بحضور من نحب. السبت 15 مايو 2027، 1 ظهرًا')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('wedding-006', 'background', null, '/cards/theme-wedding2-veil.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('wedding-007', 'wedding', '{"theme":"flowers","palette":["#FFE4EC","#F7A8C0","#E85D8A"],"seed":3278466}'::jsonb, '{"font":"noto-serif","titleSize":80,"bodySize":44,"color":"#2B2116","position":"center","panel":false,"style":"frame"}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('wedding-007', 'ko', '함께 축배를 들어 주세요', '저희의 결혼을 함께 기뻐해 주세요. 2027년 5월 15일 오후 1시 · 행복웨딩홀')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-007', 'en', 'Raise a Toast with Us', 'Please share the joy of our wedding. May 15, 2027, 1 PM · Happiness Wedding Hall')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-007', 'ja', '一緒に乾杯してください', '私たちの結婚を一緒に喜んでください。2027年5月15日 午後1時・ハッピーウェディングホール')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-007', 'zh', '请与我们一同举杯', '请与我们共享婚礼的喜悦。2027年5月15日 下午1点 · 幸福婚礼堂')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-007', 'es', 'Brinda con nosotros', 'Comparte la alegría de nuestra boda. 15 de mayo de 2027, 1 p. m. · Salón Felicidad')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-007', 'vi', 'Cùng nâng ly chúc mừng', 'Mời bạn cùng chung vui ngày cưới của chúng tôi. 15/5/2027, 13 giờ · Nhà hàng Hạnh Phúc')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-007', 'pt', 'Brinde conosco', 'Venha celebrar a alegria do nosso casamento. 15 de maio de 2027, 13h · Salão Felicidade')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-007', 'id', 'Bersulang Bersama Kami', 'Mari berbagi kebahagiaan pernikahan kami. 15 Mei 2027, 13.00 · Gedung Bahagia')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-007', 'fr', 'Trinquez avec nous', 'Partagez la joie de notre mariage. 15 mai 2027, 13 h · Salle Bonheur')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-007', 'th', 'มาร่วมชนแก้วกับเรา', 'ขอเชิญร่วมยินดีในงานแต่งงานของเรา 15 พฤษภาคม 2027 เวลา 13.00 น. · ห้องจัดเลี้ยงแฮปปี้')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-007', 'hi', 'हमारे साथ जश्न मनाएँ', 'हमारी शादी की खुशी में शामिल हों। 15 मई 2027, दोपहर 1 बजे · हैप्पीनेस वेडिंग हॉल')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-007', 'tw', '請與我們一同舉杯', '請與我們共享婚禮的喜悅。2027年5月15日 下午1點 · 幸福婚禮堂')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-007', 'de', 'Erhebt mit uns das Glas', 'Teilt die Freude unserer Hochzeit. 15. Mai 2027, 13 Uhr · Hochzeitssaal „Glück“')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-007', 'it', 'Brindate con noi', 'Condividete la gioia del nostro matrimonio. 15 maggio 2027, ore 13:00 · Sala ricevimenti Felicità')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-007', 'ru', 'Поднимите бокал вместе с нами', 'Разделите радость нашей свадьбы. 15 мая 2027, 13:00 · Свадебный зал «Счастье»')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-007', 'tr', 'Bizimle kadeh kaldırın', 'Düğün sevincimizi paylaşın. 15 Mayıs 2027, 13.00 · Mutluluk Düğün Salonu')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-007', 'ms', 'Angkatlah cawan bersama kami', 'Kongsilah kegembiraan perkahwinan kami. 15 Mei 2027, 1 petang · Dewan Perkahwinan Kebahagiaan')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-007', 'fil', 'Magtoast kayo kasama namin', 'Ibahagi ang saya ng aming kasal. Mayo 15, 2027, 1 PM · Happiness Wedding Hall')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-007', 'bn', 'আমাদের সঙ্গে গ্লাস তুলুন', 'আমাদের বিয়ের আনন্দ ভাগ করে নিন। ১৫ মে, ২০২৭, দুপুর ১টা · হ্যাপিনেস ওয়েডিং হল')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-007', 'ar', 'ارفعوا نخبًا معنا', 'شاركونا فرحة زفافنا. 15 مايو 2027، 1 ظهرًا · قاعة السعادة للأفراح')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('wedding-007', 'background', null, '/cards/theme-wedding2-champagne.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('wedding-008', 'wedding', '{"theme":"hearts","palette":["#FFE8EE","#FF8FAB","#E63E6D"],"seed":3286385}'::jsonb, '{"font":"noto-serif","titleSize":80,"bodySize":44,"color":"#2B2116","position":"center","panel":false,"style":"frame"}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('wedding-008', 'ko', '감사의 자리에 모십니다', '따뜻한 식사와 함께 기쁨을 나누고 싶습니다. 2027년 5월 15일 오후 1시')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-008', 'en', 'Join Us at Our Table', 'We would love to share our joy with you over a warm meal. May 15, 2027, 1 PM')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-008', 'ja', '感謝の席にお招きします', 'あたたかいお食事とともに喜びを分かち合いたいと思います。2027年5月15日 午後1時')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-008', 'zh', '诚邀您共进喜宴', '希望与您一起享用温暖的餐点，分享我们的喜悦。2027年5月15日 下午1点')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-008', 'es', 'Te esperamos en nuestra mesa', 'Queremos compartir nuestra alegría contigo con una comida cálida. 15 de mayo de 2027, 1 p. m.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-008', 'vi', 'Trân trọng kính mời dự tiệc', 'Mong được cùng bạn chia sẻ niềm vui bên bữa tiệc ấm cúng. 15/5/2027, 13 giờ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-008', 'pt', 'Venha à nossa mesa', 'Queremos dividir nossa alegria com você numa refeição acolhedora. 15 de maio de 2027, 13h')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-008', 'id', 'Undangan Jamuan Syukur', 'Kami ingin berbagi kebahagiaan bersama Anda dalam jamuan hangat. 15 Mei 2027, 13.00')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-008', 'fr', 'Rejoignez-nous à table', 'Nous aimerions partager notre joie autour d’un bon repas. 15 mai 2027, 13 h')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-008', 'th', 'ขอเชิญร่วมโต๊ะแห่งความขอบคุณ', 'เราอยากแบ่งปันความสุขกับคุณพร้อมอาหารอุ่น ๆ 15 พฤษภาคม 2027 เวลา 13.00 น.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-008', 'hi', 'हमारे साथ भोजन करें', 'गरम भोजन के साथ अपनी खुशी आपसे बाँटना चाहते हैं। 15 मई 2027, दोपहर 1 बजे')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-008', 'tw', '誠邀您共進喜宴', '希望與您一起享用溫暖的餐點，分享我們的喜悅。2027年5月15日 下午1點')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-008', 'de', 'Setz dich zu uns an den Tisch', 'Wir würden unsere Freude gern bei einem warmen Essen mit dir teilen. 15. Mai 2027, 13 Uhr')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-008', 'it', 'Siediti alla nostra tavola', 'Ci piacerebbe condividere la nostra gioia con te davanti a un pasto caldo. 15 maggio 2027, ore 13:00')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-008', 'ru', 'Присоединяйтесь к нашему столу', 'Мы будем рады разделить с вами радость за тёплым обедом. 15 мая 2027, 13:00')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-008', 'tr', 'Sofralımıza buyurun', 'Sıcak bir yemek eşliğinde sevincimizi sizinle paylaşmak isteriz. 15 Mayıs 2027, 13.00')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-008', 'ms', 'Sertai meja makan kami', 'Kami ingin berkongsi kegembiraan dengan anda sambil menikmati hidangan hangat. 15 Mei 2027, 1 petang')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-008', 'fil', 'Sumama sa aming hapag', 'Nais naming ibahagi ang aming saya sa iyo sa mainit na pagkain. Mayo 15, 2027, 1 PM')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-008', 'bn', 'আমাদের টেবিলে যোগ দিন', 'গরম খাবার খেতে খেতে আপনাদের সঙ্গে আমাদের আনন্দ ভাগ করতে চাই। ১৫ মে, ২০২৭, দুপুর ১টা')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-008', 'ar', 'انضموا إلى مائدتنا', 'يسعدنا أن نشارككم فرحتنا على وجبة دافئة. 15 مايو 2027، 1 ظهرًا')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('wedding-008', 'background', null, '/cards/theme-wedding2-table.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('wedding-009', 'wedding', '{"theme":"flowers","palette":["#EEE6FF","#B79CFF","#F6A6C9"],"seed":3294304}'::jsonb, '{"font":"noto-serif","titleSize":80,"bodySize":44,"color":"#2B2116","position":"center","panel":false,"style":"frame"}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('wedding-009', 'ko', '노을처럼 따뜻하게', '노을빛처럼 따뜻한 가정을 이루겠습니다. 2027년 5월 15일 오후 5시 · 행복비치')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-009', 'en', 'Warm as the Sunset', 'We will build a home as warm as the glow of sunset. May 15, 2027, 5 PM · Happiness Beach')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-009', 'ja', '夕焼けのようにあたたかく', '夕焼けのようにあたたかい家庭を築きます。2027年5月15日 午後5時・ハッピービーチ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-009', 'zh', '如晚霞般温暖', '我们将建立一个像晚霞一样温暖的家。2027年5月15日 下午5点 · 幸福海滩')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-009', 'es', 'Cálidos como el atardecer', 'Formaremos un hogar tan cálido como el atardecer. 15 de mayo de 2027, 5 p. m. · Playa Felicidad')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-009', 'vi', 'Ấm áp như hoàng hôn', 'Chúng tôi sẽ xây dựng một mái ấm ấm áp như ánh hoàng hôn. 15/5/2027, 17 giờ · Bãi biển Hạnh Phúc')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-009', 'pt', 'Quentes como o pôr do sol', 'Vamos construir um lar tão acolhedor quanto o pôr do sol. 15 de maio de 2027, 17h · Praia Felicidade')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-009', 'id', 'Hangat Seperti Senja', 'Kami akan membangun keluarga sehangat cahaya senja. 15 Mei 2027, 17.00 · Pantai Bahagia')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-009', 'fr', 'Chaleureux comme le couchant', 'Nous bâtirons un foyer aussi chaleureux que le soleil couchant. 15 mai 2027, 17 h · Plage Bonheur')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-009', 'th', 'อบอุ่นดั่งแสงอาทิตย์อัสดง', 'เราจะสร้างครอบครัวที่อบอุ่นดั่งแสงยามเย็น 15 พฤษภาคม 2027 เวลา 17.00 น. · ชายหาดแฮปปี้')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-009', 'hi', 'सूर्यास्त जैसा स्नेह', 'हम सूर्यास्त की आभा जैसा गरम घर बसाएँगे। 15 मई 2027, शाम 5 बजे · हैप्पीनेस बीच')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-009', 'tw', '如晚霞般溫暖', '我們將建立一個像晚霞一樣溫暖的家。2027年5月15日 下午5點 · 幸福海灘')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-009', 'de', 'Warm wie der Sonnenuntergang', 'Wir bauen ein Zuhause, so warm wie das Abendrot. 15. Mai 2027, 17 Uhr · Strand „Glück“')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-009', 'it', 'Caldo come il tramonto', 'Costruiremo una casa calda come il bagliore del tramonto. 15 maggio 2027, ore 17:00 · Spiaggia Felicità')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-009', 'ru', 'Тёплые, как закат', 'Мы построим дом, тёплый, как свет заката. 15 мая 2027, 17:00 · Пляж «Счастье»')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-009', 'tr', 'Gün batımı kadar sıcak', 'Gün batımının ışığı kadar sıcak bir yuva kuracağız. 15 Mayıs 2027, 17.00 · Mutluluk Plajı')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-009', 'ms', 'Sehangat matahari terbenam', 'Kami akan membina rumah sehangat cahaya matahari terbenam. 15 Mei 2027, 5 petang · Pantai Kebahagiaan')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-009', 'fil', 'Kasing-init ng paglubog ng araw', 'Magtatayo kami ng tahanang kasing-init ng liwanag ng paglubog ng araw. Mayo 15, 2027, 5 PM · Happiness Beach')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-009', 'bn', 'সূর্যাস্তের মতো উষ্ণ', 'সূর্যাস্তের আভার মতো উষ্ণ একটি ঘর আমরা গড়ে তুলব। ১৫ মে, ২০২৭, বিকেল ৫টা · হ্যাপিনেস বিচ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-009', 'ar', 'دافئ كالغروب', 'سنبني بيتًا دافئًا كوهج الغروب. 15 مايو 2027، 5 مساءً · شاطئ السعادة')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('wedding-009', 'background', null, '/cards/theme-wedding2-beach.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('wedding-010', 'wedding', '{"theme":"hearts","palette":["#FFE8EE","#FF8FAB","#E63E6D"],"seed":3302223}'::jsonb, '{"font":"noto-serif","titleSize":80,"bodySize":44,"color":"#2B2116","position":"center","panel":false,"style":"frame"}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('wedding-010', 'ko', '결혼 소식을 전합니다', '오랜 사랑의 결실을 맺습니다. 오셔서 축복해 주세요. 2027년 5월 15일 오후 1시')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-010', 'en', 'Sharing Our Wedding News', 'Our long love is coming to fruition. Please come and bless us. May 15, 2027, 1 PM')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-010', 'ja', '結婚のお知らせ', '長い愛が実を結びます。ぜひお越しいただき祝福してください。2027年5月15日 午後1時')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-010', 'zh', '喜讯分享', '我们多年的爱情终于开花结果，敬请光临祝福。2027年5月15日 下午1点')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-010', 'es', 'Te contamos que nos casamos', 'Nuestro largo amor da fruto. Ven a bendecirnos. 15 de mayo de 2027, 1 p. m.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-010', 'vi', 'Báo tin vui kết hôn', 'Tình yêu bấy lâu nay đã đơm hoa kết trái. Kính mời bạn đến chúc phúc. 15/5/2027, 13 giờ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-010', 'pt', 'Notícia do nosso casamento', 'Nosso longo amor dá frutos. Venha nos abençoar. 15 de maio de 2027, 13h')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-010', 'id', 'Kabar Bahagia Pernikahan', 'Cinta panjang kami akhirnya berbuah. Mohon hadir dan doakan kami. 15 Mei 2027, 13.00')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-010', 'fr', 'Nous vous annonçons notre mariage', 'Notre long amour porte ses fruits. Venez nous bénir. 15 mai 2027, 13 h')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-010', 'th', 'ขอแจ้งข่าวดีงานแต่งงาน', 'ความรักที่ยาวนานของเรากำลังผลิดอกออกผล ขอเชิญมาร่วมอวยพร 15 พฤษภาคม 2027 เวลา 13.00 น.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-010', 'hi', 'शादी की खुशख़बरी', 'हमारा लंबा प्यार अब पूरा हो रहा है। आशीर्वाद देने पधारें। 15 मई 2027, दोपहर 1 बजे')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-010', 'tw', '喜訊分享', '我們多年的愛情終於開花結果，敬請光臨祝福。2027年5月15日 下午1點')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-010', 'de', 'Unsere Hochzeitsnachricht', 'Unsere lange Liebe trägt Früchte. Bitte kommt und segnet uns. 15. Mai 2027, 13 Uhr')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-010', 'it', 'Condividiamo la notizia delle nozze', 'Il nostro lungo amore sta fiorendo. Venite a benedirci. 15 maggio 2027, ore 13:00')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-010', 'ru', 'Делимся свадебной новостью', 'Наша долгая любовь приносит плоды. Приходите благословить нас. 15 мая 2027, 13:00')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-010', 'tr', 'Düğün müjdemiz', 'Uzun aşkımız meyve veriyor. Gelip bizi kutsayın. 15 Mayıs 2027, 13.00')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-010', 'ms', 'Berkongsi berita perkahwinan kami', 'Cinta kami yang lama kini berbuah. Datanglah memberkati kami. 15 Mei 2027, 1 petang')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-010', 'fil', 'Ibinabahagi ang balita ng aming kasal', 'Namumunga na ang matagal naming pag-ibig. Pumunta kayo at pagpalain kami. Mayo 15, 2027, 1 PM')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-010', 'bn', 'আমাদের বিয়ের খবর', 'আমাদের দীর্ঘ ভালোবাসা ফল দিচ্ছে। এসে আমাদের আশীর্বাদ করুন। ১৫ মে, ২০২৭, দুপুর ১টা')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('wedding-010', 'ar', 'نشارككم خبر زفافنا', 'حبنا الطويل يثمر. تفضلوا وباركوا لنا. 15 مايو 2027، 1 ظهرًا')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('wedding-010', 'background', null, '/cards/theme-wedding2-cake.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('first-birthday-003', 'first-birthday', '{"theme":"cake","palette":["#FFF0F5","#FFB6C1","#8E7CC3"],"seed":3310142}'::jsonb, '{"font":"noto-serif","titleSize":80,"bodySize":44,"color":"#2B2116","position":"center","panel":false,"style":"frame"}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-003', 'ko', '돌잡이 구경 오세요', '우리 아기가 무엇을 잡을지 함께 지켜봐 주세요. 2027년 3월 20일 낮 12시 · 행복뷔페')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-003', 'en', 'Come See the Doljabi', 'Watch with us to see what our baby picks up! March 20, 2027, 12 PM · Happiness Buffet')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-003', 'ja', 'トルジャビを見に来てください', '赤ちゃんが何をつかむか一緒に見守ってください。2027年3月20日 正午・ハッピービュッフェ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-003', 'zh', '来看宝宝抓周吧', '一起看看我们的宝宝会抓到什么吧。2027年3月20日 中午12点 · 幸福自助餐厅')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-003', 'es', 'Ven a ver el doljabi', 'Acompáñanos a ver qué elige nuestro bebé. 20 de marzo de 2027, 12 h · Buffet Felicidad')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-003', 'vi', 'Mời đến xem bé bốc đồ', 'Mời bạn cùng xem bé nhà mình sẽ bốc được gì nhé. 20/3/2027, 12 giờ trưa · Nhà hàng Hạnh Phúc')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-003', 'pt', 'Venha ver o doljabi', 'Venha ver conosco o que nosso bebê vai escolher. 20 de março de 2027, 12h · Buffet Felicidade')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-003', 'id', 'Ayo Lihat Doljabi', 'Saksikan bersama kami benda apa yang akan dipilih buah hati kami. 20 Maret 2027, 12.00 · Restoran Bahagia')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-003', 'fr', 'Venez voir le doljabi', 'Venez voir avec nous ce que notre bébé va choisir. 20 mars 2027, 12 h · Buffet Bonheur')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-003', 'th', 'มาดูพิธีโทลจาบีกันนะ', 'มาร่วมลุ้นกันว่าลูกน้อยจะหยิบอะไร 20 มีนาคม 2027 เวลา 12.00 น. · ร้านแฮปปี้บุฟเฟต์')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-003', 'hi', 'दोलजाबी देखने आइए', 'आइए, साथ देखें हमारा शिशु क्या उठाता है! 20 मार्च 2027, दोपहर 12 बजे · हैप्पीनेस बुफ़े')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-003', 'tw', '來看寶寶抓周吧', '一起看看我們的寶寶會抓到什麼吧。2027年3月20日 中午12點 · 幸福自助餐廳')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-003', 'de', 'Komm zum Doljabi', 'Schau mit uns, was unser Baby sich greift! 20. März 2027, 12 Uhr · Buffet „Glück“')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-003', 'it', 'Vieni a vedere il doljabi', 'Guarda con noi cosa sceglierà il nostro bambino! 20 marzo 2027, ore 12:00 · Buffet Felicità')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-003', 'ru', 'Приходите на дольчжаби', 'Посмотрите с нами, что выберет наш малыш! 20 марта 2027, 12:00 · Буфет «Счастье»')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-003', 'tr', 'Doljabi’yi görmeye gelin', 'Bebeğimizin neyi seçeceğini bizimle izleyin! 20 Mart 2027, 12.00 · Mutluluk Büfe')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-003', 'ms', 'Datang melihat doljabi', 'Saksikan bersama kami apa yang akan dipilih bayi kami! 20 Mac 2027, 12 tengah hari · Bufet Kebahagiaan')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-003', 'fil', 'Halina''t saksihan ang doljabi', 'Manood kayo kasama namin kung ano ang pipiliin ng aming baby! Marso 20, 2027, 12 PM · Happiness Buffet')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-003', 'bn', 'দলজাবি দেখতে আসুন', 'আমাদের শিশু কী তুলে নেয় তা আমাদের সঙ্গে দেখুন! ২০ মার্চ, ২০২৭, দুপুর ১২টা · হ্যাপিনেস বুফে')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-003', 'ar', 'تعالوا إلى الدولجابي', 'شاهدوا معنا ما سيختاره طفلنا! 20 مارس 2027، 12 ظهرًا · مطعم السعادة')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('first-birthday-003', 'background', null, '/cards/theme-first-birthday2-doljabi.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('first-birthday-004', 'first-birthday', '{"theme":"flowers","palette":["#FFE4EC","#F7A8C0","#E85D8A"],"seed":3318061}'::jsonb, '{"font":"noto-serif","titleSize":80,"bodySize":44,"color":"#2B2116","position":"center","panel":false,"style":"frame"}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-004', 'ko', '첫 걸음, 첫 생일', '아장아장 첫걸음을 뗀 우리 아기의 돌잔치에 초대합니다. 2027년 3월 20일 낮 12시')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-004', 'en', 'First Steps, First Birthday', 'You are invited to the first birthday of our baby, who just took those first wobbly steps. March 20, 2027, 12 PM')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-004', 'ja', 'はじめの一歩、はじめての誕生日', 'よちよちと最初の一歩を踏み出したわが子の1歳の誕生日会にご招待します。2027年3月20日 正午')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-004', 'zh', '第一步，第一个生日', '诚邀您参加刚学会蹒跚走路的宝宝的周岁宴。2027年3月20日 中午12点')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-004', 'es', 'Primeros pasos, primer cumpleaños', 'Te invitamos al primer cumpleaños de nuestro bebé, que ya da sus primeros pasitos. 20 de marzo de 2027, 12 h')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-004', 'vi', 'Bước đi đầu, sinh nhật đầu', 'Mời bạn dự tiệc thôi nôi của bé vừa chập chững những bước đầu tiên. 20/3/2027, 12 giờ trưa')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-004', 'pt', 'Primeiros passos, primeiro aniversário', 'Convidamos você para o primeiro aniversário do nosso bebê, que já dá os primeiros passinhos. 20 de março de 2027, 12h')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-004', 'id', 'Langkah Pertama, Ulang Tahun Pertama', 'Kami mengundang Anda ke ulang tahun pertama buah hati yang baru belajar melangkah. 20 Maret 2027, 12.00')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-004', 'fr', 'Premiers pas, premier anniversaire', 'Nous vous invitons au premier anniversaire de notre bébé, qui fait ses premiers pas. 20 mars 2027, 12 h')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-004', 'th', 'ก้าวแรก วันเกิดแรก', 'ขอเชิญร่วมงานวันเกิดครบ 1 ขวบของลูกน้อยที่เพิ่งตั้งไข่ก้าวแรก 20 มีนาคม 2027 เวลา 12.00 น.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-004', 'hi', 'पहले क़दम, पहला जन्मदिन', 'अभी-अभी डगमगाते पहले क़दम रखने वाले हमारे शिशु के पहले जन्मदिन पर आप आमंत्रित हैं। 20 मार्च 2027, दोपहर 12 बजे')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-004', 'tw', '第一步，第一個生日', '誠邀您參加剛學會蹣跚走路的寶寶的週歲宴。2027年3月20日 中午12點')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-004', 'de', 'Erste Schritte, erster Geburtstag', 'Du bist zum ersten Geburtstag unseres Babys eingeladen, das gerade die ersten wackeligen Schritte gemacht hat. 20. März 2027, 12 Uhr')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-004', 'it', 'Primi passi, primo compleanno', 'Sei invitato al primo compleanno del nostro bambino, che ha appena fatto i primi passi incerti. 20 marzo 2027, ore 12:00')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-004', 'ru', 'Первые шаги, первый день рождения', 'Приглашаем вас на первый день рождения нашего малыша, который только что сделал первые неуверенные шаги. 20 марта 2027, 12:00')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-004', 'tr', 'İlk adımlar, ilk yaş günü', 'Yeni yeni tökezleyerek ilk adımlarını atan bebeğimizin ilk yaş gününe davetlisiniz. 20 Mart 2027, 12.00')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-004', 'ms', 'Langkah pertama, hari lahir pertama', 'Anda dijemput ke hari lahir pertama bayi kami yang baru melangkah dengan terhuyung-hayang. 20 Mac 2027, 12 tengah hari')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-004', 'fil', 'Unang hakbang, unang kaarawan', 'Inaanyayahan kayo sa unang kaarawan ng aming baby na kakahakbang pa lang nang pasuray-suray. Marso 20, 2027, 12 PM')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-004', 'bn', 'প্রথম পদক্ষেপ, প্রথম জন্মদিন', 'সদ্য টলমল পায়ে হাঁটতে শেখা আমাদের শিশুর প্রথম জন্মদিনে আপনি আমন্ত্রিত। ২০ মার্চ, ২০২৭, দুপুর ১২টা')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-004', 'ar', 'أولى الخطوات، أول عيد ميلاد', 'أنتم مدعوون إلى عيد ميلاد طفلنا الأول الذي خطا للتو خطواته المتعثرة. 20 مارس 2027، 12 ظهرًا')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('first-birthday-004', 'background', null, '/cards/theme-first-birthday2-balloonshoes.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('first-birthday-005', 'first-birthday', '{"theme":"cake","palette":["#FFF0F5","#FFB6C1","#8E7CC3"],"seed":3325980}'::jsonb, '{"font":"noto-serif","titleSize":80,"bodySize":44,"color":"#2B2116","position":"center","panel":false,"style":"frame"}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-005', 'ko', '돌떡 나누는 날', '무지개떡처럼 알록달록 행복하게 자라길 함께 빌어 주세요. 2027년 3월 20일 낮 12시')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-005', 'en', 'Sharing Birthday Rice Cakes', 'Wish with us that our baby grows up happy and colorful like rainbow rice cake. March 20, 2027, 12 PM')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-005', 'ja', 'お祝いのお餅を分かち合う日', '虹色のお餅のように色とりどりに幸せに育つよう、一緒に願ってください。2027年3月20日 正午')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-005', 'zh', '分享周岁年糕的日子', '请和我们一起祝愿宝宝像彩虹糕一样多彩幸福地成长。2027年3月20日 中午12点')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-005', 'es', 'Día de compartir pasteles de arroz', 'Desea con nosotros que nuestro bebé crezca feliz y colorido como un pastel arcoíris. 20 de marzo de 2027, 12 h')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-005', 'vi', 'Ngày chia bánh mừng thôi nôi', 'Cùng chúc bé lớn lên hạnh phúc, rực rỡ như bánh gạo cầu vồng. 20/3/2027, 12 giờ trưa')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-005', 'pt', 'Dia de dividir bolinhos de arroz', 'Deseje conosco que nosso bebê cresça feliz e colorido como um bolinho arco-íris. 20 de março de 2027, 12h')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-005', 'id', 'Hari Berbagi Kue Beras', 'Doakan bersama kami agar buah hati tumbuh bahagia dan ceria seperti kue pelangi. 20 Maret 2027, 12.00')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-005', 'fr', 'Partageons les gâteaux de riz', 'Souhaitez avec nous que notre bébé grandisse heureux et coloré comme un gâteau arc-en-ciel. 20 mars 2027, 12 h')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-005', 'th', 'วันแบ่งปันขนมต็อก', 'มาร่วมอวยพรให้ลูกน้อยเติบโตอย่างมีความสุขหลากสีดั่งขนมต็อกสีรุ้ง 20 มีนาคม 2027 เวลา 12.00 น.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-005', 'hi', 'जन्मदिन की मिठाई बाँटें', 'हमारे साथ दुआ करें कि शिशु इंद्रधनुष जैसा रंगीन और खुश बड़ा हो। 20 मार्च 2027, दोपहर 12 बजे')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-005', 'tw', '分享週歲年糕的日子', '請和我們一起祝願寶寶像彩虹糕一樣多彩幸福地成長。2027年3月20日 中午12點')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-005', 'de', 'Geburtstagsreiskuchen teilen', 'Wünsch mit uns, dass unser Baby glücklich und bunt wie ein Regenbogen-Reiskuchen aufwächst. 20. März 2027, 12 Uhr')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-005', 'it', 'Condividiamo le torte di riso del compleanno', 'Desidera con noi che il nostro bambino cresca felice e colorato come la torta di riso arcobaleno. 20 marzo 2027, ore 12:00')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-005', 'ru', 'Делим праздничные рисовые лепёшки', 'Пожелайте вместе с нами, чтобы малыш рос счастливым и ярким, как радужная рисовая лепёшка. 20 марта 2027, 12:00')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-005', 'tr', 'Doğum günü pirinç keklerini paylaşıyoruz', 'Bebeğimizin gökkuşağı pirinç keki gibi mutlu ve renkli büyümesi için bizimle dilek tutun. 20 Mart 2027, 12.00')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-005', 'ms', 'Berkongsi kuih beras hari lahir', 'Berdoalah bersama kami agar bayi kami membesar gembira dan berwarna-warni seperti kuih beras pelangi. 20 Mac 2027, 12 tengah hari')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-005', 'fil', 'Pagbabahagi ng rice cake sa kaarawan', 'Humiling kasama namin na lumaking masaya at makulay ang aming baby tulad ng rainbow rice cake. Marso 20, 2027, 12 PM')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-005', 'bn', 'জন্মদিনের পিঠা ভাগ করে নিই', 'আমাদের শিশু যেন রংধনু পিঠার মতো সুখী ও রঙিন হয়ে বড় হয়, আমাদের সঙ্গে প্রার্থনা করুন। ২০ মার্চ, ২০২৭, দুপুর ১২টা')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-005', 'ar', 'نتشارك كعك عيد الميلاد', 'تمنوا معنا أن ينشأ طفلنا سعيدًا وملونًا كقوس قزح. 20 مارس 2027، 12 ظهرًا')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('first-birthday-005', 'background', null, '/cards/theme-first-birthday2-ricecake.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('first-birthday-006', 'first-birthday', '{"theme":"flowers","palette":["#EEE6FF","#B79CFF","#F6A6C9"],"seed":3333899}'::jsonb, '{"font":"noto-serif","titleSize":80,"bodySize":44,"color":"#2B2116","position":"center","panel":false,"style":"frame"}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-006', 'ko', '사랑으로 자란 1년', '보내 주신 사랑 덕분에 건강하게 첫 생일을 맞았습니다. 2027년 3월 20일 낮 12시 · 행복뷔페')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-006', 'en', 'A Year Grown in Love', 'Thanks to your love, our baby is turning one in good health. March 20, 2027, 12 PM · Happiness Buffet')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-006', 'ja', '愛で育った1年', '皆さまの愛のおかげで、元気に1歳の誕生日を迎えました。2027年3月20日 正午・ハッピービュッフェ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-006', 'zh', '在爱中成长的一年', '多亏大家的关爱，宝宝健康地迎来了第一个生日。2027年3月20日 中午12点 · 幸福自助餐厅')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-006', 'es', 'Un año creciendo con amor', 'Gracias a tu cariño, nuestro bebé cumple un año sano. 20 de marzo de 2027, 12 h · Buffet Felicidad')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-006', 'vi', 'Một năm lớn lên trong yêu thương', 'Nhờ tình yêu của mọi người, bé đã khỏe mạnh tròn một tuổi. 20/3/2027, 12 giờ trưa · Nhà hàng Hạnh Phúc')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-006', 'pt', 'Um ano crescendo com amor', 'Graças ao seu carinho, nosso bebê completa um ano com saúde. 20 de março de 2027, 12h · Buffet Felicidade')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-006', 'id', 'Setahun Tumbuh dalam Cinta', 'Berkat kasih sayang Anda, buah hati kami genap setahun dengan sehat. 20 Maret 2027, 12.00 · Restoran Bahagia')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-006', 'fr', 'Une année à grandir dans l’amour', 'Grâce à votre affection, notre bébé fête ses un an en pleine santé. 20 mars 2027, 12 h · Buffet Bonheur')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-006', 'th', 'หนึ่งปีที่เติบโตด้วยความรัก', 'ขอบคุณความรักที่มอบให้ ลูกน้อยมีสุขภาพแข็งแรงครบ 1 ขวบแล้ว 20 มีนาคม 2027 เวลา 12.00 น. · ร้านแฮปปี้บุฟเฟต์')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-006', 'hi', 'प्यार में बीता एक साल', 'आपके प्यार से हमारा शिशु स्वस्थ होकर एक साल का हो रहा है। 20 मार्च 2027, दोपहर 12 बजे · हैप्पीनेस बुफ़े')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-006', 'tw', '在愛中成長的一年', '多虧大家的關愛，寶寶健康地迎來了第一個生日。2027年3月20日 中午12點 · 幸福自助餐廳')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-006', 'de', 'Ein Jahr voller Liebe', 'Dank eurer Liebe wird unser Baby gesund ein Jahr alt. 20. März 2027, 12 Uhr · Buffet „Glück“')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-006', 'it', 'Un anno cresciuto nell’amore', 'Grazie al vostro amore, il nostro bambino compie un anno in buona salute. 20 marzo 2027, ore 12:00 · Buffet Felicità')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-006', 'ru', 'Год, выросший в любви', 'Благодаря вашей любви наш малыш здоровым встречает первый год. 20 марта 2027, 12:00 · Буфет «Счастье»')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-006', 'tr', 'Sevgiyle büyüyen bir yıl', 'Sevginiz sayesinde bebeğimiz sağlıkla bir yaşına giriyor. 20 Mart 2027, 12.00 · Mutluluk Büfe')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-006', 'ms', 'Setahun membesar dalam kasih sayang', 'Berkat kasih sayang anda, bayi kami genap setahun dengan sihat. 20 Mac 2027, 12 tengah hari · Bufet Kebahagiaan')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-006', 'fil', 'Isang taong lumaki sa pagmamahal', 'Dahil sa pagmamahal ninyo, isang taon na ang aming baby nang malusog. Marso 20, 2027, 12 PM · Happiness Buffet')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-006', 'bn', 'ভালোবাসায় বেড়ে ওঠা এক বছর', 'আপনাদের ভালোবাসায় আমাদের শিশু সুস্থভাবে এক বছরে পা দিচ্ছে। ২০ মার্চ, ২০২৭, দুপুর ১২টা · হ্যাপিনেস বুফে')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-006', 'ar', 'عام نما بالحب', 'بفضل حبكم، يبلغ طفلنا عامه الأول بصحة جيدة. 20 مارس 2027، 12 ظهرًا · مطعم السعادة')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('first-birthday-006', 'background', null, '/cards/theme-first-birthday2-teddy.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('first-birthday-007', 'first-birthday', '{"theme":"cake","palette":["#FFF0F5","#FFB6C1","#8E7CC3"],"seed":3341818}'::jsonb, '{"font":"noto-serif","titleSize":80,"bodySize":44,"color":"#2B2116","position":"center","panel":false,"style":"frame"}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-007', 'ko', '돌상 앞에서 만나요', '우리 아기의 첫 생일상에 소중한 분들을 모십니다. 2027년 3월 20일 낮 12시')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-007', 'en', 'Meet Us at the Birthday Table', 'We invite our dear ones to our baby''s first birthday table. March 20, 2027, 12 PM')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-007', 'ja', 'お祝いの膳の前で会いましょう', 'わが子の初めての誕生日の膳に、大切な皆さまをお招きします。2027年3月20日 正午')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-007', 'zh', '周岁桌前见', '诚邀亲友来到宝宝的第一个生日宴桌前。2027年3月20日 中午12点')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-007', 'es', 'Nos vemos en la mesa de cumpleaños', 'Invitamos a nuestros seres queridos a la mesa del primer cumpleaños de nuestro bebé. 20 de marzo de 2027, 12 h')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-007', 'vi', 'Hẹn gặp bên mâm thôi nôi', 'Trân trọng kính mời những người thân yêu đến mâm cỗ sinh nhật đầu tiên của bé. 20/3/2027, 12 giờ trưa')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-007', 'pt', 'Encontre-nos na mesa de aniversário', 'Convidamos nossos queridos para a mesa do primeiro aniversário do nosso bebê. 20 de março de 2027, 12h')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-007', 'id', 'Bertemu di Meja Ulang Tahun', 'Kami mengundang orang-orang tersayang ke meja ulang tahun pertama buah hati kami. 20 Maret 2027, 12.00')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-007', 'fr', 'Rendez-vous à la table d’anniversaire', 'Nous invitons nos proches à la table du premier anniversaire de notre bébé. 20 mars 2027, 12 h')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-007', 'th', 'พบกันที่โต๊ะวันเกิด', 'ขอเชิญคนสำคัญมาร่วมโต๊ะวันเกิดปีแรกของลูกน้อย 20 มีนาคม 2027 เวลา 12.00 น.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-007', 'hi', 'जन्मदिन की मेज़ पर मिलें', 'हमारे शिशु के पहले जन्मदिन पर अपनों को आमंत्रित करते हैं। 20 मार्च 2027, दोपहर 12 बजे')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-007', 'tw', '週歲桌前見', '誠邀親友來到寶寶的第一個生日宴桌前。2027年3月20日 中午12點')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-007', 'de', 'Triff uns am Geburtstagstisch', 'Wir laden unsere Liebsten an den Geburtstagstisch unseres Babys ein. 20. März 2027, 12 Uhr')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-007', 'it', 'Incontriamoci alla tavola del compleanno', 'Invitiamo le persone care alla tavola del primo compleanno del nostro bambino. 20 marzo 2027, ore 12:00')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-007', 'ru', 'Встретимся за праздничным столом', 'Приглашаем дорогих нам людей к столу первого дня рождения нашего малыша. 20 марта 2027, 12:00')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-007', 'tr', 'Doğum günü sofrasında buluşalım', 'Sevdiklerimizi bebeğimizin ilk yaş günü sofrasına davet ediyoruz. 20 Mart 2027, 12.00')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-007', 'ms', 'Berjumpa di meja hari lahir', 'Kami menjemput orang tersayang ke meja hari lahir pertama bayi kami. 20 Mac 2027, 12 tengah hari')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-007', 'fil', 'Magkita sa hapag ng kaarawan', 'Inaanyayahan namin ang mga mahal namin sa hapag ng unang kaarawan ng aming baby. Marso 20, 2027, 12 PM')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-007', 'bn', 'জন্মদিনের টেবিলে দেখা হবে', 'আমাদের শিশুর প্রথম জন্মদিনের টেবিলে প্রিয়জনদের আমন্ত্রণ জানাচ্ছি। ২০ মার্চ, ২০২৭, দুপুর ১২টা')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-007', 'ar', 'قابلونا على مائدة العيد', 'ندعو أحبائنا إلى مائدة عيد ميلاد طفلنا الأول. 20 مارس 2027، 12 ظهرًا')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('first-birthday-007', 'background', null, '/cards/theme-first-birthday2-doltable.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('first-birthday-008', 'first-birthday', '{"theme":"flowers","palette":["#FFF1D6","#FFC857","#F28C8C"],"seed":3349737}'::jsonb, '{"font":"noto-serif","titleSize":80,"bodySize":44,"color":"#2B2116","position":"center","panel":false,"style":"frame"}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-008', 'ko', '하나, 첫 번째 생일', '작은 촛불 하나에 큰 기쁨을 담았습니다. 2027년 3월 20일 낮 12시 · 행복뷔페')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-008', 'en', 'One: The First Birthday', 'One little candle holds a big joy. March 20, 2027, 12 PM · Happiness Buffet')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-008', 'ja', 'ひとつめの誕生日', '小さなろうそく一本に大きな喜びを込めました。2027年3月20日 正午・ハッピービュッフェ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-008', 'zh', '一岁，第一个生日', '一支小小的蜡烛，装满了大大的喜悦。2027年3月20日 中午12点 · 幸福自助餐厅')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-008', 'es', 'Uno: el primer cumpleaños', 'Una pequeña vela guarda una gran alegría. 20 de marzo de 2027, 12 h · Buffet Felicidad')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-008', 'vi', 'Một tuổi, sinh nhật đầu tiên', 'Một ngọn nến nhỏ chứa đựng niềm vui lớn. 20/3/2027, 12 giờ trưa · Nhà hàng Hạnh Phúc')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-008', 'pt', 'Um: o primeiro aniversário', 'Uma pequena vela guarda uma grande alegria. 20 de março de 2027, 12h · Buffet Felicidade')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-008', 'id', 'Satu: Ulang Tahun Pertama', 'Satu lilin kecil menyimpan kebahagiaan besar. 20 Maret 2027, 12.00 · Restoran Bahagia')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-008', 'fr', 'Un : le premier anniversaire', 'Une petite bougie pour une grande joie. 20 mars 2027, 12 h · Buffet Bonheur')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-008', 'th', 'หนึ่ง วันเกิดปีแรก', 'เทียนเล่มเล็กหนึ่งเล่มเต็มไปด้วยความสุขยิ่งใหญ่ 20 มีนาคม 2027 เวลา 12.00 น. · ร้านแฮปปี้บุฟเฟต์')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-008', 'hi', 'एक: पहला जन्मदिन', 'एक छोटी सी मोमबत्ती में बड़ी सी खुशी। 20 मार्च 2027, दोपहर 12 बजे · हैप्पीनेस बुफ़े')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-008', 'tw', '一歲，第一個生日', '一支小小的蠟燭，裝滿了大大的喜悅。2027年3月20日 中午12點 · 幸福自助餐廳')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-008', 'de', 'Eins: der erste Geburtstag', 'Eine kleine Kerze trägt eine große Freude. 20. März 2027, 12 Uhr · Buffet „Glück“')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-008', 'it', 'Uno: il primo compleanno', 'Una piccola candela racchiude una grande gioia. 20 marzo 2027, ore 12:00 · Buffet Felicità')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-008', 'ru', 'Один: первый день рождения', 'Одна маленькая свеча хранит большую радость. 20 марта 2027, 12:00 · Буфет «Счастье»')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-008', 'tr', 'Bir: ilk yaş günü', 'Tek bir küçük mum büyük bir sevinç taşıyor. 20 Mart 2027, 12.00 · Mutluluk Büfe')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-008', 'ms', 'Satu: hari lahir pertama', 'Sebatang lilin kecil memegang kegembiraan yang besar. 20 Mac 2027, 12 tengah hari · Bufet Kebahagiaan')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-008', 'fil', 'Isa: ang unang kaarawan', 'Isang munting kandila ang may hawak ng malaking saya. Marso 20, 2027, 12 PM · Happiness Buffet')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-008', 'bn', 'এক: প্রথম জন্মদিন', 'একটি ছোট্ট মোমবাতিতে বড় আনন্দ। ২০ মার্চ, ২০২৭, দুপুর ১২টা · হ্যাপিনেস বুফে')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-008', 'ar', 'واحد: العيد الأول', 'شمعة صغيرة واحدة تحمل فرحة كبيرة. 20 مارس 2027، 12 ظهرًا · مطعم السعادة')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('first-birthday-008', 'background', null, '/cards/theme-first-birthday2-cupcake.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('first-birthday-009', 'first-birthday', '{"theme":"cake","palette":["#FFF0F5","#FFB6C1","#8E7CC3"],"seed":3357656}'::jsonb, '{"font":"noto-serif","titleSize":80,"bodySize":44,"color":"#2B2116","position":"center","panel":false,"style":"frame"}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-009', 'ko', '꿈처럼 자란 우리 아기', '포근한 꿈속에서 무럭무럭 자란 아기의 돌잔치에 초대합니다. 2027년 3월 20일 낮 12시')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-009', 'en', 'Our Baby, Grown Like a Dream', 'You are invited to the first birthday of our baby, who grew up in cozy dreams. March 20, 2027, 12 PM')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-009', 'ja', '夢のように育ったわが子', 'やさしい夢の中ですくすく育った赤ちゃんの1歳の誕生日会にご招待します。2027年3月20日 正午')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-009', 'zh', '像梦一样长大的宝宝', '诚邀您参加在温暖梦乡中茁壮成长的宝宝的周岁宴。2027年3月20日 中午12点')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-009', 'es', 'Nuestro bebé, crecido como un sueño', 'Te invitamos al primer cumpleaños de nuestro bebé, que creció entre dulces sueños. 20 de marzo de 2027, 12 h')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-009', 'vi', 'Bé yêu lớn lên như giấc mơ', 'Mời bạn dự tiệc thôi nôi của bé đã lớn khôn trong những giấc mơ êm đềm. 20/3/2027, 12 giờ trưa')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-009', 'pt', 'Nosso bebê, crescido como um sonho', 'Convidamos você para o primeiro aniversário do nosso bebê, que cresceu entre sonhos doces. 20 de março de 2027, 12h')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-009', 'id', 'Buah Hati yang Tumbuh Seperti Mimpi', 'Kami mengundang Anda ke ulang tahun pertama buah hati yang tumbuh dalam mimpi yang hangat. 20 Maret 2027, 12.00')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-009', 'fr', 'Notre bébé, grandi comme un rêve', 'Nous vous invitons au premier anniversaire de notre bébé, qui a grandi dans de doux rêves. 20 mars 2027, 12 h')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-009', 'th', 'ลูกน้อยที่เติบโตดั่งความฝัน', 'ขอเชิญร่วมงานวันเกิดครบ 1 ขวบของลูกน้อยที่เติบโตในความฝันอันอบอุ่น 20 มีนาคม 2027 เวลา 12.00 น.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-009', 'hi', 'सपनों जैसा बड़ा हुआ शिशु', 'प्यारे सपनों में पले हमारे शिशु के पहले जन्मदिन पर आप आमंत्रित हैं। 20 मार्च 2027, दोपहर 12 बजे')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-009', 'tw', '像夢一樣長大的寶寶', '誠邀您參加在溫暖夢鄉中茁壯成長的寶寶的週歲宴。2027年3月20日 中午12點')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-009', 'de', 'Unser Baby, wie im Traum gewachsen', 'Du bist zum ersten Geburtstag unseres Babys eingeladen, das in gemütlichen Träumen gewachsen ist. 20. März 2027, 12 Uhr')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-009', 'it', 'Il nostro bambino, cresciuto come in un sogno', 'Sei invitato al primo compleanno del nostro bambino, cresciuto tra sogni accoglienti. 20 marzo 2027, ore 12:00')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-009', 'ru', 'Наш малыш, выросший как во сне', 'Приглашаем вас на первый день рождения малыша, выросшего в уютных снах. 20 марта 2027, 12:00')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-009', 'tr', 'Rüya gibi büyüyen bebeğimiz', 'Sıcacık rüyalarda büyüyen bebeğimizin ilk yaş gününe davetlisiniz. 20 Mart 2027, 12.00')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-009', 'ms', 'Bayi kami, membesar seperti mimpi', 'Anda dijemput ke hari lahir pertama bayi kami yang membesar dalam mimpi yang selesa. 20 Mac 2027, 12 tengah hari')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-009', 'fil', 'Ang baby namin, lumaking tila panaginip', 'Inaanyayahan kayo sa unang kaarawan ng aming baby na lumaki sa maaliwalas na panaginip. Marso 20, 2027, 12 PM')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-009', 'bn', 'আমাদের শিশু, স্বপ্নের মতো বড় হয়েছে', 'আরামদায়ক স্বপ্নে বড় হওয়া আমাদের শিশুর প্রথম জন্মদিনে আপনি আমন্ত্রিত। ২০ মার্চ, ২০২৭, দুপুর ১২টা')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-009', 'ar', 'طفلنا الذي كبر كالحلم', 'أنتم مدعوون إلى عيد ميلاد طفلنا الأول الذي نما في أحلام دافئة. 20 مارس 2027، 12 ظهرًا')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('first-birthday-009', 'background', null, '/cards/theme-first-birthday2-mobile.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('first-birthday-010', 'first-birthday', '{"theme":"flowers","palette":["#FFE4EC","#F7A8C0","#E85D8A"],"seed":3365575}'::jsonb, '{"font":"noto-serif","titleSize":80,"bodySize":44,"color":"#2B2116","position":"center","panel":false,"style":"frame"}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-010', 'ko', '한 살 축하해 주세요', '한 칸 한 칸 쌓아 온 1년, 함께 축하해 주세요. 2027년 3월 20일 낮 12시')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-010', 'en', 'Celebrate Our One-Year-Old', 'A year built block by block. Please celebrate with us. March 20, 2027, 12 PM')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-010', 'ja', '1歳をお祝いしてください', 'ひとつずつ積み重ねてきた1年を、一緒にお祝いしてください。2027年3月20日 正午')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-010', 'zh', '请为一岁的宝宝庆祝', '一块一块堆砌起来的一年，请和我们一起庆祝。2027年3月20日 中午12点')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-010', 'es', 'Celebra que cumple un año', 'Un año construido bloque a bloque. Celébralo con nosotros. 20 de marzo de 2027, 12 h')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-010', 'vi', 'Mừng bé tròn một tuổi', 'Một năm vun đắp từng chút một, mời bạn cùng chúc mừng. 20/3/2027, 12 giờ trưa')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-010', 'pt', 'Celebre o primeiro aninho', 'Um ano construído bloco a bloco. Venha celebrar conosco. 20 de março de 2027, 12h')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-010', 'id', 'Rayakan Usia Satu Tahun', 'Setahun yang tersusun sedikit demi sedikit. Rayakan bersama kami. 20 Maret 2027, 12.00')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-010', 'fr', 'Fêtez ses un an', 'Une année construite bloc après bloc. Fêtez-la avec nous. 20 mars 2027, 12 h')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-010', 'th', 'มาร่วมฉลองครบ 1 ขวบ', 'หนึ่งปีที่ค่อย ๆ ก่อร่างทีละก้าว มาร่วมฉลองกับเรา 20 มีนาคม 2027 เวลา 12.00 น.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-010', 'hi', 'हमारे एक साल के शिशु का उत्सव', 'ब्लॉक-दर-ब्लॉक बना एक साल। हमारे साथ जश्न मनाएँ। 20 मार्च 2027, दोपहर 12 बजे')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-010', 'tw', '請為一歲的寶寶慶祝', '一塊一塊堆砌起來的一年，請和我們一起慶祝。2027年3月20日 中午12點')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-010', 'de', 'Feiere unser Einjähriges', 'Ein Jahr, Baustein für Baustein gebaut. Bitte feiert mit uns. 20. März 2027, 12 Uhr')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-010', 'it', 'Festeggia il nostro piccolo di un anno', 'Un anno costruito mattoncino dopo mattoncino. Festeggia con noi. 20 marzo 2027, ore 12:00')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-010', 'ru', 'Отпразднуйте наш первый годик', 'Год, построенный кубик за кубиком. Отпразднуйте с нами. 20 марта 2027, 12:00')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-010', 'tr', 'Bir yaşımızı kutlayın', 'Blok blok inşa edilen bir yıl. Bizimle kutlayın. 20 Mart 2027, 12.00')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-010', 'ms', 'Raikan si kecil kami yang berusia setahun', 'Setahun dibina blok demi blok. Sudilah meraikan bersama kami. 20 Mac 2027, 12 tengah hari')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-010', 'fil', 'Ipagdiwang ang aming isang taong gulang', 'Isang taong binuo block by block. Pakisamahan kami sa pagdiriwang. Marso 20, 2027, 12 PM')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-010', 'bn', 'আমাদের এক বছর বয়সীকে উদযাপন করুন', 'ব্লকের পর ব্লক গড়ে তোলা এক বছর। আমাদের সঙ্গে উদযাপন করুন। ২০ মার্চ, ২০২৭, দুপুর ১২টা')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('first-birthday-010', 'ar', 'احتفلوا بطفلنا ذي العام', 'عام بُني قطعة قطعة. احتفلوا معنا. 20 مارس 2027، 12 ظهرًا')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('first-birthday-010', 'background', null, '/cards/theme-first-birthday2-blocks.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('diwali-001', 'diwali', '{"theme":"golden","palette":["#FFF6DC","#F2C14E","#B8860B"],"seed":3373494}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, true, null, 'diwali')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('diwali-001', 'ko', '행복한 디왈리', '디야 등불의 빛이 집 안 가득 기쁨으로 채워지길 바랍니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-001', 'en', 'Happy Diwali', 'May the light of the diyas fill your home with joy.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-001', 'ja', 'ハッピー・ディワリ', 'ディヤの灯りが、お家を喜びで満たしますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-001', 'zh', '排灯节快乐', '愿油灯的光芒让您的家充满喜悦。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-001', 'es', 'Feliz Diwali', 'Que la luz de las lámparas llene tu hogar de alegría.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-001', 'vi', 'Chúc mừng Diwali', 'Mong ánh sáng đèn dầu mang niềm vui ngập tràn ngôi nhà bạn.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-001', 'pt', 'Feliz Diwali', 'Que a luz das lamparinas encha sua casa de alegria.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-001', 'id', 'Selamat Diwali', 'Semoga cahaya pelita memenuhi rumahmu dengan sukacita.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-001', 'fr', 'Joyeux Diwali', 'Que la lumière des lampes remplisse votre maison de joie.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-001', 'th', 'สุขสันต์วันดิวาลี', 'ขอให้แสงตะเกียงเติมบ้านของคุณด้วยความสุข')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-001', 'hi', 'दिवाली की शुभकामनाएँ', 'दीयों की रोशनी आपके घर को खुशियों से भर दे।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-001', 'tw', '排燈節快樂', '願油燈的光芒讓您的家充滿喜悅。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-001', 'de', 'Frohes Diwali', 'Das Licht der Diyas soll dein Zuhause mit Freude erfüllen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-001', 'it', 'Buon Diwali', 'Che la luce dei diya riempia di gioia la tua casa.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-001', 'ru', 'Счастливой Дивали', 'Пусть свет дия наполнит ваш дом радостью.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-001', 'tr', 'Mutlu Diwali', 'Diyaların ışığı evini sevinçle doldursun.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-001', 'ms', 'Selamat Deepavali', 'Semoga cahaya pelita diya memenuhi rumah anda dengan kegembiraan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-001', 'fil', 'Maligayang Diwali', 'Nawa''y punuin ng liwanag ng mga diya ang bahay mo ng saya.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-001', 'bn', 'শুভ দীপাবলি', 'প্রদীপের আলো আপনার ঘর আনন্দে ভরে তুলুক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-001', 'ar', 'ديوالي سعيد', 'ليملأ نور الديّا بيتك فرحًا.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('diwali-001', 'background', null, '/cards/diwali-001.webp', 1080, 1080, 'webp', 'final', 'Canva AI (Magic Media)', 'imported 2026-12-05')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('diwali-002', 'diwali', '{"theme":"night","palette":["#1B1035","#3E2A78","#FFD27A"],"seed":3381413}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#FFFFFF","position":"top","panel":true}'::jsonb, true, null, 'diwali')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('diwali-002', 'ko', '빛의 축제', '당신의 삶에서 언제나 빛이 어둠을 이기길 바랍니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-002', 'en', 'Festival of Lights', 'May light always win over darkness in your life.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-002', 'ja', '光のお祭り', 'あなたの人生で、いつも光が闇に勝ちますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-002', 'zh', '光明的节日', '愿您的生活中，光明永远战胜黑暗。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-002', 'es', 'Festival de las Luces', 'Que en tu vida la luz siempre venza a la oscuridad.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-002', 'vi', 'Lễ hội Ánh sáng', 'Mong ánh sáng luôn chiến thắng bóng tối trong cuộc đời bạn.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-002', 'pt', 'Festival das Luzes', 'Que na sua vida a luz sempre vença a escuridão.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-002', 'id', 'Festival Cahaya', 'Semoga terang selalu mengalahkan gelap dalam hidupmu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-002', 'fr', 'La fête des lumières', 'Que la lumière l''emporte toujours sur l''obscurité dans votre vie.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-002', 'th', 'เทศกาลแห่งแสงสว่าง', 'ขอให้แสงสว่างชนะความมืดในชีวิตของคุณเสมอ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-002', 'hi', 'रोशनी का त्योहार', 'आपके जीवन में सदा उजाला अंधकार पर जीत पाए।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-002', 'tw', '光明的節日', '願您的生活中，光明永遠戰勝黑暗。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-002', 'de', 'Fest der Lichter', 'Das Licht soll in deinem Leben immer über die Dunkelheit siegen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-002', 'it', 'Festa delle luci', 'Che la luce vinca sempre sull’oscurità nella tua vita.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-002', 'ru', 'Праздник огней', 'Пусть свет всегда побеждает тьму в вашей жизни.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-002', 'tr', 'Işıklar Festivali', 'Hayatında ışık her zaman karanlığa galip gelsin.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-002', 'ms', 'Pesta Cahaya', 'Semoga cahaya sentiasa menewaskan kegelapan dalam hidup anda.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-002', 'fil', 'Pista ng mga Ilaw', 'Nawa''y laging manaig ang liwanag laban sa dilim sa buhay mo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-002', 'bn', 'আলোর উৎসব', 'আপনার জীবনে আলো সবসময় অন্ধকারকে জয় করুক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-002', 'ar', 'مهرجان الأضواء', 'ليغلب النور الظلام دائمًا في حياتك.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('diwali-002', 'background', null, '/cards/diwali-002.webp', 1080, 1080, 'webp', 'final', 'Canva AI (Magic Media)', 'imported 2026-12-05')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('diwali-003', 'diwali', '{"theme":"golden","palette":["#FFF6DC","#F2C14E","#B8860B"],"seed":3389332}'::jsonb, '{"font":"noto-sans","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"bottom","panel":true}'::jsonb, false, null, 'diwali')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('diwali-003', 'ko', '축복의 디팔리', '건강과 풍요, 행복이 함께하길 기원합니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-003', 'en', 'Shubh Deepavali', 'Wishing you health, wealth and happiness.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-003', 'ja', '祝福のディーパーヴァリ', '健康と豊かさと幸せをお祈りします。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-003', 'zh', '吉祥排灯节', '祝您健康、富足、幸福。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-003', 'es', 'Bendito Deepavali', 'Te deseo salud, prosperidad y felicidad.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-003', 'vi', 'Deepavali an lành', 'Chúc bạn sức khỏe, sung túc và hạnh phúc.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-003', 'pt', 'Abençoado Deepavali', 'Desejo a você saúde, prosperidade e felicidade.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-003', 'id', 'Deepavali Penuh Berkah', 'Semoga sehat, makmur, dan bahagia selalu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-003', 'fr', 'Heureux Deepavali', 'Je vous souhaite santé, prospérité et bonheur.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-003', 'th', 'ดีปาวลีอันเป็นมงคล', 'ขอให้มีสุขภาพดี มั่งคั่ง และมีความสุข')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-003', 'hi', 'शुभ दीपावली', 'आपको सुख, समृद्धि और अच्छी सेहत मिले।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-003', 'tw', '吉祥排燈節', '祝您健康、富足、幸福。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-003', 'de', 'Shubh Deepavali', 'Ich wünsche dir Gesundheit, Wohlstand und Glück.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-003', 'it', 'Shubh Deepavali', 'Ti auguro salute, prosperità e felicità.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-003', 'ru', 'Шубх Дипавали', 'Желаю вам здоровья, достатка и счастья.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-003', 'tr', 'Shubh Deepavali', 'Sana sağlık, bolluk ve mutluluk diliyorum.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-003', 'ms', 'Shubh Deepavali', 'Mendoakan kesihatan, kemakmuran dan kebahagiaan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-003', 'fil', 'Shubh Deepavali', 'Nais ko ang kalusugan, yaman, at kaligayahan mo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-003', 'bn', 'শুভ দীপাবলি', 'আপনার স্বাস্থ্য, সমৃদ্ধি ও সুখ কামনা করি।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-003', 'ar', 'شوب ديباولي', 'أتمنى لك الصحة والثروة والسعادة.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('diwali-003', 'background', null, '/cards/diwali-003.webp', 1080, 1080, 'webp', 'final', 'Canva AI (Magic Media)', 'imported 2026-12-05')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('diwali-004', 'diwali', '{"theme":"flowers","palette":["#FFE4EC","#F7A8C0","#E85D8A"],"seed":3397251}'::jsonb, '{"font":"gowun","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'diwali')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('diwali-004', 'ko', '빛나는 등불', '밝히는 등불마다 새로운 희망이 피어나길 바랍니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-004', 'en', 'Glowing Diyas', 'May every lamp you light bring new hope.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-004', 'ja', '輝く灯り', 'ともす灯りのひとつひとつに、新しい希望が宿りますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-004', 'zh', '闪耀的油灯', '愿您点亮的每一盏灯都带来新的希望。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-004', 'es', 'Lámparas que brillan', 'Que cada lámpara que enciendas traiga nueva esperanza.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-004', 'vi', 'Ngọn đèn lung linh', 'Mong mỗi ngọn đèn bạn thắp mang đến hy vọng mới.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-004', 'pt', 'Lamparinas brilhantes', 'Que cada lamparina acesa traga uma nova esperança.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-004', 'id', 'Pelita yang Bersinar', 'Semoga setiap pelita yang kamu nyalakan membawa harapan baru.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-004', 'fr', 'Lampes lumineuses', 'Que chaque lampe allumée apporte un nouvel espoir.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-004', 'th', 'ตะเกียงเรืองรอง', 'ขอให้ตะเกียงทุกดวงที่จุดนำความหวังใหม่มาให้')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-004', 'hi', 'जगमगाते दीये', 'आपका जलाया हर दीया नई उम्मीद लाए।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-004', 'tw', '閃耀的油燈', '願您點亮的每一盞燈都帶來新的希望。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-004', 'de', 'Leuchtende Diyas', 'Jede Lampe, die du entzündest, soll neue Hoffnung bringen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-004', 'it', 'Diya luminosi', 'Che ogni lampada che accendi porti nuova speranza.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-004', 'ru', 'Сияющие дии', 'Пусть каждая зажжённая лампа несёт новую надежду.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-004', 'tr', 'Parlayan diyalar', 'Yaktığın her lamba yeni bir umut getirsin.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-004', 'ms', 'Diya yang bercahaya', 'Semoga setiap pelita yang anda nyalakan membawa harapan baharu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-004', 'fil', 'Kumikinang na mga diya', 'Nawa''y magdala ng bagong pag-asa ang bawat ilaw na sisindihan mo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-004', 'bn', 'জ্বলজ্বলে প্রদীপ', 'আপনার জ্বালানো প্রতিটি প্রদীপ নতুন আশা নিয়ে আসুক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-004', 'ar', 'ديّا متوهجة', 'لتجلب كل مصباح تشعله أملًا جديدًا.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('diwali-004', 'background', null, '/cards/diwali-004.webp', 1080, 1080, 'webp', 'final', 'Canva AI (Magic Media)', 'imported 2026-12-05')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('diwali-005', 'diwali', '{"theme":"golden","palette":["#FFF6DC","#F2C14E","#B8860B"],"seed":3405170}'::jsonb, '{"font":"jua","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"top","panel":true}'::jsonb, false, null, 'diwali')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('diwali-005', 'ko', '달콤한 디왈리', '달콤한 과자와 따뜻한 마음을 함께 보냅니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-005', 'en', 'A Sweet Diwali', 'Sharing sweets and warm wishes with you.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-005', 'ja', '甘いディワリ', '甘いお菓子と温かい気持ちをお届けします。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-005', 'zh', '甜蜜排灯节', '送上甜点和温暖的祝福。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-005', 'es', 'Un Diwali dulce', 'Te envío dulces y mis mejores deseos.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-005', 'vi', 'Diwali ngọt ngào', 'Gửi bạn những món ngọt và lời chúc ấm áp.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-005', 'pt', 'Um Diwali doce', 'Envio doces e votos carinhosos para você.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-005', 'id', 'Diwali yang Manis', 'Mengirim manisan dan ucapan hangat untukmu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-005', 'fr', 'Un doux Diwali', 'Je vous envoie des douceurs et mes vœux chaleureux.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-005', 'th', 'ดิวาลีแสนหวาน', 'ส่งขนมหวานและคำอวยพรอันอบอุ่นมาให้คุณ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-005', 'hi', 'मीठी दिवाली', 'मिठाइयों के साथ ढेर सारी शुभकामनाएँ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-005', 'tw', '甜蜜排燈節', '送上甜點和溫暖的祝福。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-005', 'de', 'Ein süßes Diwali', 'Ich teile Süßigkeiten und herzliche Wünsche mit dir.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-005', 'it', 'Un dolce Diwali', 'Condivido dolci e calorosi auguri con te.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-005', 'ru', 'Сладкая Дивали', 'Делюсь с вами сладостями и тёплыми пожеланиями.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-005', 'tr', 'Tatlı bir Diwali', 'Seninle tatlılar ve sıcak dilekler paylaşıyorum.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-005', 'ms', 'Deepavali yang manis', 'Berkongsi manisan dan ucapan hangat dengan anda.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-005', 'fil', 'Isang matamis na Diwali', 'Ibinabahagi ang matatamis at mainit na hiling sa iyo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-005', 'bn', 'মিষ্টি দীপাবলি', 'আপনার সঙ্গে মিষ্টি ও উষ্ণ শুভেচ্ছা ভাগ করে নিচ্ছি।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-005', 'ar', 'ديوالي حلو', 'أشارككم الحلوى وأطيب التمنيات.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('diwali-005', 'background', null, '/cards/diwali-005.webp', 1080, 1080, 'webp', 'final', 'Canva AI (Magic Media)', 'imported 2026-12-05')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('diwali-006', 'diwali', '{"theme":"night","palette":["#1B1035","#3E2A78","#FFD27A"],"seed":3413089}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#FFFFFF","position":"bottom","panel":true}'::jsonb, false, null, 'diwali')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('diwali-006', 'ko', '행복의 랑골리', '랑골리처럼 알록달록한 날들이 이어지길 바랍니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-006', 'en', 'Rangoli of Happiness', 'May your days be as colorful as a rangoli.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-006', 'ja', '幸せのランゴーリー', 'ランゴーリーのように色とりどりの毎日になりますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-006', 'zh', '幸福的彩绘', '愿您的每一天都像彩绘地画一样缤纷。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-006', 'es', 'Rangoli de felicidad', 'Que tus días sean tan coloridos como un rangoli.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-006', 'vi', 'Rangoli hạnh phúc', 'Mong mỗi ngày của bạn rực rỡ như bức tranh rangoli.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-006', 'pt', 'Rangoli de felicidade', 'Que seus dias sejam tão coloridos quanto um rangoli.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-006', 'id', 'Rangoli Kebahagiaan', 'Semoga hari-harimu seindah warna rangoli.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-006', 'fr', 'Rangoli du bonheur', 'Que vos jours soient aussi colorés qu''un rangoli.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-006', 'th', 'รังโกลีแห่งความสุข', 'ขอให้ทุกวันของคุณสดใสเหมือนลายรังโกลี')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-006', 'hi', 'खुशियों की रंगोली', 'आपके दिन रंगोली जैसे रंग-बिरंगे हों।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-006', 'tw', '幸福的彩繪', '願您的每一天都像彩繪地畫一樣繽紛。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-006', 'de', 'Rangoli des Glücks', 'Deine Tage sollen so bunt sein wie ein Rangoli.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-006', 'it', 'Rangoli di felicità', 'Che i tuoi giorni siano colorati come un rangoli.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-006', 'ru', 'Ранголи счастья', 'Пусть ваши дни будут яркими, как ранголи.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-006', 'tr', 'Mutluluk rangolisi', 'Günlerin bir rangoli kadar renkli olsun.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-006', 'ms', 'Rangoli kebahagiaan', 'Semoga hari-hari anda sewarna-warni rangoli.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-006', 'fil', 'Rangoli ng kaligayahan', 'Nawa''y maging kasingkulay ng rangoli ang mga araw mo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-006', 'bn', 'সুখের রঙ্গোলি', 'আপনার দিনগুলো রঙ্গোলির মতো রঙিন হোক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-006', 'ar', 'رنغولي السعادة', 'لتكن أيامك ملونة كالرنغولي.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('diwali-006', 'background', null, '/cards/diwali-006.webp', 1080, 1080, 'webp', 'final', 'Canva AI (Magic Media)', 'imported 2026-12-05')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('diwali-007', 'diwali', '{"theme":"golden","palette":["#FFF6DC","#F2C14E","#B8860B"],"seed":3421008}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'diwali')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('diwali-007', 'ko', '반짝이는 밤', '디왈리의 밤처럼 반짝이는 한 해 되세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-007', 'en', 'Sparkling Night', 'May your year sparkle like Diwali night.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-007', 'ja', 'きらめく夜', 'ディワリの夜のように輝く一年になりますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-007', 'zh', '闪亮之夜', '愿您的一年像排灯节之夜一样闪耀。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-007', 'es', 'Noche brillante', 'Que tu año brille como la noche de Diwali.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-007', 'vi', 'Đêm lấp lánh', 'Chúc bạn một năm lấp lánh như đêm Diwali.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-007', 'pt', 'Noite cintilante', 'Que seu ano brilhe como a noite de Diwali.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-007', 'id', 'Malam Berkilau', 'Semoga tahunmu berkilau seperti malam Diwali.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-007', 'fr', 'Nuit scintillante', 'Que votre année brille comme la nuit de Diwali.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-007', 'th', 'ค่ำคืนระยิบระยับ', 'ขอให้ปีของคุณเปล่งประกายเหมือนคืนดิวาลี')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-007', 'hi', 'जगमग रात', 'आपका साल दिवाली की रात जैसा चमके।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-007', 'tw', '閃亮之夜', '願您的一年像排燈節之夜一樣閃耀。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-007', 'de', 'Funkelnde Nacht', 'Dein Jahr soll funkeln wie eine Diwali-Nacht.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-007', 'it', 'Notte scintillante', 'Che il tuo anno scintilli come una notte di Diwali.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-007', 'ru', 'Сверкающая ночь', 'Пусть ваш год сверкает, как ночь Дивали.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-007', 'tr', 'Işıl ışıl gece', 'Yılın bir Diwali gecesi gibi ışıldasın.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-007', 'ms', 'Malam berkilauan', 'Semoga tahun anda berkilauan seperti malam Deepavali.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-007', 'fil', 'Kumikislap na gabi', 'Nawa''y kumislap ang taon mo tulad ng gabi ng Diwali.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-007', 'bn', 'ঝলমলে রাত', 'আপনার বছর দীপাবলির রাতের মতো ঝলমল করুক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-007', 'ar', 'ليلة متلألئة', 'ليتلألأ عامك كليلة ديوالي.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('diwali-007', 'background', null, '/cards/diwali-007.webp', 1080, 1080, 'webp', 'final', 'Canva AI (Magic Media)', 'imported 2026-12-05')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('diwali-008', 'diwali', '{"theme":"flowers","palette":["#FFF1D6","#FFC857","#F28C8C"],"seed":3428927}'::jsonb, '{"font":"noto-sans","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"top","panel":true}'::jsonb, false, null, 'diwali')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('diwali-008', 'ko', '가족과 함께하는 디왈리', '사랑하는 사람들과 따뜻한 디왈리 보내세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-008', 'en', 'Diwali with Family', 'Have a warm Diwali with the people you love.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-008', 'ja', '家族と過ごすディワリ', '大切な人たちと温かいディワリをお過ごしください。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-008', 'zh', '与家人共度排灯节', '愿您与心爱的人共度温馨的排灯节。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-008', 'es', 'Diwali en familia', 'Disfruta de un cálido Diwali con tus seres queridos.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-008', 'vi', 'Diwali bên gia đình', 'Chúc bạn một mùa Diwali ấm áp bên người thân yêu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-008', 'pt', 'Diwali em família', 'Tenha um Diwali caloroso com quem você ama.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-008', 'id', 'Diwali Bersama Keluarga', 'Selamat menikmati Diwali yang hangat bersama orang tercinta.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-008', 'fr', 'Diwali en famille', 'Passez un Diwali chaleureux avec ceux que vous aimez.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-008', 'th', 'ดิวาลีกับครอบครัว', 'ขอให้มีดิวาลีที่อบอุ่นกับคนที่คุณรัก')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-008', 'hi', 'परिवार के साथ दिवाली', 'अपनों के साथ प्यार भरी दिवाली मनाएँ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-008', 'tw', '與家人共度排燈節', '願您與心愛的人共度溫馨的排燈節。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-008', 'de', 'Diwali mit der Familie', 'Hab ein warmes Diwali mit den Menschen, die du liebst.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-008', 'it', 'Diwali in famiglia', 'Passa un caldo Diwali con le persone che ami.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-008', 'ru', 'Дивали с семьёй', 'Проведите тёплую Дивали с теми, кого любите.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-008', 'tr', 'Ailenle Diwali', 'Sevdiklerinle sıcak bir Diwali geçir.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-008', 'ms', 'Deepavali bersama keluarga', 'Semoga Deepavali anda hangat bersama orang yang anda sayangi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-008', 'fil', 'Diwali kasama ang pamilya', 'Magkaroon ng mainit na Diwali kasama ang mga mahal mo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-008', 'bn', 'পরিবারের সঙ্গে দীপাবলি', 'যাদের ভালোবাসেন তাদের সঙ্গে উষ্ণ একটি দীপাবলি কাটান।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-008', 'ar', 'ديوالي مع العائلة', 'قضِ ديوالي دافئًا مع من تحب.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('diwali-008', 'background', null, '/cards/diwali-008.webp', 1080, 1080, 'webp', 'final', 'Canva AI (Magic Media)', 'imported 2026-12-05')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('diwali-009', 'diwali', '{"theme":"golden","palette":["#FFF6DC","#F2C14E","#B8860B"],"seed":3436846}'::jsonb, '{"font":"gowun","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"bottom","panel":true}'::jsonb, false, null, 'diwali')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('diwali-009', 'ko', '풍요로운 새해', '새해에는 성공과 풍요가 가득하길 바랍니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-009', 'en', 'A Prosperous New Year', 'May the new year bring you success and prosperity.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-009', 'ja', '実り多き新年', '新しい年が成功と豊かさにあふれますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-009', 'zh', '富足的新年', '愿新的一年带给您成功与富足。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-009', 'es', 'Un próspero año nuevo', 'Que el nuevo año te traiga éxito y prosperidad.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-009', 'vi', 'Năm mới sung túc', 'Mong năm mới mang đến cho bạn thành công và sung túc.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-009', 'pt', 'Um ano novo próspero', 'Que o novo ano traga sucesso e prosperidade.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-009', 'id', 'Tahun Baru yang Makmur', 'Semoga tahun baru membawa kesuksesan dan kemakmuran.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-009', 'fr', 'Une année prospère', 'Que la nouvelle année vous apporte succès et prospérité.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-009', 'th', 'ปีใหม่ที่รุ่งเรือง', 'ขอให้ปีใหม่นำความสำเร็จและความรุ่งเรืองมาให้')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-009', 'hi', 'समृद्ध नव वर्ष', 'नया साल आपके लिए सफलता और समृद्धि लाए।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-009', 'tw', '富足的新年', '願新的一年帶給您成功與富足。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-009', 'de', 'Ein erfolgreiches neues Jahr', 'Das neue Jahr soll dir Erfolg und Wohlstand bringen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-009', 'it', 'Un anno nuovo prospero', 'Che il nuovo anno ti porti successo e prosperità.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-009', 'ru', 'Благополучный новый год', 'Пусть новый год принесёт вам успех и процветание.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-009', 'tr', 'Bereketli bir yeni yıl', 'Yeni yıl sana başarı ve refah getirsin.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-009', 'ms', 'Tahun baharu yang makmur', 'Semoga tahun baharu membawa kejayaan dan kemakmuran kepada anda.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-009', 'fil', 'Isang masaganang bagong taon', 'Nawa''y magdala ng tagumpay at kasaganaan ang bagong taon.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-009', 'bn', 'সমৃদ্ধ নতুন বছর', 'নতুন বছর আপনার জন্য সাফল্য ও সমৃদ্ধি নিয়ে আসুক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-009', 'ar', 'عام جديد مزدهر', 'ليحمل لك العام الجديد النجاح والازدهار.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('diwali-009', 'background', null, '/cards/diwali-009.webp', 1080, 1080, 'webp', 'final', 'Canva AI (Magic Media)', 'imported 2026-12-05')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('diwali-010', 'diwali', '{"theme":"night","palette":["#1B1035","#3E2A78","#FFD27A"],"seed":3444765}'::jsonb, '{"font":"jua","titleSize":84,"bodySize":50,"color":"#FFFFFF","position":"center","panel":true}'::jsonb, false, null, 'diwali')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('diwali-010', 'ko', '평화와 빛', '평화와 빛이 늘 당신과 함께하길 바랍니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-010', 'en', 'Peace and Light', 'May peace and light stay with you always.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-010', 'ja', '平和と光', '平和と光がいつもあなたと共にありますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-010', 'zh', '平安与光明', '愿平安与光明永远伴随着您。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-010', 'es', 'Paz y luz', 'Que la paz y la luz te acompañen siempre.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-010', 'vi', 'Bình an và ánh sáng', 'Mong bình an và ánh sáng luôn ở bên bạn.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-010', 'pt', 'Paz e luz', 'Que a paz e a luz estejam sempre com você.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-010', 'id', 'Damai dan Cahaya', 'Semoga damai dan cahaya selalu menyertaimu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-010', 'fr', 'Paix et lumière', 'Que la paix et la lumière vous accompagnent toujours.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-010', 'th', 'สันติและแสงสว่าง', 'ขอให้สันติและแสงสว่างอยู่กับคุณตลอดไป')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-010', 'hi', 'शांति और प्रकाश', 'शांति और प्रकाश सदा आपके साथ रहें।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-010', 'tw', '平安與光明', '願平安與光明永遠伴隨著您。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-010', 'de', 'Frieden und Licht', 'Frieden und Licht sollen immer bei dir sein.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-010', 'it', 'Pace e luce', 'Che pace e luce restino sempre con te.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-010', 'ru', 'Мир и свет', 'Пусть мир и свет всегда будут с вами.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-010', 'tr', 'Huzur ve ışık', 'Huzur ve ışık hep seninle olsun.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-010', 'ms', 'Kedamaian dan cahaya', 'Semoga kedamaian dan cahaya sentiasa bersama anda.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-010', 'fil', 'Kapayapaan at liwanag', 'Nawa''y laging sumaiyo ang kapayapaan at liwanag.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-010', 'bn', 'শান্তি ও আলো', 'শান্তি ও আলো সবসময় আপনার সঙ্গে থাকুক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('diwali-010', 'ar', 'سلام ونور', 'ليبقَ السلام والنور معك دائمًا.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('diwali-010', 'background', null, '/cards/diwali-010.webp', 1080, 1080, 'webp', 'final', 'Canva AI (Magic Media)', 'imported 2026-12-05')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('holi-001', 'holi', '{"theme":"flowers","palette":["#FFE4EC","#F7A8C0","#E85D8A"],"seed":3452684}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"bottom","panel":true}'::jsonb, true, null, 'holi')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('holi-001', 'ko', '행복한 홀리', '기쁨의 모든 색깔로 당신의 삶이 물들길 바랍니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-001', 'en', 'Happy Holi', 'May your life be filled with every color of joy.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-001', 'ja', 'ハッピー・ホーリー', 'あなたの人生が、喜びのすべての色で満たされますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-001', 'zh', '洒红节快乐', '愿您的生活充满各种喜悦的色彩。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-001', 'es', 'Feliz Holi', 'Que tu vida se llene de todos los colores de la alegría.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-001', 'vi', 'Chúc mừng lễ Holi', 'Mong cuộc sống của bạn ngập tràn mọi sắc màu niềm vui.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-001', 'pt', 'Feliz Holi', 'Que sua vida se encha de todas as cores da alegria.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-001', 'id', 'Selamat Holi', 'Semoga hidupmu dipenuhi semua warna kebahagiaan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-001', 'fr', 'Joyeuse Holi', 'Que votre vie se remplisse de toutes les couleurs de la joie.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-001', 'th', 'สุขสันต์วันโฮลี', 'ขอให้ชีวิตของคุณเต็มไปด้วยสีสันแห่งความสุข')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-001', 'hi', 'होली की शुभकामनाएँ', 'आपका जीवन खुशियों के हर रंग से भर जाए।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-001', 'tw', '灑紅節快樂', '願您的生活充滿各種喜悅的色彩。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-001', 'de', 'Frohes Holi', 'Dein Leben soll von allen Farben der Freude erfüllt sein.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-001', 'it', 'Buon Holi', 'Che la tua vita sia piena di tutti i colori della gioia.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-001', 'ru', 'Счастливого Холи', 'Пусть ваша жизнь наполнится всеми красками радости.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-001', 'tr', 'Mutlu Holi', 'Hayatın sevincin tüm renkleriyle dolsun.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-001', 'ms', 'Selamat Holi', 'Semoga hidup anda dipenuhi semua warna kegembiraan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-001', 'fil', 'Maligayang Holi', 'Nawa''y mapuno ng lahat ng kulay ng saya ang buhay mo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-001', 'bn', 'শুভ হোলি', 'আপনার জীবন আনন্দের সব রঙে ভরে উঠুক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-001', 'ar', 'هولي سعيد', 'لتمتلئ حياتك بكل ألوان الفرح.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('holi-001', 'background', null, '/cards/holi-001.webp', 1080, 1080, 'webp', 'final', 'Canva AI (Magic Media)', 'imported 2026-12-05')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('holi-002', 'holi', '{"theme":"watercolor","palette":["#F4F1FF","#C7B8F5","#F9C6D3"],"seed":3460603}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, true, null, 'holi')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('holi-002', 'ko', '사랑의 색깔', '사랑과 웃음으로 세상을 물들여요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-002', 'en', 'Colors of Love', 'Let''s color the world with love and laughter.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-002', 'ja', '愛の色', '愛と笑顔で世界を色どりましょう。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-002', 'zh', '爱的色彩', '让我们用爱与欢笑为世界上色。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-002', 'es', 'Colores del amor', 'Pintemos el mundo de amor y risas.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-002', 'vi', 'Sắc màu yêu thương', 'Cùng tô màu thế giới bằng tình yêu và tiếng cười.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-002', 'pt', 'Cores do amor', 'Vamos colorir o mundo com amor e risadas.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-002', 'id', 'Warna Cinta', 'Mari warnai dunia dengan cinta dan tawa.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-002', 'fr', 'Les couleurs de l''amour', 'Colorons le monde d''amour et de rires.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-002', 'th', 'สีสันแห่งความรัก', 'มาระบายโลกด้วยความรักและเสียงหัวเราะกัน')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-002', 'hi', 'प्यार के रंग', 'आइए, दुनिया को प्यार और हँसी से रंग दें।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-002', 'tw', '愛的色彩', '讓我們用愛與歡笑為世界上色。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-002', 'de', 'Farben der Liebe', 'Lass uns die Welt mit Liebe und Lachen färben.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-002', 'it', 'Colori dell’amore', 'Coloriamo il mondo di amore e risate.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-002', 'ru', 'Краски любви', 'Давайте раскрасим мир любовью и смехом.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-002', 'tr', 'Sevginin renkleri', 'Dünyayı sevgi ve kahkahayla renklendirelim.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-002', 'ms', 'Warna-warna cinta', 'Marilah kita mewarnai dunia dengan cinta dan ketawa.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-002', 'fil', 'Mga kulay ng pag-ibig', 'Kulayan natin ang mundo ng pag-ibig at tawa.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-002', 'bn', 'ভালোবাসার রঙ', 'এসো, ভালোবাসা ও হাসি দিয়ে পৃথিবীকে রাঙিয়ে দিই।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-002', 'ar', 'ألوان الحب', 'لنلوّن العالم بالحب والضحك.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('holi-002', 'background', null, '/cards/holi-002.webp', 1080, 1080, 'webp', 'final', 'Canva AI (Magic Media)', 'imported 2026-12-05')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('holi-003', 'holi', '{"theme":"cake","palette":["#FFF0F5","#FFB6C1","#8E7CC3"],"seed":3468522}'::jsonb, '{"font":"noto-sans","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"top","panel":true}'::jsonb, false, null, 'holi')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('holi-003', 'ko', '색의 축제', '밝고 알록달록한 홀리 보내세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-003', 'en', 'Festival of Colors', 'Wishing you a bright and colorful Holi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-003', 'ja', '色彩のお祭り', '明るくカラフルなホーリーをお過ごしください。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-003', 'zh', '色彩的节日', '祝您度过明亮多彩的洒红节。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-003', 'es', 'Festival de los Colores', 'Te deseo un Holi brillante y lleno de color.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-003', 'vi', 'Lễ hội Sắc màu', 'Chúc bạn một mùa Holi rực rỡ sắc màu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-003', 'pt', 'Festival das Cores', 'Desejo a você um Holi alegre e colorido.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-003', 'id', 'Festival Warna', 'Selamat menikmati Holi yang cerah dan penuh warna.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-003', 'fr', 'La fête des couleurs', 'Je vous souhaite une Holi lumineuse et colorée.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-003', 'th', 'เทศกาลแห่งสีสัน', 'ขอให้มีวันโฮลีที่สดใสและเต็มไปด้วยสีสัน')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-003', 'hi', 'रंगों का त्योहार', 'आपको रंग-बिरंगी, उजली होली की शुभकामनाएँ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-003', 'tw', '色彩的節日', '祝您度過明亮多彩的灑紅節。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-003', 'de', 'Fest der Farben', 'Ich wünsche dir ein helles und buntes Holi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-003', 'it', 'Festa dei colori', 'Ti auguro un Holi luminoso e colorato.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-003', 'ru', 'Праздник красок', 'Желаю яркого и красочного Холи.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-003', 'tr', 'Renkler Festivali', 'Sana parlak ve renkli bir Holi diliyorum.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-003', 'ms', 'Pesta Warna', 'Mendoakan Holi yang cerah dan berwarna-warni.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-003', 'fil', 'Pista ng mga Kulay', 'Nais ko ang maliwanag at makulay na Holi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-003', 'bn', 'রঙের উৎসব', 'আপনাকে উজ্জ্বল ও রঙিন হোলির শুভেচ্ছা।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-003', 'ar', 'مهرجان الألوان', 'أتمنى لك هولي مشرقًا وملونًا.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('holi-003', 'background', null, '/cards/holi-003.webp', 1080, 1080, 'webp', 'final', 'Canva AI (Magic Media)', 'imported 2026-12-05')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('holi-004', 'holi', '{"theme":"sunrise","palette":["#FFB36B","#FFDCA8","#FF7E5F"],"seed":3476441}'::jsonb, '{"font":"gowun","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"bottom","panel":true}'::jsonb, false, null, 'holi')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('holi-004', 'ko', '봄이 왔어요', '색깔과 미소로 봄을 맞이해요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-004', 'en', 'Spring Is Here', 'Welcome spring with colors and smiles.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-004', 'ja', '春が来ました', '色と笑顔で春を迎えましょう。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-004', 'zh', '春天来了', '用色彩和笑容迎接春天。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
commit;
