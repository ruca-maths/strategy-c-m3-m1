import json, pathlib

v = json.loads(pathlib.Path("rounds/R44/verdicts/C-R44-17.json").read_text(encoding="utf-8"))
orig = pathlib.Path("record/scratch/R44/cands/C-R44-17.md").read_text(encoding="utf-8")

marker = "\n---\n\n## 参照される主張の全文（検証用）"
assert marker in orig
body, ref = orig.split(marker, 1)

def strip_q(s):
    if "：「" in s:
        s = s.split("：「", 1)[1]
    if s.endswith("」"):
        s = s[:-1]
    return s

# Replace 主張
old_stmt = "ℝ（標準 Euclid 距離）において ℚ ⊆ ℝ、𝒩_ℚ := {N ⊆ ℚ : int_ℝ(cl_ℝ(N)) = ∅} とおき、C-R44-16 の空間 Y_0 := Y(ℝ, ℚ, 𝒩_ℚ) ∈ Type 0 を定める。このとき Y_0 は次を満たす。(1) Proj.IsM3(Y_0)、Iso(Y_0) = ℚ × {1}（可算無限）が Y_0 で稠密、かつ Iso(Y_0) ⊊ Y_0（非可算・可分・非離散）。(2) δ(Iso(Y_0)) = Iso(Y_0)（弱形 𝒲 の実例）。(3) Y_0 は WAP・逐次・Fréchet–Urysohn・k-空間・第一可算のいずれでもない。(4) Proj.IsM1(Y_0) かつ K_H(Y_0) = ∅（強形 𝒮 の実例ではない）。"
new_stmt = "ℝ（標準 Euclid 距離）において ℚ ⊆ ℝ、𝒩_ℚ := {N ⊆ ℚ : int_ℝ(cl_ℝ(N)) = ∅} とおき、C-R44-16 の空間 Y_0 := Y(ℝ, ℚ, 𝒩_ℚ) ∈ Type 0 を定める。このとき Y_0 は次を満たす。(1) Proj.IsM3(Y_0)、Iso(Y_0) = ℚ × {1}（可算無限）が Y_0 で稠密、かつ Iso(Y_0) ⊊ Y_0（非可算・可分・非離散）。(2) δ(Iso(Y_0)) = Iso(Y_0)。(3) Y_0 は WAP・逐次・Fréchet–Urysohn・k-空間・第一可算のいずれでもない。(4) Proj.IsM1(Y_0) かつ K_H(Y_0) = ∅（強形 𝒮 の実例ではない）。"
assert old_stmt in body
body = body.replace(old_stmt, new_stmt, 1)

# Replace 証明 1..3 verbatim from issues[1..3]['suggested_fix']
p_old = """1. [L-0100] より (ℝ, d) は Type 0 の M_3 空間、[L-0002] より T_3。有理端点開区間族 ℬ := {(a, b) : a, b ∈ ℚ, a < b} の全単射番号づけ n ↦ B_n により ℬ_n := {B_n} とおけば σ-CP 開基となり Proj.IsM1(ℝ)。
2. ℚ は ℝ で稠密な可算無限集合。全単射 n ↦ q_n : ℕ → ℚ に対し F_n := {q_n} は閉かつ空な内部（任意非空開区間 (a, b) は相異なる 2 点 (a+b)/2, (a+3b)/4 を含む）ゆえ F_n ∈ 𝒩_ℚ、かつ ℚ = ⋃_{n ∈ ℕ} F_n。
3. よって C-R44-16(1)(2) より (1)（ℝ × {0} ⊆ Y_0 より非可算、ℚ × {1} 可算無限稠密ゆえ可分）、C-R44-16(3) より (2)、(1)(2) と C-R44-15(3) より (3)、1 と C-R44-16(4) より (4)。"""
assert p_old in body
p_new = "\n".join([
    v["issues"][1]["suggested_fix"],
    v["issues"][2]["suggested_fix"],
    v["issues"][3]["suggested_fix"],
])
body = body.replace(p_old, p_new, 1)

# Clean unused L-0281 from deps (issue 4)
body = body.replace(
    "L-0002, L-0100, L-0188, L-0281, L-0376, L-0432, L-0433, C-R44-15, C-R44-16",
    "L-0002, L-0100, L-0188, L-0376, L-0432, L-0433, C-R44-15, C-R44-16",
    1,
)

body = body.replace("# 候補 C-R44-17（出典: R44-P4/D-L3）", "# 候補 C-R44-17r（C-R44-17 最小修復版：1630 の suggested_fix 全文を反映；出典: R44-P4/D-L3）", 1)

out = body + marker + ref
pathlib.Path("record/scratch/R44/cands/C-R44-17r.md").write_text(out, encoding="utf-8")
print("WROTE C-R44-17r.md:", len(out), "chars")
