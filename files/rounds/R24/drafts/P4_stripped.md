# 草稿 R24-P4

## 結果の分類
部分結果

性質 (P) を持たない $M_3$ 空間は**構成していない**（存在するかは不明）。示したのは次の 2 点。
- 標的の言い換え。「(P) が壊れる $M_3$ 空間がある」⇔「孤立点が稠密な非 $M_1$ の $M_3$ 空間がある」⇔「$A_H(X)$ が稠密な非 $M_1$ の $M_3$ 空間 $X$ がある」。
- (P) が壊れる点の必要条件の強化（$p\in K_H(\partial O)$ など）。

## 目標（明示形）と SPEC との関係

記号：$\mathbb N=\{0,1,2,\dots\}$、$\mathbb N_\infty=\mathbb N\cup\{\infty\}$（通常の収束列の位相。コンパクト）。閉包 $\overline{\ \cdot\ }$。CP は閉包保存。$A_H,K_H$ は [L-0188] の定義。$A_H(Z)$ の「証人」とは、定義に現れる単一 CP 開族のこと。

**(P) at $(O,p)$**（$O$ 開、$p\in\overline O\setminus O$）：閉集合の CP 族 $\mathcal B$ で、$p$ の任意の開近傍 $U$ に $p\in B\subseteq U$ となる $B\in\mathcal B$ があり、全ての $B\in\mathcal B$ で $B=\overline{B\cap O}$ となるものがある。

次の命題を考える（空間は `Type 0`）。
- (a) 標的：ある $M_3$ 空間 $X$ と $(O,p)$ で (P) が成り立たない。
- (b) 孤立点の全体が稠密で、$M_1$ でない $M_3$ 空間がある。
- (c) $\overline{A_H(X)}=X$ で、$M_1$ でない $M_3$ 空間 $X$ がある。
- (d) 空でない $M_3$ 空間 $Z$ で $A_H(Z)=\emptyset$ となるものがある。

本稿の結果は、(a)⇔(b)⇔(c)、および SPEC の否定命題 $\neg P$ ⇔ (a)∨(d)。(a)⇒$\neg P$ は既知の範囲（[L-0299](1)、[L-0281]）。(d)⇒(a) は**示せていない**。

## 概略

1. (P) が壊れる例は、閉離散集合 $D$ と境界だけの空間 $\overline D$ に縮められる（[L-0290]、[L-0299]）。これで (a)⇔(b)（D-L1）。
2. $A_H(X)$ が稠密なら、稠密な $D=\bigcup D_n\subseteq A_H(X)$ を各 $D_n$ が $X$ で閉離散になるように取れる（D-L2）。
3. $X\times\mathbb N_\infty$ の閉部分空間 $Y=X\times\{\infty\}\cup\bigcup D_n\times\{n\}$ は $M_3$ で、孤立点が稠密（D-L3）。
4. 射影 $Y\to X$ は閉写像なので、$Y$ の点 $(x,\infty)$ の証人は $X$ の閉 CP 局所ネットワークになる。[L-0254](1) より $(x,\infty)\in A_H(Y)$⇒$x\in A_H(X)$（D-L4）。
5. 別に、レトラクションで $A_H$ を持ち上げ、(P) が壊れる点の必要条件を強める（D-L5、D-L6）。

## 補題と証明

### D-L1（(P) の失敗の標準形）
- 主張: (a) と (b) は同値である。さらに詳しく、
  - (1) $X$ が $M_3$ で $(O,p)$ の (P) が壊れ、$D$ を [L-0290] の集合、$Y:=\overline D$ とすると、$Y$ は孤立点が稠密な $M_3$ 空間で、$p\in K_H(Y)$（したがって非 $M_1$）。
  - (2) $Y$ が $M_3$、$D^*$（孤立点の全体）が稠密、$Y$ が非 $M_1$ ならば、ある $p\in Y\setminus D^*$ で $(D^*,p)$ の (P) が壊れる。
- 依存: [L-0005], [L-0281], [L-0290], [L-0299]
- 証明:
  1. (1)：[L-0290] より $D\subseteq O$、$Y=D\cup\partial O$、$D$ の点は $Y$ の孤立点で、$D$ は $Y$ で稠密。$Y$ は $M_3$ [L-0005]。$p\in\partial O$ だから $p\in\overline D\setminus D$。
  2. $p\in A_H(Y)$ と仮定する。[L-0299](1) を正則空間 $Y$、開集合 $D$、点 $p$ に使う（$\overline D=Y$）。$Y$ の (P) の族 $\mathcal B$（$B=\overline{B\cap D}$）が得られる。
  3. $Y$ は $X$ で閉なので、$\mathcal B$ は $X$ の閉 CP 族で、$p$ の局所ネットワーク。$B\cap D\subseteq B\cap O\subseteq B$ より $B=\overline{B\cap O}$。これは $(O,p)$ の (P) で、仮定に反する。よって $p\in K_H(Y)$。[L-0281](1) より $Y$ は非 $M_1$。
  4. (2)：[L-0281](1) より $p\in K_H(Y)$ がある。$d\in D^*$ は証人 $\{\{d\}\}$ を持つ（$\{d\}$ は開）ので $D^*\subseteq A_H(Y)$。よって $p\in\overline{D^*}\setminus D^*$。
  5. [L-0299](2) を $X:=Y$、$O:=D^*$ に使うと、$(D^*,p)$ の (P) ⇔ $p\in A_H(\overline{D^*})=A_H(Y)$。右辺は偽。∎

### D-L2（$A_H$ の中の、$X$ で σ-閉離散な稠密集合）
- 主張: $X$ を $M_3$、$A\subseteq X$ を稠密な部分集合とする。$X$ の閉離散集合の増大列 $D_0\subseteq D_1\subseteq\cdots$ で、$D:=\bigcup_nD_n\subseteq A$ かつ $\overline D=X$ となるものがある。
- 依存: [L-0005], [L-0035], [L-0170]
- 証明:
  1. 部分空間 $A$ は $M_3$ [L-0005]（特に $T_1$）で、σ-離散な閉ネットワークを持つ [L-0035]。[L-0170] の後半（閉族は 1 元族 $\{A\}$ にとる。1 元族は CP）より、$A$ で稠密な $D=\bigcup_kE_k$ があり、各 $E_k$ は $A$ の閉離散集合。特に各 $E_k$ は離散な部分空間である。
  2. $X$ の σ-離散な閉ネットワーク $\bigcup_i\mathcal N_i$ をとる [L-0035]（各 $\mathcal N_i$ は $X$ の離散な閉族）。
  3. $e\in E_k$ に対し、$X$ の開集合 $U_e$ で $U_e\cap E_k=\{e\}$ となるものをとる。$E_{k,i}:=\{e\in E_k:\exists N\in\mathcal N_i,\ e\in N\subseteq U_e\}$ とおく。ネットワーク性より $E_k=\bigcup_iE_{k,i}$。
  4. $z\in X$ には、$\mathcal N_i$ の元を高々 1 つしか交わらない開近傍 $Q$ がある。各 $e\in E_{k,i}$ の $N$ は $N\cap E_k=\{e\}$ なので、$Q\cap E_{k,i}$ は高々 1 点。$X$ は $T_1$ なので $E_{k,i}$ は $X$ の閉離散集合。
  5. $D_n:=\bigcup_{k,i\le n}E_{k,i}$ とする。有限個の閉離散集合の和は閉離散である。$\bigcup_nD_n=D\subseteq A$。$D$ は $A$ で稠密で $A$ は $X$ で稠密なので $\overline D=X$。∎（$X=\emptyset$ では全て空。）

### D-L3（孤立点が稠密な閉部分空間 $Y$）
- 主張: $X$ と $D_n$ を D-L2 の通りとする（$A$ は任意の稠密集合）。$X\times\mathbb N_\infty$ の部分空間
  $$Y:=X\times\{\infty\}\ \cup\ \{(d,n):n\in\mathbb N,\ d\in D_n\}$$
  は $X\times\mathbb N_\infty$ の閉集合で $M_3$ である。$D^*:=\{(d,n):d\in D_n\}$ の各点は $Y$ の孤立点で、$D^*$ は $Y$ で稠密。第 1 射影 $\pi:Y\to X$ は連続な閉写像である。
- 依存: [L-0005]
- 証明:
  1. $X\times\mathbb N_\infty$ は $T_1$。層化を作る。$S$ を $X$ の層化で $k$ について増大するものとする（$\bigcup_{j\le k}S(U,j)$ に置き換える。有限和なので条件は保たれる）。
  2. 開集合 $W\subseteq X\times\mathbb N_\infty$ に対し $W^n:=\{x:(x,n)\in W\}$（$n\in\mathbb N$）、$W_m:=\bigcup\{U\subseteq X\text{ 開}:U\times[m,\infty]\subseteq W\}$ とおく。$W_m\times[m,\infty]\subseteq W$ で、$W_m$ は $m$ と $W$ について増大する。
  3. $T(W,k):=\bigcup_{n\le k}S(W^n,k)\times\{n\}\ \cup\ S(W_{k},k)\times[k+1,\infty]$。これは開集合。
  4. 閉包：$\overline{T(W,k)}\subseteq\bigcup_{n\le k}\overline{S(W^n,k)}\times\{n\}\cup\overline{S(W_k,k)}\times[k+1,\infty]\subseteq W$（右辺は有限個の閉集合の和。第 2 項は $\overline{S(W_k,k)}\subseteq W_k$ と $[k+1,\infty]\subseteq[k,\infty]$ による）。
  5. 被覆：$(x,n)\in W$（$n\in\mathbb N$）は、$x\in S(W^n,j)$ となる $j$ と $k\ge\max(n,j)$ で $T(W,k)$ に入る。$(x,\infty)\in W$ は、$x\in W_m$ となる $m$ と $x\in S(W_m,j)$ となる $j$ をとると、$k\ge\max(m,j)$ で $S(W_m,j)\subseteq S(W_m,k)\subseteq S(W_k,k)$ より $T(W,k)$ に入る。
  6. 単調性：$W\subseteq W'$ なら $W^n\subseteq W'^n$、$W_k\subseteq W'_k$。よって $X\times\mathbb N_\infty$ は $M_3$。
  7. $Y$ は閉：$(z,n)\notin Y$（$n\in\mathbb N$、$z\notin D_n$）は、近傍 $(X\setminus D_n)\times\{n\}$ が $Y$ と交わらない。$X\times\{\infty\}\subseteq Y$。よって $Y$ は閉で $M_3$ [L-0005]。
  8. 孤立点：$d\in D_n$ に開集合 $U$ で $U\cap D_n=\{d\}$ となるものをとると、$(U\times\{n\})\cap Y=\{(d,n)\}$。
  9. 稠密性：$(x,\infty)$ の近傍 $U\times[m,\infty]$ に対し、$d\in D\cap U$ がある。$d\in D_k$ なら増大性より $n:=\max(k,m)$ で $d\in D_n$、$(d,n)\in U\times[m,\infty]$。
  10. $\mathbb N_\infty$ はコンパクトなので射影 $X\times\mathbb N_\infty\to X$ は閉写像 [標準: コンパクト因子に沿う射影は閉写像]。閉集合 $Y$ への制限も閉写像。∎

### D-L4（$A_H$ が稠密なら、(c)⇒(b)）
- 主張: $X$ を $M_3$ で $\overline{A_H(X)}=X$ とし、D-L2 を $A:=A_H(X)$ に使って D-L3 の $Y$ を作る。$x\in X$ で $(x,\infty)\in A_H(Y)$ ならば $x\in A_H(X)$。特に $X$ が非 $M_1$ なら $Y$ も非 $M_1$。したがって (c)⇒(b)。
- 依存: [D-L2], [D-L3], [L-0002], [L-0254], [L-0281]
- 証明:
  1. $p:=(x,\infty)$、$\mathcal W$ を $p\in A_H(Y)$ の証人とする。$W\in\mathcal W$ に $E_W:=W\cap D^*$ とおく。$D^*$ は稠密で $W$ は開なので $\overline{E_W}=\overline W$。
  2. $T_W:=\pi(\overline{E_W})$ とする。$\pi$ は閉写像だから $T_W$ は閉。$\pi$ の連続性より $T_W\subseteq\overline{\pi(E_W)}$ で、$T_W$ は $\pi(E_W)$ を含む閉集合だから $T_W=\overline{\pi(E_W)}$。
  3. $\pi(E_W)\subseteq D\subseteq A_H(X)$ なので $T_W=\overline{T_W\cap D}$。$p\in\overline W=\overline{E_W}$ より $x\in T_W$。
  4. CP：部分族 $\mathcal S\subseteq\mathcal W$ に対し、$\mathcal W$ の CP 性より $\bigcup_{W\in\mathcal S}\overline{E_W}=\bigcup_{\mathcal S}\overline W$ は閉。$\bigcup_{\mathcal S}T_W$ はその $\pi$ による像なので閉。$T_W$ は閉集合だから、これは $\{T_W\}$ の CP 性である。
  5. 局所ネットワーク：$x$ の開近傍 $O$ に対し、$\pi^{-1}(O)$ は $p$ の開近傍。正則性 [L-0002] で開集合 $V$ を $p\in V\subseteq\overline V\subseteq\pi^{-1}(O)$ ととり、$W\in\mathcal W$ を $W\subseteq V$ ととると $T_W\subseteq\pi(\overline V)\subseteq O$。
  6. 3〜5 と [L-0254](1)（部分集合 $D\subseteq A_H(X)$、点 $x$、族 $\{T_W\}$）より $x\in A_H(X)$。
  7. $X$ が非 $M_1$ なら [L-0281](1) より $x\in K_H(X)$ がある。6 の対偶より $(x,\infty)\in K_H(Y)$。$Y$ は $M_3$ なので、[L-0281](1) より非 $M_1$。$D^*$ は稠密。∎

### D-L5（レトラクションによる $A_H$ の持ち上げ）
- 主張: $Y$ を位相空間、$M\subseteq Y$ を部分空間で $Y\setminus M$ の全点が $Y$ の孤立点、$r:Y\to M$ を $r|_M=\mathrm{id}$ の連続写像とする。$p\in M$ で $p\in A_H(M)$ ならば $p\in A_H(Y)$。
- 依存: [L-0188]（定義のみ）
- 証明:
  1. $\mathcal V$ を $M$ での証人とし、$\mathcal U:=\{r^{-1}(V)\cap G:V\in\mathcal V,\ G\text{ は }Y\text{ の開集合で }V\subseteq G\}$ とおく。元は開で、$r|_M=\mathrm{id}$ より $V\subseteq r^{-1}(V)\cap G$。
  2. $p\in\overline V\subseteq\overline{r^{-1}(V)\cap G}$。
  3. $p$ の開近傍 $Q$ に対し、$V\in\mathcal V$ を $V\subseteq Q\cap M$ ととると、$r^{-1}(V)\cap Q\in\mathcal U$ は $Q$ に含まれる。
  4. CP：$U_i=r^{-1}(V_i)\cap G_i$、$z\in\overline{\bigcup U_i}$（添字が空なら自明）。$z\notin M$ なら $z$ は孤立点で $z\in\bigcup U_i$。$z\in M$ なら、連続性と $r(\bigcup U_i)\subseteq\bigcup V_i$ より $z=r(z)\in\mathrm{cl}_M\bigcup V_i=\bigcup\mathrm{cl}_MV_i$。$V_j\subseteq U_j$ より $z\in\overline{U_j}$。∎

### D-L6（(P) が壊れる点の必要条件）
- 主張: $X$ を $M_3$、$(O,p)$ で (P) が壊れるとする。$D\subseteq O$ が部分空間 $O$ の閉離散集合で $p\in\overline D$ ならば、$F:=\overline D\setminus D$ は $p$ を含む閉集合で、$p\in K_H(F)$。特に $p\in K_H(\partial O)$。
- 依存: [D-L5], [L-0005], [L-0290], [L-0291], [L-0299]
- 証明:
  1. $\overline D\cap O=D$ なので $F=\overline D\setminus O$ は閉。$p\notin O$ より $p\in F$。
  2. $Y:=\overline D$ は $M_3$ [L-0005]。$D$ の各点は $Y$ の孤立点（$D$ の離散性と $Q\subseteq O$ なる開近傍を取る）。
  3. $p\in A_H(F)$ と仮定する。[L-0291]（$F\ne\emptyset$）のレトラクションと D-L5 より $p\in A_H(Y)$。
  4. $p\in\overline D\setminus D$。[L-0299](1) を $Y$、$D$、$p$ に使うと $Y$ で (P) が成り立つ。D-L1 の証明のステップ 3 と同じく、$Y$ の閉性と $D\subseteq O$ より $(O,p)$ の (P) になる。矛盾。
  5. 最後の主張は [L-0290] の $D$（$F=\partial O$、$p\in\overline D$）に適用する。∎

## 目標の証明（または反例）

標的の証明も反例もない。以下は部分結果である。

### D-T（標的の言い換えと、否定命題との差）
- 主張: (a)⇔(b)⇔(c)。また SPEC の $\neg P$ ⇔ (a)∨(d)。
- 依存: [D-L1], [D-L4], [L-0002], [L-0005], [L-0188], [L-0281]
- 証明:
  1. (a)⇔(b) は D-L1。
  2. (b)⇒(c)：稠密な孤立点の集合は $A_H$ に含まれる（D-L1 ステップ 4）。(c)⇒(b) は D-L4。
  3. $\neg P$⇒(a)∨(d)：$X$ を非 $M_1$ の $M_3$ 空間とする。$A_H(X)$ が稠密なら (c)、よって (a)。稠密でなければ、空でない開集合 $W\subseteq K_H(X)$ がある。$W$ は $M_3$ [L-0005] で、[L-0188](3)（$X$ は $T_3$ [L-0002]）より $A_H(W)=A_H(X)\cap W=\emptyset$。これは (d)。
  4. (a)⇒$\neg P$：(b) の空間がある。(d)⇒$\neg P$：$K_H(Z)=Z\ne\emptyset$ と [L-0281](1)。∎

**読み方**：
- 「全ての $M_3$ 空間が (P) を持つ」（¬(a)）を仮定すると、$A_H$ が稠密な $M_3$ 空間は全て $M_1$ になる。残るのは (d) の型だけである。
- [L-0296](1) は $K_H(X)$ が疎な場合を扱う。D-T は $\mathrm{int}\,K_H(X)=\emptyset$（$K_H$ が稠密かつ余稠密でもよい）まで広げる。ただし (P) が壊れる場所は $X$ の中ではなく、補助空間 $Y$ の中である。
- D-L6 は [L-0294](b)（$p$ は $\partial O$ で CP 開近傍基を持たない）より強い（$C_{\mathrm{CP}}\subseteq A_H$）。また $F=\{p\}$ なら $p\in A_H(F)$ なので、$\overline D=D\cup\{p\}$ となる閉離散な $D\subseteq O$ があれば (P) が成り立つ。

**仮定つきの注記**（台帳外の文献。上の証明には使っていない）：[文献: Mizokami 2003, arXiv:math/0312457, Cor. 1.2 と Thm 1.5] [要確認] を**仮定**すると、$\neg P$⇒(a) となる。その場合 (d)⇒(a) も成り立ち、標的は $\neg P$ と同値になる。

## 行き詰まった箇所

1. **(a) 自体は示せなかった**（真偽は不明）。(a) は $\neg P$ を含意する。
2. **(d)⇒(a) が示せなかった。** 必要な主張は次の通り。
   > $Z$ を空でない $M_3$ 空間で $A_H(Z)=\emptyset$ とする。このとき、孤立点が稠密な非 $M_1$ の $M_3$ 空間がある。

   D-L4 の構成は $D\subseteq A_H$ を使うので、ここでは使えない。[L-0254](1) の仮定が満たせないためである。$D$ を任意の稠密な σ-閉離散集合にしても、$(x,\infty)\in K_H(Y)$ を導く手段がない。
3. D-L5 の逆（$p\in A_H(Y)$⇒$p\in A_H(M)$）は示せていない。$Y$ の証人の $M$ への跡は、内部が空になりうる。

## 探索の記録（短く）
- $Z(M)=M\times\mathbb N_\infty$ に全ての $(x,n)$ を孤立点として入れる型（R23-P2）：縦の列で (P) が成り立つので、反例には使えない。
- 孤立点を $Z$ の空でない開集合 $V$ で添字づけた拡大（$d_V\in\tilde U$ ⇔ $V\subseteq U$）：$M_3$ になりそうだが、$Z$ の局所有限な細分から $M_1$ になる見込み（Heath–Junnila 型の埋め込みと同じ挙動）。これは未証明の見立てで、結果には使っていない。
- $D_n$ で高さごとに間引いて射影の閉性を使う方法が、$A_H$ 稠密の場合に通った（D-L4）。

## 形式化メモ
- D-L3 は `X × OnePoint ℕ`（`OnePoint ℕ` はコンパクト）の閉部分空間。射影の閉性は Mathlib の `isClosedMap_fst_of_compactSpace`（宣言名は未検索、要確認）。
- D-L5 は短く、依存がない。`image_closure_subset_closure_image` を使う。
- D-L4 は [L-0254]（未形式化、依存が長い）に依存する。D-L2 は [L-0170]、[L-0035] に依存する。
- D-L1、D-L4、D-T は [L-0281] を使うので、depends_on に L-0281 を含める。
