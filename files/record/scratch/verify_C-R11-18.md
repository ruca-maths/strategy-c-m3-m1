# Lemma Verification Input (mode: lemma)

- provisional_id: C-R11-18
- mode: lemma

## Statement
`(B, τ_B)` を `[L-0015]` の蝶ネクタイ空間、`A ⊆ B` を任意の閉部分集合、`(Y, τ_Y)` を任意の `M₁` 空間（`Proj.IsM1(Y)`）、および `f : A → Y` を任意の連続写像とする。このとき非距離台空間上の接着空間 `Z := B ∪_f Y`（商位相）は常に `Proj.IsM1(Z)` かつ `Proj.IsM3(Z)`（および `[L-0002]` より `T₃` 空間）を満たす。

## Hypotheses
- `(B, τ_B)` は `[L-0015]` の蝶ネクタイ空間、`A ⊆ B` は閉部分集合、`Proj.IsM1(Y)`、`f : A → Y` は連続写像である。

## Unverified Premises Declared by Candidate
- 選択公理（`Classical.choice`：ステップ 3 の `(I_a, r_a)` 選択、ステップ 4 の表現データ選択）

## Depends On (Public Statements Only)
### L-0002 (formal_status: 形式検証済み)
**Statement**: 任意の位相空間 $(X, \tau)$ が $M_3$ 空間（すなわち $T_1$ 空間であり、かつ各開集合 $U \in \tau$ に開集合列 $\{S(U, n)\}_{n \in \mathbb{N}} \in \tau^{\mathbb{N}}$ を対応させる写像 $S$ で、(i) $U = \bigcup_{n \in \mathbb{N}} S(U, n) = \bigcup_{n \in \mathbb{N}} \overline{S(U, n)}$、(ii) $U \subseteq V \implies \forall n \in \mathbb{N},\ S(U, n) \subseteq S(V, n)$ を満たすものが存在する）であるならば、$(X, \tau)$ は $T_3$ 空間（すなわち $T_1$ 空間かつ正則空間）である。
**Hypotheses**:
- $(X, \tau)$ は $M_3$ 空間である（SPEC.md §2.6 / Proj.IsM3）。

### L-0006 (formal_status: 形式検証済み)
**Statement**: 任意の位相空間 $(X, \tau)$ が $M_1$ 空間（すなわち $T_3$ 空間（$T_1$ かつ正則）であり、かつ $\sigma$-閉包保存な開基 $\mathcal{B}$ を持つ空間）であるならば、$(X, \tau)$ は $M_3$ 空間である。
**Hypotheses**:
- $(X, \tau)$ は $M_1$ 空間である（SPEC.md §2.4 / Proj.IsM1）。

### L-0007 (formal_status: 形式検証済み)
**Statement**: $(X, \tau)$ を $M_3$ 空間とする。このとき、各閉集合 $F \subseteq X$ と $n \in \mathbb{N}$ に開集合 $G(F, n) \in \tau$ を対応させる写像 $G$ が存在して、次をすべて満たす：(1) 各 $G(F, n)$ は開集合であり、$F \subseteq G(F, n+1) \subseteq G(F, n)$；(2) 閉集合 $F_1 \subseteq F_2$ に対し、任意の $n \in \mathbb{N}$ で $G(F_1, n) \subseteq G(F_2, n)$；(3) 任意の閉集合 $F$ に対し $F = \bigcap_{n \in \mathbb{N}} G(F, n) = \bigcap_{n \in \mathbb{N}} \overline{G(F, n)}$；(4) 任意の閉集合 $F \subseteq X$ と任意の $x \in X \setminus F$ に対し、ある $n \in \mathbb{N}$ が存在して $x \notin \overline{\bigcup_{y \in F} G(\{y\}, n)}$ が成り立つ（ここで $T_1$ 性より $\{y\}$ は閉集合である）。
**Hypotheses**:
- $(X, \tau)$ は $M_3$ 空間である（SPEC.md §2.6 / Proj.IsM3）。

### L-0015 (formal_status: 未着手)
**Statement**: 集合 $B := \mathbb{R}^2$ 上に、各 $(u, v)$（$v \neq 0$）については単元集合 $\{(u, v)\}$ を基本近傍とし、各 $(x, 0)$（$x \in \mathbb{R}$）については $r > 0$ にわたり $T(x, r) := \{(x, 0)\} \cup \{(u, v) \in \mathbb{R}^2 : |u - x| < r,\ |v| < r|u - x|\}$ を基本近傍として生成される位相 $\tau_B$ を入れる（蝶ネクタイ空間）。このとき $(B, \tau_B)$ は以下をすべて満たす：(a) $\tau_B$ は有効な位相であり、第一可算かつ $T_1$ 空間である；(b) $(B, \tau_B)$ は $M_3$ 空間である；(c) $(B, \tau_B)$ は $M_1$ 空間である；(d) $(B, \tau_B)$ は $\sigma$-局所有限開基を持たない（したがって Nagata–Smirnov の距離化定理の下で距離化可能でない）。
**Hypotheses**:
- $\mathbb{R}$ は実数全体（通常の Euclid 距離と完備性・Baire の範疇定理を備える）であり、$B = \mathbb{R}^2$ 上に上記基本近傍系が与えられている。
**Unverified Premises**: Nagata–Smirnov の距離化定理（(d) の括弧内「距離化可能でない」の帰結のみ）; Baire の範疇定理（ℝ における第2類性）

### L-0026 (formal_status: 未着手)
**Statement**: 閉包保存性の3つの保存則が成り立つ：(a)（局所有限貼合せ）位相空間 $(X, \tau)$ において、添字付けられた局所有限な部分集合族 $\{W_\alpha : \alpha \in A\}$（任意の $z \in X$ に対し $\{\alpha \in A : Q_z \cap W_\alpha \neq \emptyset\}$ が有限となる開近傍 $Q_z \in \tau$ が存在）と、各 $\alpha \in A$ に対する閉包保存族 $\mathcal{C}_\alpha \subseteq \mathcal{P}(X)$ で $\forall C \in \mathcal{C}_\alpha,\ C \subseteq W_\alpha$ を満たすものが与えられたとき、$\mathcal{C} := \bigcup_{\alpha \in A} \mathcal{C}_\alpha$ も閉包保存族である；(b)（$G(F, n)$ による境界制御階層貼合せ）$M_3$ 空間 $(X, \tau)$ の閉集合 $F \subseteq X$ と `[L-0007]` の閉層化 $G$ に対し、各 $n \in \mathbb{N}$ で $\mathcal{C}_n \subseteq \{U \in \tau : U \subseteq G(F, n)\}$ が閉包保存族ならば、$\mathcal{O} := \{\bigcup_{n \in \mathbb{N}} C_n \mid (\forall n \in \mathbb{N},\ C_n \in \mathcal{C}_n) \land F \subseteq \bigcup_{n \in \mathbb{N}} C_n\}$ は閉包保存な開集合族である；(c)（直積の閉包保存性）2つの位相空間 $(X, \tau_X), (Y, \tau_Y)$ において $\mathcal{A} \subseteq \mathcal{P}(X), \mathcal{B} \subseteq \mathcal{P}(Y)$ がそれぞれ閉包保存族ならば、$\mathcal{A} \times_{\mathrm{prod}} \mathcal{B} := \{A \times B : A \in \mathcal{A},\ B \in \mathcal{B}\}$ は直積空間 $X \times Y$ の閉包保存族である。
**Hypotheses**:
- 一般位相空間（(b) のみ $M_3$ 空間 $(X, \tau)$ および閉集合 $F \subseteq X$ を仮定する）。

### L-0037 (formal_status: 形式検証済み)
**Statement**: $M_3$ 空間 $(X, \tau)$（`Proj.IsM3`）の任意の閉部分集合 $F \subseteq X$（部分空間位相 $\tau_F := \{U \cap F : U \in \tau\}$）に対し、写像 $\kappa : \tau_F \to \tau$ が存在して次を満たす：(1) $\forall V \in \tau_F,\ \kappa(V) \cap F = V$；(2) $\forall V_1, V_2 \in \tau_F,\ (V_1 \cap V_2 = \emptyset \implies \kappa(V_1) \cap \kappa(V_2) = \emptyset)$；(3) $\forall V_1, V_2 \in \tau_F,\ (V_1 \subseteq V_2 \implies \kappa(V_1) \subseteq \kappa(V_2))$。
**Hypotheses**:
- $(X, \tau)$ は `Proj.IsM3` を満たす空間であり、$F \subseteq X$ は閉部分集合である。

### L-0142 (formal_status: 未着手)
**Statement**: `(X, τ_X), (Y, τ_Y)` を任意の 2 つの `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）、`A ⊆ X` を閉部分集合、`f : A → Y` を連続写像とする。非交和 `X ⊔ Y := ({0} × X) ∪ ({1} × Y)` 上で `(0, a) ∼ (1, f(a))`（`a ∈ A`）によって生成される同値関係 `∼` の商集合 `Z := (X ⊔ Y) / ∼` に商位相 `τ_Z` を入れた接着空間 `X ∪_f Y`（商写像を `q : X ⊔ Y → Z`、`q_X(x) := q(0, x)`、`q_Y(y) := q(1, y)` とおく）は、常に `Proj.IsM3(Z)`（および `[L-0002]` より `T₃` 空間）である。
**Hypotheses**:
- `(X, τ_X), (Y, τ_Y)` は `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）である。
- `A ⊆ X` は閉部分集合、`f : A → Y` は連続写像である。

## Proof
1. （`Proj.IsM3` 性と退化ケース）：`[L-0015]`(b) と `[L-0006]` と `[L-0142]` より `Z = B ∪_f Y` は `Proj.IsM3(Z)` かつ `[L-0002]` より `T₃` 空間である。`Y = ∅` なら `A = ∅` かつ `Z ≅ B` は `[L-0015]`(c) より `Proj.IsM1(Z)`；`A = ∅`（`Y ≠ ∅`）なら `Z = B ⊔ Y` は 2 つの `M₁` 空間の非交和ゆえ `Proj.IsM1(Z)` である。以下 `Y ≠ ∅` かつ `A ≠ ∅` とする。`Y_Z := q_Y(Y)` は閉かつ `Y` と同相、`(B ∖ A)_Z := q_B(B ∖ A)` は開かつ `B ∖ A` と同相である。
2. （`(B ∖ A)_Z` 上の `σ`-CP 開族）：`[L-0015]`(c) の `B` の `σ`-CP 開基 `ℬ = ⋃_{n ∈ ℕ} ℬ_n` と `[L-0007]` の `G_B(A, m)` を用い、`ℬ^{out}_{n, m} := {q_B(U) : U ∈ ℬ_n, U ⊆ B ∖ cl_B(G_B(A, m))}` とおけば、開集合 `q_Y(Y) ∪ q_B(G_B(A, m) ∖ A) ∈ τ_Z` が和の閉包を `Y_Z` から遮断するため各 `ℬ^{out}_{n, m}` は `Z` で CP 開族であり、`(B ∖ A)_Z` の全点に近傍基を与える。
3. （`Y_Z` 上の `σ`-CP 開族の構成）：`Y` の `σ`-CP 開基 `𝒞 = ⋃_{k ∈ ℕ} 𝒞_k` をとる。`[L-0015]`(b) より `B` は `M₃` 空間、`A ⊆ B` は閉集合であるため、`[L-0037]` を適用して写像 `κ : τ_A → τ_B` で (1) `κ(V) ∩ A = V`、(2) `V₁ ∩ V₂ = ∅ ⇒ κ(V₁) ∩ κ(V₂) = ∅`、(3) `V₁ ⊆ V₂ ⇒ κ(V₁) ⊆ κ(V₂)` を満たすものを固定する。`B₀ := {(u, v) ∈ ℝ² : v ≠ 0}`、`A₀ := {x ∈ ℝ : (x, 0) ∈ A}` とおく。各 `m ∈ ℕ` に対し `ℐ_m := {(j/(3(m+1)), (j+2)/(3(m+1))) : j ∈ ℤ}` は長さ `< 1/(m+1)` の局所有限開被覆であり、`I = (p, q) ∈ ℐ_m`、`r ∈ ℕ_{≥ 1}`、`a₀ ∈ I ∩ A₀` に対し `B(a₀, I, r) := (I × {0}) ∪ {(u, v) ∈ B₀ : u ∈ I, 0 < |v| < (1/r) min(|u - a₀|, u - p, q - u)} ∈ τ_B` とおけば、固定された `(I, r)` について `ℬ_{I, r} := {B(a₀, I, r) : a₀ ∈ I ∩ A₀}` は `B` で CP 開族である。各 `k ∈ ℕ` に対し `𝒪_k ⊆ τ_Z` を、ある `V ∈ 𝒞_k` と各 `a = (a₀, 0) ∈ f^{-1}(V) ∩ (A₀ × {0})` の `(I_a, r_a)`（`m_a ≥ r_a ≥ 1`、`a₀ ∈ I_a ∈ ℐ_{m_a}`、`B(a₀, I_a, r_a) ⊆ κ(f^{-1}(V))`）について `U~ := (f^{-1}(V) ∩ B₀) ∪ ⋃_a B(a₀, I_a, r_a)` をとり `U = q_Y(V) ∪ q_B(U~ ∖ A)` と表せる `U` 全体の族と定める（`[L-0037]`(1) より `U~ ∩ A = f^{-1}(V)` ゆえ `U ∈ τ_Z`）。
4. （`𝒪_k` の CP 性と全体の開基性）：任意の非空部分族 `𝒜 ⊆ 𝒪_k` で各 `U ∈ 𝒜` にデータ `(V_U, U~_U, {(I_{U, a}, r_{U, a})})` を固定し `z ∈ cl_Z(⋃ 𝒜)` をとる。`z = q_Y(y) ∈ Y_Z` なら `D := Y ∖ cl_Y(⋃_{U ∈ 𝒜} V_U) ∈ τ_Y` に対しもし `y ∈ D` なら全 `U ∈ 𝒜` で `f^{-1}(D) ∩ f^{-1}(V_U) = ∅` ゆえ `[L-0037]`(1)(2) より `κ(f^{-1}(D)) ∩ κ(f^{-1}(V_U)) = ∅` かつ `κ(f^{-1}(D)) ∩ A = f^{-1}(D)` となり `W_z := q_Y(D) ∪ q_B(κ(f^{-1}(D)) ∖ A) ∈ τ_Z` が `z` を含み `⋃ 𝒜` と交わらず矛盾するため、`𝒞_k` の CP 性よりある `U₀ ∈ 𝒜` で `z ∈ cl_Z(U₀)`。`z = q_B(b) ∈ (B ∖ A)_Z` なら、`b ∈ B₀` では孤立性より自明、`b = (x, 0)`（`x ∈ ℝ ∖ A₀`）のとき：もし `A₀ = ∅` ならば全 `U ∈ 𝒪_k` で `U~ = f^{-1}(V) ∩ B₀ ⊆ A` すなわち `U ∩ (B ∖ A)_Z = ∅` となり自明（`z ∉ cl_Z(⋃ 𝒜)`）。`A₀ ≠ ∅` ならば `A₀` は `ℝ` で閉ゆえ `ρ := d_ℝ(x, A₀) > 0` であり、`δ ∈ (0, ρ/2]` で `T(x, δ) ⊆ B ∖ A` と交わる `(I, r)` が `1 ≤ r ≤ m < 2/ρ` かつ `ℐ_m` の局所有限性より有限個に限られるため、ある `(I^*, r^*)` と `ℬ_{I^*, r^*}` の CP 性からある `U₀ ∈ 𝒜` で `z ∈ cl_Z(U₀)` となる。また各 `z = q_Y(y) ∈ O ∈ τ_Z` は `V ∈ 𝒞_k` と `ρ_a > 0` に合わせた `(I_a, r_a)` で `U ∈ 𝒪_k` により分離でき、`⋃_{n, m} ℬ^{out}_{n, m} ∪ ⋃_k 𝒪_k` が `Z` の `σ`-CP 開基をなして `Proj.IsM1(Z)` が成り立つ。
