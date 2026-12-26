# 草稿 R28-P1

## 結果の分類
反例（条件付き）。原稿 arXiv:1809.03763v2 の Prop 8.3（$k=3$）について、目標 (A) を示す。前提は 2 種類ある。原稿が Prop 8.3 より前に主張している構造上の事実 S1〜S4・S6 と、読み R0・R2(P-seq)・R3・R6・R7・R8 である。前提は全て下の表に並べた。cover の読み (S) と (D) のどちらでも、同じ構成と同じ証明で成り立つ。R27-P1 が使った S5 と S7 は使わない。

## 目標（明示形）と SPEC との関係

原稿＝`arXiv-1809.03763v2/revise2n=1.tex`。L 番号はこのファイルの行を指す。

**第 1 段（読みの決着）**：L3734・L3761 の「Let $\mathscr G(m_1,k_j)$ be a Ln cover of $H'(m,1_j)$」について、次のどちらが原稿の文言に合うかを決める。
- (S)：全てのレベルの穴の族を、同じ 1 つの cover $\mathscr G(m_1,1_j)$ に沿って作る。
- (D)：レベルごとに別の cover をとってよい。

**第 2 段（目標 (A)）**：次の (1)〜(4) を満たす $\alpha\in\mathscr A$、$y\in H_0$、$b,c,p_1\le p_2\le p_3$ と、$(Y,\tau)$ の開集合 $V$ を与える。
1. $V$ は $\tau$-開で、$y\in V$ を満たす。
2. ある $U[\{\alpha\}\,b'\,3',p_3y]\in\mathscr U_y$ について、$U[\{\alpha\}b'3',p_3y]\subset V\subset U(\alpha b2,p_2y)\subset g_c(b,y)$ が成り立つ。これは Prop 8.3 の仮定（L5288–5292）で、$\alpha^-=\{\alpha\}$、$k=3$ の場合である。
3. $V$ は fine（L5276–5283）でない。
4. 3 は、全ての $j$ と全ての $g(m_1,z)\in\mathscr G(m_1,1_j)$（full かどうかを問わない）、全ての $n\ge1$（とくに全ての $n\le3$）、fine の定義に現れる数 $q_n,e$ の全ての値、$\beta(v)<\alpha(v)<\gamma(v)$ を満たす全ての $\beta,\gamma$ について示す。

**SPEC との関係**：主定理とも $\neg P$ とも同値ではなく、原稿の非 $M_1$ 性の証明の 1 段（Prop 8.3）だけを扱う。台帳の補題からこの段への同値な言い換えはない。[L-0280]・[L-0281](1)・[L-0286] は結論の位置づけにしか関係しない（最後の段落）。(A) から言えるのは「下の読みと前提のもとで、原稿の非 $M_1$ 性の証明はこの段で切れる」ことだけである。$(Y,\tau)$ が $M_1$ であることも、主定理が肯定されることも、論文が誤りであることも、ここからは出ない。

## 概略
1. **第 1 段**：文言だけでは (S) と (D) のどちらとも決まらない。ただし次の 2 点から、原稿の推論が書かれた根拠で通るのは (S) だけである。
   - 「Let … be a Ln cover」は、既にとった cover を呼び戻す定型句として何度も使われている（L4683–4686、L4799–4803 は「from Q2」と明記している。L5074 は Fact B**(1) と組み合わさる）。
   - L3739–3741、L5098–5102、L5195–5196 の推論は、同じ $z$ の下位セルに全レベルの穴があることを使う。
2. そこで第 2 段は、cover の対応を一切使わない構成に組み直した。fine に現れるセルと穴は、どの読みでも、fine の $z$ 自身の B/B1/B2 の構造（cover $\mathscr G(m_1,1_j)$）から作られる（L5184–5190、L5265「from B2」）。$E$ の穴の族は、「有限個の座標で決まる入れ子の分割の、選ばれた葉の和」であることしか使わない。
3. 仕事 $(z,n,q)$ ごとに、fine の $z$ の指定セル $C_v$ の中から親 $P$、穴 $h_P$、穴の点 $x$、兄弟の点 $r$ をとり、$x$ で 3 通りに分ける：$x\notin g_c$／$x\in g_c\cap E_2$／$x\in g_c-E_2$。
   - 前の 2 つでは $r\notin V$ となる（$r$ と $x$ は最初の $v_0$ 座標が一致することと飽和から）。
   - 最後の場合は $W_s=g(\ell_s,x)-E(\alpha3,(p_1,p_2,p^s))$ を足して $x\in V$ とする。
   - ここで要る「脱出」$x\notin E(\alpha3,(p_1,p_2,p^s))$（D-L3）は、$E$ の穴の族の cover によらずに示せる。
4. この場合分けは $n$ にも、$z$ が full かどうかにも、E の穴の族と fine の穴の族の関係にも依らない。したがって S5（読み F）、S7、(S)/(D) の区別のどれも要らない。
5. 残る前提は、原稿の構造上の主張（S1〜S4、S6）と、R0（$Q=\bigsqcup S_t$）、R2（$E$ の添字を列と読む P-seq）、fine の定義の読み（R3、R6、R7、R8）である。P-const の読みでは (S) のもとでだけ示せた（D-L7）。fine の穴の族をいつもレベル 3 にとる読み R6′ では、$n=2$ が未解決である。

## 補題と証明

### 0. 記号・前提・読み

**記号**
- $m_j=m+j$。$X=\prod_{n\in N}Q_n$ で、各 $Q_n$ は $Q=[0,1)\cap\mathbb Q$ の複製（L546–558）。$Y=G_m=g(m,a^*,y_0)$、$H_0=H(m,a^*,y_0)$（L3870–3872）。
- $g[p,A]=\bigcup_{a\in A}g(p,a)$。$c^{(a)}$ は $c$ の子の列の第 $a$ 項で、原稿の $q_{ca}$ にあたる。
- $A\subset X$ が **$L$-決定的** であるとは、所属が最初の $L$ 座標だけで決まること、すなわち「$a_k=x_k$（$k\le L$）かつ $x\in A$ ならば $a\in A$」が成り立つことをいう。

**(D1)（Def B, C、L768–840、Note D）**：$H(n,i,l)=\{q_{i_1}\}\times\cdots\times\{q_{i_n}\}\times[q_{l_1},q_{l_1a})\times\cdots\times[q_{l_i},q_{l_ia})\times X_{n+i}$、$g(n,i,l)=\prod_{k\le n}[q_{i_k},q_{i_k}^{(a)})\times[q_{l_1},q_{l_1a})\times\cdots\times X_{n+i}$、ただし $a=n+i$。$x\in H(n,i,l)$ のとき $H(n,x)=H(n,i,l)$、$g(n,x)=g(n,i,l)$ とする。この式から、次の 3 つは直ちに出る。
- $H(n,i,l)$ と $g(n,i,l)$ は $(n+i)$-決定的である。
- $H(n,x)\subset g(n,x)$。
- $H(n,x)$ の点は、最初の $n$ 座標が $x$ と一致する。

**(D2)（L2086–2089）**：$g(b,y)=g(b,i,l)$ のとき、$g_c(b,y)=\prod_{k\le b}[y_k,y_k^{(c)})\times J(b,i,l)$ である。$K:=b+i$ とおくと、$g_c(b,y)=\prod_{k\le K}[s_k,s_k^{(a_k)})\times X_K$ の形に書け、$K$-決定的である。

**(D3)（穴、Construction 6.1 B, B1, B2、ℜ1, ℜ2）**：片 $H'(m,1_j)$ の Ln cover $\mathscr G$ を 1 つ固定すると、その上に次の **B-構造** が決まる。
- トレース：$H(m_1,jz)=H'(m,1_j)\cap g(m_1,z)$。
- レベル $n$ のセル：$H(m_2,jz_n)$。
- 番号 $v$ のセル：$H(m_3,jz^n_v)$。
- ℜ2 の $m_5$-片：$H(m_5,t^v_{ab})$（$a,b\in N$）。
- 親：B1 の $\mathscr G(v_0,jz^n_v)$ の元の $H$-セル $H(v_0,u)$。ここで $v_0=\alpha(m+v)$、$v_1=v_0+1$。
- 穴：$v\ge v(v^\alpha_5)$ のときは、親の $\Delta$-最初の $H(v_1,\cdot)$-部分セルのうち、その $g(v_1,\cdot)$ が $G(5,\alpha z^n_v)$ と交わるもの（ℜ1 L2405–2410、B2 L3004–3005）。$v<v(v^\alpha_5)$ のときは $\mathscr G_d(m_5,\alpha z^n_v)$ の $m_5$-片（L3006）。

この構造の「レベル $n$、番号 $\ge q$ の穴の族」を $\mathfrak H^{\mathscr G}_n(q)$ と書く。
- fine の $z$ は $\mathscr G(m_1,1_j)$（B3.2 L3083–3086 の cover。$\mathscr G^*(m_1,1_j)$ はその部分族）に属する。その B-構造を $\mathfrak S_1$ と書く。
- $E$ のレベル $k$ の穴の族 $\mathscr H_d(k\sigma^\alpha_1,q_k\sigma)$（Q1, Q2 L3743–3799）は、cover $\mathscr G(m_1,k_j)$ の B-構造 $\mathfrak S_k$ の上で、$z\in\mathscr G^*(m_1,k_j)$ だけを残した $\mathfrak H^{\mathscr G(m_1,k_j)}_k(q_k)$ の部分族である。(S) なら $\mathfrak S_k=\mathfrak S_1$、(D) なら $\mathfrak S_k$ は別の構造でもよい。

**(D4)（$E$、L3697–3717、L3797–3802、L3850–3857、L3885–3897。読み R2=P-seq）**：
- $E_2:=E(\alpha2,p_2)=g[p_2,D_1]\cup H(2\sigma^\alpha_1,q_2\sigma)$。ここで $D_1=D(1\sigma^\alpha_1,G_1)$、$H(2\sigma^\alpha_1,q_2\sigma)=\bigcup\mathscr H_d(2\sigma^\alpha_1,q_2\sigma)-g[p_2,D_1]$。
- $p\ge p_2$ に対し、$E_3(p):=E(\alpha3,(p_1,p_2,p))=g[p,E_2]\cup H(3\sigma^\alpha_1,q_3\sigma)$。ここで $q_3=\max\{p,q_2\}$、$H(3\sigma^\alpha_1,q_3\sigma)\subset\bigcup\mathscr H_d(3\sigma^\alpha_1,q_3\sigma)$。
- L3889 の形 $g[p_2,D_1]\cup g[p,H(2\sigma,q_2\sigma)]\cup H(3\sigma,q_3\sigma)$ とは同じ集合である。$g[p,g[p_2,D_1]]=g[p_2,D_1]$ になるからで、$\subset$ は S2、$\supset$ は $w\in g(p,w)$ から出る。
- $x\in g(p,x)$ なので $E_2\subset g[p,E_2]\subset E_3(p)$。

**(D5)（位相、L3902–3941、L4416–4434）**：
- $\tau_1$：Def A–C の集合とその補集合を準開基とする位相。$g(\ell,x)$ と $E$ は開かつ閉。
- $\tau_2$：$\mathscr U$ を開基とする位相。$x\notin E$、$\ell>m_5$ のとき、$U(\alpha\ell k,p\,x)=g(\ell,x)-E\in\mathscr U$。

**(D6)（fine、L5167–5190、L5265–5283）**：fine とは、ある $n\le k$ と full な $g(m_1,z)\in\mathscr G^*(m_1,1_j)$ について、次の 2 条件が成り立つことである。
$$\mathcal R-\mathcal O\subset U[\alpha^-bn',p'_ns]\subset V\subset U(\alpha b2,p_2y),\qquad \mathcal O\cap\mathrm{Cl}_\tau V=\emptyset.$$
ここで $\mathcal R:=H(m_5\alpha,-\beta\gamma,q_nz)$ は、$z$ の番号 $v>\max\{e,q_n\}$ のレベル $n$ のセルの中の、条件「$\beta(v)<b\le\alpha(v)$ かつ $\alpha(v)<a\le\gamma(v)$」または「$\alpha(v)<b\le\gamma(v)$ かつ $\beta(v)<a\le\alpha(v)$」を満たす $m_5$-片 $H(m_5,t^v_{ab})$ の和である。$\mathcal O:=H(m_5\sigma^\alpha_1,-\beta\gamma,q_nz)$ は、その中の穴の部分である。

**fine の定義の読み**
- **R3**：$\alpha^-=\{\alpha\}$ では隣の元がないので、$\beta(v)=0$、$\gamma(v)=\infty$ と読む。下の議論は $\beta(v)<\alpha(v)<\gamma(v)$（整数）を満たす全ての $\beta,\gamma$ で通る。
- **R6**：$\mathcal O=\mathscr H_d(n\sigma^\alpha_1,q_n\sigma)|\mathcal R$ と読む。L5269–5273 の定義の $k$ を、fine の $n$ に一斉に置き換える読みである。
- **R7**：$\mathcal O$ の族 $\mathscr H_d(n\sigma^\alpha_1,q_n\sigma)$ は B2 の族（L5265「Take … from B2」、L3010–3026）で、$z$ の B-構造 $\mathfrak S_1$ の上の $\mathfrak H^{\mathscr G(m_1,1_j)}_n(q_n)$ である（$z$ の選別はない）。
- **R8**：Claim 8.2 C.3（L5164「take … from ℜ2」）の $m_5$-片と、B2 で $G(5,\alpha z^n_v)$ を作る $m_5$-片（L2993–2999）は、同じ ℜ2 の分割である。

**原稿の構造上の主張（再証明していない。使う箇所を明記）**
- **S1**（L223–239）：$c\in S_t$ の列 $c^{(a)}$ は狭義減少で $c$ に収束し、$S_{t+1}\cap(c,c_0)$ に含まれる。**R0**（L271–274）：$Q=\bigsqcup_tS_t$。この 2 つで [L-0345] の仮定になる。
- **S2**（Prop 3.3(4)(5)、L989–992、Note D）：
  - 飽和：$w\in g(n,x)\Rightarrow g(n,w)\subset g(n,x)$。
  - 単調：$n'\ge n\Rightarrow g(n',x)\subset g(n,x)$。
  - 各 $n$ で $\{H(n,\cdot)\}$ は $X$ の分割である。
  - 系として、$x\in Y$、$\ell\ge m$ なら $g(\ell,x)\subset g(m,x)\subset G_m=Y$（L3875）。
- **S3**（Claim 6.6(1) L2969、Condition $B^*_1$ L2940、L2562–2567、ℜ2 L2437–2451、Ln cover の定義 L2320）。考える全ての cover $\mathscr G(m_1,k_j)$（$k=1,2,3$）とその B-構造について、次が成り立つ。
  - (a) 片 $H'(m,1_j)$ は $O(m,y_0)$ の分割をなし、各片は $H(m,\cdot)$-セルの和である。
  - (b) トレース $H(m_1,jz)$（$z$ が cover を動く）は互いに素で、片を覆う。
  - (c) レベル $n$ のセルは $H(m_1,jz)$ を分割し、番号 $v$ のセルはレベル $n$ のセルを分割し、ℜ2 の $m_5$-片は番号 $v$ のセルを分割する。
  - (d) cover は $N$ で番号づけられ、$m_5$-片は空でない。
- **S4**（B1 L2980–2990、ℜ1 L2400–2410、Construction 5.1 L2348–2395、Claim 5.8(3) L2370、L3062）。$v\ge v(v^\alpha_5)$ のとき、次が成り立つ。
  - (a) 親（$\mathscr G(v_0,jz^n_v)$ の元の $H$-セル）は番号 $v$ のセルに含まれ、それを覆う。
  - (b) 各親は無限個の $H(v_1,\cdot)$-部分セルを含む。
  - (c) 穴は (D3) のとおりで、各穴はその親に含まれる。
- **S6**（L3897）：$E(\alpha k,\cdot)\cap H_0=\emptyset$。

**R27-P1 の S1〜S7・R0〜R5 と、この草稿で加えた読みの分類**

| 項目 | 分類 | 内容と根拠 |
|---|---|---|
| S1 | 原稿の文言から出る | L223–239 の構成の文言。真偽は確かめていない |
| S2 | 原稿の文言から出る | Prop 3.3(4)(5) の主張。証明は再検証していない（左端が同じ座標の場合は R27 も未確認） |
| S3 | 原稿の文言から出る | Claim 6.6(1)、Condition $B^*_1$、ℜ2 の等式。トレースが互いに素であることは「c.D」の読みを含む。全ての cover に同じ形で課す |
| S4 | 原稿の文言から出る（(a) は読みを含む） | ℜ1・B1・Claim 5.8(3)・L3062。(a) の「親は番号のセルに含まれ、それを覆う」は、L3062（$n=1$ の穴の包含）からの読み |
| S5 | **使わない** | 場合分け（D-L6）は $E$ の穴の族と fine の穴の族の関係を使わない |
| S6 | 原稿の文言から出る | L3897 |
| S7 | **使わない** | (A) は全ての $z\in\mathscr G(m_1,1_j)$ について示すので、full な $z$ の存在に依らない（存在しなければ fine は空虚に偽） |
| R0 | 仮定のまま | 原稿の主張（L271–274）だが、Q-0026 §1 の私的な計算（未検証）によれば選び方によっては成り立たない。D-L1 が [L-0345] を通して使う |
| R1（$\tau_1$/$\tau_2$） | 自分で証明した | D-L6(i) は両方の位相で示す |
| R2（P-seq） | 原稿の文言から出る | L3698・L3717・L3885 の「$p_k\ge p_n\ge\dots\ge p_1>m_5$」と、$E(\alpha k,p_k)=g[p_k,E(\alpha n,p_n)]\cup\cdots$ の形。P-const は (S) のもとでだけ自分で証明した（D-L7）。(D) と P-const の組み合わせは未解決 |
| R3（$\beta,\gamma$） | 自分で証明した／端の読みは仮定 | $\beta(v)<\alpha(v)<\gamma(v)$ の全ての $\beta,\gamma$ で通る。隣がないときの扱い（$0,\infty$）は読み。族を空にする退化した読み（$\gamma(v)=\alpha(v)$ など）では fine は空虚に真になり、(A) は成り立たない |
| R4（$n$、$q_n$、$e$、$s$、$p'_n$） | 自分で証明した | 仕事を全ての $(z,n,q)$ について処理する。$U[\alpha^-bn',p'_ns]$ は「$\subset V$」としてしか使わない |
| R5（仮定側の $U$） | 自分で証明した | L5299 の $g_c(b,y)-E$ の読みでも、L4416 の $g(b',y)-E$ の読みでも $\subset V^0$（D-L6(ii)） |
| (S)/(D) | **使わない** | 第 2 段は両方の読みで同じ証明（D-L3 は $\mathfrak S_k$ を任意の B-構造として扱う） |
| R6 | 仮定のまま（読み） | 定義の字義どおりの置き換え。R6′（$\mathcal O$ は常にレベル 3 の穴）では $n=1,3$ だけ示せた（「行き詰まった箇所」） |
| R7 | 原稿の文言から出る | L5265「from B2」。$E$ の族（Q の選別あり）と読む読み $R7_Q$ は扱えていない |
| R8 | 仮定のまま（読み） | 両方とも「from ℜ2」とだけ書かれている |

---

### D-L1（座標の補題）
- 主張：S1・R0 を仮定する。
  - (a) $x\in X$、$L\ge1$ とし、$B_L(x):=\max_{k\le L}B(x_k)$ とおく（$B$ は [L-0345](1) の数）。$p\ge\max\{L,B_L(x)\}$ かつ $x\in g(p,a)$ ならば、$a_k=x_k$（$k\le L$）である。
  - (b) $r\ne x$ ならば、ある $\ell_1$ があって、全ての $\ell\ge\ell_1$ で $r\notin g(\ell,x)$。
  - (c) $w\in g_c(b,y)$ ならば、ある $\ell_0(w)$ があって、全ての $\ell\ge\ell_0(w)$ で $g(\ell,w)\subset g_c(b,y)$。
- 依存：[L-0345](1)(2)(3)（非形式検証済み。仮定 S1・R0 のもとで適用）、(D1)、(D2)。
- 証明：
  1. (a)：$a\in H(p,i,l)$ とすると、(D1) より $g(p,a)$ の第 $k$ 座標（$k\le p$）は $[a_k,a_k^{(p+i)})$ で、$p+i\ge p\ge B_L(x)$。$L\le p$ なので、全ての $k\le L$ で $x_k\in[a_k,a_k^{(p+i)})$。[L-0345](3) を $x_1,\dots,x_L$、$q=B_L(x)$、$c_k=p+i$ に当てはめると、$a_k=x_k$。
  2. (b)：$r_k\ne x_k$ となる $k$ をとる。$\ell\ge k$ のとき、$g(\ell,x)$ の第 $k$ 座標は $[x_k,x_k^{(\beta_\ell)})$ で、$\beta_\ell\ge\ell$。
     - $r_k<x_k$ なら、どの $\ell\ge k$ でも $r\notin g(\ell,x)$。
     - $r_k>x_k$ なら、$x_k^{(\beta)}\downarrow x_k$（S1）なので、ある $\beta_*$ があって $\beta\ge\beta_*$ で $x_k^{(\beta)}\le r_k$。$\ell_1=\max\{k,\beta_*\}$ とすればよい。
  3. (c)：(D2) の形で $\ell_0:=\max\{K,a_1,\dots,a_K\}$ とする。$\ell\ge\ell_0$、$k\le K$ のとき、$g(\ell,w)$ の第 $k$ 座標は $[w_k,w_k^{(\beta)})$ で、$\beta\ge\ell\ge a_k$。
     - $w_k=s_k$ なら、狭義減少性（S1）により $w_k^{(\beta)}\le s_k^{(a_k)}$。
     - $w_k\in(s_k,s_k^{(a_k)})$ なら、[L-0345](2) により $[w_k,w_k^{(\beta)})\subset(s_k,s_k^{(a_k)})$。
     
     第 $K$ 座標より後には $g_c$ からの制約がない。□

### D-L2（セルの木の、有限座標で決まる近傍）
- 主張：S2・S3・S4 を仮定する。$\mathscr G$ を片 $H'(m,1_j)$ の任意の Ln cover、$\mathfrak S$ をその上の B-構造、$k\ge1$、$q\in N$ とし、$x\in H'(m,1_j)$ とする。このとき次が成り立つ。
  - (a) $x$ が属する $\mathfrak S$ のレベル $k$ の番号つきセルは高々 1 つである。それがあるとき、その番号を $v^{\mathfrak S}_k(x)$ と書く。
  - (b) $x\notin\bigcup\mathfrak H^{\mathscr G}_k(q)$ ならば、ある $L$ があって、最初の $L$ 座標が $x$ と一致する全ての $a$ は $a\notin\bigcup\mathfrak H^{\mathscr G}_k(q)$ を満たす。$\mathfrak H^{\mathscr G}_k(q)$ の任意の部分族についても同じ。
- 依存：(D1)、(D3)、S2、S3、S4。
- 証明：
  1. **$x$ の道**：S3(a) により $x$ は片 $H'(m,1_j)$ にあり、$x$ の $H(m,\cdot)$-セル $H(m,x)$ は片に含まれる（片は $H(m,\cdot)$-セルの和で、セルどうしは互いに素。S2）。
     - S3(b) により、$x\in H(m_1,jz')$ となる $z'$ がちょうど 1 つある。
     - S3(c) により、$x$ を含むレベル $n'$ のセル $H(m_2,jz'_{n'})$ と番号 $v'$ のセル $N_x=H(m_3,jz'^{n'}_{v'})$ が、それぞれちょうど 1 つずつある。
     
     (a) は、レベルのセルどうし、番号のセルどうしが互いに素であることから出る。
  2. **有限座標の近傍**：$D:=H(m,x)\cap g(m_1,z')\cap g(m_2,z'_{n'})\cap g(m_3,z'^{n'}_{v'})\cap Z_x$ とおく。$Z_x$ は次のどちらかである。
     - $v'\ge v(v^\alpha_5)$ のとき、$Z_x=H(v'_1,x)$。
     - $v'<v(v^\alpha_5)$ のとき、$Z_x=g(m_4,\cdot)\cap g(m_5,\cdot)$。これは、$x$ を含む ℜ2 の $m_5$-片を定める元の組である。
     
     どの因子も (D1) の形の集合なので有限決定的で、有限個の共通部分 $D$ も、ある $L$ について $L$-決定的である。$x\in D$。
  3. 最初の $L$ 座標が $x$ と一致する $a$ をとると、$a\in D$ である。$a\in H(m,x)\subset H'(m,1_j)$ と $a\in g(m_1,z')$ から $a\in H(m_1,jz')$。同様に、$a$ はレベル $n'$ のセル、番号 $v'$ のセル $N_x$ にも入る（各セルは $H'(m,1_j)$ と $g$ の共通部分。L2956、L2965）。
  4. $a\in h$ となる穴 $h\in\mathfrak H^{\mathscr G}_k(q)$ があったとする。
     - S4(c) と S4(a)（$v<v(v^\alpha_5)$ なら ℜ2 の片が番号のセルに含まれること）により、$h$ はその番号のセル $N_h$ に含まれる。$a\in N_h\cap N_x$ と S3(c) から $N_h=N_x$。したがって $n'=k$、$v'\ge q$ で、$h$ は $N_x$ の穴である。
     - $v'\ge v(v^\alpha_5)$ のとき、$h$ は $H(v'_1,\cdot)$-セルである（ℜ1 L2353, L2407）。$a\in h\cap H(v'_1,x)$ と S2（分割）から $h=H(v'_1,x)\ni x$。
     - $v'<v(v^\alpha_5)$ のとき、$h$ は ℜ2 の $m_5$-片で、$a$ は $x$ と同じ $m_5$-片に入る（S3(c) の分割）。したがって $h\ni x$。
     
     どちらでも $x\in\bigcup\mathfrak H^{\mathscr G}_k(q)$ となり、仮定に反する。部分族についても同じ議論が通る。□

### D-L3（$E_3(p)$ からの脱出）
- 主張：R2（P-seq）、S1〜S4、R0 を仮定する。$x\in H'(m,1_j)$ かつ $x\notin E_2$ とする。このとき、ある $p_*\ge p_2$ があって、全ての $p\ge p_*$ で $x\notin E_3(p)$ が成り立つ。$E$ のレベル 2・3 の穴の族が乗る B-構造 $\mathfrak S_2,\mathfrak S_3$ は任意でよい。したがって (S) でも (D) でも成り立つ。
- 依存：D-L1(a)、D-L2、S2、(D4)。
- 証明：
  1. $x\notin E_2$ から、$x\notin g[p_2,D_1]$ かつ $x\notin\bigcup\mathscr H_d(2\sigma^\alpha_1,q_2\sigma)$ である（$E_2=g[p_2,D_1]\cup\bigcup\mathscr H_d(2\sigma^\alpha_1,q_2\sigma)$ だから）。
  2. $\mathscr H_d(2\sigma^\alpha_1,q_2\sigma)$ は $\mathfrak H^{\mathscr G(m_1,2_j)}_2(q_2)$（片ごと）の部分族なので、D-L2(b) を片 $H'(m,1_j)$ と $\mathfrak S_2$ に当てはめる。最初の $L$ 座標が $x$ と一致する点は $\bigcup\mathscr H_d(2\sigma^\alpha_1,q_2\sigma)$ に入らない、という $L$ が得られる。
     - ほかの片 $j'\neq j$ の穴は片 $H'(m,1_{j'})$ に含まれる。最初の $L$ 座標（$L\ge$ $H(m,x)$ を決める座標数）が $x$ と一致する点は $H(m,x)\subset H'(m,1_j)$ に入るので、片が互いに素であること（S3(a)）から、これらの穴にも入らない。
  3. $p\ge\max\{p_2,L,B_L(x)\}$ とし、$x\in g[p,E_2]$、すなわち $x\in g(p,a)$、$a\in E_2$ と仮定する。
     - $a\in g[p_2,D_1]$、すなわち $a\in g(p_2,d)$、$d\in D_1$ の場合：S2 により $g(p,a)\subset g(p_2,a)\subset g(p_2,d)$ なので、$x\in g[p_2,D_1]$ となり、1 に反する。
     - そうでない場合は $a\in\bigcup\mathscr H_d(2\sigma^\alpha_1,q_2\sigma)$ である。D-L1(a) で $a$ と $x$ は最初の $L$ 座標が一致するので、2 に反する。
     
     よって $x\notin g[p,E_2]$。
  4. D-L2(a) を $\mathfrak S_3$ に当てはめる。$x$ がレベル 3 の番号つきセルに入らなければ $v_3:=0$、入るならその番号を $v_3$ とする。$H(3\sigma^\alpha_1,q_3\sigma)$ の点は、番号 $\ge q_3=\max\{p,q_2\}\ge p$ のレベル 3 のセルにある（S4(c)、S4(a)）。したがって $p>v_3$ なら $x\notin H(3\sigma^\alpha_1,q_3\sigma)$ である。
  5. $p_*:=\max\{p_2,L,B_L(x),v_3+1\}$ とすると、3 と 4 から、$p\ge p_*$ で $x\notin E_3(p)$。□

### D-L4（指定セル・親・穴・兄弟）
- 主張：S2〜S4 と R3・R7・R8 を仮定する。$z\in\mathscr G(m_1,1_j)$（fine の cover）、$n\ge1$、$v\ge v(v^\alpha_5)$ とし、$v_0=\alpha(m+v)\ge m_5$ とする。指定セルを $C_v:=H(m_5,t^v_{\alpha(v)+1,\alpha(v)})$（$\mathfrak S_1$ のレベル $n$、番号 $v$ のセルの ℜ2 の片）とおく。このとき次が成り立つ。
  - (a) $C_v\neq\emptyset$ で、$v>\max\{e,q_n\}$ ならば $C_v\subset\mathcal R$ である（$\beta(v)<\alpha(v)<\gamma(v)$ を満たす全ての $\beta,\gamma$ について）。
  - (b) 親 $P=H(v_0,u)\subset C_v$ と、その穴 $h_P\in\mathfrak H^{\mathscr G(m_1,1_j)}_n(v)$、点 $x\in h_P$、$r\in P-h_P$ がとれる。
  - (c) $r\notin\bigcup\mathfrak H^{\mathscr G(m_1,1_j)}_n(1)$。とくに、R6・R7 のもとで $r\in\mathcal R-\mathcal O$。また $v\ge q_n$ なら、$x\in\mathcal O$。
  - (d) $x$ と $r$ は最初の $v_0$ 座標が一致し、$p\le v_0$ ならば $r\in g(p,x)$。
- 依存：S2、S3、S4、(D1)、(D3)、R3、R7、R8。
- 証明：
  1. (a)：S3(d) から $C_v\ne\emptyset$。$(a,b)=(\alpha(v)+1,\alpha(v))$ は $\beta(v)<b=\alpha(v)\le\alpha(v)$ と $\alpha(v)<a=\alpha(v)+1\le\gamma(v)$ を満たす（$\gamma(v)>\alpha(v)$ は整数なので $\ge\alpha(v)+1$）。よって (D6) の 1 番目の条件に当てはまり、R8 により $C_v$ は $\mathcal R$ の片である。
  2. (b)：$w\in C_v$ をとる。S4(a) により $w$ を含む親 $P$ があり、S2（分割）により $P=H(v_0,w)$。$P\subset C_v$ を示す。
     - $P\subset g(v_0,w)\subset g(m_5,w)\subset g(m_5,t)$。ここで $t:=t^v_{\alpha(v)+1,\alpha(v)}$ とした。最初の包含は (D1)、2 番目は S2 の単調性（$v_0\ge m_5$）、3 番目は S2 の飽和（$w\in C_v\subset g(m_5,t)$）による。
     - $P$ は番号 $v$ のセル（S4(a)）に含まれ、したがってレベル $n$ のセル $H(m_2,jz_n)$ にも含まれる。
     - よって $P\subset H(m_2,jz_n)\cap g(m_5,t)=C_v$（ℜ2 L2447、R8）。
  3. $P$ の $\Delta$-最初の $H(v_1,\cdot)$-部分セル $h_P$ は、1'th Ln family に属する（ℜ1 L2405–2412、B1）。$(a,b)\in\mathscr H_{d2}$（$b\le\alpha(v)<a$、L2461–2463）なので、$g(m_5,t)\in\mathscr G_d(m_5,\alpha z^n_v)$ で、$h_P\subset P\subset g(m_5,t)\subset G(5,\alpha z^n_v)$。$h_P\ne\emptyset$ かつ $h_P\subset g(v_1,\cdot)$ なので、その $g(v_1,\cdot)$ は $G(5,\alpha z^n_v)$ と交わる。よって $h_P$ は穴である（B2 L3004–3005）。S4(b) により $P$ には $h_P$ 以外の部分セルがあるので、$r\in P-h_P$ がとれる。
  4. (c)：$h\in\mathfrak H^{\mathscr G(m_1,1_j)}_n(1)$ が $r$ を含むとする。
     - D-L2 の 4 と同じ議論で、$h$ は $r$ の番号のセル（レベル $n$、番号 $v$）の穴で、$H(v_1,\cdot)$-セルである。
     - $h\subset P'$（S4(c)）となる親 $P'$ をとる。$P'$ と $P$ は $r$ を含む $H(v_0,\cdot)$-セルなので $P'=P$（S2 の分割）。
     - $P$ の穴は $h_P$ ただ 1 つ（ℜ1 L2407 は親ごとに 1 個）なので $h=h_P\not\ni r$。矛盾。
     
     $r\in C_v\subset\mathcal R$ なので、R6・R7 のもとで $r\in\mathcal R-\mathcal O$。また $v\ge q_n$ のとき $h_P\in\mathscr H_d(n\sigma^\alpha_1,q_n\sigma)$（B2 L3010）かつ $h_P\subset C_v\subset\mathcal R$ なので、「$|$」をどの意味に読んでも $x\in\mathcal O$。
  5. (d)：$x,r\in P=H(v_0,u)$ と (D1) から、最初の $v_0$ 座標が一致する。$r\in H(v_0,x)\subset g(v_0,x)\subset g(p,x)$（(D1) と S2 の単調性）。□

### D-L5（飲み込み）
- 主張：D-L4 の記号で、次が成り立つ。
  - (a) $v_0\ge K$ かつ $x\notin g_c(b,y)$ ならば、$r\notin g_c(b,y)$。
  - (b) $x\in E_2$、$p_2\le p\le v_0$ ならば、$r\in E_3(p)$。
- 依存：D-L4(d)、(D2)、(D4)。
- 証明：
  1. (a)：$g_c(b,y)$ は $K$-決定的（(D2)）で、$r$ と $x$ は最初の $v_0\ge K$ 座標が一致する（D-L4(d)）。
  2. (b)：$r\in g(p,x)\subset g[p,E_2]\subset E_3(p)$（D-L4(d)、(D4)）。□

### D-L6（構成）
- 主張：S1〜S4・S6、R0、R2、R3、R6〜R8 を仮定する。$\alpha\in\mathscr A$、$y\in H_0$、$b>m_5$、$c$（$(g(b,y),m)$ の上の数）、$m_5<p_1\le p_2\le p_3$ を任意に固定する。下の手続きで作る $V$ は次を満たす。
  - (i) $V$ は $\tau_1$ でも $\tau_2$ でも開で、$y\in V$。
  - (ii) $U[\{\alpha\}b'3',p_3y]\subset V\subset U(\alpha b2,p_2y)\subset g_c(b,y)$。$b'$ は下で選ぶ。
  - (iii) 各 $j$、各 $z\in\mathscr G(m_1,1_j)$、各 $n\ge1$、各 $q\in N$ について、番号 $v>q$ の指定セル $C_v$ の中に、「$r\in\mathcal R-\mathcal O$ で $r\notin V$ となる点」か「$x\in\mathcal O$ で $x\in V$ となる点」がある（$\mathcal R,\mathcal O$ は $(z,n)$ と、$\max\{e,q_n\}\le q$ を満たす任意の $e,q_n$ についてのもの）。
- 依存：D-L1〜D-L5、(D4)、(D5)、S6。
- **構成**：
  - $V^0:=(Y\cap g_c(b,y))-E_3(p_3)$ とおく。
  - 仕事の集合 $T=\{(j,z,n,q):j\in N,\ z\in\mathscr G(m_1,1_j),\ n\ge1,\ q\in N\}$ は可算である（S3(d)）。これを $t_1,t_2,\dots$ と並べる。
  - 各段 $s$ で、有限集合 $R_s$（除外点）、$\Pi_s$（使った $p$ の値）、$\Upsilon_s$（使った番号 $v$）を持つ。初めは $R_1=\Upsilon_1=\emptyset$、$\Pi_1=\{p_3\}$ とする。
  
  $t_s=(j,z,n,q)$ を次のように処理する。
  1. 番号 $v_s$ を、次の 3 条件を満たすようにとる：$v_s>q$；$v_s>\max\Upsilon_s$；$v_s\ge v(v^\alpha_5)$ かつ $v_0^{(s)}:=\alpha(m+v_s)\ge\max(\Pi_s\cup\{p_2,m_5,K\})$。$\alpha(m+v)\to\infty$ なのでとれる。D-L4 で $P_s,h_s,x_s\in h_s,r_s\in P_s-h_s$ をとり、$\Upsilon_{s+1}=\Upsilon_s\cup\{v_s\}$ とする。
  2. **ケース 1**（$x_s\notin g_c(b,y)$）と **ケース 3**（$x_s\in g_c(b,y)\cap E_2$）では、$R_{s+1}=R_s\cup\{r_s\}$、$\Pi_{s+1}=\Pi_s$ として次の段へ進む。
  3. **ケース 2**（$x_s\in g_c(b,y)-E_2$）では次のようにする。
     - D-L3 の $p_*(x_s)$ を使い、$p^s:=\max(\{p_*(x_s)\}\cup\Pi_s)$ とする。
     - $\ell_s>m_5$ を、$\ell_s\ge\ell_0(x_s)$（D-L1(c)）、かつ全ての $r\in R_s$ について $r\notin g(\ell_s,x_s)$ となるようにとる（D-L1(b)。$x_s\notin R_s$ は下の 1 で示す）。
     - $W_s:=g(\ell_s,x_s)-E_3(p^s)$、$\Pi_{s+1}=\Pi_s\cup\{p^s\}$、$R_{s+1}=R_s$ とする。
  
  最後に $V:=V^0\cup\bigcup_{s\in\text{ケース 2}}W_s$ とおく。
- **証明**：
  1. **点の区別**：各段の点 $x_s,r_s$ は、$\mathfrak S_1$ のセル $(j,z,n,v_s)$ にある。段が違えば、$(j,z,n)$ が違うか $v_s$ が違う（$\Upsilon$ による）ので、セルは互いに素である（S3）。したがって、ケース 2 の段 $s$ の $x_s$ は $R_s$ のどの点とも異なり、$\ell_s$ がとれる。
  2. **(i) 開性**：
     - $\tau_1$：$g(\ell,w)$ と $E_3(\cdot)$ は開かつ閉（Def A1, B1）。$W_s$ は開。$V^0=\bigcup_{w\in V^0}(g(\ell_0(w),w)-E_3(p_3))$ も開（D-L1(c)）。
     - $\tau_2$：$x_s\notin E_3(p^s)$（D-L3）、$\ell_s>m_5$、$p^s>m_5$ なので、$W_s=U(\alpha\ell_s3,p^sx_s)\in\mathscr U$。$w\in V^0$ なら、$\ell\ge\max\{\ell_0(w),m_5+1\}$ で $U(\alpha\ell3,p_3w)=g(\ell,w)-E_3(p_3)\subset V^0$。
     - $g(\ell,w)\subset Y$ は S2 による。
     - $y\in g_c(b,y)$（(D2) の各区間は $y$ の座標を含む）で、$y\notin E_3(p_3)$（S6）なので、$y\in V^0\subset V$。
  3. **(ii)**：$b':=\max\{b,\ell_0(y),m_5+1\}$ とする。D-L1(c) により $g(b',y)\subset g_c(b,y)$ なので、$U(\alpha b'3,p_3y)=g(b',y)-E_3(p_3)\subset V^0$。L5299 の読み（$U=g_c(b,y)-E_3(p_3)$）では $U=V^0$。$E_2\subset E_3(p)$（(D4)）なので $V^0,W_s\subset g_c(b,y)-E_2=U(\alpha b2,p_2y)$（L5248）。$W_s\subset g_c$ は $\ell_s\ge\ell_0(x_s)$ による。
  4. **除外点は $V$ に入らない**：$r=r_s$（ケース 1 または 3 の段 $s$）とする。
     - ケース 1：D-L5(a)（$v^{(s)}_0\ge K$）により $r\notin g_c(b,y)\supset V$。
     - ケース 3：$p\in\Pi_s$ はどれも $p_2\le p\le v^{(s)}_0$ を満たすので、D-L5(b) により全ての $p\in\Pi_s$ で $r\in E_3(p)$。とくに $r\notin V^0$（$p_3\in\Pi_s$）で、$t<s$ の $W_t$ にも入らない（$p^t\in\Pi_s$）。$t>s$ の $W_t$ には、$\ell_t$ のとり方（$r\in R_t$）により入らない。
  5. **ケース 2 の点は $V$ に入る**：D-L3 により $x_s\notin E_3(p^s)$ なので、$x_s\in W_s\subset V$。
  6. **(iii)**：$(j,z,n,q)$ を与え、$\max\{e,q_n\}\le q$ とする。それを処理した段 $s$ では $v_s>q$ なので、D-L4(a)(c) により $C_{v_s}\subset\mathcal R$、$r_s\in\mathcal R-\mathcal O$、$x_s\in\mathcal O$。ケース 1 と 3 では 4 により $r_s\notin V$、ケース 2 では 5 により $x_s\in V$。ケース 1〜3 で全ての場合を尽くしている（$x_s\notin g_c$／$x_s\in g_c\cap E_2$／$x_s\in g_c-E_2$）。□

### D-L7（P-const の読み。(S) のもとで）
- 主張：$E(\alpha3,p)=g[p,E(\alpha2,p)]\cup H(3\sigma^\alpha_1,\max\{p,q_2(p)\}\sigma)$ と読み（P-const）、(S) を仮定する。このとき、次の置き換えで D-L6 の結論が成り立つ。
  - 仮定側の $U$：$U[\{\alpha,\alpha\}b'(2,3)',(p_2,p_3)y]=g(b',y)-(E_2\cup E(\alpha3,p_3))$。
  - $V^0$：$(Y\cap g_c)-(E_2\cup E(\alpha3,p_3))$。
  - $W_s$：$g(\ell_s,x_s)-(E_2\cup E(\alpha3,p^s))$。
- 依存：D-L1〜D-L6 の各段、S2、(S)。
- 証明（変わる段だけ）：
  1. 脱出：$p\ge p_2$ なら $E(\alpha2,p)\subset E_2$ である。$g[p,D_1]\subset g[p_2,D_1]$（S2）と、穴の族の閾値の単調性 $\mathscr H_d(2\sigma,q_2(p)\sigma)\subset\mathscr H_d(2\sigma,q_2(p_2)\sigma)$（B2 の定義で $v\ge p$ の和）から出る。よって $E(\alpha3,p)\subset g[p,E_2]\cup H(3\sigma,\cdot)$ となり、D-L3 がそのまま通る。
  2. ケース 3 の除外点：
     - $x_s\in g[p_2,D_1]$ なら、D-L4(d) と S2 により $r_s\in g(p_2,d)\subset E_2$。
     - そうでなければ、$x_s$ は $E$ のレベル 2 の穴 $h$ に入る。(S) では $h$ は $\mathfrak S_1$ の穴なので、D-L2 の 4 の議論により、$h$ は $x_s$ の番号のセル $(j,z,n,v_s)$ の穴である。よって $n=2$ で、$h$ の番号は $v_s$。
     - D-L6 の段 1 の条件に「$v_s>\max(\Pi_s\cup\{q_1\})$」を加える（$v_s$ はいくらでも大きくとれるので可能）。すると、全ての $p\in\Pi_s$ で $h\in\mathscr H_d(2\sigma,q_2(p)\sigma)$ となり、$x_s\in E(\alpha2,p)$。したがって $r_s\in g(p,x_s)\subset E(\alpha3,p)$。
     
     残りは D-L6 と同じである。□
- 注意：(D) と P-const を組み合わせた場合、2 の最後の段（$h$ の番号を $v_s$ で制御すること）が通らず、示せていない。

## 目標の証明（または反例）

**定理（条件付き反例）**：S1〜S4・S6 と、読み R0・R2(P-seq)・R3・R6・R7・R8 を仮定する。このとき、D-L6 の $V$ は $k=3$、$\alpha^-=\{\alpha\}$ で Prop 8.3 の仮定を満たし、fine でない。この結論は、cover の読み (S) と (D) のどちらでも成り立つ。P-const の読みでは、(S) のもとで成り立つ（D-L7）。

証明：
1. 仮定：D-L6 (i)(ii)。$V$ は $y$ の $\tau$-開近傍なので、「全ての開近傍」からなる近傍基 $\mathscr V_y$ の元である。
2. fine の証人 $n\le3$（実際には任意の $n\ge1$）と full な $g(m_1,z)\in\mathscr G^*(m_1,1_j)\subset\mathscr G(m_1,1_j)$ があったとする。$q:=\max\{e,q_n\}$ とおく（$e,q_n$ は $V$ によらない有限の数。R4）。D-L6(iii) を $(j,z,n,q)$ に当てはめると、次のどちらかが起こる。
   - $r\in\mathcal R-\mathcal O$ で $r\notin V$ となる点がある。このとき $\mathcal R-\mathcal O\not\subset V$ なので、$\mathcal R-\mathcal O\subset U[\alpha^-bn',p'_ns]\subset V$ は成り立たない。
   - $x\in\mathcal O\cap V$ となる点がある。このとき $\mathcal O\cap\mathrm{Cl}_\tau V\ne\emptyset$。
   
   どちらでも fine の条件が破れる。□

**$z$ の属する cover の明記**：fine の $z$ は $\mathscr G(m_1,1_j)$（B3.2 L3083–3086 の cover。fine の文 L5277 の $\mathscr G^*(m_1,1_j)$ はその部分族）に属する。$\mathcal R$ と $\mathcal O$ は、この $z$ の B-構造 $\mathfrak S_1$ から作られる（R7・R8）。$E_2$、$E_3(p)$ の穴の族は、cover $\mathscr G(m_1,2_j)$、$\mathscr G(m_1,3_j)$ の上の構造 $\mathfrak S_2$、$\mathfrak S_3$ から作られる。(S) なら $\mathfrak S_2=\mathfrak S_3=\mathfrak S_1$、(D) なら別の構造でもよい。証明の中で $\mathfrak S_2,\mathfrak S_3$ を使うのは D-L3 だけで、そこでは $\mathfrak S_2,\mathfrak S_3$ を任意の B-構造として扱っている。D-L5 と D-L6 は、$E_2$ が $g[p_2,D_1]\cup(\text{穴})$ の形であることと $E_2\subset E_3(p)$ しか使わない。

**第 1 段の結論（行番号つき）**
- **(D) を許す文言**：L3734「Let $\mathscr G(m_1,k_1)$ be a Ln cover of $H'(m,1_1)$」、L3761「Let $\mathscr G(m_1,k_j)$ be a Ln cover of $H'(m,1_j)$」。新しい添字 $k_j$ が付き、B（L2949）の cover と同じだとは書かれていない。
- **「Let … be a Ln cover」が、既にとった cover を呼び戻す定型句として使われている箇所**：
  - L4683–4686：「Let $\mathscr G(m_1,k_j)$ be a Ln cover of $H'(m,1_j)$. From Q2 of Construction 6.1, take $H^*(m,k_j)$ … $\mathscr G^*(m_1,k_j)$」。L4799–4803 も同じ形で、「from Q2 in Section 6」と明記している。
  - L5074–5076 と Fact B**(1)（L5083）：「Let $\mathscr G(m_1,1_j)$ be an Ln cover」で作った $\mathscr G^*(m_1,y1_j)$ が、B3.2 の $\mathscr G^*(m_1,1_j)$ に含まれると主張している。
  - L3070、L3083、L3311 も同じ定型句である。
- **(S) を要する推論**：
  - L3739–3741：$z\in\mathscr G^*(m_1,k_1)$ について「$H(m_1,1z)\cap E(\alpha n,p_n)\subset\bigcup_{i\le n}H(m_2,1z_i)$ since $\bigcup\mathscr H(i\sigma^\alpha_1,1z,p\sigma)\subset H(m_2,1z_i)$」。下のレベルの穴の族が、同じ $z$ の族であることを使っている。
  - L5101–5102：「$E[\alpha^-k',p'_k]\cap H(m_1,z)\subset\bigcup_{i\le n}H(m_2,jz_i)$ by 2 of Fact B**」。$z$ はレベル 1 の cover の元。
  - L5195–5196、L5219–5220：$z$ の B2 の穴が $E(\delta k,p_k)$ の穴の族に入ることを使っている。
  - L3743–3745：「Take … from B2」。B2 は B の cover の上で定義されている。
- **判定**：文言は (S) か (D) かを明示していない。ただし定型句の使い方と、原稿自身が挙げる根拠で推論が通るかの両方から、(S) が原稿の意図と読める（確信度 0.8）。(D) を文法上除くことはできないので、ブリーフィングの指示どおり両方の読みで第 2 段を行った。結果は上の定理のとおりで、第 2 段はこの区別に依らない。
- 付随する小問：L3788–3789 の「$H(m,k_j)=H'(m,k_j)-D(\alpha k,p_k)$. Then $H(m,k_j)=H'(m,1_j)-\cdots$」から、$H'(m,k_j)=H'(m,1_j)$、すなわち添字 $k_j$ と $1_j$ は同じ片を指す（文言から出る）。

**位置づけ**：
- 上の定理から言えるのは、列挙した読みと前提のもとで、Prop 8.3 が $k=3$ で成り立たず、Prop 9.2・9.5 の証明（全ての $\alpha$ で $V_\alpha$ が fine であることを使う段、L5917–5968）はこの段で切れる、ということだけである。
- $\mathscr V_y$ を別に選べば全ての $\alpha$ で fine な $V_\alpha$ がとれる可能性は、調べていない。したがって、Prop 9.5 の結論が偽だとは主張しない。
- [L-0281](1) によれば、非 $M_1$ 性は単一 CP 開近傍基を持たない点が 1 つあれば従う。この結果は $y$ がそのような点かどうか（[L-0280]）を決めないし、$(Y,\tau)$ が $M_3$ かどうかも調べていない。
- R27-P1 の判定 issue 3 に関連して：$V$ が Prop 8.3 の証明の Case 1 と Case 2（L5376–5582）のどちらに入るかは決めていない。どちらに入っても、そのケースの結論（ある $n$ で fine）はこの $V$ について偽である。

## 行き詰まった箇所（あれば）
- **R6′（$\mathcal O$ を常にレベル $k=3$ の穴にとる読み）での $n=2$**。この読みで $n\neq3$ のときは、$\mathcal O\cap(\text{レベル }n\text{ のセル})=\emptyset$ となる（S3、S4(c)）。そのため fine は「$\mathcal R\subset V$」だけを要求する。
  - $n=1$：$x\in h_P\subset g(v_1,\cdot)\in\mathscr G_d(1\sigma,jz,p_D\sigma)$（$v\ge p_D$、B3.2 L3087–3093）なので、$x\in D_1\subset E_2$ で $x\notin V$。$D_1$ が固定した $p_D$ についての族であるという読みのもとで、これで済む。
  - $n=3$：上の定理と同じ。
  - $n=2$：ケース 2（$x\in g_c-E_2$）では $x$ と $r$ がどちらも $V$ に入りうるので、破れを示せなかった。必要な主張は「各 $z$ と各 $q$ について、$z$ のレベル 2、番号 $>q$ のセルの中に、$E_2$ の点か $g_c(b,y)$ の外の点か $E_3(p)$（$p\le v_0$ の全て）の点がある」。(S) のもとで $z\in\mathscr G^*(m_1,2_j)$ なら、Q2 により $z$ のレベル 2 の穴は $E_2$ に入るので成り立つ。選別に落ちた $z$ と (D) の場合は分からない。
- **読み $R7_Q$**：上の自己点検 3 の理由で、選別に落ちた $z$ でのケース 2 が残る。
- **(D) と P-const の組み合わせ**：D-L7 の 2 の段。
- R27 から引き継いだ未解決点（親 $P$ に $\mathscr H_{-1}$ の兄弟があるか、全ての元が fine でない近傍基があるか）は扱っていない。

## 探索の記録（短く）
- R27 の構成（$n=2$ の兄弟の飲み込みは S5 経由、$n\ge3$ はケース A/B/C）から出発した。$n=2$ の議論は「$x$ が $E_2$ の穴に入る」ことを S5 から得ていたが、それをケース 3（$x\in E_2$ なら、理由を問わず $r\in g[p,E_2]$）に吸収した。これで S5 と、$E$ の穴と fine の穴の対応（(S)/(D) の問題）が不要になった。$n=1$ も同じ場合分けで済む。
- 脱出の補題（R27 の D-L7）は、「$x$ はレベル 2 のセルにない」ことを使っていたため、(D) では通らない可能性があった。$E$ の穴の族を「有限座標で決まる入れ子の分割の、選ばれた葉の和」としてだけ扱う D-L2 に置き換えて、cover によらない形にした。
- $W_s=g(\ell,x)-E_2$（脱出なし）で済ませ、$g(\ell,x)$ を $x$ の番号のセルに閉じ込めて除外点を守る案を考えたが、捨てた。$g(\ell,x)$ は区間の箱で、最初の $m$ 座標が一点の $H$-セルには含まれないからである。
- 計算実験はしていない（無限の対象で、有限の模型が原稿の定義を再現しないため）。

## 形式化メモ
- D-L1 は [L-0345] の系で、`Set.Ico`、狭義減少列の収束（`Filter.Tendsto`）、有限集合の最大値で書ける。
- D-L2 の「$L$-決定的」は、`∀ a, (∀ k < L, a k = x k) → (a ∈ A ↔ x ∈ A)` の形の述語で書ける。D-L2(b) は、分割の木を抽象化した構造（各段が有限決定的な集合の互いに素な族で、葉の一部が選ばれる）についての一般補題にすると軽い。
- 原稿の対象（Ln cover、$\Delta$-順、ℜ1、ℜ2）をそのまま Lean に移すのは重い。S2〜S4 を公理的な仮定とする抽象版として D-L4〜D-L6 を述べるのが現実的である。帰納的な構成は `Nat.rec` と `Encodable`（仕事の集合の可算性）で、$\tau_2$ は `TopologicalSpace.generateFrom` で書ける。
