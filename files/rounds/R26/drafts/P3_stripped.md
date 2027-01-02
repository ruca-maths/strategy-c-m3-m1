# 草稿 R26-P3
## 結果の分類
完全な証明（ただし証明したのは標的の主張の**否定**である。$F_h$ の全ての点が単一 CP 開近傍基を持ち、$F_h$ は $M_1$ である。標的の主張「$F_h$ は $M_1$ でない」は偽。反例は得ていない。）

## 目標（明示形）と SPEC との関係
記号：$\mathbb P=\mathbb N^{\mathbb N}$、$Z:=C_k(\mathbb P,\mathbb R)$（コンパクト開位相）、$K:=2^{\mathbb N}\subseteq\mathbb P$、$h(x)(i):=\min(x(i),1)$、
$$F_h:=\{f\in Z:\ \forall x\in\mathbb P,\ |f(x)|\ge|f(h(x))|\}.$$
**標的の主張 (T)**：$F_h$ は $M_1$ でない。より具体的に、$p|_K$ の零点集合が空でなく $K$ で開でない $p\in F_h$ で、$F_h$ で単一 CP 開近傍基を持たないものがある。

**本草稿の結論**：(T) は偽。より強く、空でない**任意の**コンパクト集合 $K\subseteq\mathbb P$ と**任意の**連続レトラクション $h:\mathbb P\to K$ について、$F_h$ の全ての点は $F_h$ で単一 CP 開近傍基を持ち、$F_h$ は $M_1$（`Proj.IsM1`）である（[D-L4]）。

SPEC との関係：(T) が真なら [L-0109] (i)⇔(ii) と $Z$ の $M_1$ 性 [L-0269] から $(\neg P)$ が出るはずだった。本結果はこの候補を消す（行き止まり）。主定理 $(P)$／$(\neg P)$ のどちらも示さない。同じ証明が通る範囲の外にある $Z$ の閉部分空間を 1 つ「候補」として挙げる（反例とは主張しない）。

## 概略（5〜10行）
1. [L-0327](a) の条件 (4)「$\sup_A u_g<\tau$」を、任意の開集合 $G\ni p$ と閉集合 $G'\supseteq G$ の組「$f\in G'\Rightarrow g\in G$」に置き換えても、証明はそのまま通る（[D-L1]）。
2. $G$ として、$K$ 上で $|f-p|<\tau(\cdot)$ という**場所ごとの**許容幅 $\tau$（$|p|$ が小さい所で $3\tau_0$、大きい所で $\tau_0/2$）をとる。これで「$f(k)=0$ かつ $|f(k)-p(k)|=\tau$」が起きず、$K$ 上で $f$ を $p$ に近づけると必ず厳密に改善する。
3. $g$ は二段で作る。第一段 $g_1$：$f$ を、符号を保ったまま $p$ に向けて $s\min(|f|,|f-p|)$ だけ動かす。ただし $K$ の有限個の「衝突点」の近傍（$K$ の近くの clopen 集合 $O$ の中）では、逆に $(1-s)f$ に縮める。第二段：$g:=\operatorname{sgn}(f)\max(|g_1|,|g_1\circ h|)$（$p_s$ の近傍では $p$ を基にした式）。$h$ がレトラクションなので $K$ 上 $g=g_1$ となり、$g\in F_h$ が自動的に出る。
4. R25 の「止まった一点」（$q\notin K$ で $u_f(q)$ が閾値に等しく、$k=h(q)$ で $p$ に近づけると $|g(k)|$ が増える）では、$u_f(q)+u_f(k)=|p(q)|+|p(k)|$ が $p$ だけで決まる。閾値列をこの可算集合から避けておくと $u_f(k)<\tau(k)$ が厳密に成り立ち、$k$ の近傍で $g_1$ を縮める余裕ができる。縮めても $q$ を含むファイバーは悪化しない。
5. 以上で全ての $p\in F_h$ について [D-L1] の条件が成り立ち、[L-0151](1) から $F_h$ は $M_1$ である。

## 補題と証明

共通の記号（[L-0327] と同じ）：$\mathbb N^{<\mathbb N}$、$|s|$、$[s]$、$x|_n$、$z_s:=s^\frown0^\omega$、$D:=\{z_s\}$、$D_s:=D\cap[s]$。$X=C_k(\mathbb P,M)$、$p\in X$ に対し $u_f(x):=d(f(x),p(x))$。$\Theta$ 閾値列 $0<\lambda<\theta_0<\eta_0<\theta_1<\dots<\Theta$、$\theta_k\to\Theta$、$\Sigma=\{\lambda\}\cup\{\theta_k,\eta_k\}$。

### D-L1
- 台帳との関係：**新規**（[L-0327](a) の一般化。(a) は $G_n=\{\sup_A u<\tau\}$、$G'_n=\{\sup_A u\le\tau\}$ の特別な場合）。
- 主張：$(M,d)$ を空でない可分距離空間、$X:=C_k(\mathbb P,M)$、$F\subseteq X$ を任意の部分集合、$p\in F$ とする。条件 $(R^G_p)$ を次で定める。ある $n_0$ があり、全ての $n\ge n_0$ に対し、$2^{-n}$ 閾値列と、$X$ の開集合 $G_n$ と閉集合 $G'_n$ で $p\in G_n\subseteq G'_n$ を満たすものがあって、次が成り立つ。$f\in F\cap G'_n$、$C\subseteq\mathbb P$ がコンパクト、$J\subseteq\mathbb N^{<\mathbb N}$ が有限ならば、点 $p_s\in D_s\setminus C$（$s\in J$）が存在して、全ての有限集合 $Q\subseteq D$ と $\varepsilon>0$ に対し次の (1)(2)(3)(4') を満たす $g\in F$ がある。(1) $C$ 上 $d(g,f)<\varepsilon$。(2) $s\in J$ で $u_g(p_s)<\lambda$。(3) $q\in Q$、$\sigma\in\Sigma$、$u_f(q)\le\sigma$ ならば $u_g(q)<\sigma$。(4') $g\in G_n$。
  このとき $p$ は部分空間 $F$ で、開集合からなる単一の閉包保存（CP）開近傍基を持つ。
- 依存：[L-0327]（その証明の A〜E。とくに [L-0039]、[L-0062]、[L-0267] を経由）
- 証明：[L-0327] の証明（`ledger/proofs/L-0327.md`）を、$A,\tau$ を使う箇所だけ次のように置き換えて読む。他の段（1〜7、9〜14、16〜19、22、23）は $A,\tau$ を使わないので、そのまま成り立つ。
  1. （定義）$n\ge n_0$ を固定し、$W'_b:=W_b\cap G_n$ とおく。
  2. （段 8 の置き換え）$W_b$ は開（段 5〜7）、$G_n$ は開なので $W'_b$ は開。$u_p\equiv0<\theta_0$ と段 4 より $p\in W_b$、仮定より $p\in G_n$。よって $p\in W'_b$。
  3. （段 15〜20 の置き換え：D′）「$f\in F\cap G'_n$ かつ $T_b\cap\mathrm{Bad}(f)=\emptyset$ なら $f\in\mathrm{cl}_F(F\cap W'_b)$」を示す。段 15 で $C:=M_0\cup K_b$ とおき（元の証明の $\cup A$ は (1) を $A$ 上で得るためだけのもので、以後使われない）、段 15〜17 を同じく行い、$(R^G_p)$ を $f$（$f\in F\cap G'_n$ なので適用できる）、$C$、$J$ と $Q$、$\delta$ に使って $g\in F$ を得る。段 18〜20 の議論は (1)(2)(3) だけを使って $g\in W_b$ を与え、(4') より $g\in G_n$。よって $g\in F\cap W'_b$ で、(1) より $M_0$ 上 $d(g,f)<\varepsilon$。$M_0,\varepsilon$ は任意なので D′ が成り立つ。
  4. （段 21 の置き換え）$\{F\cap W'_b:b\in\mathbb B\}$ が $F$ で CP であることを示す。$\mathbb B'\subseteq\mathbb B$、$f\in F\setminus\bigcup_{b\in\mathbb B'}\mathrm{cl}_F(F\cap W'_b)$ とする。$f\notin G'_n$ なら $X\setminus G'_n$ は $f$ の開近傍で、$G_n\subseteq G'_n$ より全ての $W'_b$ と交わらない。$f\in G'_n$ なら、D′ の対偶より全ての $b\in\mathbb B'$ で $T_b\cap\mathrm{Bad}(f)\ne\emptyset$ なので、段 C（9〜14）の開近傍 $V$ は全ての $W_b\supseteq W'_b$ と交わらない。いずれの場合も $f\notin\mathrm{cl}_F\bigcup_{b\in\mathbb B'}(F\cap W'_b)$。
  5. （段 22・23）$W^n_b:=W_b\cap G_n$ として同じ族 $\mathcal U$ をとる。段 22 は $W^n_b\subseteq W_b\subseteq\{u<2^{-n}\text{ on }K_b\}$（段 4）だけを使い、段 23 は $W^n_b\subseteq W_b$ と上の 4 だけを使うので、そのまま成り立つ。∎

### D-L2
- 台帳との関係：**新規**（実数の初等的な補題。[L-0329] の証明の (I) で使われた $c(a,v)$ の性質を整理したもの）。
- 主張：$c(a,v):=\max(-|a|,\min(|a|,v))$（$a,v\in\mathbb R$）とおく。$a,b\in\mathbb R$、$s\in[0,1/2]$ とし、$w:=a+s\,c(a,b-a)$、$w':=(1-s)a$ とおく。
  (i) $c$ は連続で、$|c(a,b-a)|=\min(|a|,|b-a|)$。$a=0$ なら $w=w'=0$。
  (ii) $a\ne0$ なら $w,w'$ は $a$ と同符号で、$|w|=|a|+s\,d(a,b)$、$|w'|=(1-s)|a|$。ここで
  $d(a,b):=\min(|a|,|b|-|a|)$（$ab\ge0$ のとき）、$d(a,b):=-|a|$（$ab<0$ のとき）。とくに $-|a|\le d(a,b)\le|a|$、$(1-s)|a|\le|w|\le(1+s)|a|$。
  (iii) $|w-b|=|a-b|-s\min(|a|,|a-b|)$、$|w'-b|\le|a-b|+s|a|$。
  (iv) $a,a',b,b'\in\mathbb R$、$|a|=|a'|\ne0$、$|b'|\le|b|$、$ab\ge0$ なら $d(a',b')\le d(a,b)$。
- 依存：なし（[標準: 実数の絶対値と三角不等式]）
- 証明：
  1. (i) $c(a,v)$ は $v$ を区間 $[-|a|,|a|]$ に切り詰めたもので、$(a,v)$ について連続。$|c(a,v)|=\min(|a|,|v|)$。$a=0$ なら区間は $\{0\}$。
  2. (ii) $|s\,c|\le|a|/2<|a|$ より $w$ は $a$ と同符号、$|w|=|a|+s\,c\operatorname{sgn}(a)$。$a>0$ の場合に $e:=c(a,b-a)$ を計算する（$a<0$ は $(a,b)\mapsto(-a,-b)$ で同じ）。$b\ge0$ のとき：$b\ge a$ なら $e=\min(a,b-a)$、$0\le b<a$ なら $-a\le b-a<0$ より $e=b-a=\min(a,b-a)$。いずれも $e=\min(|a|,|b|-|a|)$。$b<0$ のとき：$b-a<-a$ より $e=-a=-|a|$。$w'$ は明らか。$|d|\le|a|$ は $|c|\le|a|$ から。
  3. (iii) $c(a,b-a)$ は $b-a$ と同符号（または $0$）で大きさ $\min(|a|,|b-a|)\le|b-a|$ なので、$w$ は線分 $[a,b]$ 上で $a$ から距離 $s\min(|a|,|b-a|)$ の点。後半は三角不等式。
  4. (iv) $d(a,b)=\min(|a|,|b|-|a|)$。$a'b'\ge0$ なら $d(a',b')=\min(|a|,|b'|-|a|)\le\min(|a|,|b|-|a|)$。$a'b'<0$ なら $d(a',b')=-|a|\le\min(|a|,|b|-|a|)$（$|b|\ge0$）。∎

### D-L3
- 台帳との関係：**新規**（[L-0329](1) の一般化。(I)(II) の場合分けを使わない）。
- 主張：$\mathbb P=\mathbb N^{\mathbb N}$、$K\subseteq\mathbb P$ を空でないコンパクト集合、$h:\mathbb P\to K$ を連続なレトラクション（$h|_K=\mathrm{id}_K$）とし、$F_h:=\{f\in C_k(\mathbb P,\mathbb R):\forall x\in\mathbb P,\ |f(x)|\ge|f(h(x))|\}$ とする。このとき全ての $p\in F_h$ は、$M=\mathbb R$、$F=F_h$ として [D-L1] の条件 $(R^G_p)$（$n_0=0$）を満たす。
- 依存：[D-L2]、[L-0039]（(2) clopen 分離、(3) コンパクト集合は $K_b$ に含まれる）、[L-0047](2)（基本近傍 $B(f;K,\varepsilon)$）
- 証明：$p\in F_h$ を固定する。$u_f:=|f-p|$。$p\in F_h$ より
  $$(\ast)\qquad |p(y)|\ge|p(h(y))|\quad(y\in\mathbb P).$$
  **(A) $n$ ごとの選択。** $n\in\mathbb N$、$\Theta:=2^{-n}$、$\tau_0:=\Theta/32$ とする。
  1. 可算集合 $E_1:=\{|p(q)|:q\in D\}$、$E:=\{|p(q)|+|p(h(q))|:q\in D\}$、$E^\ast:=E_1\cup(E-3\tau_0)\cup(E-\tau_0/2)$ をとる（$D$ は可算）。
  2. 閾値列を、$\lambda\in(\Theta/2,5\Theta/8)\setminus E^\ast$、$\theta_k\in(\Theta(1-2^{-k-2}),\Theta(1-2^{-k-2})+\Theta2^{-k-4})\setminus E^\ast$、$\eta_k\in(\theta_k,\Theta(1-2^{-k-3}))\setminus E^\ast$ と選ぶ（空でない開区間から可算集合を除いた残りは空でない）。$\lambda<5\Theta/8<3\Theta/4<\theta_0$、$\eta_k<\Theta(1-2^{-k-3})<\theta_{k+1}$、$\theta_k\to\Theta$ なので $\Theta$ 閾値列であり、$\Sigma\cap E^\ast=\emptyset$。また $\lambda>\Theta/2=16\tau_0$。
  3. $\{x\in K:|p(x)|\le\tau_0\}$ は $\mathbb P$ の閉集合（$K$ はコンパクトで閉）で、開集合 $\{x:|p(x)|<2\tau_0\}$ に含まれる。[L-0039](2) より clopen 集合 $V_1$ で間に入るものがある。$\hat\tau:\mathbb P\to\mathbb R$ を $V_1$ 上 $3\tau_0$、$\mathbb P\setminus V_1$ 上 $\tau_0/2$ と定める（連続）。$k\in K$ について、$k\in V_1$ なら $|p(k)|<2\tau_0$、$k\notin V_1$ なら $|p(k)|>\tau_0$。
  4. $G_n:=\{f\in Z:\forall k\in K,\ u_f(k)<\hat\tau(k)\}$、$G'_n:=\{f\in Z:\forall k\in K,\ u_f(k)\le\hat\tau(k)\}$。$f\in G_n$ なら $\delta:=\min_K(\hat\tau-u_f)>0$（$K$ コンパクト、連続関数の最小）で $B(f;K,\delta)\subseteq G_n$ なので $G_n$ は開 [L-0047](2)。$f\notin G'_n$ なら $u_f(k)>\hat\tau(k)$ となる $k$ があり、$\{g:|g(k)-p(k)|>\hat\tau(k)\}$ は $f$ の開近傍で $G'_n$ と交わらないので $G'_n$ は閉。$u_p=0$ より $p\in G_n\subseteq G'_n$。
  5. $f\in G'_n$ の基本性質：(a) $K$ 上 $u_f\le3\tau_0<\lambda$。(b) $k\in K$、$u_f(k)=\hat\tau(k)$ なら $f(k)\ne0$。実際 $f(k)=0$ なら $u_f(k)=|p(k)|$ で、$k\in V_1$ なら $|p(k)|<2\tau_0<3\tau_0$、$k\notin V_1$ なら $|p(k)|>\tau_0>\tau_0/2$。

  **(B) $p_s$ の選択。** $f\in F_h\cap G'_n$、コンパクト集合 $C$、有限集合 $J$ をとる。
  6. [L-0039](3) より $C\cup K\subseteq K_a$ となる $a\in\mathbb N^{\mathbb N}$ がある。$p_s:=s^\frown(a(|s|)+1)^\frown0^\omega\in D_s\setminus K_a\subseteq D_s\setminus(C\cup K)$。

  **(C) $g$ の構成。** 有限集合 $Q\subseteq D$ と $\varepsilon>0$ をとる。
  7. （$U$）$X_0:=\{p_s:s\in J\}$（有限）の各点 $x$ に clopen 集合 $U_x\ni x$ を、$C\cup K$ と交わらず、互いに素で、$U_x$ 上 $|p-p(x)|<\lambda/8$、さらに $p(x)\ne0$ なら $U_x$ 上 $|p-p(x)|<|p(x)|/2$（したがって $p$ は $U_x$ 上で $p(x)$ と同符号）となるようにとる（$x\notin C\cup K$、$p$ の連続性、[L-0039](1) の clopen 基）。$U:=\bigcup_xU_x$（clopen、$J=\emptyset$ なら空）。
  8. （$O$）$Q_1:=Q\setminus(K\cup U)$（有限、$K$ と交わらない）。[L-0039](2)（閉集合 $K$ ⊆ 開集合 $\mathbb P\setminus Q_1$）より clopen 集合 $O$ で $K\subseteq O$、$O\cap Q_1=\emptyset$ となるものがある。
  9. （衝突点の集合 $B$）$q\in Q_1$ が**衝突型**であるとは、$k:=h(q)$ について次の全てが成り立つことをいう：$u_f(q)\in\Sigma$、$f(q)p(q)<0$、$|f(q)|=|f(k)|$、$f(k)p(k)>0$、$|p(k)|\ge|f(k)|$。$B:=\{h(q):q\in Q_1\text{ は衝突型}\}\subseteq K$（有限）。
  10. （$B$ の点では余裕がある）$q$ が衝突型、$k=h(q)$、$\sigma:=u_f(q)$ とする。$f(q),p(q)$ は逆符号なので $u_f(q)=|f(q)|+|p(q)|$。$f(k),p(k)$ は同符号で $|p(k)|\ge|f(k)|$ なので $u_f(k)=|p(k)|-|f(k)|$。$|f(q)|=|f(k)|$ より $u_f(k)=|p(q)|+|p(k)|-\sigma=c_q-\sigma$（$c_q:=|p(q)|+|p(h(q))|\in E$）。もし $u_f(k)=\hat\tau(k)\in\{3\tau_0,\tau_0/2\}$ なら $\sigma\in E-3\tau_0$ か $\sigma\in E-\tau_0/2$ となり、$\Sigma\cap E^\ast=\emptyset$ に反する。$f\in G'_n$ より $u_f(k)\le\hat\tau(k)$ なので、$u_f(k)<\hat\tau(k)$。
  11. （$V$）$B\ne\emptyset$ なら $\delta_V:=\frac12\min_{k\in B}(\hat\tau(k)-u_f(k))>0$、$B=\emptyset$ なら $\delta_V:=1$。$W_V:=\{x\in\mathbb P:u_f(x)<\hat\tau(x)-\delta_V\}$ は開で $B\subseteq W_V$。[L-0039](2)（有限集合 $B$ ⊆ $W_V$）より clopen 集合 $V'$ で $B\subseteq V'\subseteq W_V$ となるものがあり、$V:=V'\cap K$ とおく（$B=\emptyset$ なら $V':=\emptyset$）。$h^{-1}(V)=h^{-1}(V')$ は clopen（$h$ は $K$ への連続写像）。
  12. （$s$ の選択）$s\in(0,1/2]$ を、次の有限個の条件を全て満たすようにとる（各右辺は正）。
     - (s1) $3s\sup_C|f|<\varepsilon$（$\sup_\emptyset:=0$）。
     - (s2) $s\sup_K|f|<\min(\tau_0,\delta_V)$。
     - (s3) $q\in Q_1$、$u_f(q)\notin\Sigma$、$u_f(q)<\Theta$ のとき、$\sigma^+(q):=\min\{\sigma\in\Sigma:\sigma\ge u_f(q)\}$ について $3s|f(q)|<\sigma^+(q)-u_f(q)$。（$\Sigma\cap[u_f(q),\Theta)$ は空でなく、$\Theta$ 以外に集積点を持たないので最小元がある。$u_f(q)\notin\Sigma$ より右辺は正。）
     - (s4) $q\in Q_1$、$|f(q)|>|f(h(q))|$ のとき、$s\le(|f(q)|-|f(h(q))|)/(|f(q)|+|f(h(q))|)$。
  13. （第一段）$O_V:=O\cap h^{-1}(V)$（clopen）とし、
  $$g_1:=(1-s)f\ \text{（$O_V$ 上）},\qquad g_1:=f+s\,c(f,p-f)\ \text{（$\mathbb P\setminus O_V$ 上）}.$$
  clopen 分割の各片で連続なので $g_1$ は連続 [D-L2](i)。$K\subseteq O$ と $h|_K=\mathrm{id}$ より $K\cap O_V=V$。[D-L2](ii) より、各点で $g_1$ は $f$ と同符号（$f=0$ なら $g_1=0$）で $(1-s)|f|\le|g_1|\le(1+s)|f|$。
  14. （第二段）$\varphi(y):=\max(0,|g_1(h(y))|-|g_1(y)|)$ とし、
  $$g:=g_1+\operatorname{sgn}(f)\,\varphi\ \text{（$\mathbb P\setminus U$ 上）},$$
  $U_x$ 上では、$p(x)\ne0$ なら $g:=\epsilon_x\max(|p|,|g_1\circ h|)$（$\epsilon_x:=\operatorname{sgn}p(x)$）、$p(x)=0$ なら $g:=\max(p,|g_1\circ h|)$ とする。
  15. （連続性）$U_x$ 上の式は連続。$\mathbb P\setminus U$ 上：$\varphi$ は連続。$f(y)=0$ なら $|f(h(y))|\le|f(y)|=0$（$f\in F_h$）より $g_1(h(y))=0=g_1(y)$、$\varphi(y)=0$。$\{f\ne0\}$ 上では $\operatorname{sgn}f$ は局所定数なので $\operatorname{sgn}(f)\varphi$ は連続。$f(y_0)=0$ の点では $|\operatorname{sgn}(f)\varphi|\le\varphi\to\varphi(y_0)=0$ なので連続。$U$ は clopen なので $g\in Z$。
  16. （$K$ 上 $g=g_1$）$k\in K$ なら $k\notin U$ で、$h(k)=k$ より $\varphi(k)=0$。

  **(D) 検証。**
  17. （$g\in F_h$）$y\in\mathbb P$、$k:=h(y)\in K$ とする。16 より $g(k)=g_1(k)$。$y\notin U$ かつ $f(y)\ne0$ なら、13 より $g_1(y)$ は $f(y)$ と同符号なので $g(y)=\operatorname{sgn}(f(y))\max(|g_1(y)|,|g_1(k)|)$、よって $|g(y)|\ge|g_1(k)|=|g(k)|$。$y\notin U$ かつ $f(y)=0$ なら 15 より $g_1(k)=0$ で両辺 $0$。$y\in U_x$ なら定義から $|g(y)|\ge|g_1(k)|$。
  18. （$\mathbb P\setminus U$ 上の評価 $|g-f|\le3s|f|$）$|g_1-f|\le s|f|$（13）、$\varphi(y)\le(1+s)|f(h(y))|-(1-s)|f(y)|\le2s|f(y)|$（13 と $f\in F_h$）。
  19. （(1)）$C\cap U=\emptyset$ なので 18 と (s1) より $C$ 上 $|g-f|<\varepsilon$。
  20. （(4')：$K$ 上 $u_g<\hat\tau$）$k\in K$。$k\notin V$ なら $g(k)=f(k)+s\,c(f(k),p(k)-f(k))$ で、[D-L2](iii) より $u_g(k)=u_f(k)-s\min(|f(k)|,u_f(k))$。$u_f(k)<\hat\tau(k)$ ならよい。$u_f(k)=\hat\tau(k)$ なら 5(b) より $f(k)\ne0$、$u_f(k)>0$ なので厳密に減り $u_g(k)<\hat\tau(k)$。$k\in V$ なら $g(k)=(1-s)f(k)$、[D-L2](iii) と 11、(s2) より $u_g(k)\le u_f(k)+s|f(k)|<\hat\tau(k)-\delta_V+\delta_V=\hat\tau(k)$。よって $g\in G_n$。系として $K$ 上 $u_{g_1}=u_g<\hat\tau\le3\tau_0$。
  21. （$U$ 上 $u_g<\lambda$）$y\in U_x$、$k:=h(y)$、$m:=|g_1(k)|$。20 より $m\le|p(k)|+u_{g_1}(k)<|p(k)|+3\tau_0$。$p(x)\ne0$ のとき：$U_x$ 上 $p=\epsilon_x|p|$ なので $u_g(y)=\max(|p(y)|,m)-|p(y)|=\max(0,m-|p(y)|)\le\max(0,m-|p(k)|)<3\tau_0<\lambda$（$(\ast)$）。$p(x)=0$ のとき：$U_x$ 上 $|p|<\lambda/8$、$(\ast)$ より $|p(k)|\le|p(y)|<\lambda/8$。$g(y)=p(y)$ なら $u_g(y)=0$、そうでなければ $u_g(y)=m-p(y)\le m+|p(y)|<\lambda/4+3\tau_0<\lambda$（$3\tau_0<\lambda/4$ は $\lambda>16\tau_0$ から）。
  22. （(2)）$p_s\in U$ なので 21 より $u_g(p_s)<\lambda$。
  23. （(3)）$q\in Q$、$\sigma\in\Sigma$、$u_f(q)\le\sigma$ とする。
     - $q\in U$：21 より $u_g(q)<\lambda\le\sigma$。
     - $q\in K$：20 より $u_g(q)<\hat\tau(q)\le3\tau_0<\lambda\le\sigma$。
     - $q\in Q_1$、$u_f(q)\notin\Sigma$：$\sigma\ge u_f(q)$ かつ $\sigma<\Theta$ より $u_f(q)<\Theta$ で $\sigma\ge\sigma^+(q)$。18 と (s3) より $u_g(q)\le u_f(q)+3s|f(q)|<\sigma^+(q)\le\sigma$。
     - $q\in Q_1$、$u_f(q)\in\Sigma$：24 で $u_g(q)<u_f(q)\le\sigma$ を示す。
  24. （止まった一点の処理）$q\in Q_1$、$u_f(q)\in\Sigma$、$k:=h(q)$ とする。$f(q)=0$ なら $u_f(q)=|p(q)|\in E_1$ で $\Sigma\cap E_1=\emptyset$ に反するので、$f(q)\ne0$、$u_f(q)>0$。$q\notin O$（8）なので $g_1(q)=f(q)+s\,c(f(q),p(q)-f(q))$、[D-L2](ii) より $|g_1(q)|=|f(q)|+s\,d(f(q),p(q))$。次の場合分けは網羅的である（$|f(q)|\ge|f(k)|$ は $f\in F_h$ から）。
     - (i) $|f(q)|>|f(k)|$：(s4) より $|g_1(k)|\le(1+s)|f(k)|\le(1-s)|f(q)|\le|g_1(q)|$ なので $\varphi(q)=0$。
     - (ii) $|f(q)|=|f(k)|$、$k\in V$：$|g_1(k)|=(1-s)|f(k)|=(1-s)|f(q)|\le|g_1(q)|$（[D-L2](ii) の $d\ge-|a|$）なので $\varphi(q)=0$。
     - (iii) $|f(q)|=|f(k)|$、$k\notin V$、$f(q)p(q)\ge0$：$k\notin O_V$ より $|g_1(k)|=|f(k)|+s\,d(f(k),p(k))$。[D-L2](iv)（$a=f(q)$、$b=p(q)$、$a'=f(k)$、$b'=p(k)$、$|b'|\le|b|$ は $(\ast)$）より $d(f(k),p(k))\le d(f(q),p(q))$、よって $\varphi(q)=0$。
     - (iv) $|f(q)|=|f(k)|$、$k\notin V$、$f(q)p(q)<0$：$k\notin B$ なので $q$ は衝突型でなく、9 の条件のうち「$f(k)p(k)>0$ かつ $|p(k)|\ge|f(k)|$」が成り立たない。$f(k)\ne0$ なので、[D-L2](ii) の定義から $d(f(k),p(k))<0$（$f(k)p(k)<0$ なら $-|f(k)|$、$p(k)=0$ なら $\min(|f(k)|,-|f(k)|)$、$f(k)p(k)>0$ かつ $|p(k)|<|f(k)|$ なら $|p(k)|-|f(k)|$）。よって $|g_1(k)|<|f(k)|=|f(q)|$。一方 $|g_1(q)|=(1-s)|f(q)|$。17 の式より $g(q)$ は $f(q)$ と同符号で $(1-s)|f(q)|\le|g(q)|=\max(|g_1(q)|,|g_1(k)|)<|f(q)|$。$p(q)\ne0$ は $f(q)$ と逆符号なので $u_g(q)=|g(q)|+|p(q)|<|f(q)|+|p(q)|=u_f(q)$。
     (i)(ii)(iii) では $g(q)=g_1(q)$ で、[D-L2](iii) より $u_g(q)=u_f(q)-s\min(|f(q)|,u_f(q))<u_f(q)$。
  25. 以上 (1)(2)(3)(4') が成り立ち、$p_s$ は $Q,\varepsilon$ の前に選ばれている。$n\ge n_0=0$ は任意なので $(R^G_p)$ が成り立つ。∎

### D-L4
- 台帳との関係：**新規**（[L-0329](2) の一般化。$K=\{x_*\}$ のとき [L-0329](2)）。
- 主張：空でない任意のコンパクト集合 $K\subseteq\mathbb P$ と任意の連続レトラクション $h:\mathbb P\to K$ について、$F_h$（[D-L3] の定義）は $Z=C_k(\mathbb P,\mathbb R)$ の閉部分空間で、全ての点が $F_h$ で単一 CP 開近傍基を持ち、`Proj.IsM1`（$M_1$）である。とくに $K=2^{\mathbb N}$、$h(x)(i)=\min(x(i),1)$ のときも成り立つ。
- 依存：[D-L1]、[D-L3]、[L-0047](2)、[L-0005]、[L-0151](1)
- 証明：
  1. $F_h=\bigcap_{x}\{f:|f(x)|\ge|f(h(x))|\}$ で、点の評価 $f\mapsto f(x)$ は連続 [L-0047](2) なので各集合は閉、$F_h$ は閉。
  2. $Z$ は $M_3$ [L-0047](2)、よって $F_h$ も $M_3$ [L-0005]。
  3. 各 $p\in F_h$ は [D-L3] により $(R^G_p)$ を満たし、[D-L1] により $F_h$ で単一 CP 開近傍基を持つ。
  4. [L-0151](1) より $F_h$ は $M_1$。
  5. $K=2^{\mathbb N}$ はコンパクト（[L-0039](3)、$K=K_{\mathbf 1}$ で閉）。$h$ は各座標が $x(i)$ だけで決まるので連続、値は $K$ に入り、$x\in K$ なら $h(x)=x$。∎

## 目標の証明（または反例）
**(T) の反証。** [D-L4] を $K=2^{\mathbb N}$、$h(x)(i)=\min(x(i),1)$ に使うと、$F_h$ の全ての点（とくに $p|_K$ の零点集合が空でなく $K$ で開でない点も）が単一 CP 開近傍基を持ち、$F_h$ は $M_1$ である。よって (T) は偽。
（標的の型の点は実在する。例：$p:=p_0\circ h$、$p_0(k):=\sum_i k(i)2^{-i}$。$h\circ h=h$ より $|p(x)|=|p(h(x))|$ で $p\in F_h$、$p|_K$ の零点集合は $\{0^\omega\}$ で $K$ で開でない。[D-L3] はこの点も覆う。）

**同じ証明が通る範囲（定理の形）。** [D-L4]：$K\subseteq\mathbb P$ が空でないコンパクト集合で、$h:\mathbb P\to K$ が連続なレトラクションなら、$\{f:\forall x,\ |f(x)|\ge|f(h(x))|\}$ は $M_1$。証明で使ったのは、(a) $h(\mathbb P)\subseteq K$ かつ $h|_K=\mathrm{id}$（第二段の補正が $K$ 上で消え、$g(h(y))=g_1(h(y))$ となる。16・17）、(b) $K$ のコンパクト性（$G_n$ の開性、$p_s\notin K$、20 の最大値）、(c) $\mathbb P$ の clopen 分離 [L-0039](2) である。

**範囲外の候補（反例とは書かない）。** 左シフト $\sigma:\mathbb P\to\mathbb P$、$\sigma(x)(i):=x(i+1)$ について
$$F_\sigma:=\{f\in Z:\ \forall x\in\mathbb P,\ |f(x)|\ge|f(\sigma(x))|\}.$$
これは 1 と同じ理由で $Z$ の閉部分空間で、[L-0047](2)・[L-0005] より $M_3$。$\sigma$ はレトラクションでなく（$\sigma\circ\sigma\ne\sigma$）、像は $\mathbb P$ 全体でコンパクトでないので、(a)(b) がともに外れる。第二段の補正 $g=\operatorname{sgn}(f)\max(|g_1|,|g_1\circ\sigma|)$ は $g(\sigma y)$ 自身も補正されるので $|g(y)|\ge|g(\sigma y)|$ を与えず、補正は無限の鎖 $y,\sigma y,\sigma^2y,\dots$ に沿って伝播する。$F_\sigma$ が $M_1$ かどうかは示していない。

## 行き詰まった箇所（あれば）
標的 (T) の方向（非 $M_1$ の証明）は、上の反証で閉じた。残るのは次。
- $F_\sigma$（左シフト）の $M_1$ 性：自己完結した問い「$F_\sigma$ の点 $\mathbf 0$ は単一 CP 開近傍基を持つか」。$p=\mathbf 0$ では $g=(1-\eta)f$ が使える（$|g|$ を一様に縮めれば条件が保たれ、$\mathbf 0$ に近づく）ので、[L-0329](I) と同様に通る見込みがある（未確認）。難しいのは $p\ne\mathbf 0$ で $|p|$ が $\sigma$ の鎖に沿って減少しきらない点と推測する（未確認）。
- [D-L1] で得た一般化は、$F$ の「場所ごとの許容幅」を使う他の部分空間にも使える可能性がある（未確認）。

## 探索の記録（短く）
- $A=K$、一定の $\tau$ で [L-0327] をそのまま使う方法：$f(k)=0$、$|p(k)|=\tau$ の点で $u_f(k)=\tau$ のまま動かせず (4) が破れる。$|p|(K)$ が区間を含むと、どの $\tau$ もこれを避けられないので捨てた。→ [D-L1] で場所ごとの $\hat\tau$ にした。
- $g_1=(1-s)f+sp$（凸結合）を全域で使う方法：$fp<0$ の領域で $g_1$ が $0$ を横切り、膨らませる向きが不連続になる。→ 符号を保つ切り詰め $c(f,p-f)$ に替えた。
- 衝突点のファイバーで同じ $s$ を使って $k$ を遠ざける方法：$q$ も遠ざかり $u_g(q)$ が増える。→ $K$ の近傍 $O$ だけで縮め、$O$ を $Q_1$ から離した。
- R25 の推測「$\sigma+\sigma'\ne|p(q)|+|p(h(q))|$ で衝突を回避」は、実際には $u_f(k)\le\hat\tau<\lambda$ なので $u_f(k)$ は閾値になりえず、必要だったのは $\sigma+\hat\tau(k)\notin E$ の回避だった。

## 形式化メモ
- 必要な概念：`ContinuousMap`、コンパクト開位相（`ContinuousMap.compactOpen`）、`IsClopen`、`IsCompact.exists_isMinOn`（$G_n$ の開性）、`max`/`min`/`SignType.sign` または `Real.sign`。
- 難所：(1) [D-L1] は [L-0327](a) の証明の再利用なので、[L-0327] を形式化するときに、条件 (4) を開集合 $G$・閉集合 $G'$ の組で抽象化した形で書いておけば両方が一度に済む。(2) $\operatorname{sgn}(f)\varphi$ の連続性は Mathlib の `Real.sign` が $0$ で不連続なので、$\varphi$ が $\{f=0\}$ で消えることを使う専用の補題が要る（`continuous_iff_continuousAt` で点ごとに）。(3) 閾値列の「可算集合を避けて選ぶ」は `Set.Countable` と `Cardinal.mk_Ioo_real` 等で出せるはず（名前は未確認）。(4) clopen 分割上の貼り合わせは `ContinuousMap.piecewise` 系か `Continuous.if` で書ける（名前は未確認）。
