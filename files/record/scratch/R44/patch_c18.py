import json, pathlib

v = json.loads(pathlib.Path("rounds/R44/verdicts/C-R44-18.json").read_text(encoding="utf-8"))
orig = pathlib.Path("record/scratch/R44/cands/C-R44-18.md").read_text(encoding="utf-8")

marker = "\n---\n\n## 参照される主張の全文（検証用）"
assert marker in orig
body, ref = orig.split(marker, 1)

# I1 replaces the entire 主張 paragraph verbatim
old_stmt = "(X, τ_X) を Type 0 の M_3 空間（X = ∅ を許す）、D ⊆ X を任意の部分集合とし、∞ ∉ ℕ として台集合 Y := (X × {∞}) ∪ (D × ℕ) ∈ Type 0 上に W_Y(U, m) := (U × {∞}) ∪ ((U ∩ D) × {k ∈ ℕ : k ≥ m})（U ∈ τ_X, m ∈ ℕ）、位相 τ_Y := {O ⊆ Y : ∀ (x, ∞) ∈ O, ∃ U ∈ τ_X, ∃ m ∈ ℕ, (x ∈ U ∧ W_Y(U, m) ⊆ O)} を定める（[L-0442](1) の部分空間位相と一致する）。このとき次が成り立つ。(1) τ_Y は位相であり Iso(Y) = (D × ℕ) ∪ ((Iso(X) ∖ D) × {∞})。(2) 任意の x ∈ cl_X(D) に対し (x, ∞) ∈ δ(Iso(Y))（[L-0376]）。(3) cl_X(D) = X ならば Iso(Y) = D × ℕ、cl_Y(Iso(Y)) = Y、かつ δ(Iso(Y)) = Y（とくに X ≠ ∅ なら Iso(Y) ⊊ Y で弱形 𝒲 の条件 δ(Iso(Y)) = Iso(Y) は不成立）。(4) X が可算ネットワークを持つ Type 0 の M_3 空間で D ⊆ X が [L-0442](1) により与えられる高々可算集合ならば、Proj.IsM1(Y) かつ [L-0281](1) より K_H(Y) = ∅（強形 𝒮 の条件 A_H(Y) ⊊ Y は不成立）。"
assert old_stmt in body
body = body.replace(old_stmt, v["issues"][0]["suggested_fix"], 1)

# Clean verbatim proof replacements from I4..I8
def strip_q(s):
    if s.startswith("「") and s.endswith("」"):
        return s[1:-1]
    return s

p1_old = "1. ((1)) W_Y(U_1, m_1) ∩ W_Y(U_2, m_2) = W_Y(U_1 ∩ U_2, max(m_1, m_2)) 等より τ_Y は位相（[L-0442](1) の基本開集合 W(U, m) に対し W(U, m) ∩ Y = W_Y(U, m) であり D × ℕ の点は孤立ゆえ、τ_Y は [L-0442](1) の部分空間位相と一致する）。D × ℕ ⊆ Iso(Y)。(x, ∞) について：x ∈ D なら W_Y(U, m) ∋ (x, m) ゆえ非孤立；x ∈ Iso(X) ∖ D なら W_Y({x}, 0) = {(x, ∞)} ∈ τ_Y ゆえ孤立；x ∉ D ∪ Iso(X) なら U ∖ {x} ≠ ∅ より W_Y(U, m) ∋ (y, ∞)（y ≠ x）ゆえ非孤立。"
assert p1_old in body
p1_new = (
    "1. ((1)) ∅ ∈ τ_Y は空に真、Y ∈ τ_Y は W_Y(X, 0) = Y、任意和の閉性は定義から直ちに従い、O_1, O_2 ∈ τ_Y と (x, ∞) ∈ O_1 ∩ O_2 には W_Y(U_1, m_1) ∩ W_Y(U_2, m_2) = W_Y(U_1 ∩ U_2, max(m_1, m_2)) ⊆ O_1 ∩ O_2（∞ ∉ ℕ を使用）をとればよい。また W_Y(U, m) ∈ τ_Y であり、X × (ℕ ∪ {∞}) 上の X × ℕ を孤立点・W(U, m) を (x, ∞) の基本近傍とする位相（[L-0442](1) で用いられる構成）について W(U, m) ∩ Y = W_Y(U, m) かつ部分空間位相の逆包含は O' ∈ τ_Y に対し (x, ∞) ∈ O' ごとに W_Y(U_x, m_x) ⊆ O' を選べば O := (⋃ W(U_x, m_x)) ∪ (O' ∩ (D × ℕ)) が外空間で開かつ O ∩ Y = O' である。 "
    "(d, k) ∈ D × ℕ は ∞ ∉ ℕ より {(d, k)} ∈ τ_Y（空に真）。x ∈ D なら任意の x ∈ U ∈ τ_X, m ∈ ℕ で (x, m) ∈ W_Y(U, m) ∖ {(x, ∞)}（∞ ∉ ℕ）ゆえ非孤立。x ∈ Iso(X) ∖ D なら {x} ∈ τ_X かつ 0 ∈ ℕ で W_Y({x}, 0) = {(x, ∞)} ∈ τ_Y ゆえ孤立。x ∉ D ∪ Iso(X) なら任意の x ∈ U ∈ τ_X, m ∈ ℕ で U ∖ {x} ≠ ∅ より y ∈ U ∖ {x} をとれば (y, ∞) ∈ W_Y(U, m) ∖ {(x, ∞)} ゆえ非孤立。"
)
body = body.replace(p1_old, p1_new, 1)

p2_old = "2. ((2)) [L-0007] の閉層化写像 G を X にとり x ∈ cl_X(D) を固定（[L-0002] より {x} は閉）。G_k := G({x}, k) ∈ τ_X、E_x := ⋃_{k ∈ ℕ} ((D ∩ G_k) × {k}) ⊆ D × ℕ ⊆ Iso(Y) とおく。任意の W_Y(U, m) ∋ (x, ∞) で x ∈ U ∩ G_m ∈ τ_X（[L-0007](1)）より d ∈ D ∩ U ∩ G_m があり (d, m) ∈ W_Y(U, m) ∩ E_x ゆえ (x, ∞) ∈ cl_Y(E_x)。一方 p ∈ Y ∖ (E_x ∪ {(x, ∞)}) が (d, k) なら {(d, k)} ∩ E_x = ∅、p = (y, ∞)（y ≠ x）なら [L-0007](3) より y ∉ cl_X(G_m) なる m があり W_Y(X ∖ cl_X(G_m), m) は [L-0007](1) の単調減少性（k ≥ m ⇒ G_k ⊆ G_m）より E_x と交わらない。よって (x, ∞) ∈ cl_Y(E_x) ⊆ E_x ∪ {(x, ∞)} すなわち (x, ∞) ∈ δ(Iso(Y))。"
assert p2_old in body
p2_new = "2. ((2)) [L-0007] の閉層化写像 G を X にとり x ∈ cl_X(D) を固定（[L-0002] より {x} は閉）。G_k := G({x}, k) ∈ τ_X、E_x := ⋃_{k ∈ ℕ} ((D ∩ G_k) × {k}) ⊆ D × ℕ ⊆ Iso(Y) とおく。定義より (x, ∞) の任意の開近傍 O に対し x ∈ U ∈ τ_X, m ∈ ℕ で W_Y(U, m) ⊆ O となるものがあり、x ∈ U ∩ G_m ∈ τ_X（[L-0007](1)）より d ∈ D ∩ U ∩ G_m があり (d, m) ∈ W_Y(U, m) ∩ E_x ⊆ O ∩ E_x ゆえ (x, ∞) ∈ cl_Y(E_x)。一方 p ∈ Y ∖ (E_x ∪ {(x, ∞)}) が (d, k) なら開単元 {(d, k)} が E_x と交わらず、p = (y, ∞)（y ≠ x）なら [L-0007](3) より y ∉ cl_X(G_m) なる m があり、[L-0007](1) の帰納法より k ≥ m ⇒ G_k ⊆ G_m であり、V := X ∖ cl_X(G_m) ∈ τ_X とおくと (y, ∞) ∈ W_Y(V, m) ∈ τ_Y かつ W_Y(V, m) ∩ E_x = ∅（E_x ⊆ D × ℕ と ∞ ∉ ℕ より元は (d, k) の形に限られ、k ≥ m と d ∈ V ∩ G_k ⊆ V ∩ G_m ⊆ V ∩ cl_X(G_m) = ∅ で矛盾）。よって (x, ∞) ∈ cl_Y(E_x) ⊆ E_x ∪ {(x, ∞)} すなわち (x, ∞) ∈ δ(Iso(Y))。"
body = body.replace(p2_old, p2_new, 1)

p3_old = "3. ((3)) cl_X(D) = X なら Iso(X) ∖ D = ∅ より Iso(Y) = D × ℕ、(2) より δ(Iso(Y)) = Y かつ cl_Y(Iso(Y)) = Y。X ≠ ∅ なら Iso(Y) ⊊ Y。"
assert p3_old in body
body = body.replace(p3_old, "3. ((3)) " + strip_q(v["issues"][6]["suggested_fix"].rstrip("。").replace("」に差し替える", "")) + "。", 1)

p4_old = "4. ((4)) [L-0442](1) の主張文のみより Proj.IsM1(Y)、[L-0006] より Proj.IsM3(Y)、[L-0281](1) より K_H(Y) = ∅。"
assert p4_old in body
body = body.replace(p4_old, "4. ((4)) (1) の位相一致（および ∞ ∉ ℕ の同一視）のもとで [L-0442](1) より Proj.IsM1(Y)、[L-0006] より Proj.IsM3(Y)、[L-0281](1) より K_H(Y) = ∅、したがって [L-0188] の定義 K_H(Y) = Y ∖ A_H(Y) より A_H(Y) = Y であり A_H(Y) ⊊ Y は不成立。", 1)

body = body.replace("# 候補 C-R44-18（出典: R44-P4/D-L4）", "# 候補 C-R44-18r（C-R44-18 最小修復版：1629 の suggested_fix 全文を反映；出典: R44-P4/D-L4）", 1)

out = body + marker + ref
pathlib.Path("record/scratch/R44/cands/C-R44-18r.md").write_text(out, encoding="utf-8")
print("WROTE C-R44-18r.md:", len(out), "chars")
