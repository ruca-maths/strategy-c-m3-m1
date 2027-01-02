import json, pathlib, re, io, sys

sys.stdout = io.TextIOWrapper(sys.stdout.buffer, encoding="utf-8")
L = {}
for line in open("ledger/ledger.jsonl", encoding="utf-8"):
    if line.strip():
        e = json.loads(line)
        L[e["id"]] = e

for i in ["L-0420", "L-0421", "L-0422", "L-0423"]:
    e = L[i]
    proof = pathlib.Path(e["proof_file"]).read_text(encoding="utf-8")
    body = proof[proof.index("## 主張"):]
    body = re.sub(r"(?ms)^## (検証|単独検証|横断)[^\n]*\n.*?(?=^## |\Z)", "", body)
    out = f"# {i}\n\n{body}\n\n## 依存先の主張（台帳）\n\n"
    for d in e["depends_on"]:
        out += f"### [{d}]（{L[d]['status']}）\n{L[d]['statement']}\n\n"
    pathlib.Path(f"record/scratch/R33/recheck-{i}.md").write_text(out, encoding="utf-8")


def closure(root):
    seen, stack = set(), [root]
    while stack:
        x = stack.pop()
        if x not in seen:
            seen.add(x)
            stack += L[x].get("depends_on", [])
    return seen


def order(ids):
    done = []
    def visit(x):
        if x in done:
            return
        for d in L[x].get("depends_on", []):
            if d in ids:
                visit(d)
        done.append(x)
    for x in sorted(ids):
        visit(x)
    return done


for name, root in [("H15", "L-0397"), ("H84", "L-0423")]:
    c = closure(root)
    ok = sorted(x for x in c if L[x]["formal_status"] == "形式検証済み" or "verified" in L[x]["formal_status"])
    print(name, root, "total", len(c), "verified", len(ok))
    print(" verified:", " ".join(ok))
    print(" open(bottom-up):", " ".join(x for x in order(c) if x not in ok))
print(sorted({e["formal_status"] for e in L.values()}))
