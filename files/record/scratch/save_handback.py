# save_handback.py <transcript.output> <出力> : サブエージェントの返事の全文を生のまま保存する
import json,sys
best=''
for l in open(sys.argv[1],encoding='utf-8'):
    try:o=json.loads(l)
    except Exception:continue
    m=o.get('message') or {}
    if m.get('role')!='assistant' or not isinstance(m.get('content'),list):continue
    for c in m['content']:
        if c.get('type')=='text' and len(c['text'])>len(best):best=c['text']
        if c.get('type')=='tool_use':
            for v in c['input'].values():
                if isinstance(v,str) and len(v)>len(best):best=v
open(sys.argv[2],'w',encoding='utf-8',newline='\n').write(best);print(len(best),best[:60],'...',best[-60:])
