## L-0188 [非形式検証済み/形式検証済み] deps=['L-0004'] 証明: ledger/proofs/L-0188.md
仮定: ['$(X, \\tau)$ は $T_3$ 空間（`SPEC.md` §2.1、$X = \\emptyset$ を許す）である。', '$Y \\subseteq X$ は任意の部分集合であり、(1)(2) では $p \\in \\operatorname{int}_X(Y)$、(3) では $U \\in \\tau$ である。']
任意の位相空間 $(Z, \tau_Z)$ に対し、$A_H(Z) := \{a \in Z : \text{単一 CP 開族 } \mathcal{W}(a) \subseteq \tau_Z \text{ が存在し、} \forall W \in \mathcal{W}(a),\ a \in \operatorname{cl}_Z(W) \land \forall O \in \tau_Z,\ (a \in O \implies \exists W \in \mathcal{W}(a),\ W \subseteq O)\}$、$K_H(Z) := Z \setminus A_H(Z)$、$C_{\mathrm{CP}}(Z) := \{a \in Z : a \text{ は } Z \text{ で単一 CP 開近傍基を持つ}\}$、$E_{\neg\mathrm{CP}}(Z) := Z \setminus C_{\mathrm{CP}}(Z)$ と定める。いま $(X, \tau)$ を $T_3$ 空間（`SPEC.md` §2.1：$T_1$ かつ正則；$X = \emptyset$ を許す）、$Y \subseteq X$ を部分空間位相 $\tau_Y := \{O \cap Y : O \in \tau\}$ を備える任意の部分集合とし、点 $p \in \operatorname{int}_X(Y)$ とする。このとき次が成り立つ：
(1) $p \in A_H(X) \iff p \in A_H(Y)$（同値に $p \in K_H(X) \iff p \in K_H(Y)$）。
(2) $p \in C_{\mathrm{CP}}(X) \iff p \in C_{\mathrm{CP}}(Y)$（同値に $p \in E_{\neg\mathrm{CP}}(X) \iff p \in E_{\neg\mathrm{CP}}(Y)$）。
(3) とくに任意の開集合 $U \in \tau$（部分空間位相 $\tau_U$）に対して、$A_H(U) = A_H(X) \cap U$、$K_H(U) = K_H(X) \cap U$、$C_{\mathrm{CP}}(U) = C_{\mathrm{CP}}(X) \cap U$、および $E_{\neg\mathrm{CP}}(U) = E_{\neg\mathrm{CP}}(X) \cap U$ が成り立つ。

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

## L-0324 [非形式検証済み/未着手] deps=['L-0005', 'L-0062', 'L-0308', 'L-0323'] 証明: ledger/proofs/L-0324.md
仮定: ['$X$ は可分完備距離化可能', '$M$ は可分距離化可能']
$X$ を可分完備距離化可能な空間（$X=\emptyset$ を許す）、$M$ を可分距離化可能な空間（$M=\emptyset$ を許す。完備性は不要）とする。このときコンパクト開位相の $C_k(X,M)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）であり、その任意の部分空間も $M_3$ 空間である。

## L-0328 [非形式検証済み/未着手] deps=['L-0005', 'L-0039', 'L-0151', 'L-0308', 'L-0327'] 証明: ledger/proofs/L-0328.md
仮定: ['M は可分距離化可能空間', 'F は C_k(P,M) の部分集合で、clopen 集合上の貼り合わせ (P) で閉じている']
$\mathbb P=\mathbb N^{\mathbb N}$ とし、$M$ を可分距離化可能空間（$M=\emptyset$ を許す）、$F\subseteq C_k(\mathbb P,M)$（コンパクト開位相、部分空間位相を入れる）を次の性質 (P) を持つ任意の部分集合（閉でなくてよい、空でもよい）とする。(P)：全ての $f,g\in F$ と clopen 集合 $U\subseteq\mathbb P$ に対し、$U$ 上 $g$、$\mathbb P\setminus U$ 上 $f$ である写像は $F$ に属する。このとき $F$ は $M_3$ 空間かつ $M_1$ 空間（`Proj.IsM3` かつ `Proj.IsM1`）である。とくに、任意の部分集合の族 $S_x\subseteq M$（$x\in\mathbb P$。閉性も $x$ についての正則性も仮定しない）に対し、$\{f\in C_k(\mathbb P,M):\forall x,\ f(x)\in S_x\}$ は $M_1$ 空間である。

## L-0441 [非形式検証済み/未着手] deps=['L-0005', 'L-0006', 'L-0007', 'L-0009', 'L-0013', 'L-0027', 'L-0129', 'L-0146', 'L-0263', 'L-0270', 'L-0281', 'L-0434', 'L-0438'] 証明: ledger/proofs/L-0441.md
仮定: ['(i)-(iii): X は M_3、X は可算個の局所閉部分空間 S_k の和、各 S_k は部分空間として (E) を持つ', '(iv): X は M_3、局所閉な M_1 部分空間の可算被覆を持つ', '(v): X は M_3、F は閉、F と X∖F は M_1', '(vi): Y は M_1、V は開、cl V ∖ V は M_1']
位相空間は `Type 0` とする。添字付き族 $\{A_i\}_{i\in I}$ が CP とは、全ての $J\subseteq I$ で $\operatorname{cl}\bigcup_JA_i=\bigcup_J\operatorname{cl}A_i$ となること（集合族では任意の部分族で同じ等式）。空間 $Z$ が (E) を持つとは、$Z$ の全ての閉集合 $H$ が CP 外開基（開集合の CP 族で、全ての元が $H$ を含み、$H$ を含む任意の開集合がある元を含むもの）を持つことをいう。局所閉とは閉集合と開集合の共通部分のこと。$X$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、空を許す）とする。
$X=\bigcup_{k\in\mathbb N}S_k$ で、各 $S_k$ は $X$ の局所閉集合（空を許す）、部分空間として (E) を持つとする。このとき (i) $X$ の閉集合の任意の添字付き CP 族 $\{D_i\}_{i\in I}$ と開集合 $W_i\supseteq D_i$ に対し、正則閉集合の添字付き CP 族 $\{C_i\}_{i\in I}$ で $D_i\subseteq\operatorname{int}C_i$、$C_i\subseteq W_i$ となるものがある。(ii) $X$ は (E) を持つ。(iii) $X$ は $M_1$ 空間（`Proj.IsM1`）である。
さらに次が成り立つ。(iv) $X$ が高々可算個の局所閉な $M_1$ 部分空間で覆われるならば、$X$ は $M_1$ である。(v) $F\subseteq X$ が閉集合で、部分空間 $F$ と $X\setminus F$ がともに $M_1$ ならば、$X$ は $M_1$ である。(vi) $Y$ を $M_1$ 空間、$V\subseteq Y$ を開集合、$Z:=\operatorname{cl}_YV$ とする。部分空間 $Z\setminus V$ が $M_1$ ならば、部分空間 $Z$ は $M_1$ である。

## L-0443 [非形式検証済み/未着手] deps=['L-0324'] 証明: ledger/proofs/L-0443.md
仮定: []
$\mathbb P=\mathbb N^{\mathbb N}$、$E=C_k(\mathbb P,\mathbb R)$（コンパクト開位相）とする。可算 k-ネットワークとは、部分集合の高々可算な族 $\mathcal N$ で、任意のコンパクト $\mathcal K$ と開集合 $O\supseteq\mathcal K$ に対し、有限個の元の和 $H$ で $\mathcal K\subseteq H\subseteq O$ となるものがあるもの。可算ネットワークはコンパクト集合を 1 点に限った条件を満たす高々可算な族。
(1) $E$ の全ての部分空間は可算 k-ネットワークと可算ネットワークを持つ。
(2) 命題「可算 k-ネットワークを持つ全ての $M_3$ 空間は $M_1$ である」から「$C_k(\mathbb P,\mathbb R)$ の全ての部分空間は $M_1$ である」が従う。

## L-0444 [非形式検証済み/未着手] deps=['L-0027', 'L-0285', 'L-0324', 'L-0442', 'L-0443'] 証明: ledger/proofs/L-0444.md
仮定: []
位相空間は `Type 0` とする。$\mathbb P=\mathbb N^{\mathbb N}$、$E:=C_k(\mathbb P,\mathbb R)$（コンパクト開位相）とする。$A_H$ は [L-0188] の定義。
(1) 任意の部分空間 $X\subseteq E$ に対し、$M_1$ である部分空間 $Y\subseteq E$ と、$Y$ の閉部分空間 $X'$ で $X$ と同相かつ $Y\setminus X'$ が高々可算個の $Y$ の孤立点であるものがある。$X$ が $E$ の閉集合なら $Y$ も $E$ の閉集合にとれる。
(2) 次の 4 条件は互いに同値である。(a) $E$ の全ての部分空間は $M_1$。(b) $E$ の全ての閉部分空間は $M_1$。(c) $E$ の閉部分空間で $M_1$ であるもの $Y$ の閉部分空間は全て $M_1$。(d) $E$ の空でない全ての閉部分空間 $C$ で $A_H(C)\ne\emptyset$。
（(a)-(d) の真偽は主張しない。）

## L-0447 [非形式検証済み/未着手] deps=['L-0002', 'L-0005', 'L-0006', 'L-0179', 'L-0188', 'L-0281', 'L-0370', 'L-0432', 'L-0433', 'L-0436', 'L-0438', 'L-0441'] 証明: ledger/proofs/L-0447.md
仮定: ['$(Y, \\tau_Y)$ は `Type 0` の $M_1$ 空間、$V \\in \\tau_Y$、$Z := \\operatorname{cl}_Y(V)$、$M := Z \\setminus V$、$F := R_M(M)$', '主主張：$F$ が $F$ の局所閉 (E) 部分空間の高々可算和（(a)・(b) はそれぞれ上記の代替仮定）']
$(Y, \tau_Y)$ を `Type 0` の $M_1$ 空間（`SPEC.md` §2.4 / `Proj.IsM1`、$Y = \emptyset$ を許す）、$V \in \tau_Y$、$Z := \operatorname{cl}_Y(V)$、$M := Z \setminus V$（部分空間位相）、$F := R_M(M)$（`[L-0179]` の残余核）とする。もし部分空間 $F$ が、$F$ の高々可算個の局所閉部分空間であって各々が部分空間として (E)（全閉集合が CP 外開基を持つこと、`[L-0441]`）を持つものの和で表されるならば、$M$ は $M_1$ 空間であり、したがって $Z$ は $M_1$ 空間である。また、$F$ が次のいずれかを満たすときも $M$ と $Z$ は $M_1$ 空間である：
- (a) $F$ は $M_1$ 空間である（$F = \emptyset$ を含む）。
- (b) $F$ は閉部分空間の列 $(F_k)_{k \in \mathbb{N}}$ の和（$F_k = \emptyset$ を許す）であり、各部分空間 $F_k$ が性質 (P)（`[L-0370]`）、WAP（閉でない任意の $A \subseteq F_k$ に対し $p \in \operatorname{cl}_{F_k}(A) \setminus A$ と $E \subseteq A$ で $\operatorname{cl}_{F_k}(E) = E \cup \{p\}$ となるものがある）、逐次（列閉集合が全て閉）、Fréchet–Urysohn（$x \in \operatorname{cl}_{F_k}(B)$ なら $B$ の点列が $x$ に収束）、$k$-空間（全てのコンパクト $C \subseteq F_k$ で $A \cap C$ が $C$ で閉なら $A$ は $F_k$ で閉）、第一可算のいずれか（$k$ ごとに違ってよい）を満たす。

## L-0456 [非形式検証済み/未着手] deps=['L-0005', 'L-0039', 'L-0047', 'L-0151', 'L-0184', 'L-0269', 'L-0451', 'L-0452', 'L-0454', 'L-0455'] 証明: ledger/proofs/L-0456.md
仮定: ['$K \\subseteq \\mathbb{P} = \\mathbb{N}^{\\mathbb{N}}$ は空でない閉集合', '$h : \\mathbb{P} \\to K$ は連続レトラクション（$h|_K = \\mathrm{id}_K$）']
$\mathbb{N} := \{0, 1, 2, \dots\}$、$\mathbb{P} := \mathbb{N}^{\mathbb{N}}$（離散 $\mathbb{N}$ の可算直積位相）、$Z := C_k(\mathbb{P}, \mathbb{R})$（コンパクト開位相、`[L-0047]`(2)）とする。空でない任意の閉集合 $K \subseteq \mathbb{P}$ と任意の連続レトラクション $h : \mathbb{P} \to K$（$h|_K = \mathrm{id}_K$；包含写像と合成し $h : \mathbb{P} \to \mathbb{P}$ とみなす）に対し、部分空間 $F_h := \{f \in Z : \forall x \in \mathbb{P},\ |f(x)| \ge |f(h(x))|\}$（部分空間位相）は $Z$ の閉部分空間であり、全ての点 $p \in F_h$ は $F_h$ で単一の閉包保存（CP）開近傍基（`[L-0151]`(1) の定義）を持ち、`Proj.IsM1(F_h)`（`SPEC.md` §2.4）が成り立つ。

## L-0459 [非形式検証済み/未着手] deps=['L-0005', 'L-0100', 'L-0441', 'L-0453', 'L-0458'] 証明: ledger/proofs/L-0459.md
仮定: ['$(Y_1, \\tau_1), (M, \\tau_M) \\in \\mathrm{Type\\ 0}$', '`Proj.IsM3(Y_1)` かつ $Y_1 = \\bigcup_{k \\in \\mathbb{N}} S_k$（各 $S_k$ は局所閉かつ部分空間として Fréchet–Urysohn、空可）', '$M$ は第一可算な $M_3$ 空間または距離化可能空間', '$X \\subseteq Y_1 \\times M$ は任意の部分空間（$X = \\emptyset$ を許す）', '（推移依存注記：`[L-0458]`(c) 経由で `[L-0397]`(b)(c)（非形式検証済み・LLM 検証のみ・形式未着手・文献書き起こし）に推移依存する。）']
$(Y_1, \tau_1), (M, \tau_M) \in \mathrm{Type\ 0}$ とし、`Proj.IsM3(Y_1)`、$Y_1 = \bigcup_{k \in \mathbb{N}} S_k$（各 $S_k$ は $Y_1$ の局所閉集合、すなわち閉集合と開集合の共通部分で空集合を許し、部分空間として Fréchet–Urysohn 空間）、かつ $M$ は第一可算な $M_3$ 空間または距離化可能空間とする。このとき $Y_1 \times M$ の任意の部分空間 $X \subseteq Y_1 \times M$（直積位相からの部分空間位相、$X = \emptyset$ を許す）は `Proj.IsM1(X)` である。

## L-0462 [非形式検証済み/未着手] deps=['L-0005', 'L-0039', 'L-0047', 'L-0188', 'L-0269', 'L-0281', 'L-0314', 'L-0340', 'L-0341', 'L-0460', 'L-0461'] 証明: ledger/proofs/L-0462.md
仮定: ['$K \\subseteq \\mathbb{P} = \\mathbb{N}^{\\mathbb{N}}$ は空でないコンパクト集合', '$m \\in \\mathbb{N}$、$h_1, \\dots, h_m : \\mathbb{P} \\to K$ は連続写像（$m = 0$ なら空族）']
$\mathbb{N} := \{0, 1, 2, \dots\}$、$\mathbb{P} := \mathbb{N}^{\mathbb{N}}$（離散 $\mathbb{N}$ の可算直積位相）、$Z := C_k(\mathbb{P}, \mathbb{R})$（コンパクト開位相、`[L-0047]`(2)）、$u_f(x) := |f(x) - p(x)|$ とする。$K \subseteq \mathbb{P}$ を空でない任意のコンパクト集合、$m \in \mathbb{N}$、$h_1, \dots, h_m : \mathbb{P} \to K$ を任意の連続写像とし（レトラクション性・可換性・像の交わりは仮定しない；$m = 0$ のときは空族として $F = Z$）、$F := \{f \in Z : \forall i \in \{1, \dots, m\},\ \forall x \in \mathbb{P},\ |f(x)| \ge |f(h_i(x))|\}$（$Z$ の部分空間位相）とおく。このとき次が成り立つ：(1) $F$ は $Z$ の閉部分空間であり、`Proj.IsM3(F)` である。(2) $m \ge 1$ のとき、全ての $p \in F$ は $M = \mathbb{R}$（通常距離）、$F = F$、$n_0 = 0$、$G_n := \{f \in Z : \forall k \in K,\ |f(k) - p(k)| < 2^{-n}/32\}$、$G'_n := \{f \in Z : \forall k \in K,\ |f(k) - p(k)| \le 2^{-n}/32\}$ として `[L-0340]` の条件 $(R^G_p)$ を満たす。(3) 任意の $m \in \mathbb{N}$ に対し、$F$ の全ての点は $F$ で単一の CP 開近傍基を持ち、`Proj.IsM1(F)`（したがって `[L-0188]`・`[L-0314]` の意味で $A_H(F) = C_{\mathrm{CP}}(F) = \Pi(F) = F$）である。(4) とくに、$K_1, K_2 \subseteq \mathbb{P}$ が空でないコンパクト集合で $h_1 : \mathbb{P} \to K_1$, $h_2 : \mathbb{P} \to K_2$ が任意の連続レトラクション（非可換・$K_1 \cap K_2 = \emptyset$ を許す）のとき、$F_{h_1} \cap F_{h_2}$ は `Proj.IsM1` であり $A_H(F_{h_1} \cap F_{h_2}) = \Pi(F_{h_1} \cap F_{h_2}) = F_{h_1} \cap F_{h_2}$ である。

## L-0464 [非形式検証済み/未着手] deps=['L-0005', 'L-0039', 'L-0047', 'L-0062', 'L-0267', 'L-0281'] 証明: ledger/proofs/L-0464.md
仮定: ['$L$ は $E=C_k(\\mathbb N^{\\mathbb N},\\mathbb R)$ の線形部分空間（閉性は仮定しない）', '(2) では条件 $(\\mathrm S_L)$']
**記号。** $\mathbb N=\{0,1,2,\dots\}$、$\mathbb P=\mathbb N^{\mathbb N}$、$E=C_k(\mathbb P,\mathbb R)$（コンパクト開位相）、$\mathbf 0$ は定数関数 $0$。有限列 $s\in\mathbb N^{<\mathbb N}$ の長さを $|s|$、円筒を $[s]=\{x\in\mathbb P:s\text{ は }x\text{ の始切片}\}$ と書く。$f\in E$、$A\subseteq\mathbb P$ に対し $\|f\|_A:=\sup_{x\in A}|f(x)|\in[0,\infty]$（$\|f\|_\emptyset:=0$）。CP 族とは、任意の部分族の和の閉包が各元の閉包の和に等しい族をいう。点の単一 CP 開近傍基とは、開集合の CP 族で、全ての元がその点を含み、その点の任意の開近傍がある元を含むものをいう。$L\subseteq E$ を線形部分空間（閉でなくてよい）とし、部分空間位相を入れる。

節 $s\in\mathbb N^{<\mathbb N}$ が ($L$ について) **剛**であるとは、空でないコンパクト集合 $C_s\subseteq\mathbb P$ と $M_s\in\mathbb R$ があり、全ての $h\in L$ で $\|h\|_{[s]}\le M_s\|h\|_{C_s}$ となることをいう。

条件 $(\mathrm S_L)$：剛でない全ての $s$、$\inf_{[s]}|f|>0$ かつ $\|f\|_{[s]}<\infty$ である全ての $f\in L$、全ての空でないコンパクト集合 $C\subseteq\mathbb P$、全ての $\varepsilon>0$ に対し、$g\in L$ と $p\in[s]$ で、$\mathbb P$ 上 $|g|\le|f|$、$C$ 上 $|g-f|<\varepsilon$、$g(p)=0$ となるものがある。

**主張。**
(1) $L$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）であり、「$L$ は $M_1$ 空間（`Proj.IsM1`）である」と「$\mathbf 0$ は $L$ で単一 CP 開近傍基を持つ」は同値である。
(2) $L$ が $(\mathrm S_L)$ を満たせば、$\mathbf 0$ は $L$ で単一 CP 開近傍基を持ち、$L$ は $M_1$ 空間である。

## L-0466 [非形式検証済み/未着手] deps=['L-0062', 'L-0465'] 証明: ledger/proofs/L-0466.md
仮定: ['$L\\subseteq C_k(\\mathbb N^{\\mathbb N},\\mathbb R)$ は (1)、(2)、(3) のどれかの形']
$\mathbb P=\mathbb N^{\mathbb N}$、$E=C_k(\mathbb P,\mathbb R)$（コンパクト開位相）とする。次の $L\subseteq E$（部分空間位相）はどれも線形部分空間で、[L-0465] の条件 (H) を満たし、したがって $M_1$ 空間（`Proj.IsM1`）である。
(1) 任意の集合 $I$（空でも非可算でもよい）と $x_i,y_i\in\mathbb P$、$\alpha_i\in\mathbb R$（$i\in I$。$x_i=y_i$ を許す）に対する $L=\{f\in E:\forall i\in I,\ f(x_i)=\alpha_if(y_i)\}$。
(2) $E$ の閉線形部分空間 $L$ で、積で閉じているもの（$f,g\in L\Rightarrow fg\in L$。定数関数を含むことは仮定しない）。
(3) $E$ の閉線形部分空間 $L$ で、$f\in L\Rightarrow|f|\in L$ を満たすもの。

ここで (H) とは、「全ての整数 $k\ge1$、$f,h_1,\dots,h_k\in L$、実数 $R>0$ に対し、$H:=\sum_ih_i^2$ として、$f^2+H\ne0$ の点で $g:=f\cdot\min(1,\frac{RH}{f^2+H})$、$f^2+H=0$ の点で $g:=0$ と定めた関数 $g$ は $L$ に属する」という条件である。

## L-0473 [非形式検証済み/未着手] deps=['L-0005', 'L-0441', 'L-0453', 'L-0459'] 証明: ledger/proofs/L-0473.md
仮定: ['$(Y_1, \\tau_1), (Y_2, \\tau_2) \\in \\mathrm{Type\\ 0}$ はともに `Proj.IsM3` を満たす。', '$Y_1 = \\bigcup_{k \\in \\mathbb{N}} S_k$（各 $S_k$ は局所閉かつ Fréchet–Urysohn 部分空間、空可）。', '$Y_2 = \\bigcup_{m \\in \\mathbb{N}} T_m$（各 $T_m$ は局所閉かつ第一可算または距離化可能部分空間、空可）。', '注記：`[L-0459]` は `[L-0458](c)` 経由で `[L-0397]`（非形式検証済み・LLM 検証のみ・形式未着手・文献で既知の定理の書き起こし）に推移依存する。']
$(Y_1, \tau_1), (Y_2, \tau_2) \in \mathrm{Type\ 0}$ をともに $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、空集合を許す）とする。$Y_1 = \bigcup_{k \in \mathbb{N}} S_k$ であって各 $S_k$ は $Y_1$ の局所閉集合（閉集合と開集合の共通部分、空集合を許す）かつ部分空間として Fréchet–Urysohn 空間（任意の部分集合 $B$ と $a \in \operatorname{cl}(B)$ に対し $a$ に収束する $B$ の点列が存在する）であり、$Y_2 = \bigcup_{m \in \mathbb{N}} T_m$ であって各 $T_m$ は $Y_2$ の局所閉集合（空集合を許す）かつ部分空間として第一可算空間または距離化可能空間であるとする。このとき直積空間 $Y_1 \times Y_2$（直積位相 $\tau_{\mathrm{prod}}$）の任意の部分空間 $X \subseteq Y_1 \times Y_2$（部分空間位相 $\tau_X$、$X = \emptyset$ を許す）は `Proj.IsM1(X)` を満たす。

## L-0166 [非形式検証済み/未着手] deps=['L-0002', 'L-0004', 'L-0005', 'L-0007', 'L-0013', 'L-0024', 'L-0053', 'L-0073'] 証明: ledger/proofs/L-0166.md
仮定: ['`(X, τ)` は `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）、`E ⊆ X` は `X ∖ E` の全点が `X` で CP 開近傍基を持つ閉集合である。', '(1) では `ℬ ⊆ 𝒫(X)` は閉集合の CP 族、(2) では `M ⊆ X ∖ E` は CP（resp. `σ`-CP）閉近傍基を持つ `X` の閉集合である。']
1. （閉非 CP 領域の外部における閉 CP 族の局所開 CP 近似定理）：`(X, τ)` を `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）とし、`E ⊆ X` を閉集合（非可算・非コンパクト・非閉離散を許す）であって、すべての点 `x ∈ X ∖ E` が `X` において CP 開近傍基 `𝒰(x) ⊆ τ`（すなわち開集合からなる CP 族であって `∀ U ∈ 𝒰(x), x ∈ U` かつ `∀ O ∈ τ, (x ∈ O ⇒ ∃ U ∈ 𝒰(x), U ⊆ O)` を満たす族）を持つものとする（すなわち非 CP 点集合は閉集合 `E` 内に局在している）。このとき、`X` における任意の閉集合の CP 族 `ℬ ⊆ 𝒫(X)` と部分族 `ℬ_disj := {B ∈ ℬ : B ∩ E = ∅}` に対して、開集合の CP 族 `𝒪 ⊆ τ` が存在して次を満たす：任意の `B ∈ ℬ_disj` と任意の開集合 `O ∈ τ`（`B ⊆ O`）に対して、ある `U ∈ 𝒪` が存在して `int_X(B) ⊆ U ⊆ O` が成り立つ。
2. （非疎閉を含む `E` 外閉集合の閉近傍基から開外開基への変換）：上記 (1) と同じ仮定の下で、`M ⊆ X ∖ E` を `X` の閉集合（`int_X(M) ≠ ∅` を許す）とする。もし `M` が `X` において CP 閉近傍基（resp. `σ`-CP 閉近傍基）を持つならば（すなわち閉集合からなる CP 族 `ℬ`、resp. `σ`-CP 族 `ℬ = ⋃_{k ∈ ℕ} ℬ_k` であって、`∀ B ∈ ℬ, M ⊆ int_X(B)` かつ `∀ O ∈ τ, (M ⊆ O ⇒ ∃ B ∈ ℬ, B ⊆ O)` を満たすものが存在するならば）、`M` は `X` において CP 開外開基（resp. `σ`-CP 開外開基）を持つ。

## L-0586 [非形式検証済み/未着手] deps=['L-0006', 'L-0030', 'L-0039', 'L-0047', 'L-0188', 'L-0232', 'L-0269', 'L-0281', 'L-0559'] 証明: ledger/proofs/L-0586.md
仮定: ['ℙ := ℕ^ℕ は離散 ℕ の可算直積位相、E := C_k(ℙ, ℝ) はコンパクト開位相（Type 0）。', '部分空間位相は τ_C := {O ∩ C : O ∈ τ_E}。', 'Classical.choice（(a) での y_n の選択）。']
ℕ := {0, 1, 2, …}、ℙ := ℕ^ℕ（離散 ℕ の可算直積位相）、E := C_k(ℙ, ℝ)（コンパクト開位相；[L-0030](1) および [L-0047](2) により基本開近傍系は {B(f; K, ε) : K ∈ 𝒦(ℙ), ε > 0}、ただし B(f; K, ε) := {g ∈ C(ℙ, ℝ) : ∀ x ∈ K, |g(x) − f(x)| < ε}）、K_b := ∏_{i ∈ ℕ} {0, …, b(i)}（b ∈ ℕ^ℕ）、[s] := {x ∈ ℙ : ∀ i < |s|, x(i) = s(i)}、x|_n := (x(0), …, x(n−1))（x|_0 := ⟨⟩）とする。部分集合 C ⊆ E（部分空間位相 τ_C）が条件 (EB)（escaping bump 条件）を満たすとは、ある点 x_0 ∈ ℙ と実数 δ > 0 が存在して、任意の f ∈ C、任意の b ∈ ℕ^ℕ、任意の n ∈ ℕ に対し、g ∈ C と y ∈ [x_0|_n] ∖ K_b で
(1) ∀ x ∈ K_b, g(x) = f(x),   (2) g(x_0) = f(x_0),   (3) |g(y) − f(x_0)| > δ
を満たすものが存在することをいう。このとき次が成り立つ：
- (a) C ⊆ E が (EB) を満たすならば、C は C において第一類空間（疎閉集合の可算和；[L-0232] の定義）であり、C のいかなる非空開部分集合 W ∈ τ_C も W で稠密な Baire 部分空間（[L-0232] の定義）を含まない（C = ∅ でも空に成立）。
- (b) E 自身（および C_gap(M) := {f ∈ E : f(0^ω) = 0 ∧ ∀ x ∈ ℙ, f(x) ∈ M}；ただし M ⊆ ℝ は 0 ∈ M かつ M ∩ [1, ∞) ≠ ∅ なる任意の部分集合）は x_0 = 0^ω、δ = 1/2 で (EB) を満たし、したがって第一類空間であり、いかなる非空開部分集合も稠密 Baire 部分空間を含まない。とくに E は Proj.IsM1(E)（[L-0269](2)）かつ A_H(E) = E ≠ ∅（[L-0006], [L-0281](1)）であるため、[L-0559](3d) の条件は E の非空閉 M_1 部分空間でも成立し得る。

## L-0587 [非形式検証済み/未着手] deps=['L-0005', 'L-0030', 'L-0039', 'L-0047', 'L-0188', 'L-0232', 'L-0559', 'L-0571'] 証明: ledger/proofs/L-0587.md
仮定: ['ℙ := ℕ^ℕ は離散 ℕ の可算直積位相、E := C_k(ℙ, ℝ) はコンパクト開位相（Type 0）。', '(a) では C ⊆ E は空でない部分空間、各 (M_n, d_n) は空でない Type 0 の完備距離化可能空間。', '(b) では (r_n)_{n ∈ ℕ} は各 r_n ≥ 1 の正整数列。', 'Classical.choice（(a) の完備性での極限選択および非空直積の非空性）。']
ℕ := {0, 1, 2, …}、ℙ := ℕ^ℕ（離散 ℕ の可算直積位相）、E := C_k(ℙ, ℝ)（コンパクト開位相）とする。完備距離化可能の定義は [L-0571] の通りとする。
- (a)（稠密完備距離化可能可算積による肯定除外定理）C ⊆ E（部分空間位相 τ_C）を空でない Type 0 の部分集合とする。もし非空開集合 W ∈ τ_C、空でない Type 0 の完備距離化可能空間の列 {(M_n, d_n)}_{n ∈ ℕ}、および W で稠密な部分空間 M ⊆ W が存在して、M が直積位相を備えた可算直積 ∏_{n ∈ ℕ} M_n に同相であるならば、M は空でない Baire 空間（[L-0232]）であり、かつ A_H(C) ≠ ∅（[L-0188]）である。
- (b)（非線形・非凸な閉部分空間例 C_supp の除外）正整数列 (r_n)_{n ∈ ℕ}（各 r_n ≥ 1）を固定し、σ_n : ℙ → ℙ を σ_n(x) := ⟨n⟩ ⌢ x、C_{k, j} := [0^k ⌢ (j+1)]（k, j ∈ ℕ）とおく。各 n ∈ ℕ に対し
  Y_n := {h ∈ C(ℙ, ℝ) : h(0^ω) = 0 ∧ (∀ k, j ∈ ℕ, h|_{C_{k, j}} は定数) ∧ |{(k, j) ∈ ℕ² : h|_{C_{k, j}} ≠ 0}| ≤ r_n}
  （E からの部分空間位相）および C_supp := {f ∈ E : ∀ n ∈ ℕ, f ∘ σ_n ∈ Y_n} と定める。このとき C_supp は E の空でない閉部分空間であり、非線形・非凸・非退化であり、C_supp は (a) の仮定（W := C_supp）を満たし、したがって Baire 空間かつ A_H(C_supp) ≠ ∅ である。

## L-0588 [非形式検証済み/未着手] deps=['L-0002', 'L-0005', 'L-0030', 'L-0039', 'L-0040', 'L-0047', 'L-0328', 'L-0540', 'L-0558', 'L-0559', 'L-0576', 'L-0577', 'L-0586'] 証明: ledger/proofs/L-0588.md
仮定: ['ℙ := ℕ^ℕ は離散 ℕ の可算直積位相、E := C_k(ℙ, ℝ) はコンパクト開位相（Type 0）。', 'P_fan, Z_1 := P_fan^ℕ は [L-0576] の定義。', 'Classical.choice（(c) での K_n, ε_n, b^{(n)} の選択）。']
ℕ := {0, 1, 2, …}、ℙ := ℕ^ℕ（離散 ℕ の可算直積位相）、E := C_k(ℙ, ℝ)（コンパクト開位相）とする。ℙ 上の座標ごとの半順序を x ≤ y :⇔ ∀ i ∈ ℕ, x(i) ≤ y(i) で定め、
C_cw := {f ∈ E : ∀ x, y ∈ ℙ, x ≤ y ⇒ f(x) ≤ f(y)}
（E からの部分空間位相 τ_cw）と定義する。また P_fan ⊆ E（部分空間位相 τ_fan）および Z_1 := P_fan^ℕ（積位相）は [L-0576] の定義に従う。このとき次が成り立つ：
- (a) C_cw は E の空でない閉部分空間であり、Proj.IsM3(C_cw) である。また C_cw は退化せず、非線形（−f で閉じない）・非対称・clopen 貼合せ非閉包（[L-0328] の性質 (P) を満たさない）な閉凸錐である。
- (b) C_cw は [L-0586] の条件 (EB) を満たす（x_0 = 0^ω, δ = 1/2）。したがって C_cw は第一類空間であり、いかなる非空開部分集合 W ∈ τ_cw も W で稠密な Baire 部分空間を含まない（[L-0559](3d) の条件を充足）。
- (c) C_cw はいかなる点 f ∈ C_cw においても第一可算ではない（[L-0559](3a) の条件を充足）。
- (d) 任意の非空開集合 W ∈ τ_cw は、Z_1 = P_fan^ℕ と同相な C_cw の閉部分空間を含む。したがって W は F_σ-距離化可能でなく（[L-0559](3c) の条件を充足）、またいかなる点 f ∈ C_cw も [L-0559] の (e2) 逐次・(e3) Fréchet–Urysohn・(e4) k-空間・(e5) 第一可算・(e6) 距離化可能・(e7) 可算コンパクトまたは擬コンパクトのいずれかを満たす近傍を持たない（クラス ℰ のうち (e1) WAP のみ未確認）。

## L-0596 [非形式検証済み/未着手] deps=['L-0030', 'L-0039', 'L-0047', 'L-0267', 'L-0595'] 証明: ledger/proofs/L-0596.md
仮定: ['$\\mathbb{N}, \\mathbb{P}, E, C_{\\mathrm{cw}}, K_b, \\tilde{\\phi}_\\eta$ は `[L-0595]`（および `[L-0030]`(1)・`[L-0047]`(2)）の通りである', "部分集合 $C' \\subseteq C_{\\mathrm{cw}}$ は条件 (M0), (M2), (M3) を満たす", 'ZFC の選択公理（`Classical.choice`）を使用する']
$\mathbb{N}, \mathbb{P}, E, C_{\mathrm{cw}}, K_b, \tilde{\phi}_\eta$ は `[L-0595]` の通りとし（$E = C_k(\mathbb{P}, \mathbb{R}) = C_{\mathcal{K}(\mathbb{P})}(\mathbb{P}, \mathbb{R})$；`[L-0030]`(1)・`[L-0047]`(2)）、$\mathbb{B} := \{b \in \mathbb{N}^{\mathbb{N}} : \forall i \in \mathbb{N},\ b(i) \le b(i+1)\}$、$T_b := \{s \in \mathbb{N}^{<\mathbb{N}} : \forall i < |s|,\ s(i) \le b(i)\}$、$[s] := \{x \in \mathbb{P} : \forall i < |s|,\ x(i) = s(i)\}$、$x|_n := (x(0), \dots, x(n-1))$（$x|_0 := \langle\rangle$、`[L-0039]`）、$z_s := s^\frown 0^\omega \in [s]$、$D := \{z_s : s \in \mathbb{N}^{<\mathbb{N}}\}$、$D_s := D \cap [s]$ とおく。各 $s \in \mathbb{N}^{<\mathbb{N}}$ に対し全単射な番号づけ $D_s = \{y_0^s, y_1^s, \dots\}$（$\mathbb{N} \to D_s$ の全単射）を固定し、$\theta_k := 2 - 2^{-k}$、$\eta_k := 2 - 2^{-(k+1)}$（$k \in \mathbb{N}$）とおく。

部分集合 $C' \subseteq C_{\mathrm{cw}}$（部分空間位相 $\tau_{C'}$）が次の 3 条件 (M0), (M2), (M3) を満たすとする：
- (M0) $\mathbf{0} \in C'$。
- (M2) $\forall \eta \in (0, 1/2),\ \forall f \in C',\ \tilde{\phi}_\eta \circ f \in C'$。
- (M3) $\forall f \in C',\ \forall m \in \mathbb{N},\ \forall M \in \mathbb{N}_{\ge 1},\ \exists h \in C_{\mathrm{cw}},\ f + h \in C' \land (\forall x \in \mathbb{P},\ h(x) \ge 0) \land (\forall x \in \mathbb{P},\ x(m) < M \Rightarrow h(x) = 0) \land (\forall x \in \mathbb{P},\ x(m) \ge M \Rightarrow h(x) \ge 5)$。

各 $s \in \mathbb{N}^{<\mathbb{N}}$ と $k \in \mathbb{N}$ に対し
$$L_s^k := \{f \in C' : \exists n \in \mathbb{N},\ f(y_n^s) > 3 \ \land\ \forall i < n,\ f(y_i^s) < \eta_k\},$$
$$N_s^k := \{f \in C' : \exists n \in \mathbb{N},\ f(y_n^s) > \eta_k \ \land\ \forall i \le n,\ f(y_i^s) < 3\}$$
とおき、各 $f \in C'$ に対し状態 $\kappa_f : \mathbb{N}^{<\mathbb{N}} \to \mathbb{N}$ を、$\kappa_f(\langle\rangle) := 0$、$f \in L_s^{\kappa_f(s)}$ なら $\kappa_f(s^\frown j) := \kappa_f(s) + 1$、それ以外なら $\kappa_f(s^\frown j) := \kappa_f(s)$ で帰納的に定める。各 $b \in \mathbb{B}$ に対し、$W_b^{C'}$ を次の 3 条件を満たす $f \in C'$ の全体とする：
- (W0) $f(0^\omega) > -1$。
- (W1) $\forall s \in T_b,\ f(z_s) < \theta_{\kappa_f(s)}$。
- (W2) $\forall x \in K_b,\ \exists n \in \mathbb{N},\ f(x) < \theta_{\kappa_f(x|_n)}$。

このとき次が成り立つ：
1. 任意の $b \in \mathbb{B}$ に対し、$W_b^{C'} \in \tau_{C'}$ であり、かつ $B(\mathbf{0}; K_b, 1) \cap C' \subseteq W_b^{C'} \subseteq B(\mathbf{0}; K_b, 2) \cap C'$ が成り立つ。
2. $\{W_b^{C'} : b \in \mathbb{B}\}$ は $(C', \tau_{C'})$ における単一の閉包保存（CP）族である。すなわち、任意の $\mathbb{B}' \subseteq \mathbb{B}$ に対し $\operatorname{cl}_{C'}\!\left(\bigcup_{b \in \mathbb{B}'} W_b^{C'}\right) = \bigcup_{b \in \mathbb{B}'} \operatorname{cl}_{C'}(W_b^{C'})$。

## L-0597 [非形式検証済み/未着手] deps=['L-0030', 'L-0039', 'L-0047', 'L-0188', 'L-0595', 'L-0596'] 証明: ledger/proofs/L-0597.md
仮定: ["$\\mathbb{N}, \\mathbb{P}, E, C_{\\mathrm{cw}}, K_b, \\tilde{\\phi}_\\eta, \\mathbb{B}, z_s, D, W_b^{C'}$ は `[L-0595]`・`[L-0596]`（および `[L-0030]`(1)・`[L-0047]`(2)）の通りである", "部分集合 $C' \\subseteq C_{\\mathrm{cw}}$ は条件 (M0), (M1), (M2), (M3) を満たす", 'ZFC の選択公理（`Classical.choice`）を使用する']
`[L-0595]` および `[L-0596]` の記号のもと（とくに $E := C_k(\mathbb{P}, \mathbb{R}) = C_{\mathcal{K}(\mathbb{P})}(\mathbb{P}, \mathbb{R})$；`[L-0030]`(1)・`[L-0047]`(2)）、部分集合 $C' \subseteq C_{\mathrm{cw}}$（部分空間位相 $\tau_{C'}$）が `[L-0596]` の条件 (M0), (M2), (M3) および
- (M1) $\forall c > 0,\ \forall f \in C',\ cf \in C'$
を満たすならば、$\mathbf{0}$ は $(C', \tau_{C'})$ において単一 CP 開近傍基を持ち、したがって $\mathbf{0} \in C_{\mathrm{CP}}(C') \subseteq A_H(C')$（`[L-0188]` の定義）が成り立つ。とくに $C_{\mathrm{cw}}$ は (M0), (M1), (M2), (M3) を満たし、$\mathbf{0} \in C_{\mathrm{CP}}(C_{\mathrm{cw}}) \subseteq A_H(C_{\mathrm{cw}})$（さらにすべての定数 $c \in \mathbb{R}$ に対し定数関数 $c \cdot \mathbf{1} \in C_{\mathrm{CP}}(C_{\mathrm{cw}}) \subseteq A_H(C_{\mathrm{cw}})$）が成り立つ。

## L-0599 [非形式検証済み/未着手] deps=['L-0005', 'L-0030', 'L-0039', 'L-0040', 'L-0047', 'L-0188', 'L-0328', 'L-0540', 'L-0559', 'L-0576', 'L-0583', 'L-0586', 'L-0587', 'L-0588', 'L-0595', 'L-0596', 'L-0597', 'L-0598'] 証明: ledger/proofs/L-0599.md
仮定: ['$\\mathbb{N}, \\mathbb{P}, E, C_{\\mathrm{cw}}, K_b, \\tilde{\\phi}_\\eta$ は `[L-0595]`（および `[L-0030]`(1)・`[L-0047]`(2)）の通りである', '$C_{\\mathrm{CP}}, A_H$ は `[L-0188]` の定義である', 'ZFC の選択公理（`Classical.choice`）を使用する']
`[L-0595]`, `[L-0597]`, `[L-0598]` の記号のもと（$E := C_k(\mathbb{P}, \mathbb{R}) = C_{\mathcal{K}(\mathbb{P})}(\mathbb{P}, \mathbb{R})$、`[L-0030]`(1)・`[L-0047]`(2)；$C_{\mathrm{CP}}, A_H$ は `[L-0188]` の定義）、次の 3 つの真部分集合（いずれも $E$ からの部分空間位相を付与）を考える：
- $C_{\mathrm{cw}}^0 := \{f \in C_{\mathrm{cw}} : f(0^\omega) = 0\}$、
- $C_{\mathrm{cw}}^{\mathrm{sup}} := \{f \in C_{\mathrm{cw}}^0 : \forall x, y \in \mathbb{P},\ f(x + y) \ge f(x) + f(y)\}$（座標ごとの和 $(x+y)(i) := x(i) + y(i)$）、
- $C_{\mathrm{cw}}^{\mathrm{gap}} := \{f \in C_{\mathrm{cw}}^0 : \forall x \in \mathbb{P},\ f(x) \in \{0\} \cup [1, \infty)\}$。
このとき次が成り立つ：
1. $C_{\mathrm{cw}}^0$ は $C_{\mathrm{cw}}$ の真の非空閉・非退化（非可算・非離散）・尖錐（$C_{\mathrm{cw}}^0 \cap (-C_{\mathrm{cw}}^0) = \{\mathbf{0}\}$）・非線形・非対称・`[L-0328]` の `(P)` 非充足な閉凸錐であり、`Proj.IsM3(C_{\mathrm{cw}}^0)`、`[L-0586]` の条件 `(EB)`（よって `[L-0559]`(3d) の第一類・稠密 Baire なしおよび `[L-0587]`(a) の仮定不成立）、全点非第一可算（`[L-0559]`(3a)）、およびすべての非空開集合が非 $F_\sigma$-距離化可能（`[L-0559]`(3c)）をすべて満たす。しかも `[L-0597]` の条件 (M0), (M1), (M2), (M3) を満たすため、`[L-0597]` より $\mathbf{0} \in C_{\mathrm{CP}}(C_{\mathrm{cw}}^0) \subseteq A_H(C_{\mathrm{cw}}^0)$ である。
2. $C_{\mathrm{cw}}^{\mathrm{sup}}$ は $C_{\mathrm{cw}}^0$ の真の非空閉・非退化・尖錐・非線形・非対称・`[L-0328]` の `(P)` 非充足な閉凸錐であり、`Proj.IsM3(C_{\mathrm{cw}}^{\mathrm{sup}})`、`(EB)`（よって `[L-0559]`(3d) および `[L-0587]`(a) の仮定不成立）、全点非第一可算（`[L-0559]`(3a)）を満たす。しかも (M0), (M1), (M2), (M3) を満たすため、`[L-0597]` より $\mathbf{0} \in C_{\mathrm{CP}}(C_{\mathrm{cw}}^{\mathrm{sup}}) \subseteq A_H(C_{\mathrm{cw}}^{\mathrm{sup}})$ である。
3. $C_{\mathrm{cw}}^{\mathrm{gap}}$ は $C_{\mathrm{cw}}^0$ の真の非空閉・非退化・非線形・非凸・`[L-0328]` の `(P)` 非充足な閾値制限部分空間であり、`Proj.IsM3(C_{\mathrm{cw}}^{\mathrm{gap}})`、`(EB)`（よって `[L-0559]`(3d) および `[L-0587]`(a) の仮定不成立）、全点非第一可算（`[L-0559]`(3a)）、および各非空開集合が $Z_1 = P_{\mathrm{fan}}^{\mathbb{N}}$（`[L-0576]`）の閉コピーを含み非 $F_\sigma$-距離化可能（`[L-0559]`(3c)）かつ `(e2), (e3), (e4), (e5), (e6), (e7)` 近傍なしをすべて満たす。しかも `[L-0598]` より $\mathbf{0} \in C_{\mathrm{CP}}(C_{\mathrm{cw}}^{\mathrm{gap}}) \subseteq A_H(C_{\mathrm{cw}}^{\mathrm{gap}})$ である。

## X-0163 行き止まり
$E=C_k(\mathbb N^{\mathbb N},\mathbb R)$ の線形部分空間 $L$ で、$M_1$ 空間でなく、次のどれかの形のものが存在する。(a) 任意個の 2 点制約 $f(x_i)=\alpha_if(y_i)$ で定まる。(b) 閉線形部分空間で、積で閉じている。(c) 閉線形部分空間で、$f\mapsto|f|$ で閉じている。(d) 全疎な集合 $Z$ があり、$L$ に属するかどうかが $Z$ 上の値だけで決まる。（とくに、台 $S_n\subseteq\{s^\frown0^\omega\}$ が互いに素な空でない有限集合の列の制約 $\sum_{x\in S_n}\mu_n(x)f(x)=0$ で、全ての $n$ で $|S_n|\le2$ の場合、または $\bigcup_nS_n$ が全疎の場合に反例がある。）【一般の閉線形部分空間については何も言わない。制約の列では、「全ての $n$ で $|S_n|\le2$」も「$\bigcup_nS_n$ が全疎」も満たさない列の全てが残っている。】
反例/理由: 存在しない（否定の証明：候補 L-0466、L-0467。依存：L-0464、L-0465）。どの形でも、剛でない節の上で $f$ を、絶対値を増やさず、コンパクト集合 $C$ 上でほとんど変えずに、ある点で $0$ にできる。このことから $\mathbf 0$ の単一 CP 開近傍基が作れる。

## X-0167 行き止まり
方法の限界：条件 $(\mathrm{S}_L)$（`[L-0464]`）は、互いに素な有限台線形制約を持つ部分空間 $L = \{f \in C_k(\mathbb{P}, \mathbb{R}) : \forall n,\ \sum_{x \in S_n} \mu_n(x) f(x) = 0\}$ で $\exists n,\ |S_n| \ge 3$ かつ $\operatorname{int}\operatorname{cl}(\bigcup_n S_n) \neq \emptyset$ を満たすクラスにおいて、`Proj.IsM1(L)`（および $\mathbf{0} \in C_{\mathrm{CP}}(L)$）の必要条件である、という主張は偽である。
反例/理由: `[L-0484]`（`R41-P1/D-L4`）の空間 $L$：$n \mapsto t_n$（$\mathbb{N} \to T_{\mathrm{nz}}$ 全単射）に対し $x_n := 2^\frown t_n^\frown 0^\omega, y_n := 0^\frown 0^n{}^\frown 1^\frown 0^\omega, z_n := 1^\frown n^\frown 0^\omega$、$f(x_n) = f(y_n) + f(z_n)$。全 $n$ で $|S_n| = 3$、$\operatorname{int}\operatorname{cl}(\bigcup_n S_n) \supseteq [2] \neq \emptyset$、$s = \langle 2 \rangle$ は非剛で $f = \mathbf{1}_{[0]\cup[2]}, C = \{0^\omega\}, \varepsilon = 1/2$ により $(\mathrm{S}_L)$ は破れるが、4 因子直積同相 $L \cong L_A \times L_B \times L_C \times L_D$ と `[L-0219]`(b) より `Proj.IsM1(L)` かつ $C_{\mathrm{CP}}(L) = L$。

## X-0168 行き止まり
方法の限界：R38〜R41 にわたる $C_k(\mathbb{P}, \mathbb{R})$ の閉部分空間の方向（とくに互いに素な有限台線形制約 $L \subseteq E$ のうち、$I_3$ 無限・$\bigcup_n S_n$ 非全疎・$F_3$ がどのコンパクト集合にも含まれず、$L$-剛でない節 $s$ とコンパクト集合 $C$ で $[s] \subseteq \uparrow_R C$ となり、全片が $M_1$ になる可算 clopen 分割も持たないクラス）を、`[L-0464]` の $(\mathrm{S}_L)$・`[L-0465]` の条件 (H)・`[L-0468]` の単調分離・可算 clopen 分割のみから決着させる方針は R41 でも未決着に終わったため、ユーザー方針 6 および `rounds/R40/advisor.json` 助言 1 に従いこの方向を休止する（なお非 $M_1$ 反例の有無自体は未決着）。
反例/理由: 未決着のため反例なし。既知の十分条件 `[L-0467]`(2)(a)(b)・`[L-0482]`(2)・`[L-0483]`(2)(a)(b)・`[L-0486]`(2)(i)(ii) を全て外す具体例として、`R41-P1/D-L4`（$(\mathrm{S}_L)$ 破綻かつ $M_1$）および `R41-P1/D-L5`（非有界重み・$(\mathrm{S}_L)$ 成立かつ $M_1$）がある。

## X-0232 行き止まり
方法の限界：全域 $b \in \mathbb{N}^{\mathbb{N}}$ 上の単純上限族 $\{U_b : b \in \mathbb{N}^{\mathbb{N}}\}$（$U_b := \{f \in C_{\mathrm{cw}} : f(b) < 1\}$）が $(C_{\mathrm{cw}}, \tau_{\mathrm{cw}})$ の閉包保存（CP）族であるという主張は偽である。
反例/理由: $A := \{x \in \mathbb{P} : \exists n \le x(0),\ x(n+1) \ge 1\}$（clopen 上方閉）、$g := 2 \cdot \mathbf{1}_A \in C_{\mathrm{cw}}$、$b^{(k)} := k \frown 0^k \frown 1 \frown 0^\omega$（$k \in \mathbb{N}$）。すべての $k \in \mathbb{N}$ で $g(b^{(k)}) = 2 > 1$（$g \notin \bigcup_{k \in \mathbb{N}} \operatorname{cl}_{C_{\mathrm{cw}}}(U_{b^{(k)}})$）だが、任意の $c \in \mathbb{N}^{\mathbb{N}}$ に対し $f_c := 2 \cdot \mathbf{1}_{\{x \in \mathbb{P} : \exists n \le \min(x(0), c(0)),\ x(n+1) \ge 1\}} \in C_{\mathrm{cw}}$ が $K_c$ 上で $g$ に一致し $k > c(0)$ で $f_c(b^{(k)}) = 0 < 1$ となるため $g \in \operatorname{cl}_{C_{\mathrm{cw}}}\!\left(\bigcup_{k \in \mathbb{N}} U_{b^{(k)}}\right)$。

## X-0233 行き止まり
方法の限界：非定数点 $f_0 \in C_{\mathrm{cw}}$ に対する単純平行移動シフト $g := f_0 + \tilde{\phi}_\eta \circ (f - f_0)$ を用いて `L-0596` の接近条件（$g(x) - f_0(x) > 3$ かつ $g(y) - f_0(y) < 2$）を $C_{\mathrm{cw}}$ 内で同時に満たせるという主張は偽である。
反例/理由: $x := 0^\omega \le y := 1 \frown 0^\omega$、$f_0 := \mathbf{1}_{\{z \in \mathbb{P} : z(0) \ge 1\}} \in C_{\mathrm{cw}}$（$f_0(x) = 0,\ f_0(y) = 1$）、$f := 3 \cdot \mathbf{1} \in C_{\mathrm{cw}}$（$f(x) = 3,\ f(y) = 3$）とおくと $u := f - f_0$ は $u(x) = 3,\ u(y) = 2$。任意の $g \in C_{\mathrm{cw}}$ に対して $g(x) - f_0(x) > 3$（すなわち $g(x) > 3$）と $g(y) - f_0(y) < 2$（すなわち $g(y) < 3$）は $3 < g(x) \le g(y) < 3$ となり両立しない。

## X-0234 行き止まり
方法の限界：`[L-0268]` の $W_b$ における下方向切断（$g = (1-\eta) f \cdot \mathbf{1}_{\mathbb{P} \setminus U}$）をそのまま $C_{\mathrm{cw}}$ に制限した (β) 接近論法は偽である。
反例/理由: $s \in \mathbb{N}^{<\mathbb{N}}$、$z_s := s^\frown 0^\omega$、$y \in [s]$ とおくと $z_s \le y$ が成り立つため、$f \in C_{\mathrm{cw}}$ が $f(z_s) > 1/2$ を満たすとき、$g(z_s) > 1/2$ を保ったまま $g(y) < 1/2$ に落とすことは $g \in C_{\mathrm{cw}}$ の座標単調性に反する。

