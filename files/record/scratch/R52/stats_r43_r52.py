import glob
import json
import os
import pathlib
import re
from collections import Counter

rd_jsonl = lambda p: [json.loads(line) for line in open(p, encoding="utf-8") if line.strip()]

L = rd_jsonl("ledger/ledger.jsonl")
X = rd_jsonl("ledger/dead_ends.jsonl")
A = rd_jsonl("record/attempts.jsonl")
Q = rd_jsonl("formal/queue.jsonl")

print("=== OVERALL COUNTS (END OF R52) ===")
print(f"Ledger total: {len(L)}")
print("By formal_status:", dict(Counter(o.get("formal_status") for o in L)))
print("By informal/status:", dict(Counter(o.get("status") for o in L)))
print(f"Hold IDs: {[o['id'] for o in L if o.get('formal_status') == '形式化保留']}")
print(f"Dead ends total: {len(X)}")
print(f"Attempts total: {len(A)}")
print(f"Queue total: {len(Q)}")

rounds_10 = [f"R{r}" for r in range(43, 53)]
print("\n=== R43-R52 PER-ROUND ADOPTED LEMMAS ===")
l_by_r = Counter()
for o in L:
    src = str(o.get("round", "") or o.get("source", ""))
    m = re.search(r"R(\d+)", src)
    if m:
        rname = f"R{int(m.group(1))}"
        if rname in rounds_10:
            l_by_r[rname] += 1
tot_l = 0
for r in rounds_10:
    print(f"  {r}: {l_by_r[r]}")
    tot_l += l_by_r[r]
print(f"  TOTAL R43-R52 (by round field): {tot_l}")

# Also double check by scanning ledger/proofs/L-*.md headers for R43..R52
l_md_by_r = Counter()
for p in sorted(glob.glob("ledger/proofs/L-*.md")):
    txt = pathlib.Path(p).read_text(encoding="utf-8")
    m = re.search(r"\*\*出典\*\*:\s*.*?(R\d+)", txt)
    if m and m.group(1) in rounds_10:
        l_md_by_r[m.group(1)] += 1
print("  (Check via proof md 出典):", {r: l_md_by_r[r] for r in rounds_10}, "SUM=", sum(l_md_by_r.values()))

# Check exact IDs of R43..R52 from ledger if possible
r43_52_ids = []
for o in L:
    rfield = str(o.get("round", ""))
    if rfield in rounds_10:
        r43_52_ids.append(o["id"])
print(f"  (Check ledger keys sample): {list(L[-1].keys())}")
print(f"  (Sample last 3 rounds): {[(o['id'], o.get('round'), o.get('added_round'), o.get('source')) for o in L[-3:]]}")

print("\n=== R43-R52 DEAD ENDS ===")
x_by_r = Counter()
for o in X:
    for k in ("round", "added_round", "source"):
        v = str(o.get(k, ""))
        m = re.search(r"R(\d+)", v)
        if m:
            rname = f"R{int(m.group(1))}"
            if rname in rounds_10:
                x_by_r[rname] += 1
                break
for r in rounds_10:
    print(f"  {r}: {x_by_r[r]}")
print(f"  TOTAL R43-R52: {sum(x_by_r.values())}")
print(f"  (Sample dead_end keys): {list(X[-1].keys())}")
print(f"  (Sample last 3 dead_ends): {[(o.get('id'), o.get('round'), o.get('source')) for o in X[-3:]]}")

print("\n=== R43-R52 ATTEMPTS ===")
a_by_r = Counter()
for o in A:
    v = str(o.get("round", ""))
    m = re.search(r"R(\d+)", v)
    if m and f"R{int(m.group(1))}" in rounds_10:
        a_by_r[f"R{int(m.group(1))}"] += 1
print({r: a_by_r[r] for r in rounds_10}, "SUM=", sum(a_by_r.values()))
print(f"  (Sample attempt keys): {list(A[-1].keys())}")

print("\n=== R43-R52 FORMAL REPORTS (FT-*.json) ===")
fts = []
for p in sorted(glob.glob("formal/reports/FT-*.json")):
    d = json.loads(pathlib.Path(p).read_text(encoding="utf-8"))
    if d.get("round") in rounds_10:
        fts.append(d)
print(f"FT count in R43-R52: {len(fts)}")
first_pass = 0
for d in fts:
    notes = d.get("notes", "")
    fp = "初回パス: あり" in notes
    if fp:
        first_pass += 1
    print(f"  {d['report_id']} {d['round']} {d['lemma_id']} status={d['check_status']} fid={d['fidelity_verdict']}({d['fidelity_confidence']}) first_pass={fp}")
print(f"  Verified in R43-R52: {sum(1 for d in fts if d['check_status']=='verified')}/{len(fts)}")
print(f"  First-pass recorded 'あり': {first_pass}/{len(fts)}")

print("\n=== R41-R52 FORMAL REPORTS STREAK CHECK ===")
fts_41 = []
for p in sorted(glob.glob("formal/reports/FT-*.json")):
    d = json.loads(pathlib.Path(p).read_text(encoding="utf-8"))
    m = re.match(r"^R(\d+)$", str(d.get("round", "")))
    if m and 41 <= int(m.group(1)) <= 52:
        fts_41.append(d)
print(f"FT count in R41-R52: {len(fts_41)}, verified={sum(1 for d in fts_41 if d['check_status']=='verified')}")
for d in fts_41:
    print(f"  {d['report_id']} {d['round']} {d['lemma_id']} status={d['check_status']} fp={'初回パス: あり' in d.get('notes','')}")

print("\n=== CALL COUNTS PER ROUND (R43-R52) ===")
c_by_r = Counter()
for p in glob.glob("record/calls/*.md"):
    name = os.path.basename(p)
    m = re.match(r"^\d+-\d+-(R\d+)-", name)
    if m and m.group(1) in rounds_10:
        c_by_r[m.group(1)] += 1
for r in rounds_10:
    print(f"  {r}: {c_by_r[r]}")
print(f"  TOTAL CALLS R43-R52: {sum(c_by_r.values())}")

print("\n=== CALIBRATIONS & LITERATURE IN R43-R52 ===")
for p in sorted(glob.glob("record/calls/*CAL*.md")):
    name = os.path.basename(p)
    if any(f"-{r}-" in name for r in rounds_10):
        print("  CAL:", name)
for p in sorted(glob.glob("record/calls/*-05-*.md")):
    name = os.path.basename(p)
    if any(f"-{r}-" in name for r in rounds_10):
        print("  LIT:", name)
for p in sorted(glob.glob("record/calls/*calibration-key*.md")):
    name = os.path.basename(p)
    if any(name.startswith(r) for r in rounds_10):
        print("  CAL-KEY:", name)
print("  Literature Q files in R43-R52:")
for p in sorted(glob.glob("record/literature/Q-*.md")):
    txt = pathlib.Path(p).read_text(encoding="utf-8", errors="ignore")[:300]
    if any(r in txt for r in rounds_10):
        print("   ", os.path.basename(p))

print("\n=== R42 END BASELINE (via git show or ledger) ===")
r43_l_min = min(o["id"] for o in L if str(o.get("round", "")) in rounds_10) if any(str(o.get("round", "")) in rounds_10 for o in L) else None
print("Min L-id in R43-R52:", r43_l_min)
print("Max L-id:", L[-1]["id"])
print("Max X-id:", X[-1]["id"])
print("Last 5 R52 ledger entries:", [(o["id"], o.get("round"), o.get("provisional_id")) for o in L[-10:]])

print("\n=== VERDICTS SUMMARY R43-R52 (SOLO LEMMA FIRST-PASS) ===")
for r in rounds_10:
    vf_list = sorted(glob.glob(f"rounds/{r}/verdicts/C-*.json"))
    vc = Counter()
    for vf in vf_list:
        d = json.loads(pathlib.Path(vf).read_text(encoding="utf-8"))
        vc[d.get("verdict")] += 1
    print(f"  {r}: solo_files={len(vf_list)} {dict(vc)}")
