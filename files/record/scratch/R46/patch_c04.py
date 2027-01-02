import json, pathlib

L = {o['id']: o for o in (json.loads(l) for l in open('ledger/ledger.jsonl', encoding='utf-8') if l.strip())}
p = pathlib.Path('record/scratch/R46/cands/C-R46-04.md')
t = p.read_text(encoding='utf-8')
old_dep = 'L-0039, L-0040, L-0188, L-0519, L-0533, C-R46-01'
assert old_dep in t, t.split('## 証明')[0][-300:]
t = t.replace(old_dep, 'L-0039, L-0040, L-0188, L-0515, L-0519, L-0533, C-R46-01', 1)
o = L['L-0515']
l515 = f"### L-0515（{o['status']} / {o['formal_status']}）\n{o['statement']}\n\n"
assert '### L-0519' in t
t = t.replace('### L-0519', l515 + '### L-0519', 1)
p.write_text(t, encoding='utf-8', newline='\n')
print('Patched C-R46-04.md successfully.')
