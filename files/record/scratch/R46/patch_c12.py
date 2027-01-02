import pathlib

src = pathlib.Path('record/scratch/R46/cands/C-R46-12.md').read_text(encoding='utf-8')

old1 = '[C-R46-09]〜[C-R46-11] がそのまま適用できる'
new1 = '[C-R46-09] と [C-R46-11] がそのまま適用できる'
assert old1 in src
src = src.replace(old1, new1, 1)

old1b = '（したがって τ_pt は Z 上の位相をなし、[C-R46-09] と [C-R46-11] がそのまま適用できる）'
new1b = '（したがって [C-R46-09](c) より τ_pt は Z 上の位相をなし、[C-R46-09] と [C-R46-11] がそのまま適用できる）'
assert old1b in src
src = src.replace(old1b, new1b, 1)

old2 = '[C-R46-09] 証明ステップ 5 と全く同じ確認で W_Φ(U\', N) ⊆ W_Φ(U, E) ⊆ O。'
new2 = "実際、0 ≠ 1 より、(z, 0) ∈ W_Φ(U', N) なら z ∈ U' ⊆ U ゆえ (z, 0) ∈ W_Φ(U, E)、(i, 1) ∈ W_Φ(U', N) なら i ∈ Φ(U') ∖ (Φ(V) ∩ E) かつ Φ(U') ⊆ Φ(U) ∩ Φ(V) より i ∈ Φ(U) ∖ E ゆえ (i, 1) ∈ W_Φ(U, E) であるから、W_Φ(U', N) ⊆ W_Φ(U, E) ⊆ O。"
assert old2 in src
src = src.replace(old2, new2, 1)

old3 = 'x\' ∉ U_0 なら cl_X(U_1) ⊆ U_0 より x\' ∈ V\' := X ∖ cl_X(U_1) ∈ τ_X かつ V\' ∩ U_1 = ∅'
new3 = "x' ∉ U_0（x' ∈ U_0 ∨ x' ∉ U_0 の場合分けは Classical.em による）なら cl_X(U_1) ⊆ U_0 より x' ∈ V' := X ∖ cl_X(U_1) ∈ τ_X（cl_X(U_1) は閉かつ U_1 ⊆ cl_X(U_1)）かつ V' ∩ U_1 = ∅"
assert old3 in src
src = src.replace(old3, new3, 1)

old3b = 'よって W_Φ(U_1, E) ⊆ O となり O ∈ τ_Φ(X, I, Φ, 𝒥_glob)。'
new3b = 'よって W_Φ(U_1, E) ⊆ O となり O ∈ τ_Φ(X, I, Φ, 𝒥_glob)。以上により τ_pt = τ_Φ(X, I, Φ, 𝒥_glob) であり、(a) と [C-R46-09](c) から τ_pt は Z 上の位相をなす。'
assert old3b in src
src = src.replace(old3b, new3b, 1)

old4 = '- Classical.choice（ステップ 1〜2 での U, V, U_0, U_1 の抽出および排中律 Classical.em）。'
new4 = '- Classical.em（ステップ 2 での x\' ∈ U_0 ∨ x\' ∉ U_0 の場合分け；Lean では Classical.choice から導出される。ステップ 1〜2 の U, V, U_0, U_1 の取得は ∃ 除去のみで選択公理は不要）。'
assert old4 in src
src = src.replace(old4, new4, 1)

old5 = '3. （(c)）：(a)(b) と [C-R46-11](4) から直ちに従う（[L-0006]・[L-0188]・[L-0281](1) 経由）。'
new5 = '3. （(c)）：(a) により 𝒥_glob が (I1)〜(I4)・(P1)・(P2) を満たし、(b) により Z_pt = Z_Φ(X, I, Φ, 𝒥_glob) であるから、仮定 Proj.IsM3(Z_pt) ∧ Proj.IsM1(X) の下で [C-R46-11](4)（Proj.IsM1(X) ⇒ Proj.IsM3(X) ∧ K_H(X) = ∅ は [L-0006] と [L-0281](1)、A_H, K_H の定義は [L-0188]）より Proj.IsM1(Z_pt) ∧ K_H(Z_pt) = ∅ ∧ A_H(Z_pt) = Z が従う。'
assert old5 in src
src = src.replace(old5, new5, 1)

src = src.replace('# 候補 C-R46-12（出典: R46-P3/D-L4）', '# 候補 C-R46-12r（C-R46-12 最小修復版；出典: R46-P3/D-L4）', 1)

pathlib.Path('record/scratch/R46/cands/C-R46-12r.md').write_text(src, encoding='utf-8', newline='\n')
print('PATCHED C-R46-12r.md OK')
