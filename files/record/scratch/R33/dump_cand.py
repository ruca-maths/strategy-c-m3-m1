import json,re,sys
sys.stdout.reconfigure(encoding='utf-8')
d=json.load(open('rounds/R33/audit.json',encoding='utf-8'))
L={o['id']:o for o in (json.loads(l) for l in open('ledger/ledger.jsonl',encoding='utf-8') if l.strip())}
for c in d['lemma_candidates']:
    cid=c['provisional_id']
    hy=c['hypotheses'] if isinstance(c['hypotheses'],list) else [c['hypotheses']]
    t=f"# {cid}\n\n## 主張\n{c['statement']}\n\n## 仮定\n"+''.join(f'- {h}\n' for h in hy)+f"\n## 依存\n{', '.join(c['depends_on'])}\n\n## 証明\n{c['proof']}\n\n## 未確認の前提（監査役の申告）\n"+''.join(f'- {h}\n' for h in c['unverified_premises'])
    ids=sorted(set(re.findall(r'\bL-\d{4}\b',t)))
    t+="\n---\n# 引用された台帳の補題（主張だけ）\n\n"+''.join(f"## [{j}] ({L[j]['status']})\n{L[j]['statement']}\n\n" for j in ids if j in L)
    open(f'record/scratch/R33/cands/{cid}.md','w',encoding='utf-8',newline='\n').write(t)
    print(cid, c['source'], c['depends_on'], len(c['proof']))
    print(c['statement'][:1500]); print('---PROOF'); print(c['proof'])
for x in d['dead_ends']: print(json.dumps(x,ensure_ascii=False))
