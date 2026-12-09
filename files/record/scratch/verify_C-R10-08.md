# Lemma Verification Input (mode: lemma)

- provisional_id: C-R10-08
- mode: lemma

## Statement
1. （全点 CP 開近傍基を持つ `M₃` 空間の `M₁` 性および非 `M₁` 空間の点障害強制）：`(X, τ)` が `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）であり、すべての点 `p ∈ X` が閉包保存（CP）な開近傍基 `𝒰(p) ⊆ τ` を持つならば、`(X, τ)` は `M₁` 空間（`SPEC.md` §2.4 / `Proj.IsM1`）であり、かつ正則閉集合（`W = cl_X(int_X(W))`）からなる `σ`-CP 準基を持つ。対偶として、もし `M₃` 空間 `(X, τ)` が `M₁` 空間でないならば、`(X, τ)` は `M₂` 空間であって、しかも CP 開近傍基を持たない点 `p ∈ X`（したがって `[L-0106]`(1) より `X ∖ {p}` 上の任意の推移的開近傍割当 `W : X ∖ {p} → τ` に対して `p ∈ cl_X(⋃_{z ∈ K} W(z))` となる閉集合 `K ⊆ X ∖ {p}` が存在する点）を少なくとも 1 つ含む。
2. （第一可算 `M₃ ⇒ M₁` 定理）：すべての第一可算 `M₃` 空間 `(X, τ)` は `M₁` 空間（`Proj.IsM1`）である（さらに正則閉集合からなる `σ`-CP 準基を持ち、任意の部分集合 `Y ⊆ X` に部分空間位相 `τ_Y := {U ∩ Y : U ∈ τ}` を入れた空間 `(Y, τ_Y)` も第一可算 `M₁` 空間である）。
3. （高々可算閉特異点を持つ `M₃` 空間の `M₁` 性）：`(X, τ)` を `M₃` 空間、`E ⊆ X` を高々可算な閉集合とする。もし `X ∖ E` のすべての点 `x ∈ X ∖ E` が `X` において CP 開近傍基を持ち（とくに `X ∖ E` の全点で第一可算であり）、かつ各 `p ∈ E` が `X` において `σ`-CP 開近傍基を持つならば、`(X, τ)` は `M₁` 空間（`Proj.IsM1`）である。

## Hypotheses
- `(X, τ)` は `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）であり、(1) では全点が CP 開近傍基を持ち（対偶では非 `M₁`）、(2) では第一可算、(3) では高々可算閉集合 `E ⊆ X` に対し `X ∖ E` の全点が CP 開近傍基かつ `E` の各点が `σ`-CP 開近傍基を持つ。

## Unverified Premises Declared by Candidate
- 選択公理（`Classical.choice` / 可算選択公理：`[L-0054]`, `[L-0106]`, `[C-R10-04]`, `[C-R10-07]` を経由）

## Depends On (Public Statements Only)
### L-0054 (formal_status: 形式検証済み)
**Statement**: 任意の第一可算位相空間 $(X, \tau)$（とくに任意の第一可算 $M_3$ 空間）において、すべての点 $x \in X$ は閉包保存（CP）な開近傍基 $\mathcal{U}_x \subseteq \tau$ を持つ。
**Hypotheses**:
- $(X, \tau)$ は第一可算な位相空間である。

### L-0106 (formal_status: 未着手)
**Statement**: 1. $(X, \tau)$ を任意の $T_3$ 空間（`SPEC.md` §2.1：$T_1$ かつ正則）、$p \in X$ を任意の点とする。もし点 $p$ が閉包保存（CP）な開近傍基 $\mathcal{U}(p) \subseteq \tau$（開集合からなる CP 族で $\forall U \in \mathcal{U}(p),\ p \in U$ かつ $\forall O \in \tau,\ (p \in O \implies \exists U \in \mathcal{U}(p),\ U \subseteq O)$）を持つならば、$\mathcal{B}_p := \{\overline{U} : U \in \mathcal{U}(p)\}$ は $p$ の（各元が正則閉集合 $\overline{U} = \overline{\operatorname{int}(\overline{U})}$ である）$1$-CP 閉近傍基をなす。したがって特に、$X \setminus \{p\}$ 上の推移的開近傍割当 $W : X \setminus \{p\} \to \tau$（$z \in W(z) \subseteq X \setminus \{p\}$ かつ $z' \in W(z) \implies W(z') \subseteq W(z)$）が存在し、任意の閉集合 $K \subseteq X \setminus \{p\}$ に対して $p \notin \overline{\bigcup_{z \in K} W(z)}$ が成り立つ。対偶として、もし $X \setminus \{p\}$ 上の任意の推移的開近傍割当 $W : X \setminus \{p\} \to \tau$ に対してある閉集合 $K \subseteq X \setminus \{p\}$ が存在し $p \in \overline{\bigcup_{z \in K} W(z)}$ となるならば、$p$ は CP 開近傍基を持たない。
2. $(X, \tau)$ を任意の正規 $T_1$ 空間（特に `[L-0013]` より任意の $M_3$ 空間）、$M \subseteq X$ を任意の閉集合とする。もし $M$ が $\sigma$-CP 開外開基 $\mathcal{O} = \bigcup_{n \in \mathbb{N}} \mathcal{O}_n \subseteq \tau$（各 $\mathcal{O}_n$ は開集合の CP 族であり、$\forall O \in \mathcal{O},\ M \subseteq O$ かつ $\forall W \in \tau,\ (M \subseteq W \implies \exists O \in \mathcal{O},\ O \subseteq W)$）を持つならば、$M$ は $\sigma$-CP 閉近傍基を持つ。さらに、すべての点が CP 開近傍基を持つ $M_3$ 空間 $(X, \tau)$ においては、各閉集合 $M \subseteq X$ に対して次の 3 条件は同値である：(a) $M$ が $\sigma$-CP 開外開基を持つ；(b) $M$ が $\sigma$-CP 閉近傍基を持つ；(c) `[L-0105]`(B) の推移的開近傍割当列 $\{W_n\}_{n \in \mathbb{N}}$ が存在する。
3. **（`[L-0076]`(2) 一般障害判定定理）**：$(X, \tau)$ が $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）であって $M_1$ 空間（`SPEC.md` §2.4 / `Proj.IsM1`）でないならば、次の (i) または (ii) の少なくとも一方が成り立つ：
   - (i) ある点 $p \in X$ が存在し、$X \setminus \{p\}$ 上の任意の推移的開近傍割当 $W : X \setminus \{p\} \to \tau$（$z \in W(z) \subseteq X \setminus \{p\}$）に対してある閉集合 $K \subseteq X \setminus \{p\}$ が存在して $p \in \overline{\bigcup_{z \in K} W(z)}$ が成り立つ（特に点 $p$ は CP 開近傍基を持たず、点 $p$ において第一可算でない；したがって `[L-0054]` からも従う通り $(X, \tau)$ 全体も第一可算でない）；
   - (ii) `[L-0035]` の任意の $\sigma$-離散閉ネットワーク $\mathcal{N}$ に対し、ある元 $N \in \mathcal{N}$ の境界 $M := \operatorname{Bd}(N) = N \setminus \operatorname{int}(N)$（疎閉集合；$\operatorname{Bd}(N) = \emptyset$ となる元は `[L-0105]` より $1$-CP 閉近傍基を持つため $M \neq \emptyset$）が存在し、$X \setminus M$ 上の任意の推移的開近傍割当列 $\{W_n\}_{n \in \mathbb{N}}$（$z \in W_n(z) \subseteq X \setminus M$）に対してある閉集合 $K \subseteq X \setminus M$ が存在してすべての $n \in \mathbb{N}$ で $M \cap \overline{\bigcup_{z \in K} W_n(z)} \neq \emptyset$ が成り立つ。
**Hypotheses**:
- (1) では $(X, \tau)$ が $T_3$ 空間、$p \in X$；(2) では正規 $T_1$ 空間（後半では全点 CP 開近傍基を持つ $M_3$ 空間）、$M \subseteq X$ 閉集合；(3) では $(X, \tau)$ が $M_3$ 空間かつ非 $M_1$ 空間である。
**Unverified Premises**: [L-0105]（同一ラウンド R07 の未検証補題候補であり、台帳上の非形式検証済み・形式検証済み状態ではない）; 選択公理（Classical.choice：[L-0105] を経由）

### C-R10-04 (intra-round candidate; provisional)
**Statement**: 1. （全点 CP 開近傍基を持つ `M₂` 空間の `M₁` 性）：`(X, τ)` を、すべての点 `p ∈ X` が閉包保存（CP）な開近傍基 `𝒰(p) ⊆ τ`（開集合の CP 族であり、`∀ U ∈ 𝒰(p), p ∈ U` かつ `∀ O ∈ τ, (p ∈ O ⇒ ∃ U ∈ 𝒰(p), U ⊆ O)` を満たす族；とくに `[L-0054]` より任意の第一可算空間で成立）を持つ `M₂` 空間（`SPEC.md` §2.5）とする。このとき `(X, τ)` は `M₁` 空間（`SPEC.md` §2.4 / `Proj.IsM1`）であり、かつ正則閉集合（`W = cl_X(int_X(W))`）からなる `σ`-CP 準基を持つ。
2. （第一可算 `M₁`／`M₂` 空間の遺伝的 `M₁` 性と第一可算 `M₃` での `M₁ ⇔ M₂`）：`(X, τ)` が第一可算 `M₂` 空間（とくに第一可算 `M₁` 空間）であるならば、任意の部分集合 `Y ⊆ X`（部分空間位相 `τ_Y := {U ∩ Y : U ∈ τ}` を備える）も第一可算 `M₂` 空間かつ `M₁` 空間である。とくに、第一可算 `M₃` 空間 `(X, τ)` が `M₁` 空間であることと `M₂` 空間であることは同値であり、さらに孤立点補空間（`Z ∖ F` の全点が `Z` で孤立）を持つ任意の第一可算 `M₂` 空間 `(Z, τ_Z)` と任意の閉部分集合 `F ⊆ Z` に対し、`(F, τ_F)` は `M₁` 空間であり `(Z, τ_Z)` は `[L-0027]` の境界保存条件 `cl_Z(C) ∩ F ⊆ cl_F(C ∩ F)`（すべての `C ∈ 𝒞` について）を満たす `σ`-CP 開基 `𝒞` を持つ。
3. （可算閉特異点集合への拡張）：`(X, τ)` を `M₂` 空間、`E ⊆ X` を高々可算な閉集合とする。もし `X ∖ E` のすべての点 `x ∈ X ∖ E` が `X` において CP 開近傍基を持ち（とくに `X ∖ E` の全点で第一可算であり）、かつ各 `p ∈ E` が `X` において `σ`-CP 開近傍基を持つならば、`(X, τ)` は `M₁` 空間である。（より一般に、`M₃` 空間 `(X, τ)` の閉集合 `E ⊆ X` に対し、開部分空間 `(X ∖ E, τ_{X ∖ E})` が `M₁` 空間であるならば、`X` における `σ`-CP 開族 `𝒪_ext ⊆ τ` が存在して、任意の `x ∈ X ∖ E` と任意の `W ∈ τ`（`x ∈ W`）に対し `x ∈ B ⊆ W` を満たす `B ∈ 𝒪_ext` が存在する。）
**Hypotheses**:
- (1) では `(X, τ)` は全点が CP 開近傍基を持つ `M₂` 空間である。
- (2) では `(X, τ)` は第一可算 `M₂` 空間（または第一可算 `M₁`／`M₃` 空間）であり、`Y ⊆ X` は任意の部分集合（後半では孤立点補空間を持つ第一可算 `M₂` 空間 `Z` と閉集合 `F ⊆ Z`）である。
- (3) では `(X, τ)` は `M₂` 空間かつ `E ⊆ X` は高々可算閉集合で `X ∖ E` の全点が CP 開近傍基・`E` の各点が `σ`-CP 開近傍基を持つ（一般形では `M₃` 空間、閉集合 `E ⊆ X`、`X ∖ E` が `M₁`）。
**Unverified Premises**: 選択公理（`Classical.choice` / 可算選択公理：ステップ 3 における各 `n ∈ ℕ` ごとの開 CP 族 `𝒪_n` の選択、ならびに `[L-0007]`, `[L-0054]`, `[L-0074]`, `[L-0126]` 等を経由）

### C-R10-07 (intra-round candidate; provisional)
**Statement**: 任意の `M₃` 空間 `(X, τ)`（`SPEC.md` §2.6 / `Proj.IsM3`）は `M₂` 空間（`SPEC.md` §2.5：`T₃` 空間（`T₁` かつ正則）であり、`σ`-閉包保存（`σ`-CP）準基を持つ位相空間）である。したがって `(X, τ)` は、`[L-0129]`(1) の条件 (i)(ii) を満たす減少推移的開近傍割当列 `{V_n}_{n ∈ ℕ}`、および `[L-0107]`(1) による閉集合からなる `σ`-CP 準基 `𝒬 = ⋃_{n ∈ ℕ} 𝒬_n` を持つ。
**Hypotheses**:
- `(X, τ)` は任意の `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）である。
**Unverified Premises**: 選択公理（`Classical.choice` / 可算選択公理：ステップ 3 における点列 `(y_m)_{m ∈ ℕ}` の選択、ステップ 4 における `[L-0025]`(a) の局所有限開精密化 `𝒪_m` と各 `O ∈ 𝒪'_m` の代表元 `y_O ∈ X` の選択、ならびに `[L-0007]`, `[L-0107]`, `[L-0129]` を経由）

## Proof
1. （(1) の証明）：`(X, τ)` をすべての点 `p ∈ X` が CP 開近傍基 `𝒰(p) ⊆ τ` を持つ `M₃` 空間とする。`[C-R10-07]` により `(X, τ)` は `M₂` 空間であるから、`[C-R10-04]`(1) により `(X, τ)` は `M₁` 空間（`Proj.IsM1`）であり、かつ正則閉集合からなる `σ`-CP 準基を持つ。対偶として、もし `M₃` 空間 `(X, τ)` が `M₁` 空間でないならば、`[C-R10-07]` より `(X, τ)` は `M₂` 空間（とくに `T₃` 空間）であり、上の主張の対偶から CP 開近傍基を持たない点 `p ∈ X` が少なくとも 1 つ存在する。`[L-0106]`(1) より、この点 `p` においては `X ∖ {p}` 上の任意の推移的開近傍割当 `W : X ∖ {p} → τ`（`z ∈ W(z) ⊆ X ∖ {p}`）に対してある閉集合 `K ⊆ X ∖ {p}` が存在し `p ∈ cl_X(⋃_{z ∈ K} W(z))` が成り立つ。
2. （(2) の証明）：`(X, τ)` を第一可算 `M₃` 空間とする。`[L-0054]` によりすべての点 `p ∈ X` が CP 開近傍基を持つため、(1) により `(X, τ)` は `M₁` 空間（`Proj.IsM1`）であり、正則閉集合からなる `σ`-CP 準基を持つ。さらに `[C-R10-07]` より `(X, τ)` は第一可算 `M₂` 空間であるから、`[C-R10-04]`(2) により任意の部分集合 `Y ⊆ X` に対する部分空間 `(Y, τ_Y)` も第一可算 `M₂` 空間かつ `M₁` 空間である。
3. （(3) の証明）：`(X, τ)` を `M₃` 空間、`E ⊆ X` を高々可算な閉集合とする。`[C-R10-07]` より `(X, τ)` は `M₂` 空間であるから、`[C-R10-04]`(3) を適用すれば（括弧内の「`X ∖ E` の全点で第一可算」の場合も `[C-R10-04]`(3) により `X` における CP 開近傍基の構成に帰着されるため）、`(X, τ)` は `M₁` 空間（`Proj.IsM1`）である。
