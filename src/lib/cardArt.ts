/**
 * Procedural placeholder artwork for HelloCard365 cards.
 * Every background is drawn from code (no third‑party images), so there is no copyright risk.
 * These are TEMPORARY images (license.status = "placeholder") until final artwork is produced.
 * All drawing is done on a virtual 1080×1080 coordinate system; callers scale the context.
 */
import type { ArtTheme } from './types';

type Ctx = CanvasRenderingContext2D;
const S = 1080;

export function rng(seed: number) {
  let a = seed >>> 0;
  return () => {
    a = (a + 0x6d2b79f5) >>> 0;
    let t = a;
    t = Math.imul(t ^ (t >>> 15), t | 1);
    t ^= t + Math.imul(t ^ (t >>> 7), t | 61);
    return ((t ^ (t >>> 14)) >>> 0) / 4294967296;
  };
}

function vGrad(ctx: Ctx, stops: string[]) {
  const g = ctx.createLinearGradient(0, 0, 0, S);
  stops.forEach((c, i) => g.addColorStop(i / Math.max(1, stops.length - 1), c));
  ctx.fillStyle = g;
  ctx.fillRect(0, 0, S, S);
}

function alpha(hex: string, a: number) {
  const h = hex.replace('#', '');
  const n = parseInt(h.length === 3 ? h.split('').map((x) => x + x).join('') : h, 16);
  return `rgba(${(n >> 16) & 255},${(n >> 8) & 255},${n & 255},${a})`;
}

function circle(ctx: Ctx, x: number, y: number, r: number, fill: string) {
  ctx.beginPath();
  ctx.arc(x, y, r, 0, Math.PI * 2);
  ctx.fillStyle = fill;
  ctx.fill();
}

function glow(ctx: Ctx, x: number, y: number, r: number, color: string) {
  const g = ctx.createRadialGradient(x, y, 0, x, y, r);
  g.addColorStop(0, alpha(color, 0.9));
  g.addColorStop(0.4, alpha(color, 0.35));
  g.addColorStop(1, alpha(color, 0));
  ctx.fillStyle = g;
  ctx.fillRect(x - r, y - r, r * 2, r * 2);
}

function heart(ctx: Ctx, x: number, y: number, s: number, fill: string) {
  ctx.save();
  ctx.translate(x, y);
  ctx.scale(s / 100, s / 100);
  ctx.beginPath();
  ctx.moveTo(0, 30);
  ctx.bezierCurveTo(0, 0, -50, 0, -50, 30);
  ctx.bezierCurveTo(-50, 60, 0, 80, 0, 100);
  ctx.bezierCurveTo(0, 80, 50, 60, 50, 30);
  ctx.bezierCurveTo(50, 0, 0, 0, 0, 30);
  ctx.fillStyle = fill;
  ctx.fill();
  ctx.restore();
}

function flower(ctx: Ctx, x: number, y: number, r: number, petal: string, center: string, rot = 0, petals = 6) {
  ctx.save();
  ctx.translate(x, y);
  ctx.rotate(rot);
  for (let i = 0; i < petals; i++) {
    ctx.rotate((Math.PI * 2) / petals);
    ctx.beginPath();
    ctx.ellipse(0, -r * 0.62, r * 0.36, r * 0.62, 0, 0, Math.PI * 2);
    ctx.fillStyle = petal;
    ctx.fill();
  }
  circle(ctx, 0, 0, r * 0.3, center);
  ctx.restore();
}

function leafShape(ctx: Ctx, x: number, y: number, s: number, rot: number, fill: string) {
  ctx.save();
  ctx.translate(x, y);
  ctx.rotate(rot);
  ctx.beginPath();
  ctx.moveTo(0, -s);
  ctx.quadraticCurveTo(s * 0.7, 0, 0, s);
  ctx.quadraticCurveTo(-s * 0.7, 0, 0, -s);
  ctx.fillStyle = fill;
  ctx.fill();
  ctx.strokeStyle = 'rgba(0,0,0,0.12)';
  ctx.lineWidth = s * 0.05;
  ctx.beginPath();
  ctx.moveTo(0, -s);
  ctx.lineTo(0, s);
  ctx.stroke();
  ctx.restore();
}

function clover(ctx: Ctx, x: number, y: number, s: number, rot: number, fill: string) {
  ctx.save();
  ctx.translate(x, y);
  ctx.rotate(rot);
  for (let i = 0; i < 4; i++) {
    ctx.save();
    ctx.rotate((Math.PI / 2) * i);
    heart(ctx, 0, -s * 1.02, s, fill);
    ctx.restore();
  }
  ctx.strokeStyle = fill;
  ctx.lineWidth = s * 0.12;
  ctx.lineCap = 'round';
  ctx.beginPath();
  ctx.moveTo(0, 0);
  ctx.quadraticCurveTo(s * 0.3, s * 0.9, s * 0.1, s * 1.6);
  ctx.stroke();
  ctx.restore();
}

function star(ctx: Ctx, x: number, y: number, r: number, fill: string) {
  ctx.save();
  ctx.translate(x, y);
  ctx.beginPath();
  for (let i = 0; i < 10; i++) {
    const rr = i % 2 === 0 ? r : r * 0.42;
    const a = (Math.PI / 5) * i - Math.PI / 2;
    ctx.lineTo(Math.cos(a) * rr, Math.sin(a) * rr);
  }
  ctx.closePath();
  ctx.fillStyle = fill;
  ctx.fill();
  ctx.restore();
}

function sparkle(ctx: Ctx, x: number, y: number, r: number, fill: string) {
  ctx.save();
  ctx.translate(x, y);
  ctx.beginPath();
  ctx.moveTo(0, -r);
  ctx.quadraticCurveTo(0, 0, r, 0);
  ctx.quadraticCurveTo(0, 0, 0, r);
  ctx.quadraticCurveTo(0, 0, -r, 0);
  ctx.quadraticCurveTo(0, 0, 0, -r);
  ctx.fillStyle = fill;
  ctx.fill();
  ctx.restore();
}

function hills(ctx: Ctx, baseY: number, amp: number, fill: string, phase: number) {
  ctx.beginPath();
  ctx.moveTo(0, S);
  for (let x = 0; x <= S; x += 20) {
    ctx.lineTo(x, baseY + Math.sin(x / 170 + phase) * amp + Math.sin(x / 63 + phase * 2) * amp * 0.25);
  }
  ctx.lineTo(S, S);
  ctx.closePath();
  ctx.fillStyle = fill;
  ctx.fill();
}

function mountains(ctx: Ctx, baseY: number, h: number, fill: string, r: () => number) {
  ctx.beginPath();
  ctx.moveTo(0, S);
  ctx.lineTo(0, baseY);
  let x = 0;
  while (x < S) {
    const w = 140 + r() * 220;
    ctx.lineTo(x + w / 2, baseY - h * (0.5 + r() * 0.5));
    ctx.lineTo(x + w, baseY);
    x += w;
  }
  ctx.lineTo(S, S);
  ctx.closePath();
  ctx.fillStyle = fill;
  ctx.fill();
}

function waves(ctx: Ctx, baseY: number, fill: string, phase: number, amp = 18) {
  ctx.beginPath();
  ctx.moveTo(0, S);
  for (let x = 0; x <= S; x += 10) ctx.lineTo(x, baseY + Math.sin(x / 60 + phase) * amp);
  ctx.lineTo(S, S);
  ctx.closePath();
  ctx.fillStyle = fill;
  ctx.fill();
}

function cup(ctx: Ctx, x: number, y: number, s: number, color: string) {
  ctx.save();
  ctx.translate(x, y);
  // saucer
  ctx.beginPath();
  ctx.ellipse(0, s * 0.62, s * 0.95, s * 0.16, 0, 0, Math.PI * 2);
  ctx.fillStyle = '#FFFFFF';
  ctx.fill();
  // body
  ctx.beginPath();
  ctx.moveTo(-s * 0.6, -s * 0.1);
  ctx.lineTo(s * 0.6, -s * 0.1);
  ctx.quadraticCurveTo(s * 0.58, s * 0.6, 0, s * 0.6);
  ctx.quadraticCurveTo(-s * 0.58, s * 0.6, -s * 0.6, -s * 0.1);
  ctx.fillStyle = '#FFFFFF';
  ctx.fill();
  // handle
  ctx.lineWidth = s * 0.1;
  ctx.strokeStyle = '#FFFFFF';
  ctx.beginPath();
  ctx.arc(s * 0.66, s * 0.15, s * 0.18, -Math.PI / 2, Math.PI / 2);
  ctx.stroke();
  // coffee
  ctx.beginPath();
  ctx.ellipse(0, -s * 0.1, s * 0.6, s * 0.12, 0, 0, Math.PI * 2);
  ctx.fillStyle = color;
  ctx.fill();
  // steam
  ctx.strokeStyle = 'rgba(255,255,255,0.85)';
  ctx.lineWidth = s * 0.06;
  ctx.lineCap = 'round';
  for (let i = -1; i <= 1; i++) {
    ctx.beginPath();
    ctx.moveTo(i * s * 0.25, -s * 0.3);
    ctx.bezierCurveTo(i * s * 0.25 + s * 0.15, -s * 0.5, i * s * 0.25 - s * 0.15, -s * 0.65, i * s * 0.25, -s * 0.85);
    ctx.stroke();
  }
  ctx.restore();
}

function balloon(ctx: Ctx, x: number, y: number, s: number, fill: string) {
  ctx.beginPath();
  ctx.ellipse(x, y, s * 0.8, s, 0, 0, Math.PI * 2);
  ctx.fillStyle = fill;
  ctx.fill();
  ctx.strokeStyle = 'rgba(80,80,80,0.5)';
  ctx.lineWidth = 3;
  ctx.beginPath();
  ctx.moveTo(x, y + s);
  ctx.bezierCurveTo(x - 20, y + s * 1.6, x + 20, y + s * 2.1, x, y + s * 2.8);
  ctx.stroke();
  circle(ctx, x - s * 0.3, y - s * 0.4, s * 0.15, 'rgba(255,255,255,0.5)');
}

function cake(ctx: Ctx, x: number, y: number, s: number, c1: string, c2: string) {
  ctx.save();
  ctx.translate(x, y);
  ctx.fillStyle = c1;
  ctx.fillRect(-s, -s * 0.2, s * 2, s * 0.8);
  ctx.fillStyle = c2;
  ctx.fillRect(-s * 0.7, -s * 0.75, s * 1.4, s * 0.55);
  ctx.fillStyle = '#FFFFFF';
  for (let i = -3; i <= 3; i++) circle(ctx, i * s * 0.28, -s * 0.2, s * 0.13, '#FFFFFF');
  for (let i = -2; i <= 2; i++) {
    ctx.fillStyle = '#FFF3B0';
    ctx.fillRect(i * s * 0.25 - 5, -s * 1.05, 10, s * 0.3);
    glow(ctx, i * s * 0.25, -s * 1.12, 30, '#FFC93C');
    circle(ctx, i * s * 0.25, -s * 1.12, 9, '#FF9F1C');
  }
  ctx.restore();
}

function catFace(ctx: Ctx, x: number, y: number, s: number, fur: string, ink: string) {
  ctx.save();
  ctx.translate(x, y);
  ctx.fillStyle = fur;
  ctx.beginPath();
  ctx.moveTo(-s * 0.8, -s * 0.3);
  ctx.lineTo(-s * 0.65, -s * 1.05);
  ctx.lineTo(-s * 0.2, -s * 0.7);
  ctx.moveTo(s * 0.8, -s * 0.3);
  ctx.lineTo(s * 0.65, -s * 1.05);
  ctx.lineTo(s * 0.2, -s * 0.7);
  ctx.fill();
  ctx.beginPath();
  ctx.ellipse(0, 0, s, s * 0.82, 0, 0, Math.PI * 2);
  ctx.fill();
  circle(ctx, -s * 0.36, -s * 0.08, s * 0.1, ink);
  circle(ctx, s * 0.36, -s * 0.08, s * 0.1, ink);
  circle(ctx, -s * 0.55, s * 0.2, s * 0.12, 'rgba(255,120,140,0.45)');
  circle(ctx, s * 0.55, s * 0.2, s * 0.12, 'rgba(255,120,140,0.45)');
  ctx.strokeStyle = ink;
  ctx.lineWidth = s * 0.05;
  ctx.lineCap = 'round';
  ctx.beginPath();
  ctx.arc(-s * 0.1, s * 0.15, s * 0.1, 0, Math.PI);
  ctx.arc(s * 0.1, s * 0.15, s * 0.1, 0, Math.PI);
  ctx.stroke();
  ctx.restore();
}

function snowflake(ctx: Ctx, x: number, y: number, r: number, color: string) {
  ctx.save();
  ctx.translate(x, y);
  ctx.strokeStyle = color;
  ctx.lineWidth = Math.max(2, r * 0.12);
  ctx.lineCap = 'round';
  for (let i = 0; i < 6; i++) {
    ctx.rotate(Math.PI / 3);
    ctx.beginPath();
    ctx.moveTo(0, 0);
    ctx.lineTo(0, -r);
    ctx.moveTo(0, -r * 0.55);
    ctx.lineTo(r * 0.25, -r * 0.8);
    ctx.moveTo(0, -r * 0.55);
    ctx.lineTo(-r * 0.25, -r * 0.8);
    ctx.stroke();
  }
  ctx.restore();
}

/** `textPos` lets big motifs (moon) stay clear of where the greeting text sits. */
export function drawArt(ctx: Ctx, theme: ArtTheme, palette: string[], seed: number, textPos: 'top' | 'center' | 'bottom' = 'center') {
  const r = rng(seed);
  const [c1, c2, c3] = palette;
  ctx.save();
  switch (theme) {
    case 'sunrise': {
      vGrad(ctx, [c3, c2, c1]);
      const sx = 300 + r() * 480;
      glow(ctx, sx, 640, 520, '#FFF2B0');
      circle(ctx, sx, 640, 120, '#FFF6D5');
      ctx.globalAlpha = 0.18;
      for (let i = 0; i < 14; i++) {
        const a = (Math.PI / 14) * i + Math.PI;
        ctx.beginPath();
        ctx.moveTo(sx, 640);
        ctx.lineTo(sx + Math.cos(a) * 1200, 640 + Math.sin(a) * 1200);
        ctx.lineTo(sx + Math.cos(a + 0.08) * 1200, 640 + Math.sin(a + 0.08) * 1200);
        ctx.fillStyle = '#FFFFFF';
        ctx.fill();
      }
      ctx.globalAlpha = 1;
      hills(ctx, 730, 40, alpha('#8E5B3C', 0.55), r() * 6);
      hills(ctx, 820, 30, alpha('#5E3B28', 0.75), r() * 6);
      for (let i = 0; i < 5; i++) {
        const bx = 150 + r() * 780, by = 180 + r() * 220;
        ctx.strokeStyle = 'rgba(80,50,30,0.55)';
        ctx.lineWidth = 5;
        ctx.beginPath();
        ctx.moveTo(bx - 22, by);
        ctx.quadraticCurveTo(bx - 10, by - 14, bx, by);
        ctx.quadraticCurveTo(bx + 10, by - 14, bx + 22, by);
        ctx.stroke();
      }
      break;
    }
    case 'coffee': {
      vGrad(ctx, [c1, alpha(c2, 0.9)]);
      for (let i = 0; i < 20; i++) circle(ctx, r() * S, r() * S, 20 + r() * 60, alpha('#FFFFFF', 0.15 + r() * 0.15));
      ctx.fillStyle = alpha(c3, 0.25);
      ctx.fillRect(0, 860, S, 220);
      cup(ctx, r() > 0.5 ? 820 : 260, 860, 150, c3);
      for (let i = 0; i < 6; i++) leafShape(ctx, r() * S, 900 + r() * 150, 26, r() * 6, alpha('#6B8E23', 0.7));
      break;
    }
    case 'flowers': {
      vGrad(ctx, [c1, '#FFFFFF', c1]);
      const corners: [number, number][] = [[0, 0], [S, 0], [0, S], [S, S]];
      for (const [cx, cy] of corners) {
        for (let i = 0; i < 7; i++) {
          const x = cx + (cx ? -1 : 1) * r() * 260, y = cy + (cy ? -1 : 1) * r() * 260;
          leafShape(ctx, x + 40, y + 30, 40, r() * 6, alpha('#5E9E5A', 0.8));
          flower(ctx, x, y, 50 + r() * 50, i % 2 ? c2 : c3, '#FFD95A', r() * 3, 5 + Math.floor(r() * 3));
        }
      }
      for (let i = 0; i < 18; i++) circle(ctx, r() * S, r() * S, 6 + r() * 10, alpha(c2, 0.4));
      break;
    }
    case 'nature': {
      vGrad(ctx, [c1, '#FFFFFF']);
      glow(ctx, 820, 220, 260, '#FFF4C2');
      for (let i = 0; i < 4; i++) {
        const cx = r() * S, cy = 120 + r() * 250;
        for (let j = 0; j < 4; j++) circle(ctx, cx + j * 45, cy + (j % 2) * 10, 45, 'rgba(255,255,255,0.85)');
      }
      mountains(ctx, 720, 260, alpha(c2, 0.55), r);
      mountains(ctx, 820, 180, alpha(c3, 0.75), r);
      hills(ctx, 930, 25, c3, r() * 6);
      break;
    }
    case 'watercolor': {
      ctx.fillStyle = c1;
      ctx.fillRect(0, 0, S, S);
      for (let i = 0; i < 26; i++) {
        const x = r() * S, y = r() * S, rad = 120 + r() * 260;
        const g = ctx.createRadialGradient(x, y, 0, x, y, rad);
        const col = i % 2 ? c2 : c3;
        g.addColorStop(0, alpha(col, 0.5));
        g.addColorStop(1, alpha(col, 0));
        ctx.fillStyle = g;
        ctx.fillRect(x - rad, y - rad, rad * 2, rad * 2);
      }
      // painted leaves & petals along the edges so the card never looks empty
      for (let i = 0; i < 14; i++) {
        const side = i % 4;
        const t = r() * S;
        const x = side === 0 ? t : side === 1 ? S - r() * 160 : side === 2 ? t : r() * 160;
        const y = side === 0 ? r() * 160 : side === 1 ? t : side === 2 ? S - r() * 160 : t;
        if (i % 3 === 0) flower(ctx, x, y, 50 + r() * 40, alpha(c3, 0.8), alpha('#FFFFFF', 0.9), r() * 3, 5);
        else leafShape(ctx, x, y, 36 + r() * 30, r() * 6, alpha(i % 2 ? c2 : '#7FB77E', 0.75));
      }
      for (let i = 0; i < 10; i++) sparkle(ctx, r() * S, r() * S, 8 + r() * 12, alpha('#FFFFFF', 0.85));
      break;
    }
    case 'sea': {
      vGrad(ctx, [c1, '#FFFFFF', c2]);
      glow(ctx, 540, 600, 420, '#FFF2B0');
      circle(ctx, 540, 600, 90, '#FFF6D5');
      waves(ctx, 640, alpha(c2, 0.9), r() * 6, 12);
      waves(ctx, 720, alpha(c3, 0.8), r() * 6, 16);
      waves(ctx, 820, c3, r() * 6, 20);
      for (let i = 0; i < 4; i++) {
        const bx = 150 + r() * 780, by = 180 + r() * 200;
        ctx.strokeStyle = 'rgba(60,60,80,0.5)';
        ctx.lineWidth = 5;
        ctx.beginPath();
        ctx.moveTo(bx - 22, by);
        ctx.quadraticCurveTo(bx - 10, by - 14, bx, by);
        ctx.quadraticCurveTo(bx + 10, by - 14, bx + 22, by);
        ctx.stroke();
      }
      break;
    }
    case 'leaves': {
      vGrad(ctx, [c1, '#FFFFFF']);
      for (let i = 0; i < 34; i++) {
        const edge = r();
        const x = edge < 0.5 ? r() * S : (r() < 0.5 ? r() * 220 : S - r() * 220);
        const y = edge < 0.5 ? (r() < 0.5 ? r() * 220 : S - r() * 220) : r() * S;
        leafShape(ctx, x, y, 30 + r() * 40, r() * 6, alpha(i % 3 === 0 ? c3 : c2, 0.85));
      }
      break;
    }
    case 'simple': {
      vGrad(ctx, [c1, '#FFFFFF', alpha(c2, 0.15)]);
      // soft corner bouquets so the elegant frame doesn't look empty
      for (const [cx, cy] of [[110, 110], [S - 110, S - 110]] as const) {
        for (let i = 0; i < 5; i++) {
          const a = r() * Math.PI * 2, d = r() * 70;
          leafShape(ctx, cx + Math.cos(a) * (d + 40), cy + Math.sin(a) * (d + 40), 30, r() * 6, alpha('#7FB77E', 0.6));
          flower(ctx, cx + Math.cos(a) * d, cy + Math.sin(a) * d, 30 + r() * 18, alpha(c2, 0.55), c3, r() * 3, 6);
        }
      }
      ctx.strokeStyle = c2;
      ctx.lineWidth = 6;
      ctx.strokeRect(60, 60, S - 120, S - 120);
      ctx.lineWidth = 2;
      ctx.strokeRect(84, 84, S - 168, S - 168);
      for (const [x, y] of [[60, 60], [S - 60, 60], [60, S - 60], [S - 60, S - 60]]) sparkle(ctx, x, y, 34, c3);
      flower(ctx, S / 2, 150, 34, alpha(c2, 0.7), c3, 0, 8);
      break;
    }
    case 'hearts': {
      vGrad(ctx, [c1, '#FFFFFF', c1]);
      for (let i = 0; i < 30; i++) heart(ctx, r() * S, r() * S - 50, 30 + r() * 90, alpha(i % 2 ? c2 : c3, 0.25 + r() * 0.5));
      break;
    }
    case 'golden': {
      const g = ctx.createRadialGradient(540, 540, 50, 540, 540, 800);
      g.addColorStop(0, c1 === '#2B2116' ? '#4A3820' : '#FFFFFF');
      g.addColorStop(1, c1);
      ctx.fillStyle = g;
      ctx.fillRect(0, 0, S, S);
      for (let i = 0; i < 36; i++) circle(ctx, r() * S, r() * S, 10 + r() * 50, alpha(c2, 0.12 + r() * 0.25));
      for (let i = 0; i < 26; i++) sparkle(ctx, r() * S, r() * S, 10 + r() * 30, alpha(c3, 0.6 + r() * 0.4));
      break;
    }
    case 'animal': {
      vGrad(ctx, [c1, '#FFFFFF']);
      for (let i = 0; i < 16; i++) {
        const x = r() * S, y = r() * S;
        circle(ctx, x, y, 14, alpha(c2, 0.35));
        for (let k = 0; k < 4; k++) circle(ctx, x - 15 + k * 10, y - 18 - (k % 3 === 0 ? 0 : 6), 6, alpha(c2, 0.35));
      }
      catFace(ctx, r() > 0.5 ? 840 : 240, 870, 130, c2, c3);
      break;
    }
    case 'clover': {
      vGrad(ctx, [c1, '#FFFFFF', c1]);
      for (let i = 0; i < 16; i++) {
        const x = r() < 0.5 ? r() * 260 : S - r() * 260;
        clover(ctx, x, r() * S, 26 + r() * 30, r() * 6, alpha(i % 2 ? c2 : c3, 0.7));
      }
      for (let i = 0; i < 12; i++) sparkle(ctx, r() * S, r() * S, 12 + r() * 16, alpha('#F2C14E', 0.8));
      break;
    }
    case 'night': {
      vGrad(ctx, [c1, c2]);
      for (let i = 0; i < 110; i++) circle(ctx, r() * S, r() * S * 0.8, 1 + r() * 3, alpha('#FFFFFF', 0.4 + r() * 0.6));
      for (let i = 0; i < 6; i++) star(ctx, r() * S, r() * S * 0.6, 10 + r() * 14, alpha(c3, 0.9));
      const mx = r() > 0.5 ? 860 : 220;
      const my = textPos === 'top' ? 640 : 190;
      glow(ctx, mx, my, 220, c3);
      circle(ctx, mx, my, 80, c3);
      circle(ctx, mx + 36, my - 22, 74, c1);
      hills(ctx, 900, 30, alpha('#000000', 0.35), r() * 6);
      break;
    }
    case 'cake': {
      vGrad(ctx, [c1, '#FFFFFF']);
      for (let i = 0; i < 70; i++) {
        ctx.save();
        ctx.translate(r() * S, r() * S);
        ctx.rotate(r() * 6);
        ctx.fillStyle = alpha([c2, c3, '#FFD95A', '#7ED7C1'][i % 4], 0.8);
        ctx.fillRect(-8, -4, 16, 8);
        ctx.restore();
      }
      balloon(ctx, 150, 220, 70, alpha(c2, 0.9));
      balloon(ctx, 930, 260, 64, alpha(c3, 0.9));
      cake(ctx, 540, 900, 150, c2, c3);
      break;
    }
    case 'snow': {
      vGrad(ctx, [c1, c2]);
      for (let i = 0; i < 40; i++) snowflake(ctx, r() * S, r() * S, 10 + r() * 30, alpha('#FFFFFF', 0.6 + r() * 0.4));
      hills(ctx, 900, 35, '#FFFFFF', r() * 6);
      // simple tree
      ctx.fillStyle = c3;
      for (let k = 0; k < 3; k++) {
        ctx.beginPath();
        ctx.moveTo(880, 640 + k * 80);
        ctx.lineTo(800 - k * 20, 760 + k * 80);
        ctx.lineTo(960 + k * 20, 760 + k * 80);
        ctx.fill();
      }
      star(ctx, 880, 630, 26, '#F2C14E');
      break;
    }
  }
  ctx.restore();
}
