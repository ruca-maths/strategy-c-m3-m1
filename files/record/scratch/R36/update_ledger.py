import json
R='R36'
audit=json.load(open(f'rounds/{R}/audit.json',encoding='utf-8'))
plan=json.load(open(f'rounds/{R}/plan.json',encoding='utf-8'))
rd=lambda f:[json.loads(l) for l in open(f,encoding='utf-8') if l.strip()]
L=rd('ledger/ledger.jsonl');X=rd('ledger/dead_ends.jsonl')
assert len(L)==433 and len(X)==151
cands=audit['lemma_candidates']
M={c['provisional_id']:f'L-{434+k:04d}' for k,c in enumerate(cands)}
def rep(t):
    for a,b in M.items(): t=t.replace(a,b)
    return t
def app(p,objs):
    data=open(p,'rb').read()
    pre=b'' if not data or data.endswith(b'\r\n') else b'\r\n'
    open(p,'ab').write(pre+''.join(json.dumps(o,ensure_ascii=False)+'\r\n' for o in objs).encode('utf-8'))
extra_dep={}
extra_note={'C-R36-01':'',
 'C-R36-02':' 依存の C-R36-01（L-0434）は同じラウンドの単独検証に合格。L-0129・L-0263・L-0281 は形式未着手。',
 'C-R36-03':' 依存の C-R36-02（L-0435）は同じラウンドの単独検証で前提つき合格（前提は合格済みの L-0434 のみ）。非形式の L-0397・L-0432・L-0433 に依存する。主定理の証明ではない。',
 'C-R36-04':' 非形式の L-0423(1) に依存する。標準定理（Michael の定理 2 件、Hanai–Morita–Stone）は原典未確認。'}
lg=[];q=[]
for c in cands:
    p=c['provisional_id'];i=M[p]
    v=json.load(open(f'rounds/{R}/verdicts/{p}.json',encoding='utf-8'))
    assert v['verdict'] in('合格','前提つき合格')
    prem=[rep(x) for x in v.get('unverified_premises') or []] if p=='C-R36-04' else []
    deps=sorted({rep(d) for d in c['depends_on']}|set(extra_dep.get(p,[])))
    st=rep(c['statement']);hy=[rep(h) for h in c['hypotheses']];fz=c.get('formalization') or {}
    diff=fz.get('difficulty','M') if isinstance(fz,dict) else 'M'
    note=f"{R} 単独検証: {v['verdict']}（confidence: {v['confidence']}）。軽微な注記 {len(v['issues'])} 件（rounds/{R}/verdicts/{p}.json）。"+rep(extra_note.get(p,''))
    lg.append(dict(id=i,provisional_id=p,statement=st,hypotheses=hy,depends_on=deps,unverified_premises=prem,status='非形式検証済み',formal_status='未着手',source=c['source'],round=R,confidence=v['confidence'],difficulty=diff,proof_file=f'ledger/proofs/{i}.md',notes=note))
    q.append(dict(id=i,provisional_id=p,priority=int(i[2:]),difficulty=diff,source=c['source'],round=R,status='queued',split_note='',statement=st))
    iss=''.join(f"- {x['location']}: {x['description']}\n" for x in v['issues']) or 'なし\n'
    open(f'ledger/proofs/{i}.md','w',encoding='utf-8').write(
        f"# {i}\n\n- **仮ID**: {p}\n- **出典**: {c['source']}（ラウンド {R}）\n- **状態**: 非形式検証済み（形式状態: 未着手）\n- **検証判定**: {v['verdict']}（confidence: {v['confidence']}）\n- **難易度見積もり**: {diff}\n\n## 主張\n{st}\n\n## 仮定\n"+''.join(f'- {h}\n' for h in hy)+"\n## 依存補題\n"+''.join(f'- [{d}]\n' for d in deps)+f"\n## 未検証の前提\n"+(''.join(f'- {x}\n' for x in prem) or 'なし\n')+f"\n## 証明\n{rep(c['proof'])}\n\n## 検証注記（軽微）\n{iss}")
app('ledger/ledger.jsonl',lg);app('formal/queue.jsonl',q)
de=[]
for k,x in enumerate(audit['dead_ends']):
    de.append(dict(id=f'X-{152+k:04d}',round=R,source=x.get('source',''),statement=rep(x['statement']),counterexample=rep(x.get('counterexample','')),how_verified=rep(x.get('how_verified',''))))
app('ledger/dead_ends.jsonl',de)
src={}
for c in cands: src[c['source'][:6]]=src.get(c['source'][:6],0)+1
att=[]
for s in plan['slots']:
    n=s['slot'];v=json.load(open(f'rounds/{R}/verdicts/{n}.json',encoding='utf-8'))
    att.append(dict(round=R,slot=n,direction=f"{s['type']}: {s['target'][:70]}",goal=s['target'][:200],verdict=v['verdict'],confidence=v['confidence'],target_match=v['target_match'],lemma_count=src.get(f'{R}-{n}',0),unverified_premises=v.get('unverified_premises',[]),draft_file=f'rounds/{R}/drafts/{n}.md',verdict_file=f'rounds/{R}/verdicts/{n}.json'))
app('record/attempts.jsonl',att)
ids={o['id'] for o in rd('ledger/ledger.jsonl')}
print(len(ids),len(rd('ledger/dead_ends.jsonl')),[d for o in lg for d in o['depends_on'] if d not in ids],src,[c['source'] for c in cands])
for p in ['ledger/ledger.jsonl','record/attempts.jsonl','formal/queue.jsonl','ledger/dead_ends.jsonl']: rd(p)
