# Lemma Verification Input (mode: lemma)

- provisional_id: C-R10-07
- mode: lemma

## Statement
任意の `M₃` 空間 `(X, τ)`（`SPEC.md` §2.6 / `Proj.IsM3`）は `M₂` 空間（`SPEC.md` §2.5：`T₃` 空間（`T₁` かつ正則）であり、`σ`-閉包保存（`σ`-CP）準基を持つ位相空間）である。したがって `(X, τ)` は、`[L-0129]`(1) の条件 (i)(ii) を満たす減少推移的開近傍割当列 `{V_n}_{n ∈ ℕ}`、および `[L-0107]`(1) による閉集合からなる `σ`-CP 準基 `𝒬 = ⋃_{n ∈ ℕ} 𝒬_n` を持つ。

## Hypotheses
- `(X, τ)` は任意の `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）である。

## Unverified Premises Declared by Candidate
- 選択公理（`Classical.choice` / 可算選択公理：ステップ 3 における点列 `(y_m)_{m ∈ ℕ}` の選択、ステップ 4 における `[L-0025]`(a) の局所有限開精密化 `𝒪_m` と各 `O ∈ 𝒪'_m` の代表元 `y_O ∈ X` の選択、ならびに `[L-0007]`, `[L-0107]`, `[L-0129]` を経由）

## Depends On (Public Statements Only)
### L-0002 (formal_status: 形式検証済み)
**Statement**: 任意の位相空間 $(X, \tau)$ が $M_3$ 空間（すなわち $T_1$ 空間であり、かつ各開集合 $U \in \tau$ に開集合列 $\{S(U, n)\}_{n \in \mathbb{N}} \in \tau^{\mathbb{N}}$ を対応させる写像 $S$ で、(i) $U = \bigcup_{n \in \mathbb{N}} S(U, n) = \bigcup_{n \in \mathbb{N}} \overline{S(U, n)}$、(ii) $U \subseteq V \implies \forall n \in \mathbb{N},\ S(U, n) \subseteq S(V, n)$ を満たすものが存在する）であるならば、$(X, \tau)$ は $T_3$ 空間（すなわち $T_1$ 空間かつ正則空間）である。
**Hypotheses**:
- $(X, \tau)$ は $M_3$ 空間である（SPEC.md §2.6 / Proj.IsM3）。

### L-0007 (formal_status: 形式検証済み)
**Statement**: $(X, \tau)$ を $M_3$ 空間とする。このとき、各閉集合 $F \subseteq X$ と $n \in \mathbb{N}$ に開集合 $G(F, n) \in \tau$ を対応させる写像 $G$ が存在して、次をすべて満たす：(1) 各 $G(F, n)$ は開集合であり、$F \subseteq G(F, n+1) \subseteq G(F, n)$；(2) 閉集合 $F_1 \subseteq F_2$ に対し、任意の $n \in \mathbb{N}$ で $G(F_1, n) \subseteq G(F_2, n)$；(3) 任意の閉集合 $F$ に対し $F = \bigcap_{n \in \mathbb{N}} G(F, n) = \bigcap_{n \in \mathbb{N}} \overline{G(F, n)}$；(4) 任意の閉集合 $F \subseteq X$ と任意の $x \in X \setminus F$ に対し、ある $n \in \mathbb{N}$ が存在して $x \notin \overline{\bigcup_{y \in F} G(\{y\}, n)}$ が成り立つ（ここで $T_1$ 性より $\{y\}$ は閉集合である）。
**Hypotheses**:
- $(X, \tau)$ は $M_3$ 空間である（SPEC.md §2.6 / Proj.IsM3）。

### L-0025 (formal_status: 未着手)
**Statement**: 任意の $M_3$ 空間 $(X, \tau)$ について次が成り立つ：(a)（パラコンパクト性）任意の開被覆 $\mathcal{W} \subseteq \tau$（$\bigcup \mathcal{W} = X$）は、局所有限な開精密化 $\mathcal{O} \subseteq \tau$（$\bigcup \mathcal{O} = X$、各 $O \in \mathcal{O}$ に対しある $W \in \mathcal{W}$ で $O \subseteq W$、かつ任意の $z \in X$ に対し有限個の $O \in \mathcal{O}$ としか交わらない開近傍 $Q_z \in \tau$ が存在）を持つ；(b)（局所有限開拡大）添字付けられた局所有限な部分集合族 $\{D_\alpha : \alpha \in A\}$（任意の $z \in X$ に対し $\{\alpha \in A : P_z \cap D_\alpha \neq \emptyset\}$ が有限となる開近傍 $P_z \in \tau$ が存在）に対し、局所有限な開集合族 $\{W_\alpha : \alpha \in A\}$ であってすべての $\alpha \in A$ で $D_\alpha \subseteq W_\alpha$ を満たすものが存在する。
**Hypotheses**:
- $(X, \tau)$ は $M_3$ 空間（SPEC.md §2.6 / Proj.IsM3）である。

### L-0034 (formal_status: 形式検証済み)
**Statement**: $(X, \tau)$ を $M_3$ 空間（`Proj.IsM3`）とし、`[L-0007]` の閉層化写像 $G$ に対して各 $n \in \mathbb{N}$ と $x \in X$ で $g(n, x) := G(\{x\}, n)$ とおく（$M_3$ 空間の $T_1$ 性より $\{x\}$ は閉集合である）。このとき以下が成り立つ：(1) すべての $n \in \mathbb{N}$ と $x \in X$ に対し、$g(n, x) \in \tau$ かつ $x \in g(n+1, x) \subseteq g(n, x)$；(2)（Heath–Hodel の条件 (C)）任意の点 $p \in X$ と点列 $(y_n)_{n \in \mathbb{N}}, (x_n)_{n \in \mathbb{N}} \in X^{\mathbb{N}}$ が、すべての $n \in \mathbb{N}$ について $p \in g(n, y_n)$ かつ $y_n \in g(n, x_n)$ を満たすならば、点列 $(x_n)_{n \in \mathbb{N}}$ は $p$ に収束する（すなわち任意の $W \in \tau$（$p \in W$）に対し $\exists K \in \mathbb{N},\ \forall n \ge K,\ x_n \in W$）；(3)（系：条件 (B)）任意の点 $p \in X$ と点列 $(x_n)_{n \in \mathbb{N}} \in X^{\mathbb{N}}$ が、すべての $n \in \mathbb{N}$ について $p \in g(n, x_n)$ を満たすならば、$(x_n)_{n \in \mathbb{N}}$ は $p$ に収束する。
**Hypotheses**:
- $(X, \tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）である。

### L-0107 (formal_status: 未着手)
**Statement**: $(Z, \tau_Z)$ を $M_2$ 空間（すなわち `SPEC.md` §2.5 に従い、$T_3$ 空間（$T_1$ かつ正則）であり、かつ $\sigma$-CP 準基 $\mathcal{B} = \bigcup_{n \in \mathbb{N}} \mathcal{B}_n$ を持つ位相空間）とする。このとき次が成り立つ：
1. $(Z, \tau_Z)$ は閉集合からなる $\sigma$-CP 準基 $\mathcal{Q} = \bigcup_{n \in \mathbb{N}} \mathcal{Q}_n$ を持つ（各 $\mathcal{Q}_n$ は閉集合からなる CP 族であり、任意の $z \in Z$ と $U \in \tau_Z$（$z \in U$）に対しある $n \in \mathbb{N}$ と $Q \in \mathcal{Q}_n$ が存在して $z \in \operatorname{int}_Z(Q) \subseteq Q \subseteq U$ を満たす）。
2. 任意の部分集合 $Y \subseteq Z$（部分空間位相 $\tau_Y := \{U \cap Y : U \in \tau_Z\}$ を備える）に対し、部分空間 $(Y, \tau_Y)$ も $M_2$ 空間である。特に、任意の $M_1$ 空間の任意の部分空間は $M_2$ 空間である。
**Hypotheses**:
- $(Z, \tau_Z)$ は $M_2$ 空間であり、$Y \subseteq Z$ は部分空間位相 $\tau_Y$ を備える任意の部分集合である。

### L-0129 (formal_status: 未着手)
**Statement**: $(X, \tau)$ を $T_3$ 空間（`SPEC.md` §2.1：$T_1$ かつ正則）とする。(1) **（推移的開近傍割当列による $M_2$ 性の特徴付け）**：$(X, \tau)$ が $M_2$ 空間（`SPEC.md` §2.5）であることと、各 $n \in \mathbb{N}$ と各 $z \in X$ に開近傍 $V_n(z) \in \tau$（$z \in V_n(z)$）を対応させる写像列 $\{V_n\}_{n \in \mathbb{N}}$ が存在して次の 2 条件を満たすことは同値である：(i) すべての $n \in \mathbb{N}$ とすべての $z, z' \in X$ に対し、$V_{n+1}(z) \subseteq V_n(z)$ かつ $\bigl(z' \in V_n(z) \implies V_n(z') \subseteq V_n(z)\bigr)$；(ii) 任意の閉集合 $K \subseteq X$ と任意の点 $p \in X \setminus K$ に対し、ある $n \in \mathbb{N}$ が存在して $p \notin \overline{\bigcup_{z \in K} V_n(z)}$ が成り立つ（$K = \emptyset$ のとき空集合和は $\emptyset$）。(2) **（$M_2$ 空間におけるコンパクト部分集合の `[L-0105]`(B) 割当列と $\sigma$-CP 閉近傍基・開外開基）**：$(X, \tau)$ が $M_2$ 空間であり、$M \subseteq X$ が任意のコンパクト部分集合であるならば、(a) $M$ は $X$ の閉集合であり、(1) の $\{V_n\}_{n \in \mathbb{N}}$ を用いて $W_n(z) := V_n(z) \cap (X \setminus M)$（$z \in X \setminus M$）と定めると、$\{W_n\}_{n \in \mathbb{N}}$ は `[L-0105]`(B) の条件（$z \in W_n(z) \subseteq X \setminus M$、推移性、および任意の閉集合 $K \subseteq X \setminus M$ に対する $\exists n \in \mathbb{N},\ M \cap \overline{\bigcup_{z \in K} W_n(z)} = \emptyset$）を満たす。したがって `[L-0105]` より $M$ は $X$ において $\sigma$-CP 閉近傍基を持つ；(b) さらに $(X, \tau)$ がすべての点で CP 開近傍基を持つ $M_3$ 空間（特に `[L-0054]` より任意の第一可算 $M_2 \land M_3$ 空間）であるならば、`[L-0075]`（または `[L-0106]`(2)）により $M$ は $X$ において $\sigma$-CP 開外開基を持つ。
**Hypotheses**:
- $(X, \tau)$ は $T_3$ 空間（(2) では $M_2$ 空間、さらに (2)(b) では全点 CP 開近傍基を持つ $M_3$ 空間）であり、(2) では $M \subseteq X$ はコンパクト部分集合である。
**Unverified Premises**: 選択公理（Classical.choice：ステップ 5 の代表閉集合 K_Q と点 z_Q の選択、ステップ 6 の開分離近傍 (U_y, V_y) と自然数 n(p) の選択、ならびに台帳補題 [L-0054], [L-0075], [L-0105], [L-0106], [L-0107] 経由）

## Proof
1. `X = ∅` のときは、各 `n ∈ ℕ` に対し `ℬ_n := ∅`、`𝒬_n := ∅`、`V_n : ∅ → τ` を空写像とおけば空に `T₃` かつ `M₂` 空間であり、主張が成立する。以下 `X ≠ ∅` とする。`[L-0002]` より `(X, τ)` は `T₃` 空間（`T₁` かつ正則）である。`[L-0007]` の閉層化写像 `G` をとり、各 `n ∈ ℕ` と `x ∈ X` に対し `g(n, x) := G({x}, n) ∈ τ` とおく（`[L-0007]`(1) よりすべての `n ∈ ℕ, x ∈ X` で `x ∈ g(n+1, x) ⊆ g(n, x)`）。
2. （3 重合成列 `{g_n³}_{n ∈ ℕ}` の強余基性）：各 `n ∈ ℕ` と `z ∈ X` に対し `g_n³(z) := {w ∈ X : ∃ y, y' ∈ X, y ∈ g(n, z) ∧ y' ∈ g(n, y) ∧ w ∈ g(n, y')}` と定める。任意の閉集合 `K ⊆ X` と任意の点 `p ∈ X ∖ K` をとる。`K = ∅` のときは `⋃_{z ∈ ∅} g₀³(z) = ∅` ゆえ `N := 0` で `p ∉ cl_X(∅) = ∅` が成り立つ。`K ≠ ∅` のときは、`[L-0007]`(4) を閉集合 `K` と `p ∈ X ∖ K` に適用し、ある `n₁ ∈ ℕ` で `p ∉ H₁ := cl_X(⋃_{z ∈ K} g(n₁, z))` となるものをとる。閉集合 `H₁` と `p ∈ X ∖ H₁` に再び `[L-0007]`(4) を適用し、ある `n₂ ∈ ℕ` で `p ∉ H₂ := cl_X(⋃_{y ∈ H₁} g(n₂, y))` となるものをとる。さらに閉集合 `H₂` と `p ∈ X ∖ H₂` に三たび `[L-0007]`(4) を適用し、ある `n₃ ∈ ℕ` で `p ∉ H₃ := cl_X(⋃_{y' ∈ H₂} g(n₃, y'))` となるものをとる。`N := max(n₁, n₂, n₃) ∈ ℕ` とおくと、`[L-0007]`(1) の単調減少性より任意の `z ∈ K` と `w ∈ g_N³(z)`（`y ∈ g(N, z), y' ∈ g(N, y), w ∈ g(N, y')`）について `y ∈ g(n₁, z) ⊆ H₁`、`y' ∈ g(n₂, y) ⊆ H₂`、`w ∈ g(n₃, y') ⊆ H₃` が成り立つ。よって `⋃_{z ∈ K} g_N³(z) ⊆ H₃` であり、`H₃` は閉集合かつ `p ∉ H₃` ゆえ `p ∉ cl_X(⋃_{z ∈ K} g_N³(z))` を得る。
3. 以下、各 `n ∈ ℕ` を固定して `U(x) := g(n, x) ∈ τ`（`x ∈ X`）と記す。各 `m ∈ ℕ` に対し `A_m := {p ∈ X : ∀ y ∈ X, (p ∈ g(m, y) ⇒ y ∈ U(p))}` と定義する。`X = ⋃_{m ∈ ℕ} A_m` であることを示す：もしある点 `p ∈ X` についてすべての `m ∈ ℕ` で `p ∉ A_m` ならば、選択公理（可算選択）により各 `m ∈ ℕ` で `p ∈ g(m, y_m)` かつ `y_m ∉ U(p)` を満たす点列 `(y_m)_{m ∈ ℕ}` がとれる。`[L-0034]`(3) より `(y_m)_{m ∈ ℕ}` は `p` に収束するため、開近傍 `U(p) ∋ p` に対して十分大きい `m ∈ ℕ` で `y_m ∈ U(p)` となり矛盾する。よって `X = ⋃_{m ∈ ℕ} A_m` である。
4. 各 `m ∈ ℕ` に対し閉包 `F_m := cl_X(A_m)` と累積閉集合 `H_m := ⋃_{j < m} F_j`（`H₀ := ∅`；有限個の閉集合の和ゆえ閉集合）をおく。`A_m ⊆ F_m` より `X = ⋃_{m ∈ ℕ} F_m` である。各 `m ∈ ℕ` で、集合族 `{g(m, y) ∩ U(y) : y ∈ X} ⊆ τ` は各 `x ∈ X` が `g(m, x) ∩ U(x)` に属するため `X` の開被覆である。`[L-0025]`(a) によりこの開被覆の局所有限な開精密化 `𝒪_m ⊆ τ`（`⋃ 𝒪_m = X`）をとり、`𝒪'_m := 𝒪_m ∖ {∅}` とおく（やはり `X` の局所有限な開精密化）。選択公理により各 `O ∈ 𝒪'_m` に対し `O ⊆ g(m, y_O) ∩ U(y_O)` を満たす点 `y_O ∈ X` を 1 つ固定する。
5. 各 `m ∈ ℕ` に対し `𝒯_m := {O ∖ H_m : O ∈ 𝒪'_m, O ∩ (F_m ∖ H_m) ≠ ∅}` および `𝒯^(n) := ⋃_{m ∈ ℕ} 𝒯_m` と定める。各 `O ∈ 𝒪'_m` は開集合、`H_m` は閉集合ゆえ `𝒯^(n) ⊆ τ` である。`𝒯^(n)` が `X` の点有限開被覆であることを確かめる：任意の `x ∈ X` をとり、`m(x) := min {m ∈ ℕ : x ∈ F_m} ∈ ℕ` とおく（`X = ⋃_{m ∈ ℕ} F_m` より存在）。最小性より `x ∈ F_{m(x)} ∖ H_{m(x)}` であり、`⋃ 𝒪'_{m(x)} = X` より `x ∈ O` なる `O ∈ 𝒪'_{m(x)}` が存在して `O ∩ (F_{m(x)} ∖ H_{m(x)}) ≠ ∅` ゆえ `x ∈ O ∖ H_{m(x)} ∈ 𝒯_{m(x)} ⊆ 𝒯^(n)` である。よって `𝒯^(n)` は `X` の開被覆である。他方、任意の `m > m(x)` に対しては `F_{m(x)} ⊆ H_m` より `x ∈ H_m` であるため、`x` は `𝒯_m` のどの元にも属さない。また各 `m ≤ m(x)` に対しては、`𝒪'_m` の局所有限性より `{O ∈ 𝒪'_m : x ∈ O}` は有限集合であり、`O ↦ O ∖ H_m` によるその像が `{T ∈ 𝒯_m : x ∈ T}` を含むため、`{T ∈ 𝒯_m : x ∈ T}` も有限集合である。したがって `{T ∈ 𝒯^(n) : x ∈ T} = ⋃_{m=0}^{m(x)} {T ∈ 𝒯_m : x ∈ T}` は空でない有限集合であり、`𝒯^(n)` は点有限開被覆である。
6. 各 `x ∈ X` に対し `W_n(x) := ⋂ {T ∈ 𝒯^(n) : x ∈ T}` と定義する。空でない有限個の開集合の交わりゆえ `x ∈ W_n(x) ∈ τ` であり、もし `x' ∈ W_n(x)` ならば `{T ∈ 𝒯^(n) : x ∈ T} ⊆ {T ∈ 𝒯^(n) : x' ∈ T}` より `W_n(x') ⊆ W_n(x)`（推移性）が成り立つ。さらに `W_n(x) ⊆ g_n³(x)` を示す：任意の `x ∈ X` に対し `m := m(x)` とおき、ステップ 5 より `x ∈ O ∖ H_m ∈ 𝒯_m ⊆ 𝒯^(n)` となる `O ∈ 𝒪'_m` をとると、`W_n(x) ⊆ O ∖ H_m ⊆ O ⊆ g(m, y_O) ∩ U(y_O)` である。ここで `O ∩ U(x)` は `x ∈ F_m = cl_X(A_m)` を含む開集合ゆえ、ある `p ∈ O ∩ U(x) ∩ A_m` が存在する。`p ∈ O ⊆ g(m, y_O)` かつ `p ∈ A_m` より `y_O ∈ U(p) = g(n, p)` であり、また `p ∈ U(x) = g(n, x)` である。よって任意の `w ∈ W_n(x) ⊆ O ⊆ U(y_O) = g(n, y_O)` に対して `p ∈ g(n, x) ∧ y_O ∈ g(n, p) ∧ w ∈ g(n, y_O)` すなわち `w ∈ g_n³(x)` が成り立つ。
7. 最後に、各 `n ∈ ℕ` と `z ∈ X` に対し `V_n(z) := ⋂_{j=0}^n W_j(z)` とおく。各 `V_n(z)` は `z` を含む開集合であり、`V_{n+1}(z) ⊆ V_n(z)`、かつ `z' ∈ V_n(z) ⇒ ∀ j ≤ n, z' ∈ W_j(z) ⇒ ∀ j ≤ n, W_j(z') ⊆ W_j(z) ⇒ V_n(z') ⊆ V_n(z)`（推移性）が成り立つ。さらに任意の閉集合 `K ⊆ X` と任意の点 `p ∈ X ∖ K` に対し、ステップ 2 よりある `N ∈ ℕ` で `p ∉ cl_X(⋃_{z ∈ K} g_N³(z))` となり、ステップ 6 より `⋃_{z ∈ K} V_N(z) ⊆ ⋃_{z ∈ K} W_N(z) ⊆ ⋃_{z ∈ K} g_N³(z)` ゆえ `p ∉ cl_X(⋃_{z ∈ K} V_N(z))` を得る。したがって `(X, τ)` は `T₃` 空間（ステップ 1）かつ `[L-0129]`(1)(i)(ii) を満たす `{V_n}_{n ∈ ℕ}` を持つため、`[L-0129]`(1) により `(X, τ)` は `M₂` 空間である。また `[L-0107]`(1) により `(X, τ)` は閉集合からなる `σ`-CP 準基 `𝒬 = ⋃_{n ∈ ℕ} 𝒬_n` を持つ。
