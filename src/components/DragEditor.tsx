/**
 * Drag-and-drop layout editor (Konva + react-konva, MIT). Loaded lazily only when "상세 편집" is opened.
 * Konva is the interaction layer only: positions are stored in CardEdits and the final image is still
 * composed by src/lib/compose.ts, so the preview, download and share always match.
 */
import { useEffect, useMemo, useRef, useState } from 'react';
import { Image as KImage, Layer, Stage, Transformer } from 'react-konva';
import type Konva from 'konva';
import { Trash2 } from 'lucide-react';
import { useI18n } from '../i18n/I18nProvider';
import { CARD_SIZE, renderCard, renderTextLayer } from '../lib/compose';
import type { CardEdits, GreetingCard, Sticker } from '../lib/types';
import { emojiSrc } from './Emoji';

function useImage(src: string) {
  const [img, setImg] = useState<HTMLImageElement | null>(null);
  useEffect(() => {
    const i = new window.Image();
    i.onload = () => setImg(i);
    i.src = src;
  }, [src]);
  return img;
}

function StickerNode({ s, scale, selected, onSelect, onChange }: {
  s: Sticker; scale: number; selected: boolean; onSelect: () => void; onChange: (s: Sticker) => void;
}) {
  const img = useImage(emojiSrc(s.name));
  const ref = useRef<Konva.Image>(null);
  const tr = useRef<Konva.Transformer>(null);
  useEffect(() => {
    if (selected && tr.current && ref.current) { tr.current.nodes([ref.current]); tr.current.getLayer()?.batchDraw(); }
  }, [selected]);
  const px = s.size * scale;
  return (
    <>
      <KImage ref={ref} image={img ?? undefined} x={(s.x - s.size / 2) * scale} y={(s.y - s.size / 2) * scale} width={px} height={px}
        draggable onMouseDown={onSelect} onTap={onSelect} onDragStart={onSelect}
        onDragEnd={(e) => onChange({ ...s, x: e.target.x() / scale + s.size / 2, y: e.target.y() / scale + s.size / 2 })}
        onTransformEnd={() => {
          const n = ref.current!;
          const size = Math.max(60, Math.min(500, (n.width() * n.scaleX()) / scale));
          n.scaleX(1); n.scaleY(1);
          onChange({ ...s, size, x: n.x() / scale + size / 2, y: n.y() / scale + size / 2 });
        }} />
      {selected && <Transformer ref={tr} keepRatio rotateEnabled={false} enabledAnchors={['top-left', 'top-right', 'bottom-left', 'bottom-right']} anchorSize={18} borderStroke="#B9761A" anchorStroke="#B9761A" />}
    </>
  );
}

export default function DragEditor({ card, edits, onChange }: { card: GreetingCard; edits: CardEdits; onChange: (e: CardEdits) => void }) {
  const { t, lang } = useI18n();
  const wrap = useRef<HTMLDivElement>(null);
  const [w, setW] = useState(360);
  const [bg, setBg] = useState<HTMLCanvasElement | null>(null);
  const [text, setText] = useState<{ canvas: HTMLCanvasElement; width: number; height: number; cx: number; cy: number } | null>(null);
  const [selected, setSelected] = useState<number | null>(null);
  const scale = w / CARD_SIZE;
  const stickers = edits.stickers ?? [];

  useEffect(() => {
    const el = wrap.current;
    if (!el) return;
    const ro = new ResizeObserver(() => setW(Math.min(520, el.clientWidth)));
    ro.observe(el);
    return () => ro.disconnect();
  }, []);

  const bgKey = `${edits.bgCardId ?? ''}`;
  useEffect(() => {
    const c = document.createElement('canvas');
    void renderCard(c, card, lang, edits, 540, { text: false, stickers: false }).then(() => setBg(c));
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [card.id, lang, bgKey]);

  const textKey = JSON.stringify([edits.title, edits.body, edits.from, edits.to, edits.font, edits.color, edits.titleSize, edits.bodySize, edits.position]);
  useEffect(() => {
    void renderTextLayer(card, lang, { ...edits, textOffset: undefined }, 0.6).then((r) => setText(r));
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [card.id, lang, textKey]);

  const tx = edits.textOffset?.x ?? text?.cx ?? CARD_SIZE / 2;
  const ty = edits.textOffset?.y ?? text?.cy ?? CARD_SIZE / 2;
  const clampText = useMemo(() => (pos: { x: number; y: number }) => {
    if (!text) return pos;
    const tw = text.width * scale, th = text.height * scale;
    return { x: Math.max(-tw / 3, Math.min(w - (tw * 2) / 3, pos.x)), y: Math.max(-th / 3, Math.min(w - (th * 2) / 3, pos.y)) };
  }, [text, scale, w]);

  const setStickers = (list: Sticker[]) => onChange({ ...edits, stickers: list });

  return (
    <div className="space-y-3">
      <p className="text-lg">{t.edit.dragHelp}</p>
      <div ref={wrap} className="mx-auto w-full max-w-[520px] touch-none">
        <Stage width={w} height={w} className="overflow-hidden rounded-2xl shadow-card"
          onMouseDown={(e) => { if (e.target === e.target.getStage()) setSelected(null); }}
          onTouchStart={(e) => { if (e.target === e.target.getStage()) setSelected(null); }}>
          <Layer>
            {bg && <KImage image={bg} width={w} height={w} listening={false} />}
            {stickers.map((s, i) => (
              <StickerNode key={i} s={s} scale={scale} selected={selected === i} onSelect={() => setSelected(i)}
                onChange={(ns) => setStickers(stickers.map((x, j) => (j === i ? ns : x)))} />
            ))}
            {text && (
              <KImage image={text.canvas} width={text.width * scale} height={text.height * scale}
                x={(tx - text.width / 2) * scale} y={(ty - text.height / 2) * scale} draggable dragBoundFunc={clampText}
                onDragStart={() => setSelected(null)}
                onDragEnd={(e) => onChange({ ...edits, textOffset: { x: e.target.x() / scale + text.width / 2, y: e.target.y() / scale + text.height / 2 } })} />
            )}
          </Layer>
        </Stage>
      </div>
      <div className="flex flex-wrap gap-2">
        {selected !== null && (
          <button type="button" onClick={() => { setStickers(stickers.filter((_, j) => j !== selected)); setSelected(null); }}
            className="inline-flex min-h-touch items-center gap-2 rounded-xl border-2 border-[#B3261E] px-4 text-lg font-semibold text-[#B3261E]">
            <Trash2 size={22} aria-hidden="true" /> {t.edit.removeSticker}
          </button>
        )}
        {(edits.textOffset || stickers.length > 0) && (
          <button type="button" onClick={() => onChange({ ...edits, textOffset: undefined, stickers: [] })}
            className="min-h-touch rounded-xl border-2 border-ink/30 px-4 text-lg">{t.edit.resetLayout}</button>
        )}
      </div>
    </div>
  );
}
