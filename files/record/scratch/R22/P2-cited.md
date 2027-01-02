## L-0002 [非形式検証済み/形式検証済み] 証明: ledger/proofs/L-0002.md
仮定: ['$(X, \\tau)$ は $M_3$ 空間である（SPEC.md §2.6 / Proj.IsM3）。']
任意の位相空間 $(X, \tau)$ が $M_3$ 空間（すなわち $T_1$ 空間であり、かつ各開集合 $U \in \tau$ に開集合列 $\{S(U, n)\}_{n \in \mathbb{N}} \in \tau^{\mathbb{N}}$ を対応させる写像 $S$ で、(i) $U = \bigcup_{n \in \mathbb{N}} S(U, n) = \bigcup_{n \in \mathbb{N}} \overline{S(U, n)}$、(ii) $U \subseteq V \implies \forall n \in \mathbb{N},\ S(U, n) \subseteq S(V, n)$ を満たすものが存在する）であるならば、$(X, \tau)$ は $T_3$ 空間（すなわち $T_1$ 空間かつ正則空間）である。

## L-0005 [非形式検証済み/形式検証済み] 証明: ledger/proofs/L-0005.md
仮定: ['$(X, \\tau)$ は $M_3$ 空間である（SPEC.md §2.6 / Proj.IsM3）。', '$Y \\subseteq X$ は部分空間位相 $\\tau_Y = \\{U \\cap Y : U \\in \\tau\\}$ を備える任意の部分集合である。']
任意の位相空間 $(X, \tau)$ が $M_3$ 空間であり、$Y \subseteq X$ が任意の部分集合であるとき、部分空間 $(Y, \tau_Y)$（ここで $\tau_Y := \{U \cap Y : U \in \tau\}$）も $M_3$ 空間である。

## L-0006 [非形式検証済み/形式検証済み] 証明: ledger/proofs/L-0006.md
仮定: ['$(X, \\tau)$ は $M_1$ 空間である（SPEC.md §2.4 / Proj.IsM1）。']
任意の位相空間 $(X, \tau)$ が $M_1$ 空間（すなわち $T_3$ 空間（$T_1$ かつ正則）であり、かつ $\sigma$-閉包保存な開基 $\mathcal{B}$ を持つ空間）であるならば、$(X, \tau)$ は $M_3$ 空間である。

## L-0007 [非形式検証済み/形式検証済み] 証明: ledger/proofs/L-0007.md
仮定: ['$(X, \\tau)$ は $M_3$ 空間である（SPEC.md §2.6 / Proj.IsM3）。']
$(X, \tau)$ を $M_3$ 空間とする。このとき、各閉集合 $F \subseteq X$ と $n \in \mathbb{N}$ に開集合 $G(F, n) \in \tau$ を対応させる写像 $G$ が存在して、次をすべて満たす：(1) 各 $G(F, n)$ は開集合であり、$F \subseteq G(F, n+1) \subseteq G(F, n)$；(2) 閉集合 $F_1 \subseteq F_2$ に対し、任意の $n \in \mathbb{N}$ で $G(F_1, n) \subseteq G(F_2, n)$；(3) 任意の閉集合 $F$ に対し $F = \bigcap_{n \in \mathbb{N}} G(F, n) = \bigcap_{n \in \mathbb{N}} \overline{G(F, n)}$；(4) 任意の閉集合 $F \subseteq X$ と任意の $x \in X \setminus F$ に対し、ある $n \in \mathbb{N}$ が存在して $x \notin \overline{\bigcup_{y \in F} G(\{y\}, n)}$ が成り立つ（ここで $T_1$ 性より $\{y\}$ は閉集合である）。

## L-0024 [非形式検証済み/形式検証済み] 証明: ledger/proofs/L-0024.md
仮定: ['$(X, \\tau)$ は $M_3$ 空間（SPEC.md §2.6 / Proj.IsM3）である。', '$\\{F_\\alpha : \\alpha \\in A\\}$ は離散閉集合族であり、各 $\\alpha \\in A$ で $F_\\alpha \\subseteq W_\\alpha \\in \\tau$ である。']
任意の $M_3$ 空間 $(X, \tau)$ は集団正規（collectionwise normal）である。すなわち、添字付けられた任意の離散閉集合族 $\{F_\alpha : \alpha \in A\}$（各 $F_\alpha$ は閉集合であり、任意の $z \in X$ に対し $\{\alpha \in A : O_z \cap F_\alpha \neq \emptyset\}$ の濃度が $\le 1$ となる開近傍 $O_z \in \tau$ が存在する）と、各 $\alpha \in A$ で $F_\alpha \subseteq W_\alpha$ を満たす開集合族 $\{W_\alpha : \alpha \in A\}$ が与えられたとき、添字付けられた離散開集合族 $\{U_\alpha : \alpha \in A\}$（各 $U_\alpha \in \tau$ であり、任意の $z \in X$ に対し $\{\alpha \in A : O'_z \cap U_\alpha \neq \emptyset\}$ の濃度が $\le 1$ となる開近傍 $O'_z \in \tau$ が存在する）であって、すべての $\alpha \in A$ で $F_\alpha \subseteq U_\alpha \subseteq W_\alpha$ を満たすものが存在する。

## L-0035 [非形式検証済み/形式検証済み] 証明: ledger/proofs/L-0035.md
仮定: ['$(X, \\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）である。']
任意の $M_3$ 空間 $(X, \tau)$（`Proj.IsM3`）は $\sigma$-離散な閉ネットワーク $\mathcal{N} = \bigcup_{r \in \mathbb{N}} \mathcal{N}_r$ を持つ。すなわち、各 $r \in \mathbb{N}$ に対して $\mathcal{N}_r$ は離散な閉集合族（各 $D \in \mathcal{N}_r$ は閉集合であり、任意の $z \in X$ に対し $\{D \in \mathcal{N}_r : O_z \cap D \neq \emptyset\}$ の濃度が $\le 1$ となる開近傍 $O_z \in \tau$ が存在する）であり、かつ任意の $p \in X$ と任意の開集合 $U \in \tau$（$p \in U$）に対してある $r \in \mathbb{N}$ と $D \in \mathcal{N}_r$ が存在して $p \in D \subseteq U$ を満たす。

## L-0050 [非形式検証済み/未着手] 証明: ledger/proofs/L-0050.md
仮定: ['$(X, \\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）である。', '$\\mathcal{B} \\subseteq \\mathcal{P}(X)$ は閉集合からなる閉包保存（CP）族である。']
$(X, \tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）とし、$\mathcal{B} \subseteq \mathcal{P}(X)$ を閉集合からなる閉包保存（CP）族とする（各 $B \in \mathcal{B}$ は閉集合であり、任意の $\mathcal{B}' \subseteq \mathcal{B}$ に対し $\overline{\bigcup \mathcal{B}'} = \bigcup_{B \in \mathcal{B}'} \overline{B} = \bigcup \mathcal{B}'$ が成り立つ）。このとき、閉集合族 $\mathcal{F}^* \subseteq \mathcal{P}(X)$ と写像 $V : \mathcal{F}^* \to \tau$ が存在して、次をすべて満たす：1. $\mathcal{F}^*$ は $X$ の $\sigma$-離散閉被覆である（すなわち $\mathcal{F}^* = \bigcup_{k \in \mathbb{N}} \mathcal{F}_k^*$ であり、各 $\mathcal{F}_k^*$ は離散閉族（各元が閉集合かつ任意の $z \in X$ に対し高々 1 個の元としか交わらない開近傍が存在）かつ $\bigcup \mathcal{F}^* = X$）。2. $\mathcal{V} := \{V(F) : F \in \mathcal{F}^*\}$ は $X$ の点有限かつ $\sigma$-離散な開被覆であり、すべての $F \in \mathcal{F}^*$ に対して $F \subseteq V(F)$（より強く、任意の $x \in X$ に対し $\{F \in \mathcal{F}^* : x \in V(F)\}$ は有限集合である）。3. すべての $F \in \mathcal{F}^*$ とすべての $B \in \mathcal{B}$ に対して、$F \cap B \neq \emptyset \implies F \subseteq B$ かつ $F \cap B = \emptyset \implies V(F) \cap B = \emptyset$。

## L-0151 [非形式検証済み/未着手] 証明: ledger/proofs/L-0151.md
仮定: ['`(X, τ)` は `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）であり、(1) では全点が CP 開近傍基を持ち（対偶では非 `M₁`）、(2) では第一可算（`Y ⊆ X` は任意部分集合）、(3) では高々可算閉集合 `E ⊆ X` に対し `X ∖ E` の全点が CP 開近傍基かつ `E` の各点が `σ`-CP 開近傍基を持つ。']
1. （全点 CP 開近傍基を持つ `M₃` 空間の `M₁` 性および非 `M₁` 空間における点障害の存在）：位相空間 `(X, τ)` において、点 `p ∈ X` の CP 開近傍基とは、開集合からなる閉包保存（CP）族 `𝒰(p) ⊆ τ` であって、(i) すべての `U ∈ 𝒰(p)` に対し `p ∈ U`、および (ii) 任意の開集合 `O ∈ τ`（`p ∈ O`）に対しある `U ∈ 𝒰(p)` が存在して `U ⊆ O` を満たすものをいう。もし `(X, τ)` が `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）であり、すべての点 `p ∈ X` が CP 開近傍基 `𝒰(p) ⊆ τ` を持つならば、`(X, τ)` は `M₁` 空間（`SPEC.md` §2.4 / `Proj.IsM1`）であり、かつ正則閉集合（`W = cl_X(int_X(W))`）からなる `σ`-CP 準基を持つ。対偶として、もし `M₃` 空間 `(X, τ)` が `M₁` 空間でないならば、`(X, τ)` は `M₂` 空間（`SPEC.md` §2.5）であって、しかも CP 開近傍基を持たない点 `p ∈ X` を少なくとも 1 つ含む。
2. （第一可算 `M₃ ⇒ M₁` 定理：`SPEC.md` §5 副目標 3）：すべての第一可算 `M₃` 空間 `(X, τ)` は `M₁` 空間（`Proj.IsM1`）である。さらに `(X, τ)` は正則閉集合からなる `σ`-CP 準基を持ち、任意の部分集合 `Y ⊆ X` に部分空間位相 `τ_Y := {U ∩ Y : U ∈ τ}` を入れた空間 `(Y, τ_Y)` も第一可算 `M₂` 空間かつ `M₁` 空間である。
3. （高々可算閉特異点を持つ `M₃` 空間の `M₁` 性）：点 `p ∈ X` の `σ`-CP 開近傍基とは、各 `𝒰_k(p) ⊆ τ`（`k ∈ ℕ`）が開集合の CP 族であるような列の和 `𝒰(p) = ⋃_{k ∈ ℕ} 𝒰_k(p)` であって、(i) すべての `U ∈ 𝒰(p)` に対し `p ∈ U`、および (ii) 任意の開集合 `O ∈ τ`（`p ∈ O`）に対しある `U ∈ 𝒰(p)` が存在して `U ⊆ O` を満たすものをいう。`(X, τ)` を `M₃` 空間、`E ⊆ X` を高々可算（空、有限、または可算無限）な閉集合とする。もし `X ∖ E` のすべての点 `x ∈ X ∖ E` が `X` において CP 開近傍基を持ち（とくに `X ∖ E` の全点で第一可算である場合を含む）、かつ各 `p ∈ E` が `X` において `σ`-CP 開近傍基を持つならば、`(X, τ)` は `M₁` 空間（`Proj.IsM1`）である。

## L-0157 [非形式検証済み/未着手] 証明: ledger/proofs/L-0157.md
仮定: ['(1) では `(X, τ)` はコンパクト `M₃` 空間（またはコンパクト `M₂` 空間）である。', '(2) では各位相空間は `SPEC.md` §10 の `Type 0` に固定されている。']
1. （コンパクト `M₃` 空間の第 `2` 可算性・距離化可能性・`M₁` 性）：任意のコンパクト `M₃` 空間 `(X, τ)`（`SPEC.md` §2.6 / `Proj.IsM3(X)`）は高々可算な開基（第 `2` 可算）を持ち、したがって距離化可能（`τ` を誘導する距離関数 `d : X × X → ℝ` が存在する）かつ `M₁` 空間（`Proj.IsM1(X)`）である。とくに `[L-0127]`(1) により、任意のコンパクト `M₂` 空間も第 `2` 可算・距離化可能かつ `M₁` 空間である。
2. （整合的構造還元鎖と最新反例制約）：ZFC（`SPEC.md` §10 の `Type 0` 固定）において、次の命題を考える：`(P)`：すべての `M₃` 空間は `M₁` 空間である（`SPEC.md` §1）；`(Q_out)`：すべての `M₁` 空間 `(Z, τ_Z)` とすべての非空閉集合 `M ⊆ Z` に対し、`M` は `Z` で `σ`-CP 開外開基を持つ（`[L-0140]`(2) より `Z / M` が `M₁` であることと同値）；`(Q_cnb)`：すべての `M₁` 空間 `(Z, τ_Z)` とすべての閉集合 `M ⊆ Z` に対し、`M` は `Z` で `σ`-CP 閉近傍基を持つ（`[L-0105]` より `Z ∖ M` 上に `[L-0105]`(B) の推移的開近傍割当列 `{W_n}_{n ∈ ℕ}` が存在することと同値）；`(R_{M₂})`：すべての `M₂` 空間は `M₁` 空間である（`[L-0109]` より `M₁` 閉部分空間遺伝性および孤立点補空間を持つ疎閉部分空間遺伝性と同値であり、`[L-0127]`(2) より全 `M₂` 空間の正則閉 `σ`-CP 準基保有と同値）。このとき次が成り立つ：
- (2)(a) `(P) ⇒ (Q_out) ⇒ (Q_cnb)` および `(P) ⇒ (R_{M₂})` が成り立つ（また `[L-0146]` より `(P) ⇔ (R_{M₂})` である）。
- (2)(b) もし `Proj.IsM3(X) ∧ ¬ Proj.IsM1(X)` を満たす位相空間 `(X, τ)` が存在するならば：(i) `(X, τ)` は非コンパクト（とくに非有限、`[L-0011]`）かつ非可算（`[L-0021]`）であり、`[L-0076]`(2) および `[L-0106]`(3) により、(1) ある点 `p ∈ X` が存在して `X ∖ {p}` 上の任意の推移的開近傍割当 `W : X ∖ {p} → τ` に対してある閉集合 `K ⊆ X ∖ {p}` で `p ∈ cl_X(⋃_{z ∈ K} W(z))` となる（とくに `p` は CP 開近傍基を持たず非第一可算であり、`[L-0054]` より `X` 全体も非第一可算である）か、または (2) `[L-0035]` の任意の `σ`-離散閉ネットワーク `𝒩` に対し、ある元 `N ∈ 𝒩` の非空疎閉境界 `M := Bd_X(N)` が `[L-0105]`(B) の推移的開近傍割当列 `{W_n}_{n ∈ ℕ}` を持たない（もし `(X, τ)` が第一可算であるなら `[L-0054]` と `[L-0130]`(3) より `X ∖ M` は非 `σ`-離散であり、さらに `[L-0054]`・`[L-0022]`(1)・`[L-0032]`(c)・`[L-0106]`(2)・`[L-0105]` より当該 `M` 自身も非 `σ`-離散である；なお `[L-0143]`(2) と `[L-0146]` により第一可算 `M₃` 空間は常に `M₁` 空間であるため、この第一可算分岐は実際には到達不能であり、さらに `[L-0143]`(1) と `[L-0146]` の対偶より `X` には CP 開近傍基を持たない点（したがって非第一可算点）が必ず存在する）；(ii) さらに `(X, τ)` は `[L-0146]` より自動的に `M₂` 空間かつ非コンパクトであり（全点 CP 開近傍基を持つなら `[L-0131]`(1) 対偶より任意の `σ`-離散閉ネットワーク `𝒩` にある非コンパクト境界 `Bd_X(N)` が存在するが、`[L-0143]`(1) より実際には全点 CP 開近傍基は持ち得ない）、`[L-0108]` により孤立点補空間を持つ `M₁` 空間 `(Z, τ_Z)` の非コンパクト疎閉部分空間 `F` として埋め込まれ、`[L-0122]`・`[L-0127]`(2)・`[L-0139]`(2) の `4` 条件すべてを破り、また `[L-0035]`・`[L-0053]`(b)・`[L-0033]`(2)（および `[L-0139]`(1)(b)）により任意の `σ`-離散閉ネットワーク `𝒩` にある元 `N ∈ 𝒩` の疎閉境界 `Bd_X(N)` は `σ`-CP 開外開基を持たない。

## L-0178 [非形式検証済み/未着手] 証明: ledger/proofs/L-0178.md
仮定: ['`(X, τ)` は `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）である（`X = ∅` を許す）。']
`(X, τ)` を `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）とする。部分集合 `A ⊆ X` に対し、述語 `I(A)` を「`X` の `σ`-閉包保存（`σ`-CP）開集合族 `ℬ = ⋃_{n ∈ ℕ} ℬ_n ⊆ τ` が存在して、任意の `x ∈ A` と任意の開集合 `U ∈ τ`（`x ∈ U`）に対してある `B ∈ ℬ` が存在し `x ∈ B ⊆ U` を満たすこと」と定義する。このとき次が成り立つ：(1)（部分集合への遺伝）`A' ⊆ A ⊆ X` かつ `I(A)` ならば `I(A')`（また `I(∅)` は常に成り立つ）；(2)（可算和の保存）部分集合列 `{A_k}_{k ∈ ℕ}` のすべての `k ∈ ℕ` で `I(A_k)` が成り立つならば `I(⋃_{k ∈ ℕ} A_k)`；(3)（局所有限和の保存）添字集合 `Λ` に対する部分集合族 `{A_λ : λ ∈ Λ}` が `X` で局所有限（任意の `z ∈ X` に対し `{λ ∈ Λ : P_z ∩ A_λ ≠ ∅}` が有限となる開近傍 `P_z ∈ τ` が存在）であり、すべての `λ ∈ Λ` で `I(A_λ)` が成り立つならば `I(⋃_{λ ∈ Λ} A_λ)`；(4)（相対開被覆による局所化）`A ⊆ X` に対し、`A` の相対開集合（部分空間位相 `τ_A` の開集合）からなる被覆 `𝒱`（`⋃ 𝒱 = A`）のすべての元 `V ∈ 𝒱` が `I(V)` を満たすならば `I(A)` が成り立つ。

## L-0179 [非形式検証済み/未着手] 証明: ledger/proofs/L-0179.md
仮定: ['`(X, τ)` は `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）である（`X = ∅` を許す）。']
`(X, τ)` を `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）とし、`E_{¬CP} := {x ∈ X : x は X において閉包保存（CP）な開近傍基を持たない}` とおく。また部分集合 `A ⊆ X` に対する述語 `I(A)` を「`X` の `σ`-CP 開族 `ℬ = ⋃_{n ∈ ℕ} ℬ_n ⊆ τ` が存在し、任意の `x ∈ A` と開集合 `U ∈ τ`（`x ∈ U`）に対しある `B ∈ ℬ` で `x ∈ B ⊆ U` を満たすこと」（`[L-0178]`）と定義する。このとき次が成り立つ：(1) `I(X ∖ cl_X(E_{¬CP}))` が成り立つ。(2) 任意の部分集合 `A ⊆ X` に対し、`A` において相対閉な部分集合 `R(A) ⊆ A`（具体的には `R(A) := A ∖ ⋃ {W ⊆ A : W は A で相対開かつ I(W)}`）が存在して、`I(A ∖ R(A))` が成り立ち、かつ `R(A)` の任意の空でない相対開部分集合 `V ⊆ R(A)` に対して `I(V)` は偽である。(3) 任意の部分集合 `A ⊆ X` に対し `I(A) ⇔ R(A) = ∅` が成り立つ。さらに `R(X)` は `X` の閉集合であり `R(X) ⊆ cl_X(E_{¬CP})` を満たす。

## L-0182 [非形式検証済み/未着手] 証明: ledger/proofs/L-0182.md
仮定: ['`(X, τ)` は `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）である（`X = ∅` のときは空に真）。']
`(X, τ)` を `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）とする。このとき任意の点 `p ∈ X` は `X` において単一の閉包保存（CP）閉近傍基 `ℬ ⊆ 𝒫(X)`（すなわち、閉集合からなる単一の CP 族 `ℬ` であって、(i) すべての `B ∈ ℬ` で `p ∈ int_X(B)`、かつ (ii) 任意の開集合 `O ∈ τ`（`p ∈ O`）に対しある `B ∈ ℬ` で `B ⊆ O` を満たす族）を持つ。

## L-0184 [非形式検証済み/未着手] 証明: ledger/proofs/L-0184.md
仮定: ['`(X, τ)` は `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）である（`X = ∅` を許す）。']
`(X, τ)` を `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）とし、`A_H := {a ∈ X : 単一 CP 開族 𝒲(a) ⊆ τ が存在し、∀ W ∈ 𝒲(a), a ∈ cl_X(W) かつ ∀ O ∈ τ, (a ∈ O ⇒ ∃ W ∈ 𝒲(a), W ⊆ O)}`、`K_H := X ∖ A_H`、`C_{CP} := {a ∈ X : a は X において単一 CP 開近傍基を持つ}`、`E_{¬CP} := X ∖ C_{CP}` とおく。このとき次が成り立つ：(1) `int_X(A_H) ⊆ C_{CP} ⊆ A_H` および同値に `K_H ⊆ E_{¬CP} ⊆ cl_X(K_H)` が成り立つ（したがって `cl_X(E_{¬CP}) = cl_X(K_H)` かつ `int_X(A_H) = int_X(C_{CP}) = X ∖ cl_X(K_H)`）。(2) 任意の閉集合 `F ⊆ X` と任意の点 `p ∈ K_H ∩ F` に対し、`p` が部分空間 `F` で非孤立点（すなわち `p ∈ cl_X(F ∖ {p})`）ならば、`p ∈ cl_X((K_H ∩ F) ∖ {p})` が成り立つ。(3) とくに `K_H` は孤立点を持たない（任意の `p ∈ K_H` で `p ∈ cl_X(K_H ∖ {p})`）。(4) `A_H` は `X` において列閉（sequentially closed）である（すなわち `A_H` 内の点列 `(a_n)_{n ∈ ℕ}` が `p ∈ X` に収束すれば `p ∈ A_H` であり、同値に `K_H` の点に収束する `X` の点列は最終的に `K_H` に属する）。

## L-0188 [非形式検証済み/形式検証済み] 証明: ledger/proofs/L-0188.md
仮定: ['$(X, \\tau)$ は $T_3$ 空間（`SPEC.md` §2.1、$X = \\emptyset$ を許す）である。', '$Y \\subseteq X$ は任意の部分集合であり、(1)(2) では $p \\in \\operatorname{int}_X(Y)$、(3) では $U \\in \\tau$ である。']
任意の位相空間 $(Z, \tau_Z)$ に対し、$A_H(Z) := \{a \in Z : \text{単一 CP 開族 } \mathcal{W}(a) \subseteq \tau_Z \text{ が存在し、} \forall W \in \mathcal{W}(a),\ a \in \operatorname{cl}_Z(W) \land \forall O \in \tau_Z,\ (a \in O \implies \exists W \in \mathcal{W}(a),\ W \subseteq O)\}$、$K_H(Z) := Z \setminus A_H(Z)$、$C_{\mathrm{CP}}(Z) := \{a \in Z : a \text{ は } Z \text{ で単一 CP 開近傍基を持つ}\}$、$E_{\neg\mathrm{CP}}(Z) := Z \setminus C_{\mathrm{CP}}(Z)$ と定める。いま $(X, \tau)$ を $T_3$ 空間（`SPEC.md` §2.1：$T_1$ かつ正則；$X = \emptyset$ を許す）、$Y \subseteq X$ を部分空間位相 $\tau_Y := \{O \cap Y : O \in \tau\}$ を備える任意の部分集合とし、点 $p \in \operatorname{int}_X(Y)$ とする。このとき次が成り立つ：
(1) $p \in A_H(X) \iff p \in A_H(Y)$（同値に $p \in K_H(X) \iff p \in K_H(Y)$）。
(2) $p \in C_{\mathrm{CP}}(X) \iff p \in C_{\mathrm{CP}}(Y)$（同値に $p \in E_{\neg\mathrm{CP}}(X) \iff p \in E_{\neg\mathrm{CP}}(Y)$）。
(3) とくに任意の開集合 $U \in \tau$（部分空間位相 $\tau_U$）に対して、$A_H(U) = A_H(X) \cap U$、$K_H(U) = K_H(X) \cap U$、$C_{\mathrm{CP}}(U) = C_{\mathrm{CP}}(X) \cap U$、および $E_{\neg\mathrm{CP}}(U) = E_{\neg\mathrm{CP}}(X) \cap U$ が成り立つ。

## L-0192 [非形式検証済み/未着手] 証明: ledger/proofs/L-0192.md
仮定: ['$(X, \\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X = \\emptyset$ を許す）である。']
$(X, \tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X = \emptyset$ を許す）とする。任意の $M_3$ 空間 $Z$ に対し、$A_H(Z) := \{a \in Z : \text{単一 CP 開族 } \mathcal{W}(a) \subseteq \tau_Z \text{ が存在し、} \forall W \in \mathcal{W}(a),\ a \in \operatorname{cl}_Z(W) \land \forall O \in \tau_Z,\ (a \in O \implies \exists W \in \mathcal{W}(a),\ W \subseteq O)\}$、$K_H(Z) := Z \setminus A_H(Z)$、$C_{\mathrm{CP}}(Z) := \{a \in Z : a \text{ は } Z \text{ で単一 CP 開近傍基を持つ}\}$、$E_{\neg\mathrm{CP}}(Z) := Z \setminus C_{\mathrm{CP}}(Z)$、ならびに `[L-0178]`・`[L-0179]` の述語 $I_Z(A)$ と残余核 $R_Z(Z) := Z \setminus \bigcup \{W \in \tau_Z : I_Z(W)\}$ を定める。このとき次が成り立つ：
(1)（残余核の精密評価および均質空間の $M_1$ 化）$I_X(\operatorname{int}_X(A_H(X)))$ が成り立ち、$R_X(X) \subseteq \operatorname{cl}_X(K_H(X))$ である。さらに、もし $(X, \tau)$ が均質（任意の $x, y \in X$ に対し $h(x) = y$ を満たす自己同相写像 $h : X \to X$ が存在）かつ $A_H(X) \neq \emptyset$ であるならば、$C_{\mathrm{CP}}(X) = X$ であり $(X, \tau)$ は $M_1$ 空間（`SPEC.md` §2.4 / `Proj.IsM1`）である。
(2)（$A_H$ 非空性と稠密性の同値還元）次の 2 条件は同値である：(a) 任意の空でない $M_3$ 空間 $Y$ に対して $A_H(Y) \neq \emptyset$；(b) 任意の $M_3$ 空間 $Z$ において $A_H(Z)$ は $Z$ で稠密である（同値に $\operatorname{int}_Z(K_H(Z)) = \emptyset$）。
(3)（非 $M_1$ 空間の二分岐構造還元）もし $(X, \tau)$ が $M_1$ 空間でないならば、次の (i), (ii) のいずれか一方が成り立つ：
  - (i) 開部分空間 $Y := \operatorname{int}_X(K_H(X)) \in \tau$ は空でない非 $M_1$ な $M_3$ 空間であって、$A_H(Y) = \emptyset$（すなわち $K_H(Y) = Y$）かつ $R_Y(Y) = R_X(X) \cap Y \neq \emptyset$ を満たす；
  - (ii) $R_X(X) \subseteq \operatorname{cl}_X(A_H(X)) \cap \operatorname{cl}_X(K_H(X)) = \partial_X(A_H(X))$ が成り立つ（とくに $R_X(X)$ のすべての点は $A_H(X)$ と $K_H(X)$ の双方の閉包に属する）。さらに追加して $R_X(X) \cap \operatorname{int}_X(\operatorname{cl}_X(K_H(X))) = \emptyset$ であれば、$R_X(X) \subseteq \partial_X(\operatorname{cl}_X(K_H(X)))$ は $X$ の疎閉集合（閉集合かつ $\operatorname{int}_X(R_X(X)) = \emptyset$）である。

## L-0217 [非形式検証済み/未着手] 証明: ledger/proofs/L-0217.md
仮定: []
宇宙レベル `Type 0` の位相空間に対する次の 2 命題：
- 命題 (i)：$\forall (X : \mathrm{Type}_0)\ \forall (\tau : \mathrm{TopologicalSpace}\ X),\ \mathrm{Proj.IsM1}(X, \tau) \to C_{\mathrm{CP}}(X) = X$；
- 命題 (ii)：$\forall (X : \mathrm{Type}_0)\ \forall (\tau : \mathrm{TopologicalSpace}\ X),\ X \neq \emptyset \land \mathrm{Proj.IsM1}(X, \tau) \to A_H(X) \neq \emptyset$
（ここで $C_{\mathrm{CP}}(X) := \{a \in X : \exists\,\text{単一 CP 開族 } \mathcal{U} \subseteq \tau,\ (\forall U \in \mathcal{U},\ a \in U) \land (\forall O \in \tau,\ (a \in O \implies \exists U \in \mathcal{U},\ U \subseteq O))\}$、$A_H(X) := \{a \in X : \exists\,\text{単一 CP 開族 } \mathcal{W} \subseteq \tau,\ (\forall W \in \mathcal{W},\ a \in \operatorname{cl}_X(W)) \land (\forall O \in \tau,\ (a \in O \implies \exists W \in \mathcal{W},\ W \subseteq O))\}$、$K_H(X) := X \setminus A_H(X)$）について、次が成り立つ：
1. (i) $\implies$ (ii)；
2. (i) $\iff \forall (X : \mathrm{Type}_0)\ \forall \tau,\ (\mathrm{Proj.IsM3}(X, \tau) \to (\mathrm{Proj.IsM1}(X, \tau) \iff C_{\mathrm{CP}}(X) = X))$；
3. (ii) $\iff \forall (X : \mathrm{Type}_0)\ \forall \tau,\ (\mathrm{Proj.IsM1}(X, \tau) \to \operatorname{cl}_X(A_H(X)) = X)$（後者は $\operatorname{int}_X(K_H(X)) = \emptyset$ と同値）。

## L-0254 [非形式検証済み/未着手] 証明: ledger/proofs/L-0254.md
仮定: ['$(X, \\tau)$ は任意の $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X = \\emptyset$ を許す）である。', '$D \\subseteq A_H(X)$ は任意の部分集合（(2) ではさらに $X$ で稠密）である。']
以下 $\mathbb{N} := \{0, 1, 2, \dots\}$ とし、単一 CP 族・$A_H(X), K_H(X), C_{\mathrm{CP}}(X), E_{\neg\mathrm{CP}}(X)$ は `[L-0184]` の通りに定める。$(X, \tau)$ を任意の $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X = \emptyset$ を許す）、$D \subseteq A_H(X)$ を任意の部分集合（$D = \emptyset$ 許容）、$p \in X$ を任意の点とする。このとき次が成り立つ：(1)（$D$-痕跡 CP 復元定理）閉集合からなる単一 CP 族 $\mathcal{T} \subseteq \mathcal{P}(X)$ が存在して、(i) 全 $T \in \mathcal{T}$ で $T = \operatorname{cl}_X(T \cap D)$、(ii) 全 $T \in \mathcal{T}$ で $p \in T$、(iii) 任意の $O \in \tau$（$p \in O$）に対しある $T \in \mathcal{T}$ で $T \subseteq O$ を満たすならば、$p \in A_H(X)$ である。さらに (ii') 全 $T \in \mathcal{T}$ で $p \in \operatorname{int}_X(T)$ を満たすならば、$p \in C_{\mathrm{CP}}(X)$ である。(2)（稠密 $D \subseteq A_H(X)$ 下の完全特徴付け）さらに $D \subseteq A_H(X)$ が $X$ で稠密（$\operatorname{cl}_X(D) = X$）ならば、任意の $p \in X$ に対し：(2a) $p \in A_H(X) \iff$ 部分集合族 $\mathcal{A} \subseteq \mathcal{P}(X)$ が存在して (a1) 全 $A \in \mathcal{A}$ で $p \in \operatorname{cl}_X(A \cap D)$、(a2) 任意 $O \in \tau$（$p \in O$）に対しある $A \in \mathcal{A}$ で $A \subseteq O$、(a3) $\{\operatorname{cl}_X(A \cap D) : A \in \mathcal{A}\}$ が $X$ の単一 CP 閉族である；(2b) $p \in C_{\mathrm{CP}}(X) \iff$ (a2)(a3) および (a1') 全 $A \in \mathcal{A}$ で $p \in \operatorname{int}_X(\operatorname{cl}_X(A \cap D))$ を満たす部分集合族 $\mathcal{A} \subseteq \mathcal{P}(X)$ が存在する；(2c) 任意の $p \in E_{\neg\mathrm{CP}}(X)$ に対し、$X$ における $p$ のいかなる閉近傍基 $\mathcal{B}_p$（単一 CP 不問）をとっても、閉集合族 $\{\operatorname{cl}_X(B \cap D) : B \in \mathcal{B}_p\}$ は $X$ の単一 CP 族ではない（とくに $p$ は正則閉単一 CP 閉近傍基を持たない）。(3)（`[L-0183]` の回収）閉集合 $K \subseteq X$ と点 $p \in X$ が $K \setminus \{p\} \subseteq A_H(X)$ かつ $p \in \operatorname{cl}_X(K \setminus \{p\})$ を満たすならば $p \in A_H(X)$ であり、さらに $p \in \operatorname{int}_X(K)$ ならば $p \in C_{\mathrm{CP}}(X)$ である。

## L-0263 [非形式検証済み/未着手] 証明: ledger/proofs/L-0263.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）である。', '(2) では $Z\\subseteq X$ は閉集合で、$(Z,\\tau_Z)$ は距離化可能である（$Z=\\emptyset$ を許す）。']
$\mathbb N=\{0,1,2,\dots\}$ とする。位相空間 $X$ の添字付き部分集合族 $\{A_i\}_{i\in I}$ が CP（単一の閉包保存族）とは、すべての $J\subseteq I$ で $\operatorname{cl}\bigcup_{i\in J}A_i=\bigcup_{i\in J}\operatorname{cl}A_i$ となることをいう。$\operatorname{cl},\operatorname{int}$ は $X$ でとる。$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）とする。このとき次が成り立つ。
(1)（点型単調正規作用素）$x\in U\in\tau$ であるすべての対 $(x,U)$ に開集合 $\mu(x,U)$ を対応させる写像 $\mu$ が存在して、(i) $x\in\mu(x,U)\subseteq U$、(ii) $\mu(x,U)\cap\mu(y,V)\neq\emptyset$ ならば $x\in V$ または $y\in U$、を満たす。
(2)（閉距離化可能集合に沿う CP 膨張作用素）$Z\subseteq X$ を閉集合で、部分空間 $(Z,\tau_Z)$ が距離化可能なもの（$Z=\emptyset$ を許す）とする。$X$ の閉集合の対 $(D,F)$ すべてに集合 $M(D,F)\subseteq X$ を対応させる写像 $M$ が存在して、次を満たす。
(a) $M(D,F)\cap F=\emptyset$。
(b) $(D\cap Z)\setminus F\subseteq\operatorname{int}M(D,F)$。
(c) $\{(D_i,F_i)\}_{i\in I}$ が閉集合の対の任意の添字付き族で、$\{D_i\}_{i\in I}$ が CP ならば、$\{D_i\cup M(D_i,F_i)\}_{i\in I}$ は閉集合からなる CP 族である（$\{F_i\}$ には何も仮定しない）。
(d) $M(D,F)\cap Z\subseteq\operatorname{cl}\operatorname{int}M(D,F)$。

## L-0264 [非形式検証済み/未着手] 証明: ledger/proofs/L-0264.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\\emptyset$ を許す）である。', '(1) では $X$ は閉集合列 $\\{Y_k\\}$ の和で、各 $Y_k$ に対して (a)–(d) を満たす写像 $M^{(k)}$ が存在する（$Y_k$ の距離化可能性は仮定しない）。', '(2) では $X$ は、部分空間として距離化可能な閉集合の可算和である。']
$\mathbb N=\{0,1,2,\dots\}$ とする。位相空間 $X$ の添字付き部分集合族 $\{A_i\}_{i\in I}$ が CP とは、すべての $J\subseteq I$ で $\operatorname{cl}\bigcup_{i\in J}A_i=\bigcup_{i\in J}\operatorname{cl}A_i$ となることをいう。$C_{\mathrm{CP}}(X)$ は、CP である開近傍基（開集合の CP 族で、全元が $p$ を含み、$p$ の任意の開近傍がその元を含むもの）を持つ点 $p\in X$ の全体とする。$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）とする。
(1)（貼り合わせ）$\{Y_k\}_{k\in\mathbb N}$ を $X$ の閉集合の列で $X=\bigcup_kY_k$ とする。各 $k$ について、$X$ の閉集合の対 $(D,F)$ に $X$ の部分集合を対応させる写像 $M^{(k)}$ が存在して、$Z:=Y_k$、$M:=M^{(k)}$ として次の (a)–(d) を満たすと仮定する。(a) $M(D,F)\cap F=\emptyset$。(b) $(D\cap Z)\setminus F\subseteq\operatorname{int}M(D,F)$。(c) 閉集合の対の族 $\{(D_i,F_i)\}_{i\in I}$ で $\{D_i\}_{i\in I}$ が CP なら、$\{D_i\cup M(D_i,F_i)\}_{i\in I}$ は閉集合からなる CP 族である。(d) $M(D,F)\cap Z\subseteq\operatorname{cl}\operatorname{int}M(D,F)$。このとき $C_{\mathrm{CP}}(X)=X$ である。
(2)（$F_\sigma$-距離化可能な $M_3$ 空間）$X=\bigcup_{k\in\mathbb N}Y_k$ で、各 $Y_k$ が $X$ の閉集合かつ部分空間として距離化可能（$Y_k=\emptyset$ を許す）ならば、$C_{\mathrm{CP}}(X)=X$ であり、`Proj.IsM1(X)` が成り立つ。

## L-0265 [非形式検証済み/未着手] 証明: ledger/proofs/L-0265.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\\emptyset$ を許す）である。', '(1) では $W\\in\\tau$、$W\\cap K_{\\mathrm{cl}}\\neq\\emptyset$。(2) では $A_H(X)=\\emptyset$。(3) では `¬Proj.IsM1(X)`。(4) では $K_{\\mathrm{cl}}\\neq\\emptyset$。']
位相空間が **$F_\sigma$-距離化可能**とは、その空間の閉集合の可算和 $\bigcup_{k\in\mathbb N}Y_k$ として表され、各 $Y_k$ が部分空間位相で距離化可能であることをいう（$Y_k=\emptyset$ を許す）。空間 $Z$ に対し、$A_H(Z)$、$K_H(Z)=Z\setminus A_H(Z)$、$C_{\mathrm{CP}}(Z)$ は `[L-0188]` の定義、残余核 $R_Z(Z)$ は `[L-0179]`（`[L-0189]`）の定義による。$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）とし、$K_{\mathrm{cl}}:=\operatorname{cl}_X(K_H(X))$ とおく。
(1) $W\in\tau$ が $W\cap K_{\mathrm{cl}}\neq\emptyset$ を満たすならば、部分空間 $W\cap K_{\mathrm{cl}}$ は $F_\sigma$-距離化可能でない。
(2) $A_H(X)=\emptyset$ ならば、$X$ の空でない開部分空間はどれも $F_\sigma$-距離化可能でない。
(3) $X$ が $M_1$ 空間でないならば、$R_X(X)\neq\emptyset$ であり、$R_X(X)$ の任意の点の任意の開近傍 $W$ に対し、$W\cap K_{\mathrm{cl}}$ は $F_\sigma$-距離化可能でない。
(4) $K_{\mathrm{cl}}\neq\emptyset$ ならば、$F:=K_{\mathrm{cl}}$ に対して `[L-0243]` の条件 (1)–(3) を満たす族 $\{K_{k,\alpha}:k\in\mathbb N,\ \alpha\in I_k\}$ は存在しない。したがって、`[L-0246]`(1) の仮定と `[L-0252]`(2) の仮定を満たす空間は存在しない。

## L-0266 [非形式検証済み/未着手] 証明: ledger/proofs/L-0266.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\\emptyset$ を許す）である。', '(1) では $O\\in\\tau$ で $K_H(X)\\cap O$ が $\\sigma$-離散である。(2) では $S$ が $\\sigma$-離散で $X\\setminus S\\subseteq A_H(X)$ である。(3) では $X$ が $M_1$ でなく、$A_H(X)$ が稠密で、$\\operatorname{int}_X(\\operatorname{cl}_X(K_H(X)))\\neq\\emptyset$ である。']
$\mathbb N=\{0,1,2,\dots\}$ とする。空間 $Z$ に対し、$A_H(Z)$、$K_H(Z)=Z\setminus A_H(Z)$、$C_{\mathrm{CP}}(Z)$ は `[L-0184]`・`[L-0188]` の定義による。部分集合 $S\subseteq Z$ が **$\sigma$-離散**とは、$S$ が高々可算個の集合 $L_n$ の和で、各 $L_n$ が部分空間位相で離散であることをいう（高々可算集合は $\sigma$-離散である）。$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）とする。
(1) $O\in\tau$ で $K_H(X)\cap O$ が $\sigma$-離散ならば、$K_H(X)\cap O=\emptyset$、$O\subseteq C_{\mathrm{CP}}(X)$、かつ部分空間 $(O,\tau_O)$ は $M_1$ 空間である。
(2) $S\subseteq X$ が $\sigma$-離散で、$X\setminus S$ の全点が $A_H(X)$ に属する（たとえば $X\setminus S$ の全点で $X$ が第一可算である）ならば、`Proj.IsM1(X)` が成り立つ。$S$ が閉であることも、$S$ の点についての条件も仮定しない。
(3) $X$ が `¬Proj.IsM1(X)`、$\operatorname{cl}_X(A_H(X))=X$、$U:=\operatorname{int}_X(\operatorname{cl}_X(K_H(X)))\neq\emptyset$ を満たす（`[L-0212]`・`[L-0257]` の仮定）ならば、すべての空でない開集合 $O\subseteq U$ で $K_H(X)\cap O$ は $\sigma$-離散でなく、とくに非可算である。したがって、`[L-0257]` の分岐 (1)(2) の $W$ と分岐 (3) の $U$ のどれについても、その空でない開部分空間 $O$ で $K_H(O)$ が $\sigma$-離散になることはない。

## L-0273 [非形式検証済み/未着手] 証明: ledger/proofs/L-0273.md
仮定: ['(1) では $(X,\\tau)$ は $M_1$ でない $M_3$ 空間である。(2) は仮定のない同値である。(3) では、$M_1$ でない $M_3$ 空間が存在すると仮定する。']
空間 $Z$ に対し、$A_H(Z)$、$K_H(Z)=Z\setminus A_H(Z)$ は `[L-0188]` の定義、$R_Z(Z)$ は `[L-0189]` の定義による。$F_\sigma$-距離化可能（部分空間として距離化可能な閉集合の可算和であること）は L-0265、$\sigma$-離散（高々可算個の離散部分空間の和であること）は L-0266 の定義による。空でない $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）$Y$ について、次の条件 (N) を考える。
(N) `¬Proj.IsM1(Y)`、$\operatorname{cl}_Y(K_H(Y))=Y$、かつ $Y$ の全ての空でない開集合 $O$ について、部分空間 $O$ は $F_\sigma$-距離化可能でなく、$K_H(Y)\cap O$ は $\sigma$-離散でない（とくに非可算である）。
このとき次が成り立つ。
(1) $(X,\tau)$ が $M_1$ でない $M_3$ 空間ならば、部分空間 $Y:=\operatorname{cl}_X(K_H(X))$ は空でない $M_3$ 空間で (N) を満たす。
(2) $M_1$ でない $M_3$ 空間が存在することと、(N) を満たす空でない $M_3$ 空間が存在することは同値である。
(3) $M_1$ でない $M_3$ 空間が存在するならば、(N) を満たす空でない $M_3$ 空間 $Y$ で、次の (i) または (ii) を満たすものが存在する。(i) $A_H(Y)=\emptyset$。(ii) $\emptyset\neq R_Y(Y)\subseteq\operatorname{cl}_Y(A_H(Y))$。
(N) を満たす空間が存在するかどうかは主張しない。

