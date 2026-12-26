import json,re
R='R26';B=332;XB=112
A=json.load(open(f'rounds/{R}/audit.json',encoding='utf-8'))
rd=lambda f:[json.loads(l) for l in open(f,encoding='utf-8') if l.strip()]
L=rd('ledger/ledger.jsonl');X=rd('ledger/dead_ends.jsonl')
assert len(L)==B-1 and len(X)==XB-1
C=A['lemma_candidates']; V={c['provisional_id']:json.load(open(f"rounds/{R}/verdicts/{c['provisional_id']}.json",encoding='utf-8')) for c in C}
assert len(C)==13 and all(v['verdict'] in('合格','前提つき合格') for v in V.values())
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
N={'C-R26-none':''}
N={'C-R26-02':' 可分な場合の言い換えで、主定理の進展には数えない。','C-R26-14':' 言い換え（同値）。草稿の番号付き補題ではなく、個別判定と横断検証の訂正から監査役が作り、単独検証を通したもの。同値の向き (S\')⇔(S_T) は C-R26-12(1) に依存。','C-R26-21':' L-0327(a) の一般化（流用と変更は証明の各段に明記）。','C-R26-23':' F_h は M_1。反例側の候補が 1 つ消えた。主定理の進展には数えない。L-0329(1)(2) を含む。','C-R26-31':' 点ごとの言い換え（同値）で、主定理の進展には数えない。'}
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
    x=r(x); app('ledger/dead_ends.jsonl',dict(id=f'X-{XB+k:04d}',round=R,source=x.get('source',''),statement=x['statement'],counterexample=x.get('counterexample',''),how_verified=x.get('how_verified',''))); print(f'X-{XB+k:04d}',x['statement'][:80])
assert len(A['dead_ends'])==7
P=json.load(open(f'rounds/{R}/plan.json',encoding='utf-8'))
src={}
for c in C:
    m=re.match(r'R26-(P\d)/',c['source'])
    if m: src[m.group(1)]=src.get(m.group(1),0)+1
print(src)
for s in P['slots']:
    n=s['slot'];v=json.load(open(f'rounds/{R}/verdicts/{n}.json',encoding='utf-8'))
    app('record/attempts.jsonl',dict(round=R,slot=n,direction=f"{s['type']}: "+s['target'][:60],goal=s['target'],verdict=v['verdict'],confidence=v['confidence'],target_match=v['target_match'],lemma_count=src.get(n,0),unverified_premises=v['unverified_premises'],draft_file=f'rounds/{R}/drafts/{n}.md',verdict_file=f'rounds/{R}/verdicts/{n}.json'))
S={o['id'] for o in rd('ledger/ledger.jsonl')};print(len(S),'依存切れ',[(o['id'],x) for o in rd('ledger/ledger.jsonl') for x in o['depends_on'] if x.startswith('L-') and x not in S])
