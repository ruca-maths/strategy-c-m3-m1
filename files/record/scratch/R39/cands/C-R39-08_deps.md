# C-R39-08 の依存主張文（検証用）

## L-0004 (非形式検証済み)
位相空間 $(X, \tau)$ と任意の部分集合 $Y \subseteq X$（部分空間位相 $\tau_Y := \{U \cap Y : U \in \tau\}$ を備える）について、$(X, \tau)$ における閉包を $\overline{\cdot}^X$、$(Y, \tau_Y)$ における閉包を $\overline{\cdot}^Y$ と表すとき、次が成り立つ：(1) 任意の部分集合 $A \subseteq Y$ に対し、$\overline{A}^Y = \overline{A}^X \cap Y$；(2) 任意の部分集合 $W \subseteq Y$ に対し $\widetilde{W} := X \setminus \overline{Y \setminus W}^X$ とおくと、(a) $\widetilde{W} \in \tau$、(b) $W_1 \subseteq W_2 \subseteq Y \implies \widetilde{W_1} \subseteq \widetilde{W_2}$、(c) $W \in \tau_Y \implies \widetilde{W} \cap Y = W$。

## L-0005 (非形式検証済み)
任意の位相空間 $(X, \tau)$ が $M_3$ 空間であり、$Y \subseteq X$ が任意の部分集合であるとき、部分空間 $(Y, \tau_Y)$（ここで $\tau_Y := \{U \cap Y : U \in \tau\}$）も $M_3$ 空間である。

## L-0006 (非形式検証済み)
任意の位相空間 $(X, \tau)$ が $M_1$ 空間（すなわち $T_3$ 空間（$T_1$ かつ正則）であり、かつ $\sigma$-閉包保存な開基 $\mathcal{B}$ を持つ空間）であるならば、$(X, \tau)$ は $M_3$ 空間である。

## L-0168 (非形式検証済み)
Z は M₁、F は閉部分空間、𝓑=⋃𝓑ₙ は各層 CP の開基。K_B=F∩cl_Z B、V_B=int_F K_B、R_B=cl_F V_B、Jₙ(p)={B∈𝓑ₙ:p∈K_B∖R_B}、Eₙ={p∈F:p∈cl_F ⋃_{B∈Jₙ(p)}V_B}、E=cl_F ⋃Eₙ とする。V は F の開基で各層が CP である必要十分条件は対応する Eₙ が空であること。K_B∖R_B⊆cl_Z(B∖F)。Eₙ の点の各近傍は Jₙ(p) 由来の無限個の異なる V_B に当たる。K_B が E と交わらない項だけでも F 内で層ごとに CP かつ F∖E の全点の基を与える。F が非 M₁ なら E は非空で、可算なら F 内の σ-CP 開近傍基を欠く点を含み、E の任意の σ-局所有限閉ネットワークには F 内の σ-CP 開外開基も可算閉近傍基もない非空元がある。

## L-0312 (非形式検証済み)
$F,Y$ を位相空間（分離公理は仮定しない）、$\pi:F\to Y$ を連続な閉全射で既約（$F$ の真閉部分集合 $E$ は $\pi(E)\neq Y$）なものとし、開集合 $B\subseteq F$ に対して $\pi^\#(B):=Y\setminus\pi(F\setminus B)$ とおく。CP とは、任意の部分族の和の閉包が各元の閉包の和に等しいことをいう。$\sigma$-CP $\pi$-基とは、開集合の族 $\bigcup_{n\in\mathbb N}\mathcal B_n$（各 $\mathcal B_n$ は CP）で、全ての空でない開集合が空でない元を含むものをいう。空間 $Z$ に対し、$\Pi(Z)$ を次を満たす点 $p$ の全体とする：開集合の族 $\bigcup_n\mathcal Q_n$（各 $\mathcal Q_n$ は $Z$ で CP）があり、$p$ の全ての開近傍 $U$ が空でない $Q\in\bigcup_n\mathcal Q_n$ を含む（$p\in\operatorname{cl}Q$ は求めない）。$A_H(Z)$ は [L-0188] の定義（開集合の CP 族 $\mathcal W$ で、全ての $W\in\mathcal W$ が $a\in\operatorname{cl}W$ を満たし、$a$ の任意の開近傍がある元を含むものがある点 $a$ の全体）とする。このとき次が成り立つ。
(0) $\pi^\#(B)$ は開、$\pi^\#(B)\subseteq\pi(B)$、$B\neq\emptyset$ ならば $\pi^\#(B)\neq\emptyset$、$\operatorname{cl}\pi^\#(B)=\pi(\operatorname{cl}B)$。
(1) 開集合の族 $\mathcal B$ が $F$ で CP ならば、$\{\pi^\#(B):B\in\mathcal B\}$ は $Y$ で CP である。
(2) $F$ が $\sigma$-CP $\pi$-基を持てば $Y$ も持つ。
(3) $\pi(\Pi(F))\subseteq\Pi(Y)$ かつ $\pi(A_H(F))\subseteq A_H(Y)$。

## L-0314 (非形式検証済み)
$X$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）とする。CP とは、任意の部分族の和の閉包が各元の閉包の和に等しいことをいう。$\sigma$-CP $\pi$-基とは、開集合の族 $\bigcup_{n\in\mathbb N}\mathcal B_n$（各 $\mathcal B_n$ は CP）で、全ての空でない開集合が空でない元を含むものをいう。$\Pi(X)$ を次を満たす点 $p$ の全体とする：開集合の族 $\bigcup_n\mathcal Q_n$（各 $\mathcal Q_n$ は CP）があり、$p$ の全ての開近傍が空でない元を含む。$A_H(X)$ は [L-0188] の定義とする。このとき次が成り立つ。
(1) $\Pi(X)$ は閉集合である。
(2) $\operatorname{cl}A_H(X)\subseteq\Pi(X)$。
(3) 次の 3 条件は同値である：$X$ が $\sigma$-CP $\pi$-基を持つ；$\Pi(X)=X$；$\Pi(X)$ が $X$ で稠密。
とくに $A_H(X)$ が稠密ならば $X$ は $\sigma$-CP $\pi$-基を持つ。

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

## L-0449 (非形式検証済み)
位相空間は `Type 0` のものとする。$\Pi(\cdot)$ は `[L-0314]`（一般位相空間では `[L-0312]`）の定義による。$2^\omega := \{0, 1\}^{\mathbb{N}}$（離散 $\{0, 1\}$ の可算直積位相）とする。
- (a) $(X, \tau)$ を任意の位相空間（分離公理不要、$X = \emptyset$ を許す）、$\mathcal{T} \subseteq \tau$ を高々可算な開集合族とする。$G(\mathcal{T}) := \{p \in X : \forall O \in \tau,\ (p \in O \implies \exists T \in \mathcal{T},\ \emptyset \neq T \subseteq O)\}$ とおくと $G(\mathcal{T}) \subseteq \Pi(X)$。また $\Pi(X) = \emptyset$ ならば、任意の $p \in X$ に対しある $V_p \in \tau$（$p \in V_p$）が存在して、$\mathcal{T}$ の空でないどの元も $V_p$ に含まれない。
- (b) $(X, \tau)$ を空でない可算ネットワークを持つ $M_3$ 空間で $\Pi(X) = \emptyset$ を満たすものとし、$\mathcal{M}$ を $X$ の任意の可算閉ネットワーク（全ての元が閉集合である高々可算なネットワーク）とする。このとき空でない開集合 $V \subseteq X$ が存在して、$\mathcal{M}_V := \{M \in \mathcal{M} : M \subseteq V\}$ は部分空間 $V$ の可算閉ネットワークであり、かつ全ての $M \in \mathcal{M}_V$ は $X$ および $V$ において疎閉集合（閉集合かつ内部が空）である。
- (c) $(F, \tau_F)$ を空でない任意の位相空間で $\Pi(F) = \emptyset$ を満たし、連続写像 $\iota : F \to 2^\omega$ を持つものとし、$\tau_0 := \{\iota^{-1}(W) : W \subseteq 2^\omega \text{ 開}\} \subseteq \tau_F$ を $\iota$ により誘導される位相とする。このとき、(i) 任意の空でない $U \in \tau_F$ と任意の $p \in U$ に対し、$p \in W_p \subseteq U$ を満たす $W_p \in \tau_F$ が存在して、全ての $W \in \tau_F$（$W \subseteq W_p$）は $(U, \tau_0|_U)$ において内部が空（同値に $U \setminus W$ は $(U, \tau_0|_U)$ で稠密）である。(ii) 恒等写像 $\mathrm{id} : (F, \tau_0) \to (F, \tau_F)$ は至る所不連続である。

## L-0450 (非形式検証済み)
$(X, \tau)$ を可算ネットワーク $\mathcal{M}$ を持つ `Type 0` の位相空間（分離公理不要、$X = \emptyset$ を許す）、$\mathcal{Q}$ を $X$ の閉集合からなる単一 CP 族（$\mathcal{Q} = \emptyset$ を許す）とする。各 $x \in X$ に対し $\mathcal{Q}(x) := \{Q \in \mathcal{Q} : x \in Q\}$、$V_{\mathcal{Q}}(x) := X \setminus \bigcup \{Q \in \mathcal{Q} : x \notin Q\}$ とおき、同値関係 $x \sim_{\mathcal{Q}} y \iff \mathcal{Q}(x) = \mathcal{Q}(y)$ の同値類（原子）全体を $P := X / {\sim_{\mathcal{Q}}}$ とする。各原子 $E \in P$ に対し $\mathcal{Q}_E := \mathcal{Q}(x)$（$x \in E$ に依らない）および $H_E := \bigcap \mathcal{Q}_E$（$\mathcal{Q}_E = \emptyset$ のときは $H_E := X$）とおく。このとき：
1. 各 $x \in X$ で $V_{\mathcal{Q}}(x)$ は $x$ を含む開集合であり、全ての $y \in X$ で $y \in V_{\mathcal{Q}}(x) \iff \mathcal{Q}(y) \subseteq \mathcal{Q}(x)$。
2. $P$ は高々可算集合である。
3. 各 $E \in P$ で $H_E$ は $X$ の閉集合、$E = H_E \cap V_{\mathcal{Q}}(x)$（$x \in E$）は局所閉集合（閉集合と開集合の共通部分）である。また各 $Q \in \mathcal{Q}$ に対し $Q = \bigcup \{E \in P : E \subseteq Q\} = \bigcup \{H_E : E \in P,\ E \subseteq Q\}$。
4. さらに $(X, \tau)$ が $M_3$ 空間で $\mathcal{Q} = \bigcup_{n \in \mathbb{N}} \mathcal{Q}_n$ が閉集合からなる $\sigma$-CP 準基であるとする。各 $\mathcal{Q}_n$ の原子全体を $P_n$、各 $E \in P_n$ に対し $H^{(n)}_E := \bigcap \mathcal{Q}_{n, E}$（$\mathcal{Q}_{n, E} = \emptyset$ なら $X$）、$\mathcal{H}_n := \{H^{(n)}_E : E \in P_n,\ \mathcal{Q}_{n, E} \neq \emptyset\}$ とおくと、$\mathcal{H} := \bigcup_{n \in \mathbb{N}} \mathcal{H}_n$ は $X$ の可算閉ネットワークである。また、もし $X \neq \emptyset$ かつ $\Pi(X) = \emptyset$（`[L-0314]` の定義）ならば、空でない開集合 $V \subseteq X$ が存在して、全ての $n \in \mathbb{N}$ と全ての $Q \in \mathcal{Q}_n$（$Q \subseteq V$）について、$\{E \in P_n : E \subseteq Q\}$ の全ての元 $E$ で $H^{(n)}_E$ および $\operatorname{cl}_X E$ が $X$ の疎閉集合であり、さらに $\operatorname{int}_X Q \neq \emptyset$ ならば $\{E \in P_n : E \subseteq Q\}$ は可算無限集合である。
5. 一般の単一閉 CP 族 $\mathcal{Q}$ において、$P$ 上の二項関係 $[x] \le [y] \iff \mathcal{Q}(y) \subseteq \mathcal{Q}(x)$ は半順序であり、上向き集合（$a \in W \land a \le b \implies b \in W$）を開集合とする Alexandrov 位相を $P$ に入れると、自然な射影 $q : X \to P$（$q(x) := [x]$）は連続写像である。さらに $P$ の下向き集合（$b \in D \land a \le b \implies a \in D$）全体の引き戻し族 $\{q^{-1}(D) : D \subseteq P \text{ 下向き}\}$ は $\mathcal{Q}$ を含む $X$ の閉集合からなる単一 CP 族である。また (4) の仮定の下では、$q_n : X \to P_n$ から定まる直積写像 $(q_n)_{n \in \mathbb{N}} : X \to \prod_{n \in \mathbb{N}} P_n$ は連続単射である。

## C-R39-07 (同一ラウンド候補)
$(Y, \tau_Y)$ を `Type 0` の $M_1$ 空間（`SPEC.md` §2.4 / `Proj.IsM1`、$Y = \emptyset$ を許す）、$M \subseteq Y$ を閉部分集合（部分空間位相 $\tau_M := \{O \cap M : O \in \tau_Y\}$、$M = \emptyset$ を許す）、$\mathcal{B} = \bigcup_{k \in \mathbb{N}} \mathcal{B}_k$ を $(Y, \tau_Y)$ の $\sigma$-CP 開基（各 $\mathcal{B}_k \subseteq \tau_Y$ は $Y$ で CP）とする。各 $k \in \mathbb{N}$ に対し $\mathcal{C}_k := \{\operatorname{cl}_Y(B) \cap M : B \in \mathcal{B}_k\}$ とおき、$\mathcal{C} := \bigcup_{k \in \mathbb{N}} \mathcal{C}_k$ とおく。このとき次が成り立つ：(1) 全ての $k \in \mathbb{N}$ に対し、$\mathcal{C}_k$ は $M$ の閉集合（かつ $Y$ の閉集合）からなる単一 CP 族であり、$(M, \tau_M)$ においても $(Y, \tau_Y)$ においても CP である。(2) 任意の $U \in \tau_M$ と任意の $x \in U$ に対し、ある $k \in \mathbb{N}$ とある $B \in \mathcal{B}_k$ が存在して $x \in B \cap M \subseteq \operatorname{int}_M(\operatorname{cl}_Y(B) \cap M) \subseteq \operatorname{cl}_Y(B) \cap M \subseteq U$ を満たす。とくに、任意の空でない $U \in \tau_M$ に対し、ある $k \in \mathbb{N}$ とある $B \in \mathcal{B}_k$ が存在して $\emptyset \neq B \cap M \subseteq \operatorname{int}_M(\operatorname{cl}_Y(B) \cap M) \subseteq \operatorname{cl}_Y(B) \cap M \subseteq U$ が成り立ち、$M \neq \emptyset$ ならばある $k \in \mathbb{N}$ とある $B \in \mathcal{B}_k$ で $\emptyset \neq \operatorname{int}_M(\operatorname{cl}_Y(B) \cap M)$ が成り立つ。(3) $\mathcal{C}$ は $(M, \tau_M)$ の閉集合からなる $\sigma$-CP 準基であり、$\{\operatorname{int}_M(\operatorname{cl}_Y(B) \cap M) : B \in \mathcal{B}\}$ は $(M, \tau_M)$ の開基である。(4) とくに、空でない $F \in \mathfrak{S}_{2^\omega}$（`[L-0448]` の定義、`Type 0`）、`[L-0442]`(1) が与える可算ネットワーク $M_1$ 空間 $Y = (F \times \{\infty\}) \cup (D \times \mathbb{N})$（$M := F \times \{\infty\}$ は $Y$ の閉集合で $F$ と同相、$Y \setminus M = D \times \mathbb{N}$ の全点は $Y$ の孤立点）、および $Y$ の任意の $\sigma$-CP 開基 $\mathcal{B} = \bigcup_{k \in \mathbb{N}} \mathcal{B}_k$ に対して (1)〜(3) が成り立つ。
