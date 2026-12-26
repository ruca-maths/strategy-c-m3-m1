# 草稿 R37-P4

## 結果の分類
部分結果
（中間の主張 P4-M は、下の証明で達成。最終の標的「正則閉部分空間への M_1 の遺伝」は未達。主定理との同値も未証明。依存補題の多くは「非形式検証済み（LLM の検証のみ、形式未着手）」であり、この草稿自体は「草稿」である。）

## 目標（明示形）と SPEC との関係
以下の空間はすべて `Type 0`、$\mathbb N=\{0,1,\dots\}$。

- **用語**：族（添字付き族 $\{A_i\}_{i\in I}$）が CP とは、全ての $J\subseteq I$ で $\operatorname{cl}\bigcup_JA_i=\bigcup_J\operatorname{cl}A_i$ となること。集合族では任意の部分族で同じ等式。空間 $Z$ が **(E)** を持つとは、$Z$ の全ての閉集合が $Z$ で CP 外開基（開集合の CP 族で、各元がその閉集合を含み、それを含む任意の開集合がある元を含むもの）を持つこと。
- **RC（最終の標的）**：$Y$ が $M_1$、$V\subseteq Y$ が開集合なら、部分空間 $\operatorname{cl}_YV$ は $M_1$。
- **P4-M**：$X$ が $M_3$、$F\subseteq X$ が閉、部分空間 $F$ と $X\setminus F$ がともに $M_1$ なら、$X$ は $M_1$。
- **この草稿の主張（定理 T）**：$X$ が $M_3$ で、$X=\bigcup_{k\in\mathbb N}S_k$、各 $S_k$ は局所閉（閉集合と開集合の共通部分）で部分空間として (E) を持つなら、$X$ は (E) を持ち $M_1$。
- T は P4-M を含む（$S_0=F$、$S_1=X\setminus F$。$M_1\Rightarrow$(E) は [L-0438]）。SPEC の主張（全ての $M_3$ が $M_1$）に対しては途中の補題であり、主定理の証明ではない。閉部分空間への $M_1$ の遺伝は使っていない。

## 概略（5〜10行）
1. [L-0435] の証明では、閉片 $Z$ 自身の (E) は「閉 CP 族を膨らませる作用素」を作る段だけで使う。
2. その作用素は、$Z$ を含むより大きい局所閉部分空間 $S$ の (E) からも作れる。[L-0434] を $S$ で使い、得た正則閉族の内部を [L-0270](2) で $X$ の閉 CP 族に広げる。
3. $S=C\cap O$（$C$ 閉、$O$ 開）は、閉集合 $Z=C\cap P_m$（$P_m\subseteq O$ 閉、$O=\bigcup P_m$）の可算和である。片 $Z$ 自身が (E) や $M_1$ を持つことは要らない。
4. 作用素を使う再帰（[L-0435] の証明の C・D と同じ形）をもう一度書き、(E) と $M_1$ を得る。
5. 系として P4-M と、「境界が $M_1$ の正則閉部分空間は $M_1$」を得る。

## 補題と証明

以下 D-L1〜D-L3 では $X$ は $M_3$ 空間。$\operatorname{cl},\operatorname{int}$ は断らなければ $X$ でとる。$G$ は $X$ に対する [L-0007] の写像。

### D-L1（跡の族）
- 主張: [L-0146]（と [L-0129](1) の条件）により、開近傍 $V_n(z)$ を、$V_{n+1}(z)\subseteq V_n(z)$、$z'\in V_n(z)\Rightarrow V_n(z')\subseteq V_n(z)$、かつ閉集合 $K$ と $p\notin K$ にある $n$ で $p\notin\operatorname{cl}V_n(K)$（$V_n(K):=\bigcup_{z\in K}V_n(z)$）となるようにとる。$Z$ を閉集合、$\{D_j\}_{j\in\Lambda}$ を閉集合の CP 族とする。$j\in\Lambda$ と閉集合 $F$ と $n$ に対し $B(j,F,n):=(D_j\cap Z)\setminus V_n(F)$ とおくと、各 $n$ で $\{B(j,F,n)\}_{(j,F)}$ は閉集合の CP 族である。
- 依存: [L-0146], [L-0129]
- 証明:
  1. 各 $B(j,F,n)$ は閉。閉集合の族の CP 性は、任意の部分和が閉であることと同じ。
  2. $J$ を対 $(j,F)$ の集合、$x\notin\bigcup_JB(j,F,n)$ とする。$x\notin Z$ なら $X\setminus Z$ が求める近傍。
  3. $x\in Z$ とし、$J_1:=\{(j,F)\in J:x\in V_n(F)\}$、$J_2:=J\setminus J_1$ とおく。$J_1$ では推移性より $V_n(x)\subseteq V_n(F)$ なので、$V_n(x)$ は $B(j,F,n)$ と交わらない。
  4. $J_2$ では $x\in Z$、$x\notin V_n(F)$、$x\notin B(j,F,n)$ より $x\notin D_j$。$\{D_j\}$ が CP なので $N:=X\setminus\bigcup_{J_2}D_j$ は $x$ の開近傍。
  5. $V_n(x)\cap N$ は $\bigcup_JB(j,F,n)$ と交わらない。∎

### D-L2（局所閉な (E) 部分空間から作る膨張作用素）
- 主張: $C$ を閉集合、$O$ を開集合とし、$S:=C\cap O$ は部分空間として (E) を持つとする。$P\subseteq O$ を閉集合、$Z:=C\cap P$ とする。$\{D_j\}_{j\in\Lambda}$ を閉集合の CP 族とする。このとき、$j\in\Lambda$ と閉集合 $F$ の対に $M(j,F)\subseteq X$ を定めて次を満たせる。
  (a) $M(j,F)\cap F=\emptyset$。
  (b) $(D_j\cap Z)\setminus F\subseteq\operatorname{int}M(j,F)$。
  (c) $\{D_j\cup M(j,F)\}_{(j,F)}$ は閉集合の CP 族。
  (d) $M(j,F)\cap Z\subseteq\operatorname{cl}\operatorname{int}M(j,F)$。
- 依存: D-L1, [L-0005], [L-0007], [L-0009], [L-0013], [L-0270], [L-0434]
- 証明:
  1. [L-0013] の正規性で開集合 $G'$ を $P\subseteq G'\subseteq\operatorname{cl}G'\subseteq O$ ととり、$F_0:=C\cap\operatorname{cl}G'$ とおく。$F_0$ は $X$ の閉集合で、$Z\subseteq F_0\subseteq S$、$Z\subseteq C\cap G'$。
  2. $B_\alpha:=B(j,F,n)$（$\alpha=(j,F,n)$）は D-L1 により、$n$ ごとに閉 CP 族。$B_\alpha\subseteq Z\subseteq S$ なので $S$ の閉集合の CP 族でもある。
  3. $H_\alpha:=S\cap G'\cap(G(D_j,n)\setminus F)$ は $S$ の開集合。$B_\alpha\subseteq D_j\subseteq G(D_j,n)$、$B_\alpha\subseteq Z\subseteq S\cap G'$、$F\subseteq V_n(F)$ より $B_\alpha\cap F=\emptyset$。よって $B_\alpha\subseteq H_\alpha$。
  4. [L-0005] より $S$ は $M_3$。仮定より (E) を持つ。各 $n$ で [L-0434] を空間 $S$、族 $\{B_\alpha\}$、開集合 $H_\alpha$ に使い、$S$ の正則閉集合の CP 族 $\{W_\alpha\}$ で $B_\alpha\subseteq\operatorname{int}_SW_\alpha\subseteq W_\alpha\subseteq H_\alpha$ となるものを得る。
  5. $W_\alpha\subseteq C\cap G'$ なので $\operatorname{cl}W_\alpha\subseteq C\cap\operatorname{cl}G'=F_0\subseteq S$。よって $\operatorname{cl}W_\alpha=\operatorname{cl}_SW_\alpha=W_\alpha$、つまり $W_\alpha$ は $X$ の閉集合。
  6. $U_\alpha:=\operatorname{int}_SW_\alpha$ とおく。$\operatorname{cl}_SU_\alpha=W_\alpha$。[L-0009]（$S$ で、$W_\alpha$ の値の集合に適用）より $\{U_\alpha\}$ は $S$ の CP 開族。
  7. $U_\alpha\subseteq C\cap G'\subseteq F_0\subseteq S$ なので $U_\alpha$ は $F_0$ の開集合。任意の部分族で $\operatorname{cl}_{F_0}\bigcup U_\alpha=F_0\cap\operatorname{cl}_S\bigcup U_\alpha=F_0\cap\bigcup\operatorname{cl}_SU_\alpha=\bigcup\operatorname{cl}_{F_0}U_\alpha$。よって $\{U_\alpha\}$ は $F_0$ の CP 開族で、$\operatorname{cl}_{F_0}U_\alpha=W_\alpha$。
  8. $N_\alpha:=G(D_j,n)\setminus F$ は $X$ の開集合で $W_\alpha\subseteq H_\alpha\subseteq N_\alpha$。[L-0270](2) を閉集合 $F_0$ と族 $\{U_\alpha\}$（$n$ ごと）に使い、$X$ の閉集合の CP 族 $\{Q_\alpha=Q(U_\alpha,N_\alpha)\}$ で $Q_\alpha\cap F_0=W_\alpha$、$Q_\alpha\subseteq N_\alpha$、$U_\alpha\subseteq\operatorname{int}Q_\alpha$ となるものを得る。[L-0270] の族は対 $(U,N)$ の値で添字されるが、重複を許しても部分和は同じ集合部分族の和なので、$\alpha$ で添字した族も CP。
  9. $M(j,F):=\bigcup_nQ(j,F,n)$ とおく。
  10. (a)：$Q_\alpha\subseteq N_\alpha\subseteq X\setminus F$。
  11. (b)：$y\in(D_j\cap Z)\setminus F$ なら、D-L1 の $V_n$ の性質で $y\notin\operatorname{cl}V_n(F)$ となる $n$ があり、$y\in B(j,F,n)\subseteq U(j,F,n)\subseteq\operatorname{int}Q(j,F,n)$。
  12. (d)：$y\in M(j,F)\cap Z$ なら、ある $n$ で $y\in Q_\alpha\cap Z\subseteq Q_\alpha\cap F_0=W_\alpha$。5〜7 より $W_\alpha=\operatorname{cl}U_\alpha$（$F_0$ は閉なので $X$ の閉包と一致）。8 より $\operatorname{cl}U_\alpha\subseteq\operatorname{cl}\operatorname{int}Q_\alpha\subseteq\operatorname{cl}\operatorname{int}M(j,F)$。
  13. (c)：$J$ を $(j,F)$ の集合、$x\notin\bigcup_J(D_j\cup M(j,F))$ とする。$K:=\bigcup_JD_j$ は閉で $x\notin K$。[L-0007](3) より $x\notin\operatorname{cl}G(K,m)$ となる $m$ がある。$n\ge m$ では $Q(j,F,n)\subseteq G(D_j,n)\subseteq G(D_j,m)\subseteq G(K,m)$。$n<m$ の各 $n$ では、$\{Q(j,F,n)\}_J$ は閉 CP 族の部分族で、どれも $x$ を含まないから、和は $x$ を含まない閉集合。$X\setminus K$、$X\setminus\operatorname{cl}G(K,m)$、有限個の $n<m$ の和の補集合の共通部分は、$x$ の開近傍で $\bigcup_J(D_j\cup M(j,F))$ と交わらない。$J$ は任意（1 点集合を含む）なので (c) が成り立つ。∎

### D-L3（定理 T）
- 主張: $X$ を $M_3$ 空間、$X=\bigcup_{k\in\mathbb N}S_k$、各 $S_k$ は局所閉で部分空間として (E) を持つとする。このとき
  (i) 閉集合の任意の CP 族 $\{D_i\}_{i\in I}$ と開集合 $W_i\supseteq D_i$ に対し、正則閉集合の CP 族 $\{C_i\}$ で $D_i\subseteq\operatorname{int}C_i$、$C_i\subseteq W_i$ となるものがある。
  (ii) $X$ は (E) を持つ。
  (iii) $X$ は $M_1$。
- 依存: D-L2, [L-0007], [L-0009], [L-0013], [L-0263](1), [L-0281]
- 証明:
  1. $X=\emptyset$ なら自明。$S_k=C_k\cap O_k$ と書く。[L-0013] の完全正規性より $O_k=\bigcup_mP_{k,m}$（$P_{k,m}$ 閉）。$Z_{k,m}:=C_k\cap P_{k,m}$ は閉で、$\bigcup_{k,m}Z_{k,m}=X$。
  2. 写像 $\varepsilon:\mathbb N\to\mathbb N^2$ を、各値を無限回とるようにとり、$Z_t:=Z_{\varepsilon(t)}$ とおく。各 $Z_t$ について、D-L2 の仮定（$C,O,P$）が成り立つ。$E$ や $C_i$ と記号が重ならないよう、以下 $S_k,C_k,O_k$ は使わない。
  3. [L-0013] の正規性で開集合 $U_i$ を $D_i\subseteq U_i\subseteq\operatorname{cl}U_i\subseteq W_i$ ととる。[L-0263](1) の写像 $\mu$ をとる（$x\in\mu(x,A)\subseteq A$、$\mu(x,A)\cap\mu(y,A')\ne\emptyset\Rightarrow x\in A'$ または $y\in A$）。$\mathfrak F$ を閉集合全体とする。
  4. $\Lambda_0:=I$、$D^0_i:=D_i$。閉 CP 族 $\{D^t_\lambda\}_{\lambda\in\Lambda_t}$ があるとき、D-L2 を $Z_t$ とこの族に使って $M_t(\lambda,F)$ をとり、$\Lambda_{t+1}:=\Lambda_t\times\mathfrak F$、$D^{t+1}_{(\lambda,F)}:=D^t_\lambda\cup M_t(\lambda,F)$ とする。(c) よりこれも閉 CP 族。$N_t(x):=X\setminus\bigcup\{D^{t+1}_\nu:x\notin D^{t+1}_\nu\}$ は $x$ の開近傍で、$i$ によらない。
  5. $i\in I$ を固定し、$\lambda_0:=i$、$E_0:=X\setminus\operatorname{cl}U_i$、$\lambda_{t+1}:=(\lambda_t,\operatorname{cl}E_t)$、$D_t':=D^t_{\lambda_t}$、$E_{t+1}:=E_t\cup\bigcup\{\mu(x,N_t(x)):x\in Z_t\setminus D'_{t+1}\}$ と帰納的に定める（$D'_0=D_i$）。$D'_t$ は閉、$E_t$ は開で、ともに増大し、$D'_{t+1}=D'_t\cup M_t(\lambda_t,\operatorname{cl}E_t)$。
  6. (I1) $D'_t\cap E_t=\emptyset$。$t=0$ は $D_i\subseteq U_i$。帰納段：(a) より $M_t(\lambda_t,\operatorname{cl}E_t)$ は $\operatorname{cl}E_t$ と交わらないので $D'_{t+1}\cap E_t=\emptyset$。$x\in Z_t\setminus D'_{t+1}$ なら、$N_t(x)\cap D'_{t+1}=\emptyset$。
  7. $y\in D'_{t+1}\cap\operatorname{cl}E_{t+1}$ かつ $y\notin\operatorname{cl}E_t$ ならば $y\in Z_t\setminus D'_t$。まず $y\in\operatorname{cl}\bigcup\mu(x,N_t(x))$（和は $x\in Z_t\setminus D'_{t+1}$）。$H:=\operatorname{cl}(Z_t\setminus D'_{t+1})\subseteq Z_t$。$y\notin H$ なら、$\mu(y,X\setminus H)$ がある $\mu(x,N_t(x))$ と交わるので、$y\in N_t(x)$ または $x\in X\setminus H$。前者は $y\in D'_{t+1}$、$x\notin D'_{t+1}$ に反し、後者は $x\in H$ に反する。よって $y\in H\subseteq Z_t$。もし $y\in D'_t$ なら、(b)（$F=\operatorname{cl}E_t$）より $y\in\operatorname{int}M_t\subseteq\operatorname{int}D'_{t+1}$。(I1) より $\operatorname{int}D'_{t+1}$ は $E_{t+1}$ と交わらず、$y\in\operatorname{cl}E_{t+1}$ に反する。
  8. (I2) $D'_t\cap\operatorname{cl}E_t\subseteq\operatorname{cl}\operatorname{int}D'_t$。$t=0$：$E_0$ は開集合 $U_i$ と交わらないので $\operatorname{cl}E_0\cap D_i=\emptyset$。帰納段：$y\in D'_{t+1}\cap\operatorname{cl}E_{t+1}$ とする。$y\in\operatorname{cl}E_t$ なら (a) より $y\in D'_t$ で、帰納法の仮定と $D'_t\subseteq D'_{t+1}$ による。$y\notin\operatorname{cl}E_t$ なら 7 より $y\in M_t(\lambda_t,\operatorname{cl}E_t)\cap Z_t$ で、(d) による。
  9. $C_i:=\bigcup_tD'_t$、$E:=\bigcup_tE_t$。単調性と (I1) より $C_i\cap E=\emptyset$。$x\notin C_i$ なら、$x\in Z_t$ となる $t$ で $x\in Z_t\setminus D'_{t+1}$ なので $x\in\mu(x,N_t(x))\subseteq E_{t+1}$。よって $E=X\setminus C_i$ で、$C_i$ は閉。$E_0\subseteq E$ より $C_i\subseteq\operatorname{cl}U_i\subseteq W_i$。
  10. 全ての $t$ で $D_i\cap\operatorname{cl}E_t=\emptyset$。$t=0$ は 8 の冒頭。帰納段：$y\in D_i\cap\operatorname{cl}E_{t+1}$ なら、帰納法の仮定より $y\notin\operatorname{cl}E_t$、また $y\in D_i\subseteq D'_{t+1}$ なので 7 より $y\notin D'_t$。$D_i\subseteq D'_t$ に反する。したがって $y\in D_i$ と $y\in Z_t$ となる $t$ に対し $y\in(D'_t\cap Z_t)\setminus\operatorname{cl}E_t$ で、(b) より $y\in\operatorname{int}M_t\subseteq\operatorname{int}C_i$。よって $D_i\subseteq\operatorname{int}C_i$。
  11. 正則閉：$x\in D'_s$ とし、$t\ge s$ で $x\in Z_t$ となるものをとる。$x\in\operatorname{cl}E_t$ なら (I2) より $x\in\operatorname{cl}\operatorname{int}D'_t$。$x\notin\operatorname{cl}E_t$ なら (b) より $x\in\operatorname{int}D'_{t+1}$。よって $C_i\subseteq\operatorname{cl}\operatorname{int}C_i$。
  12. CP：$J\subseteq I$、$x\notin\bigcup_JC_i$ とする。$x\in Z_t$ となる最小の $t$ をとる（$i$ によらない）。全ての $i\in J$ で $x\in Z_t\setminus D'_{t+1}(i)$ なので、9 より $\mu(x,N_t(x))\subseteq X\setminus C_i$。この開近傍は $i$ によらない。よって (i)。
  13. (ii)：閉集合 $H$ に対し、添字を $H$ を含む開集合 $W$ の全体、$D_W:=H$ とする（部分和は $\emptyset$ か $H$ なので CP）。(i) の $\{C_W\}$ をとる。[L-0009] より $\{\operatorname{int}C_W\}$ は CP 開族で、$H\subseteq\operatorname{int}C_W\subseteq W$。
  14. (iii)：$H=\{p\}$（$T_1$ より閉）とすると、全ての点が CP 開近傍基を持つ。[L-0281](1) より $X$ は $M_1$。∎

### D-L4（$M_1$ の開部分空間）
- 主張: $Y$ が $M_1$ 空間、$V\subseteq Y$ が開集合なら、部分空間 $V$ は $M_1$。
- 依存: [L-0006], [L-0013]
- 証明:
  1. $V=\emptyset$ なら自明。$T_1$ と正則性は部分空間に遺伝する [標準: 分離公理の遺伝]。
  2. [L-0006], [L-0013] より $Y$ は完全正規かつ正規。開集合 $H_m$（$m\in\mathbb N$）で $\operatorname{cl}_YH_m\subseteq V$、$V=\bigcup_mH_m$ となるものがある（$V=\bigcup P_m$、$P_m$ 閉、$P_m\subseteq H_m\subseteq\operatorname{cl}H_m\subseteq V$）。
  3. $\mathcal B=\bigcup_n\mathcal B_n$ を $Y$ の $\sigma$-CP 開基とし、$\mathcal B_{n,m}:=\{B\in\mathcal B_n:B\subseteq H_m\}$ とする。部分族の和の $Y$ での閉包は $\operatorname{cl}_YH_m\subseteq V$ に含まれ、$\mathcal B_n$ の CP 性より各元の閉包の和に等しい。よって $\mathcal B_{n,m}$ は $V$ で CP。
  4. $v\in G$（$G$ は $V$ の開集合）なら、$v\in H_m$ となる $m$ と、$v\in B\subseteq G\cap H_m$ となる $B\in\mathcal B$ がある。よって $\bigcup_{n,m}\mathcal B_{n,m}$ は $V$ の $\sigma$-CP 開基。∎

## 目標の証明（または反例）

### P4-M（達成。草稿）
$X$ は $M_3$、$F$ は閉、$F$ と $X\setminus F$ は $M_1$ とする。[L-0438] を各部分空間に使うと、$F$ と $X\setminus F$ は (E) を持つ。$F$ は閉、$X\setminus F$ は開なので、ともに局所閉。$S_0:=F$、$S_k:=X\setminus F$（$k\ge1$）として D-L3(iii) を使うと、$X$ は $M_1$。∎

同じ論法で、$M_3$ 空間が可算個の局所閉な $M_1$ 部分空間で覆われるなら $M_1$（[L-0439] の「閉」を「局所閉」に広げた形）。

### 系（RC の部分結果）
$Y$ が $M_1$、$V\subseteq Y$ が開、$Z:=\operatorname{cl}_YV$ とし、境界 $Z\setminus V$ が部分空間として $M_1$ なら、$Z$ は $M_1$。
証明：$Z$ は $M_3$（[L-0006], [L-0005]）。$V$ は $Z$ の開集合で $M_1$（D-L4）。$Z\setminus V$ は $Z$ の閉集合で $M_1$（仮定）。P4-M を $(X,F)=(Z,Z\setminus V)$ に使う。∎

したがって RC の反例 $\operatorname{cl}_YV$ があれば、その境界 $\operatorname{cl}_YV\setminus V$ は、$M_1$ 空間 $Y$ の疎な閉集合で $M_1$ でないものになる。

### RC（未達）
RC の真偽は決められていない。主定理との同値も示せていない。P4-M の上の証明は RC を使っていない。

## 行き詰まった箇所（あれば）
RC について、次の主張が必要だが示せなかった。
「$Y$ が $M_1$、$V$ が開、$Z=\operatorname{cl}_YV$、$K=Z\setminus V$ とする。このとき $K$ の点を中心に、$Z$ の $\sigma$-CP 開基（または $K$ の (E)）がある。」
D-L2 は、片 $Z_t$ を含む局所閉部分空間で (E) を持つものを要する。境界 $K$ の点を含むそのような部分空間（$V$ とは別のもの）は、$Y$ の (E) からはこの草稿の方法では得られなかった。止まった段は、$Y$ の CP 族の $Z$ への跡の CP 性である（[X-0008], [X-0098] と同じ段）。D-L1 の跡の取り方は族を縮めるので、$K$ の点で使える正則閉族の作り方は、この草稿では得られなかった。

## 探索の記録（短く）
- $F$ の開集合 $O$ を $X$ へ直接広げる方法（$X\setminus F$ の点 $z$ に $F$ の点 $a(z)$ を対応させ、$a(z)\in O$ の点を加える）：$F$ の点での CP 性は出たが、$X\setminus F$ の点での CP 性をこの草稿の方法では示せなかったので使わなかった。
- $X\setminus F$ の正則閉片 $\operatorname{cl}U_n$ の $M_1$ 性を示して [L-0439] に渡す方法：示せなかった。D-L2 により、片の $M_1$ 性は不要になった。
- RC と主定理の同値を、孤立点を足した空間から作る方法：レトラクションが閉写像にならない例が出て、同値は得られなかった。
- 一覧の範囲（`ledger/proofs` の語「局所閉」の検索は該当なし、ブリーフィングの一覧）では、定理 T と P4-M と同じ主張は見つからない。台帳の全文は確かめていない。

## 形式化メモ
- 必要な概念：局所閉集合（Mathlib の `IsLocallyClosed`。宣言名の存在はこの作業では検索していない）、添字付き CP 族、部分空間の閉包と内部の移し替え。
- D-L2 は $S$、$F_0$、$X$ の 3 つの位相を行き来するので、部分型の像と逆像の補助補題が要る。
- D-L3 の再帰は添字型 $\Lambda_t$ が段ごとに変わる（$\Lambda_{t+1}=\Lambda_t\times\mathfrak F$）。[L-0435] を形式化するなら、D-L2 の性質 (a)〜(d) を仮定にした一般形の補題を 1 つ作り、[L-0435]、[L-0263] 系、定理 T で共有するとよい。
