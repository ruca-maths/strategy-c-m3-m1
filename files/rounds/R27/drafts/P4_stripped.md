# 草稿 R27-P4

## 結果の分類
部分結果

（標的の可算和の主張は示せなかった。有限和、より一般に局所有限和の場合は示した。可算和の場合については、範疇による制約と、閉集合ごとの十分条件 (P★) のもとでの成立を示した。反例は見つかっていない。）

## 目標（明示形）と SPEC との関係
**標的 (T)**：$(X,\tau)$ を $M_3$ 空間（`Proj.IsM3`、$X=\emptyset$ を許す）とし、$X$ の閉集合の列 $\{F_n\}_{n\in\mathbb N}$ が $X=\bigcup_nF_n$ を満たし、各部分空間 $(F_n,\tau_{F_n})$ が $M_1$ 空間（`Proj.IsM1`）であるとする。このとき $X$ は $M_1$ 空間である。

SPEC との関係：(T) は肯定命題 $(P)$ から直ちに出るので、$(P)$ より弱い途中の主張である。(T) が偽なら、それを破る $X$ は $(\neg P)$ の証拠になる。この草稿で示したのは (T) の次の弱い形と周辺の事実である。
- (T$_{\mathrm{lf}}$)：$\{F_n\}$ を、$K_H(X)$ を覆う局所有限な閉 $M_1$ 部分空間の族（添字は任意の集合）に置き換えたもの。有限族を含む。（[D-L4]。(T) の有限和版はこの特別な場合である。）
- (T) の仮定のもとで $X$ が $M_1$ でなければ、$K_H(X)$ と $\operatorname{cl}K_H(X)$ は空でなく、しかも第一類空間であることの証明（[D-L5]）。
- 各 $F_n$ が条件 (P★)（[D-L8] の前に定義）を満たせば (T) が成り立つこと（[D-L9]）。距離化可能な閉集合は (P★) を満たす。

## 概略（5〜10行）
1. [L-0188]、[L-0281](1) から、$M_1$ 空間の開部分空間は $M_1$ である（[D-L1]）。
2. [L-0271](3) を開集合 $W$ の上で使うと、閉 $M_1$ 集合 $F$ と開集合 $W$ について「$K_H(X)\cap W\subseteq F$ なら $K_H(X)\cap W=\emptyset$」が得られる（[D-L2]）。したがって $K_H(X)\cap F$ は部分空間 $K_H(X)$ で疎な閉集合である（[D-L3]）。
3. 疎な閉集合の有限和は疎なので、$K_H(X)$ を覆う局所有限な閉 $M_1$ 族があれば $K_H(X)=\emptyset$ となり、$X$ は $M_1$ である（[D-L4]）。有限和の場合はこれで決着する。
4. 可算和では、[D-L3] から $K_H(X)$ と $\operatorname{cl}K_H(X)$ が第一類空間であることまでは言えるが、矛盾にはならない（[D-L5]。$\mathbb Q$ の例を参照）。
5. 1 点は閉 $M_1$ 集合なので、「各 $F_n$ について $F_n\cap K_H(X)=\emptyset$」を個別に示す方法は、それだけで $(P)$ を示すことになる（[D-L6]）。
6. 作用素の側：[L-0263](2) の距離に頼る段を、$Y$ の σ-CP 基と [L-0270](2) の延長、および「$D$ に依存する上限 $G(D,j)$」で置き換えた。これで (a)(c)(d) は一般の閉集合 $Y$ で成り立ち、(b) だけが対角条件 (★★) に帰着した（[D-L7]）。さらに (★★) は $Y$ の内在的な条件 (P★) から出る（[D-L8]）。そこで (P★) を満たす閉集合の可算和は $M_1$ である（[D-L9]）。
7. 残る隙間は「全ての $M_1$ 空間が (P★) を満たすか」の一点である。

## 補題と証明

記号：$A_H,K_H,C_{\mathrm{CP}}$ は [L-0188] の定義による（部分空間 $Z$ については $Z$ 自身の位相でとる）。CP は単一の閉包保存族を指す。閉集合の族が CP であることは、どの部分族の和も閉であることと同値である [標準: 閉集合族では $\bigcup\operatorname{cl}=\bigcup$ なので定義の言い換え]。以下ではこれを (CP′) と書く。部分空間の部分空間の位相は、もとの空間からの部分空間位相と一致する [標準: 部分空間位相の推移性]。

### D-L1
- 主張：$(F,\tau_F)$ を $M_1$ 空間、$U\subseteq F$ を $F$ の開集合（$U=\emptyset$ を許す）とする。このとき部分空間 $U$ は $M_1$ 空間である。
- 依存：[L-0006]、[L-0005]、[L-0188](3)、[L-0281](1)
- 証明：
 1. $F$ は $M_3$ である [L-0006]。したがって $U$ も $M_3$ である [L-0005]。$F$ は $T_3$ である（`Proj.IsM1` の定義に含まれる）。
 2. [L-0281](1) を $F$ に適用すると $K_H(F)=\emptyset$。
 3. [L-0188](3) を周囲空間 $F$ と開集合 $U$ に適用すると $K_H(U)=K_H(F)\cap U=\emptyset$。
 4. $U$ は $M_3$ で $K_H(U)=\emptyset$ なので、[L-0281](1) より $U$ は $M_1$ である。∎

### D-L2
- 主張：$(X,\tau)$ を $M_3$ 空間、$F\subseteq X$ を閉集合で部分空間 $F$ が $M_1$ であるもの、$W\in\tau$ とする。$K_H(X)\cap W\subseteq F$ ならば $K_H(X)\cap W=\emptyset$ である。
- 依存：[L-0002]、[L-0005]、[L-0188](3)、[L-0271](3)、[L-0281](1)、[D-L1]
- 証明：
 1. 部分空間 $W$ は $M_3$ である [L-0005]。$X$ は $T_3$ である [L-0002]。
 2. [L-0188](3) より $K_H(W)=K_H(X)\cap W$。
 3. $F':=F\cap W$ は $W$ の閉集合である（$F$ が $X$ で閉）。仮定と 2 より $K_H(W)\subseteq F'$。
 4. $F'$ は $F$ の開集合である（$W$ が $X$ で開）。[D-L1] より、部分空間 $F'$ は $M_1$ である。$F'$ の位相は、$W$ の部分空間として入れても $F$ の部分空間として入れても同じである [標準: 部分空間位相の推移性]。
 5. [L-0271](3) を周囲空間 $W$ と閉集合 $F'$ に適用すると、$W$ は $M_1$ である。
 6. [L-0281](1) より $K_H(W)=\emptyset$。2 から $K_H(X)\cap W=\emptyset$。∎
- 注：$W=X$ のときは [L-0271](3) そのもの（の対偶形）である。

### D-L3
- 主張：$(X,\tau)$ を $M_3$ 空間、$F$ を $X$ の閉集合で部分空間 $F$ が $M_1$ であるものとする。$K:=K_H(X)$、$\bar K:=\operatorname{cl}_XK$ とおく。このとき
 (i) $K\cap F$ は部分空間 $K$ の閉集合で、$K$ での内部は空である。
 (ii) $\bar K\cap F$ は部分空間 $\bar K$ の閉集合で、$\bar K$ での内部は空である。
- 依存：[D-L2]
- 証明：
 1. （(i)）$K\cap F$ が $K$ で閉なのは $F$ が閉だからである。$G$ を $K$ の開集合で $G\subseteq K\cap F$ とする。$G=W\cap K$ となる $W\in\tau$ をとる。すると $K_H(X)\cap W=G\subseteq F$ なので、[D-L2] より $G=\emptyset$。
 2. （(ii)）閉であることは 1 と同じ理由による。$W\in\tau$ で $W\cap\bar K\subseteq F$ とする。$W\cap K\subseteq W\cap\bar K\subseteq F$ なので、1 と同じく [D-L2] から $W\cap K=\emptyset$。$W$ は開で $K$ と交わらないので、$\bar K$ とも交わらない [標準: 開集合が $A$ と交わらなければ $\operatorname{cl}A$ とも交わらない]。よって $W\cap\bar K=\emptyset$。∎
- 退化しないかの確認：$F=\{p\}$（1 点は閉で、有限 $T_1$ 空間なので $M_1$。SPEC §6 の表の通り）のとき、(i) は「$K_H(X)$ は孤立点を持たない」を言う。これは [L-0266](1)（σ-離散な部分の消滅）と矛盾せず、その特別な場合にあたる。

### D-L4（局所有限和。有限和を含む）
- 主張：$(X,\tau)$ を $M_3$ 空間、$\mathcal F$ を $X$ の閉集合の族（添字集合は任意）で、次の 3 条件を満たすものとする。(1) 各 $F\in\mathcal F$ について部分空間 $F$ は $M_1$。(2) $\mathcal F$ は $X$ で局所有限（各点に、$\mathcal F$ の有限個の元としか交わらない開近傍がある）。(3) $K_H(X)\subseteq\bigcup\mathcal F$。このとき $X$ は $M_1$ である。とくに、有限個の閉 $M_1$ 部分空間の和 $X=F_0\cup\dots\cup F_m$ である $M_3$ 空間は $M_1$ である。
- 依存：[D-L3]、[L-0281](1)
- 証明：
 1. $K:=K_H(X)\neq\emptyset$ と仮定し、矛盾を導く。$x\in K$ をとり、$\mathcal F$ の有限個の元 $F_1,\dots,F_r$ としか交わらない開近傍 $O$ をとる（$r=0$ を許す）。
 2. (3) より $K\cap O\subseteq\bigcup_{i\le r}(K\cap F_i)$。
 3. [D-L3](i) より、各 $K\cap F_i$ は空間 $K$ の閉集合で内部が空である。内部が空の閉集合の有限和は、内部が空の閉集合である [標準: $A_1,A_2$ が閉で内部が空なら、$A_1\cup A_2$ の内部 $V$ について $V\setminus A_1$ は開で $A_2$ に含まれるので空、よって $V\subseteq A_1$、したがって $V=\emptyset$。あとは帰納法]。$r=0$ なら和は空集合である。
 4. $K\cap O$ は空間 $K$ の空でない開集合（$x$ を含む）で、2 より 3 の和に含まれる。これは和の内部が空であることに反する。
 5. よって $K_H(X)=\emptyset$。[L-0281](1) より $X$ は $M_1$ である。
 6. （有限和）$\mathcal F=\{F_0,\dots,F_m\}$ は有限族なので局所有限で、$\bigcup\mathcal F=X\supseteq K_H(X)$ を満たす。∎
- 帰結（ブリーフィングの要求の有限版）：$M_1$ でない $M_3$ 空間 $X$ では、$K_H(X)$ を覆う閉 $M_1$ 部分空間の局所有限族は存在しない。とくに $X$ は、閉 $M_1$ 部分空間の有限和にならない。可算和についての帰結は示せていない。

### D-L5（可算和の場合に言えること）
- 主張：$(X,\tau)$ を $M_3$ 空間、$\{F_n\}_{n\in\mathbb N}$ を $X$ の閉集合の列で、各部分空間 $F_n$ が $M_1$、かつ $K_H(X)\subseteq\bigcup_nF_n$ とする。$X$ が $M_1$ でなければ、次が成り立つ。
 (i) $K:=K_H(X)$ は空でなく、第一類空間である。すなわち、$K$ 自身の中で内部が空な閉集合の可算和である。
 以下の (ii)(iii) では、さらに $\bar K:=\operatorname{cl}_XK\subseteq\bigcup_nF_n$ を仮定する（(T) の仮定 $X=\bigcup_nF_n$ のもとでは自動的に成り立つ）。
 (ii) $\bar K$ は空でない第一類空間であり、$\bar K$ の空でない開部分空間はどれも Baire 空間でない。
 (iii) とくに、$X=\bigcup_nF_n$ で $\bar K$ が Baire 空間なら、$X$ は $M_1$ である。たとえば $X=\bigcup_nF_n$ で $X$ が局所コンパクトなら、$X$ は $M_1$ である。
- 依存：[L-0281](1)、[D-L3]
- 証明：
 1. [L-0281](1) より $K\neq\emptyset$、したがって $\bar K\neq\emptyset$。
 2. （(i)）$K=\bigcup_n(K\cap F_n)$ であり、[D-L3](i) より各項は $K$ の閉集合で、$K$ での内部が空である。よって $K$ は第一類空間である。
 3. （(ii)）$\bar K\subseteq\bigcup F_n$ より $\bar K=\bigcup_n(\bar K\cap F_n)$。$\bar K=G$ の場合を含めて、$G$ を $\bar K$ の空でない開集合とする。$G=\bigcup_n(G\cap F_n)$ で、$G\cap F_n$ は $G$ で閉である。$G$ での内部は $\bar K$ の開集合で $\bar K\cap F_n$ に含まれるので、[D-L3](ii) より空である。よって $G$ は空でない第一類空間で、Baire でない [標準: 空でない Baire 空間は自身の中で第一類でない]。
 4. （(iii)）3 の対偶による。局所コンパクト Hausdorff 空間の閉部分空間は局所コンパクト Hausdorff で、Baire である [標準: 局所コンパクト Hausdorff 空間についての Baire の範疇定理]。$M_3$ 空間は Hausdorff である [L-0002]。∎
- 方法の限界を示す例：$X=\mathbb Q$（通常の位相）、$F_n=\{q_n\}$（$\mathbb Q$ の番号付け）。$X$ は $M_3$ で、各 $F_n$ は閉 $M_1$、しかも $X$ の中で内部が空である。$X$ 自身は第一類空間である。したがって「被覆の各片が疎」という [D-L3] の情報と可算被覆とは両立し、範疇の議論だけでは (T) に矛盾を導けない。（この $X$ は可算なので $M_1$ である [L-0021]。(T) の反例ではない。仮定の確認：$\mathbb Q$ は距離空間なので $M_3$［SPEC §6］、各点は閉で $M_1$、和は $\mathbb Q$。）また、[L-0236](1) より $A_H(Y)=\emptyset$ の空でない $M_3$ 空間はもともと第一類なので、[D-L5](i) は [L-0285](3) の残る型を排除しない。

### D-L6（各片ごとの議論の限界）
- 主張：次の 2 命題は同値である。(S) 全ての $M_3$ 空間 $X$ と、部分空間として $M_1$ である全ての閉集合 $F\subseteq X$ について、$F\cap K_H(X)=\emptyset$。$(P)$ 全ての $M_3$ 空間は $M_1$。
- 依存：[L-0281](1)、SPEC §6（有限 $T_1$ 空間は $M_1$）
- 証明：
 1. $(P)\Rightarrow$(S)：[L-0281](1) より $K_H(X)=\emptyset$。
 2. (S)$\Rightarrow(P)$：$X$ を $M_3$ とし、$p\in X$ をとる。$\{p\}$ は $T_1$ 性より閉で、1 点空間は $M_1$ である。(S) より $p\notin K_H(X)$。$p$ は任意なので $K_H(X)=\emptyset$ となり、[L-0281](1) より $X$ は $M_1$。$X=\emptyset$ なら自明である。∎
- 意味：(T) を「各 $F_n$ について $F_n\cap K_H(X)=\emptyset$ を、$F_n$ が閉 $M_1$ であることだけから示す」形で証明すると、それはそのまま $(P)$ の証明になる。$(P)$ を経由しない (T) の証明は、片ごとの性質だけでなく、被覆全体の性質（[D-L4] では局所有限性）を使うことになる。

### D-L7（作用素の構成。対角条件 (★★) のもとで）
- 設定：$(X,\tau)$ を $M_3$ 空間、$Y\subseteq X$ を閉集合とする。写像 $G$ は、各閉集合 $D\subseteq X$ と $j\in\mathbb N$ に開集合 $G(D,j)$ を対応させ、次の 3 条件を満たすとする。(G1) $D\subseteq G(D,j+1)\subseteq G(D,j)$。(G2) $D_1\subseteq D_2$ なら $G(D_1,j)\subseteq G(D_2,j)$。(G3) $x\notin D$ なら、ある $m$ で $x\notin\operatorname{cl}G(D,m)$。（[L-0007] の $G$ はこれを満たす。[L-0007](1)(2)(3) による。）$\{\mathcal B_j\}_{j\in\mathbb N}$ は部分空間 $Y$ の開集合の族の列で、各 $\mathcal B_j$ は $Y$ で CP とする。
 (★★) 全ての $y\in Y$ と、$y$ を含む全ての $W\in\tau_Y$ について、ある $j$ と $U\in\mathcal B_j$ が存在して $y\in U\subseteq\operatorname{cl}_YU\subseteq W\cap G(\{y\},j)$。
- 主張：この設定のもとで、$X$ の閉集合の対 $(D,F)$ に集合 $M(D,F)\subseteq X$ を対応させる写像 $M$ で、$Z:=Y$ として [L-0264](1) の条件 (a)–(d) を満たすものが存在する。
- 依存：[L-0270](2)、[標準: (CP′)]
- 証明：
 1. 各 $j$ について [L-0270](2) を $F:=Y$、$\mathcal U:=\mathcal B_j$ に適用する。$\Lambda_j:=\{(U,N)\in\mathcal B_j\times\tau:\operatorname{cl}_YU\subseteq N\}$ に添字付けられた $X$ の閉集合の CP 族 $\{Q_j(U,N)\}_{(U,N)\in\Lambda_j}$ で、$Q_j(U,N)\cap Y=\operatorname{cl}_YU$、$Q_j(U,N)\subseteq N$、$U\subseteq\operatorname{int}Q_j(U,N)$ を満たすものを得る。
 2. 閉集合 $D,F$ に対し、$N_j(D,F):=G(D,j)\setminus F$（開集合）、
 $$\Sigma(D,F):=\{(j,U):j\in\mathbb N,\ U\in\mathcal B_j,\ \operatorname{cl}_YU\subseteq N_j(D,F)\},\qquad M(D,F):=\bigcup_{(j,U)\in\Sigma(D,F)}Q_j(U,N_j(D,F))$$
 とおく。$(j,U)\in\Sigma(D,F)$ なら $(U,N_j(D,F))\in\Lambda_j$ なので、$Q_j$ は定義されている。
 3. （(a)）各項は $Q_j(U,N_j(D,F))\subseteq N_j(D,F)\subseteq X\setminus F$。
 4. （(b)）$y\in(D\cap Y)\setminus F$ とする。$W:=Y\setminus F\in\tau_Y$ は $y$ を含む。(★★) より、$j$ と $U\in\mathcal B_j$ で $y\in U\subseteq\operatorname{cl}_YU\subseteq(Y\setminus F)\cap G(\{y\},j)$ となるものがある。(G2) と $\{y\}\subseteq D$ より $G(\{y\},j)\subseteq G(D,j)$ なので、$\operatorname{cl}_YU\subseteq N_j(D,F)$、すなわち $(j,U)\in\Sigma(D,F)$。よって $y\in U\subseteq\operatorname{int}Q_j(U,N_j(D,F))\subseteq\operatorname{int}M(D,F)$。
 5. （(d)）$M(D,F)\cap Y=\bigcup_{\Sigma}\operatorname{cl}_YU$。各 $U$ について $U\subseteq\operatorname{int}M(D,F)$ なので、$\operatorname{cl}_YU\subseteq\operatorname{cl}_XU\subseteq\operatorname{cl}\operatorname{int}M(D,F)$。
 6. （(c)）$\{(D_i,F_i)\}_{i\in I}$ を閉集合の対の族で $\{D_i\}$ が CP なものとし、$M_i:=M(D_i,F_i)$、$\Sigma_i:=\Sigma(D_i,F_i)$ とおく。(CP′) を確かめる。$J\subseteq I$ と、$x\notin\bigcup_{i\in J}(D_i\cup M_i)$ をとる。
 　6a. $D:=\bigcup_{i\in J}D_i$ は閉である（$\{D_i\}$ が閉集合の CP 族）。$x\notin D$ なので、(G3) より $x\notin\operatorname{cl}G(D,m)$ となる $m$ がある。
 　6b. $i\in J$、$(j,U)\in\Sigma_i$、$j\ge m$ なら、(G2)(G1) より $Q_j(U,N_j(D_i,F_i))\subseteq G(D_i,j)\subseteq G(D,j)\subseteq G(D,m)$。
 　6c. $j<m$ の各 $j$ について、$A_j:=\bigcup\{Q_j(U,N_j(D_i,F_i)):i\in J,\ (j,U)\in\Sigma_i\}$ は、閉集合の CP 族 $\{Q_j(U,N)\}_{\Lambda_j}$ の元の集まりの和なので閉である。また $A_j\subseteq\bigcup_{i\in J}M_i$ なので $x\notin A_j$。
 　6d. $O:=X\setminus\bigl(D\cup\operatorname{cl}G(D,m)\cup\bigcup_{j<m}A_j\bigr)$ は $x$ の開近傍で、6b、6c より $\bigcup_{i\in J}(D_i\cup M_i)$ と交わらない。
 　6e. $J=\{i\}$ のときから各 $D_i\cup M_i$ は閉、一般の $J$ から族が CP であることが出る。∎
- 注：[L-0263](2) の証明で距離を使うのは、ステップ 6（直径の小さい局所有限被覆）、10（(b)）、14（$x\in Z$ で $j$ が大きい場合の (c)）である。D-L7 では、(c) の「大きい $j$ の切断」を直径ではなく上限 $G(D,j)$ で行う。その代わりに、この構成では (b) を示すのに (★★) を仮定として使う。(★★) なしで (b) が出るかどうかは分からない。[L-0263](2) のステップ 13 の $V_n(x)$ の議論は D-L7 では使わない（6c のとおり、選ばれた片の和が閉であることで足りる）。

### D-L8（(★★) を $Y$ の内在的な条件に帰着する）
- 定義（条件 (P★)）：位相空間 $Y$ が (P★) を満たすとは、次の (i)(ii)(iii) を満たす $g$ と $\{\mathcal B_j\}$ が存在することをいう。(i) $g$ は $Y$ の各閉集合 $E$ と $j\in\mathbb N$ に $Y$ の開集合 $g(E,j)$ を対応させ、$E\subseteq g(E,j+1)\subseteq g(E,j)$、$E_1\subseteq E_2\Rightarrow g(E_1,j)\subseteq g(E_2,j)$、かつ $x\in Y\setminus E$ ならある $m$ で $x\notin\operatorname{cl}_Yg(E,m)$。(ii) 各 $\mathcal B_j$ は $Y$ の開集合からなる CP 族。(iii) 全ての $y\in Y$ と、$y$ を含む全ての $W\in\tau_Y$ について、ある $j$ と $U\in\mathcal B_j$ で $y\in U\subseteq\operatorname{cl}_YU\subseteq W\cap g(\{y\},j)$。
- 主張：$(X,\tau)$ を $M_3$ 空間、$Y\subseteq X$ を閉集合とし、部分空間 $Y$ が (P★) を $g,\{\mathcal B_j\}$ で満たすとする。このとき (G1)(G2)(G3) を満たす写像 $G'$ で、同じ $\{\mathcal B_j\}$ について (★★) が成り立つものが存在する。
- 依存：[L-0007]、[L-0263](1)
- 証明：
 1. [L-0007] の $G$ をとり、$\Omega_j:=G(Y,j)$ とおく。[L-0263](1) の $\mu$ をとる。$\mu(x,U)$ は開で $x\in\mu(x,U)\subseteq U$、また $\mu(x,U)\cap\mu(z,V)\neq\emptyset$ なら $x\in V$ または $z\in U$ である。
 2. $Y$ の開集合 $V$ に対し、$\widetilde V:=\bigcup\{\mu(z,X\setminus(Y\setminus V')):V'\in\tau_Y,\ V'\subseteq V,\ z\in V'\}$ とおく。$Y\setminus V'$ は $X$ で閉で $z$ を含まないので、$\mu$ の引数は意味を持つ。$\widetilde V$ は開集合で、$V\subseteq\widetilde V$（$V'=V$ の項）、かつ $V_1\subseteq V_2\Rightarrow\widetilde{V_1}\subseteq\widetilde{V_2}$（定義から）である。
 3. （閉包の制御）$x\in Y$、$B\in\tau_Y$、$x\in B$、$B\cap V=\emptyset$ なら $x\notin\operatorname{cl}_X\widetilde V$。証明：$O:=\mu(x,X\setminus(Y\setminus B))$ は $x$ の開近傍である。$O$ がある $\mu(z,X\setminus(Y\setminus V'))$（$z\in V'\subseteq V$）と交わるとする。1 より $x\in X\setminus(Y\setminus V')$ または $z\in X\setminus(Y\setminus B)$。$x,z\in Y$ なので、$x\in V'\subseteq V$ または $z\in B$ となる。前者は $x\in B$、$B\cap V=\emptyset$ に反し、後者は $z\in V$、$B\cap V=\emptyset$ に反する。よって $O\cap\widetilde V=\emptyset$。
 4. $G'(D,j):=G(D,j)\cup\bigl(\Omega_j\cap\widetilde{g(D\cap Y,j)}\bigr)$ とおく（$D\cap Y$ は $Y$ で閉）。
 5. （(G1)）$D\subseteq G(D,j+1)\subseteq G'(D,j+1)$。$G$、$\Omega_j$、$g(\cdot,j)$ は $j$ について減少し、$\widetilde{\ \cdot\ }$ は単調なので $G'(D,j+1)\subseteq G'(D,j)$。
 6. （(G2)）$G$、$g$、$\widetilde{\ \cdot\ }$ の単調性による。
 7. （(G3)）$x\notin D$ とする。[L-0007](3) より $x\notin\operatorname{cl}G(D,m_1)$ となる $m_1$ がある。
 　- $x\notin Y$ のとき：[L-0007](3) より $x\notin\operatorname{cl}\Omega_{m_2}$ となる $m_2$ がある。$m:=\max(m_1,m_2)$ とすると、$\operatorname{cl}G'(D,m)=\operatorname{cl}G(D,m)\cup\operatorname{cl}(\Omega_m\cap\cdots)\subseteq\operatorname{cl}G(D,m_1)\cup\operatorname{cl}\Omega_{m_2}$ は $x$ を含まない。
 　- $x\in Y\setminus D$ のとき：$x\in Y\setminus(D\cap Y)$ なので、(P★)(i) より $x\notin\operatorname{cl}_Yg(D\cap Y,m_3)$ となる $m_3$ がある。$V:=g(D\cap Y,m_3)$、$B:=Y\setminus\operatorname{cl}_YV$ に 3 を使うと $x\notin\operatorname{cl}\widetilde V$。$m:=\max(m_1,m_3)$ とすると $g(D\cap Y,m)\subseteq V$ なので、$\operatorname{cl}G'(D,m)\subseteq\operatorname{cl}G(D,m_1)\cup\operatorname{cl}\widetilde V$ は $x$ を含まない。
 8. （(★★)）$y\in Y$ について、$Y\subseteq\Omega_j$ と 2 から $g(\{y\},j)\subseteq\Omega_j\cap\widetilde{g(\{y\},j)}\subseteq G'(\{y\},j)$。したがって (P★)(iii) の $U$ は $\operatorname{cl}_YU\subseteq W\cap G'(\{y\},j)$ を満たす。∎

### D-L9（(P★) を満たす閉集合の可算和）
- 主張：$(X,\tau)$ を $M_3$ 空間とし、$X=\bigcup_{k\in\mathbb N}Y_k$ で、各 $Y_k$ は $X$ の閉集合、部分空間 $Y_k$ は (P★) を満たすとする（$Y_k=\emptyset$ を許す）。このとき $X$ は $M_1$ である。とくに、部分空間として距離化可能な閉集合は (P★) を満たす。
- 依存：[D-L7]、[D-L8]、[L-0264](1)、[L-0281](1)、[L-0025](a)、[L-0005]、[標準: 局所有限族は CP]
- 証明：
 1. 各 $k$ について [D-L8] で $G'_k$ を作り、[D-L7]（$Y:=Y_k$、$G:=G'_k$）で (a)–(d) を満たす $M^{(k)}$ を得る。$Y_k=\emptyset$ なら $M^{(k)}:=\emptyset$ で (a)–(d) が成り立つ（(c) は $\{D_i\}$ の仮定そのもの）。
 2. [L-0264](1) より $C_{\mathrm{CP}}(X)=X$。[L-0281](1) より $X$ は $M_1$。
 3. （距離化可能な $Y$）$d$ を $Y$ の距離とする。$E\neq\emptyset$ なら $g(E,j):=\{y:d(y,E)<2^{-j}\}$、$g(\emptyset,j):=\emptyset$ とおく。開、$j$ について減少、$E$ について単調、$E\subseteq g(E,j)$ は明らかである（距離関数の連続性と定義による）。$x\notin E$（$E$ は閉で空でない）なら $r:=d(x,E)>0$ で、$2^{-m}<r/2$ ならば $\operatorname{cl}_Yg(E,m)\subseteq\{d(\cdot,E)\le2^{-m}\}$ は $x$ を含まない。$\mathcal B_j$ は、$Y$ の半径 $2^{-j-2}$ の開球による被覆の、局所有限な開細分とする。$Y$ は $M_3$［L-0005］なので [L-0025](a) が使える。局所有限族は CP である。(iii)：$y\in W\in\tau_Y$ に対し、開球 $B_d(y,2^{-j})\subseteq W$ となる $j$ をとり、$y\in U\in\mathcal B_j$ をとる。$U$ の直径は $2^{-j-1}$ 以下なので、$\operatorname{cl}_YU\subseteq\{z:d(z,y)\le2^{-j-1}\}\subseteq B_d(y,2^{-j})=W\cap g(\{y\},j)$ となる（$B_d(y,2^{-j})\subseteq W$ による）。∎
- 位置づけ：距離化可能な場合は、[L-0264](2)（[L-0263](2) 経由）の別証明になる。(P★) を満たす閉集合と距離化可能な閉集合が混ざった可算和でも、同じ証明が通る。

## 目標の証明（または反例）
(T) は示せなかった。示したのは次のとおりである。
- 有限和（ブリーフィングの「まず有限和で成り立つかを決める」）：**成り立つ**。[D-L4] の最後の文。より一般に、$K_H(X)$ を覆う局所有限な閉 $M_1$ 族があれば $X$ は $M_1$ である。帰結として、$M_1$ でない $M_3$ 空間は閉 $M_1$ 部分空間の有限和、局所有限和にならない。
- 可算和に進む段で壊れる箇所：
 (1) 範疇の議論（[D-L3]→[D-L4]）は、「疎な閉集合の有限和は疎」に依存している。可算和では、$K_H(X)$ と（$X=\bigcup F_n$ のとき）$\operatorname{cl}K_H(X)$ が第一類空間になるところまでしか言えない（[D-L5]）。具体例 $\mathbb Q=\bigcup_n\{q_n\}$ は、各片が疎な閉 $M_1$ 集合でありながら可算和が全体になる $M_3$ 空間である。したがって、この情報だけでは矛盾が出ない。また [L-0236](1) より、[L-0285](3) の残る型はもともと第一類である。
 (2) 片ごとの議論で $F_n\cap K_H(X)=\emptyset$ を示す方法は、[D-L6] によりそれだけで $(P)$ を示すことになる。
 (3) 作用素の議論（[L-0264](1)）では、[D-L7]–[D-L9] により、各片が (P★) を満たせば (T) が成り立つ。各 $M_1$ 片が (P★) を満たすかどうかは分からない。これが止まった段である（「行き詰まった箇所」を参照）。
- 部分結果としての (T) の成立範囲：(T) は次の場合に成り立つ。(i) 被覆が局所有限な場合（[D-L4]）。(ii) $\operatorname{cl}K_H(X)$ が Baire の場合、とくに $X$ が局所コンパクトの場合（[D-L5](iii)）。(iii) 各 $F_n$ が (P★) を満たす場合（[D-L9]）。

## 行き詰まった箇所（あれば）
**止まった段**：(T) の全体を [D-L9] から出すために、次を示そうとして止まった。（これは十分条件である。(T) に必要かどうかは調べていない。）

> (Q★) 全ての $M_1$ 空間 $Y$ は (P★) を満たす。すなわち、$Y$ の単調な閉集合層化 $g$（[D-L8] の定義 (i)）と、σ-CP 開基 $\bigcup_j\mathcal B_j$ で、全ての $y\in W\in\tau_Y$ に対し、ある $j$ と $U\in\mathcal B_j$ で $y\in U\subseteq\operatorname{cl}_YU\subseteq W\cap g(\{y\},j)$ となるものが存在する。

(Q★) から (T) が出る（[D-L9]）。(Q★) は $M_1$ 空間についての主張なので、$(P)$ を仮定しない。しかし (Q★) が成り立つかどうかは分からない。

困難の中身：同じ添字 $j$ で、「$\mathcal B_j$ に $y$ を含む十分小さい元がある」ことと、「その元が $g(\{y\},j)$ に入る」ことの両方を、この構成では要求する。$g(\{y\},j)$ は $j$ について減少するので、これは対角条件である。基の添字を $\mathcal B'_j:=\bigcup_{k\le j}\mathcal B_k$ に累積させても、$g$ を一様に遅くしても（$g(E,h(j))$、$h\to\infty$）、点 $y$ と近傍 $W$ ごとの速さ $c_{y,W}(i):=\min\{k:\exists U\in\mathcal B_k,\ y\in U\subseteq\operatorname{cl}U\subseteq W\cap g(\{y\},i)\}$ が、一つの関数 $h$ で抑えられるかどうかは分からない。$y$ が第一可算でない点では、$W$ を動かしたときの $\{c_{y,W}\}_W$ が $\omega^\omega$ で「どの関数にもどこでも上回られない」形になりうるかどうかが要点である。これは推測であり、確かめていない。

確かめた例：距離化可能な空間（[D-L9]）と、可算な扇空間 $S_\omega$（手計算。$g(\{p\},j):=\{p\}\cup\{x_{n,k}:k\ge j\}$、$\mathcal B_0:=\{\{p\}\cup\{x_{n,k}:k\ge f(n)\}:f\in\omega^\omega\}$、$\mathcal B_j\ni\{x_{n,k}\}$ $(n,k\le j)$ で (P★) が成り立つ）は (P★) を満たす。$S_\omega$ は可算なので、[L-0021] によりもともと $M_1$ であり、新しい情報ではない。

別の形の十分条件：
- (Q1) $M_1$ 空間 $F$ と、それを閉集合として含む $M_3$ 空間 $X$ について、$F$ に沿う (a)(c)(e) 型の作用素（[L-0275]）が存在する。（これから [L-0275](1) で (T) が出る。）

## 探索の記録（短く）
- 有限和：[L-0188] と [L-0271](3) をそのまま組み合わせると、$X=F_0\cup F_1$ で $K_H(X)\subseteq F_0$ となった（$X\setminus F_0$ は $F_1$ の開集合）。これを開集合 $W$ に局所化したものが [D-L2] である。
- 可算和を範疇で扱う方法：[D-L5] まで進めた。$\operatorname{cl}K_H(X)$ へ移っても $\operatorname{cl}K_H(X)\cap F_n$ が $M_1$ かどうかは分からない（ブリーフィングの注意 (i)）。各 $F_n$ が閉部分空間について遺伝的に $M_1$ だと仮定しても、[L-0271](1) より $K_H(X)\subseteq K_H(\bar K)$ となり、同じ状況が $\bar K$ の中で再現されるだけだった。
- 1 つの $F_n$ の CP 基を [L-0270](2) で延長し、その内部をとって $p\in F_n$ の $A_H$ の証拠にする方法：内部の族が CP とは限らない（[X-0003]）。さらに [D-L6] により、この方向が成功すれば $(P)$ そのものになるので捨てた。
- [L-0263](2) の直径を σ-CP 基の添字に置き換える方法：$x\in Y$ で添字 $j$ が大きい片の切断が得られなかった。その切断を「片が $j$ 以上の層に属すれば、$x$ のある近傍に交わる片は $x$ の与えられた近傍に含まれる」という形で要求すると、各層が $Y$ を覆う限り、$\{\operatorname{St}(x,\mathcal Q_j)\}_j$ が $x$ の可算近傍基になる。（証明：$x\in O$ に対し $j_0$ と $P$ をとると、$x$ を含む $\mathcal Q_{j_0}$ の元は $P$ と交わるので $O$ に含まれる。）したがってその形の切断は $Y$ を第一可算な空間に限る。そこで切断を $G(D,j)$ による上限に替えたものが [D-L7] である。
- 反例側：(T) を破る $X$ は $(\neg P)$ の証拠になる。構成の候補は得られなかった。[D-L4] より、そのような $X$ の被覆 $\{F_n\}$ は $K_H(X)$ の近くで局所有限にならない。[D-L5] より、$\operatorname{cl}K_H(X)$ は第一類空間である。[D-L9] より、片のうち少なくとも一つは (P★) を満たさない。
- 計算実験：この方向では有限計算で確かめられる対象がなかったので、スクリプトは書いていない。

## 形式化メモ
- [D-L1]–[D-L4] は形式化しやすい。必要なのは、部分空間の部分空間（`Subtype` の入れ子）と、もとの空間の部分空間との同一視である。Mathlib では `Topology.IsEmbedding.subtypeVal` の合成、または `Set.inclusion` を使った同相が必要になる。この同一視の宣言名は検索で確かめていない。[L-0188] と [L-0271] の形式版の主張の型（部分空間の取り方）に合わせるのが最も手間がかかると思われる。
- 「疎な閉集合の有限和は内部が空」は Mathlib の `interior_union_isClosed_of_interior_empty` に当たる主張だと思われる（名前は未確認）。局所有限性は `LocallyFinite` で書ける。
- [D-L5](iii) の Baire 性は Mathlib の `BaireSpace` と `dense_iUnion_interior_of_closed` 系の補題を使う（名前は未確認）。
- [D-L7]、[D-L8] は [L-0263](2)、[L-0270](2) と同程度の規模になる。$\Sigma(D,F)$ の添字に依存型が入る（$U\in\mathcal B_j$）ので、`Sigma` 型での添字付けが必要である。
