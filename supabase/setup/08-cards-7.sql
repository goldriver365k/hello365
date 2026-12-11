-- HelloCard365 setup 8: card data part 7 of 9 (safe to run again)
begin;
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
insert into public.card_translations (card_id, language, title, body) values ('christmas-005', 'de', 'Frohe Weihnachten', 'Danke für alles in diesem Jahr.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-005', 'it', 'Buon Natale', 'Grazie per tutto quest’anno.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-005', 'ru', 'С Рождеством', 'Спасибо за всё в этом году.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-005', 'tr', 'Mutlu Noeller', 'Bu yıl her şey için teşekkürler.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-005', 'ms', 'Selamat Hari Krismas', 'Terima kasih untuk segalanya tahun ini.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-005', 'fil', 'Maligayang Pasko', 'Salamat sa lahat ngayong taon.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-005', 'bn', 'শুভ বড়দিন', 'এ বছরের সবকিছুর জন্য ধন্যবাদ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-005', 'ar', 'عيد ميلاد مجيد', 'شكرًا على كل شيء هذا العام.')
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
insert into public.card_translations (card_id, language, title, body) values ('christmas-006', 'de', 'Ein gesegnetes Weihnachtsfest', 'Segen für dich und dein Zuhause.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-006', 'it', 'Un Natale benedetto', 'Benedizioni a te e alla tua casa.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-006', 'ru', 'Благословенного Рождества', 'Благословения вам и вашему дому.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-006', 'tr', 'Bereketli bir Noel', 'Sana ve evine bereket olsun.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-006', 'ms', 'Krismas yang diberkati', 'Keberkatan untuk anda dan rumah anda.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-006', 'fil', 'Isang pinagpalang Pasko', 'Pagpapala para sa iyo at sa tahanan mo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-006', 'bn', 'একটি আশীর্বাদধন্য বড়দিন', 'আপনি ও আপনার ঘরে আশীর্বাদ বর্ষিত হোক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-006', 'ar', 'عيد ميلاد مبارك', 'بركات عليك وعلى بيتك.')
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
insert into public.card_translations (card_id, language, title, body) values ('christmas-007', 'de', 'Weiße Weihnachten', 'Reines Glück soll wie Schnee auf dich fallen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-007', 'it', 'Natale bianco', 'Che la pura felicità scenda come neve.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-007', 'ru', 'Белое Рождество', 'Пусть чистое счастье падает, как снег.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-007', 'tr', 'Beyaz Noel', 'Saf mutluluk kar gibi yağsın.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-007', 'ms', 'Krismas putih', 'Semoga kebahagiaan murni turun seperti salji.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-007', 'fil', 'White Christmas', 'Nawa''y bumagsak ang dalisay na kaligayahan tulad ng niyebe.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-007', 'bn', 'সাদা বড়দিন', 'বিশুদ্ধ সুখ তুষারের মতো ঝরে পড়ুক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-007', 'ar', 'عيد ميلاد أبيض', 'لتهطل عليك السعادة الصافية كالثلج.')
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
insert into public.card_translations (card_id, language, title, body) values ('christmas-008', 'de', 'Ein Weihnachtsgeschenk', 'Du bist das schönste Geschenk für mich.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-008', 'it', 'Un regalo di Natale', 'Sei il regalo più bello per me.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-008', 'ru', 'Рождественский подарок', 'Вы — лучший подарок для меня.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-008', 'tr', 'Bir Noel hediyesi', 'Sen benim için en güzel hediyesin.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-008', 'ms', 'Hadiah Krismas', 'Awak hadiah terbaik untuk saya.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-008', 'fil', 'Isang regalo sa Pasko', 'Ikaw ang pinakamagandang regalo para sa akin.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-008', 'bn', 'বড়দিনের উপহার', 'আপনি আমার কাছে সেরা উপহার।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-008', 'ar', 'هدية العيد', 'أنت أفضل هدية لي.')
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
insert into public.card_translations (card_id, language, title, body) values ('christmas-009', 'de', 'Ein sternenklares Weihnachtsfest', 'Dein Weihnachtsfest soll funkeln wie die Sterne.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-009', 'it', 'Un Natale stellato', 'Che il tuo Natale scintilli come le stelle.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-009', 'ru', 'Звёздное Рождество', 'Пусть ваше Рождество сверкает, как звёзды.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-009', 'tr', 'Yıldızlı bir Noel', 'Noelin yıldızlar gibi parıldasın.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-009', 'ms', 'Krismas yang bertabur bintang', 'Semoga Krismas anda berkilau seperti bintang.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-009', 'fil', 'Paskong puno ng bituin', 'Nawa''y kuminang ang Pasko mo tulad ng mga bituin.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-009', 'bn', 'তারাভরা বড়দিন', 'আপনার বড়দিন তারার মতো ঝলমল করুক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-009', 'ar', 'عيد ميلاد تحت النجوم', 'ليتلألأ عيدك كالنجوم.')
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
insert into public.card_translations (card_id, language, title, body) values ('christmas-010', 'de', 'Weihnachten mit Liebe', 'Ich schicke dies mit all meiner Liebe.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-010', 'it', 'Natale con amore', 'Ti mando questo con tutto il mio amore.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-010', 'ru', 'Рождество с любовью', 'Отправляю это со всей моей любовью.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-010', 'tr', 'Sevgiyle Noel', 'Bunu tüm sevgimle gönderiyorum.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-010', 'ms', 'Krismas dengan kasih sayang', 'Menghantar ini dengan sepenuh kasih sayang.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-010', 'fil', 'Pasko nang may pagmamahal', 'Ipinapadala ko ito nang buong pagmamahal.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-010', 'bn', 'ভালোবাসায় বড়দিন', 'সমস্ত ভালোবাসা দিয়ে এটি পাঠাচ্ছি।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-010', 'ar', 'عيد ميلاد بكل حب', 'أرسل هذا بكل حبي.')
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
insert into public.card_translations (card_id, language, title, body) values ('christmas-011', 'de', 'Schöne Feiertage', 'Hab erholsame und fröhliche Feiertage.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-011', 'it', 'Buone feste', 'Passa feste rilassanti e gioiose.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-011', 'ru', 'Счастливых праздников', 'Желаю спокойных и радостных праздников.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-011', 'tr', 'İyi bayramlar', 'Rahat ve neşeli bir tatil geçir.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-011', 'ms', 'Selamat bercuti', 'Semoga cuti anda santai dan menggembirakan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-011', 'fil', 'Maligayang pista opisyal', 'Magkaroon ng nakakarelaks at masayang bakasyon.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-011', 'bn', 'শুভ ছুটি', 'আরামদায়ক ও আনন্দময় ছুটি কাটুক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-011', 'ar', 'عطلة سعيدة', 'أتمنى لك عطلة مريحة ومبهجة.')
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
insert into public.card_translations (card_id, language, title, body) values ('christmas-012', 'tw', '平安夜快樂', '願你度過一個寧靜祥和的平安夜。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-012', 'de', 'Stille Weihnachtsnacht', 'Hab einen friedlichen, ruhigen Heiligabend.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-012', 'it', 'Silenziosa notte di Natale', 'Passa una vigilia di Natale serena e tranquilla.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-012', 'ru', 'Тихая рождественская ночь', 'Проведите мирный и тихий Сочельник.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-012', 'tr', 'Sessiz Noel gecesi', 'Huzurlu, sakin bir Noel arifesi geçir.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-012', 'ms', 'Malam Krismas yang sunyi', 'Semoga Malam Krismas anda aman dan tenang.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-012', 'fil', 'Tahimik na gabi ng Pasko', 'Magkaroon ng payapa at tahimik na Noche Buena.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-012', 'bn', 'নীরব বড়দিনের রাত', 'শান্ত, নিস্তব্ধ একটি বড়দিনের আগের রাত কাটুক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-012', 'ar', 'ليلة عيد هادئة', 'أتمنى لك ليلة عيد هادئة وسلمية.')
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
insert into public.card_translations (card_id, language, title, body) values ('new-year-021', 'tw', '新年快樂', '2027丁未年，祝你健康幸福。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-021', 'de', 'Frohes neues Jahr', 'Ich wünsche dir Gesundheit und Glück im Jahr 2027, dem Jahr der Ziege.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-021', 'it', 'Buon anno', 'Ti auguro salute e felicità nel 2027, l’anno della Capra.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-021', 'ru', 'С Новым годом', 'Желаю здоровья и счастья в 2027 году, году Козы.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-021', 'tr', 'Mutlu yıllar', 'Keçi Yılı 2027’de sana sağlık ve mutluluk diliyorum.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-021', 'ms', 'Selamat Tahun Baru', 'Mendoakan kesihatan dan kebahagiaan pada 2027, Tahun Kambing.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-021', 'fil', 'Manigong Bagong Taon', 'Nais ko ang kalusugan at kaligayahan mo sa 2027, ang Taon ng Kambing.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-021', 'bn', 'শুভ নববর্ষ', '২০২৭, ছাগলের বছরে আপনার স্বাস্থ্য ও সুখ কামনা করি।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-021', 'ar', 'سنة جديدة سعيدة', 'أتمنى لك الصحة والسعادة في 2027، عام الماعز.')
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
insert into public.card_translations (card_id, language, title, body) values ('new-year-022', 'tw', '2027 新年快樂', '願你新的一年充滿幸福與好運。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-022', 'de', 'Frohes neues Jahr 2027', 'Dein Jahr soll voller Glück und Erfolg sein.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-022', 'it', 'Buon anno 2027', 'Che il tuo anno sia pieno di felicità e fortuna.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-022', 'ru', 'С Новым 2027 годом', 'Пусть ваш год будет полон счастья и удачи.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-022', 'tr', 'Mutlu yıllar 2027', 'Yılın mutluluk ve şansla dolu olsun.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-022', 'ms', 'Selamat Tahun Baru 2027', 'Semoga tahun anda penuh kebahagiaan dan tuah.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-022', 'fil', 'Manigong Bagong Taon 2027', 'Nawa''y puno ng kaligayahan at swerte ang taon mo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-022', 'bn', 'শুভ নববর্ষ ২০২৭', 'আপনার বছর সুখ ও সৌভাগ্যে ভরা হোক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-022', 'ar', 'سنة جديدة سعيدة 2027', 'ليكن عامك مليئًا بالسعادة والحظ.')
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
insert into public.card_translations (card_id, language, title, body) values ('new-year-001', 'tw', '新年快樂', '2027丁未年，祝你在羊年裡幸福滿滿。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-001', 'de', 'Frohes neues Jahr 2027', 'Ich wünsche dir Glück im Jahr der Feuer-Ziege.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-001', 'it', 'Buon anno 2027', 'Ti auguro felicità nell’anno della Capra di Fuoco.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-001', 'ru', 'С Новым 2027 годом', 'Желаю счастья в год Огненной Козы.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-001', 'tr', 'Mutlu yıllar 2027', 'Ateş Keçisi Yılı’nda sana mutluluk diliyorum.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-001', 'ms', 'Selamat Tahun Baru 2027', 'Mendoakan kebahagiaan pada Tahun Kambing Api.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-001', 'fil', 'Manigong Bagong Taon 2027', 'Nais ko ang kaligayahan mo sa Taon ng Fire Goat.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-001', 'bn', 'শুভ নববর্ষ ২০২৭', 'আগুন ছাগলের বছরে আপনার সুখ কামনা করি।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-001', 'ar', 'سنة جديدة سعيدة 2027', 'أتمنى لك السعادة في عام الماعز الناري.')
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
insert into public.card_translations (card_id, language, title, body) values ('new-year-002', 'tw', '紅羊之年', '丁未新年，願你萬事順遂。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-002', 'de', 'Jahr der Feuer-Ziege', 'Möge in diesem Jahr alles reibungslos für dich laufen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-002', 'it', 'Anno della Capra di Fuoco', 'Che quest’anno tutto fili liscio per te.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-002', 'ru', 'Год Огненной Козы', 'Пусть в этом году у вас всё идёт гладко.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-002', 'tr', 'Ateş Keçisi Yılı', 'Bu yıl her şey sana düzgün gitsin.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-002', 'ms', 'Tahun Kambing Api', 'Semoga segalanya lancar untuk anda tahun ini.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-002', 'fil', 'Taon ng Fire Goat', 'Nawa''y maging maayos ang lahat para sa iyo ngayong taon.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-002', 'bn', 'আগুন ছাগলের বছর', 'এ বছর আপনার সবকিছু মসৃণভাবে চলুক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-002', 'ar', 'عام الماعز الناري', 'ليسِر كل شيء على ما يرام هذا العام.')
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
insert into public.card_translations (card_id, language, title, body) values ('new-year-003', 'tw', '恭賀新禧', '祝你新年健康、好運常伴。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-003', 'de', 'Mit Neujahrswünschen', 'Ich wünsche dir Gesundheit und Glück im neuen Jahr.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-003', 'it', 'Con gli auguri di Capodanno', 'Ti auguro salute e fortuna nel nuovo anno.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-003', 'ru', 'С новогодними пожеланиями', 'Желаю здоровья и удачи в новом году.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-003', 'tr', 'Yeni yıl dilekleriyle', 'Yeni yılda sana sağlık ve şans diliyorum.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-003', 'ms', 'Dengan ucapan Tahun Baru', 'Mendoakan kesihatan dan tuah pada tahun baharu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-003', 'fil', 'May mga hiling sa Bagong Taon', 'Nais ko ang kalusugan at swerte mo sa bagong taon.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-003', 'bn', 'নববর্ষের শুভকামনা সহ', 'নতুন বছরে আপনার স্বাস্থ্য ও সৌভাগ্য কামনা করি।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-003', 'ar', 'مع أمنيات العام الجديد', 'أتمنى لك الصحة وحسن الطالع في العام الجديد.')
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
insert into public.card_translations (card_id, language, title, body) values ('new-year-004', 'tw', '充滿希望的新年', '願你的一年像朝陽一樣蒸蒸日上。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-004', 'de', 'Ein hoffnungsvolles neues Jahr', 'Dein Jahr soll so hell aufgehen wie die Morgensonne.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-004', 'it', 'Un anno nuovo pieno di speranza', 'Che il tuo anno sorga luminoso come il sole del mattino.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-004', 'ru', 'Новый год, полный надежд', 'Пусть ваш год взойдёт ярко, как утреннее солнце.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-004', 'tr', 'Umut dolu bir yeni yıl', 'Yılın sabah güneşi gibi parlak doğsun.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-004', 'ms', 'Tahun baharu yang penuh harapan', 'Semoga tahun anda terbit secerah mentari pagi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-004', 'fil', 'Isang bagong taon na puno ng pag-asa', 'Nawa''y sumikat ang taon mo tulad ng araw sa umaga.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-004', 'bn', 'আশাভরা একটি নতুন বছর', 'আপনার বছর সকালের সূর্যের মতো উজ্জ্বলভাবে শুরু হোক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-004', 'ar', 'عام جديد مفعم بالأمل', 'ليشرق عامك ساطعًا كشمس الصباح.')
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
insert into public.card_translations (card_id, language, title, body) values ('new-year-005', 'tw', '2027新年問候', '願你的一年像溫順的小羊一樣平和。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-005', 'de', 'Neujahrsgrüße 2027', 'Dein Jahr soll so friedlich sein wie ein sanftes Lamm.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-005', 'it', 'Auguri di Capodanno 2027', 'Che il tuo anno sia sereno come un tenero agnellino.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-005', 'ru', 'Новогодние поздравления 2027', 'Пусть ваш год будет мирным, как нежный ягнёнок.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-005', 'tr', 'Yeni yıl selamları 2027', 'Yılın yumuşak bir kuzu kadar huzurlu olsun.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-005', 'ms', 'Salam Tahun Baru 2027', 'Semoga tahun anda setenang anak biri-biri yang lembut.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-005', 'fil', 'Bati sa Bagong Taon 2027', 'Nawa''y maging kasingpayapa ng malumanay na tupa ang taon mo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-005', 'bn', 'নববর্ষের শুভেচ্ছা ২০২৭', 'আপনার বছর কোমল মেষশাবকের মতো শান্ত হোক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-005', 'ar', 'تحية العام الجديد 2027', 'ليكن عامك هادئًا كحمل وديع.')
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
insert into public.card_translations (card_id, language, title, body) values ('new-year-006', 'tw', '福氣滿滿', '祝全家新年身體健康。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-006', 'de', 'Viel Segen', 'Gute Gesundheit für deine ganze Familie im neuen Jahr.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-006', 'it', 'Tante benedizioni', 'Buona salute a tutta la tua famiglia nel nuovo anno.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-006', 'ru', 'Много благословений', 'Крепкого здоровья всей вашей семье в новом году.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-006', 'tr', 'Pek çok bereket', 'Yeni yılda tüm ailene sağlık.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-006', 'ms', 'Banyak keberkatan', 'Kesihatan yang baik untuk seluruh keluarga anda pada tahun baharu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-006', 'fil', 'Maraming biyaya', 'Mabuting kalusugan para sa buong pamilya mo sa bagong taon.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-006', 'bn', 'অনেক আশীর্বাদ', 'নতুন বছরে আপনার পুরো পরিবারের সুস্বাস্থ্য কামনা করি।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-006', 'ar', 'بركات كثيرة', 'الصحة الجيدة لعائلتك كلها في العام الجديد.')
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
insert into public.card_translations (card_id, language, title, body) values ('new-year-007', 'tw', '新年心願', '願你所有的夢想都能實現。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-007', 'de', 'Neujahrswünsche', 'Alle deine Träume sollen in diesem Jahr wahr werden.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-007', 'it', 'Auguri di Capodanno', 'Che tutti i tuoi sogni si avverino quest’anno.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-007', 'ru', 'Новогодние пожелания', 'Пусть в этом году сбудутся все ваши мечты.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-007', 'tr', 'Yeni yıl dilekleri', 'Bu yıl tüm hayallerin gerçek olsun.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-007', 'ms', 'Harapan Tahun Baru', 'Semoga semua impian anda menjadi kenyataan tahun ini.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-007', 'fil', 'Mga hiling sa Bagong Taon', 'Nawa''y matupad ang lahat ng pangarap mo ngayong taon.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-007', 'bn', 'নববর্ষের শুভকামনা', 'এ বছর আপনার সব স্বপ্ন পূরণ হোক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-007', 'ar', 'أمنيات العام الجديد', 'لتتحقق كل أحلامك هذا العام.')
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
insert into public.card_translations (card_id, language, title, body) values ('new-year-008', 'tw', '紅羊送福', '願紅羊為你帶來好運。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-008', 'de', 'Die rote Ziege bringt Glück', 'Die rote Ziege soll dir Glück bringen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-008', 'it', 'La capra rossa porta fortuna', 'Che la capra rossa ti porti buona fortuna.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-008', 'ru', 'Красная коза приносит удачу', 'Пусть красная коза принесёт вам удачу.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-008', 'tr', 'Kırmızı keçi şans getirir', 'Kırmızı keçi sana şans getirsin.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-008', 'ms', 'Kambing merah membawa tuah', 'Semoga kambing merah membawa tuah kepada anda.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-008', 'fil', 'Nagdadala ng swerte ang pulang kambing', 'Nawa''y dalhan ka ng pulang kambing ng swerte.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-008', 'bn', 'লাল ছাগল সৌভাগ্য আনে', 'লাল ছাগল আপনার জন্য সৌভাগ্য বয়ে আনুক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-008', 'ar', 'الماعز الأحمر يجلب الحظ', 'ليجلب لك الماعز الأحمر الحظ السعيد.')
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
insert into public.card_translations (card_id, language, title, body) values ('new-year-009', 'tw', '新的一年也在一起', '謝謝你去年的陪伴，今年也請多關照。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-009', 'de', 'Gemeinsam ins neue Jahr', 'Danke für das letzte Jahr – auf dieses!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-009', 'it', 'Insieme nel nuovo anno', 'Grazie per l’anno scorso: a questo!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-009', 'ru', 'Вместе в новом году', 'Спасибо за прошлый год — за этот!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-009', 'tr', 'Yeni yılda birlikte', 'Geçen yıl için teşekkürler — bu yıla!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-009', 'ms', 'Bersama pada tahun baharu', 'Terima kasih untuk tahun lalu — untuk tahun ini!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-009', 'fil', 'Magkasama sa Bagong Taon', 'Salamat sa nakaraang taon — para sa taong ito!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-009', 'bn', 'নতুন বছরে একসঙ্গে', 'গত বছরের জন্য ধন্যবাদ — এই বছরের জন্য শুভকামনা!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-009', 'ar', 'معًا في العام الجديد', 'شكرًا على العام الماضي — وهذا العام لنا معًا.')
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
insert into public.card_translations (card_id, language, title, body) values ('new-year-010', 'tw', '爸媽，新年快樂', '祝你們新的一年健康快樂。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-010', 'de', 'Frohes neues Jahr, Mama und Papa', 'Bleibt im neuen Jahr gesund und glücklich.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-010', 'it', 'Buon anno, mamma e papà', 'State in salute e felici nel nuovo anno.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-010', 'ru', 'С Новым годом, мама и папа', 'Будьте здоровы и счастливы в новом году.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-010', 'tr', 'Mutlu yıllar, anne ve baba', 'Yeni yılda sağlıklı ve mutlu olun.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-010', 'ms', 'Selamat Tahun Baru, ibu dan ayah', 'Kekal sihat dan bahagia pada tahun baharu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-010', 'fil', 'Manigong Bagong Taon, Nanay at Tatay', 'Manatiling malusog at masaya sa bagong taon.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-010', 'bn', 'শুভ নববর্ষ, মা ও বাবা', 'নতুন বছরে সুস্থ ও সুখী থাকুন।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-010', 'ar', 'سنة جديدة سعيدة يا أمي وأبي', 'ابقيا بصحة وسعادة في العام الجديد.')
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
insert into public.card_translations (card_id, language, title, body) values ('new-year-011', 'tw', '新年快樂', '祝你2027年充滿歡笑與喜悅。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-011', 'de', 'Frohes neues Jahr', 'Ich wünsche dir ein 2027 voller Lachen und Freude.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-011', 'it', 'Buon anno', 'Ti auguro un 2027 pieno di risate e gioia.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-011', 'ru', 'С Новым годом', 'Желаю 2027 года, полного смеха и радости.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-011', 'tr', 'Mutlu yıllar', 'Sana kahkaha ve sevinç dolu bir 2027 diliyorum.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-011', 'ms', 'Selamat Tahun Baru', 'Mendoakan 2027 yang penuh ketawa dan kegembiraan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-011', 'fil', 'Manigong Bagong Taon', 'Nais ko ang 2027 na puno ng tawa at saya.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-011', 'bn', 'শুভ নববর্ষ', 'হাসি ও আনন্দে ভরা ২০২৭ কামনা করি।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-011', 'ar', 'سنة جديدة سعيدة', 'أتمنى لك 2027 مليئًا بالضحك والفرح.')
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
insert into public.card_translations (card_id, language, title, body) values ('new-year-012', 'tw', '元旦快樂', '願你的第一天像新年第一縷陽光一樣閃耀。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-012', 'de', 'Neujahrstag', 'Dein erster Tag soll strahlen wie der erste Sonnenaufgang des Jahres.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-012', 'it', 'Il primo giorno dell’anno', 'Che il tuo primo giorno brilli come la prima alba dell’anno.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-012', 'ru', 'Первый день года', 'Пусть ваш первый день сияет, как первый рассвет года.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-012', 'tr', 'Yılbaşı günü', 'İlk günün yılın ilk gün doğumu gibi parlasın.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-012', 'ms', 'Hari Tahun Baru', 'Semoga hari pertama anda bersinar seperti matahari terbit pertama tahun ini.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-012', 'fil', 'Araw ng Bagong Taon', 'Nawa''y kuminang ang unang araw mo tulad ng unang pagsikat ng araw sa taon.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-012', 'bn', 'নববর্ষের প্রথম দিন', 'আপনার প্রথম দিন বছরের প্রথম সূর্যোদয়ের মতো ঝলমল করুক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-012', 'ar', 'رأس السنة', 'ليشرق يومك الأول كأول شروق في العام.')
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
insert into public.card_translations (card_id, language, title, body) values ('new-year-013', 'tw', '萬事如意', '祝你丁未年事事順心。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-013', 'de', 'Möge alles gut gehen', 'In diesem Jahr soll alles nach deinen Wünschen laufen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-013', 'it', 'Che tutto vada bene', 'Che quest’anno tutto vada come desideri.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-013', 'ru', 'Пусть всё получится', 'Пусть в этом году всё идёт по-вашему.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-013', 'tr', 'Her şey yolunda gitsin', 'Bu yıl her şey senin istediğin gibi olsun.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-013', 'ms', 'Semoga semuanya lancar', 'Semoga segalanya berjalan seperti yang anda mahu tahun ini.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-013', 'fil', 'Nawa''y maging maayos ang lahat', 'Nawa''y sumunod sa gusto mo ang lahat ngayong taon.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-013', 'bn', 'সব ঠিকঠাক চলুক', 'এ বছর সবকিছু আপনার মতো হোক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-013', 'ar', 'ليسِر كل شيء على ما يرام', 'ليتحقق لك كل ما تتمناه هذا العام.')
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
insert into public.card_translations (card_id, language, title, body) values ('new-year-014', 'tw', '溫暖的新年', '願你的一年像羊毛一樣柔軟溫暖。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-014', 'de', 'Ein warmes neues Jahr', 'Dein Jahr soll so kuschelig sein wie weiche Wolle.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-014', 'it', 'Un anno nuovo caloroso', 'Che il tuo anno sia accogliente come la lana morbida.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-014', 'ru', 'Тёплый Новый год', 'Пусть ваш год будет уютным, как мягкая шерсть.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-014', 'tr', 'Sıcacık bir yeni yıl', 'Yılın yumuşak yün kadar rahat olsun.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-014', 'ms', 'Tahun baharu yang hangat', 'Semoga tahun anda sesenang bulu yang lembut.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-014', 'fil', 'Isang mainit na Bagong Taon', 'Nawa''y kasing-aliwalas ng malambot na lana ang taon mo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-014', 'bn', 'উষ্ণ একটি নতুন বছর', 'আপনার বছর নরম উলের মতো আরামদায়ক হোক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-014', 'ar', 'عام جديد دافئ', 'ليكن عامك دافئًا كالصوف الناعم.')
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
insert into public.card_translations (card_id, language, title, body) values ('valentines-001', 'tw', '情人節快樂', '願你擁有充滿甜蜜愛意的一天。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-001', 'de', 'Frohen Valentinstag', 'Ich wünsche dir einen Tag voller süßer Liebe.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-001', 'it', 'Buon San Valentino', 'Ti auguro una giornata piena di dolce amore.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-001', 'ru', 'С Днём святого Валентина', 'Желаю вам дня, полного сладкой любви.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-001', 'tr', 'Sevgililer Günün kutlu olsun', 'Sana tatlı aşk dolu bir gün diliyorum.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-001', 'ms', 'Selamat Hari Valentine', 'Mendoakan hari yang penuh cinta manis.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-001', 'fil', 'Maligayang Araw ng mga Puso', 'Nais ko ang araw na puno ng matamis na pag-ibig.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-001', 'bn', 'শুভ ভ্যালেন্টাইনস ডে', 'মিষ্টি ভালোবাসায় ভরা একটি দিন কামনা করি।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-001', 'ar', 'عيد الحب سعيد', 'أتمنى لك يومًا مليئًا بالحب الحلو.')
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
insert into public.card_translations (card_id, language, title, body) values ('valentines-002', 'tw', '我愛你', '因為有你，每天都很幸福。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-002', 'de', 'Ich liebe dich', 'Jeder Tag ist wegen dir glücklich.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-002', 'it', 'Ti amo', 'Ogni giorno è felice grazie a te.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-002', 'ru', 'Я люблю тебя', 'Каждый день счастлив благодаря тебе.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-002', 'tr', 'Seni seviyorum', 'Her gün senin sayende mutlu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-002', 'ms', 'Saya cintakan awak', 'Setiap hari bahagia kerana awak.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-002', 'fil', 'Mahal kita', 'Masaya ang bawat araw dahil sa iyo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-002', 'bn', 'আমি তোমাকে ভালোবাসি', 'তোমার জন্য প্রতিটি দিন সুখের।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-002', 'ar', 'أحبك', 'كل يوم سعيد بفضلك.')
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
insert into public.card_translations (card_id, language, title, body) values ('valentines-003', 'tw', '做我的情人', '把我的心意包進巧克力送給你。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-003', 'de', 'Sei mein Valentin', 'Ich schicke dir mein Herz, in Schokolade verpackt.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-003', 'it', 'Sii il mio Valentino', 'Ti mando il mio cuore avvolto nel cioccolato.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-003', 'ru', 'Будь моим Валентином', 'Посылаю тебе своё сердце в шоколаде.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-003', 'tr', 'Sevgilim ol', 'Kalbimi çikolataya sarıp sana gönderiyorum.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-003', 'ms', 'Jadilah Valentine saya', 'Menghantar hati saya yang dibalut coklat.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-003', 'fil', 'Maging Valentine ko', 'Ipinapadala ko ang puso kong nakabalot sa tsokolate.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-003', 'bn', 'আমার ভ্যালেন্টাইন হও', 'চকলেটে মোড়া আমার হৃদয় তোমাকে পাঠাচ্ছি।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-003', 'ar', 'كن حبيبي', 'أرسل قلبي ملفوفًا بالشوكولاتة.')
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
insert into public.card_translations (card_id, language, title, body) values ('valentines-004', 'tw', '甜蜜的一天', '祝你度過比巧克力還甜的一天。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-004', 'de', 'Ein süßer Tag', 'Hab einen Tag, süßer als Schokolade.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-004', 'it', 'Un giorno dolce', 'Passa una giornata più dolce del cioccolato.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-004', 'ru', 'Сладкий день', 'Пусть день будет слаще шоколада.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-004', 'tr', 'Tatlı bir gün', 'Çikolatadan daha tatlı bir gün geçir.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-004', 'ms', 'Hari yang manis', 'Semoga hari anda lebih manis daripada coklat.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-004', 'fil', 'Isang matamis na araw', 'Magkaroon ng araw na mas matamis pa sa tsokolate.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-004', 'bn', 'একটি মিষ্টি দিন', 'চকলেটের চেয়েও মিষ্টি একটি দিন কাটুক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-004', 'ar', 'يوم حلو', 'ليكن يومك أحلى من الشوكولاتة.')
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
insert into public.card_translations (card_id, language, title, body) values ('valentines-005', 'tw', '感謝有你', '謝謝你一直陪在我身邊。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-005', 'de', 'Für dich, mit Dank', 'Danke, dass du immer an meiner Seite bist.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-005', 'it', 'A te, con gratitudine', 'Grazie di essere sempre al mio fianco.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-005', 'ru', 'Тебе с благодарностью', 'Спасибо, что ты всегда рядом.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-005', 'tr', 'Sana, teşekkürlerle', 'Her zaman yanımda olduğun için teşekkürler.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-005', 'ms', 'Untuk awak, dengan terima kasih', 'Terima kasih kerana sentiasa di sisi saya.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-005', 'fil', 'Para sa iyo, may pasasalamat', 'Salamat sa laging pagiging nasa tabi ko.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-005', 'bn', 'তোমাকে, ধন্যবাদসহ', 'সবসময় আমার পাশে থাকার জন্য ধন্যবাদ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-005', 'ar', 'إليك مع الشكر', 'شكرًا لأنك دائمًا بجانبي.')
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
insert into public.card_translations (card_id, language, title, body) values ('valentines-006', 'tw', '傳遞愛意', '今天是表達心意的日子。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-006', 'de', 'Liebe senden', 'Heute ist der Tag, zu teilen, was im Herzen ist.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-006', 'it', 'Ti mando amore', 'Oggi è il giorno per condividere ciò che hai nel cuore.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-006', 'ru', 'Посылаю любовь', 'Сегодня день, чтобы поделиться тем, что на сердце.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-006', 'tr', 'Sevgi gönderiyorum', 'Bugün kalbindekini paylaşma günü.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-006', 'ms', 'Menghantar kasih sayang', 'Hari ini hari untuk berkongsi isi hati.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-006', 'fil', 'Nagpapadala ng pagmamahal', 'Ngayon ang araw para ibahagi ang laman ng puso mo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-006', 'bn', 'ভালোবাসা পাঠাচ্ছি', 'আজ মনের কথা ভাগ করে নেওয়ার দিন।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-006', 'ar', 'أرسل الحب', 'اليوم يوم مشاركة ما في القلب.')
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
insert into public.card_translations (card_id, language, title, body) values ('valentines-007', 'tw', '永遠在一起', '以後也要一直在一起。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-007', 'de', 'Für immer zusammen', 'Lass uns noch sehr, sehr lange zusammenbleiben.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-007', 'it', 'Per sempre insieme', 'Restiamo insieme per tanto, tanto tempo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-007', 'ru', 'Навсегда вместе', 'Давай будем вместе долго-долго.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-007', 'tr', 'Sonsuza dek birlikte', 'Uzun, uzun süre birlikte kalalım.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-007', 'ms', 'Bersama selamanya', 'Marilah kita bersama untuk masa yang sangat lama.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-007', 'fil', 'Magkasama magpakailanman', 'Manatili tayong magkasama nang napakatagal.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-007', 'bn', 'চিরকাল একসঙ্গে', 'চলো অনেক অনেক দিন একসঙ্গে থাকি।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-007', 'ar', 'معًا إلى الأبد', 'لنبقَ معًا زمنًا طويلًا جدًا.')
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
insert into public.card_translations (card_id, language, title, body) values ('valentines-008', 'tw', '請收下我的心', '小小的禮物裝著大大的心意。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-008', 'de', 'Bitte nimm mein Herz', 'Ein kleines Geschenk mit einem großen Herzen darin.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-008', 'it', 'Ti prego, prendi il mio cuore', 'Un piccolo dono con un grande cuore dentro.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-008', 'ru', 'Прими моё сердце', 'Маленький подарок с большим сердцем внутри.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-008', 'tr', 'Lütfen kalbimi kabul et', 'Büyük bir kalp taşıyan küçük bir hediye.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-008', 'ms', 'Terimalah hati saya', 'Hadiah kecil dengan hati yang besar di dalamnya.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-008', 'fil', 'Pakitanggap ang puso ko', 'Maliit na regalong may malaking puso sa loob.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-008', 'bn', 'আমার হৃদয় গ্রহণ করো', 'বড় হৃদয় ভরা একটি ছোট্ট উপহার।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-008', 'ar', 'خذ قلبي من فضلك', 'هدية صغيرة بقلب كبير بداخلها.')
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
insert into public.card_translations (card_id, language, title, body) values ('valentines-009', 'tw', '友情情人節', '把甜蜜的祝福送給珍貴的朋友。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-009', 'de', 'Ein Valentinsgruß für einen Freund', 'Süße Wünsche an einen lieben Freund.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-009', 'it', 'Un San Valentino per un’amica', 'Dolci auguri a una cara amica.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-009', 'ru', 'Валентинка для друга', 'Сладкие пожелания дорогому другу.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-009', 'tr', 'Bir dost için Sevgililer Günü', 'Sevgili bir dosta tatlı dilekler.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-009', 'ms', 'Valentine untuk sahabat', 'Ucapan manis kepada sahabat tersayang.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-009', 'fil', 'Valentine para sa kaibigan', 'Matatamis na hiling sa mahal na kaibigan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-009', 'bn', 'বন্ধুর জন্য ভ্যালেন্টাইন', 'প্রিয় বন্ধুকে মিষ্টি শুভেচ্ছা।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-009', 'ar', 'عيد حب لصديق', 'أطيب التمنيات لصديق عزيز.')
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
insert into public.card_translations (card_id, language, title, body) values ('valentines-010', 'tw', '你是我的幸福', '因為你，我常常微笑。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-010', 'de', 'Du bist mein Glück', 'Du bringst mich so oft zum Lächeln.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-010', 'it', 'Sei la mia felicità', 'Mi fai sorridere così spesso.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-010', 'ru', 'Ты — моё счастье', 'Ты так часто заставляешь меня улыбаться.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-010', 'tr', 'Sen benim mutluluğumsun', 'Beni çok sık gülümsetiyorsun.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-010', 'ms', 'Awak kebahagiaan saya', 'Awak membuatkan saya tersenyum begitu kerap.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-010', 'fil', 'Ikaw ang kaligayahan ko', 'Madalas mo akong napapangiti.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-010', 'bn', 'তুমি আমার সুখ', 'তুমি আমাকে এত বেশি হাসাও।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-010', 'ar', 'أنت سعادتي', 'تجعلني أبتسم كثيرًا.')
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
insert into public.card_translations (card_id, language, title, body) values ('valentines-011', 'tw', '滿滿的愛', '滿懷愛意送給你。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-011', 'de', 'Valentinsliebe', 'Ich schicke dies mit all meiner Liebe.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-011', 'it', 'Amore di San Valentino', 'Ti mando questo con tutto il mio amore.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-011', 'ru', 'Любовь Валентина', 'Отправляю это со всей моей любовью.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-011', 'tr', 'Sevgililer Günü aşkı', 'Bunu tüm sevgimle gönderiyorum.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-011', 'ms', 'Cinta Valentine', 'Menghantar ini dengan sepenuh kasih sayang.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-011', 'fil', 'Pag-ibig sa Valentine''s', 'Ipinapadala ko ito nang buong pagmamahal.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-011', 'bn', 'ভ্যালেন্টাইনের ভালোবাসা', 'সমস্ত ভালোবাসা দিয়ে এটি পাঠাচ্ছি।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-011', 'ar', 'حب عيد الحب', 'أرسل هذا بكل حبي.')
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
insert into public.card_translations (card_id, language, title, body) values ('valentines-012', 'tw', '初心不變', '就像初次見面那天，依然心動。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-012', 'de', 'Wie am ersten Tag', 'Du lässt mein Herz immer noch höherschlagen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-012', 'it', 'Come il primo giorno', 'Mi fai ancora battere il cuore.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-012', 'ru', 'Как в первый день', 'Ты по-прежнему заставляешь моё сердце трепетать.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-012', 'tr', 'İlk günkü gibi', 'Hâlâ kalbimi çarptırıyorsun.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-012', 'ms', 'Seperti hari pertama', 'Awak masih membuatkan hati saya berdebar.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-012', 'fil', 'Tulad ng unang araw', 'Pinapakislot mo pa rin ang puso ko.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-012', 'bn', 'প্রথম দিনের মতো', 'তুমি এখনও আমার হৃদয় কাঁপিয়ে দাও।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('valentines-012', 'ar', 'كاليوم الأول', 'ما زلت تجعل قلبي يخفق.')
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
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-001', 'tw', '兒童節快樂', '願你永遠開朗健康地成長。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-001', 'de', 'Frohen Kindertag', 'Wachse hell und gesund auf.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-001', 'it', 'Buona giornata dei bambini', 'Cresci luminoso e in salute.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-001', 'ru', 'С Днём защиты детей', 'Расти светлым и здоровым.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-001', 'tr', 'Çocuk Bayramın kutlu olsun', 'Parlak ve sağlıklı büyü.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-001', 'ms', 'Selamat Hari Kanak-kanak', 'Membesarlah dengan ceria dan sihat.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-001', 'fil', 'Maligayang Araw ng mga Bata', 'Lumaking maliwanag at malusog.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-001', 'bn', 'শুভ শিশু দিবস', 'উজ্জ্বল ও সুস্থভাবে বড় হও।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-001', 'ar', 'عيد الطفل سعيد', 'انمُ مشرقًا وبصحة جيدة.')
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
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-002', 'tw', '我家寶貝最棒', '有你在，家裡總是亮堂堂。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-002', 'de', 'Du bist der Beste', 'Du bringst Licht in unser Zuhause.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-002', 'it', 'Sei il migliore', 'Illumini la nostra casa.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-002', 'ru', 'Ты лучше всех', 'Ты освещаешь наш дом.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-002', 'tr', 'Sen en iyisisin', 'Evimizi aydınlatıyorsun.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-002', 'ms', 'Awak yang terbaik', 'Awak menyinari rumah kami.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-002', 'fil', 'Ikaw ang pinakamahusay', 'Pinasisigla mo ang bahay natin.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-002', 'bn', 'তুমিই সেরা', 'তুমি আমাদের ঘর আলোকিত করো।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-002', 'ar', 'أنت الأفضل', 'أنت تضيء بيتنا.')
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
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-003', 'tw', '為夢想加油', '你的每一個夢想，我都支援。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-003', 'de', 'Träum groß', 'Ich feuere jeden deiner Träume an.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-003', 'it', 'Sogna in grande', 'Faccio il tifo per ogni tuo sogno.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-003', 'ru', 'Мечтай по-крупному', 'Я болею за каждую твою мечту.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-003', 'tr', 'Büyük hayal et', 'Her hayalin için tezahürat yapıyorum.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-003', 'ms', 'Bermimpilah besar', 'Saya menyokong setiap impian awak.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-003', 'fil', 'Mangarap nang malaki', 'Sinusuportahan ko ang bawat pangarap mo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-003', 'bn', 'বড় স্বপ্ন দেখো', 'তোমার প্রতিটি স্বপ্নের জন্য আমি শুভকামনা জানাই।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-003', 'ar', 'احلم كبيرًا', 'أشجع كل حلم لديك.')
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
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-004', 'tw', '開心的兒童節', '今天盡情地玩吧！')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-004', 'de', 'Hab heute Spaß', 'Lass uns nach Herzenslust spielen!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-004', 'it', 'Divertiti oggi', 'Giochiamo a più non posso!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-004', 'ru', 'Веселись сегодня', 'Давай играть от души!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-004', 'tr', 'Bugün eğlen', 'Gönlümüzce oynayalım!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-004', 'ms', 'Bergembiralah hari ini', 'Mari bermain sepuas hati!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-004', 'fil', 'Magsaya ngayon', 'Maglaro tayo hanggang gusto natin!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-004', 'bn', 'আজ মজা করো', 'এসো মনের সুখে খেলি!')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-004', 'ar', 'استمتع اليوم', 'لنلعب حتى نشبع!')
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
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-005', 'tw', '給親愛的孫兒', '爺爺奶奶非常愛你。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-005', 'de', 'Für mein liebes Enkelkind', 'Oma und Opa haben dich so lieb.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-005', 'it', 'Al mio caro nipotino', 'I nonni ti vogliono tanto bene.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-005', 'ru', 'Моему дорогому внуку', 'Бабушка и дедушка очень тебя любят.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-005', 'tr', 'Sevgili torunuma', 'Anneanne ve dede seni çok seviyor.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-005', 'ms', 'Untuk cucu kesayangan', 'Nenek dan datuk sangat menyayangi awak.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-005', 'fil', 'Para sa mahal kong apo', 'Mahal na mahal ka ni Lola at Lolo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-005', 'bn', 'আমার প্রিয় নাতি-নাতনিকে', 'দাদু-দিদা তোমাকে অনেক ভালোবাসে।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-005', 'ar', 'إلى حفيدي الحبيب', 'الجدة والجد يحبانك كثيرًا.')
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
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-006', 'tw', '健康成長', '願你長得結實又勇敢。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-006', 'de', 'Werde stark', 'Du sollst stark und mutig aufwachsen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-006', 'it', 'Cresci forte', 'Che tu cresca forte e coraggioso.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-006', 'ru', 'Расти сильным', 'Расти сильным и смелым.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-006', 'tr', 'Güçlü büyü', 'Güçlü ve cesur büyü.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-006', 'ms', 'Membesarlah kuat', 'Semoga awak membesar kuat dan berani.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-006', 'fil', 'Lumaking malakas', 'Lumaki kang malakas at matapang.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-006', 'bn', 'সবল হয়ে বড় হও', 'সবল ও সাহসী হয়ে বড় হও।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-006', 'ar', 'انمُ قويًا', 'لتكبر قويًا وشجاعًا.')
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
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-007', 'tw', '笑容滿滿', '願你今天笑聲不斷。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-007', 'de', 'Voller Lächeln', 'Dein Tag soll voller Lachen sein.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-007', 'it', 'Pieno di sorrisi', 'Che la tua giornata sia piena di risate.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-007', 'ru', 'Полно улыбок', 'Пусть день будет полон смеха.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-007', 'tr', 'Gülümseme dolu', 'Günün kahkahalarla dolsun.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-007', 'ms', 'Penuh senyuman', 'Semoga hari awak penuh ketawa.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-007', 'fil', 'Puno ng ngiti', 'Nawa''y puno ng tawa ang araw mo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-007', 'bn', 'হাসিতে ভরা', 'তোমার দিন হাসিতে ভরা হোক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-007', 'ar', 'مليء بالابتسامات', 'ليمتلئ يومك بالضحك.')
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
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-008', 'tw', '你是寶貝', '你是世界上獨一無二的寶貝。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-008', 'de', 'Du bist kostbar', 'Du bist einzigartig – unser Schatz.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-008', 'it', 'Sei prezioso', 'Sei unico: il nostro tesoro.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-008', 'ru', 'Ты драгоценен', 'Ты один такой — наше сокровище.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-008', 'tr', 'Sen çok değerlisin', 'Tek ve eşsizsin — hazinemizsin.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-008', 'ms', 'Awak berharga', 'Awak yang unik — harta kami.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-008', 'fil', 'Mahalaga ka', 'Natatangi ka — ang kayamanan namin.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-008', 'bn', 'তুমি অমূল্য', 'তুমি অদ্বিতীয় — আমাদের সম্পদ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-008', 'ar', 'أنت ثمين', 'أنت فريد من نوعك — كنزنا.')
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
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-009', 'tw', '快樂兒童節', '一起創造許多快樂的回憶吧。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-009', 'de', 'Ein glücklicher Kindertag', 'Lass uns viele glückliche Erinnerungen schaffen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-009', 'it', 'Una felice giornata dei bambini', 'Creiamo tanti ricordi felici.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-009', 'ru', 'Счастливого Дня защиты детей', 'Давайте создадим много счастливых воспоминаний.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-009', 'tr', 'Mutlu bir Çocuk Bayramı', 'Bol mutlu anı biriktirelim.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-009', 'ms', 'Selamat Hari Kanak-kanak yang bahagia', 'Mari kita cipta banyak kenangan indah.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-009', 'fil', 'Masayang Araw ng mga Bata', 'Gumawa tayo ng maraming masasayang alaala.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-009', 'bn', 'শুভ শিশু দিবস', 'এসো অনেক সুখের স্মৃতি তৈরি করি।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-009', 'ar', 'عيد طفل سعيد', 'لنصنع الكثير من الذكريات السعيدة.')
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
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-010', 'tw', '童心未泯', '今天大人也像孩子一樣快樂。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-010', 'de', 'Jung im Herzen', 'Erwachsene, seid heute so fröhlich wie ein Kind.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-010', 'it', 'Giovane nel cuore', 'Grandi, siate gioiosi come bambini oggi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-010', 'ru', 'Дети в душе', 'Взрослые, будьте сегодня радостными, как дети.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-010', 'tr', 'Kalbi genç kalanlar', 'Büyükler, bugün bir çocuk kadar neşeli olun.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-010', 'ms', 'Muda di hati', 'Orang dewasa, bergembiralah seperti kanak-kanak hari ini.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-010', 'fil', 'Bata sa puso', 'Mga matatanda, maging masaya na parang bata ngayon.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-010', 'bn', 'মনে তরুণ', 'বড়রা, আজ শিশুর মতো আনন্দিত হও।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-010', 'ar', 'شباب القلب', 'أيها الكبار، كونوا اليوم فرحين كالأطفال.')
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
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-011', 'tw', '謝謝你，寶貝', '謝謝你來到我們身邊。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-011', 'de', 'Danke, mein Kind', 'Danke, dass du in unser Leben gekommen bist.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-011', 'it', 'Grazie, figlio mio', 'Grazie di essere entrato nella nostra vita.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-011', 'ru', 'Спасибо, мой ребёнок', 'Спасибо, что пришёл в нашу жизнь.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-011', 'tr', 'Teşekkürler, çocuğum', 'Hayatımıza geldiğin için teşekkürler.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-011', 'ms', 'Terima kasih, anakku', 'Terima kasih kerana hadir dalam hidup kami.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-011', 'fil', 'Salamat, anak ko', 'Salamat sa pagdating sa buhay namin.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-011', 'bn', 'ধন্যবাদ, আমার সন্তান', 'আমাদের জীবনে আসার জন্য ধন্যবাদ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-011', 'ar', 'شكرًا يا ابني', 'شكرًا لأنك دخلت حياتنا.')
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
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-012', 'tw', '愛你比天還高', '愛你比天還高、比地還寬。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-012', 'de', 'Bis zum Mond und zurück', 'Ich hab dich lieb bis zum Mond und zurück.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-012', 'it', 'Fino alla luna e ritorno', 'Ti voglio bene fino alla luna e ritorno.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-012', 'ru', 'До луны и обратно', 'Люблю тебя до луны и обратно.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-012', 'tr', 'Ay’a gidip gelecek kadar', 'Seni Ay’a gidip gelecek kadar seviyorum.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-012', 'ms', 'Ke bulan dan kembali', 'Saya sayang awak ke bulan dan kembali.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-012', 'fil', 'Hanggang buwan at pabalik', 'Mahal kita hanggang buwan at pabalik.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-012', 'bn', 'চাঁদ পর্যন্ত গিয়ে ফিরে আসা', 'আমি তোমাকে চাঁদ পর্যন্ত গিয়ে ফিরে আসা পর্যন্ত ভালোবাসি।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('childrens-day-012', 'ar', 'حتى القمر والعودة', 'أحبك حتى القمر والعودة.')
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
insert into public.card_translations (card_id, language, title, body) values ('christmas-013', 'tw', '聖誕老人要來了', '願善良的你收到滿滿的幸福禮物。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-013', 'de', 'Der Weihnachtsmann kommt', 'Schöne Geschenke sollen den Weg zu dir finden.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-013', 'it', 'Arriva Babbo Natale', 'Che felici regali trovino la strada fino a te.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-013', 'ru', 'Приходит Дед Мороз', 'Пусть счастливые подарки найдут дорогу к вам.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-013', 'tr', 'Noel Baba geliyor', 'Mutlu hediyeler sana ulaşsın.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-013', 'ms', 'Santa akan datang', 'Semoga hadiah bahagia menemui jalan kepada anda.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-013', 'fil', 'Parating na si Santa', 'Nawa''y mahanap ng masasayang regalo ang daan papunta sa iyo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-013', 'bn', 'সান্তা আসছে', 'সুখের উপহার আপনার কাছে পথ খুঁজে নিক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-013', 'ar', 'بابا نويل قادم', 'لتجد الهدايا السعيدة طريقها إليك.')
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
insert into public.card_translations (card_id, language, title, body) values ('christmas-014', 'tw', '溫馨的聖誕節', '願你的聖誕像壁爐一樣溫暖。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-014', 'de', 'Ein gemütliches Weihnachtsfest', 'Hab ein Weihnachtsfest so warm wie ein Kamin.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-014', 'it', 'Un Natale accogliente', 'Passa un Natale caldo come un camino.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-014', 'ru', 'Уютное Рождество', 'Проведите Рождество, тёплое, как камин.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-014', 'tr', 'Sıcacık bir Noel', 'Şömine kadar sıcak bir Noel geçir.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-014', 'ms', 'Krismas yang selesa', 'Semoga Krismas anda sehangat pendiangan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-014', 'fil', 'Isang maaliwalas na Pasko', 'Magkaroon ng Paskong kasing-init ng pugon.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-014', 'bn', 'আরামদায়ক বড়দিন', 'অগ্নিকুণ্ডের মতো উষ্ণ একটি বড়দিন কাটান।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-014', 'ar', 'عيد ميلاد دافئ', 'ليكن عيدك دافئًا كالمدفأة.')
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
insert into public.card_translations (card_id, language, title, body) values ('christmas-015', 'tw', '甜蜜的聖誕節', '願你的一天像餅乾一樣甜蜜。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-015', 'de', 'Ein süßes Weihnachtsfest', 'Dein Tag soll so süß sein wie Weihnachtsplätzchen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-015', 'it', 'Un dolce Natale', 'Che la tua giornata sia dolce come i biscotti di Natale.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-015', 'ru', 'Сладкое Рождество', 'Пусть ваш день будет сладок, как рождественское печенье.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-015', 'tr', 'Tatlı bir Noel', 'Günün Noel kurabiyeleri kadar tatlı olsun.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-015', 'ms', 'Krismas yang manis', 'Semoga hari anda semanis biskut Krismas.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-015', 'fil', 'Isang matamis na Pasko', 'Nawa''y kasingtamis ng mga Christmas cookie ang araw mo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-015', 'bn', 'মিষ্টি বড়দিন', 'আপনার দিন বড়দিনের কুকির মতো মিষ্টি হোক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-015', 'ar', 'عيد ميلاد حلو', 'ليكن يومك حلوًا كبسكويت العيد.')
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
insert into public.card_translations (card_id, language, title, body) values ('christmas-016', 'tw', '像雪人一樣微笑', '願你的笑容像白雪一樣燦爛。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-016', 'de', 'Lächle wie ein Schneemann', 'Deine Tage sollen voller strahlender Lächeln sein.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-016', 'it', 'Sorridi come un pupazzo di neve', 'Che i tuoi giorni siano pieni di sorrisi luminosi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-016', 'ru', 'Улыбайтесь, как снеговик', 'Пусть ваши дни будут полны ярких улыбок.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-016', 'tr', 'Kardan adam gibi gülümse', 'Günlerin parlak gülümsemelerle dolsun.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-016', 'ms', 'Tersenyumlah seperti orang salji', 'Semoga hari-hari anda penuh senyuman ceria.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-016', 'fil', 'Ngumiti tulad ng taong niyebe', 'Nawa''y puno ng maliliwanag na ngiti ang mga araw mo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-016', 'bn', 'তুষারমানবের মতো হাসুন', 'আপনার দিনগুলো উজ্জ্বল হাসিতে ভরা হোক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-016', 'ar', 'ابتسم كرجل الثلج', 'لتمتلئ أيامك بالابتسامات المشرقة.')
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
insert into public.card_translations (card_id, language, title, body) values ('christmas-017', 'tw', '在一起的幸福聖誕', '謝謝你一直在我身邊。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-017', 'de', 'Glücklich, zusammen zu sein', 'Danke, dass du an meiner Seite bist.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-017', 'it', 'Felici di stare insieme', 'Grazie di essere al mio fianco.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-017', 'ru', 'Счастливы быть вместе', 'Спасибо, что вы рядом.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-017', 'tr', 'Birlikte olmak mutluluk', 'Yanımda olduğun için teşekkürler.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-017', 'ms', 'Gembira bersama', 'Terima kasih kerana berada di sisi saya.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-017', 'fil', 'Masaya kapag magkasama', 'Salamat sa pagiging nasa tabi ko.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-017', 'bn', 'একসঙ্গে থাকতে পেরে সুখী', 'আমার পাশে থাকার জন্য ধন্যবাদ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-017', 'ar', 'سعيد بوجودنا معًا', 'شكرًا لأنك بجانبي.')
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
insert into public.card_translations (card_id, language, title, body) values ('christmas-018', 'tw', '平安的聖誕節', '願世界和平，願你心中充滿喜悅。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-018', 'de', 'Frieden auf Erden', 'Frieden für die Welt und Freude für dein Herz.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-018', 'it', 'Pace sulla terra', 'Pace al mondo e gioia al tuo cuore.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-018', 'ru', 'Мир на земле', 'Мир всему миру и радость вашему сердцу.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-018', 'tr', 'Dünyada barış', 'Dünyaya barış, kalbine sevinç.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-018', 'ms', 'Keamanan di bumi', 'Keamanan untuk dunia dan kegembiraan untuk hati anda.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-018', 'fil', 'Kapayapaan sa lupa', 'Kapayapaan sa mundo at saya sa puso mo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-018', 'bn', 'পৃথিবীতে শান্তি', 'বিশ্বে শান্তি আর আপনার হৃদয়ে আনন্দ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-018', 'ar', 'السلام على الأرض', 'السلام للعالم والفرح لقلبك.')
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
insert into public.card_translations (card_id, language, title, body) values ('christmas-019', 'tw', '閃閃發光的聖誕', '願你的日子像聖誕樹的燈光一樣閃亮。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-019', 'de', 'Ein funkelndes Weihnachtsfest', 'Deine Tage sollen funkeln wie Lichter am Baum.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-019', 'it', 'Un Natale scintillante', 'Che i tuoi giorni brillino come le luci dell’albero.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-019', 'ru', 'Сверкающее Рождество', 'Пусть ваши дни мерцают, как огни на ёлке.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-019', 'tr', 'Pırıl pırıl bir Noel', 'Günlerin ağaç ışıkları gibi parıldasın.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-019', 'ms', 'Krismas yang berkelip', 'Semoga hari-hari anda berkelip seperti lampu pokok.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-019', 'fil', 'Isang kumikislap na Pasko', 'Nawa''y kumislap ang mga araw mo tulad ng mga ilaw sa puno.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-019', 'bn', 'ঝিকমিক বড়দিন', 'গাছের আলোর মতো আপনার দিনগুলো ঝিকমিক করুক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-019', 'ar', 'عيد ميلاد متلألئ', 'لتتلألأ أيامك كأضواء الشجرة.')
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
insert into public.card_translations (card_id, language, title, body) values ('christmas-020', 'tw', '祝你聖誕快樂', '願你的聖誕充滿歡笑和歌聲。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-020', 'de', 'Fröhliche Weihnachten', 'Genieße ein Weihnachtsfest voller Lachen und Lieder.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-020', 'it', 'Buon Natale a te', 'Goditi un Natale pieno di risate e canti.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-020', 'ru', 'Весёлого Рождества', 'Наслаждайтесь Рождеством, полным смеха и песен.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-020', 'tr', 'Neşeli bir Noel geçir', 'Kahkaha ve şarkılarla dolu bir Noel yaşa.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-020', 'ms', 'Selamat Hari Krismas', 'Nikmati Krismas yang penuh ketawa dan lagu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-020', 'fil', 'Maligayang Pasko sa iyo', 'Mag-enjoy sa Paskong puno ng tawa at awit.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-020', 'bn', 'শুভ বড়দিন কাটুক', 'হাসি ও গানে ভরা একটি বড়দিন উপভোগ করুন।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('christmas-020', 'ar', 'عيد ميلاد مجيد', 'استمتع بعيد مليء بالضحك والأناشيد.')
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
insert into public.card_translations (card_id, language, title, body) values ('new-year-015', 'tw', '新年第一縷陽光', '願你的新年像初升的太陽一樣充滿力量。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-015', 'de', 'Der erste Sonnenaufgang', 'Dein Jahr soll so kraftvoll beginnen wie die aufgehende Sonne.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-015', 'it', 'La prima alba', 'Che il tuo anno inizi forte come il sole che sorge.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-015', 'ru', 'Первый рассвет', 'Пусть ваш год начнётся таким же сильным, как восходящее солнце.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-015', 'tr', 'İlk gün doğumu', 'Yılın doğan güneş kadar güçlü başlasın.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-015', 'ms', 'Matahari terbit pertama', 'Semoga tahun anda bermula sekuat matahari yang terbit.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-015', 'fil', 'Ang unang pagsikat ng araw', 'Nawa''y magsimula ang taon mo nang kasinglakas ng sumisikat na araw.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-015', 'bn', 'প্রথম সূর্যোদয়', 'উদীয়মান সূর্যের মতো শক্তিশালীভাবে আপনার বছর শুরু হোক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('new-year-015', 'ar', 'أول شروق', 'ليبدأ عامك قويًا كالشمس الطالعة.')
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
commit;
