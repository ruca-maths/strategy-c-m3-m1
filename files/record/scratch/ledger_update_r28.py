import json,re
R='R28';B=362;XB=123
A=json.load(open(f'rounds/{R}/audit.json',encoding='utf-8'))
rd=lambda f:[json.loads(l) for l in open(f,encoding='utf-8') if l.strip()]
L=rd('ledger/ledger.jsonl');X=rd('ledger/dead_ends.jsonl')
assert len(L)==B-1 and len(X)==XB-1
NG=set()
C=[c for c in A['lemma_candidates'] if c['provisional_id'] not in NG]; V={c['provisional_id']:json.load(open(f"rounds/{R}/verdicts/{c['provisional_id']}.json",encoding='utf-8')) for c in C}
assert len(C)==8 and all(v['verdict'] in('合格','前提つき合格') for v in V.values())
M={c['provisional_id']:f'L-{B+k:04d}' for k,c in enumerate(C)}
def r(o):
    if isinstance(o,str):
        for a,b in M.items(): o=o.replace('`'+a+'`','`['+b+']`').replace(a,b)
        return o.replace('（台帳登録時に ID 置換）','')
    if isinstance(o,list): return [r(x) for x in o]
    if isinstance(o,dict): return {k:r(v) for k,v in o.items()}
    return o
app=lambda f,o:open(f,'a',encoding='utf-8',newline='').write(json.dumps(o,ensure_ascii=False)+'\r\n')
extra={}
N={'C-R28-11':' (2) は L-0264(2) の適用範囲を示すもの。距離化可能でない因子が無限個ある場合は扱わない。','C-R28-12':' M_0 と距離化可能空間の積の部分空間が M_1 であることは L-0174 から出る。この補題が加えるのは具体的な σ-CP 開基だけ。','C-R28-21':' 平行移動と両立する g が使えるのは第一可算な群に限ることの記録。M_3 位相群が M_1 かは未決。','C-R28-32':' 全ての M_1 空間が (P★) を満たすかは未決のまま。','C-R28-34':' 十分条件。{F_y} が支配族のときに (Q★) が破れることは示していない。','C-R28-35':' 蝶ネクタイ空間は F_σ-距離化可能なので、主定理の側では L-0264(2) を超えない。'}
for c in C:
    p=c['provisional_id'];i=M[p];v=V[p];d=sorted(set(r(c['depends_on']))|set(extra.get(p,[])));f=c.get('formalization') or {}
    un=[u for u in r(c['unverified_premises']) if '同じラウンドの候補' not in u and '同ラウンドの候補' not in u and '3件はまだ' not in u and '個別に判定されていない' not in u]
    note=f"{R} 単独検証: {v['verdict']}（confidence: {v['confidence']}）。同ラウンドの依存先もすべて採択済み。軽微な注記 {len(v['issues'])} 件（rounds/{R}/verdicts/{p}.json）。"+N.get(p,'')
    if p in extra: note+=f" 参照に使う {', '.join(extra[p])} を依存に追加。"
    st=r(c['statement'])
    app('ledger/ledger.jsonl',dict(id=i,provisional_id=p,statement=st,hypotheses=r(c['hypotheses']),depends_on=d,unverified_premises=un,status='非形式検証済み',formal_status='未着手',source=r(c['source']),round=R,confidence=v['confidence'],difficulty=f.get('difficulty','M'),proof_file=f'ledger/proofs/{i}.md',notes=note))
    app('formal/queue.jsonl',dict(id=i,provisional_id=p,priority=int(i[2:]),difficulty=f.get('difficulty','M'),source=r(c['source']),round=R,status='queued',split_note=r(str(f.get('split') or '')),statement=st))
    t=f"# {i}\n\n- **仮ID**: {p}\n- **出典**: {r(c['source'])}（ラウンド {R}）\n- **状態**: 非形式検証済み（形式状態: 未着手）\n- **検証判定**: {v['verdict']}（confidence: {v['confidence']}）\n- **難易度見積もり**: {f.get('difficulty','M')}\n\n## 主張\n{st}\n\n## 仮定\n"+''.join(f'- {h}\n' for h in r(c['hypotheses']))+"\n## 依存補題\n"+''.join(f'- [{x}]\n' for x in d)+"\n## 未検証の前提\n"+(''.join(f'- {u}\n' for u in un) or 'なし\n')+f"\n## 証明\n{r(c['proof'])}\n\n## 検証注記（軽微）\n"+(''.join(f"- {q['location']}: {q['description']}\n" for q in r(v['issues'])) or 'なし\n')
    open(f'ledger/proofs/{i}.md','w',encoding='utf-8',newline='\r\n').write(t); print(i,p,v['verdict'],v['confidence'],d,un)
for k,x in enumerate(A['dead_ends']):
    x=r(x)
    if k==1: x['how_verified']+=' （進行役の注：「未解決」は台帳の中で決着していないという意味。文献では「M_3 かつ μ ⇒ M_1」は Mizokami 1984 で既知と、literature/requests/Q-0028.md が二次資料から報告している。原論文は未読。）'
    app('ledger/dead_ends.jsonl',dict(id=f'X-{XB+k:04d}',round=R,source=x.get('source',''),statement=x['statement'],counterexample=x.get('counterexample',''),how_verified=x.get('how_verified',''))); print(f'X-{XB+k:04d}',x['statement'][:80])
assert len(A['dead_ends'])==4
P=json.load(open(f'rounds/{R}/plan.json',encoding='utf-8'))
src={}
for c in C:
    m=re.match(r'R28-(P\d)/',c['source'])
    if m: src[m.group(1)]=src.get(m.group(1),0)+1
print(src)
for s in P['slots']:
    n=s['slot'];v=json.load(open(f'rounds/{R}/verdicts/{n}.json',encoding='utf-8'))
    app('record/attempts.jsonl',dict(round=R,slot=n,direction=f"{s['type']}: "+s['target'][:60],goal=s['target'],verdict=v['verdict'],confidence=v['confidence'],target_match=v['target_match'],lemma_count=src.get(n,0),unverified_premises=v['unverified_premises'],draft_file=f'rounds/{R}/drafts/{n}.md',verdict_file=f'rounds/{R}/verdicts/{n}.json'))
S={o['id'] for o in rd('ledger/ledger.jsonl')};print(len(S),'依存切れ',[(o['id'],x) for o in rd('ledger/ledger.jsonl') for x in o['depends_on'] if x.startswith('L-') and x not in S])
