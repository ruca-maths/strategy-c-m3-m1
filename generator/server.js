// Strategy C モニター: ワークスペースを読むだけのローカルサーバ（依存パッケージなし）
// 使い方: node server.js [ワークスペース] [ポート] [--lan] [--new-key]
//   既定: C:\strategy-c\m3-m1, 8787  →  http://127.0.0.1:8787/（このパソコンからだけ開ける）
//   --lan: 同じネットワークのスマホなどからも開けるようにする。アクセスキーを知っている端末だけが見られる
//   --public: Tailscale Funnel 経由でインターネットから開けるようにする（アクセスキー必須。Funnel は別途 `tailscale funnel --bg <ポート>` で有効化）
//   --export=<フォルダ>: サーバを起動せず、静的ページ（state.json と閲覧用ファイル）を書き出して終わる
//   --new-key: アクセスキーを作り直す（前のキーで開いていた端末は見られなくなる）
'use strict';
const http = require('http');
const { execFile } = require('child_process');
const zlib = require('zlib');
const fs = require('fs');
const path = require('path');
const os = require('os');
const crypto = require('crypto');

const ARGS = process.argv.slice(2), POS = ARGS.filter(a => !a.startsWith('--'));
const LAN = ARGS.includes('--lan');
const FUNNEL = ARGS.includes('--public');
const WS = path.resolve(POS[0] || 'C:\\strategy-c\\m3-m1');
const PORT = Number(POS[1] || process.env.PORT || 8787);
const HOST = LAN ? '0.0.0.0' : '127.0.0.1';
const PUBLIC = path.join(__dirname, 'public');

if (!fs.existsSync(WS)) { console.error('ワークスペースが見つかりません: ' + WS); process.exit(1); }

// ---------- 読み取りヘルパ ----------
const rel = (...p) => path.join(WS, ...p);
const readText = (p) => { try { return fs.readFileSync(p, 'utf8').replace(/^\uFEFF/, ''); } catch { return null; } };
const readJson = (p) => { const t = readText(p); if (t == null) return null; try { return JSON.parse(t); } catch { return { _parseError: true }; } };
const readJsonl = (p) => {
  const t = readText(p); if (!t) return [];
  return t.split(/\r?\n/).filter(l => l.trim()).map(l => { try { return JSON.parse(l); } catch { return { _parseError: true, raw: l.slice(0, 200) }; } });
};
const ls = (p) => { try { return fs.readdirSync(p, { withFileTypes: true }); } catch { return []; } };
const mtime = (p) => { try { return fs.statSync(p).mtimeMs; } catch { return 0; } };
const short = (s, n) => (typeof s === 'string' && s.length > n ? s.slice(0, n) + '…' : s);

// ---------- アクセスキー（--lan のとき、このパソコン以外からの閲覧に必要） ----------
const KEY_FILE = path.join(process.env.LOCALAPPDATA || os.homedir(), 'strategy-c-monitor', 'access-key.txt');
function loadKey() {
  if (!ARGS.includes('--new-key')) { const k = (readText(KEY_FILE) || '').trim(); if (/^[A-Za-z0-9_-]{20,}$/.test(k)) return k; }
  const k = crypto.randomBytes(18).toString('base64url');
  fs.mkdirSync(path.dirname(KEY_FILE), { recursive: true });
  fs.writeFileSync(KEY_FILE, k);
  return k;
}
const KEY = (LAN || FUNNEL) ? loadKey() : null;
const LOOP_ADDR = new Set(['127.0.0.1', '::1', '::ffff:127.0.0.1']);
const LOOP_HOST = /^(127\.0\.0\.1|localhost|\[::1\])(:\d+)?$/i;
// 中継（Tailscale Funnel など）を通ってきた印。これがあれば接続元が 127.0.0.1 でも外からの閲覧として扱う
const PROXIED = ['x-forwarded-for', 'x-forwarded-host', 'x-forwarded-proto', 'forwarded', 'tailscale-funnel-request'];
// このパソコンのブラウザから 127.0.0.1 / localhost で開いたときだけキーなしで通す（他サイト経由の読み取りも防ぐ）
const isLocal = (req) => LOOP_ADDR.has(req.socket.remoteAddress) && LOOP_HOST.test(req.headers.host || '') && !PROXIED.some(h => h in req.headers);
const isHttps = (req) => req.headers['x-forwarded-proto'] === 'https' || 'tailscale-funnel-request' in req.headers;
// Funnel の公開 URL（tailscale status から取得し 1 分キャッシュ）
const TS_EXE = ['C:\\Program Files\\Tailscale\\tailscale.exe'].find(p => fs.existsSync(p)) || 'tailscale';
let funnelCache = { t: 0, v: null };
function funnelHost() {
  if (!FUNNEL) return Promise.resolve(null);
  if (Date.now() - funnelCache.t < 60000) return Promise.resolve(funnelCache.v);
  return new Promise(resolve => execFile(TS_EXE, ['status', '--json'], { timeout: 5000, windowsHide: true }, (err, out) => {
    let v = null;
    try { const d = JSON.parse(out).Self.DNSName; if (d) v = d.replace(/\.$/, ''); } catch { }
    funnelCache = { t: Date.now(), v }; resolve(v);
  }));
}
const keyOk = (k) => { if (!KEY || typeof k !== 'string') return false; const a = Buffer.from(k), b = Buffer.from(KEY); return a.length === b.length && crypto.timingSafeEqual(a, b); };
const cookieKey = (req) => { const m = /(?:^|;\s*)sc_key=([^;]*)/.exec(req.headers.cookie || ''); try { return m ? decodeURIComponent(m[1]) : null; } catch { return null; } };
const DENY_HTML = '<!DOCTYPE html><html lang="ja"><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1"><title>Strategy C モニター</title>'
  + '<body style="font:15px/1.7 system-ui,sans-serif;max-width:32em;margin:15vh auto;padding:0 20px;color:#333"><h1 style="font-size:18px">アクセスキーが必要です</h1>'
  + '<p>アクセスキー付きの URL から開いてください。URL はモニターを起動したときにコンソールに表示されます。</p></body></html>';
function lanUrls() {
  const out = [];
  for (const [name, list] of Object.entries(os.networkInterfaces())) {
    if (/vEthernet|VirtualBox|VMware|Loopback|Hyper-V/i.test(name)) continue;
    for (const a of list || []) {
      if (a.internal || a.family !== 'IPv4' || a.address.startsWith('169.254.')) continue;
      const ts = /^100\.(6[4-9]|[7-9]\d|1[01]\d|12[0-7])\./.test(a.address); // Tailscale の範囲
      out.push({ name: ts ? 'Tailscale（外出先から）' : name, address: a.address, url: `http://${a.address}:${PORT}/?key=${KEY}` });
    }
  }
  return out.sort((a, b) => /Wi-?Fi/i.test(b.name) - /Wi-?Fi/i.test(a.name));
}

const ROLE = {
  '01': '受付', '02': '主張形式化', '03': '逆翻訳', '04': '忠実性判定', '05': '文献',
  '10': '司令塔', '11': '要約役', '12': '証明者', '13': '検証者', '14': '相互検証',
  '15': '監査', '16': 'プロセス改善', '20': '補題形式化', '21': 'Lean 証明',
  '22': '形式トリアージ', '30': '比較', '31': '執筆', '32': '最終監査',
};

function parseState() {
  const raw = readText(rel('record', 'STATE.md')) || '';
  const fields = {};
  for (const line of raw.split(/\r?\n/)) {
    const m = line.match(/^\s*-\s*([^:：]+)[:：]\s*(.*)$/);
    if (m) fields[m[1].trim()] = m[2].trim();
  }
  return { raw, fields, mtime: mtime(rel('record', 'STATE.md')) };
}

function parseCalls() {
  const dir = rel('record', 'calls');
  const out = [];
  for (const d of ls(dir)) {
    if (!d.isFile()) continue;
    const m = d.name.match(/^(\d+)-(\d{2})-(.+)\.(md|json)$/);
    if (!m) continue;
    const rest = m[3];
    const t = rest.match(/-((?:R\d+|FT-|cand|Q-?\d|main|C-R).*)$/);
    out.push({
      n: Number(m[1]), code: m[2], role: ROLE[m[2]] || m[2],
      slug: t ? rest.slice(0, t.index) : rest, target: t ? t[1] : '',
      file: 'record/calls/' + d.name, mtime: mtime(path.join(dir, d.name)),
    });
  }
  out.sort((a, b) => a.n - b.n);
  return out;
}

function parseRounds() {
  const rounds = [];
  for (const d of ls(rel('rounds'))) {
    if (!d.isDirectory() || !/^R\d+$/.test(d.name)) continue;
    const R = d.name, base = rel('rounds', R);
    const plan = readJson(path.join(base, 'plan.json'));
    const verdicts = {}, cand = {};
    for (const v of ls(path.join(base, 'verdicts'))) {
      if (!v.name.endsWith('.json')) continue;
      const j = readJson(path.join(base, 'verdicts', v.name)) || {};
      const key = v.name.replace(/\.json$/, '');
      if (/^P\d+$/.test(key)) {
        verdicts[key] = { verdict: j.verdict, confidence: j.confidence, issues: Array.isArray(j.issues) ? j.issues.length : 0, file: `rounds/${R}/verdicts/${v.name}` };
      } else if (key !== 'cross') {
        const k = j.verdict || '不明'; cand[k] = (cand[k] || 0) + 1;
      }
    }
    const files = [];
    for (const f of ['plan.json', 'cross.json', 'audit.json', 'advisor.json', 'verdicts/cross.json']) if (fs.existsSync(path.join(base, f))) files.push(`rounds/${R}/${f}`);
    const drafts = ls(path.join(base, 'drafts')).filter(x => /^P\d+\.md$/.test(x.name)).map(x => x.name.replace('.md', ''));
    const briefings = ls(path.join(base, 'briefings')).filter(x => /^P\d+\.md$/.test(x.name)).map(x => x.name.replace('.md', ''));
    const audit = readJson(path.join(base, 'audit.json'));
    rounds.push({
      id: R,
      critical: plan && plan.critical_path ? [...new Set(JSON.stringify(plan.critical_path).match(/L-\d{4}/g) || [])] : [],
      situation: plan && plan.situation,
      termination: plan && plan.termination,
      slots: plan && Array.isArray(plan.slots) ? plan.slots.map(s => ({ slot: s.slot, type: s.type, target: s.target })) : [],
      verdicts, candidates: cand, files, drafts, briefings,
      auditCandidates: audit && Array.isArray(audit.lemma_candidates) ? audit.lemma_candidates.length : null,
      auditDeadEnds: audit && Array.isArray(audit.dead_ends) ? audit.dead_ends.length : null,
      mtime: mtime(base),
    });
  }
  rounds.sort((a, b) => a.id.localeCompare(b.id, undefined, { numeric: true }));
  return rounds;
}

// ---------- マップ（定義・補題の関係グラフ） ----------
// 定義は SPEC.md 第2節の項目に対応する。re は主張文中の言及を見つける正規表現。
const DEFS = [
  { id: 'D:T1', label: 'T₁ 空間', item: 1, re: /T_\{?1\}?(?![0-9])|T₁/, uses: [] },
  { id: 'D:REG', label: '正則空間', item: 1, re: /正則/, uses: [] },
  { id: 'D:T3', label: 'T₃ 空間', item: 1, re: /T_\{?3\}?(?![0-9])|T₃/, uses: ['D:T1', 'D:REG'] },
  { id: 'D:CP', label: '閉包保存族', item: 2, re: /閉包保存|CP/, uses: [] },
  { id: 'D:SCP', label: 'σ-閉包保存族', item: 3, re: /(\\sigma|σ)\$?\s*-?\s*(閉包保存|CP)/, uses: ['D:CP'] },
  { id: 'D:BASE', label: '開基', item: 4, re: /開基/, uses: [] },
  { id: 'D:M1', label: 'M₁ 空間', item: 4, re: /M_\{?1\}?(?![0-9])|IsM1|M₁/, uses: ['D:T3', 'D:SCP', 'D:BASE'] },
  { id: 'D:QB', label: '準基', item: 5, re: /準基/, uses: [] },
  { id: 'D:M2', label: 'M₂ 空間', item: 5, re: /M_\{?2\}?(?![0-9])|IsM2|M₂/, uses: ['D:T3', 'D:SCP', 'D:QB'] },
  { id: 'D:M3', label: 'M₃ 空間', item: 6, re: /M_\{?3\}?(?![0-9])|IsM3|M₃|層状|stratifiable/, uses: ['D:T1'] },
];
// SPEC にはないが補題によく出てくる概念と、用語集だけに出す基本用語（定義文は glossary.js）
const { CONCEPTS, TERMS } = require('./glossary');

function parseSpecItems() {
  const spec = readText(rel('problem', 'SPEC.md')) || '';
  const sec = spec.split(/^## /m).find(s => /^2\.\s/.test(s)) || '';
  const items = {}; let cur = null;
  for (const line of sec.split(/\r?\n/)) {
    const m = line.match(/^(\d+)\.\s+(.*)$/);
    if (m) { cur = Number(m[1]); items[cur] = [m[2]]; continue; }
    if (cur != null) items[cur].push(line.replace(/^ {3}/, ''));
  }
  for (const k of Object.keys(items)) items[k] = items[k].join('\n').trim();
  return items;
}

function buildGraph(ledger, deadEnds, rounds, calls) {
  const nodes = [], edges = [], ids = new Set();
  const add = (n) => { nodes.push(n); ids.add(n.id); };
  const wanted = [];
  const link = (from, to, type) => wanted.push({ from, to, type });
  const ri = (r) => { const m = /R(\d+)/.exec(r || ''); return m ? Number(m[1]) : 99; };
  const spec = parseSpecItems();

  add({ id: 'P', kind: 'problem', label: '主問題  M₃ ⇒ M₁ ?', round: 'R00', ri: 0 });
  for (const d of DEFS) { add({ id: d.id, kind: 'def', label: d.label, round: 'R00', ri: 0, spec: spec[d.item] || '' }); for (const u of d.uses) link(u, d.id, 'def'); }
  link('D:M3', 'P', 'def'); link('D:M1', 'P', 'def');

  const texts = [
    ...ledger.map(l => ({ id: l.id, round: l.round, text: [l.statement, ...(l.hypotheses || [])].join('\n'), refText: [l.statement, l.notes || '', ...(l.hypotheses || [])].join('\n'), deps: l.depends_on || [] })),
    ...deadEnds.map(d => ({ id: d.id, round: d.round, text: [d.statement, d.counterexample].join('\n'), refText: [d.statement, d.counterexample, d.how_verified || ''].join('\n'), deps: [] })),
  ];
  for (const c of CONCEPTS) {
    const hits = texts.filter(t => c.re.test(t.text));
    if (!hits.length) continue;
    const first = hits.reduce((a, t) => Math.min(a, ri(t.round)), 99);
    add({ id: c.id, kind: 'concept', label: c.label, round: 'R' + String(first).padStart(2, '0'), ri: first, mentions: hits.length, def: c.def, src: c.src, ref: c.ref });
    for (const u of c.uses) link(u, c.id, 'def');
  }
  for (const l of ledger) add({ id: l.id, kind: 'lemma', label: l.id, round: l.round, ri: ri(l.round), verified: /形式検証済み|検証済み/.test(l.formal_status || '') || l.status === '形式検証済み', deferred: /保留/.test(l.formal_status || '') });
  for (const d of deadEnds) add({ id: d.id, kind: 'dead', label: d.id, round: d.round, ri: ri(d.round) });

  for (const t of texts) {
    for (const dep of t.deps) link(dep, t.id, 'dep');
    const refs = new Set((t.refText.match(/[LX]-\d{4}/g) || []).filter(r => r !== t.id && !t.deps.includes(r)));
    for (const r of refs) link(r, t.id, 'ref');
    for (const d of DEFS) if (d.re.test(t.text)) link(d.id, t.id, 'uses');
    for (const c of CONCEPTS) if (ids.has(c.id) && c.re.test(t.text)) link(c.id, t.id, 'uses');
  }
  const withCrit = [...rounds].reverse().find(r => r.critical && r.critical.length);
  for (const id of (withCrit ? withCrit.critical : [])) link(id, 'P', 'goal');

  const seen = new Set();
  for (const e of wanted) {
    const k = e.from + '>' + e.to;
    if (e.from === e.to || !ids.has(e.from) || !ids.has(e.to) || seen.has(k)) continue;
    seen.add(k); edges.push(e);
  }
  // 用語集だけの基本用語：出てくる補題・行き止まりを数える（出てこないものは載せない）
  const terms = [];
  for (const t of TERMS) {
    const hits = texts.filter(x => t.re.test(x.text)).map(x => x.id);
    if (hits.length) terms.push({ id: t.id, label: t.label, def: t.def, ref: t.ref, mentions: hits.length, hits });
  }
  const last = calls.length ? calls[calls.length - 1] : null;
  let active = null;
  if (last) {
    const m = /L-?(\d{4})/.exec(last.target || '');
    active = { id: m ? 'L-' + m[1] : null, n: last.n, role: last.role, target: last.target, mtime: last.mtime };
  }
  return { nodes, edges, active, terms };
}

function firstHeading(p) {
  const t = readText(p) || '';
  const m = t.match(/^#{1,3}\s+(.+)$/m) || t.match(/^(.+)$/m);
  return m ? m[1].trim() : '';
}

function buildState() {
  const ledger = readJsonl(rel('ledger', 'ledger.jsonl')).map(x => ({
    id: x.id, statement: x.statement, status: x.status, formal_status: x.formal_status,
    round: x.round, difficulty: x.difficulty, confidence: x.confidence, source: x.source,
    depends_on: x.depends_on || [], unverified_premises: x.unverified_premises || [],
    hypotheses: x.hypotheses || [], notes: x.notes || '', proof_file: x.proof_file,
  }));
  const deadEnds = readJsonl(rel('ledger', 'dead_ends.jsonl')).map(x => ({
    id: x.id, round: x.round, statement: x.statement, counterexample: x.counterexample, how_verified: x.how_verified, source: x.source,
  }));
  const queue = readJsonl(rel('formal', 'queue.jsonl')).map(x => ({ id: x.id, status: x.status, priority: x.priority, difficulty: x.difficulty, round: x.round }));
  const reports = ls(rel('formal', 'reports')).filter(f => f.name.endsWith('.json')).map(f => {
    const j = readJson(rel('formal', 'reports', f.name)) || {};
    return { id: j.report_id || f.name, lemma: j.lemma_id, round: j.round, fidelity: j.fidelity_verdict, check: j.check_status, formal_status: j.formal_status, axioms: j.axioms || [], file: 'formal/reports/' + f.name };
  });
  const literature = ls(rel('literature', 'requests')).filter(f => f.name.endsWith('.md')).map(f => ({
    id: f.name.replace('.md', ''), title: firstHeading(rel('literature', 'requests', f.name)), file: 'literature/requests/' + f.name,
  }));
  const calls = parseCalls();
  const state = parseState();
  const final = ls(rel('final')).filter(f => f.isFile()).map(f => 'final/' + f.name);
  const lastCall = calls.length ? calls[calls.length - 1] : null;
  const rounds = parseRounds();
  return {
    workspace: WS,
    now: Date.now(),
    lastActivity: Math.max(lastActivity, lastCall ? lastCall.mtime : 0, state.mtime),
    problem: firstHeading(rel('problem', 'PROBLEM.md')),
    problemText: readText(rel('problem', 'PROBLEM.md')) || '',
    state, calls, rounds, ledger, deadEnds, queue, reports, literature, final,
    graph: buildGraph(ledger, deadEnds, rounds, calls),
    attempts: readJsonl(rel('record', 'attempts.jsonl')),
    topFiles: ['problem/PROBLEM.md', 'problem/SPEC.md', 'literature/SURVEY.md', 'literature/MATHLIB_MAP.md', 'record/STATE.md'].filter(f => fs.existsSync(rel(f))),
  };
}

let lastActivity = 0;

// ---------- 静的ページとして書き出す（--export=<フォルダ>。GitHub Pages などで公開する用） ----------
const EXPORT = (ARGS.find(a => a.startsWith('--export=')) || '').slice('--export='.length) || null;
if (EXPORT) {
  const out = path.resolve(EXPORT);
  const SHOW = ['problem', 'literature', 'ledger', 'rounds', 'record', 'formal', 'final', 'lean']; // 画面から開けるファイルのあるフォルダ
  let wrote = 0;
  const put = (rp, buf) => { // 中身が同じなら書かない（公開先に余計な更新を出さない）
    const f = path.join(out, rp);
    try { if (fs.readFileSync(f).equals(buf)) return; } catch { }
    fs.mkdirSync(path.dirname(f), { recursive: true }); fs.writeFileSync(f, buf); wrote++;
  };
  const st = buildState();
  st.workspace = path.basename(WS); st.now = st.lastActivity; st.static = true;
  put('state.json', Buffer.from(JSON.stringify(st)));
  for (const f of ['style.css', 'app.js', 'map.js']) put(f, fs.readFileSync(path.join(PUBLIC, f)));
  put('index.html', Buffer.from(readText(path.join(PUBLIC, 'index.html')).replace('<head>', '<head>\n<meta name="robots" content="noindex">\n<script>window.SC_STATIC = true;</script>')));
  put('.nojekyll', Buffer.alloc(0));
  const keep = new Set();
  const walk = (dir) => {
    for (const d of ls(dir)) {
      const full = path.join(dir, d.name), r = path.relative(WS, full);
      if (d.name.startsWith('.') || /(^|[\\/])(\.lake|node_modules)([\\/]|$)/.test(r)) continue;
      if (d.isDirectory()) walk(full);
      else if (d.isFile() && fs.statSync(full).size <= 4 * 1024 * 1024) { const rp = 'files/' + r.split(path.sep).join('/'); keep.add(path.join(out, rp)); put(rp, fs.readFileSync(full)); }
    }
  };
  for (const s of SHOW) walk(rel(s));
  let removed = 0;
  const prune = (dir) => { for (const d of ls(dir)) { const full = path.join(dir, d.name); if (d.isDirectory()) { prune(full); if (!ls(full).length) fs.rmdirSync(full); } else if (!keep.has(full)) { fs.unlinkSync(full); removed++; } } };
  prune(path.join(out, 'files'));
  console.log(`書き出し完了: ${out}（更新 ${wrote} 件・削除 ${removed} 件・ファイル ${keep.size} 件）`);
  process.exit(0);
}

// ---------- 変更監視（SSE） ----------
const clients = new Set();
let timer = null;
const IGNORE = /(^|[\\/])(\.git|\.lake|node_modules)([\\/]|$)/;
try {
  fs.watch(WS, { recursive: true }, (_ev, file) => {
    if (!file || IGNORE.test(String(file))) return;
    lastActivity = Date.now();
    clearTimeout(timer);
    timer = setTimeout(() => { for (const res of clients) res.write(`event: change\ndata: ${Date.now()}\n\n`); }, 800);
  });
} catch (e) { console.warn('fs.watch が使えません（30 秒ごとの再取得のみで動きます）:', e.message); }
setInterval(() => { for (const res of clients) res.write(': ping\n\n'); }, 25000);

// ---------- HTTP ----------
const MIME = { '.html': 'text/html; charset=utf-8', '.js': 'text/javascript; charset=utf-8', '.css': 'text/css; charset=utf-8' };

function safeWsPath(p) {
  if (typeof p !== 'string' || !p) return null;
  const full = path.resolve(WS, p);
  if (full !== WS && !full.startsWith(WS + path.sep)) return null;
  if (IGNORE.test(path.relative(WS, full))) return null;
  return full;
}

http.createServer((req, res) => {
  const url = new URL(req.url, 'http://localhost');
  res.setHeader('Referrer-Policy', 'no-referrer');
  res.setHeader('X-Content-Type-Options', 'nosniff');
  if (req.method !== 'GET') { res.writeHead(405); return res.end(); }
  const local = isLocal(req);
  if (!local) {
    if (!KEY) { res.writeHead(403); return res.end('forbidden'); }
    const qk = url.searchParams.get('key');
    if (qk != null && keyOk(qk)) { // QR コードから開いたとき: キーを Cookie に移して URL から消す
      url.searchParams.delete('key');
      res.writeHead(302, { 'Set-Cookie': `sc_key=${encodeURIComponent(KEY)}; Path=/; Max-Age=7776000; HttpOnly; SameSite=Lax${isHttps(req) ? '; Secure' : ''}`, Location: url.pathname + url.search, 'Cache-Control': 'no-store' });
      return res.end();
    }
    if (!keyOk(cookieKey(req))) { res.writeHead(401, { 'Content-Type': 'text/html; charset=utf-8', 'Cache-Control': 'no-store' }); return res.end(DENY_HTML); }
  }
  if (url.pathname === '/api/share') {
    if (!local) { res.writeHead(403); return res.end('forbidden'); }
    return funnelHost().then(host => {
      const urls = [];
      if (host) urls.push({ name: 'インターネット（Funnel）', address: host, url: `https://${host}/?key=${KEY}`, public: true });
      if (LAN) urls.push(...lanUrls().filter(u => !(host && u.name.startsWith('Tailscale')))); // Funnel があればスマホ側に Tailscale は不要
      res.writeHead(200, { 'Content-Type': 'application/json; charset=utf-8', 'Cache-Control': 'no-store' });
      res.end(JSON.stringify({ lan: LAN || FUNNEL, funnel: FUNNEL, port: PORT, script: path.join(__dirname, 'start.ps1'), urls }));
    });
  }
  if (url.pathname === '/api/state') {
    let body;
    try { body = JSON.stringify(buildState()); } catch (e) { res.writeHead(500); return res.end(String(e && e.stack)); }
    const head = { 'Content-Type': 'application/json; charset=utf-8', 'Cache-Control': 'no-store', Vary: 'Accept-Encoding' };
    if (/\bgzip\b/.test(req.headers['accept-encoding'] || '')) { // スマホの通信量を減らす
      res.writeHead(200, { ...head, 'Content-Encoding': 'gzip' });
      return res.end(zlib.gzipSync(body));
    }
    res.writeHead(200, head);
    return res.end(body);
  }
  if (url.pathname === '/api/events') {
    res.writeHead(200, { 'Content-Type': 'text/event-stream', 'Cache-Control': 'no-store', Connection: 'keep-alive' });
    res.write('retry: 3000\n\n');
    clients.add(res);
    req.on('close', () => clients.delete(res));
    return;
  }
  if (url.pathname === '/api/file') {
    const full = safeWsPath(url.searchParams.get('p'));
    if (!full) { res.writeHead(400); return res.end('bad path'); }
    let st; try { st = fs.statSync(full); } catch { res.writeHead(404); return res.end('not found'); }
    if (!st.isFile() || st.size > 4 * 1024 * 1024) { res.writeHead(400); return res.end('not a readable file'); }
    res.writeHead(200, { 'Content-Type': 'text/plain; charset=utf-8', 'Cache-Control': 'no-store' });
    return res.end(fs.readFileSync(full));
  }
  const f = url.pathname === '/' ? 'index.html' : url.pathname.slice(1);
  const full = path.resolve(PUBLIC, f);
  if (!full.startsWith(PUBLIC + path.sep) || !fs.existsSync(full)) { res.writeHead(404); return res.end('not found'); }
  res.writeHead(200, { 'Content-Type': MIME[path.extname(full)] || 'application/octet-stream', 'Cache-Control': 'no-store' });
  res.end(fs.readFileSync(full));
}).listen(PORT, HOST, () => {
  console.log(`Strategy C モニター: http://127.0.0.1:${PORT}/`);
  console.log(`ワークスペース: ${WS}（読み取りのみ）`);
  if (LAN) {
    console.log('スマホなど同じネットワークの端末から開く URL（アクセスキー付き。他の人に教えないでください）:');
    for (const u of lanUrls()) console.log(`  ${u.name}: ${u.url}`);
  } else if (!FUNNEL) console.log('このパソコンからだけ開けます（スマホからも見るには --lan を付けて起動）');
  if (FUNNEL) funnelHost().then(h => console.log(h ? `インターネットから開く URL（Funnel）: https://${h}/?key=${KEY}（アクセスキー付き。他の人に教えないでください）` : 'Tailscale の状態を取得できません。ログインと `tailscale funnel --bg ' + PORT + '` を確認してください'));
});
