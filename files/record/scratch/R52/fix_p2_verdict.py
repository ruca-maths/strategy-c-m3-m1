import json, pathlib, re, subprocess, sys

raw = pathlib.Path("record/calls/1856-13-R52-P2.md").read_text(encoding="utf-8")
# Fix only invalid JSON escape sequences (single backslash not followed by valid escape char " \ / b f n r t u)
# Wait: check what chars follow single backslashes around col 721 first
lines = raw.splitlines()
line84 = lines[83]
print("Line 84 around 721:", repr(line84[690:750]))
# Safely escape single backslashes that aren't valid JSON escapes (note: also watch \t \b \f \n \r before letters!)
fixed = re.sub(r'(?<!\\)\\(?![\\"/bfnrtu])', r'\\\\', raw)
try:
    obj = json.loads(fixed)
except json.JSONDecodeError as e:
    print("Still error:", e)
    l = fixed.splitlines()[e.lineno - 1]
    print("Around:", repr(l[max(0, e.colno-40):e.colno+40]))
    sys.exit(1)
out = pathlib.Path("rounds/R52/verdicts/P2.json")
out.write_text(fixed + ("\n" if not fixed.endswith("\n") else ""), encoding="utf-8", newline="\n")
res = subprocess.run([sys.executable, "record/scratch/chk.py", str(out), "13"], capture_output=True, text=True)
print(res.stdout, end="")
if res.stderr:
    print(res.stderr, end="", file=sys.stderr)
sys.exit(res.returncode)
