# C-R39-06 の依存主張文（検証用）

## L-0005 (非形式検証済み)
任意の位相空間 $(X, \tau)$ が $M_3$ 空間であり、$Y \subseteq X$ が任意の部分集合であるとき、部分空間 $(Y, \tau_Y)$（ここで $\tau_Y := \{U \cap Y : U \in \tau\}$）も $M_3$ 空間である。

## L-0100 (非形式検証済み)
任意の距離空間 $(X, d)$（台集合 $X$ は空集合でもよい）は `problem/SPEC.md` §2.6 の意味で $M_3$ 空間（`Proj.IsM3(X)`）である。

## L-0441 (非形式検証済み)
位相空間は `Type 0` とする。添字付き族 $\{A_i\}_{i\in I}$ が CP とは、全ての $J\subseteq I$ で $\operatorname{cl}\bigcup_JA_i=\bigcup_J\operatorname{cl}A_i$ となること（集合族では任意の部分族で同じ等式）。空間 $Z$ が (E) を持つとは、$Z$ の全ての閉集合 $H$ が CP 外開基（開集合の CP 族で、全ての元が $H$ を含み、$H$ を含む任意の開集合がある元を含むもの）を持つことをいう。局所閉とは閉集合と開集合の共通部分のこと。$X$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、空を許す）とする。
$X=\bigcup_{k\in\mathbb N}S_k$ で、各 $S_k$ は $X$ の局所閉集合（空を許す）、部分空間として (E) を持つとする。このとき (i) $X$ の閉集合の任意の添字付き CP 族 $\{D_i\}_{i\in I}$ と開集合 $W_i\supseteq D_i$ に対し、正則閉集合の添字付き CP 族 $\{C_i\}_{i\in I}$ で $D_i\subseteq\operatorname{int}C_i$、$C_i\subseteq W_i$ となるものがある。(ii) $X$ は (E) を持つ。(iii) $X$ は $M_1$ 空間（`Proj.IsM1`）である。
さらに次が成り立つ。(iv) $X$ が高々可算個の局所閉な $M_1$ 部分空間で覆われるならば、$X$ は $M_1$ である。(v) $F\subseteq X$ が閉集合で、部分空間 $F$ と $X\setminus F$ がともに $M_1$ ならば、$X$ は $M_1$ である。(vi) $Y$ を $M_1$ 空間、$V\subseteq Y$ を開集合、$Z:=\operatorname{cl}_YV$ とする。部分空間 $Z\setminus V$ が $M_1$ ならば、部分空間 $Z$ は $M_1$ である。

## L-0453 (非形式検証済み)
$(Y_1, \tau_1), (Y_2, \tau_2) \in \mathrm{Type\ 0}$ がともに $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、空集合を許す）であるならば、直積位相 $\tau_{\mathrm{prod}}$ を備えた直積空間 $Y_1 \times Y_2$ も $M_3$ 空間（`Proj.IsM3`）である。

## C-R39-05 (同一ラウンド候補)
$(Y_1, \tau_1), (M, \tau_M) \in \mathrm{Type\ 0}$ とし、`Proj.IsM3(Y_1)`、$Y_1$ は Fréchet–Urysohn 空間（任意の $B \subseteq Y_1$ と $a \in \operatorname{cl}_{Y_1}(B)$ に対し $Y_1$ で $a$ に収束する $B$ の点列が存在する）、かつ $M$ は第一可算な $M_3$ 空間または距離化可能空間とする。直積空間 $Y_1 \times M$ の任意の部分空間 $X \subseteq Y_1 \times M$（直積位相からの部分空間位相、$X = \emptyset$ を許す）について、次が成り立つ：(a) `Proj.IsM3(X)` であり、$X$ は性質 (P)（`[L-0370]` の定義）を持つ。(b) $Y \subseteq Y_1 \times M$ が孤立点の全体が稠密な部分空間（部分空間位相、$Y = \emptyset$ を許す）であるならば、`Proj.IsM3(Y)`、$K_H(Y) = \emptyset$（`[L-0188]` の定義）、かつ `Proj.IsM1(Y)` である。(c) `Proj.IsM1(X)` であり、かつ $X$ の全ての閉集合は $X$ で CP 外開基（開集合の CP 族で、全ての元がその閉集合を含み、その閉集合を含む任意の開集合がある元を含むもの）を持つ。
