import json, pathlib, re

R = 'R55'
rd = lambda f: [json.loads(l) for l in open(f, encoding='utf-8') if l.strip()]
audit = json.load(open(f'rounds/{R}/audit.json', encoding='utf-8'))
plan = json.load(open(f'rounds/{R}/plan.json', encoding='utf-8'))
L = rd('ledger/ledger.jsonl')
X = rd('ledger/dead_ends.jsonl')
A = rd('record/attempts.jsonl')
assert (len(L), len(X), len(A)) == (638, 253, 197), (len(L), len(X), len(A))

ORDER = ['C-R55-01', 'C-R55-02', 'C-R55-03', 'C-R55-04', 'C-R55-05']
M = {k: f'L-{639 + n:04d}' for n, k in enumerate(ORDER)}
VF = {'C-R55-05': 'C-R55-05r'}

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
    'C-R55-01': '境界剥離作用素。全直接依存 5 件（L-0002, L-0007, L-0024, L-0035, L-0050）が形式検証済みのため、単独で形式化着手可能。',
    'C-R55-02': '境界剥離定理（L-0639 の直接帰結）。R56 の (P1-M)/(P3-M) 枠で利用可能。',
    'C-R55-03': '閉欠陥集合 F 上の点ごと clopen σ-CP 局所基からの (P3-M) 導出（L-0438 と形式検証済み L-0434 を応用）。',
    'C-R55-04': '超限導集合による欠陥核 F_∞ の絞り込み（L-0641 の超限反復）。',
    'C-R55-05': '(S1) の強い必要条件（K_cl(Z) の第一類性）および L-0257 分岐 (1)(2) の排除。修復版 C-R55-05r で合格。',
}

# For L-0643 carry forward the standard ZFC unverified premises from L-0257
unv_map = {
    'C-R55-05': [
        'ZFC の選択公理（Classical.choice・可算選択・従属選択）および Zorn の補題（L-0146・L-0234・L-0235・L-0257 経由、および L-0271 の推移的依存）',
        '標準 ZFC 事実：Urysohn の補題、Weierstrass の M 判定法、|(0, 1)| = 2^{ℵ₀}（L-0257 の台帳ヘッダ未検証前提経由）',
    ]
}

lg = []
q = []
ids = {o['id'] for o in L} | set(M.values())
for p in ORDER:
    i = M[p]
    f = VF.get(p, p)
    v = json.load(open(f'rounds/{R}/verdicts/{f}.json', encoding='utf-8'))
    assert v['mode'] == 'lemma' and v['verdict'] in ('合格', '前提つき合格') and v['confidence'] >= 0.7, (p, v['verdict'], v['confidence'])
    assert not [x for x in v['issues'] if x['severity'] in ('重大', '致命的')], p
    if p != 'C-R55-05':
        for u in v['unverified_premises']:
            m = re.search(r'C-R55-\d\d', u)
            assert m and m.group(0) in M, (p, u)
    st, hy, dp, pr = parse(f'record/scratch/{R}/cands/{f}.md')
    st, pr = rep(st), rep(pr)
    hy = [rep(h) for h in hy]
    deps = sorted({rep(d) for d in dp})
    assert set(deps) <= ids, (p, set(deps) - ids)
    assert 'C-R55' not in st + pr + ''.join(hy), f'Leftover C-R55 in {i}'
    src = ac[p]['source']
    diff = (ac[p].get('formalization') or {}).get('difficulty', 'M')
    note = f"{R} 単独検証: {v['verdict']}（confidence: {v['confidence']}）。軽微な注記 {len(v['issues'])} 件（rounds/{R}/verdicts/{f}.json）。" + extra[p]
    unv_list = unv_map.get(p, [])
    lg.append(dict(
        id=i, provisional_id=p, statement=st, hypotheses=hy, depends_on=deps,
        unverified_premises=unv_list, status='非形式検証済み', formal_status='未着手',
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
    unv_md = '\n'.join(f'- {u}' for u in unv_list) if unv_list else 'なし（同ラウンド前提はすべて検証合格済み）'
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
        f"\n## 未検証の前提\n{unv_md}\n\n"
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
        id=f'X-{254 + k:04d}', round=R, source=rep(x['source']),
        statement=rep(x['statement']), counterexample=rep(x['counterexample']),
        how_verified=rep(x['how_verified']),
    )
    for k, x in enumerate(audit['dead_ends'])
]
app('ledger/dead_ends.jsonl', de)

lemma_counts = {'P1': 4, 'P2': 0, 'P3': 1}
att = []
for s in plan['slots']:
    n = s['slot']
    vf = pathlib.Path(f'rounds/{R}/verdicts/{n}.json')
    v = json.load(open(vf, encoding='utf-8'))
    verdict_str = v['verdict']
    if n == 'P2':
        verdict_str += '（cross.json 疑義：φ_2 変形スケッチによる 0 ∈ C_CP(C_cw^{sub}) の未検証可能性あり）'
    att.append(dict(
        round=R, slot=n, direction=f"{s['type']}: {s['target'][:70]}", goal=s['target'][:200],
        verdict=verdict_str, confidence=v['confidence'], target_match=v['target_match'],
        lemma_count=lemma_counts[n], unverified_premises=v.get('unverified_premises', []),
        draft_file=f'rounds/{R}/drafts/{n}.md', verdict_file=str(vf).replace('\\', '/'),
    ))
app('record/attempts.jsonl', att)

# Verify all 4 jsonl files parse cleanly
for jf in ['ledger/ledger.jsonl', 'ledger/dead_ends.jsonl', 'formal/queue.jsonl', 'record/attempts.jsonl']:
    rows = rd(jf)
    print(f"OK {jf}: {len(rows)} rows")

L2, X2, A2 = rd('ledger/ledger.jsonl'), rd('ledger/dead_ends.jsonl'), rd('record/attempts.jsonl')
assert (len(L2), len(X2), len(A2)) == (643, 257, 200), (len(L2), len(X2), len(A2))
print("ADOPTED:", [o['id'] for o in lg])
print("DEAD_ENDS:", [o['id'] for o in de])
