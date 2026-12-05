import { useEffect, useRef, useState } from 'react';
import { Link, useNavigate, useSearchParams } from 'react-router-dom';
import { loadMessages, messagesFor } from '../i18n/messages';
import { detectLang } from '../i18n/I18nProvider';
import { finishNaver } from '../lib/socialAuth';
import type { Lang } from '../lib/types';

/** /auth/naver — Naver sends the member back here; finish the login and go to My Page. */
export function NaverCallbackPage() {
  const [params] = useSearchParams();
  const navigate = useNavigate();
  const started = useRef(false);
  const [fail, setFail] = useState<{ lang: Lang; noEmail: boolean } | null>(null);
  const lang = (fail?.lang ?? detectLang()) as Lang;
  const [, setMsgs] = useState(0);
  useEffect(() => { void loadMessages(lang).then(() => setMsgs((n) => n + 1)); }, [lang]);
  const t = messagesFor(lang).auth;

  useEffect(() => {
    if (started.current) return;
    started.current = true;
    const code = params.get('code');
    const state = params.get('state');
    if (!code || !state) { setFail({ lang: detectLang() as Lang, noEmail: false }); return; }
    void finishNaver(code, state).then((r) => {
      if (r.ok) navigate(`/${r.lang}/my/`, { replace: true });
      else setFail({ lang: r.lang, noEmail: r.reason === 'no_email' });
    });
  }, [params, navigate]);

  return (
    <main className="mx-auto max-w-lg space-y-5 p-8 text-center">
      {fail ? (
        <>
          <p role="alert" className="text-lg font-semibold">{fail.noEmail ? t.naverNoEmail : t.socialFail}</p>
          <Link to={`/${lang}/login/`} className="inline-flex min-h-touch items-center rounded-xl bg-free px-6 text-lg font-bold text-white">{t.loginTab}</Link>
        </>
      ) : <p role="status" className="text-lg">{t.signingIn}</p>}
    </main>
  );
}
