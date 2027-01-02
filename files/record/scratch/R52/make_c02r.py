import pathlib

src = pathlib.Path("record/scratch/R52/cands/C-R52-02.md").read_text(encoding="utf-8")
old = "したがって Q := O ∪ O^{-1} ∈ 𝒪_0^{sym} は Δ_E ⊆ Q ⊆ V_2 ⊆ cl_{E × E}(Q) ⊆ cl_{E × E}(V_2) ⊆ V を満たす。"
new = "したがって Q := O ∪ O^{-1} ∈ 𝒪_0^{sym} は O ⊆ V_2 かつ O^{-1} ⊆ V_2 より Δ_E ⊆ Q ⊆ V_2 を満たし、閉包の伸長性・単調性により Δ_E ⊆ Q ⊆ cl_{E × E}(Q) ⊆ cl_{E × E}(V_2) ⊆ V を満たす。"
assert old in src
dst = src.replace(old, new, 1)
dst = dst.replace("# 候補 C-R52-02（", "# 候補 C-R52-02r（最小修復版；", 1)
pathlib.Path("record/scratch/R52/cands/C-R52-02r.md").write_text(dst, encoding="utf-8", newline="\n")
print("WROTE C-R52-02r.md")
