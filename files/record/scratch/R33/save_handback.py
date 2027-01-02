import json,sys
last=None
for l in open(sys.argv[1],encoding='utf-8'):
    try: m=json.loads(l)
    except Exception: continue
    c=(m.get('message') or {}).get('content')
    if isinstance(c,list):
        for b in c:
            if b.get('type')=='tool_use' and b.get('name')=='SubagentHandback':
                v=b['input']; last=max((s for s in v.values() if isinstance(s,str)),key=len)
assert last and len(last)>500
open(sys.argv[2],'w',encoding='utf-8',newline='\n').write(last)
print(len(last))
