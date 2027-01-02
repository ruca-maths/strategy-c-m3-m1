import json, pathlib, re
R='R59'
rd=lambda f:[json.loads(l) for l in open(f,encoding='utf-8') if l.strip()]
L=rd('ledger/ledger.jsonl'); assert len(L)==658
ids={o['id'] for o in L}
JOBS=[('C-R59-01','L-0659','2025-13-R59-C-R59-01','Q-0049 §3 主張 T（文献役 05 の導出）',[],'M',
  '[L-0651] の可算ネットワークの仮定を、各点の可算緊密性 (t) に弱めたもの。系：可算緊密な反例は (★) を満たさない点を必ず含む。主定理の新しい還元 (ア) ではない。'),
 ('C-R59-02','L-0660','2026-13-R59-C-R59-02','Q-0050 §1.3 補題 Q（文献役 05 の導出。Mizokami 2004、Lin–Lin 2011 Cor 3.1、Itô 1985 の組合せに当たる）',['L-0006'],'S',
  '関連問題「M_1 空間の既約な閉像は M_1 か」への肯定の答え。完全性は不要で、[L-0160](1) を一般化する。主定理の新しい還元 (ア) ではない。')]
lg=[];q=[]
for c,i,call,src,add,diff,extra in JOBS:
    v=json.loads(open(f'record/calls/{call}.md',encoding='utf-8').read())
    assert v['mode']=='lemma' and v['target_match'] is None and v['verdict'] in('合格','前提つき合格') and v['confidence']>=0.7
    assert not [x for x in v['issues'] if x['severity'] in('重大','致命的')]
    json.dump(v,open(f'rounds/{R}/verdicts/{c}.json','w',encoding='utf-8',newline='\n'),ensure_ascii=False,indent=2)
    b=open(f'record/scratch/{R}/cands/{c}.md',encoding='utf-8').read()
    g=lambda p:re.search(p,b).group(1).strip()
    st=g(r'## 主張\n([\s\S]*?)\n+## 仮定'); hy=[x[2:] for x in g(r'## 仮定\n([\s\S]*?)\n+## 依存').splitlines()]
    dp=sorted(set([x.strip() for x in g(r'## 依存\n([\s\S]*?)\n+## 証明').split(',')]+add)); pr=g(r'## 証明\n([\s\S]*)$')
    assert set(dp)<=ids
    note=f"{R} 単独検証 ({c}): {v['verdict']}（confidence: {v['confidence']}）。軽微な注記 {len(v['issues'])} 件（rounds/{R}/verdicts/{c}.json）。"+extra
    lg.append(dict(id=i,provisional_id=c,statement=st,hypotheses=hy,depends_on=dp,unverified_premises=[],status='非形式検証済み',formal_status='未着手',source=src,round=R,confidence=v['confidence'],difficulty=diff,proof_file=f'ledger/proofs/{i}.md',notes=note))
    q.append(dict(id=i,provisional_id=c,priority=int(i[2:]),difficulty=diff,source=src,round=R,status='queued',split_note='',statement=st))
    iss=''.join(f"- [{x['location']}] ({x['kind']}): {x['description']}"+(f" ／ 修正案: {x['suggested_fix']}" if x.get('suggested_fix') else '')+'\n' for x in v['issues']) or 'なし\n'
    pathlib.Path(f'ledger/proofs/{i}.md').write_text(f"# {i}\n\n- **仮ID**: {c}\n- **出典**: {src}（ラウンド {R}）\n- **状態**: 非形式検証済み（形式状態: 未着手）\n- **検証判定**: {v['verdict']}（confidence: {v['confidence']}）\n- **難易度見積もり**: {diff}\n\n## 主張\n{st}\n\n## 仮定\n"+''.join(f'- {h}\n' for h in hy)+"\n## 依存補題\n"+''.join(f'- [{d}]\n' for d in dp)+f"\n## 未検証の前提\nなし\n\n## 証明\n{pr}\n\n## 検証注記（軽微。上の証明は、この修正案を足して読む）\n{iss}",encoding='utf-8',newline='\n')
    print(i,v['verdict'],v['confidence'],iss)
def app(p,objs):
    d=open(p,'rb').read(); pre=b'' if not d or d.endswith(b'\n') else b'\r\n'
    open(p,'ab').write(pre+''.join(json.dumps(o,ensure_ascii=False)+'\r\n' for o in objs).encode('utf-8'))
app('ledger/ledger.jsonl',lg); app('formal/queue.jsonl',q)
print(len(rd('ledger/ledger.jsonl')))
