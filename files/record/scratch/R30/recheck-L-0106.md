# 再判定する補題 L-0106（証明全文）

# L-0106

- **仮ID**: C-R07-20
- **出典**: R07-P4/D-L2（ラウンド R07）
- **状態**: 非形式検証済み（形式状態: 未着手）
- **検証判定**: 前提つき合格（confidence: 0.9）
- **難易度見積もり**: M

## 主張
1. $(X, \tau)$ を任意の $T_3$ 空間（`SPEC.md` §2.1：$T_1$ かつ正則）、$p \in X$ を任意の点とする。もし点 $p$ が閉包保存（CP）な開近傍基 $\mathcal{U}(p) \subseteq \tau$（開集合からなる CP 族で $\forall U \in \mathcal{U}(p),\ p \in U$ かつ $\forall O \in \tau,\ (p \in O \implies \exists U \in \mathcal{U}(p),\ U \subseteq O)$）を持つならば、$\mathcal{B}_p := \{\overline{U} : U \in \mathcal{U}(p)\}$ は $p$ の（各元が正則閉集合 $\overline{U} = \overline{\operatorname{int}(\overline{U})}$ である）$1$-CP 閉近傍基をなす。したがって特に、$X \setminus \{p\}$ 上の推移的開近傍割当 $W : X \setminus \{p\} \to \tau$（$z \in W(z) \subseteq X \setminus \{p\}$ かつ $z' \in W(z) \implies W(z') \subseteq W(z)$）が存在し、任意の閉集合 $K \subseteq X \setminus \{p\}$ に対して $p \notin \overline{\bigcup_{z \in K} W(z)}$ が成り立つ。対偶として、もし $X \setminus \{p\}$ 上の任意の推移的開近傍割当 $W : X \setminus \{p\} \to \tau$ に対してある閉集合 $K \subseteq X \setminus \{p\}$ が存在し $p \in \overline{\bigcup_{z \in K} W(z)}$ となるならば、$p$ は CP 開近傍基を持たない。
2. $(X, \tau)$ を任意の正規 $T_1$ 空間（特に `[L-0013]` より任意の $M_3$ 空間）、$M \subseteq X$ を任意の閉集合とする。もし $M$ が $\sigma$-CP 開外開基 $\mathcal{O} = \bigcup_{n \in \mathbb{N}} \mathcal{O}_n \subseteq \tau$（各 $\mathcal{O}_n$ は開集合の CP 族であり、$\forall O \in \mathcal{O},\ M \subseteq O$ かつ $\forall W \in \tau,\ (M \subseteq W \implies \exists O \in \mathcal{O},\ O \subseteq W)$）を持つならば、$M$ は $\sigma$-CP 閉近傍基を持つ。さらに、すべての点が CP 開近傍基を持つ $M_3$ 空間 $(X, \tau)$ においては、各閉集合 $M \subseteq X$ に対して次の 3 条件は同値である：(a) $M$ が $\sigma$-CP 開外開基を持つ；(b) $M$ が $\sigma$-CP 閉近傍基を持つ；(c) `[L-0105]`(B) の推移的開近傍割当列 $\{W_n\}_{n \in \mathbb{N}}$ が存在する。
3. **（`[L-0076]`(2) 一般障害判定定理）**：$(X, \tau)$ が $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）であって $M_1$ 空間（`SPEC.md` §2.4 / `Proj.IsM1`）でないならば、次の (i) または (ii) の少なくとも一方が成り立つ：
   - (i) ある点 $p \in X$ が存在し、$X \setminus \{p\}$ 上の任意の推移的開近傍割当 $W : X \setminus \{p\} \to \tau$（$z \in W(z) \subseteq X \setminus \{p\}$）に対してある閉集合 $K \subseteq X \setminus \{p\}$ が存在して $p \in \overline{\bigcup_{z \in K} W(z)}$ が成り立つ（特に点 $p$ は CP 開近傍基を持たず、点 $p$ において第一可算でない；したがって `[L-0054]` からも従う通り $(X, \tau)$ 全体も第一可算でない）；
   - (ii) `[L-0035]` の任意の $\sigma$-離散閉ネットワーク $\mathcal{N}$ に対し、ある元 $N \in \mathcal{N}$ の境界 $M := \operatorname{Bd}(N) = N \setminus \operatorname{int}(N)$（疎閉集合；$\operatorname{Bd}(N) = \emptyset$ となる元は `[L-0105]` より $1$-CP 閉近傍基を持つため $M \neq \emptyset$）が存在し、$X \setminus M$ 上の任意の推移的開近傍割当列 $\{W_n\}_{n \in \mathbb{N}}$（$z \in W_n(z) \subseteq X \setminus M$）に対してある閉集合 $K \subseteq X \setminus M$ が存在してすべての $n \in \mathbb{N}$ で $M \cap \overline{\bigcup_{z \in K} W_n(z)} \neq \emptyset$ が成り立つ。

## 仮定
- (1) では $(X, \tau)$ が $T_3$ 空間、$p \in X$；(2) では正規 $T_1$ 空間（後半では全点 CP 開近傍基を持つ $M_3$ 空間）、$M \subseteq X$ 閉集合；(3) では $(X, \tau)$ が $M_3$ 空間かつ非 $M_1$ 空間である。

## 依存補題
- `L-0002`
- `L-0013`
- `L-0035`
- `L-0054`
- `L-0075`
- `L-0076`
- `L-0105`

## 未検証の前提
- [L-0105]（同一ラウンド R07 の未検証補題候補であり、台帳上の非形式検証済み・形式検証済み状態ではない）
- 選択公理（Classical.choice：[L-0105] を経由）

## 証明
1. **(1) の証明**：$T_1$ 性より $\{p\}$ は閉集合である。$\mathcal{B}_p := \{\overline{U} : U \in \mathcal{U}(p)\}$ とおくと、各 $U \in \mathcal{U}(p)$ で $U \subseteq \operatorname{int}(\overline{U}) \subseteq \overline{U}$ より $\overline{U} = \overline{\operatorname{int}(\overline{U})}$（正則閉）、かつ任意の部分族 $\mathcal{U}' \subseteq \mathcal{U}(p)$ で $\overline{\bigcup_{U \in \mathcal{U}'} \overline{U}} = \overline{\bigcup_{U \in \mathcal{U}'} U} = \bigcup_{U \in \mathcal{U}'} \overline{U}$ ゆえ $\mathcal{B}_p$ は閉集合の CP 族である。任意の $O \in \tau$（$p \in O$）に対し正則性より $p \in V \subseteq \overline{V} \subseteq O$ なる $V \in \tau$、次いで $U \subseteq V$ なる $U \in \mathcal{U}(p)$ をとれば $\overline{U} \subseteq O$ となり $\mathcal{B}_p$ は $\{p\}$ の $1$-CP 閉近傍基。よって `[L-0105]`（$1$-CP 版）より推移的割当 $W$ が存在し、対偶も直ちに従う。
2. **(2) の証明**：$\mathcal{O} = \bigcup_{n \in \mathbb{N}} \mathcal{O}_n$ を $M$ の $\sigma$-CP 開外開基とし $\mathcal{B}_n := \{\overline{O} : O \in \mathcal{O}_n\}$ とおくと手順 1 と同様に各 $\mathcal{B}_n$ は閉集合の CP 族で $M \subseteq \operatorname{int}(\overline{O})$。任意の $W \in \tau$（$M \subseteq W$）に対し $M \subseteq W_1 \subseteq \overline{W_1} \subseteq W$ なる $W_1 \in \tau$（$M = \emptyset$ なら $\emptyset$、$W = X$ なら $X$、そうでなければ正規性）をとり $M \subseteq O \subseteq W_1$ なる $O \in \mathcal{O}_n$ をとれば $\overline{O} \subseteq W$。後半は `[L-0002]`, `[L-0013]` より (a) $\implies$ (b)、全点 CP 開近傍基下で `[L-0075]` より (b) $\implies$ (a)、`[L-0105]` より (b) $\iff$ (c)。
3. **(3) の証明**：$(X, \tau)$ が $M_3$ かつ非 $M_1$ とする。`[L-0076]`(2) により次のいずれかが成り立つ：
   - 場合 3a：`[L-0076]`(2)(i) によりある点 $p \in X$ が CP 開近傍基を持たない。もし点 $p$ が可算開近傍基 $\{V_k\}_{k \in \mathbb{N}}$ を持つならば、$U_n := \bigcap_{k \le n} V_k \in \tau$（$n \in \mathbb{N}$）は単調減少（$U_{n+1} \subseteq U_n$）な $p$ の開近傍基をなす。`[L-0002]` より $(X, \tau)$ は $T_3$ 空間（$T_1$ かつ正則）であるから、任意の非空部分族 $S \subseteq \mathbb{N}$ と $x \in \overline{\bigcup_{n \in S} U_n}$ に対し、$x = p$ なら $p \in U_{n_0} \subseteq \overline{U_{n_0}}$（$n_0 \in S$）、$x \neq p$ なら $T_1$ 性より $X \setminus \{x\} \in \tau$ かつ正則性より $p \in W \subseteq \overline{W} \subseteq X \setminus \{x\}$ なる $W \in \tau$ と $U_m \subseteq W$ なる $m \in \mathbb{N}$ が存在して $\forall n \ge m,\ \overline{U_n} \subseteq \overline{U_m} \subseteq \overline{W} \not\ni x$ となるため、$x \in \overline{\bigcup_{n \in S, n < m} U_n} = \bigcup_{n \in S, n < m} \overline{U_n} \subseteq \bigcup_{n \in S} \overline{U_n}$ を得る。よって $\{U_n : n \in \mathbb{N}\}$ は $p$ の CP 開近傍基となり矛盾する。したがって $X$ は点 $p$ において第一可算でない（空間全体が第一可算でないことは `[L-0054]` からも従う）。また $T_3$ 性（`[L-0002]`）と (1) の対偶により (i) が成り立つ。
   - 場合 3b：`[L-0076]`(2)(ii) により `[L-0035]` の任意の $\sigma$-離散閉ネットワーク $\mathcal{N}$ に対しある $N \in \mathcal{N}$ の疎閉境界 $M := \operatorname{Bd}(N) = N \setminus \operatorname{int}(N)$ が $\sigma$-CP 閉近傍基を持たない。$M = \emptyset$ なら `[L-0105]` の $\mathcal{B}_0 = \{\emptyset\}, \mathcal{B}_n = \emptyset$（$n \ge 1$）より $1$-CP 閉近傍基を持つため $M \neq \emptyset$ であり、`[L-0105]` の対偶により (ii) が従う。


# 依存補題の主張（台帳）

## L-0002（非形式検証済み）
任意の位相空間 $(X, \tau)$ が $M_3$ 空間（すなわち $T_1$ 空間であり、かつ各開集合 $U \in \tau$ に開集合列 $\{S(U, n)\}_{n \in \mathbb{N}} \in \tau^{\mathbb{N}}$ を対応させる写像 $S$ で、(i) $U = \bigcup_{n \in \mathbb{N}} S(U, n) = \bigcup_{n \in \mathbb{N}} \overline{S(U, n)}$、(ii) $U \subseteq V \implies \forall n \in \mathbb{N},\ S(U, n) \subseteq S(V, n)$ を満たすものが存在する）であるならば、$(X, \tau)$ は $T_3$ 空間（すなわち $T_1$ 空間かつ正則空間）である。
仮定: $(X, \tau)$ は $M_3$ 空間である（SPEC.md §2.6 / Proj.IsM3）。

## L-0013（非形式検証済み）
任意の $M_3$ 空間 $(X, \tau)$ は完全正規（すべての開集合が $F_\sigma$ 集合、すなわち閉集合の可算和であり、かつ正規空間）であり、さらに単調正規である。すなわち、互いに素な閉集合の組 $(A, B)$ に開集合 $H(A, B) \in \tau$ を割り当てる写像が存在して、(i) $A \subseteq H(A, B) \subseteq \overline{H(A, B)} \subseteq X \setminus B$、(ii) 閉集合の組 $(A, B), (A', B')$ が $A \cap B = \emptyset$, $A' \cap B' = \emptyset$, $A \subseteq A'$, $B' \subseteq B$ を満たせば $H(A, B) \subseteq H(A', B')$ が成り立つ。
仮定: $(X, \tau)$ は $M_3$ 空間である（SPEC.md §2.6 / Proj.IsM3）。

## L-0035（非形式検証済み）
任意の $M_3$ 空間 $(X, \tau)$（`Proj.IsM3`）は $\sigma$-離散な閉ネットワーク $\mathcal{N} = \bigcup_{r \in \mathbb{N}} \mathcal{N}_r$ を持つ。すなわち、各 $r \in \mathbb{N}$ に対して $\mathcal{N}_r$ は離散な閉集合族（各 $D \in \mathcal{N}_r$ は閉集合であり、任意の $z \in X$ に対し $\{D \in \mathcal{N}_r : O_z \cap D \neq \emptyset\}$ の濃度が $\le 1$ となる開近傍 $O_z \in \tau$ が存在する）であり、かつ任意の $p \in X$ と任意の開集合 $U \in \tau$（$p \in U$）に対してある $r \in \mathbb{N}$ と $D \in \mathcal{N}_r$ が存在して $p \in D \subseteq U$ を満たす。
仮定: $(X, \tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）である。

## L-0054（非形式検証済み）
任意の第一可算位相空間 $(X, \tau)$（とくに任意の第一可算 $M_3$ 空間）において、すべての点 $x \in X$ は閉包保存（CP）な開近傍基 $\mathcal{U}_x \subseteq \tau$ を持つ。
仮定: $(X, \tau)$ は第一可算な位相空間である。

## L-0075（非形式検証済み）
$(X, \tau)$ をすべての点 $p \in X$ が CP 開近傍基 $\mathcal{U}(p) \subseteq \tau$（開集合の閉包保存族であり、各元が $p$ を含み任意の開集合 $O \ni p$ に対し $U \subseteq O$ となる元を含む族）を持つ $M_3$ 空間（`Proj.IsM3`）とし、$M \subseteq X$ を閉集合とする。閉集合 $M$ の（$\sigma$-）CP 閉近傍基とは（$\sigma$-）閉包保存な閉集合族 $\mathcal{B}$ で $\forall B \in \mathcal{B},\ M \subseteq \operatorname{int}(B)$ かつ $\forall O \in \tau,\ (M \subseteq O \implies \exists B \in \mathcal{B},\ B \subseteq O)$ を満たすものとし、（$\sigma$-）CP 開外開基とは（$\sigma$-）閉包保存な開集合族 $\mathcal{O} \subseteq \tau$ で $\forall U \in \mathcal{O},\ M \subseteq U$ かつ $\forall O \in \tau,\ (M \subseteq O \implies \exists U \in \mathcal{O},\ U \subseteq O)$ を満たすものとする。もし $M$ が CP 閉近傍基（resp. $\sigma$-CP 閉近傍基）$\mathcal{B}$ を持つならば、$M$ は CP 開外開基（resp. $\sigma$-CP 開外開基）を持つ。
仮定: $(X, \tau)$ は全点 CP 開近傍基を持つ $M_3$ 空間であり、$M \subseteq X$ は CP 閉近傍基（または $\sigma$-CP 閉近傍基）を持つ閉集合である。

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
