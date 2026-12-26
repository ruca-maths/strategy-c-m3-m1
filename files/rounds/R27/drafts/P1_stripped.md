# 草稿 R27-P1

## 結果の分類
反例（ただし、原稿 §2〜§6 の構成についての構造上の事実 S1〜S7 と、読み R0〜R5 を仮定したうえでの反例。仮定は下に全て列挙する。S1〜S7 はどれも原稿が Prop 8.3 より前に主張し使っている内容である）

## 目標（明示形）と SPEC との関係

原稿 = `arXiv-1809.03763v2/revise2n=1.tex`（L 番号はこのファイルの行）。

**目標 (A)**：次を満たす $\alpha\in\mathscr A$、$y\in H_0$、$b,c,p_2,p_3$ と、$(Y,\tau)$ の開集合 $V$ を具体的に与える。
1. $V$ は $\tau$-開で $y\in V$。
2. $U[\{\alpha\}\,b\,3',p_3y]\subset V\subset U(\alpha b2,p_2y)\subset g_c(b,y)$（Prop 8.3 の仮定、$k=3$、$\alpha^-=\{\alpha\}$。L5288–5292）。
3. $V$ は fine（L5276–5283）でない。

**SPEC との関係**：主定理とも $\neg P$ とも同値ではない。原稿の非 $M_1$ 性の証明の 1 段（Prop 8.3）の成否だけを扱う。(A) が言えても、$(Y,\tau)$ が $M_1$ かどうか、主定理の真偽は決まらない。言えるのは「原稿の非 $M_1$ 性の証明は、この段で、書かれた形のままでは通らない」ことだけである。台帳の補題からこの段への同値な言い換えは無い（台帳 [L-0280]、[L-0281](1) は結論の位置づけにだけ関係する。下の「目標の証明」の最後）。

## 概略

1. $V^0=g_c(b,y)-(E_2\cup E(\alpha3,p_3))$ から始め、可算個の「仕事」$(z,n,q)$（$z$ は full、$n\ge2$、$q\in N$）を順に処理して $V=V^0\cup\bigcup_sW_s$ を作る（Q-0026 §7 検査 1 の構成を、ケース分けを足して全て自分で証明し直したもの）。
2. $n=2$ の仕事では、深い番号のセルの中で、レベル 2 の穴の「兄弟」（穴でない部分）の点 $r$ を除外点に選ぶ。$r$ は、穴の点 $x\in E_2$ と同じ $H(v_0,\cdot)$-セルにあるので $r\in g(p,x)\subset E(\alpha3,p)$（$p\le v_0$）となり、$V^0$ にも先に加えた $W$ にも入らない（飲み込み、D-L8）。
3. $n\ge3$ の仕事では、穴の点 $x$ が $E_2$ に入るか、$g_c(b,y)$ の外か、そのどちらでもないかで分け、最後の場合だけ $W_s=g(\ell_s,x)-(E_2\cup E(\alpha3,p^s))$ を加える。$x\notin E(\alpha3,p^s)$ となる $p^s$ の存在（D-L7）は、座標の番号の補題（D-L1, D-L3）から出す。
4. $n=1$ は構成なしで壊れる：レベル 1 の穴は $D(1\sigma^\alpha_1,G_1)$ に入るので、兄弟の点が $E_2$ に入る。
5. 結果：どの full な $z$、どの $n$、どの閾値 $q$ でも、「穴でない点で $V$ の外にあるもの」か「$V$ に入る穴の点」がある。fine の定義のあいまいな部分（$\beta,\gamma$、$q_n$、$e$、$s$、$n\le k$ の $k$）のどの読みでも fine でない。
6. 同じ $V$ は Prop 8.4 の結論（Prop 9.5 の A, B, C が使う性質）も、全ての $(z,n,q)$ で破る（兄弟の部分は、$\mathscr H_{-1}$ に属する兄弟が存在するという前提のもとで）。

## 補題と証明

### 0. 定義の書き直し（原稿の行番号つき）と、採用した読み

**記号**：$m_j=m+j$。$X=\prod_{n\in N}Q_n$、$Q_n$ は $Q=[0,1)\cap\mathbb Q$ の複製（L546–558）。$Y=G_m=g(m,a^*,y_0)$、$H_0=H(m,a^*,y_0)$（L3870–3872）。$g[p,A]=\bigcup\{g(p,a):a\in A\}$。

**(D0) $Q$ の列（Construction 1、L205–274）**：$Q=\bigcup_tS_t$。各 $c\in S_t$ に、狭義減少で $c$ に収束する列 $c^{(1)}>c^{(2)}>\cdots$（原稿の $q_{c1},q_{c2},\dots$）が $S_{t+1}$ の中に取られ、それは $(c,c_0)$ に含まれる。ここで $c_0=\inf(\{q\in\bigcup_{i\le t}S_i:q>c\}\cup\{1\})$ で、$(c,c_0)\cap\bigcup_{i\le t}S_i=\emptyset$（L223–239）。

**(D1) $H$ と $g$（Def B, C、L768–840、Note D1–D4 L861–905）**：$H(n,i)=\{q_{i_1}\}\times\cdots\times\{q_{i_n}\}\times X_n$、$a=n+i$、
$$H(n,i,l)=P(n,i)\times[q_{l_1},q_{l_1a})\times\cdots\times[q_{l_i},q_{l_ia})\times X_{n+i},\quad g(n,i,l)=\prod_{k\le n}[q_{i_k},q_{i_k}^{(a)})\times[q_{l_1},q_{l_1a})\times\cdots\times X_{n+i}.$$
$[q_{l},q_{la})\in\mathscr I_a$ も $[c,c^{(a)})$ の形。$x\in H(n,i,l)$ のとき $H(n,x)=H(n,i,l)$、$g(n,x)=g(n,i,l)$。各 $n$ で $\{H(n,i,l)\}$ は $X$ の分割。$H(n,x)$ の点は最初の $n$ 座標が $x$ と一致する。$g(n,x)$ の第 $k$ 座標（$k\le n$）への射影は $[x_k,x_k^{(a)})$、$a=n+i\ge n+1$。

**(D2) $g_c$（L2085–2089）**：$g(b,y)=g(b,i,l)$ のとき $g_c(b,y)=\prod_{k\le b}[y_k,y_k^{(c)})\times J(b,i,l)$。$K:=b+i$ と置くと、$g_c(b,y)=\prod_{k\le K}[s_k,s_k^{(a_k)})\times X_K$ の形（各区間は $[s,s^{(a)})$ の形）。

**(D3) 穴の族（Construction 6.1 A, B, B1, B2、L2922–3026、ℜ1 L2400–2417、ℜ2 L2420–2478）**：
- 片 $H'(m,1_j)=H(m,1_j)\cap G_m$（$j\in N$、$O(m,y_0)$ の分割）。$\mathscr G(m_1,1_j)$ はその Ln cover、$H(m_1,jz)=H'(m,1_j)\cap g(m_1,z)$。
- レベル $n$ のセル $H(m_2,jz_n)=H'(m,1_j)\cap g(m_2,z_n)$（$n\in N$）、番号 $v$ のセル $H(m_3,jz^n_v)=H'(m,1_j)\cap g(m_3,z^n_v)$（$v\in N$）。
- ℜ2 で $H(m_3,jz^n_v)$ を $H(m_5,t^v_{jl})$（$j,l\in N$）に分ける。$\alpha$ ch-set は $\mathscr H_{d1}=\{l>\alpha(v),j\le\alpha(v)\}$ と $\mathscr H_{d2}=\{l\le\alpha(v),j>\alpha(v)\}$ の和。$G(5,\alpha z^n_v)$ はその $g(m_5,\cdot)$ の和。
- $v_0=v^\alpha_0=\alpha(m+v)$、$v_1=v_0+1$。$v\ge v(v^\alpha_5)$ のとき、潜在的な穴 = 各親セル $H(v_0,\cdot)$ の Δ-順で最初の $H(v_1,\cdot)$-部分セルで、その $g(v_1,\cdot)$ が $G(5,\alpha z^n_v)$ と交わるもの（$\mathscr G_d(v^\alpha_1,jz^n_v)$）。
- $\mathscr H_d(n\sigma^\alpha_1,jz,p\sigma)=\bigcup_{v\ge p}\mathscr H_d(v^\alpha_1,jz^n_v)$。

**(D4) $E$（Construction 6.1 Q L3697–3730、Construction 7 L3883–3897、L3850–3857）**：$D_1:=D(1\sigma^\alpha_1,G_1)=\bigcup\mathscr G(1\sigma^\alpha_1,G_1)$（B3、L3109–3119）。
$$E_2:=E(\alpha2,p_2)=g[p_2,D_1]\cup H(2\sigma^\alpha_1,q_2\sigma),\quad H(2\sigma^\alpha_1,q_2\sigma)=\textstyle\bigcup\mathscr H_d(2\sigma^\alpha_1,q_2\sigma)-g[p_2,D_1],$$
$$E(\alpha3,p)=g[p,E(\alpha2,\cdot)]\cup H(3\sigma^\alpha_1,q_3\sigma),\quad H(3\sigma^\alpha_1,q_3\sigma)=\textstyle\bigcup\mathscr H_d(3\sigma^\alpha_1,q_3\sigma)-g[p,E(\alpha2,\cdot)],\ q_3=\max\{p,q_2\}.$$

**(D5) 位相と近傍（Def A–C L3902–3941、L4416–4434）**：$g(\ell,x)$（$\ell\ge m$）と $E(\alpha k,p)$（$p>m_5$）は c.o。$x\notin E$ なら $U(\alpha\ell k,p x)=g(\ell,x)-E$、$x\in E$ なら $g(\ell,x)\cap E$（$\ell>m_5$）。$\mathscr U_x$ はそれらの有限共通部分。

**(D6) fine（L5265–5283）**：ある $n\le k$ と full な $g(m_1,z)$ があって、
$$H(m_5\alpha,-\beta\gamma,q_nz)-H(m_5\sigma^\alpha_1,-\beta\gamma,q_nz)\subset U[\alpha^-bn',p'_ns]\subset V\subset U(\alpha b2,p_2y),\qquad H(m_5\sigma^\alpha_1,-\beta\gamma,q_nz)\cap Cl_\tau V=\emptyset.$$
ここで $H(m_5\alpha,-\beta\gamma,q_nz)$ は、$v>e$、$v>q_n$ のレベル $n$ の番号 $v$ のセルの中の、$\beta(v)<l\le\alpha(v)<j\le\gamma(v)$ または $\beta(v)<j\le\alpha(v)<l\le\gamma(v)$ を満たす $H(m_5,t^v_{jl})$ の和（L5167–5190）。$H(m_5\sigma^\alpha_1,\dots)$ はその中の $\mathscr H_d(n\sigma^\alpha_1,q_n\sigma)$ の元の和（「穴の部分」）。full は $g(m_1,z)\in\mathscr G^*(m_1,y'1_\ell)$（L3348）。

**採用した読み**（各項に、結論がどの読みで成り立つかを書く）

- **R0（列の選び方、小問 7）**：(D0) の列は $Q=\bigcup_tS_t$ となるように選ぶ（原稿 L271–274 の主張どおり）。Q-0026 §1 の指摘のとおり自動ではない。これが成り立たない選び方では原稿の空間そのものが主張どおりに定義されない。
- **R1（$\tau$、小問 6）**：$\tau_1$ = Def A–C の集合とその補集合を準開基とする位相、$\tau_2$ = $\mathscr U$ を準開基とする位相。結論は**両方で**成り立つ（D-L10 (i)）。
- **R2（$E$ のパラメータ、小問 5）**：P-seq = $E(\alpha3,p)=E(\alpha3,(p_1,p_2,p))$（下のレベルを固定。Construction 7 の「$p_k\ge p_n\ge\dots\ge p_1$」）。P-const = $E(\alpha3,p)=g[p,E(\alpha2,p)]\cup\cdots$。結論は**両方で**成り立つ（$V^0$, $W_s$ で $E_2\cup E(\alpha3,\cdot)$ を除くので、どちらでも同じ議論になる）。$q_2$ の 2 通りの定義（小問 4）は、有限な数であることしか使わない。
- **R3（$\beta,\gamma$、小問 1）**：各 $v>e$ で、$\beta(v)$ = $\alpha^-$ の他の元の値で $\alpha(v)$ 未満の最大のもの（無ければ 0）、$\gamma(v)$ = $\alpha(v)$ を超える最小のもの（無ければ $+\infty$）。$\alpha^-=\{\alpha\}$ なら $\beta=0,\gamma=\infty$ で、セルの族はちょうど $\alpha$ ch-set になる。どの $\beta,\gamma$（$\beta(v)<\alpha(v)<\gamma(v)$）でも、**指定セル** $(j,l)=(\alpha(v)+1,\alpha(v))$ は含まれる（$\beta(v)<\alpha(v)=l\le\alpha(v)<\alpha(v)+1=j\le\gamma(v)$）。結論はこの性質しか使わない。
- **R4（$n\le k$、$q_n$、$e$、$s$、$p'_n$、小問 2, 3）**：仕事を全ての $n\ge1$、全ての閾値 $q$ について処理するので、$n$ の範囲、$q_n$、$e$ の読みに依らない。$U[\alpha^-bn',p'_ns]$ は「$\subset V$」としてしか使われないので、$s$, $p'_n$ の読みに依らない。$k=3$ は仮定側の $U[\{\alpha\}b3',p_3y]$ の $k$。
- **R5（仮定側の $U$）**：L5299 に従い $U[\{\alpha\}b3',p_3y]=g_c(b,y)-E(\alpha3,p_3)$（P-const では $\alpha^-=\{\alpha,\alpha\}$、$k'=(2,3)$ として $g_c(b,y)-(E_2\cup E(\alpha3,p_3))$）。L4416 の字義どおり $g(b',y)-E$ と読む場合は、D-L4(a) で $g(b',y)\subset g_c(b,y)$ となる $b'$ を取る。どちらも $\subset V^0$。

**構造上の事実（原稿の主張。この草稿では再証明していない部分を明記）**

- **S1**（R0 と (D0) の性質。L223–239 の主張）：上の (D0)。
- **S2**（Prop 3.3(4)(5)、L982–1050）：$w\in g(n,x)\Rightarrow g(n,w)\subset g(n,x)$（飽和）、$n'\ge n\Rightarrow g(n',x)\subset g(n,x)$（単調）。座標ごとの包含のうち「左端が異なる場合」は D-L2 で確かめた。左端が同じ場合の $\mathscr I_a$ の性質（Prop 2.2(2)(3)）と Prop 3.1(4) には依存し、そこは確かめていない。
- **S3**（Construction 6.1 B, Claim 6.6, 6.7(2)、ℜ2、Def Ln）：上のセル（片、$H(m_1,jz)$、レベル $n$ のセル、番号 $v$ のセル、$m_5$-セル）は各段で互いに素で、細かい段のセルは粗い段のちょうど 1 つのセルに含まれる。各 Ln cover は $N$ で番号づけられた無限族で、セルは空でない。特に、異なる $(j,z,n)$ のレベル $n$ のセルは互いに素、異なる $(j,z,n,v)$ の番号 $v$ のセルは互いに素。
- **S4**（ℜ1、B1, B2、Claim 5.7(3)。読み R-hole）：$v\ge v(v^\alpha_5)$ のとき、番号 $v$ のセル $H(m_3,jz^n_v)$ に含まれる各親は本物の $H$-セル $H(v_0,u)$ で、無限個の $H(v_1,\cdot)$-部分セルを含む。レベル $n$、番号 $v$ の穴は、親の Δ-最初の部分セル（$g$ が $G(5,\alpha z^n_v)$ と交わるもの）である。
- **S5**（読み F。Fact 6.11(2) L3332–3344、Fact B**(2) L5086–5088）：full な $z$（片 $j$）について、$E$ と fine に現れる穴の族 $\mathscr H_d(n\sigma^\alpha_1,p\sigma)$ の $H(m_1,z)$ への制限は $\mathscr H_d(n\sigma^\alpha_1,jz,p\sigma)=\bigcup_{v\ge p}\mathscr H_d(v^\alpha_1,jz^n_v)$ に等しい（全ての $n$、$p$）。$D_1$ はある固定した $p_D$ についての $\bigcup_j\mathscr G_d(1\sigma^\alpha_1,1_j,p_D\sigma)$ で、full な $z$ のレベル 1 の穴の $g$-集合のうち $v\ge p_D$ のものを全て含む。
- **S6**（L3897）：$H_0\cap E(\alpha k,p)=\emptyset$（$p>m_5$）。
- **S7**（Fact 6.11(1)、L3332–3334）：full な $z$ が存在する（fine が空虚に偽になる退化はない）。

S1〜S7 のどれかが偽なら、原稿の構成または Prop 8.3 の文脈そのものが、主張どおりには成り立たない。

---

### D-L1（座標の番号の上界）
- 主張：$r\in Q$ を固定する。$\mathrm{Bad}(r)=\{(c,b)\in Q\times N: r\in(c,c^{(b)})\}$ は有限集合である。$B(r):=1+\max\{b:(c,b)\in\mathrm{Bad}(r)\}$（空なら $B(r)=1$）と置くと、$r\in(c,c^{(b)})\Rightarrow b<B(r)$。
- 依存：S1。
- 証明：
  1. $(c,b)\in\mathrm{Bad}(r)$、$c\in S_t$ とする。$c^{(b)}<c_0$ なので $r\in(c,c_0)$。$(c,c_0)\cap\bigcup_{i\le t}S_i=\emptyset$ より $r\notin S_0\cup\dots\cup S_t$。S1 で $r\in S_u$（$u$ は一意）だから $t<u$。[S1]
  2. 各 $t<u$ について、$r\in(c,c_0)$ となる $c\in S_t$ は高々 1 つ。$c<c'$ が共にそうなら $c<c'<r<c_0$ で $c'\in(c,c_0)\cap S_t$、矛盾。[S1]
  3. よって $c$ の候補は高々 $u$ 個。各 $c$ で $c^{(b)}\downarrow c<r$ なので、$c^{(b)}>r$ となる $b$ は有限個。[S1] □

### D-L2（区間の入れ子）
- 主張：$s,x\in Q$、$a\in N$、$x\in(s,s^{(a)})$ ならば、全ての $\beta\in N$ で $[x,x^{(\beta)})\subset(s,s^{(a)})$。
- 依存：S1。
- 証明：
  1. $s\in S_t$ とする。$s^{(a)}\in S_{t+1}$、$x\in(s,s_0)$ なので D-L1 の 1 と同様に $x\in S_u$、$u\ge t+1$。
  2. $s^{(a)}\in\bigcup_{i\le u}S_i$ かつ $s^{(a)}>x$ なので $x_0\le s^{(a)}$。
  3. $x^{(\beta)}\in(x,x_0)$ なので $x<x^{(\beta)}<x_0\le s^{(a)}$、また $x>s$。よって $[x,x^{(\beta)})\subset(s,s^{(a)})$。□

### D-L3（番号の補題）
- 主張：$x\in X$、$L\in N$、$B_L(x):=\max_{k\le L}B(x_k)$ とする。$q\ge\max\{L,B_L(x)\}$ かつ $x\in g(q,a)$ ならば、$a_k=x_k$（$k\le L$）。
- 依存：D-L1、(D1)。
- 証明：
  1. $a\in H(q,i,l)$ とすると、$g(q,a)$ の第 $k$ 座標（$k\le q$）は $[a_k,a_k^{(q+i)})$、$i\ge1$。[(D1)]
  2. $k\le L\le q$ で $x_k\ne a_k$ なら $x_k\in(a_k,a_k^{(q+i)})$ で、D-L1 より $q+i<B(x_k)\le q$、矛盾。□

### D-L4（$g_c(b,y)$）
- 主張：(a) $w\in g_c(b,y)$ ならば、ある $\ell_0$ があって $\ell\ge\ell_0$ で $g(\ell,w)\subset g_c(b,y)$。(b) $g_c(b,y)$ への所属は最初の $K$ 座標だけで決まる。(c) $Y\cap g_c(b,y)$ は $\tau_1,\tau_2$ のどちらでも開。
- 依存：D-L2、(D1)、(D2)、D-L10 の (i) の前半（$g(\ell,w)$ の開性）。
- 証明：
  1. (b) は (D2) の形から直ちに出る。
  2. (a)：$\ell_0=\max\{K,a_1,\dots,a_K\}$ とする。$\ell\ge\ell_0$、$k\le K\le\ell$ について、$g(\ell,w)$ の第 $k$ 座標は $[w_k,w_k^{(\beta)})$、$\beta\ge\ell+1>a_k$。$w_k=s_k$ なら $w_k^{(\beta)}<s_k^{(a_k)}$（列の減少）で包含。$w_k\ne s_k$ なら $w_k\in(s_k,s_k^{(a_k)})$ で D-L2 により包含。第 $K$ 座標より後は制約がない。[D-L2]
  3. (c)：(a) と、$g(\ell,w)$ の開性（D-L10(i)）から。□

### D-L5（セルは柱状集合）
- 主張：各レベル $n$ のセル $H(m_2,jz_n)$ と各番号 $v$ のセル $H(m_3,jz^n_v)$ に対し、ある $L$ があって、それへの所属は最初の $L$ 座標だけで決まる。
- 依存：(D1)、(D3)。
- 証明：$H(m,1_j)$ は最初の $m$ 座標、$G_m=g(m,a^*,y_0)$ は最初の $m+a^*$ 座標、$g(m_2,z_n)=g(m_2,i,l)$ は最初の $m_2+i$ 座標で決まる。$L=\max\{m+a^*,m_2+i\}$（$m_3$ も同様）。□

### D-L6（レベル 2 のセルからの $g$ は、深い $p$ では他のレベルの点を含まない）
- 主張：$n\ne2$、$x\in H(m_2,jz_n)$、$L$ を D-L5 のそのセルの数とする。$\mathcal L_2$ = 全ての $(j',z')$ についてのレベル 2 のセルの和。$p\ge\max\{L,B_L(x)\}$ なら $x\notin g[p,\mathcal L_2]$。
- 依存：D-L3、D-L5、S3。
- 証明：$x\in g(p,a)$、$a\in\mathcal L_2$ とすると、D-L3 で $a$ と $x$ は最初の $L$ 座標が一致し、D-L5 で $a\in H(m_2,jz_n)$。一方 $a$ はあるレベル 2 のセルに属し、S3 でそれは $H(m_2,jz_n)$（$n\ne2$）と互いに素。矛盾。□

### D-L7（$E$ の構造と、$E(\alpha3,p)$ からの脱出）
- 主張：(i) $p\ge p_2$ のとき、P-seq でも P-const でも $E(\alpha3,p)\subset g[p_2,D_1]\cup g[p,\mathcal L_2]\cup\mathcal H_3(p)$。ここで $\mathcal H_3(p)$ はレベル 3 の穴の和のうち番号 $v'\ge q_3\ge p$ のもの。(ii) $n\ge3$、$x$ をレベル $n$、番号 $v$ のセルの点で $x\notin E_2$ とする。$p\ge\max\{p_2,L,B_L(x),v+1\}$ ならば $x\notin E_2\cup E(\alpha3,p)$。
- 依存：S2、S3、(D4)、D-L6。
- 証明：
  1. $g[p,g[p_2,D_1]]\subset g[p_2,D_1]$：$w\in g(p,a)$、$a\in g(p_2,d)$、$d\in D_1$ なら $g(p,a)\subset g(p_2,a)\subset g(p_2,d)$。[S2 単調・飽和]
  2. P-seq：$E(\alpha3,p)=g[p,E_2]\cup H(3\sigma^\alpha_1,q_3\sigma)$。$E_2=g[p_2,D_1]\cup H_2$、$H_2\subset\bigcup\mathscr H_d(2\sigma^\alpha_1,q_2\sigma)\subset\mathcal L_2$（穴は番号 $v$ のセルに含まれる。(D3)、L3053、Claim 6.7(3)）。1 により $g[p,E_2]\subset g[p_2,D_1]\cup g[p,\mathcal L_2]$。P-const：$E(\alpha2,p)=g[p,D_1]\cup H_2(p)$、$g[p,g[p,D_1]]\subset g[p,D_1]\subset g[p_2,D_1]$（S2）で同じ包含。$H(3\sigma^\alpha_1,q_3\sigma)\subset\mathcal H_3(p)$。(i) が出る。
  3. (ii)：$x\notin g[p_2,D_1]$（$\subset E_2$）。D-L6 で $x\notin g[p,\mathcal L_2]$。$x\in\mathcal H_3(p)$ とすると、$x$ はある番号 $v'\ge p$ のレベル 3 のセルに入る。S3 で $x$ の属する番号つきセルは 1 つだけ（レベル $n$、番号 $v$）なので $n=3$、$v'=v<p$、矛盾。□

### D-L8（指定セル、親、穴、兄弟）
- 主張：$z$ を full（片 $j$）、$n\ge1$ とし、$v\ge v(v^\alpha_5)$、$v_0=\alpha(m+v)\ge m_5$ とする。指定セル $C_v=H(m_5,t^v_{\alpha(v)+1,\alpha(v)})\subset H(m_3,jz^n_v)$ は空でなく、R3 のどの $\beta,\gamma$ でも fine の集合 $H(m_5\alpha,-\beta\gamma,\cdot)$ のセルである（$v>e$ のとき）。さらに、本物の $H$-セル $P=H(v_0,u)\subset C_v$ で親であるものがあり、その穴 $h_P$ と兄弟の点 $r\in P-h_P$ がある。$r$ は、どの閾値についてもレベル $n$ の $z$ の穴に入らない。$x\in h_P$ と $r$ は最初の $v_0$ 座標が一致し、$r\in g(v_0,x)$。
- 依存：S2、S3、S4、S5、R3、(D1)。
- 証明：
  1. $C_v\ne\emptyset$ と、$(j,l)=(\alpha(v)+1,\alpha(v))\in\mathscr H_{d2}$ は S3（ℜ2 の cover が $N$ で番号づけられる）と定義から。fine の集合に入ることは R3。
  2. $w\in C_v$ を取り、$w$ を含む $v_0$-cover の元の本物のセル $P=H(v_0,u)$ を取る（S4）。$u\in C'$（$m_5$-セル）とすると $w\in g(v_0,u)\subset g(m_5,u)\subset g(m_5,t_{C'})$（S2）。$w\in g(m_5,t_{C_v})$ でもあり、S3 で $m_5$-セルの $g$ は互いに素なので $C'=C_v$。
  3. $P\subset C_v$：$P\subset g(v_0,u)\subset g(m_5,t_{C_v})$、$P\subset g(m_2,u)\subset g(m_2,z_n)$、$P\subset g(m,u)\subset G_m$（S2）、$P$ の点の最初の $m$ 座標は $u$ と同じで $P\subset H(m,1_j)$。よって $P\subset H'(m,1_j)\cap g(m_2,z_n)\cap g(m_5,t_{C_v})=C_v$。
  4. $P$ の Δ-最初の部分セル $h_P$ は $C_v\subset G(5,\alpha z^n_v)$ に含まれるので、その $g$ は $G(5,\alpha z^n_v)$ と交わり、穴である（S4、(D3)）。S4 で $P$ は他の部分セルを含むので $r\in P-h_P$ が取れる。
  5. $r$ が穴に入らないこと：レベル $n$ の $z$ の穴は、番号 $v'$ のセルの親の最初の部分セル（S4, S5）。$v'\ne v$ ならセルが互いに素（S3）。$v'=v$ で親 $P'\ne P$ なら $P'\cap P=\emptyset$（$H(v_0,\cdot)$ の分割）。$P'=P$ なら $h_P\not\ni r$（$H(v_1,\cdot)$ の分割）。
  6. $x,r\in P=H(v_0,x)$ なので最初の $v_0$ 座標が一致し、$r\in H(v_0,x)\subset g(v_0,x)$。[(D1)] □

### D-L9（飲み込み）
- 主張：D-L8 の記号で、$x\in h_P$、$r\in P$ とする。
  (a) $n=1$、$v\ge p_D$、$v_0\ge p_2$ なら $r\in E_2$。
  (b) $n=2$、$v\ge q_2$（P-const では $v\ge q_2(p)$ も）、$p_2\le p\le v_0$ なら $r\in E(\alpha3,p)$。
  (c) $n\ge3$、$v_0\ge p_2$、$x\in E_2$ なら $r\in E_2$。
- 依存：D-L8、S2、S5、(D4)。
- 証明：
  1. (a)：S5 で $h_P$ の $g$ は $\mathscr G(1\sigma^\alpha_1,G_1)$ に属し、$x\in D_1$。$r\in g(v_0,x)\subset g(p_2,x)\subset g[p_2,D_1]\subset E_2$。[D-L8 の 6、S2]
  2. (b)：S5 で $h_P\in\mathscr H_d(2\sigma^\alpha_1,q_2\sigma)$ なので $x\in E_2$（$E_2\supset\bigcup\mathscr H_d(2\sigma^\alpha_1,q_2\sigma)$ は (D4) の形から）。$r\in g(v_0,x)\subset g(p,x)\subset g[p,E_2]\subset E(\alpha3,p)$。P-const では $E_2$ を $E(\alpha2,p)$ に替えて同じ。
  3. (c)：$x$ はレベル $n\ne2$ のセルにあり、$H(2\sigma^\alpha_1,q_2\sigma)\subset\mathcal L_2$ と互いに素（S3）。よって $x\in g[p_2,D_1]$、すなわち $x\in g(p_2,d)$、$d\in D_1$。$r\in g(v_0,x)\subset g(p_2,x)\subset g(p_2,d)\subset E_2$。[S2] □

### D-L10（反例の構成）
- 主張：$\alpha\in\mathscr A$、$y\in H_0$、$b>m_5$、$c$ を $(g(b,y),m)$ 上の数、$m_5<p_1\le p_2\le p_3$ を任意に固定する。下の手続きで作る $V$ について、(i) $V$ は $\tau_1$ でも $\tau_2$ でも開で $y\in V$、(ii) $U[\{\alpha\}b3',p_3y]\subset V\subset U(\alpha b2,p_2y)\subset g_c(b,y)$、(iii) 全ての full な $z$、全ての $n\ge1$、全ての $q\in N$ について、レベル $n$、番号 $v>q$ の指定セルの中に、「$z$ の穴に入らない点で $V$ に入らないもの」か「$V$ に入る $z$ の穴の点」がある。
- 依存：D-L1〜D-L9、S1〜S7、R0〜R5。
- 構成：$F(p):=E_2\cup E(\alpha3,p)$（P-seq では $=E(\alpha3,p)$）。$V^0:=(Y\cap g_c(b,y))-F(p_3)$。full な $z$ は可算個（$\mathscr G$ は可算）なので、仕事の集合 $T=\{(z,n,q):z\text{ full},\ n\ge2,\ q\in N\}$ を $t_1,t_2,\dots$ と並べる。各段 $s$ で、除外点の有限集合 $R_s$ と、使った数の有限集合 $\Pi_s$（初めは $R_1=\emptyset$、$\Pi_1=\{p_3\}$）を持つ。$t_s=(z,n,q)$ を次のように処理する。
  - 番号 $v$ を、$v>q$、$v\ge\max\{v(v^\alpha_5),q_2,p_D\}$（P-const では全ての $p\in\Pi_s$ について $v\ge q_2(p)$ も）、$v_0=\alpha(m+v)\ge\max(\Pi_s\cup\{p_2,m_5,K\})$ となるように取る（$\alpha(m+v)\to\infty$ なので取れる）。D-L8 で $C_v,P,h_P$、$x\in h_P$、$r\in P-h_P$ を取る。
  - **$n=2$**：$r$ を除外点とし、$R_{s+1}=R_s\cup\{r\}$。
  - **$n\ge3$、ケース A**（$x\in E_2$）／**ケース B**（$x\notin E_2$、$x\notin g_c(b,y)$）：何もしない。
  - **$n\ge3$、ケース C**（$x\notin E_2$、$x\in g_c(b,y)$）：$p^s:=\max\{p_2,L,B_L(x),v+1\}$（$L$ は $x$ のレベル $n$ のセルの D-L5 の数）。$\ell_s>m_5$ を、$g(\ell_s,x)\subset g_c(b,y)$（D-L4(a)）かつ $g(\ell_s,x)\cap R_s=\emptyset$ となるように取る（$R_s$ の点はレベル 2 のセルにあり、S3 で $x$ と異なる。$\bigcap_\ell g(\ell,x)=\{x\}$ と単調性から取れる）。$W_s:=(Y\cap g(\ell_s,x))-F(p^s)$、$\Pi_{s+1}=\Pi_s\cup\{p^s\}$。
  
  $V:=V^0\cup\bigcup_sW_s$。
- 証明：
  1. **$\bigcap_\ell g(\ell,x)=\{x\}$**（上で使用）：$w$ が全ての $g(\ell,x)$ に入れば、各 $k$ で $\ell\ge k$ について $w_k\in[x_k,x_k^{(\beta_\ell)})$、$\beta_\ell\ge\ell+1\to\infty$ で $x_k^{(\beta)}\downarrow x_k$ なので $w_k=x_k$。[(D1)、S1]
  2. **(i) 開性**：$\tau_1$ では $g(\ell,w)$ と $E(\alpha k,p)$ が c.o（Def A1, A2, B1）。$\tau_2$ では、$Y-E=\bigcup_{w\notin E}U(\alpha\ell k,pw)$、また $g(\ell,w)$（$\ell>m_5$）は各点 $w'$ について $U(\alpha\ell k,pw')$（$w'\notin E$ なら $g(\ell,w')-E$、$w'\in E$ なら $g(\ell,w')\cap E$）を含み、それは $g(\ell,w')\subset g(\ell,w)$（S2 飽和）に含まれるので開。よって $V^0$（D-L4(c)）と $W_s$ は開、$V$ は開。$y\in g_c(b,y)$、$y\notin F(p_3)$（S6）なので $y\in V^0$。
  3. **(ii)**：R5 により仮定側の $U\subset V^0\subset V$。$E_2\subset F(p)$ なので $V^0,W_s\subset g_c(b,y)-E_2=U(\alpha b2,p_2y)$。
  4. **除外点は $V$ に入らない**：$r$ を段 $t$ で選んだ除外点とする。$r$ の親の $v_0\ge\max\Pi_t\ge p_3$ なので、D-L9(b) で $r\in E(\alpha3,p)$（$p\in\Pi_t$）。よって $r\notin V^0$、また $s<t$ の $W_s$（$p^s\in\Pi_t$）に入らない。$s>t$ の $W_s$ には、$g(\ell_s,x_s)\cap R_s=\emptyset$ と $r\in R_s$ により入らない。
  5. **ケース C の $x$ は $V$ に入る**：D-L7(ii) で $x\notin F(p^s)$、よって $x\in W_s\subset V$。
  6. **(iii)**：$(z,n,q)$ を取る。
     - $n=1$：$v>q$、$v\ge\max\{v(v^\alpha_5),p_D\}$、$v_0\ge\max\{p_2,m_5\}$ の指定セルで D-L8 の $r$ を取ると、D-L9(a) で $r\in E_2$、$V\cap E_2=\emptyset$ なので $r\notin V$。$r$ は穴に入らない（D-L8 の 5）。
     - $n=2$：仕事 $(z,2,q)$ の除外点 $r$（$v>q$）は、穴に入らず（D-L8 の 5）、4 で $r\notin V$。
     - $n\ge3$：仕事 $(z,n,q)$ のケースで分ける（$x,r$ と $P$ はその段のもの、$v>q$）。ケース A：D-L9(c) で $r\in E_2$、$r\notin V$。ケース B：$v_0\ge K$ なので $r$ と $x$ は最初の $K$ 座標が一致し（D-L8 の 6）、D-L4(b) で $r\notin g_c(b,y)\supset V$。ケース C：5 で穴の点 $x\in V$。
     
     どの場合も、$r$ または $x$ は番号 $v>q$ の指定セル $C_v$ にある。□

## 目標の証明（または反例）

**定理（条件付き反例）**：R0〜R5 と S1〜S7 のもとで、D-L10 の $V$ は Prop 8.3 の仮定を $k=3$、$\alpha^-=\{\alpha\}$ で満たし、fine でない。

証明：
1. 仮定：D-L10 (i)(ii)。$V$ は $y$ の $\tau$-開な近傍（ブリーフィングの読み「$V_\alpha$ は $y$ の任意の $\tau$-開近傍」）。
2. fine でないこと：fine の証人 $(n,z)$（$z$ は full）があったとする。その読みでの閾値を $q:=\max\{e,q_n\}$ とする（R4。$e,q_n$ は有限の数）。D-L10 (iii) を $(z,n,q)$ に適用すると、番号 $v>q$ の指定セル（R3 によりどの $\beta,\gamma$ でも fine の集合に入る。D-L8）の中に、
   - (α) $z$ の穴に入らない点 $r\notin V$ があれば、$H(m_5\alpha,-\beta\gamma,q_nz)-H(m_5\sigma^\alpha_1,-\beta\gamma,q_nz)\subset V$ が破れる。
   - (β) $V$ に入る穴の点 $x$ があれば、S5 により $x\in H(m_5\sigma^\alpha_1,-\beta\gamma,q_nz)$ で、$H(m_5\sigma^\alpha_1,\dots)\cap Cl_\tau V\ne\emptyset$。
   
   どちらでも fine の条件が破れる。$n$ は任意の $n\ge1$ でよいので、「$n\le k$」の $k$ の読みにも依らない。S7 により full な $z$ は存在するので、空虚な理由による否定ではない。□

**2 段目：Prop 8.4 と Prop 9.5 で使われる性質**

- Prop 8.4（L5849–5872）の結論は、ある $(k,z,q_k)$ について「全ての穴 $H(v_1,t_1)$ で $H(v_1,t_1)\cap Cl_\tau V=\emptyset$」と「同じ親の中の全ての $\mathscr H_{-1}$ の兄弟 $H(v_1,t_2)$ で $H(v_1,t_2)\subset V$」である。Prop 9.5 は、A（L6083–6103）、B（L6140–6160）でこれを各 $\alpha_h$ に適用し、C（L6170–6191）で $t\notin Cl_\tau V_{\alpha_h}$ と $t^h_2\in V_{\alpha_h}$ を使う。
- D-L10 の $V$ では、全ての full な $z$、全ての $n\ge1$、全ての $q$ で、ある番号 $v>q$ の親 $P$ について、穴の点が $V$ に入る（ケース C。穴の側が破れる）か、兄弟の点 $r\in P-h_P$ が $V$ に入らない。後者が Prop 8.4 の兄弟の側を破るには、$r$ を $\mathscr H_{-1}$ に属する兄弟の中から選べる必要がある。$r$ についての議論（D-L8〜D-L10）は兄弟のどの点でも通るので、**親 $P$ が $\mathscr H_{-1}$ の兄弟を含むなら**（Prop 9.5 C が $t^h_2$ の存在として前提にしている）、そこから選べば Prop 8.4 の結論は全ての $(z,n,q)$ で破れる。各親に $\mathscr H_{-1}$ の兄弟があることは、この草稿では確かめていない。
- よって、この $\alpha$ について、Prop 9.5 の A, B が Prop 8.4 から受け取る入力は、この $V_\alpha$ では得られない。ただし Prop 9.5 は「近傍基 $\mathscr V_y$ の中から選んだ $V_\alpha$」について述べるので、$\mathscr V_y$ の取り方によっては fine な $V_\alpha$ が選べる可能性がある。**全ての $\alpha$ で fine でない $V_\alpha$ だけからなる近傍基が存在するか**は調べていない。したがって「Prop 9.5 の結論が偽」とは主張しない。主張するのは「Prop 9.5 の証明が依存する Prop 8.3 が $k=3$ で偽であり、9.5 の証明はこの段で切れる」ことだけである。

**位置づけ**：[L-0281](1) によれば、非 $M_1$ 性は単一 CP 開近傍基を持たない点が 1 つあれば従う。原稿の戦略は、$y\in H_0$ でこれが起きることを Prop 9.5 で示すものと読めるが、上の結果はその証明の 1 段が書かれたままでは通らないことを示すだけで、$y$ が単一 CP 開近傍基を持つか（[L-0280] の判定）は、この結果からは決まらない。$(Y,\tau)$ が $M_3$ かどうかも調べていない。

**原稿のどの段が誤りか**：Case 2（L5389–5582）の結論は、ある full な $z$ について $n=2$ の fine の条件を出す。D-L10 の $V$ では全ての full な $z$ について $n=2$ の除外点 $r\notin V$ があるので、Case 2 の議論のどこかが、この $V$ について偽である。候補は L5435–5440 の「We may let ... $U[\beta^-\ell k',p'_kx]=U[\beta^-\ell2',p'_2x]$」（$x$ の近傍で除く $E$ のレベルを全て 2 とする置き換え、Q-0026 §7 の指摘）である。$V$ の点 $x\in V\cap g[p_3,H(2\sigma^\alpha_1,q_2\sigma)]$ はどれも $V^0$ の外（$V^0\cap g[p_3,E_2]=\emptyset$）、すなわちある $W_s$ の中にあるが、「どの段が最初に偽になるか」の特定は、この草稿では示していない（小問 8）。L5475（小問 9）は検査していない。

## 行き詰まった箇所（あれば）
- 必要だが示せなかった主張（2 段目の完成用）：「各 $\alpha\in\mathscr A$ について、$U(\alpha b2,p_2y)$ に含まれ、ある $U[\alpha^-b3',p'_3y]$ を含む $\tau$-開集合で fine でないもの、だけからなる $y$ の近傍基 $\mathscr V_y$ が存在する」。D-L10 は $\alpha$ 1 つずつの構成で、近傍基の全ての元を同時に悪くできるかは調べていない。
- 「D-L8 の親 $P$ が、$g(v_1,t_2)$ が全ての穴の $g$ と交わらない兄弟 $H(v_1,t_2)$（$\mathscr H_{-1}$）を含む」ことを示せなかった。
- fine が空虚でないこと（例えば $V^0$ 自身が fine になる $z$ があるか）は未確認。S7 は full な $z$ の存在だけを与える。

## 探索の記録（短く）
- 最初、$W_s=g(\ell_s,x)-E_2$（$E_3$ を使わない形）を試したが、後で選ぶ除外点 $r$ を $W_s$ から外す手段がなく捨てた（$H(m_1,z')\subset g(\ell_s,x)$ となる $z'$ がありうる）。$E(\alpha3,p^s)$ による飲み込みがこれを解決する。
- (a) を「$E_2$ が $H$-セルの位相で閉」から出す方法は、原稿の Prop 7.3 / Note ∁ の内容が要るので捨て、$x$ がレベル 2 のセルにないことと番号の補題（D-L3, D-L6）だけで出す形にした。
- Q-0026 の構成は $g(m_1,z)\subset g_c(b,y)$ の $z$ だけを扱っていた。fine の full は $g_c(b,y)$ の外の $z$ も許すので、ケース B（$x\notin g_c(b,y)$ なら同じ親の $r$ も外）を足した。
- 「$z$ がレベル $n$ で選別されない」読みでは、$n=3$ のケース C の (β) が使えない。その読みでの反例は作れていない（自己点検 2）。

## 形式化メモ
- 原稿の対象（$\Delta$-順、Ln cover、ℜ1, ℜ2）をそのまま Lean に移すのは重い。形式化するなら、S1〜S7 を仮定とする抽象版（「入れ子のセル分割、各セルの親と最初の部分セル、閉包が c.o な集合族 $E$」）として D-L10 を述べるのが現実的。
- D-L1〜D-L3 は $Q$ の列についての純粋に順序の議論で、`Finset`、`Set.Ioo` と、狭義減少列の収束（`Filter.Tendsto`）で書ける。
- 帰納的な構成（仕事の列挙、$R_s,\Pi_s$）は `Nat.rec` と `Encodable`（full な $z$ の可算性）で書ける。$\tau_2$ は `TopologicalSpace.generateFrom`。
- 計算実験はしていない（対象が無限で、有限の模型が原稿の定義を再現しないため）。
