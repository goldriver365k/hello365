/** About / How-it-works pages for ja, zh, es, vi. Legal documents fall back to English (see InfoPage). */
type Doc = { title: string; description: string; sections: [string, string[]][]; draft?: boolean };
type Extra = 'ja' | 'zh' | 'es' | 'vi' | 'pt' | 'id' | 'fr' | 'th' | 'hi' | 'tw';

export const LEGAL_FALLBACK_NOTE: Record<Extra, string> = {
  ja: '※ この文書は現在英語版のみです。日本語版は準備中です。',
  zh: '※ 本文件目前仅提供英文版，中文版正在准备中。',
  tw: '※ 本檔案目前僅提供英文版，中文版正在準備中。',
  es: '※ Por ahora este documento solo está disponible en inglés. La versión en español está en preparación.',
  vi: '※ Hiện tài liệu này chỉ có bản tiếng Anh. Bản tiếng Việt đang được chuẩn bị.',
  pt: '※ Por enquanto este documento está disponível só em inglês. A versão em português está sendo preparada.',
  id: '※ Saat ini dokumen ini hanya tersedia dalam bahasa Inggris. Versi bahasa Indonesia sedang disiapkan.',
  fr: '※ Ce document n’est pour l’instant disponible qu’en anglais. La version française est en préparation.',
  th: '※ ขณะนี้เอกสารนี้มีเฉพาะภาษาอังกฤษ ฉบับภาษาไทยกำลังจัดทำ',
  hi: '※ यह दस्तावेज़ अभी सिर्फ़ अंग्रेज़ी में उपलब्ध है। हिन्दी संस्करण तैयार किया जा रहा है।',
};

export const DRAFT_NOTE_EXTRA: Record<Extra, string> = {
  ja: '※ この文書はサービス開始前の草案です。自動配信機能の運用前に法的確認を経て確定します。',
  zh: '※ 本文件为上线前草案，将在自动发送功能上线前经法律审核后确定。',
  tw: '※ 本檔案為上線前草案，將在自動傳送功能上線前經法律稽核後確定。',
  es: '※ Este es un borrador previo al lanzamiento. Se finalizará tras una revisión legal antes de activar los envíos automáticos.',
  vi: '※ Đây là bản nháp trước khi ra mắt. Sẽ được hoàn thiện sau khi rà soát pháp lý trước khi mở tính năng gửi tự động.',
  pt: '※ Este é um rascunho anterior ao lançamento. Será finalizado após revisão jurídica, antes de liberar os envios automáticos.',
  id: '※ Ini adalah draf sebelum peluncuran. Akan difinalkan setelah tinjauan hukum sebelum pengiriman otomatis dibuka.',
  fr: '※ Ceci est une version provisoire avant le lancement. Elle sera finalisée après relecture juridique, avant l’ouverture des envois automatiques.',
  th: '※ นี่คือฉบับร่างก่อนเปิดให้บริการ จะสรุปหลังการตรวจสอบทางกฎหมายก่อนเปิดการส่งอัตโนมัติ',
  hi: '※ यह सेवा शुरू होने से पहले का प्रारूप है। अपने-आप भेजने की सुविधा शुरू होने से पहले क़ानूनी समीक्षा के बाद इसे अंतिम रूप दिया जाएगा।',
};

export const DOCS_EXTRA: Record<'about' | 'guide', Partial<Record<Extra, Doc>>> = {
  about: {
    hi: { title: 'HelloCard365 के बारे में', description: 'HelloCard365 परिवार और दोस्तों को हर दिन प्यार भरी शुभकामनाएँ भेजने की वैश्विक, मुफ़्त कार्ड सेवा है।', sections: [
      ['HelloCard365 क्या है?', ['हर दिन एक छोटी सी शुभकामना, बढ़ती खुशियाँ। HelloCard365 पर कोई भी सुंदर शुभकामना कार्ड चुनकर WhatsApp, Facebook, Telegram, SMS आदि से भेज सकता है।', 'बड़े अक्षर और सरल स्क्रीन की वजह से बुज़ुर्गों समेत सभी के लिए इस्तेमाल करना आसान है।']],
      ['सबके लिए मुफ़्त', ['HelloCard365 की सभी सेवाएँ मुफ़्त हैं। साइन अप करते समय कभी भुगतान की जानकारी नहीं माँगी जाती।', 'साइट विज्ञापनों से चलती है। विज्ञापन कभी कार्ड की इमेज में नहीं डाले जाते और शेयर या सेव करने में रुकावट नहीं बनते।']],
      ['बिना साइन-अप', ['आज का कार्ड, सभी कार्ड, संदेश बदलना, इमेज सेव करना, WhatsApp, Facebook, ईमेल आदि से शेयर करना, और इसी डिवाइस पर पसंदीदा।']],
      ['मुफ़्त अकाउंट', ['अपने चुने समय पर रोज़ शुभकामना पाना, सहमति देने वालों को रोज़ शुभकामना भेजना, पाने वालों और ख़ास तारीख़ों का प्रबंधन, भेजने का इतिहास और अकाउंट में पसंदीदा।', 'अपने-आप भेजना हर माध्यम के लिए आधिकारिक जुड़ाव तैयार होने पर एक-एक करके शुरू होगा।']],
    ] },
    ja: { title: 'HelloCard365 について', description: 'HelloCard365 は、家族や友だちに毎日温かいあいさつを届ける、世界向けのあいさつカードサービスです。', sections: [
      ['HelloCard365 とは', ['毎日届ける小さなあいさつ、大きくなる幸せ。HelloCard365 では、誰でも美しいあいさつカードを選んで、WhatsApp・Facebook・Telegram・メールなどで送れます。', '大きな文字とシンプルな画面で、ご年配の方にも使いやすく作りました。']],
      ['すべて無料', ['HelloCard365 のサービスはすべて無料です。登録しても料金や支払い情報は求めません。', 'サイトの広告収入で運営しています。広告はカード画像に入れず、共有や保存を妨げません。']],
      ['登録なしで使える機能', ['今日のカード、すべてのカード、文字の編集、画像の保存、各種アプリでの共有、お気に入り（この端末に保存）。']],
      ['無料登録で使える機能', ['毎日受け取る（好きな時間に新しいカード）、毎日送る（同意した家族・友だちへ自動送信）、送る相手・誕生日・記念日の管理、送信履歴、アカウントへのお気に入り保存。', '自動配信は、正式な接続が完了した方法から順に始まります。']],
    ] },
    zh: { title: '关于 HelloCard365', description: 'HelloCard365 是一个面向全球的问候卡服务，每天为家人和朋友送上温暖的问候。', sections: [
      ['HelloCard365 是什么', ['每天一句小问候，幸福越来越多。在 HelloCard365，任何人都可以挑选精美的问候卡，通过 WhatsApp、Facebook、Telegram、邮件等发送。', '大字体和简洁的界面，长辈也能轻松使用。']],
      ['完全免费', ['HelloCard365 的所有服务都是免费的。注册时不会要求付费或支付信息。', '网站依靠广告收入运营。广告不会出现在卡片图片中，也不会妨碍分享和保存。']],
      ['无需注册即可使用', ['今日卡片、全部卡片、修改文字、保存图片、分享到各类应用、收藏（保存在本设备）。']],
      ['免费注册后可使用', ['每天接收（在指定时间收到新卡片）、每天发送（自动发送给已同意的家人朋友）、管理收件人和生日纪念日、发送记录、账户收藏。', '自动发送会按正式接入完成的渠道依次开放。']],
    ] },
    tw: { title: '關於 HelloCard365', description: 'HelloCard365 是一個面向全球的問候卡服務，每天為家人和朋友送上溫暖的問候。', sections: [
      ['HelloCard365 是什麼', ['每天一句小問候，幸福越來越多。在 HelloCard365，任何人都可以挑選精美的問候卡，透過 WhatsApp、Facebook、Telegram、郵件等傳送。', '大字型和簡潔的介面，長輩也能輕鬆使用。']],
      ['完全免費', ['HelloCard365 的所有服務都是免費的。註冊時不會要求付費或支付資訊。', '網站依靠廣告收入運營。廣告不會出現在卡片圖片中，也不會妨礙分享和儲存。']],
      ['無需註冊即可使用', ['今日卡片、全部卡片、修改文字、儲存圖片、分享到各類應用、收藏（儲存在本裝置）。']],
      ['免費註冊後可使用', ['每天接收（在指定時間收到新卡片）、每天傳送（自動傳送給已同意的家人朋友）、管理收件人和生日紀念日、傳送記錄、賬戶收藏。', '自動傳送會按正式接入完成的渠道依次開放。']],
    ] },
    es: { title: 'Acerca de HelloCard365', description: 'HelloCard365 es un servicio global de tarjetas de saludo para enviar buenos deseos a tu familia y amigos cada día.', sections: [
      ['¿Qué es HelloCard365?', ['Un pequeño saludo cada día, más felicidad. En HelloCard365 cualquiera puede elegir una tarjeta bonita y enviarla por WhatsApp, Facebook, Telegram, correo y más.', 'Letra grande y pantallas sencillas para que todos, también las personas mayores, la usen con facilidad.']],
      ['Gratis para todos', ['Todos los servicios de HelloCard365 son gratis. Al registrarte nunca te pedimos datos de pago.', 'El sitio se mantiene con publicidad. Los anuncios nunca aparecen en las tarjetas ni impiden compartir o guardar.']],
      ['Sin registrarte', ['Tarjeta de hoy, todas las tarjetas, editar el texto, guardar la imagen, compartir por apps y favoritos en este dispositivo.']],
      ['Con cuenta gratis', ['Recibir saludos diarios a tu hora, enviar saludos diarios a quienes aceptaron, gestionar destinatarios y fechas especiales, historial y favoritos en tu cuenta.', 'El envío automático se activa canal por canal cuando cada conexión oficial está lista.']],
    ] },
    vi: { title: 'Giới thiệu HelloCard365', description: 'HelloCard365 là dịch vụ thiệp chào toàn cầu giúp bạn gửi lời chúc ấm áp đến gia đình và bạn bè mỗi ngày.', sections: [
      ['HelloCard365 là gì?', ['Mỗi ngày một lời chào nhỏ, hạnh phúc thêm lớn. Với HelloCard365, ai cũng có thể chọn một tấm thiệp đẹp và gửi qua WhatsApp, Facebook, Telegram, email và nhiều ứng dụng khác.', 'Chữ lớn và giao diện đơn giản để mọi người, kể cả người lớn tuổi, đều dễ sử dụng.']],
      ['Miễn phí cho mọi người', ['Mọi dịch vụ của HelloCard365 đều miễn phí. Khi đăng ký, chúng tôi không yêu cầu thông tin thanh toán.', 'Trang web hoạt động nhờ quảng cáo. Quảng cáo không bao giờ nằm trên thiệp và không cản trở việc chia sẻ hay lưu ảnh.']],
      ['Không cần đăng ký', ['Thiệp hôm nay, tất cả thiệp, sửa lời chào, lưu ảnh, chia sẻ qua các ứng dụng và lưu thiệp yêu thích trên thiết bị này.']],
      ['Với tài khoản miễn phí', ['Nhận lời chào mỗi ngày vào giờ bạn chọn, gửi lời chào mỗi ngày cho người đã đồng ý, quản lý người nhận và ngày đặc biệt, lịch sử gửi và thiệp yêu thích trong tài khoản.', 'Việc gửi tự động sẽ mở dần theo từng kênh khi kết nối chính thức hoàn tất.']],
    ] },
  },
  guide: {
    hi: { title: 'कैसे इस्तेमाल करें', description: 'HelloCard365 से शुभकामना कार्ड भेजने और इसे होम स्क्रीन पर जोड़ने का तरीक़ा।', sections: [
      ['कार्ड भेजना', ['1. शुभकामना का प्रकार चुनें।', '2. अपनी पसंद के कार्ड पर टैप करें।', '3. भेजने का तरीक़ा चुनें (WhatsApp, SMS, …)।', '4. उस ऐप में व्यक्ति चुनकर भेज दें।']],
      ['संदेश बदलना', ['कार्ड के नीचे "संदेश बदलें" पर टैप करके संदेश, नाम, अक्षर का आकार और रंग बदलें।']],
      ['इमेज सेव करना', ['"इमेज सेव करें" पर टैप करें। iPhone पर इमेज को दबाकर रखें और "फ़ोटो में सेव करें" चुनें।']],
      ['होम स्क्रीन पर जोड़ें (वैकल्पिक)', ['Android: मेन्यू (⋮) → "होम स्क्रीन पर जोड़ें"', 'iPhone (Safari): शेयर (□↑) → "होम स्क्रीन पर जोड़ें"', 'इंस्टॉल करना ज़रूरी नहीं है।']],
      ['रोज़ की शुभकामनाएँ (मुफ़्त अकाउंट)', ['साइन अप के बाद मेरा पेज खोलें, शुभकामना के प्रकार, पाने या भेजने का तरीक़ा, समय और दिन चुनकर सेव करें।', 'दूसरों को कार्ड तभी भेजे जाते हैं जब वे सहमति लिंक पर "सहमत हूँ" दबाते हैं। वे कभी भी कार्ड पाना बंद कर सकते हैं।', 'मुफ़्त सीमा: अपने लिए दिन में एक कार्ड, अधिकतम 3 लोगों को (हर किसी को दिन में एक बार) और 10 ख़ास तारीख़ें। सीमाएँ सूचना देकर बदली जा सकती हैं।']],
    ] },
    ja: { title: '使い方', description: 'HelloCard365 のカードの送り方と、ホーム画面への追加方法。', sections: [
      ['カードの送り方', ['1. あいさつの種類をタップします。', '2. 気に入ったカードをタップします。', '3. 送り方（WhatsApp、SMS など）をタップします。', '4. 開いたアプリで相手を選んで送信します。']],
      ['文字を変える', ['カードの下の「文字を変える」をタップすると、メッセージ・名前・文字の大きさや色を変えられます。']],
      ['画像を保存する', ['「画像を保存」をタップします。iPhone は画像を長押しして「写真に保存」を選んでください。']],
      ['ホーム画面に追加（任意）', ['Android：メニュー（⋮）→「ホーム画面に追加」', 'iPhone（Safari）：共有（□↑）→「ホーム画面に追加」', 'インストールしなくてもそのまま使えます。']],
      ['毎日のあいさつ（無料会員）', ['登録後、マイページであいさつの種類・受け取り方（送り方）・時間・曜日を選んで保存します。', 'ほかの人に送る場合は、相手が同意リンクで「同意」をタップしてから送られます。相手はいつでも受け取りを止められます。', '無料の上限：自分用1日1回、送る相手3人まで（各1日1回）、記念日10件まで。変更する場合は事前にお知らせします。']],
    ] },
    zh: { title: '使用说明', description: 'HelloCard365 问候卡的发送方法和添加到主屏幕的方法。', sections: [
      ['如何发送卡片', ['1. 点击问候类型。', '2. 点击喜欢的卡片。', '3. 点击发送方式（WhatsApp、短信等）。', '4. 在打开的应用中选择联系人并发送。']],
      ['修改文字', ['点击卡片下方的“修改文字”，可以更改内容、名字、文字大小和颜色。']],
      ['保存图片', ['点击“保存图片”。iPhone 请长按图片，选择“存储到照片”。']],
      ['添加到主屏幕（可选）', ['Android：菜单（⋮）→“添加到主屏幕”', 'iPhone（Safari）：分享（□↑）→“添加到主屏幕”', '不安装也可以直接使用。']],
      ['每日问候（免费会员）', ['注册后，在“我的”页面选择问候类型、接收（发送）方式、时间和星期，然后保存。', '发给其他人时，需对方在同意链接中点击“同意”后才会发送。对方可随时取消接收。', '免费额度：自己每天1次，最多3位收件人（每人每天1次），最多10个纪念日。如有变更会提前通知。']],
    ] },
    tw: { title: '使用說明', description: 'HelloCard365 問候卡的傳送方法和新增到主螢幕的方法。', sections: [
      ['如何傳送卡片', ['1. 點選問候型別。', '2. 點選喜歡的卡片。', '3. 點選傳送方式（WhatsApp、簡訊等）。', '4. 在開啟的應用中選擇聯絡人併傳送。']],
      ['修改文字', ['點選卡片下方的“修改文字”，可以更改內容、名字、文字大小和顏色。']],
      ['儲存圖片', ['點選“儲存圖片”。iPhone 請長按圖片，選擇“儲存到照片”。']],
      ['新增到主螢幕（可選）', ['Android：選單（⋮）→“新增到主螢幕”', 'iPhone（Safari）：分享（□↑）→“新增到主螢幕”', '不安裝也可以直接使用。']],
      ['每日問候（免費會員）', ['註冊後，在“我的”頁面選擇問候型別、接收（傳送）方式、時間和星期，然後儲存。', '發給其他人時，需對方在同意連結中點選“同意”後才會傳送。對方可隨時取消接收。', '免費額度：自己每天1次，最多3位收件人（每人每天1次），最多10個紀念日。如有變更會提前通知。']],
    ] },
    es: { title: 'Cómo funciona', description: 'Cómo enviar una tarjeta de HelloCard365 y añadirla a la pantalla de inicio.', sections: [
      ['Enviar una tarjeta', ['1. Toca un tipo de saludo.', '2. Toca la tarjeta que te guste.', '3. Toca cómo quieres enviarla (WhatsApp, SMS…).', '4. Elige a la persona en esa app y envíala.']],
      ['Cambiar el texto', ['Toca "Cambiar el texto" debajo de la tarjeta para editar el mensaje, los nombres, el tamaño y el color.']],
      ['Guardar la imagen', ['Toca "Guardar imagen". En iPhone, mantén pulsada la imagen y elige "Guardar en Fotos".']],
      ['Añadir a la pantalla de inicio (opcional)', ['Android: menú (⋮) → "Añadir a pantalla de inicio"', 'iPhone (Safari): Compartir (□↑) → "Añadir a pantalla de inicio"', 'No es necesario instalarla.']],
      ['Saludos diarios (cuenta gratis)', ['Después de registrarte, abre Mi cuenta, elige los tipos de saludo, cómo recibir o enviar, la hora y los días, y guarda.', 'A otras personas solo se envía después de que toquen "Aceptar" en el enlace de consentimiento. Pueden darse de baja cuando quieran.', 'Límites gratis: una tarjeta diaria para ti, hasta 3 destinatarios (una vez al día cada uno) y 10 fechas especiales. Avisaremos antes de cualquier cambio.']],
    ] },
    vi: { title: 'Hướng dẫn', description: 'Cách gửi thiệp HelloCard365 và thêm vào màn hình chính.', sections: [
      ['Cách gửi thiệp', ['1. Chạm vào loại lời chào.', '2. Chạm vào tấm thiệp bạn thích.', '3. Chạm vào cách gửi (WhatsApp, tin nhắn…).', '4. Chọn người nhận trong ứng dụng đó và gửi.']],
      ['Đổi chữ', ['Chạm "Đổi chữ" bên dưới thiệp để sửa lời nhắn, tên, cỡ chữ và màu chữ.']],
      ['Lưu ảnh', ['Chạm "Lưu ảnh". Trên iPhone, nhấn giữ ảnh rồi chọn "Lưu vào Ảnh".']],
      ['Thêm vào Màn hình chính (không bắt buộc)', ['Android: menu (⋮) → "Thêm vào màn hình chính"', 'iPhone (Safari): Chia sẻ (□↑) → "Thêm vào MH chính"', 'Không cài đặt vẫn dùng bình thường.']],
      ['Lời chào mỗi ngày (tài khoản miễn phí)', ['Sau khi đăng ký, vào trang Tài khoản, chọn loại lời chào, cách nhận (gửi), giờ và ngày rồi lưu.', 'Khi gửi cho người khác, thiệp chỉ được gửi sau khi họ chạm "Đồng ý" ở liên kết đồng ý. Họ có thể hủy nhận bất cứ lúc nào.', 'Giới hạn miễn phí: 1 thiệp/ngày cho bạn, tối đa 3 người nhận (mỗi người 1 lần/ngày) và 10 ngày đặc biệt. Chúng tôi sẽ báo trước nếu có thay đổi.']],
    ] },
  },
};
