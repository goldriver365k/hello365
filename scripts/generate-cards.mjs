// Generates src/data/cards.json — the initial 100 HelloCard365 greeting cards.
// Backgrounds are PROCEDURAL PLACEHOLDERS drawn by src/lib/cardArt.ts (license.status = "placeholder").
// When final artwork (WebP) is produced, set `image` and change license.status to "final".
// Usage: node scripts/generate-cards.mjs
import { writeFileSync, readFileSync, existsSync } from 'node:fs';

// Keep final artwork already imported (scripts/import_backgrounds.py) when regenerating.
const OUT = new URL('../src/data/cards.json', import.meta.url);
const previous = existsSync(OUT) ? Object.fromEntries(JSON.parse(readFileSync(OUT, 'utf8')).map((c) => [c.id, c])) : {};

const M = {
  'good-morning': [
    ['좋은 아침입니다', '오늘도 건강하고 행복한 하루 보내세요.', 'Good Morning!', 'Wishing you a beautiful and happy day.'],
    ['상쾌한 아침이에요', '맑은 공기처럼 기분 좋은 하루 되세요.', 'Fresh Morning!', 'May your day feel as fresh as the morning air.'],
    ['좋은 아침', '당신의 하루에 따뜻한 햇살이 가득하길 바랍니다.', 'Good Morning', 'May warm sunshine fill your whole day.'],
    ['안녕하세요, 좋은 아침!', '웃음이 끊이지 않는 하루 되세요.', 'Hello, Good Morning!', 'Have a day full of smiles.'],
    ['오늘도 반가운 아침', '소중한 당신께 따뜻한 인사를 전합니다.', 'A Lovely Morning', 'Sending warm greetings to someone special.'],
    ['기분 좋은 아침입니다', '좋은 일만 가득한 하루 되세요.', 'Happy Morning!', 'Wishing you nothing but good things today.'],
    ['좋은 아침이에요', '커피 한 잔의 여유와 함께 힘찬 하루 시작하세요.', 'Good Morning', 'Enjoy your coffee and start the day with energy.'],
    ['햇살 좋은 아침', '오늘 하루도 평안하고 즐겁게 보내세요.', 'Sunny Morning', 'Have a peaceful and joyful day.'],
    ['좋은 아침입니다', '당신의 미소가 오늘을 더 빛나게 합니다.', 'Good Morning!', 'Your smile makes today brighter.'],
    ['새로운 하루의 시작', '오늘도 멋진 하루가 기다리고 있어요.', 'A New Day Begins', 'A wonderful day is waiting for you.'],
    ['좋은 아침', '건강 챙기시고 행복한 하루 보내세요.', 'Good Morning', 'Take care of yourself and have a happy day.'],
    ['상쾌한 하루 되세요', '오늘 아침도 당신을 응원합니다.', 'Have a Fresh Day', 'Cheering for you this morning.'],
    ['좋은 아침입니다', '마음까지 따뜻해지는 하루 되세요.', 'Good Morning!', 'May your heart feel warm all day long.'],
    ['아침 인사 드립니다', '오늘도 감사한 마음으로 시작해요.', 'Morning Greetings', 'Let us begin today with a grateful heart.'],
    ['좋은 아침이에요', '작은 행복들이 모여 큰 기쁨이 되는 하루 되세요.', 'Good Morning', 'May small joys add up to great happiness today.'],
    ['활기찬 아침', '힘차게 웃으며 오늘을 맞이해요.', 'An Energetic Morning', 'Greet the day with a big smile.'],
    ['좋은 아침입니다', '오늘 하루도 무탈하시길 바랍니다.', 'Good Morning!', 'Wishing you a safe and smooth day.'],
    ['반가운 아침 인사', '보고 싶은 마음 담아 인사 전합니다.', 'Morning Hello', 'Sending this greeting with warm thoughts of you.'],
    ['좋은 아침', '꽃처럼 활짝 피어나는 하루 되세요.', 'Good Morning', 'May your day bloom like a flower.'],
    ['맑은 아침입니다', '가벼운 발걸음으로 즐거운 하루 보내세요.', 'A Clear Morning', 'Step lightly into a joyful day.'],
    ['좋은 아침이에요', '오늘도 당신이 있어 참 좋습니다.', 'Good Morning', 'I am so glad to have you in my life.'],
    ['포근한 아침', '따뜻한 차 한 잔처럼 편안한 하루 되세요.', 'A Cozy Morning', 'Have a day as comforting as a warm cup of tea.'],
    ['좋은 아침입니다', '건강과 행복이 늘 함께하길 바랍니다.', 'Good Morning!', 'May health and happiness always be with you.'],
    ['힘내세요, 좋은 아침!', '오늘 하루도 잘 해내실 거예요.', 'Good Morning, You Can Do It!', 'You will do great today.'],
    ['좋은 아침', '감사와 기쁨이 넘치는 하루 되세요.', 'Good Morning', 'Have a day overflowing with gratitude and joy.'],
    ['산뜻한 아침', '좋은 사람들과 좋은 시간 보내세요.', 'A Bright Morning', 'Enjoy good times with good people.'],
    ['좋은 아침입니다', '오늘의 햇살이 당신을 환하게 비춰주길.', 'Good Morning!', 'May today\'s sunshine light up your way.'],
    ['평안한 아침', '몸도 마음도 편안한 하루 되세요.', 'A Peaceful Morning', 'Wishing you peace of body and mind today.'],
    ['좋은 아침이에요', '행운이 함께하는 기분 좋은 하루 되세요.', 'Good Morning', 'Have a lucky and cheerful day.'],
    ['오늘도 좋은 아침', '사랑하는 마음을 담아 인사합니다.', 'Another Good Morning', 'Greeting you with love today.'],
  ],
  health: [
    ['늘 건강하세요', '건강이 최고의 행복입니다.', 'Stay Healthy', 'Good health is the greatest happiness.'],
    ['건강 기원', '오늘도 아프지 말고 건강하세요.', 'Wishing You Health', 'Stay well and healthy today.'],
    ['건강하게 지내세요', '몸도 마음도 튼튼한 하루 되세요.', 'Be Well', 'Strong in body, calm in mind.'],
    ['건강이 제일이에요', '식사 잘 챙기시고 푹 쉬세요.', 'Health Comes First', 'Eat well and rest well.'],
    ['건강을 빕니다', '언제나 활기차고 건강하시길.', 'Wishing You Good Health', 'May you always be lively and healthy.'],
    ['오늘도 건강하게', '가벼운 산책으로 상쾌한 하루 보내세요.', 'Healthy Today', 'Enjoy a light walk and a refreshing day.'],
    ['건강하세요', '당신의 건강을 늘 기도합니다.', 'Be Healthy', 'Always praying for your good health.'],
    ['환절기 건강 조심하세요', '따뜻하게 입고 감기 조심하세요.', 'Take Care This Season', 'Dress warmly and stay well.'],
    ['건강한 하루', '물 많이 드시고 건강 챙기세요.', 'A Healthy Day', 'Drink plenty of water and take care.'],
    ['무병장수하세요', '오래오래 건강하게 함께해요.', 'Long and Healthy Life', 'Let us stay healthy together for many years.'],
    ['건강 잘 챙기세요', '무리하지 마시고 편안한 하루 되세요.', 'Take Good Care', 'Do not overdo it — have a relaxing day.'],
    ['튼튼한 하루', '웃음이 최고의 보약입니다.', 'A Strong Day', 'Laughter is the best medicine.'],
    ['건강을 기원합니다', '하루하루 더 건강해지시길.', 'Wishing You Wellness', 'May you grow healthier day by day.'],
    ['몸 건강히 지내세요', '보고 싶은 마음 담아 건강을 빕니다.', 'Stay Well', 'Missing you and wishing you good health.'],
    ['건강한 미소', '건강한 웃음이 가득한 하루 되세요.', 'A Healthy Smile', 'Have a day full of healthy laughter.'],
  ],
  happiness: [
    ['행복하세요', '오늘 하루 행복이 가득하길 바랍니다.', 'Be Happy', 'May your day be filled with happiness.'],
    ['행복한 하루', '작은 일에도 웃을 수 있는 하루 되세요.', 'A Happy Day', 'Find reasons to smile in little things.'],
    ['늘 행복하세요', '당신의 행복을 진심으로 응원합니다.', 'Always Be Happy', 'Sincerely cheering for your happiness.'],
    ['행복 가득', '좋은 일들이 줄줄이 찾아오길.', 'Full of Happiness', 'May good things come your way, one after another.'],
    ['기쁨 가득한 하루', '마음이 즐거운 하루 되세요.', 'A Joyful Day', 'Have a day that delights your heart.'],
    ['행복을 전해요', '이 카드에 작은 행복을 담아 보냅니다.', 'Sending Happiness', 'Sending a little happiness with this card.'],
    ['오늘도 행복하게', '웃음꽃이 활짝 피는 하루 되세요.', 'Happy Today', 'May laughter bloom all day long.'],
    ['행복한 순간들', '소중한 순간들을 마음껏 누리세요.', 'Happy Moments', 'Enjoy every precious moment.'],
    ['행복이 함께하길', '당신 곁에 늘 행복이 머물길.', 'Happiness Be With You', 'May happiness always stay by your side.'],
    ['마음까지 행복하게', '따뜻한 마음이 전해지는 하루 되세요.', 'Happy at Heart', 'May warmth reach your heart today.'],
  ],
  thanks: [
    ['감사합니다', '늘 곁에 있어 주셔서 고맙습니다.', 'Thank You', 'Thank you for always being there.'],
    ['고맙습니다', '당신 덕분에 오늘도 행복합니다.', 'Thanks So Much', 'Because of you, I am happy today.'],
    ['감사한 마음', '베풀어 주신 사랑에 감사드립니다.', 'With Gratitude', 'Grateful for all the love you have given.'],
    ['진심으로 감사드려요', '따뜻한 마음 잊지 않겠습니다.', 'Heartfelt Thanks', 'I will never forget your kindness.'],
    ['언제나 고마워요', '함께해 주셔서 감사합니다.', 'Always Grateful', 'Thank you for being with me.'],
    ['감사합니다', '오늘 하루도 감사한 일들로 가득하길.', 'Thank You', 'May today be full of things to be thankful for.'],
    ['고마운 당신께', '당신은 제게 큰 선물입니다.', 'To Someone Special', 'You are a wonderful gift to me.'],
    ['감사의 인사', '작은 마음이지만 감사를 전합니다.', 'A Note of Thanks', 'A small card with a big thank you.'],
    ['늘 감사해요', '변함없는 응원에 고맙습니다.', 'Always Thankful', 'Thank you for your constant support.'],
    ['감사한 하루', '감사하는 마음이 행복을 부릅니다.', 'A Grateful Day', 'A grateful heart invites happiness.'],
  ],
  luck: [
    ['행운을 빕니다', '오늘 좋은 소식이 찾아오길 바랍니다.', 'Good Luck', 'Hoping good news finds you today.'],
    ['행운 가득', '네잎클로버처럼 행운이 함께하길.', 'Full of Luck', 'May luck be with you like a four-leaf clover.'],
    ['대박 나세요', '하시는 일 모두 잘되길 바랍니다.', 'Wishing You Success', 'May everything you do go well.'],
    ['좋은 일만 가득', '복이 넘치는 하루 되세요.', 'Only Good Things', 'Have a day overflowing with blessings.'],
    ['행운의 하루', '뜻밖의 기쁨이 찾아오는 날 되세요.', 'A Lucky Day', 'May a happy surprise come your way.'],
    ['복 많이 받으세요', '건강과 행운이 늘 함께하길.', 'Many Blessings', 'May health and luck always be with you.'],
    ['황금빛 행운', '반짝이는 행운이 당신께 가길.', 'Golden Luck', 'Sending sparkling luck your way.'],
    ['소원 성취하세요', '바라는 모든 일이 이루어지길.', 'May Your Wishes Come True', 'May all your wishes come true.'],
    ['행운이 함께해요', '오늘도 좋은 기운 받으세요.', 'Luck Is With You', 'Feel the good energy today.'],
    ['좋은 기운 보내요', '당신에게 행운의 기운을 보냅니다.', 'Sending Good Vibes', 'Sending lucky vibes to you.'],
  ],
  evening: [
    ['좋은 저녁입니다', '오늘 하루도 수고 많으셨습니다.', 'Good Evening', 'You worked hard today — well done.'],
    ['편안한 밤 되세요', '포근하고 달콤한 꿈 꾸세요.', 'Have a Restful Night', 'Sweet and cozy dreams to you.'],
    ['좋은 밤', '오늘의 피로는 훌훌 털어버리세요.', 'Good Night', 'Let go of today\'s tiredness.'],
    ['수고하셨어요', '따뜻한 저녁 시간 보내세요.', 'Well Done Today', 'Enjoy a warm and relaxing evening.'],
    ['평안한 저녁', '가족과 함께 행복한 저녁 되세요.', 'A Peaceful Evening', 'Have a happy evening with your family.'],
    ['잘 자요', '내일도 좋은 하루가 기다려요.', 'Sleep Well', 'Another good day awaits tomorrow.'],
    ['포근한 밤', '별빛처럼 반짝이는 꿈 꾸세요.', 'A Cozy Night', 'Dream dreams as bright as the stars.'],
    ['좋은 저녁이에요', '맛있는 저녁 드시고 푹 쉬세요.', 'Good Evening', 'Enjoy a tasty dinner and rest well.'],
    ['오늘도 고생 많았어요', '편히 쉬고 내일 또 힘내요.', 'You Did Great Today', 'Rest easy and recharge for tomorrow.'],
    ['굿나잇', '달빛이 당신의 밤을 지켜주길.', 'Good Night', 'May the moonlight watch over your night.'],
  ],
  birthday: [
    ['생일 축하합니다', '태어나 주셔서 고맙습니다. 행복한 생일 되세요!', 'Happy Birthday!', 'Thank you for being born. Have a wonderful birthday!'],
    ['축하해요!', '오늘은 세상에서 가장 특별한 날이에요.', 'Congratulations!', 'Today is the most special day in the world.'],
    ['생일 축하해요', '올 한 해도 건강하고 행복하세요.', 'Happy Birthday', 'Wishing you a healthy and happy year ahead.'],
    ['진심으로 축하드립니다', '기쁜 일이 가득한 날 되세요.', 'Warmest Congratulations', 'May your day be full of joy.'],
    ['행복한 생일', '당신의 모든 꿈이 이루어지길.', 'Happy Birthday', 'May all your dreams come true.'],
  ],
  weekday: [
    ['행복한 월요일', '한 주의 시작, 힘차게 출발해요!', 'Happy Monday', 'A fresh week — let us start strong!'],
    ['힘찬 화요일', '오늘도 활기차게 보내세요.', 'Terrific Tuesday', 'Have an energetic Tuesday.'],
    ['기분 좋은 수요일', '한 주의 절반, 조금만 더 힘내요.', 'Wonderful Wednesday', 'Halfway there — keep going!'],
    ['즐거운 목요일', '주말이 가까워지고 있어요.', 'Thankful Thursday', 'The weekend is getting closer.'],
    ['신나는 금요일', '한 주 동안 수고 많으셨어요!', 'Happy Friday', 'Great job this week!'],
    ['여유로운 토요일', '편안하고 즐거운 주말 보내세요.', 'Relaxing Saturday', 'Enjoy a relaxing weekend.'],
    ['행복한 일요일', '충전하는 일요일 되세요.', 'Happy Sunday', 'Recharge and enjoy your Sunday.'],
  ],
  season: [
    ['새해 복 많이 받으세요', '새해에도 건강과 행복이 가득하길 바랍니다.', 'Happy New Year', 'Wishing you health and happiness in the new year.'],
    ['메리 크리스마스', '따뜻하고 행복한 성탄절 보내세요.', 'Merry Christmas', 'Wishing you a warm and joyful Christmas.'],
    ['즐거운 명절 보내세요', '가족과 함께 풍성하고 행복한 명절 되세요.', 'Happy Holidays', 'Enjoy a joyful holiday with your family.'],
  ],
};


// ── 수정지시서(무료 서비스 전환)에서 추가된 인사 종류 — 초기 100장 외 추가 카드 ──
const EXTRA = {
  'good-day': [
    ['좋은 하루 되세요', '오늘 하루도 웃음 가득한 날 되세요.', 'Have a Good Day', 'May your day be full of smiles.'],
    ['멋진 하루', '당신의 하루가 반짝반짝 빛나길.', 'A Wonderful Day', 'May your day shine bright.'],
    ['즐거운 하루', '좋은 일들이 하나씩 찾아오는 하루 되세요.', 'A Joyful Day', 'May good things find you one by one.'],
    ['편안한 하루', '마음 편히 쉬어 가는 하루 되세요.', 'A Relaxing Day', 'Take it easy and enjoy your day.'],
    ['오늘도 화이팅', '좋은 하루 보내고 저녁에 웃으며 만나요.', 'You Got This Today', 'Have a great day and smile tonight.'],
  ],
  love: [
    ['사랑해요', '언제나 당신을 생각하고 있어요.', 'I Love You', 'You are always on my mind.'],
    ['사랑을 담아', '당신이 있어 매일이 행복합니다.', 'With Love', 'Every day is happy because of you.'],
    ['보고 싶어요', '오늘도 당신이 많이 보고 싶어요.', 'I Miss You', 'I miss you so much today.'],
    ['소중한 당신', '당신은 나의 가장 큰 행복입니다.', 'My Dearest', 'You are my greatest happiness.'],
    ['늘 고맙고 사랑해요', '곁에 있어 줘서 정말 고마워요.', 'Thank You, My Love', 'Thank you for being by my side.'],
  ],
  friendship: [
    ['친구야, 고마워', '늘 곁에 있어 줘서 든든해.', 'Thank You, Friend', 'I am grateful you are always there.'],
    ['우리 우정 영원히', '오랜 친구가 최고의 선물이야.', 'Friends Forever', 'An old friend is the best gift.'],
    ['보고 싶다, 친구야', '조만간 차 한잔 하자.', 'Miss You, Friend', 'Let us catch up over tea soon.'],
    ['좋은 친구', '너와 함께라서 웃을 일이 많아.', 'Good Friends', 'With you, there is always a reason to smile.'],
    ['친구에게', '오늘도 행복한 하루 보내길 바라.', 'To My Friend', 'Wishing you a happy day today.'],
  ],
  cheer: [
    ['힘내세요!', '당신은 잘 해낼 수 있어요.', 'You Can Do It!', 'I believe in you.'],
    ['응원합니다', '당신의 모든 도전을 응원해요.', 'Cheering for You', 'I support every step you take.'],
    ['조금만 더 힘내요', '좋은 날이 곧 찾아올 거예요.', 'Hang In There', 'Better days are coming soon.'],
    ['당신을 믿어요', '지금처럼만 하면 충분해요.', 'I Believe in You', 'Just keep going — you are doing great.'],
    ['파이팅!', '오늘도 당신의 꿈을 향해!', 'Go for It!', 'Keep reaching for your dreams!'],
  ],
  comfort: [
    ['괜찮아요', '힘든 날도 지나가요. 곁에 있을게요.', 'It Will Be Okay', 'Hard days pass. I am here for you.'],
    ['토닥토닥', '오늘 하루 정말 수고 많았어요.', 'There, There', 'You did so well today.'],
    ['위로를 전해요', '마음이 조금이나마 편안해지길 바랍니다.', 'Sending Comfort', 'I hope your heart feels a little lighter.'],
    ['함께할게요', '혼자가 아니에요. 언제든 이야기해요.', 'You Are Not Alone', 'I am always here to listen.'],
    ['따뜻한 마음을', '당신을 위해 기도합니다.', 'Thinking of You', 'Keeping you in my thoughts and prayers.'],
  ],
  celebrate: [
    ['축하합니다!', '정말 기쁜 소식이에요. 진심으로 축하해요.', 'Congratulations!', 'What wonderful news — congratulations!'],
    ['합격 축하해요', '그동안의 노력이 빛을 발했네요.', 'Congrats on Passing', 'All your hard work paid off.'],
    ['결혼 축하합니다', '두 분의 앞날에 행복이 가득하길.', 'Happy Wedding', 'Wishing you a lifetime of happiness together.'],
    ['결혼기념일 축하해요', '함께한 날들보다 더 행복한 날들이 이어지길.', 'Happy Anniversary', 'May the years ahead be even happier.'],
    ['새 출발을 응원해요', '새로운 시작을 진심으로 축하합니다.', 'Congrats on Your New Start', 'Best wishes on your new beginning.'],
  ],
  'good-night': [
    ['좋은 밤 되세요', '오늘 밤 푹 주무시고 행복한 꿈 꾸세요.', 'Good Night', 'Sleep well and have sweet dreams.'],
    ['편안한 밤', '하루의 피로가 모두 풀리길 바랍니다.', 'A Peaceful Night', 'May all your tiredness melt away.'],
    ['잘 자요', '별빛이 당신의 꿈을 지켜줄 거예요.', 'Sweet Dreams', 'May the stars watch over your dreams.'],
    ['포근한 밤 되세요', '따뜻한 이불 속에서 푹 쉬세요.', 'Cozy Night', 'Rest well under a warm blanket.'],
    ['내일 또 만나요', '좋은 꿈 꾸고 상쾌한 아침 맞이하세요.', 'See You Tomorrow', 'Dream well and wake up refreshed.'],
  ],
  seasons: [
    ['따뜻한 봄날', '꽃향기 가득한 봄처럼 행복하세요.', 'Hello, Spring', 'Be as happy as a spring full of flowers.'],
    ['시원한 여름', '무더위 건강 조심하시고 시원한 하루 보내세요.', 'Hello, Summer', 'Stay cool and healthy this summer.'],
    ['풍성한 가을', '높고 푸른 하늘처럼 마음도 넉넉한 가을 되세요.', 'Hello, Autumn', 'Wishing you a rich and beautiful autumn.'],
    ['포근한 겨울', '추운 날씨에 감기 조심하시고 따뜻하게 보내세요.', 'Hello, Winter', 'Stay warm and healthy this winter.'],
  ],
};

const THEMES = {
  'good-morning': ['sunrise', 'coffee', 'flowers', 'nature', 'watercolor', 'sea'],
  health: ['nature', 'leaves', 'watercolor', 'sunrise', 'simple'],
  happiness: ['flowers', 'hearts', 'watercolor', 'golden', 'animal'],
  thanks: ['flowers', 'simple', 'watercolor', 'hearts'],
  luck: ['clover', 'golden', 'clover', 'golden', 'sunrise'],
  evening: ['night', 'night', 'sea', 'watercolor'],
  birthday: ['cake', 'hearts', 'cake', 'golden', 'flowers'],
  weekday: ['sunrise', 'coffee', 'flowers', 'clover', 'golden', 'animal', 'nature'],
  season: ['golden', 'snow', 'leaves'],
  'good-day': ['sunrise', 'flowers', 'watercolor', 'nature', 'golden'],
  love: ['hearts', 'flowers', 'hearts', 'watercolor', 'hearts'],
  friendship: ['flowers', 'animal', 'coffee', 'watercolor', 'nature'],
  cheer: ['golden', 'sunrise', 'clover', 'golden', 'sunrise'],
  comfort: ['watercolor', 'nature', 'simple', 'sea', 'watercolor'],
  celebrate: ['cake', 'golden', 'flowers', 'hearts', 'golden'],
  'good-night': ['night', 'night', 'night', 'snow', 'night'],
  seasons: ['flowers', 'sea', 'leaves', 'snow'],
};
const PALETTES = {
  sunrise: [['#FFB36B', '#FFDCA8', '#FF7E5F'], ['#F9D976', '#F39F86', '#E9A23B'], ['#FFC3A0', '#FFAFBD', '#FF8C6B']],
  coffee: [['#F3E3CF', '#C69C6D', '#7B4A2A'], ['#FBEBD9', '#D9A97A', '#6E4127']],
  flowers: [['#FFE4EC', '#F7A8C0', '#E85D8A'], ['#FFF1D6', '#FFC857', '#F28C8C'], ['#EEE6FF', '#B79CFF', '#F6A6C9']],
  nature: [['#CDEFD8', '#7CC49A', '#3E8E63'], ['#D7ECFF', '#8FC1E8', '#4E8C5E']],
  watercolor: [['#FDF2E9', '#F8C8A8', '#A8D8EA'], ['#F4F1FF', '#C7B8F5', '#F9C6D3'], ['#EFFAF4', '#A8E6CF', '#FFD3B6']],
  sea: [['#D8F1FF', '#7FC8F8', '#2E86C1']],
  leaves: [['#FFF4E0', '#F2A65A', '#C0392B'], ['#EAF7E5', '#8BC34A', '#4C8C2B']],
  simple: [['#FFFCF5', '#E9A23B', '#B9761A'], ['#FFF8F0', '#D8B48A', '#8B5E3C']],
  hearts: [['#FFE8EE', '#FF8FAB', '#E63E6D']],
  golden: [['#FFF6DC', '#F2C14E', '#B8860B'], ['#2B2116', '#E9A23B', '#FFD27A']],
  animal: [['#FFF5E6', '#F4B183', '#8B5E3C'], ['#EAF6FF', '#9CC9EE', '#5B4636']],
  clover: [['#EAF8E6', '#6BBF59', '#2E7D32'], ['#F3FBEF', '#8ED16F', '#3B8F2F']],
  night: [['#0F1E3D', '#24407A', '#F7E27E'], ['#1B1035', '#3E2A78', '#FFD27A']],
  cake: [['#FFF0F5', '#FFB6C1', '#8E7CC3'], ['#FFF8E1', '#FFCC80', '#4FC3F7']],
  snow: [['#EAF4FF', '#B8D8F8', '#2C5F8A']],
};
const FONTS = ['noto-sans', 'noto-serif', 'gowun', 'nanum-pen', 'jua'];
const DARK_THEMES = new Set(['night']);

const cards = [];
let n = 0;
for (const [category, list] of [...Object.entries(M), ...Object.entries(EXTRA)]) {
  list.forEach((m, i) => {
    n++;
    const themes = THEMES[category];
    const theme = themes[i % themes.length];
    const pals = PALETTES[theme];
    const palette = pals[i % pals.length];
    const dark = DARK_THEMES.has(theme) || palette[0] === '#2B2116';
    const position = ['center', 'bottom', 'top'][(i + n) % 3];
    const id = `${category}-${String(i + 1).padStart(3, '0')}`;
    const card = {
      id,
      category,
      art: { theme, palette, seed: n * 7919 },
      image: null,
      text: {
        ko: { title: m[0], body: m[1] },
        en: { title: m[2], body: m[3] },
      },
      layout: {
        font: FONTS[(i + n) % FONTS.length],
        titleSize: 84,
        bodySize: 50,
        color: dark ? '#FFFFFF' : '#3A2A14',
        position,
        panel: true,
      },
      featured: i < 2,
      createdAt: `2026-12-${String(1 + (n % 28)).padStart(2, '0')}`,
      license: { status: 'placeholder', source: 'HelloCard365 procedural artwork (code-generated)', note: 'Replace with final licensed artwork' },
    };
    const prev = previous[id];
    if (prev?.image && prev.license?.status === 'final') { card.image = prev.image; card.license = prev.license; card.layout = prev.layout; }
    if (category === 'weekday') card.weekday = (i + 1) % 7; // 1=Mon ... 0=Sun (JS getDay)
    if (category === 'season') card.occasion = ['new-year', 'christmas', 'holiday'][i];
    if (category === 'seasons') card.season = ['spring', 'summer', 'autumn', 'winter'][i];
    if (EXTRA[category]) card.createdAt = '2026-12-02';
    cards.push(card);
  });
}
const initial = cards.filter((c) => M[c.category]).length;
if (initial !== 100) throw new Error(`Expected 100 initial cards, got ${initial}`);
writeFileSync(OUT, JSON.stringify(cards, null, 1) + '\n');
console.log(`Wrote ${cards.length} cards (initial ${initial} + added ${cards.length - initial})`);
