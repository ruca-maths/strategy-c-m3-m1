## L-0005 [非形式検証済み/形式検証済み] deps=[] 証明: ledger/proofs/L-0005.md
仮定: ['$(X, \\tau)$ は $M_3$ 空間である（SPEC.md §2.6 / Proj.IsM3）。', '$Y \\subseteq X$ は部分空間位相 $\\tau_Y = \\{U \\cap Y : U \\in \\tau\\}$ を備える任意の部分集合である。']
任意の位相空間 $(X, \tau)$ が $M_3$ 空間であり、$Y \subseteq X$ が任意の部分集合であるとき、部分空間 $(Y, \tau_Y)$（ここで $\tau_Y := \{U \cap Y : U \in \tau\}$）も $M_3$ 空間である。

## L-0047 [非形式検証済み/未着手] deps=['L-0030', 'L-0039', 'L-0040'] 証明: ledger/proofs/L-0047.md
仮定: ['$\\mathbb{P} = \\mathbb{N}^{\\mathbb{N}}$ は離散空間 $\\mathbb{N}$ の可算直積空間であり、$C_k(\\mathbb{P}, \\mathbb{R})$ はコンパクト開位相 $\\tau_k$ を備える。']
$\mathbb{P} := \mathbb{N}^{\mathbb{N}}$（離散位相を持つ $\mathbb{N} = \{0, 1, 2, \dots\}$ の可算直積位相空間）、$\mathcal{K}(\mathbb{P})$ を $\mathbb{P}$ のコンパクト部分集合全体、$\mathcal{K}^*(\mathbb{P}) := \mathcal{K}(\mathbb{P}) \setminus \{\emptyset\}$、$\mathcal{O}^*(\mathbb{P})$ を $\mathbb{P}$ の非空な開かつ閉（clopen）部分集合全体とする。連続関数全体の集合 $C(\mathbb{P}, \mathbb{R})$ において、各 $f \in C(\mathbb{P}, \mathbb{R})$、$K \in \mathcal{K}(\mathbb{P})$、$\varepsilon > 0$ に対し $B(f; K, \varepsilon) := \{g \in C(\mathbb{P}, \mathbb{R}) : \forall x \in K,\ |g(x) - f(x)| < \varepsilon\}$ とおき、$\{B(f; K, \varepsilon) : K \in \mathcal{K}(\mathbb{P}),\ \varepsilon > 0\}$ を $f$ の基本開近傍系とする位相空間を $C_{\mathcal{K}(\mathbb{P})}(\mathbb{P}, \mathbb{R})$ と書く。また $C_k(\mathbb{P}, \mathbb{R})$ を $C(\mathbb{P}, \mathbb{R})$ にコンパクト開位相 $\tau_k$（準基 $\{W(K, U) : K \in \mathcal{K}(\mathbb{P}),\ U \subseteq \mathbb{R}\text{ 開}\}$、$W(K, U) := \{f \in C(\mathbb{P}, \mathbb{R}) : f(K) \subseteq U\}$）を入れた空間とし、$\mathbf{0} \in C(\mathbb{P}, \mathbb{R})$ を恒等的に $0$ をとる定数関数とする。また位相空間が非 $\sigma$-離散であるとは、可算個の離散部分空間の和として表せないことをいう。各 $K \in \mathcal{K}^*(\mathbb{P})$ に対し累積最大値列 $\tilde{b}_K(i) := \max_{0 \le j \le i} \max_{x \in K} x(j)$ により $\varphi(K) := \{y \in \mathbb{P} : \forall i \in \mathbb{N},\ y(i) \le \tilde{b}_K(i)\}$ とおくと、次が成り立つ：(1) $\varphi : \mathcal{K}^*(\mathbb{P}) \to \mathcal{K}^*(\mathbb{P})$ は well-defined（$K \subseteq \varphi(K) \in \mathcal{K}^*(\mathbb{P})$）であり、さらに有限木 $T_V$ から構成される非空有限集合値写像 $\Phi : \mathcal{O}^*(\mathbb{P}) \to \mathcal{K}^*(\mathbb{P})$ であって、すべての $V \in \mathcal{O}^*(\mathbb{P})$ で $\Phi(V) \subseteq V$ かつすべての $K \in \mathcal{K}^*(\mathbb{P})$ で $V \cap K \neq \emptyset \implies \varphi(K) \cap \Phi(V) \neq \emptyset$ を満たすものが存在する；(2) したがって $C_k(\mathbb{P}, \mathbb{R})$ は $C_{\mathcal{K}(\mathbb{P})}(\mathbb{P}, \mathbb{R})$ と位相が一致し、非可算・非 $\sigma$-離散・$\mathbf{0}$ において非第一可算な $T_3$ 空間であり、かつ $M_3$ 空間（`Proj.IsM3`）である。

## L-0268 [非形式検証済み/未着手] deps=['L-0039', 'L-0047', 'L-0267'] 証明: ledger/proofs/L-0268.md
仮定: ['$X=C_k(\\mathbb P,\\mathbb R)$ はコンパクト開位相を持つ（`[L-0047]`(2) より $\\{B(f;K,\\varepsilon):K\\subseteq\\mathbb P\\text{ コンパクト},\\ \\varepsilon>0\\}$ が $f$ の基本近傍系をなす）。', '$b$ は非減少列 $\\mathbb B$ を動く。各 $D_s$ の番号づけは固定する。']
**記号。** $\mathbb N=\{0,1,2,\dots\}$、$\mathbb P=\mathbb N^{\mathbb N}$、$X=C_k(\mathbb P,\mathbb R)$、$B(f;K,\varepsilon)=\{g\in X:\forall x\in K,\ |g(x)-f(x)|<\varepsilon\}$（`[L-0047]`）。$\mathbb N^{<\mathbb N}$、$|s|$、$[s]$、$x|_n$、$K_b=\prod_i\{0,\dots,b(i)\}$ は `[L-0039]` の通り。$\langle\rangle$ は空列、$s^\frown j$ は連結、$s\subseteq t$ は「$s$ は $t$ の始切片」（等号を含む）。$z_s:=s^\frown0^\omega\in[s]$、$D:=\{z_s:s\in\mathbb N^{<\mathbb N}\}$、$D_s:=D\cap[s]$（可算無限集合）とし、各 $s$ に対し単射な番号づけ $D_s=\{y^s_0,y^s_1,\dots\}$ を固定する（どの番号づけでもよい）。$\theta_k:=2-2^{-k}$、$\eta_k:=2-2^{-(k+1)}$（$k\in\mathbb N$）とし、
$$L_s^k:=\{f\in X:\exists n,\ |f(y^s_n)|<\tfrac12\ \land\ \forall i<n,\ |f(y^s_i)|<\eta_k\}$$
とおく。$f\in X$ の状態 $\kappa_f:\mathbb N^{<\mathbb N}\to\mathbb N$ を、$\kappa_f(\langle\rangle)=0$、$f\in L_s^{\kappa_f(s)}$ のとき $\kappa_f(s^\frown j)=\kappa_f(s)+1$、それ以外のとき $\kappa_f(s^\frown j)=\kappa_f(s)$、で定める。$\mathbb B:=\{b\in\mathbb N^{\mathbb N}:\forall i,\ b(i)\le b(i+1)\}$、$b\in\mathbb B$ に対し $T_b:=\{s:\forall i<|s|,\ s(i)\le b(i)\}$ とし、$W_b$ を次の 2 条件を満たす $f\in X$ の全体とする。
(W1) $\forall s\in T_b,\ |f(z_s)|<\theta_{\kappa_f(s)}$。
(W2) $\forall x\in K_b,\ \exists n\in\mathbb N,\ |f(x)|<\theta_{\kappa_f(x|_n)}$。
**主張。** (1) 任意の $b\in\mathbb B$ に対し、$W_b$ は $X$ の開集合で、$B(\mathbf 0;K_b,1)\subseteq W_b\subseteq B(\mathbf 0;K_b,2)$。(2) $\{W_b:b\in\mathbb B\}$ は $X$ で単一の閉包保存（CP）族である。すなわち、すべての $\mathbb B'\subseteq\mathbb B$ で $\operatorname{cl}_X\bigcup_{b\in\mathbb B'}W_b=\bigcup_{b\in\mathbb B'}\operatorname{cl}_X(W_b)$。

## L-0269 [非形式検証済み/未着手] deps=['L-0039', 'L-0047', 'L-0151', 'L-0184', 'L-0268'] 証明: ledger/proofs/L-0269.md
仮定: ['$X=C_k(\\mathbb P,\\mathbb R)$ はコンパクト開位相を持つ。ほかの仮定はない（ZFC）。']
$\mathbb N=\{0,1,2,\dots\}$、$\mathbb P=\mathbb N^{\mathbb N}$、$X=C_k(\mathbb P,\mathbb R)$（コンパクト開位相、`[L-0047]`）とし、$A_H(X)$、$C_{\mathrm{CP}}(X)$ は `[L-0184]` の定義による。このとき次が成り立つ。
(1) 定数関数 $\mathbf 0$ は $X$ で単一 CP 開近傍基を持つ。すなわち、開集合からなる単一の閉包保存族 $\mathcal U$ で、全ての $U\in\mathcal U$ が $\mathbf 0$ を含み、$\mathbf 0$ の任意の開近傍がある $U\in\mathcal U$ を含むものが存在する。
(2) $C_{\mathrm{CP}}(X)=A_H(X)=X$ であり、`Proj.IsM1(X)` が成り立つ。

## L-0276 [非形式検証済み/未着手] deps=['L-0188'] 証明: ledger/proofs/L-0276.md
仮定: ['$X$ は任意の位相空間、$p\\in X$ である。', '(ii) の族 $\\mathcal L$ の元は、全て空でない開集合である（この条件は外せない。空集合だけの族 $\\{\\emptyset\\}$ は (ii-1)(ii-2) を満たす）。']
位相空間 $X$ の部分集合族 $\mathcal W$ が単一 CP 族とは、任意の部分族 $\mathcal S\subseteq\mathcal W$ で $\operatorname{cl}\bigcup\mathcal S=\bigcup_{W\in\mathcal S}\operatorname{cl}W$ となることをいう。$X$ を任意の位相空間（分離公理は仮定しない）、$p\in X$ とし、$A_H(X)$ は `[L-0188]` の定義による（すなわち $p\in A_H(X)$ は、開集合の単一 CP 族 $\mathcal W$ で、全ての $W\in\mathcal W$ が $p\in\operatorname{cl}W$ を満たし、$p$ の任意の開近傍がある $W\in\mathcal W$ を含むものが存在することをいう）。このとき次の 2 条件は同値である。
(i) $p\in A_H(X)$。
(ii) $X$ の空でない開集合からなる族 $\mathcal L$ で、次の 2 条件を満たすものが存在する。(ii-1) $p$ の任意の開近傍 $O$ に対し、$L\subseteq O$ となる $L\in\mathcal L$ がある。(ii-2) 任意の $\mathcal L'\subseteq\mathcal L$ と、$x\neq p$ を満たす任意の $x\in\operatorname{cl}\bigcup\mathcal L'$ に対し、$x\in\operatorname{cl}L$ となる $L\in\mathcal L'$ がある。
（(ii) では、$p\in\operatorname{cl}L$ も、点 $p$ における閉包保存性も仮定していない。）

## L-0281 [非形式検証済み/未着手] deps=['L-0006', 'L-0151', 'L-0178', 'L-0179', 'L-0184', 'L-0188', 'L-0192', 'L-0280'] 証明: ledger/proofs/L-0281.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\\emptyset$ を許す）である。']
$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）とし、$A_H(X)$、$K_H(X)=X\setminus A_H(X)$、$C_{\mathrm{CP}}(X)$ は `[L-0188]`、述語 $I_X(\cdot)$ は `[L-0178]`、残余核 $R_X(X)=X\setminus\bigcup\{W\in\tau:I_X(W)\}$ は `[L-0179]` の定義による。このとき次が成り立つ。
(1) この $X$ について、次の 3 条件は互いに同値である：`Proj.IsM1(X)`（`SPEC.md` §2.4）；$C_{\mathrm{CP}}(X)=X$；$K_H(X)=\emptyset$。
(2) $R_X(X)=\operatorname{cl}_X(K_H(X))$。
（(1) は、与えられた $M_3$ 空間について 3 条件の真偽が一致することを述べるだけで、全ての $M_3$ 空間でこれらが成り立つかどうかは主張しない。$M_1$ 空間は `[L-0006]` より $M_3$ 空間なので、(1) から、$M_1$ 空間の全ての点は単一 CP 開近傍基を持つ。）

## L-0282 [非形式検証済み/未着手] deps=['L-0039', 'L-0047', 'L-0188', 'L-0267', 'L-0268'] 証明: ledger/proofs/L-0282.md
仮定: ['$Z=C_k(\\mathbb P,\\mathbb R)$ はコンパクト開位相を持つ。', '$F\\subseteq Z$ は任意の部分集合、$p\\in F$、$r\\in(0,\\infty]$ で、$(S_p)$ が成り立つ。']
$\mathbb N=\{0,1,2,\dots\}$、$\mathbb P=\mathbb N^{\mathbb N}$、$Z:=C_k(\mathbb P,\mathbb R)$（コンパクト開位相、`[L-0047]`）とし、$C_{\mathrm{CP}}(\cdot)$（単一 CP 開近傍基を持つ点の全体）は `[L-0188]` の定義による。$F\subseteq Z$ を任意の部分集合（閉でなくてよい）とし、部分空間位相を入れる。$p\in F$、$r\in(0,\infty]$ とし、次の条件 $(S_p)$ を仮定する。
$(S_p)$ 全ての $f\in F$、コンパクト集合 $M\subseteq\mathbb P$、$U\cap M=\emptyset$ である clopen 集合 $U\subseteq\mathbb P$（空を許す）、$\varepsilon>0$、有限集合 $Q\subseteq\mathbb P$ に対し、次の (i)〜(iv) を満たす $g\in F$ が存在する。(i) $U$ 上 $g=p$。(ii) $M$ 上 $|g-f|<\varepsilon$。(iii) $\mathbb P$ 上 $|g-p|\le|f-p|$。(iv) $q\in Q$、$0<|f(q)-p(q)|<r$ ならば $|g(q)-p(q)|<|f(q)-p(q)|$。
このとき $p\in C_{\mathrm{CP}}(F)$ である。すなわち、$p$ は部分空間 $F$ で、開集合からなる単一の CP 開近傍基を持つ。

## L-0283 [非形式検証済み/未着手] deps=['L-0005', 'L-0047', 'L-0151', 'L-0184', 'L-0188', 'L-0269', 'L-0282'] 証明: ledger/proofs/L-0283.md
仮定: ['$Z=C_k(\\mathbb P,\\mathbb R)$ はコンパクト開位相を持つ。', '(1) では $F\\neq\\emptyset$ で、各 $p\\in F$ である $r_p$ について $(S_p)$ が成り立つ。', '(2) では $F_{\\alpha,\\beta}\\neq\\emptyset$ である。', '(3) では $S$ は空でない閉集合で、異なる連結成分の点の距離が $d>0$ 以上である。']
$\mathbb P=\mathbb N^{\mathbb N}$、$Z:=C_k(\mathbb P,\mathbb R)$（コンパクト開位相、`[L-0047]`）とし、$Z$ の部分集合には部分空間位相を入れる。$A_H(\cdot)$、$K_H(\cdot)$、$C_{\mathrm{CP}}(\cdot)$ は `[L-0188]` の定義による。$F\subseteq Z$、$p\in F$、$r\in(0,\infty]$ に対し、条件 $(S_p)$（パラメータ $r$）を次で定める：全ての $f\in F$、コンパクト集合 $M\subseteq\mathbb P$、$U\cap M=\emptyset$ である clopen 集合 $U\subseteq\mathbb P$（空を許す）、$\varepsilon>0$、有限集合 $Q\subseteq\mathbb P$ に対し、(i) $U$ 上 $g=p$、(ii) $M$ 上 $|g-f|<\varepsilon$、(iii) $\mathbb P$ 上 $|g-p|\le|f-p|$、(iv) $q\in Q$、$0<|f(q)-p(q)|<r$ ならば $|g(q)-p(q)|<|f(q)-p(q)|$、を満たす $g\in F$ が存在する。このとき次が成り立つ。
(1) $F\subseteq Z$ が空でなく、各 $p\in F$ に対しある $r_p\in(0,\infty]$ で $(S_p)$（パラメータ $r_p$）が成り立つならば、`Proj.IsM1(F)`。
(2) $\alpha,\beta:\mathbb P\to[-\infty,\infty]$ を任意の関数（連続性は仮定しない）とし、$F_{\alpha,\beta}:=\{f\in Z:\forall x\in\mathbb P,\ \alpha(x)\le f(x)\le\beta(x)\}$ とおく。$F_{\alpha,\beta}\neq\emptyset$ ならば、$F_{\alpha,\beta}$ は $Z$ の閉集合で、`Proj.IsM1`$(F_{\alpha,\beta})$ が成り立つ。$\alpha\equiv0$、$\beta\equiv1$ の場合として、$F_{[0,1]}:=\{f\in Z:\forall x,\ 0\le f(x)\le1\}$ は $M_1$ 空間である。
(3) $S\subseteq\mathbb R$ を空でない閉集合とし、ある $d>0$ があって、$S$ の異なる連結成分に属する 2 点の距離は常に $d$ 以上であるとする。このとき $\{f\in Z:f(\mathbb P)\subseteq S\}$ は $Z$ の空でない閉集合で、$M_1$ 空間である。
(4) $F\subseteq Z$ を任意の部分集合とする。$K_H(F)\cap\operatorname{int}_Z(F)=\emptyset$ であり、$p\in K_H(F)$ ならば、どの $r\in(0,\infty]$ についても $(S_p)$ は成り立たない。したがって、$F$ が $Z$ の閉集合で $\operatorname{cl}_F(K_H(F))=F$ を満たすならば、$F$ は $Z$ で疎（$\operatorname{int}_Z(F)=\emptyset$）である。
（$K_H(F)\neq\emptyset$ となる $F\subseteq Z$ が存在するかどうかは主張しない。）

## L-0286 [非形式検証済み/未着手] deps=['L-0007', 'L-0188', 'L-0279'] 証明: ledger/proofs/L-0286.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）、$p\\in X$ である。', '(ii) では、$\\mathcal L$ の全ての元 $L$ が $p\\in\\operatorname{cl}L$ を満たす。']
$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）、$p\in X$ とし、$A_H(X)$ は `[L-0188]` の定義による。次の 2 条件は同値である。
(i) $p\in A_H(X)$。すなわち、開集合からなる単一の CP 族 $\mathcal W$ で、全ての $W\in\mathcal W$ が $p\in\operatorname{cl}W$ を満たし、$p$ の任意の開近傍がある $W\in\mathcal W$ を含むものが存在する。
(ii) 開集合の族 $\mathcal L=\bigcup_{n\in\mathbb N}\mathcal L_n$（各 $\mathcal L_n$ は単一の CP 族。空族を許す）で、全ての $L\in\mathcal L$ が $p\in\operatorname{cl}L$ を満たし、$p$ の任意の開近傍がある $L\in\mathcal L$ を含むものが存在する。
（(ii) から条件 $p\in\operatorname{cl}L$ を外してよいとは主張しない。）

## X-0021 行き止まり
空間 $F_S = C_k(\mathbb{P}, S)$（$S = \{0\} \cup \{1/m : m \in \mathbb{N}_{\ge 1}\}$）、可算 clopen 開基を持つ $T_1$ 空間 $M$ に対する $C_k(\mathbb{P}, M)$、または $M_0$ 空間（clopen 集合からなる $\sigma$-閉包保存開基を持つ $T_3$ 空間）の可算積の任意の閉部分空間の中に、$\neg \mathrm{Proj.IsM1}$ を満たす反例（すなわち $M_3 \land \neg M_1$ 空間）が存在する。
反例/理由: 反例は存在しない（これらの空間はいずれも $M_0$ 空間であり、したがって $\mathrm{Proj.IsM1}$ を満たす）。

## X-0094 行き止まり
$X:=C_k(\mathbb P,\mathbb R)$（$\mathbb P=\mathbb N^{\mathbb N}$、コンパクト開位相）は $M_1$ 空間でない（`¬Proj.IsM1(C_k(ℙ,ℝ))`）。したがって $X$ は、$M_3$ であって $M_1$ でない空間の例である。
反例/理由: 主張の否定に証明がある。$X$ は $M_3$ 空間（`[L-0047]`(2)）で、かつ `Proj.IsM1(X)` が成り立つ。証明は候補 L-0269（依存：L-0267、L-0268）にある。関数 $f$ の値に応じて閾値 $\theta_{\kappa_f(s)}$ が変わる開集合 $W_b$（$b$ は非減少列）の族 $\{W_b\}$ が CP であり、縮小 $2^{-n}W_b$ から $\mathbf 0$ の単一 CP 開近傍基が得られる。

## X-0098 行き止まり
`[L-0268]` の CP 族 $\{W_b:b\in\mathbb B\}$ の跡 $\{W_b\cap F:b\in\mathbb B\}$ は、$C_k(\mathbb P,\mathbb R)$ の全ての閉部分空間 $F$ で CP である。
反例/理由: $b_k:=0^k{}^\frown1^\omega$、$\varepsilon_k:=2^{-k-1}$ とし、$h_k$ を、$\bigcup_{i<k}[0^i{}^\frown1]$ 上で $1+\varepsilon_k$、その他で $1-\varepsilon_k$ と定める。$F:=\{\mathbf 1\}\cup\{h_k:k\in\mathbb N\}$（収束列とその極限。コンパクトなので閉）では、$h_k\in W_{b_k}$、$i<k$ なら $h_k\notin W_{b_i}$、$\mathbf 1\notin W_{b_i}$ である。各 $W_{b_i}\cap F$ は $\mathbf 1$ を含まない有限集合だが、$\mathbf 1$ は $\bigcup_i(W_{b_i}\cap F)$ の閉包に属する。

## X-0099 行き止まり
$C_k(\mathbb P,\mathbb R)$ の閉部分空間 $F_{[0,1]}=\{f:\forall x\in\mathbb P,\ 0\le f(x)\le1\}$ は $M_1$ 空間でない（`¬Proj.IsM1`）。
反例/理由: 主張の否定に証明がある。$F_{[0,1]}$ は全ての点 $p$ で条件 $(S_p)$（$r=\infty$、$g=p+(1-\eta)(f-p)\mathbf 1_{\mathbb P\setminus U}$）を満たすので、全ての点が単一 CP 開近傍基を持ち、$M_1$ 空間である。同じ議論で、空でない $\{f:\alpha\le f\le\beta\}$（$\alpha,\beta:\mathbb P\to[-\infty,\infty]$ は任意の関数）は全て $M_1$ である。

## X-0100 行き止まり
$C_k(\mathbb P,\mathbb R)$ の各元 $f$ に、整数値連続関数の空間 $C_k(\mathbb P,\mathbb Z)$ の空でないコンパクト集合 $\Phi(f)$ を対応させる上半連続な写像 $\Phi$（$O$ が開なら $\{f:\Phi(f)\subseteq O\}$ が開）で、全ての $f$、$g\in\Phi(f)$、$x\in\mathbb P$ について $|g(x)-f(x)|\le1$ となるものが存在する。
反例/理由: 存在しない。$\Phi$ があるとすると、互いに入れ子の円筒 $[s_k]$（$a_k:=s_k{}^\frown0^\omega$）と、一様収束する $h^k\to f$、$g^k\in\Phi(h^k)$ を、$i\le k$ で $g^k(a_i)\le0$、$g^k(a_{k+1})\ge1$ となるように作れる。$(g^k)$ の集積点 $g\in\Phi(f)$ は、コンパクト集合 $\{a_k\}\cup\{\lim a_k\}$ 上で無限個の $g^k$ と一致するので、全ての $i$ で $g(a_i)\le0$、かつある $k$ で $g(a_{k+1})\ge1$ となり矛盾する。

