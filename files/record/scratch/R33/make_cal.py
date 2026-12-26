import pathlib
p=pathlib.Path('record/scratch/R33/cands/C-R33-02.md').read_text(encoding='utf-8')
a="$i\\notin I_p$ では $N_i:=1$、$G_i:=\\emptyset$。"
b="（$i\\notin I$ の $H_i(G_i)$ は $Q_I$ を含み、$G_i\\subseteq O$）"
assert p.count(a)==1 and p.count(b)==1
p=p.replace(a,"$i\\notin I_p$ では $N_i:=1$、$G_i:=Z_i$。").replace(b,"（$i\\notin I$ の $H_i(G_i)$ は $Q_I$ を含む）").replace("# C-R33-02","# C-R33-03")
pathlib.Path('record/scratch/R33/cands/C-R33-03.md').write_text(p,encoding='utf-8')
pathlib.Path('record/calls/R33-calibration-key.md').write_text("""# R33 較正の鍵（C-R33-03、台帳に登録しない）
- 元: C-R33-02 の写し。証明の段7で i∉I_p の G_i を ∅ から Z_i に変え、後の括弧書きから「G_i⊆O」を除いた。
- 正解: I∩I_p=∅ の I≠∅ で V∩Q_I=O∩Q_I となり、ρ_I に属することが示されない（段7の V∈σ_N が崩れる。以後の段15の埋め込みが壊れる）。重大以上の指摘が期待される。
- 結果: （未記入）
""",encoding='utf-8')
