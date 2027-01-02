# C-R39-11 の依存主張文（検証用）

## L-0005 (非形式検証済み)
任意の位相空間 $(X, \tau)$ が $M_3$ 空間であり、$Y \subseteq X$ が任意の部分集合であるとき、部分空間 $(Y, \tau_Y)$（ここで $\tau_Y := \{U \cap Y : U \in \tau\}$）も $M_3$ 空間である。

## L-0039 (非形式検証済み)
$\mathbb{P} := \mathbb{N}^{\mathbb{N}}$ を離散位相を持つ $\mathbb{N} = \{0, 1, 2, \dots\}$ の可算直積空間とし、有限列集合 $\mathbb{N}^{<\mathbb{N}} := \bigcup_{n \in \mathbb{N}} \mathbb{N}^n$（長さ $0$ の空列を $\langle\rangle$ と記す）の各元 $s \in \mathbb{N}^{<\mathbb{N}}$（長さ $|s| \in \mathbb{N}$）に対し基本円筒集合を $[s] := \{x \in \mathbb{P} : \forall i < |s|,\ x(i) = s(i)\}$（とくに $[\langle\rangle] = \mathbb{P}$）とおく。各 $x \in \mathbb{P}$ と $m \in \mathbb{N}$ に対し $x|_m := (x(0), \dots, x(m-1)) \in \mathbb{N}^m$（$x|_0 := \langle\rangle$）とおく。このとき以下が成り立つ：(1) 各 $[s]$（$s \in \mathbb{N}^{<\mathbb{N}}$）は $\mathbb{P}$ の clopen（開かつ閉）集合であり、$\{[s] : s \in \mathbb{N}^{<\mathbb{N}}\}$ は $\mathbb{P}$ の可算開基をなす。また任意の $s, t \in \mathbb{N}^{<\mathbb{N}}$ に対し $[s] \cap [t] \neq \emptyset$ ならば $|s| \le |t| \implies [t] \subseteq [s]$ かつ $|t| \le |s| \implies [s] \subseteq [t]$ が成り立つ；(2)（clopen 分離定理）$\mathbb{P}$ の任意の閉集合 $F$ と開集合 $W$ が $F \subseteq W$ を満たすならば、clopen 集合 $V \subseteq \mathbb{P}$ が存在して $F \subseteq V \subseteq W$ が成り立つ；(3)（コンパクト性特徴付け）部分集合 $K \subseteq \mathbb{P}$ がコンパクトであることと、$K$ が $\mathbb{P}$ の閉集合かつある $b \in \mathbb{N}^{\mathbb{N}}$ が存在して $K \subseteq K_b := \prod_{i \in \mathbb{N}} \{0, \dots, b(i)\}$ となることは同値である。

## L-0047 (非形式検証済み)
$\mathbb{P} := \mathbb{N}^{\mathbb{N}}$（離散位相を持つ $\mathbb{N} = \{0, 1, 2, \dots\}$ の可算直積位相空間）、$\mathcal{K}(\mathbb{P})$ を $\mathbb{P}$ のコンパクト部分集合全体、$\mathcal{K}^*(\mathbb{P}) := \mathcal{K}(\mathbb{P}) \setminus \{\emptyset\}$、$\mathcal{O}^*(\mathbb{P})$ を $\mathbb{P}$ の非空な開かつ閉（clopen）部分集合全体とする。連続関数全体の集合 $C(\mathbb{P}, \mathbb{R})$ において、各 $f \in C(\mathbb{P}, \mathbb{R})$、$K \in \mathcal{K}(\mathbb{P})$、$\varepsilon > 0$ に対し $B(f; K, \varepsilon) := \{g \in C(\mathbb{P}, \mathbb{R}) : \forall x \in K,\ |g(x) - f(x)| < \varepsilon\}$ とおき、$\{B(f; K, \varepsilon) : K \in \mathcal{K}(\mathbb{P}),\ \varepsilon > 0\}$ を $f$ の基本開近傍系とする位相空間を $C_{\mathcal{K}(\mathbb{P})}(\mathbb{P}, \mathbb{R})$ と書く。また $C_k(\mathbb{P}, \mathbb{R})$ を $C(\mathbb{P}, \mathbb{R})$ にコンパクト開位相 $\tau_k$（準基 $\{W(K, U) : K \in \mathcal{K}(\mathbb{P}),\ U \subseteq \mathbb{R}\text{ 開}\}$、$W(K, U) := \{f \in C(\mathbb{P}, \mathbb{R}) : f(K) \subseteq U\}$）を入れた空間とし、$\mathbf{0} \in C(\mathbb{P}, \mathbb{R})$ を恒等的に $0$ をとる定数関数とする。また位相空間が非 $\sigma$-離散であるとは、可算個の離散部分空間の和として表せないことをいう。各 $K \in \mathcal{K}^*(\mathbb{P})$ に対し累積最大値列 $\tilde{b}_K(i) := \max_{0 \le j \le i} \max_{x \in K} x(j)$ により $\varphi(K) := \{y \in \mathbb{P} : \forall i \in \mathbb{N},\ y(i) \le \tilde{b}_K(i)\}$ とおくと、次が成り立つ：(1) $\varphi : \mathcal{K}^*(\mathbb{P}) \to \mathcal{K}^*(\mathbb{P})$ は well-defined（$K \subseteq \varphi(K) \in \mathcal{K}^*(\mathbb{P})$）であり、さらに有限木 $T_V$ から構成される非空有限集合値写像 $\Phi : \mathcal{O}^*(\mathbb{P}) \to \mathcal{K}^*(\mathbb{P})$ であって、すべての $V \in \mathcal{O}^*(\mathbb{P})$ で $\Phi(V) \subseteq V$ かつすべての $K \in \mathcal{K}^*(\mathbb{P})$ で $V \cap K \neq \emptyset \implies \varphi(K) \cap \Phi(V) \neq \emptyset$ を満たすものが存在する；(2) したがって $C_k(\mathbb{P}, \mathbb{R})$ は $C_{\mathcal{K}(\mathbb{P})}(\mathbb{P}, \mathbb{R})$ と位相が一致し、非可算・非 $\sigma$-離散・$\mathbf{0}$ において非第一可算な $T_3$ 空間であり、かつ $M_3$ 空間（`Proj.IsM3`）である。

## L-0269 (非形式検証済み)
$\mathbb N=\{0,1,2,\dots\}$、$\mathbb P=\mathbb N^{\mathbb N}$、$X=C_k(\mathbb P,\mathbb R)$（コンパクト開位相、`[L-0047]`）とし、$A_H(X)$、$C_{\mathrm{CP}}(X)$ は `[L-0184]` の定義による。このとき次が成り立つ。
(1) 定数関数 $\mathbf 0$ は $X$ で単一 CP 開近傍基を持つ。すなわち、開集合からなる単一の閉包保存族 $\mathcal U$ で、全ての $U\in\mathcal U$ が $\mathbf 0$ を含み、$\mathbf 0$ の任意の開近傍がある $U\in\mathcal U$ を含むものが存在する。
(2) $C_{\mathrm{CP}}(X)=A_H(X)=X$ であり、`Proj.IsM1(X)` が成り立つ。

## L-0281 (非形式検証済み)
$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）とし、$A_H(X)$、$K_H(X)=X\setminus A_H(X)$、$C_{\mathrm{CP}}(X)$ は `[L-0188]`、述語 $I_X(\cdot)$ は `[L-0178]`、残余核 $R_X(X)=X\setminus\bigcup\{W\in\tau:I_X(W)\}$ は `[L-0179]` の定義による。このとき次が成り立つ。
(1) この $X$ について、次の 3 条件は互いに同値である：`Proj.IsM1(X)`（`SPEC.md` §2.4）；$C_{\mathrm{CP}}(X)=X$；$K_H(X)=\emptyset$。
(2) $R_X(X)=\operatorname{cl}_X(K_H(X))$。
（(1) は、与えられた $M_3$ 空間について 3 条件の真偽が一致することを述べるだけで、全ての $M_3$ 空間でこれらが成り立つかどうかは主張しない。$M_1$ 空間は `[L-0006]` より $M_3$ 空間なので、(1) から、$M_1$ 空間の全ての点は単一 CP 開近傍基を持つ。）

## L-0314 (非形式検証済み)
$X$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）とする。CP とは、任意の部分族の和の閉包が各元の閉包の和に等しいことをいう。$\sigma$-CP $\pi$-基とは、開集合の族 $\bigcup_{n\in\mathbb N}\mathcal B_n$（各 $\mathcal B_n$ は CP）で、全ての空でない開集合が空でない元を含むものをいう。$\Pi(X)$ を次を満たす点 $p$ の全体とする：開集合の族 $\bigcup_n\mathcal Q_n$（各 $\mathcal Q_n$ は CP）があり、$p$ の全ての開近傍が空でない元を含む。$A_H(X)$ は [L-0188] の定義とする。このとき次が成り立つ。
(1) $\Pi(X)$ は閉集合である。
(2) $\operatorname{cl}A_H(X)\subseteq\Pi(X)$。
(3) 次の 3 条件は同値である：$X$ が $\sigma$-CP $\pi$-基を持つ；$\Pi(X)=X$；$\Pi(X)$ が $X$ で稠密。
とくに $A_H(X)$ が稠密ならば $X$ は $\sigma$-CP $\pi$-基を持つ。

## L-0340 (非形式検証済み)
**記号。** $\mathbb N=\{0,1,2,\dots\}$、$\mathbb P=\mathbb N^{\mathbb N}$、$(M,d)$ は空でない可分距離空間、$X:=C_k(\mathbb P,M)$（コンパクト開位相）。有限列 $s$ の長さを $|s|$、円筒を $[s]$、$x\in\mathbb P$ の長さ $n$ の始切片を $x|_n$、「$s$ は $t$ の始切片（等号を含む）」を $s\subseteq t$ と書く。$z_s:=s^\frown0^\omega$、$D:=\{z_s:s\in\mathbb N^{<\mathbb N}\}$、$D_s:=D\cap[s]$。$p,f\in X$ に対し $u_f(x):=d(f(x),p(x))$。$\Theta>0$ に対する **$\Theta$ 閾値列**とは、$0<\lambda<\theta_0<\eta_0<\theta_1<\eta_1<\cdots<\Theta$、$\theta_k\to\Theta$ を満たす実数列をいい、$\Sigma:=\{\lambda\}\cup\{\theta_k,\eta_k:k\in\mathbb N\}$ とおく。閉包保存（CP）族とは、任意の部分族の和の閉包が各元の閉包の和に等しい族をいう。

$F\subseteq X$（任意の部分集合。閉でなくてよい）と $p\in F$ について、条件 $(R^G_p)$ を次で定める。ある $n_0$ があり、全ての $n\ge n_0$ に対し、$2^{-n}$ 閾値列と、$X$ の開集合 $G_n$、閉集合 $G'_n$ で $p\in G_n\subseteq G'_n$ を満たすものがあって、次が成り立つ。$f\in F\cap G'_n$、$C\subseteq\mathbb P$ がコンパクト、$J\subseteq\mathbb N^{<\mathbb N}$ が有限ならば、点 $p_s\in D_s\setminus C$（$s\in J$）が存在して、全ての有限集合 $Q\subseteq D$ と $\varepsilon>0$ に対し次を満たす $g\in F$ がある。(1) $C$ 上 $d(g,f)<\varepsilon$。(2) $s\in J$ で $u_g(p_s)<\lambda$。(3) $q\in Q$、$\sigma\in\Sigma$、$u_f(q)\le\sigma$ ならば $u_g(q)<\sigma$。(4') $g\in G_n$。

**主張。** $(R^G_p)$ が成り立てば、$p$ は部分空間 $F$ で、開集合からなる単一の CP 開近傍基（全ての元が $p$ を含み、$p$ の任意の開近傍がある元を含む CP 族）を持つ。

## L-0341 (非形式検証済み)
$a,v\in\mathbb R$ に対し $c(a,v):=\max(-|a|,\min(|a|,v))$ とおく。$a,b\in\mathbb R$、$s\in[0,1/2]$ とし、$w:=a+s\,c(a,b-a)$、$w':=(1-s)a$ とおく。また $a\neq0$ のとき、$ab\ge0$ なら $d(a,b):=\min(|a|,|b|-|a|)$、$ab<0$ なら $d(a,b):=-|a|$ と定める。このとき次が成り立つ。
(i) $c$ は $\mathbb R^2$ 上で連続で、$|c(a,b-a)|=\min(|a|,|b-a|)$。$a=0$ なら $w=w'=0$。
(ii) $a\ne0$ なら $w,w'$ は $a$ と同符号で、$|w|=|a|+s\,d(a,b)$、$|w'|=(1-s)|a|$、$-|a|\le d(a,b)\le|a|$。とくに $(1-s)|a|\le|w|\le(1+s)|a|$。
(iii) $|w-b|=|a-b|-s\min(|a|,|a-b|)$、$|w'-b|\le|a-b|+s|a|$。
(iv) $a',b'\in\mathbb R$ が $|a'|=|a|\ne0$、$|b'|\le|b|$ を満たし、$ab\ge0$ ならば、$d(a',b')\le d(a,b)$。

## C-R39-09 (同一ラウンド候補)
$\tau_0 > 0$、$\delta \in (0, \tau_0/4]$、$M > 0$、$s \in (0, \min(1/2,\ \delta/(16M + 1))]$ とする。$\alpha : \mathbb{R} \to [0, 1]$ および $\Phi_s : [0, \infty) \times [0, \infty) \to [0, \infty)$ を $\alpha(t) := \max(0,\ \min(1,\ \frac{2}{\delta}(t - \tau_0 + \delta)))$、$\Phi_s(r, b) := (1 - s)r + s\,\alpha(b - r)\,\min(2r, b)$ で定める。このとき次が成り立つ：(1) $\alpha$ は $\mathbb{R}$ 上で連続・非減少・$(2/\delta)$-Lipschitz であり、$t \le \tau_0 - \delta \implies \alpha(t) = 0$、$t \ge \tau_0 - \delta/2 \implies \alpha(t) = 1$、かつ全ての $t \in \mathbb{R}$ で $0 \le \alpha(t) \le 1$。(2) $\Phi_s$ は $[0, \infty)^2$ 上で連続で、全ての $r, b \ge 0$ に対し $\Phi_s(0, b) = 0$、$\Phi_s(r, 0) = (1 - s)r$、および $(1 - s)r \le \Phi_s(r, b) \le r + s\min(r, b - r) \le (1 + s)r$ を満たす。とくに $|\Phi_s(r, b) - r| \le sr$。(3) 任意の $r', r \in [0, M]$ と $b', b \in [0, \infty)$ が $r' \le r$ かつ $b' \le b$ を満たすならば、$\Phi_s(r', b') \le \Phi_s(r, b)$。(4) 任意の $a, b_0 \in \mathbb{R}$ が $r := |a| \in (0, M]$、$ab_0 \ge 0$、$|a - b_0| \le \tau_0$ を満たすとする（$b := |b_0| \ge 0$）。このとき $w := \operatorname{sgn}(a)\,\Phi_s(r, b)$（$a > 0$ なら $\operatorname{sgn}(a) := 1$、$a < 0$ なら $-1$）は $|w - b_0| < \tau_0$ を満たす。

## C-R39-10 (同一ラウンド候補)
$\mathbb{P} := \mathbb{N}^{\mathbb{N}}$（離散 $\mathbb{N} = \{0, 1, 2, \dots\}$ の可算直積位相）、$Z := C_k(\mathbb{P}, \mathbb{R})$（コンパクト開位相）とする。$p, f \in Z$、$K \subseteq \mathbb{P}$ を任意の部分集合（空可）、$\tau_0 > 0$、$t_0 \in (0, \tau_0/16)$ とし、全ての $k \in K$ で $|f(k) - p(k)| \le \tau_0$ とする。このとき $f_1 \in Z$ が存在して次を全て満たす：(1) 全ての $x \in \mathbb{P}$ で $|f_1(x)| = \max(|f(x)|, 2t_0) \ge 2t_0 > 0$。とくに任意の $x, y \in \mathbb{P}$ に対し $|f(x)| \ge |f(y)| \implies |f_1(x)| \ge |f_1(y)|$。(2) 全ての $x \in \mathbb{P}$ で $|f_1(x) - f(x)| < 6t_0$。(3) 全ての $x \in \mathbb{P}$ で $|f(x)| \ge 3t_0 \implies f_1(x) = f(x)$。(4) 全ての $k \in K$ で $|f_1(k) - p(k)| \le \tau_0$。
