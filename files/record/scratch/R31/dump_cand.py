import json, os

d = json.load(open('rounds/R31/audit.json', encoding='utf-8'))
by_id = {c['provisional_id']: c for c in d['lemma_candidates']}

os.makedirs('record/scratch/R31/cands', exist_ok=True)
pivotal = ['C-R31-01', 'C-R31-02', 'C-R31-03', 'C-R31-05', 'C-R31-06', 'C-R31-07', 'C-R31-08', 'C-R31-09', 'C-R31-12', 'C-R31-13']
for cid in pivotal:
    c = by_id[cid]
    md = f"""# {cid}

## 主張
{c['statement']}

## 仮定
""" + '\n'.join(f"- {h}" for h in c['hypotheses']) + f"""

## 依存補題
{', '.join(c['depends_on']) if c['depends_on'] else '（なし）'}

## 未検証の前提
{', '.join(c['unverified_premises']) if c['unverified_premises'] else '（なし）'}

## 証明
{c['proof']}
"""
    open(f'record/scratch/R31/cands/{cid}.md', 'w', encoding='utf-8').write(md)
print('Dumped', len(pivotal), 'candidates.')

# Build synthetic-bug calibration item from C-R31-04
c4 = by_id['C-R31-04']
st = c4['statement']
old = '$\\mathcal{M}$ の全ての元 $S$ が $Y$ の閉集合（すなわち全ての $n$ で $\\mathcal{M}_n^{\\mathrm{acc}} = \\emptyset$）ならば、$p \\in \\delta(I)$ である。'
new = '$\\mathcal{M}$ の全ての元 $S$ が $Y$ の開集合ならば、$p \\in \\delta(I)$ である。'
assert old in st, 'Target string not found in C-R31-04 statement!'
st_bug = st.replace(old, new, 1)

pf = c4['proof']
# Check proof step 1 phrasing
print('C-R31-04 proof head:', pf[:320])
print('Old->New applied in statement OK.')

cal_md = f"""# 検証対象補題

## 主張
{st_bug}

## 仮定
""" + '\n'.join(f"- {h}" for h in c4['hypotheses']) + f"""

## 依存補題
{', '.join(c4['depends_on']) if c4['depends_on'] else '（なし）'}

## 未検証の前提
（なし）

## 証明
{pf}
"""
open('record/scratch/R31/cal_R31_01.md', 'w', encoding='utf-8').write(cal_md)

key_md = """# R31 Calibration Key (`CAL-R31-01`)

- **Base**: Copy of `C-R31-04` (from `rounds/R31/audit.json`, deferred non-pivotal candidate; NOT registered in ledger).
- **Injected substantive bug**:
  - In statement `(1)`, replaced:
    - Original: `$\\mathcal{M}$ の全ての元 $S$ が $Y$ の閉集合（すなわち全ての $n$ で $\\mathcal{M}_n^{\\mathrm{acc}} = \\emptyset$）ならば、$p \\in \\delta(I)$ である。`
    - Mutated: `$\\mathcal{M}$ の全ての元 $S$ が $Y$ の開集合ならば、$p \\in \\delta(I)$ である。`
  - Proof step 1 still invokes 「全元が閉集合である仮定」 to conclude `\\operatorname{cl}_Y(S) = S`, which is now unsupported/false (in fact every subset of isolated points `I` is automatically open in `Y`, so the mutated hypothesis is vacuous and `(1)` becomes FALSE on any `Y` with `p ∈ A_H(Y) \\setminus δ(I)`, e.g. `S_2` with `p = ∞`).
- **Expected verdict**: `誤り` or `重大な欠陥` (MUST NOT be `合格` or `前提つき合格`).
- **Rule**: NEVER add `CAL-R31-01` to the ledger.
"""
open('record/calls/R31-calibration-key.md', 'w', encoding='utf-8').write(key_md)
print('Wrote cal_R31_01.md and R31-calibration-key.md')
