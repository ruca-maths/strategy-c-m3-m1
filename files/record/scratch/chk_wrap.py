"""Permanent wrapper that reads raw agent output from record/calls/*.md, logs and counts
any Markdown code-fence violation, strips outer fences only when writing the
target .json file, then validates against the schema using chk.py.
Usage: python record/scratch/chk_wrap.py <raw_call.md> <out.json> <schema_num> [round_tag]
"""
import json, pathlib, re, subprocess, sys

raw_path, out_path, schema_num = sys.argv[1:4]
round_tag = sys.argv[4] if len(sys.argv) >= 5 else 'global'
raw = pathlib.Path(raw_path).read_text(encoding='utf-8')
text = raw.strip()
fence_violation = False

m = re.match(r'^```(?:json)?\s*\r?\n([\s\S]*?)\r?\n```\s*$', text)
if m:
    fence_violation = True
    text = m.group(1).strip()
    print(f'WARN[code-fence]: {raw_path} had outer Markdown code fence; logged violation and stripped for JSON validation')
    log_p = pathlib.Path('record/scratch/fence_violations.log')
    with open(log_p, 'a', encoding='utf-8', newline='\n') as lf:
        lf.write(f'[{round_tag}] {raw_path} -> {out_path}\n')

# Ensure valid JSON before writing
obj = json.loads(text)
out_p = pathlib.Path(out_path)
out_p.parent.mkdir(parents=True, exist_ok=True)
out_p.write_text(text + '\n', encoding='utf-8', newline='\n')

# Run chk.py
res = subprocess.run([sys.executable, 'record/scratch/chk.py', str(out_p), schema_num], capture_output=True, text=True)
print(res.stdout, end='')
if res.stderr:
    print(res.stderr, end='', file=sys.stderr)
if res.returncode != 0:
    sys.exit(res.returncode)
if fence_violation:
    print('FENCE_VIOLATION_RECORDED=1')
