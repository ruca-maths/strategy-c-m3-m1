"""Permanent mark_verified.py <L-id> <FT-id> <round> <notes> <fid-json>
Supports both new and old ledger/proofs/L-xxxx.md header formats, auto-appends FT id,
asserts axioms <= {propext, Classical.choice, Quot.sound}, and preserves JSONL CRLF.
"""
import json, pathlib, sys

if len(sys.argv) < 6:
    raise SystemExit("Usage: python record/scratch/mark_verified.py <L-id> <FT-id> <round> <notes> <fid-json>")

i, ft, R, notes, fid_path = sys.argv[1:6]
n = i.replace('-', '')
chk = json.load(open(f'formal/checks/{n}.json', encoding='utf-8-sig'))
assert chk['status'] == 'verified' and all(c['result'] == 'PASS' for c in chk['checks']), chk

def edit_jsonl(f, key, val):
    raw = open(f, 'rb').read().decode('utf-8')
    ls = raw.split('\n')
    k = 0
    prev = None
    for j, l in enumerate(ls):
        if l.strip():
            o = json.loads(l)
            if o['id'] == i:
                prev = o.get('provisional_id')
                o[key] = val
                ls[j] = json.dumps(o, ensure_ascii=False) + ('\r' if l.endswith('\r') else '')
                k += 1
    assert k == 1, (f, k)
    open(f, 'w', encoding='utf-8', newline='').write('\n'.join(ls))
    return prev

pid = edit_jsonl('ledger/ledger.jsonl', 'formal_status', '形式検証済み')
edit_jsonl('formal/queue.jsonl', 'status', 'verified')

p = pathlib.Path(f'ledger/proofs/{i}.md')
b = p.read_text(encoding='utf-8')
if '形式状態: 未着手' in b:
    b2 = b.replace('形式状態: 未着手', f'形式状態: 形式検証済み ({ft})', 1)
else:
    lines = b.splitlines(keepends=True)
    inserted = False
    for idx, ln in enumerate(lines):
        if ln.startswith('仮ID '):
            lines[idx] = ln.rstrip('\r\n') + f' ／ 形式状態: 形式検証済み ({ft})\n'
            inserted = True
            break
    assert inserted, f'Could not find header line in {p}'
    b2 = ''.join(lines)
assert b != b2
p.write_text(b2, encoding='utf-8', newline='\n')

fid = json.load(open(fid_path, encoding='utf-8'))
axioms = [c for c in chk['checks'] if c['name'] == 'axioms'][0]['axioms']
assert set(axioms) <= {'propext', 'Classical.choice', 'Quot.sound'}, f'Unexpected axioms: {axioms}'

report = dict(
    report_id=ft,
    round=R,
    lemma_id=i,
    provisional_id=pid,
    decl=f'Proj.{n}',
    stmt=f'Proj.{n}.Stmt',
    stmt_file=f'lean/Proj/Statements/{n}.lean',
    proof_file=f'lean/Proj/Lemmas/{n}.lean',
    fidelity_verdict=fid['verdict'],
    fidelity_confidence=fid['confidence'],
    check_status='verified',
    check_file=f'formal/checks/{n}.json',
    formal_status='形式検証済み',
    axioms=axioms,
    notes=notes,
)
pathlib.Path(f'formal/reports/{ft}.json').write_text(
    json.dumps(report, ensure_ascii=False, indent=2) + '\n',
    encoding='utf-8',
    newline='\n',
)
print(f'MARKED VERIFIED: {i} -> {ft}, axioms={axioms}')
