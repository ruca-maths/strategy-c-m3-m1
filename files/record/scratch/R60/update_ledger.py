import json, pathlib, re
R='R60'
rd=lambda f:[json.loads(l) for l in open(f,encoding='utf-8') if l.strip()]
L=rd('ledger/ledger.jsonl'); assert len(L)==660
D=rd('ledger/dead_ends.jsonl'); assert D[-1]['id']=='X-0273'
c,i,call='C-R60-01','L-0661','2038-13-R60-C-R60-01'
v=json.loads(open(f'record/calls/{call}.md',encoding='utf-8').read())
assert v['mode']=='lemma' and v['target_match'] is None and v['verdict'] in('合格','前提つき合格') and v['confidence']>=0.7 and not v['issues'],v
json.dump(v,open(f'rounds/{R}/verdicts/{c}.json','w',encoding='utf-8',newline='\n'),ensure_ascii=False,indent=2)
A=json.load(open(f'rounds/{R}/audit.json',encoding='utf-8')); a=A['lemma_candidates'][0]
assert set(a['depends_on'])<={o['id'] for o in L}
src='R60-P1/D-T, D-C1, D-C2（証明に D-L1〜D-L6 を含む）'
fix=lambda s:s.replace('C-R60-01',i)
note=f"{R} 単独検証 ({c}): {v['verdict']}（confidence: {v['confidence']}、指摘なし）。(1)(2) は L-0039 と L-0047 だけに依存し、L-0268 は (3) だけに使う。L-0269（E は M_1。非形式検証済み）と合わせると、E は M_1 だが strong M_1 でない空間になり、Ohta 1989 の問い (1) の否定の答え、Itô–Tamano 1983 の Question 3.10 の肯定の答えになる。文献で既に解決されているかは未確認（K. Tamano, Topology Appl. 396, 110039 が未読）。主定理の還元 (ア) でも反例候補 (イ) でもない。形式化の分割案と、μ-空間についての未検証の帰結は rounds/R60/audit.json の notes。"
lg=dict(id=i,provisional_id=c,statement=a['statement'],hypotheses=a['hypotheses'],depends_on=a['depends_on'],unverified_premises=[],status='非形式検証済み',formal_status='未着手',source=src,round=R,confidence=v['confidence'],difficulty='L',proof_file=f'ledger/proofs/{i}.md',notes=note)
q=dict(id=i,provisional_id=c,priority=int(i[2:]),difficulty='L',source=src,round=R,status='queued',split_note=a['formalization'].get('split',''),statement=a['statement'])
pathlib.Path(f'ledger/proofs/{i}.md').write_text(f"# {i}\n\n- **仮ID**: {c}\n- **出典**: {src}（ラウンド {R}）\n- **状態**: 非形式検証済み（形式状態: 未着手）\n- **検証判定**: {v['verdict']}（confidence: {v['confidence']}）\n- **難易度見積もり**: L\n\n## 主張\n{a['statement']}\n\n## 仮定\n"+''.join(f'- {h}\n' for h in a['hypotheses'])+"\n## 依存補題\n"+''.join(f'- [{d}]\n' for d in a['depends_on'])+f"\n## 未検証の前提\nなし\n\n## 証明\n{a['proof']}\n\n## 注記\n{note}\n",encoding='utf-8',newline='\n')
def app(p,objs):
    d=open(p,'rb').read(); nl='\r\n' if b'\r\n' in d else '\n'; pre=b'' if not d or d.endswith(b'\n') else nl.encode()
    open(p,'ab').write(pre+''.join(json.dumps(o,ensure_ascii=False)+nl for o in objs).encode('utf-8'))
app('ledger/ledger.jsonl',[lg]); app('formal/queue.jsonl',[q])
dd=[]
for k,x in zip(('X-0274','X-0275'),A['dead_ends'][:2]):
    st=re.sub(r'^【条件付き：.*?】','',x['statement'])
    hv=fix(x['how_verified']).replace('単独検証はまだ受けていない。',f'単独検証で合格（確信度 {v["confidence"]}、{i}）。')
    dd.append(dict(id=k,round=R,source=x['source'],statement=st,counterexample=fix(x['counterexample']),how_verified=hv))
app('ledger/dead_ends.jsonl',dd)
p=json.load(open(f'rounds/{R}/plan.json',encoding='utf-8'))['slots'][0]; w=json.load(open(f'rounds/{R}/verdicts/P1.json',encoding='utf-8'))
app('record/attempts.jsonl',[dict(round=R,slot='P1',direction='反例探索: 標的 T-A（E = C_k(ℕ^ℕ, ℝ) は σ-FCP な準基を持つか。入口 A の除外照合）',goal=p['target'][:200],verdict=w['verdict'],confidence=w['confidence'],target_match=w['target_match'],lemma_count=1,unverified_premises=[],draft_file='rounds/R60/drafts/P1.md',verdict_file='rounds/R60/verdicts/P1.json')])
print(len(rd('ledger/ledger.jsonl')),len(rd('ledger/dead_ends.jsonl')),len(rd('record/attempts.jsonl')),dd)
