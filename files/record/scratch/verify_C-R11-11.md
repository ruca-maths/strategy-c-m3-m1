# Lemma Verification Input (mode: lemma)

- provisional_id: C-R11-11
- mode: lemma

## Statement
1. （閉非 CP 領域の外部における閉 CP 族の局所開 CP 近似定理）：`(X, τ)` を `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）とし、`E ⊆ X` を閉集合（非可算・非コンパクト・非閉離散を許す）であって、すべての点 `x ∈ X ∖ E` が `X` において CP 開近傍基 `𝒰(x) ⊆ τ` を持つものとする（すなわち非 CP 点集合は閉集合 `E` 内に局在している）。このとき、`X` における任意の閉集合の CP 族 `ℬ ⊆ 𝒫(X)` と部分族 `ℬ_disj := {B ∈ ℬ : B ∩ E = ∅}` に対して、開集合の CP 族 `𝒪 ⊆ τ` が存在して次を満たす：任意の `B ∈ ℬ_disj` と任意の開集合 `O ∈ τ`（`B ⊆ O`）に対して、ある `U ∈ 𝒪` が存在して `int_X(B) ⊆ U ⊆ O` が成り立つ。
2. （非疎閉を含む `E` 外閉集合の閉近傍基から開外開基への変換）：上記 (1) と同じ仮定の下で、`M ⊆ X ∖ E` を `X` の閉集合（`int_X(M) ≠ ∅` を許す）とする。もし `M` が `X` において CP 閉近傍基（resp. `σ`-CP 閉近傍基）を持つならば（すなわち閉集合からなる CP 族 `ℬ`、resp. `σ`-CP 族 `ℬ = ⋃_{k ∈ ℕ} ℬ_k` であって、`∀ B ∈ ℬ, M ⊆ int_X(B)` かつ `∀ O ∈ τ, (M ⊆ O ⇒ ∃ B ∈ ℬ, B ⊆ O)` を満たすものが存在するならば）、`M` は `X` において CP 開外開基（resp. `σ`-CP 開外開基）を持つ。

## Hypotheses
- `(X, τ)` は `M₃` 空間、`E ⊆ X` は `X ∖ E` のすべての点が `X` で CP 開近傍基を持つ閉集合である。
- (1) では `ℬ` は閉集合からなる CP 族、(2) では `M ⊆ X ∖ E` は CP（resp. `σ`-CP）閉近傍基を持つ閉集合である。

## Unverified Premises Declared by Candidate
- 選択公理（`Classical.choice` / 可算選択公理：ステップ 4, 6 の選択および `[L-0007]`, `[L-0013]`, `[L-0024]`, `[L-0073]` を経由）

## Depends On (Public Statements Only)
### L-0002 (formal_status: 形式検証済み)
**Statement**: 任意の位相空間 $(X, \tau)$ が $M_3$ 空間（すなわち $T_1$ 空間であり、かつ各開集合 $U \in \tau$ に開集合列 $\{S(U, n)\}_{n \in \mathbb{N}} \in \tau^{\mathbb{N}}$ を対応させる写像 $S$ で、(i) $U = \bigcup_{n \in \mathbb{N}} S(U, n) = \bigcup_{n \in \mathbb{N}} \overline{S(U, n)}$、(ii) $U \subseteq V \implies \forall n \in \mathbb{N},\ S(U, n) \subseteq S(V, n)$ を満たすものが存在する）であるならば、$(X, \tau)$ は $T_3$ 空間（すなわち $T_1$ 空間かつ正則空間）である。
**Hypotheses**:
- $(X, \tau)$ は $M_3$ 空間である（SPEC.md §2.6 / Proj.IsM3）。

### L-0004 (formal_status: 検証済み)
**Statement**: 位相空間 $(X, \tau)$ と任意の部分集合 $Y \subseteq X$（部分空間位相 $\tau_Y := \{U \cap Y : U \in \tau\}$ を備える）について、$(X, \tau)$ における閉包を $\overline{\cdot}^X$、$(Y, \tau_Y)$ における閉包を $\overline{\cdot}^Y$ と表すとき、次が成り立つ：(1) 任意の部分集合 $A \subseteq Y$ に対し、$\overline{A}^Y = \overline{A}^X \cap Y$；(2) 任意の部分集合 $W \subseteq Y$ に対し $\widetilde{W} := X \setminus \overline{Y \setminus W}^X$ とおくと、(a) $\widetilde{W} \in \tau$、(b) $W_1 \subseteq W_2 \subseteq Y \implies \widetilde{W_1} \subseteq \widetilde{W_2}$、(c) $W \in \tau_Y \implies \widetilde{W} \cap Y = W$。
**Hypotheses**:
- $(X, \tau)$ は位相空間であり、$Y \subseteq X$ は部分空間位相 $\tau_Y := \{U \cap Y : U \in \tau\}$ を備える。

### L-0005 (formal_status: 形式検証済み)
**Statement**: 任意の位相空間 $(X, \tau)$ が $M_3$ 空間であり、$Y \subseteq X$ が任意の部分集合であるとき、部分空間 $(Y, \tau_Y)$（ここで $\tau_Y := \{U \cap Y : U \in \tau\}$）も $M_3$ 空間である。
**Hypotheses**:
- $(X, \tau)$ は $M_3$ 空間である（SPEC.md §2.6 / Proj.IsM3）。
- $Y \subseteq X$ は部分空間位相 $\tau_Y = \{U \cap Y : U \in \tau\}$ を備える任意の部分集合である。

### L-0007 (formal_status: 形式検証済み)
**Statement**: $(X, \tau)$ を $M_3$ 空間とする。このとき、各閉集合 $F \subseteq X$ と $n \in \mathbb{N}$ に開集合 $G(F, n) \in \tau$ を対応させる写像 $G$ が存在して、次をすべて満たす：(1) 各 $G(F, n)$ は開集合であり、$F \subseteq G(F, n+1) \subseteq G(F, n)$；(2) 閉集合 $F_1 \subseteq F_2$ に対し、任意の $n \in \mathbb{N}$ で $G(F_1, n) \subseteq G(F_2, n)$；(3) 任意の閉集合 $F$ に対し $F = \bigcap_{n \in \mathbb{N}} G(F, n) = \bigcap_{n \in \mathbb{N}} \overline{G(F, n)}$；(4) 任意の閉集合 $F \subseteq X$ と任意の $x \in X \setminus F$ に対し、ある $n \in \mathbb{N}$ が存在して $x \notin \overline{\bigcup_{y \in F} G(\{y\}, n)}$ が成り立つ（ここで $T_1$ 性より $\{y\}$ は閉集合である）。
**Hypotheses**:
- $(X, \tau)$ は $M_3$ 空間である（SPEC.md §2.6 / Proj.IsM3）。

### L-0013 (formal_status: 検証済み)
**Statement**: 任意の $M_3$ 空間 $(X, \tau)$ は完全正規（すべての開集合が $F_\sigma$ 集合、すなわち閉集合の可算和であり、かつ正規空間）であり、さらに単調正規である。すなわち、互いに素な閉集合の組 $(A, B)$ に開集合 $H(A, B) \in \tau$ を割り当てる写像が存在して、(i) $A \subseteq H(A, B) \subseteq \overline{H(A, B)} \subseteq X \setminus B$、(ii) 閉集合の組 $(A, B), (A', B')$ が $A \cap B = \emptyset$, $A' \cap B' = \emptyset$, $A \subseteq A'$, $B' \subseteq B$ を満たせば $H(A, B) \subseteq H(A', B')$ が成り立つ。
**Hypotheses**:
- $(X, \tau)$ は $M_3$ 空間である（SPEC.md §2.6 / Proj.IsM3）。

### L-0024 (formal_status: 未着手)
**Statement**: 任意の $M_3$ 空間 $(X, \tau)$ は集団正規（collectionwise normal）である。すなわち、添字付けられた任意の離散閉集合族 $\{F_\alpha : \alpha \in A\}$（各 $F_\alpha$ は閉集合であり、任意の $z \in X$ に対し $\{\alpha \in A : O_z \cap F_\alpha \neq \emptyset\}$ の濃度が $\le 1$ となる開近傍 $O_z \in \tau$ が存在する）と、各 $\alpha \in A$ で $F_\alpha \subseteq W_\alpha$ を満たす開集合族 $\{W_\alpha : \alpha \in A\}$ が与えられたとき、添字付けられた離散開集合族 $\{U_\alpha : \alpha \in A\}$（各 $U_\alpha \in \tau$ であり、任意の $z \in X$ に対し $\{\alpha \in A : O'_z \cap U_\alpha \neq \emptyset\}$ の濃度が $\le 1$ となる開近傍 $O'_z \in \tau$ が存在する）であって、すべての $\alpha \in A$ で $F_\alpha \subseteq U_\alpha \subseteq W_\alpha$ を満たすものが存在する。
**Hypotheses**:
- $(X, \tau)$ は $M_3$ 空間（SPEC.md §2.6 / Proj.IsM3）である。
- $\{F_\alpha : \alpha \in A\}$ は離散閉集合族であり、各 $\alpha \in A$ で $F_\alpha \subseteq W_\alpha \in \tau$ である。

### L-0053 (formal_status: 未着手)
**Statement**: $(X, \tau)$ を位相空間とし、部分集合 $S \subseteq X$ の閉包保存（CP）外開基とは CP 開族 $\mathcal{O}_S \subseteq \tau$ で $\forall O \in \mathcal{O}_S,\ S \subseteq O$ かつ $\forall W \in \tau,\ (S \subseteq W \implies \exists O \in \mathcal{O}_S,\ S \subseteq O \subseteq W)$ を満たすもの、$\sigma$-CP 外開基とは同様の 2 条件を満たす $\sigma$-CP 開族 $\mathcal{O}_S = \bigcup_{n \in \mathbb{N}} \mathcal{O}_{S, n}$ をいう。このとき次が成り立つ：(a) $\mathcal{W} \subseteq \mathcal{P}(X)$ が閉集合からなる CP 族であり、すべての $W \in \mathcal{W}$ が正則閉集合（$\overline{\operatorname{int}(W)} = W$）ならば、開集合族 $\{\operatorname{int}(W) : W \in \mathcal{W}\}$ は CP 開族である；(b) $H \subseteq X$ を閉集合とし、$M := \operatorname{Bd}(H) = H \setminus \operatorname{int}(H)$ とおく。このとき $M$ は疎閉集合（閉集合かつ $\operatorname{int}(M) = \emptyset$）であり、もし $M$ が CP 外開基（または $\sigma$-CP 外開基）を持つならば、$H$ も CP 外開基（または $\sigma$-CP 外開基）を持つ。
**Hypotheses**:
- $(X, \tau)$ は任意の位相空間である。

### L-0073 (formal_status: 未着手)
**Statement**: $(X, \tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）、$\mathcal{B} \subseteq \mathcal{P}(X)$ を閉集合の閉包保存（CP）族とする（$\mathbb{N} := \{0, 1, 2, \dots\}$）。このとき、各 $D_n \subseteq X$（$n \in \mathbb{N}$）が $X$ で閉集合かつ離散部分空間であるような集合列 $\{D_n\}_{n \in \mathbb{N}}$ が存在し、$D := \bigcup_{n \in \mathbb{N}} D_n$ は $X$ で稠密（$\overline{D} = X$）であり、かつすべての $B \in \mathcal{B}$ に対して $\overline{B \cap D} = B$ が成り立つ。
**Hypotheses**:
- $(X, \tau)$ は $M_3$ 空間（`Proj.IsM3`）であり、$\mathcal{B} \subseteq \mathcal{P}(X)$ は閉集合からなる閉包保存族である。

## Proof
1. （(1) の証明：退化ケースと開部分空間 `Y := X ∖ E` への制限）：`X = ∅` のときは `𝒪 := ∅` とおけば空に成立する。`E = X`（`X ≠ ∅`）のときは `ℬ_disj ⊆ {∅}` ゆえ `𝒪 := {∅}` とおけば `int_X(∅) = ∅ ⊆ ∅ ⊆ O` により成立する。以下 `X ≠ ∅` かつ `Y := X ∖ E ≠ ∅` とする。`E` は閉集合ゆえ `Y ∈ τ` であり、`[L-0005]` より `(Y, τ_Y)` は `M₃` 空間である。また各 `x ∈ Y` に対し `𝒰'(x) := {U ∈ 𝒰(x) : U ⊆ Y} ⊆ τ_Y` とおくと、`Y ∈ τ` と `[L-0004]`(1) により `𝒰'(x)` は `(Y, τ_Y)` における `x` の CP 開近傍基をなし、かつ各 `U ∈ 𝒰'(x)` は `X` で開かつ `𝒰(x)` は `X` で CP 族である。ここで `ℬ_Y := ℬ_disj ∖ {∅} = {B ∈ ℬ : ∅ ≠ B ⊆ Y}` とおく。`ℬ_Y = ∅` のときは `ℬ_disj ⊆ {∅}` ゆえ `𝒪 := {∅}` で成立する。以下 `ℬ_Y ≠ ∅` とする。各 `B ∈ ℬ_Y` は `X` で閉かつ `B ⊆ Y` ゆえ `Y` でも閉集合であり、任意の部分族 `𝒜 ⊆ ℬ_Y` に対し `[L-0004]`(1) と `ℬ` の `X` での CP 性から `cl_Y(⋃_{B ∈ 𝒜} B) = cl_X(⋃_{B ∈ 𝒜} B) ∩ Y = (⋃_{B ∈ 𝒜} cl_X(B)) ∩ Y = ⋃_{B ∈ 𝒜} cl_Y(B)` となるため、`ℬ_Y` は `(Y, τ_Y)` における閉集合の CP 族である。
2. （`[L-0073]`・`[L-0024]` の `Y` での適用）：`(Y, τ_Y)` と `ℬ_Y` に `[L-0073]` を適用し、各 `D_n ⊆ Y`（`n ∈ ℕ`）が `Y` で閉かつ離散であるような集合列 `{D_n}_{n ∈ ℕ}` であって `D := ⋃_{n ∈ ℕ} D_n` がすべての `B ∈ ℬ_Y` について `cl_Y(B ∩ D) = B` を満たすものをとる。各 `B ∈ ℬ_Y` は `X` で閉かつ `B ⊆ Y` ゆえ、`B = cl_Y(B ∩ D) = cl_X(B ∩ D) ∩ Y ⊆ cl_X(B ∩ D) ⊆ B` すなわち `cl_X(B ∩ D) = B` が成り立つ。また各 `n ∈ ℕ` で `D_n` が `Y` で閉かつ離散であり、`[L-0002]` より `Y` が `T₁` 空間であるため、`{{p} : p ∈ D_n}` は `Y` の離散閉集合族をなす。`[L-0024]` を `(Y, τ_Y)` に適用し（`D_n = ∅` なら空族）、`p ∈ V_n(p) ∈ τ_Y` を満たす `Y`-離散開集合族 `{V_n(p) : p ∈ D_n}` をとる（`Y ∈ τ` ゆえ各 `V_n(p) ∈ τ`）。
3. （単調正規分離を組み込んだ開族 `𝒲` の構成）：`[L-0007]` より `(X, τ)` の閉層化写像 `G_X` を、`[L-0013]` より `(X, τ)` の単調正規分離作用素 `H_X` を固定する。各 `B ∈ ℬ_Y` に対し `E_B := X`（`E = ∅` のとき）、`E_B := H_X(B, E)`（`E ≠ ∅` のとき）とおく（`E ≠ ∅` なら `B ∩ E = ∅` ゆえ `[L-0013]`(i) より `B ⊆ E_B ⊆ cl_X(E_B) ⊆ X ∖ E = Y`）。ここで開集合族 `𝒲 ⊆ τ` を次のように定義する：`W ∈ 𝒲` とは、ある `B ∈ ℬ_Y` と、各 `n ∈ ℕ`・各 `p ∈ D_n ∩ B` に対する元 `U_{n, p} ∈ 𝒰'(p)`（`U_{n, p} ⊆ E_B ∩ G_X({p}, n) ∩ V_n(p)`）が存在して `W = ⋃_{n ∈ ℕ} ⋃_{p ∈ D_n ∩ B} U_{n, p}` と表されることである。このとき任意の `p ∈ B ∩ D` に対しある `n ∈ ℕ` で `p ∈ D_n ∩ B` かつ `p ∈ U_{n, p} ⊆ W` ゆえ `B ∩ D ⊆ W`、したがってステップ 2 より `B = cl_X(B ∩ D) ⊆ cl_X(W)` が成り立つ。
4. （`𝒲` の `X` における CP 性）：任意の部分族 `𝒲' ⊆ 𝒲` をとる。`𝒲' = ∅` なら自明ゆえ `𝒲' ≠ ∅` とし、選択公理により各 `W ∈ 𝒲'` に表現 `(B_W, {U_{W, n, p}})` を 1 組固定する。任意の `x ∈ cl_X(⋃_{W ∈ 𝒲'} W)` をとり、`F := ⋃_{W ∈ 𝒲'} B_W` とおく。`ℬ_Y ⊆ ℬ` は `X` の閉集合の CP 族ゆえ `F` は `X` で閉集合であり、`𝒲' ≠ ∅` かつ全 `B_W ∈ ℬ_Y` が非空かつ `Y` に含まれるため `∅ ≠ F ⊆ Y`（すなわち `F ∩ E = ∅`）である。
   - 場合 4a：`x ∈ F` のとき、ある `W₀ ∈ 𝒲'` で `x ∈ B_{W₀}` となり、ステップ 3 より `B_{W₀} ⊆ cl_X(W₀)` ゆえ `x ∈ cl_X(W₀)` である。
   - 場合 4b：`x ∉ F` のとき。まず `x ∈ Y` であることを確かめる：`E = ∅` なら `Y = X` より自明；`E ≠ ∅` なら、すべての `W ∈ 𝒲'` で `B_W ⊆ F` かつ `F ∩ E = ∅` ゆえ `[L-0013]`(ii) の単調性により `E_{B_W} = H_X(B_W, E) ⊆ H_X(F, E)` である。したがって `⋃_{W ∈ 𝒲'} W ⊆ H_X(F, E)` であり、`[L-0013]`(i) より `x ∈ cl_X(⋃_{W ∈ 𝒲'} W) ⊆ cl_X(H_X(F, E)) ⊆ X ∖ E = Y` となる。次に `x ∈ Y ∖ F` に対し、`[L-0007]`(4) よりある `n₀ ∈ ℕ` が存在して `x ∉ cl_X(⋃_{y ∈ F} G_X({y}, n₀))` が成り立つ。`[L-0007]`(1) より任意の `n ≥ n₀`、`W ∈ 𝒲'`、`p ∈ D_n ∩ B_W ⊆ F` に対して `U_{W, n, p} ⊆ G_X({p}, n) ⊆ G_X({p}, n₀) ⊆ ⋃_{y ∈ F} G_X({y}, n₀)` ゆえ、`A_{≥ n₀} := ⋃_{W ∈ 𝒲'} ⋃_{n ≥ n₀} ⋃_{p ∈ D_n ∩ B_W} U_{W, n, p}` は `x ∉ cl_X(A_{≥ n₀})` を満たす。ゆえに `n₀ ≥ 1` であり、有限和の閉包分配よりある `n < n₀` に対し `x ∈ cl_X(⋃_{p ∈ D_n} C_p)`（ここに `C_p := ⋃ {U_{W, n, p} : W ∈ 𝒲', p ∈ D_n ∩ B_W}`）が成り立つ。各 `C_p ⊆ V_n(p)` であり、`x ∈ Y` かつ `{V_n(p) : p ∈ D_n}` は `Y` の離散開族（`Y ∈ τ`）ゆえ、`x` の開近傍 `O_x ∈ τ_Y ⊆ τ` が高々 1 個の `p₀ ∈ D_n` についてしか `V_n(p)` と交わらない。もし該当 `p₀` がないか `x ∉ cl_X(C_{p₀})` ならば `O_x` または `O_x ∖ cl_X(C_{p₀})` が `⋃_{p ∈ D_n} C_p` と交わらず矛盾するため、ある `p₀ ∈ D_n` で `x ∈ cl_X(C_{p₀})` である。`{U_{W, n, p₀} : W ∈ 𝒲', p₀ ∈ D_n ∩ B_W} ⊆ 𝒰'(p₀) ⊆ 𝒰(p₀)` かつ `𝒰(p₀)` は `X` で CP 族ゆえ、ある `W₁ ∈ 𝒲'` で `x ∈ cl_X(U_{W₁, n, p₀}) ⊆ cl_X(W₁)` を得る。
   以上より `𝒲` は `X` の CP 開族である。
5. （(1) の結論：正則閉内部への移行と包含検証）：各 `W ∈ 𝒲` は開集合ゆえ `cl_X(W) = cl_X(int_X(cl_X(W)))` は正則閉集合であり、`𝒲` の CP 性から `{cl_X(W) : W ∈ 𝒲}` も CP 閉族であるため、`[L-0053]`(a) より `{int_X(cl_X(W)) : W ∈ 𝒲}` は `X` の CP 開族である。よって `𝒪 := {∅} ∪ {int_X(cl_X(W)) : W ∈ 𝒲} ⊆ τ` も `X` の CP 開族である（空集合の追加は任意部分族の閉包和に影響しない）。いま任意の `B ∈ ℬ_disj` と任意の `O ∈ τ`（`B ⊆ O`）をとる。`B = ∅` なら `U := ∅ ∈ 𝒪` が `int_X(∅) = ∅ ⊆ U ⊆ O` を満たす。`B ≠ ∅`（よって `B ∈ ℬ_Y`）のとき、閉集合 `C := (X ∖ O) ∪ E` は `B ∩ C = ∅` を満たす。`C = ∅`（すなわち `O = X` かつ `E = ∅`）なら `O₁ := X` とおき、`C ≠ ∅` なら `O₁ := H_X(B, C) ∈ τ` とおく。すると常に `B ⊆ O₁ ⊆ cl_X(O₁) ⊆ X ∖ C ⊆ O` であり、かつ `E ⊆ C` と `[L-0013]`(ii)（`E = ∅` のときは `O₁ ⊆ X = E_B`）により `O₁ ⊆ E_B` が成り立つ。各 `n ∈ ℕ` と各 `p ∈ D_n ∩ B` に対し `p ∈ O₁ ∩ G_X({p}, n) ∩ V_n(p) ∈ τ`（かつ `O₁ ∩ V_n(p) ⊆ Y`）ゆえ、選択公理により `U_{n, p} ∈ 𝒰'(p)` を `U_{n, p} ⊆ O₁ ∩ G_X({p}, n) ∩ V_n(p) ⊆ E_B ∩ G_X({p}, n) ∩ V_n(p)` となるよう選び、`W := ⋃_{n ∈ ℕ} ⋃_{p ∈ D_n ∩ B} U_{n, p} ∈ 𝒲` とおく。すると `W ⊆ O₁` より `cl_X(W) ⊆ cl_X(O₁) ⊆ O`、かつステップ 3 より `B ⊆ cl_X(W)` ゆえ `int_X(B) ⊆ int_X(cl_X(W)) ⊆ cl_X(W) ⊆ O` となり、`U := int_X(cl_X(W)) ∈ 𝒪` が所望の条件を満たす。
6. （(2) の証明）：`M = ∅`（`X = ∅` を含む）のときは `{∅}` が `M` の `1`-CP 開外開基である。`M ≠ ∅`（よって `Y = X ∖ E ≠ ∅`）とし、`M` の `σ`-CP 閉近傍基 `ℬ = ⋃_{k ∈ ℕ} ℬ_k` をとる（CP 閉近傍基 `ℬ` のときは `ℬ₀ := ℬ`、`k ≥ 1` で `ℬ_k := ∅` とおく）。各 `k ∈ ℕ` に対し `ℬ'_k := {B ∈ ℬ_k : B ∩ E = ∅}` とおくと、`ℬ'_k` は `ℬ_k` の部分族として `X` の CP 閉族であり `ℬ'_{k, disj} = ℬ'_k` である。また任意の `O ∈ τ`（`M ⊆ O`）に対し `M ⊆ O ∩ Y ∈ τ` ゆえある `k ∈ ℕ` と `B ∈ ℬ_k` で `M ⊆ int_X(B) ⊆ B ⊆ O ∩ Y`（よって `B ∈ ℬ'_k` かつ `B ⊆ O`）がとれる。各 `k ∈ ℕ` で `ℬ'_k` に (1) を適用して CP 開族 `𝒪_k ⊆ τ`（CP 閉近傍基のときは `k = 0` のみとって他は `∅`）を得て、`𝒪_{M, k} := {U ∈ 𝒪_k : M ⊆ U}`、`𝒪_M := ⋃_{k ∈ ℕ} 𝒪_{M, k}` とおく（CP 閉近傍基なら `𝒪_{M, 0}`）。`𝒪_M` の各元は `M` を含む開集合で `σ`-CP（resp. `1`-CP）であり、任意の `O ∈ τ`（`M ⊆ O`）に対し上の `B ∈ ℬ'_k` をとれば (1) より `U ∈ 𝒪_k` で `M ⊆ int_X(B) ⊆ U ⊆ O`（すなわち `U ∈ 𝒪_{M, k} ⊆ 𝒪_M`）が存在する。ゆえに `𝒪_M` は `M` の `σ`-CP（resp. `1`-CP）開外開基である。
