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

## L-0408 [非形式検証済み/未着手] deps=['L-0006', 'L-0047', 'L-0151', 'L-0269', 'L-0387', 'L-0388', 'L-0402', 'L-0404', 'L-0406'] 証明: ledger/proofs/L-0408.md
仮定: ['$E=C_k(\\mathbb N^{\\mathbb N},\\mathbb R)$']
$E:=C_k(\mathbb N^{\mathbb N},\mathbb R)$（コンパクト開位相）とし、$A(E)$ を、$E$ 上の自由 Abel 群に、標準写像を連続にする最も細かい群位相を入れたものとする。$S_{\le2}$ を台が高々 2 点の元全体、$\deg$ を係数和、$Y_{2,d}:=S_{\le2}\cap\deg^{-1}(d)$（部分空間位相）とする。このとき次が成り立つ。(1) 全ての $d\in\mathbb Z$ で $Y_{2,d}$ は $M_3$ 空間かつ $M_1$ 空間である。(2) $S_{\le2}$ は $M_3$ 空間かつ $M_1$ 空間である。

## L-0417 [非形式検証済み/未着手] deps=['L-0047', 'L-0269'] 証明: ledger/proofs/L-0417.md
仮定: ['E = C_k(ℙ, ℝ)（コンパクト開位相）', 'ℋ, ℬ_k は [L-0269] による 0 の単一 CP 開近傍基と σ-CP 開基', '(3) では U ⊆ E 開、O_d ⊆ E^2 開かつ Δ_E ⊆ O_d']
$\mathbb{P} := \mathbb{N}^{\mathbb{N}}$、$E := C_k(\mathbb{P}, \mathbb{R})$（コンパクト開位相、`[L-0047]`）とする。`[L-0269]` により、$0 \in E$ の単一 CP 開近傍基 $\mathcal{H}$ と、`[L-0269]`(2) より $M_1$ 空間ゆえ $E$ の $\sigma$-CP 開基 $\mathcal{B} = \bigcup_{k \ge 1} \mathcal{B}_k$（各 $\mathcal{B}_k$ は CP）を固定する。$\{e_i\}_{i \ge 1}$ を $\mathbb{P}$ の最終的に $0$ になる列の全体の番号づけ（可算稠密集合）とし、$G_k := \{w \in E : \forall i \le k,\ |w(e_i)| < 1/k\}$（$k \ge 1$）とおく。各 $M \subseteq E$、$H \subseteq E$ に対し $\mathrm{box}(M, H) := \{(y, z) \in E^2 : y \in M,\ y - z \in H\}$ と書き、$\mathcal{C}_k := \{\mathrm{box}(M, H) : M \in \mathcal{B}_k,\ H \in \mathcal{H},\ H \subseteq G_k\}$、$\mathcal{C} := \bigcup_{k \ge 1} \mathcal{C}_k$ とおく。このとき次が成り立つ。(1) （箱族の CP 性）$\mathcal{M}, \mathcal{N}$ をそれぞれ位相空間 $X_1, X_2$ における点 $p_1 \in X_1, p_2 \in X_2$ で CP な集合族とする（すなわち $\mathcal{M}' \subseteq \mathcal{M}$ かつ $p_1 \in \overline{\bigcup \mathcal{M}'}$ ならある $M \in \mathcal{M}'$ で $p_1 \in \overline{M}$；$\mathcal{N}$ も同様）。このとき $\{M \times N : M \in \mathcal{M},\ N \in \mathcal{N}\}$ は $X_1 \times X_2$ において点 $(p_1, p_2)$ で CP である。(2) $\mathcal{C}$ は $E^2$ の開集合族で、(2a) $y_0 \neq z_0$ である全ての点 $(y_0, z_0) \in E^2$ で CP であり、(2b) $\Delta_E$ を含む任意の開集合 $O_1 \subseteq E^2$ に対し $\mathcal{A} \subseteq \mathcal{C}$ で $\Delta_E \subseteq \bigcup \mathcal{A} \subseteq O_1$ となるものがある。さらに $E^3$ の開集合族 $\mathcal{F}_3 := \{U' \times C \subseteq E^3 : \exists k \ge 1,\ U' \in \mathcal{B}_k,\ C = \mathrm{box}(M, H) \in \mathcal{C},\ H \subseteq G_k\}$ は、$y_0 \neq z_0$ である全ての点 $(x_0, y_0, z_0) \in E^3$ で CP である。(3) 開集合 $U \subseteq E$ と $\Delta_E$ を含む開集合 $O_d \subseteq E^2$ に対し、$\mathcal{P}(U, O_d) := \{U' \times C \in \mathcal{F}_3 : \exists k \ge 1,\ U' \in \mathcal{B}_k,\ C = \mathrm{box}(M, H) \in \mathcal{C},\ M \neq \emptyset,\ U' \subseteq U,\ H \subseteq G_k,\ U' + H \subseteq U,\ C \subseteq O_d\}$、$D(U, O_d) := \bigcup \mathcal{P}(U, O_d)$ とおく。このとき、(3a) $D(U, O_d)$ は $E^3$ の開集合であり、$\{(x, y, z) \in E^3 : x \in U,\ x + y - z \in U,\ (y, z) \in O_d\}$ に含まれる。(3b) 任意の $x_0 \in U$ に対し、$x_0$ を含む開集合 $U' \subseteq E$ と $\Delta_E$ を含む開集合 $A_0 \subseteq E^2$ が存在して $U' \times A_0 \subseteq D(U, O_d)$ が成り立つ。

## L-0423 [非形式検証済み/未着手] deps=['L-0421', 'L-0422', 'L-0002', 'L-0005', 'L-0025', 'L-0377'] 証明: ledger/proofs/L-0423.md
仮定: ['X は M_3 空間', 'X は、距離化可能な閉部分空間の可算和である空間の高々可算積に埋め込める']
位相空間は `Type 0` のものとする。(1) $X$ を $M_3$ 空間（`SPEC.md` §2.6、空を許す）とする。高々可算集合 $J$ と位相空間の族 $\{W_j\}_{j\in J}$ があり、各 $W_j$ は部分空間として距離化可能な閉集合の可算和（空集合を許す）で、$X$ は $\prod_{j\in J}W_j$ に位相埋め込みできるとする（パラコンパクト性も分離公理も $W_j$ に仮定しない）。このとき $X$ は $M_1$ 空間（`Proj.IsM1`）である。(2) [L-0069] の $\mu$-空間の定義の「$F_\sigma$-距離化可能」を「距離化可能な閉部分空間の可算和」と読むと、$M_3$ である $\mu$-空間は $M_1$ 空間で、$M_3$ である $\mu$-空間の任意の部分空間も $M_1$ 空間である。(3) 同じ読みの下で、命題 (T)「全ての $M_1$ 空間は $\mu$-空間である」を仮定すれば、全ての $M_3$ 空間は $M_1$ 空間である。（(T) の真偽は主張しない。）

## L-0425 [非形式検証済み/未着手] deps=['L-0002', 'L-0005', 'L-0188', 'L-0272', 'L-0281', 'L-0423'] 証明: ledger/proofs/L-0425.md
仮定: ['Y は M_3 空間（空を許す）', '(2) では部分空間 cl_Y K_H(Y) が型 𝔅']
位相空間は `Type 0` のものとする。$K_H(Z)$ は [L-0188] の定義による。「空間 $Z$ が型 $\mathfrak B$」とは、高々可算個の空間 $W_j$ があり、各 $W_j$ が部分空間として距離化可能な閉集合の可算和（空集合を許す。$W_j$ に分離公理は課さない）で、$Z$ が $\prod_jW_j$ に位相埋め込みできることをいう。$Y$ を $M_3$ 空間（`SPEC.md` §2.6、空を許す）とし、$K:=\operatorname{cl}_YK_H(Y)$ に部分空間位相を入れる。このとき次が成り立つ。(1) 部分空間 $K$ の空でない開集合 $V$ は、どれも $M_1$ 空間でなく、型 $\mathfrak B$ でもない。(2) $K$ が型 $\mathfrak B$ ならば、$K_H(Y)=\emptyset$ であり、$Y$ は $M_1$ 空間である。

## L-0281 [非形式検証済み/未着手] deps=['L-0006', 'L-0151', 'L-0178', 'L-0179', 'L-0184', 'L-0188', 'L-0192', 'L-0280'] 証明: ledger/proofs/L-0281.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\\emptyset$ を許す）である。']
$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）とし、$A_H(X)$、$K_H(X)=X\setminus A_H(X)$、$C_{\mathrm{CP}}(X)$ は `[L-0188]`、述語 $I_X(\cdot)$ は `[L-0178]`、残余核 $R_X(X)=X\setminus\bigcup\{W\in\tau:I_X(W)\}$ は `[L-0179]` の定義による。このとき次が成り立つ。
(1) この $X$ について、次の 3 条件は互いに同値である：`Proj.IsM1(X)`（`SPEC.md` §2.4）；$C_{\mathrm{CP}}(X)=X$；$K_H(X)=\emptyset$。
(2) $R_X(X)=\operatorname{cl}_X(K_H(X))$。
（(1) は、与えられた $M_3$ 空間について 3 条件の真偽が一致することを述べるだけで、全ての $M_3$ 空間でこれらが成り立つかどうかは主張しない。$M_1$ 空間は `[L-0006]` より $M_3$ 空間なので、(1) から、$M_1$ 空間の全ての点は単一 CP 開近傍基を持つ。）

## L-0286 [非形式検証済み/形式検証済み] deps=['L-0007', 'L-0188', 'L-0279'] 証明: ledger/proofs/L-0286.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）、$p\\in X$ である。', '(ii) では、$\\mathcal L$ の全ての元 $L$ が $p\\in\\operatorname{cl}L$ を満たす。']
$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）、$p\in X$ とし、$A_H(X)$ は `[L-0188]` の定義による。次の 2 条件は同値である。
(i) $p\in A_H(X)$。すなわち、開集合からなる単一の CP 族 $\mathcal W$ で、全ての $W\in\mathcal W$ が $p\in\operatorname{cl}W$ を満たし、$p$ の任意の開近傍がある $W\in\mathcal W$ を含むものが存在する。
(ii) 開集合の族 $\mathcal L=\bigcup_{n\in\mathbb N}\mathcal L_n$（各 $\mathcal L_n$ は単一の CP 族。空族を許す）で、全ての $L\in\mathcal L$ が $p\in\operatorname{cl}L$ を満たし、$p$ の任意の開近傍がある $L\in\mathcal L$ を含むものが存在する。
（(ii) から条件 $p\in\operatorname{cl}L$ を外してよいとは主張しない。）

## X-0135 行き止まり
$\mathbb P=\mathbb N^{\mathbb N}$、$E=C_k(\mathbb P,\mathbb R)$（コンパクト開位相）とし、$A(E)$ を $E$ 上の自由 Abel 位相群とする。$\Delta_E$ を含む $E\times E$ の開集合の列 $W=(W_i)_{i\ge1}$ に対し、$W_i^{\pm}:=\{a-b:(a,b)\in W_i\cup W_i^{-1}\}$、$U(W):=\bigcup_n(W_1^{\pm}+\dots+W_n^{\pm})$ とおく。主張：$\Delta_E$ の任意の CP 開外開基 $\mathcal O$（$\Delta_E$ を含む開集合の閉包保存族で、$\Delta_E$ を含む任意の開集合がある元を含むもの）に対し、$\{U(W):W\in\mathcal O^{\mathbb N_{\ge1}}\}$ は $A(E)$ で CP である。【偽なのはこの全称の主張だけである。$A(E)$ が $M_1$ かどうかは未決着で、この反例は $A(E)$ が $M_1$ でないことの根拠にならない。$\mathcal O$ をうまく選べば CP になるかどうかも、何も示していない。】
反例/理由: $k_0\ne t$ を $\mathbb P$ の点、$\varphi\in E$ を $\varphi(k_0)=0$、$\varphi(t)=1$ とし、$d_0(z,z'):=|z(k_0)-z'(k_0)|$、$o$ を零関数とする。$A:=\{d_0<1\}$、$N:=\{d_0<\tfrac12\}$、$N_m:=\{d_0<2^{-m}\}$（$m\ge1$）。$i\ge1$ に対し $p_i:=(1+\tfrac1i)\mathbf 1+i\varphi$、$x_i:=\tfrac2i\mathbf 1$、$r:=10\cdot\mathbf 1$、$G_i:=\{z:|z(k_0)-p_i(k_0)|<\tfrac1{2i},\ |z(t)-p_i(t)|<\tfrac13\}$、$H:=\{z:|z(k_0)-10|<1\}$、$B_i:=N\cup(G_i\times H)$ とする。$\mathcal O_0:=\{A\}\cup\{B_i:i\ge1\}\cup\{N_m:m\ge1\}$ とし、$\mathcal O_1$ を $\Delta_E$ の任意の CP 開外開基、$\mathcal O:=\mathcal O_0\cup\mathcal O_1$ とする。$2^{-m_i}\le\tfrac1{8i}$ となる $m_i$ をとり、$W^{(i)}:=(A,B_i,N_{m_i+1},N_{m_i+2},\dots)\in\mathcal O^{\mathbb N_{\ge1}}$ とおく。部分族 $\{U(W^{(i)}):i\ge1\}$ の CP 性は、点 $o-r$（$o$ と $r$ は $E$ の点としての生成元）で壊れる。

## X-0137 行き止まり
「$E=C_k(\mathbb N^{\mathbb N},\mathbb R)$、$d\ne0$、$n\ge3$ のとき、$A(E)$ の部分空間 $Y_{n,d}$（台が高々 $n$ 点、係数和 $d$）は、写像 $Q_n:\bigsqcup_{a}E^n\to Y_{n,d}$、$(a,x)\mapsto\sum a_i[x_i]$（$\sum a_i=d$）による商位相を持つ」は偽である。したがって $Y_{2,d}$ の商の記述（[L-0402]）は、この形のままでは $n\ge3$ に延びない。$Y_{n,d}$ が $M_1$ でないことや $M_3$ でないことは、これからは出ない。
反例/理由: $C_k=\{t:t(0)=k\}$、$M=|d|+1$、$h_{k,l}=d[l\cdot1_{C_k}]+M[k\mathbf 1]-M[(k+1/l)\mathbf 1]$（$k,l\ge1$）、$F=\{h_{k,l}\}$。$d[0]\notin F$ は $F$ の閉包に属するが、各シートで $Q_n^{-1}(F)$ は閉である。よって $Q_n^{-1}(Y_{n,d}\setminus F)$ は開なのに $Y_{n,d}\setminus F$ は開でない。

## X-0142 行き止まり
位相空間（さらに $\mathbb{R}$）上の単一の CP 開集合族 $\mathcal{M}$ に対し、自己交差族 $\{M_1 \cap M_2 : M_1, M_2 \in \mathcal{M}\}$ は常に CP である。
反例/理由: $\mathbb{R}$（標準位相）において $M_n := (-1, 0) \cup (\frac{1}{2n}, \frac{1}{n})$（$n \ge 1$）、$N := (0, 1)$、$\mathcal{M} := \{N\} \cup \{M_n : n \ge 1\}$。任意の部分族 $\mathcal{S} \subseteq \mathcal{M}$ の和の閉包は各元の閉包の和と一致するため $\mathcal{M}$ は CP であるが、$M_n \cap N = (\frac{1}{2n}, \frac{1}{n})$ の族は $0 \in \operatorname{cl}(\bigcup_{n \ge 1} (M_n \cap N)) \setminus \bigcup_{n \ge 1} \operatorname{cl}(M_n \cap N)$ となり CP でない（`[X-0008]` の単一 CP 族自己交差版）。

