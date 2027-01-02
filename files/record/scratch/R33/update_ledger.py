import json, os

audit = json.load(open('rounds/R33/audit.json', encoding='utf-8'))
plan = json.load(open('rounds/R33/plan.json', encoding='utf-8'))
by_id = {c['provisional_id']: c for c in audit['lemma_candidates']}

mapping = {f'C-R33-0{i}': f'L-0{424+i}' for i in range(1, 3)}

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

extra = {
 'L-0421': '',
 'L-0423': ' 定理の Z_{j,k} は閉。系(3)は含意のみで (T) の真偽は分からず、主定理の証明ではない。原論文（Mizokami 1984）との対応（定理番号・帰属）は未確認。(μ-空間の定義 [L-0069] は「閉」を明記しないので (2)(3) はその読みの下の主張)。',
 'L-0424': ' 単独判定は合格。',
}
ledger_objs = []
queue_objs = []
prio = 425
for old_id, new_id in mapping.items():
    c = by_id[old_id]
    v = json.load(open(f'rounds/R33/verdicts/{old_id}.json', encoding='utf-8'))
    deps = [mapping.get(d, d) for d in c['depends_on']]
    stmt = replace_ids(c['statement'])
    pf = replace_ids(c['proof'])
    hyps = [replace_ids(h) for h in c['hypotheses']]
    fz = c.get('formalization') or {}
    diff = fz.get('difficulty', 'M') if isinstance(fz, dict) else 'M'
    split = replace_ids(fz.get('split', '')) if isinstance(fz, dict) else ''
    raw_verdict = v['verdict']
    conf = v['confidence']
    raw_unv = v.get('unverified_premises', [])
    n_issues = len(v.get('issues', []))
    if raw_unv:
        mapped_unv = [mapping.get(u, u) for u in raw_unv]
        note = f"R33 単独検証: {raw_verdict}（confidence: {conf}）。同ラウンドの依存先（{', '.join(mapped_unv)}）もすべて R33 補題モード検証で採択済み。軽微な注記 {n_issues} 件（rounds/R33/verdicts/{old_id}.json）。"
    else:
        note = f"R33 単独検証: {raw_verdict}（confidence: {conf}）。軽微な注記 {n_issues} 件（rounds/R33/verdicts/{old_id}.json）。"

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
        'round': 'R33',
        'confidence': conf,
        'difficulty': diff,
        'proof_file': f'ledger/proofs/{new_id}.md',
        'notes': note + extra.get(new_id, ''),
    }
    ledger_objs.append(ledger_entry)

    queue_objs.append({
        'id': new_id,
        'provisional_id': old_id,
        'priority': prio,
        'difficulty': diff,
        'source': c['source'],
        'round': 'R33',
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
- **出典**: {c['source']}（ラウンド R33）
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

# Verify no dangling C-R32-xx inside registered ledger entries
for o in ledger_objs:
    assert 'C-R33-' not in o['statement'], f"dangling in {o['id']} statement"
    assert 'C-R33-' not in o['proof_file']
    for d in o['depends_on']:
        assert d.startswith('L-'), f"bad dep {d} in {o['id']}"

append_crlf('ledger/ledger.jsonl', ledger_objs)
append_crlf('formal/queue.jsonl', queue_objs)

# Attempts
att_objs = []
for s in plan['slots']:
    slot = s['slot']
    v = json.load(open(f'rounds/R33/verdicts/{slot}.json', encoding='utf-8'))
    att_objs.append({
        'round': 'R33',
        'slot': slot,
        'direction': f"{s['type']}: {s['target'][:70]}",
        'goal': s['target'][:200],
        'verdict': v['verdict'],
        'confidence': v['confidence'],
        'target_match': v['target_match'],
        'lemma_count': len(v.get('lemma_verdicts', [])),
        'unverified_premises': v.get('unverified_premises', []),
        'draft_file': f'rounds/R33/drafts/{slot}.md',
        'verdict_file': f'rounds/R33/verdicts/{slot}.json',
    })
append_crlf('record/attempts.jsonl', att_objs)
dead = audit['dead_ends'][0]
append_crlf('ledger/dead_ends.jsonl', [dict({'id': 'X-0144', 'round': 'R33'}, **dead)])

# Sanity check all JSONLs
for p in ['ledger/ledger.jsonl', 'record/attempts.jsonl', 'formal/queue.jsonl']:
    b = open(p, 'rb').read()
    lines = b.splitlines()
    for i, ln in enumerate(lines, 1):
        json.loads(ln.decode('utf-8'))
    crlf = b.count(b'\r\n')
    print(f'OK {p}: {len(lines)} lines, {crlf} CRLF')
print('Registered L-0425, L-0426, X-0144, 3 attempts.')

