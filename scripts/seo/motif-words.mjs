// What a card picture shows, in every site language — used to write image descriptions (alt text).
// One line per motif: key|ko|en|ja|zh|es|vi|pt|id|fr|th|hi|tw   (motifs per picture: src/data/imageMotifs.json)
export const MOTIF_LANGS = ['ko', 'en', 'ja', 'zh', 'es', 'vi', 'pt', 'id', 'fr', 'th', 'hi', 'tw'];
const TABLE = `
apple|사과|apples|りんご|苹果|manzanas|táo|maçãs|apel|pommes|แอปเปิล|सेब|蘋果
aurora|오로라|northern lights|オーロラ|极光|aurora boreal|cực quang|aurora boreal|aurora|aurore boréale|แสงเหนือ|ध्रुवीय ज्योति|極光
autumn-leaves|단풍잎|autumn leaves|紅葉|秋叶|hojas de otoño|lá mùa thu|folhas de outono|daun musim gugur|feuilles d’automne|ใบไม้เปลี่ยนสี|पतझड़ के पत्ते|秋葉
baby-blocks|아기 블록|baby blocks|積み木|积木|bloques de bebé|khối gỗ cho bé|blocos de bebê|balok mainan bayi|cubes de bébé|บล็อกของเล่นเด็ก|बच्चों के ब्लॉक|積木
baby-shoes|아기 신발|baby shoes|ベビーシューズ|婴儿鞋|zapatitos de bebé|giày em bé|sapatinhos de bebê|sepatu bayi|chaussons de bébé|รองเท้าเด็ก|बच्चे के जूते|嬰兒鞋
balloons|풍선|balloons|風船|气球|globos|bóng bay|balões|balon|ballons|ลูกโป่ง|गुब्बारे|氣球
bamboo|대나무|bamboo|竹林|竹子|bambú|tre|bambu|bambu|bambou|ไผ่|बाँस|竹子
basket|바구니|a basket|かご|篮子|una cesta|giỏ|uma cesta|keranjang|un panier|ตะกร้า|टोकरी|籃子
beach|해변|a beach|ビーチ|海滩|una playa|bãi biển|uma praia|pantai|une plage|ชายหาด|समुद्र तट|海灘
bells|종|bells|ベル|铃铛|campanas|chuông|sinos|lonceng|cloches|ระฆัง|घंटियाँ|鈴鐺
bench|벤치|a bench|ベンチ|长椅|un banco|ghế dài|um banco|bangku|un banc|ม้านั่ง|बेंच|長椅
bicycles|자전거|bicycles|自転車|自行车|bicicletas|xe đạp|bicicletas|sepeda|vélos|จักรยาน|साइकिलें|腳踏車
birds|새|birds|鳥|小鸟|pájaros|chim|pássaros|burung|oiseaux|นก|पक्षी|小鳥
blackboard|칠판|a blackboard|黒板|黑板|una pizarra|bảng đen|um quadro-negro|papan tulis|un tableau noir|กระดานดำ|ब्लैकबोर्ड|黑板
books|책|books|本|书本|libros|sách|livros|buku|livres|หนังสือ|किताबें|書本
bouquet|꽃다발|a bouquet|花束|花束|un ramo de flores|bó hoa|um buquê|buket bunga|un bouquet|ช่อดอกไม้|गुलदस्ता|花束
breakfast|아침 식사|breakfast|朝食|早餐|desayuno|bữa sáng|café da manhã|sarapan|petit-déjeuner|อาหารเช้า|नाश्ता|早餐
bubbles|비눗방울|bubbles|シャボン玉|泡泡|burbujas|bong bóng xà phòng|bolhas de sabão|gelembung sabun|bulles|ฟองสบู่|बुलबुले|泡泡
bunting|깃발 장식|bunting flags|ガーランド旗|彩旗|banderines|cờ trang trí|bandeirinhas|bendera hias|fanions|ธงประดับ|झंडियाँ|彩旗
butterflies|나비|butterflies|蝶|蝴蝶|mariposas|bướm|borboletas|kupu-kupu|papillons|ผีเสื้อ|तितलियाँ|蝴蝶
cake|케이크|a cake|ケーキ|蛋糕|un pastel|bánh kem|um bolo|kue|un gâteau|เค้ก|केक|蛋糕
campfire|모닥불|a campfire|たき火|篝火|una fogata|lửa trại|uma fogueira|api unggun|un feu de camp|กองไฟ|अलाव|營火
camping|캠핑 텐트|a camping tent|キャンプのテント|露营帐篷|una tienda de campaña|lều cắm trại|uma barraca de acampamento|tenda kemah|une tente|เต็นท์แคมป์ปิ้ง|कैंपिंग टेंट|露營帳篷
candles|촛불|candles|キャンドル|蜡烛|velas|nến|velas|lilin|bougies|เทียน|मोमबत्तियाँ|蠟燭
candy-cane|사탕 지팡이|candy canes|キャンディケイン|拐杖糖|bastones de caramelo|kẹo gậy|bengalas de doce|permen tongkat|sucres d’orge|ลูกอมไม้เท้า|कैंडी केन|拐杖糖
carnations|카네이션|carnations|カーネーション|康乃馨|claveles|hoa cẩm chướng|cravos|bunga anyelir|œillets|ดอกคาร์เนชัน|कार्नेशन फूल|康乃馨
cat|고양이|a cat|猫|猫咪|un gato|mèo|um gato|kucing|un chat|แมว|बिल्ली|貓咪
champagne|샴페인|champagne|シャンパン|香槟|champán|sâm panh|champanhe|sampanye|champagne|แชมเปญ|शैंपेन|香檳
cherry-blossoms|벚꽃|cherry blossoms|桜|樱花|flores de cerezo|hoa anh đào|flores de cerejeira|bunga sakura|fleurs de cerisier|ดอกซากุระ|चेरी के फूल|櫻花
chestnuts|밤|chestnuts|栗|栗子|castañas|hạt dẻ|castanhas|kastanye|châtaignes|เกาลัด|शाहबलूत|栗子
chocolates|초콜릿|chocolates|チョコレート|巧克力|bombones|sô-cô-la|chocolates|cokelat|chocolats|ช็อกโกแลต|चॉकलेट|巧克力
christmas-gifts|크리스마스 선물|Christmas presents|クリスマスプレゼント|圣诞礼物|regalos de Navidad|quà Giáng sinh|presentes de Natal|kado Natal|cadeaux de Noël|ของขวัญคริสต์มาส|क्रिसमस उपहार|聖誕禮物
christmas-ornaments|크리스마스 장식|Christmas ornaments|クリスマスオーナメント|圣诞装饰|adornos navideños|đồ trang trí Giáng sinh|enfeites de Natal|hiasan Natal|décorations de Noël|ของตกแต่งคริสต์มาส|क्रिसमस सजावट|聖誕裝飾
christmas-stockings|크리스마스 양말|Christmas stockings|クリスマスの靴下|圣诞袜|calcetines navideños|tất Giáng sinh|meias de Natal|kaus kaki Natal|chaussettes de Noël|ถุงเท้าคริสต์มาส|क्रिसमस मोज़े|聖誕襪
christmas-tree|크리스마스트리|a Christmas tree|クリスマスツリー|圣诞树|un árbol de Navidad|cây thông Noel|uma árvore de Natal|pohon Natal|un sapin de Noël|ต้นคริสต์มาส|क्रिसमस ट्री|聖誕樹
christmas-wreath|크리스마스 리스|a Christmas wreath|クリスマスリース|圣诞花环|una corona navideña|vòng hoa Giáng sinh|uma guirlanda de Natal|karangan Natal|une couronne de Noël|พวงหรีดคริสต์มาส|क्रिसमस माला|聖誕花圈
city|도시|a city|街並み|城市|una ciudad|thành phố|uma cidade|kota|une ville|เมือง|शहर|城市
clouds|구름|clouds|雲|白云|nubes|mây|nuvens|awan|nuages|เมฆ|बादल|白雲
clover|클로버|clover|クローバー|四叶草|tréboles|cỏ ba lá|trevos|semanggi|trèfles|โคลเวอร์|तिपतिया घास|四葉草
coffee|커피|coffee|コーヒー|咖啡|café|cà phê|café|kopi|café|กาแฟ|कॉफ़ी|咖啡
colored-powder|색 가루|colored powder|色の粉|彩色粉末|polvos de colores|bột màu|pó colorido|bubuk warna|poudres colorées|ผงสี|रंग-गुलाल|彩色粉末
confetti|색종이 조각|confetti|紙吹雪|彩纸|confeti|hoa giấy|confete|konfeti|confettis|กระดาษสี|कंफ़ेटी|彩紙
cookies|쿠키|cookies|クッキー|饼干|galletas|bánh quy|biscoitos|kue kering|biscuits|คุกกี้|कुकीज़|餅乾
cosmos|코스모스|cosmos flowers|コスモス|波斯菊|flores de cosmos|hoa cánh bướm|flores cosmos|bunga kosmos|cosmos en fleurs|ดอกคอสมอส|कॉसमॉस फूल|波斯菊
cottage|오두막|a cottage|小さな家|小屋|una casita|ngôi nhà nhỏ|um chalé|pondok|un cottage|กระท่อม|झोपड़ी|小屋
cranes|두루미|cranes|鶴|仙鹤|grullas|chim hạc|grous|burung bangau|grues|นกกระเรียน|सारस|仙鶴
crescent-moon|초승달|a crescent moon|三日月|新月|una luna creciente|trăng lưỡi liềm|uma lua crescente|bulan sabit|un croissant de lune|พระจันทร์เสี้ยว|अर्धचंद्र|新月
crib|아기 침대|a crib|ベビーベッド|婴儿床|una cuna|nôi em bé|um berço|boks bayi|un berceau|เปลเด็ก|पालना|嬰兒床
cupcakes|컵케이크|cupcakes|カップケーキ|纸杯蛋糕|cupcakes|bánh cupcake|cupcakes|kue mangkuk|cupcakes|คัพเค้ก|कपकेक|杯子蛋糕
daisies|데이지|daisies|デイジー|雏菊|margaritas|hoa cúc|margaridas|bunga aster|marguerites|ดอกเดซี่|डेज़ी फूल|雛菊
dandiya|단디야 막대|dandiya sticks|ダンディヤの棒|丹迪亚舞棍|palos de dandiya|gậy dandiya|bastões de dandiya|tongkat dandiya|bâtons de dandiya|ไม้ดันดิยา|डांडिया|丹迪亞舞棍
dates|대추야자|dates|デーツ|椰枣|dátiles|chà là|tâmaras|kurma|dattes|อินทผลัม|खजूर|椰棗
desert|사막|a desert|砂漠|沙漠|un desierto|sa mạc|um deserto|gurun|un désert|ทะเลทราย|रेगिस्तान|沙漠
diyas|디야 등잔|diya oil lamps|ディヤのランプ|迪亚油灯|lámparas diya|đèn dầu diya|lamparinas diya|lampu minyak diya|lampes à huile diya|ตะเกียงดิยา|दीये|迪亞油燈
door|문|a door|扉|门|una puerta|cánh cửa|uma porta|pintu|une porte|ประตู|दरवाज़ा|門
eagle|독수리|an eagle|ワシ|雄鹰|un águila|đại bàng|uma águia|elang|un aigle|นกอินทรี|बाज़|雄鷹
evening|저녁 풍경|an evening view|夕暮れ|傍晚|un atardecer|cảnh chiều tà|um entardecer|suasana senja|un soir|ยามเย็น|शाम का दृश्य|傍晚
feast|명절 음식|a festive meal|ごちそう|盛宴|un banquete|bữa tiệc|um banquete|hidangan pesta|un festin|อาหารเทศกาล|दावत|盛宴
field|들판|a field|野原|田野|un campo|cánh đồng|um campo|ladang|un champ|ทุ่งนา|खेत|田野
fireplace|벽난로|a fireplace|暖炉|壁炉|una chimenea|lò sưởi|uma lareira|perapian|une cheminée|เตาผิง|अंगीठी|壁爐
fireworks|불꽃놀이|fireworks|花火|烟花|fuegos artificiales|pháo hoa|fogos de artifício|kembang api|feux d’artifice|พลุ|आतिशबाज़ी|煙火
flower-pots|화분|flower pots|植木鉢|花盆|macetas|chậu hoa|vasos de flores|pot bunga|pots de fleurs|กระถางดอกไม้|गमले|花盆
flowers|꽃|flowers|花|鲜花|flores|hoa|flores|bunga|fleurs|ดอกไม้|फूल|鮮花
forest|숲|a forest|森|森林|un bosque|khu rừng|uma floresta|hutan|une forêt|ป่า|जंगल|森林
forsythia|개나리|forsythia|レンギョウ|连翘|forsitia|hoa mai vàng|forsítia|bunga forsythia|forsythia|ดอกฟอร์ไซเทีย|फ़ोर्सिथिया|連翹
fort|성곽|a fort|城塞|古堡|un fuerte|pháo đài|um forte|benteng|un fort|ป้อมปราการ|किला|古堡
fountain|분수|a fountain|噴水|喷泉|una fuente|đài phun nước|uma fonte|air mancur|une fontaine|น้ำพุ|फव्वारा|噴泉
fruit|과일|fruit|果物|水果|fruta|trái cây|frutas|buah-buahan|fruits|ผลไม้|फल|水果
full-moon|보름달|a full moon|満月|满月|una luna llena|trăng tròn|uma lua cheia|bulan purnama|une pleine lune|พระจันทร์เต็มดวง|पूर्णिमा का चाँद|滿月
ganesha|가네샤|Lord Ganesha|ガネーシャ|象头神|el dios Ganesha|thần Ganesha|o deus Ganesha|Dewa Ganesha|le dieu Ganesh|พระพิฆเนศ|भगवान गणेश|象頭神
garba-pot|가르바 항아리|a garba pot|ガルバの壺|加尔巴陶罐|una vasija garba|bình garba|um pote garba|pot garba|un pot garba|หม้อการ์บา|गरबा मटकी|加爾巴陶罐
garden|정원|a garden|庭|花园|un jardín|khu vườn|um jardim|taman|un jardin|สวน|बगीचा|花園
garland|꽃줄|a garland|花飾り|花环|una guirnalda|dây hoa|uma guirlanda|untaian bunga|une guirlande|มาลัย|माला|花環
gift|선물|a gift|プレゼント|礼物|un regalo|món quà|um presente|hadiah|un cadeau|ของขวัญ|उपहार|禮物
gingerbread-houses|진저브레드 하우스|gingerbread houses|ジンジャーブレッドハウス|姜饼屋|casitas de jengibre|nhà bánh gừng|casinhas de gengibre|rumah roti jahe|maisons en pain d’épices|บ้านขนมปังขิง|जिंजरब्रेड घर|薑餅屋
goat|양|a goat|羊|羊|una cabra|chú dê|uma cabra|kambing|une chèvre|แพะ|बकरी|羊
hammock|해먹|a hammock|ハンモック|吊床|una hamaca|võng|uma rede|tempat tidur gantung|un hamac|เปลญวน|झूला|吊床
hanok|한옥|a hanok house|韓屋|韩屋|una casa hanok|nhà hanok|uma casa hanok|rumah hanok|une maison hanok|บ้านฮันอก|हानोक घर|韓屋
harvest|수확|a harvest|収穫|丰收|una cosecha|mùa gặt|uma colheita|panen|une récolte|การเก็บเกี่ยว|फसल|豐收
heart-balloons|하트 풍선|heart balloons|ハートの風船|心形气球|globos de corazón|bóng bay trái tim|balões de coração|balon hati|ballons en forme de cœur|ลูกโป่งหัวใจ|दिल वाले गुब्बारे|心形氣球
hearts|하트|hearts|ハート|爱心|corazones|trái tim|corações|hati|cœurs|หัวใจ|दिल|愛心
herbs|허브|herbs|ハーブ|香草|hierbas|thảo mộc|ervas|tanaman herbal|herbes|สมุนไพร|जड़ी-बूटियाँ|香草
hibiscus|히비스커스|hibiscus|ハイビスカス|扶桑花|hibiscos|hoa dâm bụt|hibiscos|kembang sepatu|hibiscus|ดอกชบา|गुड़हल|扶桑花
hills|언덕|hills|丘|山丘|colinas|đồi|colinas|bukit|collines|เนินเขา|पहाड़ियाँ|山丘
holi|홀리 축제 거리|a Holi street festival|ホーリー祭の通り|洒红节街道|una calle en Holi|đường phố lễ Holi|uma rua em festa de Holi|jalan festival Holi|une rue en fête de Holi|ถนนเทศกาลโฮลี|होली का उत्सव|灑紅節街道
holly|호랑가시나무|holly|ヒイラギ|冬青|acebo|cây nhựa ruồi|azevinho|daun holly|houx|ใบฮอลลี่|होली की पत्तियाँ|冬青
horseshoe|말굽|a horseshoe|馬蹄|马蹄铁|una herradura|móng ngựa|uma ferradura|tapal kuda|un fer à cheval|เกือกม้า|घोड़े की नाल|馬蹄鐵
hot-air-balloons|열기구|hot-air balloons|熱気球|热气球|globos aerostáticos|khinh khí cầu|balões de ar quente|balon udara|montgolfières|บอลลูนลมร้อน|गर्म हवा के गुब्बारे|熱氣球
hot-chocolate|핫초코|hot chocolate|ホットチョコレート|热可可|chocolate caliente|sô-cô-la nóng|chocolate quente|cokelat panas|chocolat chaud|โกโก้ร้อน|हॉट चॉकलेट|熱可可
hydrangeas|수국|hydrangeas|紫陽花|绣球花|hortensias|hoa cẩm tú cầu|hortênsias|bunga hortensia|hortensias|ดอกไฮเดรนเยีย|हाइड्रेंजिया|繡球花
ice-cream|아이스크림|ice cream|アイスクリーム|冰淇淋|helado|kem|sorvete|es krim|glaces|ไอศกรีม|आइसक्रीम|冰淇淋
indian-flag|인도 국기|the Indian flag|インド国旗|印度国旗|la bandera de la India|quốc kỳ Ấn Độ|a bandeira da Índia|bendera India|le drapeau indien|ธงชาติอินเดีย|भारतीय तिरंगा|印度國旗
kalash|칼라쉬 항아리|a kalash pot|カラシュの壺|圣水壶|un kalash|bình kalash|um kalash|kendi kalash|un kalash|หม้อกาลาศ|कलश|聖水壺
kites|연|kites|凧|风筝|cometas|diều|pipas|layang-layang|cerfs-volants|ว่าว|पतंगें|風箏
koi|잉어|koi fish|鯉|锦鲤|peces koi|cá koi|carpas koi|ikan koi|carpes koï|ปลาคาร์ป|कोई मछली|錦鯉
korean-food|한식 상차림|a Korean meal|韓国料理|韩式餐桌|comida coreana|món ăn Hàn Quốc|comida coreana|hidangan Korea|un repas coréen|อาหารเกาหลี|कोरियाई भोजन|韓式餐桌
lake|호수|a lake|湖|湖泊|un lago|hồ nước|um lago|danau|un lac|ทะเลสาบ|झील|湖泊
lanterns|등불|lanterns|ランタン|灯笼|faroles|đèn lồng|lanternas|lentera|lanternes|โคมไฟ|लालटेन|燈籠
laurel-wreath|월계관|a laurel wreath|月桂冠|月桂花环|una corona de laurel|vòng nguyệt quế|uma coroa de louros|mahkota daun salam|une couronne de laurier|มงกุฎใบลอเรล|लॉरेल माला|月桂花環
lavender|라벤더|lavender|ラベンダー|薰衣草|lavanda|hoa oải hương|lavanda|lavender|lavande|ลาเวนเดอร์|लैवेंडर|薰衣草
leaves|나뭇잎|leaves|葉っぱ|树叶|hojas|lá cây|folhas|dedaunan|feuilles|ใบไม้|पत्तियाँ|樹葉
lemon|레몬|lemons|レモン|柠檬|limones|chanh|limões|lemon|citrons|มะนาว|नींबू|檸檬
lemonade|레모네이드|lemonade|レモネード|柠檬水|limonada|nước chanh|limonada|limun|limonade|น้ำมะนาว|नींबू पानी|檸檬水
letter|편지|a letter|手紙|信件|una carta|lá thư|uma carta|surat|une lettre|จดหมาย|पत्र|信件
lighthouse|등대|a lighthouse|灯台|灯塔|un faro|ngọn hải đăng|um farol|mercusuar|un phare|ประภาคาร|प्रकाश स्तंभ|燈塔
lights|불빛|lights|灯り|灯光|luces|ánh đèn|luzes|lampu|lumières|แสงไฟ|रोशनी|燈光
lion|사자|a lion|ライオン|狮子|un león|sư tử|um leão|singa|un lion|สิงโต|शेर|獅子
lotus|연꽃|lotus flowers|蓮の花|莲花|flores de loto|hoa sen|flores de lótus|bunga teratai|fleurs de lotus|ดอกบัว|कमल|蓮花
lucky-pouch|복주머니|a lucky pouch|福袋|福袋|una bolsa de la suerte|túi phúc|uma bolsinha da sorte|kantong keberuntungan|une bourse porte-bonheur|ถุงนำโชค|शुभ पोटली|福袋
macarons|마카롱|macarons|マカロン|马卡龙|macarons|bánh macaron|macarons|makaron|macarons|มาการง|मैकरॉन|馬卡龍
magpies|까치|magpies|カササギ|喜鹊|urracas|chim khách|pegas|burung murai|pies|นกกางเขน|मैगपाई पक्षी|喜鵲
maple-leaves|단풍잎|maple leaves|もみじ|枫叶|hojas de arce|lá phong|folhas de bordo|daun maple|feuilles d’érable|ใบเมเปิล|मेपल के पत्ते|楓葉
marigolds|금잔화|marigolds|マリーゴールド|万寿菊|caléndulas|hoa cúc vạn thọ|cravos-de-defunto|bunga marigold|œillets d’Inde|ดาวเรือง|गेंदे के फूल|萬壽菊
meadow|초원|a meadow|草原|草地|un prado|đồng cỏ|um prado|padang rumput|une prairie|ทุ่งหญ้า|घास का मैदान|草地
milk|우유|milk|ミルク|牛奶|leche|sữa|leite|susu|lait|นม|दूध|牛奶
milky-way|은하수|the Milky Way|天の川|银河|la Vía Láctea|dải Ngân Hà|a Via Láctea|Bima Sakti|la Voie lactée|ทางช้างเผือก|आकाशगंगा|銀河
mint|민트|mint leaves|ミント|薄荷|hojas de menta|lá bạc hà|folhas de hortelã|daun mint|feuilles de menthe|ใบมิ้นต์|पुदीना|薄荷
mist|안개|mist|霧|薄雾|neblina|sương mù|névoa|kabut|brume|หมอก|धुंध|薄霧
modak|모닥 과자|modak sweets|モーダク菓子|莫达克甜点|dulces modak|bánh modak|doces modak|kue modak|douceurs modak|ขนมโมทกะ|मोदक|莫達克甜點
moon|달|the moon|月|月亮|la luna|mặt trăng|a lua|bulan|la lune|พระจันทร์|चाँद|月亮
mosque|모스크|a mosque|モスク|清真寺|una mezquita|nhà thờ Hồi giáo|uma mesquita|masjid|une mosquée|มัสยิด|मस्जिद|清真寺
mountains|산|mountains|山|群山|montañas|núi|montanhas|pegunungan|montagnes|ภูเขา|पहाड़|群山
nest|둥지|a nest|巣|鸟巢|un nido|tổ chim|um ninho|sarang|un nid|รังนก|घोंसला|鳥巢
night-sky|밤하늘|a night sky|夜空|夜空|un cielo nocturno|bầu trời đêm|um céu noturno|langit malam|un ciel nocturne|ท้องฟ้ายามค่ำคืน|रात का आसमान|夜空
owl|부엉이|an owl|フクロウ|猫头鹰|un búho|cú mèo|uma coruja|burung hantu|une chouette|นกฮูก|उल्लू|貓頭鷹
palace|궁전|a palace|宮殿|宫殿|un palacio|cung điện|um palácio|istana|un palais|พระราชวัง|महल|宮殿
palm-trees|야자수|palm trees|ヤシの木|棕榈树|palmeras|cây cọ|palmeiras|pohon palem|palmiers|ต้นปาล์ม|ताड़ के पेड़|棕櫚樹
paper-boats|종이배|paper boats|紙の船|纸船|barcos de papel|thuyền giấy|barquinhos de papel|perahu kertas|bateaux en papier|เรือกระดาษ|कागज़ की नावें|紙船
paper-plane|종이비행기|a paper plane|紙飛行機|纸飞机|un avión de papel|máy bay giấy|um aviãozinho de papel|pesawat kertas|un avion en papier|เครื่องบินกระดาษ|कागज़ का हवाई जहाज़|紙飛機
path|오솔길|a path|小道|小路|un sendero|con đường nhỏ|uma trilha|jalan setapak|un sentier|ทางเดิน|पगडंडी|小路
pattern|전통 문양|a traditional pattern|伝統文様|传统花纹|un patrón tradicional|họa tiết truyền thống|um padrão tradicional|pola tradisional|un motif traditionnel|ลวดลายดั้งเดิม|पारंपरिक नक्काशी|傳統花紋
pavilion|정자|a pavilion|東屋|亭子|un pabellón|đình nghỉ mát|um pavilhão|paviliun|un pavillon|ศาลา|मंडप|亭子
peonies|모란|peonies|牡丹|牡丹|peonías|hoa mẫu đơn|peônias|bunga peoni|pivoines|ดอกโบตั๋น|पियोनी फूल|牡丹
persimmons|감|persimmons|柿|柿子|caquis|quả hồng|caquis|kesemek|kakis|ลูกพลับ|ख़ुरमा|柿子
petals|꽃잎|petals|花びら|花瓣|pétalos|cánh hoa|pétalas|kelopak bunga|pétales|กลีบดอกไม้|पंखुड़ियाँ|花瓣
picnic|소풍|a picnic|ピクニック|野餐|un pícnic|buổi dã ngoại|um piquenique|piknik|un pique-nique|ปิกนิก|पिकनिक|野餐
pier|부두|a pier|桟橋|码头|un muelle|cầu tàu|um píer|dermaga|une jetée|ท่าเรือ|घाट|碼頭
pine|소나무|pine trees|松|松树|pinos|cây thông|pinheiros|pohon pinus|pins|ต้นสน|चीड़ के पेड़|松樹
pinecones|솔방울|pine cones|松ぼっくり|松果|piñas|quả thông|pinhas|buah pinus|pommes de pin|ลูกสน|चीड़ के शंकु|松果
pinwheels|바람개비|pinwheels|風車|风车玩具|molinillos de viento|chong chóng|cata-ventos|kincir angin mainan|moulinets|กังหันลม|फिरकी|風車玩具
playground|놀이터|a playground|公園の遊具|游乐场|un parque infantil|sân chơi|um parquinho|taman bermain|une aire de jeux|สนามเด็กเล่น|खेल का मैदान|遊樂場
plum-blossoms|매화|plum blossoms|梅の花|梅花|flores de ciruelo|hoa mai|flores de ameixeira|bunga plum|fleurs de prunier|ดอกเหมย|बेर के फूल|梅花
poinsettias|포인세티아|poinsettias|ポインセチア|一品红|flores de Pascua|hoa trạng nguyên|bicos-de-papagaio|bunga natal|poinsettias|ดอกคริสต์มาส|पॉइन्सेटिया|聖誕紅
prayer-beads|묵주|prayer beads|数珠|念珠|un rosario|chuỗi hạt cầu nguyện|um terço de oração|tasbih|un chapelet|ลูกประคำ|तस्बीह|念珠
puja-thali|푸자 쟁반|a puja thali|プージャの皿|礼拜托盘|una bandeja puja|khay lễ puja|uma bandeja de puja|nampan puja|un plateau de puja|ถาดบูชา|पूजा की थाली|禮拜托盤
puppies|강아지|puppies|子犬|小狗|cachorritos|cún con|filhotes de cachorro|anak anjing|chiots|ลูกสุนัข|पिल्ले|小狗
rabbit|토끼|a rabbit|うさぎ|兔子|un conejo|thỏ|um coelho|kelinci|un lapin|กระต่าย|खरगोश|兔子
rain|비|rain|雨|雨|lluvia|mưa|chuva|hujan|pluie|ฝน|बारिश|雨
rain-boots|장화|rain boots|長靴|雨靴|botas de lluvia|ủng đi mưa|galochas|sepatu bot hujan|bottes de pluie|รองเท้าบูทกันฝน|बारिश के जूते|雨靴
rainbow|무지개|a rainbow|虹|彩虹|un arcoíris|cầu vồng|um arco-íris|pelangi|un arc-en-ciel|สายรุ้ง|इंद्रधनुष|彩虹
rakhi|라키 팔찌|a rakhi bracelet|ラーキーの腕輪|拉基手链|una pulsera rakhi|vòng tay rakhi|uma pulseira rakhi|gelang rakhi|un bracelet rakhi|สายรักขี|राखी|拉基手鏈
rangoli|랑골리 문양|rangoli art|ランゴーリ|兰戈利彩绘|un rangoli|tranh rangoli|um rangoli|hiasan rangoli|un rangoli|รังโกลี|रंगोली|蘭戈利彩繪
reeds|갈대|reeds|葦|芦苇|juncos|lau sậy|juncos|alang-alang|roseaux|ต้นกก|सरकंडे|蘆葦
reindeer|순록|a reindeer|トナカイ|驯鹿|un reno|tuần lộc|uma rena|rusa kutub|un renne|กวางเรนเดียร์|रेनडियर|馴鹿
ribbon|리본|a ribbon|リボン|丝带|un lazo|ruy băng|uma fita|pita|un ruban|ริบบิ้น|रिबन|緞帶
rice-cake|떡|rice cakes|お餅|年糕|pasteles de arroz|bánh gạo|bolinhos de arroz|kue beras|gâteaux de riz|ขนมต๊อก|चावल के केक|年糕
rice-fields|논|rice fields|田んぼ|稻田|arrozales|ruộng lúa|arrozais|sawah|rizières|ทุ่งนาข้าว|धान के खेत|稻田
river|강|a river|川|河流|un río|dòng sông|um rio|sungai|une rivière|แม่น้ำ|नदी|河流
robin|울새|a robin|コマドリ|知更鸟|un petirrojo|chim cổ đỏ|um pisco-de-peito-ruivo|burung robin|un rouge-gorge|นกโรบิน|रॉबिन पक्षी|知更鳥
roses|장미|roses|バラ|玫瑰|rosas|hoa hồng|rosas|bunga mawar|roses|ดอกกุหลาบ|गुलाब|玫瑰
sailboat|요트|a sailboat|ヨット|帆船|un velero|thuyền buồm|um veleiro|perahu layar|un voilier|เรือใบ|नौका|帆船
santa|산타클로스|Santa Claus|サンタクロース|圣诞老人|Papá Noel|ông già Noel|Papai Noel|Sinterklas|le père Noël|ซานตาคลอส|सांता क्लॉज़|聖誕老人
sarees|사리|sarees|サリー|纱丽|saris|áo sari|sáris|kain sari|saris|ส่าหรี|साड़ियाँ|紗麗
scarecrow|허수아비|a scarecrow|かかし|稻草人|un espantapájaros|bù nhìn|um espantalho|orang-orangan sawah|un épouvantail|หุ่นไล่กา|बिजूका|稻草人
sea|바다|the sea|海|大海|el mar|biển|o mar|laut|la mer|ทะเล|समुद्र|大海
shells|조개껍데기|seashells|貝殻|贝壳|conchas|vỏ sò|conchas|kerang|coquillages|เปลือกหอย|सीपियाँ|貝殼
shrine|사당|a shrine|祭壇|神龛|un altar|điện thờ|um altar|altar|un autel|แท่นบูชา|मंदिर का मंडप|神龕
silk-fabrics|비단 천|silk fabrics|絹の布|丝绸|telas de seda|vải lụa|tecidos de seda|kain sutra|soieries|ผ้าไหม|रेशमी कपड़े|絲綢
sleigh|썰매|a sleigh|そり|雪橇|un trineo|xe trượt tuyết|um trenó|kereta salju|un traîneau|เลื่อนหิมะ|स्लेज|雪橇
snow|눈|snow|雪|白雪|nieve|tuyết|neve|salju|neige|หิมะ|बर्फ़|白雪
snow-globe|스노볼|a snow globe|スノードーム|水晶球|una bola de nieve|quả cầu tuyết|um globo de neve|bola salju|une boule à neige|ลูกแก้วหิมะ|स्नो ग्लोब|雪花水晶球
snowman|눈사람|a snowman|雪だるま|雪人|un muñeco de nieve|người tuyết|um boneco de neve|manusia salju|un bonhomme de neige|ตุ๊กตาหิมะ|हिममानव|雪人
songpyeon|송편|songpyeon rice cakes|ソンピョン|松饼|pasteles songpyeon|bánh songpyeon|bolinhos songpyeon|kue songpyeon|gâteaux songpyeon|ขนมซงพยอน|सोंगप्योन|松餅
sprout|새싹|a sprout|新芽|嫩芽|un brote|mầm non|um broto|tunas|une pousse|ต้นกล้า|अंकुर|嫩芽
stars|별|stars|星|星星|estrellas|ngôi sao|estrelas|bintang|étoiles|ดวงดาว|तारे|星星
strawberries|딸기|strawberries|いちご|草莓|fresas|dâu tây|morangos|stroberi|fraises|สตรอว์เบอร์รี|स्ट्रॉबेरी|草莓
stream|시냇물|a stream|小川|小溪|un arroyo|dòng suối|um riacho|sungai kecil|un ruisseau|ลำธาร|झरना-धारा|小溪
street|거리|a street|街|街道|una calle|con phố|uma rua|jalan|une rue|ถนน|गली|街道
sun|해님|the sun|太陽|太阳|el sol|mặt trời|o sol|matahari|le soleil|ดวงอาทิตย์|सूरज|太陽
sunflowers|해바라기|sunflowers|ひまわり|向日葵|girasoles|hoa hướng dương|girassóis|bunga matahari|tournesols|ดอกทานตะวัน|सूरजमुखी|向日葵
sunlight|햇살|sunlight|日差し|阳光|luz del sol|ánh nắng|luz do sol|sinar matahari|lumière du soleil|แสงแดด|धूप|陽光
sunrise|일출|a sunrise|日の出|日出|un amanecer|bình minh|um nascer do sol|matahari terbit|un lever de soleil|พระอาทิตย์ขึ้น|सूर्योदय|日出
sunset|노을|a sunset|夕焼け|晚霞|una puesta de sol|hoàng hôn|um pôr do sol|matahari terbenam|un coucher de soleil|พระอาทิตย์ตก|सूर्यास्त|晚霞
swans|백조|swans|白鳥|天鹅|cisnes|thiên nga|cisnes|angsa|cygnes|หงส์|हंस|天鵝
sweets|과자|sweets|お菓子|甜点|dulces|bánh kẹo|doces|manisan|douceurs|ขนมหวาน|मिठाइयाँ|甜點
swing|그네|a swing|ブランコ|秋千|un columpio|xích đu|um balanço|ayunan|une balançoire|ชิงช้า|झूला|鞦韆
tea|차|tea|お茶|茶|té|trà|chá|teh|thé|ชา|चाय|茶
tea-fields|녹차밭|tea fields|茶畑|茶园|campos de té|đồi chè|plantações de chá|kebun teh|champs de thé|ไร่ชา|चाय के बागान|茶園
teddy-bear|곰 인형|a teddy bear|テディベア|泰迪熊|un osito de peluche|gấu bông|um ursinho de pelúcia|boneka beruang|un ours en peluche|ตุ๊กตาหมี|टेडी बियर|泰迪熊
temple|사원|a temple|寺院|寺庙|un templo|ngôi đền|um templo|kuil|un temple|วัด|मंदिर|寺廟
terrace|테라스|a terrace|テラス|露台|una terraza|sân hiên|um terraço|teras|une terrasse|ระเบียง|छत|露臺
toy-train|장난감 기차|a toy train|おもちゃの汽車|玩具火车|un tren de juguete|tàu đồ chơi|um trenzinho de brinquedo|kereta mainan|un petit train en bois|รถไฟของเล่น|खिलौना ट्रेन|玩具火車
tree|나무|a tree|木|大树|un árbol|cái cây|uma árvore|pohon|un arbre|ต้นไม้|पेड़|大樹
trophy|트로피|a trophy|トロフィー|奖杯|un trofeo|cúp|um troféu|piala|un trophée|ถ้วยรางวัล|ट्रॉफी|獎盃
tteokguk|떡국|tteokguk rice cake soup|トックク|年糕汤|sopa tteokguk|canh bánh gạo tteokguk|sopa tteokguk|sup tteokguk|soupe tteokguk|ซุปต๊อกกุก|त्तोकगुक सूप|年糕湯
tulips|튤립|tulips|チューリップ|郁金香|tulipanes|hoa tulip|tulipas|bunga tulip|tulipes|ทิวลิป|ट्यूलिप|鬱金香
umbrella|우산|an umbrella|傘|雨伞|un paraguas|chiếc ô|um guarda-chuva|payung|un parapluie|ร่ม|छाता|雨傘
vegetables|채소|vegetables|野菜|蔬菜|verduras|rau củ|legumes|sayuran|légumes|ผัก|सब्ज़ियाँ|蔬菜
village|마을|a village|村|村庄|un pueblo|ngôi làng|uma vila|desa|un village|หมู่บ้าน|गाँव|村莊
waterfall|폭포|a waterfall|滝|瀑布|una cascada|thác nước|uma cachoeira|air terjun|une cascade|น้ำตก|झरना|瀑布
waves|파도|waves|波|海浪|olas|sóng biển|ondas|ombak|vagues|คลื่น|लहरें|海浪
wedding-aisle|결혼식 통로|a wedding aisle|バージンロード|婚礼通道|un pasillo nupcial|lối đi lễ cưới|um corredor de casamento|lorong pernikahan|une allée de mariage|ทางเดินงานแต่ง|विवाह का गलियारा|婚禮走道
wedding-arch|웨딩 아치|a wedding arch|ウェディングアーチ|婚礼拱门|un arco de boda|cổng hoa cưới|um arco de casamento|gerbang pernikahan|une arche de mariage|ซุ้มงานแต่ง|विवाह मेहराब|婚禮拱門
wedding-rings|결혼반지|wedding rings|結婚指輪|婚戒|anillos de boda|nhẫn cưới|alianças|cincin kawin|alliances|แหวนแต่งงาน|शादी की अंगूठियाँ|婚戒
wheat-field|밀밭|a wheat field|麦畑|麦田|un trigal|cánh đồng lúa mì|um campo de trigo|ladang gandum|un champ de blé|ทุ่งข้าวสาลี|गेहूँ का खेत|麥田
wildflowers|들꽃|wildflowers|野の花|野花|flores silvestres|hoa dại|flores silvestres|bunga liar|fleurs sauvages|ดอกไม้ป่า|जंगली फूल|野花
willow|버드나무|a willow|柳|柳树|un sauce|cây liễu|um salgueiro|pohon willow|un saule|ต้นหลิว|विलो का पेड़|柳樹
windmill|풍차|a windmill|風車小屋|风车|un molino de viento|cối xay gió|um moinho de vento|kincir angin|un moulin à vent|กังหันลมโบราณ|पवनचक्की|風車
window|창가|a window|窓辺|窗边|una ventana|khung cửa sổ|uma janela|jendela|une fenêtre|หน้าต่าง|खिड़की|窗邊
wisteria|등나무꽃|wisteria|藤の花|紫藤|glicinias|hoa tử đằng|glicínias|bunga wisteria|glycines|ดอกวิสทีเรีย|विस्टेरिया|紫藤
wreath|리스|a wreath|リース|花环|una corona de flores|vòng hoa|uma guirlanda de flores|karangan bunga|une couronne de fleurs|พวงมาลัย|पुष्पमाला|花圈
yut-nori|윷놀이|yut nori sticks|ユンノリ|尤茨游戏|palos de yut nori|trò chơi yut nori|varetas de yut nori|tongkat yut nori|bâtonnets de yut nori|ไม้ยุตโนรี|युत नोरी खेल|擲柶遊戲
`;

/** motif → { lang: word } */
export const MOTIF_WORDS = Object.fromEntries(TABLE.trim().split('\n').map((line) => {
  const [key, ...words] = line.split('|');
  if (words.length !== MOTIF_LANGS.length) throw new Error(`motif-words: ${key} has ${words.length} words`);
  return [key, Object.fromEntries(MOTIF_LANGS.map((l, i) => [l, words[i]]))];
}));
