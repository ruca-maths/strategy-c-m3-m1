## L-0433 [非形式検証済み/未着手] deps=['L-0002', 'L-0005', 'L-0157'] 証明: ledger/proofs/L-0433.md
仮定: ['$X$ は `Type 0` の $M_3$ 空間', '$X$ は逐次、Fréchet–Urysohn、k-空間のどれか']
位相空間は `Type 0` のものとする。$X$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）とし、次の 3 条件のどれか 1 つを満たすとする。(a) $X$ は逐次空間（列閉な部分集合は全て閉）。(b) $X$ は Fréchet–Urysohn 空間（$x\in\operatorname{cl}B$ ならば $B$ の点列で $x$ に収束するものがある）。(c) $X$ は k-空間、すなわち部分集合 $A\subseteq X$ は、全てのコンパクト部分集合 $C\subseteq X$ で $A\cap C$ が $C$ で閉ならば、$X$ で閉である。このとき $X$ は逐次空間であり、かつ WAP である。ここで WAP とは、閉でない任意の $A\subseteq X$ に対し、点 $p\in\operatorname{cl}A\setminus A$ と $F\subseteq A$ で $\operatorname{cl}F=F\cup\{p\}$ となるものがあることをいう。

## L-0432 [非形式検証済み/未着手] deps=['L-0005', 'L-0184', 'L-0188', 'L-0254', 'L-0281', 'L-0290', 'L-0317', 'L-0370', 'L-0397'] 証明: ledger/proofs/L-0432.md
仮定: ['$X$ は `Type 0` の $M_3$ 空間', '$X$ は WAP（主張の文の定義）']
位相空間は `Type 0` のものとする。位相空間 $X$ が **WAP** であるとは、$X$ の閉でない任意の部分集合 $A$ に対し、点 $p\in\operatorname{cl}A\setminus A$ と部分集合 $F\subseteq A$ で $\operatorname{cl}F=F\cup\{p\}$ となるものがあることをいう。性質 (P) は [L-0370] の定義（全ての開集合 $O$ と全ての $p\in\operatorname{cl}O\setminus O$ に対し、閉集合からなる閉包保存族 $\mathcal B$ で、$p$ の任意の開近傍 $U$ に $p\in B\subseteq U$ となる $B\in\mathcal B$ があり、全ての $B\in\mathcal B$ が $B=\operatorname{cl}(B\cap O)$ を満たすものが存在する）とする。このとき、WAP である全ての $M_3$ 空間 $X$（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）は、性質 (P) を持ち、かつ $M_1$ 空間（`Proj.IsM1`）である。

## L-0264 [非形式検証済み/未着手] deps=['L-0002', 'L-0053', 'L-0151', 'L-0182', 'L-0263'] 証明: ledger/proofs/L-0264.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\\emptyset$ を許す）である。', '(1) では $X$ は閉集合列 $\\{Y_k\\}$ の和で、各 $Y_k$ に対して (a)–(d) を満たす写像 $M^{(k)}$ が存在する（$Y_k$ の距離化可能性は仮定しない）。', '(2) では $X$ は、部分空間として距離化可能な閉集合の可算和である。']
$\mathbb N=\{0,1,2,\dots\}$ とする。位相空間 $X$ の添字付き部分集合族 $\{A_i\}_{i\in I}$ が CP とは、すべての $J\subseteq I$ で $\operatorname{cl}\bigcup_{i\in J}A_i=\bigcup_{i\in J}\operatorname{cl}A_i$ となることをいう。$C_{\mathrm{CP}}(X)$ は、CP である開近傍基（開集合の CP 族で、全元が $p$ を含み、$p$ の任意の開近傍がその元を含むもの）を持つ点 $p\in X$ の全体とする。$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）とする。
(1)（貼り合わせ）$\{Y_k\}_{k\in\mathbb N}$ を $X$ の閉集合の列で $X=\bigcup_kY_k$ とする。各 $k$ について、$X$ の閉集合の対 $(D,F)$ に $X$ の部分集合を対応させる写像 $M^{(k)}$ が存在して、$Z:=Y_k$、$M:=M^{(k)}$ として次の (a)–(d) を満たすと仮定する。(a) $M(D,F)\cap F=\emptyset$。(b) $(D\cap Z)\setminus F\subseteq\operatorname{int}M(D,F)$。(c) 閉集合の対の族 $\{(D_i,F_i)\}_{i\in I}$ で $\{D_i\}_{i\in I}$ が CP なら、$\{D_i\cup M(D_i,F_i)\}_{i\in I}$ は閉集合からなる CP 族である。(d) $M(D,F)\cap Z\subseteq\operatorname{cl}\operatorname{int}M(D,F)$。このとき $C_{\mathrm{CP}}(X)=X$ である。
(2)（$F_\sigma$-距離化可能な $M_3$ 空間）$X=\bigcup_{k\in\mathbb N}Y_k$ で、各 $Y_k$ が $X$ の閉集合かつ部分空間として距離化可能（$Y_k=\emptyset$ を許す）ならば、$C_{\mathrm{CP}}(X)=X$ であり、`Proj.IsM1(X)` が成り立つ。

## L-0265 [非形式検証済み/未着手] deps=['L-0002', 'L-0005', 'L-0179', 'L-0181', 'L-0184', 'L-0188', 'L-0189', 'L-0243', 'L-0246', 'L-0252', 'L-0263', 'L-0264'] 証明: ledger/proofs/L-0265.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\\emptyset$ を許す）である。', '(1) では $W\\in\\tau$、$W\\cap K_{\\mathrm{cl}}\\neq\\emptyset$。(2) では $A_H(X)=\\emptyset$。(3) では `¬Proj.IsM1(X)`。(4) では $K_{\\mathrm{cl}}\\neq\\emptyset$。']
位相空間が **$F_\sigma$-距離化可能**とは、その空間の閉集合の可算和 $\bigcup_{k\in\mathbb N}Y_k$ として表され、各 $Y_k$ が部分空間位相で距離化可能であることをいう（$Y_k=\emptyset$ を許す）。空間 $Z$ に対し、$A_H(Z)$、$K_H(Z)=Z\setminus A_H(Z)$、$C_{\mathrm{CP}}(Z)$ は `[L-0188]` の定義、残余核 $R_Z(Z)$ は `[L-0179]`（`[L-0189]`）の定義による。$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）とし、$K_{\mathrm{cl}}:=\operatorname{cl}_X(K_H(X))$ とおく。
(1) $W\in\tau$ が $W\cap K_{\mathrm{cl}}\neq\emptyset$ を満たすならば、部分空間 $W\cap K_{\mathrm{cl}}$ は $F_\sigma$-距離化可能でない。
(2) $A_H(X)=\emptyset$ ならば、$X$ の空でない開部分空間はどれも $F_\sigma$-距離化可能でない。
(3) $X$ が $M_1$ 空間でないならば、$R_X(X)\neq\emptyset$ であり、$R_X(X)$ の任意の点の任意の開近傍 $W$ に対し、$W\cap K_{\mathrm{cl}}$ は $F_\sigma$-距離化可能でない。
(4) $K_{\mathrm{cl}}\neq\emptyset$ ならば、$F:=K_{\mathrm{cl}}$ に対して `[L-0243]` の条件 (1)–(3) を満たす族 $\{K_{k,\alpha}:k\in\mathbb N,\ \alpha\in I_k\}$ は存在しない。したがって、`[L-0246]`(1) の仮定と `[L-0252]`(2) の仮定を満たす空間は存在しない。

## L-0358 [非形式検証済み/未着手] deps=['L-0188', 'L-0281', 'L-0356'] 証明: ledger/proofs/L-0358.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\\emptyset$ を許す）である。', '各 $F_n$ は $X$ の閉集合で、部分空間として $M_1$ である（$F_n=\\emptyset$ を許す）。', '(1) では $K_H(X)\\subseteq\\bigcup_nF_n$、(2)(3) では $\\operatorname{cl}_XK_H(X)\\subseteq\\bigcup_nF_n$ である。(3) ではさらに $\\operatorname{cl}_XK_H(X)$ が Baire 空間である。']
$K_H(X)=X\setminus A_H(X)$ は [L-0188] の定義による。空間が第一類とは、それ自身の中で内部が空な閉集合の可算和であることをいい、Baire 空間とは、可算個の稠密開集合の共通部分が常に稠密であることをいう（空空間は Baire である）。$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）、$(F_n)_{n\in\mathbb N}$ を $X$ の閉集合の列で、各部分空間 $F_n$ が $M_1$ 空間（`Proj.IsM1`）であるものとする。$K:=K_H(X)$、$\bar K:=\operatorname{cl}_XK$ に部分空間位相を入れる。
(1) $K\subseteq\bigcup_nF_n$ ならば、$K$ は第一類空間である。さらに $X$ が $M_1$ でなければ $K\neq\emptyset$ である。
(2) $\bar K\subseteq\bigcup_nF_n$ ならば、$\bar K$ は第一類空間で、$\bar K$ の空でない開部分空間はどれも Baire 空間でない。
(3) $\bar K\subseteq\bigcup_nF_n$ で（たとえば $X=\bigcup_nF_n$ で）、$\bar K$ が Baire 空間ならば、$X$ は $M_1$ である。
（$X=\bigcup_nF_n$ だけから $X$ が $M_1$ であるとは主張しない。）

## L-0425 [非形式検証済み/未着手] deps=['L-0002', 'L-0005', 'L-0188', 'L-0272', 'L-0281', 'L-0423'] 証明: ledger/proofs/L-0425.md
仮定: ['Y は M_3 空間（空を許す）', '(2) では部分空間 cl_Y K_H(Y) が型 𝔅']
位相空間は `Type 0` のものとする。$K_H(Z)$ は [L-0188] の定義による。「空間 $Z$ が型 $\mathfrak B$」とは、高々可算個の空間 $W_j$ があり、各 $W_j$ が部分空間として距離化可能な閉集合の可算和（空集合を許す。$W_j$ に分離公理は課さない）で、$Z$ が $\prod_jW_j$ に位相埋め込みできることをいう。$Y$ を $M_3$ 空間（`SPEC.md` §2.6、空を許す）とし、$K:=\operatorname{cl}_YK_H(Y)$ に部分空間位相を入れる。このとき次が成り立つ。(1) 部分空間 $K$ の空でない開集合 $V$ は、どれも $M_1$ 空間でなく、型 $\mathfrak B$ でもない。(2) $K$ が型 $\mathfrak B$ ならば、$K_H(Y)=\emptyset$ であり、$Y$ は $M_1$ 空間である。

## X-0148 行き止まり
孤立点の全体 $I$ が稠密な全ての `Type 0` の $M_3$ 空間 $Y$（clopen 開基を持つ距離空間への連続単射を持つものに限っても）で、$\delta'^\infty(I)=Y$ が成り立つ。ここで $\delta'(A):=A\cup\{p:\exists E\subseteq A,\ p\in\operatorname{cl}E\subseteq A\cup\{p\}\}$、$\delta'^\infty(I)$ はその超限反復。（したがって「全ての $M_3$ 空間は WAP である」も偽。残り $Y\setminus\delta'^\infty(I)$ が常に $\sigma$-離散である、という修正形も偽。）
反例/理由: $Y=\mathbb Q\times\{0,1\}$。$\mathbb Q\times\{1\}$ の点は孤立させ、$(x,0)$ の基本近傍を $W(U,N):=(U\times\{0\})\cup((U\setminus N)\times\{1\})$（$U$ は $x$ を含む $\mathbb Q$ の開集合、$N\subseteq\mathbb Q$ は疎集合）とする。$Y$ は可算な $M_3$ 空間（よって [L-0021] より $M_1$）で、$I=\mathbb Q\times\{1\}$ は稠密、$\delta'(I)=I\ne Y$。$\mathbb Q$ を $\mathbb Q\times 2^{\mathbb N}$ に替えると残り $Y\setminus I\cong\mathbb Q\times2^{\mathbb N}$ は $\sigma$-離散でない。別の例は R35-P2（$\mathbb Q\times\{0\}$ に集積する格子点を足し、集積点集合が散在な部分を除いた近傍を入れた空間）。いずれも $M_1$ であり、主定理の反例ではない。

