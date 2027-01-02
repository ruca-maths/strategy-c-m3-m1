# L-0348

- **難易度見積もり**: M

## 主張
**記号。** $\mathbb N=\{0,1,2,\dots\}$、$\mathbb P=\mathbb N^{\mathbb N}$、$Z=C_k(\mathbb P,\mathbb R)$（コンパクト開位相）。有限列 $s$ に対し $[s]$ は $s$ を始切片に持つ $x\in\mathbb P$ の全体とする。$K\subseteq\mathbb P$ を空でない閉集合、$h:\mathbb P\to K$ を連続レトラクション（$h|_K=\mathrm{id}_K$）とし、$F_h:=\{f\in Z:\forall x\in\mathbb P,\ |f(x)|\ge|f(h(x))|\}$（部分空間位相）とおく。次の (H) を仮定する。
(H) 全ての $s\in\mathbb N^{<\mathbb N}$ について、$h([s])$ は $\mathbb P$ のどのコンパクト集合にも含まれない。
**主張。**
(1) 全ての $p\in F_h$ は、$M=\mathbb R$、$F=F_h$、$n_0=0$、全ての $n$ で $G_n=G'_n=Z$ として、[L-0340] の条件 $(R^G_p)$ を満たす。
(2) $F_h$ は $Z$ の閉部分空間で、$M_3$ 空間であり、その全ての点が $F_h$ で単一の閉包保存（CP）開近傍基（開集合の CP 族で、全ての元がその点を含み、その点の任意の開近傍がある元を含むもの）を持ち、$F_h$ は $M_1$ 空間（`Proj.IsM1`）である。
(3) とくに、$i$ が偶数なら $h(x)(i)=x(i)$、$i$ が奇数なら $h(x)(i)=0$ と定めた $h$（$K=\{x\in\mathbb P:\text{全ての奇数 }i\text{ で }x(i)=0\}$）は上の仮定を全て満たし、その $F_h$ は $M_1$ 空間である。
（(H) が成り立てば $K$ はコンパクトでない。(H) が一部の円筒でだけ破れるレトラクションについては何も主張しない。）

## 仮定
- $K\subseteq\mathbb P$ は空でない閉集合
- $h:\mathbb P\to K$ は連続で $h|_K=\mathrm{id}_K$
- (H)：どの円筒 $[s]$ の像 $h([s])$ も $\mathbb P$ のコンパクト集合に含まれない

## 依存補題
- [L-0005]
- [L-0039]
- [L-0047]
- [L-0151]
- [L-0340]
- [L-0346]
- [L-0347]

## 未検証の前提
なし

## 証明
$D=\{s^\frown0^\omega\}$、$D_s=D\cap[s]$、$\Theta$ 閾値列、$\lambda$、$\Sigma$ は [L-0340] の記号で、[L-0346]・[L-0347] のものと同じである。$u_f:=|f-p|$ とおく。$h$ の値は $K$ に入り $h|_K=\mathrm{id}_K$ なので、$h\circ h=h$ である。

**(1) の証明。** $p\in F_h$ と $n\ge0$ を固定し、$\Theta:=2^{-n}$ とする。
1. [L-0347](1) より、条件 (T) を満たす $\Theta$ 閾値列をとる（$p$ と $n$ だけによる）。$G_n=G'_n=Z$ は開かつ閉で $p$ を含み、$(R^G_p)$ の (4') $g\in G_n$ は常に成り立つ。
2. $f\in F_h$、コンパクト集合 $C$、有限集合 $J\subseteq\mathbb N^{<\mathbb N}$ をとる。(H) と [L-0346](2) より、$p_s\in D_s\setminus C$（$s\in J$）と、全ての $p_s$ を含み $C$ と交わらない $N=h^{-1}(V')$（$V'$ は clopen）をとる。これらは次に選ぶ $Q,\varepsilon$ によらない。
3. 有限集合 $Q\subseteq D$ と $\varepsilon>0$ をとる。[L-0347](2) を $p,f,C,Q,\varepsilon$ に使って $g_0\in F_h$ をとり、$N$ 上 $p$、$\mathbb P\setminus N$ 上 $g_0$ である写像を $g$ とする。[L-0346](1) より $g\in F_h$。
4. $(R^G_p)$ の (1)：$C\cap N=\emptyset$ なので $C$ 上 $g=g_0$ で、$|g-f|<\varepsilon$。
5. (2)：$p_s\in N$ なので $u_g(p_s)=0<\lambda$。
6. (3)：$q\in Q$、$\sigma\in\Sigma$、$u_f(q)\le\sigma$ とする。$q\in N$ なら $u_g(q)=0<\lambda\le\sigma$。$q\notin N$ なら $g(q)=g_0(q)$ で、[L-0347](2)(ii) より $u_g(q)<\sigma$。
7. $n\ge0$ は任意なので (1) が成り立つ。

**(2) の証明。**
8. 点の評価は $Z$ 上で連続（[L-0047](2)）なので、$F_h=\bigcap_{x}\{f:|f(x)|\ge|f(h(x))|\}$ は $Z$ の閉集合である。$Z$ は $M_3$（[L-0047](2)）なので $F_h$ も $M_3$（[L-0005]）。
9. (1) と [L-0340] より、各 $p\in F_h$ は $F_h$ で単一 CP 開近傍基を持つ。[L-0151](1) より $F_h$ は $M_1$ である。

**(3) の証明。**
10. $h$ の各座標は $x$ の高々 1 つの座標だけで決まるので、$h$ は連続である。$h(x)$ の奇数座標は $0$ なので $h(h(x))=h(x)$ で、$h(\mathbb P)=K=\{x:h(x)=x\}$ は空でない閉集合、$h|_K=\mathrm{id}_K$。
11. （(H)）$s\in\mathbb N^{<\mathbb N}$ と、コンパクト集合 $L\subseteq\mathbb P$ をとる。[L-0039](3) より $L\subseteq\prod_i\{0,\dots,a(i)\}$ となる $a\in\mathbb N^{\mathbb N}$ がある。$i_s$ を $|s|$ 以上の最小の偶数とし、$y:=s^\frown0^{\,i_s-|s|}{}^\frown(a(i_s)+1)^\frown0^\omega\in[s]$ とおく。$i_s$ は偶数なので $h(y)(i_s)=y(i_s)=a(i_s)+1>a(i_s)$、よって $h(y)\notin L$。したがって $h([s])\not\subseteq L$。
12. 10、11 と (2) より (3) が成り立つ。
（最後の注記：$K$ がコンパクトなら $h([s])\subseteq K$ となり (H) が破れる。）∎


---
# 引用された台帳の補題（主張だけ）

## L-0005 [非形式検証済み/形式検証済み]
仮定: ['$(X, \\tau)$ は $M_3$ 空間である（SPEC.md §2.6 / Proj.IsM3）。', '$Y \\subseteq X$ は部分空間位相 $\\tau_Y = \\{U \\cap Y : U \\in \\tau\\}$ を備える任意の部分集合である。']
任意の位相空間 $(X, \tau)$ が $M_3$ 空間であり、$Y \subseteq X$ が任意の部分集合であるとき、部分空間 $(Y, \tau_Y)$（ここで $\tau_Y := \{U \cap Y : U \in \tau\}$）も $M_3$ 空間である。

## L-0039 [非形式検証済み/形式検証済み]
仮定: ['$\\mathbb{P} = \\mathbb{N}^{\\mathbb{N}}$ は離散空間 $\\mathbb{N}$ の可算積位相空間である。']
$\mathbb{P} := \mathbb{N}^{\mathbb{N}}$ を離散位相を持つ $\mathbb{N} = \{0, 1, 2, \dots\}$ の可算直積空間とし、有限列集合 $\mathbb{N}^{<\mathbb{N}} := \bigcup_{n \in \mathbb{N}} \mathbb{N}^n$（長さ $0$ の空列を $\langle\rangle$ と記す）の各元 $s \in \mathbb{N}^{<\mathbb{N}}$（長さ $|s| \in \mathbb{N}$）に対し基本円筒集合を $[s] := \{x \in \mathbb{P} : \forall i < |s|,\ x(i) = s(i)\}$（とくに $[\langle\rangle] = \mathbb{P}$）とおく。各 $x \in \mathbb{P}$ と $m \in \mathbb{N}$ に対し $x|_m := (x(0), \dots, x(m-1)) \in \mathbb{N}^m$（$x|_0 := \langle\rangle$）とおく。このとき以下が成り立つ：(1) 各 $[s]$（$s \in \mathbb{N}^{<\mathbb{N}}$）は $\mathbb{P}$ の clopen（開かつ閉）集合であり、$\{[s] : s \in \mathbb{N}^{<\mathbb{N}}\}$ は $\mathbb{P}$ の可算開基をなす。また任意の $s, t \in \mathbb{N}^{<\mathbb{N}}$ に対し $[s] \cap [t] \neq \emptyset$ ならば $|s| \le |t| \implies [t] \subseteq [s]$ かつ $|t| \le |s| \implies [s] \subseteq [t]$ が成り立つ；(2)（clopen 分離定理）$\mathbb{P}$ の任意の閉集合 $F$ と開集合 $W$ が $F \subseteq W$ を満たすならば、clopen 集合 $V \subseteq \mathbb{P}$ が存在して $F \subseteq V \subseteq W$ が成り立つ；(3)（コンパクト性特徴付け）部分集合 $K \subseteq \mathbb{P}$ がコンパクトであることと、$K$ が $\mathbb{P}$ の閉集合かつある $b \in \mathbb{N}^{\mathbb{N}}$ が存在して $K \subseteq K_b := \prod_{i \in \mathbb{N}} \{0, \dots, b(i)\}$ となることは同値である。

## L-0047 [非形式検証済み/未着手]
仮定: ['$\\mathbb{P} = \\mathbb{N}^{\\mathbb{N}}$ は離散空間 $\\mathbb{N}$ の可算直積空間であり、$C_k(\\mathbb{P}, \\mathbb{R})$ はコンパクト開位相 $\\tau_k$ を備える。']
$\mathbb{P} := \mathbb{N}^{\mathbb{N}}$（離散位相を持つ $\mathbb{N} = \{0, 1, 2, \dots\}$ の可算直積位相空間）、$\mathcal{K}(\mathbb{P})$ を $\mathbb{P}$ のコンパクト部分集合全体、$\mathcal{K}^*(\mathbb{P}) := \mathcal{K}(\mathbb{P}) \setminus \{\emptyset\}$、$\mathcal{O}^*(\mathbb{P})$ を $\mathbb{P}$ の非空な開かつ閉（clopen）部分集合全体とする。連続関数全体の集合 $C(\mathbb{P}, \mathbb{R})$ において、各 $f \in C(\mathbb{P}, \mathbb{R})$、$K \in \mathcal{K}(\mathbb{P})$、$\varepsilon > 0$ に対し $B(f; K, \varepsilon) := \{g \in C(\mathbb{P}, \mathbb{R}) : \forall x \in K,\ |g(x) - f(x)| < \varepsilon\}$ とおき、$\{B(f; K, \varepsilon) : K \in \mathcal{K}(\mathbb{P}),\ \varepsilon > 0\}$ を $f$ の基本開近傍系とする位相空間を $C_{\mathcal{K}(\mathbb{P})}(\mathbb{P}, \mathbb{R})$ と書く。また $C_k(\mathbb{P}, \mathbb{R})$ を $C(\mathbb{P}, \mathbb{R})$ にコンパクト開位相 $\tau_k$（準基 $\{W(K, U) : K \in \mathcal{K}(\mathbb{P}),\ U \subseteq \mathbb{R}\text{ 開}\}$、$W(K, U) := \{f \in C(\mathbb{P}, \mathbb{R}) : f(K) \subseteq U\}$）を入れた空間とし、$\mathbf{0} \in C(\mathbb{P}, \mathbb{R})$ を恒等的に $0$ をとる定数関数とする。また位相空間が非 $\sigma$-離散であるとは、可算個の離散部分空間の和として表せないことをいう。各 $K \in \mathcal{K}^*(\mathbb{P})$ に対し累積最大値列 $\tilde{b}_K(i) := \max_{0 \le j \le i} \max_{x \in K} x(j)$ により $\varphi(K) := \{y \in \mathbb{P} : \forall i \in \mathbb{N},\ y(i) \le \tilde{b}_K(i)\}$ とおくと、次が成り立つ：(1) $\varphi : \mathcal{K}^*(\mathbb{P}) \to \mathcal{K}^*(\mathbb{P})$ は well-defined（$K \subseteq \varphi(K) \in \mathcal{K}^*(\mathbb{P})$）であり、さらに有限木 $T_V$ から構成される非空有限集合値写像 $\Phi : \mathcal{O}^*(\mathbb{P}) \to \mathcal{K}^*(\mathbb{P})$ であって、すべての $V \in \mathcal{O}^*(\mathbb{P})$ で $\Phi(V) \subseteq V$ かつすべての $K \in \mathcal{K}^*(\mathbb{P})$ で $V \cap K \neq \emptyset \implies \varphi(K) \cap \Phi(V) \neq \emptyset$ を満たすものが存在する；(2) したがって $C_k(\mathbb{P}, \mathbb{R})$ は $C_{\mathcal{K}(\mathbb{P})}(\mathbb{P}, \mathbb{R})$ と位相が一致し、非可算・非 $\sigma$-離散・$\mathbf{0}$ において非第一可算な $T_3$ 空間であり、かつ $M_3$ 空間（`Proj.IsM3`）である。

## L-0151 [非形式検証済み/未着手]
仮定: ['`(X, τ)` は `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）であり、(1) では全点が CP 開近傍基を持ち（対偶では非 `M₁`）、(2) では第一可算（`Y ⊆ X` は任意部分集合）、(3) では高々可算閉集合 `E ⊆ X` に対し `X ∖ E` の全点が CP 開近傍基かつ `E` の各点が `σ`-CP 開近傍基を持つ。']
1. （全点 CP 開近傍基を持つ `M₃` 空間の `M₁` 性および非 `M₁` 空間における点障害の存在）：位相空間 `(X, τ)` において、点 `p ∈ X` の CP 開近傍基とは、開集合からなる閉包保存（CP）族 `𝒰(p) ⊆ τ` であって、(i) すべての `U ∈ 𝒰(p)` に対し `p ∈ U`、および (ii) 任意の開集合 `O ∈ τ`（`p ∈ O`）に対しある `U ∈ 𝒰(p)` が存在して `U ⊆ O` を満たすものをいう。もし `(X, τ)` が `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）であり、すべての点 `p ∈ X` が CP 開近傍基 `𝒰(p) ⊆ τ` を持つならば、`(X, τ)` は `M₁` 空間（`SPEC.md` §2.4 / `Proj.IsM1`）であり、かつ正則閉集合（`W = cl_X(int_X(W))`）からなる `σ`-CP 準基を持つ。対偶として、もし `M₃` 空間 `(X, τ)` が `M₁` 空間でないならば、`(X, τ)` は `M₂` 空間（`SPEC.md` §2.5）であって、しかも CP 開近傍基を持たない点 `p ∈ X` を少なくとも 1 つ含む。
2. （第一可算 `M₃ ⇒ M₁` 定理：`SPEC.md` §5 副目標 3）：すべての第一可算 `M₃` 空間 `(X, τ)` は `M₁` 空間（`Proj.IsM1`）である。さらに `(X, τ)` は正則閉集合からなる `σ`-CP 準基を持ち、任意の部分集合 `Y ⊆ X` に部分空間位相 `τ_Y := {U ∩ Y : U ∈ τ}` を入れた空間 `(Y, τ_Y)` も第一可算 `M₂` 空間かつ `M₁` 空間である。
3. （高々可算閉特異点を持つ `M₃` 空間の `M₁` 性）：点 `p ∈ X` の `σ`-CP 開近傍基とは、各 `𝒰_k(p) ⊆ τ`（`k ∈ ℕ`）が開集合の CP 族であるような列の和 `𝒰(p) = ⋃_{k ∈ ℕ} 𝒰_k(p)` であって、(i) すべての `U ∈ 𝒰(p)` に対し `p ∈ U`、および (ii) 任意の開集合 `O ∈ τ`（`p ∈ O`）に対しある `U ∈ 𝒰(p)` が存在して `U ⊆ O` を満たすものをいう。`(X, τ)` を `M₃` 空間、`E ⊆ X` を高々可算（空、有限、または可算無限）な閉集合とする。もし `X ∖ E` のすべての点 `x ∈ X ∖ E` が `X` において CP 開近傍基を持ち（とくに `X ∖ E` の全点で第一可算である場合を含む）、かつ各 `p ∈ E` が `X` において `σ`-CP 開近傍基を持つならば、`(X, τ)` は `M₁` 空間（`Proj.IsM1`）である。

## L-0340 [非形式検証済み/未着手]
仮定: ['$(M,d)$ は空でない可分距離空間、$X=C_k(\\mathbb P,M)$', '$F\\subseteq X$ は任意の部分集合、$p\\in F$', '条件 $(R^G_p)$（点 $p_s$ は $Q,\\varepsilon$ より前に選ばれる）']
**記号。** $\mathbb N=\{0,1,2,\dots\}$、$\mathbb P=\mathbb N^{\mathbb N}$、$(M,d)$ は空でない可分距離空間、$X:=C_k(\mathbb P,M)$（コンパクト開位相）。有限列 $s$ の長さを $|s|$、円筒を $[s]$、$x\in\mathbb P$ の長さ $n$ の始切片を $x|_n$、「$s$ は $t$ の始切片（等号を含む）」を $s\subseteq t$ と書く。$z_s:=s^\frown0^\omega$、$D:=\{z_s:s\in\mathbb N^{<\mathbb N}\}$、$D_s:=D\cap[s]$。$p,f\in X$ に対し $u_f(x):=d(f(x),p(x))$。$\Theta>0$ に対する **$\Theta$ 閾値列**とは、$0<\lambda<\theta_0<\eta_0<\theta_1<\eta_1<\cdots<\Theta$、$\theta_k\to\Theta$ を満たす実数列をいい、$\Sigma:=\{\lambda\}\cup\{\theta_k,\eta_k:k\in\mathbb N\}$ とおく。閉包保存（CP）族とは、任意の部分族の和の閉包が各元の閉包の和に等しい族をいう。

$F\subseteq X$（任意の部分集合。閉でなくてよい）と $p\in F$ について、条件 $(R^G_p)$ を次で定める。ある $n_0$ があり、全ての $n\ge n_0$ に対し、$2^{-n}$ 閾値列と、$X$ の開集合 $G_n$、閉集合 $G'_n$ で $p\in G_n\subseteq G'_n$ を満たすものがあって、次が成り立つ。$f\in F\cap G'_n$、$C\subseteq\mathbb P$ がコンパクト、$J\subseteq\mathbb N^{<\mathbb N}$ が有限ならば、点 $p_s\in D_s\setminus C$（$s\in J$）が存在して、全ての有限集合 $Q\subseteq D$ と $\varepsilon>0$ に対し次を満たす $g\in F$ がある。(1) $C$ 上 $d(g,f)<\varepsilon$。(2) $s\in J$ で $u_g(p_s)<\lambda$。(3) $q\in Q$、$\sigma\in\Sigma$、$u_f(q)\le\sigma$ ならば $u_g(q)<\sigma$。(4') $g\in G_n$。

**主張。** $(R^G_p)$ が成り立てば、$p$ は部分空間 $F$ で、開集合からなる単一の CP 開近傍基（全ての元が $p$ を含み、$p$ の任意の開近傍がある元を含む CP 族）を持つ。

## L-0346 [非形式検証済み/未着手]
仮定: ['$h:\\mathbb P\\to\\mathbb P$ は連続で $h\\circ h=h$', '(2) では (H)：どの円筒 $[s]$ の像 $h([s])$ も $\\mathbb P$ のコンパクト集合に含まれない']
**記号。** $\mathbb N=\{0,1,2,\dots\}$、$\mathbb P=\mathbb N^{\mathbb N}$（離散空間 $\mathbb N$ の可算積）、$Z=C_k(\mathbb P,\mathbb R)$（コンパクト開位相）。有限列 $s\in\mathbb N^{<\mathbb N}$ に対し $[s]:=\{x\in\mathbb P:s\text{ は }x\text{ の始切片}\}$、$z_s:=s^\frown0^\omega$、$D:=\{z_s:s\in\mathbb N^{<\mathbb N}\}$、$D_s:=D\cap[s]$。$h:\mathbb P\to\mathbb P$ を $h\circ h=h$ を満たす連続写像とし、$F_h:=\{f\in Z:\forall x\in\mathbb P,\ |f(x)|\ge|f(h(x))|\}$ とおく。（これは、空でない閉集合 $K$ への連続レトラクション $h$ を考えることと同じである。$K:=h(\mathbb P)=\{x:h(x)=x\}$ は空でない閉集合で、$h|_K=\mathrm{id}_K$。）
**主張。**
(1) $V'\subseteq\mathbb P$ が clopen ならば、$N:=h^{-1}(V')$ は clopen で、全ての $y\in\mathbb P$ で $y\in N\iff h(y)\in N$。さらに $f_1,f_2\in F_h$ に対し、$N$ 上 $f_1$、$\mathbb P\setminus N$ 上 $f_2$ である写像は $F_h$ に属する。
(2) $h$ が次の (H) を満たすとする。(H)：全ての $s\in\mathbb N^{<\mathbb N}$ について、$h([s])$ は $\mathbb P$ のどのコンパクト集合にも含まれない。このとき、任意のコンパクト集合 $C\subseteq\mathbb P$（空を許す）と有限集合 $J\subseteq\mathbb N^{<\mathbb N}$（空を許す）に対し、点 $p_s\in D_s$（$s\in J$）と clopen 集合 $V'\subseteq\mathbb P$ があって、$N:=h^{-1}(V')$ は全ての $p_s$（$s\in J$）を含み、$N\cap C=\emptyset$ である。とくに $p_s\in D_s\setminus C$。

## L-0347 [非形式検証済み/未着手]
仮定: ['$h:\\mathbb P\\to\\mathbb P$ は連続で $h\\circ h=h$', '(2) では $p,f\\in F_h$、閾値列は (T) を満たし、$C$ はコンパクト、$Q\\subseteq D$ は有限、$\\varepsilon>0$']
**記号。** $\mathbb N=\{0,1,2,\dots\}$、$\mathbb P=\mathbb N^{\mathbb N}$、$Z=C_k(\mathbb P,\mathbb R)$（コンパクト開位相）、$D:=\{s^\frown0^\omega:s\in\mathbb N^{<\mathbb N}\}\subseteq\mathbb P$。$h:\mathbb P\to\mathbb P$ を $h\circ h=h$ を満たす連続写像とし（同値に、空でない閉集合 $K:=h(\mathbb P)$ への連続レトラクション。$K$ のコンパクト性は仮定しない）、$F_h:=\{f\in Z:\forall x\in\mathbb P,\ |f(x)|\ge|f(h(x))|\}$ とおく。$\Theta>0$ に対する $\Theta$ 閾値列とは、$0<\lambda<\theta_0<\eta_0<\theta_1<\eta_1<\cdots<\Theta$、$\theta_k\to\Theta$ を満たす実数列をいい、$\Sigma:=\{\lambda\}\cup\{\theta_k,\eta_k:k\in\mathbb N\}$ とおく。$p\in Z$ に対し $E_1:=\{|p(q)|:q\in D\}$、$E:=\{|p(q)|+|p(h(q))|:q\in D\}$ とし、次の条件を (T) と呼ぶ。(T)：$\Sigma\cap E_1=\emptyset$、かつ全ての $\sigma,\sigma'\in\Sigma$（$\sigma=\sigma'$ を含む）で $\sigma+\sigma'\notin E$。
**主張。**
(1) 任意の $p\in Z$ と $\Theta>0$ に対し、(T) を満たす $\Theta$ 閾値列がある。
(2) $p,f\in F_h$、$\Theta>0$ とし、$\Theta$ 閾値列は $p$ について (T) を満たすとする。$C\subseteq\mathbb P$ をコンパクト集合（空を許す）、$Q\subseteq D$ を有限集合（空を許す）、$\varepsilon>0$ とする。このとき $g\in F_h$ で次を満たすものがある。(i) $C$ 上 $|g-f|<\varepsilon$。(ii) 全ての $q\in Q$、$\sigma\in\Sigma$ について、$|f(q)-p(q)|\le\sigma$ ならば $|g(q)-p(q)|<\sigma$。

