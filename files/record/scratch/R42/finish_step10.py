import json

R = 'R42'
audit = json.load(open(f'rounds/{R}/audit.json', encoding='utf-8'))
plan = json.load(open(f'rounds/{R}/plan.json', encoding='utf-8'))
rd = lambda f: [json.loads(l) for l in open(f, encoding='utf-8') if l.strip()]

M = {
    'C-R42-01': 'L-0487', 'C-R42-02': 'L-0488', 'C-R42-03': 'L-0489',
    'C-R42-04': 'L-0490', 'C-R42-05': 'L-0491', 'C-R42-18': 'L-0492',
    'C-R42-07': 'L-0493', 'C-R42-17': 'L-0494', 'C-R42-09': 'L-0495',
}
M_ALIAS = dict(M)
M_ALIAS['C-R42-06'] = 'L-0492'
M_ALIAS['C-R42-08'] = 'L-0494'
DRAFT_MAP = {
    'C-R42-10': '草稿留保 R42-P1/D-L3',
    'C-R42-11': '草稿留保 R42-P3/D-L1',
    'C-R42-12': '草稿留保 R42-P3/D-L2',
    'C-R42-13': '草稿留保 R42-P3/D-L3',
    'C-R42-14': '草稿留保 R42-P3/D-L4',
    'C-R42-15': '草稿留保 R42-P3/D-L5',
    'C-R42-16': '草稿留保 R42-P3/D-L6',
    'C-R42-19': '草稿留保 R42-P3/D-L1(再検証保留)',
}

def rep(t):
    if not isinstance(t, str):
        return t
    for a, b in sorted(M_ALIAS.items(), key=lambda kv: -len(kv[0])):
        t = t.replace(a, b)
    for a, b in sorted(DRAFT_MAP.items(), key=lambda kv: -len(kv[0])):
        t = t.replace(a, b)
    return t

def app(p, objs):
    data = open(p, 'rb').read()
    pre = b'' if not data or data.endswith(b'\r\n') else b'\r\n'
    open(p, 'ab').write(pre + ''.join(json.dumps(o, ensure_ascii=False) + '\r\n' for o in objs).encode('utf-8'))

X_cur = rd('ledger/dead_ends.jsonl')
assert len(X_cur) == 175, len(X_cur)

de_suffix = [
    ' R42 の単独検証鎖 L-0487〜L-0493 が全段合格／前提つき合格となり、Proj.IsM1(Z_1) を裏付け済み。',
    ' （草稿検証・監査による決定的な行き止まりの記録。）',
    ' （草稿検証・監査による決定的な行き止まりの記録。）',
    ' （草稿検証・監査による個別の例。）',
    ' （草稿検証・監査による個別の例。）',
    ' （草稿検証・監査による個別の例。）',
    ' （草稿検証・監査による方法の限界。）',
    ' （R42-P3/D-L6 由来。R42-P3/D-L1 のラベル修正再検証保留のため R43 で再切り出し可。）',
    ' （草稿検証・監査による方法の限界。）',
]
de = []
for k, x in enumerate(audit['dead_ends']):
    obj_x = dict(
        id=f'X-{176 + k:04d}', round=R, source=x['source'],
        statement=rep(x['statement']),
        counterexample=rep(x['counterexample']),
        how_verified=rep(x['how_verified']) + de_suffix[k],
    )
    assert 'C-R42-' not in json.dumps(obj_x, ensure_ascii=False), f'Stray C-R42- in X-{176+k:04d}'
    de.append(obj_x)
app('ledger/dead_ends.jsonl', de)

L2 = rd('ledger/ledger.jsonl')
src_cnt = {}
for item in L2[-9:]:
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

# Full CRLF / JSON / dep / stray checks
for jf in ['ledger/ledger.jsonl', 'formal/queue.jsonl', 'ledger/dead_ends.jsonl', 'record/attempts.jsonl']:
    raw = open(jf, 'rb').read()
    assert b'\n' not in raw.replace(b'\r\n', b''), f'Bare LF in {jf}'
    for ln in raw.decode('utf-8').splitlines():
        if ln.strip():
            json.loads(ln)

assert len(L2) == 495, len(L2)
X2 = rd('ledger/dead_ends.jsonl')
assert len(X2) == 184, len(X2)
A2 = rd('record/attempts.jsonl')
assert len(A2) == 161, len(A2)
ids2 = {o['id'] for o in L2}
for o in L2[-9:]:
    for d in o['depends_on']:
        assert d in ids2, (o['id'], d)
    assert 'C-R42-' not in o['statement'], o['id']
print(f'SUCCESS: ledger={len(L2)} (+9: L-0487..L-0495), dead_ends={len(X2)} (+9: X-0176..X-0184), attempts={len(A2)} (+3)')
print('Counts by slot:', src_cnt)
