# 草稿 R57-P1
## 結果の分類
部分結果

## 目標（明示形）と SPEC との関係
**標的（Ψ_𝔖）。** 位相空間は Type 0。$\mathfrak S$ は、clopen 集合からなる開基を持つ距離空間 $Z$ への連続単射 $f:Y\to Z$ が存在する $M_3$ 空間 $Y$（SPEC §2.6）の全体。$\mathrm{Iso}(Y):=\{y:\{y\}\in\tau_Y\}$。
$$\forall Y\in\mathfrak S,\quad \operatorname{cl}_Y\mathrm{Iso}(Y)=Y\implies \mathrm{Proj.IsM1}(Y).$$
[L-0281](1) より、各 $Y$ で結論は $K_H(Y)=\emptyset$ と同値。[L-0410](2)・[L-0400](2)（非形式検証済み）により、Ψ_𝔖 は主定理 (P) と同値。

**本草稿の結果は標的より弱い（部分結果）。** 示したのは次の 3 点で、どれも標的そのものではない。
1. [D-L2]・[D-L4]：$M_3$ 空間 $Y$ の点 $p$ が、(a) 単調な $\omega^\omega$ 近傍基を持ち、(b) $A_H(Y)$ の可算部分集合の閉包に入り、(c) $p$ のまわりで $K_H(Y)$ の点を分ける可算族がある、ならば $p\in A_H(Y)$（局所判定。[L-0529](1) と Wang 型の被覆議論の組合せ）。
2. [D-L5]：可分な $Y\in\mathfrak S$ で $\mathrm{Iso}(Y)$ が稠密、かつ全ての非孤立点が単調な $\omega^\omega$ 近傍基を持つなら、$Y$ は $M_1$。
3. [D-L6]：$M_1$ 空間 $X_{nw}\in\mathfrak S$（[L-0622]、Iso 稠密）に、単調な $\omega^\omega$ 近傍基を持たない点がある。したがって 2 の仮定は、Iso 稠密な $\mathfrak S$ の $M_1$ 空間でも成り立たないことがあり、2 を Ψ_𝔖 の証明に延ばすには $\omega^\omega$ の構造を別のものに替える必要がある（停止箇所の記録）。

## 概略（5〜10行）
- $A:=A_H(Y)$ は [L-0529](1) により「$\operatorname{cl}B\setminus A$ がちょうど 1 点になる $B\subseteq A$ はない」（性質 (\*)）を満たす [D-L1]。
- 「安全な集合」＝閉包が $A$ に入る集合。$p\in\operatorname{cl}B$ となる安全な $B$ が 1 つあれば $p\in A$。
- Wang の被覆議論（[文献: J. Wang 2026, Zenodo preprint, Thm 2.1][要確認：本人は原論文を読んでいない。手順の出典は Q-0047 の要約で、根拠には引かない]）を、(\*) を持つ任意の集合 $A$ について、局所化した形で自分で証明し直す [D-L2]。分離族は $\operatorname{cl}G\setminus A$ の点を分ければよい。
- 条件 (iii) は、$p$ が $A$ の可算部分集合の閉包に入れば自動で成り立つ [D-L3]。
- $A=A_H(Y)$ に適用して局所判定 [D-L4]、可分な $Y\in\mathfrak S$ で大域版 [D-L5] を得る。
- 逆向きに、[D-L2] を WAP でない $X_{nw}$ に適用すると、$X_{nw}$ のある点は単調 $\omega^\omega$ 近傍基を持たない [D-L6]。この路線の限界を示す。

## 補題と証明

**記号（全補題共通）。** $\mathbb N=\{0,1,2,\dots\}$、$\omega^\omega:=\mathbb N^{\mathbb N}$（関数 $\alpha:\mathbb N\to\mathbb N$ 全体）。$\alpha\le\beta$ は全ての $j$ で $\alpha(j)\le\beta(j)$。$(\beta\vee\gamma)(j):=\max(\beta(j),\gamma(j))$。$n\in\mathbb N$ に対し $[\alpha]_n:=\{\beta\in\omega^\omega:\ \forall j<n,\ \beta(j)\le\alpha(j)\}$（$[\alpha]_0=\omega^\omega$）。$\alpha^{n\to k}$ は $\alpha$ の第 $n$ 座標だけを $k$ に替えた関数。$\mathbf 0$ は定数 $0$ の関数。

点 $p$ の **単調 $\omega^\omega$ 近傍基** とは、族 $(N_\alpha)_{\alpha\in\omega^\omega}$ で、全ての $N_\alpha$ が $p$ の近傍（$p\in\operatorname{int}N_\alpha$）、(i) $\alpha\le\beta\Rightarrow N_\beta\subseteq N_\alpha$、(ii) $p$ の任意の開近傍 $O$ がある $N_\alpha$ を含む、を満たすものをいう。

部分集合 $D\subseteq Y$ の点を **分ける族** とは、部分集合の列 $(U_i)_{i\in\mathbb N}$ で、相異なる任意の $x,y\in D$ に対し $x\in\operatorname{int}U_i$ かつ $y\in\operatorname{int}(Y\setminus U_i)$ となる $i$ があるものをいう（順序対 $(x,y)$ ごとに $i$ が存在する）。

集合 $A\subseteq Y$ が **性質 (\*)** を持つとは、$\operatorname{cl}B\setminus A$ がちょうど 1 点からなる $B\subseteq A$ が存在しないことをいう。

### D-L1
- 主張: $Y$ を Type 0 の $M_3$ 空間（$Y=\emptyset$ を許す）とする。$A:=A_H(Y)$ は性質 (\*) を持つ。
- 依存: [L-0529](1)
- 証明:
  1. $B\subseteq A$ で $\operatorname{cl}B\setminus A=\{q\}$ となるものがあると仮定する。$q\notin A$ なので $q\in K_H(Y)$。
  2. $E:=\operatorname{cl}B\cap A$ とおく。$E\subseteq A$。
  3. $B\subseteq A$ かつ $B\subseteq\operatorname{cl}B$ より $B\subseteq E$。また $E\subseteq\operatorname{cl}B$。よって $\operatorname{cl}B\subseteq\operatorname{cl}E\subseteq\operatorname{cl}B$、すなわち $\operatorname{cl}E=\operatorname{cl}B$。
  4. $\operatorname{cl}B=(\operatorname{cl}B\cap A)\cup(\operatorname{cl}B\setminus A)=E\cup\{q\}$。よって $q\in\operatorname{cl}E=E\cup\{q\}$、とくに $q\in\operatorname{cl}E\subseteq E\cup\{q\}$。
  5. これは [L-0529](1)「全ての $p\in K_H(Y)$ と全ての $E\subseteq A_H(Y)$ について $\neg(p\in\operatorname{cl}E\subseteq E\cup\{p\})$」に反する。∎

### D-L2（局所化した被覆定理。$A$ は (\*) を持つ任意の集合）
- 主張: $(Y,\tau)$ を $T_1$ 空間、$A\subseteq Y$ を性質 (\*) を持つ集合、$G\subseteq Y$ を部分集合、$p\in Y$ とする。次を仮定する。
  - (S) $\operatorname{cl}G\setminus A$ の点を分ける族 $(U_i)_{i\in\mathbb N}$ がある。
  - (N) 族 $(N_\alpha)_{\alpha\in\omega^\omega}$ で、全ての $N_\alpha\subseteq G$、(i) $\alpha\le\beta\Rightarrow N_\beta\subseteq N_\alpha$、(ii) $p$ の任意の開近傍 $O$ がある $N_\alpha$ を含む、(iii) 全ての $\alpha\in\omega^\omega$ に対し、$n\in\mathbb N$ と $h\in A$ で、全ての $\beta\in[\alpha]_n$ について $h\in N_\beta$ となるものがある、を満たすもの。

  このとき $p\in A$。
- 依存: なし（選択公理と従属選択だけ）
- 証明:
  1. （用語）$B\subseteq Y$ が **安全** とは、$B\subseteq G$ かつ $\operatorname{cl}B\subseteq A$ であることをいう。安全な集合の部分集合は安全である（$B'\subseteq B$ なら $B'\subseteq G$、$\operatorname{cl}B'\subseteq\operatorname{cl}B\subseteq A$）。
  2. （S1：貼り合わせ）安全な $B_0,B_1,B_2,\dots$ が、各 $i$ について「全ての $m>i$ で $B_m\subseteq U_i$」または「全ての $m>i$ で $B_m\cap U_i=\emptyset$」を満たすとする。このとき $S:=\bigcup_mB_m$ は安全である。
     - 2a. $S\subseteq G$ は明らか（各 $B_m\subseteq G$）。$S\subseteq A$（各 $B_m\subseteq\operatorname{cl}B_m\subseteq A$）。
     - 2b. $H:=\operatorname{cl}S\setminus A$ とおき、$H\ne\emptyset$ と仮定する。性質 (\*)（$B:=S\subseteq A$）より $H$ は 1 点ではないので、相異なる $x,y\in H$ がある。$S\subseteq G$ より $H\subseteq\operatorname{cl}G\setminus A$。
     - 2c. (S) より $x\in\operatorname{int}U_i$、$y\in\operatorname{int}(Y\setminus U_i)$ となる $i$ がある。
     - 2d. $F_i:=\operatorname{cl}(B_0\cup\dots\cup B_i)=\operatorname{cl}B_0\cup\dots\cup\operatorname{cl}B_i\subseteq A$（有限和の閉包は閉包の和）。$x,y\notin A$ なので $x,y\notin F_i$。
     - 2e. $T_i:=\bigcup_{m>i}B_m$ とおくと $S=(B_0\cup\dots\cup B_i)\cup T_i$、$\operatorname{cl}S=F_i\cup\operatorname{cl}T_i$。2d より $x,y\in\operatorname{cl}T_i$。
     - 2f. 前者の場合（全ての $m>i$ で $B_m\subseteq U_i$）：$T_i\subseteq U_i$ なので $T_i\cap\operatorname{int}(Y\setminus U_i)=\emptyset$。$\operatorname{int}(Y\setminus U_i)$ は $y$ の開近傍なので $y\notin\operatorname{cl}T_i$。2e に反する。
     - 2g. 後者の場合（全ての $m>i$ で $B_m\cap U_i=\emptyset$）：$T_i\cap\operatorname{int}U_i=\emptyset$ なので $x\notin\operatorname{cl}T_i$。2e に反する。
     - 2h. 2 つの場合は仮定により網羅的。よって $H=\emptyset$、すなわち $\operatorname{cl}S\subseteq A$。2a と合わせて $S$ は安全。
  3. （定義）$S\subseteq Y$、$\alpha\in\omega^\omega$、$n\in\mathbb N$ に対し、$(\alpha,n)$ が **$S$-豊富** とは、全ての $k\in\mathbb N$ に対し、安全な $B\subseteq S$ で、$\beta(n)\le k$ を満たす全ての $\beta\in[\alpha]_n$ について $B\cap N_\beta\ne\emptyset$ となるものがあることをいう。$(\alpha,n)$ が **覆われる** とは、安全な $B$ で、全ての $\beta\in[\alpha]_n$ について $B\cap N_\beta\neq\emptyset$ となるものがあることをいう。
  4. （S3：二分）$(\alpha,n)$ が $S$-豊富なら、任意の $V\subseteq Y$ について、$(\alpha,n)$ は $(S\cap V)$-豊富か $(S\setminus V)$-豊富である。
     - 4a. どちらでもないとする。$(S\cap V)$-豊富でないので、ある $k$ があって、全ての安全な $B'\subseteq S\cap V$ に対し、$\beta\in[\alpha]_n$、$\beta(n)\le k$、$B'\cap N_\beta=\emptyset$ となる $\beta$ がある。同様に $S\setminus V$ について $l$ がある。
     - 4b. $m:=\max(k,l)$。$S$-豊富性より、安全な $B\subseteq S$ で、$\gamma\in[\alpha]_n$、$\gamma(n)\le m$ の全てで $B\cap N_\gamma\ne\emptyset$ となるものがある。
     - 4c. $B\cap V\subseteq S\cap V$ と $B\setminus V\subseteq S\setminus V$ は安全（手順 1）。4a より $\beta,\gamma\in[\alpha]_n$ で $\beta(n)\le k$、$\gamma(n)\le l$、$(B\cap V)\cap N_\beta=\emptyset$、$(B\setminus V)\cap N_\gamma=\emptyset$ となるものがある。
     - 4d. $\delta:=\beta\vee\gamma$。$j<n$ で $\delta(j)=\max(\beta(j),\gamma(j))\le\alpha(j)$ なので $\delta\in[\alpha]_n$。$\delta(n)\le\max(k,l)=m$。4b より $z\in B\cap N_\delta$ がある。
     - 4e. $\beta\le\delta$、$\gamma\le\delta$ と (i) より $N_\delta\subseteq N_\beta$、$N_\delta\subseteq N_\gamma$。$z\in V$ なら $z\in(B\cap V)\cap N_\beta$、$z\notin V$ なら $z\in(B\setminus V)\cap N_\gamma$。どちらも 4c に反する。∎(4)
  5. （S4）全ての $k\in\mathbb N$ で $(\alpha^{n\to k},n+1)$ が覆われるなら、$(\alpha,n)$ は覆われる。
     - 5a. $[\alpha^{n\to k}]_{n+1}=\{\beta:\forall j<n,\ \beta(j)\le\alpha(j),\ \beta(n)\le k\}=\{\beta\in[\alpha]_n:\beta(n)\le k\}$。覆う安全な集合は $G$ に含まれる（手順 1 の定義）ので、仮定は「$(\alpha,n)$ は $G$-豊富」と同じである。
     - 5b. $S_0:=G$ とし、$S_i$ が $(\alpha,n)$ を豊富にするとき、手順 4 を $V:=U_i$ に使って、$S_{i+1}:=S_i\cap U_i$ または $S_{i+1}:=S_i\setminus U_i$ を、$(\alpha,n)$ が $S_{i+1}$-豊富になるように選ぶ。全ての $i$ で $(\alpha,n)$ は $S_i$-豊富、$S_0\supseteq S_1\supseteq\cdots$。
     - 5c. 各 $i$ で、$S_i$-豊富性を $k:=i$ に使い、安全な $B_i\subseteq S_i$ で、$\beta\in[\alpha]_n$、$\beta(n)\le i$ の全てで $B_i\cap N_\beta\ne\emptyset$ となるものを選ぶ。
     - 5d. $m>i$ なら $B_m\subseteq S_m\subseteq S_{i+1}$（$m\ge i+1$ と減少性）。$S_{i+1}\subseteq U_i$ または $S_{i+1}\cap U_i=\emptyset$ なので、手順 2 の仮定が満たされ、$B:=\bigcup_iB_i$ は安全。
     - 5e. 任意の $\beta\in[\alpha]_n$ について、$i:=\beta(n)$ とすると 5c より $B_i\cap N_\beta\ne\emptyset$、よって $B\cap N_\beta\ne\emptyset$。$(\alpha,n)$ は覆われる。∎(5)
  6. （S5）$p\notin A$ なら $(\mathbf 0,0)$ は覆われない。覆われるとすると、安全な $B$ が全ての $\beta\in[\mathbf 0]_0=\omega^\omega$ で $N_\beta$ と交わる。(ii) より $p$ の任意の開近傍はある $N_\beta$ を含むので $B$ と交わり、$p\in\operatorname{cl}B\subseteq A$。矛盾。
  7. （S6）$p\notin A$ と仮定する。$\alpha_0:=\mathbf 0$。手順 6 より $(\alpha_0,0)$ は覆われない。$(\alpha_n,n)$ が覆われないとき、手順 5 の対偶より $(\alpha_n^{n\to k},n+1)$ が覆われない $k$ があるので、その 1 つを $k_n$ とし $\alpha_{n+1}:=\alpha_n^{n\to k_n}$ とおく（従属選択）。全ての $n$ で $(\alpha_n,n)$ は覆われない。
  8. $n$ についての帰納法で、全ての $j<n$ で $\alpha_n(j)=k_j$。（$n=0$ は空。$\alpha_{n+1}$ は $\alpha_n$ の第 $n$ 座標を $k_n$ に替えただけなので、$j<n$ では $\alpha_{n+1}(j)=\alpha_n(j)=k_j$、$j=n$ では $k_n$。）
  9. $\alpha(j):=k_j$ とおく。手順 8 より全ての $n$ で $[\alpha]_n=[\alpha_n]_n$（どちらも「$j<n$ で $\beta(j)\le k_j$」）。
  10. (iii) を $\alpha$ に使い、$n$ と $h\in A$ で、全ての $\beta\in[\alpha]_n$ について $h\in N_\beta$ となるものをとる。$h\in N_\beta\subseteq G$。$Y$ は $T_1$ なので $\operatorname{cl}\{h\}=\{h\}\subseteq A$。よって $\{h\}$ は安全で、全ての $\beta\in[\alpha_n]_n$ について $N_\beta$ と交わる。$(\alpha_n,n)$ は覆われ、手順 7 に反する。
  11. よって $p\in A$。∎

（注：手順 10 で $[\alpha]_n$ が空でないことは使わない。$(\mathbf 0,0)$ の段でも $[\mathbf 0]_0=\omega^\omega\ne\emptyset$。$Y=\emptyset$ では $p$ がないので主張は空に真。）

### D-L3（条件 (iii) の十分条件）
- 主張: $Y$ を位相空間、$p\in Y$、$A\subseteq Y$ とし、族 $(N_\alpha)_{\alpha\in\omega^\omega}$ が (i) を満たし、全ての $N_\alpha$ が $p$ の近傍であるとする。可算集合 $C\subseteq A$ で $p\in\operatorname{cl}C$ となるものがあれば、(iii)（全ての $\alpha$ に $n$ と $h\in A$ があって、全ての $\beta\in[\alpha]_n$ で $h\in N_\beta$）が成り立ち、しかも $h\in C$ にとれる。
- 依存: なし
- 証明:
  1. $p\in\operatorname{cl}C$ より $C\ne\emptyset$。全射 $m\mapsto x_m$（$\mathbb N\to C$）をとる（$C$ は可算で空でない）。
  2. ある $\alpha$ で (iii)（$h\in C$ の形）が成り立たないとする。すると全ての $m$ について、$n:=m$、$h:=x_m$ に対して $x_m\notin N_{\beta_m}$ となる $\beta_m\in[\alpha]_m$ がある。各 $m$ で 1 つ選ぶ。
  3. $\gamma(i):=\max\{\alpha(i),\beta_0(i),\dots,\beta_i(i)\}$ とおく。
  4. 全ての $m,i$ で $\beta_m(i)\le\gamma(i)$：$m\le i$ なら定義から。$m>i$ なら $\beta_m\in[\alpha]_m$ と $i<m$ より $\beta_m(i)\le\alpha(i)\le\gamma(i)$。よって全ての $m$ で $\beta_m\le\gamma$。
  5. (i) より $N_\gamma\subseteq N_{\beta_m}$ なので、全ての $m$ で $x_m\notin N_\gamma$、すなわち $N_\gamma\cap C=\emptyset$。
  6. $N_\gamma$ は $p$ の近傍なので、$p\in\operatorname{int}N_\gamma$ は $C$ と交わらない開集合で、$p\in\operatorname{cl}C$ に反する。∎

### D-L4（$A_H$ の局所判定）
- 主張: $Y$ を Type 0 の $M_3$ 空間、$p\in Y$ とする。次の (a)(b)(c) を満たす $p$ の近傍 $G$ があれば $p\in A_H(Y)$。
  - (a) $\operatorname{cl}G\cap K_H(Y)$ の点を分ける族 $(U_i)_{i\in\mathbb N}$ がある。
  - (b) $p$ は単調 $\omega^\omega$ 近傍基 $(N'_\alpha)$ を持つ。
  - (c) 可算集合 $C\subseteq A_H(Y)$ で $p\in\operatorname{cl}C$ となるものがある。

  とくに (a) を $G=Y$ で満たす $Y$（$K_H(Y)$ の点を分ける可算族を持つ $Y$）では、$K_H(Y)$ のどの点も「(b) かつ (c)」を満たさない。
- 依存: [D-L1]、[D-L2]、[D-L3]、[標準: $M_3$ 空間は $T_1$（SPEC §2.6 の定義の一部）]
- 証明:
  1. $A:=A_H(Y)$。[D-L1] より $A$ は性質 (\*) を持つ。$\operatorname{cl}G\setminus A=\operatorname{cl}G\cap K_H(Y)$ なので (a) は [D-L2] の (S)。
  2. $N_\alpha:=N'_\alpha\cap\operatorname{int}G$ とおく。$\operatorname{int}G$ は $p$ の開近傍なので、$N_\alpha$ は $p$ の近傍で $N_\alpha\subseteq G$。(i) は $N'_\alpha$ から遺伝する。(ii)：$p$ の開近傍 $O$ に対し、$O\cap\operatorname{int}G$ は $p$ の開近傍なので $N'_\alpha\subseteq O\cap\operatorname{int}G$ となる $\alpha$ があり、$N_\alpha=N'_\alpha\subseteq O$。
  3. (c) と [D-L3]（$N_\alpha$ に適用）より (iii) が成り立つ。
  4. $Y$ は $T_1$。[D-L2] より $p\in A$。
  5. 「とくに」：$G:=Y$ は $p$ の近傍であり (a) を満たすので、(b)(c) を満たす $p$ は 1–4 より $A_H(Y)$ に属し、$K_H(Y)$ に属さない。∎

### D-L5（可分な場合の大域版）
- 主張: $Y\in\mathfrak S$ が可分（可算な稠密部分集合を持つ）で、$\mathrm{Iso}(Y)$ が $Y$ で稠密、かつ全ての $p\in Y\setminus\mathrm{Iso}(Y)$ が単調 $\omega^\omega$ 近傍基を持つならば、$Y$ は $M_1$ 空間（`Proj.IsM1`）である。
- 依存: [D-L4]、[L-0376](1)、[L-0281](1)、[標準: 可分距離空間は第二可算]
- 証明:
  1. （$\mathrm{Iso}(Y)$ は可算）$D$ を可算稠密集合とする。$i\in\mathrm{Iso}(Y)$ なら $\{i\}$ は空でない開集合なので $D$ と交わり、$i\in D$。よって $\mathrm{Iso}(Y)\subseteq D$ は可算。
  2. （$\mathrm{Iso}(Y)\subseteq A_H(Y)$）[L-0376](1) の $\alpha=0$（$A_0=I=\mathrm{Iso}(Y)$）より。
  3. （点を分ける可算族）$f:Y\to Z$ を連続単射、$Z$ を clopen 開基を持つ距離空間とする。$f(Y)$ は可分（連続像）で距離空間の部分空間なので第二可算。その可算開基を $(V_j)_{j\in\mathbb N}$ とする。$\{C\cap f(Y):C\text{ は }Z\text{ の clopen}\}$ は $f(Y)$ の相対 clopen 集合からなる開基である。$V_j\subseteq D\subseteq V_{j'}$ となる相対 clopen 集合 $D$ がある対 $(j,j')$ ごとに、そのような $D$ を 1 つ選び $D_{j,j'}$ とする（可算個）。
  4. $x\ne y$（$x,y\in Y$）とする。$f(x)\ne f(y)$。$Z$ は $T_1$ なので $Z\setminus\{f(y)\}$ は $f(x)$ の開近傍で、clopen $C$ で $f(x)\in C\subseteq Z\setminus\{f(y)\}$ となるものがある。$f(x)\in V_{j'}\subseteq C\cap f(Y)$ となる $j'$、相対 clopen $D'$ で $f(x)\in D'\subseteq V_{j'}$ となるもの、$f(x)\in V_j\subseteq D'$ となる $j$ を順にとる。対 $(j,j')$ には $D_{j,j'}$ が選ばれており、$f(x)\in V_j\subseteq D_{j,j'}\subseteq V_{j'}\subseteq C\not\ni f(y)$。
  5. $U:=f^{-1}(D_{j,j'})$ は $Y$ で clopen（$f:Y\to f(Y)$ は連続）。$x\in U=\operatorname{int}U$、$y\in Y\setminus U=\operatorname{int}(Y\setminus U)$。よって $\{f^{-1}(D_{j,j'})\}$ を一列に並べた族（可算。空なら $Y$ は 1 点以下で分けるべき対がない）は $Y$ の点を分け、とくに $\operatorname{cl}Y\cap K_H(Y)$ の点を分ける。
  6. $p\in Y\setminus\mathrm{Iso}(Y)$ を任意にとる。$G:=Y$、(a) は手順 5、(b) は仮定、(c) は $C:=\mathrm{Iso}(Y)$（手順 1 で可算、手順 2 で $\subseteq A_H(Y)$、稠密なので $p\in\operatorname{cl}C$）。[D-L4] より $p\in A_H(Y)$。
  7. 手順 2・6 より $A_H(Y)=Y$、$K_H(Y)=\emptyset$。[L-0281](1) より $Y$ は $M_1$。∎

### D-L6（$\omega^\omega$ の仮定は $M_1$ の例でも破れる）
- 主張: [L-0622] の空間 $X_{nw}$ について、次が成り立つ。(1) $X_{nw}\in\mathfrak S$、$\mathrm{Iso}(X_{nw})$ は稠密、$X_{nw}$ は $M_1$。(2) $X_{nw}$ のある点（$\mathbb Q\times\{0\}$ の点）は単調 $\omega^\omega$ 近傍基を持たない。とくに [D-L5] の「全ての非孤立点が単調 $\omega^\omega$ 近傍基を持つ」は、Iso 稠密な $\mathfrak S$ の $M_1$ 空間で成り立たないことがある。
- 依存: [L-0622](1)(2)(3)(4)、[D-L2]、[D-L3]、[標準: $\{0,1\}^{\mathbb N}$ は距離 $d(s,t)=2^{-\min\{m:s(m)\ne t(m)\}}$（$s\ne t$）で距離空間であり、筒集合が clopen 開基をなす]
- 証明:
  1. （(1)）[L-0622](2) より $X_{nw}$ は $M_3$ かつ $M_0$（clopen 集合からなる開基を持つ）かつ $M_1$。[L-0622](3) より $\mathrm{Iso}(X_{nw})=\mathbb Q\times\{1\}$ は稠密。[L-0622](1) より可算無限なので、相異なる点の順序対全体は可算無限で、$(\pi_m)_{m\in\mathbb N}$ と並べられる。$\pi_m=(x,y)$ について、$X_{nw}\setminus\{y\}$（$T_1$ より開）に含まれ $x$ を含む clopen 基本元 $C_m$ を選ぶ。$g(z)(m):=1$（$z\in C_m$）、$0$（それ以外）で $g:X_{nw}\to\{0,1\}^{\mathbb N}$ を定める。各座標は clopen 集合の指示関数なので連続、したがって $g$ は連続（積位相）。$x\ne y$ なら $(x,y)=\pi_m$ となる $m$ で $g(x)(m)=1\ne0=g(y)(m)$、よって単射。よって $X_{nw}\in\mathfrak S$。
  2. （分ける族）$X_{nw}$ は正則 $T_1$（[L-0622](2) の $M_3$ から SPEC §3 A3）。各順序対 $\pi_m=(x,y)$ について、開集合 $U_m$ で $x\in U_m$、$y\notin\operatorname{cl}U_m$ となるものを選ぶ。$x\in U_m=\operatorname{int}U_m$、$y\in X_{nw}\setminus\operatorname{cl}U_m\subseteq\operatorname{int}(X_{nw}\setminus U_m)$。よって $(U_m)$ は $X_{nw}$ の全点を分ける。
  3. （(\*) を持つ閉でない集合）[L-0622](4) より $X_{nw}$ は WAP でない。すなわち閉でない $A\subseteq X_{nw}$ で、全ての $q\in\operatorname{cl}A\setminus A$ と全ての $F\subseteq A$ について $\operatorname{cl}F\ne F\cup\{q\}$ となるものがある。この $A$ は性質 (\*) を持つ：$B\subseteq A$ で $\operatorname{cl}B\setminus A=\{q\}$ なら、$F:=\operatorname{cl}B\cap A\subseteq A$ は $B\subseteq F\subseteq\operatorname{cl}B$ より $\operatorname{cl}F=\operatorname{cl}B=F\cup\{q\}$、かつ $q\in\operatorname{cl}B\setminus A\subseteq\operatorname{cl}A\setminus A$ となり、$A$ の選び方に反する。
  4. $A$ は閉でないので $p\in\operatorname{cl}A\setminus A$ がある。$p$ が単調 $\omega^\omega$ 近傍基 $(N_\alpha)$ を持つと仮定する。$G:=X_{nw}$ とすると (S) は手順 2、(N) の (i)(ii) は仮定、$N_\alpha\subseteq G$ は自明、(iii) は [D-L3] を $C:=A$（$X_{nw}$ が可算なので可算、$p\in\operatorname{cl}A$）に使って得る。$X_{nw}$ は $T_1$。[D-L2] より $p\in A$ となり矛盾。よって $p$ は単調 $\omega^\omega$ 近傍基を持たない。
  5. $p$ が $\mathbb Q\times\{1\}$ の点なら $\{p\}$ は開で、$p\in\operatorname{cl}A$ から $p\in A$ となり矛盾。よって $p\in\mathbb Q\times\{0\}$。∎

## 目標の証明（または反例）
標的 Ψ_𝔖 は証明できなかった。反例も見つけていない。得られたのは上の部分結果である。

- **Ψ_𝔖 の部分結果**：[D-L5] は、Ψ_𝔖 を「$Y$ が可分で、全ての非孤立点が単調 $\omega^\omega$ 近傍基を持つ」という追加の仮定の下で示す。これは元の主張とは別の、より弱い主張である。
- **反例の必要条件**：[D-L4] より、Ψ_𝔖 の反例 $Y$（Iso 稠密、$K_H(Y)\neq\emptyset$）では、$K_H(Y)$ の点を分ける可算族を持つ近傍 $G$ を持つ全ての点 $p\in K_H(Y)$ が、「単調 $\omega^\omega$ 近傍基を持ち、$A_H(Y)$ の可算部分集合の閉包に入る」を満たさない。[L-0559](3a)（$A_H(L)=\emptyset$ の $L$ は第一可算の点を持たない）とは、対象の空間（$L$ でなく $Y$ 自身）と条件（第一可算より弱い $\omega^\omega$ 近傍基）が異なる。
- **主定理の新しい還元にはならない**：[D-L6] が示すとおり、[D-L5] の仮定は Iso 稠密な $\mathfrak S$ の $M_1$ 空間 $X_{nw}$ でも破れるので、[D-L5] から Ψ_𝔖 へ進む還元ではない。

**既存の行き止まりとの違い。** 停止箇所は「Wang 型の被覆議論（S3〜S6）が $\omega^\omega$ の座標構造と可算分離族を必要とし、$X_{nw}$ の $\mathbb Q\times\{0\}$ のある点では $\omega^\omega$ の構造がない」ことである。
- [X-0148]・[X-0149]（δ の反復）と同じ空間 $X_{nw}$ で止まるが、方法が異なる。[D-L2] の手順 5 で作る安全な集合 $\bigcup_iB_i$ は豊富性による選択で得られ、δ の 1 段（$\operatorname{cl}E\subseteq E\cup\{p\}$）の形ではない。[D-L6] の「$\omega^\omega$ 近傍基を持たない点がある」は [X-0148] にも [L-0622] にも書かれていない事実である。
- [X-0111]・[X-0127]（言い換え）とは違い、[D-L5] は追加の仮定つきで実際に $K_H=\emptyset$ を導く。
- [X-0173]・[X-0249]・[X-0260]〜[X-0263] とは扱う対象（閉 $M_1$ 片、境界脱出、膨張族）が重ならない。

## 行き詰まった箇所（あれば）
1. **$\omega^\omega$ の座標構造の置き換え。** [D-L2] の S3（手順 4）は「有限個の座標の上界 $[\alpha]_n$」と「2 つの添字の上限 $\beta\vee\gamma$ がまた同じ錐に入る」ことを、S6（手順 7〜10）は「座標ごとに値を固定していく対角線の極限 $\alpha$ が存在する」ことを使う。[D-L6] より、$X_{nw}$ の $\mathbb Q\times\{0\}$ のある点の近傍フィルターはこの構造を持たない。必要だが示せなかった主張：
   > (Q1) Iso 稠密な $M_3$ 空間 $Y$ の各点 $p$ の近傍フィルターについて、$\omega^\omega$ に代わる添字集合 $\mathcal D$ と「錐」の族で、S3（二分で豊富性が片方に残る）と S6（錐の減少列に、(iii) 型の点を含む極限がある）の両方が成り立つものが、層化から構成できる。

   $X_{nw}$ では、$p$ の近傍 $W(U,N)$（$U$ は開区間、$N$ は $\mathbb Q$ の疎集合）の添字 $N$ が疎集合のイデアルを動く。このイデアルで S3・S6 の類似が成り立つかは調べていない。
2. **分離族の可算性。** [D-L2] の (S) は可算族を要求し、S3 は 2 分割しか扱わない。無限個の片からなる clopen 分割 $\mathcal P$ で S3 を行うと、各片 $P$ が失敗する値 $k_P$ に上界がなく、失敗の証人 $\beta_P$ の上限が $n$ より後の座標で有限にならないことがある（上限をとる段 4d が使えない）。また、$p$ のどの近傍 $G$ でも $|K_H(Y)\cap\operatorname{cl}G|>2^{\aleph_0}$ となる点 $p$ では、[D-L4] の (a) は成り立たない（下の括弧内の理由）。そのような点が反例に現れるかどうかは分からず、大きい $Y\in\mathfrak S$ への適用は未解決。必要だが示せなかった主張：
   > (Q2) 全ての $Y\in\mathfrak S$ と全ての $p\in Y$ に、$\operatorname{cl}G\cap K_H(Y)$ の点を分ける可算族を持つ近傍 $G$ がある。

   （$\operatorname{cl}G\cap K_H(Y)$ が $2^{\aleph_0}$ 個より多い点を含むと、可算族による分離は像 $\{0,1\}^{\mathbb N}$ への単射を与えるので成り立たない。）
3. **(iii) の可算性。** [D-L3] は $p$ が $A_H(Y)$ の可算部分集合の閉包に入ることを使う。Iso 稠密でも、$p$ が $\mathrm{Iso}(Y)$ の可算部分集合の閉包に入るとは限らない（可算タイト性は仮定していない）。

## 探索の記録（短く）
1. **同値性の確認（notes-12 の 1）**：標的は [L-0410](2)・[L-0400](2) で主定理と同値。台帳から直ちに出る言い換えは [L-0281](1)（$K_H=\emptyset$）と [L-0411]（殻ごとの CP 族）で、どちらも決着を与えない。
2. **clopen 減少列による S1 の置き換え**：[L-0306](2) の clopen 列 $C_n\downarrow\{p\}$ を使い、安全な $B_n\subseteq C_n$ の和が安全になることは示せる（$\operatorname{cl}S\setminus A\subseteq\{p\}$ と (\*)）。しかしこれは [L-0529](1)（δ で閉じている）の言い換えで、$p$ に集積する安全な $B_n$ を $C_n\setminus C_{n+1}$ に見つける問題がそのまま残る。S3 の二分で $V:=C_m$ をとると外側 $S\setminus C_m$ が豊富な側に選ばれることがあり、$p$ 以外の 2 点を分けられないので捨てた。
3. **無限 clopen 分割での S3**：行き詰まった箇所 2 の理由で捨てた。
4. **Q1（ブリーフィングの小さな問い 1）**：$Y\in\mathfrak S$ が点を分ける clopen 分割の可算列を持つことは、$Y$ から $\kappa^{\mathbb N}$（$\kappa$ は離散）への連続単射の存在と同値であることまでは分かる（各分割を座標にとる）。$Z$ が ind $=0$ だが Ind $\ne0$ の距離空間の場合にこれが成り立つかは判定できなかった。
5. 計算実験は行っていない（無限の位相的対象で、有限の検算に落ちる段がなかった）。

## 形式化メモ
- [D-L2] は分離公理を $T_1$ しか使わない純粋な組合せ論的議論で、形式化に向く。必要なもの：`ℕ → ℕ` 上の各点順序（`Pi.le_def`）、`max` による上限、従属選択（`Nat.rec` で `α_n` を定義し、`Classical.choose` で `k_n` を選ぶ）、有限和の閉包（`closure_union`、`Set.Finite` 上の和には `Set.Finite.closure_biUnion` 系）。宣言名は検索していないので、使う前に確かめること。
- S4 の再帰（`S_i` と `B_i` を同時に選ぶ）は、豊富性を `Prop` にした部分型上の再帰として書くのがよい。
- [D-L3] は `γ i := max (α i) (Finset.sup (Finset.range (i+1)) (fun m => β m i))` の形で書ける。
- [D-L5] の「可分距離空間は第二可算」は Mathlib の `TopologicalSpace.SeparableSpace` と距離空間から `SecondCountableTopology` を出すインスタンスで得られるはず（宣言名は未確認）。
- [D-L6] は [L-0622] の形式化（未着手）に依存する。
