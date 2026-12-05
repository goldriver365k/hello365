-- HelloCard365 setup 6: card data part 5 of 6 (safe to run again)
begin;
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
insert into public.card_translations (card_id, language, title, body) values ('valentines-007', 'vi', 'Mãi bên nhau', 'Mình sẽ bên nhau thật lâu nhé.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-007', 'pt', 'Juntos para sempre', 'Vamos ficar juntos por muito, muito tempo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-007', 'id', 'Bersama selamanya', 'Mari terus bersama untuk waktu yang lama.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-007', 'fr', 'Ensemble pour toujours', 'Restons ensemble encore très longtemps.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-007', 'th', 'อยู่ด้วยกันตลอดไป', 'อยู่ด้วยกันไปนานๆ นะ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-007', 'hi', 'हमेशा साथ', 'आइए, बहुत लंबे समय तक साथ रहें।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('valentines-007', 'background', null, '/cards/theme-valentines2-candlelit.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('valentines-008', 'valentines', '{"theme":"golden","palette":["#2B2116","#E9A23B","#FFD27A"],"seed":2819164}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'valentines')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('valentines-008', 'ko', '내 마음 받아 주세요', '작은 선물에 큰 마음을 담았어요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-008', 'en', 'Please Take My Heart', 'A small gift with a big heart inside.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-008', 'ja', '私の気持ち、受け取って', '小さな贈り物に大きな気持ちを込めました。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-008', 'zh', '请收下我的心', '小小的礼物装着大大的心意。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-008', 'es', 'Acepta mi corazón', 'Un pequeño regalo con un gran cariño dentro.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-008', 'vi', 'Hãy nhận trái tim này', 'Món quà nhỏ chứa cả tấm lòng lớn.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-008', 'pt', 'Aceite meu coração', 'Um presente pequeno com um carinho enorme.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-008', 'id', 'Terimalah hatiku', 'Hadiah kecil dengan cinta yang besar.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-008', 'fr', 'Accepte mon cœur', 'Un petit cadeau plein de grand amour.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-008', 'th', 'รับหัวใจฉันไว้นะ', 'ของขวัญเล็กๆ ที่ใส่ใจไว้เต็มเปี่ยม')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-008', 'hi', 'मेरा दिल स्वीकार करें', 'छोटे से तोहफ़े में बड़ा सा दिल।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('valentines-008', 'background', null, '/cards/theme-valentines2-cookies.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('valentines-009', 'valentines', '{"theme":"hearts","palette":["#FFE8EE","#FF8FAB","#E63E6D"],"seed":2827083}'::jsonb, '{"font":"noto-sans","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'valentines')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('valentines-009', 'ko', '우정의 발렌타인', '소중한 친구에게 달콤한 마음을.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-009', 'en', 'A Valentine for a Friend', 'Sweet wishes to a dear friend.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-009', 'ja', '友チョコバレンタイン', '大切な友だちに甘い気持ちを。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-009', 'zh', '友情情人节', '把甜蜜的祝福送给珍贵的朋友。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-009', 'es', 'San Valentín de amistad', 'Dulces deseos para una gran amistad.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-009', 'vi', 'Valentine tình bạn', 'Gửi lời chúc ngọt ngào đến người bạn quý.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-009', 'pt', 'Amizade com carinho', 'Desejos doces para uma amizade querida.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-009', 'id', 'Valentine persahabatan', 'Ucapan manis untuk sahabat tersayang.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-009', 'fr', 'Saint-Valentin entre amis', 'De doux vœux pour une amitié précieuse.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-009', 'th', 'วาเลนไทน์ของเพื่อน', 'ส่งความหวานถึงเพื่อนคนสำคัญ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-009', 'hi', 'दोस्त के लिए वैलेंटाइन', 'प्यारे दोस्त को मीठी शुभकामनाएँ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('valentines-009', 'background', null, '/cards/theme-valentines2-petalheart.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('valentines-010', 'valentines', '{"theme":"flowers","palette":["#FFE4EC","#F7A8C0","#E85D8A"],"seed":2835002}'::jsonb, '{"font":"gowun","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'valentines')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('valentines-010', 'ko', '당신은 나의 행복', '당신 덕분에 웃는 날이 많아요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-010', 'en', 'You Are My Happiness', 'You make me smile so often.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-010', 'ja', 'あなたは私の幸せ', 'あなたのおかげで笑顔の日が増えました。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-010', 'zh', '你是我的幸福', '因为你，我常常微笑。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-010', 'es', 'Eres mi felicidad', 'Gracias a ti sonrío muy a menudo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-010', 'vi', 'Em là hạnh phúc của anh', 'Nhờ có em, anh cười nhiều hơn.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-010', 'pt', 'Você é minha felicidade', 'Você me faz sorrir muitas vezes.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-010', 'id', 'Kamu kebahagiaanku', 'Berkat kamu, aku sering tersenyum.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-010', 'fr', 'Tu es mon bonheur', 'Grâce à toi, je souris si souvent.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-010', 'th', 'เธอคือความสุขของฉัน', 'เพราะเธอ ฉันจึงยิ้มได้บ่อยๆ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-010', 'hi', 'आप ही मेरी खुशी हैं', 'आपकी वजह से चेहरे पर अक्सर मुस्कान आ जाती है।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('valentines-010', 'background', null, '/cards/theme-valentines2-tulipsgift.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('valentines-011', 'valentines', '{"theme":"hearts","palette":["#FFE8EE","#FF8FAB","#E63E6D"],"seed":2842921}'::jsonb, '{"font":"jua","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'valentines')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('valentines-011', 'ko', '사랑 가득 발렌타인', '사랑하는 마음을 가득 담아 보냅니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-011', 'en', 'Valentine''s Love', 'Sending this with all my love.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-011', 'ja', '愛いっぱいのバレンタイン', '愛する気持ちをいっぱい込めて。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-011', 'zh', '满满的爱', '满怀爱意送给你。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-011', 'es', 'Amor de San Valentín', 'Te lo envío con todo mi amor.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-011', 'vi', 'Valentine ngập yêu thương', 'Gửi đến bạn với tất cả yêu thương.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-011', 'pt', 'Amor de namorados', 'Envio com todo o meu amor.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-011', 'id', 'Valentine penuh cinta', 'Kukirim dengan sepenuh cinta.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-011', 'fr', 'Saint-Valentin d’amour', 'Envoyé avec tout mon amour.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-011', 'th', 'วาเลนไทน์แห่งความรัก', 'ส่งมาด้วยความรักเต็มหัวใจ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-011', 'hi', 'वैलेंटाइन का प्यार', 'पूरे प्यार के साथ यह भेज रहे हैं।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('valentines-011', 'background', null, '/cards/theme-valentine-roses.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-03 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('valentines-012', 'valentines', '{"theme":"golden","palette":["#2B2116","#E9A23B","#FFD27A"],"seed":2850840}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'valentines')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('valentines-012', 'ko', '첫 마음 그대로', '처음 만난 날처럼 늘 설레요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-012', 'en', 'Like the First Day', 'You still make my heart flutter.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-012', 'ja', '出会った日のように', '初めて会った日のように、今もときめいています。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-012', 'zh', '初心不变', '就像初次见面那天，依然心动。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-012', 'es', 'Como el primer día', 'Todavía haces latir mi corazón.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-012', 'vi', 'Như ngày đầu gặp gỡ', 'Tim anh vẫn rung động như ngày đầu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-012', 'pt', 'Como no primeiro dia', 'Meu coração ainda dispara por você.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-012', 'id', 'Seperti hari pertama', 'Hatiku masih berdebar seperti dulu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-012', 'fr', 'Comme au premier jour', 'Tu fais toujours battre mon cœur.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-012', 'th', 'เหมือนวันแรกที่พบกัน', 'ยังใจเต้นเหมือนวันแรกเสมอ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-012', 'hi', 'पहले दिन जैसा', 'आज भी आपको देखकर दिल धड़क उठता है।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('valentines-012', 'background', null, '/cards/theme-valentine-ribbon.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-03 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('childrens-day-001', 'childrens-day', '{"theme":"animal","palette":["#FFF5E6","#F4B183","#8B5E3C"],"seed":2858759}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, true, null, 'childrens-day')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-001', 'ko', '어린이날 축하해요', '언제나 밝고 건강하게 자라렴.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-001', 'en', 'Happy Children''s Day', 'Grow up bright and healthy.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-001', 'ja', 'こどもの日おめでとう', 'いつも明るく元気に育ってね。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-001', 'zh', '儿童节快乐', '愿你永远开朗健康地成长。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-001', 'es', 'Feliz Día del Niño', 'Crece siempre alegre y sano.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-001', 'vi', 'Chúc mừng ngày Thiếu nhi', 'Chúc con luôn vui tươi và khỏe mạnh.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-001', 'pt', 'Feliz Dia das Crianças', 'Cresça sempre alegre e saudável.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-001', 'id', 'Selamat Hari Anak', 'Tumbuhlah selalu ceria dan sehat.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-001', 'fr', 'Bonne fête des enfants', 'Grandis toujours joyeux et en bonne santé.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-001', 'th', 'สุขสันต์วันเด็ก', 'ขอให้เติบโตอย่างร่าเริงและแข็งแรง')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-001', 'hi', 'बाल दिवस की शुभकामनाएँ', 'उजले और स्वस्थ बनकर बड़े हो।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('childrens-day-001', 'background', null, '/cards/theme-children-balloons.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-03 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('childrens-day-002', 'childrens-day', '{"theme":"sunrise","palette":["#F9D976","#F39F86","#E9A23B"],"seed":2866678}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, true, null, 'childrens-day')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-002', 'ko', '우리 아이 최고', '네가 있어 우리 집이 늘 환해.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-002', 'en', 'You Are the Best', 'You light up our home.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-002', 'ja', 'うちの子は最高', 'あなたがいるから家の中がいつも明るいよ。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-002', 'zh', '我家宝贝最棒', '有你在，家里总是亮堂堂。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-002', 'es', 'Eres lo mejor', 'Iluminas nuestro hogar.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-002', 'vi', 'Con là nhất', 'Có con, nhà mình luôn rạng rỡ.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-002', 'pt', 'Você é o máximo', 'Você ilumina a nossa casa.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-002', 'id', 'Kamu yang terbaik', 'Kamu menerangi rumah kita.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-002', 'fr', 'Tu es le meilleur', 'Tu illumines notre maison.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-002', 'th', 'ลูกเก่งที่สุด', 'มีหนู บ้านเราสดใสเสมอ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-002', 'hi', 'तुम सबसे अच्छे हो', 'तुमसे हमारा घर रोशन है।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('childrens-day-002', 'background', null, '/cards/theme-children-meadow.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-03 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('childrens-day-003', 'childrens-day', '{"theme":"flowers","palette":["#EEE6FF","#B79CFF","#F6A6C9"],"seed":2874597}'::jsonb, '{"font":"noto-sans","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'childrens-day')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-003', 'ko', '꿈을 응원해', '네가 꾸는 모든 꿈을 응원할게.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-003', 'en', 'Dream Big', 'I cheer for every dream you have.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-003', 'ja', '夢を応援してる', 'あなたの夢をぜんぶ応援するよ。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-003', 'zh', '为梦想加油', '你的每一个梦想，我都支持。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-003', 'es', 'Sueña en grande', 'Apoyo cada uno de tus sueños.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-003', 'vi', 'Ước mơ thật lớn', 'Bố mẹ ủng hộ mọi ước mơ của con.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-003', 'pt', 'Sonhe alto', 'Torço por cada sonho seu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-003', 'id', 'Bermimpilah besar', 'Kami mendukung setiap mimpimu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-003', 'fr', 'Rêve en grand', 'Je soutiens chacun de tes rêves.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-003', 'th', 'ฝันให้ไกล', 'พ่อแม่เชียร์ทุกความฝันของหนู')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-003', 'hi', 'बड़े सपने देखो', 'तुम्हारे हर सपने के लिए शुभकामनाएँ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('childrens-day-003', 'background', null, '/cards/theme-childrens-day2-pinwheels.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('childrens-day-004', 'childrens-day', '{"theme":"cake","palette":["#FFF8E1","#FFCC80","#4FC3F7"],"seed":2882516}'::jsonb, '{"font":"gowun","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'childrens-day')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-004', 'ko', '신나는 어린이날', '오늘은 마음껏 뛰어놀자!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-004', 'en', 'Have Fun Today', 'Let''s play to our heart''s content!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-004', 'ja', '楽しいこどもの日', '今日は思いきり遊ぼう！')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-004', 'zh', '开心的儿童节', '今天尽情地玩吧！')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-004', 'es', 'A divertirse hoy', '¡Hoy jugamos todo lo que queramos!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-004', 'vi', 'Ngày vui của con', 'Hôm nay mình vui chơi thỏa thích nhé!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-004', 'pt', 'Dia de diversão', 'Hoje é dia de brincar à vontade!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-004', 'id', 'Hari yang seru', 'Hari ini kita bermain sepuasnya!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-004', 'fr', 'Une journée de fête', 'Aujourd’hui, on joue autant qu’on veut !')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-004', 'th', 'วันเด็กแสนสนุก', 'วันนี้มาเล่นกันให้เต็มที่!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-004', 'hi', 'आज खूब मज़े करो', 'आओ, जी भरकर खेलें!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('childrens-day-004', 'background', null, '/cards/theme-childrens-day2-paperboat.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('childrens-day-005', 'childrens-day', '{"theme":"animal","palette":["#FFF5E6","#F4B183","#8B5E3C"],"seed":2890435}'::jsonb, '{"font":"jua","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'childrens-day')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-005', 'ko', '사랑하는 손주에게', '할머니 할아버지가 많이 사랑해.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-005', 'en', 'To My Dear Grandchild', 'Grandma and Grandpa love you so much.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-005', 'ja', '大好きな孫へ', 'おじいちゃん、おばあちゃんは大好きだよ。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-005', 'zh', '给亲爱的孙儿', '爷爷奶奶非常爱你。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-005', 'es', 'Para mi nieto querido', 'Los abuelos te quieren muchísimo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-005', 'vi', 'Gửi cháu yêu', 'Ông bà thương cháu nhiều lắm.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-005', 'pt', 'Para meu neto querido', 'Vovó e vovô te amam muito.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-005', 'id', 'Untuk cucu tersayang', 'Kakek dan nenek sangat menyayangimu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-005', 'fr', 'À mon petit-enfant chéri', 'Papi et mamie t’aiment très fort.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-005', 'th', 'ถึงหลานรัก', 'ปู่ย่าตายายรักหลานมากนะ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-005', 'hi', 'प्यारे नाती-पोते के लिए', 'दादा-दादी तुमसे बहुत प्यार करते हैं।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('childrens-day-005', 'background', null, '/cards/theme-childrens-day2-playground.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('childrens-day-006', 'childrens-day', '{"theme":"sunrise","palette":["#FFC3A0","#FFAFBD","#FF8C6B"],"seed":2898354}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'childrens-day')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-006', 'ko', '건강하게 자라렴', '튼튼하고 씩씩하게 자라길 바라.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-006', 'en', 'Grow Strong', 'May you grow up strong and brave.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-006', 'ja', '元気に育ってね', 'じょうぶでたくましく育ちますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-006', 'zh', '健康成长', '愿你长得结实又勇敢。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-006', 'es', 'Crece fuerte', 'Que crezcas fuerte y valiente.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-006', 'vi', 'Lớn lên khỏe mạnh', 'Chúc con lớn lên mạnh mẽ và can đảm.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-006', 'pt', 'Cresça forte', 'Que você cresça forte e corajoso.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-006', 'id', 'Tumbuh kuat', 'Semoga kamu tumbuh kuat dan berani.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-006', 'fr', 'Grandis fort', 'Grandis fort et courageux.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-006', 'th', 'โตไวๆ แข็งแรง', 'ขอให้เติบโตแข็งแรงและกล้าหาญ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-006', 'hi', 'मज़बूत बनो', 'तुम मज़बूत और बहादुर बनकर बड़े हो।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('childrens-day-006', 'background', null, '/cards/theme-childrens-day2-teddytrain.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('childrens-day-007', 'childrens-day', '{"theme":"flowers","palette":["#FFE4EC","#F7A8C0","#E85D8A"],"seed":2906273}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'childrens-day')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-007', 'ko', '웃음 가득', '오늘 하루 웃음이 끊이지 않길.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-007', 'en', 'Full of Smiles', 'May your day be full of laughter.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-007', 'ja', '笑顔いっぱい', '今日一日、笑顔があふれますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-007', 'zh', '笑容满满', '愿你今天笑声不断。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-007', 'es', 'Lleno de sonrisas', 'Que tu día esté lleno de risas.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-007', 'vi', 'Ngập tràn tiếng cười', 'Chúc con một ngày đầy tiếng cười.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-007', 'pt', 'Cheio de sorrisos', 'Que seu dia seja cheio de risadas.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-007', 'id', 'Penuh senyuman', 'Semoga harimu penuh tawa.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-007', 'fr', 'Plein de sourires', 'Que ta journée soit pleine de rires.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-007', 'th', 'ยิ้มแย้มทั้งวัน', 'ขอให้วันนี้มีแต่เสียงหัวเราะ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-007', 'hi', 'मुस्कानों से भरा', 'तुम्हारा दिन हँसी से भरा रहे।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('childrens-day-007', 'background', null, '/cards/theme-childrens-day2-kites.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('childrens-day-008', 'childrens-day', '{"theme":"cake","palette":["#FFF8E1","#FFCC80","#4FC3F7"],"seed":2914192}'::jsonb, '{"font":"noto-sans","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'childrens-day')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-008', 'ko', '너는 소중해', '너는 세상에 하나뿐인 보물이야.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-008', 'en', 'You Are Precious', 'You are one of a kind — our treasure.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-008', 'ja', 'あなたは宝物', 'あなたは世界にひとつだけの宝物。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-008', 'zh', '你是宝贝', '你是世界上独一无二的宝贝。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-008', 'es', 'Eres un tesoro', 'Eres único, nuestro tesoro.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-008', 'vi', 'Con là báu vật', 'Con là báu vật có một không hai.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-008', 'pt', 'Você é um tesouro', 'Você é único, nosso tesouro.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-008', 'id', 'Kamu berharga', 'Kamu satu-satunya, harta kami.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-008', 'fr', 'Tu es précieux', 'Tu es unique, notre trésor.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-008', 'th', 'หนูคือสมบัติล้ำค่า', 'หนูคือสมบัติหนึ่งเดียวในโลก')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-008', 'hi', 'तुम अनमोल हो', 'तुम अनोखे हो, हमारा ख़ज़ाना हो।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('childrens-day-008', 'background', null, '/cards/theme-childrens-day2-crayonsun.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('childrens-day-009', 'childrens-day', '{"theme":"animal","palette":["#FFF5E6","#F4B183","#8B5E3C"],"seed":2922111}'::jsonb, '{"font":"gowun","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'childrens-day')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-009', 'ko', '행복한 어린이날', '행복한 추억 많이 만들자.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-009', 'en', 'A Happy Children''s Day', 'Let''s make lots of happy memories.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-009', 'ja', '幸せなこどもの日', '楽しい思い出をたくさん作ろうね。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-009', 'zh', '快乐儿童节', '一起创造许多快乐的回忆吧。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-009', 'es', 'Un feliz Día del Niño', 'Hagamos muchos recuerdos felices.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-009', 'vi', 'Ngày Thiếu nhi vui vẻ', 'Cùng tạo thật nhiều kỷ niệm đẹp nhé.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-009', 'pt', 'Um feliz Dia das Crianças', 'Vamos criar muitas memórias felizes.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-009', 'id', 'Hari Anak yang bahagia', 'Mari buat banyak kenangan indah.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-009', 'fr', 'Une joyeuse fête des enfants', 'Créons plein de beaux souvenirs.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-009', 'th', 'วันเด็กแสนสุข', 'มาสร้างความทรงจำดีๆ กันเยอะๆ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-009', 'hi', 'खुशियों भरा बाल दिवस', 'आओ, ढेर सारी प्यारी यादें बनाएँ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('childrens-day-009', 'background', null, '/cards/theme-childrens-day2-bubbles.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('childrens-day-010', 'childrens-day', '{"theme":"sunrise","palette":["#FFB36B","#FFDCA8","#FF7E5F"],"seed":2930030}'::jsonb, '{"font":"jua","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'childrens-day')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-010', 'ko', '동심을 담아', '어른도 오늘은 아이처럼 즐겁게.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-010', 'en', 'Young at Heart', 'Grown-ups, be as joyful as a child today.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-010', 'ja', '子どもの心で', '大人も今日は子どものように楽しもう。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-010', 'zh', '童心未泯', '今天大人也像孩子一样快乐。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-010', 'es', 'Con alma de niño', 'Adultos, hoy a disfrutar como niños.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-010', 'vi', 'Giữ trái tim trẻ thơ', 'Hôm nay người lớn cũng vui như trẻ nhỏ.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-010', 'pt', 'Coração de criança', 'Adultos, hoje também é dia de brincar.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-010', 'id', 'Berjiwa anak-anak', 'Orang dewasa, hari ini bergembiralah seperti anak kecil.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-010', 'fr', 'Une âme d’enfant', 'Aujourd’hui, les grands aussi s’amusent comme des enfants.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-010', 'th', 'หัวใจเด็ก', 'วันนี้ผู้ใหญ่ก็สนุกเหมือนเด็กได้นะ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-010', 'hi', 'दिल से बच्चे', 'बड़े भी आज बच्चों जैसे खुश रहें।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('childrens-day-010', 'background', null, '/cards/theme-childrens-day2-icecream.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('childrens-day-011', 'childrens-day', '{"theme":"flowers","palette":["#FFF1D6","#FFC857","#F28C8C"],"seed":2937949}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'childrens-day')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-011', 'ko', '고마워, 우리 아이', '태어나 줘서 정말 고마워.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-011', 'en', 'Thank You, My Child', 'Thank you for coming into our lives.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-011', 'ja', 'ありがとう、わが子', '生まれてきてくれて本当にありがとう。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-011', 'zh', '谢谢你，宝贝', '谢谢你来到我们身边。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-011', 'es', 'Gracias, hijo mío', 'Gracias por llegar a nuestras vidas.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-011', 'vi', 'Cảm ơn con', 'Cảm ơn con đã đến bên bố mẹ.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-011', 'pt', 'Obrigado, meu filho', 'Obrigado por chegar às nossas vidas.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-011', 'id', 'Terima kasih, Nak', 'Terima kasih telah hadir dalam hidup kami.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-011', 'fr', 'Merci, mon enfant', 'Merci d’être entré dans nos vies.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-011', 'th', 'ขอบคุณนะลูก', 'ขอบคุณที่เกิดมาเป็นลูกของเรา')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-011', 'hi', 'धन्यवाद, मेरे बच्चे', 'हमारी ज़िंदगी में आने के लिए धन्यवाद।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('childrens-day-011', 'background', null, '/cards/theme-children-balloons.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-03 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('childrens-day-012', 'childrens-day', '{"theme":"cake","palette":["#FFF8E1","#FFCC80","#4FC3F7"],"seed":2945868}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'childrens-day')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-012', 'ko', '하늘만큼 땅만큼', '하늘만큼 땅만큼 사랑해.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-012', 'en', 'To the Moon and Back', 'I love you to the moon and back.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-012', 'ja', '空よりも大きく', '空よりも海よりも大好きだよ。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-012', 'zh', '爱你比天还高', '爱你比天还高、比地还宽。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-012', 'es', 'Hasta la luna', 'Te quiero hasta la luna y de vuelta.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-012', 'vi', 'Thương con nhất', 'Thương con bằng cả bầu trời.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-012', 'pt', 'Até a lua', 'Te amo até a lua e de volta.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-012', 'id', 'Setinggi langit', 'Sayang kamu setinggi langit.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-012', 'fr', 'Jusqu’à la lune', 'Je t’aime jusqu’à la lune et retour.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-012', 'th', 'รักเท่าฟ้า', 'รักหนูเท่าฟ้าเลย')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-012', 'hi', 'चाँद तक प्यार', 'तुमसे चाँद तक और वापस प्यार है।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('childrens-day-012', 'background', null, '/cards/theme-children-meadow.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-03 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('christmas-013', 'christmas', '{"theme":"snow","palette":["#EAF4FF","#B8D8F8","#2C5F8A"],"seed":2953787}'::jsonb, '{"font":"noto-sans","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'christmas')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('christmas-013', 'ko', '산타가 찾아올 거예요', '착한 당신께 행복 선물이 가득하길.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-013', 'en', 'Santa Is Coming', 'May happy gifts find their way to you.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-013', 'ja', 'サンタがやって来る', 'やさしいあなたに幸せの贈り物がたくさん届きますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-013', 'zh', '圣诞老人要来了', '愿善良的你收到满满的幸福礼物。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-013', 'es', 'Santa ya viene', 'Que te lleguen muchos regalos de felicidad.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-013', 'vi', 'Ông già Noel sắp đến', 'Chúc bạn nhận thật nhiều món quà hạnh phúc.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-013', 'pt', 'O Papai Noel está chegando', 'Que muitos presentes de felicidade cheguem até você.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-013', 'id', 'Sinterklas segera datang', 'Semoga banyak hadiah kebahagiaan datang untukmu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-013', 'fr', 'Le Père Noël arrive', 'Que de jolis cadeaux de bonheur arrivent jusqu’à vous.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-013', 'th', 'ซานต้ากำลังมา', 'ขอให้ของขวัญแห่งความสุขมาถึงคุณมากมาย')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-013', 'hi', 'सांता आ रहे हैं', 'खुशियों भरे तोहफ़े आप तक पहुँचें।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('christmas-013', 'background', null, '/cards/theme-xmas-santa.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('christmas-014', 'christmas', '{"theme":"golden","palette":["#2B2116","#E9A23B","#FFD27A"],"seed":2961706}'::jsonb, '{"font":"gowun","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'christmas')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('christmas-014', 'ko', '포근한 크리스마스', '벽난로처럼 따뜻한 성탄 보내세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-014', 'en', 'A Cozy Christmas', 'Have a Christmas as warm as a fireplace.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-014', 'ja', 'ぬくもりのクリスマス', '暖炉のように温かなクリスマスを。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-014', 'zh', '温馨的圣诞节', '愿你的圣诞像壁炉一样温暖。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-014', 'es', 'Una Navidad acogedora', 'Que tu Navidad sea cálida como una chimenea.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-014', 'vi', 'Giáng sinh ấm áp', 'Chúc bạn Giáng sinh ấm áp như bên lò sưởi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-014', 'pt', 'Um Natal aconchegante', 'Que seu Natal seja quentinho como uma lareira.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-014', 'id', 'Natal yang Hangat', 'Semoga Natalmu sehangat perapian.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-014', 'fr', 'Un Noël douillet', 'Un Noël aussi chaleureux qu’un feu de cheminée.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-014', 'th', 'คริสต์มาสแสนอบอุ่น', 'ขอให้คริสต์มาสของคุณอบอุ่นเหมือนเตาผิง')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-014', 'hi', 'सुकून भरा क्रिसमस', 'आपका क्रिसमस अंगीठी जैसा गरम हो।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('christmas-014', 'background', null, '/cards/theme-xmas-fireplace.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('christmas-015', 'christmas', '{"theme":"snow","palette":["#EAF4FF","#B8D8F8","#2C5F8A"],"seed":2969625}'::jsonb, '{"font":"jua","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'christmas')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('christmas-015', 'ko', '달콤한 크리스마스', '쿠키처럼 달콤한 하루 되세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-015', 'en', 'A Sweet Christmas', 'May your day be as sweet as Christmas cookies.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-015', 'ja', '甘いクリスマス', 'クッキーのように甘い一日を。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-015', 'zh', '甜蜜的圣诞节', '愿你的一天像饼干一样甜蜜。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-015', 'es', 'Una Navidad dulce', 'Que tu día sea dulce como las galletas navideñas.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-015', 'vi', 'Giáng sinh ngọt ngào', 'Chúc bạn một ngày ngọt ngào như bánh quy.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-015', 'pt', 'Um Natal doce', 'Que seu dia seja doce como biscoitos de Natal.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-015', 'id', 'Natal yang Manis', 'Semoga harimu semanis kue Natal.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-015', 'fr', 'Un doux Noël', 'Une journée douce comme des biscuits de Noël.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-015', 'th', 'คริสต์มาสแสนหวาน', 'ขอให้วันนี้หวานเหมือนคุกกี้คริสต์มาส')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-015', 'hi', 'मीठा क्रिसमस', 'आपका दिन क्रिसमस कुकीज़ जैसा मीठा हो।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('christmas-015', 'background', null, '/cards/theme-xmas-cocoa.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('christmas-016', 'christmas', '{"theme":"golden","palette":["#2B2116","#E9A23B","#FFD27A"],"seed":2977544}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'christmas')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('christmas-016', 'ko', '눈사람처럼 웃어요', '하얀 눈처럼 환한 웃음 가득하세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-016', 'en', 'Smile Like a Snowman', 'May your days be full of bright smiles.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-016', 'ja', '雪だるまのように笑顔で', '白い雪のように明るい笑顔があふれますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-016', 'zh', '像雪人一样微笑', '愿你的笑容像白雪一样灿烂。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-016', 'es', 'Sonríe como un muñeco de nieve', 'Que tus días se llenen de sonrisas brillantes.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-016', 'vi', 'Cười như người tuyết', 'Chúc bạn luôn rạng rỡ nụ cười như tuyết trắng.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-016', 'pt', 'Sorria como um boneco de neve', 'Que seus dias se encham de sorrisos brilhantes.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-016', 'id', 'Tersenyum seperti Manusia Salju', 'Semoga harimu penuh senyum cerah.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-016', 'fr', 'Souriez comme un bonhomme de neige', 'Que vos jours soient pleins de sourires lumineux.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-016', 'th', 'ยิ้มเหมือนตุ๊กตาหิมะ', 'ขอให้ทุกวันเต็มไปด้วยรอยยิ้มสดใส')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-016', 'hi', 'स्नोमैन जैसी मुस्कान', 'आपके दिन उजली मुस्कानों से भरे हों।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('christmas-016', 'background', null, '/cards/theme-xmas-snowman.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('christmas-017', 'christmas', '{"theme":"snow","palette":["#EAF4FF","#B8D8F8","#2C5F8A"],"seed":2985463}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'christmas')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('christmas-017', 'ko', '함께라서 행복한 성탄', '곁에 있어 주어 고마워요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-017', 'en', 'Happy to Be Together', 'Thank you for being by my side.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-017', 'ja', '一緒で幸せなクリスマス', 'そばにいてくれてありがとう。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-017', 'zh', '在一起的幸福圣诞', '谢谢你一直在我身边。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-017', 'es', 'Felices de estar juntos', 'Gracias por estar a mi lado.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-017', 'vi', 'Hạnh phúc khi có nhau', 'Cảm ơn bạn đã luôn ở bên tôi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-017', 'pt', 'Felizes por estarmos juntos', 'Obrigado por estar ao meu lado.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-017', 'id', 'Bahagia Bersama', 'Terima kasih selalu ada di sisiku.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-017', 'fr', 'Heureux d’être ensemble', 'Merci d’être à mes côtés.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-017', 'th', 'สุขใจที่ได้อยู่ด้วยกัน', 'ขอบคุณที่อยู่เคียงข้างเสมอ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-017', 'hi', 'साथ होने की खुशी', 'मेरे साथ रहने के लिए धन्यवाद।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('christmas-017', 'background', null, '/cards/theme-xmas-gingerbread.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('christmas-018', 'christmas', '{"theme":"golden","palette":["#2B2116","#E9A23B","#FFD27A"],"seed":2993382}'::jsonb, '{"font":"noto-sans","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'christmas')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('christmas-018', 'ko', '평화로운 성탄절', '온 세상에 평화가, 당신의 마음에 기쁨이.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-018', 'en', 'Peace on Earth', 'Peace to the world and joy to your heart.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-018', 'ja', '平和なクリスマス', '世界に平和を、あなたの心に喜びを。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-018', 'zh', '平安的圣诞节', '愿世界和平，愿你心中充满喜悦。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-018', 'es', 'Paz en la Tierra', 'Paz para el mundo y alegría para tu corazón.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-018', 'vi', 'Giáng sinh bình an', 'Bình an cho thế gian, niềm vui cho trái tim bạn.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-018', 'pt', 'Paz na Terra', 'Paz ao mundo e alegria ao seu coração.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-018', 'id', 'Damai di Bumi', 'Damai bagi dunia dan sukacita bagi hatimu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-018', 'fr', 'Paix sur la Terre', 'La paix au monde et la joie dans votre cœur.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-018', 'th', 'สันติสุขบนโลก', 'ขอให้โลกสงบสุขและหัวใจคุณเปี่ยมสุข')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-018', 'hi', 'धरती पर शांति', 'दुनिया में शांति और आपके मन में आनंद हो।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('christmas-018', 'background', null, '/cards/theme-xmas-ornaments.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('christmas-019', 'christmas', '{"theme":"snow","palette":["#EAF4FF","#B8D8F8","#2C5F8A"],"seed":3001301}'::jsonb, '{"font":"gowun","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'christmas')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('christmas-019', 'ko', '반짝이는 성탄', '트리 불빛처럼 반짝이는 날들 되세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-019', 'en', 'A Twinkling Christmas', 'May your days twinkle like tree lights.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-019', 'ja', 'きらめくクリスマス', 'ツリーの灯りのように輝く日々を。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-019', 'zh', '闪闪发光的圣诞', '愿你的日子像圣诞树的灯光一样闪亮。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-019', 'es', 'Una Navidad brillante', 'Que tus días brillen como las luces del árbol.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-019', 'vi', 'Giáng sinh lấp lánh', 'Chúc những ngày của bạn lấp lánh như đèn cây thông.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-019', 'pt', 'Um Natal cintilante', 'Que seus dias brilhem como as luzes da árvore.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-019', 'id', 'Natal yang Berkilau', 'Semoga harimu berkilau seperti lampu pohon Natal.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-019', 'fr', 'Un Noël scintillant', 'Que vos jours scintillent comme les lumières du sapin.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-019', 'th', 'คริสต์มาสระยิบระยับ', 'ขอให้ทุกวันสดใสเหมือนแสงไฟต้นคริสต์มาส')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-019', 'hi', 'जगमगाता क्रिसमस', 'आपके दिन पेड़ की रोशनी जैसे जगमगाएँ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('christmas-019', 'background', null, '/cards/theme-xmas-tree.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('christmas-020', 'christmas', '{"theme":"golden","palette":["#2B2116","#E9A23B","#FFD27A"],"seed":3009220}'::jsonb, '{"font":"jua","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'christmas')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('christmas-020', 'ko', '즐거운 크리스마스 되세요', '웃음과 노래가 가득한 성탄 보내세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-020', 'en', 'Have a Merry Christmas', 'Enjoy a Christmas full of laughter and songs.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-020', 'ja', '楽しいクリスマスを', '笑いと歌であふれるクリスマスを。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-020', 'zh', '祝你圣诞快乐', '愿你的圣诞充满欢笑和歌声。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-020', 'es', 'Que pases una feliz Navidad', 'Disfruta una Navidad llena de risas y canciones.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-020', 'vi', 'Chúc Giáng sinh vui vẻ', 'Chúc bạn Giáng sinh tràn ngập tiếng cười và lời ca.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-020', 'pt', 'Tenha um Feliz Natal', 'Aproveite um Natal cheio de risos e canções.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-020', 'id', 'Selamat Hari Natal', 'Nikmati Natal yang penuh tawa dan lagu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-020', 'fr', 'Passez un joyeux Noël', 'Un Noël plein de rires et de chansons.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-020', 'th', 'สุขสันต์วันคริสต์มาส', 'ขอให้คริสต์มาสเต็มไปด้วยเสียงหัวเราะและบทเพลง')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-020', 'hi', 'मेरी क्रिसमस', 'हँसी और गीतों से भरा क्रिसमस मनाएँ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('christmas-020', 'background', null, '/cards/theme-xmas-candy.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('new-year-015', 'new-year', '{"theme":"golden","palette":["#FFF6DC","#F2C14E","#B8860B"],"seed":3017139}'::jsonb, '{"font":"noto-sans","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'new-year')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('new-year-015', 'ko', '새해 첫 해돋이', '떠오르는 해처럼 힘찬 한 해 되세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-015', 'en', 'The First Sunrise', 'May your year begin as strong as the rising sun.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-015', 'ja', '初日の出', '昇る朝日のように力強い一年を。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-015', 'zh', '新年第一缕阳光', '愿你的新年像初升的太阳一样充满力量。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-015', 'es', 'El primer amanecer', 'Que tu año empiece con la fuerza del sol naciente.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-015', 'vi', 'Bình minh đầu năm', 'Chúc bạn một năm mạnh mẽ như mặt trời mọc.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-015', 'pt', 'O primeiro nascer do sol', 'Que seu ano comece forte como o sol nascente.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-015', 'id', 'Matahari Terbit Pertama', 'Semoga tahunmu dimulai sekuat matahari terbit.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-015', 'fr', 'Le premier lever de soleil', 'Que votre année commence avec la force du soleil levant.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-015', 'th', 'แสงแรกของปีใหม่', 'ขอให้ปีนี้แข็งแรงเหมือนดวงอาทิตย์ยามเช้า')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-015', 'hi', 'पहला सूर्योदय', 'आपका साल उगते सूरज जैसी ताक़त से शुरू हो।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('new-year-015', 'background', null, '/cards/theme-ny-seasunrise.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('new-year-016', 'new-year', '{"theme":"flowers","palette":["#FFE4EC","#F7A8C0","#E85D8A"],"seed":3025058}'::jsonb, '{"font":"gowun","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'new-year')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('new-year-016', 'ko', '까치가 전하는 기쁜 소식', '새해에는 반가운 소식만 가득하길.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-016', 'en', 'Good News from the Magpies', 'May the new year bring you only good news.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-016', 'ja', 'カササギが運ぶ吉報', '新年はうれしい知らせばかりでありますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-016', 'zh', '喜鹊报喜', '愿新的一年只有好消息。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-016', 'es', 'Buenas noticias de las urracas', 'Que el año nuevo te traiga solo buenas noticias.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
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
commit;
