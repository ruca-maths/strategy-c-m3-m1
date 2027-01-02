import json, pathlib

R = 'R38'
audit = json.load(open(f'rounds/{R}/audit.json', encoding='utf-8'))
plan = json.load(open(f'rounds/{R}/plan.json', encoding='utf-8'))
rd = lambda f: [json.loads(l) for l in open(f, encoding='utf-8') if l.strip()]

L = rd('ledger/ledger.jsonl')
X = rd('ledger/dead_ends.jsonl')
assert len(L) == 444 and len(X) == 155, f'Unexpected counts: L={len(L)}, X={len(X)}'

EXCLUDE = {'C-R38-09', 'C-R38-10', 'C-R38-11', 'C-R38-13', 'C-R38-14', 'C-R38-15'}
cands = [c for c in audit['lemma_candidates'] if c['provisional_id'] not in EXCLUDE]
assert [c['provisional_id'] for c in cands] == [
    'C-R38-01', 'C-R38-02', 'C-R38-03', 'C-R38-04',
    'C-R38-05', 'C-R38-06', 'C-R38-07', 'C-R38-08', 'C-R38-12'
]

M = {c['provisional_id']: f'L-{445 + k:04d}' for k, c in enumerate(cands)}
print('Mapping:', M)

def rep(t):
    for a, b in M.items():
        t = t.replace(a, b)
    return t

def app(p, objs):
    data = open(p, 'rb').read()
    pre = b'' if not data or data.endswith(b'\r\n') else b'\r\n'
    open(p, 'ab').write(pre + ''.join(json.dumps(o, ensure_ascii=False) + '\r\n' for o in objs).encode('utf-8'))

extra_note = {
    'C-R38-01': ' 孤立点が稠密な M_3 空間は M_1 空間の正則閉部分空間として埋め込まれる。',
    'C-R38-02': ' 前提の同ラウンド C-R38-01 (L-0445) は単独検証合格。(2) のみ L-0397 / L-0400(2) に依存（非形式検証のみ・形式未着手・文献書き起こし）。',
    'C-R38-03': ' (b) のみ L-0436(1)・L-0432 経由で L-0397 に推移的に依存（非形式検証のみ・形式未着手・文献書き起こし）。主主張と (a) は L-0397 に依存しない。',
    'C-R38-04': ' 可分 M_3 の Π(X)≠∅ に関する 6 命題の同値。',
    'C-R38-05': ' 可算ネットワーク・疎閉・相対 τ_0-内部空に関する補助補題。',
    'C-R38-06': ' 前提の同ラウンド C-R38-05 (L-0449) は単独検証合格。L-0107・L-0146 は本文未使用（ヘッダの依存に記載）。',
    'C-R38-07': ' P3-M 構成の補助補題（u_f, v_f と閾値列・バンプ）。C-R38-09..11 は R38 不採用・R39 修復予定。',
    'C-R38-08': ' 前提の同ラウンド C-R38-07 (L-0451) は単独検証合格。P3-M 構成の段 0（K 上のゲーム/木）。C-R38-09..11 は R38 不採用・R39 修復予定。',
    'C-R38-12': ' 有限直積の M_3 閉性。C-R38-13..15 は R38 不採用・R39 修復予定。',
}

lg = []
q = []
for c in cands:
    p = c['provisional_id']
    i = M[p]
    v = json.load(open(f'rounds/{R}/verdicts/{p}.json', encoding='utf-8'))
    assert v['verdict'] in ('合格', '前提つき合格') and v['confidence'] >= 0.7, (p, v['verdict'], v['confidence'])
    prem = []
    deps = sorted({rep(d) for d in c['depends_on']})
    for d in deps:
        assert d.startswith('L-'), f'Unexpected non-L dep {d} in {p}'
    st = rep(c['statement'])
    hy = [rep(h) for h in c['hypotheses']]
    fz = c.get('formalization') or {}
    diff = fz.get('difficulty', 'M') if isinstance(fz, dict) else 'M'
    note = (
        f"{R} 単独検証: {v['verdict']}（confidence: {v['confidence']}）。"
        f"軽微な注記 {len(v['issues'])} 件（rounds/{R}/verdicts/{p}.json）。"
        + rep(extra_note.get(p, ''))
    )
    lg.append(dict(
        id=i, provisional_id=p, statement=st, hypotheses=hy, depends_on=deps,
        unverified_premises=prem, status='非形式検証済み', formal_status='未着手',
        source=c['source'], round=R, confidence=v['confidence'], difficulty=diff,
        proof_file=f'ledger/proofs/{i}.md', notes=note
    ))
    q.append(dict(
        id=i, provisional_id=p, priority=int(i[2:]), difficulty=diff,
        source=c['source'], round=R, status='queued', split_note='', statement=st
    ))
    iss = ''.join(f"- {x['location']}: {x['description']}\n" for x in v['issues']) or 'なし\n'
    pathlib.Path(f'ledger/proofs/{i}.md').write_text(
        f"# {i}\n\n"
        f"- **仮ID**: {p}\n"
        f"- **出典**: {c['source']}（ラウンド {R}）\n"
        f"- **状態**: 非形式検証済み（形式状態: 未着手）\n"
        f"- **検証判定**: {v['verdict']}（confidence: {v['confidence']}）\n"
        f"- **難易度見積もり**: {diff}\n\n"
        f"## 主張\n{st}\n\n"
        f"## 仮定\n" + ''.join(f'- {h}\n' for h in hy) +
        f"\n## 依存補題\n" + ''.join(f'- [{d}]\n' for d in deps) +
        f"\n## 未検証の前提\nなし\n"
        f"\n## 証明\n{rep(c['proof'])}\n\n"
        f"## 検証注記（軽微）\n{iss}",
        encoding='utf-8'
    )

app('ledger/ledger.jsonl', lg)
app('formal/queue.jsonl', q)

de = []
for k, x in enumerate(audit['dead_ends']):
    de.append(dict(
        id=f'X-{156 + k:04d}', round=R, source=x.get('source', ''),
        statement=rep(x['statement']),
        counterexample=rep(x.get('counterexample', '')),
        how_verified=rep(x.get('how_verified', ''))
    ))
app('ledger/dead_ends.jsonl', de)

src = {}
for c in cands:
    src[c['source'][:6]] = src.get(c['source'][:6], 0) + 1

att = []
for s in plan['slots']:
    n = s['slot']
    v = json.load(open(f'rounds/{R}/verdicts/{n}.json', encoding='utf-8'))
    att.append(dict(
        round=R, slot=n, direction=f"{s['type']}: {s['target'][:70]}",
        goal=s['target'][:200], verdict=v['verdict'], confidence=v['confidence'],
        target_match=v['target_match'], lemma_count=src.get(f'{R}-{n}', 0),
        unverified_premises=v.get('unverified_premises', []),
        draft_file=f'rounds/{R}/drafts/{n}.md',
        verdict_file=f'rounds/{R}/verdicts/{n}.json'
    ))
app('record/attempts.jsonl', att)

# Verify all 4 JSONL files and dep closure
L2 = rd('ledger/ledger.jsonl')
X2 = rd('ledger/dead_ends.jsonl')
Q2 = rd('formal/queue.jsonl')
A2 = rd('record/attempts.jsonl')
ids = {o['id'] for o in L2}
missing_deps = [(o['id'], d) for o in lg for d in o['depends_on'] if d not in ids]
stray_c = [o['id'] for o in lg if any('C-R38-' in d for d in o['depends_on'])]
assert len(L2) == 453, f'L2={len(L2)}'
assert len(X2) == 157, f'X2={len(X2)}'
assert not missing_deps, f'missing_deps={missing_deps}'
assert not stray_c, f'stray_c={stray_c}'
print(f'OK: ledger={len(L2)}, dead_ends={len(X2)}, queue={len(Q2)}, attempts={len(A2)}, slot_counts={src}')
print('Dead ends added:', [d['id'] for d in de])
