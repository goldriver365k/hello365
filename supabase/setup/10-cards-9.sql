-- HelloCard365 setup 10: card data part 9 of 10 (safe to run again)
begin;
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
insert into public.card_translations (card_id, language, title, body) values ('holi-004', 'es', 'Llegó la primavera', 'Recibe la primavera con colores y sonrisas.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-004', 'vi', 'Mùa xuân đã đến', 'Đón mùa xuân bằng sắc màu và nụ cười.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-004', 'pt', 'A primavera chegou', 'Receba a primavera com cores e sorrisos.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-004', 'id', 'Musim Semi Tiba', 'Sambut musim semi dengan warna dan senyuman.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-004', 'fr', 'Le printemps est là', 'Accueillez le printemps avec des couleurs et des sourires.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-004', 'th', 'ฤดูใบไม้ผลิมาแล้ว', 'ต้อนรับฤดูใบไม้ผลิด้วยสีสันและรอยยิ้ม')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-004', 'hi', 'बसंत आया', 'रंगों और मुस्कानों से बसंत का स्वागत करें।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-004', 'tw', '春天來了', '用色彩和笑容迎接春天。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-004', 'de', 'Der Frühling ist da', 'Begrüße den Frühling mit Farben und Lächeln.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-004', 'it', 'È arrivata la primavera', 'Accogli la primavera con colori e sorrisi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-004', 'ru', 'Пришла весна', 'Встретьте весну красками и улыбками.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-004', 'tr', 'Bahar geldi', 'Baharı renkler ve gülümsemelerle karşıla.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-004', 'ms', 'Musim bunga telah tiba', 'Sambutlah musim bunga dengan warna dan senyuman.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-004', 'fil', 'Narito na ang tagsibol', 'Salubungin ang tagsibol nang may kulay at ngiti.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-004', 'bn', 'বসন্ত এসেছে', 'রঙ ও হাসি দিয়ে বসন্তকে স্বাগত জানান।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-004', 'ar', 'الربيع هنا', 'رحبوا بالربيع بالألوان والابتسامات.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('holi-004', 'background', null, '/cards/holi-004.webp', 1080, 1080, 'webp', 'final', 'Canva AI (Magic Media)', 'imported 2026-12-05')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('holi-005', 'holi', '{"theme":"flowers","palette":["#FFF1D6","#FFC857","#F28C8C"],"seed":3484360}'::jsonb, '{"font":"jua","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'holi')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('holi-005', 'ko', '기쁨이 톡톡', '오늘 하루 곳곳에 행복이 퍼지길 바랍니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-005', 'en', 'A Splash of Joy', 'May happiness splash all over your day.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-005', 'ja', '喜びのしぶき', '今日一日に、幸せがたくさん広がりますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-005', 'zh', '欢乐四溅', '愿幸福洒满您的一整天。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-005', 'es', 'Un chapuzón de alegría', 'Que la felicidad salpique todo tu día.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-005', 'vi', 'Niềm vui tung tóe', 'Mong hạnh phúc lan tỏa khắp ngày của bạn.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-005', 'pt', 'Um respingo de alegria', 'Que a felicidade respingue por todo o seu dia.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-005', 'id', 'Percikan Bahagia', 'Semoga kebahagiaan memercik di sepanjang harimu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-005', 'fr', 'Une pluie de joie', 'Que le bonheur éclabousse toute votre journée.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-005', 'th', 'ความสุขสาดกระจาย', 'ขอให้ความสุขสาดกระจายไปทั่ววันของคุณ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-005', 'hi', 'खुशियों की बौछार', 'आपके पूरे दिन पर खुशियों की बौछार हो।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-005', 'tw', '歡樂四濺', '願幸福灑滿您的一整天。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-005', 'de', 'Ein Spritzer Freude', 'Glück soll über deinen ganzen Tag spritzen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-005', 'it', 'Una spruzzata di gioia', 'Che la felicità schizzi su tutta la tua giornata.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-005', 'ru', 'Всплеск радости', 'Пусть счастье брызнет на весь ваш день.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-005', 'tr', 'Bir damla sevinç', 'Mutluluk bütün gününe sıçrasın.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-005', 'ms', 'Percikan kegembiraan', 'Semoga kebahagiaan terpercik ke seluruh hari anda.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-005', 'fil', 'Tilamsik ng saya', 'Nawa''y tumilamsik ang kaligayahan sa buong araw mo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-005', 'bn', 'আনন্দের ছিটে', 'সুখ আপনার সারাদিনে ছড়িয়ে পড়ুক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-005', 'ar', 'رشة فرح', 'لتتناثر السعادة على يومك كله.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('holi-005', 'background', null, '/cards/holi-005.webp', 1080, 1080, 'webp', 'final', 'Canva AI (Magic Media)', 'imported 2026-12-05')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('holi-006', 'holi', '{"theme":"watercolor","palette":["#EFFAF4","#A8E6CF","#FFD3B6"],"seed":3492279}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"top","panel":true}'::jsonb, false, null, 'holi')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('holi-006', 'ko', '친구와 함께하는 홀리', '색가루 놀이하며 즐거운 추억 만드세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-006', 'en', 'Holi with Friends', 'Play with colors and make sweet memories.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-006', 'ja', '友だちとホーリー', '色をかけ合って、楽しい思い出を作りましょう。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-006', 'zh', '与朋友共度洒红节', '一起玩色彩，留下甜蜜的回忆。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-006', 'es', 'Holi con amigos', 'Juega con colores y crea dulces recuerdos.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-006', 'vi', 'Holi cùng bạn bè', 'Chơi đùa với sắc màu và tạo kỷ niệm ngọt ngào.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-006', 'pt', 'Holi com amigos', 'Brinque com as cores e crie doces lembranças.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-006', 'id', 'Holi Bersama Teman', 'Bermain warna dan ciptakan kenangan manis.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-006', 'fr', 'Holi entre amis', 'Jouez avec les couleurs et créez de doux souvenirs.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-006', 'th', 'โฮลีกับเพื่อน ๆ', 'เล่นสาดสีและสร้างความทรงจำแสนหวาน')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-006', 'hi', 'दोस्तों के साथ होली', 'रंग खेलें और मीठी यादें बनाएँ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-006', 'tw', '與朋友共度灑紅節', '一起玩色彩，留下甜蜜的回憶。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-006', 'de', 'Holi mit Freunden', 'Spielt mit Farben und schafft süße Erinnerungen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-006', 'it', 'Holi con gli amici', 'Giocate con i colori e create dolci ricordi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-006', 'ru', 'Холи с друзьями', 'Играйте красками и создавайте сладкие воспоминания.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-006', 'tr', 'Arkadaşlarla Holi', 'Renklerle oynayın ve tatlı anılar biriktirin.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-006', 'ms', 'Holi bersama rakan', 'Bermain dengan warna dan cipta kenangan manis.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-006', 'fil', 'Holi kasama ang mga kaibigan', 'Maglaro sa mga kulay at gumawa ng matatamis na alaala.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-006', 'bn', 'বন্ধুদের সঙ্গে হোলি', 'রঙে খেলুন আর মিষ্টি স্মৃতি গড়ুন।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-006', 'ar', 'هولي مع الأصدقاء', 'العبوا بالألوان واصنعوا ذكريات حلوة.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('holi-006', 'background', null, '/cards/holi-006.webp', 1080, 1080, 'webp', 'final', 'Canva AI (Magic Media)', 'imported 2026-12-05')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('holi-007', 'holi', '{"theme":"cake","palette":["#FFF0F5","#FFB6C1","#8E7CC3"],"seed":3500198}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"bottom","panel":true}'::jsonb, false, null, 'holi')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('holi-007', 'ko', '오늘은 홀리니까!', '크게 웃으며 오늘의 색깔을 즐기세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-007', 'en', 'Don''t Mind, It''s Holi!', 'Laugh out loud and enjoy the colors today.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-007', 'ja', '今日はホーリーだから！', '思いきり笑って、今日の色を楽しんで。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-007', 'zh', '今天是洒红节！', '开怀大笑，尽情享受今天的色彩。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-007', 'es', '¡No te enojes, es Holi!', 'Ríe a carcajadas y disfruta hoy de los colores.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-007', 'vi', 'Đừng giận nhé, Holi mà!', 'Hãy cười thật to và tận hưởng sắc màu hôm nay.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-007', 'pt', 'Não se zangue, é Holi!', 'Ria alto e aproveite as cores hoje.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-007', 'id', 'Jangan Marah, Ini Holi!', 'Tertawalah lepas dan nikmati warna hari ini.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-007', 'fr', 'Pas de rancune, c''est Holi !', 'Riez aux éclats et profitez des couleurs aujourd''hui.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-007', 'th', 'อย่าโกรธนะ วันนี้วันโฮลี!', 'หัวเราะดัง ๆ และสนุกกับสีสันวันนี้')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-007', 'hi', 'बुरा न मानो, होली है!', 'खुलकर हँसें और आज रंगों का आनंद लें।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-007', 'tw', '今天是灑紅節！', '開懷大笑，盡情享受今天的色彩。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-007', 'de', 'Nimm’s nicht übel, es ist Holi!', 'Lach laut und genieße heute die Farben.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-007', 'it', 'Non ti offendere, è Holi!', 'Ridi a squarciagola e goditi i colori oggi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-007', 'ru', 'Не обижайся, это Холи!', 'Смейтесь от души и наслаждайтесь красками сегодня.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-007', 'tr', 'Aldırma, bu Holi!', 'Bugün kahkahayı bas ve renklerin tadını çıkar.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-007', 'ms', 'Jangan ambil hati, ini Holi!', 'Ketawalah sepuasnya dan nikmati warna-warna hari ini.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-007', 'fil', 'Huwag magalit, Holi ito!', 'Tumawa nang malakas at mag-enjoy sa mga kulay ngayon.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-007', 'bn', 'কিছু মনে কোরো না, আজ হোলি!', 'প্রাণখুলে হাসুন আর আজ রঙ উপভোগ করুন।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-007', 'ar', 'لا تغضب، إنه هولي!', 'اضحك بصوت عالٍ واستمتع بالألوان اليوم.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('holi-007', 'background', null, '/cards/holi-007.webp', 1080, 1080, 'webp', 'final', 'Canva AI (Magic Media)', 'imported 2026-12-05')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('holi-008', 'holi', '{"theme":"sunrise","palette":["#F9D976","#F39F86","#E9A23B"],"seed":3508117}'::jsonb, '{"font":"noto-sans","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'holi')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('holi-008', 'ko', '달콤한 구지야', '홀리를 맞아 달콤한 간식과 인사를 보냅니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-008', 'en', 'Sweet Gujiya', 'Sweet treats and sweet wishes for you this Holi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-008', 'ja', '甘いグジヤ', 'ホーリーに、甘いお菓子と甘い願いを届けます。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-008', 'zh', '甜甜的古吉亚', '洒红节送上甜点和甜蜜的祝福。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-008', 'es', 'Dulce gujiya', 'Dulces y buenos deseos para ti en este Holi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-008', 'vi', 'Bánh gujiya ngọt ngào', 'Gửi bạn món ngọt và lời chúc ngọt ngào mùa Holi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-008', 'pt', 'Doce gujiya', 'Doces e bons votos para você neste Holi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-008', 'id', 'Gujiya yang Manis', 'Kudapan manis dan ucapan manis untukmu di hari Holi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-008', 'fr', 'Douce gujiya', 'Des douceurs et de doux vœux pour vous en ce jour de Holi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-008', 'th', 'ขนมกุจิยาแสนหวาน', 'ส่งขนมหวานและคำอวยพรหวาน ๆ ในวันโฮลี')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-008', 'hi', 'मीठी गुझिया', 'इस होली पर मीठी गुझिया और मीठी शुभकामनाएँ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-008', 'tw', '甜甜的古吉亞', '灑紅節送上甜點和甜蜜的祝福。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-008', 'de', 'Süße Gujiya', 'Süße Leckereien und süße Wünsche zu diesem Holi für dich.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-008', 'it', 'Dolci gujiya', 'Dolcetti e dolci auguri per te in questo Holi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-008', 'ru', 'Сладкая гуджия', 'Сладости и тёплые пожелания вам на этот Холи.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-008', 'tr', 'Tatlı gujiya', 'Bu Holi’de sana tatlı ikramlar ve tatlı dilekler.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-008', 'ms', 'Gujiya yang manis', 'Juadah manis dan ucapan manis untuk anda pada Holi ini.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-008', 'fil', 'Matamis na gujiya', 'Matatamis na pagkain at matatamis na hiling para sa iyo ngayong Holi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-008', 'bn', 'মিষ্টি গুজিয়া', 'এই হোলিতে আপনার জন্য মিষ্টি খাবার আর মিষ্টি শুভেচ্ছা।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-008', 'ar', 'غوجيا حلوة', 'حلويات حلوة وأمنيات حلوة لك في هولي.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('holi-008', 'background', null, '/cards/holi-008.webp', 1080, 1080, 'webp', 'final', 'Canva AI (Magic Media)', 'imported 2026-12-05')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('holi-009', 'holi', '{"theme":"flowers","palette":["#EEE6FF","#B79CFF","#F6A6C9"],"seed":3516036}'::jsonb, '{"font":"gowun","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"top","panel":true}'::jsonb, false, null, 'holi')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('holi-009', 'ko', '우정의 색깔', '묵은 다툼은 사라지고 우정은 더 빛나길 바랍니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-009', 'en', 'Colors of Friendship', 'May old quarrels fade and friendships shine.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-009', 'ja', '友情の色', '昔のけんかは消えて、友情がもっと輝きますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-009', 'zh', '友谊的色彩', '愿旧日的争执消散，友谊更加闪亮。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-009', 'es', 'Colores de la amistad', 'Que las viejas peleas se borren y la amistad brille.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-009', 'vi', 'Sắc màu tình bạn', 'Mong giận hờn cũ tan biến, tình bạn thêm rạng rỡ.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-009', 'pt', 'Cores da amizade', 'Que as velhas brigas se apaguem e a amizade brilhe.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-009', 'id', 'Warna Persahabatan', 'Semoga pertengkaran lama hilang dan persahabatan bersinar.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-009', 'fr', 'Les couleurs de l''amitié', 'Que les vieilles querelles s''effacent et que l''amitié brille.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-009', 'th', 'สีสันแห่งมิตรภาพ', 'ขอให้เรื่องบาดหมางเก่าจางหาย และมิตรภาพสดใส')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-009', 'hi', 'दोस्ती के रंग', 'पुराने गिले-शिकवे मिटें और दोस्ती चमके।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-009', 'tw', '友誼的色彩', '願舊日的爭執消散，友誼更加閃亮。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-009', 'de', 'Farben der Freundschaft', 'Alter Streit soll verblassen, Freundschaft erstrahlen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-009', 'it', 'Colori dell’amicizia', 'Che i vecchi litigi svaniscano e le amicizie brillino.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-009', 'ru', 'Краски дружбы', 'Пусть старые ссоры исчезнут, а дружба засияет.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-009', 'tr', 'Dostluğun renkleri', 'Eski kırgınlıklar silinsin, dostluklar parlasın.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-009', 'ms', 'Warna persahabatan', 'Semoga pertelingkahan lama pudar dan persahabatan bersinar.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-009', 'fil', 'Mga kulay ng pagkakaibigan', 'Nawa''y mawala ang lumang away at magningning ang pagkakaibigan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-009', 'bn', 'বন্ধুত্বের রঙ', 'পুরোনো ঝগড়া মুছে যাক আর বন্ধুত্ব উজ্জ্বল হোক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-009', 'ar', 'ألوان الصداقة', 'لتتلاشى الخلافات القديمة وتتألق الصداقات.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('holi-009', 'background', null, '/cards/holi-009.webp', 1080, 1080, 'webp', 'final', 'Canva AI (Magic Media)', 'imported 2026-12-05')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('holi-010', 'holi', '{"theme":"watercolor","palette":["#FDF2E9","#F8C8A8","#A8D8EA"],"seed":3523955}'::jsonb, '{"font":"jua","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"bottom","panel":true}'::jsonb, false, null, 'holi')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('holi-010', 'ko', '무지개 같은 하루', '모든 색깔이 행운을 가져다주길 바랍니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-010', 'en', 'A Rainbow Day', 'May every color bring you good luck.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-010', 'ja', '虹色の一日', 'すべての色が幸運を運んできますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-010', 'zh', '彩虹般的一天', '愿每一种颜色都为您带来好运。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-010', 'es', 'Un día arcoíris', 'Que cada color te traiga buena suerte.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-010', 'vi', 'Một ngày cầu vồng', 'Mong mỗi sắc màu mang đến may mắn cho bạn.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-010', 'pt', 'Um dia arco-íris', 'Que cada cor traga boa sorte para você.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-010', 'id', 'Hari Pelangi', 'Semoga setiap warna membawa keberuntungan untukmu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-010', 'fr', 'Une journée arc-en-ciel', 'Que chaque couleur vous porte bonheur.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-010', 'th', 'วันสีรุ้ง', 'ขอให้ทุกสีนำโชคดีมาให้คุณ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-010', 'hi', 'इंद्रधनुषी दिन', 'हर रंग आपके लिए सौभाग्य लाए।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-010', 'tw', '彩虹般的一天', '願每一種顏色都為您帶來好運。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-010', 'de', 'Ein Regenbogentag', 'Jede Farbe soll dir Glück bringen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-010', 'it', 'Un giorno arcobaleno', 'Che ogni colore ti porti fortuna.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-010', 'ru', 'Радужный день', 'Пусть каждый цвет принесёт вам удачу.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-010', 'tr', 'Gökkuşağı günü', 'Her renk sana şans getirsin.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-010', 'ms', 'Hari pelangi', 'Semoga setiap warna membawa tuah kepada anda.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-010', 'fil', 'Isang araw na bahaghari', 'Nawa''y magdala ng swerte ang bawat kulay.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-010', 'bn', 'রংধনুর দিন', 'প্রতিটি রঙ আপনার জন্য সৌভাগ্য নিয়ে আসুক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-010', 'ar', 'يوم قوس قزح', 'لتجلب لك كل الألوان الحظ السعيد.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('holi-010', 'background', null, '/cards/holi-010.webp', 1080, 1080, 'webp', 'final', 'Canva AI (Magic Media)', 'imported 2026-12-05')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('raksha-bandhan-001', 'raksha-bandhan', '{"theme":"hearts","palette":["#FFE8EE","#FF8FAB","#E63E6D"],"seed":3531874}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"top","panel":true}'::jsonb, true, null, 'raksha-bandhan')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-001', 'ko', '행복한 락샤 반단', '우리 마음을 영원히 이어 주는 사랑의 실.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-001', 'en', 'Happy Raksha Bandhan', 'A thread of love that ties our hearts forever.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-001', 'ja', 'ハッピー・ラクシャ・バンダン', '私たちの心をずっと結ぶ、愛の糸。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-001', 'zh', '拉克沙班丹节快乐', '一根爱的丝线，把我们的心永远系在一起。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-001', 'es', 'Feliz Raksha Bandhan', 'Un hilo de amor que une nuestros corazones para siempre.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-001', 'vi', 'Chúc mừng Raksha Bandhan', 'Sợi chỉ yêu thương gắn kết trái tim ta mãi mãi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-001', 'pt', 'Feliz Raksha Bandhan', 'Um fio de amor que une nossos corações para sempre.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-001', 'id', 'Selamat Raksha Bandhan', 'Seutas benang cinta yang mengikat hati kita selamanya.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-001', 'fr', 'Joyeux Raksha Bandhan', 'Un fil d''amour qui lie nos cœurs pour toujours.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-001', 'th', 'สุขสันต์วันรักษาบันธัน', 'ด้ายแห่งความรักที่ผูกใจเราไว้ตลอดไป')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-001', 'hi', 'रक्षाबंधन की शुभकामनाएँ', 'प्यार का धागा, जो हमारे दिलों को सदा जोड़े रखे।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-001', 'tw', '拉克沙班丹節快樂', '一根愛的絲線，把我們的心永遠系在一起。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-001', 'de', 'Frohes Raksha Bandhan', 'Ein Faden der Liebe, der unsere Herzen für immer verbindet.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-001', 'it', 'Buon Raksha Bandhan', 'Un filo d’amore che lega i nostri cuori per sempre.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-001', 'ru', 'Счастливого Ракша-бандхана', 'Нить любви, навсегда связывающая наши сердца.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-001', 'tr', 'Mutlu Raksha Bandhan', 'Kalplerimizi sonsuza dek bağlayan bir sevgi ipi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-001', 'ms', 'Selamat Raksha Bandhan', 'Benang kasih sayang yang mengikat hati kita selamanya.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-001', 'fil', 'Maligayang Raksha Bandhan', 'Sinulid ng pagmamahal na magbubuklod sa mga puso natin magpakailanman.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-001', 'bn', 'শুভ রাখি বন্ধন', 'ভালোবাসার সুতো যা আমাদের হৃদয়কে চিরকাল বেঁধে রাখে।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-001', 'ar', 'راكشا بانداهان سعيد', 'خيط حب يربط قلبينا إلى الأبد.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('raksha-bandhan-001', 'background', null, '/cards/raksha-bandhan-001.webp', 1080, 1080, 'webp', 'final', 'Canva AI (Magic Media)', 'imported 2026-12-05')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('raksha-bandhan-002', 'raksha-bandhan', '{"theme":"flowers","palette":["#FFF1D6","#FFC857","#F28C8C"],"seed":3539793}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"bottom","panel":true}'::jsonb, true, null, 'raksha-bandhan')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-002', 'ko', '사랑하는 오빠·형에게', '늘 나를 지켜 줘서 고마워요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-002', 'en', 'To My Dear Brother', 'Thank you for always looking out for me.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-002', 'ja', '大好きな兄弟へ', 'いつも見守ってくれてありがとう。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-002', 'zh', '给亲爱的兄弟', '谢谢你一直照顾我。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-002', 'es', 'Para mi querido hermano', 'Gracias por cuidarme siempre.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-002', 'vi', 'Gửi anh/em trai thân yêu', 'Cảm ơn vì đã luôn che chở cho mình.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-002', 'pt', 'Para meu querido irmão', 'Obrigado por sempre cuidar de mim.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-002', 'id', 'Untuk Saudara Laki-lakiku', 'Terima kasih selalu menjagaku.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-002', 'fr', 'À mon cher frère', 'Merci de toujours veiller sur moi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-002', 'th', 'ถึงพี่ชาย/น้องชายที่รัก', 'ขอบคุณที่คอยดูแลกันเสมอ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-002', 'hi', 'प्यारे भाई के लिए', 'हमेशा मेरा ख़याल रखने के लिए धन्यवाद।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-002', 'tw', '給親愛的兄弟', '謝謝你一直照顧我。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-002', 'de', 'Für meinen lieben Bruder', 'Danke, dass du immer auf mich achtest.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-002', 'it', 'Al mio caro fratello', 'Grazie di vegliare sempre su di me.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-002', 'ru', 'Моему дорогому брату', 'Спасибо, что всегда заботишься обо мне.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-002', 'tr', 'Sevgili kardeşime', 'Hep beni kolladığın için teşekkürler.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-002', 'ms', 'Untuk abang tersayang', 'Terima kasih kerana sentiasa menjaga saya.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-002', 'fil', 'Para sa mahal kong kuya', 'Salamat sa laging pagbabantay mo sa akin.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-002', 'bn', 'আমার প্রিয় ভাইকে', 'সবসময় আমার খেয়াল রাখার জন্য ধন্যবাদ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-002', 'ar', 'إلى أخي العزيز', 'شكرًا لأنك دائمًا تسهر عليّ.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('raksha-bandhan-002', 'background', null, '/cards/raksha-bandhan-002.webp', 1080, 1080, 'webp', 'final', 'Canva AI (Magic Media)', 'imported 2026-12-05')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('raksha-bandhan-003', 'raksha-bandhan', '{"theme":"golden","palette":["#FFF6DC","#F2C14E","#B8860B"],"seed":3547712}'::jsonb, '{"font":"noto-sans","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'raksha-bandhan')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-003', 'ko', '사랑하는 누나·언니·동생에게', '너는 나의 가장 좋은 친구이자 힘이야.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-003', 'en', 'To My Dear Sister', 'You are my best friend and my strength.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-003', 'ja', '大好きな姉妹へ', 'あなたは私の一番の友だちで、私の力です。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-003', 'zh', '给亲爱的姐妹', '你是我最好的朋友，也是我的力量。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-003', 'es', 'Para mi querida hermana', 'Eres mi mejor amiga y mi fuerza.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-003', 'vi', 'Gửi chị/em gái thân yêu', 'Bạn là người bạn thân nhất và là sức mạnh của mình.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-003', 'pt', 'Para minha querida irmã', 'Você é minha melhor amiga e minha força.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-003', 'id', 'Untuk Saudara Perempuanku', 'Kamu sahabat terbaik dan kekuatanku.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-003', 'fr', 'À ma chère sœur', 'Tu es ma meilleure amie et ma force.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-003', 'th', 'ถึงพี่สาว/น้องสาวที่รัก', 'เธอคือเพื่อนที่ดีที่สุดและเป็นพลังของฉัน')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-003', 'hi', 'प्यारी बहन के लिए', 'तुम मेरी सबसे अच्छी दोस्त और मेरी ताक़त हो।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-003', 'tw', '給親愛的姐妹', '你是我最好的朋友，也是我的力量。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-003', 'de', 'Für meine liebe Schwester', 'Du bist meine beste Freundin und meine Kraft.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-003', 'it', 'Alla mia cara sorella', 'Sei la mia migliore amica e la mia forza.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-003', 'ru', 'Моей дорогой сестре', 'Ты моя лучшая подруга и моя сила.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-003', 'tr', 'Sevgili kız kardeşime', 'Sen benim en iyi arkadaşım ve gücümsün.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-003', 'ms', 'Untuk kakak tersayang', 'Awak sahabat terbaik dan kekuatan saya.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-003', 'fil', 'Para sa mahal kong ate', 'Ikaw ang matalik kong kaibigan at lakas ko.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-003', 'bn', 'আমার প্রিয় বোনকে', 'তুমি আমার সেরা বন্ধু আর আমার শক্তি।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-003', 'ar', 'إلى أختي العزيزة', 'أنتِ صديقتي الأفضل وقوتي.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('raksha-bandhan-003', 'background', null, '/cards/raksha-bandhan-003.webp', 1080, 1080, 'webp', 'final', 'Canva AI (Magic Media)', 'imported 2026-12-05')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('raksha-bandhan-004', 'raksha-bandhan', '{"theme":"watercolor","palette":["#FDF2E9","#F8C8A8","#A8D8EA"],"seed":3555631}'::jsonb, '{"font":"gowun","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"top","panel":true}'::jsonb, false, null, 'raksha-bandhan')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-004', 'ko', '사랑의 끈', '가까이 있든 멀리 있든, 우리는 늘 함께인 형제자매.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-004', 'en', 'A Bond of Love', 'Brothers and sisters: together, near or far.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-004', 'ja', '愛のきずな', '近くても遠くても、きょうだいはいつも一緒。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-004', 'zh', '爱的纽带', '无论远近，兄弟姐妹永远在一起。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-004', 'es', 'Un lazo de amor', 'Hermanos y hermanas: juntos, cerca o lejos.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-004', 'vi', 'Sợi dây yêu thương', 'Anh chị em: luôn bên nhau dù gần hay xa.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-004', 'pt', 'Um laço de amor', 'Irmãos e irmãs: juntos, perto ou longe.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-004', 'id', 'Ikatan Cinta', 'Kakak dan adik: selalu bersama, dekat atau jauh.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-004', 'fr', 'Un lien d''amour', 'Frères et sœurs : ensemble, de près ou de loin.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-004', 'th', 'สายใยแห่งรัก', 'พี่น้องกัน อยู่ใกล้หรือไกลก็อยู่ด้วยกันเสมอ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-004', 'hi', 'प्यार का बंधन', 'भाई-बहन: पास हों या दूर, सदा साथ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-004', 'tw', '愛的紐帶', '無論遠近，兄弟姐妹永遠在一起。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-004', 'de', 'Ein Band der Liebe', 'Brüder und Schwestern: zusammen, nah oder fern.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-004', 'it', 'Un legame d’amore', 'Fratelli e sorelle: insieme, vicini o lontani.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-004', 'ru', 'Узы любви', 'Братья и сёстры: вместе, рядом или вдали.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-004', 'tr', 'Bir sevgi bağı', 'Erkek ve kız kardeşler: yan yana, yakın ya da uzak.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-004', 'ms', 'Ikatan kasih sayang', 'Abang dan adik: bersama, dekat atau jauh.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-004', 'fil', 'Isang ugnayan ng pagmamahal', 'Magkakapatid: magkasama, malapit man o malayo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-004', 'bn', 'ভালোবাসার বন্ধন', 'ভাই-বোন: একসঙ্গে, কাছে বা দূরে।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-004', 'ar', 'رابطة حب', 'الإخوة والأخوات: معًا، قريبين أو بعيدين.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('raksha-bandhan-004', 'background', null, '/cards/raksha-bandhan-004.webp', 1080, 1080, 'webp', 'final', 'Canva AI (Magic Media)', 'imported 2026-12-05')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('raksha-bandhan-005', 'raksha-bandhan', '{"theme":"hearts","palette":["#FFE8EE","#FF8FAB","#E63E6D"],"seed":3563550}'::jsonb, '{"font":"jua","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"bottom","panel":true}'::jsonb, false, null, 'raksha-bandhan')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-005', 'ko', '약속의 실', '이 라키에 나의 사랑과 기도를 담았어요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-005', 'en', 'A Thread of Promise', 'This rakhi carries my love and prayers for you.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-005', 'ja', '約束の糸', 'このラーキーに、私の愛と祈りを込めました。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-005', 'zh', '承诺之线', '这条圣线承载着我对你的爱与祝福。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-005', 'es', 'Un hilo de promesa', 'Este rakhi lleva mi amor y mis oraciones para ti.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-005', 'vi', 'Sợi chỉ hứa hẹn', 'Sợi rakhi này mang theo tình thương và lời cầu chúc của mình.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-005', 'pt', 'Um fio de promessa', 'Este rakhi leva meu amor e minhas orações para você.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-005', 'id', 'Benang Janji', 'Rakhi ini membawa cinta dan doaku untukmu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-005', 'fr', 'Un fil de promesse', 'Ce rakhi porte mon amour et mes prières pour toi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-005', 'th', 'ด้ายแห่งคำสัญญา', 'ราคีเส้นนี้มีความรักและคำอธิษฐานถึงเธอ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-005', 'hi', 'वचन का धागा', 'इस राखी में मेरा प्यार और दुआएँ बँधी हैं।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-005', 'tw', '承諾之線', '這條聖線承載著我對你的愛與祝福。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-005', 'de', 'Ein Faden des Versprechens', 'Dieses Rakhi trägt meine Liebe und meine Gebete für dich.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-005', 'it', 'Un filo di promessa', 'Questo rakhi porta il mio amore e le mie preghiere per te.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-005', 'ru', 'Нить обещания', 'Эта ракхи несёт мою любовь и молитвы за тебя.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-005', 'tr', 'Bir söz ipi', 'Bu rakhi sana olan sevgimi ve dualarımı taşıyor.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-005', 'ms', 'Benang janji', 'Rakhi ini membawa kasih sayang dan doa saya untuk anda.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-005', 'fil', 'Isang sinulid ng pangako', 'Dala ng rakhi na ito ang pagmamahal at panalangin ko para sa iyo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-005', 'bn', 'প্রতিশ্রুতির সুতো', 'এই রাখিতে তোমার জন্য আমার ভালোবাসা ও প্রার্থনা আছে।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-005', 'ar', 'خيط وعد', 'هذه الراكي تحمل حبي ودعائي لك.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('raksha-bandhan-005', 'background', null, '/cards/raksha-bandhan-005.webp', 1080, 1080, 'webp', 'final', 'Canva AI (Magic Media)', 'imported 2026-12-05')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('raksha-bandhan-006', 'raksha-bandhan', '{"theme":"flowers","palette":["#EEE6FF","#B79CFF","#F6A6C9"],"seed":3571469}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'raksha-bandhan')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-006', 'ko', '어린 시절의 추억', '함께 다투고 웃고 간식을 나누던 날들을 떠올려요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-006', 'en', 'Childhood Memories', 'Remembering our squabbles, laughs and sweets together.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-006', 'ja', '子どもの頃の思い出', 'けんかして、笑って、お菓子を分けた日々を思い出します。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-006', 'zh', '童年的回忆', '想起我们一起吵闹、欢笑、分享甜点的日子。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-006', 'es', 'Recuerdos de la infancia', 'Recordando nuestras peleas, risas y dulces compartidos.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-006', 'vi', 'Kỷ niệm tuổi thơ', 'Nhớ những lần cãi nhau, cười đùa và chia kẹo cùng nhau.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-006', 'pt', 'Lembranças da infância', 'Lembrando nossas brigas, risadas e doces divididos.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-006', 'id', 'Kenangan Masa Kecil', 'Mengenang pertengkaran, tawa, dan manisan yang kita bagi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-006', 'fr', 'Souvenirs d''enfance', 'Je repense à nos chamailleries, nos rires et nos douceurs partagées.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-006', 'th', 'ความทรงจำวัยเด็ก', 'นึกถึงวันที่เราทะเลาะ หัวเราะ และแบ่งขนมกัน')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-006', 'hi', 'बचपन की यादें', 'वो झगड़े, वो हँसी और साथ बाँटी मिठाइयाँ याद आती हैं।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-006', 'tw', '童年的回憶', '想起我們一起吵鬧、歡笑、分享甜點的日子。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-006', 'de', 'Kindheitserinnerungen', 'Ich denke an unsere Streitereien, das Lachen und die Süßigkeiten zusammen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-006', 'it', 'Ricordi d’infanzia', 'Ricordo i nostri battibecchi, le risate e i dolci insieme.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-006', 'ru', 'Детские воспоминания', 'Вспоминаю наши ссоры, смех и сладости вместе.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-006', 'tr', 'Çocukluk anıları', 'Birlikte kavgalarımızı, kahkahalarımızı ve tatlılarımızı hatırlıyorum.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-006', 'ms', 'Kenangan zaman kanak-kanak', 'Mengenang pertengkaran, ketawa dan manisan kita bersama.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-006', 'fil', 'Mga alaala ng pagkabata', 'Naaalala ko ang mga away, tawa, at matatamis nating magkasama.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-006', 'bn', 'ছোটবেলার স্মৃতি', 'আমাদের ঝগড়া, হাসি আর মিষ্টির স্মৃতি মনে পড়ছে।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-006', 'ar', 'ذكريات الطفولة', 'أتذكر خلافاتنا وضحكاتنا وحلوياتنا معًا.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('raksha-bandhan-006', 'background', null, '/cards/raksha-bandhan-006.webp', 1080, 1080, 'webp', 'final', 'Canva AI (Magic Media)', 'imported 2026-12-05')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('raksha-bandhan-007', 'raksha-bandhan', '{"theme":"golden","palette":["#FFF6DC","#F2C14E","#B8860B"],"seed":3579388}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"top","panel":true}'::jsonb, false, null, 'raksha-bandhan')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-007', 'ko', '멀리 있어도 가까이', '멀리 있어도 내 라키는 당신 마음에 닿아요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-007', 'en', 'Far Yet Close', 'Even from far away, my rakhi reaches your heart.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-007', 'ja', '遠くても近くに', '遠く離れていても、私のラーキーはあなたの心に届きます。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-007', 'zh', '相隔虽远，心却很近', '即使相隔遥远，我的圣线也能系到你心里。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-007', 'es', 'Lejos pero cerca', 'Aunque estés lejos, mi rakhi llega a tu corazón.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-007', 'vi', 'Xa mà vẫn gần', 'Dù ở xa, sợi rakhi vẫn chạm đến trái tim bạn.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-007', 'pt', 'Longe, mas perto', 'Mesmo de longe, meu rakhi chega ao seu coração.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-007', 'id', 'Jauh tapi Dekat', 'Meski jauh, rakhi-ku sampai ke hatimu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-007', 'fr', 'Loin mais proche', 'Même de loin, mon rakhi atteint ton cœur.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-007', 'th', 'ไกลแต่ใกล้', 'แม้อยู่ไกล ราคีของฉันก็ไปถึงใจเธอ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-007', 'hi', 'दूर होकर भी पास', 'दूर रहकर भी मेरी राखी तुम्हारे दिल तक पहुँचे।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-007', 'tw', '相隔雖遠，心卻很近', '即使相隔遙遠，我的聖線也能繫到你心裡。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-007', 'de', 'Fern und doch nah', 'Auch aus der Ferne erreicht mein Rakhi dein Herz.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-007', 'it', 'Lontani ma vicini', 'Anche da lontano, il mio rakhi raggiunge il tuo cuore.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-007', 'ru', 'Далеко, но близко', 'Даже издалека моя ракхи дойдёт до твоего сердца.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-007', 'tr', 'Uzak ama yakın', 'Çok uzaktan bile rakhim kalbine ulaşır.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-007', 'ms', 'Jauh namun dekat', 'Walau dari jauh, rakhi saya sampai ke hati anda.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-007', 'fil', 'Malayo ngunit malapit', 'Kahit malayo, aabot sa puso mo ang rakhi ko.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-007', 'bn', 'দূরে তবু কাছে', 'অনেক দূর থেকেও আমার রাখি তোমার হৃদয়ে পৌঁছাবে।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-007', 'ar', 'بعيد لكن قريب', 'حتى من بعيد، تصل راكيّ إلى قلبك.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('raksha-bandhan-007', 'background', null, '/cards/raksha-bandhan-007.webp', 1080, 1080, 'webp', 'final', 'Canva AI (Magic Media)', 'imported 2026-12-05')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('raksha-bandhan-008', 'raksha-bandhan', '{"theme":"watercolor","palette":["#F4F1FF","#C7B8F5","#F9C6D3"],"seed":3587307}'::jsonb, '{"font":"noto-sans","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"bottom","panel":true}'::jsonb, false, null, 'raksha-bandhan')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-008', 'ko', '당신을 위한 축복', '건강하고 행복하고 성공하길 바랍니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-008', 'en', 'Blessings for You', 'May you be healthy, happy and successful.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-008', 'ja', 'あなたへの祝福', '健康で、幸せで、成功しますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-008', 'zh', '给你的祝福', '愿你健康、快乐、事业有成。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-008', 'es', 'Bendiciones para ti', 'Que tengas salud, felicidad y éxito.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-008', 'vi', 'Lời chúc cho bạn', 'Chúc bạn khỏe mạnh, hạnh phúc và thành công.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-008', 'pt', 'Bênçãos para você', 'Que você tenha saúde, felicidade e sucesso.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-008', 'id', 'Doa untukmu', 'Semoga kamu sehat, bahagia, dan sukses.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-008', 'fr', 'Des vœux pour toi', 'Que tu sois en bonne santé, heureux et comblé de succès.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-008', 'th', 'พรสำหรับเธอ', 'ขอให้สุขภาพดี มีความสุข และประสบความสำเร็จ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-008', 'hi', 'तुम्हारे लिए दुआएँ', 'तुम सदा स्वस्थ, खुश और सफल रहो।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-008', 'tw', '給你的祝福', '願你健康、快樂、事業有成。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-008', 'de', 'Segen für dich', 'Du sollst gesund, glücklich und erfolgreich sein.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-008', 'it', 'Benedizioni per te', 'Che tu sia in salute, felice e di successo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-008', 'ru', 'Благословения для тебя', 'Будь здоров, счастлив и успешен.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-008', 'tr', 'Senin için dualar', 'Sağlıklı, mutlu ve başarılı ol.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-008', 'ms', 'Keberkatan untuk anda', 'Semoga anda sihat, bahagia dan berjaya.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-008', 'fil', 'Mga pagpapala para sa iyo', 'Maging malusog, masaya, at matagumpay ka.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-008', 'bn', 'তোমার জন্য আশীর্বাদ', 'তুমি সুস্থ, সুখী ও সফল হও।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-008', 'ar', 'بركات لك', 'لتكن بصحة وسعادة ونجاح.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('raksha-bandhan-008', 'background', null, '/cards/raksha-bandhan-008.webp', 1080, 1080, 'webp', 'final', 'Canva AI (Magic Media)', 'imported 2026-12-05')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('raksha-bandhan-009', 'raksha-bandhan', '{"theme":"hearts","palette":["#FFE8EE","#FF8FAB","#E63E6D"],"seed":3595226}'::jsonb, '{"font":"gowun","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'raksha-bandhan')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-009', 'ko', '달콤한 형제자매', '조금은 달콤하고, 조금은 장난스럽고, 많이 사랑해요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-009', 'en', 'A Sweet Sibling Bond', 'A little sweet, a little teasing, a lot of love.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-009', 'ja', '甘いきょうだい', '少し甘くて、少しからかって、たくさんの愛。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-009', 'zh', '甜蜜的手足情', '一点甜蜜，一点打闹，满满的爱。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-009', 'es', 'Un dulce lazo fraternal', 'Un poco de dulzura, un poco de bromas y mucho amor.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-009', 'vi', 'Tình anh chị em ngọt ngào', 'Một chút ngọt, một chút trêu chọc, thật nhiều yêu thương.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-009', 'pt', 'Um doce laço de irmãos', 'Um pouco de doçura, um pouco de provocação e muito amor.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-009', 'id', 'Ikatan Saudara yang Manis', 'Sedikit manis, sedikit usil, banyak cinta.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-009', 'fr', 'Un doux lien fraternel', 'Un peu de douceur, un peu de taquinerie, beaucoup d''amour.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-009', 'th', 'พี่น้องแสนหวาน', 'หวานนิด แกล้งหน่อย แต่รักมาก')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-009', 'hi', 'मीठा भाई-बहन का रिश्ता', 'थोड़ी मिठास, थोड़ी नोक-झोंक, ढेर सारा प्यार।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-009', 'tw', '甜蜜的手足情', '一點甜蜜，一點打鬧，滿滿的愛。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-009', 'de', 'Ein süßes Geschwisterband', 'Ein bisschen süß, ein bisschen Necken, viel Liebe.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-009', 'it', 'Un dolce legame tra fratelli', 'Un po’ dolce, un po’ dispettoso, tanto amore.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-009', 'ru', 'Сладкая связь брата и сестры', 'Немного сладости, немного поддразнивания, много любви.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-009', 'tr', 'Tatlı bir kardeşlik bağı', 'Biraz tatlı, biraz kafa karıştırma, çok sevgi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-009', 'ms', 'Ikatan adik-beradik yang manis', 'Sedikit manis, sedikit usikan, banyak kasih sayang.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-009', 'fil', 'Isang matamis na ugnayan ng magkapatid', 'Konting tamis, konting asar, maraming pagmamahal.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-009', 'bn', 'ভাই-বোনের মিষ্টি বন্ধন', 'একটু মিষ্টি, একটু খুনসুটি, অনেকখানি ভালোবাসা।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-009', 'ar', 'رابطة أخوة حلوة', 'قليل من الحلاوة، قليل من المزاح، وكثير من الحب.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('raksha-bandhan-009', 'background', null, '/cards/raksha-bandhan-009.webp', 1080, 1080, 'webp', 'final', 'Canva AI (Magic Media)', 'imported 2026-12-05')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('raksha-bandhan-010', 'raksha-bandhan', '{"theme":"flowers","palette":["#FFE4EC","#F7A8C0","#E85D8A"],"seed":3603145}'::jsonb, '{"font":"jua","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"top","panel":true}'::jsonb, false, null, 'raksha-bandhan')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-010', 'ko', '언제나 곁에', '언제나 당신 곁에 있을게요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-010', 'en', 'Always by Your Side', 'I will always be there for you.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-010', 'ja', 'いつもそばに', 'いつでもあなたの味方です。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-010', 'zh', '永远在你身边', '我会永远支持你。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-010', 'es', 'Siempre a tu lado', 'Siempre estaré ahí para ti.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-010', 'vi', 'Luôn bên cạnh bạn', 'Mình sẽ luôn ở bên bạn.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-010', 'pt', 'Sempre ao seu lado', 'Sempre estarei aqui por você.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-010', 'id', 'Selalu di Sisimu', 'Aku akan selalu ada untukmu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-010', 'fr', 'Toujours à tes côtés', 'Je serai toujours là pour toi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-010', 'th', 'อยู่ข้างเธอเสมอ', 'ฉันจะอยู่เคียงข้างเธอเสมอ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-010', 'hi', 'सदा तुम्हारे साथ', 'मैं हमेशा तुम्हारे साथ हूँ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-010', 'tw', '永遠在你身邊', '我會永遠支援你。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-010', 'de', 'Immer an deiner Seite', 'Ich werde immer für dich da sein.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-010', 'it', 'Sempre al tuo fianco', 'Ci sarò sempre per te.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-010', 'ru', 'Всегда рядом', 'Я всегда буду рядом с тобой.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-010', 'tr', 'Hep yanında', 'Senin için her zaman orada olacağım.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-010', 'ms', 'Sentiasa di sisi anda', 'Saya akan sentiasa ada untuk anda.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-010', 'fil', 'Laging nasa tabi mo', 'Lagi akong nariyan para sa iyo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-010', 'bn', 'সবসময় তোমার পাশে', 'আমি সবসময় তোমার জন্য থাকব।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('raksha-bandhan-010', 'ar', 'دائمًا بجانبك', 'سأكون دائمًا هنا من أجلك.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('raksha-bandhan-010', 'background', null, '/cards/raksha-bandhan-010.webp', 1080, 1080, 'webp', 'final', 'Canva AI (Magic Media)', 'imported 2026-12-05')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('india-independence-001', 'india-independence', '{"theme":"sunrise","palette":["#FFB36B","#FFDCA8","#FF7E5F"],"seed":3611064}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, true, null, 'india-independence')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('india-independence-001', 'ko', '인도 독립기념일을 축하합니다', '8월 15일, 자유의 정신에 경의를 표합니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-001', 'en', 'Happy Independence Day', 'Saluting the spirit of freedom on the 15th of August.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-001', 'ja', 'インド独立記念日おめでとう', '8月15日、自由の精神に敬意を表します。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-001', 'zh', '印度独立日快乐', '8月15日，向自由的精神致敬。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-001', 'es', 'Feliz Día de la Independencia', 'Saludamos el espíritu de libertad este 15 de agosto.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-001', 'vi', 'Chúc mừng Ngày Độc lập', 'Ngày 15 tháng 8, xin tôn vinh tinh thần tự do.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-001', 'pt', 'Feliz Dia da Independência', 'Saudamos o espírito de liberdade neste 15 de agosto.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-001', 'id', 'Selamat Hari Kemerdekaan', 'Menghormati semangat kemerdekaan pada 15 Agustus.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-001', 'fr', 'Joyeuse fête de l''Indépendance', 'Saluons l''esprit de liberté en ce 15 août.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-001', 'th', 'สุขสันต์วันประกาศอิสรภาพ', 'ขอคารวะจิตวิญญาณแห่งเสรีภาพในวันที่ 15 สิงหาคม')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-001', 'hi', 'स्वतंत्रता दिवस की शुभकामनाएँ', '15 अगस्त को आज़ादी की भावना को सलाम।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-001', 'tw', '印度獨立日快樂', '8月15日，向自由的精神致敬。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-001', 'de', 'Frohen Unabhängigkeitstag', 'Ein Gruß an den Geist der Freiheit am 15. August.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-001', 'it', 'Buon Giorno dell’Indipendenza', 'Un saluto allo spirito di libertà il 15 agosto.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-001', 'ru', 'С Днём независимости', 'Салют духу свободы 15 августа.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-001', 'tr', 'Mutlu Bağımsızlık Günü', '15 Ağustos’ta özgürlük ruhunu selamlıyorum.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-001', 'ms', 'Selamat Hari Kemerdekaan', 'Memberi hormat kepada semangat kebebasan pada 15 Ogos.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-001', 'fil', 'Maligayang Araw ng Kalayaan', 'Sumasaludo sa diwa ng kalayaan tuwing ika-15 ng Agosto.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-001', 'bn', 'শুভ স্বাধীনতা দিবস', '১৫ আগস্ট স্বাধীনতার চেতনাকে স্যালুট।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-001', 'ar', 'عيد الاستقلال سعيد', 'تحية لروح الحرية في الخامس عشر من أغسطس.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('india-independence-001', 'background', null, '/cards/india-independence-001.webp', 1080, 1080, 'webp', 'final', 'Canva AI (Magic Media)', 'imported 2026-12-05')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('india-independence-002', 'india-independence', '{"theme":"nature","palette":["#D7ECFF","#8FC1E8","#4E8C5E"],"seed":3618983}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"top","panel":true}'::jsonb, true, null, 'india-independence')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('india-independence-002', 'ko', '인도인의 자부심', '자랑스럽고 기쁜 독립기념일 보내세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-002', 'en', 'Proud to Be Indian', 'Wishing you a proud and joyful Independence Day.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-002', 'ja', 'インドを誇りに', '誇らしく喜びに満ちた独立記念日をお過ごしください。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-002', 'zh', '身为印度人的骄傲', '祝您度过自豪而欢乐的独立日。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-002', 'es', 'Orgullo indio', 'Te deseo un Día de la Independencia lleno de orgullo y alegría.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-002', 'vi', 'Tự hào là người Ấn Độ', 'Chúc bạn một Ngày Độc lập đầy tự hào và niềm vui.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-002', 'pt', 'Orgulho de ser indiano', 'Desejo um Dia da Independência cheio de orgulho e alegria.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-002', 'id', 'Bangga Menjadi Orang India', 'Selamat Hari Kemerdekaan yang penuh kebanggaan dan sukacita.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-002', 'fr', 'Fiers d''être Indiens', 'Je vous souhaite une fête de l''Indépendance fière et joyeuse.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-002', 'th', 'ภูมิใจในความเป็นอินเดีย', 'ขอให้มีวันประกาศอิสรภาพที่ภาคภูมิใจและมีความสุข')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-002', 'hi', 'भारतीय होने पर गर्व', 'आपको गर्व और खुशी भरा स्वतंत्रता दिवस मुबारक।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-002', 'tw', '身為印度人的驕傲', '祝您度過自豪而歡樂的獨立日。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-002', 'de', 'Stolz, Inder zu sein', 'Ich wünsche dir einen stolzen und frohen Unabhängigkeitstag.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-002', 'it', 'Orgoglioso di essere indiano', 'Ti auguro un Giorno dell’Indipendenza orgoglioso e gioioso.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-002', 'ru', 'Горжусь тем, что я индиец', 'Желаю гордого и радостного Дня независимости.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-002', 'tr', 'Hintli olmaktan gurur duyuyorum', 'Sana gururlu ve neşeli bir Bağımsızlık Günü diliyorum.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-002', 'ms', 'Bangga menjadi orang India', 'Mendoakan Hari Kemerdekaan yang membanggakan dan menggembirakan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-002', 'fil', 'Ipinagmamalaki kong maging Indian', 'Nais ko ang mapagmalaki at masayang Araw ng Kalayaan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-002', 'bn', 'ভারতীয় হতে পেরে গর্বিত', 'আপনাকে গর্বের ও আনন্দের স্বাধীনতা দিবসের শুভেচ্ছা।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-002', 'ar', 'فخور بأني هندي', 'أتمنى لك عيد استقلال فخورًا ومبهجًا.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('india-independence-002', 'background', null, '/cards/india-independence-002.webp', 1080, 1080, 'webp', 'final', 'Canva AI (Magic Media)', 'imported 2026-12-05')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('india-independence-003', 'india-independence', '{"theme":"sea","palette":["#D8F1FF","#7FC8F8","#2E86C1"],"seed":3626902}'::jsonb, '{"font":"noto-sans","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"bottom","panel":true}'::jsonb, false, null, 'india-independence')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('india-independence-003', 'ko', '높이 휘날리는 삼색기', '삼색기가 언제나 높이 휘날리길 바랍니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-003', 'en', 'The Tricolor Flies High', 'May the tricolor always fly high.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-003', 'ja', '高くはためく三色旗', '三色旗がいつまでも高くはためきますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-003', 'zh', '三色旗高高飘扬', '愿三色旗永远高高飘扬。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-003', 'es', 'La bandera tricolor en lo alto', 'Que la bandera tricolor ondee siempre en lo alto.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-003', 'vi', 'Lá cờ ba màu tung bay', 'Mong lá cờ ba màu mãi tung bay trên cao.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-003', 'pt', 'A bandeira tricolor no alto', 'Que a bandeira tricolor tremule sempre no alto.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-003', 'id', 'Tiga Warna Berkibar Tinggi', 'Semoga bendera tiga warna selalu berkibar tinggi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-003', 'fr', 'Le drapeau tricolore flotte haut', 'Que le drapeau tricolore flotte toujours bien haut.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-003', 'th', 'ธงไตรรงค์โบกสะบัด', 'ขอให้ธงไตรรงค์โบกสะบัดสูงตลอดไป')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-003', 'hi', 'लहराता तिरंगा', 'हमारा तिरंगा सदा ऊँचा लहराता रहे।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-003', 'tw', '三色旗高高飄揚', '願三色旗永遠高高飄揚。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-003', 'de', 'Die Trikolore weht hoch', 'Die Trikolore soll immer hoch wehen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-003', 'it', 'Il tricolore sventola alto', 'Che il tricolore sventoli sempre alto.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-003', 'ru', 'Триколор высоко реет', 'Пусть триколор всегда реет высоко.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-003', 'tr', 'Üç renkli bayrak yükseklerde', 'Üç renkli bayrak hep yüksekte dalgalansın.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-003', 'ms', 'Bendera tiga warna berkibar tinggi', 'Semoga bendera tiga warna sentiasa berkibar tinggi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-003', 'fil', 'Mataas na nakawagayway ang tricolor', 'Nawa''y laging nakawagayway nang mataas ang tricolor.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-003', 'bn', 'ত্রিবর্ণ পতাকা উঁচুতে উড়ুক', 'ত্রিবর্ণ পতাকা সবসময় উঁচুতে উড়ুক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-003', 'ar', 'الراية الثلاثية ترفرف عاليًا', 'لترفرف الراية الثلاثية عاليًا دائمًا.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('india-independence-003', 'background', null, '/cards/india-independence-003.webp', 1080, 1080, 'webp', 'final', 'Canva AI (Magic Media)', 'imported 2026-12-05')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('india-independence-004', 'india-independence', '{"theme":"simple","palette":["#FFF8F0","#D8B48A","#8B5E3C"],"seed":3634821}'::jsonb, '{"font":"gowun","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'india-independence')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('india-independence-004', 'ko', '영웅들을 기억하며', '우리에게 자유를 안겨 준 분들을 기억합니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-004', 'en', 'Remembering Our Heroes', 'We remember those who gave us our freedom.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-004', 'ja', '英雄たちを偲んで', '私たちに自由をくれた人々を忘れません。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-004', 'zh', '缅怀英雄', '我们铭记那些为我们赢得自由的人。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-004', 'es', 'Recordando a nuestros héroes', 'Recordamos a quienes nos dieron la libertad.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-004', 'vi', 'Tưởng nhớ những anh hùng', 'Chúng ta ghi nhớ những người đã mang lại tự do.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-004', 'pt', 'Lembrando nossos heróis', 'Lembramos aqueles que nos deram a liberdade.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-004', 'id', 'Mengenang Para Pahlawan', 'Kami mengenang mereka yang memberi kita kemerdekaan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-004', 'fr', 'En mémoire de nos héros', 'Nous nous souvenons de ceux qui nous ont donné la liberté.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-004', 'th', 'รำลึกถึงวีรชน', 'เราระลึกถึงผู้ที่มอบเสรีภาพให้แก่เรา')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-004', 'hi', 'वीरों को नमन', 'हम उन्हें याद करते हैं जिन्होंने हमें आज़ादी दी।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-004', 'tw', '緬懷英雄', '我們銘記那些為我們贏得自由的人。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-004', 'de', 'Wir gedenken unserer Helden', 'Wir erinnern uns an die, die uns die Freiheit schenkten.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-004', 'it', 'Ricordiamo i nostri eroi', 'Ricordiamo chi ci ha donato la libertà.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-004', 'ru', 'Помним наших героев', 'Мы помним тех, кто подарил нам свободу.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-004', 'tr', 'Kahramanlarımızı anıyoruz', 'Bize özgürlüğümüzü verenleri anıyoruz.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-004', 'ms', 'Mengenang wira kita', 'Kami mengenang mereka yang memberikan kita kebebasan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-004', 'fil', 'Inaalala ang ating mga bayani', 'Inaalala namin ang mga nagbigay sa atin ng kalayaan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-004', 'bn', 'আমাদের বীরদের স্মরণ', 'যাঁরা আমাদের স্বাধীনতা দিয়েছেন তাঁদের আমরা স্মরণ করি।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-004', 'ar', 'نتذكر أبطالنا', 'نتذكر من منحونا حريتنا.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('india-independence-004', 'background', null, '/cards/india-independence-004.webp', 1080, 1080, 'webp', 'final', 'Canva AI (Magic Media)', 'imported 2026-12-05')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('india-independence-005', 'india-independence', '{"theme":"sunrise","palette":["#F9D976","#F39F86","#E9A23B"],"seed":3642740}'::jsonb, '{"font":"jua","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"top","panel":true}'::jsonb, false, null, 'india-independence')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('india-independence-005', 'ko', '다양성 속의 하나', '많은 언어, 하나의 마음, 하나의 나라.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-005', 'en', 'Unity in Diversity', 'Many languages, one heart, one nation.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-005', 'ja', '多様性の中の統一', 'たくさんの言葉、ひとつの心、ひとつの国。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-005', 'zh', '多元中的团结', '多种语言，一颗心，一个国家。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-005', 'es', 'Unidad en la diversidad', 'Muchos idiomas, un corazón, una nación.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-005', 'vi', 'Đoàn kết trong đa dạng', 'Nhiều ngôn ngữ, một trái tim, một đất nước.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-005', 'pt', 'Unidade na diversidade', 'Muitas línguas, um coração, uma nação.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-005', 'id', 'Bersatu dalam Keberagaman', 'Banyak bahasa, satu hati, satu bangsa.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-005', 'fr', 'L''unité dans la diversité', 'Plusieurs langues, un seul cœur, une seule nation.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-005', 'th', 'เอกภาพในความหลากหลาย', 'หลายภาษา หนึ่งหัวใจ หนึ่งชาติ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-005', 'hi', 'अनेकता में एकता', 'भाषाएँ अनेक, दिल एक, देश एक।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-005', 'tw', '多元中的團結', '多種語言，一顆心，一個國家。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-005', 'de', 'Einheit in Vielfalt', 'Viele Sprachen, ein Herz, eine Nation.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-005', 'it', 'Unità nella diversità', 'Molte lingue, un solo cuore, una sola nazione.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-005', 'ru', 'Единство в многообразии', 'Много языков, одно сердце, одна нация.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-005', 'tr', 'Çeşitlilikte birlik', 'Pek çok dil, tek kalp, tek ulus.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-005', 'ms', 'Perpaduan dalam kepelbagaian', 'Banyak bahasa, satu hati, satu negara.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-005', 'fil', 'Pagkakaisa sa pagkakaiba', 'Maraming wika, isang puso, isang bansa.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-005', 'bn', 'বৈচিত্র্যে ঐক্য', 'অনেক ভাষা, এক হৃদয়, এক জাতি।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-005', 'ar', 'الوحدة في التنوع', 'لغات كثيرة، قلب واحد، وطن واحد.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('india-independence-005', 'background', null, '/cards/india-independence-005.webp', 1080, 1080, 'webp', 'final', 'Canva AI (Magic Media)', 'imported 2026-12-05')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('india-independence-006', 'india-independence', '{"theme":"nature","palette":["#D7ECFF","#8FC1E8","#4E8C5E"],"seed":3650659}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"bottom","panel":true}'::jsonb, false, null, 'india-independence')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('india-independence-006', 'ko', '마음속의 자유', '자유를 소중히 여기며 더 나은 내일을 만들어요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-006', 'en', 'Freedom in Our Hearts', 'Let''s cherish freedom and build a better tomorrow.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-006', 'ja', '心の中の自由', '自由を大切に、より良い明日を築きましょう。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-006', 'zh', '心中的自由', '珍惜自由，共创更美好的明天。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-006', 'es', 'Libertad en el corazón', 'Valoremos la libertad y construyamos un mañana mejor.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-006', 'vi', 'Tự do trong tim', 'Hãy trân trọng tự do và xây dựng ngày mai tốt đẹp hơn.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-006', 'pt', 'Liberdade no coração', 'Vamos valorizar a liberdade e construir um amanhã melhor.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-006', 'id', 'Merdeka di Hati', 'Mari hargai kemerdekaan dan bangun hari esok yang lebih baik.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-006', 'fr', 'La liberté dans nos cœurs', 'Chérissons la liberté et construisons un avenir meilleur.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-006', 'th', 'เสรีภาพในใจเรา', 'มาทะนุถนอมเสรีภาพและสร้างวันพรุ่งนี้ที่ดีกว่า')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-006', 'hi', 'दिल में आज़ादी', 'आइए, आज़ादी को सँजोएँ और बेहतर कल बनाएँ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-006', 'tw', '心中的自由', '珍惜自由，共創更美好的明天。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-006', 'de', 'Freiheit in unseren Herzen', 'Lasst uns die Freiheit schätzen und ein besseres Morgen bauen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-006', 'it', 'La libertà nei nostri cuori', 'Custodiamo la libertà e costruiamo un domani migliore.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-006', 'ru', 'Свобода в наших сердцах', 'Будем беречь свободу и строить лучшее завтра.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-006', 'tr', 'Kalplerimizde özgürlük', 'Özgürlüğe değer verelim ve daha iyi bir yarın kuralım.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-006', 'ms', 'Kebebasan di hati kita', 'Marilah kita menghargai kebebasan dan membina hari esok yang lebih baik.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-006', 'fil', 'Kalayaan sa ating mga puso', 'Pahalagahan natin ang kalayaan at magtayo ng mas magandang bukas.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-006', 'bn', 'আমাদের হৃদয়ে স্বাধীনতা', 'চলুন, স্বাধীনতাকে লালন করি আর একটি ভালো আগামী গড়ি।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-006', 'ar', 'الحرية في قلوبنا', 'لنعتز بالحرية ونبني غدًا أفضل.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('india-independence-006', 'background', null, '/cards/india-independence-006.webp', 1080, 1080, 'webp', 'final', 'Canva AI (Magic Media)', 'imported 2026-12-05')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('india-independence-007', 'india-independence', '{"theme":"sea","palette":["#D8F1FF","#7FC8F8","#2E86C1"],"seed":3658578}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'india-independence')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('india-independence-007', 'ko', '자유의 연', '우리의 꿈이 하늘 높이 나는 연처럼 날아오르길.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-007', 'en', 'Kites of Freedom', 'May our dreams soar like kites in the sky.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-007', 'ja', '自由の凧', '私たちの夢が、空高く舞う凧のように羽ばたきますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-007', 'zh', '自由的风筝', '愿我们的梦想像风筝一样飞上蓝天。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-007', 'es', 'Cometas de libertad', 'Que nuestros sueños vuelen alto como cometas en el cielo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-007', 'vi', 'Cánh diều tự do', 'Mong ước mơ của ta bay cao như cánh diều trên trời.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-007', 'pt', 'Pipas da liberdade', 'Que nossos sonhos voem alto como pipas no céu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-007', 'id', 'Layang-layang Kemerdekaan', 'Semoga impian kita terbang tinggi seperti layang-layang.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-007', 'fr', 'Les cerfs-volants de la liberté', 'Que nos rêves s''envolent comme des cerfs-volants dans le ciel.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-007', 'th', 'ว่าวแห่งเสรีภาพ', 'ขอให้ความฝันของเราลอยสูงเหมือนว่าวบนฟ้า')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-007', 'hi', 'आज़ादी की पतंग', 'हमारे सपने आसमान में पतंग की तरह ऊँचे उड़ें।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-007', 'tw', '自由的風箏', '願我們的夢想像風箏一樣飛上藍天。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-007', 'de', 'Drachen der Freiheit', 'Unsere Träume sollen steigen wie Drachen am Himmel.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-007', 'it', 'Aquiloni di libertà', 'Che i nostri sogni volino come aquiloni nel cielo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-007', 'ru', 'Воздушные змеи свободы', 'Пусть наши мечты взлетают, как воздушные змеи в небе.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-007', 'tr', 'Özgürlük uçurtmaları', 'Hayallerimiz gökyüzündeki uçurtmalar gibi yükselsin.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-007', 'ms', 'Layang-layang kebebasan', 'Semoga impian kita terbang seperti layang-layang di langit.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-007', 'fil', 'Mga saranggola ng kalayaan', 'Nawa''y lumipad ang mga pangarap natin tulad ng saranggola sa langit.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-007', 'bn', 'স্বাধীনতার ঘুড়ি', 'আকাশের ঘুড়ির মতো আমাদের স্বপ্ন উড়ে বেড়াক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-007', 'ar', 'طائرات الحرية الورقية', 'لتحلق أحلامنا كالطائرات الورقية في السماء.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('india-independence-007', 'background', null, '/cards/india-independence-007.webp', 1080, 1080, 'webp', 'final', 'Canva AI (Magic Media)', 'imported 2026-12-05')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('india-independence-008', 'india-independence', '{"theme":"simple","palette":["#FFF8F0","#D8B48A","#8B5E3C"],"seed":3666497}'::jsonb, '{"font":"noto-sans","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"top","panel":true}'::jsonb, false, null, 'india-independence')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('india-independence-008', 'ko', '자이 힌드', '가족 모두에게 따뜻한 독립기념일 인사를 전합니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-008', 'en', 'Jai Hind', 'Warm Independence Day greetings to you and your family.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-008', 'ja', 'ジャイ・ヒンド', 'ご家族の皆さまに、温かい独立記念日のご挨拶を。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-008', 'zh', '印度万岁', '向您和家人致以温暖的独立日问候。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-008', 'es', 'Jai Hind', 'Cálidos saludos del Día de la Independencia para ti y tu familia.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-008', 'vi', 'Jai Hind', 'Gửi lời chúc Ngày Độc lập ấm áp đến bạn và gia đình.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-008', 'pt', 'Jai Hind', 'Calorosas saudações do Dia da Independência a você e sua família.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-008', 'id', 'Jai Hind', 'Salam hangat Hari Kemerdekaan untukmu dan keluarga.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-008', 'fr', 'Jai Hind', 'Chaleureux vœux de fête de l''Indépendance à vous et à votre famille.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-008', 'th', 'ไจ ฮินด์', 'ส่งคำอวยพรวันประกาศอิสรภาพอันอบอุ่นถึงคุณและครอบครัว')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-008', 'hi', 'जय हिंद', 'आपको और आपके परिवार को स्वतंत्रता दिवस की हार्दिक शुभकामनाएँ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-008', 'tw', '印度萬歲', '向您和家人致以溫暖的獨立日問候。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-008', 'de', 'Jai Hind', 'Herzliche Grüße zum Unabhängigkeitstag an dich und deine Familie.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-008', 'it', 'Jai Hind', 'Calorosi auguri per il Giorno dell’Indipendenza a te e alla tua famiglia.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-008', 'ru', 'Джай Хинд', 'Тёплые поздравления с Днём независимости вам и вашей семье.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-008', 'tr', 'Jai Hind', 'Sana ve ailene sıcak Bağımsızlık Günü selamları.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-008', 'ms', 'Jai Hind', 'Ucapan Hari Kemerdekaan yang hangat kepada anda dan keluarga.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-008', 'fil', 'Jai Hind', 'Mainit na bati sa Araw ng Kalayaan para sa iyo at sa pamilya mo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-008', 'bn', 'জয় হিন্দ', 'আপনাকে ও আপনার পরিবারকে উষ্ণ স্বাধীনতা দিবসের শুভেচ্ছা।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-008', 'ar', 'جاي هند', 'أطيب تحيات عيد الاستقلال لك ولعائلتك.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('india-independence-008', 'background', null, '/cards/india-independence-008.webp', 1080, 1080, 'webp', 'final', 'Canva AI (Magic Media)', 'imported 2026-12-05')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('india-independence-009', 'india-independence', '{"theme":"sunrise","palette":["#FFC3A0","#FFAFBD","#FF8C6B"],"seed":3674416}'::jsonb, '{"font":"gowun","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"bottom","panel":true}'::jsonb, false, null, 'india-independence')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('india-independence-009', 'ko', '밝은 미래', '우리나라가 해마다 더 튼튼해지길 바랍니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-009', 'en', 'A Bright Future', 'May our country grow stronger every year.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-009', 'ja', '明るい未来', '国が年ごとにもっと強くなりますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-009', 'zh', '光明的未来', '愿祖国一年比一年更加强大。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-009', 'es', 'Un futuro brillante', 'Que nuestro país sea más fuerte cada año.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-009', 'vi', 'Tương lai tươi sáng', 'Mong đất nước ngày càng vững mạnh qua từng năm.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-009', 'pt', 'Um futuro brilhante', 'Que nosso país fique mais forte a cada ano.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-009', 'id', 'Masa Depan Cerah', 'Semoga negeri kita makin kuat setiap tahun.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-009', 'fr', 'Un avenir radieux', 'Que notre pays devienne plus fort chaque année.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-009', 'th', 'อนาคตที่สดใส', 'ขอให้ประเทศของเราแข็งแกร่งขึ้นทุกปี')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-009', 'hi', 'उज्ज्वल भविष्य', 'हमारा देश हर साल और मज़बूत बने।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-009', 'tw', '光明的未來', '願祖國一年比一年更加強大。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-009', 'de', 'Eine helle Zukunft', 'Unser Land soll jedes Jahr stärker werden.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-009', 'it', 'Un futuro luminoso', 'Che il nostro Paese diventi più forte ogni anno.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-009', 'ru', 'Светлое будущее', 'Пусть наша страна становится сильнее с каждым годом.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-009', 'tr', 'Parlak bir gelecek', 'Ülkemiz her yıl daha da güçlensin.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-009', 'ms', 'Masa depan yang cerah', 'Semoga negara kita bertambah kuat setiap tahun.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-009', 'fil', 'Isang maliwanag na kinabukasan', 'Nawa''y lalong tumatag ang bansa natin taon-taon.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-009', 'bn', 'উজ্জ্বল ভবিষ্যৎ', 'প্রতি বছর আমাদের দেশ আরও শক্তিশালী হোক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-009', 'ar', 'مستقبل مشرق', 'ليزداد وطننا قوة كل عام.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('india-independence-009', 'background', null, '/cards/india-independence-009.webp', 1080, 1080, 'webp', 'final', 'Canva AI (Magic Media)', 'imported 2026-12-05')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('india-independence-010', 'india-independence', '{"theme":"nature","palette":["#D7ECFF","#8FC1E8","#4E8C5E"],"seed":3682335}'::jsonb, '{"font":"jua","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'india-independence')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('india-independence-010', 'ko', '자유를 축하해요', '행복한 8월 15일 보내세요!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-010', 'en', 'Celebrate Freedom', 'Happy 15th of August!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-010', 'ja', '自由をお祝いしよう', 'すてきな8月15日を！')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-010', 'zh', '庆祝自由', '8月15日快乐！')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-010', 'es', 'Celebra la libertad', '¡Feliz 15 de agosto!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-010', 'vi', 'Mừng ngày tự do', 'Chúc mừng ngày 15 tháng 8!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-010', 'pt', 'Celebre a liberdade', 'Feliz 15 de agosto!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-010', 'id', 'Rayakan Kemerdekaan', 'Selamat 15 Agustus!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-010', 'fr', 'Célébrons la liberté', 'Joyeux 15 août !')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-010', 'th', 'ฉลองเสรีภาพ', 'สุขสันต์วันที่ 15 สิงหาคม!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-010', 'hi', 'आज़ादी का जश्न', '15 अगस्त मुबारक!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-010', 'tw', '慶祝自由', '8月15日快樂！')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-010', 'de', 'Feiert die Freiheit', 'Einen schönen 15. August!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-010', 'it', 'Festeggiamo la libertà', 'Buon 15 agosto!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-010', 'ru', 'Празднуем свободу', 'С 15 августа!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-010', 'tr', 'Özgürlüğü kutlayın', 'Mutlu 15 Ağustos!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-010', 'ms', 'Raikan kebebasan', 'Selamat 15 Ogos!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-010', 'fil', 'Ipagdiwang ang kalayaan', 'Maligayang ika-15 ng Agosto!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-010', 'bn', 'স্বাধীনতা উদযাপন করুন', 'শুভ ১৫ আগস্ট!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('india-independence-010', 'ar', 'احتفلوا بالحرية', 'الخامس عشر من أغسطس سعيدًا!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('india-independence-010', 'background', null, '/cards/india-independence-010.webp', 1080, 1080, 'webp', 'final', 'Canva AI (Magic Media)', 'imported 2026-12-05')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('ganesh-chaturthi-001', 'ganesh-chaturthi', '{"theme":"golden","palette":["#FFF6DC","#F2C14E","#B8860B"],"seed":3690254}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"bottom","panel":true}'::jsonb, true, null, 'ganesh-chaturthi')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-001', 'ko', '행복한 가네쉬 차투르티', '가네샤 신이 지혜와 기쁨을 내려 주시길 바랍니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-001', 'en', 'Happy Ganesh Chaturthi', 'May Lord Ganesha bless you with wisdom and joy.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-001', 'ja', 'ハッピー・ガネーシャ・チャトゥルティ', 'ガネーシャ神が知恵と喜びを授けてくださいますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-001', 'zh', '象神节快乐', '愿象神赐予您智慧与喜乐。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-001', 'es', 'Feliz Ganesh Chaturthi', 'Que el Señor Ganesha te bendiga con sabiduría y alegría.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-001', 'vi', 'Chúc mừng lễ Ganesh', 'Mong thần Ganesha ban cho bạn trí tuệ và niềm vui.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-001', 'pt', 'Feliz Ganesh Chaturthi', 'Que o Senhor Ganesha abençoe você com sabedoria e alegria.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-001', 'id', 'Selamat Ganesh Chaturthi', 'Semoga Dewa Ganesha memberkatimu dengan kebijaksanaan dan sukacita.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-001', 'fr', 'Joyeux Ganesh Chaturthi', 'Que le Seigneur Ganesh vous bénisse de sagesse et de joie.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-001', 'th', 'สุขสันต์วันคเณศจตุรถี', 'ขอให้พระพิฆเนศประทานปัญญาและความสุขแก่คุณ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-001', 'hi', 'गणेश चतुर्थी की शुभकामनाएँ', 'भगवान गणेश आपको बुद्धि और आनंद का आशीर्वाद दें।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-001', 'tw', '象神節快樂', '願象神賜予您智慧與喜樂。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-001', 'de', 'Frohes Ganesh Chaturthi', 'Lord Ganesha segne dich mit Weisheit und Freude.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-001', 'it', 'Buon Ganesh Chaturthi', 'Che Lord Ganesha ti benedica con saggezza e gioia.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-001', 'ru', 'Счастливого Ганеш-чатурти', 'Пусть Господь Ганеша благословит вас мудростью и радостью.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-001', 'tr', 'Mutlu Ganesh Chaturthi', 'Lord Ganesha seni bilgelik ve sevinçle kutsasın.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-001', 'ms', 'Selamat Ganesh Chaturthi', 'Semoga Tuhan Ganesha memberkati anda dengan kebijaksanaan dan kegembiraan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-001', 'fil', 'Maligayang Ganesh Chaturthi', 'Pagpalain ka nawa ni Lord Ganesha ng karunungan at saya.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-001', 'bn', 'শুভ গণেশ চতুর্থী', 'গণেশ ঠাকুর আপনাকে প্রজ্ঞা ও আনন্দ দিয়ে আশীর্বাদ করুন।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-001', 'ar', 'غانيش شاتورثي سعيد', 'ليباركك اللورد غانيشا بالحكمة والفرح.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('ganesh-chaturthi-001', 'background', null, '/cards/ganesh-chaturthi-001.webp', 1080, 1080, 'webp', 'final', 'Canva AI (Magic Media)', 'imported 2026-12-05')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('ganesh-chaturthi-002', 'ganesh-chaturthi', '{"theme":"flowers","palette":["#FFF1D6","#FFC857","#F28C8C"],"seed":3698173}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, true, null, 'ganesh-chaturthi')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-002', 'ko', '간파티 바파 모리야', '사랑과 정성으로 바파를 집에 모십니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-002', 'en', 'Ganpati Bappa Morya', 'Welcome Bappa home with love and devotion.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-002', 'ja', 'ガンパティ・バッパ・モーリヤ', '愛と真心でバッパをお家にお迎えしましょう。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-002', 'zh', '象神万福', '怀着爱与虔诚，迎接象神回家。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-002', 'es', 'Ganpati Bappa Morya', 'Recibe a Bappa en casa con amor y devoción.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-002', 'vi', 'Ganpati Bappa Morya', 'Đón Bappa về nhà bằng tình yêu và lòng thành kính.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-002', 'pt', 'Ganpati Bappa Morya', 'Receba Bappa em casa com amor e devoção.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-002', 'id', 'Ganpati Bappa Morya', 'Sambut Bappa di rumah dengan cinta dan bakti.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-002', 'fr', 'Ganpati Bappa Morya', 'Accueillez Bappa à la maison avec amour et dévotion.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-002', 'th', 'คณปติ บัปปา โมรยา', 'ต้อนรับบัปปาสู่บ้านด้วยความรักและศรัทธา')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-002', 'hi', 'गणपति बप्पा मोरया', 'प्रेम और भक्ति से बप्पा का घर में स्वागत करें।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-002', 'tw', '象神萬福', '懷著愛與虔誠，迎接象神回家。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-002', 'de', 'Ganpati Bappa Morya', 'Heißt Bappa mit Liebe und Hingabe zu Hause willkommen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-002', 'it', 'Ganpati Bappa Morya', 'Accogli Bappa a casa con amore e devozione.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-002', 'ru', 'Ганпати Баппа Морья', 'Встретьте Баппу дома с любовью и преданностью.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-002', 'tr', 'Ganpati Bappa Morya', 'Bappa’yı sevgi ve bağlılıkla evine karşıla.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-002', 'ms', 'Ganpati Bappa Morya', 'Sambutlah Bappa di rumah dengan kasih sayang dan pengabdian.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-002', 'fil', 'Ganpati Bappa Morya', 'Salubungin si Bappa sa bahay nang may pagmamahal at debosyon.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-002', 'bn', 'গণপতি বাপ্পা মোরিয়া', 'ভালোবাসা ও ভক্তি নিয়ে বাপ্পাকে ঘরে স্বাগত জানান।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-002', 'ar', 'غانباتي بابا مورايا', 'رحبوا ببابا في البيت بالحب والتفاني.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('ganesh-chaturthi-002', 'background', null, '/cards/ganesh-chaturthi-002.webp', 1080, 1080, 'webp', 'final', 'Canva AI (Magic Media)', 'imported 2026-12-05')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('ganesh-chaturthi-003', 'ganesh-chaturthi', '{"theme":"sunrise","palette":["#FFC3A0","#FFAFBD","#FF8C6B"],"seed":3706092}'::jsonb, '{"font":"noto-sans","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"top","panel":true}'::jsonb, false, null, 'ganesh-chaturthi')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-003', 'ko', '장애물을 없애 주는 신', '당신의 길에서 모든 장애물이 사라지길 바랍니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-003', 'en', 'Remover of Obstacles', 'May every obstacle leave your path.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-003', 'ja', '障害を取り除く神', 'あなたの道から、すべての障害が消えますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-003', 'zh', '排除障碍之神', '愿您前路上的一切障碍都消失。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-003', 'es', 'El que quita los obstáculos', 'Que todos los obstáculos se aparten de tu camino.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-003', 'vi', 'Vị thần xua tan trở ngại', 'Mong mọi trở ngại đều rời khỏi con đường của bạn.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-003', 'pt', 'Aquele que remove obstáculos', 'Que todos os obstáculos saiam do seu caminho.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-003', 'id', 'Penghalau Rintangan', 'Semoga setiap rintangan menjauh dari jalanmu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-003', 'fr', 'Celui qui lève les obstacles', 'Que tous les obstacles s''écartent de votre chemin.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-003', 'th', 'ผู้ขจัดอุปสรรค', 'ขอให้อุปสรรคทั้งหมดหายไปจากเส้นทางของคุณ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-003', 'hi', 'विघ्नहर्ता', 'आपकी राह की हर बाधा दूर हो।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-003', 'tw', '排除障礙之神', '願您前路上的一切障礙都消失。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-003', 'de', 'Beseitiger der Hindernisse', 'Jedes Hindernis soll deinen Weg verlassen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-003', 'it', 'Colui che rimuove gli ostacoli', 'Che ogni ostacolo lasci il tuo cammino.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-003', 'ru', 'Устраняющий препятствия', 'Пусть каждое препятствие покинет ваш путь.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-003', 'tr', 'Engelleri kaldıran', 'Her engel yolundan çekilsin.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-003', 'ms', 'Penghapus segala halangan', 'Semoga setiap halangan meninggalkan jalan anda.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-003', 'fil', 'Tagatanggal ng mga hadlang', 'Nawa''y lisanin ng bawat hadlang ang landas mo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-003', 'bn', 'বিঘ্ননাশক', 'প্রতিটি বাধা আপনার পথ ছেড়ে চলে যাক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-003', 'ar', 'مزيل العقبات', 'لتزول كل عقبة من طريقك.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('ganesh-chaturthi-003', 'background', null, '/cards/ganesh-chaturthi-003.webp', 1080, 1080, 'webp', 'final', 'Canva AI (Magic Media)', 'imported 2026-12-05')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('ganesh-chaturthi-004', 'ganesh-chaturthi', '{"theme":"golden","palette":["#2B2116","#E9A23B","#FFD27A"],"seed":3714011}'::jsonb, '{"font":"gowun","titleSize":84,"bodySize":50,"color":"#FFFFFF","position":"bottom","panel":true}'::jsonb, false, null, 'ganesh-chaturthi')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-004', 'ko', '달콤한 모닥', '모닥 과자와 함께 좋은 소원을 나눕니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-004', 'en', 'Sweet Modak', 'Sharing modaks and my best wishes with you.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-004', 'ja', '甘いモーダク', 'モーダクと一緒に、心からの願いをお届けします。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-004', 'zh', '甜甜的莫达克', '送上莫达克甜点和最美好的祝愿。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-004', 'es', 'Dulce modak', 'Comparto contigo modaks y mis mejores deseos.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-004', 'vi', 'Bánh modak ngọt ngào', 'Gửi bạn bánh modak và những lời chúc tốt đẹp nhất.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-004', 'pt', 'Doce modak', 'Compartilho com você modaks e meus melhores votos.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-004', 'id', 'Modak yang Manis', 'Berbagi modak dan doa terbaik untukmu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-004', 'fr', 'Doux modak', 'Je partage avec vous des modaks et mes meilleurs vœux.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-004', 'th', 'ขนมโมทกะแสนหวาน', 'ส่งขนมโมทกะและคำอวยพรที่ดีที่สุดมาให้คุณ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-004', 'hi', 'मीठे मोदक', 'मोदक के साथ आपको ढेरों शुभकामनाएँ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-004', 'tw', '甜甜的莫達克', '送上莫達克甜點和最美好的祝願。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-004', 'de', 'Süßes Modak', 'Ich teile Modaks und meine besten Wünsche mit dir.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-004', 'it', 'Dolce modak', 'Condivido modak e i miei migliori auguri con te.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-004', 'ru', 'Сладкий модак', 'Делюсь модаками и самыми тёплыми пожеланиями.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-004', 'tr', 'Tatlı modak', 'Seninle modak ve en iyi dileklerimi paylaşıyorum.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-004', 'ms', 'Modak yang manis', 'Berkongsi modak dan ucapan terbaik saya dengan anda.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-004', 'fil', 'Matamis na modak', 'Ibinabahagi ang mga modak at pinakamahuhusay kong hiling sa iyo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-004', 'bn', 'মিষ্টি মোদক', 'আপনার সঙ্গে মোদক আর আমার শ্রেষ্ঠ শুভেচ্ছা ভাগ করছি।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-004', 'ar', 'مودك حلو', 'أشاركك المودك وأطيب تمنياتي.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('ganesh-chaturthi-004', 'background', null, '/cards/ganesh-chaturthi-004.webp', 1080, 1080, 'webp', 'final', 'Canva AI (Magic Media)', 'imported 2026-12-05')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('ganesh-chaturthi-005', 'ganesh-chaturthi', '{"theme":"golden","palette":["#FFF6DC","#F2C14E","#B8860B"],"seed":3721930}'::jsonb, '{"font":"jua","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'ganesh-chaturthi')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-005', 'ko', '새로운 시작', '모든 새 출발이 성공으로 이어지길 바랍니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-005', 'en', 'A New Beginning', 'May every new start be blessed with success.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-005', 'ja', '新しい始まり', '新しい一歩のひとつひとつが成功に恵まれますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-005', 'zh', '崭新的开始', '愿每一个新的开始都顺利成功。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-005', 'es', 'Un nuevo comienzo', 'Que cada nuevo comienzo esté bendecido con éxito.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-005', 'vi', 'Khởi đầu mới', 'Mong mỗi khởi đầu mới đều gặp nhiều thành công.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-005', 'pt', 'Um novo começo', 'Que cada novo começo seja abençoado com sucesso.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-005', 'id', 'Awal yang Baru', 'Semoga setiap awal yang baru diberkati kesuksesan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-005', 'fr', 'Un nouveau départ', 'Que chaque nouveau départ soit béni par le succès.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-005', 'th', 'การเริ่มต้นใหม่', 'ขอให้ทุกการเริ่มต้นใหม่ประสบความสำเร็จ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-005', 'hi', 'नई शुरुआत', 'आपकी हर नई शुरुआत सफल हो।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-005', 'tw', '嶄新的開始', '願每一個新的開始都順利成功。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-005', 'de', 'Ein Neubeginn', 'Jeder Neuanfang soll mit Erfolg gesegnet sein.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-005', 'it', 'Un nuovo inizio', 'Che ogni nuovo inizio sia benedetto dal successo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-005', 'ru', 'Новое начало', 'Пусть каждое новое начало будет благословлено успехом.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-005', 'tr', 'Yeni bir başlangıç', 'Her yeni başlangıç başarıyla kutsansın.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-005', 'ms', 'Permulaan baharu', 'Semoga setiap permulaan baharu diberkati dengan kejayaan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-005', 'fil', 'Isang bagong simula', 'Nawa''y pagpalain ng tagumpay ang bawat bagong simula.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-005', 'bn', 'নতুন একটি শুরু', 'প্রতিটি নতুন শুরু সাফল্য দিয়ে আশীর্বাদধন্য হোক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-005', 'ar', 'بداية جديدة', 'لتُبارَك كل بداية جديدة بالنجاح.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('ganesh-chaturthi-005', 'background', null, '/cards/ganesh-chaturthi-005.webp', 1080, 1080, 'webp', 'final', 'Canva AI (Magic Media)', 'imported 2026-12-05')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('ganesh-chaturthi-006', 'ganesh-chaturthi', '{"theme":"flowers","palette":["#EEE6FF","#B79CFF","#F6A6C9"],"seed":3729849}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"top","panel":true}'::jsonb, false, null, 'ganesh-chaturthi')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-006', 'ko', '지혜의 축복', '지혜와 평화가 집 안 가득하길 바랍니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-006', 'en', 'Blessings of Wisdom', 'May wisdom and peace fill your home.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-006', 'ja', '知恵の祝福', '知恵と平和がお家に満ちますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-006', 'zh', '智慧的祝福', '愿智慧与平安充满您的家。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-006', 'es', 'Bendiciones de sabiduría', 'Que la sabiduría y la paz llenen tu hogar.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-006', 'vi', 'Phúc lành của trí tuệ', 'Mong trí tuệ và bình an ngập tràn ngôi nhà bạn.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-006', 'pt', 'Bênçãos de sabedoria', 'Que a sabedoria e a paz encham sua casa.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-006', 'id', 'Berkah Kebijaksanaan', 'Semoga kebijaksanaan dan damai memenuhi rumahmu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-006', 'fr', 'Bénédictions de sagesse', 'Que la sagesse et la paix emplissent votre maison.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-006', 'th', 'พรแห่งปัญญา', 'ขอให้ปัญญาและสันติสุขเต็มบ้านของคุณ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-006', 'hi', 'बुद्धि का आशीर्वाद', 'आपके घर में बुद्धि और शांति का वास हो।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-006', 'tw', '智慧的祝福', '願智慧與平安充滿您的家。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-006', 'de', 'Segen der Weisheit', 'Weisheit und Frieden sollen dein Zuhause erfüllen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-006', 'it', 'Benedizioni di saggezza', 'Che saggezza e pace riempiano la tua casa.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-006', 'ru', 'Благословение мудрости', 'Пусть мудрость и покой наполнят ваш дом.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-006', 'tr', 'Bilgelik nimetleri', 'Bilgelik ve huzur evini doldursun.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-006', 'ms', 'Keberkatan kebijaksanaan', 'Semoga kebijaksanaan dan kedamaian memenuhi rumah anda.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-006', 'fil', 'Pagpapala ng karunungan', 'Nawa''y punuin ng karunungan at kapayapaan ang bahay mo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-006', 'bn', 'প্রজ্ঞার আশীর্বাদ', 'প্রজ্ঞা ও শান্তি আপনার ঘর ভরে তুলুক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-006', 'ar', 'بركات الحكمة', 'ليملأ الحكمة والسلام بيتك.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('ganesh-chaturthi-006', 'background', null, '/cards/ganesh-chaturthi-006.webp', 1080, 1080, 'webp', 'final', 'Canva AI (Magic Media)', 'imported 2026-12-05')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('ganesh-chaturthi-007', 'ganesh-chaturthi', '{"theme":"sunrise","palette":["#FFB36B","#FFDCA8","#FF7E5F"],"seed":3737768}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"bottom","panel":true}'::jsonb, false, null, 'ganesh-chaturthi')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-007', 'ko', '정성의 축제', '기쁨과 정성이 가득한 열흘 보내세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-007', 'en', 'A Festival of Devotion', 'Wishing you ten days of joy and devotion.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-007', 'ja', '祈りのお祭り', '喜びと祈りにあふれた十日間をお過ごしください。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-007', 'zh', '虔诚的节日', '祝您度过充满喜悦与虔诚的十天。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-007', 'es', 'Un festival de devoción', 'Te deseo diez días de alegría y devoción.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-007', 'vi', 'Lễ hội của lòng thành', 'Chúc bạn mười ngày tràn đầy niềm vui và lòng thành.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-007', 'pt', 'Um festival de devoção', 'Desejo dez dias de alegria e devoção.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-007', 'id', 'Festival Bakti', 'Selamat menikmati sepuluh hari penuh sukacita dan bakti.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-007', 'fr', 'Une fête de dévotion', 'Je vous souhaite dix jours de joie et de dévotion.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-007', 'th', 'เทศกาลแห่งศรัทธา', 'ขอให้มีสิบวันที่เต็มไปด้วยความสุขและศรัทธา')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-007', 'hi', 'भक्ति का उत्सव', 'आपको आनंद और भक्ति भरे दस दिन मुबारक।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-007', 'tw', '虔誠的節日', '祝您度過充滿喜悅與虔誠的十天。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-007', 'de', 'Ein Fest der Hingabe', 'Ich wünsche dir zehn Tage voller Freude und Hingabe.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-007', 'it', 'Una festa di devozione', 'Ti auguro dieci giorni di gioia e devozione.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-007', 'ru', 'Праздник преданности', 'Желаю вам десять дней радости и преданности.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-007', 'tr', 'Bağlılık festivali', 'Sana on gün sevinç ve bağlılık diliyorum.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-007', 'ms', 'Pesta pengabdian', 'Mendoakan sepuluh hari yang penuh kegembiraan dan pengabdian.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-007', 'fil', 'Isang pista ng debosyon', 'Nais ko ang sampung araw ng saya at debosyon.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-007', 'bn', 'ভক্তির উৎসব', 'আপনাকে দশ দিনের আনন্দ ও ভক্তি কামনা করি।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-007', 'ar', 'مهرجان التفاني', 'أتمنى لك عشرة أيام من الفرح والتفاني.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('ganesh-chaturthi-007', 'background', null, '/cards/ganesh-chaturthi-007.webp', 1080, 1080, 'webp', 'final', 'Canva AI (Magic Media)', 'imported 2026-12-05')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('ganesh-chaturthi-008', 'ganesh-chaturthi', '{"theme":"golden","palette":["#2B2116","#E9A23B","#FFD27A"],"seed":3745687}'::jsonb, '{"font":"noto-sans","titleSize":84,"bodySize":50,"color":"#FFFFFF","position":"center","panel":true}'::jsonb, false, null, 'ganesh-chaturthi')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-008', 'ko', '행복과 풍요', '집 안에 행복과 풍요가 넘치길 바랍니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-008', 'en', 'Happiness and Prosperity', 'May your home overflow with happiness and prosperity.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-008', 'ja', '幸せと繁栄', 'お家に幸せと繁栄があふれますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-008', 'zh', '幸福与富足', '愿您的家充满幸福与富足。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-008', 'es', 'Felicidad y prosperidad', 'Que tu hogar rebose de felicidad y prosperidad.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-008', 'vi', 'Hạnh phúc và sung túc', 'Mong ngôi nhà bạn đầy ắp hạnh phúc và sung túc.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-008', 'pt', 'Felicidade e prosperidade', 'Que sua casa transborde de felicidade e prosperidade.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-008', 'id', 'Bahagia dan Makmur', 'Semoga rumahmu berlimpah kebahagiaan dan kemakmuran.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-008', 'fr', 'Bonheur et prospérité', 'Que votre maison déborde de bonheur et de prospérité.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-008', 'th', 'ความสุขและความรุ่งเรือง', 'ขอให้บ้านของคุณเปี่ยมด้วยความสุขและความรุ่งเรือง')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-008', 'hi', 'सुख और समृद्धि', 'आपका घर सुख और समृद्धि से भरा रहे।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-008', 'tw', '幸福與富足', '願您的家充滿幸福與富足。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-008', 'de', 'Glück und Wohlstand', 'Dein Zuhause soll vor Glück und Wohlstand überfließen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-008', 'it', 'Felicità e prosperità', 'Che la tua casa trabocchi di felicità e prosperità.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-008', 'ru', 'Счастье и процветание', 'Пусть ваш дом будет полон счастья и достатка.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-008', 'tr', 'Mutluluk ve refah', 'Evin mutluluk ve refahla dolup taşsın.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-008', 'ms', 'Kebahagiaan dan kemakmuran', 'Semoga rumah anda melimpah dengan kebahagiaan dan kemakmuran.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-008', 'fil', 'Kaligayahan at kasaganaan', 'Nawa''y umapaw sa kaligayahan at kasaganaan ang bahay mo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-008', 'bn', 'সুখ ও সমৃদ্ধি', 'আপনার ঘর সুখ ও সমৃদ্ধিতে ভরে উঠুক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-008', 'ar', 'السعادة والازدهار', 'ليفيض بيتك بالسعادة والازدهار.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('ganesh-chaturthi-008', 'background', null, '/cards/ganesh-chaturthi-008.webp', 1080, 1080, 'webp', 'final', 'Canva AI (Magic Media)', 'imported 2026-12-05')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('ganesh-chaturthi-009', 'ganesh-chaturthi', '{"theme":"golden","palette":["#FFF6DC","#F2C14E","#B8860B"],"seed":3753606}'::jsonb, '{"font":"gowun","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"top","panel":true}'::jsonb, false, null, 'ganesh-chaturthi')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-009', 'ko', '가네샤의 축복', '온 가족이 건강하고 행복하길 바랍니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-009', 'en', 'Ganesha''s Blessings', 'May your family stay healthy and happy.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-009', 'ja', 'ガネーシャの祝福', 'ご家族みんなが健康で幸せでありますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-009', 'zh', '象神的祝福', '愿您全家健康快乐。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-009', 'es', 'Las bendiciones de Ganesha', 'Que tu familia tenga salud y felicidad.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-009', 'vi', 'Phúc lành của Ganesha', 'Chúc cả gia đình bạn khỏe mạnh và hạnh phúc.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-009', 'pt', 'As bênçãos de Ganesha', 'Que sua família tenha saúde e felicidade.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-009', 'id', 'Berkah Ganesha', 'Semoga keluargamu selalu sehat dan bahagia.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-009', 'fr', 'Les bénédictions de Ganesh', 'Que votre famille soit en bonne santé et heureuse.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-009', 'th', 'พรจากพระพิฆเนศ', 'ขอให้ครอบครัวของคุณสุขภาพดีและมีความสุข')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-009', 'hi', 'गणेश जी का आशीर्वाद', 'आपका पूरा परिवार स्वस्थ और खुश रहे।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-009', 'tw', '象神的祝福', '願您全家健康快樂。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-009', 'de', 'Ganeshas Segen', 'Deine Familie soll gesund und glücklich bleiben.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-009', 'it', 'Le benedizioni di Ganesha', 'Che la tua famiglia resti sana e felice.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-009', 'ru', 'Благословение Ганеши', 'Пусть ваша семья остаётся здоровой и счастливой.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-009', 'tr', 'Ganesha’nın nimetleri', 'Ailen sağlıklı ve mutlu kalsın.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-009', 'ms', 'Keberkatan Ganesha', 'Semoga keluarga anda kekal sihat dan bahagia.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-009', 'fil', 'Mga pagpapala ni Ganesha', 'Nawa''y manatiling malusog at masaya ang pamilya mo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-009', 'bn', 'গণেশের আশীর্বাদ', 'আপনার পরিবার সুস্থ ও সুখী থাকুক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-009', 'ar', 'بركات غانيشا', 'لتبقَ عائلتك بصحة وسعادة.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('ganesh-chaturthi-009', 'background', null, '/cards/ganesh-chaturthi-009.webp', 1080, 1080, 'webp', 'final', 'Canva AI (Magic Media)', 'imported 2026-12-05')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('ganesh-chaturthi-010', 'ganesh-chaturthi', '{"theme":"flowers","palette":["#FFE4EC","#F7A8C0","#E85D8A"],"seed":3761525}'::jsonb, '{"font":"jua","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"bottom","panel":true}'::jsonb, false, null, 'ganesh-chaturthi')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-010', 'ko', '내년에 또 만나요', '간파티 바파, 내년에 또 빨리 오세요!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-010', 'en', 'Until Next Year', 'Ganpati Bappa, come back soon next year!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-010', 'ja', 'また来年', 'ガンパティ・バッパ、来年もまた早く来てね！')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-010', 'zh', '明年再见', '象神啊，明年早点再来！')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-010', 'es', 'Hasta el próximo año', '¡Ganpati Bappa, vuelve pronto el próximo año!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-010', 'vi', 'Hẹn năm sau', 'Ganpati Bappa ơi, năm sau hãy sớm quay lại nhé!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-010', 'pt', 'Até o próximo ano', 'Ganpati Bappa, volte logo no próximo ano!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-010', 'id', 'Sampai Tahun Depan', 'Ganpati Bappa, datanglah lagi tahun depan!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-010', 'fr', 'À l''année prochaine', 'Ganpati Bappa, reviens vite l''année prochaine !')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-010', 'th', 'ปีหน้าพบกันใหม่', 'คณปติ บัปปา ปีหน้ากลับมาเร็ว ๆ นะ!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-010', 'hi', 'अगले बरस तू जल्दी आ', 'गणपति बप्पा, अगले साल जल्दी आना!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-010', 'tw', '明年再見', '象神啊，明年早點再來！')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-010', 'de', 'Bis zum nächsten Jahr', 'Ganpati Bappa, komm nächstes Jahr bald wieder!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-010', 'it', 'Fino al prossimo anno', 'Ganpati Bappa, torna presto il prossimo anno!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-010', 'ru', 'До следующего года', 'Ганпати Баппа, возвращайся скорее в следующем году!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-010', 'tr', 'Seneye kadar', 'Ganpati Bappa, seneye yine erkenden gel!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-010', 'ms', 'Sehingga tahun depan', 'Ganpati Bappa, datanglah lagi tahun depan!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-010', 'fil', 'Hanggang sa susunod na taon', 'Ganpati Bappa, bumalik ka agad sa susunod na taon!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-010', 'bn', 'আগামী বছর পর্যন্ত', 'গণপতি বাপ্পা, আগামী বছর তাড়াতাড়ি ফিরে এসো!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('ganesh-chaturthi-010', 'ar', 'حتى العام القادم', 'غانباتي بابا، عد قريبًا في العام القادم!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('ganesh-chaturthi-010', 'background', null, '/cards/ganesh-chaturthi-010.webp', 1080, 1080, 'webp', 'final', 'Canva AI (Magic Media)', 'imported 2026-12-05')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('navratri-001', 'navratri', '{"theme":"golden","palette":["#FFF6DC","#F2C14E","#B8860B"],"seed":3769444}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"top","panel":true}'::jsonb, true, null, 'navratri')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('navratri-001', 'ko', '행복한 나브라트리', '아홉 밤이 힘과 기쁨을 가져다주길 바랍니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-001', 'en', 'Happy Navratri', 'May the nine nights bring you strength and joy.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-001', 'ja', 'ハッピー・ナヴラートリ', '九つの夜が、あなたに力と喜びを運びますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-001', 'zh', '九夜节快乐', '愿这九个夜晚带给您力量与喜悦。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-001', 'es', 'Feliz Navratri', 'Que las nueve noches te traigan fuerza y alegría.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-001', 'vi', 'Chúc mừng lễ Navratri', 'Mong chín đêm mang đến cho bạn sức mạnh và niềm vui.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-001', 'pt', 'Feliz Navratri', 'Que as nove noites tragam força e alegria a você.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-001', 'id', 'Selamat Navratri', 'Semoga sembilan malam ini membawa kekuatan dan sukacita.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-001', 'fr', 'Joyeux Navratri', 'Que les neuf nuits vous apportent force et joie.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-001', 'th', 'สุขสันต์วันนวราตรี', 'ขอให้เก้าราตรีนำพลังและความสุขมาให้คุณ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-001', 'hi', 'नवरात्रि की शुभकामनाएँ', 'नौ रातें आपके जीवन में शक्ति और आनंद लाएँ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-001', 'tw', '九夜節快樂', '願這九個夜晚帶給您力量與喜悅。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-001', 'de', 'Frohes Navratri', 'Die neun Nächte sollen dir Kraft und Freude bringen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-001', 'it', 'Buon Navratri', 'Che le nove notti ti portino forza e gioia.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-001', 'ru', 'Счастливой Навратри', 'Пусть девять ночей принесут вам силу и радость.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-001', 'tr', 'Mutlu Navratri', 'Dokuz gece sana güç ve sevinç getirsin.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-001', 'ms', 'Selamat Navratri', 'Semoga sembilan malam membawa kekuatan dan kegembiraan kepada anda.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-001', 'fil', 'Maligayang Navratri', 'Nawa''y magdala ng lakas at saya ang siyam na gabi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-001', 'bn', 'শুভ নবরাত্রি', 'নয় রাত আপনার জন্য শক্তি ও আনন্দ নিয়ে আসুক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-001', 'ar', 'نافراتري سعيد', 'لتجلب لك الليالي التسع القوة والفرح.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('navratri-001', 'background', null, '/cards/navratri-001.webp', 1080, 1080, 'webp', 'final', 'Canva AI (Magic Media)', 'imported 2026-12-05')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('navratri-002', 'navratri', '{"theme":"night","palette":["#1B1035","#3E2A78","#FFD27A"],"seed":3777363}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#FFFFFF","position":"bottom","panel":true}'::jsonb, true, null, 'navratri')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('navratri-002', 'ko', '가르바의 밤', '축제의 불빛 아래서 즐겁게 춤춰요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-002', 'en', 'Garba Nights', 'Dance with joy under the festival lights.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-002', 'ja', 'ガルバの夜', 'お祭りの灯りの下で、楽しく踊りましょう。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-002', 'zh', '加尔巴之夜', '在节日的灯光下尽情欢舞。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-002', 'es', 'Noches de garba', 'Baila con alegría bajo las luces de la fiesta.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-002', 'vi', 'Những đêm garba', 'Hãy nhảy múa vui vẻ dưới ánh đèn lễ hội.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-002', 'pt', 'Noites de garba', 'Dance com alegria sob as luzes da festa.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-002', 'id', 'Malam Garba', 'Menarilah dengan gembira di bawah cahaya festival.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-002', 'fr', 'Nuits de garba', 'Dansez avec joie sous les lumières de la fête.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-002', 'th', 'ค่ำคืนการ์บา', 'ร่ายรำอย่างมีความสุขใต้แสงไฟเทศกาล')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-002', 'hi', 'गरबा की रातें', 'त्योहार की रोशनी में खुशी से झूमें।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-002', 'tw', '加爾巴之夜', '在節日的燈光下盡情歡舞。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-002', 'de', 'Garba-Nächte', 'Tanze voller Freude unter den Festlichtern.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-002', 'it', 'Notti di garba', 'Danza di gioia sotto le luci della festa.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-002', 'ru', 'Ночи гарбы', 'Танцуйте от радости под праздничными огнями.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-002', 'tr', 'Garba geceleri', 'Bayram ışıkları altında sevinçle dans et.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-002', 'ms', 'Malam Garba', 'Menarilah dengan gembira di bawah lampu perayaan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-002', 'fil', 'Mga gabi ng Garba', 'Sumayaw nang masaya sa ilalim ng mga ilaw ng pista.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-002', 'bn', 'গারবার রাত', 'উৎসবের আলোর নিচে আনন্দে নাচুন।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-002', 'ar', 'ليالي الغاربا', 'ارقص فرحًا تحت أضواء المهرجان.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('navratri-002', 'background', null, '/cards/navratri-002.webp', 1080, 1080, 'webp', 'final', 'Canva AI (Magic Media)', 'imported 2026-12-05')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('navratri-003', 'navratri', '{"theme":"flowers","palette":["#EEE6FF","#B79CFF","#F6A6C9"],"seed":3785282}'::jsonb, '{"font":"noto-sans","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'navratri')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('navratri-003', 'ko', '여신의 축복', '어머니 여신께서 용기를 내려 주시길 바랍니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-003', 'en', 'Blessings of the Goddess', 'May the Divine Mother bless you with courage.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-003', 'ja', '女神の祝福', '母なる女神が勇気を授けてくださいますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-003', 'zh', '女神的祝福', '愿圣母女神赐予您勇气。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-003', 'es', 'Bendiciones de la Diosa', 'Que la Madre Divina te bendiga con valor.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-003', 'vi', 'Phúc lành của Nữ thần', 'Mong Thánh Mẫu ban cho bạn lòng can đảm.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-003', 'pt', 'Bênçãos da Deusa', 'Que a Mãe Divina abençoe você com coragem.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-003', 'id', 'Berkah Sang Dewi', 'Semoga Sang Ibu Ilahi memberkatimu dengan keberanian.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-003', 'fr', 'Bénédictions de la Déesse', 'Que la Mère divine vous bénisse de courage.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-003', 'th', 'พรจากพระแม่', 'ขอให้พระแม่ประทานความกล้าหาญแก่คุณ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-003', 'hi', 'माँ का आशीर्वाद', 'माँ दुर्गा आपको साहस का आशीर्वाद दें।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-003', 'tw', '女神的祝福', '願聖母女神賜予您勇氣。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-003', 'de', 'Segen der Göttin', 'Die Göttliche Mutter segne dich mit Mut.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-003', 'it', 'Benedizioni della Dea', 'Che la Madre Divina ti benedica con il coraggio.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-003', 'ru', 'Благословение Богини', 'Пусть Божественная Мать благословит вас отвагой.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-003', 'tr', 'Tanrıça’nın nimetleri', 'İlahi Anne seni cesaretle kutsasın.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-003', 'ms', 'Keberkatan Dewi', 'Semoga Ibu Ilahi memberkati anda dengan keberanian.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-003', 'fil', 'Mga pagpapala ng Diyosa', 'Pagpalain ka nawa ng Banal na Ina ng tapang.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-003', 'bn', 'দেবীর আশীর্বাদ', 'দেবী মা আপনাকে সাহস দিয়ে আশীর্বাদ করুন।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-003', 'ar', 'بركات الإلهة', 'لتباركك الأم الإلهية بالشجاعة.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('navratri-003', 'background', null, '/cards/navratri-003.webp', 1080, 1080, 'webp', 'final', 'Canva AI (Magic Media)', 'imported 2026-12-05')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('navratri-004', 'navratri', '{"theme":"sunrise","palette":["#FFB36B","#FFDCA8","#FF7E5F"],"seed":3793201}'::jsonb, '{"font":"gowun","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"top","panel":true}'::jsonb, false, null, 'navratri')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('navratri-004', 'ko', '기쁨의 아홉 날', '정성과 행복이 가득한 아흐레 보내세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-004', 'en', 'Nine Days of Joy', 'Wishing you nine days of devotion and happiness.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-004', 'ja', '喜びの九日間', '祈りと幸せにあふれた九日間をお過ごしください。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-004', 'zh', '欢乐的九天', '祝您度过充满虔诚与幸福的九天。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-004', 'es', 'Nueve días de alegría', 'Te deseo nueve días de devoción y felicidad.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-004', 'vi', 'Chín ngày vui', 'Chúc bạn chín ngày tràn đầy lòng thành và hạnh phúc.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-004', 'pt', 'Nove dias de alegria', 'Desejo nove dias de devoção e felicidade.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-004', 'id', 'Sembilan Hari Bahagia', 'Selamat menikmati sembilan hari penuh bakti dan kebahagiaan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-004', 'fr', 'Neuf jours de joie', 'Je vous souhaite neuf jours de dévotion et de bonheur.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-004', 'th', 'เก้าวันแห่งความสุข', 'ขอให้มีเก้าวันที่เปี่ยมด้วยศรัทธาและความสุข')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-004', 'hi', 'खुशियों के नौ दिन', 'आपको भक्ति और खुशियों भरे नौ दिन मुबारक।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-004', 'tw', '歡樂的九天', '祝您度過充滿虔誠與幸福的九天。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-004', 'de', 'Neun Tage voller Freude', 'Ich wünsche dir neun Tage voller Hingabe und Glück.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-004', 'it', 'Nove giorni di gioia', 'Ti auguro nove giorni di devozione e felicità.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-004', 'ru', 'Девять дней радости', 'Желаю вам девять дней преданности и счастья.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-004', 'tr', 'Dokuz gün sevinç', 'Sana dokuz gün bağlılık ve mutluluk diliyorum.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-004', 'ms', 'Sembilan hari kegembiraan', 'Mendoakan sembilan hari pengabdian dan kebahagiaan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-004', 'fil', 'Siyam na araw ng saya', 'Nais ko ang siyam na araw ng debosyon at kaligayahan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-004', 'bn', 'নয় দিনের আনন্দ', 'আপনাকে নয় দিনের ভক্তি ও সুখ কামনা করি।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-004', 'ar', 'تسعة أيام من الفرح', 'أتمنى لك تسعة أيام من التفاني والسعادة.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('navratri-004', 'background', null, '/cards/navratri-004.webp', 1080, 1080, 'webp', 'final', 'Canva AI (Magic Media)', 'imported 2026-12-05')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('navratri-005', 'navratri', '{"theme":"golden","palette":["#FFF6DC","#F2C14E","#B8860B"],"seed":3801120}'::jsonb, '{"font":"jua","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"bottom","panel":true}'::jsonb, false, null, 'navratri')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('navratri-005', 'ko', '행복한 두세라', '언제나 선이 악을 이기길 바랍니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-005', 'en', 'Happy Dussehra', 'May good always triumph over evil.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-005', 'ja', 'ハッピー・ダシャラー', 'いつも善が悪に勝ちますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-005', 'zh', '十胜节快乐', '愿善良永远战胜邪恶。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-005', 'es', 'Feliz Dussehra', 'Que el bien siempre triunfe sobre el mal.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-005', 'vi', 'Chúc mừng lễ Dussehra', 'Mong điều thiện luôn chiến thắng điều ác.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-005', 'pt', 'Feliz Dussehra', 'Que o bem sempre vença o mal.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-005', 'id', 'Selamat Dussehra', 'Semoga kebaikan selalu menang atas kejahatan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-005', 'fr', 'Joyeux Dussehra', 'Que le bien triomphe toujours du mal.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-005', 'th', 'สุขสันต์วันดุสเสห์รา', 'ขอให้ความดีชนะความชั่วเสมอ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-005', 'hi', 'दशहरे की शुभकामनाएँ', 'सदा बुराई पर अच्छाई की जीत हो।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-005', 'tw', '十勝節快樂', '願善良永遠戰勝邪惡。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-005', 'de', 'Frohes Dussehra', 'Das Gute soll stets über das Böse siegen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-005', 'it', 'Buon Dussehra', 'Che il bene trionfi sempre sul male.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-005', 'ru', 'Счастливой Дуссехры', 'Пусть добро всегда побеждает зло.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-005', 'tr', 'Mutlu Dussehra', 'İyilik her zaman kötülüğe galip gelsin.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-005', 'ms', 'Selamat Dussehra', 'Semoga kebaikan sentiasa menewaskan kejahatan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-005', 'fil', 'Maligayang Dussehra', 'Nawa''y laging manaig ang mabuti laban sa masama.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-005', 'bn', 'শুভ দশেরা', 'ভালো সবসময় মন্দের ওপর জয়ী হোক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-005', 'ar', 'دوسهرا سعيد', 'ليتغلب الخير دائمًا على الشر.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('navratri-005', 'background', null, '/cards/navratri-005.webp', 1080, 1080, 'webp', 'final', 'Canva AI (Magic Media)', 'imported 2026-12-05')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('navratri-006', 'navratri', '{"theme":"night","palette":["#1B1035","#3E2A78","#FFD27A"],"seed":3809039}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#FFFFFF","position":"center","panel":true}'::jsonb, false, null, 'navratri')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('navratri-006', 'ko', '진실의 승리', '진실과 선함이 당신의 길을 밝혀 주길 바랍니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-006', 'en', 'Victory of Truth', 'May truth and goodness light your way.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-006', 'ja', '真実の勝利', '真実と善があなたの道を照らしますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-006', 'zh', '真理的胜利', '愿真理与善良照亮您的道路。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-006', 'es', 'La victoria de la verdad', 'Que la verdad y la bondad iluminen tu camino.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-006', 'vi', 'Chiến thắng của sự thật', 'Mong sự thật và lòng tốt soi sáng con đường bạn đi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-006', 'pt', 'A vitória da verdade', 'Que a verdade e a bondade iluminem seu caminho.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-006', 'id', 'Kemenangan Kebenaran', 'Semoga kebenaran dan kebaikan menerangi jalanmu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-006', 'fr', 'La victoire de la vérité', 'Que la vérité et la bonté éclairent votre chemin.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-006', 'th', 'ชัยชนะแห่งความจริง', 'ขอให้ความจริงและความดีส่องทางให้คุณ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-006', 'hi', 'सत्य की विजय', 'सत्य और अच्छाई आपकी राह रोशन करें।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-006', 'tw', '真理的勝利', '願真理與善良照亮您的道路。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-006', 'de', 'Sieg der Wahrheit', 'Wahrheit und Güte sollen deinen Weg erhellen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-006', 'it', 'Vittoria della verità', 'Che verità e bontà illuminino il tuo cammino.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-006', 'ru', 'Победа истины', 'Пусть истина и добро освещают ваш путь.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-006', 'tr', 'Gerçeğin zaferi', 'Gerçek ve iyilik yolunu aydınlatsın.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-006', 'ms', 'Kemenangan kebenaran', 'Semoga kebenaran dan kebaikan menerangi jalan anda.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-006', 'fil', 'Tagumpay ng katotohanan', 'Nawa''y liwanagan ng katotohanan at kabutihan ang landas mo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-006', 'bn', 'সত্যের জয়', 'সত্য ও সততা আপনার পথ আলোকিত করুক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-006', 'ar', 'انتصار الحق', 'ليضيء الحق والخير طريقك.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('navratri-006', 'background', null, '/cards/navratri-006.webp', 1080, 1080, 'webp', 'final', 'Canva AI (Magic Media)', 'imported 2026-12-05')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('navratri-007', 'navratri', '{"theme":"flowers","palette":["#FFE4EC","#F7A8C0","#E85D8A"],"seed":3816958}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"top","panel":true}'::jsonb, false, null, 'navratri')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('navratri-007', 'ko', '축복의 비자야다샤미', '하시는 모든 일이 잘되길 바랍니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-007', 'en', 'Shubh Vijayadashami', 'Wishing you success in everything you do.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-007', 'ja', '祝福のヴィジャヤダシャミー', 'なさることすべてがうまくいきますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-007', 'zh', '吉祥胜利节', '祝您万事顺利。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-007', 'es', 'Bendito Vijayadashami', 'Te deseo éxito en todo lo que hagas.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-007', 'vi', 'Vijayadashami an lành', 'Chúc bạn thành công trong mọi việc.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-007', 'pt', 'Abençoado Vijayadashami', 'Desejo sucesso em tudo o que você fizer.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-007', 'id', 'Vijayadashami Penuh Berkah', 'Semoga sukses dalam segala hal yang kamu lakukan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-007', 'fr', 'Heureux Vijayadashami', 'Je vous souhaite de réussir dans tout ce que vous entreprenez.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-007', 'th', 'วิชัยทศมีอันเป็นมงคล', 'ขอให้ประสบความสำเร็จในทุกสิ่งที่ทำ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-007', 'hi', 'शुभ विजयादशमी', 'आपको हर काम में सफलता मिले।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-007', 'tw', '吉祥勝利節', '祝您萬事順利。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-007', 'de', 'Shubh Vijayadashami', 'Ich wünsche dir Erfolg in allem, was du tust.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-007', 'it', 'Shubh Vijayadashami', 'Ti auguro successo in tutto ciò che fai.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-007', 'ru', 'Шубх Виджаядашами', 'Желаю успеха во всём, что вы делаете.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-007', 'tr', 'Shubh Vijayadashami', 'Yaptığın her şeyde başarılar diliyorum.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-007', 'ms', 'Shubh Vijayadashami', 'Mendoakan kejayaan dalam segala yang anda lakukan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-007', 'fil', 'Shubh Vijayadashami', 'Nais ko ang tagumpay mo sa lahat ng gagawin mo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-007', 'bn', 'শুভ বিজয়াদশমী', 'আপনি যা করবেন তাতেই সাফল্য কামনা করি।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-007', 'ar', 'شوب فيجايا داشامي', 'أتمنى لك النجاح في كل ما تفعله.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('navratri-007', 'background', null, '/cards/navratri-007.webp', 1080, 1080, 'webp', 'final', 'Canva AI (Magic Media)', 'imported 2026-12-05')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('navratri-008', 'navratri', '{"theme":"sunrise","palette":["#F9D976","#F39F86","#E9A23B"],"seed":3824877}'::jsonb, '{"font":"noto-sans","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"bottom","panel":true}'::jsonb, false, null, 'navratri')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('navratri-008', 'ko', '나브라트리의 색깔', '날마다 축제의 색깔로 빛나길 바랍니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-008', 'en', 'Colors of Navratri', 'May every day shine with festive colors.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-008', 'ja', 'ナヴラートリの色', '毎日がお祭りの色で輝きますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-008', 'zh', '九夜节的色彩', '愿每一天都闪耀着节日的色彩。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-008', 'es', 'Colores de Navratri', 'Que cada día brille con colores festivos.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-008', 'vi', 'Sắc màu Navratri', 'Mong mỗi ngày đều rực rỡ sắc màu lễ hội.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-008', 'pt', 'Cores de Navratri', 'Que cada dia brilhe com cores festivas.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-008', 'id', 'Warna Navratri', 'Semoga setiap hari bersinar dengan warna meriah.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-008', 'fr', 'Les couleurs de Navratri', 'Que chaque jour brille de couleurs festives.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-008', 'th', 'สีสันแห่งนวราตรี', 'ขอให้ทุกวันสดใสด้วยสีสันแห่งเทศกาล')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-008', 'hi', 'नवरात्रि के रंग', 'हर दिन त्योहार के रंगों से चमके।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-008', 'tw', '九夜節的色彩', '願每一天都閃耀著節日的色彩。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-008', 'de', 'Farben des Navratri', 'Jeder Tag soll in Festtagsfarben leuchten.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-008', 'it', 'Colori del Navratri', 'Che ogni giorno brilli di colori festosi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-008', 'ru', 'Краски Навратри', 'Пусть каждый день сияет праздничными красками.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-008', 'tr', 'Navratri renkleri', 'Her gün bayram renkleriyle parlasın.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-008', 'ms', 'Warna Navratri', 'Semoga setiap hari bersinar dengan warna perayaan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-008', 'fil', 'Mga kulay ng Navratri', 'Nawa''y magningning ang bawat araw sa mga kulay ng pista.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-008', 'bn', 'নবরাত্রির রঙ', 'প্রতিটি দিন উৎসবের রঙে ঝলমল করুক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-008', 'ar', 'ألوان نافراتري', 'لتتلألأ كل أيامك بألوان المهرجان.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('navratri-008', 'background', null, '/cards/navratri-008.webp', 1080, 1080, 'webp', 'final', 'Canva AI (Magic Media)', 'imported 2026-12-05')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('navratri-009', 'navratri', '{"theme":"golden","palette":["#FFF6DC","#F2C14E","#B8860B"],"seed":3832796}'::jsonb, '{"font":"gowun","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'navratri')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('navratri-009', 'ko', '힘과 용기', '모든 어려움을 이겨 내시길 바랍니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-009', 'en', 'Strength and Courage', 'May you overcome every difficulty.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-009', 'ja', '力と勇気', 'どんな困難も乗り越えられますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-009', 'zh', '力量与勇气', '愿您克服一切困难。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-009', 'es', 'Fuerza y valor', 'Que superes cada dificultad.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-009', 'vi', 'Sức mạnh và can đảm', 'Mong bạn vượt qua mọi khó khăn.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-009', 'pt', 'Força e coragem', 'Que você supere todas as dificuldades.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-009', 'id', 'Kekuatan dan Keberanian', 'Semoga kamu mampu melewati setiap kesulitan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-009', 'fr', 'Force et courage', 'Puissiez-vous surmonter toutes les difficultés.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-009', 'th', 'พลังและความกล้าหาญ', 'ขอให้ผ่านพ้นทุกอุปสรรคไปได้')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-009', 'hi', 'शक्ति और साहस', 'आप हर कठिनाई पर विजय पाएँ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-009', 'tw', '力量與勇氣', '願您克服一切困難。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-009', 'de', 'Kraft und Mut', 'Du sollst jede Schwierigkeit überwinden.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-009', 'it', 'Forza e coraggio', 'Che tu possa superare ogni difficoltà.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-009', 'ru', 'Сила и отвага', 'Пусть вы преодолеете любые трудности.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-009', 'tr', 'Güç ve cesaret', 'Her zorluğun üstesinden gel.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-009', 'ms', 'Kekuatan dan keberanian', 'Semoga anda mengatasi setiap kesukaran.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-009', 'fil', 'Lakas at tapang', 'Nawa''y malampasan mo ang bawat paghihirap.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-009', 'bn', 'শক্তি ও সাহস', 'আপনি প্রতিটি কঠিনতা জয় করুন।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-009', 'ar', 'القوة والشجاعة', 'لتتغلب على كل صعوبة.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('navratri-009', 'background', null, '/cards/navratri-009.webp', 1080, 1080, 'webp', 'final', 'Canva AI (Magic Media)', 'imported 2026-12-05')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('navratri-010', 'navratri', '{"theme":"night","palette":["#1B1035","#3E2A78","#FFD27A"],"seed":3840715}'::jsonb, '{"font":"jua","titleSize":84,"bodySize":50,"color":"#FFFFFF","position":"top","panel":true}'::jsonb, false, null, 'navratri')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('navratri-010', 'ko', '축제의 인사', '가족 모두에게 따뜻한 나브라트리·두세라 인사를 전합니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-010', 'en', 'Festive Wishes', 'Warm Navratri and Dussehra wishes to your family.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-010', 'ja', 'お祭りのご挨拶', 'ご家族に温かいナヴラートリとダシャラーのご挨拶を。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-010', 'zh', '节日的祝福', '向您全家致以温暖的九夜节和十胜节祝福。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-010', 'es', 'Deseos festivos', 'Cálidos deseos de Navratri y Dussehra para tu familia.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-010', 'vi', 'Lời chúc lễ hội', 'Gửi lời chúc Navratri và Dussehra ấm áp đến gia đình bạn.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-010', 'pt', 'Votos festivos', 'Calorosos votos de Navratri e Dussehra para sua família.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-010', 'id', 'Ucapan Hari Raya', 'Salam hangat Navratri dan Dussehra untuk keluargamu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-010', 'fr', 'Vœux de fête', 'Chaleureux vœux de Navratri et de Dussehra à votre famille.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-010', 'th', 'คำอวยพรเทศกาล', 'ส่งคำอวยพรนวราตรีและดุสเสห์ราอันอบอุ่นถึงครอบครัวของคุณ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-010', 'hi', 'त्योहार की बधाई', 'आपके परिवार को नवरात्रि और दशहरे की हार्दिक बधाई।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-010', 'tw', '節日的祝福', '向您全家致以溫暖的九夜節和十勝節祝福。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-010', 'de', 'Festtagswünsche', 'Herzliche Navratri- und Dussehra-Wünsche an deine Familie.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-010', 'it', 'Auguri di festa', 'Calorosi auguri di Navratri e Dussehra alla tua famiglia.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-010', 'ru', 'Праздничные пожелания', 'Тёплые пожелания к Навратри и Дуссехре вашей семье.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-010', 'tr', 'Bayram dilekleri', 'Ailene sıcak Navratri ve Dussehra dilekleri.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-010', 'ms', 'Ucapan perayaan', 'Ucapan Navratri dan Dussehra yang hangat kepada keluarga anda.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-010', 'fil', 'Mga hiling sa pista', 'Mainit na hiling sa Navratri at Dussehra para sa pamilya mo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-010', 'bn', 'উৎসবের শুভেচ্ছা', 'আপনার পরিবারকে উষ্ণ নবরাত্রি ও দশেরার শুভেচ্ছা।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('navratri-010', 'ar', 'تمنيات المهرجان', 'أطيب تمنيات نافراتري ودوسهرا لعائلتك.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('navratri-010', 'background', null, '/cards/navratri-010.webp', 1080, 1080, 'webp', 'final', 'Canva AI (Magic Media)', 'imported 2026-12-05')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('eid-001', 'eid', '{"theme":"night","palette":["#0F1E3D","#24407A","#F7E27E"],"seed":3848634}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#FFFFFF","position":"center","panel":true}'::jsonb, true, null, 'eid')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('eid-001', 'ko', '이드 무바라크', '이드를 맞아 평화와 기쁨, 축복이 함께하길 바랍니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-001', 'en', 'Eid Mubarak', 'Wishing you peace, joy and blessings this Eid.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-001', 'ja', 'イード・ムバラク', 'イードに、平和と喜びと祝福がありますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-001', 'zh', '开斋节吉庆', '在开斋节，祝您平安、喜乐、蒙福。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-001', 'es', 'Eid Mubarak', 'Te deseo paz, alegría y bendiciones en este Eid.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-001', 'vi', 'Eid Mubarak', 'Chúc bạn bình an, niềm vui và phúc lành trong dịp Eid.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-001', 'pt', 'Eid Mubarak', 'Desejo paz, alegria e bênçãos neste Eid.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-001', 'id', 'Selamat Hari Raya Idulfitri', 'Semoga damai, sukacita, dan berkah menyertaimu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-001', 'fr', 'Aïd Moubarak', 'Je vous souhaite paix, joie et bénédictions pour l''Aïd.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-001', 'th', 'อีดมุบาร็อก', 'ขอให้มีสันติสุข ความสุข และพรอันประเสริฐในวันอีด')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-001', 'hi', 'ईद मुबारक', 'इस ईद पर आपको अमन, खुशी और बरकत मिले।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-001', 'tw', '開齋節吉慶', '在開齋節，祝您平安、喜樂、蒙福。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-001', 'de', 'Eid Mubarak', 'Ich wünsche dir Frieden, Freude und Segen zu diesem Eid.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-001', 'it', 'Eid Mubarak', 'Ti auguro pace, gioia e benedizioni in questo Eid.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-001', 'ru', 'Ид Мубарак', 'Желаю вам мира, радости и благословений в этот Ид.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-001', 'tr', 'Bayramın mübarek olsun', 'Bu bayramda sana huzur, sevinç ve bereket diliyorum.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-001', 'ms', 'Selamat Hari Raya', 'Mendoakan keamanan, kegembiraan dan keberkatan pada hari raya ini.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-001', 'fil', 'Eid Mubarak', 'Nais ko ang kapayapaan, saya, at pagpapala mo ngayong Eid.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-001', 'bn', 'ঈদ মোবারক', 'এই ঈদে আপনার জন্য শান্তি, আনন্দ ও বরকত কামনা করি।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-001', 'ar', 'عيد مبارك', 'أتمنى لك السلام والفرح والبركات في هذا العيد.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('eid-001', 'background', null, '/cards/eid-001.webp', 1080, 1080, 'webp', 'final', 'Canva AI (Magic Media)', 'imported 2026-12-05')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('eid-002', 'eid', '{"theme":"golden","palette":["#2B2116","#E9A23B","#FFD27A"],"seed":3856553}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#FFFFFF","position":"top","panel":true}'::jsonb, true, null, 'eid')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('eid-002', 'ko', '축복의 이드', '이번 이드가 집 안에 행복을 가져다주길 바랍니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-002', 'en', 'A Blessed Eid', 'May this Eid bring happiness to your home.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-002', 'ja', '祝福のイード', 'このイードが、お家に幸せを運びますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-002', 'zh', '蒙福的开斋节', '愿这个开斋节为您的家带来幸福。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-002', 'es', 'Un Eid bendito', 'Que este Eid traiga felicidad a tu hogar.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-002', 'vi', 'Eid an lành', 'Mong lễ Eid này mang hạnh phúc đến ngôi nhà bạn.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-002', 'pt', 'Um Eid abençoado', 'Que este Eid traga felicidade ao seu lar.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-002', 'id', 'Idulfitri Penuh Berkah', 'Semoga Idulfitri ini membawa kebahagiaan ke rumahmu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-002', 'fr', 'Un Aïd béni', 'Que cet Aïd apporte le bonheur dans votre foyer.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-002', 'th', 'อีดอันเป็นสิริมงคล', 'ขอให้วันอีดนี้นำความสุขมาสู่บ้านของคุณ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-002', 'hi', 'मुबारक ईद', 'यह ईद आपके घर में खुशियाँ लाए।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-002', 'tw', '蒙福的開齋節', '願這個開齋節為您的家帶來幸福。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-002', 'de', 'Ein gesegnetes Eid', 'Dieses Eid soll deinem Zuhause Glück bringen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-002', 'it', 'Un Eid benedetto', 'Che questo Eid porti felicità alla tua casa.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-002', 'ru', 'Благословенный Ид', 'Пусть этот Ид принесёт счастье в ваш дом.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-002', 'tr', 'Bereketli bir bayram', 'Bu bayram evine mutluluk getirsin.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-002', 'ms', 'Hari raya yang diberkati', 'Semoga hari raya ini membawa kebahagiaan ke rumah anda.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-002', 'fil', 'Isang pinagpalang Eid', 'Nawa''y magdala ng kaligayahan sa bahay mo ang Eid na ito.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-002', 'bn', 'একটি বরকতময় ঈদ', 'এই ঈদ আপনার ঘরে সুখ বয়ে আনুক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-002', 'ar', 'عيد مبارك', 'ليجلب هذا العيد السعادة إلى بيتك.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('eid-002', 'background', null, '/cards/eid-002.webp', 1080, 1080, 'webp', 'final', 'Canva AI (Magic Media)', 'imported 2026-12-05')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('eid-003', 'eid', '{"theme":"night","palette":["#0F1E3D","#24407A","#F7E27E"],"seed":3864472}'::jsonb, '{"font":"noto-sans","titleSize":84,"bodySize":50,"color":"#FFFFFF","position":"bottom","panel":true}'::jsonb, false, null, 'eid')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('eid-003', 'ko', '초승달', '초승달이 떠오르듯 마음에 평화가 가득하길 바랍니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-003', 'en', 'The Crescent Moon', 'As the new moon rises, may your heart be filled with peace.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-003', 'ja', '三日月', '新しい月がのぼるように、心が平和で満たされますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-003', 'zh', '新月', '当新月升起，愿您的心充满平安。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-003', 'es', 'La luna creciente', 'Al salir la luna nueva, que tu corazón se llene de paz.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-003', 'vi', 'Trăng lưỡi liềm', 'Khi trăng non mọc lên, mong lòng bạn tràn đầy bình an.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-003', 'pt', 'A lua crescente', 'Quando a lua nova surgir, que seu coração se encha de paz.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-003', 'id', 'Bulan Sabit', 'Saat bulan sabit terbit, semoga hatimu dipenuhi kedamaian.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-003', 'fr', 'Le croissant de lune', 'Quand se lève la nouvelle lune, que votre cœur s''emplisse de paix.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-003', 'th', 'จันทร์เสี้ยว', 'เมื่อจันทร์เสี้ยวขึ้น ขอให้ใจของคุณเปี่ยมด้วยสันติสุข')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-003', 'hi', 'ईद का चाँद', 'जैसे नया चाँद निकले, वैसे आपका दिल सुकून से भर जाए।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-003', 'tw', '新月', '當新月升起，願您的心充滿平安。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-003', 'de', 'Die Mondsichel', 'Wenn der Neumond aufgeht, soll dein Herz von Frieden erfüllt sein.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-003', 'it', 'La mezzaluna', 'Mentre sorge la luna nuova, che il tuo cuore sia colmo di pace.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-003', 'ru', 'Полумесяц', 'Пусть, когда восходит новая луна, ваше сердце наполнится покоем.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-003', 'tr', 'Hilal', 'Yeni ay doğarken kalbin huzurla dolsun.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-003', 'ms', 'Bulan sabit', 'Apabila bulan baharu muncul, semoga hati anda dipenuhi kedamaian.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-003', 'fil', 'Ang gasuklay na buwan', 'Sa pagsikat ng bagong buwan, nawa''y mapuno ng kapayapaan ang puso mo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-003', 'bn', 'অর্ধচন্দ্র', 'নতুন চাঁদ ওঠার সঙ্গে সঙ্গে আপনার হৃদয় শান্তিতে ভরে উঠুক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-003', 'ar', 'الهلال', 'مع بزوغ الهلال، ليمتلئ قلبك بالسلام.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('eid-003', 'background', null, '/cards/eid-003.webp', 1080, 1080, 'webp', 'final', 'Canva AI (Magic Media)', 'imported 2026-12-05')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('eid-004', 'eid', '{"theme":"simple","palette":["#FFF8F0","#D8B48A","#8B5E3C"],"seed":3872391}'::jsonb, '{"font":"gowun","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'eid')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('eid-004', 'ko', '가족과 함께하는 이드', '사랑하는 사람들과 따뜻한 이드 보내세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-004', 'en', 'Eid with Family', 'Have a warm Eid with your loved ones.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-004', 'ja', '家族と過ごすイード', '大切な人たちと温かいイードをお過ごしください。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-004', 'zh', '与家人共度开斋节', '愿您与心爱的人共度温馨的开斋节。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-004', 'es', 'Eid en familia', 'Disfruta de un cálido Eid con tus seres queridos.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-004', 'vi', 'Eid bên gia đình', 'Chúc bạn một mùa Eid ấm áp bên người thân yêu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-004', 'pt', 'Eid em família', 'Tenha um Eid caloroso com quem você ama.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-004', 'id', 'Lebaran Bersama Keluarga', 'Selamat merayakan Lebaran yang hangat bersama orang tercinta.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-004', 'fr', 'L''Aïd en famille', 'Passez un Aïd chaleureux avec ceux que vous aimez.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-004', 'th', 'อีดกับครอบครัว', 'ขอให้มีวันอีดที่อบอุ่นกับคนที่คุณรัก')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-004', 'hi', 'परिवार के साथ ईद', 'अपनों के साथ प्यार भरी ईद मनाएँ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-004', 'tw', '與家人共度開齋節', '願您與心愛的人共度溫馨的開齋節。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-004', 'de', 'Eid mit der Familie', 'Hab ein warmes Eid mit deinen Liebsten.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-004', 'it', 'Eid in famiglia', 'Passa un caldo Eid con i tuoi cari.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-004', 'ru', 'Ид с семьёй', 'Проведите тёплый Ид с близкими.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-004', 'tr', 'Ailenle bayram', 'Sevdiklerinle sıcak bir bayram geçir.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-004', 'ms', 'Hari raya bersama keluarga', 'Selamat menyambut hari raya yang hangat bersama orang tersayang.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-004', 'fil', 'Eid kasama ang pamilya', 'Magkaroon ng mainit na Eid kasama ang mga mahal mo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-004', 'bn', 'পরিবারের সঙ্গে ঈদ', 'প্রিয়জনদের সঙ্গে উষ্ণ একটি ঈদ কাটান।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-004', 'ar', 'العيد مع العائلة', 'قضِ عيدًا دافئًا مع أحبائك.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('eid-004', 'background', null, '/cards/eid-004.webp', 1080, 1080, 'webp', 'final', 'Canva AI (Magic Media)', 'imported 2026-12-05')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('eid-005', 'eid', '{"theme":"night","palette":["#0F1E3D","#24407A","#F7E27E"],"seed":3880310}'::jsonb, '{"font":"jua","titleSize":84,"bodySize":50,"color":"#FFFFFF","position":"top","panel":true}'::jsonb, false, null, 'eid')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('eid-005', 'ko', '달콤한 이드', '달콤한 과자와 진심 어린 인사를 보냅니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-005', 'en', 'A Sweet Eid', 'Sharing sweets and heartfelt wishes with you.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-005', 'ja', '甘いイード', '甘いお菓子と心からの願いをお届けします。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-005', 'zh', '甜蜜的开斋节', '送上甜点和衷心的祝福。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-005', 'es', 'Un Eid dulce', 'Te envío dulces y mis deseos más sinceros.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-005', 'vi', 'Eid ngọt ngào', 'Gửi bạn món ngọt và lời chúc chân thành.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-005', 'pt', 'Um Eid doce', 'Envio doces e votos sinceros para você.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-005', 'id', 'Lebaran yang Manis', 'Mengirim kue Lebaran dan ucapan tulus untukmu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-005', 'fr', 'Un doux Aïd', 'Je vous envoie des douceurs et mes vœux sincères.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-005', 'th', 'อีดแสนหวาน', 'ส่งขนมหวานและคำอวยพรจากใจมาให้คุณ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-005', 'hi', 'मीठी ईद', 'सेवइयों की मिठास के साथ दिल से मुबारकबाद।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-005', 'tw', '甜蜜的開齋節', '送上甜點和衷心的祝福。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-005', 'de', 'Ein süßes Eid', 'Ich teile Süßigkeiten und herzliche Wünsche mit dir.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-005', 'it', 'Un dolce Eid', 'Condivido dolci e sinceri auguri con te.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-005', 'ru', 'Сладкий Ид', 'Делюсь сладостями и сердечными пожеланиями.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-005', 'tr', 'Tatlı bir bayram', 'Seninle tatlılar ve içten dilekler paylaşıyorum.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-005', 'ms', 'Hari raya yang manis', 'Berkongsi manisan dan ucapan yang tulus dengan anda.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-005', 'fil', 'Isang matamis na Eid', 'Ibinabahagi ang matatamis at taos-pusong hiling sa iyo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-005', 'bn', 'মিষ্টি একটি ঈদ', 'আপনার সঙ্গে মিষ্টি আর আন্তরিক শুভেচ্ছা ভাগ করছি।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-005', 'ar', 'عيد حلو', 'أشارككم الحلوى وأطيب التمنيات من القلب.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('eid-005', 'background', null, '/cards/eid-005.webp', 1080, 1080, 'webp', 'final', 'Canva AI (Magic Media)', 'imported 2026-12-05')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('eid-006', 'eid', '{"theme":"golden","palette":["#2B2116","#E9A23B","#FFD27A"],"seed":3888229}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#FFFFFF","position":"bottom","panel":true}'::jsonb, false, null, 'eid')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('eid-006', 'ko', '이드의 축복', '당신의 기도가 이루어지길 바랍니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-006', 'en', 'Blessings of Eid', 'May your prayers be answered.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-006', 'ja', 'イードの祝福', 'あなたの祈りが届きますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-006', 'zh', '开斋节的祝福', '愿您的祈祷得到回应。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-006', 'es', 'Bendiciones de Eid', 'Que tus oraciones sean escuchadas.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-006', 'vi', 'Phúc lành ngày Eid', 'Mong những lời cầu nguyện của bạn thành hiện thực.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-006', 'pt', 'Bênçãos do Eid', 'Que suas orações sejam atendidas.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-006', 'id', 'Berkah Idulfitri', 'Semoga doa-doamu dikabulkan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-006', 'fr', 'Bénédictions de l''Aïd', 'Que vos prières soient exaucées.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-006', 'th', 'พรแห่งวันอีด', 'ขอให้คำอธิษฐานของคุณเป็นจริง')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-006', 'hi', 'ईद की बरकतें', 'आपकी हर दुआ क़बूल हो।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-006', 'tw', '開齋節的祝福', '願您的祈禱得到回應。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-006', 'de', 'Segen des Eid', 'Deine Gebete sollen erhört werden.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-006', 'it', 'Benedizioni dell’Eid', 'Che le tue preghiere vengano esaudite.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-006', 'ru', 'Благословения Ид', 'Пусть ваши молитвы будут услышаны.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-006', 'tr', 'Bayramın bereketi', 'Dualarınız kabul olsun.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-006', 'ms', 'Keberkatan hari raya', 'Semoga doa anda dimakbulkan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-006', 'fil', 'Mga pagpapala ng Eid', 'Nawa''y dinggin ang mga panalangin mo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-006', 'bn', 'ঈদের বরকত', 'আপনার দোয়া কবুল হোক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-006', 'ar', 'بركات العيد', 'لتُستجاب أدعيتك.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('eid-006', 'background', null, '/cards/eid-006.webp', 1080, 1080, 'webp', 'final', 'Canva AI (Magic Media)', 'imported 2026-12-05')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('eid-007', 'eid', '{"theme":"night","palette":["#0F1E3D","#24407A","#F7E27E"],"seed":3896148}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#FFFFFF","position":"center","panel":true}'::jsonb, false, null, 'eid')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('eid-007', 'ko', '평화와 친절', '평화와 친절이 매일을 채우길 바랍니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-007', 'en', 'Peace and Kindness', 'May peace and kindness fill your days.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-007', 'ja', '平和とやさしさ', '平和とやさしさが毎日を満たしますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-007', 'zh', '平安与善良', '愿平安与善良充满您的每一天。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-007', 'es', 'Paz y bondad', 'Que la paz y la bondad llenen tus días.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-007', 'vi', 'Bình an và tử tế', 'Mong bình an và lòng tốt lấp đầy mỗi ngày của bạn.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-007', 'pt', 'Paz e bondade', 'Que a paz e a bondade encham seus dias.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-007', 'id', 'Damai dan Kebaikan', 'Semoga damai dan kebaikan mengisi hari-harimu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-007', 'fr', 'Paix et bienveillance', 'Que la paix et la bienveillance remplissent vos journées.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-007', 'th', 'สันติและความเมตตา', 'ขอให้สันติและความเมตตาเติมเต็มทุกวันของคุณ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-007', 'hi', 'अमन और नेकी', 'आपके दिन अमन और नेकी से भरे रहें।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-007', 'tw', '平安與善良', '願平安與善良充滿您的每一天。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-007', 'de', 'Frieden und Güte', 'Frieden und Güte sollen deine Tage erfüllen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-007', 'it', 'Pace e gentilezza', 'Che pace e gentilezza riempiano i tuoi giorni.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-007', 'ru', 'Мир и доброта', 'Пусть мир и доброта наполнят ваши дни.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-007', 'tr', 'Barış ve nezaket', 'Barış ve nezaket günlerini doldursun.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-007', 'ms', 'Keamanan dan kebaikan', 'Semoga keamanan dan kebaikan memenuhi hari-hari anda.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-007', 'fil', 'Kapayapaan at kabaitan', 'Nawa''y punuin ng kapayapaan at kabaitan ang mga araw mo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-007', 'bn', 'শান্তি ও সদয়তা', 'শান্তি ও সদয়তা আপনার দিনগুলো ভরে তুলুক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-007', 'ar', 'سلام ولطف', 'ليملأ السلام واللطف أيامك.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('eid-007', 'background', null, '/cards/eid-007.webp', 1080, 1080, 'webp', 'final', 'Canva AI (Magic Media)', 'imported 2026-12-05')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('eid-008', 'eid', '{"theme":"simple","palette":["#FFF8F0","#D8B48A","#8B5E3C"],"seed":3904067}'::jsonb, '{"font":"noto-sans","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"top","panel":true}'::jsonb, false, null, 'eid')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('eid-008', 'ko', '행복한 이드 알피트르', '라마단의 끝을 기쁨으로 축하합니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-008', 'en', 'Happy Eid al-Fitr', 'Celebrating the end of Ramadan with joy.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-008', 'ja', 'イード・アル＝フィトルおめでとう', 'ラマダンの終わりを喜びとともにお祝いします。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-008', 'zh', '开斋节快乐', '满怀喜悦，庆祝斋月圆满结束。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-008', 'es', 'Feliz Eid al-Fitr', 'Celebrando con alegría el final del Ramadán.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-008', 'vi', 'Chúc mừng Eid al-Fitr', 'Vui mừng chào đón ngày kết thúc tháng Ramadan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-008', 'pt', 'Feliz Eid al-Fitr', 'Celebrando com alegria o fim do Ramadã.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-008', 'id', 'Selamat Idulfitri', 'Merayakan akhir Ramadan dengan penuh sukacita.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-008', 'fr', 'Joyeux Aïd el-Fitr', 'Célébrons avec joie la fin du Ramadan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-008', 'th', 'สุขสันต์วันอีดิลฟิฏริ', 'ร่วมฉลองการสิ้นสุดเดือนรอมฎอนด้วยความยินดี')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-008', 'hi', 'ईद-उल-फ़ितर मुबारक', 'खुशी के साथ रमज़ान के पूरे होने का जश्न।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-008', 'tw', '開齋節快樂', '滿懷喜悅，慶祝齋月圓滿結束。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-008', 'de', 'Frohes Eid al-Fitr', 'Ich feiere das Ende des Ramadan mit Freude.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-008', 'it', 'Buon Eid al-Fitr', 'Festeggio con gioia la fine del Ramadan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-008', 'ru', 'Счастливого Ид аль-Фитр', 'С радостью отмечаю окончание Рамадана.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-008', 'tr', 'Ramazan Bayramı kutlu olsun', 'Ramazan’ın bitişini sevinçle kutluyorum.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-008', 'ms', 'Selamat Hari Raya Aidilfitri', 'Meraikan berakhirnya Ramadan dengan gembira.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-008', 'fil', 'Maligayang Eid al-Fitr', 'Ipinagdiriwang nang may saya ang pagtatapos ng Ramadan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-008', 'bn', 'শুভ ঈদুল ফিতর', 'রমজানের সমাপ্তি আনন্দে উদযাপন করছি।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-008', 'ar', 'عيد فطر سعيد', 'نحتفل بانتهاء رمضان بالفرح.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('eid-008', 'background', null, '/cards/eid-008.webp', 1080, 1080, 'webp', 'final', 'Canva AI (Magic Media)', 'imported 2026-12-05')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('eid-009', 'eid', '{"theme":"night","palette":["#0F1E3D","#24407A","#F7E27E"],"seed":3911986}'::jsonb, '{"font":"gowun","titleSize":84,"bodySize":50,"color":"#FFFFFF","position":"bottom","panel":true}'::jsonb, false, null, 'eid')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('eid-009', 'ko', '이드의 빛', '이드의 등불이 당신의 길을 밝혀 주길 바랍니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-009', 'en', 'The Light of Eid', 'May the lanterns of Eid light your path.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-009', 'ja', 'イードの光', 'イードのランタンが、あなたの道を照らしますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-009', 'zh', '开斋节之光', '愿开斋节的灯笼照亮您的道路。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-009', 'es', 'La luz del Eid', 'Que los faroles del Eid iluminen tu camino.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-009', 'vi', 'Ánh sáng ngày Eid', 'Mong những chiếc đèn lồng Eid soi sáng con đường bạn đi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-009', 'pt', 'A luz do Eid', 'Que as lanternas do Eid iluminem seu caminho.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-009', 'id', 'Cahaya Lebaran', 'Semoga lentera Lebaran menerangi jalanmu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-009', 'fr', 'La lumière de l''Aïd', 'Que les lanternes de l''Aïd éclairent votre chemin.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-009', 'th', 'แสงแห่งวันอีด', 'ขอให้โคมไฟวันอีดส่องทางให้คุณ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-009', 'hi', 'ईद की रोशनी', 'ईद की लालटेनें आपकी राह रोशन करें।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-009', 'tw', '開齋節之光', '願開齋節的燈籠照亮您的道路。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-009', 'de', 'Das Licht des Eid', 'Die Laternen des Eid sollen deinen Weg erhellen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-009', 'it', 'La luce dell’Eid', 'Che le lanterne dell’Eid illuminino il tuo cammino.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-009', 'ru', 'Свет Ид', 'Пусть фонари Ид освещают ваш путь.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-009', 'tr', 'Bayramın ışığı', 'Bayram fenerleri yolunu aydınlatsın.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-009', 'ms', 'Cahaya hari raya', 'Semoga lampu-lampu hari raya menerangi jalan anda.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-009', 'fil', 'Ang liwanag ng Eid', 'Nawa''y liwanagan ng mga parol ng Eid ang landas mo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-009', 'bn', 'ঈদের আলো', 'ঈদের লণ্ঠন আপনার পথ আলোকিত করুক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-009', 'ar', 'نور العيد', 'لتضيء فوانيس العيد دربك.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('eid-009', 'background', null, '/cards/eid-009.webp', 1080, 1080, 'webp', 'final', 'Canva AI (Magic Media)', 'imported 2026-12-05')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('eid-010', 'eid', '{"theme":"golden","palette":["#2B2116","#E9A23B","#FFD27A"],"seed":3919905}'::jsonb, '{"font":"jua","titleSize":84,"bodySize":50,"color":"#FFFFFF","position":"center","panel":true}'::jsonb, false, null, 'eid')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('eid-010', 'ko', '이드 인사', '당신과 가족에게 따뜻한 이드 인사를 전합니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-010', 'en', 'Eid Greetings', 'Warm Eid wishes to you and your family.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
commit;
