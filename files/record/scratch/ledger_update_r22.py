import json,re
R='R22';B=275;XB=97
A=json.load(open(f'rounds/{R}/audit.json',encoding='utf-8'))
rd=lambda f:[json.loads(l) for l in open(f,encoding='utf-8') if l.strip()]
L=rd('ledger/ledger.jsonl');X=rd('ledger/dead_ends.jsonl')
assert len(L)==B-1 and len(X)==XB-1
C=A['lemma_candidates']; V={c['provisional_id']:json.load(open(f"rounds/{R}/verdicts/{c['provisional_id']}.json",encoding='utf-8')) for c in C}
assert len(C)==12 and all(v['verdict'] in('合格','前提つき合格') for v in V.values())
M={c['provisional_id']:f'L-{B+k:04d}' for k,c in enumerate(C)}
def r(o):
    if isinstance(o,str):
        for a,b in M.items(): o=o.replace('`'+a+'`','`['+b+']`').replace(a,b)
        return o.replace('（台帳登録時に ID 置換）','')
    if isinstance(o,list): return [r(x) for x in o]
    if isinstance(o,dict): return {k:r(v) for k,v in o.items()}
    return o
app=lambda f,o:open(f,'a',encoding='utf-8',newline='').write(json.dumps(o,ensure_ascii=False)+'\r\n')
extra={'C-R22-04':['L-0263'],'C-R22-09':['L-0184']}
N={'C-R22-07':' この補題により、L-0151(1)・L-0192(1) の逆向きと L-0224(3) の逆向き (i)⇒(ii) は M_3 空間で成り立つ（引用するときは、これらの補題の逆としてではなくこの補題を引用する）。',
   'C-R22-11':' 横断検証が証明の案を示し、監査役が書き下したもの。(3) は主定理との同値であり、主定理の真偽は決めていない。依存に循環はない（C-R22-03 と C-R22-07→06→05 はこの補題に依存しない）。',
   'C-R22-12':' 横断検証が証明の案を示し、監査役が書き下したもの。',
   'C-R22-04':' R22-P1/D-L2 はこの補題に含まれるので、別に登録していない。'}
for c in C:
    p=c['provisional_id'];i=M[p];v=V[p];d=sorted(set(r(c['depends_on']))|set(extra.get(p,[])));f=c.get('formalization') or {}
    un=[u for u in r(c['unverified_premises']) if '同ラウンドの候補' not in u and '個別に判定されていない' not in u]
    note=f"{R} 単独検証: {v['verdict']}（confidence: {v['confidence']}）。同ラウンドの依存先もすべて採択済み。軽微な注記 {len(v['issues'])} 件（rounds/{R}/verdicts/{p}.json）。"+N.get(p,'')
    if p in extra: note+=f" 参照に使う {', '.join(extra[p])} を依存に追加。"
    st=r(c['statement'])
    app('ledger/ledger.jsonl',dict(id=i,provisional_id=p,statement=st,hypotheses=r(c['hypotheses']),depends_on=d,unverified_premises=un,status='非形式検証済み',formal_status='未着手',source=r(c['source']),round=R,confidence=v['confidence'],difficulty=f.get('difficulty','M'),proof_file=f'ledger/proofs/{i}.md',notes=note))
    app('formal/queue.jsonl',dict(id=i,provisional_id=p,priority=int(i[2:]),difficulty=f.get('difficulty','M'),source=r(c['source']),round=R,status='queued',split_note=r(str(f.get('split') or '')),statement=st))
    t=f"# {i}\n\n- **仮ID**: {p}\n- **出典**: {r(c['source'])}（ラウンド {R}）\n- **状態**: 非形式検証済み（形式状態: 未着手）\n- **検証判定**: {v['verdict']}（confidence: {v['confidence']}）\n- **難易度見積もり**: {f.get('difficulty','M')}\n\n## 主張\n{st}\n\n## 仮定\n"+''.join(f'- {h}\n' for h in r(c['hypotheses']))+"\n## 依存補題\n"+''.join(f'- [{x}]\n' for x in d)+"\n## 未検証の前提\n"+(''.join(f'- {u}\n' for u in un) or 'なし\n')+f"\n## 証明\n{r(c['proof'])}\n\n## 検証注記（軽微）\n"+(''.join(f"- {q['location']}: {q['description']}\n" for q in r(v['issues'])) or 'なし\n')
    open(f'ledger/proofs/{i}.md','w',encoding='utf-8',newline='\r\n').write(t); print(i,p,v['verdict'],v['confidence'],d,un)
for k,x in enumerate(A['dead_ends']):
    x=r(x); app('ledger/dead_ends.jsonl',dict(id=f'X-{XB+k:04d}',round=R,source=x.get('source',''),statement=x['statement'],counterexample=x.get('counterexample',''),how_verified=x.get('how_verified',''))); print(f'X-{XB+k:04d}',x['statement'][:80])
P=json.load(open(f'rounds/{R}/plan.json',encoding='utf-8'))
src={}
for c in C:
    m=re.match(r'R22-(P\d)/',c['source'])
    if m: src[m.group(1)]=src.get(m.group(1),0)+1
print(src)
for s in P['slots']:
    n=s['slot'];v=json.load(open(f'rounds/{R}/verdicts/{n}.json',encoding='utf-8'))
    app('record/attempts.jsonl',dict(round=R,slot=n,direction=f"{s['type']}: "+s['target'][:60],goal=s['target'],verdict=v['verdict'],confidence=v['confidence'],target_match=v['target_match'],lemma_count=src.get(n,0),unverified_premises=v['unverified_premises'],draft_file=f'rounds/{R}/drafts/{n}.md',verdict_file=f'rounds/{R}/verdicts/{n}.json'))
# 既存の補題への注記（横断検証 suspected_ledger_errors。主張は変えない）
i7=M['C-R22-07'];i11=M['C-R22-11'];i6=M['C-R22-06']
add={'L-0217':f' 【R22 注記】未確定としていた命題 (i)（M_1 空間の全点が単一 CP 開近傍基を持つ）は {i7}(1)・{i6} で証明された。(ii) も {i7}(1) から従う（横断検証の指摘）。',
 'L-0224':f' 【R22 注記】(3) の見出し「厳密一方向」は、逆向きが偽という意味ではない（証明は逆を示していないと述べるだけ）。M_3 空間では {i7} から (i)⇒(ii) が成り立つ（横断検証の指摘）。',
 'L-0273':f' 【R22 注記】{i7}(2) より (3)(ii) の R_Y(Y) は常に Y に等しい。{i11} により、残る場合は A_H(Y)=∅ の空でない M_3 空間だけになり、(3) の場合分けは要らない。'}
ls=open('ledger/ledger.jsonl',encoding='utf-8',newline='').read().split('\n');k=0
for j,l in enumerate(ls):
    if l.strip():
        o=json.loads(l)
        if o['id'] in add: o['notes']=(o.get('notes') or '')+add[o['id']];ls[j]=json.dumps(o,ensure_ascii=False)+'\r';k+=1
assert k==3;open('ledger/ledger.jsonl','w',encoding='utf-8',newline='').write('\n'.join(ls))
S={o['id'] for o in rd('ledger/ledger.jsonl')};print(len(S),'依存切れ',[(o['id'],x) for o in rd('ledger/ledger.jsonl') for x in o['depends_on'] if x.startswith('L-') and x not in S])
