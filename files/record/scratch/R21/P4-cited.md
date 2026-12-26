## L-0002 [非形式検証済み/形式検証済み] 証明: ledger/proofs/L-0002.md
仮定: ['$(X, \\tau)$ は $M_3$ 空間である（SPEC.md §2.6 / Proj.IsM3）。']
任意の位相空間 $(X, \tau)$ が $M_3$ 空間（すなわち $T_1$ 空間であり、かつ各開集合 $U \in \tau$ に開集合列 $\{S(U, n)\}_{n \in \mathbb{N}} \in \tau^{\mathbb{N}}$ を対応させる写像 $S$ で、(i) $U = \bigcup_{n \in \mathbb{N}} S(U, n) = \bigcup_{n \in \mathbb{N}} \overline{S(U, n)}$、(ii) $U \subseteq V \implies \forall n \in \mathbb{N},\ S(U, n) \subseteq S(V, n)$ を満たすものが存在する）であるならば、$(X, \tau)$ は $T_3$ 空間（すなわち $T_1$ 空間かつ正則空間）である。

## L-0005 [非形式検証済み/形式検証済み] 証明: ledger/proofs/L-0005.md
仮定: ['$(X, \\tau)$ は $M_3$ 空間である（SPEC.md §2.6 / Proj.IsM3）。', '$Y \\subseteq X$ は部分空間位相 $\\tau_Y = \\{U \\cap Y : U \\in \\tau\\}$ を備える任意の部分集合である。']
任意の位相空間 $(X, \tau)$ が $M_3$ 空間であり、$Y \subseteq X$ が任意の部分集合であるとき、部分空間 $(Y, \tau_Y)$（ここで $\tau_Y := \{U \cap Y : U \in \tau\}$）も $M_3$ 空間である。

## L-0007 [非形式検証済み/形式検証済み] 証明: ledger/proofs/L-0007.md
仮定: ['$(X, \\tau)$ は $M_3$ 空間である（SPEC.md §2.6 / Proj.IsM3）。']
$(X, \tau)$ を $M_3$ 空間とする。このとき、各閉集合 $F \subseteq X$ と $n \in \mathbb{N}$ に開集合 $G(F, n) \in \tau$ を対応させる写像 $G$ が存在して、次をすべて満たす：(1) 各 $G(F, n)$ は開集合であり、$F \subseteq G(F, n+1) \subseteq G(F, n)$；(2) 閉集合 $F_1 \subseteq F_2$ に対し、任意の $n \in \mathbb{N}$ で $G(F_1, n) \subseteq G(F_2, n)$；(3) 任意の閉集合 $F$ に対し $F = \bigcap_{n \in \mathbb{N}} G(F, n) = \bigcap_{n \in \mathbb{N}} \overline{G(F, n)}$；(4) 任意の閉集合 $F \subseteq X$ と任意の $x \in X \setminus F$ に対し、ある $n \in \mathbb{N}$ が存在して $x \notin \overline{\bigcup_{y \in F} G(\{y\}, n)}$ が成り立つ（ここで $T_1$ 性より $\{y\}$ は閉集合である）。

## L-0013 [非形式検証済み/形式検証済み] 証明: ledger/proofs/L-0013.md
仮定: ['$(X, \\tau)$ は $M_3$ 空間である（SPEC.md §2.6 / Proj.IsM3）。']
任意の $M_3$ 空間 $(X, \tau)$ は完全正規（すべての開集合が $F_\sigma$ 集合、すなわち閉集合の可算和であり、かつ正規空間）であり、さらに単調正規である。すなわち、互いに素な閉集合の組 $(A, B)$ に開集合 $H(A, B) \in \tau$ を割り当てる写像が存在して、(i) $A \subseteq H(A, B) \subseteq \overline{H(A, B)} \subseteq X \setminus B$、(ii) 閉集合の組 $(A, B), (A', B')$ が $A \cap B = \emptyset$, $A' \cap B' = \emptyset$, $A \subseteq A'$, $B' \subseteq B$ を満たせば $H(A, B) \subseteq H(A', B')$ が成り立つ。

## L-0037 [非形式検証済み/形式検証済み] 証明: ledger/proofs/L-0037.md
仮定: ['$(X, \\tau)$ は `Proj.IsM3` を満たす空間であり、$F \\subseteq X$ は閉部分集合である。']
$M_3$ 空間 $(X, \tau)$（`Proj.IsM3`）の任意の閉部分集合 $F \subseteq X$（部分空間位相 $\tau_F := \{U \cap F : U \in \tau\}$）に対し、写像 $\kappa : \tau_F \to \tau$ が存在して次を満たす：(1) $\forall V \in \tau_F,\ \kappa(V) \cap F = V$；(2) $\forall V_1, V_2 \in \tau_F,\ (V_1 \cap V_2 = \emptyset \implies \kappa(V_1) \cap \kappa(V_2) = \emptyset)$；(3) $\forall V_1, V_2 \in \tau_F,\ (V_1 \subseteq V_2 \implies \kappa(V_1) \subseteq \kappa(V_2))$。

## L-0109 [非形式検証済み/未着手] 証明: ledger/proofs/L-0109.md
仮定: ['各位相空間は `Type 0`（または任意の固定された宇宙）に属し、$M_1, M_2$ は `SPEC.md` §2.4, §2.5 に従う。']
ZFC において、次の 3 命題は互いに同値である：
- (i) すべての $M_2$ 空間は $M_1$ 空間（`Proj.IsM1`）である；
- (ii) すべての $M_1$ 空間 $(Z, \tau_Z)$ とすべての閉部分空間 $F \subseteq Z$ に対し、$(F, \tau_F)$ は $M_1$ 空間である；
- (iii) すべての $M_1$ 空間 $(Z, \tau_Z)$ と、$Z \setminus F$ のすべての点が $Z$ の孤立点となるすべての疎閉部分空間 $F \subseteq Z$ に対し、$(F, \tau_F)$ は $M_1$ 空間である。

## L-0126 [非形式検証済み/未着手] 証明: ledger/proofs/L-0126.md
仮定: ['$(Z, \\tau_Z)$ は $M_2$ 空間であり、$F \\subseteq Z$ は補空間 $Z \\setminus F$ の全点が $Z$ で孤立点となる閉部分集合である。']
$(Z, \tau_Z)$ を $M_2$ 空間（`SPEC.md` §2.5：$T_3$ 空間かつ $\sigma$-閉包保存準基を持つ位相空間；特に任意の $M_1$ 空間）とし、$F \subseteq Z$ を閉部分集合（部分空間位相 $\tau_F := \{U \cap F : U \in \tau_Z\}$ を備える）であって、補空間 $Z \setminus F$ のすべての点が $Z$ の孤立点（すなわち $\forall y \in Z \setminus F,\ \{y\} \in \tau_Z$）であるとする。このとき、ZFC において次の 2 条件は同値である：(1) $(F, \tau_F)$ は $M_1$ 空間（`SPEC.md` §2.4 / `Proj.IsM1(F)`）である；(2) $(Z, \tau_Z)$ は $M_1$ 空間（`Proj.IsM1(Z)`）であり、かつすべての元 $C \in \mathcal{C}$ について `[L-0027]` の境界保存条件 $\overline{C}^Z \cap F \subseteq \overline{C \cap F}^F$ を満たす $\sigma$-閉包保存（$\sigma$-CP）開基 $\mathcal{C} = \bigcup_{n \in \mathbb{N}} \mathcal{C}_n$ を持つ。

## L-0129 [非形式検証済み/未着手] 証明: ledger/proofs/L-0129.md
仮定: ['$(X, \\tau)$ は $T_3$ 空間（(2) では $M_2$ 空間、さらに (2)(b) では全点 CP 開近傍基を持つ $M_3$ 空間）であり、(2) では $M \\subseteq X$ はコンパクト部分集合である。']
$(X, \tau)$ を $T_3$ 空間（`SPEC.md` §2.1：$T_1$ かつ正則）とする。(1) **（推移的開近傍割当列による $M_2$ 性の特徴付け）**：$(X, \tau)$ が $M_2$ 空間（`SPEC.md` §2.5）であることと、各 $n \in \mathbb{N}$ と各 $z \in X$ に開近傍 $V_n(z) \in \tau$（$z \in V_n(z)$）を対応させる写像列 $\{V_n\}_{n \in \mathbb{N}}$ が存在して次の 2 条件を満たすことは同値である：(i) すべての $n \in \mathbb{N}$ とすべての $z, z' \in X$ に対し、$V_{n+1}(z) \subseteq V_n(z)$ かつ $\bigl(z' \in V_n(z) \implies V_n(z') \subseteq V_n(z)\bigr)$；(ii) 任意の閉集合 $K \subseteq X$ と任意の点 $p \in X \setminus K$ に対し、ある $n \in \mathbb{N}$ が存在して $p \notin \overline{\bigcup_{z \in K} V_n(z)}$ が成り立つ（$K = \emptyset$ のとき空集合和は $\emptyset$）。(2) **（$M_2$ 空間におけるコンパクト部分集合の `[L-0105]`(B) 割当列と $\sigma$-CP 閉近傍基・開外開基）**：$(X, \tau)$ が $M_2$ 空間であり、$M \subseteq X$ が任意のコンパクト部分集合であるならば、(a) $M$ は $X$ の閉集合であり、(1) の $\{V_n\}_{n \in \mathbb{N}}$ を用いて $W_n(z) := V_n(z) \cap (X \setminus M)$（$z \in X \setminus M$）と定めると、$\{W_n\}_{n \in \mathbb{N}}$ は `[L-0105]`(B) の条件（$z \in W_n(z) \subseteq X \setminus M$、推移性、および任意の閉集合 $K \subseteq X \setminus M$ に対する $\exists n \in \mathbb{N},\ M \cap \overline{\bigcup_{z \in K} W_n(z)} = \emptyset$）を満たす。したがって `[L-0105]` より $M$ は $X$ において $\sigma$-CP 閉近傍基を持つ；(b) さらに $(X, \tau)$ がすべての点で CP 開近傍基を持つ $M_3$ 空間（特に `[L-0054]` より任意の第一可算 $M_2 \land M_3$ 空間）であるならば、`[L-0075]`（または `[L-0106]`(2)）により $M$ は $X$ において $\sigma$-CP 開外開基を持つ。

## L-0146 [非形式検証済み/形式検証済み] 証明: ledger/proofs/L-0146.md
仮定: ['`(X, τ)` は任意の `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）である。']
任意の `M₃` 空間 `(X, τ)`（`SPEC.md` §2.6 / `Proj.IsM3`）は `M₂` 空間（`SPEC.md` §2.5：`T₃` 空間（`T₁` かつ正則）であり、`σ`-閉包保存（`σ`-CP）準基を持つ位相空間）である。したがって `(X, τ)` は、`[L-0129]`(1) の条件 (i)(ii) を満たす減少推移的開近傍割当列 `{V_n}_{n ∈ ℕ}`、および `[L-0107]`(1) による閉集合からなる `σ`-CP 準基 `𝒬 = ⋃_{n ∈ ℕ} 𝒬_n` を持つ。

## L-0178 [非形式検証済み/未着手] 証明: ledger/proofs/L-0178.md
仮定: ['`(X, τ)` は `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）である（`X = ∅` を許す）。']
`(X, τ)` を `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）とする。部分集合 `A ⊆ X` に対し、述語 `I(A)` を「`X` の `σ`-閉包保存（`σ`-CP）開集合族 `ℬ = ⋃_{n ∈ ℕ} ℬ_n ⊆ τ` が存在して、任意の `x ∈ A` と任意の開集合 `U ∈ τ`（`x ∈ U`）に対してある `B ∈ ℬ` が存在し `x ∈ B ⊆ U` を満たすこと」と定義する。このとき次が成り立つ：(1)（部分集合への遺伝）`A' ⊆ A ⊆ X` かつ `I(A)` ならば `I(A')`（また `I(∅)` は常に成り立つ）；(2)（可算和の保存）部分集合列 `{A_k}_{k ∈ ℕ}` のすべての `k ∈ ℕ` で `I(A_k)` が成り立つならば `I(⋃_{k ∈ ℕ} A_k)`；(3)（局所有限和の保存）添字集合 `Λ` に対する部分集合族 `{A_λ : λ ∈ Λ}` が `X` で局所有限（任意の `z ∈ X` に対し `{λ ∈ Λ : P_z ∩ A_λ ≠ ∅}` が有限となる開近傍 `P_z ∈ τ` が存在）であり、すべての `λ ∈ Λ` で `I(A_λ)` が成り立つならば `I(⋃_{λ ∈ Λ} A_λ)`；(4)（相対開被覆による局所化）`A ⊆ X` に対し、`A` の相対開集合（部分空間位相 `τ_A` の開集合）からなる被覆 `𝒱`（`⋃ 𝒱 = A`）のすべての元 `V ∈ 𝒱` が `I(V)` を満たすならば `I(A)` が成り立つ。

## L-0179 [非形式検証済み/未着手] 証明: ledger/proofs/L-0179.md
仮定: ['`(X, τ)` は `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）である（`X = ∅` を許す）。']
`(X, τ)` を `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）とし、`E_{¬CP} := {x ∈ X : x は X において閉包保存（CP）な開近傍基を持たない}` とおく。また部分集合 `A ⊆ X` に対する述語 `I(A)` を「`X` の `σ`-CP 開族 `ℬ = ⋃_{n ∈ ℕ} ℬ_n ⊆ τ` が存在し、任意の `x ∈ A` と開集合 `U ∈ τ`（`x ∈ U`）に対しある `B ∈ ℬ` で `x ∈ B ⊆ U` を満たすこと」（`[L-0178]`）と定義する。このとき次が成り立つ：(1) `I(X ∖ cl_X(E_{¬CP}))` が成り立つ。(2) 任意の部分集合 `A ⊆ X` に対し、`A` において相対閉な部分集合 `R(A) ⊆ A`（具体的には `R(A) := A ∖ ⋃ {W ⊆ A : W は A で相対開かつ I(W)}`）が存在して、`I(A ∖ R(A))` が成り立ち、かつ `R(A)` の任意の空でない相対開部分集合 `V ⊆ R(A)` に対して `I(V)` は偽である。(3) 任意の部分集合 `A ⊆ X` に対し `I(A) ⇔ R(A) = ∅` が成り立つ。さらに `R(X)` は `X` の閉集合であり `R(X) ⊆ cl_X(E_{¬CP})` を満たす。

## L-0184 [非形式検証済み/未着手] 証明: ledger/proofs/L-0184.md
仮定: ['`(X, τ)` は `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）である（`X = ∅` を許す）。']
`(X, τ)` を `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）とし、`A_H := {a ∈ X : 単一 CP 開族 𝒲(a) ⊆ τ が存在し、∀ W ∈ 𝒲(a), a ∈ cl_X(W) かつ ∀ O ∈ τ, (a ∈ O ⇒ ∃ W ∈ 𝒲(a), W ⊆ O)}`、`K_H := X ∖ A_H`、`C_{CP} := {a ∈ X : a は X において単一 CP 開近傍基を持つ}`、`E_{¬CP} := X ∖ C_{CP}` とおく。このとき次が成り立つ：(1) `int_X(A_H) ⊆ C_{CP} ⊆ A_H` および同値に `K_H ⊆ E_{¬CP} ⊆ cl_X(K_H)` が成り立つ（したがって `cl_X(E_{¬CP}) = cl_X(K_H)` かつ `int_X(A_H) = int_X(C_{CP}) = X ∖ cl_X(K_H)`）。(2) 任意の閉集合 `F ⊆ X` と任意の点 `p ∈ K_H ∩ F` に対し、`p` が部分空間 `F` で非孤立点（すなわち `p ∈ cl_X(F ∖ {p})`）ならば、`p ∈ cl_X((K_H ∩ F) ∖ {p})` が成り立つ。(3) とくに `K_H` は孤立点を持たない（任意の `p ∈ K_H` で `p ∈ cl_X(K_H ∖ {p})`）。(4) `A_H` は `X` において列閉（sequentially closed）である（すなわち `A_H` 内の点列 `(a_n)_{n ∈ ℕ}` が `p ∈ X` に収束すれば `p ∈ A_H` であり、同値に `K_H` の点に収束する `X` の点列は最終的に `K_H` に属する）。

## L-0186 [非形式検証済み/未着手] 証明: ledger/proofs/L-0186.md
仮定: ['$(X, \\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X = \\emptyset$ を許す）である。', '$\\mathcal{B} \\subseteq \\mathcal{P}(X)$ は閉集合からなる単一の閉包保存（CP）族である。', '$S \\subseteq X$ は任意の部分集合である。']
$(X, \tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X = \emptyset$ を許す）、$\mathcal{B} \subseteq \mathcal{P}(X)$ を閉集合からなる単一の閉包保存（CP）族（$\mathcal{B} = \emptyset$ および $X = \emptyset \land \mathcal{B} = \{\emptyset\}$ を許す）とし、$S \subseteq X$ を任意の部分集合とする。このとき、各 $D_k \subseteq X$（$k \in \mathbb{N}$）が $X$ で閉集合かつ離散部分空間であるような集合列 $\{D_k\}_{k \in \mathbb{N}}$ が存在して、$D := \bigcup_{k \in \mathbb{N}} D_k \subseteq S$ を満たし、かつすべての $B \in \mathcal{B}$ に対して $\operatorname{cl}_X(B \cap D) = \operatorname{cl}_X(B \cap S)$ が成り立つ。

## L-0188 [非形式検証済み/未着手] 証明: ledger/proofs/L-0188.md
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

## L-0192 [非形式検証済み/未着手] 証明: ledger/proofs/L-0192.md
仮定: ['$(X, \\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X = \\emptyset$ を許す）である。']
$(X, \tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X = \emptyset$ を許す）とする。任意の $M_3$ 空間 $Z$ に対し、$A_H(Z) := \{a \in Z : \text{単一 CP 開族 } \mathcal{W}(a) \subseteq \tau_Z \text{ が存在し、} \forall W \in \mathcal{W}(a),\ a \in \operatorname{cl}_Z(W) \land \forall O \in \tau_Z,\ (a \in O \implies \exists W \in \mathcal{W}(a),\ W \subseteq O)\}$、$K_H(Z) := Z \setminus A_H(Z)$、$C_{\mathrm{CP}}(Z) := \{a \in Z : a \text{ は } Z \text{ で単一 CP 開近傍基を持つ}\}$、$E_{\neg\mathrm{CP}}(Z) := Z \setminus C_{\mathrm{CP}}(Z)$、ならびに `[L-0178]`・`[L-0179]` の述語 $I_Z(A)$ と残余核 $R_Z(Z) := Z \setminus \bigcup \{W \in \tau_Z : I_Z(W)\}$ を定める。このとき次が成り立つ：
(1)（残余核の精密評価および均質空間の $M_1$ 化）$I_X(\operatorname{int}_X(A_H(X)))$ が成り立ち、$R_X(X) \subseteq \operatorname{cl}_X(K_H(X))$ である。さらに、もし $(X, \tau)$ が均質（任意の $x, y \in X$ に対し $h(x) = y$ を満たす自己同相写像 $h : X \to X$ が存在）かつ $A_H(X) \neq \emptyset$ であるならば、$C_{\mathrm{CP}}(X) = X$ であり $(X, \tau)$ は $M_1$ 空間（`SPEC.md` §2.4 / `Proj.IsM1`）である。
(2)（$A_H$ 非空性と稠密性の同値還元）次の 2 条件は同値である：(a) 任意の空でない $M_3$ 空間 $Y$ に対して $A_H(Y) \neq \emptyset$；(b) 任意の $M_3$ 空間 $Z$ において $A_H(Z)$ は $Z$ で稠密である（同値に $\operatorname{int}_Z(K_H(Z)) = \emptyset$）。
(3)（非 $M_1$ 空間の二分岐構造還元）もし $(X, \tau)$ が $M_1$ 空間でないならば、次の (i), (ii) のいずれか一方が成り立つ：
  - (i) 開部分空間 $Y := \operatorname{int}_X(K_H(X)) \in \tau$ は空でない非 $M_1$ な $M_3$ 空間であって、$A_H(Y) = \emptyset$（すなわち $K_H(Y) = Y$）かつ $R_Y(Y) = R_X(X) \cap Y \neq \emptyset$ を満たす；
  - (ii) $R_X(X) \subseteq \operatorname{cl}_X(A_H(X)) \cap \operatorname{cl}_X(K_H(X)) = \partial_X(A_H(X))$ が成り立つ（とくに $R_X(X)$ のすべての点は $A_H(X)$ と $K_H(X)$ の双方の閉包に属する）。さらに追加して $R_X(X) \cap \operatorname{int}_X(\operatorname{cl}_X(K_H(X))) = \emptyset$ であれば、$R_X(X) \subseteq \partial_X(\operatorname{cl}_X(K_H(X)))$ は $X$ の疎閉集合（閉集合かつ $\operatorname{int}_X(R_X(X)) = \emptyset$）である。

## L-0196 [非形式検証済み/未着手] 証明: ledger/proofs/L-0196.md
仮定: ['$(X, \\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X = \\emptyset$ を許す）である。', '$\\mathcal{T} \\subseteq \\mathcal{P}(X)$ は閉集合からなる単一の CP 族であり、すべての $T \\in \\mathcal{T}$ で $T \\subseteq A_H(X)$ を満たす。']
$(X, \tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X = \emptyset$ を許す）とし、$A_H(X) := \{a \in X : \text{単一 CP 開族 } \mathcal{W}(a) \subseteq \tau \text{ が存在し、} \forall W \in \mathcal{W}(a),\ a \in \operatorname{cl}_X(W) \land \forall O \in \tau,\ (a \in O \implies \exists W \in \mathcal{W}(a),\ W \subseteq O)\}$ と定める。$\mathcal{T} \subseteq \mathcal{P}(X)$ を閉集合からなる単一の CP 族（$\mathcal{T} = \emptyset$ および $X = \emptyset \land \mathcal{T} = \{\emptyset\}$ を許す）であって、すべての $T \in \mathcal{T}$ が $T \subseteq A_H(X)$ を満たすものとする。組の集合 $\Lambda := \{(T, U) \in \mathcal{T} \times \tau : T \subseteq U\}$ に対し、写像 $(T, U) \mapsto A(T, U) \in \tau$ が存在して、次をすべて満たす：
(1) すべての $(T, U) \in \Lambda$ に対し $A(T, U) \in \tau$ かつ $A(T, U) \subseteq U$；
(2) すべての $(T, U) \in \Lambda$ に対し $T \subseteq \operatorname{cl}_X(A(T, U))$；
(3) 族 $\mathcal{A} := \{A(T, U) : (T, U) \in \Lambda\}$ は $X$ の開集合からなる単一の CP 族である。

## L-0205 [非形式検証済み/未着手] 証明: ledger/proofs/L-0205.md
仮定: ['$(X, \\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X = \\emptyset$ を許す）である。', '$\\mathcal{C} \\subseteq \\mathcal{P}(X)$ は閉集合からなる単一の CP 族であり、全 $Q \\in \\mathcal{C}$ で $Q = \\operatorname{cl}_X(\\operatorname{int}_X(Q)) \\cup \\operatorname{cl}_X(Q \\cap A_H(X))$ を満たす。']
$(X, \tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X = \emptyset$ を許す、$\mathbb{N} = \{0, 1, 2, \dots\}$）とし、$A_H(X) := \{a \in X : \exists\,\text{単一 CP 開族 } \mathcal{W}(a) \subseteq \tau,\ (\forall W \in \mathcal{W}(a),\, a \in \operatorname{cl}_X(W)) \land (\forall O \in \tau,\, (a \in O \implies \exists W \in \mathcal{W}(a),\, W \subseteq O))\}$、$K_H(X) := X \setminus A_H(X)$ と定める（単一 CP 族とは任意部分族 $\mathcal{S}$ で $\operatorname{cl}_X(\bigcup \mathcal{S}) = \bigcup_{A \in \mathcal{S}} \operatorname{cl}_X(A)$ を満たす族）。$\mathcal{C} \subseteq \mathcal{P}(X)$ を閉集合からなる単一の CP 族（$\mathcal{C} = \emptyset$ および $X = \emptyset \land \mathcal{C} = \{\emptyset\}$ を許す）であって、すべての $Q \in \mathcal{C}$ に対して $$Q = \operatorname{cl}_X(\operatorname{int}_X(Q)) \cup \operatorname{cl}_X(Q \cap A_H(X))$$（同値に $Q \cap K_H(X) \subseteq \operatorname{cl}_X(\operatorname{int}_X(Q)) \cup \operatorname{cl}_X(Q \cap A_H(X))$）を満たすものとする。$\Lambda := \{(Q, U) \in \mathcal{C} \times \tau : Q \subseteq U\}$ とおく。このとき次が成り立つ：(1) 写像 $(Q, U) \mapsto W(Q, U) \in \tau$（$(Q, U) \in \Lambda$）が存在して、すべての $(Q, U) \in \Lambda$ に対し $W(Q, U) \in \tau$、$\operatorname{int}_X(Q) \subseteq W(Q, U) \subseteq \operatorname{cl}_X(W(Q, U)) \subseteq U$、および $Q \subseteq \operatorname{cl}_X(W(Q, U))$ を満たし、かつ族 $\mathcal{W} := \{W(Q, U) : (Q, U) \in \Lambda\}$ は $X$ の開集合からなる単一の CP 族である。(2) $\mathcal{V} := \{\operatorname{int}_X(\operatorname{cl}_X(W)) : W \in \mathcal{W}\}$ は $X$ の正則開集合（$V = \operatorname{int}_X(\operatorname{cl}_X(V))$）からなる単一の CP 族であり、$\mathcal{R} := \{\operatorname{cl}_X(W) : W \in \mathcal{W}\}$ は $X$ の正則閉集合（$R = \operatorname{cl}_X(\operatorname{int}_X(R))$）からなる単一の CP 族である。さらにすべての $(Q, U) \in \Lambda$ に対し $V := \operatorname{int}_X(\operatorname{cl}_X(W(Q, U))) \in \mathcal{V}$ と $R := \operatorname{cl}_X(V) = \operatorname{cl}_X(W(Q, U)) \in \mathcal{R}$ は $\operatorname{int}_X(Q) \subseteq V \subseteq R \subseteq U$ および $Q \subseteq R \subseteq U$ を満たす。(3)（系）$(X, \tau)$ が閉集合からなる $\sigma$-CP 準基 $\mathcal{Q} = \bigcup_{n \in \mathbb{N}} \mathcal{Q}_n$（各 $\mathcal{Q}_n$ は閉集合の単一 CP 族であり、任意の $x \in U \in \tau$ に対しある $Q \in \mathcal{Q}$ で $x \in \operatorname{int}_X(Q) \subseteq Q \subseteq U$）であって、すべての $Q \in \mathcal{Q}$ が $Q = \operatorname{cl}_X(\operatorname{int}_X(Q)) \cup \operatorname{cl}_X(Q \cap A_H(X))$ を満たすものを持つならば、$(X, \tau)$ は $M_1$ 空間（`SPEC.md` §2.4 / `Proj.IsM1`）である。

## L-0261 [非形式検証済み/未着手] 証明: ledger/proofs/L-0261.md
仮定: ['$(X, \\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X = \\emptyset$ を許す）である。', '$F \\subseteq X$ は $E_{\\neg\\mathrm{CP}}(X) \\subseteq F$ を満たす任意の閉集合である。']
以下 $\mathbb{N} := \{0, 1, 2, \dots\}$ とし、位相空間 $(X, \tau)$ において単一 CP 族・$\sigma$-CP 族・$A_H(X)$・$K_H(X)$・$K_{\mathrm{cl}}(X) := \operatorname{cl}_X(K_H(X))$・$C_{\mathrm{CP}}(X)$・$E_{\neg\mathrm{CP}}(X) := X \setminus C_{\mathrm{CP}}(X)$ は `[L-0184]` の通りに定める。また閉集合 $F \subseteq X$ の $1$-CP（resp. $\sigma$-CP）開外開基とは、単一 CP（resp. $\sigma$-CP）開族 $\mathcal{O} \subseteq \tau$ であって全 $O \in \mathcal{O}$ で $F \subseteq O$ かつ任意 $W \in \tau$（$F \subseteq W$）に対しある $O \in \mathcal{O}$ で $O \subseteq W$ を満たす族をいい、$1$-CP（resp. $\sigma$-CP）閉近傍基とは、閉集合の単一 CP（resp. $\sigma$-CP）族 $\mathcal{C}$ であって全 $C \in \mathcal{C}$ で $F \subseteq \operatorname{int}_X(C)$ かつ任意 $W \in \tau$（$F \subseteq W$）に対しある $C \in \mathcal{C}$ で $C \subseteq W$ を満たす族をいう。$(X, \tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X = \emptyset$ を許す）とし、$F \subseteq X$ を $E_{\neg\mathrm{CP}}(X) \subseteq F$ を満たす任意の閉集合とする（疎閉性・コンパクト性・非空性を仮定しない；とくに $F := K_{\mathrm{cl}}(X)$ は `[L-0184]`(1) より自動充足）。このとき次が成り立つ：(1) $F = \emptyset$ ならば（$X = \emptyset$ を含む）$C_{\mathrm{CP}}(X) = X$、`Proj.IsM1(X)`、かつ $\{\emptyset\}$ は $F$ の $1$-CP 閉近傍基かつ $1$-CP 開外開基である。(2) $F \neq \emptyset$ ならば、商空間 $Y_F := X / F = (X \setminus F) \cup \{p_F\}$ および商写像 $q_F : X \to Y_F$（`[L-0140]` の構成；$p_F \notin X \setminus F$）について：(2a) `Proj.IsM1(Y_F)` かつ $C_{\mathrm{CP}}(Y_F) = Y_F$（とくに $p_F \in C_{\mathrm{CP}}(Y_F)$）；(2b) $F$ は $X$ において $1$-CP 閉近傍基および $1$-CP 開外開基をともに持つ（とくに $\sigma$-CP 閉近傍基および $\sigma$-CP 開外開基を持つ）；(2c) さらに $F$ が $X$ の疎閉集合（$\operatorname{int}_X(F) = \emptyset$）ならば `[L-0245]`(1) の 7 同値条件 (i)–(vii) はすべて無条件に成り立つ；(2d) (2c) の下で、任意の非空 $F$-clopen 部分集合 $M \subseteq F$ は $X$ で $1$-CP 閉近傍基および $1$-CP 開外開基を持ち、商 $Y_M := X / M$ で $p_M \in C_{\mathrm{CP}}(Y_M)$（$E_{\neg\mathrm{CP}}(X) \subseteq M$ なら `Proj.IsM1(Y_M)` かつ $C_{\mathrm{CP}}(Y_M) = Y_M$）。

## X-0008 行き止まり
$\mathbb{R}$ 上の開集合族 $\mathcal{C} = \{(-1/m, 0) \cup (1/(m+1), 1/m) \cup (10 + 1/(m+1), 10 + 1/m) : m \ge 1\}$ は閉包保存である；また閉包保存な開集合族と開集合（あるいは閉部分空間）の交差は閉包保存性を保つ。

## X-0080 行き止まり
任意の M₃ 空間 X と点 p ∈ X に対し、X ∖ {p} の任意の局所有限閉被覆 ℱ から作られる単一 CP 開族 𝒰(ℱ) := {X ∖ ⋃ 𝒢 : 𝒢 ⊆ ℱ, p ∉ cl_X(⋃ 𝒢)} は p の外開近傍基をなす。

