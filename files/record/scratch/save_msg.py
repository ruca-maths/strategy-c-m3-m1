import json, os, sys
# Usage: python record/scratch/save_msg.py <conv_id> <out1> [out2 ...]
cid = sys.argv[1]
outs = sys.argv[2:]
base = r'C:\Users\nakan\.gemini\antigravity\brain'
path = os.path.join(base, cid, '.system_generated', 'logs', 'transcript_full.jsonl')
msgs = []
for line in open(path, encoding='utf-8'):
    o = json.loads(line)
    for c in o.get('tool_calls', []):
        if c.get('name') == 'send_message':
            m = c.get('args', {}).get('Message', '')
            if m:
                msgs.append(m)
if not msgs:
    raise SystemExit('No send_message found for ' + cid)
msg = msgs[-1]
for p in outs:
    os.makedirs(os.path.dirname(p), exist_ok=True)
    open(p, 'w', encoding='utf-8', newline='\n').write(msg + ('' if msg.endswith('\n') else '\n'))
print(f'Saved {len(msg)} chars ({len(msg.encode("utf-8"))} bytes) from {cid} to {outs}')
