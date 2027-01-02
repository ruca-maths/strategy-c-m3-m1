# 草稿 R32-P3

## 結果の分類
部分結果（方向 (B)。原稿の公理的な主張と読みを下の (A1)〜(A3) として明示した条件つき）

- (定理1) $(Y,\tau)$ は閉距離化可能部分空間の可算和である。$\tau$ の 2 つの読みの両方で成り立つ。
- (系) したがって $(Y,\tau)$ が $M_3$ なら $M_1$ である（[L-0264](2)）。どちらの読みでも、この空間は「$M_3$ だが $M_1$ でない」例にならない。
- (定理2) $\tau$ を「A〜C の集合とその補集合を準開基とする位相」と読むと、条件 (NS)（下）の下で $(Y,\tau)$ は $M_3$ であり、よって $M_1$ である。Definition C の $U=g(\ell,x)-E$ を任意の $x$ で取る読みなら (NS) は要らない。
- 主定理 $M_3\Rightarrow M_1$ の肯定ではない。

## 目標（明示形）と SPEC との関係

目標は (B)「原稿の定義のままなら $(Y,\tau)$ は $M_1$」。`SPEC.md` の主定理を 1 つの具体空間に限った主張で、主定理より弱い。

### 定義（行番号は revise2n=1.tex）

**座標。** $Q=[0,1)\cap\mathbb Q$ を番号づける。各 $c\in Q$ と $a\ge1$ に区間 $[c,ca)$ がある（$ca$ は $c$ の子の列の第 $a$ 項。L200–240）。$\mathcal I_a$ は区間 $[c,ca)$（$c\in Q^*_a$）の族（L420–465）。$X=\prod_{n\ge1}Q$。

**$H,g$**（L752–833）。$x\in X$、$p\ge1$ に対し、$i=i_p(x)$ を $(x_1,\dots,x_p)$ の $\Delta$ 順の番号、$a=p+i$ とする。$J_r(x)$（$1\le r\le i$）を $x_{p+r}$ を含む $\mathcal I_a$ の区間とする。
$$H_p(x)=\{w: w_k=x_k\ (k\le p),\ w_{p+r}\in J_r(x)\ (r\le i)\},$$
$$g_p(x)=\{w: w_k\in[x_k,x_ka)\ (k\le p),\ w_{p+r}\in J_r(x)\ (r\le i)\}.$$
どちらも $H_p(x)$ だけで決まる。$S\subset Y$ に対し $g[p,S]=\bigcup_{s\in S}g_p(s)$。

**空間**（L3870）。$Y=g_m(y_0)$。以下 $p\ge m$、$m_j=m+j$。$H_0=H_m(y_0)$。$H'_j=\{x\in Y: x|m=h_j\}$（$h_j$ は相異なる $m$ 組）で $Y\setminus H_0=\bigcup_jH'_j$（L2926–2945）。

**セルと穴**（L2948–3057）。添字 $\lambda\in\Lambda$ のセル $C_\lambda=H'_{j(\lambda)}\cap g_{m_3}(c_\lambda)$（原稿の $H(m_3,jz^n_v)$）と番号 $v(\lambda)\in\mathbb N$。各 $\alpha\in\mathscr A$、段 $k\ge1$ に対し、$C_\lambda$ 内の穴の和 $R^k_\lambda(\alpha)$（空もある）。穴の全体を $S_k(\alpha,q)=\bigcup_{v(\lambda)\ge q}R^k_\lambda(\alpha)$ と書く。

**$E$**（L3695–3897）。$m_5<p_2\le\dots\le p_k$、$q_n$ は $p_n$ と下の段から決まる数。
$$D_1=D(1\sigma^\alpha_1,G_1)=\bigcup\{g_r(t): t\in S_1(\alpha,q_1),\ r\text{ はその穴の段}\},$$
$$E_2=g[p_2,D_1]\cup S_2(\alpha,q_2),\qquad E_k=g[p_k,E_{k-1}]\cup S_k(\alpha,q_k)\quad(k\ge3).$$
原稿の $H(k\sigma,q_k)=\bigcup\mathscr H_d-g[p_k,E_{k-1}]$ を和に入れた形で、集合は同じである。

**位相**（L3902–3941, L4416–4435）。
- 読み (R-a): $g_l(x)$、$E_k$（$k\ge2$）、$g[p_h,g_\ell(x)-E_k]$（$p_h>p_k$、$\ell>m_5$、$x\in Y\setminus E_k$）とそれらの補集合を準開基とする。
- 読み (R-b): L4416–4435 の $g_\ell(x)\cap E_k$、$g_\ell(x)-E_k$ だけから作る開基 $\mathscr U$。

### 使う仮定（原稿の主張。この草稿では再証明していない）

**(A1) 区間と番号。**
- (i) 各 $\mathcal I_a$ は $Q$ の分割である。
- (ii) $b>a$ なら、$\mathcal I$ の元 $J_b\in\mathcal I_b$、$J_a\in\mathcal I_a$ は交わらないか $J_b\subset J_a$ である（Prop 2.2(1)(5)、L476–492）。
- (iii) $d\in(c,ca)$ なら $d$ の番号は $a$ と $c$ の番号より大きく、$b>a$ で $[d,db)\subset(c,ca)$ である（Prop 3.2(1)、L891–896）。
- (iv) $[c,ca)=\{q\in Q: c\le q<ca\}$ は順序区間で、$b\ge a$ なら $[c,cb)\subset[c,ca)$、$b\to\infty$ で $cb\to c$。
- (v) $i_{p+1}(x)\ge i_p(x)$、また $i_p(x)$ は $x_k$（$k\le p$）の番号以上（Prop 3.1(4)(5)）。

**(A2) セルと穴。**
- (i) $\{C_\lambda\}$ は互いに素な非空集合で、和は $Y\setminus H_0$（L2948–2977、Claim 6.7(2)）。
- (ii) $R^k_\lambda(\alpha)\subset C_\lambda$ は、ある段 $r\ge m_3$ の $H_r$ 類の和である（原稿の穴の段は $m_5$ 以上、L2993–3009）。
- $E_k$（$k\ge2$）はすべて上の漸化式の形である。

**(A3) 可算性（読み）。** $\lambda,k$ を固定すると、$\alpha$ を動かしたときの $R^k_\lambda(\alpha)$ は可算通りである。
原稿では、Ln cover は段の番号と覆う集合で指定され、$\Re1$ は $\Delta$ 順の最初の類を取り（L2400–2417）、ch-set と穴の段は $\alpha(v)$、$\alpha(m+v)$ で指定される（L2431–2478, L2980–3026）。帰納法で「使う $z$」が $\alpha$ に依存する点（L3070–3112、Q2）は、各 $\lambda$ では「穴が空か否か」の 2 通りにしかならない。(A3) は「cover の選び方は、これ以外に $\alpha$ に依存しない」という読みである。

Q-0026 は (A1)(i) などの原稿の証明の不備を指摘している。(A1) が成り立たなければ空間は原稿の意図どおりには定まらず、以下は適用されない。

## 概略

1. $y$ の段 $m_3$ の類 $K=H_{m_3}(y)$ を取る。$g_{m_3}(t)$ が $K$ に届く点 $t$ の全体 $Z$ は、有限個のセルしか含まない（$g_p$ 型の集合は各段で点有限）。
2. $E_k$ の定義の漸化式は $Z$ の中で閉じる。よって $E_k(\alpha)\cap Z$ は有限個の $R^n_\lambda(\alpha)$ と $p$ で決まり、$\alpha$ が連続体個あっても可算通りである。
3. ゆえに $K$ の部分空間位相は第二可算で、$K$ は閉。$Y$ はこのような $K$ の可算和なので F$_\sigma$-距離化可能。
4. $M_3$ は、$g$ 関数の条件を準開基の元ごとに確かめて示す。

## 補題と証明

### D-L1（$g_p$ の基本性質）
- 主張: (A1) の下で、$p\ge m$、$x,y,s\in X$ について次が成り立つ。
  - (a) $y\in g_p(s)$ なら $g_p(y)\subset g_p(s)$。
  - (b) $g_{p+1}(x)\subset g_p(x)$。
  - (c) $g_p(s)$ は $H_p$ 類の和で、$g[p,S]$ も同じ。
  - (d) $y$ を含む相異なる $g_p(s)$ は有限個。
  - (e) $A\subset X$、$H_l(y)\cap A=\emptyset$ なら、大きい全ての $q$ で $y\notin g[q,A]$。
  - (f) $H_q(y)$（$q\ge m$）は、$\{g_l(z)\}$ が生成する位相で閉。
  - (g) $\bigcap_lg_l(y)=\{y\}$。
  - (h) $Y$ は $p\ge m$ の各段で $H_p$ 類の和である。
- 依存: (A1)
- 証明:
  1. (a)。$i=i_p(s)$、$a=p+i$ とする。$k\le p$ で $y_k\ne s_k$ なら、(A1)(iii)(v) より $i_p(y)\ge(y_k\text{ の番号})>a>i$。どの $k$ でも $y_k=s_k$ なら $i_p(y)=i$。よって $b=p+i_p(y)\ge a$。
  2. $k\le p$: $y_k=s_k$ なら (A1)(iv)、$y_k\ne s_k$ なら (iii) より $[y_k,y_kb)\subset[s_k,s_ka)$。
  3. $r\le i$: $J_r(y)\in\mathcal I_b$ と $J_r(s)\in\mathcal I_a$ は $y_{p+r}$ を共有する。$b=a$ なら (i)、$b>a$ なら (ii) より $J_r(y)\subset J_r(s)$。座標 $p+r$（$r>i$）には $g_p(s)$ の制約がない。よって (a)。
  4. (b)。$a=p+i_p(x)$、$b=p+1+i_{p+1}(x)>a$。座標 $k\le p$ は (iv)。座標 $p+1$ は、$g_p(x)$ の区間 $J_1(x)=[c,ca)$ が $x_{p+1}$ を含むので、$x_{p+1}=c$ なら (iv)、そうでなければ (iii) より $[x_{p+1},x_{p+1}b)\subset J_1(x)$。座標 $p+r$（$2\le r\le i_p(x)$）は (ii)。$i_{p+1}(x)\ge i_p(x)$ なので、これらの座標は全て $g_{p+1}(x)$ で制約されている。
  5. (c)。$y\in g_p(s)$、$z\in H_p(y)$ なら、$z\in g_p(z)=g_p(y)\subset g_p(s)$。
  6. (d)。段 1 より $y\in g_p(s)$ なら $i_p(s)\le i_p(y)$。$i=i_p(s)$ を決めると $s|p$ が決まり、(A1)(i) より $y_{p+r}$ を含む $\mathcal I_{p+i}$ の区間は一意なので、$g_p(s)$ が決まる。
  7. (e)。$L=l+i_l(y)$ とし、$q\ge L$ を $y_1,\dots,y_L$ の番号より大きく取る。$y\in g_q(s)$、$s\in A$ とする。$k\le L$ で $y_k\ne s_k$ なら (iii) より $y_k$ の番号は $q+i_q(s)>q$ を超え、矛盾。よって $s_k=y_k$（$k\le L$）。$y_{l+r}\in J_r(y)$（定義）なので $s\in H_l(y)$ となり、$H_l(y)\cap A=\emptyset$ に反する。
  8. (f)。$z\notin H_q(y)$ とする。ある $k\le q$ で $z_k\ne y_k$ なら、$l$ を $y_k$ の番号より大きく取ると、(iii) より $y_k\notin[z_k,z_kb)$（$b\ge l$）なので $g_l(z)\cap H_q(y)=\emptyset$。$z|q=y|q$ なら $i_q$ は共通で、ある $r$ で $J_r(z)\ne J_r(y)$、(i) より両者は素。$l\ge q$ なら (b) より $g_l(z)\subset g_q(z)$ で、$g_l(z)\cap H_q(y)=\emptyset$。
  9. (g)。$z\ne y$ なら $z_k\ne y_k$ となる $k$ がある。$l$ を $k$ と $z_k$ の番号より大きく取れば、(iii) より $z_k\notin[y_k,y_kb)$。
  10. (h)。$Y=g_m(y_0)$ は (c) より $H_m$ 類の和。$H_{p+1}(x)\subset H_p(x)$ は、段 4 と同じ座標ごとの確認（固定座標は $x_k$、区間座標は (ii)、座標 $p+1$ は $x_{p+1}\in J_1(x)$）で成り立つ。∎

### D-L2（有限依存）
- 主張: (A1)(A2) の下で、$y\in Y$、$K=H_{m_3}(y)$、$Z=\{t\in Y: g_{m_3}(t)\cap K\ne\emptyset\}$ とする。
  - (a) $K\subset Z$。
  - (b) 有限集合 $F\subset\Lambda$ があって $Z\setminus H_0\subset\bigcup_{\lambda\in F}C_\lambda$。
  - (c) $p\ge m_3$、$S\subset Y$ なら $g[p,S]\cap Z=g[p,S\cap Z]\cap Z$、とくに $g[p,S]\cap K=g[p,S\cap Z]\cap K$。
- 依存: D-L1
- 証明:
  1. (a) は $t\in g_{m_3}(t)$。
  2. (b)。$t\in Z\cap C_\lambda$、$w\in g_{m_3}(t)\cap K$ とする。D-L1(c) より $y\in g_{m_3}(t)$。$t\in g_{m_3}(c_\lambda)$ なので D-L1(a) より $g_{m_3}(t)\subset g_{m_3}(c_\lambda)$、よって $y\in g_{m_3}(c_\lambda)$。D-L1(d) より、集合 $g_{m_3}(c_\lambda)$ は有限通り。
  3. また D-L1(b) より $y\in g_m(t)$。D-L1(d) より集合 $g_m(t)$ は有限通りで、$g_m(t)$ の第 $k$ 座標の区間の左端は $t_k$（$k\le m$）なので、$t|m$、つまり $j(\lambda)$ は有限通り。
  4. $C_\lambda=H'_{j(\lambda)}\cap g_{m_3}(c_\lambda)$ で、セルは非空かつ互いに素なので、組 $(j,\,g_{m_3}(c_\lambda))$ は $\lambda$ を決める。よって $F$ は有限。
  5. (c)。$\supset$ は明らか（$S\cap Z\subset S$ だから）。$w\in Z\cap g_p(s)$、$s\in S$ とする。$g_{m_3}(w)\cap K$ の点 $u$ を取る。D-L1(b) より $w\in g_{m_3}(s)$、D-L1(a) より $g_{m_3}(w)\subset g_{m_3}(s)$、よって $u\in g_{m_3}(s)\cap K$ で $s\in Z$。∎

### D-L3（跡の可算性と定理1）
- 主張: (A1)〜(A3) の下で、(R-a)・(R-b) のどちらでも、$K$ は $(Y,\tau)$ の閉部分空間で距離化可能である。したがって $Y$ は閉距離化可能部分空間の可算和である。
- 依存: D-L1, D-L2
- 証明:
  1. $D_1\cap Z$: $t\in S_1$、$w\in g_r(t)\cap Z$（$r\ge m_3$）なら、D-L2(c) の証明より $t\in Z$。穴はセル内にあるので $t\in\bigcup_{\lambda\in F}R^1_\lambda(\alpha)$（D-L2(b)）。よって $D_1\cap Z$ は $(R^1_\lambda(\alpha))_{\lambda\in F}$ と $q_1$ で決まる。
  2. $k\ge2$: D-L2(c) より $E_k\cap Z=\big(g[p_k,E_{k-1}\cap Z]\cap Z\big)\cup\big(S_k(\alpha,q_k)\cap Z\big)$ で（$k=2$ では $E_1=D_1$）、第 2 項は $(R^k_\lambda(\alpha))_{\lambda\in F}$ と $q_k$ で決まる。帰納法より、$E_k\cap Z$ は段 $k$、数列 $(p_n,q_n)_{n\le k}$、有限組 $(R^n_\lambda(\alpha))_{n\le k,\lambda\in F}$ で決まる。(A3) より、$\alpha,k,p$ を全て動かした $\{E_k\cap Z\}$ は可算。
  3. $g_l(x)\cap K$ は可算通り（$g_l(x)$ は有限個の座標の区間の組で決まる）。$E_k\cap K$ は段 2 と D-L2(a) より可算通り。$g[p_h,g_\ell(x)-E_k]\cap K$ は、D-L2(c) より $g[p_h,(g_\ell(x)\cap Z)\setminus(E_k\cap Z)]\cap K$ なので可算通り。
  4. よって $K$ の部分空間位相は、可算個の集合（上の跡と $K$ での補集合）を準開基にもつ。(R-b) の開基の元は上の集合の有限ブール結合なので、同じく第二可算。
  5. $K$ は D-L1(f) より閉。$\tau$ は $g_l(x)$ を開集合にもつ（(R-b) では、$z\in g_l(x)$ に対し大きい $r$ の $g_r(z)\cap E$ か $g_r(z)-E$ が $g_l(x)$ に入る。D-L1(a)(b)）。
  6. $\tau$ は $T_1$（D-L1(g)、$g_l(y)$ は開）で、開閉集合の開基をもつ。(R-a) では準開基が補集合で閉じている。(R-b) では開基の元が閉であることを示す。$E$ は開閉である（$E$ の点には $g_r\cap E$、外の点には $g_r-E$ の形の近傍がある）。$g_\ell(x)$ は閉である。実際、$z\notin g_\ell(x)$ なら、ある座標 $k$ で $z_k$ が $g_\ell(x)$ の第 $k$ 区間（順序区間 $[c,ca)$）に入らない。(A1)(iv) より $[z_k,z_kb)$ は $b$ が大きければこの区間と素なので、大きい $l$ で $g_l(z)\cap g_\ell(x)=\emptyset$。よって $g_\ell(x)\cap E$、$g_\ell(x)-E$ は閉。
  7. 第二可算な正則 $T_1$ 空間は距離化可能 [標準: Urysohn の距離化定理]。$H_{m_3}$ 類は可算個で、D-L1(h) より $Y$ を覆う。∎

### D-L4（$\sigma$ 開閉性）
- 主張: (A1)(A2) の下で、$\sigma$ を $\{H_l(x)\}$（$l\ge m$）を開基とする $Y$ の位相とする。$g_l(x)$、$g[p,S]$、$E_k$（$k\ge2$）は $\sigma$ 開閉である。
- 依存: D-L1
- 証明:
  1. $g[p,S]$ は D-L1(c) より $H_p$ 類の和で、$H_p$ 類は $Y$ の分割なので開閉。$g_l(x)$ も同じ。
  2. $S_k(\alpha,q)$: $H_0$ と各 $C_\lambda$（$g_{m_3}(c_\lambda)$、$H'_j$ とも $H_{m_3}$ 類の和）は $Y$ の $\sigma$ 開な分割である。$S_k\cap H_0=\emptyset$、$S_k\cap C_\lambda$ は $R^k_\lambda$ か空で、(A2)(ii) より開閉。よって $S_k$ は開閉。
  3. $E_k=g[p_k,E_{k-1}]\cup S_k$。∎

### D-L5（定理2: $M_3$）
- 条件 **(NS)**: 全ての $\alpha$、$E=E_k$、$t\in E\setminus g[p_k,E_{k-1}]$ について、$H_{m_5+1}(t)\not\subset E$。
- 主張: (A1)(A2)、読み (R-a)、(NS) の下で $(Y,\tau)$ は $M_3$。Definition C を任意の $x$ について取る読みでは (NS) は不要。
- 依存: D-L1, D-L4
- 証明:
  1. 次の (∗) を示す: 準開基の元 $B$ と $t\in B$ に対し、$C=Y\setminus B$ とおくと、ある $q$ で $t\notin\mathrm{cl}_\tau g[q,C]$。
  2. $B=A$ または $B=Y\setminus A$ で、$A=g[p,S]$（$g_l(x)$ と $g[p_h,g_\ell(x)-E]$ の形）の場合。
     - $t\notin A$、$C=A$ のとき: $q\ge p$ なら D-L1(a)(b) より $g[q,A]\subset A$。$A$ は閉なので $t\notin\mathrm{cl}\,g[q,A]$。
     - $t\in A$、$C=Y\setminus A$ のとき: $W=g_q(t)$（$q\ge p$）は D-L1(a)(b) より $A$ に含まれる。D-L4 と D-L1(e) より大きい $q$ で $t\notin g[q,C]$。$g_q(c)$（$c\in C$）が $W$ と交わると、交点 $w$ で $g_q(w)\subset g_q(c)\cap g_q(t)$ となる。ここで段 3 の事実を使う。
  3. 事実: (A1) の下で、同じ段の $g_q(c)$ と $g_q(t)$ が交われば、一方が他方に含まれる。
     証明: $w$ を交点とする。$c,t$ は対称なので $i_c\le i_t$ としてよい。固定座標 $k\le q$ で $t_k\ne c_k$ とする。順序区間 $[c_k,c_k(q+i_c))$ と $[t_k,t_k(q+i_t))$ が $w_k$ を共有するので、一方の左端が他方の内部にある。$c_k\in(t_k,t_k(q+i_t))$ なら (A1)(iii)(v) より $i_c\ge(c_k\text{ の番号})>q+i_t>i_t$ となり矛盾。よって $t_k\in(c_k,c_k(q+i_c))$。区間座標 $q+r$（$r\le i_c$）では、$J_r(t)$ と $J_r(c)$ が $w_{q+r}$ を共有し、(i)($i_c=i_t$)または (ii)($i_c<i_t$)より $J_r(t)\subset J_r(c)$。よって $t\in g_q(c)$ で、D-L1(a) より $g_q(t)\subset g_q(c)$。∎
     したがって、$g_q(c)\subset g_q(t)\subset A$ なら $c\in A$ で矛盾、$g_q(t)\subset g_q(c)$ なら $t\in g[q,C]$ で矛盾。よって $W\cap g[q,C]=\emptyset$。
  4. $t\notin E=E_k$、$C=E$ の場合: $q>p_k$ を大きく取り、$E'=E_{k+1}$（$p_{k+1}=q$）とする。$g[q,E]\subset E'$ で、$E'$ は準開基の元なので開閉。$t$ は高々 1 つのセルにあるので、大きい $q$ で $t\notin S_{k+1}(\alpha,q_{k+1})$（$q_{k+1}\ge q$）。D-L4 と D-L1(e) より大きい $q$ で $t\notin g[q,E]$。よって $t\notin E'$ で、$t\notin\mathrm{cl}\,g[q,E]$。
  5. $t\in E$、$C=Y\setminus E$ の場合: D-L4 と D-L1(e) より大きい $q$ で $t\notin g[q,C]$。
     - $t\in g_{p_k}(s)$、$s\in E_{k-1}$ のとき: $W=g_q(t)\subset g_{p_k}(s)\subset E$。段 3 の事実より、$W\cap g[q,C]\ne\emptyset$ は矛盾を生む（段 2 と同じ）。
     - そうでないとき: (NS) より $x\in H_{m_5+1}(t)\setminus E$ がある。$U=g_{m_5+1}(x)-E=g_{m_5+1}(t)-E$ は Definition B2 の形なので、Definition C より $g[q,U]$（$q>p_k$）は開閉。$W=g_q(t)\setminus g[q,U]$ は開で、$U\subset C$、$t\notin g[q,C]$ より $t\in W$。$w\in W\cap g_q(c)$（$c\in C$）とすると、段 3 の事実と $t\notin g_q(c)$ より $g_q(c)\subset g_q(t)$。$g_q(t)\subset g_{m_5+1}(t)$ なので $c\in U$、$w\in g[q,U]$ となり矛盾。
  6. 閉集合 $M$ と $t\notin M$: 準開基は補集合で閉じているので、$t\in B_1\cap\dots\cap B_N\subset Y\setminus M$ となる元がある。$M\subset\bigcup_j(Y\setminus B_j)$。(∗) の $q$ の最大を取れば、$g[q,\cdot]$ の $q$ についての単調減少（D-L1(b)）より $t\notin\mathrm{cl}\,g[q,M]$。
  7. 開集合 $U$ に $U_n=Y\setminus\mathrm{cl}_\tau g[\max\{n,m\},Y\setminus U]$ を対応させる。$U_n$ は開で $U$ について単調。$g[\cdot,Y\setminus U]$ は $Y\setminus U$ を含む開集合で $U_n$ と素なので $\mathrm{cl}\,U_n\subset U$。段 6 より $\bigcup_nU_n=U$。$T_1$ は D-L1(g) と $g_l(y)$ が開であることから出る。よって $M_3$。∎

## 目標の証明

1. D-L3 より $(Y,\tau)$ は閉距離化可能部分空間の可算和である（両方の読み）。
2. $(Y,\tau)$ が $M_3$ なら、[L-0264](2) より $M_1$。したがって「$M_3$ だが $M_1$ でない」(A) はどちらの読みでも成り立たない。
3. (R-a) と (NS)（または Definition C の広い読み）の下では D-L5 より $M_3$ なので、$(Y,\tau)$ は $M_1$。原稿の Theorem 1.a（$M_3$）を仮定する場合は、(NS) なしで $M_1$（これは仮定である）。

帰結として、(A1)〜(A3) の下で「$(Y,\tau)$ は $M_1$ でない」という Theorem 1.b は、$(Y,\tau)$ が $M_3$ である限り成り立たない。X-0123 は使っていない。

### 型ごとの表

| 型 | 成否 |
|---|---|
| F$_\sigma$-距離化可能 [L-0264] | 成り立つ（D-L3） |
| σ-離散 [L-0022]・[L-0266] | 成り立たない。離散部分空間は各第二可算な $K$ との交わりが可算なので可算。$Y\supset H_0$ は後ろの座標が自由で非可算 |
| 孤立点が稠密 [L-0411]・[L-0416] | 成り立たない。(R-a)・(R-b) の準開基の跡は D-L4 より $\sigma$ 開閉なので $\tau\subset\sigma$。$H_l(x)$ は無限なので $\tau$ に孤立点はない |
| 第一可算の逐次空間、(P) | 調べていない（結論には不要） |

## 行き詰まった箇所

(NS) を原稿の構成から示していない。必要な主張: 「$t$ が最上段の穴にあり下の段の $g$ 近傍に入らないとき、$H_{m_5+1}(t)$ は $E_k$ に含まれない点をもつ」。穴の段が $\alpha(m+v)+1$ と大きいセルでは、同じ親の穴でない類が候補になるが、$\alpha(m+v)$ が小さい有限個の $v$ の扱いで止まった。ただし、結論「反例でない」には (NS) は不要である。

## 探索の記録（短く）

- 可算ネットワークから直接 $M_1$ を出す道は使えない（[L-0333](2) は同値を述べるだけで真偽未定）。
- $K$ の第二可算性は、最初は $\alpha(v)$、$\alpha(m+v)$ の有限依存で示そうとした。帰納法の「使う $z$」が $\alpha$ 全体に依存するので、有限依存でなく跡の可算性に切り替えた。
- (NS) を避ける近傍を探したが、この草稿の方法では作れなかった。

## 形式化メモ

- 原稿の構成全体を写す必要はない。(A1)〜(A3) を仮定にした抽象定理（$\mathbb N$ 列の空間、$H_p$、$g_p$、セル、穴）として述べれば、D-L1〜D-L3 は初等的で、有限性と可算性だけを使う。
- 実体化には、$Q$ を正整数の有限列とし $[s,sa)=\{s\}\cup\{s^\frown n^\frown u: n>a\}$ とする木の模型が (A1) の候補になる（番号は成分の和の順。手で確かめた範囲で、この草稿の証明には使わない）。
- Urysohn の距離化定理、第二可算性の生成族による判定が Mathlib で必要になる。D-L3 段 6 は (R-b) の読みにだけ要る。
