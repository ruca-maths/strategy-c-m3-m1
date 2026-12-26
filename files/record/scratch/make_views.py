import json,sys,re
R=sys.argv[1]
rd=lambda f:[json.loads(l) for l in open(f,encoding='utf-8') if l.strip()]
sq=lambda s:re.sub(r'\s+',' ',str(s)).strip()
cut=lambda s,n:s if len(s)<=n else s[:n]+'...'
L=rd('ledger/ledger.jsonl')
with open(f'record/scratch/ledger_view_{R}.txt','w',encoding='utf-8',newline='\n') as f:
    for o in L:
        n=600 if int(o['id'][2:])>=184 else 260
        f.write(f"{o['id']} [{o['status']}/{o['formal_status']}] deps=[{','.join(o.get('depends_on') or [])}]: {cut(sq(o['statement']),n)}\n")
with open(f'record/scratch/dead_ends_view_{R}.txt','w',encoding='utf-8',newline='\n') as f:
    for o in rd('ledger/dead_ends.jsonl'):
        d=o.get('statement') or o.get('description') or o.get('approach') or ''
        w=o.get('counterexample') or o.get('reason') or o.get('why_failed') or ''
        f.write(f"{o['id']} ({o.get('round')}): {cut(sq(d),350)} | 反例/理由: {cut(sq(w),250)}\n")
with open(f'record/scratch/attempts_recent_{R}.txt','w',encoding='utf-8',newline='\n') as f:
    for o in rd('record/attempts.jsonl')[-16:]: f.write(json.dumps(o,ensure_ascii=False)+'\n')
