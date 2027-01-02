## L-0005 [非形式検証済み/形式検証済み] deps=[] 証明: ledger/proofs/L-0005.md
仮定: ['$(X, \\tau)$ は $M_3$ 空間である（SPEC.md §2.6 / Proj.IsM3）。', '$Y \\subseteq X$ は部分空間位相 $\\tau_Y = \\{U \\cap Y : U \\in \\tau\\}$ を備える任意の部分集合である。']
任意の位相空間 $(X, \tau)$ が $M_3$ 空間であり、$Y \subseteq X$ が任意の部分集合であるとき、部分空間 $(Y, \tau_Y)$（ここで $\tau_Y := \{U \cap Y : U \in \tau\}$）も $M_3$ 空間である。

## L-0254 [非形式検証済み/未着手] deps=['L-0002', 'L-0007', 'L-0024', 'L-0035', 'L-0050', 'L-0182', 'L-0184'] 証明: ledger/proofs/L-0254.md
仮定: ['$(X, \\tau)$ は任意の $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X = \\emptyset$ を許す）である。', '$D \\subseteq A_H(X)$ は任意の部分集合（(2) ではさらに $X$ で稠密）である。']
以下 $\mathbb{N} := \{0, 1, 2, \dots\}$ とし、単一 CP 族・$A_H(X), K_H(X), C_{\mathrm{CP}}(X), E_{\neg\mathrm{CP}}(X)$ は `[L-0184]` の通りに定める。$(X, \tau)$ を任意の $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X = \emptyset$ を許す）、$D \subseteq A_H(X)$ を任意の部分集合（$D = \emptyset$ 許容）、$p \in X$ を任意の点とする。このとき次が成り立つ：(1)（$D$-痕跡 CP 復元定理）閉集合からなる単一 CP 族 $\mathcal{T} \subseteq \mathcal{P}(X)$ が存在して、(i) 全 $T \in \mathcal{T}$ で $T = \operatorname{cl}_X(T \cap D)$、(ii) 全 $T \in \mathcal{T}$ で $p \in T$、(iii) 任意の $O \in \tau$（$p \in O$）に対しある $T \in \mathcal{T}$ で $T \subseteq O$ を満たすならば、$p \in A_H(X)$ である。さらに (ii') 全 $T \in \mathcal{T}$ で $p \in \operatorname{int}_X(T)$ を満たすならば、$p \in C_{\mathrm{CP}}(X)$ である。(2)（稠密 $D \subseteq A_H(X)$ 下の完全特徴付け）さらに $D \subseteq A_H(X)$ が $X$ で稠密（$\operatorname{cl}_X(D) = X$）ならば、任意の $p \in X$ に対し：(2a) $p \in A_H(X) \iff$ 部分集合族 $\mathcal{A} \subseteq \mathcal{P}(X)$ が存在して (a1) 全 $A \in \mathcal{A}$ で $p \in \operatorname{cl}_X(A \cap D)$、(a2) 任意 $O \in \tau$（$p \in O$）に対しある $A \in \mathcal{A}$ で $A \subseteq O$、(a3) $\{\operatorname{cl}_X(A \cap D) : A \in \mathcal{A}\}$ が $X$ の単一 CP 閉族である；(2b) $p \in C_{\mathrm{CP}}(X) \iff$ (a2)(a3) および (a1') 全 $A \in \mathcal{A}$ で $p \in \operatorname{int}_X(\operatorname{cl}_X(A \cap D))$ を満たす部分集合族 $\mathcal{A} \subseteq \mathcal{P}(X)$ が存在する；(2c) 任意の $p \in E_{\neg\mathrm{CP}}(X)$ に対し、$X$ における $p$ のいかなる閉近傍基 $\mathcal{B}_p$（単一 CP 不問）をとっても、閉集合族 $\{\operatorname{cl}_X(B \cap D) : B \in \mathcal{B}_p\}$ は $X$ の単一 CP 族ではない（とくに $p$ は正則閉単一 CP 閉近傍基を持たない）。(3)（`[L-0183]` の回収）閉集合 $K \subseteq X$ と点 $p \in X$ が $K \setminus \{p\} \subseteq A_H(X)$ かつ $p \in \operatorname{cl}_X(K \setminus \{p\})$ を満たすならば $p \in A_H(X)$ であり、さらに $p \in \operatorname{int}_X(K)$ ならば $p \in C_{\mathrm{CP}}(X)$ である。

## L-0281 [非形式検証済み/未着手] deps=['L-0006', 'L-0151', 'L-0178', 'L-0179', 'L-0184', 'L-0188', 'L-0192', 'L-0280'] 証明: ledger/proofs/L-0281.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\\emptyset$ を許す）である。']
$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）とし、$A_H(X)$、$K_H(X)=X\setminus A_H(X)$、$C_{\mathrm{CP}}(X)$ は `[L-0188]`、述語 $I_X(\cdot)$ は `[L-0178]`、残余核 $R_X(X)=X\setminus\bigcup\{W\in\tau:I_X(W)\}$ は `[L-0179]` の定義による。このとき次が成り立つ。
(1) この $X$ について、次の 3 条件は互いに同値である：`Proj.IsM1(X)`（`SPEC.md` §2.4）；$C_{\mathrm{CP}}(X)=X$；$K_H(X)=\emptyset$。
(2) $R_X(X)=\operatorname{cl}_X(K_H(X))$。
（(1) は、与えられた $M_3$ 空間について 3 条件の真偽が一致することを述べるだけで、全ての $M_3$ 空間でこれらが成り立つかどうかは主張しない。$M_1$ 空間は `[L-0006]` より $M_3$ 空間なので、(1) から、$M_1$ 空間の全ての点は単一 CP 開近傍基を持つ。）

## L-0290 [非形式検証済み/未着手] deps=['L-0002', 'L-0005', 'L-0013', 'L-0035', 'L-0170'] 証明: ledger/proofs/L-0290.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間', '$O$ は $X$ の開集合']
$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）、$O\subseteq X$ を開集合（$O=\emptyset$ を許す）とし、$\partial O:=\overline O\setminus O$（閉包は $X$ でとる）とおく。このとき、部分空間 $O$ の閉かつ離散な部分集合 $D\subseteq O$ で $\overline D=D\cup\partial O$ を満たすものが存在する。さらに、$D$ の各点は部分空間 $D\cup\partial O$ の孤立点であり、$D$ は $D\cup\partial O$ で稠密である。

## L-0317 [非形式検証済み/未着手] deps=['L-0002', 'L-0005', 'L-0188', 'L-0281', 'L-0290', 'L-0299'] 証明: ledger/proofs/L-0317.md
仮定: ['(1) では X は M₃ 空間で (O,p) で (P) が成り立たない', '(2) では Y は孤立点が稠密で M₁ でない M₃ 空間']
CP とは閉包保存（任意の部分族の和の閉包が各元の閉包の和に等しい）をいう。開集合 $O$ と点 $p\in\operatorname{cl}O\setminus O$ について「$(O,p)$ で (P) が成り立つ」とは、閉集合からなる CP 族 $\mathcal B$ で、$p$ の任意の開近傍 $U$ に対し $p\in B\subseteq U$ となる $B\in\mathcal B$ があり、全ての $B\in\mathcal B$ が $B=\operatorname{cl}(B\cap O)$ を満たすものが存在することをいう。$A_H$ は [L-0188] の定義、$K_H(Z):=Z\setminus A_H(Z)$ とする。このとき次が成り立つ。
(1) $X$ が $M_3$ 空間（`SPEC.md` §2.6）で $(O,p)$ で (P) が成り立たないとする。$D\subseteq O$ を部分空間 $O$ の閉離散集合で $\operatorname{cl}D=D\cup(\operatorname{cl}O\setminus O)$ を満たすもの（[L-0290] により存在する）とし、$Y:=\operatorname{cl}D$ とする。このとき $Y$ は孤立点が稠密な $M_3$ 空間で、$p\in K_H(Y)$ であり、$Y$ は $M_1$ でない。
(2) $Y$ が $M_3$ 空間で、孤立点の全体 $D^*$ が稠密で、$Y$ が $M_1$ でないならば、ある $p\in Y\setminus D^*$ で $(D^*,p)$ の (P) が成り立たない。
(3) とくに、「(P) が成り立たない $(O,p)$ を持つ $M_3$ 空間が存在する」ことと「孤立点が稠密で $M_1$ でない $M_3$ 空間が存在する」ことは同値である。

## L-0355 [非形式検証済み/未着手] deps=['L-0005', 'L-0188', 'L-0281', 'L-0285', 'L-0353'] 証明: ledger/proofs/L-0355.md
仮定: ['(1) では、$Y$ は $M_3$ 空間で、孤立点でない全ての点に、それに収束する空でない開集合の列がある。', '(2) では、未解決の仮定 (E) をおく。(E) の真偽は未確認である。']
空でない開集合の列 $(L_n)_{n\in\mathbb N}$ が点 $p$ に収束するとは、全ての $n$ で $y_n\in L_n$ となる任意の点列 $(y_n)$ が $p$ に収束することをいう。位相空間は `Type 0` のものとする。
(1) $Y$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$Y=\emptyset$ を許す）とする。$Y$ の孤立点でない全ての点に対し、それに収束する空でない開集合の列があるならば、$Y$ は $M_1$ 空間（`Proj.IsM1`）である。
(2) $\mathcal S$ を、逐次空間（列閉な部分集合が全て閉である空間）の全体、または Fréchet–Urysohn 空間（$x\in\operatorname{cl}B$ なら $B$ の点列で $x$ に収束するものがある空間）の全体とする。次の仮定 (E) が成り立つならば、$\mathcal S$ に属する全ての $M_3$ 空間は $M_1$ 空間である。
(E) $\mathcal S$ に属する空でない全ての $M_3$ 空間 $Y$ に、少なくとも 1 つの点 $p\in Y$ と、$p$ に収束する空でない開集合の列がある。
（(E) が真かどうかは、どちらの $\mathcal S$ についても未確認である。(2) は条件つきの主張である。）

## L-0376 [非形式検証済み/未着手] deps=['L-0188', 'L-0254', 'L-0281'] 証明: ledger/proofs/L-0376.md
仮定: ['$Y$ は $M_3$ 空間。', '(2) では、ある順序数 $\\alpha$ で $A_\\alpha=Y$。']
$A_H(Y)$ は [L-0188] の定義（開集合の閉包保存族 $\mathcal W$ で、全ての $W\in\mathcal W$ が $a\in\operatorname{cl}W$ を満たし、$a$ の任意の開近傍がある元を含むものがある点 $a$ の全体）とする。$Y$ を $M_3$ 空間（`SPEC.md` §2.6）、$I$ を孤立点の全体とする。$A\subseteq Y$ に対し $\delta(A):=A\cup\{p\in Y:\exists E\subseteq A,\ p\in\operatorname{cl}E\subseteq E\cup\{p\}\}$ とおき、$A_0:=I$、$A_{\alpha+1}:=\delta(A_\alpha)$、極限順序数 $\lambda$ で $A_\lambda:=\bigcup_{\alpha<\lambda}A_\alpha$ と定める。このとき次が成り立つ。
(1) 全ての順序数 $\alpha$ で $A_\alpha\subseteq A_H(Y)$。
(2) ある順序数 $\alpha$ で $A_\alpha=Y$ ならば、$Y$ は $M_1$ 空間である。

## L-0397 [非形式検証済み/未着手] deps=['L-0005', 'L-0007', 'L-0009', 'L-0013', 'L-0024', 'L-0033', 'L-0035', 'L-0050', 'L-0186', 'L-0270', 'L-0297', 'L-0390', 'L-0391', 'L-0393', 'L-0396'] 証明: ledger/proofs/L-0397.md
仮定: ['X は (P) を持つ M_3 空間']
CP 族とは、任意の部分族の和の閉包が各元の閉包の和に等しい族をいう。性質 (P) は [L-0370] の定義（全ての開集合 $O$ と $p\in\operatorname{cl}O\setminus O$ に対し、閉集合の CP 族 $\mathcal B_0$ で、$p$ の任意の開近傍 $U$ に $p\in B\subseteq U$ となる元があり、全ての元が $B=\operatorname{cl}(B\cap O)$ を満たすものがある）とする。$X$ を (P) を持つ $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）とする。このとき次が成り立つ。(a) 全ての閉集合 $M\subseteq X$ は、正則閉集合からなる CP 族 $\mathcal Q$ で、全ての $Q\in\mathcal Q$ が $M\subseteq\operatorname{int}Q$ を満たし、$M$ を含む任意の開集合がある $Q\in\mathcal Q$ を含むものを持つ。(b) 全ての閉集合 $M$ は CP 外開基（開集合の CP 族で、全ての元が $M$ を含み、$M$ を含む任意の開集合がある元を含むもの）を持つ。(c) $X$ は $M_1$ 空間（`Proj.IsM1`）である。

## L-0400 [非形式検証済み/未着手] deps=['L-0370', 'L-0397'] 証明: ledger/proofs/L-0400.md
仮定: ['位相空間は Type 0']
位相空間は `Type 0` のものとする。CP とは閉包保存（任意の部分族の和の閉包が各元の閉包の和に等しい）をいう。性質 (P) は [L-0370] の定義（全ての開集合 $O$ と $p\in\operatorname{cl}O\setminus O$ に対し、閉集合の CP 族 $\mathcal B_0$ で、$p$ の任意の開近傍 $U$ に $p\in B\subseteq U$ となる元があり、全ての元が $B=\operatorname{cl}(B\cap O)$ を満たすものがある）とする。次が成り立つ。(1)（(H15)）(P) を持つ $M_3$ 空間は全て $M_1$ 空間である。(2) 「全ての $M_3$ 空間は $M_1$ 空間である」（`SPEC.md` §1 の肯定命題）と「孤立点の全体が稠密な $M_3$ 空間は全て $M_1$ 空間である」は同値である。(2) は (H15) を仮定しない同値であり、どちらの命題の真偽も主張しない。

## X-0113 行き止まり
$X$ を $M_3$ 空間、$p\in X$ を孤立点でない点とすると、$X$ の可分な閉部分空間 $E\ni p$ で、$p$ が $E$ の孤立点でないものがある（とくに、任意の $M_3$ 空間は可算緊密である。すなわち $p\in\operatorname{cl}A$ なら、高々可算な $C\subseteq A$ で $p\in\operatorname{cl}C$ となるものがある）。
反例/理由: $D:=\omega_1\times\mathbb N$、$D_n:=\omega_1\times\{0,\dots,n\}$、$\mathcal I:=\{A\subseteq D:\exists n,\ A\setminus D_n\text{ は高々可算}\}$ とし、$X:=D\cup\{p\}$ で、$D$ の点は孤立点、$p$ の近傍基は $\{\{p\}\cup(D\setminus A):A\in\mathcal I\}$ とする。$p$ は孤立点でなく $p\in\operatorname{cl}D$ だが、$X$ の可分な閉部分空間はどれも高々可算な離散空間である。
（範囲の限定：この $X$ は候補 L-0337(3) より $M_1$ で、$p\in A_H(X)$ である。したがって「$p\in K_H(X)$ なら、可分な閉集合 $E\ni p$ で $p\in K_H(E)$ となるものがある」という点ごとの反映の反例ではない。その主張の真偽は示されていない。）

## X-0120 行き止まり
逐次な $M_3$ 空間 $Y$ の孤立点でない点 $p$ には、必ず、空でない開集合の列 $(L_n)$ で「全ての $n$ で $y_n\in L_n$ となる任意の点列 $(y_n)$ が $p$ に収束する」を満たすものがある。（とくに、$p\in A_H(Y)$ ならばそのような列がある。）
反例/理由: [L-0018] の Arens 空間 $Y=S_2$ と $p=\infty$。$S_2$ は逐次な $M_3$ 空間（かつ $M_1$）で、$\infty$ は孤立点でなく $A_H(S_2)$ に属するが、$\infty$ に収束する空でない開集合の列は存在しない。否定されるのは「孤立点でない全ての点で」という全称形だけである。「空でない逐次 $M_3$ 空間には、そのような列を持つ点が少なくとも 1 つある」という存在形は、この例では否定されない（$S_2$ には孤立点がある）。Fréchet–Urysohn な $M_3$ 空間に限った全称形 (Q-F) も否定されない。どちらも未解決である。

