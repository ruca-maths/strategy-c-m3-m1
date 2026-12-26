## L-0005 [非形式検証済み/形式検証済み] deps=[] 証明: ledger/proofs/L-0005.md
仮定: ['$(X, \\tau)$ は $M_3$ 空間である（SPEC.md §2.6 / Proj.IsM3）。', '$Y \\subseteq X$ は部分空間位相 $\\tau_Y = \\{U \\cap Y : U \\in \\tau\\}$ を備える任意の部分集合である。']
任意の位相空間 $(X, \tau)$ が $M_3$ 空間であり、$Y \subseteq X$ が任意の部分集合であるとき、部分空間 $(Y, \tau_Y)$（ここで $\tau_Y := \{U \cap Y : U \in \tau\}$）も $M_3$ 空間である。

## L-0047 [非形式検証済み/未着手] deps=['L-0030', 'L-0039', 'L-0040'] 証明: ledger/proofs/L-0047.md
仮定: ['$\\mathbb{P} = \\mathbb{N}^{\\mathbb{N}}$ は離散空間 $\\mathbb{N}$ の可算直積空間であり、$C_k(\\mathbb{P}, \\mathbb{R})$ はコンパクト開位相 $\\tau_k$ を備える。']
$\mathbb{P} := \mathbb{N}^{\mathbb{N}}$（離散位相を持つ $\mathbb{N} = \{0, 1, 2, \dots\}$ の可算直積位相空間）、$\mathcal{K}(\mathbb{P})$ を $\mathbb{P}$ のコンパクト部分集合全体、$\mathcal{K}^*(\mathbb{P}) := \mathcal{K}(\mathbb{P}) \setminus \{\emptyset\}$、$\mathcal{O}^*(\mathbb{P})$ を $\mathbb{P}$ の非空な開かつ閉（clopen）部分集合全体とする。連続関数全体の集合 $C(\mathbb{P}, \mathbb{R})$ において、各 $f \in C(\mathbb{P}, \mathbb{R})$、$K \in \mathcal{K}(\mathbb{P})$、$\varepsilon > 0$ に対し $B(f; K, \varepsilon) := \{g \in C(\mathbb{P}, \mathbb{R}) : \forall x \in K,\ |g(x) - f(x)| < \varepsilon\}$ とおき、$\{B(f; K, \varepsilon) : K \in \mathcal{K}(\mathbb{P}),\ \varepsilon > 0\}$ を $f$ の基本開近傍系とする位相空間を $C_{\mathcal{K}(\mathbb{P})}(\mathbb{P}, \mathbb{R})$ と書く。また $C_k(\mathbb{P}, \mathbb{R})$ を $C(\mathbb{P}, \mathbb{R})$ にコンパクト開位相 $\tau_k$（準基 $\{W(K, U) : K \in \mathcal{K}(\mathbb{P}),\ U \subseteq \mathbb{R}\text{ 開}\}$、$W(K, U) := \{f \in C(\mathbb{P}, \mathbb{R}) : f(K) \subseteq U\}$）を入れた空間とし、$\mathbf{0} \in C(\mathbb{P}, \mathbb{R})$ を恒等的に $0$ をとる定数関数とする。また位相空間が非 $\sigma$-離散であるとは、可算個の離散部分空間の和として表せないことをいう。各 $K \in \mathcal{K}^*(\mathbb{P})$ に対し累積最大値列 $\tilde{b}_K(i) := \max_{0 \le j \le i} \max_{x \in K} x(j)$ により $\varphi(K) := \{y \in \mathbb{P} : \forall i \in \mathbb{N},\ y(i) \le \tilde{b}_K(i)\}$ とおくと、次が成り立つ：(1) $\varphi : \mathcal{K}^*(\mathbb{P}) \to \mathcal{K}^*(\mathbb{P})$ は well-defined（$K \subseteq \varphi(K) \in \mathcal{K}^*(\mathbb{P})$）であり、さらに有限木 $T_V$ から構成される非空有限集合値写像 $\Phi : \mathcal{O}^*(\mathbb{P}) \to \mathcal{K}^*(\mathbb{P})$ であって、すべての $V \in \mathcal{O}^*(\mathbb{P})$ で $\Phi(V) \subseteq V$ かつすべての $K \in \mathcal{K}^*(\mathbb{P})$ で $V \cap K \neq \emptyset \implies \varphi(K) \cap \Phi(V) \neq \emptyset$ を満たすものが存在する；(2) したがって $C_k(\mathbb{P}, \mathbb{R})$ は $C_{\mathcal{K}(\mathbb{P})}(\mathbb{P}, \mathbb{R})$ と位相が一致し、非可算・非 $\sigma$-離散・$\mathbf{0}$ において非第一可算な $T_3$ 空間であり、かつ $M_3$ 空間（`Proj.IsM3`）である。

## L-0267 [非形式検証済み/未着手] deps=[] 証明: ledger/proofs/L-0267.md
仮定: ['$A\\subseteq\\mathbb N^{<\\mathbb N}$ は条件 (∗) を満たす。', '$b$ は非減少列に限る（この制限は外せない。`[X-0096]` を参照）。']
$\mathbb N=\{0,1,2,\dots\}$、$\mathbb N^{<\mathbb N}$ を $\mathbb N$ の有限列全体（空列を含む）とする。有限列 $s$ の長さを $|s|$、$x\in\mathbb N^{\mathbb N}$ の長さ $n$ の始切片を $x|_n$ と書き、$s\subseteq t$ は「$s$ は $t$ の始切片である」（等号を含む）を意味する。$\mathbb B:=\{b\in\mathbb N^{\mathbb N}:\forall i,\ b(i)\le b(i+1)\}$（非減少列）とし、$b\in\mathbb B$ に対し $T_b:=\{s\in\mathbb N^{<\mathbb N}:\forall i<|s|,\ s(i)\le b(i)\}$ とおく。$A\subseteq\mathbb N^{<\mathbb N}$ が次の条件 (∗) を満たすとする。
(∗) 任意の $x\in\mathbb N^{\mathbb N}$ に対し、すべての $n\in\mathbb N$ で $\{s\in A:x|_n\subseteq s\}$ が無限集合ならば、ある $n\in\mathbb N$ で $x|_n\in A$。
このとき、有限集合 $F\subseteq A$ が存在して、すべての $b\in\mathbb B$ について $T_b\cap A\neq\emptyset\Rightarrow T_b\cap F\neq\emptyset$ が成り立つ。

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

## L-0311 [非形式検証済み/未着手] deps=['L-0039', 'L-0062', 'L-0151', 'L-0308', 'L-0309', 'L-0310'] 証明: ledger/proofs/L-0311.md
仮定: ['M は可分距離化可能']
$\mathbb P=\mathbb N^{\mathbb N}$ とする。任意の可分距離化可能空間 $M$（$M=\emptyset$ を許す。完備性は不要）について、コンパクト開位相の $C_k(\mathbb P,M)$ は $M_3$ 空間かつ $M_1$ 空間（`Proj.IsM1`）であり、その全ての点は単一の閉包保存開近傍基を持つ。

## X-0098 行き止まり
`[L-0268]` の CP 族 $\{W_b:b\in\mathbb B\}$ の跡 $\{W_b\cap F:b\in\mathbb B\}$ は、$C_k(\mathbb P,\mathbb R)$ の全ての閉部分空間 $F$ で CP である。
反例/理由: $b_k:=0^k{}^\frown1^\omega$、$\varepsilon_k:=2^{-k-1}$ とし、$h_k$ を、$\bigcup_{i<k}[0^i{}^\frown1]$ 上で $1+\varepsilon_k$、その他で $1-\varepsilon_k$ と定める。$F:=\{\mathbf 1\}\cup\{h_k:k\in\mathbb N\}$（収束列とその極限。コンパクトなので閉）では、$h_k\in W_{b_k}$、$i<k$ なら $h_k\notin W_{b_i}$、$\mathbf 1\notin W_{b_i}$ である。各 $W_{b_i}\cap F$ は $\mathbf 1$ を含まない有限集合だが、$\mathbf 1$ は $\bigcup_i(W_{b_i}\cap F)$ の閉包に属する。

## X-0103 行き止まり
可分完備距離化可能な空間 $M$ で、$C_k(\mathbb P,M)$（$\mathbb P=\mathbb N^{\mathbb N}$）が $M_3$ だが $M_1$ でないものが存在する。
反例/理由: 存在しない（否定の証明）。任意の可分距離化可能な M で C_k(P,M) は M_3 かつ M_1 である（候補 L-0311。依存：L-0308〜05、L-0151、L-0267）。値域を取り替える方向では反例は作れない。閉部分空間、x ごとに値域が変わる型、定義域を P 以外にした型は扱っていない。

