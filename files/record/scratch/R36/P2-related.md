## L-0236 [非形式検証済み/未着手] deps=['L-0234', 'L-0235', 'L-0002', 'L-0005', 'L-0146', 'L-0184', 'L-0188', 'L-0192'] 証明: ledger/proofs/L-0236.md
仮定: ['$(X, \\tau)$ は任意の $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X = \\emptyset$ を許す）である。', '(1) では $X \\neq \\emptyset \\land A_H(X) = \\emptyset$、(2) では非第一類性、(3) では均質性を仮定する。']
疎閉集合・第一類集合・第一類空間・非第一類空間・Baire 空間は `[L-0232]` の通りとし、$A_H(X), K_H(X), C_{\mathrm{CP}}(X), E_{\neg\mathrm{CP}}(X)$ は `[L-0184]` の通りとする。$(X, \tau)$ を任意の $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X = \emptyset$ を許す）とする。このとき：
1. （クラス (A) 空間は第一類）もし $X \neq \emptyset$ かつ $A_H(X) = \emptyset$（すなわち $K_H(X) = E_{\neg\mathrm{CP}}(X) = X$ かつ $C_{\mathrm{CP}}(X) = \emptyset$）であるならば、$(X, \tau)$ は $X$ において第一類（痩）空間である。したがって、非第一類（とくに空でない Baire）かつ $A_H(X) = \emptyset$ である $M_3$ 空間は存在しない。
2. （Baire 開部分空間への局所還元）もし $(X, \tau)$ が非第一類空間（したがって $X \neq \emptyset$）ならば、空でない開集合 $G \in \tau$（`[L-0235]` の $G(X)$）が存在して、$(G, \tau_G)$ は空でない Baire $M_3$ 空間であり、かつ $C_{\mathrm{CP}}(X) \cap G$ および $A_H(X) \cap G$ は $G$ の稠密 $G_\delta$ 部分集合（$X$ でも $G_\delta$ 集合）を含み、$G$ で稠密かつ補第一類（とくに非空・非第一類）である。
3. （均質 $M_3$ 空間の排他的二分法）もし $(X, \tau)$ が均質（任意の $x, y \in X$ に対し $h(x) = y$ なる自己同相 $h : X \to X$ が存在）ならば、次のいずれか一方のみが成り立つ：(a) $(X, \tau)$ は第一類空間である（$X = \emptyset$ は (a) に属し `Proj.IsM1(∅)`）；(b) $(X, \tau)$ は空でない Baire 空間であり、$C_{\mathrm{CP}}(X) = A_H(X) = X$ かつ `Proj.IsM1(X)` である。

## L-0364 [非形式検証済み/未着手] deps=['L-0034', 'L-0151'] 証明: ledger/proofs/L-0364.md
仮定: ['$G$ は位相群である（分離公理は仮定しない）。', '$g$ は (B$_e$) を満たす（$g(n,x)$ が開であること、$x\\in g(n,x)$、$n$ についての減少性は仮定しない）。', '$e$ の開近傍 $U_n$ と近傍 $N$ があって、$x\\in N$ で $xU_n\\subseteq g(n,x)$（または $U_nx\\subseteq g(n,x)$）である。', '(2)(3) では $G$ の台空間は $M_3$ 空間（`Proj.IsM3`）である。(3) ではさらに第一可算でない。']
$\mathbb N=\{0,1,2,\dots\}$ とする。$G$ を位相群（乗法と逆元が連続。分離公理は仮定しない）、$e$ をその単位元とし、写像 $g$ が各 $(n,x)\in\mathbb N\times G$ に部分集合 $g(n,x)\subseteq G$ を対応させ、次の (B$_e$) を満たすとする。
(B$_e$) $G$ の点列 $(x_n)_{n\in\mathbb N}$ が全ての $n$ で $e\in g(n,x_n)$ を満たすならば、$x_n\to e$。
さらに、$e$ の開近傍の列 $(U_n)_{n\in\mathbb N}$ と $e$ の近傍 $N$ があって、「全ての $n\in\mathbb N$ と $x\in N$ で $xU_n\subseteq g(n,x)$」または「全ての $n\in\mathbb N$ と $x\in N$ で $U_nx\subseteq g(n,x)$」が成り立つとする。このとき次が成り立つ。
(1) $\{U_n^{-1}\cap\operatorname{int}N:n\in\mathbb N\}$ は $e$ の開近傍基であり、$G$ は第一可算である（$N=G$ なら $\{U_n^{-1}\}_n$ が $e$ の開近傍基である）。
(2) $G$ の台空間が $M_3$ 空間（`Proj.IsM3`）ならば、$G$ は $M_1$ 空間（`Proj.IsM1`）である。
(3) $G$ の台空間が第一可算でない $M_3$ 空間ならば、[L-0034] の関数 $g(n,x)=G_0(\{x\},n)$（$G_0$ は [L-0007] の写像）、$e$ の開近傍の任意の列 $(U_n)$、$e$ の任意の近傍 $N$ に対し、$xU_n\not\subseteq g(n,x)$ となる $n\in\mathbb N$ と $x\in N$ がある。$U_nx$ についても同じである。とくに、[L-0034] の関数を $g(n,x)=xU_n$ の形にとることはできない。

## L-0385 [非形式検証済み/未着手] deps=[] 証明: ledger/proofs/L-0385.md
仮定: ['$X$ は空でない位相空間である（$X=\\emptyset$ なら $U(W)=\\emptyset$ となり $0$ を含まないので除く）。', '(3) の $H$ は Abel 位相群である。', '(5) の $G$ は Abel 位相群である（Abel を外すと (5) は偽である）。']
$X$ を空でない位相空間（分離公理は仮定しない）、$A_a(X)$ を集合 $X$ 上の自由 Abel 群、$\eta:X\to A_a(X)$ を標準的な写像とする。$\mathcal W(X)$ を、$X\times X$ の対角線 $\Delta_X$ を含む開集合の列 $W=(W_i)_{i\ge1}$ の全体とする。$R\subseteq X\times X$ に対し $R^{-1}:=\{(b,a):(a,b)\in R\}$、$R^{\pm}:=\{\eta(a)-\eta(b):(a,b)\in R\cup R^{-1}\}$ とし、$W\in\mathcal W(X)$ に対し $$U(W):=\bigcup_{n\ge1}(W_1^{\pm}+W_2^{\pm}+\dots+W_n^{\pm})\subseteq A_a(X)$$ とおく。このとき次が成り立つ。
(1) $A_a(X)$ 上の群位相 $\tau_T$ で、$\{U(W):W\in\mathcal W(X)\}$ を $0$ の近傍基とするものがただ1つある。各 $U(W)$ は $\tau_T$ で開で、$U(W)=-U(W)$ である。
(2) $\eta:X\to(A_a(X),\tau_T)$ は連続である。
(3) $H$ を Abel 位相群（分離公理は仮定しない）、$f:X\to H$ を連続写像とすると、$f$ を延ばす準同型 $\hat f:A_a(X)\to H$（$\hat f\circ\eta=f$）は $\tau_T$ について連続である。
(4) $\tau_T$ は、$\eta$ を連続にする $A_a(X)$ 上の群位相のうち最も細かいものである。
(5) Abel 位相群 $G$ が $X$ を部分空間として含み、「$X$ から任意の Abel 位相群 $H$ への連続写像は、連続準同型 $G\to H$ に一意に延びる」を満たすならば、包含 $X\subseteq G$ を延ばす準同型 $(A_a(X),\tau_T)\to G$ は位相群の同型である。
(6) $\mathcal O$ を、$\Delta_X$ を含む $X\times X$ の開集合の族で、$\Delta_X$ を含む任意の開集合が $\mathcal O$ のある元を含むものとする。このとき $\{U(W):W\in\mathcal O^{\mathbb N_{\ge1}}\}$ も $\tau_T$ での $0$ の近傍基である。

## L-0387 [非形式検証済み/未着手] deps=['L-0385'] 証明: ledger/proofs/L-0387.md
仮定: ['$X$ は空でない Tychonoff 空間である。', '(5) だけで、$X$ が孤立点を持たないことを仮定する。']
$X$ を空でない Tychonoff 空間（$T_1$ かつ完全正則）、$A(X)$ を、$X$ 上の自由 Abel 群 $A_a(X)$ に、標準写像 $\eta:X\to A_a(X)$ を連続にする最も細かい群位相を入れたもの（L-0385 の $\tau_T$）とする。$X$ の点とその生成元を同じ文字で書く。$g\in A(X)$ の既約表示 $g=\sum_{i\le m}n_ix_i$（$x_i$ は相異なり、$n_i\in\mathbb Z\setminus\{0\}$。$g=0$ なら $m=0$）に対し、$\operatorname{supp}g:=\{x_1,\dots,x_m\}$、$\deg g:=\sum_in_i$ とし、$n\ge0$ に対し $S_{\le n}:=\{g:|\operatorname{supp}g|\le n\}$ とおく。このとき次が成り立つ。
(1) $A(X)$ は Hausdorff である。
(2) $\eta$ は位相的埋め込みで、$\eta(X)$ は $A(X)$ の閉集合である。
(3) 全ての $n\ge0$ で $S_{\le n}$ は $A(X)$ の閉集合である。
(4) $\deg:A(X)\to\mathbb Z$（離散位相）は連続である。
(5) $X$ が孤立点を持たないならば、全ての $n\ge0$ で $S_{\le n}$ の内部は空であり、$A(X)=\bigcup_nS_{\le n}$ は第一類空間（それ自身の中で内部が空な閉集合の可算和）で、Baire 空間でない。

## L-0388 [非形式検証済み/未着手] deps=['L-0002', 'L-0006', 'L-0013', 'L-0025', 'L-0047', 'L-0140', 'L-0151', 'L-0188', 'L-0261', 'L-0269', 'L-0385', 'L-0386', 'L-0387'] 証明: ledger/proofs/L-0388.md
仮定: ['$X$ は空でない $M_3$ 空間である。', '(2) では、$X\\times X$ が $M_3$ 空間で、その全ての点が単一 CP 開近傍基を持つ。', '(3) の後半では、$X$ が $M_1$ 空間である。', '結論は部分空間 $T_0$、$S_{\\le1}$ についてのもので、$A(X)$ の開集合の族の CP 性については何も主張しない。$A(X)$ が $M_3$ であることは仮定しない。']
$X$ を空でない $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）とし、$A(X)$ を、$X$ 上の自由 Abel 群に、標準写像を連続にする最も細かい群位相を入れたもの（L-0385 の $\tau_T$）とする。$\operatorname{supp}$、$\deg$、$S_{\le n}$（台が $n$ 点以下の元の全体）は L-0387 の通りとする。$\Delta_X$ は $X\times X$ の対角線、$\mathbb N_{\ge1}$ は離散空間、$C_{\mathrm{CP}}(\cdot)$ は [L-0188] の定義（単一 CP 開近傍基を持つ点の全体）による。
$$T_0:=S_{\le2}\cap\deg^{-1}(0)=\{0\}\cup\{n(x-y):n\ge1,\ x,y\in X,\ x\ne y\}$$ とおき、部分空間位相を入れる。このとき次が成り立つ。
(1) $T_0$ は $A(X)$ の閉集合である。$Z_0:=\mathbb N_{\ge1}\times X\times X$、$F:=\mathbb N_{\ge1}\times\Delta_X$ とし、$F$ を1点 $p_F$ につぶした商空間を $Z_0/F$（[L-0140] の構成）とすると、$(n,x,y)\mapsto n(x-y)$ は同相写像 $Z_0/F\to T_0$ を導き、$p_F$ は $0$ に移る。
(2) $X\times X$ が $M_3$ 空間で $C_{\mathrm{CP}}(X\times X)=X\times X$ ならば、$T_0$ は $M_1$ 空間（`Proj.IsM1`）で、$C_{\mathrm{CP}}(T_0)=T_0$ である（$0$ を含む全ての点が、部分空間 $T_0$ で単一 CP 開近傍基を持つ）。
(3) $S_{\le1}$ は、1点空間と $(\mathbb Z\setminus\{0\})\times X$（$\mathbb Z\setminus\{0\}$ は離散）の直和と同相である。$X$ が $M_1$ 空間ならば $S_{\le1}$ も $M_1$ 空間である。
(4) $X=C_k(\mathbb N^{\mathbb N},\mathbb R)$（コンパクト開位相）は (2) と (3) の仮定を満たす。したがって $T_0$ と $S_{\le1}$ は $M_1$ 空間である。

## L-0432 [非形式検証済み/未着手] deps=['L-0005', 'L-0184', 'L-0188', 'L-0254', 'L-0281', 'L-0290', 'L-0317', 'L-0370', 'L-0397'] 証明: ledger/proofs/L-0432.md
仮定: ['$X$ は `Type 0` の $M_3$ 空間', '$X$ は WAP（主張の文の定義）']
位相空間は `Type 0` のものとする。位相空間 $X$ が **WAP** であるとは、$X$ の閉でない任意の部分集合 $A$ に対し、点 $p\in\operatorname{cl}A\setminus A$ と部分集合 $F\subseteq A$ で $\operatorname{cl}F=F\cup\{p\}$ となるものがあることをいう。性質 (P) は [L-0370] の定義（全ての開集合 $O$ と全ての $p\in\operatorname{cl}O\setminus O$ に対し、閉集合からなる閉包保存族 $\mathcal B$ で、$p$ の任意の開近傍 $U$ に $p\in B\subseteq U$ となる $B\in\mathcal B$ があり、全ての $B\in\mathcal B$ が $B=\operatorname{cl}(B\cap O)$ を満たすものが存在する）とする。このとき、WAP である全ての $M_3$ 空間 $X$（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）は、性質 (P) を持ち、かつ $M_1$ 空間（`Proj.IsM1`）である。

## L-0433 [非形式検証済み/未着手] deps=['L-0002', 'L-0005', 'L-0157'] 証明: ledger/proofs/L-0433.md
仮定: ['$X$ は `Type 0` の $M_3$ 空間', '$X$ は逐次、Fréchet–Urysohn、k-空間のどれか']
位相空間は `Type 0` のものとする。$X$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）とし、次の 3 条件のどれか 1 つを満たすとする。(a) $X$ は逐次空間（列閉な部分集合は全て閉）。(b) $X$ は Fréchet–Urysohn 空間（$x\in\operatorname{cl}B$ ならば $B$ の点列で $x$ に収束するものがある）。(c) $X$ は k-空間、すなわち部分集合 $A\subseteq X$ は、全てのコンパクト部分集合 $C\subseteq X$ で $A\cap C$ が $C$ で閉ならば、$X$ で閉である。このとき $X$ は逐次空間であり、かつ WAP である。ここで WAP とは、閉でない任意の $A\subseteq X$ に対し、点 $p\in\operatorname{cl}A\setminus A$ と $F\subseteq A$ で $\operatorname{cl}F=F\cup\{p\}$ となるものがあることをいう。

## X-0125 行き止まり
$M_3$ 空間を台とする任意の位相群 $G$、$G$ の閉集合からなる任意の CP 族（任意の部分族の和の閉包が各元の閉包の和に等しい族）$\{B_i\}_{i\in I}$、単位元の任意の開近傍 $V$ に対し、開集合の族 $\{B_iV\}_{i\in I}$ は CP である。（固定した開近傍を掛けて閉 CP 族を開 CP 族に変える操作は、CP 性を保つ。）
反例/理由: $G=\ell^2$（加法群、ノルム位相。距離空間なので $M_3$）、$(e_k)_{k\in\mathbb N}$ を標準正規直交系、$q:=3e_0$、$p_i:=q+(1+\tfrac1i)e_i$（$i\ge1$）、$B_i:=\{p_i\}$、$V:=\{x:\|x\|<1\}$ とする。$\{B_i\}_{i\ge1}$ は閉集合からなる CP 族だが、$\{B_i+V\}_{i\ge1}$ は CP でない。壊れる点は $q$ である。

