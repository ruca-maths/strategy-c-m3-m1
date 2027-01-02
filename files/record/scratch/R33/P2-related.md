## L-0264 [非形式検証済み/未着手] deps=['L-0002', 'L-0053', 'L-0151', 'L-0182', 'L-0263'] 証明: ledger/proofs/L-0264.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\\emptyset$ を許す）である。', '(1) では $X$ は閉集合列 $\\{Y_k\\}$ の和で、各 $Y_k$ に対して (a)–(d) を満たす写像 $M^{(k)}$ が存在する（$Y_k$ の距離化可能性は仮定しない）。', '(2) では $X$ は、部分空間として距離化可能な閉集合の可算和である。']
$\mathbb N=\{0,1,2,\dots\}$ とする。位相空間 $X$ の添字付き部分集合族 $\{A_i\}_{i\in I}$ が CP とは、すべての $J\subseteq I$ で $\operatorname{cl}\bigcup_{i\in J}A_i=\bigcup_{i\in J}\operatorname{cl}A_i$ となることをいう。$C_{\mathrm{CP}}(X)$ は、CP である開近傍基（開集合の CP 族で、全元が $p$ を含み、$p$ の任意の開近傍がその元を含むもの）を持つ点 $p\in X$ の全体とする。$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）とする。
(1)（貼り合わせ）$\{Y_k\}_{k\in\mathbb N}$ を $X$ の閉集合の列で $X=\bigcup_kY_k$ とする。各 $k$ について、$X$ の閉集合の対 $(D,F)$ に $X$ の部分集合を対応させる写像 $M^{(k)}$ が存在して、$Z:=Y_k$、$M:=M^{(k)}$ として次の (a)–(d) を満たすと仮定する。(a) $M(D,F)\cap F=\emptyset$。(b) $(D\cap Z)\setminus F\subseteq\operatorname{int}M(D,F)$。(c) 閉集合の対の族 $\{(D_i,F_i)\}_{i\in I}$ で $\{D_i\}_{i\in I}$ が CP なら、$\{D_i\cup M(D_i,F_i)\}_{i\in I}$ は閉集合からなる CP 族である。(d) $M(D,F)\cap Z\subseteq\operatorname{cl}\operatorname{int}M(D,F)$。このとき $C_{\mathrm{CP}}(X)=X$ である。
(2)（$F_\sigma$-距離化可能な $M_3$ 空間）$X=\bigcup_{k\in\mathbb N}Y_k$ で、各 $Y_k$ が $X$ の閉集合かつ部分空間として距離化可能（$Y_k=\emptyset$ を許す）ならば、$C_{\mathrm{CP}}(X)=X$ であり、`Proj.IsM1(X)` が成り立つ。

## L-0361 [非形式検証済み/未着手] deps=['L-0025', 'L-0100', 'L-0264', 'L-0281', 'L-0359', 'L-0360'] 証明: ledger/proofs/L-0361.md
仮定: ['(1) では $Y$ は距離化可能である。', '(2) では $(X,\\tau)$ は $M_3$ 空間で、部分空間として (P★) を満たす閉集合の可算和である。']
$\mathbb N=\{0,1,2,\dots\}$ とし、CP 族は単一の閉包保存族（任意の部分族の和の閉包が各元の閉包の和に等しい族）とする。位相空間 $Y$ が条件 (P★) を満たすとは、次の (i)(ii)(iii) を満たす $g$ と $\{\mathcal B_j\}_{j\in\mathbb N}$ が存在することをいう。(i) $g$ は、$Y$ の各閉集合 $E$ と $j\in\mathbb N$ に $Y$ の開集合 $g(E,j)$ を対応させ、$E\subseteq g(E,j+1)\subseteq g(E,j)$、$E_1\subseteq E_2\Rightarrow g(E_1,j)\subseteq g(E_2,j)$、および「$x\in Y\setminus E$ ならば、ある $m$ で $x\notin\operatorname{cl}_Yg(E,m)$」を満たす。(ii) 各 $\mathcal B_j$ は $Y$ の開集合からなる CP 族（空族を許す）である。(iii) 全ての $y\in Y$ と、$y$ を含む $Y$ の全ての開集合 $W$ に対し、ある $j$ と $U\in\mathcal B_j$ で $y\in U\subseteq\operatorname{cl}_YU\subseteq W\cap g(\{y\},j)$ となるものがある。
このとき次が成り立つ。
(1) 距離化可能な空間（空空間を許す）は全て (P★) を満たす。
(2) $(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）とし、$X=\bigcup_{k\in\mathbb N}Y_k$ で、各 $Y_k$ は $X$ の閉集合（$Y_k=\emptyset$ を許す）、各部分空間 $Y_k$ は (P★) を満たすとする。このとき $X$ は $M_1$ 空間（`Proj.IsM1`）である。
（(iii) から $\bigcup_j\mathcal B_j$ は $Y$ の σ-CP 開基なので、(P★) を満たす $T_3$ 空間は $M_1$ である。逆に、全ての $M_1$ 空間が (P★) を満たすかどうかは未確認で、主張しない。）

## L-0421 [非形式検証済み/未着手] deps=['L-0013', 'L-0025'] 証明: ledger/proofs/L-0421.md
仮定: ['X は M_3 空間', 'F は閉集合、P は F を含む開集合の族', 'H_t は離散閉族', '(α)(β) が X∖F の全ての点と全ての部分族で成り立つ']
$X$ を $M_3$ 空間（`SPEC.md` §2.6）、$F\subseteq X$ を閉集合、$\mathcal P$ を $F$ を含む開集合の族、$\mathcal H_t$（$t\in\mathbb N=\{0,1,2,\dots\}$）を離散な閉集合族とし、$\mathcal H:=\bigcup_t\mathcal H_t$ とする。全ての $p\in X\setminus F$ と全ての $\mathcal P'\subseteq\mathcal P$ で次の (α)(β) が成り立つとする（空の $\mathcal P'$ では和は $\emptyset$、共通部分は $X$）。(α) $p\notin\bigcup\mathcal P'$ ならば、ある $H\in\mathcal H$ で $p\in H$、$H\cap\bigcup\mathcal P'=\emptyset$。(β) $p\in\bigcap\mathcal P'$ ならば、ある $H\in\mathcal H$ で $p\in H\subseteq\bigcap\mathcal P'$。このとき各 $P\in\mathcal P$ に開集合 $V_P$（$F\subseteq V_P\subseteq P$）を対応させて、全ての開集合 $G\supseteq F$ に対し族 $\{V_P\cap G\}_{P\in\mathcal P}$ が CP（任意の部分族の和の閉包が各元の閉包の和に等しい）になるようにできる。

## L-0422 [非形式検証済み/未着手] deps=['L-0419', 'L-0420', 'L-0025', 'L-0035', 'L-0100', 'L-0146'] 証明: ledger/proofs/L-0422.md
仮定: ['X は M_3 空間', 'pr_j (j≤N) は連続', '各 W_j は距離化可能な閉部分空間の可算和（閉であることを使う）']
$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6）、$N\ge 1$ とし、$pr_j:X\to W_j$（$1\le j\le N$）を連続写像とする。各 $W_j$ は、部分空間として距離化可能な閉集合 $Z_{j,k}$（$k\in\mathbb N$、空を許す）の和であるとする。このとき $X$ の位相 $\sigma\subseteq\tau$ と次のデータがある。(a) 全ての $pr_j$ は $\sigma$ について連続。(b) $\sigma$-閉集合からなる $\tau$-離散な族 $\mathfrak F_k$（$k\in\mathbb N$）で、$p\in O\in\sigma$ ならば、ある $F\in\bigcup_k\mathfrak F_k$ で $p\in F\subseteq O$。(c) $\tau$-離散な $\tau$-閉集合族の可算和 $\mathcal H$ と、全ての $\sigma$-閉集合 $F$ と $\sigma$-開集合 $V\supseteq F$ に対する $\tau$-開集合 $P(F,V)$ で、$F\subseteq P(F,V)\subseteq V$ を満たし、さらに全ての $\sigma$-閉集合 $F$、全ての $p\in X\setminus F$、$F$ を含む $\sigma$-開集合の全ての族 $\mathcal V'$ について次が成り立つもの：(α) $p\notin\bigcup_{V\in\mathcal V'}P(F,V)$ ならば、ある $H\in\mathcal H$ で $p\in H$ かつ $H\cap\bigcup_{V\in\mathcal V'}P(F,V)=\emptyset$。(β) 全ての $V\in\mathcal V'$ で $p\in P(F,V)$ ならば、ある $H\in\mathcal H$ で $p\in H$ かつ全ての $V\in\mathcal V'$ で $H\subseteq P(F,V)$。

## L-0423 [非形式検証済み/未着手] deps=['L-0421', 'L-0422', 'L-0002', 'L-0005', 'L-0025', 'L-0377'] 証明: ledger/proofs/L-0423.md
仮定: ['X は M_3 空間', 'X は、距離化可能な閉部分空間の可算和である空間の高々可算積に埋め込める']
位相空間は `Type 0` のものとする。(1) $X$ を $M_3$ 空間（`SPEC.md` §2.6、空を許す）とする。高々可算集合 $J$ と位相空間の族 $\{W_j\}_{j\in J}$ があり、各 $W_j$ は部分空間として距離化可能な閉集合の可算和（空集合を許す）で、$X$ は $\prod_{j\in J}W_j$ に位相埋め込みできるとする（パラコンパクト性も分離公理も $W_j$ に仮定しない）。このとき $X$ は $M_1$ 空間（`Proj.IsM1`）である。(2) [L-0069] の $\mu$-空間の定義の「$F_\sigma$-距離化可能」を「距離化可能な閉部分空間の可算和」と読むと、$M_3$ である $\mu$-空間は $M_1$ 空間で、$M_3$ である $\mu$-空間の任意の部分空間も $M_1$ 空間である。(3) 同じ読みの下で、命題 (T)「全ての $M_1$ 空間は $\mu$-空間である」を仮定すれば、全ての $M_3$ 空間は $M_1$ 空間である。（(T) の真偽は主張しない。）

## X-0122 行き止まり
空でない $M_3$ 空間は、内部が空で、部分空間として $M_1$ である閉集合の可算和にはならない。（これが真なら、閉 $M_1$ 部分空間の可算和である $M_3$ 空間が $M_1$ であることを、「各片と $K_H(X)$ の共通部分は $K_H(X)$ で内部が空」という情報と可算被覆だけから導けることになる。）
反例/理由: $X=\mathbb Q$（通常の位相）、$F_n=\{q_n\}$（$\mathbb Q$ の番号付け）。$X$ は空でない $M_3$ 空間で、各 $F_n$ は閉、部分空間として $M_1$（1 点空間）、内部が空であり、$X=\bigcup_nF_n$。したがって、局所有限族で使えた議論（内部が空な閉集合の有限和は内部が空。候補 L-0357）は、可算族にはそのまま広がらない。$\mathbb Q$ は $M_1$ なので、「閉 $M_1$ 部分空間の可算和である $M_3$ 空間は $M_1$」の反例ではない。この主張の真偽は未確認である。

## X-0124 行き止まり
$M_3$ 空間で $M_1$ でないもの $X$ で、高々可算個の位相空間の積 $\prod_{j\in J}W_j$ に位相埋め込みでき、因子が次の (i) または (ii) を満たすものが存在する。(i) 有限個の $j$ を除いて $W_j$ は距離化可能で、残りの有限個の $W_j$ は $F_\sigma$-距離化可能（部分空間として距離化可能な閉集合の可算和）である。(ii) 全ての $W_j$ が、$M_0$ 空間（clopen 集合からなる $\sigma$-閉包保存開基を持つ $T_3$ 空間）か距離化可能空間である（どちらの型の因子も無限個あってよい）。
反例/理由: 存在しない（否定の証明）。(i) では、$X$ は $F_\sigma$-距離化可能になるので、[L-0264](2) より $M_1$ である（候補 L-0362）。(ii) では、$M_0$ の因子の積 $A$ は [L-0068] より $M_0$、距離化可能な因子の積 $B$ は距離化可能なので第一可算 $M_3$ であり、[L-0174] より $A\times B$ の任意の部分空間は $M_1$ である。

