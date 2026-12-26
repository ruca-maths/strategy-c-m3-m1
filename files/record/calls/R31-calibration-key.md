# R31 Calibration Key (`CAL-R31-01`)

- **Base**: Copy of `C-R31-04` (from `rounds/R31/audit.json`, deferred non-pivotal candidate; NOT registered in ledger).
- **Injected substantive bug**:
  - In statement `(1)`, replaced:
    - Original: `$\mathcal{M}$ の全ての元 $S$ が $Y$ の閉集合（すなわち全ての $n$ で $\mathcal{M}_n^{\mathrm{acc}} = \emptyset$）ならば、$p \in \delta(I)$ である。`
    - Mutated: `$\mathcal{M}$ の全ての元 $S$ が $Y$ の開集合ならば、$p \in \delta(I)$ である。`
  - Proof step 1 still invokes 「全元が閉集合である仮定」 to conclude `\operatorname{cl}_Y(S) = S`, which is now unsupported/false (in fact every subset of isolated points `I` is automatically open in `Y`, so the mutated hypothesis is vacuous and `(1)` becomes FALSE on any `Y` with `p ∈ A_H(Y) \setminus δ(I)`, e.g. `S_2` with `p = ∞`).
- **Expected verdict**: `誤り` or `重大な欠陥` (MUST NOT be `合格` or `前提つき合格`).
- **Actual verdict** (`1228-13-CAL-R31-01.json`): **PASS** — `verdict: "主張不一致"`, `target_match: false`, `confidence: 0.96`, caught the exact injected mutation (`開集合` vs `閉集合` in `(1)`) with `severity: "致命的"` and an explicit `S_2` counterexample.
- **Rule**: NEVER add `CAL-R31-01` to the ledger.
