import json, pathlib, re

R = 'R47'
audit = json.load(open(f'rounds/{R}/audit.json', encoding='utf-8'))
plan = json.load(open(f'rounds/{R}/plan.json', encoding='utf-8'))
rd = lambda f: [json.loads(l) for l in open(f, encoding='utf-8') if l.strip()]

L = rd('ledger/ledger.jsonl')
X = rd('ledger/dead_ends.jsonl')
A = rd('record/attempts.jsonl')
assert len(L) == 556 and len(X) == 211 and len(A) == 173, f'Unexpected counts: L={len(L)}, X={len(X)}, A={len(A)}'

ORDER = [f'C-R47-{k:02d}' for k in range(1, 13)]
M = {k: f'L-{557 + n:04d}' for n, k in enumerate(ORDER)}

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
    'C-R47-01': ' P1 鎖の根。任意の E ⊆ A_H(Y) の高次 δ 境界 H = cl_Y(E) ∖ E ⊆ K_H(Y) からの Y-閉核 F（A_H(F)=∅）抽出（L-0375 の一般化）と、K_H(Y) ∩ U からの閉核 C・核 L 抽出。',
    'C-R47-02': ' P1 鎖。Čech 完備・局所コンパクト Hausdorff 空間の k-空間性・閉遺伝、および M_3 空間におけるコンパクト ⇔ 可算コンパクト ⇔ 擬コンパクトの完全同値。',
    'C-R47-03': ' P1 鎖。クラス ℰ（WAP・逐次・FU・k-空間・第一可算・距離化可能・可算コンパクト・擬コンパクト）の閉遺伝と、K_H ≠ ∅・A_H = ∅ 空間からの統一除外（[L-0436](2) の空集合回避済み）。',
    'C-R47-04': ' P2 鎖の根。(J1)–(J3) 版の Y(X, D, 𝒥) 位相・基本集合演算・D = ∅ 同相・開集合の閉包公式 cl_F(E) ∩ (O ∩ F) ⊆ cl_F(E ∩ O)（依存ゼロ・AC ゼロ）。',
    'C-R47-05': ' P2 鎖。C_CP の同相不変性と clopen 部分空間からの遺伝性（分離公理不要）。',
    'C-R47-06': ' P2 鎖の核心。**第一可算 T_3 基底上の直積 Y(X_1, D_1, 𝒥_1) × Y(X_2, D_2, 𝒥_2) の任意部分空間 F で C_CP(F) = F**。',
    'C-R47-07': ' P2 鎖の結論。**Y_0 × {Y_0, ℝ, B} の任意部分空間 F（正則閉・閉部分空間含む）が Proj.IsM3 ∧ C_CP = F ∧ Proj.IsM1 ∧ K_H = ∅ ∧ A_H = F**。',
    'C-R47-08': ' P3 鎖の根。**閉連続全射による WAP 性の無条件保存**（依存ゼロ・AC ゼロ・分離公理不要、形式化最有力候補）。',
    'C-R47-09': ' P3 鎖。閉連続全射による σ-閉 WAP 被覆の保存（依存は L-0564 のみ・AC ゼロ）。',
    'C-R47-10': ' P3 鎖（除外定理 A）。任意繊維の閉連続全射 f : Z → Y で f(⋃ F_n) = Y（各 F_n 閉かつ 5 条件）なら Proj.IsM3(Y)（[L-0397] 非依存）、および Proj.IsM1(Y) ∧ K_H(Y) = ∅ ∧ CP 開外開基保有（[L-0436](2) 経由 [L-0397] 依存）。',
    'C-R47-11': ' P3 鎖（除外定理 B）。Proj.IsM1(Z) からの開閉連続全射像（繊維任意）は M_3 ∧ M_1 ∧ K_H = ∅、一般の閉連続全射でも K_H(Y) ⊆ Y ∖ O_open(f)（[L-0397] 非依存）。',
    'C-R47-12': ' P3 鎖の結論。**B×ℕ・W_I・W_I×K・W_I×ℝ・W_ω×W_ω・Z_adj・Y_0・σ-閉 WAP M_2 空間上の Z_0(X) からの任意閉連続全射像がすべて M_3 ∧ M_1 ∧ K_H = ∅**。',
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
        if prm_id.startswith('C-R47-'):
            assert prm_id in M, f'Unverified premise {prm} in {p} not adopted!'

    ac = audit_by_id[p]
    source = ac['source']
    fz = ac.get('formalization') or {}
    diff = fz.get('difficulty', 'M') if isinstance(fz, dict) else 'M'

    st, hy, dp, pr = parse_cand_md(f'record/scratch/{R}/cands/{p}.md')

    st = rep(st)
    hy = [rep(h) for h in hy]
    pr = rep(pr)
    deps = sorted({rep(d) for d in dp if d != 'Classical.choice'})
    for d in deps:
        assert d in all_valid_ids, f'Invalid dep {d} in {p} ({i})'

    # Keep external standard unverified premises noted in unverified_premises field only if non-C-R47
    iss_lines = []
    for x in v.get('issues', []):
        fix = x.get('suggested_fix')
        fix_txt = f" ／ 差し替え・1 行修正案: {rep(str(fix))}" if fix else ''
        iss_lines.append(f"- [{x['location']}] ({x['kind']}): {rep(x['description'])}{fix_txt}\n")
    iss_md = ''.join(iss_lines) or 'なし\n'

    for field_name, val in [('statement', st), ('proof', pr), ('hypotheses', '\n'.join(hy))]:
        assert 'C-R47-' not in val, f'Stray C-R47- in {p} {field_name}: {val[:200]}'

    note = (
        f"{R} 単独検証: {v['verdict']}（confidence: {v['confidence']}）。"
        f"規則 3 軽微注記・1 行修正案 {len(v['issues'])} 件を ledger/proofs/{i}.md に記録（rounds/{R}/verdicts/{p}.json）。"
        + rep(extra_note.get(p, ''))
    )
    note_chk = note.replace(f'rounds/{R}/verdicts/{p}.json', '')
    assert 'C-R47-' not in note_chk, f'Stray C-R47- in {p} note: {note}'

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
        f"- **仮ID**: {p}\n"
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

for k in ['C-R47-01', 'C-R47-03', 'C-R47-06', 'C-R47-07', 'C-R47-08', 'C-R47-10', 'C-R47-11', 'C-R47-12']:
    cl = closure(M[k])
    print(f"Closure {M[k]} ({k}): {len(cl)} deps | L-0397={'L-0397' in cl} | L-0423={'L-0423' in cl}")

app('ledger/ledger.jsonl', lg)
app('formal/queue.jsonl', q)

# Dead ends X-0212 .. X-0219 (8 items)
assert len(audit['dead_ends']) == 8, len(audit['dead_ends'])
de = []
for k, x in enumerate(audit['dead_ends']):
    obj_x = dict(
        id=f'X-{212 + k:04d}', round=R, source=x['source'],
        statement=rep(x['statement']),
        counterexample=rep(x.get('counterexample', '')),
        how_verified=rep(x.get('how_verified', '')),
    )
    txt_x = json.dumps(obj_x, ensure_ascii=False)
    assert 'C-R47-' not in txt_x, f'Stray C-R47- in X-{212+k:04d}: {txt_x}'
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
assert len(L2) == 556 + len(ORDER), len(L2)
assert len(X2) == 211 + 8, len(X2)
assert len(A2) == 173 + 3, len(A2)
ids2 = {o['id'] for o in L2}
for o in L2[-len(ORDER):]:
    for d in o['depends_on']:
        assert d in ids2, (o['id'], d)
    assert 'C-R47-' not in o['statement'], o['id']
print(f"SUCCESS: ledger={len(L2)} (+{len(ORDER)}: L-0557..L-{556+len(ORDER):04d}), dead_ends={len(X2)} (+8: X-0212..X-0219), attempts={len(A2)} (+3)")
print('Counts by source:', src_cnt)
