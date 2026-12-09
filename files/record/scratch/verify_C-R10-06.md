# Lemma Verification Input (mode: lemma)

- provisional_id: C-R10-06
- mode: lemma

## Statement
`(X, τ)` を `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）とする。
1. （`1`-CP 閉近傍基の局所有限閉被覆保存則）：`{F_α : α ∈ A}` を `X` の局所有限な閉集合族（各 `F_α ⊆ X` は閉集合であり、任意の `z ∈ X` に対し `{α ∈ A : O_z ∩ F_α ≠ ∅}` が有限となる開近傍 `O_z ∈ τ` が存在する）とし、`M := ⋃_{α ∈ A} F_α` とおく（`M` は `X` の閉集合である）。もしすべての `α ∈ A` に対して `F_α` が `X` において `1`-CP 閉近傍基（`[L-0105]`）を持つならば、`M` も `X` において `1`-CP 閉近傍基（したがって `[L-0105]`(B) の単一の推移的開近傍割当 `W : X ∖ M → τ`）を持つ。
2. （`1`-CP 閉近傍基の閉可算和保存則および `σ`-CP 閉近傍基の有限和保存則）：(a) 閉集合 `M ⊆ X` が可算和 `M = ⋃_{n ∈ ℕ} F_n`（各 `F_n ⊆ X` は閉集合）として表され、すべての `n ∈ ℕ` について `F_n` が `X` において `1`-CP 閉近傍基を持つならば、`M` も `X` において `1`-CP 閉近傍基（したがって `[L-0105]`(B) の単一の推移的開近傍割当 `W : X ∖ M → τ`）を持つ；(b) 有限個の閉集合 `F₀, ..., F_{m-1} ⊆ X`（`m ≥ 1`）のそれぞれが `X` において `σ`-CP 閉近傍基を持つならば、`M := ⋃_{i=0}^{m-1} F_i` も `X` において `σ`-CP 閉近傍基（したがって `[L-0105]`(B) の推移的開近傍割当列 `{W_n}_{n ∈ ℕ}`）を持つ。
3. （第一可算 `M₃` 空間における非 `σ`-離散・非コンパクト境界への `M₁` 十分条件）：`(X, τ)` を第一可算 `M₃` 空間（より一般に、すべての点が CP 開近傍基を持つ `M₃` 空間）とする。このとき、次の条件 (i)–(iii) のいずれか 1 つを満たす任意の閉集合 `F ⊆ X`（および、そのような閉集合の可算和または局所有限和として表される任意の閉集合 `M ⊆ X`）は `X` において `1`-CP 閉近傍基（したがって `[L-0105]`(B) の単一の推移的開近傍割当）および CP 開外開基を持つ：
   - (i) `F` は `X` において可算な閉近傍基または可算な外開近傍基を持つ；
   - (ii) `F` は `σ`-離散な閉部分空間である；
   - (iii) `(X, τ)` が第一可算 `M₃` 空間であり、かつ `X ∖ F` が `σ`-離散部分空間である。
   したがって、もし `(X, τ)` のある `σ`-離散閉ネットワーク `𝒩 = ⋃_{r ∈ ℕ} 𝒩_r`（例えば `[L-0035]` で与えられるもの）のすべての元 `N ∈ 𝒩` について、その疎閉境界 `M_N := Bd_X(N) = N ∖ int_X(N)` が閉集合からなる可算和 `M_N = ⋃_{k ∈ ℕ} F_{N, k}`（あるいは局所有限閉集合族の和 `M_N = ⋃_{α ∈ A_N} F_{N, α}`）と表され、各成分 `F` が (i)–(iii) のいずれか 1 つを満たすならば（各 `N` の内部や異なる成分で互いに異なる条件を満たしてよい）、すべての `M_N` は `X` で `1`-CP 閉近傍基および CP 開外開基を持ち、よって `(X, τ)` は `M₁` 空間（`Proj.IsM1`）である。さらに各 `M_N` が有限個の閉集合 `F_{N, 0}, ..., F_{N, m_N - 1}` (`m_N ≥ 1`) の和であって各 `F_{N, i}` が上のように `1`-CP 閉近傍基を持つか、または `X` で `σ`-CP 閉近傍基を持つ（例えば `X` が `M₂` 空間で `F_{N, i}` がコンパクト集合である場合）ならば、各 `M_N` は `σ`-CP 閉近傍基および `σ`-CP 開外開基を持ち、やはり `(X, τ)` は `M₁` 空間である。

## Hypotheses
- `(X, τ)` は `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）であり、(1), (2), (3) のそれぞれの仮定を満たす。

## Unverified Premises Declared by Candidate
- 選択公理（`Classical.choice` / 可算選択・従属選択公理：ステップ 3 における各 `α ∈ A` の `B_α ∈ ℬ'_α` と表現 `{B_{C, α}}` の選択、ステップ 4 における各 `n ∈ ℕ` の `B_n` の選択、ならびに `[L-0025]`, `[L-0033]`, `[L-0054]`, `[L-0075]`, `[L-0105]`, `[L-0106]`, `[L-0129]`, `[L-0130]` を経由）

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

### L-0013 (formal_status: 検証済み)
**Statement**: 任意の $M_3$ 空間 $(X, \tau)$ は完全正規（すべての開集合が $F_\sigma$ 集合、すなわち閉集合の可算和であり、かつ正規空間）であり、さらに単調正規である。すなわち、互いに素な閉集合の組 $(A, B)$ に開集合 $H(A, B) \in \tau$ を割り当てる写像が存在して、(i) $A \subseteq H(A, B) \subseteq \overline{H(A, B)} \subseteq X \setminus B$、(ii) 閉集合の組 $(A, B), (A', B')$ が $A \cap B = \emptyset$, $A' \cap B' = \emptyset$, $A \subseteq A'$, $B' \subseteq B$ を満たせば $H(A, B) \subseteq H(A', B')$ が成り立つ。
**Hypotheses**:
- $(X, \tau)$ は $M_3$ 空間である（SPEC.md §2.6 / Proj.IsM3）。

### L-0022 (formal_status: 未着手)
**Statement**: 任意の $M_3$ 空間 $(X, \tau)$ について次が成り立つ：(1) $X$ が閉離散部分集合の可算和（$X = \bigcup_{k \in \mathbb{N}} F_k$、各 $F_k$ は閉集合かつ離散部分空間；同値に各 $\{\{y\} : y \in F_k\}$ が離散閉集合族）であることと、離散部分空間の可算和（$X = \bigcup_{k \in \mathbb{N}} D_k$、各 $D_k$ は離散部分空間、すなわち $\sigma$-離散）であることは同値である；(2) 孤立点全体の集合 $I := \{x \in X : \{x\} \in \tau\}$ は $\sigma$-閉離散集合である；(3) すべての点 $x \in X$ が閉包保存な開近傍基 $\mathcal{U}_x \subseteq \tau$ を持ち（特に $(X, \tau)$ が第一可算であり）、かつ $X$（あるいは非孤立点集合 $X \setminus I$）が $\sigma$-離散であるならば、$(X, \tau)$ は $M_1$ 空間である。
**Hypotheses**:
- $(X, \tau)$ は $M_3$ 空間（SPEC.md §2.6 / Proj.IsM3）である。

### L-0025 (formal_status: 未着手)
**Statement**: 任意の $M_3$ 空間 $(X, \tau)$ について次が成り立つ：(a)（パラコンパクト性）任意の開被覆 $\mathcal{W} \subseteq \tau$（$\bigcup \mathcal{W} = X$）は、局所有限な開精密化 $\mathcal{O} \subseteq \tau$（$\bigcup \mathcal{O} = X$、各 $O \in \mathcal{O}$ に対しある $W \in \mathcal{W}$ で $O \subseteq W$、かつ任意の $z \in X$ に対し有限個の $O \in \mathcal{O}$ としか交わらない開近傍 $Q_z \in \tau$ が存在）を持つ；(b)（局所有限開拡大）添字付けられた局所有限な部分集合族 $\{D_\alpha : \alpha \in A\}$（任意の $z \in X$ に対し $\{\alpha \in A : P_z \cap D_\alpha \neq \emptyset\}$ が有限となる開近傍 $P_z \in \tau$ が存在）に対し、局所有限な開集合族 $\{W_\alpha : \alpha \in A\}$ であってすべての $\alpha \in A$ で $D_\alpha \subseteq W_\alpha$ を満たすものが存在する。
**Hypotheses**:
- $(X, \tau)$ は $M_3$ 空間（SPEC.md §2.6 / Proj.IsM3）である。

### L-0033 (formal_status: 未着手)
**Statement**: 位相空間 $(X, \tau)$ の部分集合 $S \subseteq X$ の閉包保存（CP）外開基とは、CP 開族 $\mathcal{O}_S \subseteq \tau$ であって $\forall O \in \mathcal{O}_S,\ S \subseteq O$ かつ $\forall W \in \tau,\ (S \subseteq W \implies \exists O \in \mathcal{O}_S,\ S \subseteq O \subseteq W)$ を満たすものをいい、$\sigma$-CP 外開基とは CP 開族列 $\{\mathcal{O}_{S, m}\}_{m \in \mathbb{N}}$ の和 $\mathcal{O}_S = \bigcup_{m \in \mathbb{N}} \mathcal{O}_{S, m}$ が同様の 2 条件を満たすものをいう。このとき次が成り立つ：(1) $T_3$ 空間（$T_1$ かつ正則）$(X, \tau)$ が可算な閉ネットワーク $\mathcal{F} = \{F_n : n \in \mathbb{N}\}$（各 $F_n \subseteq X$ は閉集合であり、任意の $x \in X$ と $U \in \tau$（$x \in U$）に対しある $n \in \mathbb{N}$ で $x \in F_n \subseteq U$）を持ち、かつすべての $n \in \mathbb{N}$ で $F_n$ が CP 外開基 $\mathcal{O}_{F_n}$ を持つならば、$(X, \tau)$ は $M_1$ 空間（`Proj.IsM1`）である；(2) $M_3$ 空間（`Proj.IsM3`）$(X, \tau)$ が $\sigma$-局所有限（とくに $\sigma$-離散）な閉ネットワーク $\mathcal{N} = \bigcup_{n \in \mathbb{N}} \mathcal{N}_n$（各 $\mathcal{N}_n$ は局所有限な閉集合族）を持ち、かつすべての $D \in \mathcal{N}$ が $\sigma$-CP 外開基 $\mathcal{O}_D = \bigcup_{m \in \mathbb{N}} \mathcal{O}_{D, m}$ を持つならば、$(X, \tau)$ は $M_1$ 空間（`Proj.IsM1`）である。
**Hypotheses**:
- (1) $(X, \tau)$ は $T_3$ 空間であり、可算閉ネットワークの各元が CP 外開基を持つ。
- (2) $(X, \tau)$ は `Proj.IsM3` を満たす空間であり、$\sigma$-局所有限閉ネットワークの各元が $\sigma$-CP 外開基を持つ。

### L-0035 (formal_status: 未着手)
**Statement**: 任意の $M_3$ 空間 $(X, \tau)$（`Proj.IsM3`）は $\sigma$-離散な閉ネットワーク $\mathcal{N} = \bigcup_{r \in \mathbb{N}} \mathcal{N}_r$ を持つ。すなわち、各 $r \in \mathbb{N}$ に対して $\mathcal{N}_r$ は離散な閉集合族（各 $D \in \mathcal{N}_r$ は閉集合であり、任意の $z \in X$ に対し $\{D \in \mathcal{N}_r : O_z \cap D \neq \emptyset\}$ の濃度が $\le 1$ となる開近傍 $O_z \in \tau$ が存在する）であり、かつ任意の $p \in X$ と任意の開集合 $U \in \tau$（$p \in U$）に対してある $r \in \mathbb{N}$ と $D \in \mathcal{N}_r$ が存在して $p \in D \subseteq U$ を満たす。
**Hypotheses**:
- $(X, \tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）である。

### L-0053 (formal_status: 未着手)
**Statement**: $(X, \tau)$ を位相空間とし、部分集合 $S \subseteq X$ の閉包保存（CP）外開基とは CP 開族 $\mathcal{O}_S \subseteq \tau$ で $\forall O \in \mathcal{O}_S,\ S \subseteq O$ かつ $\forall W \in \tau,\ (S \subseteq W \implies \exists O \in \mathcal{O}_S,\ S \subseteq O \subseteq W)$ を満たすもの、$\sigma$-CP 外開基とは同様の 2 条件を満たす $\sigma$-CP 開族 $\mathcal{O}_S = \bigcup_{n \in \mathbb{N}} \mathcal{O}_{S, n}$ をいう。このとき次が成り立つ：(a) $\mathcal{W} \subseteq \mathcal{P}(X)$ が閉集合からなる CP 族であり、すべての $W \in \mathcal{W}$ が正則閉集合（$\overline{\operatorname{int}(W)} = W$）ならば、開集合族 $\{\operatorname{int}(W) : W \in \mathcal{W}\}$ は CP 開族である；(b) $H \subseteq X$ を閉集合とし、$M := \operatorname{Bd}(H) = H \setminus \operatorname{int}(H)$ とおく。このとき $M$ は疎閉集合（閉集合かつ $\operatorname{int}(M) = \emptyset$）であり、もし $M$ が CP 外開基（または $\sigma$-CP 外開基）を持つならば、$H$ も CP 外開基（または $\sigma$-CP 外開基）を持つ。
**Hypotheses**:
- $(X, \tau)$ は任意の位相空間である。

### L-0054 (formal_status: 形式検証済み)
**Statement**: 任意の第一可算位相空間 $(X, \tau)$（とくに任意の第一可算 $M_3$ 空間）において、すべての点 $x \in X$ は閉包保存（CP）な開近傍基 $\mathcal{U}_x \subseteq \tau$ を持つ。
**Hypotheses**:
- $(X, \tau)$ は第一可算な位相空間である。

### L-0075 (formal_status: 未着手)
**Statement**: $(X, \tau)$ をすべての点 $p \in X$ が CP 開近傍基 $\mathcal{U}(p) \subseteq \tau$（開集合の閉包保存族であり、各元が $p$ を含み任意の開集合 $O \ni p$ に対し $U \subseteq O$ となる元を含む族）を持つ $M_3$ 空間（`Proj.IsM3`）とし、$M \subseteq X$ を閉集合とする。閉集合 $M$ の（$\sigma$-）CP 閉近傍基とは（$\sigma$-）閉包保存な閉集合族 $\mathcal{B}$ で $\forall B \in \mathcal{B},\ M \subseteq \operatorname{int}(B)$ かつ $\forall O \in \tau,\ (M \subseteq O \implies \exists B \in \mathcal{B},\ B \subseteq O)$ を満たすものとし、（$\sigma$-）CP 開外開基とは（$\sigma$-）閉包保存な開集合族 $\mathcal{O} \subseteq \tau$ で $\forall U \in \mathcal{O},\ M \subseteq U$ かつ $\forall O \in \tau,\ (M \subseteq O \implies \exists U \in \mathcal{O},\ U \subseteq O)$ を満たすものとする。もし $M$ が CP 閉近傍基（resp. $\sigma$-CP 閉近傍基）$\mathcal{B}$ を持つならば、$M$ は CP 開外開基（resp. $\sigma$-CP 開外開基）を持つ。
**Hypotheses**:
- $(X, \tau)$ は全点 CP 開近傍基を持つ $M_3$ 空間であり、$M \subseteq X$ は CP 閉近傍基（または $\sigma$-CP 閉近傍基）を持つ閉集合である。

### L-0077 (formal_status: 未着手)
**Statement**: $\mathbb{N} := \{0, 1, 2, \dots\}$、$\mathbb{N}_{\ge 1} := \{1, 2, 3, \dots\}$ とし、$(X, \tau)$ を $M_3$ 空間（`Proj.IsM3`）、$G$ を `[L-0007]` の閉層化写像、$M \subseteq X$ を閉集合とする。このとき次が成り立つ：\n1. 各 $n \in \mathbb{N}$ に対し $\mathcal{F}_n$ が閉集合の CP 族であって $\forall F \in \mathcal{F}_n,\ F \subseteq G(M, n)$ を満たすならば、$\mathcal{B} := \left\{ M \cup \bigcup_{n \in \mathbb{N}} F_n \;\middle|\; \forall n \in \mathbb{N},\ F_n \in \mathcal{F}_n \right\}$ は閉集合の CP 族である。\n2. 単元閉集合 $M = \{p\}$（$p \in X$）に対して、各 $\mathcal{F}_n$ をある局所有限閉集合族 $\mathcal{K}_n$ の任意和族 $\mathcal{F}_n = \{\bigcup \mathcal{K}' : \mathcal{K}' \subseteq \mathcal{K}_n\}$ として構成し、さらに「$p$ の任意の開近傍 $O \in \tau$ に対し、ある $\{F_n \in \mathcal{F}_n\}_{n \in \mathbb{N}}$ が存在して $p \in \bigcup_{n \in \mathbb{N}} \operatorname{int}(F_n)$ かつ $\bigcup_{n \in \mathbb{N}} F_n \subseteq O$」を満たすと仮定すると、$p$ は $X$ において可算開近傍基を持たなければならない（すなわち第一可算点になる）。\n3. 特に sequential fan $S_\omega := \{0\} \cup (\mathbb{N} \times \mathbb{N}_{\ge 1})$（$\mathbb{N} \times \mathbb{N}_{\ge 1}$ の各点は孤立点、$0$ の基本開近傍は関数 $f : \mathbb{N} \to \mathbb{N}_{\ge 1}$ に対する $U(f) := \{0\} \cup \{(k, m) : m \ge f(k)\}$）は非第一可算点 $0$ を持つ $M_3$ 空間であり、$M = \{0\}$ に対して (2) の型の局所有限パーツ構成は不可能である。
**Hypotheses**:
- $(X, \tau)$ は $M_3$ 空間、$G$ は `[L-0007]` の閉層化写像、$M \subseteq X$ は閉集合である。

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

### L-0106 (formal_status: 未着手)
**Statement**: 1. $(X, \tau)$ を任意の $T_3$ 空間（`SPEC.md` §2.1：$T_1$ かつ正則）、$p \in X$ を任意の点とする。もし点 $p$ が閉包保存（CP）な開近傍基 $\mathcal{U}(p) \subseteq \tau$（開集合からなる CP 族で $\forall U \in \mathcal{U}(p),\ p \in U$ かつ $\forall O \in \tau,\ (p \in O \implies \exists U \in \mathcal{U}(p),\ U \subseteq O)$）を持つならば、$\mathcal{B}_p := \{\overline{U} : U \in \mathcal{U}(p)\}$ は $p$ の（各元が正則閉集合 $\overline{U} = \overline{\operatorname{int}(\overline{U})}$ である）$1$-CP 閉近傍基をなす。したがって特に、$X \setminus \{p\}$ 上の推移的開近傍割当 $W : X \setminus \{p\} \to \tau$（$z \in W(z) \subseteq X \setminus \{p\}$ かつ $z' \in W(z) \implies W(z') \subseteq W(z)$）が存在し、任意の閉集合 $K \subseteq X \setminus \{p\}$ に対して $p \notin \overline{\bigcup_{z \in K} W(z)}$ が成り立つ。対偶として、もし $X \setminus \{p\}$ 上の任意の推移的開近傍割当 $W : X \setminus \{p\} \to \tau$ に対してある閉集合 $K \subseteq X \setminus \{p\}$ が存在し $p \in \overline{\bigcup_{z \in K} W(z)}$ となるならば、$p$ は CP 開近傍基を持たない。
2. $(X, \tau)$ を任意の正規 $T_1$ 空間（特に `[L-0013]` より任意の $M_3$ 空間）、$M \subseteq X$ を任意の閉集合とする。もし $M$ が $\sigma$-CP 開外開基 $\mathcal{O} = \bigcup_{n \in \mathbb{N}} \mathcal{O}_n \subseteq \tau$（各 $\mathcal{O}_n$ は開集合の CP 族であり、$\forall O \in \mathcal{O},\ M \subseteq O$ かつ $\forall W \in \tau,\ (M \subseteq W \implies \exists O \in \mathcal{O},\ O \subseteq W)$）を持つならば、$M$ は $\sigma$-CP 閉近傍基を持つ。さらに、すべての点が CP 開近傍基を持つ $M_3$ 空間 $(X, \tau)$ においては、各閉集合 $M \subseteq X$ に対して次の 3 条件は同値である：(a) $M$ が $\sigma$-CP 開外開基を持つ；(b) $M$ が $\sigma$-CP 閉近傍基を持つ；(c) `[L-0105]`(B) の推移的開近傍割当列 $\{W_n\}_{n \in \mathbb{N}}$ が存在する。
3. **（`[L-0076]`(2) 一般障害判定定理）**：$(X, \tau)$ が $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）であって $M_1$ 空間（`SPEC.md` §2.4 / `Proj.IsM1`）でないならば、次の (i) または (ii) の少なくとも一方が成り立つ：
   - (i) ある点 $p \in X$ が存在し、$X \setminus \{p\}$ 上の任意の推移的開近傍割当 $W : X \setminus \{p\} \to \tau$（$z \in W(z) \subseteq X \setminus \{p\}$）に対してある閉集合 $K \subseteq X \setminus \{p\}$ が存在して $p \in \overline{\bigcup_{z \in K} W(z)}$ が成り立つ（特に点 $p$ は CP 開近傍基を持たず、点 $p$ において第一可算でない；したがって `[L-0054]` からも従う通り $(X, \tau)$ 全体も第一可算でない）；
   - (ii) `[L-0035]` の任意の $\sigma$-離散閉ネットワーク $\mathcal{N}$ に対し、ある元 $N \in \mathcal{N}$ の境界 $M := \operatorname{Bd}(N) = N \setminus \operatorname{int}(N)$（疎閉集合；$\operatorname{Bd}(N) = \emptyset$ となる元は `[L-0105]` より $1$-CP 閉近傍基を持つため $M \neq \emptyset$）が存在し、$X \setminus M$ 上の任意の推移的開近傍割当列 $\{W_n\}_{n \in \mathbb{N}}$（$z \in W_n(z) \subseteq X \setminus M$）に対してある閉集合 $K \subseteq X \setminus M$ が存在してすべての $n \in \mathbb{N}$ で $M \cap \overline{\bigcup_{z \in K} W_n(z)} \neq \emptyset$ が成り立つ。
**Hypotheses**:
- (1) では $(X, \tau)$ が $T_3$ 空間、$p \in X$；(2) では正規 $T_1$ 空間（後半では全点 CP 開近傍基を持つ $M_3$ 空間）、$M \subseteq X$ 閉集合；(3) では $(X, \tau)$ が $M_3$ 空間かつ非 $M_1$ 空間である。
**Unverified Premises**: [L-0105]（同一ラウンド R07 の未検証補題候補であり、台帳上の非形式検証済み・形式検証済み状態ではない）; 選択公理（Classical.choice：[L-0105] を経由）

### L-0129 (formal_status: 未着手)
**Statement**: $(X, \tau)$ を $T_3$ 空間（`SPEC.md` §2.1：$T_1$ かつ正則）とする。(1) **（推移的開近傍割当列による $M_2$ 性の特徴付け）**：$(X, \tau)$ が $M_2$ 空間（`SPEC.md` §2.5）であることと、各 $n \in \mathbb{N}$ と各 $z \in X$ に開近傍 $V_n(z) \in \tau$（$z \in V_n(z)$）を対応させる写像列 $\{V_n\}_{n \in \mathbb{N}}$ が存在して次の 2 条件を満たすことは同値である：(i) すべての $n \in \mathbb{N}$ とすべての $z, z' \in X$ に対し、$V_{n+1}(z) \subseteq V_n(z)$ かつ $\bigl(z' \in V_n(z) \implies V_n(z') \subseteq V_n(z)\bigr)$；(ii) 任意の閉集合 $K \subseteq X$ と任意の点 $p \in X \setminus K$ に対し、ある $n \in \mathbb{N}$ が存在して $p \notin \overline{\bigcup_{z \in K} V_n(z)}$ が成り立つ（$K = \emptyset$ のとき空集合和は $\emptyset$）。(2) **（$M_2$ 空間におけるコンパクト部分集合の `[L-0105]`(B) 割当列と $\sigma$-CP 閉近傍基・開外開基）**：$(X, \tau)$ が $M_2$ 空間であり、$M \subseteq X$ が任意のコンパクト部分集合であるならば、(a) $M$ は $X$ の閉集合であり、(1) の $\{V_n\}_{n \in \mathbb{N}}$ を用いて $W_n(z) := V_n(z) \cap (X \setminus M)$（$z \in X \setminus M$）と定めると、$\{W_n\}_{n \in \mathbb{N}}$ は `[L-0105]`(B) の条件（$z \in W_n(z) \subseteq X \setminus M$、推移性、および任意の閉集合 $K \subseteq X \setminus M$ に対する $\exists n \in \mathbb{N},\ M \cap \overline{\bigcup_{z \in K} W_n(z)} = \emptyset$）を満たす。したがって `[L-0105]` より $M$ は $X$ において $\sigma$-CP 閉近傍基を持つ；(b) さらに $(X, \tau)$ がすべての点で CP 開近傍基を持つ $M_3$ 空間（特に `[L-0054]` より任意の第一可算 $M_2 \land M_3$ 空間）であるならば、`[L-0075]`（または `[L-0106]`(2)）により $M$ は $X$ において $\sigma$-CP 開外開基を持つ。
**Hypotheses**:
- $(X, \tau)$ は $T_3$ 空間（(2) では $M_2$ 空間、さらに (2)(b) では全点 CP 開近傍基を持つ $M_3$ 空間）であり、(2) では $M \subseteq X$ はコンパクト部分集合である。
**Unverified Premises**: 選択公理（Classical.choice：ステップ 5 の代表閉集合 K_Q と点 z_Q の選択、ステップ 6 の開分離近傍 (U_y, V_y) と自然数 n(p) の選択、ならびに台帳補題 [L-0054], [L-0075], [L-0105], [L-0106], [L-0107] 経由）

### L-0130 (formal_status: 未着手)
**Statement**: $(X, \tau)$ を位相空間とし、$M \subseteq X$ を閉集合とする。(1) **（第一可算 $M_3$ 空間における単一の一様閉分離開近傍割当）**：$(X, \tau)$ が第一可算 $M_3$ 空間（各点 $x \in X$ が可算開近傍基を持つ `Proj.IsM3` 空間）であるならば、写像 $V : X \setminus M \to \tau$（すべての $z \in X \setminus M$ に対し $z \in V(z) \subseteq X \setminus M$）が存在して、任意の閉集合 $K \subseteq X \setminus M$ に対して $M \cap \overline{\bigcup_{z \in K} V(z)} = \emptyset$ が成り立つ。(2) **（$\sigma$-離散開補空間上での任意開近傍割当の推移的精密化）**：より一般に $(X, \tau)$ が任意の $M_3$ 空間（`Proj.IsM3`）であり、補空間 $Y := X \setminus M$ が $\sigma$-離散（すなわち $Y = \bigcup_{k \in \mathbb{N}} D_k$ で各 $D_k$ が部分空間位相 $\tau_Y$ において離散部分空間）であるとする。このとき任意の写像 $V : Y \to \tau$（すべての $z \in Y$ に対し $z \in V(z) \subseteq Y$）に対し、写像 $W : Y \to \tau$（すべての $z \in Y$ に対し $z \in W(z) \subseteq V(z)$）であって推移性 $\forall z, z' \in Y,\ (z' \in W(z) \implies W(z') \subseteq W(z))$ を満たすものが存在する。(3) **（第一可算 $M_3$＋$\sigma$-離散補空間での $1$-CP 閉近傍基・CP 開外開基）**：$(X, \tau)$ が第一可算 $M_3$ 空間であり、閉集合 $M \subseteq X$ の補空間 $X \setminus M$ が $\sigma$-離散であるならば、$M$ は `[L-0105]`(B) の単一の推移的開近傍割当 $W : X \setminus M \to \tau$ を持ち、したがって $M$ は $X$ で $1$-CP 閉近傍基および CP 開外開基を持つ。(4) **（一般 $M_3$ 空間でのコンパクト＋$\sigma$-離散補空間への適用）**：$(X, \tau)$ が任意の $M_3$ 空間（`Proj.IsM3`）であり、$M \subseteq X$ がコンパクト集合であって $X \setminus M$ が $\sigma$-離散であるならば、$M$ は `[L-0105]`(B) の推移的開近傍割当列 $\{W_N\}_{N \in \mathbb{N}}$ を持ち、したがって $M$ は $X$ で $\sigma$-CP 閉近傍基を持つ（さらに $(X, \tau)$ が全点 CP 開近傍基を持てば $\sigma$-CP 開外開基も持つ）。
**Hypotheses**:
- (1), (3) では $(X, \tau)$ は第一可算 $M_3$ 空間、$M \subseteq X$ は閉集合（(3) ではさらに $X \setminus M$ が $\sigma$-離散）；(2), (4) では $(X, \tau)$ は任意の $M_3$ 空間、$X \setminus M$ は $\sigma$-離散（(4) ではさらに $M$ はコンパクト）である。
**Unverified Premises**: 選択公理（可算選択・従属選択・Classical.choice：(2) における各段階 k ∈ ℕ での [L-0024] 適用列の帰納的構成、(4) における各 N ∈ ℕ の W_N の選択・各 p ∈ M の n(p) および T_2 分離近傍 U_y, V_y の選択、ならびに [L-0007], [L-0014], [L-0022], [L-0024], [L-0054], [L-0075], [L-0105] を経由）

## Proof
1. （(1) の証明）：まず任意の添字付き集合族 `{E_α : α ∈ A}` と局所有限開集合族 `{U_α : α ∈ A}`（各 `α ∈ A` で `E_α ⊆ U_α`）に対する和の閉包公式 `cl_X(⋃_{α ∈ A} E_α) = ⋃_{α ∈ A} cl_X(E_α)` を確認する（`A = ∅` なら空和 `∅` で成立）。実際、右辺 `⊆` 左辺は自明であり、逆に `z ∈ cl_X(⋃_{α ∈ A} E_α)` をとると局所有限性より `z` の開近傍 `Q_z ∈ τ` であって `A_z := {α ∈ A : Q_z ∩ U_α ≠ ∅}` が有限となるものが存在する。もし全 `α ∈ A_z` で `z ∉ cl_X(E_α)` ならば、開集合 `Q_z ∖ ⋃_{α ∈ A_z} cl_X(E_α)` は `z` を含み `⋃_{α ∈ A} E_α` と交わらず矛盾する（`A_z = ∅` でも `Q_z` 自体が交わらない）。よってある `α ∈ A_z` で `z ∈ cl_X(E_α)` である。とくに各 `F_α` が閉集合のとき `U_α = X` の代わりに `{F_α}` 自体の局所有限性から同じ議論で `cl_X(M) = ⋃_{α ∈ A} cl_X(F_α) = M` となり `M` は閉集合である。
2. `A = ∅` のときは `M = ∅` であり、`{∅}` が `1`-CP 閉近傍基であり、`[L-0105]` より単一の推移的開近傍割当 `W : X → τ`（具体的には `W(z) := X`、とくに `X = ∅` のときは空写像）を持つ。以下 `A ≠ ∅` とする。`[L-0025]`(b) を局所有限族 `{F_α : α ∈ A}` に適用し、局所有限な開集合族 `{U_α : α ∈ A} ⊆ τ` であってすべての `α ∈ A` で `F_α ⊆ U_α` を満たすものをとる。各 `α ∈ A` に対し `F_α` の `1`-CP 閉近傍基 `ℬ_α` をとり、`ℬ'_α := {B ∈ ℬ_α : B ⊆ U_α}` とおく。各 `ℬ'_α` は `F_α` の `1`-CP 閉近傍基である（任意の `O ∈ τ` で `F_α ⊆ O` ならば `F_α ⊆ O ∩ U_α ∈ τ` ゆえある `B ∈ ℬ_α` で `B ⊆ O ∩ U_α` すなわち `B ∈ ℬ'_α` かつ `B ⊆ O` となり、また `ℬ'_α ⊆ ℬ_α` は CP 閉族である）。
3. ここで `ℬ_M := {⋃_{α ∈ A} B_α | ∀ α ∈ A, B_α ∈ ℬ'_α}` と定義する。各元 `C = ⋃_{α ∈ A} B_α ∈ ℬ_M` について：`B_α ⊆ U_α` は閉集合であり `{U_α}` は局所有限ゆえステップ 1 から `cl_X(C) = ⋃_{α ∈ A} cl_X(B_α) = C` となり閉集合である；任意の `p ∈ M` に対しある `α ∈ A` で `p ∈ F_α ⊆ int_X(B_α) ⊆ int_X(C)` ゆえ `M ⊆ int_X(C)`；任意の `O ∈ τ`（`M ⊆ O`）に対し各 `α ∈ A` で `F_α ⊆ O` ゆえ選択公理により `B_α ∈ ℬ'_α`（`B_α ⊆ O`）を 1 つずつ選べば `C := ⋃_{α ∈ A} B_α ∈ ℬ_M` が `C ⊆ O` を満たす。さらに `1`-CP 性について、任意の部分族 `𝒜' ⊆ ℬ_M`（`𝒜' = ∅` なら自明）をとり、選択公理により各 `C ∈ 𝒜'` に `C = ⋃_{α ∈ A} B_{C, α}`（`B_{C, α} ∈ ℬ'_α`）を固定する。各 `α ∈ A` に対し `E_α := ⋃_{C ∈ 𝒜'} B_{C, α} ⊆ U_α` とおくと `⋃_{C ∈ 𝒜'} C = ⋃_{α ∈ A} E_α` であり、ステップ 1 と各 `ℬ'_α` の CP 性より `cl_X(⋃_{C ∈ 𝒜'} C) = cl_X(⋃_{α ∈ A} E_α) = ⋃_{α ∈ A} cl_X(E_α) = ⋃_{α ∈ A} ⋃_{C ∈ 𝒜'} cl_X(B_{C, α}) = ⋃_{C ∈ 𝒜'} ⋃_{α ∈ A} B_{C, α} = ⋃_{C ∈ 𝒜'} C = ⋃_{C ∈ 𝒜'} cl_X(C)` となる。ゆえに `ℬ_M` は `M` の `1`-CP 閉近傍基であり、`[L-0105]` より単一の推移的開近傍割当 `W` を持つ。
4. （(2)(a) の証明）：各 `n ∈ ℕ` に対し `F_n` の `1`-CP 閉近傍基を `ℬ_n` とし、`[L-0007]` の閉層化写像 `G` に対して `ℱ_n := {B ∈ ℬ_n : B ⊆ G(M, n)}` とおく（各 `F_n ⊆ M ⊆ G(M, n) ∈ τ` より、任意の `O ∈ τ`（`F_n ⊆ O`）に対し `B ∈ ℬ_n` を `B ⊆ O ∩ G(M, n)` となるよう選べるため `ℱ_n` も `F_n` の `1`-CP 閉近傍基であり、`∀ B ∈ ℱ_n, B ⊆ G(M, n)`）。`[L-0077]`(1) により `ℬ_M := {M ∪ ⋃_{n ∈ ℕ} B_n | ∀ n ∈ ℕ, B_n ∈ ℱ_n}` は閉集合の CP 族である。各元 `C = M ∪ ⋃_{n ∈ ℕ} B_n ∈ ℬ_M` について、任意の `p ∈ M` に対しある `n ∈ ℕ` で `p ∈ F_n ⊆ int_X(B_n) ⊆ int_X(C)` ゆえ `M ⊆ int_X(C)` である（`M = ∅` のときは `∅ ⊆ int_X(C)` で自明）。また任意の `O ∈ τ`（`M ⊆ O`）に対し各 `n ∈ ℕ` で `F_n ⊆ O` ゆえ選択公理により `B_n ∈ ℱ_n`（`B_n ⊆ O`）をとれば `M ∪ ⋃_{n ∈ ℕ} B_n ⊆ O` を満たす。よって `ℬ_M` は `M` の `1`-CP 閉近傍基であり、`[L-0105]` より単一の推移的開近傍割当 `W` を持つ。
5. （(2)(b) の証明）：各 `i ∈ {0, ..., m-1}` に対し `F_i` の `σ`-CP 閉近傍基 `ℬ_i = ⋃_{n ∈ ℕ} ℬ_{i, n}` をとる。各組 `n = (n₀, ..., n_{m-1}) ∈ ℕ^m` に対し `𝒞_n := {⋃_{i=0}^{m-1} B_i | ∀ i ∈ {0, ..., m-1}, B_i ∈ ℬ_{i, n_i}}` とおく。各元 `⋃_{i=0}^{m-1} B_i` は閉集合の有限和ゆえ閉集合であり、`M = ⋃_{i=0}^{m-1} F_i ⊆ ⋃_{i=0}^{m-1} int_X(B_i) ⊆ int_X(⋃_{i=0}^{m-1} B_i)` を満たす。また各 `𝒞_n` は CP 族である（任意の部分族 `𝒜' ⊆ 𝒞_n` を `𝒜' = ∅` のときは `cl_X(∅) = ∅` で自明として、非空のときは各 `C ∈ 𝒜'` に `C = ⋃_{i=0}^{m-1} B_{C, i}` を固定すれば、有限和と閉包の交換および各 `ℬ_{i, n_i}` の CP 性から `cl_X(⋃_{C ∈ 𝒜'} C) = ⋃_{i=0}^{m-1} cl_X(⋃_{C ∈ 𝒜'} B_{C, i}) = ⋃_{i=0}^{m-1} ⋃_{C ∈ 𝒜'} B_{C, i} = ⋃_{C ∈ 𝒜'} C = ⋃_{C ∈ 𝒜'} cl_X(C)`）。さらに任意の `O ∈ τ`（`M ⊆ O`）に対し各 `i` で `F_i ⊆ O` よりある `n_i ∈ ℕ` と `B_i ∈ ℬ_{i, n_i}`（`B_i ⊆ O`）がとれ、`⋃_{i=0}^{m-1} B_i ∈ 𝒞_n` かつ `⋃_{i=0}^{m-1} B_i ⊆ O` となる。`ℕ^m` は可算（全単射 `ψ : ℕ → ℕ^m` が存在）ゆえ `⋃_{k ∈ ℕ} 𝒞_{ψ(k)}` は `M` の `σ`-CP 閉近傍基をなし、`[L-0105]` より推移的開近傍割当列 `{W_n}_{n ∈ ℕ}` を持つ。
6. （(3) の証明）：まず `X = ∅` のときは空族で自明に `Proj.IsM1(X)` である（空の `F, M, M_N` も `{∅}` で自明に成立）。以下 `X ≠ ∅` とする。条件 (i)–(iii) のいずれかを満たす閉集合 `F ⊆ X` が `X` において `1`-CP 閉近傍基を持つことを確かめる：
   - (i) の場合：もし `F` が可算な外開近傍基 `{O_k : k ∈ ℕ}` を持つなら、各 `k ∈ ℕ` に対し閉近傍 `B_k`（`F ⊆ int_X(B_k) ⊆ B_k ⊆ O_k`）を `F = ∅` なら `B_k := ∅`、`O_k = X` なら `B_k := X`、`∅ ≠ F ⊊ O_k` なら `[L-0013]` により `B_k := cl_X(H(F, X ∖ O_k))` とおくことでとれるため、いずれの場合も `F` は可算な閉近傍基 `{B_k : k ∈ ℕ}` を持つ。そこで `C_n := ⋂_{j=0}^n B_j` とおくと、各 `C_n` は閉集合で `F ⊆ ⋂_{j=0}^n int_X(B_j) ⊆ int_X(C_n)` かつ `C_{n+1} ⊆ C_n` である。任意の非空部分族 `𝒜' ⊆ {C_n : n ∈ ℕ}` は最小添字 `n₀ := min {n ∈ ℕ : C_n ∈ 𝒜'}` に対し `⋃ 𝒜' = C_{n₀}` となり閉集合ゆえ（空族も自明）、`{C_n : n ∈ ℕ}` は `F` の `1`-CP 閉近傍基である。
   - (ii) の場合：`F = ∅` なら `{∅}` が `1`-CP 閉近傍基。`F ≠ ∅` なら、`[L-0005]` より `(F, τ_F)` は `M₃` 空間、`[L-0022]`(1) より `F = ⋃_{m ∈ ℕ} D_m`（各 `D_m` は `F` で閉、よって `F` が `X` で閉ゆえ `X` でも閉、かつ離散部分空間）。各 `m ∈ ℕ` に対し単元集合族 `{{x} : x ∈ D_m}` は `X` で離散閉集合族（`[L-0002]` より `{x}` は閉、`D_m` の離散性と閉性から任意点 `z ∈ X` に高々 1 元としか交わらない開近傍が存在）、とくに局所有限閉集合族である。また全点が CP 開近傍基を持つ（第一可算の場合は `[L-0054]`）ことと `[L-0106]`(1) により各 `{x}` は `X` で `1`-CP 閉近傍基を持つ。ゆえに (1) より各 `D_m` は `1`-CP 閉近傍基を持ち、さらに (2)(a) より `F = ⋃_{m ∈ ℕ} D_m` も `1`-CP 閉近傍基を持つ。
   - (iii) の場合：`[L-0130]`(3) より `F` は `X` で `1`-CP 閉近傍基を持つ。
   以上より、単一の `F` は `1`-CP 閉近傍基を持ち、(1) または (2)(a) によりその可算和・局所有限和となる閉集合 `M`（とくに各 `M_N`）も `1`-CP 閉近傍基（したがって `[L-0105]` より単一推移的開近傍割当）を持ち、`[L-0075]`（第一可算の場合は `[L-0054]` と合わせて）より CP 開外開基を持つ。後半の仮定では (2)(b) と `[L-0129]`(2)(a)（コンパクト成分の場合）により各 `M_N` が `σ`-CP 閉近傍基を持ち、`[L-0075]` より `σ`-CP 開外開基を持つ。いずれの場合も（`σ`-離散閉ネットワーク `𝒩` は仮定のもの、例えば `[L-0035]` で与えられるものをとる）`[L-0053]`(b) により各 `N ∈ 𝒩` が `σ`-CP 開外開基を持ち（`M_N = ∅` のときは `{N}` 自体が `1`-元 CP 開外開基）、`[L-0033]`(2) により `(X, τ)` は `M₁` 空間である。
