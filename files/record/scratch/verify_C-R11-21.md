# Lemma Verification Input (mode: lemma)

- provisional_id: C-R11-21
- mode: lemma

## Statement
`(X, τ)` を `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3(X)`）とし、`E_{¬CP} := {p ∈ X : p は X において CP 開近傍基を持たない}` とおく。
1. （局所高々可算コンパクト許容型・疎閉境界 `σ`-CP 開外開基変換定理）：`M ⊆ X` を疎閉集合（閉集合かつ `int_X(M) = ∅`）とし、`M` は `X` において `σ`-CP 閉近傍基を持つと仮定する（とくに `[L-0129]`(2)(a) および `[L-0146]` より `M` がコンパクトである場合は自動成立）。もし `M` を含む開集合 `U₀ ∈ τ` が存在して、閉集合 `K := cl_X((E_{¬CP} ∖ M) ∩ U₀)` が高々可算かつコンパクトであり（`cl_X(E_{¬CP} ∖ M) ∩ M = ∅` を仮定しない）、かつすべての `p ∈ K` が `X` において `σ`-CP 開近傍基を持つならば、`M` は `X` において `σ`-CP 開外開基を持つ。
2. （疎境界密度許容型・疎閉境界 `σ`-CP / `1`-CP 開外開基変換定理）：`M ⊆ X` を疎閉集合とし、`F_bad := cl_X(E_{¬CP} ∖ M)` が `X` で疎閉（`int_X(F_bad) = ∅`；したがって開集合 `Y := X ∖ (M ∪ F_bad)` は `X` で稠密）であるとする（`cl_X(E_{¬CP} ∖ M) ∩ M = ∅` を仮定しない）。もし `M` が `X` において `σ`-CP（resp. `1`-CP）閉近傍基 `ℬ = ⋃_{m ∈ ℕ} ℬ_m` であってすべての `B ∈ ℬ` につき `B ∩ (F_bad ∖ M) ⊆ cl_X(B ∩ Y)` を満たすものを持つならば、`M` は `X` において `σ`-CP（resp. `1`-CP）開外開基を持つ。
3. （非 `k_ω`・非可算 `σ`-離散閉特異点具体例および境界変換接続）：
   - **(3a)** 任意の非可算離散空間 `I` に対し、`X := (I × S_ω) ⊔ ℙ`（`[L-0077]`(3) の sequential fan `S_ω`、および `[L-0039]`・`[L-0110]`(a)・`[L-0100]` の `ℙ = ℕ^ℕ`）は非空・非 `k_ω` な `M₃` 空間であり、非可算離散閉部分集合 `E := I × {0}` の各点が clopen `σ`-CP 開近傍基を持ち `X ∖ E` が `M₁` であるため、`[C-R11-10]`(1) により `Proj.IsM1(X)` を満たす。
   - **(3b)** `[L-0035]` によるある `σ`-離散閉ネットワーク `𝒩 = ⋃_{r ∈ ℕ} 𝒩_r` のすべての元 `N ∈ 𝒩` の疎閉境界 `M := Bd_X(N)` が `[C-R11-19]`(1)・(2) または上記 (1) または (2) の条件を満たす（とくに全 `M` がコンパクトまたは `[L-0139]`(1)(a) を満たしかつ各 `M` 上で (1) または (2) を満たす）ならば、`Proj.IsM1(X)` である。

## Hypotheses
- `(X, τ)` は `Proj.IsM3(X)` を満たす（`X = ∅` を含む）。
- (1), (2), (3b) はそれぞれ上記の疎閉境界 `M`・ネットワーク `𝒩` に関する仮定を満たし、(3a) では `I` は任意の非可算離散空間である。

## Unverified Premises Declared by Candidate
- [C-R11-10]（同ラウンド暫定候補；未検証前提）
- [C-R11-19]（同ラウンド暫定候補；未検証前提）
- 選択公理（`Classical.choice`：各点の近傍基選択、各部分族の表現データ選択、および依存補題経由）
- Baire の範疇定理（手順 5 における非 `k_ω` 具体例 `ℙ` の非 `σ`-コンパクト性確認；`[L-0110]`(a) 経由）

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

### L-0021 (formal_status: 形式検証済み)
**Statement**: 台集合 $X$ が可算（有限または可算無限、すなわち単射 $f : X \to \mathbb{N}$ が存在）である任意の $M_3$ 空間 $(X, \tau)$ は、各元が clopen（開かつ閉）集合である $\sigma$-閉包保存開基 $\mathcal{B} = \bigcup_{n \in \mathbb{N}} \mathcal{B}_n$ を持ち、したがって $M_1$ 空間である。
**Hypotheses**:
- $(X, \tau)$ は台集合 $X$ が可算（単射 $f : X \to \mathbb{N}$ が存在）な $M_3$ 空間（SPEC.md §2.6 / Proj.IsM3）である。

### L-0024 (formal_status: 未着手)
**Statement**: 任意の $M_3$ 空間 $(X, \tau)$ は集団正規（collectionwise normal）である。すなわち、添字付けられた任意の離散閉集合族 $\{F_\alpha : \alpha \in A\}$（各 $F_\alpha$ は閉集合であり、任意の $z \in X$ に対し $\{\alpha \in A : O_z \cap F_\alpha \neq \emptyset\}$ の濃度が $\le 1$ となる開近傍 $O_z \in \tau$ が存在する）と、各 $\alpha \in A$ で $F_\alpha \subseteq W_\alpha$ を満たす開集合族 $\{W_\alpha : \alpha \in A\}$ が与えられたとき、添字付けられた離散開集合族 $\{U_\alpha : \alpha \in A\}$（各 $U_\alpha \in \tau$ であり、任意の $z \in X$ に対し $\{\alpha \in A : O'_z \cap U_\alpha \neq \emptyset\}$ の濃度が $\le 1$ となる開近傍 $O'_z \in \tau$ が存在する）であって、すべての $\alpha \in A$ で $F_\alpha \subseteq U_\alpha \subseteq W_\alpha$ を満たすものが存在する。
**Hypotheses**:
- $(X, \tau)$ は $M_3$ 空間（SPEC.md §2.6 / Proj.IsM3）である。
- $\{F_\alpha : \alpha \in A\}$ は離散閉集合族であり、各 $\alpha \in A$ で $F_\alpha \subseteq W_\alpha \in \tau$ である。

### L-0035 (formal_status: 未着手)
**Statement**: 任意の $M_3$ 空間 $(X, \tau)$（`Proj.IsM3`）は $\sigma$-離散な閉ネットワーク $\mathcal{N} = \bigcup_{r \in \mathbb{N}} \mathcal{N}_r$ を持つ。すなわち、各 $r \in \mathbb{N}$ に対して $\mathcal{N}_r$ は離散な閉集合族（各 $D \in \mathcal{N}_r$ は閉集合であり、任意の $z \in X$ に対し $\{D \in \mathcal{N}_r : O_z \cap D \neq \emptyset\}$ の濃度が $\le 1$ となる開近傍 $O_z \in \tau$ が存在する）であり、かつ任意の $p \in X$ と任意の開集合 $U \in \tau$（$p \in U$）に対してある $r \in \mathbb{N}$ と $D \in \mathcal{N}_r$ が存在して $p \in D \subseteq U$ を満たす。
**Hypotheses**:
- $(X, \tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）である。

### L-0039 (formal_status: 形式検証済み)
**Statement**: $\mathbb{P} := \mathbb{N}^{\mathbb{N}}$ を離散位相を持つ $\mathbb{N} = \{0, 1, 2, \dots\}$ の可算直積空間とし、有限列集合 $\mathbb{N}^{<\mathbb{N}} := \bigcup_{n \in \mathbb{N}} \mathbb{N}^n$（長さ $0$ の空列を $\langle\rangle$ と記す）の各元 $s \in \mathbb{N}^{<\mathbb{N}}$（長さ $|s| \in \mathbb{N}$）に対し基本円筒集合を $[s] := \{x \in \mathbb{P} : \forall i < |s|,\ x(i) = s(i)\}$（とくに $[\langle\rangle] = \mathbb{P}$）とおく。各 $x \in \mathbb{P}$ と $m \in \mathbb{N}$ に対し $x|_m := (x(0), \dots, x(m-1)) \in \mathbb{N}^m$（$x|_0 := \langle\rangle$）とおく。このとき以下が成り立つ：(1) 各 $[s]$（$s \in \mathbb{N}^{<\mathbb{N}}$）は $\mathbb{P}$ の clopen（開かつ閉）集合であり、$\{[s] : s \in \mathbb{N}^{<\mathbb{N}}\}$ は $\mathbb{P}$ の可算開基をなす。また任意の $s, t \in \mathbb{N}^{<\mathbb{N}}$ に対し $[s] \cap [t] \neq \emptyset$ ならば $|s| \le |t| \implies [t] \subseteq [s]$ かつ $|t| \le |s| \implies [s] \subseteq [t]$ が成り立つ；(2)（clopen 分離定理）$\mathbb{P}$ の任意の閉集合 $F$ と開集合 $W$ が $F \subseteq W$ を満たすならば、clopen 集合 $V \subseteq \mathbb{P}$ が存在して $F \subseteq V \subseteq W$ が成り立つ；(3)（コンパクト性特徴付け）部分集合 $K \subseteq \mathbb{P}$ がコンパクトであることと、$K$ が $\mathbb{P}$ の閉集合かつある $b \in \mathbb{N}^{\mathbb{N}}$ が存在して $K \subseteq K_b := \prod_{i \in \mathbb{N}} \{0, \dots, b(i)\}$ となることは同値である。
**Hypotheses**:
- $\mathbb{P} = \mathbb{N}^{\mathbb{N}}$ は離散空間 $\mathbb{N}$ の可算積位相空間である。

### L-0053 (formal_status: 未着手)
**Statement**: $(X, \tau)$ を位相空間とし、部分集合 $S \subseteq X$ の閉包保存（CP）外開基とは CP 開族 $\mathcal{O}_S \subseteq \tau$ で $\forall O \in \mathcal{O}_S,\ S \subseteq O$ かつ $\forall W \in \tau,\ (S \subseteq W \implies \exists O \in \mathcal{O}_S,\ S \subseteq O \subseteq W)$ を満たすもの、$\sigma$-CP 外開基とは同様の 2 条件を満たす $\sigma$-CP 開族 $\mathcal{O}_S = \bigcup_{n \in \mathbb{N}} \mathcal{O}_{S, n}$ をいう。このとき次が成り立つ：(a) $\mathcal{W} \subseteq \mathcal{P}(X)$ が閉集合からなる CP 族であり、すべての $W \in \mathcal{W}$ が正則閉集合（$\overline{\operatorname{int}(W)} = W$）ならば、開集合族 $\{\operatorname{int}(W) : W \in \mathcal{W}\}$ は CP 開族である；(b) $H \subseteq X$ を閉集合とし、$M := \operatorname{Bd}(H) = H \setminus \operatorname{int}(H)$ とおく。このとき $M$ は疎閉集合（閉集合かつ $\operatorname{int}(M) = \emptyset$）であり、もし $M$ が CP 外開基（または $\sigma$-CP 外開基）を持つならば、$H$ も CP 外開基（または $\sigma$-CP 外開基）を持つ。
**Hypotheses**:
- $(X, \tau)$ は任意の位相空間である。

### L-0054 (formal_status: 形式検証済み)
**Statement**: 任意の第一可算位相空間 $(X, \tau)$（とくに任意の第一可算 $M_3$ 空間）において、すべての点 $x \in X$ は閉包保存（CP）な開近傍基 $\mathcal{U}_x \subseteq \tau$ を持つ。
**Hypotheses**:
- $(X, \tau)$ は第一可算な位相空間である。

### L-0073 (formal_status: 未着手)
**Statement**: $(X, \tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）、$\mathcal{B} \subseteq \mathcal{P}(X)$ を閉集合の閉包保存（CP）族とする（$\mathbb{N} := \{0, 1, 2, \dots\}$）。このとき、各 $D_n \subseteq X$（$n \in \mathbb{N}$）が $X$ で閉集合かつ離散部分空間であるような集合列 $\{D_n\}_{n \in \mathbb{N}}$ が存在し、$D := \bigcup_{n \in \mathbb{N}} D_n$ は $X$ で稠密（$\overline{D} = X$）であり、かつすべての $B \in \mathcal{B}$ に対して $\overline{B \cap D} = B$ が成り立つ。
**Hypotheses**:
- $(X, \tau)$ は $M_3$ 空間（`Proj.IsM3`）であり、$\mathcal{B} \subseteq \mathcal{P}(X)$ は閉集合からなる閉包保存族である。

### L-0077 (formal_status: 未着手)
**Statement**: $\mathbb{N} := \{0, 1, 2, \dots\}$、$\mathbb{N}_{\ge 1} := \{1, 2, 3, \dots\}$ とし、$(X, \tau)$ を $M_3$ 空間（`Proj.IsM3`）、$G$ を `[L-0007]` の閉層化写像、$M \subseteq X$ を閉集合とする。このとき次が成り立つ：\n1. 各 $n \in \mathbb{N}$ に対し $\mathcal{F}_n$ が閉集合の CP 族であって $\forall F \in \mathcal{F}_n,\ F \subseteq G(M, n)$ を満たすならば、$\mathcal{B} := \left\{ M \cup \bigcup_{n \in \mathbb{N}} F_n \;\middle|\; \forall n \in \mathbb{N},\ F_n \in \mathcal{F}_n \right\}$ は閉集合の CP 族である。\n2. 単元閉集合 $M = \{p\}$（$p \in X$）に対して、各 $\mathcal{F}_n$ をある局所有限閉集合族 $\mathcal{K}_n$ の任意和族 $\mathcal{F}_n = \{\bigcup \mathcal{K}' : \mathcal{K}' \subseteq \mathcal{K}_n\}$ として構成し、さらに「$p$ の任意の開近傍 $O \in \tau$ に対し、ある $\{F_n \in \mathcal{F}_n\}_{n \in \mathbb{N}}$ が存在して $p \in \bigcup_{n \in \mathbb{N}} \operatorname{int}(F_n)$ かつ $\bigcup_{n \in \mathbb{N}} F_n \subseteq O$」を満たすと仮定すると、$p$ は $X$ において可算開近傍基を持たなければならない（すなわち第一可算点になる）。\n3. 特に sequential fan $S_\omega := \{0\} \cup (\mathbb{N} \times \mathbb{N}_{\ge 1})$（$\mathbb{N} \times \mathbb{N}_{\ge 1}$ の各点は孤立点、$0$ の基本開近傍は関数 $f : \mathbb{N} \to \mathbb{N}_{\ge 1}$ に対する $U(f) := \{0\} \cup \{(k, m) : m \ge f(k)\}$）は非第一可算点 $0$ を持つ $M_3$ 空間であり、$M = \{0\}$ に対して (2) の型の局所有限パーツ構成は不可能である。
**Hypotheses**:
- $(X, \tau)$ は $M_3$ 空間、$G$ は `[L-0007]` の閉層化写像、$M \subseteq X$ は閉集合である。

### L-0100 (formal_status: 未着手)
**Statement**: 任意の距離空間 $(X, d)$（台集合 $X$ は空集合でもよい）は `problem/SPEC.md` §2.6 の意味で $M_3$ 空間（`Proj.IsM3(X)`）である。
**Hypotheses**:
- $(X, d)$ は任意の距離空間（$X = \emptyset$ を含む）である。
**Unverified Premises**: problem/SPEC.md §2.6 および Proj.IsM3(X) の定義（本証明で示した T_1 性、および写像 S : τ_d × ℕ → τ_d に関する開性・被覆性 U = ⋃_n S(U, n)・閉包包含 ⋃_n cl(S(U, n)) = U・U に関する単調性が Proj.IsM3(X) を直接満たすこと；なお本構成では 1/(n+2) < 1/(n+1) より n に関する単調増大性 S(U, n) ⊆ S(U, n+1) も成り立つ）

### L-0110 (formal_status: 未着手)
**Statement**: $\mathbb{N} := \{0, 1, 2, \dots\}$、$\mathbb{P} := \mathbb{N}^{\mathbb{N}}$、$2^\omega := \{0, 1\}^{\mathbb{N}}$ とし、$X \in \{\mathbb{P}, 2^\omega\}$ には離散位相（$\mathbb{N}$ または $\{0, 1\}$ 上の離散位相）の可算直積位相を入れる。$X = \mathbb{P}$ に対して $\Sigma_X := \mathbb{N}$、$X = 2^\omega$ に対して $\Sigma_X := \{0, 1\}$ とおき、有限列集合 $\Sigma_X^{<\mathbb{N}} := \bigcup_{n \in \mathbb{N}} \Sigma_X^n$（長さ $|s| \in \mathbb{N}$、空列を $\langle\rangle$、連接を $s^\frown t$）の各元 $s \in \Sigma_X^{<\mathbb{N}}$ に対し基本円筒を $[s] := \{x \in X : \forall i < |s|,\ x(i) = s(i)\}$、各 $x \in X$ と $m \in \mathbb{N}$ に対し $x|_m := (x(0), \dots, x(m-1)) \in \Sigma_X^m$（$x|_0 := \langle\rangle$）と記す。また $X$ 上の関数 $d_X : X \times X \to \mathbb{R}$ を $d_X(x, x) := 0$、$x \neq y$ のとき $d_X(x, y) := 2^{-\min\{i \in \mathbb{N} : x(i) \neq y(i)\}}$ と定める。さらに $\mathcal{K}(X)$ を $X$ のコンパクト部分集合全体、$\mathcal{I}_{\mathrm{ctbl}}(X) := \{K \in \mathcal{K}(X) : K \text{ は高々可算}\}$、$Q_0 := \{s^\frown 0^\omega : s \in \mathbb{N}^{<\mathbb{N}}\} \subseteq \mathbb{P}$ とおく。$(X, \mathcal{K}, Q)$ を次の 4 組のいずれかとする：(1) $(\mathbb{P}, \mathcal{K}(\mathbb{P}), \mathbb{P})$（`[L-0047]`）；(2) $(\mathbb{P}, \mathcal{I}_{\mathrm{ctbl}}(\mathbb{P}), \mathbb{P})$（`[L-0048]`）；(3) $(2^\omega, \mathcal{I}_{\mathrm{ctbl}}(2^\omega), 2^\omega)$（`[L-0048]`）；(4) $(\mathbb{P}, \mathcal{K}_P, P)$（`[L-0049]`；ここで $P \subseteq \mathbb{P} \setminus Q_0$ は孤立点を持たない空でないコンパクト集合、$\mathcal{K}_P := \{K \in \mathcal{K}(\mathbb{P}) : K \cap P \text{ は高々可算}\}$）。このとき次が成り立つ：(a) $d_X$ は $X$ の直積位相を誘導する超距離であり、$Q$ は $d_X|_Q$ に関して空でない完備距離空間かつ孤立点を持たない。とくに $Q$ の任意の空でない開部分集合は $Q$ において非痩（non-meager）であり、かつ非可算である；(b) 任意の $L \in \mathcal{K}$ と任意の開集合 $U \subseteq X$（$U \cap Q \neq \emptyset$）に対して、ある基本円筒 $[s] \subseteq X$（$s \in \Sigma_X^{<\mathbb{N}}$）が存在して、$[s] \subseteq U$、$[s] \cap Q \neq \emptyset$、かつ $[s] \cap L = \emptyset$ を満たす。
**Hypotheses**:
- $(X, \mathcal{K}, Q)$ は (1)–(4) のいずれかである（(4) では $P \subseteq \mathbb{P} \setminus Q_0$ は孤立点を持たない空でないコンパクト集合）。
**Unverified Premises**: Baire の範疇定理（完備距離空間 (Q, d_X|_Q) が Baire 空間であること）; 選択公理（可算選択 / 従属選択 / Classical.choice：ステップ 3 における痩集合の可算疎集合列への分解、およびステップ 4 における点・基本円筒の選択）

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

### L-0143 (formal_status: 未着手)
**Statement**: 1. （全点 CP 開近傍基を持つ `M₂` 空間の `M₁` 性）：`(X, τ)` を、すべての点 `p ∈ X` が閉包保存（CP）な開近傍基 `𝒰(p) ⊆ τ`（開集合の CP 族であり、`∀ U ∈ 𝒰(p), p ∈ U` かつ `∀ O ∈ τ, (p ∈ O ⇒ ∃ U ∈ 𝒰(p), U ⊆ O)` を満たす族；とくに `[L-0054]` より任意の第一可算空間で成立）を持つ `M₂` 空間（`SPEC.md` §2.5）とする。このとき `(X, τ)` は `M₁` 空間（`SPEC.md` §2.4 / `Proj.IsM1`）であり、かつ正則閉集合（`W = cl_X(int_X(W))`）からなる `σ`-CP 準基を持つ。
2. （第一可算 `M₁`／`M₂` 空間の遺伝的 `M₁` 性と第一可算 `M₃` での `M₁ ⇔ M₂`）：`(X, τ)` が第一可算 `M₂` 空間（とくに第一可算 `M₁` 空間）であるならば、任意の部分集合 `Y ⊆ X`（部分空間位相 `τ_Y := {U ∩ Y : U ∈ τ}` を備える）も第一可算 `M₂` 空間かつ `M₁` 空間である。とくに、第一可算 `M₃` 空間 `(X, τ)` が `M₁` 空間であることと `M₂` 空間であることは同値であり、さらに孤立点補空間（`Z ∖ F` の全点が `Z` で孤立）を持つ任意の第一可算 `M₂` 空間 `(Z, τ_Z)` と任意の閉部分集合 `F ⊆ Z` に対し、`(F, τ_F)` は `M₁` 空間であり `(Z, τ_Z)` は `[L-0027]` の境界保存条件 `cl_Z(C) ∩ F ⊆ cl_F(C ∩ F)`（すべての `C ∈ 𝒞` について）を満たす `σ`-CP 開基 `𝒞` を持つ。
3. （可算閉特異点集合への拡張）：`(X, τ)` を `M₂` 空間、`E ⊆ X` を高々可算な閉集合とする。もし `X ∖ E` のすべての点 `x ∈ X ∖ E` が `X` において CP 開近傍基を持ち（とくに `X ∖ E` の全点で第一可算であり）、かつ各 `p ∈ E` が `X` において `σ`-CP 開近傍基を持つならば、`(X, τ)` は `M₁` 空間である。（より一般に、`M₃` 空間 `(X, τ)` の閉集合 `E ⊆ X` に対し、開部分空間 `(X ∖ E, τ_{X ∖ E})` が `M₁` 空間であるならば、`X` における `σ`-CP 開族 `𝒪_ext ⊆ τ` が存在して、任意の `x ∈ X ∖ E` と任意の `W ∈ τ`（`x ∈ W`）に対し `x ∈ B ⊆ W` を満たす `B ∈ 𝒪_ext` が存在する。）
**Hypotheses**:
- (1) では `(X, τ)` は全点が CP 開近傍基を持つ `M₂` 空間である。
- (2) では `(X, τ)` は第一可算 `M₂` 空間（または第一可算 `M₁`／`M₃` 空間）であり、`Y ⊆ X` は任意の部分集合（後半では孤立点補空間を持つ第一可算 `M₂` 空間 `Z` と閉集合 `F ⊆ Z`）である。
- (3) では `(X, τ)` は `M₂` 空間かつ `E ⊆ X` は高々可算閉集合で `X ∖ E` の全点が CP 開近傍基・`E` の各点が `σ`-CP 開近傍基を持つ（一般形では `M₃` 空間、閉集合 `E ⊆ X`、`X ∖ E` が `M₁`）。
**Unverified Premises**: 選択公理（`Classical.choice` / 可算選択公理：ステップ 3 における各 `n ∈ ℕ` ごとの開 CP 族 `𝒪_n` の選択、ならびに `[L-0007]`, `[L-0054]`, `[L-0074]`, `[L-0126]` 等を経由）

### L-0146 (formal_status: 未着手)
**Statement**: 任意の `M₃` 空間 `(X, τ)`（`SPEC.md` §2.6 / `Proj.IsM3`）は `M₂` 空間（`SPEC.md` §2.5：`T₃` 空間（`T₁` かつ正則）であり、`σ`-閉包保存（`σ`-CP）準基を持つ位相空間）である。したがって `(X, τ)` は、`[L-0129]`(1) の条件 (i)(ii) を満たす減少推移的開近傍割当列 `{V_n}_{n ∈ ℕ}`、および `[L-0107]`(1) による閉集合からなる `σ`-CP 準基 `𝒬 = ⋃_{n ∈ ℕ} 𝒬_n` を持つ。
**Hypotheses**:
- `(X, τ)` は任意の `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）である。
**Unverified Premises**: 選択公理（`Classical.choice` / 可算選択公理：ステップ 3 における点列 `(y_m)_{m ∈ ℕ}` の選択、ステップ 4 における `[L-0025]`(a) の局所有限開精密化 `𝒪_m` と各 `O ∈ 𝒪'_m` の代表元 `y_O ∈ X` の選択、ならびに `[L-0007]`, `[L-0107]`, `[L-0129]` を経由）

### C-R11-10 (intra-round candidate; provisional)
**Statement**: `(X, τ)` を `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）、`E ⊆ X` を閉集合（非可算・非コンパクト・非閉離散を許す；具体例として、非可算離散空間 `D` と `[L-0018]` の Arens 空間 `S₂` の直積 `X := S₂ × D` における閉集合 `E := ({∞} ∪ {x_i : i ∈ ℕ}) × D` が挙げられる）とする。開部分空間 `(X ∖ E, τ_{X ∖ E})` が `M₁` 空間であるとする（とくに `X ∖ E` のすべての点が `X` において CP 開近傍基を持つならば、この条件は自動的に成り立つ）。このとき、次の (1)–(3) のいずれか 1 つが成り立てば `(X, τ)` は `M₁` 空間（`Proj.IsM1`）である：
1. （局所 `σ`-離散閉特異点集合）：`E` が `X` において局所 `σ`-離散（すなわち任意の `p ∈ E` に対し `p ∈ U_p ∈ τ` が存在し `U_p ∩ E` が `X` の離散部分空間の可算和となる；したがってとくに `E` は `X` 内の閉離散部分集合の可算和であり、逆に `E` が `σ`-離散閉集合である場合を含む）であり、かつすべての `p ∈ E` が `X` において `σ`-CP 開近傍基（`[C-R11-09]`(3)）を持つ。
2. （`X` で `σ`-CP 開外開基を持つ `σ`-局所有限閉ネットワーク付き閉特異点集合）：`(E, τ_E)` が `σ`-局所有限（とくに `σ`-離散）な閉ネットワーク `ℳ = ⋃_{r ∈ ℕ} ℳ_r`（各 `ℳ_r` は `E` で局所有限な閉集合族であり、任意の `p ∈ W ∈ τ_E` に対しある `r ∈ ℕ` と `D ∈ ℳ_r` で `p ∈ D ⊆ W` が成り立つ）を持ち、かつすべての `D ∈ ℳ` が `X` において `σ`-CP 開外開基（すなわち各 `𝒪_{D, m} ⊆ τ` が CP 開族であるような和 `𝒪_D = ⋃_{m ∈ ℕ} 𝒪_{D, m}` であって、`∀ U ∈ 𝒪_D, D ⊆ U` かつ `∀ W ∈ τ, (D ⊆ W ⇒ ∃ U ∈ 𝒪_D, U ⊆ W)` を満たす族）を持つ（とくに `(E, τ_E)` が可算な閉ネットワークを持ち、その各元が `X` で `σ`-CP 開外開基を持つ場合を含む）。
3. （可算または局所有限な閉分解）：`E` が閉集合の可算和 `E = ⋃_{n ∈ ℕ} E_n` または局所有限な閉集合族の和 `E = ⋃_{α ∈ A} E_α` として表され、各成分 `E_n`（resp. `E_α`）が (1) または (2) を満たすか、あるいはより一般に各成分に対して `X` の `σ`-CP 開族 `𝒪_n ⊆ τ`（resp. `𝒪_α ⊆ τ`）が存在して当該成分のすべての点における `X` での開近傍基を与える（すなわち任意の `p ∈ E_n` と `W ∈ τ`（`p ∈ W`）に対し `p ∈ U ⊆ W` を満たす `U ∈ 𝒪_n` が存在する）。
**Hypotheses**:
- `(X, τ)` は `M₃` 空間、`E ⊆ X` は閉集合、`(X ∖ E, τ_{X ∖ E})` は `M₁` 空間である。
- (1), (2), (3) のいずれか 1 つが成り立つ。
**Unverified Premises**: 選択公理（`Classical.choice` / 可算選択公理：ステップ 3–6 における代表元・近傍基・開族の選択、および `[L-0022]`, `[L-0023]`, `[L-0024]`, `[L-0025]`, `[L-0107]`, `[L-0143]`, `[L-0146]` を経由）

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
1. （(1) の証明：局所化と `F_bad` の閉層化切り分け）：`X = ∅` または `M = ∅` のときは `{∅}` が `1`-CP 開外開基となり成立。以下 `X ≠ ∅` かつ `M ≠ ∅` とする。（`M` がコンパクトなら `[L-0146]` と `[L-0129]`(2)(a) より以下の `ℬ` が存在する。）`M` の `σ`-CP 閉近傍基 `ℬ = ⋃_{m ∈ ℕ} ℬ_m` をとる。仮定の開集合 `U₀ ⊇ M` に対し、`U₀ = X` なら `V₀ := V₁ := X` とおき、`U₀ ⊊ X` なら `[L-0013]` の単調正規作用素 `H` により `V₀ := H(M, X ∖ U₀) ∈ τ`（`M ⊆ V₀ ⊆ cl_X(V₀) ⊆ U₀`）および `V₁ := H(M, X ∖ V₀) ∈ τ`（`M ⊆ V₁ ⊆ cl_X(V₁) ⊆ V₀`）とおく。`F_bad := cl_X(E_{¬CP} ∖ M)`、`F_loc := F_bad ∩ cl_X(V₁)` とおく。`(E_{¬CP} ∖ M) ∖ U₀ ⊆ X ∖ U₀` の閉包は `X ∖ U₀` に含まれ `cl_X(V₁) ⊆ U₀` と交わらないため、`F_loc ⊆ K = cl_X((E_{¬CP} ∖ M) ∩ U₀)` であり、閉部分集合として高々可算かつコンパクトである（空集合も許す）。各 `m ∈ ℕ` に対し `ℬ~_m := {B ∈ ℬ_m : B ⊆ V₁}` とおけば、`ℬ~ := ⋃_{m ∈ ℕ} ℬ~_m` は依然として `M` の `σ`-CP 閉近傍基である。
2. （(1) の証明：`U_k` 切り分けによる良い部分 `W^{good}` と悪い部分 `W^{bad}` の定義）：`U_good := X ∖ F_bad ∈ τ`、`Y := U_good ∖ M ∈ τ` とおく。各 `p ∈ Y` に対し `X` における CP 開近傍基 `𝒰(p) ⊆ τ` を選択公理で 1 つ固定し、また各 `q ∈ F_loc ⊆ K` に対し `X` における `σ`-CP 開近傍基 `𝒰^{bad}(q) = ⋃_{l ∈ ℕ} 𝒰^{bad}_{q, l} ⊆ τ` を 1 つ固定する（`F_loc = ∅` のときは空写像）。もし `Y ≠ ∅` ならば、`[L-0005]` と `[L-0004]`(1) より `(Y, τ_Y)` は `M₃` 空間かつ各 `ℬ~_m|_Y := {B ∩ Y : B ∈ ℬ~_m}` は `Y` の閉 CP 族（`B ⊆ V₁ ⇒ B ∩ Y = B ∖ (M ∪ F_bad)` は `Y` で閉）ゆえ、`[L-0073]` により `Y` で閉離散な集合列 `{E^{good}_{m, n}}_{n ∈ ℕ}`（`E^{good}_m := ⋃_{n ∈ ℕ} E^{good}_{m, n} ⊆ Y`）で全 `B ∈ ℬ~_m` につき `cl_Y(B ∩ E^{good}_m) = B ∩ Y` となるものをとり、`[L-0002]` と `[L-0024]` より各 `m, n ∈ ℕ` で `Y`-離散開族 `{V_{m, n}(p) : p ∈ E^{good}_{m, n}}`（`p ∈ V_{m, n}(p) ∈ τ_Y ⊆ τ`）をとる（`Y = ∅` なら全 `m, n` で `E^{good}_{m, n} := ∅` とする）。ここで `[L-0007]` の閉層化写像 `G_X` を固定し、各 `k ∈ ℕ` に対し開集合 `U_k` を、`F_bad = ∅` なら `U_k := X`、`F_bad ≠ ∅` なら `U_k := X ∖ cl_X(G_X(F_bad, k)) ∈ τ` と定める。このとき常に `cl_X(U_k) ⊆ U_good` かつ `⋃_{k ∈ ℕ} U_k = U_good` である（`F_bad ≠ ∅` のとき `U_k ⊆ X ∖ cl_X(G_X(F_bad, k))` の補集合の開集合 `G_X(F_bad, k)` は `U_k` と素ゆえ `cl_X(U_k) ⊆ X ∖ G_X(F_bad, k) ⊆ U_good`、また `[L-0007]`(3) より `⋃_k U_k = X ∖ F_bad = U_good`）。全単射 `φ : ℕ → ℕ × ℕ` を固定し、各 `r ∈ ℕ`（`φ(r) = (n, k)`）に対し `E_{m, r} := E^{good}_{m, n} ∩ U_k ⊆ Y ∩ U_k` および `V'_{m, r}(p) := V_{m, n}(p) ∩ U_k ∈ τ`（`p ∈ E_{m, r}`）とおけば、`⋃_{r ∈ ℕ} E_{m, r} = E^{good}_m` かつ `{V'_{m, r}(p) : p ∈ E_{m, r}}` は `Y` で離散開族である。次に `F_loc` の高々可算な有限部分集合 `S = {q₁, ..., q_s} ⊆ F_loc`（`s ∈ ℕ`、相異なる点；`s = 0` のときは `S = ∅`、`l_vec = ⟨⟩`）および層番号タプル `l_vec = (l₁, ..., l_s) ∈ ℕ^s` の組 `(S, l_vec)` 全体の集合 `Λ` を考える（`F_loc` が高々可算ゆえ `Λ` も高々可算）。各 `(m, S, l_vec) ∈ ℕ × Λ` に対し、開集合族 `𝒲_{m, S, l_vec} ⊆ τ` を、ある `B ∈ ℬ~_m`、各 `r ∈ ℕ, p ∈ E_{m, r} ∩ B` の `U_{r, p} ∈ 𝒰(p)`（`U_{r, p} ⊆ V₁ ∩ G_X({p}, r) ∩ V'_{m, r}(p)`）、および各 `i ∈ {1, ..., s}` の `U^{bad}_i ∈ 𝒰^{bad}_{q_i, l_i}`（`U^{bad}_i ⊆ V₁`）が存在し `B ∩ F_loc ⊆ ⋃_{i=1}^s U^{bad}_i`（`S = ∅` なら `B ∩ F_loc = ∅`）を満たすときの和 `W = W^{good} ∪ W^{bad}`（`W^{good} := ⋃_{r ∈ ℕ} ⋃_{p ∈ E_{m, r} ∩ B} U_{r, p}`, `W^{bad} := ⋃_{i=1}^s U^{bad}_i`, `s = 0` なら `W^{bad} = ∅`）全体の族と定める。
3. （(1) の証明：`cl_X(W) ⊇ B` と CP 性および開外開基の完成）：まず任意の `W ∈ 𝒲_{m, S, l_vec}` と表現データ `B` に対し `B ⊆ cl_X(W)` が成り立つ：実際 `B ⊆ V₁` ゆえ `B = (B ∩ Y) ∪ (B ∩ F_loc) ∪ (B ∩ M)` であり、(i) `B ∩ Y = cl_Y(B ∩ E^{good}_m) ⊆ cl_X(W^{good}) ⊆ cl_X(W)`、(ii) `B ∩ F_loc ⊆ W^{bad} ⊆ cl_X(W)`、(iii) 任意の `z ∈ M ⊆ int_X(B)` とその任意の開近傍 `O_z ∈ τ` に対し、`M` の疎閉性より `(int_X(B) ∩ O_z) ∖ M ≠ ∅` であり、この空でない開集合は `Y ∪ F_loc`（`B ⊆ V₁` のため `F_bad ∩ B = F_loc ∩ B`）に含まれるため `O_z` は `B ∩ Y` または `B ∩ F_loc` のいずれかと必ず交わり、よって `z ∈ cl_X(B ∩ (Y ∪ F_loc)) ⊆ cl_X(W)` となる。次に `𝒲_{m, S, l_vec}` の CP 性を示す：任意の部分族 `𝒲' ⊆ 𝒲_{m, S, l_vec}`（`𝒲' = ∅` なら自明；以下 `𝒲' ≠ ∅`）と各 `W ∈ 𝒲'` の表現 `(B_W, W^{good}_W, W^{bad}_W, {U_{W, r, p}}, {U^{bad}_{W, i}})` を固定し、`x ∈ cl_X(⋃_{W ∈ 𝒲'} W) = cl_X(⋃_{W ∈ 𝒲'} W^{good}_W) ∪ cl_X(⋃_{W ∈ 𝒲'} W^{bad}_W)` をとる。もし `x ∈ cl_X(⋃_{W ∈ 𝒲'} W^{bad}_W)` ならば（`S ≠ ∅`）、有限和と閉包の交換および各 `𝒰^{bad}_{q_i, l_i}` の CP 性より、ある `i ∈ {1, ..., s}` と `W₀ ∈ 𝒲'` で `x ∈ cl_X(U^{bad}_{W₀, i}) ⊆ cl_X(W₀)` となる。もし `x ∈ cl_X(⋃_{W ∈ 𝒲'} W^{good}_W)` ならば：(a) `x ∈ F := ⋃_{W ∈ 𝒲'} B_W` ならある `W₀ ∈ 𝒲'` で `x ∈ B_{W₀} ⊆ cl_X(W₀)`；(b) `x ∉ F` なら `M ⊆ F` より `x ∉ M` であり、閉集合 `F`（`ℬ~_m` の CP 性）に `[L-0007]`(4) を適用し `x ∉ cl_X(⋃_{y ∈ F} G_X({y}, r₀))` なる `r₀ ∈ ℕ` をとれば、`r ≥ r₀` の部分は閉包から除かれ、有限和の閉包分配よりある `r < r₀`（`φ(r) = (n, k)`）で `x ∈ cl_X(⋃_{p ∈ E_{m, r}} C_p)`（`C_p := ⋃ {U_{W, r, p} : W ∈ 𝒲', p ∈ E_{m, r} ∩ B_W} ⊆ V'_{m, r}(p) ⊆ U_k`）となる。ゆえに `x ∈ cl_X(U_k) ⊆ U_good` かつ `x ∉ M`、すなわち `x ∈ Y` となり、`{V'_{m, r}(p) : p ∈ E_{m, r}}` の `Y` での離散性と `𝒰(p₀)` の CP 性からある `W₁ ∈ 𝒲'` で `x ∈ cl_X(W₁)` となる。したがって各 `𝒲_{m, S, l_vec}` は `X` で CP 開族であり、`[L-0053]`(a) より `𝒪_{m, S, l_vec} := {int_X(cl_X(W)) : W ∈ 𝒲_{m, S, l_vec}} ⊆ τ` も CP 開族である。最後に任意の `O ∈ τ`（`M ⊆ O`）に対し、ある `m ∈ ℕ` と `B ∈ ℬ~_m` で `M ⊆ int_X(B) ⊆ B ⊆ O ∩ V₁` をとり、`O = X` なら `O₁ := V₁`、`O ⊊ X` なら `O₁ := H(B, X ∖ O) ∩ V₁`（`B ⊆ O₁ ⊆ cl_X(O₁) ⊆ O`）とおく。`B ∩ F_loc` はコンパクト集合ゆえ、各 `q ∈ B ∩ F_loc` に `q ∈ U_q ∈ 𝒰^{bad}_{q, l(q)}`（`U_q ⊆ O₁`）を選ぶと有限部分被覆 `B ∩ F_loc ⊆ ⋃_{i=1}^s U_{q_i}` がとれ（`B ∩ F_loc = ∅` なら `S = ∅`）、各 `p ∈ E_{m, r} ∩ B` に `U_{r, p} ⊆ O₁ ∩ G_X({p}, r) ∩ V'_{m, r}(p)` をとれば `W ∈ 𝒲_{m, S, l_vec}` が `M ⊆ int_X(B) ⊆ int_X(cl_X(W)) ⊆ cl_X(O₁) ⊆ O` を満たす。`ℕ × Λ` は高々可算ゆえ `⋃_{(m, S, l_vec)} 𝒪_{m, S, l_vec}` は `M` の `σ`-CP 開外開基である。
4. （(2) の証明）：`M = ∅` なら `{∅}` で成立（以下 `M ≠ ∅`）。`F_bad` と `M` がともに疎閉集合であるため `M ∪ F_bad` も疎閉集合である（もし `U ⊆ M ∪ F_bad` が開集合なら `U ∖ M ⊆ F_bad` も開ゆえ `F_bad` の疎性から `U ∖ M = ∅`、よって `U ⊆ M` ゆえ `M` の疎性から `U = ∅`）。したがって開集合 `Y := X ∖ (M ∪ F_bad)` は `X` で稠密である。仮定の `σ`-CP（resp. `1`-CP）閉近傍基 `ℬ = ⋃_{m ∈ ℕ} ℬ_m`（`1`-CP なら `m = 0` のみ非空）に対し、各 `B ∈ ℬ_m` で `int_X(B) ⊆ cl_X(int_X(B) ∩ Y) ⊆ cl_X(B ∩ Y)` かつ仮定より `B ∩ (F_bad ∖ M) ⊆ cl_X(B ∩ Y)` ゆえ、`B = (B ∩ Y) ∪ (B ∩ M) ∪ (B ∩ (F_bad ∖ M)) ⊆ cl_X(B ∩ Y) ⊆ B`、すなわち `cl_X(B ∩ Y) = B` が成り立つ。手順 2–3 において `V₁ := X, F_loc := ∅, S = ∅, W^{bad} := ∅` として全く同様に `U_k` 切り分け（`E_{m, r} = E^{good}_{m, n} ∩ U_k`）により開集合族 `𝒲_m := {W^{good}_B : B ∈ ℬ_m}` を作れば、`B = cl_X(B ∩ Y) = cl_X(B ∩ E^{good}_m) ⊆ cl_X(W^{good}_B)` が成立するため、場合 3a も場合 3b（`x ∈ cl_X(U_k) ∖ M ⊆ Y`）もそのまま通り、`𝒪_m := {int_X(cl_X(W)) : W ∈ 𝒲_m}` が `M` の `σ`-CP（`1`-CP のときは `𝒪₀` が `1`-CP）開外開基をなす。
5. （(3a), (3b) の証明）：(3a)：任意の非可算離散空間 `I` に対し `X := (I × S_ω) ⊔ ℙ` とおく。`S_ω` は `[L-0077]`(3) より `M₃` 空間かつ可算、`ℙ = ℕ^ℕ` は `[L-0039]`・`[L-0110]`(a)・`[L-0100]` より第一可算 `M₃` 空間であるため、`X` は非空な `M₃` 空間である（各 clopen 成分 `{i} × S_ω` と `ℙ` の層化写像の和で層化される）。`E := I × {0}` は `X` の非可算離散閉集合であり、`X ∖ E = (I × (ℕ × ℕ_{≥ 1})) ⊔ ℙ` は離散開部分空間 `I × (ℕ × ℕ_{≥ 1})` と距離空間 `ℙ`（`[L-0146]`・`[L-0054]`・`[L-0143]`(1) より `M₁`）の非交和ゆえ `M₁` 空間である。また `S_ω` は可算 `M₃` 空間ゆえ `[L-0021]` により clopen `σ`-CP 開基 `𝒞 = ⋃_{k ∈ ℕ} 𝒞_k` を持ち、各 `(i, 0) ∈ E` は `⋃_{k ∈ ℕ} {{i} × C : C ∈ 𝒞_k, 0 ∈ C}` を clopen `σ`-CP 開近傍基として持つ。さらに `E` は離散（とくに `σ`-離散、したがって `U_p := X` により局所 `σ`-離散）であるから、`[C-R11-10]`(1) により `Proj.IsM1(X)` が成り立つ。また閉集合 `ℙ ⊆ X` は `[L-0039]`(3) と `[L-0110]`(a)（Baire の範疇定理）よりいかなるコンパクト部分集合も疎閉（内点空）であるため可算個のコンパクト集合の和で覆えず（非 `σ`-コンパクト）、よって `X` も非 `k_ω` 空間である。(3b)：`[L-0146]` より `(X, τ)` は `M₂` 空間ゆえ `[L-0139]`(1)(b) 後半および `[C-R11-19]`(1)(2)・(1)・(2) より `Proj.IsM1(X)` である。
