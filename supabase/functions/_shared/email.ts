// Email delivery via Resend (https://resend.com/docs/api-reference/emails/send-email).
import { env, escapeHtml, SITE_URL } from './env.ts';

export interface CardEmail {
  to: string;
  lang: 'ko' | 'en';
  title: string;
  body: string;
  imageUrl: string;
  cardUrl: string;
  senderName?: string | null;
  manageUrl: string; // change time / unsubscribe
  idempotencyKey: string;
}

const T = {
  ko: { subject: (s?: string | null) => (s ? `${s}님이 보낸 오늘의 인사카드 💌` : '오늘의 인사카드가 도착했어요 💌'), from: (s: string) => `- ${s} 드림 -`,
        share: '이 카드 다른 사람에게 보내기', visit: 'HelloCard365 방문하기', manage: '수신 시간 변경 · 수신 중지', footer: '이 메일은 수신에 동의하신 분께만 발송됩니다.' },
  en: { subject: (s?: string | null) => (s ? `A greeting card from ${s} 💌` : "Today's greeting card is here 💌"), from: (s: string) => `— From ${s}`,
        share: 'Send this card to someone', visit: 'Visit HelloCard365', manage: 'Change time · Unsubscribe', footer: 'You receive this email because you agreed to receive greeting cards.' },
};

export function renderEmail(m: CardEmail) {
  const t = T[m.lang];
  const btn = (href: string, label: string, bg: string) =>
    `<a href="${escapeHtml(href)}" style="display:inline-block;margin:6px;padding:14px 22px;border-radius:12px;background:${bg};color:#fff;font-size:18px;font-weight:700;text-decoration:none">${escapeHtml(label)}</a>`;
  const html = `<!doctype html><html lang="${m.lang}"><body style="margin:0;background:#FFFCF5;font-family:'Noto Sans KR',Arial,sans-serif;color:#333">
<table role="presentation" width="100%" cellpadding="0" cellspacing="0"><tr><td align="center" style="padding:24px 12px">
<table role="presentation" width="100%" style="max-width:560px;background:#fff;border-radius:20px;padding:24px">
<tr><td align="center"><img src="${SITE_URL}/icons/icon-192.png" width="56" height="56" alt="HelloCard365"><div style="font-size:22px;font-weight:800;margin-top:6px">HelloCard<span style="color:#B9761A">365</span></div></td></tr>
<tr><td align="center" style="padding:16px 0"><img src="${escapeHtml(m.imageUrl)}" width="512" style="width:100%;max-width:512px;border-radius:16px" alt="${escapeHtml(m.title)} — ${escapeHtml(m.body)}"></td></tr>
<tr><td align="center" style="font-size:24px;font-weight:700">${escapeHtml(m.title)}</td></tr>
<tr><td align="center" style="font-size:19px;padding:6px 0 4px">${escapeHtml(m.body)}</td></tr>
${m.senderName ? `<tr><td align="center" style="font-size:18px;padding-bottom:8px">${escapeHtml(t.from(m.senderName))}</td></tr>` : ''}
<tr><td align="center" style="padding:12px 0">${btn(m.cardUrl, t.share, '#1F6B45')}${btn(`${SITE_URL}/${m.lang}/`, t.visit, '#E9A23B')}</td></tr>
<tr><td align="center" style="font-size:15px;color:#666;padding-top:12px"><a href="${escapeHtml(m.manageUrl)}" style="color:#666">${escapeHtml(t.manage)}</a><br>${escapeHtml(t.footer)}</td></tr>
</table></td></tr></table></body></html>`;
  const text = `${m.title}\n${m.body}\n${m.senderName ? t.from(m.senderName) + '\n' : ''}\n${m.cardUrl}\n\n${t.manage}: ${m.manageUrl}`;
  return { subject: t.subject(m.senderName), html, text };
}

export async function sendEmail(m: CardEmail): Promise<{ ok: true; id: string } | { ok: false; error: string; retryable: boolean }> {
  const key = env('RESEND_API_KEY');
  const from = env('EMAIL_FROM'); // e.g. "HelloCard365 <cards@hellocard365.com>" (domain must be verified with SPF/DKIM)
  if (!key || !from) return { ok: false, error: 'email provider not configured', retryable: false };
  const { subject, html, text } = renderEmail(m);
  const res = await fetch('https://api.resend.com/emails', {
    method: 'POST',
    headers: { Authorization: `Bearer ${key}`, 'Content-Type': 'application/json', 'Idempotency-Key': m.idempotencyKey.slice(0, 256) },
    body: JSON.stringify({
      from, to: [m.to], subject, html, text,
      headers: { 'List-Unsubscribe': `<${m.manageUrl}>`, 'List-Unsubscribe-Post': 'List-Unsubscribe=One-Click' },
    }),
  });
  if (res.ok) {
    const data = await res.json();
    return { ok: true, id: data.id };
  }
  const err = await res.text();
  return { ok: false, error: `resend ${res.status}: ${err.slice(0, 300)}`, retryable: res.status === 429 || res.status >= 500 };
}
