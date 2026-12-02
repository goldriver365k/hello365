#!/usr/bin/env python3
"""
Imports final card backgrounds (e.g. Canva AI exports, ChatGPT images) into the site.

usage: python3 -I scripts/import_backgrounds.py <folder> --source "Canva AI (Magic Media)" [--note "..."]
  <folder> contains <card-id>.png|.jpg|.webp files (text-free, square, ideally 1080×1080).
For each file it writes public/cards/<id>.webp (1080px) + public/cards/<id>-540.webp (thumbnails),
then sets `image` and `license` in src/data/cards.json (status "final"). Run `npm run seed:cards` after.
"""
import argparse, json, os, sys, datetime
from PIL import Image

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
ap = argparse.ArgumentParser()
ap.add_argument('folder')
ap.add_argument('--source', required=True)
ap.add_argument('--note', default='')
a = ap.parse_args()

cards_path = os.path.join(ROOT, 'src', 'data', 'cards.json')
cards = json.load(open(cards_path, encoding='utf-8'))
by_id = {c['id']: c for c in cards}
out_dir = os.path.join(ROOT, 'public', 'cards')
os.makedirs(out_dir, exist_ok=True)
today = datetime.date.today().isoformat()
done = 0
for name in sorted(os.listdir(a.folder)):
    cid, ext = os.path.splitext(name)
    if ext.lower() not in ('.png', '.jpg', '.jpeg', '.webp'):
        continue
    if cid not in by_id:
        print(f'skip {name}: no card with id {cid}', file=sys.stderr); continue
    im = Image.open(os.path.join(a.folder, name)).convert('RGB')
    w, h = im.size
    s = min(w, h)  # center-crop to square
    im = im.crop(((w - s) // 2, (h - s) // 2, (w - s) // 2 + s, (h - s) // 2 + s))
    im.resize((1080, 1080), Image.LANCZOS).save(os.path.join(out_dir, f'{cid}.webp'), 'WEBP', quality=82, method=6)
    im.resize((540, 540), Image.LANCZOS).save(os.path.join(out_dir, f'{cid}-540.webp'), 'WEBP', quality=80, method=6)
    c = by_id[cid]
    c['image'] = f'/cards/{cid}.webp'
    c['license'] = {'status': 'final', 'source': a.source, 'note': (a.note or f'imported {today}')}
    done += 1
json.dump(cards, open(cards_path, 'w', encoding='utf-8'), ensure_ascii=False, indent=1)
open(cards_path, 'a').write('\n')
print(f'imported {done} backgrounds')
