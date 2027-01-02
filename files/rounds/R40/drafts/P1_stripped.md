# 草稿 R40-P1

## 結果の分類
部分結果（P1-M は、全ての $n$ で $|S_n|\le2$ の場合と、$\bigcup_nS_n$ が全疎（閉包の内部が空）の場合に真。最終の標的の肯定側は、2 点制約で定まる部分空間、閉部分代数、閉ベクトル部分束について成り立つ。P1-M の一般の場合と最終の標的の全体は未決着）

## 目標（明示形）と SPEC との関係
記号: $\mathbb N=\{0,1,\dots\}$、$\mathbb P=\mathbb N^{\mathbb N}$、$E=C_k(\mathbb P,\mathbb R)$、$z_s=s^\frown0^\omega$、$D=\{z_s:s\in\mathbb N^{<\mathbb N}\}$、$D_s=D\cap[s]$、$K_b=\prod_i\{0,\dots,b(i)\}$、CP＝閉包保存。

- **最終の標的**: $E$ の全ての閉線形部分空間 $L$ は $M_1$ か。否定が示されれば SPEC の $(\neg P)$ が従う。肯定が示されても SPEC の $(P)$ の途中の結果である。
- **P1-M**: 台 $S_n\subseteq D$ が空でない有限集合で互いに素な全ての列 $(\mu_n)$ に対し、$L=\{f\in E:\forall n,\ \sum_{x\in S_n}\mu_n(x)f(x)=0\}$ で $\mathbf 0$ は単一 CP 開近傍基を持つか。

この草稿が示すもの（$L$ は $E$ の線形部分空間）:

- **定理 A**（D-L3、D-L4）: 任意の添字集合の 2 点制約 $f(x_i)=\alpha_if(y_i)$（$x_i,y_i\in\mathbb P$、$\alpha_i\in\mathbb R$）で定まる $L$ は $M_1$。閉部分代数と閉ベクトル部分束も $M_1$。
- **定理 B**（D-L5）: P1-M は、全ての $n$ で $|S_n|\le2$ のとき真、また $\bigcup_nS_n$ が全疎のとき（$|S_n|$ は任意）真。どちらも、$\bigcup_nS_n$ がコンパクト集合に含まれることは仮定しない。
- **定理 C**（D-L8、方法の限界）: $E$ の $\mathbf 0$ には、「$0\le t<1$ で $tB\subseteq\operatorname{int}B$」を満たす閉近傍 $B$ からなる σ-CP 近傍基がない。とくに、閉凸集合からなる σ-CP 近傍基はない。

## 概略（5〜10行）
1. [L-0340] の証明の開集合族 $W_b$ を改造する。$L$ の元が $[s]$ 全体で、あるコンパクト集合上の値に支配される節 $s$ を「剛」と呼ぶ。剛な節では $\sup_{[s]}|f|$ が $L$ 上で連続なので、閾値を上げる判定に $\sup_{[s]}|f|$ を直接使う。
2. 剛でない節では元の判定を使う。このとき必要なのは「$f$ を、$C$ 上でほとんど変えず、絶対値を増やさずに、$[s]$ のある点で $0$ にできる」という条件 (S) だけである（D-L2）。
3. 2 点制約の $L$ は、連続な 1 次斉次関数による合成で閉じる。(S) が破れるなら、$[s]$ の全ての点の評価が $C$ の点の評価の有界倍になり、$s$ は剛である（D-L3）。
4. $\bigcup S_n$ が全疎なら、それと $C$ を避けた小さい円筒で $f$ を $0$ に変えればよい（D-L5）。
5. 定理 C は、もし放射的な CP 閉近傍基が $E$ にあれば最終の標的が一度に肯定される（D-L6）ので調べた。支配的族の上の再帰で、それが存在しないことを示す。

## 補題と証明

**規約。** $L\subseteq E$ は線形部分空間で、部分空間位相を持つ。$f\in E$ の基本近傍は $\{g:\forall x\in C,\ |g(x)-f(x)|<\varepsilon\}$（$C$ は空でないコンパクト集合、$\varepsilon>0$）である [L-0062](1)。$\|f\|_A:=\sup_{x\in A}|f(x)|\in[0,\infty]$。$\mathbb B$ は非減少列 $b\in\mathbb N^{\mathbb N}$ の全体、$T_b=\{s:\forall i<|s|,\ s(i)\le b(i)\}$。

**定義（剛）。** $s\in\mathbb N^{<\mathbb N}$ が ($L$ について) 剛であるとは、空でないコンパクト集合 $C_s\subseteq\mathbb P$ と $M_s\in\mathbb R$ があり、全ての $h\in L$ で $\|h\|_{[s]}\le M_s\|h\|_{C_s}$ となること。

**定義（条件 (S)）。** 剛でない全ての $s$、$\inf_{[s]}|f|>0$ かつ $\|f\|_{[s]}<\infty$ である全ての $f\in L$、全ての空でないコンパクト集合 $C$、全ての $\varepsilon>0$ に対し、$g\in L$ と $p\in[s]$ で、$\mathbb P$ 上 $|g|\le|f|$、$C$ 上 $|g-f|<\varepsilon$、$g(p)=0$ となるものがある。

### D-L1
- 主張: 線形部分空間 $L\subseteq E$ は $M_3$ 空間で、「$L$ は $M_1$」と「$\mathbf 0$ は $L$ で単一 CP 開近傍基を持つ」は同値である。
- 依存: [L-0005]、[L-0047]、[L-0062]、[L-0281]
- 証明:
  1. $E$ は $M_3$ [L-0047](2) なので $L$ も $M_3$ [L-0005]。
  2. $p\in L$ に対し $f\mapsto f+p$ は $L$ の全単射で、[L-0062](1) の基本近傍を基本近傍に写すから、$L$ の自己同相である。よって $\mathbf 0$ が単一 CP 開近傍基を持てば、全ての点が持つ。
  3. [L-0281](1) より、$M_3$ 空間 $L$ が $M_1$ であることと、全ての点が単一 CP 開近傍基を持つことは同値である。∎

### D-L2
- 主張: 線形部分空間 $L\subseteq E$ が (S) を満たせば、$\mathbf 0$ は $L$ で単一 CP 開近傍基を持ち、$L$ は $M_1$ である。
- 依存: [D-L1]、[L-0039]、[L-0062]、[L-0267]。証明の筋は [L-0340] の証明の改造だが、全ての段をここに書くので [L-0340] は前提にしない。
- 証明:

**準備。** $0<\Theta\le1$ を固定し、実数列 $0<\lambda<\theta_0<\eta_0<\theta_1<\eta_1<\cdots<\Theta$、$\theta_k\to\Theta$ をとる。各 $s$ で、可算無限集合 $D_s$（$[s]$ で稠密）の全単射な番号づけ $y^s_0,y^s_1,\dots$ を固定する。$f\in L$、$k\in\mathbb N$ に対し次で定める。

- $s$ が剛のとき: $L^k_s:=\{f:\|f\|_{[s]}<\eta_k\}$、$N^k_s:=\{f:\|f\|_{[s]}>\eta_k\}$。
- $s$ が剛でないとき: $L^k_s:=\{f:\exists m,\ |f(y^s_m)|<\lambda,\ \forall i<m\ |f(y^s_i)|<\eta_k\}$、$N^k_s:=\{f:\exists m,\ |f(y^s_m)|>\eta_k,\ \forall i<m\ |f(y^s_i)|>\lambda\}$。
- $\kappa_f$: 空列で $0$。$f\in L_s^{\kappa_f(s)}$ なら $\kappa_f(s^\frown j)=\kappa_f(s)+1$、そうでなければ $\kappa_f(s^\frown j)=\kappa_f(s)$。
- $\bar\kappa_f$: 空列で $0$。$f\notin N_s^{\bar\kappa_f(s)}$ なら $\bar\kappa_f(s^\frown j)=\bar\kappa_f(s)+1$、そうでなければ $\bar\kappa_f(s^\frown j)=\bar\kappa_f(s)$。
- $\mathrm{Bad}(f):=\{s:|f(z_s)|>\theta_{\bar\kappa_f(s)}\}$。
- $W_b$（$b\in\mathbb B$）: (W1) 全ての $s\in T_b$ で $|f(z_s)|<\theta_{\kappa_f(s)}$、(W2) 全ての $x\in K_b$ にある $m$ で $|f(x)|<\theta_{\kappa_f(x|_m)}$、を満たす $f\in L$ の全体。

**A. 基本事実。**
1. $L^k_s,N^k_s$ は $L$ で開。剛のとき、$\bigl|\|g\|_{[s]}-\|f\|_{[s]}\bigr|\le\|g-f\|_{[s]}\le M_s\|g-f\|_{C_s}$（$g-f\in L$、値は有限）より $f\mapsto\|f\|_{[s]}$ は $L$ 上連続である。剛でないとき、点の評価の連続性による。
2. $L^k_s\cap N^k_s=\emptyset$。剛のときは定義から。剛でないとき、$L$ の証人 $m$ と $N$ の証人 $m'$ について、$m'<m$ なら $|f(y^s_{m'})|$ が $<\eta_k$ かつ $>\eta_k$、$m'>m$ なら $|f(y^s_m)|$ が $<\lambda$ かつ $>\lambda$、$m'=m$ なら $\eta_k<|f(y^s_m)|<\lambda$ となり、どれも矛盾である。
3. $k\le k'$ なら $L^k_s\subseteq L^{k'}_s$、$N^{k'}_s\subseteq N^k_s$。$s\subseteq t$ なら $\kappa_f(s)\le\kappa_f(t)$、$\bar\kappa_f(s)\le\bar\kappa_f(t)$。$s\in T_b$ なら $z_s\in K_b$、$x\in K_b$ なら全ての $m$ で $x|_m\in T_b$。

**B. $W_b$ は $\mathbf 0$ を含む $L$ の開集合で、$W_b\subseteq\{f:K_b\text{ 上 }|f|<\Theta\}$。**
4. $\mathbf 0\in W_b$ は $0<\theta_0$ から。包含は (W2) と $\theta_k<\Theta$ から。
5. $f\in W_b$ とする。(W2)、$f$ の連続性、$K_b$ のコンパクト性 [L-0039](3)、3 より、有限個の $t_i\in T_b$ と $\delta_0>0$ で、$K_b\subseteq\bigcup_i[t_i]$ かつ $[t_i]\cap K_b$ 上 $|f|<\theta_{\kappa_f(t_i)}-\delta_0$ となるものがある。$H:=\{s:\exists i,\ s\subseteq t_i\}\subseteq T_b$ は有限で始切片で閉じる。$g\in L$ のうち、(a) $s\in H$、$f\in L_s^{\kappa_f(s)}$ なら $g\in L_s^{\kappa_f(s)}$、(b) $s\in H$ なら $|g(z_s)|<\theta_{\kappa_f(s)}$、(c) $K_b$ 上 $|g-f|<\delta_0$、を満たすもの全体 $O$ は、1 より $f$ の開近傍である。
6. $g\in O$、$s\in H$ なら $\kappa_g(s)\ge\kappa_f(s)$。$|s|$ の帰納法による。空列は両辺 $0$。$s^\frown j\in H$ で $f\in L_s^{\kappa_f(s)}$ なら、(a)、帰納法の仮定、3 より $g\in L_s^{\kappa_g(s)}$ なので $\kappa_g(s^\frown j)=\kappa_g(s)+1\ge\kappa_f(s^\frown j)$。$f\notin L_s^{\kappa_f(s)}$ なら $\kappa_g(s^\frown j)\ge\kappa_g(s)\ge\kappa_f(s)=\kappa_f(s^\frown j)$。
7. $O\subseteq W_b$。(W1): $s\in H$ は (b) と 6。$s\in T_b\setminus H$ なら $z_s\in K_b$ はある $[t_i]$ に入り、$s,t_i$ はともに $z_s$ の始切片で、$s\notin H$ より $t_i$ は $s$ の真の始切片。よって $|g(z_s)|<|f(z_s)|+\delta_0<\theta_{\kappa_f(t_i)}\le\theta_{\kappa_g(t_i)}\le\theta_{\kappa_g(s)}$。(W2): $x\in K_b\cap[t_i]$ なら $|g(x)|<\theta_{\kappa_f(t_i)}\le\theta_{\kappa_g(t_i)}$。

**C. 分離。** $f\in L$、$\mathbb B'\subseteq\mathbb B$ で、全ての $b\in\mathbb B'$ が $T_b\cap\mathrm{Bad}(f)\ne\emptyset$ を満たすなら、$f$ の開近傍 $V$ で、全ての $b\in\mathbb B'$ に対し $V\cap W_b=\emptyset$ となるものがある。
8. $s\in\mathrm{Bad}(f)$、$s_i:=s|_i$、$k_i:=\bar\kappa_f(s_i)$ とし、$V_s:=\{g\in L:|g(z_s)|>\theta_{k_{|s|}}\}\cap\bigcap\{N^{k_i}_{s_i}:i<|s|,\ f\in N^{k_i}_{s_i}\}$ とおく。これは $f$ の開近傍である。
9. $g\in V_s$ なら $\kappa_g(s_i)\le k_i$（$i\le|s|$）。$i=0$ は両辺 $0$。$f\notin N^{k_i}_{s_i}$ なら $k_{i+1}=k_i+1\ge\kappa_g(s_{i+1})$。$f\in N^{k_i}_{s_i}$ なら $g\in N^{k_i}_{s_i}\subseteq N^{\kappa_g(s_i)}_{s_i}$ で、2 より $g\notin L^{\kappa_g(s_i)}_{s_i}$、よって $\kappa_g(s_{i+1})=\kappa_g(s_i)\le k_i=k_{i+1}$。
10. よって $g\in V_s$ なら $|g(z_s)|>\theta_{\kappa_g(s)}$ で、$s\in T_b$ なら (W1) が破れ、$V_s\cap W_b=\emptyset$。
11. (D1): $x\in\mathbb P$ で、全ての $m$ で $x|_m\notin\mathrm{Bad}(f)$ なら、ある $m$ で $|f(x)|<\theta_{\bar\kappa_f(x|_m)}$。$k_m:=\bar\kappa_f(x|_m)$ とおく。$|f(x)|<\theta_0$ なら $m=0$。$|f(x)|\ge\theta_0>\lambda$ とし、$[x|_{m_0}]$ 上 $|f|>\lambda$ となる $m_0$ をとる。
   - $(k_m)$ が有界で、$m\ge m_1$ で $k_m=k$ とすると、$m\ge m_1$ で $f\in N^k_{x|_m}$ なので、剛でもそうでなくても $[x|_m]$ に $|f|>\eta_k$ の点がある。連続性より $|f(x)|\ge\eta_k$。一方 $|f(z_{x|_m})|\le\theta_k$ と $z_{x|_m}\to x$ より $|f(x)|\le\theta_k<\eta_k$。矛盾。
   - よって $(k_m)$ は非有界で、$f\notin N^{k_m}_{x|_m}$ となる $m\ge m_0$ がある。$x|_m$ が剛なら $\|f\|_{[x|_m]}\le\eta_{k_m}$。剛でなければ、$[x|_m]$ 上 $|f|>\lambda$ なので、$D_{x|_m}$ に $|f|>\eta_{k_m}$ の点があると $f\in N^{k_m}_{x|_m}$ になる。よって $D_{x|_m}$ 上、稠密性から $[x|_m]$ 上 $|f|\le\eta_{k_m}$。どちらでも $|f(x)|\le\eta_{k_m}<\Theta$ で、$\theta_{k_{m'}}\to\Theta$ から結論が出る。
12. (D2): 同じ仮定で、ある $m$ があり、$x|_m\subseteq s$ である全ての $s$ は $\mathrm{Bad}(f)$ に属さない。(D1) の $m'$ と $k=k_{m'}$ をとり、$m\ge m'$ を $[x|_m]$ 上 $|f|<\theta_k$ となるようにとれば、$|f(z_s)|<\theta_k\le\theta_{\bar\kappa_f(s)}$。
13. (D2) の対偶より $\mathrm{Bad}(f)$ は [L-0267] の (∗) を満たす。有限集合 $S_0\subseteq\mathrm{Bad}(f)$ を、全ての $b\in\mathbb B$ で $T_b\cap\mathrm{Bad}(f)\ne\emptyset\Rightarrow T_b\cap S_0\ne\emptyset$ となるようにとり、$V:=\bigcap_{s\in S_0}V_s$（$S_0=\emptyset$ なら $L$）とする。10 より $V$ が求めるものである。

**D. $f\in L$、$b\in\mathbb B$、$T_b\cap\mathrm{Bad}(f)=\emptyset$ なら $f\in\operatorname{cl}_LW_b$。**
14. 空でないコンパクト集合 $C$ と $\varepsilon>0$ を任意にとる。$g\in W_b$ で $C$ 上 $|g-f|<\varepsilon$ となるものを作る。各 $x\in K_b$ で $x|_m\in T_b$ は $\mathrm{Bad}(f)$ に属さないので、(D1)、連続性、コンパクト性より、有限個の $t_i\in T_b$ で $K_b\subseteq\bigcup_i[t_i]$、$[t_i]$ 上 $|f|<\theta_{\bar\kappa_f(t_i)}$ となる。$H:=\{s:\exists i,\ s\subseteq t_i\}\subseteq T_b$、$j_s:=\bar\kappa_f(s)$、$H_1:=\{s\in H:f\notin N_s^{j_s}\}$ とおく。
15. 剛でない $s\in H_1$ は次のどちらかを満たす。(α) ある $n_s$ で $|f(y^s_{n_s})|\le\lambda$ かつ $i<n_s$ で $|f(y^s_i)|\le\eta_{j_s}$。(β) 全ての $i$ で $\lambda<|f(y^s_i)|\le\eta_{j_s}$。実際、(β) でなければ $|f(y^s_i)|\notin(\lambda,\eta_{j_s}]$ となる最小の $i$ をとる。そこで $>\eta_{j_s}$ なら $f\in N^{j_s}_s$ となるので、$\le\lambda$ であり (α) が成り立つ。(β) を満たすもの全体を $J=\{s^1,\dots,s^r\}$ とする。$s\in J$ なら、稠密性より $[s]$ 上 $\lambda\le|f|\le\eta_{j_s}$。
16. $f_0:=f$ から始めて、$f_1,\dots,f_r\in L$ を、$|f_q|\le|f_{q-1}|$、$C$ 上 $|f_q-f_{q-1}|<\varepsilon/(2r)$、ある $p_q\in D_{s^q}$ で $|f_q(p_q)|<\lambda$、となるように選ぶ。$[s^q]$ のある点で $|f_{q-1}|<\lambda$ なら、連続性と稠密性より $D_{s^q}$ にもそのような点があるので $f_q:=f_{q-1}$ とする。そうでなければ $[s^q]$ 上 $\lambda\le|f_{q-1}|\le|f|\le\eta_{j_{s^q}}$ なので、(S) を $s^q,f_{q-1},C,\varepsilon/(2r)$ に適用して $f_q$ を得る。$f_q$ は $[s^q]$ のある点で $0$ なので、連続性と稠密性より $p_q$ がとれる。
17. $\delta\in(0,1)$ を $\delta\|f\|_C<\varepsilon/2$ にとり、$g:=(1-\delta)f_r\in L$ とおく。$\mathbb P$ 上 $|g|\le(1-\delta)|f|$、$|g|\le|f_q|$（$q\le r$）で、$C$ 上 $|g-f|\le\delta|f_r|+|f_r-f|<\varepsilon$。
18. $s\in H_1$ なら $g\in L^{j_s}_s$。剛なら $\|g\|_{[s]}\le(1-\delta)\eta_{j_s}<\eta_{j_s}$。(α) なら $|g(y^s_{n_s})|\le(1-\delta)\lambda<\lambda$、$i<n_s$ で $|g(y^s_i)|\le(1-\delta)\eta_{j_s}<\eta_{j_s}$。(β) で $s=s^q$ なら $|g(p_q)|\le|f_q(p_q)|<\lambda$ で、全ての $i$ で $|g(y^s_i)|<\eta_{j_s}$。
19. $s\in H$ なら $\kappa_g(s)\ge j_s$（$|s|$ の帰納法）。空列は両辺 $0$。$s^\frown j\in H$ とする。$s\in H_1$ なら 18、帰納法の仮定、3 より $g\in L_s^{\kappa_g(s)}$ で、$\kappa_g(s^\frown j)=\kappa_g(s)+1\ge j_s+1=\bar\kappa_f(s^\frown j)$。$s\notin H_1$ なら $\bar\kappa_f(s^\frown j)=j_s\le\kappa_g(s)\le\kappa_g(s^\frown j)$。
20. $g\in W_b$。(W1): $s\in H$ なら $s\notin\mathrm{Bad}(f)$ より $|g(z_s)|\le(1-\delta)\theta_{j_s}<\theta_{\kappa_g(s)}$。$s\in T_b\setminus H$ なら 7 と同じ理由で、$z_s\in[t_i]$ となる $t_i$ が $s$ の真の始切片になり、$|g(z_s)|\le|f(z_s)|<\theta_{\bar\kappa_f(t_i)}\le\theta_{\kappa_g(t_i)}\le\theta_{\kappa_g(s)}$。(W2): $x\in K_b\cap[t_i]$ で $|g(x)|\le|f(x)|<\theta_{\bar\kappa_f(t_i)}\le\theta_{\kappa_g(t_i)}$。

**E. 近傍基。**
21. $\{W_b:b\in\mathbb B\}$ は $L$ で CP。$f\notin\bigcup_{b\in\mathbb B'}\operatorname{cl}_LW_b$ なら、D の対偶より全ての $b\in\mathbb B'$ で $T_b\cap\mathrm{Bad}(f)\ne\emptyset$ なので、C より $f\notin\operatorname{cl}_L\bigcup_{b\in\mathbb B'}W_b$。
22. $\Theta=2^{-n}$（$n\in\mathbb N$）として作った $W_b$ を $W^n_b$ と書き、$D=\{d_0,d_1,\dots\}$ と番号づけ、$\mathcal U:=\{W^n_b:n\in\mathbb N,\ b\in\mathbb B,\ d_0,\dots,d_n\in K_b\}$ とおく。各元は $\mathbf 0$ を含む開集合である。コンパクト集合 $K$ と $\varepsilon>0$ に対し $2^{-n}<\varepsilon$ とし、[L-0039](3) で $K\cup\{d_0,\dots,d_n\}\subseteq K_{b'}$ となる $b'$ をとり、$b(i):=\max_{j\le i}b'(j)$ とすれば、4 より $W^n_b\subseteq\{K\text{ 上 }|f|<\varepsilon\}$。
23. $\mathcal U$ は CP。$\mathcal S\subseteq\mathcal U$、$f\in\operatorname{cl}_L\bigcup\mathcal S$ とし、各元の表示 $(n,b)$ を 1 つ選ぶ。閉包が空でないので $\mathcal S\ne\emptyset$。$f=\mathbf 0$ なら全ての元が $f$ を含む。$f\ne\mathbf 0$ なら $e:=|f(d_i)|>0$ となる $i$ がある（$D$ は稠密）。$N\ge i$ を $2^{-N}<e/2$ にとる。$n\ge N$ の元 $W^n_b$ の点 $g$ は $|g(d_i)|<2^{-n}<e/2$ を満たすので、$f$ の近傍 $\{g:|g(d_i)|>e/2\}$ はこれらと交わらない。よって $f$ は $n<N$ の元の和の閉包に入り、有限和なので、ある 1 つの $n$ の元の和の閉包に入る。21 より $\mathcal S$ のある元の閉包に入る。
24. よって $\mathbf 0$ は単一 CP 開近傍基を持ち、[D-L1] より $L$ は $M_1$。∎

### D-L3
- 主張: 線形部分空間 $L\subseteq E$ が次の (H) を満たせば、$L$ は (S) を満たす。したがって $L$ は $M_1$ である。
  (H): 全ての $k\ge1$、$f,h_1,\dots,h_k\in L$、$R>0$ に対し、$H:=\sum_ih_i^2$ として、$f^2+H\ne0$ の点で $g:=f\cdot\min\bigl(1,\frac{RH}{f^2+H}\bigr)$、$f^2+H=0$ の点で $g:=0$ とした関数 $g$ は $L$ に属する。
- 依存: [D-L2]
- 証明:
  1. (H) の $g$ は連続である。$f^2+H\ne0$ の点では式から、$f^2+H=0$ の点では $|g|\le|f|$ と $f=0$ から。
  2. $s$ を剛でない節、$f\in L$、$m:=\inf_{[s]}|f|>0$、$M:=\|f\|_{[s]}<\infty$、$C$ を空でないコンパクト集合、$\varepsilon>0$ とする。$\varepsilon':=\varepsilon/3$、$C':=\{c\in C:|f(c)|\ge\varepsilon'\}$（コンパクト）とおく。
  3. $P:=\{p\in[s]:\exists c\in C',\ \exists\alpha\in\mathbb R,\ \forall h\in L,\ h(p)=\alpha h(c)\}$ とおく。このとき $P\ne[s]$ である。$P=[s]$ とすると、$[s]\neq\emptyset$ より $C'\ne\emptyset$ で、$h=f$ として $|\alpha|=|f(p)|/|f(c)|\le M/\varepsilon'$。よって全ての $h\in L$ で $\|h\|_{[s]}\le(M/\varepsilon')\|h\|_{C'}$ となり、$s$ は剛である。矛盾。
  4. $p\in[s]\setminus P$ をとる。各 $c\in C'$ に対し、$h\in L$ で $h(p)=0$、$h(c)\ne0$ となるものがある。ないとすると、線形汎関数 $\delta_p|_L$ の核が $\delta_c|_L$ の核に含まれるので $\delta_c|_L=\beta\,\delta_p|_L$ となる $\beta$ がある [標準: 線形汎関数の核の包含]。$f(c)\ne0$ より $\beta\ne0$ で、$\delta_p|_L=\beta^{-1}\delta_c|_L$、すなわち $p\in P$。矛盾。
  5. $C'$ のコンパクト性より、有限個の $h_1,\dots,h_k\in L$ で、$h_i(p)=0$ かつ $C'$ 上 $H=\sum h_i^2>0$ となるものがある（$C'=\emptyset$ なら $h_1=\mathbf 0$ とする）。$C'$ 上の連続関数 $H/(f^2+H)$ は正の最小値 $\kappa$ を持つ（$C'=\emptyset$ なら $\kappa=1$）。$R:=1/\kappa$ として (H) の $g\in L$ をとる。
  6. $|g|\le|f|$。$g(p)=0$（$H(p)=0$、$f(p)\ne0$）。$C'$ 上 $g=f$。$C\setminus C'$ 上 $|g-f|\le2|f|<2\varepsilon'<\varepsilon$。よって (S) が成り立つ。[D-L2] より $L$ は $M_1$。∎

### D-L4（定理 A）
- 主張: 次の $L$ はどれも (H) を満たし、したがって $M_1$ である。
  (1) 任意の（空でも非可算でもよい）集合 $I$ と $x_i,y_i\in\mathbb P$、$\alpha_i\in\mathbb R$（$i\in I$）に対する $L=\{f\in E:\forall i\in I,\ f(x_i)=\alpha_if(y_i)\}$。
  (2) $E$ の閉線形部分空間で、積で閉じているもの（定数を含むことは仮定しない）。
  (3) $E$ の閉線形部分空間で、$f\mapsto|f|$ で閉じているもの。
- 依存: [D-L3]、[L-0062]
- 証明: $f,h_1,\dots,h_k\in L$、$R>0$ とし、(H) の関数を $g=\Phi(f,h_1,\dots,h_k)$ と書く。ここで $\Phi:\mathbb R^{k+1}\to\mathbb R$ は、$v=(v_0,\dots,v_k)$、$H(v)=\sum_{i\ge1}v_i^2$ として、$\Phi(v)=v_0\min(1,RH(v)/|v|_2^2)$（$v\ne0$）、$\Phi(0)=0$ である。$|\Phi(v)|\le|v_0|$ なので $\Phi$ は連続で、全ての $\alpha\in\mathbb R$ で $\Phi(\alpha v)=\alpha\Phi(v)$（$\alpha=0$ なら両辺 $0$、$\alpha\ne0$ なら比が不変）。
  1. (1): $L$ は線形である。$F:=(f,h_1,\dots,h_k)$ は $F(x_i)=\alpha_iF(y_i)$ を満たすので、$g(x_i)=\Phi(\alpha_iF(y_i))=\alpha_ig(y_i)$。よって $g\in L$。
  2. (2): 空でないコンパクト集合 $K\subseteq\mathbb P$ と $\varepsilon>0$ をとる。$F(K)$ を含む閉直方体 $Q\ni0$ 上で、Weierstrass の多項式近似により多項式 $q_0$ を $|q_0-\Phi|<\varepsilon/2$ にとり、$q:=q_0-q_0(0)$ とすれば、$q$ は定数項を持たず、$\Phi(0)=0$ より $Q$ 上 $|q-\Phi|<\varepsilon$ [標準: Weierstrass の多項式近似定理]。$q(F)\in L$ で $K$ 上 $|q(F)-g|<\varepsilon$。$L$ は閉なので $g\in L$。
  3. (3): $\Lambda$ を、座標関数から線形結合と $|\cdot|$ を有限回使って得られる $\mathbb R^{k+1}$ 上の関数全体とする。$\Lambda$ は $\max,\min$ で閉じたベクトル空間で、元は連続かつ正の 1 次斉次（$\alpha\ge0$ で $\psi(\alpha v)=\alpha\psi(v)$）である。$S:=\{v:\sum|v_i|=1\}$ の異なる 2 点 $u,v$ と実数 $a,b$ に対し、$\psi(u)=a$、$\psi(v)=b$ となる $\psi\in\Lambda$ がある。$u,v$ が線形独立なら線形関数でとれる。従属なら $v=-u$ で、$u_i\ne0$ となる $i$ をとると、$\psi=\frac{a}{2|u_i|}(|v_i|+\operatorname{sgn}(u_i)v_i)+\frac{b}{2|u_i|}(|v_i|-\operatorname{sgn}(u_i)v_i)$（$v_i$ は座標関数）でよい。よって $\Lambda|_S$ は $C(S)$ で一様稠密である [標準: Stone–Weierstrass の定理（束の形）]。
  4. $K$ と $\varepsilon$ に対し、$B:=\max_K\sum_i|F_i|$ とし、$S$ 上 $|\psi-\Phi|<\varepsilon/(B+1)$ となる $\psi\in\Lambda$ をとる。正の斉次性より $|\psi(v)-\Phi(v)|\le\frac{\varepsilon}{B+1}\sum|v_i|$ なので、$K$ 上 $|\psi(F)-g|<\varepsilon$。$\psi(F)\in L$ で $L$ は閉なので $g\in L$。∎

### D-L5（定理 B）
- 主張: (1) $Z\subseteq\mathbb P$ を全疎な集合（$\operatorname{int}\operatorname{cl}Z=\emptyset$）とし、$L\subseteq E$ を、「$f\in L$、$g\in E$、$Z$ 上 $g=f$ ならば $g\in L$」を満たす線形部分空間とする。このとき $L$ は $M_1$ である。
  (2) P1-M の列 $(\mu_n)$ が、(a) 全ての $n$ で $|S_n|\le2$、または (b) $\bigcup_nS_n$ が $\mathbb P$ で全疎、のどちらかを満たせば、$L$ は $M_1$ で、$\mathbf 0$ は $L$ で単一 CP 開近傍基を持つ。
- 依存: [D-L1]、[D-L2]、[D-L4]、[L-0039]
- 証明:
  1. (1): (S) を示す。$s,f,C,\varepsilon$ を (S) のとおりとする。$C$ は内部が空である。$[t]\subseteq C$ なら $[t]$ はある $K_b$ に含まれる [L-0039](3) が、$[t]$ は $|t|$ 番目の座標に全ての自然数をとるので矛盾する。$\operatorname{cl}Z$ と $C$ はともに内部が空の閉集合なので、和も内部が空である。よって $p\in[s]\setminus(\operatorname{cl}Z\cup C)$ があり、ある $k\ge|s|$ で $[p|_k]\cap(Z\cup C)=\emptyset$。$g$ を $[p|_k]$ 上 $0$、その他で $f$ と定めると、$g$ は連続で、$Z$ 上 $g=f$ なので $g\in L$。$|g|\le|f|$、$C$ 上 $g=f$、$g(p)=0$。よって (S) が成り立ち、[D-L2] を使う。
  2. (2)(a): $S_n=\{x\}$ なら制約は $f(x)=0\cdot f(x)$、$S_n=\{x,y\}$（$x\ne y$）なら $f(x)=-\frac{\mu_n(y)}{\mu_n(x)}f(y)$ と同値である。[D-L4](1) より $L$ は $M_1$。
  3. (2)(b): $Z:=\bigcup_nS_n$ として (1) を使う（$L$ の条件は $Z$ 上の値だけで決まる）。
  4. どちらでも [D-L1] より $\mathbf 0$ は単一 CP 開近傍基を持つ。∎

### D-L6（定理 C を調べた理由）
- 主張: $\mathfrak B$ を、$\mathbf 0\in E$ の閉近傍からなる CP 族で、$\mathbf 0$ の任意の開近傍がある元を含み、全ての $B\in\mathfrak B$ と $0\le t<1$ で $tB\subseteq\operatorname{int}B$ となるものとする。このような $\mathfrak B$ が存在すれば、$E$ の全ての線形部分空間は $M_1$ である。
- 依存: [D-L1]
- 証明:
  1. $L$ を線形部分空間とし、$U_B:=L\cap\operatorname{int}B$（$L$ の開集合で $\mathbf 0$ を含む）とおく。$f\in L\cap B$ なら $t<1$ で $tf\in U_B$、$t\to1$ で $tf\to f$ なので、$\operatorname{cl}_LU_B=L\cap B$。
  2. $\mathfrak B'\subseteq\mathfrak B$ に対し、$\bigcup_{B\in\mathfrak B'}B$ は閉（元が閉で CP）なので、$\bigcup_{B\in\mathfrak B'}\operatorname{cl}_LU_B=L\cap\bigcup\mathfrak B'$ は $L$ で閉である。よって $\{U_B\}$ は CP で、$\mathbf 0$ の単一 CP 開近傍基である。[D-L1] を使う。∎

### D-L7（支配的な族）
以下、$\mathcal K\subseteq\mathbb N^{\mathbb N}$ が**大きい**とは、全ての $\gamma\in\mathbb N^{\mathbb N}$ に対し $\gamma\le^*b$（有限個を除く全ての $i$ で $\gamma(i)\le b(i)$）となる $b\in\mathcal K$ があること。$\mathcal K_\sigma:=\{b\in\mathcal K:\sigma\subseteq b\}$。
- 主張: (1) 大きい族を可算個に分割すれば、どれかは大きい。(2) $\mathcal K$ が大きく $\beta\in\mathbb N^{\mathbb N}$ なら、$\{b\in\mathcal K:\beta\le^*b\}$ は大きい。(3) $\mathcal K$ が大きく $n_0\in\mathbb N$ なら、$|\sigma|\ge n_0$ の有限列 $\sigma$ と無限集合 $I\subseteq\mathbb N$ で、全ての $i\in I$ に対し $\mathcal K_{\sigma^\frown i}$ が大きいものがある。
- 依存: なし
- 証明:
  1. (1): どの $\mathcal K^n$ も大きくないとし、$\gamma_n$ を $\mathcal K^n$ のどの元も $\ge^*$ でないものとする。$\gamma(i):=\max_{n\le i}\gamma_n(i)$ は全ての $n$ で $\gamma_n\le^*\gamma$。$\gamma\le^*b\in\mathcal K$ となる $b$ はある $\mathcal K^n$ に属し、$\gamma_n\le^*b$ で矛盾。
  2. (2): $\gamma$ に対し $\max(\beta,\gamma)\le^*b$ となる $b\in\mathcal K$ をとる。
  3. (3): $T:=\{\sigma:\mathcal K_\sigma\text{ は大きい}\}$ は始切片で閉じ、(1) より長さ $n_0$ の $\sigma_0\in T$ がある。結論が偽なら、$\sigma\in T$、$|\sigma|\ge n_0$ の $T$ での直後の元は有限個である。$\mathcal K_{\sigma_0}$ から可算個の大きくない族 $\mathcal K_\sigma$（$\sigma\notin T$）を除いた残り $\mathcal K^*$ は、(1) より大きい（$\mathcal K_{\sigma_0}$ を $\mathcal K^*$ と、除いた部分を互いに素にした可算個に分割する。大きくない族の部分族は大きくない）。$b\in\mathcal K^*$ の始切片は全て $T$ に属し、$\sigma_0\subseteq b$ なので、有限分岐性から $\mathcal K^*$ は各座標で有界で、ある $\beta$ で全ての $b\in\mathcal K^*$ が $b\le\beta$。$\beta+1\le^*b$ となる $b\in\mathcal K^*$ はなく、矛盾。∎

### D-L8（定理 C）
- 主張: $\mathbf 0\in E$ の閉近傍の族 $\mathfrak B=\bigcup_{n\in\mathbb N}\mathfrak B_n$ で、次の 3 つを全て満たすものは存在しない。(i) 各 $\mathfrak B_n$ は CP。(ii) $\mathbf 0$ の任意の開近傍は $\mathfrak B$ のある元を含む。(iii) 全ての $B\in\mathfrak B$ と $0\le t<1$ で $tB\subseteq\operatorname{int}B$。とくに、$\mathbf 0$ の閉凸近傍からなる σ-CP 族は (ii) を満たさない。
- 依存: [D-L7]、[L-0039]、[L-0062]
- 証明: そのような $\mathfrak B$ があるとする。

**準備。**
1. 各 $b\in\mathbb N^{\mathbb N}$ に、$B_b\in\mathfrak B$ で $B_b\subseteq\{f:K_b\text{ 上 }|f|\le1\}$ となるものを選ぶ。[D-L7](1) より、ある $n$ で $\{b:B_b\in\mathfrak B_n\}$ は大きい。以下 $b$ はこの族 $\mathcal K_*$ の中だけで考える。$\{B_b:b\in\mathcal K_*\}$ は閉集合の CP 族なので、任意の部分族の和は閉である。
2. $h\in E$、節 $t$、$e\in\mathbb R$ に対し、$h^{t,e}$ を、$[t]$ 上 $e$、その他で $h$ とした関数とする。**状態**とは、組 $S=(h,s,\mathcal K,c)$ で、$h\in E$、$c>0$、$[s]$ 上 $h=c$、$\mathcal K\subseteq\mathcal K_*$ は大きく、全ての $b\in\mathcal K$ で $s\in T_b$（すなわち $s(i)\le b(i)$、$i<|s|$）かつ $h\in\operatorname{int}B_b$ となるもの。$z_s\in K_b$ なので $c\le1$。
3. 状態 $S=(h,s,\mathcal K,c)$ と $0<a<1$ に対し、$\mathcal R_a(S)$ を、状態 $S'=(h',s',\mathcal K',c')$ で、$s\subseteq s'$、$\mathcal K'\subseteq\mathcal K$、ある $\tau\in[1-a,1]$ で $\mathbb P\setminus[s]$ 上 $h'=\tau h$、$[s]$ 上 $(1-a)c\le h'\le c'+a$、を満たすもの全体とする。$S\in\mathcal R_a(S)$。$a\le a'$ なら $\mathcal R_a(S)\subseteq\mathcal R_{a'}(S)$。$S'\in\mathcal R_a(S)$ なら（$[s']$ 上の値を見て）$c'\ge(1-a)c$。
4. （合成）$S'\in\mathcal R_a(S)$、$S''\in\mathcal R_{a'}(S')$、$a+a'<1$ なら $S''\in\mathcal R_{a+a'}(S)$。$[s]$ の外では係数の積が $\ge1-a-a'$。$[s]\setminus[s']$ 上 $h''=\tau'h'$ は $\ge(1-a')(1-a)c\ge(1-a-a')c$ で、$\le c'+a\le c''+a'+a$（$c''\ge(1-a')c'\ge c'-a'$）。$[s']$ 上は $h''\ge(1-a')c'\ge(1-a-a')c$、$h''\le c''+a'$。
5. （ほぼ最大）状態 $S$、$0<a<1$、$\zeta>0$ に対し、$S'\in\mathcal R_a(S)$ と $a'>0$ で、全ての $S''\in\mathcal R_{a'}(S')$ が $c''\le c'+\zeta$ を満たすものがある。$\varphi(u):=\sup\{c'':S''\in\mathcal R_u(S)\}\in(0,1]$ は $u$ について非減少。$\varphi_0:=\inf_{0<u<1}\varphi(u)$ とし、$u\le a$ を $\varphi(u)<\varphi_0+\zeta/2$ にとる。$\varphi(u/2)\ge\varphi_0$ より、$S'\in\mathcal R_{u/2}(S)$ で $c'>\varphi_0-\zeta/2$ のものがある。$a':=u/2$ とすれば、4 より $S''\in\mathcal R_{a'}(S')$ は $\mathcal R_u(S)$ に属し、$c''<\varphi_0+\zeta/2<c'+\zeta$。
6. （臨界値）$S=(h,s,\mathcal K,c)$ を状態、$s\subseteq t$、$\mathcal K_1\subseteq\mathcal K$ を大きい族で全ての $b\in\mathcal K_1$ が $t\in T_b$ を満たすものとする。$b\in\mathcal K_1$ に対し $e_b:=\sup\{e:h^{t,e}\in B_b\}$ とおく。$h=h^{t,c}\in B_b$ と $z_t\in K_b$ より $c\le e_b\le1$ で、$B_b$ は閉、$e\mapsto h^{t,e}$ は連続なので $h^{t,e_b}\in B_b$。このとき $e^*\in[c,1]$ で、全ての $a>0$ に対し (6a) $\{b\in\mathcal K_1:|e_b-e^*|<a\}$ は大きく、(6b) $a<1$ なら $|c'-e^*|<a$ となる $S'=(h',t,\mathcal K',c')\in\mathcal R_a(S)$ がある。
   - (6a): 区間 $[c,1]$ を 2 等分していき、[D-L7](1) で、$e_b$ がその区間に入る $b\in\mathcal K_1$ の全体が大きい方を選び続ける。縮む区間の共通点を $e^*$ とする。
   - (6b): $\tau:=1-a/4$ とする。(iii) より $|e_b-e^*|<a/4$ の各 $b$ で $\tau h^{t,e_b}\in\operatorname{int}B_b$。連続性より、有理数 $q$ で $|q-\tau e_b|<ac/4$、$(\tau h)^{t,q}\in\operatorname{int}B_b$ となるものがある。[D-L7](1) で、同じ $q$ が使える大きい族 $\mathcal K'$ をとり、$S':=((\tau h)^{t,q},t,\mathcal K',q)$ とおく。$q\ge(1-a/4)c-ac/4=(1-a/2)c>0$。$|q-e^*|<a/4+a/4+a/4<a$（$c,e_b\le1$）。$[s]\setminus[t]$ 上の値 $\tau c$ は $(1-a)c$ 以上で、$\tau c\le\tau e_b\le q+a$。よって $S'\in\mathcal R_a(S)$。

**再帰。** $\zeta_j:=2^{-j}/4$ とおく。
7. （開始）各 $b$ で、有理数 $c>0$ で定数関数 $c$ が $\operatorname{int}B_b$ に入るものがある。[D-L7](1) より、同じ $c$ が使える大きい族があり、状態 $(c,\langle\rangle,\mathcal K,c)$ を得る。5 より、状態 $S_0$ と $a^\star_0>0$ で (★$_0$) を満たすものがある。(★$_j$): 全ての $S''\in\mathcal R_{a_j^\star}(S_j)$ で $c''\le c_j+\zeta_j$。$0\le h_0\le2$ である（5 を $a\le1/2$ で使い、最初の $s$ が空列なので 3 より $h_0\le c_0+a$）。
8. （分岐）$S_j=(h_j,s_j,\mathcal K_j,c_j)$ とする。[D-L7](3) を $\mathcal K_j$、$n_0=|s_j|$ に使い、$\sigma,I$ を得て、$s':=s_j{}^\frown0^{|\sigma|-|s_j|}$、$m:=|\sigma|$ とおく。$b\in\mathcal K_j$、$\sigma\subseteq b$ なら $s'\in T_b$。
9. （見えない枝）$i\in I$ を 1 つとる。$b\in(\mathcal K_j)_{\sigma^\frown i}$ ごとに、空でないコンパクト集合 $C_b$ と $\varepsilon_b>0$ で $\{g:C_b\text{ 上 }|g-h_j|<\varepsilon_b\}\subseteq B_b$ となるものがある。$C_b$ の点の $m$ 番目の座標は有界なので、[D-L7](1) より、ある $N$ で $\mathcal K^i:=\{b\in(\mathcal K_j)_{\sigma^\frown i}:\forall l\ge N,\ C_b\cap[s'^\frown l]=\emptyset\}$ は大きい。$l\in I$ を $l\ge N$、$l\ne i$ にとり、$t_j:=s'^\frown l$ とおく。
10. （拒否と受容）6 を $S_j$、$t_j$、$\mathcal K_1=(\mathcal K_j)_{\sigma^\frown l}$ に使い、$e^*_j$ を得る。(6b) を $a\le\min(a_j^\star,\zeta_j)$（$a<1$）で使うと、(★$_j$) より $e^*_j\le c_j+2\zeta_j$。また $e^*_j\ge c_j$。(6a) より $b_j\in\mathcal K_1$ で $|e_{b_j}-e^*_j|<\zeta_j$ となるものをとる。$h^-_j:=h_j^{t_j,\,e^*_j+\zeta_j}$ は、$e^*_j+\zeta_j>e_{b_j}$ より $B_{b_j}$ に属さない。$\tau_j:=1-\zeta_j$ とすると、$\tau_jh_j^{t_j,e_{b_j}}\in\operatorname{int}B_{b_j}$。よって、空でないコンパクト集合 $C_j$ と $\varepsilon_j\in(0,1]$ で、
    (10a) $C_j$ 上 $|g-h^-_j|<\varepsilon_j$ なら $g\notin B_{b_j}$、(10b) $C_j$ 上 $|g-\tau_jh_j^{t_j,e_{b_j}}|<\varepsilon_j$ なら $g\in B_{b_j}$、となるものがある。
11. （$C_j$ を避ける）$C_j\subseteq K_\beta$ となる $\beta$ をとる [L-0039](3)。[D-L7](2) より $\{b\in\mathcal K^i:\beta\le^*b\}$ は大きいが、さらに $\beta+1$ に使えば、各 $b$ で $b(r)>\beta(r)$ となる $r>m$ がある。[D-L7](1) より、$r>m$ と長さ $r+1$ の列 $\rho$ で、$\mathcal K'':=\{b\in\mathcal K^i:\rho\subseteq b\}$ が大きく $\rho(r)>\beta(r)$ となるものがある。$s''_j:=s'^\frown i^\frown0^{\,r-m-1}{}^\frown\rho(r)$ とおく。長さは $r+1$、$b\in\mathcal K''$ で $s''_j\in T_b$、$[s''_j]\cap C_j=\emptyset$、$[s''_j]\cap[t_j]=\emptyset$。
12. （次の状態）$b\in\mathcal K''\subseteq\mathcal K^i$ では $C_b\cap[t_j]=\emptyset$ なので、$h^-_j$ は $C_b$ 上 $h_j$ に等しく、9 の近傍（開集合）に入る。よって $h^-_j\in\operatorname{int}B_b$ で、$S''_j:=(h^-_j,s''_j,\mathcal K'',c_j)$ は状態である。$a'_j:=2^{-j}\min_{i\le j}\varepsilon_i/16$ とし、5 を $S''_j$、$a'_j$、$\zeta_{j+1}$ に使って、$S_{j+1}\in\mathcal R_{a'_j}(S''_j)$ と (★$_{j+1}$) を満たす $a^\star_{j+1}$ を得る。$s_j\subsetneq s''_j\subseteq s_{j+1}$。$[s''_j]$ の外では、ある $\tau'_j\in[1-a'_j,1]$ で $h_{j+1}=\tau'_jh^-_j$。
13. （有界性）全ての $j$ で $0\le h_j\le2$、$0\le h_j^-\le2$。$h^-_j$ で新しい値は $e_j^*+\zeta_j\le1+\frac14$ だけ、$h_{j+1}$ の $[s''_j]$ 上の値は $\le c_{j+1}+a'_j\le2$ で、その外では $h_j^-$ の $\tau'_j\le1$ 倍である。

**極限。**
14. $c_{j+1}\ge(1-a'_j)c_j\ge c_j-a'_j$、$c_j\le1$、$\sum a'_j<\infty$ なので、$c_j$ はある $c_\infty$ に収束する（$c_j-\sum_{i\ge j}a'_i$ が非減少で上に有界）。$|s_j|\to\infty$ で $s_j\subsetneq s_{j+1}$ なので、$\bigcap_j[s_j]=\{x\}$ となる $x$ がある。
15. $y\ne x$ なら、$y\notin[s_j]$ となる $j$ がある。$i\ge j$ で $h_{i+1}=\tau'_ih_i$ が $\mathbb P\setminus[s_j]$ 上成り立つ（$[t_i],[s''_i]\subseteq[s_i]\subseteq[s_j]$）ので、$f:=\lim_ih_i$ は $\mathbb P\setminus[s_j]$ 上 $h_j$ の定数倍（$\prod_{i\ge j}\tau'_i$ 倍）である。$f(x):=c_\infty$ とおく。$f$ は $\mathbb P\setminus\{x\}$ で連続。
16. $f$ は $x$ で連続。$[s_{j}]\setminus[s_{j+1}]$ の点での $f$ の値は、$h_{j+1}$ の値の $\rho$ 倍（$\rho=\prod_{i>j}\tau'_i$、$j\to\infty$ で $\rho\to1$）である。$h_{j+1}$ の値は、$[s_j]\setminus([s''_j]\cup[t_j])$ 上 $\tau'_jc_j$、$[t_j]$ 上 $\tau'_j(e^*_j+\zeta_j)\in[\tau'_jc_j,\,c_j+3\zeta_j]$、$[s''_j]$ 上は $[(1-a'_j)c_j,\,c_{j+1}+a'_j]$ に入る。どれも $j\to\infty$ で一様に $c_\infty$ に近づく。よって $f\in E$、$0\le f\le2$。
17. $\rho_j:=\prod_{i\ge j}\tau'_i$ とおく。$[s''_j]$ の外で $f=\rho_jh^-_j$（12 と、$i>j$ の変更が $[s_{j+1}]\subseteq[s''_j]$ の中の書き換えと $\tau'_i$ 倍だけであることによる）。$1-\rho_j\le\sum_{i\ge j}a'_i\le\varepsilon_j\sum_{i\ge j}2^{-i}/16\le\varepsilon_j/8$。
18. $f\notin B_{b_j}$（全ての $j$）。$C_j\cap[s''_j]=\emptyset$ なので、$C_j$ 上 $|f-h_j^-|\le2(1-\rho_j)\le\varepsilon_j/4$。(10a) を使う。
19. $g_j$ を、$[t_j]$ 上 $\tau_je_{b_j}$、その他で $\tau_jf$ と定める。$g_j\in E$。$C_j$ 上で、$[t_j]$ では $g_j=\tau_jh_j^{t_j,e_{b_j}}$、$[t_j]$ の外では $|g_j-\tau_jh_j|\le|f-h_j|=(1-\rho_j)h_j\le\varepsilon_j/4$（$[t_j]\cup[s''_j]$ の外で $h^-_j=h_j$）。(10b) より $g_j\in B_{b_j}$。
20. $\|g_j-f\|_{\mathbb P}\to0$。$[t_j]$ の外では $\le(1-\tau_j)\cdot2=2\zeta_j$。$[t_j]$ 上では $f=\rho_j(e^*_j+\zeta_j)$、$g_j=(1-\zeta_j)e_{b_j}$ で、$|e_{b_j}-e_j^*|<\zeta_j$、$\rho_j\to1$ より差は $0$ に近づく（$\le2(1-\rho_j)+3\zeta_j$ で、$1-\rho_j\le\sum_{i\ge j}2^{-i}/16$）。
21. 19、20 より $f\in\operatorname{cl}\bigcup_jB_{b_j}$、18 より $f\notin\bigcup_jB_{b_j}$。1 の「任意の部分族の和は閉」に矛盾する。
22. （とくに）$B$ が $\mathbf 0$ の閉凸近傍なら (iii) が成り立つ。$f\in B$、$0\le t<1$ のとき、$tf+(1-t)\operatorname{int}B$ は $tf$ を含む開集合で、凸性より $B$ に含まれる。よって閉凸近傍からなる σ-CP 族は (i)(iii) を満たし、主張より (ii) を満たさない。∎

## 目標の証明（または反例）
- **P1-M**: 全ての $n$ で $|S_n|\le2$ の場合と、$\bigcup_nS_n$ が全疎の場合に真（[D-L5](2)）。ブリーフィングの小さな問い 1（$\mu_n=\delta_{x_n}-\delta_{y_n}$）は真。問い 2 は、この 2 つの場合の範囲で真。一般の場合は証明も反例も得ていない。
- **最終の標的**: 2 点制約で定まる $L$、閉部分代数、閉ベクトル部分束について肯定（[D-L4]）。一般の閉線形部分空間は未決着。
- **退化の確認**: $\mu_n=\delta_{x_n}-\delta_{y_n}$、$x_n=(0,n)^\frown0^\omega$、$y_n=(1,n)^\frown0^\omega$ とする。
  - $\{x_n,y_n:n\in\mathbb N\}$ は閉離散な無限集合なので、コンパクト集合に含まれない。
  - $L$ は、$[(2)]$ の外で $0$ である関数の全体（$C_k([(2)],\mathbb R)\cong E$）を部分空間として含む。$E$ は $\mathbf 0$ で第一可算でない [L-0047](2) ので、$L$ も第一可算でなく、距離化可能でない。
  - この例で [L-0326] の (Γ) は破れる。$p=\mathbf 0$、$f=\mathbf 1$、$t=\mathbf 1_{[(0)]}$ とすると、$(1-t)p+tf=t$ は $x_n$ で $1$、$y_n$ で $0$ なので $L$ に属さない。

## 行き詰まった箇所（あれば）
1. **3 点以上の台が稠密に広がる場合の (S)**。残った主張は次のとおり。
   「$S_n\subseteq D$ は互いに素な有限集合で、無限個の $n$ で $|S_n|\ge3$、$\bigcup_nS_n$ はある円筒で稠密とする。$L$ を P1-M の空間とするとき、$\mathbf 0$ は $L$ で単一 CP 開近傍基を持つ。」
   - D-L3 の方法が止まる段は (H) である。$f(x)+f(y)=f(z)$ 型の制約は、$f$ に点ごとの係数を掛ける操作で保たれるとは限らない。保たれるのは、係数が各 $S_n$ 上で定数の場合である。
   - $A:=\{t\in C(\mathbb P):\text{全ての }n\text{ で }t\text{ は }S_n\text{ 上定数}\}$ とすると $A\cdot L\subseteq L$ なので、「剛でない全ての $s$ と全てのコンパクト集合 $C$ に対し、$C$ の点と $A$ で分離できる点 $p\in[s]$ がある」なら (S) が成り立つ見込みである（証明は書いていない）。
   - 困るのは、$[s]$ の全ての点が $A$ の意味で $C$ の点と同一視されるのに、$L$ の元は $[s]$ で $C$ 上の値に支配されない場合である。例の候補は $f(x_n)+f(x'_n)=f(c_n)$（$\{x_n\}$ は $[s]$ で稠密、$\{x_n'\}$ は別の円筒で稠密、$c_n\in C$）である。この $L$ が退化しないか、(S) が成り立つかは未確認。
2. **(S) の弱め方**。D-L2 の証明が $|g|\le|f|$ を使うのは、有限個の点と、剛な節の $\|\cdot\|_{[s]}$ と、$[t_i]\cap K_b$ の上だけである。線形の制約では、代わりに「有限集合 $Q$ 上で $|g|\le|f|$」という線形計画の形の条件になる。その成否を [s] の剛性と結びつける議論は得ていない。
3. **定理 C が示さないこと**。定理 C は $E$ 自身の放射的な近傍基についての主張で、個々の $L$ が $M_1$ かどうかは定めない。

## 探索の記録（短く）
- [L-0340] の $(R^G_{\mathbf 0})$ を直接確かめる方針: $L=\{f:f\text{ は互いに素な無限個の円筒 }[s_k]\text{ 上でそれぞれ定数で、}[s_k]\text{ の外の点 }c_k\text{ での値に等しい}\}$ を考えた。$c_k\in C$ なら、$C$ 上でほぼ $f$ に等しい $g\in L$ は $[s_k]$ 上でもほぼ $f$ に等しいので、$\inf_{[s_k]}|f|>\lambda$ のとき $s_k\in J$ に対する (2) は満たせない。これが、剛な節を別に扱う D-L2 の形に変えた理由である。
- 剛な節を木の葉として止め、そこで $\|f\|_{[s]}<\theta$ を課す形: 無限個の葉が 1 点に集まるとき、$W_b$ の開性の証明が書けなかった。判定 $L^k_s,N^k_s$ だけに $\|f\|_{[s]}$ を使い、(W1) は点 $z_s$ の値のままにして解消した。
- $E$ に放射的または凸な CP 閉近傍基を作り、全ての線形部分空間を一度に扱う方針: D-L6 のとおり、存在すれば最終の標的が肯定される。D-L8 で、存在しないことを示した。
- 台帳との照合: 一覧の範囲で「部分代数」「束」「斉次」「凸」「星型」を検索した。D-L4、D-L5、D-L8 と同じ主張は見つからない（長い主張は一覧では途中で切れている）。

## 形式化メモ
- D-L2 は [L-0267]（形式検証済み）と、有限列の木の上の再帰 $\kappa_f,\bar\kappa_f$ が中心である。剛・非剛の場合分けは `Classical` の判定になる。$\|f\|_{[s]}$ は剛な節でだけ有限なので、上限を実数でなく「全ての点で $\le\eta$」の形で書くと扱いやすい見込み。
- D-L4(1) には近似定理が要らない。(2)(3) には Weierstrass と束の形の Stone–Weierstrass が必要である（Mathlib の宣言名は検索していない）。
- 選択公理を、$D_s$ の番号づけ、$C_s,M_s$ の選択、D-L8 の再帰で使う。
- D-L8 は状態の依存再帰と許容幅の管理が重く、形式化の優先度は低い。
