-- HelloCard365 setup 5: card data part 4 of 6 (safe to run again)
begin;
insert into public.card_translations (card_id, language, title, body) values ('good-day-014', 'ko', '편안한 오후', '잠시 쉬어 가며 여유를 즐기세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-014', 'en', 'A Relaxing Afternoon', 'Take a break and enjoy the moment.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-014', 'ja', 'ゆったりした午後', '少しひと休みして、ゆとりを楽しんでね。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-014', 'zh', '悠闲的午后', '休息一下，享受片刻悠闲。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-014', 'es', 'Una tarde tranquila', 'Tómate un descanso y disfruta el momento.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-014', 'vi', 'Buổi chiều thư thái', 'Nghỉ ngơi một chút và tận hưởng khoảnh khắc.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-014', 'pt', 'Uma tarde tranquila', 'Faça uma pausa e aproveite o momento.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-014', 'id', 'Sore yang santai', 'Istirahat sejenak dan nikmati momennya.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-014', 'fr', 'Un après-midi tranquille', 'Faites une pause et profitez de l’instant.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-014', 'th', 'บ่ายสบายๆ', 'พักสักครู่แล้วดื่มด่ำกับช่วงเวลานี้')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-014', 'hi', 'सुकून भरी दोपहर', 'थोड़ा विराम लें और इस पल का आनंद लें।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-014', 'tw', '悠閒的午後', '休息一下，享受片刻悠閒。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('good-day-014', 'background', null, '/cards/good-day-002.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('good-day-015', 'good-day', '{"theme":"golden","palette":["#FFF6DC","#F2C14E","#B8860B"],"seed":1971831}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('good-day-015', 'ko', '멋진 하루 되세요', '당신의 하루를 진심으로 응원합니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-015', 'en', 'Have a Great Day', 'Sincerely cheering for your day.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-015', 'ja', '最高の一日を', 'あなたの一日を心から応援しています。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-015', 'zh', '祝你今天很棒', '真心为你的一天加油。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-015', 'es', 'Que tengas un gran día', 'De corazón te deseo un gran día.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-015', 'vi', 'Chúc một ngày tuyệt vời', 'Thật lòng cổ vũ cho ngày của bạn.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-015', 'pt', 'Tenha um ótimo dia', 'Torço de coração pelo seu dia.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-015', 'id', 'Semoga harimu hebat', 'Dengan tulus aku mendukung harimu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-015', 'fr', 'Excellente journée', 'Je vous souhaite sincèrement une excellente journée.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-015', 'th', 'ขอให้วันนี้ยอดเยี่ยม', 'เป็นกำลังใจให้วันของคุณจากใจจริง')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-015', 'hi', 'बढ़िया दिन हो', 'आपके दिन के लिए दिल से शुभकामनाएँ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-015', 'tw', '祝你今天很棒', '真心為你的一天加油。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('good-day-015', 'background', null, '/cards/good-day-001.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('health-016', 'health', '{"theme":"nature","palette":["#D7ECFF","#8FC1E8","#4E8C5E"],"seed":1979750}'::jsonb, '{"font":"noto-sans","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('health-016', 'ko', '건강 꼭 챙기세요', '규칙적인 식사와 충분한 잠이 최고예요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-016', 'en', 'Take Care of Your Health', 'Regular meals and good sleep are the best medicine.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-016', 'ja', '体を大切にね', '規則正しい食事と十分な睡眠がいちばんです。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-016', 'zh', '照顾好身体', '规律饮食、充足睡眠是最好的良药。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-016', 'es', 'Cuida tu salud', 'Comer a sus horas y dormir bien es la mejor medicina.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-016', 'vi', 'Giữ gìn sức khỏe nhé', 'Ăn đúng bữa và ngủ đủ giấc là liều thuốc tốt nhất.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-016', 'pt', 'Cuide da sua saúde', 'Comer na hora certa e dormir bem é o melhor remédio.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-016', 'id', 'Jaga kesehatanmu', 'Makan teratur dan tidur cukup adalah obat terbaik.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-016', 'fr', 'Prenez soin de votre santé', 'Des repas réguliers et un bon sommeil, voilà le meilleur remède.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-016', 'th', 'ดูแลสุขภาพนะ', 'กินตรงเวลาและนอนให้พอคือยาที่ดีที่สุด')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-016', 'hi', 'सेहत का ध्यान रखें', 'समय पर खाना और अच्छी नींद सबसे अच्छी दवा है।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-016', 'tw', '照顧好身體', '規律飲食、充足睡眠是最好的良藥。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('health-016', 'background', null, '/cards/health-001.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('health-017', 'health', '{"theme":"leaves","palette":["#FFF4E0","#F2A65A","#C0392B"],"seed":1987669}'::jsonb, '{"font":"gowun","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('health-017', 'ko', '늘 건강하시길', '건강한 몸과 마음으로 행복하세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-017', 'en', 'Wishing You Good Health', 'Be happy in body and mind.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-017', 'ja', 'いつまでもお元気で', '健康な体と心で幸せに。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-017', 'zh', '祝你健康', '身心健康，快乐常在。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-017', 'es', 'Te deseo buena salud', 'Sé feliz de cuerpo y mente.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-017', 'vi', 'Chúc bạn khỏe mạnh', 'Thân khỏe, tâm vui.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-017', 'pt', 'Desejo muita saúde', 'Seja feliz de corpo e mente.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-017', 'id', 'Semoga sehat selalu', 'Bahagia lahir dan batin.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-017', 'fr', 'Bonne santé à vous', 'Soyez heureux de corps et d’esprit.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-017', 'th', 'ขอให้สุขภาพดี', 'มีความสุขทั้งกายและใจ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-017', 'hi', 'उत्तम स्वास्थ्य की कामना', 'तन और मन से प्रसन्न रहें।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-017', 'tw', '祝你健康', '身心健康，快樂常在。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('health-017', 'background', null, '/cards/health-002.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('health-018', 'health', '{"theme":"watercolor","palette":["#EFFAF4","#A8E6CF","#FFD3B6"],"seed":1995588}'::jsonb, '{"font":"jua","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('health-018', 'ko', '오늘도 튼튼하게', '가벼운 운동으로 활기찬 하루 보내세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-018', 'en', 'Strong and Well', 'Stay lively with some light exercise.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-018', 'ja', '今日も元気に', '軽い運動で活き活きとした一日を。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-018', 'zh', '今天也强健', '做点轻松的运动，活力满满。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-018', 'es', 'Fuerte y sano', 'Mantente activo con un poco de ejercicio suave.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-018', 'vi', 'Khỏe khoắn hôm nay', 'Vận động nhẹ nhàng để luôn tràn đầy sức sống.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-018', 'pt', 'Forte e saudável', 'Fique ativo com um pouco de exercício leve.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-018', 'id', 'Kuat dan sehat', 'Tetap bugar dengan olahraga ringan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-018', 'fr', 'En pleine forme', 'Restez actif avec un peu d’exercice doux.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-018', 'th', 'แข็งแรงวันนี้', 'ออกกำลังกายเบาๆ ให้กระปรี้กระเปร่า')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-018', 'hi', 'मज़बूत और स्वस्थ', 'थोड़ा व्यायाम करें और चुस्त रहें।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-018', 'tw', '今天也強健', '做點輕鬆的運動，活力滿滿。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('health-018', 'background', null, '/cards/health-003.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('health-019', 'health', '{"theme":"sunrise","palette":["#FFB36B","#FFDCA8","#FF7E5F"],"seed":2003507}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('health-019', 'ko', '건강이 보물이에요', '무리하지 마시고 편히 쉬세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-019', 'en', 'Health Is a Treasure', 'Do not overdo it — rest easy.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-019', 'ja', '健康は宝物', '無理をせず、ゆっくり休んでね。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-019', 'zh', '健康是宝', '别太勉强，好好休息。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-019', 'es', 'La salud es un tesoro', 'No te esfuerces de más; descansa.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-019', 'vi', 'Sức khỏe là vàng', 'Đừng quá sức, hãy nghỉ ngơi nhé.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-019', 'pt', 'Saúde é um tesouro', 'Não exagere; descanse.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-019', 'id', 'Sehat itu harta', 'Jangan memaksakan diri, istirahatlah.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-019', 'fr', 'La santé est un trésor', 'N’en faites pas trop, reposez-vous.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-019', 'th', 'สุขภาพคือสมบัติ', 'อย่าหักโหม พักผ่อนบ้างนะ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-019', 'hi', 'सेहत ही धन है', 'ज़्यादा न थकें, आराम से रहें।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-019', 'tw', '健康是寶', '別太勉強，好好休息。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('health-019', 'background', null, '/cards/theme-health2-windowplants.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('health-020', 'health', '{"theme":"simple","palette":["#FFF8F0","#D8B48A","#8B5E3C"],"seed":2011426}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('health-020', 'ko', '감기 조심하세요', '따뜻하게 입고 건강하게 지내세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-020', 'en', 'Watch Out for Colds', 'Dress warmly and stay healthy.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-020', 'ja', '風邪に気をつけて', '暖かくして元気に過ごしてね。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-020', 'zh', '小心感冒', '注意保暖，健健康康。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-020', 'es', 'Cuidado con los resfriados', 'Abrígate y mantente sano.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-020', 'vi', 'Cẩn thận cảm lạnh', 'Mặc ấm và giữ sức khỏe nhé.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-020', 'pt', 'Cuidado com o resfriado', 'Agasalhe-se e fique bem.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-020', 'id', 'Hati-hati masuk angin', 'Pakai baju hangat dan tetap sehat.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-020', 'fr', 'Attention au rhume', 'Couvrez-vous bien et restez en forme.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-020', 'th', 'ระวังเป็นหวัด', 'แต่งตัวให้อบอุ่นและรักษาสุขภาพ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-020', 'hi', 'सर्दी-ज़ुकाम से बचें', 'गरम कपड़े पहनें और स्वस्थ रहें।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-020', 'tw', '小心感冒', '注意保暖，健健康康。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('health-020', 'background', null, '/cards/health-002.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('happiness-014', 'happiness', '{"theme":"golden","palette":["#2B2116","#E9A23B","#FFD27A"],"seed":2019345}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('happiness-014', 'ko', '행복한 오늘', '당신의 오늘이 행복으로 채워지길.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-014', 'en', 'A Happy Today', 'May today be filled with happiness.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-014', 'ja', '幸せな今日', 'あなたの今日が幸せで満たされますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-014', 'zh', '幸福的今天', '愿你的今天被幸福填满。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-014', 'es', 'Un hoy feliz', 'Que hoy esté lleno de felicidad.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-014', 'vi', 'Hôm nay hạnh phúc', 'Chúc hôm nay ngập tràn hạnh phúc.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-014', 'pt', 'Um hoje feliz', 'Que hoje seja cheio de felicidade.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-014', 'id', 'Hari ini bahagia', 'Semoga hari ini dipenuhi kebahagiaan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-014', 'fr', 'Un jour heureux', 'Que votre journée soit remplie de bonheur.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-014', 'th', 'วันนี้แสนสุข', 'ขอให้วันนี้เต็มไปด้วยความสุข')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-014', 'hi', 'खुशियों भरा आज', 'आज का दिन खुशियों से भर जाए।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-014', 'tw', '幸福的今天', '願你的今天被幸福填滿。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('happiness-014', 'background', null, '/cards/happiness-002.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('happiness-015', 'happiness', '{"theme":"animal","palette":["#FFF5E6","#F4B183","#8B5E3C"],"seed":2027264}'::jsonb, '{"font":"noto-sans","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('happiness-015', 'ko', '웃음꽃 활짝', '웃음이 끊이지 않는 하루 되세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-015', 'en', 'Smiles in Bloom', 'Have a day that never runs out of smiles.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-015', 'ja', '笑顔の花', '笑顔が絶えない一日を。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-015', 'zh', '笑容绽放', '愿你今天笑个不停。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-015', 'es', 'Sonrisas en flor', 'Que hoy no se te acaben las sonrisas.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-015', 'vi', 'Nụ cười nở hoa', 'Chúc một ngày không ngớt nụ cười.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-015', 'pt', 'Sorrisos em flor', 'Que hoje não faltem sorrisos.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-015', 'id', 'Senyum bermekaran', 'Semoga harimu tak pernah kehabisan senyum.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-015', 'fr', 'Des sourires en fleurs', 'Une journée où les sourires ne manquent jamais.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-015', 'th', 'รอยยิ้มเบ่งบาน', 'ขอให้วันนี้ยิ้มไม่หยุด')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-015', 'hi', 'खिलती मुस्कानें', 'आपके दिन में मुस्कानें कभी कम न हों।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-015', 'tw', '笑容綻放', '願你今天笑個不停。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('happiness-015', 'background', null, '/cards/theme-happiness2-cosmos.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('happiness-016', 'happiness', '{"theme":"flowers","palette":["#FFE4EC","#F7A8C0","#E85D8A"],"seed":2035183}'::jsonb, '{"font":"gowun","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('happiness-016', 'ko', '행복을 빌어요', '당신의 모든 날이 행복하길 바랍니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-016', 'en', 'Wishing You Happiness', 'May all your days be happy.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-016', 'ja', '幸せを祈って', 'あなたの毎日が幸せでありますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-016', 'zh', '祝你幸福', '愿你每一天都幸福。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-016', 'es', 'Te deseo felicidad', 'Que todos tus días sean felices.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-016', 'vi', 'Chúc bạn hạnh phúc', 'Chúc mọi ngày của bạn đều hạnh phúc.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-016', 'pt', 'Desejo felicidade', 'Que todos os seus dias sejam felizes.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-016', 'id', 'Semoga bahagia', 'Semoga semua harimu bahagia.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-016', 'fr', 'Je vous souhaite le bonheur', 'Que tous vos jours soient heureux.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-016', 'th', 'ขอให้มีความสุข', 'ขอให้ทุกวันของคุณมีความสุข')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-016', 'hi', 'खुशियों की कामना', 'आपके सारे दिन खुशहाल हों।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-016', 'tw', '祝你幸福', '願你每一天都幸福。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('happiness-016', 'background', null, '/cards/happiness-001.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('happiness-017', 'happiness', '{"theme":"hearts","palette":["#FFE8EE","#FF8FAB","#E63E6D"],"seed":2043102}'::jsonb, '{"font":"jua","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('happiness-017', 'ko', '기쁨 한 아름', '두 팔 가득 기쁨을 안겨 드려요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-017', 'en', 'An Armful of Joy', 'Sending you an armful of joy.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-017', 'ja', '喜びをいっぱい', '両手いっぱいの喜びを届けます。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-017', 'zh', '满怀喜悦', '送你满满一怀的喜悦。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-017', 'es', 'Un abrazo de alegría', 'Te envío alegría a manos llenas.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-017', 'vi', 'Một vòng tay niềm vui', 'Gửi bạn niềm vui đầy ắp vòng tay.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-017', 'pt', 'Um abraço de alegria', 'Mando alegria aos montes para você.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-017', 'id', 'Sepelukan sukacita', 'Kukirim sukacita sepenuh pelukan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-017', 'fr', 'Une brassée de joie', 'Je vous envoie une brassée de joie.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-017', 'th', 'ความสุขเต็มอ้อมแขน', 'ส่งความสุขเต็มอ้อมแขนให้คุณ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-017', 'hi', 'खुशियों की झोली', 'आपके लिए खुशियों से भरी झोली भेज रहे हैं।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-017', 'tw', '滿懷喜悅', '送你滿滿一懷的喜悅。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('happiness-017', 'background', null, '/cards/happiness-001.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('happiness-018', 'happiness', '{"theme":"watercolor","palette":["#EFFAF4","#A8E6CF","#FFD3B6"],"seed":2051021}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('happiness-018', 'ko', '행복은 지금부터', '오늘부터 더 행복해지실 거예요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-018', 'en', 'Happiness Starts Now', 'You will be even happier from today.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-018', 'ja', '幸せはここから', '今日からもっと幸せになりますよ。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-018', 'zh', '幸福从现在开始', '从今天起，你会更加幸福。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-018', 'es', 'La felicidad empieza hoy', 'Desde hoy serás aún más feliz.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-018', 'vi', 'Hạnh phúc bắt đầu từ bây giờ', 'Từ hôm nay bạn sẽ còn hạnh phúc hơn.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-018', 'pt', 'A felicidade começa agora', 'A partir de hoje, você vai ser ainda mais feliz.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-018', 'id', 'Bahagia mulai sekarang', 'Mulai hari ini kamu akan makin bahagia.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-018', 'fr', 'Le bonheur commence maintenant', 'À partir d’aujourd’hui, vous serez encore plus heureux.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-018', 'th', 'ความสุขเริ่มตอนนี้', 'ตั้งแต่วันนี้คุณจะมีความสุขยิ่งขึ้น')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-018', 'hi', 'खुशी अब शुरू', 'आज से आप और भी खुश रहेंगे।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-018', 'tw', '幸福從現在開始', '從今天起，你會更加幸福。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('happiness-018', 'background', null, '/cards/happiness-002.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('thanks-011', 'thanks', '{"theme":"watercolor","palette":["#F4F1FF","#C7B8F5","#F9C6D3"],"seed":2058940}'::jsonb, '{"font":"noto-sans","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true,"style":"frame"}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('thanks-011', 'ko', '고마운 마음 전해요', '늘 배려해 주셔서 감사합니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-011', 'en', 'Sending My Thanks', 'Thank you for always being so kind.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-011', 'ja', '感謝を届けます', 'いつも気づかってくれてありがとう。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-011', 'zh', '送上谢意', '谢谢你一直这么体贴。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-011', 'es', 'Te envío mi gratitud', 'Gracias por ser siempre tan amable.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-011', 'vi', 'Gửi lời cảm ơn', 'Cảm ơn vì đã luôn chu đáo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-011', 'pt', 'Meu muito obrigado', 'Obrigado por ser sempre tão gentil.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-011', 'id', 'Kukirim terima kasih', 'Terima kasih selalu begitu baik.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-011', 'fr', 'Un grand merci', 'Merci d’être toujours aussi attentionné.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-011', 'th', 'ส่งคำขอบคุณ', 'ขอบคุณที่ใส่ใจกันเสมอ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-011', 'hi', 'आभार भेज रहे हैं', 'हमेशा इतने दयालु रहने के लिए धन्यवाद।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-011', 'tw', '送上謝意', '謝謝你一直這麼體貼。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('thanks-011', 'background', null, '/cards/thanks-001.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('thanks-012', 'thanks', '{"theme":"hearts","palette":["#FFE8EE","#FF8FAB","#E63E6D"],"seed":2066859}'::jsonb, '{"font":"gowun","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true,"style":"frame"}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('thanks-012', 'ko', '정말 감사합니다', '도와주신 덕분에 큰 힘이 되었어요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-012', 'en', 'Thank You So Much', 'Your help meant so much to me.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-012', 'ja', '本当にありがとう', '助けてくれて、とても心強かったです。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-012', 'zh', '真的很感谢', '你的帮助对我意义重大。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-012', 'es', 'Muchísimas gracias', 'Tu ayuda significó mucho para mí.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-012', 'vi', 'Cảm ơn thật nhiều', 'Sự giúp đỡ của bạn thật ý nghĩa với mình.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-012', 'pt', 'Muitíssimo obrigado', 'Sua ajuda significou muito para mim.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-012', 'id', 'Terima kasih banyak sekali', 'Bantuanmu sangat berarti bagiku.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-012', 'fr', 'Merci infiniment', 'Votre aide a compté énormément pour moi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-012', 'th', 'ขอบคุณมากจริงๆ', 'ความช่วยเหลือของคุณมีความหมายมาก')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-012', 'hi', 'बहुत-बहुत धन्यवाद', 'आपकी मदद मेरे लिए बहुत मायने रखती है।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-012', 'tw', '真的很感謝', '你的幫助對我意義重大。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('thanks-012', 'background', null, '/cards/thanks-002.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('thanks-013', 'thanks', '{"theme":"flowers","palette":["#FFE4EC","#F7A8C0","#E85D8A"],"seed":2074778}'::jsonb, '{"font":"jua","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true,"style":"frame"}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('thanks-013', 'ko', '감사합니다', '함께해 주신 모든 순간이 소중합니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-013', 'en', 'Thank You', 'Every moment with you is precious.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-013', 'ja', 'ありがとうございます', '一緒に過ごしたすべての時間が宝物です。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-013', 'zh', '谢谢你', '和你在一起的每一刻都很珍贵。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-013', 'es', 'Gracias', 'Cada momento contigo es valioso.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-013', 'vi', 'Cảm ơn', 'Mỗi khoảnh khắc bên bạn đều quý giá.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-013', 'pt', 'Obrigado', 'Cada momento com você é precioso.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-013', 'id', 'Terima kasih', 'Setiap momen bersamamu sangat berharga.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-013', 'fr', 'Merci', 'Chaque moment avec vous est précieux.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-013', 'th', 'ขอบคุณ', 'ทุกช่วงเวลากับคุณมีค่าเสมอ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-013', 'hi', 'धन्यवाद', 'आपके साथ हर पल अनमोल है।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-013', 'tw', '謝謝你', '和你在一起的每一刻都很珍貴。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('thanks-013', 'background', null, '/cards/thanks-001.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('thanks-014', 'thanks', '{"theme":"simple","palette":["#FFF8F0","#D8B48A","#8B5E3C"],"seed":2082697}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true,"style":"frame"}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('thanks-014', 'ko', '덕분입니다', '당신 덕분에 오늘도 웃습니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-014', 'en', 'All Thanks to You', 'Thanks to you, I am smiling today.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-014', 'ja', 'あなたのおかげです', 'あなたのおかげで今日も笑顔です。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-014', 'zh', '多亏了你', '因为你，我今天也在微笑。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-014', 'es', 'Gracias a ti', 'Gracias a ti, hoy sonrío.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-014', 'vi', 'Nhờ có bạn', 'Nhờ có bạn, hôm nay mình lại mỉm cười.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-014', 'pt', 'Graças a você', 'Graças a você, hoje estou sorrindo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-014', 'id', 'Berkat kamu', 'Berkat kamu, hari ini aku tersenyum.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-014', 'fr', 'Grâce à vous', 'Grâce à vous, je souris aujourd’hui.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-014', 'th', 'เพราะคุณ', 'เพราะคุณ วันนี้จึงยิ้มได้')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-014', 'hi', 'सब आपकी बदौलत', 'आपकी वजह से आज चेहरे पर मुस्कान है।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-014', 'tw', '多虧了你', '因為你，我今天也在微笑。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('thanks-014', 'background', null, '/cards/thanks-002.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('thanks-015', 'thanks', '{"theme":"watercolor","palette":["#EFFAF4","#A8E6CF","#FFD3B6"],"seed":2090616}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true,"style":"frame"}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('thanks-015', 'ko', '마음 깊이 감사해요', '받은 사랑 꼭 갚을게요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-015', 'en', 'Deeply Grateful', 'I will return the love you have given me.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-015', 'ja', '心から感謝します', 'もらった愛を、きっとお返しします。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-015', 'zh', '深深感谢', '你给我的爱，我一定会回报。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-015', 'es', 'Profundamente agradecido', 'Te devolveré todo el cariño que me has dado.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-015', 'vi', 'Biết ơn sâu sắc', 'Mình sẽ đáp lại tình cảm bạn đã dành cho mình.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-015', 'pt', 'Profundamente grato', 'Vou retribuir todo o carinho que recebi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-015', 'id', 'Sangat berterima kasih', 'Aku akan membalas kasih sayang yang kamu berikan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-015', 'fr', 'Profondément reconnaissant', 'Je vous rendrai tout l’amour que j’ai reçu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-015', 'th', 'ขอบคุณสุดหัวใจ', 'จะตอบแทนความรักที่ได้รับนะ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-015', 'hi', 'तहे दिल से आभार', 'आपका दिया प्यार सदा याद रहेगा।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-015', 'tw', '深深感謝', '你給我的愛，我一定會回報。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('thanks-015', 'background', null, '/cards/thanks-001.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('luck-011', 'luck', '{"theme":"clover","palette":["#EAF8E6","#6BBF59","#2E7D32"],"seed":2098535}'::jsonb, '{"font":"noto-sans","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('luck-011', 'ko', '좋은 소식 있기를', '기다리시는 소식이 곧 찾아오길.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-011', 'en', 'Hoping for Good News', 'May the news you are waiting for come soon.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-011', 'ja', 'いい知らせがありますように', '待っている知らせがすぐ届きますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-011', 'zh', '愿有好消息', '愿你等待的消息很快到来。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-011', 'es', 'Ojalá lleguen buenas noticias', 'Que la noticia que esperas llegue pronto.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-011', 'vi', 'Mong tin vui đến', 'Mong tin bạn đang chờ sẽ sớm đến.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-011', 'pt', 'Que venham boas notícias', 'Que a notícia que você espera chegue logo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-011', 'id', 'Semoga ada kabar baik', 'Semoga kabar yang kamu tunggu segera datang.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-011', 'fr', 'En attendant de bonnes nouvelles', 'Que la nouvelle que vous attendez arrive vite.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-011', 'th', 'ขอให้มีข่าวดี', 'ขอให้ข่าวที่รอคอยมาถึงเร็วๆ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-011', 'hi', 'अच्छी ख़बर की उम्मीद', 'जिस ख़बर का इंतज़ार है, वह जल्द आए।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-011', 'tw', '願有好訊息', '願你等待的訊息很快到來。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('luck-011', 'background', null, '/cards/theme-luck2-bell.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('luck-012', 'luck', '{"theme":"golden","palette":["#2B2116","#E9A23B","#FFD27A"],"seed":2106454}'::jsonb, '{"font":"gowun","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('luck-012', 'ko', '행운이 가득', '오늘 하루 행운이 당신 편이에요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-012', 'en', 'Luck Is on Your Side', 'Luck is on your side today.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-012', 'ja', '幸運がいっぱい', '今日は幸運があなたの味方です。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-012', 'zh', '好运连连', '今天好运站在你这边。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-012', 'es', 'La suerte está de tu lado', 'Hoy la suerte está de tu lado.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-012', 'vi', 'May mắn đứng về phía bạn', 'Hôm nay may mắn đứng về phía bạn.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-012', 'pt', 'A sorte está do seu lado', 'Hoje a sorte está do seu lado.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-012', 'id', 'Keberuntungan di pihakmu', 'Hari ini keberuntungan ada di pihakmu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-012', 'fr', 'La chance est de votre côté', 'Aujourd’hui, la chance est avec vous.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-012', 'th', 'โชคเข้าข้าง', 'วันนี้โชคเข้าข้างคุณ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-012', 'hi', 'क़िस्मत आपके साथ है', 'आज क़िस्मत आपका साथ दे रही है।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-012', 'tw', '好運連連', '今天好運站在你這邊。')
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
insert into public.card_translations (card_id, language, title, body) values ('luck-013', 'tw', '祝你大獲成功', '願你每一份努力都有豐碩成果。')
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
insert into public.card_translations (card_id, language, title, body) values ('luck-014', 'tw', '福氣滾滾來', '願福氣一個接一個來到你身邊。')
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
insert into public.card_translations (card_id, language, title, body) values ('luck-015', 'tw', '幸運四葉草', '願小小的幸運帶來大大的快樂。')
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
insert into public.card_translations (card_id, language, title, body) values ('evening-011', 'tw', '祝你晚上好好休息', '今天真的辛苦了。')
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
insert into public.card_translations (card_id, language, title, body) values ('evening-012', 'tw', '晚霞很美', '願你的心像晚霞一樣溫暖。')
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
insert into public.card_translations (card_id, language, title, body) values ('christmas-005', 'tw', '聖誕快樂', '謝謝你這一年的陪伴。')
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
insert into public.card_translations (card_id, language, title, body) values ('christmas-006', 'tw', '蒙福的聖誕', '願祝福與你的家人同在。')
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
insert into public.card_translations (card_id, language, title, body) values ('christmas-007', 'tw', '白色聖誕', '願潔白的幸福像雪花一樣飄落。')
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
insert into public.card_translations (card_id, language, title, body) values ('christmas-008', 'tw', '聖誕禮物', '你是我最好的禮物。')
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
insert into public.card_translations (card_id, language, title, body) values ('christmas-009', 'tw', '星光聖誕', '願你的聖誕像星星一樣閃耀。')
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
insert into public.card_translations (card_id, language, title, body) values ('christmas-010', 'tw', '滿懷愛意的聖誕', '帶著滿滿的愛送給你。')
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
insert into public.card_translations (card_id, language, title, body) values ('christmas-011', 'tw', '假期愉快', '祝你假期輕鬆愉快。')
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
commit;
