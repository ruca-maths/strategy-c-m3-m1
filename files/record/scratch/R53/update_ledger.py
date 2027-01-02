import json, pathlib, re

R = 'R53'
audit = json.load(open(f'rounds/{R}/audit.json', encoding='utf-8'))
plan = json.load(open(f'rounds/{R}/plan.json', encoding='utf-8'))
rd = lambda f: [json.loads(l) for l in open(f, encoding='utf-8') if l.strip()]

L = rd('ledger/ledger.jsonl')
X = rd('ledger/dead_ends.jsonl')
A = rd('record/attempts.jsonl')
assert len(L) == 624 and len(X) == 245 and len(A) == 191, f'Unexpected counts: L={len(L)}, X={len(X)}, A={len(A)}'

ORDER = [f'C-R53-{k:02d}' for k in range(1, 11)]
M = {k: f'L-{625 + n:04d}' for n, k in enumerate(ORDER)}

print('Mapping:')
for k in ORDER:
    print(f'  {k} -> {M[k]}')

def rep(t):
    if not isinstance(t, str):
        return t
    for a, b in sorted(M.items(), key=lambda kv: -len(kv[0])):
        t = t.replace(a, b)
    return t

def parse_cand_md(path):
    txt = pathlib.Path(path).read_text(encoding='utf-8')
    body = txt.split('\n---\n', 1)[0]
    m_st = re.search(r'## 主張\n([\s\S]*?)\n+## 仮定\n', body)
    m_hy = re.search(r'## 仮定\n([\s\S]*?)\n+## 依存\n', body)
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
    'C-R53-01': ' P2 鎖の根。L-0268 の開集合族 {W_b : b ∈ 𝔹} の対称性と同時近似性（SAP）。',
    'C-R53-02': ' P2 鎖（C-R53-01 依存）。E = C_k(ℙ, ℝ) の 𝟎 における対称単一 CP 開近傍基 ℋ（L-0269(1) の強化版）。',
    'C-R53-03': ' P2 鎖（C-R53-02 依存）。分解性質 (3) を備えた Δ_E の対称単一 CP 開近傍基 𝒪_0^{sym}（L-0453 非依存）。',
    'C-R53-04': ' P2 鎖（C-R53-01..03 依存）。U_M(G, O) と SAP 閉包補題、および O(2; P, R) ∩ M = q(P × P × R)。',
    'C-R53-05': ' P2 鎖（C-R53-02..04 依存）。[𝟎] ∈ C_CP(M) の完全 ZFC 証明（標的 (Q-M) 肯定決着の核心）。',
    'C-R53-06': ' P2 鎖の主定理（R53 最大の成果）。C_CP(M) = M・Proj.IsM1(M)・K_H(M) = ∅ を ZFC で確立し、M を反例候補から決定的に閉じた（(Q-Y) は未決着）。検証注記 #1 の W_i := W\'_i ∩ G_i 修正を適用済み。',
    'C-R53-07': ' P3 鎖の根。Z_nw の非空開集合上で稠密な部分空間 N の非 LCH 性と第一可算/Čech 完備時の N ∩ U ⊆ M_iso。',
    'C-R53-08': ' P3 鎖の根。可算ネットの保存・Z_nw の可算ネット存在・L-0594 表示 (i)+(ii) の可算化。',
    'C-R53-09': ' P3 鎖（C-R53-07, 08 依存）。Z_nw および Z_nw 同相な S-閉部分空間を含む任意の M_3 空間 S（とくに X-0245 の S_f）は L-0594 の表示 (i)+(ii)（および L-0591(a)）を持たない。',
    'C-R53-10': ' P3 鎖（C-R53-08 依存）。M_0 空間からの閉連続全射における制限写像 f_S の構造整理（飽和 σ-CP 開基・可算閉片崩壊条件・L-0591(b) の可算化）。',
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
    v = json.load(open(f'rounds/{R}/verdicts/{p}.json', encoding='utf-8'))
    assert v['mode'] == 'lemma' and v['target_match'] is None, (p, v.get('mode'), v.get('target_match'))
    assert v['verdict'] in ('合格', '前提つき合格') and v['confidence'] >= 0.7, (p, v['verdict'], v['confidence'])
    assert all(iss.get('severity') not in ('重大', '致命的') for iss in v.get('issues', [])), p
    ext_unv = []
    for prm in v.get('unverified_premises', []):
        prm_id = prm.split('（', 1)[0].strip()
        if prm_id.startswith('C-R53-'):
            assert prm_id in M, f'Unverified premise {prm} in {p} not adopted!'
        else:
            ext_unv.append(rep(prm))

    ac = audit_by_id[p]
    source = ac['source']
    fz = ac.get('formalization') or {}
    diff = fz.get('difficulty', 'M') if isinstance(fz, dict) else 'M'

    st, hy, dp, pr = parse_cand_md(f'record/scratch/{R}/cands/{p}.md')

    # Apply the 1-line disjointness fix noted in C-R53-06 issue #1
    if p == 'C-R53-06':
        old_xy = '互いに素な E-開集合 W_1 ∋ x, W_2 ∋ y, W_3 ∋ z で W_1 ∩ ⋃_{U ∈ 𝒮_1} P_U = ∅、W_2 ∩ ⋃_{U ∈ 𝒮_2} P_U = ∅、W_3 ∩ ⋃_{U ∈ 𝒮_3} R_U = ∅ をとる（𝒮_i = ∅ のときは対応する開集合を E とおく）'
        old_xy2 = '互いに素な E-開集合 W_1 ∋ x, W_2 ∋ y, W_3 ∋ z で W_1 ∩ ⋃_{𝒮_1} P_V = ∅、W_2 ∩ ⋃_{𝒮_2} P_V = ∅、W_3 ∩ ⋃_{𝒮_3} R_V = ∅ をとる（𝒮_i = ∅ のときは対応する開集合を E とおく）'
        new_xy = "E の Hausdorff 性より互いに素な E-開集合 W'_1 ∋ x, W'_2 ∋ y, W'_3 ∋ z をとり、ℋ_{a_0}, ℋ_{b_0} の CP 性から x ∉ cl_E(⋃_{V ∈ 𝒮_1} P_V), y ∉ cl_E(⋃_{V ∈ 𝒮_2} P_V), z ∉ cl_E(⋃_{V ∈ 𝒮_3} R_V) となるので、W_1 := W'_1 ∩ (E ∖ cl_E(⋃_{V ∈ 𝒮_1} P_V)), W_2 := W'_2 ∩ (E ∖ cl_E(⋃_{V ∈ 𝒮_2} P_V)), W_3 := W'_3 ∩ (E ∖ cl_E(⋃_{V ∈ 𝒮_3} R_V)) とおく（各 𝒮_i = ∅ のとき cl_E(∅) = ∅ より W_i = W'_i として互いに素性が保たれる）"
        if old_xy2 in pr:
            pr = pr.replace(old_xy2, new_xy, 1)
        elif old_xy in pr:
            pr = pr.replace(old_xy, new_xy, 1)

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
        assert 'C-R53-' not in val, f'Stray C-R53- in {p} {field_name}: {val[:200]}'

    note = (
        f"{R} 単独検証: {v['verdict']}（confidence: {v['confidence']}）。"
        f"規則 3 軽微注記・1 行修正案 {len(v['issues'])} 件を ledger/proofs/{i}.md に記録（rounds/{R}/verdicts/{p}.json）。"
        + rep(extra_note.get(p, ''))
    )
    note_chk = note.replace(f'rounds/{R}/verdicts/{p}.json', '')
    assert 'C-R53-' not in note_chk, f'Stray C-R53- in {p} note: {note}'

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
        f"- **仮ID**: {p}\n"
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

for k in ORDER:
    cl = closure(M[k])
    print(f"Closure {M[k]} ({k}): {len(cl)} deps | L-0397={'L-0397' in cl} | L-0423={'L-0423' in cl}")

app('ledger/ledger.jsonl', lg)
app('formal/queue.jsonl', q)

# Dead ends X-0246 .. X-0250 (5 items)
assert len(audit['dead_ends']) == 5, len(audit['dead_ends'])
de = []
for k, x in enumerate(audit['dead_ends']):
    obj_x = dict(
        id=f'X-{246 + k:04d}', round=R, source=x['source'],
        statement=rep(x['statement']),
        counterexample=rep(x.get('counterexample', '')),
        how_verified=rep(x.get('how_verified', '')),
    )
    txt_x = json.dumps(obj_x, ensure_ascii=False)
    assert 'C-R53-' not in txt_x, f'Stray C-R53- in X-{246+k:04d}: {txt_x}'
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
assert len(L2) == 624 + len(ORDER), len(L2)
assert len(X2) == 245 + 5, len(X2)
assert len(A2) == 191 + 3, len(A2)
ids2 = {o['id'] for o in L2}
for o in L2[-len(ORDER):]:
    for d in o['depends_on']:
        assert d in ids2, (o['id'], d)
    assert 'C-R53-' not in o['statement'], o['id']
print(f"SUCCESS: ledger={len(L2)} (+{len(ORDER)}: L-0625..L-{624+len(ORDER):04d}), dead_ends={len(X2)} (+5: X-0246..X-0250), attempts={len(A2)} (+3)")
print('Counts by source:', src_cnt)
