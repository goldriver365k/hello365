-- HelloCard365 setup 6: card data part 5 of 10 (safe to run again)
begin;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-004', 'tw', '對月許願', '向圓月許願，願你夢想成真。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-004', 'de', 'Wünsch dir was vom Mond', 'Beim Vollmond wünsche ich mir, dass deine Träume wahr werden.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-004', 'it', 'Esprimi un desiderio alla luna', 'Esprimo un desiderio alla luna piena perché i tuoi sogni si avverino.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-004', 'ru', 'Загадай желание на луну', 'Загадываю желание на полную луну, чтобы твои мечты сбылись.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-004', 'tr', 'Ay’a dilek tut', 'Dolunaya hayallerinin gerçek olması için dilek tutuyorum.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-004', 'ms', 'Buat hajat pada bulan', 'Berhajat pada bulan purnama agar impian anda menjadi kenyataan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-004', 'fil', 'Humiling sa buwan', 'Humihiling ako sa bilog na buwan na matupad ang mga pangarap mo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-004', 'bn', 'চাঁদের কাছে ইচ্ছা করো', 'পূর্ণিমার চাঁদের কাছে তোমার স্বপ্ন পূরণের প্রার্থনা করছি।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-004', 'ar', 'تمنَّ أمنية للقمر', 'أتمنى للقمر المكتمل أن تتحقق أحلامك.')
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
insert into public.card_translations (card_id, language, title, body) values ('chuseok-005', 'de', 'Ein reichhaltiges Fest', 'Dein Herz soll an diesen Feiertagen erfüllt sein.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-005', 'it', 'Una festa abbondante', 'Che il tuo cuore sia colmo in queste feste.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-005', 'ru', 'Щедрый праздник', 'Пусть ваше сердце будет полно в эти дни.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-005', 'tr', 'Bereketli bir bayram', 'Bu tatilde kalbin dolu olsun.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-005', 'ms', 'Cuti yang melimpah', 'Semoga hati anda penuh pada cuti ini.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-005', 'fil', 'Isang masaganang bakasyon', 'Nawa''y puno ang puso mo ngayong bakasyon.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-005', 'bn', 'প্রাচুর্যের একটি ছুটি', 'এই ছুটিতে আপনার মন পূর্ণ থাকুক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-005', 'ar', 'عطلة وافرة', 'ليمتلئ قلبك في هذه العطلة.')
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
insert into public.card_translations (card_id, language, title, body) values ('chuseok-006', 'de', 'Gute Heimreise', 'Reise sicher und genieße die Zeit zu Hause.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-006', 'it', 'Buon viaggio verso casa', 'Viaggia in sicurezza e goditi il tempo a casa.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-006', 'ru', 'Счастливой дороги домой', 'Путешествуйте безопасно и наслаждайтесь временем дома.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-006', 'tr', 'Eve güvenli yolculuklar', 'Güvenle yolculuk et ve evde vaktin tadını çıkar.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-006', 'ms', 'Selamat pulang ke kampung', 'Berjalan selamat dan nikmati masa di kampung.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-006', 'fil', 'Ligtas na biyahe pauwi', 'Mag-ingat sa biyahe at mag-enjoy sa oras sa bahay.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-006', 'bn', 'নিরাপদে বাড়ি ফিরুন', 'নিরাপদে যাত্রা করুন আর বাড়িতে সময় উপভোগ করুন।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-006', 'ar', 'رحلة آمنة إلى الديار', 'سافر بأمان واستمتع بوقتك في البيت.')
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
insert into public.card_translations (card_id, language, title, body) values ('chuseok-007', 'de', 'Eine dankbare Ernte', 'Feiertage, um für die Gaben dieses Jahres dankbar zu sein.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-007', 'it', 'Un raccolto di gratitudine', 'Una festa per essere grati delle benedizioni di quest’anno.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-007', 'ru', 'Благодарный урожай', 'Праздник, чтобы поблагодарить за дары этого года.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-007', 'tr', 'Şükran dolu bir hasat', 'Bu yılın nimetleri için şükretme zamanı.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-007', 'ms', 'Tuaian yang disyukuri', 'Cuti untuk bersyukur atas rezeki tahun ini.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-007', 'fil', 'Isang pasasalamat sa ani', 'Isang bakasyon para magpasalamat sa mga biyaya ngayong taon.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-007', 'bn', 'কৃতজ্ঞতার ফসল', 'এ বছরের আশীর্বাদের জন্য কৃতজ্ঞ হওয়ার একটি ছুটি।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-007', 'ar', 'حصاد ممتن', 'عطلة لنشكر على بركات هذا العام.')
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
insert into public.card_translations (card_id, language, title, body) values ('chuseok-008', 'de', 'Hell wie das Mondlicht', 'Deine Tage sollen so hell leuchten wie der Erntemond.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-008', 'it', 'Luminoso come il chiaro di luna', 'Che i tuoi giorni brillino come la luna del raccolto.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-008', 'ru', 'Ярко, как лунный свет', 'Пусть ваши дни сияют, как луна урожая.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-008', 'tr', 'Ay ışığı kadar parlak', 'Günlerin hasat ayı kadar parlasın.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-008', 'ms', 'Secerah cahaya bulan', 'Semoga hari-hari anda bersinar secerah bulan menuai.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-008', 'fil', 'Maliwanag tulad ng liwanag ng buwan', 'Nawa''y kuminang ang mga araw mo tulad ng harvest moon.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-008', 'bn', 'চাঁদের আলোর মতো উজ্জ্বল', 'আপনার দিনগুলো ফসলের চাঁদের মতো ঝলমল করুক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('chuseok-008', 'ar', 'مشرق كضوء القمر', 'لتتلألأ أيامك كقمر الحصاد.')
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
insert into public.card_translations (card_id, language, title, body) values ('parents-day-001', 'de', 'Danke, Mama und Papa', 'Die Liebe, die mich großgezogen hat, werde ich nie vergessen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-001', 'it', 'Grazie, mamma e papà', 'Non dimenticherò mai l’amore che mi ha cresciuto.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-001', 'ru', 'Спасибо, мама и папа', 'Я никогда не забуду любовь, что вырастила меня.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-001', 'tr', 'Teşekkürler, anne ve baba', 'Beni büyüten sevgiyi asla unutmayacağım.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-001', 'ms', 'Terima kasih, ibu dan ayah', 'Saya tidak akan melupakan kasih yang membesarkan saya.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-001', 'fil', 'Salamat, Nanay at Tatay', 'Hindi ko malilimutan ang pagmamahal na nagpalaki sa akin.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-001', 'bn', 'ধন্যবাদ, মা ও বাবা', 'যে ভালোবাসা আমাকে বড় করেছে তা আমি কখনও ভুলব না।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-001', 'ar', 'شكرًا يا أمي وأبي', 'لن أنسى الحب الذي ربّاني.')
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
insert into public.card_translations (card_id, language, title, body) values ('parents-day-002', 'de', 'Für meine lieben Eltern', 'Bleibt gesund und noch viele Jahre bei mir.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-002', 'it', 'Ai miei cari genitori', 'State in salute e restate con me per tanti anni.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-002', 'ru', 'Моим дорогим родителям', 'Будьте здоровы и оставайтесь со мной много лет.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-002', 'tr', 'Sevgili anne babama', 'Sağlıklı kalın ve uzun yıllar benimle olun.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-002', 'ms', 'Untuk ibu bapa tersayang', 'Kekal sihat dan bersama saya untuk bertahun-tahun.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-002', 'fil', 'Para sa mahal kong mga magulang', 'Manatili kayong malusog at kasama ko sa maraming taon.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-002', 'bn', 'আমার প্রিয় বাবা-মাকে', 'সুস্থ থাকুন আর অনেক বছর আমার সঙ্গে থাকুন।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-002', 'ar', 'إلى والديّ الحبيبين', 'ابقيا بصحة جيدة ومعي سنوات طويلة.')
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
insert into public.card_translations (card_id, language, title, body) values ('parents-day-003', 'de', 'Ich hab dich lieb, Mama', 'Deine warme Liebe ist meine Kraft.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-003', 'it', 'Ti voglio bene, mamma', 'Il tuo caldo amore è la mia forza.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-003', 'ru', 'Люблю тебя, мама', 'Твоя тёплая любовь — моя сила.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-003', 'tr', 'Seni seviyorum, anne', 'Sıcak sevgin benim gücüm.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-003', 'ms', 'Saya sayang ibu', 'Kasih sayang ibu yang hangat ialah kekuatan saya.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-003', 'fil', 'Mahal kita, Nanay', 'Ang mainit mong pagmamahal ang lakas ko.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-003', 'bn', 'মা, তোমাকে ভালোবাসি', 'তোমার উষ্ণ ভালোবাসাই আমার শক্তি।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-003', 'ar', 'أحبك يا أمي', 'حبك الدافئ هو قوتي.')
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
insert into public.card_translations (card_id, language, title, body) values ('parents-day-004', 'de', 'Danke, Papa', 'Ich bin so glücklich, dich immer an meiner Seite zu haben.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-004', 'it', 'Grazie, papà', 'Sono così felice di averti sempre al mio fianco.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-004', 'ru', 'Спасибо, папа', 'Я так счастлив, что ты всегда рядом.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-004', 'tr', 'Teşekkürler, baba', 'Seni her zaman yanımda bulduğum için çok mutluyum.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-004', 'ms', 'Terima kasih, ayah', 'Saya sangat bahagia ayah sentiasa di sisi saya.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-004', 'fil', 'Salamat, Tatay', 'Napakasaya kong lagi kitang nasa tabi ko.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-004', 'bn', 'ধন্যবাদ, বাবা', 'তোমাকে সবসময় পাশে পেয়ে আমি খুবই সুখী।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-004', 'ar', 'شكرًا يا أبي', 'أنا سعيد جدًا بوجودك دائمًا بجانبي.')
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
insert into public.card_translations (card_id, language, title, body) values ('parents-day-005', 'de', 'Eine Nelke für dich', 'Meine Dankbarkeit, in eine einzige Blume gepackt.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-005', 'it', 'Un garofano per te', 'La mia gratitudine, racchiusa in un solo fiore.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-005', 'ru', 'Гвоздика для вас', 'Моя благодарность, завёрнутая в один цветок.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-005', 'tr', 'Sana bir karanfil', 'Minnettarlığım tek bir çiçeğe sarılı.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-005', 'ms', 'Sekuntum anyelir untuk anda', 'Rasa syukur saya, dibungkus dalam sekuntum bunga.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-005', 'fil', 'Isang carnation para sa iyo', 'Ang pasasalamat ko, nakabalot sa isang bulaklak.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-005', 'bn', 'আপনার জন্য একটি কার্নেশন', 'আমার কৃতজ্ঞতা একটি ফুলে মোড়ানো।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-005', 'ar', 'قرنفلة لك', 'امتناني، ملفوف في زهرة واحدة.')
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
insert into public.card_translations (card_id, language, title, body) values ('parents-day-006', 'de', 'Bleibt gesund, Mama und Papa', 'Ich bete immer für eure Gesundheit und euer Glück.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-006', 'it', 'State bene, mamma e papà', 'Prego sempre per la vostra salute e felicità.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-006', 'ru', 'Будьте здоровы, мама и папа', 'Всегда молюсь о вашем здоровье и счастье.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-006', 'tr', 'Sağlıklı kalın, anne ve baba', 'Sağlığınız ve mutluluğunuz için hep dua ediyorum.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-006', 'ms', 'Kekal sihat, ibu dan ayah', 'Sentiasa mendoakan kesihatan dan kebahagiaan ibu dan ayah.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-006', 'fil', 'Manatiling malusog, Nanay at Tatay', 'Lagi akong nananalangin para sa kalusugan at kaligayahan ninyo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-006', 'bn', 'সুস্থ থাকুন, মা ও বাবা', 'আপনাদের স্বাস্থ্য ও সুখের জন্য আমি সবসময় প্রার্থনা করি।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-006', 'ar', 'ابقيا بصحة جيدة يا أمي وأبي', 'أدعو دائمًا لصحتكما وسعادتكما.')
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
insert into public.card_translations (card_id, language, title, body) values ('parents-day-007', 'de', 'Danke, Mutter', 'Die Liebe einer Mutter ist das größte Geschenk der Welt.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-007', 'it', 'Grazie, mamma', 'L’amore di una madre è il dono più grande del mondo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-007', 'ru', 'Спасибо, мама', 'Любовь матери — величайший дар на свете.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-007', 'tr', 'Teşekkürler, anne', 'Annenin sevgisi dünyanın en büyük hediyesidir.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-007', 'ms', 'Terima kasih, ibu', 'Kasih ibu ialah hadiah terbesar di dunia.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-007', 'fil', 'Salamat, Ina', 'Ang pagmamahal ng ina ang pinakamalaking regalo sa mundo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-007', 'bn', 'ধন্যবাদ, মা', 'মায়ের ভালোবাসা পৃথিবীর সবচেয়ে বড় উপহার।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-007', 'ar', 'شكرًا يا أمي', 'حب الأم أعظم هدية في العالم.')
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
insert into public.card_translations (card_id, language, title, body) values ('parents-day-008', 'de', 'Danke, Vater', 'Danke für deine stille, beständige Liebe.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-008', 'it', 'Grazie, papà', 'Grazie per il tuo amore silenzioso e costante.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-008', 'ru', 'Спасибо, отец', 'Спасибо за вашу тихую, неизменную любовь.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-008', 'tr', 'Teşekkürler, baba', 'Sessiz ve istikrarlı sevgin için teşekkürler.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-008', 'ms', 'Terima kasih, ayah', 'Terima kasih atas kasih sayang ayah yang tenang dan tetap.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-008', 'fil', 'Salamat, Ama', 'Salamat sa tahimik at matatag mong pagmamahal.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-008', 'bn', 'ধন্যবাদ, বাবা', 'আপনার নীরব, অবিচল ভালোবাসার জন্য ধন্যবাদ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-008', 'ar', 'شكرًا يا أبي', 'شكرًا لحبك الهادئ الثابت.')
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
insert into public.card_translations (card_id, language, title, body) values ('parents-day-009', 'de', 'Immer dankbar', 'Ich sage es nicht oft, aber ich bin immer dankbar.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-009', 'it', 'Sempre grato', 'Non lo dico spesso, ma sono sempre grato.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-009', 'ru', 'Всегда благодарен', 'Я не часто говорю об этом, но всегда благодарен.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-009', 'tr', 'Hep minnettarım', 'Sık söylemem ama her zaman minnettarım.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-009', 'ms', 'Sentiasa bersyukur', 'Saya jarang menyebutnya, tetapi saya sentiasa bersyukur.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-009', 'fil', 'Laging nagpapasalamat', 'Hindi ko madalas sabihin, pero lagi akong nagpapasalamat.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-009', 'bn', 'সবসময় কৃতজ্ঞ', 'প্রায়ই বলি না, কিন্তু আমি সবসময় কৃতজ্ঞ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-009', 'ar', 'دائمًا ممتن', 'لا أقولها كثيرًا، لكنني ممتن دائمًا.')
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
insert into public.card_translations (card_id, language, title, body) values ('parents-day-010', 'de', 'Ich mache euch stolz', 'Ich besuche euch öfter und bringe euch zum Lächeln.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-010', 'it', 'Vi renderò orgogliosi', 'Verrò a trovarvi più spesso e vi farò sorridere.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-010', 'ru', 'Я оправдаю ваши надежды', 'Буду навещать чаще и радовать вас.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-010', 'tr', 'Sizi gururlandıracağım', 'Sizi daha sık ziyaret edip yüzünüzü güldüreceğim.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-010', 'ms', 'Saya akan membanggakan anda', 'Saya akan lebih kerap melawat dan membuat anda tersenyum.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-010', 'fil', 'Ipagmamalaki ko kayo', 'Mas madalas akong bibisita at pangingitiin ko kayo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-010', 'bn', 'আমি আপনাদের গর্বিত করব', 'আমি আরও বেশি দেখা করতে আসব আর আপনাদের হাসাব।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('parents-day-010', 'ar', 'سأجعلكما فخورين', 'سأزوركما أكثر وأرسم البسمة على وجهيكما.')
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
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-001', 'de', 'Danke, Lehrerin und Lehrer', 'Dank dir bin ich heute, wer ich bin.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-001', 'it', 'Grazie, maestro', 'Grazie a te sono quello che sono oggi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-001', 'ru', 'Спасибо, учитель', 'Благодаря вам я стал тем, кто я есть.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-001', 'tr', 'Teşekkürler, öğretmenim', 'Sayenizde bugün olduğum kişi oldum.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-001', 'ms', 'Terima kasih, cikgu', 'Berkat cikgu, saya menjadi diri saya hari ini.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-001', 'fil', 'Salamat, Guro', 'Dahil sa iyo, naging ako kung sino ako ngayon.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-001', 'bn', 'ধন্যবাদ, শিক্ষক', 'আপনার জন্যই আমি আজ যা হয়েছি।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-001', 'ar', 'شكرًا يا معلمي', 'بفضلك أصبحت ما أنا عليه اليوم.')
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
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-002', 'de', 'Für meinen verehrten Lehrer', 'Alles, was du mir beigebracht hast, bewahre ich im Herzen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-002', 'it', 'Al mio rispettato insegnante', 'Custodirò nel cuore tutto ciò che mi hai insegnato.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-002', 'ru', 'Моему уважаемому учителю', 'Всё, чему вы меня научили, я сохраню в сердце.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-002', 'tr', 'Saygıdeğer öğretmenime', 'Bana öğrettiğiniz her şeyi kalbimde saklayacağım.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-002', 'ms', 'Kepada guru yang saya hormati', 'Saya akan simpan segala yang cikgu ajar di dalam hati.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-002', 'fil', 'Para sa aking iginagalang na guro', 'Itatago ko sa puso ko ang lahat ng itinuro mo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-002', 'bn', 'আমার শ্রদ্ধেয় শিক্ষককে', 'আপনি যা শিখিয়েছেন সবই আমি হৃদয়ে রাখব।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-002', 'ar', 'إلى معلمي الموقر', 'سأحتفظ بكل ما علمتني إياه في قلبي.')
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
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-003', 'de', 'Vielen herzlichen Dank', 'Von Herzen Dank für deinen warmherzigen Unterricht.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-003', 'it', 'Grazie di cuore', 'Grazie sincere per il tuo insegnamento caloroso.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-003', 'ru', 'Большое спасибо', 'Сердечно благодарю за ваше тёплое обучение.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-003', 'tr', 'Çok teşekkürler', 'Sıcak öğretiminiz için içten teşekkürler.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-003', 'ms', 'Terima kasih banyak-banyak', 'Terima kasih dari lubuk hati atas ajaran cikgu yang penuh kasih.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-003', 'fil', 'Maraming salamat', 'Taos-pusong pasasalamat sa mainit mong pagtuturo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-003', 'bn', 'অনেক ধন্যবাদ', 'আপনার উষ্ণ শিক্ষার জন্য আন্তরিক ধন্যবাদ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-003', 'ar', 'شكرًا جزيلًا', 'شكرًا من القلب على تعليمك الدافئ.')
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
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-004', 'de', 'Bleib gesund, Lehrer', 'Ich wünsche dir Gesundheit und Glück.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-004', 'it', 'Stia bene, professore', 'Le auguro buona salute e felicità.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-004', 'ru', 'Будьте здоровы, учитель', 'Желаю вам здоровья и счастья.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-004', 'tr', 'Sağlıkla kalın, öğretmenim', 'Size sağlık ve mutluluk diliyorum.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-004', 'ms', 'Semoga sihat, cikgu', 'Mendoakan cikgu sihat dan bahagia.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-004', 'fil', 'Manatiling malusog, Guro', 'Nais ko ang mabuting kalusugan at kaligayahan mo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-004', 'bn', 'ভালো থাকুন, শিক্ষক', 'আপনার সুস্বাস্থ্য ও সুখ কামনা করি।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-004', 'ar', 'ابقَ بخير يا معلمي', 'أتمنى لك الصحة والسعادة.')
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
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-005', 'de', 'Ich werde dich nie vergessen', 'Die Zeit mit dir ist eine kostbare Erinnerung.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-005', 'it', 'Non dimenticherò mai', 'Il tempo con te è un ricordo prezioso.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-005', 'ru', 'Никогда не забуду', 'Время с вами — драгоценное воспоминание.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-005', 'tr', 'Asla unutmayacağım', 'Sizinle geçen zaman değerli bir anı.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-005', 'ms', 'Saya tidak akan lupa', 'Masa bersama cikgu ialah kenangan berharga.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-005', 'fil', 'Hindi ko makakalimutan', 'Mahalagang alaala ang panahong kasama ka.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-005', 'bn', 'আমি কখনও ভুলব না', 'আপনার সঙ্গে কাটানো সময় একটি মূল্যবান স্মৃতি।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-005', 'ar', 'لن أنسى أبدًا', 'الوقت معك ذكرى ثمينة.')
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
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-006', 'de', 'Ein Licht auf meinem Weg', 'Danke, dass du meinen Weg erhellt hast.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-006', 'it', 'Una luce sul mio cammino', 'Grazie per aver illuminato la mia strada.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-006', 'ru', 'Свет на моём пути', 'Спасибо, что освещали мой путь.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-006', 'tr', 'Yolumda bir ışık', 'Yolumu aydınlattığınız için teşekkürler.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-006', 'ms', 'Cahaya di jalan saya', 'Terima kasih kerana menerangi jalan saya.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-006', 'fil', 'Ilaw sa aking landas', 'Salamat sa pagliliwanag ng aking daan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-006', 'bn', 'আমার পথের আলো', 'আমার পথ আলোকিত করার জন্য ধন্যবাদ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-006', 'ar', 'نور في طريقي', 'شكرًا لأنك أنرت دربي.')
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
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-007', 'de', 'Blumen des Dankes', 'Eine kleine Blume mit großem Dank.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-007', 'it', 'Fiori di ringraziamento', 'Un piccolo fiore con un grande grazie.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-007', 'ru', 'Цветы благодарности', 'Маленький цветок с большой благодарностью.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-007', 'tr', 'Teşekkür çiçekleri', 'Küçük bir çiçek, büyük bir teşekkür.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-007', 'ms', 'Bunga tanda terima kasih', 'Sekuntum bunga kecil dengan ucapan terima kasih yang besar.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-007', 'fil', 'Mga bulaklak ng pasasalamat', 'Maliit na bulaklak na may malaking pasasalamat.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-007', 'bn', 'কৃতজ্ঞতার ফুল', 'একটি ছোট্ট ফুল, বিরাট কৃতজ্ঞতা।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-007', 'ar', 'زهور الشكر', 'زهرة صغيرة بشكر عظيم.')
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
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-008', 'de', 'Die beste Lehrkraft', 'Du bist die beste Lehrerin und der beste Lehrer meines Lebens.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-008', 'it', 'Il miglior insegnante', 'Sei il miglior insegnante della mia vita.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-008', 'ru', 'Лучший учитель', 'Вы — лучший учитель в моей жизни.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-008', 'tr', 'En iyi öğretmen', 'Hayatımın en iyi öğretmenisiniz.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-008', 'ms', 'Guru terbaik', 'Cikgu ialah guru terbaik dalam hidup saya.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-008', 'fil', 'Ang pinakamahusay na guro', 'Ikaw ang pinakamahusay na guro sa buhay ko.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-008', 'bn', 'সেরা শিক্ষক', 'আপনি আমার জীবনের সেরা শিক্ষক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('teachers-day-008', 'ar', 'أفضل معلم', 'أنت أفضل معلم في حياتي.')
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
insert into public.card_translations (card_id, language, title, body) values ('good-morning-031', 'de', 'Guten Morgen', 'Ich drücke dir heute die Daumen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-031', 'it', 'Buongiorno', 'Faccio il tifo per te oggi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-031', 'ru', 'Доброе утро', 'Болею за вас сегодня.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-031', 'tr', 'Günaydın', 'Bugün senin için tezahürat yapıyorum.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-031', 'ms', 'Selamat pagi', 'Menyokong anda hari ini.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-031', 'fil', 'Magandang umaga', 'Sinusuportahan kita ngayong araw.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-031', 'bn', 'শুভ সকাল', 'আজ আপনার জন্য শুভকামনা।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-031', 'ar', 'صباح الخير', 'أشجعك اليوم.')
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
insert into public.card_translations (card_id, language, title, body) values ('good-morning-032', 'de', 'Ein frischer Start', 'Beginne einen hellen Tag mit klarem Kopf.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-032', 'it', 'Un nuovo inizio', 'Inizia una giornata luminosa con la mente libera.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-032', 'ru', 'Свежее начало', 'Начните яркий день со светлой головой.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-032', 'tr', 'Taze bir başlangıç', 'Parlak bir güne berrak bir zihinle başla.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-032', 'ms', 'Permulaan yang segar', 'Mulakan hari yang cerah dengan minda yang jernih.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-032', 'fil', 'Isang sariwang simula', 'Simulan ang maliwanag na araw nang may malinaw na isip.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-032', 'bn', 'একটি সতেজ শুরু', 'পরিষ্কার মন নিয়ে উজ্জ্বল একটি দিন শুরু করুন।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-032', 'ar', 'بداية منعشة', 'ابدأ يومًا مشرقًا بعقل صافٍ.')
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
insert into public.card_translations (card_id, language, title, body) values ('good-morning-033', 'de', 'Wie die Morgensonne', 'Dein Tag soll hell strahlen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-033', 'it', 'Come il sole del mattino', 'Che la tua giornata brilli.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-033', 'ru', 'Как утреннее солнце', 'Пусть ваш день сияет ярко.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-033', 'tr', 'Sabah güneşi gibi', 'Günün parlak bir şekilde ışıldasın.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-033', 'ms', 'Seperti mentari pagi', 'Semoga hari anda bersinar cerah.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-033', 'fil', 'Tulad ng araw sa umaga', 'Nawa''y kuminang nang maliwanag ang araw mo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-033', 'bn', 'সকালের সূর্যের মতো', 'আপনার দিন উজ্জ্বলভাবে ঝলমল করুক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-033', 'ar', 'كشمس الصباح', 'ليشرق يومك بإشراق.')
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
insert into public.card_translations (card_id, language, title, body) values ('good-morning-034', 'de', 'Guten Morgen!', 'Vergiss ein warmes Frühstück nicht.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-034', 'it', 'Buongiorno!', 'Non dimenticare una colazione calda.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-034', 'ru', 'Доброе утро!', 'Не забудьте про тёплый завтрак.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-034', 'tr', 'Günaydın!', 'Sıcak bir kahvaltıyı unutma.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-034', 'ms', 'Selamat pagi!', 'Jangan lupa sarapan yang hangat.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-034', 'fil', 'Magandang umaga!', 'Huwag kalimutan ang mainit na almusal.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-034', 'bn', 'শুভ সকাল!', 'গরম নাস্তার কথা ভুলবেন না।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-034', 'ar', 'صباح الخير!', 'لا تنسَ فطورًا دافئًا.')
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
insert into public.card_translations (card_id, language, title, body) values ('good-morning-035', 'de', 'Ein glücklicher Start', 'Eröffne den Tag mit einem Lächeln.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-035', 'it', 'Un inizio felice', 'Apri la giornata con un sorriso.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-035', 'ru', 'Счастливое начало', 'Откройте день улыбкой.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-035', 'tr', 'Mutlu bir başlangıç', 'Güne bir gülümsemeyle başla.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-035', 'ms', 'Permulaan yang bahagia', 'Buka hari dengan senyuman.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-035', 'fil', 'Isang masayang simula', 'Buksan ang araw nang may ngiti.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-035', 'bn', 'একটি সুখী শুরু', 'হাসি দিয়ে দিনটি শুরু করুন।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-035', 'ar', 'بداية سعيدة', 'افتتح اليوم بابتسامة.')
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
insert into public.card_translations (card_id, language, title, body) values ('good-morning-036', 'de', 'Guten Morgen', 'Heute passiert etwas Schönes.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-036', 'it', 'Buongiorno', 'Oggi accadrà qualcosa di bello.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-036', 'ru', 'Доброе утро', 'Сегодня случится что-то хорошее.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-036', 'tr', 'Günaydın', 'Bugün güzel bir şey olacak.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-036', 'ms', 'Selamat pagi', 'Sesuatu yang baik akan berlaku hari ini.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-036', 'fil', 'Magandang umaga', 'May magandang mangyayari ngayong araw.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-036', 'bn', 'শুভ সকাল', 'আজ ভালো কিছু ঘটবে।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-036', 'ar', 'صباح الخير', 'سيحدث شيء جميل اليوم.')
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
insert into public.card_translations (card_id, language, title, body) values ('good-morning-037', 'de', 'Guten Morgen an dich', 'Hast du gut geschlafen? Hab einen schönen Tag.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-037', 'it', 'Buongiorno a te', 'Hai dormito bene? Passa una bella giornata.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-037', 'ru', 'Доброе утро вам', 'Хорошо ли спалось? Прекрасного дня.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-037', 'tr', 'Sana günaydın', 'İyi uyudun mu? Güzel bir gün geçir.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-037', 'ms', 'Selamat pagi untuk anda', 'Tidur nyenyak? Semoga hari anda indah.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-037', 'fil', 'Magandang umaga sa iyo', 'Nakatulog ka ba nang mahimbing? Magkaroon ng magandang araw.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-037', 'bn', 'আপনাকে শুভ সকাল', 'ভালো ঘুম হয়েছে তো? সুন্দর একটি দিন কাটান।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-037', 'ar', 'صباح الخير لك', 'هل نمت جيدًا؟ أتمنى لك يومًا جميلًا.')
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
insert into public.card_translations (card_id, language, title, body) values ('good-morning-038', 'de', 'Hab einen hellen Tag', 'Genieße den Tag mit leichtem Herzen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-038', 'it', 'Passa una giornata luminosa', 'Goditi la giornata con il cuore leggero.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-038', 'ru', 'Светлого дня', 'Наслаждайтесь днём с лёгким сердцем.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-038', 'tr', 'Parlak bir gün geçir', 'Günün tadını hafif bir kalple çıkar.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-038', 'ms', 'Semoga hari anda cerah', 'Nikmati hari dengan hati yang ringan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-038', 'fil', 'Magkaroon ng maliwanag na araw', 'Mag-enjoy sa araw nang magaan ang puso.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-038', 'bn', 'উজ্জ্বল একটি দিন কাটান', 'হালকা মন নিয়ে দিনটি উপভোগ করুন।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-038', 'ar', 'أتمنى لك يومًا مشرقًا', 'استمتع باليوم بقلب خفيف.')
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
insert into public.card_translations (card_id, language, title, body) values ('good-morning-039', 'de', 'Dankbar an diesem Morgen', 'Dankbar für das Geschenk eines neuen Tages.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-039', 'it', 'Grato questa mattina', 'Grato per il dono di un nuovo giorno.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-039', 'ru', 'Благодарен этим утром', 'Благодарен за дар нового дня.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-039', 'tr', 'Bu sabah minnettar', 'Yeni bir günün armağanı için minnettarım.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-039', 'ms', 'Bersyukur pagi ini', 'Bersyukur atas anugerah hari yang baharu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-039', 'fil', 'Nagpapasalamat ngayong umaga', 'Nagpapasalamat sa regalo ng bagong araw.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-039', 'bn', 'এই সকালে কৃতজ্ঞ', 'নতুন দিনের উপহারের জন্য কৃতজ্ঞ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-039', 'ar', 'ممتن هذا الصباح', 'ممتن لهدية يوم جديد.')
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
insert into public.card_translations (card_id, language, title, body) values ('good-morning-040', 'de', 'Guten Morgen', 'Dein Tag soll so süß sein wie Blumen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-040', 'it', 'Buongiorno', 'Che la tua giornata sia dolce come i fiori.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-040', 'ru', 'Доброе утро', 'Пусть день будет сладок, как цветы.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-040', 'tr', 'Günaydın', 'Günün çiçekler kadar tatlı olsun.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-040', 'ms', 'Selamat pagi', 'Semoga hari anda semanis bunga.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-040', 'fil', 'Magandang umaga', 'Nawa''y kasingtamis ng mga bulaklak ang araw mo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-040', 'bn', 'শুভ সকাল', 'আপনার দিন ফুলের মতো মিষ্টি হোক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-040', 'ar', 'صباح الخير', 'ليكن يومك حلوًا كالزهور.')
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
insert into public.card_translations (card_id, language, title, body) values ('good-day-011', 'de', 'Hab einen schönen Tag', 'Dein Tag soll voller herzerwärmender Momente sein.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-011', 'it', 'Passa una bella giornata', 'Che la tua giornata sia piena di momenti che scaldano il cuore.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-011', 'ru', 'Прекрасного дня', 'Пусть день будет полон согревающих сердце мгновений.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-011', 'tr', 'Güzel bir gün geçir', 'Günün kalbini ısıtan anlarla dolsun.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-011', 'ms', 'Semoga hari anda indah', 'Semoga hari anda penuh dengan saat yang menyentuh hati.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-011', 'fil', 'Magkaroon ng magandang araw', 'Nawa''y puno ng nakakapagpainit ng pusong sandali ang araw mo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-011', 'bn', 'একটি সুন্দর দিন কাটান', 'আপনার দিন হৃদয়-জুড়ানো মুহূর্তে ভরা হোক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-011', 'ar', 'أتمنى لك يومًا جميلًا', 'ليكن يومك مليئًا بلحظات تُدفئ القلب.')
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
insert into public.card_translations (card_id, language, title, body) values ('good-day-012', 'de', 'Glücklich heute', 'Finde heute Freude an den kleinen Dingen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-012', 'it', 'Felice oggi', 'Trova la gioia nelle piccole cose di oggi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-012', 'ru', 'Счастливого сегодня', 'Находите радость в мелочах.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-012', 'tr', 'Bugün mutlu', 'Bugün küçük şeylerde neşe bul.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-012', 'ms', 'Bahagia hari ini', 'Cari kegembiraan dalam perkara kecil hari ini.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-012', 'fil', 'Masaya ngayon', 'Humanap ng saya sa maliliit na bagay ngayon.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-012', 'bn', 'আজ সুখী', 'আজ ছোট ছোট জিনিসে আনন্দ খুঁজুন।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-012', 'ar', 'سعيد اليوم', 'ابحث عن الفرح في الأشياء الصغيرة اليوم.')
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
insert into public.card_translations (card_id, language, title, body) values ('good-day-013', 'de', 'Ein kraftvoller Tag', 'Alles, was du geplant hast, soll gelingen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-013', 'it', 'Una giornata forte', 'Che tutto ciò che hai pianificato vada bene.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-013', 'ru', 'Сильный день', 'Пусть всё задуманное удастся.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-013', 'tr', 'Güçlü bir gün', 'Planladığın her şey yolunda gitsin.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-013', 'ms', 'Hari yang kuat', 'Semoga semua yang anda rancang berjalan lancar.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-013', 'fil', 'Isang malakas na araw', 'Nawa''y maging maayos ang lahat ng plano mo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-013', 'bn', 'শক্তিশালী একটি দিন', 'আপনার সব পরিকল্পনা ঠিকঠাক হোক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-013', 'ar', 'يوم قوي', 'لتسِر كل خططك على ما يرام.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('good-day-013', 'background', null, '/cards/good-day-001.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('good-day-014', 'good-day', '{"theme":"nature","palette":["#D7ECFF","#8FC1E8","#4E8C5E"],"seed":1963912}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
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
insert into public.card_translations (card_id, language, title, body) values ('good-day-014', 'de', 'Ein entspannter Nachmittag', 'Mach eine Pause und genieße den Moment.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-014', 'it', 'Un pomeriggio rilassante', 'Fai una pausa e goditi il momento.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-014', 'ru', 'Спокойный полдень', 'Сделайте паузу и насладитесь моментом.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-014', 'tr', 'Rahat bir öğleden sonra', 'Bir mola ver ve anın tadını çıkar.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-014', 'ms', 'Petang yang santai', 'Berehat sebentar dan nikmati saat ini.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-014', 'fil', 'Isang nakakarelaks na hapon', 'Magpahinga at mag-enjoy sa sandali.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-014', 'bn', 'আরামদায়ক একটি দুপুর', 'একটু বিরতি নিন আর মুহূর্তটি উপভোগ করুন।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-014', 'ar', 'ظهيرة هادئة', 'خذ استراحة واستمتع باللحظة.')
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
insert into public.card_translations (card_id, language, title, body) values ('good-day-015', 'de', 'Hab einen großartigen Tag', 'Ich drücke dir von Herzen die Daumen für deinen Tag.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-015', 'it', 'Passa una grande giornata', 'Faccio sinceramente il tifo per la tua giornata.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-015', 'ru', 'Отличного дня', 'От всего сердца болею за ваш день.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-015', 'tr', 'Harika bir gün geçir', 'Günün için içtenlikle tezahürat yapıyorum.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-015', 'ms', 'Semoga hari anda hebat', 'Saya ikhlas menyokong hari anda.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-015', 'fil', 'Magkaroon ng magandang araw', 'Taos-puso akong sumusuporta sa araw mo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-015', 'bn', 'চমৎকার একটি দিন কাটান', 'আপনার দিনের জন্য আন্তরিক শুভকামনা।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-day-015', 'ar', 'أتمنى لك يومًا رائعًا', 'أشجع يومك من كل قلبي.')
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
insert into public.card_translations (card_id, language, title, body) values ('health-016', 'de', 'Achte auf deine Gesundheit', 'Regelmäßige Mahlzeiten und guter Schlaf sind die beste Medizin.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-016', 'it', 'Abbi cura della tua salute', 'Pasti regolari e buon sonno sono la miglior medicina.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-016', 'ru', 'Заботьтесь о здоровье', 'Регулярное питание и хороший сон — лучшее лекарство.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-016', 'tr', 'Sağlığına dikkat et', 'Düzenli öğünler ve iyi uyku en iyi ilaçtır.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-016', 'ms', 'Jaga kesihatan anda', 'Makan teratur dan tidur cukup ialah ubat terbaik.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-016', 'fil', 'Alagaan ang kalusugan mo', 'Ang regular na pagkain at mahimbing na tulog ang pinakamahusay na gamot.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-016', 'bn', 'স্বাস্থ্যের যত্ন নিন', 'নিয়মিত খাবার আর ভালো ঘুমই সেরা ওষুধ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-016', 'ar', 'اعتنِ بصحتك', 'الوجبات المنتظمة والنوم الجيد أفضل دواء.')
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
insert into public.card_translations (card_id, language, title, body) values ('health-017', 'de', 'Ich wünsche dir gute Gesundheit', 'Sei glücklich an Körper und Geist.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-017', 'it', 'Ti auguro buona salute', 'Sii felice nel corpo e nella mente.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-017', 'ru', 'Желаю крепкого здоровья', 'Будьте счастливы телом и душой.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-017', 'tr', 'Sana sağlık diliyorum', 'Beden ve ruhça mutlu ol.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-017', 'ms', 'Semoga anda sihat sejahtera', 'Bahagialah jasad dan jiwa.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-017', 'fil', 'Nais ko ang mabuting kalusugan mo', 'Maging masaya sa katawan at isip.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-017', 'bn', 'আপনার সুস্বাস্থ্য কামনা করি', 'দেহে ও মনে সুখী থাকুন।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-017', 'ar', 'أتمنى لك الصحة الجيدة', 'لتكن سعيدًا في الجسد والعقل.')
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
insert into public.card_translations (card_id, language, title, body) values ('health-018', 'de', 'Stark und gesund', 'Bleib munter mit etwas leichter Bewegung.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-018', 'it', 'Forte e in forma', 'Resta vivace con un po’ di esercizio leggero.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-018', 'ru', 'Сильный и здоровый', 'Оставайтесь бодрыми благодаря лёгкой зарядке.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-018', 'tr', 'Güçlü ve sağlıklı', 'Hafif egzersizle zinde kal.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-018', 'ms', 'Kuat dan sihat', 'Kekal cergas dengan senaman ringan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-018', 'fil', 'Malakas at malusog', 'Manatiling masigla sa magaang ehersisyo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-018', 'bn', 'সবল ও সুস্থ', 'হালকা ব্যায়ামে প্রাণবন্ত থাকুন।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-018', 'ar', 'قوي ومعافى', 'ابقَ نشيطًا بقليل من التمارين الخفيفة.')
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
insert into public.card_translations (card_id, language, title, body) values ('health-019', 'de', 'Gesundheit ist ein Schatz', 'Übertreib es nicht – ruh dich in Ruhe aus.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-019', 'it', 'La salute è un tesoro', 'Non esagerare: riposa con calma.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-019', 'ru', 'Здоровье — сокровище', 'Не переусердствуйте — отдыхайте спокойно.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-019', 'tr', 'Sağlık bir hazinedir', 'Fazla yorulma — rahatça dinlen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-019', 'ms', 'Kesihatan ialah harta', 'Jangan terlalu memaksa diri — berehatlah dengan tenang.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-019', 'fil', 'Kayamanan ang kalusugan', 'Huwag magpakapagod — magpahinga nang panatag.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-019', 'bn', 'স্বাস্থ্যই সম্পদ', 'বেশি ধকল নেবেন না — নিশ্চিন্তে বিশ্রাম নিন।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-019', 'ar', 'الصحة كنز', 'لا تُرهق نفسك — واسترح براحة.')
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
insert into public.card_translations (card_id, language, title, body) values ('health-020', 'de', 'Pass auf vor Erkältungen', 'Zieh dich warm an und bleib gesund.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-020', 'it', 'Attenzione ai raffreddori', 'Copriti bene e stai in salute.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-020', 'ru', 'Берегитесь простуды', 'Одевайтесь тепло и будьте здоровы.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-020', 'tr', 'Nezleye dikkat', 'Sıcak giyin ve sağlıklı kal.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-020', 'ms', 'Berhati-hati dengan selsema', 'Berpakaian hangat dan kekal sihat.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-020', 'fil', 'Mag-ingat sa sipon', 'Magsuot ng mainit at manatiling malusog.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-020', 'bn', 'সর্দি-কাশি থেকে সাবধান', 'গরম কাপড় পরুন আর সুস্থ থাকুন।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-020', 'ar', 'احذر من نزلات البرد', 'ارتدِ ملابس دافئة وابقَ بصحة جيدة.')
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
insert into public.card_translations (card_id, language, title, body) values ('happiness-014', 'de', 'Ein glückliches Heute', 'Heute soll voller Glück sein.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-014', 'it', 'Un oggi felice', 'Che oggi sia pieno di felicità.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-014', 'ru', 'Счастливый сегодняшний день', 'Пусть сегодня будет полно счастья.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-014', 'tr', 'Mutlu bir bugün', 'Bugün mutlulukla dolu olsun.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-014', 'ms', 'Hari ini yang bahagia', 'Semoga hari ini dipenuhi kebahagiaan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-014', 'fil', 'Isang masayang ngayon', 'Nawa''y mapuno ng kaligayahan ang araw na ito.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-014', 'bn', 'একটি সুখী আজ', 'আজকের দিনটি সুখে ভরে উঠুক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-014', 'ar', 'يوم سعيد', 'ليكن يومك مليئًا بالسعادة.')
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
insert into public.card_translations (card_id, language, title, body) values ('happiness-015', 'de', 'Lächeln in voller Blüte', 'Hab einen Tag, dem die Lächeln nie ausgehen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-015', 'it', 'Sorrisi in fiore', 'Passa una giornata in cui i sorrisi non finiscono mai.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-015', 'ru', 'Улыбки в цвету', 'Пусть день будет полон улыбок.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-015', 'tr', 'Gülümsemeler çiçek açsın', 'Gülümsemelerin hiç bitmediği bir gün geçir.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-015', 'ms', 'Senyuman yang mekar', 'Semoga hari anda tidak pernah kehabisan senyuman.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-015', 'fil', 'Namumukadkad na mga ngiti', 'Magkaroon ng araw na hindi nauubusan ng ngiti.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-015', 'bn', 'হাসির ফুল ফুটুক', 'এমন একটি দিন কাটান যেখানে হাসি কখনও ফুরায় না।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-015', 'ar', 'ابتسامات متفتحة', 'أتمنى لك يومًا لا تنقطع فيه الابتسامات.')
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
insert into public.card_translations (card_id, language, title, body) values ('happiness-016', 'de', 'Ich wünsche dir Glück', 'Alle deine Tage sollen glücklich sein.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-016', 'it', 'Ti auguro felicità', 'Che tutti i tuoi giorni siano felici.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-016', 'ru', 'Желаю вам счастья', 'Пусть все ваши дни будут счастливыми.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-016', 'tr', 'Sana mutluluk diliyorum', 'Tüm günlerin mutlu olsun.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-016', 'ms', 'Semoga anda bahagia', 'Semoga semua hari anda bahagia.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-016', 'fil', 'Nais ko ang kaligayahan mo', 'Nawa''y maging masaya ang lahat ng araw mo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-016', 'bn', 'আপনার সুখ কামনা করি', 'আপনার সব দিন সুখের হোক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-016', 'ar', 'أتمنى لك السعادة', 'لتكن كل أيامك سعيدة.')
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
insert into public.card_translations (card_id, language, title, body) values ('happiness-017', 'de', 'Eine Handvoll Freude', 'Ich schicke dir eine ganze Handvoll Freude.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-017', 'it', 'Un abbraccio di gioia', 'Ti mando un abbraccio pieno di gioia.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-017', 'ru', 'Охапка радости', 'Посылаю вам целую охапку радости.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-017', 'tr', 'Kucak dolusu sevinç', 'Sana kucak dolusu sevinç gönderiyorum.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-017', 'ms', 'Sepeluk kegembiraan', 'Menghantar sepeluk kegembiraan kepada anda.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-017', 'fil', 'Isang yakap ng saya', 'Nagpapadala ng isang yakap ng saya.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-017', 'bn', 'এক আঁজলা আনন্দ', 'আপনার জন্য এক আঁজলা আনন্দ পাঠালাম।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-017', 'ar', 'حضن من الفرح', 'أرسل لك حضنًا مليئًا بالفرح.')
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
insert into public.card_translations (card_id, language, title, body) values ('happiness-018', 'de', 'Das Glück beginnt jetzt', 'Ab heute wirst du noch glücklicher sein.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-018', 'it', 'La felicità inizia ora', 'Da oggi sarai ancora più felice.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-018', 'ru', 'Счастье начинается сейчас', 'С сегодняшнего дня вы будете ещё счастливее.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-018', 'tr', 'Mutluluk şimdi başlıyor', 'Bugünden itibaren daha da mutlu olacaksın.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-018', 'ms', 'Kebahagiaan bermula sekarang', 'Mulai hari ini anda akan lebih bahagia.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-018', 'fil', 'Nagsisimula ngayon ang kaligayahan', 'Lalo kang sasaya simula ngayon.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-018', 'bn', 'সুখ শুরু এখনই', 'আজ থেকে আপনি আরও সুখী হবেন।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('happiness-018', 'ar', 'السعادة تبدأ الآن', 'ستكون أسعد من اليوم فصاعدًا.')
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
insert into public.card_translations (card_id, language, title, body) values ('thanks-011', 'de', 'Ich sage Danke', 'Danke, dass du immer so freundlich bist.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-011', 'it', 'Ti mando il mio grazie', 'Grazie per essere sempre così gentile.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-011', 'ru', 'Посылаю благодарность', 'Спасибо, что вы всегда так добры.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-011', 'tr', 'Teşekkürlerimi gönderiyorum', 'Hep bu kadar nazik olduğun için teşekkürler.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-011', 'ms', 'Menghantar terima kasih', 'Terima kasih kerana sentiasa begitu baik.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-011', 'fil', 'Nagpapadala ng pasasalamat', 'Salamat sa laging pagiging napakabait.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-011', 'bn', 'ধন্যবাদ জানাচ্ছি', 'সবসময় এত দয়ালু থাকার জন্য ধন্যবাদ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-011', 'ar', 'أرسل شكري', 'شكرًا لأنك دائمًا لطيف جدًا.')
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
insert into public.card_translations (card_id, language, title, body) values ('thanks-012', 'de', 'Vielen Dank', 'Deine Hilfe hat mir so viel bedeutet.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-012', 'it', 'Grazie mille', 'Il tuo aiuto ha significato tanto per me.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-012', 'ru', 'Большое спасибо', 'Ваша помощь так много для меня значила.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-012', 'tr', 'Çok teşekkürler', 'Yardımın benim için çok şey ifade etti.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-012', 'ms', 'Terima kasih banyak-banyak', 'Bantuan anda sangat bermakna kepada saya.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-012', 'fil', 'Maraming salamat', 'Napakalaking bagay ng tulong mo para sa akin.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-012', 'bn', 'অনেক ধন্যবাদ', 'আপনার সাহায্য আমার কাছে অনেক বড় ছিল।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-012', 'ar', 'شكرًا جزيلًا', 'كانت مساعدتك تعني لي الكثير.')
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
insert into public.card_translations (card_id, language, title, body) values ('thanks-013', 'de', 'Danke', 'Jeder Moment mit dir ist kostbar.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-013', 'it', 'Grazie', 'Ogni momento con te è prezioso.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-013', 'ru', 'Спасибо', 'Каждое мгновение с вами драгоценно.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-013', 'tr', 'Teşekkürler', 'Seninle her an değerli.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-013', 'ms', 'Terima kasih', 'Setiap saat bersama anda amat berharga.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-013', 'fil', 'Salamat', 'Mahalaga ang bawat sandaling kasama ka.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-013', 'bn', 'ধন্যবাদ', 'আপনার সঙ্গে প্রতিটি মুহূর্ত মূল্যবান।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-013', 'ar', 'شكرًا لك', 'كل لحظة معك ثمينة.')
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
insert into public.card_translations (card_id, language, title, body) values ('thanks-014', 'de', 'Alles dank dir', 'Dank dir lächle ich heute.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-014', 'it', 'Tutto grazie a te', 'Grazie a te oggi sorrido.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-014', 'ru', 'Всё благодаря вам', 'Благодаря вам я сегодня улыбаюсь.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-014', 'tr', 'Hepsi senin sayende', 'Sayende bugün gülümsüyorum.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-014', 'ms', 'Semuanya berkat anda', 'Berkat anda, saya tersenyum hari ini.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-014', 'fil', 'Lahat ay dahil sa iyo', 'Dahil sa iyo, nakangiti ako ngayon.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-014', 'bn', 'সবই আপনার জন্য', 'আপনার জন্যই আজ আমি হাসছি।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-014', 'ar', 'بفضلك أنت', 'بفضلك أبتسم اليوم.')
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
insert into public.card_translations (card_id, language, title, body) values ('thanks-015', 'de', 'Tief dankbar', 'Ich gebe die Liebe zurück, die du mir geschenkt hast.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-015', 'it', 'Profondamente grato', 'Ricambierò l’amore che mi hai dato.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-015', 'ru', 'Глубоко признателен', 'Отвечу любовью на вашу любовь.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-015', 'tr', 'Derinden minnettar', 'Bana verdiğin sevgiyi karşılıksız bırakmayacağım.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-015', 'ms', 'Sangat berterima kasih', 'Saya akan membalas kasih sayang yang anda berikan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-015', 'fil', 'Lubos na nagpapasalamat', 'Susuklian ko ang pagmamahal na ibinigay mo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-015', 'bn', 'গভীরভাবে কৃতজ্ঞ', 'আপনার দেওয়া ভালোবাসা আমি ফিরিয়ে দেব।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('thanks-015', 'ar', 'ممتن جدًا', 'سأرد لك الحب الذي منحتني إياه.')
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
insert into public.card_translations (card_id, language, title, body) values ('luck-011', 'de', 'Auf gute Nachrichten hoffen', 'Die Nachricht, auf die du wartest, soll bald kommen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-011', 'it', 'Sperando in buone notizie', 'Che la notizia che aspetti arrivi presto.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-011', 'ru', 'В ожидании добрых вестей', 'Пусть долгожданная новость придёт скорее.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-011', 'tr', 'İyi haberler umuyorum', 'Beklediğin haber yakında gelsin.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-011', 'ms', 'Mengharapkan khabar baik', 'Semoga berita yang anda nantikan tiba tidak lama lagi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-011', 'fil', 'Umaasa sa magandang balita', 'Nawa''y dumating agad ang balitang hinihintay mo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-011', 'bn', 'ভালো খবরের অপেক্ষায়', 'আপনার প্রতীক্ষিত খবর শিগগিরই আসুক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-011', 'ar', 'أتمنى لك أخبارًا سارة', 'لتصلك الأخبار التي تنتظرها قريبًا.')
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
insert into public.card_translations (card_id, language, title, body) values ('luck-012', 'de', 'Das Glück ist auf deiner Seite', 'Das Glück ist heute auf deiner Seite.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-012', 'it', 'La fortuna è dalla tua parte', 'Oggi la fortuna è dalla tua parte.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-012', 'ru', 'Удача на вашей стороне', 'Сегодня удача на вашей стороне.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-012', 'tr', 'Şans senden yana', 'Bugün şans senden yana.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-012', 'ms', 'Tuah di sisi anda', 'Tuah di sisi anda hari ini.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-012', 'fil', 'Nasa panig mo ang swerte', 'Nasa panig mo ang swerte ngayon.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-012', 'bn', 'ভাগ্য আপনার পক্ষে', 'আজ ভাগ্য আপনার পক্ষে।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-012', 'ar', 'الحظ بجانبك', 'الحظ بجانبك اليوم.')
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
insert into public.card_translations (card_id, language, title, body) values ('luck-013', 'de', 'Ich wünsche dir großen Erfolg', 'Jede Mühe soll großen Erfolg bringen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-013', 'it', 'Ti auguro grande successo', 'Che ogni sforzo porti un grande successo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-013', 'ru', 'Желаю большого успеха', 'Пусть каждое усилие принесёт большой успех.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-013', 'tr', 'Sana büyük başarılar diliyorum', 'Her çaba büyük başarı getirsin.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-013', 'ms', 'Semoga anda berjaya besar', 'Semoga setiap usaha membawa kejayaan besar.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-013', 'fil', 'Nais ko ang malaking tagumpay mo', 'Nawa''y magdala ng malaking tagumpay ang bawat pagsisikap.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-013', 'bn', 'বড় সাফল্য কামনা করি', 'প্রতিটি প্রচেষ্টা বড় সাফল্য এনে দিক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-013', 'ar', 'أتمنى لك نجاحًا باهرًا', 'ليثمر كل جهد عن نجاح كبير.')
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
insert into public.card_translations (card_id, language, title, body) values ('luck-014', 'de', 'Segen in Hülle und Fülle', 'Ein Segen nach dem anderen soll zu dir kommen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-014', 'it', 'Benedizioni a non finire', 'Che le benedizioni arrivino una dopo l’altra.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-014', 'ru', 'Благословения без счёта', 'Пусть благословения приходят одно за другим.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-014', 'tr', 'Bereket bereket', 'Bereket birbiri ardına gelsin.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-014', 'ms', 'Keberkatan melimpah', 'Semoga keberkatan datang satu demi satu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-014', 'fil', 'Biyayang sunod-sunod', 'Nawa''y sunud-sunod na dumating ang mga biyaya.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-014', 'bn', 'আশীর্বাদের ঢল', 'একের পর এক আশীর্বাদ আসুক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-014', 'ar', 'بركات وافرة', 'لتتوالى عليك البركات واحدة تلو الأخرى.')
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
insert into public.card_translations (card_id, language, title, body) values ('luck-015', 'de', 'Vierblättriges Kleeblatt', 'Ein bisschen Glück soll große Freude bringen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-015', 'it', 'Quadrifoglio', 'Che un po’ di fortuna porti tanta gioia.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-015', 'ru', 'Четырёхлистный клевер', 'Пусть немного удачи принесёт большую радость.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-015', 'tr', 'Dört yapraklı yonca', 'Biraz şans büyük sevinç getirsin.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-015', 'ms', 'Semanggi empat daun', 'Semoga sedikit tuah membawa kegembiraan besar.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('luck-015', 'fil', 'Four-leaf clover', 'Nawa''y magdala ng malaking saya ang kaunting swerte.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
commit;
