# state.py <calls> <running> <next>
import sys,re
c,r,n=sys.argv[1:4];p='record/STATE.md'
s=open(p,encoding='utf-8',newline='').read()
s=re.sub(r'- ラウンド: [^\r\n]*','- ラウンド: 26（進行中）',s,count=1)
s=re.sub(r'- 呼び出し回数: [^\r\n]*',f'- 呼び出し回数: {c}（702〜{c} 保存済み。981 は出力なし）',s,count=1)
s=re.sub(r'- 実行中の手順: [^\r\n]*',lambda m:'- 実行中の手順: '+r,s,count=1)
s=re.sub(r'- 次の手順: [^\r\n]*',lambda m:'- 次の手順: '+n+'。R26 の終わりに 16 を呼ぶ',s,count=1)
open(p,'w',encoding='utf-8',newline='').write(s)
