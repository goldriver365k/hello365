-- HelloCard365 setup 3: card data part 2 of 9 (safe to run again)
begin;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('health-008', 'background', null, '/cards/theme-health2-teahills.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('health-009', 'health', '{"theme":"sunrise","palette":["#FFC3A0","#FFAFBD","#FF8C6B"],"seed":308841}'::jsonb, '{"font":"gowun","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('health-009', 'ko', '건강한 하루', '물 많이 드시고 건강 챙기세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-009', 'en', 'A Healthy Day', 'Drink plenty of water and take care.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-009', 'ja', '健康な一日', 'お水をたくさん飲んで、体をいたわってね。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-009', 'zh', '健康的一天', '多喝水，照顾好自己。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-009', 'es', 'Un día saludable', 'Toma mucha agua y cuídate.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-009', 'vi', 'Một ngày khỏe mạnh', 'Uống nhiều nước và chăm sóc bản thân nhé.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-009', 'pt', 'Um dia saudável', 'Beba bastante água e se cuide.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-009', 'id', 'Hari yang sehat', 'Minum air yang banyak dan jaga dirimu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-009', 'fr', 'Une journée en forme', 'Buvez beaucoup d’eau et prenez soin de vous.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-009', 'th', 'วันที่แข็งแรง', 'ดื่มน้ำเยอะๆ และดูแลตัวเองนะ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-009', 'hi', 'सेहतमंद दिन', 'खूब पानी पिएँ और अपना ध्यान रखें।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-009', 'tw', '健康的一天', '多喝水，照顧好自己。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-009', 'de', 'Ein gesunder Tag', 'Trink viel Wasser und gib auf dich acht.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-009', 'it', 'Una giornata sana', 'Bevi molta acqua e abbi cura di te.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-009', 'ru', 'Здоровый день', 'Пейте больше воды и берегите себя.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-009', 'tr', 'Sağlıklı bir gün', 'Bol su iç ve kendine iyi bak.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-009', 'ms', 'Hari yang sihat', 'Minum banyak air dan jaga diri.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-009', 'fil', 'Isang malusog na araw', 'Uminom ng maraming tubig at alagaan ang sarili.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-009', 'bn', 'একটি সুস্থ দিন', 'প্রচুর পানি পান করুন আর নিজের যত্ন নিন।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-009', 'ar', 'يوم صحي', 'اشرب الكثير من الماء واعتنِ بنفسك.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('health-009', 'background', null, '/cards/theme-health2-stream.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('health-010', 'health', '{"theme":"simple","palette":["#FFF8F0","#D8B48A","#8B5E3C"],"seed":316760}'::jsonb, '{"font":"jua","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('health-010', 'ko', '무병장수하세요', '오래오래 건강하게 함께해요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-010', 'en', 'Long and Healthy Life', 'Let us stay healthy together for many years.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-010', 'ja', 'いつまでも元気に', 'これからもずっと元気で一緒にいましょう。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-010', 'zh', '健康长寿', '让我们健健康康，一起走过很多年。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-010', 'es', 'Larga vida con salud', 'Sigamos sanos y juntos por muchos años.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-010', 'vi', 'Sống lâu, sống khỏe', 'Cùng nhau khỏe mạnh thật nhiều năm nữa nhé.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-010', 'pt', 'Vida longa e saudável', 'Vamos ficar saudáveis juntos por muitos anos.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-010', 'id', 'Panjang umur dan sehat', 'Mari tetap sehat bersama bertahun-tahun lagi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-010', 'fr', 'Longue vie en bonne santé', 'Restons en forme ensemble pendant de longues années.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-010', 'th', 'อายุยืนสุขภาพดี', 'ขอให้เราแข็งแรงไปด้วยกันอีกนานแสนนาน')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-010', 'hi', 'लंबी और स्वस्थ आयु', 'आइए, बरसों तक साथ-साथ स्वस्थ रहें।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-010', 'tw', '健康長壽', '讓我們健健康康，一起走過很多年。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-010', 'de', 'Ein langes, gesundes Leben', 'Lass uns noch viele Jahre gemeinsam gesund bleiben.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-010', 'it', 'Una vita lunga e sana', 'Restiamo in salute insieme per tanti anni.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-010', 'ru', 'Долгой и здоровой жизни', 'Давайте оставаться здоровыми вместе много лет.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-010', 'tr', 'Uzun ve sağlıklı bir ömür', 'Uzun yıllar birlikte sağlıklı kalalım.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-010', 'ms', 'Hidup panjang dan sihat', 'Marilah kita kekal sihat bersama-sama untuk bertahun-tahun.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-010', 'fil', 'Mahaba at malusog na buhay', 'Manatili tayong malusog nang sabay sa maraming taon.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-010', 'bn', 'দীর্ঘ ও সুস্থ জীবন', 'আসুন, অনেক বছর একসঙ্গে সুস্থ থাকি।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-010', 'ar', 'حياة طويلة وصحية', 'لنبقَ بصحة جيدة معًا سنوات طويلة.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('health-010', 'background', null, '/cards/theme-health2-mountain.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('health-011', 'health', '{"theme":"nature","palette":["#CDEFD8","#7CC49A","#3E8E63"],"seed":324679}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('health-011', 'ko', '건강 잘 챙기세요', '무리하지 마시고 편안한 하루 되세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-011', 'en', 'Take Good Care', 'Do not overdo it — have a relaxing day.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-011', 'ja', 'ご自愛ください', '無理をせず、ゆったりした一日を。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-011', 'zh', '好好照顾自己', '别太累了，轻松度过今天吧。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-011', 'es', 'Cuídate mucho', 'No te esfuerces de más; ten un día tranquilo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-011', 'vi', 'Chăm sóc bản thân nhé', 'Đừng làm việc quá sức, hãy thư thả hôm nay.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-011', 'pt', 'Cuide-se bem', 'Não exagere; tenha um dia tranquilo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-011', 'id', 'Jaga dirimu', 'Jangan terlalu memaksakan diri; santai saja hari ini.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-011', 'fr', 'Ménagez-vous', 'N’en faites pas trop ; passez une journée tranquille.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-011', 'th', 'ดูแลตัวเองดีๆ', 'อย่าหักโหมนะ พักผ่อนสบายๆ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-011', 'hi', 'अपना ख़याल रखें', 'ज़्यादा थकें नहीं, आराम से दिन बिताएँ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-011', 'tw', '好好照顧自己', '別太累了，輕鬆度過今天吧。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-011', 'de', 'Gib gut auf dich acht', 'Übertreib es nicht – hab einen entspannten Tag.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-011', 'it', 'Abbi cura di te', 'Non esagerare: passa una giornata rilassante.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-011', 'ru', 'Берегите себя', 'Не переутомляйтесь — проведите спокойный день.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-011', 'tr', 'Kendine iyi bak', 'Fazla yorulma — rahat bir gün geçir.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-011', 'ms', 'Jaga diri baik-baik', 'Jangan terlalu memaksa diri — nikmati hari yang santai.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-011', 'fil', 'Alagaan mo ang sarili mo', 'Huwag magpakapagod — magkaroon ng nakakarelaks na araw.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-011', 'bn', 'ভালো করে যত্ন নিন', 'বেশি ধকল নেবেন না — আরামে একটি দিন কাটান।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-011', 'ar', 'اعتنِ بنفسك جيدًا', 'لا تُرهق نفسك — واستمتع بيوم هادئ.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('health-011', 'background', null, '/cards/health-002.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('health-012', 'health', '{"theme":"leaves","palette":["#EAF7E5","#8BC34A","#4C8C2B"],"seed":332598}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('health-012', 'ko', '튼튼한 하루', '웃음이 최고의 보약입니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-012', 'en', 'A Strong Day', 'Laughter is the best medicine.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-012', 'ja', '元気な一日', '笑いはいちばんの薬です。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-012', 'zh', '强健的一天', '笑是最好的良药。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-012', 'es', 'Un día con fuerza', 'La risa es la mejor medicina.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-012', 'vi', 'Một ngày khỏe khoắn', 'Tiếng cười là liều thuốc tốt nhất.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-012', 'pt', 'Um dia forte', 'Rir é o melhor remédio.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-012', 'id', 'Hari yang kuat', 'Tertawa adalah obat terbaik.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-012', 'fr', 'Une journée en pleine forme', 'Le rire est le meilleur des remèdes.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-012', 'th', 'วันที่แข็งแรง', 'เสียงหัวเราะคือยาวิเศษ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-012', 'hi', 'मज़बूत दिन', 'हँसी सबसे अच्छी दवा है।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-012', 'tw', '強健的一天', '笑是最好的良藥。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-012', 'de', 'Ein kraftvoller Tag', 'Lachen ist die beste Medizin.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-012', 'it', 'Una giornata forte', 'La risata è la miglior medicina.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-012', 'ru', 'Бодрый день', 'Смех — лучшее лекарство.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-012', 'tr', 'Güçlü bir gün', 'Gülmek en iyi ilaçtır.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-012', 'ms', 'Hari yang kuat', 'Ketawa ialah ubat terbaik.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-012', 'fil', 'Isang malakas na araw', 'Ang tawa ang pinakamahusay na gamot.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-012', 'bn', 'শক্তিশালী একটি দিন', 'হাসিই সেরা ওষুধ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-012', 'ar', 'يوم قوي', 'الضحك أفضل دواء.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('health-012', 'background', null, '/cards/theme-health2-fruit.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('health-013', 'health', '{"theme":"watercolor","palette":["#FDF2E9","#F8C8A8","#A8D8EA"],"seed":340517}'::jsonb, '{"font":"noto-sans","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('health-013', 'ko', '건강을 기원합니다', '하루하루 더 건강해지시길.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-013', 'en', 'Wishing You Wellness', 'May you grow healthier day by day.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-013', 'ja', '健康を祈って', '一日一日、もっと元気になりますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-013', 'zh', '祝你安康', '愿你一天比一天更健康。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-013', 'es', 'Te deseo bienestar', 'Que cada día estés más sano.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-013', 'vi', 'Chúc bạn an khang', 'Mong bạn mỗi ngày một khỏe hơn.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-013', 'pt', 'Desejo bem-estar', 'Que você fique mais saudável a cada dia.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-013', 'id', 'Semoga sehat selalu', 'Semoga makin sehat dari hari ke hari.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-013', 'fr', 'Je vous souhaite du bien-être', 'Que chaque jour vous rende plus fort.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-013', 'th', 'ขอให้สุขภาพดี', 'ขอให้แข็งแรงขึ้นทุกวัน')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-013', 'hi', 'आरोग्य की शुभकामना', 'आप दिन-ब-दिन और स्वस्थ होते जाएँ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-013', 'tw', '祝你安康', '願你一天比一天更健康。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-013', 'de', 'Ich wünsche dir Wohlbefinden', 'Du sollst mit jedem Tag gesünder werden.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-013', 'it', 'Ti auguro benessere', 'Che tu possa stare meglio giorno dopo giorno.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-013', 'ru', 'Желаю самочувствия', 'Пусть с каждым днём вам становится лучше.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-013', 'tr', 'Sana sağlık diliyorum', 'Her gün biraz daha sağlıklı ol.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-013', 'ms', 'Semoga anda sejahtera', 'Semoga anda bertambah sihat dari hari ke hari.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-013', 'fil', 'Nais ko ang iyong kagalingan', 'Nawa''y lalo kang lumusog araw-araw.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-013', 'bn', 'আপনার সুস্থতা কামনা করি', 'দিন দিন আরও সুস্থ হয়ে উঠুন।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-013', 'ar', 'أتمنى لك العافية', 'لتزداد صحة يومًا بعد يوم.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('health-013', 'background', null, '/cards/health-001.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('health-014', 'health', '{"theme":"sunrise","palette":["#F9D976","#F39F86","#E9A23B"],"seed":348436}'::jsonb, '{"font":"gowun","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('health-014', 'ko', '몸 건강히 지내세요', '보고 싶은 마음 담아 건강을 빕니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-014', 'en', 'Stay Well', 'Missing you and wishing you good health.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-014', 'ja', '元気でいてね', '会いたい気持ちを込めて、健康を祈ります。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-014', 'zh', '保重哦', '想念你，也祝你身体健康。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-014', 'es', 'Que estés bien', 'Te extraño y te deseo mucha salud.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-014', 'vi', 'Giữ sức khỏe nhé', 'Nhớ bạn và chúc bạn luôn khỏe mạnh.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-014', 'pt', 'Fique bem', 'Com saudade, desejo muita saúde.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-014', 'id', 'Sehat-sehat ya', 'Rindu kamu, semoga selalu sehat.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-014', 'fr', 'Portez-vous bien', 'Vous me manquez ; je vous souhaite la santé.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-014', 'th', 'รักษาสุขภาพนะ', 'คิดถึงและขอให้สุขภาพแข็งแรง')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-014', 'hi', 'स्वस्थ रहें', 'आपकी याद आती है, सेहत का ध्यान रखिए।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-014', 'tw', '保重哦', '想念你，也祝你身體健康。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-014', 'de', 'Bleib gesund', 'Ich vermisse dich und wünsche dir beste Gesundheit.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-014', 'it', 'Stai bene', 'Mi manchi e ti auguro buona salute.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-014', 'ru', 'Будьте здоровы', 'Скучаю по вам и желаю хорошего здоровья.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-014', 'tr', 'İyi ol', 'Seni özlüyorum ve sana sağlık diliyorum.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-014', 'ms', 'Kekal sihat', 'Rindu anda dan mendoakan kesihatan yang baik.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-014', 'fil', 'Mag-ingat ka', 'Miss na kita at nais ko ang mabuting kalusugan mo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-014', 'bn', 'ভালো থাকুন', 'আপনাকে মিস করি, আপনার সুস্বাস্থ্য কামনা করি।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-014', 'ar', 'كن بخير', 'أشتاق إليك وأتمنى لك صحة جيدة.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('health-014', 'background', null, '/cards/health-002.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('health-015', 'health', '{"theme":"simple","palette":["#FFFCF5","#E9A23B","#B9761A"],"seed":356355}'::jsonb, '{"font":"jua","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('health-015', 'ko', '건강한 미소', '건강한 웃음이 가득한 하루 되세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-015', 'en', 'A Healthy Smile', 'Have a day full of healthy laughter.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-015', 'ja', '元気な笑顔', '明るい笑い声でいっぱいの一日を。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-015', 'zh', '健康的笑容', '愿你今天充满健康的笑声。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-015', 'es', 'Una sonrisa sana', 'Que tengas un día lleno de risas.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-015', 'vi', 'Nụ cười khỏe mạnh', 'Chúc một ngày ngập tràn tiếng cười.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-015', 'pt', 'Sorriso saudável', 'Tenha um dia cheio de risadas.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-015', 'id', 'Senyum sehat', 'Semoga harimu penuh tawa.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-015', 'fr', 'Un sourire en forme', 'Une journée pleine de rires.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-015', 'th', 'ยิ้มสดใส', 'ขอให้วันนี้มีแต่เสียงหัวเราะ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-015', 'hi', 'सेहतमंद मुस्कान', 'आपका दिन खुलकर हँसने में बीते।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-015', 'tw', '健康的笑容', '願你今天充滿健康的笑聲。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-015', 'de', 'Ein gesundes Lächeln', 'Hab einen Tag voller gesunden Lachens.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-015', 'it', 'Un sorriso sano', 'Passa una giornata piena di risate sane.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-015', 'ru', 'Здоровая улыбка', 'Пусть день будет полон здорового смеха.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-015', 'tr', 'Sağlıklı bir gülümseme', 'Sağlıklı kahkahalarla dolu bir gün geçir.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-015', 'ms', 'Senyuman yang sihat', 'Semoga hari anda penuh dengan ketawa yang sihat.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-015', 'fil', 'Malusog na ngiti', 'Magkaroon ka ng araw na puno ng malusog na tawa.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-015', 'bn', 'সুস্থ হাসি', 'সুস্থ হাসিতে ভরা একটি দিন কাটুক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-015', 'ar', 'ابتسامة صحية', 'ليكن يومك مليئًا بالضحك الصحي.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('health-015', 'background', null, '/cards/health-003.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('happiness-001', 'happiness', '{"theme":"flowers","palette":["#FFE4EC","#F7A8C0","#E85D8A"],"seed":364274}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, true, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('happiness-001', 'ko', '행복하세요', '오늘 하루 행복이 가득하길 바랍니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-001', 'en', 'Be Happy', 'May your day be filled with happiness.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-001', 'ja', '幸せな一日を', '今日一日が幸せでいっぱいになりますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-001', 'zh', '祝你幸福', '愿你今天充满幸福。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-001', 'es', 'Sé feliz', 'Que tu día esté lleno de felicidad.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-001', 'vi', 'Hạnh phúc nhé', 'Chúc ngày của bạn ngập tràn hạnh phúc.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-001', 'pt', 'Seja feliz', 'Que seu dia seja cheio de felicidade.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-001', 'id', 'Bahagia selalu', 'Semoga harimu dipenuhi kebahagiaan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-001', 'fr', 'Soyez heureux', 'Que votre journée soit remplie de bonheur.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-001', 'th', 'มีความสุขนะ', 'ขอให้วันนี้เต็มไปด้วยความสุข')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-001', 'hi', 'खुश रहें', 'आपका दिन खुशियों से भरा रहे।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-001', 'tw', '祝你幸福', '願你今天充滿幸福。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-001', 'de', 'Sei glücklich', 'Dein Tag soll voller Glück sein.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-001', 'it', 'Sii felice', 'Che la tua giornata sia piena di felicità.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-001', 'ru', 'Будьте счастливы', 'Пусть ваш день будет полон счастья.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-001', 'tr', 'Mutlu ol', 'Günün mutlulukla dolsun.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-001', 'ms', 'Hiduplah bahagia', 'Semoga hari anda dipenuhi kebahagiaan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-001', 'fil', 'Maging masaya', 'Nawa''y mapuno ng kaligayahan ang araw mo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-001', 'bn', 'সুখী হোন', 'আপনার দিন সুখে ভরে উঠুক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-001', 'ar', 'كن سعيدًا', 'ليمتلئ يومك بالسعادة.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('happiness-001', 'background', null, '/cards/happiness-001.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('happiness-002', 'happiness', '{"theme":"hearts","palette":["#FFE8EE","#FF8FAB","#E63E6D"],"seed":372193}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, true, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('happiness-002', 'ko', '행복한 하루', '작은 일에도 웃을 수 있는 하루 되세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-002', 'en', 'A Happy Day', 'Find reasons to smile in little things.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-002', 'ja', 'ハッピーな一日', '小さなことにも笑顔になれる一日を。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-002', 'zh', '快乐的一天', '愿你在小事中也能找到微笑。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-002', 'es', 'Un día feliz', 'Encuentra motivos para sonreír en las cosas pequeñas.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-002', 'vi', 'Một ngày hạnh phúc', 'Hãy mỉm cười cả với những điều nhỏ bé.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-002', 'pt', 'Um dia feliz', 'Encontre motivos para sorrir nas pequenas coisas.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-002', 'id', 'Hari yang bahagia', 'Temukan alasan tersenyum dalam hal-hal kecil.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-002', 'fr', 'Une journée heureuse', 'Trouvez des raisons de sourire dans les petites choses.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-002', 'th', 'วันแห่งความสุข', 'หาเหตุผลยิ้มได้จากเรื่องเล็กๆ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-002', 'hi', 'खुशियों भरा दिन', 'छोटी-छोटी बातों में मुस्कुराने की वजह ढूँढें।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-002', 'tw', '快樂的一天', '願你在小事中也能找到微笑。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-002', 'de', 'Ein glücklicher Tag', 'Finde in den kleinen Dingen Gründe zum Lächeln.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-002', 'it', 'Una giornata felice', 'Trova motivi per sorridere nelle piccole cose.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-002', 'ru', 'Счастливый день', 'Находите поводы для улыбки в мелочах.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-002', 'tr', 'Mutlu bir gün', 'Küçük şeylerde gülümsemek için sebepler bul.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-002', 'ms', 'Hari yang bahagia', 'Cari sebab untuk tersenyum dalam perkara kecil.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-002', 'fil', 'Isang masayang araw', 'Humanap ng dahilan para ngumiti sa maliliit na bagay.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-002', 'bn', 'একটি সুখের দিন', 'ছোট ছোট জিনিসে হাসির কারণ খুঁজে নিন।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-002', 'ar', 'يوم سعيد', 'ابحث عن أسباب للابتسام في الأشياء الصغيرة.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('happiness-002', 'background', null, '/cards/happiness-002.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('happiness-003', 'happiness', '{"theme":"watercolor","palette":["#EFFAF4","#A8E6CF","#FFD3B6"],"seed":380112}'::jsonb, '{"font":"noto-sans","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('happiness-003', 'ko', '늘 행복하세요', '당신의 행복을 진심으로 응원합니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-003', 'en', 'Always Be Happy', 'Sincerely cheering for your happiness.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-003', 'ja', 'いつも幸せに', 'あなたの幸せを心から応援しています。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-003', 'zh', '永远幸福', '真心为你的幸福加油。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-003', 'es', 'Siempre feliz', 'De corazón deseo tu felicidad.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-003', 'vi', 'Luôn hạnh phúc nhé', 'Thật lòng mong bạn luôn hạnh phúc.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-003', 'pt', 'Sempre feliz', 'Torço de coração pela sua felicidade.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-003', 'id', 'Selalu bahagia', 'Dengan tulus aku mendoakan kebahagiaanmu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-003', 'fr', 'Toujours heureux', 'Je vous souhaite sincèrement le bonheur.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-003', 'th', 'มีความสุขเสมอ', 'ขอเป็นกำลังใจให้คุณมีความสุขจากใจจริง')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-003', 'hi', 'सदा खुश रहें', 'आपकी खुशी के लिए दिल से शुभकामनाएँ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-003', 'tw', '永遠幸福', '真心為你的幸福加油。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-003', 'de', 'Immer glücklich', 'Ich drücke dir von Herzen die Daumen für dein Glück.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-003', 'it', 'Sempre felice', 'Faccio sinceramente il tifo per la tua felicità.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-003', 'ru', 'Всегда счастья', 'От всего сердца болею за ваше счастье.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-003', 'tr', 'Hep mutlu ol', 'Mutluluğun için içtenlikle tezahürat yapıyorum.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-003', 'ms', 'Sentiasa bahagia', 'Saya ikhlas menyokong kebahagiaan anda.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-003', 'fil', 'Laging masaya', 'Taos-puso akong sumusuporta sa kaligayahan mo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-003', 'bn', 'সবসময় সুখী থাকুন', 'আপনার সুখের জন্য আন্তরিকভাবে শুভকামনা।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-003', 'ar', 'دائمًا سعيد', 'أشجع سعادتك من كل قلبي.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('happiness-003', 'background', null, '/cards/happiness-003.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('happiness-004', 'happiness', '{"theme":"golden","palette":["#2B2116","#E9A23B","#FFD27A"],"seed":388031}'::jsonb, '{"font":"gowun","titleSize":84,"bodySize":50,"color":"#FFFFFF","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('happiness-004', 'ko', '행복 가득', '좋은 일들이 줄줄이 찾아오길.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-004', 'en', 'Full of Happiness', 'May good things come your way, one after another.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-004', 'ja', '幸せいっぱい', 'いいことが次々とやってきますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-004', 'zh', '满满的幸福', '愿好事一件接一件地来到你身边。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-004', 'es', 'Lleno de felicidad', 'Que las cosas buenas lleguen una tras otra.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-004', 'vi', 'Ngập tràn hạnh phúc', 'Mong điều tốt lành nối tiếp nhau đến với bạn.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-004', 'pt', 'Cheio de felicidade', 'Que coisas boas cheguem uma atrás da outra.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-004', 'id', 'Penuh kebahagiaan', 'Semoga hal baik datang silih berganti.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-004', 'fr', 'Plein de bonheur', 'Que les bonnes nouvelles s’enchaînent.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-004', 'th', 'ความสุขเต็มเปี่ยม', 'ขอให้เรื่องดีๆ เข้ามาไม่ขาดสาย')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-004', 'hi', 'खुशियाँ ही खुशियाँ', 'एक के बाद एक अच्छी बातें आपके पास आएँ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-004', 'tw', '滿滿的幸福', '願好事一件接一件地來到你身邊。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-004', 'de', 'Voller Glück', 'Eins nach dem anderen Gutes soll zu dir kommen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-004', 'it', 'Pieno di felicità', 'Che le cose belle arrivino una dopo l’altra.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-004', 'ru', 'Полно счастья', 'Пусть хорошее приходит одно за другим.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-004', 'tr', 'Mutluluk dolu', 'Güzel şeyler birbiri ardına gelsin.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-004', 'ms', 'Penuh kebahagiaan', 'Semoga perkara baik datang satu demi satu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-004', 'fil', 'Puno ng kaligayahan', 'Nawa''y sunud-sunod na dumating ang magagandang bagay.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-004', 'bn', 'সুখে ভরা', 'একের পর এক ভালো কিছু আপনার কাছে আসুক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-004', 'ar', 'مليء بالسعادة', 'لتأتِ الأشياء الجميلة إليك واحدة تلو الأخرى.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('happiness-004', 'background', null, '/cards/theme-happiness2-rainbow.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('happiness-005', 'happiness', '{"theme":"animal","palette":["#FFF5E6","#F4B183","#8B5E3C"],"seed":395950}'::jsonb, '{"font":"jua","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('happiness-005', 'ko', '기쁨 가득한 하루', '마음이 즐거운 하루 되세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-005', 'en', 'A Joyful Day', 'Have a day that delights your heart.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-005', 'ja', '喜びあふれる一日', '心がはずむ一日になりますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-005', 'zh', '喜悦的一天', '愿你今天心情愉悦。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-005', 'es', 'Un día alegre', 'Que tengas un día que alegre tu corazón.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-005', 'vi', 'Một ngày vui vẻ', 'Chúc bạn một ngày thật vui trong lòng.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-005', 'pt', 'Um dia alegre', 'Tenha um dia que alegre o seu coração.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-005', 'id', 'Hari yang ceria', 'Semoga harimu menggembirakan hati.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-005', 'fr', 'Une journée joyeuse', 'Une journée qui réjouit le cœur.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-005', 'th', 'วันที่สนุกสนาน', 'ขอให้วันนี้ใจเบิกบาน')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-005', 'hi', 'आनंदमय दिन', 'आपका दिन मन को प्रसन्न कर दे।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-005', 'tw', '喜悅的一天', '願你今天心情愉悅。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-005', 'de', 'Ein fröhlicher Tag', 'Hab einen Tag, der dein Herz erfreut.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-005', 'it', 'Una giornata gioiosa', 'Passa una giornata che rallegra il cuore.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-005', 'ru', 'Радостный день', 'Пусть день радует ваше сердце.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-005', 'tr', 'Neşeli bir gün', 'Kalbini sevindiren bir gün geçir.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-005', 'ms', 'Hari yang gembira', 'Semoga hari anda menggembirakan hati.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-005', 'fil', 'Isang masayang araw', 'Magkaroon ka ng araw na nagpapasaya ng puso.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-005', 'bn', 'আনন্দময় একটি দিন', 'এমন একটি দিন কাটান যা মন ভরিয়ে দেয়।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-005', 'ar', 'يوم مبهج', 'ليكن يومك مما يُفرح القلب.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('happiness-005', 'background', null, '/cards/theme-happiness2-bubbles.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('happiness-006', 'happiness', '{"theme":"flowers","palette":["#EEE6FF","#B79CFF","#F6A6C9"],"seed":403869}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('happiness-006', 'ko', '행복을 전해요', '이 카드에 작은 행복을 담아 보냅니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-006', 'en', 'Sending Happiness', 'Sending a little happiness with this card.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-006', 'ja', '幸せを届けます', 'このカードに小さな幸せを込めて。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-006', 'zh', '送你幸福', '这张卡片里装着一份小小的幸福。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-006', 'es', 'Te envío felicidad', 'Con esta tarjeta va un poquito de felicidad.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-006', 'vi', 'Gửi bạn hạnh phúc', 'Gửi kèm tấm thiệp này một chút hạnh phúc.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-006', 'pt', 'Enviando felicidade', 'Junto com este cartão vai um pouquinho de felicidade.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-006', 'id', 'Kukirim kebahagiaan', 'Bersama kartu ini kukirim sedikit kebahagiaan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-006', 'fr', 'Un peu de bonheur', 'Avec cette carte, je vous envoie un peu de bonheur.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-006', 'th', 'ส่งความสุขให้', 'ส่งความสุขเล็กๆ มากับการ์ดใบนี้')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-006', 'hi', 'खुशियाँ भेज रहे हैं', 'इस कार्ड के साथ थोड़ी सी खुशी भेज रहे हैं।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-006', 'tw', '送你幸福', '這張卡片裡裝著一份小小的幸福。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-006', 'de', 'Glück für dich', 'Mit dieser Karte schicke ich dir ein bisschen Glück.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-006', 'it', 'Ti mando felicità', 'Con questo biglietto ti mando un po’ di felicità.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-006', 'ru', 'Посылаю счастье', 'Отправляю вам немного счастья в этой открытке.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-006', 'tr', 'Mutluluk gönderiyorum', 'Bu kartla sana biraz mutluluk yolluyorum.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-006', 'ms', 'Menghantar kebahagiaan', 'Menghantar sedikit kebahagiaan dengan kad ini.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-006', 'fil', 'Nagpapadala ng kaligayahan', 'Nagpapadala ng kaunting saya sa card na ito.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-006', 'bn', 'সুখ পাঠাচ্ছি', 'এই কার্ডের সঙ্গে একটু সুখ পাঠালাম।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-006', 'ar', 'أرسل لك السعادة', 'أرسل لك بعض السعادة مع هذه البطاقة.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('happiness-006', 'background', null, '/cards/theme-happiness2-kitten.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('happiness-007', 'happiness', '{"theme":"hearts","palette":["#FFE8EE","#FF8FAB","#E63E6D"],"seed":411788}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('happiness-007', 'ko', '오늘도 행복하게', '웃음꽃이 활짝 피는 하루 되세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-007', 'en', 'Happy Today', 'May laughter bloom all day long.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-007', 'ja', '今日も幸せに', '笑顔の花が咲く一日を。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-007', 'zh', '今天也幸福', '愿笑容整天绽放。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-007', 'es', 'Feliz hoy', 'Que la risa florezca todo el día.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-007', 'vi', 'Hôm nay thật vui', 'Mong tiếng cười nở rộ suốt cả ngày.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-007', 'pt', 'Feliz hoje', 'Que o riso floresça o dia inteiro.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-007', 'id', 'Bahagia hari ini', 'Semoga tawa bermekaran sepanjang hari.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-007', 'fr', 'Heureux aujourd’hui', 'Que les rires fleurissent toute la journée.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-007', 'th', 'สุขใจวันนี้', 'ขอให้เสียงหัวเราะเบ่งบานทั้งวัน')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-007', 'hi', 'आज खुश रहें', 'दिन भर हँसी के फूल खिलते रहें।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-007', 'tw', '今天也幸福', '願笑容整天綻放。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-007', 'de', 'Glücklich heute', 'Lachen soll den ganzen Tag erblühen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-007', 'it', 'Felice oggi', 'Che le risate fioriscano tutto il giorno.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-007', 'ru', 'Счастливого дня', 'Пусть смех цветёт весь день.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-007', 'tr', 'Bugün mutlu', 'Kahkahalar bütün gün çiçek açsın.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-007', 'ms', 'Bahagia hari ini', 'Semoga ketawa mekar sepanjang hari.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-007', 'fil', 'Masaya ngayon', 'Nawa''y mamukadkad ang tawa buong araw.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-007', 'bn', 'আজ সুখী', 'সারাদিন হাসি ফুটে উঠুক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-007', 'ar', 'سعيد اليوم', 'ليتفتح الضحك طوال اليوم.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('happiness-007', 'background', null, '/cards/theme-happiness2-sunflower.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('happiness-008', 'happiness', '{"theme":"watercolor","palette":["#F4F1FF","#C7B8F5","#F9C6D3"],"seed":419707}'::jsonb, '{"font":"noto-sans","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('happiness-008', 'ko', '행복한 순간들', '소중한 순간들을 마음껏 누리세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-008', 'en', 'Happy Moments', 'Enjoy every precious moment.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-008', 'ja', '幸せなひととき', '大切な瞬間を思いきり楽しんでね。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-008', 'zh', '幸福时光', '尽情享受每一个珍贵的瞬间。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-008', 'es', 'Momentos felices', 'Disfruta cada momento especial.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-008', 'vi', 'Khoảnh khắc hạnh phúc', 'Hãy tận hưởng từng khoảnh khắc quý giá.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-008', 'pt', 'Momentos felizes', 'Aproveite cada momento especial.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-008', 'id', 'Momen bahagia', 'Nikmati setiap momen berharga.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-008', 'fr', 'Moments heureux', 'Savourez chaque précieux moment.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-008', 'th', 'ช่วงเวลาแห่งความสุข', 'เพลิดเพลินกับทุกช่วงเวลาอันมีค่า')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-008', 'hi', 'खुशी के पल', 'हर क़ीमती पल का आनंद लें।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-008', 'tw', '幸福時光', '盡情享受每一個珍貴的瞬間。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-008', 'de', 'Glückliche Momente', 'Genieße jeden kostbaren Augenblick.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-008', 'it', 'Momenti felici', 'Goditi ogni momento prezioso.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-008', 'ru', 'Счастливые мгновения', 'Наслаждайтесь каждым драгоценным мгновением.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-008', 'tr', 'Mutlu anlar', 'Her değerli anın tadını çıkar.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-008', 'ms', 'Saat-saat bahagia', 'Nikmati setiap saat yang berharga.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-008', 'fil', 'Masasayang sandali', 'Tamasahin ang bawat mahalagang sandali.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-008', 'bn', 'সুখের মুহূর্ত', 'প্রতিটি মূল্যবান মুহূর্ত উপভোগ করুন।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-008', 'ar', 'لحظات سعيدة', 'استمتع بكل لحظة ثمينة.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('happiness-008', 'background', null, '/cards/theme-happiness2-butterflies.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('happiness-009', 'happiness', '{"theme":"golden","palette":["#FFF6DC","#F2C14E","#B8860B"],"seed":427626}'::jsonb, '{"font":"gowun","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('happiness-009', 'ko', '행복이 함께하길', '당신 곁에 늘 행복이 머물길.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-009', 'en', 'Happiness Be With You', 'May happiness always stay by your side.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-009', 'ja', '幸せがそばに', 'いつもあなたのそばに幸せがありますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-009', 'zh', '幸福常伴', '愿幸福永远留在你身边。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-009', 'es', 'Que la felicidad te acompañe', 'Que la felicidad siempre esté a tu lado.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-009', 'vi', 'Hạnh phúc bên bạn', 'Mong hạnh phúc luôn ở bên bạn.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-009', 'pt', 'Que a felicidade esteja com você', 'Que a felicidade fique sempre ao seu lado.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-009', 'id', 'Semoga bahagia menyertaimu', 'Semoga kebahagiaan selalu ada di sisimu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-009', 'fr', 'Que le bonheur soit avec vous', 'Que le bonheur reste toujours à vos côtés.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-009', 'th', 'ขอให้ความสุขอยู่กับคุณ', 'ขอให้ความสุขอยู่เคียงข้างคุณเสมอ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-009', 'hi', 'खुशियाँ साथ रहें', 'खुशियाँ सदा आपके साथ रहें।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-009', 'tw', '幸福常伴', '願幸福永遠留在你身邊。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-009', 'de', 'Glück sei mit dir', 'Das Glück soll immer an deiner Seite bleiben.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-009', 'it', 'La felicità sia con te', 'Che la felicità resti sempre al tuo fianco.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-009', 'ru', 'Пусть счастье будет с вами', 'Пусть счастье всегда будет рядом.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-009', 'tr', 'Mutluluk seninle olsun', 'Mutluluk hep yanında olsun.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-009', 'ms', 'Semoga bahagia bersama anda', 'Semoga kebahagiaan sentiasa di sisi anda.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-009', 'fil', 'Sumaiyo ang kaligayahan', 'Nawa''y laging nasa tabi mo ang kaligayahan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-009', 'bn', 'সুখ আপনার সঙ্গে থাকুক', 'সুখ সবসময় আপনার পাশে থাকুক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-009', 'ar', 'لتكن السعادة معك', 'لتبقَ السعادة دائمًا بجانبك.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('happiness-009', 'background', null, '/cards/happiness-003.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('happiness-010', 'happiness', '{"theme":"animal","palette":["#EAF6FF","#9CC9EE","#5B4636"],"seed":435545}'::jsonb, '{"font":"jua","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('happiness-010', 'ko', '마음까지 행복하게', '따뜻한 마음이 전해지는 하루 되세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-010', 'en', 'Happy at Heart', 'May warmth reach your heart today.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-010', 'ja', '心まで幸せに', '温かい気持ちが届く一日を。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-010', 'zh', '幸福在心', '愿温暖今天抵达你的心。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-010', 'es', 'Feliz de corazón', 'Que el cariño llegue hoy a tu corazón.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-010', 'vi', 'Hạnh phúc từ trái tim', 'Mong sự ấm áp chạm đến trái tim bạn hôm nay.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-010', 'pt', 'Feliz de coração', 'Que o carinho chegue ao seu coração hoje.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-010', 'id', 'Bahagia di hati', 'Semoga kehangatan sampai ke hatimu hari ini.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-010', 'fr', 'Heureux de tout cœur', 'Que la douceur touche votre cœur aujourd’hui.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-010', 'th', 'สุขจากใจ', 'ขอให้ความอบอุ่นส่งถึงหัวใจในวันนี้')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-010', 'hi', 'दिल से खुश', 'आज आपके दिल तक गर्माहट पहुँचे।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-010', 'tw', '幸福在心', '願溫暖今天抵達你的心。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-010', 'de', 'Glücklich im Herzen', 'Möge dir heute Wärme ins Herz strömen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-010', 'it', 'Felice nel cuore', 'Che oggi il calore raggiunga il tuo cuore.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-010', 'ru', 'Счастье в сердце', 'Пусть сегодня тепло коснётся вашего сердца.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-010', 'tr', 'Kalbinde mutlu', 'Bugün sıcaklık kalbine ulaşsın.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-010', 'ms', 'Bahagia di hati', 'Semoga kehangatan sampai ke hati anda hari ini.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-010', 'fil', 'Masaya sa puso', 'Nawa''y abutin ng init ang puso mo ngayon.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-010', 'bn', 'মনে সুখ', 'আজ উষ্ণতা আপনার হৃদয় ছুঁয়ে যাক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-010', 'ar', 'سعيد في القلب', 'ليصل الدفء إلى قلبك اليوم.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('happiness-010', 'background', null, '/cards/happiness-001.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('thanks-001', 'thanks', '{"theme":"flowers","palette":["#FFE4EC","#F7A8C0","#E85D8A"],"seed":443464}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#3B2A14","position":"top","panel":true,"style":"frame"}'::jsonb, true, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('thanks-001', 'ko', '감사합니다', '늘 곁에 있어 주셔서 고맙습니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-001', 'en', 'Thank You', 'Thank you for always being there.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-001', 'ja', 'ありがとうございます', 'いつもそばにいてくれて、ありがとう。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-001', 'zh', '谢谢你', '谢谢你一直在我身边。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-001', 'es', 'Gracias', 'Gracias por estar siempre ahí.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-001', 'vi', 'Cảm ơn bạn', 'Cảm ơn vì đã luôn ở bên.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-001', 'pt', 'Obrigado', 'Obrigado por estar sempre por perto.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-001', 'id', 'Terima kasih', 'Terima kasih sudah selalu ada.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-001', 'fr', 'Merci', 'Merci d’être toujours là.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-001', 'th', 'ขอบคุณ', 'ขอบคุณที่อยู่ข้างกันเสมอ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-001', 'hi', 'धन्यवाद', 'हमेशा साथ देने के लिए शुक्रिया।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-001', 'tw', '謝謝你', '謝謝你一直在我身邊。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-001', 'de', 'Danke', 'Danke, dass du immer für mich da bist.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-001', 'it', 'Grazie', 'Grazie per esserci sempre.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-001', 'ru', 'Спасибо', 'Спасибо, что вы всегда рядом.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-001', 'tr', 'Teşekkürler', 'Hep yanımda olduğun için teşekkürler.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-001', 'ms', 'Terima kasih', 'Terima kasih kerana sentiasa ada untuk saya.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-001', 'fil', 'Salamat', 'Salamat sa laging pagiging nariyan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-001', 'bn', 'ধন্যবাদ', 'সবসময় পাশে থাকার জন্য ধন্যবাদ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-001', 'ar', 'شكرًا', 'شكرًا لأنك دائمًا بجانبي.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('thanks-001', 'background', null, '/cards/photo-th-bouquet.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Photo-style sample generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('thanks-002', 'thanks', '{"theme":"simple","palette":["#FFF8F0","#D8B48A","#8B5E3C"],"seed":451383}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true,"style":"frame"}'::jsonb, true, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('thanks-002', 'ko', '고맙습니다', '당신 덕분에 오늘도 행복합니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-002', 'en', 'Thanks So Much', 'Because of you, I am happy today.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-002', 'ja', '本当にありがとう', 'あなたのおかげで今日も幸せです。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-002', 'zh', '非常感谢', '因为有你，我今天很幸福。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-002', 'es', 'Muchas gracias', 'Gracias a ti, hoy soy feliz.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-002', 'vi', 'Cảm ơn rất nhiều', 'Nhờ có bạn, hôm nay mình thật hạnh phúc.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-002', 'pt', 'Muito obrigado', 'Por sua causa, hoje estou feliz.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-002', 'id', 'Terima kasih banyak', 'Berkat kamu, hari ini aku bahagia.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-002', 'fr', 'Merci beaucoup', 'Grâce à vous, je suis heureux aujourd’hui.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-002', 'th', 'ขอบคุณมาก', 'เพราะคุณ วันนี้จึงมีความสุข')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-002', 'hi', 'बहुत-बहुत धन्यवाद', 'आपकी वजह से आज मैं खुश हूँ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-002', 'tw', '非常感謝', '因為有你，我今天很幸福。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-002', 'de', 'Vielen Dank', 'Wegen dir bin ich heute glücklich.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-002', 'it', 'Grazie mille', 'Grazie a te oggi sono felice.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-002', 'ru', 'Большое спасибо', 'Благодаря вам я сегодня счастлив.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-002', 'tr', 'Çok teşekkürler', 'Sayende bugün mutluyum.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-002', 'ms', 'Terima kasih banyak-banyak', 'Kerana anda, saya bahagia hari ini.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-002', 'fil', 'Maraming salamat', 'Dahil sa iyo, masaya ako ngayon.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-002', 'bn', 'অনেক ধন্যবাদ', 'আপনার জন্যই আজ আমি সুখী।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-002', 'ar', 'شكرًا جزيلًا', 'بفضلك أنا سعيد اليوم.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('thanks-002', 'background', null, '/cards/thanks-002.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('thanks-003', 'thanks', '{"theme":"watercolor","palette":["#EFFAF4","#A8E6CF","#FFD3B6"],"seed":459302}'::jsonb, '{"font":"noto-sans","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true,"style":"frame"}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('thanks-003', 'ko', '감사한 마음', '베풀어 주신 사랑에 감사드립니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-003', 'en', 'With Gratitude', 'Grateful for all the love you have given.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-003', 'ja', '感謝を込めて', 'たくさんの愛をありがとうございます。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-003', 'zh', '心怀感激', '感谢你给予的所有爱。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-003', 'es', 'Con gratitud', 'Agradezco todo el cariño que me has dado.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-003', 'vi', 'Với lòng biết ơn', 'Biết ơn tất cả tình yêu thương bạn dành cho mình.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-003', 'pt', 'Com gratidão', 'Grato por todo o carinho que você me deu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-003', 'id', 'Dengan rasa syukur', 'Terima kasih atas semua kasih sayang yang kamu berikan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-003', 'fr', 'Avec gratitude', 'Merci pour tout l’amour que vous m’avez donné.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-003', 'th', 'ด้วยความขอบคุณ', 'ขอบคุณสำหรับความรักทั้งหมดที่มอบให้')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-003', 'hi', 'आभार सहित', 'आपके दिए सारे प्यार के लिए आभारी हूँ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-003', 'tw', '心懷感激', '感謝你給予的所有愛。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-003', 'de', 'Voller Dankbarkeit', 'Dankbar für all die Liebe, die du mir geschenkt hast.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-003', 'it', 'Con gratitudine', 'Grato per tutto l’amore che mi hai dato.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-003', 'ru', 'С благодарностью', 'Благодарю за всю любовь, что вы мне подарили.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-003', 'tr', 'Minnetle', 'Bana verdiğin tüm sevgi için minnettarım.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-003', 'ms', 'Dengan rasa syukur', 'Bersyukur atas semua kasih sayang yang anda berikan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-003', 'fil', 'Nang may pasasalamat', 'Nagpapasalamat sa lahat ng pagmamahal na ibinigay mo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-003', 'bn', 'কৃতজ্ঞতায়', 'আপনার দেওয়া সব ভালোবাসার জন্য কৃতজ্ঞ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-003', 'ar', 'بكل امتنان', 'ممتن لكل الحب الذي منحتني إياه.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('thanks-003', 'background', null, '/cards/theme-th-bouquet.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('thanks-004', 'thanks', '{"theme":"hearts","palette":["#FFE8EE","#FF8FAB","#E63E6D"],"seed":467221}'::jsonb, '{"font":"gowun","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true,"style":"frame"}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('thanks-004', 'ko', '진심으로 감사드려요', '따뜻한 마음 잊지 않겠습니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-004', 'en', 'Heartfelt Thanks', 'I will never forget your kindness.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-004', 'ja', '心から感謝します', 'あなたの優しさを忘れません。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-004', 'zh', '衷心感谢', '你的善意我永远不会忘记。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-004', 'es', 'Gracias de corazón', 'Nunca olvidaré tu bondad.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-004', 'vi', 'Chân thành cảm ơn', 'Mình sẽ không bao giờ quên lòng tốt của bạn.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-004', 'pt', 'Obrigado de coração', 'Nunca vou esquecer sua bondade.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-004', 'id', 'Terima kasih dari hati', 'Aku tak akan melupakan kebaikanmu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-004', 'fr', 'Merci du fond du cœur', 'Je n’oublierai jamais votre gentillesse.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-004', 'th', 'ขอบคุณจากใจ', 'จะไม่มีวันลืมน้ำใจของคุณ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-004', 'hi', 'दिल से धन्यवाद', 'आपकी दयालुता कभी भुलाई नहीं जा सकती।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-004', 'tw', '衷心感謝', '你的善意我永遠不會忘記。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-004', 'de', 'Herzlichen Dank', 'Deine Güte werde ich nie vergessen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-004', 'it', 'Grazie di cuore', 'Non dimenticherò mai la tua gentilezza.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-004', 'ru', 'Сердечное спасибо', 'Я никогда не забуду вашей доброты.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-004', 'tr', 'İçten teşekkürler', 'Nezaketini asla unutmayacağım.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-004', 'ms', 'Terima kasih dari hati', 'Saya tidak akan melupakan kebaikan anda.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-004', 'fil', 'Taos-pusong pasasalamat', 'Hindi ko malilimutan ang kabaitan mo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-004', 'bn', 'আন্তরিক ধন্যবাদ', 'আপনার দয়া আমি কখনও ভুলব না।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-004', 'ar', 'شكرًا من القلب', 'لن أنسى لطفك أبدًا.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('thanks-004', 'background', null, '/cards/theme-th-carnation.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('thanks-005', 'thanks', '{"theme":"flowers","palette":["#FFF1D6","#FFC857","#F28C8C"],"seed":475140}'::jsonb, '{"font":"jua","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true,"style":"frame"}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('thanks-005', 'ko', '언제나 고마워요', '함께해 주셔서 감사합니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-005', 'en', 'Always Grateful', 'Thank you for being with me.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-005', 'ja', 'いつもありがとう', '一緒にいてくれて感謝しています。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-005', 'zh', '一直感谢你', '谢谢你陪伴着我。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-005', 'es', 'Siempre agradecido', 'Gracias por estar conmigo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-005', 'vi', 'Luôn biết ơn', 'Cảm ơn vì đã đồng hành cùng mình.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-005', 'pt', 'Sempre grato', 'Obrigado por estar comigo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-005', 'id', 'Selalu bersyukur', 'Terima kasih sudah bersamaku.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-005', 'fr', 'Toujours reconnaissant', 'Merci d’être à mes côtés.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-005', 'th', 'ขอบคุณเสมอ', 'ขอบคุณที่อยู่ด้วยกัน')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-005', 'hi', 'सदा आभारी', 'मेरे साथ रहने के लिए शुक्रिया।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-005', 'tw', '一直感謝你', '謝謝你陪伴著我。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-005', 'de', 'Immer dankbar', 'Danke, dass du bei mir bist.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-005', 'it', 'Sempre grato', 'Grazie per essere con me.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-005', 'ru', 'Всегда благодарен', 'Спасибо, что вы со мной.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-005', 'tr', 'Hep minnettar', 'Benimle olduğun için teşekkürler.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-005', 'ms', 'Sentiasa bersyukur', 'Terima kasih kerana bersama saya.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-005', 'fil', 'Laging nagpapasalamat', 'Salamat sa pagsama mo sa akin.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-005', 'bn', 'সবসময় কৃতজ্ঞ', 'আমার সঙ্গে থাকার জন্য ধন্যবাদ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-005', 'ar', 'دائمًا ممتن', 'شكرًا لوجودك معي.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('thanks-005', 'background', null, '/cards/theme-th-harvest.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('thanks-006', 'thanks', '{"theme":"simple","palette":["#FFF8F0","#D8B48A","#8B5E3C"],"seed":483059}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true,"style":"frame"}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('thanks-006', 'ko', '감사합니다', '오늘 하루도 감사한 일들로 가득하길.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-006', 'en', 'Thank You', 'May today be full of things to be thankful for.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-006', 'ja', 'ありがとうございます', '今日も感謝したくなることでいっぱいの一日を。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-006', 'zh', '谢谢', '愿你今天处处都有值得感恩的事。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-006', 'es', 'Gracias', 'Que hoy tengas muchos motivos para agradecer.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-006', 'vi', 'Cảm ơn', 'Chúc hôm nay có thật nhiều điều để biết ơn.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-006', 'pt', 'Obrigado', 'Que hoje haja muitos motivos para agradecer.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-006', 'id', 'Terima kasih', 'Semoga hari ini penuh hal yang patut disyukuri.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-006', 'fr', 'Merci', 'Que la journée vous donne mille raisons de dire merci.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-006', 'th', 'ขอบคุณ', 'ขอให้วันนี้มีแต่เรื่องให้ขอบคุณ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-006', 'hi', 'धन्यवाद', 'आज का दिन आभार की बातों से भरा रहे।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-006', 'tw', '謝謝', '願你今天處處都有值得感恩的事。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-006', 'de', 'Danke', 'Heute soll voller Dinge sein, für die man dankbar sein kann.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-006', 'it', 'Grazie', 'Che oggi sia pieno di motivi per essere grati.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-006', 'ru', 'Спасибо', 'Пусть сегодня будет много поводов для благодарности.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-006', 'tr', 'Teşekkürler', 'Bugün şükredilecek şeylerle dolu olsun.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-006', 'ms', 'Terima kasih', 'Semoga hari ini penuh dengan perkara untuk disyukuri.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-006', 'fil', 'Salamat', 'Nawa''y puno ng dahilan para magpasalamat ang araw na ito.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-006', 'bn', 'ধন্যবাদ', 'আজকের দিনটি কৃতজ্ঞ হওয়ার মতো অনেক কিছুতে ভরা হোক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-006', 'ar', 'شكرًا', 'ليكن اليوم مليئًا بما يستحق الشكر.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('thanks-006', 'background', null, '/cards/theme-th-giftbox.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('thanks-007', 'thanks', '{"theme":"watercolor","palette":["#FDF2E9","#F8C8A8","#A8D8EA"],"seed":490978}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true,"style":"frame"}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('thanks-007', 'ko', '고마운 당신께', '당신은 제게 큰 선물입니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-007', 'en', 'To Someone Special', 'You are a wonderful gift to me.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-007', 'ja', '大切なあなたへ', 'あなたは私にとって素敵な贈り物です。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-007', 'zh', '致特别的你', '你是我生命中美好的礼物。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-007', 'es', 'Para alguien especial', 'Eres un regalo maravilloso para mí.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-007', 'vi', 'Gửi người đặc biệt', 'Bạn là món quà tuyệt vời đối với mình.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-007', 'pt', 'Para alguém especial', 'Você é um presente maravilhoso para mim.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-007', 'id', 'Untuk orang istimewa', 'Kamu adalah hadiah indah bagiku.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-007', 'fr', 'À quelqu’un de spécial', 'Vous êtes un merveilleux cadeau pour moi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-007', 'th', 'ถึงคนพิเศษ', 'คุณคือของขวัญที่วิเศษสำหรับฉัน')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-007', 'hi', 'किसी ख़ास के लिए', 'आप मेरे लिए एक अनमोल तोहफ़ा हैं।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-007', 'tw', '致特別的你', '你是我生命中美好的禮物。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-007', 'de', 'Für einen besonderen Menschen', 'Du bist ein wunderbares Geschenk für mich.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-007', 'it', 'A una persona speciale', 'Sei un regalo meraviglioso per me.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-007', 'ru', 'Особенному человеку', 'Вы — чудесный подарок для меня.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-007', 'tr', 'Özel birine', 'Benim için harika bir hediyesin.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-007', 'ms', 'Kepada insan istimewa', 'Anda hadiah yang indah untuk saya.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-007', 'fil', 'Sa isang espesyal na tao', 'Isa kang kahanga-hangang regalo para sa akin.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-007', 'bn', 'একজন বিশেষ মানুষকে', 'আপনি আমার জন্য এক চমৎকার উপহার।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-007', 'ar', 'إلى شخص عزيز', 'أنت هدية رائعة لي.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('thanks-007', 'background', null, '/cards/theme-th-windowtea.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('thanks-008', 'thanks', '{"theme":"hearts","palette":["#FFE8EE","#FF8FAB","#E63E6D"],"seed":498897}'::jsonb, '{"font":"noto-sans","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true,"style":"frame"}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('thanks-008', 'ko', '감사의 인사', '작은 마음이지만 감사를 전합니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-008', 'en', 'A Note of Thanks', 'A small card with a big thank you.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-008', 'ja', 'お礼のごあいさつ', '小さなカードに大きなありがとうを。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-008', 'zh', '感谢的问候', '小小卡片，大大的谢意。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-008', 'es', 'Una nota de agradecimiento', 'Una tarjeta pequeña con un gran gracias.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-008', 'vi', 'Lời cảm ơn', 'Tấm thiệp nhỏ với lời cảm ơn thật lớn.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-008', 'pt', 'Um bilhete de agradecimento', 'Um cartão pequeno com um grande obrigado.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-008', 'id', 'Ucapan terima kasih', 'Kartu kecil dengan terima kasih yang besar.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-008', 'fr', 'Un petit mot de remerciement', 'Une petite carte pour un grand merci.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-008', 'th', 'คำขอบคุณ', 'การ์ดใบเล็กกับคำขอบคุณใบใหญ่')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-008', 'hi', 'शुक्रिया का संदेश', 'छोटा सा कार्ड, बड़ा सा धन्यवाद।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-008', 'tw', '感謝的問候', '小小卡片，大大的謝意。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-008', 'de', 'Ein Dankeschön', 'Eine kleine Karte mit einem großen Dankeschön.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-008', 'it', 'Un biglietto di ringraziamento', 'Un piccolo biglietto con un grande grazie.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-008', 'ru', 'Слова благодарности', 'Маленькая открытка с большим спасибо.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-008', 'tr', 'Bir teşekkür notu', 'Küçük bir kart, büyük bir teşekkür.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-008', 'ms', 'Sekeping nota terima kasih', 'Kad kecil dengan ucapan terima kasih yang besar.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-008', 'fil', 'Munting pasasalamat', 'Maliit na card na may malaking salamat.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-008', 'bn', 'কৃতজ্ঞতার একটি চিঠি', 'ছোট একটি কার্ড, বড় একটি ধন্যবাদ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-008', 'ar', 'كلمة شكر', 'بطاقة صغيرة بشكر كبير.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('thanks-008', 'background', null, '/cards/theme-th-freesia.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('thanks-009', 'thanks', '{"theme":"flowers","palette":["#EEE6FF","#B79CFF","#F6A6C9"],"seed":506816}'::jsonb, '{"font":"gowun","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true,"style":"frame"}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('thanks-009', 'ko', '늘 감사해요', '변함없는 응원에 고맙습니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-009', 'en', 'Always Thankful', 'Thank you for your constant support.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-009', 'ja', 'いつも感謝しています', '変わらない応援をありがとう。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-009', 'zh', '永远感恩', '谢谢你一直以来的支持。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-009', 'es', 'Siempre gracias', 'Gracias por tu apoyo constante.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-009', 'vi', 'Luôn cảm ơn bạn', 'Cảm ơn sự ủng hộ không đổi của bạn.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-009', 'pt', 'Sempre agradecido', 'Obrigado pelo seu apoio constante.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-009', 'id', 'Selalu berterima kasih', 'Terima kasih atas dukunganmu yang tak pernah putus.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-009', 'fr', 'Merci pour tout', 'Merci pour votre soutien de tous les instants.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-009', 'th', 'ขอบคุณตลอดมา', 'ขอบคุณที่เป็นกำลังใจเสมอ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-009', 'hi', 'हमेशा शुक्रगुज़ार', 'आपके निरंतर साथ के लिए धन्यवाद।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-009', 'tw', '永遠感恩', '謝謝你一直以來的支援。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-009', 'de', 'Immer dankbar', 'Danke für deine ständige Unterstützung.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-009', 'it', 'Sempre riconoscente', 'Grazie per il tuo sostegno costante.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-009', 'ru', 'Всегда признателен', 'Спасибо за вашу постоянную поддержку.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-009', 'tr', 'Hep müteşekkir', 'Sürekli desteğin için teşekkürler.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-009', 'ms', 'Sentiasa berterima kasih', 'Terima kasih atas sokongan anda yang berterusan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-009', 'fil', 'Laging nagpapasalamat', 'Salamat sa tuloy-tuloy mong suporta.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-009', 'bn', 'সবসময় কৃতজ্ঞ', 'আপনার নিরন্তর সমর্থনের জন্য ধন্যবাদ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-009', 'ar', 'دائمًا شاكر', 'شكرًا على دعمك المستمر.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('thanks-009', 'background', null, '/cards/theme-th-tree.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('thanks-010', 'thanks', '{"theme":"simple","palette":["#FFF8F0","#D8B48A","#8B5E3C"],"seed":514735}'::jsonb, '{"font":"jua","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true,"style":"frame"}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('thanks-010', 'ko', '감사한 하루', '감사하는 마음이 행복을 부릅니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-010', 'en', 'A Grateful Day', 'A grateful heart invites happiness.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-010', 'ja', '感謝の一日', '感謝の心が幸せを呼びます。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-010', 'zh', '感恩的一天', '感恩的心会带来幸福。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-010', 'es', 'Un día de gratitud', 'Un corazón agradecido atrae la felicidad.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-010', 'vi', 'Một ngày biết ơn', 'Lòng biết ơn mang hạnh phúc đến.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-010', 'pt', 'Um dia de gratidão', 'Um coração grato atrai felicidade.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-010', 'id', 'Hari penuh syukur', 'Hati yang bersyukur mengundang kebahagiaan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-010', 'fr', 'Une journée de gratitude', 'Un cœur reconnaissant attire le bonheur.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-010', 'th', 'วันแห่งความขอบคุณ', 'ใจที่รู้จักขอบคุณนำมาซึ่งความสุข')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-010', 'hi', 'आभार भरा दिन', 'आभारी मन खुशियों को बुलाता है।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-010', 'tw', '感恩的一天', '感恩的心會帶來幸福。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-010', 'de', 'Ein dankbarer Tag', 'Ein dankbares Herz lädt das Glück ein.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-010', 'it', 'Una giornata di gratitudine', 'Un cuore grato attira la felicità.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-010', 'ru', 'День благодарности', 'Благодарное сердце притягивает счастье.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-010', 'tr', 'Şükran dolu bir gün', 'Şükreden bir kalp mutluluğu davet eder.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-010', 'ms', 'Hari yang penuh syukur', 'Hati yang bersyukur mengundang kebahagiaan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-010', 'fil', 'Isang araw ng pasasalamat', 'Inaanyayahan ng pusong nagpapasalamat ang kaligayahan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-010', 'bn', 'কৃতজ্ঞতার একটি দিন', 'কৃতজ্ঞ মন সুখকে ডেকে আনে।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-010', 'ar', 'يوم الامتنان', 'القلب الشاكر يجلب السعادة.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('thanks-010', 'background', null, '/cards/theme-th-petals.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('luck-001', 'luck', '{"theme":"clover","palette":["#EAF8E6","#6BBF59","#2E7D32"],"seed":522654}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, true, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('luck-001', 'ko', '행운을 빕니다', '오늘 좋은 소식이 찾아오길 바랍니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-001', 'en', 'Good Luck', 'Hoping good news finds you today.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-001', 'ja', '幸運を祈ります', '今日、うれしい知らせが届きますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-001', 'zh', '祝你好运', '愿今天有好消息找到你。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-001', 'es', 'Buena suerte', 'Ojalá te lleguen buenas noticias hoy.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-001', 'vi', 'Chúc may mắn', 'Mong tin vui sẽ đến với bạn hôm nay.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-001', 'pt', 'Boa sorte', 'Que boas notícias cheguem até você hoje.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-001', 'id', 'Semoga beruntung', 'Semoga kabar baik datang hari ini.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-001', 'fr', 'Bonne chance', 'J’espère que de bonnes nouvelles vous attendent.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-001', 'th', 'ขอให้โชคดี', 'ขอให้มีข่าวดีเข้ามาในวันนี้')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-001', 'hi', 'शुभकामनाएँ', 'आज आपको कोई अच्छी ख़बर मिले।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-001', 'tw', '祝你好運', '願今天有好訊息找到你。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-001', 'de', 'Viel Glück', 'Ich hoffe, heute erreichen dich gute Nachrichten.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-001', 'it', 'Buona fortuna', 'Spero che oggi ti raggiungano buone notizie.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-001', 'ru', 'Удачи', 'Надеюсь, сегодня вас найдут добрые вести.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-001', 'tr', 'İyi şanslar', 'Bugün sana güzel haberler ulaşsın.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-001', 'ms', 'Semoga berjaya', 'Semoga khabar baik menemui anda hari ini.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-001', 'fil', 'Good luck', 'Sana''y makarating sa iyo ang magandang balita ngayon.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-001', 'bn', 'শুভকামনা', 'আশা করি আজ ভালো খবর আপনার কাছে পৌঁছাবে।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-001', 'ar', 'حظًا سعيدًا', 'آمل أن تصلك أخبار جيدة اليوم.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('luck-001', 'background', null, '/cards/luck-001.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('luck-002', 'luck', '{"theme":"golden","palette":["#2B2116","#E9A23B","#FFD27A"],"seed":530573}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#FFFFFF","position":"center","panel":true}'::jsonb, true, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('luck-002', 'ko', '행운 가득', '네잎클로버처럼 행운이 함께하길.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-002', 'en', 'Full of Luck', 'May luck be with you like a four-leaf clover.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-002', 'ja', '幸運いっぱい', '四つ葉のクローバーのように幸運がありますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-002', 'zh', '好运满满', '愿好运像四叶草一样伴随你。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-002', 'es', 'Mucha suerte', 'Que la suerte te acompañe como un trébol de cuatro hojas.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-002', 'vi', 'Ngập tràn may mắn', 'Mong may mắn bên bạn như cỏ bốn lá.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-002', 'pt', 'Muita sorte', 'Que a sorte te acompanhe como um trevo de quatro folhas.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-002', 'id', 'Penuh keberuntungan', 'Semoga keberuntungan menyertaimu seperti semanggi berdaun empat.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-002', 'fr', 'Plein de chance', 'Que la chance vous suive comme un trèfle à quatre feuilles.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-002', 'th', 'โชคดีเต็มๆ', 'ขอให้โชคดีเหมือนใบโคลเวอร์สี่แฉก')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-002', 'hi', 'भाग्य आपके साथ', 'चार पत्तों वाले क्लोवर की तरह क़िस्मत साथ दे।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-002', 'tw', '好運滿滿', '願好運像四葉草一樣伴隨你。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-002', 'de', 'Voller Glück', 'Das Glück soll bei dir sein wie ein vierblättriges Kleeblatt.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-002', 'it', 'Pieno di fortuna', 'Che la fortuna sia con te come un quadrifoglio.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-002', 'ru', 'Полно удачи', 'Пусть удача будет с вами, как четырёхлистный клевер.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-002', 'tr', 'Şans dolu', 'Şans, dört yapraklı yonca gibi seninle olsun.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-002', 'ms', 'Penuh tuah', 'Semoga tuah bersama anda seperti semanggi empat daun.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-002', 'fil', 'Puno ng swerte', 'Nawa''y sumaiyo ang swerte tulad ng four-leaf clover.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-002', 'bn', 'ভাগ্যে ভরা', 'চার পাতার ক্লোভারের মতো ভাগ্য আপনার সঙ্গে থাকুক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-002', 'ar', 'مليء بالحظ', 'ليكن الحظ معك كالبرسيم رباعي الأوراق.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('luck-002', 'background', null, '/cards/luck-002.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('luck-003', 'luck', '{"theme":"clover","palette":["#EAF8E6","#6BBF59","#2E7D32"],"seed":538492}'::jsonb, '{"font":"noto-sans","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('luck-003', 'ko', '대박 나세요', '하시는 일 모두 잘되길 바랍니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-003', 'en', 'Wishing You Success', 'May everything you do go well.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-003', 'ja', '成功を祈って', 'なさることすべてがうまくいきますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-003', 'zh', '祝你成功', '愿你做的每件事都顺顺利利。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-003', 'es', 'Te deseo éxito', 'Que todo lo que hagas salga bien.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-003', 'vi', 'Chúc thành công', 'Mong mọi việc bạn làm đều suôn sẻ.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-003', 'pt', 'Desejo sucesso', 'Que tudo o que você fizer dê certo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-003', 'id', 'Semoga sukses', 'Semoga semua yang kamu kerjakan lancar.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-003', 'fr', 'Plein de réussite', 'Que tout ce que vous entreprenez réussisse.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-003', 'th', 'ขอให้ประสบความสำเร็จ', 'ขอให้ทุกสิ่งที่ทำราบรื่น')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-003', 'hi', 'सफलता की शुभकामना', 'आपके हर काम में सफलता मिले।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-003', 'tw', '祝你成功', '願你做的每件事都順順利利。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-003', 'de', 'Viel Erfolg', 'Alles, was du tust, soll gelingen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-003', 'it', 'Ti auguro successo', 'Che tutto ciò che fai vada bene.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-003', 'ru', 'Желаю успеха', 'Пусть всё, за что вы беретесь, удаётся.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-003', 'tr', 'Başarılar dilerim', 'Yaptığın her şey yolunda gitsin.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-003', 'ms', 'Semoga anda berjaya', 'Semoga segala yang anda lakukan berjalan lancar.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-003', 'fil', 'Nais ko ang tagumpay mo', 'Nawa''y maging maayos ang lahat ng gagawin mo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-003', 'bn', 'সাফল্য কামনা করি', 'আপনি যা কিছু করবেন সবই ভালোভাবে হোক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-003', 'ar', 'أتمنى لك النجاح', 'ليسِر كل ما تفعله على ما يرام.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('luck-003', 'background', null, '/cards/luck-003.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('luck-004', 'luck', '{"theme":"golden","palette":["#2B2116","#E9A23B","#FFD27A"],"seed":546411}'::jsonb, '{"font":"gowun","titleSize":84,"bodySize":50,"color":"#FFFFFF","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('luck-004', 'ko', '좋은 일만 가득', '복이 넘치는 하루 되세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-004', 'en', 'Only Good Things', 'Have a day overflowing with blessings.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-004', 'ja', 'いいことばかり', '福があふれる一日を。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-004', 'zh', '好事连连', '祝你今天福气满满。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-004', 'es', 'Solo cosas buenas', 'Que tengas un día lleno de bendiciones.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-004', 'vi', 'Toàn điều tốt đẹp', 'Chúc một ngày ngập tràn phúc lành.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-004', 'pt', 'Só coisas boas', 'Tenha um dia cheio de bênçãos.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-004', 'id', 'Hanya hal baik', 'Semoga harimu penuh berkah.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-004', 'fr', 'Que du bon', 'Une journée remplie de bienfaits.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-004', 'th', 'มีแต่เรื่องดีๆ', 'ขอให้วันนี้มีแต่สิ่งดีๆ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-004', 'hi', 'सिर्फ़ अच्छा ही हो', 'आपका दिन आशीर्वादों से भरा रहे।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-004', 'tw', '好事連連', '祝你今天福氣滿滿。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-004', 'de', 'Nur Gutes', 'Hab einen Tag voller Segen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-004', 'it', 'Solo cose belle', 'Passa una giornata traboccante di benedizioni.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-004', 'ru', 'Только хорошее', 'Пусть день будет полон благословений.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-004', 'tr', 'Sadece güzellikler', 'Bereket dolu bir gün geçir.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-004', 'ms', 'Hanya perkara baik', 'Semoga hari anda melimpah dengan keberkatan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-004', 'fil', 'Puro magagandang bagay', 'Magkaroon ka ng araw na umaapaw sa biyaya.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-004', 'bn', 'শুধু ভালো কিছু', 'আশীর্বাদে ভরা একটি দিন কাটুক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-004', 'ar', 'كل ما هو جميل', 'ليكن يومك مليئًا بالبركات.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('luck-004', 'background', null, '/cards/theme-luck2-ladybug.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('luck-005', 'luck', '{"theme":"sunrise","palette":["#F9D976","#F39F86","#E9A23B"],"seed":554330}'::jsonb, '{"font":"jua","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('luck-005', 'ko', '행운의 하루', '뜻밖의 기쁨이 찾아오는 날 되세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-005', 'en', 'A Lucky Day', 'May a happy surprise come your way.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-005', 'ja', 'ラッキーな一日', '思いがけない喜びが訪れますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-005', 'zh', '幸运的一天', '愿意外的惊喜来到你身边。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-005', 'es', 'Un día de suerte', 'Que te llegue una linda sorpresa.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-005', 'vi', 'Một ngày may mắn', 'Mong một niềm vui bất ngờ sẽ đến với bạn.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-005', 'pt', 'Um dia de sorte', 'Que uma surpresa feliz apareça no seu caminho.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-005', 'id', 'Hari keberuntungan', 'Semoga kejutan menyenangkan datang padamu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-005', 'fr', 'Une journée de chance', 'Qu’une belle surprise croise votre route.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-005', 'th', 'วันโชคดี', 'ขอให้มีเรื่องน่ายินดีที่ไม่คาดคิด')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-005', 'hi', 'भाग्यशाली दिन', 'आज कोई सुखद सरप्राइज़ आपके पास आए।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-005', 'tw', '幸運的一天', '願意外的驚喜來到你身邊。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-005', 'de', 'Ein Glückstag', 'Eine schöne Überraschung soll auf dich zukommen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-005', 'it', 'Una giornata fortunata', 'Che una bella sorpresa ti raggiunga.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-005', 'ru', 'Счастливый день', 'Пусть вас ждёт приятный сюрприз.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-005', 'tr', 'Şanslı bir gün', 'Mutlu bir sürpriz sana gelsin.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-005', 'ms', 'Hari yang bertuah', 'Semoga kejutan gembira datang kepada anda.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-005', 'fil', 'Isang masuwerteng araw', 'Nawa''y dumating sa iyo ang masayang sorpresa.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-005', 'bn', 'একটি ভাগ্যবান দিন', 'একটি আনন্দের চমক আপনার কাছে আসুক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-005', 'ar', 'يوم محظوظ', 'لتأتِك مفاجأة سعيدة.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('luck-005', 'background', null, '/cards/theme-luck2-koi.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('luck-006', 'luck', '{"theme":"clover","palette":["#F3FBEF","#8ED16F","#3B8F2F"],"seed":562249}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('luck-006', 'ko', '복 많이 받으세요', '건강과 행운이 늘 함께하길.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-006', 'en', 'Many Blessings', 'May health and luck always be with you.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-006', 'ja', 'たくさんの福を', '健康と幸運がいつもありますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-006', 'zh', '福气多多', '愿健康和好运永远伴随你。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-006', 'es', 'Muchas bendiciones', 'Que la salud y la suerte te acompañen siempre.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-006', 'vi', 'Vạn sự như ý', 'Mong sức khỏe và may mắn luôn bên bạn.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-006', 'pt', 'Muitas bênçãos', 'Que saúde e sorte estejam sempre com você.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-006', 'id', 'Penuh berkah', 'Semoga sehat dan beruntung selalu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-006', 'fr', 'Tous mes vœux', 'Que la santé et la chance vous accompagnent toujours.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-006', 'th', 'ขอให้มีโชค', 'ขอให้สุขภาพดีและโชคดีเสมอ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-006', 'hi', 'ढेरों आशीर्वाद', 'सेहत और सौभाग्य सदा आपके साथ रहें।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-006', 'tw', '福氣多多', '願健康和好運永遠伴隨你。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-006', 'de', 'Viel Segen', 'Gesundheit und Glück sollen immer bei dir sein.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-006', 'it', 'Tante benedizioni', 'Che salute e fortuna siano sempre con te.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-006', 'ru', 'Много благословений', 'Пусть здоровье и удача всегда будут с вами.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-006', 'tr', 'Pek çok bereket', 'Sağlık ve şans her zaman seninle olsun.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-006', 'ms', 'Banyak keberkatan', 'Semoga kesihatan dan tuah sentiasa bersama anda.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-006', 'fil', 'Maraming biyaya', 'Nawa''y laging nasa iyo ang kalusugan at swerte.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-006', 'bn', 'অনেক আশীর্বাদ', 'স্বাস্থ্য ও ভাগ্য সবসময় আপনার সঙ্গে থাকুক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-006', 'ar', 'بركات كثيرة', 'لتكن الصحة والحظ معك دائمًا.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('luck-006', 'background', null, '/cards/theme-luck2-pouchplum.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('luck-007', 'luck', '{"theme":"golden","palette":["#FFF6DC","#F2C14E","#B8860B"],"seed":570168}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('luck-007', 'ko', '황금빛 행운', '반짝이는 행운이 당신께 가길.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-007', 'en', 'Golden Luck', 'Sending sparkling luck your way.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-007', 'ja', '黄金の幸運', 'きらきら輝く幸運をあなたに。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-007', 'zh', '金色好运', '把闪闪发光的好运送给你。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-007', 'es', 'Suerte dorada', 'Te envío una suerte brillante.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-007', 'vi', 'May mắn vàng', 'Gửi đến bạn may mắn lấp lánh.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-007', 'pt', 'Sorte dourada', 'Mando uma sorte brilhante para você.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-007', 'id', 'Keberuntungan emas', 'Kukirim keberuntungan yang berkilau untukmu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-007', 'fr', 'Chance dorée', 'Je vous envoie une chance qui brille.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-007', 'th', 'โชคสีทอง', 'ส่งโชคดีเปล่งประกายให้คุณ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-007', 'hi', 'सुनहरा सौभाग्य', 'चमचमाता सौभाग्य आपकी ओर भेज रहे हैं।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-007', 'tw', '金色好運', '把閃閃發光的好運送給你。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-007', 'de', 'Goldenes Glück', 'Ich schicke dir funkelndes Glück.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-007', 'it', 'Fortuna dorata', 'Ti mando una fortuna scintillante.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-007', 'ru', 'Золотая удача', 'Посылаю вам сверкающую удачу.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-007', 'tr', 'Altın şans', 'Sana parıldayan şans gönderiyorum.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-007', 'ms', 'Tuah keemasan', 'Menghantar tuah yang berkilauan kepada anda.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-007', 'fil', 'Ginintuang swerte', 'Nagpapadala ng kumikinang na swerte sa iyo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-007', 'bn', 'সোনালি ভাগ্য', 'আপনার জন্য ঝলমলে সৌভাগ্য পাঠাচ্ছি।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-007', 'ar', 'حظ ذهبي', 'أرسل لك حظًا متلألئًا.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('luck-007', 'background', null, '/cards/theme-luck2-rainbowfield.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('luck-008', 'luck', '{"theme":"clover","palette":["#F3FBEF","#8ED16F","#3B8F2F"],"seed":578087}'::jsonb, '{"font":"noto-sans","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('luck-008', 'ko', '소원 성취하세요', '바라는 모든 일이 이루어지길.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-008', 'en', 'May Your Wishes Come True', 'May all your wishes come true.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-008', 'ja', '願いが叶いますように', 'あなたの願いがすべて叶いますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-008', 'zh', '心想事成', '愿你所有的愿望都能实现。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-008', 'es', 'Que se cumplan tus deseos', 'Que todos tus deseos se hagan realidad.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-008', 'vi', 'Ước gì được nấy', 'Mong mọi điều ước của bạn thành hiện thực.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-008', 'pt', 'Que seus desejos se realizem', 'Que todos os seus desejos se realizem.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-008', 'id', 'Semoga impianmu terwujud', 'Semoga semua harapanmu menjadi kenyataan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-008', 'fr', 'Que vos vœux se réalisent', 'Que tous vos souhaits deviennent réalité.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-008', 'th', 'ขอให้สมหวัง', 'ขอให้ทุกความปรารถนาเป็นจริง')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-008', 'hi', 'मनोकामना पूरी हो', 'आपकी सारी इच्छाएँ पूरी हों।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-008', 'tw', '心想事成', '願你所有的願望都能實現。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-008', 'de', 'Mögen deine Wünsche wahr werden', 'Alle deine Wünsche sollen in Erfüllung gehen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-008', 'it', 'Che i tuoi desideri si avverino', 'Che tutti i tuoi desideri si realizzino.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-008', 'ru', 'Пусть желания сбудутся', 'Пусть исполнятся все ваши желания.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-008', 'tr', 'Dilekleriniz gerçekleşsin', 'Tüm dileklerin gerçek olsun.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-008', 'ms', 'Semoga hajat anda tercapai', 'Semoga semua impian anda menjadi kenyataan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-008', 'fil', 'Matupad nawa ang mga hiling mo', 'Nawa''y matupad ang lahat ng hiling mo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-008', 'bn', 'আপনার ইচ্ছা পূরণ হোক', 'আপনার সব ইচ্ছা পূরণ হোক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-008', 'ar', 'لتتحقق أمنياتك', 'لتتحقق كل أمنياتك.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('luck-008', 'background', null, '/cards/theme-luck2-shootingstars.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('luck-009', 'luck', '{"theme":"golden","palette":["#FFF6DC","#F2C14E","#B8860B"],"seed":586006}'::jsonb, '{"font":"gowun","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('luck-009', 'ko', '행운이 함께해요', '오늘도 좋은 기운 받으세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-009', 'en', 'Luck Is With You', 'Feel the good energy today.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-009', 'ja', '幸運がついています', '今日もいい運気を受け取ってね。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-009', 'zh', '好运相伴', '今天也收下满满的好运气吧。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-009', 'es', 'La suerte está contigo', 'Siente la buena energía hoy.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-009', 'vi', 'May mắn bên bạn', 'Hôm nay hãy đón nhận năng lượng tốt nhé.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-009', 'pt', 'A sorte está com você', 'Sinta a boa energia hoje.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-009', 'id', 'Keberuntungan bersamamu', 'Rasakan energi baik hari ini.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-009', 'fr', 'La chance est avec vous', 'Profitez des bonnes ondes aujourd’hui.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-009', 'th', 'โชคดีอยู่กับคุณ', 'รับพลังดีๆ ในวันนี้นะ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-009', 'hi', 'क़िस्मत आपके साथ है', 'आज अच्छी ऊर्जा महसूस करें।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-009', 'tw', '好運相伴', '今天也收下滿滿的好運氣吧。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-009', 'de', 'Das Glück ist mit dir', 'Spür heute die gute Energie.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-009', 'it', 'La fortuna è con te', 'Senti la buona energia oggi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-009', 'ru', 'Удача с вами', 'Почувствуйте сегодня хорошую энергию.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-009', 'tr', 'Şans seninle', 'Bugün iyi enerjiyi hisset.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-009', 'ms', 'Tuah bersama anda', 'Rasai tenaga positif hari ini.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-009', 'fil', 'Nasa iyo ang swerte', 'Damhin ang magandang enerhiya ngayon.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-009', 'bn', 'ভাগ্য আপনার সঙ্গে', 'আজ ভালো শক্তি অনুভব করুন।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-009', 'ar', 'الحظ معك', 'اشعر بالطاقة الإيجابية اليوم.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('luck-009', 'background', null, '/cards/theme-luck2-horseshoe.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('luck-010', 'luck', '{"theme":"sunrise","palette":["#FFB36B","#FFDCA8","#FF7E5F"],"seed":593925}'::jsonb, '{"font":"jua","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('luck-010', 'ko', '좋은 기운 보내요', '당신에게 행운의 기운을 보냅니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-010', 'en', 'Sending Good Vibes', 'Sending lucky vibes to you.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-010', 'ja', 'いい運気を送ります', 'あなたに幸運のパワーを送ります。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-010', 'zh', '送你好运气', '把幸运的能量送给你。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-010', 'es', 'Buenas vibras', 'Te mando buenas vibras y mucha suerte.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-010', 'vi', 'Gửi năng lượng tích cực', 'Gửi bạn thật nhiều may mắn.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-010', 'pt', 'Boas vibrações', 'Mando boas vibrações e muita sorte.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-010', 'id', 'Energi positif untukmu', 'Kukirim energi positif dan keberuntungan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-010', 'fr', 'Bonnes ondes', 'Je vous envoie de bonnes ondes et beaucoup de chance.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-010', 'th', 'ส่งพลังบวก', 'ส่งพลังบวกและโชคดีให้คุณ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-010', 'hi', 'शुभ ऊर्जा भेज रहे हैं', 'आपके लिए सौभाग्य की ढेरों शुभकामनाएँ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-010', 'tw', '送你好運氣', '把幸運的能量送給你。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-010', 'de', 'Gute Schwingungen', 'Ich schicke dir Glücksschwingungen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-010', 'it', 'Buone vibrazioni', 'Ti mando vibrazioni fortunate.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-010', 'ru', 'Хорошего настроения', 'Посылаю вам удачные флюиды.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-010', 'tr', 'İyi dalgalar', 'Sana şans dalgaları gönderiyorum.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-010', 'ms', 'Semoga ada aura positif', 'Menghantar aura bertuah kepada anda.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-010', 'fil', 'Good vibes', 'Nagpapadala ng masuwerteng vibes sa iyo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-010', 'bn', 'শুভ তরঙ্গ', 'আপনার জন্য সৌভাগ্যের তরঙ্গ পাঠাচ্ছি।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-010', 'ar', 'طاقة إيجابية', 'أرسل لك طاقة الحظ السعيد.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('luck-010', 'background', null, '/cards/luck-001.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('evening-001', 'evening', '{"theme":"night","palette":["#0F1E3D","#24407A","#F7E27E"],"seed":601844}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#FFFFFF","position":"center","panel":true}'::jsonb, true, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('evening-001', 'ko', '좋은 저녁입니다', '오늘 하루도 수고 많으셨습니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-001', 'en', 'Good Evening', 'You worked hard today — well done.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-001', 'ja', 'こんばんは', '今日も一日お疲れさまでした。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-001', 'zh', '晚上好', '今天辛苦了。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-001', 'es', 'Buenas tardes', 'Trabajaste mucho hoy; ¡bien hecho!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-001', 'vi', 'Chào buổi tối', 'Hôm nay bạn đã vất vả rồi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-001', 'pt', 'Boa noite', 'Você trabalhou muito hoje; parabéns!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-001', 'id', 'Selamat malam', 'Hari ini kamu sudah bekerja keras.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-001', 'fr', 'Bonsoir', 'Vous avez bien travaillé aujourd’hui, bravo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-001', 'th', 'สวัสดีตอนเย็น', 'วันนี้เหนื่อยมากแล้ว เก่งมาก')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-001', 'hi', 'शुभ संध्या', 'आज आपने बहुत मेहनत की, शाबाश।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-001', 'tw', '晚上好', '今天辛苦了。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-001', 'de', 'Guten Abend', 'Du hast heute hart gearbeitet – gut gemacht.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-001', 'it', 'Buonasera', 'Hai lavorato sodo oggi: ben fatto.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-001', 'ru', 'Добрый вечер', 'Вы сегодня потрудились — молодцы.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-001', 'tr', 'İyi akşamlar', 'Bugün çok çalıştın — aferin.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-001', 'ms', 'Selamat petang', 'Anda bekerja keras hari ini — syabas.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-001', 'fil', 'Magandang gabi', 'Nagsikap ka ngayong araw — magaling.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-001', 'bn', 'শুভ সন্ধ্যা', 'আজ আপনি অনেক পরিশ্রম করেছেন — দারুণ কাজ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-001', 'ar', 'مساء الخير', 'عملت بجد اليوم — أحسنت.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('evening-001', 'background', null, '/cards/evening-001.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('evening-002', 'evening', '{"theme":"night","palette":["#1B1035","#3E2A78","#FFD27A"],"seed":609763}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#FFFFFF","position":"center","panel":true}'::jsonb, true, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('evening-002', 'ko', '편안한 밤 되세요', '포근하고 달콤한 꿈 꾸세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-002', 'en', 'Have a Restful Night', 'Sweet and cozy dreams to you.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-002', 'ja', 'ゆっくり休んでね', 'ふんわり甘い夢を見てください。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-002', 'zh', '祝你好好休息', '做个温馨甜美的梦。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-002', 'es', 'Que descanses', 'Dulces y acogedores sueños para ti.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-002', 'vi', 'Chúc ngủ ngon', 'Chúc bạn những giấc mơ ngọt ngào, ấm áp.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-002', 'pt', 'Descanse bem', 'Sonhos doces e aconchegantes para você.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-002', 'id', 'Istirahat yang nyenyak', 'Mimpi indah yang hangat untukmu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-002', 'fr', 'Reposez-vous bien', 'Doux rêves bien au chaud.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-002', 'th', 'พักผ่อนให้สบาย', 'ฝันดีอบอุ่นนะ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-002', 'hi', 'आरामदायक रात हो', 'मीठे और सुकून भरे सपने आएँ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-002', 'tw', '祝你好好休息', '做個溫馨甜美的夢。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-002', 'de', 'Eine erholsame Nacht', 'Süße und gemütliche Träume für dich.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-002', 'it', 'Una notte di riposo', 'Sogni dolci e accoglienti per te.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-002', 'ru', 'Спокойной ночи', 'Сладких и уютных снов вам.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-002', 'tr', 'Huzurlu bir gece', 'Sana tatlı ve sıcacık rüyalar.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-002', 'ms', 'Semoga malam anda tenang', 'Mimpi yang manis dan selesa untuk anda.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-002', 'fil', 'Magpahinga nang maayos', 'Matatamis at maaliwalas na panaginip para sa iyo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-002', 'bn', 'বিশ্রামের একটি রাত', 'আপনার জন্য মিষ্টি ও আরামদায়ক স্বপ্ন।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-002', 'ar', 'ليلة هانئة', 'أحلامًا حلوة ودافئة لك.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('evening-002', 'background', null, '/cards/evening-002.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('evening-003', 'evening', '{"theme":"sea","palette":["#D8F1FF","#7FC8F8","#2E86C1"],"seed":617682}'::jsonb, '{"font":"noto-sans","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('evening-003', 'ko', '좋은 밤', '오늘의 피로는 훌훌 털어버리세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-003', 'en', 'Good Night', 'Let go of today''s tiredness.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-003', 'ja', 'おやすみなさい', '今日の疲れはすっきり忘れてね。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-003', 'zh', '晚安', '把今天的疲惫统统放下吧。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-003', 'es', 'Buenas noches', 'Deja ir el cansancio de hoy.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-003', 'vi', 'Chúc ngủ ngon', 'Hãy gác lại mệt mỏi của hôm nay nhé.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-003', 'pt', 'Boa noite', 'Deixe o cansaço de hoje para trás.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-003', 'id', 'Selamat malam', 'Lepaskan lelah hari ini.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-003', 'fr', 'Bonne nuit', 'Laissez la fatigue du jour derrière vous.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-003', 'th', 'ราตรีสวัสดิ์', 'ปล่อยความเหนื่อยล้าของวันนี้ไป')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-003', 'hi', 'शुभ रात्रि', 'आज की सारी थकान भूल जाइए।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-003', 'tw', '晚安', '把今天的疲憊統統放下吧。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-003', 'de', 'Gute Nacht', 'Lass die Müdigkeit des Tages los.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-003', 'it', 'Buonanotte', 'Lascia andare la stanchezza di oggi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-003', 'ru', 'Доброй ночи', 'Отпустите усталость этого дня.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-003', 'tr', 'İyi geceler', 'Bugünün yorgunluğunu bırak.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-003', 'ms', 'Selamat malam', 'Lepaskan keletihan hari ini.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-003', 'fil', 'Magandang gabi', 'Bitawan ang pagod ngayong araw.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-003', 'bn', 'শুভ রাত্রি', 'আজকের ক্লান্তি ঝেড়ে ফেলুন।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-003', 'ar', 'تصبح على خير', 'دع تعب اليوم يرحل.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('evening-003', 'background', null, '/cards/theme-evening2-candlebook.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('evening-004', 'evening', '{"theme":"watercolor","palette":["#FDF2E9","#F8C8A8","#A8D8EA"],"seed":625601}'::jsonb, '{"font":"gowun","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('evening-004', 'ko', '수고하셨어요', '따뜻한 저녁 시간 보내세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-004', 'en', 'Well Done Today', 'Enjoy a warm and relaxing evening.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-004', 'ja', 'お疲れさまでした', '温かい夜のひとときを。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-004', 'zh', '辛苦了', '享受一个温暖放松的夜晚。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-004', 'es', 'Buen trabajo hoy', 'Disfruta una tarde cálida y relajada.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-004', 'vi', 'Hôm nay vất vả rồi', 'Tận hưởng buổi tối ấm áp, thư thái nhé.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-004', 'pt', 'Bom trabalho hoje', 'Aproveite uma noite tranquila e aconchegante.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-004', 'id', 'Kerja bagus hari ini', 'Nikmati malam yang hangat dan santai.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-004', 'fr', 'Bravo pour aujourd’hui', 'Profitez d’une soirée douce et reposante.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-004', 'th', 'วันนี้เก่งมาก', 'ขอให้ค่ำคืนนี้อบอุ่นและผ่อนคลาย')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-004', 'hi', 'आज बहुत अच्छा किया', 'सुकून भरी गरम शाम का आनंद लें।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-004', 'tw', '辛苦了', '享受一個溫暖放鬆的夜晚。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-004', 'de', 'Gut gemacht heute', 'Genieße einen warmen und entspannten Abend.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-004', 'it', 'Ben fatto oggi', 'Goditi una serata calda e rilassante.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-004', 'ru', 'Молодец сегодня', 'Наслаждайтесь тёплым и спокойным вечером.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-004', 'tr', 'Bugün aferin sana', 'Sıcak ve rahatlatıcı bir akşamın tadını çıkar.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-004', 'ms', 'Syabas hari ini', 'Nikmati petang yang hangat dan santai.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-004', 'fil', 'Magaling ngayon', 'Tangkilikin ang mainit at nakakarelaks na gabi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-004', 'bn', 'আজ ভালো করেছেন', 'একটি উষ্ণ ও আরামদায়ক সন্ধ্যা উপভোগ করুন।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-004', 'ar', 'أحسنت اليوم', 'استمتع بمساء دافئ ومريح.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('evening-004', 'background', null, '/cards/theme-evening2-autumnstreet.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('evening-005', 'evening', '{"theme":"night","palette":["#0F1E3D","#24407A","#F7E27E"],"seed":633520}'::jsonb, '{"font":"jua","titleSize":84,"bodySize":50,"color":"#FFFFFF","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('evening-005', 'ko', '평안한 저녁', '가족과 함께 행복한 저녁 되세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-005', 'en', 'A Peaceful Evening', 'Have a happy evening with your family.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-005', 'ja', '穏やかな夜', 'ご家族と幸せな夜をお過ごしください。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-005', 'zh', '宁静的夜晚', '祝你和家人度过一个幸福的夜晚。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-005', 'es', 'Una tarde tranquila', 'Que pases una feliz tarde en familia.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-005', 'vi', 'Buổi tối bình yên', 'Chúc bạn buổi tối hạnh phúc bên gia đình.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-005', 'pt', 'Uma noite tranquila', 'Tenha uma noite feliz com sua família.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-005', 'id', 'Malam yang damai', 'Semoga malammu bahagia bersama keluarga.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-005', 'fr', 'Une soirée paisible', 'Belle soirée en famille.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-005', 'th', 'ค่ำคืนที่สงบ', 'ขอให้มีความสุขกับครอบครัวในค่ำคืนนี้')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-005', 'hi', 'शांत शाम', 'परिवार के साथ खुशनुमा शाम बिताएँ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-005', 'tw', '寧靜的夜晚', '祝你和家人度過一個幸福的夜晚。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-005', 'de', 'Ein friedlicher Abend', 'Hab einen schönen Abend mit deiner Familie.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-005', 'it', 'Una serata serena', 'Passa una felice serata con la tua famiglia.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-005', 'ru', 'Мирный вечер', 'Проведите счастливый вечер с семьёй.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-005', 'tr', 'Huzurlu bir akşam', 'Ailenle mutlu bir akşam geçir.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-005', 'ms', 'Petang yang damai', 'Semoga petang anda bahagia bersama keluarga.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-005', 'fil', 'Isang payapang gabi', 'Magkaroon ng masayang gabi kasama ang pamilya.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-005', 'bn', 'শান্ত সন্ধ্যা', 'পরিবারের সঙ্গে সুখের একটি সন্ধ্যা কাটান।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-005', 'ar', 'مساء هادئ', 'اقضِ مساءً سعيدًا مع عائلتك.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('evening-005', 'background', null, '/cards/theme-evening2-sunsetcottage.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('evening-006', 'evening', '{"theme":"night","palette":["#1B1035","#3E2A78","#FFD27A"],"seed":641439}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#FFFFFF","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('evening-006', 'ko', '잘 자요', '내일도 좋은 하루가 기다려요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-006', 'en', 'Sleep Well', 'Another good day awaits tomorrow.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-006', 'ja', 'おやすみ', '明日も素敵な一日が待っています。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-006', 'zh', '睡个好觉', '明天还有美好的一天在等你。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-006', 'es', 'Que duermas bien', 'Mañana te espera otro buen día.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-006', 'vi', 'Ngủ ngon nhé', 'Ngày mai lại là một ngày tốt đẹp.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-006', 'pt', 'Durma bem', 'Amanhã tem mais um dia bom esperando.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-006', 'id', 'Tidur yang nyenyak', 'Hari baik lainnya menanti esok.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-006', 'fr', 'Dormez bien', 'Une autre belle journée vous attend demain.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-006', 'th', 'หลับฝันดี', 'พรุ่งนี้ยังมีวันดีๆ รออยู่')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-006', 'hi', 'अच्छी नींद लें', 'कल फिर एक अच्छा दिन आपका इंतज़ार कर रहा है।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-006', 'tw', '睡個好覺', '明天還有美好的一天在等你。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-006', 'de', 'Schlaf gut', 'Morgen wartet wieder ein guter Tag.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-006', 'it', 'Dormi bene', 'Domani ti aspetta un’altra bella giornata.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-006', 'ru', 'Спите крепко', 'Завтра вас ждёт ещё один хороший день.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-006', 'tr', 'İyi uyu', 'Yarın seni bir güzel gün daha bekliyor.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-006', 'ms', 'Tidur nyenyak', 'Hari yang baik menanti esok.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-006', 'fil', 'Matulog nang mahimbing', 'May isa pang magandang araw na naghihintay bukas.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-006', 'bn', 'ভালো করে ঘুমান', 'আগামীকাল আরও একটি ভালো দিন অপেক্ষা করছে।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-006', 'ar', 'نم جيدًا', 'يوم جميل آخر ينتظرك غدًا.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('evening-006', 'background', null, '/cards/evening-002.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('evening-007', 'evening', '{"theme":"sea","palette":["#D8F1FF","#7FC8F8","#2E86C1"],"seed":649358}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('evening-007', 'ko', '포근한 밤', '별빛처럼 반짝이는 꿈 꾸세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-007', 'en', 'A Cozy Night', 'Dream dreams as bright as the stars.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-007', 'ja', 'ほっこりした夜', '星のように輝く夢を見てね。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-007', 'zh', '温馨的夜', '做一个像星星一样闪亮的梦。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-007', 'es', 'Una noche acogedora', 'Que sueñes sueños tan brillantes como las estrellas.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-007', 'vi', 'Đêm ấm áp', 'Chúc bạn mơ những giấc mơ sáng như sao.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-007', 'pt', 'Noite aconchegante', 'Sonhe sonhos brilhantes como as estrelas.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-007', 'id', 'Malam yang nyaman', 'Semoga mimpimu seterang bintang.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-007', 'fr', 'Une nuit douillette', 'Faites des rêves aussi brillants que les étoiles.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-007', 'th', 'ค่ำคืนที่อบอุ่น', 'ฝันดีสว่างไสวเหมือนดวงดาว')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-007', 'hi', 'सुकून भरी रात', 'तारों जैसे चमकते सपने देखें।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-007', 'tw', '溫馨的夜', '做一個像星星一樣閃亮的夢。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-007', 'de', 'Eine gemütliche Nacht', 'Träume Träume, so hell wie die Sterne.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-007', 'it', 'Una notte accogliente', 'Sogna sogni luminosi come le stelle.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-007', 'ru', 'Уютная ночь', 'Пусть вам снятся сны, яркие, как звёзды.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-007', 'tr', 'Sıcacık bir gece', 'Yıldızlar kadar parlak rüyalar gör.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-007', 'ms', 'Malam yang selesa', 'Bermimpilah mimpi yang secerah bintang.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-007', 'fil', 'Isang maaliwalas na gabi', 'Mangarap ng mga pangarap na kasingliwanag ng mga bituin.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-007', 'bn', 'আরামদায়ক রাত', 'তারার মতো উজ্জ্বল স্বপ্ন দেখুন।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-007', 'ar', 'ليلة دافئة', 'احلم بأحلام مشرقة كالنجوم.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('evening-007', 'background', null, '/cards/theme-evening2-starhill.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('evening-008', 'evening', '{"theme":"watercolor","palette":["#F4F1FF","#C7B8F5","#F9C6D3"],"seed":657277}'::jsonb, '{"font":"noto-sans","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('evening-008', 'ko', '좋은 저녁이에요', '맛있는 저녁 드시고 푹 쉬세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-008', 'en', 'Good Evening', 'Enjoy a tasty dinner and rest well.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-008', 'ja', 'こんばんは', 'おいしい夕食を食べて、ゆっくり休んでね。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-008', 'zh', '晚上好', '吃顿美味的晚餐，好好休息。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-008', 'es', 'Buenas noches', 'Disfruta una rica cena y descansa bien.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-008', 'vi', 'Chào buổi tối', 'Ăn tối thật ngon và nghỉ ngơi thật tốt nhé.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-008', 'pt', 'Boa noite', 'Aproveite um jantar gostoso e descanse.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-008', 'id', 'Selamat malam', 'Makan malam yang enak dan istirahatlah.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-008', 'fr', 'Bonsoir', 'Bon dîner et bon repos.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-008', 'th', 'สวัสดีตอนเย็น', 'ทานข้าวเย็นอร่อยๆ แล้วพักผ่อนนะ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-008', 'hi', 'शुभ संध्या', 'स्वादिष्ट खाना खाएँ और अच्छे से आराम करें।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-008', 'tw', '晚上好', '吃頓美味的晚餐，好好休息。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-008', 'de', 'Guten Abend', 'Genieße ein leckeres Abendessen und ruh dich gut aus.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-008', 'it', 'Buonasera', 'Goditi una cena gustosa e riposa bene.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-008', 'ru', 'Добрый вечер', 'Наслаждайтесь вкусным ужином и хорошо отдыхайте.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-008', 'tr', 'İyi akşamlar', 'Lezzetli bir akşam yemeğinin tadını çıkar ve iyi dinlen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-008', 'ms', 'Selamat petang', 'Nikmati makan malam yang lazat dan berehat dengan baik.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-008', 'fil', 'Magandang gabi', 'Kumain ng masarap na hapunan at magpahinga nang mabuti.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-008', 'bn', 'শুভ সন্ধ্যা', 'সুস্বাদু রাতের খাবার খান আর ভালো বিশ্রাম নিন।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-008', 'ar', 'مساء الخير', 'استمتع بعشاء لذيذ واسترح جيدًا.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('evening-008', 'background', null, '/cards/theme-evening2-windowlamp.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('evening-009', 'evening', '{"theme":"night","palette":["#0F1E3D","#24407A","#F7E27E"],"seed":665196}'::jsonb, '{"font":"gowun","titleSize":84,"bodySize":50,"color":"#FFFFFF","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('evening-009', 'ko', '오늘도 고생 많았어요', '편히 쉬고 내일 또 힘내요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-009', 'en', 'You Did Great Today', 'Rest easy and recharge for tomorrow.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-009', 'ja', '今日もお疲れさま', 'ゆっくり休んで、明日もがんばろう。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-009', 'zh', '今天你真棒', '好好休息，为明天充电。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-009', 'es', 'Hoy lo hiciste genial', 'Descansa y recarga energía para mañana.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-009', 'vi', 'Hôm nay bạn giỏi lắm', 'Nghỉ ngơi và nạp năng lượng cho ngày mai nhé.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-009', 'pt', 'Você foi ótimo hoje', 'Descanse e recarregue as energias para amanhã.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-009', 'id', 'Hari ini kamu hebat', 'Istirahatlah dan isi ulang tenaga untuk besok.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-009', 'fr', 'Vous avez été formidable', 'Reposez-vous et rechargez vos batteries pour demain.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-009', 'th', 'วันนี้คุณทำได้ดีมาก', 'พักผ่อนให้เต็มที่เพื่อพรุ่งนี้')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-009', 'hi', 'आज आपने कमाल किया', 'आराम करें और कल के लिए ऊर्जा भरें।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-009', 'tw', '今天你真棒', '好好休息，為明天充電。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-009', 'de', 'Du warst heute großartig', 'Ruh dich aus und lade die Kräfte für morgen auf.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-009', 'it', 'Hai fatto benissimo oggi', 'Riposa tranquillo e ricarica le energie per domani.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-009', 'ru', 'Вы молодец сегодня', 'Отдыхайте спокойно и набирайтесь сил на завтра.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-009', 'tr', 'Bugün harikaydın', 'Rahatça dinlen ve yarın için güç topla.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-009', 'ms', 'Anda hebat hari ini', 'Berehatlah dengan tenang dan cas semula tenaga untuk esok.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-009', 'fil', 'Napakagaling mo ngayon', 'Magpahinga nang panatag at mag-recharge para bukas.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-009', 'bn', 'আজ আপনি দারুণ করেছেন', 'নিশ্চিন্তে বিশ্রাম নিন আর আগামীকালের জন্য শক্তি সঞ্চয় করুন।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-009', 'ar', 'كنت رائعًا اليوم', 'استرح براحة واشحن طاقتك لغدٍ جديد.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('evening-009', 'background', null, '/cards/evening-001.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('evening-010', 'evening', '{"theme":"night","palette":["#1B1035","#3E2A78","#FFD27A"],"seed":673115}'::jsonb, '{"font":"jua","titleSize":84,"bodySize":50,"color":"#FFFFFF","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('evening-010', 'ko', '굿나잇', '달빛이 당신의 밤을 지켜주길.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-010', 'en', 'Good Night', 'May the moonlight watch over your night.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-010', 'ja', 'グッドナイト', '月の光があなたの夜を見守りますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-010', 'zh', '晚安', '愿月光守护你的夜晚。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-010', 'es', 'Buenas noches', 'Que la luz de la luna cuide tu noche.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-010', 'vi', 'Chúc ngủ ngon', 'Mong ánh trăng canh giữ giấc ngủ của bạn.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-010', 'pt', 'Boa noite', 'Que a luz da lua proteja sua noite.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-010', 'id', 'Selamat malam', 'Semoga cahaya bulan menjaga malammu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-010', 'fr', 'Bonne nuit', 'Que la lune veille sur votre nuit.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-010', 'th', 'ราตรีสวัสดิ์', 'ขอให้แสงจันทร์คุ้มครองค่ำคืนของคุณ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-010', 'hi', 'शुभ रात्रि', 'चाँदनी आपकी रात की रखवाली करे।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-010', 'tw', '晚安', '願月光守護你的夜晚。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-010', 'de', 'Gute Nacht', 'Das Mondlicht soll über deine Nacht wachen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-010', 'it', 'Buonanotte', 'Che la luce della luna vegli sulla tua notte.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-010', 'ru', 'Доброй ночи', 'Пусть лунный свет охраняет вашу ночь.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-010', 'tr', 'İyi geceler', 'Ay ışığı gecene göz kulak olsun.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-010', 'ms', 'Selamat malam', 'Semoga cahaya bulan menjaga malam anda.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-010', 'fil', 'Magandang gabi', 'Nawa''y bantayan ng liwanag ng buwan ang gabi mo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-010', 'bn', 'শুভ রাত্রি', 'চাঁদের আলো আপনার রাত পাহারা দিক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('evening-010', 'ar', 'تصبح على خير', 'ليحرس ضوء القمر ليلتك.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('evening-010', 'background', null, '/cards/theme-evening2-lighthouse.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('birthday-001', 'birthday', '{"theme":"cake","palette":["#FFF0F5","#FFB6C1","#8E7CC3"],"seed":681034}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#FFFFFF","position":"top","panel":true,"style":"frame"}'::jsonb, true, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('birthday-001', 'ko', '생일 축하합니다', '태어나 주셔서 고맙습니다. 행복한 생일 되세요!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-001', 'en', 'Happy Birthday!', 'Thank you for being born. Have a wonderful birthday!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-001', 'ja', 'お誕生日おめでとう', '生まれてきてくれてありがとう。素敵な誕生日を！')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-001', 'zh', '生日快乐', '谢谢你来到这个世界，祝你生日快乐！')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-001', 'es', '¡Feliz cumpleaños!', 'Gracias por existir. ¡Que pases un cumpleaños maravilloso!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-001', 'vi', 'Chúc mừng sinh nhật', 'Cảm ơn vì bạn đã đến với thế giới này. Sinh nhật thật vui nhé!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-001', 'pt', 'Feliz aniversário!', 'Obrigado por existir. Tenha um aniversário maravilhoso!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-001', 'id', 'Selamat ulang tahun!', 'Terima kasih telah hadir di dunia. Semoga ulang tahunmu indah!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-001', 'fr', 'Joyeux anniversaire !', 'Merci d’être là. Passez un merveilleux anniversaire !')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-001', 'th', 'สุขสันต์วันเกิด', 'ขอบคุณที่เกิดมา ขอให้วันเกิดแสนวิเศษ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-001', 'hi', 'जन्मदिन मुबारक!', 'इस दुनिया में आने के लिए शुक्रिया। शानदार जन्मदिन हो!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-001', 'tw', '生日快樂', '謝謝你來到這個世界，祝你生日快樂！')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-001', 'de', 'Alles Gute zum Geburtstag!', 'Danke, dass es dich gibt. Hab einen wunderbaren Geburtstag!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-001', 'it', 'Buon compleanno!', 'Grazie di essere nato. Passa un compleanno meraviglioso!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-001', 'ru', 'С днём рождения!', 'Спасибо, что вы родились. Прекрасного дня рождения!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-001', 'tr', 'Doğum günün kutlu olsun!', 'Doğduğun için teşekkürler. Harika bir doğum günü geçir!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-001', 'ms', 'Selamat hari lahir!', 'Terima kasih kerana dilahirkan. Semoga hari lahir anda indah!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-001', 'fil', 'Maligayang kaarawan!', 'Salamat sa pagkakapanganak mo. Magkaroon ng kahanga-hangang kaarawan!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-001', 'bn', 'শুভ জন্মদিন!', 'জন্ম নেওয়ার জন্য ধন্যবাদ। চমৎকার একটি জন্মদিন কাটুক!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-001', 'ar', 'عيد ميلاد سعيد!', 'شكرًا لأنك وُلدت. أتمنى لك عيد ميلاد رائعًا!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('birthday-001', 'background', null, '/cards/photo-bd-cake.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Photo-style sample generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('birthday-002', 'birthday', '{"theme":"hearts","palette":["#FFE8EE","#FF8FAB","#E63E6D"],"seed":688953}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true,"style":"frame"}'::jsonb, true, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('birthday-002', 'ko', '축하해요!', '오늘은 세상에서 가장 특별한 날이에요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-002', 'en', 'Congratulations!', 'Today is the most special day in the world.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-002', 'ja', 'おめでとう！', '今日は世界でいちばん特別な日です。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-002', 'zh', '恭喜你！', '今天是世界上最特别的日子。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-002', 'es', '¡Felicidades!', 'Hoy es el día más especial del mundo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-002', 'vi', 'Chúc mừng!', 'Hôm nay là ngày đặc biệt nhất trên đời.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-002', 'pt', 'Parabéns!', 'Hoje é o dia mais especial do mundo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-002', 'id', 'Selamat!', 'Hari ini adalah hari paling istimewa di dunia.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-002', 'fr', 'Félicitations !', 'Aujourd’hui est le jour le plus spécial du monde.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-002', 'th', 'ยินดีด้วยนะ', 'วันนี้เป็นวันที่พิเศษที่สุดในโลก')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-002', 'hi', 'बधाई हो!', 'आज दुनिया का सबसे ख़ास दिन है।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-002', 'tw', '恭喜你！', '今天是世界上最特別的日子。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-002', 'de', 'Herzlichen Glückwunsch!', 'Heute ist der schönste Tag der Welt.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-002', 'it', 'Congratulazioni!', 'Oggi è il giorno più speciale del mondo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-002', 'ru', 'Поздравляю!', 'Сегодня самый особенный день в мире.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-002', 'tr', 'Tebrikler!', 'Bugün dünyanın en özel günü.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-002', 'ms', 'Tahniah!', 'Hari ini hari paling istimewa di dunia.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-002', 'fil', 'Congratulations!', 'Ngayon ang pinakaespesyal na araw sa mundo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-002', 'bn', 'অভিনন্দন!', 'আজ পৃথিবীর সবচেয়ে বিশেষ দিন।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-002', 'ar', 'تهانينا!', 'اليوم أكثر الأيام تميزًا في العالم.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('birthday-002', 'background', null, '/cards/birthday-002.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('birthday-003', 'birthday', '{"theme":"cake","palette":["#FFF0F5","#FFB6C1","#8E7CC3"],"seed":696872}'::jsonb, '{"font":"noto-sans","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true,"style":"frame"}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('birthday-003', 'ko', '생일 축하해요', '올 한 해도 건강하고 행복하세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-003', 'en', 'Happy Birthday', 'Wishing you a healthy and happy year ahead.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-003', 'ja', 'お誕生日おめでとう', 'この一年も健康で幸せでありますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-003', 'zh', '生日快乐', '祝你新的一年健康快乐。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-003', 'es', 'Feliz cumpleaños', 'Te deseo un año lleno de salud y felicidad.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-003', 'vi', 'Chúc mừng sinh nhật', 'Chúc tuổi mới khỏe mạnh và hạnh phúc.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-003', 'pt', 'Feliz aniversário', 'Desejo um ano cheio de saúde e felicidade.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-003', 'id', 'Selamat ulang tahun', 'Semoga setahun ke depan sehat dan bahagia.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-003', 'fr', 'Joyeux anniversaire', 'Je vous souhaite une année pleine de santé et de bonheur.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-003', 'th', 'สุขสันต์วันเกิด', 'ขอให้ปีนี้สุขภาพแข็งแรงและมีความสุข')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-003', 'hi', 'जन्मदिन की शुभकामनाएँ', 'आने वाला साल सेहत और खुशियों से भरा हो।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-003', 'tw', '生日快樂', '祝你新的一年健康快樂。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-003', 'de', 'Alles Gute zum Geburtstag', 'Ich wünsche dir ein gesundes und glückliches neues Lebensjahr.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-003', 'it', 'Buon compleanno', 'Ti auguro un anno sano e felice.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-003', 'ru', 'С днём рождения', 'Желаю здорового и счастливого года.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-003', 'tr', 'Doğum günün kutlu olsun', 'Sana sağlıklı ve mutlu bir yıl diliyorum.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-003', 'ms', 'Selamat hari lahir', 'Semoga tahun akan datang sihat dan bahagia.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-003', 'fil', 'Maligayang kaarawan', 'Nais ko ang malusog at masayang taon para sa iyo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-003', 'bn', 'শুভ জন্মদিন', 'সুস্থ ও সুখী একটি বছর কামনা করি।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-003', 'ar', 'عيد ميلاد سعيد', 'أتمنى لك عامًا صحيًا وسعيدًا.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('birthday-003', 'background', null, '/cards/theme-bd-cake.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('birthday-004', 'birthday', '{"theme":"golden","palette":["#2B2116","#E9A23B","#FFD27A"],"seed":704791}'::jsonb, '{"font":"gowun","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true,"style":"frame"}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('birthday-004', 'ko', '진심으로 축하드립니다', '기쁜 일이 가득한 날 되세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-004', 'en', 'Warmest Congratulations', 'May your day be full of joy.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-004', 'ja', '心からおめでとう', 'うれしいことでいっぱいの一日を。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-004', 'zh', '衷心祝贺', '愿你今天充满喜悦。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-004', 'es', 'Muchas felicidades', 'Que tu día esté lleno de alegría.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-004', 'vi', 'Chân thành chúc mừng', 'Chúc ngày của bạn ngập tràn niềm vui.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-004', 'pt', 'Muitas felicidades', 'Que seu dia seja cheio de alegria.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-004', 'id', 'Selamat sepenuh hati', 'Semoga harimu penuh sukacita.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-004', 'fr', 'Toutes mes félicitations', 'Que votre journée soit pleine de joie.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-004', 'th', 'ยินดีด้วยจากใจ', 'ขอให้วันนี้เต็มไปด้วยความสุข')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-004', 'hi', 'हार्दिक बधाई', 'आपका दिन आनंद से भरा रहे।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-004', 'tw', '衷心祝賀', '願你今天充滿喜悅。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-004', 'de', 'Herzlichste Glückwünsche', 'Dein Tag soll voller Freude sein.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-004', 'it', 'Auguri di cuore', 'Che il tuo giorno sia pieno di gioia.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-004', 'ru', 'Тёплые поздравления', 'Пусть ваш день будет полон радости.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-004', 'tr', 'En içten tebrikler', 'Günün neşeyle dolsun.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-004', 'ms', 'Tahniah dari hati', 'Semoga hari anda penuh keriangan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-004', 'fil', 'Pinakamainit na pagbati', 'Nawa''y puno ng saya ang araw mo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-004', 'bn', 'আন্তরিক অভিনন্দন', 'আপনার দিন আনন্দে ভরে উঠুক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-004', 'ar', 'أطيب التهاني', 'ليكن يومك مليئًا بالفرح.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('birthday-004', 'background', null, '/cards/theme-bd-balloons.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('birthday-005', 'birthday', '{"theme":"flowers","palette":["#FFF1D6","#FFC857","#F28C8C"],"seed":712710}'::jsonb, '{"font":"jua","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true,"style":"frame"}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('birthday-005', 'ko', '행복한 생일', '당신의 모든 꿈이 이루어지길.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-005', 'en', 'Happy Birthday', 'May all your dreams come true.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-005', 'ja', 'ハッピーバースデー', 'あなたの夢がすべて叶いますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-005', 'zh', '生日快乐', '愿你所有的梦想都能实现。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-005', 'es', 'Feliz cumpleaños', 'Que todos tus sueños se hagan realidad.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-005', 'vi', 'Sinh nhật vui vẻ', 'Mong mọi ước mơ của bạn thành hiện thực.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-005', 'pt', 'Feliz aniversário', 'Que todos os seus sonhos se realizem.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-005', 'id', 'Selamat ulang tahun', 'Semoga semua impianmu terwujud.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-005', 'fr', 'Joyeux anniversaire', 'Que tous vos rêves se réalisent.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-005', 'th', 'สุขสันต์วันเกิด', 'ขอให้ทุกความฝันเป็นจริง')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-005', 'hi', 'जन्मदिन मुबारक', 'आपके सारे सपने सच हों।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-005', 'tw', '生日快樂', '願你所有的夢想都能實現。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-005', 'de', 'Alles Gute zum Geburtstag', 'Alle deine Träume sollen wahr werden.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-005', 'it', 'Buon compleanno', 'Che tutti i tuoi sogni si avverino.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-005', 'ru', 'С днём рождения', 'Пусть сбудутся все ваши мечты.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-005', 'tr', 'Doğum günün kutlu olsun', 'Tüm hayallerin gerçek olsun.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-005', 'ms', 'Selamat hari lahir', 'Semoga semua impian anda menjadi kenyataan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-005', 'fil', 'Maligayang kaarawan', 'Nawa''y matupad ang lahat ng pangarap mo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-005', 'bn', 'শুভ জন্মদিন', 'আপনার সব স্বপ্ন পূরণ হোক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('birthday-005', 'ar', 'عيد ميلاد سعيد', 'لتتحقق كل أحلامك.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('birthday-005', 'background', null, '/cards/theme-bd-gifts.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('weekday-001', 'weekday', '{"theme":"sunrise","palette":["#FFB36B","#FFDCA8","#FF7E5F"],"seed":720629}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, true, 1, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('weekday-001', 'ko', '행복한 월요일', '한 주의 시작, 힘차게 출발해요!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-001', 'en', 'Happy Monday', 'A fresh week — let us start strong!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-001', 'ja', 'ハッピーな月曜日', '新しい一週間、元気にスタート！')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-001', 'zh', '周一快乐', '新的一周，元气满满地出发吧！')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-001', 'es', 'Feliz lunes', 'Una nueva semana: ¡empecemos con fuerza!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-001', 'vi', 'Thứ Hai vui vẻ', 'Tuần mới rồi, cùng khởi đầu thật mạnh mẽ nhé!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-001', 'pt', 'Feliz segunda-feira', 'Uma nova semana: vamos começar com força!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-001', 'id', 'Senin yang bahagia', 'Minggu baru, ayo mulai dengan semangat!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-001', 'fr', 'Joyeux lundi', 'Une nouvelle semaine : on démarre en beauté !')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-001', 'th', 'วันจันทร์สดใส', 'สัปดาห์ใหม่ เริ่มต้นอย่างมีพลัง')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-001', 'hi', 'शुभ सोमवार', 'नया हफ़्ता, आइए जोश के साथ शुरू करें!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-001', 'tw', '週一快樂', '新的一週，元氣滿滿地出發吧！')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-001', 'de', 'Schönen Montag', 'Eine neue Woche – starten wir kraftvoll!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-001', 'it', 'Buon lunedì', 'Una nuova settimana: partiamo alla grande!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-001', 'ru', 'Счастливого понедельника', 'Новая неделя — начнём её с силой!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-001', 'tr', 'Hayırlı pazartesiler', 'Yeni bir hafta — güçlü başlayalım!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-001', 'ms', 'Selamat hari Isnin', 'Minggu baharu — mari mulakan dengan kuat!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-001', 'fil', 'Masayang Lunes', 'Bagong linggo — simulan natin nang malakas!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-001', 'bn', 'শুভ সোমবার', 'নতুন সপ্তাহ — চলুন জোরদার শুরু করি!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-001', 'ar', 'اثنين سعيد', 'أسبوع جديد — لنبدأه بقوة!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('weekday-001', 'background', null, '/cards/theme-wd-monday.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('weekday-002', 'weekday', '{"theme":"coffee","palette":["#FBEBD9","#D9A97A","#6E4127"],"seed":728548}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, true, 2, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('weekday-002', 'ko', '힘찬 화요일', '오늘도 활기차게 보내세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-002', 'en', 'Terrific Tuesday', 'Have an energetic Tuesday.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-002', 'ja', '元気な火曜日', '今日も活き活きと過ごしてね。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-002', 'zh', '活力周二', '今天也要活力满满。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-002', 'es', 'Martes con energía', 'Que tengas un martes lleno de energía.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-002', 'vi', 'Thứ Ba năng động', 'Chúc bạn một ngày thứ Ba tràn đầy năng lượng.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-002', 'pt', 'Terça cheia de energia', 'Tenha uma terça-feira animada.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-002', 'id', 'Selasa penuh energi', 'Semoga Selasamu penuh semangat.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-002', 'fr', 'Un mardi plein d’énergie', 'Passez un mardi dynamique.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-002', 'th', 'วันอังคารมีพลัง', 'ขอให้วันอังคารกระปรี้กระเปร่า')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-002', 'hi', 'शानदार मंगलवार', 'ऊर्जा से भरा मंगलवार बिताएँ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-002', 'tw', '活力週二', '今天也要活力滿滿。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-002', 'de', 'Toller Dienstag', 'Hab einen energiegeladenen Dienstag.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-002', 'it', 'Martedì fantastico', 'Passa un martedì pieno di energia.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-002', 'ru', 'Отличный вторник', 'Желаю энергичного вторника.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-002', 'tr', 'Harika salı', 'Enerjik bir salı geçir.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-002', 'ms', 'Selasa yang hebat', 'Semoga Selasa anda penuh tenaga.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-002', 'fil', 'Kahanga-hangang Martes', 'Magkaroon ng masiglang Martes.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-002', 'bn', 'দারুণ মঙ্গলবার', 'প্রাণবন্ত একটি মঙ্গলবার কাটুক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-002', 'ar', 'ثلاثاء رائع', 'أتمنى لك ثلاثاءً مليئًا بالنشاط.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('weekday-002', 'background', null, '/cards/theme-wd-tuesday.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('weekday-003', 'weekday', '{"theme":"flowers","palette":["#EEE6FF","#B79CFF","#F6A6C9"],"seed":736467}'::jsonb, '{"font":"noto-sans","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, 3, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('weekday-003', 'ko', '기분 좋은 수요일', '한 주의 절반, 조금만 더 힘내요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-003', 'en', 'Wonderful Wednesday', 'Halfway there — keep going!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-003', 'ja', '気持ちのいい水曜日', '一週間の折り返し、もう少しがんばろう。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-003', 'zh', '美好的周三', '一周过半，再加把劲！')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-003', 'es', 'Maravilloso miércoles', 'Ya vamos a mitad de semana, ¡sigue así!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-003', 'vi', 'Thứ Tư tuyệt vời', 'Đã qua nửa tuần rồi, cố lên nhé!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-003', 'pt', 'Quarta maravilhosa', 'Já estamos no meio da semana, continue assim!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-003', 'id', 'Rabu yang indah', 'Sudah setengah minggu, terus semangat!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-003', 'fr', 'Merveilleux mercredi', 'Déjà la moitié de la semaine, courage !')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-003', 'th', 'วันพุธแสนดี', 'ผ่านมาครึ่งสัปดาห์แล้ว สู้ต่อนะ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-003', 'hi', 'बढ़िया बुधवार', 'आधा हफ़्ता हो गया, ऐसे ही चलते रहें!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-003', 'tw', '美好的週三', '一週過半，再加把勁！')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-003', 'de', 'Wunderbarer Mittwoch', 'Halbzeit – halte durch!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-003', 'it', 'Mercoledì meraviglioso', 'Siamo a metà strada: continua così!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-003', 'ru', 'Чудесная среда', 'Половина пути позади — не сдавайтесь!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-003', 'tr', 'Muhteşem çarşamba', 'Yolun yarısı geride — devam et!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-003', 'ms', 'Rabu yang indah', 'Separuh jalan — teruskan!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-003', 'fil', 'Magandang Miyerkules', 'Nasa kalagitnaan na — ituloy mo!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-003', 'bn', 'চমৎকার বুধবার', 'অর্ধেক পথ পার — এগিয়ে চলুন!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-003', 'ar', 'أربعاء مميز', 'وصلنا منتصف الطريق — واصل!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('weekday-003', 'background', null, '/cards/theme-wd-wednesday.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('weekday-004', 'weekday', '{"theme":"clover","palette":["#F3FBEF","#8ED16F","#3B8F2F"],"seed":744386}'::jsonb, '{"font":"gowun","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, 4, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('weekday-004', 'ko', '즐거운 목요일', '주말이 가까워지고 있어요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-004', 'en', 'Thankful Thursday', 'The weekend is getting closer.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-004', 'ja', '楽しい木曜日', '週末がもうすぐそこです。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-004', 'zh', '愉快的周四', '周末越来越近了。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-004', 'es', 'Feliz jueves', 'El fin de semana está cada vez más cerca.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-004', 'vi', 'Thứ Năm vui vẻ', 'Cuối tuần đang đến gần rồi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-004', 'pt', 'Feliz quinta-feira', 'O fim de semana está chegando.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-004', 'id', 'Kamis yang ceria', 'Akhir pekan makin dekat.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-004', 'fr', 'Joyeux jeudi', 'Le week-end approche.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-004', 'th', 'วันพฤหัสสดใส', 'ใกล้วันหยุดแล้ว')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-004', 'hi', 'आभार भरा गुरुवार', 'वीकेंड पास आ रहा है।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-004', 'tw', '愉快的週四', '週末越來越近了。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-004', 'de', 'Dankbarer Donnerstag', 'Das Wochenende rückt näher.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-004', 'it', 'Giovedì di gratitudine', 'Il weekend si avvicina.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-004', 'ru', 'Благодарный четверг', 'Выходные всё ближе.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-004', 'tr', 'Şükran dolu perşembe', 'Hafta sonu yaklaşıyor.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-004', 'ms', 'Khamis penuh syukur', 'Hujung minggu semakin dekat.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-004', 'fil', 'Salamat na Huwebes', 'Palapit na ang weekend.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-004', 'bn', 'কৃতজ্ঞতার বৃহস্পতিবার', 'সপ্তাহান্ত ঘনিয়ে আসছে।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-004', 'ar', 'خميس الامتنان', 'نهاية الأسبوع تقترب.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('weekday-004', 'background', null, '/cards/theme-wd-thursday.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('weekday-005', 'weekday', '{"theme":"golden","palette":["#FFF6DC","#F2C14E","#B8860B"],"seed":752305}'::jsonb, '{"font":"jua","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, 5, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('weekday-005', 'ko', '신나는 금요일', '한 주 동안 수고 많으셨어요!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-005', 'en', 'Happy Friday', 'Great job this week!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-005', 'ja', 'わくわく金曜日', '一週間お疲れさまでした！')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-005', 'zh', '开心的周五', '这一周辛苦了！')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-005', 'es', '¡Feliz viernes!', '¡Buen trabajo esta semana!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-005', 'vi', 'Thứ Sáu vui vẻ', 'Một tuần làm việc tuyệt vời!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-005', 'pt', 'Feliz sexta-feira!', 'Ótimo trabalho nesta semana!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-005', 'id', 'Selamat hari Jumat!', 'Kerja bagus minggu ini!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-005', 'fr', 'Joyeux vendredi !', 'Bravo pour cette semaine !')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-005', 'th', 'วันศุกร์แสนสุข', 'สัปดาห์นี้ทำได้ดีมาก')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-005', 'hi', 'शुभ शुक्रवार', 'इस हफ़्ते बहुत अच्छा काम किया!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-005', 'tw', '開心的週五', '這一週辛苦了！')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-005', 'de', 'Schönen Freitag', 'Tolle Arbeit diese Woche!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-005', 'it', 'Buon venerdì', 'Ottimo lavoro questa settimana!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-005', 'ru', 'Счастливой пятницы', 'Отличная работа на этой неделе!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-005', 'tr', 'Hayırlı cumalar', 'Bu hafta harika iş çıkardın!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-005', 'ms', 'Selamat hari Jumaat', 'Kerja yang bagus minggu ini!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-005', 'fil', 'Masayang Biyernes', 'Magaling ang trabaho mo ngayong linggo!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-005', 'bn', 'শুভ শুক্রবার', 'এই সপ্তাহে দারুণ কাজ করেছেন!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-005', 'ar', 'جمعة سعيدة', 'عمل رائع هذا الأسبوع!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('weekday-005', 'background', null, '/cards/theme-wd-friday.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('weekday-006', 'weekday', '{"theme":"animal","palette":["#EAF6FF","#9CC9EE","#5B4636"],"seed":760224}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, 6, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('weekday-006', 'ko', '여유로운 토요일', '편안하고 즐거운 주말 보내세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-006', 'en', 'Relaxing Saturday', 'Enjoy a relaxing weekend.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-006', 'ja', 'ゆったり土曜日', 'のんびり楽しい週末を。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-006', 'zh', '悠闲的周六', '祝你周末轻松愉快。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-006', 'es', 'Sábado de descanso', 'Disfruta un fin de semana relajado.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-006', 'vi', 'Thứ Bảy thư thái', 'Chúc bạn cuối tuần thật thư giãn.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-006', 'pt', 'Sábado de descanso', 'Aproveite um fim de semana relaxante.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-006', 'id', 'Sabtu santai', 'Nikmati akhir pekan yang santai.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-006', 'fr', 'Samedi détente', 'Profitez d’un week-end reposant.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-006', 'th', 'วันเสาร์สบายๆ', 'ขอให้วันหยุดผ่อนคลาย')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-006', 'hi', 'आरामदायक शनिवार', 'सुकून भरे वीकेंड का आनंद लें।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-006', 'tw', '悠閒的週六', '祝你週末輕鬆愉快。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-006', 'de', 'Entspannter Samstag', 'Genieße ein erholsames Wochenende.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-006', 'it', 'Sabato rilassante', 'Goditi un weekend di relax.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-006', 'ru', 'Спокойная суббота', 'Наслаждайтесь расслабляющими выходными.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-006', 'tr', 'Rahat bir cumartesi', 'Dinlendirici bir hafta sonunun tadını çıkar.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-006', 'ms', 'Sabtu yang santai', 'Nikmati hujung minggu yang santai.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-006', 'fil', 'Nakakarelaks na Sabado', 'Mag-enjoy sa nakakarelaks na weekend.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-006', 'bn', 'আরামের শনিবার', 'আরামদায়ক সপ্তাহান্ত উপভোগ করুন।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-006', 'ar', 'سبت هادئ', 'استمتع بعطلة نهاية أسبوع مريحة.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('weekday-006', 'background', null, '/cards/theme-wd-saturday.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('weekday-007', 'weekday', '{"theme":"nature","palette":["#CDEFD8","#7CC49A","#3E8E63"],"seed":768143}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, 0, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('weekday-007', 'ko', '행복한 일요일', '충전하는 일요일 되세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-007', 'en', 'Happy Sunday', 'Recharge and enjoy your Sunday.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-007', 'ja', '幸せな日曜日', 'たっぷり充電できる日曜日を。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-007', 'zh', '幸福的周日', '好好充电，享受周日。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-007', 'es', 'Feliz domingo', 'Recarga energía y disfruta tu domingo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-007', 'vi', 'Chủ Nhật hạnh phúc', 'Nạp lại năng lượng và tận hưởng Chủ Nhật nhé.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-007', 'pt', 'Feliz domingo', 'Recarregue as energias e aproveite o domingo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-007', 'id', 'Minggu bahagia', 'Isi ulang tenaga dan nikmati hari Minggu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-007', 'fr', 'Joyeux dimanche', 'Rechargez vos batteries et profitez de votre dimanche.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-007', 'th', 'วันอาทิตย์แสนสุข', 'ชาร์จพลังและสนุกกับวันอาทิตย์')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('weekday-007', 'hi', 'शुभ रविवार', 'आराम करें और रविवार का मज़ा लें।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
commit;
