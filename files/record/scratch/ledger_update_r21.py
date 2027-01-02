import json,re
A=json.load(open('rounds/R21/audit.json',encoding='utf-8'))
L=[json.loads(l) for l in open('ledger/ledger.jsonl',encoding='utf-8') if l.strip()]
X=[json.loads(l) for l in open('ledger/dead_ends.jsonl',encoding='utf-8') if l.strip()]
assert len(L)==262 and len(X)==93
C=A['lemma_candidates']; V={c['provisional_id']:json.load(open(f"rounds/R21/verdicts/{c['provisional_id']}.json",encoding='utf-8')) for c in C}
assert all(v['verdict'] in('合格','前提つき合格') for v in V.values())
M={c['provisional_id']:f'L-{263+k:04d}' for k,c in enumerate(C)}
def r(o):
    if isinstance(o,str):
        for a,b in M.items(): o=o.replace(a,b)
        return o.replace('part4 の行き止まりを参照','`[X-0096]` を参照')
    if isinstance(o,list): return [r(x) for x in o]
    if isinstance(o,dict): return {k:r(v) for k,v in o.items()}
    return o
extra={'C-R21-03':['L-0189'],'C-R21-04':['L-0212'],'C-R21-07':['L-0184'],'C-R21-09':['L-0188','L-0189'],'C-R21-10':['L-0178'],'C-R21-11':['L-0189']}
app=lambda f,o:open(f,'a',encoding='utf-8',newline='').write(json.dumps(o,ensure_ascii=False)+'\r\n')
for c in C:
    p=c['provisional_id'];i=M[p];v=V[p];d=sorted(set(r(c['depends_on']))|set(extra.get(p,[])));f=c.get('formalization') or {}
    un=r(c['unverified_premises']); iss=len(v['issues'])
    note=f"R21 単独検証: {v['verdict']}（confidence: {v['confidence']}）。同ラウンドの依存先もすべて採択済み。軽微な注記 {iss} 件（rounds/R21/verdicts/{p}.json）。"
    if p in extra: note+=f" 定義の参照に使う {', '.join(extra[p])} を依存に追加。"
    if p=='C-R21-08': note+=' (3) は L-0140(1) と L-0182 からも従い、L-0261(2b) の閉近傍基の部分、L-0152(2)、L-0182 を含む（検証者の指摘）。'
    if p=='C-R21-03': note+=' L-0246(1) と L-0252(2) の仮定を満たす空間は存在しない。この 2 つは今後の探索で使わない。'
    st=r(c['statement'])
    app('ledger/ledger.jsonl',dict(id=i,provisional_id=p,statement=st,hypotheses=r(c['hypotheses']),depends_on=d,unverified_premises=un,status='非形式検証済み',formal_status='未着手',source=c['source'],round='R21',confidence=v['confidence'],difficulty=f.get('difficulty','M'),proof_file=f'ledger/proofs/{i}.md',notes=note))
    app('formal/queue.jsonl',dict(id=i,provisional_id=p,priority=int(i[2:]),difficulty=f.get('difficulty','M'),source=c['source'],round='R21',status='queued',split_note=r(str(f.get('split') or '')),statement=st))
    t=f"# {i}\n\n- **仮ID**: {p}\n- **出典**: {c['source']}（ラウンド R21）\n- **状態**: 非形式検証済み（形式状態: 未着手）\n- **検証判定**: {v['verdict']}（confidence: {v['confidence']}）\n- **難易度見積もり**: {f.get('difficulty','M')}\n\n## 主張\n{st}\n\n## 仮定\n"+''.join(f'- {h}\n' for h in r(c['hypotheses']))+"\n## 依存補題\n"+''.join(f'- [{x}]\n' for x in d)+"\n## 未検証の前提\n"+(''.join(f'- {u}\n' for u in un) or 'なし\n')+f"\n## 証明\n{r(c['proof'])}\n\n## 検証注記（軽微）\n"+(''.join(f"- {q['location']}: {q['description']}\n" for q in r(v['issues'])) or 'なし\n')
    open(f'ledger/proofs/{i}.md','w',encoding='utf-8',newline='\r\n').write(t); print(i,p,c['source'],v['verdict'],v['confidence'],d)
for k,x in enumerate(A['dead_ends']):
    x=r(x); app('ledger/dead_ends.jsonl',dict(id=f'X-{94+k:04d}',round='R21',source=x.get('source',''),statement=x['statement'],counterexample=x.get('counterexample',''),how_verified=x.get('how_verified','')))
P=json.load(open('rounds/R21/plan.json',encoding='utf-8'))
src={'P1':3,'P2':1,'P3':3,'P4':3}
for s in P['slots']:
    n=s['slot'];v=json.load(open(f'rounds/R21/verdicts/{n}.json',encoding='utf-8'))
    app('record/attempts.jsonl',dict(round='R21',slot=n,direction=f"{s['type']}: "+s['target'][:60],goal=s['target'],verdict=v['verdict'],confidence=v['confidence'],target_match=v['target_match'],lemma_count=src[n],unverified_premises=v['unverified_premises'],draft_file=f'rounds/R21/drafts/{n}.md',verdict_file=f'rounds/R21/verdicts/{n}.json'))
# 状態欄の同期
S={o['id']:o['formal_status'] for o in map(json.loads,open('ledger/ledger.jsonl',encoding='utf-8'))}
fix=[]
for i,s in S.items():
    b=open(f'ledger/proofs/{i}.md',encoding='utf-8',newline='').read()
    b2=re.sub(r'(- \*\*状態\*\*: [^\r\n]*形式状態: )未着手(）)',lambda m:m.group(1)+s+m.group(2),b,count=1)
    if b2!=b: open(f'ledger/proofs/{i}.md','w',encoding='utf-8',newline='').write(b2); fix.append(i)
print('状態欄を同期',fix)
ids=set(S); print('依存切れ',[(o['id'],x) for o in map(json.loads,open('ledger/ledger.jsonl',encoding='utf-8')) for x in o['depends_on'] if x not in ids and x.startswith('L-')])
