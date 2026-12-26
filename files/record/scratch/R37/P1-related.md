## L-0326 [非形式検証済み/未着手] deps=['L-0062', 'L-0151', 'L-0323', 'L-0324', 'L-0325'] 証明: ledger/proofs/L-0326.md
仮定: ['$X$ は可分完備距離化可能', '$E$ はノルム空間（(2) では可分）', '$F\\subseteq C_k(X,E)$ は (Γ) を満たす']
$X$ を可分完備距離化可能な空間、$E$ をノルム空間、$F\subseteq C(X,E)$ を次の条件 (Γ) を満たす部分集合とし、コンパクト開位相の部分空間位相を入れる。(Γ): 全ての $p,f\in F$ と全ての連続な $t:X\to[0,1]$ に対し $(1-t)p+tf\in F$。このとき次が成り立つ。(1) 全ての $p\in F$ は $F$ で単一 CP 開近傍基（開集合の閉包保存族で、全ての元が $p$ を含み、$p$ の任意の開近傍がある元を含むもの）を持つ。(2) さらに $E$ が可分ならば、$F$ は $M_3$ 空間（`Proj.IsM3`）かつ $M_1$ 空間（`Proj.IsM1`）である。(3) とくに、任意の可分完備距離化可能な $X$ に対し $C_k(X,\mathbb R)$ は $M_3$ かつ $M_1$ である。例として、可算無限本の線分を持つ距離ハリネズミ $J=\{o\}\cup(\mathbb N\times(0,1])$（$d(o,(i,s))=s$、$d((i,s),(i,t))=|s-t|$、$i\ne j$ なら $d((i,s),(j,t))=s+t$）に対し $C_k(J,\mathbb R)$ は $M_1$ である。また、任意の凸集合の族 $M_x\subseteq E$（$x\in X$。$x$ への依存に条件はない）に対し $F=\{f\in C(X,E):\forall x,\ f(x)\in M_x\}$ は (Γ) を満たす。

## L-0328 [非形式検証済み/未着手] deps=['L-0005', 'L-0039', 'L-0151', 'L-0308', 'L-0327'] 証明: ledger/proofs/L-0328.md
仮定: ['M は可分距離化可能空間', 'F は C_k(P,M) の部分集合で、clopen 集合上の貼り合わせ (P) で閉じている']
$\mathbb P=\mathbb N^{\mathbb N}$ とし、$M$ を可分距離化可能空間（$M=\emptyset$ を許す）、$F\subseteq C_k(\mathbb P,M)$（コンパクト開位相、部分空間位相を入れる）を次の性質 (P) を持つ任意の部分集合（閉でなくてよい、空でもよい）とする。(P)：全ての $f,g\in F$ と clopen 集合 $U\subseteq\mathbb P$ に対し、$U$ 上 $g$、$\mathbb P\setminus U$ 上 $f$ である写像は $F$ に属する。このとき $F$ は $M_3$ 空間かつ $M_1$ 空間（`Proj.IsM3` かつ `Proj.IsM1`）である。とくに、任意の部分集合の族 $S_x\subseteq M$（$x\in\mathbb P$。閉性も $x$ についての正則性も仮定しない）に対し、$\{f\in C_k(\mathbb P,M):\forall x,\ f(x)\in S_x\}$ は $M_1$ 空間である。

## L-0342 [非形式検証済み/未着手] deps=['L-0005', 'L-0039', 'L-0047', 'L-0151', 'L-0340', 'L-0341'] 証明: ledger/proofs/L-0342.md
仮定: ['$K\\subseteq\\mathbb P$ は空でないコンパクト集合', '$h:\\mathbb P\\to K$ は連続で $h|_K=\\mathrm{id}_K$']
$\mathbb P=\mathbb N^{\mathbb N}$、$Z:=C_k(\mathbb P,\mathbb R)$（コンパクト開位相）とする。$K\subseteq\mathbb P$ を空でない任意のコンパクト集合、$h:\mathbb P\to K$ を任意の連続レトラクション（$h|_K=\mathrm{id}_K$）とし、$F_h:=\{f\in Z:\forall x\in\mathbb P,\ |f(x)|\ge|f(h(x))|\}$（部分空間位相）とおく。このとき次が成り立つ。
(1) 全ての $p\in F_h$ は、$M=\mathbb R$、$F=F_h$、$n_0=0$ として [L-0340] の条件 $(R^G_p)$ を満たす。
(2) $F_h$ は $Z$ の閉部分空間で、その全ての点が $F_h$ で単一の閉包保存（CP）開近傍基を持ち、$F_h$ は $M_1$ 空間（`Proj.IsM1`）である。
とくに $K=2^{\mathbb N}$、$h(x)(i)=\min(x(i),1)$ のときも成り立つ。

## L-0348 [非形式検証済み/未着手] deps=['L-0005', 'L-0039', 'L-0047', 'L-0151', 'L-0340', 'L-0346', 'L-0347'] 証明: ledger/proofs/L-0348.md
仮定: ['$K\\subseteq\\mathbb P$ は空でない閉集合', '$h:\\mathbb P\\to K$ は連続で $h|_K=\\mathrm{id}_K$', '(H)：どの円筒 $[s]$ の像 $h([s])$ も $\\mathbb P$ のコンパクト集合に含まれない']
**記号。** $\mathbb N=\{0,1,2,\dots\}$、$\mathbb P=\mathbb N^{\mathbb N}$、$Z=C_k(\mathbb P,\mathbb R)$（コンパクト開位相）。有限列 $s$ に対し $[s]$ は $s$ を始切片に持つ $x\in\mathbb P$ の全体とする。$K\subseteq\mathbb P$ を空でない閉集合、$h:\mathbb P\to K$ を連続レトラクション（$h|_K=\mathrm{id}_K$）とし、$F_h:=\{f\in Z:\forall x\in\mathbb P,\ |f(x)|\ge|f(h(x))|\}$（部分空間位相）とおく。次の (H) を仮定する。
(H) 全ての $s\in\mathbb N^{<\mathbb N}$ について、$h([s])$ は $\mathbb P$ のどのコンパクト集合にも含まれない。
**主張。**
(1) 全ての $p\in F_h$ は、$M=\mathbb R$、$F=F_h$、$n_0=0$、全ての $n$ で $G_n=G'_n=Z$ として、[L-0340] の条件 $(R^G_p)$ を満たす。
(2) $F_h$ は $Z$ の閉部分空間で、$M_3$ 空間であり、その全ての点が $F_h$ で単一の閉包保存（CP）開近傍基（開集合の CP 族で、全ての元がその点を含み、その点の任意の開近傍がある元を含むもの）を持ち、$F_h$ は $M_1$ 空間（`Proj.IsM1`）である。
(3) とくに、$i$ が偶数なら $h(x)(i)=x(i)$、$i$ が奇数なら $h(x)(i)=0$ と定めた $h$（$K=\{x\in\mathbb P:\text{全ての奇数 }i\text{ で }x(i)=0\}$）は上の仮定を全て満たし、その $F_h$ は $M_1$ 空間である。
（(H) が成り立てば $K$ はコンパクトでない。(H) が一部の円筒でだけ破れるレトラクションについては何も主張しない。）

## L-0332 [非形式検証済み/未着手] deps=['L-0025', 'L-0035'] 証明: ledger/proofs/L-0332.md
仮定: ['(a)(b)(c) では $(Y,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$Y=\\emptyset$ を許す）で、高々可算な稠密部分集合を持つ。', '(d) では $Z$ は可算ネットワークを持つ任意の位相空間である（分離公理は仮定しない）。']
位相空間 $Z$ の可算ネットワークとは、$Z$ の部分集合の高々可算な族 $\mathcal M$ で、任意の開集合 $O\subseteq Z$ と $p\in O$ に対し $p\in M\subseteq O$ となる $M\in\mathcal M$ があるものをいう（元が閉であることは求めない）。空間が可分とは、高々可算な稠密部分集合を持つことをいう。$(Y,\tau)$ を可分な $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$Y=\emptyset$ を許す）とする。このとき次が成り立つ。
(a) $Y$ の任意の開被覆は高々可算な部分被覆を持つ。
(b) $Y$ は閉集合だけからなる可算ネットワークを持つ。
(c) $Y$ の任意の部分空間 $A$ は可算ネットワークを持ち、可分である。
また、次は $M_3$ 性を仮定せずに成り立つ。
(d) 可算ネットワークを持つ任意の位相空間 $Z$ について、$Z$ の任意の部分空間は可算ネットワークを持ち、可分である。

## L-0333 [非形式検証済み/未着手] deps=['L-0005', 'L-0188', 'L-0281', 'L-0285', 'L-0332'] 証明: ledger/proofs/L-0333.md
仮定: ['(1) では $X$ は $M_3$ 空間（$X=\\emptyset$ を許す）で、空でない全ての閉部分空間 $C$ が $A_H(C)\\neq\\emptyset$ を満たす。', '(2) は仮定のない同値である（位相空間は `Type 0` に固定する）。']
位相空間は `Type 0` のものとする。空間 $Z$ に対し、$A_H(Z)$、$K_H(Z)=Z\setminus A_H(Z)$ は [L-0188] の定義による。空間が可分とは高々可算な稠密部分集合を持つこと、可算ネットワークを持つとは、部分集合の高々可算な族 $\mathcal M$ で、任意の開集合 $O$ と $p\in O$ に対し $p\in M\subseteq O$ となる $M\in\mathcal M$ があるものを持つことをいう。
(1) $X$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）とする。$X$ の空でない全ての閉部分空間 $C$ で $A_H(C)\neq\emptyset$ ならば、$X$ は $M_1$ 空間（`Proj.IsM1`）である。
(2) 次の 3 命題は互いに同値である。(T) 空でない全ての可分な $M_3$ 空間 $Y$ で $A_H(Y)\neq\emptyset$。(S) 全ての可分な $M_3$ 空間は $M_1$ 空間である。(N) 可算ネットワークを持つ全ての $M_3$ 空間は $M_1$ 空間である。
（(T)、(S)、(N) の真偽は主張しない。）

## L-0432 [非形式検証済み/未着手] deps=['L-0005', 'L-0184', 'L-0188', 'L-0254', 'L-0281', 'L-0290', 'L-0317', 'L-0370', 'L-0397'] 証明: ledger/proofs/L-0432.md
仮定: ['$X$ は `Type 0` の $M_3$ 空間', '$X$ は WAP（主張の文の定義）']
位相空間は `Type 0` のものとする。位相空間 $X$ が **WAP** であるとは、$X$ の閉でない任意の部分集合 $A$ に対し、点 $p\in\operatorname{cl}A\setminus A$ と部分集合 $F\subseteq A$ で $\operatorname{cl}F=F\cup\{p\}$ となるものがあることをいう。性質 (P) は [L-0370] の定義（全ての開集合 $O$ と全ての $p\in\operatorname{cl}O\setminus O$ に対し、閉集合からなる閉包保存族 $\mathcal B$ で、$p$ の任意の開近傍 $U$ に $p\in B\subseteq U$ となる $B\in\mathcal B$ があり、全ての $B\in\mathcal B$ が $B=\operatorname{cl}(B\cap O)$ を満たすものが存在する）とする。このとき、WAP である全ての $M_3$ 空間 $X$（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）は、性質 (P) を持ち、かつ $M_1$ 空間（`Proj.IsM1`）である。

## L-0433 [非形式検証済み/未着手] deps=['L-0002', 'L-0005', 'L-0157'] 証明: ledger/proofs/L-0433.md
仮定: ['$X$ は `Type 0` の $M_3$ 空間', '$X$ は逐次、Fréchet–Urysohn、k-空間のどれか']
位相空間は `Type 0` のものとする。$X$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）とし、次の 3 条件のどれか 1 つを満たすとする。(a) $X$ は逐次空間（列閉な部分集合は全て閉）。(b) $X$ は Fréchet–Urysohn 空間（$x\in\operatorname{cl}B$ ならば $B$ の点列で $x$ に収束するものがある）。(c) $X$ は k-空間、すなわち部分集合 $A\subseteq X$ は、全てのコンパクト部分集合 $C\subseteq X$ で $A\cap C$ が $C$ で閉ならば、$X$ で閉である。このとき $X$ は逐次空間であり、かつ WAP である。ここで WAP とは、閉でない任意の $A\subseteq X$ に対し、点 $p\in\operatorname{cl}A\setminus A$ と $F\subseteq A$ で $\operatorname{cl}F=F\cup\{p\}$ となるものがあることをいう。

## L-0439 [非形式検証済み/未着手] deps=['L-0435', 'L-0438'] 証明: ledger/proofs/L-0439.md
仮定: ['X は Type 0 の M_3 空間', 'F_k (k ∈ ℕ) は X の閉集合で X = ⋃ F_k', '各部分空間 F_k は M_1 空間']
位相空間は `Type 0` のものとする。$X$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）とし、$(F_k)_{k\in\mathbb N}$ を $X$ の閉集合の列（$F_k=\emptyset$ を許す。局所有限性などの条件はない）で、$X=\bigcup_{k\in\mathbb N}F_k$ かつ各部分空間 $F_k$ が $M_1$ 空間（`SPEC.md` §2.4 / `Proj.IsM1`：$T_1$ かつ正則で、$\sigma$-閉包保存開基を持つ空間）であるものとする。このとき $X$ は $M_1$ 空間である。

## X-0098 行き止まり
`[L-0268]` の CP 族 $\{W_b:b\in\mathbb B\}$ の跡 $\{W_b\cap F:b\in\mathbb B\}$ は、$C_k(\mathbb P,\mathbb R)$ の全ての閉部分空間 $F$ で CP である。
反例/理由: $b_k:=0^k{}^\frown1^\omega$、$\varepsilon_k:=2^{-k-1}$ とし、$h_k$ を、$\bigcup_{i<k}[0^i{}^\frown1]$ 上で $1+\varepsilon_k$、その他で $1-\varepsilon_k$ と定める。$F:=\{\mathbf 1\}\cup\{h_k:k\in\mathbb N\}$（収束列とその極限。コンパクトなので閉）では、$h_k\in W_{b_k}$、$i<k$ なら $h_k\notin W_{b_i}$、$\mathbf 1\notin W_{b_i}$ である。各 $W_{b_i}\cap F$ は $\mathbf 1$ を含まない有限集合だが、$\mathbf 1$ は $\bigcup_i(W_{b_i}\cap F)$ の閉包に属する。

## X-0112 行き止まり
$Y$ を $M_3$ 空間、$D\subseteq Y$ を可算な稠密集合、$p\in D$ とし、$D$ の開集合の族 $\mathcal U$ が、全ての $U\in\mathcal U$ で $p\in\operatorname{cl}_YU$、$p$ の任意の開近傍がある $U\in\mathcal U$ を含む、$\mathcal U$ は $D$ で CP（閉包保存）、の 3 条件を満たすとする。このとき、各 $U$ に $W_U\cap D=U$ となる $Y$ の開集合 $W_U$ をうまく選べば、$\{W_U:U\in\mathcal U\}$ は $Y$ で CP になる。
反例/理由: $Y=\mathbb R$（通常の位相）、$D=\mathbb Q$、$p=0$。$n\ge1$ に対し $b_n:=\sqrt2/n$、$\alpha:=2\sqrt2$、$a_n:=\alpha+\sqrt2/n$ とし、$U_n:=(-b_n,b_n)\cap\mathbb Q$、$V_n:=((-b_1,b_1)\cup(a_{n+1},a_n))\cap\mathbb Q$、$\mathcal U:=\{U_n\}\cup\{V_n\}$ とする。どの延長 $W_{V_n}$ でも $\alpha\in\operatorname{cl}\bigcup_nW_{V_n}\setminus\bigcup_n\operatorname{cl}W_{V_n}$ となる。
（範囲の限定：否定されるのは、与えられた族をそのまま延長する手順だけである。この例は可算族なので、族を [L-0286] の方法で切り取れば $0\in A_H(\mathbb R)$ の証人になる。$\mathbb R$ は $M_1$ で、「空でない可分な $M_3$ 空間は $A_H\neq\emptyset$」の反例ではない。延長できるための必要十分条件は候補 L-0335 の (d) である。）

