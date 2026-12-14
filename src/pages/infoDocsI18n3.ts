/** About / How-it-works pages for de, it, ru, tr, ms, fil, bn, ar. Legal documents fall back to English (see InfoPage). */
type Doc = { title: string; description: string; sections: [string, string[]][] };
export type Extra3 = 'de' | 'it' | 'ru' | 'tr' | 'ms' | 'fil' | 'bn' | 'ar';

export const LEGAL_FALLBACK_NOTE3: Record<Extra3, string> = {
  de: '※ Dieses Dokument ist derzeit nur auf Englisch verfügbar. Die deutsche Fassung ist in Vorbereitung.',
  it: '※ Per ora questo documento è disponibile solo in inglese. La versione italiana è in preparazione.',
  ru: '※ Пока этот документ доступен только на английском языке. Русская версия готовится.',
  tr: '※ Bu belge şu anda yalnızca İngilizce olarak mevcuttur. Türkçe sürüm hazırlanıyor.',
  ms: '※ Buat masa ini dokumen ini hanya tersedia dalam bahasa Inggeris. Versi bahasa Melayu sedang disediakan.',
  fil: '※ Sa ngayon, Ingles lang ang bersyon ng dokumentong ito. Inihahanda pa ang bersyong Filipino.',
  bn: '※ এই নথিটি এখন শুধু ইংরেজিতে পাওয়া যাচ্ছে। বাংলা সংস্করণ প্রস্তুত করা হচ্ছে।',
  ar: '※ هذه الوثيقة متوفرة حاليًا باللغة الإنجليزية فقط. النسخة العربية قيد الإعداد.',
};

export const DRAFT_NOTE3: Record<Extra3, string> = {
  de: '※ Dies ist ein Entwurf vor dem Start. Er wird nach rechtlicher Prüfung final, bevor der automatische Versand aktiviert wird.',
  it: '※ Questa è una bozza precedente al lancio. Sarà definitiva dopo la revisione legale, prima dell’attivazione degli invii automatici.',
  ru: '※ Это черновик до запуска сервиса. Он будет утверждён после юридической проверки, перед включением автоматической отправки.',
  tr: '※ Bu belge hizmet başlamadan önceki bir taslaktır. Otomatik gönderim açılmadan önce hukuki incelemeden sonra kesinleşecektir.',
  ms: '※ Ini ialah draf sebelum pelancaran. Ia akan dimuktamadkan selepas semakan undang-undang sebelum penghantaran automatik dibuka.',
  fil: '※ Draft ito bago ang paglulunsad. Pagtitibayin ito matapos ang legal na pagsusuri bago buksan ang awtomatikong pagpapadala.',
  bn: '※ এটি সেবা চালুর আগের খসড়া। স্বয়ংক্রিয় পাঠানো চালুর আগে আইনি পর্যালোচনার পর এটি চূড়ান্ত করা হবে।',
  ar: '※ هذه مسودة قبل الإطلاق. ستُعتمد بعد المراجعة القانونية قبل تفعيل الإرسال التلقائي.',
};

export const DOCS_EXTRA3: Record<'about' | 'guide', Record<Extra3, Doc>> = {
  about: {
    de: { title: 'Über HelloCard365', description: 'HelloCard365 ist ein weltweiter Grußkarten-Dienst, mit dem du Familie und Freunden jeden Tag liebe Grüße schickst.', sections: [
      ['Was ist HelloCard365?', ['Ein kleiner Gruß jeden Tag, ein bisschen mehr Glück. Bei HelloCard365 wählt jeder eine schöne Karte aus und verschickt sie per WhatsApp, Facebook, Telegram, E-Mail und mehr.', 'Große Schrift und einfache Bildschirme, damit alle – auch ältere Menschen – es leicht benutzen können.']],
      ['Für alle kostenlos', ['Alle Dienste von HelloCard365 sind kostenlos. Bei der Anmeldung verlangen wir niemals Zahlungsdaten.', 'Die Seite finanziert sich durch Werbung. Anzeigen erscheinen nie auf den Karten und behindern weder Teilen noch Speichern.']],
      ['Ohne Anmeldung', ['Karte des Tages, alle Karten, Text ändern, Bild speichern, über Apps teilen und Favoriten auf diesem Gerät.']],
      ['Mit kostenlosem Konto', ['Tägliche Grüße zur gewünschten Uhrzeit empfangen, tägliche Grüße an zustimmende Personen senden, Empfänger und besondere Tage verwalten, Verlauf und Favoriten im Konto.', 'Der automatische Versand wird Kanal für Kanal aktiviert, sobald die jeweilige offizielle Anbindung bereit ist.']],
    ] },
    it: { title: 'Informazioni su HelloCard365', description: 'HelloCard365 è un servizio globale di biglietti di auguri per mandare un pensiero a famiglia e amici ogni giorno.', sections: [
      ['Che cos’è HelloCard365?', ['Un piccolo saluto ogni giorno, un po’ più di felicità. Con HelloCard365 chiunque sceglie un bel biglietto e lo invia su WhatsApp, Facebook, Telegram, e-mail e altro.', 'Caratteri grandi e schermate semplici, perché tutti, anche gli anziani, possano usarlo senza difficoltà.']],
      ['Gratis per tutti', ['Tutti i servizi di HelloCard365 sono gratuiti. Non ti chiediamo mai dati di pagamento.', 'Il sito si sostiene con la pubblicità. Gli annunci non compaiono mai sui biglietti e non impediscono di condividere o salvare.']],
      ['Senza registrazione', ['Biglietto di oggi, tutti i biglietti, modifica del testo, salvataggio dell’immagine, condivisione tramite app e preferiti su questo dispositivo.']],
      ['Con un account gratuito', ['Ricevere saluti quotidiani all’ora che preferisci, inviare saluti quotidiani a chi ha acconsentito, gestire destinatari e ricorrenze, cronologia e preferiti nell’account.', 'L’invio automatico si attiva canale per canale quando ogni collegamento ufficiale è pronto.']],
    ] },
    ru: { title: 'О HelloCard365', description: 'HelloCard365 — международный сервис открыток, чтобы каждый день отправлять тёплые слова родным и друзьям.', sections: [
      ['Что такое HelloCard365?', ['Маленькое приветствие каждый день — чуть больше счастья. В HelloCard365 каждый может выбрать красивую открытку и отправить её через WhatsApp, Facebook, Telegram, почту и другие приложения.', 'Крупный шрифт и простые экраны, чтобы сервисом было легко пользоваться всем, в том числе пожилым людям.']],
      ['Бесплатно для всех', ['Все возможности HelloCard365 бесплатны. При регистрации мы никогда не просим платёжных данных.', 'Сайт существует за счёт рекламы. Реклама никогда не появляется на открытках и не мешает делиться и сохранять.']],
      ['Без регистрации', ['Открытка дня, все открытки, изменение текста, сохранение картинки, отправка через приложения и избранное на этом устройстве.']],
      ['С бесплатным аккаунтом', ['Получать ежедневные поздравления в удобное время, отправлять ежедневные поздравления тем, кто дал согласие, управлять получателями и памятными датами, история отправок и избранное в аккаунте.', 'Автоматическая отправка включается по каналам по мере готовности официальных подключений.']],
    ] },
    tr: { title: 'HelloCard365 Hakkında', description: 'HelloCard365, ailenize ve arkadaşlarınıza her gün sevgi göndermeniz için küresel bir tebrik kartı hizmetidir.', sections: [
      ['HelloCard365 nedir?', ['Her gün küçük bir merhaba, biraz daha mutluluk. HelloCard365’te herkes güzel bir kart seçip WhatsApp, Facebook, Telegram, e-posta ve daha fazlasıyla gönderebilir.', 'Büyük yazılar ve sade ekranlar sayesinde yaşlılar dahil herkes kolayca kullanır.']],
      ['Herkes için ücretsiz', ['HelloCard365’in tüm hizmetleri ücretsizdir. Kayıt olurken sizden asla ödeme bilgisi istemeyiz.', 'Site reklamlarla ayakta durur. Reklamlar kartların üzerinde asla görünmez; paylaşmanıza ve kaydetmenize engel olmaz.']],
      ['Kayıt olmadan', ['Bugünün kartı, tüm kartlar, metni değiştirme, görseli kaydetme, uygulamalarla paylaşma ve bu cihazdaki favoriler.']],
      ['Ücretsiz hesapla', ['İstediğiniz saatte günlük tebrikler almak, onay veren kişilere günlük tebrik göndermek, alıcıları ve özel günleri yönetmek, hesabınızda geçmiş ve favoriler.', 'Otomatik gönderim, her kanalın resmi bağlantısı hazır oldukça kanal kanal açılır.']],
    ] },
    ms: { title: 'Mengenai HelloCard365', description: 'HelloCard365 ialah perkhidmatan kad ucapan global untuk menyampaikan ucapan kepada keluarga dan rakan setiap hari.', sections: [
      ['Apakah HelloCard365?', ['Salam kecil setiap hari, kebahagiaan yang lebih. Di HelloCard365 sesiapa sahaja boleh memilih kad yang cantik dan menghantarnya melalui WhatsApp, Facebook, Telegram, e-mel dan banyak lagi.', 'Tulisan besar dan skrin yang mudah supaya semua orang, termasuk warga emas, dapat menggunakannya dengan senang.']],
      ['Percuma untuk semua', ['Semua perkhidmatan HelloCard365 adalah percuma. Kami tidak pernah meminta maklumat pembayaran semasa mendaftar.', 'Laman ini dibiayai oleh iklan. Iklan tidak pernah muncul pada kad dan tidak menghalang perkongsian atau penyimpanan.']],
      ['Tanpa pendaftaran', ['Kad hari ini, semua kad, ubah teks, simpan imej, kongsi melalui aplikasi dan kegemaran pada peranti ini.']],
      ['Dengan akaun percuma', ['Terima ucapan harian pada waktu pilihan anda, hantar ucapan harian kepada mereka yang bersetuju, urus penerima dan tarikh istimewa, sejarah dan kegemaran dalam akaun.', 'Penghantaran automatik dibuka saluran demi saluran apabila sambungan rasmi setiap saluran siap.']],
    ] },
    fil: { title: 'Tungkol sa HelloCard365', description: 'Ang HelloCard365 ay pandaigdigang serbisyo ng mga greeting card para magpadala ng pagbati sa pamilya at mga kaibigan araw-araw.', sections: [
      ['Ano ang HelloCard365?', ['Munting bati araw-araw, mas masayang buhay. Sa HelloCard365, kahit sino ay puwedeng pumili ng magandang card at ipadala ito sa WhatsApp, Facebook, Telegram, email at iba pa.', 'Malalaking letra at simpleng screen para madali itong magamit ng lahat, pati ng mga nakatatanda.']],
      ['Libre para sa lahat', ['Libre ang lahat ng serbisyo ng HelloCard365. Hindi kami kailanman hihingi ng detalye ng bayad sa pagpaparehistro.', 'Sinusuportahan ang site ng mga ad. Hindi lumalabas ang mga ad sa mismong card at hindi nito hinahadlangan ang pagbabahagi o pag-save.']],
      ['Nang hindi nagpaparehistro', ['Card ngayong araw, lahat ng card, pagbabago ng teksto, pag-save ng larawan, pagbabahagi gamit ang mga app at mga paborito sa device na ito.']],
      ['Sa libreng account', ['Tumanggap ng pang-araw-araw na bati sa oras na gusto mo, magpadala ng pang-araw-araw na bati sa mga pumayag, pamahalaan ang mga tatanggap at mahahalagang petsa, kasaysayan at mga paborito sa account.', 'Binubuksan ang awtomatikong pagpapadala kada channel kapag handa na ang opisyal na koneksyon nito.']],
    ] },
    bn: { title: 'HelloCard365 সম্পর্কে', description: 'HelloCard365 একটি বিশ্বব্যাপী শুভেচ্ছা কার্ড সেবা, যার মাধ্যমে প্রতিদিন পরিবার ও বন্ধুদের শুভেচ্ছা পাঠানো যায়।', sections: [
      ['HelloCard365 কী?', ['প্রতিদিন একটু শুভেচ্ছা, জীবনে একটু বেশি সুখ। HelloCard365-এ যে কেউ সুন্দর কার্ড বেছে নিয়ে WhatsApp, Facebook, Telegram, ইমেইল ও আরও অনেক মাধ্যমে পাঠাতে পারেন।', 'বড় অক্ষর ও সহজ স্ক্রিন, যাতে বয়স্কসহ সবাই সহজে ব্যবহার করতে পারেন।']],
      ['সবার জন্য বিনামূল্যে', ['HelloCard365-এর সব সেবা বিনামূল্যে। নিবন্ধনের সময় আমরা কখনও পেমেন্টের তথ্য চাই না।', 'সাইটটি বিজ্ঞাপনের আয়ে চলে। বিজ্ঞাপন কখনও কার্ডের ওপর আসে না এবং শেয়ার বা সংরক্ষণে বাধা দেয় না।']],
      ['নিবন্ধন ছাড়াই', ['আজকের কার্ড, সব কার্ড, লেখা বদলানো, ছবি সংরক্ষণ, অ্যাপের মাধ্যমে শেয়ার এবং এই ডিভাইসে পছন্দের তালিকা।']],
      ['বিনামূল্যের অ্যাকাউন্টে', ['পছন্দের সময়ে প্রতিদিনের শুভেচ্ছা পাওয়া, সম্মতি দেওয়া ব্যক্তিদের প্রতিদিন শুভেচ্ছা পাঠানো, প্রাপক ও বিশেষ দিন পরিচালনা, অ্যাকাউন্টে ইতিহাস ও পছন্দের তালিকা।', 'প্রতিটি মাধ্যমের অফিসিয়াল সংযোগ প্রস্তুত হলে স্বয়ংক্রিয় পাঠানো মাধ্যম ধরে ধরে চালু হবে।']],
    ] },
    ar: { title: 'عن HelloCard365', description: 'HelloCard365 خدمة عالمية لبطاقات التهنئة لإرسال تحية جميلة إلى العائلة والأصدقاء كل يوم.', sections: [
      ['ما هو HelloCard365؟', ['تحية صغيرة كل يوم، وسعادة أكبر. في HelloCard365 يختار أي شخص بطاقة جميلة ويرسلها عبر WhatsApp وFacebook وTelegram والبريد الإلكتروني وغيرها.', 'خط كبير وشاشات بسيطة ليسهل على الجميع استخدامه، ومنهم كبار السن.']],
      ['مجاني للجميع', ['جميع خدمات HelloCard365 مجانية. لا نطلب أبدًا بيانات دفع عند التسجيل.', 'يعتمد الموقع على الإعلانات. لا تظهر الإعلانات على البطاقات أبدًا ولا تمنع المشاركة أو الحفظ.']],
      ['بدون تسجيل', ['بطاقة اليوم، جميع البطاقات، تعديل النص، حفظ الصورة، المشاركة عبر التطبيقات، والمفضلة على هذا الجهاز.']],
      ['بحساب مجاني', ['استلام تحيات يومية في الوقت الذي تختاره، وإرسال تحيات يومية لمن وافق، وإدارة المستلمين والمناسبات الخاصة، والسجل والمفضلة في حسابك.', 'يُفعَّل الإرسال التلقائي قناةً بعد قناة عندما يكون الربط الرسمي لكل قناة جاهزًا.']],
    ] },
  },
  guide: {
    de: { title: 'So funktioniert’s', description: 'So sendest du eine HelloCard365-Karte und fügst die Seite zum Startbildschirm hinzu.', sections: [
      ['Eine Karte senden', ['1. Tippe auf eine Grußart.', '2. Tippe auf die Karte, die dir gefällt.', '3. Tippe auf den Sendeweg (WhatsApp, SMS …).', '4. Wähle in der App die Person aus und sende.']],
      ['Text ändern', ['Tippe unter der Karte auf „Text ändern“, um Nachricht, Namen, Schriftgröße und Farbe anzupassen.']],
      ['Bild speichern', ['Tippe auf „Bild speichern“. Auf dem iPhone halte das Bild gedrückt und wähle „Zu Fotos hinzufügen“.']],
      ['Zum Startbildschirm hinzufügen (optional)', ['Android: Menü (⋮) → „Zum Startbildschirm hinzufügen“', 'iPhone (Safari): Teilen (□↑) → „Zum Home-Bildschirm“', 'Eine Installation ist nicht nötig.']],
      ['Tägliche Grüße (kostenloses Konto)', ['Öffne nach der Anmeldung dein Konto, wähle Grußarten, Empfangs- oder Sendeweg, Uhrzeit und Tage und speichere.', 'An andere Personen wird erst gesendet, nachdem sie im Zustimmungslink auf „Zustimmen“ getippt haben. Sie können sich jederzeit abmelden.', 'Kostenlose Grenzen: 1 Karte pro Tag für dich, bis zu 3 Empfänger (je 1× täglich) und 10 besondere Tage. Änderungen kündigen wir vorher an.']],
    ] },
    it: { title: 'Come funziona', description: 'Come inviare un biglietto HelloCard365 e aggiungerlo alla schermata Home.', sections: [
      ['Inviare un biglietto', ['1. Tocca un tipo di saluto.', '2. Tocca il biglietto che ti piace.', '3. Tocca il modo di invio (WhatsApp, SMS…).', '4. Scegli la persona nell’app e invia.']],
      ['Cambiare il testo', ['Tocca "Cambia testo" sotto il biglietto per modificare messaggio, nomi, dimensione e colore.']],
      ['Salvare l’immagine', ['Tocca "Salva immagine". Su iPhone tieni premuta l’immagine e scegli "Salva in Foto".']],
      ['Aggiungere alla schermata Home (facoltativo)', ['Android: menu (⋮) → "Aggiungi a schermata Home"', 'iPhone (Safari): Condividi (□↑) → "Aggiungi alla schermata Home"', 'Non serve installare nulla.']],
      ['Saluti quotidiani (account gratuito)', ['Dopo la registrazione, apri il tuo account, scegli i tipi di saluto, il modo di ricezione o invio, l’ora e i giorni, poi salva.', 'Agli altri si invia solo dopo che toccano "Acconsento" nel link di consenso. Possono annullare quando vogliono.', 'Limiti gratuiti: 1 biglietto al giorno per te, fino a 3 destinatari (1 volta al giorno ciascuno) e 10 ricorrenze. Ti avviseremo prima di ogni modifica.']],
    ] },
    ru: { title: 'Как пользоваться', description: 'Как отправить открытку HelloCard365 и добавить сайт на главный экран.', sections: [
      ['Как отправить открытку', ['1. Нажмите на тип поздравления.', '2. Нажмите на понравившуюся открытку.', '3. Нажмите на способ отправки (WhatsApp, SMS…).', '4. В открывшемся приложении выберите человека и отправьте.']],
      ['Как изменить текст', ['Нажмите «Изменить текст» под открыткой, чтобы поправить сообщение, имена, размер и цвет шрифта.']],
      ['Как сохранить картинку', ['Нажмите «Сохранить картинку». На iPhone задержите палец на картинке и выберите «Сохранить в Фото».']],
      ['Добавить на главный экран (по желанию)', ['Android: меню (⋮) → «Добавить на главный экран»', 'iPhone (Safari): «Поделиться» (□↑) → «На экран Домой»', 'Устанавливать ничего не нужно.']],
      ['Ежедневные поздравления (бесплатный аккаунт)', ['После регистрации откройте раздел аккаунта, выберите типы поздравлений, способ получения или отправки, время и дни, затем сохраните.', 'Другим людям отправляется только после того, как они нажмут «Согласен» по ссылке согласия. Отказаться можно в любой момент.', 'Бесплатные лимиты: 1 открытка в день для вас, до 3 получателей (по 1 разу в день) и 10 памятных дат. О любых изменениях мы предупредим заранее.']],
    ] },
    tr: { title: 'Nasıl kullanılır', description: 'HelloCard365 kartı nasıl gönderilir ve ana ekrana nasıl eklenir.', sections: [
      ['Kart gönderme', ['1. Bir tebrik türüne dokunun.', '2. Beğendiğiniz karta dokunun.', '3. Gönderme yöntemine dokunun (WhatsApp, SMS…).', '4. Açılan uygulamada kişiyi seçip gönderin.']],
      ['Metni değiştirme', ['Kartın altındaki “Metni değiştir” düğmesine dokunarak mesajı, isimleri, yazı boyutunu ve rengi düzenleyin.']],
      ['Görseli kaydetme', ['“Görseli kaydet”e dokunun. iPhone’da görsele basılı tutup “Fotoğraflara Kaydet”i seçin.']],
      ['Ana ekrana ekleme (isteğe bağlı)', ['Android: menü (⋮) → “Ana ekrana ekle”', 'iPhone (Safari): Paylaş (□↑) → “Ana Ekrana Ekle”', 'Kurulum gerekmez.']],
      ['Günlük tebrikler (ücretsiz hesap)', ['Kayıttan sonra hesabınıza girin; tebrik türlerini, alma veya gönderme yöntemini, saati ve günleri seçip kaydedin.', 'Başkalarına yalnızca onay bağlantısında “Kabul ediyorum”a dokunduktan sonra gönderilir. İstedikleri zaman vazgeçebilirler.', 'Ücretsiz sınırlar: kendiniz için günde 1 kart, en fazla 3 alıcı (her biri günde 1 kez) ve 10 özel gün. Değişikliklerden önce haber veririz.']],
    ] },
    ms: { title: 'Cara menggunakan', description: 'Cara menghantar kad HelloCard365 dan menambahnya ke skrin utama.', sections: [
      ['Menghantar kad', ['1. Ketik jenis ucapan.', '2. Ketik kad yang anda suka.', '3. Ketik cara menghantar (WhatsApp, SMS…).', '4. Pilih orang dalam aplikasi yang terbuka dan hantar.']],
      ['Menukar teks', ['Ketik "Tukar teks" di bawah kad untuk mengedit mesej, nama, saiz dan warna tulisan.']],
      ['Menyimpan imej', ['Ketik "Simpan imej". Pada iPhone, tekan lama imej dan pilih "Simpan ke Foto".']],
      ['Tambah ke skrin utama (pilihan)', ['Android: menu (⋮) → "Tambah ke skrin utama"', 'iPhone (Safari): Kongsi (□↑) → "Tambah ke Skrin Utama"', 'Tidak perlu memasang apa-apa.']],
      ['Ucapan harian (akaun percuma)', ['Selepas mendaftar, buka akaun anda, pilih jenis ucapan, cara menerima atau menghantar, masa dan hari, kemudian simpan.', 'Kepada orang lain, ucapan hanya dihantar selepas mereka mengetik "Setuju" pada pautan persetujuan. Mereka boleh berhenti bila-bila masa.', 'Had percuma: 1 kad sehari untuk anda, sehingga 3 penerima (1 kali sehari setiap seorang) dan 10 tarikh istimewa. Kami akan memberitahu sebelum sebarang perubahan.']],
    ] },
    fil: { title: 'Paano gamitin', description: 'Paano magpadala ng HelloCard365 card at idagdag ito sa home screen.', sections: [
      ['Pagpapadala ng card', ['1. I-tap ang uri ng pagbati.', '2. I-tap ang card na gusto mo.', '3. I-tap ang paraan ng pagpapadala (WhatsApp, SMS…).', '4. Piliin ang tao sa bubukas na app at ipadala.']],
      ['Pagbabago ng teksto', ['I-tap ang "Baguhin ang teksto" sa ilalim ng card para baguhin ang mensahe, mga pangalan, laki at kulay ng letra.']],
      ['Pag-save ng larawan', ['I-tap ang "I-save ang larawan". Sa iPhone, pindutin nang matagal ang larawan at piliin ang "I-save sa Photos".']],
      ['Idagdag sa home screen (opsyonal)', ['Android: menu (⋮) → "Idagdag sa Home screen"', 'iPhone (Safari): Share (□↑) → "Add to Home Screen"', 'Hindi kailangang mag-install.']],
      ['Pang-araw-araw na bati (libreng account)', ['Pagkatapos magparehistro, buksan ang iyong account, piliin ang mga uri ng bati, paraan ng pagtanggap o pagpapadala, oras at mga araw, saka i-save.', 'Sa ibang tao, ipapadala lang ito kapag na-tap nila ang "Sumasang-ayon" sa link ng pahintulot. Puwede silang tumigil anumang oras.', 'Libreng limitasyon: 1 card bawat araw para sa iyo, hanggang 3 tatanggap (1 beses bawat araw bawat isa) at 10 mahahalagang petsa. Aabisuhan ka namin bago ang anumang pagbabago.']],
    ] },
    bn: { title: 'কীভাবে ব্যবহার করবেন', description: 'HelloCard365 কার্ড কীভাবে পাঠাবেন এবং হোম স্ক্রিনে যোগ করবেন।', sections: [
      ['কার্ড পাঠানো', ['১. শুভেচ্ছার ধরন ট্যাপ করুন।', '২. পছন্দের কার্ডটি ট্যাপ করুন।', '৩. পাঠানোর মাধ্যম ট্যাপ করুন (WhatsApp, SMS…)।', '৪. খুলে যাওয়া অ্যাপে ব্যক্তিকে বেছে নিয়ে পাঠান।']],
      ['লেখা বদলানো', ['কার্ডের নিচে “লেখা বদলান” ট্যাপ করে বার্তা, নাম, অক্ষরের আকার ও রং বদলান।']],
      ['ছবি সংরক্ষণ', ['“ছবি সংরক্ষণ” ট্যাপ করুন। iPhone-এ ছবিতে চেপে ধরে “ফটোতে সংরক্ষণ” বেছে নিন।']],
      ['হোম স্ক্রিনে যোগ করা (ঐচ্ছিক)', ['Android: মেনু (⋮) → “হোম স্ক্রিনে যোগ করুন”', 'iPhone (Safari): শেয়ার (□↑) → “হোম স্ক্রিনে যোগ করুন”', 'ইনস্টল করার দরকার নেই।']],
      ['প্রতিদিনের শুভেচ্ছা (বিনামূল্যের অ্যাকাউন্ট)', ['নিবন্ধনের পর আপনার অ্যাকাউন্টে গিয়ে শুভেচ্ছার ধরন, পাওয়া বা পাঠানোর মাধ্যম, সময় ও বার বেছে সংরক্ষণ করুন।', 'অন্যদের কাছে তখনই পাঠানো হয় যখন তারা সম্মতির লিংকে “সম্মত” ট্যাপ করেন। তারা যেকোনো সময় বন্ধ করতে পারেন।', 'বিনামূল্যের সীমা: আপনার জন্য দিনে ১টি কার্ড, সর্বোচ্চ ৩ জন প্রাপক (প্রত্যেকে দিনে ১ বার) এবং ১০টি বিশেষ দিন। কোনো পরিবর্তনের আগে আমরা জানিয়ে দেব।']],
    ] },
    ar: { title: 'طريقة الاستخدام', description: 'كيف ترسل بطاقة HelloCard365 وتضيف الموقع إلى الشاشة الرئيسية.', sections: [
      ['إرسال بطاقة', ['1. اضغط على نوع التحية.', '2. اضغط على البطاقة التي تعجبك.', '3. اضغط على طريقة الإرسال (WhatsApp، رسالة نصية…).', '4. اختر الشخص في التطبيق الذي يُفتح ثم أرسل.']],
      ['تغيير النص', ['اضغط على «تغيير النص» أسفل البطاقة لتعديل الرسالة والأسماء وحجم الخط ولونه.']],
      ['حفظ الصورة', ['اضغط على «حفظ الصورة». في iPhone اضغط مطولًا على الصورة واختر «حفظ في الصور».']],
      ['إضافة إلى الشاشة الرئيسية (اختياري)', ['Android: القائمة (⋮) ← «إضافة إلى الشاشة الرئيسية»', 'iPhone (Safari): مشاركة (□↑) ← «إضافة إلى الشاشة الرئيسية»', 'لا حاجة إلى التثبيت.']],
      ['التحيات اليومية (حساب مجاني)', ['بعد التسجيل افتح حسابك، واختر أنواع التحية وطريقة الاستلام أو الإرسال والوقت والأيام، ثم احفظ.', 'لا يُرسَل إلى الآخرين إلا بعد أن يضغطوا «أوافق» في رابط الموافقة، ويمكنهم الإيقاف في أي وقت.', 'الحدود المجانية: بطاقة واحدة يوميًا لك، وحتى 3 مستلمين (مرة يوميًا لكل منهم)، و10 مناسبات خاصة. سنُعلمك قبل أي تغيير.']],
    ] },
  },
};
