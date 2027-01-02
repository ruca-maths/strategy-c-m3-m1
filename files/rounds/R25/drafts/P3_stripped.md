# 草稿 R25-P3

## 結果の分類
部分結果。反例は作れていません。「$F$ が $M_1$ になる」側の条件を 3 つ証明しました。どれも非形式の草稿で、未検証です。

## 目標（明示形）と SPEC との関係
目標：$Z=C_k(\mathbb P,\mathbb R)$（$\mathbb P=\mathbb N^{\mathbb N}$、コンパクト開位相）の閉部分空間 $F$ で `¬Proj.IsM1(F)` となるものが存在する。$F$ は [L-0047](2)、[L-0005] より $M_3$ なので、存在すれば SPEC の $\neg P$ が出ます。$\neg P$ より強い（途中の）主張で、本草稿では示していません。

## 概略
- D-L1：[L-0282] の $(S_p)$ を真に弱めた十分条件 $(R_p)$。コンパクトな「錨集合」$A$ を許す。
- D-L2：clopen 集合上の貼り合わせで閉じた $F\subseteq C_k(\mathbb P,M)$（$M$ は可分距離化可能。閉性は不要）は全て $M_1$。$x$ ごとに値域が変わる型 $f(x)\in S_x$（$S_x$ は任意の部分集合）を含む。
- D-L3：値を大域的に結びつける閉部分空間 $\{f:|f(x)|\ge|f(h(x))|\}$ の、ある 2 種類の点は単一 CP 開近傍基を持つ。$h$ が定値なら全空間が $M_1$。この定値の例では $(S_{\mathbf 0})$ はどの $r$ でも壊れる。

## 補題と証明

### 共通の記号
$\mathbb N=\{0,1,2,\dots\}$。有限列 $s$ の長さは $|s|$、円筒は $[s]$、始切片は $x|_n$、$s\subseteq t$ は「$s$ は $t$ の始切片（等号を含む）」。$z_s:=s^\frown0^\omega$、$D:=\{z_s:s\in\mathbb N^{<\mathbb N}\}=\{d_0,d_1,\dots\}$（重複を許す列挙）、$D_s:=D\cap[s]=\{y^s_0,y^s_1,\dots\}$（単射な番号づけを固定。可算無限で $[s]$ で稠密）。$\mathbb B$ は非減少列 $b\in\mathbb N^{\mathbb N}$ の全体、$K_b:=\prod_i\{0,\dots,b(i)\}$、$T_b:=\{s:\forall i<|s|,\ s(i)\le b(i)\}$。
$(M,d)$ は空でない可分距離空間、$X:=C_k(\mathbb P,M)$、$p\in X$、$u_f(x):=d(f(x),p(x))$。
**$\Theta$ 閾値列**とは、$0<\lambda<\theta_0<\eta_0<\theta_1<\eta_1<\cdots<\Theta$、$\theta_k\to\Theta$ を満たす実数列。$\Sigma:=\{\lambda\}\cup\{\theta_k,\eta_k:k\in\mathbb N\}$。

### D-L1
（新規。[L-0282] と [L-0310] の一般化。$(R_p)$ を仮定にした形は台帳にない。）

- 主張: $F\subseteq X$（任意の部分集合）、$p\in F$ とする。次の $(R_p)$ を仮定する。
 $(R_p)$：ある $n_0$ があり、全ての $n\ge n_0$ に対し、$2^{-n}$ 閾値列、コンパクト集合 $A\subseteq\mathbb P$（空を許す）、$\tau>0$ があって次が成り立つ。$f\in F$ が $\sup_Au_f\le\tau$（$\sup_\emptyset=0$）を満たし、$C\subseteq\mathbb P$ がコンパクト、$J\subseteq\mathbb N^{<\mathbb N}$ が有限ならば、点 $p_s\in D_s\setminus C$（$s\in J$）が存在して、全ての有限集合 $Q\subseteq D$ と $\varepsilon>0$ に対し次の $g\in F$ がある。(1) $C$ 上 $d(g,f)<\varepsilon$。(2) $s\in J$ で $u_g(p_s)<\lambda$。(3) $q\in Q$、$\sigma\in\Sigma$、$u_f(q)\le\sigma$ なら $u_g(q)<\sigma$。(4) $\sup_Au_g<\tau$。
 このとき $p$ は部分空間 $F$ で単一の閉包保存（CP）開近傍基を持つ。
- 依存: [L-0039], [L-0062], [L-0267]
- 証明:

**準備。** $n\ge n_0$ を固定し、$\Theta=2^{-n}$ と $(R_p)$ の閾値列、$A$、$\tau$ をとる。$L^k_s:=\{f\in X:\exists m,\ u_f(y^s_m)<\lambda\land\forall i<m,\ u_f(y^s_i)<\eta_k\}$。$\kappa_f:\mathbb N^{<\mathbb N}\to\mathbb N$ を、空列で $0$、$f\in L^{\kappa_f(s)}_s$ なら $\kappa_f(s^\frown j)=\kappa_f(s)+1$、そうでなければ $\kappa_f(s)$ と定める。$W_b$ を、(W1) $\forall s\in T_b,\ u_f(z_s)<\theta_{\kappa_f(s)}$、(W2) $\forall x\in K_b,\ \exists m,\ u_f(x)<\theta_{\kappa_f(x|_m)}$ を満たす $f\in X$ の全体とし、$W'_b:=\{f\in W_b:\sup_Au_f<\tau\}$ とする。また $N^k_s:=\{f:\exists m,\ u_f(y^s_m)>\eta_k\land\forall i<m,\ u_f(y^s_i)>\lambda\}$、$\bar\kappa_f$ を、空列で $0$、$f\notin N_s^{\bar\kappa_f(s)}$ なら $\bar\kappa_f(s^\frown j)=\bar\kappa_f(s)+1$、そうでなければ $\bar\kappa_f(s)$ と定め、$\mathrm{Bad}(f):=\{s:u_f(z_s)>\theta_{\bar\kappa_f(s)}\}$ とする。

A. 基本事実。
 1. $T_b$ は始切片で閉じ、$s\in T_b\Rightarrow z_s\in K_b$、$x\in K_b\Rightarrow\forall m,\ x|_m\in T_b$。$f\mapsto u_f(y)$ は連続なので $L^k_s,N^k_s$ は開。[標準: 点の評価の連続性]
 2. $L^k_s\cap N^k_s=\emptyset$。$L$ の証人を $m$、$N$ の証人を $m'$ とする。$m'<m$ なら $u_f(y^s_{m'})$ が $<\eta_k$ かつ $>\eta_k$、$m'>m$ なら $u_f(y^s_m)$ が $<\lambda$ かつ $>\lambda$、$m'=m$ なら $\eta_k<u_f<\lambda$。どれも矛盾。
 3. $k\le k'$ なら $L^k_s\subseteq L^{k'}_s$、$N^{k'}_s\subseteq N^k_s$。$s\subseteq t$ なら $\kappa_f(s)\le\kappa_f(t)$、$\bar\kappa_f(s)\le\bar\kappa_f(t)$。定義による。

B. $W_b$ は開で、$\{u_f<\theta_0\ (K_b\text{ 上})\}\subseteq W_b\subseteq\{u_f<\Theta\ (K_b\text{ 上})\}$。
 4. 左の包含：$z_s\in K_b$ と $\theta_0\le\theta_k$ から (W1)、$m=0$ で (W2)。右の包含：(W2) と $\theta_k<\Theta$。
 5. 開性：$f\in W_b$ とする。(W2)、$f$ の連続性、$K_b$ のコンパクト性 [L-0039](3) と A3 から、有限個の $t_i\in T_b$ と $\delta_0>0$ で、$K_b\subseteq\bigcup_i[t_i]$ かつ $[t_i]$ 上 $u_f<\theta_{\kappa_f(t_i)}-\delta_0$ となるものがある。$H:=\{s:\exists i,\ s\subseteq t_i\}\subseteq T_b$ は有限で始切片で閉じる。$f$ の開近傍 $O$ を、$g\in O$ が (a) $s\in H$ で $f\in L_s^{\kappa_f(s)}$ なら $g\in L_s^{\kappa_f(s)}$、(b) $s\in H$ で $u_g(z_s)<\theta_{\kappa_f(s)}$、(c) $K_b$ 上 $d(g,f)<\delta_0$、を満たすようにとる（[L-0062](1)、A1）。
 6. $g\in O$、$s\in H$ なら $\kappa_g(s)\ge\kappa_f(s)$。$|s|$ の帰納法。空列は自明。$s^\frown j\in H$ とする。$f\in L_s^{\kappa_f(s)}$ なら (a)、帰納法の仮定、A3 より $g\in L_s^{\kappa_g(s)}$ で $\kappa_g(s^\frown j)=\kappa_g(s)+1\ge\kappa_f(s^\frown j)$。そうでなければ $\kappa_g(s^\frown j)\ge\kappa_g(s)\ge\kappa_f(s)=\kappa_f(s^\frown j)$。
 7. $g$ の (W1)：$s\in H$ は (b) と 6。$s\in T_b\setminus H$ では $z_s\in K_b$ がある $[t_i]$ に入り、$s,t_i$ は比較可能で $s\notin H$ より $t_i\subsetneq s$。よって $u_g(z_s)<u_f(z_s)+\delta_0<\theta_{\kappa_f(t_i)}\le\theta_{\kappa_g(t_i)}\le\theta_{\kappa_g(s)}$。(W2)：$x\in K_b\cap[t_i]$ なら $u_g(x)<u_f(x)+\delta_0<\theta_{\kappa_g(t_i)}$。よって $O\subseteq W_b$。
 8. $A$ はコンパクトなので $W'_b$ も開で、$p\in W'_b$（$u_p=0$）。

C. 分離：$f\in X$、$\mathbb B'\subseteq\mathbb B$ で、全ての $b\in\mathbb B'$ が $T_b\cap\mathrm{Bad}(f)\ne\emptyset$ なら、$f$ の開近傍 $V$ で全ての $b\in\mathbb B'$ に対し $V\cap W_b=\emptyset$ となるものがある。
 9. $s\in\mathrm{Bad}(f)$、$s_i:=s|_i$、$k_i:=\bar\kappa_f(s_i)$ とし、$V_s:=\{g:u_g(z_s)>\theta_{k_{|s|}}\}\cap\bigcap\{N^{k_i}_{s_i}:i<|s|,\ f\in N^{k_i}_{s_i}\}$。$f$ の開近傍で $b$ によらない。
 10. $g\in V_s$ なら全ての $i\le|s|$ で $\kappa_g(s_i)\le k_i$。$i=0$ は自明。$f\notin N^{k_i}_{s_i}$ なら $k_{i+1}=k_i+1\ge\kappa_g(s_i)+1\ge\kappa_g(s_{i+1})$。$f\in N^{k_i}_{s_i}$ なら $k_{i+1}=k_i$ で、$g\in N^{k_i}_{s_i}\subseteq N^{\kappa_g(s_i)}_{s_i}$、A2 より $g\notin L^{\kappa_g(s_i)}_{s_i}$、よって $\kappa_g(s_{i+1})=\kappa_g(s_i)\le k_{i+1}$。
 11. ゆえに $g\in V_s$ なら $u_g(z_s)>\theta_{\kappa_g(s)}$。$s\in T_b$ なら (W1) が破れ、$V_s\cap W_b=\emptyset$。
 12. (D1)：全ての $m$ で $x|_m\notin\mathrm{Bad}(f)$ なら、ある $m$ で $u_f(x)<\theta_{\bar\kappa_f(x|_m)}$。$k_m:=\bar\kappa_f(x|_m)$ は非減少。$u_f(x)<\theta_0$ なら $m=0$。$u_f(x)\ge\theta_0>\lambda$ なら $m_0$ を $[x|_{m_0}]$ 上 $u_f>\lambda$ にとる。$(k_m)$ が有界で $m\ge m_1$ で $k_m=k$ なら $f\in N^k_{x|_m}$ なので $[x|_m]$ に $u_f>\eta_k$ の点があり $u_f(x)\ge\eta_k$。一方 $u_f(z_{x|_m})\le\theta_k$、$z_{x|_m}\to x$ より $u_f(x)\le\theta_k<\eta_k$ で矛盾。よって非有界で、ある $m\ge m_0$ で $k_{m+1}=k_m+1$、すなわち $f\notin N^{k_m}_{x|_m}$。$[x|_m]$ 上 $u_f>\lambda$ なので、$D_{x|_m}$ の点で $u_f>\eta_{k_m}$ なら $f\in N^{k_m}_{x|_m}$ になる。よって $D_{x|_m}$ 上 $u_f\le\eta_{k_m}$、稠密性から $u_f(x)\le\eta_{k_m}<\Theta$。$k_m\to\infty$、$\theta_{k_m}\to\Theta$ なので結論が出る。
 13. (D2)：同じ仮定で、ある $m$ があり、$x|_m\subseteq s$ なる全ての $s$ は $\mathrm{Bad}(f)$ に属さない。(D1) の $m$ を $m'$、$k:=k_{m'}$ とし、$m\ge m'$ を $[x|_m]$ 上 $u_f<\theta_k$ にとると、$x|_m\subseteq s$ で $u_f(z_s)<\theta_k\le\theta_{\bar\kappa_f(s)}$。
 14. (D2) より $\mathrm{Bad}(f)$ は [L-0267] の条件 (∗) を満たす。[L-0267] の有限集合 $S_0\subseteq\mathrm{Bad}(f)$ をとり $V:=\bigcap_{s\in S_0}V_s$（$S_0=\emptyset$ なら $X$）。$b\in\mathbb B'$ なら $T_b\cap S_0\ne\emptyset$ なので 11 より $V\cap W_b=\emptyset$。

D. $f\in F$、$\sup_Au_f\le\tau$、$T_b\cap\mathrm{Bad}(f)=\emptyset$ なら $f\in\operatorname{cl}_F(F\cap W'_b)$。
 15. コンパクト集合 $M_0$ と $\varepsilon>0$ を任意にとり、$C:=M_0\cup K_b\cup A$。各 $x\in K_b$ は全ての $m$ で $x|_m\notin\mathrm{Bad}(f)$ なので、(D1)、連続性、A3、コンパクト性から、有限個の $t_i\in T_b$ で $K_b\subseteq\bigcup_i[t_i]$、$[t_i]$ 上 $u_f<\theta_{\bar\kappa_f(t_i)}$。$H:=\{s:\exists i,\ s\subseteq t_i\}\subseteq T_b$、$j_s:=\bar\kappa_f(s)$、$H_1:=\{s\in H:f\notin N^{j_s}_s\}$。
 16. $s\in H_1$ は、(α) ある $n_s$ で $u_f(y^s_{n_s})\le\lambda$ かつ $i<n_s$ で $\lambda<u_f(y^s_i)\le\eta_{j_s}$、(β) 全ての $i$ で $\lambda<u_f(y^s_i)\le\eta_{j_s}$、のどちらかを満たす。(β) でなければ $u_f(y^s_i)\notin(\lambda,\eta_{j_s}]$ となる最小の $i$ を $n_s$ とする。そこで $u_f>\eta_{j_s}$ なら $f\in N^{j_s}_s$ となるので (α)。
 17. $J:=\{s\in H_1:(β)\}$ とし、$(R_p)$ の $p_s\in D_s\setminus C$ をとる。$s\in J$ では $p_s=y^s_{n_s}$ で $n_s$ を定める。$Q:=\{z_s:s\in H\}\cup\{y^s_i:s\in H_1,\ i\le n_s\}$（有限）。$\delta\in(0,\varepsilon]$ を、各 $i$ で $K_b\cap[t_i]$ 上 $u_f<\theta_{\bar\kappa_f(t_i)}-\delta$ にとる。この $Q$ と $\delta$ に対する $(R_p)$ の $g\in F$ をとる。
 18. $s\in H_1$ なら $g\in L^{j_s}_s$：$i<n_s$ では $u_f(y^s_i)\le\eta_{j_s}$ と (3) より $u_g<\eta_{j_s}$。$i=n_s$ では、(α) は $u_f\le\lambda$ と (3)、(β) は (2) より $u_g<\lambda$。
 19. $s\in H$ なら $\kappa_g(s)\ge j_s$（$|s|$ の帰納法）。$s^\frown j\in H$ で、$s\in H_1$ なら 18 と A3 より $g\in L_s^{\kappa_g(s)}$、$\kappa_g(s^\frown j)=\kappa_g(s)+1\ge j_s+1=\bar\kappa_f(s^\frown j)$。$s\notin H_1$ なら $\bar\kappa_f(s^\frown j)=j_s\le\kappa_g(s)\le\kappa_g(s^\frown j)$。
 20. (W1)：$s\in H$ では $s\notin\mathrm{Bad}(f)$ より $u_f(z_s)\le\theta_{j_s}$、(3) と 19 より $u_g(z_s)<\theta_{j_s}\le\theta_{\kappa_g(s)}$。$s\in T_b\setminus H$ では 7 と同じく $t_i\subsetneq s$ で、(1) より $u_g(z_s)<u_f(z_s)+\delta<\theta_{\bar\kappa_f(t_i)}\le\theta_{\kappa_g(t_i)}\le\theta_{\kappa_g(s)}$。(W2)：$x\in K_b\cap[t_i]$ で $u_g(x)<u_f(x)+\delta<\theta_{\kappa_g(t_i)}$。よって $g\in W_b$。(4) より $g\in W'_b$、(1) より $M_0$ 上 $d(g,f)<\varepsilon$。

E. 近傍基。
 21. $\{F\cap W'_b:b\in\mathbb B\}$ は $F$ で CP。$f\in F\setminus\bigcup_{b\in\mathbb B'}\operatorname{cl}_F(F\cap W'_b)$ とする。$\sup_Au_f>\tau$ なら $\{g:u_g(a)>\tau\}$（$a\in A$ はその点）が全ての $W'_b$ と交わらない $f$ の開近傍。そうでなければ D の対偶より全ての $b\in\mathbb B'$ で $T_b\cap\mathrm{Bad}(f)\ne\emptyset$ で、C の $V$ が交わらない開近傍。
 22. $n$ ごとの $W'_b$ を $W^n_b$ と書き、$\mathcal U:=\{F\cap W^n_b:n\ge n_0,\ b\in\mathbb B,\ d_0,\dots,d_n\in K_b\}$ とする。各元は $p$ を含む開集合。近傍基：$B(p;K,\varepsilon)$（[L-0062](1)）に対し $n\ge n_0$ を $2^{-n}<\varepsilon$ にとる。[L-0039](3) より $K\cup\{d_0,\dots,d_n\}\subseteq K_{b'}$、$b(i):=\max_{j\le i}b'(j)$ とすれば $b\in\mathbb B$、$K_{b'}\subseteq K_b$ で、B より $W^n_b\subseteq B(p;K,\varepsilon)$。
 23. $\mathcal U$ の CP 性：$\mathcal S\subseteq\mathcal U$、$f\in\operatorname{cl}_F\bigcup\mathcal S$ とし、各元の表示 $(n,b)$ を一つ選ぶ。$f=p$ なら全ての元が $f$ を含む。$f\ne p$ なら $D$ の稠密性から $e:=u_f(d_i)>0$ となる $i$ がある。$N\ge\max(i,n_0)$ を $2^{-N}<e/2$ にとる。表示が $n\ge N$ の元の点 $g$ は $u_g(d_i)<2^{-n}<e/2$ なので、$\{g\in F:u_g(d_i)>e/2\}$ はそれらと交わらない。よって $f$ は $n_0\le n<N$ の元の和の閉包、したがってある一つの $n$ の元の和の閉包に入り、21 より $\mathcal S$ のある元の閉包に入る。∎

注（$(S_p)$ との関係）：$M=\mathbb R$ で [L-0282] の $(S_p)$（パラメータ $r$）があれば $(R_p)$ が成り立つ。$2^{-n_0}\le r$、$A=\emptyset$、$U$ を $C$ と交わらない clopen 集合で $p_s$ を含むものにとる。(2) は $U$ 上 $g=p$ から出る。(3) は、$0<u_f(q)\le\sigma$ なら $u_f(q)<r$ なので $u_g(q)<u_f(q)$、$u_f(q)=0$ なら $u_g(q)=0$。

### D-L2
（新規。[L-0311]、[L-0283](2)(3) を特別な場合として含む。）

- 主張: $M$ を可分距離化可能空間、$F\subseteq C_k(\mathbb P,M)$ を次の性質 (P) を持つ任意の部分集合（閉でなくてよい、空でもよい）とする。(P)：$f,g\in F$ と clopen 集合 $U\subseteq\mathbb P$ に対し、$U$ 上 $g$、$\mathbb P\setminus U$ 上 $f$ である写像は $F$ に属する。このとき $F$ は $M_3$ かつ $M_1$（`Proj.IsM1`）である。
- 依存: [L-0005], [L-0039], [L-0151], [L-0308], [D-L1]
- 証明:
 1. $F=\emptyset$（$M=\emptyset$ を含む）は自明。以下 $p\in F$ をとり、$M$ の距離 $d$ を固定する。$F$ は [L-0308]、[L-0005] より $M_3$。
 2. $q\in D$ に対し $E_q:=\{h(q):h\in F\}\subseteq M$。集合 $\mathrm{Bd}:=\bigcup_{q\in D}\{\sigma>0:$ ある $y\in E_q$ で $d(y,p(q))=\sigma$、かつ $y$ のある近傍に $d(y',p(q))<\sigma$ となる $y'\in E_q$ がない$\}$ は可算。理由：$M$ の可算開基 $\{O_m\}$ をとる。そのような $y$ には $y\in O_m$ で $O_m\cap E_q$ 上 $d(\cdot,p(q))\ge\sigma$ となる $m$ があり、$\sigma=\min_{O_m\cap E_q}d(\cdot,p(q))$。よって $(q,m)$ ごとに $\sigma$ は高々 1 つ。
 3. 各 $n$ で $2^{-n}$ 閾値列を $\Sigma\cap\mathrm{Bd}=\emptyset$ となるようにとれる（開区間から可算集合を除いても空でないので、順に選べる）。$A=\emptyset$ とし、$\tau>0$ は任意。
 4. $(R_p)$ の確認：$f,C,J$ に対し、$p_s\in D_s\setminus C$ をとる（[L-0039](3) より $C\subseteq K_a$、$s^\frown(a(|s|)+1)^\frown0^\omega\in D_s\setminus K_a$）。$Q,\varepsilon$ が与えられたら、clopen 集合 $U$ を、全ての $p_s$ を含み $C$ と交わらないようにとる（$J=\emptyset$ なら $U=\emptyset$）。
 5. $Q':=\{q\in Q\setminus U:u_f(q)\in\Sigma\}$。$q\in Q'$、$\sigma:=u_f(q)$ とする。$f(q)\in E_q$、$\sigma\notin\mathrm{Bd}$ なので、$w_q\in E_q$ で $d(w_q,f(q))<\varepsilon/2$、$d(w_q,p(q))<\sigma$ となるものがある。$E_q$ の定義から $h_q\in F$ で $h_q(q)=w_q$。$h_q,f$ の連続性より、clopen 集合 $V_q\ni q$ を、$V_q\cap U=\emptyset$、$V_q\cap Q=\{q\}$、互いに素、$V_q$ 上 $d(h_q,f)<\varepsilon$、となるようにとる。
 6. $g$ を、$U$ 上 $p$、各 $V_q$（$q\in Q'$）上 $h_q$、その他で $f$ と定める。(P) を有限回使って $g\in F$。
 7. (1)：$C\cap U=\emptyset$ なので $C$ 上 $d(g,f)<\varepsilon$。(2)：$u_g(p_s)=0<\lambda$。(3)：$u_f(q)\le\sigma\in\Sigma$ とする。$q\in U$ なら $u_g(q)=0$。$q\in Q'$ なら $u_g(q)=d(w_q,p(q))<u_f(q)\le\sigma$。それ以外は $g(q)=f(q)$ で $u_f(q)\notin\Sigma$ だから $u_g(q)<\sigma$。(4)：$A=\emptyset$。
 8. D-L1 より $F$ の全ての点が単一 CP 開近傍基を持ち、[L-0151](1) より `Proj.IsM1(F)`。∎

D-L2 から直ちに出るもの（補題番号は付けない）：
- 任意の部分集合の族 $S_x\subseteq M$（$x\in\mathbb P$。閉性も $x$ についての正則性も不要）に対し、$\{f\in C_k(\mathbb P,M):\forall x,\ f(x)\in S_x\}$ は (P) を持つので $M_1$。ブリーフィングの問い 3 への肯定的な答え。
- $T$ がコンパクト距離化可能なら、指数法則 $C_k(\mathbb P\times T,\mathbb R)\cong C_k(\mathbb P,C(T))$ [標準] により、「$U\times T$（$U$ clopen）での貼り合わせ」で閉じた部分集合は $M_1$。同じ $x$ のスライス $f(x,\cdot)$ の内部の結合条件は、どんなものでもよい。

### D-L3
（新規。）

- 主張: $K\subseteq\mathbb P$ を空でないコンパクト集合、$h:\mathbb P\to K$ を連続なレトラクション（$h|_K=\mathrm{id}$）とし、$F_h:=\{f\in C_k(\mathbb P,\mathbb R):\forall x,\ |f(x)|\ge|f(h(x))|\}$（閉部分空間）とする。$p\in F_h$ が (I) $p|_K\equiv0$、または (II) $p|_K$ はどこでも $0$ でない、を満たせば、$p$ は $F_h$ で単一 CP 開近傍基を持つ。とくに $K=\{x_*\}$（$h\equiv x_*$）のとき、$F_*:=\{f:\forall x,\ |f(x)|\ge|f(x_*)|\}$ は $M_1$ である。
- 依存: [L-0005], [L-0039], [L-0047], [L-0151], [D-L1]
- 証明:（$M=\mathbb R$。D-L1 で $A:=K$、$\tau:=\lambda/2$。）$f\in F_h$（$\sup_K|f-p|\le\tau$）、$C$、$J$ に対し、$p_s\in D_s\setminus(C\cup K)$ をとる（D-L2 の手順 4 と同じく、コンパクト集合の外に $D_s$ の点がある）。相異なる点 $x\in\{p_s\}$ ごとに clopen 集合 $U_x\ni x$ を、$C\cup K$ と交わらず、互いに素で、$U_x$ 上 $|p-p(x)|<\lambda/4$ となるようにとる。$U:=\bigcup U_x$。$y\in U$ でも $h(y)\in K$ は $U$ の外にある。

**(I)** の場合。
 1. $n_0=0$。各 $n$ で閾値列を $\Sigma\cap\{|p(q)|:q\in D\}=\emptyset$ にとる（除くのは可算個の値）。
 2. $c(a,v):=\max(-|a|,\min(|a|,v))$ とおく。$\eta\in(0,1)$ を $\eta\sup_C|f|<\varepsilon$ にとる。$U$ の外で $g:=f+\eta\,c(f,p-f)$、$U_x$ 上で定数 $g:=\epsilon_x\max(|p(x)|,\lambda/2)$（$\epsilon_x\in\{\pm1\}$ は $p(x)$ の符号。$p(x)=0$ なら $1$）とする。$g$ は連続。
 3. $g\in F_h$：$K$ 上 $p=0$ なので $c(f,-f)=-f$、よって $K$ 上 $g=(1-\eta)f$。$y\notin U$ では $|g(y)|\ge(1-\eta)|f(y)|\ge(1-\eta)|f(h(y))|=|g(h(y))|$。$y\in U$ では $|g(y)|\ge\lambda/2=\tau\ge|g(h(y))|$。
 4. (1)：$C$ 上 $|g-f|\le\eta|f|<\varepsilon$。(2)：$|g(x)-p(x)|\le\lambda/2<\lambda$。(4)：$\sup_K|g|=(1-\eta)\sup_K|f|<\tau$。
 5. (3)：$q\in U_x$ なら $|g(q)-p(q)|\le\lambda/2+\lambda/4<\lambda\le\sigma$。$q\notin U$ で $f(q)=0$ なら $g(q)=0$、$u_g(q)=u_f(q)=|p(q)|\notin\Sigma$ なので $u_f(q)\le\sigma$ から $u_g(q)<\sigma$。$f(q)=p(q)$ なら $g(q)=f(q)$ で $u_g(q)=0$。残りの場合は $u_g(q)=u_f(q)-\eta\min(|f(q)|,u_f(q))<u_f(q)\le\sigma$。

**(II)** の場合。
 6. $\mu:=\min_K|p|>0$。$p\in F_h$ より $\mathbb P$ 全体で $|p|\ge\mu$。$n_0$ を $2^{-n_0}\le\mu$ にとる（閾値列は任意）。$\tau=\lambda/2<\mu/2$。$K$ 上 $|f-p|\le\tau<\mu$ なので $fp>0$、$|f|\ge\mu-\tau>0$。$f\in F_h$ より $f$ はどこでも $0$ でない。$G:=\{fp>0\}$ は clopen で $K\subseteq G$。
 7. $\eta\in(0,1)$ を $\eta(\sup_C|f-p|+\tau)<\varepsilon$ にとる。$k(y):=|\eta p(h(y))+(1-\eta)f(h(y))|=\eta|p(h(y))|+(1-\eta)|f(h(y))|$（同符号）。$g$ を、$G\setminus U$ 上 $\eta p+(1-\eta)f$、$\mathbb P\setminus(G\cup U)$ 上 $f\cdot\max(1,k/|f|)$、$U$ 上 $p\cdot\max(1,k/|p|)$ と定める。clopen 分割の各片で連続。
 8. $g\in F_h$：$K$ 上 $g=\eta p+(1-\eta)f$ なので $|g(h(y))|=k(y)$。$G\setminus U$ では $|g(y)|=\eta|p(y)|+(1-\eta)|f(y)|\ge k(y)$。他の 2 片では定義から $|g(y)|\ge k(y)$。
 9. (1)：$C\cap G$ 上 $|g-f|\le\eta|f-p|<\varepsilon$。$C\setminus G$ 上 $|g-f|=\max(0,k-|f|)\le\max(0,k-|f\circ h|)\le\eta\tau<\varepsilon$。(2) と $U$ の点での (3)：$U$ 上 $|g-p|=\max(0,k-|p|)\le\max(0,k-|p\circ h|)\le\tau<\lambda$。
 10. (3) の残り：$q\in G\setminus U$ では $u_g=(1-\eta)u_f$ で、$u_f(q)\le\sigma$ なら $u_g(q)<\sigma$。$q\notin G\cup U$ では $u_f=|f|+|p|\ge2\mu-\tau>\mu\ge\Theta>\sigma$ なので条件は空。(4)：$\sup_K|g-p|=(1-\eta)\sup_K|f-p|<\tau$。
 11. $K=\{x_*\}$ なら全ての $p\in F_*$ が (I) か (II) に当たる。$F_*$ は閉で、[L-0047](2)、[L-0005] より $M_3$。[L-0151](1) より $M_1$。∎

$F_*$ の性質（$\mathbb P$ が 2 点以上なので $[s]\not\ni x_*$ の非空円筒がある）：
- (P) を持たない。$\mathbf 1,\mathbf 0\in F_*$ を $x_*$ を含まない非空 clopen $U$ で貼ると（$U$ 上 $0$）、$|g(x_*)|=1>0$ となる。
- $(S_{\mathbf 0})$ はどの $r$ でも成り立たない。$f=\mathbf 1$、$M=\{x_*\}$、同じ $U$、$\varepsilon<1$ とする。$U$ 上 $g=0$ なら $g(x_*)=0$ が強制され、(ii) に反する。

## 目標の証明（または反例）
ありません。反例 $F$ は得られていません。

## 行き詰まった箇所
- 非 $M_1$ 側：具体的な $F$ の 1 点で、全ての単一 CP 開族を排除する議論には着手できていません。$(R_p)$ は十分条件にすぎず、その破れから非 CP は出していません。
- 次の候補として残る一点：$K=2^{\mathbb N}\subset\mathbb P$、$h(x)=(\min(x(i),1))_i$ の $F_h$ で、$p|_K$ の零点集合が空でなく $K$ で開でない点 $p$。この $p$ が単一 CP 開近傍基を持つかは示していません。止まる理由は次の通りです。$y$ で $f(y)p(y)\le0$、$|f(y)|=|f(h(y))|$、$k=h(y)$ で $f(k)p(k)>0$、$|p(k)|>|f(k)|$ のとき、$k$ の値を $p(k)$ へ近づける（絶対値を増やす）ことと、$y$ の値を $p(y)$ へ近づける（絶対値を減らす）ことが衝突します。
- 推測（未検証、確信度 0.4）：$q,h(q)$ が可算集合を動くので、$\sigma+\sigma'\ne|p(q)|+|p(h(q))|$ となるように閾値を選べば衝突を回避でき、この $F_h$ も $M_1$ になる可能性があります。
- D-L2 より、反例 $F$ は (P) を持たないものに限られます。$\mathbb P\cong\mathbb P\times T$ と書き直して (P) が成り立つものも除かれます。

## 探索の記録（短く）
- $f(x)\in S_x$ 型で反例を探す案：D-L2 により全て $M_1$ なので捨てました。
- 1 点との結合 $|f(x)|\ge|f(x_*)|$：$(S_{\mathbf 0})$ は壊れますが、錨集合を使う $(R_p)$ が働き $M_1$ でした。
- 非負版 $\{f\ge f\circ h\ge0\}$：$f\mapsto(f|_K,\ f-f\circ h)$ で積に分かれると見て候補にしませんでした（この分解から $M_1$ を導く議論は書き下していません）。

## 形式化メモ
- D-L1 は [L-0310] と [L-0282] の形式化を共通化できます（$A=\emptyset$ が従来の形）。
- 必要な概念：`ContinuousMap` のコンパクト開位相、clopen 分割上の区分的定義の連続性（`IsClopen`、`Continuous.if` 系。名前は要検索）、可算集合を避けた列の帰納的選択。
- D-L2 の (P) は述語としてそのまま書けます。難所は [L-0267] と状態関数 $\kappa_f$ の帰納的定義です。
