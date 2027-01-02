## L-0385 [非形式検証済み/未着手] deps=[] 証明: ledger/proofs/L-0385.md
仮定: ['$X$ は空でない位相空間である（$X=\\emptyset$ なら $U(W)=\\emptyset$ となり $0$ を含まないので除く）。', '(3) の $H$ は Abel 位相群である。', '(5) の $G$ は Abel 位相群である（Abel を外すと (5) は偽である）。']
$X$ を空でない位相空間（分離公理は仮定しない）、$A_a(X)$ を集合 $X$ 上の自由 Abel 群、$\eta:X\to A_a(X)$ を標準的な写像とする。$\mathcal W(X)$ を、$X\times X$ の対角線 $\Delta_X$ を含む開集合の列 $W=(W_i)_{i\ge1}$ の全体とする。$R\subseteq X\times X$ に対し $R^{-1}:=\{(b,a):(a,b)\in R\}$、$R^{\pm}:=\{\eta(a)-\eta(b):(a,b)\in R\cup R^{-1}\}$ とし、$W\in\mathcal W(X)$ に対し $$U(W):=\bigcup_{n\ge1}(W_1^{\pm}+W_2^{\pm}+\dots+W_n^{\pm})\subseteq A_a(X)$$ とおく。このとき次が成り立つ。
(1) $A_a(X)$ 上の群位相 $\tau_T$ で、$\{U(W):W\in\mathcal W(X)\}$ を $0$ の近傍基とするものがただ1つある。各 $U(W)$ は $\tau_T$ で開で、$U(W)=-U(W)$ である。
(2) $\eta:X\to(A_a(X),\tau_T)$ は連続である。
(3) $H$ を Abel 位相群（分離公理は仮定しない）、$f:X\to H$ を連続写像とすると、$f$ を延ばす準同型 $\hat f:A_a(X)\to H$（$\hat f\circ\eta=f$）は $\tau_T$ について連続である。
(4) $\tau_T$ は、$\eta$ を連続にする $A_a(X)$ 上の群位相のうち最も細かいものである。
(5) Abel 位相群 $G$ が $X$ を部分空間として含み、「$X$ から任意の Abel 位相群 $H$ への連続写像は、連続準同型 $G\to H$ に一意に延びる」を満たすならば、包含 $X\subseteq G$ を延ばす準同型 $(A_a(X),\tau_T)\to G$ は位相群の同型である。
(6) $\mathcal O$ を、$\Delta_X$ を含む $X\times X$ の開集合の族で、$\Delta_X$ を含む任意の開集合が $\mathcal O$ のある元を含むものとする。このとき $\{U(W):W\in\mathcal O^{\mathbb N_{\ge1}}\}$ も $\tau_T$ での $0$ の近傍基である。

## L-0386 [非形式検証済み/未着手] deps=[] 証明: ledger/proofs/L-0386.md
仮定: ['(1) では $x\\neq y$、$n\\ge1$ とし、$a_s=b_s$ となる $s$ や、同じ組の繰り返しを許す。', '(2) の $\\mathcal N$ の元は対称である。']
(1) $X$ を集合、$A_a(X)$ を $X$ 上の自由 Abel 群とし、$X$ の点とその生成元を同じ文字で書く。$x\ne y$ を $X$ の点、$n\ge1$、$(a_s,b_s)_{s=1}^{L}$ を $X\times X$ の有限列とし、$A_a(X)$ で $n(x-y)=\sum_{s=1}^{L}(a_s-b_s)$ とする。このとき、$\{1,\dots,L\}$ の互いに素な空でない部分集合 $\Sigma_1,\dots,\Sigma_n$ と、各 $\Sigma_k$ の元の並べ方 $s^k_1,\dots,s^k_{L_k}$（$\Sigma_k$ の各元がちょうど1回現れる）で、$a_{s^k_1}=x$、$b_{s^k_l}=a_{s^k_{l+1}}$（$1\le l<L_k$）、$b_{s^k_{L_k}}=y$ を満たすものがある。
(2) $G$ を Abel 位相群（加法で書く）、$S\subseteq G$、$\mathcal N$ を $V=-V$ を満たす集合からなる $0$ の近傍基とすると、$\operatorname{cl}S=\bigcap_{V\in\mathcal N}(S+V)$ である。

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

## L-0389 [非形式検証済み/未着手] deps=['L-0002', 'L-0013', 'L-0039', 'L-0047', 'L-0362', 'L-0385', 'L-0387'] 証明: ledger/proofs/L-0389.md
仮定: ['ほかの仮定はない（ZFC）。$A(E)$ が $M_3$ であることは仮定しない。']
$\mathbb N=\{0,1,2,\dots\}$、$\mathbb P=\mathbb N^{\mathbb N}$、$E:=C_k(\mathbb P,\mathbb R)$（コンパクト開位相）とし、$A(E)$ を、$E$ 上の自由 Abel 群に、標準写像を連続にする最も細かい群位相を入れたもの（L-0385 の $\tau_T$）とする。位相空間が $F_\sigma$-距離化可能とは、部分空間として距離化可能な閉集合（空集合を許す）の可算和で表されることをいう（[L-0265]）。$k_\omega$ 空間とは、コンパクト集合の増大列 $(K_n)$ の和で、全ての $K_n$ との共通部分が $K_n$ で閉である集合が閉になる空間をいう。このとき次が成り立つ。
(1) $E$ は $F_\sigma$-距離化可能でない。
(2) $A(E)$ は第一類空間で、Baire 空間でない。
(3) $A(E)$ は $F_\sigma$-距離化可能でない。
(4) $A(E)$ は $\sigma$-コンパクトでなく、$k_\omega$ 空間でもない。
(5) $A(E)$ はどの点でも第一可算でない。
(6) $A(E)$ は、有限個の $F_\sigma$-距離化可能空間と高々可算個の距離化可能空間の積に位相埋め込みできない。

## L-0269 [非形式検証済み/未着手] deps=['L-0039', 'L-0047', 'L-0151', 'L-0184', 'L-0268'] 証明: ledger/proofs/L-0269.md
仮定: ['$X=C_k(\\mathbb P,\\mathbb R)$ はコンパクト開位相を持つ。ほかの仮定はない（ZFC）。']
$\mathbb N=\{0,1,2,\dots\}$、$\mathbb P=\mathbb N^{\mathbb N}$、$X=C_k(\mathbb P,\mathbb R)$（コンパクト開位相、`[L-0047]`）とし、$A_H(X)$、$C_{\mathrm{CP}}(X)$ は `[L-0184]` の定義による。このとき次が成り立つ。
(1) 定数関数 $\mathbf 0$ は $X$ で単一 CP 開近傍基を持つ。すなわち、開集合からなる単一の閉包保存族 $\mathcal U$ で、全ての $U\in\mathcal U$ が $\mathbf 0$ を含み、$\mathbf 0$ の任意の開近傍がある $U\in\mathcal U$ を含むものが存在する。
(2) $C_{\mathrm{CP}}(X)=A_H(X)=X$ であり、`Proj.IsM1(X)` が成り立つ。

## L-0281 [非形式検証済み/未着手] deps=['L-0006', 'L-0151', 'L-0178', 'L-0179', 'L-0184', 'L-0188', 'L-0192', 'L-0280'] 証明: ledger/proofs/L-0281.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\\emptyset$ を許す）である。']
$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）とし、$A_H(X)$、$K_H(X)=X\setminus A_H(X)$、$C_{\mathrm{CP}}(X)$ は `[L-0188]`、述語 $I_X(\cdot)$ は `[L-0178]`、残余核 $R_X(X)=X\setminus\bigcup\{W\in\tau:I_X(W)\}$ は `[L-0179]` の定義による。このとき次が成り立つ。
(1) この $X$ について、次の 3 条件は互いに同値である：`Proj.IsM1(X)`（`SPEC.md` §2.4）；$C_{\mathrm{CP}}(X)=X$；$K_H(X)=\emptyset$。
(2) $R_X(X)=\operatorname{cl}_X(K_H(X))$。
（(1) は、与えられた $M_3$ 空間について 3 条件の真偽が一致することを述べるだけで、全ての $M_3$ 空間でこれらが成り立つかどうかは主張しない。$M_1$ 空間は `[L-0006]` より $M_3$ 空間なので、(1) から、$M_1$ 空間の全ての点は単一 CP 開近傍基を持つ。）

## X-0135 行き止まり
$\mathbb P=\mathbb N^{\mathbb N}$、$E=C_k(\mathbb P,\mathbb R)$（コンパクト開位相）とし、$A(E)$ を $E$ 上の自由 Abel 位相群とする。$\Delta_E$ を含む $E\times E$ の開集合の列 $W=(W_i)_{i\ge1}$ に対し、$W_i^{\pm}:=\{a-b:(a,b)\in W_i\cup W_i^{-1}\}$、$U(W):=\bigcup_n(W_1^{\pm}+\dots+W_n^{\pm})$ とおく。主張：$\Delta_E$ の任意の CP 開外開基 $\mathcal O$（$\Delta_E$ を含む開集合の閉包保存族で、$\Delta_E$ を含む任意の開集合がある元を含むもの）に対し、$\{U(W):W\in\mathcal O^{\mathbb N_{\ge1}}\}$ は $A(E)$ で CP である。【偽なのはこの全称の主張だけである。$A(E)$ が $M_1$ かどうかは未決着で、この反例は $A(E)$ が $M_1$ でないことの根拠にならない。$\mathcal O$ をうまく選べば CP になるかどうかも、何も示していない。】
反例/理由: $k_0\ne t$ を $\mathbb P$ の点、$\varphi\in E$ を $\varphi(k_0)=0$、$\varphi(t)=1$ とし、$d_0(z,z'):=|z(k_0)-z'(k_0)|$、$o$ を零関数とする。$A:=\{d_0<1\}$、$N:=\{d_0<\tfrac12\}$、$N_m:=\{d_0<2^{-m}\}$（$m\ge1$）。$i\ge1$ に対し $p_i:=(1+\tfrac1i)\mathbf 1+i\varphi$、$x_i:=\tfrac2i\mathbf 1$、$r:=10\cdot\mathbf 1$、$G_i:=\{z:|z(k_0)-p_i(k_0)|<\tfrac1{2i},\ |z(t)-p_i(t)|<\tfrac13\}$、$H:=\{z:|z(k_0)-10|<1\}$、$B_i:=N\cup(G_i\times H)$ とする。$\mathcal O_0:=\{A\}\cup\{B_i:i\ge1\}\cup\{N_m:m\ge1\}$ とし、$\mathcal O_1$ を $\Delta_E$ の任意の CP 開外開基、$\mathcal O:=\mathcal O_0\cup\mathcal O_1$ とする。$2^{-m_i}\le\tfrac1{8i}$ となる $m_i$ をとり、$W^{(i)}:=(A,B_i,N_{m_i+1},N_{m_i+2},\dots)\in\mathcal O^{\mathbb N_{\ge1}}$ とおく。部分族 $\{U(W^{(i)}):i\ge1\}$ の CP 性は、点 $o-r$（$o$ と $r$ は $E$ の点としての生成元）で壊れる。

## X-0045 行き止まり
$M_1$ 空間（特に非可分・非 $0$ 次元な $M_1$ 空間）$(X, \tau)$ の非空有限部分集合全体の Vietoris 超空間 $\operatorname{Fin}(X)$ の中に、`Proj.IsM3(Fin(X)) ∧ ¬Proj.IsM1(Fin(X))` を満たす反例空間が存在する（あるいは $\operatorname{Fin}(X)$ が $M_1$ 性・$M_3$ 性を保存しない）。
反例/理由: 反例は存在しない（任意の $M_1$ 空間 $X$ に対し $\operatorname{Fin}(X)$ は常に $M_1$ かつ $M_3$ であり、任意の $M_3$ 空間 $X$ に対し $\operatorname{Fin}(X)$ は常に $M_3$ である）。

