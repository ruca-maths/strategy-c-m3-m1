import json, pathlib

v = json.load(open('rounds/R51/verdicts/C-R51-12.json', encoding='utf-8'))
src = pathlib.Path('record/scratch/R51/cands/C-R51-12.md').read_text(encoding='utf-8')
head, refs = src.split('\n---\n', 1)

# Build repaired C-R51-12r applying ONLY the 6 suggested_fix items from C-R51-12.json (minimal diff!)
st_new = v['issues'][0]['suggested_fix'].replace('主張全文を次で差し替える：「', '').rstrip('」')
hy_new = (
    "- ℕ := {0, 1, 2, …}、P_fan, τ_fan, 𝟎, p_{a, c}（[L-0576] の p_{k, j}）, D, Z_1, U_b は [L-0576] の通り（Type 0）。\n"
    "- 第 n 座標射影 π_n : Z_1 → P_fan（n ∈ ℕ）および逆写像成分 k, j : D → ℕ は [L-0600] の通り。\n"
    "- A ⊆ D^ℕ、p ∈ cl_{Z_1}(A) ∖ A、かつ cl_{Z_1}(A) ⊆ D^ℕ ∪ {p}。\n"
    "- ZFC の選択公理（Classical.choice）を仮定する。\n"
    "- 参照補題ヘッダ確認: [L-0576], [L-0600], [L-0601] はいずれも非形式検証済み・形式未着手（台帳ヘッダ上の未検証の前提: なし）。"
)

pr_old = head.split('\n## 証明\n', 1)[1].strip()
# Step 1
s1 = (
    "1. A ⊆ D^ℕ ⊆ P_fan^ℕ = Z_1 である。p ∈ D^ℕ のときは D = P_fan ∖ {𝟎} より全 n ∈ ℕ で p(n) ≠ 𝟎、"
    "したがって S(p) := {n ∈ ℕ : p(n) = 𝟎} = ∅ ゆえ、[L-0601]（前提 A ⊆ Z_1、p ∈ cl_{Z_1}(A) ∖ A、S(p) = ∅）により"
    "高々可算部分集合 F^* ⊆ A で cl_{Z_1}(F^*) = F^* ∪ {p} を満たすものが存在する。"
    "以下 p ∉ D^ℕ とし、p ∈ cl_{Z_1}(A) ⊆ P_fan^ℕ かつ P_fan = {𝟎} ∪ D よりある n_0 ∈ ℕ で p(n_0) = 𝟎 を満たすものを 1 つ固定する。"
)
# Step 2
s2 = (
    "2. A ⊆ D^ℕ なので、任意の x ∈ A に対し x(n_0) ∈ D であり、M(x) := n_0 + max(k(x(n_0)), j(x(n_0))) + 1 ∈ ℕ（とくに n_0 < M(x)）が定まる。"
    "長さ別の互いに素な有限列集合 D^{<ℕ} := ⋃_{ℓ ∈ ℕ} D^ℓ（各 s ∈ D^ℓ に対し一意な長さ |s| := ℓ と各成分 s(i) ∈ D（i < |s|）が定まる）の部分集合 "
    "P_p := {(x(0), …, x(M(x) - 1)) ∈ D^{M(x)} : x ∈ A} を定める。"
    "[L-0576](1) より D ⊆ P_fan は可算なので、単元集合 D^0 を含む各 D^ℓ は可算であり、[標準: 可算集合の有限直積および可算和は可算] より D^{<ℕ}、したがって P_p ⊆ D^{<ℕ} は高々可算である。"
    "各 s ∈ P_p に対し、Classical.choice により M(x_s) = |s| かつ全 i < |s| で x_s(i) = s(i) を満たす x_s ∈ A を 1 つ選び、F^* := {x_s : s ∈ P_p} ⊆ A とおく。"
    "F^* は高々可算集合 P_p の像ゆえ高々可算である。"
    "なお全 s ∈ P_p で n_0 < M(x_s) = |s| ゆえ x_s(n_0) = s(n_0) であり、したがって |s| = n_0 + max(k(s(n_0)), j(s(n_0))) + 1 が成り立つ。"
)
# Step 3
s3 = (
    "3. （p ∈ cl_{Z_1}(F^*) の確認）p を含む任意の W ∈ τ_Z をとると、有限集合 S ⊆ ℕ と各 i ∈ S の U_i ∈ τ_fan（p(i) ∈ U_i）で ⋂_{i ∈ S} π_i^{-1}(U_i) ⊆ W なるものが存在する。"
    "N := 0（S = ∅ のとき）、N := 1 + max S（S ≠ ∅ のとき）とおく。"
    "n_0 ∈ S なら [L-0576](2) より U_b ⊆ U_{n_0} なる b ∈ ℕ^ℕ をとり、n_0 ∉ S なら ∀ r ∈ ℕ, b(r) := 0 とおく。"
    "関数 b' ∈ ℕ^ℕ を b'(r) := max(b(r), N)（全 r ∈ ℕ）で定めると、[L-0600](4) より U_{b'} ⊆ U_b である。"
    "W' := π_{n_0}^{-1}(U_{b'}) ∩ ⋂_{i ∈ S ∖ {n_0}} π_i^{-1}(U_i)（S ∖ {n_0} = ∅ のときは π_{n_0}^{-1}(U_{b'})）は、"
    "[L-0576](2) の U_{b'} ∈ τ_fan、U_{b'} の定義による p(n_0) = 𝟎 ∈ U_{b'}、各 i ∈ S ∖ {n_0} の U_i ∈ τ_fan と p(i) ∈ U_i、S ∖ {n_0} の有限性、"
    "および積位相における π_i の連続性より p を含む Z_1 の開集合ゆえ、ある x ∈ A ∩ W' が存在する。"
    "x(n_0) ∈ U_{b'} ∩ D より [L-0600](4) から j(x(n_0)) + 1 > b'(k(x(n_0))) ≥ N、よって M(x) = n_0 + max(k(x(n_0)), j(x(n_0))) + 1 ≥ j(x(n_0)) + 1 > N である。"
    "s := (x(0), …, x(M(x) - 1)) ∈ P_p とおくと x_s ∈ F^* であり、任意の i ∈ S で i < N < M(x) = |s| より x_s(i) = s(i) = x(i)、"
    "したがって i = n_0 なら x_s(n_0) = x(n_0) ∈ U_{b'} ⊆ U_b ⊆ U_{n_0}、i ≠ n_0 なら x_s(i) = x(i) ∈ U_i となる。"
    "よって x_s ∈ F^* ∩ W であり p ∈ cl_{Z_1}(F^*) を得る。"
)
# Step 4
s4 = (
    "4. （cl_{Z_1}(F^*) ⊆ F^* ∪ {p} の確認）任意の y ∈ cl_{Z_1}(F^*) で y ≠ p をとる。"
    "F^* ⊆ A より y ∈ cl_{Z_1}(A) ∖ {p} ⊆ D^ℕ である。"
    "M := n_0 + max(k(y(n_0)), j(y(n_0))) + 1 > n_0 とおき、O := ⋂_{i < M} π_i^{-1}({y(i)}) とおくと、"
    "各 i < M で y(i) ∈ D より [L-0600](1) から {y(i)} ∈ τ_fan であり、{i ∈ ℕ : i < M} は有限集合ゆえ積位相における π_i の連続性から O ∈ τ_Z かつ y ∈ O である。"
    "任意の x_{s'} ∈ F^* ∩ O（s' ∈ P_p）に対し、n_0 < M より x_{s'}(n_0) = y(n_0) なのでステップ 2 より s'(n_0) = x_{s'}(n_0) = y(n_0) かつ "
    "|s'| = n_0 + max(k(y(n_0)), j(y(n_0))) + 1 = M であり、全 i < M = |s'| で s'(i) = x_{s'}(i) = y(i) となるため s' = s := (y(0), …, y(M - 1)) に一意に定まる。"
    "y を含む任意の V ∈ τ_Z に対し V ∩ O ∈ τ_Z が y を含み y ∈ cl_{Z_1}(F^*) なので V ∩ (F^* ∩ O) = (V ∩ O) ∩ F^* ≠ ∅、すなわち y ∈ cl_{Z_1}(F^* ∩ O) であり、"
    "とくに V := Z_1 として F^* ∩ O ≠ ∅ である。ゆえにある s_1 ∈ P_p で x_{s_1} ∈ F^* ∩ O が存在し、上記の一意性より s_1 = s なので s ∈ P_p かつ x_s ∈ F^* ∩ O、"
    "したがって F^* ∩ O = {x_s} が成り立つ。[L-0576](4) の Z_1 の T_1 性より {x_s} は閉集合なので y ∈ cl_{Z_1}(F^* ∩ O) = cl_{Z_1}({x_s}) = {x_s}、すなわち y = x_s ∈ F^* を得る。"
    "以上より cl_{Z_1}(F^*) ⊆ F^* ∪ {p} であり、F^* ⊆ cl_{Z_1}(F^*) およびステップ 3 の p ∈ cl_{Z_1}(F^*) と合わせて cl_{Z_1}(F^*) = F^* ∪ {p} を得る。"
)

md = (
    "# 候補 C-R51-12r（出典: R50-P3/D-L4；最小修復版）\n\n"
    f"## 主張\n{st_new}\n\n"
    f"## 仮定\n{hy_new}\n\n"
    "## 依存\nL-0576, L-0600, L-0601, Classical.choice\n\n"
    f"## 証明\n{s1}\n{s2}\n{s3}\n{s4}\n\n---\n{refs}"
)
out = pathlib.Path('record/scratch/R51/cands/C-R51-12r.md')
out.write_text(md, encoding='utf-8', newline='\n')
print("WROTE", out, len(md), "chars")
