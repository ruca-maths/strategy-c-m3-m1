# save_agent.py <agentId> <out>  : サブエージェントの返事を会話の記録から生のまま保存する
import json,sys,os,re,glob
a,out=sys.argv[1:3]
D=os.path.expanduser('~/.claude/projects/C--strategy-c-m3-m1/')
p=max(glob.glob(D+'*.jsonl'),key=os.path.getmtime)
def strs(o):
    if isinstance(o,str): yield o
    elif isinstance(o,dict):
        for v in o.values(): yield from strs(v)
    elif isinstance(o,list):
        for v in o: yield from strs(v)
best=None
for l in open(p,encoding='utf-8'):
    if f'from=\\"{a}\\"' not in l: continue
    for s in strs(json.loads(l)):
        m=re.search(r'<agent-message from="'+a+r'">\n(.*?)\n</agent-message>',s,re.S)
        if m and 'The report follows:\n' in m.group(1):
            best=m.group(1).split('The report follows:\n',1)[1]
t='\n'.join(x[2:] if x.startswith('  ') else x for x in best.split('\n'))
open(out,'w',encoding='utf-8',newline='\n').write(t+'\n'); print(len(t)); print(t[:80]); print(t[-80:])
