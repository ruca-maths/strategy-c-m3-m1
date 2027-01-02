# 草稿 R21-P3

## 結果の分類
完全な証明（ただし、割り当てられた主張 `¬Proj.IsM1(X)` の証明ではなく、代替目標 (b) $\mathbf 0\in A_H(X)$ の証明）。

- $X=C_k(\mathbb P,\mathbb R)$ について $\mathbf 0\in A_H(X)$ を示す。`[L-0224]`(3) の順方向 (iv)⇒(i) と合わせると `Proj.IsM1(X)` となり、割り当てられた主張 `¬Proj.IsM1(X)` は**偽**である。
- これは主定理の肯定・否定のどちらの証明でもない。反例候補が一つ消えるだけである。
- 注意: 「$C_k(\mathbb P)$ は $M_1$ か」は `literature/SURVEY.md` §4 に未解決問題として載っている（Gartside–Reznichenko 2000）。その肯定的な答えになるので、とくに厳しい検証を求める。

## 目標（明示形）と SPEC との関係
$\mathbb N=\{0,1,2,\dots\}$、$\mathbb P=\mathbb N^{\mathbb N}$、$X=C_k(\mathbb P,\mathbb R)$（`[L-0047]`）。

**目標 (b)**: 開集合の単一 CP 族 $\mathcal U\subseteq\tau_X$ が存在して、(i) $\forall U\in\mathcal U$, $\mathbf 0\in U$、(ii) $\forall O\in\tau_X$, $(\mathbf 0\in O\Rightarrow\exists U\in\mathcal U,\ U\subseteq O)$。とくに $\mathbf 0\in A_H(X)$（$A_H$ は `[L-0184]`・`[L-0192]` の定義）。

SPEC との関係: 個別の $M_3$ 空間 $X$ が $M_1$ であることの証明であり、SPEC の $(P)$ とも $(\neg P)$ とも同値ではない。

## 概略
1. これまでの近傍族は、閾値がどの点でも同じなので、「値 1 の関数に高さ $1+1/m$ のバンプを足す」反例で壊れた。ここでは閾値を関数 $f$ に依存させる。
2. 木 $\mathbb N^{<\mathbb N}$ の各節 $s$ に「状態」$\kappa_f(s)\in\mathbb N$ を割り当て、閾値を $\theta_{\kappa_f(s)}$（$\theta_k=2-2^{-k}$）とする。状態が 1 上がるのは、$[s]$ の稠密点を番号順に見て、値が $1/2$ 未満の点（低い点）が、値が $\eta_k$ 以上の点（高い点）より先に現れたときである。
3. $W_b$ を「箱 $K_b$ に関する全節で、値が状態の閾値より小さい」関数の集合とする。$W_b$ は $\mathbf 0$ を含む開集合で、$B(\mathbf 0;K_b,2)$ に含まれる（D-L1）。
4. 閉包では、低い点をコンパクト集合の外に自由に置けるので、「緩い状態」$\bar\kappa_f$ が現れる。$f\in\mathrm{cl}(W_b)$ となるのは、箱の木 $T_b$ に「悪い節」がないとき、かつそのときに限る（D-L2, D-L4）。
5. 悪い節の集合が $\mathbb P$ の点 $x$ に集積すれば、$x$ の始切片の中にすでに悪い節がある（D-L3）。ここで $f$ の連続性と $\theta_k<\eta_k$ を使う。
6. 木の組合せ論（D-L5）により、悪い節のうち有限個だけで全ての $T_b$ を検査できる。よって $\{W_b\}$ は CP（D-L6）。
7. 縮小 $2^{-n}W_b$ を合わせると、$\mathbf 0$ の単一 CP 開近傍基になる（D-L7）。

## 共通の定義（D-定義）
以下の D-L1〜D-L7 はすべてこの定義を使う。

- $\mathbb N^{<\mathbb N}$、$[s]$、$x|_n$、$K_b:=\prod_i\{0,\dots,b(i)\}$ は `[L-0039]` の通り。$B(f;K,\varepsilon)$ は `[L-0047]` の通り。$s\subseteq t$ は「$s$ は $t$ の始切片」（等号を含む）、$s\subsetneq t$ は真の始切片。$f\in X$ と $n$ に対し「$[s]$ 上 $|f|>c$」は $\forall y\in[s],\ |f(y)|>c$ の意味。
- $z_s:=s^\frown0^\omega\in[s]$。$D:=\{z_s:s\in\mathbb N^{<\mathbb N}\}$ は可算で、どの $[s]$ でも稠密（$t\supseteq s$ なら $z_t\in[t]\subseteq[s]$）。$D_s:=D\cap[s]$ は可算無限集合である。各 $s$ に対し単射な番号づけ $D_s=\{y^s_0,y^s_1,\dots\}$ を一つ固定する（番号づけは任意でよい）。
- $\theta_k:=2-2^{-k}$、$\eta_k:=2-2^{-(k+1)}$（$k\in\mathbb N$）。よって $\theta_0=1$、$1\le\theta_k<\eta_k<2$、両者は $k$ について狭義増加、$\theta_k\to2$。
- $s\in\mathbb N^{<\mathbb N}$、$k\in\mathbb N$ に対し
 $$L_s^k:=\{f\in X:\exists n,\ |f(y^s_n)|<\tfrac12\ \land\ \forall i<n,\ |f(y^s_i)|<\eta_k\},$$
 $$N_s^k:=\{f\in X:\exists n,\ |f(y^s_n)|>\eta_k\ \land\ \forall i<n,\ |f(y^s_i)|>\tfrac12\}.$$
- **状態** $\kappa_f:\mathbb N^{<\mathbb N}\to\mathbb N$：$\kappa_f(\langle\rangle)=0$、$\kappa_f(s^\frown j)=\kappa_f(s)+1$（$f\in L_s^{\kappa_f(s)}$ のとき）、$=\kappa_f(s)$（それ以外）。
- **緩い状態** $\bar\kappa_f$：$\bar\kappa_f(\langle\rangle)=0$、$\bar\kappa_f(s^\frown j)=\bar\kappa_f(s)+1$（$f\notin N_s^{\bar\kappa_f(s)}$ のとき）、$=\bar\kappa_f(s)$（$f\in N_s^{\bar\kappa_f(s)}$ のとき）。
- $\mathbb B:=\{b\in\mathbb N^{\mathbb N}:\forall i,\ b(i)\le b(i+1)\}$（非減少列）。$b\in\mathbb B$ に対し $T_b:=\{s:\forall i<|s|,\ s(i)\le b(i)\}$。$T_b$ は始切片で閉じ、$s\in T_b\Rightarrow z_s\in K_b$、$x\in K_b\Rightarrow\forall n,\ x|_n\in T_b$。
- $W_b$ は次の2条件を満たす $f\in X$ の全体:
 - (W1) $\forall s\in T_b,\ |f(z_s)|<\theta_{\kappa_f(s)}$；
 - (W2) $\forall x\in K_b,\ \exists n\in\mathbb N,\ |f(x)|<\theta_{\kappa_f(x|_n)}$。
- $\mathrm{Bad}(f):=\{s\in\mathbb N^{<\mathbb N}:|f(z_s)|>\theta_{\bar\kappa_f(s)}\}$。

**基本事実**（すべての $s,k$ と $f\in X$ について）
- (F1) $L_s^k,N_s^k$ は $X$ の開集合。（各条件は有限個の点での狭義不等式で、点の評価 $f\mapsto f(y)$ は、$|g(y)-f(y)|<\varepsilon$ が $B(f;\{y\},\varepsilon)$ の条件なので任意の $f\in X$ で連続。$n$ について和をとる。）
- (F2) $L_s^k\cap N_s^k=\emptyset$。（$L$ の証人を $m$、$N$ の証人を $n$ とする。$n<m$ なら $|f(y_n)|<\eta_k$、$n>m$ なら $|f(y_m)|>\frac12$、$n=m$ なら $\eta_k<|f(y_n)|<\frac12$。いずれも矛盾。）
- (F3) $k\le k'$ なら $L_s^k\subseteq L_s^{k'}$、$N_s^{k'}\subseteq N_s^k$。（$\eta_k\le\eta_{k'}$。）
- (F4) $s\subseteq t$ なら $\kappa_f(s)\le\kappa_f(t)$、$\bar\kappa_f(s)\le\bar\kappa_f(t)$。（定義から。）

## 補題と証明

### D-L1（$W_b$ は $\mathbf 0$ の開近傍で、上から抑えられる）
- 主張: 記号は「共通の定義」の通り。任意の $b\in\mathbb B$ に対し、$W_b$ は $X$ の開集合で、$B(\mathbf 0;K_b,1)\subseteq W_b\subseteq B(\mathbf 0;K_b,2)$。
- 依存: `[L-0039]`, `[L-0047]`
- 証明:
 1. （左の包含）$|f|<1=\theta_0$ on $K_b$ とする。$s\in T_b$ なら $z_s\in K_b$ で $|f(z_s)|<\theta_0\le\theta_{\kappa_f(s)}$、ゆえに (W1)。(W2) は $n=0$ で成り立つ。
 2. （右の包含）(W2) と $\theta_k<2$ による。
 3. （開性）$f\in W_b$ とする。各 $x\in K_b$ に (W2) の $n_x$ をとり $k_x:=\kappa_f(x|_{n_x})$ とおく。$f$ の連続性から、$m_x\ge n_x$ と $\delta_x>0$ で $[x|_{m_x}]$ 上 $|f|<\theta_{k_x}-\delta_x$ となるものがある。
 4. $K_b$ はコンパクト（`[L-0039]`(3)）なので、有限個の $t_1,\dots,t_p$（$t_i=x_i|_{m_{x_i}}\in T_b$）で $K_b\subseteq\bigcup_i[t_i]$。$\delta_0:=\min_i\delta_{x_i}$ とおく（$K_b\ne\emptyset$ より $p\ge1$）。(F4) より $[t_i]$ 上 $|f|<\theta_{\kappa_f(t_i)}-\delta_0$。
 5. $H:=\{s:\exists i,\ s\subseteq t_i\}\subseteq T_b$ は始切片で閉じた有限集合。(F1) と有限性から、$f$ の開近傍 $O$ を、全ての $g\in O$ が次を満たすようにとれる: (a) $f\in L_s^{\kappa_f(s)}$ である全ての $s\in H$ で $g\in L_s^{\kappa_f(s)}$、(b) 全ての $s\in H$ で $|g(z_s)|<\theta_{\kappa_f(s)}$、(c) $K_b$ 上 $|g-f|<\delta_0$。
 6. $g\in O$、$s\in H$ なら $\kappa_g(s)\ge\kappa_f(s)$。$|s|$ の帰納法による: $s=\langle\rangle$ は自明。$s^\frown j\in H$ とし $\kappa_g(s)\ge\kappa_f(s)$ とする。$f\in L_s^{\kappa_f(s)}$ なら (a) と (F3) より $g\in L_s^{\kappa_f(s)}\subseteq L_s^{\kappa_g(s)}$ なので $\kappa_g(s^\frown j)=\kappa_g(s)+1\ge\kappa_f(s)+1=\kappa_f(s^\frown j)$。そうでなければ $\kappa_g(s^\frown j)\ge\kappa_g(s)\ge\kappa_f(s)=\kappa_f(s^\frown j)$。
 7. $g\in O$ は (W1) を満たす: $s\in H$ では (b) と手順 6。$s\in T_b\setminus H$ では、$z_s\in K_b$ がある $[t_i]$ に入るので $s,t_i$ は比較可能で、$s\notin H$ より $t_i\subsetneq s$。よって $|g(z_s)|<|f(z_s)|+\delta_0<\theta_{\kappa_f(t_i)}\le\theta_{\kappa_g(t_i)}\le\theta_{\kappa_g(s)}$。
 8. $g\in O$ は (W2) を満たす: $x\in K_b\cap[t_i]$ なら $n:=|t_i|$ で $|g(x)|<\theta_{\kappa_f(t_i)}\le\theta_{\kappa_g(x|_n)}$。ゆえに $f\in O\subseteq W_b$。∎

### D-L2（悪い節は、$b$ によらない近傍で $W_b$ から分離される）
- 主張: 記号は「共通の定義」の通り。任意の $f\in X$ と任意の $s\in\mathrm{Bad}(f)$ に対し、$f$ の開近傍 $V_s$ が存在して、$s\in T_b$ である**全ての** $b\in\mathbb B$ について $V_s\cap W_b=\emptyset$。
- 依存: なし（(F1)〜(F3) のみ）
- 証明:
 1. $s_i:=s|_i$（$0\le i\le|s|$）、$k_i:=\bar\kappa_f(s_i)$ とおき、
 $$V_s:=\{g\in X:|g(z_s)|>\theta_{k_{|s|}}\}\cap\bigcap\{N_{s_i}^{k_i}:i<|s|,\ f\in N_{s_i}^{k_i}\}.$$
 有限個の開集合の共通部分なので開（(F1)）で、$s\in\mathrm{Bad}(f)$ より $f\in V_s$。$V_s$ の定義に $b$ は現れない。
 2. $g\in V_s$ なら、全ての $i\le|s|$ で $\kappa_g(s_i)\le k_i$。帰納法: $i=0$ は $0\le0$。$i<|s|$ で $\kappa_g(s_i)\le k_i$ とする。$f\notin N_{s_i}^{k_i}$ なら $k_{i+1}=k_i+1\ge\kappa_g(s_i)+1\ge\kappa_g(s_{i+1})$。$f\in N_{s_i}^{k_i}$ なら $k_{i+1}=k_i$ であり、(F3) より $g\in N_{s_i}^{k_i}\subseteq N_{s_i}^{\kappa_g(s_i)}$、(F2) より $g\notin L_{s_i}^{\kappa_g(s_i)}$ なので $\kappa_g(s_{i+1})=\kappa_g(s_i)\le k_{i+1}$。
 3. ゆえに $g\in V_s$ なら $|g(z_s)|>\theta_{k_{|s|}}\ge\theta_{\kappa_g(s)}$。$s\in T_b$ なら (W1) が破れ、$g\notin W_b$。∎

### D-L3（悪い節の集積）
- 主張: 記号は「共通の定義」の通り。$f\in X$、$x\in\mathbb P$ とし、全ての $n\in\mathbb N$ で $x|_n\notin\mathrm{Bad}(f)$ とする。このとき
 - (1) ある $n\in\mathbb N$ で $|f(x)|<\theta_{\bar\kappa_f(x|_n)}$；
 - (2) ある $n\in\mathbb N$ が存在して、$x|_n\subseteq s$ である全ての $s$ について $s\notin\mathrm{Bad}(f)$。
- 依存: `[L-0039]`(1)
- 証明: $k_n:=\bar\kappa_f(x|_n)$ とおく。(F4) より非減少。
 1. （(1)、$|f(x)|<1$ の場合）$\theta_{k_0}=\theta_0=1$ なので $n=0$ でよい。
 2. （(1)、$|f(x)|\ge1$ の場合）連続性から $n_0$ を、$[x|_{n_0}]$ 上 $|f|>\frac12$ となるようにとる。
 3. $\{k_n\}$ は非有界である。有界とすると、ある $n_1$ と $k$ で $\forall n\ge n_1$, $k_n=k$。定義より $\forall n\ge n_1$, $f\in N_{x|_n}^k$ なので、$y\in D_{x|_n}\subseteq[x|_n]$ で $|f(y)|>\eta_k$ のものがある。$n\to\infty$ として $|f(x)|\ge\eta_k$。一方、$x|_n\notin\mathrm{Bad}(f)$ より $|f(z_{x|_n})|\le\theta_k$ で、$z_{x|_n}\to x$ より $|f(x)|\le\theta_k<\eta_k$。矛盾。
 4. $|f(x)|<2$ である。手順 3 より、ある $n\ge n_0$ で $k_{n+1}=k_n+1$、すなわち $f\notin N_{x|_n}^{k_n}$。$[x|_n]$ 上では $|f|>\frac12$ なので、もし $|f(y^{x|_n}_i)|>\eta_{k_n}$ となる $i$ があれば、それが $N_{x|_n}^{k_n}$ の証人になって矛盾する。よって $D_{x|_n}$ 上 $|f|\le\eta_{k_n}$ で、$D_{x|_n}$ の $[x|_n]$ での稠密性から $|f(x)|\le\eta_{k_n}<2$。
 5. $k_n\to\infty$ と $\theta_k\to2$ より、ある $n$ で $|f(x)|<\theta_{k_n}$。(1) が示された。
 6. （(2)）(1) の $n'$ をとり $k:=k_{n'}$ とする。連続性から $n\ge n'$ で、$[x|_n]$ 上 $|f|<\theta_k$ となるものがある。$x|_n\subseteq s$ なら $z_s\in[x|_n]$ なので $|f(z_s)|<\theta_k\le\theta_{\bar\kappa_f(s)}$（(F4)）、すなわち $s\notin\mathrm{Bad}(f)$。∎

### D-L4（悪い節がなければ閉包に入る）
- 主張: 記号は「共通の定義」の通り。$f\in X$、$b\in\mathbb B$、$T_b\cap\mathrm{Bad}(f)=\emptyset$ ならば $f\in\mathrm{cl}_X(W_b)$。
- 依存: `[D-L3]`, `[L-0039]`, `[L-0047]`
- 証明: コンパクト集合 $M_0\subseteq\mathbb P$ と $\varepsilon>0$ を任意にとり、$W_b\cap B(f;M_0,\varepsilon)\ne\emptyset$ を示す。
 1. $M:=M_0\cup K_b$ はコンパクトで空でない。$\eta\in(0,1)$ を $\eta\cdot\sup_M|f|<\varepsilon$ となるようにとる。（この $\eta$ は添字のない実数で、$\eta_k$ とは別。）
 2. 各 $x\in K_b$ で、全ての $n$ について $x|_n\in T_b$ なので $x|_n\notin\mathrm{Bad}(f)$。`[D-L3]`(1) と連続性と (F4) から、ある $m_x$ で $[x|_{m_x}]$ 上 $|f|<\theta_{\bar\kappa_f(x|_{m_x})}$。コンパクト性から有限個の $t_1,\dots,t_p\in T_b$ で、$K_b\subseteq\bigcup_i[t_i]$ かつ $[t_i]$ 上 $|f|<\theta_{\bar\kappa_f(t_i)}$ となるものがある。$H:=\{s:\exists i,\ s\subseteq t_i\}\subseteq T_b$ は始切片で閉じた有限集合。
 3. $j_s:=\bar\kappa_f(s)$、$H_1:=\{s\in H:f\notin N_s^{j_s}\}$ とおく。$s\in H_1$ は次のどちらか一方を満たす。
 - (α) ある $i$ で $|f(y^s_i)|\notin(\frac12,\eta_{j_s}]$。このとき最小の $i$ を $n$ とすると、$i<n$ では $\frac12<|f(y^s_i)|\le\eta_{j_s}$。$|f(y^s_n)|>\eta_{j_s}$ なら $f\in N_s^{j_s}$ となって矛盾するので、$|f(y^s_n)|\le\frac12$。
 - (β) 全ての $i$ で $\frac12<|f(y^s_i)|\le\eta_{j_s}$。
 4. (β) の各 $s\in H_1$ に対し $p_s\in D_s\setminus M$ をとる。これは存在する: $M\subseteq K_c$ となる $c\in\mathbb N^{\mathbb N}$ をとれば（`[L-0039]`(3)）、$s^\frown(c(|s|)+1)^\frown0^\omega\in D_s\setminus K_c$。$M$ は閉なので、clopen な $U_s\ni p_s$ で $U_s\cap M=\emptyset$ となるものがある。$U$ をこれら有限個の $U_s$ の和（なければ $\emptyset$）とする。$U$ は clopen で $U\cap M=\emptyset$。
 5. $g:=(1-\eta)f\cdot\mathbf 1_{\mathbb P\setminus U}$ とおく。$U$ が clopen なので $g\in X$。全ての $y\in\mathbb P$ で $|g(y)|\le(1-\eta)|f(y)|$。$M$ 上では $g=(1-\eta)f$ なので $|g-f|\le\eta\sup_M|f|<\varepsilon$、よって $g\in B(f;M_0,\varepsilon)$。
 6. $s\in H_1$ なら $g\in L_s^{j_s}$。(α) では $|g(y^s_n)|\le(1-\eta)/2<\frac12$ で、$i<n$ では $|g(y^s_i)|\le(1-\eta)\eta_{j_s}<\eta_{j_s}$。(β) では $p_s=y^s_n$ となる $n$ について $g(y^s_n)=0$ で、$i<n$ では同じ評価が成り立つ。
 7. $s\in H$ なら $\kappa_g(s)\ge\bar\kappa_f(s)$。帰納法: $s^\frown j\in H$、$\kappa_g(s)\ge j_s$ とする。$s\in H_1$ なら手順 6 と (F3) より $g\in L_s^{\kappa_g(s)}$ で、$\kappa_g(s^\frown j)=\kappa_g(s)+1\ge j_s+1=\bar\kappa_f(s^\frown j)$。$s\notin H_1$ なら $\bar\kappa_f(s^\frown j)=j_s\le\kappa_g(s)\le\kappa_g(s^\frown j)$。
 8. (W1): $s\in H$ なら、$s\in T_b\setminus\mathrm{Bad}(f)$ より $|g(z_s)|\le(1-\eta)|f(z_s)|\le(1-\eta)\theta_{j_s}<\theta_{j_s}\le\theta_{\kappa_g(s)}$。$s\in T_b\setminus H$ なら、`[D-L1]` の手順 7 と同じ理由（$z_s\in K_b$ がある $[t_i]$ に入り、$s\notin H$）で $t_i\subsetneq s$ となり、$|g(z_s)|\le|f(z_s)|<\theta_{\bar\kappa_f(t_i)}\le\theta_{\kappa_g(t_i)}\le\theta_{\kappa_g(s)}$。
 9. (W2): $x\in K_b\cap[t_i]$ なら $n=|t_i|$ で $|g(x)|\le|f(x)|<\theta_{\bar\kappa_f(t_i)}\le\theta_{\kappa_g(x|_n)}$。
 10. ゆえに $g\in W_b\cap B(f;M_0,\varepsilon)$。∎

### D-L5（有限個の節による検査）
- 主張: $\mathbb B$, $T_b$ は「共通の定義」の通り。$A\subseteq\mathbb N^{<\mathbb N}$ が次を満たすとする: (∗) 任意の $x\in\mathbb P$ に対し、「全ての $n$ で $\{s\in A:x|_n\subseteq s\}$ が無限集合」ならば、ある $n$ で $x|_n\in A$。このとき、有限集合 $F\subseteq A$ が存在して、全ての $b\in\mathbb B$ について $T_b\cap A\ne\emptyset\Rightarrow T_b\cap F\ne\emptyset$。
- 依存: なし
- 証明:
 1. $A$ が有限（空を含む）なら $F:=A$。以下 $A=\{a_0,a_1,\dots\}$（単射な番号づけ）とし、結論を否定する。各 $m$ について $F=\{a_0,\dots,a_m\}$ は条件を満たさないので、$b_m\in\mathbb B$ と $s_m\in T_{b_m}\cap A$ で、$a_0,\dots,a_m\notin T_{b_m}$ となるものがある。
 2. $s_m=a_j$ なら $j>m$ なので、各 $a_j$ が $s_m$ として現れる $m$ は有限個である。部分列をとり、$s_m$（$m\in I$、$I\subseteq\mathbb N$ は無限）は互いに異なるとしてよい。
 3. 場合1: 全ての $i\in\mathbb N$ で $\{s_m(i):m\in I,\ |s_m|>i\}$ が有界。$S:=\{s_m:m\in I\}$ は無限集合で、各長さの始切片は有限通りしかない。よって $x|_0=\langle\rangle$ から始めて、「$x|_n\subseteq s$ である $s\in S$ が無限個」を保って $x(n)$ を順に選べる（$x|_n$ を始切片に持つ無限個の元のうち $x|_n$ 自身は高々1個で、残りの $n$ 番目の値は有限通りなので、鳩の巣原理が使える）。$S\subseteq A$ なので (∗) より、ある $n$ で $x|_n=a_j\in A$。$x|_n\subseteq s_m$ となる $m\in I$ は無限個あるので、$m\ge j$ のものをとると、$T_{b_m}$ が始切片で閉じることから $a_j\in T_{b_m}$。これは手順 1 に矛盾。
 4. 場合2: ある $i$ で上の集合が非有界。そのような最小の $i$ を $i_0$ とする。無限集合 $I'\subseteq I$ を、$m\in I'$ で $|s_m|>i_0$ かつ $m\to\infty$ のとき $s_m(i_0)\to\infty$ となるようにとる。$i<i_0$ の座標は有界なので、さらに部分列をとり、$s_m|_{i_0}=u$ は $m\in I'$ によらないとしてよい。
 5. $m_0\in I'$ を一つとり $s_{m_0}=a_j$、$c:=\max_i a_j(i)$ とする。$m\in I'$ を、$m\ge j$ かつ $s_m(i_0)\ge c$ となるようにとる。$i<i_0$ では $a_j(i)=u(i)=s_m(i)\le b_m(i)$。$i_0\le i<|a_j|$ では、$b_m$ の非減少性から $b_m(i)\ge b_m(i_0)\ge s_m(i_0)\ge c\ge a_j(i)$。よって $a_j\in T_{b_m}$ となり、$m\ge j$ なので手順 1 に矛盾。
 6. 二つの場合は網羅的なので、結論が成り立つ。∎

### D-L6（$\{W_b\}$ は単一 CP）
- 主張: 記号は「共通の定義」の通り。$\{W_b:b\in\mathbb B\}$ は $X$ の単一 CP 開族である。
- 依存: `[D-L1]`, `[D-L2]`, `[D-L3]`, `[D-L4]`, `[D-L5]`
- 証明:
 1. 開性は `[D-L1]`。$\mathbb B'\subseteq\mathbb B$ を任意の部分集合、$f\in X\setminus\bigcup_{b\in\mathbb B'}\mathrm{cl}_X(W_b)$ とする。$f\notin\mathrm{cl}_X(\bigcup_{b\in\mathbb B'}W_b)$ を示せば十分である（逆の包含は常に成り立つ）。
 2. `[D-L4]` の対偶から、全ての $b\in\mathbb B'$ で $T_b\cap\mathrm{Bad}(f)\ne\emptyset$。
 3. $A:=\mathrm{Bad}(f)$ は `[D-L5]` の (∗) を満たす。実際、全ての $n$ で $x|_n\notin A$ なら、`[D-L3]`(2) より、ある $n$ で $\{s\in A:x|_n\subseteq s\}=\emptyset$ となり、無限集合ではない。
 4. `[D-L5]` の有限集合 $F\subseteq\mathrm{Bad}(f)$ と `[D-L2]` の $V_s$（$s\in F$）をとり、$V:=\bigcap_{s\in F}V_s$ とおく（$F=\emptyset$ なら $V:=X$）。$V$ は $f$ の開近傍。
 5. $b\in\mathbb B'$ なら手順 2 より $T_b\cap F$ の元 $s$ があり、`[D-L2]` より $V\cap W_b\subseteq V_s\cap W_b=\emptyset$。よって $V\cap\bigcup_{b\in\mathbb B'}W_b=\emptyset$。∎

### D-L7（$\mathbf 0$ の単一 CP 開近傍基）
- 主張: 記号は「共通の定義」の通り。$D=\{d_0,d_1,\dots\}$ を $D$ の番号づけとし、$J:=\{(n,b)\in\mathbb N\times\mathbb B:d_0,\dots,d_n\in K_b\}$、$cW:=\{cg:g\in W\}$ とおく。$\mathcal U:=\{2^{-n}W_b:(n,b)\in J\}$ は、$X$ における $\mathbf 0$ の単一 CP 開近傍基である。
- 依存: `[D-L1]`, `[D-L6]`, `[L-0039]`, `[L-0047]`
- 証明:
 1. $c>0$ に対し $g\mapsto cg$ は $X$ の自己同相写像である（$B(f;K,\varepsilon)$ を $B(cf;K,c\varepsilon)$ に移す）。よって `[D-L1]` より各 $2^{-n}W_b$ は $\mathbf 0$ を含む開集合で、$2^{-n}W_b\subseteq B(\mathbf 0;K_b,2^{1-n})$。また `[D-L6]` より、各 $n$ で $\{2^{-n}W_b:b\in\mathbb B\}$ は単一 CP。
 2. （近傍基）$\mathbf 0\in O\in\tau_X$ とし、$B(\mathbf 0;K,\varepsilon)\subseteq O$ となるコンパクトな $K$ と $\varepsilon>0$ をとる。$2^{1-n}<\varepsilon$ となる $n$ をとる。$K\cup\{d_0,\dots,d_n\}$ はコンパクトなので `[L-0039]`(3) よりある $K_{b'}$ に含まれ、$b(i):=\max_{j\le i}b'(j)$ とすれば $b\in\mathbb B$、$K_{b'}\subseteq K_b$。$(n,b)\in J$ で、$2^{-n}W_b\subseteq B(\mathbf 0;K_b,2^{1-n})\subseteq O$。
 3. （CP）$\mathcal S\subseteq\mathcal U$、$f\in\mathrm{cl}_X(\bigcup\mathcal S)$ とし、ある $U\in\mathcal S$ で $f\in\mathrm{cl}_X(U)$ を示す。$\mathcal S\ne\emptyset$ である。各 $U\in\mathcal S$ に表示 $U=2^{-n_U}W_{b_U}$、$(n_U,b_U)\in J$ を一つ選ぶ。
 4. $f=\mathbf 0$ なら、任意の $U\in\mathcal S$ が $\mathbf 0\in U$ を満たす。
 5. $f\ne\mathbf 0$ なら、$D$ の稠密性から $c:=|f(d_i)|>0$ となる $i$ がある。$N\ge i$ を $2^{1-N}<c/2$ となるようにとる。$n_U\ge N$ である $U\in\mathcal S$ では $d_i\in K_{b_U}$ なので、$g\in U$ なら $|g(d_i)|<2^{1-n_U}<c/2$。よって $f$ の開近傍 $\{g:|g(d_i)|>c/2\}$ は、そのような $U$ のどれとも交わらない。
 6. したがって $f\in\mathrm{cl}_X\bigl(\bigcup_{n<N}\bigcup\{U\in\mathcal S:n_U=n\}\bigr)$。有限和の閉包は閉包の和なので、ある $n<N$ で $f\in\mathrm{cl}_X(\bigcup\{U\in\mathcal S:n_U=n\})$。手順 1 の CP 性から、ある $U\in\mathcal S$ で $f\in\mathrm{cl}_X(U)$。∎

## 目標の証明（または反例）
**定理（目標 (b)）** $\mathbf 0\in A_H(X)$。
- `[D-L7]` の $\mathcal U$ は $X$ の単一 CP 開族で、全ての $U\in\mathcal U$ で $\mathbf 0\in U\subseteq\mathrm{cl}_X(U)$、かつ $\mathbf 0$ の任意の開近傍はある $U\in\mathcal U$ を含む。これは $A_H$ の定義そのものである。∎

**系** `Proj.IsM1(X)`。
- `[L-0224]`(3) の (iv)⇒(i)（順方向のみ使用）。内容は次の通り: 平行移動 $T_f(g)=g+f$ により全ての点 $f\in X$ が単一 CP 開近傍基 $\{f+U:U\in\mathcal U\}$ を持ち、`[L-0047]`(2) より $X$ は $M_3$ なので、`[L-0151]`(1) の順方向から $M_1$。∎

したがって、割り当てられた主張 `¬Proj.IsM1(X)` は偽である。(c) $A_H(X)=\emptyset$ も偽である。

**既存の反例との照合**（証明には使わない）
- `[X-0007]` の $f$（$[1^m2]$ 上で $1+1/m$、他で $1$）では、根で $f(0^\omega)=1\le\theta_0$、$|f|$ の値は $1$ と、$m\ge1$ での $1+1/m$。$m=1$ の値 $2$ は $\eta_0=\frac32$ を超えるので $f\in N_{\langle\rangle}^0$ となり得て、そのときは根で状態が上がらず、節 $(1,2)$ などが悪い節になる。しかし、`[D-L5]` により有限個の悪い節で全ての $T_b$ が検査される。$m\ge2$ のバンプだけなら根で状態が 1 に上がり、長さ1以上の節の閾値は $\theta_1=\frac32$ 以上なので、悪い節はなく、全ての $b$ で $f\in\mathrm{cl}(W_b)$。どちらでも CP は破れない。
- `[L-0260]`(1) の仮定 (ii) は、$W_b$ では成り立たない。定数 $c\in[1,2)$ の関数は、根で $|f(0^\omega)|\ge\theta_0$ となり (W1) を破る。

## 行き詰まった箇所（あれば）
目標 (b) の証明には、未完の箇所はない。次の点は示していない。
- 主定理 $(P)$・$(\neg P)$ のどちらも示していない。
- 他の $M_3$ 空間に同じ構成が使えるかは調べていない。この証明は、$\mathbb P$ の木構造（非減少な箱の族 $\mathbb B$ と `[D-L5]`）と、値域 $\mathbb R$ の順序・縮小 $f\mapsto(1-\eta)f$ を使っている。
- Chen–Wang（arXiv:1809.03763）の主張との関係は調べていない。

## 探索の記録（短く）
- 最初は `¬IsM1(X)` を目指した。一様収束位相（完備距離化可能で、$\tau_X$ より細かい）での Baire の議論から、単一 CP 閉族はある一様開な稠密集合の上で局所的に自明（小さな一様球を含むか、交わらないか）になる、という見通しを得た。
- 入れ子の円筒の上で値を臨界値まで上げていく対角線化も試した。$W_x$ が「$\mathrm{cl}_X(W_x)$ が $W_x$ の一様閉包に一致する」型なら矛盾が出る見込みだったが（詳細は未検証）、境界 $\partial W_x$ が一様球を含む場合に止まった。
- 止まる理由を調べると、「遠方の点で大きく値を下げたときだけ閾値が上がる」族には、この対角線化が効かないと分かった。連続関数では、1点の近くで大きな低下が無限回は起こらない。これがそのまま $W_b$ の定義になった。
- 捨てた中間案: 状態を上げず、$[s]$ の最初の決定点の高低だけで判定する族。箱の点の近くに無限個の節が集まり、実効的な閾値が一定値に戻ってしまう。閾値 $\theta_k$ を状態とともに上げることで解消した。

## 形式化メモ
- 位相に関する部分は、有限個の点での狭義不等式と $K_b$ のコンパクト性だけである。`[D-L5]` と (F1)〜(F4)・`[D-L2]` は、ほぼ組合せ論で形式化しやすい見込み。
- $\kappa_f$、$\bar\kappa_f$ は `List ℕ` か「$x$ と長さ $n$」についての再帰で定義する。$D_s$ の番号づけは、$D$ の代わりに $t\mapsto z_{s^\frown t}$（`Encodable (List ℕ)`）を使うと簡単になる（重複があっても `[D-L1]`〜`[D-L4]` の議論は変わらない見込み。未確認）。
- $C_k(\mathbb P,\mathbb R)$ は Mathlib の `C(ℕ → ℕ, ℝ)`（コンパクト開位相）に当たる。近傍基の補題名は未確認。
- 難所は、系で使う `[L-0151]`(1) までの依存連鎖（`[L-0143]`・`[L-0074]`・`[L-0073]` ほか）と、`[L-0047]` の $M_3$ 性の形式化である。
