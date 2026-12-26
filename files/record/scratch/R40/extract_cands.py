import json,re
R='R40'
rd=lambda f:{o['id']:o for o in (json.loads(l) for l in open(f,encoding='utf-8') if l.strip())}
L=rd('ledger/ledger.jsonl')
d=json.load(open('record/calls/1478-15-R40-audit.json',encoding='utf-8'))
cs={c['provisional_id']:c for c in d['lemma_candidates']}
p=cs['C-R40-06'];bad="$1-2^{-n'}$ の形の式で "
assert p['proof'].count(bad)==1; p['proof']=p['proof'].replace(bad,'')
import copy
# C-R40-05 の単独判定（軽微な欠陥、(e) の引用）の suggested_fix を当てた修正版を C-R40-09 とする
v=json.load(open('rounds/R40/verdicts/C-R40-05.json',encoding='utf-8'));fix=re.search('「(.*)」',v['issues'][0]['suggested_fix'],re.S).group(1)
n=copy.deepcopy(cs['C-R40-05']);n['provisional_id']='C-R40-09'
old=r'$F_R=\bigcap_{(x,y)\in R}\{f\in E:|f(x)|-|f(y)|\ge0\}$ で、点の評価は $E$ 上連続 [L-0062](1) なので、$F_R$ は閉である。'
assert n['proof'].count(old)==1
n['proof']=n['proof'].replace(old,r'$F_R=\bigcap_{(x,y)\in R}\{f\in E:|f(x)|-|f(y)|\ge0\}$ である。'+fix);n['repair_of']='C-R40-05'
for k in('C-R40-06','C-R40-07'):
    for f in('statement','proof','hypotheses','depends_on'):
        cs[k][f]=json.loads(json.dumps(cs[k][f],ensure_ascii=False).replace('C-R40-05','C-R40-09'))
o='点の評価の連続性 [L-0062](1) より閉';assert p['proof'].count(o)==1
p['proof']=p['proof'].replace(o,r'点の評価の連続性（[L-0062](1) で $K=\{x\}$ とした近傍 $B(f;\{x\},\varepsilon)$ による）より閉')
d['lemma_candidates'].append(n);cs['C-R40-09']=n
json.dump(d,open('rounds/R40/audit.json','w',encoding='utf-8',newline='\n'),ensure_ascii=False,indent=2)
def out(c,pid):
    ids=set(re.findall(r'\bL-\d{4}\b|C-R40-\d\d',json.dumps([c['statement'],c['proof'],c['hypotheses'],c['depends_on']],ensure_ascii=False)))-{c['provisional_id'],pid}
    t=f"# {pid}\n\n## 主張\n{c['statement']}\n\n## 仮定\n"+''.join(f'- {h}\n' for h in c['hypotheses'])+f"\n## 依存\n{', '.join(c['depends_on']) or 'なし'}\n\n## 証明\n{c['proof']}\n\n---\n# 引用された台帳の補題と、同じラウンドの候補（主張だけ）\n\n"
    for j in sorted(ids):
        if j in L:t+=f"## {j} [{L[j]['status']}/{L[j]['formal_status']}]\n仮定: {L[j].get('hypotheses')}\n{L[j]['statement']}\n\n"
        else:t+=f"## {j} [同じラウンドの候補。別に検証中。成り立つと仮定してよい]\n仮定: {cs[j]['hypotheses']}\n{cs[j]['statement']}\n\n"
    open(f'record/scratch/{R}/cands/{pid}.md','w',encoding='utf-8',newline='\n').write(t);print(pid,len(t),sorted(ids))
for k,c in cs.items():out(c,k)
# 較正
c=dict(cs['C-R40-09']);pr=c['proof']
i7=pr.index('7. $s\\in J$');i9=pr.index('9. $\\Phi:=')
new=r"""7. $s\in J$ を固定する。$p_s\notin\uparrow C'$ なので、$\succeq$ の定義から $f_s\in F_R$ で、全ての $c\in C'$ について $|f_s(p_s)|<|f_s(c)|$ となるものがある。$|f_s|$ は連続で $C'$ は空でないコンパクト集合なので、$m_s:=\min_{C'}|f_s|$ が存在し、$|f_s(p_s)|<m_s$ である。
8. $|f_s(p_s)|<a_s<b_s<m_s$ となる実数をとり、$\tau_s(t):=\min(1,\max(0,(t-a_s)/(b_s-a_s)))$（$[0,\infty)\to[0,1]$、連続、非減少）、$\varphi_s:=\tau_s\circ|f_s|$ とおく。(c)(d) より $\varphi_s\in M_+$ で、$\varphi_s(p_s)=0$、$C'$ 上で $\varphi_s=1$、値は $[0,1]$ に入る。
"""
c['proof']=pr[:i7]+new+pr[i9:]
out(c,'C-R40-08')
