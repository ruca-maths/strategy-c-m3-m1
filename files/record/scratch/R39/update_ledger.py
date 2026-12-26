import json, pathlib, re

R = 'R39'
audit = json.load(open(f'rounds/{R}/audit.json', encoding='utf-8'))
plan = json.load(open(f'rounds/{R}/plan.json', encoding='utf-8'))
rd = lambda f: [json.loads(l) for l in open(f, encoding='utf-8') if l.strip()]

L = rd('ledger/ledger.jsonl')
X = rd('ledger/dead_ends.jsonl')
assert len(L) == 453 and len(X) == 157, f'Unexpected counts: L={len(L)}, X={len(X)}'

EXCLUDE = {'C-R39-07', 'C-R39-08'}
cands = [c for c in audit['lemma_candidates'] if c['provisional_id'] not in EXCLUDE]
assert [c['provisional_id'] for c in cands] == [
    'C-R39-01', 'C-R39-02', 'C-R39-03',
    'C-R39-04', 'C-R39-05', 'C-R39-06',
    'C-R39-09', 'C-R39-10', 'C-R39-11', 'C-R39-12',
]

M = {c['provisional_id']: f'L-{454 + k:04d}' for k, c in enumerate(cands)}
print('Mapping:', M)

def rep(t):
    for a, b in M.items():
        t = t.replace(a, b)
    return t

def app(p, objs):
    data = open(p, 'rb').read()
    pre = b'' if not data or data.endswith(b'\r\n') else b'\r\n'
    open(p, 'ab').write(pre + ''.join(json.dumps(o, ensure_ascii=False) + '\r\n' for o in objs).encode('utf-8'))

extra_note = {
    'C-R39-01': ' R38 不採用 C-R38-09 の修復版（全射番号づけ明記・段 1 自己完結・L-0047 追加）。P3-M 構成の段 1。',
    'C-R39-02': ' 前提の同ラウンド C-R39-01 (L-0454) は単独検証合格。R38 見送り C-R38-10 の修復版（段 21/26/27 補足反映）。P3-M 構成の段 0・段 1 合体閉包補題。',
    'C-R39-03': ' 前提の同ラウンド C-R39-01 (L-0454)・C-R39-02 (L-0455) はともに単独検証合格。R38 見送り C-R38-11 の修復版。一般の空でない閉集合 K⊆ℙ と連続レトラクション h:ℙ→K で Proj.IsM1(F_h)（L-0342 より強い；X-0116・X-0119 を完全に解消）。',
    'C-R39-04': ' R38 不採用 C-R38-13 の修復版（(V2) 根拠等反映）。Fréchet–Urysohn M_3 × 第一可算 M_3 用の補助補題。L-0397 非依存。',
    'C-R39-05': ' 前提の同ラウンド C-R39-04 (L-0457) は単独検証合格。R38 見送り C-R38-14 の修復版。(a)(b) は L-0397 非依存。(c) のみ L-0397(b)(c) に推移依存（非形式検証済み・LLM 検証のみ・形式未着手・文献書き起こし）。',
    'C-R39-06': ' 前提の同ラウンド C-R39-05 (L-0458) は単独検証合格。R38 見送り C-R38-15 の修復版。局所閉 Fréchet–Urysohn 片の可算和 Y_1 と第一可算 M_3／距離化可能 M の直積任意部分空間が M_1。C-R39-05(c) 経由で L-0397(b)(c) に推移依存（非形式検証済み・LLM 検証のみ・形式未着手・文献書き起こし）。',
    'C-R39-09': ' 複数写像 F_{h_1,...,h_m} 構成用の滑らかなスケーリング関数 Φ_s の補助補題（依存なし）。',
    'C-R39-10': ' 複数写像 F_{h_1,...,h_m} 構成用のゼロ回避関数 f_1 の補助補題。',
    'C-R39-11': ' 前提の同ラウンド C-R39-09 (L-0460)・C-R39-10 (L-0461) は単独検証合格。依存欄に検証者指摘の L-0188（形式検証済み）を追加。空でないコンパクト K⊆ℙ と有限個の連続写像 h_1,...,h_m:ℙ→K に対し Proj.IsM1(∩_i F_{h_i})（L-0342 より強い；K_1, K_2 分離の 2 レトラクション交差も M_1）。',
    'C-R39-12': ' コンパクト受け皿を持つ任意の関係制約 F_R（R⊆ℙ×K）で 0∈C_CP(F_R)⊆A_H(F_R)⊆Π(F_R)、および零次元値域 M⊆ℝ の部分空間除外。(2) は L-0071 等より弱いが (1) は新規。',
}

extra_deps = {
    'C-R39-11': ['L-0188'],
}

lg = []
q = []
for c in cands:
    p = c['provisional_id']
    i = M[p]
    v = json.load(open(f'rounds/{R}/verdicts/{p}.json', encoding='utf-8'))
    assert v['verdict'] in ('合格', '前提つき合格') and v['confidence'] >= 0.7, (p, v['verdict'], v['confidence'])
    assert all(iss.get('severity') not in ('重大', '致命的') for iss in v.get('issues', [])), p
    prem = []
    raw_deps = list(c['depends_on']) + extra_deps.get(p, [])
    deps = sorted({rep(d) for d in raw_deps})
    for d in deps:
        assert d.startswith('L-'), f'Unexpected non-L dep {d} in {p}'
    st = rep(c['statement'])
    hy = [rep(h) for h in c['hypotheses']]
    fz = c.get('formalization') or {}
    diff = fz.get('difficulty', 'M') if isinstance(fz, dict) else 'M'
    note = (
        f"{R} 単独検証: {v['verdict']}（confidence: {v['confidence']}）。"
        f"軽微な注記 {len(v['issues'])} 件（rounds/{R}/verdicts/{p}.json）。"
        + rep(extra_note.get(p, ''))
    )
    lg.append(dict(
        id=i, provisional_id=p, statement=st, hypotheses=hy, depends_on=deps,
        unverified_premises=prem, status='非形式検証済み', formal_status='未着手',
        source=c['source'], round=R, confidence=v['confidence'], difficulty=diff,
        proof_file=f'ledger/proofs/{i}.md', notes=note
    ))
    q.append(dict(
        id=i, provisional_id=p, priority=int(i[2:]), difficulty=diff,
        source=c['source'], round=R, status='queued', split_note='', statement=st
    ))
    iss = ''.join(f"- {x['location']}: {x['description']}\n" for x in v['issues']) or 'なし\n'
    pathlib.Path(f'ledger/proofs/{i}.md').write_text(
        f"# {i}\n\n"
        f"- **仮ID**: {p}\n"
        f"- **出典**: {c['source']}（ラウンド {R}）\n"
        f"- **状態**: 非形式検証済み（形式状態: 未着手）\n"
        f"- **検証判定**: {v['verdict']}（confidence: {v['confidence']}）\n"
        f"- **難易度見積もり**: {diff}\n\n"
        f"## 主張\n{st}\n\n"
        f"## 仮定\n" + ''.join(f'- {h}\n' for h in hy) +
        f"\n## 依存補題\n" + ''.join(f'- [{d}]\n' for d in deps) +
        f"\n## 未検証の前提\nなし\n"
        f"\n## 証明\n{rep(c['proof'])}\n\n"
        f"## 検証注記（軽微）\n{iss}",
        encoding='utf-8',
        newline='\n',
    )

app('ledger/ledger.jsonl', lg)
app('formal/queue.jsonl', q)

# All 4 dead ends satisfy their conditioning (P1: 01..03 passed; P3: unconditional; P4: 09..11 passed; P4: 12 passed)
def strip_cond(s):
    return re.sub(r'^【条件付き:[^】]*】', '', s)

de_hv_suffix = {
    0: ' R39 単独検証で C-R39-01 (L-0454, 合格 0.96)・C-R39-02 (L-0455, 前提つき合格 0.94)・C-R39-03 (L-0456, 前提つき合格 0.88) がすべて合格し条件充足。',
    1: ' R39 単独検証では C-R39-07 が軽微な欠陥 0.95 で不採用・C-R39-08 は見送りだが、本行き止まりは無条件（D-L2 の反例構成自体は R39-P3.json で本体真・軽微な欠陥 0.95、cross.json で支持）。',
    2: ' R39 単独検証で C-R39-09 (L-0460, 合格 0.96)・C-R39-10 (L-0461, 合格 0.92)・C-R39-11 (L-0462, 前提つき合格 0.85) がすべて合格し条件充足。',
    3: ' R39 単独検証で C-R39-12 (L-0463, 合格 0.93) が合格し条件充足。',
}

de = []
for k, x in enumerate(audit['dead_ends']):
    de.append(dict(
        id=f'X-{158 + k:04d}', round=R, source=x.get('source', ''),
        statement=rep(strip_cond(x['statement'])),
        counterexample=rep(x.get('counterexample', '')),
        how_verified=rep(x.get('how_verified', '')) + de_hv_suffix[k]
    ))
app('ledger/dead_ends.jsonl', de)

src = {}
for c in cands:
    src[c['source'][:6]] = src.get(c['source'][:6], 0) + 1

att = []
for s in plan['slots']:
    n = s['slot']
    v = json.load(open(f'rounds/{R}/verdicts/{n}.json', encoding='utf-8'))
    att.append(dict(
        round=R, slot=n, direction=f"{s['type']}: {s['target'][:70]}",
        goal=s['target'][:200], verdict=v['verdict'], confidence=v['confidence'],
        target_match=v['target_match'], lemma_count=src.get(f'{R}-{n}', 0),
        unverified_premises=v.get('unverified_premises', []),
        draft_file=f'rounds/{R}/drafts/{n}.md',
        verdict_file=f'rounds/{R}/verdicts/{n}.json'
    ))
app('record/attempts.jsonl', att)

# Verify all 4 JSONL files and dep closure
L2 = rd('ledger/ledger.jsonl')
X2 = rd('ledger/dead_ends.jsonl')
Q2 = rd('formal/queue.jsonl')
A2 = rd('record/attempts.jsonl')
ids = {o['id'] for o in L2}
missing_deps = [(o['id'], d) for o in lg for d in o['depends_on'] if d not in ids]
stray_c = [o['id'] for o in lg if any('C-R39-' in d for d in o['depends_on'])]
assert len(L2) == 463, f'L2={len(L2)}'
assert len(X2) == 161, f'X2={len(X2)}'
assert not missing_deps, f'missing_deps={missing_deps}'
assert not stray_c, f'stray_c={stray_c}'
print(f'OK: ledger={len(L2)}, dead_ends={len(X2)}, queue={len(Q2)}, attempts={len(A2)}, slot_counts={src}')
print('Dead ends added:', [d['id'] for d in de])
