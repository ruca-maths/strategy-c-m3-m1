## L-0047 [非形式検証済み/未着手] deps=['L-0030', 'L-0039', 'L-0040'] 証明: ledger/proofs/L-0047.md
仮定: ['$\\mathbb{P} = \\mathbb{N}^{\\mathbb{N}}$ は離散空間 $\\mathbb{N}$ の可算直積空間であり、$C_k(\\mathbb{P}, \\mathbb{R})$ はコンパクト開位相 $\\tau_k$ を備える。']
$\mathbb{P} := \mathbb{N}^{\mathbb{N}}$（離散位相を持つ $\mathbb{N} = \{0, 1, 2, \dots\}$ の可算直積位相空間）、$\mathcal{K}(\mathbb{P})$ を $\mathbb{P}$ のコンパクト部分集合全体、$\mathcal{K}^*(\mathbb{P}) := \mathcal{K}(\mathbb{P}) \setminus \{\emptyset\}$、$\mathcal{O}^*(\mathbb{P})$ を $\mathbb{P}$ の非空な開かつ閉（clopen）部分集合全体とする。連続関数全体の集合 $C(\mathbb{P}, \mathbb{R})$ において、各 $f \in C(\mathbb{P}, \mathbb{R})$、$K \in \mathcal{K}(\mathbb{P})$、$\varepsilon > 0$ に対し $B(f; K, \varepsilon) := \{g \in C(\mathbb{P}, \mathbb{R}) : \forall x \in K,\ |g(x) - f(x)| < \varepsilon\}$ とおき、$\{B(f; K, \varepsilon) : K \in \mathcal{K}(\mathbb{P}),\ \varepsilon > 0\}$ を $f$ の基本開近傍系とする位相空間を $C_{\mathcal{K}(\mathbb{P})}(\mathbb{P}, \mathbb{R})$ と書く。また $C_k(\mathbb{P}, \mathbb{R})$ を $C(\mathbb{P}, \mathbb{R})$ にコンパクト開位相 $\tau_k$（準基 $\{W(K, U) : K \in \mathcal{K}(\mathbb{P}),\ U \subseteq \mathbb{R}\text{ 開}\}$、$W(K, U) := \{f \in C(\mathbb{P}, \mathbb{R}) : f(K) \subseteq U\}$）を入れた空間とし、$\mathbf{0} \in C(\mathbb{P}, \mathbb{R})$ を恒等的に $0$ をとる定数関数とする。また位相空間が非 $\sigma$-離散であるとは、可算個の離散部分空間の和として表せないことをいう。各 $K \in \mathcal{K}^*(\mathbb{P})$ に対し累積最大値列 $\tilde{b}_K(i) := \max_{0 \le j \le i} \max_{x \in K} x(j)$ により $\varphi(K) := \{y \in \mathbb{P} : \forall i \in \mathbb{N},\ y(i) \le \tilde{b}_K(i)\}$ とおくと、次が成り立つ：(1) $\varphi : \mathcal{K}^*(\mathbb{P}) \to \mathcal{K}^*(\mathbb{P})$ は well-defined（$K \subseteq \varphi(K) \in \mathcal{K}^*(\mathbb{P})$）であり、さらに有限木 $T_V$ から構成される非空有限集合値写像 $\Phi : \mathcal{O}^*(\mathbb{P}) \to \mathcal{K}^*(\mathbb{P})$ であって、すべての $V \in \mathcal{O}^*(\mathbb{P})$ で $\Phi(V) \subseteq V$ かつすべての $K \in \mathcal{K}^*(\mathbb{P})$ で $V \cap K \neq \emptyset \implies \varphi(K) \cap \Phi(V) \neq \emptyset$ を満たすものが存在する；(2) したがって $C_k(\mathbb{P}, \mathbb{R})$ は $C_{\mathcal{K}(\mathbb{P})}(\mathbb{P}, \mathbb{R})$ と位相が一致し、非可算・非 $\sigma$-離散・$\mathbf{0}$ において非第一可算な $T_3$ 空間であり、かつ $M_3$ 空間（`Proj.IsM3`）である。

## L-0281 [非形式検証済み/未着手] deps=['L-0006', 'L-0151', 'L-0178', 'L-0179', 'L-0184', 'L-0188', 'L-0192', 'L-0280'] 証明: ledger/proofs/L-0281.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\\emptyset$ を許す）である。']
$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）とし、$A_H(X)$、$K_H(X)=X\setminus A_H(X)$、$C_{\mathrm{CP}}(X)$ は `[L-0188]`、述語 $I_X(\cdot)$ は `[L-0178]`、残余核 $R_X(X)=X\setminus\bigcup\{W\in\tau:I_X(W)\}$ は `[L-0179]` の定義による。このとき次が成り立つ。
(1) この $X$ について、次の 3 条件は互いに同値である：`Proj.IsM1(X)`（`SPEC.md` §2.4）；$C_{\mathrm{CP}}(X)=X$；$K_H(X)=\emptyset$。
(2) $R_X(X)=\operatorname{cl}_X(K_H(X))$。
（(1) は、与えられた $M_3$ 空間について 3 条件の真偽が一致することを述べるだけで、全ての $M_3$ 空間でこれらが成り立つかどうかは主張しない。$M_1$ 空間は `[L-0006]` より $M_3$ 空間なので、(1) から、$M_1$ 空間の全ての点は単一 CP 開近傍基を持つ。）

## L-0326 [非形式検証済み/未着手] deps=['L-0062', 'L-0151', 'L-0323', 'L-0324', 'L-0325'] 証明: ledger/proofs/L-0326.md
仮定: ['$X$ は可分完備距離化可能', '$E$ はノルム空間（(2) では可分）', '$F\\subseteq C_k(X,E)$ は (Γ) を満たす']
$X$ を可分完備距離化可能な空間、$E$ をノルム空間、$F\subseteq C(X,E)$ を次の条件 (Γ) を満たす部分集合とし、コンパクト開位相の部分空間位相を入れる。(Γ): 全ての $p,f\in F$ と全ての連続な $t:X\to[0,1]$ に対し $(1-t)p+tf\in F$。このとき次が成り立つ。(1) 全ての $p\in F$ は $F$ で単一 CP 開近傍基（開集合の閉包保存族で、全ての元が $p$ を含み、$p$ の任意の開近傍がある元を含むもの）を持つ。(2) さらに $E$ が可分ならば、$F$ は $M_3$ 空間（`Proj.IsM3`）かつ $M_1$ 空間（`Proj.IsM1`）である。(3) とくに、任意の可分完備距離化可能な $X$ に対し $C_k(X,\mathbb R)$ は $M_3$ かつ $M_1$ である。例として、可算無限本の線分を持つ距離ハリネズミ $J=\{o\}\cup(\mathbb N\times(0,1])$（$d(o,(i,s))=s$、$d((i,s),(i,t))=|s-t|$、$i\ne j$ なら $d((i,s),(j,t))=s+t$）に対し $C_k(J,\mathbb R)$ は $M_1$ である。また、任意の凸集合の族 $M_x\subseteq E$（$x\in X$。$x$ への依存に条件はない）に対し $F=\{f\in C(X,E):\forall x,\ f(x)\in M_x\}$ は (Γ) を満たす。

## L-0328 [非形式検証済み/未着手] deps=['L-0005', 'L-0039', 'L-0151', 'L-0308', 'L-0327'] 証明: ledger/proofs/L-0328.md
仮定: ['M は可分距離化可能空間', 'F は C_k(P,M) の部分集合で、clopen 集合上の貼り合わせ (P) で閉じている']
$\mathbb P=\mathbb N^{\mathbb N}$ とし、$M$ を可分距離化可能空間（$M=\emptyset$ を許す）、$F\subseteq C_k(\mathbb P,M)$（コンパクト開位相、部分空間位相を入れる）を次の性質 (P) を持つ任意の部分集合（閉でなくてよい、空でもよい）とする。(P)：全ての $f,g\in F$ と clopen 集合 $U\subseteq\mathbb P$ に対し、$U$ 上 $g$、$\mathbb P\setminus U$ 上 $f$ である写像は $F$ に属する。このとき $F$ は $M_3$ 空間かつ $M_1$ 空間（`Proj.IsM3` かつ `Proj.IsM1`）である。とくに、任意の部分集合の族 $S_x\subseteq M$（$x\in\mathbb P$。閉性も $x$ についての正則性も仮定しない）に対し、$\{f\in C_k(\mathbb P,M):\forall x,\ f(x)\in S_x\}$ は $M_1$ 空間である。

## L-0340 [非形式検証済み/未着手] deps=['L-0039', 'L-0062', 'L-0267'] 証明: ledger/proofs/L-0340.md
仮定: ['$(M,d)$ は空でない可分距離空間、$X=C_k(\\mathbb P,M)$', '$F\\subseteq X$ は任意の部分集合、$p\\in F$', '条件 $(R^G_p)$（点 $p_s$ は $Q,\\varepsilon$ より前に選ばれる）']
**記号。** $\mathbb N=\{0,1,2,\dots\}$、$\mathbb P=\mathbb N^{\mathbb N}$、$(M,d)$ は空でない可分距離空間、$X:=C_k(\mathbb P,M)$（コンパクト開位相）。有限列 $s$ の長さを $|s|$、円筒を $[s]$、$x\in\mathbb P$ の長さ $n$ の始切片を $x|_n$、「$s$ は $t$ の始切片（等号を含む）」を $s\subseteq t$ と書く。$z_s:=s^\frown0^\omega$、$D:=\{z_s:s\in\mathbb N^{<\mathbb N}\}$、$D_s:=D\cap[s]$。$p,f\in X$ に対し $u_f(x):=d(f(x),p(x))$。$\Theta>0$ に対する **$\Theta$ 閾値列**とは、$0<\lambda<\theta_0<\eta_0<\theta_1<\eta_1<\cdots<\Theta$、$\theta_k\to\Theta$ を満たす実数列をいい、$\Sigma:=\{\lambda\}\cup\{\theta_k,\eta_k:k\in\mathbb N\}$ とおく。閉包保存（CP）族とは、任意の部分族の和の閉包が各元の閉包の和に等しい族をいう。

$F\subseteq X$（任意の部分集合。閉でなくてよい）と $p\in F$ について、条件 $(R^G_p)$ を次で定める。ある $n_0$ があり、全ての $n\ge n_0$ に対し、$2^{-n}$ 閾値列と、$X$ の開集合 $G_n$、閉集合 $G'_n$ で $p\in G_n\subseteq G'_n$ を満たすものがあって、次が成り立つ。$f\in F\cap G'_n$、$C\subseteq\mathbb P$ がコンパクト、$J\subseteq\mathbb N^{<\mathbb N}$ が有限ならば、点 $p_s\in D_s\setminus C$（$s\in J$）が存在して、全ての有限集合 $Q\subseteq D$ と $\varepsilon>0$ に対し次を満たす $g\in F$ がある。(1) $C$ 上 $d(g,f)<\varepsilon$。(2) $s\in J$ で $u_g(p_s)<\lambda$。(3) $q\in Q$、$\sigma\in\Sigma$、$u_f(q)\le\sigma$ ならば $u_g(q)<\sigma$。(4') $g\in G_n$。

**主張。** $(R^G_p)$ が成り立てば、$p$ は部分空間 $F$ で、開集合からなる単一の CP 開近傍基（全ての元が $p$ を含み、$p$ の任意の開近傍がある元を含む CP 族）を持つ。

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

## L-0463 [非形式検証済み/未着手] deps=['L-0005', 'L-0039', 'L-0047', 'L-0061', 'L-0062', 'L-0071', 'L-0188', 'L-0281', 'L-0314', 'L-0340'] 証明: ledger/proofs/L-0463.md
仮定: ['(1)：$K \\subseteq \\mathbb{P} = \\mathbb{N}^{\\mathbb{N}}$ は空でないコンパクト集合、$R \\subseteq \\mathbb{P} \\times K$ は任意の関係', '(2)：$M \\subseteq \\mathbb{R}$（部分空間位相）は可算な clopen 開基を持つ、$C \\subseteq C_k(\\mathbb{P}, M)$ は任意の部分空間']
$\mathbb{N} := \{0, 1, 2, \dots\}$、$\mathbb{P} := \mathbb{N}^{\mathbb{N}}$（離散 $\mathbb{N}$ の可算直積位相）、$Z := C_k(\mathbb{P}, \mathbb{R})$（コンパクト開位相、`[L-0047]`(2)）とする。(1)（コンパクトな受け皿を持つ関係制約の $\mathbf{0}$-CP 性）$K \subseteq \mathbb{P}$ を空でない任意のコンパクト集合、$R \subseteq \mathbb{P} \times K$ を任意の関係（非可算・非連続・非レトラクション可）とし、$F_R := \{f \in Z : \forall (x, y) \in R,\ |f(x)| \ge |f(y)|\}$（$Z$ の部分空間位相）とおく。このとき $F_R$ は $Z$ の閉部分空間で `Proj.IsM3(F_R)`、$\mathbf{0} \in F_R$ であり、$\mathbf{0}$ は $M = \mathbb{R}$、$F = F_R$、$n_0 = 0$、$G_n := \{f \in Z : \forall k \in K,\ |f(k)| < \lambda_n/2\}$、$G'_n := \{f \in Z : \forall k \in K,\ |f(k)| \le \lambda_n/2\}$（$\lambda_n$ は $2^{-n}$ 閾値列の初項）として `[L-0340]` の $(R^G_{\mathbf{0}})$ を満たす。したがって $\mathbf{0} \in C_{\mathrm{CP}}(F_R) \subseteq A_H(F_R) \subseteq \Pi(F_R)$ であり、とくに $A_H(F_R) \neq \emptyset$ かつ $\Pi(F_R) \neq \emptyset$。(2)（ゼロ次元値域の除外）$M \subseteq \mathbb{R}$（部分空間位相）が可算な clopen 開基を持つ（例：$\{0, 1\}, \mathbb{Z}, \mathbb{Q}, \{0\} \cup \{1/m : m \ge 1\}$）とき、$C_k(\mathbb{P}, M)$（`[L-0062]`(2) により $Z$ の部分空間位相と一致）の任意の部分空間 $C \subseteq C_k(\mathbb{P}, M)$ は $M_0$ 空間（clopen $\sigma$-CP 開基を持つ $T_3$ 空間）であり、とくに `Proj.IsM1(C)` および `Proj.IsM3(C)` である（したがって $A_H(C) = C_{\mathrm{CP}}(C) = \Pi(C) = C$）。

## X-0098 行き止まり
`[L-0268]` の CP 族 $\{W_b:b\in\mathbb B\}$ の跡 $\{W_b\cap F:b\in\mathbb B\}$ は、$C_k(\mathbb P,\mathbb R)$ の全ての閉部分空間 $F$ で CP である。
反例/理由: $b_k:=0^k{}^\frown1^\omega$、$\varepsilon_k:=2^{-k-1}$ とし、$h_k$ を、$\bigcup_{i<k}[0^i{}^\frown1]$ 上で $1+\varepsilon_k$、その他で $1-\varepsilon_k$ と定める。$F:=\{\mathbf 1\}\cup\{h_k:k\in\mathbb N\}$（収束列とその極限。コンパクトなので閉）では、$h_k\in W_{b_k}$、$i<k$ なら $h_k\notin W_{b_i}$、$\mathbf 1\notin W_{b_i}$ である。各 $W_{b_i}\cap F$ は $\mathbf 1$ を含まない有限集合だが、$\mathbf 1$ は $\bigcup_i(W_{b_i}\cap F)$ の閉包に属する。

## X-0107 行き止まり
$J$ を可算無限本の線分を持つ距離ハリネズミとするとき、$C_k(J,\mathbb R)$ は $M_3$ だが $M_1$ でない（より一般に、可分完備距離化可能な $X$ で $C_k(X,\mathbb R)$ が $M_1$ でないものがある）。
反例/理由: 存在しない（否定の証明）。任意の可分完備距離化可能な $X$ に対し $C_k(X,\mathbb R)$ は $M_3$ かつ $M_1$ である（候補 L-0326。依存: L-0323〜03、L-0062、L-0151、L-0267、L-0308）。同じ証明は、可分ノルム空間値で条件 (Γ)（(1-t)p+tf で閉じる）を満たす部分空間に通る。(Γ) を持たない閉部分空間、非凸な値域、完備でない定義域は扱っていない。

## X-0109 行き止まり
$C_k(\mathbb P,M)$（$M$ は可分距離化可能）の、$x$ ごとに値域を指定した部分空間 $\{f:\forall x,\ f(x)\in S_x\}$（より一般に clopen 集合上の貼り合わせで閉じた部分空間）の中に、$M_3$ で $M_1$ でないものが存在する。
反例/理由: 存在しない（否定の証明）。そのような部分空間は全て $M_3$ かつ $M_1$ である（候補 L-0328）。X-0099（区間型 $F_{[0,1]}$ など）と X-0103（値域の取り替え）を含む範囲の拡張。

## X-0161 行き止まり
$\mathbb{P} = \mathbb{N}^{\mathbb{N}}$ の空でないコンパクト集合 $K \subseteq \mathbb{P}$ と任意の関係 $R \subseteq \mathbb{P} \times K$ に対し、閉部分空間 $F_R := \{f \in C_k(\mathbb{P}, \mathbb{R}) : \forall (x, y) \in R,\ |f(x)| \ge |f(y)|\}$ が $A_H(F_R) = \emptyset$ または $\Pi(F_R) = \emptyset$ を満たすものが存在する。
反例/理由: 存在しない（否定の証明：`R39-P4/D-L6`(1)＝候補 `L-0463`。常に $\mathbf{0} \in C_{\mathrm{CP}}(F_R) \subseteq A_H(F_R) \subseteq \Pi(F_R)$ が成り立つ）。

