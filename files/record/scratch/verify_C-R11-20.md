# Lemma Verification Input (mode: lemma)

- provisional_id: C-R11-20
- mode: lemma

## Statement
`f : (Z, τ_Z) → (Y, τ_Y)` を位相空間の間の閉連続全射とする。
1. （開かつ閉連続全射による `M₁`・`M₂`・`σ`-CP 開外開基の保存）：`f` がさらに開写像であるならば：(a) `Proj.IsM1(Z) ⇒ Proj.IsM1(Y)`；(b) `Z` が `M₂` 空間ならば `Y` も `M₂` 空間；(c) 閉集合 `M ⊆ Y` に対し `f^{-1}(M)` が `Z` で `σ`-CP（resp. `1`-CP）開外開基を持てば `M` も `Y` で `σ`-CP（resp. `1`-CP）開外開基を持つ。
2. （繊維外部単射領域での `σ`-CP 開外開基の同値保存）：`Y_{≥ 2} := {y ∈ Y : |f^{-1}({y})| ≥ 2}` とおく。閉集合 `M ⊆ Y` が `Y_{≥ 2} ⊆ M` を満たすならば、`f^{-1}(M)` が `Z` で `σ`-CP（resp. `1`-CP）開外開基を持つことと、`M` が `Y` で `σ`-CP（resp. `1`-CP）開外開基を持つことは同値である。
3. （閉離散非単元繊維集合を持つ `M₁` 空間の閉連続像における `M₁` 保存定理）：`Proj.IsM1(Z)` であり、`Y_{≥ 2}` が `Y` の閉かつ離散部分空間（とくに `Y_{≥ 2}` が有限集合である場合を含む）であって、すべての `y ∈ Y_{≥ 2}` に対して `f^{-1}({y})` が `Z` で `σ`-CP 開外開基を持つならば、`Proj.IsM1(Y)` である。とくに次の 3 つの場合はいずれも `Proj.IsM1(Y)` となる：
   - **(3a)（閉離散非単元繊維を持つ有限対一閉連続像）**：`Proj.IsM1(Z)`、`f` が有限対一閉連続全射、かつ `Y_{≥ 2}` が `Y` で閉かつ離散（とくに有限集合）である場合；
   - **(3b)（`[C-R11-19]` 条件繊維を持つ閉離散縮約）**：`Proj.IsM1(Z)`、`Y_{≥ 2}` が `Y` で閉かつ離散であり、すべての `y ∈ Y_{≥ 2}` で `F_y := f^{-1}({y})` 自体が疎閉で `[C-R11-19]`(1) を直接満たすか、または境界 `Bd_Z(F_y)` がコンパクトまたは `[L-0139]`(1)(a) を満たしかつ `cl_Z(E_{¬CP} ∖ Bd_Z(F_y)) ∩ Bd_Z(F_y) = ∅`（とくに全点 CP 開近傍基を持つ `M₁` 空間では `E_{¬CP} = ∅` より自動成立）であるか、または `[C-R11-19]`(2) を満たす場合；
   - **(3c)（離散閉集合族の同時商縮約）**：`Proj.IsM1(Z)` であり `{M_α : α ∈ A}` が `Z` の空でない離散閉集合族であって各 `M_α` が `Z` で `σ`-CP 開外開基を持つ（とくに有限集合や `[C-R11-19]`(1)(2) を満たす場合）とき、商集合 `Y_quot := (Z ∖ ⋃_{α ∈ A} M_α) ∪ {p_α : α ∈ A}`（新点 `p_α` 同士は相異なる）の商空間は `Proj.IsM1` である。

## Hypotheses
- `f : (Z, τ_Z) → (Y, τ_Y)` は閉連続全射であり、各部で開性・`Y_{≥ 2} ⊆ M`・`Proj.IsM1(Z)` と `Y_{≥ 2}` 条件を仮定する。

## Unverified Premises Declared by Candidate
- [C-R11-15]（同ラウンド暫定候補；未検証前提）
- [C-R11-19]（同ラウンド暫定候補；未検証前提）
- 選択公理（`Classical.choice`：手順 1, 2 での原像・有限和の代表選択、手順 3 の `𝒰^{(y)}` と `{W_y}` 選択、ならびに依存補題経由）

## Depends On (Public Statements Only)
### L-0002 (formal_status: 形式検証済み)
**Statement**: 任意の位相空間 $(X, \tau)$ が $M_3$ 空間（すなわち $T_1$ 空間であり、かつ各開集合 $U \in \tau$ に開集合列 $\{S(U, n)\}_{n \in \mathbb{N}} \in \tau^{\mathbb{N}}$ を対応させる写像 $S$ で、(i) $U = \bigcup_{n \in \mathbb{N}} S(U, n) = \bigcup_{n \in \mathbb{N}} \overline{S(U, n)}$、(ii) $U \subseteq V \implies \forall n \in \mathbb{N},\ S(U, n) \subseteq S(V, n)$ を満たすものが存在する）であるならば、$(X, \tau)$ は $T_3$ 空間（すなわち $T_1$ 空間かつ正則空間）である。
**Hypotheses**:
- $(X, \tau)$ は $M_3$ 空間である（SPEC.md §2.6 / Proj.IsM3）。

### L-0006 (formal_status: 形式検証済み)
**Statement**: 任意の位相空間 $(X, \tau)$ が $M_1$ 空間（すなわち $T_3$ 空間（$T_1$ かつ正則）であり、かつ $\sigma$-閉包保存な開基 $\mathcal{B}$ を持つ空間）であるならば、$(X, \tau)$ は $M_3$ 空間である。
**Hypotheses**:
- $(X, \tau)$ は $M_1$ 空間である（SPEC.md §2.4 / Proj.IsM1）。

### L-0024 (formal_status: 未着手)
**Statement**: 任意の $M_3$ 空間 $(X, \tau)$ は集団正規（collectionwise normal）である。すなわち、添字付けられた任意の離散閉集合族 $\{F_\alpha : \alpha \in A\}$（各 $F_\alpha$ は閉集合であり、任意の $z \in X$ に対し $\{\alpha \in A : O_z \cap F_\alpha \neq \emptyset\}$ の濃度が $\le 1$ となる開近傍 $O_z \in \tau$ が存在する）と、各 $\alpha \in A$ で $F_\alpha \subseteq W_\alpha$ を満たす開集合族 $\{W_\alpha : \alpha \in A\}$ が与えられたとき、添字付けられた離散開集合族 $\{U_\alpha : \alpha \in A\}$（各 $U_\alpha \in \tau$ であり、任意の $z \in X$ に対し $\{\alpha \in A : O'_z \cap U_\alpha \neq \emptyset\}$ の濃度が $\le 1$ となる開近傍 $O'_z \in \tau$ が存在する）であって、すべての $\alpha \in A$ で $F_\alpha \subseteq U_\alpha \subseteq W_\alpha$ を満たすものが存在する。
**Hypotheses**:
- $(X, \tau)$ は $M_3$ 空間（SPEC.md §2.6 / Proj.IsM3）である。
- $\{F_\alpha : \alpha \in A\}$ は離散閉集合族であり、各 $\alpha \in A$ で $F_\alpha \subseteq W_\alpha \in \tau$ である。

### L-0026 (formal_status: 未着手)
**Statement**: 閉包保存性の3つの保存則が成り立つ：(a)（局所有限貼合せ）位相空間 $(X, \tau)$ において、添字付けられた局所有限な部分集合族 $\{W_\alpha : \alpha \in A\}$（任意の $z \in X$ に対し $\{\alpha \in A : Q_z \cap W_\alpha \neq \emptyset\}$ が有限となる開近傍 $Q_z \in \tau$ が存在）と、各 $\alpha \in A$ に対する閉包保存族 $\mathcal{C}_\alpha \subseteq \mathcal{P}(X)$ で $\forall C \in \mathcal{C}_\alpha,\ C \subseteq W_\alpha$ を満たすものが与えられたとき、$\mathcal{C} := \bigcup_{\alpha \in A} \mathcal{C}_\alpha$ も閉包保存族である；(b)（$G(F, n)$ による境界制御階層貼合せ）$M_3$ 空間 $(X, \tau)$ の閉集合 $F \subseteq X$ と `[L-0007]` の閉層化 $G$ に対し、各 $n \in \mathbb{N}$ で $\mathcal{C}_n \subseteq \{U \in \tau : U \subseteq G(F, n)\}$ が閉包保存族ならば、$\mathcal{O} := \{\bigcup_{n \in \mathbb{N}} C_n \mid (\forall n \in \mathbb{N},\ C_n \in \mathcal{C}_n) \land F \subseteq \bigcup_{n \in \mathbb{N}} C_n\}$ は閉包保存な開集合族である；(c)（直積の閉包保存性）2つの位相空間 $(X, \tau_X), (Y, \tau_Y)$ において $\mathcal{A} \subseteq \mathcal{P}(X), \mathcal{B} \subseteq \mathcal{P}(Y)$ がそれぞれ閉包保存族ならば、$\mathcal{A} \times_{\mathrm{prod}} \mathcal{B} := \{A \times B : A \in \mathcal{A},\ B \in \mathcal{B}\}$ は直積空間 $X \times Y$ の閉包保存族である。
**Hypotheses**:
- 一般位相空間（(b) のみ $M_3$ 空間 $(X, \tau)$ および閉集合 $F \subseteq X$ を仮定する）。

### L-0053 (formal_status: 未着手)
**Statement**: $(X, \tau)$ を位相空間とし、部分集合 $S \subseteq X$ の閉包保存（CP）外開基とは CP 開族 $\mathcal{O}_S \subseteq \tau$ で $\forall O \in \mathcal{O}_S,\ S \subseteq O$ かつ $\forall W \in \tau,\ (S \subseteq W \implies \exists O \in \mathcal{O}_S,\ S \subseteq O \subseteq W)$ を満たすもの、$\sigma$-CP 外開基とは同様の 2 条件を満たす $\sigma$-CP 開族 $\mathcal{O}_S = \bigcup_{n \in \mathbb{N}} \mathcal{O}_{S, n}$ をいう。このとき次が成り立つ：(a) $\mathcal{W} \subseteq \mathcal{P}(X)$ が閉集合からなる CP 族であり、すべての $W \in \mathcal{W}$ が正則閉集合（$\overline{\operatorname{int}(W)} = W$）ならば、開集合族 $\{\operatorname{int}(W) : W \in \mathcal{W}\}$ は CP 開族である；(b) $H \subseteq X$ を閉集合とし、$M := \operatorname{Bd}(H) = H \setminus \operatorname{int}(H)$ とおく。このとき $M$ は疎閉集合（閉集合かつ $\operatorname{int}(M) = \emptyset$）であり、もし $M$ が CP 外開基（または $\sigma$-CP 外開基）を持つならば、$H$ も CP 外開基（または $\sigma$-CP 外開基）を持つ。
**Hypotheses**:
- $(X, \tau)$ は任意の位相空間である。

### L-0127 (formal_status: 未着手)
**Statement**: (1) 任意の $M_2$ 空間 $(X, \tau)$（`SPEC.md` §2.5：$T_3$ 空間かつ $\sigma$-閉包保存準基を持つ位相空間）は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3(X)`）である。(2) 任意の $T_3$ 空間 $(X, \tau)$（`SPEC.md` §2.1：$T_1$ かつ正則）について、次の 2 条件は同値である：(a) $(X, \tau)$ は $M_1$ 空間（`SPEC.md` §2.4 / `Proj.IsM1(X)`）である；(b) $(X, \tau)$ は、すべての元 $W \in \mathcal{W}$ が正則閉集合（すなわち $W = \overline{\operatorname{int}(W)}$）であるような $\sigma$-閉包保存（$\sigma$-CP）準基 $\mathcal{W} = \bigcup_{n \in \mathbb{N}} \mathcal{W}_n$ を持つ。(3) したがって ZFC において、正則閉集合からなる $\sigma$-CP 準基を持たない $M_2$ 空間が存在することと、$\exists (X, \tau),\ \mathrm{Proj.IsM2}(X) \land \neg\,\mathrm{Proj.IsM1}(X)$ が成り立つことは同値であり（そのような空間は (1) より特に $\mathrm{Proj.IsM3}(X) \land \neg\,\mathrm{Proj.IsM1}(X)$ を満たす）。
**Hypotheses**:
- (1) では $(X, \tau)$ は任意の $M_2$ 空間、(2) では任意の $T_3$ 空間である。

### L-0129 (formal_status: 未着手)
**Statement**: $(X, \tau)$ を $T_3$ 空間（`SPEC.md` §2.1：$T_1$ かつ正則）とする。(1) **（推移的開近傍割当列による $M_2$ 性の特徴付け）**：$(X, \tau)$ が $M_2$ 空間（`SPEC.md` §2.5）であることと、各 $n \in \mathbb{N}$ と各 $z \in X$ に開近傍 $V_n(z) \in \tau$（$z \in V_n(z)$）を対応させる写像列 $\{V_n\}_{n \in \mathbb{N}}$ が存在して次の 2 条件を満たすことは同値である：(i) すべての $n \in \mathbb{N}$ とすべての $z, z' \in X$ に対し、$V_{n+1}(z) \subseteq V_n(z)$ かつ $\bigl(z' \in V_n(z) \implies V_n(z') \subseteq V_n(z)\bigr)$；(ii) 任意の閉集合 $K \subseteq X$ と任意の点 $p \in X \setminus K$ に対し、ある $n \in \mathbb{N}$ が存在して $p \notin \overline{\bigcup_{z \in K} V_n(z)}$ が成り立つ（$K = \emptyset$ のとき空集合和は $\emptyset$）。(2) **（$M_2$ 空間におけるコンパクト部分集合の `[L-0105]`(B) 割当列と $\sigma$-CP 閉近傍基・開外開基）**：$(X, \tau)$ が $M_2$ 空間であり、$M \subseteq X$ が任意のコンパクト部分集合であるならば、(a) $M$ は $X$ の閉集合であり、(1) の $\{V_n\}_{n \in \mathbb{N}}$ を用いて $W_n(z) := V_n(z) \cap (X \setminus M)$（$z \in X \setminus M$）と定めると、$\{W_n\}_{n \in \mathbb{N}}$ は `[L-0105]`(B) の条件（$z \in W_n(z) \subseteq X \setminus M$、推移性、および任意の閉集合 $K \subseteq X \setminus M$ に対する $\exists n \in \mathbb{N},\ M \cap \overline{\bigcup_{z \in K} W_n(z)} = \emptyset$）を満たす。したがって `[L-0105]` より $M$ は $X$ において $\sigma$-CP 閉近傍基を持つ；(b) さらに $(X, \tau)$ がすべての点で CP 開近傍基を持つ $M_3$ 空間（特に `[L-0054]` より任意の第一可算 $M_2 \land M_3$ 空間）であるならば、`[L-0075]`（または `[L-0106]`(2)）により $M$ は $X$ において $\sigma$-CP 開外開基を持つ。
**Hypotheses**:
- $(X, \tau)$ は $T_3$ 空間（(2) では $M_2$ 空間、さらに (2)(b) では全点 CP 開近傍基を持つ $M_3$ 空間）であり、(2) では $M \subseteq X$ はコンパクト部分集合である。
**Unverified Premises**: 選択公理（Classical.choice：ステップ 5 の代表閉集合 K_Q と点 z_Q の選択、ステップ 6 の開分離近傍 (U_y, V_y) と自然数 n(p) の選択、ならびに台帳補題 [L-0054], [L-0075], [L-0105], [L-0106], [L-0107] 経由）

### L-0139 (formal_status: 未着手)
**Statement**: 1. （`M₂` 空間における非コンパクト閉集合の余コンパクト一様分離と正則閉 `σ`-CP 準基十分条件）：`(X, τ)` を `M₂` 空間（`SPEC.md` §2.5）とし、`[L-0129]`(1) による減少推移的開近傍割当列を `{V_n}_{n ∈ ℕ}` とする。
   - (a) 閉集合 `M ⊆ X`（非コンパクトを許す）が余コンパクト一様分離条件「`∀ K ⊆ X ∖ M`（閉）, `∃ C ⊆ M`（コンパクト）, `∃ n₀ ∈ ℕ`, `(M ∖ C) ∩ cl_X(⋃_{z ∈ K} (V_{n₀}(z) ∖ M)) = ∅`」を満たすならば、`W_n(z) := V_n(z) ∩ (X ∖ M)`（`z ∈ X ∖ M`）は `[L-0105]`(B) の推移的開近傍割当列をなし、したがって `M` は `X` で `σ`-CP 閉近傍基を持つ。
   - (b) 非コンパクト疎閉境界を持ち得る任意の `M₂` 空間 `(X, τ)` について、次の 2 条件は同値である：(i) `(X, τ)` は `M₁` 空間（`Proj.IsM1`；同値に `[L-0127]`(2) より正則閉集合からなる `σ`-CP 準基を持つ）である；(ii) ある閉集合からなる `σ`-CP 準基 `𝒬 = ⋃_{n ∈ ℕ} 𝒬_n` と各 `n ∈ ℕ` に対する CP 開集合族 `𝒪_n ⊆ τ` が存在して、`∀ n ∈ ℕ, ∀ Q ∈ 𝒬_n, ∀ O ∈ τ, (Q ⊆ O ⇒ ∃ U ∈ 𝒪_n, int(Q) ⊆ U ⊆ O)` が成り立つ。さらに、`[L-0127]`(1) と `[L-0035]` により存在するある `σ`-離散閉ネットワーク `𝒩 = ⋃_{r ∈ ℕ} 𝒩_r` のすべての元 `N ∈ 𝒩` の疎閉境界 `Bd(N)` が `σ`-CP 開外開基を持つならば、(i), (ii) が成り立つ。
2. （孤立点補空間 `M₂`／`M₁` 空間の疎閉部分空間上での境界保存 `σ`-CP 開基の 4 条件同値還元）：`(Z, τ_Z)` を `M₂` 空間とし、`F ⊆ Z` を閉部分集合であって補空間 `Z ∖ F` のすべての点が `Z` の孤立点であるものとする（`F` は非コンパクト・疎閉を許す）。このとき ZFC において次の 4 条件は互いに同値である：
   - (i) `(F, τ_F)` は `M₁` 空間である；
   - (ii) `(Z, τ_Z)` は `M₁` 空間であり、かつすべての元 `C ∈ 𝒞` について `[L-0027]` の境界保存条件 `cl_Z(C) ∩ F ⊆ cl_F(C ∩ F)` を満たす `σ`-CP 開基 `𝒞` を持つ；
   - (iii) `(F, τ_F)` は正則閉集合（`W = cl_F(int_F(W))`）からなる `σ`-CP 準基を持つ；
   - (iv) `(Z, τ_Z)` において開集合族列 `{𝒪_n}_{n ∈ ℕ}`（各 `𝒪_n ⊆ τ_Z`）が存在して、(a) 各 `𝒪_n` は `Z` で CP であり、(b) すべての `O ∈ ⋃_{n ∈ ℕ} 𝒪_n` で境界保存条件 `cl_Z(O) ∩ F ⊆ cl_F(O ∩ F)` を満たし、(c) 任意の `x ∈ F` と `U ∈ τ_Z`（`x ∈ U`）に対しある `n ∈ ℕ` と `O ∈ 𝒪_n` が存在して `x ∈ O ⊆ U` を満たす。
**Hypotheses**:
- (1) では `(X, τ)` は `M₂` 空間、(2) では `(Z, τ_Z)` は `M₂` 空間かつ `F ⊆ Z` は `Z ∖ F` の全点が `Z` で孤立点となる閉集合である。
**Unverified Premises**: 選択公理（`Classical.choice` / 可算選択公理：(1)(a) におけるコンパクト部分集合 `C` 上の各点 `p ∈ C` に対する `n(p)` の選択、ならびに `[L-0033]`, `[L-0105]`, `[L-0126]`, `[L-0129]` を経由）

### C-R11-15 (intra-round candidate; provisional)
**Statement**: `(Z, τ_Z), (Y, τ_Y)` を位相空間、`f : Z → Y` を閉連続全射とする（とくに閉商空間への商写像を含む）。このとき次が成り立つ：
1. （閉連続全射の閉包公式と飽和核）：任意の `A ⊆ Z` に対し `cl_Y(f(A)) = f(cl_Z(A))`、任意の `B ⊆ Y` に対し `cl_Y(B) = f(cl_Z(f^{-1}(B)))`。また任意の `U ∈ τ_Z` に対し飽和核 `f^#(U) := Y ∖ f(Z ∖ U) = {y ∈ Y : f^{-1}({y}) ⊆ U}` は `τ_Y` に属し、`U₁ ⊆ U₂ ⇒ f^#(U₁) ⊆ f^#(U₂)` および `f^{-1}(f^#(U)) ⊆ U` を満たす。
2. （単調正規＋`σ`-CP 閉ネットワーク `⇒ M₃`）：`(Y, τ_Y)` が `T₁` 空間・単調正規（分離写像 `H_Y` を持つ）・`σ`-CP 閉ネットワーク `ℳ = ⋃_{n ∈ ℕ} ℳ_n` を持つならば、`(Y, τ_Y)` は `M₃` 空間（`Proj.IsM3(Y)`）である。
3. （`M₃` 空間の一般閉連続像の `M₃` 保存）：`Proj.IsM3(Z)` ならば `(Y, τ_Y)` は `Proj.IsM3(Y)`（とくに `[L-0002]` より `T₃` かつ `[L-0025]` よりパラコンパクト）である。
**Hypotheses**:
- `f : (Z, τ_Z) → (Y, τ_Y)` は閉連続全射である（(2) は一般の `T₁`・単調正規・`σ`-CP 閉ネットワーク空間 `(Y, τ_Y)` についての主張、(3) では `Proj.IsM3(Z)` を仮定する）。
**Unverified Premises**: 選択公理（`Classical.choice`：`[L-0013]`, `[L-0025]`, `[L-0035]` を経由）

### C-R11-19 (intra-round candidate; provisional)
**Statement**: 1. （非 CP 点閉離条件の下での疎閉境界における `σ`-CP / `1`-CP 閉近傍基から開外開基への変換）：`(X, τ)` を `M₃` 空間（`Proj.IsM3(X)`）、`M ⊆ X` を疎閉集合（閉集合かつ `int_X(M) = ∅`）とし、`E_{¬CP} := {p ∈ X : p は X において CP 開近傍基を持たない}` とおく。もし `cl_X(E_{¬CP} ∖ M) ∩ M = ∅`（とくに `E_{¬CP} ⊆ M` の場合、および `E_{¬CP}` が `X` で閉離散集合や有限集合の場合を含む）であり、かつ `M` が `X` において `σ`-CP 閉近傍基（resp. `1`-CP 閉近傍基）を持つならば、`M` は `X` において `σ`-CP 開外開基（resp. `1`-CP 開外開基）を持つ。
2. （局所孤立補空間条件による `1`-CP clopen 外開基の無条件構成）：`(X, τ)` を正規 `T₁` 空間（とくに `[L-0013]` より任意の `M₃` 空間）、`M ⊆ X` を閉集合とする。もし `M` を含む開集合 `U₀ ∈ τ` が存在して `U₀ ∖ M` のすべての点が `X` の孤立点である（同値に、非孤立点集合 `X' := {x ∈ X : {x} ∉ τ}` に対し `cl_X(X' ∖ M) ∩ M = ∅`）ならば、`M` はすべての元が clopen 集合である `1`-CP 開外開基を持つ。とくに、非孤立点集合 `X'` が閉離散部分空間である任意の `M₃` 空間 `(X, τ)`（非可算・非第一可算点を許す）においては、すべての点 `p ∈ X` が clopen 集合からなる `1`-CP 開近傍基を持ち、したがって `[L-0022]`(2)(3) より `Proj.IsM1(X)` である。
3. （非第一可算点を許容する `M₂`・`M₃` 空間の `M₁` 新十分条件）：`(X, τ)` を `M₂` 空間（`[L-0146]` より任意の `M₃` 空間）とする。もし `[L-0127]`(1) と `[L-0035]` により存在するある `σ`-離散閉ネットワーク `𝒩` のすべての元 `N ∈ 𝒩` について、疎閉境界 `M := Bd(N) = N ∖ int_X(N)` が `cl_X(E_{¬CP} ∖ M) ∩ M = ∅` を満たし、かつ `M` がコンパクトであるかまたは `[L-0139]`(1)(a) の余コンパクト一様分離条件を満たすならば、`(X, τ)` は `Proj.IsM1(X)` である。とくに `E_{¬CP}` が `X` の閉離散部分空間（有限集合・高々 1 点集合を含む）であり、ある `σ`-離散閉ネットワーク `𝒩` の全元 `N ∈ 𝒩` の境界 `Bd(N)` がコンパクトまたは `[L-0139]`(1)(a) を満たすならば、`Proj.IsM1(X)` である。
**Hypotheses**:
- (1) では `Proj.IsM3(X)`、`M ⊆ X` は疎閉集合、`cl_X(E_{¬CP} ∖ M) ∩ M = ∅`、`M` は `σ`-CP（resp. `1`-CP）閉近傍基を持つ。
- (2) では `(X, τ)` は正規 `T₁` 空間（後半は `Proj.IsM3(X)`）、`M ⊆ X` は閉集合である。
- (3) では `(X, τ)` は `M₂` 空間（または `Proj.IsM3(X)`）である。
**Unverified Premises**: 選択公理（`Classical.choice`：手順 2 での `𝒰(p)` 選択、手順 3–4 での表現データおよび `U_{n, p}` の選択、ならびに依存補題経由）

## Proof
1. （(1) の証明）：開かつ閉連続全射 `f` と `Z` の CP 族 `𝒜` に対し、任意部分族 `𝒞' ⊆ f(𝒜)` で `C = f(A_C)`（`A_C ∈ 𝒜`）をとれば、`[C-R11-15]`(1) と `𝒜` の CP 性より `cl_Y(⋃ 𝒞') = f(cl_Z(⋃ A_C)) = f(⋃ cl_Z(A_C)) = ⋃_{C ∈ 𝒞'} cl_Y(C)` ゆえ `f(𝒜)` も `Y` で CP である。(a)：`[L-0006]`, `[C-R11-15]`(3), `[L-0002]` より `Y` は `T₃`、かつ `f` の開性より `σ`-CP 開基 `{f(ℬ_n)}` が得られ `Proj.IsM1(Y)`。(b)：`[L-0127]`(1) と `[C-R11-15]`(3) と `[L-0002]` より `Y` は `T₃`、`f` の開性より `z ∈ int_Z(B) ⊆ B ⊆ f^{-1}(W) ⇒ y ∈ int_Y(f(B)) ⊆ f(B) ⊆ W` ゆえ `Y` は `M₂`。(c)：全射性 `M = f(f^{-1}(M))` と `f` の開性より `{f(𝒰_n)}` が `M` の `σ`-CP（resp. `1`-CP）開外開基となる。
2. （(2) の証明）：`(a) ⇒ (b)`：`U ∈ 𝒰_n` が `f^{-1}(M) ⊆ U` を満たせば `Y_{≥ 2} ⊆ M` より `f^{-1}(f(U)) = U ∈ τ_Z` ゆえ `f(U) = f^#(U) ∈ τ_Y`（`[C-R11-15]`(1)）かつ手順 1 と同様に CP 性を保ち `M` の `σ`-CP（resp. `1`-CP）開外開基をなす。`(b) ⇒ (a)`：`O ∈ 𝒪_n`（`M ⊆ O`）で `Y_{≥ 2} ⊆ M` と `[C-R11-15]`(1) より `f^{-1}(cl_Y(O)) = cl_Z(f^{-1}(O))` ゆえ `{f^{-1}(O) : O ∈ 𝒪_n}` は CP 開族であり、任意の `V ∈ τ_Z`（`f^{-1}(M) ⊆ V`）に対し `W := f^#(V) ∈ τ_Y` を介して `f^{-1}(M)` の `σ`-CP（resp. `1`-CP）開外開基となる。
3. （(3) の証明）：`[L-0006]`, `[C-R11-15]`(3), `[L-0002]` より `Y` は `M₃` かつ `T₃` である。`Z = ∅` なら `Y = ∅` で自明；`Y_{≥ 2} = ∅` なら `f` は同相写像で自明。以下 `Z ≠ ∅, Y_{≥ 2} ≠ ∅` とする（なお `Y_{≥ 2}` が有限集合なら `[L-0002]` の `T₁` 性より単元閉集合の有限和として閉集合であり、各 `y ∈ Y_{≥ 2}` で `Y ∖ (Y_{≥ 2} ∖ {y}) ∈ τ_Y` が `Y_{≥ 2}` との交わりを `{y}` に限るため閉離散である）。`[L-0024]` より離散開集合族 `{W_y : y ∈ Y_{≥ 2}}`（`y ∈ W_y ∈ τ_Y`、ゆえに `W_y ∩ Y_{≥ 2} = {y}`）をとる。各 `y ∈ Y_{≥ 2}` で `f^{-1}({y})` の `σ`-CP 開外開基 `𝒰^{(y)} = ⋃_{m ∈ ℕ} 𝒰^{(y)}_m` をとり、`𝒱^{(y)}_m := {f^#(U) : U ∈ 𝒰^{(y)}_m, U ⊆ f^{-1}(W_y)}` とおくと、`W_y ∖ {y}` 上の単射性より `f^{-1}(f(U)) = U` かつ `f^#(U) = f(U) ⊆ W_y` となり、`[C-R11-15]`(1) より `W_y` 内の CP 開族、したがって `[L-0026]`(a) より `𝒱_m := ⋃_{y ∈ Y_{≥ 2}} 𝒱^{(y)}_m` は `Y` の CP 開族である。また `Y₁ := Y ∖ Y_{≥ 2} ∈ τ_Y, Z₁ := f^{-1}(Y₁) ∈ τ_Z` 上の単射性より `ℬ^{(1)}_n := {f(B) : B ∈ ℬ_n, B ⊆ Z₁} ⊆ τ_Y` も CP 開族となり、可算合併 `⋃_m 𝒱_m ∪ ⋃_n ℬ^{(1)}_n` が `Y` の `σ`-CP 開基をなして `Proj.IsM1(Y)` である。
4. （(3a), (3b), (3c) の証明）：(3a) `Y_{≥ 2}` が有限集合なら `[L-0002]` の `T₁` 性より閉離散である。また `M₁` 空間 `Z` の任意の有限部分集合 `F = {z₁, ..., z_s}`（`F = ∅` は `{∅}`）は、単調和 `ℬ~_m := ⋃_{n ≤ m} ℬ_n` の有限和族 `ℬ~_m^{fin} := {⋃ ℱ : ℱ ⊆ ℬ~_m 空でない有限}` の CP 性（有限和への閉包分配より）から `𝒪_m := {U ∈ ℬ~_m^{fin} : F ⊆ U}` により `σ`-CP 開外開基を持つため (3) が適用できる。(3b) 各 `y ∈ Y_{≥ 2}` の繊維 `F_y := f^{-1}({y})` について：もし `F_y` 自体が疎閉で `[C-R11-19]`(1) の非 CP 点閉離条件と `σ`-CP 閉近傍基条件を満たすなら `[C-R11-19]`(1) より直ちに `F_y` が `σ`-CP 開外開基を持ち；もし境界 `M_y := Bd_Z(F_y)`（`[L-0053]`(b) より疎閉）がコンパクトまたは `[L-0139]`(1)(a) を満たしかつ `cl_Z(E_{¬CP} ∖ M_y) ∩ M_y = ∅`（全点 CP 開近傍基を持つなら `E_{¬CP} = ∅` より自動成立）なら `[L-0129]`(2)（`[L-0006]` と準基性より `Z` は `M₂`）または `[L-0139]`(1)(a) と `[C-R11-19]`(1) より `M_y` が `σ`-CP 開外開基を持ち `[L-0053]`(b) より `F_y` も `σ`-CP 開外開基を持ち；`[C-R11-19]`(2) を満たす場合も `F_y` が `1`-CP 開外開基を持つ。よって (3) より `Proj.IsM1(Y)` である。(3c) 離散閉族の任意部分族の和が閉集合ゆえ商写像 `q : Z → Y_quot` は閉連続全射、かつ `Y_{≥ 2} ⊆ {p_α : α ∈ A}` の任意の部分集合の原像が閉ゆえ `Y_{≥ 2}` は `Y_quot` で閉かつ離散であり、各 `M_α` が `σ`-CP 開外開基を持つため (3) より `Proj.IsM1(Y_quot)` である。
