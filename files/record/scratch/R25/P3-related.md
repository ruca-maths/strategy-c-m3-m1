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

## L-0283 [非形式検証済み/未着手] deps=['L-0005', 'L-0047', 'L-0151', 'L-0184', 'L-0188', 'L-0269', 'L-0282'] 証明: ledger/proofs/L-0283.md
仮定: ['$Z=C_k(\\mathbb P,\\mathbb R)$ はコンパクト開位相を持つ。', '(1) では $F\\neq\\emptyset$ で、各 $p\\in F$ である $r_p$ について $(S_p)$ が成り立つ。', '(2) では $F_{\\alpha,\\beta}\\neq\\emptyset$ である。', '(3) では $S$ は空でない閉集合で、異なる連結成分の点の距離が $d>0$ 以上である。']
$\mathbb P=\mathbb N^{\mathbb N}$、$Z:=C_k(\mathbb P,\mathbb R)$（コンパクト開位相、`[L-0047]`）とし、$Z$ の部分集合には部分空間位相を入れる。$A_H(\cdot)$、$K_H(\cdot)$、$C_{\mathrm{CP}}(\cdot)$ は `[L-0188]` の定義による。$F\subseteq Z$、$p\in F$、$r\in(0,\infty]$ に対し、条件 $(S_p)$（パラメータ $r$）を次で定める：全ての $f\in F$、コンパクト集合 $M\subseteq\mathbb P$、$U\cap M=\emptyset$ である clopen 集合 $U\subseteq\mathbb P$（空を許す）、$\varepsilon>0$、有限集合 $Q\subseteq\mathbb P$ に対し、(i) $U$ 上 $g=p$、(ii) $M$ 上 $|g-f|<\varepsilon$、(iii) $\mathbb P$ 上 $|g-p|\le|f-p|$、(iv) $q\in Q$、$0<|f(q)-p(q)|<r$ ならば $|g(q)-p(q)|<|f(q)-p(q)|$、を満たす $g\in F$ が存在する。このとき次が成り立つ。
(1) $F\subseteq Z$ が空でなく、各 $p\in F$ に対しある $r_p\in(0,\infty]$ で $(S_p)$（パラメータ $r_p$）が成り立つならば、`Proj.IsM1(F)`。
(2) $\alpha,\beta:\mathbb P\to[-\infty,\infty]$ を任意の関数（連続性は仮定しない）とし、$F_{\alpha,\beta}:=\{f\in Z:\forall x\in\mathbb P,\ \alpha(x)\le f(x)\le\beta(x)\}$ とおく。$F_{\alpha,\beta}\neq\emptyset$ ならば、$F_{\alpha,\beta}$ は $Z$ の閉集合で、`Proj.IsM1`$(F_{\alpha,\beta})$ が成り立つ。$\alpha\equiv0$、$\beta\equiv1$ の場合として、$F_{[0,1]}:=\{f\in Z:\forall x,\ 0\le f(x)\le1\}$ は $M_1$ 空間である。
(3) $S\subseteq\mathbb R$ を空でない閉集合とし、ある $d>0$ があって、$S$ の異なる連結成分に属する 2 点の距離は常に $d$ 以上であるとする。このとき $\{f\in Z:f(\mathbb P)\subseteq S\}$ は $Z$ の空でない閉集合で、$M_1$ 空間である。
(4) $F\subseteq Z$ を任意の部分集合とする。$K_H(F)\cap\operatorname{int}_Z(F)=\emptyset$ であり、$p\in K_H(F)$ ならば、どの $r\in(0,\infty]$ についても $(S_p)$ は成り立たない。したがって、$F$ が $Z$ の閉集合で $\operatorname{cl}_F(K_H(F))=F$ を満たすならば、$F$ は $Z$ で疎（$\operatorname{int}_Z(F)=\emptyset$）である。
（$K_H(F)\neq\emptyset$ となる $F\subseteq Z$ が存在するかどうかは主張しない。）

## L-0271 [非形式検証済み/未着手] deps=['L-0002', 'L-0178', 'L-0179', 'L-0188', 'L-0189', 'L-0192', 'L-0205', 'L-0270'] 証明: ledger/proofs/L-0271.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\\emptyset$ を許す）、$F\\subseteq X$ は $K_H(X)\\subseteq F$ を満たす閉集合である。', '(3) ではさらに、部分空間 $(F,\\tau_F)$ が $M_1$ 空間である。']
空間 $Z$ に対し、$A_H(Z)$、$K_H(Z)=Z\setminus A_H(Z)$、$C_{\mathrm{CP}}(Z)$ は `[L-0188]` の定義、残余核 $R_Z(Z)$ は `[L-0179]`・`[L-0189]` の定義による。$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）、$F\subseteq X$ を $K_H(X)\subseteq F$ を満たす閉集合とする（疎閉性、非空性、$F$ の開基についての仮定はない）。$F$ には部分空間位相 $\tau_F$ を入れる。このとき次が成り立つ。
(1) $A_H(F)\subseteq A_H(X)$。同値に $K_H(X)\subseteq K_H(F)$。
(2) $C_{\mathrm{CP}}(F)\subseteq C_{\mathrm{CP}}(X)$。
(3) `Proj.IsM1(F)` ならば `Proj.IsM1(X)` であり、$R_X(X)=\emptyset$ である。

## X-0098 行き止まり
`[L-0268]` の CP 族 $\{W_b:b\in\mathbb B\}$ の跡 $\{W_b\cap F:b\in\mathbb B\}$ は、$C_k(\mathbb P,\mathbb R)$ の全ての閉部分空間 $F$ で CP である。
反例/理由: $b_k:=0^k{}^\frown1^\omega$、$\varepsilon_k:=2^{-k-1}$ とし、$h_k$ を、$\bigcup_{i<k}[0^i{}^\frown1]$ 上で $1+\varepsilon_k$、その他で $1-\varepsilon_k$ と定める。$F:=\{\mathbf 1\}\cup\{h_k:k\in\mathbb N\}$（収束列とその極限。コンパクトなので閉）では、$h_k\in W_{b_k}$、$i<k$ なら $h_k\notin W_{b_i}$、$\mathbf 1\notin W_{b_i}$ である。各 $W_{b_i}\cap F$ は $\mathbf 1$ を含まない有限集合だが、$\mathbf 1$ は $\bigcup_i(W_{b_i}\cap F)$ の閉包に属する。

## X-0099 行き止まり
$C_k(\mathbb P,\mathbb R)$ の閉部分空間 $F_{[0,1]}=\{f:\forall x\in\mathbb P,\ 0\le f(x)\le1\}$ は $M_1$ 空間でない（`¬Proj.IsM1`）。
反例/理由: 主張の否定に証明がある。$F_{[0,1]}$ は全ての点 $p$ で条件 $(S_p)$（$r=\infty$、$g=p+(1-\eta)(f-p)\mathbf 1_{\mathbb P\setminus U}$）を満たすので、全ての点が単一 CP 開近傍基を持ち、$M_1$ 空間である。同じ議論で、空でない $\{f:\alpha\le f\le\beta\}$（$\alpha,\beta:\mathbb P\to[-\infty,\infty]$ は任意の関数）は全て $M_1$ である。

