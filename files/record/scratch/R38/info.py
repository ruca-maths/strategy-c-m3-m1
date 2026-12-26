import json, pathlib
a = json.loads(pathlib.Path(r'rounds/R38/audit.json').read_text(encoding='utf-8'))
for c in a['lemma_candidates']:
    pid = c['provisional_id']
    md = pathlib.Path(f'record/scratch/R38/cands/{pid}.md')
    sz = md.stat().st_size if md.exists() else -1
    print(f"{pid} | {c.get('source')} | sz={sz} | deps={c.get('depends_on')} | unv={c.get('unverified_premises')}")
print('DEAD ENDS:', len(a['dead_ends']))
for i, d in enumerate(a['dead_ends'], 1):
    print(f"  DE-{i}: {d.get('source')} | {d.get('statement','')[:100]}")
sp = pathlib.Path('record/STATE.md')
t = sp.read_text(encoding='utf-8')
if '呼び出し回数: 1416' in t:
    sp.write_text(t.replace('呼び出し回数: 1416', '呼び出し回数: 1417', 1), encoding='utf-8')
    print('STATE.md bumped 1416 -> 1417')
else:
    print('STATE.md already updated or different')
