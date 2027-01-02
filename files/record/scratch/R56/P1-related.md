## L-0294 [非形式検証済み/未着手] deps=['L-0005', 'L-0179', 'L-0184', 'L-0188', 'L-0265', 'L-0281', 'L-0293'] 証明: ledger/proofs/L-0294.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間', '$O$ は開集合で $p\\in\\overline O\\setminus O$', '$(O,p)$ で (P) が成り立たない']
$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）、$O\subseteq X$ を開集合、$M:=\partial O=\overline O\setminus O$（部分空間位相）、$p\in M$ とする。(P) at $(O,p)$ を次で定める：閉集合からなる閉包保存（CP）族 $\mathcal B$ で、$p$ の任意の開近傍 $U$ に対し $p\in B\subseteq U$ となる $B\in\mathcal B$ があり、全ての $B\in\mathcal B$ で $B=\overline{B\cap O}$ となるものが存在する。$(O,p)$ で (P) が成り立たないならば、次が全て成り立つ。(a) $M$ は $M_1$ でない $M_3$ 空間である。(b) $p$ は $M$ で CP 開近傍基を持たない。(c) $p\in R_M(M)$（残余核、[L-0179]）。(d) $p$ の $M$ での任意の開近傍 $W$ に対し、部分空間 $W\cap\mathrm{cl}_MK_H(M)$ は $F_\sigma$-距離化可能（部分空間として距離化可能な閉集合の可算和、[L-0265]）でない。ここで $K_H(M)=M\setminus A_H(M)$ は [L-0188] の定義による。特に、性質 (P) を持たない $M_3$ 空間があれば、$M_1$ でない $M_3$ 空間がある。（そのような空間の存在は主張しない。）

## L-0296 [非形式検証済み/未着手] deps=['L-0188', 'L-0254', 'L-0281', 'L-0295'] 証明: ledger/proofs/L-0296.md
仮定: ['$X$ は $M_3$ 空間（$X=\\emptyset$ を許す）。', '(1) では $K_H(X)$ が疎、(2) では $E$ が疎。', 'それぞれの開集合 $O$ と、対応する閉包の全ての点 $p$ で (P) が成り立つ。']
【定義】部分集合族が CP とは、任意の部分族 $\mathcal S$ で $\operatorname{cl}\bigcup\mathcal S=\bigcup_{S\in\mathcal S}\operatorname{cl}S$ となることをいう。$A_H(X)$ は `[L-0188]` の定義、$K_H(X):=X\setminus A_H(X)$ とする。開集合 $O$ と点 $p\in\operatorname{cl}O\setminus O$ について「$(O,p)$ で (P) が成り立つ」とは、閉集合からなる CP 族 $\mathcal B$ で、$p$ の任意の開近傍 $U$ に対し $p\in B\subseteq U$ となる $B\in\mathcal B$ があり、全ての $B\in\mathcal B$ が $B=\operatorname{cl}(B\cap O)$ を満たすものが存在することをいう。【主張】$X$ を $M_3$ 空間（`SPEC.md` §2.6）とする。(1) $K_H(X)$ が疎（$\operatorname{int}\operatorname{cl}K_H(X)=\emptyset$）で、$O:=X\setminus\operatorname{cl}K_H(X)$ と全ての $p\in\operatorname{cl}K_H(X)$ について $(O,p)$ で (P) が成り立つならば、$X$ は $M_1$ 空間である。(2) $E$ を CP 開近傍基（開集合の CP 族で、全元が点を含み、点の任意の開近傍がその元を含むもの）を持たない点の全体とする。$E$ が疎で、$O:=X\setminus\operatorname{cl}E$ と全ての $p\in\operatorname{cl}E$ について $(O,p)$ で (P) が成り立つならば、$X$ は $M_1$ 空間である。

## L-0298 [非形式検証済み/未着手] deps=['L-0002', 'L-0005', 'L-0188', 'L-0281', 'L-0295', 'L-0297'] 証明: ledger/proofs/L-0298.md
仮定: ['仮定のない同値である。']
【定義】部分集合族が CP とは、任意の部分族 $\mathcal S$ で $\operatorname{cl}\bigcup\mathcal S=\bigcup_{S\in\mathcal S}\operatorname{cl}S$ となることをいう。$A_H(X)$ は `[L-0188]` の定義、$K_H(X):=X\setminus A_H(X)$ とする。位相空間 $X$ が性質 (P) を持つとは、全ての開集合 $O$ と全ての点 $p\in\operatorname{cl}O\setminus O$ に対し、閉集合からなる CP 族 $\mathcal B$ で、$p$ の任意の開近傍 $U$ に対し $p\in B\subseteq U$ となる $B\in\mathcal B$ があり、全ての $B\in\mathcal B$ が $B=\operatorname{cl}(B\cap O)$ を満たすものが存在することをいう。位相空間は `Type 0` のものとする。【主張】次の (a)、(b) は同値である。(a) (P) を持つ全ての $M_3$ 空間は $M_1$ 空間である。(b) (P) を持つ空でない全ての $M_3$ 空間 $Y$ で $\operatorname{int}A_H(Y)\neq\emptyset$。さらに、(a) の反例が存在するならば、(P) を持ち $K_H(Y)$ が $Y$ で稠密な空でない $M_3$ 空間 $Y$ が存在する。（(a)、(b) のどちらが成り立つかは主張しない。）

## L-0317 [非形式検証済み/未着手] deps=['L-0002', 'L-0005', 'L-0188', 'L-0281', 'L-0290', 'L-0299'] 証明: ledger/proofs/L-0317.md
仮定: ['(1) では X は M₃ 空間で (O,p) で (P) が成り立たない', '(2) では Y は孤立点が稠密で M₁ でない M₃ 空間']
CP とは閉包保存（任意の部分族の和の閉包が各元の閉包の和に等しい）をいう。開集合 $O$ と点 $p\in\operatorname{cl}O\setminus O$ について「$(O,p)$ で (P) が成り立つ」とは、閉集合からなる CP 族 $\mathcal B$ で、$p$ の任意の開近傍 $U$ に対し $p\in B\subseteq U$ となる $B\in\mathcal B$ があり、全ての $B\in\mathcal B$ が $B=\operatorname{cl}(B\cap O)$ を満たすものが存在することをいう。$A_H$ は [L-0188] の定義、$K_H(Z):=Z\setminus A_H(Z)$ とする。このとき次が成り立つ。
(1) $X$ が $M_3$ 空間（`SPEC.md` §2.6）で $(O,p)$ で (P) が成り立たないとする。$D\subseteq O$ を部分空間 $O$ の閉離散集合で $\operatorname{cl}D=D\cup(\operatorname{cl}O\setminus O)$ を満たすもの（[L-0290] により存在する）とし、$Y:=\operatorname{cl}D$ とする。このとき $Y$ は孤立点が稠密な $M_3$ 空間で、$p\in K_H(Y)$ であり、$Y$ は $M_1$ でない。
(2) $Y$ が $M_3$ 空間で、孤立点の全体 $D^*$ が稠密で、$Y$ が $M_1$ でないならば、ある $p\in Y\setminus D^*$ で $(D^*,p)$ の (P) が成り立たない。
(3) とくに、「(P) が成り立たない $(O,p)$ を持つ $M_3$ 空間が存在する」ことと「孤立点が稠密で $M_1$ でない $M_3$ 空間が存在する」ことは同値である。

## L-0370 [非形式検証済み/未着手] deps=['L-0320'] 証明: ledger/proofs/L-0370.md
仮定: ['位相空間は `Type 0`。', '(1) と (2) は仮定のない同値である。', '(3) だけで (H15)「(P) を持つ $M_3$ 空間は全て $M_1$ 空間である」を仮定する。(H15) は台帳の補題ではない。出典：[文献: Mizokami–Shimane 2000, Topology Appl. 105, Thm 15][要確認]。原論文は未読（literature/requests/Q-0027.md、Q-0029.md の二次資料による）。']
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

## L-0397 [非形式検証済み/形式検証済み] deps=['L-0005', 'L-0007', 'L-0009', 'L-0013', 'L-0024', 'L-0033', 'L-0035', 'L-0050', 'L-0186', 'L-0270', 'L-0297', 'L-0390', 'L-0391', 'L-0393', 'L-0396'] 証明: ledger/proofs/L-0397.md
仮定: ['X は (P) を持つ M_3 空間']
CP 族とは、任意の部分族の和の閉包が各元の閉包の和に等しい族をいう。性質 (P) は [L-0370] の定義（全ての開集合 $O$ と $p\in\operatorname{cl}O\setminus O$ に対し、閉集合の CP 族 $\mathcal B_0$ で、$p$ の任意の開近傍 $U$ に $p\in B\subseteq U$ となる元があり、全ての元が $B=\operatorname{cl}(B\cap O)$ を満たすものがある）とする。$X$ を (P) を持つ $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）とする。このとき次が成り立つ。(a) 全ての閉集合 $M\subseteq X$ は、正則閉集合からなる CP 族 $\mathcal Q$ で、全ての $Q\in\mathcal Q$ が $M\subseteq\operatorname{int}Q$ を満たし、$M$ を含む任意の開集合がある $Q\in\mathcal Q$ を含むものを持つ。(b) 全ての閉集合 $M$ は CP 外開基（開集合の CP 族で、全ての元が $M$ を含み、$M$ を含む任意の開集合がある元を含むもの）を持つ。(c) $X$ は $M_1$ 空間（`Proj.IsM1`）である。

## L-0400 [非形式検証済み/未着手] deps=['L-0370', 'L-0397'] 証明: ledger/proofs/L-0400.md
仮定: ['位相空間は Type 0']
位相空間は `Type 0` のものとする。CP とは閉包保存（任意の部分族の和の閉包が各元の閉包の和に等しい）をいう。性質 (P) は [L-0370] の定義（全ての開集合 $O$ と $p\in\operatorname{cl}O\setminus O$ に対し、閉集合の CP 族 $\mathcal B_0$ で、$p$ の任意の開近傍 $U$ に $p\in B\subseteq U$ となる元があり、全ての元が $B=\operatorname{cl}(B\cap O)$ を満たすものがある）とする。次が成り立つ。(1)（(H15)）(P) を持つ $M_3$ 空間は全て $M_1$ 空間である。(2) 「全ての $M_3$ 空間は $M_1$ 空間である」（`SPEC.md` §1 の肯定命題）と「孤立点の全体が稠密な $M_3$ 空間は全て $M_1$ 空間である」は同値である。(2) は (H15) を仮定しない同値であり、どちらの命題の真偽も主張しない。

## L-0427 [非形式検証済み/形式検証済み] deps=['L-0002', 'L-0005', 'L-0025', 'L-0026', 'L-0035', 'L-0188'] 証明: ledger/proofs/L-0427.md
仮定: ['$(X, \\tau)$ は `Type 0` の $M_3$ 空間である（$X = \\emptyset$ を許す）。', '(1) では $(X, \\tau)$ は (W) 型の開いた magnetic 基 $\\{\\mathcal{B}_x\\}_{x \\in X}$ を持つ。', '(2) では $(X, \\tau)$ は (S) 型の開いた magnetic 基 $\\{\\mathcal{B}_x\\}_{x \\in X}$ を持つ。']
位相空間 $(X, \tau)$ が (W) 型の開いた magnetic 基 $\{\mathcal{B}_x\}_{x \in X}$ を持つとは、各 $x \in X$ に対し $\mathcal{B}_x \subseteq \tau$ が存在して、(B1) $\forall x \in X,\ \forall B \in \mathcal{B}_x,\ x \in B \land B \in \tau$、(B2) $\forall x \in X,\ \forall V \in \tau,\ (x \in V \implies \exists B \in \mathcal{B}_x,\ x \in B \subseteq V)$、および (W) $\forall x, y \in X,\ \forall B_x \in \mathcal{B}_x,\ \forall B_y \in \mathcal{B}_y,\ (B_x \cap B_y \neq \emptyset \implies x \in \operatorname{cl}_X(B_y) \lor y \in \operatorname{cl}_X(B_x))$ を満たすことをいい、(S) 型は (W) の帰結を $x \in B_y \lor y \in B_x$ に強めた条件とする。$C_{\mathrm{CP}}(X)$ は `[L-0188]` の定義（単一 CP 開近傍基を持つ点の全体）とする。このとき次が成り立つ。(1) $(X, \tau)$ が `Type 0` の $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`；$X = \emptyset$ を許す）であり (W) 型の開いた magnetic 基 $\{\mathcal{B}_x\}_{x \in X}$ を持つならば、各 $\mathcal{B}_x$ 自体が $x$ の単一 CP 開近傍基であり（したがって $C_{\mathrm{CP}}(X) = X$）、かつ $(X, \tau)$ は $M_1$ 空間（`SPEC.md` §2.4 / `Proj.IsM1`）である。(2) $(X, \tau)$ が `Type 0` の $M_3$ 空間であり (S) 型の開いた magnetic 基 $\{\mathcal{B}_x\}_{x \in X}$ を持つならば、$C_{\mathrm{CP}}(X) = X$ かつ `Proj.IsM1(X)` であり、さらに任意の部分空間 $(Y, \tau_Y)$ について `Proj.IsM1(Y)` が成り立つ。

## L-0432 [非形式検証済み/未着手] deps=['L-0005', 'L-0184', 'L-0188', 'L-0254', 'L-0281', 'L-0290', 'L-0317', 'L-0370', 'L-0397'] 証明: ledger/proofs/L-0432.md
仮定: ['$X$ は `Type 0` の $M_3$ 空間', '$X$ は WAP（主張の文の定義）']
位相空間は `Type 0` のものとする。位相空間 $X$ が **WAP** であるとは、$X$ の閉でない任意の部分集合 $A$ に対し、点 $p\in\operatorname{cl}A\setminus A$ と部分集合 $F\subseteq A$ で $\operatorname{cl}F=F\cup\{p\}$ となるものがあることをいう。性質 (P) は [L-0370] の定義（全ての開集合 $O$ と全ての $p\in\operatorname{cl}O\setminus O$ に対し、閉集合からなる閉包保存族 $\mathcal B$ で、$p$ の任意の開近傍 $U$ に $p\in B\subseteq U$ となる $B\in\mathcal B$ があり、全ての $B\in\mathcal B$ が $B=\operatorname{cl}(B\cap O)$ を満たすものが存在する）とする。このとき、WAP である全ての $M_3$ 空間 $X$（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）は、性質 (P) を持ち、かつ $M_1$ 空間（`Proj.IsM1`）である。

## L-0434 [非形式検証済み/形式検証済み] deps=['L-0007', 'L-0013', 'L-0024', 'L-0050'] 証明: ledger/proofs/L-0434.md
仮定: ['Z は Type 0 の M_3 空間', 'Z の全ての閉集合は Z で CP 外開基を持つ（性質 (E)）', 'B は Z の閉集合の CP 族で、各 α に B_α ∈ B と開集合 H_α ⊇ B_α がある']
位相空間は `Type 0` とする。CP（閉包保存）：添字付き族 $\{A_i\}_{i\in I}$ が全ての $J\subseteq I$ で $\operatorname{cl}\bigcup_JA_i=\bigcup_J\operatorname{cl}A_i$ を満たすこと（集合族では、任意の部分族で同じ等式）。空間 $Z$ の閉集合 $H$ の CP 外開基とは、開集合の CP 族で、全ての元が $H$ を含み、$H$ を含む任意の開集合がある元を含むもの。$Z$ が (E) を持つとは、$Z$ の全ての閉集合が $Z$ で CP 外開基を持つことをいう。
主張：$Z$ を (E) を持つ $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）、$\mathcal B$ を $Z$ の閉集合の CP 族、$A$ を任意の添字集合とし、各 $\alpha\in A$ に $B_\alpha\in\mathcal B$（重複を許す）と開集合 $H_\alpha\supseteq B_\alpha$ が与えられたとする。このとき、正則閉集合の添字付き CP 族 $\{W_\alpha\}_{\alpha\in A}$ で、全ての $\alpha$ で $B_\alpha\subseteq\operatorname{int}W_\alpha$ かつ $W_\alpha\subseteq H_\alpha$ となるものがある。

## L-0438 [非形式検証済み/未着手] deps=['L-0006', 'L-0155', 'L-0270', 'L-0280'] 証明: ledger/proofs/L-0438.md
仮定: ['X は M_1 空間（T_1 かつ正則で σ-CP 開基を持つ）', 'M は X の閉集合']
位相空間の部分集合族 $\mathcal A$ が CP（閉包保存）とは、任意の部分族 $\mathcal S\subseteq\mathcal A$ で $\operatorname{cl}\bigcup\mathcal S=\bigcup_{S\in\mathcal S}\operatorname{cl}S$ となることをいう。部分集合 $M\subseteq X$ の CP 外開基とは、開集合からなる CP 族 $\mathcal O$ で、全ての $O\in\mathcal O$ が $M\subseteq O$ を満たし、$M\subseteq W$ となる任意の開集合 $W$ に対し $O\subseteq W$ となる $O\in\mathcal O$ があるものをいう。主張：$X$ を $M_1$ 空間（`SPEC.md` §2.4 / `Proj.IsM1`：$T_1$ かつ正則で、$\sigma$-CP 開基を持つ空間。$X=\emptyset$ を許す）とし、$M\subseteq X$ を任意の閉集合（$M=\emptyset$、$M=X$ を許す）とする。このとき $M$ は $X$ において CP 外開基を持つ。

## L-0441 [非形式検証済み/未着手] deps=['L-0005', 'L-0006', 'L-0007', 'L-0009', 'L-0013', 'L-0027', 'L-0129', 'L-0146', 'L-0188', 'L-0263', 'L-0270', 'L-0281', 'L-0434', 'L-0438'] 証明: ledger/proofs/L-0441.md
仮定: ['(i)-(iii): X は M_3、X は可算個の局所閉部分空間 S_k の和、各 S_k は部分空間として (E) を持つ', '(iv): X は M_3、局所閉な M_1 部分空間の可算被覆を持つ', '(v): X は M_3、F は閉、F と X∖F は M_1', '(vi): Y は M_1、V は開、cl V ∖ V は M_1']
位相空間は `Type 0` とする。添字付き族 $\{A_i\}_{i\in I}$ が CP とは、全ての $J\subseteq I$ で $\operatorname{cl}\bigcup_JA_i=\bigcup_J\operatorname{cl}A_i$ となること（集合族では任意の部分族で同じ等式）。空間 $Z$ が (E) を持つとは、$Z$ の全ての閉集合 $H$ が CP 外開基（開集合の CP 族で、全ての元が $H$ を含み、$H$ を含む任意の開集合がある元を含むもの）を持つことをいう。局所閉とは閉集合と開集合の共通部分のこと。$X$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、空を許す）とする。
$X=\bigcup_{k\in\mathbb N}S_k$ で、各 $S_k$ は $X$ の局所閉集合（空を許す）、部分空間として (E) を持つとする。このとき (i) $X$ の閉集合の任意の添字付き CP 族 $\{D_i\}_{i\in I}$ と開集合 $W_i\supseteq D_i$ に対し、正則閉集合の添字付き CP 族 $\{C_i\}_{i\in I}$ で $D_i\subseteq\operatorname{int}C_i$、$C_i\subseteq W_i$ となるものがある。(ii) $X$ は (E) を持つ。(iii) $X$ は $M_1$ 空間（`Proj.IsM1`）である。
さらに次が成り立つ。(iv) $X$ が高々可算個の局所閉な $M_1$ 部分空間で覆われるならば、$X$ は $M_1$ である。(v) $F\subseteq X$ が閉集合で、部分空間 $F$ と $X\setminus F$ がともに $M_1$ ならば、$X$ は $M_1$ である。(vi) $Y$ を $M_1$ 空間、$V\subseteq Y$ を開集合、$Z:=\operatorname{cl}_YV$ とする。部分空間 $Z\setminus V$ が $M_1$ ならば、部分空間 $Z$ は $M_1$ である。

## L-0446 [非形式検証済み/未着手] deps=['L-0002', 'L-0005', 'L-0006', 'L-0109', 'L-0146', 'L-0188', 'L-0281', 'L-0297', 'L-0299', 'L-0370', 'L-0397', 'L-0400', 'L-0445'] 証明: ledger/proofs/L-0446.md
仮定: ['位相空間はいずれも `Type 0` のもの（空空間を許す）', '(2) においてのみ `[L-0397]` / `[L-0400]`(2)（LLM 検証のみ・形式未着手・文献書き起こし）を仮定する']
`Type 0` の位相空間について、`Proj.IsM1`・`Proj.IsM3` は `SPEC.md` §2.4, §2.6、$A_H$ は `[L-0188]` の定義、性質 (P) は `[L-0370]` の定義とし、次の 8 命題を定める：
- ($\Phi$) すべての $M_3$ 空間は $M_1$ 空間である（`SPEC.md` §1 の肯定命題）。
- ($\mathrm{CL}$) すべての $M_1$ 空間のすべての閉部分空間は $M_1$ 空間である。
- ($\mathrm{RC}$) すべての $M_1$ 空間 $Y$ とすべての $V \in \tau_Y$ について、正則閉部分空間 $\operatorname{cl}_Y(V)$ は $M_1$ 空間である。
- ($\text{P1-M}$) すべての $M_1$ 空間 $Y$、すべての $V \in \tau_Y$、すべての $p \in \operatorname{cl}_Y(V) \setminus V$ について、$(V, p)$ で性質 (P) が成り立つ。
- ($\text{P1-M'}$) すべての $M_1$ 空間 $Y$ とすべての $V \in \tau_Y$ について、$A_H(\operatorname{cl}_Y(V)) = \operatorname{cl}_Y(V)$。
- ($\text{M1-P}$) すべての $M_1$ 空間は性質 (P) を持つ。
- ($\Psi$) 孤立点の全体が稠密である $M_3$ 空間はすべて $M_1$ 空間である。
- ($\Pi$) すべての $M_3$ 空間は性質 (P) を持つ。

このとき次が成り立つ。
1. （`[L-0397]` を仮定しない）$(\Phi) \iff (\mathrm{CL}) \implies (\mathrm{RC}) \implies (\text{P1-M'}) \iff (\text{P1-M}) \iff (\text{M1-P}) \implies (\Psi) \iff (\Pi)$。
2. （`[L-0397]` を仮定する：`[L-0397]` は非形式検証済み［LLM 検証のみ・形式未着手・文献書き起こし］）上記 8 命題すべては互いに同値である。
（8 命題の真偽は主張しない。）

## L-0447 [非形式検証済み/未着手] deps=['L-0002', 'L-0005', 'L-0006', 'L-0179', 'L-0188', 'L-0281', 'L-0370', 'L-0432', 'L-0433', 'L-0436', 'L-0438', 'L-0441'] 証明: ledger/proofs/L-0447.md
仮定: ['$(Y, \\tau_Y)$ は `Type 0` の $M_1$ 空間、$V \\in \\tau_Y$、$Z := \\operatorname{cl}_Y(V)$、$M := Z \\setminus V$、$F := R_M(M)$', '主主張：$F$ が $F$ の局所閉 (E) 部分空間の高々可算和（(a)・(b) はそれぞれ上記の代替仮定）']
$(Y, \tau_Y)$ を `Type 0` の $M_1$ 空間（`SPEC.md` §2.4 / `Proj.IsM1`、$Y = \emptyset$ を許す）、$V \in \tau_Y$、$Z := \operatorname{cl}_Y(V)$、$M := Z \setminus V$（部分空間位相）、$F := R_M(M)$（`[L-0179]` の残余核）とする。もし部分空間 $F$ が、$F$ の高々可算個の局所閉部分空間であって各々が部分空間として (E)（全閉集合が CP 外開基を持つこと、`[L-0441]`）を持つものの和で表されるならば、$M$ は $M_1$ 空間であり、したがって $Z$ は $M_1$ 空間である。また、$F$ が次のいずれかを満たすときも $M$ と $Z$ は $M_1$ 空間である：
- (a) $F$ は $M_1$ 空間である（$F = \emptyset$ を含む）。
- (b) $F$ は閉部分空間の列 $(F_k)_{k \in \mathbb{N}}$ の和（$F_k = \emptyset$ を許す）であり、各部分空間 $F_k$ が性質 (P)（`[L-0370]`）、WAP（閉でない任意の $A \subseteq F_k$ に対し $p \in \operatorname{cl}_{F_k}(A) \setminus A$ と $E \subseteq A$ で $\operatorname{cl}_{F_k}(E) = E \cup \{p\}$ となるものがある）、逐次（列閉集合が全て閉）、Fréchet–Urysohn（$x \in \operatorname{cl}_{F_k}(B)$ なら $B$ の点列が $x$ に収束）、$k$-空間（全てのコンパクト $C \subseteq F_k$ で $A \cap C$ が $C$ で閉なら $A$ は $F_k$ で閉）、第一可算のいずれか（$k$ ごとに違ってよい）を満たす。

## L-0496 [非形式検証済み/未着手] deps=['L-0002', 'L-0004', 'L-0006', 'L-0370', 'L-0446'] 証明: ledger/proofs/L-0496.md
仮定: ['主張 1 および主張 2 の $(\\text{P3-M}) \\implies (\\text{M1-P})$ までは逆像族を用いることで選択公理不要（ZF のみ）で成立する。`[L-0446]`(1) を経由する $(\\Psi)$・$(\\Pi)$ の導出は背景理論 ZFC（`SPEC.md` §3 A8；`[L-0146]` が可算選択公理等を使用）に従う。']
$(Y, \tau_Y)$ を `Type 0` の位相空間、$O \in \tau_Y$、$R := \operatorname{cl}_Y(O)$（部分空間位相 $\tau_R$）、$M := R \setminus O$ とする。ここで CP 族（単一 CP 族）とは閉包保存族（任意の部分族 $\mathcal{A}' \subseteq \mathcal{A}$ に対し $\operatorname{cl}_Y(\bigcup \mathcal{A}') = \bigcup_{A \in \mathcal{A}'} \operatorname{cl}_Y(A)$ を満たす族；`SPEC.md` §2.2 / `[L-0370]`）をいい、CP 開族（単一 CP 開族）とは開集合からなる CP 族をいう。
1. 任意の $V \in \tau_Y$ について、次の 3 条件は同値である：(a) $\operatorname{cl}_Y(V) \cap M \subseteq \operatorname{cl}_Y(V \cap O)$；(b) $\operatorname{cl}_Y(V) \cap R = \operatorname{cl}_Y(V \cap O)$；(c) $\operatorname{cl}_Y(V) \cap R = \operatorname{cl}_R(V \cap R)$。
2. $p \in M$ とし、$\mathcal{V} \subseteq \tau_Y$ が $p$ を含む開集合からなる CP 族であって全 $V \in \mathcal{V}$ が (a) を満たすならば、$\mathcal{W} := \{V \cap O : V \in \mathcal{V}\} \subseteq \tau_Y$ は $Y$ の CP 開族であり、$\mathcal{B} := \{\operatorname{cl}_Y(V \cap O) : V \in \mathcal{V}\}$ は$Y$ の閉集合からなる CP 族であって全 $B \in \mathcal{B}$ が $p \in B = \operatorname{cl}_Y(B \cap O)$ を満たす。さらに $(Y, \tau_Y)$ が正則空間で $\mathcal{V}$ が $p$ の開近傍基ならば、任意の $U \in \tau_Y$（$p \in U$）に対し $p \in B \subseteq U$ なる $B \in \mathcal{B}$ が存在する。したがって、全ての `Type 0` の $M_1$ 空間 $(Y, \tau_Y)$、全ての $O \in \tau_Y$、全ての $p \in M := \operatorname{cl}_Y(O) \setminus O$ に対し、$p$ を含む開集合からなる CP 族であって全 $V \in \mathcal{V}$ が (a) を満たす $p$ の開近傍基 $\mathcal{V} \subseteq \tau_Y$ が存在すれば（命題 $(\text{P3-M})$）、`[L-0446]` の命題 $(\text{M1-P})$ が成り立ち、`[L-0446]`(1)（`[L-0397]` 非依存）より $(\Psi)$ および $(\Pi)$ が従う（なお $(\Psi) \iff (\Pi)$ 自体も `[L-0446]`(1) により無条件に成り立つ）。

## L-0497 [非形式検証済み/未着手] deps=['L-0002', 'L-0007', 'L-0279', 'L-0496'] 証明: ledger/proofs/L-0497.md
仮定: ['選択公理（Classical.choice：各 n の E_n の選択および [L-0496] 経由）']
$(Y, \tau_Y)$ を `Type 0` の $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$Y = \emptyset$ を許す）、$O \in \tau_Y$、$M := \operatorname{cl}_Y(O) \setminus O$、$p \in M$ とする（ここで単一 CP 族（CP 族）とは `SPEC.md` §2.2 の閉包保存族をいい、単一 CP 開族とは開集合からなる CP 族をいう。）。このとき次の 2 条件は同値である：
(1) $p$ の開近傍基 $\mathcal{V} \subseteq \tau_Y$ が存在して、(i) $\mathcal{V}$ は $Y$ の単一 CP 族であり、(ii) $\forall V \in \mathcal{V},\ \operatorname{cl}_Y(V) \cap M \subseteq \operatorname{cl}_Y(V \cap O)$ を満たす。
(2) 開集合の $\sigma$-CP 族 $\mathcal{V} = \bigcup_{n \in \mathbb{N}} \mathcal{V}_n \subseteq \tau_Y$（各 $\mathcal{V}_n$ は $Y$ の単一 CP 開族、空族を許す）が存在して、(b') $\forall G \in \tau_Y,\ (p \in G \implies \exists V \in \mathcal{V},\ p \in V \subseteq G)$ および (ii) $\forall V \in \mathcal{V},\ \operatorname{cl}_Y(V) \cap M \subseteq \operatorname{cl}_Y(V \cap O)$ を満たす（$\mathcal{V}$ の全元が $p$ を含むことは仮定しない）。

## L-0498 [非形式検証済み/未着手] deps=['L-0002', 'L-0004', 'L-0005', 'L-0006', 'L-0021', 'L-0061', 'L-0100', 'L-0188', 'L-0279', 'L-0281', 'L-0344', 'L-0496', 'L-0497'] 証明: ledger/proofs/L-0498.md
仮定: ['選択公理（Classical.choice：可算選択公理を含む）']
$(Y, \tau_Y)$ を `Type 0` の $M_3$ 空間（`Proj.IsM3`、$Y = \emptyset$ を許す）、$O \in \tau_Y$、$M := \operatorname{cl}_Y(O) \setminus O$、$p \in M$ とし、$C_{\mathrm{CP}}(Y)$ は `[L-0188]` の定義とする。「$(Y, O, p)$ が $(\text{P3-M})$ を満たす」とは `[L-0497]`(1) が成り立つことをいう。このとき次が成り立つ：
(a) $p$ が $Y$ で可算な開近傍基を持つならば $(Y, O, p)$ は $(\text{P3-M})$ を満たす（第一可算な $M_3$ 空間および全ての距離空間の全 $(O, p)$ で成立）。
(b) clopen 集合からなる $\sigma$-CP 族 $\mathcal{B} = \bigcup_{n \in \mathbb{N}} \mathcal{B}_n$ で $\forall G \in \tau_Y,\ (p \in G \implies \exists B \in \mathcal{B},\ p \in B \subseteq G)$ を満たすものが存在するならば $(Y, O, p)$ は $(\text{P3-M})$ を満たす（全ての $M_0$ 空間（`[L-0061]` の定義：clopen $\sigma$-CP 開基を持つ $T_3$ 空間）および全ての可算 $M_3$ 空間の全 $(O, p)$ で成立）。
(c) $p \in C_{\mathrm{CP}}(Y)$ かつ $p \in \operatorname{int}_Y(\operatorname{cl}_Y(O))$ ならば $(Y, O, p)$ は $(\text{P3-M})$ を満たす（$Y$ が $M_1$ 空間なら全点で $p \in C_{\mathrm{CP}}(Y)$ であり、`[L-0344]` の空間 $Z$ と $O = I$ でも全 $p \in F$ で成立）。
(d) $p \in C_{\mathrm{CP}}(Y)$ かつ $p \notin \operatorname{cl}_Y(M \setminus \{p\})$ ならば $(Y, O, p)$ は $(\text{P3-M})$ を満たす。
(e) 任意の開集合 $W \in \tau_Y$（$p \in W$）について、$M_W := \operatorname{cl}_W(O \cap W) \setminus (O \cap W) = M \cap W$ であり、$(Y, O, p)$ が $(\text{P3-M})$ を満たすことと $(W, O \cap W, p)$ が $(\text{P3-M})$ を満たすことは同値である。

## L-0499 [非形式検証済み/未着手] deps=['L-0005', 'L-0006', 'L-0497', 'L-0498'] 証明: ledger/proofs/L-0499.md
仮定: ['選択公理（Classical.choice：可算選択・従属選択を含む）']
$(X, d)$ を `Type 0` の第二可算距離空間（$X = \emptyset$ および離散空間を許す）、$\kappa$ を任意の `Type 0` 集合（空・有限・非可算を許す）とする。$\infty \notin \kappa \times \mathbb{N}$ を新しい点とし、台集合 $S_\kappa := \{\infty\} \cup (\kappa \times \mathbb{N})$（`Type 0`）上に位相 $\tau_{S_\kappa} := \{U \subseteq S_\kappa : \infty \in U \implies \forall \alpha \in \kappa,\ \{m \in \mathbb{N} : (\alpha, m) \notin U\} \text{ は有限}\}$ を入れ、$Y := X \times S_\kappa$ に直積位相 $\tau_Y$ を備える。このとき次が成り立つ：(1) $(Y, \tau_Y)$ は `Type 0` の $M_1$ 空間である（`SPEC.md` §2.4 / `Proj.IsM1`）；(2) 全ての $O \in \tau_Y$ と全ての $p \in M := \operatorname{cl}_Y(O) \setminus O$ に対し、$(Y, O, p)$ は `[L-0498]`・`[L-0497]`(1) の意味で $(\text{P3-M})$（すなわち $p$ の開近傍基をなす単一閉包保存開族 $\mathcal{V} \subseteq \tau_Y$ が存在し、全 $V \in \mathcal{V}$ で $\operatorname{cl}_Y(V) \cap M \subseteq \operatorname{cl}_Y(V \cap O)$）を満たす。

## L-0500 [非形式検証済み/未着手] deps=['L-0006', 'L-0013', 'L-0498', 'L-0499'] 証明: ledger/proofs/L-0500.md
仮定: ['選択公理（Classical.choice：`[L-0499]` 経由。証明 2 の非第一可算性における $(\\varepsilon_k, f_k)$ の選択でも使用しており、その段自体は最小値構成で選択公理なしに書き換え可能）']
`[L-0499]` において $X = \mathbb{R}$（標準ユークリッド距離）、$\kappa = (0, 1)$（`Type 0`）、$Y = \mathbb{R} \times S_{(0, 1)}$、$p = (0, \infty)$ とし、$O := \bigcup_{\alpha \in (0, 1)} \bigcup_{m \in \mathbb{N}} ((\alpha, 1) \times \{(\alpha, m)\}) \in \tau_Y$ とおく。このとき次が成り立つ。
1. $Y$ は非第一可算（点 $p$ で可算局所基を持たない）・非零次元（小帰納的次元の意味でも強零次元の意味でも非零次元）・非可分な $M_1$ 空間であり、$p \in M := \operatorname{cl}_Y(O) \setminus O$ かつ $p \notin \operatorname{int}_Y(\operatorname{cl}_Y(O))$ かつ $p \in \operatorname{cl}_Y(M \setminus \{p\})$ である（すなわち `[L-0498]`(a)(c)(d) の仮定はいずれも満たされない）。
2. 任意の実数 $r \in (0, 1)$ と任意の関数 $f : (0, 1) \to \mathbb{N}$ に対し、基本矩形開近傍 $V := (-r, r) \times W_f$（ここで $W_f := \{\infty\} \cup \{(\alpha, m) : m \ge f(\alpha)\}$）は条件 (ii) $\operatorname{cl}_Y(V) \cap M \subseteq \operatorname{cl}_Y(V \cap O)$ に反する。（一方 `[L-0499]`(2) により $(Y, O, p)$ は `[L-0498]` の意味で $(\text{P3-M})$ を満たす。）

## L-0524 [非形式検証済み/未着手] deps=['L-0002', 'L-0039', 'L-0048', 'L-0370', 'L-0496', 'L-0498', 'L-0507', 'L-0521', 'L-0522', 'L-0523'] 証明: ledger/proofs/L-0524.md
仮定: ['A ⊆ ℙ は非空・高々可算・局所コンパクトな閉部分集合である。', '実数の Archimedes 性（ZFC の標準定理）。', 'Classical.choice（L-0521〜09 経由）。']
A ⊆ ℙ を任意の非空・高々可算・局所コンパクトな閉部分集合（とくに任意の非空 K ∈ ℐ_ctbl(ℙ)、および任意の非空高々可算閉離散部分集合を含む）とし、L-0521 の X_A, π_A を用いる。このとき次が成り立つ。(1) 任意の Õ ∈ τ_{X_A} に対し O := π_A^{-1}(Õ) ∈ τ_{Z_ℙ}、M := cl_{Z_ℙ}(O) ∖ O とおくと、すべての p ∈ M において Z_ℙ の開近傍基 𝒱 ⊆ τ_{Z_ℙ} が存在し、(i) 𝒱 は Z_ℙ の単一 CP 族であり、(ii) 全 V ∈ 𝒱 で cl_{Z_ℙ}(V) ∩ M ⊆ cl_{Z_ℙ}(V ∩ O) を満たす（さらに [L-0496](2) より (O, p) で [L-0370] の性質 (P) も成り立つ）。(2) A_ex := {m⌒0^ω : m ∈ ℕ} は非空・可算無限・閉離散であり、Õ_ex := ⋃_{m ≥ 1} {h ∈ X_{A_ex} : h(m⌒0^ω) > 1/m ∧ ∀ i < m, h(i⌒0^ω) > -1/m} ∈ τ_{X_{A_ex}} および O_ex := π_{A_ex}^{-1}(Õ_ex) は、𝟎 ∈ M_ex := cl_{Z_ℙ}(O_ex) ∖ O_ex、𝟎 ∉ int_{Z_ℙ}(cl_{Z_ℙ}(O_ex))、および 𝟎 ∈ cl_{Z_ℙ}(M_ex ∖ {𝟎}) をすべて満たす（[L-0498](c)(d) は適用できないが (1) が成立する非退化例）。

## L-0528 [非形式検証済み/未着手] deps=['L-0002', 'L-0005', 'L-0290', 'L-0317', 'L-0378', 'L-0423', 'L-0472', 'L-0494', 'L-0495', 'L-0525', 'L-0526'] 証明: ledger/proofs/L-0528.md
仮定: ['(X, τ) は Type 0 の M_3 空間、O ∈ τ、p ∈ ∂O = cl_X(O) ∖ O、(∂O, τ_{∂O}) は [L-0378] の意味で σ-mosaical 開基を持つ。', '(2)（および (3) の (2) 適用部）では [L-0423](1)（非形式検証済み・LLM 検証のみ・文献で既知の定理の書き起こし、形式未着手）を仮定する。']
(X, τ) を Type 0 の M_3 空間、O ∈ τ（O = ∅ を許す）、∂O := cl_X(O) ∖ O、p ∈ ∂O とし、部分空間 (∂O, τ_{∂O}) が [L-0378] の意味で σ-mosaical 開基を持つと仮定する。(1) 無条件に（直接引用した主張には [L-0397]・[L-0423] は含まれない）、[L-0290] による D ⊆ O（O で閉離散、cl_X(D) = D ∪ ∂O、各 d ∈ D は D ∪ ∂O の孤立点、D は D ∪ ∂O で稠密）に対し Y := D ∪ ∂O = cl_X(D)（部分空間位相 τ_Y）は Type 0 の M_3 空間で Iso(Y) = D が稠密かつ Y ∖ Iso(Y) = ∂O であり、[L-0378] の意味で σ-mosaical 開基を持ち、[L-0472](c)(b)(a) を満たす。(2) [L-0423](1)（非形式検証済み・文献既知定理の書き起こし）を仮定すれば、(Y, τ_Y) は M_1 空間であり、(O, p) で性質 (P)（[L-0317] の定義）が成り立つ。(3) とくに (∂O, τ_{∂O}) が (i) σ-局所有限開基を持つ（とくに距離化可能な場合を含む）、(ii) 閉離散部分空間の可算和である（とくに ∂O が高々可算な場合を含む）、(iii) 可算ネットワークを持つ M_0 空間である、のいずれかを満たすとき、(1) および（[L-0423](1) 下で）(2) が成り立つ。

## L-0578 [非形式検証済み/形式検証済み] deps=[] 証明: ledger/proofs/L-0578.md
仮定: ['(Z, τ_Z), (W, τ_W) は Type 0 の位相空間（空空間を許す）で Proj.IsM1(Z)。']
$(Z, \tau_Z)$ および $(W, \tau_W)$ を Type 0 の位相空間（空空間を許す）とし、`Proj.IsM1(Z)`（`SPEC.md` §2.4）とする。
1. 任意の開部分空間 $U \in \tau_Z$（部分空間位相 $\tau_U := \{V \cap U : V \in \tau_Z\}$）は `Proj.IsM1(U)` を満たす。
2. $h : Z \to W$ が位相同型（連続全単射で逆写像も連続）であるならば `Proj.IsM1(W)` が成り立つ。

## L-0579 [非形式検証済み/未着手] deps=['L-0002', 'L-0006', 'L-0158', 'L-0188', 'L-0266', 'L-0281', 'L-0440', 'L-0567', 'L-0578'] 証明: ledger/proofs/L-0579.md
仮定: ['(Z, τ_Z), (Y, τ_Y) は Type 0 の位相空間（空空間を許す）、Proj.IsM1(Z)、f : Z → Y は閉連続全射。']
$(Z, \tau_Z), (Y, \tau_Y)$ を Type 0 の位相空間（空空間を許す）、`Proj.IsM1(Z)`、$f : Z \to Y$ を閉連続全射とする。$A_H, K_H, C_{\mathrm{CP}}$ は `[L-0188]` の定義、`Proj.IsM3`・`Proj.IsM1` は `SPEC.md` §2.6・§2.4、$\sigma$-離散（高々可算個の離散部分空間の和）は `[L-0266]` の定義に従い、部分集合 $S \subseteq Y$ が **散在**であるとは任意の空でない部分集合 $T \subseteq S$ が $T$ の部分空間位相における孤立点を持つことをいう。
$$E_f := \{y \in Y : |f^{-1}(\{y\})| \ge 2\},\quad H_f := \operatorname{cl}_Y(E_f),\quad H_f' := \{y \in H_f : y \in \operatorname{cl}_Y(H_f \setminus \{y\})\},$$
および $N_{\mathrm{open}}(f) := Y \setminus O_{\mathrm{open}}(f)$（ここで $O_{\mathrm{open}}(f)$ は `[L-0567]`(2) の局所開域）と定める。このとき次が成り立つ（直接引用した主張には `[L-0397]` は含まれない）：
1. `Proj.IsM3(Y)` であり、とくに $(Y, \tau_Y)$ は $T_3$ 空間である。
2. $H_f \setminus H_f' \subseteq C_{\mathrm{CP}}(Y) \subseteq A_H(Y)$ であり、したがって $K_H(Y) \subseteq N_{\mathrm{open}}(f) \cap H_f'$ が成り立つ。
3. もし $K_H(Y) \neq \emptyset$ ならば、$K_H(Y)$ は部分空間として孤立点を持たず、さらに $K_H(Y) \cap O \neq \emptyset$ を満たす任意の開集合 $O \in \tau_Y$ に対して $K_H(Y) \cap O$ は $\sigma$-離散でない（とくに非可算である）。
4. もし $N_{\mathrm{open}}(f) \cap H_f'$ が $\sigma$-離散であるか、または散在であるならば、`Proj.IsM1(Y)` かつ $K_H(Y) = \emptyset$ が成り立つ。

## L-0593 [非形式検証済み/未着手] deps=['L-0002', 'L-0005', 'L-0013', 'L-0025', 'L-0188', 'L-0232', 'L-0281', 'L-0357', 'L-0432', 'L-0433', 'L-0439', 'L-0558', 'L-0559', 'L-0571', 'L-0578', 'L-0584', 'L-0592'] 証明: ledger/proofs/L-0593.md
仮定: ['$(L, \\tau_L)$ は空でない `Type 0` の $M_3$ 空間（`Proj.IsM3(L)`）かつ $A_H(L) = \\emptyset$（`[L-0188]` の定義）である', '依存する `[L-0357]`・`[L-0439]`・`[L-0571]`（(1b)(2c) のみ使用）は非形式検証済み（前提つき合格・未検証の前提なし）である', 'ZFC の選択公理（`Classical.choice`）を使用する']
$(L, \tau_L)$ を空でない `Type 0` の $M_3$ 空間（`Proj.IsM3(L)`）とし、$A_H(L) = \emptyset$（すなわち $K_H(L) = L \neq \emptyset$；`[L-0188]` の定義）とする。また $\mathbb{N} := \{0, 1, 2, \dots\}$、部分空間位相は $\tau_S := \{O \cap S : O \in \tau_L\}$、クラス $\mathcal{E}$ は `[L-0559]` の定義（(e1) WAP, (e2) 逐次, (e3) Fréchet–Urysohn, (e4) $k$-空間, (e5) 第一可算, (e6) 距離化可能, (e7) 可算コンパクトまたは擬コンパクト）、局所クラス $\mathcal{E}$・局所有限は `[L-0584]` の定義、局所コンパクト・Čech 完備は `[L-0558]` の定義、完備距離化可能は `[L-0571]` の定義、疎閉集合・Baire 空間は `[L-0232]` の定義に従う。このとき次が成り立つ：
1. （$L$-局所有限 Baire 族の閉包和の疎性）$\{N_\beta\}_{\beta \in \Delta}$（$\Delta : \mathrm{Type\ 0}$、$\Delta = \emptyset$ および $N_\beta = \emptyset$ を許す）を $L$ で局所有限な部分空間族（各 $N_\beta \subseteq L$ の $L$-閉性・$F_\sigma$ 性・クラス $\mathcal{E}$ 性は仮定しない）とし、すべての $\beta \in \Delta$ について $N_\beta$ が Baire 空間であるとする。このとき $K := \bigcup_{\beta \in \Delta} \operatorname{cl}_L(N_\beta)$ は $L$ の疎閉集合（$\operatorname{cl}_L(K) = K$ かつ $\operatorname{int}_L(K) = \emptyset$）であり、$V := L \setminus K \in \tau_L$ は空でない稠密開集合であって `Proj.IsM3(V)` および $A_H(V) = \emptyset$（すなわち $K_H(V) = V \neq \emptyset$）を満たす。
2. （混在被覆の統一除外）$L$ は次の形 $L = F_1 \cup F_2 \cup M$ のいかなる表示も持たない：
   - (i) $F_1 = \bigcup_{n \in \mathbb{N}} \bigcup_{\alpha \in \Gamma_n} M_{n, \alpha}$（各 $\Gamma_n : \mathrm{Type\ 0}$、$\Gamma_n = \emptyset$ および $M_{n, \alpha} = \emptyset$ を許す）であって、各 $n \in \mathbb{N}$ で添字付き族 $\{M_{n, \alpha}\}_{\alpha \in \Gamma_n}$ が $L$ で局所有限であり、各 $(n, \alpha)$（$n \in \mathbb{N},\ \alpha \in \Gamma_n$）ごとに独立に、(a) $M_{n, \alpha}$ が $L$ の $F_\sigma$ 集合かつ部分空間として局所クラス $\mathcal{E}$、または (b) $M_{n, \alpha}$ が（$L$-閉性も $F_\sigma$ 性も局所閉性も仮定せず）部分空間として局所コンパクト、のいずれかが成り立つ。
   - (ii) $F_2 = \bigcup_{k \in \mathbb{N}} H_k$（$H_k = \emptyset$ を許す）であって、すべての $k \in \mathbb{N}$ に対し $H_k$ が $L$ の閉集合かつ部分空間として `Proj.IsM1(H_k)` を満たす。
   - (iii) $M \subseteq L$ は $\operatorname{int}_L(\operatorname{cl}_L(M)) = \emptyset$（疎）を満たす（とくに、(1) により、任意の $L$-局所有限 Baire 部分空間族 $\{N_\beta\}_{\beta \in \Delta}$ の和 $M := \bigcup_{\beta \in \Delta} N_\beta$ を含み、さらに `[L-0571]`(1b) により各 $N_\beta$ が Čech 完備・局所コンパクト Hausdorff・完備距離化可能のいずれかである場合を含む）。

## L-0636 [非形式検証済み/未着手] deps=['L-0002', 'L-0005', 'L-0007', 'L-0009', 'L-0129', 'L-0146', 'L-0270', 'L-0434'] 証明: ledger/proofs/L-0636.md
仮定: ['(X, τ) は Type 0 の M_3 空間（Proj.IsM3、X = ∅ を許す）', 'Y ⊆ X は閉集合で、部分空間 Y は (E) を持つ（Y = ∅ を許す）', '𝒟 は X の閉集合からなる CP 族（集合族）、𝔉 は X の閉集合全体', '選択公理（依存補題の中と、各 n で族を選ぶところで使う）']
位相空間は Type 0 とする。添字付き部分集合族 {A_i}_{i∈I} が CP（閉包保存）とは、全ての J ⊆ I で cl ⋃_{i∈J} A_i = ⋃_{i∈J} cl A_i となることをいう（集合族では、任意の部分族で同じ等式が成り立つこと）。空間 Z が (E) を持つとは、Z の全ての閉集合 H が Z で CP 外開基（開集合の CP 族で、全ての元が H を含み、H を含む任意の開集合がある元を含むもの）を持つことをいう（[L-0434] の定義と同じ）。(X, τ) を M_3 空間（SPEC.md §2.6 / Proj.IsM3、X = ∅ を許す）、Y ⊆ X を閉集合で部分空間として (E) を持つもの（Y = ∅ を許す）、𝒟 を X の閉集合からなる CP 族（集合族）、𝔉 を X の閉集合全体とする。cl, int は X でとる。このとき写像 M : 𝒟 × 𝔉 → 𝒫(X) が存在して、次の (a)〜(d) を満たす。(a) 全ての (D, F) ∈ 𝒟 × 𝔉 で M(D, F) ∩ F = ∅。(b) 全ての (D, F) ∈ 𝒟 × 𝔉 で (D ∩ Y) ∖ F ⊆ int M(D, F)。(c) 添字付き族 {D ∪ M(D, F)}_{(D, F) ∈ 𝒟 × 𝔉} は閉集合からなる CP 族である。すなわち、全ての J ⊆ 𝒟 × 𝔉 で ⋃_{(D, F) ∈ J} (D ∪ M(D, F)) は閉集合である。(d) 全ての (D, F) ∈ 𝒟 × 𝔉 で M(D, F) ∩ Y ⊆ cl int M(D, F)。

## L-0637 [非形式検証済み/未着手] deps=['L-0002', 'L-0182', 'L-0188', 'L-0205', 'L-0263', 'L-0281', 'L-0434', 'L-0636'] 証明: ledger/proofs/L-0637.md
仮定: ['(X, τ) は Type 0 の M_3 空間（Proj.IsM3、X = ∅ を許す）', '(Y_k)_{k∈ℕ} は X の閉集合の列で X = ⋃_k Y_k（Y_k = ∅ を許す）', '各 k で、部分空間 Y_k が (E) を持つか、Y_k ∩ K_H(X) = ∅ である', '選択公理（μ、𝒟_0、M_k、U_1、D_0 の選択と、依存補題の中で使う）']
位相空間は Type 0 とする。A_H(·)、K_H(·)、C_CP(·) は [L-0188] の定義による。CP（閉包保存）族とは、任意の部分族の和の閉包が各元の閉包の和に等しい族をいう。空間 Z が (E) を持つとは、Z の全ての閉集合 H が Z で CP 外開基（開集合の CP 族で、全ての元が H を含み、H を含む任意の開集合がある元を含むもの）を持つことをいう（[L-0434] の定義と同じ）。(X, τ) を M_3 空間（SPEC.md §2.6 / Proj.IsM3、X = ∅ を許す）とし、(Y_k)_{k∈ℕ} を X の閉集合の列（Y_k = ∅ を許す）で X = ⋃_{k∈ℕ} Y_k を満たすものとする。各 k について、次の (α) または (β) が成り立つとする（k ごとにどちらでもよい）。(α) 部分空間 Y_k は (E) を持つ。(β) Y_k ∩ K_H(X) = ∅。このとき C_CP(X) = X であり、Proj.IsM1(X) が成り立つ。

## L-0638 [非形式検証済み/未着手] deps=['L-0007', 'L-0013', 'L-0188', 'L-0438', 'L-0637'] 証明: ledger/proofs/L-0638.md
仮定: ['Z は Type 0 の M_3 空間（Proj.IsM3、Z = ∅ を許す）', '(F_n)_{n∈ℕ} は Z の閉集合の列で、各部分空間 F_n は Proj.IsM1 を満たす（F_n = ∅ を許す）', '(2) では (i)〜(iii) のどれか 1 つ。(3) では K_H(Z) ⊆ ⋃_n F_n と、(3a)〜(3c) のどれか 1 つ']
位相空間は Type 0 とする。K_H(·) は [L-0188] の定義による。Z を M_3 空間（SPEC.md §2.6 / Proj.IsM3、Z = ∅ を許す）、(F_n)_{n∈ℕ} を Z の閉集合の列（F_n = ∅ を許す）で、各部分空間 F_n が Proj.IsM1（SPEC.md §2.4）を満たすものとする。K := K_H(Z)、A := Z ∖ ⋃_{n∈ℕ} F_n とおく。(1) 次の (i)〜(iii) は互いに同値であり、どれも K ⊆ ⋃_n F_n を含意する。(i) Z の G_δ 集合 G で K ⊆ G ⊆ ⋃_n F_n となるものがある。(ii) Z の F_σ 集合 S で A ⊆ S、S ∩ K = ∅ となるものがある。(iii) Z の閉集合の列 (Y_k)_{k∈ℕ} で Z = ⋃_k Y_k、かつ各 k に有限集合 I_k ⊆ ℕ があって Y_k ∩ K ⊆ ⋃_{n∈I_k} F_n となるものがある。(2) (i)〜(iii) のどれかが成り立てば Proj.IsM1(Z) である。(3) さらに K ⊆ ⋃_n F_n とする。次の (3a)〜(3c) のどれかが成り立てば Proj.IsM1(Z) である。(3a) ⋃_n F_n が Z の G_δ 集合または閉集合である。(3b) K が Z の G_δ 集合である。(3c) cl K ⊆ ⋃_n F_n（閉包は Z でとる）。（K ⊆ ⋃_n F_n だけから (i) が出るとは主張しない。）

## L-0639 [非形式検証済み/未着手] deps=['L-0002', 'L-0007', 'L-0024', 'L-0035', 'L-0050'] 証明: ledger/proofs/L-0639.md
仮定: ['ZFC（選択公理 Classical.choice：ステップ 2 の代表元 V_B の選択、ステップ 5 の代表点 a_{m,S} の選択、ステップ 6 の W_{m,S}(V, H) の選択、ステップ 8 の代表元 (V_E, H_E) の選択、および依存補題経由）', '(Y, τ_Y) は Type 0 の M_3 空間（SPEC.md §2.6 / Proj.IsM3、Y = ∅ を許す）', 'G は [L-0007] の閉層化写像、g(n, a) := G({a}, n)', 'O ∈ τ_Y、M := cl_Y(O) ∖ O、F ⊆ M は Y の閉集合（F = ∅、F = M を許す）、k ∈ ℕ', '𝒱 ⊆ τ_Y は Y の単一 CP 開族（𝒱 = ∅ を許す）で、∀ V ∈ 𝒱, ∂_Y(V) ∩ F = ∅', '∀ a ∈ M ∖ F, 𝒰_a ⊆ τ_Y は Y の単一 CP 族である a の開近傍基']
背景理論は ZFC（選択公理 Classical.choice を含む）、位相空間はいずれも Type 0、ℕ := {0, 1, 2, ...} とする。位相空間 (Y, τ_Y) と A ⊆ Y に対し、閉包を cl_Y(A)、境界を ∂_Y(V) := cl_Y(V) ∖ V と書く。単一 CP 族（CP 族）とは閉包保存族（任意の部分族 𝒜' ⊆ 𝒜 に対し cl_Y(⋃ 𝒜') = ⋃_{A ∈ 𝒜'} cl_Y(A)；SPEC.md §2.2）をいい、単一 CP 開族とは開集合からなる単一 CP 族をいう。いま (Y, τ_Y) を Type 0 の M_3 空間（SPEC.md §2.6 / Proj.IsM3、Y = ∅ を許す）、G を [L-0007] が与える閉層化写像とし、各 n ∈ ℕ と a ∈ Y に対し g(n, a) := G({a}, n) ∈ τ_Y とおく（[L-0002] の T_1 性より {a} は閉集合）。O ∈ τ_Y、M := cl_Y(O) ∖ O、F ⊆ M を Y の閉集合（F = ∅、F = M を許す）、k ∈ ℕ とする。さらに、𝒱 ⊆ τ_Y を Y の単一 CP 開族（𝒱 = ∅ を許す）であって全ての V ∈ 𝒱 が ∂_Y(V) ∩ F = ∅ を満たすものとし、各 a ∈ M ∖ F に対し a の開近傍基 𝒰_a ⊆ τ_Y であって Y の単一 CP 族であるものが与えられているとする。Λ := {(V, H) ∈ 𝒱 × τ_Y : cl_Y(V) ⊆ H} とおく。このとき写像 E : Λ → τ_Y が存在して、次を全て満たす：
1. 全ての (V, H) ∈ Λ に対し、V ⊆ E(V, H) ⊆ H。
2. ℰ := {E(V, H) : (V, H) ∈ Λ} ⊆ τ_Y は Y の単一 CP 開族である。
3. 全ての (V, H) ∈ Λ および全ての x ∈ (cl_Y(E(V, H)) ∩ M) ∖ cl_Y(E(V, H) ∩ O) に対し、ある a ∈ cl_Y(V) ∩ (M ∖ F) およびある W ∈ 𝒰_a が存在して、a ∈ W ⊆ E(V, H) ∩ g(k, a) ∩ H かつ x ∈ ∂_Y(W) ∩ M が成り立つ。

## L-0640 [非形式検証済み/未着手] deps=['L-0002', 'L-0007', 'L-0497', 'L-0639'] 証明: ledger/proofs/L-0640.md
仮定: ['ZFC（選択公理 Classical.choice：各 a ∈ M ∖ F での単一 CP 開近傍基 𝒰_a の選択、および [L-0639]・[L-0497] 経由）', '(Y, τ_Y) は Type 0 の M_3 空間（SPEC.md §2.6 / Proj.IsM3、Y = ∅ を許す）', 'O ∈ τ_Y、M := cl_Y(O) ∖ O、p ∈ M', 'F ⊆ M は Y の閉集合（F = ∅、F = M を許す）で M ∖ F ⊆ P_3(Y, O)', '𝒱 = ⋃_{n ∈ ℕ} 𝒱_n ⊆ τ_Y は各 𝒱_n が Y の単一 CP 開族（空族許容）である σ-CP 族', '∀ H ∈ τ_Y, (p ∈ H ⇒ ∃ V ∈ 𝒱, p ∈ V ⊆ H) かつ ∀ V ∈ 𝒱, ∂_Y(V) ∩ F = ∅']
背景理論は ZFC（選択公理 Classical.choice を含む）、位相空間はいずれも Type 0、ℕ := {0, 1, 2, ...} とする。単一 CP 族（SPEC.md §2.2）・σ-CP 族（SPEC.md §2.3）・∂_Y(V) := cl_Y(V) ∖ V を用い、M_3 空間 (Y, τ_Y) と O ∈ τ_Y、M := cl_Y(O) ∖ O に対して P_3(Y, O) := {q ∈ M : (Y, O, q) が [L-0497](1) の条件を満たす（すなわち、q の開近傍基 𝒰 ⊆ τ_Y であって Y の単一 CP 族であり、全ての W ∈ 𝒰 が cl_Y(W) ∩ M ⊆ cl_Y(W ∩ O) を満たすものが存在する）} と定める。いま (Y, τ_Y) を Type 0 の M_3 空間（SPEC.md §2.6 / Proj.IsM3、Y = ∅ を許す）、O ∈ τ_Y、M := cl_Y(O) ∖ O、p ∈ M とする。Y の閉集合 F ⊆ M（F = ∅、F = M を許す）と、開集合の σ-CP 族 𝒱 = ⋃_{n ∈ ℕ} 𝒱_n ⊆ τ_Y（各 𝒱_n は Y の単一 CP 開族、空族を許す）が存在して、次の (i)〜(iii) を満たすとする：
- (i) M ∖ F ⊆ P_3(Y, O)。
- (ii) 全ての H ∈ τ_Y（p ∈ H）に対し、ある V ∈ 𝒱 が存在して p ∈ V ⊆ H。
- (iii) 全ての V ∈ 𝒱 に対し、∂_Y(V) ∩ F = ∅。
このとき、p ∈ P_3(Y, O) が成り立つ。

## L-0641 [非形式検証済み/未着手] deps=['L-0002', 'L-0006', 'L-0009', 'L-0270', 'L-0370', 'L-0434', 'L-0438', 'L-0496', 'L-0497', 'L-0640'] 証明: ledger/proofs/L-0641.md
仮定: ['ZFC（選択公理 Classical.choice：ステップ 6 の代表添字 α_W の選択、および依存補題経由）', '(Y, τ_Y) は Type 0 の M_1 空間（SPEC.md §2.4 / Proj.IsM1、Y = ∅ を許す）', 'O ∈ τ_Y、M := cl_Y(O) ∖ O、p ∈ F ⊆ M、F は Y の閉集合で M ∖ F ⊆ P_3(Y, O)', '(c1) 各 n ∈ ℕ で ℬ_n は (F, τ_F) の clopen 集合からなる (F, τ_F) の単一 CP 族（ℬ_n = ∅ を許す）', '(c2) ∀ G_F ∈ τ_F, (p ∈ G_F ⇒ ∃ n ∈ ℕ, ∃ C ∈ ℬ_n, p ∈ C ⊆ G_F)']
背景理論は ZFC（選択公理 Classical.choice を含む）、位相空間はいずれも Type 0、ℕ := {0, 1, 2, ...} とする。A ⊆ Y に対し部分空間位相を τ_A := {U ∩ A : U ∈ τ_Y}、閉包を cl_Y(·), cl_A(·)、内部を int_Y(·)、境界を ∂_Y(V) := cl_Y(V) ∖ V と書く。単一 CP 族は SPEC.md §2.2、性質 (P) は [L-0370]、P_3(Y, O) := {q ∈ M : (Y, O, q) が [L-0497](1) の条件（q の開近傍基 𝒰 ⊆ τ_Y であって Y の単一 CP 族であり、全ての W ∈ 𝒰 が cl_Y(W) ∩ M ⊆ cl_Y(W ∩ O) を満たすものが存在すること）を満たす} とする。いま (Y, τ_Y) を Type 0 の M_1 空間（SPEC.md §2.4 / Proj.IsM1、Y = ∅ を許す）、O ∈ τ_Y、M := cl_Y(O) ∖ O、p ∈ M とする。Y の閉集合 F ⊆ M であって M ∖ F ⊆ P_3(Y, O) を満たすものが存在し、さらに p ∈ F において、次の条件を満たす部分集合族の列 {ℬ_n}_{n ∈ ℕ} が存在するとする：
- (c1) 各 n ∈ ℕ に対し、ℬ_n は部分空間 (F, τ_F) の clopen（開かつ閉）集合からなる (F, τ_F) での単一 CP 族である（ℬ_n = ∅ を許す）。
- (c2) 任意の G_F ∈ τ_F（p ∈ G_F）に対し、ある n ∈ ℕ と C ∈ ℬ_n が存在して p ∈ C ⊆ G_F が成り立つ。
このとき、p ∈ P_3(Y, O) が成り立ち、したがって (O, p) で性質 (P)（Y の閉集合からなる単一 CP 族 ℬ_0 が存在して、p の任意の開近傍 U ∈ τ_Y に対し p ∈ B ⊆ U となる B ∈ ℬ_0 があり、全ての B ∈ ℬ_0 が B = cl_Y(B ∩ O) を満たす）が成り立つ。

## L-0642 [非形式検証済み/未着手] deps=['L-0002', 'L-0004', 'L-0005', 'L-0006', 'L-0021', 'L-0370', 'L-0496', 'L-0497', 'L-0641'] 証明: ledger/proofs/L-0642.md
仮定: ['ZFC（選択公理 Classical.choice：ステップ 3 の単射 θ ↪ M を構成する x_α の選択、および依存補題経由）', '(Y, τ_Y) は Type 0 の M_1 空間（SPEC.md §2.4 / Proj.IsM1、Y = ∅ を許す）', 'O ∈ τ_Y、M := cl_Y(O) ∖ O']
背景理論は ZFC（選択公理 Classical.choice を含む）、位相空間はいずれも Type 0、ℕ := {0, 1, 2, ...} とする。A ⊆ Y に対し部分空間位相を τ_A := {U ∩ A : U ∈ τ_Y}、閉包を cl_Y(·), cl_A(·) と書く。単一 CP 族は SPEC.md §2.2、性質 (P) は [L-0370]、P_3(Y, O) := {q ∈ M : (Y, O, q) が [L-0497](1) の条件（q の開近傍基 𝒰 ⊆ τ_Y であって Y の単一 CP 族であり、全ての W ∈ 𝒰 が cl_Y(W) ∩ M ⊆ cl_Y(W ∩ O) を満たすものが存在すること）を満たす} とする。いま (Y, τ_Y) を Type 0 の M_1 空間（SPEC.md §2.4 / Proj.IsM1、Y = ∅ を許す）、O ∈ τ_Y、M := cl_Y(O) ∖ O とする。M の各閉部分集合 F ⊆ M に対し、S(F) := {q ∈ F : q は (F, τ_F) において次の (c1)・(c2) を満たす族列 {ℬ_n}_{n ∈ ℕ} を持たない}（ここで (c1)：各 n ∈ ℕ で ℬ_n は (F, τ_F) の clopen 集合からなる (F, τ_F) の単一 CP 族（ℬ_n = ∅ を許す）；(c2)：任意の G_F ∈ τ_F（q ∈ G_F）に対しある n ∈ ℕ と C ∈ ℬ_n が存在して q ∈ C ⊆ G_F）、d(F) := cl_Y(S(F)) と定め、順序数上の超限列を F_0 := M、F_{α+1} := d(F_α)、極限順序数 λ で F_λ := ⋂_{α < λ} F_α により定義する。このとき、ある順序数 α_0 が存在して F_∞ := F_{α_0} は次を全て満たす：
1. F_∞ は Y の閉集合であり、F_∞ ⊆ M かつ d(F_∞) = F_∞。
2. M ∖ F_∞ ⊆ P_3(Y, O)（とくに F_∞ = ∅ ならば P_3(Y, O) = M であり、全ての p ∈ M で (O, p) の性質 (P) が成り立つ）。
3. (F_∞, τ_{F_∞}) の任意の空でない開集合 U_0 ∈ τ_{F_∞} は非可算である。

## L-0643 [非形式検証済み/未着手] deps=['L-0004', 'L-0005', 'L-0146', 'L-0184', 'L-0188', 'L-0232', 'L-0234', 'L-0235', 'L-0257', 'L-0271', 'L-0281'] 証明: ledger/proofs/L-0643.md
仮定: ['ZFC（選択公理 Classical.choice・可算選択・従属選択・Zorn の補題；依存する [L-0146]・[L-0234]・[L-0235]・[L-0257]・[L-0271] 経由）', '標準 ZFC 事実：Urysohn の補題、Weierstrass の M 判定法、|(0, 1)| = 2^{ℵ₀}（[L-0257] の台帳ヘッダ未検証前提経由）', '(Z, τ_Z) は Type 0 の M_3 空間（SPEC.md §2.6 / Proj.IsM3、Z = ∅ を許す）', '(a) H ⊆ K_H(Z) は Z の G_δ 集合；(b) さらに cl_Z(H) = K_cl；(c) さらに ¬Proj.IsM1(Z)、cl_Z(A_H(Z)) = Z、U := int_Z(K_cl) ≠ ∅ かつ K_H(Z) が Z の G_δ（または対偶側）']
背景理論は ZFC（選択公理 Classical.choice・可算選択・従属選択・Zorn の補題を含む）、位相空間はいずれも Type 0、ℕ := {0, 1, 2, ...} とする。位相空間 (X, τ_X) において部分集合 A ⊆ X が G_δ 集合であるとは開集合列 (O_n)_{n ∈ ℕ} ∈ τ_X^ℕ で A = ⋂_{n ∈ ℕ} O_n となることをいう。A ⊆ X には部分空間位相 τ_A := {O ∩ A : O ∈ τ_X} を入れる。A_H(·), K_H(·) は [L-0188]（[L-0184] と字義一致）、疎閉集合・第一類集合・Baire 空間は [L-0232]、第一類空間・非第一類空間・Banach の Baire 開核 G(X) は [L-0235] の定義に従う。いま (Z, τ_Z) を Type 0 の M_3 空間（SPEC.md §2.6 / Proj.IsM3、Z = ∅ を許す）とし、K_cl := cl_Z(K_H(Z)) に部分空間位相 τ_{K_cl} を入れる。このとき次が成り立つ：
- (a) Z の G_δ 集合 H ⊆ Z が H ⊆ K_H(Z) を満たすとする。V := int_{K_cl}(cl_Z(H))（部分空間位相 τ_V）とおくと、(V, τ_V) は第一類空間であり、その Banach の Baire 開核 G(V) は空集合である（とくに V の空でない開部分空間はいずれも第一類空間かつ非 Baire 空間である）。
- (b) もし Z の G_δ 集合 H ⊆ Z で H ⊆ K_H(Z) かつ cl_Z(H) = K_cl を満たすものが存在するならば——とくに K_H(Z) 自身が Z の G_δ 集合であるならば——(K_cl, τ_{K_cl}) は第一類空間であり、G(K_cl) = ∅ である（とくに K_cl の空でない開部分空間はいずれも第一類空間かつ非 Baire 空間である）。
- (c) さらに Z が ¬Proj.IsM1(Z)、cl_Z(A_H(Z)) = Z、かつ U := int_Z(K_cl) ≠ ∅ を満たす（[L-0257] の仮定）とする。もし K_H(Z) が Z の G_δ 集合であるならば、[L-0257] の 3 分岐のうち分岐 (1) と分岐 (2) は成り立たず、分岐 (3)（B = ∅ かつ (U, τ_U) は第一類空間）が成り立ち、さらに G(U) = ∅ である。とくに、任意の Type 0 の M_3 空間 (Z', τ_{Z'}) が [L-0257] の仮定と分岐 (1) または分岐 (2) を満たすならば（より一般に、cl_{Z'}(K_H(Z')) が非第一類空間であるならば）、K_H(Z') は Z' の G_δ 集合ではなく、さらに [L-0281](1) により ¬Proj.IsM1(Z') である。（注：依存補題 [L-0257] 経由で標準 ZFC 事実である Urysohn の補題、Weierstrass の M 判定法、|(0, 1)| = 2^{ℵ₀} も前提に含む。）

## X-0173 行き止まり
方法の限界：主張 (★)「任意の `Type 0` の $M_3$ 空間 $Z$ に対し、閉集合列 $(F_n)_{n \in \mathbb{N}}$（各 $F_n$ は `Proj.IsM1(F_n)`）で $K_H(Z) \subseteq \bigcup_{n \in \mathbb{N}} F_n$ ならば `Proj.IsM1(Z)`」を、`[L-0435]` の手順 8〜17 の再帰をそのまま $Z_k := F_{\varepsilon(k)}$ で走らせて証明する方法は、$A := Z \setminus \bigcup_{n \in \mathbb{N}} F_n \subseteq A_H(Z)$ 上に $Z_k$ の覆いがなく手順 14・17 で $i$ に依存しない開近傍 $\mu(x, N_k(x))$ が得られない（かつ $E_{k+1}$ に追加すると手順 12 が破綻する）ため止まる（なお有限和の場合は `[L-0439]` と `[L-0271]`(3) で従う）。
反例/理由: 反例はなく証明法の限界。 【追記（R54）：K_H(Z) と ⋃_n F_n の間に G_δ 集合がある場合（⋃_n F_n が G_δ、K_H(Z) が G_δ、cl K_H(Z) ⊆ ⋃_n F_n の各場合を含む）は、R54-P1/D-L3（L-0638）により Proj.IsM1(Z) が出る。(★) の残りは次の (★′) だけである：Z は M_3 空間、F_n は Z の閉 M_1 部分空間、K_H(Z) ⊆ ⋃_n F_n で、K_H(Z) ⊆ G ⊆ ⋃_n F_n となる G_δ 集合 G がないとき、Z は M_1 か。止まる段は前と同じで、A := Z ∖ ⋃_n F_n の点を含む使える片がなく、閉性の段と CP 性の段が動かない。独立した新しい障害ではなく、X-0173 の範囲を絞ったものである。】

## X-0254 行き止まり
決定的（方向全体を閉じる）：「第一類空間（とくに距離化可能な M_3 空間）E の閉部分空間 F も第一類空間である」（とくに P3 補題外にあった「A_H(E) = ∅ かつ [L-0236](1) より E が第一類空間ならば、K_H(Z_B) ⊆ E × {0} の閉包 K_cl(Z_B) も第一類空間にとどまり [R55-P3/D-L2](b) の反例判定条件を発動できない」）という主張は偽である。
反例/理由: E := [0, 1] × ℚ（通常 Euclid 位相の積空間；距離化可能ゆえ M_3 空間）および F := [0, 1] × {0} ⊆ E（E の閉部分集合）。E = ⋃_{q ∈ ℚ} ([0, 1] × {q}) は疎閉集合の可算和であるため第一類空間である（各 [0, 1] × {q} は閉で、ℚ に孤立点がないため任意非空開集合 (a, b) × (c, d) が q' ≠ q の点を含み内部空）が、閉部分空間 F は [0, 1] と同相な非空コンパクト Hausdorff 空間ゆえ Baire 空間（非第一類空間）である。

## X-0256 行き止まり
個別の例：「ZFC において集合 M の冪集合 𝒫(M) より真に大きい濃度を持つ順序数 θ の例として |M| の後続基数 |M|^+ をとれる」（R55-P1/D-L5 ステップ 3 の括弧内）という主張は偽である。
反例/理由: ZFC + (2^{ℵ₀} = ℵ₂) のモデルで |M| = ℵ₀ をとると、|M|^+ = ℵ₁ < ℵ₂ = |𝒫(M)| となり、|M|^+ は |𝒫(M)| より真に大きい濃度を持たない。

