-- HelloCard365 setup 4: card data part 3 of 6 (safe to run again)
begin;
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
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('chuseok-005', 'background', null, '/cards/theme-chuseok2-chestnut.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('chuseok-006', 'chuseok', '{"theme":"night","palette":["#1B1035","#3E2A78","#FFD27A"],"seed":1694666}'::jsonb, '{"font":"jua","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'chuseok')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('chuseok-006', 'ko', '고향 가는 길', '안전하게 다녀오시고 즐거운 시간 보내세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-006', 'en', 'Safe Travels Home', 'Travel safely and enjoy your time back home.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-006', 'ja', 'ふるさとへの道', '気をつけて帰って、楽しい時間を過ごしてね。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-006', 'zh', '回家的路', '一路平安，享受在家乡的时光。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-006', 'es', 'Buen viaje a casa', 'Viaja con cuidado y disfruta tu tiempo en casa.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-006', 'vi', 'Đường về quê', 'Đi đường cẩn thận và vui vẻ khi về nhà nhé.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-006', 'pt', 'Boa viagem para casa', 'Viaje com cuidado e aproveite o tempo em casa.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-006', 'id', 'Perjalanan pulang', 'Hati-hati di jalan dan nikmati waktu di kampung halaman.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-006', 'fr', 'Bon retour à la maison', 'Voyagez prudemment et profitez de votre séjour.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-006', 'th', 'เดินทางกลับบ้าน', 'เดินทางปลอดภัยและมีความสุขที่บ้านนะ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-006', 'hi', 'घर की सुरक्षित यात्रा', 'सुरक्षित यात्रा करें और घर पर अच्छा समय बिताएँ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-006', 'tw', '回家的路', '一路平安，享受在家鄉的時光。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('chuseok-006', 'background', null, '/cards/theme-chuseok2-hanokmoon.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('chuseok-007', 'chuseok', '{"theme":"leaves","palette":["#FFF4E0","#F2A65A","#C0392B"],"seed":1702585}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'chuseok')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('chuseok-007', 'ko', '감사한 한가위', '올 한 해 결실에 감사하는 추석 되세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-007', 'en', 'A Thankful Harvest', 'A holiday to be grateful for this year''s blessings.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-007', 'ja', '感謝の収穫祭', '今年の実りに感謝する休日を。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-007', 'zh', '感恩的丰收', '感恩这一年的收获。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-007', 'es', 'Una cosecha de gratitud', 'Unas fiestas para agradecer las bendiciones del año.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-007', 'vi', 'Mùa gặt biết ơn', 'Một dịp lễ để biết ơn những điều tốt đẹp của năm.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-007', 'pt', 'Uma colheita de gratidão', 'Festas para agradecer as bênçãos do ano.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-007', 'id', 'Panen penuh syukur', 'Hari raya untuk mensyukuri berkah tahun ini.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-007', 'fr', 'Une moisson de gratitude', 'Une fête pour remercier des bienfaits de l’année.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-007', 'th', 'เก็บเกี่ยวความขอบคุณ', 'เทศกาลแห่งการขอบคุณสิ่งดีๆ ตลอดปี')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-007', 'hi', 'आभार भरी फ़सल', 'इस साल के आशीर्वादों के लिए आभार का त्योहार।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-007', 'tw', '感恩的豐收', '感恩這一年的收穫。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('chuseok-007', 'background', null, '/cards/theme-chuseok2-goldfield.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('chuseok-008', 'chuseok', '{"theme":"golden","palette":["#2B2116","#E9A23B","#FFD27A"],"seed":1710504}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'chuseok')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('chuseok-008', 'ko', '달빛처럼 환하게', '추석 보름달처럼 환한 날들이 이어지길.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-008', 'en', 'Bright as the Moonlight', 'May your days shine as bright as the harvest moon.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-008', 'ja', '月明かりのように', '中秋の満月のように明るい日々が続きますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-008', 'zh', '如月光般明亮', '愿你的日子像中秋明月一样明亮。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-008', 'es', 'Brillante como la luna', 'Que tus días brillen como la luna de la cosecha.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-008', 'vi', 'Sáng như ánh trăng', 'Chúc những ngày của bạn sáng như trăng Trung thu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-008', 'pt', 'Brilhante como o luar', 'Que seus dias brilhem como a lua da colheita.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-008', 'id', 'Terang seperti cahaya bulan', 'Semoga hari-harimu terang seperti bulan purnama.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-008', 'fr', 'Lumineux comme la lune', 'Que vos jours brillent comme la lune des moissons.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-008', 'th', 'สว่างดั่งแสงจันทร์', 'ขอให้ทุกวันสดใสเหมือนจันทร์เต็มดวง')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-008', 'hi', 'चाँदनी जैसा उजाला', 'आपके दिन फ़सल के पूरे चाँद जैसे उजले हों।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-008', 'tw', '如月光般明亮', '願你的日子像中秋明月一樣明亮。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('chuseok-008', 'background', null, '/cards/theme-chuseok2-chrysanthemum.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('parents-day-001', 'parents-day', '{"theme":"flowers","palette":["#FFE4EC","#F7A8C0","#E85D8A"],"seed":1718423}'::jsonb, '{"font":"gowun","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, true, null, 'parents-day')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('parents-day-001', 'ko', '어버이 은혜 감사합니다', '낳아 주시고 길러 주신 사랑, 잊지 않겠습니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-001', 'en', 'Thank You, Mom and Dad', 'I will never forget the love that raised me.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-001', 'ja', 'お父さん、お母さん、ありがとう', '育ててくれた愛を、決して忘れません。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-001', 'zh', '谢谢爸爸妈妈', '养育之恩，永远不忘。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-001', 'es', 'Gracias, mamá y papá', 'Nunca olvidaré el amor con que me criaron.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-001', 'vi', 'Cảm ơn bố mẹ', 'Con sẽ không bao giờ quên công ơn dưỡng dục.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-001', 'pt', 'Obrigado, mãe e pai', 'Nunca vou esquecer o amor com que me criaram.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-001', 'id', 'Terima kasih, Ayah dan Ibu', 'Aku tak akan melupakan kasih sayang yang membesarkanku.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-001', 'fr', 'Merci, maman et papa', 'Je n’oublierai jamais l’amour qui m’a fait grandir.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-001', 'th', 'ขอบคุณพ่อแม่', 'จะไม่ลืมความรักที่เลี้ยงดูมา')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-001', 'hi', 'धन्यवाद, माँ और पापा', 'जिस प्यार ने मुझे पाला, वह कभी नहीं भूल सकते।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-001', 'tw', '謝謝爸爸媽媽', '養育之恩，永遠不忘。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('parents-day-001', 'background', null, '/cards/theme-parents-bouquet.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('parents-day-002', 'parents-day', '{"theme":"hearts","palette":["#FFE8EE","#FF8FAB","#E63E6D"],"seed":1726342}'::jsonb, '{"font":"jua","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, true, null, 'parents-day')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('parents-day-002', 'ko', '사랑하는 부모님께', '늘 건강하시고 오래오래 곁에 계셔 주세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-002', 'en', 'To My Dear Parents', 'Please stay healthy and with me for many years.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-002', 'ja', '大好きなお父さん、お母さんへ', 'いつまでも元気で、そばにいてください。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-002', 'zh', '致亲爱的父母', '愿你们健康长寿，永远陪在我身边。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-002', 'es', 'Para mis queridos padres', 'Sigan sanos y conmigo por muchos años.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-002', 'vi', 'Gửi bố mẹ yêu quý', 'Chúc bố mẹ luôn khỏe mạnh và ở bên con thật lâu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-002', 'pt', 'Para meus queridos pais', 'Fiquem com saúde e ao meu lado por muitos anos.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-002', 'id', 'Untuk orang tuaku tersayang', 'Semoga selalu sehat dan bersamaku bertahun-tahun.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-002', 'fr', 'À mes chers parents', 'Restez en bonne santé et près de moi longtemps.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-002', 'th', 'ถึงพ่อแม่ที่รัก', 'ขอให้แข็งแรงและอยู่กับลูกไปนานๆ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-002', 'hi', 'प्यारे माता-पिता के लिए', 'आप स्वस्थ रहें और बरसों तक मेरे साथ रहें।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-002', 'tw', '致親愛的父母', '願你們健康長壽，永遠陪在我身邊。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('parents-day-002', 'background', null, '/cards/theme-parents-garden.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('parents-day-003', 'parents-day', '{"theme":"flowers","palette":["#EEE6FF","#B79CFF","#F6A6C9"],"seed":1734261}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'parents-day')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('parents-day-003', 'ko', '엄마, 사랑해요', '엄마의 따뜻한 사랑이 제 힘이에요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-003', 'en', 'I Love You, Mom', 'Your warm love is my strength.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-003', 'ja', 'お母さん、大好き', 'お母さんの温かい愛が私の力です。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-003', 'zh', '妈妈，我爱你', '您温暖的爱是我的力量。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-003', 'es', 'Te quiero, mamá', 'Tu amor cálido es mi fuerza.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-003', 'vi', 'Con yêu mẹ', 'Tình yêu ấm áp của mẹ là sức mạnh của con.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-003', 'pt', 'Te amo, mãe', 'Seu amor carinhoso é a minha força.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-003', 'id', 'Aku sayang Ibu', 'Kasih sayang Ibu yang hangat adalah kekuatanku.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-003', 'fr', 'Je t’aime, maman', 'Ton amour si tendre est ma force.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-003', 'th', 'รักแม่นะ', 'ความรักอบอุ่นของแม่คือพลังของลูก')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-003', 'hi', 'माँ, आपसे बहुत प्यार है', 'आपका स्नेह ही मेरी ताक़त है।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-003', 'tw', '媽媽，我愛你', '您溫暖的愛是我的力量。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('parents-day-003', 'background', null, '/cards/theme-parents-day2-letter.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('parents-day-004', 'parents-day', '{"theme":"watercolor","palette":["#FDF2E9","#F8C8A8","#A8D8EA"],"seed":1742180}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'parents-day')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('parents-day-004', 'ko', '아빠, 고마워요', '언제나 든든한 아빠가 있어 행복해요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-004', 'en', 'Thank You, Dad', 'I am so happy to have you always by my side.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-004', 'ja', 'お父さん、ありがとう', '頼もしいお父さんがいて幸せです。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-004', 'zh', '爸爸，谢谢您', '有您一直在身边，我很幸福。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-004', 'es', 'Gracias, papá', 'Qué feliz soy de tenerte siempre a mi lado.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-004', 'vi', 'Cảm ơn bố', 'Con thật hạnh phúc vì luôn có bố bên cạnh.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-004', 'pt', 'Obrigado, pai', 'Que feliz sou por ter você sempre ao meu lado.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-004', 'id', 'Terima kasih, Ayah', 'Aku bahagia selalu ada Ayah di sisiku.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-004', 'fr', 'Merci, papa', 'Je suis si heureux de t’avoir toujours à mes côtés.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-004', 'th', 'ขอบคุณพ่อ', 'ดีใจที่มีพ่ออยู่ข้างๆ เสมอ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-004', 'hi', 'धन्यवाद, पापा', 'आप हमेशा मेरे साथ हैं, इसकी बहुत खुशी है।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-004', 'tw', '爸爸，謝謝您', '有您一直在身邊，我很幸福。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('parents-day-004', 'background', null, '/cards/theme-parents-day2-potwindow.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('parents-day-005', 'parents-day', '{"theme":"flowers","palette":["#FFF1D6","#FFC857","#F28C8C"],"seed":1750099}'::jsonb, '{"font":"noto-sans","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'parents-day')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('parents-day-005', 'ko', '카네이션을 드려요', '감사한 마음을 꽃 한 송이에 담았습니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-005', 'en', 'A Carnation for You', 'My gratitude, wrapped in a single flower.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-005', 'ja', 'カーネーションを贈ります', '感謝の気持ちを一輪の花に込めました。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-005', 'zh', '献上一朵康乃馨', '把感恩的心意装进一朵花里。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-005', 'es', 'Un clavel para ti', 'Mi gratitud, envuelta en una sola flor.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-005', 'vi', 'Tặng bố mẹ đóa cẩm chướng', 'Lòng biết ơn gói trong một đóa hoa.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-005', 'pt', 'Um cravo para você', 'Minha gratidão, embrulhada numa única flor.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-005', 'id', 'Setangkai anyelir untukmu', 'Rasa terima kasihku dalam setangkai bunga.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-005', 'fr', 'Un œillet pour vous', 'Ma gratitude dans une seule fleur.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-005', 'th', 'มอบดอกคาร์เนชันให้', 'ความขอบคุณในดอกไม้หนึ่งดอก')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-005', 'hi', 'आपके लिए एक फूल', 'एक फूल में लिपटा मेरा आभार।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-005', 'tw', '獻上一朵康乃馨', '把感恩的心意裝進一朵花裡。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('parents-day-005', 'background', null, '/cards/theme-parents-day2-basket.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('parents-day-006', 'parents-day', '{"theme":"hearts","palette":["#FFE8EE","#FF8FAB","#E63E6D"],"seed":1758018}'::jsonb, '{"font":"gowun","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'parents-day')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('parents-day-006', 'ko', '부모님 건강하세요', '부모님의 건강과 행복을 늘 기도합니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-006', 'en', 'Stay Healthy, Mom and Dad', 'Always praying for your health and happiness.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-006', 'ja', 'いつまでも元気でいてね', 'お父さんとお母さんの健康と幸せを祈っています。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-006', 'zh', '爸妈身体健康', '一直为你们的健康和幸福祈祷。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-006', 'es', 'Cuídense, mamá y papá', 'Siempre pido por su salud y su felicidad.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-006', 'vi', 'Bố mẹ giữ gìn sức khỏe', 'Con luôn cầu chúc bố mẹ khỏe mạnh, hạnh phúc.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-006', 'pt', 'Cuidem-se, mãe e pai', 'Sempre rezo pela saúde e felicidade de vocês.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-006', 'id', 'Sehat selalu, Ayah dan Ibu', 'Aku selalu mendoakan kesehatan dan kebahagiaan kalian.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-006', 'fr', 'Prenez soin de vous', 'Je prie toujours pour votre santé et votre bonheur.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-006', 'th', 'ขอให้พ่อแม่แข็งแรง', 'อธิษฐานให้พ่อแม่สุขภาพดีและมีความสุขเสมอ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-006', 'hi', 'माँ-पापा, स्वस्थ रहिए', 'आपकी सेहत और खुशी की सदा प्रार्थना है।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-006', 'tw', '爸媽身體健康', '一直為你們的健康和幸福祈禱。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('parents-day-006', 'background', null, '/cards/theme-parents-day2-garden.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('parents-day-007', 'parents-day', '{"theme":"flowers","palette":["#FFE4EC","#F7A8C0","#E85D8A"],"seed":1765937}'::jsonb, '{"font":"jua","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'parents-day')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('parents-day-007', 'ko', '어머니 감사합니다', '어머니의 사랑은 세상에서 가장 큰 선물입니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-007', 'en', 'Thank You, Mother', 'A mother''s love is the greatest gift in the world.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-007', 'ja', 'お母さん、ありがとう', '母の愛は世界でいちばん大きな贈り物です。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-007', 'zh', '谢谢您，妈妈', '母爱是世界上最大的礼物。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-007', 'es', 'Gracias, madre', 'El amor de una madre es el regalo más grande del mundo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-007', 'vi', 'Cảm ơn mẹ', 'Tình mẹ là món quà lớn nhất trên đời.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-007', 'pt', 'Obrigado, mãe', 'O amor de mãe é o maior presente do mundo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-007', 'id', 'Terima kasih, Ibu', 'Kasih ibu adalah hadiah terbesar di dunia.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-007', 'fr', 'Merci, maman', 'L’amour d’une mère est le plus beau cadeau du monde.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-007', 'th', 'ขอบคุณแม่', 'ความรักของแม่คือของขวัญที่ยิ่งใหญ่ที่สุดในโลก')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-007', 'hi', 'धन्यवाद, माँ', 'माँ का प्यार दुनिया का सबसे बड़ा तोहफ़ा है।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-007', 'tw', '謝謝您，媽媽', '母愛是世界上最大的禮物。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('parents-day-007', 'background', null, '/cards/theme-parents-day2-rosestea.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('parents-day-008', 'parents-day', '{"theme":"watercolor","palette":["#F4F1FF","#C7B8F5","#F9C6D3"],"seed":1773856}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'parents-day')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('parents-day-008', 'ko', '아버지 감사합니다', '묵묵히 지켜 주신 사랑에 감사드립니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-008', 'en', 'Thank You, Father', 'Thank you for your quiet, steady love.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-008', 'ja', 'お父さん、ありがとう', '黙って見守ってくれた愛に感謝しています。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-008', 'zh', '谢谢您，爸爸', '感谢您默默守护的爱。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-008', 'es', 'Gracias, padre', 'Gracias por tu amor callado y firme.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-008', 'vi', 'Cảm ơn bố', 'Cảm ơn tình yêu lặng lẽ và vững vàng của bố.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-008', 'pt', 'Obrigado, pai', 'Obrigado pelo seu amor silencioso e firme.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-008', 'id', 'Terima kasih, Ayah', 'Terima kasih atas kasih sayangmu yang tenang dan teguh.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-008', 'fr', 'Merci, papa', 'Merci pour ton amour discret et solide.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-008', 'th', 'ขอบคุณพ่อ', 'ขอบคุณสำหรับความรักที่มั่นคงและเงียบงัน')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-008', 'hi', 'धन्यवाद, पिताजी', 'आपके शांत और अटूट प्यार के लिए धन्यवाद।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-008', 'tw', '謝謝您，爸爸', '感謝您默默守護的愛。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('parents-day-008', 'background', null, '/cards/theme-parents-day2-freesia.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('parents-day-009', 'parents-day', '{"theme":"flowers","palette":["#EEE6FF","#B79CFF","#F6A6C9"],"seed":1781775}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'parents-day')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('parents-day-009', 'ko', '언제나 고맙습니다', '표현은 서툴러도 마음은 늘 감사합니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-009', 'en', 'Always Thankful', 'I may not say it often, but I am always grateful.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-009', 'ja', 'いつもありがとう', 'なかなか言えないけれど、いつも感謝しています。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-009', 'zh', '一直感谢你们', '虽然不常说出口，但心里一直很感恩。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-009', 'es', 'Siempre agradecido', 'No lo digo a menudo, pero siempre les agradezco.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-009', 'vi', 'Luôn biết ơn', 'Dù ít khi nói ra, con luôn biết ơn bố mẹ.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-009', 'pt', 'Sempre grato', 'Não digo sempre, mas sou sempre grato.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-009', 'id', 'Selalu berterima kasih', 'Meski jarang terucap, aku selalu bersyukur.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-009', 'fr', 'Toujours reconnaissant', 'Je ne le dis pas souvent, mais je vous suis toujours reconnaissant.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-009', 'th', 'ขอบคุณเสมอ', 'อาจไม่ค่อยได้พูด แต่ขอบคุณเสมอ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-009', 'hi', 'सदा आभारी', 'भले ही अक्सर न कहूँ, पर मैं हमेशा आभारी हूँ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-009', 'tw', '一直感謝你們', '雖然不常說出口，但心裡一直很感恩。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('parents-day-009', 'background', null, '/cards/theme-parents-day2-pavilion.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('parents-day-010', 'parents-day', '{"theme":"hearts","palette":["#FFE8EE","#FF8FAB","#E63E6D"],"seed":1789694}'::jsonb, '{"font":"noto-sans","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'parents-day')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('parents-day-010', 'ko', '효도할게요', '앞으로 더 자주 찾아뵙고 웃게 해 드릴게요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-010', 'en', 'I Will Make You Proud', 'I will visit more often and keep you smiling.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-010', 'ja', '親孝行するね', 'これからはもっと会いに行って、笑顔にするね。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-010', 'zh', '我会好好孝顺', '以后会常回家看看，让你们开心。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-010', 'es', 'Los haré sentir orgullosos', 'Los visitaré más y los haré sonreír.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-010', 'vi', 'Con sẽ làm bố mẹ tự hào', 'Con sẽ về thăm nhiều hơn và làm bố mẹ vui.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-010', 'pt', 'Vou deixar vocês orgulhosos', 'Vou visitar mais e fazer vocês sorrirem.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-010', 'id', 'Aku akan membuat kalian bangga', 'Aku akan lebih sering berkunjung dan membuat kalian tersenyum.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-010', 'fr', 'Je vous rendrai fiers', 'Je viendrai plus souvent et je vous ferai sourire.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-010', 'th', 'ลูกจะทำให้ภูมิใจ', 'จะกลับไปหาบ่อยๆ และทำให้พ่อแม่ยิ้ม')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-010', 'hi', 'आपको गर्व होगा', 'मैं अक्सर मिलने आऊँ और आपको मुस्कुराता देखूँ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-010', 'tw', '我會好好孝順', '以後會常回家看看，讓你們開心。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('parents-day-010', 'background', null, '/cards/theme-parents-day2-gift.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('teachers-day-001', 'teachers-day', '{"theme":"flowers","palette":["#FFE4EC","#F7A8C0","#E85D8A"],"seed":1797613}'::jsonb, '{"font":"gowun","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, true, null, 'teachers-day')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-001', 'ko', '스승의 은혜 감사합니다', '선생님 덕분에 오늘의 제가 있습니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-001', 'en', 'Thank You, Teacher', 'Thanks to you, I am who I am today.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-001', 'ja', '先生、ありがとうございます', '先生のおかげで、今の私があります。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-001', 'zh', '感谢恩师', '因为有您，才有今天的我。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-001', 'es', 'Gracias, maestro', 'Gracias a ti, soy quien soy hoy.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-001', 'vi', 'Cảm ơn thầy cô', 'Nhờ thầy cô mà em có được ngày hôm nay.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-001', 'pt', 'Obrigado, professor', 'Graças a você, sou quem sou hoje.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-001', 'id', 'Terima kasih, Guru', 'Berkat Bapak/Ibu Guru, aku menjadi seperti sekarang.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-001', 'fr', 'Merci, cher professeur', 'Grâce à vous, je suis qui je suis aujourd’hui.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-001', 'th', 'ขอบคุณคุณครู', 'เพราะคุณครู หนูจึงมีวันนี้')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-001', 'hi', 'धन्यवाद, गुरुजी', 'आपकी वजह से ही आज मैं जो हूँ, वह हूँ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-001', 'tw', '感謝恩師', '因為有您，才有今天的我。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('teachers-day-001', 'background', null, '/cards/theme-teachers-desk.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('teachers-day-002', 'teachers-day', '{"theme":"watercolor","palette":["#F4F1FF","#C7B8F5","#F9C6D3"],"seed":1805532}'::jsonb, '{"font":"jua","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, true, null, 'teachers-day')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-002', 'ko', '존경하는 선생님께', '가르쳐 주신 모든 것을 마음에 새기겠습니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-002', 'en', 'To My Respected Teacher', 'I will keep everything you taught me in my heart.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-002', 'ja', '尊敬する先生へ', '教えていただいたことを心に刻みます。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-002', 'zh', '致尊敬的老师', '您教给我的一切，我会铭记在心。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-002', 'es', 'Para mi querido maestro', 'Guardaré en mi corazón todo lo que me enseñaste.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-002', 'vi', 'Kính gửi thầy cô', 'Em sẽ khắc ghi mọi điều thầy cô đã dạy.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-002', 'pt', 'Para meu professor querido', 'Vou guardar no coração tudo o que você ensinou.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-002', 'id', 'Untuk guru yang kuhormati', 'Semua yang diajarkan akan kusimpan di hati.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-002', 'fr', 'À mon professeur respecté', 'Je garderai dans mon cœur tout ce que vous m’avez appris.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-002', 'th', 'ถึงคุณครูที่เคารพ', 'จะจดจำทุกสิ่งที่คุณครูสอนไว้ในใจ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-002', 'hi', 'आदरणीय शिक्षक के लिए', 'आपकी सिखाई हर बात सदा दिल में रहेगी।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-002', 'tw', '致尊敬的老師', '您教給我的一切，我會銘記在心。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('teachers-day-002', 'background', null, '/cards/theme-teachers-sprout.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('teachers-day-003', 'teachers-day', '{"theme":"nature","palette":["#CDEFD8","#7CC49A","#3E8E63"],"seed":1813451}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'teachers-day')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-003', 'ko', '선생님, 감사합니다', '따뜻한 가르침에 진심으로 감사드립니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-003', 'en', 'Thank You So Much', 'Heartfelt thanks for your warm teaching.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-003', 'ja', '先生、本当にありがとう', '温かいご指導に心から感謝します。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-003', 'zh', '老师，谢谢您', '衷心感谢您温暖的教导。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-003', 'es', 'Muchas gracias', 'Gracias de corazón por tu enseñanza cálida.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-003', 'vi', 'Em cảm ơn thầy cô', 'Chân thành cảm ơn những bài học ấm áp.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-003', 'pt', 'Muito obrigado', 'Obrigado de coração pelos ensinamentos.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-003', 'id', 'Terima kasih banyak', 'Terima kasih tulus atas bimbingan yang hangat.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-003', 'fr', 'Merci beaucoup', 'Merci de tout cœur pour votre enseignement bienveillant.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-003', 'th', 'ขอบคุณมากค่ะคุณครู', 'ขอบคุณจากใจสำหรับคำสอนที่อบอุ่น')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-003', 'hi', 'बहुत-बहुत धन्यवाद', 'आपकी स्नेह भरी शिक्षा के लिए दिल से धन्यवाद।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-003', 'tw', '老師，謝謝您', '衷心感謝您溫暖的教導。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('teachers-day-003', 'background', null, '/cards/theme-teachers-day2-blackboard.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('teachers-day-004', 'teachers-day', '{"theme":"simple","palette":["#FFF8F0","#D8B48A","#8B5E3C"],"seed":1821370}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'teachers-day')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-004', 'ko', '늘 건강하세요, 선생님', '선생님의 건강과 행복을 기원합니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-004', 'en', 'Stay Well, Teacher', 'Wishing you good health and happiness.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-004', 'ja', '先生、お元気で', '先生のご健康とお幸せをお祈りします。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-004', 'zh', '老师，保重身体', '祝您身体健康，生活幸福。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-004', 'es', 'Cuídese mucho, maestro', 'Le deseo salud y felicidad.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-004', 'vi', 'Chúc thầy cô mạnh khỏe', 'Kính chúc thầy cô sức khỏe và hạnh phúc.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-004', 'pt', 'Fique bem, professor', 'Desejo saúde e felicidade.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-004', 'id', 'Sehat selalu, Guru', 'Semoga selalu sehat dan bahagia.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-004', 'fr', 'Portez-vous bien', 'Je vous souhaite santé et bonheur.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-004', 'th', 'ขอให้คุณครูแข็งแรง', 'ขอให้คุณครูสุขภาพดีและมีความสุข')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-004', 'hi', 'गुरुजी, स्वस्थ रहिए', 'आपको उत्तम स्वास्थ्य और खुशियाँ मिलें।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-004', 'tw', '老師，保重身體', '祝您身體健康，生活幸福。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('teachers-day-004', 'background', null, '/cards/theme-teachers-day2-globe.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('teachers-day-005', 'teachers-day', '{"theme":"flowers","palette":["#FFF1D6","#FFC857","#F28C8C"],"seed":1829289}'::jsonb, '{"font":"noto-sans","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'teachers-day')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-005', 'ko', '잊지 않을게요', '선생님과 함께한 시간은 소중한 추억이에요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-005', 'en', 'I Will Never Forget', 'The time with you is a precious memory.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-005', 'ja', '忘れません', '先生と過ごした時間は大切な思い出です。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-005', 'zh', '永远不会忘记', '和您在一起的时光是珍贵的回忆。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-005', 'es', 'Nunca lo olvidaré', 'El tiempo contigo es un recuerdo precioso.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-005', 'vi', 'Em sẽ không quên', 'Những ngày bên thầy cô là kỷ niệm quý giá.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-005', 'pt', 'Nunca vou esquecer', 'O tempo com você é uma lembrança preciosa.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-005', 'id', 'Tak akan kulupakan', 'Waktu bersama Bapak/Ibu Guru adalah kenangan berharga.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-005', 'fr', 'Je n’oublierai jamais', 'Le temps passé avec vous est un souvenir précieux.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-005', 'th', 'จะไม่มีวันลืม', 'ช่วงเวลากับคุณครูคือความทรงจำอันมีค่า')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-005', 'hi', 'कभी नहीं भूलेंगे', 'आपके साथ बिताया समय अनमोल याद है।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-005', 'tw', '永遠不會忘記', '和您在一起的時光是珍貴的回憶。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('teachers-day-005', 'background', null, '/cards/theme-teachers-day2-schoolyard.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('teachers-day-006', 'teachers-day', '{"theme":"watercolor","palette":["#EFFAF4","#A8E6CF","#FFD3B6"],"seed":1837208}'::jsonb, '{"font":"gowun","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'teachers-day')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-006', 'ko', '마음의 등불', '어두울 때 길을 밝혀 주셔서 고맙습니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-006', 'en', 'A Light on My Path', 'Thank you for lighting my way.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-006', 'ja', '心のともしび', '暗いときに道を照らしてくださってありがとうございます。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-006', 'zh', '心中的明灯', '谢谢您在我迷茫时照亮前路。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-006', 'es', 'Una luz en mi camino', 'Gracias por iluminar mi camino.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-006', 'vi', 'Ngọn đèn soi đường', 'Cảm ơn thầy cô đã soi sáng con đường của em.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-006', 'pt', 'Uma luz no caminho', 'Obrigado por iluminar o meu caminho.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-006', 'id', 'Pelita di jalanku', 'Terima kasih telah menerangi jalanku.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-006', 'fr', 'Une lumière sur mon chemin', 'Merci d’avoir éclairé ma route.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-006', 'th', 'แสงสว่างนำทาง', 'ขอบคุณที่ส่องทางให้เสมอ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-006', 'hi', 'मेरी राह का दीपक', 'मेरा रास्ता रोशन करने के लिए धन्यवाद।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-006', 'tw', '心中的明燈', '謝謝您在我迷茫時照亮前路。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('teachers-day-006', 'background', null, '/cards/theme-teachers-day2-window.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('teachers-day-007', 'teachers-day', '{"theme":"nature","palette":["#CDEFD8","#7CC49A","#3E8E63"],"seed":1845127}'::jsonb, '{"font":"jua","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'teachers-day')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-007', 'ko', '감사의 꽃을 드려요', '작은 꽃에 큰 감사를 담았습니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-007', 'en', 'Flowers of Thanks', 'A small flower with great thanks.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-007', 'ja', '感謝の花を', '小さな花に大きな感謝を込めました。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-007', 'zh', '献上感恩之花', '小小的花，满满的感谢。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-007', 'es', 'Flores de gratitud', 'Una flor pequeña con un gran gracias.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-007', 'vi', 'Đóa hoa tri ân', 'Đóa hoa nhỏ với lòng biết ơn lớn.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-007', 'pt', 'Flores de gratidão', 'Uma flor pequena com um grande obrigado.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-007', 'id', 'Bunga tanda terima kasih', 'Bunga kecil dengan terima kasih yang besar.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-007', 'fr', 'Des fleurs pour dire merci', 'Une petite fleur pour un grand merci.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-007', 'th', 'ดอกไม้แห่งความขอบคุณ', 'ดอกไม้เล็กๆ กับความขอบคุณที่ยิ่งใหญ่')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-007', 'hi', 'आभार के फूल', 'छोटा सा फूल, बड़ा सा धन्यवाद।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-007', 'tw', '獻上感恩之花', '小小的花，滿滿的感謝。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('teachers-day-007', 'background', null, '/cards/theme-teachers-day2-bouquet.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('teachers-day-008', 'teachers-day', '{"theme":"simple","palette":["#FFF8F0","#D8B48A","#8B5E3C"],"seed":1853046}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'teachers-day')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-008', 'ko', '최고의 선생님', '선생님은 제 인생의 최고의 선생님이에요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-008', 'en', 'The Best Teacher', 'You are the best teacher of my life.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-008', 'ja', '最高の先生', '先生は私の人生で最高の先生です。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-008', 'zh', '最好的老师', '您是我人生中最好的老师。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-008', 'es', 'El mejor maestro', 'Eres el mejor maestro de mi vida.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-008', 'vi', 'Người thầy tuyệt vời nhất', 'Thầy cô là người thầy tuyệt vời nhất đời em.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-008', 'pt', 'O melhor professor', 'Você é o melhor professor da minha vida.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-008', 'id', 'Guru terbaik', 'Bapak/Ibu adalah guru terbaik dalam hidupku.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-008', 'fr', 'Le meilleur professeur', 'Vous êtes le meilleur professeur de ma vie.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-008', 'th', 'คุณครูที่ดีที่สุด', 'คุณครูคือครูที่ดีที่สุดในชีวิต')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-008', 'hi', 'सबसे अच्छे शिक्षक', 'आप मेरे जीवन के सबसे अच्छे शिक्षक हैं।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-008', 'tw', '最好的老師', '您是我人生中最好的老師。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('teachers-day-008', 'background', null, '/cards/theme-teachers-day2-pencilcup.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('good-morning-031', 'good-morning', '{"theme":"sunrise","palette":["#FFB36B","#FFDCA8","#FF7E5F"],"seed":1860965}'::jsonb, '{"font":"noto-sans","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('good-morning-031', 'ko', '좋은 아침이에요', '오늘도 당신의 하루를 응원해요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-031', 'en', 'Good Morning', 'Cheering you on today.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-031', 'ja', 'おはようございます', '今日もあなたの一日を応援しています。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-031', 'zh', '早上好', '今天也为你加油。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-031', 'es', 'Buenos días', 'Hoy también te estoy animando.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-031', 'vi', 'Chào buổi sáng', 'Hôm nay mình vẫn cổ vũ bạn.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-031', 'pt', 'Bom dia', 'Hoje também estou torcendo por você.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-031', 'id', 'Selamat pagi', 'Hari ini pun aku mendukungmu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-031', 'fr', 'Bonjour', 'Aujourd’hui encore, je vous encourage.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-031', 'th', 'สวัสดีตอนเช้า', 'วันนี้ก็เป็นกำลังใจให้นะ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-031', 'hi', 'सुप्रभात', 'आज भी आपके लिए ढेरों शुभकामनाएँ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-031', 'tw', '早安', '今天也為你加油。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('good-morning-031', 'background', null, '/cards/good-morning-001.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('good-morning-032', 'good-morning', '{"theme":"coffee","palette":["#FBEBD9","#D9A97A","#6E4127"],"seed":1868884}'::jsonb, '{"font":"gowun","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('good-morning-032', 'ko', '상쾌한 출발', '맑은 마음으로 힘찬 하루 시작하세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-032', 'en', 'A Fresh Start', 'Start a bright day with a clear mind.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-032', 'ja', 'さわやかなスタート', '澄んだ心で元気な一日を始めましょう。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-032', 'zh', '清新的开始', '带着清澈的心，开始元气满满的一天。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-032', 'es', 'Un comienzo fresco', 'Empieza un día luminoso con la mente clara.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-032', 'vi', 'Khởi đầu tươi mới', 'Bắt đầu ngày mới với tâm trí trong trẻo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-032', 'pt', 'Um começo fresco', 'Comece um dia luminoso com a mente leve.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-032', 'id', 'Awal yang segar', 'Mulai hari yang cerah dengan pikiran jernih.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-032', 'fr', 'Un départ tout frais', 'Commencez une belle journée l’esprit clair.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-032', 'th', 'เริ่มต้นอย่างสดชื่น', 'เริ่มวันใหม่ด้วยใจที่แจ่มใส')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-032', 'hi', 'ताज़ा शुरुआत', 'साफ़ मन से उजले दिन की शुरुआत करें।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-032', 'tw', '清新的開始', '帶著清澈的心，開始元氣滿滿的一天。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('good-morning-032', 'background', null, '/cards/good-morning-002.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('good-morning-033', 'good-morning', '{"theme":"flowers","palette":["#EEE6FF","#B79CFF","#F6A6C9"],"seed":1876803}'::jsonb, '{"font":"jua","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('good-morning-033', 'ko', '아침 햇살처럼', '당신의 하루가 환하게 빛나길.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-033', 'en', 'Like the Morning Sun', 'May your day shine brightly.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-033', 'ja', '朝日のように', 'あなたの一日が明るく輝きますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-033', 'zh', '像朝阳一样', '愿你的一天明亮闪耀。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-033', 'es', 'Como el sol de la mañana', 'Que tu día brille con fuerza.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-033', 'vi', 'Như nắng ban mai', 'Chúc ngày của bạn rạng rỡ.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-033', 'pt', 'Como o sol da manhã', 'Que seu dia brilhe bastante.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-033', 'id', 'Seperti mentari pagi', 'Semoga harimu bersinar terang.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-033', 'fr', 'Comme le soleil du matin', 'Que votre journée rayonne.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-033', 'th', 'ดั่งแสงตะวันยามเช้า', 'ขอให้วันนี้สว่างสดใส')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-033', 'hi', 'सुबह के सूरज जैसा', 'आपका दिन खूब चमकता रहे।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-033', 'tw', '像朝陽一樣', '願你的一天明亮閃耀。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('good-morning-033', 'background', null, '/cards/good-morning-003.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('good-morning-034', 'good-morning', '{"theme":"nature","palette":["#D7ECFF","#8FC1E8","#4E8C5E"],"seed":1884722}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('good-morning-034', 'ko', '좋은 아침입니다', '따뜻한 아침 식사 꼭 챙기세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-034', 'en', 'Good Morning!', 'Do not forget a warm breakfast.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-034', 'ja', 'おはようございます', '温かい朝ごはんを忘れずにね。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-034', 'zh', '早上好！', '别忘了吃一顿热乎乎的早餐。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-034', 'es', '¡Buenos días!', 'No olvides un desayuno calentito.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-034', 'vi', 'Chào buổi sáng!', 'Đừng quên bữa sáng nóng hổi nhé.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-034', 'pt', 'Bom dia!', 'Não esqueça um café da manhã quentinho.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-034', 'id', 'Selamat pagi!', 'Jangan lupa sarapan yang hangat ya.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-034', 'fr', 'Bonjour !', 'N’oubliez pas un bon petit-déjeuner chaud.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-034', 'th', 'อรุณสวัสดิ์', 'อย่าลืมทานอาหารเช้าอุ่นๆ นะ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-034', 'hi', 'सुप्रभात!', 'गरम नाश्ता करना न भूलें।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-034', 'tw', '早安！', '別忘了吃一頓熱乎乎的早餐。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('good-morning-034', 'background', null, '/cards/good-morning-004.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('good-morning-035', 'good-morning', '{"theme":"watercolor","palette":["#F4F1FF","#C7B8F5","#F9C6D3"],"seed":1892641}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('good-morning-035', 'ko', '기분 좋은 시작', '웃는 얼굴로 하루를 열어요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-035', 'en', 'A Happy Start', 'Open the day with a smile.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-035', 'ja', '気持ちのいい始まり', '笑顔で一日を始めましょう。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-035', 'zh', '美好的开始', '用微笑开启新的一天。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-035', 'es', 'Un buen comienzo', 'Abre el día con una sonrisa.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-035', 'vi', 'Khởi đầu vui vẻ', 'Mở đầu ngày mới bằng nụ cười.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-035', 'pt', 'Um bom começo', 'Abra o dia com um sorriso.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-035', 'id', 'Awal yang ceria', 'Buka hari dengan senyuman.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-035', 'fr', 'Un joyeux début', 'Ouvrez la journée avec un sourire.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-035', 'th', 'เริ่มวันอย่างมีความสุข', 'เปิดวันใหม่ด้วยรอยยิ้ม')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-035', 'hi', 'खुशनुमा शुरुआत', 'मुस्कान के साथ दिन की शुरुआत करें।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-035', 'tw', '美好的開始', '用微笑開啟新的一天。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('good-morning-035', 'background', null, '/cards/good-morning-005.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('good-morning-036', 'good-morning', '{"theme":"sea","palette":["#D8F1FF","#7FC8F8","#2E86C1"],"seed":1900560}'::jsonb, '{"font":"noto-sans","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('good-morning-036', 'ko', '좋은 아침', '오늘도 좋은 일이 생길 거예요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-036', 'en', 'Good Morning', 'Something good will happen today.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-036', 'ja', 'おはよう', '今日もきっといいことがありますよ。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-036', 'zh', '早安', '今天一定会有好事发生。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-036', 'es', 'Buenos días', 'Hoy va a pasar algo bueno.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-036', 'vi', 'Chào buổi sáng', 'Hôm nay sẽ có điều tốt đẹp đến.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-036', 'pt', 'Bom dia', 'Hoje vai acontecer algo bom.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-036', 'id', 'Selamat pagi', 'Hari ini akan ada hal baik.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-036', 'fr', 'Bonjour', 'Quelque chose de bien va arriver aujourd’hui.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-036', 'th', 'สวัสดีตอนเช้า', 'วันนี้จะมีเรื่องดีๆ เกิดขึ้นแน่นอน')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-036', 'hi', 'सुप्रभात', 'आज कुछ अच्छा ज़रूर होगा।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-036', 'tw', '早安', '今天一定會有好事發生。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('good-morning-036', 'background', null, '/cards/good-morning-001.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('good-morning-037', 'good-morning', '{"theme":"sunrise","palette":["#FFB36B","#FFDCA8","#FF7E5F"],"seed":1908479}'::jsonb, '{"font":"gowun","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('good-morning-037', 'ko', '반가운 아침입니다', '밤새 편히 주무셨나요? 좋은 하루 되세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-037', 'en', 'Good Morning to You', 'Did you sleep well? Have a lovely day.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-037', 'ja', 'おはようございます', 'よく眠れましたか？素敵な一日を。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-037', 'zh', '早上好呀', '昨晚睡得好吗？祝你今天愉快。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-037', 'es', 'Buenos días para ti', '¿Dormiste bien? Que tengas un lindo día.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-037', 'vi', 'Chào bạn buổi sáng', 'Đêm qua ngủ ngon chứ? Chúc một ngày đẹp.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-037', 'pt', 'Bom dia para você', 'Dormiu bem? Tenha um dia lindo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-037', 'id', 'Selamat pagi untukmu', 'Tidurnya nyenyak? Semoga harimu indah.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-037', 'fr', 'Bien le bonjour', 'Bien dormi ? Belle journée à vous.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-037', 'th', 'อรุณสวัสดิ์นะ', 'เมื่อคืนหลับสบายไหม ขอให้วันนี้น่ารัก')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-037', 'hi', 'आपको सुप्रभात', 'अच्छी नींद आई? आपका दिन सुहाना हो।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-037', 'tw', '早安呀', '昨晚睡得好嗎？祝你今天愉快。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('good-morning-037', 'background', null, '/cards/good-morning-001.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('good-morning-038', 'good-morning', '{"theme":"coffee","palette":["#FBEBD9","#D9A97A","#6E4127"],"seed":1916398}'::jsonb, '{"font":"jua","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('good-morning-038', 'ko', '산뜻한 하루 되세요', '가벼운 마음으로 즐겁게 보내세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-038', 'en', 'Have a Bright Day', 'Enjoy the day with a light heart.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-038', 'ja', '軽やかな一日を', '軽い気持ちで楽しく過ごしてね。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-038', 'zh', '轻松的一天', '带着轻松的心情，开心度过今天。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-038', 'es', 'Que tengas un día luminoso', 'Disfruta el día con el corazón ligero.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-038', 'vi', 'Một ngày tươi sáng', 'Tận hưởng ngày mới với lòng nhẹ nhõm.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-038', 'pt', 'Tenha um dia luminoso', 'Aproveite o dia de coração leve.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-038', 'id', 'Semoga harimu cerah', 'Nikmati hari dengan hati yang ringan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-038', 'fr', 'Une journée lumineuse', 'Profitez de la journée le cœur léger.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-038', 'th', 'ขอให้วันนี้สดใส', 'สนุกกับวันนี้ด้วยใจที่เบาสบาย')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-038', 'hi', 'उजला दिन हो', 'हल्के मन से दिन का आनंद लें।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-038', 'tw', '輕鬆的一天', '帶著輕鬆的心情，開心度過今天。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('good-morning-038', 'background', null, '/cards/good-morning-002.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('good-morning-039', 'good-morning', '{"theme":"flowers","palette":["#EEE6FF","#B79CFF","#F6A6C9"],"seed":1924317}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('good-morning-039', 'ko', '오늘 아침도 감사해요', '새 하루를 선물받은 것에 감사합니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-039', 'en', 'Thankful This Morning', 'Grateful for the gift of a new day.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-039', 'ja', '今朝もありがとう', '新しい一日をもらえたことに感謝します。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-039', 'zh', '感谢今天的早晨', '感谢又收到新的一天这份礼物。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-039', 'es', 'Agradecido esta mañana', 'Gracias por el regalo de un nuevo día.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-039', 'vi', 'Biết ơn buổi sáng nay', 'Cảm ơn món quà là một ngày mới.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-039', 'pt', 'Grato nesta manhã', 'Obrigado pelo presente de um novo dia.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-039', 'id', 'Bersyukur pagi ini', 'Terima kasih atas hadiah hari yang baru.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-039', 'fr', 'Reconnaissant ce matin', 'Merci pour le cadeau d’une nouvelle journée.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-039', 'th', 'ขอบคุณเช้านี้', 'ขอบคุณสำหรับของขวัญคือวันใหม่')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-039', 'hi', 'आज सुबह आभार', 'नए दिन के उपहार के लिए आभार।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-039', 'tw', '感謝今天的早晨', '感謝又收到新的一天這份禮物。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('good-morning-039', 'background', null, '/cards/good-morning-003.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('good-morning-040', 'good-morning', '{"theme":"nature","palette":["#D7ECFF","#8FC1E8","#4E8C5E"],"seed":1932236}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('good-morning-040', 'ko', '좋은 아침이에요', '꽃향기처럼 향기로운 하루 되세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-040', 'en', 'Good Morning', 'May your day be as sweet as flowers.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-040', 'ja', 'おはようございます', '花の香りのように素敵な一日を。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-040', 'zh', '早上好', '愿你的一天像花香一样美好。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-040', 'es', 'Buenos días', 'Que tu día sea tan dulce como las flores.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-040', 'vi', 'Chào buổi sáng', 'Chúc ngày của bạn ngọt ngào như hương hoa.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-040', 'pt', 'Bom dia', 'Que seu dia seja doce como as flores.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-040', 'id', 'Selamat pagi', 'Semoga harimu seharum bunga.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-040', 'fr', 'Bonjour', 'Que votre journée soit douce comme les fleurs.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-040', 'th', 'สวัสดีตอนเช้า', 'ขอให้วันนี้หอมหวานเหมือนดอกไม้')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-040', 'hi', 'सुप्रभात', 'आपका दिन फूलों जैसा मधुर हो।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-040', 'tw', '早安', '願你的一天像花香一樣美好。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('good-morning-040', 'background', null, '/cards/good-morning-004.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('good-day-011', 'good-day', '{"theme":"sunrise","palette":["#F9D976","#F39F86","#E9A23B"],"seed":1940155}'::jsonb, '{"font":"noto-sans","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('good-day-011', 'ko', '좋은 하루 보내세요', '마음 따뜻한 일이 가득하길 바라요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-011', 'en', 'Have a Lovely Day', 'May your day be full of heartwarming moments.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-011', 'ja', '素敵な一日を', '心温まることがたくさんありますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-011', 'zh', '祝你今天愉快', '愿你今天充满温暖的时刻。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-011', 'es', 'Que tengas un lindo día', 'Que tu día esté lleno de momentos que alegren el corazón.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-011', 'vi', 'Chúc một ngày dễ thương', 'Chúc ngày của bạn đầy những khoảnh khắc ấm lòng.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-011', 'pt', 'Tenha um lindo dia', 'Que seu dia seja cheio de momentos que aquecem o coração.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-011', 'id', 'Semoga harimu indah', 'Semoga harimu penuh momen yang menghangatkan hati.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-011', 'fr', 'Belle journée à vous', 'Une journée pleine de moments qui réchauffent le cœur.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-011', 'th', 'ขอให้เป็นวันที่น่ารัก', 'ขอให้วันนี้เต็มไปด้วยช่วงเวลาที่อบอุ่นใจ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-011', 'hi', 'सुहाना दिन हो', 'आपका दिन दिल छू लेने वाले पलों से भरा हो।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-011', 'tw', '祝你今天愉快', '願你今天充滿溫暖的時刻。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('good-day-011', 'background', null, '/cards/good-day-001.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('good-day-012', 'good-day', '{"theme":"flowers","palette":["#EEE6FF","#B79CFF","#F6A6C9"],"seed":1948074}'::jsonb, '{"font":"gowun","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('good-day-012', 'ko', '오늘도 행복하게', '작은 일에도 감사하는 하루 되세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-012', 'en', 'Happy Today', 'Find joy in the little things today.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-012', 'ja', '今日も幸せに', '小さなことにも感謝する一日を。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-012', 'zh', '今天也幸福', '在小事中找到快乐。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-012', 'es', 'Feliz hoy', 'Encuentra alegría en las cosas pequeñas.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-012', 'vi', 'Hôm nay hạnh phúc', 'Tìm niềm vui trong những điều nhỏ bé.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-012', 'pt', 'Feliz hoje', 'Encontre alegria nas pequenas coisas.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-012', 'id', 'Bahagia hari ini', 'Temukan sukacita dalam hal-hal kecil.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-012', 'fr', 'Heureux aujourd’hui', 'Trouvez de la joie dans les petites choses.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-012', 'th', 'มีความสุขวันนี้', 'หาความสุขจากเรื่องเล็กๆ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-012', 'hi', 'आज खुश रहें', 'आज छोटी-छोटी बातों में खुशी ढूँढें।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-012', 'tw', '今天也幸福', '在小事中找到快樂。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('good-day-012', 'background', null, '/cards/good-day-002.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('good-day-013', 'good-day', '{"theme":"watercolor","palette":["#FDF2E9","#F8C8A8","#A8D8EA"],"seed":1955993}'::jsonb, '{"font":"jua","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('good-day-013', 'ko', '힘찬 하루', '오늘 계획하신 일 모두 잘되길.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-013', 'en', 'A Strong Day', 'May everything you planned go well.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-013', 'ja', '元気な一日', '今日の予定がすべてうまくいきますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-013', 'zh', '有力量的一天', '愿你今天的计划都顺利完成。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-013', 'es', 'Un día con fuerza', 'Que todo lo que planeaste salga bien.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-013', 'vi', 'Một ngày mạnh mẽ', 'Chúc mọi kế hoạch hôm nay đều suôn sẻ.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-013', 'pt', 'Um dia forte', 'Que tudo o que você planejou dê certo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-013', 'id', 'Hari yang penuh tenaga', 'Semoga semua rencanamu berjalan lancar.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-013', 'fr', 'Une journée solide', 'Que tout ce que vous avez prévu se passe bien.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-013', 'th', 'วันที่มีพลัง', 'ขอให้ทุกแผนในวันนี้สำเร็จ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-013', 'hi', 'मज़बूत दिन', 'आपकी हर योजना सफल हो।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-013', 'tw', '有力量的一天', '願你今天的計劃都順利完成。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('good-day-013', 'background', null, '/cards/good-day-001.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('good-day-014', 'good-day', '{"theme":"nature","palette":["#D7ECFF","#8FC1E8","#4E8C5E"],"seed":1963912}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
commit;
