# C-R14-09 依存補題の公開主張

## [L-0002] (非形式検証済み, formal=形式検証済み)
- 主張: 任意の位相空間 $(X, \tau)$ が $M_3$ 空間（すなわち $T_1$ 空間であり、かつ各開集合 $U \in \tau$ に開集合列 $\{S(U, n)\}_{n \in \mathbb{N}} \in \tau^{\mathbb{N}}$ を対応させる写像 $S$ で、(i) $U = \bigcup_{n \in \mathbb{N}} S(U, n) = \bigcup_{n \in \mathbb{N}} \overline{S(U, n)}$、(ii) $U \subseteq V \implies \forall n \in \mathbb{N},\ S(U, n) \subseteq S(V, n)$ を満たすものが存在する）であるならば、$(X, \tau)$ は $T_3$ 空間（すなわち $T_1$ 空間かつ正則空間）である。
- 仮定: $(X, \tau)$ は $M_3$ 空間である（SPEC.md §2.6 / Proj.IsM3）。

## [L-0007] (非形式検証済み, formal=形式検証済み)
- 主張: $(X, \tau)$ を $M_3$ 空間とする。このとき、各閉集合 $F \subseteq X$ と $n \in \mathbb{N}$ に開集合 $G(F, n) \in \tau$ を対応させる写像 $G$ が存在して、次をすべて満たす：(1) 各 $G(F, n)$ は開集合であり、$F \subseteq G(F, n+1) \subseteq G(F, n)$；(2) 閉集合 $F_1 \subseteq F_2$ に対し、任意の $n \in \mathbb{N}$ で $G(F_1, n) \subseteq G(F_2, n)$；(3) 任意の閉集合 $F$ に対し $F = \bigcap_{n \in \mathbb{N}} G(F, n) = \bigcap_{n \in \mathbb{N}} \overline{G(F, n)}$；(4) 任意の閉集合 $F \subseteq X$ と任意の $x \in X \setminus F$ に対し、ある $n \in \mathbb{N}$ が存在して $x \notin \overline{\bigcup_{y \in F} G(\{y\}, n)}$ が成り立つ（ここで $T_1$ 性より $\{y\}$ は閉集合である）。
- 仮定: $(X, \tau)$ は $M_3$ 空間である（SPEC.md §2.6 / Proj.IsM3）。

## [L-0024] (非形式検証済み, formal=未着手)
- 主張: 任意の $M_3$ 空間 $(X, \tau)$ は集団正規（collectionwise normal）である。すなわち、添字付けられた任意の離散閉集合族 $\{F_\alpha : \alpha \in A\}$（各 $F_\alpha$ は閉集合であり、任意の $z \in X$ に対し $\{\alpha \in A : O_z \cap F_\alpha \neq \emptyset\}$ の濃度が $\le 1$ となる開近傍 $O_z \in \tau$ が存在する）と、各 $\alpha \in A$ で $F_\alpha \subseteq W_\alpha$ を満たす開集合族 $\{W_\alpha : \alpha \in A\}$ が与えられたとき、添字付けられた離散開集合族 $\{U_\alpha : \alpha \in A\}$（各 $U_\alpha \in \tau$ であり、任意の $z \in X$ に対し $\{\alpha \in A : O'_z \cap U_\alpha \neq \emptyset\}$ の濃度が $\le 1$ となる開近傍 $O'_z \in \tau$ が存在する）であって、すべての $\alpha \in A$ で $F_\alpha \subseteq U_\alpha \subseteq W_\alpha$ を満たすものが存在する。
- 仮定: $(X, \tau)$ は $M_3$ 空間（SPEC.md §2.6 / Proj.IsM3）である。 / $\{F_\alpha : \alpha \in A\}$ は離散閉集合族であり、各 $\alpha \in A$ で $F_\alpha \subseteq W_\alpha \in \tau$ である。

## [L-0073] (非形式検証済み, formal=未着手)
- 主張: $(X, \tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）、$\mathcal{B} \subseteq \mathcal{P}(X)$ を閉集合の閉包保存（CP）族とする（$\mathbb{N} := \{0, 1, 2, \dots\}$）。このとき、各 $D_n \subseteq X$（$n \in \mathbb{N}$）が $X$ で閉集合かつ離散部分空間であるような集合列 $\{D_n\}_{n \in \mathbb{N}}$ が存在し、$D := \bigcup_{n \in \mathbb{N}} D_n$ は $X$ で稠密（$\overline{D} = X$）であり、かつすべての $B \in \mathcal{B}$ に対して $\overline{B \cap D} = B$ が成り立つ。
- 仮定: $(X, \tau)$ は $M_3$ 空間（`Proj.IsM3`）であり、$\mathcal{B} \subseteq \mathcal{P}(X)$ は閉集合からなる閉包保存族である。

## [C-R14-07] (同一ラウンド R14 独立検証済み先行補題)
- 主張: `(X, τ)` を `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）とする。このとき任意の点 `p ∈ X` は `X` において単一の閉包保存（CP）閉近傍基 `ℬ ⊆ 𝒫(X)`（すなわち、閉集合からなる単一の CP 族 `ℬ` であって、(i) すべての `B ∈ ℬ` で `p ∈ int_X(B)`、かつ (ii) 任意の開集合 `O ∈ τ`（`p ∈ O`）に対しある `B ∈ ℬ` で `B ⊆ O` を満たす族）を持つ。
- 仮定: `(X, τ)` は `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）である（`X = ∅` のときは空に真）。

