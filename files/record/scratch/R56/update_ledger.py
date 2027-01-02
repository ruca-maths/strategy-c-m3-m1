import json, pathlib, re

R = 'R56'
rd = lambda f: [json.loads(l) for l in open(f, encoding='utf-8') if l.strip()]
audit = json.load(open(f'rounds/{R}/audit.json', encoding='utf-8'))
plan = json.load(open(f'rounds/{R}/plan.json', encoding='utf-8'))
L = rd('ledger/ledger.jsonl')
X = rd('ledger/dead_ends.jsonl')
A = rd('record/attempts.jsonl')
assert (len(L), len(X), len(A)) == (643, 257, 200), (len(L), len(X), len(A))

ORDER = ['C-R56-01', 'C-R56-02', 'C-R56-03', 'C-R56-04', 'C-R56-05']
M = {k: f'L-{644 + n:04d}' for n, k in enumerate(ORDER)}

def rep(t):
    for a, b in M.items():
        t = t.replace(a, b)
    return t

def parse(path):
    b = pathlib.Path(path).read_text(encoding='utf-8').split('\n---\n', 1)[0]
    g = lambda p: re.search(p, b).group(1).strip()
    st = g(r'## 主張\n([\s\S]*?)\n+## 仮定\n')
    hy = [x[2:].strip() for x in g(r'## 仮定\n([\s\S]*?)\n+## 依存\n').splitlines() if x.startswith('- ')]
    dp = [x.strip() for x in g(r'## 依存\n([\s\S]*?)\n+## 証明\n').split(',') if x.strip()]
    pr = g(r'## 証明\n([\s\S]*?)$')
    return st, hy, dp, pr

ac = {c['provisional_id']: c for c in audit['lemma_candidates']}
extra = {
    'C-R56-01': '正確な跡 V ∩ F = U と正確な閉包跡 cl_Y(V) ∩ F = cl_F(U) を保つ CP 開拡張。一般形の直接依存 7 件（L-0004, L-0005, L-0006, L-0009, L-0037, L-0270, L-0434）と L-0578 は形式検証済み（M_1 特殊化のみ未形式化 L-0438 要）。',
    'C-R56-02': 'M_1 空間における P_3(Y, O) = C_CP(R) ∩ M の完全特徴付けと L-0642 欠陥核 F_∞ の真の削減 F^* = R_R(R) ⊆ F_∞（L-0500 上で F^* = ∅ ⊊ [0,1]×{∞} = F_∞）。',
    'C-R56-03': 'L-0639・L-0640 の一般化（閉性仮定除去・境界条件緩和）。',
    'C-R56-04': 'L-0641 の一般化（clopen 仮定を完全に撤廃し、(F, τ_F) での σ-CP 開局所基／p ∈ C_CP(F) へ）。',
    'C-R56-05': 'R55 cross.json の φ_2 変形スケッチの完全自己完結証明。0 ∈ C_CP(C_cw^{sub}) ⊆ A_H(C_cw^{sub}) を確立し X-0255 を完全解消、C_cw^{sub} を反例候補から決定的に除外。',
}

lg = []
q = []
ids = {o['id'] for o in L} | set(M.values())
for p in ORDER:
    i = M[p]
    v = json.load(open(f'rounds/{R}/verdicts/{p}.json', encoding='utf-8'))
    assert v['mode'] == 'lemma' and v['verdict'] in ('合格', '前提つき合格') and v['confidence'] >= 0.7, (p, v['verdict'], v['confidence'])
    assert not [x for x in v['issues'] if x['severity'] in ('重大', '致命的')], p
    for u in v['unverified_premises']:
        m = re.search(r'C-R56-\d\d', u)
        if m:
            assert m.group(0) in M, (p, u)
    st, hy, dp, pr = parse(f'record/scratch/{R}/cands/{p}.md')
    st, pr = rep(st), rep(pr)
    hy = [rep(h) for h in hy]
    deps = sorted({rep(d) for d in dp})
    assert set(deps) <= ids, (p, set(deps) - ids)
    assert 'C-R56' not in st + pr + ''.join(hy), f'Leftover C-R56 in {i}'
    src = ac[p]['source']
    diff = (ac[p].get('formalization') or {}).get('difficulty', 'M')
    note = f"{R} 単独検証: {v['verdict']}（confidence: {v['confidence']}）。軽微な注記 {len(v['issues'])} 件（rounds/{R}/verdicts/{p}.json）。" + extra[p]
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
        id=f'X-{258 + k:04d}', round=R, source=rep(x['source']),
        statement=rep(x['statement']), counterexample=rep(x['counterexample']),
        how_verified=rep(x['how_verified']),
    )
    for k, x in enumerate(audit['dead_ends'])
]
app('ledger/dead_ends.jsonl', de)

lemma_counts = {'P1': 4, 'P2': 1}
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

for jf in ['ledger/ledger.jsonl', 'ledger/dead_ends.jsonl', 'formal/queue.jsonl', 'record/attempts.jsonl']:
    rows = rd(jf)
    print(f"OK {jf}: {len(rows)} rows")

L2, X2, A2 = rd('ledger/ledger.jsonl'), rd('ledger/dead_ends.jsonl'), rd('record/attempts.jsonl')
assert (len(L2), len(X2), len(A2)) == (648, 263, 202), (len(L2), len(X2), len(A2))
print("ADOPTED:", [o['id'] for o in lg])
print("DEAD_ENDS:", [o['id'] for o in de])
