# 草稿 R36-P3

## 結果の分類
部分結果

- 最終の標的（$E$ が型 𝔅 かの決定）：**未達**。
- P3-M（Lašnev 空間の高々可算積に埋め込めない）：**未達**。有限個の場合だけ示した（D-L5）。
- 2 つの主張の関係：Lašnev 空間は型 𝔅 である（D-L2）。したがって「$E$ は型 𝔅 でない」なら P3-M が成り立つ。

## 目標（明示形）と SPEC との関係
$\mathbb N=\{0,1,2,\dots\}$、$\mathbb P=\mathbb N^{\mathbb N}$、$E=C_k(\mathbb P,\mathbb R)$。
- $F_\sigma$-距離化可能：部分空間として距離化可能な閉集合（空を許す）の可算和である。分離公理は仮定しない。
- 型 𝔅：高々可算個の $F_\sigma$-距離化可能空間の積に位相埋め込みできる。
- Lašnev 空間：距離化可能空間 $M$ から、連続な閉写像 $f$ が全射であるような空間。
- P3-M：Lašnev 空間の列 $(Y_i)$ をどう取っても、$E$ は $\prod_iY_i$ に埋め込めない。

SPEC の主張（全ての $M_3$ 空間は $M_1$）との関係：どちらの標的も反例そのものではない。[L-0423](1) により、反例は型 𝔅 の外にしかない。D-L2 と合わせると、Lašnev 空間の高々可算積の中にも反例はない（系）。

## 概略
1. Lašnev 空間では、ファイバーがコンパクトでない点の集合は σ-閉離散になる（D-L1。文献の定理だが、ここで証明する）。
2. 粗い距離化可能位相 $\sigma$ を作る。各閉離散層 $D_n$ の点でだけ元の位相を残した位相 $\tau_n$ は $F_\sigma$-距離化可能で、対角写像が埋め込みになる（D-L2）。
3. $F_\sigma$-距離化可能でない Lašnev 空間がある（D-L3）。
4. $E\cong E^{\mathbb N}$ を可算個の閉集合で覆うと、どれかが $E$ のコピー（スライス）を含む（D-L4）。
5. これを使うと、$E$ は「有限個の Lašnev 空間（より広く、下の類 $\mathcal C$）× 第一可算空間」に埋め込めない（D-L5）。

## 補題と証明

記号（D-L1〜D-L3）：$f:M\to Y$ は連続な閉全射、$d$ は $M$ の距離、$F_y=f^{-1}(y)$。開集合 $U\subseteq M$ に対し $f^\#U:=\{y:F_y\subseteq U\}=Y\setminus f(M\setminus U)$ とおく。これは開集合である。

標準事実：$Y$ は $T_1$、パラコンパクト Hausdorff [標準: Michael の定理（パラコンパクト空間の閉連続像）]、完全正規である（開集合 $G$ について $f^{-1}G=\bigcup C_k$（閉）なら $G=\bigcup f(C_k)$）。$Y$ は Fréchet–Urysohn である：$p\in\operatorname{cl}A$ なら、$f(\operatorname{cl}f^{-1}A)$ は $A$ を含む閉集合なので、ある $x\in F_p\cap\operatorname{cl}f^{-1}A$ があり、$x$ に収束する点列の像が $p$ に収束する。

### D-L1
- 主張: $D':=\{y\in Y:F_y \text{ はコンパクトでない}\}$ は、可算個の閉離散集合の和である。また $y\notin D'$ なら、$\{f^\#B(F_y,1/k)\}_{k\ge1}$ は $y$ の近傍基である（$B(A,r)$ は $A$ の開 $r$ 近傍）。
- 依存: なし（[文献: Lašnev 1965][要確認] の分解定理の証明をここで与える）
- 証明:
  1. 後半。$y\in N$（開）なら $F_y\subseteq f^{-1}N$。$F_y$ はコンパクトなので、ある $k$ で $B(F_y,1/k)\subseteq f^{-1}N$。よって $y\in f^\#B(F_y,1/k)\subseteq N$。
  2. （準備）相異なる $y_j$ と $x_j\in F_{y_j}$ があり、$\{x_j\}$ が $M$ で閉離散なら、$(y_j)$ はどの点 $p$ にも収束しない。$x_j$ の部分集合は全て閉なので、$f$ により $\{y_j\}$ の部分集合も全て閉である。$\{y_j:y_j\ne p\}$ は閉で $p$ を含まないので、収束しない。
  3. （準備）$A\subseteq Y$ の相異なる点の列がどれも収束しないなら、$A$ は閉離散である。そうでなければ $p\in\operatorname{cl}(B\setminus\{p\})$ となる $B\subseteq A$ があり、Fréchet 性と $T_1$ 性から、相異なる点の列で $p$ に収束するものが取れる。
  4. $E_k:=\{y:F_y \text{ は、互いに距離 } 1/k \text{ 以上の点を無限個含む}\}$。相異なる $y_j\in E_k$ をとる。$x_j\in F_{y_j}$ を、$i<j$ の全ての $x_i$ から距離 $1/(2k)$ 以上になるように帰納的に選べる（各 $x_i$ の $1/(2k)$ 近傍は、分離点の高々 1 個しか含まない）。$\{x_j\}$ は閉離散なので、2 と 3 より $E_k$ は閉離散。
  5. $T:=\{y:F_y \text{ は全有界だがコンパクトでない}\}$。距離空間がコンパクトでないのは、全有界でないか、全有界で完備でないときなので、$D'=\bigcup_kE_k\cup T$。
  6. $\hat M$ を $M$ の完備化とし、$y\in T$ に $K_y:=\operatorname{cl}_{\hat M}F_y$（コンパクト）を対応させる。$K_y\cap M=F_y$ なので $y\mapsto K_y$ は単射。$\Phi:=\{K_y:y\in T\}$ に Hausdorff 距離 $d_H$ を入れる。
  7. $\Phi$ は $d_H$ で離散である。相異なる $y_j\ne y$（全て $T$ の点）で $K_{y_j}\to K_y$ とする。$F_y$ はコンパクトでないので、$p\in K_y\setminus M$ がある。$q\in F_y$ もとる。$x_j,x'_j\in F_{y_j}$ で $x_j\to p$、$x'_j\to q$ となるものがある。$\{x_j\}$ は $M$ で閉離散なので、2 より $(y_j)$ は収束しない。一方 $x'_j\to q$ と連続性より $y_j\to y$。矛盾。
  8. $\Phi_n:=\{K\in\Phi:\forall K'\in\Phi\setminus\{K\},\ d_H(K,K')\ge1/n\}$、$T_n:=\{y\in T:K_y\in\Phi_n\}$（$n\ge1$）とおくと、7 より $T=\bigcup_nT_n$。
  9. $T_n$ は閉離散である。相異なる $y_j\in T_n$ が $p$ に収束するとする。$\bigcup_jF_{y_j}$ は全有界である：その中の点列が 1 つのファイバーに無限回入れば、そのファイバーの全有界性から Cauchy 部分列が出る。そうでなければ、相異なるファイバーから点をとる部分列がある。それが $M$ で収束部分列を持たなければ閉離散になり、2 に反する。よって $\operatorname{cl}_{\hat M}\bigcup_jF_{y_j}$ はコンパクトで、全ての $K_{y_j}$ を含む。コンパクト距離空間の超空間はコンパクトなので、$(K_{y_j})$ は Cauchy 部分列を持つ。これは $d_H\ge1/n$ に反する。3 より $T_n$ は閉離散。∎

### D-L2
- 主張: どの Lašnev 空間 $Y$（任意の濃度、空を含む）も、可算個の $F_\sigma$-距離化可能空間の積に位相埋め込みできる。
- 依存: [D-L1]
- 証明:
  1. D-L1 と、閉離散集合の部分集合が閉離散であることから、$D'=\bigsqcup_{n\ge1}D_n$（互いに素、各 $D_n$ は閉離散、空を許す）と書ける。$D_0:=\emptyset$、$X:=Y\setminus D'$、$F_n:=f^{-1}D_n$（閉）とする。
  2. $n\ge0$、$y\notin D_n$ に対し、$r_n(w):=\min(1,d(w,F_n)/2)$（$d(w,\emptyset)=\infty$）、$G^n_y:=f^\#\big(\bigcup_{w\in F_y}B(w,r_n(w))\big)$ とおく。$r_n>0$ が $F_y$ 上で成り立つので、$G^n_y$ は $y$ の開近傍である。
  3. 各 $m\ge1$ で、$Y$ の族正規性より、$y\in W_y$（$y\in D_m$）となる離散な開集合族 $\{W_y\}$ をとる。$m\ne n$、$y\in D_m$ に対し、連続な $h^n_y:Y\to[0,1]$ で、$(h^n_y)^{-1}(1)=\{y\}$、$W_y\cap G^n_y$ の外で $0$ となるものをとる（Urysohn 関数と、零点集合がちょうど $\{y\}$ である関数（完全正規性）を組み合わせる）。
  4. $J(S)$ を、添字集合 $S$ の距離ハリネズミとする（距離化可能）。$\Phi_{m,n}:Y\to J(D_m)$（$m\ge1$、$n\ge0$、$m\ne n$）を、$h^n_y(z)>0$ なら $(y,h^n_y(z))$、どの $y$ でもそうでなければ中心、と定める。$\{W_y\}$ が離散なので連続。
  5. $X$ は距離化可能である。$f|:f^{-1}X\to X$ は閉写像でファイバーがコンパクトだからである [標準: 距離化可能空間の完全像は距離化可能（Hanai–Morita–Stone）]。$X$ の σ-離散開基 $\bigcup_i\mathcal B_i$ をとる。
  6. $\Omega_i$ を、「$\mathcal B_i$ の高々 1 個の元と交わる開近傍を持つ点」の全体とする。開集合で $X\subseteq\Omega_i$。$\{\operatorname{cl}_{\Omega_i}B:B\in\mathcal B_i\}$ は $\Omega_i$ で離散である。$\Omega_i$ はパラコンパクトなので、$\Omega_i$ で離散な開拡大 $\{O_B\}$ がある。
  7. $k\ge1$ に対し $U_{B,k}:=f^\#\big(\bigcup_{b\in B}\bigcup_{w\in F_b}B(w,1/k)\big)$ とおく。これは $B$ を含む開集合である。$\lambda:Y\to[0,1]$ を余零集合が $\Omega_i$ の関数、$g_B:\Omega_i\to[0,1]$ を余零集合が $O_B\cap U_{B,k}$ の関数とする。$\Psi_{i,k}:Y\to J(\mathcal B_i)$ を、$z\in O_B\cap U_{B,k}$ なら $(B,\min(g_B(z),\lambda(z)))$、それ以外は中心、と定める。$\Omega_i$ 上では離散性から連続、$\Omega_i$ の外では $\lambda\to0$ から連続。
  8. $\Psi_{i,k}$ たちは、$x\in X$ の近傍基を与える。$x\in N$（開）とする。$B(F_x,2/k)\subseteq f^{-1}N$ となる $k$ をとる。$x\in B\subseteq X\cap f^\#B(F_x,1/k)$ となる $B\in\mathcal B_i$ がある。このとき $b\in B$ なら $F_b\subseteq B(F_x,1/k)$ なので $U_{B,k}\subseteq N$。また $x\in B\subseteq O_B\cap U_{B,k}=\Psi_{i,k}^{-1}(\{(B,t):t>0\})\subseteq N$。
  9. $\lambda_n:Y\to[0,1]$（$n\ge0$）を零点集合が $D_n$ の関数とする。$\sigma$ を、$\lambda_n$、$\Phi_{m,n}$、$\Psi_{i,k}$（可算個）の始位相とする。$\sigma$ は元の位相 $\tau$ より粗い。$D_n$ は $\sigma$-閉。これらの写像は点を分離する（$y\in D_m$ なら $\Phi_{m,0}$ が値 $(y,1)$ で $y$ を他の全点と分ける。$X$ の 2 点は 8 と $T_1$ 性）。よって $(Y,\sigma)$ は距離化可能。
  10. 全ての $n\ge1$ と $y\notin D_n$ に対し、$y\in H\subseteq G^n_y$ となる $\sigma$-開集合 $H=:H^n_y$ がある。$y\in D_m$（$m\ne n$）なら $H=\{h^n_y>0\}$（$\Phi_{m,n}$ の 1 本の脚の引き戻し）。$y\in X$ なら、$F_y$ のコンパクト性より $G^n_y$ は $y$ の近傍なので、8 による。
  11. $\tau_n:=\{O\in\tau:O\setminus D_n\in\sigma\}$（$n\ge1$）。$D_n$ が $\sigma$-閉なので、これは位相で、$\sigma\subseteq\tau_n\subseteq\tau$。$W_n:=(Y,\tau_n)$。
  12. $W_n$ は $F_\sigma$-距離化可能。$D_n$ は $\tau_n$-閉。各 $d\in D_n$ について $\{h^0_d>0\}$ は $\sigma$-開で $W_d$ に含まれるので、$D_n$ は離散部分空間。$C_{n,k}:=\{\lambda_n\ge1/k\}$ は $\sigma$-閉なので $\tau_n$-閉で、$O\in\tau_n$ に対し $O\cap C_{n,k}=(O\setminus D_n)\cap C_{n,k}$ だから、その上の位相は $\sigma$ の部分位相で、距離化可能。$Y=D_n\cup\bigcup_kC_{n,k}$。
  13. （要の段）$N$ が開で $D_n\subseteq N$ なら、$D_n\subseteq O\subseteq N$ となる $O\in\tau_n$ がある。
     - $x\in F_n$ ごとに $B(x,\varepsilon_x)\subseteq f^{-1}N$（$0<\varepsilon_x\le1$）をとり、$O_0:=\bigcup_{x\in F_n}B(x,\varepsilon_x/3)$、$V:=f^\#O_0$ とおく。$D_n\subseteq V\subseteq N$。
     - $y\in V\setminus D_n$ なら $G^n_y\subseteq N$。$z\in G^n_y$、$w'\in F_z$ とする。$d(w',w)<r_n(w)$ となる $w\in F_y$ があり、$F_y\subseteq O_0$ なので $d(w,x)<\varepsilon_x/3$ となる $x\in F_n$ がある。$r_n(w)\le d(w,x)/2<\varepsilon_x/6$ より $d(w',x)<\varepsilon_x/2$。よって $w'\in f^{-1}N$、$z\in N$。
     - $O:=V\cup\bigcup_{y\in V\setminus D_n}H^n_y$ とおく。$O\in\tau$、$D_n\subseteq O\subseteq N$。$V\setminus D_n\subseteq\bigcup H^n_y$ なので $O\setminus D_n=(\bigcup H^n_y)\setminus D_n\in\sigma$。
  14. $d\in D_n$ と開近傍 $N$ に対し、$N^*:=N\cup\bigcup_{d'\in D_n\setminus\{d\}}W_{d'}$ は $D_n$ を含む開集合。13 の $O$（$N^*$ に対するもの）と $P:=\{h^0_d>0\}\subseteq W_d$ をとると、$d\in O\cap P\in\tau_n$ で、$O\cap P\subseteq N^*\cap W_d\subseteq N$。
  15. 対角写像 $e:Y\to(Y,\sigma)\times\prod_{n\ge1}W_n$ は連続な単射。$y\in D_n$ の近傍は第 $n$ 因子で（14）、$y\in X$ の近傍は第 1 の因子 $(Y,\sigma)$ で（8）取れるので、$e$ は埋め込みである。∎

**系（反例の範囲の制限）**：Lašnev 空間の高々可算積に埋め込める $M_3$ 空間は $M_1$ である。D-L2 より型 𝔅 なので（可算個の可算積は可算積）、[L-0423](1) による。

### D-L3
- 主張: $F_\sigma$-距離化可能でない可分な Lašnev 空間がある。
- 依存: なし
- 証明:
  1. $(0,1)^2$ に、互いに素な閉線分 $I_m$（長さ $<2^{-m}$、第 $m$ 番の可算基底開集合の内部の点を通る）を帰納的にとる（有限個の線分は疎なので可能）。$r_m$ を $I_m$ の端点、$M:=[0,1]^2\setminus\{r_m\}$、$F_m:=I_m\setminus\{r_m\}$ とする。$M$ は Polish、$F_m$ は $M$ の疎な閉集合で、コンパクトでない。
  2. $M$ を、$F_m$ たちと残りの点の 1 点集合に分割し、商写像を $q:M\to Y$ とする。$q$ は閉写像である。それには、開集合 $U\subseteq M$ に対し「$U$ に含まれる分割の元の和」が開であることを示せばよい。元 $G\subseteq U$ と $x\in G$ をとり、$B(x,\rho)\cap M\subseteq U$ となる $\rho$ をとる。$G\ne F_m$ かつ $2^{-m}\ge\rho/2$ である $I_m$ は有限個で、どれも $x$ を含まない。そこで $0<\delta\le\rho/2$ を、$B(x,\delta)$ がそれらと交わらないようにとる。$B(x,\delta)$ と交わる元は、$G$（$U$ に含まれる）、$U$ の中の 1 点集合、長さ $<\rho/2$ の $I_m$ に含まれる $F_m$（$B(x,\rho)\cap M$ に含まれる）のどれかなので、全て $U$ に含まれる。
  3. $Y_0:=q(M\setminus\bigcup F_m)$ は稠密で、$M\setminus\bigcup F_m$ と同相（飽和集合への閉写像の制限は閉写像で、単射）。$M\setminus\bigcup F_m=[0,1]^2\setminus\bigcup I_m$ は $[0,1]^2$ の稠密 $G_\delta$ なので、Baire である。稠密な Baire 部分空間を持つので $Y$ は Baire。
  4. $y_m:=q(F_m)$ は可算近傍基を持たない。持つとすると、飽和開集合 $W_k\supseteq F_m$ で $\{qW_k\}$ が近傍基になるものがある。$x_k\in F_m$ を $x_k\to r_m$ にとり、$z_k\in W_k\cap B(x_k,1/k)\setminus\bigcup_nF_n$ をとる。$\{z_k\}$ は $M$ で閉（極限 $r_m\notin M$）かつ飽和なので、$q(M\setminus\{z_k\})$ は $y_m$ の開近傍で、どの $qW_k$ も含まない。矛盾。
  5. $\{y_m\}$ は $Y$ で稠密。$Y$ が $F_\sigma$-距離化可能なら、Baire 性より空でない距離化可能な開集合があり、ある $y_m$ を含むので 4 に反する。∎

### D-L4
- 主張: 空でない位相空間 $X_j$（$j\in\mathbb N$）の積 $\prod_jX_j$ が可算個の閉集合 $Z_k$ の和なら、ある $k$、$m\in\mathbb N$、$a\in\prod_{j<m}X_j$ があって $\{a\}\times\prod_{j\ge m}X_j\subseteq Z_k$。
- 依存: なし
- 証明:
  1. そうでないとする。$m_0=0$、$S_0$ を積全体とする。$S_k=\{a^{(k)}\}\times\prod_{j\ge m_k}X_j$ が得られたとする。
  2. $S_k\not\subseteq Z_k$ なので、$S_k\setminus Z_k$ は空でない相対開集合である。よって $m_{k+1}>m_k$ と空でない開集合 $O_j$（$m_k\le j<m_{k+1}$）で、$\{a^{(k)}\}\times\prod O_j\times\prod_{j\ge m_{k+1}}X_j\subseteq S_k\setminus Z_k$ となるものがある。$a_j\in O_j$ を選び、$S_{k+1}$ を定める。
  3. $a=(a_j)_{j\in\mathbb N}$ は全ての $S_k$ に属するので、どの $Z_k$ にも属さない。矛盾。∎

### D-L5
- 定義: 空間 $W$ が類 $\mathcal C$ に属するとは、閉集合 $C_n$（$n\in\mathbb N$）があって、各 $C_n$ は部分空間として第一可算で、$W\setminus\bigcup C_n$ の各点は $W$ で可算近傍基を持つことをいう。
- 主張: $r\in\mathbb N$、$W_1,\dots,W_r\in\mathcal C$、$B$ は第一可算とする。$E$ は $W_1\times\dots\times W_r\times B$ に埋め込めない。
- 依存: [D-L1], [D-L4], [L-0047](2)
- 証明:
  1. $E\cong E^{\mathbb N}$：同相 $\mathbb P\cong\mathbb N\times\mathbb P$ と、$\mathbb N\times\mathbb P$ のコンパクト集合が有限個の $\{n\}\times K_n$ の和に含まれることから、$C_k(\mathbb P)\cong C_k(\mathbb N\times\mathbb P)\cong E^{\mathbb N}$。
  2. $E$ のどの点も可算近傍基を持たない：[L-0047](2)（$\mathbf 0$）と、平行移動が同相であること。
  3. $r$ に関する帰納法（$B$ は任意の第一可算空間）。$r=0$ なら $E$ が第一可算になり、2 に反する。
  4. $r\ge1$ で、埋め込み $e$ があるとする。全ての $i$ で $\pi_i(e(x))\notin\bigcup_nC^i_n$ なら、$x$ は有限積の中で可算近傍基を持つので、2 より、そのような $x$ はない。よって $E=\bigcup_{i,n}(\pi_ie)^{-1}(C^i_n)$（可算個の閉集合）。
  5. 1 と D-L4 より、ある $(i,n)$ で $(\pi_ie)^{-1}(C^i_n)$ はスライス $E'\cong E^{\mathbb N}\cong E$ を含む。$e|_{E'}$ は、$E'$ を $\prod_{l\ne i}W_l\times(C^i_n\times B)$ に埋め込む。$C^i_n\times B$ は第一可算なので、帰納法の仮定に反する。∎

**類 $\mathcal C$ の例**：Lašnev 空間（D-L1。$C_n$ は閉離散、残りの点はファイバーがコンパクトで第一可算）、$F_\sigma$-距離化可能空間、第一可算空間、可算 $T_1$ 空間（$C_n$ は 1 点）。

## 目標の証明（または反例）
示せたこと：
- (a) 有限個の Lašnev 空間と第一可算空間（高々可算個の距離化可能空間の積を含む）の積に、$E$ は埋め込めない（D-L5）。
- (b) Lašnev 空間の高々可算積は型 𝔅（D-L2）。よって「$E$ は型 𝔅 でない ⇒ P3-M」。同値に、P3-M が偽なら $E$ は型 𝔅 である。
- (c) Lašnev 空間は $F_\sigma$-距離化可能とは限らない（D-L3）。ブリーフィングの小さな問いへの否定の答えである。
- (d) 系：Lašnev 空間の高々可算積の中の $M_3$ 空間は $M_1$。

示せていないこと：Lašnev 因子が可算無限個の場合の P3-M。最終の標的。

新規性は主張しない。D-L1 は Lašnev の分解定理である。D-L2 は、文献で「Lašnev 空間は μ-空間」に当たる結果が知られている可能性がある [要確認]（今回は文献を確かめていない。D-L2 は因子のパラコンパクト性を示していない）。台帳は一覧の grep の範囲で、同じ主張を見つけていない。

## 行き詰まった箇所（あれば）
必要だが示せなかった主張：**$(Y_i)_{i\in\mathbb N}$ が Lašnev 空間の列なら、$E$ は $\prod_{i\in\mathbb N}Y_i$ に埋め込めない。**

D-L5 の方法で止まった段：可算無限個でも、スライス上で 1 つの因子 $i_1$ が定数になるところまでは出る（D-L4 と連結性）。繰り返すと、入れ子のスライスと定数になる因子の列 $i_1,i_2,\dots$ が得られる。しかし、残る因子は可算無限個のままで、帰納法の量が減らない。入れ子の極限点は特殊値を持つ点で、可算近傍基がないことと両立するので、この方法では矛盾を出せなかった。

## 探索の記録（短く）
- Baire 部分空間で「第一可算な点がない」ことを探す方法：可算ネットワークを持つ正則空間の Baire 部分空間 $Z$ には、可算近傍基を持つ点が稠密にある（σ-離散な閉ネットワークの各元の境界を除いた点では、元の内部が $Z$ の近傍基になる）。よって、$E$ の Baire 部分空間の中の第一可算性からは、型 𝔅 への障害は得られない。$P_{\rm fan}^{\mathbb N}$ 型の証人が $F_\sigma$-距離化だけを妨げる理由もこれである。
- 収束列の構造の記述集合論的な複雑さ：Lašnev 空間（例えば $\mathbb Q\times[0,1]$ で $\mathbb Q\times\{0\}$ を潰した空間）でも、収束の判定にコンパクト性の条件が現れるので、この方向で差を示せなかった。
- 列型・Fréchet 性の差：Arens 空間 $S_2$ は「収束列 × 列の扇」に埋め込める（射影 2 つで直接確かめた）。非 Fréchet 性は積への埋め込みの障害にならない。
- 型 𝔅 の否定は、「$E$ は μ-空間でない」を含む（μ-空間は型 𝔅）。Q-0034 の二次情報では、こちらは未解決とされる（確信度は同依頼の記載で 0.55。証明の前提にはしていない）。

## 形式化メモ
- D-L4 は短く、そのまま形式化できる（`IsOpen` の積位相の基本開集合）。
- D-L5 は D-L4、$E\cong E^{\mathbb N}$、[L-0047] だけでよい。Lašnev の場合を使うときだけ D-L1 が要る。
- D-L2 は、Michael の定理、Hanai–Morita–Stone、距離化可能空間の σ-離散開基、族正規性、距離ハリネズミが必要で、基盤の確認が要る。13 段（要の段）は距離の不等式だけである。
- D-L1 は Hausdorff 距離の超空間（`TopologicalSpace.NonemptyCompacts` は定義があると記憶しているが、今回は検索していない）を使う。
