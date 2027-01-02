"""Extract the full subagent send_message Message from the subagent's own transcript_full.jsonl.
Falls back to parent transcript_full.jsonl if needed.
Usage: python record/scratch/R44/save_sub_msg.py <subagent_id> <out1> [out2 ...]
"""
import json, pathlib, sys

sub_id = sys.argv[1]
outs = sys.argv[2:]
base = pathlib.Path(r'C:\Users\nakan\.gemini\antigravity\brain')
sp = base / sub_id / r'.system_generated\logs\transcript_full.jsonl'
body = None
if sp.exists():
    lines = [json.loads(l) for l in sp.read_text(encoding='utf-8').splitlines() if l.strip()]
    for obj in reversed(lines):
        for tc in (obj.get('tool_calls') or []):
            if tc.get('name') == 'send_message':
                args = tc.get('args') or {}
                if isinstance(args, str):
                    args = json.loads(args)
                msg = args.get('Message')
                if isinstance(msg, str) and len(msg) > 0:
                    body = msg
                    break
        if body is not None:
            break
if body is None:
    raise RuntimeError(f'No send_message found in {sp}')
assert 'truncated' not in body[-300:], f'Body appears truncated! Tail: {body[-300:]}'
for o in outs:
    pathlib.Path(o).write_text(body, encoding='utf-8', newline='\n')
print(f'SAVED {sub_id}: {len(body)} chars, {len(body.encode("utf-8"))} bytes -> {outs}')
print('HEAD:', repr(body[:100]))
print('TAIL:', repr(body[-150:]))
