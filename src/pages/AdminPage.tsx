import { useEffect, useMemo, useRef, useState } from 'react';
import { Link } from 'react-router-dom';
import { ArrowLeft, BarChart3, ImageIcon, Send, Settings2, Users, Wallet, type LucideIcon } from 'lucide-react';
import { CARDS, loadCardText } from '../data/cards';
import { CATEGORIES } from '../data/categories';
import { useAuth } from '../lib/auth';
import { canvasToBlob, FONTS, renderCard } from '../lib/compose';
import { useHead } from '../lib/head';
import { downloadFile } from '../lib/share';
import { supabase } from '../lib/supabase';
import { LANGS, type FontKey, type GreetingCard, type Lang, type TextPosition } from '../lib/types';

/**
 * /admin — protected. The UI checks profile.role for convenience, but every admin read/write
 * is enforced server-side by RLS policies using public.is_admin() (see migrations).
 * In local development without Supabase, only the content tool (no server data) is available.
 */
type Tab = 'dashboard' | 'cards' | 'members' | 'delivery' | 'settings' | 'finance';
const ADMIN_ICONS: Record<Tab, LucideIcon> = { dashboard: BarChart3, cards: ImageIcon, members: Users, delivery: Send, settings: Settings2, finance: Wallet };
const box = 'rounded-3xl bg-white p-5 shadow-card';
const field = 'mt-1 w-full rounded-xl border-2 border-sun-light bg-white px-3 py-2 text-lg';

export function AdminPage() {
  const { ready, userId, isAdmin } = useAuth();
  const [tab, setTab] = useState<Tab>('dashboard');
  useHead({ title: 'Admin', noindex: true });
  const devLocal = import.meta.env.DEV && !supabase;
  // Admin edits and composes every language: load all card text first.
  const [textReady, setTextReady] = useState(false);
  useEffect(() => { void Promise.all(LANGS.map(loadCardText)).then(() => setTextReady(true)); }, []);

  if (!ready || !textReady) return <p className="p-8 text-lg">Loading…</p>;
  if (!devLocal && (!supabase || !userId || !isAdmin)) {
    return (
      <div className="mx-auto max-w-lg space-y-4 p-8 text-center">
        <h1 className="text-[28px] font-bold">HelloCard365 Admin</h1>
        {supabase && userId ? (
          <>
            <p className="text-lg">로그인은 되었지만 이 계정에는 관리자 권한이 없습니다. (This account is not an admin)</p>
            <p className="text-lg">Supabase SQL Editor에서 이 계정의 profiles.role 을 'admin'으로 바꾼 뒤 로그아웃했다가 다시 로그인하세요.</p>
            <Link to="/ko/my/" className="inline-flex min-h-touch items-center rounded-xl bg-free px-6 text-lg font-bold text-white">내 정보로 가기</Link>
          </>
        ) : (
          <>
            <p className="text-lg">관리자 계정으로 로그인해야 합니다. (Admin login required)</p>
            {!supabase && <p className="text-lg">Supabase가 연결되지 않았습니다.</p>}
            <Link to="/ko/login/" className="inline-flex min-h-touch items-center rounded-xl bg-free px-6 text-lg font-bold text-white">로그인</Link>
          </>
        )}
      </div>
    );
  }
  const tabs: [Tab, string][] = devLocal
    ? [['cards', '인사카드 관리']]
    : [['dashboard', '대시보드'], ['cards', '인사카드 관리'], ['members', '회원 관리'], ['delivery', '자동 발송'], ['settings', '운영 설정'], ['finance', '광고·수익']];

  return (
    <div className="mx-auto max-w-6xl space-y-5 p-4">
      <header className="flex flex-wrap items-center justify-between gap-2">
        <h1 className="text-[28px] font-extrabold">HelloCard365 Admin</h1>
        <Link to="/ko/" className="inline-flex min-h-touch items-center gap-2 text-lg underline"><ArrowLeft size={20} aria-hidden="true" />홈페이지</Link>
      </header>
      {devLocal && <p className="rounded-2xl border-2 border-sun bg-white p-3 text-lg">개발 모드(서버 미연결): 콘텐츠 편집 도구만 사용할 수 있습니다. 변경 사항은 JSON으로 내보내 저장소에 반영하세요.</p>}
      <nav className="flex flex-wrap gap-2">
        {tabs.map(([k, l]) => (
          <button key={k} onClick={() => setTab(k)} className={`flex min-h-touch items-center gap-2 rounded-full border-2 px-4 text-lg font-semibold ${(devLocal ? 'cards' : tab) === k ? 'border-sun-dark bg-sun-dark text-white' : 'border-sun-light bg-white'}`}>{(() => { const I = ADMIN_ICONS[k]; return <I size={20} aria-hidden="true" />; })()}{l}</button>
        ))}
      </nav>
      {(devLocal || tab === 'cards') && <CardTool />}
      {!devLocal && tab === 'dashboard' && <Dashboard />}
      {!devLocal && tab === 'members' && <Members />}
      {!devLocal && tab === 'settings' && <Settings />}
      {!devLocal && tab === 'finance' && <Finance />}
      {!devLocal && tab === 'delivery' && <Delivery />}
    </div>
  );
}

function Dashboard() {
  const [stats, setStats] = useState<Record<string, unknown> | null>(null);
  const [popular, setPopular] = useState<{ card_id: string; shares: number; downloads: number; views: number }[]>([]);
  const [err, setErr] = useState('');
  useEffect(() => {
    supabase!.rpc('admin_dashboard_stats').then(({ data, error }) => (error ? setErr(error.message) : setStats(data)));
    supabase!.from('popular_cards').select('card_id, shares, downloads, views').limit(10).then(({ data }) => setPopular(data ?? []));
  }, []);
  const labels: Record<string, string> = {
    total_members: '전체 가입 회원', new_members_today: '오늘 신규 회원', auto_receive_members: '자동 수신 신청 회원', auto_send_members: '자동 발송 신청 회원',
    active_schedules: '발송 중 예약', waiting_schedules: '대기 중 예약', deliveries_today: '오늘 발송', deliveries_success_today: '오늘 성공',
    deliveries_failed_today: '오늘 실패', deliveries_month: '이번 달 발송', shares_7d: '7일 공유 클릭', downloads_7d: '7일 다운로드',
    delivery_cost_month_krw: '이번 달 발송 비용(원, 추정)', ad_revenue_month: '이번 달 광고 수익(원, 입력값)', costs_month: '이번 달 운영비(원, 입력값)',
  };
  const n = (k: string) => Number(stats?.[k] ?? 0);
  return (
    <div className="space-y-4">
      {err && <p className="text-lg text-[#B3261E]">{err}</p>}
      <div className="grid grid-cols-2 gap-3 md:grid-cols-4">
        {stats && Object.entries(labels).map(([k, l]) => (
          <div key={k} className={box}><p className="text-base">{l}</p><p className="text-[28px] font-extrabold">{n(k).toLocaleString('ko')}</p></div>
        ))}
        {stats && <div className={box}><p className="text-base">이번 달 운영 손익(입력값 기준)</p><p className="text-[28px] font-extrabold">{(n('ad_revenue_month') - n('costs_month')).toLocaleString('ko')}</p></div>}
      </div>
      {stats && (
        <div className="grid gap-3 md:grid-cols-2">
          <div className={box}><h2 className="text-[20px] font-bold">국가별 회원</h2><pre className="whitespace-pre-wrap text-base">{JSON.stringify(stats.members_by_country, null, 1)}</pre></div>
          <div className={box}><h2 className="text-[20px] font-bold">채널별 발송(이번 달)</h2><pre className="whitespace-pre-wrap text-base">{JSON.stringify(stats.deliveries_by_channel_month, null, 1)}</pre></div>
        </div>
      )}
      <div className={box}>
        <h2 className="text-[20px] font-bold">인기 인사카드 (최근 7일, 공유·다운로드 버튼 클릭 기준)</h2>
        <ol className="mt-2 list-decimal pl-6 text-lg">{popular.map((p) => <li key={p.card_id}>{p.card_id} — 공유 {p.shares} · 다운로드 {p.downloads} · 조회 {p.views}</li>)}</ol>
      </div>
      <p className="text-lg">방문자 수·비회원/회원 방문·국가·언어·재방문율·SNS/검색 유입 경로는 Google Analytics 4 보고서에서 확인합니다(개인정보 미수집). 광고 수익은 AdSense 보고서 금액을 "광고·수익" 탭에 입력해야 표시되며, 예상 수익은 표시하지 않습니다.</p>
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
    for (const c of cards) for (const l of LANGS) {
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
          {LANGS.map((l) => <button key={l} onClick={() => setLang(l)} className={`min-h-touch rounded-lg px-4 text-lg ${lang === l ? 'bg-sun-dark text-white' : 'bg-cream'}`}>{l}</button>)}
        </div>
        <canvas ref={ref} className="w-full rounded-xl" />
        <p className="mt-2 text-base">라이선스: {card.license.status}{card.license.source ? ` · ${card.license.source}` : ''}</p>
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

type Json = Record<string, unknown>;
function useSetting<T>(key: string, fallback: T) {
  const [value, setValue] = useState<T>(fallback);
  useEffect(() => { supabase!.from('system_settings').select('value').eq('key', key).maybeSingle().then(({ data }) => data && setValue(data.value as T)); }, [key]);
  const save = async (v: T) => {
    const { error } = await supabase!.from('system_settings').upsert({ key, value: v as never, updated_at: new Date().toISOString() });
    if (!error) setValue(v);
    return error?.message;
  };
  return [value, setValue, save] as const;
}

const FEATURE_LABELS: Record<string, string> = {
  free_cards: '무료 인사카드 서비스', signup: '무료 회원가입', auto_receive: '무료 자동 수신 (연동·테스트 완료 후)', auto_send: '무료 자동 발송 (연동·테스트 완료 후)',
  accept_new_auto: '신규 자동 발송 신청 받기 (끄면 새 신청은 대기)', ads: '광고 표시 (AdSense 승인 후)', paid_subscriptions: '유료 구독 (추후 별도 승인)', payments: '실제 결제 (추후 별도 승인)',
};
const LIMIT_LABELS: Record<string, string> = {
  self_daily: '본인 자동 수신 (활성 예약 수)', max_recipients: '받는 사람 최대 인원', per_recipient_daily: '수신자별 하루 발송 횟수', max_special_dates: '기념일 최대 건수',
  global_daily_sends: '전체 일일 발송 한도', global_monthly_sends: '전체 월간 발송 한도', daily_cost_cap_krw: '일일 최대 발송 비용(원)', monthly_cost_cap_krw: '월간 최대 발송 비용(원)',
};

function Settings() {
  const [features, setFeatures, saveFeatures] = useSetting<Json>('features', {});
  const [limits, setLimits, saveLimits] = useSetting<Json>('free_limits', {});
  const [wm, setWm, saveWm] = useSetting<Json>('card_watermark', { show: true, text: 'HelloCard365', size: 30 });
  const [ads, setAds, saveAds] = useSetting<{ slots: Record<string, boolean> }>('ads', { slots: {} });
  const [channels, setChannels, saveChannels] = useSetting<string[]>('public_channels', ['email']);
  const [msg, setMsg] = useState('');
  const done = (e?: string) => setMsg(e ? `저장 실패: ${e}` : '저장되었습니다 (관리자 기록에 남습니다)');
  const LOCKED = ['paid_subscriptions', 'payments'];
  const ALL_CH = ['email', 'telegram', 'push', 'kakao', 'whatsapp', 'messenger', 'sms'];
  const SERVER_READY = ['email', 'telegram', 'push']; // channels with server code; others need official API approval + development

  return (
    <div className="space-y-4">
      {msg && <p className="rounded-xl bg-white p-3 text-lg">{msg}</p>}
      <section className={box}>
        <h2 className="text-[22px] font-bold">기능 스위치 (서버에서도 적용)</h2>
        {Object.keys(FEATURE_LABELS).map((k) => (
          <label key={k} className="flex min-h-touch items-center gap-3 text-lg">
            <input type="checkbox" className="h-6 w-6" disabled={LOCKED.includes(k)} checked={features[k] === true} onChange={(e) => setFeatures({ ...features, [k]: e.target.checked })} />
            {FEATURE_LABELS[k]} {LOCKED.includes(k) && <span className="text-base text-ink/70">— 대표자 별도 승인·개발 전까지 잠김</span>}
          </label>
        ))}
        <button className="mt-2 min-h-touch rounded-xl bg-sun-dark px-5 text-lg font-bold text-white" onClick={async () => done(await saveFeatures({ ...features, paid_subscriptions: false, payments: false }))}>저장</button>
      </section>
      <section className={box}>
        <h2 className="text-[22px] font-bold">무료 자동 발송 이용 한도</h2>
        <div className="grid gap-2 md:grid-cols-2">
          {Object.keys(LIMIT_LABELS).map((k) => (
            <label key={k} className="text-lg">{LIMIT_LABELS[k]}<input type="number" min={0} className={field} value={Number(limits[k] ?? 0)} onChange={(e) => setLimits({ ...limits, [k]: +e.target.value })} /></label>
          ))}
        </div>
        <p className="mt-2 text-base">채널별 일일 한도: {JSON.stringify(limits.channel_daily ?? {})}</p>
        <p className="text-base">이미 등록된 회원의 이용 조건을 줄이는 경우 회원에게 사전 안내하세요.</p>
        <button className="mt-2 min-h-touch rounded-xl bg-sun-dark px-5 text-lg font-bold text-white" onClick={async () => done(await saveLimits(limits))}>저장</button>
      </section>
      <section className={box}>
        <h2 className="text-[22px] font-bold">자동 발송 채널 공개</h2>
        <p className="text-base">공식 API 연결·승인·테스트가 끝난 채널만 켜세요. 꺼진 채널은 회원 화면에 "준비 중"으로 표시되고 서버도 거부합니다.</p>
        {ALL_CH.map((c) => (
          <label key={c} className="flex min-h-touch items-center gap-3 text-lg">
            <input type="checkbox" className="h-6 w-6" disabled={!SERVER_READY.includes(c)} checked={channels.includes(c)}
              onChange={(e) => setChannels(e.target.checked ? [...channels, c] : channels.filter((x) => x !== c))} />
            {c} {!SERVER_READY.includes(c) && <span className="text-base text-ink/70">— 2차 개발 (공식 승인 필요)</span>}
          </label>
        ))}
        <button className="mt-2 min-h-touch rounded-xl bg-sun-dark px-5 text-lg font-bold text-white" onClick={async () => {
          done(await saveChannels(channels));
          await supabase!.from('system_settings').upsert({ key: 'enabled_channels', value: channels as never });
        }}>저장</button>
      </section>
      <section className={box}>
        <h2 className="text-[22px] font-bold">광고 위치</h2>
        {['home_mid', 'category_below', 'list_mid', 'card_bottom', 'footer', 'desktop_side'].map((k) => (
          <label key={k} className="flex min-h-touch items-center gap-3 text-lg">
            <input type="checkbox" className="h-6 w-6" checked={ads.slots?.[k] !== false} onChange={(e) => setAds({ slots: { ...ads.slots, [k]: e.target.checked } })} />{k}
          </label>
        ))}
        <p className="text-base">광고는 "기능 스위치 → 광고 표시"와 Netlify의 AdSense 게시자 ID·광고 단위 ID가 모두 있어야 나타납니다.</p>
        <button className="mt-2 min-h-touch rounded-xl bg-sun-dark px-5 text-lg font-bold text-white" onClick={async () => done(await saveAds(ads))}>저장</button>
      </section>
      <section className={box}>
        <h2 className="text-[22px] font-bold">공유 카드 브랜드 표시</h2>
        <label className="flex min-h-touch items-center gap-3 text-lg"><input type="checkbox" className="h-6 w-6" checked={wm.show === true} onChange={(e) => setWm({ ...wm, show: e.target.checked })} />표시</label>
        <label className="text-lg">문구<input className={field} value={String(wm.text ?? '')} maxLength={40} onChange={(e) => setWm({ ...wm, text: e.target.value })} /></label>
        <label className="text-lg">크기 {String(wm.size)}<input type="range" min={18} max={48} className="w-full" value={Number(wm.size ?? 30)} onChange={(e) => setWm({ ...wm, size: +e.target.value })} /></label>
        <button className="mt-2 min-h-touch rounded-xl bg-sun-dark px-5 text-lg font-bold text-white" onClick={async () => done(await saveWm(wm))}>저장</button>
      </section>
    </div>
  );
}

function Finance() {
  const [rows, setRows] = useState<{ id: string; day: string; kind: string; amount: number; currency: string; source: string; note: string | null }[]>([]);
  const [v, setV] = useState({ day: new Date().toISOString().slice(0, 10), kind: 'ad_revenue', amount: '', source: 'adsense_report', note: '' });
  const [msg, setMsg] = useState('');
  const load = () => void supabase!.from('finance_entries').select('*').order('day', { ascending: false }).limit(200).then(({ data }) => setRows(data ?? []));
  useEffect(load, []);
  const month = new Date().toISOString().slice(0, 7);
  const sum = (k: (r: (typeof rows)[number]) => boolean) => rows.filter((r) => r.day.startsWith(month) && r.currency === 'KRW' && k(r)).reduce((a, r) => a + Number(r.amount), 0);
  const revenue = sum((r) => r.kind === 'ad_revenue'), cost = sum((r) => r.kind !== 'ad_revenue');
  const LABEL: Record<string, string> = { ad_revenue: '광고 수익', server_cost: '서버 비용', delivery_cost: '자동 발송 비용', other_cost: '기타 운영비' };
  async function add() {
    if (!(Number(v.amount) >= 0) || v.amount === '') return;
    const { error } = await supabase!.from('finance_entries').insert({ day: v.day, kind: v.kind, amount: Number(v.amount), source: v.source, note: v.note || null });
    setMsg(error ? error.message : '저장되었습니다');
    load();
  }
  return (
    <div className="space-y-4">
      <div className="grid grid-cols-3 gap-3">
        <div className={box}><p className="text-base">{month} 광고 수익</p><p className="text-[26px] font-extrabold">{revenue.toLocaleString('ko')}원</p></div>
        <div className={box}><p className="text-base">{month} 운영비</p><p className="text-[26px] font-extrabold">{cost.toLocaleString('ko')}원</p></div>
        <div className={box}><p className="text-base">{month} 손익</p><p className="text-[26px] font-extrabold">{(revenue - cost).toLocaleString('ko')}원</p></div>
      </div>
      <p className="text-lg">실제 확인된 금액만 입력합니다 (AdSense 보고서·서비스 청구서). 예상 금액은 입력하지 마세요.</p>
      <div className={`${box} grid gap-2 md:grid-cols-6`}>
        <input type="date" className={field} value={v.day} onChange={(e) => setV({ ...v, day: e.target.value })} />
        <select className={field} value={v.kind} onChange={(e) => setV({ ...v, kind: e.target.value })}>{Object.entries(LABEL).map(([k, l]) => <option key={k} value={k}>{l}</option>)}</select>
        <input type="number" min={0} placeholder="금액(원)" className={field} value={v.amount} onChange={(e) => setV({ ...v, amount: e.target.value })} />
        <select className={field} value={v.source} onChange={(e) => setV({ ...v, source: e.target.value })}>
          <option value="adsense_report">AdSense 보고서</option><option value="provider_invoice">청구서</option><option value="manual">기타 확인 자료</option>
        </select>
        <input className={field} placeholder="메모" value={v.note} onChange={(e) => setV({ ...v, note: e.target.value })} />
        <button onClick={add} className="min-h-touch rounded-xl bg-sun-dark px-4 text-lg font-bold text-white">추가</button>
      </div>
      {msg && <p className="text-lg">{msg}</p>}
      <table className="w-full text-left text-base">
        <thead><tr><th>날짜</th><th>구분</th><th>금액</th><th>근거</th><th>메모</th></tr></thead>
        <tbody>{rows.map((r) => <tr key={r.id} className="border-t"><td>{r.day}</td><td>{LABEL[r.kind]}</td><td>{Number(r.amount).toLocaleString('ko')} {r.currency}</td><td>{r.source}</td><td>{r.note}</td></tr>)}</tbody>
      </table>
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
        <p className="text-lg">대기 중 예약(서비스 준비 중·신규 신청 제한 시 저장된 신청)을 발송 대상으로 전환합니다. 먼저 "운영 설정"에서 자동 수신/발송 스위치를 켜세요.</p>
        <button onClick={async () => { const { data, error } = await supabase!.rpc('activate_waiting_schedules'); alert(error ? error.message : `${data}건 활성화`); load(); }}
          className="mt-2 min-h-touch rounded-xl bg-send px-5 text-lg font-bold text-white">대기 중 예약 모두 활성화</button>
      </div>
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
