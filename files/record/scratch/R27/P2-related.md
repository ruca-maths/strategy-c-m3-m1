## L-0109 [非形式検証済み/未着手] deps=['L-0107', 'L-0108'] 証明: ledger/proofs/L-0109.md
仮定: ['各位相空間は `Type 0`（または任意の固定された宇宙）に属し、$M_1, M_2$ は `SPEC.md` §2.4, §2.5 に従う。']
ZFC において、次の 3 命題は互いに同値である：
- (i) すべての $M_2$ 空間は $M_1$ 空間（`Proj.IsM1`）である；
- (ii) すべての $M_1$ 空間 $(Z, \tau_Z)$ とすべての閉部分空間 $F \subseteq Z$ に対し、$(F, \tau_F)$ は $M_1$ 空間である；
- (iii) すべての $M_1$ 空間 $(Z, \tau_Z)$ と、$Z \setminus F$ のすべての点が $Z$ の孤立点となるすべての疎閉部分空間 $F \subseteq Z$ に対し、$(F, \tau_F)$ は $M_1$ 空間である。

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

## L-0286 [非形式検証済み/形式検証済み] deps=['L-0007', 'L-0188', 'L-0279'] 証明: ledger/proofs/L-0286.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）、$p\\in X$ である。', '(ii) では、$\\mathcal L$ の全ての元 $L$ が $p\\in\\operatorname{cl}L$ を満たす。']
$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）、$p\in X$ とし、$A_H(X)$ は `[L-0188]` の定義による。次の 2 条件は同値である。
(i) $p\in A_H(X)$。すなわち、開集合からなる単一の CP 族 $\mathcal W$ で、全ての $W\in\mathcal W$ が $p\in\operatorname{cl}W$ を満たし、$p$ の任意の開近傍がある $W\in\mathcal W$ を含むものが存在する。
(ii) 開集合の族 $\mathcal L=\bigcup_{n\in\mathbb N}\mathcal L_n$（各 $\mathcal L_n$ は単一の CP 族。空族を許す）で、全ての $L\in\mathcal L$ が $p\in\operatorname{cl}L$ を満たし、$p$ の任意の開近傍がある $L\in\mathcal L$ を含むものが存在する。
（(ii) から条件 $p\in\operatorname{cl}L$ を外してよいとは主張しない。）

## L-0327 [非形式検証済み/未着手] deps=['L-0039', 'L-0062', 'L-0267'] 証明: ledger/proofs/L-0327.md
仮定: ['(M,d) は空でない可分距離空間', 'F は C_k(P,M) の任意の部分集合（閉でなくてよい）、p は F の点', '(a) では条件 (R_p)、(b) では M=R と条件 (S_p)']
**記号。** $\mathbb N=\{0,1,2,\dots\}$、$\mathbb P=\mathbb N^{\mathbb N}$、$(M,d)$ は空でない可分距離空間、$X:=C_k(\mathbb P,M)$（コンパクト開位相）。有限列 $s$ の長さを $|s|$、円筒を $[s]$、始切片を $x|_n$、「$s$ は $t$ の始切片（等号を含む）」を $s\subseteq t$ と書く。$z_s:=s^\frown0^\omega$、$D:=\{z_s:s\in\mathbb N^{<\mathbb N}\}$、$D_s:=D\cap[s]$。$p\in X$ と $f\in X$ に対し $u_f(x):=d(f(x),p(x))$、$\sup_\emptyset u_f:=0$。$\Theta>0$ に対する **$\Theta$ 閾値列**とは、$0<\lambda<\theta_0<\eta_0<\theta_1<\eta_1<\cdots<\Theta$、$\theta_k\to\Theta$ を満たす実数列をいい、$\Sigma:=\{\lambda\}\cup\{\theta_k,\eta_k:k\in\mathbb N\}$ とおく。

$F\subseteq X$（任意の部分集合）と $p\in F$ について、条件 $(R_p)$ を次で定める。ある $n_0$ があり、全ての $n\ge n_0$ に対し、$2^{-n}$ 閾値列、コンパクト集合 $A\subseteq\mathbb P$（空を許す）、$\tau>0$ があって次が成り立つ。$f\in F$ が $\sup_A u_f\le\tau$ を満たし、$C\subseteq\mathbb P$ がコンパクト、$J\subseteq\mathbb N^{<\mathbb N}$ が有限ならば、点 $p_s\in D_s\setminus C$（$s\in J$）が存在して、全ての有限集合 $Q\subseteq D$ と $\varepsilon>0$ に対し次の (1)–(4) を満たす $g\in F$ がある。(1) $C$ 上 $d(g,f)<\varepsilon$。(2) $s\in J$ で $u_g(p_s)<\lambda$。(3) $q\in Q$、$\sigma\in\Sigma$、$u_f(q)\le\sigma$ ならば $u_g(q)<\sigma$。(4) $\sup_A u_g<\tau$。

**主張。** (a) $(R_p)$ が成り立てば、$p$ は部分空間 $F$ で、開集合からなる単一の閉包保存（CP）開近傍基を持つ。
(b) $M=\mathbb R$ とし、$r\in(0,\infty]$ について次の $(S_p)$ が成り立てば $(R_p)$ が成り立つ。$(S_p)$：全ての $f\in F$、コンパクト集合 $C$、$C$ と交わらない clopen 集合 $U$（空を許す）、$\varepsilon>0$、有限集合 $Q\subseteq\mathbb P$ に対し、$g\in F$ で、$U$ 上 $g=p$、$C$ 上 $|g-f|<\varepsilon$、$\mathbb P$ 上 $|g-p|\le|f-p|$、かつ $q\in Q$、$0<|f(q)-p(q)|<r$ ならば $|g(q)-p(q)|<|f(q)-p(q)|$、となるものがある。

## L-0328 [非形式検証済み/未着手] deps=['L-0005', 'L-0039', 'L-0151', 'L-0308', 'L-0327'] 証明: ledger/proofs/L-0328.md
仮定: ['M は可分距離化可能空間', 'F は C_k(P,M) の部分集合で、clopen 集合上の貼り合わせ (P) で閉じている']
$\mathbb P=\mathbb N^{\mathbb N}$ とし、$M$ を可分距離化可能空間（$M=\emptyset$ を許す）、$F\subseteq C_k(\mathbb P,M)$（コンパクト開位相、部分空間位相を入れる）を次の性質 (P) を持つ任意の部分集合（閉でなくてよい、空でもよい）とする。(P)：全ての $f,g\in F$ と clopen 集合 $U\subseteq\mathbb P$ に対し、$U$ 上 $g$、$\mathbb P\setminus U$ 上 $f$ である写像は $F$ に属する。このとき $F$ は $M_3$ 空間かつ $M_1$ 空間（`Proj.IsM3` かつ `Proj.IsM1`）である。とくに、任意の部分集合の族 $S_x\subseteq M$（$x\in\mathbb P$。閉性も $x$ についての正則性も仮定しない）に対し、$\{f\in C_k(\mathbb P,M):\forall x,\ f(x)\in S_x\}$ は $M_1$ 空間である。

## L-0340 [非形式検証済み/未着手] deps=['L-0039', 'L-0062', 'L-0267'] 証明: ledger/proofs/L-0340.md
仮定: ['$(M,d)$ は空でない可分距離空間、$X=C_k(\\mathbb P,M)$', '$F\\subseteq X$ は任意の部分集合、$p\\in F$', '条件 $(R^G_p)$（点 $p_s$ は $Q,\\varepsilon$ より前に選ばれる）']
**記号。** $\mathbb N=\{0,1,2,\dots\}$、$\mathbb P=\mathbb N^{\mathbb N}$、$(M,d)$ は空でない可分距離空間、$X:=C_k(\mathbb P,M)$（コンパクト開位相）。有限列 $s$ の長さを $|s|$、円筒を $[s]$、$x\in\mathbb P$ の長さ $n$ の始切片を $x|_n$、「$s$ は $t$ の始切片（等号を含む）」を $s\subseteq t$ と書く。$z_s:=s^\frown0^\omega$、$D:=\{z_s:s\in\mathbb N^{<\mathbb N}\}$、$D_s:=D\cap[s]$。$p,f\in X$ に対し $u_f(x):=d(f(x),p(x))$。$\Theta>0$ に対する **$\Theta$ 閾値列**とは、$0<\lambda<\theta_0<\eta_0<\theta_1<\eta_1<\cdots<\Theta$、$\theta_k\to\Theta$ を満たす実数列をいい、$\Sigma:=\{\lambda\}\cup\{\theta_k,\eta_k:k\in\mathbb N\}$ とおく。閉包保存（CP）族とは、任意の部分族の和の閉包が各元の閉包の和に等しい族をいう。

$F\subseteq X$（任意の部分集合。閉でなくてよい）と $p\in F$ について、条件 $(R^G_p)$ を次で定める。ある $n_0$ があり、全ての $n\ge n_0$ に対し、$2^{-n}$ 閾値列と、$X$ の開集合 $G_n$、閉集合 $G'_n$ で $p\in G_n\subseteq G'_n$ を満たすものがあって、次が成り立つ。$f\in F\cap G'_n$、$C\subseteq\mathbb P$ がコンパクト、$J\subseteq\mathbb N^{<\mathbb N}$ が有限ならば、点 $p_s\in D_s\setminus C$（$s\in J$）が存在して、全ての有限集合 $Q\subseteq D$ と $\varepsilon>0$ に対し次を満たす $g\in F$ がある。(1) $C$ 上 $d(g,f)<\varepsilon$。(2) $s\in J$ で $u_g(p_s)<\lambda$。(3) $q\in Q$、$\sigma\in\Sigma$、$u_f(q)\le\sigma$ ならば $u_g(q)<\sigma$。(4') $g\in G_n$。

**主張。** $(R^G_p)$ が成り立てば、$p$ は部分空間 $F$ で、開集合からなる単一の CP 開近傍基（全ての元が $p$ を含み、$p$ の任意の開近傍がある元を含む CP 族）を持つ。

## L-0341 [非形式検証済み/未着手] deps=[] 証明: ledger/proofs/L-0341.md
仮定: ['$a,b\\in\\mathbb R$、$s\\in[0,1/2]$', '(ii)(iv) では $a\\neq0$', "(iv) では $|a'|=|a|$、$|b'|\\le|b|$、$ab\\ge0$（$a'b'$ の符号は問わない）"]
$a,v\in\mathbb R$ に対し $c(a,v):=\max(-|a|,\min(|a|,v))$ とおく。$a,b\in\mathbb R$、$s\in[0,1/2]$ とし、$w:=a+s\,c(a,b-a)$、$w':=(1-s)a$ とおく。また $a\neq0$ のとき、$ab\ge0$ なら $d(a,b):=\min(|a|,|b|-|a|)$、$ab<0$ なら $d(a,b):=-|a|$ と定める。このとき次が成り立つ。
(i) $c$ は $\mathbb R^2$ 上で連続で、$|c(a,b-a)|=\min(|a|,|b-a|)$。$a=0$ なら $w=w'=0$。
(ii) $a\ne0$ なら $w,w'$ は $a$ と同符号で、$|w|=|a|+s\,d(a,b)$、$|w'|=(1-s)|a|$、$-|a|\le d(a,b)\le|a|$。とくに $(1-s)|a|\le|w|\le(1+s)|a|$。
(iii) $|w-b|=|a-b|-s\min(|a|,|a-b|)$、$|w'-b|\le|a-b|+s|a|$。
(iv) $a',b'\in\mathbb R$ が $|a'|=|a|\ne0$、$|b'|\le|b|$ を満たし、$ab\ge0$ ならば、$d(a',b')\le d(a,b)$。

## L-0342 [非形式検証済み/未着手] deps=['L-0005', 'L-0039', 'L-0047', 'L-0151', 'L-0340', 'L-0341'] 証明: ledger/proofs/L-0342.md
仮定: ['$K\\subseteq\\mathbb P$ は空でないコンパクト集合', '$h:\\mathbb P\\to K$ は連続で $h|_K=\\mathrm{id}_K$']
$\mathbb P=\mathbb N^{\mathbb N}$、$Z:=C_k(\mathbb P,\mathbb R)$（コンパクト開位相）とする。$K\subseteq\mathbb P$ を空でない任意のコンパクト集合、$h:\mathbb P\to K$ を任意の連続レトラクション（$h|_K=\mathrm{id}_K$）とし、$F_h:=\{f\in Z:\forall x\in\mathbb P,\ |f(x)|\ge|f(h(x))|\}$（部分空間位相）とおく。このとき次が成り立つ。
(1) 全ての $p\in F_h$ は、$M=\mathbb R$、$F=F_h$、$n_0=0$ として [L-0340] の条件 $(R^G_p)$ を満たす。
(2) $F_h$ は $Z$ の閉部分空間で、その全ての点が $F_h$ で単一の閉包保存（CP）開近傍基を持ち、$F_h$ は $M_1$ 空間（`Proj.IsM1`）である。
とくに $K=2^{\mathbb N}$、$h(x)(i)=\min(x(i),1)$ のときも成り立つ。

## L-0267 [非形式検証済み/形式検証済み] deps=[] 証明: ledger/proofs/L-0267.md
仮定: ['$A\\subseteq\\mathbb N^{<\\mathbb N}$ は条件 (∗) を満たす。', '$b$ は非減少列に限る（この制限は外せない。`[X-0096]` を参照）。']
$\mathbb N=\{0,1,2,\dots\}$、$\mathbb N^{<\mathbb N}$ を $\mathbb N$ の有限列全体（空列を含む）とする。有限列 $s$ の長さを $|s|$、$x\in\mathbb N^{\mathbb N}$ の長さ $n$ の始切片を $x|_n$ と書き、$s\subseteq t$ は「$s$ は $t$ の始切片である」（等号を含む）を意味する。$\mathbb B:=\{b\in\mathbb N^{\mathbb N}:\forall i,\ b(i)\le b(i+1)\}$（非減少列）とし、$b\in\mathbb B$ に対し $T_b:=\{s\in\mathbb N^{<\mathbb N}:\forall i<|s|,\ s(i)\le b(i)\}$ とおく。$A\subseteq\mathbb N^{<\mathbb N}$ が次の条件 (∗) を満たすとする。
(∗) 任意の $x\in\mathbb N^{\mathbb N}$ に対し、すべての $n\in\mathbb N$ で $\{s\in A:x|_n\subseteq s\}$ が無限集合ならば、ある $n\in\mathbb N$ で $x|_n\in A$。
このとき、有限集合 $F\subseteq A$ が存在して、すべての $b\in\mathbb B$ について $T_b\cap A\neq\emptyset\Rightarrow T_b\cap F\neq\emptyset$ が成り立つ。

## L-0151 [非形式検証済み/未着手] deps=['L-0002', 'L-0054', 'L-0143', 'L-0146'] 証明: ledger/proofs/L-0151.md
仮定: ['`(X, τ)` は `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）であり、(1) では全点が CP 開近傍基を持ち（対偶では非 `M₁`）、(2) では第一可算（`Y ⊆ X` は任意部分集合）、(3) では高々可算閉集合 `E ⊆ X` に対し `X ∖ E` の全点が CP 開近傍基かつ `E` の各点が `σ`-CP 開近傍基を持つ。']
1. （全点 CP 開近傍基を持つ `M₃` 空間の `M₁` 性および非 `M₁` 空間における点障害の存在）：位相空間 `(X, τ)` において、点 `p ∈ X` の CP 開近傍基とは、開集合からなる閉包保存（CP）族 `𝒰(p) ⊆ τ` であって、(i) すべての `U ∈ 𝒰(p)` に対し `p ∈ U`、および (ii) 任意の開集合 `O ∈ τ`（`p ∈ O`）に対しある `U ∈ 𝒰(p)` が存在して `U ⊆ O` を満たすものをいう。もし `(X, τ)` が `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）であり、すべての点 `p ∈ X` が CP 開近傍基 `𝒰(p) ⊆ τ` を持つならば、`(X, τ)` は `M₁` 空間（`SPEC.md` §2.4 / `Proj.IsM1`）であり、かつ正則閉集合（`W = cl_X(int_X(W))`）からなる `σ`-CP 準基を持つ。対偶として、もし `M₃` 空間 `(X, τ)` が `M₁` 空間でないならば、`(X, τ)` は `M₂` 空間（`SPEC.md` §2.5）であって、しかも CP 開近傍基を持たない点 `p ∈ X` を少なくとも 1 つ含む。
2. （第一可算 `M₃ ⇒ M₁` 定理：`SPEC.md` §5 副目標 3）：すべての第一可算 `M₃` 空間 `(X, τ)` は `M₁` 空間（`Proj.IsM1`）である。さらに `(X, τ)` は正則閉集合からなる `σ`-CP 準基を持ち、任意の部分集合 `Y ⊆ X` に部分空間位相 `τ_Y := {U ∩ Y : U ∈ τ}` を入れた空間 `(Y, τ_Y)` も第一可算 `M₂` 空間かつ `M₁` 空間である。
3. （高々可算閉特異点を持つ `M₃` 空間の `M₁` 性）：点 `p ∈ X` の `σ`-CP 開近傍基とは、各 `𝒰_k(p) ⊆ τ`（`k ∈ ℕ`）が開集合の CP 族であるような列の和 `𝒰(p) = ⋃_{k ∈ ℕ} 𝒰_k(p)` であって、(i) すべての `U ∈ 𝒰(p)` に対し `p ∈ U`、および (ii) 任意の開集合 `O ∈ τ`（`p ∈ O`）に対しある `U ∈ 𝒰(p)` が存在して `U ⊆ O` を満たすものをいう。`(X, τ)` を `M₃` 空間、`E ⊆ X` を高々可算（空、有限、または可算無限）な閉集合とする。もし `X ∖ E` のすべての点 `x ∈ X ∖ E` が `X` において CP 開近傍基を持ち（とくに `X ∖ E` の全点で第一可算である場合を含む）、かつ各 `p ∈ E` が `X` において `σ`-CP 開近傍基を持つならば、`(X, τ)` は `M₁` 空間（`Proj.IsM1`）である。

## L-0265 [非形式検証済み/未着手] deps=['L-0002', 'L-0005', 'L-0179', 'L-0181', 'L-0184', 'L-0188', 'L-0189', 'L-0243', 'L-0246', 'L-0252', 'L-0263', 'L-0264'] 証明: ledger/proofs/L-0265.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\\emptyset$ を許す）である。', '(1) では $W\\in\\tau$、$W\\cap K_{\\mathrm{cl}}\\neq\\emptyset$。(2) では $A_H(X)=\\emptyset$。(3) では `¬Proj.IsM1(X)`。(4) では $K_{\\mathrm{cl}}\\neq\\emptyset$。']
位相空間が **$F_\sigma$-距離化可能**とは、その空間の閉集合の可算和 $\bigcup_{k\in\mathbb N}Y_k$ として表され、各 $Y_k$ が部分空間位相で距離化可能であることをいう（$Y_k=\emptyset$ を許す）。空間 $Z$ に対し、$A_H(Z)$、$K_H(Z)=Z\setminus A_H(Z)$、$C_{\mathrm{CP}}(Z)$ は `[L-0188]` の定義、残余核 $R_Z(Z)$ は `[L-0179]`（`[L-0189]`）の定義による。$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）とし、$K_{\mathrm{cl}}:=\operatorname{cl}_X(K_H(X))$ とおく。
(1) $W\in\tau$ が $W\cap K_{\mathrm{cl}}\neq\emptyset$ を満たすならば、部分空間 $W\cap K_{\mathrm{cl}}$ は $F_\sigma$-距離化可能でない。
(2) $A_H(X)=\emptyset$ ならば、$X$ の空でない開部分空間はどれも $F_\sigma$-距離化可能でない。
(3) $X$ が $M_1$ 空間でないならば、$R_X(X)\neq\emptyset$ であり、$R_X(X)$ の任意の点の任意の開近傍 $W$ に対し、$W\cap K_{\mathrm{cl}}$ は $F_\sigma$-距離化可能でない。
(4) $K_{\mathrm{cl}}\neq\emptyset$ ならば、$F:=K_{\mathrm{cl}}$ に対して `[L-0243]` の条件 (1)–(3) を満たす族 $\{K_{k,\alpha}:k\in\mathbb N,\ \alpha\in I_k\}$ は存在しない。したがって、`[L-0246]`(1) の仮定と `[L-0252]`(2) の仮定を満たす空間は存在しない。

## L-0266 [非形式検証済み/未着手] deps=['L-0002', 'L-0005', 'L-0007', 'L-0024', 'L-0151', 'L-0182', 'L-0184', 'L-0188', 'L-0212', 'L-0226', 'L-0254', 'L-0257'] 証明: ledger/proofs/L-0266.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\\emptyset$ を許す）である。', '(1) では $O\\in\\tau$ で $K_H(X)\\cap O$ が $\\sigma$-離散である。(2) では $S$ が $\\sigma$-離散で $X\\setminus S\\subseteq A_H(X)$ である。(3) では $X$ が $M_1$ でなく、$A_H(X)$ が稠密で、$\\operatorname{int}_X(\\operatorname{cl}_X(K_H(X)))\\neq\\emptyset$ である。']
$\mathbb N=\{0,1,2,\dots\}$ とする。空間 $Z$ に対し、$A_H(Z)$、$K_H(Z)=Z\setminus A_H(Z)$、$C_{\mathrm{CP}}(Z)$ は `[L-0184]`・`[L-0188]` の定義による。部分集合 $S\subseteq Z$ が **$\sigma$-離散**とは、$S$ が高々可算個の集合 $L_n$ の和で、各 $L_n$ が部分空間位相で離散であることをいう（高々可算集合は $\sigma$-離散である）。$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）とする。
(1) $O\in\tau$ で $K_H(X)\cap O$ が $\sigma$-離散ならば、$K_H(X)\cap O=\emptyset$、$O\subseteq C_{\mathrm{CP}}(X)$、かつ部分空間 $(O,\tau_O)$ は $M_1$ 空間である。
(2) $S\subseteq X$ が $\sigma$-離散で、$X\setminus S$ の全点が $A_H(X)$ に属する（たとえば $X\setminus S$ の全点で $X$ が第一可算である）ならば、`Proj.IsM1(X)` が成り立つ。$S$ が閉であることも、$S$ の点についての条件も仮定しない。
(3) $X$ が `¬Proj.IsM1(X)`、$\operatorname{cl}_X(A_H(X))=X$、$U:=\operatorname{int}_X(\operatorname{cl}_X(K_H(X)))\neq\emptyset$ を満たす（`[L-0212]`・`[L-0257]` の仮定）ならば、すべての空でない開集合 $O\subseteq U$ で $K_H(X)\cap O$ は $\sigma$-離散でなく、とくに非可算である。したがって、`[L-0257]` の分岐 (1)(2) の $W$ と分岐 (3) の $U$ のどれについても、その空でない開部分空間 $O$ で $K_H(O)$ が $\sigma$-離散になることはない。

## X-0098 行き止まり
`[L-0268]` の CP 族 $\{W_b:b\in\mathbb B\}$ の跡 $\{W_b\cap F:b\in\mathbb B\}$ は、$C_k(\mathbb P,\mathbb R)$ の全ての閉部分空間 $F$ で CP である。
反例/理由: $b_k:=0^k{}^\frown1^\omega$、$\varepsilon_k:=2^{-k-1}$ とし、$h_k$ を、$\bigcup_{i<k}[0^i{}^\frown1]$ 上で $1+\varepsilon_k$、その他で $1-\varepsilon_k$ と定める。$F:=\{\mathbf 1\}\cup\{h_k:k\in\mathbb N\}$（収束列とその極限。コンパクトなので閉）では、$h_k\in W_{b_k}$、$i<k$ なら $h_k\notin W_{b_i}$、$\mathbf 1\notin W_{b_i}$ である。各 $W_{b_i}\cap F$ は $\mathbf 1$ を含まない有限集合だが、$\mathbf 1$ は $\bigcup_i(W_{b_i}\cap F)$ の閉包に属する。

## X-0108 行き止まり
$C_k(\mathbb P,\mathbb R)$ の閉部分空間 $F_*=\{f:\forall x,\ |f(x)|\ge|f(x_*)|\}$ は、条件 $(S_{\mathbf 0})$（[L-0282]）がどの $r$ でも破れるので、点 $\mathbf 0$ が単一 CP 開近傍基を持たず、$F_*$ は $M_1$ でない。
反例/理由: $F_*$ 自身。$(S_{\mathbf 0})$ は破れる（$f=\mathbf 1$、$M=\{x_*\}$、$x_*$ を含まない非空 clopen $U$、$\varepsilon<1$）が、$F_*$ の全ての点は単一 CP 開近傍基を持ち、$F_*$ は $M_1$ である（候補 L-0329）。

## X-0109 行き止まり
$C_k(\mathbb P,M)$（$M$ は可分距離化可能）の、$x$ ごとに値域を指定した部分空間 $\{f:\forall x,\ f(x)\in S_x\}$（より一般に clopen 集合上の貼り合わせで閉じた部分空間）の中に、$M_3$ で $M_1$ でないものが存在する。
反例/理由: 存在しない（否定の証明）。そのような部分空間は全て $M_3$ かつ $M_1$ である（候補 L-0328）。X-0099（区間型 $F_{[0,1]}$ など）と X-0103（値域の取り替え）を含む範囲の拡張。

## X-0116 行き止まり
$\mathbb P=\mathbb N^{\mathbb N}$ の空でないコンパクト集合 $K$ と連続レトラクション $h:\mathbb P\to K$ で、$F_h=\{f\in C_k(\mathbb P,\mathbb R):\forall x,\ |f(x)|\ge|f(h(x))|\}$ が $M_1$ でないものがある。とくに $K=2^{\mathbb N}$、$h(x)(i)=\min(x(i),1)$ のとき、$p|_K$ の零点集合が空でなく $K$ で開でない点 $p\in F_h$ で、単一 CP 開近傍基を持たないものがある。
反例/理由: 存在しない（否定の証明）。任意の空でないコンパクト集合 $K$ と任意の連続レトラクション $h$ について、$F_h$ の全ての点は単一 CP 開近傍基を持ち、$F_h$ は $M_1$ である（候補 L-0342。依存: L-0340、L-0341、L-0005、L-0039、L-0047、L-0151）。零点集合が混合型の点（例 $p(x)=\sum_i\min(x(i),1)2^{-i}$）も含む。[X-0108]（$K$ が 1 点の場合）の拡張である。$h$ の像がコンパクトでない場合や、$h$ がレトラクションでない場合については何も示していない。

