import json,re
L={d['id']:d for d in map(json.loads,open('ledger/ledger.jsonl',encoding='utf-8'))}
C={}
for f in ['record/calls/1181-15-R30-P12.json','record/calls/1182-15-R30-P3.json']:
    for c in json.load(open(f,encoding='utf-8'))['lemma_candidates']: C[c['provisional_id']]=c
for i,c in C.items():
    s=[f"# {i}\n\n## 主張\n{c['statement']}\n\n## 仮定\n"+''.join(f"- {h}\n" for h in c['hypotheses'] if h)+f"\n## 依存\n{', '.join(c['depends_on'])}\n\n## 証明\n{c['proof']}\n"]
    if c.get('unverified_premises'): s.append('\n## 未検証の前提\n'+''.join(f'- {u}\n' for u in c['unverified_premises']))
    s.append('\n## 依存の主張\n')
    for d in c['depends_on']:
        k=d.strip('[]')
        if k in L: s.append(f"### {k}（台帳: {L[k]['status']}）\n{L[k]['statement']}\n仮定: {L[k].get('hypotheses')}\n")
        elif k in C: s.append(f"### {k}（同じラウンドの候補。まだ台帳になく、別に単独判定中）\n{C[k]['statement']}\n仮定: {C[k]['hypotheses']}\n")
        else: print(i,'unknown dep',d)
    open(f'record/scratch/R30/cands/{i}.md','w',encoding='utf-8',newline='\n').write('\n'.join(s))
    print(i,c['depends_on'],len(c['proof']),c['source'])
