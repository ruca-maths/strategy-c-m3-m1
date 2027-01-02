## L-0622 [非形式検証済み/未着手] deps=['L-0002', 'L-0021', 'L-0100', 'L-0530', 'L-0564'] 証明: ledger/proofs/L-0622.md
仮定: ['ℚ には ℝ の標準 Euclid 距離の制限が誘導する位相 τ_ℚ を与える。', '[L-0530] は (0)(1)(2)(3) のみを使用（いずれも Classical.choice 非依存）。', '主張 (4) の非第一可算性・非 k-空間性等で ZFC の Classical.choice および [標準: Bolzano–Weierstrass の定理] を使用する。']
ℕ := {0, 1, 2, …} とし、ℚ には ℝ の標準 Euclid 距離 d(x, y) := |x - y| の制限が誘導する位相 τ_ℚ を与える。𝒩_ℚ := {N ⊆ ℚ : int_ℚ(cl_ℚ(N)) = ∅} とし、[L-0530] の構成により台集合 X_nw := (ℚ × {0}) ∪ (ℚ × {1}) ∈ Type 0 上の位相空間 X_nw := Y(ℚ, ℚ, 𝒩_ℚ) を定める（基本近傍 W(U, N) := (U × {0}) ∪ ((U ∖ N) × {1})、ここで U ∈ τ_ℚ, N ∈ 𝒩_ℚ）。このとき次が成り立つ：
1. X_nw は可算無限である（有限・1 点・離散のいずれでもない）。
2. Proj.IsM3(X_nw) であり、さらに X_nw は M_0 空間（T_3 空間かつ各元が clopen（開かつ閉）である σ-閉包保存開基を持つ空間）、したがって Proj.IsM1(X_nw) である。
3. Iso(X_nw) = ℚ × {1} は X_nw で開かつ稠密な真部分集合であり、ℚ × {0} = X_nw ∖ (ℚ × {1}) は X_nw で閉かつ疎（int_{X_nw}(ℚ × {0}) = ∅）であり、部分空間 (ℚ × {0}, τ_{ℚ × {0}}) は (ℚ, τ_ℚ) と位相同型である。
4. X_nw は WAP（[L-0564] の定義：閉でない任意の部分集合 A に対し p ∈ cl(A) ∖ A と F ⊆ A で cl(F) = F ∪ {p} を満たすものが存在する）・逐次空間（列閉集合は閉）・Fréchet–Urysohn 空間（x ∈ cl(B) なら B の点列が x に収束）・k-空間（すべてのコンパクト C で B ∩ C が C で閉なら B は閉）・第一可算空間・距離化可能空間・可算コンパクト空間（任意の可算開被覆が有限部分被覆を持つ）・擬コンパクト空間（任意の連続関数 g : X_nw → ℝ が有界）のいずれでもない。
5. （補助事実）(c_k)_{k ∈ ℕ} が ℚ 内の点列であって、(a) ある x ∈ ℝ に ℝ において収束する、または (b) 任意の M ∈ ℝ に対しある K ∈ ℕ が存在してすべての k ≥ K で |c_k| > M を満たす、のいずれかが成り立つならば、S := {c_k : k ∈ ℕ} ∈ 𝒩_ℚ である。

## L-0623 [非形式検証済み/未着手] deps=['L-0002', 'L-0068', 'L-0232', 'L-0622'] 証明: ledger/proofs/L-0623.md
仮定: ['X_nw は [L-0622] の可算無限 M_0 空間（Type 0）。', 'ZFC の従属選択公理（Classical.choice：ステップ 4 の再帰的シリンダー列構成）。', '[標準: Cantor の定理]（ステップ 1）。']
ℕ := {0, 1, 2, …} とし、[L-0622] の空間 (X_nw, τ_{X_nw}) を用い、直積空間 Z_nw := ∏_{k ∈ ℕ} X_nw ∈ Type 0（すべての関数 z : ℕ → X_nw の集合に積位相 τ_{Z_nw} を備えた空間；第 k 射影を π_k : Z_nw → X_nw と書く）を定める。このとき次が成り立つ：
1. Z_nw は非可算であり、孤立点を持たない（有限・1 点・可算・離散のいずれでもない）。
2. Z_nw は M_0 空間（T_3 空間かつ各元が clopen な σ-閉包保存開基を持つ空間）であり、したがって Proj.IsM1(Z_nw) かつ Proj.IsM3(Z_nw)（[L-0002] より T_3）である。
3. （局所自己相似性）任意の非空開集合 U ∈ τ_{Z_nw} に対し、(i) C_Z ⊆ U であって Z_nw で閉かつ (Z_nw, τ_{Z_nw}) と位相同型な部分空間 C_Z、および (ii) C_X ⊆ U であって Z_nw で閉かつ (X_nw, τ_{X_nw}) と位相同型な部分空間 C_X が存在する。
4. Z_nw は Baire 空間（[L-0232] の定義：任意の可算個の稠密開集合列の共通部分が稠密）である。

## L-0624 [非形式検証済み/未着手] deps=['L-0005', 'L-0559', 'L-0564', 'L-0622', 'L-0623'] 証明: ledger/proofs/L-0624.md
仮定: ['Z_nw は [L-0623] の非可算 M_0・Baire 空間（Type 0）。', '[L-0559] は (1)（クラス ℰ の閉遺伝）のみを使用し、(3c)（Nagata–Smirnov / A. H. Stone 経由）は使用しない。', '[L-0623](4) 経由で Classical.choice（従属選択）を使用する。']
ℕ := {0, 1, 2, …} とし、[L-0623] の空間 (Z_nw, τ_{Z_nw}) において、K ⊆ Z_nw を (a) ある非空開集合 U ∈ τ_{Z_nw} を含む部分集合（とくに K = Z_nw）、または (b) (Z_nw, τ_{Z_nw}) と位相同型な部分集合、のいずれかとする。このとき K の閉部分集合列 (F_n)_{n ∈ ℕ}（空集合を許す）であって、(i) K = ⋃_{n ∈ ℕ} F_n、かつ (ii) 各 n ∈ ℕ について部分空間 (F_n, τ_{F_n}) が [L-0559] のクラス ℰ（(e1) WAP［[L-0564] の定義］、(e2) 逐次、(e3) Fréchet–Urysohn、(e4) k-空間、(e5) 第一可算、(e6) 距離化可能、(e7) 可算コンパクトまたは擬コンパクト、のいずれか；n ごとに異なってよい）に属する、というものは存在しない。とくに、閉部分集合列 (F_n)_{n ∈ ℕ}（空集合を許す）で Z_nw = ⋃_{n ∈ ℕ} F_n かつ各 F_n が WAP・逐次・Fréchet–Urysohn・k-空間・第一可算のいずれかを満たすもの（σ-閉 WAP 条件および 5 条件の可算閉被覆条件）は存在しない。

## L-0002 [非形式検証済み/形式検証済み] deps=[] 証明: ledger/proofs/L-0002.md
仮定: ['$(X, \\tau)$ は $M_3$ 空間である（SPEC.md §2.6 / Proj.IsM3）。']
任意の位相空間 $(X, \tau)$ が $M_3$ 空間（すなわち $T_1$ 空間であり、かつ各開集合 $U \in \tau$ に開集合列 $\{S(U, n)\}_{n \in \mathbb{N}} \in \tau^{\mathbb{N}}$ を対応させる写像 $S$ で、(i) $U = \bigcup_{n \in \mathbb{N}} S(U, n) = \bigcup_{n \in \mathbb{N}} \overline{S(U, n)}$、(ii) $U \subseteq V \implies \forall n \in \mathbb{N},\ S(U, n) \subseteq S(V, n)$ を満たすものが存在する）であるならば、$(X, \tau)$ は $T_3$ 空間（すなわち $T_1$ 空間かつ正則空間）である。

## L-0005 [非形式検証済み/形式検証済み] deps=[] 証明: ledger/proofs/L-0005.md
仮定: ['$(X, \\tau)$ は $M_3$ 空間である（SPEC.md §2.6 / Proj.IsM3）。', '$Y \\subseteq X$ は部分空間位相 $\\tau_Y = \\{U \\cap Y : U \\in \\tau\\}$ を備える任意の部分集合である。']
任意の位相空間 $(X, \tau)$ が $M_3$ 空間であり、$Y \subseteq X$ が任意の部分集合であるとき、部分空間 $(Y, \tau_Y)$（ここで $\tau_Y := \{U \cap Y : U \in \tau\}$）も $M_3$ 空間である。

## L-0006 [非形式検証済み/形式検証済み] deps=[] 証明: ledger/proofs/L-0006.md
仮定: ['$(X, \\tau)$ は $M_1$ 空間である（SPEC.md §2.4 / Proj.IsM1）。']
任意の位相空間 $(X, \tau)$ が $M_1$ 空間（すなわち $T_3$ 空間（$T_1$ かつ正則）であり、かつ $\sigma$-閉包保存な開基 $\mathcal{B}$ を持つ空間）であるならば、$(X, \tau)$ は $M_3$ 空間である。

## L-0021 [非形式検証済み/形式検証済み] deps=['L-0002', 'L-0007', 'L-0013'] 証明: ledger/proofs/L-0021.md
仮定: ['$(X, \\tau)$ は台集合 $X$ が可算（単射 $f : X \\to \\mathbb{N}$ が存在）な $M_3$ 空間（SPEC.md §2.6 / Proj.IsM3）である。']
台集合 $X$ が可算（有限または可算無限、すなわち単射 $f : X \to \mathbb{N}$ が存在）である任意の $M_3$ 空間 $(X, \tau)$ は、各元が clopen（開かつ閉）集合である $\sigma$-閉包保存開基 $\mathcal{B} = \bigcup_{n \in \mathbb{N}} \mathcal{B}_n$ を持ち、したがって $M_1$ 空間である。

## L-0061 [非形式検証済み/形式検証済み] deps=['L-0006'] 証明: ledger/proofs/L-0061.md
仮定: ['$(X, \\tau)$ は $M_0$ 空間（clopen 集合からなる $\\sigma$-閉包保存開基を持つ $T_3$ 空間）であり、$F \\subseteq X$ は部分空間位相 $\\tau_F$ を備える任意の部分集合である。']
位相空間 $(X, \tau)$ が $M_0$ 空間（すなわち $T_3$ 空間（$T_1$ かつ正則）であり、かつ各元が clopen（開かつ閉）集合である $\sigma$-閉包保存開基 $\mathcal{B} = \bigcup_{n \in \mathbb{N}} \mathcal{B}_n$ を持つ空間）であり、$F \subseteq X$ を任意の部分集合（部分空間位相 $\tau_F := \{U \cap F : U \in \tau\}$ を備える）とする。このとき部分空間 $(F, \tau_F)$ も $M_0$ 空間であり、特に `Proj.IsM1(F)` および `Proj.IsM3(F)` を満たす。

## L-0068 [非形式検証済み/未着手] deps=['L-0006', 'L-0067'] 証明: ledger/proofs/L-0068.md
仮定: ['$I$ は高々可算集合（空・有限・可算無限を含む）であり、各 $k \\in I$ に対し $(X_k, \\tau_k)$ は $M_0$ 空間である。']
$I$ を任意の高々可算集合（空集合および有限集合を含む）とし、各 $k \in I$ に対して $(X_k, \tau_k)$ が $M_0$ 空間（すなわち $T_3$ 空間であり、かつすべての元が clopen（開かつ閉）集合である $\sigma$-閉包保存開基を持つ空間）であるとする。積位相を備えた積空間 $X := \prod_{k \in I} X_k$ は $M_0$ 空間であり、したがって `Proj.IsM1(X)` かつ `Proj.IsM3(X)` である。

## L-0188 [非形式検証済み/形式検証済み] deps=['L-0004'] 証明: ledger/proofs/L-0188.md
仮定: ['$(X, \\tau)$ は $T_3$ 空間（`SPEC.md` §2.1、$X = \\emptyset$ を許す）である。', '$Y \\subseteq X$ は任意の部分集合であり、(1)(2) では $p \\in \\operatorname{int}_X(Y)$、(3) では $U \\in \\tau$ である。']
任意の位相空間 $(Z, \tau_Z)$ に対し、$A_H(Z) := \{a \in Z : \text{単一 CP 開族 } \mathcal{W}(a) \subseteq \tau_Z \text{ が存在し、} \forall W \in \mathcal{W}(a),\ a \in \operatorname{cl}_Z(W) \land \forall O \in \tau_Z,\ (a \in O \implies \exists W \in \mathcal{W}(a),\ W \subseteq O)\}$、$K_H(Z) := Z \setminus A_H(Z)$、$C_{\mathrm{CP}}(Z) := \{a \in Z : a \text{ は } Z \text{ で単一 CP 開近傍基を持つ}\}$、$E_{\neg\mathrm{CP}}(Z) := Z \setminus C_{\mathrm{CP}}(Z)$ と定める。いま $(X, \tau)$ を $T_3$ 空間（`SPEC.md` §2.1：$T_1$ かつ正則；$X = \emptyset$ を許す）、$Y \subseteq X$ を部分空間位相 $\tau_Y := \{O \cap Y : O \in \tau\}$ を備える任意の部分集合とし、点 $p \in \operatorname{int}_X(Y)$ とする。このとき次が成り立つ：
(1) $p \in A_H(X) \iff p \in A_H(Y)$（同値に $p \in K_H(X) \iff p \in K_H(Y)$）。
(2) $p \in C_{\mathrm{CP}}(X) \iff p \in C_{\mathrm{CP}}(Y)$（同値に $p \in E_{\neg\mathrm{CP}}(X) \iff p \in E_{\neg\mathrm{CP}}(Y)$）。
(3) とくに任意の開集合 $U \in \tau$（部分空間位相 $\tau_U$）に対して、$A_H(U) = A_H(X) \cap U$、$K_H(U) = K_H(X) \cap U$、$C_{\mathrm{CP}}(U) = C_{\mathrm{CP}}(X) \cap U$、および $E_{\neg\mathrm{CP}}(U) = E_{\neg\mathrm{CP}}(X) \cap U$ が成り立つ。

## L-0232 [非形式検証済み/形式検証済み] deps=['L-0035'] 証明: ledger/proofs/L-0232.md
仮定: ['$(X, \\tau)$ は任意の $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X = \\emptyset$ を許す；Baire 仮定なし）である。', '$\\mathcal{C} \\subseteq \\mathcal{P}(X)$ は閉集合からなる任意の単一 CP 族である（3 端点を許す）。', '(2) ではさらに $(X, \\tau)$ が Baire 空間であることを仮定する。']
以下 $\mathbb{N} := \{0, 1, 2, \dots\}$ とする。位相空間 $(X, \tau)$ において、$K \subseteq X$ が**疎閉集合**であるとは $\operatorname{cl}_X(K) = K$ かつ $\operatorname{int}_X(K) = \emptyset$ を満たすことをいい、$M \subseteq X$ が $X$ の**第一類集合**であるとは疎閉集合列 $\{K_m\}_{m \in \mathbb{N}}$ が存在して $M \subseteq \bigcup_{m \in \mathbb{N}} K_m$ が成り立つことをいう。$(X, \tau)$ が **Baire 空間**であるとは、任意の可算個の稠密開集合列 $\{D_n\}_{n \in \mathbb{N}} \subseteq \tau$ に対し $\bigcap_{n \in \mathbb{N}} D_n$ が $X$ で稠密であることをいう（空空間も空に Baire かつ第一類）。
$(X, \tau)$ を任意の $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X = \emptyset$ を許す；Baire 仮定なし）、$\mathcal{C} \subseteq \mathcal{P}(X)$ を閉集合からなる任意の単一 CP 族（3 端点 $\mathcal{C} = \emptyset$、$X = \emptyset \land \mathcal{C} = \{\emptyset\}$、$X \neq \emptyset \land \mathcal{C} = \{\emptyset\}$ を許す）とする。$$\partial(\mathcal{C}) := \bigcup_{Q \in \mathcal{C}} \bigl(Q \setminus \operatorname{int}_X(Q)\bigr)$$ とおくとき：
1. $\operatorname{cl}_X(\partial(\mathcal{C}))$ は $X$ の第一類集合である。
2. さらに $(X, \tau)$ が Baire 空間ならば、$\operatorname{cl}_X(\partial(\mathcal{C}))$ は $X$ の疎閉集合であり、$X \setminus \operatorname{cl}_X(\partial(\mathcal{C}))$ は $X$ の稠密開集合である。

## L-0281 [非形式検証済み/形式検証済み] deps=['L-0006', 'L-0151', 'L-0178', 'L-0179', 'L-0184', 'L-0188', 'L-0192', 'L-0280'] 証明: ledger/proofs/L-0281.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\\emptyset$ を許す）である。']
$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）とし、$A_H(X)$、$K_H(X)=X\setminus A_H(X)$、$C_{\mathrm{CP}}(X)$ は `[L-0188]`、述語 $I_X(\cdot)$ は `[L-0178]`、残余核 $R_X(X)=X\setminus\bigcup\{W\in\tau:I_X(W)\}$ は `[L-0179]` の定義による。このとき次が成り立つ。
(1) この $X$ について、次の 3 条件は互いに同値である：`Proj.IsM1(X)`（`SPEC.md` §2.4）；$C_{\mathrm{CP}}(X)=X$；$K_H(X)=\emptyset$。
(2) $R_X(X)=\operatorname{cl}_X(K_H(X))$。
（(1) は、与えられた $M_3$ 空間について 3 条件の真偽が一致することを述べるだけで、全ての $M_3$ 空間でこれらが成り立つかどうかは主張しない。$M_1$ 空間は `[L-0006]` より $M_3$ 空間なので、(1) から、$M_1$ 空間の全ての点は単一 CP 開近傍基を持つ。）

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

## L-0564 [非形式検証済み/形式検証済み] deps=[] 証明: ledger/proofs/L-0564.md
仮定: ['$(Z, \\tau_Z), (Y, \\tau_Y)$ は Type 0 の任意の位相空間（空空間を許す）。', '$f : Z \\to Y$ は閉連続全射。', '$(Z, \\tau_Z)$ は WAP（主張文の定義）。']
位相空間 $(X, \tau)$ が **WAP** であるとは、$X$ で閉でない任意の部分集合 $A \subseteq X$ に対し、点 $p \in \operatorname{cl}_X(A) \setminus A$ と部分集合 $F \subseteq A$ が存在して $\operatorname{cl}_X(F) = F \cup \{p\}$ を満たすことをいう。いま $(Z, \tau_Z), (Y, \tau_Y) : \mathrm{Type\ 0}$（空空間を許す）を位相空間、$f : Z \to Y$ を閉連続全射とする。もし $(Z, \tau_Z)$ が WAP であるならば、$(Y, \tau_Y)$ も WAP である。（$T_1$ 性・`Proj.IsM3`・繊維のコンパクト性／既約性／離散性・選択公理はいずれも不要。）

## L-0566 [非形式検証済み/未着手] deps=['L-0002', 'L-0005', 'L-0006', 'L-0025', 'L-0158', 'L-0188', 'L-0281', 'L-0397', 'L-0432', 'L-0433', 'L-0435', 'L-0436', 'L-0565'] 証明: ledger/proofs/L-0566.md
仮定: ['$(Z, \\tau_Z), (Y, \\tau_Y)$ は Type 0 の位相空間（空空間を許す）。', '$f : Z \\to Y$ は閉連続全射、`Proj.IsM3(Z)`（`[L-0006]` より `Proj.IsM1(Z)` の場合を含む）。', '$(F_n)_{n \\in \\mathbb{N}}$ は $Z$ の閉部分集合列（空集合を許す）で $f(\\bigcup_{n \\in \\mathbb{N}} F_n) = Y$ かつ各 $F_n$ は WAP・逐次・Fréchet–Urysohn・$k$-空間・第一可算のいずれか。', '`Classical.choice`（補足 (a) および `[L-0158]`(3) 等を経由）。', '項 (1) は `[L-0436]`・`[L-0397]` に非依存。項 (2) で用いる `[L-0436]`(2) は証明手順 2 の `[L-0397]`(b) および手順 4 の `[L-0432]`（さらに `[L-0397]`(c)）を通じて `[L-0397]`（形式検証済み）に依存し、手順 3 で `[L-0435]` も使用する。']
$(Z, \tau_Z), (Y, \tau_Y) : \mathrm{Type\ 0}$（空空間を許す）を位相空間、$f : Z \to Y$ を閉連続全射、`Proj.IsM3(Z)`（特に `[L-0006]` より `Proj.IsM1(Z)` の場合を含む）とする。$Z$ の閉部分集合の列 $(F_n)_{n \in \mathbb{N}}$（空集合を許す）であって、(i) $f(\bigcup_{n \in \mathbb{N}} F_n) = Y$（特に $Z = \bigcup_{n \in \mathbb{N}} F_n$ の場合を含む）、かつ (ii) 各 $n \in \mathbb{N}$ について部分空間 $(F_n, \tau_{F_n})$ が（$n$ ごとに違ってよい）次の 5 条件のいずれか 1 つを満たすものが存在するとする：
- WAP（閉でない任意の $A$ に対し $p \in \operatorname{cl}(A) \setminus A$ と $F \subseteq A$ で $\operatorname{cl}(F) = F \cup \{p\}$ となるものがある）
- 逐次（列閉な部分集合はすべて閉、`[L-0433]` の定義）
- Fréchet–Urysohn（$x \in \operatorname{cl}(B)$ ならば $B$ の点列で $x$ に収束するものがある、`[L-0433]` の定義）
- $k$-空間（すべてのコンパクト部分集合 $C$ で $A \cap C$ が $C$ で閉ならば $A$ は閉、`[L-0433]` の定義）
- 第一可算（各点が可算開近傍基を持つ）
このとき次が成り立つ：
1. `Proj.IsM3(Y)`（`[L-0002]` より $T_3$ かつ `[L-0025]` よりパラコンパクト）であり、$Y = \bigcup_{n \in \mathbb{N}} f(F_n)$ の各 $f(F_n)$ は $Y$ の閉集合かつ WAP である（`[L-0397]` 非依存）。
2. `Proj.IsM1(Y)`、$K_H(Y) = \emptyset$（`[L-0188]` の定義）、かつ $Y$ のすべての閉集合は $Y$ において CP 開外開基を持つ（`[L-0436]`(2) 経由で `[L-0397]` 依存）。
補足として、(a) 第一可算空間は逐次空間であり（空空間を許す）、(b) 逐次空間の任意の商空間は逐次空間である。

## L-0567 [非形式検証済み/未着手] deps=['L-0002', 'L-0006', 'L-0158', 'L-0188', 'L-0281'] 証明: ledger/proofs/L-0567.md
仮定: ['$(Z, \\tau_Z), (Y, \\tau_Y)$ は Type 0 の位相空間（空空間を許す）。', '`Proj.IsM1(Z)` かつ $f : Z \\to Y$ は閉連続全射。', '(1) ではさらに $f$ は開写像。', "`Classical.choice`（任意部分族 $\\mathcal{O}' \\subseteq \\mathcal{O}_n$ の代表 $B_O$ 選択および `[L-0158]` 経由）。"]
$(Z, \tau_Z), (Y, \tau_Y) : \mathrm{Type\ 0}$（空空間を許す）を位相空間、`Proj.IsM1(Z)`、$f : Z \to Y$ を閉連続全射とする。
1. （大域版）もし $f$ がさらに**開写像**（任意の $U \in \tau_Z$ に対し $f(U) \in \tau_Y$）であるならば、`Proj.IsM3(Y)`、`Proj.IsM1(Y)`、および $K_H(Y) = \emptyset$（`[L-0188]`）が成り立つ。
2. （局所版）$O_{\mathrm{open}}(f) := \{y \in Y : \exists W \in \tau_Y,\ y \in W \land f|_{f^{-1}(W)} : (f^{-1}(W), \tau_{f^{-1}(W)}) \to (W, \tau_W)\text{ は開写像}\}$ と定めると、$O_{\mathrm{open}}(f) \subseteq C_{\mathrm{CP}}(Y) \subseteq A_H(Y)$（`[L-0188]` の定義）であり、したがって $K_H(Y) \subseteq Y \setminus O_{\mathrm{open}}(f)$ が成り立つ。
（`[L-0397]` に依存しない。また繊維のコンパクト性・既約性・離散性を一切仮定しない。）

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

## L-0578 [非形式検証済み/形式検証済み] deps=[] 証明: ledger/proofs/L-0578.md
仮定: ['(Z, τ_Z), (W, τ_W) は Type 0 の位相空間（空空間を許す）で Proj.IsM1(Z)。']
$(Z, \tau_Z)$ および $(W, \tau_W)$ を Type 0 の位相空間（空空間を許す）とし、`Proj.IsM1(Z)`（`SPEC.md` §2.4）とする。
1. 任意の開部分空間 $U \in \tau_Z$（部分空間位相 $\tau_U := \{V \cap U : V \in \tau_Z\}$）は `Proj.IsM1(U)` を満たす。
2. $h : Z \to W$ が位相同型（連続全単射で逆写像も連続）であるならば `Proj.IsM1(W)` が成り立つ。

## L-0579 [非形式検証済み/未着手] deps=['L-0002', 'L-0006', 'L-0158', 'L-0188', 'L-0266', 'L-0281', 'L-0440', 'L-0567', 'L-0578'] 証明: ledger/proofs/L-0579.md
仮定: ['(Z, τ_Z), (Y, τ_Y) は Type 0 の位相空間（空空間を許す）、Proj.IsM1(Z)、f : Z → Y は閉連続全射。']
$(Z, \tau_Z), (Y, \tau_Y)$ を Type 0 の位相空間（空空間を許す）、`Proj.IsM1(Z)`、$f : Z \to Y$ を閉連続全射とする。$A_H, K_H, C_{\mathrm{CP}}$ は `[L-0188]` の定義、`Proj.IsM3`・`Proj.IsM1` は `SPEC.md` §2.6・§2.4、$\sigma$-離散（高々可算個の離散部分空間の和）は `[L-0266]` の定義に従い、部分集合 $S \subseteq Y$ が **散在**であるとは任意の空でない部分集合 $T \subseteq S$ が $T$ の部分空間位相における孤立点を持つことをいう。
$$E_f := \{y \in Y : |f^{-1}(\{y\})| \ge 2\},\quad H_f := \operatorname{cl}_Y(E_f),\quad H_f' := \{y \in H_f : y \in \operatorname{cl}_Y(H_f \setminus \{y\})\},$$
および $N_{\mathrm{open}}(f) := Y \setminus O_{\mathrm{open}}(f)$（ここで $O_{\mathrm{open}}(f)$ は `[L-0567]`(2) の局所開域）と定める。このとき次が成り立つ（直接引用した主張には `[L-0397]` は含まれない）：
1. `Proj.IsM3(Y)` であり、とくに $(Y, \tau_Y)$ は $T_3$ 空間である。
2. $H_f \setminus H_f' \subseteq C_{\mathrm{CP}}(Y) \subseteq A_H(Y)$ であり、したがって $K_H(Y) \subseteq N_{\mathrm{open}}(f) \cap H_f'$ が成り立つ。
3. もし $K_H(Y) \neq \emptyset$ ならば、$K_H(Y)$ は部分空間として孤立点を持たず、さらに $K_H(Y) \cap O \neq \emptyset$ を満たす任意の開集合 $O \in \tau_Y$ に対して $K_H(Y) \cap O$ は $\sigma$-離散でない（とくに非可算である）。
4. もし $N_{\mathrm{open}}(f) \cap H_f'$ が $\sigma$-離散であるか、または散在であるならば、`Proj.IsM1(Y)` かつ $K_H(Y) = \emptyset$ が成り立つ。

## L-0580 [非形式検証済み/未着手] deps=['L-0002', 'L-0006', 'L-0188', 'L-0266', 'L-0579'] 証明: ledger/proofs/L-0580.md
仮定: ['(Z, τ_Z) は Type 0 の Proj.IsM1 空間（空空間を許す）。', 'Λ : Type 0 は任意の添字集合、{F_α}_{α ∈ Λ} は互いに素な非空閉集合族。']
$(Z, \tau_Z)$ を Type 0 の $M_1$ 空間（`Proj.IsM1(Z)`、空空間を許す）、$\Lambda : \mathrm{Type\ 0}$ を任意の添字集合（空・有限・可算無限・非可算を許す）、$\mathcal{F} = \{F_\alpha\}_{\alpha \in \Lambda}$ を $Z$ の互いに素（$\alpha \neq \beta \implies F_\alpha \cap F_\beta = \emptyset$）な非空閉集合族とする。$Z$ 上の同値関係 $\sim$ を $z \sim z' \iff (z = z') \lor (\exists \alpha \in \Lambda,\ z, z' \in F_\alpha)$ で定め、商空間 $Y := Z / {\sim}$（商位相 $\tau_Y := \{W \subseteq Y : q^{-1}(W) \in \tau_Z\}$、標準全射 $q : Z \to Y$）および各 $\alpha \in \Lambda$ に対する像点 $p_\alpha := q(z)$（$z \in F_\alpha$、非空性・同値性より一意）とおく。次のいずれかが成り立つならば、$q : Z \to Y$ は閉連続全射であり、かつ `Proj.IsM3(Y)`、`Proj.IsM1(Y)`、および $K_H(Y) = \emptyset$（`[L-0188]`）が成り立つ（直接引用した主張には `[L-0397]` は含まれない）：
- **(a)（閉包保存閉族縮約）** 族 $\mathcal{F} = \{F_\alpha\}_{\alpha \in \Lambda}$ が $Z$ で閉包保存である（任意の部分集合 $S \subseteq \Lambda$ に対し $\operatorname{cl}_Z(\bigcup_{\alpha \in S} F_\alpha) = \bigcup_{\alpha \in S} \operatorname{cl}_Z(F_\alpha)$；とくに $\mathcal{F}$ が局所有限または離散である場合を含む）。
- **(b)（1 点消滅閉族縮約）** 点 $z_0 \in Z$ が存在して、すべての $\alpha \in \Lambda$ で $z_0 \notin F_\alpha$ であり、かつ $z_0$ の任意の開近傍 $U \in \tau_Z$ に対して $\{\alpha \in \Lambda : F_\alpha \not\subseteq U\}$ が有限集合である。

## L-0581 [非形式検証済み/未着手] deps=['L-0002', 'L-0006', 'L-0035', 'L-0158', 'L-0188', 'L-0281'] 証明: ledger/proofs/L-0581.md
仮定: ['すべての位相空間および添字集合 A は Type 0 とする（Z = ∅、A = ∅ を許す）。', '(Z, τ_Z) は M_0 空間（T_3 空間かつ clopen 集合のみからなる σ-CP 開基 ℬ = ⋃_{n ∈ ℕ} ℬ_n を持つ）。', '{U_α}_{α ∈ A} は Z の互いに素な非空 clopen 集合族（非離散・非コンパクト・非可算を許す）。', '商写像 q : Z → Y は閉写像である。', "Classical.choice（ステップ 4 で各 O ∈ 𝒪' に対する B_O ∈ ℬ_n を選択）。"]
(Z, τ_Z) : Type 0（空空間を許す）を M_0 空間（SPEC.md §2.1 の T_3 空間であって、clopen 集合のみからなる σ-CP 開基 ℬ = ⋃_{n ∈ ℕ} ℬ_n を持つ空間）とする。{U_α}_{α ∈ A}（A : Type 0、空集合を許す）を Z の互いに素な非空 clopen 集合族とし、R := Z ∖ ⋃_{α ∈ A} U_α とおく。各 U_α を相異なる新点 d_α ∉ R へ潰し R 上は恒等となる台集合 Y := R ∪ {d_α : α ∈ A} 上の全射 q : Z → Y に商位相 τ_Y := {W ⊆ Y : q^{-1}(W) ∈ τ_Z} を入れる。もし q が閉写像であるならば、q は開閉連続全射であり、(Y, τ_Y) は再び M_0 空間（特に Proj.IsM3(Y)、Proj.IsM1(Y)、かつ K_H(Y) = ∅［K_H は [L-0188] の定義、Proj.IsM1/Proj.IsM3 は SPEC.md §2.4・§2.6］）である。

## L-0590 [非形式検証済み/未着手] deps=['L-0002', 'L-0188', 'L-0567', 'L-0579'] 証明: ledger/proofs/L-0590.md
仮定: ['(Z, τ_Z), (Y, τ_Y) は Type 0 の位相空間（空空間を許す）。', 'Proj.IsM1(Z) かつ f : Z → Y は閉連続全射。']
(Z, τ_Z), (Y, τ_Y) を Type 0 の位相空間（空空間を許す）、Proj.IsM1(Z)（SPEC.md §2.4）、f : Z → Y を閉連続全射とする。O_open(f) を [L-0567](2) の局所開域、E_f, H_f, H_f', N_open(f) := Y ∖ O_open(f) を [L-0579] の定義、K_H を [L-0188] の定義によるものとする。このとき：
1. O_open(f) は Y の開集合であり、したがって N_open(f) は Y の閉集合である。
2. H_f' は Y の閉集合である。
3. S_f := N_open(f) ∩ H_f' は Y の閉集合であり、cl_Y(K_H(Y)) ⊆ S_f が成り立つ。

## L-0591 [非形式検証済み/未着手] deps=['L-0002', 'L-0005', 'L-0188', 'L-0232', 'L-0281', 'L-0357', 'L-0558', 'L-0569', 'L-0571', 'L-0579', 'L-0590'] 証明: ledger/proofs/L-0591.md
仮定: ['(Y, τ_Y) は Type 0 の M_3 空間（空空間を許す）、S ⊆ Y は K_H(Y) ⊆ S を満たす任意の部分集合。', '(a) の Γ は Type 0 の添字集合。', '直接引用する補題の主張に [L-0570] 等は含まれない（ただし [L-0569] 台帳エントリ全体は [L-0397] を、[L-0571] 台帳エントリ全体は Nagata–Smirnov 定理をそれぞれ依存／未検証前提欄に含む）。']
(Y, τ_Y) を Type 0 の M_3 空間（Proj.IsM3(Y)、空空間を許す）、S ⊆ Y を K_H(Y) ⊆ S（[L-0188] の定義）を満たす任意の部分集合とする（とくに、Proj.IsM1(Z) なる Type 0 空間 Z からの閉連続全射 f : Z → Y に対しては、[L-0579](1)(2) および [L-0590](3) より S := S_f := N_open(f) ∩ H_f' をとれる）。Čech 完備・局所コンパクトは [L-0558]、完備距離化可能は [L-0571]、局所有限は各点 y ∈ S が有限個の α ∈ Γ の M_α としか交わらない S-開近傍を持つことの定義による。次のいずれかが成り立つならば、Proj.IsM1(Y) かつ K_H(Y) = ∅ である：
- (a) S が、S で局所有限な部分空間族 {M_α}_{α ∈ Γ}（Γ : Type 0、各 M_α ⊆ S の S-閉性は仮定しない）で被覆され（S = ⋃_{α ∈ Γ} M_α）、各 M_α（Y からの部分空間位相 τ_{M_α}）が Čech 完備・局所コンパクト Hausdorff・完備距離化可能のいずれか（α ごとに異なってよい）を満たす。
- (b) S が、Y で局所有限な Y-閉集合族 ℱ（濃度は任意、空族を許す）で被覆され（S ⊆ ⋃ ℱ）、各 F ∈ ℱ が部分空間として Proj.IsM1(F) を満たす。

## L-0594 [非形式検証済み/未着手] deps=['L-0002', 'L-0005', 'L-0013', 'L-0188', 'L-0232', 'L-0277', 'L-0281', 'L-0375', 'L-0558', 'L-0559', 'L-0571', 'L-0579', 'L-0584', 'L-0590', 'L-0592', 'L-0593'] 証明: ledger/proofs/L-0594.md
仮定: ['$(Y, \\tau_Y)$ は `Type 0` の $M_3$ 空間（`Proj.IsM3(Y)`）である', '$U \\in \\tau_Y$、$S \\subseteq Y$（$S$ の閉性は仮定しない）、$K_H(Y) \\cap U \\neq \\emptyset$ かつ $K_H(Y) \\cap U \\subseteq S$（`[L-0188]` の定義）である', '`[L-0579]`（前提つき合格・未検証の前提なし）は括弧書きの $S_f$ 適用例でのみ使用し、`[L-0571]`（前提つき合格・未検証の前提なし）は (1a)(1b) のみ使用する', 'ZFC の選択公理（`Classical.choice`）および排中律（`Classical.em`）を使用する']
$(Y, \tau_Y)$ を `Type 0` の $M_3$ 空間（`Proj.IsM3(Y)`）、$U \in \tau_Y$、$S \subseteq Y$（$S$ の閉性は仮定しない）とし、$K_H(Y) \cap U \neq \emptyset$ かつ $K_H(Y) \cap U \subseteq S$（$K_H, A_H$ は `[L-0188]` の定義）とする（とくに $U := Y$ の場合として $K_H(Y) \neq \emptyset \land K_H(Y) \subseteq S$ を含み、また `Proj.IsM1(Z)` な `Type 0` 空間 $Z$ からの閉連続全射 $f : Z \to Y$ で $\neg\mathrm{Proj.IsM1}(Y)$ のときは `[L-0579]`(1)(2)・`[L-0590]`(3)・`[L-0281]`(1) により $S := S_f := N_{\mathrm{open}}(f) \cap H_f'$ をとれる）。また $\mathbb{N} := \{0, 1, 2, \dots\}$、部分空間位相は $\tau_T := \{G \cap T : G \in \tau_Y\}$、クラス $\mathcal{E}$ は `[L-0559]` の定義、局所クラス $\mathcal{E}$・局所有限は `[L-0584]` の定義、Čech 完備・局所コンパクトは `[L-0558]` の定義、完備距離化可能は `[L-0571]` の定義に従う。このとき $S$ は次の形 $S = F \cup M$ のいかなる表示も持たない：
- (i) $F = \bigcup_{n \in \mathbb{N}} \bigcup_{\alpha \in \Gamma_n} M_{n, \alpha}$（各 $\Gamma_n : \mathrm{Type\ 0}$、$\Gamma_n = \emptyset$ および $M_{n, \alpha} = \emptyset$ を許す）であって、各 $n \in \mathbb{N}$ で $\{M_{n, \alpha}\}_{\alpha \in \Gamma_n}$ が $S$ で局所有限であり、各 $(n, \alpha)$ ごとに独立に、(a) $M_{n, \alpha}$ が $S$ の $F_\sigma$ 集合かつ部分空間として局所クラス $\mathcal{E}$、または (b) $M_{n, \alpha}$ が（$S$-閉性も $F_\sigma$ 性も局所閉性も仮定せず）部分空間として局所コンパクト、のいずれかが成り立つ。
- (ii) $M = \bigcup_{\beta \in \Delta} N_\beta$（$\Delta : \mathrm{Type\ 0}$、$\Delta = \emptyset$ および $N_\beta = \emptyset$ を許す）であって、$\{N_\beta\}_{\beta \in \Delta}$ が $S$ で局所有限であり、各 $N_\beta \subseteq S$（$S$-閉性・$F_\sigma$ 性・$G_\delta$ 性は仮定しない）は $Y$ からの部分空間位相のもとで Čech 完備・局所コンパクト Hausdorff・完備距離化可能のいずれか（$\beta$ ごとに異なってよい）を満たす。

## X-0217 行き止まり
決定的（方向全体を閉じる）：Type 0 の M_3 空間 Z からの閉連続全射 f : Z → Y において、f(⋃_{n ∈ ℕ} F_n) = Y を満たす閉部分空間列 (F_n)_{n ∈ ℕ}（各 F_n は WAP・逐次・Fréchet–Urysohn・k-空間・第一可算のいずれか）が存在する場合、繊維の非離散性・非コンパクト性を問わず Proj.IsM3(Y) ∧ Proj.IsM1(Y) ∧ K_H(Y) = ∅ となるため、非 M_1 閉連続全射像（K_H(Y) ≠ ∅）の反例源にはならない。とくに B × ℕ（および全第一可算 M_3 空間）、CW ハリネズミ W_I（任意無限 I）、W_I × K（任意コンパクト M_3 空間 K）、W_I × ℝ、W_ω × W_ω、接着空間 Z_adj、Y_0 := Y(ℝ, ℚ, 𝒩_ℚ)、および任意 σ-閉 WAP/逐次/Fréchet–Urysohn/k/第一可算 M_2 空間 X 上の Z_0(X)（[L-0108]）はすべて除外される。
反例/理由: 非存在定理：閉連続全射による WAP 保存（[L-0564], [L-0565]）と [L-0433], [L-0436](2), [L-0281](1) により常に Proj.IsM1(Y) ∧ K_H(Y) = ∅ が従う（[L-0566], [L-0568]）。

## X-0218 行き止まり
決定的（方向全体を閉じる）：Proj.IsM1(Z) からの開閉連続全射 f : Z → Y（繊維任意）、および M_0 空間 Z の互いに素な非空 clopen 集合族 {U_α} を各 1 点に潰す閉商 q : Z → Y（補集合上は単元繊維）からは、Proj.IsM3(Y) ∧ K_H(Y) ≠ ∅ なる空間は決して得られない（後者は q が自動的に開写像となり Y は再び M_0 空間となる）。
反例/理由: 非存在定理：開閉連続全射は σ-CP 開基を直接保存し Proj.IsM1(Y) ∧ K_H(Y) = ∅（[L-0567]）；互いに素な clopen 族縮約閉商は q^{-1}(q(V)) = V ∪ ⋃{U_α : U_α ∩ V ≠ ∅} ∈ τ_Z より開写像となり、q^#(B) の clopen CP 族と [L-0035] の孤立点族により M_0 を保存する（R47-P3/D-L7）。

## X-0245 行き止まり
（個別の例）非可算 M_0 かつ Baire な空間 Z_nw からの非開閉・非 CP・非 1 点消滅・非 clopen 縮約な閉連続全射 f : Z_nw → Y が、[L-0566]・[L-0579](4)・[L-0580](a)(b)・[L-0581]・[L-0591](a) の全除外条件を回避するならば、K_H(Y) ≠ ∅（主定理の反例）となる。
反例/理由: 互いに素な疎閉コピー K_0 := {z ∈ Z_nw : z(0) = (0, 1) ∧ z(1) = (0, 0)} と K_1 := {z ∈ Z_nw : z(0) = (1, 1) ∧ z(1) = (0, 0)} を対合 σ（第 0 座標の (0, 1) と (1, 1) を交換）で貼り合わせた商写像 f : Z_nw → Y := Z_nw / ~。f は 6 除外条件をすべて回避し S_f = E_f = H_f = H'_f = N_open(f) = f(K_0) ≅ Z_nw となるが、単元閉族 {S_f} に [L-0591](b) を適用して Proj.IsM1(Y) かつ K_H(Y) = ∅ に戻る（なお S_f ≅ Z_nw が [L-0594] を回避するかは未検証）。

