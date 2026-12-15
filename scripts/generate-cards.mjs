// Generates src/data/cards.json — the initial 100 HelloCard365 greeting cards.
// Backgrounds are PROCEDURAL PLACEHOLDERS drawn by src/lib/cardArt.ts (license.status = "placeholder").
// When final artwork (WebP) is produced, set `image` and change license.status to "final".
// Usage: node scripts/generate-cards.mjs
import { writeFileSync, readFileSync, existsSync, readdirSync } from 'node:fs';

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

// ── 2026-12-02 카드 확장: 200장으로 (기존 종류 추가분 + 쾌유·가족) ──
const ADDED = {
  happiness: [
    ['웃음 가득', '당신의 웃음이 모두를 행복하게 해요.', 'Full of Smiles', 'Your smile makes everyone happy.'],
    ['행복은 가까이에', '오늘 작은 행복을 꼭 찾으세요.', 'Happiness Is Near', 'Find a little happiness today.'],
    ['행복 배달', '오늘의 행복을 당신께 배달합니다.', 'Happiness Delivery', 'Delivering today\'s happiness to you.'],
  ],
  birthday: [
    ['생일 축하해, 친구야', '오늘 하루 주인공은 너야!', 'Happy Birthday, Friend', 'Today you are the star!'],
    ['생신 축하드립니다', '늘 건강하시고 행복하세요.', 'Happy Birthday to You', 'Wishing you good health and happiness always.'],
    ['특별한 오늘', '당신이 태어난 오늘이 정말 고마워요.', 'A Special Day', 'So grateful for the day you were born.'],
    ['생일 축하해요', '케이크처럼 달콤한 한 해 되세요.', 'Happy Birthday', 'May your year be as sweet as cake.'],
    ['즐거운 생일', '소원 빌고 촛불을 후~ 불어요!', 'Have a Fun Birthday', 'Make a wish and blow out the candles!'],
  ],
  weekday: [
    ['월요일 화이팅', '이번 주도 좋은 일만 가득하길.', 'Monday Motivation', 'Wishing you a week full of good things.'],
    ['화요일 인사', '오늘도 웃음 가득한 하루 되세요.', 'Tuesday Greetings', 'Have a day full of smiles.'],
    ['수요일 응원', '벌써 한 주의 중간이에요. 힘내요!', 'Wednesday Cheers', 'Already midweek — keep it up!'],
    ['목요일의 여유', '커피 한 잔과 함께 잠시 쉬어 가요.', 'Easy Thursday', 'Take a short break with a cup of coffee.'],
    ['반가운 금요일', '즐거운 주말 계획 세우세요.', 'Hello, Friday', 'Time to plan a fun weekend.'],
    ['행복한 토요일', '소중한 사람들과 즐거운 시간 보내세요.', 'Happy Saturday', 'Enjoy time with your loved ones.'],
    ['평온한 일요일', '푹 쉬고 새로운 한 주를 준비해요.', 'Peaceful Sunday', 'Rest well and get ready for a new week.'],
  ],
  'good-day': [
    ['반가운 하루', '좋은 일이 가득한 하루 되세요.', 'A Pleasant Day', 'May your day be full of good things.'],
    ['웃는 하루', '오늘은 많이 웃는 날이 되길 바라요.', 'A Day of Smiles', 'May today bring you lots of laughter.'],
    ['활기찬 하루', '힘차게 시작하고 기분 좋게 마무리하세요.', 'An Energetic Day', 'Start strong and finish happy.'],
    ['빛나는 오늘', '당신의 오늘이 누구보다 빛나길.', 'A Shining Today', 'May your day shine brighter than ever.'],
    ['감사한 하루', '소소한 행복에 감사하는 하루 되세요.', 'A Thankful Day', 'Enjoy the little joys of today.'],
  ],
  love: [
    ['당신만 생각해요', '하루 종일 당신 생각뿐이에요.', 'Thinking of You', 'You are on my mind all day.'],
    ['내 마음을 담아', '이 카드에 사랑을 가득 담았어요.', 'From My Heart', 'This card is filled with my love.'],
    ['함께라서 행복해', '당신과 함께하는 모든 순간이 소중해요.', 'Happy Together', 'Every moment with you is precious.'],
    ['사랑합니다', '오늘도, 내일도 변함없이.', 'I Love You', 'Today, tomorrow and always.'],
    ['고마운 내 사람', '내 곁에 있어 줘서 고마워요.', 'My Dear One', 'Thank you for staying by my side.'],
  ],
  friendship: [
    ['오랜만이야', '문득 네 생각이 나서 인사 보내.', 'Long Time No See', 'You crossed my mind, so I am saying hi.'],
    ['최고의 친구', '너는 내 인생의 선물이야.', 'Best Friend', 'You are a gift in my life.'],
    ['언제나 네 편', '무슨 일이 있어도 나는 네 편이야.', 'Always on Your Side', 'Whatever happens, I am with you.'],
    ['친구야 힘내', '힘들 땐 언제든 연락해.', 'Chin Up, Friend', 'Call me anytime you need me.'],
    ['함께 웃던 날들', '우리 추억처럼 행복한 하루 보내.', 'Days We Laughed', 'Have a day as happy as our memories.'],
  ],
  cheer: [
    ['할 수 있어요', '한 걸음씩, 천천히 가도 괜찮아요.', 'You\'ve Got This', 'One step at a time is perfectly fine.'],
    ['최고예요', '지금도 충분히 잘하고 있어요.', 'You\'re Amazing', 'You are already doing so well.'],
    ['꿈을 응원해요', '당신의 꿈이 꼭 이루어지길.', 'Chasing Your Dreams', 'I hope your dreams come true.'],
    ['오늘도 힘내요', '당신의 노력은 결코 헛되지 않아요.', 'Keep Going Today', 'Your effort will never be wasted.'],
    ['시험 잘 보세요', '준비한 만큼 좋은 결과 있을 거예요.', 'Good Luck on Your Exam', 'Your preparation will pay off.'],
  ],
  comfort: [
    ['힘든 시간도 지나가요', '곧 맑은 날이 올 거예요.', 'This Too Shall Pass', 'Brighter days are coming.'],
    ['마음을 다해 위로해요', '깊은 슬픔에 위로를 전합니다.', 'With Deepest Sympathy', 'Sending comfort in your time of sorrow.'],
    ['천천히 쉬어 가요', '오늘은 마음 편히 쉬세요.', 'Take Your Time', 'Let your heart rest today.'],
    ['당신 곁에 있어요', '필요할 때 언제든 불러 주세요.', 'I\'m Here for You', 'Call me whenever you need me.'],
    ['잘하고 있어요', '스스로를 조금 더 아껴 주세요.', 'You\'re Doing Fine', 'Be a little kinder to yourself.'],
  ],
  celebrate: [
    ['졸업 축하해요', '새로운 꿈을 향한 출발을 응원해요.', 'Happy Graduation', 'Cheering you on toward new dreams.'],
    ['승진 축하드립니다', '그동안의 노력이 인정받았네요.', 'Congrats on Your Promotion', 'Your hard work has been recognized.'],
    ['출산 축하해요', '귀한 아기의 탄생을 진심으로 축하합니다.', 'Welcome, Little One', 'Congratulations on your precious baby.'],
    ['개업 축하합니다', '번창하고 날로 발전하시길 바랍니다.', 'Congrats on Your Opening', 'Wishing you great success and growth.'],
    ['입학 축하해요', '즐겁고 신나는 학교생활 되길.', 'Congrats on Starting School', 'Have a fun and exciting school life.'],
  ],
  'good-night': [
    ['달콤한 꿈 꾸세요', '오늘 밤 행복한 꿈만 꾸시길.', 'Sweet Dreams', 'May only happy dreams visit you tonight.'],
    ['고요한 밤', '마음까지 편안한 밤 되세요.', 'A Quiet Night', 'Have a night of peace and calm.'],
    ['오늘도 수고했어요', '푹 자고 내일 웃으며 만나요.', 'You Did Well Today', 'Sleep tight and see you with a smile.'],
    ['별이 빛나는 밤', '별빛처럼 반짝이는 꿈 꾸세요.', 'A Starry Night', 'Dream dreams that sparkle like stars.'],
    ['굿나잇', '따뜻하고 포근한 밤 보내세요.', 'Good Night', 'Have a warm and cozy night.'],
  ],
  'get-well': [
    ['쾌차하세요', '하루빨리 건강을 되찾으시길 바랍니다.', 'Get Well Soon', 'Hoping you feel better very soon.'],
    ['빨리 나으세요', '푹 쉬시고 기운 내세요.', 'Feel Better Soon', 'Rest well and regain your strength.'],
    ['회복을 기원해요', '건강한 모습으로 곧 만나요.', 'Wishing You a Speedy Recovery', 'See you healthy again soon.'],
    ['힘내세요', '당신의 회복을 위해 기도합니다.', 'Stay Strong', 'Praying for your recovery.'],
    ['건강하게 돌아와요', '모두가 당신을 기다리고 있어요.', 'Come Back Healthy', 'Everyone is waiting for you.'],
  ],
  family: [
    ['사랑하는 엄마께', '낳아 주시고 길러 주셔서 감사합니다.', 'To My Dear Mom', 'Thank you for everything you have given me.'],
    ['사랑하는 아빠께', '늘 든든한 버팀목이 되어 주셔서 고마워요.', 'To My Dear Dad', 'Thank you for always being my rock.'],
    ['부모님 감사합니다', '부모님의 사랑에 늘 감사드립니다.', 'Thank You, Mom and Dad', 'Grateful for your endless love.'],
    ['우리 가족 사랑해', '가족이 있어 언제나 든든해요.', 'I Love My Family', 'With my family, I always feel safe.'],
    ['할머니 할아버지께', '오래오래 건강하게 곁에 계셔 주세요.', 'To Grandma and Grandpa', 'Please stay healthy and with us for many years.'],
    ['사랑하는 우리 아이', '너는 우리의 가장 큰 기쁨이야.', 'To Our Dear Child', 'You are our greatest joy.'],
  ],
};

// ── 2026-12-03 카드 확장: 300장 이상으로 (기념일 4종 + 기존 종류 보강) ──
const ADDED2 = {
  'lunar-new-year': [
    ['새해 복 많이 받으세요', '설날 아침, 온 가족이 건강하고 행복하시길 바랍니다.', 'Happy Lunar New Year', 'Wishing your whole family health and happiness this New Year.'],
    ['즐거운 설날 보내세요', '가족과 함께 따뜻하고 넉넉한 설 명절 되세요.', 'Happy New Year Holiday', 'Enjoy a warm and plentiful holiday with your family.'],
    ['복 많이 받으세요', '올해는 좋은 일만 가득하시길 바랍니다.', 'Many Blessings', 'May this year bring you only good things.'],
    ['새해 소망을 담아', '바라시는 모든 일이 이루어지는 한 해 되세요.', 'New Year Wishes', 'May all your hopes come true this year.'],
    ['건강한 새해', '새해에는 더 건강하고 웃음 가득하시길.', 'A Healthy New Year', 'Wishing you more health and laughter this year.'],
    ['부모님, 새해 복 많이 받으세요', '늘 감사드리며 건강하시길 기원합니다.', 'Happy New Year, Mom and Dad', 'Always grateful, and wishing you good health.'],
    ['행복한 설 명절', '고향 가는 길 안전하고 즐거운 시간 보내세요.', 'Happy Holidays', 'Safe travels and happy times with family.'],
    ['새해에도 함께해요', '올해도 잘 부탁드립니다. 늘 고맙습니다.', 'Together Again This Year', 'Thank you for everything — here is to another year together.'],
  ],
  chuseok: [
    ['풍성한 한가위 되세요', '보름달처럼 넉넉하고 행복한 추석 보내세요.', 'Happy Harvest Moon', 'Wishing you a holiday as full and bright as the moon.'],
    ['즐거운 추석 보내세요', '가족과 함께 웃음 가득한 명절 되세요.', 'Happy Chuseok', 'Enjoy a holiday full of laughter with your family.'],
    ['한가위만 같아라', '오늘처럼 매일 풍성하고 행복하시길.', 'May Every Day Be Like Today', 'May every day be as rich and happy as this holiday.'],
    ['보름달에 소원을', '둥근 달님께 당신의 소원을 함께 빕니다.', 'Make a Wish on the Moon', 'Wishing on the full moon for your dreams to come true.'],
    ['넉넉한 명절 되세요', '마음까지 풍요로운 추석 되시길 바랍니다.', 'A Bountiful Holiday', 'May your heart be full this holiday.'],
    ['고향 가는 길', '안전하게 다녀오시고 즐거운 시간 보내세요.', 'Safe Travels Home', 'Travel safely and enjoy your time back home.'],
    ['감사한 한가위', '올 한 해 결실에 감사하는 추석 되세요.', 'A Thankful Harvest', 'A holiday to be grateful for this year\'s blessings.'],
    ['달빛처럼 환하게', '추석 보름달처럼 환한 날들이 이어지길.', 'Bright as the Moonlight', 'May your days shine as bright as the harvest moon.'],
  ],
  'parents-day': [
    ['어버이 은혜 감사합니다', '낳아 주시고 길러 주신 사랑, 잊지 않겠습니다.', 'Thank You, Mom and Dad', 'I will never forget the love that raised me.'],
    ['사랑하는 부모님께', '늘 건강하시고 오래오래 곁에 계셔 주세요.', 'To My Dear Parents', 'Please stay healthy and with me for many years.'],
    ['엄마, 사랑해요', '엄마의 따뜻한 사랑이 제 힘이에요.', 'I Love You, Mom', 'Your warm love is my strength.'],
    ['아빠, 고마워요', '언제나 든든한 아빠가 있어 행복해요.', 'Thank You, Dad', 'I am so happy to have you always by my side.'],
    ['카네이션을 드려요', '감사한 마음을 꽃 한 송이에 담았습니다.', 'A Carnation for You', 'My gratitude, wrapped in a single flower.'],
    ['부모님 건강하세요', '부모님의 건강과 행복을 늘 기도합니다.', 'Stay Healthy, Mom and Dad', 'Always praying for your health and happiness.'],
    ['어머니 감사합니다', '어머니의 사랑은 세상에서 가장 큰 선물입니다.', 'Thank You, Mother', 'A mother\'s love is the greatest gift in the world.'],
    ['아버지 감사합니다', '묵묵히 지켜 주신 사랑에 감사드립니다.', 'Thank You, Father', 'Thank you for your quiet, steady love.'],
    ['언제나 고맙습니다', '표현은 서툴러도 마음은 늘 감사합니다.', 'Always Thankful', 'I may not say it often, but I am always grateful.'],
    ['효도할게요', '앞으로 더 자주 찾아뵙고 웃게 해 드릴게요.', 'I Will Make You Proud', 'I will visit more often and keep you smiling.'],
  ],
  'teachers-day': [
    ['스승의 은혜 감사합니다', '선생님 덕분에 오늘의 제가 있습니다.', 'Thank You, Teacher', 'Thanks to you, I am who I am today.'],
    ['존경하는 선생님께', '가르쳐 주신 모든 것을 마음에 새기겠습니다.', 'To My Respected Teacher', 'I will keep everything you taught me in my heart.'],
    ['선생님, 감사합니다', '따뜻한 가르침에 진심으로 감사드립니다.', 'Thank You So Much', 'Heartfelt thanks for your warm teaching.'],
    ['늘 건강하세요, 선생님', '선생님의 건강과 행복을 기원합니다.', 'Stay Well, Teacher', 'Wishing you good health and happiness.'],
    ['잊지 않을게요', '선생님과 함께한 시간은 소중한 추억이에요.', 'I Will Never Forget', 'The time with you is a precious memory.'],
    ['마음의 등불', '어두울 때 길을 밝혀 주셔서 고맙습니다.', 'A Light on My Path', 'Thank you for lighting my way.'],
    ['감사의 꽃을 드려요', '작은 꽃에 큰 감사를 담았습니다.', 'Flowers of Thanks', 'A small flower with great thanks.'],
    ['최고의 선생님', '선생님은 제 인생의 최고의 선생님이에요.', 'The Best Teacher', 'You are the best teacher of my life.'],
  ],
  'good-morning': [
    ['좋은 아침이에요', '오늘도 당신의 하루를 응원해요.', 'Good Morning', 'Cheering you on today.'],
    ['상쾌한 출발', '맑은 마음으로 힘찬 하루 시작하세요.', 'A Fresh Start', 'Start a bright day with a clear mind.'],
    ['아침 햇살처럼', '당신의 하루가 환하게 빛나길.', 'Like the Morning Sun', 'May your day shine brightly.'],
    ['좋은 아침입니다', '따뜻한 아침 식사 꼭 챙기세요.', 'Good Morning!', 'Do not forget a warm breakfast.'],
    ['기분 좋은 시작', '웃는 얼굴로 하루를 열어요.', 'A Happy Start', 'Open the day with a smile.'],
    ['좋은 아침', '오늘도 좋은 일이 생길 거예요.', 'Good Morning', 'Something good will happen today.'],
    ['반가운 아침입니다', '밤새 편히 주무셨나요? 좋은 하루 되세요.', 'Good Morning to You', 'Did you sleep well? Have a lovely day.'],
    ['산뜻한 하루 되세요', '가벼운 마음으로 즐겁게 보내세요.', 'Have a Bright Day', 'Enjoy the day with a light heart.'],
    ['오늘 아침도 감사해요', '새 하루를 선물받은 것에 감사합니다.', 'Thankful This Morning', 'Grateful for the gift of a new day.'],
    ['좋은 아침이에요', '꽃향기처럼 향기로운 하루 되세요.', 'Good Morning', 'May your day be as sweet as flowers.'],
  ],
  'good-day': [
    ['좋은 하루 보내세요', '마음 따뜻한 일이 가득하길 바라요.', 'Have a Lovely Day', 'May your day be full of heartwarming moments.'],
    ['오늘도 행복하게', '작은 일에도 감사하는 하루 되세요.', 'Happy Today', 'Find joy in the little things today.'],
    ['힘찬 하루', '오늘 계획하신 일 모두 잘되길.', 'A Strong Day', 'May everything you planned go well.'],
    ['편안한 오후', '잠시 쉬어 가며 여유를 즐기세요.', 'A Relaxing Afternoon', 'Take a break and enjoy the moment.'],
    ['멋진 하루 되세요', '당신의 하루를 진심으로 응원합니다.', 'Have a Great Day', 'Sincerely cheering for your day.'],
  ],
  health: [
    ['건강 꼭 챙기세요', '규칙적인 식사와 충분한 잠이 최고예요.', 'Take Care of Your Health', 'Regular meals and good sleep are the best medicine.'],
    ['늘 건강하시길', '건강한 몸과 마음으로 행복하세요.', 'Wishing You Good Health', 'Be happy in body and mind.'],
    ['오늘도 튼튼하게', '가벼운 운동으로 활기찬 하루 보내세요.', 'Strong and Well', 'Stay lively with some light exercise.'],
    ['건강이 보물이에요', '무리하지 마시고 편히 쉬세요.', 'Health Is a Treasure', 'Do not overdo it — rest easy.'],
    ['감기 조심하세요', '따뜻하게 입고 건강하게 지내세요.', 'Watch Out for Colds', 'Dress warmly and stay healthy.'],
  ],
  happiness: [
    ['행복한 오늘', '당신의 오늘이 행복으로 채워지길.', 'A Happy Today', 'May today be filled with happiness.'],
    ['웃음꽃 활짝', '웃음이 끊이지 않는 하루 되세요.', 'Smiles in Bloom', 'Have a day that never runs out of smiles.'],
    ['행복을 빌어요', '당신의 모든 날이 행복하길 바랍니다.', 'Wishing You Happiness', 'May all your days be happy.'],
    ['기쁨 한 아름', '두 팔 가득 기쁨을 안겨 드려요.', 'An Armful of Joy', 'Sending you an armful of joy.'],
    ['행복은 지금부터', '오늘부터 더 행복해지실 거예요.', 'Happiness Starts Now', 'You will be even happier from today.'],
  ],
  thanks: [
    ['고마운 마음 전해요', '늘 배려해 주셔서 감사합니다.', 'Sending My Thanks', 'Thank you for always being so kind.'],
    ['정말 감사합니다', '도와주신 덕분에 큰 힘이 되었어요.', 'Thank You So Much', 'Your help meant so much to me.'],
    ['감사합니다', '함께해 주신 모든 순간이 소중합니다.', 'Thank You', 'Every moment with you is precious.'],
    ['덕분입니다', '당신 덕분에 오늘도 웃습니다.', 'All Thanks to You', 'Thanks to you, I am smiling today.'],
    ['마음 깊이 감사해요', '받은 사랑 꼭 갚을게요.', 'Deeply Grateful', 'I will return the love you have given me.'],
  ],
  luck: [
    ['좋은 소식 있기를', '기다리시는 소식이 곧 찾아오길.', 'Hoping for Good News', 'May the news you are waiting for come soon.'],
    ['행운이 가득', '오늘 하루 행운이 당신 편이에요.', 'Luck Is on Your Side', 'Luck is on your side today.'],
    ['대박 기원', '하시는 일마다 큰 성공 거두세요.', 'Wishing You Big Success', 'May every effort bring great success.'],
    ['복이 넝쿨째', '복이 넝쿨째 굴러들어오길 바랍니다.', 'Blessings Galore', 'May blessings roll in one after another.'],
    ['행운의 네잎클로버', '작은 행운이 큰 기쁨이 되길.', 'Four-Leaf Clover', 'May a little luck bring great joy.'],
  ],
  evening: [
    ['편안한 저녁 되세요', '오늘 하루도 정말 수고 많으셨어요.', 'Have a Restful Evening', 'You worked so hard today.'],
    ['노을이 예쁜 저녁', '아름다운 노을처럼 마음도 따뜻하길.', 'A Beautiful Sunset', 'May your heart glow like the evening sky.'],
    ['따뜻한 저녁', '가족과 함께 맛있는 저녁 드세요.', 'A Warm Evening', 'Enjoy a delicious dinner with your family.'],
    ['오늘도 잘했어요', '하루를 잘 마친 당신을 칭찬해요.', 'Well Done Today', 'Proud of you for a day well done.'],
    ['쉼이 있는 저녁', '오늘 밤은 푹 쉬고 충전하세요.', 'An Evening to Rest', 'Rest well and recharge tonight.'],
  ],
  love: [
    ['당신이 좋아요', '함께 있으면 마음이 편안해요.', 'I Like Being with You', 'My heart is at ease when we are together.'],
    ['영원히 함께', '앞으로도 지금처럼 함께해요.', 'Forever Together', 'Let us stay together, just like now.'],
    ['사랑이 가득', '오늘도 사랑 가득한 하루 보내요.', 'Full of Love', 'Have a day full of love.'],
    ['보고 싶은 당신', '빨리 만나서 얼굴 보고 싶어요.', 'Missing You', 'I cannot wait to see you.'],
    ['우리 사랑', '당신과 함께여서 매일이 선물이에요.', 'Our Love', 'Every day with you is a gift.'],
  ],
  friendship: [
    ['고마운 친구', '힘들 때 곁에 있어 줘서 고마워.', 'A Friend Indeed', 'Thank you for being there when times were hard.'],
    ['우리 또 만나자', '맛있는 거 먹으면서 수다 떨자.', 'Let\'s Meet Again', 'Let us chat over something delicious.'],
    ['친구야 사랑해', '네가 있어 매일이 즐거워.', 'Love You, Friend', 'Every day is fun because of you.'],
    ['오랜 친구에게', '세월이 흘러도 변치 않는 우정을.', 'To an Old Friend', 'A friendship that never fades.'],
    ['든든한 내 편', '언제든 기대도 괜찮아.', 'Always Here for You', 'You can always lean on me.'],
  ],
  cheer: [
    ['포기하지 마세요', '조금만 더 가면 꿈에 닿을 거예요.', 'Don\'t Give Up', 'Your dream is just a little further.'],
    ['오늘도 파이팅', '당신의 열정을 응원합니다.', 'Fighting Today!', 'Cheering for your passion.'],
    ['잘될 거예요', '당신이라면 분명 해낼 수 있어요.', 'It Will Work Out', 'I know you can do it.'],
    ['한 걸음씩', '천천히 가도 결국 도착해요.', 'Step by Step', 'Slow and steady gets you there.'],
    ['면접 잘 보세요', '당신의 진가를 보여 주세요.', 'Good Luck at Your Interview', 'Show them who you really are.'],
  ],
  comfort: [
    ['마음을 다해 응원해요', '지금의 아픔도 곧 지나갈 거예요.', 'Thinking of You', 'This pain will pass too.'],
    ['괜찮아, 다 잘될 거야', '오늘은 스스로를 꼭 안아 주세요.', 'It\'s Okay', 'Give yourself a hug today.'],
    ['곁에 있을게요', '혼자 견디지 않아도 돼요.', 'I\'ll Stay by You', 'You do not have to bear it alone.'],
    ['따뜻한 위로를', '당신의 마음에 평안이 깃들기를.', 'Warm Comfort', 'May peace fill your heart.'],
    ['쉬어 가도 괜찮아요', '지친 마음에 작은 쉼표를.', 'It\'s Okay to Rest', 'A little pause for a tired heart.'],
  ],
  celebrate: [
    ['취업 축하해요', '새로운 시작을 진심으로 응원해요.', 'Congrats on the New Job', 'Cheering for your new beginning.'],
    ['이사 축하해요', '새 보금자리에서 행복하세요.', 'Happy New Home', 'Be happy in your new home.'],
    ['은퇴를 축하드립니다', '그동안 정말 수고 많으셨습니다.', 'Happy Retirement', 'Thank you for all your years of hard work.'],
    ['돌 축하해요', '아기의 첫 생일을 진심으로 축하합니다.', 'Happy First Birthday, Baby', 'Congratulations on your little one\'s first birthday.'],
    ['수상 축하드려요', '노력의 결실을 진심으로 축하합니다.', 'Congrats on Your Award', 'Your hard work has borne fruit.'],
  ],
  'good-night': [
    ['잘 자요', '오늘 밤 꿈속에서 만나요.', 'Sleep Tight', 'See you in my dreams tonight.'],
    ['평온한 밤', '모든 걱정 내려놓고 푹 쉬세요.', 'A Peaceful Night', 'Put your worries down and rest well.'],
    ['포근한 꿈', '구름처럼 포근한 꿈 꾸세요.', 'Cozy Dreams', 'Dream dreams as soft as clouds.'],
    ['오늘도 고마웠어요', '좋은 밤 보내고 내일 또 만나요.', 'Thanks for Today', 'Good night, and see you tomorrow.'],
    ['달님이 지켜 줄 거예요', '편안하게 잠드세요.', 'The Moon Is Watching Over You', 'Sleep peacefully.'],
  ],
  birthday: [
    ['생일 축하드려요', '태어나 주셔서 정말 감사합니다.', 'Happy Birthday', 'So thankful that you were born.'],
    ['행복한 생일 보내세요', '오늘 하루 마음껏 축하받으세요.', 'Have a Happy Birthday', 'Enjoy every bit of today.'],
    ['생일 축하해, 사랑해', '네가 있어 내 세상이 빛나.', 'Happy Birthday, I Love You', 'You make my world brighter.'],
    ['특별한 날 축하해요', '올해도 꿈꾸는 모든 것을 이루세요.', 'Happy Special Day', 'May you achieve everything you dream of this year.'],
    ['생일 축하합니다', '건강하고 행복한 한 해 되세요.', 'Happy Birthday!', 'Wishing you a healthy, happy year.'],
  ],
  'get-well': [
    ['쾌유를 빕니다', '하루빨리 털고 일어나시길 바랍니다.', 'Get Well Soon', 'Hoping you will be up and about very soon.'],
    ['푹 쉬세요', '지금은 몸을 돌보는 게 먼저예요.', 'Rest Well', 'Right now, taking care of yourself comes first.'],
    ['수술 잘 되길', '모든 것이 잘될 거예요. 응원합니다.', 'Wishing You a Good Surgery', 'Everything will be fine. I am cheering for you.'],
    ['기운 내세요', '따뜻한 마음으로 회복을 기원합니다.', 'Keep Your Spirits Up', 'Wishing you a warm and speedy recovery.'],
    ['건강한 모습으로', '다시 웃으며 만날 날을 기다려요.', 'See You Well Again', 'Looking forward to smiling together again.'],
  ],
  family: [
    ['사랑하는 가족에게', '늘 곁에 있어 줘서 고마워요.', 'To My Dear Family', 'Thank you for always being there.'],
    ['형제자매에게', '어릴 때부터 함께해 줘서 고마워.', 'To My Siblings', 'Thank you for being with me since we were little.'],
    ['우리 집이 최고', '가족과 함께하는 시간이 가장 행복해요.', 'Home Sweet Home', 'Time with family is the happiest time.'],
    ['손주에게', '건강하고 씩씩하게 자라렴.', 'To My Grandchild', 'Grow up healthy and strong.'],
  ],
  seasons: [
    ['봄꽃처럼', '봄꽃처럼 활짝 웃는 날들 되세요.', 'Like Spring Flowers', 'May your days bloom with smiles.'],
    ['여름 건강 챙기세요', '시원한 물 자주 드시고 건강하세요.', 'Stay Healthy This Summer', 'Drink plenty of cool water and stay well.'],
    ['가을 하늘처럼', '높고 맑은 가을 하늘처럼 상쾌하세요.', 'Like the Autumn Sky', 'Feel as fresh as the clear autumn sky.'],
    ['따뜻한 겨울 되세요', '추위에 건강 조심하시고 포근하게 지내세요.', 'Have a Warm Winter', 'Stay warm and healthy in the cold.'],
  ],
};

// ── 2026-12-03 크리스마스 · 2027 정미년(붉은 양의 해) 새해 카드 ──
const ADDED3 = {
  christmas: [
    ['메리 크리스마스', '따뜻하고 행복한 성탄절 보내세요.', 'Merry Christmas', 'Wishing you a warm and joyful Christmas.'],
    ['성탄을 축하합니다', '사랑과 평화가 가득한 크리스마스 되세요.', 'Season\'s Greetings', 'May your Christmas be full of love and peace.'],
    ['행복한 크리스마스', '소중한 사람들과 즐거운 시간 보내세요.', 'Happy Christmas', 'Enjoy wonderful moments with your loved ones.'],
    ['따뜻한 성탄절', '당신의 마음에 따뜻한 불빛이 가득하길.', 'A Warm Christmas', 'May your heart glow with warm light.'],
    ['메리 크리스마스', '올 한 해 정말 고마웠어요.', 'Merry Christmas', 'Thank you for everything this year.'],
    ['축복의 크리스마스', '당신의 가정에 축복이 함께하길.', 'A Blessed Christmas', 'Blessings to you and your home.'],
    ['화이트 크리스마스', '하얀 눈처럼 깨끗한 행복이 내리길.', 'White Christmas', 'May pure happiness fall like snow.'],
    ['크리스마스 선물', '당신은 내게 가장 큰 선물이에요.', 'A Christmas Gift', 'You are the best gift to me.'],
    ['별빛 크리스마스', '반짝이는 별처럼 빛나는 성탄 되세요.', 'A Starlit Christmas', 'May your Christmas sparkle like the stars.'],
    ['사랑 가득 크리스마스', '사랑하는 마음을 담아 보냅니다.', 'Christmas with Love', 'Sending this with all my love.'],
    ['즐거운 성탄 연휴', '편안하고 즐거운 연휴 보내세요.', 'Happy Holidays', 'Have a relaxing and joyful holiday.'],
    ['고요한 성탄 밤', '평화롭고 고요한 크리스마스이브 보내세요.', 'Silent Christmas Night', 'Have a peaceful, quiet Christmas Eve.'],
  ],
  'new-year': [
    ['새해 복 많이 받으세요', '2027년 정미년, 붉은 양의 해에 행복 가득하세요.', 'Happy New Year 2027', 'Wishing you happiness in the Year of the Fire Goat.'],
    ['붉은 양의 해', '정미년 새해, 하시는 일마다 술술 풀리길.', 'Year of the Fire Goat', 'May everything go smoothly for you this year.'],
    ['근하신년', '새해에도 건강과 행운이 함께하시길 바랍니다.', 'With New Year Wishes', 'Wishing you health and good fortune in the new year.'],
    ['희망찬 새해', '붉은 해처럼 힘차게 떠오르는 한 해 되세요.', 'A Hopeful New Year', 'May your year rise as bright as the morning sun.'],
    ['2027 새해 인사', '온화한 양처럼 평화로운 한 해 되세요.', 'New Year Greetings 2027', 'May your year be as peaceful as a gentle lamb.'],
    ['복 많이 받으세요', '정미년에도 가족 모두 건강하세요.', 'Many Blessings', 'Good health to your whole family in the new year.'],
    ['새해 소원', '바라는 모든 꿈이 이루어지는 한 해 되세요.', 'New Year Wishes', 'May all your dreams come true this year.'],
    ['붉은 양이 행운을', '붉은 양이 당신께 행운을 가져다주길.', 'The Red Goat Brings Luck', 'May the red goat bring you good luck.'],
    ['새해에도 함께해요', '지난해 고마웠어요. 올해도 잘 부탁해요.', 'Together in the New Year', 'Thank you for last year — here is to this one.'],
    ['부모님, 새해 복 많이 받으세요', '정미년에도 늘 건강하시고 행복하세요.', 'Happy New Year, Mom and Dad', 'Stay healthy and happy in the new year.'],
    ['해피 뉴 이어', '웃음과 기쁨이 가득한 2027년 되세요.', 'Happy New Year', 'Wishing you a 2027 full of laughter and joy.'],
    ['새해 첫날', '새해 첫 햇살처럼 반짝이는 하루 되세요.', 'New Year\'s Day', 'May your first day shine like the year\'s first sunrise.'],
    ['만사형통', '정미년 한 해, 모든 일이 뜻대로 되시길.', 'May All Go Well', 'May everything go your way this year.'],
    ['따뜻한 새해', '양털처럼 포근하고 따뜻한 한 해 되세요.', 'A Warm New Year', 'May your year be as cozy as soft wool.'],
  ],
};

// ── 2026-12-03 발렌타인데이 · 어린이날 카드 ──
const ADDED4 = {
  valentines: [
    ['해피 발렌타인데이', '달콤한 사랑이 가득한 하루 되세요.', 'Happy Valentine\'s Day', 'Wishing you a day full of sweet love.'],
    ['사랑해요', '당신이 있어 매일이 행복해요.', 'I Love You', 'Every day is happy because of you.'],
    ['나의 발렌타인', '내 마음을 초콜릿에 담아 보내요.', 'Be My Valentine', 'Sending my heart wrapped in chocolate.'],
    ['달콤한 하루', '초콜릿보다 달콤한 하루 보내세요.', 'A Sweet Day', 'Have a day sweeter than chocolate.'],
    ['고마운 당신에게', '늘 곁에 있어 줘서 고마워요.', 'To You, with Thanks', 'Thank you for always being by my side.'],
    ['사랑을 전해요', '오늘은 마음을 표현하는 날이에요.', 'Sending Love', 'Today is the day to share what is in your heart.'],
    ['영원히 함께', '앞으로도 오래오래 함께해요.', 'Forever Together', 'Let\'s stay together for a long, long time.'],
    ['내 마음 받아 주세요', '작은 선물에 큰 마음을 담았어요.', 'Please Take My Heart', 'A small gift with a big heart inside.'],
    ['우정의 발렌타인', '소중한 친구에게 달콤한 마음을.', 'A Valentine for a Friend', 'Sweet wishes to a dear friend.'],
    ['당신은 나의 행복', '당신 덕분에 웃는 날이 많아요.', 'You Are My Happiness', 'You make me smile so often.'],
    ['사랑 가득 발렌타인', '사랑하는 마음을 가득 담아 보냅니다.', 'Valentine\'s Love', 'Sending this with all my love.'],
    ['첫 마음 그대로', '처음 만난 날처럼 늘 설레요.', 'Like the First Day', 'You still make my heart flutter.'],
  ],
  'childrens-day': [
    ['어린이날 축하해요', '언제나 밝고 건강하게 자라렴.', 'Happy Children\'s Day', 'Grow up bright and healthy.'],
    ['우리 아이 최고', '네가 있어 우리 집이 늘 환해.', 'You Are the Best', 'You light up our home.'],
    ['꿈을 응원해', '네가 꾸는 모든 꿈을 응원할게.', 'Dream Big', 'I cheer for every dream you have.'],
    ['신나는 어린이날', '오늘은 마음껏 뛰어놀자!', 'Have Fun Today', 'Let\'s play to our heart\'s content!'],
    ['사랑하는 손주에게', '할머니 할아버지가 많이 사랑해.', 'To My Dear Grandchild', 'Grandma and Grandpa love you so much.'],
    ['건강하게 자라렴', '튼튼하고 씩씩하게 자라길 바라.', 'Grow Strong', 'May you grow up strong and brave.'],
    ['웃음 가득', '오늘 하루 웃음이 끊이지 않길.', 'Full of Smiles', 'May your day be full of laughter.'],
    ['너는 소중해', '너는 세상에 하나뿐인 보물이야.', 'You Are Precious', 'You are one of a kind — our treasure.'],
    ['행복한 어린이날', '행복한 추억 많이 만들자.', 'A Happy Children\'s Day', 'Let\'s make lots of happy memories.'],
    ['동심을 담아', '어른도 오늘은 아이처럼 즐겁게.', 'Young at Heart', 'Grown-ups, be as joyful as a child today.'],
    ['고마워, 우리 아이', '태어나 줘서 정말 고마워.', 'Thank You, My Child', 'Thank you for coming into our lives.'],
    ['하늘만큼 땅만큼', '하늘만큼 땅만큼 사랑해.', 'To the Moon and Back', 'I love you to the moon and back.'],
  ],
};

// ── 2026-12-04 크리스마스·새해 배경 다양화 (Canva 배경 32종): 그림 1장당 카드 1장이 되도록 추가 ──
const ADDED5 = {
  christmas: [
    ['산타가 찾아올 거예요', '착한 당신께 행복 선물이 가득하길.', 'Santa Is Coming', 'May happy gifts find their way to you.'],
    ['포근한 크리스마스', '벽난로처럼 따뜻한 성탄 보내세요.', 'A Cozy Christmas', 'Have a Christmas as warm as a fireplace.'],
    ['달콤한 크리스마스', '쿠키처럼 달콤한 하루 되세요.', 'A Sweet Christmas', 'May your day be as sweet as Christmas cookies.'],
    ['눈사람처럼 웃어요', '하얀 눈처럼 환한 웃음 가득하세요.', 'Smile Like a Snowman', 'May your days be full of bright smiles.'],
    ['함께라서 행복한 성탄', '곁에 있어 주어 고마워요.', 'Happy to Be Together', 'Thank you for being by my side.'],
    ['평화로운 성탄절', '온 세상에 평화가, 당신의 마음에 기쁨이.', 'Peace on Earth', 'Peace to the world and joy to your heart.'],
    ['반짝이는 성탄', '트리 불빛처럼 반짝이는 날들 되세요.', 'A Twinkling Christmas', 'May your days twinkle like tree lights.'],
    ['즐거운 크리스마스 되세요', '웃음과 노래가 가득한 성탄 보내세요.', 'Have a Merry Christmas', 'Enjoy a Christmas full of laughter and songs.'],
  ],
  'new-year': [
    ['새해 첫 해돋이', '떠오르는 해처럼 힘찬 한 해 되세요.', 'The First Sunrise', 'May your year begin as strong as the rising sun.'],
    ['까치가 전하는 기쁜 소식', '새해에는 반가운 소식만 가득하길.', 'Good News from the Magpies', 'May the new year bring you only good news.'],
    ['건강한 새해 되세요', '올 한 해도 늘 건강하시길 기원합니다.', 'A Healthy New Year', 'Wishing you good health all year long.'],
    ['웃음 가득한 새해', '2027년, 매일 웃는 일만 가득하세요.', 'A Year Full of Smiles', 'May every day of 2027 bring you a smile.'],
    ['새해 복 가득', '복주머니 가득 행복을 담아 드려요.', 'A Pouch Full of Blessings', 'Sending you a pouch full of happiness.'],
    ['새해 건배', '새로운 시작을 함께 축하해요.', 'Cheers to the New Year', 'Let us celebrate a fresh start together.'],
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
  'get-well': ['nature', 'leaves', 'watercolor', 'sunrise', 'simple'],
  family: ['flowers', 'hearts', 'watercolor', 'coffee', 'sunrise', 'hearts'],
  'lunar-new-year': ['golden', 'flowers', 'golden', 'snow'],
  chuseok: ['golden', 'night', 'leaves', 'golden'],
  'parents-day': ['flowers', 'hearts', 'flowers', 'watercolor'],
  'teachers-day': ['flowers', 'watercolor', 'nature', 'simple'],
  christmas: ['snow', 'golden', 'snow', 'golden'],
  'new-year': ['golden', 'sunrise', 'golden', 'flowers'],
  valentines: ['hearts', 'flowers', 'hearts', 'golden'],
  'childrens-day': ['animal', 'sunrise', 'flowers', 'cake'],
  wedding: ['flowers', 'hearts'],
  'first-birthday': ['cake', 'flowers'],
  diwali: ['golden', 'night', 'golden', 'flowers'],
  holi: ['flowers', 'watercolor', 'cake', 'sunrise'],
  'raksha-bandhan': ['hearts', 'flowers', 'golden', 'watercolor'],
  'india-independence': ['sunrise', 'nature', 'sea', 'simple'],
  'ganesh-chaturthi': ['golden', 'flowers', 'sunrise', 'golden'],
  navratri: ['golden', 'night', 'flowers', 'sunrise'],
  eid: ['night', 'golden', 'night', 'simple'],
  sankranti: ['sunrise', 'golden', 'night', 'flowers'],
  'republic-day': ['sunrise', 'flowers', 'sea', 'night'],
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

// Card text in the other languages lives in scripts/card-i18n/<lang>.mjs (id → [title, body]).
const I18N_LANGS = ['ja', 'zh', 'es', 'vi', 'pt', 'id', 'fr', 'th', 'hi', 'tw', 'de', 'it', 'ru', 'tr', 'ms', 'fil', 'bn', 'ar'];
const I18N = {};
// A language may be split over several files: <lang>.mjs, <lang>-2.mjs, …
const I18N_FILES = readdirSync(new URL('./card-i18n/', import.meta.url));
for (const l of I18N_LANGS) {
  I18N[l] = {};
  for (const f of I18N_FILES.filter((f) => f === `${l}.mjs` || f.startsWith(`${l}-`)).sort())
    Object.assign(I18N[l], (await import(`./card-i18n/${f}`)).default);
}

const cards = [];
const perCat = {};
let n = 0;

// ── 2026-12-04 사진 느낌(입체) 크리스마스·2027 새해 카드: 카테고리 맨 앞에 보이도록 고정 ──
const ADDED6 = {
  christmas: [
    ['메리 크리스마스', '기쁨과 평화가 가득한 따뜻한 성탄절 되세요.', 'Merry Christmas', 'Wishing you a warm Christmas full of joy and peace.'],
    ['메리 크리스마스', '사랑하는 사람들과 행복한 시간 보내세요.', 'Merry Christmas', 'Have a happy time with the people you love.'],
  ],
  'new-year': [
    ['새해 복 많이 받으세요', '2027년 정미년, 건강과 행복을 기원합니다.', 'Happy New Year', 'Wishing you health and happiness in 2027, the Year of the Goat.'],
    ['2027 새해 복 많이 받으세요', '행복과 행운이 가득한 한 해 되세요.', 'Happy New Year 2027', 'May your year be full of happiness and good luck.'],
  ],
};
// Shown first in their category (default order = array order).
const PIN_FIRST = ['christmas-021', 'christmas-022', 'new-year-021', 'new-year-022'];

// ── 2026-12-04 초대장(청첩장·돌잔치): 그림 아래 글씨(frame) + 보내는 사람이 사진을 직접 넣을 수 있음 ──
const ADDED7 = {
  wedding: [
    ['저희 결혼합니다', '2027년 5월 15일 토요일 오후 1시, 행복웨딩홀에서 축복해 주세요.', 'We Are Getting Married', 'Please bless us on Saturday, May 15, 2027 at 1 PM, Happiness Wedding Hall.'],
    ['결혼식에 초대합니다', '두 사람이 사랑으로 하나 되는 날, 함께해 주세요. 2027년 5월 15일 오후 1시 · 행복웨딩홀', 'You Are Invited to Our Wedding', 'Join us as two become one in love. May 15, 2027, 1 PM · Happiness Wedding Hall'],
  ],
  'first-birthday': [
    ['돌잔치에 초대합니다', '우리 아기의 첫 생일을 함께 축하해 주세요. 2027년 3월 20일 낮 12시 · 행복뷔페', 'First Birthday Party', "Please celebrate our baby's first birthday with us. March 20, 2027, 12 PM · Happiness Buffet"],
    ['첫 번째 생일', '건강하게 자라 준 우리 아기의 돌잔치에 초대합니다. 2027년 3월 20일 낮 12시', 'Our Baby Turns One', 'You are invited to the first birthday party of our healthy, growing baby. March 20, 2027, 12 PM'],
  ],
};

// ── 2026-12-05 모든 인사 종류를 서로 다른 그림 10장으로 채우기: 부족한 종류에 카드 추가 ──
const ADDED8 = {
  season: [
    ["즐거운 명절 보내세요","가족과 함께 따뜻하고 넉넉한 명절 되세요.","Happy Holidays","Have a warm and plentiful holiday with your family."], // season-004
    ["풍성한 한가위 되세요","보름달처럼 둥글고 넉넉한 마음 가득하시길 바랍니다.","Have a Bountiful Harvest Festival","May your heart be full and round like the full moon."], // season-005
    ["복 많이 받으세요","새해에는 좋은 일만 가득하길 기원합니다.","Wishing You Many Blessings","May the new year bring you nothing but good things."], // season-006
    ["따뜻한 연말 보내세요","한 해 동안 고마웠어요. 행복한 연말 되세요.","Warm Year-End Wishes","Thank you for this year. Have a happy end of the year."], // season-007
    ["축하합니다","특별한 날, 반짝이는 기쁨이 함께하길 바랍니다.","Celebrate!","May sparkling joy be with you on this special day."], // season-008
    ["부처님 오신 날을 축하합니다","자비와 평안이 늘 함께하길 바랍니다.","Happy Buddha's Birthday","May compassion and peace always be with you."], // season-009
    ["넉넉한 가을 되세요","결실의 계절, 마음도 풍성하시길 바랍니다.","Have a Plentiful Autumn","In this season of harvest, may your heart be rich too."], // season-010
  ],
  seasons: [
    ["봄날의 인사","벚꽃 흩날리는 봄날, 당신의 하루도 꽃처럼 피어나길.","Spring Greetings","On this day of falling cherry blossoms, may your day bloom like a flower."], // seasons-009
    ["시원한 여름 보내세요","해바라기처럼 환하게 웃는 여름 되세요.","Have a Cool Summer","May your summer be bright and smiling like a sunflower."], // seasons-010
  ],
  'lunar-new-year': [
    ["까치가 전하는 새해 소식","반가운 까치 소리처럼 기쁜 일이 찾아오길 바랍니다.","New Year News from the Magpie","Like the cheerful call of a magpie, may joyful news come your way."], // lunar-new-year-009
    ["새해 첫 해처럼","새해 첫 해처럼 밝고 힘찬 한 해 되세요.","Like the Year's First Sunrise","May your year be bright and strong like the new year's first sunrise."], // lunar-new-year-010
  ],
  chuseok: [
    ["달토끼의 한가위 인사","둥근 달 아래 온 가족이 웃음 가득한 추석 되세요.","The Moon Rabbit's Chuseok Greeting","Under the round moon, may your whole family share a Chuseok full of laughter."], // chuseok-009
    ["넉넉한 한가위","잘 익은 감처럼 풍성하고 달콤한 추석 보내세요.","A Plentiful Chuseok","Have a Chuseok as rich and sweet as a ripe persimmon."], // chuseok-010
  ],
  'teachers-day': [
    ["꿈을 날려 주신 선생님","선생님 덕분에 더 높이 꿈꿀 수 있었습니다. 감사합니다.","The Teacher Who Helped My Dreams Fly","Thanks to you, I could dream higher. Thank you."], // teachers-day-009
    ["스승의 은혜에 감사드립니다","늘 따뜻하게 가르쳐 주셔서 고맙습니다.","Grateful for Your Teaching","Thank you for always teaching with such warmth."], // teachers-day-010
  ],
  wedding: [
    ["사랑의 약속","꽃길 위에서 평생을 약속합니다. 2027년 5월 15일 토요일 오후 1시 · 행복웨딩홀","A Promise of Love","On a path of flowers, we promise a lifetime together. Saturday, May 15, 2027, 1 PM · Happiness Wedding Hall"], // wedding-003
    ["기쁜 날에 초대합니다","저희 두 사람의 새로운 시작을 축복해 주세요. 2027년 5월 15일 오후 1시","Join Us on Our Happy Day","Please bless the new beginning of the two of us. May 15, 2027, 1 PM"], // wedding-004
    ["평생을 함께하겠습니다","서로를 아끼며 살겠습니다. 귀한 걸음으로 축복해 주세요. 2027년 5월 15일 오후 1시 · 행복웨딩홀","Together for a Lifetime","We will cherish each other always. Please come and bless us. May 15, 2027, 1 PM · Happiness Wedding Hall"], // wedding-005
    ["두 사람이 하나 되는 날","소중한 분들을 모시고 결혼합니다. 2027년 5월 15일 토요일 오후 1시","The Day Two Become One","We are getting married in the company of those dear to us. Saturday, May 15, 2027, 1 PM"], // wedding-006
    ["함께 축배를 들어 주세요","저희의 결혼을 함께 기뻐해 주세요. 2027년 5월 15일 오후 1시 · 행복웨딩홀","Raise a Toast with Us","Please share the joy of our wedding. May 15, 2027, 1 PM · Happiness Wedding Hall"], // wedding-007
    ["감사의 자리에 모십니다","따뜻한 식사와 함께 기쁨을 나누고 싶습니다. 2027년 5월 15일 오후 1시","Join Us at Our Table","We would love to share our joy with you over a warm meal. May 15, 2027, 1 PM"], // wedding-008
    ["노을처럼 따뜻하게","노을빛처럼 따뜻한 가정을 이루겠습니다. 2027년 5월 15일 오후 5시 · 행복비치","Warm as the Sunset","We will build a home as warm as the glow of sunset. May 15, 2027, 5 PM · Happiness Beach"], // wedding-009
    ["결혼 소식을 전합니다","오랜 사랑의 결실을 맺습니다. 오셔서 축복해 주세요. 2027년 5월 15일 오후 1시","Sharing Our Wedding News","Our long love is coming to fruition. Please come and bless us. May 15, 2027, 1 PM"], // wedding-010
  ],
  'first-birthday': [
    ["돌잡이 구경 오세요","우리 아기가 무엇을 잡을지 함께 지켜봐 주세요. 2027년 3월 20일 낮 12시 · 행복뷔페","Come See the Doljabi","Watch with us to see what our baby picks up! March 20, 2027, 12 PM · Happiness Buffet"], // first-birthday-003
    ["첫 걸음, 첫 생일","아장아장 첫걸음을 뗀 우리 아기의 돌잔치에 초대합니다. 2027년 3월 20일 낮 12시","First Steps, First Birthday","You are invited to the first birthday of our baby, who just took those first wobbly steps. March 20, 2027, 12 PM"], // first-birthday-004
    ["돌떡 나누는 날","무지개떡처럼 알록달록 행복하게 자라길 함께 빌어 주세요. 2027년 3월 20일 낮 12시","Sharing Birthday Rice Cakes","Wish with us that our baby grows up happy and colorful like rainbow rice cake. March 20, 2027, 12 PM"], // first-birthday-005
    ["사랑으로 자란 1년","보내 주신 사랑 덕분에 건강하게 첫 생일을 맞았습니다. 2027년 3월 20일 낮 12시 · 행복뷔페","A Year Grown in Love","Thanks to your love, our baby is turning one in good health. March 20, 2027, 12 PM · Happiness Buffet"], // first-birthday-006
    ["돌상 앞에서 만나요","우리 아기의 첫 생일상에 소중한 분들을 모십니다. 2027년 3월 20일 낮 12시","Meet Us at the Birthday Table","We invite our dear ones to our baby's first birthday table. March 20, 2027, 12 PM"], // first-birthday-007
    ["하나, 첫 번째 생일","작은 촛불 하나에 큰 기쁨을 담았습니다. 2027년 3월 20일 낮 12시 · 행복뷔페","One: The First Birthday","One little candle holds a big joy. March 20, 2027, 12 PM · Happiness Buffet"], // first-birthday-008
    ["꿈처럼 자란 우리 아기","포근한 꿈속에서 무럭무럭 자란 아기의 돌잔치에 초대합니다. 2027년 3월 20일 낮 12시","Our Baby, Grown Like a Dream","You are invited to the first birthday of our baby, who grew up in cozy dreams. March 20, 2027, 12 PM"], // first-birthday-009
    ["한 살 축하해 주세요","한 칸 한 칸 쌓아 온 1년, 함께 축하해 주세요. 2027년 3월 20일 낮 12시","Celebrate Our One-Year-Old","A year built block by block. Please celebrate with us. March 20, 2027, 12 PM"], // first-birthday-010
  ],
};

// ── 2026-12-05 인도 축제 카드 (디왈리·홀리·락샤 반단·독립기념일·가네쉬·나브라트리/두세라·이드) ──
const ADDED9 = {
  "diwali": [
    ["행복한 디왈리", "디야 등불의 빛이 집 안 가득 기쁨으로 채워지길 바랍니다.", "Happy Diwali", "May the light of the diyas fill your home with joy."],
    ["빛의 축제", "당신의 삶에서 언제나 빛이 어둠을 이기길 바랍니다.", "Festival of Lights", "May light always win over darkness in your life."],
    ["축복의 디팔리", "건강과 풍요, 행복이 함께하길 기원합니다.", "Shubh Deepavali", "Wishing you health, wealth and happiness."],
    ["빛나는 등불", "밝히는 등불마다 새로운 희망이 피어나길 바랍니다.", "Glowing Diyas", "May every lamp you light bring new hope."],
    ["달콤한 디왈리", "달콤한 과자와 따뜻한 마음을 함께 보냅니다.", "A Sweet Diwali", "Sharing sweets and warm wishes with you."],
    ["행복의 랑골리", "랑골리처럼 알록달록한 날들이 이어지길 바랍니다.", "Rangoli of Happiness", "May your days be as colorful as a rangoli."],
    ["반짝이는 밤", "디왈리의 밤처럼 반짝이는 한 해 되세요.", "Sparkling Night", "May your year sparkle like Diwali night."],
    ["가족과 함께하는 디왈리", "사랑하는 사람들과 따뜻한 디왈리 보내세요.", "Diwali with Family", "Have a warm Diwali with the people you love."],
    ["풍요로운 새해", "새해에는 성공과 풍요가 가득하길 바랍니다.", "A Prosperous New Year", "May the new year bring you success and prosperity."],
    ["평화와 빛", "평화와 빛이 늘 당신과 함께하길 바랍니다.", "Peace and Light", "May peace and light stay with you always."],
  ],
  "holi": [
    ["행복한 홀리", "기쁨의 모든 색깔로 당신의 삶이 물들길 바랍니다.", "Happy Holi", "May your life be filled with every color of joy."],
    ["사랑의 색깔", "사랑과 웃음으로 세상을 물들여요.", "Colors of Love", "Let's color the world with love and laughter."],
    ["색의 축제", "밝고 알록달록한 홀리 보내세요.", "Festival of Colors", "Wishing you a bright and colorful Holi."],
    ["봄이 왔어요", "색깔과 미소로 봄을 맞이해요.", "Spring Is Here", "Welcome spring with colors and smiles."],
    ["기쁨이 톡톡", "오늘 하루 곳곳에 행복이 퍼지길 바랍니다.", "A Splash of Joy", "May happiness splash all over your day."],
    ["친구와 함께하는 홀리", "색가루 놀이하며 즐거운 추억 만드세요.", "Holi with Friends", "Play with colors and make sweet memories."],
    ["오늘은 홀리니까!", "크게 웃으며 오늘의 색깔을 즐기세요.", "Don't Mind, It's Holi!", "Laugh out loud and enjoy the colors today."],
    ["달콤한 구지야", "홀리를 맞아 달콤한 간식과 인사를 보냅니다.", "Sweet Gujiya", "Sweet treats and sweet wishes for you this Holi."],
    ["우정의 색깔", "묵은 다툼은 사라지고 우정은 더 빛나길 바랍니다.", "Colors of Friendship", "May old quarrels fade and friendships shine."],
    ["무지개 같은 하루", "모든 색깔이 행운을 가져다주길 바랍니다.", "A Rainbow Day", "May every color bring you good luck."],
  ],
  "raksha-bandhan": [
    ["행복한 락샤 반단", "우리 마음을 영원히 이어 주는 사랑의 실.", "Happy Raksha Bandhan", "A thread of love that ties our hearts forever."],
    ["사랑하는 오빠·형에게", "늘 나를 지켜 줘서 고마워요.", "To My Dear Brother", "Thank you for always looking out for me."],
    ["사랑하는 누나·언니·동생에게", "너는 나의 가장 좋은 친구이자 힘이야.", "To My Dear Sister", "You are my best friend and my strength."],
    ["사랑의 끈", "가까이 있든 멀리 있든, 우리는 늘 함께인 형제자매.", "A Bond of Love", "Brothers and sisters: together, near or far."],
    ["약속의 실", "이 라키에 나의 사랑과 기도를 담았어요.", "A Thread of Promise", "This rakhi carries my love and prayers for you."],
    ["어린 시절의 추억", "함께 다투고 웃고 간식을 나누던 날들을 떠올려요.", "Childhood Memories", "Remembering our squabbles, laughs and sweets together."],
    ["멀리 있어도 가까이", "멀리 있어도 내 라키는 당신 마음에 닿아요.", "Far Yet Close", "Even from far away, my rakhi reaches your heart."],
    ["당신을 위한 축복", "건강하고 행복하고 성공하길 바랍니다.", "Blessings for You", "May you be healthy, happy and successful."],
    ["달콤한 형제자매", "조금은 달콤하고, 조금은 장난스럽고, 많이 사랑해요.", "A Sweet Sibling Bond", "A little sweet, a little teasing, a lot of love."],
    ["언제나 곁에", "언제나 당신 곁에 있을게요.", "Always by Your Side", "I will always be there for you."],
  ],
  "india-independence": [
    ["인도 독립기념일을 축하합니다", "8월 15일, 자유의 정신에 경의를 표합니다.", "Happy Independence Day", "Saluting the spirit of freedom on the 15th of August."],
    ["인도인의 자부심", "자랑스럽고 기쁜 독립기념일 보내세요.", "Proud to Be Indian", "Wishing you a proud and joyful Independence Day."],
    ["높이 휘날리는 삼색기", "삼색기가 언제나 높이 휘날리길 바랍니다.", "The Tricolor Flies High", "May the tricolor always fly high."],
    ["영웅들을 기억하며", "우리에게 자유를 안겨 준 분들을 기억합니다.", "Remembering Our Heroes", "We remember those who gave us our freedom."],
    ["다양성 속의 하나", "많은 언어, 하나의 마음, 하나의 나라.", "Unity in Diversity", "Many languages, one heart, one nation."],
    ["마음속의 자유", "자유를 소중히 여기며 더 나은 내일을 만들어요.", "Freedom in Our Hearts", "Let's cherish freedom and build a better tomorrow."],
    ["자유의 연", "우리의 꿈이 하늘 높이 나는 연처럼 날아오르길.", "Kites of Freedom", "May our dreams soar like kites in the sky."],
    ["자이 힌드", "가족 모두에게 따뜻한 독립기념일 인사를 전합니다.", "Jai Hind", "Warm Independence Day greetings to you and your family."],
    ["밝은 미래", "우리나라가 해마다 더 튼튼해지길 바랍니다.", "A Bright Future", "May our country grow stronger every year."],
    ["자유를 축하해요", "행복한 8월 15일 보내세요!", "Celebrate Freedom", "Happy 15th of August!"],
  ],
  "ganesh-chaturthi": [
    ["행복한 가네쉬 차투르티", "가네샤 신이 지혜와 기쁨을 내려 주시길 바랍니다.", "Happy Ganesh Chaturthi", "May Lord Ganesha bless you with wisdom and joy."],
    ["간파티 바파 모리야", "사랑과 정성으로 바파를 집에 모십니다.", "Ganpati Bappa Morya", "Welcome Bappa home with love and devotion."],
    ["장애물을 없애 주는 신", "당신의 길에서 모든 장애물이 사라지길 바랍니다.", "Remover of Obstacles", "May every obstacle leave your path."],
    ["달콤한 모닥", "모닥 과자와 함께 좋은 소원을 나눕니다.", "Sweet Modak", "Sharing modaks and my best wishes with you."],
    ["새로운 시작", "모든 새 출발이 성공으로 이어지길 바랍니다.", "A New Beginning", "May every new start be blessed with success."],
    ["지혜의 축복", "지혜와 평화가 집 안 가득하길 바랍니다.", "Blessings of Wisdom", "May wisdom and peace fill your home."],
    ["정성의 축제", "기쁨과 정성이 가득한 열흘 보내세요.", "A Festival of Devotion", "Wishing you ten days of joy and devotion."],
    ["행복과 풍요", "집 안에 행복과 풍요가 넘치길 바랍니다.", "Happiness and Prosperity", "May your home overflow with happiness and prosperity."],
    ["가네샤의 축복", "온 가족이 건강하고 행복하길 바랍니다.", "Ganesha's Blessings", "May your family stay healthy and happy."],
    ["내년에 또 만나요", "간파티 바파, 내년에 또 빨리 오세요!", "Until Next Year", "Ganpati Bappa, come back soon next year!"],
  ],
  "navratri": [
    ["행복한 나브라트리", "아홉 밤이 힘과 기쁨을 가져다주길 바랍니다.", "Happy Navratri", "May the nine nights bring you strength and joy."],
    ["가르바의 밤", "축제의 불빛 아래서 즐겁게 춤춰요.", "Garba Nights", "Dance with joy under the festival lights."],
    ["여신의 축복", "어머니 여신께서 용기를 내려 주시길 바랍니다.", "Blessings of the Goddess", "May the Divine Mother bless you with courage."],
    ["기쁨의 아홉 날", "정성과 행복이 가득한 아흐레 보내세요.", "Nine Days of Joy", "Wishing you nine days of devotion and happiness."],
    ["행복한 두세라", "언제나 선이 악을 이기길 바랍니다.", "Happy Dussehra", "May good always triumph over evil."],
    ["진실의 승리", "진실과 선함이 당신의 길을 밝혀 주길 바랍니다.", "Victory of Truth", "May truth and goodness light your way."],
    ["축복의 비자야다샤미", "하시는 모든 일이 잘되길 바랍니다.", "Shubh Vijayadashami", "Wishing you success in everything you do."],
    ["나브라트리의 색깔", "날마다 축제의 색깔로 빛나길 바랍니다.", "Colors of Navratri", "May every day shine with festive colors."],
    ["힘과 용기", "모든 어려움을 이겨 내시길 바랍니다.", "Strength and Courage", "May you overcome every difficulty."],
    ["축제의 인사", "가족 모두에게 따뜻한 나브라트리·두세라 인사를 전합니다.", "Festive Wishes", "Warm Navratri and Dussehra wishes to your family."],
  ],
  "eid": [
    ["이드 무바라크", "이드를 맞아 평화와 기쁨, 축복이 함께하길 바랍니다.", "Eid Mubarak", "Wishing you peace, joy and blessings this Eid."],
    ["축복의 이드", "이번 이드가 집 안에 행복을 가져다주길 바랍니다.", "A Blessed Eid", "May this Eid bring happiness to your home."],
    ["초승달", "초승달이 떠오르듯 마음에 평화가 가득하길 바랍니다.", "The Crescent Moon", "As the new moon rises, may your heart be filled with peace."],
    ["가족과 함께하는 이드", "사랑하는 사람들과 따뜻한 이드 보내세요.", "Eid with Family", "Have a warm Eid with your loved ones."],
    ["달콤한 이드", "달콤한 과자와 진심 어린 인사를 보냅니다.", "A Sweet Eid", "Sharing sweets and heartfelt wishes with you."],
    ["이드의 축복", "당신의 기도가 이루어지길 바랍니다.", "Blessings of Eid", "May your prayers be answered."],
    ["평화와 친절", "평화와 친절이 매일을 채우길 바랍니다.", "Peace and Kindness", "May peace and kindness fill your days."],
    ["행복한 이드 알피트르", "라마단의 끝을 기쁨으로 축하합니다.", "Happy Eid al-Fitr", "Celebrating the end of Ramadan with joy."],
    ["이드의 빛", "이드의 등불이 당신의 길을 밝혀 주길 바랍니다.", "The Light of Eid", "May the lanterns of Eid light your path."],
    ["이드 인사", "당신과 가족에게 따뜻한 이드 인사를 전합니다.", "Eid Greetings", "Warm Eid wishes to you and your family."],
  ],
};

// ── 2026-12-14 인도 마카르 상크란티·퐁갈·로리 + 공화국의 날 카드 ──
const ADDED10 = {
  "sankranti": [
    ["행복한 마카르 상크란티", "하늘 높이 나는 연처럼 꿈도 높이 날아오르길 바랍니다.", "Happy Makar Sankranti", "May your dreams soar as high as the kites today."],
    ["행복한 퐁갈", "퐁갈 냄비가 넘치듯 집 안 가득 기쁨이 넘치길 바랍니다.", "Happy Pongal", "May your home overflow with joy, just like the Pongal pot."],
    ["행복한 로리", "모닥불의 온기가 집 안에 기쁨과 풍요를 가져다주길 바랍니다.", "Happy Lohri", "May the warmth of the bonfire bring joy and plenty to your home."],
    ["달콤한 틸굴 인사", "달콤하게 먹고 달콤하게 말하며 달콤한 한 해 보내세요.", "Til-Gul Sweet Wishes", "Eat sweet, speak sweet, and have a sweet year ahead."],
    ["행복의 수확", "이번 수확철이 달콤함과 풍요를 가져다주길 바랍니다.", "A Harvest of Happiness", "May this harvest season bring you sweetness and plenty."],
    ["퐁갈 인사", "풍성한 수확과 행복한 가정을 기원합니다.", "Pongal Greetings", "Wishing you a bountiful harvest and a happy home."],
    ["연 날리러 가요", "재미와 웃음이 가득한 알록달록한 우타라얀 보내세요.", "Let's Fly Kites", "Have a colourful Uttarayan full of fun and laughter."],
    ["수확에 감사하며", "우리를 먹여 살리는 농부와 소들에게 감사를 전합니다.", "Thankful for the Harvest", "With thanks to the farmers and cattle who feed us all."],
    ["달콤한 상크란티 인사", "해가 새 여정을 시작하듯 건강과 성공이 함께하길 바랍니다.", "Sweet Sankranti Wishes", "As the sun begins its new journey, may health and success be yours."],
    ["로리의 밤", "모닥불 곁에 모여 좋은 날들을 함께 맞이해요.", "Lohri Night", "Gather around the fire and welcome good times together."],
  ],
  "republic-day": [
    ["행복한 공화국의 날", "삼색기가 언제나 높이, 자랑스럽게 휘날리길 바랍니다.", "Happy Republic Day", "May our tricolour always fly high and proud."],
    ["공화국의 날을 축하합니다", "당신과 가족에게 기쁜 공화국의 날이 되길 바랍니다.", "Warm Republic Day Wishes", "Wishing you and your family a joyful Republic Day."],
    ["공화국의 날을 함께 축하해요", "나라를 아끼는 마음으로 함께 기쁘게 축하해요.", "Celebrate the Republic", "Let's celebrate the spirit of our nation with joy."],
    ["자랑스러운 인도", "자부심과 기쁨을 담아 공화국의 날 인사를 보냅니다.", "Proud to Be Indian", "Sending you Republic Day greetings full of pride and joy."],
    ["주황, 하양, 초록", "용기와 평화, 성장이 날마다 함께하길 바랍니다.", "Saffron, White and Green", "Courage, peace and growth for every day ahead."],
    ["영웅들을 기억하며", "공화국을 세운 모든 분께 감사의 마음을 전합니다.", "Remembering Our Heroes", "With gratitude to everyone who built our republic."],
    ["다양함 속의 하나", "여러 언어, 여러 색깔, 하나의 인도.", "Unity in Diversity", "Many languages, many colours, one India."],
    ["평화와 자유", "평화와 화합이 나라와 당신의 집에 가득하길 바랍니다.", "Peace and Freedom", "May peace and harmony fill our country and your home."],
    ["자이 힌드", "당신과 사랑하는 사람들에게 행복한 공화국의 날 되세요.", "Jai Hind", "Happy Republic Day to you and your loved ones."],
    ["밝은 미래", "나라와 당신의 삶이 해마다 더 밝게 빛나길 바랍니다.", "A Bright Future", "May our nation and your life grow brighter every year."],
  ],
};
const INDIA_FESTIVALS = [...Object.keys(ADDED9), ...Object.keys(ADDED10)];

const FRAME_CATEGORIES = new Set(['wedding', 'first-birthday', 'birthday', 'thanks', 'celebrate']);

const groups = [['M', M], ['EXTRA', EXTRA], ['ADDED', ADDED], ['ADDED2', ADDED2], ['ADDED3', ADDED3], ['ADDED4', ADDED4], ['ADDED5', ADDED5], ['ADDED6', ADDED6], ['ADDED7', ADDED7], ['ADDED8', ADDED8], ['ADDED9', ADDED9], ['ADDED10', ADDED10]];
for (const [group, data] of groups) for (const [category, list] of Object.entries(data)) {
  list.forEach((m) => {
    n++;
    const i = perCat[category] = (perCat[category] ?? -1) + 1; // index within the category across groups
    const themes = THEMES[category];
    const theme = themes[i % themes.length];
    const pals = PALETTES[theme];
    const palette = pals[i % pals.length];
    const dark = DARK_THEMES.has(theme) || palette[0] === '#2B2116';
    const position = ['center', 'bottom', 'top'][(i + n) % 3];
    const id = `${category}-${String(i + 1).padStart(3, '0')}`;
    const text = { ko: { title: m[0], body: m[1] }, en: { title: m[2], body: m[3] } };
    for (const l of I18N_LANGS) {
      const t = I18N[l][id];
      if (!t) throw new Error(`Missing ${l} text for ${id}`);
      text[l] = { title: t[0], body: t[1] };
    }
    const card = {
      id,
      category,
      art: { theme, palette, seed: n * 7919 },
      image: null,
      text,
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
    // Picture-in-a-frame with the words below it: invitations, and cards that read like a letter.
    if (category === 'wedding' || category === 'first-birthday') card.featured = false; // not on the home page's daily lists
    if (FRAME_CATEGORIES.has(category) && !card.layout.style) card.layout = { ...card.layout, style: 'frame' };
    if (category === 'weekday') card.weekday = (i + 1) % 7; // 1=Mon ... 0=Sun (JS getDay)
    if (category === 'season') card.occasion = ['new-year', 'christmas', 'holiday'][i] ?? 'holiday';
    if (category === 'seasons') card.season = ['spring', 'summer', 'autumn', 'winter'][i % 4];
    if (['lunar-new-year', 'chuseok', 'parents-day', 'teachers-day', 'christmas', 'new-year', 'valentines', 'childrens-day', ...INDIA_FESTIVALS].includes(category)) card.occasion = category;
    if (group !== 'M') card.createdAt = '2026-12-02';
    cards.push(card);
  });
}
for (const id of [...PIN_FIRST].reverse()) {
  const at = cards.findIndex((c) => c.id === id);
  if (at < 0) continue;
  const [card] = cards.splice(at, 1);
  cards.splice(cards.findIndex((c) => c.category === card.category), 0, card);
}
const initial = Object.values(M).reduce((a, l) => a + l.length, 0);
if (initial !== 100) throw new Error(`Expected 100 initial cards, got ${initial}`);
writeFileSync(OUT, JSON.stringify(cards, null, 1) + '\n');
console.log(`Wrote ${cards.length} cards (initial ${initial} + added ${cards.length - initial})`);
