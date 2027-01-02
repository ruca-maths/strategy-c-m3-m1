import json, pathlib, re

R = 'R46'
audit = json.load(open(f'rounds/{R}/audit.json', encoding='utf-8'))
plan = json.load(open(f'rounds/{R}/plan.json', encoding='utf-8'))
rd = lambda f: [json.loads(l) for l in open(f, encoding='utf-8') if l.strip()]

L = rd('ledger/ledger.jsonl')
X = rd('ledger/dead_ends.jsonl')
A = rd('record/attempts.jsonl')
assert len(L) == 544 and len(X) == 202 and len(A) == 170, f'Unexpected counts: L={len(L)}, X={len(X)}, A={len(A)}'

ORDER = [
    'C-R46-01', 'C-R46-02', 'C-R46-03', 'C-R46-04', 'C-R46-05',
    'C-R46-06r', 'C-R46-07', 'C-R46-08',
    'C-R46-09', 'C-R46-10', 'C-R46-11', 'C-R46-12r',
]
M = {k: f'L-{545 + n:04d}' for n, k in enumerate(ORDER)}
M_ALIAS = dict(M)
M_ALIAS['C-R46-06'] = M['C-R46-06r']
M_ALIAS['C-R46-12'] = M['C-R46-12r']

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
rev_alias = {'C-R46-06r': 'C-R46-06', 'C-R46-12r': 'C-R46-12'}

extra_note = {
    'C-R46-01': ' P1 鎖の根。ℙ = ℕ^ℕ 上の Cantor–Bendixson 導集合列 A^{(m)} の基本 7 性質（単調性・繰返し・閉性・有限和・孤立点可算性・同相共変・開集合制限）。',
    'C-R46-02': ' P1 鎖。[L-0040] 型コンパクトイデアル 𝒦 で Proj.IsM3(C_𝒦(ℙ, ℝ)) なら強制孤立点集合 I(𝒦) が高々可算。',
    'C-R46-03': ' P1 鎖。**任意 S ⊆ ℙ に対する導集合制限型イデアル 𝒦_S^{der} の完全二分定理**（高々可算 ⇒ φ_h-閉で M_3 ∧ M_1 ∧ C_CP = Z、非可算 ⇒ ¬M_3 かつ全 h で非 φ_h-閉）。',
    'C-R46-04': ' P1 鎖。**任意 n ≥ 2, S ⊆ ℙ に対する有限階数 CB 制限型イデアル 𝒦_S^{(<n)} の完全二分定理**（S = ℙ ⇒ M_3 ∧ M_1 ∧ C_CP = Z、S ⊊ ℙ ⇒ ¬M_3 かつ全 h で非 φ_h-閉）。',
    'C-R46-05': ' P1 鎖。任意 S ⊆ ℙ に対する 𝒦_S^{(<ω)} の [L-0515] φ-閉性（L-0520(1) 衛生注記を回避して直接証明、C-R46-08 に接続）。',
    'C-R46-06r': ' P2 鎖の根（C-R46-06 最小修復版：R45-P2/D-L5 回収・強化）。非痩集合 E 上の非第一可算点に対する Baire 稠密 G_δ 距離化障害（明示的距離 ρ による完全構成）。',
    'C-R46-07': ' P2 鎖。局所化バンド Σ(s_x, r_x, δ_x) を用いる開近傍基の非 σ-mosaical 性判定条件 (B1)(B2)(B3)。',
    'C-R46-08': ' P2 鎖の核心。動的閾値任意和族 𝔅_{W, bdd}(𝒦) の非痩集合上での非 σ-mosaical 性（𝒮_fn 全 4 空間の 𝒰_𝒦 および C_k(ℙ, ℝ) の 𝒰_{L269} を含む）。',
    'C-R46-09': ' P3 鎖の根。単調疎性保存作用素 Φ 上の一般化族 Z_Φ(X, I, Φ, 𝒥) と局所化イデアル 𝒥̂_Φ の位相公理・Iso(Z) = I × {1} 稠密性。',
    'C-R46-10': ' P3 鎖。**Proj.IsM3(Z_Φ(X, I, Φ, 𝒥)) ⇔ Proj.IsM3(X) ∧ I ∈ σ-𝒥̂_Φ** の完全特徴付け。',
    'C-R46-11': ' P3 鎖の核心。Z_Φ 基本近傍閉包公式・単一 CP 開族持ち上げ・各点包含・**M_1 基底除外定理**（Proj.IsM3(Z) ∧ Proj.IsM1(X) ⇒ Proj.IsM1(Z) ∧ K_H(Z) = ∅）および対偶。',
    'C-R46-12r': ' P3 鎖（C-R46-12 最小修復版）。正則基底上の点依存・局所整合イデアル族 Z_pt の Z_Φ(X, I, Φ, 𝒥_glob) への完全帰着と M_1 基底除外定理。',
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
    for prm in v.get('unverified_premises', []):
        prm_id = prm.split('（', 1)[0].strip()
        if prm_id.startswith('C-R46-'):
            assert prm_id in M_ALIAS, f'Unverified premise {prm} in {p} not adopted!'

    orig_pid = rev_alias.get(p, p)
    ac = audit_by_id[orig_pid]
    source = ac['source']
    fz = ac.get('formalization') or {}
    diff = fz.get('difficulty', 'M') if isinstance(fz, dict) else 'M'
    orig_note = f'（元仮ID: {orig_pid}）' if p != orig_pid else ''

    st, hy, dp, pr = parse_cand_md(f'record/scratch/{R}/cands/{p}.md')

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
        assert 'C-R46-' not in val, f'Stray C-R46- in {p} {field_name}: {val[:200]}'

    note = (
        f"{R} 単独検証: {v['verdict']}（confidence: {v['confidence']}）。"
        f"規則 3 軽微注記・1 行修正案 {len(v['issues'])} 件を ledger/proofs/{i}.md に記録（rounds/{R}/verdicts/{p}.json）。"
        + rep(extra_note.get(p, ''))
    )
    note_chk = note.replace(f'rounds/{R}/verdicts/{p}.json', '')
    for old_id in ('C-R46-06', 'C-R46-12'):
        note_chk = note_chk.replace(old_id, '')
    assert 'C-R46-' not in note_chk, f'Stray C-R46- in {p} note: {note}'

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

for k in ['C-R46-03', 'C-R46-04', 'C-R46-05', 'C-R46-06r', 'C-R46-08', 'C-R46-11', 'C-R46-12r']:
    cl = closure(M[k])
    print(f"Closure {M[k]} ({k}): {len(cl)} deps | L-0397={'L-0397' in cl} | L-0423={'L-0423' in cl}")

app('ledger/ledger.jsonl', lg)
app('formal/queue.jsonl', q)

# Dead ends X-0203 .. X-0211 (9 items)
assert len(audit['dead_ends']) == 9, len(audit['dead_ends'])
de = []
for k, x in enumerate(audit['dead_ends']):
    obj_x = dict(
        id=f'X-{203 + k:04d}', round=R, source=x['source'],
        statement=rep(x['statement']),
        counterexample=rep(x.get('counterexample', '')),
        how_verified=rep(x.get('how_verified', '')),
    )
    txt_x = json.dumps(obj_x, ensure_ascii=False)
    assert 'C-R46-' not in txt_x, f'Stray C-R46- in X-{203+k:04d}: {txt_x}'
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
assert len(L2) == 544 + len(ORDER), len(L2)
assert len(X2) == 202 + 9, len(X2)
assert len(A2) == 170 + 3, len(A2)
ids2 = {o['id'] for o in L2}
for o in L2[-len(ORDER):]:
    for d in o['depends_on']:
        assert d in ids2, (o['id'], d)
    assert 'C-R46-' not in o['statement'], o['id']
print(f"SUCCESS: ledger={len(L2)} (+{len(ORDER)}: L-0545..L-{544+len(ORDER):04d}), dead_ends={len(X2)} (+9: X-0203..X-0211), attempts={len(A2)} (+3)")
print('Counts by source:', src_cnt)
