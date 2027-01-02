import json, pathlib

audit = json.load(open("rounds/R52/audit.json", encoding="utf-8"))
print(f"CANDIDATES: {len(audit['lemma_candidates'])}")
for c in audit["lemma_candidates"]:
    print(f"  {c['provisional_id']} <- {c['source']} | deps={c['depends_on']} | diff={c['formalization']['difficulty']} | st={len(c['statement'])}ch pr={len(c['proof'])}ch")
print(f"DEAD ENDS: {len(audit['dead_ends'])}")
for i, d in enumerate(audit["dead_ends"]):
    print(f"  DE#{i+1} <- {d['source']}: {d['statement'][:100]}...")
