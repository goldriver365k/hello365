-- HelloCard365 setup 5: card data part 4 of 4 (safe to run again)
begin;
insert into public.card_translations (card_id, language, title, body) values ('cheer-014', 'th', 'ทีละก้าว', 'ช้าๆ ได้พร้าเล่มงาม')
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
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('comfort-015', 'background', null, '/cards/comfort-001.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('celebrate-011', 'celebrate', '{"theme":"cake","palette":["#FFF0F5","#FFB6C1","#8E7CC3"],"seed":2336105}'::jsonb, '{"font":"noto-sans","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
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
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('celebrate-011', 'background', null, '/cards/celebrate-001.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('celebrate-012', 'celebrate', '{"theme":"golden","palette":["#2B2116","#E9A23B","#FFD27A"],"seed":2344024}'::jsonb, '{"font":"gowun","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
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
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('celebrate-012', 'background', null, '/cards/celebrate-002.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('celebrate-013', 'celebrate', '{"theme":"flowers","palette":["#FFE4EC","#F7A8C0","#E85D8A"],"seed":2351943}'::jsonb, '{"font":"jua","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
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
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('celebrate-013', 'background', null, '/cards/celebrate-001.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('celebrate-014', 'celebrate', '{"theme":"hearts","palette":["#FFE8EE","#FF8FAB","#E63E6D"],"seed":2359862}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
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
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('celebrate-014', 'background', null, '/cards/celebrate-002.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('celebrate-015', 'celebrate', '{"theme":"golden","palette":["#FFF6DC","#F2C14E","#B8860B"],"seed":2367781}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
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
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('good-night-012', 'background', null, '/cards/good-night-003.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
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
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('good-night-015', 'background', null, '/cards/good-night-003.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('birthday-011', 'birthday', '{"theme":"cake","palette":["#FFF0F5","#FFB6C1","#8E7CC3"],"seed":2415295}'::jsonb, '{"font":"noto-sans","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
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
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('birthday-011', 'background', null, '/cards/birthday-002.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('birthday-012', 'birthday', '{"theme":"hearts","palette":["#FFE8EE","#FF8FAB","#E63E6D"],"seed":2423214}'::jsonb, '{"font":"gowun","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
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
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('birthday-012', 'background', null, '/cards/birthday-003.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('birthday-013', 'birthday', '{"theme":"cake","palette":["#FFF0F5","#FFB6C1","#8E7CC3"],"seed":2431133}'::jsonb, '{"font":"jua","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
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
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('birthday-013', 'background', null, '/cards/birthday-001.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('birthday-014', 'birthday', '{"theme":"golden","palette":["#2B2116","#E9A23B","#FFD27A"],"seed":2439052}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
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
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('birthday-014', 'background', null, '/cards/birthday-002.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('birthday-015', 'birthday', '{"theme":"flowers","palette":["#EEE6FF","#B79CFF","#F6A6C9"],"seed":2446971}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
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
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('birthday-015', 'background', null, '/cards/birthday-003.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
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
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('get-well-006', 'background', null, '/cards/theme-getwell-garden.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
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
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('get-well-007', 'background', null, '/cards/theme-getwell-window.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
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
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('get-well-008', 'background', null, '/cards/theme-getwell-garden.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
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
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('get-well-009', 'background', null, '/cards/theme-getwell-window.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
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
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('get-well-010', 'background', null, '/cards/theme-getwell-garden.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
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
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('family-007', 'background', null, '/cards/theme-family-home.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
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
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('family-008', 'background', null, '/cards/theme-family-tree.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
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
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('family-009', 'background', null, '/cards/theme-family-home.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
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
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('family-010', 'background', null, '/cards/theme-family-tree.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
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
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('seasons-005', 'background', null, '/cards/seasons-001.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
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
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('seasons-006', 'background', null, '/cards/seasons-002.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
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
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('seasons-007', 'background', null, '/cards/seasons-003.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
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
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('seasons-008', 'background', null, '/cards/seasons-004.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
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
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('christmas-004', 'background', null, '/cards/theme-xmas-gold.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('christmas-005', 'christmas', '{"theme":"snow","palette":["#EAF4FF","#B8D8F8","#2C5F8A"],"seed":2589513}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#FFFFFF","position":"center","panel":true}'::jsonb, false, null, 'christmas')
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
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('christmas-005', 'background', null, '/cards/theme-xmas-burgundy.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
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
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('christmas-006', 'background', null, '/cards/theme-xmas-window.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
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
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('christmas-007', 'background', null, '/cards/theme-xmas-wreath.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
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
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('christmas-008', 'background', null, '/cards/theme-xmas-gold.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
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
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('christmas-009', 'background', null, '/cards/theme-xmas-burgundy.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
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
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('christmas-010', 'background', null, '/cards/theme-xmas-window.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('christmas-011', 'christmas', '{"theme":"snow","palette":["#EAF4FF","#B8D8F8","#2C5F8A"],"seed":2637027}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'christmas')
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
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('christmas-011', 'background', null, '/cards/theme-xmas-wreath.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('christmas-012', 'christmas', '{"theme":"golden","palette":["#2B2116","#E9A23B","#FFD27A"],"seed":2644946}'::jsonb, '{"font":"noto-sans","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'christmas')
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('christmas-012', 'ko', '메리 크리스마스 & 해피 뉴 이어', '행복한 성탄과 희망찬 새해 되세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-012', 'en', 'Merry Christmas & Happy New Year', 'A happy Christmas and a hopeful new year.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-012', 'ja', 'メリークリスマス＆よいお年を', '幸せなクリスマスと希望あふれる新年を。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-012', 'zh', '圣诞快乐，新年快乐', '祝你圣诞幸福，新年充满希望。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-012', 'es', 'Feliz Navidad y próspero Año Nuevo', 'Una Navidad feliz y un año nuevo lleno de esperanza.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-012', 'vi', 'Giáng sinh an lành & Năm mới hạnh phúc', 'Chúc Giáng sinh hạnh phúc và năm mới tràn đầy hy vọng.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-012', 'pt', 'Feliz Natal e Próspero Ano Novo', 'Um Natal feliz e um ano novo cheio de esperança.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-012', 'id', 'Selamat Natal & Tahun Baru', 'Natal yang bahagia dan tahun baru yang penuh harapan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-012', 'fr', 'Joyeux Noël et bonne année', 'Un Noël heureux et une nouvelle année pleine d’espoir.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-012', 'th', 'สุขสันต์วันคริสต์มาสและปีใหม่', 'ขอให้มีความสุขในวันคริสต์มาสและปีใหม่ที่เต็มไปด้วยความหวัง')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('christmas-012', 'background', null, '/cards/theme-xmas-gold.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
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
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('new-year-005', 'background', null, '/cards/theme-goat-plum.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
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
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('new-year-006', 'background', null, '/cards/theme-goat-babies.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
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
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('new-year-007', 'background', null, '/cards/theme-goat-sunrise.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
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
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('new-year-008', 'background', null, '/cards/theme-goat-pine.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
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
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('new-year-009', 'background', null, '/cards/theme-goat-plum.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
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
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('new-year-010', 'background', null, '/cards/theme-goat-babies.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('new-year-011', 'new-year', '{"theme":"golden","palette":["#FFF6DC","#F2C14E","#B8860B"],"seed":2732055}'::jsonb, '{"font":"noto-sans","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, 'new-year')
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
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('new-year-011', 'background', null, '/cards/theme-goat-sunrise.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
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
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('new-year-012', 'background', null, '/cards/theme-goat-pine.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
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
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('new-year-013', 'background', null, '/cards/theme-goat-plum.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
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
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('new-year-014', 'background', null, '/cards/theme-goat-babies.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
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
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('valentines-003', 'background', null, '/cards/theme-valentine-roses.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-03 via Canva; commercial use per Canva Content License / AI terms')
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
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('valentines-004', 'background', null, '/cards/theme-valentine-ribbon.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-03 via Canva; commercial use per Canva Content License / AI terms')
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
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('valentines-005', 'background', null, '/cards/theme-valentine-roses.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-03 via Canva; commercial use per Canva Content License / AI terms')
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
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('valentines-006', 'background', null, '/cards/theme-valentine-ribbon.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-03 via Canva; commercial use per Canva Content License / AI terms')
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
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('valentines-007', 'background', null, '/cards/theme-valentine-roses.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-03 via Canva; commercial use per Canva Content License / AI terms')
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
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('valentines-008', 'background', null, '/cards/theme-valentine-ribbon.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-03 via Canva; commercial use per Canva Content License / AI terms')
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
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('valentines-009', 'background', null, '/cards/theme-valentine-roses.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-03 via Canva; commercial use per Canva Content License / AI terms')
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
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('valentines-010', 'background', null, '/cards/theme-valentine-ribbon.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-03 via Canva; commercial use per Canva Content License / AI terms')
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
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('childrens-day-003', 'background', null, '/cards/theme-children-balloons.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-03 via Canva; commercial use per Canva Content License / AI terms')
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
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('childrens-day-004', 'background', null, '/cards/theme-children-meadow.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-03 via Canva; commercial use per Canva Content License / AI terms')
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
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('childrens-day-005', 'background', null, '/cards/theme-children-balloons.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-03 via Canva; commercial use per Canva Content License / AI terms')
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
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('childrens-day-006', 'background', null, '/cards/theme-children-meadow.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-03 via Canva; commercial use per Canva Content License / AI terms')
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
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('childrens-day-007', 'background', null, '/cards/theme-children-balloons.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-03 via Canva; commercial use per Canva Content License / AI terms')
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
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('childrens-day-008', 'background', null, '/cards/theme-children-meadow.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-03 via Canva; commercial use per Canva Content License / AI terms')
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
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('childrens-day-009', 'background', null, '/cards/theme-children-balloons.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-03 via Canva; commercial use per Canva Content License / AI terms')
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
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('childrens-day-010', 'background', null, '/cards/theme-children-meadow.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-03 via Canva; commercial use per Canva Content License / AI terms')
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
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('childrens-day-012', 'background', null, '/cards/theme-children-meadow.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-03 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
commit;
