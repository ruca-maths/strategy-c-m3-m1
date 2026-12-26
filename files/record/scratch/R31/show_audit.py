import json
d = json.load(open('rounds/R31/audit.json', encoding='utf-8'))
print('=== CANDIDATES:', len(d['lemma_candidates']), '===')
for c in d['lemma_candidates']:
    sp = (c.get('formalization') or {}).get('split', '')
    tag = sp.split('／')[-1] if '／' in sp else sp[-60:]
    ov = c['overlap']['with'] if c.get('overlap') else None
    print(c['provisional_id'], '|', c['source'], '| deps=', c.get('depends_on'), '| unv=', len(c.get('unverified_premises', [])), '| ov=', ov, '| diff=', c['formalization']['difficulty'], '|', tag[:90])
print('\n=== DEAD ENDS:', len(d['dead_ends']), '===')
for i, x in enumerate(d['dead_ends'], 1):
    print(f"{i}. [{x['source']}] {x['statement'][:120]}...")
