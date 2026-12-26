import json,re,sys
src,out=sys.argv[1:3]
rd=lambda f:{o['id']:o for o in (json.loads(l) for l in open(f,encoding='utf-8') if l.strip())}
L=rd('ledger/ledger.jsonl');X=rd('ledger/dead_ends.jsonl')
t=open(src,encoding='utf-8').read()
ids=sorted(set(re.findall(r'\b[LX]-\d{4}\b',t)))
with open(out,'w',encoding='utf-8',newline='\n') as f:
    for i in ids:
        if i in L:
            o=L[i];f.write(f"## {i} [{o['status']}/{o['formal_status']}] 証明: {o.get('proof_file') or 'ledger/proofs/'+i+'.md'}\n仮定: {o.get('hypotheses')}\n{o['statement']}\n\n")
        elif i in X: f.write(f"## {i} 行き止まり\n{X[i].get('statement')}\n\n")
        else: print('NOT FOUND',i)
print(src,len(ids))
