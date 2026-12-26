## L-0021 [非形式検証済み/形式検証済み] deps=['L-0002', 'L-0007', 'L-0013'] 証明: ledger/proofs/L-0021.md
仮定: ['$(X, \\tau)$ は台集合 $X$ が可算（単射 $f : X \\to \\mathbb{N}$ が存在）な $M_3$ 空間（SPEC.md §2.6 / Proj.IsM3）である。']
台集合 $X$ が可算（有限または可算無限、すなわち単射 $f : X \to \mathbb{N}$ が存在）である任意の $M_3$ 空間 $(X, \tau)$ は、各元が clopen（開かつ閉）集合である $\sigma$-閉包保存開基 $\mathcal{B} = \bigcup_{n \in \mathbb{N}} \mathcal{B}_n$ を持ち、したがって $M_1$ 空間である。

## L-0254 [非形式検証済み/未着手] deps=['L-0002', 'L-0007', 'L-0024', 'L-0035', 'L-0050', 'L-0182', 'L-0184'] 証明: ledger/proofs/L-0254.md
仮定: ['$(X, \\tau)$ は任意の $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X = \\emptyset$ を許す）である。', '$D \\subseteq A_H(X)$ は任意の部分集合（(2) ではさらに $X$ で稠密）である。']
以下 $\mathbb{N} := \{0, 1, 2, \dots\}$ とし、単一 CP 族・$A_H(X), K_H(X), C_{\mathrm{CP}}(X), E_{\neg\mathrm{CP}}(X)$ は `[L-0184]` の通りに定める。$(X, \tau)$ を任意の $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X = \emptyset$ を許す）、$D \subseteq A_H(X)$ を任意の部分集合（$D = \emptyset$ 許容）、$p \in X$ を任意の点とする。このとき次が成り立つ：(1)（$D$-痕跡 CP 復元定理）閉集合からなる単一 CP 族 $\mathcal{T} \subseteq \mathcal{P}(X)$ が存在して、(i) 全 $T \in \mathcal{T}$ で $T = \operatorname{cl}_X(T \cap D)$、(ii) 全 $T \in \mathcal{T}$ で $p \in T$、(iii) 任意の $O \in \tau$（$p \in O$）に対しある $T \in \mathcal{T}$ で $T \subseteq O$ を満たすならば、$p \in A_H(X)$ である。さらに (ii') 全 $T \in \mathcal{T}$ で $p \in \operatorname{int}_X(T)$ を満たすならば、$p \in C_{\mathrm{CP}}(X)$ である。(2)（稠密 $D \subseteq A_H(X)$ 下の完全特徴付け）さらに $D \subseteq A_H(X)$ が $X$ で稠密（$\operatorname{cl}_X(D) = X$）ならば、任意の $p \in X$ に対し：(2a) $p \in A_H(X) \iff$ 部分集合族 $\mathcal{A} \subseteq \mathcal{P}(X)$ が存在して (a1) 全 $A \in \mathcal{A}$ で $p \in \operatorname{cl}_X(A \cap D)$、(a2) 任意 $O \in \tau$（$p \in O$）に対しある $A \in \mathcal{A}$ で $A \subseteq O$、(a3) $\{\operatorname{cl}_X(A \cap D) : A \in \mathcal{A}\}$ が $X$ の単一 CP 閉族である；(2b) $p \in C_{\mathrm{CP}}(X) \iff$ (a2)(a3) および (a1') 全 $A \in \mathcal{A}$ で $p \in \operatorname{int}_X(\operatorname{cl}_X(A \cap D))$ を満たす部分集合族 $\mathcal{A} \subseteq \mathcal{P}(X)$ が存在する；(2c) 任意の $p \in E_{\neg\mathrm{CP}}(X)$ に対し、$X$ における $p$ のいかなる閉近傍基 $\mathcal{B}_p$（単一 CP 不問）をとっても、閉集合族 $\{\operatorname{cl}_X(B \cap D) : B \in \mathcal{B}_p\}$ は $X$ の単一 CP 族ではない（とくに $p$ は正則閉単一 CP 閉近傍基を持たない）。(3)（`[L-0183]` の回収）閉集合 $K \subseteq X$ と点 $p \in X$ が $K \setminus \{p\} \subseteq A_H(X)$ かつ $p \in \operatorname{cl}_X(K \setminus \{p\})$ を満たすならば $p \in A_H(X)$ であり、さらに $p \in \operatorname{int}_X(K)$ ならば $p \in C_{\mathrm{CP}}(X)$ である。

## L-0281 [非形式検証済み/未着手] deps=['L-0006', 'L-0151', 'L-0178', 'L-0179', 'L-0184', 'L-0188', 'L-0192', 'L-0280'] 証明: ledger/proofs/L-0281.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\\emptyset$ を許す）である。']
$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）とし、$A_H(X)$、$K_H(X)=X\setminus A_H(X)$、$C_{\mathrm{CP}}(X)$ は `[L-0188]`、述語 $I_X(\cdot)$ は `[L-0178]`、残余核 $R_X(X)=X\setminus\bigcup\{W\in\tau:I_X(W)\}$ は `[L-0179]` の定義による。このとき次が成り立つ。
(1) この $X$ について、次の 3 条件は互いに同値である：`Proj.IsM1(X)`（`SPEC.md` §2.4）；$C_{\mathrm{CP}}(X)=X$；$K_H(X)=\emptyset$。
(2) $R_X(X)=\operatorname{cl}_X(K_H(X))$。
（(1) は、与えられた $M_3$ 空間について 3 条件の真偽が一致することを述べるだけで、全ての $M_3$ 空間でこれらが成り立つかどうかは主張しない。$M_1$ 空間は `[L-0006]` より $M_3$ 空間なので、(1) から、$M_1$ 空間の全ての点は単一 CP 開近傍基を持つ。）

## L-0356 [非形式検証済み/未着手] deps=['L-0002', 'L-0005', 'L-0188', 'L-0271', 'L-0281'] 証明: ledger/proofs/L-0356.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\\emptyset$ を許す）である。', '$F$ は $X$ の閉集合で、部分空間 $F$ は $M_1$ 空間である。']
空間 $Z$ に対し、$A_H(Z)$ と $K_H(Z)=Z\setminus A_H(Z)$ は [L-0188] の定義による。$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）、$F\subseteq X$ を閉集合で、部分空間 $F$ が $M_1$ 空間（`Proj.IsM1`）であるもの（$F=\emptyset$ を許す）とする。$K:=K_H(X)$、$\bar K:=\operatorname{cl}_XK$ とおき、部分空間位相を入れる。このとき次が成り立つ。
(0) $W\in\tau$ が $K\cap W\subseteq F$ を満たすならば、$K\cap W=\emptyset$。
(1) $K\cap F$ は空間 $K$ の閉集合で、$K$ での内部は空である。
(2) $\bar K\cap F$ は空間 $\bar K$ の閉集合で、$\bar K$ での内部は空である。
(3) とくに $A_H(X)=\emptyset$ ならば、$F$ の $X$ での内部は空である。
（$K_H(X)\neq\emptyset$ となる $M_3$ 空間が存在するかどうかは主張しない。）

## L-0376 [非形式検証済み/未着手] deps=['L-0188', 'L-0254', 'L-0281'] 証明: ledger/proofs/L-0376.md
仮定: ['$Y$ は $M_3$ 空間。', '(2) では、ある順序数 $\\alpha$ で $A_\\alpha=Y$。']
$A_H(Y)$ は [L-0188] の定義（開集合の閉包保存族 $\mathcal W$ で、全ての $W\in\mathcal W$ が $a\in\operatorname{cl}W$ を満たし、$a$ の任意の開近傍がある元を含むものがある点 $a$ の全体）とする。$Y$ を $M_3$ 空間（`SPEC.md` §2.6）、$I$ を孤立点の全体とする。$A\subseteq Y$ に対し $\delta(A):=A\cup\{p\in Y:\exists E\subseteq A,\ p\in\operatorname{cl}E\subseteq E\cup\{p\}\}$ とおき、$A_0:=I$、$A_{\alpha+1}:=\delta(A_\alpha)$、極限順序数 $\lambda$ で $A_\lambda:=\bigcup_{\alpha<\lambda}A_\alpha$ と定める。このとき次が成り立つ。
(1) 全ての順序数 $\alpha$ で $A_\alpha\subseteq A_H(Y)$。
(2) ある順序数 $\alpha$ で $A_\alpha=Y$ ならば、$Y$ は $M_1$ 空間である。

## L-0409 [非形式検証済み/未着手] deps=['L-0011', 'L-0160', 'L-0287'] 証明: ledger/proofs/L-0409.md
仮定: ['位相空間は Type 0', '後段の孤立点保存では X は空でない M_3 空間、π : F → X は [L-0287] の既約完全閉連続全射']
位相空間は `Type 0` のものとする。$\mathfrak{S}$ を、clopen 集合からなる開基を持つ距離空間 $Z$（`Type 0`）への連続単射が存在する $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）全体とする。次の 2 命題は同値である。(Ψ) 孤立点の全体が稠密な全ての $M_3$ 空間は $M_1$ 空間（`SPEC.md` §2.4 / `Proj.IsM1`）である。(Ψ_{\mathfrak{S}}) 孤立点の全体が稠密な全ての $Y \in \mathfrak{S}$ は $M_1$ 空間である。さらに、任意の空でない $M_3$ 空間 $X$ と `[L-0287]` が与える $F \in \mathfrak{S}$ および既約完全写像 $\pi : F \to X$ について、$X$ の孤立点全体を $I_X$、$F$ の孤立点全体を $I_F$ とすると $I_F = \pi^{-1}(I_X)$ が成り立ち、$I_X$ が $X$ で稠密ならば $I_F$ は $F$ で稠密である。

## L-0425 [非形式検証済み/未着手] deps=['L-0002', 'L-0005', 'L-0188', 'L-0272', 'L-0281', 'L-0423'] 証明: ledger/proofs/L-0425.md
仮定: ['Y は M_3 空間（空を許す）', '(2) では部分空間 cl_Y K_H(Y) が型 𝔅']
位相空間は `Type 0` のものとする。$K_H(Z)$ は [L-0188] の定義による。「空間 $Z$ が型 $\mathfrak B$」とは、高々可算個の空間 $W_j$ があり、各 $W_j$ が部分空間として距離化可能な閉集合の可算和（空集合を許す。$W_j$ に分離公理は課さない）で、$Z$ が $\prod_jW_j$ に位相埋め込みできることをいう。$Y$ を $M_3$ 空間（`SPEC.md` §2.6、空を許す）とし、$K:=\operatorname{cl}_YK_H(Y)$ に部分空間位相を入れる。このとき次が成り立つ。(1) 部分空間 $K$ の空でない開集合 $V$ は、どれも $M_1$ 空間でなく、型 $\mathfrak B$ でもない。(2) $K$ が型 $\mathfrak B$ ならば、$K_H(Y)=\emptyset$ であり、$Y$ は $M_1$ 空間である。

## X-0113 行き止まり
$X$ を $M_3$ 空間、$p\in X$ を孤立点でない点とすると、$X$ の可分な閉部分空間 $E\ni p$ で、$p$ が $E$ の孤立点でないものがある（とくに、任意の $M_3$ 空間は可算緊密である。すなわち $p\in\operatorname{cl}A$ なら、高々可算な $C\subseteq A$ で $p\in\operatorname{cl}C$ となるものがある）。
反例/理由: $D:=\omega_1\times\mathbb N$、$D_n:=\omega_1\times\{0,\dots,n\}$、$\mathcal I:=\{A\subseteq D:\exists n,\ A\setminus D_n\text{ は高々可算}\}$ とし、$X:=D\cup\{p\}$ で、$D$ の点は孤立点、$p$ の近傍基は $\{\{p\}\cup(D\setminus A):A\in\mathcal I\}$ とする。$p$ は孤立点でなく $p\in\operatorname{cl}D$ だが、$X$ の可分な閉部分空間はどれも高々可算な離散空間である。
（範囲の限定：この $X$ は候補 L-0337(3) より $M_1$ で、$p\in A_H(X)$ である。したがって「$p\in K_H(X)$ なら、可分な閉集合 $E\ni p$ で $p\in K_H(E)$ となるものがある」という点ごとの反映の反例ではない。その主張の真偽は示されていない。）

## X-0114 行き止まり
高々可算な部分集合が全て閉であるような $M_3$ 空間の中に、$M_1$ でないものがある。
反例/理由: 存在しない（否定の証明）。そのような $M_3$ 空間 $X$ では、自分以外の点からなる点列の極限になる点がない（$T_s(X)=\emptyset$）ので、$X$ は $M_1$ である（候補 L-0337(3)）。したがって、「$A_H(X)=\emptyset$ で、可分な閉部分空間が全て $M_1$ の空でない $M_3$ 空間」（主張 S の反例）も、この型からは得られない。可算集合の一部だけが閉である場合については、何も示していない。

## X-0138 行き止まり
Arens 空間 $S_2$（`[L-0018]`）と clopen 減少列 $B_0 = S_2$、$B_n = \{\infty\} \cup \{x_i : i \ge n\} \cup \{p_{i, j} : i \ge n,\ j \in \mathbb{N}\}$（$n \ge 1$）、殻 $A_n = B_n \setminus B_{n+1} = \{x_n\} \cup \{p_{n, j} : j \in \mathbb{N}\}$ において、全元が閉集合（同値に有限集合、または段付け $\nu(p_{i, j}) := j$ で上に有界）からなる $I \cap A_n$ の空でない部分集合の CP 族列 $\mathcal{M}_n$ で、$\infty$ の任意の開近傍に共終になるものが存在する。
反例/理由: Arens 空間 $S_2$ 自身。$S_2$ の孤立点全体 $I = \{p_{i, j} : i, j \in \mathbb{N}\}$ に対し $\infty \notin \delta(I)$ が成り立つ（$\infty \in \operatorname{cl}(E)$ な任意の $E \subseteq I$ はある $i_0$ で $J_{i_0} = \{j : p_{i_0, j} \in E\}$ が無限となり $x_{i_0} \in \operatorname{cl}(E) \setminus (E \cup \{\infty\})$）。また $\nu(p_{i, j}) := j$ の各 $\{\nu < m\} = \{p_{i, j} : j < m\}$ は補集合が開ゆえ閉である。したがって C-R31-04（rounds/R31/audit.json / drafts/P1.md、Q5 規約により補題モード未検証）（rounds/R31/audit.json / drafts/P1.md、Q5 規約により補題モード未検証）(1)(3) により、そのような CP 族列が存在すると $\infty \in \delta(I)$ となり矛盾する（とくに単元族 $\{\{p_{n, j}\} : j \in \mathbb{N}\}$ は $x_n$ で CP 性を持たない）。

