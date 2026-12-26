## L-0039 [非形式検証済み/形式検証済み] deps=[] 証明: ledger/proofs/L-0039.md
仮定: ['$\\mathbb{P} = \\mathbb{N}^{\\mathbb{N}}$ は離散空間 $\\mathbb{N}$ の可算積位相空間である。']
$\mathbb{P} := \mathbb{N}^{\mathbb{N}}$ を離散位相を持つ $\mathbb{N} = \{0, 1, 2, \dots\}$ の可算直積空間とし、有限列集合 $\mathbb{N}^{<\mathbb{N}} := \bigcup_{n \in \mathbb{N}} \mathbb{N}^n$（長さ $0$ の空列を $\langle\rangle$ と記す）の各元 $s \in \mathbb{N}^{<\mathbb{N}}$（長さ $|s| \in \mathbb{N}$）に対し基本円筒集合を $[s] := \{x \in \mathbb{P} : \forall i < |s|,\ x(i) = s(i)\}$（とくに $[\langle\rangle] = \mathbb{P}$）とおく。各 $x \in \mathbb{P}$ と $m \in \mathbb{N}$ に対し $x|_m := (x(0), \dots, x(m-1)) \in \mathbb{N}^m$（$x|_0 := \langle\rangle$）とおく。このとき以下が成り立つ：(1) 各 $[s]$（$s \in \mathbb{N}^{<\mathbb{N}}$）は $\mathbb{P}$ の clopen（開かつ閉）集合であり、$\{[s] : s \in \mathbb{N}^{<\mathbb{N}}\}$ は $\mathbb{P}$ の可算開基をなす。また任意の $s, t \in \mathbb{N}^{<\mathbb{N}}$ に対し $[s] \cap [t] \neq \emptyset$ ならば $|s| \le |t| \implies [t] \subseteq [s]$ かつ $|t| \le |s| \implies [s] \subseteq [t]$ が成り立つ；(2)（clopen 分離定理）$\mathbb{P}$ の任意の閉集合 $F$ と開集合 $W$ が $F \subseteq W$ を満たすならば、clopen 集合 $V \subseteq \mathbb{P}$ が存在して $F \subseteq V \subseteq W$ が成り立つ；(3)（コンパクト性特徴付け）部分集合 $K \subseteq \mathbb{P}$ がコンパクトであることと、$K$ が $\mathbb{P}$ の閉集合かつある $b \in \mathbb{N}^{\mathbb{N}}$ が存在して $K \subseteq K_b := \prod_{i \in \mathbb{N}} \{0, \dots, b(i)\}$ となることは同値である。

## L-0047 [非形式検証済み/未着手] deps=['L-0030', 'L-0039', 'L-0040'] 証明: ledger/proofs/L-0047.md
仮定: ['$\\mathbb{P} = \\mathbb{N}^{\\mathbb{N}}$ は離散空間 $\\mathbb{N}$ の可算直積空間であり、$C_k(\\mathbb{P}, \\mathbb{R})$ はコンパクト開位相 $\\tau_k$ を備える。']
$\mathbb{P} := \mathbb{N}^{\mathbb{N}}$（離散位相を持つ $\mathbb{N} = \{0, 1, 2, \dots\}$ の可算直積位相空間）、$\mathcal{K}(\mathbb{P})$ を $\mathbb{P}$ のコンパクト部分集合全体、$\mathcal{K}^*(\mathbb{P}) := \mathcal{K}(\mathbb{P}) \setminus \{\emptyset\}$、$\mathcal{O}^*(\mathbb{P})$ を $\mathbb{P}$ の非空な開かつ閉（clopen）部分集合全体とする。連続関数全体の集合 $C(\mathbb{P}, \mathbb{R})$ において、各 $f \in C(\mathbb{P}, \mathbb{R})$、$K \in \mathcal{K}(\mathbb{P})$、$\varepsilon > 0$ に対し $B(f; K, \varepsilon) := \{g \in C(\mathbb{P}, \mathbb{R}) : \forall x \in K,\ |g(x) - f(x)| < \varepsilon\}$ とおき、$\{B(f; K, \varepsilon) : K \in \mathcal{K}(\mathbb{P}),\ \varepsilon > 0\}$ を $f$ の基本開近傍系とする位相空間を $C_{\mathcal{K}(\mathbb{P})}(\mathbb{P}, \mathbb{R})$ と書く。また $C_k(\mathbb{P}, \mathbb{R})$ を $C(\mathbb{P}, \mathbb{R})$ にコンパクト開位相 $\tau_k$（準基 $\{W(K, U) : K \in \mathcal{K}(\mathbb{P}),\ U \subseteq \mathbb{R}\text{ 開}\}$、$W(K, U) := \{f \in C(\mathbb{P}, \mathbb{R}) : f(K) \subseteq U\}$）を入れた空間とし、$\mathbf{0} \in C(\mathbb{P}, \mathbb{R})$ を恒等的に $0$ をとる定数関数とする。また位相空間が非 $\sigma$-離散であるとは、可算個の離散部分空間の和として表せないことをいう。各 $K \in \mathcal{K}^*(\mathbb{P})$ に対し累積最大値列 $\tilde{b}_K(i) := \max_{0 \le j \le i} \max_{x \in K} x(j)$ により $\varphi(K) := \{y \in \mathbb{P} : \forall i \in \mathbb{N},\ y(i) \le \tilde{b}_K(i)\}$ とおくと、次が成り立つ：(1) $\varphi : \mathcal{K}^*(\mathbb{P}) \to \mathcal{K}^*(\mathbb{P})$ は well-defined（$K \subseteq \varphi(K) \in \mathcal{K}^*(\mathbb{P})$）であり、さらに有限木 $T_V$ から構成される非空有限集合値写像 $\Phi : \mathcal{O}^*(\mathbb{P}) \to \mathcal{K}^*(\mathbb{P})$ であって、すべての $V \in \mathcal{O}^*(\mathbb{P})$ で $\Phi(V) \subseteq V$ かつすべての $K \in \mathcal{K}^*(\mathbb{P})$ で $V \cap K \neq \emptyset \implies \varphi(K) \cap \Phi(V) \neq \emptyset$ を満たすものが存在する；(2) したがって $C_k(\mathbb{P}, \mathbb{R})$ は $C_{\mathcal{K}(\mathbb{P})}(\mathbb{P}, \mathbb{R})$ と位相が一致し、非可算・非 $\sigma$-離散・$\mathbf{0}$ において非第一可算な $T_3$ 空間であり、かつ $M_3$ 空間（`Proj.IsM3`）である。

## L-0267 [非形式検証済み/形式検証済み] deps=[] 証明: ledger/proofs/L-0267.md
仮定: ['$A\\subseteq\\mathbb N^{<\\mathbb N}$ は条件 (∗) を満たす。', '$b$ は非減少列に限る（この制限は外せない。`[X-0096]` を参照）。']
$\mathbb N=\{0,1,2,\dots\}$、$\mathbb N^{<\mathbb N}$ を $\mathbb N$ の有限列全体（空列を含む）とする。有限列 $s$ の長さを $|s|$、$x\in\mathbb N^{\mathbb N}$ の長さ $n$ の始切片を $x|_n$ と書き、$s\subseteq t$ は「$s$ は $t$ の始切片である」（等号を含む）を意味する。$\mathbb B:=\{b\in\mathbb N^{\mathbb N}:\forall i,\ b(i)\le b(i+1)\}$（非減少列）とし、$b\in\mathbb B$ に対し $T_b:=\{s\in\mathbb N^{<\mathbb N}:\forall i<|s|,\ s(i)\le b(i)\}$ とおく。$A\subseteq\mathbb N^{<\mathbb N}$ が次の条件 (∗) を満たすとする。
(∗) 任意の $x\in\mathbb N^{\mathbb N}$ に対し、すべての $n\in\mathbb N$ で $\{s\in A:x|_n\subseteq s\}$ が無限集合ならば、ある $n\in\mathbb N$ で $x|_n\in A$。
このとき、有限集合 $F\subseteq A$ が存在して、すべての $b\in\mathbb B$ について $T_b\cap A\neq\emptyset\Rightarrow T_b\cap F\neq\emptyset$ が成り立つ。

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

## L-0284 [非形式検証済み/未着手] deps=['L-0002', 'L-0005', 'L-0007', 'L-0188'] 証明: ledger/proofs/L-0284.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）である。', '(1) では $X$ が $\\sigma$-CP $\\pi$-基 $\\mathcal B$ を持ち、$p$ は $X$ の孤立点でない。', '(2) では $p$ のある開近傍 $W$ が $\\sigma$-CP $\\pi$-基を持ち、$\\pi_{\\mathrm{cl}}(p,X)<\\mathfrak d$ である（$p$ は孤立点でもよい）。']
$\mathbb N=\{0,1,2,\dots\}$ とし、CP 族は単一の閉包保存族、$A_H(\cdot)$ は `[L-0188]` の定義による。位相空間 $X$ と $p\in X$ について、次のように定める。
・$X$ の $\sigma$-CP $\pi$-基とは、開集合の族 $\mathcal B=\bigcup_{n\in\mathbb N}\mathcal B_n$（各 $\mathcal B_n$ は CP）で、$X$ の全ての空でない開集合 $U$ に対し $\emptyset\neq B\subseteq U$ となる $B\in\mathcal B$ があるものをいう（$\sigma$-CP 開基は $\sigma$-CP $\pi$-基である）。
・$\pi_{\mathrm{cl}}(p,X)$ を、次を満たす開集合の族 $\mathcal P$ の濃度の最小値とする：全ての $P\in\mathcal P$ で $p\in\operatorname{cl}_X(P)$、かつ $p$ の任意の開近傍 $O$ に対し $P\subseteq O$ となる $P\in\mathcal P$ がある（$\mathcal P$ の CP 性は求めない。$p$ の開近傍基はこの条件を満たすので、$\pi_{\mathrm{cl}}(p,X)$ は $p$ の指標以下である）。
・$\mathfrak d$ は、支配的な族 $\mathcal D\subseteq\mathbb N^{\mathbb N}$ の濃度の最小値とする。$\mathcal D$ が支配的とは、全ての $h\in\mathbb N^{\mathbb N}$ に対し、有限個を除く全ての $k$ で $h(k)\le\psi(k)$ となる $\psi\in\mathcal D$ があることをいう。
(1) $(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）、$\mathcal B=\bigcup_n\mathcal B_n$ を $X$ の $\sigma$-CP $\pi$-基、$p\in X$ を孤立点でない点とする。このとき、互いに素な開集合の列 $(A_k)_{k\in\mathbb N}$ が存在して次が成り立つ。
　(a) 全ての $k$ で $p\notin A_k$ であり、全ての $x\in X\setminus\{p\}$ は、有限個の $A_k$ としか交わらない開近傍を持つ。
　(b) $P\in\tau$ が $p\in\operatorname{cl}_X(P)$ を満たすならば、$\{k:P\cap A_k\neq\emptyset\}$ は無限集合である。
　(c) $n\in\mathbb N$、$U\in\tau$ に対し $H_n(U):=\bigcup\{B\in\mathcal B_0\cup\dots\cup\mathcal B_n:B\subseteq U\}$ とおき、$g\in\mathbb N^{\mathbb N}$ と $p$ の開近傍 $O$ に対し $W_g(O):=\bigcup_kH_{g(k)}(O\cap A_k)$ とおく。一つの $g$ について、$p$ の全ての開近傍 $O$ で $W_g(O)\neq\emptyset$ となるならば、$p\in A_H(X)$ である。
(2) $(X,\tau)$ を $M_3$ 空間、$p\in X$、$W$ を $p$ の開近傍とする。部分空間 $W$ が $\sigma$-CP $\pi$-基を持ち、かつ $\pi_{\mathrm{cl}}(p,X)<\mathfrak d$ ならば、$p\in A_H(X)$ である。
（全ての $M_3$ 空間が $\sigma$-CP $\pi$-基を持つかどうかは主張しない。）

## L-0285 [非形式検証済み/未着手] deps=['L-0002', 'L-0005', 'L-0188', 'L-0271', 'L-0277', 'L-0281'] 証明: ledger/proofs/L-0285.md
仮定: ['(1)(2) では $(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\\emptyset$ を許す）である。', '(1) では $s\\in K_H(X)$ である。', '(3) は仮定のない同値である。']
空間 $Z$ に対し、$A_H(Z)$ と $K_H(Z)=Z\setminus A_H(Z)$ は `[L-0188]` の定義による。部分集合には部分空間位相を入れる。$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）とする。
(1) 各 $s\in K_H(X)$ に対し、$X$ の閉集合 $C$ で、$s\in C\subseteq K_H(X)$ かつ $A_H(C)=\emptyset$ となるものが存在する（$A_H(C)$ は部分空間 $C$ についてとる。$C$ は `[L-0005]` より空でない $M_3$ 空間である）。
(2) この $X$ について、次の 2 条件は同値である。(a) $X$ の全ての閉部分空間が $M_1$ 空間（`Proj.IsM1`）である。(b) $X$ の空でない全ての閉部分空間 $C$ で $A_H(C)\neq\emptyset$。
(3) 次の 2 命題は同値である（位相空間は `SPEC.md` §10 の通り `Type 0` に固定する）。(a) 全ての $M_3$ 空間は $M_1$ 空間である（`SPEC.md` §1 の肯定命題）。(b) 空でない全ての $M_3$ 空間 $Y$ で $A_H(Y)\neq\emptyset$。
（(2) と (3) は同値を述べるだけで、(a)、(b) のどれが成り立つかは主張しない。$K_H(X)\neq\emptyset$ となる $M_3$ 空間や、$A_H(Y)=\emptyset$ となる空でない $M_3$ 空間 $Y$ が存在するかどうかも主張しない。）

## L-0311 [非形式検証済み/未着手] deps=['L-0039', 'L-0062', 'L-0151', 'L-0308', 'L-0309', 'L-0310'] 証明: ledger/proofs/L-0311.md
仮定: ['M は可分距離化可能']
$\mathbb P=\mathbb N^{\mathbb N}$ とする。任意の可分距離化可能空間 $M$（$M=\emptyset$ を許す。完備性は不要）について、コンパクト開位相の $C_k(\mathbb P,M)$ は $M_3$ 空間かつ $M_1$ 空間（`Proj.IsM1`）であり、その全ての点は単一の閉包保存開近傍基を持つ。

## L-0314 [非形式検証済み/未着手] deps=['L-0188', 'L-0313'] 証明: ledger/proofs/L-0314.md
仮定: ['X は M₃ 空間（空でもよい）']
$X$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）とする。CP とは、任意の部分族の和の閉包が各元の閉包の和に等しいことをいう。$\sigma$-CP $\pi$-基とは、開集合の族 $\bigcup_{n\in\mathbb N}\mathcal B_n$（各 $\mathcal B_n$ は CP）で、全ての空でない開集合が空でない元を含むものをいう。$\Pi(X)$ を次を満たす点 $p$ の全体とする：開集合の族 $\bigcup_n\mathcal Q_n$（各 $\mathcal Q_n$ は CP）があり、$p$ の全ての開近傍が空でない元を含む。$A_H(X)$ は [L-0188] の定義とする。このとき次が成り立つ。
(1) $\Pi(X)$ は閉集合である。
(2) $\operatorname{cl}A_H(X)\subseteq\Pi(X)$。
(3) 次の 3 条件は同値である：$X$ が $\sigma$-CP $\pi$-基を持つ；$\Pi(X)=X$；$\Pi(X)$ が $X$ で稠密。
とくに $A_H(X)$ が稠密ならば $X$ は $\sigma$-CP $\pi$-基を持つ。

## L-0324 [非形式検証済み/未着手] deps=['L-0005', 'L-0062', 'L-0308', 'L-0323'] 証明: ledger/proofs/L-0324.md
仮定: ['$X$ は可分完備距離化可能', '$M$ は可分距離化可能']
$X$ を可分完備距離化可能な空間（$X=\emptyset$ を許す）、$M$ を可分距離化可能な空間（$M=\emptyset$ を許す。完備性は不要）とする。このときコンパクト開位相の $C_k(X,M)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）であり、その任意の部分空間も $M_3$ 空間である。

## L-0341 [非形式検証済み/未着手] deps=[] 証明: ledger/proofs/L-0341.md
仮定: ['$a,b\\in\\mathbb R$、$s\\in[0,1/2]$', '(ii)(iv) では $a\\neq0$', "(iv) では $|a'|=|a|$、$|b'|\\le|b|$、$ab\\ge0$（$a'b'$ の符号は問わない）"]
$a,v\in\mathbb R$ に対し $c(a,v):=\max(-|a|,\min(|a|,v))$ とおく。$a,b\in\mathbb R$、$s\in[0,1/2]$ とし、$w:=a+s\,c(a,b-a)$、$w':=(1-s)a$ とおく。また $a\neq0$ のとき、$ab\ge0$ なら $d(a,b):=\min(|a|,|b|-|a|)$、$ab<0$ なら $d(a,b):=-|a|$ と定める。このとき次が成り立つ。
(i) $c$ は $\mathbb R^2$ 上で連続で、$|c(a,b-a)|=\min(|a|,|b-a|)$。$a=0$ なら $w=w'=0$。
(ii) $a\ne0$ なら $w,w'$ は $a$ と同符号で、$|w|=|a|+s\,d(a,b)$、$|w'|=(1-s)|a|$、$-|a|\le d(a,b)\le|a|$。とくに $(1-s)|a|\le|w|\le(1+s)|a|$。
(iii) $|w-b|=|a-b|-s\min(|a|,|a-b|)$、$|w'-b|\le|a-b|+s|a|$。
(iv) $a',b'\in\mathbb R$ が $|a'|=|a|\ne0$、$|b'|\le|b|$ を満たし、$ab\ge0$ ならば、$d(a',b')\le d(a,b)$。

## L-0346 [非形式検証済み/未着手] deps=['L-0039'] 証明: ledger/proofs/L-0346.md
仮定: ['$h:\\mathbb P\\to\\mathbb P$ は連続で $h\\circ h=h$', '(2) では (H)：どの円筒 $[s]$ の像 $h([s])$ も $\\mathbb P$ のコンパクト集合に含まれない']
**記号。** $\mathbb N=\{0,1,2,\dots\}$、$\mathbb P=\mathbb N^{\mathbb N}$（離散空間 $\mathbb N$ の可算積）、$Z=C_k(\mathbb P,\mathbb R)$（コンパクト開位相）。有限列 $s\in\mathbb N^{<\mathbb N}$ に対し $[s]:=\{x\in\mathbb P:s\text{ は }x\text{ の始切片}\}$、$z_s:=s^\frown0^\omega$、$D:=\{z_s:s\in\mathbb N^{<\mathbb N}\}$、$D_s:=D\cap[s]$。$h:\mathbb P\to\mathbb P$ を $h\circ h=h$ を満たす連続写像とし、$F_h:=\{f\in Z:\forall x\in\mathbb P,\ |f(x)|\ge|f(h(x))|\}$ とおく。（これは、空でない閉集合 $K$ への連続レトラクション $h$ を考えることと同じである。$K:=h(\mathbb P)=\{x:h(x)=x\}$ は空でない閉集合で、$h|_K=\mathrm{id}_K$。）
**主張。**
(1) $V'\subseteq\mathbb P$ が clopen ならば、$N:=h^{-1}(V')$ は clopen で、全ての $y\in\mathbb P$ で $y\in N\iff h(y)\in N$。さらに $f_1,f_2\in F_h$ に対し、$N$ 上 $f_1$、$\mathbb P\setminus N$ 上 $f_2$ である写像は $F_h$ に属する。
(2) $h$ が次の (H) を満たすとする。(H)：全ての $s\in\mathbb N^{<\mathbb N}$ について、$h([s])$ は $\mathbb P$ のどのコンパクト集合にも含まれない。このとき、任意のコンパクト集合 $C\subseteq\mathbb P$（空を許す）と有限集合 $J\subseteq\mathbb N^{<\mathbb N}$（空を許す）に対し、点 $p_s\in D_s$（$s\in J$）と clopen 集合 $V'\subseteq\mathbb P$ があって、$N:=h^{-1}(V')$ は全ての $p_s$（$s\in J$）を含み、$N\cap C=\emptyset$ である。とくに $p_s\in D_s\setminus C$。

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

## L-0448 [非形式検証済み/未着手] deps=['L-0004', 'L-0005', 'L-0107', 'L-0146', 'L-0287', 'L-0312', 'L-0314', 'L-0332'] 証明: ledger/proofs/L-0448.md
仮定: ['位相空間はいずれも `Type 0` のもの（空空間を許す）', 'ZFC の選択公理（`Classical.choice`）を使用する']
位相空間は `Type 0` のものとする（空空間を許す）。空間が可分とは高々可算な稠密部分集合を持つことをいう。$2^\omega := \{0, 1\}^{\mathbb{N}}$（離散 $\{0, 1\}$ の可算直積位相）、$\mathfrak{S}_{2^\omega}$ を $2^\omega$ への連続単射を持つ可分 $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、空空間を許す）全体とし、$\Pi(\cdot)$・$\sigma$-CP $\pi$-基は `[L-0314]` の定義による。このとき次の 6 命題は互いに同値である（真偽は主張しない）：
- (M1) 空でない全ての可算ネットワークを持つ $M_3$ 空間 $X$ で $\Pi(X) \neq \emptyset$。
- (M2) 空でない全ての可分 $M_3$ 空間 $X$ で $\Pi(X) \neq \emptyset$。
- (M3) 全ての可分な $M_3$ 空間 $X$ は $\sigma$-CP $\pi$-基を持つ。
- (M4) 全ての可分な $M_3$ 空間 $X$ で $\Pi(X) = X$。
- (M5) 空でない全ての $F \in \mathfrak{S}_{2^\omega}$ で $\Pi(F) \neq \emptyset$。
- (M6) 全ての可分 $M_3$ 空間 $X$ と、$X$ の閉集合からなる単一 CP 族 $\mathcal{Q}$ に対し、開集合からなる $\sigma$-CP 族 $\mathcal{L} = \bigcup_{n \in \mathbb{N}} \mathcal{L}_n$ が存在して、$\operatorname{int}_X Q \neq \emptyset$ を満たす全ての $Q \in \mathcal{Q}$ に対し $\emptyset \neq L \subseteq \operatorname{int}_X Q$ となる $L \in \mathcal{L}$ が存在する。

## L-0449 [非形式検証済み/未着手] deps=['L-0039', 'L-0312', 'L-0314'] 証明: ledger/proofs/L-0449.md
仮定: ['位相空間は `Type 0` のもの', '(a) 任意位相空間と高々可算開族 $\\mathcal{T}$', '(b) 空でない可算ネットワーク $M_3$ 空間で $\\Pi(X) = \\emptyset$、可算閉ネットワーク $\\mathcal{M}$', '(c) 空でない位相空間 $(F, \\tau_F)$ で $\\Pi(F) = \\emptyset$、連続写像 $\\iota : F \\to 2^\\omega$']
位相空間は `Type 0` のものとする。$\Pi(\cdot)$ は `[L-0314]`（一般位相空間では `[L-0312]`）の定義による。$2^\omega := \{0, 1\}^{\mathbb{N}}$（離散 $\{0, 1\}$ の可算直積位相）とする。
- (a) $(X, \tau)$ を任意の位相空間（分離公理不要、$X = \emptyset$ を許す）、$\mathcal{T} \subseteq \tau$ を高々可算な開集合族とする。$G(\mathcal{T}) := \{p \in X : \forall O \in \tau,\ (p \in O \implies \exists T \in \mathcal{T},\ \emptyset \neq T \subseteq O)\}$ とおくと $G(\mathcal{T}) \subseteq \Pi(X)$。また $\Pi(X) = \emptyset$ ならば、任意の $p \in X$ に対しある $V_p \in \tau$（$p \in V_p$）が存在して、$\mathcal{T}$ の空でないどの元も $V_p$ に含まれない。
- (b) $(X, \tau)$ を空でない可算ネットワークを持つ $M_3$ 空間で $\Pi(X) = \emptyset$ を満たすものとし、$\mathcal{M}$ を $X$ の任意の可算閉ネットワーク（全ての元が閉集合である高々可算なネットワーク）とする。このとき空でない開集合 $V \subseteq X$ が存在して、$\mathcal{M}_V := \{M \in \mathcal{M} : M \subseteq V\}$ は部分空間 $V$ の可算閉ネットワークであり、かつ全ての $M \in \mathcal{M}_V$ は $X$ および $V$ において疎閉集合（閉集合かつ内部が空）である。
- (c) $(F, \tau_F)$ を空でない任意の位相空間で $\Pi(F) = \emptyset$ を満たし、連続写像 $\iota : F \to 2^\omega$ を持つものとし、$\tau_0 := \{\iota^{-1}(W) : W \subseteq 2^\omega \text{ 開}\} \subseteq \tau_F$ を $\iota$ により誘導される位相とする。このとき、(i) 任意の空でない $U \in \tau_F$ と任意の $p \in U$ に対し、$p \in W_p \subseteq U$ を満たす $W_p \in \tau_F$ が存在して、全ての $W \in \tau_F$（$W \subseteq W_p$）は $(U, \tau_0|_U)$ において内部が空（同値に $U \setminus W$ は $(U, \tau_0|_U)$ で稠密）である。(ii) 恒等写像 $\mathrm{id} : (F, \tau_0) \to (F, \tau_F)$ は至る所不連続である。

## L-0450 [非形式検証済み/未着手] deps=['L-0107', 'L-0146', 'L-0314', 'L-0449'] 証明: ledger/proofs/L-0450.md
仮定: ['$(X, \\tau)$ は `Type 0` の位相空間で可算ネットワーク $\\mathcal{M}$ を持つ（(4) と (5) 後半ではさらに $M_3$ かつ閉 $\\sigma$-CP 準基 $\\mathcal{Q} = \\bigcup_n \\mathcal{Q}_n$ を持つ）', 'ZFC の選択公理（`Classical.choice`）を使用する']
$(X, \tau)$ を可算ネットワーク $\mathcal{M}$ を持つ `Type 0` の位相空間（分離公理不要、$X = \emptyset$ を許す）、$\mathcal{Q}$ を $X$ の閉集合からなる単一 CP 族（$\mathcal{Q} = \emptyset$ を許す）とする。各 $x \in X$ に対し $\mathcal{Q}(x) := \{Q \in \mathcal{Q} : x \in Q\}$、$V_{\mathcal{Q}}(x) := X \setminus \bigcup \{Q \in \mathcal{Q} : x \notin Q\}$ とおき、同値関係 $x \sim_{\mathcal{Q}} y \iff \mathcal{Q}(x) = \mathcal{Q}(y)$ の同値類（原子）全体を $P := X / {\sim_{\mathcal{Q}}}$ とする。各原子 $E \in P$ に対し $\mathcal{Q}_E := \mathcal{Q}(x)$（$x \in E$ に依らない）および $H_E := \bigcap \mathcal{Q}_E$（$\mathcal{Q}_E = \emptyset$ のときは $H_E := X$）とおく。このとき：
1. 各 $x \in X$ で $V_{\mathcal{Q}}(x)$ は $x$ を含む開集合であり、全ての $y \in X$ で $y \in V_{\mathcal{Q}}(x) \iff \mathcal{Q}(y) \subseteq \mathcal{Q}(x)$。
2. $P$ は高々可算集合である。
3. 各 $E \in P$ で $H_E$ は $X$ の閉集合、$E = H_E \cap V_{\mathcal{Q}}(x)$（$x \in E$）は局所閉集合（閉集合と開集合の共通部分）である。また各 $Q \in \mathcal{Q}$ に対し $Q = \bigcup \{E \in P : E \subseteq Q\} = \bigcup \{H_E : E \in P,\ E \subseteq Q\}$。
4. さらに $(X, \tau)$ が $M_3$ 空間で $\mathcal{Q} = \bigcup_{n \in \mathbb{N}} \mathcal{Q}_n$ が閉集合からなる $\sigma$-CP 準基であるとする。各 $\mathcal{Q}_n$ の原子全体を $P_n$、各 $E \in P_n$ に対し $H^{(n)}_E := \bigcap \mathcal{Q}_{n, E}$（$\mathcal{Q}_{n, E} = \emptyset$ なら $X$）、$\mathcal{H}_n := \{H^{(n)}_E : E \in P_n,\ \mathcal{Q}_{n, E} \neq \emptyset\}$ とおくと、$\mathcal{H} := \bigcup_{n \in \mathbb{N}} \mathcal{H}_n$ は $X$ の可算閉ネットワークである。また、もし $X \neq \emptyset$ かつ $\Pi(X) = \emptyset$（`[L-0314]` の定義）ならば、空でない開集合 $V \subseteq X$ が存在して、全ての $n \in \mathbb{N}$ と全ての $Q \in \mathcal{Q}_n$（$Q \subseteq V$）について、$\{E \in P_n : E \subseteq Q\}$ の全ての元 $E$ で $H^{(n)}_E$ および $\operatorname{cl}_X E$ が $X$ の疎閉集合であり、さらに $\operatorname{int}_X Q \neq \emptyset$ ならば $\{E \in P_n : E \subseteq Q\}$ は可算無限集合である。
5. 一般の単一閉 CP 族 $\mathcal{Q}$ において、$P$ 上の二項関係 $[x] \le [y] \iff \mathcal{Q}(y) \subseteq \mathcal{Q}(x)$ は半順序であり、上向き集合（$a \in W \land a \le b \implies b \in W$）を開集合とする Alexandrov 位相を $P$ に入れると、自然な射影 $q : X \to P$（$q(x) := [x]$）は連続写像である。さらに $P$ の下向き集合（$b \in D \land a \le b \implies a \in D$）全体の引き戻し族 $\{q^{-1}(D) : D \subseteq P \text{ 下向き}\}$ は $\mathcal{Q}$ を含む $X$ の閉集合からなる単一 CP 族である。また (4) の仮定の下では、$q_n : X \to P_n$ から定まる直積写像 $(q_n)_{n \in \mathbb{N}} : X \to \prod_{n \in \mathbb{N}} P_n$ は連続単射である。

## L-0451 [非形式検証済み/未着手] deps=['L-0039', 'L-0047', 'L-0341'] 証明: ledger/proofs/L-0451.md
仮定: ['$K \\subseteq \\mathbb{P}$ は空でない閉集合、$h : \\mathbb{P} \\to K$ は連続レトラクション、$p \\in F_h$']
$\mathbb{N} := \{0, 1, 2, \dots\}$、$\mathbb{P} := \mathbb{N}^{\mathbb{N}}$（離散 $\mathbb{N}$ の可算直積位相）、$Z := C_k(\mathbb{P}, \mathbb{R})$（コンパクト開位相、`[L-0047]`(2)）、$K \subseteq \mathbb{P}$ を空でない閉集合、$h : \mathbb{P} \to K$ を連続レトラクション（$h|_K = \mathrm{id}_K$；包含と合成し $h : \mathbb{P} \to \mathbb{P}$ とみなす）、$F_h := \{f \in Z : \forall x \in \mathbb{P},\ |f(x)| \ge |f(h(x))|\}$（部分空間位相）、$p \in F_h$ とする。各 $f \in Z, x \in \mathbb{P}$ に対し $u_f(x) := |f(x) - p(x)|$、$v_f(x) := |f(x) - p(x)| - \max(0, |f(h(x))| - |p(x)|)$ とおく。$\Theta' > 0$ に対する $\Theta'$ 閾値列とは $0 < \lambda < \theta_0 < \eta_0 < \theta_1 < \eta_1 < \cdots < \Theta'$ かつ $\lim_{k \to \infty} \theta_k = \Theta'$ を満たす実数列をいい、値集合を $\Sigma = \{\lambda\} \cup \{\theta_k, \eta_k : k \in \mathbb{N}\}$ と書く。このとき次が成り立つ。
(A1) 全 $f \in F_h, x \in \mathbb{P}$ で $0 \le v_f(x) \le u_f(x) \le v_f(x) + u_f(h(x))$。
(A2) 全 $f \in Z, x \in K$ で $v_f(x) \le u_f(x)$。
(A3) 全 $f, g \in Z, x \in \mathbb{P}$ で $|u_g(x) - u_f(x)| \le |g(x) - f(x)|$ および $|v_g(x) - v_f(x)| \le |g(x) - f(x)| + |g(h(x)) - f(h(x))|$。
(A4) 各 $f \in Z$ で $x \mapsto u_f(x), v_f(x)$ は $\mathbb{P}$ 上連続；各 $x \in \mathbb{P}$ で $f \mapsto u_f(x), v_f(x)$ は $Z$ 上連続；各空でないコンパクト $M \subseteq \mathbb{P}$ で $f \mapsto \max_{x \in M} u_f(x)$ は $Z$ 上連続。
(A5) 全 $x \in \mathbb{P}$ で $u_p(x) = v_p(x) = 0$。
(B1) 任意の $\Theta > 0$ と高々可算集合 $A \subseteq \mathbb{P}$ に対し、$E_1 := \{|p(q)| : q \in A\}$、$2E_1 := \{2r : r \in E_1\}$、$E := \{|p(q)| + |p(h(q))| : q \in A\}$、$\Theta_0 := \Theta/4$、$\Theta_1 := 3\Theta/4$ とおくとき、$\Theta_0$ 閾値列 $\Sigma^{(0)}$ と $\Theta_1$ 閾値列 $\Sigma^{(1)}$ が存在して、(i) $\Theta_0 < \lambda_1 < \Theta/2 < \Theta_1$（とくに $\lambda_1 \in (3\Theta/8, \Theta/2)$）、(ii) 条件 (T)：$(\Sigma^{(0)} \cup \Sigma^{(1)}) \cap (E_1 \cup 2E_1) = \emptyset$ かつ全 $\sigma, \sigma' \in \Sigma^{(0)} \cup \Sigma^{(1)}$（$\sigma = \sigma'$ を含む）で $\sigma + \sigma' \notin E$、(iii) 各 $r \in \{0, 1\}$ と全 $u < \Theta_r$ で $\{\sigma \in \Sigma^{(r)} : \sigma \ge u\}$ が最小元を持つ。
(B2)（ゼロ回避 clopen バンプ）$f \in F_h$、$\lambda_0 > 0$、$s_1 \in (0, 1/2]$、$t > 0$ で $4t < \lambda_0/4$ とする。このとき $\tilde{f} \in F_h$ が存在して、(i) 全 $x \in \mathbb{P}$ で $|\tilde{f}(x)| = \max(|f(x)|, 2t) \ge 2t > 0$（$|f(x)| \ge 2t$ なら $\tilde{f}(x) = f(x)$）、(ii) 全 $x \in \mathbb{P}$ で $|\tilde{f}(x) - f(x)| < 4t$、(iii) $w(y) := \tilde{f}(y) + s_1\,c(\tilde{f}(y), p(y) - \tilde{f}(y))$（$c(a, v) := \max(-|a|, \min(|a|, v))$、`[L-0341]`）とおくとき、$u_f(y) \ge \lambda_0/2$ ならば $|w(y) - p(y)| < u_f(y)$。

## L-0452 [非形式検証済み/未着手] deps=['L-0039', 'L-0047', 'L-0267', 'L-0323', 'L-0451'] 証明: ledger/proofs/L-0452.md
仮定: ['$K \\subsetneq \\mathbb{P}$ は空でない閉集合、$h : \\mathbb{P} \\to K$ は連続レトラクション、$p \\in F_h$']
$\mathbb{N} := \{0, 1, 2, \dots\}$、$\mathbb{P} := \mathbb{N}^{\mathbb{N}}$、$\mathbb{B} := \{b \in \mathbb{N}^{\mathbb{N}} : \forall i,\ b(i) \le b(i+1)\}$、$K_b := \prod_i \{0, \dots, b(i)\}$、$T_b := \{s \in \mathbb{N}^{<\mathbb{N}} : \forall i < |s|,\ s(i) \le b(i)\}$、$Z := C_k(\mathbb{P}, \mathbb{R})$ とし、$\mathbb{P}$ 上の超距離を $d(x, y) := 2^{-\min\{i \in \mathbb{N} : x(i) \neq y(i)\}}$（$x \neq y$）、$d(x, x) := 0$ と定める。$K \subsetneq \mathbb{P}$ を空でない閉集合、$h : \mathbb{P} \to K$ を連続レトラクション、$p \in F_h$、$u_f$ を `[L-0451]` のものとする。このとき、空でない閉集合族 $\{F_s \subseteq K : s \in \mathbb{N}^{<\mathbb{N}}\}$、連続全射 $q : \mathbb{P} \to K$、各 $s \in \mathbb{N}^{<\mathbb{N}}$ に対する可算稠密集合 $D^{(0)}_s \subseteq F_s$ と全射番号づけ $\mathbb{N} \to D^{(0)}_s$（$i \mapsto y^{(0), s}_i$、重複可）が存在し、$D^{(0)} := \bigcup_{s \in \mathbb{N}^{<\mathbb{N}}} D^{(0)}_s \subseteq K$（可算）、$z^{(0)}_s := q(s^\frown 0^\omega) \in F_s$ とおくとき次が成り立つ。
(0) $F_{\langle\rangle} = K$、$F_s = \bigcup_{j \in \mathbb{N}} F_{s^\frown j}$、$|s| \ge 1 \implies \operatorname{diam}_d(F_s) \le 2^{-|s|}$、全 $x \in \mathbb{P}$ で $\bigcap_{m \in \mathbb{N}} F_{x|_m} = \{q(x)\}$、かつ任意のコンパクト集合 $L \subseteq K$ に対し $L \subseteq q(K_a)$ なる $a \in \mathbb{B}$ が存在する。
さらに任意の $\Theta_0 > 0$ と $\Theta_0$ 閾値列 $\Sigma^{(0)} = \{\lambda_0\} \cup \{\theta^{(0)}_k, \eta^{(0)}_k : k \in \mathbb{N}\}$ に対し、$F_s$ が非コンパクトのときは
$L^{(0), k}_s := \{f \in Z : \exists m \in \mathbb{N},\ u_f(y^{(0), s}_m) < \lambda_0 \land \forall i < m,\ u_f(y^{(0), s}_i) < \eta^{(0)}_k\}$、
$N^{(0), k}_s := \{f \in Z : \exists m \in \mathbb{N},\ u_f(y^{(0), s}_m) > \eta^{(0)}_k \land \forall i < m,\ u_f(y^{(0), s}_i) > \lambda_0\}$、
$F_s$ がコンパクトのときは $L^{(0), k}_s := \{f \in Z : \max_{F_s} u_f < \eta^{(0)}_k\}$、$N^{(0), k}_s := \{f \in Z : \max_{F_s} u_f > \eta^{(0)}_k\}$ とおき、$\kappa^{(0)}_f(\langle\rangle) = \bar\kappa^{(0)}_f(\langle\rangle) = 0$、$f \in L^{(0), \kappa^{(0)}_f(s)}_s$ なら $\kappa^{(0)}_f(s^\frown j) = \kappa^{(0)}_f(s) + 1$（そうでなければ $\kappa^{(0)}_f(s)$）、$f \notin N^{(0), \bar\kappa^{(0)}_f(s)}_s$ なら $\bar\kappa^{(0)}_f(s^\frown j) = \bar\kappa^{(0)}_f(s) + 1$（そうでなければ $\bar\kappa^{(0)}_f(s)$）と再帰的に定め、$\mathrm{Bad}^{(0)}(f) := \{s \in \mathbb{N}^{<\mathbb{N}} : u_f(z^{(0)}_s) > \theta^{(0)}_{\bar\kappa^{(0)}_f(s)}\}$、$W^{(0)}_a := \{f \in Z : (\forall s \in T_a,\ u_f(z^{(0)}_s) < \theta^{(0)}_{\kappa^{(0)}_f(s)}) \land (\forall x \in K_a,\ \exists m \in \mathbb{N},\ u_f(q(x)) < \theta^{(0)}_{\kappa^{(0)}_f(x|_m)})\}$ とおく。このとき：
(1) 各 $L^{(0), k}_s, N^{(0), k}_s$ は $Z$ で開で $L^{(0), k}_s \cap N^{(0), k}_s = \emptyset$。$k \le k'$ なら $L^{(0), k}_s \subseteq L^{(0), k'}_s$ かつ $N^{(0), k'}_s \subseteq N^{(0), k}_s$。$s \subseteq t$ なら $\kappa^{(0)}_f(s) \le \kappa^{(0)}_f(t)$ かつ $\bar\kappa^{(0)}_f(s) \le \bar\kappa^{(0)}_f(t)$。
(2) 各 $W^{(0)}_a$ は $Z$ で開であり、$\{f \in Z : \forall y \in q(K_a),\ u_f(y) < \theta^{(0)}_0\} \subseteq W^{(0)}_a \subseteq \{f \in Z : \forall y \in q(K_a),\ u_f(y) < \Theta_0\}$、とくに $p \in W^{(0)}_a$。
(3) 任意の $f \in Z$ と $x \in \mathbb{P}$ について、全 $m \in \mathbb{N}$ で $x|_m \notin \mathrm{Bad}^{(0)}(f)$ ならば、(D1) ある $m \in \mathbb{N}$ で $u_f(q(x)) < \theta^{(0)}_{\bar\kappa^{(0)}_f(x|_m)}$（とくに $u_f(q(x)) < \Theta_0$）、かつ (D2) ある $m \in \mathbb{N}$ で $x|_m \subseteq s$ なる全 $s \in \mathbb{N}^{<\mathbb{N}}$ が $\mathrm{Bad}^{(0)}(f)$ に属さない。
(4) 任意の $f \in Z$ と $\mathcal{A} \subseteq \mathbb{B}$ について、全 $a \in \mathcal{A}$ で $T_a \cap \mathrm{Bad}^{(0)}(f) \neq \emptyset$ ならば、$f$ の $Z$ における開近傍 $V_0$ が存在して全 $a \in \mathcal{A}$ に対し $V_0 \cap W^{(0)}_a = \emptyset$。

## X-0116 行き止まり
$\mathbb P=\mathbb N^{\mathbb N}$ の空でないコンパクト集合 $K$ と連続レトラクション $h:\mathbb P\to K$ で、$F_h=\{f\in C_k(\mathbb P,\mathbb R):\forall x,\ |f(x)|\ge|f(h(x))|\}$ が $M_1$ でないものがある。とくに $K=2^{\mathbb N}$、$h(x)(i)=\min(x(i),1)$ のとき、$p|_K$ の零点集合が空でなく $K$ で開でない点 $p\in F_h$ で、単一 CP 開近傍基を持たないものがある。
反例/理由: 存在しない（否定の証明）。任意の空でないコンパクト集合 $K$ と任意の連続レトラクション $h$ について、$F_h$ の全ての点は単一 CP 開近傍基を持ち、$F_h$ は $M_1$ である（候補 L-0342。依存: L-0340、L-0341、L-0005、L-0039、L-0047、L-0151）。零点集合が混合型の点（例 $p(x)=\sum_i\min(x(i),1)2^{-i}$）も含む。[X-0108]（$K$ が 1 点の場合）の拡張である。$h$ の像がコンパクトでない場合や、$h$ がレトラクションでない場合については何も示していない。

## X-0119 行き止まり
$\mathbb P=\mathbb N^{\mathbb N}$ とし、$h:\mathbb P\to\mathbb P$ を、$i$ が偶数なら $h(x)(i)=x(i)$、$i$ が奇数なら $h(x)(i)=0$ で定める。このとき $F_h=\{f\in C_k(\mathbb P,\mathbb R):\forall x,\ |f(x)|\ge|f(h(x))|\}$（部分空間位相）は $M_1$ でない（$F_h$ に単一 CP 開近傍基を持たない点がある）。
反例/理由: 主張の否定に証明がある。$F_h$ の全ての点は $F_h$ で単一 CP 開近傍基を持ち、$F_h$ は $M_1$ である（候補 L-0348(3)。依存：L-0346、L-0347、L-0005、L-0039、L-0047、L-0151、L-0340、L-0341）。より一般に、空でない閉集合 $K$ への連続レトラクション $h$ が (H)「どの円筒 $[s]$ の像 $h([s])$ も $\mathbb P$ のコンパクト集合に含まれない」を満たせば、$F_h$ は $M_1$ である。したがって、この型の $h$ からは、$M_3$ だが $M_1$ でない $F_h$ は得られない。[X-0116]（$K$ がコンパクトな場合）と合わせても、(H) が一部の円筒でだけ破れるレトラクション（例：$[\langle0\rangle]$ 上では上の $h$、その補集合上では $1^\omega$ への定値写像）は未決着で、何も示していない。

## X-0155 行き止まり
R37-P3 の条件 P3-M について、「$Z\subseteq C_k(\mathbb N^{\mathbb N},\mathbb R)$ と $p\in Z$ で、(c)「$p$ は $Z$ で単一 CP 開近傍基を持たない」を満たすが、(a)「$p$ のどの開近傍も逐次でない」または (b)「L-0328 の (P) も L-0326 の (Γ) も持たない（$Z$ についてでも $p$ の開近傍についてでも）」を破るものがある」は偽。したがって (a)(b) は (c) に対する独立な追加条件ではなく、「P3-M を満たす $(Z,p)$ の存在は (T)（非 $M_1$ な $Z\subseteq C_k(\mathbb N^{\mathbb N},\mathbb R)$ の存在）より真に強い」という草稿の注記は誤りで、両者は同値である。
反例/理由: 否定の証明（台帳の補題は非形式検証済みのものを含む）。(Z,p) が (c) を満たすとする。Z は L-0324 より M_3、したがって T_3。(a) p の開近傍 U が逐次なら、U は M_3（L-0005）で、L-0433 と L-0432 より M_1。L-0281(1) より p は U で単一 CP 開近傍基を持ち、L-0188(3) より Z でも持つ。(c) に反する。(b) p の開近傍 U（U=Z を含む）が (P) を持てば L-0328 より U は M_1、(Γ) を持てば L-0326(1) より p は U で単一 CP 開近傍基を持つ。どちらも L-0281 と L-0188(3) により (c) に反する。また (c) を満たす (Z,p) の存在は、L-0281(1) により非 M_1 な部分空間 Z の存在と同じ。

## X-0156 行き止まり
レトラクション $r : C_k(\mathbb{P}, \mathbb{R}) \to C_k(\mathbb{P}, [0, 1])$、$r(f)(x) := \max(0, \min(1, f(x)))$ は閉写像である（したがって閉写像による $M_1$ 性の遺伝から直接 $C_k(\mathbb{P}, [0, 1])$ の $M_1$ 性が従う）。
反例/理由: $f_n := -n \mathbf{1}_{[0^n 1]} + 1/n$（$n \ge 1$）。コンパクト集合 $K := \{0^\omega\} \cup \{0^n 1^\omega : n \ge 0\}$ 上で $f_n(0^n 1^\omega) = -n + 1/n \to -\infty$ ゆえ $\{f_n : n \ge 1\}$ は $C_k(\mathbb{P}, \mathbb{R})$ で閉であるが、$0 \le r(f_n)(x) \le 1/n$ は定数関数 $0$ に一様収束し、$r(f_n)(0^\omega) = 1/n > 0$ より $0 \notin r(\{f_n : n \ge 1\})$。

