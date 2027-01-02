## L-0039 [非形式検証済み/形式検証済み] deps=[] 証明: ledger/proofs/L-0039.md
仮定: ['$\\mathbb{P} = \\mathbb{N}^{\\mathbb{N}}$ は離散空間 $\\mathbb{N}$ の可算積位相空間である。']
$\mathbb{P} := \mathbb{N}^{\mathbb{N}}$ を離散位相を持つ $\mathbb{N} = \{0, 1, 2, \dots\}$ の可算直積空間とし、有限列集合 $\mathbb{N}^{<\mathbb{N}} := \bigcup_{n \in \mathbb{N}} \mathbb{N}^n$（長さ $0$ の空列を $\langle\rangle$ と記す）の各元 $s \in \mathbb{N}^{<\mathbb{N}}$（長さ $|s| \in \mathbb{N}$）に対し基本円筒集合を $[s] := \{x \in \mathbb{P} : \forall i < |s|,\ x(i) = s(i)\}$（とくに $[\langle\rangle] = \mathbb{P}$）とおく。各 $x \in \mathbb{P}$ と $m \in \mathbb{N}$ に対し $x|_m := (x(0), \dots, x(m-1)) \in \mathbb{N}^m$（$x|_0 := \langle\rangle$）とおく。このとき以下が成り立つ：(1) 各 $[s]$（$s \in \mathbb{N}^{<\mathbb{N}}$）は $\mathbb{P}$ の clopen（開かつ閉）集合であり、$\{[s] : s \in \mathbb{N}^{<\mathbb{N}}\}$ は $\mathbb{P}$ の可算開基をなす。また任意の $s, t \in \mathbb{N}^{<\mathbb{N}}$ に対し $[s] \cap [t] \neq \emptyset$ ならば $|s| \le |t| \implies [t] \subseteq [s]$ かつ $|t| \le |s| \implies [s] \subseteq [t]$ が成り立つ；(2)（clopen 分離定理）$\mathbb{P}$ の任意の閉集合 $F$ と開集合 $W$ が $F \subseteq W$ を満たすならば、clopen 集合 $V \subseteq \mathbb{P}$ が存在して $F \subseteq V \subseteq W$ が成り立つ；(3)（コンパクト性特徴付け）部分集合 $K \subseteq \mathbb{P}$ がコンパクトであることと、$K$ が $\mathbb{P}$ の閉集合かつある $b \in \mathbb{N}^{\mathbb{N}}$ が存在して $K \subseteq K_b := \prod_{i \in \mathbb{N}} \{0, \dots, b(i)\}$ となることは同値である。

## L-0047 [非形式検証済み/未着手] deps=['L-0030', 'L-0039', 'L-0040'] 証明: ledger/proofs/L-0047.md
仮定: ['$\\mathbb{P} = \\mathbb{N}^{\\mathbb{N}}$ は離散空間 $\\mathbb{N}$ の可算直積空間であり、$C_k(\\mathbb{P}, \\mathbb{R})$ はコンパクト開位相 $\\tau_k$ を備える。']
$\mathbb{P} := \mathbb{N}^{\mathbb{N}}$（離散位相を持つ $\mathbb{N} = \{0, 1, 2, \dots\}$ の可算直積位相空間）、$\mathcal{K}(\mathbb{P})$ を $\mathbb{P}$ のコンパクト部分集合全体、$\mathcal{K}^*(\mathbb{P}) := \mathcal{K}(\mathbb{P}) \setminus \{\emptyset\}$、$\mathcal{O}^*(\mathbb{P})$ を $\mathbb{P}$ の非空な開かつ閉（clopen）部分集合全体とする。連続関数全体の集合 $C(\mathbb{P}, \mathbb{R})$ において、各 $f \in C(\mathbb{P}, \mathbb{R})$、$K \in \mathcal{K}(\mathbb{P})$、$\varepsilon > 0$ に対し $B(f; K, \varepsilon) := \{g \in C(\mathbb{P}, \mathbb{R}) : \forall x \in K,\ |g(x) - f(x)| < \varepsilon\}$ とおき、$\{B(f; K, \varepsilon) : K \in \mathcal{K}(\mathbb{P}),\ \varepsilon > 0\}$ を $f$ の基本開近傍系とする位相空間を $C_{\mathcal{K}(\mathbb{P})}(\mathbb{P}, \mathbb{R})$ と書く。また $C_k(\mathbb{P}, \mathbb{R})$ を $C(\mathbb{P}, \mathbb{R})$ にコンパクト開位相 $\tau_k$（準基 $\{W(K, U) : K \in \mathcal{K}(\mathbb{P}),\ U \subseteq \mathbb{R}\text{ 開}\}$、$W(K, U) := \{f \in C(\mathbb{P}, \mathbb{R}) : f(K) \subseteq U\}$）を入れた空間とし、$\mathbf{0} \in C(\mathbb{P}, \mathbb{R})$ を恒等的に $0$ をとる定数関数とする。また位相空間が非 $\sigma$-離散であるとは、可算個の離散部分空間の和として表せないことをいう。各 $K \in \mathcal{K}^*(\mathbb{P})$ に対し累積最大値列 $\tilde{b}_K(i) := \max_{0 \le j \le i} \max_{x \in K} x(j)$ により $\varphi(K) := \{y \in \mathbb{P} : \forall i \in \mathbb{N},\ y(i) \le \tilde{b}_K(i)\}$ とおくと、次が成り立つ：(1) $\varphi : \mathcal{K}^*(\mathbb{P}) \to \mathcal{K}^*(\mathbb{P})$ は well-defined（$K \subseteq \varphi(K) \in \mathcal{K}^*(\mathbb{P})$）であり、さらに有限木 $T_V$ から構成される非空有限集合値写像 $\Phi : \mathcal{O}^*(\mathbb{P}) \to \mathcal{K}^*(\mathbb{P})$ であって、すべての $V \in \mathcal{O}^*(\mathbb{P})$ で $\Phi(V) \subseteq V$ かつすべての $K \in \mathcal{K}^*(\mathbb{P})$ で $V \cap K \neq \emptyset \implies \varphi(K) \cap \Phi(V) \neq \emptyset$ を満たすものが存在する；(2) したがって $C_k(\mathbb{P}, \mathbb{R})$ は $C_{\mathcal{K}(\mathbb{P})}(\mathbb{P}, \mathbb{R})$ と位相が一致し、非可算・非 $\sigma$-離散・$\mathbf{0}$ において非第一可算な $T_3$ 空間であり、かつ $M_3$ 空間（`Proj.IsM3`）である。

## L-0188 [非形式検証済み/形式検証済み] deps=['L-0004'] 証明: ledger/proofs/L-0188.md
仮定: ['$(X, \\tau)$ は $T_3$ 空間（`SPEC.md` §2.1、$X = \\emptyset$ を許す）である。', '$Y \\subseteq X$ は任意の部分集合であり、(1)(2) では $p \\in \\operatorname{int}_X(Y)$、(3) では $U \\in \\tau$ である。']
任意の位相空間 $(Z, \tau_Z)$ に対し、$A_H(Z) := \{a \in Z : \text{単一 CP 開族 } \mathcal{W}(a) \subseteq \tau_Z \text{ が存在し、} \forall W \in \mathcal{W}(a),\ a \in \operatorname{cl}_Z(W) \land \forall O \in \tau_Z,\ (a \in O \implies \exists W \in \mathcal{W}(a),\ W \subseteq O)\}$、$K_H(Z) := Z \setminus A_H(Z)$、$C_{\mathrm{CP}}(Z) := \{a \in Z : a \text{ は } Z \text{ で単一 CP 開近傍基を持つ}\}$、$E_{\neg\mathrm{CP}}(Z) := Z \setminus C_{\mathrm{CP}}(Z)$ と定める。いま $(X, \tau)$ を $T_3$ 空間（`SPEC.md` §2.1：$T_1$ かつ正則；$X = \emptyset$ を許す）、$Y \subseteq X$ を部分空間位相 $\tau_Y := \{O \cap Y : O \in \tau\}$ を備える任意の部分集合とし、点 $p \in \operatorname{int}_X(Y)$ とする。このとき次が成り立つ：
(1) $p \in A_H(X) \iff p \in A_H(Y)$（同値に $p \in K_H(X) \iff p \in K_H(Y)$）。
(2) $p \in C_{\mathrm{CP}}(X) \iff p \in C_{\mathrm{CP}}(Y)$（同値に $p \in E_{\neg\mathrm{CP}}(X) \iff p \in E_{\neg\mathrm{CP}}(Y)$）。
(3) とくに任意の開集合 $U \in \tau$（部分空間位相 $\tau_U$）に対して、$A_H(U) = A_H(X) \cap U$、$K_H(U) = K_H(X) \cap U$、$C_{\mathrm{CP}}(U) = C_{\mathrm{CP}}(X) \cap U$、および $E_{\neg\mathrm{CP}}(U) = E_{\neg\mathrm{CP}}(X) \cap U$ が成り立つ。

## L-0268 [非形式検証済み/未着手] deps=['L-0039', 'L-0047', 'L-0267'] 証明: ledger/proofs/L-0268.md
仮定: ['$X=C_k(\\mathbb P,\\mathbb R)$ はコンパクト開位相を持つ（`[L-0047]`(2) より $\\{B(f;K,\\varepsilon):K\\subseteq\\mathbb P\\text{ コンパクト},\\ \\varepsilon>0\\}$ が $f$ の基本近傍系をなす）。', '$b$ は非減少列 $\\mathbb B$ を動く。各 $D_s$ の番号づけは固定する。']
**記号。** $\mathbb N=\{0,1,2,\dots\}$、$\mathbb P=\mathbb N^{\mathbb N}$、$X=C_k(\mathbb P,\mathbb R)$、$B(f;K,\varepsilon)=\{g\in X:\forall x\in K,\ |g(x)-f(x)|<\varepsilon\}$（`[L-0047]`）。$\mathbb N^{<\mathbb N}$、$|s|$、$[s]$、$x|_n$、$K_b=\prod_i\{0,\dots,b(i)\}$ は `[L-0039]` の通り。$\langle\rangle$ は空列、$s^\frown j$ は連結、$s\subseteq t$ は「$s$ は $t$ の始切片」（等号を含む）。$z_s:=s^\frown0^\omega\in[s]$、$D:=\{z_s:s\in\mathbb N^{<\mathbb N}\}$、$D_s:=D\cap[s]$（可算無限集合）とし、各 $s$ に対し単射な番号づけ $D_s=\{y^s_0,y^s_1,\dots\}$ を固定する（どの番号づけでもよい）。$\theta_k:=2-2^{-k}$、$\eta_k:=2-2^{-(k+1)}$（$k\in\mathbb N$）とし、
$$L_s^k:=\{f\in X:\exists n,\ |f(y^s_n)|<\tfrac12\ \land\ \forall i<n,\ |f(y^s_i)|<\eta_k\}$$
とおく。$f\in X$ の状態 $\kappa_f:\mathbb N^{<\mathbb N}\to\mathbb N$ を、$\kappa_f(\langle\rangle)=0$、$f\in L_s^{\kappa_f(s)}$ のとき $\kappa_f(s^\frown j)=\kappa_f(s)+1$、それ以外のとき $\kappa_f(s^\frown j)=\kappa_f(s)$、で定める。$\mathbb B:=\{b\in\mathbb N^{\mathbb N}:\forall i,\ b(i)\le b(i+1)\}$、$b\in\mathbb B$ に対し $T_b:=\{s:\forall i<|s|,\ s(i)\le b(i)\}$ とし、$W_b$ を次の 2 条件を満たす $f\in X$ の全体とする。
(W1) $\forall s\in T_b,\ |f(z_s)|<\theta_{\kappa_f(s)}$。
(W2) $\forall x\in K_b,\ \exists n\in\mathbb N,\ |f(x)|<\theta_{\kappa_f(x|_n)}$。
**主張。** (1) 任意の $b\in\mathbb B$ に対し、$W_b$ は $X$ の開集合で、$B(\mathbf 0;K_b,1)\subseteq W_b\subseteq B(\mathbf 0;K_b,2)$。(2) $\{W_b:b\in\mathbb B\}$ は $X$ で単一の閉包保存（CP）族である。すなわち、すべての $\mathbb B'\subseteq\mathbb B$ で $\operatorname{cl}_X\bigcup_{b\in\mathbb B'}W_b=\bigcup_{b\in\mathbb B'}\operatorname{cl}_X(W_b)$。

## L-0281 [非形式検証済み/形式検証済み] deps=['L-0006', 'L-0151', 'L-0178', 'L-0179', 'L-0184', 'L-0188', 'L-0192', 'L-0280'] 証明: ledger/proofs/L-0281.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\\emptyset$ を許す）である。']
$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）とし、$A_H(X)$、$K_H(X)=X\setminus A_H(X)$、$C_{\mathrm{CP}}(X)$ は `[L-0188]`、述語 $I_X(\cdot)$ は `[L-0178]`、残余核 $R_X(X)=X\setminus\bigcup\{W\in\tau:I_X(W)\}$ は `[L-0179]` の定義による。このとき次が成り立つ。
(1) この $X$ について、次の 3 条件は互いに同値である：`Proj.IsM1(X)`（`SPEC.md` §2.4）；$C_{\mathrm{CP}}(X)=X$；$K_H(X)=\emptyset$。
(2) $R_X(X)=\operatorname{cl}_X(K_H(X))$。
（(1) は、与えられた $M_3$ 空間について 3 条件の真偽が一致することを述べるだけで、全ての $M_3$ 空間でこれらが成り立つかどうかは主張しない。$M_1$ 空間は `[L-0006]` より $M_3$ 空間なので、(1) から、$M_1$ 空間の全ての点は単一 CP 開近傍基を持つ。）

## L-0324 [非形式検証済み/未着手] deps=['L-0005', 'L-0062', 'L-0308', 'L-0323'] 証明: ledger/proofs/L-0324.md
仮定: ['$X$ は可分完備距離化可能', '$M$ は可分距離化可能']
$X$ を可分完備距離化可能な空間（$X=\emptyset$ を許す）、$M$ を可分距離化可能な空間（$M=\emptyset$ を許す。完備性は不要）とする。このときコンパクト開位相の $C_k(X,M)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）であり、その任意の部分空間も $M_3$ 空間である。

## L-0327 [非形式検証済み/未着手] deps=['L-0039', 'L-0062', 'L-0267'] 証明: ledger/proofs/L-0327.md
仮定: ['(M,d) は空でない可分距離空間', 'F は C_k(P,M) の任意の部分集合（閉でなくてよい）、p は F の点', '(a) では条件 (R_p)、(b) では M=R と条件 (S_p)']
**記号。** $\mathbb N=\{0,1,2,\dots\}$、$\mathbb P=\mathbb N^{\mathbb N}$、$(M,d)$ は空でない可分距離空間、$X:=C_k(\mathbb P,M)$（コンパクト開位相）。有限列 $s$ の長さを $|s|$、円筒を $[s]$、始切片を $x|_n$、「$s$ は $t$ の始切片（等号を含む）」を $s\subseteq t$ と書く。$z_s:=s^\frown0^\omega$、$D:=\{z_s:s\in\mathbb N^{<\mathbb N}\}$、$D_s:=D\cap[s]$。$p\in X$ と $f\in X$ に対し $u_f(x):=d(f(x),p(x))$、$\sup_\emptyset u_f:=0$。$\Theta>0$ に対する **$\Theta$ 閾値列**とは、$0<\lambda<\theta_0<\eta_0<\theta_1<\eta_1<\cdots<\Theta$、$\theta_k\to\Theta$ を満たす実数列をいい、$\Sigma:=\{\lambda\}\cup\{\theta_k,\eta_k:k\in\mathbb N\}$ とおく。

$F\subseteq X$（任意の部分集合）と $p\in F$ について、条件 $(R_p)$ を次で定める。ある $n_0$ があり、全ての $n\ge n_0$ に対し、$2^{-n}$ 閾値列、コンパクト集合 $A\subseteq\mathbb P$（空を許す）、$\tau>0$ があって次が成り立つ。$f\in F$ が $\sup_A u_f\le\tau$ を満たし、$C\subseteq\mathbb P$ がコンパクト、$J\subseteq\mathbb N^{<\mathbb N}$ が有限ならば、点 $p_s\in D_s\setminus C$（$s\in J$）が存在して、全ての有限集合 $Q\subseteq D$ と $\varepsilon>0$ に対し次の (1)–(4) を満たす $g\in F$ がある。(1) $C$ 上 $d(g,f)<\varepsilon$。(2) $s\in J$ で $u_g(p_s)<\lambda$。(3) $q\in Q$、$\sigma\in\Sigma$、$u_f(q)\le\sigma$ ならば $u_g(q)<\sigma$。(4) $\sup_A u_g<\tau$。

**主張。** (a) $(R_p)$ が成り立てば、$p$ は部分空間 $F$ で、開集合からなる単一の閉包保存（CP）開近傍基を持つ。
(b) $M=\mathbb R$ とし、$r\in(0,\infty]$ について次の $(S_p)$ が成り立てば $(R_p)$ が成り立つ。$(S_p)$：全ての $f\in F$、コンパクト集合 $C$、$C$ と交わらない clopen 集合 $U$（空を許す）、$\varepsilon>0$、有限集合 $Q\subseteq\mathbb P$ に対し、$g\in F$ で、$U$ 上 $g=p$、$C$ 上 $|g-f|<\varepsilon$、$\mathbb P$ 上 $|g-p|\le|f-p|$、かつ $q\in Q$、$0<|f(q)-p(q)|<r$ ならば $|g(q)-p(q)|<|f(q)-p(q)|$、となるものがある。

## L-0340 [非形式検証済み/未着手] deps=['L-0039', 'L-0062', 'L-0267'] 証明: ledger/proofs/L-0340.md
仮定: ['$(M,d)$ は空でない可分距離空間、$X=C_k(\\mathbb P,M)$', '$F\\subseteq X$ は任意の部分集合、$p\\in F$', '条件 $(R^G_p)$（点 $p_s$ は $Q,\\varepsilon$ より前に選ばれる）']
**記号。** $\mathbb N=\{0,1,2,\dots\}$、$\mathbb P=\mathbb N^{\mathbb N}$、$(M,d)$ は空でない可分距離空間、$X:=C_k(\mathbb P,M)$（コンパクト開位相）。有限列 $s$ の長さを $|s|$、円筒を $[s]$、$x\in\mathbb P$ の長さ $n$ の始切片を $x|_n$、「$s$ は $t$ の始切片（等号を含む）」を $s\subseteq t$ と書く。$z_s:=s^\frown0^\omega$、$D:=\{z_s:s\in\mathbb N^{<\mathbb N}\}$、$D_s:=D\cap[s]$。$p,f\in X$ に対し $u_f(x):=d(f(x),p(x))$。$\Theta>0$ に対する **$\Theta$ 閾値列**とは、$0<\lambda<\theta_0<\eta_0<\theta_1<\eta_1<\cdots<\Theta$、$\theta_k\to\Theta$ を満たす実数列をいい、$\Sigma:=\{\lambda\}\cup\{\theta_k,\eta_k:k\in\mathbb N\}$ とおく。閉包保存（CP）族とは、任意の部分族の和の閉包が各元の閉包の和に等しい族をいう。

$F\subseteq X$（任意の部分集合。閉でなくてよい）と $p\in F$ について、条件 $(R^G_p)$ を次で定める。ある $n_0$ があり、全ての $n\ge n_0$ に対し、$2^{-n}$ 閾値列と、$X$ の開集合 $G_n$、閉集合 $G'_n$ で $p\in G_n\subseteq G'_n$ を満たすものがあって、次が成り立つ。$f\in F\cap G'_n$、$C\subseteq\mathbb P$ がコンパクト、$J\subseteq\mathbb N^{<\mathbb N}$ が有限ならば、点 $p_s\in D_s\setminus C$（$s\in J$）が存在して、全ての有限集合 $Q\subseteq D$ と $\varepsilon>0$ に対し次を満たす $g\in F$ がある。(1) $C$ 上 $d(g,f)<\varepsilon$。(2) $s\in J$ で $u_g(p_s)<\lambda$。(3) $q\in Q$、$\sigma\in\Sigma$、$u_f(q)\le\sigma$ ならば $u_g(q)<\sigma$。(4') $g\in G_n$。

**主張。** $(R^G_p)$ が成り立てば、$p$ は部分空間 $F$ で、開集合からなる単一の CP 開近傍基（全ての元が $p$ を含み、$p$ の任意の開近傍がある元を含む CP 族）を持つ。

## L-0469 [非形式検証済み/未着手] deps=['L-0039', 'L-0062', 'L-0188', 'L-0340', 'L-0468'] 証明: ledger/proofs/L-0469.md
仮定: ['$R\\subseteq\\mathbb P\\times\\mathbb P$ は任意の関係', '条件 $(\\mathrm S_\\succeq)$']
$\mathbb P=\mathbb N^{\mathbb N}$、$E=C_k(\mathbb P,\mathbb R)$（コンパクト開位相）とし、$R\subseteq\mathbb P\times\mathbb P$ を任意の関係とする。$F_R:=\{f\in E:\forall(x,y)\in R,\ |f(x)|\ge|f(y)|\}$（部分空間位相）とし、$x\succeq y:\iff\forall f\in F_R,\ |f(x)|\ge|f(y)|$、$\uparrow A:=\{x:\exists a\in A,\ x\succeq a\}$、$\downarrow A:=\{y:\exists a\in A,\ a\succeq y\}$（$A\subseteq\mathbb P$）とおく。次の条件を仮定する。

$(\mathrm S_\succeq)$：空でないコンパクト集合 $K\subseteq\mathbb P$ が存在して、$\uparrow C'\cap\downarrow K=\emptyset$ を満たす任意のコンパクト集合 $C'\subseteq\mathbb P$ について、$\uparrow C'$ の $\mathbb P$ での内部は空である。

このとき、$M=\mathbb R$（通常の距離）、$F=F_R$、$p=\mathbf 0$、$n_0=0$ として [L-0340] の条件 $(R^G_{\mathbf 0})$ が成り立ち、$\mathbf 0$ は $F_R$ で単一の閉包保存（CP）開近傍基を持つ。すなわち $\mathbf 0\in C_{\mathrm{CP}}(F_R)$（[L-0188] の定義）である。（$\mathbf 0$ 以外の点と、$F_R$ が $M_1$ かどうかについては何も主張しない。）

## L-0470 [非形式検証済み/未着手] deps=['L-0039', 'L-0188', 'L-0468', 'L-0469'] 証明: ledger/proofs/L-0470.md
仮定: []
$\mathbb P=\mathbb N^{\mathbb N}$、$E=C_k(\mathbb P,\mathbb R)$（コンパクト開位相）とし、$h_A:\mathbb P\to\mathbb P$ を $h_A(x):=(x(0)+1,0,0,\dots)$ で定める。
(1) $h_A$ は連続で、$h_A\circ h_A\ne h_A$ であり、$\overline{h_A(\mathbb P)}$ はコンパクトでない。
(2) $R:=\{(x,h_A(x)):x\in\mathbb P\}$ は、$K=\{0^\omega\}$ として [L-0469] の条件 $(\mathrm S_\succeq)$ を満たす。
(3) 部分空間 $F_{h_A}:=\{f\in E:\forall x\in\mathbb P,\ |f(x)|\ge|f(h_A(x))|\}$ で、$\mathbf 0$ は単一の閉包保存（CP）開近傍基を持つ。すなわち $\mathbf 0\in C_{\mathrm{CP}}(F_{h_A})$（[L-0188] の定義）。

ここで $(\mathrm S_\succeq)$ は次の条件である。$x\succeq y:\iff\forall f\in F_{h_A},\ |f(x)|\ge|f(y)|$、$\uparrow A:=\{x:\exists a\in A,\ x\succeq a\}$、$\downarrow A:=\{y:\exists a\in A,\ a\succeq y\}$ とおくとき、$\uparrow C'\cap\downarrow K=\emptyset$ を満たす任意のコンパクト集合 $C'\subseteq\mathbb P$ について、$\uparrow C'$ の内部は空である。

## L-0481 [非形式検証済み/未着手] deps=['L-0184', 'L-0188', 'L-0281', 'L-0450', 'L-0476'] 証明: ledger/proofs/L-0481.md
仮定: ['(1) は任意の位相空間と高々可算な開近傍基を持つ点 $p$。(2) は可算ネットワークを持つ `Type 0` の $M_3$ 空間と全層高さ高々 1 の閉 $\\sigma$-CP 準基。', '選択公理（`Classical.choice`）を (2) で使用する。', '`[L-0397]` および `[L-0423]` には依存しない。']
1. 任意の位相空間 $(Y, \tau_Y)$（分離公理不要、$Y = \emptyset$ を許す）と任意の点 $p \in Y$ について、$p$ が高々可算な開近傍基 $\mathcal{U}$ を持つならば、$p$ は単一 CP 開近傍基を持つ（`[L-0188]` の記号で $p \in C_{\mathrm{CP}}(Y)$）。さらに $(Y, \tau_Y)$ が $M_3$ 空間ならば $p \in A_H(Y)$ である。
2. $(Y, \tau_Y)$ を可算ネットワークを持つ `Type 0` の $M_3$ 空間（$Y = \emptyset$ を許す）とし、閉集合からなる $\sigma$-CP 準基 $\mathcal{Q} = \bigcup_{n \in \mathbb{N}} \mathcal{Q}_n$（各 $\mathcal{Q}_n$ は閉集合からなる単一 CP 族、$\mathcal{Q}_n = \emptyset$ を許す）について、`[L-0450]` による各層の原子の半順序集合 $(P_n, \le_n)$（$P_n := Y / {\sim_{\mathcal{Q}_n}}$、$[x]_n \le_n [y]_n \iff \mathcal{Q}_n(y) \subseteq \mathcal{Q}_n(x)$、ただし $\mathcal{Q}_n(x) := \{Q \in \mathcal{Q}_n : x \in Q\}$）が全て高さ高々 1（すなわち任意の $n \in \mathbb{N}$ について $a <_n b$ となる $a, b \in P_n$ が存在しない）であるとする。各原子を $Y$ の部分集合（同値類）とみなした族 $\mathcal{B} := \bigcup_{n \in \mathbb{N}} P_n$ は $Y$ の高々可算な clopen 開基であり、$(Y, \tau_Y)$ は $M_1$ 空間（`Proj.IsM1(Y)`）である。

## L-0484 [非形式検証済み/未着手] deps=['L-0039', 'L-0062', 'L-0219', 'L-0281', 'L-0464', 'L-0466', 'L-0468', 'L-0478'] 証明: ledger/proofs/L-0484.md
仮定: ['選択公理（`Classical.choice`）を使用する。', '`[L-0397]` および `[L-0423]` には依存しない。']
$\mathbb{N} = \{0, 1, 2, \dots\}$、$\mathbb{P} := \mathbb{N}^{\mathbb{N}}$、$E := C_k(\mathbb{P}, \mathbb{R})$、$D := \{s^\frown 0^\omega : s \in \mathbb{N}^{<\mathbb{N}}\}$ とし、全単射 $n \mapsto t_n$（$\mathbb{N} \to T_{\mathrm{nz}}$、`[L-0478]`(4)）を固定する。各 $n \in \mathbb{N}$ に対し $x_n := 2^\frown t_n^\frown 0^\omega$、$y_n := 0^\frown 0^n{}^\frown 1^\frown 0^\omega$、$z_n := 1^\frown n^\frown 0^\omega$、$S_n := \{x_n, y_n, z_n\}$、$\mu_n : S_n \to \mathbb{R}$ を $\mu_n(x_n) := 1$、$\mu_n(y_n) := -1$、$\mu_n(z_n) := -1$（$\mathbb{P}$ 上へは $S_n$ 外 $0$ で拡張してもよい）、$L := \{f \in E : \forall n \in \mathbb{N},\ f(x_n) - f(y_n) - f(z_n) = 0\}$（部分空間位相）とおく。このとき次が成り立つ。
1. $(S_n)_{n \in \mathbb{N}}$ は $D$ の空でない有限部分集合の互いに素な列、$\mu_n$ は非零、全 $n$ で $|S_n| = 3$、$\operatorname{int}\operatorname{cl}(\bigcup_n S_n) \supseteq [2] \neq \emptyset$ であり、$L$ は線形独立な 3 元 $\mathbf{1}_{[0]\cup[2]}, \mathbf{1}_{[1]\cup[2]}, \mathbf{1}_{[3]} \in L$ を含む（とくに $L \neq \{\mathbf{0}\}$）。
2. 節 $s := \langle 2 \rangle$ は $L$ について剛でない（`[L-0464]` の意味）。
3. $L$ は `[L-0464]` の条件 $(\mathrm{S}_L)$ を満たさない（$s = \langle 2 \rangle$ で破れる）。
4. $R := \{(x, y) : \exists n \in \mathbb{N},\ x, y \in S_n\}$ に対し（`[L-0468]` の $\succeq, \uparrow, M_+$ をこの $R$ について $\succeq_R, \uparrow_R, M_+(R)$ と記す）$[2] \subseteq \uparrow_R \{0^\omega\}$ であり、$I_3 := \{n \in \mathbb{N} : |S_n| \ge 3\} = \mathbb{N}$ は無限、$F_3 := \bigcup_{n \in I_3} S_n$ はどのコンパクト集合にも含まれず、どの互いに素な clopen 分割 $\mathbb{P} = \bigsqcup_{j \in \mathbb{N}} U_j$（$\forall n \in \mathbb{N},\ \exists j \in \mathbb{N},\ S_n \subseteq U_j$）でも $0^\omega \in U_{j_0}$ なる片について $\{n \in I_3 : S_n \subseteq U_{j_0}\}$ は無限であり、かつ $\bigcup_{S_n \subseteq U_{j_0}} S_n$ は全疎でない。
5. それでもなお `Proj.IsM1(L)` かつ $C_{\mathrm{CP}}(L) = L$（とくに $\mathbf{0} \in C_{\mathrm{CP}}(L)$）である。

## L-0514 [非形式検証済み/未着手] deps=['L-0048', 'L-0188', 'L-0281', 'L-0507', 'L-0513'] 証明: ledger/proofs/L-0514.md
仮定: ['`Classical.choice`（`[L-0507]`(c) の全単射番号づけ $d_i, y_i^s$ の選択、および `[L-0513]` の選択）']
$\mathbb{N} := \{0, 1, 2, \dots\}$、$\mathbb{P} := \mathbb{N}^{\mathbb{N}}$（離散位相を持つ $\mathbb{N}$ の可算直積位相空間）、$\mathcal{K}(\mathbb{P})$ を $\mathbb{P}$ のコンパクト部分集合全体、$\mathcal{I}_{\mathrm{ctbl}}(\mathbb{P}) := \{K \in \mathcal{K}(\mathbb{P}) : K\text{ は高々可算}\}$ とし、`[L-0048]` の空間 $Z_{\mathbb{P}} := C_{\mathcal{I}_{\mathrm{ctbl}}}(\mathbb{P}, \mathbb{R})$（台集合 $C(\mathbb{P}, \mathbb{R})$、基本開近傍 $B(f; K, \varepsilon) := \{g \in C(\mathbb{P}, \mathbb{R}) : \forall x \in K,\ |g(x) - f(x)| < \varepsilon\}$、$K \in \mathcal{I}_{\mathrm{ctbl}}(\mathbb{P}), \varepsilon > 0$）を考える。このとき、$C_{\mathrm{CP}}(Z_{\mathbb{P}}) = Z_{\mathbb{P}}$（`[L-0188]` の定義：すべての点が単一 CP 開近傍基を持つこと）および `Proj.IsM1(Z_ℙ)`（`SPEC.md` §2.4）が ZFC 無条件に成り立つ。したがって $Z_{\mathbb{P}}$ は `Proj.IsM3` かつ `Proj.IsM1` な非可算・非 $\sigma$-離散・全点非第一可算の $T_3$ 空間である。

## L-0534 [非形式検証済み/未着手] deps=['L-0039', 'L-0040', 'L-0188', 'L-0515', 'L-0520', 'L-0533'] 証明: ledger/proofs/L-0534.md
仮定: ['$\\mathbb{P} = \\mathbb{N}^{\\mathbb{N}}$ は離散空間 $\\mathbb{N}$ の可算直積位相空間である。', '同ラウンド前提 `[L-0533]` を使用する。']
$\mathbb{N} := \{0, 1, 2, \dots\}$、$\mathbb{P} := \mathbb{N}^{\mathbb{N}}$（離散空間 $\mathbb{N}$ の可算直積位相空間）、$\mathbb{N}^{<\mathbb{N}} := \bigcup_{n \in \mathbb{N}} \mathbb{N}^n$、$\mathcal{K}(\mathbb{P})$ を $\mathbb{P}$ のコンパクト部分集合全体、$Q_0 := \{s^\frown 0^\omega : s \in \mathbb{N}^{<\mathbb{N}}\}$、$Q_1 := \{s^\frown 1^\omega : s \in \mathbb{N}^{<\mathbb{N}}\}$、$Q_{\mathrm{all}} := \{s^\frown c^\omega : s \in \mathbb{N}^{<\mathbb{N}},\ c \in \mathbb{N}\}$、$\mathcal{K}_{\mathrm{fin}, Q_0} := \{K \in \mathcal{K}(\mathbb{P}) : K \cap Q_0\text{ は有限}\}$、$\mathcal{K}_{\mathrm{fin}, Q_{\mathrm{all}}} := \{K \in \mathcal{K}(\mathbb{P}) : K \cap Q_{\mathrm{all}}\text{ は有限}\}$ とおく。任意の $\beta \in \mathbb{P}$ に対し、各 $x \in \mathbb{P}$ と $i \in \mathbb{N}$ について
$$(h_\beta(x))(i) := \begin{cases} \beta(i) & (x(i) = 0), \\ 0 & (x(i) = \beta(i)), \\ x(i) & (x(i) \neq 0 \land x(i) \neq \beta(i)) \end{cases}$$
と定め（$\beta(i) = 0 \land x(i) = 0$ のときは $0$ で整合）、$(\beta|_{[m, \infty)})(k) := \beta(m + k)$（$m, k \in \mathbb{N}$）、$\widetilde{Q}_\beta := \{s^\frown (\beta|_{[|s|, \infty)}) : s \in \mathbb{N}^{<\mathbb{N}}\}$、および各 $L \subseteq \mathbb{P}$ に対し $\varphi_\beta^{\mathrm{conj}}(L) := h_\beta(\varphi(h_\beta(L)))$（$\varphi$ は `[L-0515]` の定義）とおく。このとき次が成り立つ。
1. 任意の $\beta \in \mathbb{P}$ に対し、$h_\beta : \mathbb{P} \to \mathbb{P}$ は対合（$h_\beta \circ h_\beta = \mathrm{id}_{\mathbb{P}}$）をなす自己同相写像であり、$h_\beta(Q_0) = \widetilde{Q}_\beta$ を満たす。また任意の $K \in \mathcal{K}(\mathbb{P})$ に対し $K \subseteq \varphi_\beta^{\mathrm{conj}}(K) \subseteq K \cup \widetilde{Q}_\beta$ かつ $\varphi_\beta^{\mathrm{conj}}(K) \in \mathcal{K}(\mathbb{P})$。さらに `[L-0040]` の (a)(b)(c) を満たす任意のコンパクトイデアル $\mathcal{K} \subseteq \mathcal{K}(\mathbb{P})$ が $\forall K \in \mathcal{K},\ \varphi_\beta^{\mathrm{conj}}(K) \in \mathcal{K}$ を満たすならば、$C_{\mathcal{K}}(\mathbb{P}, \mathbb{R})$ は ZFC で `Proj.IsM3 ∧ Proj.IsM1 ∧ C_CP = C_𝒦(ℙ, ℝ)` を満たす（$C_{\mathrm{CP}}$ は `[L-0188]` の定義）。
2. $\beta = 1^\omega$ のとき $\widetilde{Q}_{1^\omega} = Q_1$ であり、$\mathcal{K}_{\mathrm{fin}, Q_0}$ は $\varphi_{1^\omega}^{\mathrm{conj}}$-閉である。したがって $Z_{\mathrm{fin}, Q_0} := C_{\mathcal{K}_{\mathrm{fin}, Q_0}}(\mathbb{P}, \mathbb{R})$ は ZFC で `Proj.IsM3 ∧ Proj.IsM1 ∧ C_CP(Z_{fin, Q_0}) = Z_{fin, Q_0}` を満たす。
3. $\beta = \alpha$（$\alpha(i) := i \bmod 2$）のとき $\widetilde{Q}_\alpha \cap Q_{\mathrm{all}} = \emptyset$ であり、$\mathcal{K}_{\mathrm{fin}, Q_{\mathrm{all}}}$ は $\varphi_\alpha^{\mathrm{conj}}$-閉である。したがって $Z_{\mathrm{fin}, Q_{\mathrm{all}}} := C_{\mathcal{K}_{\mathrm{fin}, Q_{\mathrm{all}}}}(\mathbb{P}, \mathbb{R})$ は ZFC で `Proj.IsM3 ∧ Proj.IsM1 ∧ C_CP(Z_{fin, Q_all}) = Z_{fin, Q_all}` を満たす。

## L-0536 [非形式検証済み/未着手] deps=['L-0039', 'L-0040', 'L-0045', 'L-0188', 'L-0281', 'L-0515', 'L-0519', 'L-0533', 'L-0535'] 証明: ledger/proofs/L-0536.md
仮定: ['$S \\subseteq \\mathbb{P}$ は任意の部分集合（$S = \\emptyset$ および $S = \\mathbb{P}$ を許す）。', '同ラウンド前提 `[L-0533]`, `[L-0535]` および `Classical.choice` を使用する。']
$\mathbb{N} := \{0, 1, 2, \dots\}$、$\mathbb{P} := \mathbb{N}^{\mathbb{N}}$（離散空間 $\mathbb{N}$ の可算直積位相空間）、$\mathbb{N}^{<\mathbb{N}} := \bigcup_{n \in \mathbb{N}} \mathbb{N}^n$、$\mathcal{K}(\mathbb{P})$ を $\mathbb{P}$ のコンパクト部分集合全体、$Q_0 := \{s^\frown 0^\omega : s \in \mathbb{N}^{<\mathbb{N}}\}$ とおく。$S \subseteq \mathbb{P}$ を任意の部分集合とし、$\mathcal{K}_{\mathrm{fin}, S} := \{K \in \mathcal{K}(\mathbb{P}) : K \cap S\text{ は有限}\}$ および $\mathcal{K}_{\mathrm{ctbl}, S} := \{K \in \mathcal{K}(\mathbb{P}) : K \cap S\text{ は高々可算}\}$ とおく。このとき両者はともに `[L-0040]` の (a)(b)(c) を満たすコンパクトイデアルであり、ZFC で次が成り立つ。
1. （$\mathcal{K}_{\mathrm{fin}, S}$ の完全二分定理）
   - (1a) $\mathbb{P} \setminus S$ が $\mathbb{P}$ において稠密ならば、自己同相写像 $h : \mathbb{P} \to \mathbb{P}$ が存在して $h(Q_0) \subseteq \mathbb{P} \setminus S$ となり、$\mathcal{K}_{\mathrm{fin}, S}$ は $\varphi_h := h \circ \varphi \circ h^{-1}$（$\varphi$ は `[L-0515]` の定義）で閉じ、したがって $C_{\mathcal{K}_{\mathrm{fin}, S}}(\mathbb{P}, \mathbb{R})$ は `Proj.IsM3 ∧ Proj.IsM1 ∧ C_CP = C_{𝒦_{fin, S}}(ℙ, ℝ)`（$C_{\mathrm{CP}}$ は `[L-0188]` の定義）を満たす。
   - (1b) $\mathbb{P} \setminus S$ が $\mathbb{P}$ において稠密でないならば、ある $s_0 \in \mathbb{N}^{<\mathbb{N}}$ で $[s_0] \subseteq S$ となり、$C_{\mathcal{K}_{\mathrm{fin}, S}}(\mathbb{P}, \mathbb{R})$ は `¬Proj.IsM3` を満たす。
2. （$\mathcal{K}_{\mathrm{ctbl}, S}$ の無条件除外）いかなる $S \subseteq \mathbb{P}$ に対しても（稠密性仮定なしで）、$\mathcal{K}_{\mathrm{ctbl}, S}$ は `[L-0515]` の $\varphi$ で閉じ、したがって $C_{\mathcal{K}_{\mathrm{ctbl}, S}}(\mathbb{P}, \mathbb{R})$ は `Proj.IsM3 ∧ Proj.IsM1 ∧ C_CP = C_{𝒦_{ctbl, S}}(ℙ, ℝ)` を満たす。

## L-0555 [非形式検証済み/未着手] deps=['L-0006', 'L-0188', 'L-0281', 'L-0471', 'L-0529', 'L-0553', 'L-0554'] 証明: ledger/proofs/L-0555.md
仮定: ['(X, τ_X), I, Φ, 𝒥 は [L-0553] の 6 条件 (I1)〜(I4)・(P1)・(P2) を満たす。', '強形 𝒮 の定義は [L-0529]、Ψ_sep^∞ の定義は [L-0471]（[L-0529](2) の [L-0397] 依存部分は不使用）。', "Classical.choice（ステップ 1・2・3 での U, N', A, B_0, N_0, B の抽出および排中律 Classical.em）。"]
(X, τ_X) を Type 0 の位相空間（X = ∅ を許す）、I : Type 0（I = ∅ を許す）、Φ : τ_X → 𝒫(I)、𝒥 ⊆ 𝒫(I) が [L-0553] の 6 条件 (I1)〜(I4)・(P1)・(P2) を満たすとし、Z := Z_Φ(X, I, Φ, 𝒥) = ((X × {0}) ∪ (I × {1}), τ_Z)、W_Φ(U, N) := (U × {0}) ∪ ((Φ(U) ∖ N) × {1})、𝒥̂_Φ := {E ⊆ I : ∀ x ∈ X, ∃ U ∈ τ_X, (x ∈ U ∧ Φ(U) ∩ E ∈ 𝒥)} とおく。また A_H, K_H, C_CP は [L-0188] の定義、強形 𝒮 := (∃ (Y, τ_Y) : Type 0, Proj.IsM3(Y) ∧ cl_Y(Iso(Y)) = Y ∧ A_H(Y) ⊊ Y ∧ ∀ p ∈ K_H(Y), ∀ E ⊆ A_H(Y), ¬(p ∈ cl_Y(E) ⊆ E ∪ {p}))（[L-0529]）、Ψ_sep^∞ := (∀ (Y, τ_Y) : Type 0, Proj.IsM3(Y) ∧ Iso(Y) が可算無限かつ Y で稠密 ⇒ Proj.IsM1(Y))（[L-0471]）とする。このとき次が成り立つ：(1)（基本近傍の閉包公式）任意の B ∈ τ_X と任意の N ∈ 𝒥̂_Φ に対して、cl_Z(W_Φ(B, N)) ∩ (X × {0}) = cl_X(B) × {0}。(2)（単一 CP 開族の持ち上げ）𝒜 ⊆ τ_X が (X, τ_X) の単一 CP 開族（任意の部分族の和の閉包が各元の閉包の和に等しい族）であるならば、𝒜̃ := {W_Φ(B, N) : B ∈ 𝒜, N ∈ 𝒥̂_Φ} は (Z, τ_Z) の単一 CP 開族である。(3)（各点包含）I × {1} ⊆ C_CP(Z) ⊆ A_H(Z)、A_H(X) × {0} ⊆ A_H(Z)（同値に K_H(Z) ⊆ K_H(X) × {0}）、および C_CP(X) × {0} ⊆ C_CP(Z) が成り立つ。(4)（M_1 基底除外定理）Proj.IsM3(Z) かつ Proj.IsM3(X) かつ K_H(X) = ∅（とくに Proj.IsM3(Z) ∧ Proj.IsM1(X)）であるならば、Proj.IsM1(Z) ∧ K_H(Z) = ∅ ∧ A_H(Z) = Z が成り立つ（したがって Z は強形 𝒮 の実例でも ¬Ψ_sep^∞ の実例でもない）。(5)（対偶）もし Proj.IsM3(Z) ∧ K_H(Z) ≠ ∅（とくに Z が強形 𝒮 の実例）ならば、Proj.IsM3(X) ∧ K_H(X) ≠ ∅ ∧ ¬Proj.IsM1(X) が成り立つ。

## L-0556 [非形式検証済み/未着手] deps=['L-0006', 'L-0188', 'L-0281', 'L-0553', 'L-0555'] 証明: ledger/proofs/L-0556.md
仮定: ['(X, τ_X) は Type 0 の正則空間（T_1 不要、X = ∅ を許す）、I : Type 0（I = ∅ を許す）。', 'Φ : τ_X → 𝒫(I) は (P1) を満たし、各 𝒥_x は (J1)〜(J5)・(P2-x) を満たす。', "Classical.em（ステップ 2 での x' ∈ U_0 ∨ x' ∉ U_0 の場合分け；Lean では Classical.choice から導出される。ステップ 1〜2 の U, V, U_0, U_1 の取得は ∃ 除去のみで選択公理は不要）。"]
(X, τ_X) を Type 0 の正則空間（SPEC.md §2.1：T_1 は仮定せず、任意の x ∈ X と任意の W ∈ τ_X（x ∈ W）に対し x ∈ U ⊆ cl_X(U) ⊆ W なる U ∈ τ_X が存在すること；X = ∅ を許す）、I : Type 0（I = ∅ を許す）、Φ : τ_X → 𝒫(I) を単調写像（[L-0553] の (P1)）とし、各 x ∈ X に対して集合族 𝒥_x ⊆ 𝒫(I) が次の 6 条件を満たすとする：(J1) ∅ ∈ 𝒥_x；(J2) ∀ A, B ⊆ I, (A ⊆ B ∧ B ∈ 𝒥_x ⇒ A ∈ 𝒥_x)；(J3) ∀ A, B ∈ 𝒥_x, A ∪ B ∈ 𝒥_x；(J4) ∀ U ∈ τ_X, (x ∈ U ⇒ Φ(U) ∉ 𝒥_x)；(J5) 局所整合性：∀ N ∈ 𝒥_x, ∃ U_0 ∈ τ_X, (x ∈ U_0 ∧ ∀ x' ∈ U_0, ∃ V ∈ τ_X, (x' ∈ V ∧ Φ(V) ∩ N ∈ 𝒥_{x'}))；(P2-x) ∀ U_1, U_2 ∈ τ_X, (U_1 ∩ U_2 = ∅ ⇒ Φ(U_1) ∩ Φ(U_2) ∈ 𝒥_x)。Z := (X × {0}) ∪ (I × {1}) ∈ Type 0 と W_Φ(U, N) := (U × {0}) ∪ ((Φ(U) ∖ N) × {1}) は [L-0553] の通りとし、τ_pt := {O ⊆ Z : ∀ (x, 0) ∈ O, ∃ U ∈ τ_X, ∃ N ∈ 𝒥_x, (x ∈ U ∧ W_Φ(U, N) ⊆ O)}、𝒥_glob := {E ⊆ I : ∀ x ∈ X, ∃ U ∈ τ_X, (x ∈ U ∧ Φ(U) ∩ E ∈ 𝒥_x)} と定める。このとき次が成り立つ：(a) 𝒥_glob は [L-0553] の (I1)〜(I4)・(P1)・(P2) を満たし、かつ (𝒥_glob)̂_Φ = 𝒥_glob。(b) τ_pt = τ_Φ(X, I, Φ, 𝒥_glob)（したがって [L-0553](c) より τ_pt は Z 上の位相をなし、[L-0553] と [L-0555] がそのまま適用できる）。(c) とくに Z_pt := (Z, τ_pt) が Proj.IsM3(Z_pt) かつ Proj.IsM1(X) を満たすならば、Proj.IsM1(Z_pt) ∧ K_H(Z_pt) = ∅ ∧ A_H(Z_pt) = Z である（A_H, K_H は [L-0188] の定義）。

## L-0559 [非形式検証済み/未着手] deps=['L-0002', 'L-0005', 'L-0184', 'L-0188', 'L-0232', 'L-0236', 'L-0265', 'L-0266', 'L-0281', 'L-0432', 'L-0433', 'L-0436', 'L-0558'] 証明: ledger/proofs/L-0559.md
仮定: ['クラス $\\mathcal{E}$ は主張文 (e1)〜(e7) の定義の通り（WAP は `[L-0432]`、逐次・Fréchet–Urysohn・$k$-空間は `[L-0433]`、可算コンパクト・擬コンパクトは `[L-0558]`）。', '(2) では $(C, \\tau_C)$ は Type 0 の $M_3$ 空間で $K_H(C) \\neq \\emptyset$。', '(3) では $(L, \\tau_L)$ は空でない Type 0 の $M_3$ 空間で $A_H(L) = \\emptyset$。', '`Classical.choice` および `[標準: 距離空間の開球族は可算開近傍基]`。なお `(3c)` の `[L-0265]`(2) は台帳上で推移的に Nagata–Smirnov の距離化定理および A. H. Stone の定理に依存する（前提つき合格）。また `(2a)` の `[L-0436]`(2) は台帳上で `[L-0397]`（形式検証済み）および `[L-0435]` に依存する。']
位相空間 $(Z, \tau_Z)$ がクラス **$\mathcal{E}$** に属するとは、次の (e1)〜(e7) のうち少なくとも 1 つを満たすことをいう：
- (e1) WAP（`[L-0432]` の定義）；
- (e2) 逐次空間（`[L-0433]`(a) の定義）；
- (e3) Fréchet–Urysohn 空間（`[L-0433]`(b) の定義）；
- (e4) $k$-空間（`[L-0433]`(c) の定義；`[L-0558]`(1)(2) よりコンパクト Hausdorff・局所コンパクト Hausdorff・Čech 完備空間をすべて含む）；
- (e5) 第一可算；
- (e6) 距離化可能；
- (e7) 可算コンパクト、または擬コンパクト（定義は `[L-0558]` の通り）。
また $K_H(Z), A_H(Z), C_{\mathrm{CP}}(Z)$ は `[L-0188]` の定義（`[L-0184]` と一致）、`Proj.IsM3`・`Proj.IsM1` は `SPEC.md` §2.6・§2.4 とする。このとき次が成り立つ：
1. （閉部分空間への遺伝）(e1), (e2), (e3), (e4), (e5), (e6), および (e7) の可算コンパクト性は任意の位相空間の閉部分空間に遺伝する。さらに周囲空間 $(Z, \tau_Z)$ が Type 0 の $M_3$ 空間であれば、(e7) の擬コンパクト性も閉部分空間に遺伝する（すなわち $Z$ が $M_3$ 空間かつクラス $\mathcal{E}$ ならば、$Z$ の任意の閉部分空間もクラス $\mathcal{E}$ である）。
2. （$K_H(C) \neq \emptyset$ な $M_3$ 空間からの除外）$(C, \tau_C)$ を Type 0 の $M_3$ 空間とし、$K_H(C) \neq \emptyset$（とくに $C \neq \emptyset$）とする。このとき：
- (2a) $C = \bigcup_{n \in \mathbb{N}} M_n$ であって各 $M_n$ が $C$ の閉集合かつクラス $\mathcal{E}$ に属する（$M_n = \emptyset$ を許し、(e1)〜(e7) のどれを満たすかは $n$ ごとに異なってよい）という表示は存在しない。
- (2b) $C$ は $\sigma$-コンパクト、$\sigma$-可算コンパクト、$\sigma$-擬コンパクトのいずれでもない（各片が $C$ で閉であることも仮定しない）。
- (2c) $C$ は $\sigma$-離散（`[L-0266]` の定義：高々可算個の離散部分空間の和；とくに有限集合・高々可算集合・離散空間）ではない。
3. （$A_H(L) = \emptyset$ な空でない $M_3$ 空間からの強除外）$(L, \tau_L)$ を空でない Type 0 の $M_3$ 空間とし、$A_H(L) = \emptyset$（すなわち $K_H(L) = L$）とする。このとき (2a), (2b), (2c) が $C := L$ で成立することに加えて：
- (3a) いかなる点 $x \in L$ においても $L$ は第一可算でない（とくに $L$ は第一可算・距離化可能・局所距離化可能のいずれでもない）。
- (3b) いかなる点 $x \in L$ も、クラス $\mathcal{E}$ に属する $L$ での近傍（閉近傍である必要はない）を持たない（とくに $L$ はいかなる点でも局所コンパクト・局所 Čech 完備・局所 $k$-空間・局所逐次・局所 Fréchet–Urysohn・局所 WAP でない）。
- (3c) $L$ のいかなる空でない開部分空間 $W \subseteq L$ も $F_\sigma$-距離化可能（`[L-0265]` の定義：相対閉な距離化可能部分空間の可算和）ではない（とくに $L$ 自身も $F_\sigma$-距離化可能でない）。
- (3d) $L$ は $L$ において第一類（痩）空間であり、$L$ のいかなる空でない開部分空間 $W \subseteq L$ も、$W$ で稠密かつ Baire な部分空間 $M \subseteq W$ を含まない（第一類・Baire の定義は `[L-0232]`・`[L-0236]` に従う）。

## L-0581 [非形式検証済み/未着手] deps=['L-0002', 'L-0006', 'L-0035', 'L-0158', 'L-0188', 'L-0281'] 証明: ledger/proofs/L-0581.md
仮定: ['すべての位相空間および添字集合 A は Type 0 とする（Z = ∅、A = ∅ を許す）。', '(Z, τ_Z) は M_0 空間（T_3 空間かつ clopen 集合のみからなる σ-CP 開基 ℬ = ⋃_{n ∈ ℕ} ℬ_n を持つ）。', '{U_α}_{α ∈ A} は Z の互いに素な非空 clopen 集合族（非離散・非コンパクト・非可算を許す）。', '商写像 q : Z → Y は閉写像である。', "Classical.choice（ステップ 4 で各 O ∈ 𝒪' に対する B_O ∈ ℬ_n を選択）。"]
(Z, τ_Z) : Type 0（空空間を許す）を M_0 空間（SPEC.md §2.1 の T_3 空間であって、clopen 集合のみからなる σ-CP 開基 ℬ = ⋃_{n ∈ ℕ} ℬ_n を持つ空間）とする。{U_α}_{α ∈ A}（A : Type 0、空集合を許す）を Z の互いに素な非空 clopen 集合族とし、R := Z ∖ ⋃_{α ∈ A} U_α とおく。各 U_α を相異なる新点 d_α ∉ R へ潰し R 上は恒等となる台集合 Y := R ∪ {d_α : α ∈ A} 上の全射 q : Z → Y に商位相 τ_Y := {W ⊆ Y : q^{-1}(W) ∈ τ_Z} を入れる。もし q が閉写像であるならば、q は開閉連続全射であり、(Y, τ_Y) は再び M_0 空間（特に Proj.IsM3(Y)、Proj.IsM1(Y)、かつ K_H(Y) = ∅［K_H は [L-0188] の定義、Proj.IsM1/Proj.IsM3 は SPEC.md §2.4・§2.6］）である。

## L-0586 [非形式検証済み/未着手] deps=['L-0006', 'L-0030', 'L-0039', 'L-0047', 'L-0188', 'L-0232', 'L-0269', 'L-0281', 'L-0559'] 証明: ledger/proofs/L-0586.md
仮定: ['ℙ := ℕ^ℕ は離散 ℕ の可算直積位相、E := C_k(ℙ, ℝ) はコンパクト開位相（Type 0）。', '部分空間位相は τ_C := {O ∩ C : O ∈ τ_E}。', 'Classical.choice（(a) での y_n の選択）。']
ℕ := {0, 1, 2, …}、ℙ := ℕ^ℕ（離散 ℕ の可算直積位相）、E := C_k(ℙ, ℝ)（コンパクト開位相；[L-0030](1) および [L-0047](2) により基本開近傍系は {B(f; K, ε) : K ∈ 𝒦(ℙ), ε > 0}、ただし B(f; K, ε) := {g ∈ C(ℙ, ℝ) : ∀ x ∈ K, |g(x) − f(x)| < ε}）、K_b := ∏_{i ∈ ℕ} {0, …, b(i)}（b ∈ ℕ^ℕ）、[s] := {x ∈ ℙ : ∀ i < |s|, x(i) = s(i)}、x|_n := (x(0), …, x(n−1))（x|_0 := ⟨⟩）とする。部分集合 C ⊆ E（部分空間位相 τ_C）が条件 (EB)（escaping bump 条件）を満たすとは、ある点 x_0 ∈ ℙ と実数 δ > 0 が存在して、任意の f ∈ C、任意の b ∈ ℕ^ℕ、任意の n ∈ ℕ に対し、g ∈ C と y ∈ [x_0|_n] ∖ K_b で
(1) ∀ x ∈ K_b, g(x) = f(x),   (2) g(x_0) = f(x_0),   (3) |g(y) − f(x_0)| > δ
を満たすものが存在することをいう。このとき次が成り立つ：
- (a) C ⊆ E が (EB) を満たすならば、C は C において第一類空間（疎閉集合の可算和；[L-0232] の定義）であり、C のいかなる非空開部分集合 W ∈ τ_C も W で稠密な Baire 部分空間（[L-0232] の定義）を含まない（C = ∅ でも空に成立）。
- (b) E 自身（および C_gap(M) := {f ∈ E : f(0^ω) = 0 ∧ ∀ x ∈ ℙ, f(x) ∈ M}；ただし M ⊆ ℝ は 0 ∈ M かつ M ∩ [1, ∞) ≠ ∅ なる任意の部分集合）は x_0 = 0^ω、δ = 1/2 で (EB) を満たし、したがって第一類空間であり、いかなる非空開部分集合も稠密 Baire 部分空間を含まない。とくに E は Proj.IsM1(E)（[L-0269](2)）かつ A_H(E) = E ≠ ∅（[L-0006], [L-0281](1)）であるため、[L-0559](3d) の条件は E の非空閉 M_1 部分空間でも成立し得る。

## L-0588 [非形式検証済み/未着手] deps=['L-0002', 'L-0005', 'L-0030', 'L-0039', 'L-0040', 'L-0047', 'L-0328', 'L-0540', 'L-0558', 'L-0559', 'L-0576', 'L-0577', 'L-0586'] 証明: ledger/proofs/L-0588.md
仮定: ['ℙ := ℕ^ℕ は離散 ℕ の可算直積位相、E := C_k(ℙ, ℝ) はコンパクト開位相（Type 0）。', 'P_fan, Z_1 := P_fan^ℕ は [L-0576] の定義。', 'Classical.choice（(c) での K_n, ε_n, b^{(n)} の選択）。']
ℕ := {0, 1, 2, …}、ℙ := ℕ^ℕ（離散 ℕ の可算直積位相）、E := C_k(ℙ, ℝ)（コンパクト開位相）とする。ℙ 上の座標ごとの半順序を x ≤ y :⇔ ∀ i ∈ ℕ, x(i) ≤ y(i) で定め、
C_cw := {f ∈ E : ∀ x, y ∈ ℙ, x ≤ y ⇒ f(x) ≤ f(y)}
（E からの部分空間位相 τ_cw）と定義する。また P_fan ⊆ E（部分空間位相 τ_fan）および Z_1 := P_fan^ℕ（積位相）は [L-0576] の定義に従う。このとき次が成り立つ：
- (a) C_cw は E の空でない閉部分空間であり、Proj.IsM3(C_cw) である。また C_cw は退化せず、非線形（−f で閉じない）・非対称・clopen 貼合せ非閉包（[L-0328] の性質 (P) を満たさない）な閉凸錐である。
- (b) C_cw は [L-0586] の条件 (EB) を満たす（x_0 = 0^ω, δ = 1/2）。したがって C_cw は第一類空間であり、いかなる非空開部分集合 W ∈ τ_cw も W で稠密な Baire 部分空間を含まない（[L-0559](3d) の条件を充足）。
- (c) C_cw はいかなる点 f ∈ C_cw においても第一可算ではない（[L-0559](3a) の条件を充足）。
- (d) 任意の非空開集合 W ∈ τ_cw は、Z_1 = P_fan^ℕ と同相な C_cw の閉部分空間を含む。したがって W は F_σ-距離化可能でなく（[L-0559](3c) の条件を充足）、またいかなる点 f ∈ C_cw も [L-0559] の (e2) 逐次・(e3) Fréchet–Urysohn・(e4) k-空間・(e5) 第一可算・(e6) 距離化可能・(e7) 可算コンパクトまたは擬コンパクトのいずれかを満たす近傍を持たない（クラス ℰ のうち (e1) WAP のみ未確認）。

## L-0591 [非形式検証済み/未着手] deps=['L-0002', 'L-0005', 'L-0188', 'L-0232', 'L-0281', 'L-0357', 'L-0558', 'L-0569', 'L-0571', 'L-0579', 'L-0590'] 証明: ledger/proofs/L-0591.md
仮定: ['(Y, τ_Y) は Type 0 の M_3 空間（空空間を許す）、S ⊆ Y は K_H(Y) ⊆ S を満たす任意の部分集合。', '(a) の Γ は Type 0 の添字集合。', '直接引用する補題の主張に [L-0570] 等は含まれない（ただし [L-0569] 台帳エントリ全体は [L-0397] を、[L-0571] 台帳エントリ全体は Nagata–Smirnov 定理をそれぞれ依存／未検証前提欄に含む）。']
(Y, τ_Y) を Type 0 の M_3 空間（Proj.IsM3(Y)、空空間を許す）、S ⊆ Y を K_H(Y) ⊆ S（[L-0188] の定義）を満たす任意の部分集合とする（とくに、Proj.IsM1(Z) なる Type 0 空間 Z からの閉連続全射 f : Z → Y に対しては、[L-0579](1)(2) および [L-0590](3) より S := S_f := N_open(f) ∩ H_f' をとれる）。Čech 完備・局所コンパクトは [L-0558]、完備距離化可能は [L-0571]、局所有限は各点 y ∈ S が有限個の α ∈ Γ の M_α としか交わらない S-開近傍を持つことの定義による。次のいずれかが成り立つならば、Proj.IsM1(Y) かつ K_H(Y) = ∅ である：
- (a) S が、S で局所有限な部分空間族 {M_α}_{α ∈ Γ}（Γ : Type 0、各 M_α ⊆ S の S-閉性は仮定しない）で被覆され（S = ⋃_{α ∈ Γ} M_α）、各 M_α（Y からの部分空間位相 τ_{M_α}）が Čech 完備・局所コンパクト Hausdorff・完備距離化可能のいずれか（α ごとに異なってよい）を満たす。
- (b) S が、Y で局所有限な Y-閉集合族 ℱ（濃度は任意、空族を許す）で被覆され（S ⊆ ⋃ ℱ）、各 F ∈ ℱ が部分空間として Proj.IsM1(F) を満たす。

## L-0593 [非形式検証済み/未着手] deps=['L-0002', 'L-0005', 'L-0013', 'L-0025', 'L-0188', 'L-0232', 'L-0281', 'L-0357', 'L-0432', 'L-0433', 'L-0439', 'L-0558', 'L-0559', 'L-0571', 'L-0578', 'L-0584', 'L-0592'] 証明: ledger/proofs/L-0593.md
仮定: ['$(L, \\tau_L)$ は空でない `Type 0` の $M_3$ 空間（`Proj.IsM3(L)`）かつ $A_H(L) = \\emptyset$（`[L-0188]` の定義）である', '依存する `[L-0357]`・`[L-0439]`・`[L-0571]`（(1b)(2c) のみ使用）は非形式検証済み（前提つき合格・未検証の前提なし）である', 'ZFC の選択公理（`Classical.choice`）を使用する']
$(L, \tau_L)$ を空でない `Type 0` の $M_3$ 空間（`Proj.IsM3(L)`）とし、$A_H(L) = \emptyset$（すなわち $K_H(L) = L \neq \emptyset$；`[L-0188]` の定義）とする。また $\mathbb{N} := \{0, 1, 2, \dots\}$、部分空間位相は $\tau_S := \{O \cap S : O \in \tau_L\}$、クラス $\mathcal{E}$ は `[L-0559]` の定義（(e1) WAP, (e2) 逐次, (e3) Fréchet–Urysohn, (e4) $k$-空間, (e5) 第一可算, (e6) 距離化可能, (e7) 可算コンパクトまたは擬コンパクト）、局所クラス $\mathcal{E}$・局所有限は `[L-0584]` の定義、局所コンパクト・Čech 完備は `[L-0558]` の定義、完備距離化可能は `[L-0571]` の定義、疎閉集合・Baire 空間は `[L-0232]` の定義に従う。このとき次が成り立つ：
1. （$L$-局所有限 Baire 族の閉包和の疎性）$\{N_\beta\}_{\beta \in \Delta}$（$\Delta : \mathrm{Type\ 0}$、$\Delta = \emptyset$ および $N_\beta = \emptyset$ を許す）を $L$ で局所有限な部分空間族（各 $N_\beta \subseteq L$ の $L$-閉性・$F_\sigma$ 性・クラス $\mathcal{E}$ 性は仮定しない）とし、すべての $\beta \in \Delta$ について $N_\beta$ が Baire 空間であるとする。このとき $K := \bigcup_{\beta \in \Delta} \operatorname{cl}_L(N_\beta)$ は $L$ の疎閉集合（$\operatorname{cl}_L(K) = K$ かつ $\operatorname{int}_L(K) = \emptyset$）であり、$V := L \setminus K \in \tau_L$ は空でない稠密開集合であって `Proj.IsM3(V)` および $A_H(V) = \emptyset$（すなわち $K_H(V) = V \neq \emptyset$）を満たす。
2. （混在被覆の統一除外）$L$ は次の形 $L = F_1 \cup F_2 \cup M$ のいかなる表示も持たない：
   - (i) $F_1 = \bigcup_{n \in \mathbb{N}} \bigcup_{\alpha \in \Gamma_n} M_{n, \alpha}$（各 $\Gamma_n : \mathrm{Type\ 0}$、$\Gamma_n = \emptyset$ および $M_{n, \alpha} = \emptyset$ を許す）であって、各 $n \in \mathbb{N}$ で添字付き族 $\{M_{n, \alpha}\}_{\alpha \in \Gamma_n}$ が $L$ で局所有限であり、各 $(n, \alpha)$（$n \in \mathbb{N},\ \alpha \in \Gamma_n$）ごとに独立に、(a) $M_{n, \alpha}$ が $L$ の $F_\sigma$ 集合かつ部分空間として局所クラス $\mathcal{E}$、または (b) $M_{n, \alpha}$ が（$L$-閉性も $F_\sigma$ 性も局所閉性も仮定せず）部分空間として局所コンパクト、のいずれかが成り立つ。
   - (ii) $F_2 = \bigcup_{k \in \mathbb{N}} H_k$（$H_k = \emptyset$ を許す）であって、すべての $k \in \mathbb{N}$ に対し $H_k$ が $L$ の閉集合かつ部分空間として `Proj.IsM1(H_k)` を満たす。
   - (iii) $M \subseteq L$ は $\operatorname{int}_L(\operatorname{cl}_L(M)) = \emptyset$（疎）を満たす（とくに、(1) により、任意の $L$-局所有限 Baire 部分空間族 $\{N_\beta\}_{\beta \in \Delta}$ の和 $M := \bigcup_{\beta \in \Delta} N_\beta$ を含み、さらに `[L-0571]`(1b) により各 $N_\beta$ が Čech 完備・局所コンパクト Hausdorff・完備距離化可能のいずれかである場合を含む）。

## L-0595 [非形式検証済み/未着手] deps=['L-0030', 'L-0047'] 証明: ledger/proofs/L-0595.md
仮定: ['$\\mathbb{P} := \\mathbb{N}^{\\mathbb{N}}$（離散 $\\mathbb{N}$ の可算直積位相）である', '$E := C_k(\\mathbb{P}, \\mathbb{R}) = C_{\\mathcal{K}(\\mathbb{P})}(\\mathbb{P}, \\mathbb{R})$（`[L-0030]`(1)・`[L-0047]`(2)）である']
$\mathbb{N} := \{0, 1, 2, \dots\}$、$\mathbb{P} := \mathbb{N}^{\mathbb{N}}$（離散 $\mathbb{N}$ の可算直積位相）、$E := C_k(\mathbb{P}, \mathbb{R})$（コンパクト開位相；$\mathbb{P}$ 上で `[L-0047]`(2) により $C_k(\mathbb{P}, \mathbb{R}) = C_{\mathcal{K}(\mathbb{P})}(\mathbb{P}, \mathbb{R})$、各 $f \in E$ の基本開近傍系は $\{B(f; K, \varepsilon) : K \in \mathcal{K}(\mathbb{P}),\ \varepsilon > 0\}$、ただし $B(f; K, \varepsilon) := \{g \in E : \forall x \in K,\ |g(x) - f(x)| < \varepsilon\}$；非空 $K \in \mathcal{K}^*(\mathbb{P})$ については `[L-0030]`(1) の $f + B(K, \varepsilon)$ と一致）、$C_{\mathrm{cw}} := \{f \in E : \forall x, y \in \mathbb{P},\ x \le y \Rightarrow f(x) \le f(y)\}$（部分空間位相 $\tau_{\mathrm{cw}}$、ただし $x \le y :\Leftrightarrow \forall i \in \mathbb{N},\ x(i) \le y(i)$）とし、$K_b := \prod_{i \in \mathbb{N}} \{0, \dots, b(i)\}$（$b \in \mathbb{N}^{\mathbb{N}}$）、$0^\omega \in \mathbb{P}$ をすべての $i \in \mathbb{N}$ で $0^\omega(i) = 0$ を満たす定数 $0$ 列、$\mathcal{K}(\mathbb{P})$ を $\mathbb{P}$ のコンパクト部分集合全体、$\mathcal{K}^*(\mathbb{P}) := \mathcal{K}(\mathbb{P}) \setminus \{\emptyset\}$ とおく。また各 $\eta \in (0, 1/2)$ に対し $\tilde{\phi}_\eta : \mathbb{R} \to \mathbb{R}$ を
$$\tilde{\phi}_\eta(t) := (1 - \eta) t + 6\eta \max(0, t - 2)$$
と定める。このとき次が成り立つ：
1. 任意の $z \in \mathbb{P}$ における評価写像 $f \mapsto f(z)$ は $E$ 上連続である。また任意の $b \in \mathbb{N}^{\mathbb{N}}$、$f \in C_{\mathrm{cw}}$、$x \in K_b$ に対し $f(0^\omega) \le f(x) \le f(b)$ が成り立つ（とくに $f(0^\omega) \le f(x)$ はすべての $x \in \mathbb{P}$ で成り立つ）。
2. 各 $\eta \in (0, 1/2)$ について、$\tilde{\phi}_\eta$ は連続・狭義単調増加・凸関数であり、次を満たす：
   - (i) $\tilde{\phi}_\eta(0) = 0$。
   - (ii) $\forall t \in \mathbb{R},\ |\tilde{\phi}_\eta(t) - t| \le 5\eta \max(2, |t|)$。
   - (iii) $\forall t \ge -1,\ \tilde{\phi}_\eta(t) \ge -(1 - \eta) > -1$。
   - (iv) $\forall u \in (0, 2],\ \forall t \le u,\ \tilde{\phi}_\eta(t) \le (1 - \eta) u < u$。
   - (v) $\forall t \ge 3,\ \tilde{\phi}_\eta(t) \ge 3 + 3\eta > 3$。
   - (vi) 任意の $a, b \ge 0$ に対し $\tilde{\phi}_\eta(a + b) \ge \tilde{\phi}_\eta(a) + \tilde{\phi}_\eta(b)$。
3. 任意の $f \in C_{\mathrm{cw}}$ と $\eta \in (0, 1/2)$ に対し $\tilde{\phi}_\eta \circ f \in C_{\mathrm{cw}}$。また任意の $c > 0$ と部分集合 $C' \subseteq C_{\mathrm{cw}}$ が $\forall f \in C_{\mathrm{cw}},\ (f \in C' \iff cf \in C')$ を満たすとき（$c > 0$ より $f \in C_{\mathrm{cw}} \iff cf \in C_{\mathrm{cw}}$ ゆえ $\forall f \in E,\ (f \in C' \iff cf \in C')$ と同値）、写像 $m_c : C' \to C'$, $f \mapsto cf$ は $C'$ の自己同相写像であり、任意の $f \in C', K \in \mathcal{K}(\mathbb{P}), \varepsilon > 0$ で $m_c(B(f; K, \varepsilon) \cap C') = B(cf; K, c\varepsilon) \cap C'$ を満たす。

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

## L-0598 [非形式検証済み/未着手] deps=['L-0030', 'L-0039', 'L-0047', 'L-0188', 'L-0267', 'L-0595'] 証明: ledger/proofs/L-0598.md
仮定: ['$\\mathbb{N}, \\mathbb{P}, E, C_{\\mathrm{cw}}, K_b$ は `[L-0595]`（および `[L-0030]`(1)・`[L-0047]`(2)）の通りである', 'ZFC の選択公理（`Classical.choice`；証明 3 での $s_n \\in A$ の選択）を使用する（$\\mathbb{N}^{<\\mathbb{N}}$ の明示的整列でも回避可）']
`[L-0595]` の記号 $\mathbb{N}, \mathbb{P}, E, C_{\mathrm{cw}}, K_b$ のもと（$E = C_k(\mathbb{P}, \mathbb{R}) = C_{\mathcal{K}(\mathbb{P})}(\mathbb{P}, \mathbb{R})$；`[L-0030]`(1)・`[L-0047]`(2)）、$\mathbb{B} := \{b \in \mathbb{N}^{\mathbb{N}} : \forall i \in \mathbb{N},\ b(i) \le b(i+1)\}$、$T_b := \{s \in \mathbb{N}^{<\mathbb{N}} : \forall i < |s|,\ s(i) \le b(i)\}$、$[s] := \{x \in \mathbb{P} : \forall i < |s|,\ x(i) = s(i)\}$、$x|_n := (x(0), \dots, x(n-1))$（$x|_0 := \langle\rangle$、`[L-0039]`）、$z_s := s^\frown 0^\omega$ とおき、閾値制限部分空間
$$C_{\mathrm{cw}}^{\mathrm{gap}} := \{f \in C_{\mathrm{cw}} : f(0^\omega) = 0 \ \land\ \forall x \in \mathbb{P},\ f(x) \in \{0\} \cup [1, \infty)\}$$
（$E$ からの部分空間位相 $\tau_{\mathrm{gap}}$）に対し、各 $b \in \mathbb{B}$ で $O_b := \{f \in C_{\mathrm{cw}}^{\mathrm{gap}} : f(b) = 0\}$ と定める。このとき $\{O_b : b \in \mathbb{B}\}$ は $\mathbf{0}$ における $(C_{\mathrm{cw}}^{\mathrm{gap}}, \tau_{\mathrm{gap}})$ の単一 CP clopen 近傍基であり、したがって $\mathbf{0} \in C_{\mathrm{CP}}(C_{\mathrm{cw}}^{\mathrm{gap}}) \subseteq A_H(C_{\mathrm{cw}}^{\mathrm{gap}})$（`[L-0188]` の定義）が成り立つ。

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

## L-0621 [非形式検証済み/未着手] deps=['L-0007', 'L-0188', 'L-0232', 'L-0266', 'L-0281', 'L-0337', 'L-0603', 'L-0620'] 証明: ledger/proofs/L-0621.md
仮定: ['(Y, τ_Y) は Type 0 の M_3 空間（Y = ∅ を許す）。', '本補題は Classical.choice（可算選択）を用い、また (e) が直接依存する（および (d) が [L-0337] を経由して推移的に依存する）[L-0266] の台帳ヘッダ未検証前提は [標準: 局所有限族の閉包保存性] および ZFC の選択公理・従属選択である。']
ℕ := {0, 1, 2, …} とし、位相空間は Type 0 のものとし、A_H(Y), K_H(Y) := Y ∖ A_H(Y) を [L-0188] の通りとする。(Y, τ_Y) を Type 0 の M_3 空間（SPEC.md §2.6 / Proj.IsM3、Y = ∅ を許す）、G を [L-0007] の閉層化写像、V_m^{(k)}(p) を [L-0603] の k 段後退 g-球、T_s(Y) := {y ∈ Y : Y ∖ {y} の点列 (x_j)_{j ∈ ℕ} で y に収束するものがある} を [L-0337] の通りとする。単一 CP 族・∂(𝒞)・𝒬_n^{(p)}・E_n^{(p)}・E_n・単一 CP 閉近傍基 ℬ_p の定義は [L-0620] の通りとし、𝒬 = ⋃_{n ∈ ℕ} 𝒬_n を (Y, τ_Y) の閉集合からなる任意の σ-CP 準基とする。このとき次が成り立つ。
(a)（収束列の共有限捕捉）p ∈ K_H(Y) ならば、p に収束する任意の点列 (x_j)_{j ∈ ℕ} in Y に対し、ある n_0 ∈ ℕ と J_0 ∈ ℕ が存在して、すべての j ≥ J_0 で x_j ∈ E_{n_0}^{(p)} ⊆ E_{n_0} が成り立つ。
(b)（後退 g-球 V_m^{(k)}(p) の一様境界捕捉）p ∈ K_H(Y) ならば、すべての k ∈ ℕ に対し、ある n_0 ∈ ℕ と m_0 ∈ ℕ が存在して、すべての m ≥ m_0 について cl_Y(V_m^{(k)}(p)) ⊆ E_{n_0}^{(p)} ⊆ E_{n_0} が成り立つ（かつ [L-0603](d) と合わせて、十分大きいすべての m で V_m^{(k)}(p) は Y で疎かつ閉包が E_{n_0}^{(p)} に含まれる）。
(c)（単一 CP 閉近傍基版）p ∈ K_H(Y) とし、ℬ_p を p の任意の単一 CP 閉近傍基とする。このとき (i) p に収束する任意の点列 (x_j)_{j ∈ ℕ} in Y に対しある J_0 ∈ ℕ が存在してすべての j ≥ J_0 で x_j ∈ cl_Y(∂(ℬ_p)) が成り立ち、(ii) すべての k ∈ ℕ に対しある m_0 ∈ ℕ が存在してすべての m ≥ m_0 で cl_Y(V_m^{(k)}(p)) ⊆ cl_Y(∂(ℬ_p)) が成り立つ。
(d)（境界脱出クラスでの肯定定理）もしある p ∈ Y が [L-0620](a) または [L-0620](b) の仮定を満たせば A_H(Y) ≠ ∅ であり、さらにすべての p ∈ T_s(Y) が [L-0620](a) の仮定（ある点列 (x_j)_{j ∈ ℕ} in Y が p に収束し ∀ n, J ∈ ℕ, ∃ j ≥ J, x_j ∉ E_n^{(p)}）を満たすならば、T_s(Y) ⊆ A_H(Y) かつ Proj.IsM1(Y) が成り立つ。
(e)（A_H(Y) = ∅ での T_{k, n} 可算被覆と非 σ-離散性）もし A_H(Y) = ∅ ならば、各 k, n ∈ ℕ に対し
T_{k, n} := {p ∈ Y : ∃ m_0 ∈ ℕ, ∀ m ≥ m_0, cl_Y(V_m^{(k)}(p)) ⊆ E_n}
とおくとき、すべての k, n ∈ ℕ で T_{k, n} ⊆ T_{k, n+1}、T_{k+1, n} ⊆ T_{k, n} ⊆ E_n、およびすべての k ∈ ℕ で Y = ⋃_{n ∈ ℕ} T_{k, n} が成り立つ。さらに Y ≠ ∅ ならば、すべての n ∈ ℕ で E_n は Y の第一類閉集合（高々可算個の疎閉集合の和）であり、かつある n_* ∈ ℕ が存在してすべての n ≥ n_* につき E_n は σ-離散でない（とくに非可算）。

## X-0231 行き止まり
個別の例：コンパクト開位相空間 $C_{\mathrm{cw}} \subseteq C_k(\mathbb{P}, \mathbb{R})$ において点列 $f_n := \mathbf{1}_{\{x \in \mathbb{P} : x(n) \ge 1\}}$ が $\mathbf{0}$ に収束するという主張は偽である。
反例/理由: $K := \{0, 1\}^{\mathbb{N}} = \bigcap_{i \in \mathbb{N}} \pi_i^{-1}(\{0, 1\}) \in \mathcal{K}(\mathbb{P})$（`[L-0039]`(3)）に対する $\mathbf{0}$ の開近傍 $B(\mathbf{0}; K, 1/2) \cap C_{\mathrm{cw}}$ において、各 $n \in \mathbb{N}$ で $x_n := 0^n \frown 1 \frown 0^\omega \in K$ が $f_n(x_n) = 1 \ge 1/2$ を満たすため $f_n \notin B(\mathbf{0}; K, 1/2)$。

## X-0232 行き止まり
方法の限界：全域 $b \in \mathbb{N}^{\mathbb{N}}$ 上の単純上限族 $\{U_b : b \in \mathbb{N}^{\mathbb{N}}\}$（$U_b := \{f \in C_{\mathrm{cw}} : f(b) < 1\}$）が $(C_{\mathrm{cw}}, \tau_{\mathrm{cw}})$ の閉包保存（CP）族であるという主張は偽である。
反例/理由: $A := \{x \in \mathbb{P} : \exists n \le x(0),\ x(n+1) \ge 1\}$（clopen 上方閉）、$g := 2 \cdot \mathbf{1}_A \in C_{\mathrm{cw}}$、$b^{(k)} := k \frown 0^k \frown 1 \frown 0^\omega$（$k \in \mathbb{N}$）。すべての $k \in \mathbb{N}$ で $g(b^{(k)}) = 2 > 1$（$g \notin \bigcup_{k \in \mathbb{N}} \operatorname{cl}_{C_{\mathrm{cw}}}(U_{b^{(k)}})$）だが、任意の $c \in \mathbb{N}^{\mathbb{N}}$ に対し $f_c := 2 \cdot \mathbf{1}_{\{x \in \mathbb{P} : \exists n \le \min(x(0), c(0)),\ x(n+1) \ge 1\}} \in C_{\mathrm{cw}}$ が $K_c$ 上で $g$ に一致し $k > c(0)$ で $f_c(b^{(k)}) = 0 < 1$ となるため $g \in \operatorname{cl}_{C_{\mathrm{cw}}}\!\left(\bigcup_{k \in \mathbb{N}} U_{b^{(k)}}\right)$。

## X-0233 行き止まり
方法の限界：非定数点 $f_0 \in C_{\mathrm{cw}}$ に対する単純平行移動シフト $g := f_0 + \tilde{\phi}_\eta \circ (f - f_0)$ を用いて `L-0596` の接近条件（$g(x) - f_0(x) > 3$ かつ $g(y) - f_0(y) < 2$）を $C_{\mathrm{cw}}$ 内で同時に満たせるという主張は偽である。
反例/理由: $x := 0^\omega \le y := 1 \frown 0^\omega$、$f_0 := \mathbf{1}_{\{z \in \mathbb{P} : z(0) \ge 1\}} \in C_{\mathrm{cw}}$（$f_0(x) = 0,\ f_0(y) = 1$）、$f := 3 \cdot \mathbf{1} \in C_{\mathrm{cw}}$（$f(x) = 3,\ f(y) = 3$）とおくと $u := f - f_0$ は $u(x) = 3,\ u(y) = 2$。任意の $g \in C_{\mathrm{cw}}$ に対して $g(x) - f_0(x) > 3$（すなわち $g(x) > 3$）と $g(y) - f_0(y) < 2$（すなわち $g(y) < 3$）は $3 < g(x) \le g(y) < 3$ となり両立しない。

## X-0234 行き止まり
方法の限界：`[L-0268]` の $W_b$ における下方向切断（$g = (1-\eta) f \cdot \mathbf{1}_{\mathbb{P} \setminus U}$）をそのまま $C_{\mathrm{cw}}$ に制限した (β) 接近論法は偽である。
反例/理由: $s \in \mathbb{N}^{<\mathbb{N}}$、$z_s := s^\frown 0^\omega$、$y \in [s]$ とおくと $z_s \le y$ が成り立つため、$f \in C_{\mathrm{cw}}$ が $f(z_s) > 1/2$ を満たすとき、$g(z_s) > 1/2$ を保ったまま $g(y) < 1/2$ に落とすことは $g \in C_{\mathrm{cw}}$ の座標単調性に反する。

## X-0255 行き止まり
方法の限界：「[R55-P2/D-L2](3)(4) により C_cw^{sub} が [L-0596] の (M2)・(M3) および任意に大きい t での単調後合成 ψ の増幅条件（∃ u > 0, ψ(u) < u かつ任意に大きい t で ψ(t) > t）を破ることが、[L-0596]+[L-0597] 型の 0 ∈ C_CP(C_cw^{sub}) 証明メカニズム全体を排除している」という見込みは成り立たない。
反例/理由: [R55-P2/D-L2] の主張自体はすべて真であるが、[L-0596] の近似補題ステップ 7 が実際に要求するのは (i) u ∈ [θ_0, 2] で ψ(u) < u かつ単一の有限点 t = 3 で ψ(t) > t（任意に大きい t での ψ(t) > t は不要）、および (ii) V 上で h ≥ 5 かつ K_c ∪ {y_i^s : i < n_s} 上で h が十分小さい（h = 0 は不要）ことだけである。横断検証 rounds/R55/verdicts/cross.json には、連続非減少劣加法関数 φ_2(t) := ⌊t/2⌋ + min(1, t - 2⌊t/2⌋) による ψ̃_η(t) := (1-η)t + (8/5)η·φ_2(t)、閾値列 θ_k := 2 - 2^{-(k+3)}, η_k := 2 - 2^{-(k+4)}、D_s の明示的ブロック全単射列挙（P_ℓ^s, R_ℓ^s）、および h(x) := 5·min(1, x(m)/A_ℓ) を用いた 0 ∈ C_CP(C_cw^{sub}) ⊆ A_H(C_cw^{sub}) の証明スケッチが挙げられている（※このスケッチ自体は**未検証**であり、R56 での単独敵対的検証が必須）。

