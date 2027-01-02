# 草稿 R36-P1

## 結果の分類
完全な証明（このラウンドの 2 つの標的について。主定理 $M_3\Rightarrow M_1$ は未解決のまま）

- **最終の標的**（各 $F_n$ が WAP）：証明した（非形式。下の [D-T]）。
- **中間の主張 P1-M**（各 $F_n$ が第一可算）：証明した（非形式。最終の標的の系）。
- どちらも [L-0432]・[L-0397]（非形式検証済み、LLM 検証のみ、形式未着手）に依存する。
- 新規性は主張しない。`literature/requests/Q-0034.md` によれば、閉 $M_1$ 部分空間の可算和定理が文献で知られていると言われている（二次情報、原論文未読）。この草稿はその定理を前提にしていない。

## 目標（明示形）と SPEC との関係

位相空間はすべて `Type 0` のもの。$X$ は $M_3$ 空間（`SPEC.md` §2.6）、$(F_n)_{n\in\mathbb N}$ は $X$ の閉集合の列で $X=\bigcup_nF_n$。

- 最終の標的：各部分空間 $F_n$ が WAP（閉でない任意の $A$ に、$p\in\operatorname{cl}A\setminus A$ と $F\subseteq A$ で $\operatorname{cl}F=F\cup\{p\}$ となるものがある）ならば、$X$ は $M_1$。
- P1-M：各部分空間 $F_n$ が第一可算ならば、$X$ は $M_1$。

**性質 (E)**（この草稿での用語）。位相空間 $Z$ が (E) を持つとは、$Z$ の任意の閉集合 $H$ が $Z$ で CP 外開基を持つこと。CP 外開基とは、開集合の CP 族で、全元が $H$ を含み、$H$ を含む任意の開集合がある元を含むもの。

示すのは「閉部分空間 $Y_k$ がどれも (E) を持ち $X=\bigcup_kY_k$ ならば $X$ は $M_1$」で、2 つの標的を含む。SPEC の肯定命題の特殊な場合であり、肯定命題そのものではない。

CP（閉包保存）：添字付き族 $\{A_i\}_{i\in I}$ が CP とは、全ての $J\subseteq I$ で $\operatorname{cl}\bigcup_JA_i=\bigcup_J\operatorname{cl}A_i$。閉集合の族については「全ての部分族の和が閉」と同じ。

## 概略
1. (E) を持つ $M_3$ 空間では、閉集合の CP 族に、CP な閉近傍を「同時に」取れる（D-L1）。CP 族を σ-離散なタイルに分け、各タイルの CP 外開基を貼る。
2. 閉部分空間 $Z$ が (E) を持つとき、$(D\cap Z)\setminus V_n(F)$ は CP 族になる（D-L2）。$D$ は固定した CP 族を動き、$F$ は任意の閉集合を動く。
3. D-L1 を $Z$ で使い、[L-0270](2) で $X$ へ延ばすと、[L-0264](1) の (a)–(d) を満たす膨張作用素が得られる。ただし $D$ は固定した CP 族に限る（D-L3）。
4. [L-0264](1) の貼り合わせは、$D$ をその形に限っても通る（D-L4。証明を書き直す）。
5. WAP な片は [L-0432] と [L-0397](b) により (E) を持つ。

## 補題と証明

### D-L1（CP 族の同時閉近傍）
- 主張: $Z$ を (E) を持つ $M_3$ 空間、$\mathcal B$ を $Z$ の閉集合の CP 族、$A$ を任意の添字集合とする。各 $\alpha\in A$ に $B_\alpha\in\mathcal B$ と、$B_\alpha\subseteq H_\alpha$ である開集合 $H_\alpha$ が与えられている（重複を許す）。このとき正則閉集合の族 $\{W_\alpha\}_{\alpha\in A}$ で、CP であり、全ての $\alpha$ で $B_\alpha\subseteq\operatorname{int}W_\alpha$ かつ $W_\alpha\subseteq H_\alpha$ となるものがある。
- 依存: [L-0007], [L-0024], [L-0050]
- 証明:
  1. [L-0050] を $(Z,\mathcal B)$ に適用する。閉被覆 $\bigcup_{l\in\mathbb N}\mathcal T_l$ が得られ、各 $\mathcal T_l$ は離散閉族で、全てのタイル $T$ と $B\in\mathcal B$ について $T\cap B\ne\emptyset\Rightarrow T\subseteq B$。空のタイルは除く。
  2. $Z$ は $M_3$ なので [L-0024] により集団正規。各 $l$ で、離散開族 $\{U_{l,T}\}_{T\in\mathcal T_l}$ を $T\subseteq U_{l,T}$ ととる。
  3. (E) により、各閉集合 $T$ の CP 外開基 $\mathcal O(T)$ を固定する（$\alpha$ によらない）。
  4. $G$ を $Z$ に対する [L-0007] の写像とする。$\alpha\in A$、$l$、$T\in\mathcal T_l$、$T\subseteq B_\alpha$ に対する。$Z$ は正規（[L-0024]）なので、開集合 $H'_\alpha$ を $B_\alpha\subseteq H'_\alpha\subseteq\operatorname{cl}H'_\alpha\subseteq H_\alpha$ ととれる。$O_{\alpha,l,T}\in\mathcal O(T)$ を $O_{\alpha,l,T}\subseteq U_{l,T}\cap G(T,l)\cap H'_\alpha$ ととる（右辺は $T$ を含む開集合）。
  5. $W_\alpha:=\bigcup\{\operatorname{cl}O_{\alpha,l,T}: l\in\mathbb N,\ T\in\mathcal T_l,\ T\subseteq B_\alpha\}$ とおく。
  6. $\mathcal T$ は $Z$ を覆うので、1 より $B_\alpha$ の各点は $T\subseteq B_\alpha$ であるタイル $T$ に入る。よって $B_\alpha\subseteq\bigcup O_{\alpha,l,T}\subseteq\operatorname{int}W_\alpha$。また $W_\alpha\subseteq\operatorname{cl}H'_\alpha\subseteq H_\alpha$。
  7. （CP と閉性）$J\subseteq A$、$x\notin\bigcup_{J}W_\alpha$ とする。$K:=\bigcup_JB_\alpha$ は $\mathcal B$ が CP なので閉で、6 より $x\notin K$。[L-0007](3) より $x\notin\operatorname{cl}G(K,m)$ となる $m$ がある。
  8. $l\ge m$ の項：$T\subseteq B_\alpha\subseteq K$ なので、[L-0007](1)(2) より $\operatorname{cl}O_{\alpha,l,T}\subseteq\operatorname{cl}G(T,l)\subseteq\operatorname{cl}G(K,m)$。これらは開近傍 $Z\setminus\operatorname{cl}G(K,m)$ と交わらない。
  9. $l<m$ の項：$l$ ごとに、$U_{l,T}$ の高々 1 個（あれば $T_l$）としか交わらない $x$ の開近傍 $N_l$ をとる。$N_l$ は $T\ne T_l$ の $\operatorname{cl}O_{\alpha,l,T}$ と交わらない。残る $\bigcup\{\operatorname{cl}O_{\alpha,l,T_l}:\alpha\in J,\ T_l\subseteq B_\alpha\}$ は、CP 開族 $\mathcal O(T_l)$ の部分族の閉包の和だから閉で、$x$ を含まない（各項は $W_\alpha$ に含まれる）。
  10. 8、9 の有限個の開近傍の共通部分は $\bigcup_JW_\alpha$ と交わらない。よって任意の部分族の和は閉で、$\{W_\alpha\}$ は CP。$J$ が 1 点の場合から各 $W_\alpha$ は閉。
  11. $W_\alpha$ は閉で $\bigcup O_{\alpha,l,T}$ を含み、この和の閉包に含まれる。よって $W_\alpha=\operatorname{cl}\bigcup O_{\alpha,l,T}$ で、正則閉。∎

### D-L2（跡の族の CP 性）
- 主張: $X$ を $M_3$ 空間とする。$\{V_n\}_{n\in\mathbb N}$ を開近傍割当列で、$z\in V_n(z)$ かつ $z'\in V_n(z)\Rightarrow V_n(z')\subseteq V_n(z)$ を満たすものとする。$Z\subseteq X$ は閉集合、$\mathcal D$ は $X$ の閉集合の CP 族とする。$V_n(F):=\bigcup_{z\in F}V_n(z)$、$B(D,F,n):=(D\cap Z)\setminus V_n(F)$ とおく。このとき各 $n$ で、$\{B(D,F,n)\}_{D\in\mathcal D,\ F\subseteq X\text{ 閉}}$ は閉集合の CP 族。
- 依存: なし
- 証明:
  1. $V_n(F)$ は開、$D\cap Z$ は閉なので、各元は閉。
  2. $J$ を対 $(D,F)$ の集合、$x\notin\bigcup_JB(D,F,n)$ とする。$x\notin Z$ なら $X\setminus Z$ が求める近傍。以下 $x\in Z$。
  3. $J_1:=\{(D,F)\in J:x\in V_n(F)\}$。$x\in V_n(z)$、$z\in F$ なら $V_n(x)\subseteq V_n(z)\subseteq V_n(F)$。よって $V_n(x)$ は $J_1$ の全ての元と交わらない。
  4. $J_2:=J\setminus J_1$ では、$x\in Z$、$x\notin V_n(F)$、$x\notin B(D,F,n)$ より $x\notin D$。$\mathcal D$ が CP なので $O:=X\setminus\bigcup_{J_2}D$ は $x$ の開近傍。
  5. $V_n(x)\cap O$ は $\bigcup_JB(D,F,n)$ と交わらない。∎

### D-L3（(E) を持つ閉部分空間に沿う膨張作用素）
- 主張: $X$ を $M_3$ 空間、$Z\subseteq X$ を閉集合で部分空間として (E) を持つもの、$\mathcal D$ を $X$ の閉集合の CP 族とする。このとき、$D\in\mathcal D$ と閉集合 $F$ の対に集合 $M(D,F)\subseteq X$ を対応させる写像 $M$ で、次を満たすものがある。(a) $M(D,F)\cap F=\emptyset$。(b) $(D\cap Z)\setminus F\subseteq\operatorname{int}M(D,F)$。(c) $\{D\cup M(D,F)\}_{D\in\mathcal D,\ F\text{ 閉}}$ は閉集合の CP 族。(d) $M(D,F)\cap Z\subseteq\operatorname{cl}\operatorname{int}M(D,F)$。
- 依存: [L-0002], [L-0005], [L-0007], [L-0009], [L-0129], [L-0146], [L-0270], [D-L1], [D-L2]
- 証明（$\operatorname{cl},\operatorname{int}$ は断らなければ $X$ でとる）:
  1. [L-0146] より $X$ は $M_2$、[L-0002] より $T_3$。[L-0129](1) の列 $V_n$ をとる。推移性を持ち、閉集合 $F$ と $y\notin F$ に対し、ある $n$ で $y\notin\operatorname{cl}V_n(F)$。$G$ は $X$ に対する [L-0007] の写像。
  2. $B:=B(D,F,n)$ は [D-L2] より各 $n$ で CP 閉族をなし、$Z$ の閉集合の CP 族でもある。$H(D,F,n):=Z\cap(G(D,n)\setminus F)$ は $Z$ で開。$B\subseteq D\subseteq G(D,n)$、また $F\subseteq V_n(F)$ より $B\cap F=\emptyset$。よって $B\subseteq H(D,F,n)$。
  3. $Z$ は [L-0005] より $M_3$。[D-L1] を各 $n$ で適用し、$Z$ の正則閉集合の CP 族 $\{W(D,F,n)\}_{(D,F)}$ を、$B\subseteq\operatorname{int}_ZW\subseteq W\subseteq H(D,F,n)$ ととる。
  4. $U(D,F,n):=\operatorname{int}_ZW(D,F,n)$ とおく。[L-0009] より $\mathcal U_n:=\{U(D,F,n)\}$ は $Z$ の CP 開族。$W$ は正則閉なので $\operatorname{cl}_ZU=W$。
  5. $N(D,F,n):=G(D,n)\setminus F$ は $X$ の開集合で、$\operatorname{cl}_ZU=W\subseteq N$。
  6. [L-0270](2) を閉集合 $Z$ と $\mathcal U_n$ に適用する。$X$ の閉 CP 族 $Q(U,N)$ で、$Q\cap Z=\operatorname{cl}_ZU$、$Q\subseteq N$、$U\subseteq\operatorname{int}Q$ となるものがある。$Q(D,F,n):=Q(U(D,F,n),N(D,F,n))$、$M(D,F):=\bigcup_{n\in\mathbb N}Q(D,F,n)$ と定める。
  7. (a)：$Q\subseteq N\subseteq X\setminus F$。
  8. (b)：$y\in(D\cap Z)\setminus F$ なら、ある $n$ で $y\notin\operatorname{cl}V_n(F)$。よって $y\in B(D,F,n)\subseteq U(D,F,n)\subseteq\operatorname{int}Q(D,F,n)$。
  9. (d)：$y\in M(D,F)\cap Z$ なら、ある $n$ で $y\in Q\cap Z=W=\operatorname{cl}_ZU\subseteq\operatorname{cl}U\subseteq\operatorname{cl}\operatorname{int}Q\subseteq\operatorname{cl}\operatorname{int}M$。
  10. (c)：$J$ を対の集合、$x\notin\bigcup_J(D\cup M(D,F))$ とする。$K:=\bigcup_JD$ は $\mathcal D$ が CP なので閉で、$x\notin K$。$x\notin\operatorname{cl}G(K,m)$ となる $m$ をとる（[L-0007](3)）。
  11. $n\ge m$ では $Q(D,F,n)\subseteq G(D,n)\subseteq G(D,m)\subseteq G(K,m)$（[L-0007](1)(2)）。よって $X\setminus\operatorname{cl}G(K,m)$ と交わらない。
  12. $n<m$ では、$\{Q(D,F,n)\}_J$ は CP 閉族の元の族で、どれも $x$ を含まない。よって和は閉で $x$ を含まない。
  13. $X\setminus K$、$X\setminus\operatorname{cl}G(K,m)$、12 の有限個（$n<m$）の開近傍の共通部分は、$\bigcup_J(D\cup M(D,F))$ と交わらない。$J$ が任意なので、各元は閉で族は CP。∎

### D-L4（貼り合わせ。[L-0264](1) の (c) を弱めた形）
- 主張: $X$ を $M_3$ 空間、$\{Y_k\}_{k\in\mathbb N}$ を閉集合の列で $X=\bigcup Y_k$ とする。各 $k$ と、$X$ の閉集合の任意の CP 族 $\mathcal D$ に、$Z=Y_k$ として D-L3 の (a)–(d) を満たす写像 $M_{k,\mathcal D}$ があるとする。このとき全ての点が CP 開近傍基を持ち、$X$ は $M_1$。
- 依存: [L-0002], [L-0053], [L-0182], [L-0263], [L-0281]
- 証明（[L-0264] の証明の構成を使うが、ここで全段を書く）:
  1. $X=\emptyset$ なら自明。$p\in X$ を固定する。各 $l$ が無限回現れる $e:\mathbb N\to\mathbb N$ をとり、$Z_k:=Y_{e(k)}$ とおく。$\mu$ を [L-0263](1) の写像とする：$x\in\mu(x,U)\subseteq U$、かつ $\mu(x,U)\cap\mu(y,V)\ne\emptyset\Rightarrow x\in V$ または $y\in U$。
  2. $\mathcal D_0$ を [L-0182] の $p$ の CP 閉近傍基とする。帰納的に $M_k:=M_{e(k),\mathcal D_k}$、$\mathcal D_{k+1}:=\{D\cup M_k(D,F):D\in\mathcal D_k,\ F\text{ 閉}\}$ とおく。(c) より各 $\mathcal D_k$ は閉集合の CP 族。$N_k(x):=X\setminus\bigcup\{D\in\mathcal D_{k+1}:x\notin D\}$ は $x$ の開近傍。ここまでは下の $U$ によらない。
  3. $p$ の開近傍 $U$ をとる。[L-0002] の正則性で開集合 $U_1$ を $p\in U_1\subseteq\operatorname{cl}U_1\subseteq U$ ととる。$D_0\in\mathcal D_0$ を $D_0\subseteq U_1$ ととり、$E_0:=X\setminus\operatorname{cl}U_1$。帰納的に $D_{k+1}:=D_k\cup M_k(D_k,\operatorname{cl}E_k)$、$E_{k+1}:=E_k\cup\bigcup_{x\in Z_k\setminus D_{k+1}}\mu(x,N_k(x))$。$D_k\in\mathcal D_k$ は閉、$E_k$ は開で、どちらも増大する。
  4. 全ての $k$ で (I1) $D_k\cap E_k=\emptyset$、(I2) $D_k\cap\operatorname{cl}E_k\subseteq\operatorname{cl}\operatorname{int}D_k$ を帰納法で示す。$k=0$ は $\operatorname{cl}E_0\subseteq X\setminus U_1$ と $D_0\subseteq U_1$ より両方の左辺が空。
  5. (I1) の $k+1$：(a) と帰納法の仮定より $D_{k+1}\cap E_k=\emptyset$。$x\in Z_k\setminus D_{k+1}$ なら $D_{k+1}$ は $x$ を含まない $\mathcal D_{k+1}$ の元なので $N_k(x)\cap D_{k+1}=\emptyset$、したがって $\mu(x,N_k(x))\cap D_{k+1}=\emptyset$。
  6. (I2) の $k+1$：$y\in D_{k+1}\cap\operatorname{cl}E_{k+1}$ とする。
     - $y\in\operatorname{cl}E_k$ のとき：(a) より $y\notin M_k(D_k,\operatorname{cl}E_k)$ なので $y\in D_k\cap\operatorname{cl}E_k\subseteq\operatorname{cl}\operatorname{int}D_k\subseteq\operatorname{cl}\operatorname{int}D_{k+1}$。
     - $y\notin\operatorname{cl}E_k$ のとき：$y\in\operatorname{cl}\bigcup_{x\in Z_k\setminus D_{k+1}}\mu(x,N_k(x))$。$H:=\operatorname{cl}(Z_k\setminus D_{k+1})\subseteq Z_k$ とおく。$y\notin H$ なら、近傍 $\mu(y,X\setminus H)$ がある $\mu(x,N_k(x))$ と交わり、$y\in N_k(x)$（$y\in D_{k+1}$ に反する）か $x\in X\setminus H$（$x\in H$ に反する）。よって $y\in Z_k$。$y\in D_k$ なら (b) より $y\in\operatorname{int}D_{k+1}$ で、5 より $\operatorname{int}D_{k+1}$ は $E_{k+1}$ と交わらず、$y\in\operatorname{cl}E_{k+1}$ に反する。よって $y\in M_k(D_k,\operatorname{cl}E_k)\cap Z_k$ で、(d) より $y\in\operatorname{cl}\operatorname{int}D_{k+1}$。
  7. $D^U:=\bigcup D_k$、$E^U:=\bigcup E_k$。単調性と (I1) より交わらない。$x\notin D^U$ なら、$x\in Z_k$ である任意の $k$ で $x\in\mu(x,N_k(x))\subseteq E_{k+1}$。よって $E^U=X\setminus D^U$ で $D^U$ は閉。$X\setminus U\subseteq E_0$ より $D^U\subseteq U$。$p\in\operatorname{int}D_0\subseteq\operatorname{int}D^U$。
  8. $D^U$ は正則閉：$x\in D_m$ とし、$n\ge m$ を $x\in Z_n$ ととる。$x\in\operatorname{cl}E_n$ なら (I2) より $x\in\operatorname{cl}\operatorname{int}D_n$。そうでなければ (b)（$F=\operatorname{cl}E_n$）より $x\in\operatorname{int}D_{n+1}$。
  9. $\{D^U\}_U$ は CP：$\mathcal U$ を $p$ の開近傍の任意の集合とし、全ての $U\in\mathcal U$ で $x\notin D^U$ とする。$x\in Z_k$ となる最小の $k$ をとると、7 の議論より全ての $U\in\mathcal U$ で $\mu(x,N_k(x))\cap D^U=\emptyset$。この近傍は $U$ によらない。
  10. [L-0053](a) より $\{\operatorname{int}D^U\}_U$ は CP 開族で、$p$ の開近傍基である。$p$ は任意なので $C_{\rm CP}(X)=X$。[L-0281](1) より $X$ は $M_1$。∎

## 目標の証明

### D-T
- 主張: $M_3$ 空間 $X$ が閉集合の列 $\{Y_k\}_{k\in\mathbb N}$ の和で、各部分空間 $Y_k$ が (E) を持つならば、$X$ は $M_1$。
- 証明: 各 $k$ と CP 閉族 $\mathcal D$ に [D-L3]（$Z=Y_k$）で $M_{k,\mathcal D}$ を得て、[D-L4] を適用する。∎

### 最終の標的（WAP）
1. $F_n$ は [L-0005] より $M_3$ 空間で、仮定より WAP。
2. [L-0432] より $F_n$ は性質 (P) を持つ。
3. [L-0397](b) より、$F_n$ の全ての閉集合は $F_n$ で CP 外開基を持つ。すなわち (E)。
4. [D-T] より $X$ は $M_1$。∎

### P1-M（第一可算）
第一可算空間は Fréchet–Urysohn [標準: 可算な減少近傍基から点列を選ぶ]。$F_n$ は $M_3$（[L-0005]）なので [L-0433](b) より WAP。最終の標的より $X$ は $M_1$。∎

[L-0246](1)、[L-0252](2)、Q-0019、Q-0034 の可算和定理は使っていない。

## 行き詰まった箇所（あれば）
2 つの標的については無し。主定理の側で残るもの：(E) を持つ閉部分空間の可算和で書けない $M_3$ 空間。この草稿の方法では、そのような空間について何も示していない。閉 $M_1$ 部分空間の可算和の場合は、「$M_1$（または $M_3$ かつ $M_1$）ならば (E)」を台帳の結果から出せなかったので、この草稿には含まれない。

## 探索の記録（短く）
- 開集合 $O$ の境界 $\partial O$ に帰着する道：[L-0290] と [L-0271](1) を組むと、$p\in A_H(\partial O)$ から $(O,p)$ の (P) が出る見込み（台帳登録用には書いていない）。$\partial O$ がまた同じ型の空間になり、帰納が整礎にならないので捨てた。
- [L-0263](2) の距離を σ-CP 開基で置き換える道：レベルごとの一様な小ささが取れなかった。
- 採った道：$F$ への依存を $(D\cap Z)\setminus V_n(F)$ の族に移すと、(c) の確認に点の $Z$ 内外の場合分けや一様な小ささが要らなくなる。
- 計算実験はしていない。

## 形式化メモ
- D-L1・D-L2 は短く、形式検証済みの [L-0007], [L-0024], [L-0050] の上に直接書ける。添字付き CP 族の扱い（和の閉性への言い換え）の補助補題を先に用意するとよい。
- D-L3 は [L-0129](1)（未着手）と [L-0270](2)（形式検証済み）が要る。
- D-L4 は [L-0182], [L-0263](1), [L-0281] の形式化が要る。
- 重いのは (E) の供給（[L-0397], [L-0432]）。(E) を仮定にした [D-T] は、それと独立に形式化できる。
