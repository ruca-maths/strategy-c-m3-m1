import glob, json, os, pathlib, re

print("=== RECENT PLANS ===")
for r in ["R44", "R45", "R46", "R47", "R48"]:
    p = pathlib.Path(f"rounds/{r}/plan.json")
    if p.exists():
        d = json.loads(p.read_text(encoding="utf-8"))
        slots = d.get("slots", [])
        print(f"=== {r} slots={len(slots)} ===")
        for s in slots:
            sid = s.get("id")
            sk = s.get("kind", s.get("type", ""))
            sg = (s.get("goal", s.get("target", "")))[:100].replace("\n", " ")
            print(f"  {sid} [{sk}] {sg}")

print("\n=== AUDIT R48 ===")
a = json.loads(pathlib.Path("rounds/R48/audit.json").read_text(encoding="utf-8"))
for k, v in a.items():
    if isinstance(v, list):
        print(f"  {k}: {len(v)}")

print("\n=== R48 CALLS ===")
files = []
for f in glob.glob("record/calls/*.md"):
    m = re.match(r"^(\d+)-(\d+)-", os.path.basename(f))
    if m and int(m.group(1)) >= 1727:
        files.append((int(m.group(1)), int(m.group(2)), os.path.basename(f), os.path.getsize(f)))
files.sort()
print(f"COUNT={len(files)} min={files[0][0]} max={files[-1][0]}")
for n, role, name, sz in files:
    print(f"  {n} role={role:02d} {sz:7d}B {name}")

print("\n=== VERDICT STATS R47 vs R48 ===")
for r in ["R47", "R48"]:
    vdir = pathlib.Path(f"rounds/{r}/verdicts")
    counts = {}
    for p in sorted(vdir.glob("*.json")):
        if p.name == "cross.json":
            continue
        d = json.loads(p.read_text(encoding="utf-8"))
        key = (d.get("mode"), d.get("verdict"))
        counts[key] = counts.get(key, 0) + 1
    print(f"  {r}: {counts}")

print("\n=== RECENT FORMAL REPORTS (FT-0055..FT-0059) ===")
for i in range(55, 60):
    p = pathlib.Path(f"formal/reports/FT-{i:04d}.json")
    if p.exists():
        d = json.loads(p.read_text(encoding="utf-8"))
        print(f"  FT-{i:04d} ({d['round']} {d['lemma_id']}): {d['check_status']} | fid={d['fidelity_verdict']} {d['fidelity_confidence']} | {d['notes'][:120]}")

print("\n=== L-0254 DOWNSTREAM READY CHECK ===")
L = [json.loads(l) for l in open("ledger/ledger.jsonl", encoding="utf-8") if l.strip()]
ver_ids = {o["id"] for o in L if o.get("formal_status") == "形式検証済み"} | {"L-0254"}
for o in L:
    if o["id"] in ("L-0376", "L-0332", "L-0471", "L-0564", "L-0578"):
        deps = o.get("depends_on", [])
        miss = [d for d in deps if d not in ver_ids]
        print(f"  {o['id']}: status={o.get('formal_status')} deps={deps} missing_if_L0254_ok={miss}")

print("\n=== BUDGET USAGE ===")
print(f"  ledger={len(L)}, verified_before_L0254={len(ver_ids)-1}")
print(f"  R48 rounds elapsed: 48/100 (remaining 52)")
