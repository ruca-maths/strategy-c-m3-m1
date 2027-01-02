import pathlib

src = pathlib.Path('record/scratch/R45/cands/C-R45-11.md').read_text(encoding='utf-8')

old1 = '- (3) とくに、蝶ネクタイ空間 $B$（`[L-0015]`）および Arens 空間 $S_2$（`[L-0018]`）については、いかなる $D, \\mathcal{J}$（`[C-R45-09]` の (I1)〜(I4) を満たすもの）に対しても `¬Proj.IsM3(Y(X, D, 𝒥))` である。'
new1 = '- (3) とくに、$X = B$（蝶ネクタイ空間、`[L-0015]`）または $X = S_2$（Arens 空間、`[L-0018]`）については、いかなる $D \\subseteq X,\\ \\mathcal{J} \\subseteq \\mathcal{P}(D)$（`[C-R45-09]` の (I1)〜(I4) を満たすもの）に対しても `¬Proj.IsM3(Y(X, D, 𝒥))` である。'

old2 = '`Classical.choice`（排中律 `Classical.em` を (1) の場合分け・$K_H(Y) = \\emptyset \\implies A_H(Y) = Y$ および (2) の $A_H(Y) \\subsetneq Y \\implies K_H(Y) \\neq \\emptyset$ と対偶で使用）'
new2 = '`Classical.choice`（本証明では排中律 `Classical.em` をステップ 1 の場合分け、ステップ 2 の $\\mathcal{S} = \\emptyset$ 場合分け・$K_H(Y) = \\emptyset \\implies A_H(Y) = Y$、および (2) の $A_H(Y) \\subsetneq Y \\implies K_H(Y) \\neq \\emptyset$ で使用。ステップ 3 の背理法による `¬Proj.IsM1(X)` とステップ 4 の対偶は直観主義的にも成立）'

old3 = '蝶ネクタイ空間 $B$（`[L-0015]`）は点 $(0, 1)$（$v = 1 \\neq 0$）が基本近傍 $\\{(0, 1)\\}$ を持つため孤立点を持つ。Arens 空間 $S_2$（`[L-0018]`）は点 $p_{0, 0}$ が孤立点である。'
new3 = '蝶ネクタイ空間 $B = \\mathbb{R}^2$（`[L-0015]`）および Arens 空間 $S_2$（可算直和、`[L-0018]`）はいずれも `Type 0` に実現できる。$B$ では点 $(0, 1)$（$v = 1 \\neq 0$）が基本近傍 $\\{(0, 1)\\}$ を持つため $\\{(0, 1)\\} \\in \\tau_B$（$(0, 1) \\in O \\subseteq \\{(0, 1)\\}$ なる開集合 $O$ は $\\{(0, 1)\\}$ のみ）となり孤立点を持つ。$S_2$ では点 $p_{0, 0}$ が孤立点である（$0 \\in \\mathbb{N}$）。'

old4 = '$W(U, \\emptyset) \\cap W(B, N) = W(U \\cap B, N) = W(\\emptyset, N) = \\emptyset$'
new4 = '$\\emptyset, N \\subseteq D$ と `[C-R45-09](c)` より $W(U, \\emptyset) \\cap W(B, N) = W(U \\cap B, \\emptyset \\cup N) = W(U \\cap B, N) = W(\\emptyset, N) = \\emptyset$'

old5 = '$Y \\setminus (S \\times \\{1\\}) = W(X, S) \\in \\tau_Y$'
new5 = '$S \\subseteq F_n \\subseteq D$ と $X \\cap D = D$ より $W(X, S) = (X \\times \\{0\\}) \\cup ((D \\setminus S) \\times \\{1\\}) = Y \\setminus (S \\times \\{1\\})$ であり、$X \\in \\tau_X$ と $S \\in \\widehat{\\mathcal{J}}$ から `[C-R45-09](c)` より $Y \\setminus (S \\times \\{1\\}) = W(X, S) \\in \\tau_Y$'

for o, n in [(old1, new1), (old2, new2), (old3, new3), (old4, new4), (old5, new5)]:
    assert o in src, f'NOT FOUND: {o[:60]}'
    src = src.replace(o, n, 1)

src = src.replace('# 候補 C-R45-11', '# 候補 C-R45-11r', 1)
# Also add short clarifications in step 2
src = src.replace('`[C-R45-09](c)` より各 $\\mathcal{C}_n, \\mathcal{D}_n \\subseteq \\tau_Y$', '`[C-R45-09](c)`（および $F_n \\in \\widehat{\\mathcal{J}} \\subseteq \\mathcal{P}(D)$ より $d \\in D$）より各 $\\mathcal{C}_n, \\mathcal{D}_n \\subseteq \\tau_Y$', 1)
src = src.replace('$\\mathcal{S} = \\emptyset$ のときは $\\operatorname{cl}_Y(\\emptyset) = \\emptyset = \\bigcup_{A \\in \\emptyset} \\operatorname{cl}_Y(A)$。', '$\\mathcal{S} = \\emptyset$ のときは $\\bigcup\\emptyset = \\emptyset$ ゆえ $\\operatorname{cl}_Y(\\emptyset) = \\emptyset = \\bigcup_{A \\in \\emptyset} \\operatorname{cl}_Y(A)$。', 1)

pathlib.Path('record/scratch/R45/cands/C-R45-11r.md').write_text(src, encoding='utf-8', newline='\n')
print('WROTE C-R45-11r.md', len(src.encode('utf-8')), 'bytes')
