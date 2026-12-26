# 草稿 R32-P2

## 結果の分類
完全な証明（割り当てられた目標 (H84) について。主定理 $M_3\Rightarrow M_1$ の証明ではない）。

(H84) は文献で既知の定理（Mizokami 1984, Topology Appl. 17, Thm 4.5 と Cor. 4.7）である。証明の道筋は原論文を組み直したもので、定義（M-structure）と Thm 2.1 の着想は原論文による。0 次元化、完全像、逆極限、Lemma 4.1–4.4、Thm 3.15 は使わない。

## 目標（明示形）と SPEC との関係

**定理.** $X$（`Type 0`、空を許す）を $M_3$ 空間（SPEC §2.6）とする。高々可算集合 $J$ と位相空間の族 $\{W_j\}_{j\in J}$ があり、各 $W_j$ は距離化可能な閉部分空間の可算和（$W_j=\bigcup_{k\in\mathbb N}Z_{j,k}$、$Z_{j,k}=\emptyset$ を許す）で、$X$ は $\prod_{j\in J}W_j$ に位相埋め込みできるとする。このとき $X$ は $M_1$ 空間である。

- (H84)（$M_3$ かつ [L-0069] の $\mu$-空間なら $M_1$）はこの定理の特別な場合である。定理は $W_j$ のパラコンパクト性も分離公理も仮定しないので、(H84) より仮定が弱い。
- SPEC の肯定命題より弱い（埋め込みの仮定がある）。

## 概略
1. 有限個の座標と、$X$ 上の適当な連続距離 $e$ から、$\tau$ より粗い位相 $\sigma$ を作る。$\sigma$ は距離化可能な閉集合の可算和になる。$e$ は、$M_2$ の閉 $\sigma$-CP 準基 $\bigcup C_i$ が $\sigma$ でも閉 CP になるように選ぶ（D-L1, D-L2）。
2. $\sigma$ の層 $L_m$（距離空間）で、CP 族の和を含み、ある $\sigma$-離散な族で「原子的」になる開近傍を作る（D-L3）。
3. 層を下から順に処理し、準基の元で $\tau$-開性を保つ。これで相対版の M-structure が得られる（D-L4）。
4. 単調正規性だけで、M-structure から閉包保存な開近傍が得られる（D-L5、次元の仮定なし）。
5. 座標の個数 $N$ について和をとると $\sigma$-CP 開基になる。

## 原論文の段と台帳の対応表
「見つからない」は `ledger_view_R32.txt`（主張は途中で切れているものがある）を次の語で検索した範囲の意味である：M-structure, mosaic, 単調正規, 連続単射, 粗い, 逆極限, 両側, D4.2, 原子, 飽和。

| 原論文の段 | 内容 | 台帳 | 本草稿での扱い |
|---|---|---|---|
| Def. 1.1–1.2 | 両側 $\mathcal H$-保存、M-structure | 見つからない | D-L5 の仮定 (α)(β) として使う |
| Thm 2.1 | 単調正規+M-structure+$\dim 0$ ⇒ $M_0$ | 見つからない（単調正規性は [L-0013]） | D-L5（$\dim 0$ を除いた形） |
| Thm 2.6（部分空間）, Lemma 2.3–2.5（積） | $\mathcal M$ の遺伝性と可算積 | 見つからない | 使わない |
| Thm 2.7, $M_0$ の完全像 | 0 次元の完全原像 | 一部（[L-0287] は M-structure の保存がない。最後の段は [L-0061]+[L-0160](2)） | 使わない |
| Lemma 3.1 | 閉集合の開族の $X$ への拡張 | 近いもの [L-0270](2)（閉 CP 拡張。$\sigma$ での閉性は述べない） | D-L4 の中で直接作る |
| Lemma 3.2–3.9, Thm 3.15 | 層ごとの帰納 | 見つからない | D-L3, D-L4 |
| Lemma 4.1（Oka） | CP 閉族を保つ距離位相 | 見つからない（材料は [L-0050]） | D-L1 |
| Def. 4.2, Lemma 4.3, 4.4 | D4.2 性、replica、逆極限 | 見つからない | D-L2, D-L4 に置き換える |
| Thm 4.5, Cor. 4.7 | 結論 | 特別な場合のみ（[L-0264](2), [L-0362]） | 下の定理 |

## 補題と証明

記法。$\mathbb N=\{0,1,2,\dots\}$。添字付き族 $\{A_i\}_{i\in I}$ が CP とは、任意の $I'\subseteq I$ で $\mathrm{cl}\bigcup_{I'}A_i=\bigcup_{I'}\mathrm{cl}A_i$ となること。閉集合の族では、任意の部分族の和が閉であることと同じ。離散族、局所有限族は通常の意味。CP な閉集合族の有限個の和と、各元を固定した閉集合 $K$ で切った族 $\{D\cap K\}$ は、また CP である（部分族の和が、有限個の閉集合の和、または閉集合と $K$ の交わりになる）。

### D-L1
- 主張: $(X,\tau)$ を $M_3$ 空間、$C_i$（$i\in\mathbb N$）を閉集合の CP 族で、$\bigcup_iC_i$ が準基であるもの（$x\in O\in\tau$ なら、ある $i$ と $D\in C_i$ で $x\in\mathrm{int}D\subseteq D\subseteq O$）、$T_m$（$m\in\mathbb N$）を閉集合とする。このとき $X\times X$ 上で連続な距離 $e$ があって、(i) 各 $i$ と各 $\mathcal D\subseteq C_i$ で $\bigcup\mathcal D$ は $e$-閉、(ii) 各 $T_m$ は $e$-閉。
- 依存: [L-0050], [L-0025](b), [L-0013]
- 証明:
  1. [L-0050] を $\mathcal B=C_i$ に適用し、$\sigma$-離散閉被覆 $\mathcal F^*_i=\bigcup_k\mathcal F_{i,k}$（各 $\mathcal F_{i,k}$ は離散）と開集合 $V(F)\supseteq F$ を得る。$D\in C_i$ について、$F\cap D\ne\emptyset$ なら $F\subseteq D$、$F\cap D=\emptyset$ なら $V(F)\cap D=\emptyset$。
  2. [L-0025](b) により、各 $(i,k)$ で局所有限な開族 $\{O_F\}_{F\in\mathcal F_{i,k}}$ を $F\subseteq O_F$ にとる。$X$ は正規 [L-0013] なので、Urysohn の補題で連続な $f_F:X\to[0,1]$ を、$F$ 上 $1$、$V(F)\cap O_F$ の外で $0$ にとる。
  3. $e_{i,k}(x,y):=\min\{1,\sum_{F\in\mathcal F_{i,k}}|f_F(x)-f_F(y)|\}$。台が局所有限なので、和は局所的に有限和で、$e_{i,k}$ は連続な擬距離。
  4. $X$ は完全正規 [L-0013] なので、連続な $g_m:X\to[0,1]$ で零点集合が $T_m$ のものがある [標準: 完全正規空間の閉集合は零点集合]。
  5. $e$ を、可算個の連続擬距離 $e_{i,k}$ と $|g_m(x)-g_m(y)|$ に重み $2^{-n-1}$（$n$ は通し番号）を付けた和とする。一様収束するので $e$ は連続な擬距離。
  6. $e$ は距離。$x\ne y$ とする。$T_1$ より $X\setminus\{y\}$ は開なので、ある $i$ と $D\in C_i$ で $x\in\mathrm{int}D\subseteq D\subseteq X\setminus\{y\}$。$y\in F\in\mathcal F^*_i$ をとる。$y\notin D$ より $F\not\subseteq D$ なので $F\cap D=\emptyset$、よって $V(F)\cap D=\emptyset$。したがって $f_F(x)=0$、$f_F(y)=1$ で、$e(x,y)>0$。
  7. (i)。$S:=\bigcup\mathcal D$、$y\notin S$、$y\in F\in\mathcal F^*_i$、$F\in\mathcal F_{i,k}$ とする。各 $D\in\mathcal D$ で $y\notin D$ だから、6 と同じく $V(F)\cap D=\emptyset$。よって $f_F$ は $S$ 上 $0$。$e_{i,k}(y,z)<1$ なら $|f_F(y)-f_F(z)|<1$ なので $f_F(z)>0$、$z\notin S$。$e_{i,k}$ の球は $e$-開集合を含むので、$y$ に $S$ と交わらない $e$-近傍がある。
  8. (ii)。$g_m$ は $e$ について連続なので、$T_m=g_m^{-1}(0)$ は $e$-閉。∎

### D-L2
- 主張: 定理の仮定で $X\ne\emptyset$ とする。$J=\{1,2,\dots\}$ としてよい（1 点空間の因子を足しても埋め込みのまま）。$pr_j:X\to W_j$ を座標写像とする。閉集合からなる $\sigma$-CP 準基 $\bigcup_iC_i$ を固定する。このとき各 $N\ge1$ に対し、$X$ の位相 $\sigma\subseteq\tau$ と次のデータがある。
  (a) $\sigma$ は $pr_1,\dots,pr_N$ を連続にする。
  (b) $\sigma$-閉集合の増大列 $Y_m$（$Y_0=\emptyset$、$\bigcup_mY_m=X$）で、各 $L_m:=Y_m\setminus Y_{m-1}$（空を許す）が $\sigma$ の部分空間として距離化可能。
  (c) $\sigma$-開集合 $G_{m,i}\supseteq Y_m$（$i$ について減少、$G_{0,i}=\emptyset$）で $\bigcap_i\mathrm{cl}_\sigma G_{m,i}=Y_m$。
  (d) 各 $\mathcal D\subseteq C_i$ の和は $\sigma$-閉。
- 依存: D-L1, [L-0146]
- 証明:
  1. 準基 $\bigcup C_i$（各 $C_i$ は閉集合の CP 族）は [L-0146] による。
  2. $\kappa\in\mathbb N^N$ に対し $K_\kappa:=\bigcap_{j\le N}pr_j^{-1}(Z_{j,\kappa_j})$。$\tau$-閉で、全体で $X$ を覆う。可算個なので $K_1,K_2,\dots$ と並べ、$Y_m:=K_1\cup\dots\cup K_m$。
  3. D-L1 を $C_i$ と、閉集合 $T$ の列 $\{Y_m\}\cup\{K_m\}$ に適用して $e$ を得る。$\sigma$ を $pr_1,\dots,pr_N$ と恒等写像 $X\to(X,e)$ の始位相とする。$\sigma\subseteq\tau$ で、(a) と、(d)（$e$-閉なら $\sigma$-閉）が出る。$Y_m$ は $e$-閉なので $\sigma$-閉。
  4. (b)。$x\mapsto(pr_1x,\dots,pr_Nx,x)$ は $(X,\sigma)$ から $\prod_{j\le N}W_j\times(X,e)$ への埋め込みで、$K_\kappa$ を $\prod Z_{j,\kappa_j}\times(X,e)$ に写す。よって $(K_m,\sigma)$ は距離化可能で、$L_m=K_m\setminus Y_{m-1}\subseteq K_m$ も同様。
  5. (c)。$m\ge1$ で $g_m$ を零点集合 $Y_m$ の $e$-連続関数（例えば $e$-距離 $e(x,Y_m)$）とし、$G_{m,i}:=\{g_m<2^{-i}\}$。これは $\sigma$-開で、$\mathrm{cl}_\sigma G_{m,i}\subseteq\{g_m\le2^{-i}\}$。$Y_m=\emptyset$ のときは $G_{m,i}:=\emptyset$。∎

### D-L3
- 主張: $(L,d)$ を距離空間、$\mathcal C_r$（$r\in\mathbb N$）を $L$ の局所有限な閉被覆で各元の直径が $2^{-r}$ 以下のもの、$\mathfrak D$ を $L$ の閉集合の CP 族、$F_0\subseteq L$ を閉集合とする。$A\subseteq W$（$A$ 閉、$W$ 開）に対し、$z\in L\setminus W$ について $r_A(z):=\min\{r:2^{-r}<d(z,A)/4\}$（$d(z,\emptyset)=\infty$、このとき $r_A(z)=0$）、
  $$Q(A,W):=\bigcup_{z\in L\setminus W}\ \bigcup\{C\in\mathcal C_{r_A(z)}:z\in C\},\qquad U(A,W):=L\setminus Q(A,W).$$
  このとき (1) $U(A,W)$ は開で $A\subseteq U(A,W)\subseteq W$。(2) $L$ の $\sigma$-離散閉族を可算個合わせた族 $\mathcal H_L$（$\mathcal C_r$ と $\mathfrak D$ だけで決まり、$F_0$ によらない）があって、次が成り立つ。$\{(A_\alpha,W_\alpha)\}_{\alpha\in I}$ を、$A_\alpha=F_0\cup\bigcup\mathfrak D_\alpha$（$\mathfrak D_\alpha\subseteq\mathfrak D$）、$A_\alpha\subseteq W_\alpha$ である族とし、$U_\alpha:=U(A_\alpha,W_\alpha)$、$p\in L\setminus F_0$ とする。全ての $\alpha$ で $p\in U_\alpha$ なら、ある $H\in\mathcal H_L$ で $p\in H\subseteq\bigcap_\alpha U_\alpha$。全ての $\alpha$ で $p\notin U_\alpha$ なら、ある $H\in\mathcal H_L$ で $p\in H$、$H\cap\bigcup_\alpha U_\alpha=\emptyset$。
- 依存: [L-0050]
- 証明:
  1. $L\setminus W\subseteq Q$：$z$ は被覆 $\mathcal C_{r_A(z)}$ のある元に属する。$z\notin W$ なので $z\notin A$ で、$A$ は閉だから $d(z,A)>0$、$r_A(z)$ は定まる。よって $U\subseteq W$。
  2. $Q\cap A=\emptyset$：$x\in A\cap C$、$z\in C\in\mathcal C_{r_A(z)}$ なら $d(x,z)\le2^{-r_A(z)}<d(z,A)/4\le d(z,x)/4$ で矛盾。
  3. $Q$ は閉。$x\notin Q$ とする。
     (ア) $x\in A$：$B(x,\varepsilon)\subseteq W$ をとる。$y\in B(x,\varepsilon/2)\cap C$、$z\in C\in\mathcal C_{r_A(z)}$、$z\notin W$ とすると、$d(z,y)<d(z,A)/4\le d(z,x)/4\le(d(z,y)+\varepsilon/2)/4$ より $d(z,y)<\varepsilon/6$、$d(z,x)<\varepsilon$。$z\in W$ となり矛盾。
     (イ) $x\notin A$：$\delta:=d(x,A)>0$（$A=\emptyset$ なら $\delta=\infty$、$R:=0$）。$R$ を $2^{-R}<\delta/10$ となる最小数とする。$y\in B(x,\delta/2)\cap C$、$z\in C\in\mathcal C_{r_A(z)}$ なら、$d(z,A)\ge d(y,A)-d(y,z)>\delta/2-d(z,A)/4$ より $d(z,A)>2\delta/5$、よって $d(z,A)/4>\delta/10>2^{-R}$ で $r_A(z)\le R$。したがって $B(x,\delta/2)$ に交わる「使われる元」は $\bigcup_{r\le R}\mathcal C_r$ に属する。この族は局所有限で閉、使われる元は $x$ を含まない（$x\notin Q$）。よって $x$ に $Q$ と交わらない近傍がある。
     これで (1) が出る。
  4. $\mathcal H_L$ の定義。$R\in\mathbb N$ ごとに $\mathcal B_R:=\mathfrak D\cup\mathcal C_0\cup\dots\cup\mathcal C_R$ は閉 CP 族。距離空間は $M_3$（$U\ne L$ なら $S(U,n)=\{x:d(x,L\setminus U)>2^{-n}\}$、$S(L,n)=L$）なので、[L-0050] より $\sigma$-離散閉被覆 $\mathcal E_R$ で「$E\in\mathcal E_R$、$B\in\mathcal B_R$、$E\cap B\ne\emptyset$ ⇒ $E\subseteq B$」を満たすものがある。$\mathcal H_L:=\bigcup_R\mathcal E_R$。$p\in E\in\mathcal E_R$ なら、$p\in C\in\mathcal C_R$ があるので $E\subseteq C$、$\mathrm{diam}\,E\le2^{-R}$。
  5. (2)。$I':=\{\alpha:p\notin A_\alpha\}$。$\bigcup_{\alpha\in I'}A_\alpha$ は、$I'\ne\emptyset$ なら $F_0\cup\bigcup(\bigcup_{I'}\mathfrak D_\alpha)$ で閉であり、$p$ を含まない。$\delta$ をそこまでの距離（空なら $\infty$）、$R$ を 3(イ) のようにとる（$\delta=\infty$ なら $R=0$）。$H\in\mathcal E_R$ を $p\in H$ にとる。$\alpha\in I'$ では $d(p,A_\alpha)\ge\delta$。
  6. 全ての $\alpha$ で $p\in U_\alpha$ の場合。$\alpha\notin I'$：$p\in A_\alpha\setminus F_0$ なので、ある $D\in\mathfrak D_\alpha$ が $p$ を含み、$H\subseteq D\subseteq A_\alpha\subseteq U_\alpha$。$\alpha\in I'$：$q\in H\cap C$、$z\in C\in\mathcal C_{r_\alpha(z)}$、$z\notin W_\alpha$（$r_\alpha:=r_{A_\alpha}$）があると仮定する。$\delta<\infty$ なら $d(p,q)\le2^{-R}<\delta/10$ なので、3(イ) の計算（中心 $p$、$y=q$、$A=A_\alpha$、$d(p,A_\alpha)\ge\delta$）から $r_\alpha(z)\le R$。$\delta=\infty$ なら $A_\alpha=\emptyset$ で $r_\alpha(z)=0$。よって $C\in\mathcal B_R$ で、$H\cap C\ne\emptyset$ より $H\subseteq C$、$p\in C\subseteq Q(A_\alpha,W_\alpha)$ となり $p\in U_\alpha$ に反する。ゆえに $H\subseteq U_\alpha$。
  7. 全ての $\alpha$ で $p\notin U_\alpha$ の場合。$A_\alpha\subseteq U_\alpha$ より全ての $\alpha$ が $I'$ に属する。$p\in Q(A_\alpha,W_\alpha)$ なので $p\in C\in\mathcal C_{r_\alpha(z)}$、$z\in C\setminus W_\alpha$ がある。同じ計算（$y=p$）で $C\in\mathcal B_R$。$p\in H\cap C$ より $H\subseteq C\subseteq Q(A_\alpha,W_\alpha)$。（$I=\emptyset$ のときはどちらの結論も自明。）∎

### D-L4
- 主張: D-L2 のデータ（$N$ を固定）をとる。$X$ の中で離散な閉集合族の可算和 $\mathcal H=\bigcup_t\mathcal H_t$ があって、次が成り立つ。任意の $\sigma$-閉集合 $F$ と $\sigma$-開集合 $V\supseteq F$ に対し $\tau$-開集合 $P(F,V)$ を定めることができ、$F\subseteq P(F,V)\subseteq V$。さらに $F$ を固定した族 $\mathcal P(F):=\{P(F,V):V\}$ は、$X\setminus F$ の各点で次を満たす。$\mathcal P'\subseteq\mathcal P(F)$、$p\notin F$ とする。(α) $p\notin\bigcup\mathcal P'$ ならば、ある $H\in\mathcal H$ で $p\in H$、$H\cap\bigcup\mathcal P'=\emptyset$。(β) $p\in\bigcap\mathcal P'$ ならば、ある $H\in\mathcal H$ で $p\in H\subseteq\bigcap\mathcal P'$。
- 依存: D-L2, D-L3, [L-0025](a)
- 証明:
  1. 各 $m$ で $\sigma|L_m$ を与える距離 $d_m$ をとる。[L-0025](a)（距離空間は $M_3$）により、半径 $2^{-r-2}$ の球の被覆の局所有限開精密化をとり、閉包をとると、D-L3 の $\mathcal C_{m,r}$ が得られる。
  2. $\mathfrak D_m:=\{D\cap\mathrm{cl}_\sigma G_{j,i}\cap L_m:1\le j<m,\ i\in\mathbb N,\ D\in C_i\}$。これは $L_m$ の閉 CP 族である。閉性は D-L2(d)。CP 性：部分族と、その和に属さない $z\in L_m$ をとる。$j<m$ では $z\notin Y_j$ なので、$G_{j,i}$ の単調性と D-L2(c) から、ある $k$ で全ての $j<m$ に対し $z\notin\mathrm{cl}_\sigma G_{j,k}$。$i\ge k$ の元は $\bigcup_{j<m}\mathrm{cl}_\sigma G_{j,k}$ に含まれ、$z$ はこの閉集合の外にある。$i<k$、$j<m$ の組は有限個で、各組の元の和は $(\bigcup D)\cap\mathrm{cl}_\sigma G_{j,i}\cap L_m$（$D$ は $C_i$ の部分族を動く）だから D-L2(d) より閉で、$z$ を含まない。
  3. $\mathcal H$ の定義。D-L3 を $(L_m,d_m,\mathcal C_{m,r},\mathfrak D_m)$ に適用した $\mathcal H_{L_m}$ は $F_0$ によらない。これは $L_m$ の可算個の離散閉族 $\mathcal E$ の和である。$K_{m,s}:=Y_m\setminus G_{m-1,s}$ は $\sigma$-閉で $L_m$ に含まれ、$\bigcup_sK_{m,s}=L_m$（D-L2(c)）。族 $\{E\cap K_{m,s}:E\in\mathcal E\}$ は $X$ で離散な閉集合族である（$K_{m,s}$ の点では $L_m$ での近傍を $X$ の開集合に延ばす。外の点では $X\setminus K_{m,s}$ をとる）。これら全部を $\mathcal H_t$（$t\in\mathbb N$）とする。$p\in E\in\mathcal H_{L_m}$ なら、ある $s$ で $p\in E\cap K_{m,s}\subseteq E$。
  4. $P(F,V)$ の構成。$m=1,2,\dots$ の順に定める。$j<m$ の $U_j$ と点ごとの $D_x$（$x\in U_j$）が定まったとして、$A_m:=(F\cap L_m)\cup\bigcup\{D_x\cap L_m:x\in U_j,\ j<m\}$。各 $D_x\cap L_m$ は $\mathfrak D_m$ の元（下の 5）なので $A_m$ は $L_m$ で閉。$F\subseteq V$、$D_x\subseteq V$ より $A_m\subseteq V\cap L_m$。$U_m:=U(A_m,V\cap L_m)$（D-L3）。
  5. $x\in U_m$ に対し $O_x:=V\setminus(Y_m\setminus U_m)$。$U_m$ は $L_m$ で開、$L_m$ は $Y_m$ で開なので $Y_m\setminus U_m$ は $\sigma$-閉で、$O_x$ は $x$ を含む $\sigma$-開集合（したがって $\tau$-開）。準基より、ある $i$ と $D\in C_i$ で $x\in\mathrm{int}_\tau D\subseteq D\subseteq O_x$。$D_x:=D\cap\mathrm{cl}_\sigma G_{m,i}$。$x\in Y_m\subseteq G_{m,i}$ だから $x\in\mathrm{int}_\tau D_x$。また $D_x\subseteq V$、$D_x\cap Y_m\subseteq U_m$。
  6. $P(F,V):=\bigcup_{m\ge1}U_m$。$U_m\subseteq L_m$ で $L_m$ は互いに素なので $P\cap L_m=U_m$。$F\cap L_m\subseteq A_m\subseteq U_m$ より $F\subseteq P$。$U_m\subseteq V$ より $P\subseteq V$。
  7. $P$ は $\tau$-開。$x\in U_m$ に対し $D_x\subseteq P$ を示せばよい。$y\in D_x\cap L_{m'}$ とする。$m'\le m$ なら $y\in D_x\cap Y_m\subseteq U_m\subseteq P$。$m'>m$ なら $y\in D_x\cap L_{m'}\subseteq A_{m'}\subseteq U_{m'}\subseteq P$。
  8. (α)(β)。$p\in L_m\setminus F$ とする。$P(F,V)\cap L_m=U(A_m^V,V\cap L_m)$、$A_m^V=(F\cap L_m)\cup\bigcup\mathfrak D_V$（$\mathfrak D_V\subseteq\mathfrak D_m$）。D-L3(2) を $F_0=F\cap L_m$、添字を $\mathcal P'$ の元（それぞれを与える $V$ を一つ選ぶ）として適用し、3 の元 $H=E\cap K_{m,s}\ni p$ をとる。$H\subseteq L_m$ なので、$E\subseteq\bigcap U$ なら $H\subseteq\bigcap\mathcal P'$、$E\cap\bigcup U=\emptyset$ なら $H\cap\bigcup\mathcal P'=\emptyset$。∎

### D-L5
- 主張: $X$ を $M_3$ 空間、$F$ を閉集合、$\mathcal P$ を $F$ を含む開集合の族、$\mathcal H_t$（$t\in\mathbb N$）を離散な閉集合族とし、D-L4 の (α)(β) が、全ての $p\notin F$ と $\mathcal P'\subseteq\mathcal P$ で成り立つとする（$\mathcal H=\bigcup\mathcal H_t$）。このとき各 $P\in\mathcal P$ に開集合 $V_P$（$F\subseteq V_P\subseteq P$）を対応させて、全ての開集合 $G\supseteq F$ に対し $\{V_P\cap G\}_{P\in\mathcal P}$ が CP になるようにできる。
- 依存: [L-0013], [L-0025](b)
- 証明:
  1. $D(H,K)$（$H,K$ は互いに素な閉集合）を [L-0013] の単調正規作用素とする。[L-0025](b) で各 $t$ の局所有限な開拡大 $\{O_{t,H}\}_{H\in\mathcal H_t}$ をとる。
  2. $H\in\mathcal H_t$、$H\cap F=\emptyset$ に対し $K_{t,H}:=F\cup\bigcup\{H'\in\mathcal H_{t'}:t'\le t,\ H'\cap H=\emptyset\}$（閉で $H$ と交わらない）、$V_{t,H}:=O_{t,H}\cap D(H,K_{t,H})$。$H\subseteq V_{t,H}$ で、各 $t$ で $\{V_{t,H}\}$ は局所有限。
  3. $I_P:=\{(t,H):H\in\mathcal H_t,\ H\cap P=\emptyset\}$（このとき $H\cap F=\emptyset$）、$E_P:=\bigcup_{I_P}V_{t,H}$、$V_P:=X\setminus\mathrm{cl}E_P$。
  4. $V_P\subseteq P$：$y\notin P$ なら $y\notin F$ で、(α) より $y\in H\in\mathcal H_t$、$H\cap P=\emptyset$。$y\in V_{t,H}\subseteq E_P$。
  5. $F\subseteq V_P$：$(t,H)\in I_P$ なら $H\subseteq X\setminus P$、$F\subseteq K_{t,H}$ なので、単調性より $V_{t,H}\subseteq D(X\setminus P,F)$。その閉包は $F$ と交わらない。
  6. CP 性。$\mathcal P_0\subseteq\mathcal P$、$y\in\mathrm{cl}\bigcup_{\mathcal P_0}(V_P\cap G)$ とし、ある $P\in\mathcal P_0$ で $y\in\mathrm{cl}(V_P\cap G)$ を示す。$\mathcal P_0\ne\emptyset$。$y\in F$ なら、どの $P$ でも $y\in V_P\cap G$。以下 $y\notin F$。
  7. $\mathcal P_2:=\{P\in\mathcal P_0:y\notin P\}$、$\mathcal P_1:=\mathcal P_0\setminus\mathcal P_2$。(α) より $H_2\in\mathcal H_{t_2}$ で $y\in H_2$、$H_2\cap\bigcup\mathcal P_2=\emptyset$。全ての $P\in\mathcal P_2$ で $V_{t_2,H_2}\subseteq E_P$ なので、開近傍 $V_{t_2,H_2}$ は $V_P$ と交わらない。よって $y\in\mathrm{cl}\bigcup_{\mathcal P_1}(V_P\cap G)$。
  8. (β) より $H_1\in\mathcal H_n$ で $y\in H_1\subseteq\bigcap\mathcal P_1$。$\Lambda:=\{(t,H):t\le n,\ H\in\mathcal H_t,\ H\cap F=\emptyset,\ y\in\mathrm{cl}V_{t,H}\}$ は有限。$O':=X\setminus\bigcup\{\mathrm{cl}V_{t,H}:t\le n,\ (t,H)\notin\Lambda\}$ は $y$ の開近傍（局所有限性）。
  9. $I_P\cap\Lambda$ の可能性は有限通りなので、ある $S\subseteq\Lambda$ で、$\mathcal P_S:=\{P\in\mathcal P_1:I_P\cap\Lambda=S\}$ が $y\in\mathrm{cl}\bigcup_{\mathcal P_S}(V_P\cap G)$ を満たす。$Q_S:=O'\setminus\mathrm{cl}\bigcup_SV_{t,H}$。$P\in\mathcal P_S$ なら $\bigcup_SV_{t,H}\subseteq E_P$ なので $V_P\cap O'\subseteq Q_S$。よって $y\in\mathrm{cl}(Q_S\cap G)$。
  10. $P\in\mathcal P_S$ を一つとる。$E_P^{+}:=\bigcup\{V_{t,H}:(t,H)\in I_P,\ t>n\}$。そのような $(t,H)$ では、$H_1\subseteq P$ より $H_1\cap H=\emptyset$、$n\le t$ より $H_1\subseteq K_{t,H}$、また $H\subseteq X\setminus P$。単調性より $V_{t,H}\subseteq D(X\setminus P,H_1)$（$H_1\subseteq P$ なので定義される）。よって $\mathrm{cl}E_P^+$ は $H_1$ と交わらず、$M:=X\setminus\mathrm{cl}E^+_P$ は $y$ の開近傍。
  11. $Q_S\cap M\subseteq V_P$。$z\in Q_S\cap M$ とする。$E_P$ は、$S$ の元、$t\le n$ で $\Lambda$ に属さない $I_P$ の元、$E_P^+$ の三つの和である。$z$ はそれぞれの閉包に属さない（順に $Q_S$、$O'$、$M$ の定義）。よって $z\notin\mathrm{cl}E_P$。
  12. 9, 11 より $y\in\mathrm{cl}(Q_S\cap G\cap M)\subseteq\mathrm{cl}(V_P\cap G)$。∎

## 目標の証明

1. $X=\emptyset$ なら明らか（空の開基）。以下 $X\ne\emptyset$。[L-0002] より $X$ は $T_3$。
2. $N\ge1$ を固定し、D-L2 の $\sigma=\sigma_N$ をとる。各 $L_m$ は距離化可能なので $\sigma$-離散閉ネットワーク $\bigcup_k\mathcal N_{m,k}$ を持つ [L-0035]。D-L4 の 3 と同じく、$\{E\cap K_{m,s}:E\in\mathcal N_{m,k}\}$ は $X$ で離散な閉集合族で $\sigma$-閉。これらを並べて $\mathfrak F_{N,k}$（$k\in\mathbb N$）とする。$p\in O$（$O$ は $\sigma$-開）なら、$p\in F\subseteq O$ となる $F\in\bigcup_k\mathfrak F_{N,k}$ がある。
3. 各 $F\in\mathfrak F_{N,k}$ に、D-L4 の $\mathcal P(F)$ と $\mathcal H$ をとり、D-L5 を適用して $V_P$ を得る。[L-0025](b) で局所有限な開拡大 $\{G_F\}_{F\in\mathfrak F_{N,k}}$（$F\subseteq G_F$）をとる。
4. $\mathcal W_{N,k}:=\{V_P\cap G_F:F\in\mathfrak F_{N,k},\ P\in\mathcal P(F)\}$ は CP な開族である。$F$ ごとには D-L5 より CP で、$\{G_F\}$ が局所有限なので、各点の近くで関係する $F$ は有限個である。よって全体も CP。
5. $\bigcup_{N,k}\mathcal W_{N,k}$ は開基である。$p\in O\in\tau$ とする。埋め込みと積位相の定義から、ある $N\ge1$ と開集合 $O_j\subseteq W_j$ で $p\in O':=\bigcap_{j\le N}pr_j^{-1}O_j\subseteq O$。$O'$ は $\sigma_N$-開。2 の $F\ni p$（$F\subseteq O'$、$F\in\mathfrak F_{N,k}$）をとり、$P:=P(F,O')$ とする。$p\in F\subseteq V_P\cap G_F\subseteq P\subseteq O'\subseteq O$。
6. よって $X$ は $T_3$ で $\sigma$-CP 開基を持つので、$M_1$ である。∎

**系.** (a) (H84) が成り立つ（[L-0069] の $\mu$-空間は定理の仮定を満たす）。(b) $M_3$ の $\mu$-空間の任意の部分空間は $M_1$（部分空間は $M_3$。層化は、$U$ に「跡が $U$ である最大の開集合」の層化の跡を対応させて得る。埋め込みの仮定は部分空間に遺伝する）。(c) [L-0377](3) の仮定が外れ、(T)「全ての $M_1$ 空間は $\mu$-空間」から $M_3\Rightarrow M_1$ が出る。(T) の真偽は主張しない。

## 行き詰まった箇所（あれば）
なし。原論文の文言で偽の段は見つけていない（Lemma 3.x、4.3、4.4 の省略された証明は検証していない。本草稿はそこを通らない）。

## 探索の記録（短く）
- 因子 $W_j$ ごとに $X$ 上の M-structure を作る案：$W_j$ が層化可能とは限らないので、$X$ の準基と距離位相を混ぜる形にした。
- $L$ の細かい被覆の元の和だけで近傍を作る案：半径を固定した集合からの距離で決めると、下の層から延びた集合を含むことを示せなかった。D-L3 では半径を $A_\alpha$ への距離で決め、一様性を $\bigcup A_\alpha$ の閉性から出した。
- D-L5 を $\dim 0$ なしで示せたので、Thm 2.7、$M_0$、完全像の段は使わなかった。

## 形式化メモ
- D-L5 は自己完結していて、最初の形式化候補。必要なのは `LocallyFinite`、局所有限な和の閉包（`LocallyFinite.closure_iUnion`）、単調正規作用素、有限集合のべきによる類別。
- D-L1 は Urysohn の補題と、可算個の擬距離の和。始位相を使い、距離の代わりに「距離化可能空間の積への連続単射」で述べる方が楽な可能性がある（その場合 D-L2 の $g_m$ も因子に入れる）。
- D-L3 は距離空間だけの主張。
- D-L4 は $m$ についての強帰納法と選択（$D_x$）。一つの集合 $X$ に二つの位相 $\tau,\sigma$ を持つので、型クラスの扱いに注意する。
