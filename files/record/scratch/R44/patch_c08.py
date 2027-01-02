import json, pathlib

v = json.loads(pathlib.Path("rounds/R44/verdicts/C-R44-08.json").read_text(encoding="utf-8"))
orig = pathlib.Path("record/scratch/R44/cands/C-R44-08.md").read_text(encoding="utf-8")

# Split before the reference statements section so we only patch header/hypotheses/proof
marker = "\n---\n\n## 参照される主張の全文（検証用）"
assert marker in orig
body, ref = orig.split(marker, 1)

# Extract verbatim suggested_fix texts
fix_s1_end = v["issues"][0]["suggested_fix"]
fix_s1_ab = v["issues"][1]["suggested_fix"]
fix_s1_head = v["issues"][2]["suggested_fix"]
fix_s1_mid = v["issues"][3]["suggested_fix"]
fix_s2 = v["issues"][4]["suggested_fix"]
fix_s3 = v["issues"][5]["suggested_fix"]
fix_hyp = v["issues"][6]["suggested_fix"]

# Clean quotation prefixes like "ステップ 1 末尾の…を次に差し替える：「…」。"
def strip_wrap(s):
    if "：「" in s and s.endswith("」"):
        return s.split("：「", 1)[1][:-1]
    if "：「" in s and s.endswith("」。"):
        return s.split("：「", 1)[1][:-2]
    if "：" in s:
        return s.split("：", 1)[1]
    return s

# 1. Hypotheses
old_hyp = """- A ⊆ ℙ は任意の閉部分集合である。
- 実数の Archimedes 性（ZFC の標準定理）。
- Classical.choice（[L-0507](c) の全単射番号づけ固定、排中律分岐、n_x, s_x の選択）。"""
assert old_hyp in body
body = body.replace(old_hyp, strip_wrap(fix_hyp), 1)

# 2. Step 1 head
s1_head_old = "1. (Z_A での閉包判定：T_K ∩ Bad(f) = ∅ ⇒ f ∈ cl_{Z_A}(W_K^A)) K = ∅ なら W_∅^A = Z_A で自明。以下 K ≠ ∅ とし任意の基本開近傍 B(f; M_0, ε) ∩ Z_A（M_0 ∈ ℐ_ctbl(ℙ), ε > 0）をとる。M := M_0 ∪ Γ(K) は非空コンパクト（[L-0507](b)）、f ∈ C(ℙ, ℝ) より |f| が非空コンパクト M 上で連続ゆえ S_M := max_{y ∈ M} |f(y)| が定まる。η := min(1/2, ε/(2(S_M + 1))) ∈ (0, 1/2] とおくと 0 < 1 - η < 1 かつ全 y ∈ M で η|f(y)| < ε。[L-0510](1)-(D1)・連続性・[L-0507](a)(e)(f)(F4) と K のコンパクト性から有限個の t_1, ..., t_p ∈ T_K（p ≥ 1）で K ⊆ ⋃_i [t_i] かつ全 y ∈ [t_i] で |f(y)| < θ_{κ̄_f(t_i)} をとる。"
assert s1_head_old in body
body = body.replace(s1_head_old, strip_wrap(fix_s1_head), 1)

# 3. Step 1 mid (H, a/b, p_s, U_s, U, g)
s1_mid_old = "H := {s : ∃ i, s ⊆ t_i} ⊆ T_K、j_s := κ̄_f(s)、H_1 := {s ∈ H : f ∉ N_s^{j_s}} とし、排他的二択 (α)（∃ n_s, |f(y_{n_s}^s)| ≤ 1/2 ∧ ∀ i < n_s, 1/2 < |f(y_i^s)| ≤ η_{j_s}）と (β)（∀ i, 1/2 < |f(y_i^s)| ≤ η_{j_s}）に分ける。H_β := {s ∈ H_1 : (β)}、M ⊆ K_b（[L-0039](3)）とし、s ∈ H_β で p_s := s⌒(b(|s|)+1)⌒0^ω ∈ D_s、U_s := [s⌒(b(|s|)+1)]（clopen, U_s ∩ M = ∅）、y_{n_s}^s = p_s、U := ⋃_{s ∈ H_β} U_s（clopen, U ∩ M = ∅）とおく。g := (1 - η) f · 𝟏_{ℙ ∖ U} と定めると：U と ℙ ∖ U が開で各々上で連続（定数 0 と (1 - η)f）ゆえ g ∈ Z_ℙ；∀ a ∈ A で f(a) = 0 より g(a) = 0 ゆえ g ∈ Z_A；M_0 ⊆ M ⊆ ℙ ∖ U 上で |g - f| = η|f| < ε ゆえ g ∈ B(f; M_0, ε)；"
assert s1_mid_old in body
s1_mid_new = (
    "H := {s ∈ ℕ^{<ℕ} : ∃ i ∈ {1, ..., p}, s ⊆ t_i} は非空（p ≥ 1 より t_1 ∈ H）・有限（各 t_i の始切片は有限個）・始切片閉で、t_i ∈ T_K と [L-0507](b) より H ⊆ T_K。"
    "j_s := κ̄_f(s)、H_1 := {s ∈ H : f ∉ N_s^{j_s}} とおく。"
    + strip_wrap(fix_s1_ab)
    + " H_β := {s ∈ H_1 : (β)}（H の部分集合ゆえ有限）、M のコンパクト性と [L-0039](3) より M ⊆ K_b なる b ∈ ℕ^ℕ をとり、各 s ∈ H_β で p_s := s⌒(b(|s|)+1)⌒0^ω = z_{s⌒(b(|s|)+1)} ∈ D ∩ [s] = D_s、U_s := [s⌒(b(|s|)+1)]（[L-0507](a) より clopen；x ∈ U_s なら x(|s|) = b(|s|) + 1 > b(|s|) ゆえ x ∉ K_b、よって U_s ∩ M = ∅）とおき、i ↦ y_i^s の全単射性より y_{n_s}^s = p_s なる n_s ∈ ℕ をとる。U := ⋃_{s ∈ H_β} U_s は clopen 集合の有限和（H_β = ∅ なら U = ∅）ゆえ clopen かつ U ∩ M = ∅。"
    "g := (1 - η) f · 𝟏_{ℙ ∖ U} と定めると：{U, ℙ ∖ U} は ℙ の互いに素な開被覆であり g の各上への制限（定数 0 と (1 - η)f）は連続ゆえ貼合せ補題より g ∈ C(ℙ, ℝ) = Z_ℙ；∀ a ∈ A で f(a) = 0 より g(a) = 0 ゆえ g ∈ Z_A；M_0 ⊆ M ⊆ ℙ ∖ U 上で |g - f| = η|f| < ε ゆえ g ∈ B(f; M_0, ε)；"
)
body = body.replace(s1_mid_old, s1_mid_new, 1)

# 4. Step 1 end
s1_end_old = "全 s ∈ H_1 で g ∈ L_s^{j_s}；帰納法で全 s ∈ H で κ_g(s) ≥ j_s；ゆえに (W1)(W2) がともに成立し g ∈ W_K^A ∩ B(f; M_0, ε)。"
assert s1_end_old in body
body = body.replace(s1_end_old, strip_wrap(fix_s1_end), 1)

# 5. Step 2
s2_old = "f ∈ Z_A ∖ ⋃_{W ∈ 𝒜} cl_{Z_A}(W) とし ℐ' := {K : W_{φ(K)}^A ∈ 𝒜} とおくと、ステップ 1 の対偶と [L-0512](1) より全 K ∈ ℐ' で T_{φ(K)} ∩ Bad(f) ≠ ∅。[L-0510](2) と [L-0512](2) より有限集合 F ⊆ Bad(f) が全 K ∈ ℐ' で T_{φ(K)} ∩ F ≠ ∅ を満たす。V := (⋂_{s ∈ F} V_s) ∩ Z_A（F = ∅ で Z_A；V_s は [L-0509]）は f の Z_A-開近傍で ⋃ 𝒜 と素ゆえ f ∉ cl_{Z_A}(⋃ 𝒜)。"
assert s2_old in body
body = body.replace(s2_old, strip_wrap(fix_s2), 1)

# 6. Step 3
s3_old = "3. (𝒰_n^A の単一 CP 性と 𝒰^A の (i)〜(iv)) m_{2^{-n}}|_{Z_A} が自己同相写像（[L-0507](d)）ゆえ各 𝒰_n^A は 𝟎 を含む開集合の単一 CP 族（[L-0508](1)(2), [L-0512](1)）で 2^{-n} W_{φ(K)}^A ⊆ B(𝟎; φ(K), 2^{1-n}) ∩ Z_A。(i)(ii) が従う。(iii)：B(𝟎; K_0, ε) ∩ Z_A ⊆ O に対し Archimedes 性で 2^{1-n} ≤ ε、K := K_0 ∪ {d_0, ..., d_n} ∈ ℐ_ctbl(ℙ)（[L-0507](b)）で (n, K) ∈ J かつ 2^{-n} W_{φ(K)}^A ⊆ B(𝟎; K_0, ε) ∩ Z_A ⊆ O（[L-0512](1)）。(iv)：f ∈ cl_{Z_A}(⋃ 𝒮)（𝒮 ≠ ∅）で f = 𝟎 なら自明。f ≠ 𝟎 なら稠密性（[L-0507](c)）で c := |f(d_i)| > 0、N := max(i, 1, N_0)（N_0 > 4/c）で 2^{1-N} < c/2。𝒮_n := {U ∈ 𝒮 : ∃ K ∈ ℐ_ctbl(ℙ), (n, K) ∈ J ∧ U = 2^{-n} W_{φ(K)}^A} ⊆ 𝒰_n^A に対し B(f; {d_i}, c/2) ∩ Z_A が ⋃_{n ≥ N} ⋃ 𝒮_n と素ゆえ、f ∈ ⋃_{n=0}^{N-1} cl_{Z_A}(⋃ 𝒮_n) となり 𝒰_n^A の単一 CP 性よりある U ∈ 𝒮 で f ∈ cl_{Z_A}(U)。"
assert s3_old in body
s3_new = (
    "3. (𝒰_n^A の単一 CP 性と 𝒰^A の (i)〜(iv)) "
    + strip_wrap(fix_s3).replace(
        "U ∈ 𝒮_n（U = 2^{-n} W_{φ(K)}^A, (n, K) ∈ J）",
        "U ∈ 𝒮_n（ここで 𝒮_n := {U ∈ 𝒮 : ∃ K ∈ ℐ_ctbl(ℙ), (n, K) ∈ J ∧ U = 2^{-n} W_{φ(K)}^A} ⊆ 𝒰_n^A、すなわち U = 2^{-n} W_{φ(K)}^A, (n, K) ∈ J）",
        1,
    )
)
# Also keep (i)(ii) explicit
s3_new = s3_new.replace(
    "(iii) では",
    "これにより (i)(ii) が従う（∀(n, K) ∈ J, 2^{-n} W_{φ(K)}^A ∈ 𝒰_n^A）。(iii) では",
    1,
)
body = body.replace(s3_old, s3_new, 1)

# Rename header
body = body.replace("# 候補 C-R44-08（出典: R44-P2/D-L4）", "# 候補 C-R44-08r（C-R44-08 最小修復版：1615 の suggested_fix 全文をそのまま反映；出典: R44-P2/D-L4）", 1)

out = body + marker + ref
pathlib.Path("record/scratch/R44/cands/C-R44-08r.md").write_text(out, encoding="utf-8")
print("WROTE C-R44-08r.md:", len(out), "chars")
