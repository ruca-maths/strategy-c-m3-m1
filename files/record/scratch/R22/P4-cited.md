## L-0002 [非形式検証済み/形式検証済み] 証明: ledger/proofs/L-0002.md
仮定: ['$(X, \\tau)$ は $M_3$ 空間である（SPEC.md §2.6 / Proj.IsM3）。']
任意の位相空間 $(X, \tau)$ が $M_3$ 空間（すなわち $T_1$ 空間であり、かつ各開集合 $U \in \tau$ に開集合列 $\{S(U, n)\}_{n \in \mathbb{N}} \in \tau^{\mathbb{N}}$ を対応させる写像 $S$ で、(i) $U = \bigcup_{n \in \mathbb{N}} S(U, n) = \bigcup_{n \in \mathbb{N}} \overline{S(U, n)}$、(ii) $U \subseteq V \implies \forall n \in \mathbb{N},\ S(U, n) \subseteq S(V, n)$ を満たすものが存在する）であるならば、$(X, \tau)$ は $T_3$ 空間（すなわち $T_1$ 空間かつ正則空間）である。

## L-0005 [非形式検証済み/形式検証済み] 証明: ledger/proofs/L-0005.md
仮定: ['$(X, \\tau)$ は $M_3$ 空間である（SPEC.md §2.6 / Proj.IsM3）。', '$Y \\subseteq X$ は部分空間位相 $\\tau_Y = \\{U \\cap Y : U \\in \\tau\\}$ を備える任意の部分集合である。']
任意の位相空間 $(X, \tau)$ が $M_3$ 空間であり、$Y \subseteq X$ が任意の部分集合であるとき、部分空間 $(Y, \tau_Y)$（ここで $\tau_Y := \{U \cap Y : U \in \tau\}$）も $M_3$ 空間である。

## L-0007 [非形式検証済み/形式検証済み] 証明: ledger/proofs/L-0007.md
仮定: ['$(X, \\tau)$ は $M_3$ 空間である（SPEC.md §2.6 / Proj.IsM3）。']
$(X, \tau)$ を $M_3$ 空間とする。このとき、各閉集合 $F \subseteq X$ と $n \in \mathbb{N}$ に開集合 $G(F, n) \in \tau$ を対応させる写像 $G$ が存在して、次をすべて満たす：(1) 各 $G(F, n)$ は開集合であり、$F \subseteq G(F, n+1) \subseteq G(F, n)$；(2) 閉集合 $F_1 \subseteq F_2$ に対し、任意の $n \in \mathbb{N}$ で $G(F_1, n) \subseteq G(F_2, n)$；(3) 任意の閉集合 $F$ に対し $F = \bigcap_{n \in \mathbb{N}} G(F, n) = \bigcap_{n \in \mathbb{N}} \overline{G(F, n)}$；(4) 任意の閉集合 $F \subseteq X$ と任意の $x \in X \setminus F$ に対し、ある $n \in \mathbb{N}$ が存在して $x \notin \overline{\bigcup_{y \in F} G(\{y\}, n)}$ が成り立つ（ここで $T_1$ 性より $\{y\}$ は閉集合である）。

## L-0178 [非形式検証済み/未着手] 証明: ledger/proofs/L-0178.md
仮定: ['`(X, τ)` は `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）である（`X = ∅` を許す）。']
`(X, τ)` を `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）とする。部分集合 `A ⊆ X` に対し、述語 `I(A)` を「`X` の `σ`-閉包保存（`σ`-CP）開集合族 `ℬ = ⋃_{n ∈ ℕ} ℬ_n ⊆ τ` が存在して、任意の `x ∈ A` と任意の開集合 `U ∈ τ`（`x ∈ U`）に対してある `B ∈ ℬ` が存在し `x ∈ B ⊆ U` を満たすこと」と定義する。このとき次が成り立つ：(1)（部分集合への遺伝）`A' ⊆ A ⊆ X` かつ `I(A)` ならば `I(A')`（また `I(∅)` は常に成り立つ）；(2)（可算和の保存）部分集合列 `{A_k}_{k ∈ ℕ}` のすべての `k ∈ ℕ` で `I(A_k)` が成り立つならば `I(⋃_{k ∈ ℕ} A_k)`；(3)（局所有限和の保存）添字集合 `Λ` に対する部分集合族 `{A_λ : λ ∈ Λ}` が `X` で局所有限（任意の `z ∈ X` に対し `{λ ∈ Λ : P_z ∩ A_λ ≠ ∅}` が有限となる開近傍 `P_z ∈ τ` が存在）であり、すべての `λ ∈ Λ` で `I(A_λ)` が成り立つならば `I(⋃_{λ ∈ Λ} A_λ)`；(4)（相対開被覆による局所化）`A ⊆ X` に対し、`A` の相対開集合（部分空間位相 `τ_A` の開集合）からなる被覆 `𝒱`（`⋃ 𝒱 = A`）のすべての元 `V ∈ 𝒱` が `I(V)` を満たすならば `I(A)` が成り立つ。

## L-0179 [非形式検証済み/未着手] 証明: ledger/proofs/L-0179.md
仮定: ['`(X, τ)` は `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）である（`X = ∅` を許す）。']
`(X, τ)` を `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）とし、`E_{¬CP} := {x ∈ X : x は X において閉包保存（CP）な開近傍基を持たない}` とおく。また部分集合 `A ⊆ X` に対する述語 `I(A)` を「`X` の `σ`-CP 開族 `ℬ = ⋃_{n ∈ ℕ} ℬ_n ⊆ τ` が存在し、任意の `x ∈ A` と開集合 `U ∈ τ`（`x ∈ U`）に対しある `B ∈ ℬ` で `x ∈ B ⊆ U` を満たすこと」（`[L-0178]`）と定義する。このとき次が成り立つ：(1) `I(X ∖ cl_X(E_{¬CP}))` が成り立つ。(2) 任意の部分集合 `A ⊆ X` に対し、`A` において相対閉な部分集合 `R(A) ⊆ A`（具体的には `R(A) := A ∖ ⋃ {W ⊆ A : W は A で相対開かつ I(W)}`）が存在して、`I(A ∖ R(A))` が成り立ち、かつ `R(A)` の任意の空でない相対開部分集合 `V ⊆ R(A)` に対して `I(V)` は偽である。(3) 任意の部分集合 `A ⊆ X` に対し `I(A) ⇔ R(A) = ∅` が成り立つ。さらに `R(X)` は `X` の閉集合であり `R(X) ⊆ cl_X(E_{¬CP})` を満たす。

## L-0184 [非形式検証済み/未着手] 証明: ledger/proofs/L-0184.md
仮定: ['`(X, τ)` は `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）である（`X = ∅` を許す）。']
`(X, τ)` を `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）とし、`A_H := {a ∈ X : 単一 CP 開族 𝒲(a) ⊆ τ が存在し、∀ W ∈ 𝒲(a), a ∈ cl_X(W) かつ ∀ O ∈ τ, (a ∈ O ⇒ ∃ W ∈ 𝒲(a), W ⊆ O)}`、`K_H := X ∖ A_H`、`C_{CP} := {a ∈ X : a は X において単一 CP 開近傍基を持つ}`、`E_{¬CP} := X ∖ C_{CP}` とおく。このとき次が成り立つ：(1) `int_X(A_H) ⊆ C_{CP} ⊆ A_H` および同値に `K_H ⊆ E_{¬CP} ⊆ cl_X(K_H)` が成り立つ（したがって `cl_X(E_{¬CP}) = cl_X(K_H)` かつ `int_X(A_H) = int_X(C_{CP}) = X ∖ cl_X(K_H)`）。(2) 任意の閉集合 `F ⊆ X` と任意の点 `p ∈ K_H ∩ F` に対し、`p` が部分空間 `F` で非孤立点（すなわち `p ∈ cl_X(F ∖ {p})`）ならば、`p ∈ cl_X((K_H ∩ F) ∖ {p})` が成り立つ。(3) とくに `K_H` は孤立点を持たない（任意の `p ∈ K_H` で `p ∈ cl_X(K_H ∖ {p})`）。(4) `A_H` は `X` において列閉（sequentially closed）である（すなわち `A_H` 内の点列 `(a_n)_{n ∈ ℕ}` が `p ∈ X` に収束すれば `p ∈ A_H` であり、同値に `K_H` の点に収束する `X` の点列は最終的に `K_H` に属する）。

## L-0188 [非形式検証済み/形式検証済み] 証明: ledger/proofs/L-0188.md
仮定: ['$(X, \\tau)$ は $T_3$ 空間（`SPEC.md` §2.1、$X = \\emptyset$ を許す）である。', '$Y \\subseteq X$ は任意の部分集合であり、(1)(2) では $p \\in \\operatorname{int}_X(Y)$、(3) では $U \\in \\tau$ である。']
任意の位相空間 $(Z, \tau_Z)$ に対し、$A_H(Z) := \{a \in Z : \text{単一 CP 開族 } \mathcal{W}(a) \subseteq \tau_Z \text{ が存在し、} \forall W \in \mathcal{W}(a),\ a \in \operatorname{cl}_Z(W) \land \forall O \in \tau_Z,\ (a \in O \implies \exists W \in \mathcal{W}(a),\ W \subseteq O)\}$、$K_H(Z) := Z \setminus A_H(Z)$、$C_{\mathrm{CP}}(Z) := \{a \in Z : a \text{ は } Z \text{ で単一 CP 開近傍基を持つ}\}$、$E_{\neg\mathrm{CP}}(Z) := Z \setminus C_{\mathrm{CP}}(Z)$ と定める。いま $(X, \tau)$ を $T_3$ 空間（`SPEC.md` §2.1：$T_1$ かつ正則；$X = \emptyset$ を許す）、$Y \subseteq X$ を部分空間位相 $\tau_Y := \{O \cap Y : O \in \tau\}$ を備える任意の部分集合とし、点 $p \in \operatorname{int}_X(Y)$ とする。このとき次が成り立つ：
(1) $p \in A_H(X) \iff p \in A_H(Y)$（同値に $p \in K_H(X) \iff p \in K_H(Y)$）。
(2) $p \in C_{\mathrm{CP}}(X) \iff p \in C_{\mathrm{CP}}(Y)$（同値に $p \in E_{\neg\mathrm{CP}}(X) \iff p \in E_{\neg\mathrm{CP}}(Y)$）。
(3) とくに任意の開集合 $U \in \tau$（部分空間位相 $\tau_U$）に対して、$A_H(U) = A_H(X) \cap U$、$K_H(U) = K_H(X) \cap U$、$C_{\mathrm{CP}}(U) = C_{\mathrm{CP}}(X) \cap U$、および $E_{\neg\mathrm{CP}}(U) = E_{\neg\mathrm{CP}}(X) \cap U$ が成り立つ。

## L-0189 [非形式検証済み/未着手] 証明: ledger/proofs/L-0189.md
仮定: ['$(X, \\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X = \\emptyset$ を許す）である。', '$Y \\in \\tau$ は開部分空間である。']
$(X, \tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X = \emptyset$ を許す）、$Y \in \tau$ を任意の開部分空間（部分空間位相 $\tau_Y := \{U \cap Y : U \in \tau\} = \{U \in \tau : U \subseteq Y\}$ を備え、`[L-0005]` より $M_3$ 空間）とする。空間 $Z \in \{X, Y\}$ に対し、部分集合 $A \subseteq Z$ の述語 $I_Z(A)$ を「$Z$ の $\sigma$-CP 開族 $\mathcal{B} = \bigcup_{n \in \mathbb{N}} \mathcal{B}_n \subseteq \tau_Z$ が存在し、任意の $x \in A$ と開集合 $U \in \tau_Z$（$x \in U$）に対しある $B \in \mathcal{B}$ で $x \in B \subseteq U$ を満たすこと」（`[L-0178]`）、残余核 $R_Z(Z) := Z \setminus \bigcup \{W \in \tau_Z : I_Z(W)\}$（`[L-0179]`）と定める。このとき次が成り立つ：
(1) 任意の部分集合 $A \subseteq Y$ に対して $I_X(A) \iff I_Y(A)$ が成り立つ。
(2) $R_Y(Y) = R_X(X) \cap Y$ が成り立つ。

## L-0216 [非形式検証済み/形式検証済み] 証明: ledger/proofs/L-0216.md
仮定: ['$(X, \\tau)$ は $M_1$ 空間（`SPEC.md` §2.4 / `Proj.IsM1`、$X = \\emptyset$ を許す）である。']
$(X, \tau)$ を $M_1$ 空間（`SPEC.md` §2.4 / `Proj.IsM1`、$X = \emptyset$ を許す、$\mathbb{N} := \{0, 1, 2, \dots\}$）とし、$$Z_0(X) := \{x \in X : \forall O \in \tau,\ (x \in O \implies \exists H \subseteq X,\ H \in \tau \land (X \setminus H) \in \tau \land x \in H \subseteq O)\},$$ $$C_{\mathrm{CP}}(X) := \{a \in X : \exists\,\text{単一 CP 開族 } \mathcal{U} \subseteq \tau,\ (\forall U \in \mathcal{U},\ a \in U) \land (\forall O \in \tau,\ (a \in O \implies \exists U \in \mathcal{U},\ U \subseteq O))\},$$ $$A_H(X) := \{a \in X : \exists\,\text{単一 CP 開族 } \mathcal{W} \subseteq \tau,\ (\forall W \in \mathcal{W},\ a \in \operatorname{cl}_X(W)) \land (\forall O \in \tau,\ (a \in O \implies \exists W \in \mathcal{W},\ W \subseteq O))\},$$ $E_{\neg\mathrm{CP}}(X) := X \setminus C_{\mathrm{CP}}(X)$、$K_H(X) := X \setminus A_H(X)$ と定める（単一 CP 族とは任意の部分族 $\mathcal{S}$ で $\operatorname{cl}_X(\bigcup \mathcal{S}) = \bigcup_{A \in \mathcal{S}} \operatorname{cl}_X(A)$ を満たす族であり、$\sigma$-CP 族とは単一 CP 族の $\mathbb{N}$-添字列の和である）。このとき $Z_0(X) \subseteq C_{\mathrm{CP}}(X) \subseteq A_H(X)$ が成り立つ（したがって $Z_0(X) \cap E_{\neg\mathrm{CP}}(X) = Z_0(X) \cap K_H(X) = \emptyset$）。とくに、任意の $0$ 次元 $M_1$ 空間（$Z_0(X) = X$）および（`[L-0021]` により）任意の可算 $M_3$ 空間は $C_{\mathrm{CP}}(X) = A_H(X) = X$ を満たす（なお前半 $Z_0(X) \subseteq C_{\mathrm{CP}}(X)$ は形式検証済み補題 `[L-0002]`, `[L-0006]`, `[L-0007]` のみから `[L-0146]`・`[L-0203]` を経由せず直接証明される）。

## L-0217 [非形式検証済み/未着手] 証明: ledger/proofs/L-0217.md
仮定: []
宇宙レベル `Type 0` の位相空間に対する次の 2 命題：
- 命題 (i)：$\forall (X : \mathrm{Type}_0)\ \forall (\tau : \mathrm{TopologicalSpace}\ X),\ \mathrm{Proj.IsM1}(X, \tau) \to C_{\mathrm{CP}}(X) = X$；
- 命題 (ii)：$\forall (X : \mathrm{Type}_0)\ \forall (\tau : \mathrm{TopologicalSpace}\ X),\ X \neq \emptyset \land \mathrm{Proj.IsM1}(X, \tau) \to A_H(X) \neq \emptyset$
（ここで $C_{\mathrm{CP}}(X) := \{a \in X : \exists\,\text{単一 CP 開族 } \mathcal{U} \subseteq \tau,\ (\forall U \in \mathcal{U},\ a \in U) \land (\forall O \in \tau,\ (a \in O \implies \exists U \in \mathcal{U},\ U \subseteq O))\}$、$A_H(X) := \{a \in X : \exists\,\text{単一 CP 開族 } \mathcal{W} \subseteq \tau,\ (\forall W \in \mathcal{W},\ a \in \operatorname{cl}_X(W)) \land (\forall O \in \tau,\ (a \in O \implies \exists W \in \mathcal{W},\ W \subseteq O))\}$、$K_H(X) := X \setminus A_H(X)$）について、次が成り立つ：
1. (i) $\implies$ (ii)；
2. (i) $\iff \forall (X : \mathrm{Type}_0)\ \forall \tau,\ (\mathrm{Proj.IsM3}(X, \tau) \to (\mathrm{Proj.IsM1}(X, \tau) \iff C_{\mathrm{CP}}(X) = X))$；
3. (ii) $\iff \forall (X : \mathrm{Type}_0)\ \forall \tau,\ (\mathrm{Proj.IsM1}(X, \tau) \to \operatorname{cl}_X(A_H(X)) = X)$（後者は $\operatorname{int}_X(K_H(X)) = \emptyset$ と同値）。

## L-0236 [非形式検証済み/未着手] 証明: ledger/proofs/L-0236.md
仮定: ['$(X, \\tau)$ は任意の $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X = \\emptyset$ を許す）である。', '(1) では $X \\neq \\emptyset \\land A_H(X) = \\emptyset$、(2) では非第一類性、(3) では均質性を仮定する。']
疎閉集合・第一類集合・第一類空間・非第一類空間・Baire 空間は `[L-0232]` の通りとし、$A_H(X), K_H(X), C_{\mathrm{CP}}(X), E_{\neg\mathrm{CP}}(X)$ は `[L-0184]` の通りとする。$(X, \tau)$ を任意の $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X = \emptyset$ を許す）とする。このとき：
1. （クラス (A) 空間は第一類）もし $X \neq \emptyset$ かつ $A_H(X) = \emptyset$（すなわち $K_H(X) = E_{\neg\mathrm{CP}}(X) = X$ かつ $C_{\mathrm{CP}}(X) = \emptyset$）であるならば、$(X, \tau)$ は $X$ において第一類（痩）空間である。したがって、非第一類（とくに空でない Baire）かつ $A_H(X) = \emptyset$ である $M_3$ 空間は存在しない。
2. （Baire 開部分空間への局所還元）もし $(X, \tau)$ が非第一類空間（したがって $X \neq \emptyset$）ならば、空でない開集合 $G \in \tau$（`[L-0235]` の $G(X)$）が存在して、$(G, \tau_G)$ は空でない Baire $M_3$ 空間であり、かつ $C_{\mathrm{CP}}(X) \cap G$ および $A_H(X) \cap G$ は $G$ の稠密 $G_\delta$ 部分集合（$X$ でも $G_\delta$ 集合）を含み、$G$ で稠密かつ補第一類（とくに非空・非第一類）である。
3. （均質 $M_3$ 空間の排他的二分法）もし $(X, \tau)$ が均質（任意の $x, y \in X$ に対し $h(x) = y$ なる自己同相 $h : X \to X$ が存在）ならば、次のいずれか一方のみが成り立つ：(a) $(X, \tau)$ は第一類空間である（$X = \emptyset$ は (a) に属し `Proj.IsM1(∅)`）；(b) $(X, \tau)$ は空でない Baire 空間であり、$C_{\mathrm{CP}}(X) = A_H(X) = X$ かつ `Proj.IsM1(X)` である。

## L-0273 [非形式検証済み/未着手] 証明: ledger/proofs/L-0273.md
仮定: ['(1) では $(X,\\tau)$ は $M_1$ でない $M_3$ 空間である。(2) は仮定のない同値である。(3) では、$M_1$ でない $M_3$ 空間が存在すると仮定する。']
空間 $Z$ に対し、$A_H(Z)$、$K_H(Z)=Z\setminus A_H(Z)$ は `[L-0188]` の定義、$R_Z(Z)$ は `[L-0189]` の定義による。$F_\sigma$-距離化可能（部分空間として距離化可能な閉集合の可算和であること）は L-0265、$\sigma$-離散（高々可算個の離散部分空間の和であること）は L-0266 の定義による。空でない $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）$Y$ について、次の条件 (N) を考える。
(N) `¬Proj.IsM1(Y)`、$\operatorname{cl}_Y(K_H(Y))=Y$、かつ $Y$ の全ての空でない開集合 $O$ について、部分空間 $O$ は $F_\sigma$-距離化可能でなく、$K_H(Y)\cap O$ は $\sigma$-離散でない（とくに非可算である）。
このとき次が成り立つ。
(1) $(X,\tau)$ が $M_1$ でない $M_3$ 空間ならば、部分空間 $Y:=\operatorname{cl}_X(K_H(X))$ は空でない $M_3$ 空間で (N) を満たす。
(2) $M_1$ でない $M_3$ 空間が存在することと、(N) を満たす空でない $M_3$ 空間が存在することは同値である。
(3) $M_1$ でない $M_3$ 空間が存在するならば、(N) を満たす空でない $M_3$ 空間 $Y$ で、次の (i) または (ii) を満たすものが存在する。(i) $A_H(Y)=\emptyset$。(ii) $\emptyset\neq R_Y(Y)\subseteq\operatorname{cl}_Y(A_H(Y))$。
(N) を満たす空間が存在するかどうかは主張しない。

## L-0274 [非形式検証済み/未着手] 証明: ledger/proofs/L-0274.md
仮定: ['$(Z,\\tau_Z)$ は $M_2$ 空間（`SPEC.md` §2.5）、$F\\subseteq Z$ は、$Z\\setminus F$ の全点が $Z$ の孤立点である閉集合である（$Z=\\emptyset$、$F=\\emptyset$、$F=Z$ を許す）。', '(3) の後半では、$\\mathcal B=\\bigcup_{n\\in\\mathbb N}\\mathcal B_n$ は $F$ の全点の局所開基をなす、$Z$ の単一 CP 開族の列である。', '(4) ではさらに $Z_0(F)=F$ であり、$E=\\operatorname{cl}_F(\\bigcup_nL_F^{\\mathrm{ess}}(\\mathcal B_n))$ の各点 $p$ が、$\\sigma$-局所有限な開基を持つ相対開近傍 $O_p\\in\\tau_E$ を持つ。']
以下 $\mathbb N:=\{0,1,2,\dots\}$ とし、単一 CP 族・$\sigma$-CP 族・$A_H,K_H,C_{\mathrm{CP}},E_{\neg\mathrm{CP}}$ は `[L-0184]`、$I_F(\cdot)$ は `[L-0178]`、$R_F(F)$ は `[L-0179]`、$Z_0(F)$ は `[L-0216]` の通りに定める。$(Z,\tau_Z)$ を $M_2$ 空間（`SPEC.md` §2.5。`[L-0127]`(1) より $M_3$ 空間でもある。`[L-0006]` と `[L-0146]` より $M_1$ 空間は $M_2$ 空間なので、特別な場合として $M_1$ 空間を含む。$M_2$ 空間が $M_1$ 空間であるとは主張していない）とし、$F\subseteq Z$ を、$Z\setminus F$ の全ての点が $Z$ の孤立点である閉集合とする（$Z=\emptyset$、$F=\emptyset$、$F=Z$ を許す）。`[L-0037]` により写像 $\kappa:\tau_F\to\tau_Z$ を固定する（$\kappa(V)\cap F=V$、$V_1\cap V_2=\emptyset\Rightarrow\kappa(V_1)\cap\kappa(V_2)=\emptyset$、$V_1\subseteq V_2\Rightarrow\kappa(V_1)\subseteq\kappa(V_2)$）。各 $B\in\tau_Z$ に対し $B^\#\in\tau_Z$ を、$B\cap F=\emptyset$ なら $\emptyset$、$B\cap F\neq\emptyset$ なら $B\cap\kappa(B\cap F)$ と定める。$\mathcal B\subseteq\tau_Z$ に対し $\mathcal B^\#:=\{B^\#:B\in\mathcal B\}$、$\mathcal B|_F:=\{B\cap F:B\in\mathcal B\}$ とおき、漏出集合を $\operatorname{Leak}_F(\mathcal B):=\bigcup_{B\in\mathcal B}\bigl((\operatorname{cl}_Z(B)\cap F)\setminus\operatorname{cl}_F(B\cap F)\bigr)$、本質的漏出集合を $L_F^{\mathrm{ess}}(\mathcal B):=\bigcup_{\mathcal S\subseteq\mathcal B}\bigl(\operatorname{cl}_F(\bigcup_{B\in\mathcal S}(B\cap F))\setminus\bigcup_{B\in\mathcal S}\operatorname{cl}_F(B\cap F)\bigr)$ とする。このとき次が成り立つ。
(1)（境界保存性）全ての $B\in\tau_Z$ に対し $B^\#\in\tau_Z$、$B^\#\subseteq B$、$B^\#\cap F=B\cap F$、$\operatorname{cl}_Z(B^\#)\cap F=\operatorname{cl}_F(B^\#\cap F)$。
(2)（収縮の CP 性）任意の $\mathcal B\subseteq\tau_Z$ に対し、次の 3 条件は同値である：$\mathcal B^\#$ が $Z$ で単一 CP 開族である；$\mathcal B|_F$ が $F$ で単一 CP 開族である；$L_F^{\mathrm{ess}}(\mathcal B)=\emptyset$。
(3)（漏出の包含と残余核）任意の単一 CP 開族 $\mathcal B_n\subseteq\tau_Z$ に対し $L_F^{\mathrm{ess}}(\mathcal B_n)\subseteq\operatorname{Leak}_F(\mathcal B_n)\subseteq F$。さらに、$\mathcal B=\bigcup_{n\in\mathbb N}\mathcal B_n\subseteq\tau_Z$（各 $\mathcal B_n$ は $Z$ の単一 CP 開族）が $F$ の全点の局所開基をなす（$\forall x\in F,\ \forall U\in\tau_Z,\ (x\in U\Rightarrow\exists n\in\mathbb N,\ \exists B\in\mathcal B_n,\ x\in B\subseteq U)$）とし、$E:=\operatorname{cl}_F(\bigcup_{n\in\mathbb N}L_F^{\mathrm{ess}}(\mathcal B_n))\subseteq F$ とおくならば、$I_F(F\setminus E)$ が成り立ち $R_F(F)\subseteq E$ である。$E=\emptyset$ の場合には、`Proj.IsM1(F)` が成り立ち、$\mathcal O_n:=\mathcal B_n^\#$ が `[L-0139]`(2)(iv) の条件（各 $\mathcal O_n$ が $Z$ の単一 CP 開族で境界保存 $\operatorname{cl}_Z(O)\cap F\subseteq\operatorname{cl}_F(O\cap F)$ を満たし、$\bigcup_n\mathcal O_n$ が $F$ の全点の局所開基をなす）を満たす。
(4)（零次元の $F$ で漏出が局所距離化可能な場合）(3) の設定で、さらに $Z_0(F)=F$ であり、かつ $E$ が局所的に $\sigma$-局所有限開基を持つ（すなわち $\forall p\in E,\ \exists O_p\in\tau_E,\ p\in O_p$ で、部分空間 $(O_p,\tau_{O_p})$ が $\sigma$-局所有限な開基を持つ）ならば、`Proj.IsM1(F)`、$C_{\mathrm{CP}}(F)=F$、および `[L-0139]`(2)(iv) が成り立つ。

