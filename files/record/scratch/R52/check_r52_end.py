import glob
import json
import os
import pathlib
import re
import subprocess

# 1. Sequential record/calls/ numbering 1847..1875
calls = []
for f in glob.glob("record/calls/*.md"):
    name = os.path.basename(f)
    m = re.match(r"^(\d+)-", name)
    if m:
        n = int(m.group(1))
        if n >= 1847:
            calls.append((n, name))
calls.sort()
nums = [n for n, _ in calls]
expected = list(range(1847, nums[-1] + 1)) if nums else []
dups = [n for n in nums if nums.count(n) > 1]
gaps = sorted(set(expected) - set(nums))
print(f"CALLS 1847..{nums[-1]}: count={len(calls)}, gaps={gaps}, dups={sorted(set(dups))}")
assert len(calls) == 29 and not gaps and not dups, (len(calls), gaps, dups)
assert nums[-1] == 1875, nums[-1]
for n, name in calls:
    sz = os.path.getsize(f"record/calls/{name}")
    assert sz > 0, f"EMPTY call file: {name}"

# Check STATE.md call count matches nums[-1]
state = pathlib.Path("record/STATE.md").read_text(encoding="utf-8")
m_cc = re.search(r"呼び出し回数:\s*(\d+)", state)
state_cc = int(m_cc.group(1)) if m_cc else None
print(f"STATE call count: {state_cc} (matches max={nums[-1]}? {state_cc == nums[-1]})")
assert state_cc == nums[-1], (state_cc, nums[-1])

# 2. Check role=11 sizes match briefings & role=12 match drafts
for p in ["P1", "P2", "P3"]:
    cb = [name for _, name in calls if f"-11-R52-{p}." in name]
    assert len(cb) == 1, (p, cb)
    sz_cb = os.path.getsize(f"record/calls/{cb[0]}")
    sz_b = os.path.getsize(f"rounds/R52/briefings/{p}.md")
    print(f"BRIEFING {p}: call={cb[0]} ({sz_cb} bytes) vs briefing ({sz_b} bytes) => {'MATCH' if sz_cb == sz_b else 'MISMATCH'}")
    assert sz_cb == sz_b, (p, sz_cb, sz_b)

    cd = [name for _, name in calls if f"-12-R52-{p}." in name]
    assert len(cd) == 1, (p, cd)
    sz_cd = os.path.getsize(f"record/calls/{cd[0]}")
    sz_d = os.path.getsize(f"rounds/R52/drafts/{p}.md")
    print(f"DRAFT {p}: call={cd[0]} ({sz_cd} bytes) vs draft ({sz_d} bytes) => {'MATCH' if sz_cd == sz_d else 'MISMATCH'}")
    assert sz_cd == sz_d, (p, sz_cd, sz_d)

# 2b. Verify target_match type discipline across all R52 verdicts
ver_files = sorted(glob.glob("rounds/R52/verdicts/*.json"))
for vf in ver_files:
    if os.path.basename(vf) == "cross.json":
        continue
    d = json.loads(pathlib.Path(vf).read_text(encoding="utf-8"))
    if d.get("mode") == "draft":
        assert isinstance(d["target_match"], bool), (vf, d["target_match"])
    elif d.get("mode") == "lemma":
        assert d["target_match"] is None, (vf, d["target_match"])
print(f"VERDICTS target_match type check ({len(ver_files)} files): ALL OK")

# 2c. Verify rounds/R52/advisor.json
adv = json.loads(pathlib.Path("rounds/R52/advisor.json").read_text(encoding="utf-8"))
recs = adv.get("recommendations", [])
assert isinstance(recs, list) and 1 <= len(recs) <= 5, len(recs)
print(f"ADVISOR JSON OK: {len(recs)} recommendations")

# 3. Frozen files diff against G1
frozen = [
    "problem/PROBLEM.md", "problem/SPEC.md", "lean/Proj/Defs.lean",
    "lean/Proj/Problem.lean", "lean/Check.lean", "lean/CheckNeg.lean",
]
diff_out = subprocess.check_output(["git", "diff", "G1", "--"] + frozen, text=True)
print(f"FROZEN DIFF vs G1: {len(diff_out)} bytes ({'CLEAN' if not diff_out else 'DIRTY!'})")
assert not diff_out, "Frozen files modified!"

# 3b. Verify freeze/frozen.sha256.json includes L0578.lean, L-0578.md has FT-0064, FT-0064 axioms
fsha = pathlib.Path("freeze/frozen.sha256.json").read_text(encoding="utf-8")
assert "L0578.lean" in fsha, "L0578.lean missing from frozen.sha256.json"
l578_md = pathlib.Path("ledger/proofs/L-0578.md").read_text(encoding="utf-8")
assert "形式状態: 形式検証済み (FT-0064)" in l578_md, "FT-0064 missing from ledger/proofs/L-0578.md"
ft64 = json.loads(pathlib.Path("formal/reports/FT-0064.json").read_text(encoding="utf-8"))
assert ft64["check_status"] == "verified" and set(ft64["axioms"]) <= {"propext", "Classical.choice", "Quot.sound"}, ft64
print(f"FROZEN SHA256 L0578.lean & FT-0064 header/axioms ({ft64['axioms']}): OK")

# 3c. Forbidden tokens scan on L0578.lean files
forbidden = ["sorry", "axiom", "admit", "native_decide", "implemented_by", "extern", "#eval", "run_cmd", "initialize"]
for lp in ["lean/Proj/Statements/L0578.lean", "lean/Proj/Lemmas/L0578.lean"]:
    txt = pathlib.Path(lp).read_text(encoding="utf-8")
    for tok in forbidden:
        assert not re.search(rf"(?<![A-Za-z0-9_]){re.escape(tok)}(?![A-Za-z0-9_])", txt), f"Forbidden {tok} in {lp}"
print("FORBIDDEN TOKENS scan on L0578 Statement & Lemma: CLEAN")

# 4. Ledger counts & CRLF
rd = lambda f: [json.loads(l) for l in open(f, encoding="utf-8") if l.strip()]
L = rd("ledger/ledger.jsonl")
X = rd("ledger/dead_ends.jsonl")
A = rd("record/attempts.jsonl")
Q = rd("formal/queue.jsonl")
ver = sum(1 for o in L if o.get("formal_status") == "形式検証済み")
hold = sum(1 for o in L if o.get("formal_status") == "形式化保留")
todo = sum(1 for o in L if o.get("formal_status") == "未着手")
print(f"COUNTS: L={len(L)} (verified={ver}, hold={hold}, todo={todo}), X={len(X)}, A={len(A)}, Q={len(Q)}")
assert len(L) == 624 and ver == 64 and hold == 2 and todo == 558, (len(L), ver, hold, todo)
assert len(X) == 245 and len(A) == 191 and len(Q) == 624, (len(X), len(A), len(Q))
for jf in ["ledger/ledger.jsonl", "formal/queue.jsonl", "ledger/dead_ends.jsonl", "record/attempts.jsonl"]:
    raw = open(jf, "rb").read()
    assert b"\n" not in raw.replace(b"\r\n", b""), f"Bare LF in {jf}"
print("CRLF OK on all 4 JSONL files")
print("ALL R52 END CHECKS PASSED!")
