-- HelloCard365 setup 2: card data part 1 of 5 (safe to run again)
begin;
insert into public.categories (id, icon, sort_order, names, seo) values ('good-morning', '🌅', 1, '{"ko":"좋은 아침","en":"Good Morning","ja":"おはよう","zh":"早上好","es":"Buenos días","vi":"Chào buổi sáng","pt":"Bom dia","id":"Selamat pagi","fr":"Bonjour","th":"สวัสดีตอนเช้า","hi":"सुप्रभात"}'::jsonb, '{"ko":{"title":"좋은 아침 인사 이미지 · 무료 아침 인사말","description":"카카오톡으로 바로 보내는 무료 좋은 아침 인사 이미지와 아침 인사말 모음. 매일 새로운 아침 인사카드를 보내 보세요."},"en":{"title":"Good Morning Images & Cards — Free Morning Wishes","description":"Free good morning images, cards and messages you can share on WhatsApp, Facebook and Telegram in one tap."},"ja":{"title":"おはよう画像・朝のあいさつカード（無料）","description":"スマホからすぐ送れる、無料のおはよう画像と朝のあいさつメッセージ。毎朝新しいカードを届けましょう。"},"zh":{"title":"早上好图片 · 免费早安问候卡","description":"免费的早安图片和问候语，一键分享到WhatsApp、Facebook等应用。每天送上新的早安卡片。"},"es":{"title":"Imágenes de buenos días y tarjetas gratis","description":"Imágenes, tarjetas y frases de buenos días gratis para compartir por WhatsApp, Facebook y Telegram con un toque."},"vi":{"title":"Ảnh chào buổi sáng · Thiệp chào buổi sáng miễn phí","description":"Ảnh và lời chào buổi sáng miễn phí, gửi ngay qua Messenger, WhatsApp và nhiều ứng dụng khác chỉ với một chạm."},"pt":{"title":"Imagens de bom dia e cartões grátis","description":"Imagens, cartões e mensagens de bom dia grátis para mandar no WhatsApp, Facebook e Telegram com um toque."},"id":{"title":"Gambar selamat pagi & kartu ucapan gratis","description":"Gambar, kartu, dan ucapan selamat pagi gratis untuk dibagikan lewat WhatsApp, Facebook, dan Telegram."},"fr":{"title":"Images bonjour et cartes gratuites","description":"Images, cartes et messages « bonjour » gratuits à partager sur WhatsApp, Facebook et Telegram en un geste."},"th":{"title":"รูปสวัสดีตอนเช้า · การ์ดอวยพรฟรี","description":"รูปและคำอวยพรสวัสดีตอนเช้าฟรี ส่งผ่าน WhatsApp, Facebook และ Telegram ได้ในแตะเดียว"},"hi":{"title":"सुप्रभात इमेज और कार्ड — मुफ़्त गुड मॉर्निंग शुभकामनाएँ","description":"मुफ़्त सुप्रभात इमेज, कार्ड और संदेश, जिन्हें WhatsApp, Facebook और Telegram पर एक टैप में भेज सकते हैं।"}}'::jsonb)
  on conflict (id) do update set icon = excluded.icon, sort_order = excluded.sort_order, names = excluded.names, seo = excluded.seo;
insert into public.categories (id, icon, sort_order, names, seo) values ('good-day', '☀️', 2, '{"ko":"좋은 하루","en":"Good Day","ja":"良い一日を","zh":"祝你愉快","es":"Buen día","vi":"Ngày tốt lành","pt":"Bom dia a dia","id":"Hari yang baik","fr":"Bonne journée","th":"ขอให้เป็นวันที่ดี","hi":"शुभ दिन"}'::jsonb, '{"ko":{"title":"좋은 하루 인사 · 무료 좋은 하루 이미지","description":"좋은 하루 되세요! 가족과 친구에게 보내는 무료 좋은 하루 인사 이미지와 인사말."},"en":{"title":"Have a Good Day Images — Free Daily Wishes","description":"Free \"have a good day\" cards and daily wishes to share in one tap."},"ja":{"title":"良い一日をの画像・毎日のあいさつ","description":"「良い一日を」を伝える無料カード。家族や友だちに毎日の気持ちを届けましょう。"},"zh":{"title":"祝你今天愉快图片 · 每日问候","description":"免费的“祝你今天愉快”问候卡，把每天的好心情送给家人朋友。"},"es":{"title":"Imágenes de que tengas un buen día — gratis","description":"Tarjetas gratis para desear un buen día a tu familia y amigos."},"vi":{"title":"Ảnh chúc một ngày tốt lành · Lời chúc mỗi ngày","description":"Thiệp chúc một ngày tốt lành miễn phí gửi đến gia đình và bạn bè."},"pt":{"title":"Imagens de tenha um bom dia — grátis","description":"Cartões grátis para desejar um bom dia à família e aos amigos."},"id":{"title":"Gambar ucapan semoga harimu menyenangkan","description":"Kartu gratis untuk mendoakan hari yang baik bagi keluarga dan teman."},"fr":{"title":"Images bonne journée — cartes gratuites","description":"Cartes gratuites pour souhaiter une bonne journée à vos proches."},"th":{"title":"รูปขอให้เป็นวันที่ดี · คำอวยพรรายวัน","description":"การ์ดฟรีสำหรับอวยพรให้ครอบครัวและเพื่อนมีวันที่ดี"},"hi":{"title":"आपका दिन शुभ हो इमेज — मुफ़्त रोज़ की शुभकामनाएँ","description":"\"आपका दिन शुभ हो\" के मुफ़्त कार्ड और रोज़ की शुभकामनाएँ, एक टैप में भेजें।"}}'::jsonb)
  on conflict (id) do update set icon = excluded.icon, sort_order = excluded.sort_order, names = excluded.names, seo = excluded.seo;
insert into public.categories (id, icon, sort_order, names, seo) values ('health', '🌿', 3, '{"ko":"건강 기원","en":"Health","ja":"健康","zh":"健康","es":"Salud","vi":"Sức khỏe","pt":"Saúde","id":"Kesehatan","fr":"Santé","th":"สุขภาพ","hi":"स्वास्थ्य"}'::jsonb, '{"ko":{"title":"건강 인사말 · 건강 기원 인사카드","description":"부모님과 지인께 보내는 따뜻한 건강 인사말과 건강 기원 이미지 무료 모음."},"en":{"title":"Stay Healthy Wishes — Health Greeting Cards","description":"Free get-well and stay-healthy greeting cards to share with family and friends."},"ja":{"title":"健康を願うカード・お見舞いメッセージ","description":"「お元気で」「ご自愛ください」など、健康を願う無料のあいさつカード。"},"zh":{"title":"祝你健康 · 健康祝福卡","description":"免费的健康祝福卡片，送上“身体健康”“保重身体”的温暖问候。"},"es":{"title":"Tarjetas para desear salud — mensajes gratis","description":"Tarjetas gratis para desear salud y bienestar a tus seres queridos."},"vi":{"title":"Thiệp chúc sức khỏe miễn phí","description":"Thiệp chúc sức khỏe, lời hỏi thăm ấm áp gửi đến người thân yêu."},"pt":{"title":"Cartões de saúde — mensagens grátis","description":"Cartões grátis para desejar saúde e bem-estar a quem você ama."},"id":{"title":"Kartu ucapan semoga sehat — gratis","description":"Kartu gratis untuk mendoakan kesehatan orang tersayang."},"fr":{"title":"Cartes de vœux de santé — gratuites","description":"Cartes gratuites pour souhaiter santé et bien-être à vos proches."},"th":{"title":"การ์ดอวยพรสุขภาพแข็งแรงฟรี","description":"การ์ดฟรีสำหรับอวยพรให้คนที่รักสุขภาพแข็งแรง"},"hi":{"title":"स्वस्थ रहें शुभकामनाएँ — स्वास्थ्य कार्ड","description":"परिवार और दोस्तों को भेजने के लिए मुफ़्त स्वस्थ रहें और जल्द ठीक हों कार्ड।"}}'::jsonb)
  on conflict (id) do update set icon = excluded.icon, sort_order = excluded.sort_order, names = excluded.names, seo = excluded.seo;
insert into public.categories (id, icon, sort_order, names, seo) values ('happiness', '😊', 4, '{"ko":"행복 기원","en":"Happiness","ja":"幸せ","zh":"幸福","es":"Felicidad","vi":"Hạnh phúc","pt":"Felicidade","id":"Kebahagiaan","fr":"Bonheur","th":"ความสุข","hi":"खुशी"}'::jsonb, '{"ko":{"title":"행복 인사말 · 행복한 하루 인사 이미지","description":"행복한 하루를 기원하는 인사말과 이미지를 무료로 보내 보세요."},"en":{"title":"Happy Day Images — Happiness Greeting Cards","description":"Free happy day images and wishes to brighten someone''s day."},"ja":{"title":"幸せを願うカード・ハッピーな一日","description":"幸せな一日を願う、無料のあいさつカードとメッセージ。"},"zh":{"title":"幸福快乐图片 · 幸福祝福卡","description":"免费的幸福祝福卡，祝你今天开心快乐。"},"es":{"title":"Imágenes de feliz día — tarjetas de felicidad","description":"Tarjetas gratis para desear felicidad y alegría cada día."},"vi":{"title":"Ảnh chúc hạnh phúc · Thiệp vui vẻ","description":"Thiệp chúc hạnh phúc, một ngày vui vẻ miễn phí."},"pt":{"title":"Imagens de felicidade — cartões grátis","description":"Cartões grátis para desejar felicidade e alegria todos os dias."},"id":{"title":"Gambar ucapan bahagia — kartu gratis","description":"Kartu gratis untuk mendoakan kebahagiaan setiap hari."},"fr":{"title":"Images de bonheur — cartes gratuites","description":"Cartes gratuites pour souhaiter bonheur et joie chaque jour."},"th":{"title":"รูปอวยพรความสุข · การ์ดฟรี","description":"การ์ดฟรีสำหรับอวยพรให้มีความสุขทุกวัน"},"hi":{"title":"खुशियों भरा दिन इमेज — खुशी के शुभकामना कार्ड","description":"किसी का दिन रोशन करने के लिए मुफ़्त खुशी भरी इमेज और शुभकामनाएँ।"}}'::jsonb)
  on conflict (id) do update set icon = excluded.icon, sort_order = excluded.sort_order, names = excluded.names, seo = excluded.seo;
insert into public.categories (id, icon, sort_order, names, seo) values ('thanks', '🙏', 5, '{"ko":"감사 인사","en":"Thank You","ja":"ありがとう","zh":"感谢","es":"Gracias","vi":"Cảm ơn","pt":"Obrigado","id":"Terima kasih","fr":"Merci","th":"ขอบคุณ","hi":"धन्यवाद"}'::jsonb, '{"ko":{"title":"감사 인사말 · 감사 카드 이미지","description":"고마운 마음을 전하는 감사 인사말과 감사 카드 무료 모음."},"en":{"title":"Thank You Cards — Free Gratitude Greetings","description":"Free thank you cards and messages to show your gratitude."},"ja":{"title":"ありがとうカード・感謝のメッセージ（無料）","description":"「ありがとう」を伝える無料の感謝カード。心からの気持ちを届けましょう。"},"zh":{"title":"感谢卡 · 免费感恩问候","description":"免费感谢卡片，表达你的感恩与谢意。"},"es":{"title":"Tarjetas de agradecimiento gratis","description":"Tarjetas de gracias gratis para expresar tu gratitud de corazón."},"vi":{"title":"Thiệp cảm ơn miễn phí","description":"Thiệp cảm ơn miễn phí để gửi lời tri ân chân thành."},"pt":{"title":"Cartões de agradecimento grátis","description":"Cartões de obrigado grátis para agradecer de coração."},"id":{"title":"Kartu ucapan terima kasih gratis","description":"Kartu terima kasih gratis untuk menyampaikan rasa syukur."},"fr":{"title":"Cartes de remerciement gratuites","description":"Cartes de remerciement gratuites pour dire merci du fond du cœur."},"th":{"title":"การ์ดขอบคุณฟรี","description":"การ์ดขอบคุณฟรีสำหรับแสดงความขอบคุณจากใจ"},"hi":{"title":"धन्यवाद कार्ड — मुफ़्त आभार संदेश","description":"अपना आभार जताने के लिए मुफ़्त धन्यवाद कार्ड और संदेश।"}}'::jsonb)
  on conflict (id) do update set icon = excluded.icon, sort_order = excluded.sort_order, names = excluded.names, seo = excluded.seo;
insert into public.categories (id, icon, sort_order, names, seo) values ('luck', '🍀', 6, '{"ko":"행운 기원","en":"Good Luck","ja":"幸運","zh":"好运","es":"Buena suerte","vi":"May mắn","pt":"Boa sorte","id":"Keberuntungan","fr":"Bonne chance","th":"โชคดี","hi":"शुभकामना"}'::jsonb, '{"ko":{"title":"행운 인사말 · 네잎클로버 행운 이미지","description":"행운을 비는 인사말과 네잎클로버, 황금빛 행운 인사카드 무료 모음."},"en":{"title":"Good Luck Wishes — Lucky Greeting Cards","description":"Free good luck cards with four-leaf clovers and golden wishes."},"ja":{"title":"幸運を祈るカード・開運メッセージ","description":"幸運や成功を祈る、無料のあいさつカード。"},"zh":{"title":"好运祝福 · 幸运问候卡","description":"免费的好运祝福卡，祝你心想事成、好运连连。"},"es":{"title":"Tarjetas de buena suerte gratis","description":"Tarjetas gratis para desear buena suerte y éxito."},"vi":{"title":"Thiệp chúc may mắn miễn phí","description":"Thiệp chúc may mắn, thành công, vạn sự như ý."},"pt":{"title":"Cartões de boa sorte grátis","description":"Cartões grátis para desejar boa sorte e sucesso."},"id":{"title":"Kartu ucapan semoga beruntung — gratis","description":"Kartu gratis untuk mendoakan keberuntungan dan kesuksesan."},"fr":{"title":"Cartes bonne chance — gratuites","description":"Cartes gratuites pour souhaiter bonne chance et réussite."},"th":{"title":"การ์ดอวยพรโชคดีฟรี","description":"การ์ดฟรีสำหรับอวยพรให้โชคดีและประสบความสำเร็จ"},"hi":{"title":"गुड लक शुभकामनाएँ — सौभाग्य के कार्ड","description":"चार पत्तों वाले क्लोवर और सुनहरी शुभकामनाओं वाले मुफ़्त गुड लक कार्ड।"}}'::jsonb)
  on conflict (id) do update set icon = excluded.icon, sort_order = excluded.sort_order, names = excluded.names, seo = excluded.seo;
insert into public.categories (id, icon, sort_order, names, seo) values ('love', '❤️', 7, '{"ko":"사랑","en":"Love","ja":"愛","zh":"爱情","es":"Amor","vi":"Tình yêu","pt":"Amor","id":"Cinta","fr":"Amour","th":"ความรัก","hi":"प्यार"}'::jsonb, '{"ko":{"title":"사랑 인사말 · 사랑해요 이미지 무료","description":"사랑하는 사람에게 보내는 무료 사랑 인사카드와 보고 싶어요 이미지."},"en":{"title":"Love Greeting Cards — Free I Love You Images","description":"Free love and miss-you cards to send to someone special."},"ja":{"title":"愛を伝えるカード・大好きのメッセージ","description":"「愛してる」「会いたい」を伝える無料のラブカード。"},"zh":{"title":"爱的问候卡 · 我爱你图片","description":"免费的爱情卡片，向心爱的人说“我爱你”。"},"es":{"title":"Tarjetas de amor — imágenes de te quiero gratis","description":"Tarjetas de amor gratis para decir te quiero."},"vi":{"title":"Thiệp tình yêu · Ảnh yêu thương miễn phí","description":"Thiệp tình yêu miễn phí để gửi lời yêu thương."},"pt":{"title":"Cartões de amor — imagens de eu te amo","description":"Cartões de amor grátis para dizer eu te amo."},"id":{"title":"Kartu cinta — gambar aku sayang kamu","description":"Kartu cinta gratis untuk mengungkapkan rasa sayang."},"fr":{"title":"Cartes d’amour — images je t’aime","description":"Cartes d’amour gratuites pour dire je t’aime."},"th":{"title":"การ์ดความรัก · รูปบอกรัก","description":"การ์ดความรักฟรีสำหรับบอกรักคนสำคัญ"},"hi":{"title":"प्यार के कार्ड — मुफ़्त आई लव यू इमेज","description":"किसी ख़ास को भेजने के लिए मुफ़्त प्यार और याद के कार्ड।"}}'::jsonb)
  on conflict (id) do update set icon = excluded.icon, sort_order = excluded.sort_order, names = excluded.names, seo = excluded.seo;
insert into public.categories (id, icon, sort_order, names, seo) values ('friendship', '🤝', 8, '{"ko":"우정","en":"Friendship","ja":"友情","zh":"友谊","es":"Amistad","vi":"Tình bạn","pt":"Amizade","id":"Persahabatan","fr":"Amitié","th":"มิตรภาพ","hi":"दोस्ती"}'::jsonb, '{"ko":{"title":"우정 인사말 · 친구에게 보내는 인사카드","description":"친구에게 보내는 무료 우정 인사카드와 고마워 친구 이미지."},"en":{"title":"Friendship Cards — Free Messages for Friends","description":"Free friendship greeting cards to thank and cheer your friends."},"ja":{"title":"友だちへのカード・友情のメッセージ","description":"大切な友だちに送る、無料の友情カード。"},"zh":{"title":"友谊卡 · 给朋友的问候","description":"免费的友谊卡片，送给你最好的朋友。"},"es":{"title":"Tarjetas de amistad — mensajes para amigos","description":"Tarjetas gratis para tus amigos de siempre."},"vi":{"title":"Thiệp tình bạn · Lời nhắn cho bạn bè","description":"Thiệp tình bạn miễn phí gửi đến những người bạn thân."},"pt":{"title":"Cartões de amizade — mensagens para amigos","description":"Cartões grátis para seus amigos de sempre."},"id":{"title":"Kartu persahabatan — ucapan untuk sahabat","description":"Kartu gratis untuk sahabat-sahabatmu."},"fr":{"title":"Cartes d’amitié — messages pour les amis","description":"Cartes gratuites pour vos amis de toujours."},"th":{"title":"การ์ดมิตรภาพ · ข้อความถึงเพื่อน","description":"การ์ดฟรีสำหรับเพื่อนรัก"},"hi":{"title":"दोस्ती के कार्ड — दोस्तों के लिए मुफ़्त संदेश","description":"दोस्तों को धन्यवाद कहने और हौसला देने के लिए मुफ़्त दोस्ती कार्ड।"}}'::jsonb)
  on conflict (id) do update set icon = excluded.icon, sort_order = excluded.sort_order, names = excluded.names, seo = excluded.seo;
insert into public.categories (id, icon, sort_order, names, seo) values ('cheer', '📣', 9, '{"ko":"응원","en":"Cheer Up","ja":"応援","zh":"加油","es":"Ánimo","vi":"Cổ vũ","pt":"Força","id":"Semangat","fr":"Encouragements","th":"กำลังใจ","hi":"हौसला"}'::jsonb, '{"ko":{"title":"응원 메시지 · 힘내세요 이미지 무료","description":"힘내세요! 응원과 격려를 전하는 무료 인사카드."},"en":{"title":"Cheer Up Cards — Free Encouragement Messages","description":"Free you-can-do-it and encouragement cards."},"ja":{"title":"応援メッセージ・がんばれカード","description":"「がんばって」を伝える無料の応援カード。"},"zh":{"title":"加油卡 · 鼓励的话","description":"免费的加油鼓励卡，为你在乎的人打气。"},"es":{"title":"Tarjetas de ánimo — mensajes de aliento","description":"Tarjetas gratis para animar y dar fuerzas."},"vi":{"title":"Thiệp cổ vũ · Lời động viên","description":"Thiệp cổ vũ, động viên miễn phí."},"pt":{"title":"Cartões de incentivo — mensagens de ânimo","description":"Cartões grátis para dar força e ânimo."},"id":{"title":"Kartu penyemangat — kata-kata semangat","description":"Kartu gratis untuk menyemangati orang tersayang."},"fr":{"title":"Cartes d’encouragement — messages de soutien","description":"Cartes gratuites pour encourager et soutenir."},"th":{"title":"การ์ดให้กำลังใจ · คำให้กำลังใจ","description":"การ์ดฟรีสำหรับให้กำลังใจคนที่คุณห่วงใย"},"hi":{"title":"हौसला बढ़ाने वाले कार्ड — मुफ़्त प्रेरक संदेश","description":"\"आप कर सकते हैं\" और हौसला बढ़ाने वाले मुफ़्त कार्ड।"}}'::jsonb)
  on conflict (id) do update set icon = excluded.icon, sort_order = excluded.sort_order, names = excluded.names, seo = excluded.seo;
insert into public.categories (id, icon, sort_order, names, seo) values ('comfort', '🤗', 10, '{"ko":"위로","en":"Comfort","ja":"なぐさめ","zh":"安慰","es":"Consuelo","vi":"An ủi","pt":"Conforto","id":"Penghiburan","fr":"Réconfort","th":"ปลอบใจ","hi":"सांत्वना"}'::jsonb, '{"ko":{"title":"위로의 말 · 위로 인사카드","description":"힘든 분께 따뜻한 위로를 전하는 무료 인사카드."},"en":{"title":"Comfort & Sympathy Cards — Free Messages","description":"Free thinking-of-you and comfort cards for hard days."},"ja":{"title":"なぐさめ・お悔やみのカード","description":"つらいときに寄り添う、無料のなぐさめカード。"},"zh":{"title":"安慰卡 · 慰问的话","description":"免费的安慰与慰问卡片，在难过时陪伴对方。"},"es":{"title":"Tarjetas de consuelo y condolencias","description":"Tarjetas gratis de consuelo y apoyo en momentos difíciles."},"vi":{"title":"Thiệp an ủi, chia buồn","description":"Thiệp an ủi, chia buồn miễn phí."},"pt":{"title":"Cartões de conforto e condolências","description":"Cartões grátis de conforto e apoio nos momentos difíceis."},"id":{"title":"Kartu penghiburan dan belasungkawa","description":"Kartu gratis untuk menghibur di saat sulit."},"fr":{"title":"Cartes de réconfort et de condoléances","description":"Cartes gratuites de réconfort dans les moments difficiles."},"th":{"title":"การ์ดปลอบใจและแสดงความเสียใจ","description":"การ์ดฟรีสำหรับปลอบใจในช่วงเวลาที่ยากลำบาก"},"hi":{"title":"सांत्वना और संवेदना कार्ड — मुफ़्त संदेश","description":"मुश्किल दिनों के लिए मुफ़्त सांत्वना और \"आपको याद कर रहे हैं\" कार्ड।"}}'::jsonb)
  on conflict (id) do update set icon = excluded.icon, sort_order = excluded.sort_order, names = excluded.names, seo = excluded.seo;
insert into public.categories (id, icon, sort_order, names, seo) values ('birthday', '🎂', 11, '{"ko":"생일","en":"Birthday","ja":"誕生日","zh":"生日","es":"Cumpleaños","vi":"Sinh nhật","pt":"Aniversário","id":"Ulang tahun","fr":"Anniversaire","th":"วันเกิด","hi":"जन्मदिन"}'::jsonb, '{"ko":{"title":"생일 축하 이미지 · 축하 인사카드","description":"무료 생일 축하 이미지와 축하 인사말을 바로 보내 보세요."},"en":{"title":"Birthday Greeting Cards — Free Happy Birthday Images","description":"Free birthday greeting cards and congratulation messages."},"ja":{"title":"誕生日カード・ハッピーバースデー画像（無料）","description":"無料の誕生日カードとお祝いメッセージ。すぐに送れます。"},"zh":{"title":"生日贺卡 · 生日快乐图片","description":"免费的生日贺卡和生日快乐图片，马上就能发送。"},"es":{"title":"Tarjetas de cumpleaños — imágenes de feliz cumpleaños","description":"Tarjetas e imágenes de feliz cumpleaños gratis."},"vi":{"title":"Thiệp sinh nhật · Ảnh chúc mừng sinh nhật","description":"Thiệp và ảnh chúc mừng sinh nhật miễn phí."},"pt":{"title":"Cartões de aniversário — imagens de parabéns","description":"Cartões e imagens de feliz aniversário grátis."},"id":{"title":"Kartu ulang tahun — gambar selamat ulang tahun","description":"Kartu dan gambar ucapan selamat ulang tahun gratis."},"fr":{"title":"Cartes d’anniversaire — images joyeux anniversaire","description":"Cartes et images de joyeux anniversaire gratuites."},"th":{"title":"การ์ดวันเกิด · รูปสุขสันต์วันเกิด","description":"การ์ดและรูปสุขสันต์วันเกิดฟรี"},"hi":{"title":"जन्मदिन कार्ड — मुफ़्त हैप्पी बर्थडे इमेज","description":"मुफ़्त जन्मदिन शुभकामना कार्ड और बधाई संदेश।"}}'::jsonb)
  on conflict (id) do update set icon = excluded.icon, sort_order = excluded.sort_order, names = excluded.names, seo = excluded.seo;
insert into public.categories (id, icon, sort_order, names, seo) values ('celebrate', '🎊', 12, '{"ko":"축하","en":"Celebrate","ja":"お祝い","zh":"祝贺","es":"Felicidades","vi":"Chúc mừng","pt":"Parabéns","id":"Selamat","fr":"Félicitations","th":"แสดงความยินดี","hi":"बधाई"}'::jsonb, '{"ko":{"title":"축하 인사말 · 결혼·합격 축하 이미지","description":"결혼, 합격, 결혼기념일 등 축하 인사를 무료로 보내세요."},"en":{"title":"Congratulations Cards — Free Celebration Images","description":"Free congratulation cards for weddings, anniversaries and achievements."},"ja":{"title":"お祝いカード・おめでとうメッセージ","description":"合格・結婚・卒業など、無料のお祝いカード。"},"zh":{"title":"祝贺卡 · 恭喜图片","description":"免费的祝贺卡片：升学、结婚、毕业、开业等。"},"es":{"title":"Tarjetas de felicitación gratis","description":"Tarjetas gratis para bodas, graduaciones, ascensos y más."},"vi":{"title":"Thiệp chúc mừng miễn phí","description":"Thiệp chúc mừng: cưới hỏi, tốt nghiệp, thăng chức, khai trương."},"pt":{"title":"Cartões de parabéns grátis","description":"Cartões grátis para casamento, formatura, promoção e mais."},"id":{"title":"Kartu ucapan selamat gratis","description":"Kartu gratis untuk pernikahan, wisuda, promosi, dan lainnya."},"fr":{"title":"Cartes de félicitations gratuites","description":"Cartes gratuites pour mariage, diplôme, promotion et plus."},"th":{"title":"การ์ดแสดงความยินดีฟรี","description":"การ์ดฟรีสำหรับงานแต่ง เรียนจบ เลื่อนตำแหน่ง และอื่นๆ"},"hi":{"title":"बधाई कार्ड — मुफ़्त उत्सव इमेज","description":"शादी, सालगिरह और उपलब्धियों के लिए मुफ़्त बधाई कार्ड।"}}'::jsonb)
  on conflict (id) do update set icon = excluded.icon, sort_order = excluded.sort_order, names = excluded.names, seo = excluded.seo;
insert into public.categories (id, icon, sort_order, names, seo) values ('evening', '🌙', 13, '{"ko":"저녁 인사","en":"Good Evening","ja":"こんばんは","zh":"晚上好","es":"Buenas tardes","vi":"Chào buổi tối","pt":"Boa noite (fim de dia)","id":"Selamat malam","fr":"Bonsoir","th":"สวัสดีตอนเย็น","hi":"शुभ संध्या"}'::jsonb, '{"ko":{"title":"저녁 인사 · 좋은 밤 인사 이미지","description":"하루를 마무리하는 따뜻한 저녁 인사와 좋은 밤 인사 이미지."},"en":{"title":"Good Night Images — Evening Greeting Cards","description":"Free good evening and good night images to end the day warmly."},"ja":{"title":"こんばんは・夜のあいさつカード","description":"一日の終わりに送る、無料の夜のあいさつカード。"},"zh":{"title":"晚上好图片 · 晚间问候卡","description":"免费的晚上好问候卡，一天结束时送上关怀。"},"es":{"title":"Imágenes de buenas tardes y noches","description":"Tarjetas gratis para saludar al final del día."},"vi":{"title":"Ảnh chào buổi tối · Thiệp buổi tối","description":"Thiệp chào buổi tối miễn phí gửi lời hỏi thăm cuối ngày."},"pt":{"title":"Imagens de boa noite e fim de tarde","description":"Cartões grátis para cumprimentar no fim do dia."},"id":{"title":"Gambar selamat malam · kartu ucapan malam","description":"Kartu gratis untuk menyapa di penghujung hari."},"fr":{"title":"Images bonsoir — cartes du soir","description":"Cartes gratuites pour saluer en fin de journée."},"th":{"title":"รูปสวัสดีตอนเย็น · การ์ดยามค่ำ","description":"การ์ดฟรีสำหรับทักทายตอนเย็น"},"hi":{"title":"शुभ संध्या इमेज — शाम के शुभकामना कार्ड","description":"दिन को प्यार से ख़त्म करने के लिए मुफ़्त शुभ संध्या और शुभ रात्रि इमेज।"}}'::jsonb)
  on conflict (id) do update set icon = excluded.icon, sort_order = excluded.sort_order, names = excluded.names, seo = excluded.seo;
insert into public.categories (id, icon, sort_order, names, seo) values ('good-night', '🌃', 14, '{"ko":"좋은 밤","en":"Good Night","ja":"おやすみ","zh":"晚安","es":"Buenas noches","vi":"Chúc ngủ ngon","pt":"Boa noite","id":"Selamat tidur","fr":"Bonne nuit","th":"ราตรีสวัสดิ์","hi":"शुभ रात्रि"}'::jsonb, '{"ko":{"title":"좋은 밤 인사 · 잘 자요 이미지 무료","description":"편안한 밤을 기원하는 무료 좋은 밤 인사 이미지와 잘 자요 인사말."},"en":{"title":"Good Night Images — Free Sweet Dreams Cards","description":"Free good night images and sweet dreams wishes."},"ja":{"title":"おやすみ画像・おやすみカード（無料）","description":"無料のおやすみ画像とメッセージ。いい夢を届けましょう。"},"zh":{"title":"晚安图片 · 晚安卡片","description":"免费的晚安图片和祝福，送上甜美的梦。"},"es":{"title":"Imágenes de buenas noches — dulces sueños","description":"Imágenes y tarjetas de buenas noches gratis."},"vi":{"title":"Ảnh chúc ngủ ngon miễn phí","description":"Ảnh và thiệp chúc ngủ ngon, mơ đẹp miễn phí."},"pt":{"title":"Imagens de boa noite — bons sonhos","description":"Imagens e cartões de boa noite grátis."},"id":{"title":"Gambar selamat tidur gratis","description":"Gambar dan kartu ucapan selamat tidur gratis."},"fr":{"title":"Images bonne nuit — doux rêves","description":"Images et cartes bonne nuit gratuites."},"th":{"title":"รูปราตรีสวัสดิ์ฟรี","description":"รูปและการ์ดราตรีสวัสดิ์ฝันดีฟรี"},"hi":{"title":"शुभ रात्रि इमेज — मुफ़्त स्वीट ड्रीम्स कार्ड","description":"मुफ़्त शुभ रात्रि इमेज और मीठे सपनों की शुभकामनाएँ।"}}'::jsonb)
  on conflict (id) do update set icon = excluded.icon, sort_order = excluded.sort_order, names = excluded.names, seo = excluded.seo;
insert into public.categories (id, icon, sort_order, names, seo) values ('weekday', '📅', 15, '{"ko":"요일별 인사","en":"Days of the Week","ja":"曜日のあいさつ","zh":"每周问候","es":"Días de la semana","vi":"Lời chào theo thứ","pt":"Dias da semana","id":"Hari dalam seminggu","fr":"Jours de la semaine","th":"ทักทายตามวัน","hi":"हफ़्ते के दिन"}'::jsonb, '{"ko":{"title":"요일별 인사말 · 월요일 아침 인사","description":"월요일부터 일요일까지 요일별 아침 인사말과 주말 인사 이미지."},"en":{"title":"Daily Greetings for Every Day of the Week","description":"Happy Monday to Happy Sunday — daily wishes for each day of the week."},"ja":{"title":"曜日ごとのあいさつカード","description":"月曜日から日曜日まで、曜日ごとの無料あいさつカード。"},"zh":{"title":"每周七天问候卡","description":"从周一到周日，每天都有免费的问候卡。"},"es":{"title":"Saludos para cada día de la semana","description":"Tarjetas gratis de lunes a domingo."},"vi":{"title":"Lời chào cho mỗi ngày trong tuần","description":"Thiệp chào từ thứ Hai đến Chủ Nhật miễn phí."},"pt":{"title":"Mensagens para cada dia da semana","description":"Cartões grátis de segunda a domingo."},"id":{"title":"Ucapan untuk setiap hari dalam seminggu","description":"Kartu gratis dari Senin sampai Minggu."},"fr":{"title":"Messages pour chaque jour de la semaine","description":"Cartes gratuites du lundi au dimanche."},"th":{"title":"คำทักทายสำหรับทุกวันในสัปดาห์","description":"การ์ดฟรีตั้งแต่วันจันทร์ถึงวันอาทิตย์"},"hi":{"title":"हफ़्ते के हर दिन की शुभकामनाएँ","description":"शुभ सोमवार से शुभ रविवार तक — हफ़्ते के हर दिन के लिए शुभकामनाएँ।"}}'::jsonb)
  on conflict (id) do update set icon = excluded.icon, sort_order = excluded.sort_order, names = excluded.names, seo = excluded.seo;
insert into public.categories (id, icon, sort_order, names, seo) values ('seasons', '🍂', 16, '{"ko":"계절별 인사","en":"Seasonal Greetings","ja":"季節のあいさつ","zh":"四季问候","es":"Estaciones","vi":"Bốn mùa","pt":"Estações","id":"Musim","fr":"Saisons","th":"ฤดูกาล","hi":"मौसम की शुभकामनाएँ"}'::jsonb, '{"ko":{"title":"계절 인사말 · 봄 여름 가을 겨울 인사","description":"봄, 여름, 가을, 겨울 계절 인사말과 이미지를 무료로 보내세요."},"en":{"title":"Seasonal Greeting Cards — Spring to Winter","description":"Free seasonal greetings for spring, summer, autumn and winter."},"ja":{"title":"季節のあいさつカード（春夏秋冬）","description":"春・夏・秋・冬の季節のあいさつカード。"},"zh":{"title":"四季问候卡 · 春夏秋冬","description":"免费的春夏秋冬季节问候卡。"},"es":{"title":"Tarjetas de temporada — de primavera a invierno","description":"Tarjetas gratis para cada estación del año."},"vi":{"title":"Thiệp chào bốn mùa xuân hạ thu đông","description":"Thiệp chào theo mùa miễn phí."},"pt":{"title":"Cartões das estações — da primavera ao inverno","description":"Cartões grátis para cada estação do ano."},"id":{"title":"Kartu musim — dari musim semi hingga dingin","description":"Kartu gratis untuk setiap musim."},"fr":{"title":"Cartes de saison — du printemps à l’hiver","description":"Cartes gratuites pour chaque saison."},"th":{"title":"การ์ดตามฤดูกาล · ใบไม้ผลิถึงหน้าหนาว","description":"การ์ดฟรีสำหรับทุกฤดูกาล"},"hi":{"title":"मौसम के शुभकामना कार्ड — वसंत से सर्दी तक","description":"वसंत, गर्मी, पतझड़ और सर्दी के लिए मुफ़्त मौसम की शुभकामनाएँ।"}}'::jsonb)
  on conflict (id) do update set icon = excluded.icon, sort_order = excluded.sort_order, names = excluded.names, seo = excluded.seo;
insert into public.categories (id, icon, sort_order, names, seo) values ('season', '🎉', 17, '{"ko":"명절·기념일","en":"Holidays","ja":"年末年始・行事","zh":"节日","es":"Fiestas","vi":"Lễ tết","pt":"Festas","id":"Hari raya","fr":"Fêtes","th":"เทศกาล","hi":"त्योहार"}'::jsonb, '{"ko":{"title":"명절 인사 · 새해 · 크리스마스 인사카드","description":"새해, 크리스마스, 명절에 보내는 무료 인사카드."},"en":{"title":"Holiday Greeting Cards — New Year & Christmas","description":"Free New Year, Christmas and holiday greeting cards."},"ja":{"title":"年賀状・クリスマスカード（無料）","description":"新年・クリスマス・休日のあいさつカード。"},"zh":{"title":"节日贺卡 · 新年与圣诞","description":"免费的新年、圣诞和节日问候卡。"},"es":{"title":"Tarjetas de fiestas — Año Nuevo y Navidad","description":"Tarjetas gratis de Año Nuevo, Navidad y fiestas."},"vi":{"title":"Thiệp năm mới, Giáng sinh, ngày lễ","description":"Thiệp chúc mừng năm mới, Giáng sinh và ngày lễ miễn phí."},"pt":{"title":"Cartões de festas — Ano Novo e Natal","description":"Cartões grátis de Ano Novo, Natal e feriados."},"id":{"title":"Kartu hari raya — Tahun Baru & Natal","description":"Kartu gratis untuk Tahun Baru, Natal, dan hari raya."},"fr":{"title":"Cartes de fêtes — Nouvel An et Noël","description":"Cartes gratuites pour le Nouvel An, Noël et les fêtes."},"th":{"title":"การ์ดเทศกาล · ปีใหม่และคริสต์มาส","description":"การ์ดฟรีสำหรับปีใหม่ คริสต์มาส และวันหยุด"},"hi":{"title":"त्योहार के कार्ड — नया साल और क्रिसमस","description":"नए साल, क्रिसमस और त्योहारों के मुफ़्त शुभकामना कार्ड।"}}'::jsonb)
  on conflict (id) do update set icon = excluded.icon, sort_order = excluded.sort_order, names = excluded.names, seo = excluded.seo;
insert into public.categories (id, icon, sort_order, names, seo) values ('get-well', '💐', 18, '{"ko":"쾌유 기원","en":"Get Well","ja":"お見舞い","zh":"早日康复","es":"Que te mejores","vi":"Mau khỏe","pt":"Melhoras","id":"Lekas sembuh","fr":"Bon rétablissement","th":"หายป่วยไวๆ","hi":"जल्द स्वस्थ हों"}'::jsonb, '{"ko":{"title":"쾌유 기원 카드 · 빠른 회복 인사말","description":"아픈 가족·친구에게 보내는 무료 쾌유 기원 카드와 위로 인사말."},"en":{"title":"Get Well Soon Cards — Free Recovery Wishes","description":"Free get well soon cards and messages for family and friends."},"ja":{"title":"お見舞いカード・早く良くなってねのメッセージ","description":"病気やけがの家族・友だちに送る、無料のお見舞いカード。"},"zh":{"title":"早日康复卡 · 慰问祝福","description":"送给生病的家人朋友的免费早日康复祝福卡。"},"es":{"title":"Tarjetas de pronta recuperación gratis","description":"Tarjetas gratis para desear que alguien se mejore pronto."},"vi":{"title":"Thiệp chúc mau khỏe, sớm bình phục","description":"Thiệp chúc mau khỏe miễn phí gửi người thân, bạn bè."},"pt":{"title":"Cartões de melhoras — pronta recuperação","description":"Cartões grátis para desejar melhoras a família e amigos."},"id":{"title":"Kartu ucapan lekas sembuh gratis","description":"Kartu gratis untuk mendoakan kesembuhan keluarga dan teman."},"fr":{"title":"Cartes de prompt rétablissement gratuites","description":"Cartes gratuites pour souhaiter un bon rétablissement."},"th":{"title":"การ์ดขอให้หายป่วยไวๆ","description":"การ์ดฟรีสำหรับอวยพรให้ครอบครัวและเพื่อนหายป่วยเร็วๆ"},"hi":{"title":"जल्दी ठीक हो जाइए कार्ड — मुफ़्त स्वास्थ्य कामना","description":"परिवार और दोस्तों के लिए मुफ़्त \"जल्दी ठीक हो जाइए\" कार्ड और संदेश।"}}'::jsonb)
  on conflict (id) do update set icon = excluded.icon, sort_order = excluded.sort_order, names = excluded.names, seo = excluded.seo;
insert into public.categories (id, icon, sort_order, names, seo) values ('family', '💌', 19, '{"ko":"가족·부모님","en":"Family","ja":"家族へ","zh":"家人","es":"Familia","vi":"Gia đình","pt":"Família","id":"Keluarga","fr":"Famille","th":"ครอบครัว","hi":"परिवार"}'::jsonb, '{"ko":{"title":"부모님·가족 인사카드 · 어버이날 카드","description":"엄마·아빠·할머니·할아버지·우리 아이에게 보내는 무료 가족 인사카드."},"en":{"title":"Family Cards — Free Messages for Mom, Dad & Grandparents","description":"Free greeting cards for mom, dad, grandparents and children."},"ja":{"title":"家族へのカード・母の日・父の日メッセージ","description":"お母さん・お父さん・祖父母・子どもに送る、無料の家族カード。"},"zh":{"title":"给家人的问候卡 · 母亲节父亲节","description":"送给妈妈、爸爸、爷爷奶奶和孩子的免费家庭问候卡。"},"es":{"title":"Tarjetas para la familia — mamá, papá y abuelos","description":"Tarjetas gratis para mamá, papá, abuelos e hijos."},"vi":{"title":"Thiệp gia đình · Gửi bố mẹ, ông bà","description":"Thiệp miễn phí gửi bố mẹ, ông bà và con cái."},"pt":{"title":"Cartões para a família — mãe, pai e avós","description":"Cartões grátis para mãe, pai, avós e filhos."},"id":{"title":"Kartu untuk keluarga — ibu, ayah, kakek nenek","description":"Kartu gratis untuk ibu, ayah, kakek nenek, dan anak."},"fr":{"title":"Cartes pour la famille — maman, papa, grands-parents","description":"Cartes gratuites pour maman, papa, les grands-parents et les enfants."},"th":{"title":"การ์ดถึงครอบครัว · พ่อ แม่ ปู่ย่าตายาย","description":"การ์ดฟรีสำหรับพ่อ แม่ ปู่ย่าตายาย และลูกๆ"},"hi":{"title":"परिवार के कार्ड — माँ, पापा और दादा-दादी के लिए मुफ़्त संदेश","description":"माँ, पापा, दादा-दादी और बच्चों के लिए मुफ़्त शुभकामना कार्ड।"}}'::jsonb)
  on conflict (id) do update set icon = excluded.icon, sort_order = excluded.sort_order, names = excluded.names, seo = excluded.seo;
insert into public.categories (id, icon, sort_order, names, seo) values ('lunar-new-year', '🧧', 20, '{"ko":"설날","en":"Lunar New Year","ja":"旧正月","zh":"春节","es":"Año Nuevo Lunar","vi":"Tết Nguyên Đán","pt":"Ano Novo Lunar","id":"Imlek","fr":"Nouvel An lunaire","th":"ตรุษจีน","hi":"चंद्र नववर्ष"}'::jsonb, '{"ko":{"title":"설날 인사카드 · 새해 복 많이 받으세요","description":"설날 아침 가족·친지에게 보내는 무료 새해 인사카드와 덕담."},"en":{"title":"Lunar New Year Cards — Free New Year Wishes","description":"Free Lunar New Year cards and wishes for family and friends."},"ja":{"title":"旧正月のあいさつカード（無料）","description":"家族や友だちに送る、無料の旧正月あいさつカード。"},"zh":{"title":"春节贺卡 · 新春祝福","description":"送给家人朋友的免费春节贺卡和新春祝福。"},"es":{"title":"Tarjetas de Año Nuevo Lunar gratis","description":"Tarjetas gratis de Año Nuevo Lunar para familia y amigos."},"vi":{"title":"Thiệp chúc Tết miễn phí","description":"Thiệp và lời chúc Tết miễn phí gửi gia đình, bạn bè."},"pt":{"title":"Cartões de Ano Novo Lunar grátis","description":"Cartões grátis de Ano Novo Lunar para família e amigos."},"id":{"title":"Kartu ucapan Imlek gratis","description":"Kartu dan ucapan Tahun Baru Imlek gratis untuk keluarga dan teman."},"fr":{"title":"Cartes du Nouvel An lunaire gratuites","description":"Cartes gratuites du Nouvel An lunaire pour vos proches."},"th":{"title":"การ์ดอวยพรตรุษจีนฟรี","description":"การ์ดและคำอวยพรตรุษจีนฟรีสำหรับครอบครัวและเพื่อน"},"hi":{"title":"चंद्र नववर्ष कार्ड — मुफ़्त नववर्ष शुभकामनाएँ","description":"परिवार और दोस्तों के लिए मुफ़्त चंद्र नववर्ष कार्ड और शुभकामनाएँ।"}}'::jsonb)
  on conflict (id) do update set icon = excluded.icon, sort_order = excluded.sort_order, names = excluded.names, seo = excluded.seo;
insert into public.categories (id, icon, sort_order, names, seo) values ('chuseok', '🌕', 21, '{"ko":"추석","en":"Chuseok & Harvest Moon","ja":"秋夕・中秋","zh":"中秋","es":"Chuseok y luna de la cosecha","vi":"Trung thu","pt":"Chuseok e lua da colheita","id":"Chuseok & Festival Bulan","fr":"Chuseok et lune des moissons","th":"ชูซอก · ไหว้พระจันทร์","hi":"चुसॉक और पूर्णिमा"}'::jsonb, '{"ko":{"title":"추석 인사카드 · 풍성한 한가위","description":"추석 명절에 보내는 무료 한가위 인사카드와 인사말."},"en":{"title":"Chuseok & Mid-Autumn Cards — Free Harvest Moon Wishes","description":"Free Chuseok and Mid-Autumn festival cards for family and friends."},"ja":{"title":"秋夕・中秋のあいさつカード","description":"満月の季節に送る、無料の秋夕・中秋カード。"},"zh":{"title":"中秋贺卡 · 中秋祝福","description":"免费的中秋节贺卡和祝福语。"},"es":{"title":"Tarjetas de Chuseok y Festival del Medio Otoño","description":"Tarjetas gratis para Chuseok y el Festival del Medio Otoño."},"vi":{"title":"Thiệp chúc Trung thu miễn phí","description":"Thiệp chúc Trung thu, Chuseok miễn phí."},"pt":{"title":"Cartões de Chuseok e Festival do Meio do Outono","description":"Cartões grátis para o Chuseok e o Festival do Meio do Outono."},"id":{"title":"Kartu Chuseok & Festival Pertengahan Musim Gugur","description":"Kartu gratis untuk Chuseok dan Festival Kue Bulan."},"fr":{"title":"Cartes de Chuseok et de la fête de la mi-automne","description":"Cartes gratuites pour Chuseok et la fête de la mi-automne."},"th":{"title":"การ์ดชูซอกและเทศกาลไหว้พระจันทร์","description":"การ์ดฟรีสำหรับวันชูซอกและเทศกาลไหว้พระจันทร์"},"hi":{"title":"चुसॉक और फ़सल उत्सव कार्ड — मुफ़्त पूर्णिमा शुभकामनाएँ","description":"परिवार और दोस्तों के लिए मुफ़्त चुसॉक और फ़सल-पूर्णिमा उत्सव कार्ड।"}}'::jsonb)
  on conflict (id) do update set icon = excluded.icon, sort_order = excluded.sort_order, names = excluded.names, seo = excluded.seo;
insert into public.categories (id, icon, sort_order, names, seo) values ('parents-day', '🌹', 22, '{"ko":"어버이날","en":"Parents'' Day","ja":"父母の日","zh":"父母节","es":"Día de los padres","vi":"Ngày của cha mẹ","pt":"Dia dos pais","id":"Hari orang tua","fr":"Fête des parents","th":"วันพ่อวันแม่","hi":"माता-पिता दिवस"}'::jsonb, '{"ko":{"title":"어버이날 카드 · 부모님 감사 인사","description":"어버이날 부모님께 보내는 무료 감사 카드와 카네이션 인사."},"en":{"title":"Parents'' Day Cards — Mother''s & Father''s Day Messages","description":"Free cards to thank mom and dad on Parents'', Mother''s and Father''s Day."},"ja":{"title":"父母の日・母の日・父の日カード","description":"お父さん・お母さんに感謝を伝える無料カード。"},"zh":{"title":"父母节贺卡 · 母亲节父亲节祝福","description":"送给爸爸妈妈的免费感恩贺卡。"},"es":{"title":"Tarjetas para mamá y papá — Día de la Madre y del Padre","description":"Tarjetas gratis para agradecer a mamá y papá."},"vi":{"title":"Thiệp tri ân cha mẹ · Ngày của Mẹ, Ngày của Cha","description":"Thiệp miễn phí gửi lời cảm ơn đến bố mẹ."},"pt":{"title":"Cartões para mãe e pai — Dia das Mães e dos Pais","description":"Cartões grátis para agradecer à mãe e ao pai."},"id":{"title":"Kartu untuk ayah dan ibu — Hari Ibu & Hari Ayah","description":"Kartu gratis untuk berterima kasih kepada ayah dan ibu."},"fr":{"title":"Cartes pour maman et papa — fête des mères et des pères","description":"Cartes gratuites pour remercier maman et papa."},"th":{"title":"การ์ดขอบคุณพ่อแม่ · วันแม่ วันพ่อ","description":"การ์ดฟรีสำหรับขอบคุณพ่อและแม่"},"hi":{"title":"माता-पिता दिवस कार्ड — मदर्स डे और फ़ादर्स डे संदेश","description":"माता-पिता दिवस, मदर्स डे और फ़ादर्स डे पर माँ-पापा को धन्यवाद कहने के मुफ़्त कार्ड।"}}'::jsonb)
  on conflict (id) do update set icon = excluded.icon, sort_order = excluded.sort_order, names = excluded.names, seo = excluded.seo;
insert into public.categories (id, icon, sort_order, names, seo) values ('teachers-day', '📚', 23, '{"ko":"스승의날","en":"Teachers'' Day","ja":"先生の日","zh":"教师节","es":"Día del Maestro","vi":"Ngày Nhà giáo","pt":"Dia do Professor","id":"Hari Guru","fr":"Journée des enseignants","th":"วันครู","hi":"शिक्षक दिवस"}'::jsonb, '{"ko":{"title":"스승의날 카드 · 선생님 감사 인사","description":"스승의날 선생님께 보내는 무료 감사 카드와 인사말."},"en":{"title":"Teachers'' Day Cards — Free Thank-You Messages for Teachers","description":"Free cards to thank your teachers."},"ja":{"title":"先生への感謝カード","description":"先生に感謝を伝える無料カード。"},"zh":{"title":"教师节贺卡 · 感谢老师","description":"送给老师的免费感恩贺卡。"},"es":{"title":"Tarjetas del Día del Maestro gratis","description":"Tarjetas gratis para agradecer a tus maestros."},"vi":{"title":"Thiệp tri ân thầy cô miễn phí","description":"Thiệp miễn phí gửi lời cảm ơn đến thầy cô."},"pt":{"title":"Cartões do Dia do Professor grátis","description":"Cartões grátis para agradecer aos professores."},"id":{"title":"Kartu Hari Guru gratis","description":"Kartu gratis untuk berterima kasih kepada guru."},"fr":{"title":"Cartes pour remercier un enseignant","description":"Cartes gratuites pour remercier vos professeurs."},"th":{"title":"การ์ดวันครู · ขอบคุณคุณครู","description":"การ์ดฟรีสำหรับขอบคุณคุณครู"},"hi":{"title":"शिक्षक दिवस कार्ड — गुरुजनों के लिए मुफ़्त धन्यवाद संदेश","description":"अपने शिक्षकों को धन्यवाद कहने के लिए मुफ़्त कार्ड।"}}'::jsonb)
  on conflict (id) do update set icon = excluded.icon, sort_order = excluded.sort_order, names = excluded.names, seo = excluded.seo;
insert into public.categories (id, icon, sort_order, names, seo) values ('christmas', '🎄', 24, '{"ko":"크리스마스","en":"Christmas","ja":"クリスマス","zh":"圣诞节","es":"Navidad","vi":"Giáng sinh","pt":"Natal","id":"Natal","fr":"Noël","th":"คริสต์มาส","hi":"क्रिसमस"}'::jsonb, '{"ko":{"title":"크리스마스 카드 · 메리 크리스마스 인사","description":"고급스러운 무료 크리스마스 카드와 성탄 인사말. 가족·친구에게 바로 보내세요."},"en":{"title":"Christmas Cards — Free Merry Christmas Greetings","description":"Elegant free Christmas cards and holiday wishes to share with family and friends."},"ja":{"title":"クリスマスカード・メリークリスマス（無料）","description":"上品な無料クリスマスカードとメッセージ。"},"zh":{"title":"圣诞贺卡 · 圣诞快乐祝福","description":"精美的免费圣诞贺卡和祝福语。"},"es":{"title":"Tarjetas de Navidad — Feliz Navidad gratis","description":"Elegantes tarjetas de Navidad gratis para familia y amigos."},"vi":{"title":"Thiệp Giáng sinh miễn phí","description":"Thiệp Giáng sinh sang trọng, miễn phí gửi người thân."},"pt":{"title":"Cartões de Natal — Feliz Natal grátis","description":"Cartões de Natal elegantes e grátis para família e amigos."},"id":{"title":"Kartu Natal — ucapan Selamat Natal gratis","description":"Kartu Natal elegan dan gratis untuk keluarga dan teman."},"fr":{"title":"Cartes de Noël — Joyeux Noël gratuites","description":"Élégantes cartes de Noël gratuites pour vos proches."},"th":{"title":"การ์ดคริสต์มาส · สุขสันต์วันคริสต์มาส","description":"การ์ดคริสต์มาสสวยหรูฟรีสำหรับครอบครัวและเพื่อน"},"hi":{"title":"क्रिसमस कार्ड — मुफ़्त मेरी क्रिसमस शुभकामनाएँ","description":"परिवार और दोस्तों के साथ शेयर करने के लिए सुंदर मुफ़्त क्रिसमस कार्ड और शुभकामनाएँ।"}}'::jsonb)
  on conflict (id) do update set icon = excluded.icon, sort_order = excluded.sort_order, names = excluded.names, seo = excluded.seo;
insert into public.categories (id, icon, sort_order, names, seo) values ('new-year', '🐑', 25, '{"ko":"새해","en":"New Year","ja":"新年","zh":"新年","es":"Año Nuevo","vi":"Năm mới","pt":"Ano Novo","id":"Tahun Baru","fr":"Nouvel An","th":"ปีใหม่","hi":"नया साल"}'::jsonb, '{"ko":{"title":"2027 새해 카드 · 정미년 붉은 양의 해","description":"2027년 정미년 붉은 양의 해 새해 인사카드와 덕담. 무료로 바로 보내세요."},"en":{"title":"New Year 2027 Cards — Year of the Fire Goat","description":"Free New Year 2027 cards for the Year of the Fire Goat."},"ja":{"title":"2027年 年賀カード・未年（ひつじ年）","description":"2027年 未年の無料年賀カード。"},"zh":{"title":"2027新年贺卡 · 丁未羊年","description":"2027丁未羊年免费新年贺卡与祝福。"},"es":{"title":"Tarjetas de Año Nuevo 2027 — Año de la Cabra de Fuego","description":"Tarjetas gratis de Año Nuevo 2027, Año de la Cabra de Fuego."},"vi":{"title":"Thiệp chúc mừng năm mới 2027 · Năm Đinh Mùi","description":"Thiệp năm mới 2027 Đinh Mùi miễn phí."},"pt":{"title":"Cartões de Ano Novo 2027 — Ano da Cabra de Fogo","description":"Cartões grátis de Ano Novo 2027, Ano da Cabra de Fogo."},"id":{"title":"Kartu Tahun Baru 2027 — Tahun Kambing Api","description":"Kartu Tahun Baru 2027 gratis, Tahun Kambing Api."},"fr":{"title":"Cartes de vœux 2027 — Année de la Chèvre de Feu","description":"Cartes de vœux gratuites 2027, année de la Chèvre de Feu."},"th":{"title":"การ์ดปีใหม่ 2027 · ปีมะแม","description":"การ์ดอวยพรปีใหม่ 2027 ปีมะแมฟรี"},"hi":{"title":"नववर्ष 2027 कार्ड — मुफ़्त नए साल की शुभकामनाएँ","description":"नए साल 2027 के मुफ़्त शुभकामना कार्ड।"}}'::jsonb)
  on conflict (id) do update set icon = excluded.icon, sort_order = excluded.sort_order, names = excluded.names, seo = excluded.seo;
insert into public.categories (id, icon, sort_order, names, seo) values ('valentines', '💝', 26, '{"ko":"발렌타인데이","en":"Valentine''s Day","ja":"バレンタイン","zh":"情人节","es":"San Valentín","vi":"Valentine","pt":"Dia dos Namorados","id":"Hari Valentine","fr":"Saint-Valentin","th":"วาเลนไทน์","hi":"वैलेंटाइन डे"}'::jsonb, '{"ko":{"title":"발렌타인데이 카드 · 사랑 고백 인사","description":"발렌타인데이에 보내는 달콤한 사랑 카드. 무료로 바로 보내세요."},"en":{"title":"Valentine''s Day Cards — Sweet Love Messages","description":"Free Valentine''s Day cards with sweet love messages."},"ja":{"title":"バレンタインカード・愛のメッセージ","description":"バレンタインに贈る無料のメッセージカード。"},"zh":{"title":"情人节贺卡 · 甜蜜告白","description":"情人节免费甜蜜爱情贺卡。"},"es":{"title":"Tarjetas de San Valentín — Mensajes de amor","description":"Tarjetas gratis de San Valentín con mensajes de amor."},"vi":{"title":"Thiệp Valentine · Lời yêu ngọt ngào","description":"Thiệp Valentine miễn phí với lời yêu thương ngọt ngào."},"pt":{"title":"Cartões de Dia dos Namorados — Mensagens de amor","description":"Cartões grátis de Dia dos Namorados com mensagens de amor."},"id":{"title":"Kartu Hari Valentine — Ucapan cinta","description":"Kartu Hari Valentine gratis dengan ucapan cinta yang manis."},"fr":{"title":"Cartes de Saint-Valentin — Messages d’amour","description":"Cartes de Saint-Valentin gratuites avec de doux messages."},"th":{"title":"การ์ดวาเลนไทน์ · ข้อความรักแสนหวาน","description":"การ์ดวาเลนไทน์ฟรีพร้อมข้อความรักแสนหวาน"},"hi":{"title":"वैलेंटाइन डे कार्ड — मीठे प्यार भरे संदेश","description":"मीठे प्यार भरे संदेशों वाले मुफ़्त वैलेंटाइन डे कार्ड।"}}'::jsonb)
  on conflict (id) do update set icon = excluded.icon, sort_order = excluded.sort_order, names = excluded.names, seo = excluded.seo;
insert into public.categories (id, icon, sort_order, names, seo) values ('childrens-day', '🎈', 27, '{"ko":"어린이날","en":"Children''s Day","ja":"こどもの日","zh":"儿童节","es":"Día del Niño","vi":"Ngày Thiếu nhi","pt":"Dia das Crianças","id":"Hari Anak","fr":"Fête des enfants","th":"วันเด็ก","hi":"बाल दिवस"}'::jsonb, '{"ko":{"title":"어린이날 카드 · 아이에게 보내는 축하 인사","description":"어린이날 아이와 손주에게 보내는 축하 카드. 무료로 바로 보내세요."},"en":{"title":"Children''s Day Cards — Wishes for Kids","description":"Free Children''s Day cards for your children and grandchildren."},"ja":{"title":"こどもの日カード・子どもへのお祝い","description":"こどもの日に子どもや孫へ贈る無料カード。"},"zh":{"title":"儿童节贺卡 · 送给孩子的祝福","description":"送给孩子和孙辈的免费儿童节贺卡。"},"es":{"title":"Tarjetas del Día del Niño — Deseos para los niños","description":"Tarjetas gratis del Día del Niño para hijos y nietos."},"vi":{"title":"Thiệp ngày Thiếu nhi · Lời chúc cho bé","description":"Thiệp ngày Thiếu nhi miễn phí gửi con và cháu."},"pt":{"title":"Cartões do Dia das Crianças — Mensagens para os pequenos","description":"Cartões grátis do Dia das Crianças para filhos e netos."},"id":{"title":"Kartu Hari Anak — Ucapan untuk anak","description":"Kartu Hari Anak gratis untuk anak dan cucu."},"fr":{"title":"Cartes de la fête des enfants — Vœux pour les petits","description":"Cartes gratuites pour la fête des enfants, pour enfants et petits-enfants."},"th":{"title":"การ์ดวันเด็ก · คำอวยพรสำหรับเด็ก","description":"การ์ดวันเด็กฟรีสำหรับลูกและหลาน"},"hi":{"title":"बाल दिवस कार्ड — बच्चों के लिए शुभकामनाएँ","description":"अपने बच्चों और नाती-पोतों के लिए मुफ़्त बाल दिवस कार्ड।"}}'::jsonb)
  on conflict (id) do update set icon = excluded.icon, sort_order = excluded.sort_order, names = excluded.names, seo = excluded.seo;
insert into public.categories (id, icon, sort_order, names, seo) values ('wedding', '💍', 28, '{"ko":"청첩장","en":"Wedding Invitation","ja":"結婚式の招待状","zh":"婚礼请柬","es":"Invitación de boda","vi":"Thiệp cưới","pt":"Convite de casamento","id":"Undangan Pernikahan","fr":"Faire-part de mariage","th":"การ์ดเชิญงานแต่ง","hi":"विवाह निमंत्रण"}'::jsonb, '{"ko":{"title":"모바일 청첩장 · 내 사진으로 만드는 무료 결혼식 초대장","description":"사진을 직접 넣어 만드는 무료 모바일 청첩장. 회원가입 없이 바로 보내세요."},"en":{"title":"Wedding Invitations — Free, With Your Own Photo","description":"Make a free wedding invitation with your own photo and send it right away."},"ja":{"title":"結婚式の招待状・自分の写真で無料作成","description":"自分の写真を入れて作る無料の結婚式招待状。すぐに送れます。"},"zh":{"title":"婚礼请柬 · 用自己的照片免费制作","description":"放入自己的照片，免费制作婚礼请柬并立即发送。"},"es":{"title":"Invitaciones de boda — Gratis y con tu foto","description":"Crea gratis una invitación de boda con tu propia foto y envíala al instante."},"vi":{"title":"Thiệp cưới · Tự làm miễn phí với ảnh của bạn","description":"Làm thiệp cưới miễn phí với ảnh của bạn và gửi ngay."},"pt":{"title":"Convites de casamento — Grátis, com a sua foto","description":"Crie grátis um convite de casamento com a sua foto e envie na hora."},"id":{"title":"Undangan Pernikahan — Gratis dengan foto sendiri","description":"Buat undangan pernikahan gratis dengan foto sendiri dan kirim langsung."},"fr":{"title":"Faire-part de mariage — Gratuit, avec votre photo","description":"Créez gratuitement un faire-part de mariage avec votre photo et envoyez-le aussitôt."},"th":{"title":"การ์ดเชิญงานแต่ง · ทำฟรีด้วยรูปของคุณ","description":"ทำการ์ดเชิญงานแต่งฟรีด้วยรูปของคุณเองและส่งได้ทันที"},"hi":{"title":"विवाह निमंत्रण पत्र — मुफ़्त, अपनी फ़ोटो के साथ","description":"अपनी फ़ोटो के साथ मुफ़्त विवाह निमंत्रण बनाएँ और तुरंत भेजें।"}}'::jsonb)
  on conflict (id) do update set icon = excluded.icon, sort_order = excluded.sort_order, names = excluded.names, seo = excluded.seo;
insert into public.categories (id, icon, sort_order, names, seo) values ('first-birthday', '🎂', 29, '{"ko":"돌잔치 초대장","en":"First Birthday Invitation","ja":"1歳の誕生日の招待状","zh":"周岁宴请柬","es":"Invitación de primer cumpleaños","vi":"Thiệp mời thôi nôi","pt":"Convite de primeiro aniversário","id":"Undangan Ulang Tahun Pertama","fr":"Invitation premier anniversaire","th":"การ์ดเชิญวันเกิดครบ 1 ขวบ","hi":"पहले जन्मदिन का निमंत्रण"}'::jsonb, '{"ko":{"title":"돌잔치 초대장 · 아기 사진으로 만드는 무료 초대장","description":"아기 사진을 직접 넣어 만드는 무료 돌잔치 초대장. 회원가입 없이 바로 보내세요."},"en":{"title":"First Birthday Invitations — Free, With Baby''s Photo","description":"Make a free first birthday invitation with your baby''s photo and send it right away."},"ja":{"title":"1歳の誕生日の招待状・赤ちゃんの写真で無料作成","description":"赤ちゃんの写真を入れて作る無料の招待状。すぐに送れます。"},"zh":{"title":"周岁宴请柬 · 用宝宝照片免费制作","description":"放入宝宝的照片，免费制作周岁宴请柬并立即发送。"},"es":{"title":"Invitaciones de primer cumpleaños — Gratis con la foto del bebé","description":"Crea gratis una invitación con la foto de tu bebé y envíala al instante."},"vi":{"title":"Thiệp mời thôi nôi · Miễn phí với ảnh của bé","description":"Làm thiệp mời thôi nôi miễn phí với ảnh của bé và gửi ngay."},"pt":{"title":"Convites de primeiro aniversário — Grátis com a foto do bebê","description":"Crie grátis um convite com a foto do seu bebê e envie na hora."},"id":{"title":"Undangan Ulang Tahun Pertama — Gratis dengan foto bayi","description":"Buat undangan gratis dengan foto bayi Anda dan kirim langsung."},"fr":{"title":"Invitations premier anniversaire — Gratuites avec la photo de bébé","description":"Créez gratuitement une invitation avec la photo de bébé et envoyez-la aussitôt."},"th":{"title":"การ์ดเชิญวันเกิดครบ 1 ขวบ · ทำฟรีด้วยรูปลูก","description":"ทำการ์ดเชิญฟรีด้วยรูปลูกของคุณและส่งได้ทันที"},"hi":{"title":"पहले जन्मदिन का निमंत्रण — मुफ़्त, शिशु की फ़ोटो के साथ","description":"शिशु की फ़ोटो के साथ पहले जन्मदिन का मुफ़्त निमंत्रण बनाएँ और तुरंत भेजें।"}}'::jsonb)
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
insert into public.card_assets (card_id, kind, language, storage_path, width, height, format, license_status, license_source, license_note)
  values ('evening-005', 'background', null, '/cards/theme-evening2-sunsetcottage.webp', 1080, 1080, 'webp', 'final', 'Canva AI image generation (Magic Media), generated in the HelloCard365 owner''s Canva account', 'Generated 2026-12-04 via Canva; commercial use per Canva Content License / AI terms')
  on conflict (card_id, kind, language) do nothing;
commit;
