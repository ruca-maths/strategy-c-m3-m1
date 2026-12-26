import json, pathlib, re, subprocess, sys

# Usage: python record/scratch/save_verdict.py <conv_id> <call_num> <cand_id>
conv_id, call_num, cand_id = sys.argv[1], int(sys.argv[2]), sys.argv[3]
p = pathlib.Path(rf'C:\Users\nakan\.gemini\antigravity\brain\{conv_id}\.system_generated\logs\transcript_full.jsonl')
msgs = []
for line in p.read_text(encoding='utf-8').splitlines():
    if not line.strip():
        continue
    obj = json.loads(line)
    for tc in obj.get('tool_calls', []) or []:
        if tc.get('name') == 'send_message':
            msgs.append(tc.get('args', {}).get('Message', ''))
assert msgs, f'No send_message found for {conv_id}'
raw = msgs[-1]
raw = raw[raw.find('{'):raw.rfind('}') + 1]
try:
    d = json.loads(raw)
except json.JSONDecodeError as e:
    print('Initial JSON error, repairing escapes:', e)
    raw = re.sub(r'(?<!\\)\\(?!["\\/bfnrtu])', r'\\\\', raw)
    # Also fix \n-like sequences inside math? No, report if still invalid
    d = json.loads(raw)
    print('Repaired JSON successfully!')

print(f"{cand_id}: verdict={d.get('verdict')} conf={d.get('confidence')} match={d.get('target_match')} issues={len(d.get('issues', []))}")
cpath = pathlib.Path(rf'record\calls\{call_num}-13-{cand_id}.json')
vpath = pathlib.Path(rf'rounds\R38\verdicts\{cand_id}.json')
cpath.write_text(raw + '\n', encoding='utf-8')
vpath.write_text(raw + '\n', encoding='utf-8')

sp = pathlib.Path('record/STATE.md')
t = sp.read_text(encoding='utf-8')
m = re.search(r'呼び出し回数: (\d+)', t)
if m and int(m.group(1)) < call_num:
    sp.write_text(t[:m.start(1)] + str(call_num) + t[m.end(1):], encoding='utf-8')
    print(f'STATE.md call count: {m.group(1)} -> {call_num}')

res = subprocess.run(['python', 'record/scratch/chk.py', str(vpath), '13'], capture_output=True, text=True, encoding='utf-8')
print(res.stdout.strip())
if res.stderr.strip():
    print('STDERR:', res.stderr.strip())
sys.exit(res.returncode)
