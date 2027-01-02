## L-0575 [非形式検証済み/未着手] deps=['L-0005', 'L-0015', 'L-0047', 'L-0188', 'L-0281', 'L-0290', 'L-0317', 'L-0370', 'L-0444', 'L-0572', 'L-0573', 'L-0574'] 証明: ledger/proofs/L-0575.md
仮定: ['E := C_k(ℙ, ℝ)、B は [L-0015] の蝶ネクタイ空間、W := E × B、ℝ は標準 Euclid 位相。', '[標準: 直積空間の閉包公式]（任意の位相空間 X_1, X_2 と部分集合 P ⊆ X_1, Q ⊆ X_2 について cl_{X_1 × X_2}(P × Q) = cl_{X_1}(P) × cl_{X_2}(Q)；(3) で使用）。']
$\mathbb{N} := \{0, 1, 2, \dots\}$、$\mathbb{P} := \mathbb{N}^{\mathbb{N}}$、$E := C_k(\mathbb{P}, \mathbb{R})$（コンパクト開位相）、$B$ を蝶ネクタイ空間（`[L-0572]`；$B_0 = \mathbb{R} \times \{0\}$、$B_+ = \{(u, v) \in \mathbb{R}^2 : v \neq 0\}$）、$W := E \times B$ とし、$\mathbb{R}$ は標準 Euclid 位相を持つものとする。`Proj.IsM1`・`Proj.IsM3` は `SPEC.md` §2.4・§2.6、$A_H, K_H, C_{\mathrm{CP}}$ は `[L-0188]` の定義、$\mathrm{Iso}(Y) := \{y \in Y : \{y\} \in \tau_Y\}$、性質 `(P)` は `[L-0370]` の定義に従う。次の命題を考える：
- (A) $\forall Y \subseteq W,\ \mathrm{Proj.IsM1}(Y)$（`[L-0572]`(b) と `[L-0281]`(1) より各 $Y$ について $C_{\mathrm{CP}}(Y) = Y$ および $K_H(Y) = \emptyset$ と同値）。
- (B) $\forall Y \subseteq W$（$Y$ は $W$ の閉部分空間）, $\mathrm{Proj.IsM1}(Y)$。
- (C) $\forall S \subseteq E,\ \mathrm{Proj.IsM1}(S)$。
- ($\mathrm{C}_1$) $\forall S \subseteq E \times \mathbb{R},\ \mathrm{Proj.IsM1}(S)$。
- (D) $\forall F \subseteq E$（$F$ は $E$ の閉部分空間）, $\mathrm{Proj.IsM1}(F)$。
- (E) $\forall C \subseteq E$（$C$ は $E$ の空でない閉部分空間）, $A_H(C) \neq \emptyset$。
- (F) $\forall Y \subseteq W,\ (\operatorname{cl}_Y(\mathrm{Iso}(Y)) = Y \implies \mathrm{Proj.IsM1}(Y) \land K_H(Y) = \emptyset)$。
- (G) $\forall Y \subseteq W,\ Y$ は性質 `(P)`（`[L-0370]` の定義）を持つ。
- (H) $\forall S \subseteq E,\ (\operatorname{cl}_S(\mathrm{Iso}(S)) = S \implies \mathrm{Proj.IsM1}(S) \land K_H(S) = \emptyset)$。
- ($\mathrm{H}_1$) $\forall S \subseteq E \times \mathbb{R},\ (\operatorname{cl}_S(\mathrm{Iso}(S)) = S \implies \mathrm{Proj.IsM1}(S) \land K_H(S) = \emptyset)$。
- (I) $\forall S \subseteq E,\ S$ は性質 `(P)` を持つ。
- ($\mathrm{RC}_W$) $\forall V \in \tau_W,\ \mathrm{Proj.IsM1}(\operatorname{cl}_W(V))$。
- ($\mathrm{RC}_E$) $\forall U \in \tau_E,\ \mathrm{Proj.IsM1}(\operatorname{cl}_E(U))$。
このとき ZFC 無条件で次がすべて成り立つ：
1. (A) $\iff$ (B) $\iff$ (C) $\iff$ ($\mathrm{C}_1$) $\iff$ (D) $\iff$ (E)。
2. (F) $\iff$ (G)、(H) $\iff$ ($\mathrm{H}_1$) $\iff$ (I)、(A) $\implies$ (F) $\implies$ (H)。
3. (A) $\implies$ ($\mathrm{RC}_W$) $\implies$ ($\mathrm{RC}_E$)。
（各命題の真偽そのものは主張しない。）

## L-0570 [非形式検証済み/未着手] deps=['L-0002', 'L-0005', 'L-0188', 'L-0272', 'L-0281', 'L-0357', 'L-0370', 'L-0397', 'L-0432', 'L-0433', 'L-0435', 'L-0438', 'L-0439', 'L-0558', 'L-0559'] 証明: ledger/proofs/L-0570.md
仮定: ['すべての位相空間は Type 0 とする。', '(1) では (F, τ_F) は空でない Proj.IsM3(F) 空間。', '(2) では (Y, τ_Y) は Proj.IsM3(Y) 空間、p ∈ K_H(Y)、U ∈ τ_Y（p ∈ U）。', 'Classical.choice（(1c) の (e5) での点列選択および引用補題内部）。', '[標準: 距離空間の開球族は可算開近傍基]（(1c) の (e6) で使用）。']
位相空間はすべて Type 0 とし、$\mathbb{N} := \{0, 1, 2, \dots\}$、部分空間位相は $\tau_S := \{O \cap S : O \in \tau_Y\}$、$\operatorname{Iso}(Z) := \{z \in Z : \{z\} \in \tau_Z\}$ とする。$A_H, K_H, C_{\mathrm{CP}}$ は `[L-0188]` の定義、`Proj.IsM3`・`Proj.IsM1` は `SPEC.md` §2.6・§2.4、性質 (P) は `[L-0370]` の定義、クラス $\mathcal{E}$ は `[L-0559]` の定義（(e1), (e2), (e3), (e4), (e5), (e6), (e7)）に従う。
1. **(非孤立部分空間 $F$ に対する混在可算閉和除外)**：$(F, \tau_F)$ を空でない Type 0 の $M_3$ 空間（とくに、孤立点全体が稠密な Type 0 の $M_3$ 空間 $(Z, \tau_Z)$ において $F := Z \setminus \operatorname{Iso}(Z) \neq \emptyset$ とおいたもの）とする。次のいずれかが成り立つならば、`Proj.IsM1(F)` および $K_H(F) = \emptyset$（すなわち $A_H(F) = F \neq \emptyset$）が成り立つ（したがって $A_H(F) = \emptyset$ とは矛盾する）：
- (1a) $F$ が、$F$ で局所有限な閉集合族 $\mathcal{F}$（とくに $F = F_0 \cup F_1$ の有限和）で被覆され、各 $M \in \mathcal{F}$ が部分空間として `Proj.IsM1(M)` を満たす（`[L-0397]`・`[L-0435]` 非依存）。
- (1b) $F = \bigcup_{k \in \mathbb{N}} F_k$ であって、各 $F_k$ が $F$ の閉集合（$F_k = \emptyset$ を許す）かつ部分空間として `Proj.IsM1(F_k)` を満たす（`[L-0397]` 非依存）。
- (1c) $F = \bigcup_{k \in \mathbb{N}} F_k$ であって、各 $F_k$ が $F$ の閉集合（$F_k = \emptyset$ を許す）かつ部分空間として (i) `Proj.IsM1(F_k)`、(ii) 性質 (P)、(iii) クラス $\mathcal{E}$ のいずれか（$k$ ごとに異なってよい）を満たす。
2. **($K_{\mathrm{cl}} \cap U$ に対する無遺伝仮定の拡張除外)**：$(Y, \tau_Y)$ を Type 0 の $M_3$ 空間、$p \in K_H(Y)$、$U \in \tau_Y$（$p \in U$）とし、$S_{\mathrm{cl}} := \operatorname{cl}_Y(K_H(Y)) \cap U$ に部分空間位相を入れる。このとき $S_{\mathrm{cl}} \neq \emptyset$、$\mathrm{Proj.IsM3}(S_{\mathrm{cl}})$、かつ $\neg\mathrm{Proj.IsM1}(S_{\mathrm{cl}})$ である。したがって $S_{\mathrm{cl}}$ は、(1a) の局所有限閉 $M_1$ 被覆、(1b) の可算閉 $M_1$ 和、(1c) の可算閉 $\mathrm{M_1} \cup \mathrm{(P)} \cup \mathcal{E}$ 和のいずれでも表せない（`M_1` や `(P)` の閉部分空間への遺伝性は一切用いない）。

## L-0571 [非形式検証済み/未着手] deps=['L-0002', 'L-0005', 'L-0013', 'L-0188', 'L-0232', 'L-0265', 'L-0557', 'L-0558', 'L-0559'] 証明: ledger/proofs/L-0571.md
仮定: ['すべての位相空間は Type 0 とする。', '(2) では (L, τ_L) は空でない Proj.IsM3(L) 空間で A_H(L) = ∅。', '(3) では (Y, τ_Y) は Proj.IsM3(Y) 空間、U ∈ τ_Y；ケース (i) では E ⊆ A_H(Y)、H := cl_Y(E) ∖ E、H ⊆ K_H(Y)、S := H ∩ U ≠ ∅；ケース (ii) では S := K_H(Y) ∩ U ≠ ∅。', 'Classical.choice（(1b) の正則性・再帰選択）。', '[標準: 距離空間の開球族は可算開近傍基]（(2a) で使用）。']
位相空間はすべて Type 0 とし、$\mathbb{N} := \{0, 1, 2, \dots\}$、部分空間位相は $\tau_S := \{O \cap S : O \in \tau_Y\}$ とする。Čech 完備・局所コンパクトは `[L-0558]` の定義、Baire 空間は `[L-0232]` の定義、$A_H, K_H$ は `[L-0188]` の定義に従う。位相空間 $(Z, \tau_Z)$ が **完備距離化可能**であるとは、$\tau_Z$ を誘導する距離関数 $d : Z \times Z \to [0, \infty)$（標準の距離公理：非負性・非退化性・対称性・三角不等式を満たす）が存在して、$(Z, d)$ の任意の Cauchy 列が $Z$ のある点に収束することをいう（$Z = \emptyset$ は空に完備距離化可能）。このとき次が成り立つ：
1. **(Baire 性の開遺伝と 3 クラスの Baire 性)**：
- (1a) Baire 空間の任意の開部分空間は Baire 空間である。
- (1b) 任意の Čech 完備空間、任意の局所コンパクト Hausdorff 空間、および任意の完備距離化可能空間は Baire 空間である。さらに完備距離化可能性は任意の閉部分空間に遺伝する。
2. **($A_H(L) = \emptyset$ な空でない $M_3$ 空間での除外)**：$(L, \tau_L)$ を空でない Type 0 の $M_3$ 空間とし、$A_H(L) = \emptyset$ とする。このとき：
- (2a) $L$ の任意の距離化可能部分空間 $M \subseteq L$ について $\operatorname{int}_L(M) = \emptyset$ である。
- (2b) $L = \bigcup_{n \in \mathbb{N}} M_n$ であって、各 $M_n \subseteq L$ が部分空間として距離化可能かつ $L$ の $F_\sigma$ 集合（とくに各 $M_n$ が $L$ で局所閉、すなわちある $U_n \in \tau_L$ と $L$-閉集合 $K_n$ で $M_n = U_n \cap K_n$ となるもの）であるという表示は存在しない。
- (2c) $L$ の任意の Baire 部分空間 $M \subseteq L$（とくに任意の Čech 完備・局所コンパクト Hausdorff・完備距離化可能部分空間）について $\operatorname{int}_L(\operatorname{cl}_L(M)) = \emptyset$（疎）である。したがって $L$ は、$L$ で局所有限な（とくに有限個の）Baire 部分空間の族 $\{M_\alpha\}_{\alpha \in \Gamma}$（各 $M_\alpha$ の $L$-閉性は仮定しない）では被覆できない。
3. **($H \cap U$ および $K_H(Y) \cap U$ への系)**：$(Y, \tau_Y)$ を Type 0 の $M_3$ 空間、$U \in \tau_Y$ とし、$S$ は (i) $E \subseteq A_H(Y)$、$H := \operatorname{cl}_Y(E) \setminus E$ とおいて $H \subseteq K_H(Y)$ を仮定し、$S := H \cap U \neq \emptyset$、または (ii) $S := K_H(Y) \cap U \neq \emptyset$ のいずれかとする。このとき：
- (3a) $S = \bigcup_{n \in \mathbb{N}} M_n$ であって各 $M_n \subseteq S$ が距離化可能かつ $S$ の $F_\sigma$ 集合（とくに $S$ で局所閉）であるという表示は存在しない。
- (3b) $S$ は、$S$ で局所有限な（とくに有限個の）部分空間族 $\{M_\alpha\}_{\alpha \in \Gamma}$（各 $M_\alpha$ の $S$-閉性は仮定しない）であって各 $M_\alpha$ が Čech 完備・局所コンパクト Hausdorff・完備距離化可能のいずれか（$\alpha$ ごとに異なってよい）を満たすものでは被覆できない。

## L-0559 [非形式検証済み/未着手] deps=['L-0002', 'L-0005', 'L-0184', 'L-0188', 'L-0232', 'L-0236', 'L-0265', 'L-0266', 'L-0281', 'L-0432', 'L-0433', 'L-0436', 'L-0558'] 証明: ledger/proofs/L-0559.md
仮定: ['クラス $\\mathcal{E}$ は主張文 (e1)〜(e7) の定義の通り（WAP は `[L-0432]`、逐次・Fréchet–Urysohn・$k$-空間は `[L-0433]`、可算コンパクト・擬コンパクトは `[L-0558]`）。', '(2) では $(C, \\tau_C)$ は Type 0 の $M_3$ 空間で $K_H(C) \\neq \\emptyset$。', '(3) では $(L, \\tau_L)$ は空でない Type 0 の $M_3$ 空間で $A_H(L) = \\emptyset$。', '`Classical.choice` および `[標準: 距離空間の開球族は可算開近傍基]`。なお `(3c)` の `[L-0265]`(2) は台帳上で推移的に Nagata–Smirnov の距離化定理および A. H. Stone の定理に依存する（前提つき合格）。また `(2a)` の `[L-0436]`(2) は台帳上で `[L-0397]`（形式検証済み）および `[L-0435]` に依存する。']
位相空間 $(Z, \tau_Z)$ がクラス **$\mathcal{E}$** に属するとは、次の (e1)〜(e7) のうち少なくとも 1 つを満たすことをいう：
- (e1) WAP（`[L-0432]` の定義）；
- (e2) 逐次空間（`[L-0433]`(a) の定義）；
- (e3) Fréchet–Urysohn 空間（`[L-0433]`(b) の定義）；
- (e4) $k$-空間（`[L-0433]`(c) の定義；`[L-0558]`(1)(2) よりコンパクト Hausdorff・局所コンパクト Hausdorff・Čech 完備空間をすべて含む）；
- (e5) 第一可算；
- (e6) 距離化可能；
- (e7) 可算コンパクト、または擬コンパクト（定義は `[L-0558]` の通り）。
また $K_H(Z), A_H(Z), C_{\mathrm{CP}}(Z)$ は `[L-0188]` の定義（`[L-0184]` と一致）、`Proj.IsM3`・`Proj.IsM1` は `SPEC.md` §2.6・§2.4 とする。このとき次が成り立つ：
1. （閉部分空間への遺伝）(e1), (e2), (e3), (e4), (e5), (e6), および (e7) の可算コンパクト性は任意の位相空間の閉部分空間に遺伝する。さらに周囲空間 $(Z, \tau_Z)$ が Type 0 の $M_3$ 空間であれば、(e7) の擬コンパクト性も閉部分空間に遺伝する（すなわち $Z$ が $M_3$ 空間かつクラス $\mathcal{E}$ ならば、$Z$ の任意の閉部分空間もクラス $\mathcal{E}$ である）。
2. （$K_H(C) \neq \emptyset$ な $M_3$ 空間からの除外）$(C, \tau_C)$ を Type 0 の $M_3$ 空間とし、$K_H(C) \neq \emptyset$（とくに $C \neq \emptyset$）とする。このとき：
- (2a) $C = \bigcup_{n \in \mathbb{N}} M_n$ であって各 $M_n$ が $C$ の閉集合かつクラス $\mathcal{E}$ に属する（$M_n = \emptyset$ を許し、(e1)〜(e7) のどれを満たすかは $n$ ごとに異なってよい）という表示は存在しない。
- (2b) $C$ は $\sigma$-コンパクト、$\sigma$-可算コンパクト、$\sigma$-擬コンパクトのいずれでもない（各片が $C$ で閉であることも仮定しない）。
- (2c) $C$ は $\sigma$-離散（`[L-0266]` の定義：高々可算個の離散部分空間の和；とくに有限集合・高々可算集合・離散空間）ではない。
3. （$A_H(L) = \emptyset$ な空でない $M_3$ 空間からの強除外）$(L, \tau_L)$ を空でない Type 0 の $M_3$ 空間とし、$A_H(L) = \emptyset$（すなわち $K_H(L) = L$）とする。このとき (2a), (2b), (2c) が $C := L$ で成立することに加えて：
- (3a) いかなる点 $x \in L$ においても $L$ は第一可算でない（とくに $L$ は第一可算・距離化可能・局所距離化可能のいずれでもない）。
- (3b) いかなる点 $x \in L$ も、クラス $\mathcal{E}$ に属する $L$ での近傍（閉近傍である必要はない）を持たない（とくに $L$ はいかなる点でも局所コンパクト・局所 Čech 完備・局所 $k$-空間・局所逐次・局所 Fréchet–Urysohn・局所 WAP でない）。
- (3c) $L$ のいかなる空でない開部分空間 $W \subseteq L$ も $F_\sigma$-距離化可能（`[L-0265]` の定義：相対閉な距離化可能部分空間の可算和）ではない（とくに $L$ 自身も $F_\sigma$-距離化可能でない）。
- (3d) $L$ は $L$ において第一類（痩）空間であり、$L$ のいかなる空でない開部分空間 $W \subseteq L$ も、$W$ で稠密かつ Baire な部分空間 $M \subseteq W$ を含まない（第一類・Baire の定義は `[L-0232]`・`[L-0236]` に従う）。

## L-0540 [非形式検証済み/未着手] deps=['L-0039', 'L-0040', 'L-0049', 'L-0520', 'L-0537'] 証明: ledger/proofs/L-0540.md
仮定: ['$\\mathcal{K} \\subseteq \\mathcal{K}(\\mathbb{P})$ は `[L-0040]` の (a)(b)(c) および条件 $(\\dagger)$ を満たすコンパクトイデアル。', '(1) では $P \\subseteq \\mathbb{P} \\setminus Q_0$ は空でない完全コンパクト集合。', '同ラウンド前提 `[L-0537]`、`Classical.choice`、および `[標準: Baire の範疇定理]`。']
$\mathbb{N} := \{0, 1, 2, \dots\}$、$\mathbb{P} := \mathbb{N}^{\mathbb{N}}$、$Q_0 := \{s^\frown 0^\omega : s \in \mathbb{N}^{<\mathbb{N}}\}$、Cantor–Bendixson 導集合列 $A^{(0)} := A$、$A^{(m+1)} := \{x \in A^{(m)} : x \in \operatorname{cl}_{\mathbb{P}}(A^{(m)} \setminus \{x\})\}$ を `[L-0520]` の定義によるものとする。`[L-0040]` の (a)(b)(c) を満たすコンパクトイデアル $\mathcal{K} \subseteq \mathcal{K}(\mathbb{P})$ が条件
$$(\dagger)\quad \forall L \in \mathcal{K}(\mathbb{P}),\ \bigl(L^{(2)} = \emptyset \implies L \in \mathcal{K}\bigr)$$
を満たすとし、$X := C_{\mathcal{K}}(\mathbb{P}, \mathbb{R})$（基本開近傍 $B(f; K, \varepsilon) := \{g \in C(\mathbb{P}, \mathbb{R}) : \forall x \in K,\ |g(x) - f(x)| < \varepsilon\}$）とおく。さらに $C_{k, j} := [0^k \frown (j+1)]$（$k, j \in \mathbb{N}$）、$P_{\mathrm{fan}} := \{\mathbf{0}\} \cup \{\mathbf{1}_{C_{k, j}} : k, j \in \mathbb{N}\} \subseteq C(\mathbb{P}, \mathbb{R})$（部分空間位相 $\tau_{\mathrm{fan}}$ を $X$ から誘導）とおく。このとき次が成り立つ。
1. $P \subseteq \mathbb{P} \setminus Q_0$ を空でない完全コンパクト集合とし、$\mathcal{I}_{\mathrm{ctbl}}(\mathbb{P}) := \{K \in \mathcal{K}(\mathbb{P}) : K\text{ は高々可算}\}$、$\mathcal{K}_P := \{K \in \mathcal{K}(\mathbb{P}) : K \cap P\text{ は高々可算}\}$、$\mathcal{K}^{(<\omega)} := \{K \in \mathcal{K}(\mathbb{P}) : \exists n \in \mathbb{N},\ K^{(n)} = \emptyset\}$ とおく。$\mathcal{S}_{\mathrm{fn}} = \{C_k(\mathbb{P}, \mathbb{R}),\ C_{\mathcal{I}_{\mathrm{ctbl}}}(\mathbb{P}, \mathbb{R}),\ C_{\mathcal{K}_P}(\mathbb{P}, \mathbb{R}),\ C_{\mathcal{K}^{(<\omega)}}(\mathbb{P}, \mathbb{R})\}$ の全 4 空間のイデアル $\mathcal{K}$ は条件 $(\dagger)$ を満たす。
2. $P_{\mathrm{fan}}$ は $\mathbf{0}$ 以外の全点が孤立点であり、$\mathbf{0}$ において孤立点でなく非第一可算（とくに非距離化可能）であり、$D := P_{\mathrm{fan}} \setminus \{\mathbf{0}\}$ は離散かつ $P_{\mathrm{fan}}$ で稠密である。また $X$ は $P_{\mathrm{fan}}^{\mathbb{N}}$ と同相な閉部分空間 $Y$ を含み、$Y$ は空でない Baire 空間で、$Y$ のいかなる空でない開集合も距離化可能でない。
3. $X$ は $F_\sigma$-距離化可能（部分空間として距離化可能な閉集合の可算和）でない。
4. 完全不連結空間（空でない連結部分集合がすべて 1 点）の任意の族 $\{A_i\}_{i \in S}$（$S$ は空を許す任意集合）と任意の第一可算空間 $B$ に対し、$X$ は $(\prod_{i \in S} A_i) \times B$ に位相埋め込みできない。とくに各 $A_i$ が $M_0$ 空間（`[L-0537]`(3)）である場合も埋め込みできない。

## L-0444 [非形式検証済み/未着手] deps=['L-0027', 'L-0285', 'L-0324', 'L-0442', 'L-0443'] 証明: ledger/proofs/L-0444.md
仮定: []
位相空間は `Type 0` とする。$\mathbb P=\mathbb N^{\mathbb N}$、$E:=C_k(\mathbb P,\mathbb R)$（コンパクト開位相）とする。$A_H$ は [L-0188] の定義。
(1) 任意の部分空間 $X\subseteq E$ に対し、$M_1$ である部分空間 $Y\subseteq E$ と、$Y$ の閉部分空間 $X'$ で $X$ と同相かつ $Y\setminus X'$ が高々可算個の $Y$ の孤立点であるものがある。$X$ が $E$ の閉集合なら $Y$ も $E$ の閉集合にとれる。
(2) 次の 4 条件は互いに同値である。(a) $E$ の全ての部分空間は $M_1$。(b) $E$ の全ての閉部分空間は $M_1$。(c) $E$ の閉部分空間で $M_1$ であるもの $Y$ の閉部分空間は全て $M_1$。(d) $E$ の空でない全ての閉部分空間 $C$ で $A_H(C)\ne\emptyset$。
（(a)-(d) の真偽は主張しない。）

## L-0281 [非形式検証済み/形式検証済み] deps=['L-0006', 'L-0151', 'L-0178', 'L-0179', 'L-0184', 'L-0188', 'L-0192', 'L-0280'] 証明: ledger/proofs/L-0281.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\\emptyset$ を許す）である。']
$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）とし、$A_H(X)$、$K_H(X)=X\setminus A_H(X)$、$C_{\mathrm{CP}}(X)$ は `[L-0188]`、述語 $I_X(\cdot)$ は `[L-0178]`、残余核 $R_X(X)=X\setminus\bigcup\{W\in\tau:I_X(W)\}$ は `[L-0179]` の定義による。このとき次が成り立つ。
(1) この $X$ について、次の 3 条件は互いに同値である：`Proj.IsM1(X)`（`SPEC.md` §2.4）；$C_{\mathrm{CP}}(X)=X$；$K_H(X)=\emptyset$。
(2) $R_X(X)=\operatorname{cl}_X(K_H(X))$。
（(1) は、与えられた $M_3$ 空間について 3 条件の真偽が一致することを述べるだけで、全ての $M_3$ 空間でこれらが成り立つかどうかは主張しない。$M_1$ 空間は `[L-0006]` より $M_3$ 空間なので、(1) から、$M_1$ 空間の全ての点は単一 CP 開近傍基を持つ。）

## L-0269 [非形式検証済み/未着手] deps=['L-0039', 'L-0047', 'L-0151', 'L-0184', 'L-0268'] 証明: ledger/proofs/L-0269.md
仮定: ['$X=C_k(\\mathbb P,\\mathbb R)$ はコンパクト開位相を持つ。ほかの仮定はない（ZFC）。']
$\mathbb N=\{0,1,2,\dots\}$、$\mathbb P=\mathbb N^{\mathbb N}$、$X=C_k(\mathbb P,\mathbb R)$（コンパクト開位相、`[L-0047]`）とし、$A_H(X)$、$C_{\mathrm{CP}}(X)$ は `[L-0184]` の定義による。このとき次が成り立つ。
(1) 定数関数 $\mathbf 0$ は $X$ で単一 CP 開近傍基を持つ。すなわち、開集合からなる単一の閉包保存族 $\mathcal U$ で、全ての $U\in\mathcal U$ が $\mathbf 0$ を含み、$\mathbf 0$ の任意の開近傍がある $U\in\mathcal U$ を含むものが存在する。
(2) $C_{\mathrm{CP}}(X)=A_H(X)=X$ であり、`Proj.IsM1(X)` が成り立つ。

## L-0047 [非形式検証済み/未着手] deps=['L-0030', 'L-0039', 'L-0040'] 証明: ledger/proofs/L-0047.md
仮定: ['$\\mathbb{P} = \\mathbb{N}^{\\mathbb{N}}$ は離散空間 $\\mathbb{N}$ の可算直積空間であり、$C_k(\\mathbb{P}, \\mathbb{R})$ はコンパクト開位相 $\\tau_k$ を備える。']
$\mathbb{P} := \mathbb{N}^{\mathbb{N}}$（離散位相を持つ $\mathbb{N} = \{0, 1, 2, \dots\}$ の可算直積位相空間）、$\mathcal{K}(\mathbb{P})$ を $\mathbb{P}$ のコンパクト部分集合全体、$\mathcal{K}^*(\mathbb{P}) := \mathcal{K}(\mathbb{P}) \setminus \{\emptyset\}$、$\mathcal{O}^*(\mathbb{P})$ を $\mathbb{P}$ の非空な開かつ閉（clopen）部分集合全体とする。連続関数全体の集合 $C(\mathbb{P}, \mathbb{R})$ において、各 $f \in C(\mathbb{P}, \mathbb{R})$、$K \in \mathcal{K}(\mathbb{P})$、$\varepsilon > 0$ に対し $B(f; K, \varepsilon) := \{g \in C(\mathbb{P}, \mathbb{R}) : \forall x \in K,\ |g(x) - f(x)| < \varepsilon\}$ とおき、$\{B(f; K, \varepsilon) : K \in \mathcal{K}(\mathbb{P}),\ \varepsilon > 0\}$ を $f$ の基本開近傍系とする位相空間を $C_{\mathcal{K}(\mathbb{P})}(\mathbb{P}, \mathbb{R})$ と書く。また $C_k(\mathbb{P}, \mathbb{R})$ を $C(\mathbb{P}, \mathbb{R})$ にコンパクト開位相 $\tau_k$（準基 $\{W(K, U) : K \in \mathcal{K}(\mathbb{P}),\ U \subseteq \mathbb{R}\text{ 開}\}$、$W(K, U) := \{f \in C(\mathbb{P}, \mathbb{R}) : f(K) \subseteq U\}$）を入れた空間とし、$\mathbf{0} \in C(\mathbb{P}, \mathbb{R})$ を恒等的に $0$ をとる定数関数とする。また位相空間が非 $\sigma$-離散であるとは、可算個の離散部分空間の和として表せないことをいう。各 $K \in \mathcal{K}^*(\mathbb{P})$ に対し累積最大値列 $\tilde{b}_K(i) := \max_{0 \le j \le i} \max_{x \in K} x(j)$ により $\varphi(K) := \{y \in \mathbb{P} : \forall i \in \mathbb{N},\ y(i) \le \tilde{b}_K(i)\}$ とおくと、次が成り立つ：(1) $\varphi : \mathcal{K}^*(\mathbb{P}) \to \mathcal{K}^*(\mathbb{P})$ は well-defined（$K \subseteq \varphi(K) \in \mathcal{K}^*(\mathbb{P})$）であり、さらに有限木 $T_V$ から構成される非空有限集合値写像 $\Phi : \mathcal{O}^*(\mathbb{P}) \to \mathcal{K}^*(\mathbb{P})$ であって、すべての $V \in \mathcal{O}^*(\mathbb{P})$ で $\Phi(V) \subseteq V$ かつすべての $K \in \mathcal{K}^*(\mathbb{P})$ で $V \cap K \neq \emptyset \implies \varphi(K) \cap \Phi(V) \neq \emptyset$ を満たすものが存在する；(2) したがって $C_k(\mathbb{P}, \mathbb{R})$ は $C_{\mathcal{K}(\mathbb{P})}(\mathbb{P}, \mathbb{R})$ と位相が一致し、非可算・非 $\sigma$-離散・$\mathbf{0}$ において非第一可算な $T_3$ 空間であり、かつ $M_3$ 空間（`Proj.IsM3`）である。

## L-0030 [非形式検証済み/未着手] deps=[] 証明: ledger/proofs/L-0030.md
仮定: ['$\\mathbb{P} = \\mathbb{N}^{\\mathbb{N}}$ は離散空間 $\\mathbb{N}$ の可算直積位相を備え、$C_k(\\mathbb{P})$ は $C(\\mathbb{P}, \\mathbb{R})$ にコンパクト開位相 $\\tau_k$ を入れた空間である。']
$C_k(\mathbb{P})$ を連続関数 $f : \mathbb{P} \to \mathbb{R}$（$\mathbb{P} = \mathbb{N}^{\mathbb{N}}$）全体の集合 $C(\mathbb{P})$ にコンパクト開位相 $\tau_k$（準基 $\{W(K, U) : K \subseteq \mathbb{P}\text{ コンパクト},\ U \subseteq \mathbb{R}\text{ 開}\}$、ただし $W(K, U) = \{f \in C(\mathbb{P}) : f(K) \subseteq U\}$）を入れた空間とし、$B(K, \epsilon) := \{g \in C(\mathbb{P}) : \forall x \in K,\ |g(x)| < \epsilon\}$ とおく。このとき：(1) 任意の $f \in C(\mathbb{P})$ に対し $\{f + B(K, \epsilon) : K \in \mathcal{K}^*(\mathbb{P}),\ \epsilon > 0\}$（$\mathcal{K}^*(\mathbb{P})$ は $\mathbb{P}$ の非空コンパクト集合全体）は $f$ における $\tau_k$-開近傍基をなし、$C_k(\mathbb{P})$ は $T_1$ かつ正則（$T_3$）空間である；(2) 各 $s \in \mathbb{N}^{<\mathbb{N}}$ と $p, q \in \mathbb{Q}$（$p < q$）に対する $N(s, p, q) := \{f \in C(\mathbb{P}) : f([s]) \subseteq (p, q)\}$ の有限交わり全体 $\mathcal{N}$ は可算集合であり、$C_k(\mathbb{P})$ の $k$-ネットワーク（任意のコンパクト $\mathcal{F} \subseteq C_k(\mathbb{P})$ と開集合 $W \supseteq \mathcal{F}$ に対し有限個の $N_1, \dots, N_m \in \mathcal{N}$ で $\mathcal{F} \subseteq \bigcup_{j=1}^m N_j \subseteq W$）、特にネットワークをなし、また $\mathcal{F}_{\mathrm{net}} := \{\overline{N} : N \in \mathcal{N}\}$ は可算閉ネットワークをなす；(3) $C_k(\mathbb{P})$ は弧状連結であり、自明でない（$\emptyset$ と全体以外の）clopen 集合を持たない。

## X-0168 行き止まり
方法の限界：R38〜R41 にわたる $C_k(\mathbb{P}, \mathbb{R})$ の閉部分空間の方向（とくに互いに素な有限台線形制約 $L \subseteq E$ のうち、$I_3$ 無限・$\bigcup_n S_n$ 非全疎・$F_3$ がどのコンパクト集合にも含まれず、$L$-剛でない節 $s$ とコンパクト集合 $C$ で $[s] \subseteq \uparrow_R C$ となり、全片が $M_1$ になる可算 clopen 分割も持たないクラス）を、`[L-0464]` の $(\mathrm{S}_L)$・`[L-0465]` の条件 (H)・`[L-0468]` の単調分離・可算 clopen 分割のみから決着させる方針は R41 でも未決着に終わったため、ユーザー方針 6 および `rounds/R40/advisor.json` 助言 1 に従いこの方向を休止する（なお非 $M_1$ 反例の有無自体は未決着）。
反例/理由: 未決着のため反例なし。既知の十分条件 `[L-0467]`(2)(a)(b)・`[L-0482]`(2)・`[L-0483]`(2)(a)(b)・`[L-0486]`(2)(i)(ii) を全て外す具体例として、`R41-P1/D-L4`（$(\mathrm{S}_L)$ 破綻かつ $M_1$）および `R41-P1/D-L5`（非有界重み・$(\mathrm{S}_L)$ 成立かつ $M_1$）がある。

## X-0222 行き止まり
個別の例：$Z_1 = P_{\mathrm{fan}}^{\mathbb{N}}$ の列閉・非閉集合 $A := \{x \in D^{\mathbb{N}} : \forall n \in \mathbb{N},\ k(x(n+1)) > j(x(n))\}$ は $\neg\mathrm{WAP}(Z_1)$ の反例になる。
反例/理由: 非点列的証人部分集合 $F^* := \{x \in A : k(x(0)) = 0 \land \forall i \ge j(x(0)) + 1,\ j(x(i)) = 0\} \subseteq A$ が $\operatorname{cl}_{Z_1}(F^*) = F^* \cup \{\mathbf{0}^{\mathbb{N}}\}$ を満たす。

## X-0223 行き止まり
個別の例：$Z_1 = P_{\mathrm{fan}}^{\mathbb{N}}$ 上の閉集合族 $F_n := \{x \in Z_1 : x(0) = p_{0, n} \land x(1) = \mathbf{0}\}$（$n \in \mathbb{N}$）は離散族である。
反例/理由: 点列 $x^{(n)} := (p_{0, n}, \mathbf{0}, \mathbf{0}, \dots) \in F_n$ は $n \to \infty$ で $\mathbf{0}^{\mathbb{N}}$ に収束するため、$\mathbf{0}^{\mathbb{N}}$ の任意の開近傍が無限個の $F_n$ と交わる。

