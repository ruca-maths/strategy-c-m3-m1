# mark_verified.py <L-id> <FT-id> <round> <notes>
import json,sys,re
i,ft,R,notes=sys.argv[1:5];n=i.replace('-','')
chk=json.load(open(f'formal/checks/{n}.json',encoding='utf-8-sig')); assert chk['status']=='verified' and all(c['result']=='PASS' for c in chk['checks'])
def edit(f,key,val):
    ls=open(f,encoding='utf-8',newline='').read().split('\n');k=0
    for j,l in enumerate(ls):
        if l.strip() and json.loads(l)['id']==i:
            o=json.loads(l);prev=o.get('provisional_id');o[key]=val;ls[j]=json.dumps(o,ensure_ascii=False)+('\r' if l.endswith('\r') else '');k+=1
    assert k==1,(f,k); open(f,'w',encoding='utf-8',newline='').write('\n'.join(ls)); return prev
pid=edit('ledger/ledger.jsonl','formal_status','形式検証済み'); edit('formal/queue.jsonl','status','verified')
p=f'ledger/proofs/{i}.md';b=open(p,encoding='utf-8',newline='').read();b2=b.replace('形式状態: 未着手','形式状態: 形式検証済み',1);assert b!=b2;open(p,'w',encoding='utf-8',newline='').write(b2)
fid=json.load(open(sys.argv[5],encoding='utf-8'))
json.dump(dict(report_id=ft,round=R,lemma_id=i,provisional_id=pid,decl=f'Proj.{n}',stmt=f'Proj.{n}.Stmt',stmt_file=f'lean/Proj/Statements/{n}.lean',proof_file=f'lean/Proj/Lemmas/{n}.lean',fidelity_verdict=fid['verdict'],fidelity_confidence=fid['confidence'],check_status='verified',check_file=f'formal/checks/{n}.json',formal_status='形式検証済み',axioms=[c for c in chk['checks'] if c['name']=='axioms'][0]['axioms'],notes=notes),open(f'formal/reports/{ft}.json','w',encoding='utf-8',newline='\n'),ensure_ascii=False,indent=2)
