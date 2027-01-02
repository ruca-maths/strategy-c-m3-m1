import json,re
p='ledger/ledger.jsonl'
lines=open(p,'rb').read().split(b'\n')
add={'L-0370':' 【2026-12-24】(P) の定義と (H15)（Thm 15）は原論文の画像で照合し一致（literature/requests/Q-0030.md）。(H15) は台帳で証明するまで仮定のまま。',
     'L-0377':' 【2026-12-24】(H84) は Mizokami 1984 の Cor. 4.7 で、μ-空間の定義も原論文と一致（Q-0030）。(H84) は台帳の補題ではなく仮定のまま。'}
for k,l in enumerate(lines):
    if not l.strip(): continue
    d=json.loads(l)
    if d['id'] in add:
        d['notes']+=add[d['id']]; lines[k]=json.dumps(d,ensure_ascii=False).encode()+(b'\r' if l.endswith(b'\r') else b'')
open(p,'wb').write(b'\n'.join(lines))
f='record/STATE.md'; s=open(f,encoding='utf-8',newline='').read()
def sub(k,v): 
    global s; s,n=re.subn(r'(?m)^- '+k+r':[^\r\n]*',lambda m:'- '+k+': '+v,s); assert n==1,k
sub('呼び出し回数','1169（702〜1169 保存済み。981 は出力なし。1119・1142 は較正、1120 は L-0348 の再判定、1168・1169 は L-0106・L-0157 の再判定）')
sub('実行中の手順','なし')
sub('次の手順','R30 手順1（10 計画）。05 の原論文照合（literature/requests/Q-0030.md）は完了。入力に rounds/R29/verdicts/cross.json、rounds/R28/advisor.json（次の 16 は R30 の終わり）、literature/requests/Q-0027.md〜Q-0030.md を使う。形式トラックの候補は L-0353（軽い）か L-0050 → L-0073 → L-0074（重い）')
s=s.replace('  - R29 の成果:','  - 2026-12-24 の訂正: L-0106(3)(i) と L-0157(2)(b)(i) の二分岐は証明が誤り（主張 1 の裏を使用）で、台帳を弱めた形に直した。他の依存補題は L-0157(1) と L-0106(1)(2) しか使っていない。\n  - Q-0030: (P)・(H15)・(H84)・μ の定義は原論文と一致。(H15) は台帳の材料で自己完結にできる見込み（依存の表と草稿 F1・F3 は Q-0030 §3）。F1（M_3 の閉集合は CP 閉近傍基を持つ）は 05 と 13 が別々に草稿を書いたが独立検証は未実施。(Ta) は未読のまま。\n  - R29 の成果:',1)
open(f,'w',encoding='utf-8',newline='').write(s)
