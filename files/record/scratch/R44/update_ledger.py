import json, pathlib, re

R = 'R44'
audit = json.load(open(f'rounds/{R}/audit.json', encoding='utf-8'))
plan = json.load(open(f'rounds/{R}/plan.json', encoding='utf-8'))
rd = lambda f: [json.loads(l) for l in open(f, encoding='utf-8') if l.strip()]

L = rd('ledger/ledger.jsonl')
X = rd('ledger/dead_ends.jsonl')
A = rd('record/attempts.jsonl')
assert len(L) == 514 and len(X) == 188 and len(A) == 163, f'Unexpected counts: L={len(L)}, X={len(X)}, A={len(A)}'

ORDER = [
    'C-R44-01', 'C-R44-02', 'C-R44-03', 'C-R44-04', 'C-R44-05', 'C-R44-06',
    'C-R44-07', 'C-R44-08r', 'C-R44-09', 'C-R44-10',
    'C-R44-11', 'C-R44-12', 'C-R44-13', 'C-R44-14',
    'C-R44-15', 'C-R44-16', 'C-R44-17r', 'C-R44-18r',
]
M = {k: f'L-{515 + n:04d}' for n, k in enumerate(ORDER)}
M_ALIAS = dict(M)
M_ALIAS['C-R44-08'] = M['C-R44-08r']
M_ALIAS['C-R44-17'] = M['C-R44-17r']
M_ALIAS['C-R44-18'] = M['C-R44-18r']

print('Mapping:')
for k in ORDER:
    print(f'  {k} -> {M[k]}')

def rep(t):
    if not isinstance(t, str):
        return t
    for a, b in sorted(M_ALIAS.items(), key=lambda kv: -len(kv[0])):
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
rev_alias = {'C-R44-08r': 'C-R44-08', 'C-R44-17r': 'C-R44-17', 'C-R44-18r': 'C-R44-18'}

extra_note = {
    'C-R44-01': ' P1 鎖の根。任意部分集合上の [L-0512] 型包 φ・φ_c の基本性質と条件 (∗) 下での有限抽出。',
    'C-R44-02': ' P1 鎖。一般 [L-0040] 型コンパクトイデアル 𝒦 上の Z_𝒦 の基礎・W_K・排除開集合 V_s。',
    'C-R44-03': ' P1 鎖。Z_𝒦 における閉包判定（T_{φ(K)} ∩ Bad(f) = ∅ ⇒ f ∈ cl(W_{φ(K)})）。',
    'C-R44-04': ' P1 鎖。φ-閉な [L-0040] 型イデアル 𝒦 で 𝒲_𝒦・𝒰_𝒦 の単一 CP 性と C_CP(Z_𝒦) = Z_𝒦。',
    'C-R44-05': ' P1 鎖の核心：**Z_P := C_{𝒦_P}(ℙ, ℝ)、C_k(ℙ, ℝ)（[L-0269] と独立別証で整合）、および全 φ-閉 [L-0040] 型イデアル Z_𝒦 が ZFC 無条件に Proj.IsM3 ∧ Proj.IsM1**。証明 3 段の A_d(x) ⊆ φ(K) ∩ Φ_0(V) 誤記は検証者 1620 の差し替え文で直接修正済み。',
    'C-R44-06': ' P1 鎖。Cantor–Bendixson 階数有限イデアル 𝒦^{(<ω)} の φ-閉性と M_3 ∧ M_1 性、および非 K∩P 型イデアルの φ 非閉性。',
    'C-R44-07': ' P2 鎖の根。閉部分集合 A ⊆ ℙ に対する超距離レトラクションによる Z_ℙ ≅ X_A × Z_A 直積分解。',
    'C-R44-08r': ' P2 鎖（C-R44-08 最小修復版）。Z_A の 𝟎 における単一 CP 開近傍基 𝒰^A の存在。',
    'C-R44-09': ' P2 鎖。第一可算 T_3 × 任意位相空間における境界保存単一 CP 開近傍基移送。',
    'C-R44-10': ' P2 鎖の最終段。高々可算局所コンパクト閉 A から引き戻した開集合・点での Z_ℙ の性質 (P) と非退化例。',
    'C-R44-11': ' P3 鎖。可算ネットワークを持つ M_3 の閉単一 CP 族の mosaical 性と M_0 任意部分空間の σ-mosaical 開基。',
    'C-R44-12': ' P3 鎖。M_3 空間における孤立点除去と σ-mosaical 開基の同値。',
    'C-R44-13': ' P3 鎖。Ψ_sep^{∞,mos}・可分 M_3・可算ネット M_3・Iso 可算稠密 M_1 の 4 条件無条件同値。',
    'C-R44-14': ' P3 鎖。境界 ∂O が σ-mosaical 開基を持つ場合の [L-0472](c)(b)(a) および（[L-0423](1) 下で）性質 (P)。',
    'C-R44-15': ' P4 鎖。強形 𝒮 ⇔ ¬Ψ および弱形条件からの非 WAP・非第一可算性。',
    'C-R44-16': ' P4 鎖。一般空間 Y(X, D, 𝒩_D) の構成と M_3 性・δ(Iso)=Iso・Proj.IsM1(X)⇒Proj.IsM1(Y)。',
    'C-R44-17r': ' P4 鎖（C-R44-17 最小修復版：未定義ラベル「弱形 𝒲」除去）。非可算可分空間 Y_0 = Y(ℝ, ℚ, 𝒩_ℚ) の諸性質。',
    'C-R44-18r': ' P4 鎖（C-R44-18 最小修復版：未定義ラベル「弱形 𝒲」「強形 𝒮」除去）。[L-0442](1) 型空間での δ(Iso)=Y と K_H=∅。',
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
    assert v['verdict'] in ('合格', '前提つき合格') and v['confidence'] >= 0.7, (p, v['verdict'], v['confidence'])
    assert all(iss.get('severity') not in ('重大', '致命的') for iss in v.get('issues', [])), p
    for prm in v.get('unverified_premises', []):
        prm_id = prm.split('（', 1)[0].strip()
        assert prm_id in M_ALIAS, f'Unverified premise {prm} in {p} not adopted!'

    orig_pid = rev_alias.get(p, p)
    ac = audit_by_id[orig_pid]
    source = ac['source']
    fz = ac.get('formalization') or {}
    diff = fz.get('difficulty', 'M') if isinstance(fz, dict) else 'M'
    orig_note = f'（元仮ID: {orig_pid}）' if p != orig_pid else ''

    st, hy, dp, pr = parse_cand_md(f'record/scratch/{R}/cands/{p}.md')

    # Apply verbatim verifier 1620 suggested_fix for C-R44-05 step 3 typo
    if p == 'C-R44-05':
        old_typo = 'z(V, s) = (x|_d)⌒t⌒0^ω ∈ A_d(x) ⊆ φ(K) ∩ Φ_0(V)'
        new_typo = 'z(V, s) = (x|_d)⌒t⌒0^ω ∈ A_d(x) ∩ Φ_0(V) ⊆ φ(K) ∩ Φ_0(V)（s ∈ T_V より z(V, s) ∈ Φ_0(V)、かつ x ∈ K より A_d(x) ⊆ φ(K)）'
        assert old_typo in pr, 'Expected typo string not found in C-R44-05!'
        pr = pr.replace(old_typo, new_typo, 1)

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
        assert 'C-R44-' not in val, f'Stray C-R44- in {p} {field_name}: {val[:200]}'

    note = (
        f"{R} 単独検証: {v['verdict']}（confidence: {v['confidence']}）。"
        f"規則 3 軽微注記・1 行修正案 {len(v['issues'])} 件を ledger/proofs/{i}.md に記録（rounds/{R}/verdicts/{p}.json）。"
        + rep(extra_note.get(p, ''))
    )
    note_chk = note.replace(f'rounds/{R}/verdicts/{p}.json', '')
    for old_k in ('C-R44-08', 'C-R44-17', 'C-R44-18'):
        note_chk = note_chk.replace(old_k, '')
    assert 'C-R44-' not in note_chk, f'Stray C-R44- in {p} note: {note}'

    lg.append(dict(
        id=i, provisional_id=p, statement=st, hypotheses=hy, depends_on=deps,
        unverified_premises=[], status='非形式検証済み', formal_status='未着手',
        source=source, round=R, confidence=v['confidence'], difficulty=diff,
        proof_file=f'ledger/proofs/{i}.md', notes=note,
    ))
    q.append(dict(
        id=i, provisional_id=p, priority=int(i[2:]), difficulty=diff,
        source=source, round=R, status='queued', split_note='', statement=st,
    ))

    pathlib.Path(f'ledger/proofs/{i}.md').write_text(
        f"# {i}\n\n"
        f"- **仮ID**: {p}{orig_note}\n"
        f"- **出典**: {source}（ラウンド {R}）\n"
        f"- **状態**: 非形式検証済み（形式状態: 未着手）\n"
        f"- **検証判定**: {v['verdict']}（confidence: {v['confidence']}）\n"
        f"- **難易度見積もり**: {diff}\n\n"
        f"## 主張\n{st}\n\n"
        f"## 仮定\n" + (''.join(f'- {h}\n' for h in hy) if hy else '- なし\n') +
        f"\n## 依存補題\n" + (''.join(f'- [{d}]\n' for d in deps) if deps else '- なし\n') +
        f"\n## 未検証の前提\nなし（同ラウンド前提はすべて検証合格済み）\n"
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

cl_p1 = closure(M['C-R44-05'])
cl_p1b = closure(M['C-R44-06'])
cl_p2 = closure(M['C-R44-10'])
print(f"Closure {M['C-R44-05']} (Z_P / φ-closed IsM3∧IsM1): {len(cl_p1)} deps | L-0397={'L-0397' in cl_p1} | L-0423={'L-0423' in cl_p1}")
print(f"Closure {M['C-R44-06']} (K^(<ω) IsM3∧IsM1):        {len(cl_p1b)} deps | L-0397={'L-0397' in cl_p1b} | L-0423={'L-0423' in cl_p1b}")
print(f"Closure {M['C-R44-10']} (Z_P pullback (P)):         {len(cl_p2)} deps | L-0397={'L-0397' in cl_p2} | L-0423={'L-0423' in cl_p2}")

app('ledger/ledger.jsonl', lg)
app('formal/queue.jsonl', q)

# Dead ends X-0189 .. X-0195 (7 items)
assert len(audit['dead_ends']) == 7, len(audit['dead_ends'])
de = []
for k, x in enumerate(audit['dead_ends']):
    obj_x = dict(
        id=f'X-{189 + k:04d}', round=R, source=x['source'],
        statement=rep(x['statement']),
        counterexample=rep(x.get('counterexample', '')),
        how_verified=rep(x.get('how_verified', '')),
    )
    txt_x = json.dumps(obj_x, ensure_ascii=False)
    assert 'C-R44-' not in txt_x, f'Stray C-R44- in X-{189+k:04d}: {txt_x}'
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
assert len(L2) == 514 + len(ORDER), len(L2)
assert len(X2) == 188 + 7, len(X2)
assert len(A2) == 163 + 4, len(A2)
ids2 = {o['id'] for o in L2}
for o in L2[-len(ORDER):]:
    for d in o['depends_on']:
        assert d in ids2, (o['id'], d)
    assert 'C-R44-' not in o['statement'], o['id']
print(f"SUCCESS: ledger={len(L2)} (+{len(ORDER)}: L-0515..L-{514+len(ORDER):04d}), dead_ends={len(X2)} (+7: X-0189..X-0195), attempts={len(A2)} (+4)")
print('Counts by source:', src_cnt)
