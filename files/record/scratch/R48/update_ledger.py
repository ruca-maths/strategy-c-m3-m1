import json, pathlib, re

R = 'R48'
audit = json.load(open(f'rounds/{R}/audit.json', encoding='utf-8'))
plan = json.load(open(f'rounds/{R}/plan.json', encoding='utf-8'))
rd = lambda f: [json.loads(l) for l in open(f, encoding='utf-8') if l.strip()]

L = rd('ledger/ledger.jsonl')
X = rd('ledger/dead_ends.jsonl')
A = rd('record/attempts.jsonl')
assert len(L) == 568 and len(X) == 219 and len(A) == 176, f'Unexpected counts: L={len(L)}, X={len(X)}, A={len(A)}'

ORDER = [f'C-R48-{k:02d}' for k in range(1, 13)]
M = {k: f'L-{569 + n:04d}' for n, k in enumerate(ORDER)}

# Use repaired file/verdict for C-R48-05
REPAIRED = {'C-R48-05': 'C-R48-05r'}

print('Mapping:')
for k in ORDER:
    print(f'  {k} -> {M[k]}' + (f' (via {REPAIRED[k]})' if k in REPAIRED else ''))

def rep(t):
    if not isinstance(t, str):
        return t
    for a, b in sorted(M.items(), key=lambda kv: -len(kv[0])):
        t = t.replace(a + 'r', b)
        t = t.replace(a, b)
    return t

def parse_cand_md(path):
    txt = pathlib.Path(path).read_text(encoding='utf-8')
    body = txt.split('\n---\n', 1)[0]
    m_st = re.search(r'## 主張\n([\s\S]*?)\n+## 仮定\n', body)
    m_hy = re.search(r'## 仮定\n([\s\S]*?)## 依存\n', body)
    m_dp = re.search(r'## 依存\n([\s\S]*?)\n+## 証明\n', body)
    m_pr = re.search(r'## 証明\n([\s\S]*?)$', body)
    assert m_st and m_hy and m_dp and m_pr, f'Failed to parse {path}'
    st = m_st.group(1).strip()
    hy = [ln[2:].strip() for ln in m_hy.group(1).strip().splitlines() if ln.strip().startswith('- ')]
    dp = [x.strip() for x in m_dp.group(1).strip().split(',') if x.strip() and x.strip() != 'なし']
    pr = m_pr.group(1).strip()
    return st, hy, dp, pr

audit_by_id = {c['provisional_id']: c for c in audit['lemma_candidates']}

extra_note = {
    'C-R48-01': ' P1 鎖。R47-P1/D-L6 ステップ 6 修復版。疎 K_cl 自動成立（Ψ_nd ⇔ Ψ ⇔ ¬𝒮）、CP 痕跡破綻 witness (q, 𝒮_q) と無限共通家族、A_H=∅ 閉核被覆構造。',
    'C-R48-02': ' P1 鎖。目標 (b)(i) 完全解決（閉遺伝不使用）。非孤立部分空間 F の局所有限閉 M_1 被覆・可算閉 M_1 和・混在可算閉 M_1∪(P)∪ℰ 和除外と K_cl ∩ U 拡張。',
    'C-R48-03': ' P1 鎖。目標 (b)(ii) 部分除外。Baire 開遺伝・Čech 完備/局所コンパクト Hausdorff/完備距離化可能の Baire 性、A_H=∅ 空間の F_σ/局所閉距離化可能可算和・局所有限非閉 Baire 被覆除外（[L-0265](2)/[L-0559](3c) 経由で Nagata–Smirnov 前提つき）。',
    'C-R48-04': ' P2 鎖の根。同相不変性 5 種（Proj.IsM3, Proj.IsM1, C_CP, A_H, K_H）および W := C_k(ℙ, ℝ) × B の閉・clopen 離散分解。',
    'C-R48-05': ' P2 鎖（最小修復版 C-R48-05r で通過）。E × ℝ ↪ E 閉埋め込み、M_1 × A（A ⊆ ℝ）の M_1 性、互いに素な clopen M_1 被覆の M_1 性。',
    'C-R48-06': ' P2 鎖。W := C_k(ℙ, ℝ) × B の任意部分空間 Y に対する M_1 十分条件（Y_0 と全切片 Y_b の M_1 性）および完全除外クラス（可算 Y_0・F×A・可算閉和・直積 Y_1×Y_2）。',
    'C-R48-07': ' P2 鎖の結論。W の全部分空間 M_1 ⇔ E の全閉部分空間 M_1 ⇔ 全非空閉 C で A_H(C) ≠ ∅（6 条件無条件同値）、(Ψ_W) ⇔ W の全部分空間が性質 (P)、(RC_W) ⇒ (RC_E)。',
    'C-R48-08': ' P3 鎖の根。P_fan の clopen 近傍基 {U_b}・点列収束特徴付け・P_fan と Z_1 := P_fan^ℕ の M_0 性（ゆえに Proj.IsM1 ∧ Proj.IsM3 ∧ Hausdorff）。',
    'C-R48-09': ' P3 鎖。Z_1 := P_fan^ℕ が非逐次・非 Fréchet–Urysohn・非 k-空間・非第一可算。',
    'C-R48-10': ' P3 鎖（依存 0・AC 0）。Proj.IsM1 の開部分空間遺伝および位相同型保存。将来の超軽量形式化候補。',
    'C-R48-11': ' P3 鎖。Proj.IsM1(Z) からの閉連続全射 f : Z → Y で K_H(Y) ⊆ N_open(f) ∩ H_f\'、σ-離散・散在時の無条件 M_1 保存・除外定理（[L-0397] 直接非依存）。',
    'C-R48-12': ' P3 鎖の結論。Proj.IsM1(Z) における閉包保存閉族縮約・1 点消滅閉族縮約（非可算添字可）の無条件 M_1 保存・除外定理（[L-0397] 直接非依存）。',
}

def app(p, objs):
    data = open(p, 'rb').read()
    pre = b'' if not data or data.endswith(b'\r\n') else b'\r\n'
    open(p, 'ab').write(pre + ''.join(json.dumps(o, ensure_ascii=False) + '\r\n' for o in objs).encode('utf-8'))

existing_ids = {o['id'] for o in L}
all_valid_ids = existing_ids | set(M.values())

lg = []
q = []
for p in ORDER:
    i = M[p]
    vp = REPAIRED.get(p, p)
    v = json.load(open(f'rounds/{R}/verdicts/{vp}.json', encoding='utf-8'))
    assert v['mode'] == 'lemma' and v['target_match'] is None, (vp, v.get('mode'), v.get('target_match'))
    assert v['verdict'] in ('合格', '前提つき合格') and v['confidence'] >= 0.7, (vp, v['verdict'], v['confidence'])
    assert all(iss.get('severity') not in ('重大', '致命的') for iss in v.get('issues', [])), vp
    ext_unv = []
    for prm in v.get('unverified_premises', []):
        prm_id = prm.split('（', 1)[0].strip()
        if prm_id.startswith('C-R48-'):
            assert prm_id in M, f'Unverified premise {prm} in {vp} not adopted!'
        else:
            ext_unv.append(rep(prm))

    ac = audit_by_id[p]
    source = ac['source']
    fz = ac.get('formalization') or {}
    diff = fz.get('difficulty', 'M') if isinstance(fz, dict) else 'M'

    st, hy, dp, pr = parse_cand_md(f'record/scratch/{R}/cands/{vp}.md')

    st = rep(st)
    hy = [rep(h) for h in hy]
    pr = rep(pr)
    deps = sorted({rep(d) for d in dp if d != 'Classical.choice'})
    for d in deps:
        assert d in all_valid_ids, f'Invalid dep {d} in {p} ({i})'

    iss_lines = []
    for x in v.get('issues', []):
        fix = x.get('suggested_fix')
        fix_txt = f" ／ 差し替え・1 行修正案: {rep(str(fix))}" if fix else ''
        iss_lines.append(f"- [{x['location']}] ({x['kind']}): {rep(x['description'])}{fix_txt}\n")
    iss_md = ''.join(iss_lines) or 'なし\n'

    for field_name, val in [('statement', st), ('proof', pr), ('hypotheses', '\n'.join(hy))]:
        assert 'C-R48-' not in val, f'Stray C-R48- in {p} {field_name}: {val[:200]}'

    rep_tag = f"（最小修復版 {vp} で再検証）" if p in REPAIRED else ""
    note = (
        f"{R} 単独検証{rep_tag}: {v['verdict']}（confidence: {v['confidence']}）。"
        f"規則 3 軽微注記・1 行修正案 {len(v['issues'])} 件を ledger/proofs/{i}.md に記録（rounds/{R}/verdicts/{vp}.json）。"
        + rep(extra_note.get(p, ''))
    )
    note_chk = note.replace(f'rounds/{R}/verdicts/{vp}.json', '').replace(f'最小修復版 {vp}', '')
    assert 'C-R48-' not in note_chk, f'Stray C-R48- in {p} note: {note}'

    lg.append(dict(
        id=i, provisional_id=p, statement=st, hypotheses=hy, depends_on=deps,
        unverified_premises=ext_unv, status='非形式検証済み', formal_status='未着手',
        source=source, round=R, confidence=v['confidence'], difficulty=diff,
        proof_file=f'ledger/proofs/{i}.md', notes=note,
    ))
    q.append(dict(
        id=i, provisional_id=p, priority=int(i[2:]), difficulty=diff,
        source=source, round=R, status='queued', split_note='', statement=st,
    ))

    unv_md = ''.join(f'- {u}\n' for u in ext_unv) if ext_unv else 'なし（同ラウンド前提はすべて検証合格済み）\n'
    pathlib.Path(f'ledger/proofs/{i}.md').write_text(
        f"# {i}\n\n"
        f"- **仮ID**: {p}" + (f"（修復版 {vp}）" if p in REPAIRED else "") + "\n"
        f"- **出典**: {source}（ラウンド {R}）\n"
        f"- **状態**: 非形式検証済み（形式状態: 未着手）\n"
        f"- **検証判定**: {v['verdict']}（confidence: {v['confidence']}）\n"
        f"- **難易度見積もり**: {diff}\n\n"
        f"## 主張\n{st}\n\n"
        f"## 仮定\n" + (''.join(f'- {h}\n' for h in hy) if hy else '- なし\n') +
        f"\n## 依存補題\n" + (''.join(f'- [{d}]\n' for d in deps) if deps else '- なし\n') +
        f"\n## 未検証の前提\n{unv_md}"
        f"\n## 証明\n{pr}\n\n"
        f"## 検証注記（軽微・規則 3 補足／1 行修正案）\n{iss_md}",
        encoding='utf-8',
        newline='\n',
    )

# Check transitive closures
by_id = {o['id']: o for o in L + lg}
def closure(root):
    seen, stack = set(), [root]
    while stack:
        cur = stack.pop()
        for d in by_id[cur].get('depends_on', []):
            if d not in seen and d in by_id:
                seen.add(d)
                stack.append(d)
    return seen

for k in ['C-R48-01', 'C-R48-02', 'C-R48-03', 'C-R48-06', 'C-R48-07', 'C-R48-09', 'C-R48-10', 'C-R48-11', 'C-R48-12']:
    cl = closure(M[k])
    print(f"Closure {M[k]} ({k}): {len(cl)} deps | L-0397={'L-0397' in cl} | L-0423={'L-0423' in cl}")

app('ledger/ledger.jsonl', lg)
app('formal/queue.jsonl', q)

# Dead ends X-0220 .. X-0224 (5 items)
assert len(audit['dead_ends']) == 5, len(audit['dead_ends'])
de = []
for k, x in enumerate(audit['dead_ends']):
    obj_x = dict(
        id=f'X-{220 + k:04d}', round=R, source=x['source'],
        statement=rep(x['statement']),
        counterexample=rep(x.get('counterexample', '')),
        how_verified=rep(x.get('how_verified', '')),
    )
    txt_x = json.dumps(obj_x, ensure_ascii=False)
    assert 'C-R48-' not in txt_x, f'Stray C-R48- in X-{220+k:04d}: {txt_x}'
    de.append(obj_x)
app('ledger/dead_ends.jsonl', de)

src_cnt = {}
for item in lg:
    key = item['source'][:6]
    src_cnt[key] = src_cnt.get(key, 0) + 1

att = []
for s in plan['slots']:
    n = s['slot']
    v = json.load(open(f'rounds/{R}/verdicts/{n}.json', encoding='utf-8'))
    att.append(dict(
        round=R, slot=n, direction=f"{s['type']}: {s['target'][:70]}",
        goal=s['target'][:200], verdict=v['verdict'], confidence=v['confidence'],
        target_match=v['target_match'], lemma_count=src_cnt.get(f'{R}-{n}', 0),
        unverified_premises=v.get('unverified_premises', []),
        draft_file=f'rounds/{R}/drafts/{n}.md',
        verdict_file=f'rounds/{R}/verdicts/{n}.json',
    ))
app('record/attempts.jsonl', att)

# Final assertions & CRLF checks
for jf in ['ledger/ledger.jsonl', 'formal/queue.jsonl', 'ledger/dead_ends.jsonl', 'record/attempts.jsonl']:
    raw = open(jf, 'rb').read()
    assert b'\n' not in raw.replace(b'\r\n', b''), f'Bare LF found in {jf}!'
    for line in raw.decode('utf-8').splitlines():
        if line.strip():
            json.loads(line)

L2 = rd('ledger/ledger.jsonl')
X2 = rd('ledger/dead_ends.jsonl')
A2 = rd('record/attempts.jsonl')
assert len(L2) == 568 + len(ORDER), len(L2)
assert len(X2) == 219 + 5, len(X2)
assert len(A2) == 176 + 3, len(A2)
ids2 = {o['id'] for o in L2}
for o in L2[-len(ORDER):]:
    for d in o['depends_on']:
        assert d in ids2, (o['id'], d)
    assert 'C-R48-' not in o['statement'], o['id']
print(f"SUCCESS: ledger={len(L2)} (+{len(ORDER)}: L-0569..L-{568+len(ORDER):04d}), dead_ends={len(X2)} (+5: X-0220..X-0224), attempts={len(A2)} (+3)")
print('Counts by source:', src_cnt)
