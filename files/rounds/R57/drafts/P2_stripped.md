# 草稿 R57-P2

## 結果の分類
完全な証明（標的の主張 G について）。系として、$E=C_k(\mathbb N^{\mathbb N},\mathbb R)$ の全部分空間が WAP かつ $M_1$ であること（代替の成果 (i)）と、1 点の判定条件（代替の成果 (ii)、[D-L4]、[D-L9]）も含む。

## 目標（明示形）と SPEC との関係

**記号。** $\mathbb N=\{0,1,2,\dots\}$。$\omega^\omega:=\mathbb N^{\mathbb N}$ に座標ごとの順序（$\alpha\le\beta:\Leftrightarrow\forall i\ \alpha(i)\le\beta(i)$）を入れる。$\mathbf 0\in\omega^\omega$ は零列。$\alpha\vee\beta$ は座標ごとの最大。$\alpha\in\omega^\omega$、$n\in\mathbb N$ に対し
$$[\alpha]_n:=\{\beta\in\omega^\omega:\ \forall i<n,\ \beta(i)\le\alpha(i)\}$$
（$i\ge n$ の座標は自由。とくに $[\alpha]_0=\omega^\omega$）。$\alpha^{n\to k}$ は、$\alpha$ の第 $n$ 座標だけを $k$ に替えた列。$\operatorname{cl}$、$\operatorname{int}$ は考えている空間での閉包・内部。$f$ の**近傍**とは、$f$ を含む開集合を含む集合。

**WAP**（[L-0432] の定義）：閉でない任意の $A\subseteq X$ に対し、$p\in\operatorname{cl}A\setminus A$ と $F\subseteq A$ で $\operatorname{cl}F=F\cup\{p\}$ となるものがある。

**可算ネットワーク**：部分集合の高々可算な族 $\mathcal M$ で、任意の開集合 $O$ と $p\in O$ に対し $p\in M\subseteq O$ となる $M\in\mathcal M$ があるもの。

**(★) at $f$**：$f$ の近傍からなる族 $(N_\alpha)_{\alpha\in\omega^\omega}$ で、(★1) $\alpha\le\beta\Rightarrow N_\beta\subseteq N_\alpha$、(★2) $f$ の任意の近傍がある $N_\alpha$ を含む、を満たすものがある。

**主張 G（ZFC）。** $X$ は `Type 0` の位相空間で、$M_3$（SPEC §2.6、$X=\emptyset$ を許す）、可算ネットワークを持ち、全ての $f\in X$ で (★) が成り立つとする。このとき $X$ の全ての部分空間 $Y$ は WAP であり、かつ $M_1$（SPEC §2.4）である。

**SPEC との関係。** 主定理 $(P)$ とは同値でなく、(★) と可算ネットワークの仮定を加えた特殊クラスでの $M_3\Rightarrow M_1$（とその遺伝版）である。主定理への直接攻撃ではない。問題文の変更はしていない（G は割り当てられた標的そのもの）。

## 概略（5〜10行）
1. 純粋に位相的な 1 点の判定条件 [D-L4] を示す：$T_1$ 空間 $Y$ が可算の分離列を持ち、$f\notin A$ に対して単調な族 $(N_\alpha)$ が (i) 単調、(ii) 共終、(iii)「各 $\alpha$ にある $n$ と $h\in A$ があり、全ての $\beta\in[\alpha]_n$ で $h\in N_\beta$」を満たせば、$\operatorname{cl}B\setminus A$ がちょうど 1 点の $B\subseteq A$ がある（その 1 点は $f$ とは限らない）。
2. 証明は背理法。「1 点の証人がない」仮定の下で、$\operatorname{cl}B\subseteq A$ となる「安全な」集合が分離列に沿って可算和で貼り合わせられる [D-L1]。これと二分 [D-L2] から、被覆の遺伝 [D-L3] が出る。根 $(\mathbf 0,0)$ が覆われないことから、覆われない列 $(\alpha_n,n)$ を再帰でとり、(iii) と矛盾させる。
3. (iii) は、$f\in\operatorname{cl}C$（$C\subseteq A$ 可算）と、$N_\alpha$ が $f$ の**近傍**であることから、対角線論法で出る [D-L5]。
4. 分離列は、正則 $T_1$ 性と可算ネットワークから作る [D-L6]。可算な $C$ は [L-0332](d) から得る。
5. 仮定は部分空間に遺伝する [D-L8]。よって全部分空間が WAP。[L-0005] と [L-0432] で $M_1$。

## 補題と証明

以下、[D-L1]〜[D-L4] では次の設定を共通に使う（各補題で必要なものを仮定として改めて書く）。$Y$ は位相空間、$A\subseteq Y$。

- $Y$ の部分集合の列 $(U_i)_{i\in\mathbb N}$ が**分離列**であるとは、相異なる任意の $x,y\in Y$ に対し、$x\in\operatorname{int}U_i$ かつ $y\in\operatorname{int}(Y\setminus U_i)$ となる $i$ があることをいう。
- 条件 $(*)_A$：「$B\subseteq A$ で $\operatorname{cl}B\setminus A$ がちょうど 1 点となるものは存在しない」。
- $B\subseteq Y$ が（$A$ について）**安全**とは、$\operatorname{cl}B\subseteq A$ となることをいう（このとき $B\subseteq A$）。
- 族 $(N_\alpha)_{\alpha\in\omega^\omega}$（$N_\alpha\subseteq Y$）について、$(\alpha,n)$ が**覆われる**とは、安全な $B$ で、全ての $\beta\in[\alpha]_n$ に対し $B\cap N_\beta\neq\emptyset$ となるもの（$\beta$ によらない 1 つの $B$）が存在することをいう。この条件は集合 $[\alpha]_n$ だけで決まる。
- $(\alpha,n)$ を固定したとき、$S\subseteq Y$ が**豊富**とは、全ての $k\in\mathbb N$ に対し、安全な $B\subseteq S$ で、$\beta(n)\le k$ を満たす全ての $\beta\in[\alpha]_n$ に対し $B\cap N_\beta\ne\emptyset$ となるものが存在することをいう。

**基本事実 (K)**：(K1) 安全な $B$ の部分集合 $B'$ は安全（$\operatorname{cl}B'\subseteq\operatorname{cl}B\subseteq A$、[標準: 閉包の単調性]）。(K2) 有限個の安全な集合の和は安全（有限和の閉包は閉包の和、[標準: $\operatorname{cl}(P\cup Q)=\operatorname{cl}P\cup\operatorname{cl}Q$]）。

### D-L1（貼り合わせ）
- 主張: $Y$ を位相空間、$(U_i)_{i\in\mathbb N}$ を $Y$ の分離列、$A\subseteq Y$ とし、$(*)_A$ を仮定する。$B_0,B_1,\dots$ は安全な集合の列で、各 $i\in\mathbb N$ について次の (a$_i$)、(b$_i$) の少なくとも一方が成り立つとする。(a$_i$) 全ての $n>i$ で $B_n\subseteq U_i$。(b$_i$) 全ての $n>i$ で $B_n\cap U_i=\emptyset$。このとき $S:=\bigcup_{n}B_n$ は安全である。
- 依存: なし（[標準] のみ）
- 証明:
  1. 各 $B_n\subseteq A$ なので $S\subseteq A$。
  2. $\operatorname{cl}S\not\subseteq A$ と仮定して矛盾を導く。$\operatorname{cl}S\setminus A\neq\emptyset$ で、$S\subseteq A$ と $(*)_A$ より $\operatorname{cl}S\setminus A$ はちょうど 1 点ではない。よって相異なる $x,y\in\operatorname{cl}S\setminus A$ がある。
  3. 分離列の定義より、$x\in\operatorname{int}U_i$、$y\in\operatorname{int}(Y\setminus U_i)$ となる $i$ をとる。
  4. $P:=B_0\cup\dots\cup B_i$、$R:=\bigcup_{n>i}B_n$ とおくと $S=P\cup R$、$\operatorname{cl}S=\operatorname{cl}P\cup\operatorname{cl}R$ [標準: 有限和の閉包]。(K2) より $\operatorname{cl}P\subseteq A$。$x,y\notin A$ なので $x,y\in\operatorname{cl}R$。
  5. $\operatorname{int}U_i$ は $x$ を含む開集合なので $R$ と交わる。よってある $n>i$ で $B_n\cap U_i\supseteq B_n\cap\operatorname{int}U_i\neq\emptyset$。したがって (b$_i$) は成り立たない。
  6. $\operatorname{int}(Y\setminus U_i)$ は $y$ を含む開集合なので $R$ と交わる。よってある $m>i$ で $B_m\cap(Y\setminus U_i)\neq\emptyset$、すなわち $B_m\not\subseteq U_i$。したがって (a$_i$) は成り立たない。
  7. 5、6 は仮定「(a$_i$) か (b$_i$)」に反する。よって $\operatorname{cl}S\subseteq A$。∎

### D-L2（二分）
- 主張: $Y$ を位相空間、$A\subseteq Y$、$(N_\alpha)_{\alpha\in\omega^\omega}$ を $\alpha\le\beta\Rightarrow N_\beta\subseteq N_\alpha$ を満たす $Y$ の部分集合の族とし、$\alpha\in\omega^\omega$、$n\in\mathbb N$ を固定する（豊富・安全はこの $(\alpha,n)$ と $A$ についてのもの）。$S\subseteq Y$ が豊富なら、任意の $V\subseteq Y$ について、$S\cap V$ と $S\setminus V$ の少なくとも一方は豊富である。
- 依存: なし
- 証明:
  1. どちらも豊富でないと仮定する。$S\cap V$ で豊富性が失敗する $k$ と、$S\setminus V$ で失敗する $l$ をとり、$m:=\max(k,l)$ とおく。
  2. $S$ は豊富なので、安全な $B\subseteq S$ で、$\delta(n)\le m$ を満たす全ての $\delta\in[\alpha]_n$ について $B\cap N_\delta\ne\emptyset$ となるものがある。
  3. $B\cap V\subseteq S\cap V$ で、(K1) より安全。$k$ で失敗することから、$\beta\in[\alpha]_n$、$\beta(n)\le k$ で $B\cap V\cap N_\beta=\emptyset$ となるものがある。同様に $B\setminus V\subseteq S\setminus V$ は安全で、$\gamma\in[\alpha]_n$、$\gamma(n)\le l$ で $(B\setminus V)\cap N_\gamma=\emptyset$ となるものがある。
  4. $\delta:=\beta\vee\gamma$ とおく。$i<n$ で $\delta(i)=\max(\beta(i),\gamma(i))\le\alpha(i)$ なので $\delta\in[\alpha]_n$。$\delta(n)\le\max(k,l)=m$。よって 2 より $b\in B\cap N_\delta$ がある。
  5. $\beta\le\delta$、$\gamma\le\delta$ と単調性より $N_\delta\subseteq N_\beta\cap N_\gamma$。$b\in V$ なら $b\in B\cap V\cap N_\beta$ で 3 に反し、$b\notin V$ なら $b\in(B\setminus V)\cap N_\gamma$ で 3 に反する。∎

### D-L3（被覆の遺伝）
- 主張: $Y$ を位相空間、$(U_i)_{i\in\mathbb N}$ を分離列、$A\subseteq Y$ とし $(*)_A$ を仮定する。$(N_\alpha)$ は $\alpha\le\beta\Rightarrow N_\beta\subseteq N_\alpha$ を満たす $Y$ の部分集合の族とする。$\alpha\in\omega^\omega$、$n\in\mathbb N$ について、全ての $k\in\mathbb N$ で $(\alpha^{n\to k},n+1)$ が覆われるなら、$(\alpha,n)$ は覆われる。
- 依存: [D-L1]、[D-L2]
- 証明:
  1. $[\alpha^{n\to k}]_{n+1}=\{\beta\in[\alpha]_n:\beta(n)\le k\}$。実際、$\beta\in[\alpha^{n\to k}]_{n+1}$ は「$i<n$ で $\beta(i)\le\alpha(i)$、かつ $\beta(n)\le k$」と同値（$\alpha^{n\to k}$ は $i<n$ で $\alpha$ と一致し、第 $n$ 座標が $k$）。
  2. 1 と仮定より、各 $k$ について安全な $B\subseteq Y$ で、$\beta(n)\le k$ の全ての $\beta\in[\alpha]_n$ と交わる（$B\cap N_\beta\ne\emptyset$）ものがある。すなわち $Y$ は $(\alpha,n)$ について豊富。
  3. $S_0:=Y$、$S_{i+1}:=S_i\cap U_i$（$S_i\cap U_i$ が豊富なとき）、$S_{i+1}:=S_i\setminus U_i$（そうでないとき）と再帰的に定める。$i$ についての帰納法で、全ての $S_i$ は豊富：$S_0$ は 2 による。$S_i$ が豊富なら、[D-L2]（$V=U_i$）より $S_i\cap U_i$ か $S_i\setminus U_i$ が豊富で、定義によりその豊富な方が $S_{i+1}$ になる。また $S_{i+1}\subseteq S_i$。
  4. 各 $i$ について、$S_i$ の豊富性を $k=i$ で使い、安全な $B_i\subseteq S_i$ で、$\beta(n)\le i$ の全ての $\beta\in[\alpha]_n$ と交わるものを選ぶ（可算選択）。
  5. 各 $i$ について (a$_i$) か (b$_i$) が成り立つ：$m>i$ なら $m\ge i+1$ で、3 の単調性より $B_m\subseteq S_m\subseteq S_{i+1}$。$S_{i+1}=S_i\cap U_i$ なら $B_m\subseteq U_i$（全ての $m>i$ で、つまり (a$_i$)）。$S_{i+1}=S_i\setminus U_i$ なら $B_m\cap U_i=\emptyset$（(b$_i$)）。
  6. [D-L1] より $B:=\bigcup_iB_i$ は安全。
  7. $\beta\in[\alpha]_n$ を任意にとり $k:=\beta(n)$ とおく。4 より $B_k\cap N_\beta\ne\emptyset$、よって $B\cap N_\beta\neq\emptyset$。したがって $(\alpha,n)$ は覆われる。∎

### D-L4（1 点の判定条件）
- 主張: $Y$ を $T_1$ 空間、$(U_i)_{i\in\mathbb N}$ を $Y$ の分離列、$A\subseteq Y$、$f\in Y\setminus A$ とする。$Y$ の部分集合の族 $(N_\alpha)_{\alpha\in\omega^\omega}$ が次を満たすとする。(i) $\alpha\le\beta\Rightarrow N_\beta\subseteq N_\alpha$。(ii) $f$ の任意の近傍はある $N_\alpha$ を含む。(iii) 任意の $\alpha\in\omega^\omega$ に対し、$n\in\mathbb N$ と $h\in A$ で、全ての $\beta\in[\alpha]_n$ について $h\in N_\beta$ となるものがある。このとき、$B\subseteq A$ と $q\in Y$ で $\operatorname{cl}B\setminus A=\{q\}$ となるものがある。さらに $F:=\operatorname{cl}B\cap A$ とおくと、$F\subseteq A$、$q\in\operatorname{cl}A\setminus A$、$\operatorname{cl}F=F\cup\{q\}$。（$q=f$ とは主張しない。）
- 依存: [D-L3]
- 証明:
  1. $(*)_A$ を仮定して矛盾を導く。
  2. （根）$(\mathbf 0,0)$ は覆われない。覆われるとすると、安全な $B$ で全ての $\beta\in[\mathbf 0]_0=\omega^\omega$ について $B\cap N_\beta\ne\emptyset$ となるものがある。$f$ の任意の近傍 $W$ は (ii) よりある $N_\beta$ を含むので $W\cap B\neq\emptyset$。よって $f\in\operatorname{cl}B\subseteq A$ となり、$f\notin A$ に反する。
  3. （再帰）$\alpha_0:=\mathbf 0$。$(\alpha_n,n)$ が覆われないとき、[D-L3] の対偶より、$(\alpha_n^{n\to k},n+1)$ が覆われない $k$ がある。その最小のものを $k_n$ とし、$\alpha_{n+1}:=\alpha_n^{n\to k_n}$ とおく。2 と帰納法で、全ての $n$ について $(\alpha_n,n)$ は覆われない。
  4. $n$ についての帰納法で、$\alpha_n(i)=k_i$（$i<n$）、$\alpha_n(i)=0$（$i\ge n$）。$\alpha(i):=k_i$ と定めると、$i<n$ で $\alpha(i)=\alpha_n(i)$ なので $[\alpha]_n=[\alpha_n]_n$。よって全ての $n$ について $(\alpha,n)$ は覆われない（被覆は $[\alpha]_n$ だけで決まる）。
  5. この $\alpha$ に (iii) を使い、$n$ と $h\in A$ をとる。$Y$ は $T_1$ なので $\{h\}$ は閉で、$\operatorname{cl}\{h\}=\{h\}\subseteq A$、つまり $\{h\}$ は安全。全ての $\beta\in[\alpha]_n$ で $h\in N_\beta$ なので、$\{h\}$ が $(\alpha,n)$ を覆う。4 に反する。よって $(*)_A$ は偽で、$\operatorname{cl}B\setminus A=\{q\}$ となる $B\subseteq A$、$q$ がある。
  6. （証人の形）$B\subseteq A$ かつ $B\subseteq\operatorname{cl}B$ より $B\subseteq F\subseteq\operatorname{cl}B$。閉包をとると $\operatorname{cl}B\subseteq\operatorname{cl}F\subseteq\operatorname{cl}B$、よって $\operatorname{cl}F=\operatorname{cl}B=(\operatorname{cl}B\cap A)\cup(\operatorname{cl}B\setminus A)=F\cup\{q\}$。$q\in\operatorname{cl}B\subseteq\operatorname{cl}A$（$B\subseteq A$）かつ $q\notin A$。$F\subseteq A$ は定義から。∎

### D-L5（(iii) の導出。$N_\alpha$ が近傍であることを使う）
- 主張: $Y$ を位相空間、$A\subseteq Y$、$f\in Y$ とし、空でない高々可算な $C\subseteq A$ で $f\in\operatorname{cl}C$ となるものがあるとする。$(N_\alpha)_{\alpha\in\omega^\omega}$ は $f$ の**近傍**からなり、$\alpha\le\beta\Rightarrow N_\beta\subseteq N_\alpha$ を満たすとする。このとき任意の $\alpha\in\omega^\omega$ に対し、$n\in\mathbb N$ と $h\in A$（実際には $h\in C$）で、全ての $\beta\in[\alpha]_n$ について $h\in N_\beta$ となるものがある。
- 依存: なし
- 証明:
  1. $C$ は空でなく高々可算なので、全射 $m\mapsto x_m$（$\mathbb N\to C$、重複可）をとる。
  2. ある $\alpha$ で結論が成り立たないと仮定する。各 $m$ について $n=m$、$h=x_m$ で結論が失敗するので、$\beta_m\in[\alpha]_m$ で $x_m\notin N_{\beta_m}$ となるものがある（可算選択）。
  3. $\gamma(i):=\max\{\alpha(i),\beta_0(i),\dots,\beta_i(i)\}$ とおく。全ての $m$ で $\beta_m\le\gamma$：座標 $i$ について、$m\le i$ なら $\beta_m(i)\le\gamma(i)$ は定義から、$m>i$ なら $\beta_m\in[\alpha]_m$ より $\beta_m(i)\le\alpha(i)\le\gamma(i)$。
  4. 単調性より、全ての $m$ で $N_\gamma\subseteq N_{\beta_m}$、よって $x_m\notin N_\gamma$。1 より $N_\gamma\cap C=\emptyset$。
  5. **$N_\gamma$ は $f$ の近傍**なので、開集合 $O$ で $f\in O\subseteq N_\gamma$ となるものがある。$f\in\operatorname{cl}C$ より $O\cap C\ne\emptyset$、よって $N_\gamma\cap C\neq\emptyset$。4 に反する。∎
- 注：5 で近傍性を使う。この段の論法は (ii) の共終性だけでは成立しない（5 の「$O\subseteq N_\gamma$」が使えなくなる）。

### D-L6（分離列）
- 主張: $Z$ を $T_1$ かつ正則（$x\in O$ 開なら、開集合 $V$ で $x\in V\subseteq\operatorname{cl}V\subseteq O$ となるものがある）な位相空間で、可算ネットワーク $\mathcal M$ を持つとする（$Z=\emptyset$ を許す）。このとき $Z$ は分離列 $(U_i)_{i\in\mathbb N}$ を持つ。
- 依存: なし
- 証明:
  1. $\mathcal P:=\{(M,M')\in\mathcal M^2:\ \text{開集合 }U\text{ で }M\subseteq U\text{ かつ }M'\cap\operatorname{cl}U=\emptyset\text{ となるものがある}\}$。各 $(M,M')\in\mathcal P$ にそのような開集合 $U_{M,M'}$ を 1 つ選ぶ。族 $\mathcal U:=\{U_{M,M'}:(M,M')\in\mathcal P\}\cup\{Z\}$ は空でなく高々可算なので、全射 $\mathbb N\to\mathcal U$、$i\mapsto U_i$ をとる。
  2. 相異なる $x,y\in Z$ をとる。$T_1$ より $Z\setminus\{y\}$ は $x$ を含む開集合。正則性より開集合 $V$ で $x\in V\subseteq\operatorname{cl}V\subseteq Z\setminus\{y\}$ となるものがある。
  3. ネットワークより、$M\in\mathcal M$ で $x\in M\subseteq V$、$M'\in\mathcal M$ で $y\in M'\subseteq Z\setminus\operatorname{cl}V$（$y$ を含む開集合）となるものがある。
  4. $U=V$ が 1 の条件を満たすので $(M,M')\in\mathcal P$。$U:=U_{M,M'}$ は開で、$x\in M\subseteq U=\operatorname{int}U$、$y\in M'\subseteq Z\setminus\operatorname{cl}U=\operatorname{int}(Z\setminus U)$。$U$ はある $U_i$ に等しい。∎

### D-L7（$M_3$ から $T_1$・正則）
- 主張: $M_3$ 空間（SPEC §2.6）は $T_1$ で、D-L6 の意味で正則である。
- 依存: なし（SPEC の定義のみ）
- 証明:
  1. $T_1$ は $M_3$ の定義に含まれる。
  2. $x\in O$、$O$ 開とする。層化 $S(O)=(O_n)$ について $O=\bigcup_nO_n=\bigcup_n\operatorname{cl}O_n$。$x\in O_n$ となる $n$ をとれば、$O_n$ は開で $x\in O_n\subseteq\operatorname{cl}O_n\subseteq\bigcup_k\operatorname{cl}O_k=O$。∎

### D-L8（仮定の遺伝）
- 主張: $X$ が主張 G の仮定（$M_3$、可算ネットワーク、全点で (★)）を満たすとき、任意の $Y\subseteq X$（部分空間位相）も同じ仮定を満たす。
- 依存: [L-0005]、[L-0332](d)
- 証明:
  1. $Y$ は $M_3$：[L-0005]。
  2. $Y$ は可算ネットワークを持つ：[L-0332](d)（$M_3$ 不要）。
  3. $f\in Y$ とし、$X$ での (★) の族 $(N_\alpha)$ をとる。$N'_\alpha:=N_\alpha\cap Y$ とおく。
  4. **$N'_\alpha$ は $Y$ での $f$ の近傍**：$N_\alpha$ は $X$ での $f$ の近傍なので、$X$ の開集合 $O$ で $f\in O\subseteq N_\alpha$ となるものがある。$O\cap Y$ は $Y$ の開集合で、$f\in O\cap Y\subseteq N'_\alpha$。
  5. 単調性：$\alpha\le\beta$ なら $N_\beta\subseteq N_\alpha$ より $N'_\beta\subseteq N'_\alpha$。
  6. 共終性：$W$ を $Y$ での $f$ の近傍とすると、$X$ の開集合 $O'$ で $f\in O'\cap Y\subseteq W$ となるものがある。$O'$ は $X$ での $f$ の近傍なので、ある $\alpha$ で $N_\alpha\subseteq O'$。よって $N'_\alpha\subseteq O'\cap Y\subseteq W$。∎

### D-L9（局所化された判定条件）
- 主張: $Z$ を $T_1$ かつ正則で可算ネットワークを持つ位相空間、$A\subseteq Z$、$f\in\operatorname{cl}A\setminus A$ とし、$f$ で (★) が成り立つとする。このとき $q\in\operatorname{cl}A\setminus A$ と $F\subseteq A$ で $\operatorname{cl}F=F\cup\{q\}$ となるものがある（$q=f$ とは主張しない）。
- 依存: [D-L4]、[D-L5]、[D-L6]、[L-0332](d)
- 証明:
  1. [D-L6] より $Z$ の分離列 $(U_i)$ がある。
  2. $f\in\operatorname{cl}A$ で $\operatorname{cl}\emptyset=\emptyset$ なので $A\ne\emptyset$。[L-0332](d) より部分空間 $A$ は可分なので、高々可算な $C\subseteq A$ で $A$ において稠密なものがある。$A\subseteq\operatorname{cl}_AC\subseteq\operatorname{cl}C$ より $\operatorname{cl}A\subseteq\operatorname{cl}C$、よって $f\in\operatorname{cl}C$、とくに $C\ne\emptyset$。
  3. (★) の族 $(N_\alpha)$ は (i)（(★1)）、(ii)（(★2)）を満たし、$f$ の近傍からなる。[D-L5] より (iii) も満たす。
  4. $f\notin A$。[D-L4] を $Y=Z$ に適用し、$q$、$F$ を得る。∎

## 目標の証明（または反例）

**定理（主張 G）。** 主張 G の仮定の下で、$X$ の全ての部分空間 $Y$ は WAP かつ $M_1$。

1. $Y\subseteq X$ を任意にとる。[D-L8] より $Y$ は $M_3$、可算ネットワークを持ち、全点で（$Y$ での）(★) を満たす。[D-L7] より $Y$ は $T_1$ かつ正則。
2. （WAP）$A\subseteq Y$ を $Y$ で閉でない集合とする。$\operatorname{cl}_YA\setminus A$ の点 $f$ をとる。1 より $f$ で (★) が成り立つ。[D-L9]（$Z=Y$）より、$q\in\operatorname{cl}_YA\setminus A$ と $F\subseteq A$ で $\operatorname{cl}_YF=F\cup\{q\}$ となるものがある。よって $Y$ は WAP。
3. （$M_1$）$Y$ は `Type 0` の $M_3$ 空間で WAP なので、[L-0432] より $M_1$。∎

**端の場合。** $Y=\emptyset$、$A=\emptyset$、$Y$ が有限のとき：$\emptyset$ は閉、有限 $T_1$ 空間の部分集合は全て閉（有限個の閉な 1 点集合の和）なので、「閉でない $A$」は現れず、WAP は空虚に成り立つ。$M_1$ は 3 の論法でそのまま（[L-0432] は $X=\emptyset$ を許す）。[D-L6] の構成は $Z=\emptyset$ でも $\mathcal U=\{Z\}$ で意味を持つ。

### 系 C1（代替の成果 (i)：$E$ の場合）
**主張。** $\mathbb P=\mathbb N^{\mathbb N}$、$E=C_k(\mathbb P,\mathbb R)$（コンパクト開位相）とする。$E$ の全ての部分空間は WAP かつ $M_1$。

証明（主張 G の仮定を $X=E$ で確かめる）：
1. $E$ は `Type 0` の $M_3$ 空間：[L-0047](2)。
2. $E$ は可算ネットワークを持つ：[L-0443](1)（$E$ 自身も $E$ の部分空間）。
3. (★)：$f\in E$ を固定する。$K_\alpha:=\prod_i\{0,\dots,\alpha(i)\}=\{x\in\mathbb P:\forall i,\ x(i)\le\alpha(i)\}$ とおく。
   - $K_\alpha$ は閉：$x\notin K_\alpha$ ならある $i$ で $x(i)>\alpha(i)$ で、円筒 $[x|_{i+1}]$ は開 [L-0039](1) で $K_\alpha$ と交わらない。$K_\alpha\subseteq K_b$（$b=\alpha$）なので [L-0039](3) よりコンパクト。$\mathbf 0\in K_\alpha$ なので空でない。
   - $N_\alpha:=B(f;K_\alpha,\tfrac1{\alpha(0)+1})=\{g\in E:\forall x\in K_\alpha,\ |g(x)-f(x)|<\tfrac1{\alpha(0)+1}\}$ とおく。[L-0062](1)（$\mathbb P\ne\emptyset$、$M=\mathbb R$）より、コンパクト開位相で $\{B(f;K,\varepsilon):K\in\mathcal K^*(\mathbb P),\varepsilon>0\}$ は $f$ の基本近傍系なので、$N_\alpha$ は $f$ の近傍。
   - 単調：$\alpha\le\beta$ なら $K_\alpha\subseteq K_\beta$ かつ $\frac1{\beta(0)+1}\le\frac1{\alpha(0)+1}$ なので $N_\beta\subseteq N_\alpha$。
   - 共終：$f$ の近傍 $W$ は、[L-0062](1) よりある $B(f;K,\varepsilon)$（$K$ 空でないコンパクト、$\varepsilon>0$）を含む。[L-0039](3) より $K\subseteq K_b$ となる $b$ がある。$\frac1{m+1}\le\varepsilon$ となる $m$ をとり、$\alpha:=b^{0\to\max(b(0),m)}$ とおく。$b\le\alpha$ より $K\subseteq K_b\subseteq K_\alpha$、$\frac1{\alpha(0)+1}\le\frac1{m+1}\le\varepsilon$。よって $N_\alpha\subseteq B(f;K,\varepsilon)\subseteq W$。
4. 主張 G より結論。∎

**C1 からの帰結（いずれも本草稿の証明が検証に合格した場合）。** [L-0444](2) の (a) が成り立つので (a)〜(d) が全て成り立つ。[L-0575] の (C) が成り立つので、同補題 1. より (A)〜(E)、($\mathrm C_1$) が成り立ち、2. より (F)、(G)、(H)、($\mathrm H_1$)、(I)、3. より ($\mathrm{RC}_W$)、($\mathrm{RC}_E$) が成り立つ。

### 系 C2（試験例：問い 4 への答え）
**主張。** (a) [L-0622] の $X_{nw}$ と (b) [L-0531] の $Y_0$ は、どちらも (★) を満たさない点を持つ。より強く、それぞれの空間で WAP の証人を持たない閉でない集合 $A$ をとると、$\operatorname{cl}A\setminus A$ の**全ての**点で (★) が成り立たない。

証明：
1. (a) $X_{nw}$ は $M_3$（[L-0622] 2.）、よって [D-L7] より $T_1$ かつ正則。可算（同 1.）なので $\{\{p\}:p\in X_{nw}\}$ が可算ネットワーク。WAP でない（同 4.。WAP の定義は [L-0564] の引用文で [L-0432] と同文）。
2. (b) $Y_0$ は $M_3$ で、可算な $\mathrm{Iso}(Y_0)$ が稠密（[L-0531](1)）なので可分。[L-0332](b) より可算ネットワークを持つ。[D-L7] より $T_1$ かつ正則。WAP でない（[L-0531](3)）。
3. いずれの空間 $Z$ でも、WAP でないことから閉でない $A$ で、どの $q\in\operatorname{cl}A\setminus A$、$F\subseteq A$ も $\operatorname{cl}F=F\cup\{q\}$ を満たさないものがある。$f\in\operatorname{cl}A\setminus A$（空でない）で (★) が成り立てば [D-L9] が証人を与えて矛盾。∎

したがって、両空間は主張 G の反例ではなく、G と整合する。

## 行き詰まった箇所（あれば）
主張 G については、なし。未処理の問い：[L-0583] の $Z_1=P_{\mathrm{fan}}^{\mathbb N}$ が $E$ に埋め込めるか（ブリーフィングの問い 5）は調べていない。埋め込み $Z_1\hookrightarrow E$ が示されれば、C1 より $Z_1$ の全部分空間が WAP になる。未証明の主張：「$Z_1$ は $E$ のある部分空間と同相である」（例えば $E^{\mathbb N}\cong C_k(\mathbb P\times\mathbb N,\mathbb R)\cong E$ を経由する方針が考えられるが、確かめていない）。

## 探索の記録（短く）
- 最初に試した方法：$T_s:=\bigcap\{N_\beta:\beta\text{ は有限列 }s\text{ の延長}\}$ とおき、「各 $\alpha$ にある $n$ で $f\in\operatorname{cl}(C\cap T_{\alpha|n})$」を示して証人を直接作る方針。この中間主張は偽であることを確かめた：$D=\mathbb N\times\mathbb N$ を孤立点、$L_{k,m}:=\{\beta:\beta(0)\le k,\ \beta(i)\le m\ (1\le i\le k)\}$、$N_\beta:=\{p\}\cup\{(k,m):\beta\in L_{k,m}\}$ を $p$ の近傍基とする可算正則空間で、$\alpha=\mathbf 0$ のとき $D\cap T_{\mathbf 0|n}=\{(k,m):k<n\}$ で、$\beta(0)=n$ の $N_\beta$ はこれと交わらない。よって捨てた。
- 次に、可算個の連続関数による粗い距離位相 $\varphi$ を使い、「$\varphi$ で $f$ に収束する $F\subseteq A$ で $f\in\operatorname{cl}F$」を探す方針。Arens 空間（$f$ の近傍基は $\omega^\omega$ で添字づけられる）で $A$ を第 2 層の点とすると、$f$ では証人が存在しない（$F$ が各列と有限にしか交わらなければ $f\notin\operatorname{cl}F$、無限に交わる列があれば第 1 層の点が集積点になる）ことを確かめ、証人の点を $f$ 以外にとれる方針に切り替えた。
- その後、Q-0047 §1.2 の分解（出所：Wang 2026, Thm 2.1 [要確認]、未査読）の型を採用し、全段を自分で書き直して検算した。Q-0047 §3 は分離列に正規性を使うが、本草稿 [D-L6] は正則 $T_1$ 性だけで作った。

## 形式化メモ
- [D-L1]〜[D-L5] は `Set Y` と `closure`、`interior`、`ℕ → ℕ` の順序（`Pi.le_def`）だけで書ける。$\alpha^{n\to k}$ は `Function.update α n k`（`Function.update_self`、`Function.update_of_ne`）。使う閉包の補題：`closure_mono`、`closure_union`、`closure_minimal`、`mem_closure_iff_nhds`、`isClosed_singleton`（`T1Space`）。いずれも Mathlib のソースで宣言名を確認した。
- 可算和の閉包 [D-L1] の 4 は、`Finset.range (i+1)` 上の有限和と残りへの分解が必要。
- 再帰 [D-L4] の 3 は `Nat.rec` と `Nat.find`（最小の $k_n$）で決定的に書ける。[D-L3] の 3 の $S_i$ も `if` による再帰。
- 可算ネットワークの定義は台帳の自前定義に合わせる必要がある（[L-0332] の Lean 宣言を参照）。[D-L6] の選択は `Classical.choose`。
- 最終段は [L-0432]（形式は未着手）に依存するので、形式トラックでは主張 G の $M_1$ 部分は「条件付き」止まりになる。WAP 部分（[D-L9] と [D-L8]）は [L-0005]、[L-0332] が形式検証済みなので単独で完結しうる。
