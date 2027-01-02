import json,re
p='ledger/ledger.jsonl'
lines=open(p,'rb').read().split(b'\n')
def cut(s,a,b,new):
    i=s.index(a); j=s.index(b) if b else len(s)
    return s[:i]+new+s[j:]
v=json.load(open('record/calls/1169-13-recheck-L0157.json',encoding='utf-8'))['details']
# 検証者が示した (2)(b) の文言をそのまま使う
t=v[v.index('(2)(b) もし'):v.index('依存補題の整理')].strip()
done={}
for k,l in enumerate(lines):
    if not l.strip(): continue
    d=json.loads(l)
    if d['id']=='L-0106':
        d['statement']=cut(d['statement'],'   - (i) ある点','   - (ii) `[L-0035]`','   - (i) ある点 $p \\in X$ が CP 開近傍基を持たない（特に点 $p$ で第一可算でなく、$X$ は第一可算でない）；\n')
        d['notes']+=' 【2026-12-24 訂正】主張 3(i) の強い形（X∖{p} 上のどの推移的割当も分離しない）は、証明の手順 3a が主張 1 の裏を使っていて誤り。再判定（record/calls/1168）で (1)(2) は合格、(3) は (i) を弱めた形に直した。'
    elif d['id']=='L-0157':
        s=d['statement']; d['statement']=s[:s.index('- (2)(b) ')]+'- '+t
        d['notes']+=' 【2026-12-24 訂正】旧 (2)(b)(i) の二分岐は L-0106(3) の誤った形に依存していた。再判定（record/calls/1169）の文言に差し替えた。'
    else: continue
    lines[k]=json.dumps(d,ensure_ascii=False).encode()+(b'\r' if l.endswith(b'\r') else b'')
    done[d['id']]=d
open(p,'wb').write(b'\n'.join(lines))
for i,d in done.items():
    f=f'ledger/proofs/{i}.md'; s=open(f,encoding='utf-8',newline='').read()
    nl='\r\n' if '\r\n' in s else '\n'; s=s.replace('\r\n','\n')
    a=s.index('## 主張'); b=s.index('## 仮定')
    head=f'> **訂正（2026-12-24）**：下の主張は再判定後の形。証明のうち旧主張の強い形を導く箇所（L-0106 の手順 3a の末尾、またはそれを引用する箇所）は誤りで、使ってはいけない。旧版は git の履歴にある。再判定は record/calls/{"1168-13-recheck-L0106.json" if i=="L-0106" else "1169-13-recheck-L0157.json"}。\n\n'
    s=s[:a]+head+'## 主張\n'+d['statement']+'\n\n'+s[b:]
    s=s.replace('また $T_3$ 性（`[L-0002]`）と (1) の対偶により (i) が成り立つ。','(i) は `[L-0076]`(2)(i) と上の第一可算性の議論から直接従う。')
    open(f,'w',encoding='utf-8',newline=nl).write(s)
q='formal/queue.jsonl'
L=open(q,'rb').read().split(b'\n')
for k,l in enumerate(L):
    if l.strip():
        d=json.loads(l)
        if d.get('id') in done:
            d['statement']=done[d['id']]['statement']; L[k]=json.dumps(d,ensure_ascii=False).encode()+(b'\r' if l.endswith(b'\r') else b''); print('queue',d['id'])
open(q,'wb').write(b'\n'.join(L))
print(list(done)); print(t[:200])
