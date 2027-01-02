import json, pathlib, re, subprocess, sys

raw_path, out_path, schema = sys.argv[1:4]
raw = pathlib.Path(raw_path).read_text(encoding="utf-8").strip()
# Escape only invalid backslash escapes (leaving valid \\ \" \/ \b \f \n \r \t \u)
fixed = re.sub(r'(?<!\\)\\(?![\\"/bfnrtu])', r'\\\\', raw)
obj = json.loads(fixed)
p = pathlib.Path(out_path)
p.write_text(json.dumps(obj, ensure_ascii=False, indent=2) + "\n", encoding="utf-8", newline="\n")
# Control-char check
t = p.read_text(encoding="utf-8")
ctrl = [(i, repr(t[max(0,i-10):i+10])) for i, c in enumerate(t) if ord(c) < 32 and c != "\n"]
if ctrl:
    print("WARN CTRL:", ctrl[:5])
res = subprocess.run([sys.executable, "record/scratch/chk.py", str(p), schema], capture_output=True, text=True)
print(res.stdout, end="")
if res.stderr:
    print(res.stderr, end="", file=sys.stderr)
sys.exit(res.returncode)
