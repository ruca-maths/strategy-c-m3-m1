# 草稿 R62-P2

## 結果の分類
完全な証明（標的 T-P2 を**肯定**で決着：$Z_{cw}$ は $M_1$ 空間である）。

主定理については何も決まらない。「この 1 つの空間は反例でない」ことだけが分かる。

## 目標（明示形）と SPEC との関係

**目標。** ZFC で、次を示す。標的文の空間 $Z_{cw}$（台集合 $\{(f,A): f\in C_{cw},\ A\subseteq\mathbb N,\ \forall n\in A\ f(d_n)\in\mathbb Q\}$、位相は条件 (i)(ii)(iii)）は $M_3$ 空間（SPEC §2.6）であり、かつ $M_1$ 空間（SPEC §2.4）である。$D$ の単射な番号づけ $(d_n)$ は任意に固定したものとし、結論はどの番号づけでも成り立つ。

**SPEC との関係。** 途中の例である。肯定命題 $(P)$ の 1 つの空間での確認にあたり、$(P)$ も $(\neg P)$ も導かない。

**「最初に確かめること」の結果。** 誤りは見つからなかった。

| 項目 | 結果 |
|---|---|
| (1) 位相の整合 | 正しい（D-L1） |
| (2) $M_3$ 性 | 正しい（D-L2、D-L3） |
| (3) $Y_0$ の閉コピー、WAP でない | 正しい（D-L4） |
| (4) $C_{cw}$ の閉コピー | 正しい（D-L4） |
| (5) 積への埋め込み | **不明**（証明では使わない） |
| (6) 局所閉な $M_1$ 部分空間の被覆 | 結論から自明に「ある」（$Z_{cw}$ 自身 1 個で覆われる）。証明では使わない |

## 概略（5〜10行）

1. $Z_{cw}$ は $C_{cw}\times Y_0^{\mathbb N}$ の部分空間で、$M_3$ である。よって [L-0281](1) より、全ての点が単一の CP 開近傍基を持つことを示せばよい。
2. $Z_{cw}$ の点 $(g,A)$ では、$n\in A$ の値 $g(d_n)\in\mathbb Q$ が固定される。そこで $C_{cw}$ の側の CP 族に、「閉包の点 $g$ へ、有限個の有理数値 $g(d)$ を**保ったまま**近づける」という強い条件 (S) を課す。(S) があれば、疎集合 $N_n$ は閉包の計算に影響せず、$Z_{cw}$ の CP 近傍基が得られる（D-L9）。
3. (S) を満たす近傍基を、$C_{cw}$ の任意の点 $f_0$（定数でなくてよい）で作る。上側の条件には [L-0268]・[L-0596] の状態つきの族を、符号つきの差 $u_f=f-f_0$ について使う。下側の条件は、単調性から $D$ の有限個の点での条件だけで足りる（D-L8 の手順 3）。
4. [X-0233] の障害は、閾値の選び方で避ける。相異なる閾値 $\sigma,\sigma'$ の差が、可算集合 $\{f_0(x)-f_0(y):x,y\in D\}$ に入らないようにとる。すると、$D$ の点で $f$ の**同じ値** $v$ に、「上げる」と「下げる」の要求が同時にかかることはない。さらに $f_0(d)+\sigma\notin\mathbb Q$ ととれば、固定すべき有理数値とも衝突しない。
5. よって近似を $g=\varphi\circ f+c\mathbf 1_V$（$\varphi$ は恒等写像に近い狭義増加の折れ線、$V$ は上に閉じた clopen 集合）の形でとれ、単調性は自動的に保たれる（D-L5、D-L7）。

## 補題と証明

**共通の記号。** $\mathbb N=\{0,1,\dots\}$、$\mathbb P=\mathbb N^{\mathbb N}$、$E=C_k(\mathbb P,\mathbb R)$、$C:=C_{cw}$。$B(f;K,\varepsilon)$ は標的文の通りで、$K$ がコンパクト集合、$\varepsilon>0$ を動くとき $f$ の基本開近傍系になる [L-0047](2)。とくに点の評価 $f\mapsto f(x)$ は連続である。$|s|$、$[s]$、$x|_n$、$K_b$ は [L-0039] の通り。$s\subseteq t$ は「$s$ は $t$ の始切片（等号を含む）」。$z_s:=s^\frown0^\omega$、$D=\{z_s:s\in\mathbb N^{<\mathbb N}\}$（標的文の $D$ と同じ集合）、$D_s:=D\cap[s]$。$\mathbb B$ は非減少な $b\in\mathbb N^{\mathbb N}$ の全体、$T_b:=\{s:\forall i<|s|,\ s(i)\le b(i)\}$。$\mathcal N$ は標的文の通り（$\mathbb R$ での閉包が内点を持たない $N\subseteq\mathbb Q$ の全体）。$\mathcal N$ は部分集合と有限和で閉じ、$\emptyset$ と全ての $\{q\}$（$q\in\mathbb Q$）を含む [L-0530](0)（$X=\mathbb R$、$D=\mathbb Q$）。

次を繰り返し使う。
- (a) $T_b$ は始切片で閉じる。$s\in T_b\Rightarrow z_s\in K_b$。$x\in K_b\Rightarrow\forall n\ x|_n\in T_b$。
- (b) $K_b$ はコンパクトで、全てのコンパクト集合はある $K_a$ に含まれる [L-0039](3)。$b(i):=\max_{j\le i}a(j)$ とすれば $b\in\mathbb B$、$K_a\subseteq K_b$。
- (c) $D_s$ は可算無限で $[s]$ で稠密である。$t\supseteq s$ なら $z_t\in[t]\subseteq[s]$ であり、円筒は開基をなす [L-0039](1)。$k\in\mathbb N$ に対する $z_{s^\frown k}$ は互いに異なるので無限である。

### D-L1（位相の整合）
- **主張:** 標的文の (i)(ii)(iii) で決まる集合は、$Z:=Z_{cw}$ のある位相の基本開近傍系である。$\iota(f,A):=(f,(y_n)_n)$、$y_n=(f(d_n),1)$（$n\in A$）、$(f(d_n),0)$（$n\notin A$）は、この位相で $Z$ から $C\times Y_0^{\mathbb N}$ への埋め込みである。
- **依存:** [L-0530]、[L-0047]
- **証明:**
 1. $n\in A$ なら $f(d_n)\in\mathbb Q$ なので $\iota$ は定義され、$f$ と $A=\{n:y_n\in\mathbb Q\times\{1\}\}$ が復元できるので単射である。$Z$ に $\iota$ による引き戻しの位相を入れる。
 2. $Y_0$ の点 $(q,1)$ は孤立点で、$(x,0)$ の基本近傍は $W(U,N)=(U\times\{0\})\cup(((U\cap\mathbb Q)\setminus N)\times\{1\})$ である。よって引き戻しの位相での $(f,A)$ の基本近傍は、コンパクト集合 $K$、$\varepsilon>0$、有限集合 $F$、$n\in F\setminus A$ に対する開集合 $U_n\ni f(d_n)$ と $N_n\in\mathcal N$ で決まる、次を満たす $(g,A')$ の全体である。$g\in B(f;K,\varepsilon)$。$n\in F\cap A$ なら $n\in A'$ かつ $g(d_n)=f(d_n)$。$n\in F\setminus A$ なら $g(d_n)\in U_n$、かつ（$n\notin A'$ または $g(d_n)\notin N_n$）。
 3. 条件 $g(d_n)\in U_n$（有限個の $n$）は、$K$ に $d_n$ を加え $\varepsilon$ を小さくすれば (i) から従う。逆に $U_n=\mathbb R$ とすれば標的文の集合が得られる。よって 2 の系と標的文の系は互いに細分しあう。標的文の集合は 2 の系の特別な場合（$U_n=\mathbb R$）なので、$B(f;K,\varepsilon)$ が開、$\{(q,1)\}$ と $W(\mathbb R,N)$ が $Y_0$ で開であることから、開集合である。∎

### D-L2（可算積の $M_3$ 性）
- **主張:** $X_0,X_1,\dots$ が $M_3$ 空間なら、$X:=\prod_jX_j$ は $M_3$ 空間である。
- **依存:** [L-0453]、[L-0146]、[L-0107]、[L-0127]
- **証明:**
 1. ある $X_j$ が空なら $X=\emptyset$ で自明。以下どれも空でないとする。各 $X_j$ は [L-0146] より $T_3$ なので、$X$ は $T_3$ である [標準: $T_1$ 空間の積は $T_1$、正則空間の積は正則]。
 2. $k\in\mathbb N$ に対し $P_k:=X_0\times\dots\times X_k$ とおく。[L-0453] を $k$ 回使うと $P_k$ は $M_3$ である（$k=0$ は仮定そのもの）。[L-0146] と [L-0107](1) より、$P_k$ は閉集合の $\sigma$-CP 準基 $\bigcup_n\mathcal Q_{k,n}$ を持つ。$\pi_k:X\to P_k$ を射影とする。
 3. $\mathcal R_{k,n}:=\{\pi_k^{-1}(Q):Q\in\mathcal Q_{k,n}\}$ とおく。閉集合の族が CP であることは、任意の部分族の和が閉であることと同じである。$\bigcup\pi_k^{-1}(Q)=\pi_k^{-1}(\bigcup Q)$ と $\pi_k$ の連続性より、$\mathcal R_{k,n}$ は閉集合の CP 族である。
 4. $x\in O$、$O$ は $X$ の開集合とする。積位相の定義から、$k$ と $P_k$ の開集合 $G$ で $x\in\pi_k^{-1}(G)\subseteq O$ となるものがある。$\pi_k(x)\in\operatorname{int}Q\subseteq Q\subseteq G$ となる $Q\in\bigcup_n\mathcal Q_{k,n}$ をとると、$x\in\pi_k^{-1}(\operatorname{int}Q)\subseteq\pi_k^{-1}(Q)\subseteq O$ で、$\pi_k^{-1}(\operatorname{int}Q)$ は開である。
 5. よって可算個の族 $\mathcal R_{k,n}$ の和は $\sigma$-CP 準基で、$X$ は $M_2$。[L-0127](1) より $M_3$ である。∎

### D-L3（$Z_{cw}$ は $M_3$）
- **主張:** $Z_{cw}$ は $M_3$ 空間である。
- **依存:** [D-L1]、[D-L2]、[L-0047]、[L-0531]、[L-0005]
- **証明:** $E$ は [L-0047](2) より $M_3$、$C$ はその部分空間なので [L-0005] より $M_3$。$Y_0$ は [L-0531](1) より $M_3$。[D-L2] を $X_0=C$、$X_{j+1}=Y_0$ に使うと $C\times Y_0^{\mathbb N}$ は $M_3$。[D-L1] と [L-0005] より $Z_{cw}$ は $M_3$ である。∎

### D-L4（確認事項 (3)(4)。主結果の証明には使わない）
- **主張:** (1) $H_1:=\{(c\mathbf 1,A):c\in\mathbb R,A\subseteq\{0\}\}$（$A\ne\emptyset$ なら $c\in\mathbb Q$）は $Z_{cw}$ の閉集合で、$Y_0$ と同相である。よって $Z_{cw}$ は WAP でなく、$E$ のどの部分空間とも同相でない。(2) $H_2:=\{(f,\emptyset):f\in C\}$ は $Z_{cw}$ の閉集合で $C$ と同相であり、$C$ は $M_1$ である。
- **依存:** [D-L1]、[L-0531]、[L-0652]
- **証明:**
 1. $H_1$ は閉：$(f,A)\notin H_1$ とする。$f$ が定数でなければ $f(x)\ne f(y)$ となる $x,y$ があり、条件 $g(x)\ne g(y)$ は $(f,A)$ の開近傍を定め、$H_1$ と交わらない。$f$ が定数なら $n\in A$、$n\ge1$ があり、$F=\{n\}$ の近傍の元 $(g,A')$ は $n\in A'$ を満たすので $H_1$ に属さない。
 2. 全単射 $H_1\to Y_0$ を $(c\mathbf 1,\emptyset)\mapsto(c,0)$、$(c\mathbf 1,\{0\})\mapsto(c,1)$ で定める。$(c\mathbf 1,\{0\})$ は、$F=\{0\}$ の近傍が $H_1$ でこの 1 点だけになるので孤立点である。$(c\mathbf 1,\emptyset)$ の基本近傍（$K\neq\emptyset$、$0\in F$ としてよい）と $H_1$ の共通部分は、$|c'-c|<\varepsilon$ である $(c'\mathbf 1,\emptyset)$ の全体と、さらに $c'\in\mathbb Q\setminus N_0$ である $(c'\mathbf 1,\{0\})$ の全体の和で、$W((c-\varepsilon,c+\varepsilon),N_0)$ に対応する（$n\in F$、$n\ge1$ では $n\notin A'$ なので (iii) は自動的に成り立つ）。よって同相である。
 3. WAP は閉部分空間に遺伝する。$H$ が閉、$S\subseteq H$ が $H$ で閉でなければ全体でも閉でなく、全体の WAP で得た $q\in\operatorname{cl}S\setminus S$ と $T\subseteq S$ は、$H$ が閉なので $H$ でも条件を満たす。$Y_0$ は WAP でない [L-0531](3) ので、$Z_{cw}$ も WAP でない。$E$ の部分空間は全て WAP である [L-0652](2) から、$Z_{cw}$ はそのどれとも同相でない。
 4. $H_2$ は閉：$n\in A$ なら $F=\{n\}$ の近傍は $H_2$ と交わらない。$(f,\emptyset)$ の基本近傍と $H_2$ の共通部分は $\{(g,\emptyset):g\in B(f;K,\varepsilon)\cap C\}$ なので、$(f,\emptyset)\mapsto f$ は同相である。$C$ は [L-0652](3) より $M_1$ である。∎

---

**D-L5〜D-L8 の設定。** $f_0\in C$ と $n\in\mathbb N$ を固定する。$f\in C$ に対し $u_f:=f-f_0$（連続。単調とは限らない）、$\Theta:=2^{-n}$ とおく。
$$R:=\{f_0(x)-f_0(y):x,y\in D\},\qquad S:=\{r-f_0(x):r\in\mathbb Q,\ x\in D\}$$
はともに可算で、$R=-R$ である。実数 $\delta,\lambda,\theta_k,\eta_k$（$k\in\mathbb N$）を
$$0<\delta<\Theta,\quad \Theta<\lambda<2\Theta,\quad 0<\theta_0<\eta_0<\theta_1<\eta_1<\cdots<\Theta,\quad \theta_k\to\Theta$$
と、$\Sigma:=\{-\delta,\lambda\}\cup\{\theta_k,\eta_k:k\in\mathbb N\}$ についての次の 2 条件を満たすようにとる。
- (T1) 相異なる $\sigma,\sigma'\in\Sigma$ に対し $\sigma-\sigma'\notin R$。
- (T2) $\Sigma\cap S=\emptyset$。

これは可能である。$-\delta,\lambda,\theta_0,\eta_0,\theta_1,\dots$ の順に 1 つずつ選ぶ。各段で、空でない開区間（$\theta_k$ は $(\max\{\eta_{k-1},(1-2^{-k})\Theta\},\Theta)$、ただし $\theta_0$ は $(0,\Theta)$、$\eta_k$ は $(\theta_k,\Theta)$）から、可算集合 $S\cup\bigcup\{\sigma'+R:\sigma'\text{ は既に選んだ値}\}$ を除いた残りは空でない。$R=-R$ なので順序によらず (T1) が成り立つ。

$-\delta,\lambda$ を「上げる閾値」、$\theta_k,\eta_k$ を「下げる閾値」と呼ぶ。

### D-L5（値の微調整）
- **主張:** $f\in C$、$Q,P\subseteq D$ を有限集合、$f(P)\subseteq\mathbb Q$、$\Sigma_0\subseteq\Sigma$ を有限集合、$\varepsilon>0$ とする。狭義増加な連続関数 $\varphi:\mathbb R\to\mathbb R$ で次を満たすものがある。
 - (1) 全ての $t$ で $|\varphi(t)-t|<\varepsilon$。
 - (2) $r\in f(P)$ なら $\varphi(r)=r$。
 - (3) $q\in Q$、$\sigma\in\Sigma_0$ が下げる閾値で $u_f(q)\le\sigma$ なら、$\varphi(f(q))-f_0(q)<\sigma$。
 - (4) $q\in Q$、$\sigma\in\Sigma_0$ が上げる閾値で $u_f(q)\ge\sigma$ なら、$\varphi(f(q))-f_0(q)>\sigma$。
- **依存:** 設定の (T1)(T2)
- **証明:**
 1. $T:=\{f(q):q\in Q,\ u_f(q)\in\Sigma_0\}$ とおく。$v\in T$、$v=f(q)=f(q')$、$u_f(q)=\sigma\in\Sigma_0$、$u_f(q')=\sigma'\in\Sigma_0$ なら、$\sigma-\sigma'=f_0(q')-f_0(q)\in R$ なので、(T1) より $\sigma=\sigma'$。よって $v$ だけで決まる閾値 $\sigma(v)$ がある。
 2. $T\cap\mathbb Q=\emptyset$。$v=f(q)\in\mathbb Q$ なら $\sigma(v)=v-f_0(q)\in S$ となり (T2) に反する。とくに $T\cap f(P)=\emptyset$。
 3. $T\cup f(P)=\emptyset$ なら $\varphi:=\mathrm{id}$ とする。そうでなければ、$T\cup f(P)\cup\{\min(T\cup f(P))-1,\ \max(T\cup f(P))+1\}$ を節点とする。$\gamma>0$ を隣り合う節点の間隔の最小値とし、$0<\rho<\min\{\varepsilon,\gamma/4\}$ をとる。$\rho$ は、さらに全ての $q\in Q$、$\sigma\in\Sigma_0$ で $u_f(q)\neq\sigma$ なら $\rho<|u_f(q)-\sigma|$ となるようにとる（条件は有限個）。
 4. $\varphi$ を、節点 $v\in T$ で、$\sigma(v)$ が下げる閾値なら $v-\rho$、上げる閾値なら $v+\rho$、その他の節点では値を変えず、節点の間は 1 次補間、両端の外側では恒等写像とする。隣り合う節点の値の差は $\gamma-2\rho>0$ 以上なので狭義増加である。$\varphi(t)-t$ も折れ線で、節点での絶対値が $\rho$ 以下なので、$|\varphi(t)-t|\le\rho<\varepsilon$。(1)(2) が成り立つ。
 5. (3)：$u_f(q)=\sigma$ なら $v:=f(q)\in T$ で、1 より $\sigma(v)=\sigma$ は下げる閾値だから、$\varphi(v)-f_0(q)=\sigma-\rho<\sigma$。$u_f(q)<\sigma$ なら $\varphi(f(q))-f_0(q)\le u_f(q)+\rho<\sigma$。(4) は不等号と $\rho$ の符号を逆にして同じ計算による。$T\cup f(P)=\emptyset$ のときは $u_f(q)\in\Sigma_0$ となる $q\in Q$ がないので、仮定の不等号は狭義で、$\varphi=\mathrm{id}$ が条件を満たす。∎

（[X-0233] との関係：そこでの衝突は、$x\le y$、$f(x)=f(y)$ で、$f_0(x)+3=f_0(y)+2$ となる 2 つの境界値 $3,2$ から生じる。$3-2=1=f_0(y)-f_0(x)\in R$ なので、(T1) が禁じる組にあたる。）

**族の定義。** 各 $s$ について単射な番号づけ $D_s=\{y^s_0,y^s_1,\dots\}$ を固定する。
$$L^k_s:=\{f\in C:\exists m\ (u_f(y^s_m)>\lambda\ \land\ \forall i<m\ u_f(y^s_i)<\eta_k)\},$$
$$N^k_s:=\{f\in C:\exists m\ (u_f(y^s_m)>\eta_k\ \land\ \forall i\le m\ u_f(y^s_i)<\lambda)\}.$$
$\kappa_f$：$\kappa_f(\langle\rangle)=0$。$f\in L^{\kappa_f(s)}_s$ なら $\kappa_f(s^\frown j)=\kappa_f(s)+1$、そうでなければ $\kappa_f(s^\frown j)=\kappa_f(s)$。
$\bar\kappa_f$：$\bar\kappa_f(\langle\rangle)=0$。$f\notin N^{\bar\kappa_f(s)}_s$ なら $\bar\kappa_f(s^\frown j)=\bar\kappa_f(s)+1$、そうでなければ $\bar\kappa_f(s^\frown j)=\bar\kappa_f(s)$。
$\mathrm{Bad}(f):=\{s:u_f(z_s)>\theta_{\bar\kappa_f(s)}\}$。
$b\in\mathbb B$ に対し、$W_b$ を次の 2 条件を満たす $f\in C$ の全体とする。
- (W1) $\forall s\in T_b$、$u_f(z_s)<\theta_{\kappa_f(s)}$。
- (W2) $\forall x\in K_b$、$\exists m$、$u_f(x)<\theta_{\kappa_f(x|_m)}$。

$\Lambda:=\{f\in C:\forall i\le n,\ u_f(d_i)>-\delta\}$、$\mathbb B_n:=\{b\in\mathbb B:d_0,\dots,d_n\in K_b\}$、$\mathcal U_n:=\{W_b\cap\Lambda:b\in\mathbb B_n\}$ とする。

次の 3 つを使う。
- (F1) $L^k_s,N^k_s$ は $C$ の開集合である（点の評価の連続性。有限個の狭義不等式で決まる集合の可算和）。
- (F2) $L^k_s\cap N^k_s=\emptyset$。$L$ の証人を $m$、$N$ の証人を $m'$ とする。$m'<m$ なら $y^s_{m'}$ で $u_f<\eta_k$ かつ $u_f>\eta_k$。$m\le m'$ なら $y^s_m$ で $u_f>\lambda$ かつ $u_f<\lambda$。どちらも矛盾する。
- (F3) $k\le k'$ なら $L^k_s\subseteq L^{k'}_s$、$N^{k'}_s\subseteq N^k_s$。$s\subseteq t$ なら $\kappa_f(s)\le\kappa_f(t)$、$\bar\kappa_f(s)\le\bar\kappa_f(t)$。

### D-L6（開性、分離、悪い節の集積）
- **主張:**
 - (1) $W_b$（$b\in\mathbb B$）は $C$ の開集合で、$f_0\in W_b$、かつ $f\in W_b$ なら $K_b$ 上で $u_f<\Theta$。
 - (2) $f\in C$、$s\in\mathrm{Bad}(f)$ に対し、$b$ によらない $f$ の開近傍 $V_s$ で、$s\in T_b$ である全ての $b\in\mathbb B$ に対し $V_s\cap W_b=\emptyset$ となるものがある。
 - (3) $x\in\mathbb P$ が全ての $m$ で $x|_m\notin\mathrm{Bad}(f)$ を満たすなら、(D1) ある $m$ で $u_f(x)<\theta_{\bar\kappa_f(x|_m)}$、(D2) ある $m$ があって、$x|_m\subseteq s$ である全ての $s$ は $\mathrm{Bad}(f)$ に属さない。
- **依存:** [L-0039]（証明の型は [L-0268]、[L-0596] と同じだが、$u_f$ が単調でないので書き直す）
- **証明:**
 1. ((1) の包含) $u_{f_0}=0<\theta_0\le\theta_k$ なので $f_0\in W_b$（(W2) は $m=0$）。(W2) と $\theta_k<\Theta$ より後半が出る。
 2. ((1) の開性) $f\in W_b$ とする。各 $x\in K_b$ に (W2) の $m$ を $n_x$ とし、$k_x:=\kappa_f(x|_{n_x})$ とおく。$u_f$ の連続性から、$m_x\ge n_x$ と $\delta_x>0$ で、$[x|_{m_x}]$ 上 $u_f<\theta_{k_x}-\delta_x$ となるものがある。$K_b$ は空でないコンパクト集合なので、有限個の $t_1,\dots,t_p\in T_b$（$t_i=x_i|_{m_{x_i}}$）と $\delta_0>0$ で、$K_b\subseteq\bigcup_i[t_i]$、かつ (F3) より $[t_i]$ 上 $u_f<\theta_{\kappa_f(t_i)}-\delta_0$ となるものがある。$H:=\{s:\exists i\ s\subseteq t_i\}\subseteq T_b$ は有限で、始切片で閉じる。
 3. $O$ を、次を満たす $g\in C$ の全体とする。(a′) $s\in H$、$f\in L^{\kappa_f(s)}_s$ なら $g\in L^{\kappa_f(s)}_s$。(b′) $s\in H$ なら $u_g(z_s)<\theta_{\kappa_f(s)}$。(c′) $g\in B(f;K_b,\delta_0)$。(F1) と $H$ の有限性、$f$ の (W1) より、$O$ は $f$ の開近傍である。
 4. $g\in O$、$s\in H$ なら $\kappa_g(s)\ge\kappa_f(s)$。$|s|$ の帰納法による。空列では両辺 0。$s^\frown j\in H$ とする。$f\in L^{\kappa_f(s)}_s$ なら $g\in L^{\kappa_f(s)}_s\subseteq L^{\kappa_g(s)}_s$ で、$\kappa_g(s^\frown j)=\kappa_g(s)+1\ge\kappa_f(s^\frown j)$。そうでなければ $\kappa_g(s^\frown j)\ge\kappa_g(s)\ge\kappa_f(s)=\kappa_f(s^\frown j)$。
 5. $g\in O$ の (W1)：$s\in H$ なら (b′) と 4 による。$s\in T_b\setminus H$ なら、$z_s\in K_b$ はある $[t_i]$ に入る。$s$ と $t_i$ はともに $z_s$ の始切片なので比較可能で、$s\notin H$ より $t_i\subsetneq s$。よって $u_g(z_s)<u_f(z_s)+\delta_0<\theta_{\kappa_f(t_i)}\le\theta_{\kappa_g(t_i)}\le\theta_{\kappa_g(s)}$。(W2)：$x\in K_b\cap[t_i]$ なら $u_g(x)<u_f(x)+\delta_0<\theta_{\kappa_f(t_i)}\le\theta_{\kappa_g(x|_{|t_i|})}$。よって $O\subseteq W_b$ で、(1) が示された。
 6. ((2)) $s_i:=s|_i$、$k_i:=\bar\kappa_f(s_i)$（$0\le i\le|s|$）とし、
 $$V_s:=\{g\in C:u_g(z_s)>\theta_{k_{|s|}}\}\cap\bigcap\{N^{k_i}_{s_i}:i<|s|,\ f\in N^{k_i}_{s_i}\}$$
 とおく。$b$ によらない $f$ の開近傍である。$g\in V_s$ なら全ての $i\le|s|$ で $\kappa_g(s_i)\le k_i$：$i=0$ は両辺 0。$f\notin N^{k_i}_{s_i}$ なら $k_{i+1}=k_i+1\ge\kappa_g(s_i)+1\ge\kappa_g(s_{i+1})$。$f\in N^{k_i}_{s_i}$ なら $k_{i+1}=k_i$ で、$g\in N^{k_i}_{s_i}\subseteq N^{\kappa_g(s_i)}_{s_i}$、(F2) より $g\notin L^{\kappa_g(s_i)}_{s_i}$、よって $\kappa_g(s_{i+1})=\kappa_g(s_i)\le k_{i+1}$。
 7. したがって $g\in V_s$ なら $u_g(z_s)>\theta_{k_{|s|}}\ge\theta_{\kappa_g(s)}$。$s\in T_b$ なら (W1) が破れ、$g\notin W_b$。(2) が示された。
 8. ((3)) $k_m:=\bar\kappa_f(x|_m)$ は非減少である。全ての $m$ で $u_f(z_{x|_m})\le\theta_{k_m}<\Theta$ で、$z_{x|_m}\to x$ なので $u_f(x)\le\Theta<\lambda$。よって $[x|_{m_0}]$ 上 $u_f<\lambda$ となる $m_0$ がある。
 9. $(k_m)$ は非有界である。有界なら、ある $m_1,k$ があって $m\ge m_1$ で $k_m=k$。このとき $m\ge m_1$ で $f\in N^k_{x|_m}$ なので、$[x|_m]$ に $u_f>\eta_k$ となる点があり、$m\to\infty$ として $u_f(x)\ge\eta_k$。一方 $u_f(z_{x|_m})\le\theta_k$ より $u_f(x)\le\theta_k<\eta_k$。矛盾する。
 10. 9 より、ある $m\ge m_0$ で $f\notin N^{k_m}_{x|_m}$。$[x|_m]$ 上 $u_f<\lambda$ なので、$u_f(y)>\eta_{k_m}$ となる $y\in D_{x|_m}$ があれば $f\in N^{k_m}_{x|_m}$ となって矛盾する。よって $D_{x|_m}$ 上 $u_f\le\eta_{k_m}$ で、稠密性より $u_f(x)\le\eta_{k_m}<\Theta$。
 11. 9、10 と $\theta_k\to\Theta$ より、ある $m'$ で $u_f(x)<\theta_{k_{m'}}$。(D1)。連続性から $m\ge m'$ で、$[x|_m]$ 上 $u_f<\theta_{k_{m'}}$ となるものがある。$x|_m\subseteq s$ なら $z_s\in[x|_m]$ なので $u_f(z_s)<\theta_{k_{m'}}\le\theta_{\bar\kappa_f(s)}$。(D2)。∎

### D-L7（有理数値を保つ接近）
- **主張:** $b\in\mathbb B$、$f\in C$ が、$T_b\cap\mathrm{Bad}(f)=\emptyset$ と、全ての $i\le n$ で $u_f(d_i)\ge-\delta$ を満たすとする。このとき、$f(P)\subseteq\mathbb Q$ である全ての有限集合 $P\subseteq D$ に対し、$f\in\operatorname{cl}_C\{g\in W_b\cap\Lambda:g|_P=f|_P\}$。
- **依存:** [D-L5]、[D-L6]、[L-0039]
- **証明:** $P$、コンパクト集合 $M_0$、$\varepsilon>0$ を任意にとる。$g\in W_b\cap\Lambda$ で、$g|_P=f|_P$、$M_0$ 上 $|g-f|<\varepsilon$ となるものを作る。
 1. 各 $x\in K_b$ では全ての $m$ で $x|_m\in T_b$、よって $x|_m\notin\mathrm{Bad}(f)$。(D1)、連続性、(F3)、$K_b$ のコンパクト性より、有限個の $t_1,\dots,t_p\in T_b$ で、$K_b\subseteq\bigcup_i[t_i]$ かつ $[t_i]$ 上 $u_f<\theta_{\bar\kappa_f(t_i)}$ となるものがある。$K_b\cap[t_i]$ は空でない（$z_{t_i}$ を含む）コンパクト集合なので、$\delta'\in(0,\varepsilon]$ を、全ての $i$ で $K_b\cap[t_i]$ 上 $u_f<\theta_{\bar\kappa_f(t_i)}-\delta'$ となるようにとる。$H:=\{s:\exists i\ s\subseteq t_i\}\subseteq T_b$（有限、始切片で閉）、$j_s:=\bar\kappa_f(s)$、$H_1:=\{s\in H:f\notin N^{j_s}_s\}$ とおく。
 2. $s\in H_1$ は次のどちらか一方を満たす。(α) $u_f(y^s_i)\ge\lambda$ となる $i$ がある。最小のものを $n_s$ とする。(β) 全ての $i$ で $u_f(y^s_i)<\lambda$。(α) では $i<n_s$ で $u_f(y^s_i)\le\eta_{j_s}$、(β) では全ての $i$ で $u_f(y^s_i)\le\eta_{j_s}$ である。$u_f(y^s_r)>\eta_{j_s}$ となる $r$（(α) では $r<n_s$）があれば、$i\le r$ で $u_f(y^s_i)<\lambda$ だから、$r$ が $f\in N^{j_s}_s$ の証人になって矛盾する。
 3. $M':=M_0\cup K_b\cup P\cup\{d_0,\dots,d_n\}\cup\{y^s_i:s\in H_1\text{ は }(\alpha),\ i\le n_s\}$ はコンパクトなので、$M'\subseteq K_c$ となる $c\in\mathbb N^{\mathbb N}$ をとる。$m$ を、(β) の全ての $s\in H_1$ で $|s|\le m$ となる自然数とし、$V:=\{x\in\mathbb P:x(m)>c(m)\}$ とする。$V$ は clopen で、$x\in V$、$x\le y$ なら $y\in V$。$V\cap M'=\emptyset$。よって $\mathbf 1_V\in C$ である。
 4. (β) の $s$ では $D_s\cap V\ne\emptyset$（$z_s$ の $m$ 番目の座標を $c(m)+1$ に替えた点は、$m\ge|s|$ より $[s]$ に属し、$D$ と $V$ にも属する）。$n_s:=\min\{i:y^s_i\in V\}$ とおく。
 5. $Q:=\{z_s:s\in H\}\cup\{y^s_i:s\in H_1,\ i\le n_s\}\cup\{d_0,\dots,d_n\}$、$\Sigma_0:=\{-\delta,\lambda\}\cup\{\theta_{j_s},\eta_{j_s}:s\in H\}$ はともに有限である。[D-L5] を $(f,Q,P,\Sigma_0,\delta')$ に使って $\varphi$ を得る。実数 $a>0$ を、(β) の全ての $s\in H_1$ で $\varphi(f(y^s_{n_s}))+a-f_0(y^s_{n_s})>\lambda$ となるようにとり（条件は有限個）、
 $$g:=\varphi\circ f+a\mathbf 1_V$$
 とおく。$\varphi$ は連続で増加、$f\in C$、$a>0$、$\mathbf 1_V\in C$ なので $g\in C$。$V$ の外、とくに $M'$ 上では $g=\varphi\circ f$ である。
 6. $M_0\subseteq M'$ 上で $|g-f|<\delta'\le\varepsilon$。$P\subseteq M'$ と [D-L5](2) より $g|_P=f|_P$。$i\le n$ では $d_i\in M'\cap Q$、$u_f(d_i)\ge-\delta$ なので、[D-L5](4) より $u_g(d_i)>-\delta$。よって $g\in\Lambda$。
 7. $s\in H_1$ なら $g\in L^{j_s}_s$。$n_s$ が証人になる。(α)：$i\le n_s$ で $y^s_i\in M'$。$i<n_s$ では $u_f(y^s_i)\le\eta_{j_s}$ と [D-L5](3) より $u_g(y^s_i)<\eta_{j_s}$。$u_f(y^s_{n_s})\ge\lambda$ と [D-L5](4) より $u_g(y^s_{n_s})>\lambda$。(β)：$i<n_s$ では $y^s_i\notin V$ なので、2 と [D-L5](3) より $u_g(y^s_i)<\eta_{j_s}$。$a$ の選び方より $u_g(y^s_{n_s})>\lambda$。
 8. $s\in H$ なら $\kappa_g(s)\ge j_s$。$|s|$ の帰納法による。空列では両辺 0。$s^\frown j\in H$ とする（$s\in H$ である）。$s\in H_1$ なら 7 と (F3) より $g\in L^{\kappa_g(s)}_s$ で、$\kappa_g(s^\frown j)=\kappa_g(s)+1\ge j_s+1=\bar\kappa_f(s^\frown j)$。$s\notin H_1$ なら $\bar\kappa_f(s^\frown j)=j_s\le\kappa_g(s)\le\kappa_g(s^\frown j)$。
 9. $g$ の (W1)：$s\in H$ なら、$s\in T_b$ より $s\notin\mathrm{Bad}(f)$、すなわち $u_f(z_s)\le\theta_{j_s}$。$z_s\in K_b\cap Q$ なので [D-L5](3) と 8 より $u_g(z_s)<\theta_{j_s}\le\theta_{\kappa_g(s)}$。$s\in T_b\setminus H$ なら、D-L6 の手順 5 と同じ理由（$z_s\in K_b$ がある $[t_i]$ に入り、$s$ と $t_i$ はともに $z_s$ の始切片で $s\notin H$）で $t_i\subsetneq s$ であり、$u_g(z_s)<u_f(z_s)+\delta'<\theta_{\bar\kappa_f(t_i)}\le\theta_{\kappa_g(t_i)}\le\theta_{\kappa_g(s)}$。
 10. $g$ の (W2)：$x\in K_b\cap[t_i]$ なら $u_g(x)<u_f(x)+\delta'<\theta_{\bar\kappa_f(t_i)}\le\theta_{\kappa_g(t_i)}$ で、$t_i=x|_{|t_i|}$。よって $g\in W_b\cap\Lambda$。∎

### D-L8（$C_{cw}$ の各点での、有理数値を保つ CP 族）
- **主張:** 任意の $f_0\in C$ に対し、$C$ の開集合の族の列 $(\mathcal U_n)_{n\in\mathbb N}$ で次を満たすものがある。$G_n:=\{f\in C:\forall i\le n,\ |f(d_i)-f_0(d_i)|<2^{-n}\}$ とおく。
 - (U1) $U\in\mathcal U_n$ なら $f_0\in U\subseteq G_n$。$G_{n+1}\subseteq G_n$ で、$\bigcap_n\operatorname{cl}_CG_n=\{f_0\}$。
 - (U2) $f_0$ の任意の近傍 $O$ に対し、ある $n_*$ があり、全ての $n\ge n_*$ で $U\subseteq O$ となる $U\in\mathcal U_n$ がある。
 - (S) $\mathcal U'\subseteq\mathcal U_n$、$f\in\operatorname{cl}_C\bigcup\mathcal U'$ なら、ある $U\in\mathcal U'$ が存在して、$f(P)\subseteq\mathbb Q$ である**全ての**有限集合 $P\subseteq D$ に対し $f\in\operatorname{cl}_C\{g\in U:g|_P=f|_P\}$。（$U$ は $P$ によらない。$P=\emptyset$ とすると $\mathcal U_n$ が CP であることが出る。）
- **依存:** [D-L6]、[D-L7]、[L-0267]、[L-0039]
- **証明:** $\mathcal U_n$ を「族の定義」のものとする（$n$ ごとに閾値などを選ぶ）。
 1. 各元は D-L6(1) と $\Lambda$ の定義（有限個の狭義不等式）より開である。
 2. (U1)：$f_0\in W_b$、$u_{f_0}=0>-\delta$ より $f_0\in W_b\cap\Lambda$。$f\in W_b\cap\Lambda$、$b\in\mathbb B_n$、$i\le n$ なら、$d_i\in K_b$ より $-2^{-n}<-\delta<u_f(d_i)<\Theta=2^{-n}$。$G_n$ の減少性は定義から。$\operatorname{cl}G_n\subseteq\{f:\forall i\le n\ |u_f(d_i)|\le2^{-n}\}$ なので、$f\in\bigcap_n\operatorname{cl}G_n$ は $D$ 上で $f_0$ に等しく、$D$ の稠密性から $f=f_0$。
 3. (U2)：$B(f_0;K,\varepsilon)\cap C\subseteq O$、$K\subseteq K_a$、$a\in\mathbb B$ とする。$f_0$ の連続性と $K_a$ のコンパクト性より、有限個の $t_1,\dots,t_p\in T_a$ で、$K_a\subseteq\bigcup_j[t_j]$、かつ $[t_j]$ 上の $f_0$ の値の差が $\varepsilon/2$ 未満であるものがある。$n_*$ を、全ての $z_{t_j}$ が $\{d_0,\dots,d_{n_*}\}$ に入り、$2^{-n_*}<\varepsilon/2$ となるようにとる。$n\ge n_*$ とし、$b\in\mathbb B$ を $K_a\cup\{d_0,\dots,d_n\}\subseteq K_b$ ととる（共通の記号 (b)）。$f\in W_b\cap\Lambda$、$x\in K$ とし、$x\in[t_j]$ とする。$x\in K_b$ より $f(x)<f_0(x)+2^{-n}<f_0(x)+\varepsilon$。また $z_{t_j}\le x$ なので、$f$ の単調性と $f\in\Lambda$ より $f(x)\ge f(z_{t_j})>f_0(z_{t_j})-\delta>f_0(z_{t_j})-\varepsilon/2>f_0(x)-\varepsilon$。よって $W_b\cap\Lambda\subseteq O$。
 4. (S)：$\mathcal U'\subseteq\mathcal U_n$ とし、各 $U\in\mathcal U'$ に $U=W_b\cap\Lambda$ となる $b\in\mathbb B_n$ を 1 つ選んで、その全体を $\mathbb B'$ とする。$f\in C$ について (S) の結論を満たす $U\in\mathcal U'$ がないとし、$f\notin\operatorname{cl}_C\bigcup\mathcal U'$ を示す。
  - ある $i\le n$ で $u_f(d_i)<-\delta$ のとき。$\{g\in C:u_g(d_i)<-\delta\}$ は $f$ の開近傍で、$\Lambda$ と交わらない。
  - 全ての $i\le n$ で $u_f(d_i)\ge-\delta$ のとき。D-L7 の対偶より、全ての $b\in\mathbb B'$ で $T_b\cap\mathrm{Bad}(f)\ne\emptyset$。$A:=\mathrm{Bad}(f)$ は [L-0267] の条件 (∗) を満たす。実際、全ての $m$ で $x|_m\notin A$ なら、(D2) よりある $m$ で $\{s\in A:x|_m\subseteq s\}=\emptyset$ となり、無限集合でない。[L-0267]（$b$ は $\mathbb B$ の元なので使える）より、有限集合 $A_0\subseteq A$ で、全ての $b\in\mathbb B'$ に対し $T_b\cap A_0\neq\emptyset$ となるものがある。D-L6(2) の $V_s$ について、$V:=\bigcap_{s\in A_0}V_s$（$A_0=\emptyset$ なら $C$）は $f$ の開近傍で、全ての $W_b$（$b\in\mathbb B'$）と交わらない。∎

### D-L9（$Z_{cw}$ の CP 近傍基への移行）
- **主張:** $Z_{cw}$ の全ての点は、開集合からなる単一の CP 近傍基を持つ。すなわち $C_{CP}(Z_{cw})=Z_{cw}$。
- **依存:** [D-L1]、[D-L8]
- **証明:** $p=(f_0,A_0)\in Z:=Z_{cw}$ を固定し、$f_0$ に対する D-L8 の $\mathcal U_n$、$G_n$ をとる。$i\in\mathbb N$ に対し、$f_0(d_i)\in\mathbb Q$ なら $e_i:=\{f_0(d_i)\}$、そうでなければ $e_i:=\emptyset$ とおく。$n\in\mathbb N$、$U\in\mathcal U_n$、$N=(N_i)_{i<n,\,i\notin A_0}$（$N_i\in\mathcal N$、$e_i\subseteq N_i$）に対し、$V(n,U,N)$ を、次を満たす $(g,A)\in Z$ の全体とする。
 - (V1) $g\in U$。
 - (V2) $i<n$、$i\in A_0$ なら、$i\in A$ かつ $g(d_i)=f_0(d_i)$。
 - (V3) $i<n$、$i\notin A_0$ なら、$i\notin A$ または $g(d_i)\notin N_i$。

 $\mathcal V_n$ をこれらの全体、$\mathcal V:=\bigcup_n\mathcal V_n$ とする。

 1. （開性、$p$ を含むこと）D-L1 の埋め込みで、(V1) は $C$ の開集合、(V2) は $Y_0$ の孤立点 $(f_0(d_i),1)$、(V3) は開集合 $W(\mathbb R,N_i)$ の引き戻しなので、$V(n,U,N)$ は開である。$f_0\in U$ と、$i\notin A_0$ で (V3) が成り立つことから $p\in V(n,U,N)$。
 2. （近傍基）$p$ の基本近傍 $(K,\varepsilon,F,(N'_i)_{i\in F\setminus A_0})$ に対し、(U2) より、$n>\max F$（$F=\emptyset$ なら任意の $n$）と $U\in\mathcal U_n$ を、$U\subseteq B(f_0;K,\varepsilon)$ となるようにとる。$i<n$、$i\notin A_0$ に対し、$i\in F$ なら $N_i:=N'_i\cup e_i$、$i\notin F$ なら $N_i:=e_i$ とする（$\mathcal N$ に属する）。$V(n,U,N)$ はこの近傍に含まれる。
 3. （各 $\mathcal V_n$ は CP）$\mathcal S\subseteq\mathcal V_n$、$(g,A)\in\operatorname{cl}_Z\bigcup\mathcal S$ とし、各 $v\in\mathcal S$ に表示 $v=V(n,U_v,N_v)$ を 1 つ選ぶ。$(g,A)\in\operatorname{cl}_Zv$ となる $v\in\mathcal S$ を見つければよい（逆の包含は常に成り立つ）。$I:=\{i<n:i\in A\}$ とおく。
  - 3a. $i<n$、$i\in A_0$ なら、$i\in I$ かつ $g(d_i)=f_0(d_i)$。$i\notin A$ とすると、$F=\{i\}$、$N'_i=\{f_0(d_i)\}$ の $(g,A)$ の近傍（$i\in A_0$ より $f_0(d_i)\in\mathbb Q$）が $\bigcup\mathcal S$ の元 $(h,B)$ を含む。(V2) より $i\in B$、$h(d_i)=f_0(d_i)$ で、近傍の条件 (iii) に反する。よって $i\in A$ で、$F=\{i\}$ の近傍にある $\bigcup\mathcal S$ の元 $(h,B)$ をとると $g(d_i)=h(d_i)=f_0(d_i)$。
  - 3b. $\mathcal S':=\{v\in\mathcal S:\text{全ての }i\in I\setminus A_0\text{ で }g(d_i)\notin (N_v)_i\}$ とおくと、$g\in\operatorname{cl}_C\bigcup_{v\in\mathcal S'}U_v$。実際、任意のコンパクト集合 $K$ と $\varepsilon>0$ に対し、$F=\{0,\dots,n-1\}$、$N'_i=\emptyset$ の $(g,A)$ の近傍は、ある $v\in\mathcal S$ の元 $(h,B)$ を含む。$i\in I\setminus A_0$ では $i\in B$、$h(d_i)=g(d_i)$ なので、(V3) より $g(d_i)\notin(N_v)_i$。よって $v\in\mathcal S'$ で、$h\in U_v\cap B(g;K,\varepsilon)$。
  - 3c. (S) を $\{U_v:v\in\mathcal S'\}\subseteq\mathcal U_n$ に使うと、ある $v\in\mathcal S'$ があって、$g(P)\subseteq\mathbb Q$ である全ての有限集合 $P\subseteq D$ に対し $g\in\operatorname{cl}_C\{h\in U_v:h|_P=g|_P\}$。
  - 3d. $(g,A)\in\operatorname{cl}_Zv$。$(g,A)$ の基本近傍 $(K,\varepsilon,F,(N'_i)_{i\in F\setminus A})$ を任意にとる。$F$ を大きくし、新しい $i\notin A$ で $N'_i:=\emptyset$ とすれば近傍は小さくなるので、$\{0,\dots,n-1\}\subseteq F$ としてよい。$P:=\{d_i:i\in F\cap A\}$ は有限で、$g(P)\subseteq\mathbb Q$。3c より、$h\in U_v\cap B(g;K,\varepsilon)$ で $h|_P=g|_P$ となるものがある。$B:=F\cap A$ とおく。$i\in B$ で $h(d_i)=g(d_i)\in\mathbb Q$ なので $(h,B)\in Z$。
   - $(h,B)$ は近傍に属する：(ii) は $B$ と $P$ の定義から。(iii) は $i\in F\setminus A$ で $i\notin B$ だから。
   - $(h,B)\in v$：(V1) は $h\in U_v$。(V2) は、$i<n$、$i\in A_0$ なら 3a より $i\in A\cap F=B$、$h(d_i)=g(d_i)=f_0(d_i)$。(V3) は、$i<n$、$i\notin A_0$ で $i\in B$ なら $i\in I\setminus A_0$ で、$v\in\mathcal S'$ より $h(d_i)=g(d_i)\notin(N_v)_i$。
 4. （$p$ 以外の点では、十分大きい $n$ の族は離れている）$(g,A)\in Z\setminus\{p\}$ に対し、$(g,A)$ の開近傍 $O$ と $m$ で、全ての $n\ge m$、$v\in\mathcal V_n$ に対し $O\cap v=\emptyset$ となるものがある。次の 3 つの場合で尽くされる。
  - $g\ne f_0$：(U1) より $g\notin\operatorname{cl}_CG_m$ となる $m$ がある。$O:=\{(h,B)\in Z:h\notin\operatorname{cl}_CG_m\}$ とする。$n\ge m$ なら $v$ の元の第 1 成分は $G_n\subseteq G_m$ に入る。
  - $g=f_0$ で、ある $i\in A\setminus A_0$ がある：$f_0(d_i)=g(d_i)\in\mathbb Q$ なので $e_i=\{f_0(d_i)\}$。$O$ を $F=\{i\}$ の近傍（元 $(h,B)$ は $i\in B$、$h(d_i)=f_0(d_i)$ を満たす）、$m:=i+1$ とする。$n\ge m$ なら $f_0(d_i)\in e_i\subseteq N_i$ なので、(V3) より $v$ と交わらない。
  - $g=f_0$ で、ある $i\in A_0\setminus A$ がある：$O$ を $F=\{i\}$、$N'_i=\{f_0(d_i)\}$ の近傍、$m:=i+1$ とする。$n\ge m$ なら、$v$ の元 $(h,B)$ は (V2) より $i\in B$、$h(d_i)=f_0(d_i)$ を満たすので、$O$ に属さない。
 5. （$\mathcal V$ は CP）$\mathcal S\subseteq\mathcal V$、$(g,A)\in\operatorname{cl}_Z\bigcup\mathcal S$ とする。$\mathcal S\neq\emptyset$ である。$(g,A)=p$ なら全ての $v\in\mathcal S$ が $(g,A)$ を含む。そうでなければ、4 の $O,m$ より $(g,A)\in\operatorname{cl}_Z\bigcup_{n<m}\bigcup(\mathcal S\cap\mathcal V_n)$。閉包は有限和と交換するので、ある $n<m$ で $(g,A)\in\operatorname{cl}_Z\bigcup(\mathcal S\cap\mathcal V_n)$ となり、3 よりある $v\in\mathcal S$ で $(g,A)\in\operatorname{cl}_Zv$。∎

## 目標の証明（または反例）

**定理。** $Z_{cw}$ は $M_1$ 空間である。
1. $Z_{cw}$ は $M_3$ 空間である [D-L3]。これで [L-0281](1) の仮定が満たされる。
2. $C_{CP}(Z_{cw})=Z_{cw}$ である [D-L9]。$C_{CP}$ の定義は [L-0188] のものと同じである。
3. [L-0281](1) より、$M_3$ 空間では $M_1$ であることと $C_{CP}=$ 全体は同値なので、$Z_{cw}$ は $M_1$ である。∎

**途中で決まったこと。**
- (M1)：**肯定**。$(f_0,\emptyset)\in C_{CP}(Z_{cw})$（D-L9 の特別な場合）。$C_{cw}$ の非定数の点での具体的な CP 開近傍基 $\bigcup_n\mathcal U_n$ も、D-L8 から得られる（CP 性は、(S) の $P=\emptyset$ の場合と (U1) から、D-L9 の手順 5 と同じ論法で出る）。
- (M2)：$Z_n$ の $\sigma$-CP 開基で $\operatorname{cl}(r_n^{-1}(U))=r_n^{-1}(\operatorname{cl}U)$ となるものの存在は、そのままの形では示していない。標的はこれを経由せずに決まった。
- (M3)：(6) は自明に「ある」。(5) の埋め込みは不明のまま残る。

## 行き詰まった箇所（あれば）

標的については、なし。次は決めていない。
- (5)：$C_{cw}$ は、距離化可能な閉集合の可算和である空間の高々可算積に埋め込めるか。
- 一般化についての注意（主張ではない）：この証明が $Z_{cw}$ の構造から使うのは、固定される値の集合 $\mathbb Q$ が可算であること、$\mathcal N$ が $\mathbb Q$ の部分集合の族で、有限和で閉じ $\emptyset$ と 1 点集合を含むこと、座標が $D$ の点であることだけに見える。「可算な値の集合に固定する」型の変種は、同じ方法で $M_1$ になる見込みが高い。値の固定が可算集合に限られない変種（たとえば $f(d_n)$ が非可算集合の値をとるときも固定する空間）では (T2) が選べず、この方法は使えない。

## 探索の記録（短く）

- [L-0432]（WAP ⇒ $M_1$）の経路：$Z_{cw}$ は WAP でない（D-L4）ので使えない。
- $C_{cw}$ が $M_1$ であること（[L-0652]）だけから移す方法：得られる CP 近傍基について、値を固定した接近 (S) が分からないので、$Z_{cw}$ に移らない。
- [L-0596] の $\tilde\phi_\eta$ をそのまま使う方法：固定すべき有理数値を動かす。非定数の点では [X-0233] の衝突も起きる。閾値を $f_0|_D$ に合わせて選び直し（(T1)(T2)）、$\tilde\phi_\eta$ を、有限個の節点だけを動かす折れ線に替えて解決した。
- 両側の条件 $|f-f_0|$ を 1 つの状態 $\kappa$ で扱う方法：上下の閾値が干渉する。下側は単調性により $D$ の有限個の点での条件で足りるので、状態から外した。

## 形式化メモ

- 必要な概念：`ℕ → ℕ` 上のコンパクト開位相（`C(ℕ → ℕ, ℝ)`、Mathlib の `ContinuousMap`）、有限列、積位相、`closure`。宣言名の存在は検索で確かめていない。
- 難しそうな箇所：(T1)(T2) を満たす閾値列の帰納的な選択（可算集合の補集合が開区間と交わること）、D-L5 の折れ線の構成（有限個の節点についての帰納法で、1 点だけを動かす関数の合成として作る方が楽な可能性がある）、D-L7 の有限個の選択、$\kappa,\bar\kappa$ の有限列についての再帰。
- [L-0267]、[L-0039]、[L-0281]、[L-0005]、[L-0107]、[L-0127]、[L-0146] は形式検証済み。[L-0047]、[L-0453]、[L-0530]、[L-0531] は形式が未着手である。主結果の証明は、[L-0652]、[L-0595]〜[L-0597] には依存しない（D-L4 だけが [L-0652] を使う）。
