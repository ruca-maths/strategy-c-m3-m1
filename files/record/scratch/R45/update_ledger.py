import json, pathlib, re

R = 'R45'
audit = json.load(open(f'rounds/{R}/audit.json', encoding='utf-8'))
plan = json.load(open(f'rounds/{R}/plan.json', encoding='utf-8'))
rd = lambda f: [json.loads(l) for l in open(f, encoding='utf-8') if l.strip()]

L = rd('ledger/ledger.jsonl')
X = rd('ledger/dead_ends.jsonl')
A = rd('record/attempts.jsonl')
assert len(L) == 532 and len(X) == 195 and len(A) == 167, f'Unexpected counts: L={len(L)}, X={len(X)}, A={len(A)}'

ORDER = [
    'C-R45-01', 'C-R45-02', 'C-R45-03', 'C-R45-04',
    'C-R45-05', 'C-R45-06', 'C-R45-07', 'C-R45-08',
    'C-R45-09', 'C-R45-10', 'C-R45-11r', 'C-R45-12',
]
M = {k: f'L-{533 + n:04d}' for n, k in enumerate(ORDER)}
M_ALIAS = dict(M)
M_ALIAS['C-R45-11'] = M['C-R45-11r']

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
rev_alias = {'C-R45-11r': 'C-R45-11'}

extra_note = {
    'C-R45-01': ' P1 鎖の根。Proj.IsM3/Proj.IsM1 の同相不変性と、引き戻し T_h による φ_h-閉コンパクトイデアルの M_3 ∧ M_1 ∧ C_CP = Z 輸送。',
    'C-R45-02': ' P1 鎖の核心：**Z_{fin, Q_0} と Z_{fin, Q_all} が尾置換対合 h_β による φ_β^{conj}-閉性で ZFC 無条件に Proj.IsM3 ∧ Proj.IsM1 ∧ C_CP = Z**。反例候補から完全除外。',
    'C-R45-03': ' P1 鎖。ℙ = ℕ^ℕ の可算稠密等質性（任意の 2 つの高々可算稠密部分集合を移す自己同相写像の存在、往復構成）。',
    'C-R45-04': ' P1 鎖の結論：**任意 S ⊆ ℙ に対する 𝒦_{fin, S} の完全二分定理**（ℙ ∖ S 稠密 ⇒ M_3 ∧ M_1 ∧ C_CP = Z、非稠密 ⇒ ¬M_3）および **𝒦_{ctbl, S} の無条件 M_3 ∧ M_1 ∧ C_CP = Z**。',
    'C-R45-05': ' P2 鎖の根。(Ta) 不要の「σ-mosaical 開基 ⇔ 0 の σ-mosaical 開近傍基 ⇔ ある/全点の σ-mosaical 開近傍基」無条件同値と、𝒮_fn 全 4 空間の基本性質整理。',
    'C-R45-06': ' P2 鎖。原点中心基本球の任意和（有限・可算・不可算・任意半径）𝔅_ball(𝒦) の非痩集合 E 上での非 σ-mosaical 性。',
    'C-R45-07': ' P2 鎖。一般開集合交叉 𝔅_int(𝒦) および開区間交叉有限和 𝔅_ui(𝒦) の非痩集合 E 上での非 σ-mosaical 性。',
    'C-R45-08': ' P2 鎖。CB 階数 ≤ 2 全コンパクト集合を含む全 [L-0040] 型イデアル（𝒮_fn 全 4 空間）での P_fan^ℕ 閉埋め込み・非 F_σ-距離化可能性・(∏ A_i) × B 非埋込性（L-0382, L-0389(1) の拡張）。',
    'C-R45-09': ' P3 鎖の根。一般化イデアル 𝒥 上の局所化イデアル 𝒥̂、τ(X, D, 𝒥) = τ(X, D, 𝒥̂)、位相公理、Iso(Y) = D × {1} の稠密性（AC 不要）。',
    'C-R45-10': ' P3 鎖。Proj.IsM3(Y(X, D, 𝒥)) ⇔ Proj.IsM3(X) ∧ D が σ-𝒥̂ の完全特徴付けと Iso(X) = ∅（AC 不要）。',
    'C-R45-11r': ' P3 鎖の核心（C-R45-11 最小修復版：主張 (3) の X = B / X = S_2 明示）。**Proj.IsM3(Y(X, D, 𝒥)) ∧ Proj.IsM1(X) ⇒ Proj.IsM1(Y) ∧ K_H(Y) = ∅**（𝒥 非依存）。𝒮 の実例を得るには非 M_1 な M_3 基底 X が必須。',
    'C-R45-12': ' P3 鎖。𝒩_ℚ ⊊ 𝒥_{**} で δ(Iso(Y_*)) ⊋ Iso(Y_*) となる非退化例 Y_*（かつ M_3 ∧ M_1 ∧ K_H = ∅、非 𝒮）。',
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
        if prm_id.startswith('C-R45-'):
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
        assert 'C-R45-' not in val, f'Stray C-R45- in {p} {field_name}: {val[:200]}'

    note = (
        f"{R} 単独検証: {v['verdict']}（confidence: {v['confidence']}）。"
        f"規則 3 軽微注記・1 行修正案 {len(v['issues'])} 件を ledger/proofs/{i}.md に記録（rounds/{R}/verdicts/{p}.json）。"
        + rep(extra_note.get(p, ''))
    )
    note_chk = note.replace(f'rounds/{R}/verdicts/{p}.json', '')
    note_chk = note_chk.replace('C-R45-11', '')
    assert 'C-R45-' not in note_chk, f'Stray C-R45- in {p} note: {note}'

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

for k in ['C-R45-02', 'C-R45-04', 'C-R45-08', 'C-R45-11r', 'C-R45-12']:
    cl = closure(M[k])
    print(f"Closure {M[k]} ({k}): {len(cl)} deps | L-0397={'L-0397' in cl} | L-0423={'L-0423' in cl}")

app('ledger/ledger.jsonl', lg)
app('formal/queue.jsonl', q)

# Dead ends X-0196 .. X-0202 (7 items)
assert len(audit['dead_ends']) == 7, len(audit['dead_ends'])
de = []
for k, x in enumerate(audit['dead_ends']):
    obj_x = dict(
        id=f'X-{196 + k:04d}', round=R, source=x['source'],
        statement=rep(x['statement']),
        counterexample=rep(x.get('counterexample', '')),
        how_verified=rep(x.get('how_verified', '')),
    )
    txt_x = json.dumps(obj_x, ensure_ascii=False)
    assert 'C-R45-' not in txt_x, f'Stray C-R45- in X-{196+k:04d}: {txt_x}'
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
assert len(L2) == 532 + len(ORDER), len(L2)
assert len(X2) == 195 + 7, len(X2)
assert len(A2) == 167 + 3, len(A2)
ids2 = {o['id'] for o in L2}
for o in L2[-len(ORDER):]:
    for d in o['depends_on']:
        assert d in ids2, (o['id'], d)
    assert 'C-R45-' not in o['statement'], o['id']
print(f"SUCCESS: ledger={len(L2)} (+{len(ORDER)}: L-0533..L-{532+len(ORDER):04d}), dead_ends={len(X2)} (+7: X-0196..X-0202), attempts={len(A2)} (+3)")
print('Counts by source:', src_cnt)
