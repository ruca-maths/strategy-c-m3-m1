# 再判定する補題 L-0157（証明全文）

# L-0157

- **仮ID**: C-R12-01
- **出典**: R12-P3/D-L1（ラウンド R12）
- **状態**: 非形式検証済み（形式状態: 未着手）
- **検証判定**: 合格（confidence: 0.97）
- **難易度見積もり**: L

## 主張
1. （コンパクト `M₃` 空間の第 `2` 可算性・距離化可能性・`M₁` 性）：任意のコンパクト `M₃` 空間 `(X, τ)`（`SPEC.md` §2.6 / `Proj.IsM3(X)`）は高々可算な開基（第 `2` 可算）を持ち、したがって距離化可能（`τ` を誘導する距離関数 `d : X × X → ℝ` が存在する）かつ `M₁` 空間（`Proj.IsM1(X)`）である。とくに `[L-0127]`(1) により、任意のコンパクト `M₂` 空間も第 `2` 可算・距離化可能かつ `M₁` 空間である。
2. （整合的構造還元鎖と最新反例制約）：ZFC（`SPEC.md` §10 の `Type 0` 固定）において、次の命題を考える：`(P)`：すべての `M₃` 空間は `M₁` 空間である（`SPEC.md` §1）；`(Q_out)`：すべての `M₁` 空間 `(Z, τ_Z)` とすべての非空閉集合 `M ⊆ Z` に対し、`M` は `Z` で `σ`-CP 開外開基を持つ（`[L-0140]`(2) より `Z / M` が `M₁` であることと同値）；`(Q_cnb)`：すべての `M₁` 空間 `(Z, τ_Z)` とすべての閉集合 `M ⊆ Z` に対し、`M` は `Z` で `σ`-CP 閉近傍基を持つ（`[L-0105]` より `Z ∖ M` 上に `[L-0105]`(B) の推移的開近傍割当列 `{W_n}_{n ∈ ℕ}` が存在することと同値）；`(R_{M₂})`：すべての `M₂` 空間は `M₁` 空間である（`[L-0109]` より `M₁` 閉部分空間遺伝性および孤立点補空間を持つ疎閉部分空間遺伝性と同値であり、`[L-0127]`(2) より全 `M₂` 空間の正則閉 `σ`-CP 準基保有と同値）。このとき次が成り立つ：
- (2)(a) `(P) ⇒ (Q_out) ⇒ (Q_cnb)` および `(P) ⇒ (R_{M₂})` が成り立つ（また `[L-0146]` より `(P) ⇔ (R_{M₂})` である）。
- (2)(b) もし `Proj.IsM3(X) ∧ ¬ Proj.IsM1(X)` を満たす位相空間 `(X, τ)` が存在するならば：(i) `(X, τ)` は非コンパクト（とくに非有限、`[L-0011]`）かつ非可算（`[L-0021]`）であり、`[L-0076]`(2) および `[L-0106]`(3) により、(1) ある点 `p ∈ X` が存在して `X ∖ {p}` 上の任意の推移的開近傍割当 `W : X ∖ {p} → τ` に対してある閉集合 `K ⊆ X ∖ {p}` で `p ∈ cl_X(⋃_{z ∈ K} W(z))` となる（とくに `p` は CP 開近傍基を持たず非第一可算であり、`[L-0054]` より `X` 全体も非第一可算である）か、または (2) `[L-0035]` の任意の `σ`-離散閉ネットワーク `𝒩` に対し、ある元 `N ∈ 𝒩` の非空疎閉境界 `M := Bd_X(N)` が `[L-0105]`(B) の推移的開近傍割当列 `{W_n}_{n ∈ ℕ}` を持たない（もし `(X, τ)` が第一可算であるなら `[L-0054]` と `[L-0130]`(3) より `X ∖ M` は非 `σ`-離散であり、さらに `[L-0054]`・`[L-0022]`(1)・`[L-0032]`(c)・`[L-0106]`(2)・`[L-0105]` より当該 `M` 自身も非 `σ`-離散である；なお `[L-0143]`(2) と `[L-0146]` により第一可算 `M₃` 空間は常に `M₁` 空間であるため、この第一可算分岐は実際には到達不能であり、さらに `[L-0143]`(1) と `[L-0146]` の対偶より `X` には CP 開近傍基を持たない点（したがって非第一可算点）が必ず存在する）；(ii) さらに `(X, τ)` は `[L-0146]` より自動的に `M₂` 空間かつ非コンパクトであり（全点 CP 開近傍基を持つなら `[L-0131]`(1) 対偶より任意の `σ`-離散閉ネットワーク `𝒩` にある非コンパクト境界 `Bd_X(N)` が存在するが、`[L-0143]`(1) より実際には全点 CP 開近傍基は持ち得ない）、`[L-0108]` により孤立点補空間を持つ `M₁` 空間 `(Z, τ_Z)` の非コンパクト疎閉部分空間 `F` として埋め込まれ、`[L-0122]`・`[L-0127]`(2)・`[L-0139]`(2) の `4` 条件すべてを破り、また `[L-0035]`・`[L-0053]`(b)・`[L-0033]`(2)（および `[L-0139]`(1)(b)）により任意の `σ`-離散閉ネットワーク `𝒩` にある元 `N ∈ 𝒩` の疎閉境界 `Bd_X(N)` は `σ`-CP 開外開基を持たない。

## 仮定
- (1) では `(X, τ)` はコンパクト `M₃` 空間（またはコンパクト `M₂` 空間）である。
- (2) では各位相空間は `SPEC.md` §10 の `Type 0` に固定されている。

## 依存補題
- `L-0002`
- `L-0005`
- `L-0006`
- `L-0011`
- `L-0013`
- `L-0021`
- `L-0022`
- `L-0032`
- `L-0033`
- `L-0035`
- `L-0053`
- `L-0054`
- `L-0076`
- `L-0105`
- `L-0106`
- `L-0108`
- `L-0109`
- `L-0122`
- `L-0127`
- `L-0130`
- `L-0131`
- `L-0139`
- `L-0140`
- `L-0143`
- `L-0146`

## 未検証の前提
- 選択公理（`Classical.choice` / 可算選択公理：手順 1 での代表点選択、手順 2 での `m(y)` 選択、および依存台帳補題経由）
- 実数の完備性（手順 3 での 2 進有理数集合の下限 `inf` の存在、手順 4 での級数の一様絶対収束と Archimedean 性）

## 注記
分割メモ: (1) のコンパクト M₃ 距離化（可算閉網・第 2 可算・2 進分離・距離構成）と (2) の構造還元鎖に分割できる。

## 証明
1. （(1) の構成：可算閉ネットワーク）：`(X, τ)` をコンパクト `M₃` 空間とする。`X = ∅` のときは開基 `ℬ₀ := ∅` が可算開基をなし、`[L-0011]` より `Proj.IsM1(X)` であり、空写像 `d : ∅ × ∅ → ℝ` が `τ` を誘導するため (1) は成り立つ。以下 `X ≠ ∅` とする。`[L-0035]` により `(X, τ)` は `σ`-離散閉ネットワーク `𝒩 = ⋃_{r ∈ ℕ} 𝒩_r` を持つ。各 `r ∈ ℕ` で `𝒩_r ∖ {∅}` が有限集合であることを背理法で示す：もし無限集合ならば選択公理により各 `D ∈ 𝒩_r ∖ {∅}` から点 `x_D ∈ D` を選び `E := {x_D : D ∈ 𝒩_r ∖ {∅}}` とおく。`𝒩_r` の離散性より任意の `z ∈ X` に対し開近傍 `O_z ∈ τ` が存在して `{D ∈ 𝒩_r : O_z ∩ D ≠ ∅}` の濃度は `≤ 1` となるため、異なる `D ≠ D'` で `x_D ≠ x_{D'}` となり `E` は無限集合である。また各 `z ∈ X ∖ E` に対し、もし `O_z ∩ E = ∅` なら `O_z` 自身が `E` と交わらない開近傍であり、もし `O_z ∩ E = {x_{D₀}}` なら `Proj.IsM3(X)` の `T₁` 性より `{x_{D₀}}` が閉集合ゆえ `O_z ∖ {x_{D₀}} ∈ τ` が `z` を含み `E` と交わらないため、`E` は閉集合である。さらに各 `z = x_D ∈ E` で `O_z ∩ E = {z}` ゆえ `{O_z : z ∈ E} ∪ {X ∖ E}` は `X` の開被覆であって有限部分被覆を持たず、`X` のコンパクト性に矛盾する。ゆえに各 `𝒩_r ∖ {∅}` は有限であり、`ℱ := ⋃_{r ∈ ℕ} (𝒩_r ∖ {∅})` は非空高々可算な閉ネットワークゆえ全射 `k ↦ F_k`（`k ∈ ℕ`）で `ℱ = {F_k : k ∈ ℕ}` と列挙できる。
2. （第 `2` 可算性と `M₁` 性）：`[L-0013]` より単調正規分離写像 `H` をとる。`ℐ := {(k, s, (m₁, …, m_s)) : k ∈ ℕ, s ∈ ℕ_{≥ 1}, m₁, …, m_s ∈ ℕ, ∀ i ∈ {1, …, s}, F_k ∩ F_{m_i} = ∅}` は高々可算であり、`ℬ₀ := {X} ∪ {⋂_{i=1}^s H(F_k, F_{m_i}) : (k, s, (m₁, …, m_s)) ∈ ℐ} ⊆ τ` は非空高々可算族である。任意の `x ∈ W ∈ τ` に対し `W = X` なら `x ∈ X ∈ ℬ₀`。`W ⊊ X` なら `x ∈ F_k ⊆ W` なる `k ∈ ℕ` をとり、各 `y ∈ X ∖ W` に対し `y ∈ F_{m(y)} ⊆ X ∖ F_k` なる `m(y) ∈ ℕ` を選べば `U_y := X ∖ cl_X(H(F_k, F_{m(y)})) ∈ τ` は `y` を含み `H(F_k, F_{m(y)})` と互いに素である。閉集合 `X ∖ W` のコンパクト性より有限部分被覆 `X ∖ W ⊆ ⋃_{i=1}^s U_{y_i}`（`s ≥ 1`、相異なる `y₁, …, y_s ∈ X ∖ W`）が得られ、`V := ⋂_{i=1}^s H(F_k, F_{m(y_i)}) ∈ ℬ₀` が `x ∈ F_k ⊆ V ⊆ W` を満たす。よって `ℬ₀ = {B_n : n ∈ ℕ}` は高々可算な開基であり、各単元族 `{B_n}` が CP 開族ゆえ `σ`-CP 開基となり、`[L-0002]` と合わせて `Proj.IsM1(X)` が成り立つ。
3. （正規分離関数の構成）：`[L-0013]` の `H` を用いて互いに素な閉対 `(A, B)` に対し連続関数 `f_{A, B} : X → [0, 1]` で `f_{A, B}(A) ⊆ {0}, f_{A, B}(B) ⊆ {1}` を構成する（`A = ∅` なら定数 `1` 関数、`B = ∅` なら定数 `0` 関数）。`A ≠ ∅` かつ `B ≠ ∅` のとき、`D := {k / 2^n : n ∈ ℕ, 0 ≤ k ≤ 2^n}` に開集合 `U_r ∈ τ` を `n` 上の帰納法で `U₁ := X ∖ B`、`U₀ := H(A, B)`、`U_{(2k+1)/2^{n+1}} := H(cl_X(U_{k/2^n}), X ∖ U_{(k+1)/2^n})` と定めれば、任意の `r < r'`（`r, r' ∈ D`）で `cl_X(U_r) ⊆ U_{r'}` となる。`f_{A, B}(x) := inf({1} ∪ {r ∈ D : x ∈ U_r}) ∈ [0, 1]` とおけば `f_{A, B}(A) ⊆ {0}, f_{A, B}(B) ⊆ {1}` であり、任意の `a ≤ 1` で `{f_{A, B} < a} = ⋃_{r ∈ D, r < a} U_r ∈ τ`（`a > 1` なら `{f_{A, B} < a} = X ∈ τ`）、任意の `b ∈ [0, 1)` で `{f_{A, B} ≤ b} = ⋂_{r ∈ D, r > b} cl_X(U_r)` が閉（実際 `f_{A, B}(x) ≤ b` なら全 `r ∈ D`（`r > b`）に対しある `s ∈ D`（`s < r`）で `x ∈ U_s ⊆ cl_X(U_r)` がとれ、逆も任意の `ε > 0` に対し `b < r' < r < min(1, b + ε)` なる `r', r ∈ D` をとれば `x ∈ cl_X(U_{r'}) ⊆ U_r` より `f_{A, B}(x) ≤ r < b + ε` ゆえ `f_{A, B}(x) ≤ b`）であり、`b < 0` で `{f_{A, B} ≤ b} = ∅`、`b ≥ 1` で `{f_{A, B} ≤ b} = X` となるため `f_{A, B}` は連続である。
4. （距離化可能性の直接証明）：手順 2 の開基 `ℬ₀ = {B_n : n ∈ ℕ}` に対し `P := {(n, m) ∈ ℕ² : cl_X(B_n) ⊆ B_m}` とおく。`X ∈ ℬ₀` より `P ≠ ∅` かつ高々可算ゆえ全射 `k ↦ (n_k, m_k)` で列挙し、`f_k := f_{cl_X(B_{n_k}), X ∖ B_{m_k}}` に対して `d(x, y) := ∑_{k=0}^∞ 2^{-(k+1)} |f_k(x) - f_k(y)|` とおく。各項は `X × X` 上連続かつ `0 ≤ 2^{-(k+1)}|f_k(x) - f_k(y)| ≤ 2^{-(k+1)}` ゆえ級数は一様絶対収束し、`d : X × X → ℝ` は `τ × τ`-連続である。したがって任意の `x₀ ∈ X` と `ε > 0` に対し開球 `B_d(x₀, ε) ∈ τ` となり `τ_d ⊆ τ` が成り立つ。非負性・対称性・三角不等式・`d(x, x) = 0` は明らかであり、`x ≠ y` なら `[L-0002]`（`T₃` 性）より `x ∈ B_{n_k} ⊆ cl_X(B_{n_k}) ⊆ B_{m_k} ⊆ X ∖ {y}` なる `k` で `d(x, y) ≥ 2^{-(k+1)} > 0` となるため `d` は距離である。同様に任意の `x₀ ∈ W ∈ τ` に対し `x₀ ∈ B_{n_k} ⊆ cl_X(B_{n_k}) ⊆ B_{m_k} ⊆ W` なる `k` で `B_d(x₀, 2^{-(k+1)}) ⊆ W` となり `τ ⊆ τ_d` を得る。よって `d` は `τ` を誘導する距離である。さらにコンパクト `M₂` 空間は `[L-0127]`(1) よりコンパクト `M₃` 空間ゆえ同じ結論を得る。
5. （(2)(a) の証明）：`(P) ⇒ (Q_out)`：`M₁` 空間 `Z`（`Type 0`）と非空閉集合 `M ⊆ Z` に対し、`[L-0006]` と `[L-0140]`(1) より `Z / M`（台集合 `(Z ∖ M) ∪ {p_M}` は `Type 0`）は `M₃` 空間ゆえ `(P)` より `M₁` 空間、よって `[L-0140]`(2) より `M` は `σ`-CP 開外開基を持つ。`(Q_out) ⇒ (Q_cnb)`：`M = ∅` なら `{∅}` が `1`-CP 閉近傍基（`W(z) := Z`）、`M ≠ ∅` なら `(Q_out)` と `[L-0006]`・`[L-0013]`・`[L-0106]`(2) より `σ`-CP 閉近傍基を持つ。`(P) ⇒ (R_{M₂})`：`[L-0127]`(1) より `M₂ ⇒ M₃` ゆえ `(P)` から `M₁` が従い、`[L-0109]`・`[L-0127]`(2) より同値条件がすべて従う（また `[L-0146]` より `M₃ ⇒ M₂` ゆえ `(P) ⇔ (R_{M₂})` である）。
6. （(2)(b) の証明）：`(X, τ)` が `Proj.IsM3(X) ∧ ¬ Proj.IsM1(X)` を満たすとする。まず (1) の対偶より `(X, τ)` は非コンパクトであり、`[L-0011]` より無限集合（とくに空空間は `M₁` ゆえ `X ≠ ∅`）、`[L-0021]` より非可算である。さらに `[L-0076]`(2) と `[L-0106]`(3) より (i) または (ii) が成り立つ。もし (ii) において `(X, τ)` が第一可算であるなら、`[L-0054]` と `[L-0130]`(3) の対偶より `X ∖ M` は非 `σ`-離散である。さらにもしその `M` が `σ`-離散であるなら、`[L-0005]` より `(M, τ_M)` は `M₃` 空間、`[L-0022]`(1) より `M` は閉離散の可算和、かつ `[L-0054]` より全点が CP 開近傍基を持つため `[L-0032]`(c) により `M` は CP 開外開基を持ち、`[L-0106]`(2) と `[L-0105]` より `M` は推移的開近傍割当列を持ってしまい矛盾する。よって第一可算なら `M` 自身も非 `σ`-離散である（なお `[L-0143]`(2) と `[L-0146]` により第一可算 `M₃` 空間は常に `M₁` 空間であるため、この第一可算分岐は実際には到達不能であり、さらに `[L-0143]`(1) と `[L-0146]` の対偶より `X` には CP 開近傍基を持たない点 `p ∈ X` が必ず存在する。ここで `[L-0002]` により `(X, τ)` は `T₂` 空間であるため、もし点 `p` が可算減少開近傍基 `{U_n}_{n ∈ ℕ}`（`U_{n+1} ⊆ U_n`）を持てば、任意の `y ≠ p` に対し開分離 `p ∈ V_y, y ∈ W_y, V_y ∩ W_y = ∅` より `U_N ⊆ V_y` なる `N ∈ ℕ` をとると `y ∉ cl_X(U_N)` となるため、任意の部分族 `𝒜 ⊆ {U_n : n ∈ ℕ}` で `y ∈ cl_X(⋃ 𝒜)` ならば `y = p ∈ U_{n₀} ⊆ cl_X(U_{n₀})` または `y ≠ p` より `U_N` 以下を除いた有限個 `n < N` の閉包和に帰着して `{U_n}` は `p` の CP 開近傍基となり矛盾する。よって `p` は非第一可算点である）。最後に `[L-0146]` より `(X, τ)` は自動的に `M₂` 空間であり、`[L-0108]` により構成される空間 `(Z, τ_Z)` は孤立点補空間を持つ `M₁` 空間かつ `F ≅ X`（非コンパクト疎閉）を含む。`(F, τ_F)` は非 `M₁` ゆえ `[L-0122]`・`[L-0127]`(2)・`[L-0139]`(2) の `4` 条件すべてが破れ、さらに `[L-0146]` より `X` は `M₂` 空間でもあるため、仮に全点が CP 開近傍基を持てば `[L-0131]`(1) 対偶より任意の `σ`-離散閉ネットワークに非コンパクト境界が生じる一方、`[L-0143]`(1) より実際には全点 CP 開近傍基を持ち得ない。また `[L-0035]` で得られる任意の `σ`-離散閉ネットワーク `𝒩` に対し、もし全 `N ∈ 𝒩` の `Bd_X(N)` が `σ`-CP 開外開基を持つならば `[L-0053]`(b) より各 `N ∈ 𝒩` が `σ`-CP 開外開基を持ち `[L-0033]`(2) より `Proj.IsM1(X)` となって矛盾するため、任意の `σ`-離散閉ネットワーク `𝒩` にある元 `N ∈ 𝒩` の疎閉境界 `Bd_X(N)` は `σ`-CP 開外開基を持たない（`[L-0139]`(1)(b) からも既存のネットワークについて同じ結論を得る）。



# 依存補題の主張（台帳）

## L-0002（非形式検証済み）
任意の位相空間 $(X, \tau)$ が $M_3$ 空間（すなわち $T_1$ 空間であり、かつ各開集合 $U \in \tau$ に開集合列 $\{S(U, n)\}_{n \in \mathbb{N}} \in \tau^{\mathbb{N}}$ を対応させる写像 $S$ で、(i) $U = \bigcup_{n \in \mathbb{N}} S(U, n) = \bigcup_{n \in \mathbb{N}} \overline{S(U, n)}$、(ii) $U \subseteq V \implies \forall n \in \mathbb{N},\ S(U, n) \subseteq S(V, n)$ を満たすものが存在する）であるならば、$(X, \tau)$ は $T_3$ 空間（すなわち $T_1$ 空間かつ正則空間）である。
仮定: $(X, \tau)$ は $M_3$ 空間である（SPEC.md §2.6 / Proj.IsM3）。

## L-0005（非形式検証済み）
任意の位相空間 $(X, \tau)$ が $M_3$ 空間であり、$Y \subseteq X$ が任意の部分集合であるとき、部分空間 $(Y, \tau_Y)$（ここで $\tau_Y := \{U \cap Y : U \in \tau\}$）も $M_3$ 空間である。
仮定: $(X, \tau)$ は $M_3$ 空間である（SPEC.md §2.6 / Proj.IsM3）。; $Y \subseteq X$ は部分空間位相 $\tau_Y = \{U \cap Y : U \in \tau\}$ を備える任意の部分集合である。

## L-0006（非形式検証済み）
任意の位相空間 $(X, \tau)$ が $M_1$ 空間（すなわち $T_3$ 空間（$T_1$ かつ正則）であり、かつ $\sigma$-閉包保存な開基 $\mathcal{B}$ を持つ空間）であるならば、$(X, \tau)$ は $M_3$ 空間である。
仮定: $(X, \tau)$ は $M_1$ 空間である（SPEC.md §2.4 / Proj.IsM1）。

## L-0011（非形式検証済み）
台集合 $X$ が有限（空集合 $X = \emptyset$ を含む）である任意の $T_1$ 空間（特に任意の有限 $M_3$ 空間）は $M_1$ 空間である。
仮定: $(X, \tau)$ は有限な台集合 $X$ 上の $T_1$ 空間である。

## L-0013（非形式検証済み）
任意の $M_3$ 空間 $(X, \tau)$ は完全正規（すべての開集合が $F_\sigma$ 集合、すなわち閉集合の可算和であり、かつ正規空間）であり、さらに単調正規である。すなわち、互いに素な閉集合の組 $(A, B)$ に開集合 $H(A, B) \in \tau$ を割り当てる写像が存在して、(i) $A \subseteq H(A, B) \subseteq \overline{H(A, B)} \subseteq X \setminus B$、(ii) 閉集合の組 $(A, B), (A', B')$ が $A \cap B = \emptyset$, $A' \cap B' = \emptyset$, $A \subseteq A'$, $B' \subseteq B$ を満たせば $H(A, B) \subseteq H(A', B')$ が成り立つ。
仮定: $(X, \tau)$ は $M_3$ 空間である（SPEC.md §2.6 / Proj.IsM3）。

## L-0021（非形式検証済み）
台集合 $X$ が可算（有限または可算無限、すなわち単射 $f : X \to \mathbb{N}$ が存在）である任意の $M_3$ 空間 $(X, \tau)$ は、各元が clopen（開かつ閉）集合である $\sigma$-閉包保存開基 $\mathcal{B} = \bigcup_{n \in \mathbb{N}} \mathcal{B}_n$ を持ち、したがって $M_1$ 空間である。
仮定: $(X, \tau)$ は台集合 $X$ が可算（単射 $f : X \to \mathbb{N}$ が存在）な $M_3$ 空間（SPEC.md §2.6 / Proj.IsM3）である。

## L-0022（非形式検証済み）
任意の $M_3$ 空間 $(X, \tau)$ について次が成り立つ：(1) $X$ が閉離散部分集合の可算和（$X = \bigcup_{k \in \mathbb{N}} F_k$、各 $F_k$ は閉集合かつ離散部分空間；同値に各 $\{\{y\} : y \in F_k\}$ が離散閉集合族）であることと、離散部分空間の可算和（$X = \bigcup_{k \in \mathbb{N}} D_k$、各 $D_k$ は離散部分空間、すなわち $\sigma$-離散）であることは同値である；(2) 孤立点全体の集合 $I := \{x \in X : \{x\} \in \tau\}$ は $\sigma$-閉離散集合である；(3) すべての点 $x \in X$ が閉包保存な開近傍基 $\mathcal{U}_x \subseteq \tau$ を持ち（特に $(X, \tau)$ が第一可算であり）、かつ $X$（あるいは非孤立点集合 $X \setminus I$）が $\sigma$-離散であるならば、$(X, \tau)$ は $M_1$ 空間である。
仮定: $(X, \tau)$ は $M_3$ 空間（SPEC.md §2.6 / Proj.IsM3）である。

## L-0032（非形式検証済み）
位相空間 $(X, \tau)$ の部分集合 $S \subseteq X$ に対し、$S$ の閉包保存な外開基（outer base）とは、閉包保存な開集合族 $\mathcal{O}_S \subseteq \tau$ であって、(i) $\forall O \in \mathcal{O}_S,\ S \subseteq O$、(ii) $\forall W \in \tau,\ S \subseteq W \implies \exists O \in \mathcal{O}_S,\ S \subseteq O \subseteq W$ を満たすものをいう。$(X, \tau)$ が $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）であるとき、次が成り立つ：(a) 閉集合 $F \subseteq X$ が可算和 $F = \bigcup_{n \in \mathbb{N}} F_n$ と表され、各 $F_n \subseteq X$ が閉包保存な外開基 $\mathcal{O}_{F_n}$ を持つならば、$F$ も閉包保存な外開基 $\mathcal{O}_F$ を持つ；(b) 添字付けられた局所有限閉集合族 $\{D_\alpha : \alpha \in A\}$（各 $D_\alpha$ は閉集合であり、任意の $z \in X$ に対し $\{\alpha \in A : P_z \cap D_\alpha \neq \emptyset\}$ が有限となる開近傍 $P_z \in \tau$ が存在する）の各 $D_\alpha$ が閉包保存な外開基 $\mathcal{O}_{D_\alpha}$ を持つならば、$D := \bigcup_{\alpha \in A} D_\alpha$ は閉集合であり、かつ閉包保存な外開基 $\mathcal{O}_D$ を持つ；(c) すべての点 $x \in X$ が閉包保存な開近傍基 $\mathcal{U}_x \subseteq \tau$（すなわち $\{x\}$ の閉包保存な外開基）を持つならば、$X$ 内の閉かつ離散な部分空間の可算和 $F = \bigcup_{n \in \mathbb{N}} D_n$ として表される任意の閉集合 $F \subseteq X$（とくに任意の可算閉集合）は閉包保存な外開基を持つ。
仮定: $(X, \tau)$ は `Proj.IsM3`（`SPEC.md` §2.6）を満たす位相空間である。

## L-0033（非形式検証済み）
位相空間 $(X, \tau)$ の部分集合 $S \subseteq X$ の閉包保存（CP）外開基とは、CP 開族 $\mathcal{O}_S \subseteq \tau$ であって $\forall O \in \mathcal{O}_S,\ S \subseteq O$ かつ $\forall W \in \tau,\ (S \subseteq W \implies \exists O \in \mathcal{O}_S,\ S \subseteq O \subseteq W)$ を満たすものをいい、$\sigma$-CP 外開基とは CP 開族列 $\{\mathcal{O}_{S, m}\}_{m \in \mathbb{N}}$ の和 $\mathcal{O}_S = \bigcup_{m \in \mathbb{N}} \mathcal{O}_{S, m}$ が同様の 2 条件を満たすものをいう。このとき次が成り立つ：(1) $T_3$ 空間（$T_1$ かつ正則）$(X, \tau)$ が可算な閉ネットワーク $\mathcal{F} = \{F_n : n \in \mathbb{N}\}$（各 $F_n \subseteq X$ は閉集合であり、任意の $x \in X$ と $U \in \tau$（$x \in U$）に対しある $n \in \mathbb{N}$ で $x \in F_n \subseteq U$）を持ち、かつすべての $n \in \mathbb{N}$ で $F_n$ が CP 外開基 $\mathcal{O}_{F_n}$ を持つならば、$(X, \tau)$ は $M_1$ 空間（`Proj.IsM1`）である；(2) $M_3$ 空間（`Proj.IsM3`）$(X, \tau)$ が $\sigma$-局所有限（とくに $\sigma$-離散）な閉ネットワーク $\mathcal{N} = \bigcup_{n \in \mathbb{N}} \mathcal{N}_n$（各 $\mathcal{N}_n$ は局所有限な閉集合族）を持ち、かつすべての $D \in \mathcal{N}$ が $\sigma$-CP 外開基 $\mathcal{O}_D = \bigcup_{m \in \mathbb{N}} \mathcal{O}_{D, m}$ を持つならば、$(X, \tau)$ は $M_1$ 空間（`Proj.IsM1`）である。
仮定: (1) $(X, \tau)$ は $T_3$ 空間であり、可算閉ネットワークの各元が CP 外開基を持つ。; (2) $(X, \tau)$ は `Proj.IsM3` を満たす空間であり、$\sigma$-局所有限閉ネットワークの各元が $\sigma$-CP 外開基を持つ。

## L-0035（非形式検証済み）
任意の $M_3$ 空間 $(X, \tau)$（`Proj.IsM3`）は $\sigma$-離散な閉ネットワーク $\mathcal{N} = \bigcup_{r \in \mathbb{N}} \mathcal{N}_r$ を持つ。すなわち、各 $r \in \mathbb{N}$ に対して $\mathcal{N}_r$ は離散な閉集合族（各 $D \in \mathcal{N}_r$ は閉集合であり、任意の $z \in X$ に対し $\{D \in \mathcal{N}_r : O_z \cap D \neq \emptyset\}$ の濃度が $\le 1$ となる開近傍 $O_z \in \tau$ が存在する）であり、かつ任意の $p \in X$ と任意の開集合 $U \in \tau$（$p \in U$）に対してある $r \in \mathbb{N}$ と $D \in \mathcal{N}_r$ が存在して $p \in D \subseteq U$ を満たす。
仮定: $(X, \tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）である。

## L-0053（非形式検証済み）
$(X, \tau)$ を位相空間とし、部分集合 $S \subseteq X$ の閉包保存（CP）外開基とは CP 開族 $\mathcal{O}_S \subseteq \tau$ で $\forall O \in \mathcal{O}_S,\ S \subseteq O$ かつ $\forall W \in \tau,\ (S \subseteq W \implies \exists O \in \mathcal{O}_S,\ S \subseteq O \subseteq W)$ を満たすもの、$\sigma$-CP 外開基とは同様の 2 条件を満たす $\sigma$-CP 開族 $\mathcal{O}_S = \bigcup_{n \in \mathbb{N}} \mathcal{O}_{S, n}$ をいう。このとき次が成り立つ：(a) $\mathcal{W} \subseteq \mathcal{P}(X)$ が閉集合からなる CP 族であり、すべての $W \in \mathcal{W}$ が正則閉集合（$\overline{\operatorname{int}(W)} = W$）ならば、開集合族 $\{\operatorname{int}(W) : W \in \mathcal{W}\}$ は CP 開族である；(b) $H \subseteq X$ を閉集合とし、$M := \operatorname{Bd}(H) = H \setminus \operatorname{int}(H)$ とおく。このとき $M$ は疎閉集合（閉集合かつ $\operatorname{int}(M) = \emptyset$）であり、もし $M$ が CP 外開基（または $\sigma$-CP 外開基）を持つならば、$H$ も CP 外開基（または $\sigma$-CP 外開基）を持つ。
仮定: $(X, \tau)$ は任意の位相空間である。

## L-0054（非形式検証済み）
任意の第一可算位相空間 $(X, \tau)$（とくに任意の第一可算 $M_3$ 空間）において、すべての点 $x \in X$ は閉包保存（CP）な開近傍基 $\mathcal{U}_x \subseteq \tau$ を持つ。
仮定: $(X, \tau)$ は第一可算な位相空間である。

## L-0076（非形式検証済み）
位相空間 $(X, \tau)$ において、点 $p$ の CP 開近傍基とは開集合の閉包保存族で各元が $p$ を含み任意の開近傍 $O \ni p$ の部分集合を含むもの、疎閉集合とは閉集合 $M$ で $\operatorname{int}(M) = \emptyset$ なるもの、閉集合 $M$ の $\sigma$-CP 閉近傍基とは $\sigma$-閉包保存な閉集合族 $\mathcal{B}$ で $\forall B \in \mathcal{B},\ M \subseteq \operatorname{int}(B)$ かつ $\forall O \in \tau,\ (M \subseteq O \implies \exists B \in \mathcal{B},\ B \subseteq O)$ を満たすものをいう。このとき次が成り立つ：\n1. $(X, \tau)$ が全点 CP 開近傍基を持つ $M_3$ 空間（`Proj.IsM3`）であり、かつ $X$ のすべての疎閉集合 $M$ が $\sigma$-CP 閉近傍基を持つならば、$(X, \tau)$ は $M_1$ 空間（`Proj.IsM1`）である。\n2. 対偶として、もし $(X, \tau)$ が $M_3$ 空間であって $M_1$ 空間でないならば、次の (i) または (ii) の少なくとも一方が成り立つ：\n   - (i) ある点 $p \in X$ が CP 開近傍基を持たない（特に `[L-0054]` より $(X, \tau)$ は第一可算でない）；\n   - (ii) `[L-0035]` の任意の $\sigma$-離散閉ネットワーク $\mathcal{N}$ に対し、ある元 $N \in \mathcal{N}$ の境界 $M := \operatorname{Bd}(N) = N \setminus \operatorname{int}(N)$（疎閉集合）が $\sigma$-CP 閉近傍基を持たない。
仮定: (1) では $(X, \tau)$ が全点 CP 開近傍基を持ち全疎閉集合が $\sigma$-CP 閉近傍基を持つ $M_3$ 空間であり、(2) では $(X, \tau)$ が $M_3$ 空間かつ非 $M_1$ 空間である。

## L-0105（形式検証済み）
$(X, \tau)$ を任意の位相空間、$M \subseteq X$ を任意の閉集合とし、$\mathbb{N} := \{0, 1, 2, \dots\}$ とおく。閉集合 $M$ の $\sigma$-CP 閉近傍基とは、各 $\mathcal{B}_n$（$n \in \mathbb{N}$）が閉集合からなる閉包保存（CP）族であるような族 $\mathcal{B} := \bigcup_{n \in \mathbb{N}} \mathcal{B}_n$ であって、(i) すべての $B \in \mathcal{B}$ に対し $M \subseteq \operatorname{int}(B)$、(ii) 任意の開集合 $O \in \tau$（$M \subseteq O$）に対しある $B \in \mathcal{B}$ が存在して $B \subseteq O$ を満たすものをいう。このとき次の 2 条件は同値である：
- (A) $M$ は $X$ において $\sigma$-CP 閉近傍基 $\mathcal{B} = \bigcup_{n \in \mathbb{N}} \mathcal{B}_n$ を持つ。
- (B) 各 $n \in \mathbb{N}$ と各点 $z \in X \setminus M$ に対し開近傍 $W_n(z) \in \tau$（$z \in W_n(z) \subseteq X \setminus M$）が割り当てられており、次の 2 条件を満たす：
  1. （$X \setminus M$ 上の推移性）すべての $n \in \mathbb{N}$ とすべての $z, z' \in X \setminus M$ に対し、$z' \in W_n(z) \implies W_n(z') \subseteq W_n(z)$。
  2. （閉集合分離条件）任意の閉集合 $K \subseteq X \setminus M$ に対し、ある $n \in \mathbb{N}$ が存在して
     $$M \cap \overline{\bigcup_{z \in K} W_n(z)} = \emptyset$$
     が成り立つ（ここで $K = \emptyset$ のときの空集合和は $\emptyset$ とする）。
さらに、$M$ が $1$-CP 閉近傍基（すなわち $\mathcal{B}_n = \emptyset$（$n \ge 1$）ととれる $\sigma$-CP 閉近傍基 $\mathcal{B} = \mathcal{B}_0$）を持つことと、単一の開近傍割当 $W : X \setminus M \to \tau$（$z \in W(z) \subseteq X \setminus M$）であって (B)-1（$n=0$ に固定）および (B)-2（任意の閉集合 $K \subseteq X \setminus M$ に対し $M \cap \overline{\bigcup_{z \in K} W(z)} = \emptyset$）を満たすものが存在することは同値である。
仮定: $(X, \tau)$ は任意の位相空間であり、$M \subseteq X$ は閉集合である。

## L-0106（非形式検証済み）
1. $(X, \tau)$ を任意の $T_3$ 空間（`SPEC.md` §2.1：$T_1$ かつ正則）、$p \in X$ を任意の点とする。もし点 $p$ が閉包保存（CP）な開近傍基 $\mathcal{U}(p) \subseteq \tau$（開集合からなる CP 族で $\forall U \in \mathcal{U}(p),\ p \in U$ かつ $\forall O \in \tau,\ (p \in O \implies \exists U \in \mathcal{U}(p),\ U \subseteq O)$）を持つならば、$\mathcal{B}_p := \{\overline{U} : U \in \mathcal{U}(p)\}$ は $p$ の（各元が正則閉集合 $\overline{U} = \overline{\operatorname{int}(\overline{U})}$ である）$1$-CP 閉近傍基をなす。したがって特に、$X \setminus \{p\}$ 上の推移的開近傍割当 $W : X \setminus \{p\} \to \tau$（$z \in W(z) \subseteq X \setminus \{p\}$ かつ $z' \in W(z) \implies W(z') \subseteq W(z)$）が存在し、任意の閉集合 $K \subseteq X \setminus \{p\}$ に対して $p \notin \overline{\bigcup_{z \in K} W(z)}$ が成り立つ。対偶として、もし $X \setminus \{p\}$ 上の任意の推移的開近傍割当 $W : X \setminus \{p\} \to \tau$ に対してある閉集合 $K \subseteq X \setminus \{p\}$ が存在し $p \in \overline{\bigcup_{z \in K} W(z)}$ となるならば、$p$ は CP 開近傍基を持たない。
2. $(X, \tau)$ を任意の正規 $T_1$ 空間（特に `[L-0013]` より任意の $M_3$ 空間）、$M \subseteq X$ を任意の閉集合とする。もし $M$ が $\sigma$-CP 開外開基 $\mathcal{O} = \bigcup_{n \in \mathbb{N}} \mathcal{O}_n \subseteq \tau$（各 $\mathcal{O}_n$ は開集合の CP 族であり、$\forall O \in \mathcal{O},\ M \subseteq O$ かつ $\forall W \in \tau,\ (M \subseteq W \implies \exists O \in \mathcal{O},\ O \subseteq W)$）を持つならば、$M$ は $\sigma$-CP 閉近傍基を持つ。さらに、すべての点が CP 開近傍基を持つ $M_3$ 空間 $(X, \tau)$ においては、各閉集合 $M \subseteq X$ に対して次の 3 条件は同値である：(a) $M$ が $\sigma$-CP 開外開基を持つ；(b) $M$ が $\sigma$-CP 閉近傍基を持つ；(c) `[L-0105]`(B) の推移的開近傍割当列 $\{W_n\}_{n \in \mathbb{N}}$ が存在する。
3. **（`[L-0076]`(2) 一般障害判定定理）**：$(X, \tau)$ が $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）であって $M_1$ 空間（`SPEC.md` §2.4 / `Proj.IsM1`）でないならば、次の (i) または (ii) の少なくとも一方が成り立つ：
   - (i) ある点 $p \in X$ が存在し、$X \setminus \{p\}$ 上の任意の推移的開近傍割当 $W : X \setminus \{p\} \to \tau$（$z \in W(z) \subseteq X \setminus \{p\}$）に対してある閉集合 $K \subseteq X \setminus \{p\}$ が存在して $p \in \overline{\bigcup_{z \in K} W(z)}$ が成り立つ（特に点 $p$ は CP 開近傍基を持たず、点 $p$ において第一可算でない；したがって `[L-0054]` からも従う通り $(X, \tau)$ 全体も第一可算でない）；
   - (ii) `[L-0035]` の任意の $\sigma$-離散閉ネットワーク $\mathcal{N}$ に対し、ある元 $N \in \mathcal{N}$ の境界 $M := \operatorname{Bd}(N) = N \setminus \operatorname{int}(N)$（疎閉集合；$\operatorname{Bd}(N) = \emptyset$ となる元は `[L-0105]` より $1$-CP 閉近傍基を持つため $M \neq \emptyset$）が存在し、$X \setminus M$ 上の任意の推移的開近傍割当列 $\{W_n\}_{n \in \mathbb{N}}$（$z \in W_n(z) \subseteq X \setminus M$）に対してある閉集合 $K \subseteq X \setminus M$ が存在してすべての $n \in \mathbb{N}$ で $M \cap \overline{\bigcup_{z \in K} W_n(z)} \neq \emptyset$ が成り立つ。
仮定: (1) では $(X, \tau)$ が $T_3$ 空間、$p \in X$；(2) では正規 $T_1$ 空間（後半では全点 CP 開近傍基を持つ $M_3$ 空間）、$M \subseteq X$ 閉集合；(3) では $(X, \tau)$ が $M_3$ 空間かつ非 $M_1$ 空間である。

## L-0108（非形式検証済み）
$(X, \tau)$ を任意の $M_2$ 空間（`SPEC.md` §2.5）とし、$\mathbb{N} := \{0, 1, 2, \dots\}$、$\infty \notin \mathbb{N}$ とする。台集合 $Z := (X \times \{\infty\}) \cup (X \times \mathbb{N})$（互いに素な直和；$X = \emptyset$ なら $Z = \emptyset$）上に、各 $x \in X$、$U \in \tau$（$x \in U$）、$m \in \mathbb{N}$ に対して
$$W(U, m) := (U \times \{\infty\}) \cup \bigcup_{k \ge m} (U \times \{k\})$$
とおき、各点 $p \in Z$ の基本近傍族を
$$\mathcal{N}(p) := \begin{cases} \{\{(y, k)\}\} & (p = (y, k) \in X \times \mathbb{N}), \\ \{W(U, m) : x \in U \in \tau,\ m \in \mathbb{N}\} & (p = (x, \infty) \in X \times \{\infty\}) \end{cases}$$
として $\tau_Z := \{O \subseteq Z : \forall p \in O,\ \exists B \in \mathcal{N}(p),\ B \subseteq O\}$ と定める。このとき次が成り立つ：
1. $\tau_Z$ は $Z$ 上の有効な $T_3$ 位相を定め、写像 $\iota : X \to Z,\ \iota(x) := (x, \infty)$ は像 $F := X \times \{\infty\}$ への位相同型写像である。さらに $F$ は $Z$ の疎閉部分集合（$Z$ で閉集合かつ $\operatorname{int}_Z(F) = \emptyset$）であり、補空間 $Z \setminus F = X \times \mathbb{N}$ のすべての点は $Z$ の孤立点（$\{(y, k)\} \in \tau_Z$）である。
2. $(Z, \tau_Z)$ は $M_1$ 空間（`SPEC.md` §2.4 / `Proj.IsM1(Z)`；とくに `[L-0006]` より `Proj.IsM3(Z)`）である。
仮定: $(X, \tau)$ は任意の $M_2$ 空間である。

## L-0109（非形式検証済み）
ZFC において、次の 3 命題は互いに同値である：
- (i) すべての $M_2$ 空間は $M_1$ 空間（`Proj.IsM1`）である；
- (ii) すべての $M_1$ 空間 $(Z, \tau_Z)$ とすべての閉部分空間 $F \subseteq Z$ に対し、$(F, \tau_F)$ は $M_1$ 空間である；
- (iii) すべての $M_1$ 空間 $(Z, \tau_Z)$ と、$Z \setminus F$ のすべての点が $Z$ の孤立点となるすべての疎閉部分空間 $F \subseteq Z$ に対し、$(F, \tau_F)$ は $M_1$ 空間である。
仮定: 各位相空間は `Type 0`（または任意の固定された宇宙）に属し、$M_1, M_2$ は `SPEC.md` §2.4, §2.5 に従う。

## L-0122（非形式検証済み）
$(X, \tau)$ を任意の $M_2$ 空間とし、`[L-0107]`(1) による閉集合からなる $\sigma$-CP 準基を $\mathcal{Q} = \bigcup_{n \in \mathbb{N}} \mathcal{Q}_n$ とする。`[L-0108]` の構成による空間 $Z := (X \times \{\infty\}) \cup (X \times \mathbb{N})$（位相 $\tau_Z$；基本近傍 $W(U, m) := (U \times \{\infty\}) \cup \bigcup_{k \ge m} (U \times \{k\})$ と孤立点 $\{(y, k)\}$）および疎閉部分空間 $F := X \times \{\infty\}$ において、$\mathcal{B}_{\mathrm{iso}, k} := \{\{(y, k)\} : y \in X\}$、$\mathcal{B}_{n, m} := \{\widetilde{Q}_m := (\operatorname{int}_X(Q) \times \{\infty\}) \cup \bigcup_{k \ge m} (Q \times \{k\}) : Q \in \mathcal{Q}_n\}$、および $\mathcal{B} := \bigcup_{k \in \mathbb{N}} \mathcal{B}_{\mathrm{iso}, k} \cup \bigcup_{n, m \in \mathbb{N}} \mathcal{B}_{n, m}$ とおく（$\mathcal{B}$ は $Z$ の $\sigma$-CP 開基をなす）。このとき各 $Q \in \mathcal{Q}_n$ と $m \in \mathbb{N}$ に対して $\overline{\widetilde{Q}_m}^Z \cap F = Q \times \{\infty\}$、$\overline{\widetilde{Q}_m \cap F}^F = \overline{\operatorname{int}_X(Q)}^X \times \{\infty\}$ が成り立つため、`[L-0027]` の境界保存条件 $\overline{B}^Z \cap F \subseteq \overline{B \cap F}^F$ がすべての $B \in \mathcal{B}$ で成り立つことと $\mathcal{Q}$ が正則閉集合からなること（$\forall Q \in \mathcal{Q},\ Q = \overline{\operatorname{int}_X(Q)}^X$）は同値であり、特に `[L-0053]`(a)（および `[L-0027]`）により、$(X, \tau)$ が正則閉集合からなる $\sigma$-CP 準基を持てば $(X, \tau)$ 自身が $M_1$ 空間である。
仮定: $(X, \tau)$ は $M_2$ 空間であり、$\mathcal{Q} = \bigcup_{n \in \mathbb{N}} \mathcal{Q}_n$ は閉集合からなる $\sigma$-CP 準基である。

## L-0127（非形式検証済み）
(1) 任意の $M_2$ 空間 $(X, \tau)$（`SPEC.md` §2.5：$T_3$ 空間かつ $\sigma$-閉包保存準基を持つ位相空間）は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3(X)`）である。(2) 任意の $T_3$ 空間 $(X, \tau)$（`SPEC.md` §2.1：$T_1$ かつ正則）について、次の 2 条件は同値である：(a) $(X, \tau)$ は $M_1$ 空間（`SPEC.md` §2.4 / `Proj.IsM1(X)`）である；(b) $(X, \tau)$ は、すべての元 $W \in \mathcal{W}$ が正則閉集合（すなわち $W = \overline{\operatorname{int}(W)}$）であるような $\sigma$-閉包保存（$\sigma$-CP）準基 $\mathcal{W} = \bigcup_{n \in \mathbb{N}} \mathcal{W}_n$ を持つ。(3) したがって ZFC において、正則閉集合からなる $\sigma$-CP 準基を持たない $M_2$ 空間が存在することと、$\exists (X, \tau),\ \mathrm{Proj.IsM2}(X) \land \neg\,\mathrm{Proj.IsM1}(X)$ が成り立つことは同値であり（そのような空間は (1) より特に $\mathrm{Proj.IsM3}(X) \land \neg\,\mathrm{Proj.IsM1}(X)$ を満たす）。
仮定: (1) では $(X, \tau)$ は任意の $M_2$ 空間、(2) では任意の $T_3$ 空間である。

## L-0130（非形式検証済み）
$(X, \tau)$ を位相空間とし、$M \subseteq X$ を閉集合とする。(1) **（第一可算 $M_3$ 空間における単一の一様閉分離開近傍割当）**：$(X, \tau)$ が第一可算 $M_3$ 空間（各点 $x \in X$ が可算開近傍基を持つ `Proj.IsM3` 空間）であるならば、写像 $V : X \setminus M \to \tau$（すべての $z \in X \setminus M$ に対し $z \in V(z) \subseteq X \setminus M$）が存在して、任意の閉集合 $K \subseteq X \setminus M$ に対して $M \cap \overline{\bigcup_{z \in K} V(z)} = \emptyset$ が成り立つ。(2) **（$\sigma$-離散開補空間上での任意開近傍割当の推移的精密化）**：より一般に $(X, \tau)$ が任意の $M_3$ 空間（`Proj.IsM3`）であり、補空間 $Y := X \setminus M$ が $\sigma$-離散（すなわち $Y = \bigcup_{k \in \mathbb{N}} D_k$ で各 $D_k$ が部分空間位相 $\tau_Y$ において離散部分空間）であるとする。このとき任意の写像 $V : Y \to \tau$（すべての $z \in Y$ に対し $z \in V(z) \subseteq Y$）に対し、写像 $W : Y \to \tau$（すべての $z \in Y$ に対し $z \in W(z) \subseteq V(z)$）であって推移性 $\forall z, z' \in Y,\ (z' \in W(z) \implies W(z') \subseteq W(z))$ を満たすものが存在する。(3) **（第一可算 $M_3$＋$\sigma$-離散補空間での $1$-CP 閉近傍基・CP 開外開基）**：$(X, \tau)$ が第一可算 $M_3$ 空間であり、閉集合 $M \subseteq X$ の補空間 $X \setminus M$ が $\sigma$-離散であるならば、$M$ は `[L-0105]`(B) の単一の推移的開近傍割当 $W : X \setminus M \to \tau$ を持ち、したがって $M$ は $X$ で $1$-CP 閉近傍基および CP 開外開基を持つ。(4) **（一般 $M_3$ 空間でのコンパクト＋$\sigma$-離散補空間への適用）**：$(X, \tau)$ が任意の $M_3$ 空間（`Proj.IsM3`）であり、$M \subseteq X$ がコンパクト集合であって $X \setminus M$ が $\sigma$-離散であるならば、$M$ は `[L-0105]`(B) の推移的開近傍割当列 $\{W_N\}_{N \in \mathbb{N}}$ を持ち、したがって $M$ は $X$ で $\sigma$-CP 閉近傍基を持つ（さらに $(X, \tau)$ が全点 CP 開近傍基を持てば $\sigma$-CP 開外開基も持つ）。
仮定: (1), (3) では $(X, \tau)$ は第一可算 $M_3$ 空間、$M \subseteq X$ は閉集合（(3) ではさらに $X \setminus M$ が $\sigma$-離散）；(2), (4) では $(X, \tau)$ は任意の $M_3$ 空間、$X \setminus M$ は $\sigma$-離散（(4) ではさらに $M$ はコンパクト）である。

## L-0131（非形式検証済み）
$(X, \tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）とする。(1) $(X, \tau)$ が第一可算 $M_2$ 空間（より一般に、すべての点が CP 開近傍基を持つ $M_2 \land M_3$ 空間）であり、$(X, \tau)$ のある $\sigma$-離散閉ネットワーク $\mathcal{N} = \bigcup_{r \in \mathbb{N}} \mathcal{N}_r$ のすべての元 $N \in \mathcal{N}$ についてその境界 $\operatorname{Bd}(N) := N \setminus \operatorname{int}(N)$ がコンパクトであるならば、$(X, \tau)$ は $M_1$ 空間（`Proj.IsM1`）である。(2) $(X, \tau)$ が第一可算 $M_3$ 空間であり、$(X, \tau)$ のある $\sigma$-離散閉ネットワーク $\mathcal{N} = \bigcup_{r \in \mathbb{N}} \mathcal{N}_r$ のすべての元 $N \in \mathcal{N}$ について、$\operatorname{Bd}(N)$ が $\sigma$-離散部分空間であるか、または $X \setminus \operatorname{Bd}(N)$ が $\sigma$-離散部分空間であるならば、$(X, \tau)$ は $M_1$ 空間（`Proj.IsM1`）である。(3) より一般に、$(X, \tau)$ が全点 CP 開近傍基を持つ $M_3$ 空間であり、ある $\sigma$-離散閉ネットワーク $\mathcal{N} = \bigcup_{r \in \mathbb{N}} \mathcal{N}_r$ のすべての元 $N \in \mathcal{N}$ について、$\operatorname{Bd}(N)$ が $\sigma$-離散部分空間であるか、または $\operatorname{Bd}(N)$ がコンパクトかつ $X \setminus \operatorname{Bd}(N)$ が $\sigma$-離散部分空間であるならば、$(X, \tau)$ は $M_1$ 空間（`Proj.IsM1`）である。
仮定: $(X, \tau)$ は $M_3$ 空間であり、(1)–(3) の各場合に応じた条件および $\sigma$-離散閉ネットワーク $\mathcal{N}$ の境界条件を満たす。

## L-0139（非形式検証済み）
1. （`M₂` 空間における非コンパクト閉集合の余コンパクト一様分離と正則閉 `σ`-CP 準基十分条件）：`(X, τ)` を `M₂` 空間（`SPEC.md` §2.5）とし、`[L-0129]`(1) による減少推移的開近傍割当列を `{V_n}_{n ∈ ℕ}` とする。
   - (a) 閉集合 `M ⊆ X`（非コンパクトを許す）が余コンパクト一様分離条件「`∀ K ⊆ X ∖ M`（閉）, `∃ C ⊆ M`（コンパクト）, `∃ n₀ ∈ ℕ`, `(M ∖ C) ∩ cl_X(⋃_{z ∈ K} (V_{n₀}(z) ∖ M)) = ∅`」を満たすならば、`W_n(z) := V_n(z) ∩ (X ∖ M)`（`z ∈ X ∖ M`）は `[L-0105]`(B) の推移的開近傍割当列をなし、したがって `M` は `X` で `σ`-CP 閉近傍基を持つ。
   - (b) 非コンパクト疎閉境界を持ち得る任意の `M₂` 空間 `(X, τ)` について、次の 2 条件は同値である：(i) `(X, τ)` は `M₁` 空間（`Proj.IsM1`；同値に `[L-0127]`(2) より正則閉集合からなる `σ`-CP 準基を持つ）である；(ii) ある閉集合からなる `σ`-CP 準基 `𝒬 = ⋃_{n ∈ ℕ} 𝒬_n` と各 `n ∈ ℕ` に対する CP 開集合族 `𝒪_n ⊆ τ` が存在して、`∀ n ∈ ℕ, ∀ Q ∈ 𝒬_n, ∀ O ∈ τ, (Q ⊆ O ⇒ ∃ U ∈ 𝒪_n, int(Q) ⊆ U ⊆ O)` が成り立つ。さらに、`[L-0127]`(1) と `[L-0035]` により存在するある `σ`-離散閉ネットワーク `𝒩 = ⋃_{r ∈ ℕ} 𝒩_r` のすべての元 `N ∈ 𝒩` の疎閉境界 `Bd(N)` が `σ`-CP 開外開基を持つならば、(i), (ii) が成り立つ。
2. （孤立点補空間 `M₂`／`M₁` 空間の疎閉部分空間上での境界保存 `σ`-CP 開基の 4 条件同値還元）：`(Z, τ_Z)` を `M₂` 空間とし、`F ⊆ Z` を閉部分集合であって補空間 `Z ∖ F` のすべての点が `Z` の孤立点であるものとする（`F` は非コンパクト・疎閉を許す）。このとき ZFC において次の 4 条件は互いに同値である：
   - (i) `(F, τ_F)` は `M₁` 空間である；
   - (ii) `(Z, τ_Z)` は `M₁` 空間であり、かつすべての元 `C ∈ 𝒞` について `[L-0027]` の境界保存条件 `cl_Z(C) ∩ F ⊆ cl_F(C ∩ F)` を満たす `σ`-CP 開基 `𝒞` を持つ；
   - (iii) `(F, τ_F)` は正則閉集合（`W = cl_F(int_F(W))`）からなる `σ`-CP 準基を持つ；
   - (iv) `(Z, τ_Z)` において開集合族列 `{𝒪_n}_{n ∈ ℕ}`（各 `𝒪_n ⊆ τ_Z`）が存在して、(a) 各 `𝒪_n` は `Z` で CP であり、(b) すべての `O ∈ ⋃_{n ∈ ℕ} 𝒪_n` で境界保存条件 `cl_Z(O) ∩ F ⊆ cl_F(O ∩ F)` を満たし、(c) 任意の `x ∈ F` と `U ∈ τ_Z`（`x ∈ U`）に対しある `n ∈ ℕ` と `O ∈ 𝒪_n` が存在して `x ∈ O ⊆ U` を満たす。
仮定: (1) では `(X, τ)` は `M₂` 空間、(2) では `(Z, τ_Z)` は `M₂` 空間かつ `F ⊆ Z` は `Z ∖ F` の全点が `Z` で孤立点となる閉集合である。

## L-0140（非形式検証済み）
`(Z, τ_Z)` を位相空間、`M ⊆ Z` を空でない閉集合（非コンパクトを許す）、`p_M ∉ Z ∖ M` を新しい点とし、台集合 `Y := (Z ∖ M) ∪ {p_M}` 上に全射 `q : Z → Y` を `q(z) := z`（`z ∈ Z ∖ M`）、`q(z) := p_M`（`z ∈ M`）で定め、商位相 `τ_Y := {W ⊆ Y : q^{-1}(W) ∈ τ_Z}` を入れる。このとき次が成り立つ：
1. （商写像の閉性と `M₃` 性の保存）：`q` は閉連続全射であり、任意の部分集合 `A ⊆ Z` に対し `cl_Y(q(A)) = q(cl_Z(A))` が成り立つ。さらに `(Z, τ_Z)` が `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）であるならば、商空間 `(Y, τ_Y)` も `M₃` 空間（`Proj.IsM3`）である。
2. （`M₁` 空間における外開基の商特徴付け）：`(Z, τ_Z)` が `M₁` 空間（`SPEC.md` §2.4 / `Proj.IsM1`）であるならば、次の 3 条件は同値である：(a) `M` は `(Z, τ_Z)` において `σ`-CP 開外開基を持つ；(b) 点 `p_M` は `(Y, τ_Y)` において `σ`-CP 開近傍基を持つ；(c) `(Y, τ_Y)` は `M₁` 空間（`Proj.IsM1`）である。さらに `(Z, τ_Z)` が全点 CP 開近傍基を持つ `M₁` 空間（とくに第一可算 `M₁` 空間）であるならば、`[L-0054]`、`[L-0106]`(2)、および `[L-0105]` により (a)–(c) は次の (d), (e) とも同値である：(d) `M` は `(Z, τ_Z)` において `σ`-CP 閉近傍基を持つ；(e) `Z ∖ M` 上に `[L-0105]`(B) の推移的開近傍割当列 `{W_n}_{n ∈ ℕ}` が存在する。
仮定: `(Z, τ_Z)` は位相空間であり、`M ⊆ Z` は空でない閉集合である（(1) 後半では `Proj.IsM3(Z)`、(2) では `Proj.IsM1(Z)` および後半では全点 CP 開近傍基を仮定する）。

## L-0143（非形式検証済み）
1. （全点 CP 開近傍基を持つ `M₂` 空間の `M₁` 性）：`(X, τ)` を、すべての点 `p ∈ X` が閉包保存（CP）な開近傍基 `𝒰(p) ⊆ τ`（開集合の CP 族であり、`∀ U ∈ 𝒰(p), p ∈ U` かつ `∀ O ∈ τ, (p ∈ O ⇒ ∃ U ∈ 𝒰(p), U ⊆ O)` を満たす族；とくに `[L-0054]` より任意の第一可算空間で成立）を持つ `M₂` 空間（`SPEC.md` §2.5）とする。このとき `(X, τ)` は `M₁` 空間（`SPEC.md` §2.4 / `Proj.IsM1`）であり、かつ正則閉集合（`W = cl_X(int_X(W))`）からなる `σ`-CP 準基を持つ。
2. （第一可算 `M₁`／`M₂` 空間の遺伝的 `M₁` 性と第一可算 `M₃` での `M₁ ⇔ M₂`）：`(X, τ)` が第一可算 `M₂` 空間（とくに第一可算 `M₁` 空間）であるならば、任意の部分集合 `Y ⊆ X`（部分空間位相 `τ_Y := {U ∩ Y : U ∈ τ}` を備える）も第一可算 `M₂` 空間かつ `M₁` 空間である。とくに、第一可算 `M₃` 空間 `(X, τ)` が `M₁` 空間であることと `M₂` 空間であることは同値であり、さらに孤立点補空間（`Z ∖ F` の全点が `Z` で孤立）を持つ任意の第一可算 `M₂` 空間 `(Z, τ_Z)` と任意の閉部分集合 `F ⊆ Z` に対し、`(F, τ_F)` は `M₁` 空間であり `(Z, τ_Z)` は `[L-0027]` の境界保存条件 `cl_Z(C) ∩ F ⊆ cl_F(C ∩ F)`（すべての `C ∈ 𝒞` について）を満たす `σ`-CP 開基 `𝒞` を持つ。
3. （可算閉特異点集合への拡張）：`(X, τ)` を `M₂` 空間、`E ⊆ X` を高々可算な閉集合とする。もし `X ∖ E` のすべての点 `x ∈ X ∖ E` が `X` において CP 開近傍基を持ち（とくに `X ∖ E` の全点で第一可算であり）、かつ各 `p ∈ E` が `X` において `σ`-CP 開近傍基を持つならば、`(X, τ)` は `M₁` 空間である。（より一般に、`M₃` 空間 `(X, τ)` の閉集合 `E ⊆ X` に対し、開部分空間 `(X ∖ E, τ_{X ∖ E})` が `M₁` 空間であるならば、`X` における `σ`-CP 開族 `𝒪_ext ⊆ τ` が存在して、任意の `x ∈ X ∖ E` と任意の `W ∈ τ`（`x ∈ W`）に対し `x ∈ B ⊆ W` を満たす `B ∈ 𝒪_ext` が存在する。）
仮定: (1) では `(X, τ)` は全点が CP 開近傍基を持つ `M₂` 空間である。; (2) では `(X, τ)` は第一可算 `M₂` 空間（または第一可算 `M₁`／`M₃` 空間）であり、`Y ⊆ X` は任意の部分集合（後半では孤立点補空間を持つ第一可算 `M₂` 空間 `Z` と閉集合 `F ⊆ Z`）である。; (3) では `(X, τ)` は `M₂` 空間かつ `E ⊆ X` は高々可算閉集合で `X ∖ E` の全点が CP 開近傍基・`E` の各点が `σ`-CP 開近傍基を持つ（一般形では `M₃` 空間、閉集合 `E ⊆ X`、`X ∖ E` が `M₁`）。

## L-0146（非形式検証済み）
任意の `M₃` 空間 `(X, τ)`（`SPEC.md` §2.6 / `Proj.IsM3`）は `M₂` 空間（`SPEC.md` §2.5：`T₃` 空間（`T₁` かつ正則）であり、`σ`-閉包保存（`σ`-CP）準基を持つ位相空間）である。したがって `(X, τ)` は、`[L-0129]`(1) の条件 (i)(ii) を満たす減少推移的開近傍割当列 `{V_n}_{n ∈ ℕ}`、および `[L-0107]`(1) による閉集合からなる `σ`-CP 準基 `𝒬 = ⋃_{n ∈ ℕ} 𝒬_n` を持つ。
仮定: `(X, τ)` は任意の `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）である。
