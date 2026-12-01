/**
 * Lightweight animated effects drawn on top of a card (Canvas 2D, no extra library).
 * ~30 fps, a few dozen particles, paused when off-screen/hidden — smooth on low-end phones.
 * The shared PNG stays static; an animated version can be recorded as a short video (see recordCardVideo).
 */
import type { ArtTheme } from './types';
import { rng } from './cardArt';

export type EffectKind = 'sunrise' | 'petals' | 'stars' | 'hearts' | 'clovers' | 'confetti' | 'sparkles' | 'snow' | 'none';

export function effectFor(theme: ArtTheme, category: string): EffectKind {
  if (category === 'birthday' || category === 'celebrate' || theme === 'cake') return 'confetti';
  if (theme === 'sunrise' || theme === 'sea') return 'sunrise';
  if (theme === 'flowers' || theme === 'watercolor' || theme === 'simple') return 'petals';
  if (theme === 'night') return 'stars';
  if (theme === 'hearts' || category === 'love') return 'hearts';
  if (theme === 'clover') return 'clovers';
  if (theme === 'golden') return 'sparkles';
  if (theme === 'snow') return 'snow';
  if (theme === 'leaves' || theme === 'nature' || theme === 'coffee' || theme === 'animal') return 'sparkles';
  return 'none';
}

interface P { x: number; y: number; vx: number; vy: number; s: number; r: number; vr: number; c: string; ph: number }
const S = 1080;

export class CardEffect {
  private ps: P[] = [];
  private t = 0;
  constructor(public kind: EffectKind, seed = 1) {
    const r = rng(seed);
    const n = { sunrise: 10, petals: 18, stars: 26, hearts: 14, clovers: 12, confetti: 46, sparkles: 22, snow: 40, none: 0 }[kind];
    const pal = { confetti: ['#FF6B6B', '#FFD93D', '#6BCB77', '#4D96FF', '#C77DFF'], petals: ['#F7A8C0', '#FFC4D6', '#FFFFFF'], hearts: ['#FF5C8A', '#FF8FAB', '#FFB3C6'] } as Record<string, string[]>;
    for (let i = 0; i < n; i++) {
      const colors = pal[kind] ?? ['#FFFFFF'];
      this.ps.push({
        x: r() * S, y: r() * S, s: 8 + r() * 18, r: r() * 6, vr: (r() - 0.5) * 0.05, ph: r() * 6,
        vx: (r() - 0.5) * 0.6, vy: kind === 'hearts' || kind === 'sunrise' ? -(0.6 + r() * 1.2) : 0.6 + r() * 1.4,
        c: colors[i % colors.length],
      });
    }
  }

  /** Draw one frame on a 1080-space context (already scaled by caller). dt in ms. */
  draw(ctx: CanvasRenderingContext2D, dt: number) {
    this.t += dt;
    const k = dt / 33;
    ctx.save();
    if (this.kind === 'sunrise') {
      // soft pulsing glow + rising light motes
      const a = 0.12 + 0.08 * Math.sin(this.t / 900);
      const g = ctx.createRadialGradient(S / 2, S * 0.62, 0, S / 2, S * 0.62, S * 0.6);
      g.addColorStop(0, `rgba(255,236,170,${a})`);
      g.addColorStop(1, 'rgba(255,236,170,0)');
      ctx.fillStyle = g;
      ctx.fillRect(0, 0, S, S);
    }
    for (const p of this.ps) {
      p.x += (p.vx + (this.kind === 'petals' || this.kind === 'snow' ? Math.sin(this.t / 700 + p.ph) * 0.8 : 0)) * k;
      p.y += p.vy * k;
      p.r += p.vr * k;
      if (p.y > S + 30) { p.y = -30; p.x = Math.random() * S; }
      if (p.y < -30) { p.y = S + 30; p.x = Math.random() * S; }
      if (p.x < -30) p.x = S + 30;
      if (p.x > S + 30) p.x = -30;
      ctx.save();
      ctx.translate(p.x, p.y);
      ctx.rotate(p.r);
      switch (this.kind) {
        case 'petals':
          ctx.fillStyle = p.c; ctx.globalAlpha = 0.85;
          ctx.beginPath(); ctx.ellipse(0, 0, p.s * 0.55, p.s, 0, 0, Math.PI * 2); ctx.fill();
          break;
        case 'snow':
          ctx.fillStyle = 'rgba(255,255,255,0.9)';
          ctx.beginPath(); ctx.arc(0, 0, p.s * 0.35, 0, Math.PI * 2); ctx.fill();
          break;
        case 'stars':
        case 'sparkles': {
          const tw = 0.35 + 0.65 * Math.abs(Math.sin(this.t / 500 + p.ph));
          ctx.globalAlpha = tw;
          ctx.fillStyle = this.kind === 'sparkles' ? '#FFE08A' : '#FFFFFF';
          const r = p.s * 0.9;
          ctx.beginPath(); ctx.moveTo(0, -r); ctx.quadraticCurveTo(0, 0, r, 0); ctx.quadraticCurveTo(0, 0, 0, r); ctx.quadraticCurveTo(0, 0, -r, 0); ctx.quadraticCurveTo(0, 0, 0, -r); ctx.fill();
          if (this.kind === 'stars') { p.y -= p.vy * k; p.x -= p.vx * k; } // stars twinkle in place
          break;
        }
        case 'hearts': {
          ctx.globalAlpha = 0.6; ctx.fillStyle = p.c; const s = p.s * 1.4 / 100;
          ctx.scale(s, s); ctx.beginPath(); ctx.moveTo(0, 30); ctx.bezierCurveTo(0, 0, -50, 0, -50, 30); ctx.bezierCurveTo(-50, 60, 0, 80, 0, 100);
          ctx.bezierCurveTo(0, 80, 50, 60, 50, 30); ctx.bezierCurveTo(50, 0, 0, 0, 0, 30); ctx.fill();
          break;
        }
        case 'clovers': {
          ctx.globalAlpha = 0.85; ctx.fillStyle = '#4CAF50';
          for (let i = 0; i < 4; i++) { ctx.rotate(Math.PI / 2); ctx.beginPath(); ctx.arc(0, -p.s * 0.55, p.s * 0.5, 0, Math.PI * 2); ctx.fill(); }
          break;
        }
        case 'confetti':
          ctx.fillStyle = p.c; ctx.fillRect(-p.s * 0.5, -p.s * 0.25, p.s, p.s * 0.5);
          break;
        case 'sunrise':
          ctx.globalAlpha = 0.6; ctx.fillStyle = '#FFF4C2';
          ctx.beginPath(); ctx.arc(0, 0, p.s * 0.3, 0, Math.PI * 2); ctx.fill();
          break;
      }
      ctx.restore();
    }
    ctx.restore();
  }
}

/** True when this browser can record a canvas to a video file (Chrome/Edge/Android, recent Safari). */
export function videoRecordingSupported() {
  return typeof MediaRecorder !== 'undefined' && typeof HTMLCanvasElement.prototype.captureStream === 'function' && !!pickVideoType();
}
function pickVideoType() {
  if (typeof MediaRecorder === 'undefined') return null;
  for (const t of ['video/mp4;codecs=avc1', 'video/mp4', 'video/webm;codecs=vp9', 'video/webm']) if (MediaRecorder.isTypeSupported(t)) return t;
  return null;
}

/** Records a short animated clip (card image + effect) into a File. */
export async function recordCardVideo(still: HTMLCanvasElement, kind: EffectKind, seed: number, ms = 4000, size = 720): Promise<File> {
  const type = pickVideoType();
  if (!type) throw new Error('video recording not supported');
  const c = document.createElement('canvas');
  c.width = size; c.height = size;
  const ctx = c.getContext('2d')!;
  const fx = new CardEffect(kind, seed);
  const stream = c.captureStream(30);
  const rec = new MediaRecorder(stream, { mimeType: type, videoBitsPerSecond: 2_500_000 });
  const chunks: Blob[] = [];
  rec.ondataavailable = (e) => e.data.size && chunks.push(e.data);
  const done = new Promise<void>((res) => { rec.onstop = () => res(); });
  rec.start();
  let last = performance.now();
  const start = last;
  await new Promise<void>((res) => {
    const frame = (now: number) => {
      ctx.setTransform(1, 0, 0, 1, 0, 0);
      ctx.drawImage(still, 0, 0, size, size);
      ctx.setTransform(size / S, 0, 0, size / S, 0, 0);
      fx.draw(ctx, now - last);
      last = now;
      if (now - start < ms) requestAnimationFrame(frame); else res();
    };
    requestAnimationFrame(frame);
  });
  rec.stop();
  await done;
  const ext = type.startsWith('video/mp4') ? 'mp4' : 'webm';
  return new File([new Blob(chunks, { type: type.split(';')[0] })], `HelloCard365.${ext}`, { type: type.split(';')[0] });
}
