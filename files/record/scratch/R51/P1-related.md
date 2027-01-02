## L-0288 [非形式検証済み/未着手] deps=['L-0002', 'L-0005', 'L-0160', 'L-0188', 'L-0236', 'L-0281', 'L-0285', 'L-0287'] 証明: ledger/proofs/L-0288.md
仮定: ['仮定のない同値である（位相空間は `Type 0`）。']
位相空間は `Type 0` のものとする。$\mathfrak S$ を、clopen 開基を持つ距離空間への連続単射を持つ $M_3$ 空間全体とし、$A_H$ は [L-0188] の定義による。次の 3 命題は互いに同値である。(a) 全ての $M_3$ 空間は $M_1$ 空間である（`SPEC.md` §1 の肯定命題）。(b) 全ての $Y\in\mathfrak S$ は $M_1$ 空間である。(c) 空でない全ての $Y\in\mathfrak S$ で $A_H(Y)\neq\emptyset$。さらに (a) が偽ならば、空でない $C\in\mathfrak S$ で、$A_H(C)=\emptyset$ かつ $C$ の空でない全ての開部分空間が第一類（それ自身の中で）であるものが存在する。（(a)〜(c) のどれが成り立つかは主張しない。）

## L-0306 [非形式検証済み/未着手] deps=['L-0188', 'L-0276'] 証明: ledger/proofs/L-0306.md
仮定: ['(1) p は非孤立点。B_n は clopen で減少し、B_0 = X、共通部分は {p}。分離公理は仮定しない', '(2) h は連続単射、Z は clopen 開基を持つ距離空間']
位相空間の部分集合族が CP とは、任意の部分族の和の閉包が各元の閉包の和に等しいことをいう（単一の閉包保存族）。$A_H(X)$ は [L-0188] の定義による。(1) $X$ を位相空間、$p\in X$ を非孤立点（$\{p\}$ が開でない）とする。$B_0=X\supseteq B_1\supseteq B_2\supseteq\cdots$ を clopen 集合の列で $\bigcap_nB_n=\{p\}$ となるものとし（$B_n$ が $p$ の近傍基であることは仮定しない）、$A_n:=B_n\setminus B_{n+1}$ とおく。このとき次の 2 条件は同値である。(a) $p\in A_H(X)$。(b) 各 $n$ に、$A_n$ に含まれる開集合からなる CP 族 $\mathcal M_n$（空族を許す）があり、$\mathcal M:=\bigcup_n\mathcal M_n$ の全ての元が空でなく、$p$ の任意の開近傍が $\mathcal M$ のある元を含む。(2) $Y$ を位相空間、$h:Y\to Z$ を clopen 開基を持つ距離空間 $Z$ への連続単射、$p\in Y$ とすると、(1) の条件を満たす clopen 列 $(B_n)$（$X=Y$）が存在する。また $p$ が孤立点なら $p\in A_H(Y)$ である。

## L-0336 [非形式検証済み/未着手] deps=['L-0007', 'L-0034'] 証明: ledger/proofs/L-0336.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\\emptyset$ を許す）である。']
$\mathbb N=\{0,1,2,\dots\}$ とする。$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）とし、
$$T_s(X):=\{y\in X:\ X\setminus\{y\}\text{ の点列 }(x_n)_{n\in\mathbb N}\text{ で }y\text{ に収束するものがある}\}$$
とおく。$g(n,x):=G(\{x\},n)$ を [L-0034] の関数（$G$ は [L-0007] の写像）とし、$n\in\mathbb N$ に対し
$$\Omega_n:=\{y\in X:\ \text{全ての }x\in X\setminus\{y\}\text{ で }y\notin g(n,x)\}$$
とおく。このとき、各 $\Omega_n$ は部分空間として離散で、$X\setminus T_s(X)\subseteq\bigcup_{n\in\mathbb N}\Omega_n$ である。とくに $X\setminus T_s(X)$ は $\sigma$-離散（高々可算個の、部分空間として離散な集合の和）である。

## L-0337 [非形式検証済み/未着手] deps=['L-0188', 'L-0266', 'L-0281', 'L-0336'] 証明: ledger/proofs/L-0337.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\\emptyset$ を許す）である。', '(2) では $A_H(X)=\\emptyset$、(3) では $X$ の全ての高々可算な部分集合が閉である。']
空間 $Z$ に対し、$A_H(Z)$ と $K_H(Z)=Z\setminus A_H(Z)$ は [L-0188] の定義による。$T_s(Z)$ は、$Z\setminus\{y\}$ の点列で $y$ に収束するものがある点 $y\in Z$ の全体とする。$\sigma$-離散とは、高々可算個の、部分空間として離散な集合の和であることをいう（[L-0266]）。$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）とする。
(1) `Proj.IsM1(X)` であることと、$T_s(X)\subseteq A_H(X)$ は同値である。
(2) $A_H(X)=\emptyset$ ならば、$X$ の全ての空でない開集合 $O$ で、$O\cap T_s(X)$ は $\sigma$-離散でない（とくに非可算である）。
(3) $X$ の全ての高々可算な部分集合が $X$ で閉ならば、$T_s(X)=\emptyset$ で、`Proj.IsM1(X)` が成り立つ。
（$T_s(X)\not\subseteq A_H(X)$ となる $M_3$ 空間や、$A_H(X)=\emptyset$ となる空でない $M_3$ 空間が存在するかどうかは主張しない。）

## L-0338 [非形式検証済み/未着手] deps=['L-0005', 'L-0188', 'L-0266', 'L-0336'] 証明: ledger/proofs/L-0338.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\\emptyset$ を許す）である。', '(2) では $X$ は $M_1$ 空間でない。']
空間 $Z$ に対し、$A_H(Z)$ と $K_H(Z)=Z\setminus A_H(Z)$ は [L-0188] の定義による。$T_s(Z)$ は、$Z\setminus\{y\}$ の点列で $y$ に収束するものがある点 $y\in Z$ の全体とする。$\sigma$-離散とは、高々可算個の、部分空間として離散な集合の和であることをいう。$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）とし、順序数 $\alpha<\omega_1$ に対し $K^{(\alpha)}\subseteq X$ を次で定める。$K^{(0)}:=K_H(X)$、$K^{(\alpha+1)}:=T_s(K^{(\alpha)})$（$T_s$ は部分空間 $K^{(\alpha)}$ でとる）、極限順序数 $\lambda<\omega_1$ で $K^{(\lambda)}:=\bigcap_{\alpha<\lambda}K^{(\alpha)}$。このとき次が成り立つ。
(1) 全ての $\alpha<\omega_1$ で $K_H(X)\setminus K^{(\alpha)}$ は $X$ の $\sigma$-離散な部分集合である。
(2) $X$ が $M_1$ 空間でないならば、全ての $\alpha<\omega_1$ で $K^{(\alpha)}$ は $\sigma$-離散でない（とくに非可算である）。
（$M_1$ でない $M_3$ 空間が存在するかどうかは主張しない。）

## L-0339 [非形式検証済み/未着手] deps=['L-0005', 'L-0188', 'L-0281', 'L-0285', 'L-0337'] 証明: ledger/proofs/L-0339.md
仮定: ['仮定のない同値である（位相空間は `Type 0` に固定する。$M_3$、$M_1$ は `SPEC.md` §2.6、§2.4 の定義による）。']
位相空間は `Type 0` のものとする。空間 $Z$ に対し、$A_H(Z)$ は [L-0188] の定義により、$T_s(Z)$ は、$Z\setminus\{y\}$ の点列で $y$ に収束するものがある点 $y\in Z$ の全体とする。空間が可分とは高々可算な稠密部分集合を持つことをいう。次の 3 命題は互いに同値である。
(S) 空でない $M_3$ 空間 $X$ が $A_H(X)=\emptyset$ を満たすならば、$X$ の空でない閉集合 $E$ で、部分空間 $E$ が可分かつ $A_H(E)\neq E$ となるものがある。
(S') $M_3$ 空間 $X$ の可分な閉部分空間が全て $M_1$ 空間ならば、$X$ は $M_1$ 空間である。
(S_T) $M_3$ 空間 $X$ の可分な閉部分空間が全て $M_1$ 空間ならば、$T_s(X)\subseteq A_H(X)$。
（3 命題はどれも全ての $X$ についての全称命題として読む。真偽は主張しない。個々の $X$ についての同値は、(S') と (S_T) の間だけで主張できる。）

## L-0007 [非形式検証済み/形式検証済み] deps=[] 証明: ledger/proofs/L-0007.md
仮定: ['$(X, \\tau)$ は $M_3$ 空間である（SPEC.md §2.6 / Proj.IsM3）。']
$(X, \tau)$ を $M_3$ 空間とする。このとき、各閉集合 $F \subseteq X$ と $n \in \mathbb{N}$ に開集合 $G(F, n) \in \tau$ を対応させる写像 $G$ が存在して、次をすべて満たす：(1) 各 $G(F, n)$ は開集合であり、$F \subseteq G(F, n+1) \subseteq G(F, n)$；(2) 閉集合 $F_1 \subseteq F_2$ に対し、任意の $n \in \mathbb{N}$ で $G(F_1, n) \subseteq G(F_2, n)$；(3) 任意の閉集合 $F$ に対し $F = \bigcap_{n \in \mathbb{N}} G(F, n) = \bigcap_{n \in \mathbb{N}} \overline{G(F, n)}$；(4) 任意の閉集合 $F \subseteq X$ と任意の $x \in X \setminus F$ に対し、ある $n \in \mathbb{N}$ が存在して $x \notin \overline{\bigcup_{y \in F} G(\{y\}, n)}$ が成り立つ（ここで $T_1$ 性より $\{y\}$ は閉集合である）。

## L-0281 [非形式検証済み/形式検証済み] deps=['L-0006', 'L-0151', 'L-0178', 'L-0179', 'L-0184', 'L-0188', 'L-0192', 'L-0280'] 証明: ledger/proofs/L-0281.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\\emptyset$ を許す）である。']
$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）とし、$A_H(X)$、$K_H(X)=X\setminus A_H(X)$、$C_{\mathrm{CP}}(X)$ は `[L-0188]`、述語 $I_X(\cdot)$ は `[L-0178]`、残余核 $R_X(X)=X\setminus\bigcup\{W\in\tau:I_X(W)\}$ は `[L-0179]` の定義による。このとき次が成り立つ。
(1) この $X$ について、次の 3 条件は互いに同値である：`Proj.IsM1(X)`（`SPEC.md` §2.4）；$C_{\mathrm{CP}}(X)=X$；$K_H(X)=\emptyset$。
(2) $R_X(X)=\operatorname{cl}_X(K_H(X))$。
（(1) は、与えられた $M_3$ 空間について 3 条件の真偽が一致することを述べるだけで、全ての $M_3$ 空間でこれらが成り立つかどうかは主張しない。$M_1$ 空間は `[L-0006]` より $M_3$ 空間なので、(1) から、$M_1$ 空間の全ての点は単一 CP 開近傍基を持つ。）

## L-0002 [非形式検証済み/形式検証済み] deps=[] 証明: ledger/proofs/L-0002.md
仮定: ['$(X, \\tau)$ は $M_3$ 空間である（SPEC.md §2.6 / Proj.IsM3）。']
任意の位相空間 $(X, \tau)$ が $M_3$ 空間（すなわち $T_1$ 空間であり、かつ各開集合 $U \in \tau$ に開集合列 $\{S(U, n)\}_{n \in \mathbb{N}} \in \tau^{\mathbb{N}}$ を対応させる写像 $S$ で、(i) $U = \bigcup_{n \in \mathbb{N}} S(U, n) = \bigcup_{n \in \mathbb{N}} \overline{S(U, n)}$、(ii) $U \subseteq V \implies \forall n \in \mathbb{N},\ S(U, n) \subseteq S(V, n)$ を満たすものが存在する）であるならば、$(X, \tau)$ は $T_3$ 空間（すなわち $T_1$ 空間かつ正則空間）である。

## L-0005 [非形式検証済み/形式検証済み] deps=[] 証明: ledger/proofs/L-0005.md
仮定: ['$(X, \\tau)$ は $M_3$ 空間である（SPEC.md §2.6 / Proj.IsM3）。', '$Y \\subseteq X$ は部分空間位相 $\\tau_Y = \\{U \\cap Y : U \\in \\tau\\}$ を備える任意の部分集合である。']
任意の位相空間 $(X, \tau)$ が $M_3$ 空間であり、$Y \subseteq X$ が任意の部分集合であるとき、部分空間 $(Y, \tau_Y)$（ここで $\tau_Y := \{U \cap Y : U \in \tau\}$）も $M_3$ 空間である。

## L-0188 [非形式検証済み/形式検証済み] deps=['L-0004'] 証明: ledger/proofs/L-0188.md
仮定: ['$(X, \\tau)$ は $T_3$ 空間（`SPEC.md` §2.1、$X = \\emptyset$ を許す）である。', '$Y \\subseteq X$ は任意の部分集合であり、(1)(2) では $p \\in \\operatorname{int}_X(Y)$、(3) では $U \\in \\tau$ である。']
任意の位相空間 $(Z, \tau_Z)$ に対し、$A_H(Z) := \{a \in Z : \text{単一 CP 開族 } \mathcal{W}(a) \subseteq \tau_Z \text{ が存在し、} \forall W \in \mathcal{W}(a),\ a \in \operatorname{cl}_Z(W) \land \forall O \in \tau_Z,\ (a \in O \implies \exists W \in \mathcal{W}(a),\ W \subseteq O)\}$、$K_H(Z) := Z \setminus A_H(Z)$、$C_{\mathrm{CP}}(Z) := \{a \in Z : a \text{ は } Z \text{ で単一 CP 開近傍基を持つ}\}$、$E_{\neg\mathrm{CP}}(Z) := Z \setminus C_{\mathrm{CP}}(Z)$ と定める。いま $(X, \tau)$ を $T_3$ 空間（`SPEC.md` §2.1：$T_1$ かつ正則；$X = \emptyset$ を許す）、$Y \subseteq X$ を部分空間位相 $\tau_Y := \{O \cap Y : O \in \tau\}$ を備える任意の部分集合とし、点 $p \in \operatorname{int}_X(Y)$ とする。このとき次が成り立つ：
(1) $p \in A_H(X) \iff p \in A_H(Y)$（同値に $p \in K_H(X) \iff p \in K_H(Y)$）。
(2) $p \in C_{\mathrm{CP}}(X) \iff p \in C_{\mathrm{CP}}(Y)$（同値に $p \in E_{\neg\mathrm{CP}}(X) \iff p \in E_{\neg\mathrm{CP}}(Y)$）。
(3) とくに任意の開集合 $U \in \tau$（部分空間位相 $\tau_U$）に対して、$A_H(U) = A_H(X) \cap U$、$K_H(U) = K_H(X) \cap U$、$C_{\mathrm{CP}}(U) = C_{\mathrm{CP}}(X) \cap U$、および $E_{\neg\mathrm{CP}}(U) = E_{\neg\mathrm{CP}}(X) \cap U$ が成り立つ。

## X-0111 行き止まり
（方向の打ち切り。偽と示した主張ではない）性質 (P)（L-0293）と「A_H が稠密な M_3 空間は M_1」を、点ごとの CP 開近傍基の言い換えだけから攻める方向。3 ラウンド（R23-P3, R24-P4, R25-P2）続けて未決着。
反例/理由: なし（反例はない）

## X-0120 行き止まり
逐次な $M_3$ 空間 $Y$ の孤立点でない点 $p$ には、必ず、空でない開集合の列 $(L_n)$ で「全ての $n$ で $y_n\in L_n$ となる任意の点列 $(y_n)$ が $p$ に収束する」を満たすものがある。（とくに、$p\in A_H(Y)$ ならばそのような列がある。）
反例/理由: [L-0018] の Arens 空間 $Y=S_2$ と $p=\infty$。$S_2$ は逐次な $M_3$ 空間（かつ $M_1$）で、$\infty$ は孤立点でなく $A_H(S_2)$ に属するが、$\infty$ に収束する空でない開集合の列は存在しない。否定されるのは「孤立点でない全ての点で」という全称形だけである。「空でない逐次 $M_3$ 空間には、そのような列を持つ点が少なくとも 1 つある」という存在形は、この例では否定されない（$S_2$ には孤立点がある）。Fréchet–Urysohn な $M_3$ 空間に限った全称形 (Q-F) も否定されない。どちらも未解決である。

## X-0121 行き止まり
逐次な $M_3$ 空間 $Y$ の開集合の族 $\mathcal L$ について、「互いに相異なる $L_k\in\mathcal L$ と $z_k\in L_k$ が $z_k\to z$ を満たすなら、ある $k$ で $z\in\operatorname{cl}L_k$」が成り立てば、$\mathcal L$ は閉包保存である（閉包の点 $z_k\in\operatorname{cl}L_k$ からなる点列を調べる必要はない）。
反例/理由: [L-0018] の Arens 空間 $S_2$ で、$L_i:=\{p_{i,j}:j\in\mathbb N\}$、$\mathcal L:=\{L_i:i\in\mathbb N\}$。相異なる $L_{i_k}$ の点を選んだ点列はどの点にも収束しないので、条件は空虚に成り立つ。一方、$x_i\in\operatorname{cl}L_i$、$x_i\to\infty$ なので $\infty\in\operatorname{cl}\bigcup\mathcal L$ だが、どの $i$ でも $\infty\notin\operatorname{cl}L_i$。Fréchet–Urysohn 空間では、$\operatorname{cl}\bigcup\mathcal L'$ の点に $\bigcup\mathcal L'$ の点列で近づけるので、この種の簡約が使える（候補 L-0352）。この例の $\mathcal L$ が、どこかの点 $p$ で「$p$ の任意の開近傍が $\mathcal L$ の元を含む」も満たすとは主張していない。

## X-0138 行き止まり
Arens 空間 $S_2$（`[L-0018]`）と clopen 減少列 $B_0 = S_2$、$B_n = \{\infty\} \cup \{x_i : i \ge n\} \cup \{p_{i, j} : i \ge n,\ j \in \mathbb{N}\}$（$n \ge 1$）、殻 $A_n = B_n \setminus B_{n+1} = \{x_n\} \cup \{p_{n, j} : j \in \mathbb{N}\}$ において、全元が閉集合（同値に有限集合、または段付け $\nu(p_{i, j}) := j$ で上に有界）からなる $I \cap A_n$ の空でない部分集合の CP 族列 $\mathcal{M}_n$ で、$\infty$ の任意の開近傍に共終になるものが存在する。
反例/理由: Arens 空間 $S_2$ 自身。$S_2$ の孤立点全体 $I = \{p_{i, j} : i, j \in \mathbb{N}\}$ に対し $\infty \notin \delta(I)$ が成り立つ（$\infty \in \operatorname{cl}(E)$ な任意の $E \subseteq I$ はある $i_0$ で $J_{i_0} = \{j : p_{i_0, j} \in E\}$ が無限となり $x_{i_0} \in \operatorname{cl}(E) \setminus (E \cup \{\infty\})$）。また $\nu(p_{i, j}) := j$ の各 $\{\nu < m\} = \{p_{i, j} : j < m\}$ は補集合が開ゆえ閉である。したがって C-R31-04（rounds/R31/audit.json / drafts/P1.md、Q5 規約により補題モード未検証）（rounds/R31/audit.json / drafts/P1.md、Q5 規約により補題モード未検証）(1)(3) により、そのような CP 族列が存在すると $\infty \in \delta(I)$ となり矛盾する（とくに単元族 $\{\{p_{n, j}\} : j \in \mathbb{N}\}$ は $x_n$ で CP 性を持たない）。

## X-0139 行き止まり
$M_3$ 空間 $Y$（孤立点全体 $I$ 稠密）と非孤立点 $p \in Y \setminus I$ の clopen 殻 $A_n = B_n \setminus B_{n+1}$ において、$p \in \operatorname{int}(Q)$ を満たす閉集合の CP 族 $\mathcal{Q}$ の内部を単純に $I \cap A_n$ に制限した族 $\{I \cap \operatorname{int}(Q) \cap A_n : Q \in \mathcal{Q},\ I \cap \operatorname{int}(Q) \cap A_n \neq \emptyset\}$ は常に CP 族である。
反例/理由: Arens 空間 $S_2$（`[L-0018]`）で $p = \infty$、$B_1 = \{\infty\} \cup \{x_i : i \ge 1\} \cup \{p_{i, j} : i \ge 1, j \in \mathbb{N}\}$、$A_0 = S_2 \setminus B_1 = \{x_0\} \cup \{p_{0, j} : j \in \mathbb{N}\}$、$Q_m := B_1 \cup \{x_0, p_{0, m}\}$、$\mathcal{Q} := \{Q_m : m \in \mathbb{N}\}$。任意の部分族 $\mathcal{S} \subseteq \mathcal{Q}$ の和の補集合は $\{p_{0, j} : Q_j \notin \mathcal{S}\} \subseteq I$ で開ゆえ $\mathcal{Q}$ は閉 CP 族であり、$\infty \in B_1 \subseteq \operatorname{int}(Q_m)$ を満たす。しかし $\operatorname{int}(Q_m) = B_1 \cup \{p_{0, m}\}$ ゆえ $I \cap \operatorname{int}(Q_m) \cap A_0 = \{p_{0, m}\}$ となり、族 $\{\{p_{0, m}\} : m \in \mathbb{N}\}$ は $x_0 \in \operatorname{cl}(\bigcup_m \{p_{0, m}\}) \setminus \bigcup_m \operatorname{cl}(\{p_{0, m}\})$ で CP 性を破る（`[X-0003]`・`[X-0126]` の $S_2$ 殻内版）。

## X-0229 行き止まり
決定的（方向全体を閉じる）：`[L-0585]`(2) の Banach 分解を $M := L$（とくに `[L-0582]`(2) の開核 $U := H_q \cap W_B$）自身に適用した分解 $L = B_L \sqcup R_L$ において $B_L \neq \emptyset$（すなわち非距離化可能／非局所 $\mathcal{E}$ な Baire 開核が生じる場合 (i)）が成り立ちうるという想定は偽である。
反例/理由: 任意の空でない `Type 0` の $M_3$ 空間 $L$（$A_H(L) = \emptyset$）における任意の分解 $L = B_L \sqcup R_L$（$B_L \in \tau_L$ かつ $\operatorname{int}_L(\operatorname{cl}_L(B_L)) = \emptyset$）。

## X-0230 行き止まり
決定的（方向全体を閉じる）：`[L-0582]`(1) の非入れ子列 $A := \{a_n : n \in \mathbb{N}\}$ から $q \in \operatorname{cl}_Y(A)$ を得て矛盾を導く路線は、常に $q \notin \operatorname{cl}_Y(A) = A$ であるため偽である。
反例/理由: `[L-0582]`(1) の任意の仮定と witness $(q, \mathcal{S}_q)$・非入れ子列 $A = \{a_n : n \in \mathbb{N}\}$。

