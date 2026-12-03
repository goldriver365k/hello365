import { useEffect, useState } from 'react';
import { useParams } from 'react-router-dom';
import { useI18n } from '../i18n/I18nProvider';
import { useHead } from '../lib/head';
import { functionsUrl } from '../lib/supabase';
import { useSettings } from '../lib/settings';
import { Emoji } from '../components/Emoji';

const TELEGRAM_BOT = import.meta.env.VITE_TELEGRAM_BOT_USERNAME as string | undefined;

/**
 * Recipient consent page — no account needed. Talks to the `recipient-consent` Edge Function,
 * which uses the service role on the server; the browser never reads other users' data.
 */
export function ConsentPage() {
  const { token = '' } = useParams();
  const { t, lang, f } = useI18n();
  const [state, setState] = useState<'loading' | 'ready' | 'granted' | 'declined' | 'invalid'>('loading');
  const [sender, setSender] = useState('');
  const settings = useSettings();
  const telegram = settings.public_channels.includes('telegram') && !!TELEGRAM_BOT;
  useHead({ title: t.consent.title, lang, noindex: true });

  useEffect(() => {
    if (!functionsUrl || !/^[0-9a-f-]{36}$/i.test(token)) { setState('invalid'); return; }
    fetch(`${functionsUrl}/recipient-consent?token=${encodeURIComponent(token)}`)
      .then((r) => (r.ok ? r.json() : Promise.reject()))
      .then((d: { sender: string; status: string }) => {
        setSender(d.sender);
        setState(d.status === 'granted' ? 'granted' : d.status === 'declined' || d.status === 'revoked' ? 'declined' : 'ready');
      })
      .catch(() => setState('invalid'));
  }, [token]);

  async function answer(decision: 'grant' | 'decline') {
    const r = await fetch(`${functionsUrl}/recipient-consent`, {
      method: 'POST', headers: { 'Content-Type': 'application/json' }, body: JSON.stringify({ token, decision }),
    });
    setState(r.ok ? (decision === 'grant' ? 'granted' : 'declined') : 'invalid');
  }

  return (
    <div className="mx-auto max-w-lg space-y-5 py-6">
      <h1 className="flex items-center gap-3 text-[30px] font-extrabold"><Emoji name="love-letter" size={48} />{t.consent.title}</h1>
      {state === 'loading' && <p className="text-lg">{t.common.loading}</p>}
      {state === 'invalid' && <p role="alert" className="rounded-2xl bg-white p-5 text-lg shadow-card">{t.consent.invalid}</p>}
      {(state === 'ready' || state === 'granted' || state === 'declined') && (
        <div className="space-y-4 rounded-3xl bg-white p-5 shadow-card">
          <p className="text-lg">{f(t.consent.intro, { name: sender })}</p>
          <p className="text-base text-ink/80">{t.consent.note}</p>
          {state === 'ready' && (
            <div className="grid gap-3">
              <button className="min-h-[60px] rounded-2xl bg-free text-btn font-bold text-white" onClick={() => answer('grant')}>{t.consent.agree}</button>
              {telegram && (
                <a href={`https://t.me/${TELEGRAM_BOT}?start=r_${token}`} target="_blank" rel="noopener"
                  className="flex min-h-[60px] items-center justify-center rounded-2xl bg-free text-btn font-bold text-white">✈️ {t.schedule.telegramConsent}</a>
              )}
              <button className="min-h-[60px] rounded-2xl border-2 border-ink/30 text-lg font-bold" onClick={() => answer('decline')}>{t.consent.decline}</button>
            </div>
          )}
          {state === 'granted' && (
            <>
              <p role="status" className="rounded-2xl bg-free p-4 text-lg font-bold text-white">{t.consent.agreed}</p>
              <button className="min-h-touch rounded-xl border-2 border-ink/30 px-4 text-lg" onClick={() => answer('decline')}>{t.consent.decline}</button>
            </>
          )}
          {state === 'declined' && <p role="status" className="rounded-2xl bg-sun-light p-4 text-lg font-bold">{t.consent.declined}</p>}
        </div>
      )}
    </div>
  );
}
