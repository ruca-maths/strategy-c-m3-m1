import json,re
d=json.load(open('rounds/R32/audit.json',encoding='utf-8'))
rd=lambda f:{o['id']:o for o in (json.loads(l) for l in open(f,encoding='utf-8') if l.strip())}
L=rd('ledger/ledger.jsonl');C={c['provisional_id']:c for c in d['lemma_candidates']}
for cid,c in C.items():
    hy=c['hypotheses'] if isinstance(c['hypotheses'],list) else [c['hypotheses']]
    t=f"# {cid}\n\n## 主張\n{c['statement']}\n\n## 仮定\n"+''.join(f'- {h}\n' for h in hy)+f"\n## 依存\n{', '.join(c['depends_on'])}\n\n## 証明\n{c['proof']}\n\n## 未確認の前提（監査役の申告）\n"+''.join(f'- {h}\n' for h in c['unverified_premises'])
    ids=set(re.findall(r'\bL-\d{4}\b|C-R32-\d\d',t))-{cid}
    t+="\n---\n# 引用された台帳の補題と、同じラウンドの候補（主張だけ）\n\n"
    for j in sorted(ids):
        if j in L: t+=f"## {j} [{L[j]['status']}/{L[j]['formal_status']}]\n仮定: {L[j].get('hypotheses')}\n{L[j]['statement']}\n\n"
        else: t+=f"## {j} [同じラウンドの候補。別に検証中。成り立つと仮定してよい]\n仮定: {C[j]['hypotheses']}\n{C[j]['statement']}\n\n"
    open(f'record/scratch/R32/cands/{cid}.md','w',encoding='utf-8',newline='\n').write(t); print(cid,len(t))
