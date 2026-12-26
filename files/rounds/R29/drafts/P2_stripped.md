# 草稿 R29-P2

## 結果の分類
部分結果

主張 (T) は示せず、反証もできなかった。$C_k(\mathbb P)$ が $\mu$-空間かどうかも決まらなかった。得られたのは次の 4 点。
(i) (T) と「全ての $M_3$ 空間は $\mu$」が同値であることを、台帳だけで示した（[D-L1]）。
(ii) mosaical の言い換えと、Baire 空間からの連続写像による必要条件（[D-L2]、[D-L5]）。文献に依らない。
(iii) [L-0269] の局所基 $\mathcal U$ と $\{W_b\}$ は σ-mosaical でない（[D-L6]）。ブリーフィングの小さな問い 2 に否定で答える。ただし $\mathbb P$ 自身にも同じ型の失敗がある（[D-L6] の注）ので、$\mu$ でないことの証拠にはならない。
(iv) 閉集合側と開集合側のどこで壊れるかを、$C_k(\mathbb P)$ の具体的な点の族 $g_x$ で特定した（[D-L7]）。あわせて、全ての局所基を一度に退ける「普遍的な $\Phi$」は存在しないことを示した（[D-L8]）。

## 目標（明示形）と SPEC との関係

**目標 (T)**：位相空間 $Y$ が $M_1$（SPEC §2.4）ならば、高々可算集合 $J$ とパラコンパクトな $F_\sigma$-距離化可能空間 $W_j$（$j\in J$）があって、$Y$ は $\prod_{j\in J}W_j$ に位相埋め込みできる（[L-0069] の $\mu$-空間の定義）。

**SPEC との関係**：途中の補題。(T) と仮定 (H84)「$M_3$ かつ $\mu$ なら $M_1$」（Mizokami 1984、Topology Appl. 17。原論文は未読で、Q-0028 による二次報告。台帳の補題ではない）を合わせると、SPEC の肯定命題 $(P)$ が出る（[D-L1](3)）。(T) から $(P)$ が出るのは (H84) を使うときだけで、(H84) はこの草稿では仮定である。

**この草稿で別に扱う主張**（元の主張とは別のもの）：
- (T3)：全ての $M_3$ 空間は $\mu$-空間である。[D-L1] で (T) と同値。
- (C)：$C_k(\mathbb P,\mathbb R)$ は $\mu$-空間である。(C) が偽なら、[L-0269] より (T) も偽になる。

## 概略
1. [D-L1]：[L-0146]、[L-0186]、[L-0171] により、$M_3$ 空間は $M_1$ 空間の閉部分空間になる。$\mu$ は部分空間に遺伝する。逆向きは [L-0006] による。よって (T)⇔(T3)。
2. [D-L2]：族 $\mathcal A$ が mosaical であることは、「$X$ が可算個の閉集合 $C_k$ の和で、各 $C_k$ の上で型写像 $x\mapsto\{A\in\mathcal A:x\in A\}$ が局所定数」と同値。
3. [D-L3]（Tamano 1985 を仮定）：可分な $M_3$ 位相群が $\mu$ であることは、単位元が σ-mosaical な開近傍基を持つことと同値。$C_k(\mathbb P)$ は可分なので、(C) は 0 の局所基 1 つの問題に帰着する。
4. [D-L5]：$\mathcal A$ が σ-mosaical なら、Baire 空間 $Y$ からの任意の連続写像 $\Phi$ について、$\bigcup_{A\in\mathcal A}\operatorname{Bd}_Y\Phi^{-1}(A)$ は痩せた集合である。
5. [D-L6]：$g_x:=1-\rho(x,\cdot)/2$ とおくと、$g_x\in W_b\iff x\notin K_b$。したがって $\operatorname{Bd}\Phi^{-1}(W_b)=K_b$ で、$\bigcup_b K_b=\mathbb P$ となり、[D-L5] に反する。
6. [D-L7]：$\{\operatorname{cl}W_b\}$ の型は可算個しかなく、mosaical になる。しかし全ての $g_x$ は全ての $\operatorname{cl}W_b$ に入る。開集合側の型 $\{b:x\notin K_b\}$ を変えるのは、$W2$ の条件が 1 点 $y=x$ だけで等号になって破れることである。
7. [D-L8]：Baire 空間 $Y$ からの連続写像 $\Phi$ で、$0$ を値にとらず、$0$ の全ての近傍の逆像が稠密になるものは存在しない（$\{0\}$ が $G_\delta$ だから）。したがって、[D-L5] で $C_k(\mathbb P)$ の全ての局所基を退けるには、局所基ごとに $\Phi$ を選ぶ必要がある。

## 補題と証明

**記号**：$\mathbb N=\{0,1,2,\dots\}$、$\mathbb P=\mathbb N^{\mathbb N}$。$x\ne y$ なら $\rho(x,y):=2^{-\min\{i:x(i)\ne y(i)\}}$、$\rho(x,x):=0$。$\rho$ は $\mathbb P$ の積位相と両立する超距離で、$\rho\le1$ である [標準: Baire 空間の標準超距離]。$X:=C_k(\mathbb P,\mathbb R)$、$B(f;K,\varepsilon)$、$K_b$、$T_b$、$\mathbb B$、$z_s$、$D$、$L^k_s$、$\kappa_f$、$\theta_k$、$W_b$ は [L-0268] の通り。$\operatorname{Bd}_Y(S):=\operatorname{cl}_YS\setminus\operatorname{int}_YS$。

**定義（mosaical）**：$X$ を位相空間、$\mathcal A\subseteq\mathcal P(X)$ とする。型写像を $\tau_{\mathcal A}(x):=\{A\in\mathcal A:x\in A\}$ と定める。$\mathcal A$ が **mosaical** であるとは、$X$ の閉被覆 $\mathcal F=\bigcup_{k\in\mathbb N}\mathcal F_k$ があって、各 $\mathcal F_k$ が離散族（各点に、$\mathcal F_k$ の高々 1 個の元としか交わらない近傍がある）であり、各 $F\in\mathcal F$ の上で $\tau_{\mathcal A}$ が定数であることをいう。$\mathcal A$ が **σ-mosaical** であるとは、$\mathcal A=\bigcup_n\mathcal A_n$ で各 $\mathcal A_n$ が mosaical であることをいう。これは Q-0028 に転記された定義（族が誘導する分割 $\{\bigcap\mathcal A'\setminus\bigcup(\mathcal A\setminus\mathcal A')\}$ を σ-離散閉被覆が細分する）と同じ内容である。分割の細胞は $\tau_{\mathcal A}$ の等位集合だからである。

### D-L1
- **主張**：(1) 任意の $M_3$ 空間 $X$ は、ある $M_1$ 空間 $Z$ の閉部分空間と同相である。(2) $\mu$-空間の任意の部分空間は $\mu$-空間である。(3) (T)⇔(T3)。さらに、(H84) を仮定すれば、(T) から SPEC の $(P)$ が出る。
- **依存**：[L-0146]、[L-0186]、[L-0171]、[L-0006]、[L-0069]（定義だけ）。(3) の後半は仮定 (H84)。
- **証明**：
  1. $X$ を $M_3$ とする。[L-0146] より $X$ は $T_3$ で、閉集合からなる σ-CP 準基 $\mathcal Q=\bigcup_n\mathcal Q_n$（各 $\mathcal Q_n$ は閉集合の CP 族）を持つ。
  2. 各 $n$ で、[L-0186] を $\mathcal B:=\mathcal Q_n$、$S:=X$ に使う。各 $D^n_k$ が閉かつ離散な部分空間である集合列 $(D^n_k)_k$ が得られ、$D^n:=\bigcup_kD^n_k$ は全ての $Q\in\mathcal Q_n$ で $\operatorname{cl}(Q\cap D^n)=\operatorname{cl}(Q\cap X)=Q$ を満たす（$Q$ は閉）。
  3. $D:=\bigcup_{n,k}D^n_k$ は閉離散集合の可算和である。$Q\in\mathcal Q_n$ なら $Q=\operatorname{cl}(Q\cap D^n)\subseteq\operatorname{cl}(Q\cap D)\subseteq Q$ となる。よって [L-0171] の仮定が全て満たされる。
  4. [L-0171] より、$Z=(X\times\{\star\})\cup(D\times\mathbb N)$ は $M_1$ で、$s(x)=(x,\star)$ は閉埋め込み（疎閉埋込）である。これで (1) が示された。
  5. (2)：$e:Y\to\prod_jW_j$ が埋め込みで $A\subseteq Y$ なら、$e|_A$ も埋め込みである [標準: 埋め込みの制限は埋め込み]。$J$ と $W_j$ は変わらない。
  6. (3) の ⇒：$X$ を $M_3$ とする。4 の $Z$ は $M_1$ なので、(T) より $\mu$ である。$X\cong s(X)\subseteq Z$ なので、(2) より $X$ は $\mu$（同相写像と埋め込みの合成も埋め込み）。
  7. (3) の ⇐：$M_1$ 空間は [L-0006] より $M_3$ なので、(T3) より $\mu$。
  8. 後半：$X$ を $M_3$ とする。6 より $X$ は $\mu$ なので、(H84) より $M_1$ である。∎

### D-L2
- **主張**：$X$ を位相空間、$\mathcal A\subseteq\mathcal P(X)$ とする。次は同値。
  (a) $\mathcal A$ は mosaical。
  (b) $X=\bigcup_{k\in\mathbb N}C_k$ となる閉集合 $C_k$ があって、各 $k$ で $\tau_{\mathcal A}|_{C_k}$ が $C_k$ の相対位相で局所定数。
  さらに次の 3 つも成り立つ。
  (c) $\tau_{\mathcal A}$ の値が高々可算個で、各等位集合が $F_\sigma$ なら、$\mathcal A$ は mosaical。
  (d) mosaical な族の部分族は mosaical。σ-mosaical な族の部分族も σ-mosaical。
  (e) 同相写像 $h:X\to X'$ による像 $\{h(A)\}$ は、mosaical 性と σ-mosaical 性を保つ。
- **依存**：[標準: 局所有限な閉集合族の和は閉]
- **証明**：
  1. (a)⇒(b)：$C_k:=\bigcup\mathcal F_k$ とおく。離散族は局所有限なので $C_k$ は閉で、$\bigcup_kC_k=\bigcup\mathcal F=X$。$x\in C_k$ とし、$\mathcal F_k$ の高々 1 元 $F_0$ としか交わらない近傍 $O$ をとる。$x$ は $\mathcal F_k$ のどれかの元に入るので、その元は $F_0$ で、$O\cap C_k\subseteq F_0$。$\tau_{\mathcal A}$ は $F_0$ の上で定数である。
  2. (b)⇒(a)：$\mathcal F_k:=\{C_k\cap\tau_{\mathcal A}^{-1}(t):t\}$（空でないもの）とおく。局所定数性から、各元は $C_k$ で相対開である。補集合は他の等位集合の和なので、これも相対開である。よって各元は $C_k$ で相対閉で、$C_k$ が閉なので $X$ でも閉。離散性：$x\notin C_k$ なら近傍 $X\setminus C_k$ はどの元とも交わらない。$x\in C_k$ なら、$\tau$ が $O\cap C_k$ の上で定数となる近傍 $O$ は、$x$ を含む元としか交わらない。$\bigcup_k\mathcal F_k$ は被覆で、各元の上で $\tau$ は定数である。
  3. (c)：値を $t_0,t_1,\dots$ とし、$\tau^{-1}(t_i)=\bigcup_jE_{i,j}$（$E_{i,j}$ は閉）と書く。各 $\{E_{i,j}\}$ は 1 元からなるので離散族で、$\mathcal F:=\{E_{i,j}\}_{i,j}$ は σ-離散閉被覆であり、各元の上で $\tau$ は定数である。
  4. (d)：$\mathcal A'\subseteq\mathcal A$ なら $\tau_{\mathcal A'}(x)=\tau_{\mathcal A}(x)\cap\mathcal A'$ なので、$\tau_{\mathcal A}$ が定数の集合の上では $\tau_{\mathcal A'}$ も定数。σ の場合は各層に使う。
  5. (e)：$h$ は閉集合、離散族、型写像の等位集合を対応させる。∎

### D-L3（条件付き：Tamano 1985 を仮定）
- **主張**：仮定 (Ta)「$M_3$ 空間 $X$ について、$X$ が $\mu$ ⇔ $X$ が σ-mosaical な開基を持つ」（K. Tamano, *On characterizations of stratifiable μ-spaces*, Math. Japon. 30 (1985), 743–752。原論文は未読で、Q-0028 による二次報告 [要確認]）のもとで、次が成り立つ。$G$ を可分な Hausdorff 位相群で $M_3$ とする。このとき、$G$ が $\mu$ であることと、単位元 $e$ の開近傍からなる σ-mosaical な族 $\mathcal U$ で、$e$ の局所基になるものが存在することは同値。特に (C) は、「$X=C_k(\mathbb P)$ の $\mathbf 0$ が σ-mosaical な開近傍基を持つ」と同値（(Ta) のもとで）。
- **依存**：仮定 (Ta)、[D-L2](d)(e)、[L-0047]（$X$ は $M_3$、$B(f;K,\varepsilon)$ が基本近傍系）。
- **証明**：
  1. ⇒：(Ta) より、σ-mosaical な開基 $\mathcal B$ がある。$\mathcal U:=\{B\in\mathcal B:e\in B\}$ は [D-L2](d) より σ-mosaical で、開基の定義から $e$ の局所基になる。
  2. ⇐：$\mathcal U=\bigcup_n\mathcal U_n$ とし、$D'\subseteq G$ を可算稠密集合とする。$\mathcal B:=\{dU:d\in D',U\in\mathcal U\}=\bigcup_{d,n}d\mathcal U_n$ とおく。左移動 $u\mapsto du$ は同相なので、[D-L2](e) より各 $d\mathcal U_n$ は mosaical で、$\mathcal B$ は σ-mosaical。
  3. $\mathcal B$ が開基であること：$x\in O$（開）とする。$xW\subseteq O$ となる $e$ の近傍 $W$ と、$V^{-1}V\subseteq W$ となる $e$ の近傍 $V$（$(a,b)\mapsto a^{-1}b$ の $(e,e)$ での連続性）をとる。$U\subseteq V$ となる $U\in\mathcal U$ をとる。$xU^{-1}$ は $x$ を含む開集合なので、$d\in D'\cap xU^{-1}$ がある。このとき $d^{-1}x\in U$ より $x\in dU$。また $dU\subseteq xU^{-1}U\subseteq xV^{-1}V\subseteq xW\subseteq O$。
  4. (Ta) より $G$ は $\mu$。
  5. $X=C_k(\mathbb P)$ への適用：$X$ は加法で Hausdorff 位相群になる（$B(f;K,\varepsilon/2)-B(g;K,\varepsilon/2)\subseteq B(f-g;K,\varepsilon)$）。[L-0047] より $M_3$。可分性：$Q:=\{\sum_{s\in S}q_s\mathbf 1_{[s]}:S\subseteq\mathbb N^n\text{ 有限},n\in\mathbb N,q_s\in\mathbb Q\}$ は可算である。$f\in X$、$K$ コンパクト、$\varepsilon>0$ とする。$f|_K$ の一様連続性から、$x,y\in K$、$x|_n=y|_n$ なら $|f(x)-f(y)|<\varepsilon/2$ となる $n$ がある。$K$ と交わる長さ $n$ の $s$ は有限個である（$K$ の各座標の値は有界 [L-0039]）。その各 $s$ に $q_s\in\mathbb Q$ を、ある $y_s\in K\cap[s]$ で $|q_s-f(y_s)|<\varepsilon/2$ となるようにとる。$g:=\sum q_s\mathbf 1_{[s]}$ とすれば、$K$ の上で $|g-f|<\varepsilon$。よって $Q$ は稠密である。∎

### D-L4
- **主張**：$X=C_k(\mathbb P)$ は、$A$ が完全不連結（連結成分が 1 点）で $M$ が距離化可能な積 $A\times M$ には位相埋め込みできない。特に、[L-0068] と [L-0174] の型（「$M_0$ の積 × 距離化可能」の部分空間。[X-0124](ii)）に $X$ は入らない。
- **依存**：[L-0047]、[L-0039]、[標準: $\mathbb P$ は σ-コンパクトでない（Baire の範疇定理と、$\mathbb P$ のコンパクト集合は内部が空であること）]
- **証明**：
  1. $X$ は弧状連結である：$t\mapsto tf$（$t\in[0,1]$）は $\mathbf 0$ から $f$ への道（$B(tf;K,\varepsilon)$ は $|t'-t|\sup_K|f|<\varepsilon$ なら $t'f$ を含む）。
  2. $e:X\to A\times M$ を埋め込みとする。$\pi_A\circ e(X)$ は連結なので 1 点 $\{a_0\}$ になる。よって $e(X)\subseteq\{a_0\}\times M\cong M$ となり、$X$ は距離化可能になる。
  3. $X$ は $\mathbf 0$ で第一可算でない：$\{B(\mathbf 0;K_n,\varepsilon_n)\}_n$ が局所基だとする。$\mathbb P$ は σ-コンパクトでないので、$x\notin\bigcup_nK_n$ がある。$B(\mathbf 0;\{x\},1)$ を含む $B(\mathbf 0;K_n,\varepsilon_n)$ をとる。$K_n$ は閉で $x\notin K_n$ なので、$x\in C$、$C\cap K_n=\emptyset$ となる clopen 集合 $C$ がある。$\mathbf 1_C\in B(\mathbf 0;K_n,\varepsilon_n)\setminus B(\mathbf 0;\{x\},1)$ となり、矛盾する。2 と 3 は両立しない。∎

### D-L5
- **主張**：$X$ を任意の位相空間、$\mathcal A=\bigcup_n\mathcal A_n$（各 $\mathcal A_n$ は mosaical）、$Y$ を Baire 空間、$\Phi:Y\to X$ を連続写像とする。このとき各 $n$ で、$Z_n:=\bigcup_{A\in\mathcal A_n}\operatorname{Bd}_Y(\Phi^{-1}(A))$ は $Y$ で疎（閉包の内部が空）であり、$\bigcup_{A\in\mathcal A}\operatorname{Bd}_Y(\Phi^{-1}(A))$ は $Y$ で痩せている。$\mathcal A$ の元が開集合である必要はない。
- **依存**：[D-L2]、[標準: Baire 空間の開部分空間は Baire]
- **証明**：
  1. [D-L2](a)⇒(b) により、$\mathcal A_n$ に閉被覆 $\{C_{n,k}\}_k$ をとる。$\tau_n:=\tau_{\mathcal A_n}$ は各 $C_{n,k}$ の上で局所定数である。
  2. $G_n:=\bigcup_k\operatorname{int}_Y\Phi^{-1}(C_{n,k})$ は稠密開集合である。実際、$V\ne\emptyset$ を開とすると、$V$ は Baire で、$V=\bigcup_k(V\cap\Phi^{-1}C_{n,k})$ は相対閉集合の可算和である。よってある $k$ で $V\cap\Phi^{-1}C_{n,k}$ が $V$ の中で空でない内部 $V'$ を持つ。$V'$ は $Y$ で開で、$V'\subseteq\operatorname{int}_Y\Phi^{-1}(C_{n,k})$。
  3. $y\in\operatorname{int}_Y\Phi^{-1}(C_{n,k})$ とする。$\tau_n$ が $O\cap C_{n,k}$ の上で定数となる $\Phi(y)$ の近傍 $O$ をとる。$N:=\Phi^{-1}(O)\cap\operatorname{int}_Y\Phi^{-1}(C_{n,k})$ は $y$ の近傍で、$y'\in N$ なら $\Phi(y')\in O\cap C_{n,k}$ なので、$\tau_n(\Phi(y'))=\tau_n(\Phi(y))$。よって各 $A\in\mathcal A_n$ について、$N\subseteq\Phi^{-1}(A)$ か $N\cap\Phi^{-1}(A)=\emptyset$ のどちらかで、$y\notin\operatorname{Bd}_Y\Phi^{-1}(A)$。
  4. 3 より $Z_n\cap G_n=\emptyset$ なので、$Z_n\subseteq Y\setminus G_n$。右辺は閉集合で、2 より内部が空。よって $Z_n$ は疎で、$\bigcup_nZ_n$ は痩せている。∎

### D-L6
- **主張**：$x\in\mathbb P$ に $g_x(y):=1-\tfrac12\rho(x,y)$ を対応させる。
  (1) $\Phi:\mathbb P\to X$、$\Phi(x)=g_x$ は連続である。
  (2) 全ての $x\in\mathbb P$ と $b\in\mathbb B$ について、$g_x\in W_b\iff x\notin K_b$。
  (3) $\mathbb B'\subseteq\mathbb B$ で $\bigcup_{b\in\mathbb B'}K_b$ が $\mathbb P$ で痩せていないなら、$\{W_b:b\in\mathbb B'\}$ は σ-mosaical でない。特に $\{W_b:b\in\mathbb B\}$ は σ-mosaical でない。
  (4) [L-0269] の $\mathcal U=\{2^{-n}W_b:(n,b)\in J\}$ は σ-mosaical でない。$\mathcal U$ の平行移動 $\{d+U:d\in D',U\in\mathcal U\}$（[D-L3] の 2 の形の開基）も σ-mosaical でない。
- **依存**：[L-0268]、[L-0269]、[D-L2](d)(e)、[D-L5]、[L-0039]、[標準: Baire の範疇定理（$\mathbb P$ は完備距離化可能）]
- **証明**：
  1. (1)：$g_x$ は連続で、値は $[\tfrac12,1]$ にある（$0\le\rho\le1$）。三角不等式から $|g_x(y)-g_{x'}(y)|\le\tfrac12\rho(x,x')$ なので、$\rho(x,x')<2\varepsilon$ なら $g_{x'}\in B(g_x;K,\varepsilon)$ が全ての $K$ で成り立つ。
  2. (2)：$g:=g_x$ とする。全ての $y$ で $|g(y)|\ge\tfrac12$ なので、どの $s,k$ についても $g\notin L^k_s$ である（$L^k_s$ はある $n$ で $|g(y^s_n)|<\tfrac12$ を要求する）。よって $\kappa_g\equiv0$ で、$\theta_{\kappa_g(s)}=\theta_0=1$。$D_s$ の番号づけには依らない。
  3. $g(y)<1\iff y\ne x$ である（$\rho(x,y)=0\iff y=x$）。よって (W1) は「全ての $s\in T_b$ で $z_s\ne x$」、(W2) は「全ての $y\in K_b$ で $y\ne x$」、すなわち $x\notin K_b$ と同値。
  4. $x\notin K_b$ なら (W2) が成り立つ。$s\in T_b$ なら $z_s\in K_b$（[L-0268] A）なので $z_s\ne x$ となり、(W1) も成り立つ。よって $g\in W_b$。$x\in K_b$ なら (W2) が破れるので $g\notin W_b$。
  5. (3)：(2) より $\Phi^{-1}(W_b)=\mathbb P\setminus K_b$。$K_b$ はコンパクトなので内部が空である（$[u]\cong\mathbb P$ はコンパクトでない）。よって $\mathbb P\setminus K_b$ は稠密開集合で、$\operatorname{Bd}(\mathbb P\setminus K_b)=K_b$。$\{W_b:b\in\mathbb B'\}$ が σ-mosaical なら、[D-L5]（$Y=\mathbb P$）より $\bigcup_{b\in\mathbb B'}K_b$ は痩せている。これは仮定に反する。$\mathbb B'=\mathbb B$ の場合、$x\in\mathbb P$ に $b(i):=\max_{j\le i}x(j)$ とすれば $b\in\mathbb B$、$x\in K_b$ なので $\bigcup_bK_b=\mathbb P$ となり、Baire の範疇定理より痩せていない。
  6. (4)：$\mathbb B'_n:=\{b:(n,b)\in J\}=\{b:d_0,\dots,d_n\in K_b\}$ とおく。$x\in\mathbb P$ に $b(i):=\max_{j\le i}\max(x(j),d_0(j),\dots,d_n(j))$ とすれば $b\in\mathbb B'_n$ かつ $x\in K_b$ なので、$\bigcup_{b\in\mathbb B'_n}K_b=\mathbb P$。5 より $\{W_b:b\in\mathbb B'_n\}$ は σ-mosaical でない。$h\mapsto2^{-n}h$ は同相なので、[D-L2](e) より $\mathcal U_n:=\{2^{-n}W_b:b\in\mathbb B'_n\}$ も σ-mosaical でない。$\mathcal U\supseteq\mathcal U_n$ なので、[D-L2](d) より $\mathcal U$ も σ-mosaical でない。平行移動の族は、ある $d$ について $d+\mathcal U$ を部分族に含み、$d+\mathcal U$ は $\mathcal U$ の同相像なので、同じ理由で σ-mosaical でない。∎
- **注（この結果の限界）**：同じ現象は距離化可能な $\mathbb P$ でも起きる。$\{\mathbb P\setminus K:K\subseteq\mathbb P\text{ コンパクト}\}$ は CP 開族である（各元は稠密なので、どの部分族でも和の閉包と閉包の和はともに $\mathbb P$。空の部分族は自明）。$\Phi=\mathrm{id}$ として [D-L5] を使うと、$\operatorname{Bd}(\mathbb P\setminus K)=K$ で $\bigcup K=\mathbb P$ なので、σ-mosaical でない。$\mathbb P$ は $\mu$ なので、1 つの CP 開族や開基が σ-mosaical でないことから、$\mu$ でないことは出ない（ブリーフィングの注意の具体例）。[D-L6] は、$\{W_b\}$ を $\Phi$ で引き戻すと、まさにこの族 $\{\mathbb P\setminus K_b\}$ になることを示している。

### D-L7（閉集合側は可算型、開集合側で壊れる）
- **主張**：(1) 全ての $f\in X$ について、有限集合 $F_f\subseteq\mathbb N^{<\mathbb N}$ があって、$\{b\in\mathbb B:f\in\operatorname{cl}W_b\}=\{b:T_b\cap F_f=\emptyset\}$。したがって、$\{\operatorname{cl}W_b:b\in\mathbb B\}$ の型は高々可算個の値しかとらず、この族は mosaical である。
  (2) [D-L6] の $g_x$ は、全ての $b$ で $g_x\in\operatorname{cl}W_b$ を満たす。よって閉包の型は $x$ によらず $\mathbb B$ 全体だが、開集合の型 $\{b:x\notin K_b\}$ と境界の型 $\{b:g_x\in\operatorname{cl}W_b\setminus W_b\}=\{b:x\in K_b\}$ は $x$ によって変わる。より正確には、全ての $x$ と $m$ について、$x'\in[x|_m]$ と $b\in\mathbb B$ で、$x\in K_b$ かつ $x'\notin K_b$ となるものがある。すなわち、境界の型 $x\mapsto\{b:x\in K_b\}$ はどの点でも局所定数でない。
- **依存**：[L-0268]（C の 7–9、E、F の 25）、[L-0267]、[L-0013]、[D-L2](c)
- **証明**：
  1. (1)：$s\in T_b\cap\mathrm{Bad}(f)$ なら、[L-0268] の 9 より $V_s\cap W_b=\emptyset$ かつ $f\in V_s$ なので、$f\notin\operatorname{cl}W_b$。逆に $T_b\cap\mathrm{Bad}(f)=\emptyset$ なら、[L-0268] E より $f\in\operatorname{cl}W_b$。よって $f\in\operatorname{cl}W_b\iff T_b\cap\mathrm{Bad}(f)=\emptyset$。
  2. [L-0268] の 25 より $\mathrm{Bad}(f)$ は条件 (∗) を満たす。[L-0267] の有限集合 $F_f\subseteq\mathrm{Bad}(f)$ をとると、$T_b\cap\mathrm{Bad}(f)\ne\emptyset\iff T_b\cap F_f\ne\emptyset$（⇐ は $F_f\subseteq\mathrm{Bad}(f)$ から）。有限集合は可算個しかないので、型の値も可算個である。
  3. 値 $t=\{b:T_b\cap F=\emptyset\}$ の等位集合は $\bigcap_{b\in t}\operatorname{cl}W_b\cap\bigl(X\setminus\bigcup_{b\notin t}\operatorname{cl}W_b\bigr)$ である。[L-0268](2)（CP）より $\bigcup_{b\notin t}\operatorname{cl}W_b=\operatorname{cl}\bigcup_{b\notin t}W_b$ は閉なので、等位集合は閉集合と開集合の共通部分になる。[L-0013] より $X$ は完全正規なので、開集合は $F_\sigma$ で、等位集合も $F_\sigma$。[D-L2](c) より mosaical である。
  4. (2)：$g=g_x\le1<\tfrac32\le\eta_k$ なので、どの $s,k$ についても $g\notin N^k_s$（$N^k_s$ はある点で $|g|>\eta_k$ を要求する）。よって $\bar\kappa_g(s)=|s|$ で、$\theta_{|s|}\ge1\ge g$ だから $\mathrm{Bad}(g)=\emptyset$。1 より全ての $b$ で $g\in\operatorname{cl}W_b$。開集合の型と境界の型の式は、[D-L6](2) と、全ての $b$ で $g_x\in\operatorname{cl}W_b$ であることから出る。
  5. 局所定数でないこと：$x$、$m$ を与え、$b(i):=\max_{j\le i}x(j)$ とおく。$b\in\mathbb B$、$x\in K_b$。$x':=x|_m{}^\frown(b(m)+1)^\frown0^\omega$ とすると、$x'\in[x|_m]$ で $x'(m)>b(m)$ なので $x'\notin K_b$。∎

**壊れる段の特定**（ブリーフィングの「示せない場合」への回答）：$\{\operatorname{cl}W_b\}$ の分割は、細胞が可算個で各細胞が $F_\sigma$ なので、そのまま σ-離散閉被覆で細分できる（[D-L7](1)）。これを $\{W_b\}$ の分割に移す段で、閉包の 1 つの細胞 $\bigcap_b\operatorname{cl}W_b$ の中に $\{g_x:x\in\mathbb P\}$ という $\mathbb P$ の連続像があり、その上で境界の型 $\{b:x\in K_b\}$ がどの点でも局所定数でない。この段が Baire の範疇定理で壊れる（[D-L5]、[D-L6]）。境界に入る原因は (W2) の条件で、$y=x$ の 1 点だけで $|g_x(x)|=\theta_{\kappa}$ と等号になる。ブリーフィングの「足りない段」（[L-0050] の $F\subseteq\overline B$ が $B$ と境界の両方に交わりうる）は、この空間でこの形をとる。

### D-L8（全ての局所基を一度に退ける写像はない）
- **主張**：$Y$ を空でない Baire 空間、$\Phi:Y\to X=C_k(\mathbb P)$ を連続とし、全ての $y$ で $\Phi(y)\ne\mathbf 0$ とする。このとき、$\mathbf 0$ の局所基 $\mathcal U$ で、全ての $U\in\mathcal U$ について $\Phi^{-1}(U)$ が稠密になるものは存在しない。
- **依存**：[L-0269] の 1 の可算稠密集合 $D=\{d_0,d_1,\dots\}$、[標準: Baire の範疇定理]
- **証明**：
  1. そのような $\mathcal U$ があるとする。$V_k:=\{f:|f(d_i)|<1/k\ (i\le k)\}$（$k\ge1$）は $\mathbf 0$ の開近傍なので、$U_k\subseteq V_k$ となる $U_k\in\mathcal U$ がある。$\Phi^{-1}(V_k)\supseteq\Phi^{-1}(U_k)$ は稠密開集合である。
  2. Baire 性より、$\bigcap_k\Phi^{-1}(V_k)$ に点 $y$ がある。$\Phi(y)$ は全ての $d_i$ で 0 になり、$D$ が稠密で $\Phi(y)$ は連続なので、$\Phi(y)=\mathbf 0$。矛盾する。∎
- **意味**：仮に、全ての $\mathbf 0$ の局所基 $\mathcal U$ で「$\Phi^{-1}(U)$ が稠密」となる $\Phi$ があれば、$\bigcup_{U\in\mathcal U}\operatorname{Bd}\Phi^{-1}(U)=\bigcup_U(Y\setminus\Phi^{-1}U)=Y$（$\mathcal U$ は $\Phi(y)\ne\mathbf 0$ を分離する）となる。[D-L5] と [D-L3] から (C) が偽、したがって (T) が偽になるはずだった。[D-L8] はこの近道を閉じる。[D-L6] が成功したのは、$\{W_b\}$ では $\Phi^{-1}(W_b)$ の補集合が、それぞれ非可算個のコンパクト集合 $K_b$ のどれかになっていたからである。

## 目標の証明（または反例）
(T) は示せなかった。反例も得られなかった。(C) も決まらなかった。

(T) を同値な形 (T3) に言い換えた（[D-L1]）。(C) は、(Ta) のもとで「$\mathbf 0$ の σ-mosaical な開近傍基の存在」に帰着した（[D-L3]）。

- **肯定側で止まった段**：[L-0269] の CP 局所基は σ-mosaical でない（[D-L6]）。別の局所基を作る必要があり、作れなかった。
- **否定側で止まった段**：(C) を否定するには、次の (N) を示せば足りる（[D-L5]、[D-L3]、(Ta) による）。(N) は十分条件である。必要かどうかは調べていない。
  > (N)：$X=C_k(\mathbb P)$ の $\mathbf 0$ の開近傍からなる任意の局所基 $\mathcal U$ について、Baire 空間 $Y$ と連続写像 $\Phi:Y\to X$ で、$\bigcup_{U\in\mathcal U}\operatorname{Bd}_Y\Phi^{-1}(U)$ が痩せていないものが存在する。

  [D-L8] により、$\Phi$ を $\mathcal U$ によらずにとる形では (N) を示せない。

**整合性の確認**（証明ではない）：Gruenhage–Tamano 2005 は、$X$ が σ-コンパクト Polish なら $C_k(X)$ は $\mu$ だと報告している（[文献: Gruenhage–Tamano 2005, Thm 2.1]、Q-0028 による。原論文は未読）。[D-L6] の議論で使った「コンパクト集合はどれも内部が空で、その非可算和が全体を覆う Baire 空間」という性質は、σ-コンパクトな Baire 空間では成り立たない（Baire の範疇定理より、あるコンパクト集合が内部を持つ）。[D-L6] の型の障害がそのような空間で起きないことは、この報告と矛盾しない。

## 行き詰まった箇所（あれば）
1. **(C) の肯定**：$C_k(\mathbb P)$ の $\mathbf 0$ に、σ-mosaical な開近傍基を作る段。[D-L5] から、候補の基 $\mathcal U$ は少なくとも次を満たす必要がある：全ての Baire 空間 $Y$ と連続な $\Phi$ について、$\bigcup_{U}\operatorname{Bd}\Phi^{-1}(U)$ が痩せている。[L-0268] の $W_b$ は、$g_x$ について (W2) が等号で破れることで、これを満たさない。(W2) の閾値 $\theta_{\kappa}$ を、$x$ の近くの値に応じて連続に動かす改良を考えたが、CP 性（[L-0268] F）と両立する形は見つけられなかった。
2. **(C) の否定**：自己完結した形で必要な主張は上の (N)。[D-L8] より、局所基ごとに $\Phi$ を選ぶ必要がある。止まった段は、任意の局所基 $\mathcal U$ について、$\mathcal U$ の元に含まれる基本近傍 $B(\mathbf 0;K,\varepsilon)$ の $K$ を、$\Phi$ の境界に反映させる方法がないことである。
3. 小さな問い 1（各層の $\{\overline B\setminus B\}$ も mosaical な σ-CP 開基）：$\{W_b\}$ では、$\{\operatorname{cl}W_b\}$ が mosaical で $\{W_b\}$ が σ-mosaical でないので、$\{\operatorname{cl}W_b\setminus W_b\}$ も σ-mosaical でない（理由：$\tau_{\{W_b\}}(f)=\tau_{\{\operatorname{cl}W_b\}}(f)\setminus\tau_{\{\partial W_b\}}(f)$ なので、両方が σ-mosaical なら、それぞれの層の閉被覆の共通部分をとって $\{W_b\}$ も σ-mosaical になる。σ の層の組合せは可算個）。一般の $M_1$ 空間について問い 1 が肯定できるかどうかは分からない。
4. 小さな問い 3（[L-0171] の $Z$ が $\mu$ であることが $X$ の $\mu$ から出るか）は扱っていない。

## 探索の記録（短く）
- 「$M_0$ の積 × 距離化可能」への埋め込み（Itô と [L-0174] の経路）：[D-L4] により $C_k(\mathbb P)$ には使えない（弧状連結で、距離化可能でないため）。
- σ-コンパクトな $X_n$ と連続な $h_n:X_n\to\mathbb P$ による合成写像 $f\mapsto(f\circ h_n)_n$ で、$C_k(\mathbb P)\hookrightarrow\prod C_k(X_n)$ を作り、Gruenhage–Tamano を移す案は捨てた。埋め込みなら、全てのコンパクト集合が $\bigcup h_n(X_n)$ に含まれることになり（clopen な隆起関数で確かめられる）、$\mathbb P$ が σ-コンパクトになってしまうからである。この議論は検証に回していない。
- 「$0$ の任意の局所基に対して逆像が稠密な $\Phi$」で全ての基を一度に退ける案：[D-L8] で、そのような $\Phi$ は存在しない。
- $\{W_b\}$ の開集合側の型が、有限データで決まるか（閉集合側の [D-L7](1) の類似）：[D-L6] の $g_x$ で、型 $\{b:x\notin K_b\}$ が非可算個の値をとることがわかったので、[D-L2](c) の経路は捨てた。
- E$^{\mathbb N}$（[X-0097]）の上での型の計算：$\{0,1\}$ 値の関数は全ての $W_b$ に入ることがわかり（$\kappa\ge1$ で $\theta\ge\frac32$）、情報がないので捨てた。
- 計算実験は使っていない（全て手計算）。

## 形式化メモ
- [D-L2]、[D-L5] は一般位相だけで書ける。`BaireSpace`、`IsNowhereDense`、`IsMeagre`、`frontier`（$\operatorname{Bd}$）、`LocallyFinite` を使う予定。宣言名は今回検索していないので、使う前に確かめる必要がある。
- [D-L6] は [L-0268] の定義（$\kappa_f$ の再帰、$W_b$）を Lean で書く必要があり、[L-0268] が未着手なので重い。ただし $\kappa_g\equiv0$ の議論は短い。$\mathbb P$ の超距離は Mathlib の `PiNat.dist`（[要確認]：名前と、$2^{-n}$ の正規化の一致）で代用できる可能性がある。
- [D-L1] は [L-0171] と [L-0186] が未着手なので条件付きになる。[L-0146] は形式検証済み。
- [D-L3] は (Ta) を仮定にするので、形式化の対象にしない。
