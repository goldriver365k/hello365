/**
 * Animated card effects (Canvas 2D, no extra library), drawn BETWEEN the background and the text layer,
 * so the motion can be clearly visible while the greeting always stays readable on top.
 * ~30 fps, a few dozen shapes, paused when off-screen/hidden — smooth on low-end phones.
 */
import type { ArtTheme } from './types';
import { rng } from './cardArt';

export type EffectKind = 'sunrise' | 'petals' | 'leaves' | 'stars' | 'hearts' | 'clovers' | 'confetti' | 'sparkles' | 'snow' | 'none';

export function effectFor(theme: ArtTheme, category: string, hasImage = false): EffectKind {
  // Final artwork already paints its own sun → no second sun on top; use golden light instead.
  if (hasImage && (theme === 'sunrise' || theme === 'sea')) return 'sparkles';
  if (category === 'christmas') return 'snow';
  if (category === 'valentines') return 'hearts';
  if (category === 'childrens-day') return 'confetti';
  if (category === 'new-year' || category === 'lunar-new-year') return 'sparkles';
  if (category === 'birthday' || category === 'celebrate' || theme === 'cake') return 'confetti';
  if (theme === 'sunrise' || theme === 'sea') return 'sunrise';
  if (theme === 'night') return 'stars';
  if (theme === 'hearts' || category === 'love') return 'hearts';
  if (theme === 'clover') return 'clovers';
  if (theme === 'snow') return 'snow';
  if (theme === 'leaves') return 'leaves';
  if (theme === 'flowers' || theme === 'watercolor' || theme === 'simple') return 'petals';
  if (theme === 'golden' || theme === 'coffee' || theme === 'nature' || theme === 'animal') return 'sparkles';
  return 'none';
}

const S = 1080;
interface P { x: number; y: number; vx: number; vy: number; s: number; r: number; vr: number; c: string; ph: number; kind: number }

function heartPath(ctx: CanvasRenderingContext2D, s: number) {
  const k = s / 100;
  ctx.beginPath();
  ctx.moveTo(0, -20 * k);
  ctx.bezierCurveTo(0, -50 * k, -50 * k, -50 * k, -50 * k, -20 * k);
  ctx.bezierCurveTo(-50 * k, 10 * k, 0, 30 * k, 0, 50 * k);
  ctx.bezierCurveTo(0, 30 * k, 50 * k, 10 * k, 50 * k, -20 * k);
  ctx.bezierCurveTo(50 * k, -50 * k, 0, -50 * k, 0, -20 * k);
}
function starPath(ctx: CanvasRenderingContext2D, r: number) {
  ctx.beginPath();
  ctx.moveTo(0, -r);
  ctx.quadraticCurveTo(r * 0.12, -r * 0.12, r, 0);
  ctx.quadraticCurveTo(r * 0.12, r * 0.12, 0, r);
  ctx.quadraticCurveTo(-r * 0.12, r * 0.12, -r, 0);
  ctx.quadraticCurveTo(-r * 0.12, -r * 0.12, 0, -r);
}
const ease = (t: number) => 1 - Math.pow(1 - Math.min(1, Math.max(0, t)), 3);

export class CardEffect {
  private ps: P[] = [];
  private t = 0;
  private r: () => number;
  /** `textPos`: where the greeting sits, so big motifs (the sun) finish in clear space. */
  constructor(public kind: EffectKind, seed = 1, private textPos: 'top' | 'center' | 'bottom' = 'center') {
    this.r = rng(seed);
    const r = this.r;
    const count = { sunrise: 16, petals: 26, leaves: 20, stars: 22, hearts: 12, clovers: 12, confetti: 70, sparkles: 20, snow: 55, none: 0 }[kind];
    const pal: Record<string, string[]> = {
      petals: ['#EC407A', '#F48FB1', '#F06292', '#FF80AB'], leaves: ['#E67E22', '#F1C40F', '#C0392B', '#8BC34A'],
      hearts: ['#FF1F6B', '#E91E63', '#FF4081', '#D81B60'], confetti: ['#FF5252', '#FFD740', '#69F0AE', '#448AFF', '#E040FB', '#FF9100'],
      clovers: ['#43A047', '#66BB6A', '#2E7D32'],
    };
    for (let i = 0; i < count; i++) {
      const colors = pal[kind] ?? ['#FFFFFF'];
      const rising = kind === 'hearts' || kind === 'sunrise';
      this.ps.push({
        x: r() * S, y: r() * S, ph: r() * 6.28, r: r() * 6.28, kind: i % 3,
        s: kind === 'hearts' ? 60 + r() * 60 : kind === 'confetti' ? 20 + r() * 16 : kind === 'snow' ? 6 + r() * 14 : kind === 'stars' || kind === 'sparkles' ? 18 + r() * 34 : kind === 'sunrise' ? 6 + r() * 10 : 30 + r() * 26,
        vx: (r() - 0.5) * 1.2,
        vy: rising ? -(1.6 + r() * 2.2) : kind === 'confetti' ? 3 + r() * 3 : kind === 'snow' ? 1.2 + r() * 1.8 : 1.6 + r() * 2.2,
        vr: (r() - 0.5) * 0.12,
        c: colors[i % colors.length],
      });
    }
  }

  /** Draw one frame on a 1080-space context (already scaled by caller). dt in ms. */
  draw(ctx: CanvasRenderingContext2D, dt: number) {
    this.t += dt;
    const k = dt / 33; // normalise to ~30 fps steps
    const t = this.t;
    ctx.save();

    if (this.kind === 'sunrise') this.sun(ctx, t);
    if (this.kind === 'sparkles') this.shine(ctx, t);
    if (this.kind === 'stars') this.shootingStar(ctx, t);
    if (this.kind === 'confetti') this.popperFlash(ctx, t);

    for (const p of this.ps) {
      const sway = this.kind === 'petals' || this.kind === 'leaves' || this.kind === 'snow' || this.kind === 'hearts' || this.kind === 'clovers'
        ? Math.sin(t / 650 + p.ph) * (this.kind === 'snow' ? 1.2 : 2.4) : 0;
      if (this.kind !== 'stars' && this.kind !== 'sparkles') { p.x += (p.vx + sway) * k; p.y += p.vy * k; }
      p.r += p.vr * k;
      if (p.y > S + 80) { p.y = -80; p.x = this.r() * S; }
      if (p.y < -80) { p.y = S + 80; p.x = this.r() * S; }
      if (p.x < -80) p.x = S + 80;
      if (p.x > S + 80) p.x = -80;

      ctx.save();
      ctx.translate(p.x, p.y);
      switch (this.kind) {
        case 'petals': {
          ctx.rotate(p.r);
          ctx.scale(Math.cos(t / 420 + p.ph), 1); // 3D flip
          const g = ctx.createLinearGradient(0, -p.s, 0, p.s);
          g.addColorStop(0, p.c); g.addColorStop(1, '#FCE4EC');
          ctx.fillStyle = g; ctx.globalAlpha = 1; ctx.shadowColor = 'rgba(173,20,87,0.35)'; ctx.shadowBlur = 8;
          ctx.beginPath(); ctx.moveTo(0, -p.s);
          ctx.bezierCurveTo(p.s * 0.8, -p.s * 0.6, p.s * 0.6, p.s * 0.7, 0, p.s);
          ctx.bezierCurveTo(-p.s * 0.6, p.s * 0.7, -p.s * 0.8, -p.s * 0.6, 0, -p.s);
          ctx.fill();
          break;
        }
        case 'leaves': {
          ctx.rotate(p.r);
          ctx.scale(Math.cos(t / 500 + p.ph), 1);
          ctx.fillStyle = p.c; ctx.globalAlpha = 0.95;
          ctx.beginPath(); ctx.moveTo(0, -p.s); ctx.quadraticCurveTo(p.s * 0.75, 0, 0, p.s); ctx.quadraticCurveTo(-p.s * 0.75, 0, 0, -p.s); ctx.fill();
          ctx.strokeStyle = 'rgba(0,0,0,0.25)'; ctx.lineWidth = 2; ctx.beginPath(); ctx.moveTo(0, -p.s); ctx.lineTo(0, p.s); ctx.stroke();
          break;
        }
        case 'snow': {
          ctx.fillStyle = '#FFFFFF'; ctx.globalAlpha = 0.95;
          ctx.shadowColor = 'rgba(255,255,255,0.9)'; ctx.shadowBlur = 8;
          ctx.beginPath(); ctx.arc(0, 0, p.s * 0.5, 0, Math.PI * 2); ctx.fill();
          break;
        }
        case 'stars': {
          const tw = 0.5 + 0.5 * Math.sin(t / 380 + p.ph);
          ctx.rotate(p.r * 0.2);
          ctx.scale(0.4 + tw * 0.8, 0.4 + tw * 0.8);
          ctx.globalAlpha = 0.35 + tw * 0.65;
          ctx.fillStyle = p.kind === 0 ? '#FFE082' : '#FFFFFF';
          ctx.shadowColor = '#FFF8E1'; ctx.shadowBlur = 18;
          starPath(ctx, p.s); ctx.fill();
          break;
        }
        case 'sparkles': {
          const life = (t / 1600 + p.ph / 6.28) % 1; // each sparkle pops in and out
          const sc = Math.sin(life * Math.PI);
          ctx.rotate(life * 1.5);
          ctx.scale(sc, sc);
          ctx.globalAlpha = sc;
          ctx.fillStyle = p.kind === 1 ? '#FFF8E1' : '#FFB300';
          ctx.shadowColor = 'rgba(255,160,0,0.8)'; ctx.shadowBlur = 24;
          starPath(ctx, p.s); ctx.fill();
          if (sc > 0.98) { p.x = this.r() * S; p.y = this.r() * S; }
          break;
        }
        case 'hearts': {
          const pulse = 1 + 0.12 * Math.sin(t / 260 + p.ph);
          ctx.rotate(Math.sin(t / 700 + p.ph) * 0.25);
          ctx.scale(pulse, pulse);
          ctx.globalAlpha = 0.9;
          ctx.fillStyle = p.c; ctx.shadowColor = 'rgba(233,30,99,0.35)'; ctx.shadowBlur = 12;
          heartPath(ctx, p.s); ctx.fill();
          ctx.shadowBlur = 0; ctx.strokeStyle = '#FFFFFF'; ctx.lineWidth = 4; ctx.stroke(); ctx.fillStyle = 'rgba(255,255,255,0.55)';
          ctx.beginPath(); ctx.ellipse(-p.s * 0.22, -p.s * 0.22, p.s * 0.1, p.s * 0.06, -0.6, 0, Math.PI * 2); ctx.fill();
          break;
        }
        case 'clovers': {
          ctx.rotate(p.r);
          ctx.globalAlpha = 0.95; ctx.fillStyle = p.c;
          for (let i = 0; i < 4; i++) { ctx.rotate(Math.PI / 2); ctx.save(); ctx.translate(0, -p.s * 0.48); heartPath(ctx, p.s * 0.9); ctx.fill(); ctx.restore(); }
          ctx.strokeStyle = '#1B5E20'; ctx.lineWidth = Math.max(2, p.s * 0.08); ctx.lineCap = 'round';
          ctx.beginPath(); ctx.moveTo(0, 0); ctx.quadraticCurveTo(p.s * 0.3, p.s * 0.7, p.s * 0.1, p.s * 1.2); ctx.stroke();
          break;
        }
        case 'confetti': {
          ctx.rotate(p.r);
          ctx.scale(1, Math.cos(t / 180 + p.ph)); // spinning flip
          ctx.fillStyle = p.c;
          if (p.kind === 0) ctx.fillRect(-p.s * 0.6, -p.s * 0.3, p.s * 1.2, p.s * 0.6);
          else if (p.kind === 1) { ctx.beginPath(); ctx.arc(0, 0, p.s * 0.4, 0, Math.PI * 2); ctx.fill(); }
          else { ctx.fillRect(-p.s * 0.15, -p.s * 0.8, p.s * 0.3, p.s * 1.6); }
          break;
        }
        case 'sunrise': {
          ctx.globalAlpha = 0.6 + 0.4 * Math.sin(t / 300 + p.ph);
          ctx.fillStyle = '#FFF59D'; ctx.shadowColor = '#FFF176'; ctx.shadowBlur = 14;
          ctx.beginPath(); ctx.arc(0, 0, p.s, 0, Math.PI * 2); ctx.fill();
          break;
        }
      }
      ctx.restore();
    }
    ctx.restore();
  }

  /** The sun clearly rises (repeats every 9s), with slowly turning rays and a breathing glow. */
  private sun(ctx: CanvasRenderingContext2D, t: number) {
    const cycle = t % 9000;
    const rise = ease(cycle / 2600);
    const fade = cycle > 8400 ? 1 - (cycle - 8400) / 600 : 1;
    const top = this.textPos === 'top';
    const cx = top ? S * 0.5 : S * 0.68;
    const cy = 1180 - rise * (top ? 400 : 860); // rises from below the edge into clear space (y≈780 or ≈320)
    ctx.save();
    ctx.globalAlpha = fade;
    // sky warms as the sun rises
    ctx.fillStyle = `rgba(255,190,90,${0.18 * rise})`;
    ctx.fillRect(0, 0, S, S);
    // rotating rays
    ctx.save();
    ctx.translate(cx, cy);
    ctx.rotate(t / 6000);
    for (let i = 0; i < 18; i++) {
      ctx.rotate((Math.PI * 2) / 18);
      ctx.beginPath(); ctx.moveTo(0, 0); ctx.lineTo(-38, -900); ctx.lineTo(38, -900); ctx.closePath();
      ctx.fillStyle = `rgba(255,248,200,${0.22 * rise})`;
      ctx.fill();
    }
    ctx.restore();
    const pulse = 1 + 0.06 * Math.sin(t / 500);
    const g = ctx.createRadialGradient(cx, cy, 0, cx, cy, 420 * pulse);
    g.addColorStop(0, 'rgba(255,250,210,0.95)');
    g.addColorStop(0.25, 'rgba(255,214,120,0.7)');
    g.addColorStop(1, 'rgba(255,170,80,0)');
    ctx.fillStyle = g;
    ctx.fillRect(0, 0, S, S);
    ctx.fillStyle = '#FFF6D0';
    ctx.beginPath(); ctx.arc(cx, cy, 120 * pulse, 0, Math.PI * 2); ctx.fill();
    ctx.restore();
  }

  /** A golden light band sweeps across the card every 3.5s. */
  private shine(ctx: CanvasRenderingContext2D, t: number) {
    const p = (t % 3500) / 3500;
    if (p > 0.55) return;
    const x = -400 + (p / 0.55) * (S + 800);
    ctx.save();
    ctx.translate(x, 0);
    ctx.rotate(0.35);
    const g = ctx.createLinearGradient(-160, 0, 160, 0);
    g.addColorStop(0, 'rgba(255,215,64,0)');
    g.addColorStop(0.5, 'rgba(255,245,200,0.55)');
    g.addColorStop(1, 'rgba(255,215,64,0)');
    ctx.fillStyle = g;
    ctx.fillRect(-160, -300, 320, S * 1.8);
    ctx.restore();
  }

  /** A bright shooting star crosses the sky every 2.8s. */
  private shootingStar(ctx: CanvasRenderingContext2D, t: number) {
    const p = (t % 2800) / 1100;
    if (p > 1) return;
    const sx = 120 + ((Math.floor(t / 2800) * 337) % 500), sy = 80 + ((Math.floor(t / 2800) * 211) % 260);
    const x = sx + p * 620, y = sy + p * 360;
    const g = ctx.createLinearGradient(x - 300, y - 174, x, y);
    g.addColorStop(0, 'rgba(255,255,255,0)');
    g.addColorStop(1, `rgba(255,255,240,${1 - p * 0.6})`);
    ctx.save();
    ctx.strokeStyle = g; ctx.lineWidth = 7; ctx.lineCap = 'round';
    ctx.beginPath(); ctx.moveTo(x - 300, y - 174); ctx.lineTo(x, y); ctx.stroke();
    ctx.fillStyle = '#FFFFFF'; ctx.shadowColor = '#FFFFFF'; ctx.shadowBlur = 24;
    ctx.beginPath(); ctx.arc(x, y, 9, 0, Math.PI * 2); ctx.fill();
    ctx.restore();
  }

  /** Short warm flash from both lower corners as the confetti "pops" (every 5s). */
  private popperFlash(ctx: CanvasRenderingContext2D, t: number) {
    const p = (t % 5000) / 700;
    if (p > 1) return;
    ctx.save();
    for (const cx of [0, S]) {
      const g = ctx.createRadialGradient(cx, S, 0, cx, S, 520 * ease(p));
      g.addColorStop(0, `rgba(255,236,150,${0.6 * (1 - p)})`);
      g.addColorStop(1, 'rgba(255,236,150,0)');
      ctx.fillStyle = g;
      ctx.fillRect(0, 0, S, S);
    }
    ctx.restore();
  }
}

/** Draws one animated frame: background → effect → text layer. */
export function drawAnimatedFrame(ctx: CanvasRenderingContext2D, px: number, layers: { bg: HTMLCanvasElement; fg: HTMLCanvasElement }, fx: CardEffect, dt: number) {
  ctx.setTransform(1, 0, 0, 1, 0, 0);
  ctx.drawImage(layers.bg, 0, 0, px, px);
  ctx.setTransform(px / S, 0, 0, px / S, 0, 0);
  fx.draw(ctx, dt);
  ctx.setTransform(1, 0, 0, 1, 0, 0);
  ctx.drawImage(layers.fg, 0, 0, px, px);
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

/** Records a short animated clip (background + effect + text) into a real video File. */
export async function recordCardVideo(layers: { bg: HTMLCanvasElement; fg: HTMLCanvasElement }, kind: EffectKind, seed: number, textPos: 'top' | 'center' | 'bottom' = 'center', ms = 5000, size = 720): Promise<File> {
  const type = pickVideoType();
  if (!type) throw new Error('video recording not supported');
  const c = document.createElement('canvas');
  c.width = size; c.height = size;
  const ctx = c.getContext('2d')!;
  const fx = new CardEffect(kind, seed, textPos);
  const stream = c.captureStream(30);
  const rec = new MediaRecorder(stream, { mimeType: type, videoBitsPerSecond: 3_000_000 });
  const chunks: Blob[] = [];
  rec.ondataavailable = (e) => e.data.size && chunks.push(e.data);
  const done = new Promise<void>((res) => { rec.onstop = () => res(); });
  rec.start();
  let last = performance.now();
  const start = last;
  await new Promise<void>((res) => {
    const frame = (now: number) => {
      drawAnimatedFrame(ctx, size, layers, fx, now - last);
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
