# 草稿 R33-P3

## 結果の分類
部分結果（原稿の空間 1 個についての結果。指定された標的は、下の読みの下で完全に証明した。主定理の肯定ではない）

- **標的**: $(Y,\tau)$ は距離化可能な閉部分空間の可算和である。よって $(Y,\tau)$ が $M_3$ なら $M_1$ である（[L-0264](2)、非形式検証済み）。証明した。
- **(A1)(i)〜(v)**: 達成。ただし列の条件（L209–214, L233–239）を満たす全ての選び方で (A1)(i) が成り立つ、という形は偽である（D-L7）。原稿が主張する $Q=\bigcup S_n$ を満たす選び方は存在する（D-L0）。
- **(A2)**: 達成（穴の段は $m_5$ 以上）。
- **(A3)**: 達成。点の列 $p_1,\dots,p_k$ への依存は「穴が空になるかどうか」にしか現れないので、直した形でも可算性が成り立つ（D-L4）。直した形で可算和の証明が通る。

## 目標（明示形）と SPEC との関係

$m,y_0$ を固定し $Y=g_m(y_0)$ とする（L3870）。原稿の Definition A〜C と L4416–4435 の位相 $\tau$（下の読み (R-a)、(R-b) のどちらでも）について、$Y=\bigcup_{e\in\mathbb N}K_e$ で、各 $K_e$ は $(Y,\tau)$ の閉集合かつ部分空間として距離化可能である。`SPEC.md` の主定理を 1 つの空間に限った形で、主定理より弱い。

### 採った読み
1. **$Q$**: $Q:=\bigcup_nS_n$（L274, L279, L574）。
2. **番号**: Construction 3.1 の列の添字 $j$ は、$Q$ の $\Delta$ 順で何番目か（1 始まり。0 の番号が 1）。L575–576 の「$j=i+1$」の読みである。L585 以降の表は列が $q_1$ から始まるので、この読みでないと $q_0=0$ が抜け、Prop 3.1(1) の分割が崩れる。
3. **$Q_{al}$**: 定義式 L449–450（親が $Q_{a,l-1}$ にあり、子の番号が $\le a$）を採る。L452–453 の「$S_l$ の最初の $a^l$ 個」は定義式と合わない。$a=2,l=2$ では後者は「第 1 子の第 3 子」を含み、その区間は「第 1 子」の区間に含まれるので、原稿が主張する c.o.D に反する。
4. **Ln cover**: Definition Ln, Ln′（L1387–1425）のとおり、「互いに素な $g_d(s)$ の族で、各元の $H_d(s)$ が対象 $B$ と交わり、和が $B$ を含む」。
5. **穴の $H$ 集合**: $\mathscr G_d$ の元 $g(r,t)$ に対応するのは $H(r,t)$（Note D3, L868–872）。
6. **$\tau$**:
   - (R-a): Definition A〜C で開かつ閉とされた集合と、その補集合を準開基とする（L4522–4523）。
   - (R-b): L4416–4435 の $g_\ell(x)\cap E$、$g_\ell(x)-E$ の有限共通部分 $\mathscr U$ を開基とする。
7. **$E$ の漸化式と $z$ の選別**: 原稿に複数の形がある（L3595, L3710–3712, L3846–3857, L3877–3890）。下の D-L5 はどの形も含む。

## 概略

1. $Q=\bigcup S_n$ は正整数の有限列の木になり、(A1) はそこから直接出る。
2. 各セル $C_\lambda$ の穴は、$\alpha$ については $\alpha(v)$ と $\alpha(m+v)$ の 2 値だけで決まる。$p$ の列や帰納法の中の $z$ の選別は、穴を「そのまま使う」か「空にする」かを決めるだけである。
3. 原稿の集合は全て、$g_l(x)$ と「穴の和」から、有限和・補集合・$g[p,\cdot]$（$p\ge m_3$）で作られる。
4. $y$ の $H_{m_3}$ 類 $K$ に $g_{m_3}$ 近傍が届く点の集合 $Z$ は有限個のセルしか含まないので、上の集合の $Z$ 上の跡は可算通りである。
5. よって $K$ は第二可算。閉かつ正則 $T_1$ なので距離化可能で、$K$ は可算個で $Y$ を覆う。

## 補題と証明

記号: $\mathbb N=\{1,2,\dots\}$。$e_0=0,e_1,e_2,\dots$ は $[0,1)$ の有理数の番号づけ $0,\frac12,\frac13,\frac23,\dots$（L186–187）。$m_j=m+j$。

### D-L0（Construction 1 は $Q=\bigcup S_n$ となるように実行できる）
- 主張: L201–270 の条件を全て満たし、$\bigcup_nS_n=\mathbb Q\cap[0,1)$（非交和）となる列の選び方が存在する。
- 依存: なし
- 証明:
  1. $S_0=\{0\}$。$c\in S_t$ の「隙間」を $(c,c^+)$ とする。$c^+$ は L224–230 の $q_{i0}$ である。帰納的に、$S_t$ の点の隙間は互いに素で $\bigcup_{s\le t}S_s$ の点を含まない。
  2. $c\in S_t$ の子の列の第 1 項 $f$ は L237–239 で指定される: 隙間の有理数 $q$ で $c^+-q\le2^{-(t+1)}$ を満たす最初のもの（$t=0$ では L212–214）。
  3. $x^*$ を隙間の中で番号 $e_N$ の $N$ が最小の有理数とする。$x^*<f$ なら第 2 項を $x^*$ にする。残りの項は $c$ に収束する狭義減少列を任意に取る。子の隙間は $(f,c^+)$ と（第 $j$ 子、第 $j-1$ 子）で、段 1 の帰納条件を保つ。
  4. $x=e_N$（$x\ne0$）が $\bigcup S_n$ に入ることを $N$ の帰納法で示す。$e_M$（$M<N$）は全て $\bigcup_{s\le T}S_s$ にあるとする。$x\notin\bigcup S_n$ と仮定する。子は親の隙間の中で親へ減少するので、全ての $t$ で $x$ はある $d_t\in S_t$ の隙間 $(d_t,d_t^+)$ にある。
  5. $t\ge T$ では $x$ がその隙間の $x^*$ である。$x<f$ なら $x$ は第 2 項になり矛盾。よって $x>f$ で、$d_{t+1}=f$、$d_{t+1}^+=d_t^+$。
  6. したがって $t\ge T$ で $d_t^+=D$ は一定で、$x>d_{t+1}\ge D-2^{-(t+1)}$。$t\to\infty$ で $x\ge D$ となり、$x<D$ に反する。∎

### D-L1（木の模型と (A1)）
- 主張: $Q=\bigsqcup S_n$ のとき、$c\in S_t$ を子の番号の列 $(c_1,\dots,c_t)\in\mathbb N^t$ と同一視する（$c{}^\frown j$ は第 $j$ 子）。$a\in\mathbb N$ に対し $[c,ca)$ を $Q$ 内の区間 $\{q: c\le q<c{}^\frown a\}$ とする。$\kappa(c)\ge1$ を $c$ の $\Delta$ 順の番号（1 始まり）とする。このとき次が成り立つ。
  - (0) $[c,ca)=\{c\}\cup\{c{}^\frown j{}^\frown u: j>a,\ u \text{ は有限列}\}$。
  - (i) $\mathscr I_a=\{[c,ca): c \text{ の成分は全て}\le a\}$ は $Q$ の分割である。
  - (ii) $b>a$、$J_b\in\mathscr I_b$、$J_a\in\mathscr I_a$ なら、$J_b\cap J_a=\emptyset$ か $J_b\subset J_a$。
  - (iii) $d\in(c,ca)$ なら $\kappa(d)>a$ で、全ての $b$ で $[d,db)\subset(c,ca)$。
  - (iv) $b\ge a$ なら $[c,cb)\subset[c,ca)$。$z\notin[c,ca)$ なら、ある $b_0$ があり、全ての $b\ge b_0$ で $[z,zb)\cap[c,ca)=\emptyset$。$d\ne c$ なら、大きい $b$ で $d\notin[c,cb)$。
  - (v) $i_p(x)$ を $(x_1,\dots,x_p)$ の番号（$H(p,i)$ の $i$）とすると、$i_{p+1}(x)\ge i_p(x)$、かつ $i_p(x)\ge\kappa(x_k)$（$k\le p$）。
- 依存: D-L0
- 証明:
  1. (0)。子は $(c,c^+)$ の中にあり、帰納法で $c$ の子孫は全て $[c,c^+)$ にある。$c{}^\frown j$ の子孫は、$j\ge2$ なら $[c{}^\frown j,c{}^\frown(j-1))$、$j=1$ なら $[c{}^\frown1,c^+)$ にある。段 $\le t$ の他の点は隙間 $(c,c^+)$ にない。段 $>t$ の点は、段 $t$ の 1 つの隙間にあるとき、その点の子孫である。$c{}^\frown j$ の子孫が $c{}^\frown a$ より小さいのは $j>a$ のときに限る。
  2. (i)。$z\in Q$ の成分が全て $\le a$ なら $c=z$。そうでなければ、$c$ を最初の $>a$ の成分の直前までの接頭辞とする。(0) より $z\in[c,ca)$。成分が全て $\le a$ の $c'$ で $z\in[c',c'a)$ となるものは、(0) よりこの $c$ だけである。
  3. (ii)。$z$ を共有するとする。$J_a=[c,ca)$、$J_b=[d,db)$ の $c,d$ は、段 2 より $z$ の接頭辞で、成分が全て $\le a$（$\le b$）の最長のもの。よって $c$ は $d$ の接頭辞。$d=c$ なら (0) より $J_b\subset J_a$。$d\ne c$ なら $c$ の次の成分は $>a$ で、$d$ の部分木は $[c,ca)$ に含まれる。
  4. 番号。L295–299 の公式より、$S_k$ の中の番号を $l$ とすると $\kappa$ は $(k+l-2)(k+l-1)/2+k$ に定数を加えたもの（原稿の式は 1 ずれるが、以下に影響しない）で、$l=(n+j-2)(n+j-1)/2+n$（$n$ は親の $S_{k-1}$ 内の番号、$j$ は子の番号）。$l\ge j$、$l\ge n$ なので、$\kappa(c{}^\frown j)\ge j$、$\kappa(c{}^\frown j)>\kappa(c)$。
  5. (iii)。(0) より $d=c{}^\frown j{}^\frown u$（$j>a$）。段 4 より $\kappa(d)\ge j>a$。$d$ の部分木は $c{}^\frown j$ の部分木に含まれる。
  6. (iv)。第 1 の主張は (0)。第 2: $z$ が $c$ の真の接頭辞で $c$ の次の成分が $j$ なら、$b\ge j$ で $[z,zb)$ は $c$ の部分木と素。それ以外の場合は $z=c{}^\frown j{}^\frown u$（$j\le a$）か、$z$ と $c$ が比較不能で、$z$ の部分木が $[c,ca)$ と素。第 3 は (0) から直ちに出る。
  7. (v)。$i_1(x)=\kappa(x_1)$、$i_{p+1}=\Delta(i_p,\kappa(x_{p+1}))$、$\Delta(i,j)=(i+j-2)(i+j-1)/2+i$（L612–615）。$i,j\ge1$ で $\Delta(i,j)\ge i$ かつ $\Delta(i,j)\ge(j-1)(j-2)/2+1\ge j$。帰納法で (v)。∎

### D-L2（$g_p$ の性質）
$x\in X=Q^{\mathbb N}$、$p\ge1$、$i=i_p(x)$、$a=p+i$ とし、$J_r(x)$ を $x_{p+r}$ を含む $\mathscr I_a$ の元とする（L752–818）。
$$H_p(x)=\{w:w_k=x_k\ (k\le p),\ w_{p+r}\in J_r(x)\ (r\le i)\},\quad g_p(x)=\{w:w_k\in[x_k,x_ka)\ (k\le p),\ w_{p+r}\in J_r(x)\ (r\le i)\}.$$
$g[p,A]=\bigcup_{s\in A}g_p(s)$（L1307）。
- 主張:
  - (a) $y\in g_p(s)$ なら $i_p(y)\ge i_p(s)$ かつ $g_p(y)\subset g_p(s)$。
  - (b) $g_{p+1}(x)\subset g_p(x)$、$H_{p+1}(x)\subset H_p(x)$。
  - (c) $H_p$ 類は $X$ の分割で、$g_p(s)$ と $g[p,A]$ は $H_p$ 類の和。
  - (d) 1 点 $y$ を含む $g_p(s)$（$p$ 固定）は有限通り。
  - (e) $z\notin H_q(y)$ なら、大きい $l$ で $g_l(z)\cap H_q(y)=\emptyset$。
  - (f) $z\ne y$ なら、ある $l$ で $z\notin g_l(y)$。$z\notin g_l(x)$ なら、大きい $r$ で $g_r(z)\cap g_l(x)=\emptyset$。
  - (g) $g_p(c)\cap g_p(t)\ne\emptyset$ なら、一方が他方に含まれる。
- 依存: D-L1
- 証明:
  1. (a)。$i=i_p(s)$、$a=p+i$。ある $k\le p$ で $y_k\ne s_k$ なら、$y_k\in(s_k,s_ka)$ なので D-L1(iii)(v) より $i_p(y)\ge\kappa(y_k)>a>i$。全ての $k$ で $y_k=s_k$ なら $i_p(y)=i$。よって $b=p+i_p(y)\ge a$。$k\le p$ では D-L1(iii)(iv) より $[y_k,y_kb)\subset[s_k,s_ka)$。$r\le i$ では $J_r(y)\in\mathscr I_b$ と $J_r(s)\in\mathscr I_a$ が $y_{p+r}$ を共有するので、D-L1(i)(ii) より $J_r(y)\subset J_r(s)$。
  2. (b)。$i'=i_{p+1}(x)\ge i$（D-L1(v)）、$b=p+1+i'>a$。座標 $k\le p$ は D-L1(iv)。座標 $p+1$: $x_{p+1}\in J_1(x)=[c,ca)$ なので、(iii)(iv) より $[x_{p+1},x_{p+1}b)\subset J_1(x)$。座標 $p+r$（$2\le r\le i$）は $g_{p+1}(x)$ でも制約され（$r-1\le i'$）、(ii) より新しい区間は $J_r(x)$ に含まれる。$H$ も同じ座標ごとの確認である。
  3. (c)。$w\in H_p(x)$ なら $w$ の先頭 $p$ 座標と区間 $J_r$ は $x$ と同じなので $H_p(w)=H_p(x)$、$g_p(w)=g_p(x)$。$y\in g_p(s)$、$w\in H_p(y)$ なら $w\in g_p(w)=g_p(y)\subset g_p(s)$。
  4. (d)。(a) より $i_p(s)\le i_p(y)$。番号 $i$ は $s|p$ を決め、$J_r(s)$ は $y_{p+r}$ を含む $\mathscr I_{p+i}$ の元（D-L1(i)）。よって高々 $i_p(y)$ 通り。
  5. (e)。ある $k\le q$ で $z_k\ne y_k$ なら、$l\ge\max(q,\kappa(y_k))$ とする。$w\in g_l(z)\cap H_q(y)$ は $w_k=y_k\in(z_k,z_kb)$（$b>l$）を与え、(iii) より $\kappa(y_k)>b>l$ で矛盾。$z|q=y|q$ なら $i_q$ は共通で、ある $r$ の $J_r(z)\ne J_r(y)$ は素。よって $g_q(z)\cap H_q(y)=\emptyset$ で、(b) より $l\ge q$ でも素。
  6. (f)。第 1: $z_k\ne y_k$ なる $k$ をとり、$l\ge k$ を大きく取れば D-L1(iv) より $z_k\notin[y_k,y_kb)$（$b>l$）。第 2: ある座標 $k$ で $z_k$ が $g_l(x)$ の第 $k$ 区間 $J$ にない。D-L1(iv) より大きい $b$ で $[z_k,z_kb)\cap J=\emptyset$。$r\ge k$ なら $g_r(z)$ は座標 $k$ を $[z_k,z_kb)$（$b>r$）に制約する。
  7. (g)。$w$ を交点、$i_c\le i_t$ としてよい（対称）。$k\le p$ で $c_k\ne t_k$ のとき、$w_k$ が両区間にあるので $c_k,t_k$ はともに $w_k$ の接頭辞で、比較可能。$c_k$ が $t_k$ の真の子孫なら $c_k\in(t_k,t_k(p+i_t))$ で、$i_c\ge\kappa(c_k)>p+i_t>i_t$ となり矛盾。よって $t_k\in(c_k,c_k(p+i_c))$。$r\le i_c$ では D-L1(i)(ii) より $J_r(t)\subset J_r(c)$。よって $t\in g_p(c)$ で、(a) より $g_p(t)\subset g_p(c)$。∎

### D-L3（Ln cover の存在と一意性、セル分割 = (A2)(i)）
- 主張:
  - (a) 任意の $B\subset X$ と段 $d$ に対し、読み 4 の Ln cover はちょうど 1 つ存在し、$\{g_d(x):x\in B\}$ の包含に関する極大元の全体である。とくに $B$ と $d$ だけで決まる。
  - (b) $Y$ は $H_p$ 類（$p\ge m$）の和である。$H_0=H_m(y_0)$、$Y\setminus H_0=\bigsqcup_jH'_j$（$H'_j=\{x\in Y:x|m=h_j\}$、$h_j\ne y_0|m$）。
  - (c) L2948–2977 のセル $C_\lambda=H'_j\cap g_{m_3}(c_\lambda)$（$\lambda=(j,z,n,v)$、$c_\lambda\in C_\lambda$）は可算個で、互いに素、非空、和は $Y\setminus H_0$。各 $C_\lambda$ は $H_{m_3}$ 類の和で、族は $\alpha$ にも $p$ にもよらない。
- 依存: D-L2
- 証明:
  1. (a) 存在。$x\in B$ に対し $g_d(x)$ を含む $g_d(s)$（$s\in B$）は D-L2(d) より有限通りなので、極大元があり $B$ を覆う。相異なる極大元は D-L2(g) より素。一意性: Ln cover $\mathscr C$ の元は、$H_d(s)\cap B\ne\emptyset$ なので $s\in B$ と取れる（D-L2(c) の段 3）。$\mathscr C$ の元 $g_d(s)\subset g_d(x)$（$x\in B$）とする。$x$ はある元 $g_d(s')$ にあり $g_d(x)\subset g_d(s')$。元は互いに素で非空なので $g_d(s)=g_d(s')=g_d(x)$。よって元は極大。逆に極大元 $g_d(x)$ はある元に含まれるので、その元に等しい。
  2. (b)。$Y=g_m(y_0)$ は D-L2(c) より $H_m$ 類の和で、(b) より $H_p$ 類（$p\ge m$）の和でもある。$Y$ の座標 $m+r$ の制約は $H_m(y_0)$ と同じなので、$H_m(y_0)=\{x\in Y:x|m=y_0|m\}$。残りは $x|m$ の値で分ける（L2926–2945）。
  3. (c)。$H'_j$ の段 $m_1$ の cover $\{g_{m_1}(z)\}$、$H'_j\cap g_{m_1}(z)$ の段 $m_2$ の cover $\{g_{m_2}(z_n)\}$、$H'_j\cap g_{m_2}(z_n)$ の段 $m_3$ の cover $\{g_{m_3}(z^n_v)\}$ を順に取る。$z_n\in g_{m_1}(z)$ なので D-L2(a)(b) より $g_{m_2}(z_n)\subset g_{m_1}(z)$、次の段も同じ。各 cover の元は対象と交わり互いに素で対象を覆うから、分割になる。$H'_j$ と $g_{m_3}$ は $H_{m_3}$ 類の和。一意性は (a)。∎

### D-L4（穴の形と可算性 = (A2)(ii) と直した (A3)）
- 主張: 各 $\lambda\in\Lambda$ に対し、組 $(r,t)$（$r\ge m_5$、$t\in C_\lambda$）の集合からなる**可算**な族 $\Phi_\lambda$（$\emptyset\in\Phi_\lambda$）があって、任意の $\alpha\in\mathscr A$、任意の段、任意の $p_1,\dots,p_k$ に対し、$C_\lambda$ 内の穴のデータは $\Phi_\lambda$ の元である。$h\in\Phi_\lambda$ に対し $R(h)=\bigcup_{(r,t)\in h}H_r(t)$、$G(h)=\bigcup_{(r,t)\in h}g_r(t)$ とおくと、$R(h)\subset C_\lambda$。
- 依存: D-L3
- 証明:
  1. $\lambda=(j,z,n,v)$。ℜ2（L2431–2478）の $m_4,m_5$ の cover は D-L3(a) より $\lambda$ と段だけで決まる。$a=\alpha(v)$ の ch-set は「$l>a,\ j'\le a$」または「$l\le a,\ j'>a$」の $H(m_5,x^v_{j'l})$ で、そこから作る $\mathscr G_d(m_5,\alpha z^n_v)$ は $(\lambda,a)$ の関数。その組の集合を $\Phi^2_\lambda(a)$ とする。$t\in H(m_4,x^v_{j'})\subset C_\lambda$ に取れる。
  2. B1（L2980–2990）: $b=\alpha(m+v)$ とする。$C_\lambda$ の段 $b,b+1$ の covers は D-L3(a) より $(\lambda,b)$ で決まる。ℜ1（L2400–2417）は段 $b$ の各元に対し $\Delta$ 順の最初の $H_{b+1}$ の元を取るので、$\mathscr H^*_d$ は $(\lambda,b)$ の関数。
  3. B2（L2993–3009）: $v$ が閾値 $v(v^\alpha_5)$ 以上なら（このとき $b+1\ge m_5$）、穴は $\mathscr G^*_d$ のうち $\bigcup\mathscr G_d(m_5,\alpha z^n_v)$ と交わる元で、$(\lambda,a,b)$ の関数。$b+1\ge m_5\ge m_3$ なので cover の元の定義点は $t\in C_\lambda$ に取れる。この組の集合を $\Phi^1_\lambda(a,b)$（$b+1\ge m_5$）とする。$v<v(v^\alpha_5)$ なら穴は $\Phi^2_\lambda(a)$。
  4. よって B2 の穴は $\Phi^1_\lambda(a,b)$ か $\Phi^2_\lambda(a)$ である。閾値が $\alpha$ の他の値に依存しても、この二者のどちらかという事実は変わらない。
  5. B3、Q1、Q2（L3059–3112, L3727–3846）と $v\ge q$ の制限は、$C_\lambda$ の穴を和に入れるか入れないかを決める（$z\in\mathscr G^*$、$v\ge q_k$）。$\mathscr G^*$ と $q_k$ は $\alpha$ 全体や $p_1,\dots,p_k$ に依存してよい。入れないときは $\emptyset$。
  6. $\Phi_\lambda=\{\emptyset\}\cup\{\Phi^1_\lambda(a,b)\}\cup\{\Phi^2_\lambda(a)\}$ は可算。$t\in C_\lambda$、$r\ge m_5\ge m_3$ なので、D-L2(b) と D-L3(c) より $H_r(t)\subset C_\lambda$。∎

### D-L5（原稿の集合は全て有限項で書ける）
- 主張: 選択 $\sigma\in\prod_{\lambda\in\Lambda}\Phi_\lambda$ に対し $G_\sigma=\bigcup_\lambda G(\sigma_\lambda)$、$R_\sigma=\bigcup_\lambda R(\sigma_\lambda)$ とする。$\mathcal T$ を、$g_l(x)$（$l\ge m$, $x\in Y$）、$Y$、全ての $G_\sigma,R_\sigma$ を含み、有限和、$Y$ での補集合、$A\mapsto g[p,A]$（$p\ge m_3$）で閉じた最小の族とする。このとき Definition A〜C と L4416–4435 の集合は全て $\mathcal T$ に属する。
- 依存: D-L4
- 証明:
  1. $D_1=D(1\sigma^\alpha_1,G_1)$ は $g$ 集合の和（L3119, L3125）で、D-L4 より $D_1=G_\sigma$ となる $\sigma$ がある。$\bigcup\mathscr H_d(k\sigma^\alpha_1,q_k\sigma)=R_{\sigma'}$ となる $\sigma'$ がある。
  2. $H(k\sigma^\alpha_1,q_k\sigma)=R_{\sigma'}-g[p_k,E_{k-1}]$（L3846–3848）、$E_1=D_1$。$E_k$ は、L3877–3890 の形（$g[p_h,H((h-1)\sigma)]$ の和と $H(k\sigma)$）でも、L3857 の形（$g[p_k,E_{k-1}]\cup H(k\sigma)$）でも、Q1・Q2 の $D(p_k,m^\alpha,k_j)$ の和でも、上の集合から有限回の和・差・$g[p,\cdot]$ で作られる（$g[p,\cdot]$ と和は可換なので、$j$ についての和は $R_{\sigma'}$ にまとまる）。$p_h>m_5\ge m_3$。帰納法で $E_k\in\mathcal T$。
  3. 残りは $g_l(x)$、$g_l(x)\cap E_k$、$g_l(x)-E_k$、$g[p_h,g_l(x)-E_k]$ と $Y$（L3905, L3930 の場合）。全て $\mathcal T$ の元。∎

### D-L6（跡の可算性）
- 主張: $y\in Y$、$K=H_{m_3}(y)$、$Z=\{t\in Y:g_{m_3}(t)\cap K\ne\emptyset\}$ とする。$\{A\cap K:A\in\mathcal T\}$ は可算である。
- 依存: D-L2〜D-L5
- 証明:
  1. $K\subset Z$（$t\in g_{m_3}(t)$）。
  2. $Z\setminus H_0$ は有限個のセル $C_\lambda$（$\lambda\in F$）に含まれる。$t\in Z\cap C_\lambda$ とする。D-L2(c) より $y\in g_{m_3}(t)$。$t\in g_{m_3}(c_\lambda)$ と D-L2(a) より $g_{m_3}(t)\subset g_{m_3}(c_\lambda)$。よって $y\in g_{m_3}(c_\lambda)$ で、D-L2(d) より集合 $g_{m_3}(c_\lambda)$ は有限通り。また $y\in g_m(t)$（D-L2(b)）で、$g_m(t)$ は有限通り。$g_m(t)$ の第 $k$ 区間の最小元は $t_k$（$k\le m$）なので $j$ も有限通り。$C_\lambda=H'_j\cap g_{m_3}(c_\lambda)$ でセルは非空かつ互いに素だから、組 $(j,g_{m_3}(c_\lambda))$ は $\lambda$ を決める。
  3. $r\ge m_3$、$w\in Z\cap g_r(t)$（$t\in Y$）なら $t\in Z$。$u\in g_{m_3}(w)\cap K$ をとる。$w\in g_{m_3}(t)$（D-L2(b)）、よって $g_{m_3}(w)\subset g_{m_3}(t)$ で $u\in g_{m_3}(t)\cap K$。
  4. したがって $p\ge m_3$、$A\subset Y$ に対し $g[p,A]\cap Z=g[p,A\cap Z]\cap Z$。
  5. 段 3 より $G_\sigma\cap Z=\bigcup_{\lambda\in F}G(\sigma_\lambda)\cap Z$（$t\in Z\cap C_\lambda$ なら $\lambda\in F$。$t\notin H_0$ なのは $C_\lambda\subset Y\setminus H_0$ による）。$R_\sigma\cap Z=\bigcup_{\lambda\in F}R(\sigma_\lambda)\cap Z$（$R(\sigma_\lambda)\subset C_\lambda$ で段 2）。$F$ は有限、$\Phi_\lambda$ は可算なので、$\sigma$ が非可算個あってもこれらの跡は可算通り。$g_l(x)$ は可算通り。
  6. $\mathcal W$ を、段 5 の跡と $Z$ を含み、有限和、$Z$ での補集合、$A\mapsto g[p,A]\cap Z$（$p\ge m_3$）で閉じた最小の族とする。可算個の元と可算個の有限項演算の閉包なので可算。段 4 と項の構成の帰納法で、$A\in\mathcal T$ なら $A\cap Z\in\mathcal W$。$A\cap K=(A\cap Z)\cap K$。∎

### D-L7（列の条件だけでは (A1)(i) は出ない）
- 主張: L201–270 の条件を満たし、$\frac17\notin\bigcup_nS_n$ となる列の選び方がある。
- 依存: なし
- 証明:
  1. $x=\frac17$。$x$ を含む隙間 $(d,d^+)$（$d\in S_t$）を追う。第 1 項 $f$ が $x$ より大きければ、第 2 項を $s\in(d,x)$ に取り、以後の項も $s$ の下に取る。新しい隙間は $(s,f)\ni x$ で $x$ は項にならない。
  2. $t=0,\dots,6$ の第 1 項は順に $\frac12,\frac13,\frac14,\frac15,\frac2{11},\frac16,\frac4{25}$ で、全て $x$ より大きい [計算: scripts/R33-P3-check.py]。$t=6$ の後の $d^+=\frac4{25}$ は $d^+-x=\frac3{175}>0.017$。
  3. $t\ge7$ でも第 1 項が常に $x$ より大きいことを帰納法で示す。$d^+$ の更新は $d^+\mapsto f\ge d^+-2^{-(t+1)}$ なので、総減少は $\sum_{t\ge7}2^{-(t+1)}=2^{-7}<0.008$ 以下で、$d^+-x>0.009>2^{-8}$。よって $f\ge d^+-2^{-(t+1)}>x$。
  4. 他の点の子の列はそれぞれの隙間の中にあり $x$ を含まない（隙間は互いに素）。∎
- 注: この選び方でも $Q:=\bigcup S_n$ と読めば D-L1 以降はそのまま成り立つ（D-L1 の証明は木の構造だけを使う）。

## 目標の証明

**定理.** 読み (R-a)、(R-b) のどちらでも、$(Y,\tau)$ は距離化可能な閉部分空間の可算和である。

1. $\tau$ は次の 2 条件を満たす。($\tau$1) $\tau$-開かつ閉で $\mathcal T$ に属する集合からなる開基がある。($\tau$2) $g_l(x)$（$l\ge m$）は $\tau$-開。
   - (R-a): 準開基は補集合で閉じ、$\mathcal T$ に含まれる（D-L5）。有限共通部分が求める開基である。$g_l(x)$ は準開基の元。
   - (R-b): $\mathscr U$ が開基の条件を満たすことを直接確かめる。$w\in g_l(x)$ なら大きい $r$ で $g_r(w)\subset g_l(x)$（D-L2(a)(b)）。$w\in g_l(x)\cap E$（または $g_l(x)-E$）なら $g_r(w)\cap E$（または $g_r(w)-E$）がその中に入る。有限個の共通部分は $\mathscr U$ の元である。よって $\mathscr U$ は開基で、$g_l(x)$ と $E$ は開かつ閉（$g_l(x)$ の補集合の開性は、D-L2(f) より $z\notin g_l(x)$ の近傍 $g_r(z)\cap E$ か $g_r(z)-E$ が $g_l(x)$ と素なことから。$E$ と $Y-E$ は定義の 2 種の近傍から）。したがって $\mathscr U$ の元は開かつ閉で、$\mathcal T$ に属する。
2. $(Y,\tau)$ は $T_1$（($\tau$2) と D-L2(f)）で、開かつ閉な開基をもつので正則。
3. $K=H_{m_3}(y)$ は閉: $z\notin K$ なら大きい $r$ で $g_r(z)\cap K=\emptyset$（D-L2(e)）。
4. $K$ の部分空間は第二可算: ($\tau$1) の開基の $K$ 上の跡は開基をなし、D-L6 より可算通りである。
5. 第二可算な正則 $T_1$ 空間は距離化可能 [標準: Urysohn の距離化定理]。
6. $H_{m_3}$ 類は、先頭 $m_3$ 座標と有限個の区間で決まるので可算個で、D-L3(b) より $Y$ を覆う。∎

**系.** $(Y,\tau)$ が $M_3$ なら $M_1$ である（[L-0264](2)）。したがって、上の読みの下では、$(Y,\tau)$ は「$M_3$ だが $M_1$ でない」空間ではなく、原稿の Theorem 1.a と 1.b は同時には成り立たない。これは原稿の空間が反例でないことだけを意味し、主定理の肯定ではない。$(Y,\tau)$ の $M_3$ 性はこの草稿では扱っていない。

**(A3) の達成状況.** 直した形「$\lambda$ を固定すると、$\alpha$、段、$p_1,\dots,p_k$ を全て動かしても、$C_\lambda$ 内の穴は可算通り」を D-L4 で示した。引き継ぎの元の形より強いので、可算和の証明はそのまま通る。「各 $\lambda$ では 2 通り」という R32 の読みは、$(\alpha(v),\alpha(m+v))$ と閾値の場合分けを固定したうえで「そのまま／空」の 2 通り、という形で定義から出る。$\alpha$ の mad 性は使っていない。

## 行き詰まった箇所（あれば）
標的についてはない。$(Y,\tau)$ の $M_3$ 性は扱っていない（R32-P3 は条件 (NS) で止まった）。「反例でない」という結論には使わない。

## 探索の記録（短く）
- R32 の (A3) を $p$ 依存つきで直す際、$p$ の役割を追うのをやめ、「選別は任意」とした抽象化に切り替えた。
- $E_k$ の漸化式の読みごとの場合分けは、有限項の族 $\mathcal T$ でまとめて処理した。
- Q-0026 の $\frac17$ の指摘は、第 1 項を厳密に計算して確認した（D-L7）。
- L3897 の $E\cap H_0=\emptyset$ は使っていない。正否は調べていない。

## 形式化メモ
- 原稿の写しは D-L1（木 `List ℕ+` と番号関数）、D-L2、D-L3 まで。D-L4 は「セルごとの可算族 $\Phi_\lambda$」を抽象化すれば、D-L5・D-L6・定理は Ln cover の詳細に依存しない。
- D-L6 は「可算個の生成元と有限項演算の閉包は可算」（`Set.Countable` の帰納的閉包）を使う。
- 第二可算な $T_3$ 空間の距離化は Mathlib にある（宣言名はこの草稿では確かめていない）。
- 忠実性の確認が必要なのは「採った読み」1〜7 と D-L4。
