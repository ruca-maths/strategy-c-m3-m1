## L-0345 [非形式検証済み/未着手] deps=[] 証明: ledger/proofs/L-0345.md
仮定: ['$Q\\subseteq[0,1)$、$Q=\\bigcup_{t\\ge0}S_t$、$S_t$ は互いに素', '各 $c\\in S_t$ の列 $(c^{(b)})_{b\\ge1}$ は狭義減少で $c$ に収束し、全ての項が $S_{t+1}\\cap(c,c_0)$ に属する']
**設定。** $Q\subseteq[0,1)$ を実数の集合とし、互いに素な集合 $S_t$（$t=0,1,2,\dots$）によって $Q=\bigcup_tS_t$ と表されているとする。$c\in S_t$ に対し $c_0:=\inf\bigl(\{q\in\bigcup_{i\le t}S_i:q>c\}\cup\{1\}\bigr)$ とおく。各 $t$ と各 $c\in S_t$ に、狭義減少列 $c^{(1)}>c^{(2)}>\cdots$ が与えられ、全ての $b\ge1$ で $c^{(b)}\in S_{t+1}\cap(c,c_0)$、かつ $c^{(b)}\to c$（$b\to\infty$）であるとする。区間は $\mathbb R$ の区間とする。このとき次が成り立つ。
(1) 各 $r\in Q$ に対し、$\mathrm{Bad}(r):=\{(c,b):c\in Q,\ b\ge1,\ r\in(c,c^{(b)})\}$ は有限集合である。したがって $B(r):=1+\max\{b:(c,b)\in\mathrm{Bad}(r)\}$（$\mathrm{Bad}(r)=\emptyset$ なら $B(r):=1$）が定まり、$r\in(c,c^{(b)})$ ならば $b<B(r)$ である。
(2) $s,x\in Q$、$a\ge1$ とする。$x\in(s,s^{(a)})$ ならば、全ての $\beta\ge1$ で $[x,x^{(\beta)})\subseteq(s,s^{(a)})$。とくに $x\in[s,s^{(a)})$ ならば、全ての $\beta\ge a$ で $[x,x^{(\beta)})\subseteq[s,s^{(a)})$。
(3) $L\ge1$、$x_1,\dots,x_L\in Q$ とし、整数 $q\ge\max_{k\le L}B(x_k)$ をとる。$a_k\in Q$ と整数 $c_k\ge q$（$k\le L$）が、全ての $k\le L$ で $x_k\in[a_k,a_k^{(c_k)})$ を満たすならば、全ての $k\le L$ で $a_k=x_k$ である。
（この設定を満たす $Q,S_t,c^{(b)}$ の存在も、特定の文献の構成がこの設定を満たすことも主張しない。）

## L-0280 [非形式検証済み/形式検証済み] deps=['L-0007', 'L-0188', 'L-0279'] 証明: ledger/proofs/L-0280.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）、$p\\in X$ である。', '$\\mathcal C=\\bigcup_n\\mathcal C_n$ は $\\sigma$-CP 開族で、$p$ の任意の開近傍 $O$ に対し $p\\in C\\subseteq O$ となる $C\\in\\mathcal C$ がある。']
$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）、$p\in X$ とし、$C_{\mathrm{CP}}(X)$ は `[L-0188]` の定義（単一 CP 開近傍基を持つ点の全体）による。$\mathcal C=\bigcup_{n\in\mathbb N}\mathcal C_n\subseteq\tau$（各 $\mathcal C_n$ は開集合からなる単一の CP 族。空族を許す）が「$p\in O\in\tau$ ならば、ある $C\in\mathcal C$ で $p\in C\subseteq O$」を満たすとする。このとき $p\in C_{\mathrm{CP}}(X)$ である。すなわち、$p$ は開集合からなる単一の CP 開近傍基を持つ。
（$\mathcal C$ の元が全て $p$ を含むことは仮定しない。）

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

