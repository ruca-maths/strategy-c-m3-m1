# Lemma Verification Input (mode: lemma)

- provisional_id: C-R11-13
- mode: lemma

## Statement
1. （`σ`-CP 閉近傍基の `1`-CP 昇格）：`(X, τ)` を `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3(X)`）、`M ⊆ X` を閉部分集合とする。もし `M` が `X` において `σ`-CP 閉近傍基を持つならば、`M` は `X` において `1`-CP 閉近傍基を持ち、したがって `[L-0105]` により `X ∖ M` 上に単一の推移的開近傍割当 `W : X ∖ M → τ`（`∀ z ∈ X ∖ M, z ∈ W(z) ⊆ X ∖ M` かつ `∀ z, z' ∈ X ∖ M, (z' ∈ W(z) ⇒ W(z') ⊆ W(z))`）であって任意の閉集合 `K ⊆ X ∖ M` に対し `M ∩ cl_X(⋃_{z ∈ K} W(z)) = ∅` を満たすものが存在する。
2. （`M₂`・`M₃` 空間におけるコンパクト集合の `1`-CP 閉近傍基）：任意の `M₂` 空間 `(X, τ)`（`SPEC.md` §2.5；`[L-0146]` より任意の `M₃` 空間）の任意のコンパクト部分集合 `M ⊆ X` は `X` において `1`-CP 閉近傍基（および対応する単一の推移的開近傍割当 `W : X ∖ M → τ`）を持つ。
3. （一般 `M₁` 空間におけるコンパクト閉商の無条件 `M₁` 性）：`(Z, τ_Z)` を任意の `M₁` 空間（`SPEC.md` §2.4 / `Proj.IsM1(Z)`；全点 CP 開近傍基や第一可算性を仮定しない）、`M ⊆ Z` を空でないコンパクト部分集合とする。このとき `M` は `Z` で閉集合かつ `Z` において `σ`-CP 開外開基を持ち、したがって `[L-0140]` により閉商空間 `Z / M` は `Proj.IsM1(Z / M)` かつ `Proj.IsM3(Z / M)` を満たす。

## Hypotheses
- (1) では `Proj.IsM3(X)` かつ `M ⊆ X` は `σ`-CP 閉近傍基を持つ閉集合である。
- (2) では `(X, τ)` は `M₂` 空間（または `M₃` 空間）かつ `M ⊆ X` はコンパクト部分集合である。
- (3) では `Proj.IsM1(Z)` かつ `M ⊆ Z` は空でないコンパクト部分集合である。

## Unverified Premises Declared by Candidate
- 選択公理（`Classical.choice`：ステップ 3 での代表 `(n(A), F_A)` の選択、ステップ 5 での各 `x ∈ M` の `B_x` と `𝒞_U` の選択、ならびに `[L-0105]`, `[L-0129]`, `[L-0140]` 経由）

## Depends On (Public Statements Only)
### L-0006 (formal_status: 形式検証済み)
**Statement**: 任意の位相空間 $(X, \tau)$ が $M_1$ 空間（すなわち $T_3$ 空間（$T_1$ かつ正則）であり、かつ $\sigma$-閉包保存な開基 $\mathcal{B}$ を持つ空間）であるならば、$(X, \tau)$ は $M_3$ 空間である。
**Hypotheses**:
- $(X, \tau)$ は $M_1$ 空間である（SPEC.md §2.4 / Proj.IsM1）。

### L-0007 (formal_status: 形式検証済み)
**Statement**: $(X, \tau)$ を $M_3$ 空間とする。このとき、各閉集合 $F \subseteq X$ と $n \in \mathbb{N}$ に開集合 $G(F, n) \in \tau$ を対応させる写像 $G$ が存在して、次をすべて満たす：(1) 各 $G(F, n)$ は開集合であり、$F \subseteq G(F, n+1) \subseteq G(F, n)$；(2) 閉集合 $F_1 \subseteq F_2$ に対し、任意の $n \in \mathbb{N}$ で $G(F_1, n) \subseteq G(F_2, n)$；(3) 任意の閉集合 $F$ に対し $F = \bigcap_{n \in \mathbb{N}} G(F, n) = \bigcap_{n \in \mathbb{N}} \overline{G(F, n)}$；(4) 任意の閉集合 $F \subseteq X$ と任意の $x \in X \setminus F$ に対し、ある $n \in \mathbb{N}$ が存在して $x \notin \overline{\bigcup_{y \in F} G(\{y\}, n)}$ が成り立つ（ここで $T_1$ 性より $\{y\}$ は閉集合である）。
**Hypotheses**:
- $(X, \tau)$ は $M_3$ 空間である（SPEC.md §2.6 / Proj.IsM3）。

### L-0105 (formal_status: 形式検証済み)
**Statement**: $(X, \tau)$ を任意の位相空間、$M \subseteq X$ を任意の閉集合とし、$\mathbb{N} := \{0, 1, 2, \dots\}$ とおく。閉集合 $M$ の $\sigma$-CP 閉近傍基とは、各 $\mathcal{B}_n$（$n \in \mathbb{N}$）が閉集合からなる閉包保存（CP）族であるような族 $\mathcal{B} := \bigcup_{n \in \mathbb{N}} \mathcal{B}_n$ であって、(i) すべての $B \in \mathcal{B}$ に対し $M \subseteq \operatorname{int}(B)$、(ii) 任意の開集合 $O \in \tau$（$M \subseteq O$）に対しある $B \in \mathcal{B}$ が存在して $B \subseteq O$ を満たすものをいう。このとき次の 2 条件は同値である：
- (A) $M$ は $X$ において $\sigma$-CP 閉近傍基 $\mathcal{B} = \bigcup_{n \in \mathbb{N}} \mathcal{B}_n$ を持つ。
- (B) 各 $n \in \mathbb{N}$ と各点 $z \in X \setminus M$ に対し開近傍 $W_n(z) \in \tau$（$z \in W_n(z) \subseteq X \setminus M$）が割り当てられており、次の 2 条件を満たす：
  1. （$X \setminus M$ 上の推移性）すべての $n \in \mathbb{N}$ とすべての $z, z' \in X \setminus M$ に対し、$z' \in W_n(z) \implies W_n(z') \subseteq W_n(z)$。
  2. （閉集合分離条件）任意の閉集合 $K \subseteq X \setminus M$ に対し、ある $n \in \mathbb{N}$ が存在して
     $$M \cap \overline{\bigcup_{z \in K} W_n(z)} = \emptyset$$
     が成り立つ（ここで $K = \emptyset$ のときの空集合和は $\emptyset$ とする）。
さらに、$M$ が $1$-CP 閉近傍基（すなわち $\mathcal{B}_n = \emptyset$（$n \ge 1$）ととれる $\sigma$-CP 閉近傍基 $\mathcal{B} = \mathcal{B}_0$）を持つことと、単一の開近傍割当 $W : X \setminus M \to \tau$（$z \in W(z) \subseteq X \setminus M$）であって (B)-1（$n=0$ に固定）および (B)-2（任意の閉集合 $K \subseteq X \setminus M$ に対し $M \cap \overline{\bigcup_{z \in K} W(z)} = \emptyset$）を満たすものが存在することは同値である。
**Hypotheses**:
- $(X, \tau)$ は任意の位相空間であり、$M \subseteq X$ は閉集合である。
**Unverified Premises**: 選択公理（Classical.choice：ステップ 7 における非空部分族 $\mathcal{B}' \subseteq \mathcal{B}_n$ の各元 $B$ に対する代表閉集合 $K_B$ の選択）

### L-0127 (formal_status: 未着手)
**Statement**: (1) 任意の $M_2$ 空間 $(X, \tau)$（`SPEC.md` §2.5：$T_3$ 空間かつ $\sigma$-閉包保存準基を持つ位相空間）は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3(X)`）である。(2) 任意の $T_3$ 空間 $(X, \tau)$（`SPEC.md` §2.1：$T_1$ かつ正則）について、次の 2 条件は同値である：(a) $(X, \tau)$ は $M_1$ 空間（`SPEC.md` §2.4 / `Proj.IsM1(X)`）である；(b) $(X, \tau)$ は、すべての元 $W \in \mathcal{W}$ が正則閉集合（すなわち $W = \overline{\operatorname{int}(W)}$）であるような $\sigma$-閉包保存（$\sigma$-CP）準基 $\mathcal{W} = \bigcup_{n \in \mathbb{N}} \mathcal{W}_n$ を持つ。(3) したがって ZFC において、正則閉集合からなる $\sigma$-CP 準基を持たない $M_2$ 空間が存在することと、$\exists (X, \tau),\ \mathrm{Proj.IsM2}(X) \land \neg\,\mathrm{Proj.IsM1}(X)$ が成り立つことは同値であり（そのような空間は (1) より特に $\mathrm{Proj.IsM3}(X) \land \neg\,\mathrm{Proj.IsM1}(X)$ を満たす）。
**Hypotheses**:
- (1) では $(X, \tau)$ は任意の $M_2$ 空間、(2) では任意の $T_3$ 空間である。

### L-0129 (formal_status: 未着手)
**Statement**: $(X, \tau)$ を $T_3$ 空間（`SPEC.md` §2.1：$T_1$ かつ正則）とする。(1) **（推移的開近傍割当列による $M_2$ 性の特徴付け）**：$(X, \tau)$ が $M_2$ 空間（`SPEC.md` §2.5）であることと、各 $n \in \mathbb{N}$ と各 $z \in X$ に開近傍 $V_n(z) \in \tau$（$z \in V_n(z)$）を対応させる写像列 $\{V_n\}_{n \in \mathbb{N}}$ が存在して次の 2 条件を満たすことは同値である：(i) すべての $n \in \mathbb{N}$ とすべての $z, z' \in X$ に対し、$V_{n+1}(z) \subseteq V_n(z)$ かつ $\bigl(z' \in V_n(z) \implies V_n(z') \subseteq V_n(z)\bigr)$；(ii) 任意の閉集合 $K \subseteq X$ と任意の点 $p \in X \setminus K$ に対し、ある $n \in \mathbb{N}$ が存在して $p \notin \overline{\bigcup_{z \in K} V_n(z)}$ が成り立つ（$K = \emptyset$ のとき空集合和は $\emptyset$）。(2) **（$M_2$ 空間におけるコンパクト部分集合の `[L-0105]`(B) 割当列と $\sigma$-CP 閉近傍基・開外開基）**：$(X, \tau)$ が $M_2$ 空間であり、$M \subseteq X$ が任意のコンパクト部分集合であるならば、(a) $M$ は $X$ の閉集合であり、(1) の $\{V_n\}_{n \in \mathbb{N}}$ を用いて $W_n(z) := V_n(z) \cap (X \setminus M)$（$z \in X \setminus M$）と定めると、$\{W_n\}_{n \in \mathbb{N}}$ は `[L-0105]`(B) の条件（$z \in W_n(z) \subseteq X \setminus M$、推移性、および任意の閉集合 $K \subseteq X \setminus M$ に対する $\exists n \in \mathbb{N},\ M \cap \overline{\bigcup_{z \in K} W_n(z)} = \emptyset$）を満たす。したがって `[L-0105]` より $M$ は $X$ において $\sigma$-CP 閉近傍基を持つ；(b) さらに $(X, \tau)$ がすべての点で CP 開近傍基を持つ $M_3$ 空間（特に `[L-0054]` より任意の第一可算 $M_2 \land M_3$ 空間）であるならば、`[L-0075]`（または `[L-0106]`(2)）により $M$ は $X$ において $\sigma$-CP 開外開基を持つ。
**Hypotheses**:
- $(X, \tau)$ は $T_3$ 空間（(2) では $M_2$ 空間、さらに (2)(b) では全点 CP 開近傍基を持つ $M_3$ 空間）であり、(2) では $M \subseteq X$ はコンパクト部分集合である。
**Unverified Premises**: 選択公理（Classical.choice：ステップ 5 の代表閉集合 K_Q と点 z_Q の選択、ステップ 6 の開分離近傍 (U_y, V_y) と自然数 n(p) の選択、ならびに台帳補題 [L-0054], [L-0075], [L-0105], [L-0106], [L-0107] 経由）

### L-0140 (formal_status: 未着手)
**Statement**: `(Z, τ_Z)` を位相空間、`M ⊆ Z` を空でない閉集合（非コンパクトを許す）、`p_M ∉ Z ∖ M` を新しい点とし、台集合 `Y := (Z ∖ M) ∪ {p_M}` 上に全射 `q : Z → Y` を `q(z) := z`（`z ∈ Z ∖ M`）、`q(z) := p_M`（`z ∈ M`）で定め、商位相 `τ_Y := {W ⊆ Y : q^{-1}(W) ∈ τ_Z}` を入れる。このとき次が成り立つ：
1. （商写像の閉性と `M₃` 性の保存）：`q` は閉連続全射であり、任意の部分集合 `A ⊆ Z` に対し `cl_Y(q(A)) = q(cl_Z(A))` が成り立つ。さらに `(Z, τ_Z)` が `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）であるならば、商空間 `(Y, τ_Y)` も `M₃` 空間（`Proj.IsM3`）である。
2. （`M₁` 空間における外開基の商特徴付け）：`(Z, τ_Z)` が `M₁` 空間（`SPEC.md` §2.4 / `Proj.IsM1`）であるならば、次の 3 条件は同値である：(a) `M` は `(Z, τ_Z)` において `σ`-CP 開外開基を持つ；(b) 点 `p_M` は `(Y, τ_Y)` において `σ`-CP 開近傍基を持つ；(c) `(Y, τ_Y)` は `M₁` 空間（`Proj.IsM1`）である。さらに `(Z, τ_Z)` が全点 CP 開近傍基を持つ `M₁` 空間（とくに第一可算 `M₁` 空間）であるならば、`[L-0054]`、`[L-0106]`(2)、および `[L-0105]` により (a)–(c) は次の (d), (e) とも同値である：(d) `M` は `(Z, τ_Z)` において `σ`-CP 閉近傍基を持つ；(e) `Z ∖ M` 上に `[L-0105]`(B) の推移的開近傍割当列 `{W_n}_{n ∈ ℕ}` が存在する。
**Hypotheses**:
- `(Z, τ_Z)` は位相空間であり、`M ⊆ Z` は空でない閉集合である（(1) 後半では `Proj.IsM3(Z)`、(2) では `Proj.IsM1(Z)` および後半では全点 CP 開近傍基を仮定する）。
**Unverified Premises**: 選択公理（`Classical.choice`：(2) 後半の (d) `⇔` (e) で `[L-0105]` を経由）

### L-0146 (formal_status: 未着手)
**Statement**: 任意の `M₃` 空間 `(X, τ)`（`SPEC.md` §2.6 / `Proj.IsM3`）は `M₂` 空間（`SPEC.md` §2.5：`T₃` 空間（`T₁` かつ正則）であり、`σ`-閉包保存（`σ`-CP）準基を持つ位相空間）である。したがって `(X, τ)` は、`[L-0129]`(1) の条件 (i)(ii) を満たす減少推移的開近傍割当列 `{V_n}_{n ∈ ℕ}`、および `[L-0107]`(1) による閉集合からなる `σ`-CP 準基 `𝒬 = ⋃_{n ∈ ℕ} 𝒬_n` を持つ。
**Hypotheses**:
- `(X, τ)` は任意の `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）である。
**Unverified Premises**: 選択公理（`Classical.choice` / 可算選択公理：ステップ 3 における点列 `(y_m)_{m ∈ ℕ}` の選択、ステップ 4 における `[L-0025]`(a) の局所有限開精密化 `𝒪_m` と各 `O ∈ 𝒪'_m` の代表元 `y_O ∈ X` の選択、ならびに `[L-0007]`, `[L-0107]`, `[L-0129]` を経由）

## Proof
1. （(1) の退化ケース）：`X = ∅` のときは `M = ∅` であり、`{∅}` が `1`-CP 閉近傍基をなし、空写像 `W : ∅ → τ` が `[L-0105]` の条件を満たす。`M = ∅`（`X ≠ ∅`）のときも `int_X(∅) = ∅ ⊇ ∅` ゆえ `{∅}` が `1`-CP 閉近傍基をなし、`[L-0105]` より `W`（`W(z) := X`）が存在する。`M = X ≠ ∅` のときは `{X}` が `1`-CP 閉近傍基をなし、`X ∖ M = ∅` 上の空写像 `W` が条件を満たす。以下 `∅ ≠ M ⊊ X` とする。
2. （`1`-CP 閉近傍基 `ℬ^*` の構成）：仮定より `M` の `σ`-CP 閉近傍基 `ℱ = ⋃_{n ∈ ℕ} ℱ_n` をとる。`[L-0007]` により `M` に対する減少開近傍列 `{G(M, n)}_{n ∈ ℕ}`（`M ⊆ G(M, n+1) ⊆ G(M, n) ∈ τ` かつ `M = ⋂_{n ∈ ℕ} cl_X(G(M, n))`）をとる。各 `n ∈ ℕ` に対し閉集合 `K_n := cl_X(G(M, n))`（`K_{n+1} ⊆ K_n`、`M ⊆ G(M, n) ⊆ K_n`、`⋂_{n ∈ ℕ} K_n = M`）とおき、閉集合族 `ℬ^* := {F ∩ K_n : n ∈ ℕ, F ∈ ℱ_n}` を定める。任意の `B = F ∩ K_n ∈ ℬ^*` は閉集合同士の交わりゆえ閉集合であり、`M ⊆ int_X(F) ∩ G(M, n) ⊆ B` より `M ⊆ int_X(B)` を満たす。また任意の開集合 `O ∈ τ`（`M ⊆ O`）に対し、ある `n ∈ ℕ` と `F ∈ ℱ_n` で `F ⊆ O` となるため `F ∩ K_n ∈ ℬ^*` は `F ∩ K_n ⊆ O` を満たす。
3. （`ℬ^*` の CP 性と (1) の結論）：任意の部分族 `𝒜 ⊆ ℬ^*` をとる（`𝒜 = ∅` なら自明）。`𝒜 ≠ ∅` とし、選択公理により各 `A ∈ 𝒜` に `A = F_A ∩ K_{n(A)}`（`F_A ∈ ℱ_{n(A)}`）を満たす組 `(n(A), F_A)` を固定する。任意の `z ∈ cl_X(⋃ 𝒜)` をとる。もし `z ∈ M` なら任意の `A₀ ∈ 𝒜` に対し `M ⊆ A₀ = cl_X(A₀)` ゆえ `z ∈ cl_X(A₀)`。もし `z ∉ M` なら `⋂_{n ∈ ℕ} K_n = M` よりある `N ∈ ℕ` で `z ∉ K_N` となる。`𝒜_{≥ N} := {A ∈ 𝒜 : n(A) ≥ N}` の和は閉集合 `K_N` に含まれるため `z ∉ cl_X(⋃ 𝒜_{≥ N})` である。よって `N ≥ 1` かつ有限和の閉包分配よりある `n < N` に対し `𝒜_n := {A ∈ 𝒜 : n(A) = n}` が `z ∈ cl_X(⋃ 𝒜_n)` を満たす。しかるに `⋃ 𝒜_n = (⋃_{A ∈ 𝒜_n} F_A) ∩ K_n` であり、`{F_A : A ∈ 𝒜_n} ⊆ ℱ_n` は閉集合の CP 族の部分族ゆえ `⋃_{A ∈ 𝒜_n} F_A` は閉集合、したがって `⋃ 𝒜_n` も閉集合となる。よって `z ∈ cl_X(⋃ 𝒜_n) = ⋃ 𝒜_n` となりある `A₁ ∈ 𝒜` で `z ∈ A₁ = cl_X(A₁)` である。ゆえに `ℬ^*` は `M` の `1`-CP 閉近傍基であり、`[L-0105]` より `W` が存在する。
4. （(2) の証明）：`(X, τ)` が `M₂` 空間のとき、`[L-0127]`(1) より `M₃` 空間である（逆に `M₃` 空間なら `[L-0146]` より `M₂` 空間である）。`[L-0129]`(2)(a) によりコンパクト部分集合 `M ⊆ X` は `X` の閉集合であり、`σ`-CP 閉近傍基を持つため、(1) より `1`-CP 閉近傍基および単一の推移的開近傍割当 `W` を持つ。
5. （(3) の証明）：`(Z, τ_Z)` を `M₁` 空間、`ℬ = ⋃_{n ∈ ℕ} ℬ_n` をその `σ`-CP 開基とする（空でないコンパクト部分集合 `M ⊆ Z` の存在より `Z ≠ ∅`）。`SPEC.md` §2.4 より `Z` は `T₃` 空間、したがって `T₂`（Hausdorff）空間であるため、コンパクト部分集合 `M` は `Z` の閉集合である。各 `n ∈ ℕ` に対し `ℬ'_n := ⋃_{k ≤ n} ℬ_k` とおくと、有限個の CP 族の和は CP 族ゆえ各 `ℬ'_n ⊆ τ_Z` は CP 開族であり、`ℬ'_n ⊆ ℬ'_{n+1}` を満たす。各 `n ∈ ℕ` に対し `𝒰_n := { ⋃ 𝒞 : 𝒞 ⊆ ℬ'_n, M ⊆ ⋃ 𝒞 } ⊆ τ_Z` とおくと、任意の非空部分族 `𝒜 ⊆ 𝒰_n` に対し選択公理で各 `U ∈ 𝒜` に `U = ⋃ 𝒞_U`（`𝒞_U ⊆ ℬ'_n`）を固定すれば、`ℬ'_n` の CP 性から `cl_Z(⋃ 𝒜) = cl_Z(⋃ (⋃_{U ∈ 𝒜} 𝒞_U)) = ⋃_{U ∈ 𝒜} ⋃_{B ∈ 𝒞_U} cl_Z(B) ⊆ ⋃_{U ∈ 𝒜} cl_Z(U)` となる（`𝒜 = ∅` なら自明）。よって各 `𝒰_n` は CP 開族であり、全元が `M` を含む。任意の開集合 `O ∈ τ_Z`（`M ⊆ O`）に対し、各 `x ∈ M` につき選択公理で `n(x) ∈ ℕ` と `B_x ∈ ℬ'_{n(x)}`（`x ∈ B_x ⊆ O`）を選び、`M ≠ ∅` のコンパクト性から有限部分被覆 `M ⊆ ⋃_{i=1}^s B_{x_i}`（`s ≥ 1`、相異なる点 `x₁, ..., x_s ∈ M`）をとれば、`N := max_{1 ≤ i ≤ s} n(x_i)` に対し `⋃_{i=1}^s B_{x_i} ∈ 𝒰_N` が `M ⊆ ⋃_{i=1}^s B_{x_i} ⊆ O` を満たす。よって `M` は `Z` で `σ`-CP 開外開基を持ち、`M` が空でない閉集合であるため `[L-0140]`(1)(2)（および `[L-0006]`）により `Proj.IsM1(Z / M)` かつ `Proj.IsM3(Z / M)` を満たす。
