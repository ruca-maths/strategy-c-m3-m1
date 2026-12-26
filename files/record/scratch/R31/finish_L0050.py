import json

# 1. Clean 1241-21-L0050.json
p = 'record/calls/1241-21-L0050.json'
s = open(p, encoding='utf-8').read().strip()
if s.startswith('```'):
    s = s.split('\n', 1)[1]
if s.endswith('```'):
    s = s.rsplit('\n', 1)[0]
d = json.loads(s.strip())
open(p, 'w', encoding='utf-8').write(json.dumps(d, ensure_ascii=False, indent=2))
print('Cleaned 1241-21-L0050.json:', d['status'], d['remaining_sorry'], d['iterations_used'])

# 2. Update ledger/ledger.jsonl (preserve CRLF)
lines = open('ledger/ledger.jsonl', encoding='utf-8').read().splitlines()
out = []
for ln in lines:
    o = json.loads(ln)
    if o['id'] == 'L-0050':
        o['formal_status'] = '形式検証済み'
    out.append(json.dumps(o, ensure_ascii=False))
open('ledger/ledger.jsonl', 'wb').write(('\r\n'.join(out) + '\r\n').encode('utf-8'))

# 3. Verify ledger counts & CRLF
b = open('ledger/ledger.jsonl', 'rb').read()
ls = b.splitlines()
fv = sum(1 for ln in ls if json.loads(ln.decode('utf-8')).get('formal_status') == '形式検証済み')
print(f'ledger.jsonl: {len(ls)} lines, {b.count(b"\\r\\n")} CRLF, 形式検証済み={fv}')

# 4. Update ledger/proofs/L-0050.md header
md = open('ledger/proofs/L-0050.md', encoding='utf-8').read()
md_new = md.replace('（形式状態: 未着手）', '（形式状態: 形式検証済み）')
assert md_new != md
open('ledger/proofs/L-0050.md', 'w', encoding='utf-8').write(md_new)

# 5. Write formal/reports/FT-0042.json
ft = {
    "report_id": "FT-0042",
    "round": "R31",
    "lemma_id": "L-0050",
    "provisional_id": "C-R04-06",
    "decl": "Proj.L0050",
    "stmt": "Proj.L0050.Stmt",
    "stmt_file": "lean/Proj/Statements/L0050.lean",
    "proof_file": "lean/Proj/Lemmas/L0050.lean",
    "fidelity_verdict": "形式版が強い",
    "fidelity_confidence": 0.95,
    "check_status": "verified",
    "check_file": "formal/checks/L0050.json",
    "formal_status": "形式検証済み",
    "axioms": [
        "propext",
        "Classical.choice",
        "Quot.sound"
    ],
    "notes": "R31 形式トラック（(H15)＝L-0397 の直接未着手依存鎖の最下段、難易度 L）。c20（1238）→ c03（1239）→ c04（1240、形式版が強い・証明段 13-14 と厳密整合）→ 凍結 → c21（1241、3反復）→ check verified（1回目）。依存の L-0007, L-0013, L-0024, L-0035 はいずれも形式検証済み。残る直接未着手依存（L-0270 より上）は 11 件（L-0186, L-0297, L-0033, L-0390, L-0391, L-0392, L-0393, L-0394, L-0395, L-0396, L-0397）。"
}
open('formal/reports/FT-0042.json', 'w', encoding='utf-8').write(json.dumps(ft, ensure_ascii=False, indent=2) + '\n')
print('Wrote formal/reports/FT-0042.json')
