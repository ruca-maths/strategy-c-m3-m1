# M_1 判定に関わる一般の補題（R56 part9）
（主張は全文。索引は m1_criteria_R56_index.md）

## L-0358 [非形式検証済み/未着手]
$K_H(X)=X\setminus A_H(X)$ は [L-0188] の定義による。空間が第一類とは、それ自身の中で内部が空な閉集合の可算和であることをいい、Baire 空間とは、可算個の稠密開集合の共通部分が常に稠密であることをいう（空空間は Baire である）。$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）、$(F_n)_{n\in\mathbb N}$ を $X$ の閉集合の列で、各部分空間 $F_n$ が $M_1$ 空間（`Proj.IsM1`）であるものとする。$K:=K_H(X)$、$\bar K:=\operatorname{cl}_XK$ に部分空間位相を入れる。
(1) $K\subseteq\bigcup_nF_n$ ならば、$K$ は第一類空間である。さらに $X$ が $M_1$ でなければ $K\neq\emptyset$ である。
(2) $\bar K\subseteq\bigcup_nF_n$ ならば、$\bar K$ は第一類空間で、$\bar K$ の空でない開部分空間はどれも Baire 空間でない。
(3) $\bar K\subseteq\bigcup_nF_n$ で（たとえば $X=\bigcup_nF_n$ で）、$\bar K$ が Baire 空間ならば、$X$ は $M_1$ である。
（$X=\bigcup_nF_n$ だけから $X$ が $M_1$ であるとは主張しない。）

## L-0361 [非形式検証済み/未着手]
$\mathbb N=\{0,1,2,\dots\}$ とし、CP 族は単一の閉包保存族（任意の部分族の和の閉包が各元の閉包の和に等しい族）とする。位相空間 $Y$ が条件 (P★) を満たすとは、次の (i)(ii)(iii) を満たす $g$ と $\{\mathcal B_j\}_{j\in\mathbb N}$ が存在することをいう。(i) $g$ は、$Y$ の各閉集合 $E$ と $j\in\mathbb N$ に $Y$ の開集合 $g(E,j)$ を対応させ、$E\subseteq g(E,j+1)\subseteq g(E,j)$、$E_1\subseteq E_2\Rightarrow g(E_1,j)\subseteq g(E_2,j)$、および「$x\in Y\setminus E$ ならば、ある $m$ で $x\notin\operatorname{cl}_Yg(E,m)$」を満たす。(ii) 各 $\mathcal B_j$ は $Y$ の開集合からなる CP 族（空族を許す）である。(iii) 全ての $y\in Y$ と、$y$ を含む $Y$ の全ての開集合 $W$ に対し、ある $j$ と $U\in\mathcal B_j$ で $y\in U\subseteq\operatorname{cl}_YU\subseteq W\cap g(\{y\},j)$ となるものがある。
このとき次が成り立つ。
(1) 距離化可能な空間（空空間を許す）は全て (P★) を満たす。
(2) $(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）とし、$X=\bigcup_{k\in\mathbb N}Y_k$ で、各 $Y_k$ は $X$ の閉集合（$Y_k=\emptyset$ を許す）、各部分空間 $Y_k$ は (P★) を満たすとする。このとき $X$ は $M_1$ 空間（`Proj.IsM1`）である。
（(iii) から $\bigcup_j\mathcal B_j$ は $Y$ の σ-CP 開基なので、(P★) を満たす $T_3$ 空間は $M_1$ である。逆に、全ての $M_1$ 空間が (P★) を満たすかどうかは未確認で、主張しない。）

## L-0362 [非形式検証済み/未着手]
位相空間が $F_\sigma$-距離化可能とは、その空間の閉集合の可算和 $\bigcup_{k\in\mathbb N}Y_k$ として表され、各 $Y_k$ が部分空間位相で距離化可能であることをいう（$Y_k=\emptyset$ を許す。[L-0265] と同じ定義）。$J$ を高々可算集合とし、$J=J_0\sqcup J_1$、$J_0$ は有限とする（$J_0=\emptyset$、$J_1=\emptyset$、$J=\emptyset$ を許す）。$\{W_j\}_{j\in J}$ を位相空間の族で、$j\in J_0$ なら $W_j$ は $F_\sigma$-距離化可能、$j\in J_1$ なら $W_j$ は距離化可能であるものとする（パラコンパクト性は仮定しない）。位相空間 $X$ が積空間 $\prod_{j\in J}W_j$ に位相埋め込みできるとする。このとき次が成り立つ。
(1) $X$ は $F_\sigma$-距離化可能である。
(2) さらに $X$ が $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）ならば、$X$ は $M_1$ 空間（`Proj.IsM1`）である。
（距離化可能でない因子が無限個ある場合については何も主張しない。）

## L-0364 [非形式検証済み/未着手]
$\mathbb N=\{0,1,2,\dots\}$ とする。$G$ を位相群（乗法と逆元が連続。分離公理は仮定しない）、$e$ をその単位元とし、写像 $g$ が各 $(n,x)\in\mathbb N\times G$ に部分集合 $g(n,x)\subseteq G$ を対応させ、次の (B$_e$) を満たすとする。
(B$_e$) $G$ の点列 $(x_n)_{n\in\mathbb N}$ が全ての $n$ で $e\in g(n,x_n)$ を満たすならば、$x_n\to e$。
さらに、$e$ の開近傍の列 $(U_n)_{n\in\mathbb N}$ と $e$ の近傍 $N$ があって、「全ての $n\in\mathbb N$ と $x\in N$ で $xU_n\subseteq g(n,x)$」または「全ての $n\in\mathbb N$ と $x\in N$ で $U_nx\subseteq g(n,x)$」が成り立つとする。このとき次が成り立つ。
(1) $\{U_n^{-1}\cap\operatorname{int}N:n\in\mathbb N\}$ は $e$ の開近傍基であり、$G$ は第一可算である（$N=G$ なら $\{U_n^{-1}\}_n$ が $e$ の開近傍基である）。
(2) $G$ の台空間が $M_3$ 空間（`Proj.IsM3`）ならば、$G$ は $M_1$ 空間（`Proj.IsM1`）である。
(3) $G$ の台空間が第一可算でない $M_3$ 空間ならば、[L-0034] の関数 $g(n,x)=G_0(\{x\},n)$（$G_0$ は [L-0007] の写像）、$e$ の開近傍の任意の列 $(U_n)$、$e$ の任意の近傍 $N$ に対し、$xU_n\not\subseteq g(n,x)$ となる $n\in\mathbb N$ と $x\in N$ がある。$U_nx$ についても同じである。とくに、[L-0034] の関数を $g(n,x)=xU_n$ の形にとることはできない。

## L-0368 [非形式検証済み/未着手]
$\mathbb N=\{0,1,2,\dots\}$ とし、CP 族は単一の閉包保存族（任意の部分族の和の閉包が各元の閉包の和に等しい族。空族を許す）とする。$T_1$ 空間 $(X,\tau)$ について、写像 $g$ の条件 (i) を「$g$ は $X$ の各閉集合 $E$ と $j\in\mathbb N$ に開集合 $g(E,j)$ を対応させ、$E\subseteq g(E,j+1)\subseteq g(E,j)$、$E_1\subseteq E_2\Rightarrow g(E_1,j)\subseteq g(E_2,j)$、かつ $x\in X\setminus E$ ならば、ある $m$ で $x\notin\operatorname{cl}g(E,m)$」で定める。推移的近傍割当とは、写像 $U:X\to\tau$ で、全ての $z$ で $z\in U(z)$、かつ $z'\in U(z)$ なら $U(z')\subseteq U(z)$ となるものをいい、$U[A]:=\bigcup_{z\in A}U(z)$ と書く。次の条件を考える。
(Q★) (i) を満たす $g$ と閉集合の CP 族の列 $\{\mathcal Q_j\}$ で、全ての $y\in W\in\tau$ に対し、ある $j$ と $Q\in\mathcal Q_j$ で $y\in\operatorname{int}Q\subseteq Q\subseteq W\cap g(\{y\},j)$ となるものがある。
(T★) (i) を満たす $g$ と推移的近傍割当の列 $\{U_j\}$ で、全ての $y\in W\in\tau$ に対し、ある $j$ で $y\notin\operatorname{cl}U_j[X\setminus(W\cap g(\{y\},j))]$ となるものがある。
(P★) (i) を満たす $g$ と開集合の CP 族の列 $\{\mathcal B_j\}$ で、全ての $y\in W\in\tau$ に対し、ある $j$ と $U\in\mathcal B_j$ で $y\in U\subseteq\operatorname{cl}U\subseteq W\cap g(\{y\},j)$ となるものがある（[L-0361] の条件と同じ）。
族 $\mathcal F\subseteq\mathbb N^{\mathbb N}$ が支配族であるとは、全ての $d\in\mathbb N^{\mathbb N}$ に対し、ある $f\in\mathcal F$ で、有限個を除く全ての $c\in\mathbb N$ について $d(c)\le f(c)$ となることをいい、$\mathfrak d$ を支配族の濃度の最小値とする。
$(X,\tau)$ を $M_3$ 空間（`Proj.IsM3`、$X=\emptyset$ を許す）とし、$\{V_n\}_{n\in\mathbb N}$ を推移的近傍割当の列で、(V1) 全ての $n,z$ で $V_{n+1}(z)\subseteq V_n(z)$、(V2) $K$ が閉で $p\in X\setminus K$ ならば、ある $n$ で $p\notin\operatorname{cl}V_n[K]$、を満たすものとする（このような列は [L-0146] により存在する）。$y\in X$、$c\in\mathbb N$ に対し $F_y(c):=\min\{n\in\mathbb N:y\notin\operatorname{cl}V_n[X\setminus V_c(y)]\}$ とおく（(V2) により定まる）。このとき次が成り立つ。
(1) $\{F_y:y\in X\}$ が支配族でなければ、$X$ は (T★) と (Q★) を満たす。
(2) 高々可算な $M_3$ 空間は (Q★) を満たし、高々可算な $M_1$ 空間（`Proj.IsM1`）は (P★) を満たす。
(3) $|X|<\mathfrak d$ である $M_3$ 空間 $X$ は (Q★) を満たし、$|Y|<\mathfrak d$ である $M_1$ 空間 $Y$ は (P★) を満たす。
（(1) の逆、すなわち $\{F_y\}$ が支配族のときに (Q★) が破れるかどうかは主張しない。）

## L-0370 [非形式検証済み/未着手]
位相空間は `Type 0` のものとする。CP とは閉包保存（任意の部分族の和の閉包が各元の閉包の和に等しい）をいう。開集合 $O$ と点 $p\in\operatorname{cl}O\setminus O$ について「$(O,p)$ で (P) が成り立つ」とは、閉集合からなる CP 族 $\mathcal B$ で、$p$ の任意の開近傍 $U$ に対し $p\in B\subseteq U$ となる $B\in\mathcal B$ があり、全ての $B\in\mathcal B$ が $B=\operatorname{cl}(B\cap O)$ を満たすものが存在することをいう。空間 $X$ が (P) を持つとは、全ての開集合 $O\subseteq X$ と全ての $p\in\operatorname{cl}O\setminus O$ で $(O,p)$ の (P) が成り立つことをいう。次の 4 命題を考える。
($\Phi$) 全ての $M_3$ 空間は $M_1$ 空間である（`SPEC.md` §1 の肯定命題）。
($\Psi$) 孤立点の全体が稠密な $M_3$ 空間は全て $M_1$ 空間である。
($\Pi$) 全ての $M_3$ 空間は (P) を持つ。
(H15) (P) を持つ $M_3$ 空間は全て $M_1$ 空間である。
このとき次が成り立つ。
(1) $\Psi\iff\Pi$（(H15) は使わない）。
(2) $\Phi\iff(\Psi\text{ かつ (H15)})$。
(3) (H15) を仮定すれば、$\Phi\iff\Psi$。
（4 命題の真偽は主張しない。）

## L-0372 [非形式検証済み/未着手]
$\mathbb N=\{0,1,2,\dots\}$ とし、CP とは閉包保存をいう。$A_H$ は [L-0188] の定義（開集合の CP 族 $\mathcal W$ で、全ての $W\in\mathcal W$ が $a\in\operatorname{cl}W$ を満たし、$a$ の任意の開近傍がある元を含むものがある点 $a$ の全体）とする。$Y$ を $M_3$ 空間（`SPEC.md` §2.6）、$I$ を孤立点の全体、$M:=Y\setminus I$ とする。$G$ を、各閉集合 $F$ と $n\in\mathbb N$ に開集合 $G(F,n)$ を対応させ、(G1) $F\subseteq G(F,n+1)\subseteq G(F,n)$、(G2) $F_1\subseteq F_2\Rightarrow G(F_1,n)\subseteq G(F_2,n)$、(G3) $F=\bigcap_n\operatorname{cl}G(F,n)$ を満たす写像、$\nu:I\to\mathbb N$ を、全ての $m$ で $\{\nu<m\}$ が $Y$ の閉集合になる写像とし、$T_{G,\nu}(Q):=\{i\in I:i\in G(Q,\nu(i))\}$ とおく。
(1) $p\in M$ とし、$Y$ の閉集合の族 $\mathcal Q=\bigcup_{n\in\mathbb N}\mathcal Q_n$ が次を満たすとする。(i) 全ての $Q\in\mathcal Q$ で $p\in Q\subseteq M$。(ii) 各 $\mathcal Q_n$ は $Y$ で CP。(iii) $p$ の任意の開近傍 $U$ に対し $Q\subseteq U$ となる $Q\in\mathcal Q$ がある。(iv) 全ての $Q\in\mathcal Q$ で $Q\subseteq\operatorname{cl}T_{G,\nu}(Q)$。このとき $p\in A_H(Y)$。
(2) 部分空間 $M$ が、$M$ の閉集合からなる $\sigma$-CP 準基 $\mathcal Q^M=\bigcup_n\mathcal Q^M_n$（$x\in M$ と $x$ の $M$ での開近傍 $U$ に対し $x\in\operatorname{int}_MQ\subseteq Q\subseteq U$ となる元があり、各 $\mathcal Q^M_n$ は $M$ で CP）で、全ての $Q\in\mathcal Q^M$ が $Q\subseteq\operatorname{cl}T_{G,\nu}(Q)$ を満たすものを持つならば、$Y$ は $M_1$ 空間である。

## L-0373 [非形式検証済み/未着手]
$\mathbb R^2$ にユークリッド距離 $d$ を入れ、部分空間 $Y:=M\cup I$、$M:=\mathbb R\times\{0\}$、$I:=\{(a2^{-k},2^{-k}):a\in\mathbb Z,\ k\in\mathbb N,\ k\ge1\}$ を考える。$Y$ の閉集合 $F$ と $n\in\mathbb N=\{0,1,2,\dots\}$ に対し、$F\ne\emptyset$ なら $G(F,n):=\{y\in Y:d(y,F)<2^{-n}\}$、$G(\emptyset,n):=\emptyset$ とする。$\nu:I\to\mathbb N$ に対し $T_\nu(B):=\{i\in I:i\in G(B,\nu(i))\}$ とおく。このとき次が成り立つ。
(1) $I$ は $Y$ の孤立点の全体で、$\operatorname{cl}I=Y$。$Y$ は $M_1$ 空間かつ $M_3$ 空間である。
(2) $G$ は [L-0007] の (1)〜(4) を満たす。
(3) $\nu_1(i):=\min\{n:2^{-n}\le d(i,M)\}$ とおくと、全ての $m$ で $\{\nu_1<m\}$ は $Y$ の閉集合で、$Y$ の全ての閉集合 $B\subseteq M$ で $T_{\nu_1}(B)=\emptyset$。
(4) $\nu_2(i):=\min\{n:4^{-n}\le d(i,M)\}$ とおくと、全ての $m$ で $\{\nu_2<m\}$ は $Y$ の閉集合で、$Y$ の全ての閉集合 $B\subseteq M$ で $B\subseteq\operatorname{cl}T_{\nu_2}(B)$。

## L-0374 [非形式検証済み/未着手]
$\mathbb N=\{0,1,2,\dots\}$ とし、CP とは閉包保存をいう。$A_H$ は [L-0188] の定義とする。$Y$ を $M_3$ 空間（`SPEC.md` §2.6）、$I$ を孤立点の全体とし、$\operatorname{cl}I=Y$ とする。$M:=Y\setminus I$ とおく。次のように定める。
・**層化写像**とは、$Y$ の各閉集合 $F$ と $n\in\mathbb N$ に開集合 $G(F,n)$ を対応させ、(G1) $F\subseteq G(F,n+1)\subseteq G(F,n)$、(G2) $F_1\subseteq F_2\Rightarrow G(F_1,n)\subseteq G(F_2,n)$、(G3) $F=\bigcap_n\operatorname{cl}G(F,n)$ を満たす写像 $G$ をいう。
・**段付け**とは、全ての $m\in\mathbb N$ で $\{i\in I:\nu(i)<m\}$ が $Y$ の閉集合になる写像 $\nu:I\to\mathbb N$ をいう。
・$T_{G,\nu}(Q):=\{i\in I:i\in G(Q,\nu(i))\}$（$Q$ は閉集合）。
このとき次が成り立つ。
(1) 次の 3 条件は同値である。(a) $Y$ は $M_1$ 空間である。(b) ある層化写像 $G$、ある段付け $\nu$、$M$ の閉集合からなる $M$ のある $\sigma$-CP 準基 $\mathcal Q^M$ があって、全ての $Q\in\mathcal Q^M$ で $Q\subseteq\operatorname{cl}T_{G,\nu}(Q)$。(c) 段付けは存在し、任意の段付け $\nu$ に対し、(b) の条件を満たす層化写像 $G$ と $\mathcal Q^M$ がある。
(2) $p\in M$ とする。次の 2 条件は同値である。(a') $p\in A_H(Y)$。(b') ある層化写像 $G$、ある段付け $\nu$、$Y$ の閉集合の族 $\mathcal Q=\bigcup_n\mathcal Q_n$ があって、全ての $Q\in\mathcal Q$ で $p\in Q\subseteq M$ かつ $Q\subseteq\operatorname{cl}T_{G,\nu}(Q)$、各 $\mathcal Q_n$ は CP で、$p$ の任意の開近傍がある $Q\in\mathcal Q$ を含む。
（$G$ を固定して $\nu$ だけを動かす形の同値は主張しない。）

## L-0376 [非形式検証済み/形式検証済み]
$A_H(Y)$ は [L-0188] の定義（開集合の閉包保存族 $\mathcal W$ で、全ての $W\in\mathcal W$ が $a\in\operatorname{cl}W$ を満たし、$a$ の任意の開近傍がある元を含むものがある点 $a$ の全体）とする。$Y$ を $M_3$ 空間（`SPEC.md` §2.6）、$I$ を孤立点の全体とする。$A\subseteq Y$ に対し $\delta(A):=A\cup\{p\in Y:\exists E\subseteq A,\ p\in\operatorname{cl}E\subseteq E\cup\{p\}\}$ とおき、$A_0:=I$、$A_{\alpha+1}:=\delta(A_\alpha)$、極限順序数 $\lambda$ で $A_\lambda:=\bigcup_{\alpha<\lambda}A_\alpha$ と定める。このとき次が成り立つ。
(1) 全ての順序数 $\alpha$ で $A_\alpha\subseteq A_H(Y)$。
(2) ある順序数 $\alpha$ で $A_\alpha=Y$ ならば、$Y$ は $M_1$ 空間である。

## L-0377 [非形式検証済み/未着手]
位相空間は `Type 0` のものとする。$\mu$-空間とは [L-0069] の定義（高々可算個のパラコンパクトな $F_\sigma$-距離化可能空間の積に位相埋め込みできる空間）による。次の命題を考える。
(T) 全ての $M_1$ 空間は $\mu$-空間である。
(T3) 全ての $M_3$ 空間は $\mu$-空間である。
(H84) $M_3$ かつ $\mu$ である空間は全て $M_1$ 空間である。
このとき次が成り立つ。
(1) $\mu$-空間の任意の部分空間は $\mu$-空間である。
(2) (T)⇔(T3)。
(3) (H84) を仮定すれば、(T) から「全ての $M_3$ 空間は $M_1$ 空間である」（`SPEC.md` §1 の肯定命題）が出る。
（(T)、(T3)、(H84) の真偽は主張しない。）

## L-0397 [非形式検証済み/形式検証済み]
CP 族とは、任意の部分族の和の閉包が各元の閉包の和に等しい族をいう。性質 (P) は [L-0370] の定義（全ての開集合 $O$ と $p\in\operatorname{cl}O\setminus O$ に対し、閉集合の CP 族 $\mathcal B_0$ で、$p$ の任意の開近傍 $U$ に $p\in B\subseteq U$ となる元があり、全ての元が $B=\operatorname{cl}(B\cap O)$ を満たすものがある）とする。$X$ を (P) を持つ $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）とする。このとき次が成り立つ。(a) 全ての閉集合 $M\subseteq X$ は、正則閉集合からなる CP 族 $\mathcal Q$ で、全ての $Q\in\mathcal Q$ が $M\subseteq\operatorname{int}Q$ を満たし、$M$ を含む任意の開集合がある $Q\in\mathcal Q$ を含むものを持つ。(b) 全ての閉集合 $M$ は CP 外開基（開集合の CP 族で、全ての元が $M$ を含み、$M$ を含む任意の開集合がある元を含むもの）を持つ。(c) $X$ は $M_1$ 空間（`Proj.IsM1`）である。

## L-0400 [非形式検証済み/未着手]
位相空間は `Type 0` のものとする。CP とは閉包保存（任意の部分族の和の閉包が各元の閉包の和に等しい）をいう。性質 (P) は [L-0370] の定義（全ての開集合 $O$ と $p\in\operatorname{cl}O\setminus O$ に対し、閉集合の CP 族 $\mathcal B_0$ で、$p$ の任意の開近傍 $U$ に $p\in B\subseteq U$ となる元があり、全ての元が $B=\operatorname{cl}(B\cap O)$ を満たすものがある）とする。次が成り立つ。(1)（(H15)）(P) を持つ $M_3$ 空間は全て $M_1$ 空間である。(2) 「全ての $M_3$ 空間は $M_1$ 空間である」（`SPEC.md` §1 の肯定命題）と「孤立点の全体が稠密な $M_3$ 空間は全て $M_1$ 空間である」は同値である。(2) は (H15) を仮定しない同値であり、どちらの命題の真偽も主張しない。

## L-0409 [非形式検証済み/未着手]
位相空間は `Type 0` のものとする。$\mathfrak{S}$ を、clopen 集合からなる開基を持つ距離空間 $Z$（`Type 0`）への連続単射が存在する $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）全体とする。次の 2 命題は同値である。(Ψ) 孤立点の全体が稠密な全ての $M_3$ 空間は $M_1$ 空間（`SPEC.md` §2.4 / `Proj.IsM1`）である。(Ψ_{\mathfrak{S}}) 孤立点の全体が稠密な全ての $Y \in \mathfrak{S}$ は $M_1$ 空間である。さらに、任意の空でない $M_3$ 空間 $X$ と `[L-0287]` が与える $F \in \mathfrak{S}$ および既約完全写像 $\pi : F \to X$ について、$X$ の孤立点全体を $I_X$、$F$ の孤立点全体を $I_F$ とすると $I_F = \pi^{-1}(I_X)$ が成り立ち、$I_X$ が $X$ で稠密ならば $I_F$ は $F$ で稠密である。

## L-0410 [非形式検証済み/未着手]
位相空間は `Type 0` のものとする。$\mathfrak{S}$ を、clopen 集合からなる開基を持つ距離空間 $Z$（`Type 0`）への連続単射が存在する $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）全体とする。$A_H$ は `[L-0188]` の定義とし、$\mathbb{N}_\infty := \mathbb{N} \cup \{\infty\}$ を $\mathbb{N} = \{0, 1, 2, \dots\}$ の一点コンパクト化とする。(1) $X \in \mathfrak{S}$ が $\operatorname{cl}_X A_H(X) = X$ を満たすならば、$X$ の閉離散集合の増大列 $D_0 \subseteq D_1 \subseteq \cdots$ で $\bigcup_{n \in \mathbb{N}} D_n \subseteq A_H(X)$ かつ $\operatorname{cl}_X(\bigcup_{n \in \mathbb{N}} D_n) = X$ を満たすものが存在し、部分空間 $Y := (X \times \{\infty\}) \cup \{(d, n) : n \in \mathbb{N},\ d \in D_n\} \subseteq X \times \mathbb{N}_\infty$ は $Y \in \mathfrak{S}$ であり、$D^* := \{(d, n) : n \in \mathbb{N},\ d \in D_n\}$ は $Y$ の孤立点からなる稠密部分集合であり、$Y$ の孤立点の全体は $Y$ で稠密であり、さらに $X$ が $M_1$ でないならば $Y$ も $M_1$ でない。(2) 次の 4 命題は互いに同値である：(Ψ) 孤立点の全体が稠密な全ての $M_3$ 空間は $M_1$ 空間である；(Ψ_{\mathfrak{S}}) 孤立点の全体が稠密な全ての $Y \in \mathfrak{S}$ は $M_1$ 空間である；(Θ) $\operatorname{cl}_X A_H(X) = X$ を満たす全ての $M_3$ 空間 $X$ は $M_1$ 空間である；(Θ_{\mathfrak{S}}) $\operatorname{cl}_Y A_H(Y) = Y$ を満たす全ての $Y \in \mathfrak{S}$ は $M_1$ 空間である。

## L-0411 [非形式検証済み/未着手]
CP とは閉包保存（任意の部分族の和の閉包が各元の閉包の和に等しいこと）をいう。$A_H(Y)$ は `[L-0188]` の定義とする。$Y$ を任意の位相空間（分離公理は仮定しない）、$I$ を $Y$ の孤立点の全体とし、$I$ が $Y$ で稠密であるとする。$p \in Y \setminus I$ を非孤立点とし、$B_0 = Y \supseteq B_1 \supseteq B_2 \supseteq \cdots$ を clopen 集合の減少列で $\bigcap_{n \in \mathbb{N}} B_n = \{p\}$ を満たすものとし、$A_n := B_n \setminus B_{n+1}$（$n \in \mathbb{N}$）とおく。このとき次の 2 条件は同値である。(a) $p \in A_H(Y)$。(b) 各 $n \in \mathbb{N}$ に対し、$I \cap A_n$ の空でない部分集合からなる $Y$ における CP 族 $\mathcal{M}_n \subseteq \mathcal{P}(I \cap A_n) \setminus \{\emptyset\}$（空族 $\mathcal{M}_n = \emptyset$ を許す）が存在して、$p$ の任意の開近傍 $O$ に対しある $n \in \mathbb{N}$ と $S \in \mathcal{M}_n$ で $S \subseteq O$ となるものが存在する。また各 $A_n$ について、$\mathcal{M}_n \subseteq \mathcal{P}(A_n)$ が $Y$ で CP であることと部分空間 $A_n$ で CP であることは同値である。さらに、$Y$ が `Type 0` で clopen 開基を持つ距離空間（`Type 0`）への連続単射を持つ $M_3$ 空間であるときは、各 $p \in Y \setminus I$ について条件を満たす clopen 減少列 $(B_n)$ が存在し、$Y$ が $M_1$ 空間であることは全ての $p \in Y \setminus I$ について (b) が成り立つことと同値である。

## L-0423 [非形式検証済み/未着手]
位相空間は `Type 0` のものとする。(1) $X$ を $M_3$ 空間（`SPEC.md` §2.6、空を許す）とする。高々可算集合 $J$ と位相空間の族 $\{W_j\}_{j\in J}$ があり、各 $W_j$ は部分空間として距離化可能な閉集合の可算和（空集合を許す）で、$X$ は $\prod_{j\in J}W_j$ に位相埋め込みできるとする（パラコンパクト性も分離公理も $W_j$ に仮定しない）。このとき $X$ は $M_1$ 空間（`Proj.IsM1`）である。(2) [L-0069] の $\mu$-空間の定義の「$F_\sigma$-距離化可能」を「距離化可能な閉部分空間の可算和」と読むと、$M_3$ である $\mu$-空間は $M_1$ 空間で、$M_3$ である $\mu$-空間の任意の部分空間も $M_1$ 空間である。(3) 同じ読みの下で、命題 (T)「全ての $M_1$ 空間は $\mu$-空間である」を仮定すれば、全ての $M_3$ 空間は $M_1$ 空間である。（(T) の真偽は主張しない。）

## L-0425 [非形式検証済み/未着手]
位相空間は `Type 0` のものとする。$K_H(Z)$ は [L-0188] の定義による。「空間 $Z$ が型 $\mathfrak B$」とは、高々可算個の空間 $W_j$ があり、各 $W_j$ が部分空間として距離化可能な閉集合の可算和（空集合を許す。$W_j$ に分離公理は課さない）で、$Z$ が $\prod_jW_j$ に位相埋め込みできることをいう。$Y$ を $M_3$ 空間（`SPEC.md` §2.6、空を許す）とし、$K:=\operatorname{cl}_YK_H(Y)$ に部分空間位相を入れる。このとき次が成り立つ。(1) 部分空間 $K$ の空でない開集合 $V$ は、どれも $M_1$ 空間でなく、型 $\mathfrak B$ でもない。(2) $K$ が型 $\mathfrak B$ ならば、$K_H(Y)=\emptyset$ であり、$Y$ は $M_1$ 空間である。

