import json, pathlib, re

R = 'R40'
audit = json.load(open(f'rounds/{R}/audit.json', encoding='utf-8'))
plan = json.load(open(f'rounds/{R}/plan.json', encoding='utf-8'))
rd = lambda f: [json.loads(l) for l in open(f, encoding='utf-8') if l.strip()]

L = rd('ledger/ledger.jsonl')
X = rd('ledger/dead_ends.jsonl')
assert len(L) == 463 and len(X) == 161, f'Unexpected counts: L={len(L)}, X={len(X)}'

ORDER = ['C-R40-01', 'C-R40-02', 'C-R40-03', 'C-R40-04', 'C-R40-09', 'C-R40-06', 'C-R40-07']
cs = {c['provisional_id']: c for c in audit['lemma_candidates']}
cands = [cs[k] for k in ORDER]
M = {k: f'L-{464 + n:04d}' for n, k in enumerate(ORDER)}
M['C-R40-05'] = M['C-R40-09']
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
    'C-R40-01': ' 閉線形部分空間の枠（R40-P1）の根。',
    'C-R40-02': ' 前提の C-R40-01 は単独検証で合格。',
    'C-R40-03': ' 前提の C-R40-02 は前提つき合格、その前提の C-R40-01 は合格。',
    'C-R40-04': ' P1-M の部分結果。(a) も (b) も満たさない制約の列の全てが残っている。',
    'C-R40-09': ' 初版（R40 の仮番号 05）は (e) の引用の不足で「軽微な欠陥」0.86（不採用）。検証者の差し替え文を当てた版が、別の独立した検証で合格した。',
    'C-R40-06': ' 前提の C-R40-09 は合格。L-0463(1) のうち 0 が C_CP に入る部分を含む。',
    'C-R40-07': ' 前提の C-R40-06 は前提つき合格、C-R40-09 は合格。0 以外の点については何も示していない。',
}
extra_deps = {}

lg = []
q = []
for c in cands:
    p = c['provisional_id']
    i = M[p]
    v = json.load(open(f'rounds/{R}/verdicts/{p}.json', encoding='utf-8'))
    assert v['verdict'] in ('合格', '前提つき合格') and v['confidence'] >= 0.7, (p, v['verdict'], v['confidence'])
    assert all(iss.get('severity') not in ('重大', '致命的') for iss in v.get('issues', [])), p
    prem = []
    raw_deps = list(c['depends_on']) + extra_deps.get(p, [])
    deps = sorted({rep(d) for d in raw_deps})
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
        encoding='utf-8',
        newline='\n',
    )

app('ledger/ledger.jsonl', lg)
app('formal/queue.jsonl', q)

assert len(audit['dead_ends']) == 5
suf = [
    ' （R40 の単独の補題検証は受けていない。）',
    ' R40 の単独検証で C-R40-01〜04 が全て合格または前提つき合格となり、条件は満たされた。',
    ' R40 の単独検証で C-R40-06・C-R40-09 が前提つき合格・合格となり、条件は満たされた。D-L6 自体は草稿の検証だけを受けている。',
    ' （R40 の単独の補題検証は受けていない。）',
    '',
]
de = [dict(id=f'X-{162 + k:04d}', round=R, source=x['source'], statement=rep(x['statement']), counterexample=rep(x['counterexample']), how_verified=rep(x['how_verified']) + rep(suf[k])) for k, x in enumerate(audit['dead_ends'])]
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
stray_c = [o['id'] for o in lg if any('C-R40-' in d for d in o['depends_on'])]
assert len(L2) == 470, f'L2={len(L2)}'
assert len(X2) == 166, f'X2={len(X2)}'
assert not missing_deps, f'missing_deps={missing_deps}'
assert not stray_c, f'stray_c={stray_c}'
print(f'OK: ledger={len(L2)}, dead_ends={len(X2)}, queue={len(Q2)}, attempts={len(A2)}, slot_counts={src}')
print('Dead ends added:', [d['id'] for d in de])
