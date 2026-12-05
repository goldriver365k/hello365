-- HelloCard365 setup 5: card data part 4 of 5 (safe to run again)
begin;
insert into public.card_translations (card_id, language, title, body) values ('luck-012', 'fr', 'La chance est de votre côté', 'Aujourd’hui, la chance est avec vous.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-012', 'th', 'โชคเข้าข้าง', 'วันนี้โชคเข้าข้างคุณ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-012', 'hi', 'क़िस्मत आपके साथ है', 'आज क़िस्मत आपका साथ दे रही है।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('luck-012', 'background', null, '/cards/luck-001.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('luck-013', 'luck', '{"theme":"clover","palette":["#EAF8E6","#6BBF59","#2E7D32"],"seed":2114373}'::jsonb, '{"font":"jua","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('luck-013', 'ko', '대박 기원', '하시는 일마다 큰 성공 거두세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-013', 'en', 'Wishing You Big Success', 'May every effort bring great success.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-013', 'ja', '大成功を祈って', 'なさることすべてが大成功しますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-013', 'zh', '祝你大获成功', '愿你每一份努力都有丰硕成果。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-013', 'es', 'Te deseo un gran éxito', 'Que cada esfuerzo traiga un gran éxito.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-013', 'vi', 'Chúc thành công rực rỡ', 'Chúc mọi nỗ lực đều thành công lớn.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-013', 'pt', 'Desejo grande sucesso', 'Que cada esforço traga muito sucesso.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-013', 'id', 'Semoga sukses besar', 'Semoga setiap usaha membawa sukses besar.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-013', 'fr', 'Plein de succès', 'Que chaque effort vous apporte une belle réussite.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-013', 'th', 'ขอให้สำเร็จยิ่งใหญ่', 'ขอให้ทุกความพยายามประสบความสำเร็จ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-013', 'hi', 'बड़ी सफलता की कामना', 'हर कोशिश में बड़ी सफलता मिले।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('luck-013', 'background', null, '/cards/luck-001.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('luck-014', 'luck', '{"theme":"golden","palette":["#2B2116","#E9A23B","#FFD27A"],"seed":2122292}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('luck-014', 'ko', '복이 넝쿨째', '복이 넝쿨째 굴러들어오길 바랍니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-014', 'en', 'Blessings Galore', 'May blessings roll in one after another.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-014', 'ja', '福がどんどん', '福が次々と舞い込みますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-014', 'zh', '福气滚滚来', '愿福气一个接一个来到你身边。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-014', 'es', 'Bendiciones a montones', 'Que las bendiciones lleguen una tras otra.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-014', 'vi', 'Phúc lộc đầy nhà', 'Chúc phúc lành nối tiếp nhau đến.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-014', 'pt', 'Bênçãos aos montes', 'Que as bênçãos cheguem uma atrás da outra.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-014', 'id', 'Berkah melimpah', 'Semoga berkah datang silih berganti.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-014', 'fr', 'Une pluie de bienfaits', 'Que les bonnes choses arrivent les unes après les autres.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-014', 'th', 'โชคหลั่งไหล', 'ขอให้สิ่งดีๆ เข้ามาไม่ขาดสาย')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-014', 'hi', 'आशीर्वादों की बरसात', 'एक के बाद एक आशीर्वाद मिलते रहें।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('luck-014', 'background', null, '/cards/luck-002.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('luck-015', 'luck', '{"theme":"sunrise","palette":["#FFC3A0","#FFAFBD","#FF8C6B"],"seed":2130211}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('luck-015', 'ko', '행운의 네잎클로버', '작은 행운이 큰 기쁨이 되길.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-015', 'en', 'Four-Leaf Clover', 'May a little luck bring great joy.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-015', 'ja', '幸運の四つ葉', '小さな幸運が大きな喜びになりますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-015', 'zh', '幸运四叶草', '愿小小的幸运带来大大的快乐。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-015', 'es', 'Trébol de cuatro hojas', 'Que un poco de suerte traiga una gran alegría.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-015', 'vi', 'Cỏ bốn lá may mắn', 'Chúc chút may mắn nhỏ mang đến niềm vui lớn.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-015', 'pt', 'Trevo de quatro folhas', 'Que um pouco de sorte traga muita alegria.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-015', 'id', 'Semanggi berdaun empat', 'Semoga sedikit keberuntungan membawa sukacita besar.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-015', 'fr', 'Trèfle à quatre feuilles', 'Qu’un peu de chance apporte beaucoup de joie.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-015', 'th', 'ใบโคลเวอร์นำโชค', 'ขอให้โชคเล็กๆ นำความสุขใหญ่มาให้')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-015', 'hi', 'चार पत्तों वाला क्लोवर', 'थोड़ी सी क़िस्मत बड़ी खुशी लाए।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('luck-015', 'background', null, '/cards/luck-003.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('evening-011', 'evening', '{"theme":"sea","palette":["#D8F1FF","#7FC8F8","#2E86C1"],"seed":2138130}'::jsonb, '{"font":"noto-sans","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('evening-011', 'ko', '편안한 저녁 되세요', '오늘 하루도 정말 수고 많으셨어요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-011', 'en', 'Have a Restful Evening', 'You worked so hard today.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-011', 'ja', 'ゆっくりした夜を', '今日も一日、本当にお疲れさまでした。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-011', 'zh', '祝你晚上好好休息', '今天真的辛苦了。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-011', 'es', 'Que descanses esta tarde', 'Hoy trabajaste muchísimo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-011', 'vi', 'Chúc buổi tối thư thái', 'Hôm nay bạn đã vất vả nhiều rồi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-011', 'pt', 'Uma noite de descanso', 'Você trabalhou muito hoje.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-011', 'id', 'Malam yang tenang', 'Hari ini kamu sudah bekerja sangat keras.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-011', 'fr', 'Une soirée reposante', 'Vous avez beaucoup travaillé aujourd’hui.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-011', 'th', 'ขอให้ค่ำนี้ได้พัก', 'วันนี้เหนื่อยมากแล้วนะ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-011', 'hi', 'आरामदायक शाम हो', 'आज आपने बहुत मेहनत की।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('evening-011', 'background', null, '/cards/theme-evening2-riverside.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('evening-012', 'evening', '{"theme":"watercolor","palette":["#EFFAF4","#A8E6CF","#FFD3B6"],"seed":2146049}'::jsonb, '{"font":"gowun","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('evening-012', 'ko', '노을이 예쁜 저녁', '아름다운 노을처럼 마음도 따뜻하길.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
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
insert into public.card_translations (card_id, language, title, body) values ('christmas-005', 'vi', 'Giáng sinh an lành', 'Cảm ơn bạn vì tất cả trong năm qua.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-005', 'pt', 'Feliz Natal', 'Obrigado por tudo neste ano.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-005', 'id', 'Selamat Natal', 'Terima kasih untuk semuanya tahun ini.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-005', 'fr', 'Joyeux Noël', 'Merci pour tout cette année.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-005', 'th', 'สุขสันต์วันคริสต์มาส', 'ขอบคุณสำหรับทุกอย่างในปีนี้')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-005', 'hi', 'मेरी क्रिसमस', 'इस साल हर चीज़ के लिए धन्यवाद।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('christmas-005', 'background', null, '/cards/theme-xmas-robin.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('christmas-006', 'christmas', '{"theme":"golden","palette":["#2B2116","#E9A23B","#FFD27A"],"seed":2597432}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'christmas')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('christmas-006', 'ko', '축복의 크리스마스', '당신의 가정에 축복이 함께하길.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-006', 'en', 'A Blessed Christmas', 'Blessings to you and your home.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-006', 'ja', '祝福のクリスマス', 'ご家族に祝福がありますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-006', 'zh', '蒙福的圣诞', '愿祝福与你的家人同在。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-006', 'es', 'Una Navidad bendecida', 'Bendiciones para ti y tu hogar.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-006', 'vi', 'Giáng sinh hồng phúc', 'Chúc gia đình bạn tràn đầy phước lành.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-006', 'pt', 'Um Natal abençoado', 'Bênçãos para você e sua casa.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-006', 'id', 'Natal penuh berkah', 'Berkat untukmu dan keluargamu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-006', 'fr', 'Un Noël béni', 'Bénédictions à vous et à votre foyer.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-006', 'th', 'คริสต์มาสแห่งพร', 'ขอพรให้คุณและครอบครัว')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-006', 'hi', 'मंगलमय क्रिसमस', 'आपको और आपके घर को ढेरों आशीर्वाद।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('christmas-006', 'background', null, '/cards/theme-xmas-garland.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('christmas-007', 'christmas', '{"theme":"snow","palette":["#EAF4FF","#B8D8F8","#2C5F8A"],"seed":2605351}'::jsonb, '{"font":"noto-sans","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'christmas')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('christmas-007', 'ko', '화이트 크리스마스', '하얀 눈처럼 깨끗한 행복이 내리길.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-007', 'en', 'White Christmas', 'May pure happiness fall like snow.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-007', 'ja', 'ホワイトクリスマス', '白い雪のように清らかな幸せが降りますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-007', 'zh', '白色圣诞', '愿洁白的幸福像雪花一样飘落。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-007', 'es', 'Blanca Navidad', 'Que la felicidad caiga pura como la nieve.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-007', 'vi', 'Giáng sinh trắng', 'Mong hạnh phúc trong trẻo rơi như tuyết.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-007', 'pt', 'Natal branco', 'Que a felicidade caia pura como a neve.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-007', 'id', 'Natal putih', 'Semoga kebahagiaan turun seputih salju.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-007', 'fr', 'Noël blanc', 'Que le bonheur tombe pur comme la neige.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-007', 'th', 'ไวท์คริสต์มาส', 'ขอให้ความสุขบริสุทธิ์โปรยลงมาเหมือนหิมะ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-007', 'hi', 'सफ़ेद क्रिसमस', 'बर्फ़ की तरह निर्मल खुशियाँ बरसें।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('christmas-007', 'background', null, '/cards/theme-xmas-reindeer.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('christmas-008', 'christmas', '{"theme":"golden","palette":["#2B2116","#E9A23B","#FFD27A"],"seed":2613270}'::jsonb, '{"font":"gowun","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'christmas')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('christmas-008', 'ko', '크리스마스 선물', '당신은 내게 가장 큰 선물이에요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-008', 'en', 'A Christmas Gift', 'You are the best gift to me.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-008', 'ja', 'クリスマスの贈り物', 'あなたは私にとって最高の贈り物です。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-008', 'zh', '圣诞礼物', '你是我最好的礼物。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-008', 'es', 'Un regalo de Navidad', 'Tú eres mi mejor regalo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-008', 'vi', 'Món quà Giáng sinh', 'Bạn là món quà quý nhất của mình.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-008', 'pt', 'Um presente de Natal', 'Você é o meu melhor presente.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-008', 'id', 'Hadiah Natal', 'Kamu adalah hadiah terbaikku.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-008', 'fr', 'Un cadeau de Noël', 'Tu es mon plus beau cadeau.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-008', 'th', 'ของขวัญคริสต์มาส', 'คุณคือของขวัญที่ดีที่สุดของฉัน')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-008', 'hi', 'क्रिसमस का तोहफ़ा', 'आप मेरे लिए सबसे अच्छा तोहफ़ा हैं।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('christmas-008', 'background', null, '/cards/theme-xmas-sleigh.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('christmas-009', 'christmas', '{"theme":"snow","palette":["#EAF4FF","#B8D8F8","#2C5F8A"],"seed":2621189}'::jsonb, '{"font":"jua","titleSize":84,"bodySize":50,"color":"#FFFFFF","position":"center","panel":true}'::jsonb, false, null, 'christmas')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('christmas-009', 'ko', '별빛 크리스마스', '반짝이는 별처럼 빛나는 성탄 되세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-009', 'en', 'A Starlit Christmas', 'May your Christmas sparkle like the stars.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-009', 'ja', '星降るクリスマス', 'きらめく星のように輝くクリスマスを。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-009', 'zh', '星光圣诞', '愿你的圣诞像星星一样闪耀。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-009', 'es', 'Navidad estrellada', 'Que tu Navidad brille como las estrellas.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-009', 'vi', 'Giáng sinh lấp lánh', 'Chúc Giáng sinh rực rỡ như những vì sao.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-009', 'pt', 'Natal estrelado', 'Que seu Natal brilhe como as estrelas.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-009', 'id', 'Natal berbintang', 'Semoga Natalmu berkilau seperti bintang.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-009', 'fr', 'Noël étoilé', 'Que votre Noël brille comme les étoiles.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-009', 'th', 'คริสต์มาสแสงดาว', 'ขอให้คริสต์มาสระยิบระยับเหมือนดวงดาว')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-009', 'hi', 'तारों भरा क्रिसमस', 'आपका क्रिसमस तारों की तरह जगमगाए।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('christmas-009', 'background', null, '/cards/theme-xmas-village.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('christmas-010', 'christmas', '{"theme":"golden","palette":["#2B2116","#E9A23B","#FFD27A"],"seed":2629108}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'christmas')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('christmas-010', 'ko', '사랑 가득 크리스마스', '사랑하는 마음을 담아 보냅니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-010', 'en', 'Christmas with Love', 'Sending this with all my love.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-010', 'ja', '愛を込めてメリークリスマス', '大好きな気持ちを込めて送ります。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-010', 'zh', '满怀爱意的圣诞', '带着满满的爱送给你。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-010', 'es', 'Navidad con amor', 'Te lo envío con todo mi cariño.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-010', 'vi', 'Giáng sinh yêu thương', 'Gửi bạn với tất cả yêu thương.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-010', 'pt', 'Natal com amor', 'Envio com todo o meu carinho.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-010', 'id', 'Natal penuh cinta', 'Kukirim dengan sepenuh hati.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-010', 'fr', 'Noël avec amour', 'Envoyé avec tout mon amour.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-010', 'th', 'คริสต์มาสด้วยรัก', 'ส่งให้ด้วยความรักทั้งหมด')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-010', 'hi', 'प्यार भरा क्रिसमस', 'पूरे प्यार के साथ यह भेज रहे हैं।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('christmas-010', 'background', null, '/cards/theme-xmas-poinsettia.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('christmas-011', 'christmas', '{"theme":"snow","palette":["#EAF4FF","#B8D8F8","#2C5F8A"],"seed":2637027}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#FFFFFF","position":"center","panel":true}'::jsonb, false, null, 'christmas')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('christmas-011', 'ko', '즐거운 성탄 연휴', '편안하고 즐거운 연휴 보내세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-011', 'en', 'Happy Holidays', 'Have a relaxing and joyful holiday.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-011', 'ja', '楽しい年末年始を', 'ゆったりと楽しい休日をお過ごしください。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-011', 'zh', '假期愉快', '祝你假期轻松愉快。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-011', 'es', 'Felices fiestas', 'Que tengas unas fiestas tranquilas y alegres.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-011', 'vi', 'Chúc kỳ nghỉ vui vẻ', 'Chúc bạn kỳ nghỉ thư thái và vui tươi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-011', 'pt', 'Boas festas', 'Tenha festas tranquilas e alegres.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-011', 'id', 'Selamat berlibur', 'Semoga liburanmu santai dan menyenangkan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-011', 'fr', 'Joyeuses fêtes', 'Passez des fêtes reposantes et joyeuses.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-011', 'th', 'สุขสันต์วันหยุด', 'ขอให้วันหยุดผ่อนคลายและสนุกสนาน')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-011', 'hi', 'छुट्टियों की शुभकामनाएँ', 'आरामदायक और खुशियों भरी छुट्टियाँ हों।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('christmas-011', 'background', null, '/cards/theme-xmas-cabin.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('christmas-012', 'christmas', '{"theme":"golden","palette":["#2B2116","#E9A23B","#FFD27A"],"seed":2644946}'::jsonb, '{"font":"noto-sans","titleSize":84,"bodySize":50,"color":"#FFFFFF","position":"center","panel":true}'::jsonb, false, null, 'christmas')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('christmas-012', 'ko', '고요한 성탄 밤', '평화롭고 고요한 크리스마스이브 보내세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-012', 'en', 'Silent Christmas Night', 'Have a peaceful, quiet Christmas Eve.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-012', 'ja', '静かな聖夜', '穏やかで安らかなクリスマスイブを。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-012', 'zh', '平安夜快乐', '愿你度过一个宁静祥和的平安夜。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-012', 'es', 'Noche de paz navideña', 'Que tengas una Nochebuena tranquila y llena de paz.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-012', 'vi', 'Đêm Giáng sinh an lành', 'Chúc bạn một đêm Giáng sinh bình yên và ấm áp.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-012', 'pt', 'Noite Feliz de Natal', 'Tenha uma véspera de Natal tranquila e cheia de paz.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-012', 'id', 'Malam Natal yang Damai', 'Semoga malam Natalmu tenang dan penuh damai.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-012', 'fr', 'Douce nuit de Noël', 'Passez un réveillon de Noël paisible et serein.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-012', 'th', 'คืนคริสต์มาสอันสงบ', 'ขอให้คืนคริสต์มาสอีฟของคุณสงบและอบอุ่น')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-012', 'hi', 'शांत क्रिसमस की रात', 'आपकी क्रिसमस की पूर्व संध्या शांत और सुकून भरी हो।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('christmas-012', 'background', null, '/cards/theme-xmas-globe.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('new-year-021', 'new-year', '{"theme":"golden","palette":["#FFF6DC","#F2C14E","#B8860B"],"seed":3080491}'::jsonb, '{"font":"noto-serif","titleSize":80,"bodySize":46,"color":"#F8E2A6","position":"top","panel":true}'::jsonb, false, null, 'new-year')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('new-year-021', 'ko', '새해 복 많이 받으세요', '2027년 정미년, 건강과 행복을 기원합니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-021', 'en', 'Happy New Year', 'Wishing you health and happiness in 2027, the Year of the Goat.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-021', 'ja', 'あけましておめでとう', '2027年、未年。ご健康とお幸せをお祈りします。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-021', 'zh', '新年快乐', '2027丁未年，祝你健康幸福。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-021', 'es', 'Feliz Año Nuevo', '2027, Año de la Cabra: te deseo salud y felicidad.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-021', 'vi', 'Chúc mừng năm mới', 'Năm Đinh Mùi 2027, chúc bạn sức khỏe và hạnh phúc.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-021', 'pt', 'Feliz Ano Novo', '2027, Ano da Cabra: desejo saúde e felicidade.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-021', 'id', 'Selamat Tahun Baru', 'Tahun Kambing 2027, semoga sehat dan bahagia selalu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-021', 'fr', 'Bonne année', '2027, année de la Chèvre : santé et bonheur à vous.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-021', 'th', 'สวัสดีปีใหม่', 'ปีมะแม 2027 ขอให้สุขภาพแข็งแรงและมีความสุข')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-021', 'hi', 'नववर्ष की शुभकामनाएँ', '2027 में आपको सेहत और खुशियाँ मिलें।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('new-year-021', 'background', null, '/cards/photo-ny-redgoat.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Photo-style 3D card generated 2026-12-04 via Canva (text-free background); commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('new-year-022', 'new-year', '{"theme":"sunrise","palette":["#FFB36B","#FFDCA8","#FF7E5F"],"seed":3088410}'::jsonb, '{"font":"noto-serif","titleSize":88,"bodySize":50,"color":"#6B4A14","position":"center","panel":false,"shadow":true}'::jsonb, false, null, 'new-year')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('new-year-022', 'ko', '2027 새해 복 많이 받으세요', '행복과 행운이 가득한 한 해 되세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-022', 'en', 'Happy New Year 2027', 'May your year be full of happiness and good luck.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-022', 'ja', '2027年 謹賀新年', '幸せと幸運に満ちた一年になりますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-022', 'zh', '2027 新年快乐', '愿你新的一年充满幸福与好运。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-022', 'es', 'Feliz Año Nuevo 2027', 'Que tu año esté lleno de felicidad y buena suerte.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-022', 'vi', 'Chúc mừng năm mới 2027', 'Chúc bạn một năm tràn đầy hạnh phúc và may mắn.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-022', 'pt', 'Feliz Ano Novo 2027', 'Que seu ano seja cheio de felicidade e boa sorte.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-022', 'id', 'Selamat Tahun Baru 2027', 'Semoga tahunmu penuh kebahagiaan dan keberuntungan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-022', 'fr', 'Bonne année 2027', 'Que votre année soit pleine de bonheur et de chance.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-022', 'th', 'สวัสดีปีใหม่ 2027', 'ขอให้ปีนี้เต็มไปด้วยความสุขและโชคดี')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-022', 'hi', 'नया साल 2027 मुबारक', 'आपका साल खुशियों और सौभाग्य से भरा हो।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('new-year-022', 'background', null, '/cards/photo-ny-snowgold.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Photo-style 3D card generated 2026-12-04 via Canva (text-free background); commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('new-year-001', 'new-year', '{"theme":"golden","palette":["#FFF6DC","#F2C14E","#B8860B"],"seed":2652865}'::jsonb, '{"font":"noto-sans","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, true, null, 'new-year')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('new-year-001', 'ko', '새해 복 많이 받으세요', '2027년 정미년, 붉은 양의 해에 행복 가득하세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-001', 'en', 'Happy New Year 2027', 'Wishing you happiness in the Year of the Fire Goat.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-001', 'ja', 'あけましておめでとう', '2027年、未年（ひつじ年）が幸せでいっぱいになりますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-001', 'zh', '新年快乐', '2027丁未年，祝你在羊年里幸福满满。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-001', 'es', 'Feliz Año Nuevo 2027', 'Te deseo felicidad en el Año de la Cabra de Fuego.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-001', 'vi', 'Chúc mừng năm mới 2027', 'Chúc năm Đinh Mùi ngập tràn hạnh phúc.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-001', 'pt', 'Feliz Ano Novo 2027', 'Desejo felicidade no Ano da Cabra de Fogo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-001', 'id', 'Selamat Tahun Baru 2027', 'Semoga bahagia di Tahun Kambing Api.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-001', 'fr', 'Bonne année 2027', 'Plein de bonheur pour l’année de la Chèvre de Feu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-001', 'th', 'สวัสดีปีใหม่ 2027', 'ขอให้มีความสุขในปีมะแม ปีแพะไฟ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-001', 'hi', 'नया साल 2027 मुबारक', 'नए साल में आपको ढेरों खुशियाँ मिलें।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('new-year-001', 'background', null, '/cards/theme-goat-plum.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('new-year-002', 'new-year', '{"theme":"sunrise","palette":["#F9D976","#F39F86","#E9A23B"],"seed":2660784}'::jsonb, '{"font":"gowun","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, true, null, 'new-year')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('new-year-002', 'ko', '붉은 양의 해', '정미년 새해, 하시는 일마다 술술 풀리길.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-002', 'en', 'Year of the Fire Goat', 'May everything go smoothly for you this year.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-002', 'ja', '赤いひつじの年', '新しい年、すべてが順調に進みますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-002', 'zh', '红羊之年', '丁未新年，愿你万事顺遂。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-002', 'es', 'Año de la Cabra de Fuego', 'Que todo te salga bien este año.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-002', 'vi', 'Năm Mùi đỏ', 'Chúc năm mới mọi việc hanh thông.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-002', 'pt', 'Ano da Cabra de Fogo', 'Que tudo dê certo para você neste ano.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-002', 'id', 'Tahun Kambing Api', 'Semoga semua urusanmu lancar tahun ini.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-002', 'fr', 'Année de la Chèvre de Feu', 'Que tout se passe bien pour vous cette année.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-002', 'th', 'ปีแพะแดง', 'ขอให้ทุกเรื่องราบรื่นในปีใหม่นี้')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-002', 'hi', 'नया साल, नई उमंग', 'इस साल आपके सारे काम आसानी से पूरे हों।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('new-year-002', 'background', null, '/cards/theme-goat-babies.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('new-year-003', 'new-year', '{"theme":"golden","palette":["#FFF6DC","#F2C14E","#B8860B"],"seed":2668703}'::jsonb, '{"font":"jua","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'new-year')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('new-year-003', 'ko', '근하신년', '새해에도 건강과 행운이 함께하시길 바랍니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-003', 'en', 'With New Year Wishes', 'Wishing you health and good fortune in the new year.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-003', 'ja', '謹賀新年', '新年も健康と幸運に恵まれますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-003', 'zh', '恭贺新禧', '祝你新年健康、好运常伴。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-003', 'es', 'Mis mejores deseos para el nuevo año', 'Salud y buena fortuna en el año nuevo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-003', 'vi', 'Cung chúc tân xuân', 'Chúc năm mới sức khỏe và may mắn.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-003', 'pt', 'Votos de Ano Novo', 'Saúde e boa sorte no ano novo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-003', 'id', 'Selamat Tahun Baru', 'Semoga sehat dan beruntung di tahun yang baru.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-003', 'fr', 'Meilleurs vœux', 'Santé et bonne fortune pour la nouvelle année.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-003', 'th', 'สวัสดีปีใหม่', 'ขอให้สุขภาพดีและโชคดีในปีใหม่')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-003', 'hi', 'नववर्ष की कामनाओं सहित', 'नए साल में सेहत और सौभाग्य मिले।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('new-year-003', 'background', null, '/cards/theme-goat-sunrise.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('new-year-004', 'new-year', '{"theme":"flowers","palette":["#FFE4EC","#F7A8C0","#E85D8A"],"seed":2676622}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'new-year')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('new-year-004', 'ko', '희망찬 새해', '붉은 해처럼 힘차게 떠오르는 한 해 되세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-004', 'en', 'A Hopeful New Year', 'May your year rise as bright as the morning sun.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-004', 'ja', '希望あふれる新年', '朝日のように力強く輝く一年に。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-004', 'zh', '充满希望的新年', '愿你的一年像朝阳一样蒸蒸日上。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-004', 'es', 'Un año lleno de esperanza', 'Que tu año brille como el sol de la mañana.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-004', 'vi', 'Năm mới tràn đầy hy vọng', 'Chúc một năm rực rỡ như mặt trời buổi sớm.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-004', 'pt', 'Um ano de esperança', 'Que seu ano brilhe como o sol da manhã.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-004', 'id', 'Tahun baru penuh harapan', 'Semoga tahunmu bersinar seperti mentari pagi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-004', 'fr', 'Une année pleine d’espoir', 'Que votre année brille comme le soleil du matin.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-004', 'th', 'ปีใหม่แห่งความหวัง', 'ขอให้ปีนี้สดใสเหมือนแสงตะวันยามเช้า')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-004', 'hi', 'आशाओं भरा नया साल', 'आपका साल सुबह के सूरज जैसा उजला हो।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('new-year-004', 'background', null, '/cards/theme-goat-pine.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('new-year-005', 'new-year', '{"theme":"golden","palette":["#FFF6DC","#F2C14E","#B8860B"],"seed":2684541}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'new-year')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('new-year-005', 'ko', '2027 새해 인사', '온화한 양처럼 평화로운 한 해 되세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-005', 'en', 'New Year Greetings 2027', 'May your year be as peaceful as a gentle lamb.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-005', 'ja', '2027年 新年のごあいさつ', 'おだやかなひつじのように平和な一年を。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-005', 'zh', '2027新年问候', '愿你的一年像温顺的小羊一样平和。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-005', 'es', 'Saludos de Año Nuevo 2027', 'Que tu año sea tan tranquilo como un corderito.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-005', 'vi', 'Lời chào năm mới 2027', 'Chúc một năm bình yên như chú dê hiền lành.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-005', 'pt', 'Saudações de Ano Novo 2027', 'Que seu ano seja tranquilo como um cordeirinho.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-005', 'id', 'Salam Tahun Baru 2027', 'Semoga tahunmu damai seperti anak domba.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-005', 'fr', 'Vœux 2027', 'Que votre année soit paisible comme un agneau.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-005', 'th', 'คำอวยพรปีใหม่ 2027', 'ขอให้ปีนี้สงบสุขเหมือนลูกแกะที่อ่อนโยน')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-005', 'hi', 'नववर्ष 2027 का नमस्कार', 'आपका साल शांत और सुकून भरा हो।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('new-year-005', 'background', null, '/cards/theme-ny-peonygoats.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('new-year-006', 'new-year', '{"theme":"sunrise","palette":["#FFC3A0","#FFAFBD","#FF8C6B"],"seed":2692460}'::jsonb, '{"font":"noto-sans","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'new-year')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('new-year-006', 'ko', '복 많이 받으세요', '정미년에도 가족 모두 건강하세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-006', 'en', 'Many Blessings', 'Good health to your whole family in the new year.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-006', 'ja', '良いお年を', '今年もご家族みなさまお元気で。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-006', 'zh', '福气满满', '祝全家新年身体健康。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-006', 'es', 'Muchas bendiciones', 'Salud para toda tu familia en el año nuevo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-006', 'vi', 'Vạn sự như ý', 'Chúc cả nhà năm mới mạnh khỏe.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-006', 'pt', 'Muitas bênçãos', 'Saúde para toda a família no ano novo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-006', 'id', 'Penuh berkah', 'Semoga seluruh keluarga sehat di tahun baru.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-006', 'fr', 'Tous mes vœux', 'Bonne santé à toute la famille pour la nouvelle année.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-006', 'th', 'ขอให้มีโชค', 'ขอให้ทุกคนในครอบครัวแข็งแรงในปีใหม่')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-006', 'hi', 'ढेरों आशीर्वाद', 'नए साल में पूरे परिवार को अच्छी सेहत मिले।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('new-year-006', 'background', null, '/cards/theme-ny-goatfamily.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('new-year-007', 'new-year', '{"theme":"golden","palette":["#FFF6DC","#F2C14E","#B8860B"],"seed":2700379}'::jsonb, '{"font":"gowun","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'new-year')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('new-year-007', 'ko', '새해 소원', '바라는 모든 꿈이 이루어지는 한 해 되세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-007', 'en', 'New Year Wishes', 'May all your dreams come true this year.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-007', 'ja', '新年の願い', '夢がすべて叶う一年になりますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-007', 'zh', '新年心愿', '愿你所有的梦想都能实现。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-007', 'es', 'Deseos de Año Nuevo', 'Que todos tus sueños se cumplan este año.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-007', 'vi', 'Ước nguyện năm mới', 'Chúc mọi ước mơ của bạn thành hiện thực.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-007', 'pt', 'Desejos de Ano Novo', 'Que todos os seus sonhos se realizem este ano.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-007', 'id', 'Harapan tahun baru', 'Semoga semua impianmu terwujud tahun ini.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-007', 'fr', 'Vœux de nouvel an', 'Que tous vos rêves se réalisent cette année.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-007', 'th', 'คำอธิษฐานปีใหม่', 'ขอให้ทุกความฝันเป็นจริงในปีนี้')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-007', 'hi', 'नववर्ष की कामनाएँ', 'इस साल आपके सारे सपने सच हों।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('new-year-007', 'background', null, '/cards/theme-ny-templebell.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('new-year-008', 'new-year', '{"theme":"flowers","palette":["#FFF1D6","#FFC857","#F28C8C"],"seed":2708298}'::jsonb, '{"font":"jua","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'new-year')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('new-year-008', 'ko', '붉은 양이 행운을', '붉은 양이 당신께 행운을 가져다주길.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-008', 'en', 'The Red Goat Brings Luck', 'May the red goat bring you good luck.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-008', 'ja', '赤いひつじが幸運を', '赤いひつじがあなたに幸運を運びますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-008', 'zh', '红羊送福', '愿红羊为你带来好运。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-008', 'es', 'La cabra roja trae suerte', 'Que la cabra roja te traiga buena suerte.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-008', 'vi', 'Dê đỏ mang may mắn', 'Mong chú dê đỏ mang may mắn đến cho bạn.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-008', 'pt', 'A cabra vermelha traz sorte', 'Que a cabra vermelha traga boa sorte para você.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-008', 'id', 'Kambing merah membawa keberuntungan', 'Semoga kambing merah membawa keberuntungan untukmu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-008', 'fr', 'La chèvre rouge porte bonheur', 'Que la chèvre rouge vous apporte de la chance.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-008', 'th', 'แพะแดงนำโชค', 'ขอให้แพะแดงนำโชคมาให้คุณ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-008', 'hi', 'सौभाग्य भरा साल', 'नया साल आपके लिए शुभ और मंगलमय हो।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('new-year-008', 'background', null, '/cards/theme-ny-papergoat.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('new-year-009', 'new-year', '{"theme":"golden","palette":["#FFF6DC","#F2C14E","#B8860B"],"seed":2716217}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'new-year')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('new-year-009', 'ko', '새해에도 함께해요', '지난해 고마웠어요. 올해도 잘 부탁해요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-009', 'en', 'Together in the New Year', 'Thank you for last year — here is to this one.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-009', 'ja', '今年もよろしく', '昨年はありがとう。今年もよろしくお願いします。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-009', 'zh', '新的一年也在一起', '谢谢你去年的陪伴，今年也请多关照。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-009', 'es', 'Juntos en el nuevo año', 'Gracias por el año pasado; brindemos por este.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-009', 'vi', 'Năm mới lại bên nhau', 'Cảm ơn năm qua, năm nay cũng mong được đồng hành.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-009', 'pt', 'Juntos no ano novo', 'Obrigado pelo ano passado; a mais um ano juntos.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-009', 'id', 'Bersama di tahun baru', 'Terima kasih untuk tahun lalu, mari bersama lagi tahun ini.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-009', 'fr', 'Ensemble pour la nouvelle année', 'Merci pour l’an dernier ; à cette nouvelle année ensemble.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-009', 'th', 'ปีใหม่ก็อยู่ด้วยกันนะ', 'ขอบคุณสำหรับปีที่ผ่านมา ปีนี้ก็ฝากตัวด้วยนะ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-009', 'hi', 'नए साल में साथ-साथ', 'पिछले साल के लिए धन्यवाद, इस साल भी साथ रहें।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('new-year-009', 'background', null, '/cards/theme-ny-tteokguk.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('new-year-010', 'new-year', '{"theme":"sunrise","palette":["#FFB36B","#FFDCA8","#FF7E5F"],"seed":2724136}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'new-year')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('new-year-010', 'ko', '부모님, 새해 복 많이 받으세요', '정미년에도 늘 건강하시고 행복하세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-010', 'en', 'Happy New Year, Mom and Dad', 'Stay healthy and happy in the new year.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-010', 'ja', 'お父さん、お母さん、あけましておめでとう', '今年もいつまでも元気で幸せに。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-010', 'zh', '爸妈，新年快乐', '祝你们新的一年健康快乐。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-010', 'es', 'Feliz Año Nuevo, mamá y papá', 'Sigan sanos y felices en el año nuevo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-010', 'vi', 'Chúc bố mẹ năm mới', 'Chúc bố mẹ năm mới luôn khỏe mạnh, hạnh phúc.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-010', 'pt', 'Feliz Ano Novo, mãe e pai', 'Fiquem sempre com saúde e felizes no ano novo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-010', 'id', 'Selamat tahun baru, Ayah dan Ibu', 'Semoga selalu sehat dan bahagia di tahun baru.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-010', 'fr', 'Bonne année, maman et papa', 'Restez en bonne santé et heureux cette année.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-010', 'th', 'สวัสดีปีใหม่พ่อแม่', 'ขอให้พ่อแม่แข็งแรงและมีความสุขในปีใหม่')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-010', 'hi', 'नया साल मुबारक, माँ-पापा', 'नए साल में स्वस्थ और खुश रहें।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('new-year-010', 'background', null, '/cards/theme-ny-cranes.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('new-year-011', 'new-year', '{"theme":"golden","palette":["#FFF6DC","#F2C14E","#B8860B"],"seed":2732055}'::jsonb, '{"font":"noto-sans","titleSize":84,"bodySize":50,"color":"#FFFFFF","position":"center","panel":true}'::jsonb, false, null, 'new-year')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('new-year-011', 'ko', '해피 뉴 이어', '웃음과 기쁨이 가득한 2027년 되세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-011', 'en', 'Happy New Year', 'Wishing you a 2027 full of laughter and joy.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-011', 'ja', 'ハッピーニューイヤー', '笑顔と喜びあふれる2027年を。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-011', 'zh', '新年快乐', '祝你2027年充满欢笑与喜悦。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-011', 'es', 'Feliz Año Nuevo', 'Te deseo un 2027 lleno de risas y alegría.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-011', 'vi', 'Happy New Year', 'Chúc năm 2027 ngập tràn tiếng cười và niềm vui.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-011', 'pt', 'Feliz Ano Novo', 'Desejo um 2027 cheio de risadas e alegria.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-011', 'id', 'Happy New Year', 'Semoga 2027 penuh tawa dan sukacita.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-011', 'fr', 'Bonne année', 'Je vous souhaite une année 2027 pleine de rires et de joie.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-011', 'th', 'แฮปปี้นิวเยียร์', 'ขอให้ปี 2027 เต็มไปด้วยเสียงหัวเราะและความสุข')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-011', 'hi', 'नववर्ष की शुभकामनाएँ', 'आपका 2027 हँसी और आनंद से भरा हो।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('new-year-011', 'background', null, '/cards/theme-ny-fireworks.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('new-year-012', 'new-year', '{"theme":"flowers","palette":["#EEE6FF","#B79CFF","#F6A6C9"],"seed":2739974}'::jsonb, '{"font":"gowun","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'new-year')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('new-year-012', 'ko', '새해 첫날', '새해 첫 햇살처럼 반짝이는 하루 되세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-012', 'en', 'New Year''s Day', 'May your first day shine like the year''s first sunrise.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-012', 'ja', '元日', '初日の出のように輝く一日を。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-012', 'zh', '元旦快乐', '愿你的第一天像新年第一缕阳光一样闪耀。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-012', 'es', 'Día de Año Nuevo', 'Que tu primer día brille como el primer amanecer del año.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-012', 'vi', 'Ngày đầu năm mới', 'Chúc ngày đầu tiên rạng rỡ như ánh bình minh đầu năm.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-012', 'pt', 'Primeiro dia do ano', 'Que seu primeiro dia brilhe como o primeiro nascer do sol do ano.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-012', 'id', 'Hari pertama tahun baru', 'Semoga hari pertamamu bersinar seperti matahari pertama tahun ini.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-012', 'fr', 'Jour de l’An', 'Que votre premier jour brille comme le premier lever de soleil.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-012', 'th', 'วันขึ้นปีใหม่', 'ขอให้วันแรกสดใสเหมือนแสงแรกของปี')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-012', 'hi', 'नए साल का पहला दिन', 'आपका पहला दिन साल के पहले सूर्योदय जैसा चमके।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('new-year-012', 'background', null, '/cards/theme-ny-hanok.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('new-year-013', 'new-year', '{"theme":"golden","palette":["#FFF6DC","#F2C14E","#B8860B"],"seed":2747893}'::jsonb, '{"font":"jua","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'new-year')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('new-year-013', 'ko', '만사형통', '정미년 한 해, 모든 일이 뜻대로 되시길.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-013', 'en', 'May All Go Well', 'May everything go your way this year.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-013', 'ja', '万事順調', '今年一年、すべてが思いどおりになりますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-013', 'zh', '万事如意', '祝你丁未年事事顺心。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-013', 'es', 'Que todo vaya bien', 'Que este año todo salga como deseas.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-013', 'vi', 'Mọi sự hanh thông', 'Chúc năm Đinh Mùi mọi việc như ý.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-013', 'pt', 'Que tudo dê certo', 'Que tudo saia como você deseja neste ano.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-013', 'id', 'Semua lancar', 'Semoga semua berjalan sesuai harapan tahun ini.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-013', 'fr', 'Que tout aille bien', 'Que tout se passe comme vous le souhaitez cette année.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-013', 'th', 'ราบรื่นทุกประการ', 'ขอให้ทุกอย่างเป็นไปตามที่หวังในปีนี้')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-013', 'hi', 'सब मंगलमय हो', 'इस साल सब कुछ आपके मन मुताबिक़ हो।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('new-year-013', 'background', null, '/cards/theme-ny-peaks.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('new-year-014', 'new-year', '{"theme":"sunrise","palette":["#F9D976","#F39F86","#E9A23B"],"seed":2755812}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'new-year')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('new-year-014', 'ko', '따뜻한 새해', '양털처럼 포근하고 따뜻한 한 해 되세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-014', 'en', 'A Warm New Year', 'May your year be as cozy as soft wool.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-014', 'ja', '温かい新年', '羊毛のようにふんわり温かな一年を。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-014', 'zh', '温暖的新年', '愿你的一年像羊毛一样柔软温暖。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-014', 'es', 'Un Año Nuevo cálido', 'Que tu año sea tan acogedor como la lana suave.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-014', 'vi', 'Năm mới ấm áp', 'Chúc một năm êm ái, ấm áp như lông cừu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-014', 'pt', 'Um Ano Novo aconchegante', 'Que seu ano seja macio e quentinho como lã.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-014', 'id', 'Tahun baru yang hangat', 'Semoga tahunmu selembut dan sehangat bulu domba.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-014', 'fr', 'Une année douce et chaleureuse', 'Que votre année soit douce comme la laine.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-014', 'th', 'ปีใหม่อบอุ่น', 'ขอให้ปีนี้นุ่มนวลและอบอุ่นเหมือนขนแกะ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-014', 'hi', 'गरमाहट भरा नया साल', 'आपका साल मुलायम ऊन जैसा आरामदायक हो।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('new-year-014', 'background', null, '/cards/theme-ny-lanterns2.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('valentines-001', 'valentines', '{"theme":"hearts","palette":["#FFE8EE","#FF8FAB","#E63E6D"],"seed":2763731}'::jsonb, '{"font":"jua","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, true, null, 'valentines')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('valentines-001', 'ko', '해피 발렌타인데이', '달콤한 사랑이 가득한 하루 되세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-001', 'en', 'Happy Valentine''s Day', 'Wishing you a day full of sweet love.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-001', 'ja', 'ハッピーバレンタイン', '甘い愛でいっぱいの一日を。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-001', 'zh', '情人节快乐', '愿你拥有充满甜蜜爱意的一天。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-001', 'es', 'Feliz San Valentín', 'Te deseo un día lleno de amor dulce.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-001', 'vi', 'Valentine hạnh phúc', 'Chúc bạn một ngày ngập tràn yêu thương ngọt ngào.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-001', 'pt', 'Feliz Dia dos Namorados', 'Que seu dia seja cheio de amor doce.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-001', 'id', 'Selamat Hari Valentine', 'Semoga harimu penuh cinta yang manis.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-001', 'fr', 'Joyeuse Saint-Valentin', 'Je te souhaite une journée pleine de tendresse.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-001', 'th', 'สุขสันต์วันวาเลนไทน์', 'ขอให้วันนี้เต็มไปด้วยความรักแสนหวาน')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-001', 'hi', 'वैलेंटाइन डे मुबारक', 'आपका दिन मीठे प्यार से भरा हो।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('valentines-001', 'background', null, '/cards/theme-valentine-roses.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-03 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('valentines-002', 'valentines', '{"theme":"flowers","palette":["#FFF1D6","#FFC857","#F28C8C"],"seed":2771650}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, true, null, 'valentines')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('valentines-002', 'ko', '사랑해요', '당신이 있어 매일이 행복해요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-002', 'en', 'I Love You', 'Every day is happy because of you.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-002', 'ja', '愛してる', 'あなたがいるから毎日が幸せ。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-002', 'zh', '我爱你', '因为有你，每天都很幸福。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-002', 'es', 'Te quiero', 'Cada día es feliz gracias a ti.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-002', 'vi', 'Anh yêu em', 'Có em, mỗi ngày đều hạnh phúc.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-002', 'pt', 'Eu te amo', 'Todo dia é feliz por sua causa.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-002', 'id', 'Aku sayang kamu', 'Setiap hari bahagia karena ada kamu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-002', 'fr', 'Je t’aime', 'Chaque jour est heureux grâce à toi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-002', 'th', 'รักนะ', 'มีเธอแล้วทุกวันมีความสุข')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-002', 'hi', 'आपसे बहुत प्यार है', 'आपकी वजह से हर दिन खुशनुमा है।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('valentines-002', 'background', null, '/cards/theme-valentine-ribbon.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-03 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('valentines-003', 'valentines', '{"theme":"hearts","palette":["#FFE8EE","#FF8FAB","#E63E6D"],"seed":2779569}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'valentines')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('valentines-003', 'ko', '나의 발렌타인', '내 마음을 초콜릿에 담아 보내요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-003', 'en', 'Be My Valentine', 'Sending my heart wrapped in chocolate.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-003', 'ja', '私のバレンタイン', '気持ちをチョコレートに込めて贈ります。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-003', 'zh', '做我的情人', '把我的心意包进巧克力送给你。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-003', 'es', 'Sé mi San Valentín', 'Te envío mi corazón envuelto en chocolate.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-003', 'vi', 'Valentine của anh', 'Gửi trái tim mình trong thanh sô-cô-la.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-003', 'pt', 'Seja meu amor', 'Envio meu coração embrulhado em chocolate.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-003', 'id', 'Jadilah Valentine-ku', 'Kukirim hatiku terbungkus cokelat.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-003', 'fr', 'Sois ma Valentine', 'Je t’envoie mon cœur enrobé de chocolat.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-003', 'th', 'เป็นวาเลนไทน์ของฉันนะ', 'ส่งหัวใจห่อด้วยช็อกโกแลตมาให้')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-003', 'hi', 'मेरे वैलेंटाइन बनो', 'चॉकलेट में लपेटकर अपना दिल भेज रहे हैं।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('valentines-003', 'background', null, '/cards/theme-valentines2-chocolate.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('valentines-004', 'valentines', '{"theme":"golden","palette":["#2B2116","#E9A23B","#FFD27A"],"seed":2787488}'::jsonb, '{"font":"noto-sans","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'valentines')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('valentines-004', 'ko', '달콤한 하루', '초콜릿보다 달콤한 하루 보내세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-004', 'en', 'A Sweet Day', 'Have a day sweeter than chocolate.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-004', 'ja', '甘い一日', 'チョコレートより甘い一日を過ごしてね。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-004', 'zh', '甜蜜的一天', '祝你度过比巧克力还甜的一天。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-004', 'es', 'Un día dulce', 'Que tengas un día más dulce que el chocolate.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-004', 'vi', 'Một ngày ngọt ngào', 'Chúc bạn một ngày ngọt hơn sô-cô-la.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-004', 'pt', 'Um dia doce', 'Tenha um dia mais doce que chocolate.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-004', 'id', 'Hari yang manis', 'Semoga harimu lebih manis dari cokelat.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-004', 'fr', 'Une douce journée', 'Passe une journée plus douce que le chocolat.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-004', 'th', 'วันแสนหวาน', 'ขอให้วันนี้หวานกว่าช็อกโกแลต')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-004', 'hi', 'मीठा दिन', 'आपका दिन चॉकलेट से भी मीठा हो।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('valentines-004', 'background', null, '/cards/theme-valentines2-rose.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('valentines-005', 'valentines', '{"theme":"hearts","palette":["#FFE8EE","#FF8FAB","#E63E6D"],"seed":2795407}'::jsonb, '{"font":"gowun","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'valentines')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('valentines-005', 'ko', '고마운 당신에게', '늘 곁에 있어 줘서 고마워요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-005', 'en', 'To You, with Thanks', 'Thank you for always being by my side.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-005', 'ja', 'ありがとうを込めて', 'いつもそばにいてくれてありがとう。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-005', 'zh', '感谢有你', '谢谢你一直陪在我身边。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-005', 'es', 'Para ti, con gratitud', 'Gracias por estar siempre a mi lado.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-005', 'vi', 'Gửi người tôi biết ơn', 'Cảm ơn vì luôn ở bên cạnh tôi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-005', 'pt', 'Para você, com gratidão', 'Obrigado por estar sempre ao meu lado.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-005', 'id', 'Untukmu, dengan terima kasih', 'Terima kasih selalu ada di sisiku.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-005', 'fr', 'Avec toute ma gratitude', 'Merci d’être toujours à mes côtés.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-005', 'th', 'ถึงคนที่ขอบคุณ', 'ขอบคุณที่อยู่ข้างกันเสมอ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-005', 'hi', 'आपको धन्यवाद के साथ', 'हमेशा मेरे साथ रहने के लिए शुक्रिया।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('valentines-005', 'background', null, '/cards/theme-valentines2-macarons.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('valentines-006', 'valentines', '{"theme":"flowers","palette":["#EEE6FF","#B79CFF","#F6A6C9"],"seed":2803326}'::jsonb, '{"font":"jua","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'valentines')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('valentines-006', 'ko', '사랑을 전해요', '오늘은 마음을 표현하는 날이에요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-006', 'en', 'Sending Love', 'Today is the day to share what is in your heart.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-006', 'ja', '愛を届けます', '今日は気持ちを伝える日です。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-006', 'zh', '传递爱意', '今天是表达心意的日子。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-006', 'es', 'Te envío amor', 'Hoy es el día de decir lo que sientes.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-006', 'vi', 'Gửi yêu thương', 'Hôm nay là ngày bày tỏ tấm lòng.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-006', 'pt', 'Enviando amor', 'Hoje é dia de mostrar o que sente.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-006', 'id', 'Kukirim cinta', 'Hari ini saatnya mengungkapkan isi hati.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-006', 'fr', 'Je t’envoie de l’amour', 'Aujourd’hui, on dit ce qu’on a sur le cœur.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-006', 'th', 'ส่งความรัก', 'วันนี้เป็นวันบอกความในใจ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-006', 'hi', 'प्यार भेज रहे हैं', 'आज दिल की बात कहने का दिन है।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('valentines-006', 'background', null, '/cards/theme-valentines2-balloons.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('valentines-007', 'valentines', '{"theme":"hearts","palette":["#FFE8EE","#FF8FAB","#E63E6D"],"seed":2811245}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'valentines')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('valentines-007', 'ko', '영원히 함께', '앞으로도 오래오래 함께해요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-007', 'en', 'Forever Together', 'Let''s stay together for a long, long time.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-007', 'ja', 'ずっと一緒に', 'これからもずっと一緒にいようね。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-007', 'zh', '永远在一起', '以后也要一直在一起。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-007', 'es', 'Juntos para siempre', 'Sigamos juntos mucho, mucho tiempo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
commit;
