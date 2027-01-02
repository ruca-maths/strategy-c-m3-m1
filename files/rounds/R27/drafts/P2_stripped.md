# 草稿 R27-P2
## 結果の分類
反例（標的の主張「$F_h$ は $M_1$ でない」の否定の証明。$F_h$ は $M_1$ である）

## 目標（明示形）と SPEC との関係
**記号。** $\mathbb N=\{0,1,2,\dots\}$、$\mathbb P=\mathbb N^{\mathbb N}$、$Z:=C_k(\mathbb P,\mathbb R)$（コンパクト開位相）。$h:\mathbb P\to\mathbb P$ を、$i$ が偶数なら $h(x)(i)=x(i)$、$i$ が奇数なら $h(x)(i)=0$ と定め、$K:=h(\mathbb P)$、
$$F_h:=\{f\in Z:\ \forall x\in\mathbb P,\ |f(x)|\ge|f(h(x))|\}$$
（部分空間位相）とおく。$D,D_s$、$z_s$、$\Theta$ 閾値列、$\Sigma$、$u_f:=|f-p|$ は [L-0340] の記号に従う。

**標的の主張。** $F_h$ は $M_1$ でない（$F_h$ に単一 CP 開近傍基を持たない点がある）。

**この草稿で示すこと（標的の否定）。** 全ての $p\in F_h$ は、$M=\mathbb R$、$F=F_h$、$n_0=0$、$G_n=G'_n=Z$ として [L-0340] の条件 $(R^G_p)$ を満たす。したがって $F_h$ の全ての点は $F_h$ で単一 CP 開近傍基を持ち、$F_h$ は `Proj.IsM1` を満たす。さらに一般形（D-T）：$K\subseteq\mathbb P$ が空でない閉集合、$h:\mathbb P\to K$ が連続レトラクションで、条件
(H) 全ての $s\in\mathbb N^{<\mathbb N}$ について、$h([s])$ は $\mathbb P$ のどのコンパクト集合にも含まれない
を満たせば、$F_h$ は $M_1$ である。上の $h$ は (H) を満たす。

**SPEC との関係。** 主定理の否定 $(\neg P)$ の候補（[L-0109] の閉部分空間型）を 1 つ潰す結果である。$(P)$ にも $(\neg P)$ にも直接は寄与しない。[X-0116]（$K$ がコンパクトな場合）の、像が非コンパクトな側への拡張にあたる。

**退化しないことの確認（1 行）。** $f(x)=x(0)$ は $|f|$ が定数でない $F_h$ の元（等号で成立）、$f(x)=x(1)$ も $F_h$ の元（$f\circ h\equiv0$）、$f(x)=1/(1+x(1))$ は $f(h(x))=1>f(x)$（$x(1)\ge1$）なので $F_h\ne Z$。また $F_h$ は clopen 集合上の貼り合わせで閉じていない（$\mathbf 1$ と $\mathbf 0$ を clopen 集合 $U=\{x:x(1)\ge1\}$ 上で貼ると、$x=\langle0,1,0,0,\dots\rangle$ で値 $0$、$h(x)=0^\omega\notin U$ で値 $1$）ので、[L-0328]（[X-0109]）はそのままは当てはまらない。退化しないことを確かめた。

## 概略（5〜10行）
1. 鍵は D-L1：$V'\subseteq\mathbb P$ が clopen なら $N:=h^{-1}(V')$ は clopen で「$y\in N\iff h(y)\in N$」（$h$-飽和）なので、$F_h$ の 2 元を $N$ 上で貼り合わせても $F_h$ に入る。
2. $K$ がコンパクトでないので、コンパクト集合 $C$ が与えられても、$h(p_s)\notin h(C)$ となる $p_s\in D_s$ がとれる（D-L2）。すると $p_s$ を含み $C$ と交わらない飽和 clopen 集合 $N$ がとれ、$N$ 上で $g:=p$ と置ける。これで [L-0342] の段 21（$U$ 上 $u_g<\lambda$）が不要になり、その段のために置かれた $G_n$ も不要になる（$G_n=G'_n=Z$）。
3. 残りは $N$ の外で、$C$ 上 $f$ に近く、有限集合 $Q$ の点で閾値条件 (3) を満たす $g\in F_h$ を作ること（D-L4）。[L-0342] の段 8〜24 の構成を、$U=\emptyset$、$(s2)$ なしで使う。
4. $G_n$ がないので、[L-0342] で $G_n$ が受け持っていた「$Q\cap K$ の点での (3)」を直接示す必要がある。衝突点 $k=h(q)$ で $f$ を縮めると $u$ が増えるが、閾値を $(\Sigma+\Sigma)\cap E=\emptyset$（$E=\{|p(q)|+|p(h(q))|:q\in D\}$）となるように選んでおくと、$k\in Q$ かつ $u_f(k)\in\Sigma$ のときは $k$ が衝突点にならないことが言える（D-L3、D-L4 段 7）。
5. [L-0340] から単一 CP 開近傍基、[L-0047](2)・[L-0005]・[L-0151](1) から $M_1$。
6. 使った $K$・$h$ の性質は「閉」「連続レトラクション」「(H)」だけなので、一般形 D-T が出る。(H) が破れる円筒がある場合（とくに $K$ コンパクト）は D-L2 の段が通らない。

## 補題と証明
以下、D-L1〜D-L4 と D-T では、$K\subseteq\mathbb P$ は空でない閉集合、$h:\mathbb P\to\mathbb P$ は連続で $h(\mathbb P)=K$、$h|_K=\mathrm{id}_K$（したがって $h\circ h=h$）とする。$F_h$ は上と同じ式で定める。

### D-L1（飽和 clopen 集合上の貼り合わせ）
- 主張: $V'\subseteq\mathbb P$ を clopen 集合とし、$N:=h^{-1}(V')$ とおく。(a) $N$ は clopen で、全ての $y\in\mathbb P$ で $y\in N\iff h(y)\in N$。(b) $f_1,f_2\in F_h$ に対し、$N$ 上 $f_1$、$\mathbb P\setminus N$ 上 $f_2$ である写像 $e$ は $F_h$ に属する。
- 依存: [標準: 連続写像による clopen 集合の逆像は clopen]
- 証明:
  1. $h$ は連続なので $N=h^{-1}(V')$ は clopen。
  2. $h(y)\in N\iff h(h(y))\in V'\iff h(y)\in V'\iff y\in N$（$h\circ h=h$ による）。
  3. $N$ と $\mathbb P\setminus N$ は clopen で、$e$ は各々の上で連続なので $e\in Z$。
  4. $y\in N$ なら 2 より $h(y)\in N$ で、$|e(y)|=|f_1(y)|\ge|f_1(h(y))|=|e(h(y))|$。$y\notin N$ なら $h(y)\notin N$ で、同様に $|e(y)|=|f_2(y)|\ge|f_2(h(y))|=|e(h(y))|$。よって $e\in F_h$。∎

### D-L2（$p_s$ と飽和集合 $N$ の選択）
- 主張: $h$ が (H) を満たすとする。コンパクト集合 $C\subseteq\mathbb P$（空を許す）と有限集合 $J\subseteq\mathbb N^{<\mathbb N}$ に対し、点 $p_s\in D_s$（$s\in J$）と clopen 集合 $V'\subseteq\mathbb P$ があって、$N:=h^{-1}(V')$ は $p_s$（$s\in J$）を全て含み、$N\cap C=\emptyset$。とくに $p_s\in D_s\setminus C$。さらに、本題の $h$（偶数座標を残し奇数座標を $0$ にする写像）は (H) を満たし、$p_s$ は次で明示的にとれる：$h(C)\subseteq K_a=\prod_i\{0,\dots,a(i)\}$ となる $a$ をとり、$i_s$ を $|s|$ 以上の最小の偶数として、$p_s:=s^\frown0^{\,i_s-|s|}{}^\frown(a(i_s)+1)^\frown0^\omega$。
- 依存: [L-0039](2)(3)
- 証明:
  1. $h(C)$ はコンパクト集合の連続像なのでコンパクトで、$\mathbb P$（Hausdorff）の閉集合。
  2. $s\in J$ を固定する。$D_s$ は $[s]$ で稠密で $[s]$ は閉なので $\operatorname{cl}D_s=[s]$。$h$ の連続性より $h([s])=h(\operatorname{cl}D_s)\subseteq\operatorname{cl}h(D_s)$。もし $h(D_s)\subseteq h(C)$ なら、1 より $h([s])\subseteq\operatorname{cl}h(D_s)\subseteq h(C)$ となり (H) に反する。よって $h(p_s)\notin h(C)$ となる $p_s\in D_s$ がある。
  3. 有限集合 $\{h(p_s):s\in J\}$ は閉で、開集合 $\mathbb P\setminus h(C)$ に含まれる。[L-0039](2) より clopen 集合 $V'$ で $\{h(p_s)\}\subseteq V'\subseteq\mathbb P\setminus h(C)$ となるものがある（$J=\emptyset$ なら $V'=\emptyset$ でよい）。
  4. $N:=h^{-1}(V')$ は $p_s$ を含む。$y\in C$ なら $h(y)\in h(C)$ なので $h(y)\notin V'$、すなわち $y\notin N$。よって $N\cap C=\emptyset$、とくに $p_s\notin C$。
  5. （本題の $h$）$K_a$ と $a$ の存在は [L-0039](3)（$h(C)$ はコンパクト）。定義した $p_s$ は $s$ の延長 $s':=s^\frown0^{i_s-|s|}{}^\frown(a(i_s)+1)$ について $z_{s'}$ に等しいので $p_s\in D_s$。$i_s$ は偶数なので $h(p_s)(i_s)=p_s(i_s)=a(i_s)+1>a(i_s)$、よって $h(p_s)\notin K_a\supseteq h(C)$。これは 2 の結論を直接与える。(H) については、任意のコンパクト集合 $L$ に対し $L\subseteq K_{a}$ となる $a$ をとれば（[L-0039](3)）、同じ $p_s\in[s]$ で $h(p_s)\notin K_a\supseteq L$ なので $h([s])\not\subseteq L$。∎

### D-L3（閾値列の選択）
- 主張: $p\in Z$、$n\in\mathbb N$、$\Theta:=2^{-n}$ とし、$E_1:=\{|p(q)|:q\in D\}$、$E:=\{|p(q)|+|p(h(q))|:q\in D\}$ とおく。$\Theta$ 閾値列で、$\Sigma\cap E_1=\emptyset$ かつ「全ての $\sigma,\sigma'\in\Sigma$（$\sigma=\sigma'$ を含む）で $\sigma+\sigma'\notin E$」を満たすものがある。
- 依存: [標準: 実数の空でない開区間から可算集合を除いても空でない]
- 証明:
  1. $D$ は可算なので $E_1$、$E$ は可算。
  2. 区間を [L-0342] 段 2 と同じに定める：$I_\lambda:=(\Theta/2,5\Theta/8)$、$I_{\theta_k}:=(\Theta(1-2^{-k-2}),\Theta(1-2^{-k-2})+\Theta2^{-k-4})$、$\eta_k$ は $(\theta_k,\Theta(1-2^{-k-3}))$ から選ぶ。これらは空でない開区間で、どこから選んでも $\lambda<\theta_0<\eta_0<\theta_1<\cdots<\Theta$、$\theta_k\to\Theta$ となる（[L-0342] 段 2 の計算：$\lambda<5\Theta/8<3\Theta/4<\theta_0$、$\theta_k<\Theta(1-3\cdot2^{-k-4})<\Theta(1-2^{-k-3})<\theta_{k+1}$）。
  3. 選ぶ順序を $\lambda,\theta_0,\eta_0,\theta_1,\eta_1,\dots$ とし、$m$ 番目の元 $x_m$ を、その区間から可算集合 $E_1\cup\tfrac12E\cup\bigcup_{j<m}(E-x_j)$ を除いた残りから選ぶ（空でない開区間から可算集合を除いても空でない）。
  4. $\sigma=x_i,\sigma'=x_j$ とする。$i=j$ なら $x_i\notin\tfrac12E$ より $2x_i\notin E$。$j<i$ なら $x_i\notin E-x_j$ より $x_i+x_j\notin E$。$i<j$ も対称。$x_m\notin E_1$ より $\Sigma\cap E_1=\emptyset$。∎

### D-L4（$N$ の外での摂動）
- 主張: $p,f\in F_h$、$n\in\mathbb N$、$\Theta=2^{-n}$、閾値列は D-L3 のもの、$C\subseteq\mathbb P$ はコンパクト（空を許す）、$Q\subseteq D$ は有限、$\varepsilon>0$ とする。このとき $g\in F_h$ で、(i) $C$ 上 $|g-f|<\varepsilon$、(ii) 全ての $q\in Q$、$\sigma\in\Sigma$ について $u_f(q)\le\sigma\Rightarrow u_g(q)<\sigma$、を満たすものがある。
- 依存: [L-0039](2)、[L-0341]、D-L3、[標準: 有限集合と閉集合の clopen 分離]
- 証明:（[L-0342] 段 8〜24 で $U=\emptyset$ とし、$G_n$ と $(s2)$ を除いたもの。$K$ のコンパクト性は使わない。）$c$、$d(a,b)$ は [L-0341] のもの。$Q_1:=Q\setminus K$。
  1. （$O$）$Q_1$ は有限で $K$ と交わらず、$K$ は閉。[L-0039](2)（閉集合 $K\subseteq$ 開集合 $\mathbb P\setminus Q_1$）より clopen 集合 $O$ で $K\subseteq O$、$O\cap Q_1=\emptyset$ となるものがある。
  2. （衝突型）$q\in Q_1$ が衝突型であるとは、$k:=h(q)$ について、$u_f(q)\in\Sigma$、$f(q)p(q)<0$、$|f(q)|=|f(k)|$、$f(k)p(k)>0$、$|p(k)|\ge|f(k)|$ が全て成り立つことをいう。$B:=\{h(q):q\in Q_1\text{ は衝突型}\}\subseteq K$（有限）。
  3. （衝突点は $\Sigma$ の値をとらない $Q$ の点）$k\in B\cap Q$ なら $u_f(k)\notin\Sigma$。実際、$k=h(q)$、$q$ 衝突型とすると、$f(q),p(q)$ は逆符号なので $u_f(q)=|f(q)|+|p(q)|$、$f(k),p(k)$ は同符号で $|p(k)|\ge|f(k)|$ なので $u_f(k)=|p(k)|-|f(k)|$。$|f(q)|=|f(k)|$ より $u_f(q)+u_f(k)=|p(q)|+|p(h(q))|\in E$（$q\in Q\subseteq D$）。$u_f(q)\in\Sigma$ なので、$u_f(k)\in\Sigma$ なら D-L3 に反する。
  4. （$V$）$B$ と $(Q\cap K)\setminus B$ は互いに素な有限集合なので、[L-0039](2)（閉集合 $B\subseteq$ 開集合 $\mathbb P\setminus((Q\cap K)\setminus B)$）より clopen 集合 $V'$ で $B\subseteq V'$、$V'\cap((Q\cap K)\setminus B)=\emptyset$ となるものがある。$V:=V'\cap K$。$h$ の値は $K$ に入るので $h^{-1}(V)=h^{-1}(V')$ は clopen。$O_V:=O\cap h^{-1}(V)$（clopen）。$k\in K$ なら $k\in O$、$h(k)=k$ なので、$k\in O_V\iff k\in V'$。
  5. （$t$ の選択）$t\in(0,1/2]$ を次を満たすようにとる（有限個の正の上界）。
    (s1) $3t\sup_C|f|<\varepsilon$（$\sup_\emptyset:=0$。$C$ はコンパクトなので有限）。
    (s3) $q\in Q$、$u_f(q)\notin\Sigma$、$u_f(q)<\Theta$ のとき、$\sigma^+(q):=\min\{\sigma\in\Sigma:\sigma\ge u_f(q)\}$ について $3t|f(q)|<\sigma^+(q)-u_f(q)$。（$\Sigma\cap[u_f(q),\Theta)$ は $\theta_k\to\Theta$ より空でなく、$\Sigma$ の集積点は $\Theta$ だけなので最小元があり、$u_f(q)\notin\Sigma$ より右辺は正。）
    (s4) $q\in Q_1$、$|f(q)|>|f(h(q))|$ のとき、$t\le(|f(q)|-|f(h(q))|)/(|f(q)|+|f(h(q))|)$。
  6. （構成）$O_V$ 上 $g_1:=(1-t)f$、$\mathbb P\setminus O_V$ 上 $g_1:=f+t\,c(f,p-f)$。$\varphi(y):=\max(0,|g_1(h(y))|-|g_1(y)|)$、$g:=g_1+\operatorname{sgn}(f)\varphi$。
     - (6a) [L-0341](i)(ii) より、各点で $g_1$ は $f$ と同符号（$f=0$ なら $g_1=0$）で、$(1-t)|f|\le|g_1|\le(1+t)|f|$、$|g_1-f|\le t|f|$。$O_V$ 上の式でも同じ不等式が成り立つ。$g_1$ は clopen 集合 $O_V$ とその補集合の上で連続なので連続。
     - (6b) $f\in F_h$ より $|f(h(y))|\le|f(y)|$ なので $\varphi(y)\le\max(0,(1+t)|f(y)|-(1-t)|f(y)|)=2t|f(y)|$。よって $|g-f|\le3t|f|$ が全ての点で成り立つ。
     - (6c) 連続性：$\varphi$ は連続。$\{f\ne0\}$ は開で、その上で $\operatorname{sgn}f$ は局所定数。$f(y_0)=0$ の点では $|\operatorname{sgn}(f)\varphi|\le\varphi\le2t|f|\to0$。よって $g\in Z$。
     - (6d) $k\in K$ なら $h(k)=k$ より $\varphi(k)=0$、$g(k)=g_1(k)$。
     - (6e) $f(y)\ne0$ なら $g(y)=\operatorname{sgn}(f(y))\max(|g_1(y)|,|g_1(h(y))|)$（6a より $g_1(y)$ は $f(y)$ と同符号）。
  7. （$g\in F_h$）$y\in\mathbb P$、$k:=h(y)$。6d より $g(k)=g_1(k)$。$f(y)\ne0$ なら 6e より $|g(y)|\ge|g_1(k)|=|g(k)|$。$f(y)=0$ なら $|f(k)|\le|f(y)|=0$ より $g_1(k)=0=g(k)$。
  8. （(i)）6b と (s1) より $C$ 上 $|g-f|\le3t\sup_C|f|<\varepsilon$（$C=\emptyset$ なら自明）。
  9. （(ii) の分類）$q\in Q$、$\sigma\in\Sigma$、$u_f(q)\le\sigma$ とする。$\sigma<\Theta$ なので $u_f(q)<\Theta$。
    (a) $u_f(q)\notin\Sigma$：$\sigma\ge\sigma^+(q)$。6b と (s3) より $u_g(q)\le u_f(q)+3t|f(q)|<\sigma^+(q)\le\sigma$。
    (b) $u_f(q)\in\Sigma$：$f(q)=0$ なら $u_f(q)=|p(q)|\in E_1$ となり D-L3 に反するので $f(q)\ne0$。また $u_f(q)\ge\lambda>0$。10、11 で $u_g(q)<u_f(q)\le\sigma$ を示す。
  10. （(b)、$q\in K$）3 の対偶より $q\notin B$。4 より $q\notin V'$、よって $q\notin O_V$ で $g(q)=g_1(q)=f(q)+t\,c(f(q),p(q)-f(q))$（6d）。[L-0341](iii) より $u_g(q)=u_f(q)-t\min(|f(q)|,u_f(q))<u_f(q)$（$f(q)\ne0$、$u_f(q)>0$、$t>0$）。
  11. （(b)、$q\in Q_1$）$k:=h(q)\in K$。1 より $q\notin O$、よって $q\notin O_V$ で、[L-0341](ii) より $|g_1(q)|=|f(q)|+t\,d(f(q),p(q))$。$f\in F_h$ より $|f(q)|\ge|f(k)|$。次で全ての場合が尽くされる。
    (i) $|f(q)|>|f(k)|$：(s4) は $(1+t)|f(k)|\le(1-t)|f(q)|$ と同値。6a より $|g_1(k)|\le(1+t)|f(k)|\le(1-t)|f(q)|\le|g_1(q)|$、よって $\varphi(q)=0$。
    (ii) $|f(q)|=|f(k)|$、$k\in V$：$k\in O_V$ なので $|g_1(k)|=(1-t)|f(k)|=(1-t)|f(q)|\le|g_1(q)|$、$\varphi(q)=0$。
    (iii) $|f(q)|=|f(k)|$、$k\notin V$、$f(q)p(q)\ge0$：$k\notin O_V$ なので $|g_1(k)|=|f(k)|+t\,d(f(k),p(k))$。$p\in F_h$ より $|p(k)|\le|p(q)|$。[L-0341](iv)（$a=f(q)$、$b=p(q)$、$a'=f(k)$、$b'=p(k)$、$|a'|=|a|\ne0$、$|b'|\le|b|$、$ab\ge0$）より $d(f(k),p(k))\le d(f(q),p(q))$、よって $|g_1(k)|\le|g_1(q)|$、$\varphi(q)=0$。
    (iv) $|f(q)|=|f(k)|$、$k\notin V$、$f(q)p(q)<0$：$B\subseteq V$ より $k\notin B$ なので $q$ は衝突型でない。2 の条件のうち $u_f(q)\in\Sigma$、$f(q)p(q)<0$、$|f(q)|=|f(k)|$ は成り立つので、「$f(k)p(k)>0$ かつ $|p(k)|\ge|f(k)|$」が成り立たない。$|f(k)|=|f(q)|\ne0$ で、$f(k)p(k)<0$ なら $d(f(k),p(k))=-|f(k)|$、$p(k)=0$ なら $d=\min(|f(k)|,-|f(k)|)=-|f(k)|$、$f(k)p(k)>0$ かつ $|p(k)|<|f(k)|$ なら $d=|p(k)|-|f(k)|<0$。いずれも $d(f(k),p(k))<0$ で、$k\notin O_V$ なので $|g_1(k)|<|f(k)|=|f(q)|$。また $f(q)p(q)<0$ より $d(f(q),p(q))=-|f(q)|$、$|g_1(q)|=(1-t)|f(q)|<|f(q)|$。6e より $g(q)$ は $f(q)$ と同符号で $|g(q)|=\max(|g_1(q)|,|g_1(k)|)<|f(q)|$。$p(q)$ は $f(q)$ と逆符号（$p(q)\ne0$）なので $u_g(q)=|g(q)|+|p(q)|<|f(q)|+|p(q)|=u_f(q)$。
    (i)(ii)(iii) では $g(q)=g_1(q)$ で、[L-0341](iii) より $u_g(q)=u_f(q)-t\min(|f(q)|,u_f(q))<u_f(q)$。
  12. 9〜11 より (ii) が成り立つ。∎

[計算: record/scratch/R27/P2-pointwise-check.py] は、段 11 の場合分けを、整数値の乱数（同点が多く出る）と (s4) を満たす $t$ で点ごとに確かめたもので、243026 通りで反例なし。証明の根拠ではなく、手計算の確認用である。

### D-L5（条件 $(R^G_p)$）
- 主張: $h$ が (H) を満たすとき、全ての $p\in F_h$ は $M=\mathbb R$、$F=F_h$、$n_0=0$、各 $n$ で $G_n=G'_n=Z$、閾値列は D-L3 のもの、として [L-0340] の条件 $(R^G_p)$ を満たす。
- 依存: D-L1、D-L2、D-L3、D-L4
- 証明:
  1. $G_n=G'_n=Z$ は $Z$ の開集合かつ閉集合で、$p\in G_n\subseteq G'_n$。(4') $g\in G_n$ は自明。
  2. $n\ge0$、$f\in F_h(=F_h\cap G'_n)$、コンパクト集合 $C$、有限集合 $J$ をとる。D-L2 の $p_s\in D_s\setminus C$ と $N=h^{-1}(V')$ をとる（$Q,\varepsilon$ によらない）。
  3. 有限集合 $Q\subseteq D$、$\varepsilon>0$ をとる。D-L4 の $g_0\in F_h$（$f,C,Q,\varepsilon$ に対するもの）をとり、$N$ 上 $p$、$\mathbb P\setminus N$ 上 $g_0$ である写像を $g$ とする。D-L1 より $g\in F_h$。
  4. (1)：$C\cap N=\emptyset$ なので $C$ 上 $g=g_0$、D-L4(i) より $|g-f|<\varepsilon$。
  5. (2)：$p_s\in N$ なので $u_g(p_s)=0<\lambda$。
  6. (3)：$q\in Q$、$\sigma\in\Sigma$、$u_f(q)\le\sigma$。$q\in N$ なら $u_g(q)=0<\lambda\le\sigma$。$q\notin N$ なら $g(q)=g_0(q)$ で D-L4(ii) より $u_g(q)<\sigma$。
  7. $n$ は任意なので $(R^G_p)$ が成り立つ。∎

### D-T（一般形）
- 主張: $K\subseteq\mathbb P$ が空でない閉集合、$h:\mathbb P\to K$ が連続レトラクションで (H) を満たせば、$F_h$ は $Z$ の閉部分空間で、その全ての点が $F_h$ で単一 CP 開近傍基を持ち、$F_h$ は $M_3$ かつ $M_1$（`Proj.IsM1`）である。
- 依存: D-L5、[L-0340]、[L-0047](2)、[L-0005]、[L-0151](1)
- 証明:
  1. $F_h=\bigcap_{x}\{f:|f(x)|\ge|f(h(x))|\}$ で、点の評価は連続 [L-0047](2) なので $F_h$ は閉（[L-0342] 段 26 と同じ。$K$ のコンパクト性は使わない）。
  2. $Z$ は $M_3$ [L-0047](2) なので $F_h$ も $M_3$ [L-0005]。
  3. D-L5 と [L-0340] より、各 $p\in F_h$ は $F_h$ で単一 CP 開近傍基を持つ。
  4. [L-0151](1) より $F_h$ は $M_1$。∎

## 目標の証明（または反例）
本題の $h$（$i$ 偶で $h(x)(i)=x(i)$、$i$ 奇で $0$）について：
1. $h$ は各座標が $x$ の 1 座標だけで決まるので連続。$h(x)$ の奇数座標は $0$ なので $h(h(x))=h(x)$、よって $K=h(\mathbb P)=\{x:x(\text{奇})=0\}$ で $h|_K=\mathrm{id}_K$。$K=\{x:h(x)=x\}$ は閉で空でない。
2. D-L2 段 5 より $h$ は (H) を満たす。
3. D-T より $F_h$ の全ての点は $F_h$ で単一 CP 開近傍基を持ち、$F_h$ は $M_1$ である。

よって標的の主張「$F_h$ は $M_1$ でない」は偽である。

**一般のレトラクションについて。** 像がコンパクトでない連続レトラクション全てに同じ証明が通るとは言えない。この証明が通る範囲は D-T の (H)（どの円筒の像も相対コンパクトでない）である。(H) が破れる円筒 $[s]$ があると、D-L2 段 2 で $h(p_s)\notin h(C)$ となる $p_s\in D_s$ がとれない場合がある（$C\supseteq\operatorname{cl}h([s])$ とすればよい。$\operatorname{cl}h([s])$ はコンパクトで $K$ に含まれ、$h$ はその上で恒等写像なので $h(C)\supseteq h([s])\supseteq h(D_s)$）。そのときは $p_s$ の近くで $g$ を $p$ に近づけるのに $h(p_s)$ での $f$ の制御が要り、[L-0342] ではそれを $G_n$（$K$ 全体での一様な条件）で与えていたが、その開性には $K$ のコンパクト性を使っている（[L-0342] 段 4）。止まる段は D-L2 段 2 である。
- (H) が全ての円筒で破れる例：$K$ がコンパクトな場合（[L-0342] が扱う）。
- 一部の円筒でだけ破れる場合（例：$x(0)=0$ の部分では本題の $h$、$x(0)\ge1$ の部分では $1^\omega$ への定値写像を貼った $h$。$K$ は非コンパクト）については、この草稿の方法でも [L-0342] の方法でもそのままでは示せなかった。ただしこの例は $\mathbb P$ を $h$-飽和な clopen 集合 $[\langle0\rangle]$ と $\mathbb P\setminus[\langle0\rangle]$ に分けると、各部分で D-L5 型と [L-0342] 型の構成ができそうに見える（未確認）。$F_h$ が飽和 clopen 分割の各片の $F$ の積と同相になるかどうかも確かめていない。

## 行き詰まった箇所（あれば）
標的は決着した（偽）。残る問い：
- (H) が一部の円筒でだけ破れる連続レトラクション $h:\mathbb P\to K$（$K$ 閉）について、$F_h$ の全ての点が単一 CP 開近傍基を持つか。必要な主張（未証明）：「$\mathbb P=P_1\sqcup P_2$ が $h$-飽和な clopen 分割で、$h(P_1)$ がコンパクト、$h|_{P_2}$ が (H) 型（$P_2$ の円筒の像が相対コンパクトでない）なら、$F_h$ は $M_1$」。さらに、(H) の成否が円筒ごとに入り組む場合（相対コンパクトな像を持つ円筒の和が飽和 clopen 集合に分けられない場合）は手がかりがない。

## 探索の記録（短く）
- [L-0342] の $G_n$ を、$K\cap D$ 上だけの条件や $h(p_s)$ の点だけの条件に替える案：$K\cap D$ は $K$ で稠密で、そこでの狭義不等式の条件は開にならないので捨てた。
- 代わりに、$p_s$ を $h(p_s)\notin h(C)$ となるように選び、$h$-飽和な clopen 集合上で $g=p$ と貼る方法に替えた（D-L1、D-L2）。これで段 21 と $G_n$ が要らなくなった。
- $G_n$ を外すと $Q\cap K$ の点を別に扱う必要があり、衝突点での縮小と衝突しうる。閾値の和を $E$ から外す条件（D-L3）で処理した。

## 形式化メモ
- 必要な概念：`ContinuousMap` のコンパクト開位相（`ContinuousMap.compactOpen`）、$\mathbb P$ を `ℕ → ℕ`（積位相）で表すこと、clopen 集合（`IsClopen`）、`IsClopen.preimage`。D-L1 は `Set.piecewise` と `IsClopen` による連続性（`ContinuousOn.piecewise` 系）で短く書けそう。
- D-L3 は「開区間から可算集合を除いても空でない」（`Set.Countable` と `Cardinal` または `Set.Countable.dense_compl` 系。宣言名は未検索）。
- D-L4 は [L-0341] の実数補題と点ごとの場合分け。連続性（段 6c、$\operatorname{sgn}f\cdot\varphi$ の連続性）は [L-0342] の形式化と共有できる。
- [L-0340]、[L-0151]、[L-0047](2) は形式未着手なので、主結論の形式化はそれらに依存して「条件付き」になる。
