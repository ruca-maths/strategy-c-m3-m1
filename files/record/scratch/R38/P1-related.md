## L-0109 [非形式検証済み/未着手] deps=['L-0107', 'L-0108'] 証明: ledger/proofs/L-0109.md
仮定: ['各位相空間は `Type 0`（または任意の固定された宇宙）に属し、$M_1, M_2$ は `SPEC.md` §2.4, §2.5 に従う。']
ZFC において、次の 3 命題は互いに同値である：
- (i) すべての $M_2$ 空間は $M_1$ 空間（`Proj.IsM1`）である；
- (ii) すべての $M_1$ 空間 $(Z, \tau_Z)$ とすべての閉部分空間 $F \subseteq Z$ に対し、$(F, \tau_F)$ は $M_1$ 空間である；
- (iii) すべての $M_1$ 空間 $(Z, \tau_Z)$ と、$Z \setminus F$ のすべての点が $Z$ の孤立点となるすべての疎閉部分空間 $F \subseteq Z$ に対し、$(F, \tau_F)$ は $M_1$ 空間である。

## L-0293 [非形式検証済み/未着手] deps=['L-0002', 'L-0005', 'L-0290', 'L-0291', 'L-0292'] 証明: ledger/proofs/L-0293.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間', '$O$ は開集合で $p\\in\\overline O\\setminus O$', '$p$ は部分空間 $\\partial O$ で CP 開近傍基を持つ']
$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）、$O\subseteq X$ を開集合、$\partial O:=\overline O\setminus O$、$p\in\partial O$ とする。性質 (P) at $(O,p)$ を次で定める：閉集合からなる閉包保存（CP）族 $\mathcal B$ で、$p$ の任意の開近傍 $U$ に対し $p\in B\subseteq U$ となる $B\in\mathcal B$ があり、全ての $B\in\mathcal B$ で $B=\overline{B\cap O}$ となるものが存在する。（$M_3$ 空間が性質 (P) を持つとは、全ての開集合 $O$ と全ての $p\in\overline O\setminus O$ で (P) at $(O,p)$ が成り立つことをいう。）このとき、部分空間 $\partial O$ において $p$ が CP 開近傍基（開集合の CP 族で、全ての元が $p$ を含み、$p$ の任意の開近傍がある元を含むもの）を持てば、(P) at $(O,p)$ が成り立つ。

## L-0294 [非形式検証済み/未着手] deps=['L-0005', 'L-0179', 'L-0184', 'L-0188', 'L-0265', 'L-0281', 'L-0293'] 証明: ledger/proofs/L-0294.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間', '$O$ は開集合で $p\\in\\overline O\\setminus O$', '$(O,p)$ で (P) が成り立たない']
$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）、$O\subseteq X$ を開集合、$M:=\partial O=\overline O\setminus O$（部分空間位相）、$p\in M$ とする。(P) at $(O,p)$ を次で定める：閉集合からなる閉包保存（CP）族 $\mathcal B$ で、$p$ の任意の開近傍 $U$ に対し $p\in B\subseteq U$ となる $B\in\mathcal B$ があり、全ての $B\in\mathcal B$ で $B=\overline{B\cap O}$ となるものが存在する。$(O,p)$ で (P) が成り立たないならば、次が全て成り立つ。(a) $M$ は $M_1$ でない $M_3$ 空間である。(b) $p$ は $M$ で CP 開近傍基を持たない。(c) $p\in R_M(M)$（残余核、[L-0179]）。(d) $p$ の $M$ での任意の開近傍 $W$ に対し、部分空間 $W\cap\mathrm{cl}_MK_H(M)$ は $F_\sigma$-距離化可能（部分空間として距離化可能な閉集合の可算和、[L-0265]）でない。ここで $K_H(M)=M\setminus A_H(M)$ は [L-0188] の定義による。特に、性質 (P) を持たない $M_3$ 空間があれば、$M_1$ でない $M_3$ 空間がある。（そのような空間の存在は主張しない。）

## L-0297 [非形式検証済み/形式検証済み] deps=[] 証明: ledger/proofs/L-0297.md
仮定: ['$X$ は性質 (P) を持つ正則空間。', '$Y$ は $X$ の開集合、または $X$ の正則閉集合。']
【定義】部分集合族が CP とは、任意の部分族 $\mathcal S$ で $\operatorname{cl}\bigcup\mathcal S=\bigcup_{S\in\mathcal S}\operatorname{cl}S$ となることをいう。位相空間 $X$ が性質 (P) を持つとは、全ての開集合 $O$ と全ての点 $p\in\operatorname{cl}O\setminus O$ に対し、閉集合からなる CP 族 $\mathcal B$ で、$p$ の任意の開近傍 $U$ に対し $p\in B\subseteq U$ となる $B\in\mathcal B$ があり、全ての $B\in\mathcal B$ が $B=\operatorname{cl}(B\cap O)$ を満たすものが存在することをいう。【主張】$X$ を (P) を持つ正則空間とする。$Y\subseteq X$ が開部分空間、または正則閉部分空間（ある開集合 $W$ で $Y=\operatorname{cl}W$）ならば、部分空間 $Y$ も (P) を持つ。

## L-0299 [非形式検証済み/未着手] deps=['L-0002', 'L-0005', 'L-0188', 'L-0254'] 証明: ledger/proofs/L-0299.md
仮定: ['$O$ は $X$ の開集合、$p\\in\\operatorname{cl}O\\setminus O$。', '(1) では $X$ は正則空間で $p\\in A_H(\\operatorname{cl}O)$。', '(2) では $X$ は $M_3$ 空間で $O\\subseteq A_H(X)$。']
【定義】部分集合族が CP とは、任意の部分族 $\mathcal S$ で $\operatorname{cl}\bigcup\mathcal S=\bigcup_{S\in\mathcal S}\operatorname{cl}S$ となることをいう。$A_H(\cdot)$ は `[L-0188]` の定義とする。開集合 $O$ と点 $p\in\operatorname{cl}O\setminus O$ について「$(O,p)$ で (P) が成り立つ」とは、閉集合からなる CP 族 $\mathcal B$ で、$p$ の任意の開近傍 $U$ に対し $p\in B\subseteq U$ となる $B\in\mathcal B$ があり、全ての $B\in\mathcal B$ が $B=\operatorname{cl}(B\cap O)$ を満たすものが存在することをいう。$Z:=\operatorname{cl}O$（部分空間）とする。【主張】(1) $X$ が正則空間で $p\in A_H(Z)$ ならば、$(O,p)$ で (P) が成り立つ。(2) $X$ が $M_3$ 空間（`SPEC.md` §2.6）で $O\subseteq A_H(X)$ ならば、$(O,p)$ で (P) が成り立つことと $p\in A_H(Z)$ は同値である。また、このとき $(O,p)$ の (P) から $p\in A_H(X)$ が従う。

## L-0317 [非形式検証済み/未着手] deps=['L-0002', 'L-0005', 'L-0188', 'L-0281', 'L-0290', 'L-0299'] 証明: ledger/proofs/L-0317.md
仮定: ['(1) では X は M₃ 空間で (O,p) で (P) が成り立たない', '(2) では Y は孤立点が稠密で M₁ でない M₃ 空間']
CP とは閉包保存（任意の部分族の和の閉包が各元の閉包の和に等しい）をいう。開集合 $O$ と点 $p\in\operatorname{cl}O\setminus O$ について「$(O,p)$ で (P) が成り立つ」とは、閉集合からなる CP 族 $\mathcal B$ で、$p$ の任意の開近傍 $U$ に対し $p\in B\subseteq U$ となる $B\in\mathcal B$ があり、全ての $B\in\mathcal B$ が $B=\operatorname{cl}(B\cap O)$ を満たすものが存在することをいう。$A_H$ は [L-0188] の定義、$K_H(Z):=Z\setminus A_H(Z)$ とする。このとき次が成り立つ。
(1) $X$ が $M_3$ 空間（`SPEC.md` §2.6）で $(O,p)$ で (P) が成り立たないとする。$D\subseteq O$ を部分空間 $O$ の閉離散集合で $\operatorname{cl}D=D\cup(\operatorname{cl}O\setminus O)$ を満たすもの（[L-0290] により存在する）とし、$Y:=\operatorname{cl}D$ とする。このとき $Y$ は孤立点が稠密な $M_3$ 空間で、$p\in K_H(Y)$ であり、$Y$ は $M_1$ でない。
(2) $Y$ が $M_3$ 空間で、孤立点の全体 $D^*$ が稠密で、$Y$ が $M_1$ でないならば、ある $p\in Y\setminus D^*$ で $(D^*,p)$ の (P) が成り立たない。
(3) とくに、「(P) が成り立たない $(O,p)$ を持つ $M_3$ 空間が存在する」ことと「孤立点が稠密で $M_1$ でない $M_3$ 空間が存在する」ことは同値である。

## L-0320 [非形式検証済み/未着手] deps=['L-0188', 'L-0317', 'L-0319'] 証明: ledger/proofs/L-0320.md
仮定: ['位相空間は Type 0']
位相空間は `Type 0` のものとする。CP とは閉包保存をいう。開集合 $O$ と点 $p\in\operatorname{cl}O\setminus O$ について「$(O,p)$ で (P) が成り立つ」とは、閉集合からなる CP 族 $\mathcal B$ で、$p$ の任意の開近傍 $U$ に対し $p\in B\subseteq U$ となる $B\in\mathcal B$ があり、全ての $B\in\mathcal B$ が $B=\operatorname{cl}(B\cap O)$ を満たすものが存在することをいう。$A_H$ は [L-0188] の定義とする。次の 3 命題は互いに同値である。
(a) ある $M_3$ 空間 $X$ とある $(O,p)$ で (P) が成り立たない。
(b) 孤立点の全体が稠密で、$M_1$ でない $M_3$ 空間がある。
(c) $\operatorname{cl}A_H(X)=X$ で、$M_1$ でない $M_3$ 空間 $X$ がある。
（どれが成り立つかは主張しない。）

## L-0397 [非形式検証済み/未着手] deps=['L-0005', 'L-0007', 'L-0009', 'L-0013', 'L-0024', 'L-0033', 'L-0035', 'L-0050', 'L-0186', 'L-0270', 'L-0297', 'L-0390', 'L-0391', 'L-0393', 'L-0396'] 証明: ledger/proofs/L-0397.md
仮定: ['X は (P) を持つ M_3 空間']
CP 族とは、任意の部分族の和の閉包が各元の閉包の和に等しい族をいう。性質 (P) は [L-0370] の定義（全ての開集合 $O$ と $p\in\operatorname{cl}O\setminus O$ に対し、閉集合の CP 族 $\mathcal B_0$ で、$p$ の任意の開近傍 $U$ に $p\in B\subseteq U$ となる元があり、全ての元が $B=\operatorname{cl}(B\cap O)$ を満たすものがある）とする。$X$ を (P) を持つ $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）とする。このとき次が成り立つ。(a) 全ての閉集合 $M\subseteq X$ は、正則閉集合からなる CP 族 $\mathcal Q$ で、全ての $Q\in\mathcal Q$ が $M\subseteq\operatorname{int}Q$ を満たし、$M$ を含む任意の開集合がある $Q\in\mathcal Q$ を含むものを持つ。(b) 全ての閉集合 $M$ は CP 外開基（開集合の CP 族で、全ての元が $M$ を含み、$M$ を含む任意の開集合がある元を含むもの）を持つ。(c) $X$ は $M_1$ 空間（`Proj.IsM1`）である。

## L-0438 [非形式検証済み/未着手] deps=['L-0006', 'L-0155', 'L-0270', 'L-0280'] 証明: ledger/proofs/L-0438.md
仮定: ['X は M_1 空間（T_1 かつ正則で σ-CP 開基を持つ）', 'M は X の閉集合']
位相空間の部分集合族 $\mathcal A$ が CP（閉包保存）とは、任意の部分族 $\mathcal S\subseteq\mathcal A$ で $\operatorname{cl}\bigcup\mathcal S=\bigcup_{S\in\mathcal S}\operatorname{cl}S$ となることをいう。部分集合 $M\subseteq X$ の CP 外開基とは、開集合からなる CP 族 $\mathcal O$ で、全ての $O\in\mathcal O$ が $M\subseteq O$ を満たし、$M\subseteq W$ となる任意の開集合 $W$ に対し $O\subseteq W$ となる $O\in\mathcal O$ があるものをいう。主張：$X$ を $M_1$ 空間（`SPEC.md` §2.4 / `Proj.IsM1`：$T_1$ かつ正則で、$\sigma$-CP 開基を持つ空間。$X=\emptyset$ を許す）とし、$M\subseteq X$ を任意の閉集合（$M=\emptyset$、$M=X$ を許す）とする。このとき $M$ は $X$ において CP 外開基を持つ。

## L-0441 [非形式検証済み/未着手] deps=['L-0005', 'L-0006', 'L-0007', 'L-0009', 'L-0013', 'L-0027', 'L-0129', 'L-0146', 'L-0263', 'L-0270', 'L-0281', 'L-0434', 'L-0438'] 証明: ledger/proofs/L-0441.md
仮定: ['(i)-(iii): X は M_3、X は可算個の局所閉部分空間 S_k の和、各 S_k は部分空間として (E) を持つ', '(iv): X は M_3、局所閉な M_1 部分空間の可算被覆を持つ', '(v): X は M_3、F は閉、F と X∖F は M_1', '(vi): Y は M_1、V は開、cl V ∖ V は M_1']
位相空間は `Type 0` とする。添字付き族 $\{A_i\}_{i\in I}$ が CP とは、全ての $J\subseteq I$ で $\operatorname{cl}\bigcup_JA_i=\bigcup_J\operatorname{cl}A_i$ となること（集合族では任意の部分族で同じ等式）。空間 $Z$ が (E) を持つとは、$Z$ の全ての閉集合 $H$ が CP 外開基（開集合の CP 族で、全ての元が $H$ を含み、$H$ を含む任意の開集合がある元を含むもの）を持つことをいう。局所閉とは閉集合と開集合の共通部分のこと。$X$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、空を許す）とする。
$X=\bigcup_{k\in\mathbb N}S_k$ で、各 $S_k$ は $X$ の局所閉集合（空を許す）、部分空間として (E) を持つとする。このとき (i) $X$ の閉集合の任意の添字付き CP 族 $\{D_i\}_{i\in I}$ と開集合 $W_i\supseteq D_i$ に対し、正則閉集合の添字付き CP 族 $\{C_i\}_{i\in I}$ で $D_i\subseteq\operatorname{int}C_i$、$C_i\subseteq W_i$ となるものがある。(ii) $X$ は (E) を持つ。(iii) $X$ は $M_1$ 空間（`Proj.IsM1`）である。
さらに次が成り立つ。(iv) $X$ が高々可算個の局所閉な $M_1$ 部分空間で覆われるならば、$X$ は $M_1$ である。(v) $F\subseteq X$ が閉集合で、部分空間 $F$ と $X\setminus F$ がともに $M_1$ ならば、$X$ は $M_1$ である。(vi) $Y$ を $M_1$ 空間、$V\subseteq Y$ を開集合、$Z:=\operatorname{cl}_YV$ とする。部分空間 $Z\setminus V$ が $M_1$ ならば、部分空間 $Z$ は $M_1$ である。

