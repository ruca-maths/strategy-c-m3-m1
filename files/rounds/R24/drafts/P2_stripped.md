# 草稿 R24-P2

## 結果の分類
部分結果。

割り当てられた標的（「$C_k(\mathbb P,M)$ が $M_3$ だが $M_1$ でない可分完備距離化可能空間 $M$ がある」）は**偽**である、という否定の証明を与える（下の定理。非形式、未検証、Lean 未着手）。主定理の肯定・否定はどちらも決まらない。これは $M_1$ になる $M$ の一覧を最大まで広げる結果なので、主定理の進展には数えない。意味があるのは、この方向（値域 $M$ を変える）を行き止まりにできる点である。

## 目標（明示形）と SPEC との関係
- 標的 (T)：$\exists M$（可分完備距離化可能），$C_k(\mathbb P,M)$ は $M_3$ かつ $\neg$`Proj.IsM1`。(T) は SPEC の否定命題 $(\neg P)$ より強い。
- 示すこと（定理）：**任意の**可分距離化可能空間 $M$（完備性は不要。$M=\emptyset$ も可）について、$C_k(\mathbb P,M)$ は $M_3$ かつ $M_1$ である。これは (T) の否定より強い。

## 概略
1. $C_k(\mathbb P,M)$ は $C_k(\mathbb P,\mathbb R)$ の部分空間に同相なので $M_3$。
2. 点 $p$ に対し $u_f(x):=d(f(x),p(x))$ とおき、[L-0268] の開集合 $W_b$ を $u_f$ で作り直す。
3. 変えるのは閾値の選び方だけである。閾値は、可算個の関数 $y\mapsto d(y,p(q))$（$q\in D$）の極小値を全て避けて選ぶ。避けるべき値は可算個しかない。
4. こうすると、閉包に入ることの証明で必要な「値を閾値より真に小さくする」操作が、凸性や縮小なしでできる。点 $q$ の小さい clopen 近傍で、$f$ を近くの値の定数に置き換えればよい（定義域 $\mathbb P$ の零次元性だけを使う）。
5. 各点が単一の CP 開近傍基を持つので、[L-0151](1) より $M_1$。[L-0281] は使わない。

## 補題と証明

### 共通の記号
$\mathbb N=\{0,1,2,\dots\}$、$\mathbb P=\mathbb N^{\mathbb N}$。$M\neq\emptyset$ とし、$M$ の位相を与える距離 $d$ を一つ固定する。$X:=C_k(\mathbb P,M)$。$B(f;K,\varepsilon):=\{g\in X:\forall x\in K,\ d(g(x),f(x))<\varepsilon\}$（$K$ は空でないコンパクト集合）は $f$ の基本開近傍系である [L-0062](1)。

有限列 $s$ の長さを $|s|$、円筒を $[s]$、始切片を $x|_n$、「$s$ は $t$ の始切片（等号を含む）」を $s\subseteq t$、連結を $s^\frown j$ と書く。$z_s:=s^\frown0^\omega$、$D:=\{z_s:s\in\mathbb N^{<\mathbb N}\}$（可算稠密）、$D_s:=D\cap[s]$（可算無限で $[s]$ で稠密）。各 $D_s$ の単射な番号づけ $y^s_0,y^s_1,\dots$ を固定する。$\mathbb B$ は非減少列 $b\in\mathbb N^{\mathbb N}$ の全体、$K_b:=\prod_i\{0,\dots,b(i)\}$、$T_b:=\{s:\forall i<|s|,\ s(i)\le b(i)\}$。$T_b$ は始切片で閉じ、$s\in T_b\Rightarrow z_s\in K_b$、$x\in K_b\Rightarrow\forall n,\ x|_n\in T_b$。

### D-L1（$M_3$ 性）
- 主張: 任意の可分距離化可能空間 $M$ で、$C_k(\mathbb P,M)$ は $M_3$。
- 依存: [L-0005], [L-0047], [L-0062]
- 証明:
 1. $M=\emptyset$ なら $C(\mathbb P,M)=\emptyset$ で、$M_3$ である。以下 $M\ne\emptyset$。
 2. $M$ は $\mathbb R^{\mathbb N}$ に位相的に埋め込める [標準: Urysohn の埋め込み定理]。$\mathbb R^{\mathbb N}$ の距離を $\rho(a,c)=\sum_n2^{-n}\min(1,|a_n-c_n|)$ とする。コンパクト開位相の準開基は値域の位相だけで決まるので、[L-0062](2) より $C_k(\mathbb P,M)$ は $C_k(\mathbb P,\mathbb R^{\mathbb N})$ の部分空間に同相である。
 3. $\Phi:C_k(\mathbb P,\mathbb R^{\mathbb N})\to C_k(\mathbb P,\mathbb R)$ を $\Phi(F)(n^\frown x):=F(x)_n$ で定める。$(n,x)\mapsto n^\frown x$ は $\mathbb N\times\mathbb P\cong\mathbb P$ なので、$\Phi$ は全単射である。
 4. （$\Phi$ の連続性）コンパクト集合 $K'\subseteq\mathbb P$ では第 0 座標は有限個の値しか取らないので、あるコンパクト集合 $K$ と $m$ で $K'\subseteq\bigcup_{n\le m}n^\frown K$ となる。$\varepsilon\in(0,1]$ とする。$K$ 上 $\rho(F,G)<2^{-m}\varepsilon$ なら、$n\le m$ で $\min(1,|F_n-G_n|)<2^{n-m}\varepsilon\le\varepsilon$、よって $K'$ 上 $|\Phi F-\Phi G|<\varepsilon$。
 5. （逆の連続性）コンパクト $K$ と $\varepsilon\in(0,1]$ に対し、$2^{-m}<\varepsilon/2$ となる $m$ をとる。$\bigcup_{n\le m}n^\frown K$ 上 $|\Phi F-\Phi G|<\varepsilon/4$ なら、$K$ 上 $\rho(F,G)\le\sum_{n\le m}2^{-n}\varepsilon/4+2^{-m}<\varepsilon$。
 6. 4、5 と [L-0062](1) より $\Phi$ は同相である。[L-0047](2) より $C_k(\mathbb P,\mathbb R)$ は $M_3$ なので、[L-0005] より $C_k(\mathbb P,M)$ も $M_3$。∎

### D-L2（閾値の選択）
- 主張: $p\in X$ と $\Theta>0$ を任意にとる。次を満たす実数 $\lambda,\theta_k,\eta_k$（$k\in\mathbb N$）がある。(a) $0<\lambda<\theta_0<\eta_0<\theta_1<\eta_1<\dots<\Theta$ で、$\theta_k\to\Theta$。(b) $\Sigma:=\{\lambda\}\cup\{\theta_k,\eta_k:k\in\mathbb N\}$ の元 $\sigma$ は次を満たす：$q\in D$、$y\in M$、$d(y,p(q))=\sigma$ ならば、任意の $\delta>0$ に対し、$d(y',y)<\delta$ かつ $d(y',p(q))<\sigma$ となる $y'\in M$ がある。
- 依存: なし
- 証明:
 1. 連続関数 $h:M\to\mathbb R$ の極小値の集合 $\Lambda(h):=\{h(y): y$ のある近傍 $O$ で $h\ge h(y)\}$ は可算である。実際、$M$ の可算開基 $(O_j)$ をとると、そのような $y$ に対し $y\in O_j\subseteq O$ となる $j$ があり、$h(y)=\min_{O_j}h=\inf h(O_j)$。よって $\Lambda(h)\subseteq\{\inf h(O_j):O_j\ne\emptyset\}$。
 2. $q\in D$ に対し $h_q(y):=d(y,p(q))$ とし、$\Lambda_p:=\bigcup_{q\in D}\Lambda(h_q)$ とおく。$D$ は可算なので $\Lambda_p$ は可算である。
 3. 開区間から可算集合を除いても空でない。そこで $\lambda\in(\Theta/4,\Theta/2)$、$\theta_k\in\big(\Theta(1-2^{-(2k+1)}),\Theta(1-2^{-(2k+2)})\big)$、$\eta_k\in\big(\Theta(1-2^{-(2k+2)}),\Theta(1-2^{-(2k+3)})\big)$ を、どれも $\Lambda_p$ の外から選ぶ。(a) が成り立つ。
 4. (b)：$\sigma\notin\Lambda_p$ なので、$h_q(y)=\sigma$ となる $y$ は $h_q$ の極小点でない。よって $y$ の任意の近傍に $h_q(y')<\sigma$ となる $y'$ がある。∎

### D-L3〜D-L5 の設定
$p\in X$、$\Theta>0$ と D-L2 の閾値を固定する。$f\in X$ に対し $u_f(x):=d(f(x),p(x))$（$\mathbb P$ 上の非負連続関数）とする。
$$L^k_s:=\{f:\exists n,\ u_f(y^s_n)<\lambda\ \land\ \forall i<n,\ u_f(y^s_i)<\eta_k\},\quad N^k_s:=\{f:\exists n,\ u_f(y^s_n)>\eta_k\ \land\ \forall i<n,\ u_f(y^s_i)>\lambda\}.$$
$\kappa_f,\bar\kappa_f:\mathbb N^{<\mathbb N}\to\mathbb N$ を、空列で $0$ とし、次で定める。$f\in L_s^{\kappa_f(s)}$ なら $\kappa_f(s^\frown j)=\kappa_f(s)+1$、そうでなければ $\kappa_f(s)$。$f\notin N_s^{\bar\kappa_f(s)}$ なら $\bar\kappa_f(s^\frown j)=\bar\kappa_f(s)+1$、そうでなければ $\bar\kappa_f(s)$。$\mathrm{Bad}(f):=\{s:u_f(z_s)>\theta_{\bar\kappa_f(s)}\}$。$W_b$（$b\in\mathbb B$）は次を満たす $f$ の全体とする。
- (W1) $\forall s\in T_b,\ u_f(z_s)<\theta_{\kappa_f(s)}$。
- (W2) $\forall x\in K_b,\ \exists n,\ u_f(x)<\theta_{\kappa_f(x|_n)}$。

基本事実。
- (F1) $f\mapsto u_f(y)$ は連続なので、$L^k_s,N^k_s$ は開。
- (F2) $L^k_s\cap N^k_s=\emptyset$。$L$ の証人を $m$、$N$ の証人を $n$ とする。$n<m$ なら $u_f(y^s_n)<\eta_k$ で矛盾。$n>m$ なら $u_f(y^s_m)>\lambda$ で矛盾。$n=m$ なら $\eta_k<u_f(y^s_n)<\lambda$ で矛盾（$\lambda<\eta_k$）。
- (F3) $k\le k'$ なら $L^k_s\subseteq L^{k'}_s$、$N^{k'}_s\subseteq N^k_s$。
- (F4) $s\subseteq t$ なら $\kappa_f(s)\le\kappa_f(t)$、$\bar\kappa_f(s)\le\bar\kappa_f(t)$。

### D-L3（$W_b$ は開）
- 主張: 各 $W_b$ は開集合で、$\{f:u_f<\theta_0\ (K_b\text{ 上})\}\subseteq W_b\subseteq\{f:u_f<\Theta\ (K_b\text{ 上})\}$。特に $p\in W_b$。
- 依存: [L-0039]
- 証明:
 1. 左の包含：$z_s\in K_b$（$s\in T_b$）と $\theta_0\le\theta_k$ から (W1)、$n=0$ で (W2)。右の包含：(W2) と $\theta_k<\Theta$。$u_p\equiv0$ なので $p\in W_b$。
 2. $f\in W_b$ とする。各 $x\in K_b$ に (W2) の $n_x$ をとり、$k_x:=\kappa_f(x|_{n_x})$ とする。連続性から $m_x\ge n_x$ と $\delta_x>0$ で、$[x|_{m_x}]$ 上 $u_f<\theta_{k_x}-\delta_x$。$K_b$ はコンパクト [L-0039](3) なので、有限個の $t_i=x_i|_{m_{x_i}}\in T_b$ で覆える。$\delta_0:=\min_i\delta_{x_i}$ とする。(F4) より $[t_i]$ 上 $u_f<\theta_{\kappa_f(t_i)}-\delta_0$。$H:=\{s:\exists i,\ s\subseteq t_i\}$ は $T_b$ の有限部分集合で、始切片で閉じる。
 3. $f$ の開近傍 $O$ を、全ての $g\in O$ が次を満たすようにとる（(F1) と有限性）。(a) $s\in H$ で $f\in L_s^{\kappa_f(s)}$ なら $g\in L_s^{\kappa_f(s)}$。(b) $s\in H$ で $u_g(z_s)<\theta_{\kappa_f(s)}$。(c) $K_b$ 上 $d(g,f)<\delta_0$（このとき $|u_g-u_f|<\delta_0$）。
 4. $g\in O$、$s\in H$ なら $\kappa_g(s)\ge\kappa_f(s)$。$|s|$ の帰納法。空列は自明。$s^\frown j\in H$ とする。$f\in L_s^{\kappa_f(s)}$ なら、(a)、帰納法の仮定、(F3) より $g\in L_s^{\kappa_g(s)}$ で、$\kappa_g(s^\frown j)=\kappa_g(s)+1\ge\kappa_f(s^\frown j)$。そうでなければ $\kappa_g(s^\frown j)\ge\kappa_g(s)\ge\kappa_f(s)=\kappa_f(s^\frown j)$。
 5. (W1) of $g$：$s\in H$ なら (b) と 4。$s\in T_b\setminus H$ なら、$z_s\in K_b$ はある $[t_i]$ に入る。$s,t_i$ はともに $z_s$ の始切片で $s\notin H$ なので $t_i\subsetneq s$。よって $u_g(z_s)<u_f(z_s)+\delta_0<\theta_{\kappa_f(t_i)}\le\theta_{\kappa_g(t_i)}\le\theta_{\kappa_g(s)}$。
 6. (W2) of $g$：$x\in K_b\cap[t_i]$ なら $u_g(x)<u_f(x)+\delta_0<\theta_{\kappa_f(t_i)}\le\theta_{\kappa_g(t_i)}$。よって $O\subseteq W_b$。∎

### D-L4（悪い節による分離）
- 主張: $f\in X$、$\mathbb B'\subseteq\mathbb B$ とし、全ての $b\in\mathbb B'$ で $T_b\cap\mathrm{Bad}(f)\ne\emptyset$ とする。このとき $f$ の開近傍 $V$ で、全ての $b\in\mathbb B'$ に対し $V\cap W_b=\emptyset$ となるものがある。
- 依存: [L-0267]
- 証明:
 1. $s\in\mathrm{Bad}(f)$、$s_i:=s|_i$、$k_i:=\bar\kappa_f(s_i)$（$i\le|s|$）とし、$V_s:=\{g:u_g(z_s)>\theta_{k_{|s|}}\}\cap\bigcap\{N^{k_i}_{s_i}:i<|s|,\ f\in N^{k_i}_{s_i}\}$ とする。$V_s$ は $f$ の開近傍である。
 2. $g\in V_s$ なら全ての $i\le|s|$ で $\kappa_g(s_i)\le k_i$。$i=0$ は両辺 $0$。$f\notin N^{k_i}_{s_i}$ なら $k_{i+1}=k_i+1\ge\kappa_g(s_i)+1\ge\kappa_g(s_{i+1})$。$f\in N^{k_i}_{s_i}$ なら $k_{i+1}=k_i$ で、$g\in N^{k_i}_{s_i}\subseteq N^{\kappa_g(s_i)}_{s_i}$（(F3)）、(F2) より $g\notin L^{\kappa_g(s_i)}_{s_i}$、よって $\kappa_g(s_{i+1})=\kappa_g(s_i)\le k_{i+1}$。
 3. よって $g\in V_s$ なら $u_g(z_s)>\theta_{k_{|s|}}\ge\theta_{\kappa_g(s)}$。$s\in T_b$ なら (W1) が破れるので $V_s\cap W_b=\emptyset$。
 4. (D1)：$x\in\mathbb P$ が全ての $n$ で $x|_n\notin\mathrm{Bad}(f)$ なら、ある $n$ で $u_f(x)<\theta_{\bar\kappa_f(x|_n)}$。証明：$k_n:=\bar\kappa_f(x|_n)$ は非減少。$u_f(x)<\theta_0$ なら $n=0$。$u_f(x)\ge\theta_0>\lambda$ なら、$n_0$ を $[x|_{n_0}]$ 上 $u_f>\lambda$ となるようにとる。$(k_n)$ が有界で $n\ge n_1$ で $k_n=k$ とすると、$f\in N^k_{x|_n}$ なので $[x|_n]$ に $u_f(y)>\eta_k$ の点があり、$u_f(x)\ge\eta_k$。一方 $u_f(z_{x|_n})\le\theta_k$ かつ $z_{x|_n}\to x$ より $u_f(x)\le\theta_k<\eta_k$ で矛盾。よって $(k_n)$ は非有界で、ある $n\ge n_0$ で $k_{n+1}=k_n+1$、すなわち $f\notin N^{k_n}_{x|_n}$。$[x|_n]$ 上 $u_f>\lambda$ なので、$u_f(y^{x|_n}_i)>\eta_{k_n}$ となる $i$ があれば $f\in N^{k_n}_{x|_n}$ になる。よって $D_{x|_n}$ 上 $u_f\le\eta_{k_n}$、稠密性から $u_f(x)\le\eta_{k_n}<\Theta$。$\theta_{k_m}\to\Theta$（$k_m\to\infty$）なので、ある $m$ で $u_f(x)<\theta_{k_m}$。
 5. (D2)：同じ仮定で、ある $n$ があり、$x|_n\subseteq s$ である全ての $s$ は $\mathrm{Bad}(f)$ に入らない。証明：(D1) の $n$ を $n'$、$k:=k_{n'}$ とし、$n\ge n'$ を $[x|_n]$ 上 $u_f<\theta_k$ となるようにとる。$x|_n\subseteq s$ なら $z_s\in[x|_n]$ で、(F4) より $u_f(z_s)<\theta_k\le\theta_{\bar\kappa_f(s)}$。
 6. (D2) より $A:=\mathrm{Bad}(f)$ は [L-0267] の条件 (∗) を満たす（どの $x|_n$ も $A$ に入らないなら、ある $n$ で $\{s\in A:x|_n\subseteq s\}=\emptyset$）。[L-0267] の有限集合 $S_0\subseteq A$ をとり、$V:=\bigcap_{s\in S_0}V_s$（$S_0=\emptyset$ なら $V:=X$）とする。$b\in\mathbb B'$ なら $T_b\cap S_0\ne\emptyset$ なので、3 より $V\cap W_b=\emptyset$。∎

### D-L5（閉包に入る十分条件）
- 主張: $f\in X$、$b\in\mathbb B$ で $T_b\cap\mathrm{Bad}(f)=\emptyset$ ならば $f\in\operatorname{cl}_XW_b$。
- 依存: [D-L2], [D-L4]（手順 4 の (D1)）, [L-0039]
- 証明:
 1. 空でないコンパクト集合 $M_0$ と $\varepsilon>0$ をとり、$g\in W_b\cap B(f;M_0,\varepsilon)$ を作る。$C:=M_0\cup K_b$（コンパクト）とする。
 2. 各 $x\in K_b$ は、全ての $n$ で $x|_n\notin\mathrm{Bad}(f)$。[D-L4] の 4 の (D1)、連続性、(F4) とコンパクト性から、有限個の $t_1,\dots,t_l\in T_b$ で、$K_b\subseteq\bigcup_i[t_i]$ かつ $[t_i]$ 上 $u_f<\theta_{\bar\kappa_f(t_i)}$。$H:=\{s:\exists i,\ s\subseteq t_i\}\subseteq T_b$、$j_s:=\bar\kappa_f(s)$、$H_1:=\{s\in H:f\notin N^{j_s}_s\}$。
 3. $s\in H_1$ は次のどちらかを満たす。(α) ある $n_s$ で $u_f(y^s_{n_s})\le\lambda$、かつ $i<n_s$ で $\lambda<u_f(y^s_i)\le\eta_{j_s}$。(β) 全ての $i$ で $\lambda<u_f(y^s_i)\le\eta_{j_s}$。実際、(β) でなければ $u_f(y^s_i)\notin(\lambda,\eta_{j_s}]$ となる最小の $i$ を $n_s$ とする。$u_f(y^s_{n_s})>\eta_{j_s}$ なら $f\in N^{j_s}_s$ となるので、(α)。
 4. (β) の各 $s$ に $p_s\in D_s\setminus C$ をとる。$C\subseteq K_a$ となる $a$ があり [L-0039](3)、$s^\frown(a(|s|)+1)^\frown0^\omega\in D_s\setminus K_a$ なので存在する。$p_s=y^s_{n_s}$ で $n_s$ を定める。clopen 集合 $U_s\ni p_s$ を $U_s\cap C=\emptyset$ となるようにとり、$U:=\bigcup U_s$（(β) の $s$ がなければ $\emptyset$）とする。$U$ は clopen で $U\cap C=\emptyset$。
 5. $Q:=\{z_s:s\in H\}\cup\{y^s_i:s\in H_1,\ i\le n_s\}$ は $D$ の有限部分集合である。$\delta\in(0,\varepsilon]$ を、各 $i$ で $K_b\cap[t_i]$ 上 $u_f<\theta_{j_{t_i}}-\delta$ となるようにとる（有限個のコンパクト集合上の連続関数の最大値。空の $K_b\cap[t_i]$ には条件がない）。
 6. （値の調整）$Q':=\{q\in Q\setminus U:u_f(q)\in\Sigma\}$ とする。$q\in Q'$ について $u_f(q)=\sigma$ とすると、[D-L2](b) を $y=f(q)$ に使い、$d(w_q,f(q))<\delta/2$ かつ $d(w_q,p(q))<\sigma$ となる $w_q\in M$ をとれる。clopen 集合 $V_q\ni q$ を、$V_q\cap U=\emptyset$、$V_q\cap Q=\{q\}$、$V_q$ 上 $d(f(x),f(q))<\delta/2$ となり、$q\in Q'$ どうしで互いに素になるようにとる（$Q$ は有限、$U$ は閉）。
 7. $g$ を、$U$ 上 $g=p$、各 $V_q$（$q\in Q'$）上 $g\equiv w_q$、その他で $g=f$ と定める。clopen な分割の各片で連続なので $g\in X$。$\mathbb P\setminus U$ 上 $d(g(x),f(x))<\delta$（$V_q$ 上では $d(w_q,f(x))\le d(w_q,f(q))+d(f(q),f(x))<\delta$）。$C\cap U=\emptyset$ なので、$C$ 上 $d(g,f)<\delta\le\varepsilon$。特に $g\in B(f;M_0,\varepsilon)$。
 8. （$Q$ 上の性質）$q\in Q$、$\sigma\in\Sigma$、$u_f(q)\le\sigma$ ならば $u_g(q)<\sigma$。$q\in U$ なら $u_g(q)=0<\sigma$。$q\in Q'$ なら $g(q)=w_q$ で $u_g(q)<u_f(q)\le\sigma$。それ以外は $g(q)=f(q)$ で $u_f(q)\notin\Sigma$ なので、$u_g(q)=u_f(q)<\sigma$。
 9. $s\in H_1$ なら $g\in L^{j_s}_s$。$i<n_s$ では $u_f(y^s_i)\le\eta_{j_s}$ と 8 より $u_g(y^s_i)<\eta_{j_s}$。$i=n_s$ では、(α) なら $u_f\le\lambda$ と 8 より $u_g<\lambda$。(β) なら $p_s\in U$ より $u_g(p_s)=0<\lambda$。
 10. $s\in H$ なら $\kappa_g(s)\ge j_s$。$|s|$ の帰納法。空列は $0\ge0$。$s^\frown j\in H$ とする。$s\in H_1$ なら 9 と (F3) より $g\in L^{\kappa_g(s)}_s$ で、$\kappa_g(s^\frown j)=\kappa_g(s)+1\ge j_s+1=\bar\kappa_f(s^\frown j)$。$s\notin H_1$ なら $\bar\kappa_f(s^\frown j)=j_s\le\kappa_g(s)\le\kappa_g(s^\frown j)$。
 11. (W1)、$s\in H$：$s\in T_b\setminus\mathrm{Bad}(f)$ より $u_f(z_s)\le\theta_{j_s}$。8 と 10 より $u_g(z_s)<\theta_{j_s}\le\theta_{\kappa_g(s)}$。
 12. (W1)、$s\in T_b\setminus H$：$z_s\in K_b$ はある $[t_i]$ に入り、$t_i\subsetneq s$（[D-L3] の 5 と同じく、ともに $z_s$ の始切片で $s\notin H$）。$z_s\in C$ なので $u_g(z_s)<u_f(z_s)+\delta<\theta_{j_{t_i}}\le\theta_{\kappa_g(t_i)}\le\theta_{\kappa_g(s)}$。
 13. (W2)：$x\in K_b\cap[t_i]$ なら、$x\in C$ より $u_g(x)<u_f(x)+\delta<\theta_{j_{t_i}}\le\theta_{\kappa_g(t_i)}$。よって $g\in W_b$。∎

## 目標の証明（定理：標的 (T) の否定）
**定理.** 任意の可分距離化可能空間 $M$ について、$C_k(\mathbb P,M)$ は $M_3$ かつ $M_1$ である。

依存: [D-L1]〜[D-L5], [L-0151](1)

1. $M=\emptyset$ なら $X=\emptyset$ で、$M_1$ である。以下 $M\ne\emptyset$。$p\in X$ を任意にとる（定数でなくてよい）。
2. 各 $n\in\mathbb N$ に対し、$\Theta=2^{-n}$ で [D-L2] の閾値を選び、対応する集合を $W^n_b$ と書く（$L,N,\kappa,\bar\kappa,\mathrm{Bad}$ も $n$ に依存する）。
3. 各 $n$ で $\{W^n_b:b\in\mathbb B\}$ は CP である。$\mathbb B'\subseteq\mathbb B$、$f\notin\bigcup_{b\in\mathbb B'}\operatorname{cl}W^n_b$ とする。[D-L5] の対偶より全ての $b\in\mathbb B'$ で $T_b\cap\mathrm{Bad}(f)\ne\emptyset$。[D-L4] より $f\notin\operatorname{cl}\bigcup_{b\in\mathbb B'}W^n_b$。
4. $D=\{d_0,d_1,\dots\}$ と番号づけ、$\mathcal U:=\{W^n_b:n\in\mathbb N,\ b\in\mathbb B,\ d_0,\dots,d_n\in K_b\}$ とする。[D-L3] より各元は $p$ を含む開集合である。
5. （近傍基）$p$ の近傍 $B(p;K,\varepsilon)$ に対し、$2^{-n}<\varepsilon$ となる $n$ をとる。$K\cup\{d_0,\dots,d_n\}$ はコンパクトなので、ある $K_{b'}$ に含まれる [L-0039](3)。$b(i):=\max_{j\le i}b'(j)$ とすれば $b\in\mathbb B$、$K_{b'}\subseteq K_b$。[D-L3] より $W^n_b\subseteq\{g:u_g<2^{-n}\ (K_b\text{ 上})\}\subseteq B(p;K,\varepsilon)$。
6. （CP）$\mathcal S\subseteq\mathcal U$、$f\in\operatorname{cl}\bigcup\mathcal S$ とする（$\mathcal S\ne\emptyset$）。各元の表示 $(n,b)$ を一つ選ぶ。$f=p$ なら $\mathcal S$ のどの元も $f$ を含む。$f\ne p$ なら、$D$ の稠密性から $e:=u_f(d_i)>0$ となる $i$ がある。$N\ge i$ を $2^{-N}<e/2$ となるようにとる。$n\ge N$ の元 $W^n_b$ は $d_i\in K_b$ を満たすので、その点 $g$ は $u_g(d_i)<2^{-n}<e/2$。よって開近傍 $\{g:u_g(d_i)>e/2\}$ はそれらと交わらない。したがって $f$ は、$n<N$ の元の和の閉包に入る。有限和の閉包は閉包の和なので、ある一つの $n<N$ の元の和の閉包に入る。3 より、$f$ は $\mathcal S$ のある元の閉包に入る。
7. 4〜6 より、$\mathcal U$ は $p$ の単一 CP 開近傍基である。$p$ は任意だった。[D-L1] より $X$ は $M_3$ なので、[L-0151](1) より `Proj.IsM1(X)`。∎

**系.** 標的 (T) は偽である。$C_k(\mathbb P,M)$（$M$ 可分距離化可能）の形の反例はない。[X-0021]（零次元の $M$）と [L-0283](3) は、この定理の特別な場合になる。

**注（閾値の回避が要る例。証明には使わない）.** $M=\{0,1\}\cup\{1+2^{-k}:k\ge1\}\subset\mathbb R$、$p\equiv0$、$\theta_0=1$（$y=1$ は $|y|$ の極小点）とし、$f\equiv1$ とする。$u_f\equiv1\le\theta_k$ なので $\mathrm{Bad}(f)=\emptyset$ である。一方、$f$ の十分近くの $g$ は $u_g(0^\omega)\ge1=\theta_0$ となるので、(W1) が空列で破れる。よって $f\notin\operatorname{cl}W_b$ で、[D-L5] は成り立たない。

## 行き詰まった箇所（あれば）
標的は偽と結論したので、非 $M_1$ 性の証明は存在しない。今回の方法が使うのは、値の集合が「clopen 集合上で独立に置き換えられる」ことである。次の場合は扱っていない（真偽は不明）。
- $F=\{f\in C_k(\mathbb P,\mathbb R):\forall x,\ f(x)\in A_x\}$ で、$A_x$ が $x$ とともに変わる閉部分空間。D-L5 の 7 で、$V_q$ 上の定数 $w_q$ が $A_x$ に入るとは限らない。
- 値を各点で独立に選べない閉部分空間（異なる点の値の間に関係がある場合）。
- 定義域を $\mathbb P$ 以外の Polish 空間にした $C_k(Y,M)$。

計画役への提案（所見であり、証明していない）：閉部分空間の方向を続けるなら、$F$ は「clopen 上の貼り替え」が効かない形、つまり上の 2 番目の型に絞る。

## 探索の記録（短く）
- $(S_p)$ が働かない $M$（非凸、局所可縮でないもの）を選ぶ方針を検討した。$(S_p)$ の (iii)、(iv) の代わりに「$Q$ の有限個の点で値を閾値より真に小さくする」だけで足りると分かり、残る障害は閾値が $d(\cdot,p(q))$ の極小値に当たる場合だけになった。極小値は可算個なので避けられる。
- 計算実験は行っていない。

## 形式化メモ
- 必要な概念：コンパクト開位相（`ContinuousMap` の位相）、第二可算空間の連続関数の極小値が可算であること、clopen 分割による貼り合わせ。
- 難所は [D-L3]〜[D-L5] の状態 $\kappa_f$ の帰納的定義と、[L-0267]。[L-0268] を形式化するなら、最初から距離空間値の $u_f$ の形で書くと、実数値の場合も同時に得られる。
