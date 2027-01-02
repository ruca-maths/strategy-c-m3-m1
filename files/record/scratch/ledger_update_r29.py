import json,re
R='R29';B=370;XB=127
A=json.load(open(f'rounds/{R}/audit.json',encoding='utf-8'))
rd=lambda f:[json.loads(l) for l in open(f,encoding='utf-8') if l.strip()]
L=rd('ledger/ledger.jsonl');X=rd('ledger/dead_ends.jsonl')
assert len(L)==B-1 and len(X)==XB-1
NG=set()
C=[c for c in A['lemma_candidates'] if c['provisional_id'] not in NG]; V={c['provisional_id']:json.load(open(f"rounds/{R}/verdicts/{c['provisional_id']}.json",encoding='utf-8')) for c in C}
assert len(C)==20 and all(v['verdict'] in('合格','前提つき合格') for v in V.values())
M={c['provisional_id']:f'L-{B+k:04d}' for k,c in enumerate(C)}
def r(o):
    if isinstance(o,str):
        for a,b in M.items(): o=o.replace('`'+a+'`','`['+b+']`').replace(a,b)
        return o.replace('（台帳登録時に ID 置換）','')
    if isinstance(o,list): return [r(x) for x in o]
    if isinstance(o,dict): return {k:r(v) for k,v in o.items()}
    return o
app=lambda f,o:open(f,'a',encoding='utf-8',newline='').write(json.dumps(o,ensure_ascii=False)+'\r\n')
extra={'C-R29-15':['L-0378']}
N={'C-R29-01':' (3) は (H15)（Mizokami–Shimane 2000, Thm 15。原論文は未読）を仮定したときだけの同値。「主定理は孤立点が稠密な場合に帰着した」と書くときは、必ず (H15) を仮定と明記する。','C-R29-05':' 横断検証者の案を監査役が証明に書き、単独検証で確かめた。被覆条件は標的の言い換えで、残りを弱めていない。','C-R29-07':' [L-0254](3) の超限反復による系。','C-R29-11':' (3) は (H84)（Mizokami 1984。原論文は未読）を仮定したときだけ。(T) は Tamano 2001 の Question 2 と同値と文献の報告にある（literature/requests/Q-0029.md）。','C-R29-14':' この 2 つの族が σ-mosaical でないことだけを示す。C_k(P) が μ-空間かどうかは未決。','C-R29-17':' (Ta)（Tamano 1985。原論文は未読）を仮定したときだけの同値。C_k(P) が μ-空間かどうかは未決。','C-R29-18':' 逆像が全て稠密になる Φ だけを排除する。近傍基ごとに Φ を選ぶ必要があるとは言えない。','C-R29-24':' A(X) 全体や、台が 3 点以上の層が M_1 かどうかは扱わない。','C-R29-25':' A(E) が M_1 かどうかは未決。k-空間・逐次空間・μ-空間かどうかも確かめていない。'}
for c in C:
    p=c['provisional_id'];i=M[p];v=V[p];d=sorted(set(r(c['depends_on']))|set(extra.get(p,[])));f=c.get('formalization') or {}
    un=[u for u in r(c['unverified_premises']) if '同じラウンドの候補' not in u and '同ラウンドの候補' not in u and '3件はまだ' not in u and '個別に判定されていない' not in u and '横断検証' not in u and '独立の検証を受けていない' not in u]
    note=f"{R} 単独検証: {v['verdict']}（confidence: {v['confidence']}）。同ラウンドの依存先もすべて採択済み。軽微な注記 {len(v['issues'])} 件（rounds/{R}/verdicts/{p}.json）。"+N.get(p,'')
    if p in extra: note+=f" 参照に使う {', '.join(extra[p])} を依存に追加。"
    st=r(c['statement'])
    app('ledger/ledger.jsonl',dict(id=i,provisional_id=p,statement=st,hypotheses=r(c['hypotheses']),depends_on=d,unverified_premises=un,status='非形式検証済み',formal_status='未着手',source=r(c['source']),round=R,confidence=v['confidence'],difficulty=f.get('difficulty','M'),proof_file=f'ledger/proofs/{i}.md',notes=note))
    app('formal/queue.jsonl',dict(id=i,provisional_id=p,priority=int(i[2:]),difficulty=f.get('difficulty','M'),source=r(c['source']),round=R,status='queued',split_note=r(str(f.get('split') or '')),statement=st))
    t=f"# {i}\n\n- **仮ID**: {p}\n- **出典**: {r(c['source'])}（ラウンド {R}）\n- **状態**: 非形式検証済み（形式状態: 未着手）\n- **検証判定**: {v['verdict']}（confidence: {v['confidence']}）\n- **難易度見積もり**: {f.get('difficulty','M')}\n\n## 主張\n{st}\n\n## 仮定\n"+''.join(f'- {h}\n' for h in r(c['hypotheses']))+"\n## 依存補題\n"+''.join(f'- [{x}]\n' for x in d)+"\n## 未検証の前提\n"+(''.join(f'- {u}\n' for u in un) or 'なし\n')+f"\n## 証明\n{r(c['proof'])}\n\n## 検証注記（軽微）\n"+(''.join(f"- {q['location']}: {q['description']}\n" for q in r(v['issues'])) or 'なし\n')
    open(f'ledger/proofs/{i}.md','w',encoding='utf-8',newline='\r\n').write(t); print(i,p,v['verdict'],v['confidence'],d,un)
for k,x in enumerate(A['dead_ends']):
    x=r(x)
    x['how_verified']+=' （進行役の注：引用した R29 の候補はすべて単独検証に合格し、台帳に登録済み。）'
    app('ledger/dead_ends.jsonl',dict(id=f'X-{XB+k:04d}',round=R,source=x.get('source',''),statement=x['statement'],counterexample=x.get('counterexample',''),how_verified=x.get('how_verified',''))); print(f'X-{XB+k:04d}',x['statement'][:80])
assert len(A['dead_ends'])==9
P=json.load(open(f'rounds/{R}/plan.json',encoding='utf-8'))
src={}
for c in C:
    m=re.match(r'R29-(P\d)/',c['source'])
    if m: src[m.group(1)]=src.get(m.group(1),0)+1
print(src)
for s in P['slots']:
    n=s['slot'];v=json.load(open(f'rounds/{R}/verdicts/{n}.json',encoding='utf-8'))
    app('record/attempts.jsonl',dict(round=R,slot=n,direction=f"{s['type']}: "+s['target'][:60],goal=s['target'],verdict=v['verdict'],confidence=v['confidence'],target_match=v['target_match'],lemma_count=src.get(n,0),unverified_premises=v['unverified_premises'],draft_file=f'rounds/{R}/drafts/{n}.md',verdict_file=f'rounds/{R}/verdicts/{n}.json'))
S={o['id'] for o in rd('ledger/ledger.jsonl')};print(len(S),'依存切れ',[(o['id'],x) for o in rd('ledger/ledger.jsonl') for x in o['depends_on'] if x.startswith('L-') and x not in S])
