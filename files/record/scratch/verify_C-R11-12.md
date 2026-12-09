# Lemma Verification Input (mode: lemma)

- provisional_id: C-R11-12
- mode: lemma

## Statement
1. （可算外・閉近傍基の `1`-CP 開外開基への無条件変換と `σ`-CP 開外開基の有限和保存）：`(X, τ)` を任意の位相空間とする。
   - (a) 部分集合 `F ⊆ X` が `X` において可算な外開近傍基 `{W_k : k ∈ ℕ} ⊆ τ`（`∀ k, F ⊆ W_k` かつ `∀ O ∈ τ, (F ⊆ O ⇒ ∃ k, W_k ⊆ O)`）または可算な閉近傍基 `{B_k : k ∈ ℕ}`（各 `B_k` は閉集合で `∀ k, F ⊆ int_X(B_k)` かつ `∀ O ∈ τ, (F ⊆ O ⇒ ∃ k, B_k ⊆ O)`）を持つならば、`F` は `X` において `1`-CP 開外開基を持つ。
   - (b) 有限個の部分集合 `F₀, ..., F_{m-1} ⊆ X`（`m ≥ 1`）のそれぞれが `X` において `σ`-CP 開外開基を持つならば、和集合 `M := ⋃_{i=0}^{m-1} F_i` も `X` において `σ`-CP 開外開基を持つ。
2. （全点 CP 仮定なしの直接 `M₁` 版 `[L-0144]` および非閉離散・非可算 `E_{¬CP}` を許容する境界分解 `M₁` 十分条件）：`(X, τ)` を `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）とし、`𝒩 = ⋃_{r ∈ ℕ} 𝒩_r` を `(X, τ)` の任意の `σ`-局所有限（とくに `σ`-離散）な閉ネットワーク（`[L-0035]` により少なくとも 1 つ存在する）とする。このとき：
   - **(2a)（直接 `M₁` 強化版 `[L-0144]`）**：もしすべての `r ∈ ℕ` とすべての非空元 `D ∈ 𝒩_r ∖ {∅}` に対して、`D` が `X` において可算な外開近傍基、可算な閉近傍基、または `σ`-CP 開外開基を持つならば、`(X, τ)` は（全点第一可算性や全点 CP 開近傍基を仮定することなく）`M₁` 空間（`Proj.IsM1`）である。
   - **(2b)（境界分解による一般 `M₁` 十分条件）**：もしすべての `r ∈ ℕ` とすべての `N ∈ 𝒩_r` について、疎閉境界 `M_N := Bd_X(N) = N ∖ int_X(N)` が有限個の閉集合の和 `M_N = ⋃_{i=0}^{m_N - 1} F_{N, i}`（`m_N ≥ 1`）として表され、各成分 `F_{N, i}` が次のいずれかを満たすならば、すべての `M_N`（したがってすべての `N ∈ 𝒩`）は `X` で `σ`-CP 開外開基を持ち、よって `(X, τ)` は `M₁` 空間（`Proj.IsM1`）である：
     - (A) `F_{N, i}` は、次の (i)–(iii) のいずれか 1 つを満たす閉集合 `F ⊆ X` の可算和または局所有限和である（同一の `F_{N, i}` の異なる成分が互いに異なる条件を満たしてよい）：
       - (i) `F` は `X` において可算な外開近傍基または可算な閉近傍基を持つ；
       - (ii) `F` は `σ`-離散な閉部分空間であって、`F` のすべての点 `p ∈ F` が `X` において `1`-CP 開近傍基を持つ（`X ∖ F` の点には CP 条件を課さない）；
       - (iii) `F` は `X` において `1`-CP 開外開基を持つ；
     - (B) `F_{N, i}` は `X` において `σ`-CP 開外開基を持つ（たとえば `F_{N, i}` が各点で `σ`-CP 開近傍基を持つ有限点集合である場合、あるいは `X ∖ E` のすべての点が `X` において CP 開近傍基を持つような閉集合 `E ⊆ X` に対して `F_{N, i} ⊆ X ∖ E` かつ `F_{N, i}` が `X` において `σ`-CP 閉近傍基を持ち `[C-R11-11]`(2) により `σ`-CP 開外開基を得る場合）。

## Hypotheses
- (1) では `(X, τ)` は任意の位相空間である。
- (2) では `(X, τ)` は `M₃` 空間、`𝒩` は `σ`-局所有限な閉ネットワークであり、(2a) または (2b) の仮定を満たす。

## Unverified Premises Declared by Candidate
- [C-R11-11]（同ラウンド暫定候補；未検証前提）
- 選択公理（`Classical.choice` / 可算選択公理：ステップ 2 での表現 `{U_{W, i}}` の選択、ステップ 4 での `[L-0022]`(1) 分解選択、および `[L-0022]`, `[L-0032]`, `[L-0033]`, `[L-0035]`, `[C-R11-11]` 経由）

## Depends On (Public Statements Only)
### L-0002 (formal_status: 形式検証済み)
**Statement**: 任意の位相空間 $(X, \tau)$ が $M_3$ 空間（すなわち $T_1$ 空間であり、かつ各開集合 $U \in \tau$ に開集合列 $\{S(U, n)\}_{n \in \mathbb{N}} \in \tau^{\mathbb{N}}$ を対応させる写像 $S$ で、(i) $U = \bigcup_{n \in \mathbb{N}} S(U, n) = \bigcup_{n \in \mathbb{N}} \overline{S(U, n)}$、(ii) $U \subseteq V \implies \forall n \in \mathbb{N},\ S(U, n) \subseteq S(V, n)$ を満たすものが存在する）であるならば、$(X, \tau)$ は $T_3$ 空間（すなわち $T_1$ 空間かつ正則空間）である。
**Hypotheses**:
- $(X, \tau)$ は $M_3$ 空間である（SPEC.md §2.6 / Proj.IsM3）。

### L-0005 (formal_status: 形式検証済み)
**Statement**: 任意の位相空間 $(X, \tau)$ が $M_3$ 空間であり、$Y \subseteq X$ が任意の部分集合であるとき、部分空間 $(Y, \tau_Y)$（ここで $\tau_Y := \{U \cap Y : U \in \tau\}$）も $M_3$ 空間である。
**Hypotheses**:
- $(X, \tau)$ は $M_3$ 空間である（SPEC.md §2.6 / Proj.IsM3）。
- $Y \subseteq X$ は部分空間位相 $\tau_Y = \{U \cap Y : U \in \tau\}$ を備える任意の部分集合である。

### L-0022 (formal_status: 未着手)
**Statement**: 任意の $M_3$ 空間 $(X, \tau)$ について次が成り立つ：(1) $X$ が閉離散部分集合の可算和（$X = \bigcup_{k \in \mathbb{N}} F_k$、各 $F_k$ は閉集合かつ離散部分空間；同値に各 $\{\{y\} : y \in F_k\}$ が離散閉集合族）であることと、離散部分空間の可算和（$X = \bigcup_{k \in \mathbb{N}} D_k$、各 $D_k$ は離散部分空間、すなわち $\sigma$-離散）であることは同値である；(2) 孤立点全体の集合 $I := \{x \in X : \{x\} \in \tau\}$ は $\sigma$-閉離散集合である；(3) すべての点 $x \in X$ が閉包保存な開近傍基 $\mathcal{U}_x \subseteq \tau$ を持ち（特に $(X, \tau)$ が第一可算であり）、かつ $X$（あるいは非孤立点集合 $X \setminus I$）が $\sigma$-離散であるならば、$(X, \tau)$ は $M_1$ 空間である。
**Hypotheses**:
- $(X, \tau)$ は $M_3$ 空間（SPEC.md §2.6 / Proj.IsM3）である。

### L-0032 (formal_status: 未着手)
**Statement**: 位相空間 $(X, \tau)$ の部分集合 $S \subseteq X$ に対し、$S$ の閉包保存な外開基（outer base）とは、閉包保存な開集合族 $\mathcal{O}_S \subseteq \tau$ であって、(i) $\forall O \in \mathcal{O}_S,\ S \subseteq O$、(ii) $\forall W \in \tau,\ S \subseteq W \implies \exists O \in \mathcal{O}_S,\ S \subseteq O \subseteq W$ を満たすものをいう。$(X, \tau)$ が $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）であるとき、次が成り立つ：(a) 閉集合 $F \subseteq X$ が可算和 $F = \bigcup_{n \in \mathbb{N}} F_n$ と表され、各 $F_n \subseteq X$ が閉包保存な外開基 $\mathcal{O}_{F_n}$ を持つならば、$F$ も閉包保存な外開基 $\mathcal{O}_F$ を持つ；(b) 添字付けられた局所有限閉集合族 $\{D_\alpha : \alpha \in A\}$（各 $D_\alpha$ は閉集合であり、任意の $z \in X$ に対し $\{\alpha \in A : P_z \cap D_\alpha \neq \emptyset\}$ が有限となる開近傍 $P_z \in \tau$ が存在する）の各 $D_\alpha$ が閉包保存な外開基 $\mathcal{O}_{D_\alpha}$ を持つならば、$D := \bigcup_{\alpha \in A} D_\alpha$ は閉集合であり、かつ閉包保存な外開基 $\mathcal{O}_D$ を持つ；(c) すべての点 $x \in X$ が閉包保存な開近傍基 $\mathcal{U}_x \subseteq \tau$（すなわち $\{x\}$ の閉包保存な外開基）を持つならば、$X$ 内の閉かつ離散な部分空間の可算和 $F = \bigcup_{n \in \mathbb{N}} D_n$ として表される任意の閉集合 $F \subseteq X$（とくに任意の可算閉集合）は閉包保存な外開基を持つ。
**Hypotheses**:
- $(X, \tau)$ は `Proj.IsM3`（`SPEC.md` §2.6）を満たす位相空間である。

### L-0033 (formal_status: 未着手)
**Statement**: 位相空間 $(X, \tau)$ の部分集合 $S \subseteq X$ の閉包保存（CP）外開基とは、CP 開族 $\mathcal{O}_S \subseteq \tau$ であって $\forall O \in \mathcal{O}_S,\ S \subseteq O$ かつ $\forall W \in \tau,\ (S \subseteq W \implies \exists O \in \mathcal{O}_S,\ S \subseteq O \subseteq W)$ を満たすものをいい、$\sigma$-CP 外開基とは CP 開族列 $\{\mathcal{O}_{S, m}\}_{m \in \mathbb{N}}$ の和 $\mathcal{O}_S = \bigcup_{m \in \mathbb{N}} \mathcal{O}_{S, m}$ が同様の 2 条件を満たすものをいう。このとき次が成り立つ：(1) $T_3$ 空間（$T_1$ かつ正則）$(X, \tau)$ が可算な閉ネットワーク $\mathcal{F} = \{F_n : n \in \mathbb{N}\}$（各 $F_n \subseteq X$ は閉集合であり、任意の $x \in X$ と $U \in \tau$（$x \in U$）に対しある $n \in \mathbb{N}$ で $x \in F_n \subseteq U$）を持ち、かつすべての $n \in \mathbb{N}$ で $F_n$ が CP 外開基 $\mathcal{O}_{F_n}$ を持つならば、$(X, \tau)$ は $M_1$ 空間（`Proj.IsM1`）である；(2) $M_3$ 空間（`Proj.IsM3`）$(X, \tau)$ が $\sigma$-局所有限（とくに $\sigma$-離散）な閉ネットワーク $\mathcal{N} = \bigcup_{n \in \mathbb{N}} \mathcal{N}_n$（各 $\mathcal{N}_n$ は局所有限な閉集合族）を持ち、かつすべての $D \in \mathcal{N}$ が $\sigma$-CP 外開基 $\mathcal{O}_D = \bigcup_{m \in \mathbb{N}} \mathcal{O}_{D, m}$ を持つならば、$(X, \tau)$ は $M_1$ 空間（`Proj.IsM1`）である。
**Hypotheses**:
- (1) $(X, \tau)$ は $T_3$ 空間であり、可算閉ネットワークの各元が CP 外開基を持つ。
- (2) $(X, \tau)$ は `Proj.IsM3` を満たす空間であり、$\sigma$-局所有限閉ネットワークの各元が $\sigma$-CP 外開基を持つ。

### L-0035 (formal_status: 未着手)
**Statement**: 任意の $M_3$ 空間 $(X, \tau)$（`Proj.IsM3`）は $\sigma$-離散な閉ネットワーク $\mathcal{N} = \bigcup_{r \in \mathbb{N}} \mathcal{N}_r$ を持つ。すなわち、各 $r \in \mathbb{N}$ に対して $\mathcal{N}_r$ は離散な閉集合族（各 $D \in \mathcal{N}_r$ は閉集合であり、任意の $z \in X$ に対し $\{D \in \mathcal{N}_r : O_z \cap D \neq \emptyset\}$ の濃度が $\le 1$ となる開近傍 $O_z \in \tau$ が存在する）であり、かつ任意の $p \in X$ と任意の開集合 $U \in \tau$（$p \in U$）に対してある $r \in \mathbb{N}$ と $D \in \mathcal{N}_r$ が存在して $p \in D \subseteq U$ を満たす。
**Hypotheses**:
- $(X, \tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）である。

### L-0053 (formal_status: 未着手)
**Statement**: $(X, \tau)$ を位相空間とし、部分集合 $S \subseteq X$ の閉包保存（CP）外開基とは CP 開族 $\mathcal{O}_S \subseteq \tau$ で $\forall O \in \mathcal{O}_S,\ S \subseteq O$ かつ $\forall W \in \tau,\ (S \subseteq W \implies \exists O \in \mathcal{O}_S,\ S \subseteq O \subseteq W)$ を満たすもの、$\sigma$-CP 外開基とは同様の 2 条件を満たす $\sigma$-CP 開族 $\mathcal{O}_S = \bigcup_{n \in \mathbb{N}} \mathcal{O}_{S, n}$ をいう。このとき次が成り立つ：(a) $\mathcal{W} \subseteq \mathcal{P}(X)$ が閉集合からなる CP 族であり、すべての $W \in \mathcal{W}$ が正則閉集合（$\overline{\operatorname{int}(W)} = W$）ならば、開集合族 $\{\operatorname{int}(W) : W \in \mathcal{W}\}$ は CP 開族である；(b) $H \subseteq X$ を閉集合とし、$M := \operatorname{Bd}(H) = H \setminus \operatorname{int}(H)$ とおく。このとき $M$ は疎閉集合（閉集合かつ $\operatorname{int}(M) = \emptyset$）であり、もし $M$ が CP 外開基（または $\sigma$-CP 外開基）を持つならば、$H$ も CP 外開基（または $\sigma$-CP 外開基）を持つ。
**Hypotheses**:
- $(X, \tau)$ は任意の位相空間である。

### C-R11-11 (intra-round candidate; provisional)
**Statement**: 1. （閉非 CP 領域の外部における閉 CP 族の局所開 CP 近似定理）：`(X, τ)` を `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）とし、`E ⊆ X` を閉集合（非可算・非コンパクト・非閉離散を許す）であって、すべての点 `x ∈ X ∖ E` が `X` において CP 開近傍基 `𝒰(x) ⊆ τ` を持つものとする（すなわち非 CP 点集合は閉集合 `E` 内に局在している）。このとき、`X` における任意の閉集合の CP 族 `ℬ ⊆ 𝒫(X)` と部分族 `ℬ_disj := {B ∈ ℬ : B ∩ E = ∅}` に対して、開集合の CP 族 `𝒪 ⊆ τ` が存在して次を満たす：任意の `B ∈ ℬ_disj` と任意の開集合 `O ∈ τ`（`B ⊆ O`）に対して、ある `U ∈ 𝒪` が存在して `int_X(B) ⊆ U ⊆ O` が成り立つ。
2. （非疎閉を含む `E` 外閉集合の閉近傍基から開外開基への変換）：上記 (1) と同じ仮定の下で、`M ⊆ X ∖ E` を `X` の閉集合（`int_X(M) ≠ ∅` を許す）とする。もし `M` が `X` において CP 閉近傍基（resp. `σ`-CP 閉近傍基）を持つならば（すなわち閉集合からなる CP 族 `ℬ`、resp. `σ`-CP 族 `ℬ = ⋃_{k ∈ ℕ} ℬ_k` であって、`∀ B ∈ ℬ, M ⊆ int_X(B)` かつ `∀ O ∈ τ, (M ⊆ O ⇒ ∃ B ∈ ℬ, B ⊆ O)` を満たすものが存在するならば）、`M` は `X` において CP 開外開基（resp. `σ`-CP 開外開基）を持つ。
**Hypotheses**:
- `(X, τ)` は `M₃` 空間、`E ⊆ X` は `X ∖ E` のすべての点が `X` で CP 開近傍基を持つ閉集合である。
- (1) では `ℬ` は閉集合からなる CP 族、(2) では `M ⊆ X ∖ E` は CP（resp. `σ`-CP）閉近傍基を持つ閉集合である。
**Unverified Premises**: 選択公理（`Classical.choice` / 可算選択公理：ステップ 4, 6 の選択および `[L-0007]`, `[L-0013]`, `[L-0024]`, `[L-0073]` を経由）

## Proof
1. （(1)(a) の証明）：`X = ∅` なら `F = ∅` かつ `{∅}` が `1`-CP 開外開基をなす。以下 `X ≠ ∅` とする。もし `F` が可算な閉近傍基 `{B_k : k ∈ ℕ}` を持つならば、各 `k ∈ ℕ` に対し `W_k := int_X(B_k) ∈ τ` とおくと `F ⊆ W_k ⊆ B_k` であり、任意の `O ∈ τ`（`F ⊆ O`）に対しある `k ∈ ℕ` で `B_k ⊆ O` ゆえ `W_k ⊆ O` となる。したがっていずれの場合も `F` は可算な外開近傍基 `{W_k : k ∈ ℕ} ⊆ τ` を持つ。そこで各 `n ∈ ℕ` に対し `U_n := ⋂_{k=0}^n W_k ∈ τ` とおくと、`F ⊆ U_{n+1} ⊆ U_n ⊆ W_n` であり、任意の `O ∈ τ`（`F ⊆ O`）に対しある `n ∈ ℕ` で `F ⊆ U_n ⊆ W_n ⊆ O` が成り立つ。また任意の部分族 `𝒜' ⊆ {U_n : n ∈ ℕ}` について、`𝒜' = ∅` なら `cl_X(∅) = ∅` で自明であり、`𝒜' ≠ ∅` なら最小添字 `n₀ := min {n ∈ ℕ : U_n ∈ 𝒜'}` に対し `⋃ 𝒜' = U_{n₀}` ゆえ `cl_X(⋃ 𝒜') = cl_X(U_{n₀}) = ⋃_{U ∈ 𝒜'} cl_X(U)` が成り立つ。よって `{U_n : n ∈ ℕ}` は `F` の `1`-CP 開外開基である。
2. （(1)(b) の証明）：`X = ∅` なら `{∅}` で成立する。`X ≠ ∅` とし、各 `i ∈ {0, ..., m-1}` に対し `F_i` の `σ`-CP 開外開基 `𝒪_i = ⋃_{k ∈ ℕ} 𝒪_{i, k} ⊆ τ`（各 `𝒪_{i, k}` は CP 開族）をとる。各 `m`-組 `k = (k₀, ..., k_{m-1}) ∈ ℕ^m` に対し `𝒰_k := { ⋃_{i=0}^{m-1} U_i | ∀ i ∈ {0, ..., m-1}, U_i ∈ 𝒪_{i, k_i} } ⊆ τ` と定める。`𝒰_k` の各元は `M = ⋃_{i=0}^{m-1} F_i` を含む開集合である。任意の `O ∈ τ`（`M ⊆ O`）に対し、各 `i` で `F_i ⊆ O` よりある `k_i ∈ ℕ` と `U_i ∈ 𝒪_{i, k_i}` で `F_i ⊆ U_i ⊆ O` となるものがとれ、`k := (k₀, ..., k_{m-1}) ∈ ℕ^m` に対し `⋃_{i=0}^{m-1} U_i ∈ 𝒰_k` が `M ⊆ ⋃_{i=0}^{m-1} U_i ⊆ O` を満たす。さらに各 `𝒰_k` は CP 族である：任意の部分族 `𝒜' ⊆ 𝒰_k` に対し `𝒜' = ∅` なら自明、`𝒜' ≠ ∅` なら選択公理により各 `W ∈ 𝒜'` に表現 `W = ⋃_{i=0}^{m-1} U_{W, i}`（`U_{W, i} ∈ 𝒪_{i, k_i}`）を固定すると、有限和への閉包の分配律および各 `𝒪_{i, k_i}` の CP 性から `cl_X(⋃_{W ∈ 𝒜'} W) = cl_X(⋃_{i=0}^{m-1} ⋃_{W ∈ 𝒜'} U_{W, i}) = ⋃_{i=0}^{m-1} cl_X(⋃_{W ∈ 𝒜'} U_{W, i}) = ⋃_{i=0}^{m-1} ⋃_{W ∈ 𝒜'} cl_X(U_{W, i}) = ⋃_{W ∈ 𝒜'} ⋃_{i=0}^{m-1} cl_X(U_{W, i}) = ⋃_{W ∈ 𝒜'} cl_X(W)` が成り立つ。`ℕ^m` は可算（`ℕ` との全単射 `ψ : ℕ → ℕ^m` が存在）であるため、`⋃_{n ∈ ℕ} 𝒰_{ψ(n)}` は `M` の `σ`-CP 開外開基をなす。
3. （(2a) の証明）：`X = ∅` なら自明に `Proj.IsM1(X)` である。`X ≠ ∅` とする。空集合 `D = ∅` に対しては `{∅}` が `1`-CP（とくに `σ`-CP）開外開基をなす。任意の非空元 `D ∈ 𝒩_r ∖ {∅}` に対しては、仮定と (1)(a) により `D` は `X` において `σ`-CP 開外開基を持つ。したがって `σ`-局所有限閉ネットワーク `𝒩 = ⋃_{r ∈ ℕ} 𝒩_r` のすべての元 `D ∈ 𝒩` が `X` で `σ`-CP 開外開基を持つため、`[L-0033]`(2) を直接適用して `(X, τ)` は `M₁` 空間（`Proj.IsM1`）である。
4. （(2b) の証明）：`X = ∅` なら自明に `Proj.IsM1(X)` である。`X ≠ ∅` とし、任意の `r ∈ ℕ` と `N ∈ 𝒩_r` をとる。まず条件 (i)–(iii) のいずれかを満たす閉集合 `F ⊆ X` が `X` で `1`-CP 開外開基を持つことを示す：
   - (i) の場合：(1)(a) より `F` は `X` で `1`-CP 開外開基を持つ。
   - (ii) の場合：`F = ∅` なら `{∅}` が `1`-CP 開外開基。`F ≠ ∅` なら、`[L-0005]` より `(F, τ_F)` は `M₃` 空間であり、`[L-0022]`(1) より `F = ⋃_{n ∈ ℕ} D_n`（各 `D_n` は `F` で閉、よって `F` が `X` で閉ゆえ `X` でも閉、かつ離散部分空間）と表せる。各 `n ∈ ℕ` に対し、`{{p} : p ∈ D_n}` は `X` の離散（とくに局所有限）な閉集合族（`[L-0002]` より各 `{p}` は閉、`D_n` の閉離散性より各点に高々 1 元と交わる開近傍が存在）であり、仮定より各 `{p}`（`p ∈ D_n ⊆ F`）は `X` で `1`-CP 開外開基（すなわち `p` の CP 開近傍基）を持つため、`[L-0032]`(b) により各 `D_n` は `X` で `1`-CP 開外開基を持つ。さらに `[L-0032]`(a) により `F = ⋃_{n ∈ ℕ} D_n` も `X` で `1`-CP 開外開基を持つ。
   - (iii) の場合：仮定より `F` は `X` で `1`-CP 開外開基を持つ。
   よって各成分 `F_{N, i}` が (A) を満たすならば、`[L-0032]`(a)（可算閉和）または `[L-0032]`(b)（局所有限閉和）により `F_{N, i}` は `X` で `1`-CP（とくに `σ`-CP）開外開基を持つ。各成分 `F_{N, i}` が (B) を満たすならば、仮定より（有限点集合の場合は `F_{N, i} = ∅` なら `{∅}` で直接成り立ち、`F_{N, i} ≠ ∅` なら各点に (1)(b) を適用して得られ、また `X ∖ E` の全点が `X` において CP 開近傍基を持つ閉集合 `E ⊆ X` に対して `F_{N, i} ⊆ X ∖ E` かつ `F_{N, i}` が `σ`-CP 閉近傍基を持つ場合は `[C-R11-11]`(2) を直接適用して得られる）`F_{N, i}` は `X` で `σ`-CP 開外開基を持つ。したがって (1)(b) により `M_N = ⋃_{i=0}^{m_N - 1} F_{N, i}` は `X` で `σ`-CP 開外開基を持つ。すると `[L-0053]`(b) により `N` も `X` で `σ`-CP 開外開基を持つ（なお `M_N = ∅` のときは `{N}` 自体が 1 元 CP 開外開基となる）。ゆえに `[L-0033]`(2) により `(X, τ)` は `M₁` 空間（`Proj.IsM1`）である。
