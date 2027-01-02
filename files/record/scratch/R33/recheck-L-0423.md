# L-0423

## 主張
位相空間は `Type 0` のものとする。(1) $X$ を $M_3$ 空間（`SPEC.md` §2.6、空を許す）とする。高々可算集合 $J$ と位相空間の族 $\{W_j\}_{j\in J}$ があり、各 $W_j$ は部分空間として距離化可能な閉集合の可算和（空集合を許す）で、$X$ は $\prod_{j\in J}W_j$ に位相埋め込みできるとする（パラコンパクト性も分離公理も $W_j$ に仮定しない）。このとき $X$ は $M_1$ 空間（`Proj.IsM1`）である。(2) [L-0069] の $\mu$-空間の定義の「$F_\sigma$-距離化可能」を「距離化可能な閉部分空間の可算和」と読むと、$M_3$ である $\mu$-空間は $M_1$ 空間で、$M_3$ である $\mu$-空間の任意の部分空間も $M_1$ 空間である。(3) 同じ読みの下で、命題 (T)「全ての $M_1$ 空間は $\mu$-空間である」を仮定すれば、全ての $M_3$ 空間は $M_1$ 空間である。（(T) の真偽は主張しない。）

## 仮定
- X は M_3 空間
- X は、距離化可能な閉部分空間の可算和である空間の高々可算積に埋め込める

## 依存補題
- [L-0421]
- [L-0422]
- [L-0002]
- [L-0005]
- [L-0025]
- [L-0377]

## 未検証の前提
なし

## 証明
1. $X=\emptyset$ なら空の開基で成り立つ。以下 $X\ne\emptyset$。[L-0002] より $X$ は $T_3$。1点空間の因子を足しても仮定は保たれるので $J=\{1,2,\dots\}$ としてよい。$pr_j$ を座標写像とする。
2. 各 $N\ge1$ で [L-0422] を $pr_1,\dots,pr_N$ に適用し、$\sigma_N$、$\mathfrak F_{N,k}$、$\mathcal H$、$P(\cdot,\cdot)$ を得る（$\mathcal H$ と $P$ は $N$ ごとのもの）。
3. $F\in\mathfrak F_{N,k}$ は $\tau$-閉。$\mathcal P(F):=\{P(F,V):V\supseteq F,\ V\in\sigma_N\}$ とする。$\mathcal P'\subseteq\mathcal P(F)$ の各元を与える $V$ を1つずつ選べば、[L-0422](c) の (α)(β) から [L-0421] の (α)(β) が出る。[L-0421] を適用して $V_P$（$P\in\mathcal P(F)$）を得る。
4. [L-0025](b) で $\tau$-局所有限な開拡大 $\{G_F\}_{F\in\mathfrak F_{N,k}}$（$F\subseteq G_F$）をとり、$\mathcal W_{N,k}:=\{V_P\cap G_F:F\in\mathfrak F_{N,k},\ P\in\mathcal P(F)\}$ とする。
5. $\mathcal W_{N,k}$ は CP：$F$ を固定すると [L-0421]（$G=G_F$）より CP。$\{G_F\}$ が局所有限なので、各点の近傍に交わる $F$ は有限個で、部分族の和の閉包はその有限個の $F$ の分の閉包の和になる。
6. $\bigcup_{N,k}\mathcal W_{N,k}$ は開基：$p\in O\in\tau$ とする。埋め込みと積位相の定義から、ある $N\ge1$ と開集合 $O_j\subseteq W_j$ で $p\in O':=\bigcap_{j\le N}pr_j^{-1}(O_j)\subseteq O$。$O'\in\sigma_N$ なので [L-0422](b) より $p\in F\subseteq O'$ となる $F\in\mathfrak F_{N,k}$ がある。$P:=P(F,O')$ とすると $p\in F\subseteq V_P\cap G_F\subseteq P\subseteq O'\subseteq O$。
7. よって $X$ は $T_3$ で $\sigma$-CP 開基を持つので $M_1$。(1) が示された。
8. (2)：この読みの $\mu$-空間は (1) の埋め込みの仮定を満たす。部分空間 $A$ は [L-0005] より $M_3$ で、同じ積に埋め込めるので (1) を適用する。
9. (3)：8 より「$M_3$ かつ $\mu$ の空間は $M_1$」（[L-0377] の (H84)）が成り立つので、[L-0377](3) より結論が出る。∎



## 依存先の主張（台帳）

### [L-0421]（非形式検証済み）
$X$ を $M_3$ 空間（`SPEC.md` §2.6）、$F\subseteq X$ を閉集合、$\mathcal P$ を $F$ を含む開集合の族、$\mathcal H_t$（$t\in\mathbb N=\{0,1,2,\dots\}$）を離散な閉集合族とし、$\mathcal H:=\bigcup_t\mathcal H_t$ とする。全ての $p\in X\setminus F$ と全ての $\mathcal P'\subseteq\mathcal P$ で次の (α)(β) が成り立つとする（空の $\mathcal P'$ では和は $\emptyset$、共通部分は $X$）。(α) $p\notin\bigcup\mathcal P'$ ならば、ある $H\in\mathcal H$ で $p\in H$、$H\cap\bigcup\mathcal P'=\emptyset$。(β) $p\in\bigcap\mathcal P'$ ならば、ある $H\in\mathcal H$ で $p\in H\subseteq\bigcap\mathcal P'$。このとき各 $P\in\mathcal P$ に開集合 $V_P$（$F\subseteq V_P\subseteq P$）を対応させて、全ての開集合 $G\supseteq F$ に対し族 $\{V_P\cap G\}_{P\in\mathcal P}$ が CP（任意の部分族の和の閉包が各元の閉包の和に等しい）になるようにできる。

### [L-0422]（非形式検証済み）
$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6）、$N\ge 1$ とし、$pr_j:X\to W_j$（$1\le j\le N$）を連続写像とする。各 $W_j$ は、部分空間として距離化可能な閉集合 $Z_{j,k}$（$k\in\mathbb N$、空を許す）の和であるとする。このとき $X$ の位相 $\sigma\subseteq\tau$ と次のデータがある。(a) 全ての $pr_j$ は $\sigma$ について連続。(b) $\sigma$-閉集合からなる $\tau$-離散な族 $\mathfrak F_k$（$k\in\mathbb N$）で、$p\in O\in\sigma$ ならば、ある $F\in\bigcup_k\mathfrak F_k$ で $p\in F\subseteq O$。(c) $\tau$-離散な $\tau$-閉集合族の可算和 $\mathcal H$ と、全ての $\sigma$-閉集合 $F$ と $\sigma$-開集合 $V\supseteq F$ に対する $\tau$-開集合 $P(F,V)$ で、$F\subseteq P(F,V)\subseteq V$ を満たし、さらに全ての $\sigma$-閉集合 $F$、全ての $p\in X\setminus F$、$F$ を含む $\sigma$-開集合の全ての族 $\mathcal V'$ について次が成り立つもの：(α) $p\notin\bigcup_{V\in\mathcal V'}P(F,V)$ ならば、ある $H\in\mathcal H$ で $p\in H$ かつ $H\cap\bigcup_{V\in\mathcal V'}P(F,V)=\emptyset$。(β) 全ての $V\in\mathcal V'$ で $p\in P(F,V)$ ならば、ある $H\in\mathcal H$ で $p\in H$ かつ全ての $V\in\mathcal V'$ で $H\subseteq P(F,V)$。

### [L-0002]（非形式検証済み）
任意の位相空間 $(X, \tau)$ が $M_3$ 空間（すなわち $T_1$ 空間であり、かつ各開集合 $U \in \tau$ に開集合列 $\{S(U, n)\}_{n \in \mathbb{N}} \in \tau^{\mathbb{N}}$ を対応させる写像 $S$ で、(i) $U = \bigcup_{n \in \mathbb{N}} S(U, n) = \bigcup_{n \in \mathbb{N}} \overline{S(U, n)}$、(ii) $U \subseteq V \implies \forall n \in \mathbb{N},\ S(U, n) \subseteq S(V, n)$ を満たすものが存在する）であるならば、$(X, \tau)$ は $T_3$ 空間（すなわち $T_1$ 空間かつ正則空間）である。

### [L-0005]（非形式検証済み）
任意の位相空間 $(X, \tau)$ が $M_3$ 空間であり、$Y \subseteq X$ が任意の部分集合であるとき、部分空間 $(Y, \tau_Y)$（ここで $\tau_Y := \{U \cap Y : U \in \tau\}$）も $M_3$ 空間である。

### [L-0025]（非形式検証済み）
任意の $M_3$ 空間 $(X, \tau)$ について次が成り立つ：(a)（パラコンパクト性）任意の開被覆 $\mathcal{W} \subseteq \tau$（$\bigcup \mathcal{W} = X$）は、局所有限な開精密化 $\mathcal{O} \subseteq \tau$（$\bigcup \mathcal{O} = X$、各 $O \in \mathcal{O}$ に対しある $W \in \mathcal{W}$ で $O \subseteq W$、かつ任意の $z \in X$ に対し有限個の $O \in \mathcal{O}$ としか交わらない開近傍 $Q_z \in \tau$ が存在）を持つ；(b)（局所有限開拡大）添字付けられた局所有限な部分集合族 $\{D_\alpha : \alpha \in A\}$（任意の $z \in X$ に対し $\{\alpha \in A : P_z \cap D_\alpha \neq \emptyset\}$ が有限となる開近傍 $P_z \in \tau$ が存在）に対し、局所有限な開集合族 $\{W_\alpha : \alpha \in A\}$ であってすべての $\alpha \in A$ で $D_\alpha \subseteq W_\alpha$ を満たすものが存在する。

### [L-0377]（非形式検証済み）
位相空間は `Type 0` のものとする。$\mu$-空間とは [L-0069] の定義（高々可算個のパラコンパクトな $F_\sigma$-距離化可能空間の積に位相埋め込みできる空間）による。次の命題を考える。
(T) 全ての $M_1$ 空間は $\mu$-空間である。
(T3) 全ての $M_3$ 空間は $\mu$-空間である。
(H84) $M_3$ かつ $\mu$ である空間は全て $M_1$ 空間である。
このとき次が成り立つ。
(1) $\mu$-空間の任意の部分空間は $\mu$-空間である。
(2) (T)⇔(T3)。
(3) (H84) を仮定すれば、(T) から「全ての $M_3$ 空間は $M_1$ 空間である」（`SPEC.md` §1 の肯定命題）が出る。
（(T)、(T3)、(H84) の真偽は主張しない。）

