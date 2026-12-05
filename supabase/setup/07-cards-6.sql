-- HelloCard365 setup 7: card data part 6 of 6 (safe to run again)
begin;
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
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('eid-009', 'background', null, '/cards/eid-009.webp', 1080, 1080, 'webp', 'final', 'Canva AI (Magic Media)', 'imported 2026-12-05')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('eid-010', 'eid', '{"theme":"golden","palette":["#2B2116","#E9A23B","#FFD27A"],"seed":3919905}'::jsonb, '{"font":"jua","titleSize":84,"bodySize":50,"color":"#FFFFFF","position":"center","panel":true}'::jsonb, false, null, 'eid')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('eid-010', 'ko', '이드 인사', '당신과 가족에게 따뜻한 이드 인사를 전합니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('eid-010', 'en', 'Eid Greetings', 'Warm Eid wishes to you and your family.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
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
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('eid-010', 'background', null, '/cards/eid-010.webp', 1080, 1080, 'webp', 'final', 'Canva AI (Magic Media)', 'imported 2026-12-05')
  on conflict (card_id, kind, language) do nothing;
commit;
