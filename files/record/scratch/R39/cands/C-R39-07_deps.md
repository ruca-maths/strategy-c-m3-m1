# C-R39-07 の依存主張文（検証用）

## L-0004 (非形式検証済み)
位相空間 $(X, \tau)$ と任意の部分集合 $Y \subseteq X$（部分空間位相 $\tau_Y := \{U \cap Y : U \in \tau\}$ を備える）について、$(X, \tau)$ における閉包を $\overline{\cdot}^X$、$(Y, \tau_Y)$ における閉包を $\overline{\cdot}^Y$ と表すとき、次が成り立つ：(1) 任意の部分集合 $A \subseteq Y$ に対し、$\overline{A}^Y = \overline{A}^X \cap Y$；(2) 任意の部分集合 $W \subseteq Y$ に対し $\widetilde{W} := X \setminus \overline{Y \setminus W}^X$ とおくと、(a) $\widetilde{W} \in \tau$、(b) $W_1 \subseteq W_2 \subseteq Y \implies \widetilde{W_1} \subseteq \widetilde{W_2}$、(c) $W \in \tau_Y \implies \widetilde{W} \cap Y = W$。

## L-0332 (非形式検証済み)
位相空間 $Z$ の可算ネットワークとは、$Z$ の部分集合の高々可算な族 $\mathcal M$ で、任意の開集合 $O\subseteq Z$ と $p\in O$ に対し $p\in M\subseteq O$ となる $M\in\mathcal M$ があるものをいう（元が閉であることは求めない）。空間が可分とは、高々可算な稠密部分集合を持つことをいう。$(Y,\tau)$ を可分な $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$Y=\emptyset$ を許す）とする。このとき次が成り立つ。
(a) $Y$ の任意の開被覆は高々可算な部分被覆を持つ。
(b) $Y$ は閉集合だけからなる可算ネットワークを持つ。
(c) $Y$ の任意の部分空間 $A$ は可算ネットワークを持ち、可分である。
また、次は $M_3$ 性を仮定せずに成り立つ。
(d) 可算ネットワークを持つ任意の位相空間 $Z$ について、$Z$ の任意の部分空間は可算ネットワークを持ち、可分である。

## L-0442 (非形式検証済み)
位相空間は `Type 0` とする。可算ネットワークとは、部分集合の高々可算な族 $\mathcal M$ で、任意の開集合 $O$ と $p\in O$ に対し $p\in M\subseteq O$ となる $M\in\mathcal M$ があるもの。可算 k-ネットワークとは、部分集合の高々可算な族 $\mathcal N$ で、任意のコンパクト $K$ と開集合 $O\supseteq K$ に対し、有限個の元の和 $H$ で $K\subseteq H\subseteq O$ となるものがあるもの。
(1) $X$ を可算ネットワークを持つ $M_3$ 空間とする。高々可算な $D\subseteq X$ があって次が成り立つ。$X\times(\mathbb N\cup\{\infty\})$ を台とし、$X\times\mathbb N$ の点を孤立点、$(x,\infty)$ の基本近傍を $W(U,m)=U\times(\{\infty\}\cup\{k:k\ge m\})$（$x\in U$ 開、$m\in\mathbb N$）とする空間（[L-0108] の構成）の部分空間 $Y:=X\times\{\infty\}\cup D\times\mathbb N$ は、可算ネットワークを持つ $M_1$ 空間で、$X\times\{\infty\}$ は $Y$ の閉部分空間で $X$ と同相、$D\times\mathbb N$ の各点は $Y$ の孤立点である。$X$ が可算 k-ネットワークを持てば $Y$ も持つ。
(2) 次の 2 命題は同値である。(T) 可算 k-ネットワークを持つ全ての $M_3$ 空間は $M_1$ である。(T') 可算 k-ネットワークを持つ $M_1$ 空間の閉部分空間は全て $M_1$ である。
(3) 次の 3 命題は互いに同値である。(N) 可算ネットワークを持つ全ての $M_3$ 空間は $M_1$ である。(N') 可算ネットワークを持つ $M_1$ 空間の閉部分空間は全て $M_1$ である。(S) 全ての可分な $M_3$ 空間は $M_1$ である。
(4) (T') と (N') は、閉部分空間を「補集合が高々可算個の孤立点であるもの」に限った命題に置き換えても、それぞれ (T)、(N) と同値である。
（(T)、(N)、(S) の真偽は主張しない。）

## L-0448 (非形式検証済み)
位相空間は `Type 0` のものとする（空空間を許す）。空間が可分とは高々可算な稠密部分集合を持つことをいう。$2^\omega := \{0, 1\}^{\mathbb{N}}$（離散 $\{0, 1\}$ の可算直積位相）、$\mathfrak{S}_{2^\omega}$ を $2^\omega$ への連続単射を持つ可分 $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、空空間を許す）全体とし、$\Pi(\cdot)$・$\sigma$-CP $\pi$-基は `[L-0314]` の定義による。このとき次の 6 命題は互いに同値である（真偽は主張しない）：
- (M1) 空でない全ての可算ネットワークを持つ $M_3$ 空間 $X$ で $\Pi(X) \neq \emptyset$。
- (M2) 空でない全ての可分 $M_3$ 空間 $X$ で $\Pi(X) \neq \emptyset$。
- (M3) 全ての可分な $M_3$ 空間 $X$ は $\sigma$-CP $\pi$-基を持つ。
- (M4) 全ての可分な $M_3$ 空間 $X$ で $\Pi(X) = X$。
- (M5) 空でない全ての $F \in \mathfrak{S}_{2^\omega}$ で $\Pi(F) \neq \emptyset$。
- (M6) 全ての可分 $M_3$ 空間 $X$ と、$X$ の閉集合からなる単一 CP 族 $\mathcal{Q}$ に対し、開集合からなる $\sigma$-CP 族 $\mathcal{L} = \bigcup_{n \in \mathbb{N}} \mathcal{L}_n$ が存在して、$\operatorname{int}_X Q \neq \emptyset$ を満たす全ての $Q \in \mathcal{Q}$ に対し $\emptyset \neq L \subseteq \operatorname{int}_X Q$ となる $L \in \mathcal{L}$ が存在する。
