import json, pathlib, re

R = 'R58'
rd = lambda f: [json.loads(l) for l in open(f, encoding='utf-8') if l.strip()]
audit = json.load(open(f'rounds/{R}/audit.json', encoding='utf-8'))
plan = json.load(open(f'rounds/{R}/plan.json', encoding='utf-8'))
L = rd('ledger/ledger.jsonl')
X = rd('ledger/dead_ends.jsonl')
A = rd('record/attempts.jsonl')
assert (len(L), len(X), len(A)) == (653, 267, 204), (len(L), len(X), len(A))

ORDER = ['C-R58-01', 'C-R58-02', 'C-R58-03', 'C-R58-04', 'C-R58-05']
VERDICT_FILE = {
    'C-R58-01': 'C-R58-01',
    'C-R58-02': 'C-R58-02r',
    'C-R58-03': 'C-R58-03',
    'C-R58-04': 'C-R58-04',
    'C-R58-05': 'C-R58-05',
}
M = {k: f'L-{654 + n:04d}' for n, k in enumerate(ORDER)}

def rep(t):
    for a in sorted(M.keys(), key=len, reverse=True):
        t = t.replace(a + 'r', M[a]).replace(a, M[a])
    return t

def parse(path):
    b = pathlib.Path(path).read_text(encoding='utf-8').split('\n---\n', 1)[0]
    g = lambda p: re.search(p, b).group(1).strip()
    st = g(r'## 主張\n([\s\S]*?)\n+## 仮定\n')
    hy = [x[2:].strip() for x in g(r'## 仮定\n([\s\S]*?)\n+## 依存\n').splitlines() if x.startswith('- ')]
    dp = [x.strip() for x in g(r'## 依存\n([\s\S]*?)\n+## 証明\n').split(',') if x.strip() and x.strip() != 'なし']
    pr = g(r'## 証明\n([\s\S]*?)$')
    return st, hy, dp, pr

ac = {c['provisional_id']: c for c in audit['lemma_candidates']}
extra = {
    'C-R58-01': 'σ-有向半順序への [L-0649] 退化、可算擬指標点での P-近傍基の孤立点退化、および無限基数 κ の κ^ω-近傍基の完全分類（cf(κ)=ω では (★) と同値、cf(κ)>ω では孤立点と同値で (★) より真に強い）。',
    'C-R58-02': '非 σ-有向な Fin(Λ)（Λ 非可算）への ω^ω 単調共終写像の非存在、および X_nw 上での [L-0650](1)(2) の Fin(𝔠)-近傍基置換に対する反例（最小修復 C-R58-02r で合格）。',
    'C-R58-03': '[L-0040](2) の可算被覆一般化（𝒦^* = ⋃_{ι ∈ I} 𝒦_ι と写像対族 (φ_ι, Φ_ι) から Proj.IsM3(C_𝒦(ℙ, ℝ))）。',
    'C-R58-04': '具体的コンパクトイデアル 𝒦_* := {K ∈ 𝒦(ℙ) : (K ∩ Q_0 有限) ∧ (Q_0 ∩ K^{(1)} = ∅)} が [L-0040](a)(b)(c) かつ Proj.IsM3 かつ全 h ∈ Homeo(ℙ) で非 φ_h-閉を満たし、さらに可算ネットワークと全点 ℕ^ℕ-単調近傍基を持つため全部分空間が WAP かつ Proj.IsM1。',
    'C-R58-05': '可算交差 ⋂_{n ∈ ℕ} 𝒦_{fin, S_n} の完全二分定理（有限和の補集合が非稠密なら ¬Proj.IsM3、全有限和の補集合が稠密ならある h ∈ Homeo(ℙ) で φ_h-閉ゆえ Proj.IsM3 ∧ Proj.IsM1 ∧ C_CP = 全体）。',
}

lg = []
q = []
ids = {o['id'] for o in L} | set(M.values())
for p in ORDER:
    i = M[p]
    vf_name = VERDICT_FILE[p]
    v = json.load(open(f'rounds/{R}/verdicts/{vf_name}.json', encoding='utf-8'))
    assert v['mode'] == 'lemma' and v['verdict'] in ('合格', '前提つき合格') and v['confidence'] >= 0.7, (p, v['verdict'], v['confidence'])
    assert not [x for x in v['issues'] if x['severity'] in ('重大', '致命的')], p
    for u in v['unverified_premises']:
        m = re.search(r'C-R58-\d\d', u)
        if m:
            assert m.group(0) in M, (p, u)
    st, hy, dp, pr = parse(f'record/scratch/{R}/cands/{vf_name}.md')
    st, pr = rep(st), rep(pr)
    hy = [rep(h) for h in hy]
    deps = sorted({rep(d) for d in dp})
    assert set(deps) <= ids, (p, set(deps) - ids)
    assert 'C-R58' not in st + pr + ''.join(hy), f'Leftover C-R58 in {i}'
    src = ac[p]['source'] + ('（最小修復 C-R58-02r）' if vf_name != p else '')
    diff = (ac[p].get('formalization') or {}).get('difficulty', 'M')
    note = f"{R} 単独検証 ({vf_name}): {v['verdict']}（confidence: {v['confidence']}）。軽微な注記 {len(v['issues'])} 件（rounds/{R}/verdicts/{vf_name}.json）。" + extra[p]
    lg.append(dict(
        id=i, provisional_id=p, statement=st, hypotheses=hy, depends_on=deps,
        unverified_premises=[], status='非形式検証済み', formal_status='未着手',
        source=src, round=R, confidence=v['confidence'], difficulty=diff,
        proof_file=f'ledger/proofs/{i}.md', notes=note,
    ))
    q.append(dict(
        id=i, provisional_id=p, priority=int(i[2:]), difficulty=diff,
        source=src, round=R, status='queued',
        split_note=(ac[p].get('formalization') or {}).get('split', ''), statement=st,
    ))
    iss = ''.join(
        f"- [{x['location']}] ({x['kind']}): {rep(x['description'])}"
        + (f" ／ 修正案: {rep(str(x['suggested_fix']))}" if x.get('suggested_fix') else '')
        + '\n'
        for x in v['issues']
    ) or 'なし\n'
    pathlib.Path(f'ledger/proofs/{i}.md').write_text(
        f"# {i}\n\n"
        f"- **仮ID**: {p}\n"
        f"- **出典**: {src}（ラウンド {R}）\n"
        f"- **状態**: 非形式検証済み（形式状態: 未着手）\n"
        f"- **検証判定**: {v['verdict']}（confidence: {v['confidence']}）\n"
        f"- **難易度見積もり**: {diff}\n\n"
        f"## 主張\n{st}\n\n"
        f"## 仮定\n" + ''.join(f'- {h}\n' for h in hy) +
        f"\n## 依存補題\n" + ''.join(f'- [{d}]\n' for d in deps) +
        f"\n## 未検証の前提\nなし（同ラウンド前提はすべて検証合格済み）\n\n"
        f"## 証明\n{pr}\n\n"
        f"## 検証注記（軽微）\n{iss}",
        encoding='utf-8', newline='\n'
    )

def app(p, objs):
    d = open(p, 'rb').read()
    pre = b'' if not d or d.endswith(b'\n') else b'\r\n'
    open(p, 'ab').write(pre + ''.join(json.dumps(o, ensure_ascii=False) + '\r\n' for o in objs).encode('utf-8'))

app('ledger/ledger.jsonl', lg)
app('formal/queue.jsonl', q)

de = [
    dict(
        id=f'X-{268 + k:04d}', round=R, source=rep(x['source']),
        statement=rep(x['statement']), counterexample=rep(x['counterexample']),
        how_verified=rep(x['how_verified']),
    )
    for k, x in enumerate(audit['dead_ends'])
]
app('ledger/dead_ends.jsonl', de)

lemma_counts = {'P1': 2, 'P2': 3}
att = []
for s in plan['slots']:
    n = s['slot']
    vf = pathlib.Path(f'rounds/{R}/verdicts/{n}.json')
    v = json.load(open(vf, encoding='utf-8'))
    att.append(dict(
        round=R, slot=n, direction=f"{s['type']}: {s['target'][:70]}", goal=s['target'][:200],
        verdict=v['verdict'], confidence=v['confidence'], target_match=v['target_match'],
        lemma_count=lemma_counts[n], unverified_premises=v.get('unverified_premises', []),
        draft_file=f'rounds/{R}/drafts/{n}.md', verdict_file=str(vf).replace('\\', '/'),
    ))
app('record/attempts.jsonl', att)

L2, X2, A2 = rd('ledger/ledger.jsonl'), rd('ledger/dead_ends.jsonl'), rd('record/attempts.jsonl')
assert (len(L2), len(X2), len(A2)) == (658, 273, 206), (len(L2), len(X2), len(A2))
print("ADOPTED:", [o['id'] for o in lg])
print("DEAD_ENDS:", [o['id'] for o in de])
print("TOTALS:", len(L2), len(X2), len(A2))
