import json,re,os
C=[];X=[]
for n,i in zip((1144,1145),("P12","P3")):
    if not os.path.exists(f'record/calls/{n}-15-R29-{i}.json'): continue
    d=json.load(open(f'record/calls/{n}-15-R29-{i}.json',encoding='utf-8')); C+=d['lemma_candidates']; X+=d['dead_ends']
for c in C:
    if c['provisional_id']=='C-R29-24' and 'L-0006' not in c['depends_on']: c['depends_on']=sorted(c['depends_on']+['L-0006'])  # 監査役の申し送り
S=json.load(open('.agents/skills/solve/references/schemas/15.json',encoding='utf-8'))
req=S['properties']['lemma_candidates']['items']['required']
json.dump({'lemma_candidates':C,'dead_ends':X},open('rounds/R29/audit.json','w',encoding='utf-8',newline='\n'),ensure_ascii=False,indent=2)
rd=lambda f:{o['id']:o for o in (json.loads(l) for l in open(f,encoding='utf-8') if l.strip())}
L=rd('ledger/ledger.jsonl');D=rd('ledger/dead_ends.jsonl');by={c['provisional_id']:c for c in C}
for c in C:
    m=[k for k in req if k not in c]; i=c['provisional_id']
    t=f"# {i}\n\n## 主張\n{c['statement']}\n\n## 仮定\n"+''.join(f'- {h}\n' for h in c['hypotheses'])+f"\n## 依存\n{', '.join(c['depends_on'])}\n\n## 証明\n{c['proof']}\n\n## 未確認の前提（監査役の申告）\n"+''.join(f'- {h}\n' for h in c['unverified_premises'])
    ids=set(re.findall(r'\b[LX]-\d{4}\b|C-R29-\d\d',t))-{i}
    t+="\n---\n# 引用された台帳の補題と、同じラウンドの候補（主張だけ）\n\n"
    for j in sorted(ids):
        if j in L: t+=f"## {j} [{L[j]['status']}/{L[j]['formal_status']}]\n仮定: {L[j].get('hypotheses')}\n{L[j]['statement']}\n\n"
        elif j in D: t+=f"## {j} 行き止まり\n{D[j]['statement']}\n\n"
        elif j in by: t+=f"## {j} [同じラウンドの候補。別に検証中。成り立つと仮定してよい]\n仮定: {by[j]['hypotheses']}\n{by[j]['statement']}\n\n"
        else: print('NOT FOUND',i,j)
    miss=[j for j in ids if j not in c['depends_on']]
    open(f'record/scratch/R29/cands/{i}.md','w',encoding='utf-8',newline='\n').write(t)
    print(i,'missing',m,'stmt',len(c['statement']),'proof',len(c['proof']),'deps',c['depends_on'],'引用だけ',miss,'| 前提',[u[:60] for u in c['unverified_premises']],c['source'])
for x in X: print(x['statement'][:150],'|',x.get('counterexample','')[:200])
