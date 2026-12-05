-- HelloCard365 setup 7: card data part 6 of 6 (safe to run again)
begin;
insert into public.card_translations (card_id, language, title, body) values ('holi-009', 'th', 'สีสันแห่งมิตรภาพ', 'ขอให้เรื่องบาดหมางเก่าจางหาย และมิตรภาพสดใส')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('holi-009', 'hi', 'दोस्ती के रंग', 'पुराने गिले-शिकवे मिटें और दोस्ती चमके।')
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
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('eid-010', 'background', null, '/cards/eid-010.webp', 1080, 1080, 'webp', 'final', 'Canva AI (Magic Media)', 'imported 2026-12-05')
  on conflict (card_id, kind, language) do nothing;
commit;
