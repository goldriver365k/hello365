import { useEffect, useMemo, useRef, useState } from 'react';
import { Link } from 'react-router-dom';
import { CARDS } from '../data/cards';
import { CATEGORIES } from '../data/categories';
import { useAuth } from '../lib/auth';
import { canvasToBlob, FONTS, renderCard } from '../lib/compose';
import { useHead } from '../lib/head';
import { downloadFile } from '../lib/share';
import { supabase } from '../lib/supabase';
import type { FontKey, GreetingCard, Lang, TextPosition } from '../lib/types';

/**
 * /admin — protected. The UI checks profile.role for convenience, but every admin read/write
 * is enforced server-side by RLS policies using public.is_admin() (see migrations).
 * In local development without Supabase, only the content tool (no server data) is available.
 */
type Tab = 'dashboard' | 'cards' | 'members' | 'plans' | 'delivery';
const box = 'rounded-3xl bg-white p-5 shadow-card';
const field = 'mt-1 w-full rounded-xl border-2 border-sun-light bg-white px-3 py-2 text-lg';

export function AdminPage() {
  const { ready, userId, isAdmin } = useAuth();
  const [tab, setTab] = useState<Tab>('dashboard');
  useHead({ title: 'Admin', noindex: true });
  const devLocal = import.meta.env.DEV && !supabase;

  if (!ready) return <p className="p-8 text-lg">Loading…</p>;
  if (!devLocal && (!supabase || !userId || !isAdmin)) {
    return (
      <div className="mx-auto max-w-lg space-y-4 p-8 text-center">
        <h1 className="text-[28px] font-bold">HelloCard365 Admin</h1>
        <p className="text-lg">관리자 계정으로 로그인해야 합니다. (Admin login required)</p>
        {!supabase && <p className="text-lg">Supabase가 연결되지 않았습니다.</p>}
        <Link to="/ko/login/" className="inline-flex min-h-touch items-center rounded-xl bg-sun px-6 text-lg font-bold text-white">로그인</Link>
      </div>
    );
  }
  const tabs: [Tab, string][] = devLocal
    ? [['cards', '인사카드 관리']]
    : [['dashboard', '대시보드'], ['cards', '인사카드 관리'], ['members', '회원 관리'], ['plans', '요금제'], ['delivery', '자동 발송']];

  return (
    <div className="mx-auto max-w-6xl space-y-5 p-4">
      <header className="flex flex-wrap items-center justify-between gap-2">
        <h1 className="text-[28px] font-extrabold">HelloCard365 Admin</h1>
        <Link to="/ko/" className="text-lg underline">← 홈페이지</Link>
      </header>
      {devLocal && <p className="rounded-2xl border-2 border-sun bg-white p-3 text-lg">개발 모드(서버 미연결): 콘텐츠 편집 도구만 사용할 수 있습니다. 변경 사항은 JSON으로 내보내 저장소에 반영하세요.</p>}
      <nav className="flex flex-wrap gap-2">
        {tabs.map(([k, l]) => (
          <button key={k} onClick={() => setTab(k)} className={`min-h-touch rounded-full px-4 text-lg font-semibold ${(devLocal ? 'cards' : tab) === k ? 'bg-sun text-white' : 'bg-white'}`}>{l}</button>
        ))}
      </nav>
      {(devLocal || tab === 'cards') && <CardTool />}
      {!devLocal && tab === 'dashboard' && <Dashboard />}
      {!devLocal && tab === 'members' && <Members />}
      {!devLocal && tab === 'plans' && <Plans />}
      {!devLocal && tab === 'delivery' && <Delivery />}
    </div>
  );
}

function Dashboard() {
  const [stats, setStats] = useState<Record<string, number | string> | null>(null);
  const [err, setErr] = useState('');
  useEffect(() => {
    supabase!.rpc('admin_dashboard_stats').then(({ data, error }) => (error ? setErr(error.message) : setStats(data)));
  }, []);
  const labels: Record<string, string> = {
    total_members: '전체 회원', new_members_today: '오늘 신규 회원', paid_members: '유료 회원', deliveries_today: '오늘 발송',
    deliveries_success_today: '오늘 성공', deliveries_failed_today: '오늘 실패', active_schedules: '활성 예약', monthly_revenue_krw: '월 구독 매출(원)',
  };
  return (
    <div className="space-y-4">
      {err && <p className="text-lg text-[#B3261E]">{err}</p>}
      <div className="grid grid-cols-2 gap-3 md:grid-cols-4">
        {stats && Object.entries(labels).map(([k, l]) => (
          <div key={k} className={box}><p className="text-base">{l}</p><p className="text-[30px] font-extrabold">{String(stats[k] ?? 0)}</p></div>
        ))}
      </div>
      <p className="text-lg">방문자·국가·언어별 통계는 Google Analytics 4에서 확인합니다. 발송 비용·결제 수수료는 결제/발송 서비스 연동 후 집계됩니다.</p>
    </div>
  );
}

function CardTool() {
  const [cards, setCards] = useState<GreetingCard[]>(() => structuredClone(CARDS));
  const [id, setId] = useState(cards[0].id);
  const [lang, setLang] = useState<Lang>('ko');
  const [cat, setCat] = useState('');
  const card = cards.find((c) => c.id === id)!;
  const ref = useRef<HTMLCanvasElement>(null);
  const fileRef = useRef<HTMLInputElement>(null);
  const [msg, setMsg] = useState('');
  const list = useMemo(() => cards.filter((c) => !cat || c.category === cat), [cards, cat]);

  useEffect(() => { if (ref.current) void renderCard(ref.current, card, lang, {}, 540); }, [card, lang]);
  const update = (patch: (c: GreetingCard) => void) =>
    setCards((cs) => cs.map((c) => { if (c.id !== id) return c; const n = structuredClone(c); patch(n); return n; }));

  function exportJson() {
    downloadFile(new File([JSON.stringify(cards, null, 1)], 'cards.json', { type: 'application/json' }));
  }
  async function importJson(f: File) {
    try {
      const data = JSON.parse(await f.text()) as GreetingCard[];
      if (!Array.isArray(data) || !data.every((c) => c.id && c.category && c.text?.ko && c.text?.en)) throw new Error('형식 오류');
      setCards(data);
      setId(data[0].id);
      setMsg(`${data.length}장 불러옴 (미리보기 전용 — 저장소의 src/data/cards.json에 반영해야 공개됩니다)`);
    } catch (e) { setMsg(`가져오기 실패: ${(e as Error).message}`); }
  }
  async function savePng() {
    const c = document.createElement('canvas');
    await renderCard(c, card, lang, {}, 1080);
    const blob = await canvasToBlob(c);
    const file = new File([blob], `${card.id}-${lang}.png`, { type: 'image/png' });
    if (supabase) {
      // Pre-composited images are used by server-side email delivery (제16장 서버 측 합성 대체).
      const { error } = await supabase.storage.from('card-composites').upload(`${lang}/${card.id}.png`, file, { upsert: true, contentType: 'image/png' });
      setMsg(error ? `업로드 실패: ${error.message}` : `Storage card-composites/${lang}/${card.id}.png 업로드 완료`);
    } else downloadFile(file);
  }
  async function saveAllComposites() {
    if (!supabase) return;
    let ok = 0;
    for (const c of cards) for (const l of ['ko', 'en'] as Lang[]) {
      const cv = document.createElement('canvas');
      await renderCard(cv, c, l, {}, 1080);
      const { error } = await supabase.storage.from('card-composites').upload(`${l}/${c.id}.png`, await canvasToBlob(cv), { upsert: true, contentType: 'image/png' });
      if (!error) ok++;
      setMsg(`완성 이미지 업로드 중… ${ok}`);
    }
    setMsg(`완성 이미지 ${ok}개 업로드 완료`);
  }

  return (
    <div className="grid gap-4 lg:grid-cols-[280px_1fr_1fr]">
      <div className={`${box} max-h-[80vh] overflow-auto`}>
        <select className={field} value={cat} onChange={(e) => setCat(e.target.value)}>
          <option value="">전체 카테고리 ({cards.length})</option>
          {CATEGORIES.map((c) => <option key={c.id} value={c.id}>{c.name.ko}</option>)}
        </select>
        <ul className="mt-2">
          {list.map((c) => (
            <li key={c.id}><button onClick={() => setId(c.id)} className={`w-full rounded-lg px-2 py-2 text-left text-base ${c.id === id ? 'bg-sun-light font-bold' : ''}`}>{c.id} · {c.text.ko.title}</button></li>
          ))}
        </ul>
      </div>
      <div className={box}>
        <div className="mb-2 flex gap-2">
          {(['ko', 'en'] as Lang[]).map((l) => <button key={l} onClick={() => setLang(l)} className={`min-h-touch rounded-lg px-4 text-lg ${lang === l ? 'bg-sun text-white' : 'bg-cream'}`}>{l}</button>)}
        </div>
        <canvas ref={ref} className="w-full rounded-xl" />
        <p className="mt-2 text-base">라이선스: {card.license.status} · {card.license.source}</p>
        <div className="mt-3 flex flex-wrap gap-2">
          <button onClick={savePng} className="min-h-touch rounded-xl bg-free px-4 text-lg font-bold text-white">완성 이미지 저장</button>
          {supabase && <button onClick={saveAllComposites} className="min-h-touch rounded-xl bg-send px-4 text-lg font-bold text-white">전체 완성 이미지 업로드</button>}
          <button onClick={exportJson} className="min-h-touch rounded-xl border-2 border-ink/30 px-4 text-lg">JSON 내보내기</button>
          <button onClick={() => fileRef.current?.click()} className="min-h-touch rounded-xl border-2 border-ink/30 px-4 text-lg">JSON 가져오기</button>
          <input ref={fileRef} type="file" accept="application/json" hidden onChange={(e) => e.target.files?.[0] && importJson(e.target.files[0])} />
        </div>
        {msg && <p className="mt-2 text-lg">{msg}</p>}
      </div>
      <div className={`${box} space-y-3`}>
        <label className="block text-lg">제목 ({lang})<input className={field} value={card.text[lang].title} onChange={(e) => update((c) => { c.text[lang].title = e.target.value; })} /></label>
        <label className="block text-lg">인사말 ({lang})<textarea className={field} rows={3} value={card.text[lang].body} onChange={(e) => update((c) => { c.text[lang].body = e.target.value; })} /></label>
        <label className="block text-lg">글꼴
          <select className={field} value={card.layout.font} onChange={(e) => update((c) => { c.layout.font = e.target.value as FontKey; })}>
            {(Object.keys(FONTS) as FontKey[]).map((k) => <option key={k} value={k}>{FONTS[k].label}</option>)}
          </select>
        </label>
        <label className="block text-lg">제목 크기 {card.layout.titleSize}<input type="range" min={48} max={120} className="w-full" value={card.layout.titleSize} onChange={(e) => update((c) => { c.layout.titleSize = +e.target.value; })} /></label>
        <label className="block text-lg">본문 크기 {card.layout.bodySize}<input type="range" min={32} max={72} className="w-full" value={card.layout.bodySize} onChange={(e) => update((c) => { c.layout.bodySize = +e.target.value; })} /></label>
        <label className="block text-lg">글자 색<input type="color" className="h-12 w-full" value={card.layout.color} onChange={(e) => update((c) => { c.layout.color = e.target.value; })} /></label>
        <label className="block text-lg">위치
          <select className={field} value={card.layout.position} onChange={(e) => update((c) => { c.layout.position = e.target.value as TextPosition; })}>
            <option value="top">위</option><option value="center">가운데</option><option value="bottom">아래</option>
          </select>
        </label>
        <label className="block text-lg">배경 이미지 경로 (WebP, 정식 이미지)<input className={field} value={card.image ?? ''} placeholder="/cards/good-morning-001.webp" onChange={(e) => update((c) => { c.image = e.target.value || null; })} /></label>
        <label className="flex items-center gap-2 text-lg"><input type="checkbox" checked={!!card.featured} onChange={(e) => update((c) => { c.featured = e.target.checked; })} /> 대표(추천) 카드</label>
        <label className="flex items-center gap-2 text-lg"><input type="checkbox" checked={card.layout.panel} onChange={(e) => update((c) => { c.layout.panel = e.target.checked; })} /> 글자 배경 패널</label>
      </div>
    </div>
  );
}

function Members() {
  const [q, setQ] = useState('');
  const [rows, setRows] = useState<{ id: string; display_name: string | null; country: string | null; language: string; created_at: string; role: string; status: string }[]>([]);
  useEffect(() => {
    let query = supabase!.from('profiles').select('id, display_name, country, language, created_at, role, status').order('created_at', { ascending: false }).limit(100);
    if (q) query = query.ilike('display_name', `%${q}%`);
    query.then(({ data }) => setRows(data ?? []));
  }, [q]);
  async function setStatus(id: string, status: string) {
    await supabase!.from('profiles').update({ status }).eq('id', id);
    setRows((r) => r.map((x) => (x.id === id ? { ...x, status } : x)));
  }
  return (
    <div className={box}>
      <input className={field} placeholder="이름 검색" value={q} onChange={(e) => setQ(e.target.value)} />
      <table className="mt-3 w-full text-left text-base">
        <thead><tr><th>이름</th><th>국가</th><th>언어</th><th>가입일</th><th>권한</th><th>상태</th></tr></thead>
        <tbody>
          {rows.map((r) => (
            <tr key={r.id} className="border-t">
              <td>{r.display_name}</td><td>{r.country}</td><td>{r.language}</td><td>{r.created_at.slice(0, 10)}</td><td>{r.role}</td>
              <td><button className="underline" onClick={() => setStatus(r.id, r.status === 'suspended' ? 'active' : 'suspended')}>{r.status === 'suspended' ? '정지 해제' : '정지'}</button></td>
            </tr>
          ))}
        </tbody>
      </table>
    </div>
  );
}

function Plans() {
  const [rows, setRows] = useState<{ id: string; name_ko: string; price_monthly_krw: number; price_yearly_krw: number | null; max_recipients: number; monthly_send_limit: number; trial_days: number; is_public: boolean }[]>([]);
  const [msg, setMsg] = useState('');
  useEffect(() => { supabase!.from('plans').select('*').order('sort_order').then(({ data }) => setRows(data ?? [])); }, []);
  async function save(r: (typeof rows)[number]) {
    const { error } = await supabase!.from('plans').update({
      price_monthly_krw: r.price_monthly_krw, price_yearly_krw: r.price_yearly_krw, max_recipients: r.max_recipients, monthly_send_limit: r.monthly_send_limit, trial_days: r.trial_days,
    }).eq('id', r.id);
    setMsg(error ? error.message : `${r.name_ko} 저장됨`);
  }
  const set = (id: string, k: string, v: number) => setRows((rs) => rs.map((r) => (r.id === id ? { ...r, [k]: v } : r)));
  return (
    <div className="space-y-3">
      <p className="text-lg">⚠️ 가격은 초기 검토값입니다. 결제 연동 전에는 실제 결제가 발생하지 않습니다.</p>
      {msg && <p className="text-lg">{msg}</p>}
      {rows.map((r) => (
        <div key={r.id} className={`${box} grid gap-2 md:grid-cols-6`}>
          <strong className="text-lg md:col-span-6">{r.name_ko} ({r.id})</strong>
          {(['price_monthly_krw', 'price_yearly_krw', 'max_recipients', 'monthly_send_limit', 'trial_days'] as const).map((k) => (
            <label key={k} className="text-base">{k}<input type="number" className={field} value={r[k] ?? 0} onChange={(e) => set(r.id, k, +e.target.value)} /></label>
          ))}
          <button onClick={() => save(r)} className="min-h-touch self-end rounded-xl bg-sun px-4 text-lg font-bold text-white">저장</button>
        </div>
      ))}
    </div>
  );
}

function Delivery() {
  const [settings, setSettings] = useState<{ key: string; value: unknown }[]>([]);
  const [queue, setQueue] = useState<{ id: string; status: string; channel: string; scheduled_for: string; attempts: number; last_error: string | null }[]>([]);
  const load = () => {
    supabase!.from('system_settings').select('key, value').then(({ data }) => setSettings(data ?? []));
    supabase!.from('delivery_queue').select('id, status, channel, scheduled_for, attempts, last_error').order('scheduled_for', { ascending: false }).limit(50).then(({ data }) => setQueue(data ?? []));
  };
  useEffect(load, []);
  const paused = settings.find((s) => s.key === 'delivery_paused')?.value === true;
  async function togglePause() {
    await supabase!.from('system_settings').upsert({ key: 'delivery_paused', value: !paused });
    load();
  }
  return (
    <div className="space-y-4">
      <div className={box}>
        <p className="text-lg">전체 자동 발송 상태: <strong>{paused ? '⛔ 중지됨' : '✅ 운영'}</strong></p>
        <button onClick={togglePause} className={`mt-2 min-h-touch rounded-xl px-5 text-lg font-bold text-white ${paused ? 'bg-free' : 'bg-[#B3261E]'}`}>{paused ? '발송 재개' : '전체 발송 비상 중지'}</button>
      </div>
      <div className={box}>
        <h2 className="text-[22px] font-bold">최근 발송 대기열</h2>
        <table className="mt-2 w-full text-left text-base">
          <thead><tr><th>예정</th><th>채널</th><th>상태</th><th>시도</th><th>오류</th></tr></thead>
          <tbody>{queue.map((q) => <tr key={q.id} className="border-t"><td>{new Date(q.scheduled_for).toLocaleString('ko')}</td><td>{q.channel}</td><td>{q.status}</td><td>{q.attempts}</td><td>{q.last_error}</td></tr>)}</tbody>
        </table>
      </div>
    </div>
  );
}
