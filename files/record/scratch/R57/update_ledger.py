import json, pathlib, re

R = 'R57'
rd = lambda f: [json.loads(l) for l in open(f, encoding='utf-8') if l.strip()]
audit = json.load(open(f'rounds/{R}/audit.json', encoding='utf-8'))
plan = json.load(open(f'rounds/{R}/plan.json', encoding='utf-8'))
L = rd('ledger/ledger.jsonl')
X = rd('ledger/dead_ends.jsonl')
A = rd('record/attempts.jsonl')
assert (len(L), len(X), len(A)) == (648, 263, 202), (len(L), len(X), len(A))

ORDER = ['C-R57-01', 'C-R57-02', 'C-R57-03', 'C-R57-04', 'C-R57-05']
M = {k: f'L-{649 + n:04d}' for n, k in enumerate(ORDER)}

def rep(t):
    for a, b in M.items():
        t = t.replace(a, b)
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
    'C-R57-01': '純粋に位相的な被覆の補題（座標を制限する被覆議論）。型は Wang 2026（未査読プレプリント）の Thm 2.1 に由来するが、証明は自己完結で、台帳への依存もない。以下の補題の土台。',
    'C-R57-02': '主張 G の WAP の部分。L-0432 に依存しない。台帳の依存 L-0005 と L-0332 は形式検証済み。',
    'C-R57-03': '主張 G の M_1 の部分。L-0432（非形式検証済みのみ・形式未着手）に依存する。',
    'C-R57-04': 'E = C_k(ℕ^ℕ, ℝ) の部分空間の中で反例を探す路線を閉じる。監査と横断検証の指摘：L-0444(2) の (a)〜(d) と L-0575 の条件が全て真と決まり、L-0588(d) の未確認の項（WAP）と、X-0258 の付記「C_cw^{sub} 全体の M_1 性は未確定」も肯定に決まる。(3) は L-0432 に依存。',
    'C-R57-05': 'ω^ω の座標構造を使う方法の限界の根拠（X_nw と Y_0 の非孤立点は、どれも単調な ω^ω 近傍基を持たない）。',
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
        m = re.search(r'C-R57-\d\d', u)
        if m:
            assert m.group(0) in M, (p, u)
    st, hy, dp, pr = parse(f'record/scratch/{R}/cands/{p}.md')
    st, pr = rep(st), rep(pr)
    hy = [rep(h) for h in hy]
    deps = sorted({rep(d) for d in dp})
    if p == 'C-R57-05':
        deps = sorted(set(deps) | {'L-0100'})  # 単独検証の修正案（依存欄に L-0100 を加える）
    assert set(deps) <= ids, (p, set(deps) - ids)
    assert 'C-R57' not in st + pr + ''.join(hy), f'Leftover C-R57 in {i}'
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
        id=f'X-{264 + k:04d}', round=R, source=rep(x['source']),
        statement=rep(x['statement']), counterexample=rep(x['counterexample']),
        how_verified=rep(x['how_verified']),
    )
    for k, x in enumerate(audit['dead_ends'])
]
app('ledger/dead_ends.jsonl', de)

lemma_counts = {'P1': 1, 'P2': 4}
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
assert (len(L2), len(X2), len(A2)) == (653, 267, 204), (len(L2), len(X2), len(A2))
print("ADOPTED:", [o['id'] for o in lg])
print("DEAD_ENDS:", [o['id'] for o in de])
