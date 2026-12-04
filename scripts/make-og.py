"""Link-preview images: public/og/<picture>.jpg (600x600 JPEG) for every card picture.
Messengers (SMS/MMS previews, KakaoTalk, Facebook) read og:image from the prerendered card page;
JPEG is used because several of them do not show WebP. Run after adding new card pictures:
  python3 scripts/make-og.py
"""
import json, os
from PIL import Image
root = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
cards = json.load(open(os.path.join(root, 'src/data/cards.json'), encoding='utf-8'))
out_dir = os.path.join(root, 'public/og')
os.makedirs(out_dir, exist_ok=True)
made = 0
for img in sorted({c['image'] for c in cards if c.get('image')}):
    name = os.path.splitext(os.path.basename(img))[0] + '.jpg'
    dst = os.path.join(out_dir, name)
    if os.path.exists(dst):
        continue
    Image.open(os.path.join(root, 'public', img.lstrip('/'))).convert('RGB').resize((600, 600), Image.LANCZOS) \
        .save(dst, 'JPEG', quality=80, optimize=True, progressive=True)
    made += 1
print(f'og images: {made} new, {len(os.listdir(out_dir))} total')
