import json, pathlib, sys
R=sys.argv[1]
plan_path = pathlib.Path(f'rounds/{R}/plan.json')
if not plan_path.exists():
    sys.exit(f'ERROR: {plan_path} does not exist yet. Run c10-orchestrator and write plan.json before make_packs.py.')
rd=lambda f:{o['id']:o for o in (json.loads(l) for l in open(f,encoding='utf-8') if l.strip())}
L=rd('ledger/ledger.jsonl');X=rd('ledger/dead_ends.jsonl')
d=json.load(open(plan_path,encoding='utf-8'))
pathlib.Path(f'record/scratch/{R}').mkdir(parents=True, exist_ok=True)
for s in d['slots']:
    p=f"record/scratch/{R}/{s['slot']}"
    open(p+'-direction.md','w',encoding='utf-8',newline='\n').write(f"# {R}-{s['slot']}（{s['type']}、視点: {s['lens']}）\n\n## 標的\n{s['target']}\n\n## 理由\n{s['rationale']}\n\n## 関連\n{', '.join(s['related'])}\n")
    with open(p+'-related.md','w',encoding='utf-8',newline='\n') as f:
        for i in s['related']:
            if i in L:
                o=L[i];f.write(f"## {i} [{o['status']}/{o['formal_status']}] deps={o.get('depends_on')} 証明: {o.get('proof_file') or 'ledger/proofs/'+i+'.md'}\n仮定: {o.get('hypotheses')}\n{o['statement']}\n\n")
            elif i in X:
                o=X[i];f.write(f"## {i} 行き止まり\n{o.get('statement')}\n反例/理由: {o.get('counterexample') or o.get('reason')}\n\n")
            else: print('missing',i)
