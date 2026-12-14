import { useState } from 'react';
import { ExternalLink } from 'lucide-react';
import { useI18n } from '../i18n/I18nProvider';
import { HELLOLIFE_HOME, HELLOLIFE_PRIVACY, joinHelloLife, joinedName, parseContact, rememberJoined } from '../lib/helloLife';

/**
 * The free sign-up box at the top of the home page (the same list as hellolife365.com's front page): name +
 * email or phone, no password. It adds the visitor to HelloLife365's member list, so joining here is joining there.
 */
export function HelloLifeJoin() {
  const { t, lang } = useI18n();
  const j = t.hlJoin;
  const [had] = useState(joinedName);
  const [name, setName] = useState('');
  const [contact, setContact] = useState('');
  const [trap, setTrap] = useState('');
  const [busy, setBusy] = useState(false);
  const [msg, setMsg] = useState<{ text: string; ok: boolean } | null>(had ? { text: j.had.replace('{n}', had), ok: true } : null);
  const [done, setDone] = useState(Boolean(had));

  const submit = async (e: React.FormEvent) => {
    e.preventDefault();
    if (busy) return;
    const n = name.trim();
    if (!n) { setMsg({ text: j.eName, ok: false }); return; }
    const c = parseContact(contact);
    if (!c) { setMsg({ text: j.eContact, ok: false }); return; }
    if (trap) { setDone(true); setMsg({ text: j.ok.replace('{n}', n), ok: true }); return; } // bots fill the hidden field
    setBusy(true);
    const r = await joinHelloLife({ name: n, ...c, lang, source: 'hellocard365' });
    setBusy(false);
    if (r === 'ok' || r === 'dup') {
      rememberJoined(n);
      setDone(true);
      setMsg({ text: (r === 'ok' ? j.ok : j.dup).replace('{n}', n), ok: true });
    } else setMsg({ text: r === 'net' ? j.net : j.fail, ok: false });
  };

  const field = 'mt-1 block min-h-[56px] w-full rounded-2xl border border-sun-light bg-white px-4 text-[18px] shadow-[0_4px_14px_rgba(120,80,20,0.06)] focus:border-sun focus:outline-none';
  return (
    <section aria-labelledby="hl-join-title" data-testid="hellolife-join" className="relative">
      <h2 id="hl-join-title" className="text-[24px] font-bold leading-[1.3] tracking-[-0.02em] sm:text-[28px]">{j.heading}</h2>
      {!done && (
        <form onSubmit={submit} noValidate className="mt-2 grid gap-3 sm:grid-cols-2">
          <label className="block text-[18px] font-semibold">{j.name}
            <input value={name} onChange={(e) => setName(e.target.value)} maxLength={40} autoComplete="name" className={field} data-testid="hl-name" />
          </label>
          <label className="block text-[18px] font-semibold">{j.contact}
            <input value={contact} onChange={(e) => setContact(e.target.value)} maxLength={80} autoComplete="email" inputMode="email" className={field} data-testid="hl-contact" />
          </label>
          <input type="text" tabIndex={-1} aria-hidden="true" autoComplete="off" value={trap} onChange={(e) => setTrap(e.target.value)}
            className="pointer-events-none absolute left-0 top-0 h-px w-px overflow-hidden opacity-0 [clip:rect(0,0,0,0)]" name="website" />
          <button type="submit" disabled={busy} data-testid="hl-submit"
            className="min-h-[60px] min-w-0 rounded-[20px] bg-free px-4 py-2 text-[22px] leading-[1.2] [overflow-wrap:anywhere] font-bold text-white transition-[transform,background-color] duration-150 hover:bg-free-dark active:scale-[0.98] disabled:opacity-70">
            {j.btn}
          </button>
          <Visit label={j.visit} />
        </form>
      )}
      <p role="status" aria-live="polite" data-testid="hl-msg"
        className={`text-[18px] font-semibold ${msg ? 'mt-3' : ''} ${msg?.ok ? 'text-free-dark' : 'text-[#B42318]'}`}>{msg?.text}</p>
      {done ? <div className="mt-3"><Visit label={j.visit} /></div> : (
        <p className="mt-2 text-[15px] leading-[1.5] text-[#5A4A33]">
          {j.note}{' '}
          <a href={HELLOLIFE_PRIVACY} target="_blank" rel="noopener" className="inline-flex min-h-touch items-center gap-1 font-semibold text-free-dark underline">
            {j.privacy}<ExternalLink size={16} aria-hidden="true" />
          </a>
        </p>
      )}
    </section>
  );
}

/** The only HelloLife365 element on the page besides the form: a plain shortcut to hellolife365.com. */
function Visit({ label }: { label: string }) {
  return (
    <a href={HELLOLIFE_HOME} target="_blank" rel="noopener" data-testid="hl-visit"
      className="flex min-h-[60px] min-w-0 items-center justify-center gap-2 rounded-[20px] border-2 border-free bg-white px-4 py-2 text-center text-[20px] leading-[1.2] [overflow-wrap:anywhere] font-bold text-free-dark transition-colors hover:bg-[#EEF7F1]">
      {label}<ExternalLink size={20} aria-hidden="true" />
    </a>
  );
}
