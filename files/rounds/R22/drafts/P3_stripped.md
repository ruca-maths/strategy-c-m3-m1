# 草稿 R22-P3

## 結果の分類
部分結果（標的の反例は得ていない。(ア)(イ) も示していない）

## 目標（明示形）と SPEC との関係
$\mathbb P=\mathbb N^{\mathbb N}$、$Z:=C_k(\mathbb P,\mathbb R)$（コンパクト開位相、`[L-0047]`）とする。

- **標的**：閉集合 $F\subseteq Z$ で、部分空間 $F$ が `¬Proj.IsM1(F)` を満たすものが存在する。`[L-0005]` より $F$ は $M_3$ なので、示せれば SPEC の $(\neg P)$ が従う（標的は $(\neg P)$ より強い）。
- **(ア)**：全ての閉集合 $F\subseteq Z$ が $M_1$。示せれば $Z$ の部分空間は候補から外れるが、SPEC の主張は決まらない。
- **この草稿で証明したこと**：
  1. $F$ が点 $p$ で「縮小・切り貼り条件」$(S_p)$ を満たせば、$p$ は $F$ で単一 CP 開近傍基を持つ。とくに $\{f:\alpha\le f\le\beta\}$ の形の $F$ は全て $M_1$ で、$F_{[0,1]}\subseteq Z$ も $M_1$ である（D-L1、D-L2）。
  2. $Z$ の閉部分空間が (N) を満たすなら、$Z$ で疎で、$(S_p)$ はその部分空間の稠密な点集合で破れる（D-L3）。
  3. $Z$ は $F_\sigma$-距離化可能でない。したがって `[L-0265]`(3) から (ア) を出す道は使えない（D-L4）。
  4. $Z$ の全部分空間が $M_1$ になるための十分条件（局所有限還元的な近傍基）と、`[L-0268]` の $\{W_b\}$ がそれを満たさず、ある閉部分空間への跡が CP でないこと（D-L5、D-L6）。
  5. $Z$ から $C_k(\mathbb P,\mathbb Z)$ への、一様誤差 1 以下の上半連続コンパクト値近似は存在しない（D-L7）。

2〜5 は (ア) の証明でも反例でもない。

## 概略（5〜10行）
`[L-0268]` の CP 性の証明で、関数を作り変えるのは 1 か所だけである（$g=(1-\eta)f\cdot\mathbf 1_{\mathbb P\setminus U}$）。この操作が $F$ の中で（点 $p$ を中心に）できれば、跡 $F\cap(p+2^{-n}W_b)$ が $p$ の単一 CP 開近傍基になる。これが D-L1 で、順序区間は条件を満たす。よって $F_{[0,1]}\subseteq Z$ は候補から外れる。
$Z$ は sequential fan 型の空間 $E$ の可算冪 $E^{\mathbb N}$ を閉部分空間に含む。$E^{\mathbb N}$ は Baire で、空でない開集合がどれも距離化可能でないので、$Z$ は $F_\sigma$-距離化可能でない。
(ア) の自然な証明法は二つある。跡をとっても CP 性が壊れない近傍基を作ることと、$Z$ を $M_0$ 空間の完全像として表すことである。前者は D-L5 で十分条件として定式化した。$W_b$ 自身はそれを満たさない（D-L6）。後者について、整数値関数による最も直接的な符号化は存在しない（D-L7）。
$(S_p)$ が破れる閉部分空間が $M_1$ かどうかは、一般には決められなかった。

## 補題と証明

**共通の記号**（各主張で再掲する）。$\mathbb N=\{0,1,\dots\}$。有限列 $s$ の長さを $|s|$、連結を $s^\frown j$、円筒を $[s]$、$x|_n$ を長さ $n$ の始切片、$K_b=\prod_i\{0,\dots,b(i)\}$ とする（`[L-0039]`）。$z_s:=s^\frown0^\omega$。$B(f;K,\varepsilon)=\{g\in Z:\forall x\in K,\ |g(x)-f(x)|<\varepsilon\}$ は $f$ の基本近傍である（`[L-0047]`(2)）。

### D-L1
- **主張**: $Z=C_k(\mathbb P,\mathbb R)$、$F\subseteq Z$ を任意の部分集合（閉でなくてよい）、$p\in F$、$r\in(0,\infty]$ とする。次を仮定する。

  $(S_p)$ 全ての $f\in F$、コンパクト集合 $M\subseteq\mathbb P$、$U\cap M=\emptyset$ である clopen 集合 $U\subseteq\mathbb P$（空を許す）、$\varepsilon>0$、有限集合 $Q\subseteq\mathbb P$ に対し、次を満たす $g\in F$ が存在する。
  (i) $U$ 上 $g=p$。
  (ii) $M$ 上 $|g-f|<\varepsilon$。
  (iii) $\mathbb P$ 上 $|g-p|\le|f-p|$。
  (iv) $q\in Q$、$0<|f(q)-p(q)|<r$ なら $|g(q)-p(q)|<|f(q)-p(q)|$。

  このとき $p$ は部分空間 $F$ で単一 CP 開近傍基を持つ（$p\in C_{\rm CP}(F)$、定義は `[L-0188]`）。
- **依存**: `[L-0039]`、`[L-0047]`、`[L-0267]`、`[L-0268]`（証明の内部も使う）
- **証明**: `[L-0268]` の記号 $\theta_k,\eta_k,D,D_s=\{y^s_0,y^s_1,\dots\},L^k_s,N^k_s,\kappa_f,\bar\kappa_f,\mathrm{Bad}(f),\mathbb B,T_b,W_b$ をそのまま使う。$\frac12<1\le\theta_k<\eta_k<2$ である。$c>0$ を $2c\le r$ を満たす数とする。
  1. （跡の閉包に入る十分条件）$b\in\mathbb B$、$f\in F$、$u:=(f-p)/c$ とする。$T_b\cap\mathrm{Bad}(u)=\emptyset$ ならば $f\in\operatorname{cl}_F(F\cap(p+cW_b))$ であることを、2〜7 で示す。コンパクト集合 $M_0$ と $\varepsilon>0$ を任意にとり、$M:=M_0\cup K_b$ とおく。
  2. `[L-0268]` の証明 16・17 を $u$ に適用する（どちらも $f\in X$ と $T_b\cap\mathrm{Bad}(f)=\emptyset$ しか使わない）。有限個の $t_i\in T_b$ があって、$K_b\subseteq\bigcup_i[t_i]$、$[t_i]$ 上 $|u|<\theta_{\bar\kappa_u(t_i)}$ となる。$H:=\{s:\exists i,\ s\subseteq t_i\}\subseteq T_b$ は始切片で閉じた有限集合である。$j_s:=\bar\kappa_u(s)$ とおく。$H_1:=\{s\in H:u\notin N^{j_s}_s\}$ の各 $s$ は次のどちらかを満たす。
     - (α) ある $n_s$ で $|u(y^s_{n_s})|\le\frac12$、かつ $i<n_s$ では $\frac12<|u(y^s_i)|\le\eta_{j_s}$。
     - (β) 全ての $i$ で $\frac12<|u(y^s_i)|\le\eta_{j_s}$。
  3. (β) の各 $s$ について、`[L-0268]` の証明 18 と同じく点 $p_s\in D_s\setminus M$ と clopen 集合 $U_s\ni p_s$（$U_s\cap M=\emptyset$）をとり、$p_s=y^s_{n_s}$ で $n_s$ を定める。$U$ をこれら有限個の $U_s$ の和とする。$U$ は clopen で $U\cap M=\emptyset$。$Q:=\{z_s:s\in H\}\cup\{y^s_i:s\in H_1,\ i\le n_s\}$ は有限集合である。
  4. $(S_p)$ をこの $f,M,U,\varepsilon,Q$ に適用して $g\in F$ を得る。$v:=(g-p)/c\in Z$ とおく。(iii) より $|v|\le|u|$。$q\in Q$、$0<|u(q)|<2$ なら $0<|f(q)-p(q)|<2c\le r$ なので、(iv) より $|v(q)|<|u(q)|$。
  5. $s\in H_1$ なら $v\in L^{j_s}_s$。$i<n_s$ では $0<|u(y^s_i)|\le\eta_{j_s}<2$ なので、4 より $|v(y^s_i)|<\eta_{j_s}$。$i=n_s$ では、(α) のとき $u(y^s_{n_s})=0$ なら $v(y^s_{n_s})=0$、そうでなければ 4 より $|v(y^s_{n_s})|<|u(y^s_{n_s})|\le\frac12$。(β) のとき (i) より $v(p_s)=0$。いずれも $|v(y^s_{n_s})|<\frac12$ である。
  6. $s\in H$ なら $\kappa_v(s)\ge\bar\kappa_u(s)$。`[L-0268]` の証明 21 と同じ $|s|$ の帰納法である。$s=\langle\rangle$ では両辺 0。$s^\frown j\in H$、$\kappa_v(s)\ge j_s$ とする。$s\in H_1$ なら、5 と $L^{j_s}_s\subseteq L^{\kappa_v(s)}_s$ より $\kappa_v(s^\frown j)=\kappa_v(s)+1\ge j_s+1=\bar\kappa_u(s^\frown j)$。$s\in H\setminus H_1$ なら $\bar\kappa_u(s^\frown j)=j_s\le\kappa_v(s)\le\kappa_v(s^\frown j)$。
  7. $v\in W_b$ である。
     - (W1)、$s\in H$：$s\in T_b\setminus\mathrm{Bad}(u)$ より $|u(z_s)|\le\theta_{j_s}<2$。$u(z_s)=0$ なら $v(z_s)=0$、そうでなければ 4 で狭義に小さくなるので、$|v(z_s)|<\theta_{j_s}\le\theta_{\kappa_v(s)}$。
     - (W1)、$s\in T_b\setminus H$：$z_s\in K_b$ はある $[t_i]$ に入る。$s,t_i$ はともに $z_s$ の始切片で、$s\notin H$ なので $t_i\subsetneq s$。よって $|v(z_s)|\le|u(z_s)|<\theta_{\bar\kappa_u(t_i)}\le\theta_{\kappa_v(t_i)}\le\theta_{\kappa_v(s)}$。
     - (W2)：$x\in K_b\cap[t_i]$ なら $|v(x)|\le|u(x)|<\theta_{\bar\kappa_u(t_i)}\le\theta_{\kappa_v(x|_{|t_i|})}$。

     したがって $g=p+cv\in F\cap(p+cW_b)$ で、(ii) と $M_0\subseteq M$ より $g\in B(f;M_0,\varepsilon)$。1 が示された。
  8. （跡の CP 性）$\mathbb B'\subseteq\mathbb B$、$f\in F\setminus\bigcup_{b\in\mathbb B'}\operatorname{cl}_F(F\cap(p+cW_b))$、$u=(f-p)/c$ とする。1 の対偶より、全ての $b\in\mathbb B'$ で $T_b\cap\mathrm{Bad}(u)\ne\emptyset$。`[L-0268]` の証明 25・26 はこの条件だけから、$u$ の開近傍 $V$ で全ての $b\in\mathbb B'$ について $V\cap W_b=\emptyset$ となるものを与える（$\mathrm{Bad}(u)$ が `[L-0267]` の (∗) を満たすことと、証明 7〜9 の開集合 $V_s$ による）。$h\mapsto p+ch$ は $Z$ の自己同相なので、$F\cap(p+cV)$ は $f$ の $F$ での開近傍で、全ての $F\cap(p+cW_b)$（$b\in\mathbb B'$）と交わらない。よって $\{F\cap(p+cW_b):b\in\mathbb B\}$ は $F$ で CP である。
  9. （近傍基）$D=\{d_0,d_1,\dots\}$ と番号づけ、$2^{1-n_0}\le r$ となる $n_0\in\mathbb N$ を固定する。
     $$\mathcal U:=\{F\cap(p+2^{-n}W_b):n\ge n_0,\ b\in\mathbb B,\ d_0,\dots,d_n\in K_b\}$$
     とおく。`[L-0268]`(1) より、各元は $p$ を含む $F$ の開集合で、$B(p;K_b,2^{1-n})$ に含まれる。$p$ の任意の近傍 $B(p;K,\varepsilon)$ に対し、$n\ge n_0$ を $2^{1-n}<\varepsilon$ となるようにとる。`[L-0039]`(3) と累積最大値により、$K\cup\{d_0,\dots,d_n\}\subseteq K_b$ となる $b\in\mathbb B$ がある。このとき $F\cap(p+2^{-n}W_b)\subseteq B(p;K,\varepsilon)$。
  10. （$\mathcal U$ の CP 性）$\mathcal S\subseteq\mathcal U$、$f\in\operatorname{cl}_F\bigcup\mathcal S$ とする。$\mathcal S\ne\emptyset$ である。各元に表示 $(n,b)$ を一つ選ぶ。$f=p$ なら、$\mathcal S$ のどの元も $f$ を含む。$f\ne p$ なら、$D$ の稠密性から $e:=|f(d_i)-p(d_i)|>0$ となる $i$ がある。$N\ge\max(i,n_0)$ を $2^{1-N}<e/2$ となるようにとる。$n\ge N$ の元 $h$ は $|h(d_i)-p(d_i)|<2^{1-N}<e/2$ を満たすので、$f$ の近傍 $\{h\in F:|h(d_i)-p(d_i)|>e/2\}$ は $n\ge N$ の元と交わらない。よって $f$ は、$n_0\le n<N$ のどれか一つの $n$ を表示に持つ元の和の閉包に入る（有限和の閉包は閉包の和）。$c=2^{-n}$ は $2c\le2^{1-n_0}\le r$ を満たすので、8 より $f$ は $\mathcal S$ のある元の閉包に入る。∎

### D-L2
- **主張**: $Z=C_k(\mathbb P,\mathbb R)$ とする。
  (1) $F\subseteq Z$ が空でなく、各 $p\in F$ がある $r_p\in(0,\infty]$ について D-L1 の $(S_p)$ を満たすなら、`Proj.IsM1(F)`。
  (2) $\alpha,\beta:\mathbb P\to[-\infty,\infty]$ を任意の関数（連続性は仮定しない）とし、$F_{\alpha,\beta}:=\{f\in Z:\forall x\in\mathbb P,\ \alpha(x)\le f(x)\le\beta(x)\}$ とおく。$F_{\alpha,\beta}\neq\emptyset$ なら、$F_{\alpha,\beta}$ は $Z$ の閉集合で、`Proj.IsM1`$(F_{\alpha,\beta})$。とくに $F_{[0,1]}:=\{f\in Z:\forall x,\ 0\le f(x)\le1\}$ は $M_1$ である。
  (3) $S\subseteq\mathbb R$ を空でない閉集合とし、ある $d>0$ があって、$S$ の異なる連結成分に属する 2 点の距離は常に $d$ 以上とする。このとき $\{f\in Z:f(\mathbb P)\subseteq S\}$ は $Z$ の閉集合で $M_1$ である。
- **依存**: [D-L1]、`[L-0005]`、`[L-0047]`、`[L-0151]`(1)（全点が CP 開近傍基を持つ $M_3$ 空間は $M_1$、の向き）
- **証明**:
  1. (1)：`[L-0047]`(2) と `[L-0005]` より $F$ は $M_3$ 空間である。[D-L1] より全ての点が単一 CP 開近傍基を持つので、`[L-0151]`(1) より $M_1$ である。
  2. (2)、(3) の集合は、点評価の連続性と、$[\alpha(x),\beta(x)]\cap\mathbb R$、$S$ が $\mathbb R$ の閉集合であることから、$Z$ の閉集合である。
  3. (2)：$r=\infty$ で $(S_p)$ を確かめる。$f,M,U,\varepsilon,Q$ に対し $\eta\in(0,1)$ を $\eta\sup_M|f-p|<\varepsilon$（$M=\emptyset$ なら任意）となるようにとり、$g:=p+(1-\eta)(f-p)\mathbf 1_{\mathbb P\setminus U}$ とおく。$U$ が clopen なので $g$ は連続である。$g(x)$ は $p(x)$ であるか、$p(x)$ と $f(x)$ の凸結合なので、$g\in F_{\alpha,\beta}$。(i)(iii)(iv) は式から従い、$M$ 上 $g-f=-\eta(f-p)$ なので (ii) も成り立つ。$F_{[0,1]}$ は $\alpha\equiv0,\beta\equiv1$ の場合である。
  4. (3)：$r:=d$ で $(S_p)$ を確かめる。$f,p$ を与え、$G:=\{x:f(x),p(x)\text{ が }S\text{ の同じ連結成分に属する}\}$ とおく。$f,p$ の連続性から、各 $x$ の近傍で $f$、$p$ の変動はそれぞれ $d$ 未満なので、$f(x)$、$p(x)$ の属する成分は局所的に一定である。よって $G$ は clopen。$\eta$ を 3 と同じにとり、$g$ を、$U$ 上 $p$、$G\setminus U$ 上 $p+(1-\eta)(f-p)$、残りで $f$ とする。$g$ は連続である。$S$ の連結成分は区間（1 点を含む）なので、値は $S$ に入る。(i)(ii)(iii) は明記した式から従う。(iv)：$0<|f(q)-p(q)|<d$ なら $q\in G$ なので、$g(q)$ は $p(q)$ か $p(q)+(1-\eta)(f(q)-p(q))$ で、狭義に近づく。∎

### D-L3
- **主張**: $F\subseteq Z=C_k(\mathbb P,\mathbb R)$ を空でない閉集合とし、部分空間 $F$ が `[L-0273]` の条件 (N) を満たすとする（そのような $F$ が存在するとは主張しない）。このとき、(1) $\operatorname{int}_Z(F)=\emptyset$。(2) $F$ で稠密な集合 $K_H(F)$（定義は `[L-0188]`）のどの点 $p$ でも、どの $r\in(0,\infty]$ についても、D-L1 の $(S_p)$ は成り立たない。
- **依存**: [D-L1]、`[L-0047]`、`[L-0188]`(1)、`[L-0269]`(2)、`[L-0273]`（(N) の定義だけ）
- **証明**:
  1. (N) は $\operatorname{cl}_F(K_H(F))=F$ を含む。
  2. (1)：$Z$ は $T_3$ である（`[L-0047]`(2)）。$q\in\operatorname{int}_Z(F)$ なら、`[L-0269]`(2) の $A_H(Z)=Z$ と `[L-0188]`(1) より $q\in A_H(F)$。よって $F$ の開集合 $\operatorname{int}_Z(F)$ は、稠密集合 $K_H(F)$ と交わらない。したがって空である。
  3. (2)：$p\in F$ で $(S_p)$ が成り立てば、[D-L1] より $p\in C_{\rm CP}(F)$。$p$ の CP 開近傍基は $A_H(F)$ の定義の条件も満たす（$p\in W\subseteq\operatorname{cl}_F(W)$）ので、$p\notin K_H(F)$。∎

### D-L4
- **主張**: $Z=C_k(\mathbb P,\mathbb R)$ は、閉部分空間 $Y$ で次を満たすものを含む。$Y$ は空でない Baire 空間で、$Y$ の空でない開部分空間はどれも距離化可能でない。したがって $Z$ は $F_\sigma$-距離化可能（定義は `[L-0265]`）でない。
- **依存**: `[L-0039]`、`[L-0047]`
- **証明**:
  1. $C_{k,j}:=[0^k{}^\frown(j+1)]$（$k,j\in\mathbb N$）は互いに素な円筒で、$0^\omega$ を含まない。$e_{k,j}:=\mathbf 1_{C_{k,j}}\in Z$、$E:=\{\mathbf 0\}\cup\{e_{k,j}:k,j\in\mathbb N\}$ とおく。
  2. （$E$ は閉）$f\in\operatorname{cl}_Z(E)$ とする。点評価の連続性より $f$ の値は $\{0,1\}$ に入る。$f\ne\mathbf 0$ なら $f(x)=1$ となる $x$ があり、$B(f;\{x\},\frac12)\cap E$ は $g(x)=1$ となる $g\in E$ だけからなる。$C_{k,j}$ は互いに素なので、これは高々 1 元である。$Z$ は $T_1$ なので $f$ はその元で、$f\in E$。
  3. （孤立点）$x\in C_{k,j}$ とすると $B(e_{k,j};\{x\},\frac12)\cap E=\{e_{k,j}\}$ なので、$e_{k,j}$ は $E$ の孤立点である。各 $k$ で、$\mathbf 0$ の任意の近傍 $B(\mathbf 0;K,\varepsilon)$ は有限個を除く $j$ で $e_{k,j}$ を含む（$K\subseteq K_b$ とすると、$j+1>b(k)$ なら $K\cap C_{k,j}=\emptyset$）。よって $\mathbf 0$ は孤立点でなく、$I:=E\setminus\{\mathbf 0\}$ は $E$ の稠密開集合で、離散である。
  4. （$E$ は距離化可能でない）$\{O_m\}_{m\in\mathbb N}$ が $\mathbf 0$ の $E$ での可算近傍基だとする。3 より、各 $m$ で $e_{m,j_m}\in O_m$ となる $j_m$ がある。$x_m:=0^m{}^\frown(j_m+1)^\frown0^\omega\in C_{m,j_m}$ は $0^\omega$ に収束するので、$K:=\{0^\omega\}\cup\{x_m:m\in\mathbb N\}$ はコンパクトである。近傍 $B(\mathbf 0;K,1)\cap E$ はどの $e_{m,j_m}$ も含まないので、どの $O_m$ も含まない。矛盾する。
  5. （積の埋込み）$\mathbb P=\bigsqcup_n[\langle n\rangle]$ は clopen 分割で、コンパクト集合は有限個の $[\langle n\rangle]$ としか交わらない。よって制限写像は同相 $Z\cong\prod_nC_k([\langle n\rangle],\mathbb R)$ を与える。各 $[\langle n\rangle]$ は $\mathbb P$ と同相なので $Z\cong Z^{\mathbb N}$ である。2 より、$E^{\mathbb N}$ に対応する $Y\subseteq Z$ は閉である。以下 $Y$ を $E^{\mathbb N}$（積位相）と同一視する。
  6. $a=(a_0,\dots,a_{l-1})\in I^l$ に対し $\langle a\rangle:=\{y\in E^{\mathbb N}:\forall i<l,\ y_i=a_i\}$ は空でない開集合である。$I$ が稠密なので、空でない開集合はどれもある $\langle a\rangle$ を含む（空でない開直方体の、制限のかかる座標で $I$ の元を選ぶ）。また、$\langle a\rangle\subseteq O$ なら $a$ を延長した $a'$ についても $\langle a'\rangle\subseteq\langle a\rangle\subseteq O$ である。
  7. （Baire）$G_0,G_1,\dots$ を稠密開集合、$O$ を空でない開集合とする。6 を繰り返し使い、$\langle a^0\rangle\subseteq O\cap G_0$、$\langle a^{m+1}\rangle\subseteq\langle a^m\rangle\cap G_{m+1}$、$a^{m+1}$ は $a^m$ の真の延長、となるようにとる（$\langle a^m\rangle\cap G_{m+1}$ が空でない開集合だから可能である。含まれる $\langle a'\rangle$ の $a'$ は、$I$ の点が $\{a_i\}$ だけからなる開集合に属することから $a^m$ の延長にとれる）。$a^m$ が定める点 $y\in I^{\mathbb N}$ は $O\cap\bigcap_mG_m$ に属する。
  8. $\langle a\rangle$ は $E$ と同相な部分空間 $\{y\in\langle a\rangle:\forall i>l,\ y_i=\mathbf 0\}$（$l$ は $a$ の長さ、座標 $y_l$ だけが動く）を含む。4 より $\langle a\rangle$ は距離化可能でなく、6 より $Y$ の空でない開部分空間はどれも距離化可能でない。
  9. $Z=\bigcup_kY_k$（$Y_k$ は $Z$ の閉集合で距離化可能）とすると、$Y=\bigcup_k(Y_k\cap Y)$。7 より、ある $Y_k\cap Y$ が $Y$ で空でない内部を持ち、その内部は距離化可能な開部分空間である。8 に矛盾する。∎
- **注意**: $Y$ が非 $M_1$ だとは主張しない。$E$ は $\{0,1\}$ 値関数の空間 $C_k(\mathbb P,\{0,1\})$ に含まれ、$Y$ も $\{0,1\}$ 値関数からなるので、$Y$ は `[X-0021]` の範囲に入り $M_1$ である。

### D-L5
- **主張**: 位相空間 $X$ の開集合族 $\mathcal W$ が次を満たすとき、**局所有限還元的**（LFR）と呼ぶ（この草稿だけの用語）。
  全ての $x\in X$ と $\mathcal S\subseteq\mathcal W$ に対し、$x$ の開近傍 $N$ と有限集合 $\mathcal S_0\subseteq\mathcal S$ で、$N\cap\bigcup\mathcal S\subseteq\bigcup\mathcal S_0$ となるものが存在する。

  $X$ を $M_3$ 空間とし、各 $p\in X$ が LFR な開近傍基（全ての元が $p$ を含む）を持つとする。このとき $X$ の全ての部分空間は $M_1$ である。
- **依存**: `[L-0005]`、`[L-0151]`(1)（順方向）
- **証明**:
  1. $Y\subseteq X$、$\mathcal W$ を LFR とする。$\{W\cap Y:W\in\mathcal W\}$ は $Y$ で LFR である（部分族の各元に $W$ を一つずつ選び、上の包含を $Y$ と交わらせる）。
  2. LFR 族は CP である。$x\in\operatorname{cl}\bigcup\mathcal S$ とし、$N,\mathcal S_0$ をとる。$x$ の任意の開近傍 $O$ で $O\cap N\cap\bigcup\mathcal S\ne\emptyset$ なので、$O\cap\bigcup\mathcal S_0\neq\emptyset$。よって $x\in\operatorname{cl}\bigcup\mathcal S_0=\bigcup_{W\in\mathcal S_0}\operatorname{cl}W$。
  3. $p\in Y$ の LFR 近傍基の $Y$ への跡は、1・2 より $p$ の $Y$ での単一 CP 開近傍基である。$Y$ は $M_3$（`[L-0005]`）なので、`[L-0151]`(1) より $M_1$。∎

### D-L6
- **主張**: `[L-0268]` の CP 族 $\{W_b:b\in\mathbb B\}$（$\mathbb B$ は非減少列の全体）は、$Z=C_k(\mathbb P,\mathbb R)$ で LFR（[D-L5] の定義）でない。さらに、収束列とその極限からなる閉集合 $F\subseteq Z$ で、跡 $\{W_b\cap F:b\in\mathbb B\}$ が $F$ で CP でないものがある（この $F$ はコンパクト距離化可能で、$M_1$ である）。
- **依存**: `[L-0268]`(1) と定義、[D-L5] の証明 1・2
- **証明**:
  1. $k\in\mathbb N$ に対し $b_k:=0^k{}^\frown1^\omega\in\mathbb B$、$\varepsilon_k:=2^{-k-1}$ とおく。$h_k\in Z$ を、$\bigcup_{i<k}[0^i{}^\frown1]$ 上で $1+\varepsilon_k$、その他で $1-\varepsilon_k$ と定める（有限個の円筒の和は clopen なので連続）。$h_k$ は定数関数 $\mathbf 1$ に一様収束し、互いに異なり、$\mathbf 1$ とも異なる。$F:=\{\mathbf 1\}\cup\{h_k:k\in\mathbb N\}$ は Hausdorff 空間 $Z$ のコンパクト集合なので閉である。
  2. $h_k\in W_{b_k}$。$x\in K_{b_k}$、$i<k$ なら $x(i)=0$ なので $x\notin[0^i{}^\frown1]$。よって $K_{b_k}$ 上 $h_k=1-\varepsilon_k<1$ で、`[L-0268]`(1) より $h_k\in B(\mathbf 0;K_{b_k},1)\subseteq W_{b_k}$。
  3. $i<k$ なら $h_k\notin W_{b_i}$。$|h_k|\ge1-\varepsilon_k\ge\frac12$ なので $h_k$ はどの $L^m_s$ にも属さず、状態 $\kappa_{h_k}$ は恒等的に 0 である。$s:=0^i{}^\frown1\in T_{b_i}$ で $|h_k(z_s)|=1+\varepsilon_k>1=\theta_0$ なので、(W1) が破れる。
  4. $\mathbf 1\notin W_{b_i}$。$s=\langle\rangle$ で $|\mathbf 1(z_s)|=1=\theta_0$ となり (W1) が破れる。
  5. 3・4 より $W_{b_i}\cap F\subseteq\{h_0,\dots,h_i\}$ は有限集合なので、$\mathbf 1\notin\operatorname{cl}_F(W_{b_i}\cap F)$。一方、2 より $\mathbf 1\in\operatorname{cl}_F\bigcup_i(W_{b_i}\cap F)$。よって跡は CP でない。[D-L5] の証明 1・2 より、$\{W_b\}$ は LFR でない。∎

### D-L7
- **主張**: $C_k(\mathbb P,\mathbb Z)$ を整数値連続関数の空間（$Z=C_k(\mathbb P,\mathbb R)$ の部分空間位相）とする。各 $f\in Z$ に空でないコンパクト集合 $\Phi(f)\subseteq C_k(\mathbb P,\mathbb Z)$ を対応させる写像 $\Phi$ で、次の 2 条件を満たすものは存在しない。
  (a) （上半連続）$O\subseteq C_k(\mathbb P,\mathbb Z)$ が開なら $\{f\in Z:\Phi(f)\subseteq O\}$ は $Z$ で開。
  (b) 全ての $f\in Z$、$g\in\Phi(f)$、$x\in\mathbb P$ で $|g(x)-f(x)|\le1$。
- **依存**: `[L-0039]`、`[L-0047]`
- **証明**: $\Phi$ が存在すると仮定する。
  1. （コンパクト集合の一様な局所定数性）$\mathcal C\subseteq C_k(\mathbb P,\mathbb Z)$ がコンパクト、$a\in\mathbb P$ なら、ある $m$ で、全ての $g\in\mathcal C$ が $[a|_m]$ 上定数である。そうでないとすると、各 $m$ で $g_m\in\mathcal C$、$x_m\in[a|_m]$、$g_m(x_m)\ne g_m(a)$ がとれる。列 $(g_m)$ の集積点 $g\in\mathcal C$ をとる。$K:=\{a\}\cup\{x_m:m\in\mathbb N\}$ はコンパクトで、整数値なので $\{g':g'|_K=g|_K\}$ は $g$ の近傍である。よって無限個の $m$ で $g_m|_K=g|_K$、したがって $g(x_m)\ne g(a)$ となる。$x_m\to a$ と $g$ の連続性に矛盾する。
  2. （帰納的構成）$k\in\mathbb N$ について、有限列 $s_0\subsetneq s_1\subsetneq\cdots$、実数 $-1=u_0<u_1<\cdots\le1$、$f_k\in Z$ を、$a_i:=z_{s_i}$ として次を満たすように作る。
     (I1) $[s_k]$ 上 $f_k\equiv u_k$。(I2) 全ての $g\in\Phi(f_k)$ と $i\le k$ で $g(a_i)\le0$。
     $k=0$ では $s_0:=\langle\rangle$、$f_0\equiv-1$ とする。(b) より $g\in\Phi(f_0)$ は $g\le0$ を満たす。
  3. （次の円筒）$f_k$ まで作ったとする。$O_k:=\{g\in C_k(\mathbb P,\mathbb Z):\forall i\le k,\ g(a_i)\le0\}$ は開で $\Phi(f_k)\subseteq O_k$。(a) より、コンパクト集合 $L_k$ と $\delta>0$ で、$h\in B(f_k;L_k,\delta)\Rightarrow\Phi(h)\subseteq O_k$ となるものがある。1 を $\Phi(f_k)$ と $a_k$ に使って $m\ge|s_k|$ をとる。$L_k\subseteq K_c$ となる $c$ をとり（`[L-0039]`(3)）、$s_{k+1}:=(a_k|_m)^\frown(c(m)+1)$ とおく。$s_k\subsetneq s_{k+1}$ で、$[s_{k+1}]\cap L_k=\emptyset$。$a_{k+1}\in[a_k|_m]$ なので、全ての $g\in\Phi(f_k)$ で $g(a_{k+1})=g(a_k)\le0$。
  4. （値を上げる）$t\in[u_k,2]$ に対し、$h_t$ を、$[s_{k+1}]$ 上 $t$、その他で $f_k$ と定める。$h_t\in Z$、$h_{u_k}=f_k$ で、$t\mapsto h_t$ は連続である。$L_k$ 上 $h_t=f_k$ なので、全ての $t$ で $\Phi(h_t)\subseteq O_k$。
     $J:=\{t\in[u_k,2]:\forall g\in\Phi(h_t),\ g(a_{k+1})\le0\}$ は (a) より $[u_k,2]$ の開集合で、3 より $u_k\in J$。$t\in J$ なら、(b) より $t-1\le g(a_{k+1})\le0$ なので $t\le1$。
     $t^*:=\sup\{t:[u_k,t]\subseteq J\}$ とおくと、$u_k<t^*\le1$、$[u_k,t^*)\subseteq J$、$t^*\notin J$（$t^*\in J$ なら、$J$ が開であることと $t^*\le1<2$ から上限に反する）。
  5. $u_{k+1}\in(u_k,t^*)$ を $t^*-u_{k+1}<2^{-k}$ となるようにとり、$f_{k+1}:=h_{u_{k+1}}$、$h^k:=h_{t^*}$ とおく。$u_{k+1}\in J$ と 4 より (I1)(I2) が成り立つ。$t^*\notin J$ より、$g^k\in\Phi(h^k)$ で $g^k(a_{k+1})\ge1$ となるものがある。$\Phi(h^k)\subseteq O_k$ なので $i\le k$ では $g^k(a_i)\le0$。
  6. （極限）$|s_k|\to\infty$ なので $\bigcap_k[s_k]=\{x\}$。$u:=\sup_ku_k\le1$ とし、$f$ を、$[s_k]\setminus[s_{k+1}]$ 上 $u_k$、$f(x):=u$ と定める。$u_k\to u$ より $f\in Z$。$[s_{k+1}]$ の外では $h^k=f_k=f$ で、$[s_{k+1}]$ 上では $h^k$ の値も $f$ の値も $[u_{k+1},\max(u,u_{k+1}+2^{-k})]$ に入る。よって $\sup_{\mathbb P}|h^k-f|\le\max(2^{-k},u-u_{k+1})\to0$ となり、$h^k\to f$。
  7. $(g^k)$ は $\Phi(f)$ の中に集積点 $g$ を持つ。そうでないとすると、各 $g'\in\Phi(f)$ が、十分大きい全ての $k$ で $g^k$ を含まない開近傍を持つ。$\Phi(f)$ を覆う有限個の和を $O$ とすると、(a) より十分大きい $k$ で $g^k\in\Phi(h^k)\subseteq O$ となり矛盾する。
  8. $a_k\in[s_k]$ より $a_k\to x$ で、$K:=\{x\}\cup\{a_k:k\in\mathbb N\}$ はコンパクトである。$\{g':g'|_K=g|_K\}$ は $g$ の近傍なので、無限個の $k$ で $g^k|_K=g|_K$。各 $i$ について、そのような $k\ge i$ をとると $g(a_i)=g^k(a_i)\le0$。一方、そのような $k$ を一つとると $g(a_{k+1})=g^k(a_{k+1})\ge1$。矛盾する。∎
- **意味の範囲**: $M_0$ 空間からの完全写像 $X\to Z$ があれば、`[L-0160]`(2) と `[L-0061]` より $Z$ は $M_1$ で、逆像に制限すれば $Z$ の全部分空間も同じ形になる。D-L7 が排除するのは、$X$ を $C_k(\mathbb P,\mathbb Z)$ の元による近似で符号化する方法だけである。$Z$ が $M_0$ 空間の完全像でないことは示していない。

## 目標の証明（または反例）
標的、(ア)、(イ) のいずれも示していない。得たのは、$Z$ の閉部分空間のうち D-L2 の範囲のものが $M_1$ であることと、残る候補への必要条件（D-L3）である。

## 行き詰まった箇所
1. **$(S_p)$ が破れる閉部分空間。** 一般の閉 $F$ では、$f\in F$ を $p$ へ少し縮めた関数も、clopen 集合上で $p$ に置き換えた関数も $F$ に入らない。このとき $W_b$ の跡は CP とは限らない（D-L6）。跡以外の CP 族があるかどうかは分からない。D-L6 の $F$ 自体は $M_1$ なので、跡の破綻から非 $M_1$ は出ない。
2. **(ア) に十分な、示せなかった主張。**
   「$\mathbf 0\in Z=C_k(\mathbb P,\mathbb R)$ は、D-L5 の意味で LFR な開近傍基を持つ。」
   真なら、平行移動と D-L5 から $Z$ の全部分空間が $M_1$ になる。真偽とも示せていない。偽であっても非 $M_1$ の部分空間は出ない。
   - 還元の補足：$B(\mathbf 0;K_b,1)\subseteq V_b\subseteq B(\mathbf 0;K_b,2)$ を満たす LFR 開族 $\{V_b:b\in\mathbb B\}$ があれば足りる。D-L1 の 9・10 と同じ族 $\{2^{-n}V_b\}$ をとる。$f\ne\mathbf 0$ の近くでは有限個の $n$ だけが効く。$f=\mathbf 0$ では、空でない部分族の一つの元 $V$ を近傍 $N$ として使えばよい。
3. **非 $M_1$ の証明手段。** (N) の「$K_H(F)$ が稠密」を具体的な $F$ で確かめる方法がない。$Z$ の 1 点についても、あらゆる単一 CP 開族を排除する議論は得られなかった。

## 探索の記録（短く）
- **$Z$ の $F_\sigma$-距離化可能性から (ア) を出す案**：D-L4 で不可能と確定した。
- **$W_b$ の状態遷移を細かくして LFR にする案**（以下は未証明の観察）：$|f(z_s)|$ が閾値 $e_j$ の直前まで来たら閾値を $e_{j+1}$ に上げる規則を試した。定数関数での破綻（D-L6 の型）は避けられる。しかし閾値の極限 $e_\infty$ にゆっくり近づく $f$ をとり、枝 $x$ から分かれる互いに素な円筒で $f$ の値をちょうど閾値に合わせると、各円筒の合否が独立に動き、LFR が破れる。閾値を上げるかどうかを $D_s$ 上の先読みで決めると、先読みを始める境目で同じ独立性が再び現れた。
- **LFR 近傍基の非存在を D-L7 の方法で示す案**：D-L7 では符号が離散値で、「合格」も「不合格」も近傍で保たれる。開集合族 $\{V_b\}$ では、$f$ が $V_b$ の境界に乗り続け、合否が遠くの点での値に連動する場合を処理できず、複数の $V_b$ から同時に外れる関数を $f$ の近くに作れなかった。
- **値域を離散化して $M_0$ 空間の完全像にする案**：D-L7 で、整数値関数による直接の符号化は不可能と分かった。

## 形式化メモ
- D-L5 は純粋に位相的で短い。D-L6 も `[L-0268]` の定義があれば有限の確認で済む。
- D-L4 は `BaireSpace`、`Pi` 位相、`ContinuousMap` のコンパクト開位相を使う。$Z\cong Z^{\mathbb N}$ を避け、$E^{\mathbb N}$ を直接 $Z$ に埋め込むほうが楽かもしれない。
- D-L1 は `[L-0268]` の形式化が前提になる。先に「$T_b\cap\mathrm{Bad}(u)\neq\emptyset$ が全ての $b\in\mathbb B'$ で成り立てば、$u$ の近傍が $\bigcup W_b$ と交わらない」を独立した補題にするとよい。
- D-L7 は従属選択による列の構成と、上半連続なコンパクト値写像の集積点の補題が要る。
- Mathlib の宣言名は検索していない。
