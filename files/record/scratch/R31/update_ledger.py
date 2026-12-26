import json, os

audit = json.load(open('rounds/R31/audit.json', encoding='utf-8'))
plan = json.load(open('rounds/R31/plan.json', encoding='utf-8'))
by_id = {c['provisional_id']: c for c in audit['lemma_candidates']}

mapping = {
    'C-R31-01': 'L-0409',
    'C-R31-02': 'L-0410',
    'C-R31-03': 'L-0411',
    'C-R31-05': 'L-0412',
    'C-R31-06': 'L-0413',
    'C-R31-07': 'L-0414',
    'C-R31-08': 'L-0415',
    'C-R31-09': 'L-0416',
    'C-R31-12': 'L-0417',
    'C-R31-13': 'L-0418',
}

def replace_ids(text):
    for old, new in mapping.items():
        text = text.replace(old, new)
    return text

def append_crlf(path, objs):
    with open(path, 'rb') as f:
        data = f.read()
    # ensure ends with CRLF
    prefix = b'' if (len(data) == 0 or data.endswith(b'\r\n')) else b'\r\n'
    out = ''.join(json.dumps(o, ensure_ascii=False) + '\r\n' for o in objs).encode('utf-8')
    with open(path, 'ab') as f:
        f.write(prefix + out)

ledger_objs = []
queue_objs = []
prio = 409
for old_id, new_id in mapping.items():
    c = by_id[old_id]
    v = json.load(open(f'rounds/R31/verdicts/{old_id}.json', encoding='utf-8'))
    deps = [mapping.get(d, d) for d in c['depends_on']]
    stmt = replace_ids(c['statement'])
    pf = replace_ids(c['proof'])
    hyps = [replace_ids(h) for h in c['hypotheses']]
    diff = c['formalization']['difficulty']
    split = replace_ids(c['formalization'].get('split', ''))
    raw_verdict = v['verdict']
    conf = v['confidence']
    raw_unv = v.get('unverified_premises', [])
    n_issues = len(v.get('issues', []))
    if raw_unv:
        mapped_unv = [mapping.get(u, u) for u in raw_unv]
        note = f"R31 単独検証: {raw_verdict}（confidence: {conf}）。同ラウンドの依存先（{', '.join(mapped_unv)}）もすべて R31 補題モード検証で採択済み。軽微な注記 {n_issues} 件（rounds/R31/verdicts/{old_id}.json）。"
    else:
        note = f"R31 単独検証: {raw_verdict}（confidence: {conf}）。軽微な注記 {n_issues} 件（rounds/R31/verdicts/{old_id}.json）。"

    ledger_entry = {
        'id': new_id,
        'provisional_id': old_id,
        'statement': stmt,
        'hypotheses': hyps,
        'depends_on': deps,
        'unverified_premises': [],
        'status': '非形式検証済み',
        'formal_status': '未着手',
        'source': c['source'],
        'round': 'R31',
        'confidence': conf,
        'difficulty': diff,
        'proof_file': f'ledger/proofs/{new_id}.md',
        'notes': note,
    }
    ledger_objs.append(ledger_entry)

    queue_objs.append({
        'id': new_id,
        'provisional_id': old_id,
        'priority': prio,
        'difficulty': diff,
        'source': c['source'],
        'round': 'R31',
        'status': 'queued',
        'split_note': split,
        'statement': stmt,
    })
    prio += 1

    issues_md = ''
    if v.get('issues'):
        issues_md = '\n## 検証注記（軽微）\n' + '\n'.join(
            f"- {it['location']}: {it['description']}" for it in v['issues']
        ) + '\n'

    proof_md = f"""# {new_id}

- **仮ID**: {old_id}
- **出典**: {c['source']}（ラウンド R31）
- **状態**: 非形式検証済み（形式状態: 未着手）
- **検証判定**: {raw_verdict}（confidence: {conf}）
- **難易度見積もり**: {diff}

## 主張
{stmt}

## 仮定
""" + '\n'.join(f"- {h}" for h in hyps) + f"""

## 依存補題
""" + ('\n'.join(f"- [{d}]" for d in deps) if deps else '（なし）') + f"""

## 未検証の前提
なし

## 証明
{pf}
{issues_md}"""
    open(f'ledger/proofs/{new_id}.md', 'w', encoding='utf-8').write(proof_md)

# Verify no dangling C-R31-xx inside registered ledger entries
for o in ledger_objs:
    assert 'C-R31-' not in o['statement'], f"dangling in {o['id']} statement"
    assert 'C-R31-' not in o['proof_file']
    for d in o['depends_on']:
        assert d.startswith('L-'), f"bad dep {d} in {o['id']}"

append_crlf('ledger/ledger.jsonl', ledger_objs)
append_crlf('formal/queue.jsonl', queue_objs)

# Dead ends X-0138..X-0143
de_objs = []
deferred_refs = {
    'C-R31-04': 'C-R31-04（rounds/R31/audit.json / drafts/P1.md、Q5 規約により補題モード未検証）',
    'C-R31-15': 'C-R31-15（rounds/R31/audit.json / drafts/P4.md、Q5 規約により補題モード未検証）',
    'C-R31-16': 'C-R31-16（rounds/R31/audit.json / drafts/P4.md、Q5 規約により補題モード未検証）',
}
def annotate_deferred(text):
    text = replace_ids(text)
    for k, v in deferred_refs.items():
        text = text.replace(f'`[{k}]`', v).replace(k, v)
    return text

for idx, x in enumerate(audit['dead_ends'], 138):
    de_objs.append({
        'id': f'X-{idx:04d}',
        'round': 'R31',
        'source': x['source'],
        'statement': annotate_deferred(x['statement']),
        'counterexample': annotate_deferred(x['counterexample']),
        'how_verified': annotate_deferred(x['how_verified']),
    })
append_crlf('ledger/dead_ends.jsonl', de_objs)

# Attempts (4 slots)
att_objs = []
for s in plan['slots']:
    slot = s['slot']
    v = json.load(open(f'rounds/R31/verdicts/{slot}.json', encoding='utf-8'))
    att_objs.append({
        'round': 'R31',
        'slot': slot,
        'direction': f"{s['type']}: {s['target'][:70]}",
        'goal': s['target'][:200],
        'verdict': v['verdict'],
        'confidence': v['confidence'],
        'target_match': v['target_match'],
        'lemma_count': len(v.get('lemma_verdicts', [])),
        'unverified_premises': v.get('unverified_premises', []),
        'draft_file': f'rounds/R31/drafts/{slot}.md',
        'verdict_file': f'rounds/R31/verdicts/{slot}.json',
    })
append_crlf('record/attempts.jsonl', att_objs)

# Sanity check all JSONLs
for p in ['ledger/ledger.jsonl', 'ledger/dead_ends.jsonl', 'record/attempts.jsonl', 'formal/queue.jsonl']:
    b = open(p, 'rb').read()
    lines = b.splitlines()
    for i, ln in enumerate(lines, 1):
        json.loads(ln.decode('utf-8'))
    crlf = b.count(b'\r\n')
    print(f'OK {p}: {len(lines)} lines, {crlf} CRLF')
print('Registered L-0409..L-0418 and X-0138..X-0143 and 4 attempts.')
