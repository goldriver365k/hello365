/** About / How-it-works pages for ja, zh, es, vi. Legal documents fall back to English (see InfoPage). */
type Doc = { title: string; description: string; sections: [string, string[]][]; draft?: boolean };
type Extra = 'ja' | 'zh' | 'es' | 'vi' | 'pt' | 'id' | 'fr' | 'th';

export const LEGAL_FALLBACK_NOTE: Record<Extra, string> = {
  ja: '※ この文書は現在英語版のみです。日本語版は準備中です。',
  zh: '※ 本文件目前仅提供英文版，中文版正在准备中。',
  es: '※ Por ahora este documento solo está disponible en inglés. La versión en español está en preparación.',
  vi: '※ Hiện tài liệu này chỉ có bản tiếng Anh. Bản tiếng Việt đang được chuẩn bị.',
  pt: '※ Por enquanto este documento está disponível só em inglês. A versão em português está sendo preparada.',
  id: '※ Saat ini dokumen ini hanya tersedia dalam bahasa Inggris. Versi bahasa Indonesia sedang disiapkan.',
  fr: '※ Ce document n’est pour l’instant disponible qu’en anglais. La version française est en préparation.',
  th: '※ ขณะนี้เอกสารนี้มีเฉพาะภาษาอังกฤษ ฉบับภาษาไทยกำลังจัดทำ',
};

export const DRAFT_NOTE_EXTRA: Record<Extra, string> = {
  ja: '※ この文書はサービス開始前の草案です。有料・自動配信機能の運用前に法的確認を経て確定します。',
  zh: '※ 本文件为上线前草案，将在付费及自动发送功能上线前经法律审核后确定。',
  es: '※ Este es un borrador previo al lanzamiento. Se finalizará tras una revisión legal antes de activar las funciones de pago y automáticas.',
  vi: '※ Đây là bản nháp trước khi ra mắt. Sẽ được hoàn thiện sau khi rà soát pháp lý trước khi mở tính năng trả phí và gửi tự động.',
  pt: '※ Este é um rascunho anterior ao lançamento. Será finalizado após revisão jurídica, antes de liberar os recursos pagos e automáticos.',
  id: '※ Ini adalah draf sebelum peluncuran. Akan difinalkan setelah tinjauan hukum sebelum fitur berbayar dan otomatis dibuka.',
  fr: '※ Ceci est une version provisoire avant le lancement. Elle sera finalisée après relecture juridique, avant l’ouverture des fonctions payantes et automatiques.',
  th: '※ นี่คือฉบับร่างก่อนเปิดให้บริการ จะสรุปหลังการตรวจสอบทางกฎหมายก่อนเปิดฟีเจอร์แบบชำระเงินและการส่งอัตโนมัติ',
};

export const DOCS_EXTRA: Record<'about' | 'guide', Partial<Record<Extra, Doc>>> = {
  about: {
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
