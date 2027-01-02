import json, pathlib, re
R='R54'
rd=lambda f:[json.loads(l) for l in open(f,encoding='utf-8') if l.strip()]
audit=json.load(open(f'rounds/{R}/audit.json',encoding='utf-8')); plan=json.load(open(f'rounds/{R}/plan.json',encoding='utf-8'))
L=rd('ledger/ledger.jsonl'); X=rd('ledger/dead_ends.jsonl'); A=rd('record/attempts.jsonl')
assert (len(L),len(X),len(A))==(634,250,194),(len(L),len(X),len(A))
ORDER=['C-R54-01','C-R54-02','C-R54-03','C-R54-04']; M={k:f'L-{635+n:04d}' for n,k in enumerate(ORDER)}
VF={'C-R54-01':'C-R54-01r'}
def rep(t):
    for a,b in M.items(): t=t.replace(a,b)
    return t
def parse(path):
    b=pathlib.Path(path).read_text(encoding='utf-8').split('\n---\n',1)[0]
    g=lambda p:re.search(p,b).group(1).strip()
    st=g(r'## 主張\n([\s\S]*?)\n+## 仮定\n'); hy=[x[2:].strip() for x in g(r'## 仮定\n([\s\S]*?)\n+## 依存\n').splitlines() if x.startswith('- ')]
    dp=[x.strip() for x in g(r'## 依存\n([\s\S]*?)\n+## 証明\n').split(',')]; return st,hy,dp,g(r'## 証明\n([\s\S]*?)$')
ac={c['provisional_id']:c for c in audit['lemma_candidates']}
extra={'C-R54-01':'要約役の導出 A（L-0441(v) による）。Y_{3,1} は反例候補から外れた。L-0047・L-0188・L-0385・L-0387 は定義の参照のみ。要約役 P1 も別の道筋（L-0146・L-0166(1)・L-0626）で同じ結論を導いている（record/calls/1906-11-R54-P1.md、未検証）。',
'C-R54-02':'L-0435 の証明の部分 B を主張の形にしたもので、数学的には新しくない。','C-R54-03':'L-0439・L-0435(iii) の仮定を形式的に弱めた一般化（真に広いかは未決着）。','C-R54-04':'(★)（X-0173）の残りを、K_H(Z) と ⋃F_n の間に G_δ 集合がない場合に絞る。(1) は L-0637 に依存しない。'}
add={'C-R54-01':['L-0047','L-0188','L-0385','L-0387'],'C-R54-03':['L-0434']}  # 定義の参照
lg=[];q=[]
for p in ORDER:
    i=M[p]; f=VF.get(p,p); v=json.load(open(f'rounds/{R}/verdicts/{f}.json',encoding='utf-8'))
    assert v['mode']=='lemma' and v['verdict'] in('合格','前提つき合格') and v['confidence']>=.7 and not [x for x in v['issues'] if x['severity'] in('重大','致命的')],p
    for u in v['unverified_premises']:
        m=re.search(r'C-R54-\d\d',u); print(p,'前提:',u[:80]); assert m and m.group(0) in M,(p,u)
    st,hy,dp,pr=parse(f'record/scratch/{R}/cands/{f}.md'); st,pr=rep(st),rep(pr); hy=[rep(h) for h in hy]
    deps=sorted({rep(d) for d in dp+add.get(p,[])}); ids={o['id'] for o in L}|set(M.values()); assert set(deps)<=ids
    src=ac[p]['source'] if p in ac else 'R54-P2 の要約役の導出 A（record/calls/1907-11-R54-P2.md）'
    diff=(ac[p].get('formalization') or {}).get('difficulty','M') if p in ac else 'S'
    assert 'C-R54' not in st+pr+''.join(hy)
    note=f"{R} 単独検証: {v['verdict']}（confidence: {v['confidence']}）。軽微な注記 {len(v['issues'])} 件（rounds/{R}/verdicts/{f}.json）。"+extra[p]
    lg.append(dict(id=i,provisional_id=p,statement=st,hypotheses=hy,depends_on=deps,unverified_premises=[],status='非形式検証済み',formal_status='未着手',source=src,round=R,confidence=v['confidence'],difficulty=diff,proof_file=f'ledger/proofs/{i}.md',notes=note))
    q.append(dict(id=i,provisional_id=p,priority=int(i[2:]),difficulty=diff,source=src,round=R,status='queued',split_note=(ac[p].get('formalization') or {}).get('split','') if p in ac else '',statement=st))
    iss=''.join(f"- [{x['location']}] ({x['kind']}): {rep(x['description'])}"+(f" ／ 修正案: {rep(str(x['suggested_fix']))}" if x.get('suggested_fix') else '')+'\n' for x in v['issues']) or 'なし\n'
    pathlib.Path(f'ledger/proofs/{i}.md').write_text(f"# {i}\n\n- **仮ID**: {p}\n- **出典**: {src}（ラウンド {R}）\n- **状態**: 非形式検証済み（形式状態: 未着手）\n- **検証判定**: {v['verdict']}（confidence: {v['confidence']}）\n- **難易度見積もり**: {diff}\n\n## 主張\n{st}\n\n## 仮定\n"+''.join(f'- {h}\n' for h in hy)+"\n## 依存補題\n"+''.join(f'- [{d}]\n' for d in deps)+f"\n## 未検証の前提\nなし（同ラウンド前提はすべて検証合格済み）\n\n## 証明\n{pr}\n\n## 検証注記（軽微）\n{iss}",encoding='utf-8',newline='\n')
def app(p,objs):
    d=open(p,'rb').read(); pre=b'' if not d or d.endswith(b'\n') else b'\r\n'
    open(p,'ab').write(pre+''.join(json.dumps(o,ensure_ascii=False)+'\r\n' for o in objs).encode())
app('ledger/ledger.jsonl',lg); app('formal/queue.jsonl',q)
de=[dict(id=f'X-{251+k:04d}',round=R,source=rep(x['source']),statement=rep(x['statement']),counterexample=rep(x['counterexample']),how_verified=rep(x['how_verified'].replace('verdicts/C-R54-01r','verdicts/@@01r')).replace('@@01r','C-R54-01r')) for k,x in enumerate(audit['dead_ends'])]
de[0]['counterexample']=de[0]['counterexample'].replace('（候補 L-0635。台帳登録時に ID を置き換える）','（L-0635）')
app('ledger/dead_ends.jsonl',de)
att=[]
for s in plan['slots']:
    n=s['slot']; vf=pathlib.Path(f'rounds/{R}/verdicts/{n}.json'); base=dict(round=R,slot=n,direction=f"{s['type']}: {s['target'][:70]}",goal=s['target'][:200])
    if vf.exists():
        v=json.load(open(vf,encoding='utf-8')); base.update(verdict=v['verdict'],confidence=v['confidence'],target_match=v['target_match'],lemma_count=3 if n=='P1' else 0,unverified_premises=v.get('unverified_premises',[]),draft_file=f'rounds/{R}/drafts/{n}.md',verdict_file=str(vf).replace('\\','/'))
    else: base.update(verdict='証明者を起動せず（中間の主張 (R) が定数関数全体で自明に成り立つ：X-0253）',confidence=None,target_match=False,lemma_count=0,unverified_premises=[],draft_file=None,verdict_file=None)
    att.append(base)
app('record/attempts.jsonl',att)
# 追記（監査役の ledger_annotations の文をそのまま使う）
ann={a['target']:rep(a['text']) for a in audit['summary']['ledger_annotations']}
def edit(f,i,fn):
    raw=open(f,'rb').read().decode('utf-8'); ls=raw.split('\n'); k=0
    for j,l in enumerate(ls):
        if l.strip() and json.loads(l)['id']==i:
            o=json.loads(l); fn(o); ls[j]=json.dumps(o,ensure_ascii=False)+('\r' if l.endswith('\r') else ''); k+=1
    assert k==1,(i,k); open(f,'w',encoding='utf-8',newline='').write('\n'.join(ls))
for i in('X-0173','X-0246'):
    def fx(o,i=i):
        key='counterexample' if o.get('counterexample') else 'reason'; o[key]=o.get(key,'')+' 【'+ann[i].replace('候補 ','')+'】'
    edit('ledger/dead_ends.jsonl',i,fx)
for i in('L-0611','L-0619','L-0441'):
    def fl(o,i=i):
        o['notes']=o.get('notes','')+' '+ann[i].replace('候補 ','')
        if i=='L-0441': o['depends_on']=sorted(set(o['depends_on'])|{'L-0188'})
    edit('ledger/ledger.jsonl',i,fl)
    pp=pathlib.Path(f'ledger/proofs/{i}.md'); t=pp.read_text(encoding='utf-8')
    if i=='L-0441': t=t.replace('- [L-0146]\n','- [L-0146]\n- [L-0188]\n',1)
    pp.write_text(t.rstrip('\n')+f"\n- （R54 追記）{ann[i].replace('候補 ','')}\n",encoding='utf-8',newline='\n')
L,X,A=rd('ledger/ledger.jsonl'),rd('ledger/dead_ends.jsonl'),rd('record/attempts.jsonl'); print(len(L),len(X),len(A))
by={o['id']:o for o in L}
def cl(i,s):
    for d in by[i]['depends_on']:
        if d not in s: s.add(d); cl(d,s)
    return s
for i in M.values():
    c=cl(i,set()); assert i not in c; print(i,len(c),'L-0397' in c,'L-0423' in c,[d for d in by[i]['depends_on'] if by[d]['formal_status']!='形式検証済み'])
