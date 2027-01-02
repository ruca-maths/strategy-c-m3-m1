import json, pathlib, re

R = 'R52'
audit = json.load(open(f'rounds/{R}/audit.json', encoding='utf-8'))
plan = json.load(open(f'rounds/{R}/plan.json', encoding='utf-8'))
rd = lambda f: [json.loads(l) for l in open(f, encoding='utf-8') if l.strip()]

L = rd('ledger/ledger.jsonl')
X = rd('ledger/dead_ends.jsonl')
A = rd('record/attempts.jsonl')
assert len(L) == 614 and len(X) == 241 and len(A) == 188, f'Unexpected counts: L={len(L)}, X={len(X)}, A={len(A)}'

ORDER = [f'C-R52-{k:02d}' for k in range(1, 11)]
M = {k: f'L-{615 + n:04d}' for n, k in enumerate(ORDER)}
REPAIRED = {'C-R52-02': 'C-R52-02r'}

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
    'C-R52-01': ' P2 鎖の根（R51-P2/D-L7 を上位置換）。Y_{3,1} 上の明示的基本近傍系 N(G, 𝐎) と平行移動版 [x_0]。',
    'C-R52-02': ' P2 鎖の根（最小修復版 C-R52-02r で V_2 ⊆ cl(Q) 誤記修正）。E × E における Δ_E の単一 CP 対称閉包縮小開近傍基 𝒪_0^{sym}。',
    'C-R52-03': ' P2 鎖（C-R52-01 依存）。可算添字 𝒟 上のクッション対 (P_1(D, K), P_2(D, K)) と随伴対称開近傍 O(D, K) による一斉分離。',
    'C-R52-04': ' P2 鎖（C-R52-01 依存）。可算稠密集合による R_k・G_k 構成（η(E) ⊆ G_k かつ ⋂_k cl_{Y_{3,1}}(G_k) = η(E)）。',
    'C-R52-05': ' P2 鎖の主定理（R52 最大の成果）。ZFC で Proj.IsM3(Y_{3,1}) および Proj.IsM3(M)（M は Y_{3,1} の閉部分空間）を完全確立し、Proj.IsM1(Y_{3,1}) ⇔ [𝟎] ∈ C_CP(Y_{3,1}) ⇔ K_H(Y_{3,1}) = ∅（および M 版）へ最終集約。',
    'C-R52-06': ' P1 鎖の根。任意の M_3 空間における σ-CP 閉準基境界 E_n^{(p)}（および単一 CP 閉近傍基境界）脱出点列による A_H(Y) 帰属定理。',
    'C-R52-07': ' P1 鎖（C-R52-06 依存）。K_H(Y) 点での収束列・後退 g-球 V_m^{(k)}(p) の一様境界捕捉障害、境界脱出クラス肯定定理、T_{k,n} 被覆と非 σ-離散層 E_n。',
    'C-R52-08': ' P3 鎖の根。ℚ 上の Y(ℚ, ℚ, 𝒩_ℚ) による可算無限・非 WAP・非逐次・非 FU・非 k・非第一可算・非可算コンパクト・非擬コンパクトな M_0 空間 X_nw の ZFC 実構成。',
    'C-R52-09': ' P3 鎖（C-R52-08 依存）。可算直積 Z_nw := X_nw^ℕ の非可算・M_0・局所自己相似性・Baire 性。',
    'C-R52-10': ' P3 鎖（C-R52-08, C-R52-09 依存）。Z_nw（および非空開集合を含む部分空間・同相空間）が L-0566 の σ-閉 WAP 条件と L-0559 クラス ℰ 可算閉被覆条件を真に破る定理。',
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
        if prm_id.startswith('C-R52-'):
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
        assert 'C-R52-' not in val, f'Stray C-R52- in {p} {field_name}: {val[:200]}'

    rep_tag = f"（最小修復版 {vp} で再検証）" if p in REPAIRED else ""
    note = (
        f"{R} 単独検証{rep_tag}: {v['verdict']}（confidence: {v['confidence']}）。"
        f"規則 3 軽微注記・1 行修正案 {len(v['issues'])} 件を ledger/proofs/{i}.md に記録（rounds/{R}/verdicts/{vp}.json）。"
        + rep(extra_note.get(p, ''))
    )
    note_chk = note.replace(f'rounds/{R}/verdicts/{vp}.json', '').replace(f'最小修復版 {vp}', '')
    assert 'C-R52-' not in note_chk, f'Stray C-R52- in {p} note: {note}'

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

for k in ORDER:
    cl = closure(M[k])
    print(f"Closure {M[k]} ({k}): {len(cl)} deps | L-0397={'L-0397' in cl} | L-0423={'L-0423' in cl}")

app('ledger/ledger.jsonl', lg)
app('formal/queue.jsonl', q)

# Dead ends X-0242 .. X-0245 (4 items)
assert len(audit['dead_ends']) == 4, len(audit['dead_ends'])
de = []
for k, x in enumerate(audit['dead_ends']):
    obj_x = dict(
        id=f'X-{242 + k:04d}', round=R, source=x['source'],
        statement=rep(x['statement']),
        counterexample=rep(x.get('counterexample', '')),
        how_verified=rep(x.get('how_verified', '')),
    )
    txt_x = json.dumps(obj_x, ensure_ascii=False)
    assert 'C-R52-' not in txt_x, f'Stray C-R52- in X-{242+k:04d}: {txt_x}'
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
assert len(L2) == 614 + len(ORDER), len(L2)
assert len(X2) == 241 + 4, len(X2)
assert len(A2) == 188 + 3, len(A2)
ids2 = {o['id'] for o in L2}
for o in L2[-len(ORDER):]:
    for d in o['depends_on']:
        assert d in ids2, (o['id'], d)
    assert 'C-R52-' not in o['statement'], o['id']
print(f"SUCCESS: ledger={len(L2)} (+{len(ORDER)}: L-0615..L-{614+len(ORDER):04d}), dead_ends={len(X2)} (+4: X-0242..X-0245), attempts={len(A2)} (+3)")
print('Counts by source:', src_cnt)
