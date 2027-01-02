# 草稿 R40-P3
## 結果の分類
部分結果

## 目標（明示形）と SPEC との関係
記号：$\mathbb N=\{0,1,\dots\}$、$\mathbb P=\mathbb N^{\mathbb N}$、$E=C_k(\mathbb P,\mathbb R)$（コンパクト開位相）、$\mathbf 0$ は定数関数 0。$R\subseteq\mathbb P\times\mathbb P$ に対し $F_R=\{f\in E:\forall (x,y)\in R,\ |f(x)|\ge|f(y)|\}$（部分空間位相）、連続 $h:\mathbb P\to\mathbb P$ に対し $F_h:=F_{\mathrm{graph}(h)}$。$C_{\mathrm{CP}}$、$A_H$ は [L-0188] の定義。

- 最終の標的（肯定）：$\forall R\subseteq\mathbb P^2$、$\mathbf 0\in C_{\mathrm{CP}}(F_R)$。（否定）：$\exists R$、$\mathbf 0\notin A_H(F_R)$。
- 中間 P3-M：$\forall h:\mathbb P\to\mathbb P$ 連続、$\mathbf 0\in C_{\mathrm{CP}}(F_h)$。

**本草稿で示すもの（どちらも標的より弱い部分結果）。**
1. [D-L3]（主結果）：$R$ の生成する前順序 $\succeq_R$ が条件 (S)（下で定義）を満たすなら $\mathbf 0\in C_{\mathrm{CP}}(F_R)$。(S) は [L-0463](1) の仮定から出る（[D-L4]）。
2. [D-L5]・[D-L6]：冪等でなく、像が相対コンパクトでない連続写像 $h_A(x)=(x(0)+1)^\frown0^\omega$ と $\alpha(y)(i)=\max(0,y(i)-1)$ は (S) を満たす。したがって $\mathbf 0\in C_{\mathrm{CP}}(F_{h_A})$、$\mathbf 0\in C_{\mathrm{CP}}(F_\alpha)$（ブリーフィングの小さな問い 1 に肯定で答える）。
3. [D-L7]（方法の限界）：$h_1(x)=(x(0),x(1)+1)^\frown0^\omega$ では、[L-0340] の条件 $(R^G_{\mathbf 0})$ が、$n_0,G_n,G'_n$、閾値列をどう選んでも成り立たない。これは $\mathbf 0\notin C_{\mathrm{CP}}(F_{h_1})$ を意味しない（[L-0340] は十分条件。必要かどうかは調べていない）。

P3-M も最終の標的も、本草稿では決着していない。

## 概略（5〜10行）
$\mathbf 0$ での単一 CP 開近傍基を [L-0340] の $(R^G_{\mathbf 0})$ で得る。基準点が $\mathbf 0$ のとき、$F_R$ は「$|g|$ が単調」という条件だけで決まり、$|g|\le|f|$ となる $g$ をとれば (3)(4') は自動的に満たされる。残るのは、$p_s$ の値だけを小さくしつつ $C$ 上では $f$ を保つことで、それには $\succeq_R$ に関して単調で、$p_s$ では 0、$C'=\{c\in C:|f(c)|\ge\mu\}$ では 1 となる連続関数があればよい。$\succeq_R$ を「全ての $f\in F_R$ で $|f(x)|\ge|f(y)|$」と関数で定義しておけば、コンパクト性だけを使ってこの関数が作れる（Nachbin 型の分離。[D-L2]）。必要になるのは $p_s\notin\uparrow C'$ となる $p_s$ が $D_s\setminus C$ にあることで、$G_n$ をコンパクトな $K$ 上の小ささで定めると、$\uparrow C'\cap\downarrow K=\emptyset$ が成り立つ。そこで「このような $\uparrow C'$ は内部が空」という条件 (S) を置く。$h_1$ は (S) が壊れる典型で、そこではどんな $G_n$ を選んでも $(R^G_{\mathbf 0})$ が破れる。

## 補題と証明

**共通の定義。** $R\subseteq\mathbb P^2$ を任意に固定する。
- $x\succeq y\ :\iff\ \forall f\in F_R,\ |f(x)|\ge|f(y)|$（$x,y\in\mathbb P$）。
- $A\subseteq\mathbb P$ に対し $\uparrow A:=\{x:\exists a\in A,\ x\succeq a\}$、$\downarrow A:=\{y:\exists a\in A,\ a\succeq y\}$。
- $M_+:=\{\varphi\in E:\varphi\ge0,\ \forall(x,y)\in R,\ \varphi(x)\ge\varphi(y)\}=F_R\cap\{\varphi\ge0\}$。
- 条件 **(S)**：空でないコンパクト集合 $K\subseteq\mathbb P$ が存在して、$\uparrow C'\cap\downarrow K=\emptyset$ を満たす任意のコンパクト集合 $C'\subseteq\mathbb P$ について、$\uparrow C'$ の $\mathbb P$ での内部が空である。

円筒 $[t]$、$z_t=t^\frown0^\omega$、$D$、$D_s=D\cap[s]$ は [L-0340] の記号。$b\in\mathbb N^{\mathbb N}$ に対し $K_b=\prod_i\{0,\dots,b(i)\}$。

### D-L1（基本性質）
- 主張: (a) $\succeq$ は $\mathbb P$ 上の前順序（反射的かつ推移的）で、$R\subseteq{\succeq}$。また、$\succeq$ は $\mathbb P\times\mathbb P$ の閉集合である。(b) $f\in F_R$ なら、$x\succeq y\Rightarrow|f(x)|\ge|f(y)|$。(c) $C'\subseteq\mathbb P$ がコンパクトなら $\uparrow C'$ は閉。(d) $g\in E$ について、$g\in F_R\iff|g|\in M_+$。(e) $M_+$ は次の操作で閉じる：有限個の元の $\max$ と $\min$、非負の定数関数、$\tau\circ\varphi$（$\tau:[0,\infty)\to[0,\infty)$ は連続で非減少）。また $f\in F_R\Rightarrow|f|\in M_+$。(f) $\mathbf 0\in F_R$ で、$F_R$ は $E$ の閉集合。
- 依存: [標準: コンパクト開位相で評価写像 $f\mapsto f(x)$ は連続]、[標準: コンパクト因子に沿った射影 $\mathbb P\times C'\to\mathbb P$ は閉写像（tube lemma）]
- 証明:
  1. (a) 反射性と推移性は、実数の $\ge$ の反射性と推移性から出る。$(x,y)\in R$ なら、$F_R$ の定義から全ての $f\in F_R$ で $|f(x)|\ge|f(y)|$ なので $x\succeq y$。$\succeq=\bigcap_{f\in F_R}\{(x,y):|f(x)|\ge|f(y)|\}$ で、各集合は連続関数 $(x,y)\mapsto|f(x)|-|f(y)|$ による $[0,\infty)$ の逆像だから閉。
  2. (b) $\succeq$ の定義そのもの。
  3. (c) $\uparrow C'=\pi_1({\succeq}\cap(\mathbb P\times C'))$。${\succeq}\cap(\mathbb P\times C')$ は $\mathbb P\times C'$ の閉集合で、$\pi_1:\mathbb P\times C'\to\mathbb P$ は閉写像 [標準: tube lemma]。
  4. (d) $F_R$ の条件は $|g|$ の値だけで書かれ、$|g|$ は連続で非負。
  5. (e) $\varphi_1,\varphi_2\in M_+$、$(x,y)\in R$ なら $\varphi_i(x)\ge\varphi_i(y)$ から $\max_i\varphi_i(x)\ge\max_i\varphi_i(y)$、$\min_i\varphi_i(x)\ge\min_i\varphi_i(y)$。連続性と非負性は保たれる。定数 $a\ge0$ は $a\ge a$。$\tau$ は非減少なので $\tau(\varphi(x))\ge\tau(\varphi(y))$。最後の主張は (d)。
  6. (f) $|0|\ge|0|$。$F_R=\bigcap_{(x,y)\in R}\{f:|f(x)|-|f(y)|\ge0\}$ で、評価写像は連続。$\square$

### D-L2（単調関数による分離）
- 主張: $C'\subseteq\mathbb P$ はコンパクト、$J$ は有限集合、各 $s\in J$ に点 $p_s\in\mathbb P\setminus\uparrow C'$ が与えられているとする。このとき $\Phi\in M_+$ で、$0\le\Phi\le1$、全ての $s\in J$ で $\Phi(p_s)=0$、$C'$ 上で $\Phi=1$ となるものがある。
- 依存: [D-L1](e)、[標準: コンパクト集合の開被覆は有限部分被覆を持つ]
- 証明:
  1. $J=\emptyset$ なら $\Phi:=1$（定数。[D-L1](e)）。以下 $J\ne\emptyset$。$C'=\emptyset$ なら $\Phi:=0$。以下 $C'\ne\emptyset$。
  2. $s\in J$、$c\in C'$ を固定する。$p_s\notin\uparrow C'$ なので $p_s\not\succeq c$。$\succeq$ の定義から $f_c\in F_R$ で $|f_c(p_s)|<|f_c(c)|$ となるものがある。$|f_c(p_s)|<a_c<b_c<|f_c(c)|$ となる実数をとり、$\tau_c(t):=\min(1,\max(0,(t-a_c)/(b_c-a_c)))$（連続、非減少、$[0,\infty)\to[0,1]$）とおき、$\psi_c:=\tau_c\circ|f_c|\in M_+$ とする（[D-L1](e)）。$\psi_c(p_s)=0$。開集合 $O_c:=\{x:|f_c(x)|>b_c\}$ は $c$ を含み、その上で $\psi_c=1$。
  3. $\{O_c\}_{c\in C'}$ は $C'$ を覆うので、有限個 $c_1,\dots,c_r$ で覆える。$\varphi_s:=\max_i\psi_{c_i}\in M_+$ とおくと、$\varphi_s(p_s)=0$、$C'$ 上で $\varphi_s=1$、値は $[0,1]$。
  4. $\Phi:=\min_{s\in J}\varphi_s\in M_+$ とおく。$\Phi(p_s)\le\varphi_s(p_s)=0$ で、$C'$ 上では全ての $\varphi_s$ が 1 なので $\Phi=1$。$\square$

### D-L3（主結果：(S) なら $\mathbf 0\in C_{\mathrm{CP}}(F_R)$）
- 主張: $R\subseteq\mathbb P^2$ は任意とし、$\succeq=\succeq_R$ が (S) を満たすとする。このとき $\mathbf 0$ は部分空間 $F_R$ で単一の CP 開近傍基を持つ。すなわち $\mathbf 0\in C_{\mathrm{CP}}(F_R)$（[L-0188] の定義）。
- 依存: [L-0340]、[D-L1]、[D-L2]、[標準: コンパクト集合 $C\subseteq\mathbb P$ は各座標で有界]
- 証明: [L-0340] を、$M=\mathbb R$（通常の距離。空でない可分距離空間）、$X=E$、$F=F_R$、$p=\mathbf 0$（[D-L1](f) より $\mathbf 0\in F_R$）として使う。このとき $u_f(x)=|f(x)|$。$(R^G_{\mathbf 0})$ を確かめる。
  1. （データ）(S) の $K$ を固定し、$n_0:=0$ とする。各 $n$ について、$2^{-n}$ 閾値列を $\lambda:=2^{-n}/8$、$\theta_k:=2^{-n}(1-2^{-(k+2)})$、$\eta_k:=2^{-n}(1-\tfrac34 2^{-(k+2)})$ と定める（$\lambda<\theta_0$、$\theta_k<\eta_k<\theta_{k+1}$、$\theta_k\to2^{-n}$ は直接の計算で確かめられる）。$G_n:=\{f\in E:\forall k\in K,\ |f(k)|<\lambda/2\}$、$G'_n:=\{f\in E:\forall k\in K,\ |f(k)|\le\lambda/2\}$ とおく。$G_n$ は、$K$ がコンパクトなので、コンパクト開位相の準基元 $\{f: f(K)\subseteq(-\lambda/2,\lambda/2)\}$ に等しく、開。$G'_n$ は評価写像の連続性から閉。$\mathbf 0\in G_n\subseteq G'_n$。
  2. $f\in F_R\cap G'_n$、$C\subseteq\mathbb P$ はコンパクト、$J$ は有限とする。$\mu:=3\lambda/4$ とおき、$C':=\{c\in C:|f(c)|\ge\mu\}$ とおく。$C'$ は $C$ の閉部分集合なのでコンパクト。
  3. （$\uparrow C'\cap\downarrow K=\emptyset$）$y\in\uparrow C'\cap\downarrow K$ があったとすると、$c\in C'$ と $k\in K$ があって $y\succeq c$、$k\succeq y$。推移性（[D-L1](a)）より $k\succeq c$、[D-L1](b) より $|f(k)|\ge|f(c)|\ge\mu=3\lambda/4$。一方 $f\in G'_n$ から $|f(k)|\le\lambda/2$。矛盾。
  4. （$p_s$ の選択）$s\in J$ を固定する。段 3 と (S) から、$\uparrow C'$ の内部は空。$\uparrow C'$ は閉（[D-L1](c)）なので、$[s]\setminus\uparrow C'$ は空でない開集合である（空なら $[s]\subseteq\uparrow C'$ となり、内部が空であることに反する）。よって円筒 $[t]\subseteq[s]\setminus\uparrow C'$（$t\supseteq s$）がある。$C$ はコンパクトなので $\beta:=\max\{c(|t|):c\in C\}$ が存在する（$C=\emptyset$ なら $\beta:=0$）。$p_s:=z_{t^\frown(\beta+1)}=t^\frown(\beta+1)^\frown0^\omega$ とおく。すると $p_s\in D\cap[s]=D_s$、$p_s(|t|)=\beta+1$ より $p_s\notin C$、$p_s\in[t]$ より $p_s\notin\uparrow C'$。$p_s$ は $f,C,J$ だけから決まり、$Q,\varepsilon$ より前に選ばれる。
  5. （単調な切り詰め）[D-L2] を $C'$、$J$、$(p_s)_{s\in J}$ に適用して $\Phi$ を得る。$M:=\max(1,\max_{c\in C}|f(c)|)$（$C=\emptyset$ なら $M:=1$）とし、
     $$\psi:=\min\bigl(|f|,\ \max(M\Phi,\ \mu)\bigr)$$
     とおく。[D-L1](e) より $\psi\in M_+$。$0\le\psi\le|f|$。$c\in C'$ なら $M\Phi(c)=M\ge|f(c)|$ なので $\psi(c)=|f(c)|$。$c\in C\setminus C'$ なら $|f(c)|<\mu$ なので $\psi(c)=|f(c)|$。よって $C$ 上で $\psi=|f|$。各 $s\in J$ で $\psi(p_s)\le\max(0,\mu)=\mu$。
  6. （$g$ の定義）有限集合 $Q\subseteq D$ と $\varepsilon>0$ を任意にとる。$\delta:=\min(1/2,\ \varepsilon/(2M))$ とし、
     $$g:=(1-\delta)\cdot\max\bigl(-\psi,\ \min(\psi,f)\bigr)$$
     とおく。$g$ は連続。$0\le\psi\le|f|$ から、$f(x)\ge0$ なら $\min(\psi,f)=\psi$ で $g(x)=(1-\delta)\psi(x)$、$f(x)<0$ なら $\min(\psi,f)=f\le-\psi$ で $g(x)=-(1-\delta)\psi(x)$。よって $|g|=(1-\delta)\psi\in M_+$（[D-L1](e)。$\tau(t)=(1-\delta)t$）で、[D-L1](d) より $g\in F_R$。
  7. （条件 (1)）$C$ 上で $\psi=|f|$ なので $g=(1-\delta)f$、$|g-f|=\delta|f|\le\delta M\le\varepsilon/2<\varepsilon$。
  8. （条件 (2)）$s\in J$ で $u_g(p_s)=|g(p_s)|=(1-\delta)\psi(p_s)\le\mu<\lambda$。
  9. （条件 (3)）$q\in Q$、$\sigma\in\Sigma$（$\sigma>0$）、$|f(q)|\le\sigma$ とする。$|g(q)|=(1-\delta)\psi(q)\le(1-\delta)|f(q)|$。$f(q)\ne0$ なら $<|f(q)|\le\sigma$。$f(q)=0$ なら $|g(q)|=0<\sigma$。
  10. （条件 (4')）$k\in K$ で $|g(k)|\le(1-\delta)|f(k)|\le(1-\delta)\lambda/2$。$f(k)\ne0$ なら $<\lambda/2$、$f(k)=0$ なら $0<\lambda/2$。よって $g\in G_n$。
  11. 段 1〜10 で、全ての $n\ge n_0$ について $(R^G_{\mathbf 0})$ が成り立つ。[L-0340] より $\mathbf 0$ は $F_R$ で単一の CP 開近傍基を持つ。$\square$

### D-L4（[L-0463](1) の仮定は (S) を与える）
- 主張: $K\subseteq\mathbb P$ が空でないコンパクト集合で $R\subseteq\mathbb P\times K$ なら、$\succeq_R$ はこの $K$ で (S) を満たす。
- 依存: [D-L1]、[標準: $\mathbb P$ は零次元で、互いに交わらない閉集合と点は clopen 集合で分離できる]、[標準: $\mathbb P$ の空でない開集合はコンパクトでない]
- 証明:
  1. $C'$ をコンパクトで $\uparrow C'\cap\downarrow K=\emptyset$ とする。$K\subseteq\downarrow K$、$C'\subseteq\uparrow C'$（反射性）なので $C'\cap K=\emptyset$。
  2. $\uparrow C'=C'$ を示す。$x\succeq c$、$c\in C'$、$x\ne c$ とする。$K\cup\{x\}$ は閉で $c$ を含まないので、clopen $U\ni c$ で $U\cap(K\cup\{x\})=\emptyset$ となるものがある。$f:=\mathbf 1_U\in E$。$(a,b)\in R$ なら $b\in K$ なので $f(b)=0\le|f(a)|$、よって $f\in F_R$。$|f(x)|=0<1=|f(c)|$ となり $x\succeq c$ に反する。
  3. $C'$ はコンパクト。$\mathbb P$ の空でない開集合は円筒 $[t]$ を含み、$[t]$ は列 $t^\frown j^\frown0^\omega$（$j\in\mathbb N$）を含むが、この列は座標 $|t|$ が非有界なので収束部分列を持たない。よって $[t]$ を含む集合はコンパクトでなく、$C'$ の内部は空。$\square$

（[D-L3] と [D-L4] を合わせると [L-0463](1) の結論の $\mathbf 0\in C_{\mathrm{CP}}(F_R)$ 部分が再び出る。新しいのは、(S) が受け皿のコンパクト性を仮定しないことである。）

### D-L5（例 A：$h_A(x)=(x(0)+1)^\frown0^\omega$）
- 主張: $h_A:\mathbb P\to\mathbb P$、$h_A(x):=(x(0)+1,0,0,\dots)$ は連続で、$h_A\circ h_A\ne h_A$、$\overline{h_A(\mathbb P)}$ はコンパクトでない。$R:=\mathrm{graph}(h_A)$ の $\succeq$ は $K=\{0^\omega\}$ で (S) を満たし、したがって $\mathbf 0\in C_{\mathrm{CP}}(F_{h_A})$。
- 依存: [D-L1]、[D-L3]、D-L4 の段 3 の議論
- 証明:
  1. $h_A$ は第 0 座標だけに依存するので連続。$h_A(h_A(0^\omega))=(2,0,\dots)\ne(1,0,\dots)=h_A(0^\omega)$。$h_A(\mathbb P)=\{m^\frown0^\omega:m\ge1\}$ は、第 0 座標が非有界な点列 $m^\frown 0^\omega$ を含む閉集合（極限があれば第 0 座標は最終的に一定）なので、閉包は自身でコンパクトでない。
  2. $A:=\{m^\frown0^\omega:m\in\mathbb N\}$ は閉（段 1 と同じ理由）。$R\subseteq{\succeq}$ と推移性から $0^\omega\succeq h_A^n(0^\omega)=n^\frown0^\omega$（$n\ge1$）、反射性から $n=0$ も含み、$A\subseteq\downarrow\{0^\omega\}$。
  3. $C'$ をコンパクトで $\uparrow C'\cap\downarrow K=\emptyset$ とする。段 2 より $C'\cap A=\emptyset$。$x\succeq c$、$c\in C'$、$x\ne c$ とすると、clopen $U\ni c$、$U\cap(A\cup\{x\})=\emptyset$ をとり $f:=\mathbf 1_U$ とおく。$h_A(y)\in A$ なので $f(h_A(y))=0\le|f(y)|$、よって $f\in F_{h_A}$。$|f(x)|=0<1=|f(c)|$ で矛盾。よって $\uparrow C'=C'$ で、[D-L4] の段 3 より内部は空。
  4. [D-L3] より $\mathbf 0\in C_{\mathrm{CP}}(F_{h_A})$。$\square$

### D-L6（例 B：$\alpha(y)(i)=\max(0,y(i)-1)$）
- 主張: $\alpha$ は連続で、$\alpha\circ\alpha\ne\alpha$、$\alpha(\mathbb P)=\mathbb P$。$R:=\mathrm{graph}(\alpha)$ の $\succeq$ は $K=\{o\}$（$o:=0^\omega$）で (S) を満たし、したがって $\mathbf 0\in C_{\mathrm{CP}}(F_\alpha)$。
- 依存: [D-L1]、[D-L3]、[標準: コンパクト集合 $C'\subseteq\mathbb P$ はある $K_b$ に含まれる]、[計算: record/scratch/R40-P3-alpha-orbit.py]（有限切断での段 4 の確認。証明の根拠ではない）
- 証明:
  1. $\alpha$ は各座標ごとの写像なので連続。$\alpha(\alpha(2^\frown0^\omega))=o\ne1^\frown0^\omega=\alpha(2^\frown0^\omega)$。$y=\alpha(y+1)$（各座標に 1 を足す）なので全射。
  2. （補助：clopen 前像）$U$ が clopen で $o\notin U$ なら、$W_U:=\bigcup_{n\ge0}\alpha^{-n}(U)$ は clopen で、$\mathbf 1_{W_U}\in F_\alpha$。証明：$W_U$ は開集合の和なので開。閉であること：$y_k\in W_U$、$y_k\to y$ とし、$\alpha^{n_k}(y_k)\in U$ とする。$n_k\to\infty$ となる部分列があれば、各 $i$ で、十分先の $k$ について $y_k(i)=y(i)$ なので $\alpha^{n_k}(y_k)(i)=\max(0,y(i)-n_k)\to0$、すなわち $\alpha^{n_k}(y_k)\to o$。$\mathbb P\setminus U$ は $o$ の開近傍なので、十分先で $\alpha^{n_k}(y_k)\notin U$ となって矛盾。よって $n_k$ は有界で、ある $n$ が無限回現れる。$\alpha^n(y_k)\in U$ の極限をとると、$U$ は閉で $\alpha^n$ は連続なので $\alpha^n(y)\in U$、$y\in W_U$。単調性：$\alpha(y)\in\alpha^{-n}(U)$ なら $y\in\alpha^{-(n+1)}(U)$ なので $\mathbf 1_{W_U}(y)\ge\mathbf 1_{W_U}(\alpha(y))$。
  3. $C'$ をコンパクトで $\uparrow C'\cap\downarrow K=\emptyset$ とする。$o\in K\subseteq\downarrow K$ と $C'\subseteq\uparrow C'$ より $o\notin C'$。$C'$ は閉なので $L\ge1$ で $[0^L]\cap C'=\emptyset$ となるものがあり、$C'\subseteq K_b$ となる $b$ がある。
  4. 円筒 $[t]$（$m:=|t|$）を任意にとる。$N:=\max(t)+b(m+L)+1$（$\max(\langle\rangle):=0$）、$z:=t^\frown0^L{}^\frown N^\frown0^\omega\in[t]$ とおく。$\alpha^n(z)=\alpha^n(t)^\frown0^L{}^\frown\max(0,N-n)^\frown0^\omega$。$n<\max(t)$ なら、座標 $m+L$ の値は $N-n>b(m+L)$ なので $\alpha^n(z)\notin K_b\supseteq C'$。$n\ge\max(t)$ なら $\alpha^n(t)=0^m$ なので $\alpha^n(z)\in[0^{m+L}]\subseteq[0^L]$ で、$C'$ と交わらない。$O(z):=\{\alpha^n(z):n\ge0\}$ は有限集合（$n\ge\max(z)$ で $o$）で $o\in O(z)$、$O(z)\cap C'=\emptyset$。
  5. $z\notin\uparrow C'$ を示す。$c\in C'$ とする。$c\notin O(z)$ で $O(z)$ は有限なので、clopen $U\ni c$ で $U\cap O(z)=\emptyset$（とくに $o\notin U$）となるものがある。段 2 より $\varphi:=\mathbf 1_{W_U}\in F_\alpha$。$c\in U\subseteq W_U$ なので $\varphi(c)=1$。$z$ の軌道は $U$ と交わらないので $z\notin W_U$、$\varphi(z)=0$。よって $z\not\succeq c$。
  6. 段 4・5 より、全ての円筒 $[t]$ が $\uparrow C'$ の外の点を含み、$\uparrow C'$ の内部は空。(S) が成り立つ。[D-L3] より $\mathbf 0\in C_{\mathrm{CP}}(F_\alpha)$。$\square$

### D-L7（$h_1$ では $(R^G_{\mathbf 0})$ が成り立たない）
- 主張: $h_1(x):=(x(0),x(1)+1,0,0,\dots)$ とする。$h_1$ は連続で、$h_1\circ h_1\ne h_1$、$\overline{h_1(\mathbb P)}$ はコンパクトでない。$F=F_{h_1}$、$p=\mathbf 0$ について、[L-0340] の条件 $(R^G_{\mathbf 0})$ は、$n_0$、$n\ge n_0$、$2^{-n}$ 閾値列、$G_n\subseteq G'_n$ をどう選んでも成り立たない。とくに $\succeq_{h_1}$ はどの $K$ でも (S) を満たさない（満たせば [D-L3] の証明の段 1 で $(R^G_{\mathbf 0})$ が成り立つことになるため）。
- 依存: [L-0340]（条件の文だけ）、[標準: $C_k$ で $\mathbf 0$ の開近傍は $\{f:\sup_K|f|<r\}$（$K$ コンパクト、$r>0$）を含む]
- 証明:
  1. $h_1$ は最初の 2 座標だけに依存するので連続。$h_1(h_1(0^\omega))=(0,2,0,\dots)\ne(0,1,0,\dots)$。像は $\{(m,j)^\frown0^\omega:j\ge1\}$ で、第 1 座標が非有界な点列を含む閉集合なので、閉包はコンパクトでない。
  2. $n\ge n_0$ と、選ばれたデータ（閾値列の初項 $\lambda>0$、$\mathbf 0\in G_n\subseteq G'_n$）を固定する。$G_n$ は $\mathbf 0$ の開近傍なので、コンパクト $K$ と $r>0$ で $\{f\in E:\sup_K|f|<r\}\subseteq G_n$ となるものがある。$m:=1+\max\{x(0):x\in K\}$（$K=\emptyset$ なら $m:=0$）とおく。
  3. $f:=2\lambda\cdot\mathbf 1_{[m]}$ とおく。$f$ は連続。$h_1$ は第 0 座標を保つので $|f(h_1(x))|=|f(x)|$、よって $f\in F_{h_1}$。$K\cap[m]=\emptyset$ なので $f=0$ が $K$ 上で成り立ち、$f\in G_n\subseteq G'_n$。
  4. $c:=(m,1)^\frown0^\omega$、$C:=\{c\}$、$J:=\{\langle m,0\rangle\}$ とする。任意の $p_s\in D_{\langle m,0\rangle}\setminus C$ について $h_1(p_s)=c$。$Q:=\emptyset$、$\varepsilon:=\lambda$ とする。$g\in F_{h_1}$ が (1) を満たせば $|g(c)|>2\lambda-\lambda=\lambda$ で、$F_{h_1}$ の定義から $|g(p_s)|\ge|g(h_1(p_s))|=|g(c)|>\lambda$。これは (2) の $|g(p_s)|<\lambda$ に反する。
  5. よって、この $n$ では、どの $p_s$ を選んでも、ある $(Q,\varepsilon)$ について $g$ が存在しない。$n\ge n_0$ は任意なので、$(R^G_{\mathbf 0})$ は成り立たない。$\square$

## 目標の証明（または反例）
完全な証明はない。得られたのは次の部分結果。

- **最終の標的について**：任意の $R\subseteq\mathbb P^2$ について、(S) $\Rightarrow\mathbf 0\in C_{\mathrm{CP}}(F_R)$（[D-L3]）。(S) は [L-0463](1) の仮定から出る（[D-L4]）ので、[D-L3] の適用範囲は $\mathbf 0$ についての [L-0463](1) を含む。(S) は受け皿のコンパクト性を要求しない。
- **P3-M について**：冪等でなく像が相対コンパクトでない $h_A$、$\alpha$ で $\mathbf 0\in C_{\mathrm{CP}}(F_h)$（[D-L5]、[D-L6]）。$h_A$、$\alpha$ 自身は [L-0456]（レトラクション）、[L-0462]（コンパクト集合への写像）の仮定を満たさず、$\mathrm{graph}(h)$ は [L-0463](1) の仮定（$R\subseteq\mathbb P\times K$、$K$ コンパクト）を満たさない（像が相対コンパクトでないため）。ただし、$F_{h_A}$ や $F_\alpha$ が、それらの補題の仮定を満たす別の $h'$ や $R'$ の $F$ と一致するかは調べていない。
- **ブリーフィングの小さな問い 1**：$\mathbf 0\in C_{\mathrm{CP}}(F_\alpha)$（[D-L6]）。R39-P4 が目指した $\mathbf 0\notin C_{\mathrm{CP}}(F_\alpha)$ は偽。
- **(S) が壊れる場合**：$h_1$ では、[L-0340] による 1 段の方法が、どの $G_n$ でも使えない（[D-L7]）。$h_1$ は冪等でなく、像も相対コンパクトでない。$\mathbf 0\in C_{\mathrm{CP}}(F_{h_1})$ かどうかは分からない。

## 行き詰まった箇所（あれば）
- (S) が壊れるのは、ある円筒 $[t]$ の全ての点が、$\downarrow K$ から離れたコンパクト集合のどれかの点を $\succeq$ で支配する場合である。冪等な $h(x)=c_{x(0)}$（$c_m=(m,1)^\frown0^\omega$）でも (S) は壊れるが、そこでは [L-0456] の 2 段の構成が働く。冪等でない $h_1$ では、どちらの方法も今のところ使えない。
- 必要だが示せなかった主張（自己完結形）：**主張 C1.** $h_1(x)=(x(0),x(1)+1)^\frown0^\omega$ について、$\mathbf 0$ は $F_{h_1}\subseteq C_k(\mathbb P,\mathbb R)$ で単一の CP 開近傍基を持つ。
- 観察（未検証）：$h_1$ は各 $[m]$ を保ち、$[m]$ 上では $h_A$ と共役である（$[m]\cong\mathbb P$、$m^\frown y\mapsto y$）。このため $F_{h_1}\cong\prod_m F_{h_A}$（$C_k(\bigsqcup_m X_m)\cong\prod_m C_k(X_m)$ による）と思われる。そうであれば、主張 C1 は「可算個の空間の直積で、各因子の基準点が単一 CP 開近傍基を持つなら、積の基準点も持つ」の特殊な場合に帰着する。この直積の命題は台帳にない。Ceder (1961) の「$M_1$ の可算積は $M_1$」[文献: Ceder 1961][要確認] は空間全体が $M_1$ であることを仮定しているので、そのままは使えない。
- (S) の改良案：$K$ を 1 つのコンパクト集合でなく、$\mathbb P$ の clopen 分割の各部分に置く形にすると、$h_1$ のような「部分ごとに (S)」の場合を扱えるかもしれない。ただし [D-L7] から、その場合でも [L-0340] は直接は使えず、別の CP 性の議論が必要になる。

## 探索の記録（短く）
- shift $\sigma(x)=(x(1),x(2),\dots)$：全ての点が全ての点に延長で到達する（$x_k=p|_k{}^\frown c$、$\sigma^k x_k=c$）ので、$F_\sigma=\{f:|f|\text{ は定数}\}$。$\mathbf 0$ の近傍基は入れ子の列 $\{f:|f|<1/n\}$ でとれ、入れ子の列は CP。$\mathbf 0$ では反例にならないので捨てた（$\sigma$ に (S) を当てはめるかは調べていない）。
- $p_s$ の近傍だけを clopen で切り詰める直接の構成：$x\in U$、$h(x)\notin U$ のところで単調性が壊れるので捨て、[D-L2] の単調関数による切り詰めに置き換えた。
- 反例の方向：$\mathbf 0$ で CP が壊れるには、(S) の破れ（円筒全体の支配）が頑健に起こる必要がある。$h_1$ がその最小の型と思われるが、壊れることの証明は得られなかった。

## 形式化メモ
- $\succeq_R$ は `fun x y => ∀ f ∈ F_R, |f y| ≤ |f x|` と定義でき、閉集合であることは `isClosed_iInter`、評価写像の連続性（`continuous_eval_const`。`Topology/ContinuousMap/Ideals.lean` などで $C(\alpha,\beta)$ に使われているのを検索で確かめた）で示せる。
- $\uparrow C'$ の閉性には、コンパクト因子に沿った射影が閉写像であることが要る。`isClosedMap_fst_of_compactSpace`（`Topology/Maps/Proper/Basic.lean`、`[CompactSpace Y]` を要求）を、$C'$ を部分型として使う形に直す必要がある。
- [D-L3] は [L-0340] が形式化されていることが前提（現状は形式未着手）。[D-L2] は有限部分被覆（`IsCompact.elim_finite_subcover`）と `Finset.sup`/`inf` による max・min で書ける。
- [D-L5]〜[D-L7] は、具体的な写像についての初等的な議論で、円筒と clopen 集合の扱い（[L-0039]）が主な手間になる。
