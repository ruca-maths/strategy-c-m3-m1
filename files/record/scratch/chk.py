import json,sys
f,n=sys.argv[1:3]
d=json.load(open(f,encoding='utf-8'));S=json.load(open(f'.agents/skills/solve/references/schemas/{n}.json',encoding='utf-8'))
print(f,'missing',[k for k in S['required'] if k not in d])
if n=='13':
    ok=d['verdict'] in S['properties']['verdict']['enum']
    mode=d.get('mode')
    tm=d['target_match']
    if mode=='draft':
        assert isinstance(tm, bool), f'{f}: mode=draft requires bool target_match, got {type(tm).__name__}: {tm!r}'
    elif mode=='lemma':
        assert tm is None, f'{f}: mode=lemma requires null target_match, got {type(tm).__name__}: {tm!r}'
    print(ok,d['verdict'],d['confidence'],'mode',mode,'match',tm,[(i['severity'],i['description'][:160]) for i in d['issues']],d['unverified_premises'],d['lemma_verdicts'])
