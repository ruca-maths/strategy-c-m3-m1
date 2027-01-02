# M_1 判定に関わる一般の補題（R56 part10）
（主張は全文。索引は m1_criteria_R56_index.md）

## L-0426 [非形式検証済み/未着手]
位相空間は `Type 0` のものとする。「空間 $Z$ が型 $\mathfrak B$」とは、高々可算個の空間 $W_j$ があり、各 $W_j$ が部分空間として距離化可能な閉集合の可算和（空集合を許す。$W_j$ に分離公理は課さない）で、$Z$ が $\prod_jW_j$ に位相埋め込みできることをいう。$X$ を $M_3$ 空間（`SPEC.md` §2.6、空を許す）とする。(1) $k\ge0$、$Z_1,\dots,Z_k$ は $X$ の閉集合で部分空間として型 $\mathfrak B$、$M_n$（$n\in\mathbb N$）は $X$ の閉集合で部分空間として距離化可能（空を許す）とし、$X=\bigcup_{i\le k}Z_i\cup\bigcup_nM_n$ とする。$Z_i$ の交わり方に条件はない。このとき $X$ は型 $\mathfrak B$ であり、$M_1$ 空間である。(2) $X=\bigcup_{n\in\mathbb N}F_n$ で、各 $F_n$ は閉かつ型 $\mathfrak B$、有限個を除く $F_n$ は距離化可能な閉部分空間の可算和であるとする。このとき $X$ は型 $\mathfrak B$ であり、$M_1$ 空間である。

## L-0427 [非形式検証済み/形式検証済み]
位相空間 $(X, \tau)$ が (W) 型の開いた magnetic 基 $\{\mathcal{B}_x\}_{x \in X}$ を持つとは、各 $x \in X$ に対し $\mathcal{B}_x \subseteq \tau$ が存在して、(B1) $\forall x \in X,\ \forall B \in \mathcal{B}_x,\ x \in B \land B \in \tau$、(B2) $\forall x \in X,\ \forall V \in \tau,\ (x \in V \implies \exists B \in \mathcal{B}_x,\ x \in B \subseteq V)$、および (W) $\forall x, y \in X,\ \forall B_x \in \mathcal{B}_x,\ \forall B_y \in \mathcal{B}_y,\ (B_x \cap B_y \neq \emptyset \implies x \in \operatorname{cl}_X(B_y) \lor y \in \operatorname{cl}_X(B_x))$ を満たすことをいい、(S) 型は (W) の帰結を $x \in B_y \lor y \in B_x$ に強めた条件とする。$C_{\mathrm{CP}}(X)$ は `[L-0188]` の定義（単一 CP 開近傍基を持つ点の全体）とする。このとき次が成り立つ。(1) $(X, \tau)$ が `Type 0` の $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`；$X = \emptyset$ を許す）であり (W) 型の開いた magnetic 基 $\{\mathcal{B}_x\}_{x \in X}$ を持つならば、各 $\mathcal{B}_x$ 自体が $x$ の単一 CP 開近傍基であり（したがって $C_{\mathrm{CP}}(X) = X$）、かつ $(X, \tau)$ は $M_1$ 空間（`SPEC.md` §2.4 / `Proj.IsM1`）である。(2) $(X, \tau)$ が `Type 0` の $M_3$ 空間であり (S) 型の開いた magnetic 基 $\{\mathcal{B}_x\}_{x \in X}$ を持つならば、$C_{\mathrm{CP}}(X) = X$ かつ `Proj.IsM1(X)` であり、さらに任意の部分空間 $(Y, \tau_Y)$ について `Proj.IsM1(Y)` が成り立つ。

## L-0429 [非形式検証済み/未着手]
`[L-0015]` の蝶ネクタイ空間 $(B, \tau_B)$（$B = \mathbb{R}^2$、$v \neq 0$ は孤立、$(x, 0)$ の基本近傍は $T(x, r) = \{(x, 0)\} \cup \{(u, v) \in \mathbb{R}^2 : |u - x| < r,\ |v| < r|u - x|\}$）および通常の Euclid 位相を入れた $\mathbb{R}$ について次が成り立つ（(S) 型・(W) 型の開いた magnetic 基の定義は `[L-0428]` と同じ）。(a) $(B, \tau_B)$ は無限非離散の $T_1$・第一可算・$M_3$・$M_1$ 空間であり、孤立点全体 $D := \{(u, v) \in B : v \neq 0\}$ は $B$ で稠密である。(b) $(B, \tau_B)$ と通常の $\mathbb{R}$ はいずれも `[L-0403]` の結論を満たすが、(S) 型の開いた magnetic 基を一切持たない。(c) $(B, \tau_B)$ および通常の $\mathbb{R}$ はそれぞれ (W) 型の開いた magnetic 基を持つ。

## L-0432 [非形式検証済み/未着手]
位相空間は `Type 0` のものとする。位相空間 $X$ が **WAP** であるとは、$X$ の閉でない任意の部分集合 $A$ に対し、点 $p\in\operatorname{cl}A\setminus A$ と部分集合 $F\subseteq A$ で $\operatorname{cl}F=F\cup\{p\}$ となるものがあることをいう。性質 (P) は [L-0370] の定義（全ての開集合 $O$ と全ての $p\in\operatorname{cl}O\setminus O$ に対し、閉集合からなる閉包保存族 $\mathcal B$ で、$p$ の任意の開近傍 $U$ に $p\in B\subseteq U$ となる $B\in\mathcal B$ があり、全ての $B\in\mathcal B$ が $B=\operatorname{cl}(B\cap O)$ を満たすものが存在する）とする。このとき、WAP である全ての $M_3$ 空間 $X$（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）は、性質 (P) を持ち、かつ $M_1$ 空間（`Proj.IsM1`）である。

## L-0434 [非形式検証済み/形式検証済み]
位相空間は `Type 0` とする。CP（閉包保存）：添字付き族 $\{A_i\}_{i\in I}$ が全ての $J\subseteq I$ で $\operatorname{cl}\bigcup_JA_i=\bigcup_J\operatorname{cl}A_i$ を満たすこと（集合族では、任意の部分族で同じ等式）。空間 $Z$ の閉集合 $H$ の CP 外開基とは、開集合の CP 族で、全ての元が $H$ を含み、$H$ を含む任意の開集合がある元を含むもの。$Z$ が (E) を持つとは、$Z$ の全ての閉集合が $Z$ で CP 外開基を持つことをいう。
主張：$Z$ を (E) を持つ $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）、$\mathcal B$ を $Z$ の閉集合の CP 族、$A$ を任意の添字集合とし、各 $\alpha\in A$ に $B_\alpha\in\mathcal B$（重複を許す）と開集合 $H_\alpha\supseteq B_\alpha$ が与えられたとする。このとき、正則閉集合の添字付き CP 族 $\{W_\alpha\}_{\alpha\in A}$ で、全ての $\alpha$ で $B_\alpha\subseteq\operatorname{int}W_\alpha$ かつ $W_\alpha\subseteq H_\alpha$ となるものがある。

## L-0435 [非形式検証済み/未着手]
位相空間は `Type 0` とする。CP（閉包保存）：添字付き族 $\{A_i\}_{i\in I}$ が全ての $J\subseteq I$ で $\operatorname{cl}\bigcup_JA_i=\bigcup_J\operatorname{cl}A_i$ を満たすこと（集合族では任意の部分族で同じ）。空間 $Z$ が (E) を持つとは、$Z$ の全ての閉集合 $H$ が CP 外開基（開集合の CP 族で、全ての元が $H$ を含み、$H$ を含む任意の開集合がある元を含むもの）を持つことをいう。
主張：$X$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）、$(Y_k)_{k\in\mathbb N}$ を閉集合の列で $X=\bigcup_kY_k$、各部分空間 $Y_k$ は (E) を持つとする。このとき (i) $X$ の閉集合の任意の添字付き CP 族 $\{D_i\}_{i\in I}$ と開集合 $W_i\supseteq D_i$ に対し、正則閉集合の CP 族 $\{C_i\}_{i\in I}$ で $D_i\subseteq\operatorname{int}C_i$、$C_i\subseteq W_i$ となるものがある。(ii) $X$ は (E) を持つ。(iii) $X$ は $M_1$ 空間（`Proj.IsM1`）である。

## L-0437 [非形式検証済み/未着手]
位相空間は `Type 0` とする。Lašnev 空間とは、距離化可能空間 $M$ から連続な閉写像 $f$ が全射である空間 $Y$ をいう。$F_\sigma$-距離化可能とは、部分空間として距離化可能な閉集合（空を許す）の可算和であること（分離公理は仮定しない）。このとき次が成り立つ。(1) $Y$ が Lašnev 空間なら、$D':=\{y\in Y:f^{-1}(y)\text{ はコンパクトでない}\}$ は可算個の閉離散集合の和である。(2) 全ての Lašnev 空間（任意の濃度、空を含む）は、可算個の $F_\sigma$-距離化可能空間の積に位相埋め込みできる。(3) $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）が Lašnev 空間の高々可算個の積に位相埋め込みできるなら、$M_1$ 空間（`Proj.IsM1`）である。

## L-0438 [非形式検証済み/未着手]
位相空間の部分集合族 $\mathcal A$ が CP（閉包保存）とは、任意の部分族 $\mathcal S\subseteq\mathcal A$ で $\operatorname{cl}\bigcup\mathcal S=\bigcup_{S\in\mathcal S}\operatorname{cl}S$ となることをいう。部分集合 $M\subseteq X$ の CP 外開基とは、開集合からなる CP 族 $\mathcal O$ で、全ての $O\in\mathcal O$ が $M\subseteq O$ を満たし、$M\subseteq W$ となる任意の開集合 $W$ に対し $O\subseteq W$ となる $O\in\mathcal O$ があるものをいう。主張：$X$ を $M_1$ 空間（`SPEC.md` §2.4 / `Proj.IsM1`：$T_1$ かつ正則で、$\sigma$-CP 開基を持つ空間。$X=\emptyset$ を許す）とし、$M\subseteq X$ を任意の閉集合（$M=\emptyset$、$M=X$ を許す）とする。このとき $M$ は $X$ において CP 外開基を持つ。

## L-0439 [非形式検証済み/未着手]
位相空間は `Type 0` のものとする。$X$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）とし、$(F_k)_{k\in\mathbb N}$ を $X$ の閉集合の列（$F_k=\emptyset$ を許す。局所有限性などの条件はない）で、$X=\bigcup_{k\in\mathbb N}F_k$ かつ各部分空間 $F_k$ が $M_1$ 空間（`SPEC.md` §2.4 / `Proj.IsM1`：$T_1$ かつ正則で、$\sigma$-閉包保存開基を持つ空間）であるものとする。このとき $X$ は $M_1$ 空間である。

## L-0441 [非形式検証済み/未着手]
位相空間は `Type 0` とする。添字付き族 $\{A_i\}_{i\in I}$ が CP とは、全ての $J\subseteq I$ で $\operatorname{cl}\bigcup_JA_i=\bigcup_J\operatorname{cl}A_i$ となること（集合族では任意の部分族で同じ等式）。空間 $Z$ が (E) を持つとは、$Z$ の全ての閉集合 $H$ が CP 外開基（開集合の CP 族で、全ての元が $H$ を含み、$H$ を含む任意の開集合がある元を含むもの）を持つことをいう。局所閉とは閉集合と開集合の共通部分のこと。$X$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、空を許す）とする。
$X=\bigcup_{k\in\mathbb N}S_k$ で、各 $S_k$ は $X$ の局所閉集合（空を許す）、部分空間として (E) を持つとする。このとき (i) $X$ の閉集合の任意の添字付き CP 族 $\{D_i\}_{i\in I}$ と開集合 $W_i\supseteq D_i$ に対し、正則閉集合の添字付き CP 族 $\{C_i\}_{i\in I}$ で $D_i\subseteq\operatorname{int}C_i$、$C_i\subseteq W_i$ となるものがある。(ii) $X$ は (E) を持つ。(iii) $X$ は $M_1$ 空間（`Proj.IsM1`）である。
さらに次が成り立つ。(iv) $X$ が高々可算個の局所閉な $M_1$ 部分空間で覆われるならば、$X$ は $M_1$ である。(v) $F\subseteq X$ が閉集合で、部分空間 $F$ と $X\setminus F$ がともに $M_1$ ならば、$X$ は $M_1$ である。(vi) $Y$ を $M_1$ 空間、$V\subseteq Y$ を開集合、$Z:=\operatorname{cl}_YV$ とする。部分空間 $Z\setminus V$ が $M_1$ ならば、部分空間 $Z$ は $M_1$ である。

## L-0442 [非形式検証済み/未着手]
位相空間は `Type 0` とする。可算ネットワークとは、部分集合の高々可算な族 $\mathcal M$ で、任意の開集合 $O$ と $p\in O$ に対し $p\in M\subseteq O$ となる $M\in\mathcal M$ があるもの。可算 k-ネットワークとは、部分集合の高々可算な族 $\mathcal N$ で、任意のコンパクト $K$ と開集合 $O\supseteq K$ に対し、有限個の元の和 $H$ で $K\subseteq H\subseteq O$ となるものがあるもの。
(1) $X$ を可算ネットワークを持つ $M_3$ 空間とする。高々可算な $D\subseteq X$ があって次が成り立つ。$X\times(\mathbb N\cup\{\infty\})$ を台とし、$X\times\mathbb N$ の点を孤立点、$(x,\infty)$ の基本近傍を $W(U,m)=U\times(\{\infty\}\cup\{k:k\ge m\})$（$x\in U$ 開、$m\in\mathbb N$）とする空間（[L-0108] の構成）の部分空間 $Y:=X\times\{\infty\}\cup D\times\mathbb N$ は、可算ネットワークを持つ $M_1$ 空間で、$X\times\{\infty\}$ は $Y$ の閉部分空間で $X$ と同相、$D\times\mathbb N$ の各点は $Y$ の孤立点である。$X$ が可算 k-ネットワークを持てば $Y$ も持つ。
(2) 次の 2 命題は同値である。(T) 可算 k-ネットワークを持つ全ての $M_3$ 空間は $M_1$ である。(T') 可算 k-ネットワークを持つ $M_1$ 空間の閉部分空間は全て $M_1$ である。
(3) 次の 3 命題は互いに同値である。(N) 可算ネットワークを持つ全ての $M_3$ 空間は $M_1$ である。(N') 可算ネットワークを持つ $M_1$ 空間の閉部分空間は全て $M_1$ である。(S) 全ての可分な $M_3$ 空間は $M_1$ である。
(4) (T') と (N') は、閉部分空間を「補集合が高々可算個の孤立点であるもの」に限った命題に置き換えても、それぞれ (T)、(N) と同値である。
（(T)、(N)、(S) の真偽は主張しない。）

## L-0446 [非形式検証済み/未着手]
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

## L-0447 [非形式検証済み/未着手]
$(Y, \tau_Y)$ を `Type 0` の $M_1$ 空間（`SPEC.md` §2.4 / `Proj.IsM1`、$Y = \emptyset$ を許す）、$V \in \tau_Y$、$Z := \operatorname{cl}_Y(V)$、$M := Z \setminus V$（部分空間位相）、$F := R_M(M)$（`[L-0179]` の残余核）とする。もし部分空間 $F$ が、$F$ の高々可算個の局所閉部分空間であって各々が部分空間として (E)（全閉集合が CP 外開基を持つこと、`[L-0441]`）を持つものの和で表されるならば、$M$ は $M_1$ 空間であり、したがって $Z$ は $M_1$ 空間である。また、$F$ が次のいずれかを満たすときも $M$ と $Z$ は $M_1$ 空間である：
- (a) $F$ は $M_1$ 空間である（$F = \emptyset$ を含む）。
- (b) $F$ は閉部分空間の列 $(F_k)_{k \in \mathbb{N}}$ の和（$F_k = \emptyset$ を許す）であり、各部分空間 $F_k$ が性質 (P)（`[L-0370]`）、WAP（閉でない任意の $A \subseteq F_k$ に対し $p \in \operatorname{cl}_{F_k}(A) \setminus A$ と $E \subseteq A$ で $\operatorname{cl}_{F_k}(E) = E \cup \{p\}$ となるものがある）、逐次（列閉集合が全て閉）、Fréchet–Urysohn（$x \in \operatorname{cl}_{F_k}(B)$ なら $B$ の点列が $x$ に収束）、$k$-空間（全てのコンパクト $C \subseteq F_k$ で $A \cap C$ が $C$ で閉なら $A$ は $F_k$ で閉）、第一可算のいずれか（$k$ ごとに違ってよい）を満たす。

## L-0458 [非形式検証済み/未着手]
$(Y_1, \tau_1), (M, \tau_M) \in \mathrm{Type\ 0}$ とし、`Proj.IsM3(Y_1)`、$Y_1$ は Fréchet–Urysohn 空間（任意の $B \subseteq Y_1$ と $a \in \operatorname{cl}_{Y_1}(B)$ に対し $Y_1$ で $a$ に収束する $B$ の点列が存在する）、かつ $M$ は第一可算な $M_3$ 空間または距離化可能空間とする。直積空間 $Y_1 \times M$ の任意の部分空間 $X \subseteq Y_1 \times M$（直積位相からの部分空間位相、$X = \emptyset$ を許す）について、次が成り立つ：(a) `Proj.IsM3(X)` であり、$X$ は性質 (P)（`[L-0370]` の定義）を持つ。(b) $Y \subseteq Y_1 \times M$ が孤立点の全体が稠密な部分空間（部分空間位相、$Y = \emptyset$ を許す）であるならば、`Proj.IsM3(Y)`、$K_H(Y) = \emptyset$（`[L-0188]` の定義）、かつ `Proj.IsM1(Y)` である。(c) `Proj.IsM1(X)` であり、かつ $X$ の全ての閉集合は $X$ で CP 外開基（開集合の CP 族で、全ての元がその閉集合を含み、その閉集合を含む任意の開集合がある元を含むもの）を持つ。

## L-0459 [非形式検証済み/未着手]
$(Y_1, \tau_1), (M, \tau_M) \in \mathrm{Type\ 0}$ とし、`Proj.IsM3(Y_1)`、$Y_1 = \bigcup_{k \in \mathbb{N}} S_k$（各 $S_k$ は $Y_1$ の局所閉集合、すなわち閉集合と開集合の共通部分で空集合を許し、部分空間として Fréchet–Urysohn 空間）、かつ $M$ は第一可算な $M_3$ 空間または距離化可能空間とする。このとき $Y_1 \times M$ の任意の部分空間 $X \subseteq Y_1 \times M$（直積位相からの部分空間位相、$X = \emptyset$ を許す）は `Proj.IsM1(X)` である。

## L-0471 [非形式検証済み/未着手]
位相空間はすべて `Type 0`（空空間を許す）とする。$M_3$ 空間は `SPEC.md` §2.6 / `Proj.IsM3`、$M_1$ 空間は `SPEC.md` §2.4 / `Proj.IsM1` とする。
- 集合 $S$ が高々可算（可算）であるとは、単射 $f : S \to \mathbb{N}$ が存在することとする（空・有限・可算無限を含む）。
- 集合 $S$ が可算無限であるとは、全単射 $f : \mathbb{N} \to S$ が存在することとする。
- 位相空間 $(Z, \tau_Z)$ が可分であるとは、高々可算かつ稠密な部分集合 $E \subseteq Z$（$\operatorname{cl}_Z(E) = Z$）が存在することとする。
- 位相空間 $(Z, \tau_Z)$ の孤立点全体を $\mathrm{Iso}(Z) := \{z \in Z : \{z\} \in \tau_Z\}$ とおく。
- ($\Phi_{\mathrm{sep}}$) 全ての可分な $M_3$ 空間 $(X, \tau)$（`Type 0`）は $M_1$ 空間である。
- ($\Psi_{\mathrm{sep}}$) 孤立点の全体 $\mathrm{Iso}(Y)$ が高々可算かつ $Y$ で稠密な全ての $M_3$ 空間 $(Y, \tau_Y)$（`Type 0`）は $M_1$ 空間である。
- ($\Psi_{\mathrm{sep}}^\infty$) 孤立点の全体 $\mathrm{Iso}(Y)$ が可算無限かつ $Y$ で稠密な全ての $M_3$ 空間 $(Y, \tau_Y)$（`Type 0`）は $M_1$ 空間である。

CP 族とは任意の部分族の和の閉包が各元の閉包の和に等しい族をいい、空間 $X$ が性質 (P) を持つとは、`[L-0370]` の定義（全ての開集合 $O \subseteq X$ と全ての $p \in \operatorname{cl}_X O \setminus O$ に対し、閉集合からなる CP 族 $\mathcal{B}_0$ で、$p$ の任意の開近傍 $U$ に対し $p \in B \subseteq U$ となる $B \in \mathcal{B}_0$ があり、全ての $B \in \mathcal{B}_0$ が $B = \operatorname{cl}_X(B \cap O)$ を満たすものが存在する）が成り立つことをいう。このとき次が成り立つ。
1. **無条件に** $\Phi_{\mathrm{sep}} \implies \Psi_{\mathrm{sep}}$。
2. **無条件に** $\Psi_{\mathrm{sep}} \iff \Psi_{\mathrm{sep}}^\infty$。
3. **`[L-0397]` を仮定すれば**（とくにその (c)：性質 (P) を持つ `Type 0` の $M_3$ 空間は全て $M_1$ 空間である。これは `[L-0370]` の `(H15)` に一致し、非形式検証済み・LLM の検証のみ・形式未着手・文献で既知の定理の書き起こしであって主定理の証明ではない）、$\Psi_{\mathrm{sep}} \implies \Phi_{\mathrm{sep}}$。より詳しく、可分かつ非 $M_1$ な $M_3$ 空間 $(X, \tau)$（`Type 0`）が存在すれば、その部分空間 $(Y, \tau_Y)$（`Type 0`、$\tau_Y := \{U \cap Y : U \in \tau\}$）で、$M_3$ かつ非 $M_1$ であり、孤立点の全体 $\mathrm{Iso}(Y)$ が可算無限（したがって高々可算）かつ $Y$ で稠密なものが存在する。したがって `[L-0397]` の下で $\Phi_{\mathrm{sep}} \iff \Psi_{\mathrm{sep}} \iff \Psi_{\mathrm{sep}}^\infty$ が成り立つ。

## L-0473 [非形式検証済み/未着手]
$(Y_1, \tau_1), (Y_2, \tau_2) \in \mathrm{Type\ 0}$ をともに $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、空集合を許す）とする。$Y_1 = \bigcup_{k \in \mathbb{N}} S_k$ であって各 $S_k$ は $Y_1$ の局所閉集合（閉集合と開集合の共通部分、空集合を許す）かつ部分空間として Fréchet–Urysohn 空間（任意の部分集合 $B$ と $a \in \operatorname{cl}(B)$ に対し $a$ に収束する $B$ の点列が存在する）であり、$Y_2 = \bigcup_{m \in \mathbb{N}} T_m$ であって各 $T_m$ は $Y_2$ の局所閉集合（空集合を許す）かつ部分空間として第一可算空間または距離化可能空間であるとする。このとき直積空間 $Y_1 \times Y_2$（直積位相 $\tau_{\mathrm{prod}}$）の任意の部分空間 $X \subseteq Y_1 \times Y_2$（部分空間位相 $\tau_X$、$X = \emptyset$ を許す）は `Proj.IsM1(X)` を満たす。

## L-0479 [非形式検証済み/未着手]
$(Y_1, \tau_1), (Y_2, \tau_2) \in \mathrm{Type\ 0}$ をともに $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、空集合を許す）とし、$Y_1 = \bigcup_{k \in \mathbb{N}} S_k$（各 $S_k$ は $Y_1$ の局所閉集合で部分空間として Fréchet–Urysohn、空を許す）とする。$Y_2$ が次のいずれか 1 つを満たすならば、$Y_1 \times Y_2$ の任意の部分空間 $X \subseteq Y_1 \times Y_2$（空を許す）は `Proj.IsM1(X)` を満たす。
(a) ある高々可算集合 $J = J_0 \sqcup J_1$（$J_0$ は有限、空を許す）と位相空間の族 $\{W_j\}_{j \in J}$（$j \in J_0$ なら $F_\sigma$-距離化可能、$j \in J_1$ なら距離化可能、パラコンパクト性不問）が存在して、$Y_2$ が $\prod_{j \in J} W_j$ に位相埋め込み可能である（とくに $Y_2$ 自身が $F_\sigma$-距離化可能である場合を含む）。
(b) $Y_2$ は高々可算個の閉離散集合の和 $Y_2 = \bigcup_{m \in \mathbb{N}} D_m$（空を許す）である（とくに $Y_2$ が高々可算集合である場合を含む）。
(c) $Y_2$ の非孤立点（$\{y\} \notin \tau_2$ である点）が高々 1 個である。

