## L-0453 [非形式検証済み/未着手] deps=['L-0107', 'L-0127', 'L-0146'] 証明: ledger/proofs/L-0453.md
仮定: ['$(Y_1, \\tau_1), (Y_2, \\tau_2)$ は `Type 0` の $M_3$ 空間（空を許す）']
$(Y_1, \tau_1), (Y_2, \tau_2) \in \mathrm{Type\ 0}$ がともに $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、空集合を許す）であるならば、直積位相 $\tau_{\mathrm{prod}}$ を備えた直積空間 $Y_1 \times Y_2$ も $M_3$ 空間（`Proj.IsM3`）である。

## L-0002 [非形式検証済み/形式検証済み] deps=[] 証明: ledger/proofs/L-0002.md
仮定: ['$(X, \\tau)$ は $M_3$ 空間である（SPEC.md §2.6 / Proj.IsM3）。']
任意の位相空間 $(X, \tau)$ が $M_3$ 空間（すなわち $T_1$ 空間であり、かつ各開集合 $U \in \tau$ に開集合列 $\{S(U, n)\}_{n \in \mathbb{N}} \in \tau^{\mathbb{N}}$ を対応させる写像 $S$ で、(i) $U = \bigcup_{n \in \mathbb{N}} S(U, n) = \bigcup_{n \in \mathbb{N}} \overline{S(U, n)}$、(ii) $U \subseteq V \implies \forall n \in \mathbb{N},\ S(U, n) \subseteq S(V, n)$ を満たすものが存在する）であるならば、$(X, \tau)$ は $T_3$ 空間（すなわち $T_1$ 空間かつ正則空間）である。

## L-0005 [非形式検証済み/形式検証済み] deps=[] 証明: ledger/proofs/L-0005.md
仮定: ['$(X, \\tau)$ は $M_3$ 空間である（SPEC.md §2.6 / Proj.IsM3）。', '$Y \\subseteq X$ は部分空間位相 $\\tau_Y = \\{U \\cap Y : U \\in \\tau\\}$ を備える任意の部分集合である。']
任意の位相空間 $(X, \tau)$ が $M_3$ 空間であり、$Y \subseteq X$ が任意の部分集合であるとき、部分空間 $(Y, \tau_Y)$（ここで $\tau_Y := \{U \cap Y : U \in \tau\}$）も $M_3$ 空間である。

## L-0007 [非形式検証済み/形式検証済み] deps=[] 証明: ledger/proofs/L-0007.md
仮定: ['$(X, \\tau)$ は $M_3$ 空間である（SPEC.md §2.6 / Proj.IsM3）。']
$(X, \tau)$ を $M_3$ 空間とする。このとき、各閉集合 $F \subseteq X$ と $n \in \mathbb{N}$ に開集合 $G(F, n) \in \tau$ を対応させる写像 $G$ が存在して、次をすべて満たす：(1) 各 $G(F, n)$ は開集合であり、$F \subseteq G(F, n+1) \subseteq G(F, n)$；(2) 閉集合 $F_1 \subseteq F_2$ に対し、任意の $n \in \mathbb{N}$ で $G(F_1, n) \subseteq G(F_2, n)$；(3) 任意の閉集合 $F$ に対し $F = \bigcap_{n \in \mathbb{N}} G(F, n) = \bigcap_{n \in \mathbb{N}} \overline{G(F, n)}$；(4) 任意の閉集合 $F \subseteq X$ と任意の $x \in X \setminus F$ に対し、ある $n \in \mathbb{N}$ が存在して $x \notin \overline{\bigcup_{y \in F} G(\{y\}, n)}$ が成り立つ（ここで $T_1$ 性より $\{y\}$ は閉集合である）。

## L-0100 [非形式検証済み/未着手] deps=[] 証明: ledger/proofs/L-0100.md
仮定: ['$(X, d)$ は任意の距離空間（$X = \\emptyset$ を含む）である。']
任意の距離空間 $(X, d)$（台集合 $X$ は空集合でもよい）は `problem/SPEC.md` §2.6 の意味で $M_3$ 空間（`Proj.IsM3(X)`）である。

## L-0188 [非形式検証済み/形式検証済み] deps=['L-0004'] 証明: ledger/proofs/L-0188.md
仮定: ['$(X, \\tau)$ は $T_3$ 空間（`SPEC.md` §2.1、$X = \\emptyset$ を許す）である。', '$Y \\subseteq X$ は任意の部分集合であり、(1)(2) では $p \\in \\operatorname{int}_X(Y)$、(3) では $U \\in \\tau$ である。']
任意の位相空間 $(Z, \tau_Z)$ に対し、$A_H(Z) := \{a \in Z : \text{単一 CP 開族 } \mathcal{W}(a) \subseteq \tau_Z \text{ が存在し、} \forall W \in \mathcal{W}(a),\ a \in \operatorname{cl}_Z(W) \land \forall O \in \tau_Z,\ (a \in O \implies \exists W \in \mathcal{W}(a),\ W \subseteq O)\}$、$K_H(Z) := Z \setminus A_H(Z)$、$C_{\mathrm{CP}}(Z) := \{a \in Z : a \text{ は } Z \text{ で単一 CP 開近傍基を持つ}\}$、$E_{\neg\mathrm{CP}}(Z) := Z \setminus C_{\mathrm{CP}}(Z)$ と定める。いま $(X, \tau)$ を $T_3$ 空間（`SPEC.md` §2.1：$T_1$ かつ正則；$X = \emptyset$ を許す）、$Y \subseteq X$ を部分空間位相 $\tau_Y := \{O \cap Y : O \in \tau\}$ を備える任意の部分集合とし、点 $p \in \operatorname{int}_X(Y)$ とする。このとき次が成り立つ：
(1) $p \in A_H(X) \iff p \in A_H(Y)$（同値に $p \in K_H(X) \iff p \in K_H(Y)$）。
(2) $p \in C_{\mathrm{CP}}(X) \iff p \in C_{\mathrm{CP}}(Y)$（同値に $p \in E_{\neg\mathrm{CP}}(X) \iff p \in E_{\neg\mathrm{CP}}(Y)$）。
(3) とくに任意の開集合 $U \in \tau$（部分空間位相 $\tau_U$）に対して、$A_H(U) = A_H(X) \cap U$、$K_H(U) = K_H(X) \cap U$、$C_{\mathrm{CP}}(U) = C_{\mathrm{CP}}(X) \cap U$、および $E_{\neg\mathrm{CP}}(U) = E_{\neg\mathrm{CP}}(X) \cap U$ が成り立つ。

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

## L-0397 [非形式検証済み/未着手] deps=['L-0005', 'L-0007', 'L-0009', 'L-0013', 'L-0024', 'L-0033', 'L-0035', 'L-0050', 'L-0186', 'L-0270', 'L-0297', 'L-0390', 'L-0391', 'L-0393', 'L-0396'] 証明: ledger/proofs/L-0397.md
仮定: ['X は (P) を持つ M_3 空間']
CP 族とは、任意の部分族の和の閉包が各元の閉包の和に等しい族をいう。性質 (P) は [L-0370] の定義（全ての開集合 $O$ と $p\in\operatorname{cl}O\setminus O$ に対し、閉集合の CP 族 $\mathcal B_0$ で、$p$ の任意の開近傍 $U$ に $p\in B\subseteq U$ となる元があり、全ての元が $B=\operatorname{cl}(B\cap O)$ を満たすものがある）とする。$X$ を (P) を持つ $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）とする。このとき次が成り立つ。(a) 全ての閉集合 $M\subseteq X$ は、正則閉集合からなる CP 族 $\mathcal Q$ で、全ての $Q\in\mathcal Q$ が $M\subseteq\operatorname{int}Q$ を満たし、$M$ を含む任意の開集合がある $Q\in\mathcal Q$ を含むものを持つ。(b) 全ての閉集合 $M$ は CP 外開基（開集合の CP 族で、全ての元が $M$ を含み、$M$ を含む任意の開集合がある元を含むもの）を持つ。(c) $X$ は $M_1$ 空間（`Proj.IsM1`）である。

## L-0441 [非形式検証済み/未着手] deps=['L-0005', 'L-0006', 'L-0007', 'L-0009', 'L-0013', 'L-0027', 'L-0129', 'L-0146', 'L-0263', 'L-0270', 'L-0281', 'L-0434', 'L-0438'] 証明: ledger/proofs/L-0441.md
仮定: ['(i)-(iii): X は M_3、X は可算個の局所閉部分空間 S_k の和、各 S_k は部分空間として (E) を持つ', '(iv): X は M_3、局所閉な M_1 部分空間の可算被覆を持つ', '(v): X は M_3、F は閉、F と X∖F は M_1', '(vi): Y は M_1、V は開、cl V ∖ V は M_1']
位相空間は `Type 0` とする。添字付き族 $\{A_i\}_{i\in I}$ が CP とは、全ての $J\subseteq I$ で $\operatorname{cl}\bigcup_JA_i=\bigcup_J\operatorname{cl}A_i$ となること（集合族では任意の部分族で同じ等式）。空間 $Z$ が (E) を持つとは、$Z$ の全ての閉集合 $H$ が CP 外開基（開集合の CP 族で、全ての元が $H$ を含み、$H$ を含む任意の開集合がある元を含むもの）を持つことをいう。局所閉とは閉集合と開集合の共通部分のこと。$X$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、空を許す）とする。
$X=\bigcup_{k\in\mathbb N}S_k$ で、各 $S_k$ は $X$ の局所閉集合（空を許す）、部分空間として (E) を持つとする。このとき (i) $X$ の閉集合の任意の添字付き CP 族 $\{D_i\}_{i\in I}$ と開集合 $W_i\supseteq D_i$ に対し、正則閉集合の添字付き CP 族 $\{C_i\}_{i\in I}$ で $D_i\subseteq\operatorname{int}C_i$、$C_i\subseteq W_i$ となるものがある。(ii) $X$ は (E) を持つ。(iii) $X$ は $M_1$ 空間（`Proj.IsM1`）である。
さらに次が成り立つ。(iv) $X$ が高々可算個の局所閉な $M_1$ 部分空間で覆われるならば、$X$ は $M_1$ である。(v) $F\subseteq X$ が閉集合で、部分空間 $F$ と $X\setminus F$ がともに $M_1$ ならば、$X$ は $M_1$ である。(vi) $Y$ を $M_1$ 空間、$V\subseteq Y$ を開集合、$Z:=\operatorname{cl}_YV$ とする。部分空間 $Z\setminus V$ が $M_1$ ならば、部分空間 $Z$ は $M_1$ である。

## L-0447 [非形式検証済み/未着手] deps=['L-0002', 'L-0005', 'L-0006', 'L-0179', 'L-0188', 'L-0281', 'L-0370', 'L-0432', 'L-0433', 'L-0436', 'L-0438', 'L-0441'] 証明: ledger/proofs/L-0447.md
仮定: ['$(Y, \\tau_Y)$ は `Type 0` の $M_1$ 空間、$V \\in \\tau_Y$、$Z := \\operatorname{cl}_Y(V)$、$M := Z \\setminus V$、$F := R_M(M)$', '主主張：$F$ が $F$ の局所閉 (E) 部分空間の高々可算和（(a)・(b) はそれぞれ上記の代替仮定）']
$(Y, \tau_Y)$ を `Type 0` の $M_1$ 空間（`SPEC.md` §2.4 / `Proj.IsM1`、$Y = \emptyset$ を許す）、$V \in \tau_Y$、$Z := \operatorname{cl}_Y(V)$、$M := Z \setminus V$（部分空間位相）、$F := R_M(M)$（`[L-0179]` の残余核）とする。もし部分空間 $F$ が、$F$ の高々可算個の局所閉部分空間であって各々が部分空間として (E)（全閉集合が CP 外開基を持つこと、`[L-0441]`）を持つものの和で表されるならば、$M$ は $M_1$ 空間であり、したがって $Z$ は $M_1$ 空間である。また、$F$ が次のいずれかを満たすときも $M$ と $Z$ は $M_1$ 空間である：
- (a) $F$ は $M_1$ 空間である（$F = \emptyset$ を含む）。
- (b) $F$ は閉部分空間の列 $(F_k)_{k \in \mathbb{N}}$ の和（$F_k = \emptyset$ を許す）であり、各部分空間 $F_k$ が性質 (P)（`[L-0370]`）、WAP（閉でない任意の $A \subseteq F_k$ に対し $p \in \operatorname{cl}_{F_k}(A) \setminus A$ と $E \subseteq A$ で $\operatorname{cl}_{F_k}(E) = E \cup \{p\}$ となるものがある）、逐次（列閉集合が全て閉）、Fréchet–Urysohn（$x \in \operatorname{cl}_{F_k}(B)$ なら $B$ の点列が $x$ に収束）、$k$-空間（全てのコンパクト $C \subseteq F_k$ で $A \cap C$ が $C$ で閉なら $A$ は $F_k$ で閉）、第一可算のいずれか（$k$ ごとに違ってよい）を満たす。

