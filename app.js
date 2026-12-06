'use strict';
// Strategy C モニター: 画面全体（タブ・詳細パネル・検索・通知・リアルタイム更新）
const TABS = [['overview', '概要'], ['map', 'マップ'], ['rounds', 'ラウンド'], ['ledger', '補題台帳'], ['dead', '行き止まり'], ['formal', '形式化'], ['calls', '呼び出し履歴'], ['files', '文献・資料'], ['glossary', '用語集']];
let tab = localStorage.getItem('sc-tab') || 'map';
if (!TABS.some(t => t[0] === tab)) tab = 'map';
let S = null, prev = null, lastKey = '';
const STATIC = !!window.SC_STATIC; // 公開用の静的ページ（server.js --export で書き出したもの）
const openSet = new Set(JSON.parse(localStorage.getItem('sc-open') || '[]'));
const ui = { lq: '', ls: '', lf: '', dq: '', cq: '', gq: '' };
let drawerId = null; const drawerHist = [];
let notifyOn = localStorage.getItem('sc-notify') === '1';

const $ = (s, r = document) => r.querySelector(s);
const esc = (s) => String(s ?? '').replace(/[&<>"']/g, c => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' }[c]));
const inl = (s) => esc(s).replace(/`([^`]+)`/g, '<code>$1</code>');
const TEXSYM = { in: '∈', notin: '∉', subseteq: '⊆', subset: '⊂', supseteq: '⊇', cap: '∩', cup: '∪', bigcup: '⋃', bigcap: '⋂', to: '→', mapsto: '↦', times: '×', le: '≤', leq: '≤', ge: '≥', geq: '≥', neq: '≠', omega: 'ω', sigma: 'σ', tau: 'τ', mu: 'μ', alpha: 'α', beta: 'β', epsilon: 'ε', delta: 'δ', lambda: 'λ', kappa: 'κ', emptyset: '∅', varnothing: '∅', implies: '⇒', iff: '⇔', Rightarrow: '⇒', forall: '∀', exists: '∃', neg: '¬', land: '∧', lor: '∨', setminus: '∖', infty: '∞', dots: '…', ldots: '…', cdots: '⋯', cdot: '·', circ: '∘', aleph: 'ℵ' };
const BB = { N: 'ℕ', R: 'ℝ', P: 'ℙ', Q: 'ℚ', Z: 'ℤ', C: 'ℂ' };
const plain = (s) => String(s ?? '').replace(/\\mathbb\s*\{?([A-Z])\}?/g, (_, c) => BB[c] || c).replace(/\\(overline|mathcal|mathrm|operatorname|text|mathbf|mathit|left|right|big|Big)\b\s*/g, '').replace(/\\([a-zA-Z]+)/g, (_, w) => TEXSYM[w] ?? w).replace(/\\(.)/g, '$1').replace(/\$+/g, '').replace(/[{}]/g, '').replace(/_(\w)/g, '$1').replace(/\*\*|`/g, '').replace(/(^|\s)[-*]\s+/g, '$1').replace(/\s+/g, ' ').trim();
const fmtAgo = (ms) => { if (!ms) return '—'; const s = Math.max(0, (Date.now() - ms) / 1000); if (s < 45) return 'たった今'; if (s < 3600) return Math.max(1, Math.round(s / 60)) + ' 分前'; if (s < 86400) return Math.floor(s / 3600) + ' 時間 ' + Math.floor(s % 3600 / 60) + ' 分前'; return Math.floor(s / 86400) + ' 日前'; };
const fmtTime = (ms) => ms ? new Date(ms).toLocaleString('ja-JP', { month: 'numeric', day: 'numeric', hour: '2-digit', minute: '2-digit' }) : '—';
const isVerified = (l) => /形式検証済み|検証済み/.test(l.formal_status || '') || l.status === '形式検証済み';
const KNAME = { problem: '主問題', def: '定義（SPEC）', concept: '派生概念', lemma: '補題', dead: '行き止まり' };

function verdictBadge(v) {
  if (!v) return '<span class="badge">未判定</span>';
  if (/合格|一致|verified|形式検証済み|検証済み|完了/.test(v)) return `<span class="badge b-good">${esc(v)}</span>`;
  if (/軽微|保留|deferred|queued|部分/.test(v)) return `<span class="badge b-warn">${esc(v)}</span>`;
  if (/重大|不一致|失敗|failed|不合格|誤り/.test(v)) return `<span class="badge b-crit">${esc(v)}</span>`;
  return `<span class="badge">${esc(v)}</span>`;
}

// ---------- 数式・Markdown・ID リンク ----------
function mathify(el) {
  if (!window.renderMathInElement || !el) return;
  try { renderMathInElement(el, { delimiters: [{ left: '$$', right: '$$', display: true }, { left: '$', right: '$', display: false }, { left: '\\(', right: '\\)', display: false }, { left: '\\[', right: '\\]', display: true }], throwOnError: false, ignoredTags: ['script', 'noscript', 'style', 'textarea', 'pre', 'code', 'option'] }); } catch (e) { }
}
function md(text) {
  text = String(text ?? '');
  if (!window.marked) return '<pre>' + esc(text) + '</pre>';
  const store = [];
  const t = text.replace(/\$\$[\s\S]+?\$\$|\$(?!\s)(?:[^$\n]|\\\$)+?\$/g, m => { store.push(m); return `@@MATH${store.length - 1}@@`; });
  return marked.parse(t).replace(/@@MATH(\d+)@@/g, (_, i) => esc(store[Number(i)]));
}
const nodeIds = () => new Set(S ? S.graph.nodes.map(n => n.id) : []);
function linkify(el) {
  if (!el || !S) return;
  const ids = nodeIds(), re = /\b([LX]-\d{4})\b/g;
  const walker = document.createTreeWalker(el, NodeFilter.SHOW_TEXT, { acceptNode: n => n.parentElement.closest('.katex, code, pre, .nodelink, [data-node], button, input, select, textarea, .d-id') ? NodeFilter.FILTER_REJECT : re.test(n.nodeValue) ? NodeFilter.FILTER_ACCEPT : NodeFilter.FILTER_SKIP });
  const list = []; while (walker.nextNode()) list.push(walker.currentNode);
  for (const tn of list) {
    const frag = document.createDocumentFragment(); let last = 0, m; re.lastIndex = 0;
    const s = tn.nodeValue;
    while ((m = re.exec(s))) {
      if (!ids.has(m[1])) continue;
      frag.append(s.slice(last, m.index));
      const a = document.createElement('span'); a.className = 'nodelink'; a.dataset.node = m[1]; a.textContent = m[1];
      frag.append(a); last = m.index + m[1].length;
    }
    if (last) { frag.append(s.slice(last)); tn.replaceWith(frag); }
  }
}
function enrich(el) { mathify(el); linkify(el); }

// ---------- ツールチップ（グラフ用） ----------
const tip = $('#tip');
document.addEventListener('mousemove', e => {
  const t = e.target.closest && e.target.closest('[data-tip]');
  if (!t) { tip.style.display = 'none'; return; }
  tip.innerHTML = t.getAttribute('data-tip'); tip.style.display = 'block';
  tip.style.left = Math.min(e.clientX + 14, innerWidth - tip.offsetWidth - 8) + 'px';
  tip.style.top = Math.min(e.clientY + 14, innerHeight - tip.offsetHeight - 8) + 'px';
});

// ---------- グラフ部品 ----------
function hbars(rows, color) {
  if (!rows.length) return '<div class="empty">データなし</div>';
  const max = Math.max(...rows.map(r => r.value)), W = 560, L = 112, R = 40, H = 20, gap = 5;
  const h = rows.length * (H + gap);
  let s = `<svg viewBox="0 0 ${W} ${h}" width="100%" role="img">`;
  rows.forEach((r, i) => {
    const y = i * (H + gap), w = Math.max(4, (W - L - R) * r.value / max);
    s += `<text x="${L - 8}" y="${y + H / 2 + 4}" text-anchor="end">${esc(r.label)}</text>`;
    s += `<g data-tip="${esc(r.tip || r.label + ': ' + r.value)}"><rect x="${L - 4}" y="${y - 2}" width="${W - L}" height="${H + 4}" fill="transparent"/><path d="M${L},${y + 2}h${w - 4}a4,4 0 0 1 4,4v${H - 12}a4,4 0 0 1 -4,4h${-(w - 4)}z" fill="${color}"/></g>`;
    s += `<text x="${L + w + 6}" y="${y + H / 2 + 4}" style="fill:var(--ink)">${r.value}</text>`;
  });
  return s + '</svg>';
}
function niceStep(max) { const raw = max / 4, p = Math.pow(10, Math.floor(Math.log10(raw || 1))); for (const m of [1, 2, 5, 10]) if (m * p >= raw) return Math.max(1, m * p); return p * 10; }
function groupedCols(cats, series) {
  const W = 560, H = 200, B = 22, T = 14, Lp = 30;
  const max = Math.max(1, ...series.flatMap(s => s.values)), step = niceStep(max), top = Math.ceil(max / step) * step;
  const cw = (W - Lp) / cats.length, bw = Math.min(26, (cw - 14) / series.length);
  let s = `<svg viewBox="0 0 ${W} ${H}" width="100%" role="img">`;
  for (let v = 0; v <= top; v += step) { const y = H - B - (H - B - T) * v / top; s += `<line x1="${Lp}" x2="${W}" y1="${y}" y2="${y}" stroke="var(--grid)"/><text x="${Lp - 6}" y="${y + 4}" text-anchor="end">${v}</text>`; }
  cats.forEach((c, i) => {
    const x0 = Lp + i * cw + (cw - bw * series.length - 2 * (series.length - 1)) / 2;
    series.forEach((se, j) => {
      const v = se.values[i], hh = (H - B - T) * v / top, x = x0 + j * (bw + 2), r = Math.min(4, hh);
      s += `<g data-tip="${esc(c)} ・ ${esc(se.name)}: <b>${v}</b>"><rect x="${x - 1}" y="${T}" width="${bw + 2}" height="${H - B - T}" fill="transparent"/>` + (v ? `<path d="M${x},${H - B}v${-(hh - r)}a${r},${r} 0 0 1 ${r},${-r}h${bw - 2 * r}a${r},${r} 0 0 1 ${r},${r}v${hh - r}z" fill="${se.color}"/>` : '') + `</g>`;
    });
    s += `<text x="${Lp + i * cw + cw / 2}" y="${H - 6}" text-anchor="middle">${esc(c)}</text>`;
  });
  s += `<line x1="${Lp}" x2="${W}" y1="${H - B}" y2="${H - B}" stroke="var(--ink-3)"/>`;
  return s + '</svg>' + `<div class="legend">${series.map(se => `<span style="--c:${se.color}">${esc(se.name)}</span>`).join('')}</div>`;
}
function segBar(parts) {
  const total = parts.reduce((a, p) => a + p.value, 0) || 1;
  let x = 0, s = '<svg viewBox="0 0 560 24" width="100%" role="img">';
  parts.forEach((p, i) => {
    if (!p.value) return;
    const w = 560 * p.value / total, gapR = i < parts.length - 1 ? 2 : 0;
    s += `<rect data-tip="${esc(p.label)}: <b>${p.value}</b> 件（${Math.round(100 * p.value / total)}%）" x="${x}" y="0" width="${Math.max(1, w - gapR)}" height="24" rx="4" fill="${p.color}"/>`;
    x += w;
  });
  return s + '</svg>' + `<div class="legend">${parts.map(p => `<span style="--c:${p.color}">${esc(p.label)} ${p.value}</span>`).join('')}</div>`;
}

// ---------- 画面の骨組み ----------
function setTopVar() {
  const h = $('#top').offsetHeight, n = $('#tabs').offsetHeight;
  document.documentElement.style.setProperty('--hdr', h + 'px');
  document.documentElement.style.setProperty('--top', (h + n) + 'px');
}
function renderTabs() {
  const cnt = S ? { ledger: S.ledger.length, dead: S.deadEnds.length, calls: S.calls.length, rounds: S.rounds.length } : {};
  $('#tabs').innerHTML = TABS.map(([k, v], i) => `<button data-tab="${k}" class="${k === tab ? 'active' : ''}" title="${v}（${i + 1} キー）">${v}${cnt[k] != null ? `<span class="cnt">${cnt[k]}</span>` : ''}</button>`).join('');
}
function header() {
  const pe = $('#problem'); if (pe.dataset.v !== S.problem) { pe.dataset.v = S.problem; pe.textContent = S.problem || ''; mathify(pe); }
  const ws = $('#wsName'), wn = String(S.workspace || '').split(/[\\/]/).filter(Boolean).pop() || '';
  if (ws.textContent !== wn) { ws.textContent = wn; ws.title = S.workspace; }
  const active = Date.now() - S.lastActivity < 20 * 60 * 1000;
  $('#dot').className = 'dot' + (active ? ' on' : '');
  const last = S.calls[S.calls.length - 1];
  $('#liveText').innerHTML = (active ? '稼働中' : '停止中') + (last ? `・最新 <b>#${last.n} ${esc(last.role)}</b> ${esc(last.target || last.slug)}（${fmtAgo(last.mtime)}）` : '');
}

function render() {
  if (!S) return;
  renderTabs(); header();
  document.body.classList.toggle('map-mode', tab === 'map');
  const mv = $('#mapView');
  if (tab === 'map') {
    $('#main').hidden = true; mv.hidden = false; MapView.show();
  } else {
    MapView.hide(); mv.hidden = true; $('#main').hidden = false;
    const f = S.state.fields, waiting = f['人間を待っていること'];
    let h = '';
    if (waiting && waiting !== 'なし') h += `<div class="banner"><b>人間の対応待ち：</b>${inl(waiting)}</div>`;
    h += ({ overview, rounds, ledger, dead, formal, calls, files, glossary })[tab]();
    $('#main').innerHTML = h;
    for (const d of document.querySelectorAll('#main details[data-id]')) { if (openSet.has(d.dataset.id)) d.open = true; if (openSet.has('closed-' + d.dataset.id)) d.open = false; }
    restoreInputs();
    enrich($('#main'));
    markSelRow();
  }
  setTopVar();
}
function markSelRow() { document.querySelectorAll('#main tr[data-node]').forEach(r => r.classList.toggle('sel', r.dataset.node === drawerId)); }

// ---------- 各タブ ----------
function overview() {
  const f = S.state.fields;
  const ver = S.ledger.filter(isVerified).length, held = S.ledger.filter(l => /保留/.test(l.formal_status || '')).length;
  const m = (f['予算'] || '').match(/上限\s*(\d+).*?残り\s*(\d+)/), cap = m ? Number(m[1]) : null, rest = m ? Number(m[2]) : null;
  const curR = S.rounds.length ? S.rounds[S.rounds.length - 1].id : '—';
  const last = S.calls[S.calls.length - 1];
  const kpi = (label, value, sub, meter) => `<div class="card kpi"><div class="label">${label}</div><div class="value">${value}</div>${sub ? `<div class="sub">${sub}</div>` : ''}${meter != null ? `<div class="meter"><i style="width:${Math.round(meter * 100)}%"></i></div>` : ''}</div>`;
  let h = `<div class="card summary"><div class="s-head"><div class="s-k">主問題（${esc(curR)} を探索中）</div><button class="btn sm" data-tab="map">マップで表示</button></div>
    <div class="s-t" id="heroT">${esc(S.problem.replace(/^問題[:：]\s*/, ''))}</div>
    <div class="s-s">補題 ${S.ledger.length} 件（Lean 検証済み ${ver}）・行き止まり ${S.deadEnds.length} 件・最終成果物 ${S.final.length ? S.final.length + ' 件' : 'なし'}</div></div>`;
  h += `<div class="grid kpis">
    ${kpi('ラウンド', esc(curR), cap ? `上限 ${cap}・残り ${rest}` : esc(f['予算'] || ''), cap ? (cap - rest) / cap : null)}
    ${kpi('呼び出し回数', S.calls.length, last ? '最新 ' + fmtAgo(last.mtime) : '')}
    ${kpi('補題（台帳）', S.ledger.length, `Lean 検証済み ${ver}・保留 ${held}`, S.ledger.length ? ver / S.ledger.length : null)}
    ${kpi('行き止まり', S.deadEnds.length, '反例・否定された方針')}
  </div>`;
  h += `<div class="card" style="margin-bottom:12px"><h2>いまの段階</h2><div class="kv">
    <div>段階</div><div class="md">${inl(f['段階'] || '—')}</div>
    <div>次の手順</div><div class="md">${inl(f['次の手順'] || '—')}</div>
    <div>直近の呼び出し</div><div>${last ? `<span class="link" data-open="${esc(last.file)}">#${last.n} ${esc(last.role)} ${esc(last.target)}</span> <span class="muted">（${fmtAgo(last.mtime)}）</span>` : '—'}</div>
    <div>G1 凍結</div><div class="md">${inl(f['G1 凍結'] || '—')}</div>
    <div>STATE.md</div><div>${fmtTime(S.state.mtime)} 更新 <span class="muted">（${fmtAgo(S.state.mtime)}）</span></div>
  </div></div>`;
  const pending = S.ledger.length - ver - held;
  h += `<div class="grid two">
    <div class="card"><h2>補題の形式化状況</h2>${segBar([{ label: 'Lean で形式検証済み', value: ver, color: 'var(--s1)' }, { label: '形式化保留', value: held, color: 'var(--s2)' }, { label: '未着手', value: pending, color: 'var(--rest)' }])}
      <div class="small muted" style="margin-top:10px">形式化キュー：${Object.entries(countBy(S.queue, 'status')).map(([k, v]) => `${esc(k)} ${v}`).join('・') || '—'}</div></div>
    <div class="card"><h2>ラウンドごとの新規補題と行き止まり</h2>${perRoundChart()}</div>
  </div>`;
  const roles = Object.entries(countBy(S.calls, 'role')).sort((a, b) => b[1] - a[1]).map(([k, v]) => ({ label: k, value: v, tip: `${esc(k)}: <b>${v}</b> 回` }));
  h += `<div class="grid two">
    <div class="card"><h2>役割ごとの呼び出し回数</h2>${hbars(roles, 'var(--s1)')}</div>
    <div class="card"><h2>最近の呼び出し</h2>${callTable(S.calls.slice(-12).reverse())}</div>
  </div>`;
  const cur = S.rounds[S.rounds.length - 1];
  if (cur && cur.situation) h += `<div class="card"><h2>${esc(cur.id)} の状況認識（司令塔）</h2><div class="md">${md(cur.situation)}</div></div>`;
  return h;
}
function countBy(a, k) { const o = {}; for (const x of a) { const v = x[k] ?? '不明'; o[v] = (o[v] || 0) + 1; } return o; }
function perRoundChart() {
  const ids = [...new Set([...S.rounds.map(r => r.id), ...S.ledger.map(l => l.round), ...S.deadEnds.map(d => d.round)].filter(Boolean))].sort((a, b) => a.localeCompare(b, undefined, { numeric: true }));
  const lc = countBy(S.ledger, 'round'), dc = countBy(S.deadEnds, 'round');
  return groupedCols(ids, [{ name: '新規補題', color: 'var(--s1)', values: ids.map(i => lc[i] || 0) }, { name: '行き止まり', color: 'var(--s2)', values: ids.map(i => dc[i] || 0) }]);
}
// 文字列（呼び出しの対象やファイル名）から、台帳にある補題の ID を取り出す
const lemmaOf = (s) => { const m = /(?:^|[^A-Za-z0-9])L-?(\d{4})(?!\d)/.exec(s || ''); const id = m && 'L-' + m[1]; return id && findNode(id) ? id : null; };
// 表の行に置く「マップ」ボタン（行全体のクリックとは別に、マップへ直接移る）
const mapChip = (id) => id && findNode(id) ? `<button class="btn sm map-go" data-mapgo="${esc(id)}" title="${esc(id)} をマップで表示">マップ</button>` : '';
function callTable(rows) {
  if (!rows.length) return '<div class="empty">まだ呼び出しはありません</div>';
  return `<table><thead><tr><th class="num">#</th><th>役割</th><th>対象</th><th>時刻</th></tr></thead><tbody>${rows.map(c => { const lid = lemmaOf(c.target || c.slug); return `<tr class="click" data-open="${esc(c.file)}"><td class="num">${c.n}</td><td class="nowrap">${esc(c.role)} <span class="muted small">${c.code}</span></td><td>${esc(c.target || c.slug)}${lid ? ' ' + mapChip(lid) : ''}</td><td class="nowrap muted" title="${fmtTime(c.mtime)}">${fmtAgo(c.mtime)}</td></tr>`; }).join('')}</tbody></table>`;
}

function rounds() {
  if (!S.rounds.length) return '<div class="empty">ラウンドはまだありません</div>';
  return [...S.rounds].reverse().map((r, i) => {
    const id = 'round-' + r.id, open = openSet.has(id) || (i === 0 && !openSet.has('closed-' + id));
    const slotNames = [...new Set([...r.slots.map(s => s.slot), ...Object.keys(r.verdicts), ...r.drafts])].sort();
    const verdictSummary = slotNames.map(s => r.verdicts[s] ? verdictBadge(r.verdicts[s].verdict).replace(/<\/span>$/, ` ${s}</span>`) : '').join(' ');
    const slots = slotNames.map(sn => {
      const s = r.slots.find(x => x.slot === sn) || {}, v = r.verdicts[sn];
      return `<tr><td class="nowrap"><b>${esc(sn)}</b><br><span class="muted small">${esc(s.type || '')}</span></td>
        <td><div class="stmt" data-expand>${esc(s.target || '')}</div></td>
        <td class="nowrap">${v ? verdictBadge(v.verdict) + `<div class="small muted">確信度 ${v.confidence ?? '—'}・指摘 ${v.issues}</div>` : verdictBadge(null)}</td>
        <td class="nowrap small">${r.briefings.includes(sn) ? `<span class="link" data-open="rounds/${r.id}/briefings/${sn}.md">指示</span><br>` : ''}${r.drafts.includes(sn) ? `<span class="link" data-open="rounds/${r.id}/drafts/${sn}.md">草稿</span><br>` : ''}${v ? `<span class="link" data-open="${esc(v.file)}">判定</span>` : ''}</td></tr>`;
    }).join('');
    const cand = Object.entries(r.candidates).map(([k, v]) => verdictBadge(k).replace(/<\/span>$/, ` ×${v}</span>`)).join(' ');
    const term = r.termination && typeof r.termination === 'object' ? `<b>${esc(r.termination.decision || '')}</b> ${esc(r.termination.reason || '')}` : esc(r.termination || '');
    return `<details class="card round" data-id="${id}" ${open ? 'open' : ''}><summary><h3>${esc(r.id)}</h3>${verdictSummary}</summary>
      ${r.situation ? `<details data-id="${id}-sit" style="margin-top:12px"><summary class="muted">状況認識（司令塔）</summary><div class="md">${md(r.situation)}</div></details>` : ''}
      ${term ? `<details data-id="${id}-term" style="margin-top:6px"><summary class="muted">続行・終了の判断</summary><div class="md" style="margin-top:6px">${term}</div></details>` : ''}
      <table style="margin-top:10px"><thead><tr><th>枠</th><th>目標（クリックで全文）</th><th>判定</th><th>資料</th></tr></thead><tbody>${slots || '<tr><td colspan="4" class="muted">計画なし</td></tr>'}</tbody></table>
      <div class="files"><span class="muted">補題候補の検証：</span> ${cand || '<span class="muted">—</span>'} ${r.auditCandidates != null ? `<span class="muted">・監査で抽出 候補 ${r.auditCandidates}／行き止まり ${r.auditDeadEnds}</span>` : ''}</div>
      <div class="files">${r.files.map(f => `<span class="link" data-open="${esc(f)}">${esc(f.split('/').slice(2).join('/'))}</span>`).join('')}</div>
    </details>`;
  }).join('');
}

function ledger() {
  const statuses = [...new Set(S.ledger.map(l => l.formal_status))];
  const rs = [...new Set(S.ledger.map(l => l.round))].sort();
  const q = ui.lq.toLowerCase();
  const rows = S.ledger.filter(l => (!ui.ls || l.formal_status === ui.ls) && (!ui.lf || l.round === ui.lf) && (!q || (l.id + ' ' + l.statement + ' ' + l.source).toLowerCase().includes(q)));
  return `<div class="card"><div class="toolbar"><input id="lq" type="search" placeholder="検索（ID・主張）" size="28"><select id="ls"><option value="">形式化：すべて</option>${statuses.map(s => `<option>${esc(s)}</option>`).join('')}</select><select id="lf"><option value="">ラウンド：すべて</option>${rs.map(s => `<option>${esc(s)}</option>`).join('')}</select><span class="muted small">${rows.length} / ${S.ledger.length} 件・行をクリックで詳細</span></div>
  <table class="stack"><thead><tr><th>ID</th><th>主張</th><th>形式化</th><th class="num">確信度</th></tr></thead><tbody>
  ${rows.map(l => `<tr class="click" data-node="${esc(l.id)}"><td class="nowrap c-id"><b>${esc(l.id)}</b><div class="small muted">${esc(l.round)}・難度 ${esc(l.difficulty || '—')}</div><div class="c-map">${mapChip(l.id)}</div></td>
    <td class="c-main"><div class="stmt">${esc(l.statement)}</div>${l.unverified_premises.length ? `<div class="small warn-text">未検証の前提 ${l.unverified_premises.length} 件</div>` : ''}${l.depends_on.length ? `<div class="small muted">前提: ${l.depends_on.map(esc).join(', ')}</div>` : ''}</td>
    <td class="c-st">${verdictBadge(isVerified(l) ? '形式検証済み' : l.formal_status)}</td><td class="num c-conf"><span class="c-lab">確信度 </span>${l.confidence ?? '—'}</td></tr>`).join('')}
  </tbody></table></div>`;
}

function dead() {
  const q = ui.dq.toLowerCase();
  const rows = S.deadEnds.filter(d => !q || (d.id + d.statement + d.counterexample).toLowerCase().includes(q));
  return `<div class="card"><div class="toolbar"><input id="dq" type="search" placeholder="検索" size="28"><span class="muted small">${rows.length} / ${S.deadEnds.length} 件・行をクリックで詳細</span></div>
  <table class="stack"><thead><tr><th>ID</th><th>否定された主張・方針</th><th>反例・理由</th></tr></thead><tbody>
  ${rows.map(d => `<tr class="click" data-node="${esc(d.id)}"><td class="nowrap c-id"><b>${esc(d.id)}</b><div class="small muted">${esc(d.round)}</div><div class="c-map">${mapChip(d.id)}</div></td><td class="c-main"><div class="stmt">${esc(d.statement)}</div></td><td class="c-main c-sub"><span class="c-lab">反例・理由</span><div class="stmt">${esc(d.counterexample)}</div></td></tr>`).join('')}
  </tbody></table></div>`;
}

function formal() {
  const qc = countBy(S.queue, 'status'), jp = { verified: '検証済み', queued: '待ち', deferred: '保留' };
  let h = `<div class="grid kpis">${Object.entries(qc).map(([k, v]) => `<div class="card kpi"><div class="label">キュー：${esc(jp[k] || k)}</div><div class="value">${v}</div></div>`).join('')}</div>`;
  h += `<div class="card" style="margin-bottom:12px"><h2>形式化トラックの報告</h2><table><thead><tr><th>報告</th><th>補題</th><th>忠実性</th><th>Lean 検査</th><th>使用公理</th></tr></thead><tbody>
    ${[...S.reports].reverse().map(r => `<tr class="click" data-open="${esc(r.file)}"><td class="nowrap"><b>${esc(r.id)}</b><div class="small muted">${esc(r.round || '')}</div></td><td class="nowrap">${esc(r.lemma)} ${mapChip(r.lemma)}</td><td>${verdictBadge(r.fidelity)}</td><td>${verdictBadge(r.check)}</td><td class="small muted">${r.axioms.map(esc).join(', ')}</td></tr>`).join('') || '<tr><td colspan="5" class="muted">まだありません</td></tr>'}
  </tbody></table></div>`;
  h += `<div class="card"><h2>キュー（優先度順）</h2><table><thead><tr><th>補題</th><th>状態</th><th class="num">優先度</th><th>難度</th><th>ラウンド</th></tr></thead><tbody>
    ${[...S.queue].sort((a, b) => (a.priority ?? 99) - (b.priority ?? 99)).map(x => `<tr class="click" data-node="${esc(x.id)}"><td class="nowrap">${esc(x.id)} ${mapChip(x.id)}</td><td>${verdictBadge(x.status)}</td><td class="num">${x.priority ?? '—'}</td><td>${esc(x.difficulty || '')}</td><td>${esc(x.round || '')}</td></tr>`).join('')}
  </tbody></table></div>`;
  return h;
}

function calls() {
  const q = ui.cq.toLowerCase();
  const rows = S.calls.filter(c => !q || (c.role + c.slug + c.target + c.n).toLowerCase().includes(q)).reverse();
  return `<div class="card"><div class="toolbar"><input id="cq" type="search" placeholder="絞り込み（役割・対象）" size="28"><span class="muted small">${rows.length} / ${S.calls.length} 件</span></div>${callTable(rows)}</div>`;
}

function files() {
  return `<div class="grid two"><div class="card"><h2>問題と資料</h2>${S.topFiles.map(f => `<div style="padding:3px 0"><span class="link" data-open="${esc(f)}">${esc(f)}</span></div>`).join('')}
    ${S.final.length ? '<h2 style="margin-top:16px">最終成果物</h2>' + S.final.map(f => `<div><span class="link" data-open="${esc(f)}">${esc(f)}</span></div>`).join('') : ''}
    <div class="small muted" style="margin-top:16px">ワークスペース：${esc(S.workspace)}（読み取りのみ）</div></div>
    <div class="card"><h2>文献調査の依頼</h2><table><tbody>${S.literature.map(l => `<tr class="click" data-open="${esc(l.file)}"><td class="nowrap"><b>${esc(l.id)}</b></td><td>${esc(l.title)}</td></tr>`).join('') || '<tr><td class="muted">なし</td></tr>'}</tbody></table></div></div>`;
}

// 用語集：SPEC の定義・派生概念・基本用語の定義を一覧する
function glossaryEntries() {
  const nodes = S.graph.nodes, out = [];
  const usedBy = (id) => S.graph.edges.filter(e => e.from === id && e.type === 'uses').length;
  const bySpec = new Map(); // SPEC の同じ項目にまとめられた定義（例：T₁・正則・T₃）は 1 つにまとめる
  for (const n of nodes.filter(n => n.kind === 'def')) { const k = n.spec || n.id; if (!bySpec.has(k)) bySpec.set(k, []); bySpec.get(k).push(n); }
  for (const [spec, ns] of bySpec) out.push({ g: 'SPEC の定義（凍結済み）', id: ns[0].id, label: ns.map(n => n.label).join('・'), def: spec, src: 'SPEC.md 第2節', node: ns[0].id, count: ns.reduce((a, n) => a + usedBy(n.id), 0) });
  for (const n of nodes.filter(n => n.kind === 'concept')) out.push({ g: '派生概念（マップに表示）', id: n.id, label: n.label, def: n.def || '', src: n.src, ref: n.ref, node: n.id, count: n.mentions });
  for (const t of (S.graph.terms || [])) out.push({ g: '基本用語', id: t.id, label: t.label, def: t.def, ref: t.ref, hits: t.hits, count: t.mentions });
  return out;
}
function glossary() {
  const q = ui.gq.toLowerCase();
  const all = glossaryEntries();
  const rows = all.filter(e => !q || (e.label + ' ' + plain(e.def)).toLowerCase().includes(q));
  const item = (e) => {
    const hits = e.hits ? `<div class="g-hits small"><span class="muted">出てくる補題・行き止まり：</span>${e.hits.slice(0, 12).map(id => `<span class="link" data-node="${esc(id)}">${esc(id)}</span>`).join('、')}${e.hits.length > 12 ? ` <span class="muted">ほか ${e.hits.length - 12} 件</span>` : ''}</div>` : '';
    return `<div class="g-item" id="g-${esc(e.id)}"><div class="g-head"><b>${esc(e.label)}</b><span class="muted small">${e.count} 件に出てくる</span>${e.node ? `<button class="btn sm" data-node="${esc(e.node)}">詳細</button>` : ''}</div>
      <div class="md g-def">${md(e.def)}</div>
      ${e.src || e.ref ? `<div class="small muted">${e.src ? '出典：' + esc(e.src) : ''}${e.src && e.ref ? '　' : ''}${e.ref ? `導入した補題：<span class="link" data-node="${esc(e.ref)}">${esc(e.ref)}</span>` : ''}</div>` : ''}${hits}</div>`;
  };
  const groups = [...new Set(all.map(e => e.g))];
  return `<div class="card"><div class="toolbar"><input id="gq" type="search" placeholder="用語・定義を検索" size="28"><span class="muted small">${rows.length} / ${all.length} 件</span></div>
    <p class="small muted" style="margin:0 0 4px">SPEC の定義は凍結された正式なものです。派生概念と基本用語の定義は、補題を読むための参考としてモニター側で書き下ろしたものです。</p>
    ${groups.map(g => { const rs = rows.filter(e => e.g === g); return rs.length ? `<h2 class="g-group">${esc(g)}<span class="muted small"> ${rs.length}</span></h2>${rs.map(item).join('')}` : ''; }).join('') || '<p class="muted">見つかりません</p>'}</div>`;
}
function openTerm(id) {
  setTab('glossary');
  const el = document.getElementById('g-' + id); if (!el) return;
  el.scrollIntoView({ block: 'center' }); el.classList.remove('flash'); void el.offsetWidth; el.classList.add('flash');
}

// ---------- 詳細パネル ----------
const findNode =(id) => S && S.graph.nodes.find(n => n.id === id);
function describe(id) {
  if (!S) return '';
  const l = S.ledger.find(x => x.id === id); if (l) return l.statement;
  const d = S.deadEnds.find(x => x.id === id); if (d) return d.statement;
  const n = findNode(id); if (!n) return '';
  if (n.kind === 'def') return (n.spec || '').split('\n').slice(1).join(' ').slice(0, 300);
  if (n.kind === 'concept') return n.def || `${n.mentions} 件の補題・行き止まりに出てくる概念`;
  if (n.kind === 'problem') return 'すべての M₃ 空間（層状空間）は M₁ 空間か？';
  return '';
}
function relItem(id) {
  const n = findNode(id); if (!n) return '';
  const l = n.kind === 'lemma' ? S.ledger.find(x => x.id === id) : null;
  const d = plain(describe(id));
  return `<li data-node="${esc(id)}" title="${esc(d.slice(0, 300))}"><i class="kd" data-k="${n.kind}"></i><b>${esc(n.label)}</b><span class="rd">${esc(d.slice(0, 140))}</span>${l && isVerified(l) ? '<span class="ok">検証済み</span>' : ''}</li>`;
}
function relSec(title, ids, limit = 8) {
  ids = [...new Set(ids)].filter(id => findNode(id)); if (!ids.length) return '';
  const rest = ids.slice(limit);
  return `<div class="d-sec"><h4>${title}<span class="c">${ids.length}</span></h4><ul class="rel">${ids.slice(0, limit).map(relItem).join('')}</ul>${rest.length ? `<details class="rel-more"><summary>ほか ${rest.length} 件を表示</summary><ul class="rel">${rest.map(relItem).join('')}</ul></details>` : ''}</div>`;
}
function props(rows) {
  rows = rows.filter(r => r[1] != null && r[1] !== '');
  return rows.length ? `<dl class="d-props">${rows.map(([k, v]) => `<dt>${k}</dt><dd>${v}</dd>`).join('')}</dl>` : '';
}
function openNode(id, opts = {}) {
  if (!S || !findNode(id)) return;
  if (opts.fromMap !== true && tab === 'map') { MapView.focus(id); return; } // マップ側で選んでから onSelect で戻ってくる
  if (drawerId && drawerId !== id && !opts.noHist) drawerHist.push(drawerId);
  drawerId = id; renderDrawer();
  document.body.classList.add('drawer-open'); $('#drawer').setAttribute('aria-hidden', 'false');
  markSelRow();
}
function sheetBtn() { const b = $('#drawer [data-sheet]'); if (b) b.textContent = document.body.classList.contains('sheet-full') ? '縮める' : '広げる'; }
function closeDrawer(fromMap) {
  drawerId = null; drawerHist.length = 0;
  document.body.classList.remove('drawer-open', 'sheet-full'); $('#drawer').setAttribute('aria-hidden', 'true');
  if (!fromMap && tab === 'map') MapView.clear();
  markSelRow();
}
function renderDrawer() {
  const id = drawerId, n = findNode(id); if (!n) return closeDrawer();
  const nb = MapView.neighbors(id);
  const act = S.graph.active, live = act && act.id === id && Date.now() - act.mtime < 30 * 60 * 1000;
  const mapBtn = tab !== 'map' ? `<button class="btn" data-mapgo="${esc(id)}">マップで表示</button>` : '';
  let h = `<div class="d-head">${drawerHist.length ? '<button class="btn sm" data-back title="前に見ていた項目に戻る">← 戻る</button>' : ''}<div class="d-title"><div class="d-kind"><i class="kd" data-k="${n.kind}"></i>${KNAME[n.kind]}</div><div class="d-id">${esc(n.label)}</div></div><button class="btn sm d-sheet" data-sheet title="詳細パネルの高さを切り替える">広げる</button><button class="d-x" data-close title="閉じる（Esc）" aria-label="閉じる">×</button></div>`;
  if (mapBtn) h += `<div class="d-quick">${mapBtn}</div>`; // どのタブから開いても、すぐ押せる位置に置く
  if (live) h += `<div class="d-note">いま ${esc(act.role)} が作業中です（#${act.n} ${esc(act.target)}・${fmtAgo(act.mtime)}）</div>`;
  if (n.kind === 'lemma') {
    const l = S.ledger.find(x => x.id === id), rep = S.reports.filter(r => r.lemma === id), q = S.queue.find(x => x.id === id);
    h += props([
      ['判定', verdictBadge(l.status)],
      ['形式化', isVerified(l) ? '<span class="badge b-good">Lean で形式検証済み</span>' : verdictBadge(l.formal_status || '未着手')],
      ['ラウンド', esc(l.round)],
      ['難度', l.difficulty ? esc(l.difficulty) : null],
      ['確信度', l.confidence != null ? esc(l.confidence) : null],
      ['形式化キュー', q ? esc(q.status) : null],
    ]);
    h += `<div class="d-sec"><h4>主張</h4><div class="d-stmt md">${md(l.statement)}</div>${l.unverified_premises.length ? `<div class="d-warn">未検証の前提：${l.unverified_premises.map(esc).join('／')}</div>` : ''}</div>`;
    if (l.hypotheses.length) h += `<div class="d-sec"><h4>仮定</h4><div class="md">${md(l.hypotheses.map(x => '- ' + x).join('\n'))}</div></div>`;
    h += relSec('前提にしている補題', nb.deps) + relSec('この補題を使う結果', nb.dependents) + relSec('使っている定義・概念', nb.uses) + relSec('本文で参照', [...nb.refs, ...nb.refBy]);
    if (nb.goal.length) h += `<div class="d-sec"><h4>主問題への重要経路</h4><div class="small muted">司令塔の最新の計画で、主問題に向かう重要経路に入っています。</div><ul class="rel" style="margin-top:4px">${relItem('P')}</ul></div>`;
    if (l.notes) h += `<details class="d-sec"><summary class="small muted">検証メモ</summary><div class="md small">${md(l.notes)}</div></details>`;
    h += `<div class="d-src">出所：${esc(l.source)}</div>`;
    h += `<div class="d-actions">${l.proof_file ? `<button class="btn" data-open="${esc(l.proof_file)}">証明を読む</button>` : ''}${rep.map(r => `<button class="btn" data-open="${esc(r.file)}">形式化報告 ${esc(r.id)}</button>`).join('')}</div>`;
  } else if (n.kind === 'dead') {
    const d = S.deadEnds.find(x => x.id === id);
    h += props([['ラウンド', esc(d.round)], ['出所', d.source ? esc(d.source) : null]]);
    h += `<div class="d-sec"><h4>否定された主張・方針</h4><div class="d-stmt md">${md(d.statement)}</div></div>`;
    h += `<div class="d-sec"><h4>反例・理由</h4><div class="md">${md(d.counterexample)}</div></div>`;
    if (d.how_verified) h += `<div class="d-sec"><h4>どう確かめたか</h4><div class="md small">${md(d.how_verified)}</div></div>`;
    h += relSec('関係する補題', [...nb.refs, ...nb.refBy]) + relSec('関係する定義・概念', nb.uses);
  } else if (n.kind === 'def') {
    h += props([['出典', 'SPEC.md 第2節（凍結済み）']]);
    h += `<div class="d-sec"><h4>定義</h4><div class="d-stmt md">${md(n.spec || '')}</div></div>`;
    h += relSec('組み立てに使う定義', nb.defs) + relSec('この定義を使う結果', nb.usedBy);
    h += `<div class="d-actions"><button class="btn" data-open="problem/SPEC.md">SPEC.md を開く</button></div>`;
  } else if (n.kind === 'concept') {
    h += props([['初出', esc(n.round)], ['出てくる件数', `${esc(n.mentions)} 件`], ['出典', n.src ? esc(n.src) : ''], ['導入した補題', n.ref ? `<span class="link" data-node="${esc(n.ref)}">${esc(n.ref)}</span>` : '']]);
    if (n.def) h += `<div class="d-sec"><h4>定義</h4><div class="d-stmt md">${md(n.def)}</div></div>`;
    h += `<div class="small muted" style="margin-top:8px">SPEC に含まれない概念です。定義はモニター側で書き下ろした参考用で、凍結された SPEC の定義ではありません。補題との結びつきは主張に現れる語句から自動で判定しています。</div>`;
    h += relSec('組み立てに使う定義', nb.defs) + relSec('この概念が出てくる補題・行き止まり', nb.usedBy);
  } else {
    h += props([['状態', '<span class="badge b-warn">未解決</span>'], ['最終成果物', S.final.length ? `<span class="badge b-good">${S.final.length} 件</span>` : 'なし']]);
    h += `<div class="d-sec"><div class="d-stmt md">${md(S.problemText || S.problem)}</div></div>`;
    h += relSec('主問題を述べるのに使う定義', nb.defs) + relSec('重要経路にある補題（最新の計画）', nb.goal);
    h += `<div class="d-actions"><button class="btn" data-open="problem/PROBLEM.md">PROBLEM.md</button><button class="btn" data-open="problem/SPEC.md">SPEC.md</button></div>`;
  }
  const body = $('#drawerBody'); body.innerHTML = h; body.scrollTop = 0; enrich(body); sheetBtn();
}

// ---------- ファイル表示 ----------
let vText = '', vPath = '';
// このファイルがどの補題についてのものか（呼び出しの対象・形式化報告・証明ファイル・ファイル名から）
function lemmaForFile(p) {
  if (!S) return null;
  const c = S.calls.find(x => x.file === p); if (c && lemmaOf(c.target || c.slug)) return lemmaOf(c.target || c.slug);
  const r = S.reports.find(x => x.file === p); if (r && findNode(r.lemma)) return r.lemma;
  const l = S.ledger.find(x => x.proof_file === p); if (l) return l.id;
  return lemmaOf(p.split('/').pop());
}
async function openFile(p) {
  vPath = p; $('#vTitle').textContent = p; $('#vBody').innerHTML = '<div class="loading">読み込み中…</div>'; $('#viewer').hidden = false;
  const lid = lemmaForFile(p);
  $('#vActs').innerHTML = lid ? `<button class="btn sm" data-node="${esc(lid)}">${esc(lid)} の詳細</button><button class="btn sm" data-mapgo="${esc(lid)}">マップで表示</button>` : '';
  const r = await fetch(STATIC ? 'files/' + p.split('/').map(encodeURIComponent).join('/') : '/api/file?p=' + encodeURIComponent(p), { cache: 'no-cache' });
  vText = r.ok ? await r.text() : '読み込めませんでした: ' + r.status;
  showFile();
}
function showFile() {
  const body = $('#vBody');
  if ($('#vRaw').checked) { body.innerHTML = '<pre>' + esc(vText) + '</pre>'; return; }
  if (vPath.endsWith('.json')) {
    let j; try { j = JSON.parse(vText); } catch { body.innerHTML = '<pre>' + esc(vText) + '</pre>'; return; }
    body.innerHTML = '<div class="md">' + jsonView(j) + '</div>';
  } else body.innerHTML = '<div class="md">' + md(vText) + '</div>';
  enrich(body);
}
function jsonView(v, depth = 0) {
  if (v == null) return '<span class="muted">null</span>';
  if (typeof v === 'string') return v.length > 80 || v.includes('\n') ? '<div>' + md(v) + '</div>' : esc(v);
  if (typeof v !== 'object') return esc(String(v));
  if (Array.isArray(v)) return v.length ? '<ol style="padding-left:20px">' + v.map(x => '<li>' + jsonView(x, depth + 1) + '</li>').join('') + '</ol>' : '<span class="muted">[]</span>';
  return '<div style="' + (depth ? 'padding-left:12px;border-left:2px solid var(--grid)' : '') + '">' + Object.entries(v).map(([k, x]) => `<div style="margin:5px 0"><span class="jv-k">${esc(k)}</span>：${jsonView(x, depth + 1)}</div>`).join('') + '</div>';
}

// ---------- 検索（Ctrl+K） ----------
let palItems = [], palSel = 0;
function openPalette() { $('#palette').hidden = false; const i = $('#palInput'); i.value = ''; palSearch(); i.focus(); }
function closePalette() { $('#palette').hidden = true; }
function palSearch() {
  const q = $('#palInput').value.trim().toLowerCase();
  const items = [];
  if (S) {
    for (const n of S.graph.nodes) {
      const d = describe(n.id), hay = (n.id + ' ' + n.label + ' ' + plain(d)).toLowerCase();
      if (!q || hay.includes(q)) items.push({ g: KNAME[n.kind], k: n.kind, t: n.label, d: plain(d).slice(0, 90), act: () => openNode(n.id), rank: n.id.toLowerCase().startsWith(q) ? 0 : 1 });
    }
    for (const t of (S.graph.terms || [])) if (q && (t.label + ' ' + plain(t.def)).toLowerCase().includes(q)) items.push({ g: '用語', t: t.label, d: plain(t.def).slice(0, 90), act: () => openTerm(t.id), rank: t.label.toLowerCase().includes(q) ? 1 : 2 });
    for (const c of [...S.calls].reverse()) { const hay = `#${c.n} ${c.role} ${c.target} ${c.slug}`.toLowerCase(); if (q && hay.includes(q)) items.push({ g: '呼び出し', t: `#${c.n} ${c.role}`, d: `${c.target || c.slug}・${fmtAgo(c.mtime)}`, act: () => openFile(c.file), rank: 2 }); }
    const fl = [...S.topFiles, ...S.rounds.flatMap(r => r.files), ...S.literature.map(l => l.file)];
    for (const f of fl) if (q && f.toLowerCase().includes(q)) items.push({ g: 'ファイル', t: f.split('/').pop(), d: f, act: () => openFile(f), rank: 3 });
    for (const [k, v] of TABS) if (!q || v.includes(q)) items.push({ g: '画面', t: v, d: 'タブを開く', act: () => setTab(k), rank: q ? 0 : 4 });
  }
  const order = ['画面', '主問題', '定義（SPEC）', '派生概念', '用語', '補題', '行き止まり', '呼び出し', 'ファイル'];
  items.sort((a, b) => a.rank - b.rank || order.indexOf(a.g) - order.indexOf(b.g));
  palItems = items.slice(0, 40); palSel = 0; drawPal();
}
function drawPal() {
  let g = '', h = '';
  palItems.forEach((it, i) => {
    if (it.g !== g) { g = it.g; h += `<div class="pal-g">${esc(g)}</div>`; }
    h += `<div class="pal-i ${i === palSel ? 'sel' : ''}" data-pi="${i}"><i class="kd${it.k ? '' : ' none'}" ${it.k ? `data-k="${it.k}"` : ''}></i><b>${esc(it.t)}</b><span>${esc(it.d)}</span></div>`;
  });
  $('#palList').innerHTML = h || '<div class="empty" style="padding:16px">見つかりません</div>';
  const s = $('#palList .sel'); if (s) s.scrollIntoView({ block: 'nearest' });
}
$('#palInput').addEventListener('input', palSearch);
$('#palInput').addEventListener('keydown', e => {
  if (e.key === 'ArrowDown' || e.key === 'ArrowUp') { e.preventDefault(); palSel = Math.max(0, Math.min(palItems.length - 1, palSel + (e.key === 'ArrowDown' ? 1 : -1))); drawPal(); }
  else if (e.key === 'Enter') { const it = palItems[palSel]; if (it) { closePalette(); it.act(); } }
  else if (e.key === 'Escape') closePalette();
});
$('#palList').addEventListener('click', e => { const i = e.target.closest('[data-pi]'); if (i) { const it = palItems[Number(i.dataset.pi)]; closePalette(); it.act(); } });
$('#palette').addEventListener('click', e => { if (e.target.id === 'palette') closePalette(); });

// ---------- 通知 ----------
function toast({ title, body, node, file, sticky }) {
  const el = document.createElement('div'); el.className = 'toast'; el.setAttribute('role', 'status');
  el.innerHTML = `<b>${esc(title)}</b>${body ? `<span>${esc(body)}</span>` : ''}`;
  const dismiss = () => { el.classList.add('out'); setTimeout(() => el.remove(), 220); };
  el.onclick = () => { if (node) openNode(node); else if (file) openFile(file); dismiss(); };
  $('#toasts').append(el);
  while ($('#toasts').children.length > 4) $('#toasts').firstElementChild.remove();
  if (!sticky) setTimeout(dismiss, 8000);
  if (notifyOn && document.hidden && 'Notification' in window && Notification.permission === 'granted') {
    try { const nt = new Notification('Strategy C：' + title, { body: body || '', tag: title }); nt.onclick = () => { window.focus(); el.onclick(); }; } catch (e) { }
  }
}
function diffEvents(a, b) {
  if (!a) return;
  const ids = new Set(a.ledger.map(l => l.id)), newL = b.ledger.filter(l => !ids.has(l.id));
  if (newL.length === 1) toast({ title: `新しい補題 ${newL[0].id}`, body: plain(newL[0].statement).slice(0, 80), node: newL[0].id });
  else if (newL.length > 1) toast({ title: `新しい補題が ${newL.length} 件`, body: `${newL[0].id} 〜 ${newL[newL.length - 1].id}（${newL[0].round}）`, node: newL[0].id });
  const was = new Map(a.ledger.map(l => [l.id, isVerified(l)]));
  for (const l of b.ledger) if (isVerified(l) && was.has(l.id) && !was.get(l.id)) toast({ title: `${l.id} が Lean で形式検証されました`, body: plain(l.statement).slice(0, 80), node: l.id });
  const dids = new Set(a.deadEnds.map(d => d.id)), newD = b.deadEnds.filter(d => !dids.has(d.id));
  if (newD.length) toast({ title: newD.length === 1 ? `行き止まり ${newD[0].id} を記録` : `行き止まりが ${newD.length} 件記録されました`, body: plain(newD[0].statement).slice(0, 80), node: newD[0].id });
  const rids = new Set(a.rounds.map(r => r.id));
  for (const r of b.rounds) if (!rids.has(r.id)) toast({ title: `ラウンド ${r.id} が始まりました`, body: plain(r.situation || '').slice(0, 80) });
  const wa = a.state.fields['人間を待っていること'], wb = b.state.fields['人間を待っていること'];
  if (wb && wb !== 'なし' && wb !== wa) toast({ title: '人間の対応待ちです', body: plain(wb).slice(0, 100), sticky: true });
  if (b.final.length > a.final.length) toast({ title: '最終成果物が出力されました', body: b.final.join('、'), file: b.final[0], sticky: true });
}

// ---------- タブ・入力・クリック ----------
function setTab(k) {
  if (k === tab) return;
  tab = k; localStorage.setItem('sc-tab', tab);
  render(); scrollTo(0, 0);
  if (drawerId) { if (tab === 'map') MapView.focus(drawerId); else renderDrawer(); }
}
function restoreInputs() { for (const k of Object.keys(ui)) { const el = document.getElementById(k); if (el) el.value = ui[k]; } }
document.addEventListener('input', e => {
  if (!(e.target.id in ui)) return;
  ui[e.target.id] = e.target.value;
  const id = e.target.id, pos = e.target.selectionStart;
  render();
  const el = document.getElementById(id); if (el) { el.focus(); if (pos != null && el.setSelectionRange) try { el.setSelectionRange(pos, pos); } catch { } }
});
document.addEventListener('toggle', e => {
  const d = e.target; if (!d.dataset || !d.dataset.id) return;
  if (d.open) { openSet.add(d.dataset.id); openSet.delete('closed-' + d.dataset.id); } else { openSet.delete(d.dataset.id); openSet.add('closed-' + d.dataset.id); }
  localStorage.setItem('sc-open', JSON.stringify([...openSet]));
}, true);
document.addEventListener('click', e => {
  const t = e.target.closest('[data-tab]'); if (t) { setTab(t.dataset.tab); return; }
  if (e.target.closest('[data-close]')) { closeDrawer(); return; }
  if (e.target.closest('[data-back]')) { const id = drawerHist.pop(); if (id) { if (tab === 'map') { MapView.focus(id); drawerHist.pop(); } else openNode(id, { noHist: true }); } return; }
  if (e.target.closest('[data-sheet]')) { document.body.classList.toggle('sheet-full'); sheetBtn(); return; }
  const inViewer = !!e.target.closest('#viewer');
  const mg = e.target.closest('[data-mapgo]'); if (mg) { const id = mg.dataset.mapgo; if (inViewer) $('#viewer').hidden = true; setTab('map'); MapView.focus(id); return; }
  // ファイル表示の中の補題リンク、行の中の補題リンクは、ファイルを開くより先に補題の詳細を開く
  const nl = e.target.closest('.nodelink, #viewer [data-node]'); if (nl) { if (inViewer) $('#viewer').hidden = true; openNode(nl.dataset.node); return; }
  const o = e.target.closest('[data-open]'); if (o) { openFile(o.dataset.open); return; }
  const nd = e.target.closest('[data-node]'); if (nd && !e.target.closest('a')) { openNode(nd.dataset.node); return; }
  const x = e.target.closest('.stmt'); if (x && !x.closest('tr[data-node]')) x.classList.toggle('open');
});
$('#ticker').addEventListener('click', () => { const c = S && S.calls[S.calls.length - 1]; if (c) openFile(c.file); });
$('#btnSearch').addEventListener('click', openPalette);
$('#vRaw').addEventListener('change', showFile);
$('#vClose').addEventListener('click', () => $('#viewer').hidden = true);
$('#viewer').addEventListener('click', e => { if (e.target.id === 'viewer') $('#viewer').hidden = true; });

// ---------- スマホで開く（QR コード） ----------
function loadScript(src) { return new Promise((ok, ng) => { const s = document.createElement('script'); s.src = src; s.onload = ok; s.onerror = ng; document.head.append(s); }); }
async function checkShare() { // このパソコンで開いているときだけボタンを出す
  if (STATIC) { setTopVar(); return; }
  try { const r = await fetch('/api/share', { cache: 'no-store' }); $('#btnShare').hidden = !r.ok; } catch (e) { }
  setTopVar();
}
async function openShare(sel = 0) {
  $('#share').hidden = false;
  const b = $('#shBody');
  let info = null;
  try { const r = await fetch('/api/share', { cache: 'no-store' }); if (r.ok) info = await r.json(); } catch (e) { }
  if (!info) { b.innerHTML = '<p>情報を取得できませんでした。</p>'; return; }
  if (!info.lan) {
    b.innerHTML = `<p>いまは、このパソコンからだけ開ける設定で動いています。スマホからも見るには、モニターを止めてから次のコマンドで起動し直してください。</p><pre class="sh-cmd">&amp; "${esc(info.script)}" -Lan</pre>`;
    return;
  }
  if (!info.urls.length) { b.innerHTML = '<p>ネットワークに接続されていないようです。Wi-Fi を確認してください。</p>'; return; }
  sel = Math.min(sel, info.urls.length - 1);
  const u = info.urls[sel];
  b.innerHTML = `<p>スマホのカメラでこの QR コードを読み取ると開きます。${u.public ? '外出先のモバイル回線からでも開けます（このパソコンとモニターが動いている間だけ）。' : 'スマホはこのパソコンと同じ Wi-Fi につないでください。'}</p>
    ${info.urls.length > 1 ? `<select id="shSel" aria-label="接続先">${info.urls.map((x, i) => `<option value="${i}" ${i === sel ? 'selected' : ''}>${esc(x.name)}（${esc(x.address)}）</option>`).join('')}</select>` : ''}
    <div class="qr" id="shQr">QR コードを作成中…</div>
    <div class="sh-url"><code>${esc(u.url)}</code><button class="btn sm" id="shCopy">コピー</button></div>
    <p class="small muted">この URL にはアクセスキーが入っています。知っている人は${u.public ? 'インターネットのどこからでも' : '同じネットワークから'}見られるので、他の人には送らないでください。キーを作り直すには <code>-NewKey</code> を付けて起動し直します。</p>`;
  const s = $('#shSel'); if (s) s.onchange = () => openShare(Number(s.value));
  $('#shCopy').onclick = async () => { try { await navigator.clipboard.writeText(u.url); $('#shCopy').textContent = 'コピーしました'; } catch (e) { } };
  try {
    if (!window.qrcode) await loadScript('https://cdn.jsdelivr.net/npm/qrcode-generator@1.4.4/qrcode.js');
    const q = qrcode(0, 'M'); q.addData(u.url); q.make();
    $('#shQr').innerHTML = q.createSvgTag({ cellSize: 4, margin: 0, scalable: true });
  } catch (e) { $('#shQr').textContent = 'QR コードを作れませんでした（作成にはインターネット接続が必要です）。下の URL をスマホで開いてください。'; }
}
$('#btnShare').addEventListener('click', () => openShare());
$('#shClose').addEventListener('click', () => { $('#share').hidden = true; });
$('#share').addEventListener('click', e => { if (e.target.id === 'share') $('#share').hidden = true; });

// 表示テーマ（自動＝OS に合わせる）
const THEMES = ['auto', 'light', 'dark'];
function applyTheme(t) {
  if (t === 'auto') delete document.documentElement.dataset.theme; else document.documentElement.dataset.theme = t;
  $('#selTheme').value = t;
  if (window.MapView) MapView.refreshTheme();
}
let theme = localStorage.getItem('sc-theme'); if (!THEMES.includes(theme)) theme = 'auto';
applyTheme(theme);
$('#selTheme').addEventListener('change', e => { theme = e.target.value; localStorage.setItem('sc-theme', theme); applyTheme(theme); });

// デスクトップ通知
function notifyUI() {
  $('#chkNotify').checked = notifyOn;
  $('#notifyLabel').title = notifyOn ? 'デスクトップ通知：オン（このタブが裏にあるとき、新しい補題・形式検証・対応待ちを知らせます）' : 'デスクトップ通知：オフ';
}
$('#chkNotify').addEventListener('change', async (e) => {
  const on = e.target.checked;
  if (on && 'Notification' in window && Notification.permission !== 'granted') {
    const p = await Notification.requestPermission();
    if (p !== 'granted') { notifyOn = false; notifyUI(); toast({ title: '通知が許可されませんでした', body: 'ブラウザの設定で許可すると使えます' }); return; }
  }
  notifyOn = on; localStorage.setItem('sc-notify', notifyOn ? '1' : '0'); notifyUI();
});
notifyUI();
if (!window.isSecureContext || !('Notification' in window)) $('#notifyLabel').hidden = true; // スマホから LAN で開いたときは使えない

document.addEventListener('keydown', e => {
  const typing = e.target.closest && e.target.closest('input, textarea, select');
  if ((e.ctrlKey || e.metaKey) && e.key.toLowerCase() === 'k') { e.preventDefault(); $('#palette').hidden ? openPalette() : closePalette(); return; }
  if (e.key === 'Escape') {
    if (!$('#palette').hidden) return closePalette();
    if (!$('#viewer').hidden) { $('#viewer').hidden = true; return; }
    if (!$('#share').hidden) { $('#share').hidden = true; return; }
    if (typing) { e.target.blur(); return; }
    if (drawerId) { closeDrawer(); return; }
  }
  if (typing || !$('#palette').hidden || !$('#viewer').hidden || !$('#share').hidden || e.ctrlKey || e.metaKey || e.altKey) return;
  if (/^[1-9]$/.test(e.key) && TABS[Number(e.key) - 1]) { setTab(TABS[Number(e.key) - 1][0]); return; }
  if (window.MapView && MapView.handleKey(e)) { e.preventDefault(); return; }
  if (e.key === '/') { e.preventDefault(); openPalette(); }
});
addEventListener('resize', setTopVar);

// ---------- 取得とリアルタイム更新 ----------
// 公開用の静的ページでは、サーバの代わりに書き出された state.json を定期的に読み直す
async function load() {
  try {
    const r = await fetch(STATIC ? 'state.json' : '/api/state', { cache: STATIC ? 'no-cache' : 'no-store' });
    if (!r.ok) throw new Error(r.status);
    const j = await r.json();
    const key = JSON.stringify({ ...j, now: 0, lastActivity: 0, graph: { ...j.graph, active: j.graph.active && j.graph.active.id } });
    const changed = key !== lastKey; lastKey = key;
    prev = S; S = j;
    if (changed) {
      diffEvents(prev, S);
      MapView.update(S.graph);
      render();
      if (drawerId) renderDrawer();
    } else header();
  } catch (e) { $('#liveText').textContent = STATIC ? 'データを読み込めません（再試行中）' : 'サーバに接続できません（再試行中）'; $('#dot').className = 'dot'; }
}
function connect() {
  if (STATIC) { document.addEventListener('visibilitychange', () => { if (!document.hidden) load(); }); return; }
  const es = new EventSource('/api/events');
  es.addEventListener('change', load);
  es.onerror = () => { $('#liveText').textContent = '再接続中…'; };
  es.onopen = () => load();
}
MapView.init($('#mapView'), {
  describe, plain,
  onSelect: (id) => { if (id) openNode(id, { fromMap: true }); else if (drawerId) closeDrawer(true); },
});
renderTabs(); setTopVar();
load(); connect(); checkShare();
setInterval(load, STATIC ? 60000 : 30000);
setInterval(() => { if (S) header(); }, 20000);
