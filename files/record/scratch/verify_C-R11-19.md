# Lemma Verification Input (mode: lemma)

- provisional_id: C-R11-19
- mode: lemma

## Statement
1. （非 CP 点閉離条件の下での疎閉境界における `σ`-CP / `1`-CP 閉近傍基から開外開基への変換）：`(X, τ)` を `M₃` 空間（`Proj.IsM3(X)`）、`M ⊆ X` を疎閉集合（閉集合かつ `int_X(M) = ∅`）とし、`E_{¬CP} := {p ∈ X : p は X において CP 開近傍基を持たない}` とおく。もし `cl_X(E_{¬CP} ∖ M) ∩ M = ∅`（とくに `E_{¬CP} ⊆ M` の場合、および `E_{¬CP}` が `X` で閉離散集合や有限集合の場合を含む）であり、かつ `M` が `X` において `σ`-CP 閉近傍基（resp. `1`-CP 閉近傍基）を持つならば、`M` は `X` において `σ`-CP 開外開基（resp. `1`-CP 開外開基）を持つ。
2. （局所孤立補空間条件による `1`-CP clopen 外開基の無条件構成）：`(X, τ)` を正規 `T₁` 空間（とくに `[L-0013]` より任意の `M₃` 空間）、`M ⊆ X` を閉集合とする。もし `M` を含む開集合 `U₀ ∈ τ` が存在して `U₀ ∖ M` のすべての点が `X` の孤立点である（同値に、非孤立点集合 `X' := {x ∈ X : {x} ∉ τ}` に対し `cl_X(X' ∖ M) ∩ M = ∅`）ならば、`M` はすべての元が clopen 集合である `1`-CP 開外開基を持つ。とくに、非孤立点集合 `X'` が閉離散部分空間である任意の `M₃` 空間 `(X, τ)`（非可算・非第一可算点を許す）においては、すべての点 `p ∈ X` が clopen 集合からなる `1`-CP 開近傍基を持ち、したがって `[L-0022]`(2)(3) より `Proj.IsM1(X)` である。
3. （非第一可算点を許容する `M₂`・`M₃` 空間の `M₁` 新十分条件）：`(X, τ)` を `M₂` 空間（`[L-0146]` より任意の `M₃` 空間）とする。もし `[L-0127]`(1) と `[L-0035]` により存在するある `σ`-離散閉ネットワーク `𝒩` のすべての元 `N ∈ 𝒩` について、疎閉境界 `M := Bd(N) = N ∖ int_X(N)` が `cl_X(E_{¬CP} ∖ M) ∩ M = ∅` を満たし、かつ `M` がコンパクトであるかまたは `[L-0139]`(1)(a) の余コンパクト一様分離条件を満たすならば、`(X, τ)` は `Proj.IsM1(X)` である。とくに `E_{¬CP}` が `X` の閉離散部分空間（有限集合・高々 1 点集合を含む）であり、ある `σ`-離散閉ネットワーク `𝒩` の全元 `N ∈ 𝒩` の境界 `Bd(N)` がコンパクトまたは `[L-0139]`(1)(a) を満たすならば、`Proj.IsM1(X)` である。

## Hypotheses
- (1) では `Proj.IsM3(X)`、`M ⊆ X` は疎閉集合、`cl_X(E_{¬CP} ∖ M) ∩ M = ∅`、`M` は `σ`-CP（resp. `1`-CP）閉近傍基を持つ。
- (2) では `(X, τ)` は正規 `T₁` 空間（後半は `Proj.IsM3(X)`）、`M ⊆ X` は閉集合である。
- (3) では `(X, τ)` は `M₂` 空間（または `Proj.IsM3(X)`）である。

## Unverified Premises Declared by Candidate
- 選択公理（`Classical.choice`：手順 2 での `𝒰(p)` 選択、手順 3–4 での表現データおよび `U_{n, p}` の選択、ならびに依存補題経由）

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

### L-0022 (formal_status: 未着手)
**Statement**: 任意の $M_3$ 空間 $(X, \tau)$ について次が成り立つ：(1) $X$ が閉離散部分集合の可算和（$X = \bigcup_{k \in \mathbb{N}} F_k$、各 $F_k$ は閉集合かつ離散部分空間；同値に各 $\{\{y\} : y \in F_k\}$ が離散閉集合族）であることと、離散部分空間の可算和（$X = \bigcup_{k \in \mathbb{N}} D_k$、各 $D_k$ は離散部分空間、すなわち $\sigma$-離散）であることは同値である；(2) 孤立点全体の集合 $I := \{x \in X : \{x\} \in \tau\}$ は $\sigma$-閉離散集合である；(3) すべての点 $x \in X$ が閉包保存な開近傍基 $\mathcal{U}_x \subseteq \tau$ を持ち（特に $(X, \tau)$ が第一可算であり）、かつ $X$（あるいは非孤立点集合 $X \setminus I$）が $\sigma$-離散であるならば、$(X, \tau)$ は $M_1$ 空間である。
**Hypotheses**:
- $(X, \tau)$ は $M_3$ 空間（SPEC.md §2.6 / Proj.IsM3）である。

### L-0024 (formal_status: 未着手)
**Statement**: 任意の $M_3$ 空間 $(X, \tau)$ は集団正規（collectionwise normal）である。すなわち、添字付けられた任意の離散閉集合族 $\{F_\alpha : \alpha \in A\}$（各 $F_\alpha$ は閉集合であり、任意の $z \in X$ に対し $\{\alpha \in A : O_z \cap F_\alpha \neq \emptyset\}$ の濃度が $\le 1$ となる開近傍 $O_z \in \tau$ が存在する）と、各 $\alpha \in A$ で $F_\alpha \subseteq W_\alpha$ を満たす開集合族 $\{W_\alpha : \alpha \in A\}$ が与えられたとき、添字付けられた離散開集合族 $\{U_\alpha : \alpha \in A\}$（各 $U_\alpha \in \tau$ であり、任意の $z \in X$ に対し $\{\alpha \in A : O'_z \cap U_\alpha \neq \emptyset\}$ の濃度が $\le 1$ となる開近傍 $O'_z \in \tau$ が存在する）であって、すべての $\alpha \in A$ で $F_\alpha \subseteq U_\alpha \subseteq W_\alpha$ を満たすものが存在する。
**Hypotheses**:
- $(X, \tau)$ は $M_3$ 空間（SPEC.md §2.6 / Proj.IsM3）である。
- $\{F_\alpha : \alpha \in A\}$ は離散閉集合族であり、各 $\alpha \in A$ で $F_\alpha \subseteq W_\alpha \in \tau$ である。

### L-0035 (formal_status: 未着手)
**Statement**: 任意の $M_3$ 空間 $(X, \tau)$（`Proj.IsM3`）は $\sigma$-離散な閉ネットワーク $\mathcal{N} = \bigcup_{r \in \mathbb{N}} \mathcal{N}_r$ を持つ。すなわち、各 $r \in \mathbb{N}$ に対して $\mathcal{N}_r$ は離散な閉集合族（各 $D \in \mathcal{N}_r$ は閉集合であり、任意の $z \in X$ に対し $\{D \in \mathcal{N}_r : O_z \cap D \neq \emptyset\}$ の濃度が $\le 1$ となる開近傍 $O_z \in \tau$ が存在する）であり、かつ任意の $p \in X$ と任意の開集合 $U \in \tau$（$p \in U$）に対してある $r \in \mathbb{N}$ と $D \in \mathcal{N}_r$ が存在して $p \in D \subseteq U$ を満たす。
**Hypotheses**:
- $(X, \tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）である。

### L-0053 (formal_status: 未着手)
**Statement**: $(X, \tau)$ を位相空間とし、部分集合 $S \subseteq X$ の閉包保存（CP）外開基とは CP 開族 $\mathcal{O}_S \subseteq \tau$ で $\forall O \in \mathcal{O}_S,\ S \subseteq O$ かつ $\forall W \in \tau,\ (S \subseteq W \implies \exists O \in \mathcal{O}_S,\ S \subseteq O \subseteq W)$ を満たすもの、$\sigma$-CP 外開基とは同様の 2 条件を満たす $\sigma$-CP 開族 $\mathcal{O}_S = \bigcup_{n \in \mathbb{N}} \mathcal{O}_{S, n}$ をいう。このとき次が成り立つ：(a) $\mathcal{W} \subseteq \mathcal{P}(X)$ が閉集合からなる CP 族であり、すべての $W \in \mathcal{W}$ が正則閉集合（$\overline{\operatorname{int}(W)} = W$）ならば、開集合族 $\{\operatorname{int}(W) : W \in \mathcal{W}\}$ は CP 開族である；(b) $H \subseteq X$ を閉集合とし、$M := \operatorname{Bd}(H) = H \setminus \operatorname{int}(H)$ とおく。このとき $M$ は疎閉集合（閉集合かつ $\operatorname{int}(M) = \emptyset$）であり、もし $M$ が CP 外開基（または $\sigma$-CP 外開基）を持つならば、$H$ も CP 外開基（または $\sigma$-CP 外開基）を持つ。
**Hypotheses**:
- $(X, \tau)$ は任意の位相空間である。

### L-0073 (formal_status: 未着手)
**Statement**: $(X, \tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）、$\mathcal{B} \subseteq \mathcal{P}(X)$ を閉集合の閉包保存（CP）族とする（$\mathbb{N} := \{0, 1, 2, \dots\}$）。このとき、各 $D_n \subseteq X$（$n \in \mathbb{N}$）が $X$ で閉集合かつ離散部分空間であるような集合列 $\{D_n\}_{n \in \mathbb{N}}$ が存在し、$D := \bigcup_{n \in \mathbb{N}} D_n$ は $X$ で稠密（$\overline{D} = X$）であり、かつすべての $B \in \mathcal{B}$ に対して $\overline{B \cap D} = B$ が成り立つ。
**Hypotheses**:
- $(X, \tau)$ は $M_3$ 空間（`Proj.IsM3`）であり、$\mathcal{B} \subseteq \mathcal{P}(X)$ は閉集合からなる閉包保存族である。

### L-0077 (formal_status: 未着手)
**Statement**: $\mathbb{N} := \{0, 1, 2, \dots\}$、$\mathbb{N}_{\ge 1} := \{1, 2, 3, \dots\}$ とし、$(X, \tau)$ を $M_3$ 空間（`Proj.IsM3`）、$G$ を `[L-0007]` の閉層化写像、$M \subseteq X$ を閉集合とする。このとき次が成り立つ：\n1. 各 $n \in \mathbb{N}$ に対し $\mathcal{F}_n$ が閉集合の CP 族であって $\forall F \in \mathcal{F}_n,\ F \subseteq G(M, n)$ を満たすならば、$\mathcal{B} := \left\{ M \cup \bigcup_{n \in \mathbb{N}} F_n \;\middle|\; \forall n \in \mathbb{N},\ F_n \in \mathcal{F}_n \right\}$ は閉集合の CP 族である。\n2. 単元閉集合 $M = \{p\}$（$p \in X$）に対して、各 $\mathcal{F}_n$ をある局所有限閉集合族 $\mathcal{K}_n$ の任意和族 $\mathcal{F}_n = \{\bigcup \mathcal{K}' : \mathcal{K}' \subseteq \mathcal{K}_n\}$ として構成し、さらに「$p$ の任意の開近傍 $O \in \tau$ に対し、ある $\{F_n \in \mathcal{F}_n\}_{n \in \mathbb{N}}$ が存在して $p \in \bigcup_{n \in \mathbb{N}} \operatorname{int}(F_n)$ かつ $\bigcup_{n \in \mathbb{N}} F_n \subseteq O$」を満たすと仮定すると、$p$ は $X$ において可算開近傍基を持たなければならない（すなわち第一可算点になる）。\n3. 特に sequential fan $S_\omega := \{0\} \cup (\mathbb{N} \times \mathbb{N}_{\ge 1})$（$\mathbb{N} \times \mathbb{N}_{\ge 1}$ の各点は孤立点、$0$ の基本開近傍は関数 $f : \mathbb{N} \to \mathbb{N}_{\ge 1}$ に対する $U(f) := \{0\} \cup \{(k, m) : m \ge f(k)\}$）は非第一可算点 $0$ を持つ $M_3$ 空間であり、$M = \{0\}$ に対して (2) の型の局所有限パーツ構成は不可能である。
**Hypotheses**:
- $(X, \tau)$ は $M_3$ 空間、$G$ は `[L-0007]` の閉層化写像、$M \subseteq X$ は閉集合である。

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

### L-0146 (formal_status: 未着手)
**Statement**: 任意の `M₃` 空間 `(X, τ)`（`SPEC.md` §2.6 / `Proj.IsM3`）は `M₂` 空間（`SPEC.md` §2.5：`T₃` 空間（`T₁` かつ正則）であり、`σ`-閉包保存（`σ`-CP）準基を持つ位相空間）である。したがって `(X, τ)` は、`[L-0129]`(1) の条件 (i)(ii) を満たす減少推移的開近傍割当列 `{V_n}_{n ∈ ℕ}`、および `[L-0107]`(1) による閉集合からなる `σ`-CP 準基 `𝒬 = ⋃_{n ∈ ℕ} 𝒬_n` を持つ。
**Hypotheses**:
- `(X, τ)` は任意の `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）である。
**Unverified Premises**: 選択公理（`Classical.choice` / 可算選択公理：ステップ 3 における点列 `(y_m)_{m ∈ ℕ}` の選択、ステップ 4 における `[L-0025]`(a) の局所有限開精密化 `𝒪_m` と各 `O ∈ 𝒪'_m` の代表元 `y_O ∈ X` の選択、ならびに `[L-0007]`, `[L-0107]`, `[L-0129]` を経由）

## Proof
1. （(1) の証明：準備と開部分空間への帰着）：`M = ∅` なら `{∅}` が `1`-CP 開外開基ゆえ成立。以下 `M ≠ ∅` とし、`M` の `σ`-CP 閉近傍基を `ℬ = ⋃_{m ∈ ℕ} ℬ_m` とする（`1`-CP のときは `ℬ₀ := ℬ, ℬ_m := ∅` for `m ≥ 1`）。まず括弧内の特殊ケースを確認する：もし `E_{¬CP} ⊆ M` なら `E_{¬CP} ∖ M = ∅` ゆえ閉包も `∅` で条件が成り立つ；もし `E_{¬CP}` が閉離散集合（`[L-0002]` より `T₁` ゆえ任意の有限集合も閉離散）なら任意の部分集合 `S ⊆ E_{¬CP}` が `X` で閉集合（`z ∉ S` で `z ∉ E_{¬CP}` なら `X ∖ E_{¬CP} ∈ τ`、`z ∈ E_{¬CP} ∖ S` なら離散性より `O_z ∩ E_{¬CP} = {z}`）となり、`S := E_{¬CP} ∖ M` が閉ゆえ `cl_X(E_{¬CP} ∖ M) ∩ M = (E_{¬CP} ∖ M) ∩ M = ∅` を満たす。さて一般の仮定の下で `F_bad := cl_X(E_{¬CP} ∖ M)`、`U_good := X ∖ F_bad ∈ τ` とおくと `M ⊆ U_good` である。`F_bad = ∅` なら `V₀ := X`、`F_bad ≠ ∅` なら `[L-0013]` より `V₀ := H(M, F_bad) ∈ τ` とおけば、常に `M ⊆ V₀ ⊆ cl_X(V₀) ⊆ U_good` である。各 `m ∈ ℕ` で `ℬ~_m := {B ∈ ℬ_m : B ⊆ V₀}` とおけば、`ℬ~ := ⋃_{m ∈ ℕ} ℬ~_m` は依然として `M` の `σ`-CP（resp. `1`-CP）閉近傍基である。
2. （(1) の証明：開集合族 `𝒲_m` の構成）：`Y := U_good ∖ M ∈ τ` とおく。`M ≠ ∅` と `int_X(M) = ∅` より `V₀ ∖ M ≠ ∅` ゆえ `Y ≠ ∅` であり、すべての `p ∈ Y` は `X` において CP 開近傍基 `𝒰(p) ⊆ τ` を持つ（選択公理により各 `p ∈ Y` に 1 つ固定する）。`[L-0005]` より `(Y, τ_Y)` は `M₃` 空間であり、`[L-0004]`(1) と `B ⊆ V₀ ⊆ U_good` より `ℬ~_m|_Y := {B ∩ Y : B ∈ ℬ~_m} = {B ∖ M : B ∈ ℬ~_m}` は `Y` における閉集合の CP 族である。よって `[L-0073]` を `(Y, τ_Y)` と `ℬ~_m|_Y` に適用し、`Y` で閉離散な集合列 `{E_{m, n}}_{n ∈ ℕ}`（`E_m := ⋃_{n ∈ ℕ} E_{m, n} ⊆ Y`）であって全 `B ∈ ℬ~_m` で `cl_Y(B ∩ E_m) = B ∖ M` となるものをとる。各 `m, n ∈ ℕ` で `[L-0002]`（`T₁` 性）と `[L-0024]` を `(Y, τ_Y)` に適用し、`p ∈ V_{m, n}(p) ∈ τ_Y ⊆ τ`（`V_{m, n}(p) ⊆ Y`）を満たす `Y`-離散開族 `{V_{m, n}(p) : p ∈ E_{m, n}}` をとる。`[L-0007]` より `X` の閉層化写像 `G_X` を固定し、各 `m ∈ ℕ` に対し `𝒲_m ⊆ τ` を、ある `B ∈ ℬ~_m` と各 `n ∈ ℕ, p ∈ E_{m, n} ∩ B` に対する `U_{n, p} ∈ 𝒰(p)`（`U_{n, p} ⊆ V₀ ∩ G_X({p}, n) ∩ V_{m, n}(p)`）が存在して `W = ⋃_{n ∈ ℕ} ⋃_{p ∈ E_{m, n} ∩ B} U_{n, p}` と表される開集合 `W` 全体の族として定める（`B ∩ E_m = ∅` なら `W = ∅`）。すべての `W ∈ 𝒲_m` で `W ⊆ V₀ ∖ M ⊆ Y` であり、`cl_X(W) ⊇ cl_Y(B ∩ E_m) = B ∖ M`、かつ `M` の疎閉性と `M ⊆ int_X(B)` より `M ⊆ cl_X(int_X(B) ∖ M) ⊆ cl_X(B ∖ M) ⊆ cl_X(W)`、したがって `B ⊆ cl_X(W)` が常に成り立つ。
3. （(1) の証明：`𝒲_m` の CP 性）：任意の部分族 `𝒲' ⊆ 𝒲_m`（`𝒲' = ∅` なら自明；以下 `𝒲' ≠ ∅`）の各元 `W` に表現 `(B_W, {U_{W, n, p}})` を固定し、`x ∈ cl_X(⋃_{W ∈ 𝒲'} W)` をとる。もし `x ∈ F := ⋃_{W ∈ 𝒲'} B_W` ならある `W₀ ∈ 𝒲'` で `x ∈ B_{W₀} ⊆ cl_X(W₀)`。もし `x ∉ F` なら全 `W` で `W ⊆ V₀` より `x ∈ cl_X(V₀) ⊆ U_good` かつ `M ⊆ F` より `x ∉ M`、よって `x ∈ Y` である。閉集合 `F`（`ℬ~_m` の CP 性）と `x ∉ F` に `[L-0007]`(4) を適用し `x ∉ cl_X(⋃_{y ∈ F} G_X({y}, n₀))` なる `n₀ ∈ ℕ` をとれば、`[L-0007]`(1) より `n ≥ n₀` の部分は `x` の閉包から除かれ、有限和の閉包分配よりある `n < n₀` で `x ∈ cl_X(⋃_{p ∈ E_{m, n}} C_p)`（`C_p := ⋃ {U_{W, n, p} : W ∈ 𝒲', p ∈ E_{m, n} ∩ B_W} ⊆ V_{m, n}(p)`）となる。`x ∈ Y` かつ `{V_{m, n}(p) : p ∈ E_{m, n}}` は `Y` で離散開族ゆえ、ある `p₀ ∈ E_{m, n}` で `x ∈ cl_X(C_{p₀})` となり、`𝒰(p₀)` の CP 性よりある `W₁ ∈ 𝒲'` で `x ∈ cl_X(U_{W₁, n, p₀}) ⊆ cl_X(W₁)` となる。よって `𝒲_m` は `X` で CP 開族である。
4. （(1) の証明：開外開基の完成）：`𝒪_m := {int_X(cl_X(W)) : W ∈ 𝒲_m} ⊆ τ` とおく。`[L-0053]`(a) により各 `𝒪_m` は CP 開族であり、`M ⊆ int_X(B_W) ⊆ int_X(cl_X(W))` を満たす。任意の `O ∈ τ`（`M ⊆ O`）に対しある `m ∈ ℕ` と `B ∈ ℬ~_m` で `M ⊆ int_X(B) ⊆ B ⊆ O ∩ V₀` をとり（`1`-CP なら `m = 0`）、`O = X` なら `O₁ := V₀`、`O ⊊ X` なら `O₁ := H(B, X ∖ O) ∩ V₀ ∈ τ` とおいて各 `p ∈ E_{m, n} ∩ B` に `U_{n, p} ⊆ O₁ ∩ G_X({p}, n) ∩ V_{m, n}(p)` を選べば、`W ∈ 𝒲_m` に対し `U := int_X(cl_X(W)) ∈ 𝒪_m` が `M ⊆ U ⊆ cl_X(O₁) ⊆ O` を満たす。よって `⋃_{m ∈ ℕ} 𝒪_m` は `M` の `σ`-CP（`1`-CP なら `𝒪₀` が `1`-CP）開外開基である。
5. （(2) の証明）：`(X, τ)` を正規 `T₁` 空間、`M ⊆ X` を閉集合、`M ⊆ U₀ ∈ τ` で `U₀ ∖ M ⊆ X ∖ X'` とする（`X'` は孤立点集合 `I` の補集合ゆえ閉集合であり、`cl_X(X' ∖ M) ∩ M = ∅` なら `U₀ := X ∖ cl_X(X' ∖ M)` ととれる）。`M = ∅` なら `{∅}` が clopen `1`-CP 開外開基。`M ≠ ∅` のとき `X ∖ U₀ = ∅` なら `V := X`、`X ∖ U₀ ≠ ∅` なら正規性より `M ⊆ V ⊆ cl_X(V) ⊆ U₀` なる `V ∈ τ` をとり、`𝒪_M := {W ∩ V : W ∈ τ, M ⊆ W}` とおく。任意の `U ∈ 𝒪_M` に対し `cl_X(U) ∖ U ⊆ cl_X(V) ∖ M ⊆ U₀ ∖ M` ゆえ孤立性から `cl_X(U) ∖ U = ∅` となり clopen であり、任意の非空部分族 `𝒜' ⊆ 𝒪_M` の和も `𝒪_M` に属して clopen ゆえ `𝒪_M` は clopen `1`-CP 開外開基をなす。後半について：`Proj.IsM3(X)` で `X'` が閉離散ならば、`[L-0013]` より正規 `T₁` であり、任意の `p ∈ X` で `p ∉ X'` なら `{{p}}`、`p ∈ X'` なら `U₀ := X ∖ (X' ∖ {p}) ∈ τ` と前半（`M = {p}`）より clopen `1`-CP 開近傍基を持ち、`[L-0022]`(2)(3) より `Proj.IsM1(X)` である。なお非空かつ `X'` が閉離散・非可算・非第一可算点を含む実在例は、`[L-0077]`(3) の sequential fan `S_ω`（`M₃` 空間かつ `0` で非第一可算）と任意の非可算離散空間 `D` との非交和 `X := S_ω ⊔ D`（`S(U, n) := S_{S_ω}(U ∩ S_ω, n) ∪ (U ∩ D)` により `M₃` 空間であり、`X' = {0}` は 1 点閉離散部分空間）によって与えられる。
6. （(3) の証明）：`(X, τ)` が `M₂` 空間（または `[L-0146]` より `M₃` 空間）のとき、`[L-0127]`(1) より `M₃` 空間であり `[L-0035]` より `σ`-離散閉ネットワーク `𝒩` を持つ。仮定を満たす各 `N ∈ 𝒩` の疎閉境界 `M := Bd(N)`（`[L-0053]`(b)）は `[L-0129]`(2)(a) または `[L-0139]`(1)(a) より `σ`-CP 閉近傍基を持ち、(1) より `σ`-CP 開外開基を持つため、`[L-0139]`(1)(b) 後半により `Proj.IsM1(X)` である。とくに `E_{¬CP}` が閉離散（有限・高々 1 点を含む）のときは手順 1 の通り `cl_X(E_{¬CP} ∖ M) ∩ M = ∅` が自動成立し、`Proj.IsM1(X)` が成り立つ。
