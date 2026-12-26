// マップ: 定義・概念・補題・行き止まりのつながりを 3D の点と線で描く（依存ライブラリなし、Canvas 2D）
'use strict';
(function () {
  const KIND = {
    problem: { name: '主問題', short: '主問題', base: 9 },
    def: { name: '定義（SPEC）', short: '定義', base: 6 },
    concept: { name: '派生概念', short: '派生概念', base: 4.6 },
    lemma: { name: '補題', short: '補題', base: 3.1 },
    dead: { name: '行き止まり', short: '行き止まり', base: 3 },
  };
  // a: ふだんの濃さ, hot: 選んだ点につながる線の濃さ, len/k: 配置計算のばね
  const EDGE = {
    dep: { a: 0.45, w: 0.9, len: 50, k: 0.05, hot: 0.9, arrow: true, name: '依存（前提 → 結果）' },
    ref: { a: 0.3, w: 0.8, len: 80, k: 0.015, hot: 0.8, dash: [3, 3], name: '本文中の参照' },
    uses: { a: 0.05, w: 0.6, len: 150, k: 0.0025, hot: 0.55, arrow: true, name: '定義・概念の使用' },
    def: { a: 0.55, w: 1, len: 55, k: 0.05, hot: 0.9, arrow: true, name: '定義の組み立て' },
    goal: { a: 0.25, w: 0.8, len: 170, k: 0.004, hot: 0.75, dash: [1.5, 3], arrow: true, name: '主問題への重要経路' },
  };
  const TAU = Math.PI * 2, DEFAULT_DIST = 1250;
  const FONT = '"Segoe UI","Yu Gothic UI",Meiryo,system-ui,sans-serif';

  let root, stage, canvas, ctx, W = 0, H = 0, DPR = 1, F = 600, C = {};
  let nodes = [], byId = new Map(), edges = [], adj = new Map();
  const cam = { yaw: 0.7, pitch: -0.42, dist: DEFAULT_DIST, tx: 0, ty: 0, tz: 0 };
  let flight = null, follow = false, hover = null, selected = null, activeId = null, activeFresh = false;
  let alpha = 1, autoRotate = localStorage.getItem('sc-map-rotate') === '1', lastInteract = 0, drag = null;
  let flowing = false, now = 0; // 選んだ点の関係線に光を流している間は描き続ける
  let visible = false, raf = 0, lastT = 0, maxRi = 1, viewRi = Infinity, playing = null, fitted = false, lastGraph = null;
  const births = new Map(); // id -> 現れた時刻（少しずつ表示する）
  let recDPR = 0, sizeCap = 1; // 動画書き出し用（MapView.record）。ふだんは使わない
  const filt = loadFilt();
  let hooks = { onSelect: () => { }, describe: () => '', plain: (s) => String(s || '') };
  const $ = (s) => root.querySelector(s);
  const esc = (s) => String(s ?? '').replace(/[&<>"']/g, c => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' }[c]));
  const rgba = (c, a) => `rgba(${c[0]},${c[1]},${c[2]},${a})`;
  const clamp = (v, a, b) => Math.max(a, Math.min(b, v));
  const ease = (t) => t < 0.5 ? 4 * t * t * t : 1 - Math.pow(-2 * t + 2, 3) / 2;

  function loadFilt() {
    const d = { kinds: { problem: 1, def: 1, concept: 1, lemma: 1, dead: 1 }, edges: { dep: 1, ref: 1, uses: 1, def: 1, goal: 1 }, verifiedOnly: 0 };
    try {
      const s = JSON.parse(localStorage.getItem('sc-map-filt') || 'null');
      if (s) { Object.assign(d.kinds, s.kinds); Object.assign(d.edges, s.edges); d.verifiedOnly = s.verifiedOnly ? 1 : 0; }
    } catch (e) { }
    d.kinds.problem = 1;
    return d;
  }
  const saveFilt = () => localStorage.setItem('sc-map-filt', JSON.stringify(filt));

  // 色は CSS 変数から読む（ライト／ダークに合わせる）
  function readTheme() {
    const cs = getComputedStyle(document.documentElement);
    const hex = (name, fb) => { const m = /^#([0-9a-f]{6})$/i.exec(cs.getPropertyValue(name).trim()); if (!m) return fb; const v = parseInt(m[1], 16); return [v >> 16 & 255, v >> 8 & 255, v & 255]; };
    C = {
      bg: hex('--map-bg', [255, 255, 255]), ink: hex('--ink', [29, 29, 29]), muted: hex('--ink-3', [140, 140, 140]), edge: hex('--map-edge', [95, 95, 95]),
      problem: hex('--k-problem', [29, 29, 29]), def: hex('--k-def', [0, 184, 148]), lemma: hex('--k-lemma', [37, 125, 224]), dead: hex('--k-dead', [244, 114, 48]), verified: hex('--k-verified', [10, 172, 35]), accent: hex('--accent', [11, 99, 197]),
    };
    C.concept = C.def;
    kick();
  }

  // ---------- 初期化 ----------
  function init(container, h) {
    root = container; hooks = Object.assign(hooks, h || {});
    root.innerHTML = `
      <div class="m-bar">
        <div class="m-search"><input id="mSearch" type="search" placeholder="補題・定義を検索" title="検索（/）" autocomplete="off"><div class="m-sug" id="mSug"></div></div>
        <div class="m-kinds" id="mKinds"></div>
        <span class="m-sp"></span>
        <div class="m-tools">
          <details class="m-menu" id="mMenu"><summary class="btn">表示設定</summary>
            <div class="m-pop"><div class="m-pop-h" id="mKindsH" hidden>表示する種類</div><div class="m-pop-h">表示する関係線</div><div id="mEdges"></div><hr>
              <label class="m-chk"><input type="checkbox" id="mVer">Lean で検証済みの補題だけ表示</label></div></details>
          <button class="btn" id="mReset" title="全体を表示（R）">全体表示</button>
          <button class="btn" id="mRotate" title="自動回転（Space）" aria-pressed="false">自動回転</button>
          <button class="btn" id="mFull" title="全画面（F）">全画面</button>
          <button class="btn" id="mHelp" title="操作方法（?）" aria-pressed="false">操作方法</button>
        </div>
      </div>
      <div class="m-stage">
        <canvas class="m-canvas"></canvas>
        <div class="m-legend" id="mLegend"></div>
        <div class="m-help" id="mHelpBox" hidden></div>
        <div class="m-tip" id="mTip"></div>
      </div>
      <div class="m-status">
        <button class="btn sm" id="mPlay" title="ラウンドごとの増え方を再生" aria-pressed="false">再生</button>
        <span>ラウンド</span><input type="range" id="mRound" min="0" step="1" aria-label="表示するラウンド"><span class="m-rlabel" id="mRLabel">すべて</span>
        <span class="m-sp"></span>
        <span class="m-info" id="mInfo"></span>
      </div>`;
    stage = $('.m-stage'); canvas = $('.m-canvas'); ctx = canvas.getContext('2d');
    readTheme(); buildKinds(); buildEdges(); buildLegend(); buildHelp(); bind();
    small.addEventListener('change', placeKinds); placeKinds();
    new ResizeObserver(resize).observe(stage);
    matchMedia('(prefers-color-scheme: dark)').addEventListener('change', readTheme);
    resize();
  }
  function resize() {
    const r = stage.getBoundingClientRect(); W = r.width; H = r.height; DPR = recDPR || Math.min(2, window.devicePixelRatio || 1);
    canvas.width = Math.max(1, Math.round(W * DPR)); canvas.height = Math.max(1, Math.round(H * DPR));
    canvas.style.width = W + 'px'; canvas.style.height = H + 'px';
    F = Math.min(W, H) * 0.95;
    kick();
  }

  // ---------- データ更新 ----------
  const shellR = (n) => n.kind === 'problem' ? 0 : n.kind === 'def' ? 80 : n.kind === 'concept' ? 165 : 210 + 72 * (Math.min(n.ri, 12) - 1) + (n.kind === 'dead' ? 34 : 0);
  function update(graph) {
    if (!graph) return;
    const fresh = !nodes.length, old = byId;
    byId = new Map(); nodes = [];
    for (const g of graph.nodes) {
      let n = old.get(g.id);
      if (n) Object.assign(n, g);
      else {
        n = Object.assign({ vx: 0, vy: 0, vz: 0 }, g);
        if (!fresh) { n.isNew = true; births.set(n.id, performance.now()); }
      }
      byId.set(n.id, n); nodes.push(n);
    }
    edges = graph.edges.filter(e => byId.has(e.from) && byId.has(e.to)).map(e => ({ ...e, a: byId.get(e.from), b: byId.get(e.to) }));
    adj = new Map(nodes.map(n => [n.id, new Set()]));
    for (const e of edges) { adj.get(e.from).add(e.to); adj.get(e.to).add(e.from); }
    // ばねの力は線の本数だけ足し合わされ、線が集まる点では配置計算が発散するので、本数が多い点の線は弱める
    const deg = new Map();
    for (const e of edges) { deg.set(e.from, (deg.get(e.from) || 0) + 1); deg.set(e.to, (deg.get(e.to) || 0) + 1); }
    for (const e of edges) e.soft = 1 / Math.max(1, Math.max(deg.get(e.from), deg.get(e.to)) / 16);
    for (const n of nodes) {
      const out = edges.filter(e => e.a === n && (e.type === 'dep' || e.type === 'uses' || e.type === 'def')).length;
      n.r = KIND[n.kind].base + (n.kind === 'lemma' ? Math.sqrt(out) * 1.5 : n.kind === 'def' ? Math.sqrt(out) * 0.45 : n.kind === 'concept' ? Math.sqrt(out) * 0.6 : 0);
    }
    for (const n of nodes) if (n.x === undefined) place(n);
    maxRi = Math.max(1, ...nodes.map(n => n.ri < 99 ? n.ri : 0));
    const sl = $('#mRound'); sl.max = maxRi; if (viewRi === Infinity) sl.value = maxRi;
    activeId = graph.active && graph.active.id && byId.has(graph.active.id) ? graph.active.id : null;
    activeFresh = !!(graph.active && Date.now() - graph.active.mtime < 30 * 60 * 1000);
    if (fresh) {
      for (let i = 0; i < 420; i++) { alpha = Math.max(0.02, 1 - i / 420); tick(); }
      alpha = 0.05; if (W > 0) { cam.dist = fitDist(); fitted = true; }
    } else alpha = Math.max(alpha, nodes.some(n => n.isNew) ? 0.3 : 0.04);
    for (const n of nodes) n.isNew = false;
    if (selected) selected = byId.get(selected.id) || null;
    if (hover) hover = byId.get(hover.id) || null;
    renderInfo(graph);
    kick();
  }
  function place(n) {
    const nb = [...(adj.get(n.id) || [])].map(id => byId.get(id)).filter(m => m && m.x !== undefined && m.kind !== 'def' && m.kind !== 'concept');
    if (nb.length) {
      const c = nb.reduce((a, m) => [a[0] + m.x, a[1] + m.y, a[2] + m.z], [0, 0, 0]).map(v => v / nb.length);
      n.x = c[0] + rnd(30); n.y = c[1] + rnd(30); n.z = c[2] + rnd(30);
    } else {
      const R = shellR(n) || 1, th = Math.random() * TAU, ph = (Math.random() - 0.5) * 0.9;
      n.x = R * Math.cos(th) * Math.cos(ph); n.y = R * Math.sin(ph); n.z = R * Math.sin(th) * Math.cos(ph);
    }
  }
  const rnd = (s) => (Math.random() - 0.5) * 2 * s;

  // ---------- 配置の計算（力学モデル） ----------
  function tick() {
    if (alpha < 0.003) return;
    const N = nodes.length;
    for (let i = 0; i < N; i++) {
      const a = nodes[i];
      for (let j = i + 1; j < N; j++) {
        const b = nodes[j]; let dx = a.x - b.x, dy = a.y - b.y, dz = a.z - b.z;
        const d2 = dx * dx + dy * dy + dz * dz + 30;
        if (d2 > 160000) continue;
        const f = 4200 * alpha / d2, d = Math.sqrt(d2);
        dx *= f / d; dy *= f / d; dz *= f / d;
        a.vx += dx; a.vy += dy; a.vz += dz; b.vx -= dx; b.vy -= dy; b.vz -= dz;
      }
    }
    for (const e of edges) {
      const s = EDGE[e.type], a = e.a, b = e.b;
      const dx = b.x - a.x, dy = b.y - a.y, dz = b.z - a.z, d = Math.sqrt(dx * dx + dy * dy + dz * dz) || 1;
      const f = (d - s.len) / d * s.k * e.soft * alpha;
      const wa = a.kind === 'problem' || a.kind === 'def' ? 0.15 : 1, wb = b.kind === 'problem' || b.kind === 'def' ? 0.15 : 1;
      a.vx += dx * f * wa; a.vy += dy * f * wa; a.vz += dz * f * wa; b.vx -= dx * f * wb; b.vy -= dy * f * wb; b.vz -= dz * f * wb;
    }
    for (const n of nodes) {
      if (n.kind === 'problem') { n.x = n.y = n.z = 0; n.vx = n.vy = n.vz = 0; continue; }
      const r = Math.sqrt(n.x * n.x + n.y * n.y + n.z * n.z) || 1, R = shellR(n);
      const f = (R - r) / r * 0.08 * alpha;
      n.vx += n.x * f; n.vy += n.y * f; n.vz += n.z * f;
      if (n.kind !== 'def') n.vy -= n.y * 0.012 * alpha; // 全体を少し平たくして見通しをよくする
      n.vx *= 0.58; n.vy *= 0.58; n.vz *= 0.58;
      n.x += n.vx; n.y += n.vy; n.z += n.vz;
    }
    alpha *= 0.992;
  }

  // ---------- 投影 ----------
  function project(x, y, z) {
    x -= cam.tx; y -= cam.ty; z -= cam.tz;
    const cy = Math.cos(cam.yaw), sy = Math.sin(cam.yaw), cp = Math.cos(cam.pitch), sp = Math.sin(cam.pitch);
    const x1 = x * cy - z * sy, z1 = x * sy + z * cy;
    const y2 = y * cp - z1 * sp, z2 = y * sp + z1 * cp;
    const zz = z2 + cam.dist;
    if (zz < 25) return null;
    const s = F / zz;
    return { x: W / 2 + x1 * s, y: H / 2 + y2 * s, s, zz };
  }
  const isShown = (n) => filt.kinds[n.kind] && n.ri <= viewRi && !(filt.verifiedOnly && n.kind === 'lemma' && !n.verified);

  // ---------- 描画（変化があるときだけ再描画する） ----------
  function frame(t) {
    raf = 0;
    if (!visible || document.hidden || !W) return;
    const dt = Math.min(50, t - (lastT || t)); lastT = t;
    tick();
    if (flight) {
      const k = Math.min(1, (t - flight.t0) / flight.dur), e = ease(k), g = flight.to();
      for (const key of ['tx', 'ty', 'tz', 'dist']) cam[key] = flight.from[key] + (g[key] - flight.from[key]) * e;
      if (k >= 1) flight = null;
    } else if (selected && follow) { // 選んだ点が動いたらカメラもゆっくり追う
      cam.tx += (selected.x - cam.tx) * 0.08; cam.ty += (selected.y - cam.ty) * 0.08; cam.tz += (selected.z - cam.tz) * 0.08;
    }
    if (autoRotate && !drag && !playing && t - lastInteract > 3000) cam.yaw += 0.00005 * dt;
    draw(t);
    const chasing = selected && follow && Math.abs(selected.x - cam.tx) + Math.abs(selected.y - cam.ty) + Math.abs(selected.z - cam.tz) > 0.5;
    if (alpha >= 0.003 || flight || drag || births.size || playing || autoRotate || chasing || flowing) { lastT = t; raf = requestAnimationFrame(frame); }
    else lastT = 0;
  }
  function kick() { if (visible && !raf && ctx) raf = requestAnimationFrame(frame); }

  function edgeColor(e) {
    if (e.a.kind === 'dead' || e.b.kind === 'dead') return C.dead;
    if (e.type === 'uses' || e.type === 'def') return C.def;
    if (e.type === 'goal') return C.ink;
    return C.edge;
  }
  function arrow(a, b, off, col, al) {
    const dx = b.x - a.x, dy = b.y - a.y, d = Math.hypot(dx, dy);
    if (d < off + 10) return;
    const ux = dx / d, uy = dy / d, x = b.x - ux * off, y = b.y - uy * off;
    ctx.fillStyle = rgba(col, al);
    ctx.beginPath(); ctx.moveTo(x, y);
    ctx.lineTo(x - ux * 7 - uy * 3.2, y - uy * 7 + ux * 3.2);
    ctx.lineTo(x - ux * 7 + uy * 3.2, y - uy * 7 - ux * 3.2);
    ctx.closePath(); ctx.fill();
  }
  // 矢印の向き（a → b）に、短い光を一定の速さで流す。
  // 進み具合は 3D 空間の線の上で持つので、拡大・回転しても速さが飛んだり逆に走ったりしない
  const phases = new Map(); // 線ごとの進み具合（データ更新で線を作り直しても引き継ぐ）
  let lastDrawT = 0, drawDt = 0;
  function flow(e, off0, off1, col, al, lw = 3, peak = 1) {
    const a = e.a.p, b = e.b.p;
    const Lw = Math.hypot(e.b.x - e.a.x, e.b.y - e.a.y, e.b.z - e.a.z) || 1; // 3D での長さ
    const tf = Math.min(60 / Lw, 0.7); // 光の尾の長さ（線全体に対する割合）
    const key = e.from + '>' + e.to + '>' + e.type;
    let ph = phases.get(key); if (ph === undefined) ph = Math.random() * (1 + tf);
    ph = (ph + drawDt * 0.07 / Lw) % (1 + tf); // 3D 空間で 0.07 / ms
    phases.set(key, ph);
    const dx = b.x - a.x, dy = b.y - a.y, d = Math.hypot(dx, dy);
    if (d - off0 - off1 < 12) return;
    // 光の頭と尾は 3D の線上の点として投影する（遠近があっても線上の順序は保たれる）
    const P = (q) => project(e.a.x + (e.b.x - e.a.x) * q, e.a.y + (e.b.y - e.a.y) * q, e.a.z + (e.b.z - e.a.z) * q);
    const h = P(ph), tl = P(ph - tf); if (!h || !tl) return;
    const ux = dx / d, uy = dy / d, along = (pt) => (pt.x - a.x) * ux + (pt.y - a.y) * uy;
    const sh = along(h), st = along(tl), p0 = Math.max(off0, st), p1 = Math.min(d - off1, sh); // 点と矢印に重なる部分は描かない
    if (p1 - p0 < 1) return;
    const at = (q) => [a.x + ux * q, a.y + uy * q];
    const [x0, y0] = at(p0), [x1, y1] = at(p1);
    const g = ctx.createLinearGradient(tl.x, tl.y, h.x, h.y);
    // 暗い背景では白に寄せて明るく、明るい背景では線の色をそのまま濃く
    const dark = C.bg[0] + C.bg[1] + C.bg[2] < 384, hi = dark ? col.map(v => Math.round(v + (255 - v) * 0.6)) : col;
    g.addColorStop(0, rgba(hi, 0)); g.addColorStop(0.7, rgba(hi, 0.55 * peak)); g.addColorStop(1, rgba(hi, peak));
    ctx.strokeStyle = g; ctx.lineWidth = lw;
    ctx.beginPath(); ctx.moveTo(x0, y0); ctx.lineTo(x1, y1); ctx.stroke();
  }

  function draw(t) {
    const c = ctx;
    drawDt = clamp(t - (lastDrawT || t), 0, 50); lastDrawT = t;
    c.setTransform(DPR, 0, 0, DPR, 0, 0);
    c.fillStyle = rgba(C.bg, 1); c.fillRect(0, 0, W, H);
    const focus = selected || hover;
    const near = focus ? adj.get(focus.id) || new Set() : null;
    for (const [id, t0] of births) if (t - t0 > 3000) births.delete(id);
    for (const n of nodes) {
      n.p = isShown(n) ? project(n.x, n.y, n.z) : null;
      if (!n.p) continue;
      n.fade = clamp(1.35 - n.p.zz / (cam.dist * 1.6), 0.3, 1); // 奥ほど淡く
      n.dim = focus && n !== focus && !near.has(n.id) ? 0.15 : 1;
      const born = births.get(n.id);
      n.bk = born ? clamp((t - born) / 900, 0, 1) : 1;
      n.size = clamp(n.r * n.p.s * 1.05, 1.6, (n.kind === 'problem' ? 16 : 13) * sizeCap);
      if (n.dim < 1) n.size = Math.min(n.size, 6);
    }
    // 関係線
    c.lineCap = 'round';
    const hot = [], bg = [];
    for (const e of edges) {
      if (!filt.edges[e.type]) continue;
      const a = e.a.p, b = e.b.p; if (!a || !b) continue;
      if (focus && (e.a === focus || e.b === focus)) { hot.push(e); continue; }
      const S = EDGE[e.type];
      let al = S.a * Math.min(e.a.fade, e.b.fade) * Math.min(e.a.bk, e.b.bk);
      if (focus) al *= 0.15;
      if (al < 0.008) continue;
      c.strokeStyle = rgba(edgeColor(e), al); c.lineWidth = S.w;
      c.setLineDash(S.dash || []);
      c.beginPath(); c.moveTo(a.x, a.y); c.lineTo(b.x, b.y); c.stroke();
      if (S.arrow && !focus && al >= 0.12) bg.push([e, al]); // 薄すぎる線（定義・概念の使用など）には流さない
    }
    c.setLineDash([]);
    for (const [e, al] of bg) flow(e, e.a.size + 1, e.b.size + 2, edgeColor(e), al, 1.5, Math.min(0.8, al * 1.2 + 0.1));
    for (const e of hot) { // 選んだ点につながる線は濃く、向きを矢印で示す
      const a = e.a.p, b = e.b.p, S = EDGE[e.type], col = edgeColor(e), al = S.hot * Math.min(e.a.bk, e.b.bk);
      c.strokeStyle = rgba(col, al); c.lineWidth = 1.4; c.setLineDash(S.dash || []);
      c.beginPath(); c.moveTo(a.x, a.y); c.lineTo(b.x, b.y); c.stroke(); c.setLineDash([]);
      if (S.arrow) { flow(e, e.a.size + 1, e.b.size + 10, col, al); arrow(a, b, e.b.size + 3, col, al); }
    }
    flowing = bg.length > 0 || hot.some(e => EDGE[e.type].arrow) || (activeFresh && activeId && byId.get(activeId) && byId.get(activeId).p);
    now = t;
    // 点（奥から手前へ）
    const vis = nodes.filter(n => n.p).sort((a, b) => b.p.zz - a.p.zz);
    for (const n of vis) drawNode(n);
    drawLabels(vis, focus, near);
  }

  function ring(x, y, r, col, w, dash) {
    const c = ctx;
    c.strokeStyle = col; c.lineWidth = w; c.setLineDash(dash || []);
    c.beginPath(); c.arc(x, y, r, 0, TAU); c.stroke(); c.setLineDash([]);
  }
  function drawNode(n) {
    const c = ctx, { x, y } = n.p, s = n.size, a = n.fade * n.dim * n.bk;
    if (a < 0.02) return;
    c.globalAlpha = a;
    c.beginPath();
    if (n.kind === 'concept') { const h = s * 0.88; c.rect(x - h, y - h, 2 * h, 2 * h); } // 派生概念は四角
    else c.arc(x, y, s, 0, TAU);
    c.fillStyle = rgba(C[n.kind], 1); c.fill();
    c.lineWidth = 1; c.strokeStyle = rgba(C.bg, 1); c.stroke(); // 重なった点の境目
    if (n.kind === 'lemma' && n.verified) ring(x, y, s + 2.5, rgba(C.verified, 1), 1.6);
    else if (n.kind === 'lemma' && n.deferred) ring(x, y, s + 2.5, rgba(C.muted, 1), 1, [2, 2]);
    c.globalAlpha = 1;
    if (n.id === activeId && activeFresh) { // 作業中：輪が光って点滅し、外へ広がる波を出す
      const dark = C.bg[0] + C.bg[1] + C.bg[2] < 384, hi = dark ? C.accent.map(v => Math.round(v + (255 - v) * 0.35)) : C.accent;
      const ph = (now % 1600) / 1600, pulse = 0.5 + 0.5 * Math.cos(ph * TAU);
      ring(x, y, s + 5, rgba(hi, 0.3 + 0.7 * pulse), 1.6 + 1.2 * pulse);
      ring(x, y, s + 5 + ph * 14, rgba(hi, 0.6 * (1 - ph)), 1.4);
    }
    if (n === selected) ring(x, y, s + 4.5, rgba(C.ink, 1), 2);
    else if (n === hover) ring(x, y, s + 4, rgba(C.ink, 0.5), 1);
  }

  function drawLabels(vis, focus, near) {
    const c = ctx, boxes = [], zoomed = cam.dist < 450;
    // 文字が多いとマップが見づらいので、ふだんは主問題・大きな定義だけ。寄ったとき・点を選んだときに増やす
    const bigDefs = new Set(vis.filter(n => n.kind === 'def').sort((a, b) => b.r - a.r).slice(0, 5));
    const limit = focus ? 30 : zoomed ? 14 : 6;
    let count = 0;
    const pr = (n) => n === selected ? 0 : n === hover ? 1 : n.id === activeId ? 2 : n.kind === 'problem' ? 3 : n.kind === 'def' ? 4 : focus && near.has(n.id) ? 5 : n.kind === 'concept' ? 6 : 7 + (10 - n.r);
    const cand = vis.filter(n => n.kind === 'problem' || (!focus && bigDefs.has(n)) || n === hover || n === selected || (n.id === activeId && activeFresh) || (focus && near.has(n.id)) || (zoomed && !focus && n.p.s > F / cam.dist * 1.15) || births.has(n.id))
      .sort((a, b) => pr(a) - pr(b));
    c.lineJoin = 'round'; c.textBaseline = 'middle';
    for (const n of cand) {
      if (count >= limit) break;
      if (n.dim < 1 && n !== focus) continue;
      if (n.bk < 0.3) continue;
      const strong = n.kind === 'problem' || n.kind === 'def' || n === selected;
      c.font = `${strong ? 600 : 400} ${n.kind === 'problem' ? 13.5 : 12}px ${FONT}`;
      let text = n.label;
      if (n.id === activeId && activeFresh) text += '（作業中）';
      const w = c.measureText(text).width, x = n.p.x + n.size + 6, y = n.p.y;
      const box = [x - 2, y - 8, x + w + 2, y + 8];
      if (boxes.some(b => box[0] < b[2] && box[2] > b[0] && box[1] < b[3] && box[3] > b[1])) continue;
      boxes.push(box); count++;
      const a = (n === focus || (near && near.has(n.id)) ? 1 : Math.max(0.55, n.fade)) * n.bk;
      c.strokeStyle = rgba(C.bg, 0.85 * a); c.lineWidth = 3.5; c.strokeText(text, x, y); // 線の上でも読めるよう縁取り
      c.fillStyle = rgba(C.ink, a); c.fillText(text, x, y);
    }
    c.textBaseline = 'alphabetic';
  }

  // ---------- 操作 ----------
  const ptrs = new Map();
  const small = matchMedia('(max-width: 640px), (max-height: 500px)');
  // スマホ（縦・横）では「種類」のチェックを表示設定メニューの中へ移して、ツールバーを 1 行に収める
  function placeKinds() {
    const k = $('#mKinds'), h = $('#mKindsH');
    if (small.matches) { if (h.nextElementSibling !== k) h.after(k); h.hidden = false; }
    else { const sp = $('.m-bar > .m-sp'); if (k.nextElementSibling !== sp) sp.before(k); h.hidden = true; }
  }
  function panBy(dx, dy) {
    const k = cam.dist / F, cy = Math.cos(cam.yaw), sy = Math.sin(cam.yaw), sp = Math.sin(cam.pitch), cp = Math.cos(cam.pitch);
    cam.tx -= (cy * dx - sy * sp * dy) * k; cam.ty -= (cp * dy) * k; cam.tz -= (-sy * dx - cy * sp * dy) * k;
    follow = false;
  }
  const mid = () => { const p = [...ptrs.values()]; return { x: (p[0].x + p[1].x) / 2, y: (p[0].y + p[1].y) / 2 }; };
  function bind() {
    canvas.addEventListener('pointerdown', e => {
      canvas.setPointerCapture(e.pointerId); ptrs.set(e.pointerId, { x: e.clientX, y: e.clientY });
      if (ptrs.size === 2) { const m = mid(); drag = { x: m.x, y: m.y, moved: 99, two: true, pinch: pinchDist(), dist0: cam.dist }; }
      else drag = { x: e.clientX, y: e.clientY, moved: 0, pan: e.button === 2 || e.shiftKey, touch: e.pointerType !== 'mouse' };
      lastInteract = performance.now(); flight = null; closeMenu(); kick();
    });
    canvas.addEventListener('pointermove', e => {
      if (ptrs.has(e.pointerId)) ptrs.set(e.pointerId, { x: e.clientX, y: e.clientY });
      if (!drag) { if (e.pointerType === 'mouse') hoverAt(e); return; }
      lastInteract = performance.now();
      if (drag.two && ptrs.size === 2) { // 2 本指: 拡大・縮小と移動
        const m = mid();
        cam.dist = clamp(drag.dist0 * drag.pinch / pinchDist(), 120, 3200);
        panBy(m.x - drag.x, m.y - drag.y); drag.x = m.x; drag.y = m.y;
        kick(); return;
      }
      const dx = e.clientX - drag.x, dy = e.clientY - drag.y; drag.x = e.clientX; drag.y = e.clientY; drag.moved += Math.abs(dx) + Math.abs(dy);
      if (drag.pan) panBy(dx, dy);
      else { cam.yaw -= dx * 0.0055; cam.pitch = clamp(cam.pitch - dy * 0.0055, -1.5, 1.5); }
      kick();
    });
    const up = e => {
      ptrs.delete(e.pointerId);
      if (drag && !drag.two && drag.moved < (drag.touch ? 10 : 5) && e.type === 'pointerup' && e.button !== 2) { const n = pick(e, drag.touch); n ? select(n.id, true) : clearSel(); }
      if (ptrs.size === 1) { const p = [...ptrs.values()][0]; drag = { x: p.x, y: p.y, moved: 99, touch: true }; } // 1 本指に戻ったら回転を続ける
      else if (!ptrs.size) drag = null;
      kick();
    };
    canvas.addEventListener('pointerup', up); canvas.addEventListener('pointercancel', up);
    canvas.addEventListener('pointerleave', () => { if (hover) { hover = null; kick(); } tipHide(); });
    canvas.addEventListener('dblclick', e => { if (!pick(e)) resetView(); });
    canvas.addEventListener('contextmenu', e => e.preventDefault());
    canvas.addEventListener('wheel', e => { e.preventDefault(); lastInteract = performance.now(); flight = null; cam.dist = clamp(cam.dist * Math.exp(e.deltaY * 0.0011), 120, 3200); kick(); }, { passive: false });

    const sl = $('#mRound');
    sl.addEventListener('input', () => { stopPlay(); setRound(Number(sl.value), true); });
    $('#mPlay').addEventListener('click', togglePlay);
    $('#mRotate').addEventListener('click', toggleRotate);
    $('#mReset').addEventListener('click', resetView);
    $('#mFull').addEventListener('click', toggleFull);
    $('#mHelp').addEventListener('click', toggleHelp);
    $('#mVer').addEventListener('change', e => { filt.verifiedOnly = e.target.checked ? 1 : 0; saveFilt(); if (selected && !isShown(selected)) clearSel(); renderInfo(); kick(); });
    $('#mRotate').setAttribute('aria-pressed', String(autoRotate));
    document.addEventListener('fullscreenchange', () => { $('#mFull').textContent = document.fullscreenElement ? '全画面を終了' : '全画面'; });
    document.addEventListener('pointerdown', e => { const m = $('#mMenu'); if (m.open && !m.contains(e.target)) m.open = false; });

    const inp = $('#mSearch'), sug = $('#mSug'); let sel = 0, items = [];
    const showSug = () => {
      const q = inp.value.trim().toLowerCase();
      if (!q) { sug.innerHTML = ''; sug.classList.remove('open'); return; }
      const order = { problem: 0, def: 1, concept: 2, lemma: 3, dead: 4 };
      items = nodes.map(n => ({ n, d: hooks.describe(n.id) || '' })).filter(o => (o.n.id + ' ' + o.n.label + ' ' + hooks.plain(o.d)).toLowerCase().includes(q))
        .sort((a, b) => (b.n.id.toLowerCase().startsWith(q) - a.n.id.toLowerCase().startsWith(q)) || order[a.n.kind] - order[b.n.kind]).slice(0, 8);
      sel = 0;
      sug.innerHTML = items.map((o, i) => `<div class="m-item ${i === sel ? 'sel' : ''}" data-i="${i}"><i class="kd" data-k="${o.n.kind}"></i><b>${esc(o.n.label)}</b><span class="m-d">${esc(hooks.plain(o.d).slice(0, 70))}</span></div>`).join('') || '<div class="m-item muted">見つかりません</div>';
      sug.classList.add('open');
    };
    const choose = (i) => { const o = items[i]; if (!o) return; inp.value = ''; showSug(); inp.blur(); select(o.n.id, true); };
    inp.addEventListener('input', showSug);
    inp.addEventListener('keydown', e => {
      if (e.key === 'ArrowDown' || e.key === 'ArrowUp') { e.preventDefault(); sel = clamp(sel + (e.key === 'ArrowDown' ? 1 : -1), 0, items.length - 1); [...sug.children].forEach((c, i) => c.classList.toggle('sel', i === sel)); }
      else if (e.key === 'Enter') choose(sel);
      else if (e.key === 'Escape') { inp.value = ''; showSug(); inp.blur(); }
    });
    inp.addEventListener('blur', () => setTimeout(() => sug.classList.remove('open'), 150));
    inp.addEventListener('focus', showSug);
    sug.addEventListener('mousedown', e => { const it = e.target.closest('[data-i]'); if (it) { e.preventDefault(); choose(Number(it.dataset.i)); } });
    document.addEventListener('visibilitychange', kick);
  }
  const pinchDist = () => { const p = [...ptrs.values()]; return p.length < 2 ? 1 : Math.hypot(p[0].x - p[1].x, p[0].y - p[1].y) || 1; };
  const closeMenu = () => { const m = $('#mMenu'); if (m) m.open = false; };
  function pick(e, touch) {
    const r = canvas.getBoundingClientRect(), mx = e.clientX - r.left, my = e.clientY - r.top;
    let best = null, bd = Infinity;
    for (const n of nodes) {
      if (!n.p) continue;
      const d = Math.hypot(n.p.x - mx, n.p.y - my), lim = touch ? Math.max(18, n.size + 10) : Math.max(8, n.size + 4);
      if (d < lim && d - n.size < bd) { bd = d - n.size; best = n; }
    }
    return best;
  }
  function hoverAt(e) {
    const n = pick(e);
    if (n !== hover) { hover = n; canvas.style.cursor = n ? 'pointer' : ''; kick(); }
    if (!n) return tipHide();
    const tip = $('#mTip'), d = hooks.plain(hooks.describe(n.id) || '');
    const sub = KIND[n.kind].name + (n.round && n.round !== 'R00' ? '・' + n.round : '') + (n.verified ? '・Lean 検証済み' : n.deferred ? '・形式化保留' : '');
    tip.innerHTML = `<div class="m-tiph"><i class="kd" data-k="${n.kind}"></i><b>${esc(n.label)}</b><span class="muted">${esc(sub)}</span></div>${d ? `<div class="m-tipb">${esc(d.slice(0, 160))}${d.length > 160 ? '…' : ''}</div>` : ''}<div class="m-tipf">つながり ${adj.get(n.id).size} 本・クリックで詳細</div>`;
    const r = stage.getBoundingClientRect();
    tip.style.display = 'block';
    tip.style.left = Math.max(6, Math.min(e.clientX - r.left + 14, W - tip.offsetWidth - 6)) + 'px';
    tip.style.top = Math.max(6, Math.min(e.clientY - r.top + 14, H - tip.offsetHeight - 6)) + 'px';
  }
  function tipHide() { const t = root && $('#mTip'); if (t) t.style.display = 'none'; }

  function select(id, fly) {
    const n = byId.get(id); if (!n) return;
    if (!isShown(n)) { filt.kinds[n.kind] = 1; filt.verifiedOnly = 0; saveFilt(); buildKinds(); $('#mVer').checked = false; setRound(maxRi, false); }
    selected = n; follow = true; tipHide();
    if (fly) flyTo(n);
    hooks.onSelect(id);
    kick();
  }
  function clearSel() { if (!selected) return; selected = null; hooks.onSelect(null); kick(); }
  function flyTo(n) {
    const from = { tx: cam.tx, ty: cam.ty, tz: cam.tz, dist: cam.dist };
    const dist = Math.min(cam.dist, n.kind === 'problem' ? 520 : 380);
    flight = { from, t0: performance.now(), dur: 700, to: () => ({ tx: n.x, ty: n.y, tz: n.z, dist }) };
  }
  function resetView() {
    selected = null; follow = false; hooks.onSelect(null);
    flight = { from: { ...cam }, t0: performance.now(), dur: 700, to: () => ({ tx: 0, ty: 0, tz: 0, dist: fitDist() }) };
    kick();
  }
  function fitDist() {
    const sh = nodes.filter(isShown); if (!sh.length || !W) return DEFAULT_DIST;
    const rs = sh.map(n => Math.hypot(n.x, n.y, n.z)).sort((a, b) => a - b);
    const R = rs[Math.floor(rs.length * 0.97)] || rs[rs.length - 1];
    return clamp(R * F / (Math.min(W, H * 1.55) * 0.42) + R * 0.3, 250, 3200);
  }
  function toggleRotate() { autoRotate = !autoRotate; localStorage.setItem('sc-map-rotate', autoRotate ? '1' : '0'); $('#mRotate').setAttribute('aria-pressed', String(autoRotate)); kick(); }
  function toggleFull() { if (document.fullscreenElement) document.exitFullscreen(); else if (root.requestFullscreen) root.requestFullscreen(); }
  function toggleHelp() { const b = $('#mHelpBox'); b.hidden = !b.hidden; $('#mHelp').setAttribute('aria-pressed', String(!b.hidden)); }

  function setRound(v, animate) {
    const prev = viewRi === Infinity ? maxRi : viewRi;
    viewRi = v >= maxRi ? Infinity : v;
    $('#mRound').value = Math.min(v, maxRi);
    $('#mRLabel').textContent = viewRi === Infinity ? 'すべて' : v === 0 ? '定義のみ' : `R${String(v).padStart(2, '0')} まで`;
    if (animate && v > prev) { const now = performance.now(); for (const n of nodes) if (n.ri > prev && n.ri <= v) births.set(n.id, now); }
    if (selected && !isShown(selected)) clearSel();
    renderInfo(); kick();
  }
  function togglePlay() {
    if (playing) return stopPlay();
    let v = 0; setRound(0, false);
    const b = $('#mPlay'); b.textContent = '停止'; b.setAttribute('aria-pressed', 'true');
    playing = setInterval(() => { v++; setRound(v, true); if (v >= maxRi) stopPlay(); }, 1400);
    kick();
  }
  function stopPlay() {
    if (playing) clearInterval(playing);
    playing = null;
    const b = root && $('#mPlay'); if (b) { b.textContent = '再生'; b.setAttribute('aria-pressed', 'false'); }
  }

  function buildKinds() {
    $('#mKinds').innerHTML = ['def', 'concept', 'lemma', 'dead'].map(k => `<label class="m-k" title="${KIND[k].name}を表示"><input type="checkbox" data-k="${k}" ${filt.kinds[k] ? 'checked' : ''}><i class="kd" data-k="${k}"></i>${KIND[k].short}<span class="m-n" data-count="${k}"></span></label>`).join('');
    root.querySelectorAll('#mKinds input').forEach(b => b.onchange = () => { filt.kinds[b.dataset.k] = b.checked ? 1 : 0; saveFilt(); if (selected && !isShown(selected)) clearSel(); renderInfo(); kick(); });
    countKinds();
  }
  function buildEdges() {
    $('#mEdges').innerHTML = Object.entries(EDGE).map(([k, v]) => `<label class="m-chk"><input type="checkbox" data-e="${k}" ${filt.edges[k] ? 'checked' : ''}><span class="m-line" data-e="${k}"></span>${v.name}</label>`).join('');
    root.querySelectorAll('#mEdges input').forEach(b => b.onchange = () => { filt.edges[b.dataset.e] = b.checked ? 1 : 0; saveFilt(); kick(); });
    $('#mVer').checked = !!filt.verifiedOnly;
  }
  function countKinds() { if (!root) return; for (const k of Object.keys(KIND)) { const el = root.querySelector(`[data-count="${k}"]`); if (el) el.textContent = nodes.filter(n => n.kind === k).length || ''; } }
  function legendHtml() {
    const svg = (inner) => `<svg width="16" height="16" viewBox="-8 -8 16 16" aria-hidden="true">${inner}</svg>`;
    const dot = '<circle r="3.2" style="fill:var(--k-lemma)"/>';
    return `
      <div class="m-lg">${svg(dot + '<circle r="6" fill="none" stroke-width="1.5" style="stroke:var(--k-verified)"/>')}Lean で検証済み</div>
      <div class="m-lg">${svg(dot + '<circle r="6" fill="none" stroke-width="1" stroke-dasharray="2 2" style="stroke:var(--ink-3)"/>')}形式化保留</div>
      <div class="m-lg">${svg(dot + '<circle r="6.6" fill="none" stroke-width="2" style="stroke:var(--accent)"/>')}エージェントが作業中（点滅）</div>
      <div class="m-lg">${svg('<circle cx="-4.5" r="2" style="fill:var(--k-lemma)"/><circle cx="3" r="4.2" style="fill:var(--k-lemma)"/>')}大きい点ほど多くの結果に使われている</div>`;
  }
  function buildLegend() { $('#mLegend').innerHTML = legendHtml(); }
  function buildHelp() {
    const touch = matchMedia('(pointer: coarse)').matches;
    $('#mHelpBox').innerHTML = '<b>操作方法</b>' + (touch
      ? '<div>1 本指でドラッグ：回転</div><div>2 本指：拡大・縮小と移動</div><div>点をタップ：詳細を表示　余白をタップ：選択解除</div>'
      : '<div>ドラッグ：回転　右ドラッグ／Shift＋ドラッグ：移動</div><div>ホイール：拡大・縮小　ダブルクリック：全体表示</div><div>点をクリック：詳細を表示　余白をクリック：選択解除</div><div><kbd>/</kbd> 検索　<kbd>R</kbd> 全体表示　<kbd>Space</kbd> 自動回転　<kbd>F</kbd> 全画面　<kbd>Esc</kbd> 選択解除</div>')
      + `<b style="margin-top:8px">記号の意味</b><div class="m-help-lg">${legendHtml()}</div>`
      + '<div class="muted">中心が主問題、そのまわりが SPEC の定義です。補題は後のラウンドで得られたものほど外側にあります。点を選ぶと、つながる線が矢印（前提 → 結果）で表示されます。</div>';
  }
  function renderInfo(graph) {
    if (graph) lastGraph = graph;
    const g = lastGraph; if (!g || !root) return;
    countKinds();
    const shown = nodes.filter(isShown).length, lem = nodes.filter(n => n.kind === 'lemma'), ver = lem.filter(n => n.verified).length;
    const a = g.active, fresh = a && Date.now() - a.mtime < 30 * 60 * 1000;
    $('#mInfo').innerHTML = `補題 <b>${lem.length}</b>（Lean 検証済み ${ver}）・行き止まり <b>${nodes.filter(n => n.kind === 'dead').length}</b>・関係 <b>${edges.length}</b>${shown < nodes.length ? `・表示中 ${shown} / ${nodes.length}` : ''}`
      + (a ? `　｜　<span class="m-active" ${a.id ? `data-goto="${esc(a.id)}" title="この補題を表示"` : ''}>${fresh ? '作業中' : '最後の作業'}：${esc(a.role)} ${esc(a.target)}</span>` : '');
    const go = $('#mInfo [data-goto]'); if (go) go.onclick = () => select(go.dataset.goto, true);
  }

  window.MapView = {
    init, update,
    show() { visible = true; readTheme(); resize(); if (!fitted && nodes.length && W > 0) { cam.dist = fitDist(); fitted = true; } kick(); },
    hide() { visible = false; tipHide(); stopPlay(); },
    focus(id) { select(id, true); },
    clear() { selected = null; kick(); },
    refreshTheme: readTheme,
    selectedId: () => selected && selected.id,
    neighbors: (id) => {
      const out = { deps: [], dependents: [], refs: [], refBy: [], uses: [], usedBy: [], goal: [], defs: [] };
      for (const e of edges) {
        if (e.to === id) { if (e.type === 'dep') out.deps.push(e.from); else if (e.type === 'ref') out.refs.push(e.from); else if (e.type === 'uses') out.uses.push(e.from); else if (e.type === 'def') out.defs.push(e.from); else if (e.type === 'goal') out.goal.push(e.from); }
        if (e.from === id) { if (e.type === 'dep') out.dependents.push(e.to); else if (e.type === 'ref') out.refBy.push(e.to); else if (e.type === 'uses' || e.type === 'def') out.usedBy.push(e.to); else if (e.type === 'goal') out.goal.push(e.to); }
      }
      return out;
    },
    node: (id) => byId.get(id),
    kindName: (k) => KIND[k] ? KIND[k].name : k,
    // 動画書き出し用：自動の描画ループを止め、カメラを外から動かして 1 コマずつ描く（dashboard/tour で使う）
    record: {
      start({ dpr = 2, cap = 1 } = {}) { visible = false; if (raf) cancelAnimationFrame(raf); raf = 0; recDPR = dpr; sizeCap = cap; resize(); for (let i = 0; i < 600 && alpha >= 0.003; i++) tick(); },
      cam, canvas: () => canvas, nodes: () => nodes, edges: () => edges, fitDist: () => fitDist(),
      select(id) { selected = id ? byId.get(id) || null : null; follow = false; },
      draw(t) { draw(t); },
    },
    handleKey(e) {
      if (!visible) return false;
      if (e.key === 'r' || e.key === 'R') { resetView(); return true; }
      if (e.key === ' ') { toggleRotate(); return true; }
      if (e.key === 'f' || e.key === 'F') { toggleFull(); return true; }
      if (e.key === '?') { toggleHelp(); return true; }
      if (e.key === '/') { $('#mSearch').focus(); return true; }
      if (e.key === '+' || e.key === '=') { cam.dist = clamp(cam.dist * 0.85, 120, 3200); kick(); return true; }
      if (e.key === '-') { cam.dist = clamp(cam.dist / 0.85, 120, 3200); kick(); return true; }
      if (e.key === 'Escape' && selected) { clearSel(); return true; }
      return false;
    },
  };
})();
