## L-0188 [非形式検証済み/形式検証済み] deps=['L-0004'] 証明: ledger/proofs/L-0188.md
仮定: ['$(X, \\tau)$ は $T_3$ 空間（`SPEC.md` §2.1、$X = \\emptyset$ を許す）である。', '$Y \\subseteq X$ は任意の部分集合であり、(1)(2) では $p \\in \\operatorname{int}_X(Y)$、(3) では $U \\in \\tau$ である。']
任意の位相空間 $(Z, \tau_Z)$ に対し、$A_H(Z) := \{a \in Z : \text{単一 CP 開族 } \mathcal{W}(a) \subseteq \tau_Z \text{ が存在し、} \forall W \in \mathcal{W}(a),\ a \in \operatorname{cl}_Z(W) \land \forall O \in \tau_Z,\ (a \in O \implies \exists W \in \mathcal{W}(a),\ W \subseteq O)\}$、$K_H(Z) := Z \setminus A_H(Z)$、$C_{\mathrm{CP}}(Z) := \{a \in Z : a \text{ は } Z \text{ で単一 CP 開近傍基を持つ}\}$、$E_{\neg\mathrm{CP}}(Z) := Z \setminus C_{\mathrm{CP}}(Z)$ と定める。いま $(X, \tau)$ を $T_3$ 空間（`SPEC.md` §2.1：$T_1$ かつ正則；$X = \emptyset$ を許す）、$Y \subseteq X$ を部分空間位相 $\tau_Y := \{O \cap Y : O \in \tau\}$ を備える任意の部分集合とし、点 $p \in \operatorname{int}_X(Y)$ とする。このとき次が成り立つ：
(1) $p \in A_H(X) \iff p \in A_H(Y)$（同値に $p \in K_H(X) \iff p \in K_H(Y)$）。
(2) $p \in C_{\mathrm{CP}}(X) \iff p \in C_{\mathrm{CP}}(Y)$（同値に $p \in E_{\neg\mathrm{CP}}(X) \iff p \in E_{\neg\mathrm{CP}}(Y)$）。
(3) とくに任意の開集合 $U \in \tau$（部分空間位相 $\tau_U$）に対して、$A_H(U) = A_H(X) \cap U$、$K_H(U) = K_H(X) \cap U$、$C_{\mathrm{CP}}(U) = C_{\mathrm{CP}}(X) \cap U$、および $E_{\neg\mathrm{CP}}(U) = E_{\neg\mathrm{CP}}(X) \cap U$ が成り立つ。

## L-0270 [非形式検証済み/形式検証済み] deps=['L-0007', 'L-0013', 'L-0037', 'L-0129', 'L-0146'] 証明: ledger/proofs/L-0270.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）、$F\\subseteq X$ は任意の閉集合である。$F$ の疎閉性、コンパクト性、開基についての条件は仮定しない。', '(2) では $\\mathcal U$ は $(F,\\tau_F)$ の開集合の CP 族である。']
位相空間の部分集合族が CP（単一の閉包保存族）とは、任意の部分族 $\mathcal S$ で $\operatorname{cl}(\bigcup\mathcal S)=\bigcup_{A\in\mathcal S}\operatorname{cl}(A)$ となることをいう。$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）、$F\subseteq X$ を閉集合（$F=\emptyset$、$F=X$、$X=\emptyset$ を許す）とし、$V:=X\setminus F$、$\tau_F$ を $F$ の部分空間位相とする。
(1)（推移的開近傍割当）写像 $W:V\to\tau$ が存在して次を満たす。(1a) 全ての $z\in V$ で $z\in W(z)\subseteq V$。(1b) 全ての $z,z'\in V$ で、$z'\in W(z)$ ならば $W(z')\subseteq W(z)$。(1c) 全ての $x\in F$ と、$x\in G$ を満たす全ての $G\in\tau$ に対し、$x\notin\operatorname{cl}_X\bigl(\bigcup_{z\in V\setminus G}W(z)\bigr)$。
(2)（閉 CP 族への拡張）$\mathcal U\subseteq\tau_F$ を $(F,\tau_F)$ における CP 族とし、$\Lambda(\mathcal U):=\{(U,N)\in\mathcal U\times\tau:\operatorname{cl}_F(U)\subseteq N\}$ とおく。このとき $X$ の閉集合の族 $\{Q(U,N):(U,N)\in\Lambda(\mathcal U)\}$ が存在して、$X$ で CP であり、全ての $(U,N)\in\Lambda(\mathcal U)$ で $Q(U,N)\cap F=\operatorname{cl}_F(U)$、$Q(U,N)\subseteq N$、$U\subseteq\operatorname{int}_X(Q(U,N))$ を満たす。
(3) とくに、$F$ は $X$ で 1-CP 閉近傍基を持つ。すなわち、閉集合の CP 族 $\mathcal C$ で、全ての $C\in\mathcal C$ で $F\subseteq\operatorname{int}_X(C)$ であり、任意の開集合 $N\supseteq F$ に対しある $C\in\mathcal C$ で $C\subseteq N$ となるものが存在する。

## L-0281 [非形式検証済み/形式検証済み] deps=['L-0006', 'L-0151', 'L-0178', 'L-0179', 'L-0184', 'L-0188', 'L-0192', 'L-0280'] 証明: ledger/proofs/L-0281.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\\emptyset$ を許す）である。']
$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）とし、$A_H(X)$、$K_H(X)=X\setminus A_H(X)$、$C_{\mathrm{CP}}(X)$ は `[L-0188]`、述語 $I_X(\cdot)$ は `[L-0178]`、残余核 $R_X(X)=X\setminus\bigcup\{W\in\tau:I_X(W)\}$ は `[L-0179]` の定義による。このとき次が成り立つ。
(1) この $X$ について、次の 3 条件は互いに同値である：`Proj.IsM1(X)`（`SPEC.md` §2.4）；$C_{\mathrm{CP}}(X)=X$；$K_H(X)=\emptyset$。
(2) $R_X(X)=\operatorname{cl}_X(K_H(X))$。
（(1) は、与えられた $M_3$ 空間について 3 条件の真偽が一致することを述べるだけで、全ての $M_3$ 空間でこれらが成り立つかどうかは主張しない。$M_1$ 空間は `[L-0006]` より $M_3$ 空間なので、(1) から、$M_1$ 空間の全ての点は単一 CP 開近傍基を持つ。）

## L-0285 [非形式検証済み/未着手] deps=['L-0002', 'L-0005', 'L-0188', 'L-0271', 'L-0277', 'L-0281'] 証明: ledger/proofs/L-0285.md
仮定: ['(1)(2) では $(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\\emptyset$ を許す）である。', '(1) では $s\\in K_H(X)$ である。', '(3) は仮定のない同値である。']
空間 $Z$ に対し、$A_H(Z)$ と $K_H(Z)=Z\setminus A_H(Z)$ は `[L-0188]` の定義による。部分集合には部分空間位相を入れる。$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）とする。
(1) 各 $s\in K_H(X)$ に対し、$X$ の閉集合 $C$ で、$s\in C\subseteq K_H(X)$ かつ $A_H(C)=\emptyset$ となるものが存在する（$A_H(C)$ は部分空間 $C$ についてとる。$C$ は `[L-0005]` より空でない $M_3$ 空間である）。
(2) この $X$ について、次の 2 条件は同値である。(a) $X$ の全ての閉部分空間が $M_1$ 空間（`Proj.IsM1`）である。(b) $X$ の空でない全ての閉部分空間 $C$ で $A_H(C)\neq\emptyset$。
(3) 次の 2 命題は同値である（位相空間は `SPEC.md` §10 の通り `Type 0` に固定する）。(a) 全ての $M_3$ 空間は $M_1$ 空間である（`SPEC.md` §1 の肯定命題）。(b) 空でない全ての $M_3$ 空間 $Y$ で $A_H(Y)\neq\emptyset$。
（(2) と (3) は同値を述べるだけで、(a)、(b) のどれが成り立つかは主張しない。$K_H(X)\neq\emptyset$ となる $M_3$ 空間や、$A_H(Y)=\emptyset$ となる空でない $M_3$ 空間 $Y$ が存在するかどうかも主張しない。）

## L-0288 [非形式検証済み/未着手] deps=['L-0002', 'L-0005', 'L-0160', 'L-0188', 'L-0236', 'L-0281', 'L-0285', 'L-0287'] 証明: ledger/proofs/L-0288.md
仮定: ['仮定のない同値である（位相空間は `Type 0`）。']
位相空間は `Type 0` のものとする。$\mathfrak S$ を、clopen 開基を持つ距離空間への連続単射を持つ $M_3$ 空間全体とし、$A_H$ は [L-0188] の定義による。次の 3 命題は互いに同値である。(a) 全ての $M_3$ 空間は $M_1$ 空間である（`SPEC.md` §1 の肯定命題）。(b) 全ての $Y\in\mathfrak S$ は $M_1$ 空間である。(c) 空でない全ての $Y\in\mathfrak S$ で $A_H(Y)\neq\emptyset$。さらに (a) が偽ならば、空でない $C\in\mathfrak S$ で、$A_H(C)=\emptyset$ かつ $C$ の空でない全ての開部分空間が第一類（それ自身の中で）であるものが存在する。（(a)〜(c) のどれが成り立つかは主張しない。）

## L-0357 [非形式検証済み/未着手] deps=['L-0188', 'L-0281', 'L-0356'] 証明: ledger/proofs/L-0357.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\\emptyset$ を許す）である。', '$\\mathcal F$ は $X$ の閉集合の局所有限族で、各元は部分空間として $M_1$、$K_H(X)\\subseteq\\bigcup\\mathcal F$ である。']
$K_H(X)=X\setminus A_H(X)$ は [L-0188] の定義による。$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）とし、$X$ の閉集合の族 $\mathcal F$（濃度は任意、空族を許す）が次の 3 条件を満たすとする。(i) 各 $F\in\mathcal F$ について、部分空間 $F$ は $M_1$ 空間（`Proj.IsM1`）である。(ii) $\mathcal F$ は $X$ で局所有限である（各点に、$\mathcal F$ の有限個の元としか交わらない開近傍がある）。(iii) $K_H(X)\subseteq\bigcup\mathcal F$。このとき $X$ は $M_1$ 空間である。とくに、$M_3$ 空間 $X$ が有限個の閉集合の和 $X=F_0\cup\dots\cup F_m$ で、各部分空間 $F_i$ が $M_1$ ならば、$X$ は $M_1$ である。（可算個の閉 $M_1$ 部分空間の和の場合は主張しない。）

## L-0358 [非形式検証済み/未着手] deps=['L-0188', 'L-0281', 'L-0356'] 証明: ledger/proofs/L-0358.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\\emptyset$ を許す）である。', '各 $F_n$ は $X$ の閉集合で、部分空間として $M_1$ である（$F_n=\\emptyset$ を許す）。', '(1) では $K_H(X)\\subseteq\\bigcup_nF_n$、(2)(3) では $\\operatorname{cl}_XK_H(X)\\subseteq\\bigcup_nF_n$ である。(3) ではさらに $\\operatorname{cl}_XK_H(X)$ が Baire 空間である。']
$K_H(X)=X\setminus A_H(X)$ は [L-0188] の定義による。空間が第一類とは、それ自身の中で内部が空な閉集合の可算和であることをいい、Baire 空間とは、可算個の稠密開集合の共通部分が常に稠密であることをいう（空空間は Baire である）。$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）、$(F_n)_{n\in\mathbb N}$ を $X$ の閉集合の列で、各部分空間 $F_n$ が $M_1$ 空間（`Proj.IsM1`）であるものとする。$K:=K_H(X)$、$\bar K:=\operatorname{cl}_XK$ に部分空間位相を入れる。
(1) $K\subseteq\bigcup_nF_n$ ならば、$K$ は第一類空間である。さらに $X$ が $M_1$ でなければ $K\neq\emptyset$ である。
(2) $\bar K\subseteq\bigcup_nF_n$ ならば、$\bar K$ は第一類空間で、$\bar K$ の空でない開部分空間はどれも Baire 空間でない。
(3) $\bar K\subseteq\bigcup_nF_n$ で（たとえば $X=\bigcup_nF_n$ で）、$\bar K$ が Baire 空間ならば、$X$ は $M_1$ である。
（$X=\bigcup_nF_n$ だけから $X$ が $M_1$ であるとは主張しない。）

## L-0434 [非形式検証済み/未着手] deps=['L-0007', 'L-0013', 'L-0024', 'L-0050'] 証明: ledger/proofs/L-0434.md
仮定: ['Z は Type 0 の M_3 空間', 'Z の全ての閉集合は Z で CP 外開基を持つ（性質 (E)）', 'B は Z の閉集合の CP 族で、各 α に B_α ∈ B と開集合 H_α ⊇ B_α がある']
位相空間は `Type 0` とする。CP（閉包保存）：添字付き族 $\{A_i\}_{i\in I}$ が全ての $J\subseteq I$ で $\operatorname{cl}\bigcup_JA_i=\bigcup_J\operatorname{cl}A_i$ を満たすこと（集合族では、任意の部分族で同じ等式）。空間 $Z$ の閉集合 $H$ の CP 外開基とは、開集合の CP 族で、全ての元が $H$ を含み、$H$ を含む任意の開集合がある元を含むもの。$Z$ が (E) を持つとは、$Z$ の全ての閉集合が $Z$ で CP 外開基を持つことをいう。
主張：$Z$ を (E) を持つ $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）、$\mathcal B$ を $Z$ の閉集合の CP 族、$A$ を任意の添字集合とし、各 $\alpha\in A$ に $B_\alpha\in\mathcal B$（重複を許す）と開集合 $H_\alpha\supseteq B_\alpha$ が与えられたとする。このとき、正則閉集合の添字付き CP 族 $\{W_\alpha\}_{\alpha\in A}$ で、全ての $\alpha$ で $B_\alpha\subseteq\operatorname{int}W_\alpha$ かつ $W_\alpha\subseteq H_\alpha$ となるものがある。

## L-0435 [非形式検証済み/未着手] deps=['L-0005', 'L-0007', 'L-0009', 'L-0013', 'L-0129', 'L-0146', 'L-0263', 'L-0270', 'L-0281', 'L-0434'] 証明: ledger/proofs/L-0435.md
仮定: ['X は Type 0 の M_3 空間', 'X は閉集合 Y_k (k ∈ ℕ) の和', '各部分空間 Y_k の全ての閉集合は Y_k で CP 外開基を持つ']
位相空間は `Type 0` とする。CP（閉包保存）：添字付き族 $\{A_i\}_{i\in I}$ が全ての $J\subseteq I$ で $\operatorname{cl}\bigcup_JA_i=\bigcup_J\operatorname{cl}A_i$ を満たすこと（集合族では任意の部分族で同じ）。空間 $Z$ が (E) を持つとは、$Z$ の全ての閉集合 $H$ が CP 外開基（開集合の CP 族で、全ての元が $H$ を含み、$H$ を含む任意の開集合がある元を含むもの）を持つことをいう。
主張：$X$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）、$(Y_k)_{k\in\mathbb N}$ を閉集合の列で $X=\bigcup_kY_k$、各部分空間 $Y_k$ は (E) を持つとする。このとき (i) $X$ の閉集合の任意の添字付き CP 族 $\{D_i\}_{i\in I}$ と開集合 $W_i\supseteq D_i$ に対し、正則閉集合の CP 族 $\{C_i\}_{i\in I}$ で $D_i\subseteq\operatorname{int}C_i$、$C_i\subseteq W_i$ となるものがある。(ii) $X$ は (E) を持つ。(iii) $X$ は $M_1$ 空間（`Proj.IsM1`）である。

## L-0438 [非形式検証済み/未着手] deps=['L-0006', 'L-0155', 'L-0270', 'L-0280'] 証明: ledger/proofs/L-0438.md
仮定: ['X は M_1 空間（T_1 かつ正則で σ-CP 開基を持つ）', 'M は X の閉集合']
位相空間の部分集合族 $\mathcal A$ が CP（閉包保存）とは、任意の部分族 $\mathcal S\subseteq\mathcal A$ で $\operatorname{cl}\bigcup\mathcal S=\bigcup_{S\in\mathcal S}\operatorname{cl}S$ となることをいう。部分集合 $M\subseteq X$ の CP 外開基とは、開集合からなる CP 族 $\mathcal O$ で、全ての $O\in\mathcal O$ が $M\subseteq O$ を満たし、$M\subseteq W$ となる任意の開集合 $W$ に対し $O\subseteq W$ となる $O\in\mathcal O$ があるものをいう。主張：$X$ を $M_1$ 空間（`SPEC.md` §2.4 / `Proj.IsM1`：$T_1$ かつ正則で、$\sigma$-CP 開基を持つ空間。$X=\emptyset$ を許す）とし、$M\subseteq X$ を任意の閉集合（$M=\emptyset$、$M=X$ を許す）とする。このとき $M$ は $X$ において CP 外開基を持つ。

## L-0439 [非形式検証済み/未着手] deps=['L-0435', 'L-0438'] 証明: ledger/proofs/L-0439.md
仮定: ['X は Type 0 の M_3 空間', 'F_k (k ∈ ℕ) は X の閉集合で X = ⋃ F_k', '各部分空間 F_k は M_1 空間']
位相空間は `Type 0` のものとする。$X$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）とし、$(F_k)_{k\in\mathbb N}$ を $X$ の閉集合の列（$F_k=\emptyset$ を許す。局所有限性などの条件はない）で、$X=\bigcup_{k\in\mathbb N}F_k$ かつ各部分空間 $F_k$ が $M_1$ 空間（`SPEC.md` §2.4 / `Proj.IsM1`：$T_1$ かつ正則で、$\sigma$-閉包保存開基を持つ空間）であるものとする。このとき $X$ は $M_1$ 空間である。

## L-0441 [非形式検証済み/未着手] deps=['L-0005', 'L-0006', 'L-0007', 'L-0009', 'L-0013', 'L-0027', 'L-0129', 'L-0146', 'L-0263', 'L-0270', 'L-0281', 'L-0434', 'L-0438'] 証明: ledger/proofs/L-0441.md
仮定: ['(i)-(iii): X は M_3、X は可算個の局所閉部分空間 S_k の和、各 S_k は部分空間として (E) を持つ', '(iv): X は M_3、局所閉な M_1 部分空間の可算被覆を持つ', '(v): X は M_3、F は閉、F と X∖F は M_1', '(vi): Y は M_1、V は開、cl V ∖ V は M_1']
位相空間は `Type 0` とする。添字付き族 $\{A_i\}_{i\in I}$ が CP とは、全ての $J\subseteq I$ で $\operatorname{cl}\bigcup_JA_i=\bigcup_J\operatorname{cl}A_i$ となること（集合族では任意の部分族で同じ等式）。空間 $Z$ が (E) を持つとは、$Z$ の全ての閉集合 $H$ が CP 外開基（開集合の CP 族で、全ての元が $H$ を含み、$H$ を含む任意の開集合がある元を含むもの）を持つことをいう。局所閉とは閉集合と開集合の共通部分のこと。$X$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、空を許す）とする。
$X=\bigcup_{k\in\mathbb N}S_k$ で、各 $S_k$ は $X$ の局所閉集合（空を許す）、部分空間として (E) を持つとする。このとき (i) $X$ の閉集合の任意の添字付き CP 族 $\{D_i\}_{i\in I}$ と開集合 $W_i\supseteq D_i$ に対し、正則閉集合の添字付き CP 族 $\{C_i\}_{i\in I}$ で $D_i\subseteq\operatorname{int}C_i$、$C_i\subseteq W_i$ となるものがある。(ii) $X$ は (E) を持つ。(iii) $X$ は $M_1$ 空間（`Proj.IsM1`）である。
さらに次が成り立つ。(iv) $X$ が高々可算個の局所閉な $M_1$ 部分空間で覆われるならば、$X$ は $M_1$ である。(v) $F\subseteq X$ が閉集合で、部分空間 $F$ と $X\setminus F$ がともに $M_1$ ならば、$X$ は $M_1$ である。(vi) $Y$ を $M_1$ 空間、$V\subseteq Y$ を開集合、$Z:=\operatorname{cl}_YV$ とする。部分空間 $Z\setminus V$ が $M_1$ ならば、部分空間 $Z$ は $M_1$ である。

## L-0480 [非形式検証済み/未着手] deps=['L-0005', 'L-0100', 'L-0188', 'L-0281', 'L-0290', 'L-0317', 'L-0370', 'L-0397', 'L-0432', 'L-0433', 'L-0436', 'L-0453', 'L-0474', 'L-0475'] 証明: ledger/proofs/L-0480.md
仮定: ['$(Y_1, \\tau_1), (Y_2, \\tau_2) \\in \\mathrm{Type\\ 0}$、`Proj.IsM3(Y_1)`、$Y_1$ Fréchet–Urysohn、$Y_2$ は $T_3$ で $N_{\\mathrm{fc}}(Y_2) \\subseteq \\bigcup_{n \\in \\mathbb{N}} D_n$（各 $D_n$ 閉離散、空可）。', '$Y \\subseteq Y_1 \\times Y_2$（部分空間位相、空可）、孤立点全体 $D^*$ が $Y$ で稠密。', '注記：(1) 本体と (2) は `[L-0397]` に依存しない。(1) 括弧書き・(3)・(4) のみ `[L-0397]`（非形式検証済み・LLM 検証のみ・形式未着手・文献で既知の定理の書き起こし）に依存する。']
$(Y_1, \tau_1), (Y_2, \tau_2) \in \mathrm{Type\ 0}$ とし、`Proj.IsM3(Y_1)`、$(Y_1, \tau_1)$ は Fréchet–Urysohn 空間、$(Y_2, \tau_2)$ は $T_3$ 空間であって $N_{\mathrm{fc}}(Y_2) := \{y \in Y_2 : Y_2 \text{ は } y \text{ で第一可算でない}\}$ が閉離散集合の列 $(D_n)_{n \in \mathbb{N}}$（$D_n \subseteq Y_2$、空集合を許す）の和 $\bigcup_{n \in \mathbb{N}} D_n$ に含まれるとする（`[L-0475]` により任意の Lašnev 空間 $Y_2$ はこの仮定を満たす）。$Y \subseteq Y_1 \times Y_2$ を部分空間位相 $\tau_Y$ を備える任意の部分空間（$Y = \emptyset$ を許す）とし、$D^* := \{d \in Y : \{d\} \in \tau_Y\}$ が $\operatorname{cl}_Y(D^*) = Y$ を満たすとする。各 $n \in \mathbb{N}$ に対し $F_n := Y \cap (Y_1 \times D_n)$（部分空間位相）とおくとき次が成り立つ。
(1) 各 $F_n$ は $Y$ の閉集合であり、部分空間として Fréchet–Urysohn 空間かつ `Proj.IsM3(F_n)` を満たし、さらに $K_H(Y) \subseteq \bigcup_{n \in \mathbb{N}} F_n$（$K_H$ は `[L-0188]` の定義）である。（注：さらに `[L-0397]` を仮定すれば、`[L-0433]`・`[L-0432]`・`[L-0436]`(2) により各 $F_n$ は `Proj.IsM1(F_n)` を満たし、かつ $F_n$ の全ての閉集合は $F_n$ で CP 外開基を持つ。）
(2) 任意の $p \in K_H(Y)$ と任意の $n \in \mathbb{N}$ に対し、$p \notin \operatorname{cl}_Y(D^* \cap F_n)$ である。
(3) （`[L-0397]`(c) 依存）さらに `Proj.IsM3(Y_2)` とし、$Y_1 \times Y_2$ のある部分空間 $X$ が `¬Proj.IsM1(X)` を満たすならば、ある部分空間 $Y \subseteq X$（部分空間位相は $Y_1 \times Y_2$ からのものと一致）が存在して、`Proj.IsM3(Y)`、孤立点全体 $D^*$ が $Y$ で稠密、$K_H(Y) \neq \emptyset$、かつ (1)(2) を満たす。
(4) （`[L-0397]` 依存）次の主張 (★) を仮定すれば、上の $(Y_1, Y_2)$ でさらに `Proj.IsM3(Y_2)` であるものに対し、$Y_1 \times Y_2$ の任意の部分空間 $X$ は `Proj.IsM1(X)` を満たす：
(★) 任意の `Type 0` の $M_3$ 空間 $Z$ に対し、閉集合の列 $(F_n)_{n \in \mathbb{N}}$（空集合可）で各部分空間 $F_n$ が `Proj.IsM1(F_n)`（かつ全閉集合が $F_n$ で CP 外開基を持つ）であり $K_H(Z) \subseteq \bigcup_{n \in \mathbb{N}} F_n$ を満たすものが存在するならば、`Proj.IsM1(Z)` である。

## L-0109 [非形式検証済み/未着手] deps=['L-0107', 'L-0108'] 証明: ledger/proofs/L-0109.md
仮定: ['各位相空間は `Type 0`（または任意の固定された宇宙）に属し、$M_1, M_2$ は `SPEC.md` §2.4, §2.5 に従う。']
ZFC において、次の 3 命題は互いに同値である：
- (i) すべての $M_2$ 空間は $M_1$ 空間（`Proj.IsM1`）である；
- (ii) すべての $M_1$ 空間 $(Z, \tau_Z)$ とすべての閉部分空間 $F \subseteq Z$ に対し、$(F, \tau_F)$ は $M_1$ 空間である；
- (iii) すべての $M_1$ 空間 $(Z, \tau_Z)$ と、$Z \setminus F$ のすべての点が $Z$ の孤立点となるすべての疎閉部分空間 $F \subseteq Z$ に対し、$(F, \tau_F)$ は $M_1$ 空間である。

## X-0122 行き止まり
空でない $M_3$ 空間は、内部が空で、部分空間として $M_1$ である閉集合の可算和にはならない。（これが真なら、閉 $M_1$ 部分空間の可算和である $M_3$ 空間が $M_1$ であることを、「各片と $K_H(X)$ の共通部分は $K_H(X)$ で内部が空」という情報と可算被覆だけから導けることになる。）
反例/理由: $X=\mathbb Q$（通常の位相）、$F_n=\{q_n\}$（$\mathbb Q$ の番号付け）。$X$ は空でない $M_3$ 空間で、各 $F_n$ は閉、部分空間として $M_1$（1 点空間）、内部が空であり、$X=\bigcup_nF_n$。したがって、局所有限族で使えた議論（内部が空な閉集合の有限和は内部が空。候補 L-0357）は、可算族にはそのまま広がらない。$\mathbb Q$ は $M_1$ なので、「閉 $M_1$ 部分空間の可算和である $M_3$ 空間は $M_1$」の反例ではない。この主張の真偽は未確認である。

## X-0173 行き止まり
方法の限界：主張 (★)「任意の `Type 0` の $M_3$ 空間 $Z$ に対し、閉集合列 $(F_n)_{n \in \mathbb{N}}$（各 $F_n$ は `Proj.IsM1(F_n)`）で $K_H(Z) \subseteq \bigcup_{n \in \mathbb{N}} F_n$ ならば `Proj.IsM1(Z)`」を、`[L-0435]` の手順 8〜17 の再帰をそのまま $Z_k := F_{\varepsilon(k)}$ で走らせて証明する方法は、$A := Z \setminus \bigcup_{n \in \mathbb{N}} F_n \subseteq A_H(Z)$ 上に $Z_k$ の覆いがなく手順 14・17 で $i$ に依存しない開近傍 $\mu(x, N_k(x))$ が得られない（かつ $E_{k+1}$ に追加すると手順 12 が破綻する）ため止まる（なお有限和の場合は `[L-0439]` と `[L-0271]`(3) で従う）。
反例/理由: 反例はなく証明法の限界。

## X-0244 行き止まり
（方法の限界）空間 Y ∈ 𝔖、減少 clopen 列 B_0 = Y ⊇ B_1 ⊇ ⋯（⋂_n B_n = {p}、殻 A_n := B_n ∖ B_{n+1}）、および p の単一 CP 閉近傍基 ℬ_p において、p ∈ cl_Y(Y ∖ cl_Y(∂(ℬ_p))) が成り立つならば、すべての n で H_n ⊆ A_n かつ cl_Y(H_n) ∩ ∂(ℬ_p) = ∅ かつ p ∈ cl_Y(⋃_n H_n) を満たす開集合列 (H_n)_{n ∈ ℕ} が存在する。
反例/理由: Arens 空間 S_2 = {∞} ∪ {x_i} ∪ {p_{i, j}} ∈ 𝔖（[L-0018]）、clopen 列 B_n := {∞} ∪ {x_i : i ≥ n} ∪ {p_{i, j} : i ≥ n, j ∈ ℕ}（殻 A_n = {x_n} ∪ {p_{n, j} : j ∈ ℕ}）、および単一 CP 閉近傍基 ℬ_∞ := {B(N, M, g) : N ≤ M, g ∈ ℕ^ℕ}（B(N, M, g) := {∞} ∪ {x_i : i ≥ N} ∪ {p_{i, j} : i ≥ M, j ≥ g(i)}）。∂(ℬ_∞) = {x_i}、W' := S_2 ∖ cl_{S_2}(∂(ℬ_∞)) = {p_{i, j}} で ∞ ∈ cl_{S_2}(W') だが、条件を満たす任意の開列 (H_n) は各 n で x_n のある開近傍 {x_n} ∪ {p_{n, j} : j ≥ m_n} と交わらず、U := {∞} ∪ {x_n} ∪ {p_{n, j} : j ≥ m_n} が H_n 全部と素となり ∞ ∉ cl_{S_2}(⋃_n H_n)。

## X-0249 行き止まり
方法の限界：𝔖 に属する Arens 空間 S_2（[L-0018]）の標準単一 CP 閉近傍基 ℬ_∞ および閉 σ-CP 準基 𝒬 に対し、∞ に収束する点列 (y_j) で cl_{S_2}(∂(ℬ_∞))（または各 E_n^{(∞)}）を無限回脱出するものが存在するという主張（すなわち固定境界版 [L-0620](a),(b) を S_2 上の (ℬ_∞, 𝒬) に適用できるという方向）。
反例/理由: 任意の収束列 y_j → ∞ は {∞} ∪ {x_i : i ∈ ℕ} = cl_{S_2}(∂(ℬ_∞)) ⊆ E_n^{(∞)} を無限回脱出できない（p_{i_r, l_r} の無限部分列がとれると {i_r} 有界／非有界のいずれでも ∞ の開近傍で回避され収束に矛盾）。

