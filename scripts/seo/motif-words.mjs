// What a card picture shows, in every site language — used to write image descriptions (alt text).
// One line per motif: key|ko|en|ja|zh|es|vi|pt|id|fr|th|hi|tw   (motifs per picture: src/data/imageMotifs.json)
export const MOTIF_LANGS = ['ko', 'en', 'ja', 'zh', 'es', 'vi', 'pt', 'id', 'fr', 'th', 'hi', 'tw', 'de', 'it', 'ru', 'tr', 'ms', 'fil', 'bn', 'ar'];
const TABLE = `
apple|사과|apples|りんご|苹果|manzanas|táo|maçãs|apel|pommes|แอปเปิล|सेब|蘋果|Äpfel|mele|яблоки|elmalar|epal|mga mansanas|আপেল|تفاح
aurora|오로라|northern lights|オーロラ|极光|aurora boreal|cực quang|aurora boreal|aurora|aurore boréale|แสงเหนือ|ध्रुवीय ज्योति|極光|Polarlichter|aurora boreale|северное сияние|kuzey ışıkları|aurora borealis|northern lights|মেরুজ্যোতি|الشفق القطبي
autumn-leaves|단풍잎|autumn leaves|紅葉|秋叶|hojas de otoño|lá mùa thu|folhas de outono|daun musim gugur|feuilles d’automne|ใบไม้เปลี่ยนสี|पतझड़ के पत्ते|秋葉|Herbstlaub|foglie autunnali|осенние листья|sonbahar yaprakları|daun musim luruh|mga dahong taglagas|শরতের পাতা|أوراق الخريف
baby-blocks|아기 블록|baby blocks|積み木|积木|bloques de bebé|khối gỗ cho bé|blocos de bebê|balok mainan bayi|cubes de bébé|บล็อกของเล่นเด็ก|बच्चों के ब्लॉक|積木|Bauklötze|cubi per bambini|детские кубики|bebek blokları|blok bayi|mga baby block|বেবি ব্লক|مكعبات الأطفال
baby-shoes|아기 신발|baby shoes|ベビーシューズ|婴儿鞋|zapatitos de bebé|giày em bé|sapatinhos de bebê|sepatu bayi|chaussons de bébé|รองเท้าเด็ก|बच्चे के जूते|嬰兒鞋|Babyschuhe|scarpine da neonato|пинетки|bebek patikleri|kasut bayi|mga sapatos ng sanggol|শিশুর জুতা|أحذية أطفال
balloons|풍선|balloons|風船|气球|globos|bóng bay|balões|balon|ballons|ลูกโป่ง|गुब्बारे|氣球|Luftballons|palloncini|воздушные шары|balonlar|belon|mga lobo|বেলুন|بالونات
bamboo|대나무|bamboo|竹林|竹子|bambú|tre|bambu|bambu|bambou|ไผ่|बाँस|竹子|Bambus|bambù|бамбук|bambu|buluh|kawayan|বাঁশ|الخيزران
basket|바구니|a basket|かご|篮子|una cesta|giỏ|uma cesta|keranjang|un panier|ตะกร้า|टोकरी|籃子|ein Korb|un cesto|корзина|bir sepet|sebuah bakul|isang basket|একটি ঝুড়ি|سلة
beach|해변|a beach|ビーチ|海滩|una playa|bãi biển|uma praia|pantai|une plage|ชายหาด|समुद्र तट|海灘|ein Strand|una spiaggia|пляж|bir plaj|sebuah pantai|isang dalampasigan|একটি সমুদ্রসৈকত|شاطئ
bells|종|bells|ベル|铃铛|campanas|chuông|sinos|lonceng|cloches|ระฆัง|घंटियाँ|鈴鐺|Glocken|campane|колокольчики|çanlar|loceng|mga kampana|ঘণ্টা|أجراس
bench|벤치|a bench|ベンチ|长椅|un banco|ghế dài|um banco|bangku|un banc|ม้านั่ง|बेंच|長椅|eine Bank|una panchina|скамейка|bir bank|sebuah bangku|isang bangko|একটি বেঞ্চ|مقعد
bicycles|자전거|bicycles|自転車|自行车|bicicletas|xe đạp|bicicletas|sepeda|vélos|จักรยาน|साइकिलें|腳踏車|Fahrräder|biciclette|велосипеды|bisikletler|basikal|mga bisikleta|সাইকেল|دراجات
birds|새|birds|鳥|小鸟|pájaros|chim|pássaros|burung|oiseaux|นก|पक्षी|小鳥|Vögel|uccelli|птицы|kuşlar|burung|mga ibon|পাখি|طيور
blackboard|칠판|a blackboard|黒板|黑板|una pizarra|bảng đen|um quadro-negro|papan tulis|un tableau noir|กระดานดำ|ब्लैकबोर्ड|黑板|eine Tafel|una lavagna|школьная доска|bir kara tahta|sebuah papan hitam|isang pisara|একটি ব্ল্যাকবোর্ড|سبورة
bonfire|모닥불|a bonfire|かがり火|篝火|una hoguera|đống lửa|uma fogueira|api unggun|un feu de joie|กองไฟ|अलाव|篝火|ein Feuer|un falò|костёр|bir şenlik ateşi|unggun api|isang siga|আগুনের কুণ্ড|نار احتفالية
books|책|books|本|书本|libros|sách|livros|buku|livres|หนังสือ|किताबें|書本|Bücher|libri|книги|kitaplar|buku|mga aklat|বই|كتب
bouquet|꽃다발|a bouquet|花束|花束|un ramo de flores|bó hoa|um buquê|buket bunga|un bouquet|ช่อดอกไม้|गुलदस्ता|花束|ein Blumenstrauß|un mazzo di fiori|букет|bir buket|sejambak bunga|isang bouquet|একটি ফুলের তোড়া|باقة ورد
breakfast|아침 식사|breakfast|朝食|早餐|desayuno|bữa sáng|café da manhã|sarapan|petit-déjeuner|อาหารเช้า|नाश्ता|早餐|Frühstück|colazione|завтрак|kahvaltı|sarapan|almusal|সকালের নাস্তা|فطور
bubbles|비눗방울|bubbles|シャボン玉|泡泡|burbujas|bong bóng xà phòng|bolhas de sabão|gelembung sabun|bulles|ฟองสบู่|बुलबुले|泡泡|Seifenblasen|bolle di sapone|мыльные пузыри|sabun köpükleri|buih sabun|mga bula|সাবানের বুদবুদ|فقاعات الصابون
bunting|깃발 장식|bunting flags|ガーランド旗|彩旗|banderines|cờ trang trí|bandeirinhas|bendera hias|fanions|ธงประดับ|झंडियाँ|彩旗|Wimpelketten|ghirlande di bandierine|гирлянды из флажков|flama süsleri|bendera hias|mga banderitas|পতাকার মালা|أعلام زينة
butterflies|나비|butterflies|蝶|蝴蝶|mariposas|bướm|borboletas|kupu-kupu|papillons|ผีเสื้อ|तितलियाँ|蝴蝶|Schmetterlinge|farfalle|бабочки|kelebekler|rama-rama|mga paru-paro|প্রজাপতি|فراشات
cake|케이크|a cake|ケーキ|蛋糕|un pastel|bánh kem|um bolo|kue|un gâteau|เค้ก|केक|蛋糕|ein Kuchen|una torta|торт|bir pasta|sebiji kek|isang cake|একটি কেক|كعكة
campfire|모닥불|a campfire|たき火|篝火|una fogata|lửa trại|uma fogueira|api unggun|un feu de camp|กองไฟ|अलाव|營火|ein Lagerfeuer|un falò|костёр|bir kamp ateşi|unggun api|isang siga|একটি ক্যাম্পফায়ার|نار مخيم
camping|캠핑 텐트|a camping tent|キャンプのテント|露营帐篷|una tienda de campaña|lều cắm trại|uma barraca de acampamento|tenda kemah|une tente|เต็นท์แคมป์ปิ้ง|कैंपिंग टेंट|露營帳篷|ein Campingzelt|una tenda da campeggio|палатка|bir kamp çadırı|sebuah khemah perkhemahan|isang tolda sa kamping|একটি ক্যাম্পিং তাঁবু|خيمة تخييم
candles|촛불|candles|キャンドル|蜡烛|velas|nến|velas|lilin|bougies|เทียน|मोमबत्तियाँ|蠟燭|Kerzen|candele|свечи|mumlar|lilin|mga kandila|মোমবাতি|شموع
candy-cane|사탕 지팡이|candy canes|キャンディケイン|拐杖糖|bastones de caramelo|kẹo gậy|bengalas de doce|permen tongkat|sucres d’orge|ลูกอมไม้เท้า|कैंडी केन|拐杖糖|Zuckerstangen|bastoncini di zucchero|леденцовые трости|şeker bastonlar|gula-gula tongkat|mga candy cane|ক্যান্ডি কেন|عصي الحلوى
carnations|카네이션|carnations|カーネーション|康乃馨|claveles|hoa cẩm chướng|cravos|bunga anyelir|œillets|ดอกคาร์เนชัน|कार्नेशन फूल|康乃馨|Nelken|garofani|гвоздики|karanfiller|bunga carnation|mga carnation|কার্নেশন|قرنفل
cat|고양이|a cat|猫|猫咪|un gato|mèo|um gato|kucing|un chat|แมว|बिल्ली|貓咪|eine Katze|un gatto|кот|bir kedi|seekor kucing|isang pusa|একটি বিড়াল|قطة
champagne|샴페인|champagne|シャンパン|香槟|champán|sâm panh|champanhe|sampanye|champagne|แชมเปญ|शैंपेन|香檳|Champagner|champagne|шампанское|şampanya|sampanye|champagne|শ্যাম্পেন|شمبانيا
cherry-blossoms|벚꽃|cherry blossoms|桜|樱花|flores de cerezo|hoa anh đào|flores de cerejeira|bunga sakura|fleurs de cerisier|ดอกซากุระ|चेरी के फूल|櫻花|Kirschblüten|fiori di ciliegio|цветы сакуры|kiraz çiçekleri|bunga sakura|mga bulaklak ng sakura|চেরি ফুল|أزهار الكرز
chestnuts|밤|chestnuts|栗|栗子|castañas|hạt dẻ|castanhas|kastanye|châtaignes|เกาลัด|शाहबलूत|栗子|Kastanien|castagne|каштаны|kestaneler|buah berangan|mga kastanyas|চেস্টনাট|كستناء
chocolates|초콜릿|chocolates|チョコレート|巧克力|bombones|sô-cô-la|chocolates|cokelat|chocolats|ช็อกโกแลต|चॉकलेट|巧克力|Pralinen|cioccolatini|шоколадные конфеты|çikolatalar|coklat|mga tsokolate|চকলেট|شوكولاتة
christmas-gifts|크리스마스 선물|Christmas presents|クリスマスプレゼント|圣诞礼物|regalos de Navidad|quà Giáng sinh|presentes de Natal|kado Natal|cadeaux de Noël|ของขวัญคริสต์มาส|क्रिसमस उपहार|聖誕禮物|Weihnachtsgeschenke|regali di Natale|рождественские подарки|Noel hediyeleri|hadiah Krismas|mga regalo sa Pasko|বড়দিনের উপহার|هدايا الميلاد
christmas-ornaments|크리스마스 장식|Christmas ornaments|クリスマスオーナメント|圣诞装饰|adornos navideños|đồ trang trí Giáng sinh|enfeites de Natal|hiasan Natal|décorations de Noël|ของตกแต่งคริสต์มาส|क्रिसमस सजावट|聖誕裝飾|Weihnachtsschmuck|decorazioni natalizie|ёлочные игрушки|Noel süsleri|hiasan Krismas|mga palamuti sa Pasko|বড়দিনের সাজসজ্জা|زينة الميلاد
christmas-stockings|크리스마스 양말|Christmas stockings|クリスマスの靴下|圣诞袜|calcetines navideños|tất Giáng sinh|meias de Natal|kaus kaki Natal|chaussettes de Noël|ถุงเท้าคริสต์มาส|क्रिसमस मोज़े|聖誕襪|Weihnachtsstrümpfe|calze di Natale|рождественские носки|Noel çorapları|stoking Krismas|mga medyas sa Pasko|বড়দিনের মোজা|جوارب الميلاد
christmas-tree|크리스마스트리|a Christmas tree|クリスマスツリー|圣诞树|un árbol de Navidad|cây thông Noel|uma árvore de Natal|pohon Natal|un sapin de Noël|ต้นคริสต์มาส|क्रिसमस ट्री|聖誕樹|ein Weihnachtsbaum|un albero di Natale|новогодняя ёлка|bir Noel ağacı|sebatang pokok Krismas|isang Christmas tree|একটি বড়দিনের গাছ|شجرة ميلاد
christmas-wreath|크리스마스 리스|a Christmas wreath|クリスマスリース|圣诞花环|una corona navideña|vòng hoa Giáng sinh|uma guirlanda de Natal|karangan Natal|une couronne de Noël|พวงหรีดคริสต์มาส|क्रिसमस माला|聖誕花圈|ein Weihnachtskranz|una ghirlanda natalizia|рождественский венок|bir Noel çelengi|sebuah kalungan Krismas|isang koronang pamasko|একটি বড়দিনের মালা|إكليل الميلاد
city|도시|a city|街並み|城市|una ciudad|thành phố|uma cidade|kota|une ville|เมือง|शहर|城市|eine Stadt|una città|город|bir şehir|sebuah bandar|isang lungsod|একটি শহর|مدينة
clouds|구름|clouds|雲|白云|nubes|mây|nuvens|awan|nuages|เมฆ|बादल|白雲|Wolken|nuvole|облака|bulutlar|awan|mga ulap|মেঘ|غيوم
clover|클로버|clover|クローバー|四叶草|tréboles|cỏ ba lá|trevos|semanggi|trèfles|โคลเวอร์|तिपतिया घास|四葉草|Klee|trifoglio|клевер|yonca|semanggi|klouber|ক্লোভার|البرسيم
coffee|커피|coffee|コーヒー|咖啡|café|cà phê|café|kopi|café|กาแฟ|कॉफ़ी|咖啡|Kaffee|caffè|кофе|kahve|kopi|kape|কফি|قهوة
colored-powder|색 가루|colored powder|色の粉|彩色粉末|polvos de colores|bột màu|pó colorido|bubuk warna|poudres colorées|ผงสี|रंग-गुलाल|彩色粉末|Farbpulver|polvere colorata|цветной порошок|renkli toz|serbuk berwarna|may kulay na pulbos|রঙিন গুঁড়া|مسحوق ملوّن
confetti|색종이 조각|confetti|紙吹雪|彩纸|confeti|hoa giấy|confete|konfeti|confettis|กระดาษสี|कंफ़ेटी|彩紙|Konfetti|coriandoli|конфетти|konfeti|konfeti|confetti|কনফেটি|قصاصات ملوّنة
cookies|쿠키|cookies|クッキー|饼干|galletas|bánh quy|biscoitos|kue kering|biscuits|คุกกี้|कुकीज़|餅乾|Kekse|biscotti|печенье|kurabiyeler|biskut|mga cookie|কুকি|بسكويت
cosmos|코스모스|cosmos flowers|コスモス|波斯菊|flores de cosmos|hoa cánh bướm|flores cosmos|bunga kosmos|cosmos en fleurs|ดอกคอสมอส|कॉसमॉस फूल|波斯菊|Kosmeen|fiori di cosmea|цветы космеи|kozmos çiçekleri|bunga kosmos|mga bulaklak ng cosmos|কসমস ফুল|أزهار الكوزموس
cottage|오두막|a cottage|小さな家|小屋|una casita|ngôi nhà nhỏ|um chalé|pondok|un cottage|กระท่อม|झोपड़ी|小屋|ein Häuschen|una casetta|домик|bir kulübe|sebuah pondok|isang munting bahay|একটি কুটির|كوخ
cows|꾸민 소|decorated cows|飾られた牛|装饰的牛|vacas adornadas|bò được trang trí|vacas enfeitadas|sapi berhias|vaches décorées|วัวประดับ|सजी हुई गायें|裝飾的牛|geschmückte Kühe|mucche decorate|наряженные коровы|süslenmiş inekler|lembu berhias|mga pinalamutiang baka|সাজানো গরু|أبقار مزيّنة
cranes|두루미|cranes|鶴|仙鹤|grullas|chim hạc|grous|burung bangau|grues|นกกระเรียน|सारस|仙鶴|Kraniche|gru|журавли|turnalar|burung bangau|mga tagak|সারস|طيور الكركي
crescent-moon|초승달|a crescent moon|三日月|新月|una luna creciente|trăng lưỡi liềm|uma lua crescente|bulan sabit|un croissant de lune|พระจันทร์เสี้ยว|अर्धचंद्र|新月|eine Mondsichel|una luna crescente|месяц|bir hilal|bulan sabit|isang gasuklay na buwan|একটি অর্ধচন্দ্র|هلال
crib|아기 침대|a crib|ベビーベッド|婴儿床|una cuna|nôi em bé|um berço|boks bayi|un berceau|เปลเด็ก|पालना|嬰兒床|ein Kinderbett|una culla|детская кроватка|bir beşik|sebuah katil bayi|isang kuna|একটি শিশুর দোলনা|سرير أطفال
cupcakes|컵케이크|cupcakes|カップケーキ|纸杯蛋糕|cupcakes|bánh cupcake|cupcakes|kue mangkuk|cupcakes|คัพเค้ก|कपकेक|杯子蛋糕|Cupcakes|cupcake|капкейки|kek tartları|kek cawan|mga cupcake|কাপকেক|كب كيك
daisies|데이지|daisies|デイジー|雏菊|margaritas|hoa cúc|margaridas|bunga aster|marguerites|ดอกเดซี่|डेज़ी फूल|雛菊|Gänseblümchen|margherite|ромашки|papatyalar|bunga daisi|mga daisy|ডেইজি|أقحوان
dandiya|단디야 막대|dandiya sticks|ダンディヤの棒|丹迪亚舞棍|palos de dandiya|gậy dandiya|bastões de dandiya|tongkat dandiya|bâtons de dandiya|ไม้ดันดิยา|डांडिया|丹迪亞舞棍|Dandiya-Stäbe|bastoncini dandiya|палочки дандия|dandiya çubukları|batang dandiya|mga tungkod ng dandiya|ডান্ডিয়ার কাঠি|عصي الدانديا
dates|대추야자|dates|デーツ|椰枣|dátiles|chà là|tâmaras|kurma|dattes|อินทผลัม|खजूर|椰棗|Datteln|datteri|финики|hurmalar|kurma|mga dates|খেজুর|تمر
desert|사막|a desert|砂漠|沙漠|un desierto|sa mạc|um deserto|gurun|un désert|ทะเลทราย|रेगिस्तान|沙漠|eine Wüste|un deserto|пустыня|bir çöl|sebuah gurun|isang disyerto|একটি মরুভূমি|صحراء
diyas|디야 등잔|diya oil lamps|ディヤのランプ|迪亚油灯|lámparas diya|đèn dầu diya|lamparinas diya|lampu minyak diya|lampes à huile diya|ตะเกียงดิยา|दीये|迪亞油燈|Diya-Öllampen|lampade a olio diya|масляные лампы дия|diya yağ lambaları|pelita minyak diya|mga diya na ilawan|দিয়া প্রদীপ|مصابيح ديا الزيتية
door|문|a door|扉|门|una puerta|cánh cửa|uma porta|pintu|une porte|ประตู|दरवाज़ा|門|eine Tür|una porta|дверь|bir kapı|sebuah pintu|isang pinto|একটি দরজা|باب
doves|비둘기|doves|ハト|鸽子|palomas|chim bồ câu|pombas|burung merpati|colombes|นกพิราบ|कबूतर|鴿子|Tauben|colombe|голуби|güvercinler|burung merpati|mga kalapati|কবুতর|حمام
eagle|독수리|an eagle|ワシ|雄鹰|un águila|đại bàng|uma águia|elang|un aigle|นกอินทรี|बाज़|雄鷹|ein Adler|un’aquila|орёл|bir kartal|seekor helang|isang agila|একটি ঈগল|نسر
evening|저녁 풍경|an evening view|夕暮れ|傍晚|un atardecer|cảnh chiều tà|um entardecer|suasana senja|un soir|ยามเย็น|शाम का दृश्य|傍晚|ein Abendpanorama|una vista serale|вечерний пейзаж|bir akşam manzarası|pemandangan petang|isang tanawin sa gabi|একটি সন্ধ্যার দৃশ্য|منظر مسائي
feast|명절 음식|a festive meal|ごちそう|盛宴|un banquete|bữa tiệc|um banquete|hidangan pesta|un festin|อาหารเทศกาล|दावत|盛宴|ein festliches Essen|un pasto di festa|праздничный стол|bir şölen yemeği|jamuan perayaan|isang handaan|একটি উৎসবের ভোজ|وليمة احتفالية
field|들판|a field|野原|田野|un campo|cánh đồng|um campo|ladang|un champ|ทุ่งนา|खेत|田野|ein Feld|un campo|поле|bir tarla|sebuah padang|isang bukid|একটি মাঠ|حقل
fireplace|벽난로|a fireplace|暖炉|壁炉|una chimenea|lò sưởi|uma lareira|perapian|une cheminée|เตาผิง|अंगीठी|壁爐|ein Kamin|un camino|камин|bir şömine|sebuah pendiangan|isang pugon|একটি অগ্নিকুণ্ড|مدفأة
fireworks|불꽃놀이|fireworks|花火|烟花|fuegos artificiales|pháo hoa|fogos de artifício|kembang api|feux d’artifice|พลุ|आतिशबाज़ी|煙火|ein Feuerwerk|fuochi d’artificio|фейерверк|havai fişekler|bunga api|mga paputok|আতশবাজি|ألعاب نارية
flower-pots|화분|flower pots|植木鉢|花盆|macetas|chậu hoa|vasos de flores|pot bunga|pots de fleurs|กระถางดอกไม้|गमले|花盆|Blumentöpfe|vasi di fiori|цветочные горшки|çiçek saksıları|pasu bunga|mga paso ng halaman|ফুলের টব|أصص زهور
flowers|꽃|flowers|花|鲜花|flores|hoa|flores|bunga|fleurs|ดอกไม้|फूल|鮮花|Blumen|fiori|цветы|çiçekler|bunga|mga bulaklak|ফুল|زهور
forest|숲|a forest|森|森林|un bosque|khu rừng|uma floresta|hutan|une forêt|ป่า|जंगल|森林|ein Wald|una foresta|лес|bir orman|sebuah hutan|isang kagubatan|একটি বন|غابة
forsythia|개나리|forsythia|レンギョウ|连翘|forsitia|hoa mai vàng|forsítia|bunga forsythia|forsythia|ดอกฟอร์ไซเทีย|फ़ोर्सिथिया|連翹|Forsythien|forsizia|форзиция|forsitya|forsythia|forsythia|ফরসিথিয়া|الفورسيثيا
fort|성곽|a fort|城塞|古堡|un fuerte|pháo đài|um forte|benteng|un fort|ป้อมปราการ|किला|古堡|ein Fort|un forte|крепость|bir kale|sebuah kubu|isang kuta|একটি দুর্গ|حصن
fountain|분수|a fountain|噴水|喷泉|una fuente|đài phun nước|uma fonte|air mancur|une fontaine|น้ำพุ|फव्वारा|噴泉|ein Brunnen|una fontana|фонтан|bir çeşme|sebuah air pancut|isang bukal|একটি ফোয়ারা|نافورة
fruit|과일|fruit|果物|水果|fruta|trái cây|frutas|buah-buahan|fruits|ผลไม้|फल|水果|Obst|frutta|фрукты|meyve|buah-buahan|mga prutas|ফল|فواكه
full-moon|보름달|a full moon|満月|满月|una luna llena|trăng tròn|uma lua cheia|bulan purnama|une pleine lune|พระจันทร์เต็มดวง|पूर्णिमा का चाँद|滿月|ein Vollmond|una luna piena|полная луна|dolunay|bulan purnama|isang kabilugan ng buwan|একটি পূর্ণিমার চাঁদ|بدر
ganesha|가네샤|Lord Ganesha|ガネーシャ|象头神|el dios Ganesha|thần Ganesha|o deus Ganesha|Dewa Ganesha|le dieu Ganesh|พระพิฆเนศ|भगवान गणेश|象頭神|Lord Ganesha|il dio Ganesha|бог Ганеша|Tanrı Ganeşa|Dewa Ganesha|si Lord Ganesha|গণেশ দেবতা|الإله غانيشا
garba-pot|가르바 항아리|a garba pot|ガルバの壺|加尔巴陶罐|una vasija garba|bình garba|um pote garba|pot garba|un pot garba|หม้อการ์บา|गरबा मटकी|加爾巴陶罐|ein Garba-Topf|una pentola garba|горшок для гарбы|bir garba küpü|sebuah periuk garba|isang garba pot|একটি গারবা পাত্র|وعاء غاربا
garden|정원|a garden|庭|花园|un jardín|khu vườn|um jardim|taman|un jardin|สวน|बगीचा|花園|ein Garten|un giardino|сад|bir bahçe|sebuah taman|isang hardin|একটি বাগান|حديقة
garland|꽃줄|a garland|花飾り|花环|una guirnalda|dây hoa|uma guirlanda|untaian bunga|une guirlande|มาลัย|माला|花環|eine Girlande|una ghirlanda|гирлянда|bir çelenk|sebuah kalungan bunga|isang kuwintas na bulaklak|একটি ফুলের মালা|إكليل زهور
gift|선물|a gift|プレゼント|礼物|un regalo|món quà|um presente|hadiah|un cadeau|ของขวัญ|उपहार|禮物|ein Geschenk|un regalo|подарок|bir hediye|sebuah hadiah|isang regalo|একটি উপহার|هدية
gingerbread-houses|진저브레드 하우스|gingerbread houses|ジンジャーブレッドハウス|姜饼屋|casitas de jengibre|nhà bánh gừng|casinhas de gengibre|rumah roti jahe|maisons en pain d’épices|บ้านขนมปังขิง|जिंजरब्रेड घर|薑餅屋|Lebkuchenhäuser|casette di pan di zenzero|пряничные домики|zencefilli kurabiye evleri|rumah roti halia|mga bahay na gingerbread|জিঞ্জারব্রেড ঘর|بيوت خبز الزنجبيل
goat|양|a goat|羊|羊|una cabra|chú dê|uma cabra|kambing|une chèvre|แพะ|बकरी|羊|eine Ziege|una capra|коза|bir keçi|seekor kambing|isang kambing|একটি ছাগল|ماعز
hammock|해먹|a hammock|ハンモック|吊床|una hamaca|võng|uma rede|tempat tidur gantung|un hamac|เปลญวน|झूला|吊床|eine Hängematte|un’amaca|гамак|bir hamak|sebuah buaian jaring|isang duyan|একটি হ্যামক|أرجوحة شبكية
hanok|한옥|a hanok house|韓屋|韩屋|una casa hanok|nhà hanok|uma casa hanok|rumah hanok|une maison hanok|บ้านฮันอก|हानोक घर|韓屋|ein Hanok-Haus|una casa hanok|дом ханок|bir hanok evi|sebuah rumah hanok|isang bahay na hanok|একটি হানোক ঘর|بيت هانوك
harvest|수확|a harvest|収穫|丰收|una cosecha|mùa gặt|uma colheita|panen|une récolte|การเก็บเกี่ยว|फसल|豐收|eine Ernte|un raccolto|урожай|bir hasat|hasil tuaian|isang ani|ফসল তোলা|حصاد
heart-balloons|하트 풍선|heart balloons|ハートの風船|心形气球|globos de corazón|bóng bay trái tim|balões de coração|balon hati|ballons en forme de cœur|ลูกโป่งหัวใจ|दिल वाले गुब्बारे|心形氣球|Herzluftballons|palloncini a cuore|шарики-сердечки|kalpli balonlar|belon berbentuk hati|mga lobong puso|হৃদয় আকৃতির বেলুন|بالونات على شكل قلب
hearts|하트|hearts|ハート|爱心|corazones|trái tim|corações|hati|cœurs|หัวใจ|दिल|愛心|Herzen|cuori|сердечки|kalpler|hati|mga puso|হৃদয়|قلوب
herbs|허브|herbs|ハーブ|香草|hierbas|thảo mộc|ervas|tanaman herbal|herbes|สมุนไพร|जड़ी-बूटियाँ|香草|Kräuter|erbe aromatiche|травы|otlar|herba|mga halamang gamot|ভেষজ|أعشاب
hibiscus|히비스커스|hibiscus|ハイビスカス|扶桑花|hibiscos|hoa dâm bụt|hibiscos|kembang sepatu|hibiscus|ดอกชบา|गुड़हल|扶桑花|Hibiskus|ibisco|гибискус|ebegümeci|bunga raya|gumamela|জবা|الكركديه
hills|언덕|hills|丘|山丘|colinas|đồi|colinas|bukit|collines|เนินเขา|पहाड़ियाँ|山丘|Hügel|colline|холмы|tepeler|bukit-bukau|mga burol|পাহাড়|تلال
holi|홀리 축제 거리|a Holi street festival|ホーリー祭の通り|洒红节街道|una calle en Holi|đường phố lễ Holi|uma rua em festa de Holi|jalan festival Holi|une rue en fête de Holi|ถนนเทศกาลโฮลี|होली का उत्सव|灑紅節街道|ein Holi-Straßenfest|una festa di strada di Holi|уличный праздник Холи|bir Holi sokak festivali|sebuah pesta jalanan Holi|isang street festival ng Holi|একটি হোলি রাস্তার উৎসব|مهرجان هولي في الشارع
holly|호랑가시나무|holly|ヒイラギ|冬青|acebo|cây nhựa ruồi|azevinho|daun holly|houx|ใบฮอลลี่|होली की पत्तियाँ|冬青|Stechpalme|agrifoglio|падуб|kristal çiçeği|holly|holly|হলি|الهولي
horseshoe|말굽|a horseshoe|馬蹄|马蹄铁|una herradura|móng ngựa|uma ferradura|tapal kuda|un fer à cheval|เกือกม้า|घोड़े की नाल|馬蹄鐵|ein Hufeisen|un ferro di cavallo|подкова|bir at nalı|sebuah ladam kuda|isang horseshoe|একটি ঘোড়ার নাল|حدوة حصان
hot-air-balloons|열기구|hot-air balloons|熱気球|热气球|globos aerostáticos|khinh khí cầu|balões de ar quente|balon udara|montgolfières|บอลลูนลมร้อน|गर्म हवा के गुब्बारे|熱氣球|Heißluftballons|mongolfiere|воздушные шары-аэростаты|sıcak hava balonları|belon udara panas|mga hot-air balloon|গরম বাতাসের বেলুন|مناطيد
hot-chocolate|핫초코|hot chocolate|ホットチョコレート|热可可|chocolate caliente|sô-cô-la nóng|chocolate quente|cokelat panas|chocolat chaud|โกโก้ร้อน|हॉट चॉकलेट|熱可可|heiße Schokolade|cioccolata calda|горячий шоколад|sıcak çikolata|coklat panas|mainit na tsokolate|গরম চকলেট|شوكولاتة ساخنة
hydrangeas|수국|hydrangeas|紫陽花|绣球花|hortensias|hoa cẩm tú cầu|hortênsias|bunga hortensia|hortensias|ดอกไฮเดรนเยีย|हाइड्रेंजिया|繡球花|Hortensien|ortensie|гортензии|ortancalar|bunga hydrangea|mga hydrangea|হাইড্রেনজিয়া|الهيدرانجيا
ice-cream|아이스크림|ice cream|アイスクリーム|冰淇淋|helado|kem|sorvete|es krim|glaces|ไอศกรีม|आइसक्रीम|冰淇淋|Eiscreme|gelato|мороженое|dondurma|aiskrim|sorbetes|আইসক্রিম|بوظة
india-gate|인도 문|India Gate|インド門|印度门|la Puerta de la India|Cổng Ấn Độ|a Porta da Índia|Gerbang India|la porte de l’Inde|ประตูอินเดีย|इंडिया गेट|印度門|India Gate|l’India Gate|Ворота Индии|Hindistan Kapısı|Pintu Gerbang India|ang India Gate|ইন্ডিয়া গেট|بوابة الهند
indian-flag|인도 국기|the Indian flag|インド国旗|印度国旗|la bandera de la India|quốc kỳ Ấn Độ|a bandeira da Índia|bendera India|le drapeau indien|ธงชาติอินเดีย|भारतीय तिरंगा|印度國旗|die indische Flagge|la bandiera indiana|флаг Индии|Hindistan bayrağı|bendera India|ang bandila ng India|ভারতের পতাকা|العلم الهندي
kalash|칼라쉬 항아리|a kalash pot|カラシュの壺|圣水壶|un kalash|bình kalash|um kalash|kendi kalash|un kalash|หม้อกาลาศ|कलश|聖水壺|ein Kalash-Gefäß|un vaso kalash|сосуд калаш|bir kalaş küpü|sebuah periuk kalash|isang kalash na palayok|একটি কলস|وعاء كالاش
kites|연|kites|凧|风筝|cometas|diều|pipas|layang-layang|cerfs-volants|ว่าว|पतंगें|風箏|Drachen|aquiloni|воздушные змеи|uçurtmalar|layang-layang|mga saranggola|ঘুড়ি|طائرات ورقية
koi|잉어|koi fish|鯉|锦鲤|peces koi|cá koi|carpas koi|ikan koi|carpes koï|ปลาคาร์ป|कोई मछली|錦鯉|Koi-Fische|pesci koi|рыбки кои|koi balıkları|ikan koi|mga isdang koi|কই মাছ|أسماك الكوي
korean-food|한식 상차림|a Korean meal|韓国料理|韩式餐桌|comida coreana|món ăn Hàn Quốc|comida coreana|hidangan Korea|un repas coréen|อาหารเกาหลี|कोरियाई भोजन|韓式餐桌|ein koreanisches Essen|un pasto coreano|корейская трапеза|bir Kore yemeği|hidangan Korea|isang pagkaing Koreano|একটি কোরীয় খাবার|وجبة كورية
lake|호수|a lake|湖|湖泊|un lago|hồ nước|um lago|danau|un lac|ทะเลสาบ|झील|湖泊|ein See|un lago|озеро|bir göl|sebuah tasik|isang lawa|একটি হ্রদ|بحيرة
lanterns|등불|lanterns|ランタン|灯笼|faroles|đèn lồng|lanternas|lentera|lanternes|โคมไฟ|लालटेन|燈籠|Laternen|lanterne|фонарики|fenerler|tanglung|mga parol|লণ্ঠন|فوانيس
laurel-wreath|월계관|a laurel wreath|月桂冠|月桂花环|una corona de laurel|vòng nguyệt quế|uma coroa de louros|mahkota daun salam|une couronne de laurier|มงกุฎใบลอเรล|लॉरेल माला|月桂花環|ein Lorbeerkranz|una corona d’alloro|лавровый венок|bir defne çelengi|sebuah kalungan laurel|isang koronang laurel|একটি লরেল মুকুট|إكليل غار
lavender|라벤더|lavender|ラベンダー|薰衣草|lavanda|hoa oải hương|lavanda|lavender|lavande|ลาเวนเดอร์|लैवेंडर|薰衣草|Lavendel|lavanda|лаванда|lavanta|lavender|lavender|ল্যাভেন্ডার|لافندر
leaves|나뭇잎|leaves|葉っぱ|树叶|hojas|lá cây|folhas|dedaunan|feuilles|ใบไม้|पत्तियाँ|樹葉|Blätter|foglie|листья|yapraklar|daun|mga dahon|পাতা|أوراق شجر
lemon|레몬|lemons|レモン|柠檬|limones|chanh|limões|lemon|citrons|มะนาว|नींबू|檸檬|Zitronen|limoni|лимоны|limonlar|limau|mga limon|লেবু|ليمون
lemonade|레모네이드|lemonade|レモネード|柠檬水|limonada|nước chanh|limonada|limun|limonade|น้ำมะนาว|नींबू पानी|檸檬水|Limonade|limonata|лимонад|limonata|air limau|limonada|লেবুর শরবত|عصير ليمون
letter|편지|a letter|手紙|信件|una carta|lá thư|uma carta|surat|une lettre|จดหมาย|पत्र|信件|ein Brief|una lettera|письмо|bir mektup|sepucuk surat|isang liham|একটি চিঠি|رسالة
lighthouse|등대|a lighthouse|灯台|灯塔|un faro|ngọn hải đăng|um farol|mercusuar|un phare|ประภาคาร|प्रकाश स्तंभ|燈塔|ein Leuchtturm|un faro|маяк|bir deniz feneri|sebuah rumah api|isang parola|একটি বাতিঘর|منارة
lights|불빛|lights|灯り|灯光|luces|ánh đèn|luzes|lampu|lumières|แสงไฟ|रोशनी|燈光|Lichter|luci|огни|ışıklar|lampu|mga ilaw|আলো|أضواء
lion|사자|a lion|ライオン|狮子|un león|sư tử|um leão|singa|un lion|สิงโต|शेर|獅子|ein Löwe|un leone|лев|bir aslan|seekor singa|isang leon|একটি সিংহ|أسد
lotus|연꽃|lotus flowers|蓮の花|莲花|flores de loto|hoa sen|flores de lótus|bunga teratai|fleurs de lotus|ดอกบัว|कमल|蓮花|Lotusblüten|fiori di loto|цветы лотоса|nilüfer çiçekleri|bunga teratai|mga bulaklak ng lotus|পদ্মফুল|أزهار اللوتس
lucky-pouch|복주머니|a lucky pouch|福袋|福袋|una bolsa de la suerte|túi phúc|uma bolsinha da sorte|kantong keberuntungan|une bourse porte-bonheur|ถุงนำโชค|शुभ पोटली|福袋|ein Glücksbeutel|un sacchetto portafortuna|мешочек на удачу|bir şans kesesi|sebuah kantung bertuah|isang suwerteng supot|একটি ভাগ্যের থলি|كيس الحظ
macarons|마카롱|macarons|マカロン|马卡龙|macarons|bánh macaron|macarons|makaron|macarons|มาการง|मैकरॉन|馬卡龍|Macarons|macaron|макаруны|makaronlar|macaron|mga macaron|ম্যাকারন|ماكرون
magpies|까치|magpies|カササギ|喜鹊|urracas|chim khách|pegas|burung murai|pies|นกกางเขน|मैगपाई पक्षी|喜鵲|Elstern|gazze|сороки|saksağanlar|burung magpie|mga magpie|দোয়েল|العقعق
maple-leaves|단풍잎|maple leaves|もみじ|枫叶|hojas de arce|lá phong|folhas de bordo|daun maple|feuilles d’érable|ใบเมเปิล|मेपल के पत्ते|楓葉|Ahornblätter|foglie d’acero|кленовые листья|akçaağaç yaprakları|daun maple|mga dahon ng maple|ম্যাপল পাতা|أوراق القيقب
marigolds|금잔화|marigolds|マリーゴールド|万寿菊|caléndulas|hoa cúc vạn thọ|cravos-de-defunto|bunga marigold|œillets d’Inde|ดาวเรือง|गेंदे के फूल|萬壽菊|Ringelblumen|calendule|бархатцы|kadife çiçekleri|bunga marigold|mga marigold|গাঁদা ফুল|زهور القطيفة
meadow|초원|a meadow|草原|草地|un prado|đồng cỏ|um prado|padang rumput|une prairie|ทุ่งหญ้า|घास का मैदान|草地|eine Wiese|un prato|луг|bir çayır|sebuah padang rumput|isang parang|একটি তৃণভূমি|مرج
milk|우유|milk|ミルク|牛奶|leche|sữa|leite|susu|lait|นม|दूध|牛奶|Milch|latte|молоко|süt|susu|gatas|দুধ|حليب
milky-way|은하수|the Milky Way|天の川|银河|la Vía Láctea|dải Ngân Hà|a Via Láctea|Bima Sakti|la Voie lactée|ทางช้างเผือก|आकाशगंगा|銀河|die Milchstraße|la Via Lattea|Млечный Путь|Samanyolu|Bima Sakti|ang Milky Way|ছায়াপথ|درب التبانة
mint|민트|mint leaves|ミント|薄荷|hojas de menta|lá bạc hà|folhas de hortelã|daun mint|feuilles de menthe|ใบมิ้นต์|पुदीना|薄荷|Minzblätter|foglie di menta|листья мяты|nane yaprakları|daun pudina|mga dahon ng mint|পুদিনা পাতা|أوراق النعناع
mist|안개|mist|霧|薄雾|neblina|sương mù|névoa|kabut|brume|หมอก|धुंध|薄霧|Nebel|nebbia|туман|sis|kabus|hamog|কুয়াশা|ضباب
modak|모닥 과자|modak sweets|モーダク菓子|莫达克甜点|dulces modak|bánh modak|doces modak|kue modak|douceurs modak|ขนมโมทกะ|मोदक|莫達克甜點|Modak-Süßigkeiten|dolci modak|сладости модак|modak tatlıları|manisan modak|mga matamis na modak|মোদক মিষ্টি|حلوى موداك
moon|달|the moon|月|月亮|la luna|mặt trăng|a lua|bulan|la lune|พระจันทร์|चाँद|月亮|der Mond|la luna|луна|ay|bulan|ang buwan|চাঁদ|القمر
mosque|모스크|a mosque|モスク|清真寺|una mezquita|nhà thờ Hồi giáo|uma mesquita|masjid|une mosquée|มัสยิด|मस्जिद|清真寺|eine Moschee|una moschea|мечеть|bir cami|sebuah masjid|isang moske|একটি মসজিদ|مسجد
mountains|산|mountains|山|群山|montañas|núi|montanhas|pegunungan|montagnes|ภูเขา|पहाड़|群山|Berge|montagne|горы|dağlar|gunung-ganang|mga bundok|পর্বতমালা|جبال
nest|둥지|a nest|巣|鸟巢|un nido|tổ chim|um ninho|sarang|un nid|รังนก|घोंसला|鳥巢|ein Nest|un nido|гнездо|bir yuva|sebuah sarang|isang pugad|একটি পাখির বাসা|عش
night-sky|밤하늘|a night sky|夜空|夜空|un cielo nocturno|bầu trời đêm|um céu noturno|langit malam|un ciel nocturne|ท้องฟ้ายามค่ำคืน|रात का आसमान|夜空|ein Nachthimmel|un cielo notturno|ночное небо|bir gece gökyüzü|langit malam|isang langit sa gabi|একটি রাতের আকাশ|سماء ليلية
owl|부엉이|an owl|フクロウ|猫头鹰|un búho|cú mèo|uma coruja|burung hantu|une chouette|นกฮูก|उल्लू|貓頭鷹|eine Eule|un gufo|сова|bir baykuş|seekor burung hantu|isang kuwago|একটি পেঁচা|بومة
palace|궁전|a palace|宮殿|宫殿|un palacio|cung điện|um palácio|istana|un palais|พระราชวัง|महल|宮殿|ein Palast|un palazzo|дворец|bir saray|sebuah istana|isang palasyo|একটি প্রাসাদ|قصر
palm-trees|야자수|palm trees|ヤシの木|棕榈树|palmeras|cây cọ|palmeiras|pohon palem|palmiers|ต้นปาล์ม|ताड़ के पेड़|棕櫚樹|Palmen|palme|пальмы|palmiye ağaçları|pokok palma|mga puno ng niyog|তালগাছ|أشجار النخيل
paper-boats|종이배|paper boats|紙の船|纸船|barcos de papel|thuyền giấy|barquinhos de papel|perahu kertas|bateaux en papier|เรือกระดาษ|कागज़ की नावें|紙船|Papierboote|barchette di carta|бумажные кораблики|kâğıt tekneler|bot kertas|mga bangkang papel|কাগজের নৌকা|قوارب ورقية
paper-plane|종이비행기|a paper plane|紙飛行機|纸飞机|un avión de papel|máy bay giấy|um aviãozinho de papel|pesawat kertas|un avion en papier|เครื่องบินกระดาษ|कागज़ का हवाई जहाज़|紙飛機|ein Papierflieger|un aeroplanino di carta|бумажный самолётик|bir kâğıt uçak|sebuah kapal terbang kertas|isang eroplanong papel|একটি কাগজের বিমান|طائرة ورقية
path|오솔길|a path|小道|小路|un sendero|con đường nhỏ|uma trilha|jalan setapak|un sentier|ทางเดิน|पगडंडी|小路|ein Weg|un sentiero|тропинка|bir patika|sebatang laluan|isang landas|একটি পথ|طريق
pattern|전통 문양|a traditional pattern|伝統文様|传统花纹|un patrón tradicional|họa tiết truyền thống|um padrão tradicional|pola tradisional|un motif traditionnel|ลวดลายดั้งเดิม|पारंपरिक नक्काशी|傳統花紋|ein traditionelles Muster|un motivo tradizionale|традиционный узор|geleneksel bir desen|corak tradisional|isang tradisyonal na disenyo|একটি ঐতিহ্যবাহী নকশা|زخرفة تقليدية
pavilion|정자|a pavilion|東屋|亭子|un pabellón|đình nghỉ mát|um pavilhão|paviliun|un pavillon|ศาลา|मंडप|亭子|ein Pavillon|un padiglione|беседка|bir köşk|sebuah astaka|isang pabilyon|একটি মণ্ডপ|جناح
peonies|모란|peonies|牡丹|牡丹|peonías|hoa mẫu đơn|peônias|bunga peoni|pivoines|ดอกโบตั๋น|पियोनी फूल|牡丹|Pfingstrosen|peonie|пионы|şakayıklar|bunga peoni|mga peony|পিওনি|الفاوانيا
persimmons|감|persimmons|柿|柿子|caquis|quả hồng|caquis|kesemek|kakis|ลูกพลับ|ख़ुरमा|柿子|Kakis|cachi|хурма|hurma meyveleri|buah kesemak|mga persimmon|পার্সিমন|الكاكي
petals|꽃잎|petals|花びら|花瓣|pétalos|cánh hoa|pétalas|kelopak bunga|pétales|กลีบดอกไม้|पंखुड़ियाँ|花瓣|Blütenblätter|petali|лепестки|taç yaprakları|kelopak bunga|mga talulot|ফুলের পাপড়ি|بتلات
picnic|소풍|a picnic|ピクニック|野餐|un pícnic|buổi dã ngoại|um piquenique|piknik|un pique-nique|ปิกนิก|पिकनिक|野餐|ein Picknick|un picnic|пикник|bir piknik|sebuah berkelah|isang piknik|একটি পিকনিক|نزهة
pier|부두|a pier|桟橋|码头|un muelle|cầu tàu|um píer|dermaga|une jetée|ท่าเรือ|घाट|碼頭|ein Steg|un molo|пирс|bir iskele|sebuah jeti|isang pantalan|একটি জেটি|رصيف بحري
pine|소나무|pine trees|松|松树|pinos|cây thông|pinheiros|pohon pinus|pins|ต้นสน|चीड़ के पेड़|松樹|Kiefern|pini|сосны|çam ağaçları|pokok pain|mga puno ng pino|পাইন গাছ|أشجار الصنوبر
pinecones|솔방울|pine cones|松ぼっくり|松果|piñas|quả thông|pinhas|buah pinus|pommes de pin|ลูกสน|चीड़ के शंकु|松果|Kiefernzapfen|pigne|сосновые шишки|çam kozalakları|kon pain|mga pine cone|পাইন কোন|كوز الصنوبر
pinwheels|바람개비|pinwheels|風車|风车玩具|molinillos de viento|chong chóng|cata-ventos|kincir angin mainan|moulinets|กังหันลม|फिरकी|風車玩具|Windräder|girandole|вертушки|rüzgâr gülleri|kincir angin kertas|mga pinwheel|পিনহুইল|مراوح ورقية
playground|놀이터|a playground|公園の遊具|游乐场|un parque infantil|sân chơi|um parquinho|taman bermain|une aire de jeux|สนามเด็กเล่น|खेल का मैदान|遊樂場|ein Spielplatz|un parco giochi|детская площадка|bir oyun parkı|sebuah taman permainan|isang palaruan|একটি খেলার মাঠ|ملعب أطفال
plum-blossoms|매화|plum blossoms|梅の花|梅花|flores de ciruelo|hoa mai|flores de ameixeira|bunga plum|fleurs de prunier|ดอกเหมย|बेर के फूल|梅花|Pflaumenblüten|fiori di prugno|цветы сливы|erik çiçekleri|bunga plum|mga bulaklak ng plum|প্লাম ফুল|أزهار البرقوق
poinsettias|포인세티아|poinsettias|ポインセチア|一品红|flores de Pascua|hoa trạng nguyên|bicos-de-papagaio|bunga natal|poinsettias|ดอกคริสต์มาส|पॉइन्सेटिया|聖誕紅|Weihnachtssterne|stelle di Natale|пуансеттии|Atatürk çiçekleri|bunga poinsettia|mga poinsettia|পয়েন্সেটিয়া|نجمة الميلاد
pongal-pot|퐁갈 냄비|a Pongal pot|ポンガルの鍋|彭格尔锅|una olla de Pongal|nồi Pongal|uma panela de Pongal|periuk Pongal|un pot de Pongal|หม้อโพงกัล|पोंगल का बर्तन|彭格爾鍋|Pongal-Topf|una pentola di Pongal|горшок понгала|Pongal tenceresi|periuk Ponggal|palayok ng Pongal|পোঙ্গলের হাঁড়ি|قدر البونغال
prayer-beads|묵주|prayer beads|数珠|念珠|un rosario|chuỗi hạt cầu nguyện|um terço de oração|tasbih|un chapelet|ลูกประคำ|तस्बीह|念珠|Gebetsketten|rosari di preghiera|чётки|tespihler|tasbih|mga rosaryo|জপমালা|مسبحة
puja-thali|푸자 쟁반|a puja thali|プージャの皿|礼拜托盘|una bandeja puja|khay lễ puja|uma bandeja de puja|nampan puja|un plateau de puja|ถาดบูชา|पूजा की थाली|禮拜托盤|eine Puja-Thali|un thali per la puja|тали для пуджи|bir puja tepsisi|sebuah dulang puja|isang puja thali|একটি পূজার থালা|صينية بوجا
puppies|강아지|puppies|子犬|小狗|cachorritos|cún con|filhotes de cachorro|anak anjing|chiots|ลูกสุนัข|पिल्ले|小狗|Welpen|cuccioli|щенки|köpek yavruları|anak anjing|mga tuta|কুকুরছানা|جراء
rabbit|토끼|a rabbit|うさぎ|兔子|un conejo|thỏ|um coelho|kelinci|un lapin|กระต่าย|खरगोश|兔子|ein Hase|un coniglio|кролик|bir tavşan|seekor arnab|isang kuneho|একটি খরগোশ|أرنب
rain|비|rain|雨|雨|lluvia|mưa|chuva|hujan|pluie|ฝน|बारिश|雨|Regen|pioggia|дождь|yağmur|hujan|ulan|বৃষ্টি|مطر
rain-boots|장화|rain boots|長靴|雨靴|botas de lluvia|ủng đi mưa|galochas|sepatu bot hujan|bottes de pluie|รองเท้าบูทกันฝน|बारिश के जूते|雨靴|Gummistiefel|stivali di gomma|резиновые сапоги|yağmur botları|but hujan|mga bota panlaban sa ulan|বর্ষাকালের বুট|أحذية المطر
rainbow|무지개|a rainbow|虹|彩虹|un arcoíris|cầu vồng|um arco-íris|pelangi|un arc-en-ciel|สายรุ้ง|इंद्रधनुष|彩虹|ein Regenbogen|un arcobaleno|радуга|bir gökkuşağı|sebuah pelangi|isang bahaghari|একটি রংধনু|قوس قزح
rakhi|라키 팔찌|a rakhi bracelet|ラーキーの腕輪|拉基手链|una pulsera rakhi|vòng tay rakhi|uma pulseira rakhi|gelang rakhi|un bracelet rakhi|สายรักขี|राखी|拉基手鏈|ein Rakhi-Armband|un braccialetto rakhi|браслет ракхи|bir rakhi bilekliği|gelang rakhi|isang pulseras na rakhi|একটি রাখি|سوار الراكهي
rangoli|랑골리 문양|rangoli art|ランゴーリ|兰戈利彩绘|un rangoli|tranh rangoli|um rangoli|hiasan rangoli|un rangoli|รังโกลี|रंगोली|蘭戈利彩繪|Rangoli-Kunst|arte rangoli|узоры ранголи|rangoli sanatı|seni rangoli|sining ng rangoli|রঙ্গোলি শিল্প|فن الرانغولي
reeds|갈대|reeds|葦|芦苇|juncos|lau sậy|juncos|alang-alang|roseaux|ต้นกก|सरकंडे|蘆葦|Schilf|canne|тростник|sazlıklar|buluh air|mga tambo|নলখাগড়া|قصب
reindeer|순록|a reindeer|トナカイ|驯鹿|un reno|tuần lộc|uma rena|rusa kutub|un renne|กวางเรนเดียร์|रेनडियर|馴鹿|ein Rentier|una renna|олень|bir ren geyiği|seekor rusa kutub|isang reindeer|একটি রেইনডিয়ার|رنة
ribbon|리본|a ribbon|リボン|丝带|un lazo|ruy băng|uma fita|pita|un ruban|ริบบิ้น|रिबन|緞帶|eine Schleife|un nastro|лента|bir kurdele|sebuah reben|isang laso|একটি ফিতা|شريط
rice-cake|떡|rice cakes|お餅|年糕|pasteles de arroz|bánh gạo|bolinhos de arroz|kue beras|gâteaux de riz|ขนมต๊อก|चावल के केक|年糕|Reiskuchen|torte di riso|рисовые лепёшки|pirinç kekleri|kuih beras|mga rice cake|ভাতের পিঠা|كعك الأرز
rice-fields|논|rice fields|田んぼ|稻田|arrozales|ruộng lúa|arrozais|sawah|rizières|ทุ่งนาข้าว|धान के खेत|稻田|Reisfelder|risaie|рисовые поля|pirinç tarlaları|sawah padi|mga palayan|ধানক্ষেত|حقول الأرز
river|강|a river|川|河流|un río|dòng sông|um rio|sungai|une rivière|แม่น้ำ|नदी|河流|ein Fluss|un fiume|река|bir nehir|sebuah sungai|isang ilog|একটি নদী|نهر
robin|울새|a robin|コマドリ|知更鸟|un petirrojo|chim cổ đỏ|um pisco-de-peito-ruivo|burung robin|un rouge-gorge|นกโรบิน|रॉबिन पक्षी|知更鳥|ein Rotkehlchen|un pettirosso|малиновка|bir kızılgerdan|seekor robin|isang robin|একটি রবিন পাখি|أبو الحناء
roses|장미|roses|バラ|玫瑰|rosas|hoa hồng|rosas|bunga mawar|roses|ดอกกุหลาบ|गुलाब|玫瑰|Rosen|rose|розы|güller|bunga ros|mga rosas|গোলাপ|ورود
sailboat|요트|a sailboat|ヨット|帆船|un velero|thuyền buồm|um veleiro|perahu layar|un voilier|เรือใบ|नौका|帆船|ein Segelboot|una barca a vela|парусник|bir yelkenli|sebuah bot layar|isang bangkang layag|একটি পালতোলা নৌকা|قارب شراعي
santa|산타클로스|Santa Claus|サンタクロース|圣诞老人|Papá Noel|ông già Noel|Papai Noel|Sinterklas|le père Noël|ซานตาคลอส|सांता क्लॉज़|聖誕老人|der Weihnachtsmann|Babbo Natale|Дед Мороз|Noel Baba|Santa Claus|si Santa Claus|সান্তা ক্লজ|بابا نويل
sarees|사리|sarees|サリー|纱丽|saris|áo sari|sáris|kain sari|saris|ส่าหรี|साड़ियाँ|紗麗|Saris|sari|сари|saree’ler|kain sari|mga saree|শাড়ি|ساري
scarecrow|허수아비|a scarecrow|かかし|稻草人|un espantapájaros|bù nhìn|um espantalho|orang-orangan sawah|un épouvantail|หุ่นไล่กา|बिजूका|稻草人|eine Vogelscheuche|uno spaventapasseri|пугало|bir korkuluk|sebuah orang-orang sawah|isang panakot-ibon|একটি কাকতাড়ুয়া|فزاعة
sea|바다|the sea|海|大海|el mar|biển|o mar|laut|la mer|ทะเล|समुद्र|大海|das Meer|il mare|море|deniz|laut|ang dagat|সমুদ্র|بحر
shells|조개껍데기|seashells|貝殻|贝壳|conchas|vỏ sò|conchas|kerang|coquillages|เปลือกหอย|सीपियाँ|貝殼|Muscheln|conchiglie|ракушки|deniz kabukları|kulit kerang|mga kabibe|ঝিনুক|أصداف
shrine|사당|a shrine|祭壇|神龛|un altar|điện thờ|um altar|altar|un autel|แท่นบูชา|मंदिर का मंडप|神龕|ein Schrein|un santuario|святилище|bir türbe|sebuah kuil|isang dambana|একটি মন্দির|ضريح
silk-fabrics|비단 천|silk fabrics|絹の布|丝绸|telas de seda|vải lụa|tecidos de seda|kain sutra|soieries|ผ้าไหม|रेशमी कपड़े|絲綢|Seidenstoffe|tessuti di seta|шёлковые ткани|ipek kumaşlar|kain sutera|mga telang seda|রেশমি কাপড়|أقمشة حريرية
sleigh|썰매|a sleigh|そり|雪橇|un trineo|xe trượt tuyết|um trenó|kereta salju|un traîneau|เลื่อนหิมะ|स्लेज|雪橇|ein Schlitten|una slitta|сани|bir kızak|sebuah kereta luncur|isang paragos|একটি স্লেজ|مزلجة
snow|눈|snow|雪|白雪|nieve|tuyết|neve|salju|neige|หิมะ|बर्फ़|白雪|Schnee|neve|снег|kar|salji|niyebe|তুষার|ثلج
snow-globe|스노볼|a snow globe|スノードーム|水晶球|una bola de nieve|quả cầu tuyết|um globo de neve|bola salju|une boule à neige|ลูกแก้วหิมะ|स्नो ग्लोब|雪花水晶球|eine Schneekugel|una palla di neve|снежный шар|bir kar küresi|sebuah glob salji|isang snow globe|একটি স্নো গ্লোব|كرة ثلجية
snowman|눈사람|a snowman|雪だるま|雪人|un muñeco de nieve|người tuyết|um boneco de neve|manusia salju|un bonhomme de neige|ตุ๊กตาหิมะ|हिममानव|雪人|ein Schneemann|un pupazzo di neve|снеговик|bir kardan adam|sebuah orang salji|isang taong niyebe|একটি তুষারমানব|رجل ثلج
songpyeon|송편|songpyeon rice cakes|ソンピョン|松饼|pasteles songpyeon|bánh songpyeon|bolinhos songpyeon|kue songpyeon|gâteaux songpyeon|ขนมซงพยอน|सोंगप्योन|松餅|Songpyeon-Reiskuchen|dolci di riso songpyeon|рисовые лепёшки сонпхён|songpyeon pirinç kekleri|kuih beras songpyeon|mga songpyeon na rice cake|সোংপিয়ন ভাতের পিঠা|كعك أرز سونغبيون
sprout|새싹|a sprout|新芽|嫩芽|un brote|mầm non|um broto|tunas|une pousse|ต้นกล้า|अंकुर|嫩芽|ein Spross|un germoglio|росток|bir filiz|sebuah pucuk|isang usbong|একটি অঙ্কুর|برعم
stars|별|stars|星|星星|estrellas|ngôi sao|estrelas|bintang|étoiles|ดวงดาว|तारे|星星|Sterne|stelle|звёзды|yıldızlar|bintang|mga bituin|তারা|نجوم
strawberries|딸기|strawberries|いちご|草莓|fresas|dâu tây|morangos|stroberi|fraises|สตรอว์เบอร์รี|स्ट्रॉबेरी|草莓|Erdbeeren|fragole|клубника|çilekler|strawberi|mga strawberry|স্ট্রবেরি|فراولة
stream|시냇물|a stream|小川|小溪|un arroyo|dòng suối|um riacho|sungai kecil|un ruisseau|ลำธาร|झरना-धारा|小溪|ein Bach|un ruscello|ручей|bir dere|sebuah anak sungai|isang batis|একটি ঝরনা|جدول
street|거리|a street|街|街道|una calle|con phố|uma rua|jalan|une rue|ถนน|गली|街道|eine Straße|una strada|улица|bir sokak|sebuah jalan|isang kalye|একটি রাস্তা|شارع
sugarcane|사탕수수|sugarcane|サトウキビ|甘蔗|caña de azúcar|mía|cana-de-açúcar|tebu|canne à sucre|อ้อย|गन्ना|甘蔗|Zuckerrohr|canna da zucchero|сахарный тростник|şeker kamışı|tebu|tubó|আখ|قصب السكر
sun|해님|the sun|太陽|太阳|el sol|mặt trời|o sol|matahari|le soleil|ดวงอาทิตย์|सूरज|太陽|die Sonne|il sole|солнце|güneş|matahari|ang araw|সূর্য|الشمس
sunflowers|해바라기|sunflowers|ひまわり|向日葵|girasoles|hoa hướng dương|girassóis|bunga matahari|tournesols|ดอกทานตะวัน|सूरजमुखी|向日葵|Sonnenblumen|girasoli|подсолнухи|ayçiçekleri|bunga matahari|mga sunflower|সূর্যমুখী|عباد الشمس
sunlight|햇살|sunlight|日差し|阳光|luz del sol|ánh nắng|luz do sol|sinar matahari|lumière du soleil|แสงแดด|धूप|陽光|Sonnenlicht|luce del sole|солнечный свет|güneş ışığı|cahaya matahari|sikat ng araw|সূর্যের আলো|ضوء الشمس
sunrise|일출|a sunrise|日の出|日出|un amanecer|bình minh|um nascer do sol|matahari terbit|un lever de soleil|พระอาทิตย์ขึ้น|सूर्योदय|日出|ein Sonnenaufgang|un’alba|рассвет|bir gün doğumu|sebuah matahari terbit|isang pagsikat ng araw|একটি সূর্যোদয়|شروق الشمس
sunset|노을|a sunset|夕焼け|晚霞|una puesta de sol|hoàng hôn|um pôr do sol|matahari terbenam|un coucher de soleil|พระอาทิตย์ตก|सूर्यास्त|晚霞|ein Sonnenuntergang|un tramonto|закат|bir gün batımı|sebuah matahari terbenam|isang paglubog ng araw|একটি সূর্যাস্ত|غروب الشمس
swans|백조|swans|白鳥|天鹅|cisnes|thiên nga|cisnes|angsa|cygnes|หงส์|हंस|天鵝|Schwäne|cigni|лебеди|kuğular|angsa|mga sisne|রাজহাঁস|بجع
sweets|과자|sweets|お菓子|甜点|dulces|bánh kẹo|doces|manisan|douceurs|ขนมหวาน|मिठाइयाँ|甜點|Süßigkeiten|dolci|сладости|tatlılar|manisan|mga matamis|মিষ্টি|حلويات
swing|그네|a swing|ブランコ|秋千|un columpio|xích đu|um balanço|ayunan|une balançoire|ชิงช้า|झूला|鞦韆|eine Schaukel|un’altalena|качели|bir salıncak|sebuah buaian|isang duyan|একটি দোলনা|أرجوحة
tea|차|tea|お茶|茶|té|trà|chá|teh|thé|ชา|चाय|茶|Tee|tè|чай|çay|teh|tsaa|চা|شاي
tea-fields|녹차밭|tea fields|茶畑|茶园|campos de té|đồi chè|plantações de chá|kebun teh|champs de thé|ไร่ชา|चाय के बागान|茶園|Teefelder|piantagioni di tè|чайные плантации|çay tarlaları|ladang teh|mga taniman ng tsaa|চা বাগান|حقول الشاي
teddy-bear|곰 인형|a teddy bear|テディベア|泰迪熊|un osito de peluche|gấu bông|um ursinho de pelúcia|boneka beruang|un ours en peluche|ตุ๊กตาหมี|टेडी बियर|泰迪熊|ein Teddybär|un orsacchiotto|плюшевый мишка|bir oyuncak ayı|sebuah anak patung beruang|isang teddy bear|একটি টেডি বিয়ার|دب دمية
temple|사원|a temple|寺院|寺庙|un templo|ngôi đền|um templo|kuil|un temple|วัด|मंदिर|寺廟|ein Tempel|un tempio|храм|bir tapınak|sebuah tokong|isang templo|একটি মন্দির|معبد
terrace|테라스|a terrace|テラス|露台|una terraza|sân hiên|um terraço|teras|une terrasse|ระเบียง|छत|露臺|eine Terrasse|una terrazza|терраса|bir teras|sebuah teres|isang terasa|একটি বারান্দা|شرفة
toy-train|장난감 기차|a toy train|おもちゃの汽車|玩具火车|un tren de juguete|tàu đồ chơi|um trenzinho de brinquedo|kereta mainan|un petit train en bois|รถไฟของเล่น|खिलौना ट्रेन|玩具火車|eine Spielzeugeisenbahn|un trenino giocattolo|игрушечный поезд|bir oyuncak tren|sebuah kereta api mainan|isang laruang tren|একটি খেলনা ট্রেন|قطار لعبة
tree|나무|a tree|木|大树|un árbol|cái cây|uma árvore|pohon|un arbre|ต้นไม้|पेड़|大樹|ein Baum|un albero|дерево|bir ağaç|sebatang pokok|isang puno|একটি গাছ|شجرة
trophy|트로피|a trophy|トロフィー|奖杯|un trofeo|cúp|um troféu|piala|un trophée|ถ้วยรางวัล|ट्रॉफी|獎盃|eine Trophäe|un trofeo|кубок|bir kupa|sebuah piala|isang tropeo|একটি ট্রফি|كأس
tteokguk|떡국|tteokguk rice cake soup|トックク|年糕汤|sopa tteokguk|canh bánh gạo tteokguk|sopa tteokguk|sup tteokguk|soupe tteokguk|ซุปต๊อกกุก|त्तोकगुक सूप|年糕湯|Tteokguk-Reiskuchensuppe|zuppa di torta di riso tteokguk|суп токкук с рисовыми лепёшками|tteokguk pirinç keki çorbası|sup kuih beras tteokguk|tteokguk na sopas ng rice cake|তোকগুক ভাতের পিঠার স্যুপ|حساء كعك الأرز تتوكغوك
tulips|튤립|tulips|チューリップ|郁金香|tulipanes|hoa tulip|tulipas|bunga tulip|tulipes|ทิวลิป|ट्यूलिप|鬱金香|Tulpen|tulipani|тюльпаны|laleler|bunga tulip|mga tulip|টিউলিপ|توليب
umbrella|우산|an umbrella|傘|雨伞|un paraguas|chiếc ô|um guarda-chuva|payung|un parapluie|ร่ม|छाता|雨傘|ein Regenschirm|un ombrello|зонт|bir şemsiye|sebuah payung|isang payong|একটি ছাতা|مظلة
vegetables|채소|vegetables|野菜|蔬菜|verduras|rau củ|legumes|sayuran|légumes|ผัก|सब्ज़ियाँ|蔬菜|Gemüse|verdure|овощи|sebzeler|sayur-sayuran|mga gulay|সবজি|خضروات
village|마을|a village|村|村庄|un pueblo|ngôi làng|uma vila|desa|un village|หมู่บ้าน|गाँव|村莊|ein Dorf|un villaggio|деревня|bir köy|sebuah kampung|isang nayon|একটি গ্রাম|قرية
waterfall|폭포|a waterfall|滝|瀑布|una cascada|thác nước|uma cachoeira|air terjun|une cascade|น้ำตก|झरना|瀑布|ein Wasserfall|una cascata|водопад|bir şelale|sebuah air terjun|isang talon|একটি জলপ্রপাত|شلال
waves|파도|waves|波|海浪|olas|sóng biển|ondas|ombak|vagues|คลื่น|लहरें|海浪|Wellen|onde|волны|dalgalar|ombak|mga alon|ঢেউ|أمواج
wedding-aisle|결혼식 통로|a wedding aisle|バージンロード|婚礼通道|un pasillo nupcial|lối đi lễ cưới|um corredor de casamento|lorong pernikahan|une allée de mariage|ทางเดินงานแต่ง|विवाह का गलियारा|婚禮走道|ein Hochzeitsgang|una navata nuziale|свадебная дорожка|bir düğün koridoru|sebuah lorong perkahwinan|isang daan sa kasalan|একটি বিয়ের পথ|ممر الزفاف
wedding-arch|웨딩 아치|a wedding arch|ウェディングアーチ|婚礼拱门|un arco de boda|cổng hoa cưới|um arco de casamento|gerbang pernikahan|une arche de mariage|ซุ้มงานแต่ง|विवाह मेहराब|婚禮拱門|ein Hochzeitsbogen|un arco nuziale|свадебная арка|bir düğün kemeri|sebuah gerbang perkahwinan|isang arko sa kasalan|একটি বিয়ের তোরণ|قوس الزفاف
wedding-rings|결혼반지|wedding rings|結婚指輪|婚戒|anillos de boda|nhẫn cưới|alianças|cincin kawin|alliances|แหวนแต่งงาน|शादी की अंगूठियाँ|婚戒|Eheringe|fedi nuziali|обручальные кольца|alyanslar|cincin perkahwinan|mga singsing sa kasal|বিয়ের আংটি|خواتم الزفاف
wheat-field|밀밭|a wheat field|麦畑|麦田|un trigal|cánh đồng lúa mì|um campo de trigo|ladang gandum|un champ de blé|ทุ่งข้าวสาลี|गेहूँ का खेत|麥田|ein Weizenfeld|un campo di grano|пшеничное поле|bir buğday tarlası|sebuah ladang gandum|isang bukid ng trigo|একটি গমক্ষেত|حقل قمح
wildflowers|들꽃|wildflowers|野の花|野花|flores silvestres|hoa dại|flores silvestres|bunga liar|fleurs sauvages|ดอกไม้ป่า|जंगली फूल|野花|Wildblumen|fiori di campo|полевые цветы|kır çiçekleri|bunga liar|mga ligaw na bulaklak|বুনো ফুল|زهور برية
willow|버드나무|a willow|柳|柳树|un sauce|cây liễu|um salgueiro|pohon willow|un saule|ต้นหลิว|विलो का पेड़|柳樹|eine Weide|un salice|ива|bir söğüt|sebuah pokok willow|isang willow|একটি উইলো গাছ|شجرة الصفصاف
windmill|풍차|a windmill|風車小屋|风车|un molino de viento|cối xay gió|um moinho de vento|kincir angin|un moulin à vent|กังหันลมโบราณ|पवनचक्की|風車|eine Windmühle|un mulino a vento|ветряная мельница|bir yel değirmeni|sebuah kincir angin|isang windmill|একটি বায়ুকল|طاحونة هواء
window|창가|a window|窓辺|窗边|una ventana|khung cửa sổ|uma janela|jendela|une fenêtre|หน้าต่าง|खिड़की|窗邊|ein Fenster|una finestra|окно|bir pencere|sebuah tingkap|isang bintana|একটি জানালা|نافذة
wisteria|등나무꽃|wisteria|藤の花|紫藤|glicinias|hoa tử đằng|glicínias|bunga wisteria|glycines|ดอกวิสทีเรีย|विस्टेरिया|紫藤|Glyzinien|glicine|глициния|mor salkım|wisteria|wisteria|উইস্টেরিয়া|الوستارية
wreath|리스|a wreath|リース|花环|una corona de flores|vòng hoa|uma guirlanda de flores|karangan bunga|une couronne de fleurs|พวงมาลัย|पुष्पमाला|花圈|ein Kranz|una corona|венок|bir çelenk|sebuah kalungan|isang korona|একটি মালা|إكليل
yut-nori|윷놀이|yut nori sticks|ユンノリ|尤茨游戏|palos de yut nori|trò chơi yut nori|varetas de yut nori|tongkat yut nori|bâtonnets de yut nori|ไม้ยุตโนรี|युत नोरी खेल|擲柶遊戲|Yut-Nori-Stäbe|bastoncini yut nori|палочки юннори|yut nori çubukları|batang yut nori|mga patpat ng yut nori|ইউত নোরির কাঠি|عصي يوت نوري
`;

/** motif → { lang: word } */
export const MOTIF_WORDS = Object.fromEntries(TABLE.trim().split('\n').map((line) => {
  const [key, ...words] = line.split('|');
  if (words.length !== MOTIF_LANGS.length) throw new Error(`motif-words: ${key} has ${words.length} words`);
  return [key, Object.fromEntries(MOTIF_LANGS.map((l, i) => [l, words[i]]))];
}));
