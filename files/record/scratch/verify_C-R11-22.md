# Lemma Verification Input (mode: lemma)

- provisional_id: C-R11-22
- mode: lemma

## Statement
`(X, τ)` を任意の第一可算 `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3(X)`；とくに `[L-0146]` と `[L-0143]`(2) により任意の第一可算 `M₁` 空間または第一可算 `M₂` 空間と一致する）とし、`M ⊆ X` を任意の閉部分集合（非コンパクト・非疎閉・非 `σ`-離散を許す）とする。このとき：
1. `M` は `X` において `1`-CP 閉近傍基（したがって `[L-0105]` の単一の推移的開近傍割当 `W : X ∖ M → τ`）を持ち、さらに `[L-0054]` と `[L-0075]` により `X` において `1`-CP 開外開基を持つ。
2. とくに `M ≠ ∅` ならば、`[L-0146]`・`[L-0143]`(2) と `[L-0140]` により閉商空間 `X / M` は常に `Proj.IsM1(X / M)` かつ `Proj.IsM3(X / M)` を満たす（とくに `X = ℙ`（`[L-0039]`, `[L-0110]`(a), `[L-0100]`）上の非コンパクト・非 `σ`-離散閉集合 `M = {x ∈ ℙ : x(0) = 0}` や非疎閉集合 `M = ℙ` での閉商を含む）。

## Hypotheses
- `(X, τ)` は第一可算 `M₃` 空間であり、`M ⊆ X` は閉部分集合である（(2) ではさらに `M ≠ ∅`）。

## Unverified Premises Declared by Candidate
- 選択公理（`Classical.choice`：手順 2 の代表元 `y_O` の選択、ならびに依存補題経由）
- Baire の範疇定理（手順 4 における `ℙ` の具体例での `[L-0110]`(a) 経由）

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

### L-0039 (formal_status: 形式検証済み)
**Statement**: $\mathbb{P} := \mathbb{N}^{\mathbb{N}}$ を離散位相を持つ $\mathbb{N} = \{0, 1, 2, \dots\}$ の可算直積空間とし、有限列集合 $\mathbb{N}^{<\mathbb{N}} := \bigcup_{n \in \mathbb{N}} \mathbb{N}^n$（長さ $0$ の空列を $\langle\rangle$ と記す）の各元 $s \in \mathbb{N}^{<\mathbb{N}}$（長さ $|s| \in \mathbb{N}$）に対し基本円筒集合を $[s] := \{x \in \mathbb{P} : \forall i < |s|,\ x(i) = s(i)\}$（とくに $[\langle\rangle] = \mathbb{P}$）とおく。各 $x \in \mathbb{P}$ と $m \in \mathbb{N}$ に対し $x|_m := (x(0), \dots, x(m-1)) \in \mathbb{N}^m$（$x|_0 := \langle\rangle$）とおく。このとき以下が成り立つ：(1) 各 $[s]$（$s \in \mathbb{N}^{<\mathbb{N}}$）は $\mathbb{P}$ の clopen（開かつ閉）集合であり、$\{[s] : s \in \mathbb{N}^{<\mathbb{N}}\}$ は $\mathbb{P}$ の可算開基をなす。また任意の $s, t \in \mathbb{N}^{<\mathbb{N}}$ に対し $[s] \cap [t] \neq \emptyset$ ならば $|s| \le |t| \implies [t] \subseteq [s]$ かつ $|t| \le |s| \implies [s] \subseteq [t]$ が成り立つ；(2)（clopen 分離定理）$\mathbb{P}$ の任意の閉集合 $F$ と開集合 $W$ が $F \subseteq W$ を満たすならば、clopen 集合 $V \subseteq \mathbb{P}$ が存在して $F \subseteq V \subseteq W$ が成り立つ；(3)（コンパクト性特徴付け）部分集合 $K \subseteq \mathbb{P}$ がコンパクトであることと、$K$ が $\mathbb{P}$ の閉集合かつある $b \in \mathbb{N}^{\mathbb{N}}$ が存在して $K \subseteq K_b := \prod_{i \in \mathbb{N}} \{0, \dots, b(i)\}$ となることは同値である。
**Hypotheses**:
- $\mathbb{P} = \mathbb{N}^{\mathbb{N}}$ は離散空間 $\mathbb{N}$ の可算積位相空間である。

### L-0054 (formal_status: 形式検証済み)
**Statement**: 任意の第一可算位相空間 $(X, \tau)$（とくに任意の第一可算 $M_3$ 空間）において、すべての点 $x \in X$ は閉包保存（CP）な開近傍基 $\mathcal{U}_x \subseteq \tau$ を持つ。
**Hypotheses**:
- $(X, \tau)$ は第一可算な位相空間である。

### L-0075 (formal_status: 未着手)
**Statement**: $(X, \tau)$ をすべての点 $p \in X$ が CP 開近傍基 $\mathcal{U}(p) \subseteq \tau$（開集合の閉包保存族であり、各元が $p$ を含み任意の開集合 $O \ni p$ に対し $U \subseteq O$ となる元を含む族）を持つ $M_3$ 空間（`Proj.IsM3`）とし、$M \subseteq X$ を閉集合とする。閉集合 $M$ の（$\sigma$-）CP 閉近傍基とは（$\sigma$-）閉包保存な閉集合族 $\mathcal{B}$ で $\forall B \in \mathcal{B},\ M \subseteq \operatorname{int}(B)$ かつ $\forall O \in \tau,\ (M \subseteq O \implies \exists B \in \mathcal{B},\ B \subseteq O)$ を満たすものとし、（$\sigma$-）CP 開外開基とは（$\sigma$-）閉包保存な開集合族 $\mathcal{O} \subseteq \tau$ で $\forall U \in \mathcal{O},\ M \subseteq U$ かつ $\forall O \in \tau,\ (M \subseteq O \implies \exists U \in \mathcal{O},\ U \subseteq O)$ を満たすものとする。もし $M$ が CP 閉近傍基（resp. $\sigma$-CP 閉近傍基）$\mathcal{B}$ を持つならば、$M$ は CP 開外開基（resp. $\sigma$-CP 開外開基）を持つ。
**Hypotheses**:
- $(X, \tau)$ は全点 CP 開近傍基を持つ $M_3$ 空間であり、$M \subseteq X$ は CP 閉近傍基（または $\sigma$-CP 閉近傍基）を持つ閉集合である。

### L-0100 (formal_status: 未着手)
**Statement**: 任意の距離空間 $(X, d)$（台集合 $X$ は空集合でもよい）は `problem/SPEC.md` §2.6 の意味で $M_3$ 空間（`Proj.IsM3(X)`）である。
**Hypotheses**:
- $(X, d)$ は任意の距離空間（$X = \emptyset$ を含む）である。
**Unverified Premises**: problem/SPEC.md §2.6 および Proj.IsM3(X) の定義（本証明で示した T_1 性、および写像 S : τ_d × ℕ → τ_d に関する開性・被覆性 U = ⋃_n S(U, n)・閉包包含 ⋃_n cl(S(U, n)) = U・U に関する単調性が Proj.IsM3(X) を直接満たすこと；なお本構成では 1/(n+2) < 1/(n+1) より n に関する単調増大性 S(U, n) ⊆ S(U, n+1) も成り立つ）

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

### L-0110 (formal_status: 未着手)
**Statement**: $\mathbb{N} := \{0, 1, 2, \dots\}$、$\mathbb{P} := \mathbb{N}^{\mathbb{N}}$、$2^\omega := \{0, 1\}^{\mathbb{N}}$ とし、$X \in \{\mathbb{P}, 2^\omega\}$ には離散位相（$\mathbb{N}$ または $\{0, 1\}$ 上の離散位相）の可算直積位相を入れる。$X = \mathbb{P}$ に対して $\Sigma_X := \mathbb{N}$、$X = 2^\omega$ に対して $\Sigma_X := \{0, 1\}$ とおき、有限列集合 $\Sigma_X^{<\mathbb{N}} := \bigcup_{n \in \mathbb{N}} \Sigma_X^n$（長さ $|s| \in \mathbb{N}$、空列を $\langle\rangle$、連接を $s^\frown t$）の各元 $s \in \Sigma_X^{<\mathbb{N}}$ に対し基本円筒を $[s] := \{x \in X : \forall i < |s|,\ x(i) = s(i)\}$、各 $x \in X$ と $m \in \mathbb{N}$ に対し $x|_m := (x(0), \dots, x(m-1)) \in \Sigma_X^m$（$x|_0 := \langle\rangle$）と記す。また $X$ 上の関数 $d_X : X \times X \to \mathbb{R}$ を $d_X(x, x) := 0$、$x \neq y$ のとき $d_X(x, y) := 2^{-\min\{i \in \mathbb{N} : x(i) \neq y(i)\}}$ と定める。さらに $\mathcal{K}(X)$ を $X$ のコンパクト部分集合全体、$\mathcal{I}_{\mathrm{ctbl}}(X) := \{K \in \mathcal{K}(X) : K \text{ は高々可算}\}$、$Q_0 := \{s^\frown 0^\omega : s \in \mathbb{N}^{<\mathbb{N}}\} \subseteq \mathbb{P}$ とおく。$(X, \mathcal{K}, Q)$ を次の 4 組のいずれかとする：(1) $(\mathbb{P}, \mathcal{K}(\mathbb{P}), \mathbb{P})$（`[L-0047]`）；(2) $(\mathbb{P}, \mathcal{I}_{\mathrm{ctbl}}(\mathbb{P}), \mathbb{P})$（`[L-0048]`）；(3) $(2^\omega, \mathcal{I}_{\mathrm{ctbl}}(2^\omega), 2^\omega)$（`[L-0048]`）；(4) $(\mathbb{P}, \mathcal{K}_P, P)$（`[L-0049]`；ここで $P \subseteq \mathbb{P} \setminus Q_0$ は孤立点を持たない空でないコンパクト集合、$\mathcal{K}_P := \{K \in \mathcal{K}(\mathbb{P}) : K \cap P \text{ は高々可算}\}$）。このとき次が成り立つ：(a) $d_X$ は $X$ の直積位相を誘導する超距離であり、$Q$ は $d_X|_Q$ に関して空でない完備距離空間かつ孤立点を持たない。とくに $Q$ の任意の空でない開部分集合は $Q$ において非痩（non-meager）であり、かつ非可算である；(b) 任意の $L \in \mathcal{K}$ と任意の開集合 $U \subseteq X$（$U \cap Q \neq \emptyset$）に対して、ある基本円筒 $[s] \subseteq X$（$s \in \Sigma_X^{<\mathbb{N}}$）が存在して、$[s] \subseteq U$、$[s] \cap Q \neq \emptyset$、かつ $[s] \cap L = \emptyset$ を満たす。
**Hypotheses**:
- $(X, \mathcal{K}, Q)$ は (1)–(4) のいずれかである（(4) では $P \subseteq \mathbb{P} \setminus Q_0$ は孤立点を持たない空でないコンパクト集合）。
**Unverified Premises**: Baire の範疇定理（完備距離空間 (Q, d_X|_Q) が Baire 空間であること）; 選択公理（可算選択 / 従属選択 / Classical.choice：ステップ 3 における痩集合の可算疎集合列への分解、およびステップ 4 における点・基本円筒の選択）

### L-0130 (formal_status: 未着手)
**Statement**: $(X, \tau)$ を位相空間とし、$M \subseteq X$ を閉集合とする。(1) **（第一可算 $M_3$ 空間における単一の一様閉分離開近傍割当）**：$(X, \tau)$ が第一可算 $M_3$ 空間（各点 $x \in X$ が可算開近傍基を持つ `Proj.IsM3` 空間）であるならば、写像 $V : X \setminus M \to \tau$（すべての $z \in X \setminus M$ に対し $z \in V(z) \subseteq X \setminus M$）が存在して、任意の閉集合 $K \subseteq X \setminus M$ に対して $M \cap \overline{\bigcup_{z \in K} V(z)} = \emptyset$ が成り立つ。(2) **（$\sigma$-離散開補空間上での任意開近傍割当の推移的精密化）**：より一般に $(X, \tau)$ が任意の $M_3$ 空間（`Proj.IsM3`）であり、補空間 $Y := X \setminus M$ が $\sigma$-離散（すなわち $Y = \bigcup_{k \in \mathbb{N}} D_k$ で各 $D_k$ が部分空間位相 $\tau_Y$ において離散部分空間）であるとする。このとき任意の写像 $V : Y \to \tau$（すべての $z \in Y$ に対し $z \in V(z) \subseteq Y$）に対し、写像 $W : Y \to \tau$（すべての $z \in Y$ に対し $z \in W(z) \subseteq V(z)$）であって推移性 $\forall z, z' \in Y,\ (z' \in W(z) \implies W(z') \subseteq W(z))$ を満たすものが存在する。(3) **（第一可算 $M_3$＋$\sigma$-離散補空間での $1$-CP 閉近傍基・CP 開外開基）**：$(X, \tau)$ が第一可算 $M_3$ 空間であり、閉集合 $M \subseteq X$ の補空間 $X \setminus M$ が $\sigma$-離散であるならば、$M$ は `[L-0105]`(B) の単一の推移的開近傍割当 $W : X \setminus M \to \tau$ を持ち、したがって $M$ は $X$ で $1$-CP 閉近傍基および CP 開外開基を持つ。(4) **（一般 $M_3$ 空間でのコンパクト＋$\sigma$-離散補空間への適用）**：$(X, \tau)$ が任意の $M_3$ 空間（`Proj.IsM3`）であり、$M \subseteq X$ がコンパクト集合であって $X \setminus M$ が $\sigma$-離散であるならば、$M$ は `[L-0105]`(B) の推移的開近傍割当列 $\{W_N\}_{N \in \mathbb{N}}$ を持ち、したがって $M$ は $X$ で $\sigma$-CP 閉近傍基を持つ（さらに $(X, \tau)$ が全点 CP 開近傍基を持てば $\sigma$-CP 開外開基も持つ）。
**Hypotheses**:
- (1), (3) では $(X, \tau)$ は第一可算 $M_3$ 空間、$M \subseteq X$ は閉集合（(3) ではさらに $X \setminus M$ が $\sigma$-離散）；(2), (4) では $(X, \tau)$ は任意の $M_3$ 空間、$X \setminus M$ は $\sigma$-離散（(4) ではさらに $M$ はコンパクト）である。
**Unverified Premises**: 選択公理（可算選択・従属選択・Classical.choice：(2) における各段階 k ∈ ℕ での [L-0024] 適用列の帰納的構成、(4) における各 N ∈ ℕ の W_N の選択・各 p ∈ M の n(p) および T_2 分離近傍 U_y, V_y の選択、ならびに [L-0007], [L-0014], [L-0022], [L-0024], [L-0054], [L-0075], [L-0105] を経由）

### L-0140 (formal_status: 未着手)
**Statement**: `(Z, τ_Z)` を位相空間、`M ⊆ Z` を空でない閉集合（非コンパクトを許す）、`p_M ∉ Z ∖ M` を新しい点とし、台集合 `Y := (Z ∖ M) ∪ {p_M}` 上に全射 `q : Z → Y` を `q(z) := z`（`z ∈ Z ∖ M`）、`q(z) := p_M`（`z ∈ M`）で定め、商位相 `τ_Y := {W ⊆ Y : q^{-1}(W) ∈ τ_Z}` を入れる。このとき次が成り立つ：
1. （商写像の閉性と `M₃` 性の保存）：`q` は閉連続全射であり、任意の部分集合 `A ⊆ Z` に対し `cl_Y(q(A)) = q(cl_Z(A))` が成り立つ。さらに `(Z, τ_Z)` が `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）であるならば、商空間 `(Y, τ_Y)` も `M₃` 空間（`Proj.IsM3`）である。
2. （`M₁` 空間における外開基の商特徴付け）：`(Z, τ_Z)` が `M₁` 空間（`SPEC.md` §2.4 / `Proj.IsM1`）であるならば、次の 3 条件は同値である：(a) `M` は `(Z, τ_Z)` において `σ`-CP 開外開基を持つ；(b) 点 `p_M` は `(Y, τ_Y)` において `σ`-CP 開近傍基を持つ；(c) `(Y, τ_Y)` は `M₁` 空間（`Proj.IsM1`）である。さらに `(Z, τ_Z)` が全点 CP 開近傍基を持つ `M₁` 空間（とくに第一可算 `M₁` 空間）であるならば、`[L-0054]`、`[L-0106]`(2)、および `[L-0105]` により (a)–(c) は次の (d), (e) とも同値である：(d) `M` は `(Z, τ_Z)` において `σ`-CP 閉近傍基を持つ；(e) `Z ∖ M` 上に `[L-0105]`(B) の推移的開近傍割当列 `{W_n}_{n ∈ ℕ}` が存在する。
**Hypotheses**:
- `(Z, τ_Z)` は位相空間であり、`M ⊆ Z` は空でない閉集合である（(1) 後半では `Proj.IsM3(Z)`、(2) では `Proj.IsM1(Z)` および後半では全点 CP 開近傍基を仮定する）。
**Unverified Premises**: 選択公理（`Classical.choice`：(2) 後半の (d) `⇔` (e) で `[L-0105]` を経由）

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

## Proof
1. （退化ケースと `[L-0130]`(1) 割当）：`X = ∅` なら `M = ∅` で `{∅}` が `1`-CP 閉近傍基かつ `1`-CP 開外開基。`M = ∅`（`X ≠ ∅`）なら `{∅}` が `1`-CP 閉近傍基かつ `1`-CP 開外開基。`M = X ≠ ∅` なら `{X}` が `1`-CP 閉近傍基かつ `1`-CP 開外開基であり、`X / X` は一点離散空間ゆえ `Proj.IsM1 ∧ Proj.IsM3`。以下 `∅ ≠ M ⊊ X` とし、`Y := X ∖ M ∈ τ`（`Y ≠ ∅`）とおく。`[L-0130]`(1) により、写像 `V : Y → τ`（`∀ z ∈ Y, z ∈ V(z) ⊆ Y`）が存在して、任意の `X`-閉集合 `K ⊆ Y` に対し `M ∩ cl_X(⋃_{z ∈ K} V(z)) = ∅` が成り立つ。
2. （点有限開被覆による 3 重合成精密化）：`[L-0005]` より `(Y, τ_Y)` は `M₃` 空間（とくに `[L-0025]`(a) よりパラコンパクト）であり、`[L-0007]` より `Y` の閉層化写像 `G_Y` をとって `g_Y(m, y) := G_Y({y}, m) ∈ τ_Y` とおく（`[L-0034]`(3) より `∀ m, p ∈ g_Y(m, y_m) ⇒ y_m → p` in `Y`）。各 `m ∈ ℕ` に対し `A_m := {p ∈ Y : ∀ y ∈ Y, (p ∈ g_Y(m, y) ⇒ y ∈ V(p))}` とおくと、もし `p ∈ Y ∖ ⋃_{m ∈ ℕ} A_m` なら各 `m` で `p ∈ g_Y(m, y_m)` かつ `y_m ∉ V(p)` なる点列 `{y_m}_{m ∈ ℕ}` がとれ、`[L-0034]`(3) より `y_m → p` となり開近傍 `V(p) ∋ p` に矛盾する。よって `Y = ⋃_{m ∈ ℕ} A_m` である。各 `m ∈ ℕ` で `F_m := cl_Y(A_m)`、`H_m := ⋃_{j < m} F_j`（`H₀ := ∅`、`Y`-閉集合）とおき、開被覆 `{g_Y(m, y) ∩ V(y) : y ∈ Y}` の `Y` における局所有限開精密化 `𝒪_m ⊆ τ_Y` を `[L-0025]`(a) でとり、`𝒪'_m := 𝒪_m ∖ {∅}` の各元 `O ∈ 𝒪'_m` に `O ⊆ g_Y(m, y_O) ∩ V(y_O)` なる `y_O ∈ Y` を 1 つ固定する。そして `𝒯_m := {O ∖ H_m : O ∈ 𝒪'_m, O ∩ (F_m ∖ H_m) ≠ ∅} ⊆ τ_Y`、`𝒯 := ⋃_{m ∈ ℕ} 𝒯_m` とおくと、任意の `x ∈ Y` は最小添字 `m(x) := min {m ∈ ℕ : x ∈ F_m}` に対して `x ∈ F_{m(x)} ∖ H_{m(x)}` かつある `O ∈ 𝒪'_{m(x)}` で `x ∈ O ∖ H_{m(x)} ∈ 𝒯_{m(x)}` となり、また `m > m(x)` なら `x ∈ H_m` より `𝒯_m` に属さず `m ≤ m(x)` ごとに `𝒪'_m` が局所有限ゆえ `{T ∈ 𝒯 : x ∈ T}` は非空有限集合である。
3. （推移的割当 `W` と 3 回反復分離）：各 `x ∈ Y` に対し `W(x) := ⋂ {T ∈ 𝒯 : x ∈ T} ∈ τ_Y ⊆ τ` とおくと、`x ∈ W(x) ⊆ Y` かつ `x' ∈ W(x) ⇒ W(x') ⊆ W(x)`（推移性）を満たす。さらに任意の `x ∈ Y` と `w ∈ W(x)` に対し、`m := m(x)` と上の `O ∈ 𝒪'_m`（`x ∈ O ∖ H_m ∈ 𝒯`）をとれば `w ∈ O ⊆ g_Y(m, y_O) ∩ V(y_O) ⊆ V(y_O)` である。一方 `x ∈ F_m = cl_Y(A_m)` かつ `x ∈ O ∩ V(x) ∈ τ_Y` ゆえ、ある `p ∈ O ∩ V(x) ∩ A_m` が存在する。すると `p ∈ V(x)`、`p ∈ O ⊆ g_Y(m, y_O)` かつ `p ∈ A_m` より `y_O ∈ V(p)`、そして `w ∈ V(y_O)` である。したがって任意の `X`-閉集合 `K ⊆ Y`（`K = ∅` なら自明）に対し、`K₁ := cl_X(⋃_{x ∈ K} V(x))`、`K₂ := cl_X(⋃_{p ∈ K₁} V(p))`、`K₃ := cl_X(⋃_{y ∈ K₂} V(y))` を順にとれば、手順 1 の `V` の分離性質を 3 回適用することで `K₁, K₂, K₃` はいずれも `M` と交わらない（よって `Y` に含まれる）`X`-閉集合となり、`⋃_{x ∈ K} W(x) ⊆ K₃` から `M ∩ cl_X(⋃_{x ∈ K} W(x)) ⊆ M ∩ K₃ = ∅` を得る。
4. （(1), (2) の結論）：手順 3 と `[L-0105]` より `M` は `X` で `1`-CP 閉近傍基を持ち、`[L-0054]` と `[L-0075]` より `1`-CP 開外開基を持つ。また `[L-0146]` と `[L-0143]`(2) より `(X, τ)` は `M₁` 空間であるため、`M ≠ ∅` なら `[L-0140]`(1)(2) より `Proj.IsM1(X / M)` かつ `Proj.IsM3(X / M)` である（なお `[L-0039]`, `[L-0110]`(a), `[L-0100]` より `ℙ` は第一可算 `M₃` 空間であり、`[0] = {x ∈ ℙ : x(0) = 0}` は非コンパクト・非 `σ`-離散な閉集合、`ℙ` 自身は非疎閉集合の実例である）。
