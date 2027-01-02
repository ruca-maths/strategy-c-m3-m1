# C-R14-06 依存補題の公開主張

## [L-0002] (非形式検証済み, formal=形式検証済み)
- 主張: 任意の位相空間 $(X, \tau)$ が $M_3$ 空間（すなわち $T_1$ 空間であり、かつ各開集合 $U \in \tau$ に開集合列 $\{S(U, n)\}_{n \in \mathbb{N}} \in \tau^{\mathbb{N}}$ を対応させる写像 $S$ で、(i) $U = \bigcup_{n \in \mathbb{N}} S(U, n) = \bigcup_{n \in \mathbb{N}} \overline{S(U, n)}$、(ii) $U \subseteq V \implies \forall n \in \mathbb{N},\ S(U, n) \subseteq S(V, n)$ を満たすものが存在する）であるならば、$(X, \tau)$ は $T_3$ 空間（すなわち $T_1$ 空間かつ正則空間）である。
- 仮定: $(X, \tau)$ は $M_3$ 空間である（SPEC.md §2.6 / Proj.IsM3）。

## [L-0026] (非形式検証済み, formal=形式検証済み)
- 主張: 閉包保存性の3つの保存則が成り立つ：(a)（局所有限貼合せ）位相空間 $(X, \tau)$ において、添字付けられた局所有限な部分集合族 $\{W_\alpha : \alpha \in A\}$（任意の $z \in X$ に対し $\{\alpha \in A : Q_z \cap W_\alpha \neq \emptyset\}$ が有限となる開近傍 $Q_z \in \tau$ が存在）と、各 $\alpha \in A$ に対する閉包保存族 $\mathcal{C}_\alpha \subseteq \mathcal{P}(X)$ で $\forall C \in \mathcal{C}_\alpha,\ C \subseteq W_\alpha$ を満たすものが与えられたとき、$\mathcal{C} := \bigcup_{\alpha \in A} \mathcal{C}_\alpha$ も閉包保存族である；(b)（$G(F, n)$ による境界制御階層貼合せ）$M_3$ 空間 $(X, \tau)$ の閉集合 $F \subseteq X$ と `[L-0007]` の閉層化 $G$ に対し、各 $n \in \mathbb{N}$ で $\mathcal{C}_n \subseteq \{U \in \tau : U \subseteq G(F, n)\}$ が閉包保存族ならば、$\mathcal{O} := \{\bigcup_{n \in \mathbb{N}} C_n \mid (\forall n \in \mathbb{N},\ C_n \in \mathcal{C}_n) \land F \subseteq \bigcup_{n \in \mathbb{N}} C_n\}$ は閉包保存な開集合族である；(c)（直積の閉包保存性）2つの位相空間 $(X, \tau_X), (Y, \tau_Y)$ において $\mathcal{A} \subseteq \mathcal{P}(X), \mathcal{B} \subseteq \mathcal{P}(Y)$ がそれぞれ閉包保存族ならば、$\mathcal{A} \times_{\mathrm{prod}} \mathcal{B} := \{A \times B : A \in \mathcal{A},\ B \in \mathcal{B}\}$ は直積空間 $X \times Y$ の閉包保存族である。
- 仮定: 一般位相空間（(b) のみ $M_3$ 空間 $(X, \tau)$ および閉集合 $F \subseteq X$ を仮定する）。

## [L-0053] (非形式検証済み, formal=形式検証済み)
- 主張: $(X, \tau)$ を位相空間とし、部分集合 $S \subseteq X$ の閉包保存（CP）外開基とは CP 開族 $\mathcal{O}_S \subseteq \tau$ で $\forall O \in \mathcal{O}_S,\ S \subseteq O$ かつ $\forall W \in \tau,\ (S \subseteq W \implies \exists O \in \mathcal{O}_S,\ S \subseteq O \subseteq W)$ を満たすもの、$\sigma$-CP 外開基とは同様の 2 条件を満たす $\sigma$-CP 開族 $\mathcal{O}_S = \bigcup_{n \in \mathbb{N}} \mathcal{O}_{S, n}$ をいう。このとき次が成り立つ：(a) $\mathcal{W} \subseteq \mathcal{P}(X)$ が閉集合からなる CP 族であり、すべての $W \in \mathcal{W}$ が正則閉集合（$\overline{\operatorname{int}(W)} = W$）ならば、開集合族 $\{\operatorname{int}(W) : W \in \mathcal{W}\}$ は CP 開族である；(b) $H \subseteq X$ を閉集合とし、$M := \operatorname{Bd}(H) = H \setminus \operatorname{int}(H)$ とおく。このとき $M$ は疎閉集合（閉集合かつ $\operatorname{int}(M) = \emptyset$）であり、もし $M$ が CP 外開基（または $\sigma$-CP 外開基）を持つならば、$H$ も CP 外開基（または $\sigma$-CP 外開基）を持つ。
- 仮定: $(X, \tau)$ は任意の位相空間である。

## [C-R14-03] (同一ラウンド R14 独立検証済み先行補題)
- 主張: `(X, τ)` を `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）とする。部分集合 `A ⊆ X` に対し、述語 `I(A)` を「`X` の `σ`-閉包保存（`σ`-CP）開集合族 `ℬ = ⋃_{n ∈ ℕ} ℬ_n ⊆ τ` が存在して、任意の `x ∈ A` と任意の開集合 `U ∈ τ`（`x ∈ U`）に対してある `B ∈ ℬ` が存在し `x ∈ B ⊆ U` を満たすこと」と定義する。このとき次が成り立つ：(1)（部分集合への遺伝）`A' ⊆ A ⊆ X` かつ `I(A)` ならば `I(A')`（また `I(∅)` は常に成り立つ）；(2)（可算和の保存）部分集合列 `{A_k}_{k ∈ ℕ}` のすべての `k ∈ ℕ` で `I(A_k)` が成り立つならば `I(⋃_{k ∈ ℕ} A_k)`；(3)（局所有限和の保存）添字集合 `Λ` に対する部分集合族 `{A_λ : λ ∈ Λ}` が `X` で局所有限（任意の `z ∈ X` に対し `{λ ∈ Λ : P_z ∩ A_λ ≠ ∅}` が有限となる開近傍 `P_z ∈ τ` が存在）であり、すべての `λ ∈ Λ` で `I(A_λ)` が成り立つならば `I(⋃_{λ ∈ Λ} A_λ)`；(4)（相対開被覆による局所化）`A ⊆ X` に対し、`A` の相対開集合（部分空間位相 `τ_A` の開集合）からなる被覆 `𝒱`（`⋃ 𝒱 = A`）のすべての元 `V ∈ 𝒱` が `I(V)` を満たすならば `I(A)` が成り立つ。
- 仮定: `(X, τ)` は `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）である（`X = ∅` を許す）。

## [C-R14-04] (同一ラウンド R14 独立検証済み先行補題)
- 主張: `(X, τ)` を `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）とし、`E_{¬CP} := {x ∈ X : x は X において閉包保存（CP）な開近傍基を持たない}` とおく。また部分集合 `A ⊆ X` に対する述語 `I(A)` を「`X` の `σ`-CP 開族 `ℬ = ⋃_{n ∈ ℕ} ℬ_n ⊆ τ` が存在し、任意の `x ∈ A` と開集合 `U ∈ τ`（`x ∈ U`）に対しある `B ∈ ℬ` で `x ∈ B ⊆ U` を満たすこと」（`[C-R14-03]`）と定義する。このとき次が成り立つ：(1) `I(X ∖ cl_X(E_{¬CP}))` が成り立つ。(2) 任意の部分集合 `A ⊆ X` に対し、`A` において相対閉な部分集合 `R(A) ⊆ A`（具体的には `R(A) := A ∖ ⋃ {W ⊆ A : W は A で相対開かつ I(W)}`）が存在して、`I(A ∖ R(A))` が成り立ち、かつ `R(A)` の任意の空でない相対開部分集合 `V ⊆ R(A)` に対して `I(V)` は偽である。(3) 任意の部分集合 `A ⊆ X` に対し `I(A) ⇔ R(A) = ∅` が成り立つ。さらに `R(X)` は `X` の閉集合であり `R(X) ⊆ cl_X(E_{¬CP})` を満たす。
- 仮定: `(X, τ)` は `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）である（`X = ∅` を許す）。

