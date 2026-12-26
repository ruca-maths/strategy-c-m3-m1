## L-0281 [非形式検証済み/未着手] deps=['L-0006', 'L-0151', 'L-0178', 'L-0179', 'L-0184', 'L-0188', 'L-0192', 'L-0280'] 証明: ledger/proofs/L-0281.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\\emptyset$ を許す）である。']
$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）とし、$A_H(X)$、$K_H(X)=X\setminus A_H(X)$、$C_{\mathrm{CP}}(X)$ は `[L-0188]`、述語 $I_X(\cdot)$ は `[L-0178]`、残余核 $R_X(X)=X\setminus\bigcup\{W\in\tau:I_X(W)\}$ は `[L-0179]` の定義による。このとき次が成り立つ。
(1) この $X$ について、次の 3 条件は互いに同値である：`Proj.IsM1(X)`（`SPEC.md` §2.4）；$C_{\mathrm{CP}}(X)=X$；$K_H(X)=\emptyset$。
(2) $R_X(X)=\operatorname{cl}_X(K_H(X))$。
（(1) は、与えられた $M_3$ 空間について 3 条件の真偽が一致することを述べるだけで、全ての $M_3$ 空間でこれらが成り立つかどうかは主張しない。$M_1$ 空間は `[L-0006]` より $M_3$ 空間なので、(1) から、$M_1$ 空間の全ての点は単一 CP 開近傍基を持つ。）

## L-0280 [非形式検証済み/形式検証済み] deps=['L-0007', 'L-0188', 'L-0279'] 証明: ledger/proofs/L-0280.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）、$p\\in X$ である。', '$\\mathcal C=\\bigcup_n\\mathcal C_n$ は $\\sigma$-CP 開族で、$p$ の任意の開近傍 $O$ に対し $p\\in C\\subseteq O$ となる $C\\in\\mathcal C$ がある。']
$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）、$p\in X$ とし、$C_{\mathrm{CP}}(X)$ は `[L-0188]` の定義（単一 CP 開近傍基を持つ点の全体）による。$\mathcal C=\bigcup_{n\in\mathbb N}\mathcal C_n\subseteq\tau$（各 $\mathcal C_n$ は開集合からなる単一の CP 族。空族を許す）が「$p\in O\in\tau$ ならば、ある $C\in\mathcal C$ で $p\in C\subseteq O$」を満たすとする。このとき $p\in C_{\mathrm{CP}}(X)$ である。すなわち、$p$ は開集合からなる単一の CP 開近傍基を持つ。
（$\mathcal C$ の元が全て $p$ を含むことは仮定しない。）

## L-0029 [非形式検証済み/形式検証済み] deps=[] 証明: ledger/proofs/L-0029.md
仮定: ['$(X, \\tau)$ は $T_1$ 位相空間であり、条件 (i)(ii)(iii) を満たす対族列 $\\{\\mathcal{P}_n\\}_{n \\in \\mathbb{N}}$（各 $\\mathcal{P}_n \\subseteq \\tau \\times \\mathcal{P}(X)$）を持つ。']
$(X, \tau)$ を $T_1$ 位相空間とする。$(X, \tau)$ が $\sigma$-クッション対開基（$\sigma$-cushioned pair-base）、すなわち列 $\{\mathcal{P}_n\}_{n \in \mathbb{N}}$（各 $\mathcal{P}_n \subseteq \tau \times \mathcal{P}(X)$）であって次の3条件を満たすものを持つならば、$(X, \tau)$ は $M_3$ 空間（SPEC.md §2.6 / Proj.IsM3）である：(i) すべての $n \in \mathbb{N}$ と $(P_1, P_2) \in \mathcal{P}_n$ に対して $P_1 \in \tau$ かつ $P_1 \subseteq P_2$；(ii) 任意の $x \in X$ と任意の $U \in \tau$（$x \in U$）に対して、ある $n \in \mathbb{N}$ と $(P_1, P_2) \in \mathcal{P}_n$ が存在して $x \in P_1 \subseteq P_2 \subseteq U$；(iii) すべての $n \in \mathbb{N}$ と任意の部分族 $\mathcal{P}' \subseteq \mathcal{P}_n$ に対して、$\overline{\bigcup_{(P_1, P_2) \in \mathcal{P}'} P_1} \subseteq \bigcup_{(P_1, P_2) \in \mathcal{P}'} P_2$。

## L-0286 [非形式検証済み/形式検証済み] deps=['L-0007', 'L-0188', 'L-0279'] 証明: ledger/proofs/L-0286.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）、$p\\in X$ である。', '(ii) では、$\\mathcal L$ の全ての元 $L$ が $p\\in\\operatorname{cl}L$ を満たす。']
$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）、$p\in X$ とし、$A_H(X)$ は `[L-0188]` の定義による。次の 2 条件は同値である。
(i) $p\in A_H(X)$。すなわち、開集合からなる単一の CP 族 $\mathcal W$ で、全ての $W\in\mathcal W$ が $p\in\operatorname{cl}W$ を満たし、$p$ の任意の開近傍がある $W\in\mathcal W$ を含むものが存在する。
(ii) 開集合の族 $\mathcal L=\bigcup_{n\in\mathbb N}\mathcal L_n$（各 $\mathcal L_n$ は単一の CP 族。空族を許す）で、全ての $L\in\mathcal L$ が $p\in\operatorname{cl}L$ を満たし、$p$ の任意の開近傍がある $L\in\mathcal L$ を含むものが存在する。
（(ii) から条件 $p\in\operatorname{cl}L$ を外してよいとは主張しない。）

