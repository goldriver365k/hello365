-- HelloCard365 setup 2: card data part 1 of 9 (safe to run again)
begin;
insert into public.categories (id, icon, sort_order, names, seo) values ('good-morning', '🌅', 1, '{"ko":"좋은 아침","en":"Good Morning","ja":"おはよう","zh":"早上好","es":"Buenos días","vi":"Chào buổi sáng","pt":"Bom dia","id":"Selamat pagi","fr":"Bonjour","th":"สวัสดีตอนเช้า","hi":"सुप्रभात","tw":"早安","de":"Guten Morgen","it":"Buongiorno","ru":"Доброе утро","tr":"Günaydın","ms":"Selamat Pagi","fil":"Magandang Umaga","bn":"শুভ সকাল","ar":"صباح الخير"}'::jsonb, '{"ko":{"title":"좋은 아침 인사 이미지 · 무료 아침 인사말","description":"카카오톡으로 바로 보내는 무료 좋은 아침 인사 이미지와 아침 인사말 모음. 매일 새로운 아침 인사카드를 보내 보세요."},"en":{"title":"Good Morning Images & Cards — Free Morning Wishes","description":"Free good morning images, cards and messages you can share on WhatsApp, Facebook and Telegram in one tap."},"ja":{"title":"おはよう画像・朝のあいさつカード（無料）","description":"スマホからすぐ送れる、無料のおはよう画像と朝のあいさつメッセージ。毎朝新しいカードを届けましょう。"},"zh":{"title":"早上好图片 · 免费早安问候卡","description":"免费的早安图片和问候语，一键分享到WhatsApp、Facebook等应用。每天送上新的早安卡片。"},"es":{"title":"Imágenes de buenos días gratis — frases y tarjetas","description":"Bonitas imágenes de buenos días con frases para WhatsApp y Facebook. Tarjetas de buenos días gratis, nuevas cada día y sin registro."},"vi":{"title":"Ảnh chào buổi sáng · Thiệp chào buổi sáng miễn phí","description":"Ảnh và lời chào buổi sáng miễn phí, gửi ngay qua Messenger, WhatsApp và nhiều ứng dụng khác chỉ với một chạm."},"pt":{"title":"Imagens de bom dia grátis — mensagens e cartões","description":"Lindas imagens de bom dia com mensagens para WhatsApp e Facebook. Cartões de bom dia grátis, novos todos os dias, sem cadastro."},"id":{"title":"Gambar selamat pagi & kartu ucapan gratis","description":"Gambar, kartu, dan ucapan selamat pagi gratis untuk dibagikan lewat WhatsApp, Facebook, dan Telegram."},"fr":{"title":"Images bonjour gratuites — cartes et messages du matin","description":"Belles images bonjour, cartes et messages du matin gratuits. Envoyez un bonjour par WhatsApp, Facebook ou Messenger en un geste, sans inscription."},"th":{"title":"รูปสวัสดีตอนเช้าสวยๆ ฟรี · คำอวยพรตอนเช้า","description":"รูปสวัสดีตอนเช้าสวยๆ พร้อมคำอวยพร ส่งทาง LINE, WhatsApp และ Facebook ได้ฟรีในแตะเดียว ไม่ต้องสมัคร"},"hi":{"title":"सुप्रभात इमेज और कार्ड — मुफ़्त गुड मॉर्निंग शुभकामनाएँ","description":"मुफ़्त सुप्रभात इमेज, कार्ड और संदेश, जिन्हें WhatsApp, Facebook और Telegram पर एक टैप में भेज सकते हैं।"},"tw":{"title":"早安圖片 · 免費早安問候卡","description":"免費的早安圖片和問候語，一鍵分享到WhatsApp、Facebook等應用。每天送上新的早安卡片。"},"de":{"title":"Guten-Morgen-Bilder & Karten — Kostenlose Morgengrüße","description":"Kostenlose Guten-Morgen-Bilder, Karten und Sprüche, die du mit einem Tippen per WhatsApp, Facebook und Telegram teilen kannst."},"it":{"title":"Immagini e cartoline di buongiorno — Auguri del mattino gratis","description":"Immagini, cartoline e messaggi di buongiorno gratuiti da condividere con un tocco su WhatsApp, Facebook e Telegram."},"ru":{"title":"Картинки и открытки «Доброе утро» — бесплатные пожелания","description":"Бесплатные картинки, открытки и пожелания «Доброе утро»: делитесь в WhatsApp, Facebook и Telegram одним касанием."},"tr":{"title":"Günaydın Görselleri ve Kartları — Ücretsiz Sabah Dilekleri","description":"WhatsApp, Facebook ve Telegram’da tek dokunuşla paylaşabileceğiniz ücretsiz günaydın görselleri, kartları ve mesajları."},"ms":{"title":"Gambar & Kad Selamat Pagi — Ucapan Pagi Percuma","description":"Gambar, kad dan mesej selamat pagi percuma yang boleh dikongsi melalui WhatsApp, Facebook dan Telegram dengan satu ketikan."},"fil":{"title":"Mga Larawan at Card ng Magandang Umaga — Libreng Bati sa Umaga","description":"Libreng larawan, card at mensahe ng magandang umaga na maibabahagi sa WhatsApp, Facebook at Telegram sa isang tap."},"bn":{"title":"শুভ সকালের ছবি ও কার্ড — বিনামূল্যে সকালের শুভেচ্ছা","description":"WhatsApp, Facebook ও Telegram-এ এক ট্যাপে শেয়ার করার মতো বিনামূল্যে শুভ সকালের ছবি, কার্ড ও বার্তা।"},"ar":{"title":"صور وبطاقات صباح الخير — تهاني الصباح المجانية","description":"صور وبطاقات ورسائل صباح الخير مجانية يمكنك مشاركتها عبر WhatsApp وFacebook وTelegram بلمسة واحدة."}}'::jsonb)
  on conflict (id) do update set icon = excluded.icon, sort_order = excluded.sort_order, names = excluded.names, seo = excluded.seo;
insert into public.categories (id, icon, sort_order, names, seo) values ('good-day', '☀️', 2, '{"ko":"좋은 하루","en":"Good Day","ja":"良い一日を","zh":"祝你愉快","es":"Buen día","vi":"Ngày tốt lành","pt":"Bom dia a dia","id":"Hari yang baik","fr":"Bonne journée","th":"ขอให้เป็นวันที่ดี","hi":"शुभ दिन","tw":"祝你愉快","de":"Schönen Tag","it":"Buona giornata","ru":"Хорошего дня","tr":"İyi Günler","ms":"Selamat Sejahtera","fil":"Magandang Araw","bn":"শুভ দিন","ar":"يوم سعيد"}'::jsonb, '{"ko":{"title":"좋은 하루 인사 · 무료 좋은 하루 이미지","description":"좋은 하루 되세요! 가족과 친구에게 보내는 무료 좋은 하루 인사 이미지와 인사말."},"en":{"title":"Have a Good Day Images — Free Daily Wishes","description":"Free \"have a good day\" cards and daily wishes to share in one tap."},"ja":{"title":"良い一日をの画像・毎日のあいさつ","description":"「良い一日を」を伝える無料カード。家族や友だちに毎日の気持ちを届けましょう。"},"zh":{"title":"祝你今天愉快图片 · 每日问候","description":"免费的“祝你今天愉快”问候卡，把每天的好心情送给家人朋友。"},"es":{"title":"Imágenes de que tengas un buen día — gratis","description":"Tarjetas gratis para desear un buen día a tu familia y amigos."},"vi":{"title":"Ảnh chúc một ngày tốt lành · Lời chúc mỗi ngày","description":"Thiệp chúc một ngày tốt lành miễn phí gửi đến gia đình và bạn bè."},"pt":{"title":"Imagens de tenha um bom dia — grátis","description":"Cartões grátis para desejar um bom dia à família e aos amigos."},"id":{"title":"Gambar ucapan semoga harimu menyenangkan","description":"Kartu gratis untuk mendoakan hari yang baik bagi keluarga dan teman."},"fr":{"title":"Images bonne journée — cartes gratuites","description":"Cartes gratuites pour souhaiter une bonne journée à vos proches."},"th":{"title":"รูปขอให้เป็นวันที่ดี · คำอวยพรรายวัน","description":"การ์ดฟรีสำหรับอวยพรให้ครอบครัวและเพื่อนมีวันที่ดี"},"hi":{"title":"आपका दिन शुभ हो इमेज — मुफ़्त रोज़ की शुभकामनाएँ","description":"\"आपका दिन शुभ हो\" के मुफ़्त कार्ड और रोज़ की शुभकामनाएँ, एक टैप में भेजें।"},"tw":{"title":"祝你今天愉快圖片 · 每日問候","description":"免費的“祝你今天愉快”問候卡，把每天的好心情送給家人朋友。"},"de":{"title":"Schönen-Tag-Bilder — Kostenlose Tagesgrüße","description":"Kostenlose „Hab einen schönen Tag“-Karten und Tagesgrüße zum Teilen mit einem Tippen."},"it":{"title":"Immagini di buona giornata — Auguri quotidiani gratis","description":"Cartoline di «buona giornata» e auguri quotidiani gratuiti da condividere con un tocco."},"ru":{"title":"Картинки «Хорошего дня» — бесплатные пожелания на каждый день","description":"Бесплатные открытки «Хорошего дня» и ежедневные пожелания — отправляйте одним касанием."},"tr":{"title":"İyi Günler Görselleri — Ücretsiz Günlük Dilekler","description":"Tek dokunuşla paylaşabileceğiniz ücretsiz “iyi günler” kartları ve günlük dilekler."},"ms":{"title":"Gambar Selamat Hari — Ucapan Harian Percuma","description":"Kad \"semoga hari anda indah\" dan ucapan harian percuma untuk dikongsi dengan satu ketikan."},"fil":{"title":"Mga Larawan ng Magandang Araw — Libreng Pang-araw-araw na Bati","description":"Libreng \"magandang araw\" na card at pang-araw-araw na bati na maibabahagi sa isang tap."},"bn":{"title":"শুভ দিনের ছবি — বিনামূল্যে প্রতিদিনের শুভেচ্ছা","description":"এক ট্যাপে শেয়ার করার মতো বিনামূল্যে “আপনার দিনটি ভালো কাটুক” কার্ড ও প্রতিদিনের শুভেচ্ছা।"},"ar":{"title":"صور يوم سعيد — تهاني يومية مجانية","description":"بطاقات «أتمنى لك يومًا سعيدًا» وتهاني يومية مجانية للمشاركة بلمسة واحدة."}}'::jsonb)
  on conflict (id) do update set icon = excluded.icon, sort_order = excluded.sort_order, names = excluded.names, seo = excluded.seo;
insert into public.categories (id, icon, sort_order, names, seo) values ('health', '🌿', 3, '{"ko":"건강 기원","en":"Health","ja":"健康","zh":"健康","es":"Salud","vi":"Sức khỏe","pt":"Saúde","id":"Kesehatan","fr":"Santé","th":"สุขภาพ","hi":"स्वास्थ्य","tw":"健康","de":"Gesundheit","it":"Salute","ru":"Здоровье","tr":"Sağlık","ms":"Kesihatan","fil":"Kalusugan","bn":"স্বাস্থ্য","ar":"الصحة"}'::jsonb, '{"ko":{"title":"건강 인사말 · 건강 기원 인사카드","description":"부모님과 지인께 보내는 따뜻한 건강 인사말과 건강 기원 이미지 무료 모음."},"en":{"title":"Stay Healthy Wishes — Health Greeting Cards","description":"Free get-well and stay-healthy greeting cards to share with family and friends."},"ja":{"title":"健康を願うカード・お見舞いメッセージ","description":"「お元気で」「ご自愛ください」など、健康を願う無料のあいさつカード。"},"zh":{"title":"祝你健康 · 健康祝福卡","description":"免费的健康祝福卡片，送上“身体健康”“保重身体”的温暖问候。"},"es":{"title":"Tarjetas para desear salud — mensajes gratis","description":"Tarjetas gratis para desear salud y bienestar a tus seres queridos."},"vi":{"title":"Thiệp chúc sức khỏe miễn phí","description":"Thiệp chúc sức khỏe, lời hỏi thăm ấm áp gửi đến người thân yêu."},"pt":{"title":"Cartões de saúde — mensagens grátis","description":"Cartões grátis para desejar saúde e bem-estar a quem você ama."},"id":{"title":"Kartu ucapan semoga sehat — gratis","description":"Kartu gratis untuk mendoakan kesehatan orang tersayang."},"fr":{"title":"Cartes de vœux de santé — gratuites","description":"Cartes gratuites pour souhaiter santé et bien-être à vos proches."},"th":{"title":"การ์ดอวยพรสุขภาพแข็งแรงฟรี","description":"การ์ดฟรีสำหรับอวยพรให้คนที่รักสุขภาพแข็งแรง"},"hi":{"title":"स्वस्थ रहें शुभकामनाएँ — स्वास्थ्य कार्ड","description":"परिवार और दोस्तों को भेजने के लिए मुफ़्त स्वस्थ रहें और जल्द ठीक हों कार्ड।"},"tw":{"title":"祝你健康 · 健康祝福卡","description":"免費的健康祝福卡片，送上“身體健康”“保重身體”的溫暖問候。"},"de":{"title":"Gesundheitswünsche — Grußkarten für Gesundheit","description":"Kostenlose Genesungs- und Bleib-gesund-Karten für Familie und Freunde."},"it":{"title":"Auguri di buona salute — Cartoline per la salute","description":"Cartoline gratuite di pronta guarigione e di buona salute da condividere con famiglia e amici."},"ru":{"title":"Пожелания здоровья — открытки о здоровье","description":"Бесплатные открытки «Выздоравливай» и «Будь здоров» для семьи и друзей."},"tr":{"title":"Sağlık Dilekleri — Sağlık Tebrik Kartları","description":"Aileniz ve arkadaşlarınızla paylaşmak için ücretsiz geçmiş olsun ve sağlıklı kal kartları."},"ms":{"title":"Ucapan Kesihatan — Kad Ucapan Kesihatan","description":"Kad semoga lekas sembuh dan kekal sihat percuma untuk dikongsi dengan keluarga dan rakan."},"fil":{"title":"Mga Bati sa Kalusugan — Greeting Card para sa Kalusugan","description":"Libreng get-well at stay-healthy na greeting card para sa pamilya at mga kaibigan."},"bn":{"title":"সুস্থতার শুভেচ্ছা — স্বাস্থ্য শুভেচ্ছা কার্ড","description":"পরিবার ও বন্ধুদের সঙ্গে শেয়ার করার জন্য বিনামূল্যে সুস্থ হয়ে ওঠা ও সুস্থ থাকার কার্ড।"},"ar":{"title":"أمنيات الصحة — بطاقات تهنئة بالصحة","description":"بطاقات مجانية للشفاء العاجل والصحة الدائمة لمشاركتها مع العائلة والأصدقاء."}}'::jsonb)
  on conflict (id) do update set icon = excluded.icon, sort_order = excluded.sort_order, names = excluded.names, seo = excluded.seo;
insert into public.categories (id, icon, sort_order, names, seo) values ('happiness', '😊', 4, '{"ko":"행복 기원","en":"Happiness","ja":"幸せ","zh":"幸福","es":"Felicidad","vi":"Hạnh phúc","pt":"Felicidade","id":"Kebahagiaan","fr":"Bonheur","th":"ความสุข","hi":"खुशी","tw":"幸福","de":"Glück","it":"Felicità","ru":"Счастье","tr":"Mutluluk","ms":"Kebahagiaan","fil":"Kaligayahan","bn":"সুখ","ar":"السعادة"}'::jsonb, '{"ko":{"title":"행복 인사말 · 행복한 하루 인사 이미지","description":"행복한 하루를 기원하는 인사말과 이미지를 무료로 보내 보세요."},"en":{"title":"Happy Day Images — Happiness Greeting Cards","description":"Free happy day images and wishes to brighten someone''s day."},"ja":{"title":"幸せを願うカード・ハッピーな一日","description":"幸せな一日を願う、無料のあいさつカードとメッセージ。"},"zh":{"title":"幸福快乐图片 · 幸福祝福卡","description":"免费的幸福祝福卡，祝你今天开心快乐。"},"es":{"title":"Imágenes de feliz día — tarjetas de felicidad","description":"Tarjetas gratis para desear felicidad y alegría cada día."},"vi":{"title":"Ảnh chúc hạnh phúc · Thiệp vui vẻ","description":"Thiệp chúc hạnh phúc, một ngày vui vẻ miễn phí."},"pt":{"title":"Imagens de felicidade — cartões grátis","description":"Cartões grátis para desejar felicidade e alegria todos os dias."},"id":{"title":"Gambar ucapan bahagia — kartu gratis","description":"Kartu gratis untuk mendoakan kebahagiaan setiap hari."},"fr":{"title":"Images de bonheur — cartes gratuites","description":"Cartes gratuites pour souhaiter bonheur et joie chaque jour."},"th":{"title":"รูปอวยพรความสุข · การ์ดฟรี","description":"การ์ดฟรีสำหรับอวยพรให้มีความสุขทุกวัน"},"hi":{"title":"खुशियों भरा दिन इमेज — खुशी के शुभकामना कार्ड","description":"किसी का दिन रोशन करने के लिए मुफ़्त खुशी भरी इमेज और शुभकामनाएँ।"},"tw":{"title":"幸福快樂圖片 · 幸福祝福卡","description":"免費的幸福祝福卡，祝你今天開心快樂。"},"de":{"title":"Glückliche-Tage-Bilder — Glückskarten","description":"Kostenlose Bilder und Wünsche, die jemandem den Tag verschönern."},"it":{"title":"Immagini di giornata felice — Cartoline di felicità","description":"Immagini e auguri gratuiti per rendere più bella la giornata di qualcuno."},"ru":{"title":"Картинки «Счастливого дня» — открытки о счастье","description":"Бесплатные картинки и пожелания, которые украсят чей-то день."},"tr":{"title":"Mutlu Gün Görselleri — Mutluluk Kartları","description":"Birinin gününü güzelleştirecek ücretsiz görseller ve dilekler."},"ms":{"title":"Gambar Hari Bahagia — Kad Kebahagiaan","description":"Gambar dan ucapan percuma untuk menceriakan hari seseorang."},"fil":{"title":"Mga Larawan ng Masayang Araw — Card ng Kaligayahan","description":"Libreng larawan at bati na magpapasaya sa araw ng isang tao."},"bn":{"title":"সুখের দিনের ছবি — সুখের শুভেচ্ছা কার্ড","description":"কারও দিনকে উজ্জ্বল করার জন্য বিনামূল্যে ছবি ও শুভেচ্ছা।"},"ar":{"title":"صور يوم سعيد — بطاقات السعادة","description":"صور وتهانٍ مجانية تُدخل البهجة على يوم أحدهم."}}'::jsonb)
  on conflict (id) do update set icon = excluded.icon, sort_order = excluded.sort_order, names = excluded.names, seo = excluded.seo;
insert into public.categories (id, icon, sort_order, names, seo) values ('thanks', '🙏', 5, '{"ko":"감사 인사","en":"Thank You","ja":"ありがとう","zh":"感谢","es":"Gracias","vi":"Cảm ơn","pt":"Obrigado","id":"Terima kasih","fr":"Merci","th":"ขอบคุณ","hi":"धन्यवाद","tw":"感謝","de":"Danke","it":"Grazie","ru":"Спасибо","tr":"Teşekkürler","ms":"Terima Kasih","fil":"Salamat","bn":"ধন্যবাদ","ar":"شكرًا"}'::jsonb, '{"ko":{"title":"감사 인사말 · 감사 카드 이미지","description":"고마운 마음을 전하는 감사 인사말과 감사 카드 무료 모음."},"en":{"title":"Thank You Images & Cards — Free Gratitude Messages","description":"Free thank you images, cards and messages to show your gratitude — share on WhatsApp, Facebook or text in one tap."},"ja":{"title":"ありがとうカード・感謝のメッセージ（無料）","description":"「ありがとう」を伝える無料の感謝カード。心からの気持ちを届けましょう。"},"zh":{"title":"感谢卡 · 免费感恩问候","description":"免费感谢卡片，表达你的感恩与谢意。"},"es":{"title":"Imágenes de gracias y tarjetas de agradecimiento gratis","description":"Frases e imágenes de agradecimiento gratis para dar las gracias por WhatsApp y Facebook con un toque, sin registro."},"vi":{"title":"Thiệp cảm ơn miễn phí","description":"Thiệp cảm ơn miễn phí để gửi lời tri ân chân thành."},"pt":{"title":"Imagens de obrigado e cartões de agradecimento grátis","description":"Mensagens e imagens de agradecimento grátis para dizer obrigado no WhatsApp e no Facebook com um toque, sem cadastro."},"id":{"title":"Kartu ucapan terima kasih gratis","description":"Kartu terima kasih gratis untuk menyampaikan rasa syukur."},"fr":{"title":"Images merci et cartes de remerciement gratuites","description":"Images « merci » et cartes de remerciement gratuites : messages de gratitude à envoyer par WhatsApp, Facebook ou SMS en un geste, sans inscription."},"th":{"title":"รูปขอบคุณ · การ์ดและคำขอบคุณฟรี","description":"รูปและคำขอบคุณจากใจ ส่งทาง LINE, WhatsApp และ Facebook ได้ฟรีในแตะเดียว ไม่ต้องสมัคร"},"hi":{"title":"धन्यवाद कार्ड — मुफ़्त आभार संदेश","description":"अपना आभार जताने के लिए मुफ़्त धन्यवाद कार्ड और संदेश।"},"tw":{"title":"感謝卡 · 免費感恩問候","description":"免費感謝卡片，表達你的感恩與謝意。"},"de":{"title":"Danke-Bilder & Karten — Kostenlose Dankesworte","description":"Kostenlose Danke-Bilder, Karten und Nachrichten, um deine Dankbarkeit zu zeigen — per WhatsApp, Facebook oder SMS mit einem Tippen teilen."},"it":{"title":"Immagini e cartoline di ringraziamento — Messaggi di gratitudine gratis","description":"Immagini, cartoline e messaggi di ringraziamento gratuiti per mostrare la tua gratitudine: condividili su WhatsApp, Facebook o SMS con un tocco."},"ru":{"title":"Картинки и открытки «Спасибо» — бесплатные слова благодарности","description":"Бесплатные картинки, открытки и сообщения с благодарностью — отправляйте в WhatsApp, Facebook или SMS одним касанием."},"tr":{"title":"Teşekkür Görselleri ve Kartları — Ücretsiz Minnet Mesajları","description":"Minnetinizi göstermek için ücretsiz teşekkür görselleri, kartları ve mesajları — WhatsApp, Facebook veya SMS ile tek dokunuşla paylaşın."},"ms":{"title":"Gambar & Kad Terima Kasih — Mesej Penghargaan Percuma","description":"Gambar, kad dan mesej terima kasih percuma untuk menzahirkan penghargaan anda — kongsi melalui WhatsApp, Facebook atau SMS dengan satu ketikan."},"fil":{"title":"Mga Larawan at Card ng Salamat — Libreng Mensahe ng Pasasalamat","description":"Libreng larawan, card at mensahe ng salamat para ipakita ang iyong pasasalamat — ibahagi sa WhatsApp, Facebook o text sa isang tap."},"bn":{"title":"ধন্যবাদের ছবি ও কার্ড — বিনামূল্যে কৃতজ্ঞতার বার্তা","description":"কৃতজ্ঞতা জানাতে বিনামূল্যে ধন্যবাদের ছবি, কার্ড ও বার্তা — WhatsApp, Facebook বা এসএমএসে এক ট্যাপে শেয়ার করুন।"},"ar":{"title":"صور وبطاقات شكرًا — رسائل امتنان مجانية","description":"صور وبطاقات ورسائل شكر مجانية للتعبير عن امتنانك — شاركها عبر WhatsApp أو Facebook أو الرسائل بلمسة واحدة."}}'::jsonb)
  on conflict (id) do update set icon = excluded.icon, sort_order = excluded.sort_order, names = excluded.names, seo = excluded.seo;
insert into public.categories (id, icon, sort_order, names, seo) values ('luck', '🍀', 6, '{"ko":"행운 기원","en":"Good Luck","ja":"幸運","zh":"好运","es":"Buena suerte","vi":"May mắn","pt":"Boa sorte","id":"Keberuntungan","fr":"Bonne chance","th":"โชคดี","hi":"शुभकामना","tw":"好運","de":"Viel Glück","it":"Buona fortuna","ru":"Удачи","tr":"İyi Şanslar","ms":"Semoga Berjaya","fil":"Good Luck","bn":"শুভকামনা","ar":"حظًا سعيدًا"}'::jsonb, '{"ko":{"title":"행운 인사말 · 네잎클로버 행운 이미지","description":"행운을 비는 인사말과 네잎클로버, 황금빛 행운 인사카드 무료 모음."},"en":{"title":"Good Luck Wishes — Lucky Greeting Cards","description":"Free good luck cards with four-leaf clovers and golden wishes."},"ja":{"title":"幸運を祈るカード・開運メッセージ","description":"幸運や成功を祈る、無料のあいさつカード。"},"zh":{"title":"好运祝福 · 幸运问候卡","description":"免费的好运祝福卡，祝你心想事成、好运连连。"},"es":{"title":"Tarjetas de buena suerte gratis","description":"Tarjetas gratis para desear buena suerte y éxito."},"vi":{"title":"Thiệp chúc may mắn miễn phí","description":"Thiệp chúc may mắn, thành công, vạn sự như ý."},"pt":{"title":"Cartões de boa sorte grátis","description":"Cartões grátis para desejar boa sorte e sucesso."},"id":{"title":"Kartu ucapan semoga beruntung — gratis","description":"Kartu gratis untuk mendoakan keberuntungan dan kesuksesan."},"fr":{"title":"Cartes bonne chance — gratuites","description":"Cartes gratuites pour souhaiter bonne chance et réussite."},"th":{"title":"การ์ดอวยพรโชคดีฟรี","description":"การ์ดฟรีสำหรับอวยพรให้โชคดีและประสบความสำเร็จ"},"hi":{"title":"गुड लक शुभकामनाएँ — सौभाग्य के कार्ड","description":"चार पत्तों वाले क्लोवर और सुनहरी शुभकामनाओं वाले मुफ़्त गुड लक कार्ड।"},"tw":{"title":"好運祝福 · 幸運問候卡","description":"免費的好運祝福卡，祝你心想事成、好運連連。"},"de":{"title":"Viel-Glück-Wünsche — Glückskarten","description":"Kostenlose Viel-Glück-Karten mit vierblättrigen Kleeblättern und goldenen Wünschen."},"it":{"title":"Auguri di buona fortuna — Cartoline portafortuna","description":"Cartoline gratuite di buona fortuna con quadrifogli e auguri dorati."},"ru":{"title":"Пожелания удачи — открытки на удачу","description":"Бесплатные открытки «Удачи» с четырёхлистным клевером и золотыми пожеланиями."},"tr":{"title":"İyi Şans Dilekleri — Şans Kartları","description":"Dört yapraklı yonca ve altın dileklerle ücretsiz iyi şans kartları."},"ms":{"title":"Ucapan Semoga Berjaya — Kad Tuah","description":"Kad semoga berjaya percuma dengan semanggi empat daun dan ucapan emas."},"fil":{"title":"Mga Bati ng Good Luck — Card ng Swerte","description":"Libreng good luck card na may four-leaf clover at gintong pagbati."},"bn":{"title":"শুভকামনার বার্তা — সৌভাগ্যের কার্ড","description":"চার পাতার ক্লোভার ও সোনালি শুভেচ্ছাসহ বিনামূল্যে শুভকামনার কার্ড।"},"ar":{"title":"أمنيات الحظ السعيد — بطاقات الحظ","description":"بطاقات حظ سعيد مجانية مع البرسيم رباعي الأوراق وتمنيات ذهبية."}}'::jsonb)
  on conflict (id) do update set icon = excluded.icon, sort_order = excluded.sort_order, names = excluded.names, seo = excluded.seo;
insert into public.categories (id, icon, sort_order, names, seo) values ('love', '❤️', 7, '{"ko":"사랑","en":"Love","ja":"愛","zh":"爱情","es":"Amor","vi":"Tình yêu","pt":"Amor","id":"Cinta","fr":"Amour","th":"ความรัก","hi":"प्यार","tw":"愛情","de":"Liebe","it":"Amore","ru":"Любовь","tr":"Aşk","ms":"Cinta","fil":"Pag-ibig","bn":"ভালোবাসা","ar":"الحب"}'::jsonb, '{"ko":{"title":"사랑 인사말 · 사랑해요 이미지 무료","description":"사랑하는 사람에게 보내는 무료 사랑 인사카드와 보고 싶어요 이미지."},"en":{"title":"Love Greeting Cards — Free I Love You Images","description":"Free love and miss-you cards to send to someone special."},"ja":{"title":"愛を伝えるカード・大好きのメッセージ","description":"「愛してる」「会いたい」を伝える無料のラブカード。"},"zh":{"title":"爱的问候卡 · 我爱你图片","description":"免费的爱情卡片，向心爱的人说“我爱你”。"},"es":{"title":"Tarjetas de amor — imágenes de te quiero gratis","description":"Tarjetas de amor gratis para decir te quiero."},"vi":{"title":"Thiệp tình yêu · Ảnh yêu thương miễn phí","description":"Thiệp tình yêu miễn phí để gửi lời yêu thương."},"pt":{"title":"Cartões de amor — imagens de eu te amo","description":"Cartões de amor grátis para dizer eu te amo."},"id":{"title":"Kartu cinta — gambar aku sayang kamu","description":"Kartu cinta gratis untuk mengungkapkan rasa sayang."},"fr":{"title":"Cartes d’amour — images je t’aime","description":"Cartes d’amour gratuites pour dire je t’aime."},"th":{"title":"การ์ดความรัก · รูปบอกรัก","description":"การ์ดความรักฟรีสำหรับบอกรักคนสำคัญ"},"hi":{"title":"प्यार के कार्ड — मुफ़्त आई लव यू इमेज","description":"किसी ख़ास को भेजने के लिए मुफ़्त प्यार और याद के कार्ड।"},"tw":{"title":"愛的問候卡 · 我愛你圖片","description":"免費的愛情卡片，向心愛的人說“我愛你”。"},"de":{"title":"Liebeskarten — Kostenlose „Ich liebe dich“-Bilder","description":"Kostenlose Liebes- und Vermiss-dich-Karten für einen besonderen Menschen."},"it":{"title":"Cartoline d’amore — Immagini «ti amo» gratis","description":"Cartoline d’amore e di «mi manchi» gratuite da inviare a una persona speciale."},"ru":{"title":"Открытки о любви — бесплатные картинки «Я люблю тебя»","description":"Бесплатные открытки о любви и «Скучаю» для особенного человека."},"tr":{"title":"Aşk Kartları — Ücretsiz “Seni Seviyorum” Görselleri","description":"Özel birine göndermek için ücretsiz aşk ve özledim kartları."},"ms":{"title":"Kad Cinta — Gambar \"Saya Cinta Awak\" Percuma","description":"Kad cinta dan rindu percuma untuk dihantar kepada insan istimewa."},"fil":{"title":"Mga Love Card — Libreng Larawan ng \"I Love You\"","description":"Libreng love at miss-you card na maipapadala sa espesyal na tao."},"bn":{"title":"ভালোবাসার কার্ড — বিনামূল্যে “ভালোবাসি” ছবি","description":"বিশেষ কাউকে পাঠানোর জন্য বিনামূল্যে ভালোবাসা ও মিস করার কার্ড।"},"ar":{"title":"بطاقات الحب — صور «أحبك» مجانية","description":"بطاقات حب واشتياق مجانية لإرسالها إلى شخص عزيز."}}'::jsonb)
  on conflict (id) do update set icon = excluded.icon, sort_order = excluded.sort_order, names = excluded.names, seo = excluded.seo;
insert into public.categories (id, icon, sort_order, names, seo) values ('friendship', '🤝', 8, '{"ko":"우정","en":"Friendship","ja":"友情","zh":"友谊","es":"Amistad","vi":"Tình bạn","pt":"Amizade","id":"Persahabatan","fr":"Amitié","th":"มิตรภาพ","hi":"दोस्ती","tw":"友誼","de":"Freundschaft","it":"Amicizia","ru":"Дружба","tr":"Dostluk","ms":"Persahabatan","fil":"Pagkakaibigan","bn":"বন্ধুত্ব","ar":"الصداقة"}'::jsonb, '{"ko":{"title":"우정 인사말 · 친구에게 보내는 인사카드","description":"친구에게 보내는 무료 우정 인사카드와 고마워 친구 이미지."},"en":{"title":"Friendship Cards — Free Messages for Friends","description":"Free friendship greeting cards to thank and cheer your friends."},"ja":{"title":"友だちへのカード・友情のメッセージ","description":"大切な友だちに送る、無料の友情カード。"},"zh":{"title":"友谊卡 · 给朋友的问候","description":"免费的友谊卡片，送给你最好的朋友。"},"es":{"title":"Tarjetas de amistad — mensajes para amigos","description":"Tarjetas gratis para tus amigos de siempre."},"vi":{"title":"Thiệp tình bạn · Lời nhắn cho bạn bè","description":"Thiệp tình bạn miễn phí gửi đến những người bạn thân."},"pt":{"title":"Cartões de amizade — mensagens para amigos","description":"Cartões grátis para seus amigos de sempre."},"id":{"title":"Kartu persahabatan — ucapan untuk sahabat","description":"Kartu gratis untuk sahabat-sahabatmu."},"fr":{"title":"Cartes d’amitié — messages pour les amis","description":"Cartes gratuites pour vos amis de toujours."},"th":{"title":"การ์ดมิตรภาพ · ข้อความถึงเพื่อน","description":"การ์ดฟรีสำหรับเพื่อนรัก"},"hi":{"title":"दोस्ती के कार्ड — दोस्तों के लिए मुफ़्त संदेश","description":"दोस्तों को धन्यवाद कहने और हौसला देने के लिए मुफ़्त दोस्ती कार्ड।"},"tw":{"title":"友誼卡 · 給朋友的問候","description":"免費的友誼卡片，送給你最好的朋友。"},"de":{"title":"Freundschaftskarten — Kostenlose Grüße für Freunde","description":"Kostenlose Freundschaftskarten, um Freunden zu danken und sie aufzumuntern."},"it":{"title":"Cartoline di amicizia — Messaggi gratis per gli amici","description":"Cartoline di amicizia gratuite per ringraziare e rallegrare i tuoi amici."},"ru":{"title":"Открытки о дружбе — бесплатные сообщения для друзей","description":"Бесплатные открытки о дружбе, чтобы поблагодарить и поддержать друзей."},"tr":{"title":"Dostluk Kartları — Arkadaşlar İçin Ücretsiz Mesajlar","description":"Arkadaşlarınıza teşekkür etmek ve moral vermek için ücretsiz dostluk kartları."},"ms":{"title":"Kad Persahabatan — Mesej Percuma untuk Rakan","description":"Kad persahabatan percuma untuk berterima kasih dan memberi semangat kepada rakan."},"fil":{"title":"Mga Card ng Pagkakaibigan — Libreng Mensahe para sa mga Kaibigan","description":"Libreng friendship greeting card para magpasalamat at magpasaya ng mga kaibigan."},"bn":{"title":"বন্ধুত্বের কার্ড — বন্ধুদের জন্য বিনামূল্যে বার্তা","description":"বন্ধুদের ধন্যবাদ জানাতে ও উৎসাহ দিতে বিনামূল্যে বন্ধুত্বের শুভেচ্ছা কার্ড।"},"ar":{"title":"بطاقات الصداقة — رسائل مجانية للأصدقاء","description":"بطاقات صداقة مجانية لشكر الأصدقاء وتشجيعهم."}}'::jsonb)
  on conflict (id) do update set icon = excluded.icon, sort_order = excluded.sort_order, names = excluded.names, seo = excluded.seo;
insert into public.categories (id, icon, sort_order, names, seo) values ('cheer', '📣', 9, '{"ko":"응원","en":"Cheer Up","ja":"応援","zh":"加油","es":"Ánimo","vi":"Cổ vũ","pt":"Força","id":"Semangat","fr":"Encouragements","th":"กำลังใจ","hi":"हौसला","tw":"加油","de":"Kopf hoch","it":"Coraggio","ru":"Не унывай","tr":"Moral","ms":"Semangat","fil":"Lakas ng Loob","bn":"সাহস","ar":"شدّ حيلك"}'::jsonb, '{"ko":{"title":"응원 메시지 · 힘내세요 이미지 무료","description":"힘내세요! 응원과 격려를 전하는 무료 인사카드."},"en":{"title":"Cheer Up Cards — Free Encouragement Messages","description":"Free you-can-do-it and encouragement cards."},"ja":{"title":"応援メッセージ・がんばれカード","description":"「がんばって」を伝える無料の応援カード。"},"zh":{"title":"加油卡 · 鼓励的话","description":"免费的加油鼓励卡，为你在乎的人打气。"},"es":{"title":"Tarjetas de ánimo — mensajes de aliento","description":"Tarjetas gratis para animar y dar fuerzas."},"vi":{"title":"Thiệp cổ vũ · Lời động viên","description":"Thiệp cổ vũ, động viên miễn phí."},"pt":{"title":"Cartões de incentivo — mensagens de ânimo","description":"Cartões grátis para dar força e ânimo."},"id":{"title":"Kartu penyemangat — kata-kata semangat","description":"Kartu gratis untuk menyemangati orang tersayang."},"fr":{"title":"Cartes d’encouragement — messages de soutien","description":"Cartes gratuites pour encourager et soutenir."},"th":{"title":"การ์ดให้กำลังใจ · คำให้กำลังใจ","description":"การ์ดฟรีสำหรับให้กำลังใจคนที่คุณห่วงใย"},"hi":{"title":"हौसला बढ़ाने वाले कार्ड — मुफ़्त प्रेरक संदेश","description":"\"आप कर सकते हैं\" और हौसला बढ़ाने वाले मुफ़्त कार्ड।"},"tw":{"title":"加油卡 · 鼓勵的話","description":"免費的加油鼓勵卡，為你在乎的人打氣。"},"de":{"title":"Aufmunterungskarten — Kostenlose Mutmacher","description":"Kostenlose „Du schaffst das“- und Ermutigungskarten."},"it":{"title":"Cartoline di incoraggiamento — Messaggi di sostegno gratis","description":"Cartoline gratuite «ce la puoi fare» e di incoraggiamento."},"ru":{"title":"Открытки поддержки — бесплатные слова ободрения","description":"Бесплатные открытки «Ты справишься» и слова поддержки."},"tr":{"title":"Moral Kartları — Ücretsiz Cesaret Mesajları","description":"Ücretsiz “yapabilirsin” ve cesaret verme kartları."},"ms":{"title":"Kad Semangat — Mesej Galakan Percuma","description":"Kad \"awak boleh\" dan kad galakan percuma."},"fil":{"title":"Mga Cheer Up Card — Libreng Mensahe ng Panghihikayat","description":"Libreng \"kaya mo ''yan\" at panghihikayat na card."},"bn":{"title":"সাহস জোগানোর কার্ড — বিনামূল্যে উৎসাহের বার্তা","description":"বিনামূল্যে “তুমি পারবে” ও উৎসাহের কার্ড।"},"ar":{"title":"بطاقات التشجيع — رسائل تحفيز مجانية","description":"بطاقات مجانية «أنت قادر» وبطاقات تشجيع."}}'::jsonb)
  on conflict (id) do update set icon = excluded.icon, sort_order = excluded.sort_order, names = excluded.names, seo = excluded.seo;
insert into public.categories (id, icon, sort_order, names, seo) values ('comfort', '🤗', 10, '{"ko":"위로","en":"Comfort","ja":"なぐさめ","zh":"安慰","es":"Consuelo","vi":"An ủi","pt":"Conforto","id":"Penghiburan","fr":"Réconfort","th":"ปลอบใจ","hi":"सांत्वना","tw":"安慰","de":"Trost","it":"Conforto","ru":"Утешение","tr":"Teselli","ms":"Penghiburan","fil":"Pang-aaliw","bn":"সান্ত্বনা","ar":"المواساة"}'::jsonb, '{"ko":{"title":"위로의 말 · 위로 인사카드","description":"힘든 분께 따뜻한 위로를 전하는 무료 인사카드."},"en":{"title":"Comfort & Sympathy Cards — Free Messages","description":"Free thinking-of-you and comfort cards for hard days."},"ja":{"title":"なぐさめ・お悔やみのカード","description":"つらいときに寄り添う、無料のなぐさめカード。"},"zh":{"title":"安慰卡 · 慰问的话","description":"免费的安慰与慰问卡片，在难过时陪伴对方。"},"es":{"title":"Tarjetas de consuelo y condolencias","description":"Tarjetas gratis de consuelo y apoyo en momentos difíciles."},"vi":{"title":"Thiệp an ủi, chia buồn","description":"Thiệp an ủi, chia buồn miễn phí."},"pt":{"title":"Cartões de conforto e condolências","description":"Cartões grátis de conforto e apoio nos momentos difíceis."},"id":{"title":"Kartu penghiburan dan belasungkawa","description":"Kartu gratis untuk menghibur di saat sulit."},"fr":{"title":"Cartes de réconfort et de condoléances","description":"Cartes gratuites de réconfort dans les moments difficiles."},"th":{"title":"การ์ดปลอบใจและแสดงความเสียใจ","description":"การ์ดฟรีสำหรับปลอบใจในช่วงเวลาที่ยากลำบาก"},"hi":{"title":"सांत्वना और संवेदना कार्ड — मुफ़्त संदेश","description":"मुश्किल दिनों के लिए मुफ़्त सांत्वना और \"आपको याद कर रहे हैं\" कार्ड।"},"tw":{"title":"安慰卡 · 慰問的話","description":"免費的安慰與慰問卡片，在難過時陪伴對方。"},"de":{"title":"Trost- & Anteilnahmekarten — Kostenlose Worte","description":"Kostenlose Ich-denke-an-dich- und Trostkarten für schwere Tage."},"it":{"title":"Cartoline di conforto e vicinanza — Messaggi gratis","description":"Cartoline gratuite «ti penso» e di conforto per i giorni difficili."},"ru":{"title":"Открытки утешения и сочувствия — бесплатные слова","description":"Бесплатные открытки «Думаю о тебе» и утешения на трудные дни."},"tr":{"title":"Teselli ve Başsağlığı Kartları — Ücretsiz Mesajlar","description":"Zor günler için ücretsiz seni düşünüyorum ve teselli kartları."},"ms":{"title":"Kad Penghiburan & Takziah — Mesej Percuma","description":"Kad \"saya memikirkan awak\" dan kad penghiburan percuma untuk hari yang sukar."},"fil":{"title":"Mga Card ng Pang-aaliw at Pakikiramay — Libreng Mensahe","description":"Libreng \"iniisip kita\" at pang-aliw na card para sa mahihirap na araw."},"bn":{"title":"সান্ত্বনা ও সমবেদনার কার্ড — বিনামূল্যে বার্তা","description":"কঠিন দিনের জন্য বিনামূল্যে “তোমার কথা ভাবছি” ও সান্ত্বনার কার্ড।"},"ar":{"title":"بطاقات المواساة والتعزية — رسائل مجانية","description":"بطاقات «أفكر فيك» والمواساة المجانية للأيام الصعبة."}}'::jsonb)
  on conflict (id) do update set icon = excluded.icon, sort_order = excluded.sort_order, names = excluded.names, seo = excluded.seo;
insert into public.categories (id, icon, sort_order, names, seo) values ('birthday', '🎂', 11, '{"ko":"생일","en":"Birthday","ja":"誕生日","zh":"生日","es":"Cumpleaños","vi":"Sinh nhật","pt":"Aniversário","id":"Ulang tahun","fr":"Anniversaire","th":"วันเกิด","hi":"जन्मदिन","tw":"生日","de":"Geburtstag","it":"Compleanno","ru":"День рождения","tr":"Doğum Günü","ms":"Hari Lahir","fil":"Kaarawan","bn":"জন্মদিন","ar":"عيد الميلاد"}'::jsonb, '{"ko":{"title":"생일 축하 이미지 · 축하 인사카드","description":"무료 생일 축하 이미지와 축하 인사말을 바로 보내 보세요."},"en":{"title":"Birthday Greeting Cards — Free Happy Birthday Images","description":"Free birthday greeting cards and congratulation messages."},"ja":{"title":"誕生日カード・ハッピーバースデー画像（無料）","description":"無料の誕生日カードとお祝いメッセージ。すぐに送れます。"},"zh":{"title":"生日贺卡 · 生日快乐图片","description":"免费的生日贺卡和生日快乐图片，马上就能发送。"},"es":{"title":"Tarjetas de cumpleaños — imágenes de feliz cumpleaños","description":"Tarjetas e imágenes de feliz cumpleaños gratis."},"vi":{"title":"Thiệp sinh nhật · Ảnh chúc mừng sinh nhật","description":"Thiệp và ảnh chúc mừng sinh nhật miễn phí."},"pt":{"title":"Cartões de aniversário — imagens de parabéns","description":"Cartões e imagens de feliz aniversário grátis."},"id":{"title":"Kartu ulang tahun — gambar selamat ulang tahun","description":"Kartu dan gambar ucapan selamat ulang tahun gratis."},"fr":{"title":"Cartes d’anniversaire — images joyeux anniversaire","description":"Cartes et images de joyeux anniversaire gratuites."},"th":{"title":"การ์ดวันเกิด · รูปสุขสันต์วันเกิด","description":"การ์ดและรูปสุขสันต์วันเกิดฟรี"},"hi":{"title":"जन्मदिन कार्ड — मुफ़्त हैप्पी बर्थडे इमेज","description":"मुफ़्त जन्मदिन शुभकामना कार्ड और बधाई संदेश।"},"tw":{"title":"生日賀卡 · 生日快樂圖片","description":"免費的生日賀卡和生日快樂圖片，馬上就能傳送。"},"de":{"title":"Geburtstagskarten — Kostenlose Geburtstagsbilder","description":"Kostenlose Geburtstagskarten und Glückwünsche."},"it":{"title":"Cartoline di compleanno — Immagini di buon compleanno gratis","description":"Cartoline di compleanno e messaggi di auguri gratuiti."},"ru":{"title":"Открытки с днём рождения — бесплатные картинки","description":"Бесплатные открытки с днём рождения и поздравления."},"tr":{"title":"Doğum Günü Kartları — Ücretsiz Doğum Günü Görselleri","description":"Ücretsiz doğum günü kartları ve tebrik mesajları."},"ms":{"title":"Kad Hari Lahir — Gambar Selamat Hari Lahir Percuma","description":"Kad hari lahir dan mesej tahniah percuma."},"fil":{"title":"Mga Birthday Greeting Card — Libreng Larawan ng Happy Birthday","description":"Libreng birthday greeting card at mensahe ng pagbati."},"bn":{"title":"জন্মদিনের শুভেচ্ছা কার্ড — বিনামূল্যে শুভ জন্মদিনের ছবি","description":"বিনামূল্যে জন্মদিনের শুভেচ্ছা কার্ড ও অভিনন্দন বার্তা।"},"ar":{"title":"بطاقات عيد الميلاد — صور عيد ميلاد سعيد مجانية","description":"بطاقات تهنئة بعيد الميلاد ورسائل تهنئة مجانية."}}'::jsonb)
  on conflict (id) do update set icon = excluded.icon, sort_order = excluded.sort_order, names = excluded.names, seo = excluded.seo;
insert into public.categories (id, icon, sort_order, names, seo) values ('celebrate', '🎊', 12, '{"ko":"축하","en":"Celebrate","ja":"お祝い","zh":"祝贺","es":"Felicidades","vi":"Chúc mừng","pt":"Parabéns","id":"Selamat","fr":"Félicitations","th":"แสดงความยินดี","hi":"बधाई","tw":"祝賀","de":"Feiern","it":"Festeggiare","ru":"Поздравляем","tr":"Kutlama","ms":"Meraikan","fil":"Pagdiriwang","bn":"উদযাপন","ar":"احتفال"}'::jsonb, '{"ko":{"title":"축하 인사말 · 결혼·합격 축하 이미지","description":"결혼, 합격, 결혼기념일 등 축하 인사를 무료로 보내세요."},"en":{"title":"Congratulations Cards — Free Celebration Images","description":"Free congratulation cards for weddings, anniversaries and achievements."},"ja":{"title":"お祝いカード・おめでとうメッセージ","description":"合格・結婚・卒業など、無料のお祝いカード。"},"zh":{"title":"祝贺卡 · 恭喜图片","description":"免费的祝贺卡片：升学、结婚、毕业、开业等。"},"es":{"title":"Tarjetas de felicitación gratis","description":"Tarjetas gratis para bodas, graduaciones, ascensos y más."},"vi":{"title":"Thiệp chúc mừng miễn phí","description":"Thiệp chúc mừng: cưới hỏi, tốt nghiệp, thăng chức, khai trương."},"pt":{"title":"Cartões de parabéns grátis","description":"Cartões grátis para casamento, formatura, promoção e mais."},"id":{"title":"Kartu ucapan selamat gratis","description":"Kartu gratis untuk pernikahan, wisuda, promosi, dan lainnya."},"fr":{"title":"Cartes de félicitations gratuites","description":"Cartes gratuites pour mariage, diplôme, promotion et plus."},"th":{"title":"การ์ดแสดงความยินดีฟรี","description":"การ์ดฟรีสำหรับงานแต่ง เรียนจบ เลื่อนตำแหน่ง และอื่นๆ"},"hi":{"title":"बधाई कार्ड — मुफ़्त उत्सव इमेज","description":"शादी, सालगिरह और उपलब्धियों के लिए मुफ़्त बधाई कार्ड।"},"tw":{"title":"祝賀卡 · 恭喜圖片","description":"免費的祝賀卡片：升學、結婚、畢業、開業等。"},"de":{"title":"Glückwunschkarten — Kostenlose Feierbilder","description":"Kostenlose Glückwunschkarten zu Hochzeit, Jubiläum und Erfolgen."},"it":{"title":"Cartoline di congratulazioni — Immagini di festa gratis","description":"Cartoline di congratulazioni gratuite per matrimoni, anniversari e traguardi."},"ru":{"title":"Поздравительные открытки — бесплатные праздничные картинки","description":"Бесплатные поздравительные открытки к свадьбе, юбилею и достижениям."},"tr":{"title":"Tebrik Kartları — Ücretsiz Kutlama Görselleri","description":"Düğün, yıl dönümü ve başarılar için ücretsiz tebrik kartları."},"ms":{"title":"Kad Tahniah — Gambar Perayaan Percuma","description":"Kad tahniah percuma untuk perkahwinan, ulang tahun dan pencapaian."},"fil":{"title":"Mga Congratulations Card — Libreng Larawan ng Pagdiriwang","description":"Libreng congratulations card para sa kasal, anibersaryo at mga tagumpay."},"bn":{"title":"অভিনন্দন কার্ড — বিনামূল্যে উদযাপনের ছবি","description":"বিয়ে, বার্ষিকী ও সাফল্যের জন্য বিনামূল্যে অভিনন্দন কার্ড।"},"ar":{"title":"بطاقات التهنئة — صور احتفال مجانية","description":"بطاقات تهنئة مجانية للأعراس والذكريات السنوية والإنجازات."}}'::jsonb)
  on conflict (id) do update set icon = excluded.icon, sort_order = excluded.sort_order, names = excluded.names, seo = excluded.seo;
insert into public.categories (id, icon, sort_order, names, seo) values ('evening', '🌙', 13, '{"ko":"저녁 인사","en":"Good Evening","ja":"こんばんは","zh":"晚上好","es":"Buenas tardes","vi":"Chào buổi tối","pt":"Boa noite (fim de dia)","id":"Selamat malam","fr":"Bonsoir","th":"สวัสดีตอนเย็น","hi":"शुभ संध्या","tw":"晚上好","de":"Guten Abend","it":"Buonasera","ru":"Добрый вечер","tr":"İyi Akşamlar","ms":"Selamat Petang","fil":"Magandang Gabi","bn":"শুভ সন্ধ্যা","ar":"مساء الخير"}'::jsonb, '{"ko":{"title":"저녁 인사 · 좋은 밤 인사 이미지","description":"하루를 마무리하는 따뜻한 저녁 인사와 좋은 밤 인사 이미지."},"en":{"title":"Good Night Images — Evening Greeting Cards","description":"Free good evening and good night images to end the day warmly."},"ja":{"title":"こんばんは・夜のあいさつカード","description":"一日の終わりに送る、無料の夜のあいさつカード。"},"zh":{"title":"晚上好图片 · 晚间问候卡","description":"免费的晚上好问候卡，一天结束时送上关怀。"},"es":{"title":"Imágenes de buenas tardes y noches","description":"Tarjetas gratis para saludar al final del día."},"vi":{"title":"Ảnh chào buổi tối · Thiệp buổi tối","description":"Thiệp chào buổi tối miễn phí gửi lời hỏi thăm cuối ngày."},"pt":{"title":"Imagens de boa noite e fim de tarde","description":"Cartões grátis para cumprimentar no fim do dia."},"id":{"title":"Gambar selamat malam · kartu ucapan malam","description":"Kartu gratis untuk menyapa di penghujung hari."},"fr":{"title":"Images bonsoir — cartes du soir","description":"Cartes gratuites pour saluer en fin de journée."},"th":{"title":"รูปสวัสดีตอนเย็น · การ์ดยามค่ำ","description":"การ์ดฟรีสำหรับทักทายตอนเย็น"},"hi":{"title":"शुभ संध्या इमेज — शाम के शुभकामना कार्ड","description":"दिन को प्यार से ख़त्म करने के लिए मुफ़्त शुभ संध्या और शुभ रात्रि इमेज।"},"tw":{"title":"晚上好圖片 · 晚間問候卡","description":"免費的晚上好問候卡，一天結束時送上關懷。"},"de":{"title":"Guten-Abend-Bilder — Abendgrüße","description":"Kostenlose Guten-Abend- und Gute-Nacht-Bilder für einen herzlichen Tagesausklang."},"it":{"title":"Immagini di buonasera — Cartoline della sera","description":"Immagini gratuite di buonasera e buonanotte per chiudere la giornata con calore."},"ru":{"title":"Картинки «Добрый вечер» — вечерние открытки","description":"Бесплатные картинки «Добрый вечер» и «Спокойной ночи», чтобы тепло завершить день."},"tr":{"title":"İyi Akşamlar Görselleri — Akşam Kartları","description":"Günü sıcak bir şekilde bitirmek için ücretsiz iyi akşamlar ve iyi geceler görselleri."},"ms":{"title":"Gambar Selamat Petang — Kad Ucapan Petang","description":"Gambar selamat petang dan selamat malam percuma untuk menamatkan hari dengan mesra."},"fil":{"title":"Mga Larawan ng Magandang Gabi — Greeting Card sa Gabi","description":"Libreng larawan ng magandang gabi at good night para tapusin ang araw nang mainit."},"bn":{"title":"শুভ সন্ধ্যার ছবি — সন্ধ্যার শুভেচ্ছা কার্ড","description":"দিনটি উষ্ণভাবে শেষ করতে বিনামূল্যে শুভ সন্ধ্যা ও শুভ রাত্রির ছবি।"},"ar":{"title":"صور مساء الخير — بطاقات المساء","description":"صور مساء الخير وتصبح على خير المجانية لإنهاء اليوم بدفء."}}'::jsonb)
  on conflict (id) do update set icon = excluded.icon, sort_order = excluded.sort_order, names = excluded.names, seo = excluded.seo;
insert into public.categories (id, icon, sort_order, names, seo) values ('good-night', '🌃', 14, '{"ko":"좋은 밤","en":"Good Night","ja":"おやすみ","zh":"晚安","es":"Buenas noches","vi":"Chúc ngủ ngon","pt":"Boa noite","id":"Selamat tidur","fr":"Bonne nuit","th":"ราตรีสวัสดิ์","hi":"शुभ रात्रि","tw":"晚安","de":"Gute Nacht","it":"Buonanotte","ru":"Спокойной ночи","tr":"İyi Geceler","ms":"Selamat Malam","fil":"Good Night","bn":"শুভ রাত্রি","ar":"تصبح على خير"}'::jsonb, '{"ko":{"title":"좋은 밤 인사 · 잘 자요 이미지 무료","description":"편안한 밤을 기원하는 무료 좋은 밤 인사 이미지와 잘 자요 인사말."},"en":{"title":"Good Night Images — Free Sweet Dreams Cards","description":"Free good night images and sweet dreams wishes."},"ja":{"title":"おやすみ画像・おやすみカード（無料）","description":"無料のおやすみ画像とメッセージ。いい夢を届けましょう。"},"zh":{"title":"晚安图片 · 晚安卡片","description":"免费的晚安图片和祝福，送上甜美的梦。"},"es":{"title":"Imágenes de buenas noches — dulces sueños","description":"Imágenes y tarjetas de buenas noches gratis."},"vi":{"title":"Ảnh chúc ngủ ngon miễn phí","description":"Ảnh và thiệp chúc ngủ ngon, mơ đẹp miễn phí."},"pt":{"title":"Imagens de boa noite — bons sonhos","description":"Imagens e cartões de boa noite grátis."},"id":{"title":"Gambar selamat tidur gratis","description":"Gambar dan kartu ucapan selamat tidur gratis."},"fr":{"title":"Images bonne nuit — doux rêves","description":"Images et cartes bonne nuit gratuites."},"th":{"title":"รูปราตรีสวัสดิ์ฟรี","description":"รูปและการ์ดราตรีสวัสดิ์ฝันดีฟรี"},"hi":{"title":"शुभ रात्रि इमेज — मुफ़्त स्वीट ड्रीम्स कार्ड","description":"मुफ़्त शुभ रात्रि इमेज और मीठे सपनों की शुभकामनाएँ।"},"tw":{"title":"晚安圖片 · 晚安卡片","description":"免費的晚安圖片和祝福，送上甜美的夢。"},"de":{"title":"Gute-Nacht-Bilder — Kostenlose Süße-Träume-Karten","description":"Kostenlose Gute-Nacht-Bilder und Wünsche für süße Träume."},"it":{"title":"Immagini di buonanotte — Cartoline «sogni d’oro» gratis","description":"Immagini di buonanotte e auguri di sogni d’oro gratuiti."},"ru":{"title":"Картинки «Спокойной ночи» — бесплатные открытки «Сладких снов»","description":"Бесплатные картинки «Спокойной ночи» и пожелания сладких снов."},"tr":{"title":"İyi Geceler Görselleri — Ücretsiz Tatlı Rüyalar Kartları","description":"Ücretsiz iyi geceler görselleri ve tatlı rüyalar dilekleri."},"ms":{"title":"Gambar Selamat Malam — Kad Mimpi Indah Percuma","description":"Gambar selamat malam dan ucapan mimpi indah percuma."},"fil":{"title":"Mga Larawan ng Good Night — Libreng Sweet Dreams Card","description":"Libreng larawan ng good night at bati ng sweet dreams."},"bn":{"title":"শুভ রাত্রির ছবি — বিনামূল্যে মিষ্টি স্বপ্নের কার্ড","description":"বিনামূল্যে শুভ রাত্রির ছবি ও মিষ্টি স্বপ্নের শুভেচ্ছা।"},"ar":{"title":"صور تصبح على خير — بطاقات أحلام سعيدة مجانية","description":"صور تصبح على خير وتمنيات أحلام سعيدة مجانية."}}'::jsonb)
  on conflict (id) do update set icon = excluded.icon, sort_order = excluded.sort_order, names = excluded.names, seo = excluded.seo;
insert into public.categories (id, icon, sort_order, names, seo) values ('weekday', '📅', 15, '{"ko":"요일별 인사","en":"Days of the Week","ja":"曜日のあいさつ","zh":"每周问候","es":"Días de la semana","vi":"Lời chào theo thứ","pt":"Dias da semana","id":"Hari dalam seminggu","fr":"Jours de la semaine","th":"ทักทายตามวัน","hi":"हफ़्ते के दिन","tw":"每週問候","de":"Wochentage","it":"Giorni della settimana","ru":"Дни недели","tr":"Haftanın Günleri","ms":"Hari dalam Seminggu","fil":"Mga Araw ng Linggo","bn":"সপ্তাহের দিন","ar":"أيام الأسبوع"}'::jsonb, '{"ko":{"title":"요일별 인사말 · 월요일 아침 인사","description":"월요일부터 일요일까지 요일별 아침 인사말과 주말 인사 이미지."},"en":{"title":"Happy Monday to Sunday Images — Greetings for Every Day","description":"Happy Monday, Happy Friday, happy weekend: free images and wishes for each day of the week to share in one tap."},"ja":{"title":"曜日ごとのあいさつカード","description":"月曜日から日曜日まで、曜日ごとの無料あいさつカード。"},"zh":{"title":"每周七天问候卡","description":"从周一到周日，每天都有免费的问候卡。"},"es":{"title":"Feliz lunes, feliz viernes… imágenes para cada día de la semana","description":"Imágenes de feliz lunes, martes, miércoles, jueves, feliz viernes y buen fin de semana: tarjetas y frases gratis para WhatsApp."},"vi":{"title":"Ảnh chào thứ Hai đến Chủ Nhật · lời chúc mỗi ngày","description":"Ảnh chúc thứ Hai vui vẻ, thứ Sáu, cuối tuần vui vẻ: thiệp và lời chào miễn phí cho từng ngày trong tuần."},"pt":{"title":"Boa segunda, boa sexta… imagens para cada dia da semana","description":"Imagens de boa segunda-feira, terça, quarta, quinta, boa sexta-feira e bom fim de semana: cartões e mensagens grátis para WhatsApp."},"id":{"title":"Ucapan Selamat Hari Senin sampai Minggu — gambar gratis","description":"Gambar dan ucapan selamat hari Senin, Jumat berkah, hingga akhir pekan: kartu gratis untuk setiap hari dalam seminggu."},"fr":{"title":"Bon lundi, bon vendredi… images pour chaque jour de la semaine","description":"Images bon lundi, bon mardi, bon mercredi, bon jeudi, bon vendredi et bon week-end : cartes et messages gratuits pour chaque jour."},"th":{"title":"รูปสวัสดีวันจันทร์ถึงวันอาทิตย์ · คำทักทายประจำวัน","description":"รูปสวัสดีวันจันทร์ วันอังคาร วันพุธ วันพฤหัสบดี วันศุกร์ วันเสาร์ และวันอาทิตย์ พร้อมคำอวยพร ส่งทาง LINE ได้ฟรี"},"hi":{"title":"हफ़्ते के हर दिन की शुभकामनाएँ","description":"शुभ सोमवार से शुभ रविवार तक — हफ़्ते के हर दिन के लिए शुभकामनाएँ।"},"tw":{"title":"每週七天問候卡","description":"從週一到週日，每天都有免費的問候卡。"},"de":{"title":"Schönen Montag bis Sonntag — Grüße für jeden Tag","description":"Schönen Montag, schönen Freitag, schönes Wochenende: kostenlose Bilder und Wünsche für jeden Wochentag, mit einem Tippen geteilt."},"it":{"title":"Buon lunedì e buona domenica — Auguri per ogni giorno","description":"Buon lunedì, buon venerdì, buon weekend: immagini e auguri gratuiti per ogni giorno della settimana, da condividere con un tocco."},"ru":{"title":"Хорошего понедельника и воскресенья — пожелания на каждый день","description":"Хорошего понедельника, пятницы и выходных: бесплатные картинки и пожелания на каждый день недели — отправляйте одним касанием."},"tr":{"title":"Hayırlı Pazartesi’den Pazar’a — Her Gün İçin Dilekler","description":"Hayırlı pazartesi, hayırlı cumalar, iyi hafta sonları: haftanın her günü için tek dokunuşla paylaşılan ücretsiz görseller ve dilekler."},"ms":{"title":"Selamat Hari Isnin hingga Ahad — Ucapan Setiap Hari","description":"Selamat hari Isnin, selamat hari Jumaat, selamat hujung minggu: gambar dan ucapan percuma untuk setiap hari dalam seminggu, kongsi dengan satu ketikan."},"fil":{"title":"Happy Lunes hanggang Linggo — Bati para sa Bawat Araw","description":"Happy Monday, Happy Friday, happy weekend: libreng larawan at bati para sa bawat araw ng linggo na maibabahagi sa isang tap."},"bn":{"title":"শুভ সোমবার থেকে রবিবার — প্রতিদিনের শুভেচ্ছা","description":"শুভ সোমবার, শুভ শুক্রবার, শুভ সপ্তাহান্ত: সপ্তাহের প্রতিটি দিনের জন্য এক ট্যাপে শেয়ার করার মতো বিনামূল্যে ছবি ও শুভেচ্ছা।"},"ar":{"title":"اثنين سعيد حتى أحد سعيد — تهانٍ لكل يوم","description":"اثنين سعيد، جمعة مباركة، عطلة أسبوع سعيدة: صور وتهانٍ مجانية لكل يوم من الأسبوع للمشاركة بلمسة واحدة."}}'::jsonb)
  on conflict (id) do update set icon = excluded.icon, sort_order = excluded.sort_order, names = excluded.names, seo = excluded.seo;
insert into public.categories (id, icon, sort_order, names, seo) values ('seasons', '🍂', 16, '{"ko":"계절별 인사","en":"Seasonal Greetings","ja":"季節のあいさつ","zh":"四季问候","es":"Estaciones","vi":"Bốn mùa","pt":"Estações","id":"Musim","fr":"Saisons","th":"ฤดูกาล","hi":"मौसम की शुभकामनाएँ","tw":"四季問候","de":"Jahreszeiten","it":"Stagioni","ru":"Времена года","tr":"Mevsimler","ms":"Musim","fil":"Mga Panahon","bn":"ঋতু","ar":"الفصول"}'::jsonb, '{"ko":{"title":"계절 인사말 · 봄 여름 가을 겨울 인사","description":"봄, 여름, 가을, 겨울 계절 인사말과 이미지를 무료로 보내세요."},"en":{"title":"Seasonal Greeting Cards — Spring to Winter","description":"Free seasonal greetings for spring, summer, autumn and winter."},"ja":{"title":"季節のあいさつカード（春夏秋冬）","description":"春・夏・秋・冬の季節のあいさつカード。"},"zh":{"title":"四季问候卡 · 春夏秋冬","description":"免费的春夏秋冬季节问候卡。"},"es":{"title":"Tarjetas de temporada — de primavera a invierno","description":"Tarjetas gratis para cada estación del año."},"vi":{"title":"Thiệp chào bốn mùa xuân hạ thu đông","description":"Thiệp chào theo mùa miễn phí."},"pt":{"title":"Cartões das estações — da primavera ao inverno","description":"Cartões grátis para cada estação do ano."},"id":{"title":"Kartu musim — dari musim semi hingga dingin","description":"Kartu gratis untuk setiap musim."},"fr":{"title":"Cartes de saison — du printemps à l’hiver","description":"Cartes gratuites pour chaque saison."},"th":{"title":"การ์ดตามฤดูกาล · ใบไม้ผลิถึงหน้าหนาว","description":"การ์ดฟรีสำหรับทุกฤดูกาล"},"hi":{"title":"मौसम के शुभकामना कार्ड — वसंत से सर्दी तक","description":"वसंत, गर्मी, पतझड़ और सर्दी के लिए मुफ़्त मौसम की शुभकामनाएँ।"},"tw":{"title":"四季問候卡 · 春夏秋冬","description":"免費的春夏秋冬季節問候卡。"},"de":{"title":"Jahreszeiten-Grußkarten — Frühling bis Winter","description":"Kostenlose Grüße für Frühling, Sommer, Herbst und Winter."},"it":{"title":"Cartoline di auguri stagionali — Dalla primavera all’inverno","description":"Auguri stagionali gratuiti per primavera, estate, autunno e inverno."},"ru":{"title":"Открытки по временам года — от весны до зимы","description":"Бесплатные открытки к весне, лету, осени и зиме."},"tr":{"title":"Mevsim Tebrik Kartları — İlkbahardan Kışa","description":"İlkbahar, yaz, sonbahar ve kış için ücretsiz mevsim dilekleri."},"ms":{"title":"Kad Ucapan Bermusim — Dari Musim Bunga hingga Musim Sejuk","description":"Ucapan bermusim percuma untuk musim bunga, panas, luruh dan sejuk."},"fil":{"title":"Mga Seasonal Greeting Card — Mula Tagsibol hanggang Taglamig","description":"Libreng seasonal na bati para sa tagsibol, tag-init, taglagas at taglamig."},"bn":{"title":"ঋতুর শুভেচ্ছা কার্ড — বসন্ত থেকে শীত","description":"বসন্ত, গ্রীষ্ম, শরৎ ও শীতের জন্য বিনামূল্যে ঋতুর শুভেচ্ছা।"},"ar":{"title":"بطاقات تهنئة الفصول — من الربيع إلى الشتاء","description":"تهانٍ مجانية بفصول الربيع والصيف والخريف والشتاء."}}'::jsonb)
  on conflict (id) do update set icon = excluded.icon, sort_order = excluded.sort_order, names = excluded.names, seo = excluded.seo;
insert into public.categories (id, icon, sort_order, names, seo) values ('season', '🎉', 17, '{"ko":"명절·기념일","en":"Holidays","ja":"年末年始・行事","zh":"节日","es":"Fiestas","vi":"Lễ tết","pt":"Festas","id":"Hari raya","fr":"Fêtes","th":"เทศกาล","hi":"त्योहार","tw":"節日","de":"Feiertage","it":"Festività","ru":"Праздники","tr":"Bayramlar ve Tatiller","ms":"Hari Perayaan","fil":"Mga Pista Opisyal","bn":"ছুটি ও উৎসব","ar":"الأعياد والعطلات"}'::jsonb, '{"ko":{"title":"명절 인사 · 새해 · 크리스마스 인사카드","description":"새해, 크리스마스, 명절에 보내는 무료 인사카드."},"en":{"title":"Holiday Greeting Cards — New Year & Christmas","description":"Free New Year, Christmas and holiday greeting cards."},"ja":{"title":"年賀状・クリスマスカード（無料）","description":"新年・クリスマス・休日のあいさつカード。"},"zh":{"title":"节日贺卡 · 新年与圣诞","description":"免费的新年、圣诞和节日问候卡。"},"es":{"title":"Tarjetas de fiestas — Año Nuevo y Navidad","description":"Tarjetas gratis de Año Nuevo, Navidad y fiestas."},"vi":{"title":"Thiệp năm mới, Giáng sinh, ngày lễ","description":"Thiệp chúc mừng năm mới, Giáng sinh và ngày lễ miễn phí."},"pt":{"title":"Cartões de festas — Ano Novo e Natal","description":"Cartões grátis de Ano Novo, Natal e feriados."},"id":{"title":"Kartu hari raya — Tahun Baru & Natal","description":"Kartu gratis untuk Tahun Baru, Natal, dan hari raya."},"fr":{"title":"Cartes de fêtes — Nouvel An et Noël","description":"Cartes gratuites pour le Nouvel An, Noël et les fêtes."},"th":{"title":"การ์ดเทศกาล · ปีใหม่และคริสต์มาส","description":"การ์ดฟรีสำหรับปีใหม่ คริสต์มาส และวันหยุด"},"hi":{"title":"त्योहार के कार्ड — नया साल और क्रिसमस","description":"नए साल, क्रिसमस और त्योहारों के मुफ़्त शुभकामना कार्ड।"},"tw":{"title":"節日賀卡 · 新年與聖誕","description":"免費的新年、聖誕和節日問候卡。"},"de":{"title":"Feiertagskarten — Neujahr & Weihnachten","description":"Kostenlose Neujahrs-, Weihnachts- und Feiertagskarten."},"it":{"title":"Cartoline per le feste — Capodanno e Natale","description":"Cartoline gratuite di Capodanno, Natale e delle feste."},"ru":{"title":"Праздничные открытки — Новый год и Рождество","description":"Бесплатные открытки к Новому году, Рождеству и другим праздникам."},"tr":{"title":"Bayram ve Tatil Kartları — Yılbaşı ve Noel","description":"Ücretsiz yılbaşı, Noel ve tatil kartları."},"ms":{"title":"Kad Hari Perayaan — Tahun Baru & Krismas","description":"Kad Tahun Baru, Krismas dan hari perayaan percuma."},"fil":{"title":"Mga Holiday Greeting Card — Bagong Taon at Pasko","description":"Libreng Bagong Taon, Pasko at holiday greeting card."},"bn":{"title":"ছুটির শুভেচ্ছা কার্ড — নতুন বছর ও বড়দিন","description":"বিনামূল্যে নতুন বছর, বড়দিন ও ছুটির শুভেচ্ছা কার্ড।"},"ar":{"title":"بطاقات الأعياد — رأس السنة وعيد الميلاد","description":"بطاقات مجانية لرأس السنة وعيد الميلاد والأعياد."}}'::jsonb)
  on conflict (id) do update set icon = excluded.icon, sort_order = excluded.sort_order, names = excluded.names, seo = excluded.seo;
insert into public.categories (id, icon, sort_order, names, seo) values ('get-well', '💐', 18, '{"ko":"쾌유 기원","en":"Get Well","ja":"お見舞い","zh":"早日康复","es":"Que te mejores","vi":"Mau khỏe","pt":"Melhoras","id":"Lekas sembuh","fr":"Bon rétablissement","th":"หายป่วยไวๆ","hi":"जल्द स्वस्थ हों","tw":"早日康復","de":"Gute Besserung","it":"Pronta guarigione","ru":"Выздоравливай","tr":"Geçmiş Olsun","ms":"Lekas Sembuh","fil":"Pagaling Ka","bn":"সুস্থ হয়ে উঠুন","ar":"الشفاء العاجل"}'::jsonb, '{"ko":{"title":"쾌유 기원 카드 · 빠른 회복 인사말","description":"아픈 가족·친구에게 보내는 무료 쾌유 기원 카드와 위로 인사말."},"en":{"title":"Get Well Soon Cards — Free Recovery Wishes","description":"Free get well soon cards and messages for family and friends."},"ja":{"title":"お見舞いカード・早く良くなってねのメッセージ","description":"病気やけがの家族・友だちに送る、無料のお見舞いカード。"},"zh":{"title":"早日康复卡 · 慰问祝福","description":"送给生病的家人朋友的免费早日康复祝福卡。"},"es":{"title":"Tarjetas de pronta recuperación gratis","description":"Tarjetas gratis para desear que alguien se mejore pronto."},"vi":{"title":"Thiệp chúc mau khỏe, sớm bình phục","description":"Thiệp chúc mau khỏe miễn phí gửi người thân, bạn bè."},"pt":{"title":"Cartões de melhoras — pronta recuperação","description":"Cartões grátis para desejar melhoras a família e amigos."},"id":{"title":"Kartu ucapan lekas sembuh gratis","description":"Kartu gratis untuk mendoakan kesembuhan keluarga dan teman."},"fr":{"title":"Cartes de prompt rétablissement gratuites","description":"Cartes gratuites pour souhaiter un bon rétablissement."},"th":{"title":"การ์ดขอให้หายป่วยไวๆ","description":"การ์ดฟรีสำหรับอวยพรให้ครอบครัวและเพื่อนหายป่วยเร็วๆ"},"hi":{"title":"जल्दी ठीक हो जाइए कार्ड — मुफ़्त स्वास्थ्य कामना","description":"परिवार और दोस्तों के लिए मुफ़्त \"जल्दी ठीक हो जाइए\" कार्ड और संदेश।"},"tw":{"title":"早日康復卡 · 慰問祝福","description":"送給生病的家人朋友的免費早日康復祝福卡。"},"de":{"title":"Gute-Besserung-Karten — Kostenlose Genesungswünsche","description":"Kostenlose Gute-Besserung-Karten und Nachrichten für Familie und Freunde."},"it":{"title":"Cartoline di pronta guarigione — Auguri di guarigione gratis","description":"Cartoline e messaggi di pronta guarigione gratuiti per famiglia e amici."},"ru":{"title":"Открытки «Выздоравливай» — бесплатные пожелания скорейшего выздоровления","description":"Бесплатные открытки и сообщения с пожеланием скорейшего выздоровления для родных и друзей."},"tr":{"title":"Geçmiş Olsun Kartları — Ücretsiz Şifa Dilekleri","description":"Aile ve arkadaşlar için ücretsiz geçmiş olsun kartları ve mesajları."},"ms":{"title":"Kad Lekas Sembuh — Ucapan Pemulihan Percuma","description":"Kad dan mesej lekas sembuh percuma untuk keluarga dan rakan."},"fil":{"title":"Mga Get Well Card — Libreng Bati ng Paggaling","description":"Libreng get well soon card at mensahe para sa pamilya at mga kaibigan."},"bn":{"title":"সুস্থ হয়ে ওঠার কার্ড — বিনামূল্যে আরোগ্যের শুভেচ্ছা","description":"পরিবার ও বন্ধুদের জন্য বিনামূল্যে দ্রুত সুস্থ হয়ে ওঠার কার্ড ও বার্তা।"},"ar":{"title":"بطاقات الشفاء العاجل — تمنيات الشفاء المجانية","description":"بطاقات ورسائل شفاء عاجل مجانية للعائلة والأصدقاء."}}'::jsonb)
  on conflict (id) do update set icon = excluded.icon, sort_order = excluded.sort_order, names = excluded.names, seo = excluded.seo;
insert into public.categories (id, icon, sort_order, names, seo) values ('family', '💌', 19, '{"ko":"가족·부모님","en":"Family","ja":"家族へ","zh":"家人","es":"Familia","vi":"Gia đình","pt":"Família","id":"Keluarga","fr":"Famille","th":"ครอบครัว","hi":"परिवार","tw":"家人","de":"Familie","it":"Famiglia","ru":"Семья","tr":"Aile","ms":"Keluarga","fil":"Pamilya","bn":"পরিবার","ar":"العائلة"}'::jsonb, '{"ko":{"title":"부모님·가족 인사카드 · 어버이날 카드","description":"엄마·아빠·할머니·할아버지·우리 아이에게 보내는 무료 가족 인사카드."},"en":{"title":"Family Cards — Free Messages for Mom, Dad & Grandparents","description":"Free greeting cards for mom, dad, grandparents and children."},"ja":{"title":"家族へのカード・母の日・父の日メッセージ","description":"お母さん・お父さん・祖父母・子どもに送る、無料の家族カード。"},"zh":{"title":"给家人的问候卡 · 母亲节父亲节","description":"送给妈妈、爸爸、爷爷奶奶和孩子的免费家庭问候卡。"},"es":{"title":"Tarjetas para la familia — mamá, papá y abuelos","description":"Tarjetas gratis para mamá, papá, abuelos e hijos."},"vi":{"title":"Thiệp gia đình · Gửi bố mẹ, ông bà","description":"Thiệp miễn phí gửi bố mẹ, ông bà và con cái."},"pt":{"title":"Cartões para a família — mãe, pai e avós","description":"Cartões grátis para mãe, pai, avós e filhos."},"id":{"title":"Kartu untuk keluarga — ibu, ayah, kakek nenek","description":"Kartu gratis untuk ibu, ayah, kakek nenek, dan anak."},"fr":{"title":"Cartes pour la famille — maman, papa, grands-parents","description":"Cartes gratuites pour maman, papa, les grands-parents et les enfants."},"th":{"title":"การ์ดถึงครอบครัว · พ่อ แม่ ปู่ย่าตายาย","description":"การ์ดฟรีสำหรับพ่อ แม่ ปู่ย่าตายาย และลูกๆ"},"hi":{"title":"परिवार के कार्ड — माँ, पापा और दादा-दादी के लिए मुफ़्त संदेश","description":"माँ, पापा, दादा-दादी और बच्चों के लिए मुफ़्त शुभकामना कार्ड।"},"tw":{"title":"給家人的問候卡 · 母親節父親節","description":"送給媽媽、爸爸、爺爺奶奶和孩子的免費家庭問候卡。"},"de":{"title":"Familienkarten — Kostenlose Grüße für Mama, Papa & Großeltern","description":"Kostenlose Grußkarten für Mama, Papa, Großeltern und Kinder."},"it":{"title":"Cartoline per la famiglia — Messaggi gratis per mamma, papà e nonni","description":"Cartoline di auguri gratuite per mamma, papà, nonni e figli."},"ru":{"title":"Открытки для семьи — бесплатные слова для мамы, папы и бабушек с дедушками","description":"Бесплатные открытки для мамы, папы, бабушек, дедушек и детей."},"tr":{"title":"Aile Kartları — Anne, Baba ve Büyükler İçin Ücretsiz Mesajlar","description":"Anne, baba, büyükanne, büyükbaba ve çocuklar için ücretsiz tebrik kartları."},"ms":{"title":"Kad Keluarga — Mesej Percuma untuk Ibu, Ayah & Datuk Nenek","description":"Kad ucapan percuma untuk ibu, ayah, datuk, nenek dan anak-anak."},"fil":{"title":"Mga Family Card — Libreng Mensahe para kay Nanay, Tatay at mga Lolo''t Lola","description":"Libreng greeting card para kay nanay, tatay, mga lolo''t lola at mga anak."},"bn":{"title":"পারিবারিক কার্ড — মা, বাবা ও দাদা-দাদির জন্য বিনামূল্যে বার্তা","description":"মা, বাবা, দাদা-দাদি, নানা-নানি ও সন্তানদের জন্য বিনামূল্যে শুভেচ্ছা কার্ড।"},"ar":{"title":"بطاقات العائلة — رسائل مجانية للأم والأب والأجداد","description":"بطاقات تهنئة مجانية للأم والأب والأجداد والأبناء."}}'::jsonb)
  on conflict (id) do update set icon = excluded.icon, sort_order = excluded.sort_order, names = excluded.names, seo = excluded.seo;
insert into public.categories (id, icon, sort_order, names, seo) values ('lunar-new-year', '🧧', 20, '{"ko":"설날","en":"Lunar New Year","ja":"旧正月","zh":"春节","es":"Año Nuevo Lunar","vi":"Tết Nguyên Đán","pt":"Ano Novo Lunar","id":"Imlek","fr":"Nouvel An lunaire","th":"ตรุษจีน","hi":"चंद्र नववर्ष","tw":"春節","de":"Mondneujahr","it":"Capodanno lunare","ru":"Лунный Новый год","tr":"Ay Yeni Yılı","ms":"Tahun Baru Cina","fil":"Lunar New Year","bn":"চান্দ্র নববর্ষ","ar":"رأس السنة القمرية"}'::jsonb, '{"ko":{"title":"2027 설날 인사카드 · 새해 복 많이 받으세요","description":"2027년 설날 아침 가족·친지에게 보내는 무료 새해 인사카드와 덕담 이미지."},"en":{"title":"Lunar New Year 2027 Cards — Year of the Goat Greetings","description":"Free Lunar New Year 2027 cards and images for the Year of the Goat, with wishes to share with family and friends."},"ja":{"title":"旧正月のあいさつカード（無料）","description":"家族や友だちに送る、無料の旧正月あいさつカード。"},"zh":{"title":"2027春节贺卡 · 羊年新春祝福","description":"送给家人朋友的免费2027羊年春节贺卡和新春祝福图片。"},"es":{"title":"Año Nuevo Chino 2027 — tarjetas gratis (Año de la Cabra)","description":"Tarjetas e imágenes gratis de Año Nuevo Lunar 2027, Año de la Cabra, para compartir por WhatsApp y Facebook."},"vi":{"title":"Thiệp chúc Tết 2027 miễn phí · Tết Đinh Mùi","description":"Thiệp và ảnh chúc Tết Nguyên đán 2027 Đinh Mùi miễn phí, gửi gia đình và bạn bè."},"pt":{"title":"Ano Novo Chinês 2027 — cartões grátis (Ano da Cabra)","description":"Cartões e imagens grátis de Ano Novo Lunar 2027, Ano da Cabra, para mandar no WhatsApp e no Facebook."},"id":{"title":"Kartu ucapan Imlek 2027 gratis — Tahun Kambing","description":"Kartu dan gambar ucapan Tahun Baru Imlek 2027 gratis untuk keluarga dan teman."},"fr":{"title":"Nouvel An chinois 2027 — cartes gratuites (année de la Chèvre)","description":"Cartes et images gratuites du Nouvel An lunaire 2027, année de la Chèvre, pour envoyer vos vœux par WhatsApp ou Facebook."},"th":{"title":"ตรุษจีน 2027 · การ์ดและรูปอวยพรตรุษจีนฟรี (ปีมะแม)","description":"การ์ดและรูปอวยพรตรุษจีน 2027 ปีมะแม ฟรี ส่งทาง LINE และ WhatsApp ได้ทันที"},"hi":{"title":"चंद्र नववर्ष कार्ड — मुफ़्त नववर्ष शुभकामनाएँ","description":"परिवार और दोस्तों के लिए मुफ़्त चंद्र नववर्ष कार्ड और शुभकामनाएँ।"},"tw":{"title":"2027春節賀卡 · 羊年新春祝福","description":"送給家人朋友的免費2027羊年春節賀卡和新春祝福圖片。"},"de":{"title":"Mondneujahrskarten 2027 — Grüße zum Jahr der Ziege","description":"Kostenlose Mondneujahrskarten und Bilder 2027 zum Jahr der Ziege, mit Wünschen für Familie und Freunde."},"it":{"title":"Cartoline di Capodanno lunare 2027 — Auguri per l’anno della Capra","description":"Cartoline e immagini gratuite per il Capodanno lunare 2027, anno della Capra, con auguri per famiglia e amici."},"ru":{"title":"Открытки на Лунный Новый год 2027 — поздравления в год Козы","description":"Бесплатные открытки и картинки к Лунному Новому году 2027, году Козы, с пожеланиями для семьи и друзей."},"tr":{"title":"Ay Yeni Yılı 2027 Kartları — Keçi Yılı Dilekleri","description":"Aile ve arkadaşlara dileklerle, Keçi Yılı için ücretsiz Ay Yeni Yılı 2027 kartları ve görselleri."},"ms":{"title":"Kad Tahun Baru Cina 2027 — Ucapan Tahun Kambing","description":"Kad dan gambar Tahun Baru Cina 2027 percuma untuk Tahun Kambing, dengan ucapan untuk keluarga dan rakan."},"fil":{"title":"Mga Lunar New Year 2027 Card — Bati para sa Taon ng Kambing","description":"Libreng Lunar New Year 2027 card at larawan para sa Taon ng Kambing, may mga bati para sa pamilya at mga kaibigan."},"bn":{"title":"চান্দ্র নববর্ষ ২০২৭ কার্ড — ছাগলের বছরের শুভেচ্ছা","description":"পরিবার ও বন্ধুদের জন্য শুভেচ্ছাসহ ছাগলের বছরের বিনামূল্যে চান্দ্র নববর্ষ ২০২৭ কার্ড ও ছবি।"},"ar":{"title":"بطاقات رأس السنة القمرية 2027 — تهاني عام الماعز","description":"بطاقات وصور مجانية لرأس السنة القمرية 2027، عام الماعز، مع تمنيات للعائلة والأصدقاء."}}'::jsonb)
  on conflict (id) do update set icon = excluded.icon, sort_order = excluded.sort_order, names = excluded.names, seo = excluded.seo;
insert into public.categories (id, icon, sort_order, names, seo) values ('chuseok', '🌕', 21, '{"ko":"추석","en":"Chuseok & Harvest Moon","ja":"秋夕・中秋","zh":"中秋","es":"Chuseok y luna de la cosecha","vi":"Trung thu","pt":"Chuseok e lua da colheita","id":"Chuseok & Festival Bulan","fr":"Chuseok et lune des moissons","th":"ชูซอก · ไหว้พระจันทร์","hi":"चुसॉक और पूर्णिमा","tw":"中秋","de":"Chuseok & Mondfest","it":"Chuseok e Luna del raccolto","ru":"Чхусок и праздник Луны","tr":"Chuseok ve Hasat Ayı","ms":"Chuseok & Bulan Menuai","fil":"Chuseok at Harvest Moon","bn":"চুসোক ও ফসলের চাঁদ","ar":"تشوسوك وقمر الحصاد"}'::jsonb, '{"ko":{"title":"추석 인사카드 · 풍성한 한가위","description":"추석 명절에 보내는 무료 한가위 인사카드와 인사말."},"en":{"title":"Chuseok & Mid-Autumn Cards — Free Harvest Moon Wishes","description":"Free Chuseok and Mid-Autumn festival cards for family and friends."},"ja":{"title":"秋夕・中秋のあいさつカード","description":"満月の季節に送る、無料の秋夕・中秋カード。"},"zh":{"title":"中秋贺卡 · 中秋祝福","description":"免费的中秋节贺卡和祝福语。"},"es":{"title":"Tarjetas de Chuseok y Festival del Medio Otoño","description":"Tarjetas gratis para Chuseok y el Festival del Medio Otoño."},"vi":{"title":"Thiệp chúc Trung thu miễn phí","description":"Thiệp chúc Trung thu, Chuseok miễn phí."},"pt":{"title":"Cartões de Chuseok e Festival do Meio do Outono","description":"Cartões grátis para o Chuseok e o Festival do Meio do Outono."},"id":{"title":"Kartu Chuseok & Festival Pertengahan Musim Gugur","description":"Kartu gratis untuk Chuseok dan Festival Kue Bulan."},"fr":{"title":"Cartes de Chuseok et de la fête de la mi-automne","description":"Cartes gratuites pour Chuseok et la fête de la mi-automne."},"th":{"title":"การ์ดชูซอกและเทศกาลไหว้พระจันทร์","description":"การ์ดฟรีสำหรับวันชูซอกและเทศกาลไหว้พระจันทร์"},"hi":{"title":"चुसॉक और फ़सल उत्सव कार्ड — मुफ़्त पूर्णिमा शुभकामनाएँ","description":"परिवार और दोस्तों के लिए मुफ़्त चुसॉक और फ़सल-पूर्णिमा उत्सव कार्ड।"},"tw":{"title":"中秋賀卡 · 中秋祝福","description":"免費的中秋節賀卡和祝福語。"},"de":{"title":"Chuseok- & Mondfest-Karten — Kostenlose Erntemond-Wünsche","description":"Kostenlose Chuseok- und Mittherbstfest-Karten für Familie und Freunde."},"it":{"title":"Cartoline di Chuseok e Metà autunno — Auguri della Luna del raccolto gratis","description":"Cartoline gratuite per Chuseok e la Festa di Metà autunno da condividere con famiglia e amici."},"ru":{"title":"Открытки на Чхусок и праздник середины осени — бесплатные пожелания","description":"Бесплатные открытки к Чхусок и празднику середины осени для семьи и друзей."},"tr":{"title":"Chuseok ve Ay Festivali Kartları — Ücretsiz Hasat Ayı Dilekleri","description":"Aile ve arkadaşlar için ücretsiz Chuseok ve Sonbahar Ortası Festivali kartları."},"ms":{"title":"Kad Chuseok & Pertengahan Musim Luruh — Ucapan Bulan Menuai Percuma","description":"Kad Chuseok dan Pesta Pertengahan Musim Luruh percuma untuk keluarga dan rakan."},"fil":{"title":"Mga Chuseok at Mid-Autumn Card — Libreng Bati ng Harvest Moon","description":"Libreng Chuseok at Mid-Autumn festival card para sa pamilya at mga kaibigan."},"bn":{"title":"চুসোক ও মধ্য-শরৎ কার্ড — বিনামূল্যে ফসলের চাঁদের শুভেচ্ছা","description":"পরিবার ও বন্ধুদের জন্য বিনামূল্যে চুসোক ও মধ্য-শরৎ উৎসবের কার্ড।"},"ar":{"title":"بطاقات تشوسوك ومهرجان منتصف الخريف — تمنيات قمر الحصاد المجانية","description":"بطاقات مجانية لتشوسوك ومهرجان منتصف الخريف للعائلة والأصدقاء."}}'::jsonb)
  on conflict (id) do update set icon = excluded.icon, sort_order = excluded.sort_order, names = excluded.names, seo = excluded.seo;
insert into public.categories (id, icon, sort_order, names, seo) values ('parents-day', '🌹', 22, '{"ko":"어버이날","en":"Parents'' Day","ja":"父母の日","zh":"父母节","es":"Día de los padres","vi":"Ngày của cha mẹ","pt":"Dia dos pais","id":"Hari orang tua","fr":"Fête des parents","th":"วันพ่อวันแม่","hi":"माता-पिता दिवस","tw":"父母節","de":"Elterntag","it":"Festa dei genitori","ru":"День родителей","tr":"Ebeveynler Günü","ms":"Hari Ibu Bapa","fil":"Araw ng mga Magulang","bn":"অভিভাবক দিবস","ar":"يوم الوالدين"}'::jsonb, '{"ko":{"title":"어버이날 카드 · 부모님 감사 인사","description":"어버이날 부모님께 보내는 무료 감사 카드와 카네이션 인사."},"en":{"title":"Parents'' Day Cards — Mother''s & Father''s Day Messages","description":"Free cards to thank mom and dad on Parents'', Mother''s and Father''s Day."},"ja":{"title":"父母の日・母の日・父の日カード","description":"お父さん・お母さんに感謝を伝える無料カード。"},"zh":{"title":"父母节贺卡 · 母亲节父亲节祝福","description":"送给爸爸妈妈的免费感恩贺卡。"},"es":{"title":"Tarjetas para mamá y papá — Día de la Madre y del Padre","description":"Tarjetas gratis para agradecer a mamá y papá."},"vi":{"title":"Thiệp tri ân cha mẹ · Ngày của Mẹ, Ngày của Cha","description":"Thiệp miễn phí gửi lời cảm ơn đến bố mẹ."},"pt":{"title":"Cartões para mãe e pai — Dia das Mães e dos Pais","description":"Cartões grátis para agradecer à mãe e ao pai."},"id":{"title":"Kartu untuk ayah dan ibu — Hari Ibu & Hari Ayah","description":"Kartu gratis untuk berterima kasih kepada ayah dan ibu."},"fr":{"title":"Cartes pour maman et papa — fête des mères et des pères","description":"Cartes gratuites pour remercier maman et papa."},"th":{"title":"การ์ดขอบคุณพ่อแม่ · วันแม่ วันพ่อ","description":"การ์ดฟรีสำหรับขอบคุณพ่อและแม่"},"hi":{"title":"माता-पिता दिवस कार्ड — मदर्स डे और फ़ादर्स डे संदेश","description":"माता-पिता दिवस, मदर्स डे और फ़ादर्स डे पर माँ-पापा को धन्यवाद कहने के मुफ़्त कार्ड।"},"tw":{"title":"父母節賀卡 · 母親節父親節祝福","description":"送給爸爸媽媽的免費感恩賀卡。"},"de":{"title":"Elterntagskarten — Mutter- & Vatertagsgrüße","description":"Kostenlose Karten, um Mama und Papa zum Eltern-, Mutter- und Vatertag zu danken."},"it":{"title":"Cartoline per la festa dei genitori — Messaggi per la mamma e il papà","description":"Cartoline gratuite per ringraziare mamma e papà nella festa dei genitori, della mamma e del papà."},"ru":{"title":"Открытки ко Дню родителей — слова для мамы и папы","description":"Бесплатные открытки, чтобы поблагодарить маму и папу в День родителей, День матери и День отца."},"tr":{"title":"Ebeveynler Günü Kartları — Anneler ve Babalar Günü Mesajları","description":"Ebeveynler, Anneler ve Babalar Günü’nde anne ve babaya teşekkür etmek için ücretsiz kartlar."},"ms":{"title":"Kad Hari Ibu Bapa — Mesej Hari Ibu & Hari Bapa","description":"Kad percuma untuk berterima kasih kepada ibu dan ayah pada Hari Ibu Bapa, Hari Ibu dan Hari Bapa."},"fil":{"title":"Mga Card para sa Araw ng mga Magulang — Mensahe sa Mother''s at Father''s Day","description":"Libreng card para pasalamatan sina nanay at tatay sa Araw ng mga Magulang, Mother''s Day at Father''s Day."},"bn":{"title":"অভিভাবক দিবসের কার্ড — মা ও বাবা দিবসের বার্তা","description":"অভিভাবক দিবস, মা দিবস ও বাবা দিবসে মা-বাবাকে ধন্যবাদ জানাতে বিনামূল্যে কার্ড।"},"ar":{"title":"بطاقات يوم الوالدين — رسائل عيد الأم وعيد الأب","description":"بطاقات مجانية لشكر الأم والأب في يوم الوالدين وعيد الأم وعيد الأب."}}'::jsonb)
  on conflict (id) do update set icon = excluded.icon, sort_order = excluded.sort_order, names = excluded.names, seo = excluded.seo;
insert into public.categories (id, icon, sort_order, names, seo) values ('teachers-day', '📚', 23, '{"ko":"스승의날","en":"Teachers'' Day","ja":"先生の日","zh":"教师节","es":"Día del Maestro","vi":"Ngày Nhà giáo","pt":"Dia do Professor","id":"Hari Guru","fr":"Journée des enseignants","th":"วันครู","hi":"शिक्षक दिवस","tw":"教師節","de":"Lehrertag","it":"Giornata degli insegnanti","ru":"День учителя","tr":"Öğretmenler Günü","ms":"Hari Guru","fil":"Araw ng mga Guro","bn":"শিক্ষক দিবস","ar":"يوم المعلم"}'::jsonb, '{"ko":{"title":"스승의날 카드 · 선생님 감사 인사","description":"스승의날 선생님께 보내는 무료 감사 카드와 인사말."},"en":{"title":"Teachers'' Day Cards — Free Thank-You Messages for Teachers","description":"Free cards to thank your teachers."},"ja":{"title":"先生への感謝カード","description":"先生に感謝を伝える無料カード。"},"zh":{"title":"教师节贺卡 · 感谢老师","description":"送给老师的免费感恩贺卡。"},"es":{"title":"Tarjetas del Día del Maestro gratis","description":"Tarjetas gratis para agradecer a tus maestros."},"vi":{"title":"Thiệp tri ân thầy cô miễn phí","description":"Thiệp miễn phí gửi lời cảm ơn đến thầy cô."},"pt":{"title":"Cartões do Dia do Professor grátis","description":"Cartões grátis para agradecer aos professores."},"id":{"title":"Kartu Hari Guru gratis","description":"Kartu gratis untuk berterima kasih kepada guru."},"fr":{"title":"Cartes pour remercier un enseignant","description":"Cartes gratuites pour remercier vos professeurs."},"th":{"title":"การ์ดวันครู · ขอบคุณคุณครู","description":"การ์ดฟรีสำหรับขอบคุณคุณครู"},"hi":{"title":"शिक्षक दिवस कार्ड — गुरुजनों के लिए मुफ़्त धन्यवाद संदेश","description":"अपने शिक्षकों को धन्यवाद कहने के लिए मुफ़्त कार्ड।"},"tw":{"title":"教師節賀卡 · 感謝老師","description":"送給老師的免費感恩賀卡。"},"de":{"title":"Lehrertagskarten — Kostenlose Dankesworte für Lehrer","description":"Kostenlose Karten, um deinen Lehrerinnen und Lehrern zu danken."},"it":{"title":"Cartoline per gli insegnanti — Messaggi di ringraziamento gratis","description":"Cartoline gratuite per ringraziare i tuoi insegnanti."},"ru":{"title":"Открытки ко Дню учителя — бесплатные слова благодарности","description":"Бесплатные открытки, чтобы поблагодарить своих учителей."},"tr":{"title":"Öğretmenler Günü Kartları — Öğretmenlere Ücretsiz Teşekkür Mesajları","description":"Öğretmenlerinize teşekkür etmek için ücretsiz kartlar."},"ms":{"title":"Kad Hari Guru — Mesej Terima Kasih Percuma untuk Guru","description":"Kad percuma untuk berterima kasih kepada guru anda."},"fil":{"title":"Mga Card para sa Araw ng mga Guro — Libreng Mensahe ng Pasasalamat","description":"Libreng card para pasalamatan ang iyong mga guro."},"bn":{"title":"শিক্ষক দিবসের কার্ড — শিক্ষকদের জন্য বিনামূল্যে ধন্যবাদ বার্তা","description":"শিক্ষকদের ধন্যবাদ জানাতে বিনামূল্যে কার্ড।"},"ar":{"title":"بطاقات يوم المعلم — رسائل شكر مجانية للمعلمين","description":"بطاقات مجانية لشكر معلميك."}}'::jsonb)
  on conflict (id) do update set icon = excluded.icon, sort_order = excluded.sort_order, names = excluded.names, seo = excluded.seo;
insert into public.categories (id, icon, sort_order, names, seo) values ('christmas', '🎄', 24, '{"ko":"크리스마스","en":"Christmas","ja":"クリスマス","zh":"圣诞节","es":"Navidad","vi":"Giáng sinh","pt":"Natal","id":"Natal","fr":"Noël","th":"คริสต์มาส","hi":"क्रिसमस","tw":"聖誕節","de":"Weihnachten","it":"Natale","ru":"Рождество","tr":"Noel","ms":"Krismas","fil":"Pasko","bn":"বড়দিন","ar":"عيد الميلاد المجيد"}'::jsonb, '{"ko":{"title":"2026 크리스마스 카드 · 메리 크리스마스 이미지","description":"고급스러운 무료 2026 크리스마스 카드와 메리 크리스마스 이미지, 성탄 인사말. 가족·친구에게 바로 보내세요."},"en":{"title":"Christmas Cards 2026 — Free Merry Christmas Images","description":"Free Merry Christmas images and Christmas cards 2026 with warm holiday wishes to share on WhatsApp, Facebook or text."},"ja":{"title":"2026 クリスマスカード・メリークリスマス画像（無料）","description":"上品な無料クリスマスカードとメリークリスマス画像、メッセージ。LINEなどですぐ送れます。"},"zh":{"title":"2026圣诞贺卡 · 圣诞快乐图片","description":"精美的免费2026圣诞贺卡、圣诞快乐图片和祝福语，一键分享给家人朋友。"},"es":{"title":"Tarjetas de Navidad 2026 gratis — imágenes de Feliz Navidad","description":"Imágenes de Feliz Navidad y tarjetas navideñas gratis 2026 con frases para compartir por WhatsApp y Facebook."},"vi":{"title":"Thiệp Giáng sinh 2026 miễn phí · ảnh Merry Christmas","description":"Thiệp và ảnh chúc mừng Giáng sinh 2026 miễn phí, gửi ngay qua Messenger, Zalo, WhatsApp."},"pt":{"title":"Cartões de Natal 2026 grátis — imagens de Feliz Natal","description":"Imagens de Feliz Natal e cartões de Natal grátis 2026 com mensagens carinhosas para WhatsApp e Facebook."},"id":{"title":"Kartu Natal 2026 — gambar Selamat Natal gratis","description":"Gambar Selamat Natal dan kartu Natal 2026 gratis dengan ucapan hangat untuk keluarga dan teman."},"fr":{"title":"Cartes de Noël 2026 gratuites — images Joyeux Noël","description":"Images Joyeux Noël et cartes de Noël gratuites 2026 : vœux chaleureux à envoyer par WhatsApp, Facebook ou SMS en un geste."},"th":{"title":"การ์ดคริสต์มาส 2026 ฟรี · รูปสุขสันต์วันคริสต์มาส","description":"รูปสุขสันต์วันคริสต์มาสและการ์ดอวยพรคริสต์มาส 2026 ฟรี ส่งทาง LINE และ WhatsApp ได้ทันที"},"hi":{"title":"क्रिसमस कार्ड 2026 — मेरी क्रिसमस की मुफ़्त तस्वीरें","description":"मेरी क्रिसमस की मुफ़्त तस्वीरें और क्रिसमस कार्ड 2026, परिवार और दोस्तों को WhatsApp पर भेजें।"},"tw":{"title":"2026聖誕賀卡 · 聖誕快樂圖片","description":"精美的免費2026聖誕賀卡、聖誕快樂圖片和祝福語，一鍵分享給家人朋友。"},"de":{"title":"Weihnachtskarten 2026 — Kostenlose Frohe-Weihnachten-Bilder","description":"Kostenlose Frohe-Weihnachten-Bilder und Weihnachtskarten 2026 mit herzlichen Wünschen zum Teilen per WhatsApp, Facebook oder SMS."},"it":{"title":"Cartoline di Natale 2026 — Immagini di buon Natale gratis","description":"Immagini di buon Natale e cartoline natalizie 2026 gratuite, con calorosi auguri da condividere su WhatsApp, Facebook o SMS."},"ru":{"title":"Рождественские открытки 2026 — бесплатные картинки «С Рождеством»","description":"Бесплатные картинки «С Рождеством» и рождественские открытки 2026 с тёплыми пожеланиями для WhatsApp, Facebook или SMS."},"tr":{"title":"Noel Kartları 2026 — Ücretsiz Mutlu Noeller Görselleri","description":"WhatsApp, Facebook veya SMS ile paylaşabileceğiniz sıcak dileklerle ücretsiz mutlu Noeller görselleri ve 2026 Noel kartları."},"ms":{"title":"Kad Krismas 2026 — Gambar Selamat Hari Krismas Percuma","description":"Gambar Selamat Hari Krismas percuma dan kad Krismas 2026 dengan ucapan mesra untuk dikongsi melalui WhatsApp, Facebook atau SMS."},"fil":{"title":"Mga Christmas Card 2026 — Libreng Larawan ng Merry Christmas","description":"Libreng larawan ng Merry Christmas at Christmas card 2026 na may maiinit na pagbati na maibabahagi sa WhatsApp, Facebook o text."},"bn":{"title":"বড়দিনের কার্ড ২০২৬ — বিনামূল্যে শুভ বড়দিনের ছবি","description":"WhatsApp, Facebook বা এসএমএসে শেয়ার করার জন্য উষ্ণ শুভেচ্ছাসহ বিনামূল্যে শুভ বড়দিনের ছবি ও ২০২৬ সালের বড়দিনের কার্ড।"},"ar":{"title":"بطاقات عيد الميلاد المجيد 2026 — صور عيد ميلاد مجيد مجانية","description":"صور عيد ميلاد مجيد مجانية وبطاقات 2026 بتمنيات دافئة للمشاركة عبر WhatsApp أو Facebook أو الرسائل."}}'::jsonb)
  on conflict (id) do update set icon = excluded.icon, sort_order = excluded.sort_order, names = excluded.names, seo = excluded.seo;
insert into public.categories (id, icon, sort_order, names, seo) values ('new-year', '🐑', 25, '{"ko":"새해","en":"New Year","ja":"新年","zh":"新年","es":"Año Nuevo","vi":"Năm mới","pt":"Ano Novo","id":"Tahun Baru","fr":"Nouvel An","th":"ปีใหม่","hi":"नया साल","tw":"新年","de":"Neujahr","it":"Capodanno","ru":"Новый год","tr":"Yılbaşı","ms":"Tahun Baru","fil":"Bagong Taon","bn":"নতুন বছর","ar":"رأس السنة"}'::jsonb, '{"ko":{"title":"2027 새해 카드 · 정미년 붉은 양의 해","description":"2027년 정미년 붉은 양의 해 새해 인사카드와 덕담. 무료로 바로 보내세요."},"en":{"title":"Happy New Year 2027 Cards & Images — Free","description":"Free Happy New Year 2027 images and cards with New Year wishes to send on WhatsApp, Facebook or text."},"ja":{"title":"2027年 年賀カード・未年（ひつじ年）","description":"2027年 未年の無料年賀カード。"},"zh":{"title":"2027新年贺卡 · 丁未羊年","description":"2027丁未羊年免费新年贺卡与祝福。"},"es":{"title":"Feliz Año Nuevo 2027 — tarjetas e imágenes gratis","description":"Imágenes de Feliz Año Nuevo 2027 y tarjetas gratis con frases de Año Nuevo para WhatsApp y Facebook."},"vi":{"title":"Thiệp chúc mừng năm mới 2027 · Năm Đinh Mùi","description":"Thiệp năm mới 2027 Đinh Mùi miễn phí."},"pt":{"title":"Feliz Ano Novo 2027 — cartões e imagens grátis","description":"Imagens de Feliz Ano Novo 2027 e cartões grátis com mensagens de Ano Novo para WhatsApp e Facebook."},"id":{"title":"Kartu Tahun Baru 2027 — Tahun Kambing Api","description":"Kartu Tahun Baru 2027 gratis, Tahun Kambing Api."},"fr":{"title":"Bonne année 2027 — cartes de vœux et images gratuites","description":"Images Bonne année 2027 et cartes de vœux gratuites pour souhaiter santé et bonheur, à envoyer par WhatsApp ou Facebook."},"th":{"title":"สวัสดีปีใหม่ 2027 · การ์ดและรูปอวยพรปีใหม่ฟรี","description":"รูปสวัสดีปีใหม่ 2027 และการ์ดอวยพรปีใหม่ฟรี ส่งทาง LINE และ WhatsApp ได้ในแตะเดียว"},"hi":{"title":"नववर्ष 2027 कार्ड — हैप्पी न्यू ईयर की मुफ़्त तस्वीरें","description":"हैप्पी न्यू ईयर 2027 की मुफ़्त तस्वीरें और शुभकामना कार्ड, WhatsApp पर तुरंत भेजें।"},"tw":{"title":"2027新年賀卡 · 丁未羊年","description":"2027丁未羊年免費新年賀卡與祝福。"},"de":{"title":"Frohes neues Jahr 2027 — Kostenlose Karten & Bilder","description":"Kostenlose Bilder und Karten zum neuen Jahr 2027 mit Neujahrswünschen für WhatsApp, Facebook oder SMS."},"it":{"title":"Buon anno 2027 — Cartoline e immagini gratis","description":"Immagini e cartoline gratuite di buon anno 2027 con auguri da inviare su WhatsApp, Facebook o SMS."},"ru":{"title":"С Новым годом 2027 — бесплатные открытки и картинки","description":"Бесплатные картинки и открытки «С Новым годом 2027» с пожеланиями для WhatsApp, Facebook или SMS."},"tr":{"title":"Mutlu Yıllar 2027 Kartları ve Görselleri — Ücretsiz","description":"WhatsApp, Facebook veya SMS ile gönderebileceğiniz yeni yıl dilekleriyle ücretsiz Mutlu Yıllar 2027 görselleri ve kartları."},"ms":{"title":"Kad & Gambar Selamat Tahun Baru 2027 — Percuma","description":"Gambar dan kad Selamat Tahun Baru 2027 percuma dengan ucapan tahun baru untuk dihantar melalui WhatsApp, Facebook atau SMS."},"fil":{"title":"Mga Happy New Year 2027 Card at Larawan — Libre","description":"Libreng larawan at card ng Happy New Year 2027 na may pagbati para sa WhatsApp, Facebook o text."},"bn":{"title":"শুভ নববর্ষ ২০২৭ কার্ড ও ছবি — বিনামূল্যে","description":"WhatsApp, Facebook বা এসএমএসে পাঠানোর জন্য নববর্ষের শুভেচ্ছাসহ বিনামূল্যে শুভ নববর্ষ ২০২৭ ছবি ও কার্ড।"},"ar":{"title":"بطاقات وصور سنة سعيدة 2027 — مجانًا","description":"صور وبطاقات مجانية لسنة سعيدة 2027 مع تمنيات العام الجديد للإرسال عبر WhatsApp أو Facebook أو الرسائل."}}'::jsonb)
  on conflict (id) do update set icon = excluded.icon, sort_order = excluded.sort_order, names = excluded.names, seo = excluded.seo;
insert into public.categories (id, icon, sort_order, names, seo) values ('valentines', '💝', 26, '{"ko":"발렌타인데이","en":"Valentine''s Day","ja":"バレンタイン","zh":"情人节","es":"San Valentín","vi":"Valentine","pt":"Dia dos Namorados","id":"Hari Valentine","fr":"Saint-Valentin","th":"วาเลนไทน์","hi":"वैलेंटाइन डे","tw":"情人節","de":"Valentinstag","it":"San Valentino","ru":"День святого Валентина","tr":"Sevgililer Günü","ms":"Hari Valentine","fil":"Araw ng mga Puso","bn":"ভ্যালেন্টাইনস ডে","ar":"عيد الحب"}'::jsonb, '{"ko":{"title":"발렌타인데이 카드 · 사랑 고백 인사","description":"발렌타인데이에 보내는 달콤한 사랑 카드. 무료로 바로 보내세요."},"en":{"title":"Valentine''s Day Cards — Sweet Love Messages","description":"Free Valentine''s Day cards with sweet love messages."},"ja":{"title":"バレンタインカード・愛のメッセージ","description":"バレンタインに贈る無料のメッセージカード。"},"zh":{"title":"情人节贺卡 · 甜蜜告白","description":"情人节免费甜蜜爱情贺卡。"},"es":{"title":"Tarjetas de San Valentín — Mensajes de amor","description":"Tarjetas gratis de San Valentín con mensajes de amor."},"vi":{"title":"Thiệp Valentine · Lời yêu ngọt ngào","description":"Thiệp Valentine miễn phí với lời yêu thương ngọt ngào."},"pt":{"title":"Cartões de Dia dos Namorados — Mensagens de amor","description":"Cartões grátis de Dia dos Namorados com mensagens de amor."},"id":{"title":"Kartu Hari Valentine — Ucapan cinta","description":"Kartu Hari Valentine gratis dengan ucapan cinta yang manis."},"fr":{"title":"Cartes de Saint-Valentin — Messages d’amour","description":"Cartes de Saint-Valentin gratuites avec de doux messages."},"th":{"title":"การ์ดวาเลนไทน์ · ข้อความรักแสนหวาน","description":"การ์ดวาเลนไทน์ฟรีพร้อมข้อความรักแสนหวาน"},"hi":{"title":"वैलेंटाइन डे कार्ड — मीठे प्यार भरे संदेश","description":"मीठे प्यार भरे संदेशों वाले मुफ़्त वैलेंटाइन डे कार्ड।"},"tw":{"title":"情人節賀卡 · 甜蜜告白","description":"情人節免費甜蜜愛情賀卡。"},"de":{"title":"Valentinstagskarten — Liebevolle Botschaften","description":"Kostenlose Valentinstagskarten mit liebevollen Botschaften."},"it":{"title":"Cartoline di San Valentino — Dolci messaggi d’amore","description":"Cartoline di San Valentino gratuite con dolci messaggi d’amore."},"ru":{"title":"Открытки на День святого Валентина — нежные слова любви","description":"Бесплатные открытки на День святого Валентина с нежными словами любви."},"tr":{"title":"Sevgililer Günü Kartları — Tatlı Aşk Mesajları","description":"Tatlı aşk mesajlarıyla ücretsiz Sevgililer Günü kartları."},"ms":{"title":"Kad Hari Valentine — Mesej Cinta Manis","description":"Kad Hari Valentine percuma dengan mesej cinta yang manis."},"fil":{"title":"Mga Valentine''s Day Card — Matatamis na Mensahe ng Pag-ibig","description":"Libreng Valentine''s Day card na may matatamis na mensahe ng pag-ibig."},"bn":{"title":"ভ্যালেন্টাইনস ডে কার্ড — মিষ্টি ভালোবাসার বার্তা","description":"মিষ্টি ভালোবাসার বার্তাসহ বিনামূল্যে ভ্যালেন্টাইনস ডে কার্ড।"},"ar":{"title":"بطاقات عيد الحب — رسائل حب عذبة","description":"بطاقات عيد الحب مجانية مع رسائل حب عذبة."}}'::jsonb)
  on conflict (id) do update set icon = excluded.icon, sort_order = excluded.sort_order, names = excluded.names, seo = excluded.seo;
insert into public.categories (id, icon, sort_order, names, seo) values ('childrens-day', '🎈', 27, '{"ko":"어린이날","en":"Children''s Day","ja":"こどもの日","zh":"儿童节","es":"Día del Niño","vi":"Ngày Thiếu nhi","pt":"Dia das Crianças","id":"Hari Anak","fr":"Fête des enfants","th":"วันเด็ก","hi":"बाल दिवस","tw":"兒童節","de":"Kindertag","it":"Giornata dei bambini","ru":"День защиты детей","tr":"Çocuk Bayramı","ms":"Hari Kanak-kanak","fil":"Araw ng mga Bata","bn":"শিশু দিবস","ar":"يوم الطفل"}'::jsonb, '{"ko":{"title":"어린이날 카드 · 아이에게 보내는 축하 인사","description":"어린이날 아이와 손주에게 보내는 축하 카드. 무료로 바로 보내세요."},"en":{"title":"Children''s Day Cards — Wishes for Kids","description":"Free Children''s Day cards for your children and grandchildren."},"ja":{"title":"こどもの日カード・子どもへのお祝い","description":"こどもの日に子どもや孫へ贈る無料カード。"},"zh":{"title":"儿童节贺卡 · 送给孩子的祝福","description":"送给孩子和孙辈的免费儿童节贺卡。"},"es":{"title":"Tarjetas del Día del Niño — Deseos para los niños","description":"Tarjetas gratis del Día del Niño para hijos y nietos."},"vi":{"title":"Thiệp ngày Thiếu nhi · Lời chúc cho bé","description":"Thiệp ngày Thiếu nhi miễn phí gửi con và cháu."},"pt":{"title":"Cartões do Dia das Crianças — Mensagens para os pequenos","description":"Cartões grátis do Dia das Crianças para filhos e netos."},"id":{"title":"Kartu Hari Anak — Ucapan untuk anak","description":"Kartu Hari Anak gratis untuk anak dan cucu."},"fr":{"title":"Cartes de la fête des enfants — Vœux pour les petits","description":"Cartes gratuites pour la fête des enfants, pour enfants et petits-enfants."},"th":{"title":"การ์ดวันเด็ก · คำอวยพรสำหรับเด็ก","description":"การ์ดวันเด็กฟรีสำหรับลูกและหลาน"},"hi":{"title":"बाल दिवस कार्ड — बच्चों के लिए शुभकामनाएँ","description":"अपने बच्चों और नाती-पोतों के लिए मुफ़्त बाल दिवस कार्ड।"},"tw":{"title":"兒童節賀卡 · 送給孩子的祝福","description":"送給孩子和孫輩的免費兒童節賀卡。"},"de":{"title":"Kindertagskarten — Wünsche für Kinder","description":"Kostenlose Kindertagskarten für deine Kinder und Enkel."},"it":{"title":"Cartoline per la giornata dei bambini — Auguri per i più piccoli","description":"Cartoline gratuite per la giornata dei bambini, per i tuoi figli e nipoti."},"ru":{"title":"Открытки ко Дню защиты детей — пожелания детям","description":"Бесплатные открытки ко Дню защиты детей для ваших детей и внуков."},"tr":{"title":"Çocuk Bayramı Kartları — Çocuklara Dilekler","description":"Çocuklarınız ve torunlarınız için ücretsiz Çocuk Bayramı kartları."},"ms":{"title":"Kad Hari Kanak-kanak — Ucapan untuk Anak-anak","description":"Kad Hari Kanak-kanak percuma untuk anak dan cucu anda."},"fil":{"title":"Mga Card para sa Araw ng mga Bata — Bati para sa mga Bata","description":"Libreng Children''s Day card para sa iyong mga anak at apo."},"bn":{"title":"শিশু দিবসের কার্ড — শিশুদের জন্য শুভেচ্ছা","description":"আপনার সন্তান ও নাতি-নাতনিদের জন্য বিনামূল্যে শিশু দিবসের কার্ড।"},"ar":{"title":"بطاقات يوم الطفل — تمنيات للأطفال","description":"بطاقات يوم الطفل المجانية لأبنائك وأحفادك."}}'::jsonb)
  on conflict (id) do update set icon = excluded.icon, sort_order = excluded.sort_order, names = excluded.names, seo = excluded.seo;
insert into public.categories (id, icon, sort_order, names, seo) values ('wedding', '💍', 28, '{"ko":"청첩장","en":"Wedding Invitation","ja":"結婚式の招待状","zh":"婚礼请柬","es":"Invitación de boda","vi":"Thiệp cưới","pt":"Convite de casamento","id":"Undangan Pernikahan","fr":"Faire-part de mariage","th":"การ์ดเชิญงานแต่ง","hi":"विवाह निमंत्रण","tw":"結婚喜帖","de":"Hochzeitseinladung","it":"Invito di nozze","ru":"Свадебное приглашение","tr":"Düğün Davetiyesi","ms":"Jemputan Perkahwinan","fil":"Imbitasyon sa Kasal","bn":"বিয়ের আমন্ত্রণ","ar":"دعوة زفاف"}'::jsonb, '{"ko":{"title":"모바일 청첩장 · 내 사진으로 만드는 무료 결혼식 초대장","description":"사진을 직접 넣어 만드는 무료 모바일 청첩장. 회원가입 없이 바로 보내세요."},"en":{"title":"Wedding Invitations — Free, With Your Own Photo","description":"Make a free wedding invitation with your own photo and send it right away."},"ja":{"title":"結婚式の招待状・自分の写真で無料作成","description":"自分の写真を入れて作る無料の結婚式招待状。すぐに送れます。"},"zh":{"title":"婚礼请柬 · 用自己的照片免费制作","description":"放入自己的照片，免费制作婚礼请柬并立即发送。"},"es":{"title":"Invitaciones de boda — Gratis y con tu foto","description":"Crea gratis una invitación de boda con tu propia foto y envíala al instante."},"vi":{"title":"Thiệp cưới · Tự làm miễn phí với ảnh của bạn","description":"Làm thiệp cưới miễn phí với ảnh của bạn và gửi ngay."},"pt":{"title":"Convites de casamento — Grátis, com a sua foto","description":"Crie grátis um convite de casamento com a sua foto e envie na hora."},"id":{"title":"Undangan Pernikahan — Gratis dengan foto sendiri","description":"Buat undangan pernikahan gratis dengan foto sendiri dan kirim langsung."},"fr":{"title":"Faire-part de mariage — Gratuit, avec votre photo","description":"Créez gratuitement un faire-part de mariage avec votre photo et envoyez-le aussitôt."},"th":{"title":"การ์ดเชิญงานแต่ง · ทำฟรีด้วยรูปของคุณ","description":"ทำการ์ดเชิญงานแต่งฟรีด้วยรูปของคุณเองและส่งได้ทันที"},"hi":{"title":"विवाह निमंत्रण पत्र — मुफ़्त, अपनी फ़ोटो के साथ","description":"अपनी फ़ोटो के साथ मुफ़्त विवाह निमंत्रण बनाएँ और तुरंत भेजें।"},"tw":{"title":"結婚喜帖 · 用自己的照片免費製作","description":"放入自己的照片，免費製作結婚喜帖並立即傳送。"},"de":{"title":"Hochzeitseinladungen — Kostenlos, mit eigenem Foto","description":"Erstelle kostenlos eine Hochzeitseinladung mit deinem eigenen Foto und verschicke sie sofort."},"it":{"title":"Inviti di nozze — Gratis, con la tua foto","description":"Crea gratis un invito di nozze con la tua foto e invialo subito."},"ru":{"title":"Свадебные приглашения — бесплатно, с вашим фото","description":"Бесплатно создайте свадебное приглашение со своим фото и сразу отправьте его."},"tr":{"title":"Düğün Davetiyeleri — Ücretsiz, Kendi Fotoğrafınızla","description":"Kendi fotoğrafınızla ücretsiz bir düğün davetiyesi hazırlayın ve hemen gönderin."},"ms":{"title":"Jemputan Perkahwinan — Percuma, dengan Foto Sendiri","description":"Buat jemputan perkahwinan percuma dengan foto anda sendiri dan hantar segera."},"fil":{"title":"Mga Imbitasyon sa Kasal — Libre, may Sarili Mong Litrato","description":"Gumawa ng libreng imbitasyon sa kasal gamit ang sarili mong litrato at ipadala agad."},"bn":{"title":"বিয়ের আমন্ত্রণপত্র — বিনামূল্যে, নিজের ছবিসহ","description":"নিজের ছবি দিয়ে বিনামূল্যে বিয়ের আমন্ত্রণপত্র বানান এবং এখনই পাঠান।"},"ar":{"title":"دعوات الزفاف — مجانًا وبصورتك الخاصة","description":"اصنع دعوة زفاف مجانية بصورتك الخاصة وأرسلها فورًا."}}'::jsonb)
  on conflict (id) do update set icon = excluded.icon, sort_order = excluded.sort_order, names = excluded.names, seo = excluded.seo;
insert into public.categories (id, icon, sort_order, names, seo) values ('first-birthday', '🎂', 29, '{"ko":"돌잔치 초대장","en":"First Birthday Invitation","ja":"1歳の誕生日の招待状","zh":"周岁宴请柬","es":"Invitación de primer cumpleaños","vi":"Thiệp mời thôi nôi","pt":"Convite de primeiro aniversário","id":"Undangan Ulang Tahun Pertama","fr":"Invitation premier anniversaire","th":"การ์ดเชิญวันเกิดครบ 1 ขวบ","hi":"पहले जन्मदिन का निमंत्रण","tw":"週歲邀請卡","de":"Einladung zum 1. Geburtstag","it":"Invito per il primo compleanno","ru":"Приглашение на первый день рождения","tr":"1. Yaş Günü Daveti","ms":"Jemputan Hari Lahir Pertama","fil":"Imbitasyon sa Unang Kaarawan","bn":"প্রথম জন্মদিনের আমন্ত্রণ","ar":"دعوة عيد الميلاد الأول"}'::jsonb, '{"ko":{"title":"돌잔치 초대장 · 아기 사진으로 만드는 무료 초대장","description":"아기 사진을 직접 넣어 만드는 무료 돌잔치 초대장. 회원가입 없이 바로 보내세요."},"en":{"title":"First Birthday Invitations — Free, With Baby''s Photo","description":"Make a free first birthday invitation with your baby''s photo and send it right away."},"ja":{"title":"1歳の誕生日の招待状・赤ちゃんの写真で無料作成","description":"赤ちゃんの写真を入れて作る無料の招待状。すぐに送れます。"},"zh":{"title":"周岁宴请柬 · 用宝宝照片免费制作","description":"放入宝宝的照片，免费制作周岁宴请柬并立即发送。"},"es":{"title":"Invitaciones de primer cumpleaños — Gratis con la foto del bebé","description":"Crea gratis una invitación con la foto de tu bebé y envíala al instante."},"vi":{"title":"Thiệp mời thôi nôi · Miễn phí với ảnh của bé","description":"Làm thiệp mời thôi nôi miễn phí với ảnh của bé và gửi ngay."},"pt":{"title":"Convites de primeiro aniversário — Grátis com a foto do bebê","description":"Crie grátis um convite com a foto do seu bebê e envie na hora."},"id":{"title":"Undangan Ulang Tahun Pertama — Gratis dengan foto bayi","description":"Buat undangan gratis dengan foto bayi Anda dan kirim langsung."},"fr":{"title":"Invitations premier anniversaire — Gratuites avec la photo de bébé","description":"Créez gratuitement une invitation avec la photo de bébé et envoyez-la aussitôt."},"th":{"title":"การ์ดเชิญวันเกิดครบ 1 ขวบ · ทำฟรีด้วยรูปลูก","description":"ทำการ์ดเชิญฟรีด้วยรูปลูกของคุณและส่งได้ทันที"},"hi":{"title":"पहले जन्मदिन का निमंत्रण — मुफ़्त, शिशु की फ़ोटो के साथ","description":"शिशु की फ़ोटो के साथ पहले जन्मदिन का मुफ़्त निमंत्रण बनाएँ और तुरंत भेजें।"},"tw":{"title":"週歲邀請卡 · 用寶寶照片免費製作","description":"放入寶寶的照片，免費製作週歲邀請卡並立即傳送。"},"de":{"title":"Einladungen zum 1. Geburtstag — Kostenlos, mit Babyfoto","description":"Erstelle kostenlos eine Einladung zum ersten Geburtstag mit dem Foto deines Babys und verschicke sie sofort."},"it":{"title":"Inviti per il primo compleanno — Gratis, con la foto del bebè","description":"Crea gratis un invito per il primo compleanno con la foto del tuo bebè e invialo subito."},"ru":{"title":"Приглашения на первый день рождения — бесплатно, с фото малыша","description":"Бесплатно создайте приглашение на первый день рождения с фото малыша и сразу отправьте его."},"tr":{"title":"1. Yaş Günü Davetiyeleri — Ücretsiz, Bebeğinizin Fotoğrafıyla","description":"Bebeğinizin fotoğrafıyla ücretsiz bir ilk yaş günü davetiyesi hazırlayın ve hemen gönderin."},"ms":{"title":"Jemputan Hari Lahir Pertama — Percuma, dengan Foto Bayi","description":"Buat jemputan hari lahir pertama percuma dengan foto bayi anda dan hantar segera."},"fil":{"title":"Mga Imbitasyon sa Unang Kaarawan — Libre, may Litrato ng Sanggol","description":"Gumawa ng libreng imbitasyon sa unang kaarawan gamit ang litrato ng iyong sanggol at ipadala agad."},"bn":{"title":"প্রথম জন্মদিনের আমন্ত্রণপত্র — বিনামূল্যে, শিশুর ছবিসহ","description":"আপনার শিশুর ছবি দিয়ে বিনামূল্যে প্রথম জন্মদিনের আমন্ত্রণপত্র বানান এবং এখনই পাঠান।"},"ar":{"title":"دعوات عيد الميلاد الأول — مجانًا وبصورة الطفل","description":"اصنع دعوة مجانية لعيد الميلاد الأول بصورة طفلك وأرسلها فورًا."}}'::jsonb)
  on conflict (id) do update set icon = excluded.icon, sort_order = excluded.sort_order, names = excluded.names, seo = excluded.seo;
insert into public.categories (id, icon, sort_order, names, seo) values ('diwali', '🪔', 30, '{"ko":"디왈리","en":"Diwali","ja":"ディワリ","zh":"排灯节","es":"Diwali","vi":"Lễ hội Diwali","pt":"Diwali","id":"Diwali","fr":"Diwali","th":"ดิวาลี","hi":"दिवाली","tw":"排燈節","de":"Diwali","it":"Diwali","ru":"Дивали","tr":"Diwali","ms":"Deepavali","fil":"Diwali","bn":"দীপাবলি","ar":"ديوالي"}'::jsonb, '{"ko":{"title":"디왈리 카드 · 무료 인사 카드","description":"무료 디왈리 인사 카드. 회원가입 없이 바로 보내세요."},"en":{"title":"Diwali Cards — Free Greetings","description":"Free Diwali greeting cards to send right away, no sign-up needed."},"ja":{"title":"ディワリカード・無料あいさつカード","description":"無料のディワリカード。登録なしですぐに送れます。"},"zh":{"title":"排灯节贺卡 · 免费问候卡","description":"免费排灯节贺卡，无需注册，立即发送。"},"es":{"title":"Tarjetas de Diwali — Saludos gratis","description":"Tarjetas de Diwali gratis para enviar al instante, sin registro."},"vi":{"title":"Thiệp Lễ hội Diwali — Lời chúc miễn phí","description":"Thiệp Lễ hội Diwali miễn phí, gửi ngay không cần đăng ký."},"pt":{"title":"Cartões de Diwali — Saudações grátis","description":"Cartões de Diwali grátis para enviar na hora, sem cadastro."},"id":{"title":"Kartu Diwali — Ucapan Gratis","description":"Kartu ucapan Diwali gratis, kirim langsung tanpa daftar."},"fr":{"title":"Cartes Diwali — Vœux gratuits","description":"Cartes de vœux Diwali gratuites à envoyer tout de suite, sans inscription."},"th":{"title":"การ์ดดิวาลี — คำอวยพรฟรี","description":"การ์ดอวยพรดิวาลีฟรี ส่งได้ทันทีไม่ต้องสมัคร"},"hi":{"title":"दिवाली कार्ड — मुफ़्त शुभकामनाएँ","description":"मुफ़्त दिवाली शुभकामना कार्ड, बिना साइन-अप तुरंत भेजें।"},"tw":{"title":"排燈節賀卡 · 免費問候卡","description":"免費排燈節賀卡，無需註冊，立即傳送。"},"de":{"title":"Diwali-Karten — Kostenlose Grüße","description":"Kostenlose Diwali-Grußkarten zum sofortigen Versenden, ohne Anmeldung."},"it":{"title":"Cartoline di Diwali — Auguri gratis","description":"Cartoline di auguri per Diwali gratuite da inviare subito, senza registrazione."},"ru":{"title":"Открытки на Дивали — бесплатные поздравления","description":"Бесплатные открытки на Дивали: отправляйте сразу, без регистрации."},"tr":{"title":"Diwali Kartları — Ücretsiz Tebrikler","description":"Kayıt gerektirmeden hemen gönderebileceğiniz ücretsiz Diwali tebrik kartları."},"ms":{"title":"Kad Deepavali — Ucapan Percuma","description":"Kad ucapan Deepavali percuma untuk dihantar segera tanpa perlu mendaftar."},"fil":{"title":"Mga Diwali Card — Libreng Pagbati","description":"Libreng Diwali greeting card na maipapadala agad, walang kailangang pagpaparehistro."},"bn":{"title":"দীপাবলি কার্ড — বিনামূল্যে শুভেচ্ছা","description":"নিবন্ধন ছাড়াই এখনই পাঠানোর জন্য বিনামূল্যে দীপাবলির শুভেচ্ছা কার্ড।"},"ar":{"title":"بطاقات ديوالي — تهانٍ مجانية","description":"بطاقات تهنئة ديوالي مجانية للإرسال فورًا دون تسجيل."}}'::jsonb)
  on conflict (id) do update set icon = excluded.icon, sort_order = excluded.sort_order, names = excluded.names, seo = excluded.seo;
insert into public.categories (id, icon, sort_order, names, seo) values ('holi', '🎨', 31, '{"ko":"홀리","en":"Holi","ja":"ホーリー","zh":"洒红节","es":"Holi","vi":"Lễ hội Holi","pt":"Holi","id":"Holi","fr":"Holi","th":"โฮลี","hi":"होली","tw":"灑紅節","de":"Holi","it":"Holi","ru":"Холи","tr":"Holi","ms":"Holi","fil":"Holi","bn":"হোলি","ar":"هولي"}'::jsonb, '{"ko":{"title":"홀리 카드 · 무료 인사 카드","description":"무료 홀리 인사 카드. 회원가입 없이 바로 보내세요."},"en":{"title":"Holi Cards — Free Greetings","description":"Free Holi greeting cards to send right away, no sign-up needed."},"ja":{"title":"ホーリーカード・無料あいさつカード","description":"無料のホーリーカード。登録なしですぐに送れます。"},"zh":{"title":"洒红节贺卡 · 免费问候卡","description":"免费洒红节贺卡，无需注册，立即发送。"},"es":{"title":"Tarjetas de Holi — Saludos gratis","description":"Tarjetas de Holi gratis para enviar al instante, sin registro."},"vi":{"title":"Thiệp Lễ hội Holi — Lời chúc miễn phí","description":"Thiệp Lễ hội Holi miễn phí, gửi ngay không cần đăng ký."},"pt":{"title":"Cartões de Holi — Saudações grátis","description":"Cartões de Holi grátis para enviar na hora, sem cadastro."},"id":{"title":"Kartu Holi — Ucapan Gratis","description":"Kartu ucapan Holi gratis, kirim langsung tanpa daftar."},"fr":{"title":"Cartes Holi — Vœux gratuits","description":"Cartes de vœux Holi gratuites à envoyer tout de suite, sans inscription."},"th":{"title":"การ์ดโฮลี — คำอวยพรฟรี","description":"การ์ดอวยพรโฮลีฟรี ส่งได้ทันทีไม่ต้องสมัคร"},"hi":{"title":"होली कार्ड — मुफ़्त शुभकामनाएँ","description":"मुफ़्त होली शुभकामना कार्ड, बिना साइन-अप तुरंत भेजें।"},"tw":{"title":"灑紅節賀卡 · 免費問候卡","description":"免費灑紅節賀卡，無需註冊，立即傳送。"},"de":{"title":"Holi-Karten — Kostenlose Grüße","description":"Kostenlose Holi-Grußkarten zum sofortigen Versenden, ohne Anmeldung."},"it":{"title":"Cartoline di Holi — Auguri gratis","description":"Cartoline di auguri per Holi gratuite da inviare subito, senza registrazione."},"ru":{"title":"Открытки на Холи — бесплатные поздравления","description":"Бесплатные открытки на Холи: отправляйте сразу, без регистрации."},"tr":{"title":"Holi Kartları — Ücretsiz Tebrikler","description":"Kayıt gerektirmeden hemen gönderebileceğiniz ücretsiz Holi tebrik kartları."},"ms":{"title":"Kad Holi — Ucapan Percuma","description":"Kad ucapan Holi percuma untuk dihantar segera tanpa perlu mendaftar."},"fil":{"title":"Mga Holi Card — Libreng Pagbati","description":"Libreng Holi greeting card na maipapadala agad, walang kailangang pagpaparehistro."},"bn":{"title":"হোলি কার্ড — বিনামূল্যে শুভেচ্ছা","description":"নিবন্ধন ছাড়াই এখনই পাঠানোর জন্য বিনামূল্যে হোলির শুভেচ্ছা কার্ড।"},"ar":{"title":"بطاقات هولي — تهانٍ مجانية","description":"بطاقات تهنئة هولي مجانية للإرسال فورًا دون تسجيل."}}'::jsonb)
  on conflict (id) do update set icon = excluded.icon, sort_order = excluded.sort_order, names = excluded.names, seo = excluded.seo;
insert into public.categories (id, icon, sort_order, names, seo) values ('raksha-bandhan', '🎀', 32, '{"ko":"락샤 반단","en":"Raksha Bandhan","ja":"ラクシャ・バンダン","zh":"拉克沙班丹节","es":"Raksha Bandhan","vi":"Raksha Bandhan","pt":"Raksha Bandhan","id":"Raksha Bandhan","fr":"Raksha Bandhan","th":"รักษาบันธัน","hi":"रक्षाबंधन","tw":"拉克沙班丹節","de":"Raksha Bandhan","it":"Raksha Bandhan","ru":"Ракша бандхан","tr":"Raksha Bandhan","ms":"Raksha Bandhan","fil":"Raksha Bandhan","bn":"রাখি বন্ধন","ar":"راكشا بانداهان"}'::jsonb, '{"ko":{"title":"락샤 반단 카드 · 무료 인사 카드","description":"무료 락샤 반단 인사 카드. 회원가입 없이 바로 보내세요."},"en":{"title":"Raksha Bandhan Cards — Free Greetings","description":"Free Raksha Bandhan greeting cards to send right away, no sign-up needed."},"ja":{"title":"ラクシャ・バンダンカード・無料あいさつカード","description":"無料のラクシャ・バンダンカード。登録なしですぐに送れます。"},"zh":{"title":"拉克沙班丹节贺卡 · 免费问候卡","description":"免费拉克沙班丹节贺卡，无需注册，立即发送。"},"es":{"title":"Tarjetas de Raksha Bandhan — Saludos gratis","description":"Tarjetas de Raksha Bandhan gratis para enviar al instante, sin registro."},"vi":{"title":"Thiệp Raksha Bandhan — Lời chúc miễn phí","description":"Thiệp Raksha Bandhan miễn phí, gửi ngay không cần đăng ký."},"pt":{"title":"Cartões de Raksha Bandhan — Saudações grátis","description":"Cartões de Raksha Bandhan grátis para enviar na hora, sem cadastro."},"id":{"title":"Kartu Raksha Bandhan — Ucapan Gratis","description":"Kartu ucapan Raksha Bandhan gratis, kirim langsung tanpa daftar."},"fr":{"title":"Cartes Raksha Bandhan — Vœux gratuits","description":"Cartes de vœux Raksha Bandhan gratuites à envoyer tout de suite, sans inscription."},"th":{"title":"การ์ดรักษาบันธัน — คำอวยพรฟรี","description":"การ์ดอวยพรรักษาบันธันฟรี ส่งได้ทันทีไม่ต้องสมัคร"},"hi":{"title":"रक्षाबंधन कार्ड — मुफ़्त शुभकामनाएँ","description":"मुफ़्त रक्षाबंधन शुभकामना कार्ड, बिना साइन-अप तुरंत भेजें।"},"tw":{"title":"拉克沙班丹節賀卡 · 免費問候卡","description":"免費拉克沙班丹節賀卡，無需註冊，立即傳送。"},"de":{"title":"Raksha-Bandhan-Karten — Kostenlose Grüße","description":"Kostenlose Raksha-Bandhan-Grußkarten zum sofortigen Versenden, ohne Anmeldung."},"it":{"title":"Cartoline di Raksha Bandhan — Auguri gratis","description":"Cartoline di auguri per Raksha Bandhan gratuite da inviare subito, senza registrazione."},"ru":{"title":"Открытки на Ракша бандхан — бесплатные поздравления","description":"Бесплатные открытки на Ракша бандхан: отправляйте сразу, без регистрации."},"tr":{"title":"Raksha Bandhan Kartları — Ücretsiz Tebrikler","description":"Kayıt gerektirmeden hemen gönderebileceğiniz ücretsiz Raksha Bandhan tebrik kartları."},"ms":{"title":"Kad Raksha Bandhan — Ucapan Percuma","description":"Kad ucapan Raksha Bandhan percuma untuk dihantar segera tanpa perlu mendaftar."},"fil":{"title":"Mga Raksha Bandhan Card — Libreng Pagbati","description":"Libreng Raksha Bandhan greeting card na maipapadala agad, walang kailangang pagpaparehistro."},"bn":{"title":"রাখি বন্ধন কার্ড — বিনামূল্যে শুভেচ্ছা","description":"নিবন্ধন ছাড়াই এখনই পাঠানোর জন্য বিনামূল্যে রাখি বন্ধনের শুভেচ্ছা কার্ড।"},"ar":{"title":"بطاقات راكشا بانداهان — تهانٍ مجانية","description":"بطاقات تهنئة راكشا بانداهان مجانية للإرسال فورًا دون تسجيل."}}'::jsonb)
  on conflict (id) do update set icon = excluded.icon, sort_order = excluded.sort_order, names = excluded.names, seo = excluded.seo;
insert into public.categories (id, icon, sort_order, names, seo) values ('india-independence', '🪁', 33, '{"ko":"인도 독립기념일","en":"India Independence Day","ja":"インド独立記念日","zh":"印度独立日","es":"Independencia de la India","vi":"Ngày Độc lập Ấn Độ","pt":"Independência da Índia","id":"Kemerdekaan India","fr":"Indépendance de l''Inde","th":"วันอิสรภาพอินเดีย","hi":"स्वतंत्रता दिवस","tw":"印度獨立日","de":"Unabhängigkeitstag Indiens","it":"Giorno dell’Indipendenza dell’India","ru":"День независимости Индии","tr":"Hindistan Bağımsızlık Günü","ms":"Hari Kemerdekaan India","fil":"Araw ng Kalayaan ng India","bn":"ভারতের স্বাধীনতা দিবস","ar":"يوم استقلال الهند"}'::jsonb, '{"ko":{"title":"인도 독립기념일 카드 · 무료 인사 카드","description":"무료 인도 독립기념일 인사 카드. 회원가입 없이 바로 보내세요."},"en":{"title":"India Independence Day Cards — Free Greetings","description":"Free India Independence Day greeting cards to send right away, no sign-up needed."},"ja":{"title":"インド独立記念日カード・無料あいさつカード","description":"無料のインド独立記念日カード。登録なしですぐに送れます。"},"zh":{"title":"印度独立日贺卡 · 免费问候卡","description":"免费印度独立日贺卡，无需注册，立即发送。"},"es":{"title":"Tarjetas de Independencia de la India — Saludos gratis","description":"Tarjetas de Independencia de la India gratis para enviar al instante, sin registro."},"vi":{"title":"Thiệp Ngày Độc lập Ấn Độ — Lời chúc miễn phí","description":"Thiệp Ngày Độc lập Ấn Độ miễn phí, gửi ngay không cần đăng ký."},"pt":{"title":"Cartões de Independência da Índia — Saudações grátis","description":"Cartões de Independência da Índia grátis para enviar na hora, sem cadastro."},"id":{"title":"Kartu Kemerdekaan India — Ucapan Gratis","description":"Kartu ucapan Kemerdekaan India gratis, kirim langsung tanpa daftar."},"fr":{"title":"Cartes Indépendance de l''Inde — Vœux gratuits","description":"Cartes de vœux Indépendance de l''Inde gratuites à envoyer tout de suite, sans inscription."},"th":{"title":"การ์ดวันอิสรภาพอินเดีย — คำอวยพรฟรี","description":"การ์ดอวยพรวันอิสรภาพอินเดียฟรี ส่งได้ทันทีไม่ต้องสมัคร"},"hi":{"title":"स्वतंत्रता दिवस कार्ड — मुफ़्त शुभकामनाएँ","description":"मुफ़्त स्वतंत्रता दिवस शुभकामना कार्ड, बिना साइन-अप तुरंत भेजें।"},"tw":{"title":"印度獨立日賀卡 · 免費問候卡","description":"免費印度獨立日賀卡，無需註冊，立即傳送。"},"de":{"title":"Karten zum Unabhängigkeitstag Indiens — Kostenlose Grüße","description":"Kostenlose Grußkarten zum Unabhängigkeitstag Indiens zum sofortigen Versenden, ohne Anmeldung."},"it":{"title":"Cartoline per il Giorno dell’Indipendenza dell’India — Auguri gratis","description":"Cartoline di auguri gratuite per il Giorno dell’Indipendenza dell’India da inviare subito, senza registrazione."},"ru":{"title":"Открытки ко Дню независимости Индии — бесплатные поздравления","description":"Бесплатные открытки ко Дню независимости Индии: отправляйте сразу, без регистрации."},"tr":{"title":"Hindistan Bağımsızlık Günü Kartları — Ücretsiz Tebrikler","description":"Kayıt gerektirmeden hemen gönderebileceğiniz ücretsiz Hindistan Bağımsızlık Günü tebrik kartları."},"ms":{"title":"Kad Hari Kemerdekaan India — Ucapan Percuma","description":"Kad ucapan Hari Kemerdekaan India percuma untuk dihantar segera tanpa perlu mendaftar."},"fil":{"title":"Mga Card para sa Araw ng Kalayaan ng India — Libreng Pagbati","description":"Libreng greeting card para sa Araw ng Kalayaan ng India na maipapadala agad, walang kailangang pagpaparehistro."},"bn":{"title":"ভারতের স্বাধীনতা দিবসের কার্ড — বিনামূল্যে শুভেচ্ছা","description":"নিবন্ধন ছাড়াই এখনই পাঠানোর জন্য ভারতের স্বাধীনতা দিবসের বিনামূল্যে শুভেচ্ছা কার্ড।"},"ar":{"title":"بطاقات يوم استقلال الهند — تهانٍ مجانية","description":"بطاقات تهنئة يوم استقلال الهند مجانية للإرسال فورًا دون تسجيل."}}'::jsonb)
  on conflict (id) do update set icon = excluded.icon, sort_order = excluded.sort_order, names = excluded.names, seo = excluded.seo;
insert into public.categories (id, icon, sort_order, names, seo) values ('ganesh-chaturthi', '🐘', 34, '{"ko":"가네쉬 차투르티","en":"Ganesh Chaturthi","ja":"ガネーシャ祭","zh":"象神节","es":"Ganesh Chaturthi","vi":"Lễ hội Ganesh","pt":"Ganesh Chaturthi","id":"Ganesh Chaturthi","fr":"Ganesh Chaturthi","th":"คเณศจตุรถี","hi":"गणेश चतुर्थी","tw":"象神節","de":"Ganesh Chaturthi","it":"Ganesh Chaturthi","ru":"Ганеш-чатурти","tr":"Ganesh Chaturthi","ms":"Ganesh Chaturthi","fil":"Ganesh Chaturthi","bn":"গণেশ চতুর্থী","ar":"غانيش شاتورثي"}'::jsonb, '{"ko":{"title":"가네쉬 차투르티 카드 · 무료 인사 카드","description":"무료 가네쉬 차투르티 인사 카드. 회원가입 없이 바로 보내세요."},"en":{"title":"Ganesh Chaturthi Cards — Free Greetings","description":"Free Ganesh Chaturthi greeting cards to send right away, no sign-up needed."},"ja":{"title":"ガネーシャ祭カード・無料あいさつカード","description":"無料のガネーシャ祭カード。登録なしですぐに送れます。"},"zh":{"title":"象神节贺卡 · 免费问候卡","description":"免费象神节贺卡，无需注册，立即发送。"},"es":{"title":"Tarjetas de Ganesh Chaturthi — Saludos gratis","description":"Tarjetas de Ganesh Chaturthi gratis para enviar al instante, sin registro."},"vi":{"title":"Thiệp Lễ hội Ganesh — Lời chúc miễn phí","description":"Thiệp Lễ hội Ganesh miễn phí, gửi ngay không cần đăng ký."},"pt":{"title":"Cartões de Ganesh Chaturthi — Saudações grátis","description":"Cartões de Ganesh Chaturthi grátis para enviar na hora, sem cadastro."},"id":{"title":"Kartu Ganesh Chaturthi — Ucapan Gratis","description":"Kartu ucapan Ganesh Chaturthi gratis, kirim langsung tanpa daftar."},"fr":{"title":"Cartes Ganesh Chaturthi — Vœux gratuits","description":"Cartes de vœux Ganesh Chaturthi gratuites à envoyer tout de suite, sans inscription."},"th":{"title":"การ์ดคเณศจตุรถี — คำอวยพรฟรี","description":"การ์ดอวยพรคเณศจตุรถีฟรี ส่งได้ทันทีไม่ต้องสมัคร"},"hi":{"title":"गणेश चतुर्थी कार्ड — मुफ़्त शुभकामनाएँ","description":"मुफ़्त गणेश चतुर्थी शुभकामना कार्ड, बिना साइन-अप तुरंत भेजें।"},"tw":{"title":"象神節賀卡 · 免費問候卡","description":"免費象神節賀卡，無需註冊，立即傳送。"},"de":{"title":"Ganesh-Chaturthi-Karten — Kostenlose Grüße","description":"Kostenlose Ganesh-Chaturthi-Grußkarten zum sofortigen Versenden, ohne Anmeldung."},"it":{"title":"Cartoline di Ganesh Chaturthi — Auguri gratis","description":"Cartoline di auguri per Ganesh Chaturthi gratuite da inviare subito, senza registrazione."},"ru":{"title":"Открытки на Ганеш-чатурти — бесплатные поздравления","description":"Бесплатные открытки на Ганеш-чатурти: отправляйте сразу, без регистрации."},"tr":{"title":"Ganesh Chaturthi Kartları — Ücretsiz Tebrikler","description":"Kayıt gerektirmeden hemen gönderebileceğiniz ücretsiz Ganesh Chaturthi tebrik kartları."},"ms":{"title":"Kad Ganesh Chaturthi — Ucapan Percuma","description":"Kad ucapan Ganesh Chaturthi percuma untuk dihantar segera tanpa perlu mendaftar."},"fil":{"title":"Mga Ganesh Chaturthi Card — Libreng Pagbati","description":"Libreng Ganesh Chaturthi greeting card na maipapadala agad, walang kailangang pagpaparehistro."},"bn":{"title":"গণেশ চতুর্থী কার্ড — বিনামূল্যে শুভেচ্ছা","description":"নিবন্ধন ছাড়াই এখনই পাঠানোর জন্য বিনামূল্যে গণেশ চতুর্থীর শুভেচ্ছা কার্ড।"},"ar":{"title":"بطاقات غانيش شاتورثي — تهانٍ مجانية","description":"بطاقات تهنئة غانيش شاتورثي مجانية للإرسال فورًا دون تسجيل."}}'::jsonb)
  on conflict (id) do update set icon = excluded.icon, sort_order = excluded.sort_order, names = excluded.names, seo = excluded.seo;
insert into public.categories (id, icon, sort_order, names, seo) values ('navratri', '🏹', 35, '{"ko":"나브라트리·두세라","en":"Navratri & Dussehra","ja":"ナヴラートリ・ダシャラー","zh":"九夜节·十胜节","es":"Navratri y Dussehra","vi":"Navratri & Dussehra","pt":"Navratri e Dussehra","id":"Navratri & Dussehra","fr":"Navratri et Dussehra","th":"นวราตรีและดุสเสห์รา","hi":"नवरात्रि और दशहरा","tw":"九夜節·十勝節","de":"Navratri & Dussehra","it":"Navratri e Dussehra","ru":"Навратри и Дассера","tr":"Navratri ve Dussehra","ms":"Navratri & Dussehra","fil":"Navratri at Dussehra","bn":"নবরাত্রি ও দশেরা","ar":"نافراتري ودوسهرا"}'::jsonb, '{"ko":{"title":"나브라트리·두세라 카드 · 무료 인사 카드","description":"무료 나브라트리·두세라 인사 카드. 회원가입 없이 바로 보내세요."},"en":{"title":"Navratri & Dussehra Cards — Free Greetings","description":"Free Navratri & Dussehra greeting cards to send right away, no sign-up needed."},"ja":{"title":"ナヴラートリ・ダシャラーカード・無料あいさつカード","description":"無料のナヴラートリ・ダシャラーカード。登録なしですぐに送れます。"},"zh":{"title":"九夜节·十胜节贺卡 · 免费问候卡","description":"免费九夜节·十胜节贺卡，无需注册，立即发送。"},"es":{"title":"Tarjetas de Navratri y Dussehra — Saludos gratis","description":"Tarjetas de Navratri y Dussehra gratis para enviar al instante, sin registro."},"vi":{"title":"Thiệp Navratri & Dussehra — Lời chúc miễn phí","description":"Thiệp Navratri & Dussehra miễn phí, gửi ngay không cần đăng ký."},"pt":{"title":"Cartões de Navratri e Dussehra — Saudações grátis","description":"Cartões de Navratri e Dussehra grátis para enviar na hora, sem cadastro."},"id":{"title":"Kartu Navratri & Dussehra — Ucapan Gratis","description":"Kartu ucapan Navratri & Dussehra gratis, kirim langsung tanpa daftar."},"fr":{"title":"Cartes Navratri et Dussehra — Vœux gratuits","description":"Cartes de vœux Navratri et Dussehra gratuites à envoyer tout de suite, sans inscription."},"th":{"title":"การ์ดนวราตรีและดุสเสห์รา — คำอวยพรฟรี","description":"การ์ดอวยพรนวราตรีและดุสเสห์ราฟรี ส่งได้ทันทีไม่ต้องสมัคร"},"hi":{"title":"नवरात्रि और दशहरा कार्ड — मुफ़्त शुभकामनाएँ","description":"मुफ़्त नवरात्रि और दशहरा शुभकामना कार्ड, बिना साइन-अप तुरंत भेजें।"},"tw":{"title":"九夜節·十勝節賀卡 · 免費問候卡","description":"免費九夜節·十勝節賀卡，無需註冊，立即傳送。"},"de":{"title":"Navratri- & Dussehra-Karten — Kostenlose Grüße","description":"Kostenlose Navratri- und Dussehra-Grußkarten zum sofortigen Versenden, ohne Anmeldung."},"it":{"title":"Cartoline di Navratri e Dussehra — Auguri gratis","description":"Cartoline di auguri per Navratri e Dussehra gratuite da inviare subito, senza registrazione."},"ru":{"title":"Открытки на Навратри и Дассеру — бесплатные поздравления","description":"Бесплатные открытки на Навратри и Дассеру: отправляйте сразу, без регистрации."},"tr":{"title":"Navratri ve Dussehra Kartları — Ücretsiz Tebrikler","description":"Kayıt gerektirmeden hemen gönderebileceğiniz ücretsiz Navratri ve Dussehra tebrik kartları."},"ms":{"title":"Kad Navratri & Dussehra — Ucapan Percuma","description":"Kad ucapan Navratri & Dussehra percuma untuk dihantar segera tanpa perlu mendaftar."},"fil":{"title":"Mga Navratri at Dussehra Card — Libreng Pagbati","description":"Libreng Navratri at Dussehra greeting card na maipapadala agad, walang kailangang pagpaparehistro."},"bn":{"title":"নবরাত্রি ও দশেরা কার্ড — বিনামূল্যে শুভেচ্ছা","description":"নিবন্ধন ছাড়াই এখনই পাঠানোর জন্য বিনামূল্যে নবরাত্রি ও দশেরার শুভেচ্ছা কার্ড।"},"ar":{"title":"بطاقات نافراتري ودوسهرا — تهانٍ مجانية","description":"بطاقات تهنئة نافراتري ودوسهرا مجانية للإرسال فورًا دون تسجيل."}}'::jsonb)
  on conflict (id) do update set icon = excluded.icon, sort_order = excluded.sort_order, names = excluded.names, seo = excluded.seo;
insert into public.categories (id, icon, sort_order, names, seo) values ('eid', '🕌', 36, '{"ko":"이드","en":"Eid","ja":"イード","zh":"开斋节","es":"Eid","vi":"Lễ Eid","pt":"Eid","id":"Idulfitri","fr":"Aïd","th":"วันอีด","hi":"ईद","tw":"開齋節","de":"Eid","it":"Eid","ru":"Ид","tr":"Bayram","ms":"Hari Raya","fil":"Eid","bn":"ঈদ","ar":"العيد"}'::jsonb, '{"ko":{"title":"이드 카드 · 무료 인사 카드","description":"무료 이드 인사 카드. 회원가입 없이 바로 보내세요."},"en":{"title":"Eid Cards — Free Greetings","description":"Free Eid greeting cards to send right away, no sign-up needed."},"ja":{"title":"イードカード・無料あいさつカード","description":"無料のイードカード。登録なしですぐに送れます。"},"zh":{"title":"开斋节贺卡 · 免费问候卡","description":"免费开斋节贺卡，无需注册，立即发送。"},"es":{"title":"Tarjetas de Eid — Saludos gratis","description":"Tarjetas de Eid gratis para enviar al instante, sin registro."},"vi":{"title":"Thiệp Lễ Eid — Lời chúc miễn phí","description":"Thiệp Lễ Eid miễn phí, gửi ngay không cần đăng ký."},"pt":{"title":"Cartões de Eid — Saudações grátis","description":"Cartões de Eid grátis para enviar na hora, sem cadastro."},"id":{"title":"Kartu Idulfitri — Ucapan Gratis","description":"Kartu ucapan Idulfitri gratis, kirim langsung tanpa daftar."},"fr":{"title":"Cartes Aïd — Vœux gratuits","description":"Cartes de vœux Aïd gratuites à envoyer tout de suite, sans inscription."},"th":{"title":"การ์ดวันอีด — คำอวยพรฟรี","description":"การ์ดอวยพรวันอีดฟรี ส่งได้ทันทีไม่ต้องสมัคร"},"hi":{"title":"ईद कार्ड — मुफ़्त शुभकामनाएँ","description":"मुफ़्त ईद शुभकामना कार्ड, बिना साइन-अप तुरंत भेजें।"},"tw":{"title":"開齋節賀卡 · 免費問候卡","description":"免費開齋節賀卡，無需註冊，立即傳送。"},"de":{"title":"Eid-Karten — Kostenlose Grüße","description":"Kostenlose Eid-Grußkarten zum sofortigen Versenden, ohne Anmeldung."},"it":{"title":"Cartoline di Eid — Auguri gratis","description":"Cartoline di auguri per Eid gratuite da inviare subito, senza registrazione."},"ru":{"title":"Открытки на Ид — бесплатные поздравления","description":"Бесплатные открытки на Ид: отправляйте сразу, без регистрации."},"tr":{"title":"Bayram Kartları — Ücretsiz Tebrikler","description":"Kayıt gerektirmeden hemen gönderebileceğiniz ücretsiz bayram tebrik kartları."},"ms":{"title":"Kad Hari Raya — Ucapan Percuma","description":"Kad ucapan Hari Raya percuma untuk dihantar segera tanpa perlu mendaftar."},"fil":{"title":"Mga Eid Card — Libreng Pagbati","description":"Libreng Eid greeting card na maipapadala agad, walang kailangang pagpaparehistro."},"bn":{"title":"ঈদ কার্ড — বিনামূল্যে শুভেচ্ছা","description":"নিবন্ধন ছাড়াই এখনই পাঠানোর জন্য বিনামূল্যে ঈদের শুভেচ্ছা কার্ড।"},"ar":{"title":"بطاقات العيد — تهانٍ مجانية","description":"بطاقات تهنئة العيد مجانية للإرسال فورًا دون تسجيل."}}'::jsonb)
  on conflict (id) do update set icon = excluded.icon, sort_order = excluded.sort_order, names = excluded.names, seo = excluded.seo;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('good-morning-001', 'good-morning', '{"theme":"sunrise","palette":["#FFB36B","#FFDCA8","#FF7E5F"],"seed":7919}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#3B2A14","position":"top","panel":true}'::jsonb, true, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('good-morning-001', 'ko', '좋은 아침입니다', '오늘도 건강하고 행복한 하루 보내세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-001', 'en', 'Good Morning!', 'Wishing you a beautiful and happy day.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-001', 'ja', 'おはようございます', '今日も元気で素敵な一日を。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-001', 'zh', '早上好', '祝你今天健康快乐，一切美好。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-001', 'es', '¡Buenos días!', 'Que tengas un día hermoso y feliz.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-001', 'vi', 'Chào buổi sáng', 'Chúc bạn một ngày khỏe mạnh và hạnh phúc.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-001', 'pt', 'Bom dia!', 'Tenha um dia lindo e feliz.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-001', 'id', 'Selamat pagi!', 'Semoga harimu indah dan bahagia.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-001', 'fr', 'Bonjour !', 'Je vous souhaite une belle et heureuse journée.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-001', 'th', 'สวัสดีตอนเช้า', 'ขอให้วันนี้เป็นวันที่สดใสและมีความสุข')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-001', 'hi', 'सुप्रभात!', 'आपका दिन सुंदर और खुशियों भरा हो।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-001', 'tw', '早安', '祝你今天健康快樂，一切美好。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-001', 'de', 'Guten Morgen!', 'Ich wünsche dir einen schönen und glücklichen Tag.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-001', 'it', 'Buongiorno!', 'Ti auguro una giornata bella e felice.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-001', 'ru', 'Доброе утро!', 'Желаю вам прекрасного и счастливого дня.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-001', 'tr', 'Günaydın!', 'Sana güzel ve mutlu bir gün diliyorum.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-001', 'ms', 'Selamat pagi!', 'Semoga hari anda indah dan bahagia.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-001', 'fil', 'Magandang umaga!', 'Nawa''y maging maganda at masaya ang iyong araw.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-001', 'bn', 'শুভ সকাল!', 'আপনার দিনটি সুন্দর ও আনন্দময় হোক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-001', 'ar', 'صباح الخير!', 'أتمنى لك يومًا جميلًا وسعيدًا.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('good-morning-001', 'background', null, '/cards/photo-gm-coffee.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Photo-style sample generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('good-morning-002', 'good-morning', '{"theme":"coffee","palette":["#FBEBD9","#D9A97A","#6E4127"],"seed":15838}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, true, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('good-morning-002', 'ko', '상쾌한 아침이에요', '맑은 공기처럼 기분 좋은 하루 되세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-002', 'en', 'Fresh Morning!', 'May your day feel as fresh as the morning air.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-002', 'ja', 'さわやかな朝', '朝の空気のように気持ちのいい一日を。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-002', 'zh', '清新的早晨', '愿你今天像早晨的空气一样清爽。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-002', 'es', '¡Qué mañana tan fresca!', 'Que tu día sea tan fresco como el aire de la mañana.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-002', 'vi', 'Buổi sáng trong lành', 'Chúc ngày mới của bạn tươi mát như không khí buổi sáng.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-002', 'pt', 'Que manhã fresquinha!', 'Que seu dia seja leve como o ar da manhã.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-002', 'id', 'Pagi yang segar!', 'Semoga harimu sesegar udara pagi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-002', 'fr', 'Quelle matinée fraîche !', 'Que votre journée soit aussi légère que l’air du matin.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-002', 'th', 'เช้าที่สดชื่น', 'ขอให้วันนี้สดชื่นเหมือนอากาศยามเช้า')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-002', 'hi', 'ताज़ा सुबह!', 'आपका दिन सुबह की हवा जैसा ताज़ा रहे।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-002', 'tw', '清新的早晨', '願你今天像早晨的空氣一樣清爽。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-002', 'de', 'Frischer Morgen!', 'Dein Tag soll sich so frisch anfühlen wie die Morgenluft.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-002', 'it', 'Mattina fresca!', 'Che la tua giornata sia fresca come l’aria del mattino.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-002', 'ru', 'Свежее утро!', 'Пусть день будет свежим, как утренний воздух.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-002', 'tr', 'Ferah bir sabah!', 'Günün sabah havası kadar ferah olsun.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-002', 'ms', 'Pagi yang segar!', 'Semoga hari anda terasa segar seperti udara pagi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-002', 'fil', 'Sariwang umaga!', 'Nawa''y maging kasingsariwa ng hangin sa umaga ang iyong araw.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-002', 'bn', 'সতেজ সকাল!', 'সকালের বাতাসের মতো সতেজ হোক আপনার দিন।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-002', 'ar', 'صباح منعش!', 'ليكن يومك منعشًا كهواء الصباح.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('good-morning-002', 'background', null, '/cards/good-morning-002.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('good-morning-003', 'good-morning', '{"theme":"flowers","palette":["#EEE6FF","#B79CFF","#F6A6C9"],"seed":23757}'::jsonb, '{"font":"noto-sans","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('good-morning-003', 'ko', '좋은 아침', '당신의 하루에 따뜻한 햇살이 가득하길 바랍니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-003', 'en', 'Good Morning', 'May warm sunshine fill your whole day.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-003', 'ja', 'おはよう', 'あなたの一日が温かい日ざしでいっぱいになりますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-003', 'zh', '早安', '愿温暖的阳光洒满你的一天。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-003', 'es', 'Buenos días', 'Que el sol cálido llene todo tu día.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-003', 'vi', 'Chào buổi sáng', 'Mong nắng ấm ngập tràn cả ngày của bạn.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-003', 'pt', 'Bom dia', 'Que o sol quentinho ilumine todo o seu dia.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-003', 'id', 'Selamat pagi', 'Semoga hangatnya mentari menemani sepanjang harimu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-003', 'fr', 'Bonjour', 'Que le doux soleil illumine toute votre journée.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-003', 'th', 'อรุณสวัสดิ์', 'ขอให้แสงแดดอุ่นๆ ส่องสว่างทั้งวัน')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-003', 'hi', 'सुप्रभात', 'गुनगुनी धूप आपका पूरा दिन रोशन करे।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-003', 'tw', '早安', '願溫暖的陽光灑滿你的一天。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-003', 'de', 'Guten Morgen', 'Warmer Sonnenschein soll deinen ganzen Tag erfüllen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-003', 'it', 'Buongiorno', 'Che il caldo sole riempia tutta la tua giornata.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-003', 'ru', 'Доброе утро', 'Пусть тёплое солнце наполнит весь ваш день.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-003', 'tr', 'Günaydın', 'Sıcak güneş ışığı bütün gününü doldursun.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-003', 'ms', 'Selamat pagi', 'Semoga cahaya mentari yang hangat memenuhi seluruh hari anda.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-003', 'fil', 'Magandang umaga', 'Nawa''y punuin ng init ng araw ang buong maghapon mo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-003', 'bn', 'শুভ সকাল', 'উষ্ণ সূর্যের আলো আপনার পুরো দিনটি ভরে তুলুক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-003', 'ar', 'صباح الخير', 'ليملأ دفء الشمس يومك كله.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('good-morning-003', 'background', null, '/cards/good-morning-003.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('good-morning-004', 'good-morning', '{"theme":"nature","palette":["#D7ECFF","#8FC1E8","#4E8C5E"],"seed":31676}'::jsonb, '{"font":"gowun","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('good-morning-004', 'ko', '안녕하세요, 좋은 아침!', '웃음이 끊이지 않는 하루 되세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-004', 'en', 'Hello, Good Morning!', 'Have a day full of smiles.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-004', 'ja', 'おはようございます！', '笑顔あふれる一日になりますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-004', 'zh', '你好，早上好！', '愿你今天笑容满面。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-004', 'es', '¡Hola, buenos días!', 'Que tengas un día lleno de sonrisas.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-004', 'vi', 'Xin chào, buổi sáng tốt lành!', 'Chúc bạn một ngày tràn ngập nụ cười.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-004', 'pt', 'Olá, bom dia!', 'Tenha um dia cheio de sorrisos.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-004', 'id', 'Halo, selamat pagi!', 'Semoga harimu penuh senyuman.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-004', 'fr', 'Coucou, bonjour !', 'Belle journée pleine de sourires.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-004', 'th', 'สวัสดีค่ะ อรุณสวัสดิ์', 'ขอให้วันนี้เต็มไปด้วยรอยยิ้ม')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-004', 'hi', 'नमस्ते, सुप्रभात!', 'आपका दिन मुस्कानों से भरा रहे।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-004', 'tw', '你好，早安！', '願你今天笑容滿面。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-004', 'de', 'Hallo, guten Morgen!', 'Hab einen Tag voller Lächeln.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-004', 'it', 'Ciao, buongiorno!', 'Che sia una giornata piena di sorrisi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-004', 'ru', 'Привет, доброе утро!', 'Пусть день будет полон улыбок.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-004', 'tr', 'Merhaba, günaydın!', 'Gülümsemelerle dolu bir gün geçir.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-004', 'ms', 'Helo, selamat pagi!', 'Semoga hari anda penuh dengan senyuman.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-004', 'fil', 'Hello, magandang umaga!', 'Magkaroon ka ng araw na puno ng ngiti.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-004', 'bn', 'হ্যালো, শুভ সকাল!', 'হাসিতে ভরা একটি দিন কাটুক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-004', 'ar', 'مرحبًا، صباح الخير!', 'أتمنى لك يومًا مليئًا بالابتسامات.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('good-morning-004', 'background', null, '/cards/good-morning-004.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('good-morning-005', 'good-morning', '{"theme":"watercolor","palette":["#F4F1FF","#C7B8F5","#F9C6D3"],"seed":39595}'::jsonb, '{"font":"jua","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('good-morning-005', 'ko', '오늘도 반가운 아침', '소중한 당신께 따뜻한 인사를 전합니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-005', 'en', 'A Lovely Morning', 'Sending warm greetings to someone special.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-005', 'ja', 'うれしい朝', '大切なあなたに、温かいあいさつを届けます。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-005', 'zh', '美好的早晨', '把温暖的问候送给特别的你。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-005', 'es', 'Una linda mañana', 'Un saludo cariñoso para alguien especial.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-005', 'vi', 'Buổi sáng đáng yêu', 'Gửi lời chào ấm áp đến người thật đặc biệt.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-005', 'pt', 'Uma linda manhã', 'Um abraço carinhoso para alguém especial.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-005', 'id', 'Pagi yang indah', 'Salam hangat untuk orang yang istimewa.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-005', 'fr', 'Un joli matin', 'Une pensée chaleureuse pour quelqu’un de spécial.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-005', 'th', 'เช้าที่แสนดี', 'ส่งความอบอุ่นถึงคนพิเศษ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-005', 'hi', 'प्यारी सुबह', 'किसी ख़ास के लिए दिल से शुभकामनाएँ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-005', 'tw', '美好的早晨', '把溫暖的問候送給特別的你。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-005', 'de', 'Ein wunderschöner Morgen', 'Herzliche Grüße an einen besonderen Menschen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-005', 'it', 'Una bella mattina', 'Un caloroso saluto a una persona speciale.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-005', 'ru', 'Чудесное утро', 'Отправляю тёплые приветствия особенному человеку.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-005', 'tr', 'Güzel bir sabah', 'Özel birine sıcak selamlar gönderiyorum.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-005', 'ms', 'Pagi yang indah', 'Menyampaikan salam hangat kepada insan istimewa.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-005', 'fil', 'Isang magandang umaga', 'Nagpapadala ng mainit na pagbati sa isang espesyal na tao.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-005', 'bn', 'একটি সুন্দর সকাল', 'একজন বিশেষ মানুষকে উষ্ণ শুভেচ্ছা পাঠাচ্ছি।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-005', 'ar', 'صباح جميل', 'أرسل تحياتي الدافئة إلى شخص عزيز.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('good-morning-005', 'background', null, '/cards/good-morning-005.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('good-morning-006', 'good-morning', '{"theme":"sea","palette":["#D8F1FF","#7FC8F8","#2E86C1"],"seed":47514}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('good-morning-006', 'ko', '기분 좋은 아침입니다', '좋은 일만 가득한 하루 되세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-006', 'en', 'Happy Morning!', 'Wishing you nothing but good things today.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-006', 'ja', '気持ちのいい朝', '今日はいいことばかりの一日になりますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-006', 'zh', '开心的早晨', '祝你今天好事连连。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-006', 'es', '¡Feliz mañana!', 'Te deseo solo cosas buenas hoy.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-006', 'vi', 'Buổi sáng vui vẻ!', 'Chúc hôm nay của bạn chỉ toàn điều tốt đẹp.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-006', 'pt', 'Feliz manhã!', 'Desejo só coisas boas para você hoje.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-006', 'id', 'Pagi yang ceria!', 'Semoga hari ini hanya ada hal-hal baik.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-006', 'fr', 'Joyeux matin !', 'Je vous souhaite que de bonnes choses aujourd’hui.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-006', 'th', 'เช้าที่สดใส', 'ขอให้วันนี้มีแต่เรื่องดีๆ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-006', 'hi', 'खुशनुमा सुबह!', 'आज आपके साथ सिर्फ़ अच्छा ही हो।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-006', 'tw', '開心的早晨', '祝你今天好事連連。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-006', 'de', 'Fröhlicher Morgen!', 'Ich wünsche dir heute nur Gutes.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-006', 'it', 'Mattina felice!', 'Oggi ti auguro solo cose belle.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-006', 'ru', 'Счастливого утра!', 'Желаю вам сегодня только хорошего.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-006', 'tr', 'Mutlu sabahlar!', 'Bugün sana yalnızca güzellikler diliyorum.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-006', 'ms', 'Pagi yang ceria!', 'Semoga hanya perkara baik menanti anda hari ini.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-006', 'fil', 'Masayang umaga!', 'Nais ko ngayong araw ay puro magagandang bagay lang ang dumating sa iyo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-006', 'bn', 'আনন্দময় সকাল!', 'আজ আপনার জন্য শুধু ভালো কিছুই কামনা করি।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-006', 'ar', 'صباح سعيد!', 'أتمنى لك اليوم كل ما هو جميل.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('good-morning-006', 'background', null, '/cards/theme-gm2-swanlake.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('good-morning-007', 'good-morning', '{"theme":"sunrise","palette":["#FFB36B","#FFDCA8","#FF7E5F"],"seed":55433}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('good-morning-007', 'ko', '좋은 아침이에요', '커피 한 잔의 여유와 함께 힘찬 하루 시작하세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-007', 'en', 'Good Morning', 'Enjoy your coffee and start the day with energy.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-007', 'ja', 'おはようございます', 'コーヒーでひと息ついて、元気に一日をスタート。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-007', 'zh', '早上好', '喝杯咖啡，元气满满地开始新的一天。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-007', 'es', 'Buenos días', 'Disfruta tu café y empieza el día con energía.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-007', 'vi', 'Chào buổi sáng', 'Thưởng thức tách cà phê và bắt đầu ngày mới đầy năng lượng.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-007', 'pt', 'Bom dia', 'Aproveite seu café e comece o dia com energia.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-007', 'id', 'Selamat pagi', 'Nikmati kopimu dan mulai hari dengan semangat.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-007', 'fr', 'Bonjour', 'Savourez votre café et commencez la journée en forme.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-007', 'th', 'สวัสดีตอนเช้า', 'จิบกาแฟแล้วเริ่มวันใหม่อย่างกระปรี้กระเปร่า')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-007', 'hi', 'सुप्रभात', 'चाय की चुस्की के साथ जोश भरी शुरुआत करें।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-007', 'tw', '早安', '喝杯咖啡，元氣滿滿地開始新的一天。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-007', 'de', 'Guten Morgen', 'Genieße deinen Kaffee und starte voller Energie in den Tag.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-007', 'it', 'Buongiorno', 'Goditi il caffè e inizia la giornata con energia.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-007', 'ru', 'Доброе утро', 'Наслаждайтесь кофе и начните день с энергией.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-007', 'tr', 'Günaydın', 'Kahveni yudumla, güne enerjiyle başla.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-007', 'ms', 'Selamat pagi', 'Nikmati kopi anda dan mulakan hari dengan bertenaga.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-007', 'fil', 'Magandang umaga', 'Tangkilikin ang kape mo at simulan ang araw nang may sigla.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-007', 'bn', 'শুভ সকাল', 'কফিতে চুমুক দিন, আর শক্তি নিয়ে দিন শুরু করুন।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-007', 'ar', 'صباح الخير', 'استمتع بقهوتك وابدأ يومك بنشاط.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('good-morning-007', 'background', null, '/cards/theme-gm2-teacup.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('good-morning-008', 'good-morning', '{"theme":"coffee","palette":["#FBEBD9","#D9A97A","#6E4127"],"seed":63352}'::jsonb, '{"font":"noto-sans","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('good-morning-008', 'ko', '햇살 좋은 아침', '오늘 하루도 평안하고 즐겁게 보내세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-008', 'en', 'Sunny Morning', 'Have a peaceful and joyful day.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-008', 'ja', '晴れやかな朝', '今日も穏やかで楽しい一日を。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-008', 'zh', '阳光明媚的早晨', '祝你今天平安又愉快。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-008', 'es', 'Mañana soleada', 'Que tengas un día tranquilo y alegre.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-008', 'vi', 'Buổi sáng đầy nắng', 'Chúc bạn một ngày bình an và vui vẻ.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-008', 'pt', 'Manhã de sol', 'Tenha um dia tranquilo e alegre.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-008', 'id', 'Pagi yang cerah', 'Semoga harimu damai dan menyenangkan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-008', 'fr', 'Matin ensoleillé', 'Passez une journée paisible et joyeuse.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-008', 'th', 'เช้าที่แดดสวย', 'ขอให้วันนี้สงบและสนุกสนาน')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-008', 'hi', 'धूप भरी सुबह', 'आपका दिन शांत और आनंदमय रहे।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-008', 'tw', '陽光明媚的早晨', '祝你今天平安又愉快。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-008', 'de', 'Sonniger Morgen', 'Hab einen friedlichen und fröhlichen Tag.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-008', 'it', 'Mattina di sole', 'Ti auguro una giornata serena e gioiosa.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-008', 'ru', 'Солнечное утро', 'Желаю спокойного и радостного дня.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-008', 'tr', 'Güneşli sabah', 'Huzurlu ve neşeli bir gün geçir.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-008', 'ms', 'Pagi yang cerah', 'Semoga hari anda tenang dan gembira.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-008', 'fil', 'Maaraw na umaga', 'Magkaroon ka ng payapa at masayang araw.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-008', 'bn', 'রোদেলা সকাল', 'শান্ত ও আনন্দময় একটি দিন কাটুক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-008', 'ar', 'صباح مشمس', 'أتمنى لك يومًا هادئًا ومبهجًا.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('good-morning-008', 'background', null, '/cards/theme-gm2-sunflower.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('good-morning-009', 'good-morning', '{"theme":"flowers","palette":["#EEE6FF","#B79CFF","#F6A6C9"],"seed":71271}'::jsonb, '{"font":"gowun","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('good-morning-009', 'ko', '좋은 아침입니다', '당신의 미소가 오늘을 더 빛나게 합니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-009', 'en', 'Good Morning!', 'Your smile makes today brighter.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-009', 'ja', 'おはようございます', 'あなたの笑顔が今日をもっと輝かせます。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-009', 'zh', '早上好！', '你的微笑让今天更加明亮。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-009', 'es', '¡Buenos días!', 'Tu sonrisa hace que hoy brille más.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-009', 'vi', 'Chào buổi sáng!', 'Nụ cười của bạn làm hôm nay rạng rỡ hơn.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-009', 'pt', 'Bom dia!', 'Seu sorriso deixa o dia mais bonito.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-009', 'id', 'Selamat pagi!', 'Senyummu membuat hari ini lebih cerah.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-009', 'fr', 'Bonjour !', 'Votre sourire rend la journée plus belle.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-009', 'th', 'อรุณสวัสดิ์', 'รอยยิ้มของคุณทำให้วันนี้สดใสขึ้น')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-009', 'hi', 'सुप्रभात!', 'आपकी मुस्कान से आज का दिन और रोशन है।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-009', 'tw', '早安！', '你的微笑讓今天更加明亮。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-009', 'de', 'Guten Morgen!', 'Dein Lächeln macht den Tag heller.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-009', 'it', 'Buongiorno!', 'Il tuo sorriso rende più luminosa la giornata.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-009', 'ru', 'Доброе утро!', 'Ваша улыбка делает день ярче.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-009', 'tr', 'Günaydın!', 'Gülümsemen bugünü daha aydınlık yapıyor.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-009', 'ms', 'Selamat pagi!', 'Senyuman anda menjadikan hari ini lebih cerah.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-009', 'fil', 'Magandang umaga!', 'Pinasasaya ng ngiti mo ang araw na ito.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-009', 'bn', 'শুভ সকাল!', 'আপনার হাসি আজকের দিনটিকে আরও উজ্জ্বল করে।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-009', 'ar', 'صباح الخير!', 'ابتسامتك تجعل يومنا أكثر إشراقًا.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('good-morning-009', 'background', null, '/cards/theme-gm2-cherry.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('good-morning-010', 'good-morning', '{"theme":"nature","palette":["#D7ECFF","#8FC1E8","#4E8C5E"],"seed":79190}'::jsonb, '{"font":"jua","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('good-morning-010', 'ko', '새로운 하루의 시작', '오늘도 멋진 하루가 기다리고 있어요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-010', 'en', 'A New Day Begins', 'A wonderful day is waiting for you.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-010', 'ja', '新しい一日の始まり', '今日も素敵な一日が待っています。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-010', 'zh', '新的一天开始了', '美好的一天正在等着你。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-010', 'es', 'Comienza un nuevo día', 'Un día maravilloso te está esperando.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-010', 'vi', 'Ngày mới bắt đầu', 'Một ngày tuyệt vời đang chờ đón bạn.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-010', 'pt', 'Um novo dia começa', 'Um dia maravilhoso está esperando por você.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-010', 'id', 'Hari baru dimulai', 'Hari yang indah sedang menantimu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-010', 'fr', 'Une nouvelle journée commence', 'Une belle journée vous attend.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-010', 'th', 'วันใหม่เริ่มแล้ว', 'วันที่แสนวิเศษกำลังรอคุณอยู่')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-010', 'hi', 'नए दिन की शुरुआत', 'एक शानदार दिन आपका इंतज़ार कर रहा है।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-010', 'tw', '新的一天開始了', '美好的一天正在等著你。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-010', 'de', 'Ein neuer Tag beginnt', 'Ein wunderbarer Tag wartet auf dich.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-010', 'it', 'Inizia un nuovo giorno', 'Una giornata meravigliosa ti aspetta.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-010', 'ru', 'Начинается новый день', 'Вас ждёт чудесный день.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-010', 'tr', 'Yeni bir gün başlıyor', 'Seni harika bir gün bekliyor.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-010', 'ms', 'Hari baharu bermula', 'Hari yang indah sedang menanti anda.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-010', 'fil', 'Nagsisimula ang bagong araw', 'May kahanga-hangang araw na naghihintay sa iyo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-010', 'bn', 'নতুন দিন শুরু', 'এক চমৎকার দিন আপনার অপেক্ষায়।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-010', 'ar', 'يوم جديد يبدأ', 'يومٌ رائع في انتظارك.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('good-morning-010', 'background', null, '/cards/theme-gm2-bluebirds.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('good-morning-011', 'good-morning', '{"theme":"watercolor","palette":["#F4F1FF","#C7B8F5","#F9C6D3"],"seed":87109}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('good-morning-011', 'ko', '좋은 아침', '건강 챙기시고 행복한 하루 보내세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-011', 'en', 'Good Morning', 'Take care of yourself and have a happy day.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-011', 'ja', 'おはよう', '体に気をつけて、幸せな一日を。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-011', 'zh', '早安', '照顾好自己，祝你今天幸福快乐。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-011', 'es', 'Buenos días', 'Cuídate mucho y que tengas un feliz día.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-011', 'vi', 'Chào buổi sáng', 'Giữ gìn sức khỏe và có một ngày hạnh phúc nhé.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-011', 'pt', 'Bom dia', 'Cuide-se e tenha um dia feliz.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-011', 'id', 'Selamat pagi', 'Jaga kesehatan dan semoga harimu bahagia.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-011', 'fr', 'Bonjour', 'Prenez soin de vous et passez une bonne journée.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-011', 'th', 'สวัสดีตอนเช้า', 'ดูแลสุขภาพและมีความสุขมากๆ นะ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-011', 'hi', 'सुप्रभात', 'अपना ध्यान रखें और खुश रहें।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-011', 'tw', '早安', '照顧好自己，祝你今天幸福快樂。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-011', 'de', 'Guten Morgen', 'Pass gut auf dich auf und hab einen glücklichen Tag.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-011', 'it', 'Buongiorno', 'Abbi cura di te e passa una giornata felice.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-011', 'ru', 'Доброе утро', 'Берегите себя и проведите счастливый день.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-011', 'tr', 'Günaydın', 'Kendine iyi bak ve mutlu bir gün geçir.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-011', 'ms', 'Selamat pagi', 'Jaga diri dan semoga hari anda bahagia.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-011', 'fil', 'Magandang umaga', 'Alagaan mo ang sarili mo at magkaroon ng masayang araw.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-011', 'bn', 'শুভ সকাল', 'নিজের যত্ন নিন আর সুখী একটি দিন কাটান।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-011', 'ar', 'صباح الخير', 'اعتنِ بنفسك وليكن يومك سعيدًا.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('good-morning-011', 'background', null, '/cards/theme-gm2-breakfast.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('good-morning-012', 'good-morning', '{"theme":"sea","palette":["#D8F1FF","#7FC8F8","#2E86C1"],"seed":95028}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('good-morning-012', 'ko', '상쾌한 하루 되세요', '오늘 아침도 당신을 응원합니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-012', 'en', 'Have a Fresh Day', 'Cheering for you this morning.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-012', 'ja', 'さわやかな一日を', '今朝もあなたを応援しています。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-012', 'zh', '祝你清爽一整天', '今天早上也为你加油。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-012', 'es', 'Que tengas un día fresco', 'Esta mañana también te estoy animando.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-012', 'vi', 'Chúc ngày mới tươi vui', 'Sáng nay mình vẫn luôn cổ vũ bạn.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-012', 'pt', 'Tenha um dia leve', 'Nesta manhã também estou torcendo por você.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-012', 'id', 'Semoga harimu segar', 'Pagi ini pun aku mendukungmu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-012', 'fr', 'Belle journée à vous', 'Ce matin encore, je pense à vous.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-012', 'th', 'ขอให้วันนี้สดชื่น', 'เช้านี้ก็ยังเป็นกำลังใจให้เสมอ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-012', 'hi', 'ताज़गी भरा दिन', 'आज सुबह भी आपके लिए ढेर सारी शुभकामनाएँ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-012', 'tw', '祝你清爽一整天', '今天早上也為你加油。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-012', 'de', 'Einen frischen Tag!', 'Ich drücke dir heute Morgen die Daumen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-012', 'it', 'Una giornata fresca', 'Faccio il tifo per te questa mattina.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-012', 'ru', 'Свежего дня', 'Болею за вас этим утром.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-012', 'tr', 'Ferah bir gün dilerim', 'Bu sabah senin için tezahürat yapıyorum.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-012', 'ms', 'Semoga hari anda segar', 'Saya menyokong anda pagi ini.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-012', 'fil', 'Sariwang araw sa iyo', 'Sinusuportahan kita ngayong umaga.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-012', 'bn', 'সতেজ একটি দিন কাটুক', 'আজ সকালে আপনার জন্য শুভকামনা।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-012', 'ar', 'يومًا منعشًا', 'أشجعك هذا الصباح.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('good-morning-012', 'background', null, '/cards/theme-gm2-dewmeadow.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('good-morning-013', 'good-morning', '{"theme":"sunrise","palette":["#FFB36B","#FFDCA8","#FF7E5F"],"seed":102947}'::jsonb, '{"font":"noto-sans","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('good-morning-013', 'ko', '좋은 아침입니다', '마음까지 따뜻해지는 하루 되세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-013', 'en', 'Good Morning!', 'May your heart feel warm all day long.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-013', 'ja', 'おはようございます', '心まで温かくなる一日になりますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-013', 'zh', '早上好！', '愿你的心一整天都暖暖的。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-013', 'es', '¡Buenos días!', 'Que tu corazón se sienta cálido todo el día.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-013', 'vi', 'Chào buổi sáng!', 'Mong trái tim bạn ấm áp suốt cả ngày.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-013', 'pt', 'Bom dia!', 'Que seu coração fique quentinho o dia todo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-013', 'id', 'Selamat pagi!', 'Semoga hatimu hangat sepanjang hari.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-013', 'fr', 'Bonjour !', 'Que votre cœur reste au chaud toute la journée.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-013', 'th', 'อรุณสวัสดิ์', 'ขอให้หัวใจอบอุ่นตลอดทั้งวัน')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-013', 'hi', 'सुप्रभात!', 'आपका मन दिन भर प्रसन्न रहे।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-013', 'tw', '早安！', '願你的心一整天都暖暖的。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-013', 'de', 'Guten Morgen!', 'Möge dein Herz den ganzen Tag warm bleiben.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-013', 'it', 'Buongiorno!', 'Che il tuo cuore resti caldo tutto il giorno.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-013', 'ru', 'Доброе утро!', 'Пусть на сердце будет тепло весь день.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-013', 'tr', 'Günaydın!', 'Kalbin bütün gün sıcacık olsun.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-013', 'ms', 'Selamat pagi!', 'Semoga hati anda terasa hangat sepanjang hari.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-013', 'fil', 'Magandang umaga!', 'Nawa''y manatiling mainit ang puso mo buong araw.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-013', 'bn', 'শুভ সকাল!', 'সারাদিন আপনার মন উষ্ণ থাকুক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-013', 'ar', 'صباح الخير!', 'ليبقَ قلبك دافئًا طوال اليوم.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('good-morning-013', 'background', null, '/cards/theme-gm2-seagulls.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('good-morning-014', 'good-morning', '{"theme":"coffee","palette":["#FBEBD9","#D9A97A","#6E4127"],"seed":110866}'::jsonb, '{"font":"gowun","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('good-morning-014', 'ko', '아침 인사 드립니다', '오늘도 감사한 마음으로 시작해요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-014', 'en', 'Morning Greetings', 'Let us begin today with a grateful heart.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-014', 'ja', '朝のごあいさつ', '今日も感謝の気持ちで始めましょう。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-014', 'zh', '早安问候', '让我们怀着感恩的心开始今天。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-014', 'es', 'Saludos matutinos', 'Empecemos el día con un corazón agradecido.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-014', 'vi', 'Lời chào buổi sáng', 'Cùng bắt đầu ngày mới với lòng biết ơn nhé.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-014', 'pt', 'Saudações matinais', 'Vamos começar o dia com o coração grato.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-014', 'id', 'Salam pagi', 'Mari mulai hari dengan hati yang bersyukur.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-014', 'fr', 'Bonjour à vous', 'Commençons la journée le cœur reconnaissant.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-014', 'th', 'ทักทายยามเช้า', 'มาเริ่มวันใหม่ด้วยใจที่ขอบคุณกันเถอะ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-014', 'hi', 'सुबह का नमस्कार', 'आइए, आज की शुरुआत आभार भरे मन से करें।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-014', 'tw', '早安問候', '讓我們懷著感恩的心開始今天。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-014', 'de', 'Morgengruß', 'Lass uns den Tag mit einem dankbaren Herzen beginnen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-014', 'it', 'Saluti del mattino', 'Iniziamo la giornata con un cuore grato.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-014', 'ru', 'Утренний привет', 'Начнём день с благодарным сердцем.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-014', 'tr', 'Sabah selamları', 'Güne şükreden bir kalple başlayalım.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-014', 'ms', 'Salam pagi', 'Marilah kita mulakan hari ini dengan hati yang bersyukur.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-014', 'fil', 'Bati sa umaga', 'Simulan natin ang araw nang may pusong nagpapasalamat.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-014', 'bn', 'সকালের শুভেচ্ছা', 'কৃতজ্ঞ হৃদয়ে আজকের দিন শুরু করা যাক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-014', 'ar', 'تحية الصباح', 'لنبدأ يومنا بقلب شاكر.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('good-morning-014', 'background', null, '/cards/good-morning-004.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('good-morning-015', 'good-morning', '{"theme":"flowers","palette":["#EEE6FF","#B79CFF","#F6A6C9"],"seed":118785}'::jsonb, '{"font":"jua","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('good-morning-015', 'ko', '좋은 아침이에요', '작은 행복들이 모여 큰 기쁨이 되는 하루 되세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-015', 'en', 'Good Morning', 'May small joys add up to great happiness today.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-015', 'ja', 'おはようございます', '小さな幸せが集まって大きな喜びになりますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-015', 'zh', '早上好', '愿点滴小幸福汇聚成大大的快乐。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-015', 'es', 'Buenos días', 'Que las pequeñas alegrías se conviertan en gran felicidad.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-015', 'vi', 'Chào buổi sáng', 'Mong những niềm vui nhỏ gom lại thành hạnh phúc lớn.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-015', 'pt', 'Bom dia', 'Que pequenas alegrias virem uma grande felicidade.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-015', 'id', 'Selamat pagi', 'Semoga kebahagiaan kecil menjadi sukacita besar.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-015', 'fr', 'Bonjour', 'Que les petits bonheurs fassent une grande joie.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-015', 'th', 'สวัสดีตอนเช้า', 'ขอให้ความสุขเล็กๆ รวมกันเป็นความสุขที่ยิ่งใหญ่')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-015', 'hi', 'सुप्रभात', 'छोटी-छोटी खुशियाँ मिलकर बड़ी खुशी बन जाएँ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-015', 'tw', '早安', '願點滴小幸福匯聚成大大的快樂。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-015', 'de', 'Guten Morgen', 'Kleine Freuden sollen sich heute zu großem Glück summieren.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-015', 'it', 'Buongiorno', 'Che le piccole gioie oggi diventino una grande felicità.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-015', 'ru', 'Доброе утро', 'Пусть маленькие радости сегодня сложатся в большое счастье.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-015', 'tr', 'Günaydın', 'Küçük sevinçler bugün büyük mutluluğa dönüşsün.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-015', 'ms', 'Selamat pagi', 'Semoga kegembiraan kecil bertambah menjadi kebahagiaan besar hari ini.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-015', 'fil', 'Magandang umaga', 'Nawa''y ang maliliit na saya ay maging malaking kaligayahan ngayon.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-015', 'bn', 'শুভ সকাল', 'ছোট ছোট আনন্দ আজ বড় সুখ হয়ে উঠুক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-015', 'ar', 'صباح الخير', 'لتتحول الأفراح الصغيرة إلى سعادة كبيرة اليوم.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('good-morning-015', 'background', null, '/cards/good-morning-005.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('good-morning-016', 'good-morning', '{"theme":"nature","palette":["#D7ECFF","#8FC1E8","#4E8C5E"],"seed":126704}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('good-morning-016', 'ko', '활기찬 아침', '힘차게 웃으며 오늘을 맞이해요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-016', 'en', 'An Energetic Morning', 'Greet the day with a big smile.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-016', 'ja', '元気な朝', '笑顔で今日を迎えましょう。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-016', 'zh', '活力满满的早晨', '用灿烂的笑容迎接今天。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-016', 'es', 'Una mañana con energía', 'Recibe el día con una gran sonrisa.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-016', 'vi', 'Buổi sáng tràn năng lượng', 'Đón chào ngày mới bằng nụ cười thật tươi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-016', 'pt', 'Manhã cheia de energia', 'Receba o dia com um grande sorriso.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-016', 'id', 'Pagi penuh semangat', 'Sambut hari dengan senyum lebar.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-016', 'fr', 'Un matin plein d’énergie', 'Accueillez la journée avec un grand sourire.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-016', 'th', 'เช้าที่เต็มไปด้วยพลัง', 'ต้อนรับวันใหม่ด้วยรอยยิ้มกว้างๆ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-016', 'hi', 'ऊर्जा भरी सुबह', 'बड़ी सी मुस्कान के साथ दिन का स्वागत करें।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-016', 'tw', '活力滿滿的早晨', '用燦爛的笑容迎接今天。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-016', 'de', 'Ein energiegeladener Morgen', 'Begrüße den Tag mit einem breiten Lächeln.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-016', 'it', 'Una mattina piena di energia', 'Accogli la giornata con un grande sorriso.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-016', 'ru', 'Бодрое утро', 'Встречайте день широкой улыбкой.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-016', 'tr', 'Enerjik bir sabah', 'Güne kocaman bir gülümsemeyle merhaba de.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-016', 'ms', 'Pagi yang bertenaga', 'Sambutlah hari dengan senyuman lebar.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-016', 'fil', 'Masiglang umaga', 'Salubungin ang araw nang may malaking ngiti.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-016', 'bn', 'প্রাণবন্ত সকাল', 'বড় একটি হাসি দিয়ে দিনকে স্বাগত জানান।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-016', 'ar', 'صباح مليء بالنشاط', 'استقبل اليوم بابتسامة عريضة.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('good-morning-016', 'background', null, '/cards/good-morning-001.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('good-morning-017', 'good-morning', '{"theme":"watercolor","palette":["#F4F1FF","#C7B8F5","#F9C6D3"],"seed":134623}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('good-morning-017', 'ko', '좋은 아침입니다', '오늘 하루도 무탈하시길 바랍니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-017', 'en', 'Good Morning!', 'Wishing you a safe and smooth day.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-017', 'ja', 'おはようございます', '今日も無事に過ごせますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-017', 'zh', '早上好！', '祝你今天平平安安、顺顺利利。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-017', 'es', '¡Buenos días!', 'Que tengas un día tranquilo y sin contratiempos.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-017', 'vi', 'Chào buổi sáng!', 'Chúc bạn một ngày bình an, suôn sẻ.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-017', 'pt', 'Bom dia!', 'Tenha um dia tranquilo e sem imprevistos.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-017', 'id', 'Selamat pagi!', 'Semoga harimu aman dan lancar.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-017', 'fr', 'Bonjour !', 'Je vous souhaite une journée tranquille et sans souci.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-017', 'th', 'อรุณสวัสดิ์', 'ขอให้วันนี้ราบรื่นปลอดภัย')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-017', 'hi', 'सुप्रभात!', 'आपका दिन सुरक्षित और सहज बीते।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-017', 'tw', '早安！', '祝你今天平平安安、順順利利。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-017', 'de', 'Guten Morgen!', 'Ich wünsche dir einen sicheren und reibungslosen Tag.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-017', 'it', 'Buongiorno!', 'Ti auguro una giornata serena e senza intoppi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-017', 'ru', 'Доброе утро!', 'Желаю безопасного и спокойного дня.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-017', 'tr', 'Günaydın!', 'Güvenli ve sorunsuz bir gün diliyorum.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-017', 'ms', 'Selamat pagi!', 'Semoga hari anda selamat dan lancar.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-017', 'fil', 'Magandang umaga!', 'Nais ko ang ligtas at maayos mong araw.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-017', 'bn', 'শুভ সকাল!', 'নিরাপদ ও মসৃণ একটি দিন কামনা করি।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-017', 'ar', 'صباح الخير!', 'أتمنى لك يومًا آمنًا وسلسًا.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('good-morning-017', 'background', null, '/cards/good-morning-002.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('good-morning-018', 'good-morning', '{"theme":"sea","palette":["#D8F1FF","#7FC8F8","#2E86C1"],"seed":142542}'::jsonb, '{"font":"noto-sans","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('good-morning-018', 'ko', '반가운 아침 인사', '보고 싶은 마음 담아 인사 전합니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-018', 'en', 'Morning Hello', 'Sending this greeting with warm thoughts of you.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-018', 'ja', '朝のあいさつ', '会いたい気持ちを込めて、あいさつを送ります。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-018', 'zh', '早安，你好', '带着想念，送上一声问候。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-018', 'es', 'Hola, buenos días', 'Te mando este saludo pensando en ti con cariño.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-018', 'vi', 'Chào buổi sáng nhé', 'Gửi lời chào kèm theo bao nhớ thương.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-018', 'pt', 'Olá, bom dia', 'Mando este bom-dia pensando em você com carinho.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-018', 'id', 'Halo, selamat pagi', 'Kukirim salam ini dengan penuh rindu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-018', 'fr', 'Coucou, bonjour', 'Un petit bonjour avec beaucoup de tendresse.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-018', 'th', 'สวัสดียามเช้า', 'ส่งคำทักทายพร้อมความคิดถึง')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-018', 'hi', 'सुबह की राम-राम', 'आपको याद करते हुए यह शुभकामना भेज रहे हैं।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-018', 'tw', '早安，你好', '帶著想念，送上一聲問候。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-018', 'de', 'Morgengruß', 'Dieser Gruß kommt mit warmen Gedanken an dich.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-018', 'it', 'Ciao di buon mattino', 'Ti mando questo saluto con pensieri affettuosi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-018', 'ru', 'Утренний привет', 'Отправляю это приветствие с тёплыми мыслями о вас.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-018', 'tr', 'Sabah selamı', 'Bu selamı sana sıcak düşüncelerle gönderiyorum.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-018', 'ms', 'Salam pagi', 'Salam ini dihantar bersama fikiran hangat tentang anda.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-018', 'fil', 'Hello sa umaga', 'Ipinapadala ko ang bating ito nang may mainit na pagmamahal.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-018', 'bn', 'সকালের হ্যালো', 'আপনাকে নিয়ে উষ্ণ ভাবনা সহ এই শুভেচ্ছা পাঠাচ্ছি।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-018', 'ar', 'تحية صباحية', 'أرسل هذه التحية مع أطيب الأفكار عنك.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('good-morning-018', 'background', null, '/cards/good-morning-003.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('good-morning-019', 'good-morning', '{"theme":"sunrise","palette":["#FFB36B","#FFDCA8","#FF7E5F"],"seed":150461}'::jsonb, '{"font":"gowun","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('good-morning-019', 'ko', '좋은 아침', '꽃처럼 활짝 피어나는 하루 되세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-019', 'en', 'Good Morning', 'May your day bloom like a flower.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-019', 'ja', 'おはよう', '花のように咲きほこる一日を。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-019', 'zh', '早安', '愿你的一天像花儿一样绽放。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-019', 'es', 'Buenos días', 'Que tu día florezca como una flor.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-019', 'vi', 'Chào buổi sáng', 'Chúc ngày của bạn nở rộ như một đóa hoa.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-019', 'pt', 'Bom dia', 'Que seu dia floresça como uma flor.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-019', 'id', 'Selamat pagi', 'Semoga harimu mekar seperti bunga.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-019', 'fr', 'Bonjour', 'Que votre journée s’épanouisse comme une fleur.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-019', 'th', 'สวัสดีตอนเช้า', 'ขอให้วันนี้เบ่งบานเหมือนดอกไม้')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-019', 'hi', 'सुप्रभात', 'आपका दिन फूलों की तरह खिल उठे।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-019', 'tw', '早安', '願你的一天像花兒一樣綻放。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-019', 'de', 'Guten Morgen', 'Dein Tag soll aufblühen wie eine Blume.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-019', 'it', 'Buongiorno', 'Che la tua giornata sbocci come un fiore.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-019', 'ru', 'Доброе утро', 'Пусть ваш день расцветёт, как цветок.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-019', 'tr', 'Günaydın', 'Günün bir çiçek gibi açsın.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-019', 'ms', 'Selamat pagi', 'Semoga hari anda mekar seperti bunga.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-019', 'fil', 'Magandang umaga', 'Nawa''y mamukadkad ang araw mo tulad ng bulaklak.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-019', 'bn', 'শুভ সকাল', 'আপনার দিন ফুলের মতো ফুটে উঠুক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-019', 'ar', 'صباح الخير', 'ليتفتح يومك كالزهرة.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('good-morning-019', 'background', null, '/cards/good-morning-004.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('good-morning-020', 'good-morning', '{"theme":"coffee","palette":["#FBEBD9","#D9A97A","#6E4127"],"seed":158380}'::jsonb, '{"font":"jua","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('good-morning-020', 'ko', '맑은 아침입니다', '가벼운 발걸음으로 즐거운 하루 보내세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-020', 'en', 'A Clear Morning', 'Step lightly into a joyful day.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-020', 'ja', '澄んだ朝', '軽やかな足取りで楽しい一日を。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-020', 'zh', '晴朗的早晨', '迈着轻快的步伐，度过愉快的一天。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-020', 'es', 'Una mañana clara', 'Camina con paso ligero hacia un día alegre.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-020', 'vi', 'Buổi sáng trong xanh', 'Bước chân nhẹ nhàng vào một ngày vui.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-020', 'pt', 'Manhã clara', 'Siga com passos leves para um dia alegre.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-020', 'id', 'Pagi yang cerah', 'Melangkahlah ringan menuju hari yang ceria.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-020', 'fr', 'Un matin clair', 'Avancez d’un pas léger vers une belle journée.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-020', 'th', 'เช้าที่แจ่มใส', 'ก้าวเบาๆ สู่วันที่สดใส')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-020', 'hi', 'साफ़ सुहानी सुबह', 'हल्के क़दमों से खुशियों भरे दिन की ओर बढ़ें।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-020', 'tw', '晴朗的早晨', '邁著輕快的步伐，度過愉快的一天。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-020', 'de', 'Ein klarer Morgen', 'Geh leichten Schrittes in einen fröhlichen Tag.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-020', 'it', 'Una mattina limpida', 'Entra a passo leggero in una giornata gioiosa.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-020', 'ru', 'Ясное утро', 'Шагайте легко навстречу радостному дню.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-020', 'tr', 'Berrak bir sabah', 'Neşeli bir güne hafif adımlarla gir.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-020', 'ms', 'Pagi yang cerah', 'Melangkahlah ringan ke dalam hari yang gembira.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-020', 'fil', 'Isang malinaw na umaga', 'Humakbang nang magaan tungo sa masayang araw.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-020', 'bn', 'পরিষ্কার সকাল', 'হালকা পায়ে আনন্দময় দিনে প্রবেশ করুন।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-020', 'ar', 'صباح صافٍ', 'خطُ بخفة نحو يوم مبهج.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('good-morning-020', 'background', null, '/cards/good-morning-005.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('good-morning-021', 'good-morning', '{"theme":"flowers","palette":["#EEE6FF","#B79CFF","#F6A6C9"],"seed":166299}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('good-morning-021', 'ko', '좋은 아침이에요', '오늘도 당신이 있어 참 좋습니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-021', 'en', 'Good Morning', 'I am so glad to have you in my life.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-021', 'ja', 'おはようございます', 'あなたがいてくれて、本当にうれしいです。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-021', 'zh', '早上好', '有你在身边，真好。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-021', 'es', 'Buenos días', 'Me alegra mucho tenerte en mi vida.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-021', 'vi', 'Chào buổi sáng', 'Thật vui vì có bạn trong cuộc đời mình.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-021', 'pt', 'Bom dia', 'Fico muito feliz por ter você na minha vida.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-021', 'id', 'Selamat pagi', 'Aku senang sekali ada kamu dalam hidupku.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-021', 'fr', 'Bonjour', 'Je suis si heureux de vous avoir dans ma vie.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-021', 'th', 'สวัสดีตอนเช้า', 'ดีใจมากที่มีคุณอยู่ในชีวิต')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-021', 'hi', 'सुप्रभात', 'आप मेरी ज़िंदगी में हैं, इसकी बहुत खुशी है।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-021', 'tw', '早安', '有你在身邊，真好。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-021', 'de', 'Guten Morgen', 'Ich bin so froh, dich in meinem Leben zu haben.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-021', 'it', 'Buongiorno', 'Sono così felice di averti nella mia vita.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-021', 'ru', 'Доброе утро', 'Я так рад, что вы есть в моей жизни.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-021', 'tr', 'Günaydın', 'Hayatımda olduğun için çok mutluyum.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-021', 'ms', 'Selamat pagi', 'Saya sungguh gembira anda ada dalam hidup saya.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-021', 'fil', 'Magandang umaga', 'Napakasaya kong nasa buhay kita.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-021', 'bn', 'শুভ সকাল', 'আমার জীবনে আপনি আছেন বলে আমি খুবই খুশি।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-021', 'ar', 'صباح الخير', 'يسعدني جدًا وجودك في حياتي.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('good-morning-021', 'background', null, '/cards/good-morning-001.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('good-morning-022', 'good-morning', '{"theme":"nature","palette":["#D7ECFF","#8FC1E8","#4E8C5E"],"seed":174218}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('good-morning-022', 'ko', '포근한 아침', '따뜻한 차 한 잔처럼 편안한 하루 되세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-022', 'en', 'A Cozy Morning', 'Have a day as comforting as a warm cup of tea.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-022', 'ja', 'ほっこりした朝', '温かいお茶のようにほっとできる一日を。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-022', 'zh', '温馨的早晨', '愿你的一天像一杯热茶一样温暖舒心。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-022', 'es', 'Una mañana acogedora', 'Que tu día sea tan reconfortante como un té caliente.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-022', 'vi', 'Buổi sáng ấm áp', 'Chúc một ngày dễ chịu như tách trà nóng.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-022', 'pt', 'Manhã aconchegante', 'Que seu dia seja confortável como um chá quentinho.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-022', 'id', 'Pagi yang nyaman', 'Semoga harimu senyaman secangkir teh hangat.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-022', 'fr', 'Un matin douillet', 'Une journée aussi réconfortante qu’un thé chaud.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-022', 'th', 'เช้าที่อบอุ่น', 'ขอให้วันนี้สบายใจเหมือนชาร้อนสักถ้วย')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-022', 'hi', 'सुकून भरी सुबह', 'आपका दिन गरम चाय की प्याली जैसा सुकून दे।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-022', 'tw', '溫馨的早晨', '願你的一天像一杯熱茶一樣溫暖舒心。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-022', 'de', 'Ein gemütlicher Morgen', 'Hab einen Tag, so wohltuend wie eine Tasse warmer Tee.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-022', 'it', 'Una mattina accogliente', 'Passa una giornata confortante come una tazza di tè caldo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-022', 'ru', 'Уютное утро', 'Пусть день будет тёплым, как чашка чая.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-022', 'tr', 'Sıcacık bir sabah', 'Bir fincan sıcak çay kadar rahatlatıcı bir gün geçir.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-022', 'ms', 'Pagi yang selesa', 'Semoga hari anda menenangkan seperti secawan teh panas.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-022', 'fil', 'Maginhawang umaga', 'Magkaroon ka ng araw na kasing-aliwalas ng mainit na tsaa.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-022', 'bn', 'আরামদায়ক সকাল', 'এক কাপ গরম চায়ের মতো স্বস্তির দিন কাটান।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-022', 'ar', 'صباح دافئ', 'ليكن يومك مريحًا كفنجان شاي ساخن.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('good-morning-022', 'background', null, '/cards/good-morning-002.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('good-morning-023', 'good-morning', '{"theme":"watercolor","palette":["#F4F1FF","#C7B8F5","#F9C6D3"],"seed":182137}'::jsonb, '{"font":"noto-sans","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('good-morning-023', 'ko', '좋은 아침입니다', '건강과 행복이 늘 함께하길 바랍니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-023', 'en', 'Good Morning!', 'May health and happiness always be with you.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-023', 'ja', 'おはようございます', 'いつも健康と幸せがありますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-023', 'zh', '早上好！', '愿健康与幸福永远伴随着你。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-023', 'es', '¡Buenos días!', 'Que la salud y la felicidad te acompañen siempre.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-023', 'vi', 'Chào buổi sáng!', 'Mong sức khỏe và hạnh phúc luôn ở bên bạn.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-023', 'pt', 'Bom dia!', 'Que saúde e felicidade estejam sempre com você.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-023', 'id', 'Selamat pagi!', 'Semoga sehat dan bahagia selalu menyertaimu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-023', 'fr', 'Bonjour !', 'Que la santé et le bonheur vous accompagnent toujours.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-023', 'th', 'อรุณสวัสดิ์', 'ขอให้สุขภาพแข็งแรงและมีความสุขเสมอ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-023', 'hi', 'सुप्रभात!', 'सेहत और खुशियाँ सदा आपके साथ रहें।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-023', 'tw', '早安！', '願健康與幸福永遠伴隨著你。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-023', 'de', 'Guten Morgen!', 'Gesundheit und Glück sollen immer bei dir sein.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-023', 'it', 'Buongiorno!', 'Che salute e felicità siano sempre con te.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-023', 'ru', 'Доброе утро!', 'Пусть здоровье и счастье всегда будут с вами.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-023', 'tr', 'Günaydın!', 'Sağlık ve mutluluk hep seninle olsun.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-023', 'ms', 'Selamat pagi!', 'Semoga kesihatan dan kebahagiaan sentiasa bersama anda.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-023', 'fil', 'Magandang umaga!', 'Nawa''y laging nasa iyo ang kalusugan at kaligayahan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-023', 'bn', 'শুভ সকাল!', 'স্বাস্থ্য ও সুখ সবসময় আপনার সঙ্গে থাকুক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-023', 'ar', 'صباح الخير!', 'لتكن الصحة والسعادة معك دائمًا.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('good-morning-023', 'background', null, '/cards/good-morning-003.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('good-morning-024', 'good-morning', '{"theme":"sea","palette":["#D8F1FF","#7FC8F8","#2E86C1"],"seed":190056}'::jsonb, '{"font":"gowun","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('good-morning-024', 'ko', '힘내세요, 좋은 아침!', '오늘 하루도 잘 해내실 거예요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-024', 'en', 'Good Morning, You Can Do It!', 'You will do great today.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-024', 'ja', 'おはよう、がんばって！', '今日もきっとうまくいきますよ。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-024', 'zh', '早安，加油！', '今天你一定会很棒。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-024', 'es', '¡Buenos días, tú puedes!', 'Hoy te va a ir muy bien.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-024', 'vi', 'Chào buổi sáng, cố lên!', 'Hôm nay bạn sẽ làm thật tốt.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-024', 'pt', 'Bom dia, você consegue!', 'Hoje vai dar tudo certo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-024', 'id', 'Selamat pagi, semangat!', 'Hari ini kamu pasti bisa.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-024', 'fr', 'Bonjour, courage !', 'Vous allez très bien vous en sortir aujourd’hui.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-024', 'th', 'อรุณสวัสดิ์ สู้ๆ นะ', 'วันนี้คุณทำได้ดีแน่นอน')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-024', 'hi', 'सुप्रभात, आप कर सकते हैं!', 'आज आप बहुत अच्छा करेंगे।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-024', 'tw', '早安，加油！', '今天你一定會很棒。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-024', 'de', 'Guten Morgen, du schaffst das!', 'Du wirst das heute großartig machen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-024', 'it', 'Buongiorno, ce la puoi fare!', 'Oggi andrai alla grande.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-024', 'ru', 'Доброе утро, у вас всё получится!', 'Сегодня вы будете великолепны.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-024', 'tr', 'Günaydın, yapabilirsin!', 'Bugün harika olacaksın.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-024', 'ms', 'Selamat pagi, anda boleh!', 'Anda akan berjaya hari ini.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-024', 'fil', 'Magandang umaga, kaya mo ''yan!', 'Magaling ka ngayong araw.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-024', 'bn', 'শুভ সকাল, আপনি পারবেন!', 'আজ আপনি দারুণ করবেন।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-024', 'ar', 'صباح الخير، أنت قادر!', 'ستكون رائعًا اليوم.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('good-morning-024', 'background', null, '/cards/good-morning-004.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('good-morning-025', 'good-morning', '{"theme":"sunrise","palette":["#FFB36B","#FFDCA8","#FF7E5F"],"seed":197975}'::jsonb, '{"font":"jua","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('good-morning-025', 'ko', '좋은 아침', '감사와 기쁨이 넘치는 하루 되세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-025', 'en', 'Good Morning', 'Have a day overflowing with gratitude and joy.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-025', 'ja', 'おはよう', '感謝と喜びがあふれる一日を。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-025', 'zh', '早安', '愿你的一天充满感恩与喜悦。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-025', 'es', 'Buenos días', 'Que tengas un día lleno de gratitud y alegría.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-025', 'vi', 'Chào buổi sáng', 'Chúc một ngày tràn đầy biết ơn và niềm vui.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-025', 'pt', 'Bom dia', 'Tenha um dia cheio de gratidão e alegria.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-025', 'id', 'Selamat pagi', 'Semoga harimu penuh syukur dan sukacita.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-025', 'fr', 'Bonjour', 'Une journée remplie de gratitude et de joie.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-025', 'th', 'สวัสดีตอนเช้า', 'ขอให้วันนี้เต็มไปด้วยความสุขและความซาบซึ้ง')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-025', 'hi', 'सुप्रभात', 'आपका दिन आभार और आनंद से भरा रहे।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-025', 'tw', '早安', '願你的一天充滿感恩與喜悅。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-025', 'de', 'Guten Morgen', 'Hab einen Tag voller Dankbarkeit und Freude.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-025', 'it', 'Buongiorno', 'Passa una giornata piena di gratitudine e gioia.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-025', 'ru', 'Доброе утро', 'Пусть день будет полон благодарности и радости.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-025', 'tr', 'Günaydın', 'Şükran ve neşe dolu bir gün geçir.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-025', 'ms', 'Selamat pagi', 'Semoga hari anda melimpah dengan rasa syukur dan keriangan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-025', 'fil', 'Magandang umaga', 'Magkaroon ka ng araw na umaapaw sa pasasalamat at saya.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-025', 'bn', 'শুভ সকাল', 'কৃতজ্ঞতা ও আনন্দে ভরা একটি দিন কাটুক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-025', 'ar', 'صباح الخير', 'ليكن يومك مليئًا بالامتنان والفرح.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('good-morning-025', 'background', null, '/cards/good-morning-005.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('good-morning-026', 'good-morning', '{"theme":"coffee","palette":["#FBEBD9","#D9A97A","#6E4127"],"seed":205894}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('good-morning-026', 'ko', '산뜻한 아침', '좋은 사람들과 좋은 시간 보내세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-026', 'en', 'A Bright Morning', 'Enjoy good times with good people.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-026', 'ja', 'すがすがしい朝', '素敵な人たちと楽しい時間を過ごしてね。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-026', 'zh', '明亮的早晨', '和好朋友一起享受美好时光吧。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-026', 'es', 'Una mañana luminosa', 'Disfruta buenos momentos con buena gente.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-026', 'vi', 'Buổi sáng tươi sáng', 'Tận hưởng những phút giây vui bên người thân yêu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-026', 'pt', 'Manhã luminosa', 'Aproveite bons momentos com gente boa.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-026', 'id', 'Pagi yang cerah', 'Nikmati waktu yang menyenangkan bersama orang-orang baik.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-026', 'fr', 'Un matin lumineux', 'Profitez de bons moments avec des gens bien.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-026', 'th', 'เช้าที่สดใส', 'ขอให้มีช่วงเวลาดีๆ กับคนดีๆ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-026', 'hi', 'उजली सुबह', 'अच्छे लोगों के साथ अच्छा समय बिताएँ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-026', 'tw', '明亮的早晨', '和好朋友一起享受美好時光吧。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-026', 'de', 'Ein heller Morgen', 'Genieße schöne Stunden mit lieben Menschen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-026', 'it', 'Una mattina luminosa', 'Goditi bei momenti con le persone care.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-026', 'ru', 'Светлое утро', 'Наслаждайтесь добрыми минутами с хорошими людьми.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-026', 'tr', 'Aydınlık bir sabah', 'Güzel insanlarla güzel zamanlar geçir.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-026', 'ms', 'Pagi yang terang', 'Nikmati saat indah bersama insan yang baik.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-026', 'fil', 'Maliwanag na umaga', 'Magsaya ka kasama ng mabubuting tao.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-026', 'bn', 'উজ্জ্বল সকাল', 'ভালো মানুষদের সঙ্গে ভালো সময় কাটান।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-026', 'ar', 'صباح مشرق', 'استمتع بأوقات جميلة مع أناس طيبين.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('good-morning-026', 'background', null, '/cards/good-morning-001.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('good-morning-027', 'good-morning', '{"theme":"flowers","palette":["#EEE6FF","#B79CFF","#F6A6C9"],"seed":213813}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('good-morning-027', 'ko', '좋은 아침입니다', '오늘의 햇살이 당신을 환하게 비춰주길.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-027', 'en', 'Good Morning!', 'May today''s sunshine light up your way.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-027', 'ja', 'おはようございます', '今日の日ざしがあなたを明るく照らしますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-027', 'zh', '早上好！', '愿今天的阳光照亮你的路。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-027', 'es', '¡Buenos días!', 'Que el sol de hoy ilumine tu camino.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-027', 'vi', 'Chào buổi sáng!', 'Mong nắng hôm nay soi sáng con đường của bạn.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-027', 'pt', 'Bom dia!', 'Que o sol de hoje ilumine o seu caminho.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-027', 'id', 'Selamat pagi!', 'Semoga mentari hari ini menerangi jalanmu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-027', 'fr', 'Bonjour !', 'Que le soleil d’aujourd’hui éclaire votre chemin.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-027', 'th', 'อรุณสวัสดิ์', 'ขอให้แสงแดดวันนี้ส่องทางให้คุณ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-027', 'hi', 'सुप्रभात!', 'आज की धूप आपकी राह रोशन करे।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-027', 'tw', '早安！', '願今天的陽光照亮你的路。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-027', 'de', 'Guten Morgen!', 'Der Sonnenschein von heute soll dir den Weg leuchten.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-027', 'it', 'Buongiorno!', 'Che il sole di oggi illumini il tuo cammino.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-027', 'ru', 'Доброе утро!', 'Пусть сегодняшнее солнце освещает ваш путь.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-027', 'tr', 'Günaydın!', 'Bugünün güneşi yolunu aydınlatsın.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-027', 'ms', 'Selamat pagi!', 'Semoga cahaya mentari hari ini menerangi jalan anda.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-027', 'fil', 'Magandang umaga!', 'Nawa''y liwanagan ng araw ngayon ang iyong landas.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-027', 'bn', 'শুভ সকাল!', 'আজকের রোদ আপনার পথ আলোকিত করুক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-027', 'ar', 'صباح الخير!', 'لتُنِر شمس اليوم طريقك.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('good-morning-027', 'background', null, '/cards/good-morning-002.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('good-morning-028', 'good-morning', '{"theme":"nature","palette":["#D7ECFF","#8FC1E8","#4E8C5E"],"seed":221732}'::jsonb, '{"font":"noto-sans","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('good-morning-028', 'ko', '평안한 아침', '몸도 마음도 편안한 하루 되세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-028', 'en', 'A Peaceful Morning', 'Wishing you peace of body and mind today.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-028', 'ja', '穏やかな朝', '心も体もゆったりした一日を。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-028', 'zh', '平静的早晨', '祝你今天身心舒畅。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-028', 'es', 'Una mañana en paz', 'Te deseo paz de cuerpo y mente hoy.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-028', 'vi', 'Buổi sáng bình yên', 'Chúc thân an, tâm an trong ngày hôm nay.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-028', 'pt', 'Manhã de paz', 'Desejo paz para o corpo e a mente hoje.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-028', 'id', 'Pagi yang damai', 'Semoga tubuh dan pikiranmu tenang hari ini.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-028', 'fr', 'Un matin paisible', 'Je vous souhaite la paix du corps et de l’esprit.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-028', 'th', 'เช้าที่สงบ', 'ขอให้กายและใจสงบสุขในวันนี้')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-028', 'hi', 'शांत सुबह', 'आज आपका तन और मन शांत रहे।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-028', 'tw', '平靜的早晨', '祝你今天身心舒暢。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-028', 'de', 'Ein friedlicher Morgen', 'Ich wünsche dir heute Ruhe für Körper und Seele.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-028', 'it', 'Una mattina tranquilla', 'Ti auguro oggi pace nel corpo e nella mente.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-028', 'ru', 'Мирное утро', 'Желаю сегодня покоя телу и душе.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-028', 'tr', 'Huzurlu bir sabah', 'Bugün beden ve ruh huzuru diliyorum.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-028', 'ms', 'Pagi yang damai', 'Semoga anda tenang jasad dan jiwa hari ini.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-028', 'fil', 'Payapang umaga', 'Nais ko ngayong araw ang kapayapaan ng katawan at isip mo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-028', 'bn', 'শান্ত সকাল', 'আজ দেহ ও মনের শান্তি কামনা করি।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-028', 'ar', 'صباح هادئ', 'أتمنى لك اليوم راحة الجسد والعقل.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('good-morning-028', 'background', null, '/cards/good-morning-003.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('good-morning-029', 'good-morning', '{"theme":"watercolor","palette":["#F4F1FF","#C7B8F5","#F9C6D3"],"seed":229651}'::jsonb, '{"font":"gowun","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('good-morning-029', 'ko', '좋은 아침이에요', '행운이 함께하는 기분 좋은 하루 되세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-029', 'en', 'Good Morning', 'Have a lucky and cheerful day.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-029', 'ja', 'おはようございます', '幸運に恵まれる楽しい一日を。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-029', 'zh', '早上好', '祝你今天好运连连、心情愉快。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-029', 'es', 'Buenos días', 'Que tengas un día alegre y con mucha suerte.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-029', 'vi', 'Chào buổi sáng', 'Chúc một ngày may mắn và vui tươi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-029', 'pt', 'Bom dia', 'Tenha um dia alegre e cheio de sorte.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-029', 'id', 'Selamat pagi', 'Semoga harimu ceria dan penuh keberuntungan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-029', 'fr', 'Bonjour', 'Une journée joyeuse et pleine de chance.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-029', 'th', 'สวัสดีตอนเช้า', 'ขอให้วันนี้โชคดีและสดใส')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-029', 'hi', 'सुप्रभात', 'आपका दिन भाग्यशाली और खुशमिज़ाज रहे।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-029', 'tw', '早安', '祝你今天好運連連、心情愉快。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-029', 'de', 'Guten Morgen', 'Hab einen glücklichen und fröhlichen Tag.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-029', 'it', 'Buongiorno', 'Ti auguro una giornata fortunata e allegra.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-029', 'ru', 'Доброе утро', 'Желаю удачного и весёлого дня.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-029', 'tr', 'Günaydın', 'Şanslı ve neşeli bir gün geçir.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-029', 'ms', 'Selamat pagi', 'Semoga hari anda bertuah dan ceria.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-029', 'fil', 'Magandang umaga', 'Magkaroon ka ng masuwerte at masayang araw.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-029', 'bn', 'শুভ সকাল', 'ভাগ্যবান ও হাসিখুশি একটি দিন কাটুক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-029', 'ar', 'صباح الخير', 'أتمنى لك يومًا محظوظًا ومبهجًا.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('good-morning-029', 'background', null, '/cards/good-morning-004.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('good-morning-030', 'good-morning', '{"theme":"sea","palette":["#D8F1FF","#7FC8F8","#2E86C1"],"seed":237570}'::jsonb, '{"font":"jua","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('good-morning-030', 'ko', '오늘도 좋은 아침', '사랑하는 마음을 담아 인사합니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-030', 'en', 'Another Good Morning', 'Greeting you with love today.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-030', 'ja', '今日もおはよう', '愛を込めてあいさつします。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-030', 'zh', '今天也早安', '满怀爱意向你问好。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-030', 'es', 'Otro buen día', 'Te saludo con cariño hoy.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-030', 'vi', 'Lại một buổi sáng đẹp', 'Gửi bạn lời chào đầy yêu thương.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-030', 'pt', 'Mais um bom dia', 'Te desejo bom dia com muito carinho.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-030', 'id', 'Pagi yang baik lagi', 'Kusapa kamu dengan penuh kasih hari ini.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-030', 'fr', 'Encore un beau matin', 'Je vous dis bonjour avec affection.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-030', 'th', 'อีกหนึ่งเช้าที่ดี', 'ทักทายด้วยความรักในวันนี้')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-030', 'hi', 'फिर एक सुप्रभात', 'आज भी प्यार भरा नमस्कार।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-030', 'tw', '今天也早安', '滿懷愛意向你問好。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-030', 'de', 'Noch einmal guten Morgen', 'Ich grüße dich heute mit Liebe.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-030', 'it', 'Ancora buongiorno', 'Ti saluto oggi con affetto.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-030', 'ru', 'Ещё одно доброе утро', 'Приветствую вас сегодня с любовью.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-030', 'tr', 'Bir günaydın daha', 'Bugün seni sevgiyle selamlıyorum.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-030', 'ms', 'Selamat pagi sekali lagi', 'Menyapa anda dengan kasih sayang hari ini.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-030', 'fil', 'Isa pang magandang umaga', 'Binabati kita ngayong araw nang may pagmamahal.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-030', 'bn', 'আরও একটি শুভ সকাল', 'আজ ভালোবাসা দিয়ে আপনাকে শুভেচ্ছা জানাই।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('good-morning-030', 'ar', 'صباح خير آخر', 'أحييك اليوم بكل محبة.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('good-morning-030', 'background', null, '/cards/good-morning-005.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('health-001', 'health', '{"theme":"nature","palette":["#CDEFD8","#7CC49A","#3E8E63"],"seed":245489}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, true, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('health-001', 'ko', '늘 건강하세요', '건강이 최고의 행복입니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-001', 'en', 'Stay Healthy', 'Good health is the greatest happiness.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-001', 'ja', 'いつまでもお元気で', '健康こそいちばんの幸せです。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-001', 'zh', '身体健康', '健康就是最大的幸福。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-001', 'es', 'Mucha salud', 'La buena salud es la mayor felicidad.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-001', 'vi', 'Luôn khỏe mạnh nhé', 'Sức khỏe là hạnh phúc lớn nhất.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-001', 'pt', 'Muita saúde', 'Saúde é a maior felicidade.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-001', 'id', 'Sehat selalu', 'Kesehatan adalah kebahagiaan terbesar.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-001', 'fr', 'Prenez soin de vous', 'La santé est le plus grand des bonheurs.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-001', 'th', 'สุขภาพแข็งแรงนะ', 'สุขภาพดีคือความสุขที่ยิ่งใหญ่ที่สุด')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-001', 'hi', 'स्वस्थ रहें', 'अच्छी सेहत ही सबसे बड़ी खुशी है।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-001', 'tw', '身體健康', '健康就是最大的幸福。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-001', 'de', 'Bleib gesund', 'Gute Gesundheit ist das größte Glück.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-001', 'it', 'Stai in salute', 'La buona salute è la felicità più grande.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-001', 'ru', 'Будьте здоровы', 'Крепкое здоровье — величайшее счастье.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-001', 'tr', 'Sağlıklı kal', 'İyi sağlık en büyük mutluluktur.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-001', 'ms', 'Kekal sihat', 'Kesihatan yang baik ialah kebahagiaan terbesar.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-001', 'fil', 'Manatiling malusog', 'Ang mabuting kalusugan ang pinakamalaking kaligayahan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-001', 'bn', 'সুস্থ থাকুন', 'ভালো স্বাস্থ্যই সবচেয়ে বড় সুখ।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-001', 'ar', 'حافظ على صحتك', 'الصحة الجيدة أعظم سعادة.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('health-001', 'background', null, '/cards/health-001.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('health-002', 'health', '{"theme":"leaves","palette":["#EAF7E5","#8BC34A","#4C8C2B"],"seed":253408}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, true, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('health-002', 'ko', '건강 기원', '오늘도 아프지 말고 건강하세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-002', 'en', 'Wishing You Health', 'Stay well and healthy today.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-002', 'ja', '健康を願って', '今日も元気に過ごしてくださいね。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-002', 'zh', '祝你健康', '今天也要好好的，健健康康。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-002', 'es', 'Te deseo salud', 'Que estés bien y con salud hoy.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-002', 'vi', 'Chúc bạn khỏe mạnh', 'Hôm nay cũng khỏe mạnh, bình an nhé.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-002', 'pt', 'Desejo saúde', 'Fique bem e com saúde hoje.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-002', 'id', 'Semoga sehat', 'Tetap sehat dan bugar hari ini.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-002', 'fr', 'Bonne santé', 'Restez en forme aujourd’hui.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-002', 'th', 'ขอให้สุขภาพดี', 'วันนี้ก็แข็งแรงนะ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-002', 'hi', 'आपके स्वास्थ्य की कामना', 'आज भी स्वस्थ और तंदुरुस्त रहें।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-002', 'tw', '祝你健康', '今天也要好好的，健健康康。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-002', 'de', 'Ich wünsche dir Gesundheit', 'Bleib heute gesund und munter.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-002', 'it', 'Ti auguro salute', 'Stai bene e in forma oggi.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-002', 'ru', 'Желаю вам здоровья', 'Будьте сегодня бодры и здоровы.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-002', 'tr', 'Sana sağlık diliyorum', 'Bugün zinde ve sağlıklı kal.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-002', 'ms', 'Semoga anda sihat', 'Kekal sihat dan segar hari ini.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-002', 'fil', 'Nais ko ang iyong kalusugan', 'Manatiling malusog at masigla ngayon.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-002', 'bn', 'আপনার সুস্বাস্থ্য কামনা করি', 'আজ সুস্থ ও সতেজ থাকুন।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-002', 'ar', 'أتمنى لك الصحة', 'ابقَ بصحة ونشاط اليوم.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('health-002', 'background', null, '/cards/health-002.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('health-003', 'health', '{"theme":"watercolor","palette":["#EFFAF4","#A8E6CF","#FFD3B6"],"seed":261327}'::jsonb, '{"font":"noto-sans","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('health-003', 'ko', '건강하게 지내세요', '몸도 마음도 튼튼한 하루 되세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-003', 'en', 'Be Well', 'Strong in body, calm in mind.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-003', 'ja', 'お元気で', '体は丈夫に、心は穏やかに。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-003', 'zh', '保重身体', '身体强健，心情平和。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-003', 'es', 'Que estés bien', 'Cuerpo fuerte, mente tranquila.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-003', 'vi', 'Mạnh khỏe nhé', 'Thân thể khỏe mạnh, tâm hồn thư thái.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-003', 'pt', 'Fique bem', 'Corpo forte, mente tranquila.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-003', 'id', 'Jaga diri baik-baik', 'Tubuh kuat, pikiran tenang.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-003', 'fr', 'Portez-vous bien', 'Corps solide, esprit serein.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-003', 'th', 'ดูแลตัวเองด้วย', 'กายแข็งแรง ใจสงบ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-003', 'hi', 'सदा स्वस्थ रहें', 'तन से मज़बूत, मन से शांत।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-003', 'tw', '保重身體', '身體強健，心情平和。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-003', 'de', 'Bleib gesund', 'Stark im Körper, ruhig im Geist.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-003', 'it', 'Stai bene', 'Forte nel corpo, sereno nella mente.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-003', 'ru', 'Будьте здоровы', 'Сильного тела и спокойного духа.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-003', 'tr', 'İyi ol', 'Bedenin güçlü, aklın sakin olsun.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-003', 'ms', 'Jaga diri', 'Kuat tubuh, tenang fikiran.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-003', 'fil', 'Mag-ingat ka', 'Malakas ang katawan, kalmado ang isip.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-003', 'bn', 'ভালো থাকুন', 'শরীর সবল, মন শান্ত থাকুক।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-003', 'ar', 'كن بخير', 'جسد قوي وعقل هادئ.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('health-003', 'background', null, '/cards/health-003.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('health-004', 'health', '{"theme":"sunrise","palette":["#FFB36B","#FFDCA8","#FF7E5F"],"seed":269246}'::jsonb, '{"font":"gowun","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('health-004', 'ko', '건강이 제일이에요', '식사 잘 챙기시고 푹 쉬세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-004', 'en', 'Health Comes First', 'Eat well and rest well.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-004', 'ja', '健康第一', 'しっかり食べて、ゆっくり休んでね。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-004', 'zh', '健康第一', '好好吃饭，好好休息。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-004', 'es', 'Primero la salud', 'Come bien y descansa bien.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-004', 'vi', 'Sức khỏe là trên hết', 'Ăn uống đầy đủ và nghỉ ngơi thật tốt.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-004', 'pt', 'Saúde em primeiro lugar', 'Coma bem e descanse bem.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-004', 'id', 'Kesehatan yang utama', 'Makan yang cukup dan istirahat yang cukup.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-004', 'fr', 'La santé d’abord', 'Mangez bien et reposez-vous bien.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-004', 'th', 'สุขภาพมาก่อน', 'กินให้อิ่ม นอนให้พอ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-004', 'hi', 'सेहत सबसे पहले', 'अच्छा खाएँ और भरपूर आराम करें।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-004', 'tw', '健康第一', '好好吃飯，好好休息。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-004', 'de', 'Gesundheit geht vor', 'Iss gut und ruh dich gut aus.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-004', 'it', 'Prima di tutto la salute', 'Mangia bene e riposa bene.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-004', 'ru', 'Здоровье прежде всего', 'Хорошо питайтесь и хорошо отдыхайте.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-004', 'tr', 'Önce sağlık', 'İyi ye, iyi dinlen.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-004', 'ms', 'Kesihatan diutamakan', 'Makan dengan baik dan berehat dengan baik.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-004', 'fil', 'Kalusugan muna', 'Kumain nang mabuti at magpahinga nang mabuti.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-004', 'bn', 'আগে স্বাস্থ্য', 'ভালো খান আর ভালো বিশ্রাম নিন।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-004', 'ar', 'الصحة أولًا', 'كُل جيدًا واسترح جيدًا.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('health-004', 'background', null, '/cards/theme-health2-mint.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('health-005', 'health', '{"theme":"simple","palette":["#FFFCF5","#E9A23B","#B9761A"],"seed":277165}'::jsonb, '{"font":"jua","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('health-005', 'ko', '건강을 빕니다', '언제나 활기차고 건강하시길.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-005', 'en', 'Wishing You Good Health', 'May you always be lively and healthy.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-005', 'ja', 'ご健康をお祈りします', 'いつも元気で健やかでありますように。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-005', 'zh', '祝您身体健康', '愿你永远精神饱满、身体健康。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-005', 'es', 'Te deseo buena salud', 'Que siempre estés lleno de vida y salud.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-005', 'vi', 'Chúc sức khỏe dồi dào', 'Mong bạn luôn tràn đầy sức sống.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-005', 'pt', 'Desejo muita saúde', 'Que você esteja sempre cheio de vida e saúde.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-005', 'id', 'Semoga selalu sehat', 'Semoga kamu selalu bersemangat dan sehat.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-005', 'fr', 'Je vous souhaite la santé', 'Restez toujours plein de vie et en bonne santé.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-005', 'th', 'ขอให้สุขภาพแข็งแรง', 'ขอให้กระปรี้กระเปร่าและแข็งแรงเสมอ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-005', 'hi', 'उत्तम स्वास्थ्य की कामना', 'आप सदा चुस्त और स्वस्थ रहें।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-005', 'tw', '祝您身體健康', '願你永遠精神飽滿、身體健康。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-005', 'de', 'Beste Gesundheit für dich', 'Du sollst immer munter und gesund sein.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-005', 'it', 'Ti auguro buona salute', 'Che tu sia sempre vivace e in forma.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-005', 'ru', 'Желаю крепкого здоровья', 'Пусть вы всегда будете бодры и здоровы.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-005', 'tr', 'Sana sağlık diliyorum', 'Her zaman canlı ve sağlıklı ol.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-005', 'ms', 'Semoga anda sihat sentiasa', 'Semoga anda sentiasa cergas dan sihat.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-005', 'fil', 'Nais ko ang mabuting kalusugan mo', 'Nawa''y lagi kang masigla at malusog.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-005', 'bn', 'আপনার সুস্বাস্থ্য কামনা করি', 'আপনি সবসময় প্রাণবন্ত ও সুস্থ থাকুন।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-005', 'ar', 'أتمنى لك صحة جيدة', 'لتكن دائمًا نشيطًا وبصحة جيدة.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('health-005', 'background', null, '/cards/health-002.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('health-006', 'health', '{"theme":"nature","palette":["#D7ECFF","#8FC1E8","#4E8C5E"],"seed":285084}'::jsonb, '{"font":"noto-serif","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('health-006', 'ko', '오늘도 건강하게', '가벼운 산책으로 상쾌한 하루 보내세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-006', 'en', 'Healthy Today', 'Enjoy a light walk and a refreshing day.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-006', 'ja', '今日も元気に', '軽いお散歩で気持ちのいい一日を。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-006', 'zh', '今天也健康', '散散步，享受清爽的一天。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-006', 'es', 'Saludable hoy', 'Disfruta un paseo y un día refrescante.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-006', 'vi', 'Khỏe mạnh hôm nay', 'Đi dạo nhẹ nhàng và tận hưởng ngày tươi mát.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-006', 'pt', 'Saudável hoje', 'Faça uma caminhada leve e aproveite o dia.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-006', 'id', 'Sehat hari ini', 'Jalan santai sebentar dan nikmati hari yang segar.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-006', 'fr', 'En forme aujourd’hui', 'Une petite promenade pour une journée rafraîchissante.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-006', 'th', 'แข็งแรงวันนี้', 'เดินเล่นเบาๆ แล้วสดชื่นทั้งวัน')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-006', 'hi', 'आज स्वस्थ दिन', 'हल्की सैर करें और तरोताज़ा रहें।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-006', 'tw', '今天也健康', '散散步，享受清爽的一天。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-006', 'de', 'Gesund durch den Tag', 'Genieße einen kleinen Spaziergang und einen erfrischenden Tag.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-006', 'it', 'Sano oggi', 'Goditi una piccola passeggiata e una giornata rigenerante.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-006', 'ru', 'Здоровый день', 'Насладитесь лёгкой прогулкой и свежим днём.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-006', 'tr', 'Bugün sağlıklı', 'Hafif bir yürüyüşün ve ferah bir günün tadını çıkar.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-006', 'ms', 'Sihat hari ini', 'Nikmati berjalan santai dan hari yang menyegarkan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-006', 'fil', 'Malusog ngayon', 'Mag-enjoy sa magaan na lakad at sa preskong araw.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-006', 'bn', 'আজ সুস্থ', 'হালকা হাঁটা আর সতেজ একটি দিন উপভোগ করুন।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-006', 'ar', 'صحة جيدة اليوم', 'استمتع بنزهة خفيفة ويوم منعش.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('health-006', 'background', null, '/cards/theme-health2-pinepath.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('health-007', 'health', '{"theme":"leaves","palette":["#FFF4E0","#F2A65A","#C0392B"],"seed":293003}'::jsonb, '{"font":"nanum-pen","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('health-007', 'ko', '건강하세요', '당신의 건강을 늘 기도합니다.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-007', 'en', 'Be Healthy', 'Always praying for your good health.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-007', 'ja', 'お体を大切に', 'いつもあなたの健康を祈っています。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-007', 'zh', '愿你健康', '一直为你的健康祈祷。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-007', 'es', 'Cuídate mucho', 'Siempre rezo por tu buena salud.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-007', 'vi', 'Giữ gìn sức khỏe', 'Luôn cầu chúc bạn khỏe mạnh.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-007', 'pt', 'Cuide-se', 'Sempre rezo pela sua saúde.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-007', 'id', 'Sehat ya', 'Selalu kudoakan kesehatanmu.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-007', 'fr', 'Prenez soin de vous', 'Je prie toujours pour votre santé.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-007', 'th', 'ขอให้แข็งแรง', 'อธิษฐานให้คุณสุขภาพดีเสมอ')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-007', 'hi', 'स्वस्थ रहिए', 'आपकी अच्छी सेहत के लिए सदा प्रार्थना है।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-007', 'tw', '願你健康', '一直為你的健康祈禱。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-007', 'de', 'Bleib gesund', 'Ich bete immer für deine Gesundheit.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-007', 'it', 'Stai in salute', 'Prego sempre per la tua salute.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-007', 'ru', 'Будьте здоровы', 'Я всегда молюсь о вашем здоровье.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-007', 'tr', 'Sağlıklı ol', 'Sağlığın için hep dua ediyorum.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-007', 'ms', 'Jadilah sihat', 'Saya sentiasa mendoakan kesihatan anda.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-007', 'fil', 'Maging malusog', 'Lagi akong nananalangin para sa kalusugan mo.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-007', 'bn', 'সুস্থ থাকুন', 'আপনার সুস্বাস্থ্যের জন্য আমি সবসময় প্রার্থনা করি।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-007', 'ar', 'كن بصحة جيدة', 'أدعو دائمًا لك بالصحة.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('health-007', 'background', null, '/cards/health-001.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-02 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
insert into public.greeting_cards (id, category_id, art, layout, featured, weekday, occasion) values ('health-008', 'health', '{"theme":"watercolor","palette":["#F4F1FF","#C7B8F5","#F9C6D3"],"seed":300922}'::jsonb, '{"font":"noto-sans","titleSize":84,"bodySize":50,"color":"#3A2A14","position":"center","panel":true}'::jsonb, false, null, null)
  on conflict (id) do update set category_id = excluded.category_id, art = excluded.art, layout = excluded.layout, featured = excluded.featured, weekday = excluded.weekday, occasion = excluded.occasion, updated_at = now();
insert into public.card_translations (card_id, language, title, body) values ('health-008', 'ko', '환절기 건강 조심하세요', '따뜻하게 입고 감기 조심하세요.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-008', 'en', 'Take Care This Season', 'Dress warmly and stay well.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-008', 'ja', '季節の変わり目です', '暖かくして、風邪に気をつけてね。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-008', 'zh', '换季注意身体', '多穿点衣服，小心着凉。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-008', 'es', 'Cuídate en este cambio de clima', 'Abrígate bien y no te resfríes.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-008', 'vi', 'Giao mùa giữ sức khỏe', 'Mặc ấm và cẩn thận cảm lạnh nhé.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-008', 'pt', 'Cuidado com a mudança de tempo', 'Agasalhe-se e fique bem.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-008', 'id', 'Hati-hati pancaroba', 'Pakai baju hangat dan jaga kesehatan.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-008', 'fr', 'Attention aux changements de saison', 'Couvrez-vous bien et portez-vous bien.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-008', 'th', 'ระวังเปลี่ยนฤดู', 'แต่งตัวให้อบอุ่นและดูแลสุขภาพด้วย')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-008', 'hi', 'इस मौसम में ध्यान रखें', 'गरम कपड़े पहनें और स्वस्थ रहें।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-008', 'tw', '換季注意身體', '多穿點衣服，小心著涼。')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-008', 'de', 'Pass in dieser Jahreszeit auf dich auf', 'Zieh dich warm an und bleib gesund.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-008', 'it', 'Abbi cura di te in questa stagione', 'Copriti bene e stai bene.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-008', 'ru', 'Берегите себя в это время года', 'Одевайтесь тепло и не болейте.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-008', 'tr', 'Bu mevsimde kendine dikkat et', 'Sıcak giyin ve sağlıklı kal.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-008', 'ms', 'Jaga diri pada musim ini', 'Berpakaian hangat dan kekal sihat.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-008', 'fil', 'Mag-ingat sa panahong ito', 'Magsuot ng mainit at manatiling maayos.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-008', 'bn', 'এই ঋতুতে যত্ন নিন', 'গরম কাপড় পরুন আর সুস্থ থাকুন।')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
insert into public.card_translations (card_id, language, title, body) values ('health-008', 'ar', 'اعتنِ بنفسك في هذا الفصل', 'البس دافئًا وابقَ بخير.')
  on conflict (card_id, language) do update set title = excluded.title, body = excluded.body;
commit;
