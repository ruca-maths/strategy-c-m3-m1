## L-0288 [非形式検証済み/未着手] deps=['L-0002', 'L-0005', 'L-0160', 'L-0188', 'L-0236', 'L-0281', 'L-0285', 'L-0287'] 証明: ledger/proofs/L-0288.md
仮定: ['仮定のない同値である（位相空間は `Type 0`）。']
位相空間は `Type 0` のものとする。$\mathfrak S$ を、clopen 開基を持つ距離空間への連続単射を持つ $M_3$ 空間全体とし、$A_H$ は [L-0188] の定義による。次の 3 命題は互いに同値である。(a) 全ての $M_3$ 空間は $M_1$ 空間である（`SPEC.md` §1 の肯定命題）。(b) 全ての $Y\in\mathfrak S$ は $M_1$ 空間である。(c) 空でない全ての $Y\in\mathfrak S$ で $A_H(Y)\neq\emptyset$。さらに (a) が偽ならば、空でない $C\in\mathfrak S$ で、$A_H(C)=\emptyset$ かつ $C$ の空でない全ての開部分空間が第一類（それ自身の中で）であるものが存在する。（(a)〜(c) のどれが成り立つかは主張しない。）

## L-0306 [非形式検証済み/未着手] deps=['L-0188', 'L-0276'] 証明: ledger/proofs/L-0306.md
仮定: ['(1) p は非孤立点。B_n は clopen で減少し、B_0 = X、共通部分は {p}。分離公理は仮定しない', '(2) h は連続単射、Z は clopen 開基を持つ距離空間']
位相空間の部分集合族が CP とは、任意の部分族の和の閉包が各元の閉包の和に等しいことをいう（単一の閉包保存族）。$A_H(X)$ は [L-0188] の定義による。(1) $X$ を位相空間、$p\in X$ を非孤立点（$\{p\}$ が開でない）とする。$B_0=X\supseteq B_1\supseteq B_2\supseteq\cdots$ を clopen 集合の列で $\bigcap_nB_n=\{p\}$ となるものとし（$B_n$ が $p$ の近傍基であることは仮定しない）、$A_n:=B_n\setminus B_{n+1}$ とおく。このとき次の 2 条件は同値である。(a) $p\in A_H(X)$。(b) 各 $n$ に、$A_n$ に含まれる開集合からなる CP 族 $\mathcal M_n$（空族を許す）があり、$\mathcal M:=\bigcup_n\mathcal M_n$ の全ての元が空でなく、$p$ の任意の開近傍が $\mathcal M$ のある元を含む。(2) $Y$ を位相空間、$h:Y\to Z$ を clopen 開基を持つ距離空間 $Z$ への連続単射、$p\in Y$ とすると、(1) の条件を満たす clopen 列 $(B_n)$（$X=Y$）が存在する。また $p$ が孤立点なら $p\in A_H(Y)$ である。

## L-0603 [非形式検証済み/未着手] deps=['L-0002', 'L-0007', 'L-0034', 'L-0188', 'L-0353'] 証明: ledger/proofs/L-0603.md
仮定: ['(Y, τ_Y) は Type 0 の M_3 空間（SPEC.md §2.6 / Proj.IsM3、Y = ∅ を許す）である。', 'G は [L-0007] により存在する閉層化写像であり、g(m, x) := G({x}, m)（[L-0034]）とする。', '参照補題 [L-0002], [L-0007], [L-0034], [L-0188] は形式検証済み、[L-0353] は非形式検証済み（いずれも台帳ヘッダ上の未検証の前提: なし）。']
ℕ := {0, 1, 2, …} とし、位相空間は Type 0 のものとする。A_H(·) および K_H(Y) := Y ∖ A_H(Y) は [L-0188] の定義による。(Y, τ_Y) を M_3 空間（SPEC.md §2.6 / Proj.IsM3、Y = ∅ を許す）、G を [L-0007] の閉層化写像とし、g(m, x) := G({x}, m)（m ∈ ℕ, x ∈ Y、[L-0034]）とおく。各 p ∈ Y, m ∈ ℕ, k ∈ ℕ に対し、k 段後退 g-球 V_m^{(k)}(p) ⊆ Y を k についての再帰で V_m^{(0)}(p) := {p}、V_m^{(k+1)}(p) := {x ∈ Y : V_m^{(k)}(p) ∩ g(m, x) ≠ ∅} と定める。このとき、すべての p ∈ Y に対し次が成り立つ。(a)（単調性と所属）すべての m, k ∈ ℕ について、p ∈ V_m^{(k)}(p)、V_m^{(k)}(p) ⊆ V_m^{(k+1)}(p)、および V_{m+1}^{(k)}(p) ⊆ V_m^{(k)}(p)（したがって m_1 ≥ m_2 ⇒ V_{m_1}^{(k)}(p) ⊆ V_{m_2}^{(k)}(p) かつ k_1 ≤ k_2 ⇒ V_m^{(k_1)}(p) ⊆ V_m^{(k_2)}(p)）が成り立つ。(b)（閉集合分離と一様収縮）任意の k ∈ ℕ と任意の閉集合 F ⊆ Y（p ∉ F、F = ∅ を許す）に対し、ある M ∈ ℕ が存在して V_M^{(k)}(p) ∩ F = ∅ となる。さらに任意の k ∈ ℕ と任意の開集合 O ∈ τ_Y（p ∈ O）に対し、ある M ∈ ℕ が存在して、すべての m ≥ M について cl_Y(V_m^{(k)}(p)) ⊆ O が成り立つ。(c)（非疎性からの A_H 帰属）ある k ∈ ℕ が存在し、集合 {m ∈ ℕ : int_Y(cl_Y(V_m^{(k)}(p))) ≠ ∅} が無限集合である（同値に、ある k ∈ ℕ についてすべての m ∈ ℕ で int_Y(cl_Y(V_m^{(k)}(p))) ≠ ∅）ならば、p ∈ A_H(Y) である。(d)（K_H 点での疎化障害）p ∈ K_H(Y) であるならば、すべての k ∈ ℕ に対しある m_0 ∈ ℕ が存在して、すべての m ≥ m_0 について int_Y(cl_Y(V_m^{(k)}(p))) = ∅（すなわち V_m^{(k)}(p) は Y で疎）が成り立つ。

## L-0604 [非形式検証済み/未着手] deps=['L-0007', 'L-0034', 'L-0188', 'L-0336'] 証明: ledger/proofs/L-0604.md
仮定: ['(Y, τ_Y) は Type 0 の M_3 空間（SPEC.md §2.6 / Proj.IsM3、Y = ∅ を許す）である。', 'G は [L-0007] の閉層化写像、g(m, x) := G({x}, m)（[L-0034]）とする。', '(b) では A_H(Y) = ∅ を仮定する。', '参照補題 [L-0007], [L-0034], [L-0188] は形式検証済み、[L-0336] は非形式検証済み（いずれも台帳ヘッダ上の未検証の前提: なし）。']
ℕ := {0, 1, 2, …} とし、位相空間は Type 0 のものとする。A_H(·) は [L-0188] の定義による。部分集合 S ⊆ Y が σ-離散であるとは、S が高々可算個の、部分空間位相で離散な集合の和であることをいう。また部分集合 N ⊆ Y が Y で疎（nowhere dense）であるとは int_Y(cl_Y(N)) = ∅ であることをいい、第一類（meager）であるとは高々可算個の疎集合の和であることをいう。(Y, τ_Y) を M_3 空間（SPEC.md §2.6 / Proj.IsM3、Y = ∅ を許す）、G を [L-0007] の閉層化写像、g(m, x) := G({x}, m)（[L-0034]）、および各 m ∈ ℕ に対し Ω_m := {y ∈ Y : ∀ x ∈ Y ∖ {y}, y ∉ g(m, x)}（[L-0336]）とおく。このとき次が成り立つ。(a) すべての m ∈ ℕ に対し、Ω_m は Y の閉集合かつ離散部分空間であり、Ω_m ⊆ Ω_{m+1} を満たす。(b) もし A_H(Y) = ∅ ならば、(i) Y は孤立点を持たず、(ii) Y の任意の離散部分空間 L ⊆ Y は Y で疎（int_Y(cl_Y(L)) = ∅）であり、(iii) Y の任意の σ-離散部分集合 S ⊆ Y は Y で第一類である。

## L-0605 [非形式検証済み/未着手] deps=['L-0002', 'L-0005', 'L-0007', 'L-0034', 'L-0188', 'L-0236', 'L-0266', 'L-0336', 'L-0338', 'L-0604'] 証明: ledger/proofs/L-0605.md
仮定: ['(Y, τ_Y) は Type 0 の M_3 空間（SPEC.md §2.6 / Proj.IsM3、Y = ∅ を許す）である。', '(c) では A_H(Y) = ∅（(iv) ではさらに Y ≠ ∅）を仮定する。', 'ZFC（選択公理 Classical.choice / 可算選択・従属選択および Zorn の補題）を仮定する。', '参照補題ヘッダ確認: [L-0002], [L-0005], [L-0007], [L-0034], [L-0188] は形式検証済み（未検証前提なし）。[L-0336], [L-0338], [L-0604] は非形式検証済み（未検証前提なし）。[L-0236] は非形式検証済み・前提つき合格（ヘッダ未検証前提: AC・Zorn の補題）。[L-0266] は非形式検証済み（ヘッダ未検証前提: [標準: 局所有限族の閉包保存性]、AC・従属選択）。']
ℕ := {0, 1, 2, …} とし、位相空間は Type 0 のものとする。A_H(·), K_H(·) は [L-0188] の定義により、T_s(Z) := {y ∈ Z : Z ∖ {y} の点列 (x_j)_{j ∈ ℕ} で y に収束するものがある} とし、σ-離散・疎・第一類は [L-0604] の定義による。(Y, τ_Y) を Type 0 の M_3 空間（SPEC.md §2.6 / Proj.IsM3、Y = ∅ を許す）とし、順序数 α < ω_1 に対する超限核 (K^{(α)})_{α < ω_1} を [L-0338] の通り K^{(0)} := K_H(Y)、K^{(α+1)} := T_s(K^{(α)})、K^{(λ)} := ⋂_{α < λ} K^{(α)}（λ < ω_1 極限）と定める。このとき次が成り立つ。(a)（開局所化）任意の開集合 O ∈ τ_Y（部分空間位相 τ_O を備え、[L-0005] より M_3）と任意の α < ω_1 に対し、部分空間 O において定めた超限核 K_O^{(α)} は K_O^{(α)} = O ∩ K^{(α)} を満たす。(b)（G_δ 内核の超限列）Type 0 の M_3 空間 Y に対し、減少超限列 (G_α)_{α < ω_1}（β ≤ α < ω_1 ⇒ G_α ⊆ G_β）が存在し、すべての α < ω_1 について次を満たす：(i) G_α は部分空間 K_H(Y) の G_δ 部分集合である；(ii) G_α ⊆ K^{(α)}；(iii) K_H(Y) ∖ G_α は Y で σ-離散である；(iv) G_{α+1} ⊆ T_s(G_α)。さらに、Y が M_1 空間でないならば、すべての α < ω_1 で G_α は σ-離散でない（とくに非可算・非空）。(c)（A_H(Y) = ∅ での構造制約）A_H(Y) = ∅ とする。このとき (b) の列 (G_α)_{α < ω_1} のすべての α < ω_1 に対し、(i) G_α は Y の G_δ 部分集合で、Y ∖ G_α および Y ∖ K^{(α)} は Y で σ-離散かつ第一類である；(ii) 任意の空でない開集合 O ∈ τ_Y に対し、O ∩ G_α および O ∩ K^{(α)} は Y（および O）で σ-離散でない（とくに非可算かつ非空）；(iii) G_α および K^{(α)} は Y で稠密である（とくに G_α は Y の稠密開集合の可算交わりである）；(iv) さらに Y ≠ ∅ ならば、G_α および K^{(α)} はそれぞれ部分空間としてそれ自身の中で第一類空間である。

## L-0007 [非形式検証済み/形式検証済み] deps=[] 証明: ledger/proofs/L-0007.md
仮定: ['$(X, \\tau)$ は $M_3$ 空間である（SPEC.md §2.6 / Proj.IsM3）。']
$(X, \tau)$ を $M_3$ 空間とする。このとき、各閉集合 $F \subseteq X$ と $n \in \mathbb{N}$ に開集合 $G(F, n) \in \tau$ を対応させる写像 $G$ が存在して、次をすべて満たす：(1) 各 $G(F, n)$ は開集合であり、$F \subseteq G(F, n+1) \subseteq G(F, n)$；(2) 閉集合 $F_1 \subseteq F_2$ に対し、任意の $n \in \mathbb{N}$ で $G(F_1, n) \subseteq G(F_2, n)$；(3) 任意の閉集合 $F$ に対し $F = \bigcap_{n \in \mathbb{N}} G(F, n) = \bigcap_{n \in \mathbb{N}} \overline{G(F, n)}$；(4) 任意の閉集合 $F \subseteq X$ と任意の $x \in X \setminus F$ に対し、ある $n \in \mathbb{N}$ が存在して $x \notin \overline{\bigcup_{y \in F} G(\{y\}, n)}$ が成り立つ（ここで $T_1$ 性より $\{y\}$ は閉集合である）。

## L-0013 [非形式検証済み/形式検証済み] deps=[] 証明: ledger/proofs/L-0013.md
仮定: ['$(X, \\tau)$ は $M_3$ 空間である（SPEC.md §2.6 / Proj.IsM3）。']
任意の $M_3$ 空間 $(X, \tau)$ は完全正規（すべての開集合が $F_\sigma$ 集合、すなわち閉集合の可算和であり、かつ正規空間）であり、さらに単調正規である。すなわち、互いに素な閉集合の組 $(A, B)$ に開集合 $H(A, B) \in \tau$ を割り当てる写像が存在して、(i) $A \subseteq H(A, B) \subseteq \overline{H(A, B)} \subseteq X \setminus B$、(ii) 閉集合の組 $(A, B), (A', B')$ が $A \cap B = \emptyset$, $A' \cap B' = \emptyset$, $A \subseteq A'$, $B' \subseteq B$ を満たせば $H(A, B) \subseteq H(A', B')$ が成り立つ。

## L-0024 [非形式検証済み/形式検証済み] deps=['L-0013'] 証明: ledger/proofs/L-0024.md
仮定: ['$(X, \\tau)$ は $M_3$ 空間（SPEC.md §2.6 / Proj.IsM3）である。', '$\\{F_\\alpha : \\alpha \\in A\\}$ は離散閉集合族であり、各 $\\alpha \\in A$ で $F_\\alpha \\subseteq W_\\alpha \\in \\tau$ である。']
任意の $M_3$ 空間 $(X, \tau)$ は集団正規（collectionwise normal）である。すなわち、添字付けられた任意の離散閉集合族 $\{F_\alpha : \alpha \in A\}$（各 $F_\alpha$ は閉集合であり、任意の $z \in X$ に対し $\{\alpha \in A : O_z \cap F_\alpha \neq \emptyset\}$ の濃度が $\le 1$ となる開近傍 $O_z \in \tau$ が存在する）と、各 $\alpha \in A$ で $F_\alpha \subseteq W_\alpha$ を満たす開集合族 $\{W_\alpha : \alpha \in A\}$ が与えられたとき、添字付けられた離散開集合族 $\{U_\alpha : \alpha \in A\}$（各 $U_\alpha \in \tau$ であり、任意の $z \in X$ に対し $\{\alpha \in A : O'_z \cap U_\alpha \neq \emptyset\}$ の濃度が $\le 1$ となる開近傍 $O'_z \in \tau$ が存在する）であって、すべての $\alpha \in A$ で $F_\alpha \subseteq U_\alpha \subseteq W_\alpha$ を満たすものが存在する。

## L-0025 [非形式検証済み/形式検証済み] deps=['L-0003', 'L-0013'] 証明: ledger/proofs/L-0025.md
仮定: ['$(X, \\tau)$ は $M_3$ 空間（SPEC.md §2.6 / Proj.IsM3）である。']
任意の $M_3$ 空間 $(X, \tau)$ について次が成り立つ：(a)（パラコンパクト性）任意の開被覆 $\mathcal{W} \subseteq \tau$（$\bigcup \mathcal{W} = X$）は、局所有限な開精密化 $\mathcal{O} \subseteq \tau$（$\bigcup \mathcal{O} = X$、各 $O \in \mathcal{O}$ に対しある $W \in \mathcal{W}$ で $O \subseteq W$、かつ任意の $z \in X$ に対し有限個の $O \in \mathcal{O}$ としか交わらない開近傍 $Q_z \in \tau$ が存在）を持つ；(b)（局所有限開拡大）添字付けられた局所有限な部分集合族 $\{D_\alpha : \alpha \in A\}$（任意の $z \in X$ に対し $\{\alpha \in A : P_z \cap D_\alpha \neq \emptyset\}$ が有限となる開近傍 $P_z \in \tau$ が存在）に対し、局所有限な開集合族 $\{W_\alpha : \alpha \in A\}$ であってすべての $\alpha \in A$ で $D_\alpha \subseteq W_\alpha$ を満たすものが存在する。

## L-0281 [非形式検証済み/形式検証済み] deps=['L-0006', 'L-0151', 'L-0178', 'L-0179', 'L-0184', 'L-0188', 'L-0192', 'L-0280'] 証明: ledger/proofs/L-0281.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\\emptyset$ を許す）である。']
$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）とし、$A_H(X)$、$K_H(X)=X\setminus A_H(X)$、$C_{\mathrm{CP}}(X)$ は `[L-0188]`、述語 $I_X(\cdot)$ は `[L-0178]`、残余核 $R_X(X)=X\setminus\bigcup\{W\in\tau:I_X(W)\}$ は `[L-0179]` の定義による。このとき次が成り立つ。
(1) この $X$ について、次の 3 条件は互いに同値である：`Proj.IsM1(X)`（`SPEC.md` §2.4）；$C_{\mathrm{CP}}(X)=X$；$K_H(X)=\emptyset$。
(2) $R_X(X)=\operatorname{cl}_X(K_H(X))$。
（(1) は、与えられた $M_3$ 空間について 3 条件の真偽が一致することを述べるだけで、全ての $M_3$ 空間でこれらが成り立つかどうかは主張しない。$M_1$ 空間は `[L-0006]` より $M_3$ 空間なので、(1) から、$M_1$ 空間の全ての点は単一 CP 開近傍基を持つ。）

## L-0002 [非形式検証済み/形式検証済み] deps=[] 証明: ledger/proofs/L-0002.md
仮定: ['$(X, \\tau)$ は $M_3$ 空間である（SPEC.md §2.6 / Proj.IsM3）。']
任意の位相空間 $(X, \tau)$ が $M_3$ 空間（すなわち $T_1$ 空間であり、かつ各開集合 $U \in \tau$ に開集合列 $\{S(U, n)\}_{n \in \mathbb{N}} \in \tau^{\mathbb{N}}$ を対応させる写像 $S$ で、(i) $U = \bigcup_{n \in \mathbb{N}} S(U, n) = \bigcup_{n \in \mathbb{N}} \overline{S(U, n)}$、(ii) $U \subseteq V \implies \forall n \in \mathbb{N},\ S(U, n) \subseteq S(V, n)$ を満たすものが存在する）であるならば、$(X, \tau)$ は $T_3$ 空間（すなわち $T_1$ 空間かつ正則空間）である。

## L-0005 [非形式検証済み/形式検証済み] deps=[] 証明: ledger/proofs/L-0005.md
仮定: ['$(X, \\tau)$ は $M_3$ 空間である（SPEC.md §2.6 / Proj.IsM3）。', '$Y \\subseteq X$ は部分空間位相 $\\tau_Y = \\{U \\cap Y : U \\in \\tau\\}$ を備える任意の部分集合である。']
任意の位相空間 $(X, \tau)$ が $M_3$ 空間であり、$Y \subseteq X$ が任意の部分集合であるとき、部分空間 $(Y, \tau_Y)$（ここで $\tau_Y := \{U \cap Y : U \in \tau\}$）も $M_3$ 空間である。

## L-0188 [非形式検証済み/形式検証済み] deps=['L-0004'] 証明: ledger/proofs/L-0188.md
仮定: ['$(X, \\tau)$ は $T_3$ 空間（`SPEC.md` §2.1、$X = \\emptyset$ を許す）である。', '$Y \\subseteq X$ は任意の部分集合であり、(1)(2) では $p \\in \\operatorname{int}_X(Y)$、(3) では $U \\in \\tau$ である。']
任意の位相空間 $(Z, \tau_Z)$ に対し、$A_H(Z) := \{a \in Z : \text{単一 CP 開族 } \mathcal{W}(a) \subseteq \tau_Z \text{ が存在し、} \forall W \in \mathcal{W}(a),\ a \in \operatorname{cl}_Z(W) \land \forall O \in \tau_Z,\ (a \in O \implies \exists W \in \mathcal{W}(a),\ W \subseteq O)\}$、$K_H(Z) := Z \setminus A_H(Z)$、$C_{\mathrm{CP}}(Z) := \{a \in Z : a \text{ は } Z \text{ で単一 CP 開近傍基を持つ}\}$、$E_{\neg\mathrm{CP}}(Z) := Z \setminus C_{\mathrm{CP}}(Z)$ と定める。いま $(X, \tau)$ を $T_3$ 空間（`SPEC.md` §2.1：$T_1$ かつ正則；$X = \emptyset$ を許す）、$Y \subseteq X$ を部分空間位相 $\tau_Y := \{O \cap Y : O \in \tau\}$ を備える任意の部分集合とし、点 $p \in \operatorname{int}_X(Y)$ とする。このとき次が成り立つ：
(1) $p \in A_H(X) \iff p \in A_H(Y)$（同値に $p \in K_H(X) \iff p \in K_H(Y)$）。
(2) $p \in C_{\mathrm{CP}}(X) \iff p \in C_{\mathrm{CP}}(Y)$（同値に $p \in E_{\neg\mathrm{CP}}(X) \iff p \in E_{\neg\mathrm{CP}}(Y)$）。
(3) とくに任意の開集合 $U \in \tau$（部分空間位相 $\tau_U$）に対して、$A_H(U) = A_H(X) \cap U$、$K_H(U) = K_H(X) \cap U$、$C_{\mathrm{CP}}(U) = C_{\mathrm{CP}}(X) \cap U$、および $E_{\neg\mathrm{CP}}(U) = E_{\neg\mathrm{CP}}(X) \cap U$ が成り立つ。

## X-0229 行き止まり
決定的（方向全体を閉じる）：`[L-0585]`(2) の Banach 分解を $M := L$（とくに `[L-0582]`(2) の開核 $U := H_q \cap W_B$）自身に適用した分解 $L = B_L \sqcup R_L$ において $B_L \neq \emptyset$（すなわち非距離化可能／非局所 $\mathcal{E}$ な Baire 開核が生じる場合 (i)）が成り立ちうるという想定は偽である。
反例/理由: 任意の空でない `Type 0` の $M_3$ 空間 $L$（$A_H(L) = \emptyset$）における任意の分解 $L = B_L \sqcup R_L$（$B_L \in \tau_L$ かつ $\operatorname{int}_L(\operatorname{cl}_L(B_L)) = \emptyset$）。

## X-0230 行き止まり
決定的（方向全体を閉じる）：`[L-0582]`(1) の非入れ子列 $A := \{a_n : n \in \mathbb{N}\}$ から $q \in \operatorname{cl}_Y(A)$ を得て矛盾を導く路線は、常に $q \notin \operatorname{cl}_Y(A) = A$ であるため偽である。
反例/理由: `[L-0582]`(1) の任意の仮定と witness $(q, \mathcal{S}_q)$・非入れ子列 $A = \{a_n : n \in \mathbb{N}\}$。

## X-0237 行き止まり
個別の例: 商空間 Y := (2^ω ⊔ S_2) / (0^ω ~ ∞)（2^ω = {0, 1}^ℕ、0^ω は全 0 列、S_2 は [L-0018] の Arens 空間、q_1 : 2^ω → Y, q_2 : S_2 → Y）上で R51-P1/D-L5(b) ステップ 3 のように定義した層化写像 S_Y(U, n) について、z ∈ (2^ω ∖ {0^ω}) ∩ S_Y(U, n) ならば基本円筒 [z|_n] ⊆ q_1^{-1}(S_Y(U, n)) が成り立つ。
反例/理由: U := Y ∖ {x_1} ∈ τ_Y（T_1 性より開）、n := 1、z := 010^ω ∈ 2^ω ∖ {0^ω}、w := 0^ω ∈ [z|_1] = [0^1]。[z|_1] = [0^1] ⊆ U_1 = 2^ω かつ ∞ ∈ U_2 より z ∈ S_Y(U, 1) だが、i = 1 ≥ 1 かつ x_1 ∉ U_2 より p ∉ S_Y(U, 1) ゆえ w = 0^ω ∉ q_1^{-1}(S_Y(U, 1))。

## X-0239 行き止まり
方法の限界: M_3 空間 Y の点 p ∈ T_s(Y) ∩ A_H(Y)（さらには Proj.IsM1(Y)）に対しては、ある閉層化写像 G（[L-0007]）、ある k ∈ ℕ、および無限個の m ∈ ℕ について [L-0603] の後退 g-球が int_Y(cl_Y(V_m^{(k)}(p))) ≠ ∅ を満たす。
反例/理由: Arens 空間 S_2（[L-0018]）の点 p = ∞。[L-0018](2)(3) および [L-0281](1) より Proj.IsM3(S_2) ∧ Proj.IsM1(S_2) ∧ ∞ ∈ T_s(S_2) ∩ A_H(S_2) だが、S_2 のいかなる閉層化写像 G を選んでも、すべての k ∈ ℕ と十分大きいすべての m ∈ ℕ について int_{S_2}(cl_{S_2}(V_m^{(k)}(∞))) = ∅ である（R51-P1/D-L5(c)）。

