# C-R14-10 依存補題の公開主張

## [L-0002] (非形式検証済み, formal=形式検証済み)
- 主張: 任意の位相空間 $(X, \tau)$ が $M_3$ 空間（すなわち $T_1$ 空間であり、かつ各開集合 $U \in \tau$ に開集合列 $\{S(U, n)\}_{n \in \mathbb{N}} \in \tau^{\mathbb{N}}$ を対応させる写像 $S$ で、(i) $U = \bigcup_{n \in \mathbb{N}} S(U, n) = \bigcup_{n \in \mathbb{N}} \overline{S(U, n)}$、(ii) $U \subseteq V \implies \forall n \in \mathbb{N},\ S(U, n) \subseteq S(V, n)$ を満たすものが存在する）であるならば、$(X, \tau)$ は $T_3$ 空間（すなわち $T_1$ 空間かつ正則空間）である。
- 仮定: $(X, \tau)$ は $M_3$ 空間である（SPEC.md §2.6 / Proj.IsM3）。

## [C-R14-09] (同一ラウンド R14 独立検証済み先行補題)
- 主張: `(X, τ)` を `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）とし、`A_H := {a ∈ X : 単一 CP 開族 𝒲(a) ⊆ τ が存在し、∀ W ∈ 𝒲(a), a ∈ cl_X(W) かつ ∀ O ∈ τ, (a ∈ O ⇒ ∃ W ∈ 𝒲(a), W ⊆ O)}` および `C_{CP} := {a ∈ X : a は X において単一 CP 開近傍基を持つ}` とおく。もし閉集合 `K ⊆ X` と点 `p ∈ X` が `K ∖ {p} ⊆ A_H` かつ `p ∈ cl_X(K ∖ {p})` を満たすならば、`p ∈ A_H` である。さらに `p ∈ int_X(K)` ならば `p ∈ C_{CP}` である。
- 仮定: `(X, τ)` は `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）である。 / `K ⊆ X` は閉集合、`p ∈ X` は点であり、`K ∖ {p} ⊆ A_H` かつ `p ∈ cl_X(K ∖ {p})` を満たす。

