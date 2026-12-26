## L-0432 [非形式検証済み/未着手] deps=['L-0005', 'L-0184', 'L-0188', 'L-0254', 'L-0281', 'L-0290', 'L-0317', 'L-0370', 'L-0397'] 証明: ledger/proofs/L-0432.md
仮定: ['$X$ は `Type 0` の $M_3$ 空間', '$X$ は WAP（主張の文の定義）']
位相空間は `Type 0` のものとする。位相空間 $X$ が **WAP** であるとは、$X$ の閉でない任意の部分集合 $A$ に対し、点 $p\in\operatorname{cl}A\setminus A$ と部分集合 $F\subseteq A$ で $\operatorname{cl}F=F\cup\{p\}$ となるものがあることをいう。性質 (P) は [L-0370] の定義（全ての開集合 $O$ と全ての $p\in\operatorname{cl}O\setminus O$ に対し、閉集合からなる閉包保存族 $\mathcal B$ で、$p$ の任意の開近傍 $U$ に $p\in B\subseteq U$ となる $B\in\mathcal B$ があり、全ての $B\in\mathcal B$ が $B=\operatorname{cl}(B\cap O)$ を満たすものが存在する）とする。このとき、WAP である全ての $M_3$ 空間 $X$（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）は、性質 (P) を持ち、かつ $M_1$ 空間（`Proj.IsM1`）である。

## L-0433 [非形式検証済み/未着手] deps=['L-0002', 'L-0005', 'L-0157'] 証明: ledger/proofs/L-0433.md
仮定: ['$X$ は `Type 0` の $M_3$ 空間', '$X$ は逐次、Fréchet–Urysohn、k-空間のどれか']
位相空間は `Type 0` のものとする。$X$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）とし、次の 3 条件のどれか 1 つを満たすとする。(a) $X$ は逐次空間（列閉な部分集合は全て閉）。(b) $X$ は Fréchet–Urysohn 空間（$x\in\operatorname{cl}B$ ならば $B$ の点列で $x$ に収束するものがある）。(c) $X$ は k-空間、すなわち部分集合 $A\subseteq X$ は、全てのコンパクト部分集合 $C\subseteq X$ で $A\cap C$ が $C$ で閉ならば、$X$ で閉である。このとき $X$ は逐次空間であり、かつ WAP である。ここで WAP とは、閉でない任意の $A\subseteq X$ に対し、点 $p\in\operatorname{cl}A\setminus A$ と $F\subseteq A$ で $\operatorname{cl}F=F\cup\{p\}$ となるものがあることをいう。

## L-0264 [非形式検証済み/未着手] deps=['L-0002', 'L-0053', 'L-0151', 'L-0182', 'L-0263'] 証明: ledger/proofs/L-0264.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\\emptyset$ を許す）である。', '(1) では $X$ は閉集合列 $\\{Y_k\\}$ の和で、各 $Y_k$ に対して (a)–(d) を満たす写像 $M^{(k)}$ が存在する（$Y_k$ の距離化可能性は仮定しない）。', '(2) では $X$ は、部分空間として距離化可能な閉集合の可算和である。']
$\mathbb N=\{0,1,2,\dots\}$ とする。位相空間 $X$ の添字付き部分集合族 $\{A_i\}_{i\in I}$ が CP とは、すべての $J\subseteq I$ で $\operatorname{cl}\bigcup_{i\in J}A_i=\bigcup_{i\in J}\operatorname{cl}A_i$ となることをいう。$C_{\mathrm{CP}}(X)$ は、CP である開近傍基（開集合の CP 族で、全元が $p$ を含み、$p$ の任意の開近傍がその元を含むもの）を持つ点 $p\in X$ の全体とする。$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）とする。
(1)（貼り合わせ）$\{Y_k\}_{k\in\mathbb N}$ を $X$ の閉集合の列で $X=\bigcup_kY_k$ とする。各 $k$ について、$X$ の閉集合の対 $(D,F)$ に $X$ の部分集合を対応させる写像 $M^{(k)}$ が存在して、$Z:=Y_k$、$M:=M^{(k)}$ として次の (a)–(d) を満たすと仮定する。(a) $M(D,F)\cap F=\emptyset$。(b) $(D\cap Z)\setminus F\subseteq\operatorname{int}M(D,F)$。(c) 閉集合の対の族 $\{(D_i,F_i)\}_{i\in I}$ で $\{D_i\}_{i\in I}$ が CP なら、$\{D_i\cup M(D_i,F_i)\}_{i\in I}$ は閉集合からなる CP 族である。(d) $M(D,F)\cap Z\subseteq\operatorname{cl}\operatorname{int}M(D,F)$。このとき $C_{\mathrm{CP}}(X)=X$ である。
(2)（$F_\sigma$-距離化可能な $M_3$ 空間）$X=\bigcup_{k\in\mathbb N}Y_k$ で、各 $Y_k$ が $X$ の閉集合かつ部分空間として距離化可能（$Y_k=\emptyset$ を許す）ならば、$C_{\mathrm{CP}}(X)=X$ であり、`Proj.IsM1(X)` が成り立つ。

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

## L-0265 [非形式検証済み/未着手] deps=['L-0002', 'L-0005', 'L-0179', 'L-0181', 'L-0184', 'L-0188', 'L-0189', 'L-0243', 'L-0246', 'L-0252', 'L-0263', 'L-0264'] 証明: ledger/proofs/L-0265.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\\emptyset$ を許す）である。', '(1) では $W\\in\\tau$、$W\\cap K_{\\mathrm{cl}}\\neq\\emptyset$。(2) では $A_H(X)=\\emptyset$。(3) では `¬Proj.IsM1(X)`。(4) では $K_{\\mathrm{cl}}\\neq\\emptyset$。']
位相空間が **$F_\sigma$-距離化可能**とは、その空間の閉集合の可算和 $\bigcup_{k\in\mathbb N}Y_k$ として表され、各 $Y_k$ が部分空間位相で距離化可能であることをいう（$Y_k=\emptyset$ を許す）。空間 $Z$ に対し、$A_H(Z)$、$K_H(Z)=Z\setminus A_H(Z)$、$C_{\mathrm{CP}}(Z)$ は `[L-0188]` の定義、残余核 $R_Z(Z)$ は `[L-0179]`（`[L-0189]`）の定義による。$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）とし、$K_{\mathrm{cl}}:=\operatorname{cl}_X(K_H(X))$ とおく。
(1) $W\in\tau$ が $W\cap K_{\mathrm{cl}}\neq\emptyset$ を満たすならば、部分空間 $W\cap K_{\mathrm{cl}}$ は $F_\sigma$-距離化可能でない。
(2) $A_H(X)=\emptyset$ ならば、$X$ の空でない開部分空間はどれも $F_\sigma$-距離化可能でない。
(3) $X$ が $M_1$ 空間でないならば、$R_X(X)\neq\emptyset$ であり、$R_X(X)$ の任意の点の任意の開近傍 $W$ に対し、$W\cap K_{\mathrm{cl}}$ は $F_\sigma$-距離化可能でない。
(4) $K_{\mathrm{cl}}\neq\emptyset$ ならば、$F:=K_{\mathrm{cl}}$ に対して `[L-0243]` の条件 (1)–(3) を満たす族 $\{K_{k,\alpha}:k\in\mathbb N,\ \alpha\in I_k\}$ は存在しない。したがって、`[L-0246]`(1) の仮定と `[L-0252]`(2) の仮定を満たす空間は存在しない。

## L-0397 [非形式検証済み/未着手] deps=['L-0005', 'L-0007', 'L-0009', 'L-0013', 'L-0024', 'L-0033', 'L-0035', 'L-0050', 'L-0186', 'L-0270', 'L-0297', 'L-0390', 'L-0391', 'L-0393', 'L-0396'] 証明: ledger/proofs/L-0397.md
仮定: ['X は (P) を持つ M_3 空間']
CP 族とは、任意の部分族の和の閉包が各元の閉包の和に等しい族をいう。性質 (P) は [L-0370] の定義（全ての開集合 $O$ と $p\in\operatorname{cl}O\setminus O$ に対し、閉集合の CP 族 $\mathcal B_0$ で、$p$ の任意の開近傍 $U$ に $p\in B\subseteq U$ となる元があり、全ての元が $B=\operatorname{cl}(B\cap O)$ を満たすものがある）とする。$X$ を (P) を持つ $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）とする。このとき次が成り立つ。(a) 全ての閉集合 $M\subseteq X$ は、正則閉集合からなる CP 族 $\mathcal Q$ で、全ての $Q\in\mathcal Q$ が $M\subseteq\operatorname{int}Q$ を満たし、$M$ を含む任意の開集合がある $Q\in\mathcal Q$ を含むものを持つ。(b) 全ての閉集合 $M$ は CP 外開基（開集合の CP 族で、全ての元が $M$ を含み、$M$ を含む任意の開集合がある元を含むもの）を持つ。(c) $X$ は $M_1$ 空間（`Proj.IsM1`）である。

## X-0122 行き止まり
空でない $M_3$ 空間は、内部が空で、部分空間として $M_1$ である閉集合の可算和にはならない。（これが真なら、閉 $M_1$ 部分空間の可算和である $M_3$ 空間が $M_1$ であることを、「各片と $K_H(X)$ の共通部分は $K_H(X)$ で内部が空」という情報と可算被覆だけから導けることになる。）
反例/理由: $X=\mathbb Q$（通常の位相）、$F_n=\{q_n\}$（$\mathbb Q$ の番号付け）。$X$ は空でない $M_3$ 空間で、各 $F_n$ は閉、部分空間として $M_1$（1 点空間）、内部が空であり、$X=\bigcup_nF_n$。したがって、局所有限族で使えた議論（内部が空な閉集合の有限和は内部が空。候補 L-0357）は、可算族にはそのまま広がらない。$\mathbb Q$ は $M_1$ なので、「閉 $M_1$ 部分空間の可算和である $M_3$ 空間は $M_1$」の反例ではない。この主張の真偽は未確認である。

## X-0145 行き止まり
P1-M の設定（`Type 0` の $M_3$ 空間 $(X, \tau)$ と互いに素な閉型 $\mathfrak{B}$ 部分空間列 $\{F_m\}_{m \in \mathbb{N}}$、$X = \bigcup_m F_m$、$Y_m := F_0 \cup \dots \cup F_m$）において、任意の許容される型 $\mathfrak{B}$ 埋め込み $h_m : F_m \to \prod_{j \ge 1} W_{m, j}$ と、`[L-0419]` の結論（$\tau \times \tau$-連続性と (i)(ii)）を満たす任意の距離 $e$ の組について、$\rho_{m, N_m}$ を $\mathrm{id} : F_m \to (X, e)$ と $pr_{m, j}|_{F_m}$（$1 \le j \le N_m$）の始位相、$\sigma_{\mathbf{N}} := \{H \in \tau : \forall m \in \mathbb{N},\ H \cap F_m \in \rho_{m, N_m}\}$ とおくと、非可算族 $\{\sigma_{\mathbf{N}}\}_{\mathbf{N} \in \mathbb{N}_{\ge 1}^{\mathbb{N}}}$（$0$ を許す $\mathbb{N}^{\mathbb{N}}$ も同様）が $\tau$ を生成する（$\sup_{\mathbf{N}} \sigma_{\mathbf{N}} = \tau$）という主張 (3a)。
反例/理由: $F := \mathbb{N}^{\mathbb{N}}$（離散 $\mathbb{N}$ の積位相）、$X := \{p\} \sqcup \bigsqcup_{m \ge 1} (\{m\} \times F)$（`Type 0`、$F_0 := \{p\}$、$F_m := \{m\} \times F$）、$\alpha_k(0) := k, \alpha_k(j) := 0$（$j \ge 1$）、$a_{m, k} := (m, \alpha_k)$ に、Arens 空間 $S_2$ 型の開集合条件（$U \cap F_m$ が $\tau_F$-開、かつ $p \in U$ なら $\{m : \{k : a_{m, k} \notin U\}\text{ が無限}\}$ が有限）で位相 $\tau$ を入れる。標準埋め込み $h_0 : F_0 \to \{*\}$、$h_m : F_m \to \prod_{j \ge 1} \mathbb{N}$（$pr_{m, j}(m, x) = x(j-1)$）と、$\varphi(0) = 0, \varphi(r) = 1/r$（$r \ge 1$）、$s_m(m, x) = 1/(x(0)+1)$（$u \notin F_m$ で $0$）からなる連続距離 $e(u, v) = \sum_{m \ge 1} 2^{-m}|s_m(u)-s_m(v)| + \sum_{j \ge 0} 2^{-j}|\varphi(\pi(u)(j)) - \varphi(\pi(v)(j))|$ は閉 $\sigma$-CP clopen 基と $\{Y_m\}$ に関し `[L-0419]` の (i)(ii) を満たす。このとき開集合 $O := \{p\} \cup \bigcup_{m, k \ge 1} \{(m, x) \in F_m : x(0) = k \land x(k) = 0\}$ に対し、いかなる $\mathbf{N} \in \mathbb{N}_{\ge 1}^{\mathbb{N}}$ と $V \in \sigma_{\mathbf{N}}$ でも $p \in V \subseteq O$ とならず、有向性より $\sup_{\mathbf{N}} \sigma_{\mathbf{N}} \subsetneq \tau$。

