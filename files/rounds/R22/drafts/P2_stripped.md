# 草稿 R22-P2
## 結果の分類
部分結果（主標的は未達。別の主張 (★) は証明した）

## 目標（明示形）と SPEC との関係
記号は `[L-0188]` による。空間 $Z$ に対し、$A_H(Z)$ は、「開集合の CP 族 $\mathcal W$ で、全ての $W\in\mathcal W$ が $a\in\operatorname{cl}W$ を満たし、$a$ の任意の開近傍がある $W\in\mathcal W$ を含むもの」が存在する点 $a$ の全体、$K_H(Z)=Z\setminus A_H(Z)$、$C_{\rm CP}(Z)$ は CP 開近傍基を持つ点の全体である。

- **主標的**：`[L-0273]` の (N) と $\emptyset\ne R_Y(Y)\subseteq\operatorname{cl}_YA_H(Y)$ を満たす $M_3$ 空間 $Y$ は存在しない。SPEC の肯定命題 $(P)$ の途中の補題である。**示せていない。**
- **別の主張 (★)**（主標的とは別物）：$(X,\tau)$ が $M_3$、$O\in\tau$ で、$K_H(X)\cap O$ が、$O$ の閉集合で部分空間として距離化可能なものの可算和に含まれるならば、$K_H(X)\cap O=\emptyset$。**D-L4 で証明した。**
- **追加の結果**（どちらとも別物）：
  - $M_1$ 空間の全ての点は単一 CP 開近傍基を持つ（D-L6）。これは `[L-0217]` の命題 (i) である。
  - 主標的の $Y$ があれば、その閉部分空間として次の条件 (D) を満たす $H$ がある（D-L7）。

  (D) $H$ は空でない $M_3$ 空間で、孤立点の集合 $I$ は $H$ で稠密、$A_H(H)=I$、$K_H(H)=H\setminus I\ne\emptyset$。

## 概略（5〜10行）
1. $s\in\operatorname{cl}A\setminus A$ ならば、離散な $D\subseteq A$ で、$s\in\operatorname{cl}D$ かつ $\operatorname{cl}D\setminus D$ が閉で $A$ と交わらないものがある（D-L1）。$s$ の CP 閉近傍基が定める近傍 $N_y$ で $A$ を覆うように、点 $y$ を間引いて選ぶ。
2. $A=A_H(X)$ に適用すると、$s\in K_H(X)\cap\operatorname{cl}A_H(X)$ を含む閉集合 $H=\operatorname{cl}D$ が得られ、$H$ は (D) を満たす（D-L2）。
3. (D) の $H$ では、$H\setminus I$ のどの空でない相対開集合も $F_\sigma$-距離化可能でない（D-L3）。これから (★) が出る（D-L4）。
4. CP 開族 $\mathcal C$ と $p$ の近傍 $G$ に対し、$p\in E\subseteq G$ である開集合 $E$ で、全 $C\in\mathcal C$ について $\operatorname{cl}C\cap\operatorname{cl}E=\operatorname{cl}(C\cap E)$ となるものを、境界に小さな開集合を足す操作を木に沿って繰り返して作る（D-L5）。
5. これで σ-CP 開近傍基を単一 CP 開近傍基に直せる（D-L6）。よって $M_1$ でない $M_3$ 空間を探す範囲は、$A_H=\emptyset$ の空間と (D) の空間に絞られる（D-L7）。

## 補題と証明

**共通の約束。** $\mathbb N=\{0,1,\dots\}$。族が CP とは、任意の部分族 $\mathcal S$ で $\operatorname{cl}\bigcup\mathcal S=\bigcup_{S\in\mathcal S}\operatorname{cl}S$ となること。閉集合の族では「任意の部分族の和が閉」と同値である。離散族とは、各点が高々 1 つの元としか交わらない開近傍を持つ族である。離散族は局所有限なので CP である [標準]。選択公理（従属選択を含む）を使う。次の事実を使う。

- (E1) $X$ が $M_3$ のとき、`[L-0007]` の $G$ で $g(n,x):=G(\{x\},n)$ とおく。$g(n,x)$ は $x$ の開近傍で $n$ について減少し、閉集合 $A$ と $x\notin A$ に対しある $n$ で $x\notin\operatorname{cl}\bigcup_{a\in A}g(n,a)$（`[L-0007]`(1)(4)）。
- (E2) $\mathcal B$ が閉集合の CP 族なら、$N_y:=X\setminus\bigcup\{B\in\mathcal B:y\notin B\}$ は $y$ の開近傍で、$B\cap N_y\ne\emptyset$ ならば $y\in B$（$\bigcup$ は閉で $y$ を含まない。$y\notin B$ なら $B\cap N_y=\emptyset$）。

### D-L1（間引き）
- 主張: $(X,\tau)$ を $M_3$ 空間、$A\subseteq X$、$s\in\operatorname{cl}A\setminus A$ とする。このとき $D\subseteq A$ と開集合 $G\supseteq A$ が存在して、$H:=\operatorname{cl}D$ とおくと、(a) $s\in H$、(b) $H\cap G=D$、(c) $D$ の各点は部分空間 $H$ の孤立点である。したがって $H\setminus D=H\setminus G$ は $X$ の閉集合で、$s$ を含み、$A$ と交わらない。また、$H$ の孤立点の集合はちょうど $D$ で、$D$ は $H$ で稠密である。
- 依存: `[L-0050]`, `[L-0182]`
- 証明:
  1. `[L-0182]` より、$s$ の CP 閉近傍基 $\mathcal B$（全 $B$ で $s\in\operatorname{int}B$）をとる。$N_y$ を $\mathcal B$ についての (E2) の近傍とする。`[L-0050]`(1)(3) を $\mathcal B$ に適用し、離散閉族の列 $\mathcal F_k$（$k\in\mathbb N$）で、$\bigcup_k\bigcup\mathcal F_k=X$ かつ「$F\in\mathcal F_k$、$B\in\mathcal B$、$F\cap B\ne\emptyset$ ならば $F\subseteq B$」となるものをとる。
  2. $k=0,1,\dots$ の順に $Y_k\subseteq A$ を選ぶ。$G_k:=\bigcup_{j<k}\bigcup_{y\in Y_j}N_y$（$G_0=\emptyset$）とし、$(F\cap A)\setminus G_k\neq\emptyset$ である各 $F\in\mathcal F_k$ から 1 点 $y_F\in(F\cap A)\setminus G_k$ を選んで、$Y_k$ をその全体とする。$D:=\bigcup_kY_k\subseteq A$、$G:=\bigcup_kG_k$ とおく。$G$ は開。
  3. $Y_k$ の点は離散閉族 $\mathcal F_k$ の各元から高々 1 つずつ選んだので、$Y_k$ の任意の部分集合は $X$ で閉である（単元集合の離散族の和。$X$ は $T_1$）。
  4. $A\subseteq G$：$a\in A$ とし、$a\in F\in\mathcal F_k$ をとる。$a\in G_k$ ならよい。$a\notin G_k$ なら $y_F$ が選ばれている。$B\in\mathcal B$、$y_F\notin B$ なら $F\not\subseteq B$ なので $F\cap B=\emptyset$、よって $a\notin B$。したがって $a\in N_{y_F}\subseteq G_{k+1}\subseteq G$。
  5. 各 $x\in G$ は、$D$ と高々 $\{x\}$ でしか交わらない開近傍を持つ：$x\in N_y$、$y\in Y_k$ とする。$N_y\subseteq G_{k+1}$ は $j>k$ の $Y_j$ と交わらない（$Y_j\cap G_j=\emptyset$、$G_{k+1}\subseteq G_j$）。3 より $N_y\setminus\bigcup_{j\le k}(Y_j\setminus\{x\})$ が求める開近傍である。
  6. (b)：$D\subseteq A\subseteq G$ より $D\subseteq H\cap G$。$x\in G\setminus D$ なら 5 の近傍は $D$ と交わらないので $x\notin H$。(c)：$x\in D$ なら 5 の近傍 $O$ は $O\cap D=\{x\}$ を満たし、$O\cap G\cap H=O\cap D=\{x\}$。
  7. (a)：$s$ の開近傍 $O$ に対し $B\in\mathcal B$、$B\subseteq O$ をとる。$\operatorname{int}B$ は $s\in\operatorname{cl}A$ の近傍なので、$a\in B\cap A$ がある。4 の証明より、ある $y\in D$ で $a\in N_y$。(E2) より $y\in B\subseteq O$。よって $s\in\operatorname{cl}D$。
  8. 残り：$s\notin A\supseteq D$ なので $s\in H\setminus D$。$H\setminus D=H\setminus G$ は閉で、$A\subseteq G$ より $A$ と交わらない。$D$ は $H$ で稠密。$x\in H\setminus D$ が $H$ の孤立点なら、$X$ の開集合 $O$ で $O\cap H=\{x\}$ となり $O\cap D=\emptyset$、$x\in\operatorname{cl}D$ に反する。∎

### D-L2（(D) を満たす閉部分空間）
- 主張: $(X,\tau)$ を $M_3$ 空間、$s\in K_H(X)\cap\operatorname{cl}_XA_H(X)$ とする（$A_H,K_H$ は `[L-0188]`）。このとき $X$ の閉集合 $H\ni s$ が存在し、$I$ を部分空間 $H$ の孤立点の集合とすると、$I=H\cap A_H(X)$ は $H$ で稠密で、$A_H(H)=I$、$K_H(H)=H\setminus I=H\cap K_H(X)\ni s$ が成り立つ。$H\setminus I$ は $X$ の閉集合である。
- 依存: `[L-0002]`, `[L-0005]`, `[L-0254]`(1), `[D-L1]`
- 証明:
  1. `[D-L1]` を $A:=A_H(X)$ に適用し、$D,G$、$H:=\operatorname{cl}_XD$ を得る。$I=D\subseteq A_H(X)$ は $H$ で稠密、$H\setminus I$ は閉で $s$ を含み、$A_H(X)$ と交わらない。よって $H\cap A_H(X)=I$、$H\cap K_H(X)=H\setminus I$。`[L-0005]` より $H$ は $M_3$。
  2. $I\subseteq A_H(H)$：$a\in I$ なら $\{a\}$ は $H$ で開かつ閉なので、族 $\{\{a\}\}$ が証拠になる。
  3. $A_H(H)\subseteq I$：$a\in A_H(H)\setminus I$ と仮定し、証拠の CP 開族を $\mathcal W\subseteq\tau_H$ とする。$\mathcal T:=\{\operatorname{cl}_XW:W\in\mathcal W\}$ とおく。$H$ は $X$ で閉なので、$H$ の部分集合の閉包は $X$ と $H$ で一致し、$\mathcal T$ は $X$ の閉集合の CP 族である。
  4. `[L-0254]`(1) の仮定（その $D$ を $I$、$p$ を $a$ とする。$I\subseteq A_H(X)$）を確かめる。(i) $W$ は $H$ で開、$I$ は $H$ で稠密だから $\operatorname{cl}W=\operatorname{cl}(W\cap I)$。$T:=\operatorname{cl}W$ について $\operatorname{cl}(W\cap I)\subseteq\operatorname{cl}(T\cap I)\subseteq T$ なので $T=\operatorname{cl}(T\cap I)$。(ii) $a\in\operatorname{cl}W$。(iii) $a\in O\in\tau$ に対し、正則性（`[L-0002]`）より $a\in O'\subseteq\operatorname{cl}O'\subseteq O$ となる開集合 $O'$ をとり、$W\subseteq O'\cap H$ となる $W\in\mathcal W$ をとると $\operatorname{cl}W\subseteq O$。
  5. よって $a\in A_H(X)$。しかし $a\in H\setminus I\subseteq K_H(X)$ なので矛盾。したがって $A_H(H)=I$、$K_H(H)=H\setminus I$。∎

### D-L3（(D) の空間の障害核は局所的にも $F_\sigma$-距離化可能でない）
- 主張: 「$F_\sigma$-距離化可能」は、部分空間として距離化可能な閉集合の可算和であること（`[L-0265]`）、「σ-離散」は高々可算個の離散部分空間の和であること（`[L-0266]`）をいう。$H$ を $M_3$ 空間で、孤立点の集合 $I$ が $K_H(H)=H\setminus I$ を満たすものとする。$W$ が $H$ の開集合で $W\setminus I\neq\emptyset$ ならば、部分空間 $W\setminus I$ は $F_\sigma$-距離化可能でなく、σ-離散でもない。
- 依存: `[L-0002]`, `[L-0005]`, `[L-0007]`, `[L-0184]`(1), `[L-0188]`(3), `[L-0264]`(2), `[L-0266]`(1)
- 証明:
  1. $W$ は $M_3$（`[L-0005]`）で、$K_H(W)=K_H(H)\cap W=W\setminus I$（`[L-0188]`(3)、`[L-0002]` より $H$ は $T_3$）。
  2. $W\setminus I=\bigcup_kY_k$、各 $Y_k$ は $W\setminus I$ で閉かつ距離化可能とする。$W\cap I$ は $W$ で開なので $W\setminus I$ は $W$ で閉、よって $Y_k$ は $W$ で閉。
  3. `[L-0007]`(3) を $W$ の閉集合 $W\setminus I$ に使うと、$W\cap I=\bigcup_nC_n$、$C_n:=W\setminus G(W\setminus I,n)$ は $W$ で閉。$C_n$ は孤立点だけからなるので離散で、距離化可能である。
  4. よって $W$ は $F_\sigma$-距離化可能で、`[L-0264]`(2) より $C_{\rm CP}(W)=W$。`[L-0184]`(1) より $C_{\rm CP}(W)\subseteq A_H(W)$ なので $K_H(W)=\emptyset$。$W\setminus I\ne\emptyset$ に矛盾する。
  5. $K_H(H)\cap W=W\setminus I$ が σ-離散なら、`[L-0266]`(1) より空となり矛盾する。∎

### D-L4（(★) とその強化）
- 主張: $(X,\tau)$ を $M_3$ 空間とする（$K_H$ は `[L-0188]`、$F_\sigma$-距離化可能は `[L-0265]`）。
  - (1) 各 $s\in K_H(X)$ に対し、$X$ の閉集合 $C$ で、$s\in C\subseteq K_H(X)$ であり、$C$ の空でない相対開集合がどれも $F_\sigma$-距離化可能でないものが存在する。
  - (2)（★）$O\in\tau$ で、$K_H(X)\cap O\subseteq\bigcup_{k\in\mathbb N}Y_k$、各 $Y_k$ は $O$ の閉集合で部分空間として距離化可能ならば、$K_H(X)\cap O=\emptyset$ である。
- 依存: `[L-0002]`, `[L-0005]`, `[L-0007]`, `[L-0184]`(1), `[L-0188]`(3), `[L-0264]`(2), `[D-L2]`, `[D-L3]`
- 証明:
  1. （(1)、$s\in\operatorname{cl}A_H(X)$ のとき）`[D-L2]` の $H$ をとり $C:=H\setminus I$ とする。$C$ は $X$ で閉、$s\in C\subseteq K_H(X)$。$C$ の空でない相対開集合は、$H$ の開集合 $W$ によって $W\cap C=W\setminus I$ と書けるので、`[D-L3]` より $F_\sigma$-距離化可能でない。
  2. （(1)、$s\notin\operatorname{cl}A_H(X)$ のとき）正則性より、開集合 $V\ni s$ で $C:=\operatorname{cl}V\subseteq X\setminus\operatorname{cl}A_H(X)\subseteq K_H(X)$ となるものをとる。$C$ の空でない相対開集合 $C\cap W$（$W\in\tau$）が $F_\sigma$-距離化可能だとする。$W$ は $\operatorname{cl}V$ と交わるので $W':=W\cap V$ は空でない $X$ の開集合で、$C\cap W$ の開集合でもある。`[L-0007]`(3) より $W'$ は $M_3$ 空間 $C\cap W$ の閉集合 $E_n$ の可算和なので、$C\cap W=\bigcup_kP_k$（閉かつ距離化可能）に対し $W'=\bigcup_{n,k}(E_n\cap P_k)$ は $F_\sigma$-距離化可能である。`[L-0264]`(2) より $C_{\rm CP}(W')=W'$。`[L-0188]`(3) と `[L-0184]`(1) より $W'\subseteq C_{\rm CP}(X)\subseteq A_H(X)$。$\emptyset\ne W'\subseteq K_H(X)$ に矛盾する。
  3. （(2)）部分空間 $O$ は $M_3$ で $K_H(O)=K_H(X)\cap O$（`[L-0005]`、`[L-0188]`(3)）。$s\in K_H(O)$ があるとし、(1) を空間 $O$ に適用して $C\ni s$ をとる。$C\subseteq K_H(O)\subseteq\bigcup_kY_k$ で、$C\cap Y_k$ は $C$ で閉かつ距離化可能だから、$C$ 自身が $F_\sigma$-距離化可能になる。$C$ は $C$ の空でない相対開集合なので矛盾する。∎

### D-L5（CP 開族を切っても閉包が減らない近傍）
- 主張: $(X,\tau)$ を $M_3$ 空間、$\mathcal C\subseteq\tau$ を CP 族、$p\in G\in\tau$ とする。このとき開集合 $E$ が存在して、$p\in E\subseteq G$ であり、全ての $C\in\mathcal C$ で $\operatorname{cl}C\cap\operatorname{cl}E=\operatorname{cl}(C\cap E)$ が成り立つ。したがって $\{C\cap E:C\in\mathcal C\}$ は開集合の CP 族である。
- 依存: `[L-0002]`, `[L-0007]`, `[L-0024]`, `[L-0035]`, `[L-0050]`
- 証明:
  1. （準備）$\overline{\mathcal C}:=\{\operatorname{cl}C:C\in\mathcal C\}$ は閉集合の CP 族である。$g$ を (E1) のもの、$N_a:=X\setminus\bigcup\{\operatorname{cl}C:C\in\mathcal C,\ a\notin\operatorname{cl}C\}$ を (E2) のものとする。(E2) より、$x\in N_a\cap\operatorname{cl}C$ ならば $a\in\operatorname{cl}C$。
  2. （離散閉族の列）`[L-0050]`(1)(3) を $\overline{\mathcal C}$ に適用した離散閉族の列 $\{\mathcal F_i\}$（全体で $X$ を覆い、$F\cap\operatorname{cl}C\ne\emptyset\Rightarrow F\subseteq\operatorname{cl}C$）と、`[L-0035]` の σ-離散閉ネットワーク $\bigcup_r\mathcal N_r$ をとる。空でない $F\cap N$（$F\in\mathcal F_i$、$N\in\mathcal N_r$）の全体は離散閉族である。$(i,r)$ を $\mathbb N$ で番号づけて $\mathcal H_m$（$m\in\mathbb N$）と書く。次が成り立つ。
   (2.1) $x\in O\in\tau$ ならば、ある $m$ と $S\in\mathcal H_m$ で $x\in S\subseteq O$ であり、$x\in\operatorname{cl}C$ である全ての $C\in\mathcal C$ で $S\subseteq\operatorname{cl}C$。（$x\in F$、$x\in N\subseteq O$ をとり $S:=F\cap N$。）
   閉集合 $K$ と $m$ に対し、$S\cap K\ne\emptyset$ である各 $S\in\mathcal H_m$ から $S\cap K$ の点を 1 つ選んだ集合を $D_m(K)$ とする。$\{\{a\}:a\in D_m(K)\}$ は離散閉族である。
  3. （木の構成）深さ $j$ の節 $\nu$ と、その点 $a_\nu$、開集合 $V_\nu,W_\nu$ で $a_\nu\in V_\nu\subseteq\operatorname{cl}V_\nu\subseteq W_\nu$ となるものを、$j$ について帰納的に作る。深さ 0 の節は根だけで、点は $p$、$W:=G$ とし、$V$ は正則性で選ぶ。深さ $j$ の節 $\nu$ があるとき、$K_\nu:=\operatorname{cl}V_\nu\setminus V_\nu$（閉）とおき、$\nu$ の子を $(\nu,m,a)$（$m\in\mathbb N$、$a\in D_m(K_\nu)$）の全体とし、その点を $a$ とする。`[L-0024]` より離散開族 $\{U_a:a\in D_m(K_\nu)\}$（$a\in U_a$）をとり、正則性（`[L-0002]`）より子 $\mu=(\nu,m,a)$ の $W_\mu$ を
$$a\in W_\mu\subseteq\operatorname{cl}W_\mu\subseteq U_a\cap N_a\cap g(m+j+1,a)\cap W_\nu\tag{3.1}$$
   となるように選び（$a\in K_\nu\subseteq\operatorname{cl}V_\nu\subseteq W_\nu$ なので可能）、$V_\mu$ を $a\in V_\mu\subseteq\operatorname{cl}V_\mu\subseteq W_\mu$ となるように選ぶ。
  4. $E$ を全ての節の $V_\nu$ の和とする。(3.1) より子の $W$ は親の $W$ に含まれるので、$p\in E\subseteq G$ で、$E$ は開。節 $\nu$ に対し、$E^\nu$ を $\nu$ とその子孫 $\mu$ 全ての $V_\mu$ の和とする。$E^\nu\subseteq W_\nu$、$E^\nu=V_\nu\cup\bigcup\{E^\mu:\mu\text{ は }\nu\text{ の子}\}$、根では $E^\nu=E$。
  5. $C\in\mathcal C$、$x\in\operatorname{cl}C\cap\operatorname{cl}E$ とし、$x\in\operatorname{cl}(C\cap E)$ を示す（逆の包含は、$C\cap E$ が $C$ と $E$ の両方に含まれることから出る）。次の 3 つの場合で尽くされる。$O$ は $x$ の任意の開近傍とする。
  6. （場合 A：ある節で $x\in V_\nu$）$O\cap V_\nu$ は $x\in\operatorname{cl}C$ の開近傍なので $C$ と交わり、$V_\nu\subseteq E$ より $O\cap C\cap E\neq\emptyset$。
  7. （場合 B：ある節で $x\in K_\nu$）(2.1) より $x\in S\subseteq O$、$S\subseteq\operatorname{cl}C$、$S\in\mathcal H_m$ となる $S$ をとる。$x\in S\cap K_\nu$ なので、$S\cap K_\nu$ から選んだ点 $a\in D_m(K_\nu)$ がある。子 $\mu=(\nu,m,a)$ について、$O\cap V_\mu$ は $a\in\operatorname{cl}C$ の開近傍なので $C$ と交わり、$O\cap C\cap E\ne\emptyset$。
  8. （場合 C：全ての節で $x\notin\operatorname{cl}V_\nu$）根 $\nu_0$ から始め、深さ $j$ の節 $\nu_j$ で $x\in\operatorname{cl}E^{\nu_j}$ となる列を、$\nu_{j+1}$ が $\nu_j$ の子であるように作る。$j=0$ は $E^{\nu_0}=E$ による。$\nu:=\nu_j$ まで得たとする。$x\notin K_\nu$ なので、(E1) より $x\notin\operatorname{cl}\bigcup_{a\in K_\nu}g(n,a)$ となる $n$ がある。$m\ge n$ の子 $\mu=(\nu,m,a)$ では $E^\mu\subseteq W_\mu\subseteq g(m+j+1,a)\subseteq g(n,a)$、$a\in K_\nu$ なので、これらの和の閉包は $x$ を含まない。$x\notin\operatorname{cl}V_\nu$ と合わせて、$x$ は、$m<n$ の有限個の $m$ についての $\bigcup_{a\in D_m(K_\nu)}E^{(\nu,m,a)}$ の和の閉包に属し、したがってある 1 つの $m$ の分の閉包に属する。$E^{(\nu,m,a)}\subseteq U_a$ で $\{U_a\}$ は離散だから、ある $a$ で $x\in\operatorname{cl}E^{(\nu,m,a)}$。$\nu_{j+1}:=(\nu,m,a)$ とする。
  9. （場合 C の結論）$a_j$ を $\nu_j$ の点とする。$j\ge1$ で $x\in\operatorname{cl}W_{\nu_j}$ だから、(3.1) より $x\in N_{a_j}\cap g(j,a_j)$（$\nu_j$ の親の深さは $j-1$ なので、$g$ の番号は $m+j\ge j$）。1 と $x\in\operatorname{cl}C$ より、全ての $j\ge1$ で $a_j\in\operatorname{cl}C$。また、ある $j\ge1$ で $a_j\in O$ である：そうでないなら閉集合 $A:=X\setminus O$ が全ての $a_j$（$j\ge1$）を含み、$x\notin A$ なので、(E1) より $x\notin\operatorname{cl}\bigcup_{a\in A}g(n,a)$ となる $n\ge1$ があるが、$x\in g(n,a_n)$ に反する。この $j$ で、$O\cap V_{\nu_j}$ は $a_j\in\operatorname{cl}C$ の開近傍なので $C$ と交わり、$O\cap C\cap E\ne\emptyset$。
  10. （CP 性）$\mathcal S\subseteq\mathcal C$ とする。$\operatorname{cl}\bigcup_{C\in\mathcal S}(C\cap E)\subseteq\operatorname{cl}\bigl(\bigcup\mathcal S\bigr)\cap\operatorname{cl}E=\bigcup_{C\in\mathcal S}(\operatorname{cl}C\cap\operatorname{cl}E)=\bigcup_{C\in\mathcal S}\operatorname{cl}(C\cap E)$。集合族 $\{C\cap E\}$ の部分族は、各元に $C$ を 1 つずつ選べばこの形になる。∎

### D-L6（σ-CP 開近傍基から単一 CP 開近傍基へ）
- 主張: $(X,\tau)$ を $M_3$ 空間とし、$A_H,K_H,C_{\rm CP}$ は `[L-0188]`、$I_X(\cdot)$ は `[L-0178]`、$R_X(X)$ は `[L-0179]` の定義による。
  - (1) $p\in X$ とし、$\mathcal C=\bigcup_n\mathcal C_n\subseteq\tau$（各 $\mathcal C_n$ は CP 族）が「$p\in O\in\tau$ ならばある $C\in\mathcal C$ で $p\in C\subseteq O$」を満たすとする。このとき $p\in C_{\rm CP}(X)$。
  - (2) $X$ が $M_1$ 空間であることと、$C_{\rm CP}(X)=X$ であることと、$K_H(X)=\emptyset$ であることは同値である。とくに、$M_1$ 空間の全ての点は単一 CP 開近傍基を持つ。
  - (3) $R_X(X)=\operatorname{cl}_XK_H(X)$。
- 依存: `[L-0006]`, `[L-0007]`, `[L-0151]`(1), `[L-0179]`, `[L-0184]`(1), `[L-0192]`(1), `[D-L5]`
- 証明:
  1. （(1)）各 $\mathcal C_n$ を部分族 $\{C\in\mathcal C_n:p\in C\}$ に取り替える（CP 族の部分族は CP）。$G_n:=G(\{p\},n)$（`[L-0007]`）は $n$ について減少する開近傍で $\bigcap_n\operatorname{cl}G_n=\{p\}$。`[D-L5]` を $\mathcal C_n$ と $G_n$ に適用して $E_n$ をとり、$\mathcal U_n:=\{C\cap E_n:C\in\mathcal C_n\}$、$\mathcal U:=\bigcup_n\mathcal U_n$ とおく。$\mathcal U$ の元は $p$ を含む開集合で、$p\in O\in\tau$ なら $C\subseteq O$ となる $C\in\mathcal C_n$ から $C\cap E_n\subseteq O$ を得る。
  2. $\mathcal U$ は CP：$\emptyset\neq\mathcal S\subseteq\mathcal U$、$x\in\operatorname{cl}\bigcup\mathcal S$ とする。$x=p$ なら $x$ は $\mathcal S$ の全ての元に属する。$x\ne p$ なら $x\notin\operatorname{cl}G_N$ となる $N$ がある。$n\ge N$ の $\mathcal U_n$ の元は $G_N$ に含まれるので、$x\in\operatorname{cl}\bigcup_{n<N}\bigcup(\mathcal S\cap\mathcal U_n)$。有限和なので、ある $n<N$ で $x\in\operatorname{cl}\bigcup(\mathcal S\cap\mathcal U_n)$ となり、$\mathcal U_n$ は CP だから、ある $U\in\mathcal S$ で $x\in\operatorname{cl}U$。
  3. （(2)）$X$ が $M_1$ なら、σ-CP 開基は各点で (1) の仮定を満たすので $C_{\rm CP}(X)=X$。$C_{\rm CP}(X)=X$ なら `[L-0184]`(1) の $C_{\rm CP}(X)\subseteq A_H(X)$ より $K_H(X)=\emptyset$。$K_H(X)=\emptyset$ なら $A_H(X)=X$ で、同 (1) の $\operatorname{int}A_H(X)\subseteq C_{\rm CP}(X)$ より $C_{\rm CP}(X)=X$、`[L-0151]`(1)（全点が CP 開近傍基を持つ $M_3$ 空間は $M_1$、の向き）より $X$ は $M_1$。「とくに」以下は、$M_1$ 空間が $M_3$ であること（`[L-0006]`）による。
  4. （(3)）$\subseteq$ は `[L-0192]`(1)。$\supseteq$：$W\in\tau$ が $I_X(W)$ を満たせば、その σ-CP 開族は各 $x\in W$ で (1) の仮定を満たすので、$W\subseteq C_{\rm CP}(X)\subseteq A_H(X)$。よって $K_H(X)$ はこのような $W$ の和と交わらず、$K_H(X)\subseteq R_X(X)$。$R_X(X)$ は閉（`[L-0179]`(3)）。∎

### D-L7（場合 (ii) の絞り込み）
- 主張: 条件 (N) と場合 (i)(ii) は `[L-0273]` の通りとし、条件 (D) を「$H$ は空でない $M_3$ 空間で、$H$ の孤立点の集合 $I$ が $H$ で稠密であり、$A_H(H)=I$、$K_H(H)=H\setminus I\neq\emptyset$」とする。
  - (1) $Y$ が (N) を満たす空でない $M_3$ 空間ならば $R_Y(Y)=Y$ である。さらに (ii) $\emptyset\ne R_Y(Y)\subseteq\operatorname{cl}_YA_H(Y)$ も満たすならば、$A_H(Y)$ は $Y$ で稠密で、各 $s\in K_H(Y)$ に対し、$s\in K_H(H)$ かつ (D) を満たす $Y$ の閉部分空間 $H$ が存在する。
  - (2) $A_H(Y)=\emptyset$ である空でない $M_3$ 空間 $Y$ と、(D) を満たす空間 $H$ は、どれも $M_1$ でない。
  - (3) $M_1$ でない $M_3$ 空間が存在することは、「$A_H(Y)=\emptyset$ である空でない $M_3$ 空間 $Y$、または (D) を満たす空間 $H$ が存在する」ことと同値である。
  - (N)(ii) を満たす空間、(D) を満たす空間、$A_H=\emptyset$ の空でない $M_3$ 空間が存在するかどうかは主張しない。
- 依存: `[L-0273]`, `[D-L2]`, `[D-L6]`
- 証明:
  1. （(1)）(N) より $\operatorname{cl}_YK_H(Y)=Y$ なので、`[D-L6]`(3) より $R_Y(Y)=Y$。(ii) から $Y\subseteq\operatorname{cl}_YA_H(Y)$。よって各 $s\in K_H(Y)$ は $K_H(Y)\cap\operatorname{cl}_YA_H(Y)$ に属し、`[D-L2]` の $H$ が (D) を満たす（$K_H(H)\ni s$）。
  2. （(2)）どちらも $K_H\neq\emptyset$ なので、`[D-L6]`(2) より $M_1$ でない。
  3. （(3)）($\Leftarrow$) は (2)。($\Rightarrow$) `[L-0273]`(3) より (N) と (i) または (ii) を満たす空でない $M_3$ 空間 $Y$ がある。(i) なら $A_H(Y)=\emptyset$。(ii) なら、(N) より $Y$ は $M_1$ でないので `[D-L6]`(2) より $K_H(Y)\ne\emptyset$ で、(1) より (D) の $H$ がある。∎

## 目標の証明（または反例）
- (★) は D-L4(2) で証明した。
- 主標的は証明も反証もしていない。D-L7(1) により、(D) を満たす空間が存在しないことを示せば主標的が従う。逆向き（主標的から (D) の非存在が従うか）は調べていない。
- (★) から、(N) を満たす $Y$ では、どの空でない開集合 $O$ でも、$K_H(Y)\cap O$（稠密性より空でない）は $O$ の閉距離化可能集合の可算和に含まれない。

ブリーフィングの小さな問いへの答え：
- 問い 1：$K_H(X)\subseteq\bigcup_iQ_i$（$Q_i$ はコンパクト）なら $K_H(X)=\emptyset$ である。$Q_i$ は `[L-0005]` と `[L-0157]`(1) より距離化可能で、$X$ で閉だから、D-L4(2) を $O=X$ に使えばよい。零次元性は要らない。
- 問い 3：(★) の仮定の下では $A_H(X)\cap O=O$ である。
- 問い 2（膨張の和の CP 性が壊れる具体例）は調べていない。

## 行き詰まった箇所（あれば）
**残った主張（示せなかった）**
> 孤立点の集合 $I$ が稠密な $M_3$ 空間 $H$ で、$A_H(H)=I\neq H$ となるものは存在しない。

**D-L5 の方法が (D) に届かない理由。** $p\in K_H(H)$ の CP 閉近傍基 $\mathcal B$ をとる。`[L-0254]`(1) に渡すには、$T=\operatorname{cl}(T\cap I)$ を満たす閉 CP 族が要る。D-L5 は $\operatorname{cl}C$（$C$ は開）の点 $d$ について「$d$ のどの近傍も $C$ と交わる」ことを使う。$C$ の代わりに $B\in\mathcal B$ を使うと、境界にある点 $d\in B\setminus\operatorname{cl}(B\cap I)$ でこれが成り立たない。このような $d$ に $I$ の点を足すには、$d$ の開近傍 $U$ ごとに $U$ の中の点を CP 性を保って選ぶ必要があり、それは $d\in A_H(H)$ と同じ要求になる。

**場合 (i)。** $A_H(Y)=\emptyset$ の空間は、本草稿の方法では扱えていない。D-L1 は、$K_H$ の点に集積する $A_H$ の点を必要とする。

## 探索の記録（短く）
- **R21-P2 の近傍 $N_y$ による分割を閉距離化可能集合に広げる方法**：点型単調正規作用素（`[L-0263]`(1)）を使うと、R21 の障害 (ii) は回避できる見込みが立った。しかし、足した小片の中の $\mathcal K$ の点（$S$ の外の点で近似される点）を処理できず、捨てた。
- **$\mathcal K$ の処理を見直す**：$N_y$ で既に覆われた点を選ばないようにすると、選んだ点の集合が離散になり、閉包の残りが $S$ に入ることに気づいた。これが D-L1 で、膨張の繰り返しは不要になった。
- **$\operatorname{cl}C\cap E=\operatorname{cl}(C\cap\operatorname{int}E)$ となる近傍を、連続関数の一般の値での劣位集合として得る方法**：非可算個の点で極小値をとる可能性を除けず、捨てて D-L5 の木の構成に替えた。
- **場合 (i) を、孤立点を足して (D) に帰着する方法**：$Y$ の稠密 σ-閉離散集合の複製を孤立点として足す案では、足した空間の全ての点が $A_H$ に入ると見られるため捨てた（スケッチのみ）。

## 形式化メモ
- D-L5 と D-L6(1) は `[L-0002]`・`[L-0007]`・`[L-0024]`・`[L-0035]`・`[L-0050]` だけで閉じていて、優先度が高い。木の節は有限列（`List`）で表し、深さについての再帰で $V,W$ を選ぶ。場合 C は従属選択による列の構成になる。
- D-L1 は $k$ についての再帰で、`[L-0050]` と `[L-0182]` だけを使う。$D$ の相対離散性を「$G$ の各点が、$D$ と高々 1 点で交わる近傍を持つ」の形で書くと扱いやすい。
- D-L2 は `[L-0254]`(1)、D-L3・D-L4 は `[L-0264]`(2) の形式化が先に要る。
- 難しそうな箇所は、D-L5 の子の離散族の同時選択と、$H$ と $X$ の閉包の行き来である。
