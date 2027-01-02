# extract_msg.py <subagent_id> <marker> <out1> [out2 ...]
import json, pathlib, sys
sid, marker = sys.argv[1], sys.argv[2]
outs = sys.argv[3:]
p = pathlib.Path(rf'C:\Users\nakan\.gemini\antigravity\brain\{sid}\.system_generated\logs\transcript_full.jsonl')
best = ''
for l in p.open(encoding='utf-8'):
    if not l.strip(): continue
    o = json.loads(l)
    c = o.get('content', '')
    if isinstance(c, str) and marker in c and len(c) > len(best):
        best = c
    for tc in (o.get('tool_calls') or []):
        for k in ('args', 'input'):
            d = tc.get(k)
            if isinstance(d, dict):
                for v in d.values():
                    if isinstance(v, str) and marker in v and len(v) > len(best):
                        best = v
assert best and marker in best, f'Marker {marker!r} not found in {sid}'
for out in outs:
    pathlib.Path(out).write_text(best, encoding='utf-8', newline='\n')
print(f'OK len={len(best)} head={best[:40]!r} tail={best[-60:]!r}')
