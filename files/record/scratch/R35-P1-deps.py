import json
L={}
for l in open('ledger/ledger.jsonl',encoding='utf-8'):
    if l.strip():
        d=json.loads(l); L[d['id']]=d
roots=['L-0002','L-0005','L-0157','L-0188','L-0254','L-0281','L-0290','L-0317','L-0376','L-0397']
seen=set(); st=list(roots)
while st:
    x=st.pop()
    if x in seen: continue
    seen.add(x); st+=L[x].get('depends_on',[])
from collections import Counter
print(len(seen), Counter(L[x]['status'] for x in seen))
print('forbidden:', sorted(seen & {'L-0161','L-0109','L-0246','L-0252'}))
for r in roots: print(r, L[r]['status'], L[r]['formal_status'])
def reach(a,b,s=None):
    s=s or set()
    for y in L[a].get('depends_on',[]):
        if y==b: return [a,b]
        if y in s: continue
        s.add(y); p=reach(y,b,s)
        if p: return [a]+p
for b in ['L-0109','L-0246','L-0252','L-0161']:
    for r in roots:
        p=reach(r,b)
        if p: print(p); break
