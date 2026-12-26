# state.py <calls> <running> <next>
import sys,re
c,r,n=sys.argv[1:4];p='record/STATE.md'
s=open(p,encoding='utf-8',newline='').read()
s=re.sub(r'- ラウンド: [^\r\n]*','- ラウンド: 22（進行中）',s,count=1)
s=re.sub(r'- 呼び出し回数: [^\r\n]*',f'- 呼び出し回数: {c}（702〜{c} 保存済み）',s,count=1)
s=re.sub(r'- 実行中の手順: [^\r\n]*',lambda m:'- 実行中の手順: '+r,s,count=1)
s=re.sub(r'- 次の手順: [^\r\n]*',lambda m:'- 次の手順: '+n+'。R22 の終わりで必ず止まり、10 ラウンドごとの報告をして継続の判断を待つ（ユーザーの指示）',s,count=1)
open(p,'w',encoding='utf-8',newline='').write(s)
