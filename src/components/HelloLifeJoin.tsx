import { useState } from 'react';
import { ExternalLink } from 'lucide-react';
import { useI18n } from '../i18n/I18nProvider';
import { HELLOLIFE_PRIVACY, joinHelloLife, joinedName, parseContact, rememberJoined } from '../lib/helloLife';

/**
 * The HelloLife365 free sign-up box (the same one as on hellolife365.com's front page): name + email or phone,
 * no password. It adds the visitor to HelloLife365's member list, so joining here is joining there.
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

  const field = 'mt-1 block min-h-[56px] w-full rounded-2xl border border-sun-light bg-white px-4 text-[18px] focus:border-sun focus:outline-none';
  return (
    <section aria-labelledby="hl-join-title" data-testid="hellolife-join"
      className="relative rounded-[28px] border border-[#CFE6D8] bg-[#F3FAF5] p-5 sm:p-8">
      <p className="text-[16px] font-bold tracking-[0.02em] text-free-dark">HelloLife365 · {j.badge}</p>
      <h2 id="hl-join-title" className="mt-1 text-[26px] font-bold leading-[1.25] tracking-[-0.02em] sm:text-[30px]">
        {j.title1}<br />{j.title2}
      </h2>
      <p className="mt-2 whitespace-pre-line text-[18px] leading-[1.6] text-[#4A4A3A]">{j.sub}</p>
      {!done && (
        <form onSubmit={submit} noValidate className="mt-4 grid gap-3 sm:grid-cols-2">
          <label className="block text-[18px] font-semibold">{j.name}
            <input value={name} onChange={(e) => setName(e.target.value)} maxLength={40} autoComplete="name" className={field} data-testid="hl-name" />
          </label>
          <label className="block text-[18px] font-semibold">{j.contact}
            <input value={contact} onChange={(e) => setContact(e.target.value)} maxLength={80} autoComplete="email" inputMode="email" className={field} data-testid="hl-contact" />
          </label>
          <input type="text" tabIndex={-1} aria-hidden="true" autoComplete="off" value={trap} onChange={(e) => setTrap(e.target.value)}
            className="pointer-events-none absolute left-0 top-0 h-px w-px overflow-hidden opacity-0 [clip:rect(0,0,0,0)]" name="website" />
          <p className="text-[16px] leading-[1.55] text-[#4A4A3A] sm:col-span-2">
            {j.note}{' '}
            <a href={HELLOLIFE_PRIVACY} target="_blank" rel="noopener" className="inline-flex min-h-touch items-center gap-1 font-semibold text-free-dark underline">
              {j.privacy}<ExternalLink size={16} aria-hidden="true" />
            </a>
          </p>
          <button type="submit" disabled={busy} data-testid="hl-submit"
            className="min-h-[60px] rounded-[20px] bg-free px-6 text-[22px] font-bold text-white transition-[transform,background-color] duration-150 hover:bg-free-dark active:scale-[0.98] disabled:opacity-70 sm:col-span-2 sm:justify-self-start">
            {j.btn}
          </button>
        </form>
      )}
      <p role="status" aria-live="polite" data-testid="hl-msg"
        className={`text-[18px] font-semibold ${msg ? 'mt-3' : ''} ${msg?.ok ? 'text-free-dark' : 'text-[#B42318]'}`}>{msg?.text}</p>
    </section>
  );
}
