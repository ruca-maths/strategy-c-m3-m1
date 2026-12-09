# Lemma Verification Input (mode: lemma)

- provisional_id: C-R10-04
- mode: lemma

## Statement
1. （全点 CP 開近傍基を持つ `M₂` 空間の `M₁` 性）：`(X, τ)` を、すべての点 `p ∈ X` が閉包保存（CP）な開近傍基 `𝒰(p) ⊆ τ`（開集合の CP 族であり、`∀ U ∈ 𝒰(p), p ∈ U` かつ `∀ O ∈ τ, (p ∈ O ⇒ ∃ U ∈ 𝒰(p), U ⊆ O)` を満たす族；とくに `[L-0054]` より任意の第一可算空間で成立）を持つ `M₂` 空間（`SPEC.md` §2.5）とする。このとき `(X, τ)` は `M₁` 空間（`SPEC.md` §2.4 / `Proj.IsM1`）であり、かつ正則閉集合（`W = cl_X(int_X(W))`）からなる `σ`-CP 準基を持つ。
2. （第一可算 `M₁`／`M₂` 空間の遺伝的 `M₁` 性と第一可算 `M₃` での `M₁ ⇔ M₂`）：`(X, τ)` が第一可算 `M₂` 空間（とくに第一可算 `M₁` 空間）であるならば、任意の部分集合 `Y ⊆ X`（部分空間位相 `τ_Y := {U ∩ Y : U ∈ τ}` を備える）も第一可算 `M₂` 空間かつ `M₁` 空間である。とくに、第一可算 `M₃` 空間 `(X, τ)` が `M₁` 空間であることと `M₂` 空間であることは同値であり、さらに孤立点補空間（`Z ∖ F` の全点が `Z` で孤立）を持つ任意の第一可算 `M₂` 空間 `(Z, τ_Z)` と任意の閉部分集合 `F ⊆ Z` に対し、`(F, τ_F)` は `M₁` 空間であり `(Z, τ_Z)` は `[L-0027]` の境界保存条件 `cl_Z(C) ∩ F ⊆ cl_F(C ∩ F)`（すべての `C ∈ 𝒞` について）を満たす `σ`-CP 開基 `𝒞` を持つ。
3. （可算閉特異点集合への拡張）：`(X, τ)` を `M₂` 空間、`E ⊆ X` を高々可算な閉集合とする。もし `X ∖ E` のすべての点 `x ∈ X ∖ E` が `X` において CP 開近傍基を持ち（とくに `X ∖ E` の全点で第一可算であり）、かつ各 `p ∈ E` が `X` において `σ`-CP 開近傍基を持つならば、`(X, τ)` は `M₁` 空間である。（より一般に、`M₃` 空間 `(X, τ)` の閉集合 `E ⊆ X` に対し、開部分空間 `(X ∖ E, τ_{X ∖ E})` が `M₁` 空間であるならば、`X` における `σ`-CP 開族 `𝒪_ext ⊆ τ` が存在して、任意の `x ∈ X ∖ E` と任意の `W ∈ τ`（`x ∈ W`）に対し `x ∈ B ⊆ W` を満たす `B ∈ 𝒪_ext` が存在する。）

## Hypotheses
- (1) では `(X, τ)` は全点が CP 開近傍基を持つ `M₂` 空間である。
- (2) では `(X, τ)` は第一可算 `M₂` 空間（または第一可算 `M₁`／`M₃` 空間）であり、`Y ⊆ X` は任意の部分集合（後半では孤立点補空間を持つ第一可算 `M₂` 空間 `Z` と閉集合 `F ⊆ Z`）である。
- (3) では `(X, τ)` は `M₂` 空間かつ `E ⊆ X` は高々可算閉集合で `X ∖ E` の全点が CP 開近傍基・`E` の各点が `σ`-CP 開近傍基を持つ（一般形では `M₃` 空間、閉集合 `E ⊆ X`、`X ∖ E` が `M₁`）。

## Unverified Premises Declared by Candidate
- 選択公理（`Classical.choice` / 可算選択公理：ステップ 3 における各 `n ∈ ℕ` ごとの開 CP 族 `𝒪_n` の選択、ならびに `[L-0007]`, `[L-0054]`, `[L-0074]`, `[L-0126]` 等を経由）

## Depends On (Public Statements Only)
### L-0004 (formal_status: 検証済み)
**Statement**: 位相空間 $(X, \tau)$ と任意の部分集合 $Y \subseteq X$（部分空間位相 $\tau_Y := \{U \cap Y : U \in \tau\}$ を備える）について、$(X, \tau)$ における閉包を $\overline{\cdot}^X$、$(Y, \tau_Y)$ における閉包を $\overline{\cdot}^Y$ と表すとき、次が成り立つ：(1) 任意の部分集合 $A \subseteq Y$ に対し、$\overline{A}^Y = \overline{A}^X \cap Y$；(2) 任意の部分集合 $W \subseteq Y$ に対し $\widetilde{W} := X \setminus \overline{Y \setminus W}^X$ とおくと、(a) $\widetilde{W} \in \tau$、(b) $W_1 \subseteq W_2 \subseteq Y \implies \widetilde{W_1} \subseteq \widetilde{W_2}$、(c) $W \in \tau_Y \implies \widetilde{W} \cap Y = W$。
**Hypotheses**:
- $(X, \tau)$ は位相空間であり、$Y \subseteq X$ は部分空間位相 $\tau_Y := \{U \cap Y : U \in \tau\}$ を備える。

### L-0007 (formal_status: 形式検証済み)
**Statement**: $(X, \tau)$ を $M_3$ 空間とする。このとき、各閉集合 $F \subseteq X$ と $n \in \mathbb{N}$ に開集合 $G(F, n) \in \tau$ を対応させる写像 $G$ が存在して、次をすべて満たす：(1) 各 $G(F, n)$ は開集合であり、$F \subseteq G(F, n+1) \subseteq G(F, n)$；(2) 閉集合 $F_1 \subseteq F_2$ に対し、任意の $n \in \mathbb{N}$ で $G(F_1, n) \subseteq G(F_2, n)$；(3) 任意の閉集合 $F$ に対し $F = \bigcap_{n \in \mathbb{N}} G(F, n) = \bigcap_{n \in \mathbb{N}} \overline{G(F, n)}$；(4) 任意の閉集合 $F \subseteq X$ と任意の $x \in X \setminus F$ に対し、ある $n \in \mathbb{N}$ が存在して $x \notin \overline{\bigcup_{y \in F} G(\{y\}, n)}$ が成り立つ（ここで $T_1$ 性より $\{y\}$ は閉集合である）。
**Hypotheses**:
- $(X, \tau)$ は $M_3$ 空間である（SPEC.md §2.6 / Proj.IsM3）。

### L-0013 (formal_status: 検証済み)
**Statement**: 任意の $M_3$ 空間 $(X, \tau)$ は完全正規（すべての開集合が $F_\sigma$ 集合、すなわち閉集合の可算和であり、かつ正規空間）であり、さらに単調正規である。すなわち、互いに素な閉集合の組 $(A, B)$ に開集合 $H(A, B) \in \tau$ を割り当てる写像が存在して、(i) $A \subseteq H(A, B) \subseteq \overline{H(A, B)} \subseteq X \setminus B$、(ii) 閉集合の組 $(A, B), (A', B')$ が $A \cap B = \emptyset$, $A' \cap B' = \emptyset$, $A \subseteq A'$, $B' \subseteq B$ を満たせば $H(A, B) \subseteq H(A', B')$ が成り立つ。
**Hypotheses**:
- $(X, \tau)$ は $M_3$ 空間である（SPEC.md §2.6 / Proj.IsM3）。

### L-0027 (formal_status: 未着手)
**Statement**: $(X, \tau)$ を $M_1$ 空間、$\mathcal{B} = \bigcup_{n \in \mathbb{N}} \mathcal{B}_n$ をその $\sigma$-閉包保存開基とし、$F \subseteq X$ を任意の部分集合（部分空間位相 $\tau_F$ を備える）とする。もしすべての $B \in \mathcal{B}$ が境界保存条件 $\overline{B}^X \cap F \subseteq \overline{B \cap F}^F$ を満たすならば、部分空間 $(F, \tau_F)$ も $M_1$ 空間である。特に、$M_1$ 空間の任意の開部分空間および任意の稠密部分空間は $M_1$ 空間である。
**Hypotheses**:
- $(X, \tau)$ は $M_1$ 空間（SPEC.md §2.4 / Proj.IsM1）であり、$\mathcal{B} = \bigcup_{n \in \mathbb{N}} \mathcal{B}_n$ はその $\sigma$-閉包保存開基である。
- $F \subseteq X$ は部分空間位相 $\tau_F$ を備え、すべての $B \in \mathcal{B}$ について $\overline{B}^X \cap F \subseteq \overline{B \cap F}^F$ が成り立つ。

### L-0054 (formal_status: 形式検証済み)
**Statement**: 任意の第一可算位相空間 $(X, \tau)$（とくに任意の第一可算 $M_3$ 空間）において、すべての点 $x \in X$ は閉包保存（CP）な開近傍基 $\mathcal{U}_x \subseteq \tau$ を持つ。
**Hypotheses**:
- $(X, \tau)$ は第一可算な位相空間である。

### L-0074 (formal_status: 未着手)
**Statement**: $(X, \tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）とし、すべての点 $p \in X$ が CP 開近傍基 $\mathcal{U}(p) \subseteq \tau$（開集合の閉包保存族であってすべての $U \in \mathcal{U}(p)$ が $p \in U$ を満たし、任意の開集合 $O \in \tau$（$p \in O$）に対し $U \subseteq O$ となる $U \in \mathcal{U}(p)$ が存在する族）を持つとする。このとき、任意の閉集合の CP 族 $\mathcal{B} \subseteq \mathcal{P}(X)$ に対して、開集合の CP 族 $\mathcal{O} \subseteq \tau$ が存在して次を満たす：任意の $B \in \mathcal{B}$ と任意の開集合 $O \in \tau$ で $B \subseteq O$ を満たすものに対して、ある $U \in \mathcal{O}$ が存在して $\operatorname{int}(B) \subseteq U \subseteq O$ が成り立つ。
**Hypotheses**:
- $(X, \tau)$ はすべての点 $p \in X$ が CP 開近傍基 $\mathcal{U}(p)$ を持つ $M_3$ 空間であり、$\mathcal{B} \subseteq \mathcal{P}(X)$ は閉集合からなる CP 族である。

### L-0107 (formal_status: 未着手)
**Statement**: $(Z, \tau_Z)$ を $M_2$ 空間（すなわち `SPEC.md` §2.5 に従い、$T_3$ 空間（$T_1$ かつ正則）であり、かつ $\sigma$-CP 準基 $\mathcal{B} = \bigcup_{n \in \mathbb{N}} \mathcal{B}_n$ を持つ位相空間）とする。このとき次が成り立つ：
1. $(Z, \tau_Z)$ は閉集合からなる $\sigma$-CP 準基 $\mathcal{Q} = \bigcup_{n \in \mathbb{N}} \mathcal{Q}_n$ を持つ（各 $\mathcal{Q}_n$ は閉集合からなる CP 族であり、任意の $z \in Z$ と $U \in \tau_Z$（$z \in U$）に対しある $n \in \mathbb{N}$ と $Q \in \mathcal{Q}_n$ が存在して $z \in \operatorname{int}_Z(Q) \subseteq Q \subseteq U$ を満たす）。
2. 任意の部分集合 $Y \subseteq Z$（部分空間位相 $\tau_Y := \{U \cap Y : U \in \tau_Z\}$ を備える）に対し、部分空間 $(Y, \tau_Y)$ も $M_2$ 空間である。特に、任意の $M_1$ 空間の任意の部分空間は $M_2$ 空間である。
**Hypotheses**:
- $(Z, \tau_Z)$ は $M_2$ 空間であり、$Y \subseteq Z$ は部分空間位相 $\tau_Y$ を備える任意の部分集合である。

### L-0126 (formal_status: 未着手)
**Statement**: $(Z, \tau_Z)$ を $M_2$ 空間（`SPEC.md` §2.5：$T_3$ 空間かつ $\sigma$-閉包保存準基を持つ位相空間；特に任意の $M_1$ 空間）とし、$F \subseteq Z$ を閉部分集合（部分空間位相 $\tau_F := \{U \cap F : U \in \tau_Z\}$ を備える）であって、補空間 $Z \setminus F$ のすべての点が $Z$ の孤立点（すなわち $\forall y \in Z \setminus F,\ \{y\} \in \tau_Z$）であるとする。このとき、ZFC において次の 2 条件は同値である：(1) $(F, \tau_F)$ は $M_1$ 空間（`SPEC.md` §2.4 / `Proj.IsM1(F)`）である；(2) $(Z, \tau_Z)$ は $M_1$ 空間（`Proj.IsM1(Z)`）であり、かつすべての元 $C \in \mathcal{C}$ について `[L-0027]` の境界保存条件 $\overline{C}^Z \cap F \subseteq \overline{C \cap F}^F$ を満たす $\sigma$-閉包保存（$\sigma$-CP）開基 $\mathcal{C} = \bigcup_{n \in \mathbb{N}} \mathcal{C}_n$ を持つ。
**Hypotheses**:
- $(Z, \tau_Z)$ は $M_2$ 空間であり、$F \subseteq Z$ は補空間 $Z \setminus F$ の全点が $Z$ で孤立点となる閉部分集合である。
**Unverified Premises**: 選択公理（Classical.choice：手順 6 で任意部分族 A ⊆ C_{m, n} の各元 C に対する代表対 (Q_C, U_C) の選択に用いる）

### L-0127 (formal_status: 未着手)
**Statement**: (1) 任意の $M_2$ 空間 $(X, \tau)$（`SPEC.md` §2.5：$T_3$ 空間かつ $\sigma$-閉包保存準基を持つ位相空間）は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3(X)`）である。(2) 任意の $T_3$ 空間 $(X, \tau)$（`SPEC.md` §2.1：$T_1$ かつ正則）について、次の 2 条件は同値である：(a) $(X, \tau)$ は $M_1$ 空間（`SPEC.md` §2.4 / `Proj.IsM1(X)`）である；(b) $(X, \tau)$ は、すべての元 $W \in \mathcal{W}$ が正則閉集合（すなわち $W = \overline{\operatorname{int}(W)}$）であるような $\sigma$-閉包保存（$\sigma$-CP）準基 $\mathcal{W} = \bigcup_{n \in \mathbb{N}} \mathcal{W}_n$ を持つ。(3) したがって ZFC において、正則閉集合からなる $\sigma$-CP 準基を持たない $M_2$ 空間が存在することと、$\exists (X, \tau),\ \mathrm{Proj.IsM2}(X) \land \neg\,\mathrm{Proj.IsM1}(X)$ が成り立つことは同値であり（そのような空間は (1) より特に $\mathrm{Proj.IsM3}(X) \land \neg\,\mathrm{Proj.IsM1}(X)$ を満たす）。
**Hypotheses**:
- (1) では $(X, \tau)$ は任意の $M_2$ 空間、(2) では任意の $T_3$ 空間である。

## Proof
1. （(1) の証明）：`X = ∅` のときは各 `n ∈ ℕ` に対し `𝒪_n := ∅` とおけば `𝒪 := ⋃_{n ∈ ℕ} 𝒪_n = ∅` は空に `(X, τ)` の `σ`-CP 開基をなし、`M₂` 空間の定義（`SPEC.md` §2.5）より `T₃` 空間でもあるため `Proj.IsM1(X)` であり、`∅` 自体が空に正則閉 `σ`-CP 準基となる。
2. 以下 `X ≠ ∅` とする。`(X, τ)` は `M₂` 空間ゆえ `SPEC.md` §2.5 より `T₃` 空間であり、`[L-0127]`(1) により `M₃` 空間（`Proj.IsM3`）である。また `[L-0107]`(1) により `(X, τ)` は閉集合からなる `σ`-CP 準基 `𝒬 = ⋃_{n ∈ ℕ} 𝒬_n` を持つ（各 `𝒬_n` は閉集合からなる CP 族であり、任意の `x ∈ X` と `O ∈ τ`（`x ∈ O`）に対しある `n ∈ ℕ` と `Q ∈ 𝒬_n` が存在して `x ∈ int_X(Q) ⊆ Q ⊆ O` を満たす）。
3. 各 `n ∈ ℕ` に対し、`M₃` 空間 `(X, τ)` と全点の CP 開近傍基 `{𝒰(p) : p ∈ X}` および閉集合の CP 族 `𝒬_n` に対して `[L-0074]` を適用する（選択公理により各 `n ∈ ℕ` につき 1 つの族を選ぶ）。すると各 `n ∈ ℕ` に対して開集合の CP 族 `𝒪_n ⊆ τ` が存在し、任意の `Q ∈ 𝒬_n` と任意の `O ∈ τ` で `Q ⊆ O` となるものに対し、ある `U ∈ 𝒪_n` が存在して `int_X(Q) ⊆ U ⊆ O` を満たす。
4. `𝒪 := ⋃_{n ∈ ℕ} 𝒪_n` とおく。各 `𝒪_n ⊆ τ` は CP 族ゆえ `𝒪` は開集合の `σ`-CP 族である。任意の `x ∈ X` と任意の開集合 `O ∈ τ`（`x ∈ O`）に対し、`𝒬` の準基性からある `n ∈ ℕ` と `Q ∈ 𝒬_n` が存在して `x ∈ int_X(Q) ⊆ Q ⊆ O` となる。よって直前の結果よりある `U ∈ 𝒪_n ⊆ 𝒪` が存在して `x ∈ int_X(Q) ⊆ U ⊆ O` を満たす。ゆえに `𝒪` は `(X, τ)` の `σ`-CP 開基であり、`T₃` 性と合わせて `(X, τ)` は `M₁` 空間である。さらに `[L-0127]`(2) により `(X, τ)` は正則閉集合からなる `σ`-CP 準基を持つ。また `(X, τ)` が第一可算 `M₂` 空間であれば、`[L-0054]` によりすべての点が CP 開近傍基を持つため、同様に `M₁` 空間かつ正則閉 `σ`-CP 準基を持つ。
5. （(2) の証明）：`(X, τ)` を第一可算 `M₂` 空間とし、`Y ⊆ X` を任意の部分集合とする（第一可算 `M₁` 空間 `(X, τ)` の場合も、`SPEC.md` §2.4 の `σ`-CP 開基 `ℬ` は各 `B ∈ ℬ ⊆ τ` について `int_X(B) = B` を満たす準基となるため、`M₁ ⇒ M₂` より第一可算 `M₂` 空間である）。任意の `y ∈ Y` に対し `X` での可算開近傍基 `{W_k(y) : k ∈ ℕ}` をとると `{W_k(y) ∩ Y : k ∈ ℕ}` は `(Y, τ_Y)` における `y` の可算開近傍基であるから `(Y, τ_Y)` は第一可算である。また `[L-0107]`(2) により `(Y, τ_Y)` は `M₂` 空間である。したがって (1) および `[L-0054]` により `(Y, τ_Y)` は `M₁` 空間である。
6. 第一可算 `M₃` 空間 `(X, τ)` における `M₁ ⇔ M₂` の同値性：`(X, τ)` が `M₁` 空間ならば (2) 前半の通り（開基が準基となるため）`M₂` 空間である；逆に `M₂` 空間ならば (1) と `[L-0054]` より `M₁` 空間である。また孤立点補空間 `Z ∖ F` を持つ第一可算 `M₂` 空間 `(Z, τ_Z)` と閉部分集合 `F ⊆ Z` に対しては、(2) 前半より `(F, τ_F)` が `M₁` 空間（`(Z, τ_Z)` 自体も `M₁` 空間）であるため、`[L-0126]` により `(Z, τ_Z)` は `[L-0027]` の境界保存条件 `cl_Z(C) ∩ F ⊆ cl_F(C ∩ F)`（すべての `C ∈ 𝒞` について）を満たす `σ`-CP 開基 `𝒞` を持つ。
7. （(3) の証明：後半の一般的構成）：`(X, τ)` を `M₃` 空間、`E ⊆ X` を閉集合とし、開部分空間 `Y := X ∖ E`（部分空間位相 `τ_Y`）が `M₁` 空間であるとする。`E = X`（とくに `X = ∅` を含む）のときは `Y = ∅` ゆえ `𝒪_ext := ∅` で空に成立し、`E = ∅` のときは `Y = X` が `M₁` 空間ゆえその `σ`-CP 開基を `𝒪_ext` とすれば成立する。以下 `∅ ≠ E ⊊ X` とする。`[L-0007]` の閉層化写像 `G` と `[L-0013]` の単調正規作用素 `H` をとる。各 `m ∈ ℕ` に対し `F_m := X ∖ G(E, m)` とおくと、`F_m` は `F_m ∩ E = ∅` を満たす `X` の閉集合であり、`[L-0007]`(3) より `⋃_{m ∈ ℕ} F_m = X ∖ E = Y` である。各 `m ∈ ℕ` に対し `U_m := H(F_m, E) ∈ τ` とおくと（`F_m = ∅` でも `∅ ∩ E = ∅` ゆえ `[L-0013]` が適用でき、`U_m ⊆ cl_X(U_m) ⊆ X ∖ E`）、`[L-0013]`(i) より `F_m ⊆ U_m ⊆ cl_X(U_m) ⊆ Y` となり `⋃_{m ∈ ℕ} U_m = Y` である。
8. `(Y, τ_Y)` の `σ`-CP 開基を `ℬ = ⋃_{n ∈ ℕ} ℬ_n` とし、各 `(n, m) ∈ ℕ × ℕ` に対し `ℬ_{n, m} := {B ∈ ℬ_n : B ⊆ U_m}` とおく。`Y ∈ τ` ゆえ各 `B ∈ ℬ_{n, m}` は `X` の開集合である。任意の部分族 `ℬ' ⊆ ℬ_{n, m}` に対し、`ℬ' = ∅` なら `cl_X(∅) = ∅` で自明であり、`ℬ' ≠ ∅` なら `⋃ ℬ' ⊆ U_m` より `cl_X(⋃ ℬ') ⊆ cl_X(U_m) ⊆ Y` かつ各 `B ∈ ℬ'` でも `cl_X(B) ⊆ cl_X(U_m) ⊆ Y` である。したがって `[L-0004]`(1) と `ℬ_n` の `Y` における CP 性から、`cl_X(⋃_{B ∈ ℬ'} B) = cl_X(⋃_{B ∈ ℬ'} B) ∩ Y = cl_Y(⋃_{B ∈ ℬ'} B) = ⋃_{B ∈ ℬ'} cl_Y(B) = ⋃_{B ∈ ℬ'} (cl_X(B) ∩ Y) = ⋃_{B ∈ ℬ'} cl_X(B)` が成り立ち、`ℬ_{n, m}` は `X` で CP 開族である。全単射 `φ : ℕ → ℕ × ℕ` を固定し `𝒪_ext := ⋃_{k ∈ ℕ} ℬ_{φ(k)}` とおけば `𝒪_ext` は `X` の `σ`-CP 開族であり、任意の `x ∈ Y` と `W ∈ τ`（`x ∈ W`）に対し `x ∈ U_m` なる `m ∈ ℕ` をとると `x ∈ W ∩ U_m ∈ τ_Y` よりある `n ∈ ℕ` と `B ∈ ℬ_n` で `x ∈ B ⊆ W ∩ U_m` となり、`B ∈ ℬ_{n, m} ⊆ 𝒪_ext` が `x ∈ B ⊆ W` を満たす。
9. （(3) 前半の導出）：まず括弧内の特殊ケース「`X ∖ E` の全点で第一可算である場合」を回収する：`Y := X ∖ E ∈ τ` より、点 `x ∈ Y` が `Y`（部分空間位相 `τ_Y`）において可算開近傍基 `{W_k : k ∈ ℕ}`（`Y ∈ τ_Y` より非空族なので `ℕ` で列挙可能）を持つことと、`x` が `X` において可算開近傍基を持つことは同値である。このとき各 `n ∈ ℕ` に対し `V_n := ⋂_{k=0}^n W_k ∈ τ` とおくと、`x ∈ V_{n+1} ⊆ V_n` であり、任意の空でない部分族 `𝒜' ⊆ {V_n : n ∈ ℕ}` は最小添字 `n₀ := min {n ∈ ℕ : V_n ∈ 𝒜'}` に対し `⋃ 𝒜' = V_{n₀}` を満たすため `cl_X(⋃ 𝒜') = cl_X(V_{n₀}) = ⋃_{V ∈ 𝒜'} cl_X(V)` となり（`𝒜' = ∅` のときも `cl_X(∅) = ∅` で成立）、`{V_n : n ∈ ℕ}` は `X` における `x` の CP 開近傍基をなす。さて一般の仮定のもとで、`(X, τ)` が `M₂` 空間（よって `[L-0127]`(1) より `M₃` 空間かつ `T₃` 空間）、`E ⊆ X` が高々可算な閉集合、各 `x ∈ Y` が `X` で CP 開近傍基 `𝒰(x) ⊆ τ` を持ち、各 `p ∈ E` が `X` で `σ`-CP 開近傍基 `𝒰(p) = ⋃_{k ∈ ℕ} 𝒰_{p, k} ⊆ τ` を持つとする。`[L-0107]`(2) より `(Y, τ_Y)` は `M₂` 空間である。各 `x ∈ Y` に対し `𝒰'(x) := {U ∈ 𝒰(x) : U ⊆ Y}` とおくと、`Y ∈ τ` より任意の `O ∈ τ_Y`（`x ∈ O`）は `O ∈ τ` を満たすためある `U ∈ 𝒰(x)` で `x ∈ U ⊆ O ⊆ Y` すなわち `U ∈ 𝒰'(x)` となる。また任意の部分族 `𝒜' ⊆ 𝒰'(x)`（`𝒜' = ∅` なら自明）に対し `[L-0004]`(1) と `𝒰(x)` の `X` における CP 性から `cl_Y(⋃ 𝒜') = cl_X(⋃ 𝒜') ∩ Y = (⋃_{A ∈ 𝒜'} cl_X(A)) ∩ Y = ⋃_{A ∈ 𝒜'} cl_Y(A)` となるため `𝒰'(x)` は `(Y, τ_Y)` における `x` の CP 開近傍基である。よって (1) により `(Y, τ_Y)` は `M₁` 空間であり、ステップ 7–8 の一般的構成より `Y` 上の近傍基を与える `σ`-CP 開族 `𝒪_ext = ⋃_{k ∈ ℕ} 𝒪_{ext, k}` を得る。`E` は高々可算であるから、`E = ∅` なら `𝒪_ext` のみをとり、`E ≠ ∅` なら全射 `ψ : ℕ → E` と全単射 `η : ℕ → ℕ × ℕ` および `ℕ ⊔ ℕ ≅ ℕ` を用いて可算個の CP 開族の和 `𝒪_ext ∪ ⋃_{p ∈ E} ⋃_{k ∈ ℕ} 𝒰_{p, k}` を `ℕ` 添字列へ平坦化することで `X` の `σ`-CP 開基が得られ、`T₃` 性と合わせて `(X, τ)` は `M₁` 空間である。
