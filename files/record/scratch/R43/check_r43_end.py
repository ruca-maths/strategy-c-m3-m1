import glob, json, os, pathlib, re, subprocess

# 1. Sequential record/calls/ numbering 1561..final
calls = []
for f in glob.glob("record/calls/*.md"):
    name = os.path.basename(f)
    m = re.match(r"^(\d+)-", name)
    if m:
        n = int(m.group(1))
        if n >= 1561:
            calls.append((n, name))
calls.sort()
nums = [n for n, _ in calls]
expected = list(range(1561, nums[-1] + 1)) if nums else []
dups = [n for n in nums if nums.count(n) > 1]
gaps = sorted(set(expected) - set(nums))
print(f"CALLS 1561..{nums[-1]}: count={len(calls)}, gaps={gaps}, dups={sorted(set(dups))}")
for n, name in calls:
    sz = os.path.getsize(f"record/calls/{name}")
    assert sz > 0, f"EMPTY call file: {name}"

# Check STATE.md call count matches nums[-1]
state = pathlib.Path("record/STATE.md").read_text(encoding="utf-8")
m_cc = re.search(r"呼び出し回数:\s*(\d+)", state)
state_cc = int(m_cc.group(1)) if m_cc else None
print(f"STATE call count: {state_cc} (matches max={nums[-1]}? {state_cc == nums[-1]})")

# 2. Check role=12 sizes match rounds/R43/drafts/P*.md
for p in ["P1", "P2"]:
    cand = [name for _, name in calls if f"-12-R43-{p}." in name]
    assert len(cand) == 1, (p, cand)
    sz_call = os.path.getsize(f"record/calls/{cand[0]}")
    sz_draft = os.path.getsize(f"rounds/R43/drafts/{p}.md")
    print(f"DRAFT {p}: call={cand[0]} ({sz_call} bytes) vs draft ({sz_draft} bytes) => {'MATCH' if sz_call == sz_draft else 'MISMATCH'}")

# 3. Frozen files diff against G1
frozen = [
    "problem/PROBLEM.md", "problem/SPEC.md", "lean/Proj/Defs.lean",
    "lean/Proj/Problem.lean", "lean/Check.lean", "lean/CheckNeg.lean",
]
diff_out = subprocess.check_output(["git", "diff", "G1", "--"] + frozen, text=True)
print(f"FROZEN DIFF vs G1: {len(diff_out)} bytes ({'CLEAN' if not diff_out else 'DIRTY!'})")

# 4. Ledger counts
rd = lambda f: [json.loads(l) for l in open(f, encoding="utf-8") if l.strip()]
L = rd("ledger/ledger.jsonl")
X = rd("ledger/dead_ends.jsonl")
A = rd("record/attempts.jsonl")
Q = rd("formal/queue.jsonl")
ver = sum(1 for o in L if o.get("formal_status") == "形式検証済み")
hold = sum(1 for o in L if o.get("formal_status") == "形式化保留")
todo = sum(1 for o in L if o.get("formal_status") == "未着手")
print(f"COUNTS: L={len(L)} (verified={ver}, hold={hold}, todo={todo}), X={len(X)}, A={len(A)}, Q={len(Q)}")
for jf in ["ledger/ledger.jsonl", "formal/queue.jsonl", "ledger/dead_ends.jsonl", "record/attempts.jsonl"]:
    raw = open(jf, "rb").read()
    assert b"\n" not in raw.replace(b"\r\n", b""), f"Bare LF in {jf}"
print("CRLF OK on all 4 JSONL files")
