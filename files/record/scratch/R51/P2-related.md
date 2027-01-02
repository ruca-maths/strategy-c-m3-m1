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

## L-0401 [非形式検証済み/未着手] deps=[] 証明: ledger/proofs/L-0401.md
仮定: ['$X$ は集合（位相は使わない）', '$L\\ge0$ は有限で、$w$ は $L$ 個の差 $[a_i]-[b_i]$ の和である']
$X$ を集合とし、$X$ 上の自由 Abel 群の中で $w=\sum_{i=1}^{L}([a_i]-[b_i])=\sum_{v}c_v[v]$（$a_i,b_i\in X$、$[v]$ は $v\in X$ の生成元）とする。$\{a_i,b_i:i\le L\}$ と $\{v:c_v\ne0\}$ を含む有限集合を頂点集合、$a_i\to b_i$（番号 $i$）を辺とする有向多重グラフを考える。このとき次が成り立つ。
(a) 辺の向きを忘れた各連結成分 $C$ で $\sum_{v\in C}c_v=0$。
(b) $N:=\sum_{c_v>0}c_v$ とすると、どの2本も辺を共有しない有向の路（1本の路の中でも辺は重複しない。頂点の再訪は許す）が $N$ 本とれて、$c_v>0$ の各頂点 $v$ からちょうど $c_v$ 本が出て、$c_v<0$ の各頂点 $v$ にちょうど $|c_v|$ 本が着く。

## L-0402 [非形式検証済み/未着手] deps=['L-0002', 'L-0013', 'L-0025', 'L-0385', 'L-0401'] 証明: ledger/proofs/L-0402.md
仮定: ['$X$ は空でない $M_3$ 空間', '$d$ は 0 でない整数']
$X$ を空でない $M_3$ 空間（`SPEC.md` §2.6）とし、$A(X)$ を、$X$ 上の自由 Abel 群に、標準写像 $x\mapsto[x]$ を連続にする最も細かい群位相を入れたもの（L-0385 の $\tau_T$）とする。整数 $d\ne0$ に対し、$Y_{2,d}$ を、台が高々 2 点で係数和が $d$ である元全体に $A(X)$ の部分空間位相を入れた空間とする。$I:=\mathbb Z\setminus\{0,d\}$（離散）とし、$Q:I\times X\times X\to Y_{2,d}$ を $Q(m,x,y)=q_m(x,y):=m[x]+(d-m)[y]$ で定める。このとき次が成り立つ。
(1) $Q$ は商写像である。
(2) $Y'$ を、$I\times X\times X$ で各 $x\in X$ について $I\times\{(x,x)\}$ を1点に同一視した商空間とする。$(m,x,y)\mapsto(d-m,y,x)$ は $Y'$ の対合 $\sigma$（同相写像）を導き、$Q$ は同相写像 $Y'/\langle\sigma\rangle\to Y_{2,d}$ を導く。

## L-0404 [非形式検証済み/未着手] deps=['L-0002', 'L-0003', 'L-0005', 'L-0402', 'L-0403'] 証明: ledger/proofs/L-0404.md
仮定: ['$X$ は空でなく、$X\\times X$ は $M_3$ 空間', '$I$ は空でない離散空間', '(2) では $d\\ne0$']
$X$ を空でない位相空間で、$X\times X$ が $M_3$ 空間（`SPEC.md` §2.6）であるものとする。
(1) $I$ を空でない離散空間とし、$Y'$ を、$I\times X\times X$ で各 $x\in X$ について $I\times\{(x,x)\}$ を1点に同一視した商空間とする。このとき $Y'$ は $M_3$ 空間である。
(2) $A(X)$ を、$X$ 上の自由 Abel 群に、標準写像を連続にする最も細かい群位相を入れたものとし、$d\ne0$ を整数、$Y_{2,d}$ を、台が高々 2 点で係数和が $d$ の元全体（部分空間位相）とする。このとき $Y_{2,d}$ は $M_3$ 空間である。

## L-0407 [非形式検証済み/未着手] deps=['L-0047', 'L-0385'] 証明: ledger/proofs/L-0407.md
仮定: ['$E=C_k(\\mathbb N^{\\mathbb N},\\mathbb R)$', '$d\\ne0$、$n\\ge3$']
$\mathbb P=\mathbb N^{\mathbb N}$、$E:=C_k(\mathbb P,\mathbb R)$（コンパクト開位相）とし、$A(E)$ を、$E$ 上の自由 Abel 群に、標準写像を連続にする最も細かい群位相を入れたものとする。整数 $d\ne0$、$n\ge3$ に対し、$Y_{n,d}$ を、台が高々 $n$ 点で係数和が $d$ の元全体（部分空間位相）とする。$\mathcal I:=\{a\in\mathbb Z^n:\sum_ia_i=d\}$（離散）、$Q_n:\mathcal I\times E^n\to Y_{n,d}$、$Q_n(a,x):=\sum_ia_i[x_i]$ とする。このとき $Q_n$ は連続な全射であるが、商写像でない。

## L-0408 [非形式検証済み/未着手] deps=['L-0006', 'L-0047', 'L-0151', 'L-0269', 'L-0387', 'L-0388', 'L-0402', 'L-0404', 'L-0406'] 証明: ledger/proofs/L-0408.md
仮定: ['$E=C_k(\\mathbb N^{\\mathbb N},\\mathbb R)$']
$E:=C_k(\mathbb N^{\mathbb N},\mathbb R)$（コンパクト開位相）とし、$A(E)$ を、$E$ 上の自由 Abel 群に、標準写像を連続にする最も細かい群位相を入れたものとする。$S_{\le2}$ を台が高々 2 点の元全体、$\deg$ を係数和、$Y_{2,d}:=S_{\le2}\cap\deg^{-1}(d)$（部分空間位相）とする。このとき次が成り立つ。(1) 全ての $d\in\mathbb Z$ で $Y_{2,d}$ は $M_3$ 空間かつ $M_1$ 空間である。(2) $S_{\le2}$ は $M_3$ 空間かつ $M_1$ 空間である。

## L-0047 [非形式検証済み/未着手] deps=['L-0030', 'L-0039', 'L-0040'] 証明: ledger/proofs/L-0047.md
仮定: ['$\\mathbb{P} = \\mathbb{N}^{\\mathbb{N}}$ は離散空間 $\\mathbb{N}$ の可算直積空間であり、$C_k(\\mathbb{P}, \\mathbb{R})$ はコンパクト開位相 $\\tau_k$ を備える。']
$\mathbb{P} := \mathbb{N}^{\mathbb{N}}$（離散位相を持つ $\mathbb{N} = \{0, 1, 2, \dots\}$ の可算直積位相空間）、$\mathcal{K}(\mathbb{P})$ を $\mathbb{P}$ のコンパクト部分集合全体、$\mathcal{K}^*(\mathbb{P}) := \mathcal{K}(\mathbb{P}) \setminus \{\emptyset\}$、$\mathcal{O}^*(\mathbb{P})$ を $\mathbb{P}$ の非空な開かつ閉（clopen）部分集合全体とする。連続関数全体の集合 $C(\mathbb{P}, \mathbb{R})$ において、各 $f \in C(\mathbb{P}, \mathbb{R})$、$K \in \mathcal{K}(\mathbb{P})$、$\varepsilon > 0$ に対し $B(f; K, \varepsilon) := \{g \in C(\mathbb{P}, \mathbb{R}) : \forall x \in K,\ |g(x) - f(x)| < \varepsilon\}$ とおき、$\{B(f; K, \varepsilon) : K \in \mathcal{K}(\mathbb{P}),\ \varepsilon > 0\}$ を $f$ の基本開近傍系とする位相空間を $C_{\mathcal{K}(\mathbb{P})}(\mathbb{P}, \mathbb{R})$ と書く。また $C_k(\mathbb{P}, \mathbb{R})$ を $C(\mathbb{P}, \mathbb{R})$ にコンパクト開位相 $\tau_k$（準基 $\{W(K, U) : K \in \mathcal{K}(\mathbb{P}),\ U \subseteq \mathbb{R}\text{ 開}\}$、$W(K, U) := \{f \in C(\mathbb{P}, \mathbb{R}) : f(K) \subseteq U\}$）を入れた空間とし、$\mathbf{0} \in C(\mathbb{P}, \mathbb{R})$ を恒等的に $0$ をとる定数関数とする。また位相空間が非 $\sigma$-離散であるとは、可算個の離散部分空間の和として表せないことをいう。各 $K \in \mathcal{K}^*(\mathbb{P})$ に対し累積最大値列 $\tilde{b}_K(i) := \max_{0 \le j \le i} \max_{x \in K} x(j)$ により $\varphi(K) := \{y \in \mathbb{P} : \forall i \in \mathbb{N},\ y(i) \le \tilde{b}_K(i)\}$ とおくと、次が成り立つ：(1) $\varphi : \mathcal{K}^*(\mathbb{P}) \to \mathcal{K}^*(\mathbb{P})$ は well-defined（$K \subseteq \varphi(K) \in \mathcal{K}^*(\mathbb{P})$）であり、さらに有限木 $T_V$ から構成される非空有限集合値写像 $\Phi : \mathcal{O}^*(\mathbb{P}) \to \mathcal{K}^*(\mathbb{P})$ であって、すべての $V \in \mathcal{O}^*(\mathbb{P})$ で $\Phi(V) \subseteq V$ かつすべての $K \in \mathcal{K}^*(\mathbb{P})$ で $V \cap K \neq \emptyset \implies \varphi(K) \cap \Phi(V) \neq \emptyset$ を満たすものが存在する；(2) したがって $C_k(\mathbb{P}, \mathbb{R})$ は $C_{\mathcal{K}(\mathbb{P})}(\mathbb{P}, \mathbb{R})$ と位相が一致し、非可算・非 $\sigma$-離散・$\mathbf{0}$ において非第一可算な $T_3$ 空間であり、かつ $M_3$ 空間（`Proj.IsM3`）である。

## L-0030 [非形式検証済み/未着手] deps=[] 証明: ledger/proofs/L-0030.md
仮定: ['$\\mathbb{P} = \\mathbb{N}^{\\mathbb{N}}$ は離散空間 $\\mathbb{N}$ の可算直積位相を備え、$C_k(\\mathbb{P})$ は $C(\\mathbb{P}, \\mathbb{R})$ にコンパクト開位相 $\\tau_k$ を入れた空間である。']
$C_k(\mathbb{P})$ を連続関数 $f : \mathbb{P} \to \mathbb{R}$（$\mathbb{P} = \mathbb{N}^{\mathbb{N}}$）全体の集合 $C(\mathbb{P})$ にコンパクト開位相 $\tau_k$（準基 $\{W(K, U) : K \subseteq \mathbb{P}\text{ コンパクト},\ U \subseteq \mathbb{R}\text{ 開}\}$、ただし $W(K, U) = \{f \in C(\mathbb{P}) : f(K) \subseteq U\}$）を入れた空間とし、$B(K, \epsilon) := \{g \in C(\mathbb{P}) : \forall x \in K,\ |g(x)| < \epsilon\}$ とおく。このとき：(1) 任意の $f \in C(\mathbb{P})$ に対し $\{f + B(K, \epsilon) : K \in \mathcal{K}^*(\mathbb{P}),\ \epsilon > 0\}$（$\mathcal{K}^*(\mathbb{P})$ は $\mathbb{P}$ の非空コンパクト集合全体）は $f$ における $\tau_k$-開近傍基をなし、$C_k(\mathbb{P})$ は $T_1$ かつ正則（$T_3$）空間である；(2) 各 $s \in \mathbb{N}^{<\mathbb{N}}$ と $p, q \in \mathbb{Q}$（$p < q$）に対する $N(s, p, q) := \{f \in C(\mathbb{P}) : f([s]) \subseteq (p, q)\}$ の有限交わり全体 $\mathcal{N}$ は可算集合であり、$C_k(\mathbb{P})$ の $k$-ネットワーク（任意のコンパクト $\mathcal{F} \subseteq C_k(\mathbb{P})$ と開集合 $W \supseteq \mathcal{F}$ に対し有限個の $N_1, \dots, N_m \in \mathcal{N}$ で $\mathcal{F} \subseteq \bigcup_{j=1}^m N_j \subseteq W$）、特にネットワークをなし、また $\mathcal{F}_{\mathrm{net}} := \{\overline{N} : N \in \mathcal{N}\}$ は可算閉ネットワークをなす；(3) $C_k(\mathbb{P})$ は弧状連結であり、自明でない（$\emptyset$ と全体以外の）clopen 集合を持たない。

## L-0269 [非形式検証済み/未着手] deps=['L-0039', 'L-0047', 'L-0151', 'L-0184', 'L-0268'] 証明: ledger/proofs/L-0269.md
仮定: ['$X=C_k(\\mathbb P,\\mathbb R)$ はコンパクト開位相を持つ。ほかの仮定はない（ZFC）。']
$\mathbb N=\{0,1,2,\dots\}$、$\mathbb P=\mathbb N^{\mathbb N}$、$X=C_k(\mathbb P,\mathbb R)$（コンパクト開位相、`[L-0047]`）とし、$A_H(X)$、$C_{\mathrm{CP}}(X)$ は `[L-0184]` の定義による。このとき次が成り立つ。
(1) 定数関数 $\mathbf 0$ は $X$ で単一 CP 開近傍基を持つ。すなわち、開集合からなる単一の閉包保存族 $\mathcal U$ で、全ての $U\in\mathcal U$ が $\mathbf 0$ を含み、$\mathbf 0$ の任意の開近傍がある $U\in\mathcal U$ を含むものが存在する。
(2) $C_{\mathrm{CP}}(X)=A_H(X)=X$ であり、`Proj.IsM1(X)` が成り立つ。

## L-0012 [非形式検証済み/未着手] deps=[] 証明: ledger/proofs/L-0012.md
仮定: ['$(X, \\tau)$ は $M_3$ 空間である（SPEC.md §2.6 / Proj.IsM3）。']
位相空間 $(X, \tau)$ が $M_3$ 空間ならば、次が成り立つ：(a) 各閉集合 $F \subseteq X$ と各 $n \in \mathbb{N}$ に開集合 $G(F, n) \in \tau$ を対応させる写像 $G$ であって、(i) $F \subseteq G(F, n)$ かつ $G(F, n+1) \subseteq G(F, n)$、(ii) $F = \bigcap_{n \in \mathbb{N}} G(F, n) = \bigcap_{n \in \mathbb{N}} \overline{G(F, n)}$、(iii) 閉集合 $F_1 \subseteq F_2 \implies \forall n \in \mathbb{N},\ G(F_1, n) \subseteq G(F_2, n)$ を満たすものが存在する；(b) $(X, \tau)$ は $\sigma$-クッション対開基（$\sigma$-cushioned pair-base）を持つ。すなわち列 $\{\mathcal{P}_n\}_{n \in \mathbb{N}}$（各 $\mathcal{P}_n \subseteq \tau \times \tau$）が存在して、(i) すべての $(P_1, P_2) \in \bigcup_{n \in \mathbb{N}} \mathcal{P}_n$ で $P_1 \subseteq P_2$、(ii) 任意の $x \in U \in \tau$ に対し $x \in P_1 \subseteq P_2 \subseteq U$ となる $(P_1, P_2) \in \bigcup_{n \in \mathbb{N}} \mathcal{P}_n$ が存在、(iii) 各 $n \in \mathbb{N}$ と任意の部分族 $\mathcal{P}' \subseteq \mathcal{P}_n$ に対し $\overline{\bigcup_{(P_1, P_2) \in \mathcal{P}'} P_1} \subseteq \bigcup_{(P_1, P_2) \in \mathcal{P}'} P_2$ が成り立つ。

## L-0002 [非形式検証済み/形式検証済み] deps=[] 証明: ledger/proofs/L-0002.md
仮定: ['$(X, \\tau)$ は $M_3$ 空間である（SPEC.md §2.6 / Proj.IsM3）。']
任意の位相空間 $(X, \tau)$ が $M_3$ 空間（すなわち $T_1$ 空間であり、かつ各開集合 $U \in \tau$ に開集合列 $\{S(U, n)\}_{n \in \mathbb{N}} \in \tau^{\mathbb{N}}$ を対応させる写像 $S$ で、(i) $U = \bigcup_{n \in \mathbb{N}} S(U, n) = \bigcup_{n \in \mathbb{N}} \overline{S(U, n)}$、(ii) $U \subseteq V \implies \forall n \in \mathbb{N},\ S(U, n) \subseteq S(V, n)$ を満たすものが存在する）であるならば、$(X, \tau)$ は $T_3$ 空間（すなわち $T_1$ 空間かつ正則空間）である。

## L-0005 [非形式検証済み/形式検証済み] deps=[] 証明: ledger/proofs/L-0005.md
仮定: ['$(X, \\tau)$ は $M_3$ 空間である（SPEC.md §2.6 / Proj.IsM3）。', '$Y \\subseteq X$ は部分空間位相 $\\tau_Y = \\{U \\cap Y : U \\in \\tau\\}$ を備える任意の部分集合である。']
任意の位相空間 $(X, \tau)$ が $M_3$ 空間であり、$Y \subseteq X$ が任意の部分集合であるとき、部分空間 $(Y, \tau_Y)$（ここで $\tau_Y := \{U \cap Y : U \in \tau\}$）も $M_3$ 空間である。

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

## X-0135 行き止まり
$\mathbb P=\mathbb N^{\mathbb N}$、$E=C_k(\mathbb P,\mathbb R)$（コンパクト開位相）とし、$A(E)$ を $E$ 上の自由 Abel 位相群とする。$\Delta_E$ を含む $E\times E$ の開集合の列 $W=(W_i)_{i\ge1}$ に対し、$W_i^{\pm}:=\{a-b:(a,b)\in W_i\cup W_i^{-1}\}$、$U(W):=\bigcup_n(W_1^{\pm}+\dots+W_n^{\pm})$ とおく。主張：$\Delta_E$ の任意の CP 開外開基 $\mathcal O$（$\Delta_E$ を含む開集合の閉包保存族で、$\Delta_E$ を含む任意の開集合がある元を含むもの）に対し、$\{U(W):W\in\mathcal O^{\mathbb N_{\ge1}}\}$ は $A(E)$ で CP である。【偽なのはこの全称の主張だけである。$A(E)$ が $M_1$ かどうかは未決着で、この反例は $A(E)$ が $M_1$ でないことの根拠にならない。$\mathcal O$ をうまく選べば CP になるかどうかも、何も示していない。】
反例/理由: $k_0\ne t$ を $\mathbb P$ の点、$\varphi\in E$ を $\varphi(k_0)=0$、$\varphi(t)=1$ とし、$d_0(z,z'):=|z(k_0)-z'(k_0)|$、$o$ を零関数とする。$A:=\{d_0<1\}$、$N:=\{d_0<\tfrac12\}$、$N_m:=\{d_0<2^{-m}\}$（$m\ge1$）。$i\ge1$ に対し $p_i:=(1+\tfrac1i)\mathbf 1+i\varphi$、$x_i:=\tfrac2i\mathbf 1$、$r:=10\cdot\mathbf 1$、$G_i:=\{z:|z(k_0)-p_i(k_0)|<\tfrac1{2i},\ |z(t)-p_i(t)|<\tfrac13\}$、$H:=\{z:|z(k_0)-10|<1\}$、$B_i:=N\cup(G_i\times H)$ とする。$\mathcal O_0:=\{A\}\cup\{B_i:i\ge1\}\cup\{N_m:m\ge1\}$ とし、$\mathcal O_1$ を $\Delta_E$ の任意の CP 開外開基、$\mathcal O:=\mathcal O_0\cup\mathcal O_1$ とする。$2^{-m_i}\le\tfrac1{8i}$ となる $m_i$ をとり、$W^{(i)}:=(A,B_i,N_{m_i+1},N_{m_i+2},\dots)\in\mathcal O^{\mathbb N_{\ge1}}$ とおく。部分族 $\{U(W^{(i)}):i\ge1\}$ の CP 性は、点 $o-r$（$o$ と $r$ は $E$ の点としての生成元）で壊れる。

## X-0137 行き止まり
「$E=C_k(\mathbb N^{\mathbb N},\mathbb R)$、$d\ne0$、$n\ge3$ のとき、$A(E)$ の部分空間 $Y_{n,d}$（台が高々 $n$ 点、係数和 $d$）は、写像 $Q_n:\bigsqcup_{a}E^n\to Y_{n,d}$、$(a,x)\mapsto\sum a_i[x_i]$（$\sum a_i=d$）による商位相を持つ」は偽である。したがって $Y_{2,d}$ の商の記述（[L-0402]）は、この形のままでは $n\ge3$ に延びない。$Y_{n,d}$ が $M_1$ でないことや $M_3$ でないことは、これからは出ない。
反例/理由: $C_k=\{t:t(0)=k\}$、$M=|d|+1$、$h_{k,l}=d[l\cdot1_{C_k}]+M[k\mathbf 1]-M[(k+1/l)\mathbf 1]$（$k,l\ge1$）、$F=\{h_{k,l}\}$。$d[0]\notin F$ は $F$ の閉包に属するが、各シートで $Q_n^{-1}(F)$ は閉である。よって $Q_n^{-1}(Y_{n,d}\setminus F)$ は開なのに $Y_{n,d}\setminus F$ は開でない。

## X-0147 行き止まり
R34-P4 `[D-L1]`(1) の $Y_{3,1} = S_{\le 3} \cap \deg^{-1}(1)$ における Type 4・Type 5 の一意性の主張：「Type 4（$g = (m+r)[x_1] - r[x_2] + (1-m)[y]$, $m \ge 2, r \ge 1$, $x_1, x_2, y$ 相異なる）は $r \neq m-1$ なら一意、$r = m-1$ なら $(x_2, y)$ の入れ替えを除き一意」「Type 5（$g = m[x] + r[y_2] - (m+r-1)[y_1]$, $m, r \ge 2$, $x, y_1, y_2$ 相異なる）は $m \neq r$ なら一意、$m = r$ なら $(x, y_2)$ の入れ替えを除き一意」。
反例/理由: Type 4：$g = 4[x_1] - [x_2] - 2[y]$ は $(m, r, x_1, x_2, y) = (3, 1, x_1, x_2, y)$（$r = 1 \neq 2 = m - 1$）と $(2, 2, x_1, y, x_2)$ の 2 通りの表現を持つ（正しくは対合 $(m, r, x_2, y) \mapsto (r+1, m-1, y, x_2)$ を除き一意）。Type 5：$g = 2[x] + 3[y_2] - 4[y_1]$ は $(m, r, x, y_1, y_2) = (2, 3, x, y_1, y_2)$（$m = 2 \neq 3 = r$）と $(3, 2, y_2, y_1, x)$ の 2 通りの表現を持つ（正しくは対合 $(m, r, x, y_2) \mapsto (r, m, y_2, x)$ を除き一意）。

