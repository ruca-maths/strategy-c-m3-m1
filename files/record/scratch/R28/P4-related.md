## L-0361 [非形式検証済み/未着手] deps=['L-0025', 'L-0100', 'L-0264', 'L-0281', 'L-0359', 'L-0360'] 証明: ledger/proofs/L-0361.md
仮定: ['(1) では $Y$ は距離化可能である。', '(2) では $(X,\\tau)$ は $M_3$ 空間で、部分空間として (P★) を満たす閉集合の可算和である。']
$\mathbb N=\{0,1,2,\dots\}$ とし、CP 族は単一の閉包保存族（任意の部分族の和の閉包が各元の閉包の和に等しい族）とする。位相空間 $Y$ が条件 (P★) を満たすとは、次の (i)(ii)(iii) を満たす $g$ と $\{\mathcal B_j\}_{j\in\mathbb N}$ が存在することをいう。(i) $g$ は、$Y$ の各閉集合 $E$ と $j\in\mathbb N$ に $Y$ の開集合 $g(E,j)$ を対応させ、$E\subseteq g(E,j+1)\subseteq g(E,j)$、$E_1\subseteq E_2\Rightarrow g(E_1,j)\subseteq g(E_2,j)$、および「$x\in Y\setminus E$ ならば、ある $m$ で $x\notin\operatorname{cl}_Yg(E,m)$」を満たす。(ii) 各 $\mathcal B_j$ は $Y$ の開集合からなる CP 族（空族を許す）である。(iii) 全ての $y\in Y$ と、$y$ を含む $Y$ の全ての開集合 $W$ に対し、ある $j$ と $U\in\mathcal B_j$ で $y\in U\subseteq\operatorname{cl}_YU\subseteq W\cap g(\{y\},j)$ となるものがある。
このとき次が成り立つ。
(1) 距離化可能な空間（空空間を許す）は全て (P★) を満たす。
(2) $(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）とし、$X=\bigcup_{k\in\mathbb N}Y_k$ で、各 $Y_k$ は $X$ の閉集合（$Y_k=\emptyset$ を許す）、各部分空間 $Y_k$ は (P★) を満たすとする。このとき $X$ は $M_1$ 空間（`Proj.IsM1`）である。
（(iii) から $\bigcup_j\mathcal B_j$ は $Y$ の σ-CP 開基なので、(P★) を満たす $T_3$ 空間は $M_1$ である。逆に、全ての $M_1$ 空間が (P★) を満たすかどうかは未確認で、主張しない。）

## L-0360 [非形式検証済み/未着手] deps=['L-0002', 'L-0007', 'L-0263'] 証明: ledger/proofs/L-0360.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\\emptyset$ を許す）、$Y$ は $X$ の閉集合である。', '部分空間 $Y$ は (P★) を $g$、$\\{\\mathcal B_j\\}$ によって満たす（全ての $M_1$ 空間が (P★) を満たすかどうかは未確認）。']
$\mathbb N=\{0,1,2,\dots\}$ とし、CP 族は単一の閉包保存族（任意の部分族の和の閉包が各元の閉包の和に等しい族）とする。位相空間 $Y$ が条件 (P★) を満たすとは、次の (i)(ii)(iii) を満たす $g$ と $\{\mathcal B_j\}_{j\in\mathbb N}$ が存在することをいう。
(i) $g$ は、$Y$ の各閉集合 $E$ と $j\in\mathbb N$ に $Y$ の開集合 $g(E,j)$ を対応させ、$E\subseteq g(E,j+1)\subseteq g(E,j)$、$E_1\subseteq E_2\Rightarrow g(E_1,j)\subseteq g(E_2,j)$、および「$x\in Y\setminus E$ ならば、ある $m$ で $x\notin\operatorname{cl}_Yg(E,m)$」を満たす。
(ii) 各 $\mathcal B_j$ は $Y$ の開集合からなる CP 族（空族を許す）である。
(iii) 全ての $y\in Y$ と、$y$ を含む $Y$ の全ての開集合 $W$ に対し、ある $j$ と $U\in\mathcal B_j$ で $y\in U\subseteq\operatorname{cl}_YU\subseteq W\cap g(\{y\},j)$ となるものがある。
$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）、$Y\subseteq X$ を閉集合（$Y=\emptyset$ を許す）とし、部分空間 $Y$ が $g,\{\mathcal B_j\}$ によって (P★) を満たすとする。このとき、$X$ の各閉集合 $D$ と $j\in\mathbb N$ に開集合 $G'(D,j)\in\tau$ を対応させる写像 $G'$ で、次を全て満たすものが存在する。
(G1) $D\subseteq G'(D,j+1)\subseteq G'(D,j)$。
(G2) $D_1\subseteq D_2$ ならば $G'(D_1,j)\subseteq G'(D_2,j)$。
(G3) $x\notin D$ ならば、ある $m$ で $x\notin\operatorname{cl}_XG'(D,m)$。
(★★) 全ての $y\in Y$ と、$y$ を含む $Y$ の全ての開集合 $W$ に対し、ある $j$ と $U\in\mathcal B_j$ で $y\in U\subseteq\operatorname{cl}_YU\subseteq W\cap G'(\{y\},j)$ となるものがある（$\{\mathcal B_j\}$ は (P★) のものと同じ）。

## L-0359 [非形式検証済み/未着手] deps=['L-0002', 'L-0270'] 証明: ledger/proofs/L-0359.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\\emptyset$ を許す）、$Y$ は $X$ の閉集合である。', '$G$ は (G1)(G2)(G3) を満たす（[L-0007] の写像はこれらを満たす）。', '各 $\\mathcal B_j$ は $Y$ の開集合からなり、$Y$ で CP である。', '$G$ と $\\{\\mathcal B_j\\}$ は (★★) を満たす。']
$\mathbb N=\{0,1,2,\dots\}$ とする。添字付き部分集合族 $\{A_i\}_{i\in I}$ が CP とは、全ての $J\subseteq I$ で $\operatorname{cl}\bigcup_{i\in J}A_i=\bigcup_{i\in J}\operatorname{cl}A_i$ となることをいう。添字のない $\operatorname{cl},\operatorname{int}$ は $X$ でとる。$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）、$Y\subseteq X$ を閉集合（$Y=\emptyset$ を許す）とし、$\tau_Y$ をその部分空間位相とする。$X$ の各閉集合 $D$ と $j\in\mathbb N$ に開集合 $G(D,j)\in\tau$ を対応させる写像 $G$ が次を満たすとする。
(G1) $D\subseteq G(D,j+1)\subseteq G(D,j)$。
(G2) $D_1\subseteq D_2$ ならば $G(D_1,j)\subseteq G(D_2,j)$。
(G3) $x\notin D$ ならば、ある $m$ で $x\notin\operatorname{cl}G(D,m)$。
さらに $\mathcal B_j\subseteq\tau_Y$（$j\in\mathbb N$）を、それぞれ $Y$ で CP である族とし、次を仮定する。
(★★) 全ての $y\in Y$ と、$y\in W$ を満たす全ての $W\in\tau_Y$ に対し、ある $j\in\mathbb N$ と $U\in\mathcal B_j$ で $y\in U\subseteq\operatorname{cl}_YU\subseteq W\cap G(\{y\},j)$ となるものがある。
このとき、$X$ の閉集合の対 $(D,F)$ の全てに集合 $M(D,F)\subseteq X$ を対応させる写像 $M$ で、次の (a)–(d)（[L-0264](1) の条件で $Z:=Y$ としたもの）を満たすものが存在する。
(a) $M(D,F)\cap F=\emptyset$。
(b) $(D\cap Y)\setminus F\subseteq\operatorname{int}M(D,F)$。
(c) 閉集合の対の族 $\{(D_i,F_i)\}_{i\in I}$ で $\{D_i\}_{i\in I}$ が CP ならば、$\{D_i\cup M(D_i,F_i)\}_{i\in I}$ は閉集合からなる CP 族である。
(d) $M(D,F)\cap Y\subseteq\operatorname{cl}\operatorname{int}M(D,F)$。

## L-0264 [非形式検証済み/未着手] deps=['L-0002', 'L-0053', 'L-0151', 'L-0182', 'L-0263'] 証明: ledger/proofs/L-0264.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\\emptyset$ を許す）である。', '(1) では $X$ は閉集合列 $\\{Y_k\\}$ の和で、各 $Y_k$ に対して (a)–(d) を満たす写像 $M^{(k)}$ が存在する（$Y_k$ の距離化可能性は仮定しない）。', '(2) では $X$ は、部分空間として距離化可能な閉集合の可算和である。']
$\mathbb N=\{0,1,2,\dots\}$ とする。位相空間 $X$ の添字付き部分集合族 $\{A_i\}_{i\in I}$ が CP とは、すべての $J\subseteq I$ で $\operatorname{cl}\bigcup_{i\in J}A_i=\bigcup_{i\in J}\operatorname{cl}A_i$ となることをいう。$C_{\mathrm{CP}}(X)$ は、CP である開近傍基（開集合の CP 族で、全元が $p$ を含み、$p$ の任意の開近傍がその元を含むもの）を持つ点 $p\in X$ の全体とする。$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）とする。
(1)（貼り合わせ）$\{Y_k\}_{k\in\mathbb N}$ を $X$ の閉集合の列で $X=\bigcup_kY_k$ とする。各 $k$ について、$X$ の閉集合の対 $(D,F)$ に $X$ の部分集合を対応させる写像 $M^{(k)}$ が存在して、$Z:=Y_k$、$M:=M^{(k)}$ として次の (a)–(d) を満たすと仮定する。(a) $M(D,F)\cap F=\emptyset$。(b) $(D\cap Z)\setminus F\subseteq\operatorname{int}M(D,F)$。(c) 閉集合の対の族 $\{(D_i,F_i)\}_{i\in I}$ で $\{D_i\}_{i\in I}$ が CP なら、$\{D_i\cup M(D_i,F_i)\}_{i\in I}$ は閉集合からなる CP 族である。(d) $M(D,F)\cap Z\subseteq\operatorname{cl}\operatorname{int}M(D,F)$。このとき $C_{\mathrm{CP}}(X)=X$ である。
(2)（$F_\sigma$-距離化可能な $M_3$ 空間）$X=\bigcup_{k\in\mathbb N}Y_k$ で、各 $Y_k$ が $X$ の閉集合かつ部分空間として距離化可能（$Y_k=\emptyset$ を許す）ならば、$C_{\mathrm{CP}}(X)=X$ であり、`Proj.IsM1(X)` が成り立つ。

## L-0275 [非形式検証済み/未着手] deps=['L-0002', 'L-0151', 'L-0182', 'L-0184', 'L-0188', 'L-0205', 'L-0263'] 証明: ledger/proofs/L-0275.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\\emptyset$ を許す）である。', '(1) では、$X$ の閉集合の列 $\\{Y_k\\}$ が $X$ を覆い、各 $k$ で (a)(c)(e) を満たす写像 $M^{(k)}$ が与えられている。', '(3) では、$M$ は閉集合 $Y$ について (a)(b)(c)(d) を満たす。']
$\mathbb N=\{0,1,2,\dots\}$ とする。添字付き部分集合族 $\{A_i\}_{i\in I}$ が CP とは、全ての $J\subseteq I$ で $\operatorname{cl}\bigcup_{i\in J}A_i=\bigcup_{i\in J}\operatorname{cl}A_i$ となることをいう。$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）とし、$A_H(X)$、$K_H(X)=X\setminus A_H(X)$、$C_{\mathrm{CP}}(X)$ は `[L-0188]` の定義による。$\operatorname{cl},\operatorname{int}$ は $X$ でとる。$Q\subseteq X$ に対し $$\Gamma(Q):=\operatorname{cl}(\operatorname{int}Q)\cup\operatorname{cl}(Q\cap A_H(X))$$ とおく。閉集合 $Y\subseteq X$ と、$X$ の閉集合の対 $(D,F)$ の全てに集合 $M(D,F)\subseteq X$ を対応させる写像 $M$ について、次の条件を考える。
(a) 全ての $(D,F)$ で $M(D,F)\cap F=\emptyset$。
(c) 閉集合の対の添字付き族 $\{(D_i,F_i)\}_{i\in I}$ で $\{D_i\}_{i\in I}$ が CP なら、$\{D_i\cup M(D_i,F_i)\}_{i\in I}$ は閉集合からなる CP 族である。
(e) 全ての $(D,F)$ で、$Q:=D\cup M(D,F)$ とおくと $(Q\cap Y\cap K_H(X))\setminus F\subseteq\Gamma(Q)$。
このとき次が成り立つ。
(1) $X$ の閉集合の列 $\{Y_k\}_{k\in\mathbb N}$ で $X=\bigcup_kY_k$ となるものと、各 $k$ で $Y:=Y_k$ について (a)(c)(e) を満たす写像 $M^{(k)}$ が存在するならば、$C_{\mathrm{CP}}(X)=X$ であり、`Proj.IsM1(X)` が成り立つ。
(2) (1) の仮定を満たす $\{Y_k\}$、$\{M^{(k)}\}$ が存在することと、$K_H(X)=\emptyset$ とは同値である（どちらが成り立つかは主張しない）。
(3) $M$ が (a)(c) と、(b) 全ての $(D,F)$ で $(D\cap Y)\setminus F\subseteq\operatorname{int}M(D,F)$、(d) 全ての $(D,F)$ で $M(D,F)\cap Y\subseteq\operatorname{cl}\operatorname{int}M(D,F)$ を満たすならば、$M$ は (e) を満たす。

## L-0236 [非形式検証済み/未着手] deps=['L-0234', 'L-0235', 'L-0002', 'L-0005', 'L-0146', 'L-0184', 'L-0188', 'L-0192'] 証明: ledger/proofs/L-0236.md
仮定: ['$(X, \\tau)$ は任意の $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X = \\emptyset$ を許す）である。', '(1) では $X \\neq \\emptyset \\land A_H(X) = \\emptyset$、(2) では非第一類性、(3) では均質性を仮定する。']
疎閉集合・第一類集合・第一類空間・非第一類空間・Baire 空間は `[L-0232]` の通りとし、$A_H(X), K_H(X), C_{\mathrm{CP}}(X), E_{\neg\mathrm{CP}}(X)$ は `[L-0184]` の通りとする。$(X, \tau)$ を任意の $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X = \emptyset$ を許す）とする。このとき：
1. （クラス (A) 空間は第一類）もし $X \neq \emptyset$ かつ $A_H(X) = \emptyset$（すなわち $K_H(X) = E_{\neg\mathrm{CP}}(X) = X$ かつ $C_{\mathrm{CP}}(X) = \emptyset$）であるならば、$(X, \tau)$ は $X$ において第一類（痩）空間である。したがって、非第一類（とくに空でない Baire）かつ $A_H(X) = \emptyset$ である $M_3$ 空間は存在しない。
2. （Baire 開部分空間への局所還元）もし $(X, \tau)$ が非第一類空間（したがって $X \neq \emptyset$）ならば、空でない開集合 $G \in \tau$（`[L-0235]` の $G(X)$）が存在して、$(G, \tau_G)$ は空でない Baire $M_3$ 空間であり、かつ $C_{\mathrm{CP}}(X) \cap G$ および $A_H(X) \cap G$ は $G$ の稠密 $G_\delta$ 部分集合（$X$ でも $G_\delta$ 集合）を含み、$G$ で稠密かつ補第一類（とくに非空・非第一類）である。
3. （均質 $M_3$ 空間の排他的二分法）もし $(X, \tau)$ が均質（任意の $x, y \in X$ に対し $h(x) = y$ なる自己同相 $h : X \to X$ が存在）ならば、次のいずれか一方のみが成り立つ：(a) $(X, \tau)$ は第一類空間である（$X = \emptyset$ は (a) に属し `Proj.IsM1(∅)`）；(b) $(X, \tau)$ は空でない Baire 空間であり、$C_{\mathrm{CP}}(X) = A_H(X) = X$ かつ `Proj.IsM1(X)` である。

## L-0285 [非形式検証済み/未着手] deps=['L-0002', 'L-0005', 'L-0188', 'L-0271', 'L-0277', 'L-0281'] 証明: ledger/proofs/L-0285.md
仮定: ['(1)(2) では $(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\\emptyset$ を許す）である。', '(1) では $s\\in K_H(X)$ である。', '(3) は仮定のない同値である。']
空間 $Z$ に対し、$A_H(Z)$ と $K_H(Z)=Z\setminus A_H(Z)$ は `[L-0188]` の定義による。部分集合には部分空間位相を入れる。$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）とする。
(1) 各 $s\in K_H(X)$ に対し、$X$ の閉集合 $C$ で、$s\in C\subseteq K_H(X)$ かつ $A_H(C)=\emptyset$ となるものが存在する（$A_H(C)$ は部分空間 $C$ についてとる。$C$ は `[L-0005]` より空でない $M_3$ 空間である）。
(2) この $X$ について、次の 2 条件は同値である。(a) $X$ の全ての閉部分空間が $M_1$ 空間（`Proj.IsM1`）である。(b) $X$ の空でない全ての閉部分空間 $C$ で $A_H(C)\neq\emptyset$。
(3) 次の 2 命題は同値である（位相空間は `SPEC.md` §10 の通り `Type 0` に固定する）。(a) 全ての $M_3$ 空間は $M_1$ 空間である（`SPEC.md` §1 の肯定命題）。(b) 空でない全ての $M_3$ 空間 $Y$ で $A_H(Y)\neq\emptyset$。
（(2) と (3) は同値を述べるだけで、(a)、(b) のどれが成り立つかは主張しない。$K_H(X)\neq\emptyset$ となる $M_3$ 空間や、$A_H(Y)=\emptyset$ となる空でない $M_3$ 空間 $Y$ が存在するかどうかも主張しない。）

## L-0280 [非形式検証済み/形式検証済み] deps=['L-0007', 'L-0188', 'L-0279'] 証明: ledger/proofs/L-0280.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）、$p\\in X$ である。', '$\\mathcal C=\\bigcup_n\\mathcal C_n$ は $\\sigma$-CP 開族で、$p$ の任意の開近傍 $O$ に対し $p\\in C\\subseteq O$ となる $C\\in\\mathcal C$ がある。']
$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）、$p\in X$ とし、$C_{\mathrm{CP}}(X)$ は `[L-0188]` の定義（単一 CP 開近傍基を持つ点の全体）による。$\mathcal C=\bigcup_{n\in\mathbb N}\mathcal C_n\subseteq\tau$（各 $\mathcal C_n$ は開集合からなる単一の CP 族。空族を許す）が「$p\in O\in\tau$ ならば、ある $C\in\mathcal C$ で $p\in C\subseteq O$」を満たすとする。このとき $p\in C_{\mathrm{CP}}(X)$ である。すなわち、$p$ は開集合からなる単一の CP 開近傍基を持つ。
（$\mathcal C$ の元が全て $p$ を含むことは仮定しない。）

## L-0349 [非形式検証済み/未着手] deps=['L-0280'] 証明: ledger/proofs/L-0349.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\\emptyset$ を許す）である。', '$(X,\\tau)$ は $M_1$ 空間（`SPEC.md` §2.4 / `Proj.IsM1`）である。']
位相空間の部分集合族が CP（閉包保存）であるとは、任意の部分族 $\mathcal S$ で $\operatorname{cl}\bigcup\mathcal S=\bigcup_{S\in\mathcal S}\operatorname{cl}S$ となることをいう。位相空間 $(X,\tau)$ に対し、次のように定める（[L-0188] と同じ定義）。
・$C_{\mathrm{CP}}(X)$ は、次を満たす点 $a\in X$ の全体：開集合からなる単一の CP 族 $\mathcal U\subseteq\tau$ で、全ての $U\in\mathcal U$ が $a\in U$ を満たし、$a\in O\in\tau$ ならば $U\subseteq O$ となる $U\in\mathcal U$ があるものが存在する。
・$A_H(X)$ は、次を満たす点 $a\in X$ の全体：開集合からなる単一の CP 族 $\mathcal W\subseteq\tau$ で、全ての $W\in\mathcal W$ が $a\in\operatorname{cl}W$ を満たし、$a\in O\in\tau$ ならば $W\subseteq O$ となる $W\in\mathcal W$ があるものが存在する。
・$K_H(X):=X\setminus A_H(X)$。
$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）とする。$X$ が $M_1$ 空間（`SPEC.md` §2.4 / `Proj.IsM1`）ならば、$C_{\mathrm{CP}}(X)=X$ であり、したがって $K_H(X)=\emptyset$ である。

## L-0279 [非形式検証済み/形式検証済み] deps=['L-0002', 'L-0007', 'L-0024', 'L-0035', 'L-0050'] 証明: ledger/proofs/L-0279.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）である。', '$\\mathcal C$ は開集合からなる単一の CP 族である（元が開であることを証明で本質的に使う）。', '$p\\in G\\in\\tau$ である。']
部分集合族が CP とは、任意の部分族 $\mathcal S$ で $\operatorname{cl}\bigcup\mathcal S=\bigcup_{S\in\mathcal S}\operatorname{cl}S$ となることをいう。$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）、$\mathcal C\subseteq\tau$ を開集合からなる単一の CP 族（$\mathcal C=\emptyset$ と $\emptyset\in\mathcal C$ を許す）、$p\in G\in\tau$ とする。このとき開集合 $E\in\tau$ が存在して、$p\in E\subseteq G$ であり、全ての $C\in\mathcal C$ で $$\operatorname{cl}C\cap\operatorname{cl}E=\operatorname{cl}(C\cap E)$$ が成り立つ。さらに、この $E$ について $\{C\cap E:C\in\mathcal C\}$ は開集合からなる単一の CP 族である。
（$p\in C$ は仮定しない。与えられた $G$ そのものを $E$ にとれるとは主張しない。）

## L-0007 [非形式検証済み/形式検証済み] deps=[] 証明: ledger/proofs/L-0007.md
仮定: ['$(X, \\tau)$ は $M_3$ 空間である（SPEC.md §2.6 / Proj.IsM3）。']
$(X, \tau)$ を $M_3$ 空間とする。このとき、各閉集合 $F \subseteq X$ と $n \in \mathbb{N}$ に開集合 $G(F, n) \in \tau$ を対応させる写像 $G$ が存在して、次をすべて満たす：(1) 各 $G(F, n)$ は開集合であり、$F \subseteq G(F, n+1) \subseteq G(F, n)$；(2) 閉集合 $F_1 \subseteq F_2$ に対し、任意の $n \in \mathbb{N}$ で $G(F_1, n) \subseteq G(F_2, n)$；(3) 任意の閉集合 $F$ に対し $F = \bigcap_{n \in \mathbb{N}} G(F, n) = \bigcap_{n \in \mathbb{N}} \overline{G(F, n)}$；(4) 任意の閉集合 $F \subseteq X$ と任意の $x \in X \setminus F$ に対し、ある $n \in \mathbb{N}$ が存在して $x \notin \overline{\bigcup_{y \in F} G(\{y\}, n)}$ が成り立つ（ここで $T_1$ 性より $\{y\}$ は閉集合である）。

## L-0129 [非形式検証済み/未着手] deps=['L-0054', 'L-0075', 'L-0105', 'L-0106', 'L-0107'] 証明: ledger/proofs/L-0129.md
仮定: ['$(X, \\tau)$ は $T_3$ 空間（(2) では $M_2$ 空間、さらに (2)(b) では全点 CP 開近傍基を持つ $M_3$ 空間）であり、(2) では $M \\subseteq X$ はコンパクト部分集合である。']
$(X, \tau)$ を $T_3$ 空間（`SPEC.md` §2.1：$T_1$ かつ正則）とする。(1) **（推移的開近傍割当列による $M_2$ 性の特徴付け）**：$(X, \tau)$ が $M_2$ 空間（`SPEC.md` §2.5）であることと、各 $n \in \mathbb{N}$ と各 $z \in X$ に開近傍 $V_n(z) \in \tau$（$z \in V_n(z)$）を対応させる写像列 $\{V_n\}_{n \in \mathbb{N}}$ が存在して次の 2 条件を満たすことは同値である：(i) すべての $n \in \mathbb{N}$ とすべての $z, z' \in X$ に対し、$V_{n+1}(z) \subseteq V_n(z)$ かつ $\bigl(z' \in V_n(z) \implies V_n(z') \subseteq V_n(z)\bigr)$；(ii) 任意の閉集合 $K \subseteq X$ と任意の点 $p \in X \setminus K$ に対し、ある $n \in \mathbb{N}$ が存在して $p \notin \overline{\bigcup_{z \in K} V_n(z)}$ が成り立つ（$K = \emptyset$ のとき空集合和は $\emptyset$）。(2) **（$M_2$ 空間におけるコンパクト部分集合の `[L-0105]`(B) 割当列と $\sigma$-CP 閉近傍基・開外開基）**：$(X, \tau)$ が $M_2$ 空間であり、$M \subseteq X$ が任意のコンパクト部分集合であるならば、(a) $M$ は $X$ の閉集合であり、(1) の $\{V_n\}_{n \in \mathbb{N}}$ を用いて $W_n(z) := V_n(z) \cap (X \setminus M)$（$z \in X \setminus M$）と定めると、$\{W_n\}_{n \in \mathbb{N}}$ は `[L-0105]`(B) の条件（$z \in W_n(z) \subseteq X \setminus M$、推移性、および任意の閉集合 $K \subseteq X \setminus M$ に対する $\exists n \in \mathbb{N},\ M \cap \overline{\bigcup_{z \in K} W_n(z)} = \emptyset$）を満たす。したがって `[L-0105]` より $M$ は $X$ において $\sigma$-CP 閉近傍基を持つ；(b) さらに $(X, \tau)$ がすべての点で CP 開近傍基を持つ $M_3$ 空間（特に `[L-0054]` より任意の第一可算 $M_2 \land M_3$ 空間）であるならば、`[L-0075]`（または `[L-0106]`(2)）により $M$ は $X$ において $\sigma$-CP 開外開基を持つ。

## L-0151 [非形式検証済み/未着手] deps=['L-0002', 'L-0054', 'L-0143', 'L-0146'] 証明: ledger/proofs/L-0151.md
仮定: ['`(X, τ)` は `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）であり、(1) では全点が CP 開近傍基を持ち（対偶では非 `M₁`）、(2) では第一可算（`Y ⊆ X` は任意部分集合）、(3) では高々可算閉集合 `E ⊆ X` に対し `X ∖ E` の全点が CP 開近傍基かつ `E` の各点が `σ`-CP 開近傍基を持つ。']
1. （全点 CP 開近傍基を持つ `M₃` 空間の `M₁` 性および非 `M₁` 空間における点障害の存在）：位相空間 `(X, τ)` において、点 `p ∈ X` の CP 開近傍基とは、開集合からなる閉包保存（CP）族 `𝒰(p) ⊆ τ` であって、(i) すべての `U ∈ 𝒰(p)` に対し `p ∈ U`、および (ii) 任意の開集合 `O ∈ τ`（`p ∈ O`）に対しある `U ∈ 𝒰(p)` が存在して `U ⊆ O` を満たすものをいう。もし `(X, τ)` が `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）であり、すべての点 `p ∈ X` が CP 開近傍基 `𝒰(p) ⊆ τ` を持つならば、`(X, τ)` は `M₁` 空間（`SPEC.md` §2.4 / `Proj.IsM1`）であり、かつ正則閉集合（`W = cl_X(int_X(W))`）からなる `σ`-CP 準基を持つ。対偶として、もし `M₃` 空間 `(X, τ)` が `M₁` 空間でないならば、`(X, τ)` は `M₂` 空間（`SPEC.md` §2.5）であって、しかも CP 開近傍基を持たない点 `p ∈ X` を少なくとも 1 つ含む。
2. （第一可算 `M₃ ⇒ M₁` 定理：`SPEC.md` §5 副目標 3）：すべての第一可算 `M₃` 空間 `(X, τ)` は `M₁` 空間（`Proj.IsM1`）である。さらに `(X, τ)` は正則閉集合からなる `σ`-CP 準基を持ち、任意の部分集合 `Y ⊆ X` に部分空間位相 `τ_Y := {U ∩ Y : U ∈ τ}` を入れた空間 `(Y, τ_Y)` も第一可算 `M₂` 空間かつ `M₁` 空間である。
3. （高々可算閉特異点を持つ `M₃` 空間の `M₁` 性）：点 `p ∈ X` の `σ`-CP 開近傍基とは、各 `𝒰_k(p) ⊆ τ`（`k ∈ ℕ`）が開集合の CP 族であるような列の和 `𝒰(p) = ⋃_{k ∈ ℕ} 𝒰_k(p)` であって、(i) すべての `U ∈ 𝒰(p)` に対し `p ∈ U`、および (ii) 任意の開集合 `O ∈ τ`（`p ∈ O`）に対しある `U ∈ 𝒰(p)` が存在して `U ⊆ O` を満たすものをいう。`(X, τ)` を `M₃` 空間、`E ⊆ X` を高々可算（空、有限、または可算無限）な閉集合とする。もし `X ∖ E` のすべての点 `x ∈ X ∖ E` が `X` において CP 開近傍基を持ち（とくに `X ∖ E` の全点で第一可算である場合を含む）、かつ各 `p ∈ E` が `X` において `σ`-CP 開近傍基を持つならば、`(X, τ)` は `M₁` 空間（`Proj.IsM1`）である。

## L-0269 [非形式検証済み/未着手] deps=['L-0039', 'L-0047', 'L-0151', 'L-0184', 'L-0268'] 証明: ledger/proofs/L-0269.md
仮定: ['$X=C_k(\\mathbb P,\\mathbb R)$ はコンパクト開位相を持つ。ほかの仮定はない（ZFC）。']
$\mathbb N=\{0,1,2,\dots\}$、$\mathbb P=\mathbb N^{\mathbb N}$、$X=C_k(\mathbb P,\mathbb R)$（コンパクト開位相、`[L-0047]`）とし、$A_H(X)$、$C_{\mathrm{CP}}(X)$ は `[L-0184]` の定義による。このとき次が成り立つ。
(1) 定数関数 $\mathbf 0$ は $X$ で単一 CP 開近傍基を持つ。すなわち、開集合からなる単一の閉包保存族 $\mathcal U$ で、全ての $U\in\mathcal U$ が $\mathbf 0$ を含み、$\mathbf 0$ の任意の開近傍がある $U\in\mathcal U$ を含むものが存在する。
(2) $C_{\mathrm{CP}}(X)=A_H(X)=X$ であり、`Proj.IsM1(X)` が成り立つ。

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

## X-0097 行き止まり
$C_k(\mathbb P,\mathbb R)$（$\mathbb P=\mathbb N^{\mathbb N}$、コンパクト開位相）は $F_\sigma$-距離化可能（部分空間として距離化可能な閉集合の可算和、`[L-0265]`）である。
反例/理由: $C_{k,j}:=[0^k{}^\frown(j+1)]$、$E:=\{\mathbf 0\}\cup\{\mathbf 1_{C_{k,j}}:k,j\in\mathbb N\}$ とおく。$E$ は閉で、$\mathbf 0$ 以外の点は孤立し、$\mathbf 0$ で第一可算でない。制限写像による同相 $C_k(\mathbb P,\mathbb R)\cong C_k(\mathbb P,\mathbb R)^{\mathbb N}$ により、$E^{\mathbb N}$ は $C_k(\mathbb P,\mathbb R)$ の閉部分空間 $Y$ と同相である。$Y$ は空でない Baire 空間で、空でない開部分空間はどれも $E$ のコピーを含むので距離化可能でない。$C_k(\mathbb P,\mathbb R)$ が距離化可能な閉集合の可算和なら、Baire 性より $Y$ の空でない開部分空間で距離化可能なものがあることになり、矛盾する。

## X-0122 行き止まり
空でない $M_3$ 空間は、内部が空で、部分空間として $M_1$ である閉集合の可算和にはならない。（これが真なら、閉 $M_1$ 部分空間の可算和である $M_3$ 空間が $M_1$ であることを、「各片と $K_H(X)$ の共通部分は $K_H(X)$ で内部が空」という情報と可算被覆だけから導けることになる。）
反例/理由: $X=\mathbb Q$（通常の位相）、$F_n=\{q_n\}$（$\mathbb Q$ の番号付け）。$X$ は空でない $M_3$ 空間で、各 $F_n$ は閉、部分空間として $M_1$（1 点空間）、内部が空であり、$X=\bigcup_nF_n$。したがって、局所有限族で使えた議論（内部が空な閉集合の有限和は内部が空。候補 L-0357）は、可算族にはそのまま広がらない。$\mathbb Q$ は $M_1$ なので、「閉 $M_1$ 部分空間の可算和である $M_3$ 空間は $M_1$」の反例ではない。この主張の真偽は未確認である。

