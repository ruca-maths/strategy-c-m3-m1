# M_1 判定に関わる一般の補題（R55 part8）
（主張は全文。索引は m1_criteria_R55_index.md）

## L-0274 [非形式検証済み/未着手]
以下 $\mathbb N:=\{0,1,2,\dots\}$ とし、単一 CP 族・$\sigma$-CP 族・$A_H,K_H,C_{\mathrm{CP}},E_{\neg\mathrm{CP}}$ は `[L-0184]`、$I_F(\cdot)$ は `[L-0178]`、$R_F(F)$ は `[L-0179]`、$Z_0(F)$ は `[L-0216]` の通りに定める。$(Z,\tau_Z)$ を $M_2$ 空間（`SPEC.md` §2.5。`[L-0127]`(1) より $M_3$ 空間でもある。`[L-0006]` と `[L-0146]` より $M_1$ 空間は $M_2$ 空間なので、特別な場合として $M_1$ 空間を含む。$M_2$ 空間が $M_1$ 空間であるとは主張していない）とし、$F\subseteq Z$ を、$Z\setminus F$ の全ての点が $Z$ の孤立点である閉集合とする（$Z=\emptyset$、$F=\emptyset$、$F=Z$ を許す）。`[L-0037]` により写像 $\kappa:\tau_F\to\tau_Z$ を固定する（$\kappa(V)\cap F=V$、$V_1\cap V_2=\emptyset\Rightarrow\kappa(V_1)\cap\kappa(V_2)=\emptyset$、$V_1\subseteq V_2\Rightarrow\kappa(V_1)\subseteq\kappa(V_2)$）。各 $B\in\tau_Z$ に対し $B^\#\in\tau_Z$ を、$B\cap F=\emptyset$ なら $\emptyset$、$B\cap F\neq\emptyset$ なら $B\cap\kappa(B\cap F)$ と定める。$\mathcal B\subseteq\tau_Z$ に対し $\mathcal B^\#:=\{B^\#:B\in\mathcal B\}$、$\mathcal B|_F:=\{B\cap F:B\in\mathcal B\}$ とおき、漏出集合を $\operatorname{Leak}_F(\mathcal B):=\bigcup_{B\in\mathcal B}\bigl((\operatorname{cl}_Z(B)\cap F)\setminus\operatorname{cl}_F(B\cap F)\bigr)$、本質的漏出集合を $L_F^{\mathrm{ess}}(\mathcal B):=\bigcup_{\mathcal S\subseteq\mathcal B}\bigl(\operatorname{cl}_F(\bigcup_{B\in\mathcal S}(B\cap F))\setminus\bigcup_{B\in\mathcal S}\operatorname{cl}_F(B\cap F)\bigr)$ とする。このとき次が成り立つ。
(1)（境界保存性）全ての $B\in\tau_Z$ に対し $B^\#\in\tau_Z$、$B^\#\subseteq B$、$B^\#\cap F=B\cap F$、$\operatorname{cl}_Z(B^\#)\cap F=\operatorname{cl}_F(B^\#\cap F)$。
(2)（収縮の CP 性）任意の $\mathcal B\subseteq\tau_Z$ に対し、次の 3 条件は同値である：$\mathcal B^\#$ が $Z$ で単一 CP 開族である；$\mathcal B|_F$ が $F$ で単一 CP 開族である；$L_F^{\mathrm{ess}}(\mathcal B)=\emptyset$。
(3)（漏出の包含と残余核）任意の単一 CP 開族 $\mathcal B_n\subseteq\tau_Z$ に対し $L_F^{\mathrm{ess}}(\mathcal B_n)\subseteq\operatorname{Leak}_F(\mathcal B_n)\subseteq F$。さらに、$\mathcal B=\bigcup_{n\in\mathbb N}\mathcal B_n\subseteq\tau_Z$（各 $\mathcal B_n$ は $Z$ の単一 CP 開族）が $F$ の全点の局所開基をなす（$\forall x\in F,\ \forall U\in\tau_Z,\ (x\in U\Rightarrow\exists n\in\mathbb N,\ \exists B\in\mathcal B_n,\ x\in B\subseteq U)$）とし、$E:=\operatorname{cl}_F(\bigcup_{n\in\mathbb N}L_F^{\mathrm{ess}}(\mathcal B_n))\subseteq F$ とおくならば、$I_F(F\setminus E)$ が成り立ち $R_F(F)\subseteq E$ である。$E=\emptyset$ の場合には、`Proj.IsM1(F)` が成り立ち、$\mathcal O_n:=\mathcal B_n^\#$ が `[L-0139]`(2)(iv) の条件（各 $\mathcal O_n$ が $Z$ の単一 CP 開族で境界保存 $\operatorname{cl}_Z(O)\cap F\subseteq\operatorname{cl}_F(O\cap F)$ を満たし、$\bigcup_n\mathcal O_n$ が $F$ の全点の局所開基をなす）を満たす。
(4)（零次元の $F$ で漏出が局所距離化可能な場合）(3) の設定で、さらに $Z_0(F)=F$ であり、かつ $E$ が局所的に $\sigma$-局所有限開基を持つ（すなわち $\forall p\in E,\ \exists O_p\in\tau_E,\ p\in O_p$ で、部分空間 $(O_p,\tau_{O_p})$ が $\sigma$-局所有限な開基を持つ）ならば、`Proj.IsM1(F)`、$C_{\mathrm{CP}}(F)=F$、および `[L-0139]`(2)(iv) が成り立つ。

## L-0275 [非形式検証済み/未着手]
$\mathbb N=\{0,1,2,\dots\}$ とする。添字付き部分集合族 $\{A_i\}_{i\in I}$ が CP とは、全ての $J\subseteq I$ で $\operatorname{cl}\bigcup_{i\in J}A_i=\bigcup_{i\in J}\operatorname{cl}A_i$ となることをいう。$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）とし、$A_H(X)$、$K_H(X)=X\setminus A_H(X)$、$C_{\mathrm{CP}}(X)$ は `[L-0188]` の定義による。$\operatorname{cl},\operatorname{int}$ は $X$ でとる。$Q\subseteq X$ に対し $$\Gamma(Q):=\operatorname{cl}(\operatorname{int}Q)\cup\operatorname{cl}(Q\cap A_H(X))$$ とおく。閉集合 $Y\subseteq X$ と、$X$ の閉集合の対 $(D,F)$ の全てに集合 $M(D,F)\subseteq X$ を対応させる写像 $M$ について、次の条件を考える。
(a) 全ての $(D,F)$ で $M(D,F)\cap F=\emptyset$。
(c) 閉集合の対の添字付き族 $\{(D_i,F_i)\}_{i\in I}$ で $\{D_i\}_{i\in I}$ が CP なら、$\{D_i\cup M(D_i,F_i)\}_{i\in I}$ は閉集合からなる CP 族である。
(e) 全ての $(D,F)$ で、$Q:=D\cup M(D,F)$ とおくと $(Q\cap Y\cap K_H(X))\setminus F\subseteq\Gamma(Q)$。
このとき次が成り立つ。
(1) $X$ の閉集合の列 $\{Y_k\}_{k\in\mathbb N}$ で $X=\bigcup_kY_k$ となるものと、各 $k$ で $Y:=Y_k$ について (a)(c)(e) を満たす写像 $M^{(k)}$ が存在するならば、$C_{\mathrm{CP}}(X)=X$ であり、`Proj.IsM1(X)` が成り立つ。
(2) (1) の仮定を満たす $\{Y_k\}$、$\{M^{(k)}\}$ が存在することと、$K_H(X)=\emptyset$ とは同値である（どちらが成り立つかは主張しない）。
(3) $M$ が (a)(c) と、(b) 全ての $(D,F)$ で $(D\cap Y)\setminus F\subseteq\operatorname{int}M(D,F)$、(d) 全ての $(D,F)$ で $M(D,F)\cap Y\subseteq\operatorname{cl}\operatorname{int}M(D,F)$ を満たすならば、$M$ は (e) を満たす。

## L-0281 [非形式検証済み/形式検証済み]
$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）とし、$A_H(X)$、$K_H(X)=X\setminus A_H(X)$、$C_{\mathrm{CP}}(X)$ は `[L-0188]`、述語 $I_X(\cdot)$ は `[L-0178]`、残余核 $R_X(X)=X\setminus\bigcup\{W\in\tau:I_X(W)\}$ は `[L-0179]` の定義による。このとき次が成り立つ。
(1) この $X$ について、次の 3 条件は互いに同値である：`Proj.IsM1(X)`（`SPEC.md` §2.4）；$C_{\mathrm{CP}}(X)=X$；$K_H(X)=\emptyset$。
(2) $R_X(X)=\operatorname{cl}_X(K_H(X))$。
（(1) は、与えられた $M_3$ 空間について 3 条件の真偽が一致することを述べるだけで、全ての $M_3$ 空間でこれらが成り立つかどうかは主張しない。$M_1$ 空間は `[L-0006]` より $M_3$ 空間なので、(1) から、$M_1$ 空間の全ての点は単一 CP 開近傍基を持つ。）

## L-0285 [非形式検証済み/未着手]
空間 $Z$ に対し、$A_H(Z)$ と $K_H(Z)=Z\setminus A_H(Z)$ は `[L-0188]` の定義による。部分集合には部分空間位相を入れる。$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）とする。
(1) 各 $s\in K_H(X)$ に対し、$X$ の閉集合 $C$ で、$s\in C\subseteq K_H(X)$ かつ $A_H(C)=\emptyset$ となるものが存在する（$A_H(C)$ は部分空間 $C$ についてとる。$C$ は `[L-0005]` より空でない $M_3$ 空間である）。
(2) この $X$ について、次の 2 条件は同値である。(a) $X$ の全ての閉部分空間が $M_1$ 空間（`Proj.IsM1`）である。(b) $X$ の空でない全ての閉部分空間 $C$ で $A_H(C)\neq\emptyset$。
(3) 次の 2 命題は同値である（位相空間は `SPEC.md` §10 の通り `Type 0` に固定する）。(a) 全ての $M_3$ 空間は $M_1$ 空間である（`SPEC.md` §1 の肯定命題）。(b) 空でない全ての $M_3$ 空間 $Y$ で $A_H(Y)\neq\emptyset$。
（(2) と (3) は同値を述べるだけで、(a)、(b) のどれが成り立つかは主張しない。$K_H(X)\neq\emptyset$ となる $M_3$ 空間や、$A_H(Y)=\emptyset$ となる空でない $M_3$ 空間 $Y$ が存在するかどうかも主張しない。）

## L-0288 [非形式検証済み/未着手]
位相空間は `Type 0` のものとする。$\mathfrak S$ を、clopen 開基を持つ距離空間への連続単射を持つ $M_3$ 空間全体とし、$A_H$ は [L-0188] の定義による。次の 3 命題は互いに同値である。(a) 全ての $M_3$ 空間は $M_1$ 空間である（`SPEC.md` §1 の肯定命題）。(b) 全ての $Y\in\mathfrak S$ は $M_1$ 空間である。(c) 空でない全ての $Y\in\mathfrak S$ で $A_H(Y)\neq\emptyset$。さらに (a) が偽ならば、空でない $C\in\mathfrak S$ で、$A_H(C)=\emptyset$ かつ $C$ の空でない全ての開部分空間が第一類（それ自身の中で）であるものが存在する。（(a)〜(c) のどれが成り立つかは主張しない。）

## L-0289 [非形式検証済み/未着手]
位相空間は `Type 0` のものとする。$\mathfrak C_0$ を、clopen 集合からなる開基を持つ $M_3$ 空間の全体とし、$A_H$ は [L-0188] の定義による。(1) 次の 2 命題は同値である。(a) 全ての $X\in\mathfrak C_0$ は $M_1$ 空間である。(b) 空でない全ての $X\in\mathfrak C_0$ で $A_H(X)\neq\emptyset$。(2) (a) が偽ならば、空でない $C\in\mathfrak C_0$ で次を満たすものが存在する。$A_H(C)=\emptyset$。$C$ の空でない全ての開部分空間は第一類である。$C$ のどの点も可算な近傍基を持たない（とくに $C$ は孤立点を持たない）。（(a) の真偽は主張しない。）

## L-0294 [非形式検証済み/未着手]
$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）、$O\subseteq X$ を開集合、$M:=\partial O=\overline O\setminus O$（部分空間位相）、$p\in M$ とする。(P) at $(O,p)$ を次で定める：閉集合からなる閉包保存（CP）族 $\mathcal B$ で、$p$ の任意の開近傍 $U$ に対し $p\in B\subseteq U$ となる $B\in\mathcal B$ があり、全ての $B\in\mathcal B$ で $B=\overline{B\cap O}$ となるものが存在する。$(O,p)$ で (P) が成り立たないならば、次が全て成り立つ。(a) $M$ は $M_1$ でない $M_3$ 空間である。(b) $p$ は $M$ で CP 開近傍基を持たない。(c) $p\in R_M(M)$（残余核、[L-0179]）。(d) $p$ の $M$ での任意の開近傍 $W$ に対し、部分空間 $W\cap\mathrm{cl}_MK_H(M)$ は $F_\sigma$-距離化可能（部分空間として距離化可能な閉集合の可算和、[L-0265]）でない。ここで $K_H(M)=M\setminus A_H(M)$ は [L-0188] の定義による。特に、性質 (P) を持たない $M_3$ 空間があれば、$M_1$ でない $M_3$ 空間がある。（そのような空間の存在は主張しない。）

## L-0296 [非形式検証済み/未着手]
【定義】部分集合族が CP とは、任意の部分族 $\mathcal S$ で $\operatorname{cl}\bigcup\mathcal S=\bigcup_{S\in\mathcal S}\operatorname{cl}S$ となることをいう。$A_H(X)$ は `[L-0188]` の定義、$K_H(X):=X\setminus A_H(X)$ とする。開集合 $O$ と点 $p\in\operatorname{cl}O\setminus O$ について「$(O,p)$ で (P) が成り立つ」とは、閉集合からなる CP 族 $\mathcal B$ で、$p$ の任意の開近傍 $U$ に対し $p\in B\subseteq U$ となる $B\in\mathcal B$ があり、全ての $B\in\mathcal B$ が $B=\operatorname{cl}(B\cap O)$ を満たすものが存在することをいう。【主張】$X$ を $M_3$ 空間（`SPEC.md` §2.6）とする。(1) $K_H(X)$ が疎（$\operatorname{int}\operatorname{cl}K_H(X)=\emptyset$）で、$O:=X\setminus\operatorname{cl}K_H(X)$ と全ての $p\in\operatorname{cl}K_H(X)$ について $(O,p)$ で (P) が成り立つならば、$X$ は $M_1$ 空間である。(2) $E$ を CP 開近傍基（開集合の CP 族で、全元が点を含み、点の任意の開近傍がその元を含むもの）を持たない点の全体とする。$E$ が疎で、$O:=X\setminus\operatorname{cl}E$ と全ての $p\in\operatorname{cl}E$ について $(O,p)$ で (P) が成り立つならば、$X$ は $M_1$ 空間である。

## L-0298 [非形式検証済み/未着手]
【定義】部分集合族が CP とは、任意の部分族 $\mathcal S$ で $\operatorname{cl}\bigcup\mathcal S=\bigcup_{S\in\mathcal S}\operatorname{cl}S$ となることをいう。$A_H(X)$ は `[L-0188]` の定義、$K_H(X):=X\setminus A_H(X)$ とする。位相空間 $X$ が性質 (P) を持つとは、全ての開集合 $O$ と全ての点 $p\in\operatorname{cl}O\setminus O$ に対し、閉集合からなる CP 族 $\mathcal B$ で、$p$ の任意の開近傍 $U$ に対し $p\in B\subseteq U$ となる $B\in\mathcal B$ があり、全ての $B\in\mathcal B$ が $B=\operatorname{cl}(B\cap O)$ を満たすものが存在することをいう。位相空間は `Type 0` のものとする。【主張】次の (a)、(b) は同値である。(a) (P) を持つ全ての $M_3$ 空間は $M_1$ 空間である。(b) (P) を持つ空でない全ての $M_3$ 空間 $Y$ で $\operatorname{int}A_H(Y)\neq\emptyset$。さらに、(a) の反例が存在するならば、(P) を持ち $K_H(Y)$ が $Y$ で稠密な空でない $M_3$ 空間 $Y$ が存在する。（(a)、(b) のどちらが成り立つかは主張しない。）

## L-0317 [非形式検証済み/未着手]
CP とは閉包保存（任意の部分族の和の閉包が各元の閉包の和に等しい）をいう。開集合 $O$ と点 $p\in\operatorname{cl}O\setminus O$ について「$(O,p)$ で (P) が成り立つ」とは、閉集合からなる CP 族 $\mathcal B$ で、$p$ の任意の開近傍 $U$ に対し $p\in B\subseteq U$ となる $B\in\mathcal B$ があり、全ての $B\in\mathcal B$ が $B=\operatorname{cl}(B\cap O)$ を満たすものが存在することをいう。$A_H$ は [L-0188] の定義、$K_H(Z):=Z\setminus A_H(Z)$ とする。このとき次が成り立つ。
(1) $X$ が $M_3$ 空間（`SPEC.md` §2.6）で $(O,p)$ で (P) が成り立たないとする。$D\subseteq O$ を部分空間 $O$ の閉離散集合で $\operatorname{cl}D=D\cup(\operatorname{cl}O\setminus O)$ を満たすもの（[L-0290] により存在する）とし、$Y:=\operatorname{cl}D$ とする。このとき $Y$ は孤立点が稠密な $M_3$ 空間で、$p\in K_H(Y)$ であり、$Y$ は $M_1$ でない。
(2) $Y$ が $M_3$ 空間で、孤立点の全体 $D^*$ が稠密で、$Y$ が $M_1$ でないならば、ある $p\in Y\setminus D^*$ で $(D^*,p)$ の (P) が成り立たない。
(3) とくに、「(P) が成り立たない $(O,p)$ を持つ $M_3$ 空間が存在する」ことと「孤立点が稠密で $M_1$ でない $M_3$ 空間が存在する」ことは同値である。

## L-0319 [非形式検証済み/未着手]
CP とは閉包保存をいう。$A_H$ は [L-0188] の定義（開集合の CP 族 $\mathcal W$ で、全ての $W\in\mathcal W$ が $a\in\operatorname{cl}W$ を満たし、$a$ の任意の開近傍がある元を含むものがある点 $a$ の全体）とする。$X$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）で $\operatorname{cl}A_H(X)=X$ なるものとする。このとき次が成り立つ。
(1) $X$ の閉離散集合の増大列 $(D_n)_{n\in\mathbb N}$ で、$D:=\bigcup_nD_n\subseteq A_H(X)$ かつ $\operatorname{cl}D=X$ となるものがある。
(2) そのような任意の $(D_n)$ に対し、$\mathbb N_\infty$（$\mathbb N$ の一点コンパクト化）との積の部分空間 $Y:=X\times\{\infty\}\cup\{(d,n):d\in D_n\}$ を作ると、$(x,\infty)\in A_H(Y)$ ならば $x\in A_H(X)$。
(3) $X$ が $M_1$ でないならば、$Y$ は孤立点が稠密で $M_1$ でない $M_3$ 空間である。

## L-0331 [非形式検証済み/未着手]
$(X,\tau)$ を位相空間、$\theta$ を十分大きい正則基数、$M\prec H(\theta)$ を $X,\tau\in M$ である初等部分モデルとする。$X_M$ を、台集合が $X\cap M$、開基が $\{U\cap M:U\in\tau\cap M\}$ である位相空間とし、その閉包を $\mathrm{cl}_M$ と書く。CP（閉包保存）とは、任意の部分族の和の閉包が各元の閉包の和に等しいことをいう。$A_H(\cdot)$ は [L-0188] の定義とする。
(1) $A\subseteq X$、$A\in M$ ならば $\mathrm{cl}_M(A\cap M)=\mathrm{cl}_X(A)\cap M$。
(2) $\mathcal A\in M$ が $X$ の CP 族ならば、$\{A\cap M:A\in\mathcal A\cap M\}$ は $X_M$ の CP 族である。
(3) $X$ が $M_3$ 空間で層化写像 $S$ を $M$ の元にとれ、$X$ が $M_1$ 空間ならば、$X_M$ は $M_1$ 空間である。
(4) $p\in A_H(X)\cap M$ ならば $p\in A_H(X_M)$。
（$X_M$ の $M_1$ 性から $X$ の $M_1$ 性が出るという逆向きは主張しない。）

## L-0333 [非形式検証済み/未着手]
位相空間は `Type 0` のものとする。空間 $Z$ に対し、$A_H(Z)$、$K_H(Z)=Z\setminus A_H(Z)$ は [L-0188] の定義による。空間が可分とは高々可算な稠密部分集合を持つこと、可算ネットワークを持つとは、部分集合の高々可算な族 $\mathcal M$ で、任意の開集合 $O$ と $p\in O$ に対し $p\in M\subseteq O$ となる $M\in\mathcal M$ があるものを持つことをいう。
(1) $X$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）とする。$X$ の空でない全ての閉部分空間 $C$ で $A_H(C)\neq\emptyset$ ならば、$X$ は $M_1$ 空間（`Proj.IsM1`）である。
(2) 次の 3 命題は互いに同値である。(T) 空でない全ての可分な $M_3$ 空間 $Y$ で $A_H(Y)\neq\emptyset$。(S) 全ての可分な $M_3$ 空間は $M_1$ 空間である。(N) 可算ネットワークを持つ全ての $M_3$ 空間は $M_1$ 空間である。
（(T)、(S)、(N) の真偽は主張しない。）

## L-0337 [非形式検証済み/未着手]
空間 $Z$ に対し、$A_H(Z)$ と $K_H(Z)=Z\setminus A_H(Z)$ は [L-0188] の定義による。$T_s(Z)$ は、$Z\setminus\{y\}$ の点列で $y$ に収束するものがある点 $y\in Z$ の全体とする。$\sigma$-離散とは、高々可算個の、部分空間として離散な集合の和であることをいう（[L-0266]）。$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）とする。
(1) `Proj.IsM1(X)` であることと、$T_s(X)\subseteq A_H(X)$ は同値である。
(2) $A_H(X)=\emptyset$ ならば、$X$ の全ての空でない開集合 $O$ で、$O\cap T_s(X)$ は $\sigma$-離散でない（とくに非可算である）。
(3) $X$ の全ての高々可算な部分集合が $X$ で閉ならば、$T_s(X)=\emptyset$ で、`Proj.IsM1(X)` が成り立つ。
（$T_s(X)\not\subseteq A_H(X)$ となる $M_3$ 空間や、$A_H(X)=\emptyset$ となる空でない $M_3$ 空間が存在するかどうかは主張しない。）

## L-0339 [非形式検証済み/未着手]
位相空間は `Type 0` のものとする。空間 $Z$ に対し、$A_H(Z)$ は [L-0188] の定義により、$T_s(Z)$ は、$Z\setminus\{y\}$ の点列で $y$ に収束するものがある点 $y\in Z$ の全体とする。空間が可分とは高々可算な稠密部分集合を持つことをいう。次の 3 命題は互いに同値である。
(S) 空でない $M_3$ 空間 $X$ が $A_H(X)=\emptyset$ を満たすならば、$X$ の空でない閉集合 $E$ で、部分空間 $E$ が可分かつ $A_H(E)\neq E$ となるものがある。
(S') $M_3$ 空間 $X$ の可分な閉部分空間が全て $M_1$ 空間ならば、$X$ は $M_1$ 空間である。
(S_T) $M_3$ 空間 $X$ の可分な閉部分空間が全て $M_1$ 空間ならば、$T_s(X)\subseteq A_H(X)$。
（3 命題はどれも全ての $X$ についての全称命題として読む。真偽は主張しない。個々の $X$ についての同値は、(S') と (S_T) の間だけで主張できる。）

## L-0349 [非形式検証済み/形式検証済み]
位相空間の部分集合族が CP（閉包保存）であるとは、任意の部分族 $\mathcal S$ で $\operatorname{cl}\bigcup\mathcal S=\bigcup_{S\in\mathcal S}\operatorname{cl}S$ となることをいう。位相空間 $(X,\tau)$ に対し、次のように定める（[L-0188] と同じ定義）。
・$C_{\mathrm{CP}}(X)$ は、次を満たす点 $a\in X$ の全体：開集合からなる単一の CP 族 $\mathcal U\subseteq\tau$ で、全ての $U\in\mathcal U$ が $a\in U$ を満たし、$a\in O\in\tau$ ならば $U\subseteq O$ となる $U\in\mathcal U$ があるものが存在する。
・$A_H(X)$ は、次を満たす点 $a\in X$ の全体：開集合からなる単一の CP 族 $\mathcal W\subseteq\tau$ で、全ての $W\in\mathcal W$ が $a\in\operatorname{cl}W$ を満たし、$a\in O\in\tau$ ならば $W\subseteq O$ となる $W\in\mathcal W$ があるものが存在する。
・$K_H(X):=X\setminus A_H(X)$。
$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）とする。$X$ が $M_1$ 空間（`SPEC.md` §2.4 / `Proj.IsM1`）ならば、$C_{\mathrm{CP}}(X)=X$ であり、したがって $K_H(X)=\emptyset$ である。

## L-0355 [非形式検証済み/未着手]
空でない開集合の列 $(L_n)_{n\in\mathbb N}$ が点 $p$ に収束するとは、全ての $n$ で $y_n\in L_n$ となる任意の点列 $(y_n)$ が $p$ に収束することをいう。位相空間は `Type 0` のものとする。
(1) $Y$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$Y=\emptyset$ を許す）とする。$Y$ の孤立点でない全ての点に対し、それに収束する空でない開集合の列があるならば、$Y$ は $M_1$ 空間（`Proj.IsM1`）である。
(2) $\mathcal S$ を、逐次空間（列閉な部分集合が全て閉である空間）の全体、または Fréchet–Urysohn 空間（$x\in\operatorname{cl}B$ なら $B$ の点列で $x$ に収束するものがある空間）の全体とする。次の仮定 (E) が成り立つならば、$\mathcal S$ に属する全ての $M_3$ 空間は $M_1$ 空間である。
(E) $\mathcal S$ に属する空でない全ての $M_3$ 空間 $Y$ に、少なくとも 1 つの点 $p\in Y$ と、$p$ に収束する空でない開集合の列がある。
（(E) が真かどうかは、どちらの $\mathcal S$ についても未確認である。(2) は条件つきの主張である。）

## L-0356 [非形式検証済み/未着手]
空間 $Z$ に対し、$A_H(Z)$ と $K_H(Z)=Z\setminus A_H(Z)$ は [L-0188] の定義による。$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）、$F\subseteq X$ を閉集合で、部分空間 $F$ が $M_1$ 空間（`Proj.IsM1`）であるもの（$F=\emptyset$ を許す）とする。$K:=K_H(X)$、$\bar K:=\operatorname{cl}_XK$ とおき、部分空間位相を入れる。このとき次が成り立つ。
(0) $W\in\tau$ が $K\cap W\subseteq F$ を満たすならば、$K\cap W=\emptyset$。
(1) $K\cap F$ は空間 $K$ の閉集合で、$K$ での内部は空である。
(2) $\bar K\cap F$ は空間 $\bar K$ の閉集合で、$\bar K$ での内部は空である。
(3) とくに $A_H(X)=\emptyset$ ならば、$F$ の $X$ での内部は空である。
（$K_H(X)\neq\emptyset$ となる $M_3$ 空間が存在するかどうかは主張しない。）

## L-0357 [非形式検証済み/未着手]
$K_H(X)=X\setminus A_H(X)$ は [L-0188] の定義による。$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）とし、$X$ の閉集合の族 $\mathcal F$（濃度は任意、空族を許す）が次の 3 条件を満たすとする。(i) 各 $F\in\mathcal F$ について、部分空間 $F$ は $M_1$ 空間（`Proj.IsM1`）である。(ii) $\mathcal F$ は $X$ で局所有限である（各点に、$\mathcal F$ の有限個の元としか交わらない開近傍がある）。(iii) $K_H(X)\subseteq\bigcup\mathcal F$。このとき $X$ は $M_1$ 空間である。とくに、$M_3$ 空間 $X$ が有限個の閉集合の和 $X=F_0\cup\dots\cup F_m$ で、各部分空間 $F_i$ が $M_1$ ならば、$X$ は $M_1$ である。（可算個の閉 $M_1$ 部分空間の和の場合は主張しない。）

