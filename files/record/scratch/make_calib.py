# make_calib.py <元の候補json> <新しい番号> <出力> <元=新,...> : 過去の不採択候補を無改変（仮の番号だけ置換）で今の書式に写す
import json,re,sys
src,new,out,maps=sys.argv[1:5]
c=json.load(open(src,encoding='utf-8'));old=c['provisional_id'];M=dict(x.split('=') for x in maps.split(','));M[old]=new
rd=lambda f:{o['id']:o for o in (json.loads(l) for l in open(f,encoding='utf-8') if l.strip())}
L=rd('ledger/ledger.jsonl')
def r(s):
    for a,b in M.items(): s=s.replace(a,'@@'+b[2:])
    return s.replace('@@','C-')
hy=c['hypotheses'] if isinstance(c['hypotheses'],list) else [c['hypotheses']]
t=f"# {new}\n\n## 主張\n{c['statement']}\n\n## 仮定\n"+''.join(f'- {h}\n' for h in hy)+f"\n## 依存\n{', '.join(c['depends_on'])}\n\n## 証明\n{c['proof']}\n\n## 未確認の前提（監査役の申告）\n"+''.join(f'- {h}\n' for h in c['unverified_premises'])
ids=set(re.findall(r'\bL-\d{4}\b|C-R\d\d-\d\d',t))-{old,new}
t+="\n---\n# 引用された台帳の補題と、同じラウンドの候補（主張だけ）\n\n"
for j in sorted(ids):
    if j in L: t+=f"## {j} [{L[j]['status']}/{L[j]['formal_status']}]\n仮定: {L[j].get('hypotheses')}\n{L[j]['statement']}\n\n"
    else:
        assert j in M,j
        d=json.load(open(src.replace(old,j),encoding='utf-8')); t+=f"## {j} [同じラウンドの候補。別に検証中。成り立つと仮定してよい]\n仮定: {d['hypotheses']}\n{d['statement']}\n\n"
t=r(t); print(sorted(set(re.findall(r'C-R\d\d-\d\d|R\d\d-P\d',t))),len(t),[(j,L[j]['status']) for j in ids if j in L and '失効' in L[j]['status']+L[j]['status']])
open(out,'w',encoding='utf-8',newline='\n').write(t)
