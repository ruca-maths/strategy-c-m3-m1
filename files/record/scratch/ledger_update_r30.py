import json,re
R='R30';B=390;XB=136
A=json.load(open(f'rounds/{R}/audit.json',encoding='utf-8'))
rd=lambda f:[json.loads(l) for l in open(f,encoding='utf-8') if l.strip()]
L=rd('ledger/ledger.jsonl');X=rd('ledger/dead_ends.jsonl')
assert len(L)==B-1 and len(X)==XB-1
C=A['lemma_candidates']; V={c['provisional_id']:json.load(open(f"rounds/{R}/verdicts/{c['provisional_id']}.json",encoding='utf-8')) for c in C}
b=json.load(open(f'rounds/{R}/verdicts/C-R30-08-b.json',encoding='utf-8'))
assert len(C)==19 and all(v['verdict'] in('合格','前提つき合格') for v in V.values()) and b['verdict']in('合格','前提つき合格')
M={c['provisional_id']:f'L-{B+k:04d}' for k,c in enumerate(C)}
def r(o):
    if isinstance(o,str):
        for a,n in M.items(): o=o.replace('`['+a+']`',a).replace('['+a+']',a).replace('`'+a+'`',a).replace(a,'['+n+']')
        return o
    if isinstance(o,list): return [r(x) for x in o]
    return o
app=lambda f,o:open(f,'a',encoding='utf-8',newline='').write(json.dumps(o,ensure_ascii=False)+'\r\n')
N={'C-R30-08':' 性質 (P) を持つ M_3 空間は M_1（(H15)、Mizokami–Shimane 2000, Thm 15）の台帳内の証明。独立の単独判定 2 件（rounds/R30/verdicts/C-R30-08.json、-b.json）はいずれも前提つき合格で、前提は同ラウンドの下位の候補（すべて採択）。機械検証はしていない。','C-R30-11':' (H15) を台帳の補題にしたので、L-0370(3) の同値は仮定なしになる。「主定理は孤立点が稠密な場合に帰着した」と書いてよいのはこの非形式検証済みの鎖による（形式検証はしていない）。'}
for c in C:
    p=c['provisional_id'];i=M[p];v=V[p];d=[re.sub(r'[\[\]`]','',x) for x in r(c['depends_on'])];d=sorted(set(d));f=c.get('formalization') or {}
    if not isinstance(f,dict): f={'split':f}
    conf=min(v['confidence'],b['confidence']) if p=='C-R30-08' else v['confidence']
    un=[u for u in (c.get('unverified_premises') or []) if u]
    note=f"{R} 単独検証: {v['verdict']}（confidence: {conf}）。同ラウンドの依存先もすべて採択済み。軽微な注記 {len(v['issues'])} 件（rounds/{R}/verdicts/{p}.json）。"+N.get(p,'')
    st=r(c['statement']);hy=r(c['hypotheses'])
    app('ledger/ledger.jsonl',dict(id=i,provisional_id=p,statement=st,hypotheses=hy,depends_on=d,unverified_premises=un,status='非形式検証済み',formal_status='未着手',source=c['source'],round=R,confidence=conf,difficulty=f.get('difficulty','M'),proof_file=f'ledger/proofs/{i}.md',notes=note))
    app('formal/queue.jsonl',dict(id=i,provisional_id=p,priority=int(i[2:]),difficulty=f.get('difficulty','M'),source=c['source'],round=R,status='queued',split_note=str(f.get('split') or ''),statement=st))
    t=f"# {i}\n\n- **仮ID**: {p}\n- **出典**: {c['source']}（ラウンド {R}）\n- **状態**: 非形式検証済み（形式状態: 未着手）\n- **検証判定**: {v['verdict']}（confidence: {conf}）\n\n## 主張\n{st}\n\n## 仮定\n"+''.join(f'- {h}\n' for h in hy)+"\n## 依存補題\n"+''.join(f'- [{x}]\n' for x in d)+"\n## 未検証の前提\n"+(''.join(f'- {u}\n' for u in un) or 'なし\n')+f"\n## 証明\n{r(c['proof'])}\n\n## 検証注記（軽微）\n"+(''.join(f"- {q.get('location')}: {q.get('description')}\n" for q in r([]) or v['issues']) or 'なし\n')
    open(f'ledger/proofs/{i}.md','w',encoding='utf-8',newline='\r\n').write(t); print(i,p,v['verdict'],conf,d,un)
for k,x in enumerate(A['dead_ends']):
    app('ledger/dead_ends.jsonl',dict(id=f'X-{XB+k:04d}',round=R,source=r(x.get('source','')),statement=r(x.get('statement','')),counterexample=r(x.get('counterexample','')),how_verified=r(x.get('how_verified',''))+' （進行役の注：引用した R30 の候補はすべて単独検証に合格し、台帳に登録済み。）')); print(f'X-{XB+k:04d}',str(x.get('statement'))[:80])
for n in ['L-0370']:
    lines=open('ledger/ledger.jsonl','rb').read().split(b'\n')
    for k,l in enumerate(lines):
        if l.strip() and json.loads(l)['id']==n:
            d=json.loads(l);d['notes']+=f" 【R30】(H15) は {M['C-R30-08']} として台帳に入り、(3) の同値は {M['C-R30-11']} で仮定なしになった（非形式検証済み）。";lines[k]=json.dumps(d,ensure_ascii=False).encode()+(b'\r' if l.endswith(b'\r') else b'')
    open('ledger/ledger.jsonl','wb').write(b'\n'.join(lines))
P=json.load(open(f'rounds/{R}/plan.json',encoding='utf-8'))
src={}
for c in C:
    m=re.match(r'R30-(P\d)',c['source'])
    if m: src[m.group(1)]=src.get(m.group(1),0)+1
for s in P['slots']:
    n=s['slot'];v=json.load(open(f'rounds/{R}/verdicts/{n}.json',encoding='utf-8'))
    app('record/attempts.jsonl',dict(round=R,slot=n,direction=f"{s['type']}: "+s['target'][:60],goal=s['target'],verdict=v['verdict'],confidence=v['confidence'],target_match=v['target_match'],lemma_count=src.get(n,0),unverified_premises=v.get('unverified_premises',[]),draft_file=f'rounds/{R}/drafts/{n}.md',verdict_file=f'rounds/{R}/verdicts/{n}.json'))
S={o['id'] for o in rd('ledger/ledger.jsonl')};print(len(S),'依存切れ',[(o['id'],x) for o in rd('ledger/ledger.jsonl') for x in o['depends_on'] if x.startswith('L-') and x not in S])
