# 草稿 R33-P2

## 結果の分類
部分結果

- 段 (1)（2 個、より一般に有限個）は、強い形「$X$ は型 $\mathfrak B$」で示した（[D-L2]）。
- さらに「可算個の距離化可能な閉集合」を足してよい。段 (2) と一般の可算和のうち、型 $\mathfrak B$ の片が有限個で残りが $F_\sigma$-距離化可能な場合はこれで済む。
- 型 $\mathfrak B$ の片が無限個あり、$F_\sigma$-距離化可能でないものを含む一般の場合は、示していない。反例もない。

## 目標（明示形）と SPEC との関係
**型 $\mathfrak B$**：位相空間 $Z$ が型 $\mathfrak B$ とは、高々可算個の空間 $W_j$ の積への位相埋め込みがあり、各 $W_j$ が部分空間として距離化可能な閉集合の可算和（空集合を許す）であることをいう。$W_j$ に分離公理は課さない。

**標的**：$X$ は $M_3$、$F_n$（$n\in\mathbb N$）は閉、$X=\bigcup_nF_n$、各 $F_n$ は型 $\mathfrak B$。このとき $X$ は $M_1$。

**示したこと**：$X$ は $M_3$（`Type 0`）とする。$k\ge0$、$Z_1,\dots,Z_k$ は型 $\mathfrak B$ の閉集合、$M_n$（$n\in\mathbb N$）は部分空間として距離化可能な閉集合（空を許す）で、$X=\bigcup_{i\le k}Z_i\cup\bigcup_nM_n$ とする。このとき $X$ は型 $\mathfrak B$ であり、したがって $M_1$ である。$Z_i$ の交わり方に条件はない。

SPEC の主張との関係：主定理の特殊な場合であり、主定理より弱い。[L-0423](1)（$k=1$、$M_n=\emptyset$）と [L-0264](2)（$k=0$）の共通の拡張である。

有限個の和で「$M_1$」だけなら、[L-0423](1) と [L-0357] から直ちに出る。ここで加わるのは「型 $\mathfrak B$」という結論と、可算個の距離化可能な片である。

## 概略
1. $X$ の連続距離 $e$ を [L-0419] で取る。
2. 「どの $Z_i$ に属するか」で $X$ を層 $Q_I$ に分ける。
3. 各 $Z_i$ の座標を先頭から $N_i$ 個だけ使い、$X$ の弱い位相 $\sigma_{\mathbf N}\subseteq\tau$ を作る。
4. $(X,\sigma_{\mathbf N})$ は距離化可能な閉部分空間の可算和になる。
5. $\mathbf N\in\mathbb N_{\ge1}^k$ は可算個で、$\sup_{\mathbf N}\sigma_{\mathbf N}=\tau$ なので、対角写像 $X\to\prod_{\mathbf N}(X,\sigma_{\mathbf N})$ が埋め込みになる。
6. [L-0423](1) を使う。

因子は $X$ 自身の位相を粗くしたものなので、写像の延長は使わない。

## 補題と証明

### D-L1（弱い位相）
- **主張**：$(X,\tau)$、$Z_i$、$M_n$ は上のとおりとする（$X$ は $M_3$）。$\mathbb N_{\ge1}^k$（$k=0$ なら空の組 1 個）の各元 $\mathbf N$ に対し、位相 $\sigma_{\mathbf N}\subseteq\tau$ が定まり、次を満たす。
  - (a) $(X,\sigma_{\mathbf N})$ は、部分空間として距離化可能な $\sigma_{\mathbf N}$-閉集合の可算和である。
  - (b) 全ての $p\in O\in\tau$ に対し、ある $\mathbf N$ と $V\in\sigma_{\mathbf N}$ で $p\in V\subseteq O$。
- **依存**：[L-0146]、[L-0419]。
- **証明**：

**準備**

1. 型 $\mathfrak B$ の定義から、埋め込み $h_i:Z_i\to\prod_{j\ge1}W_{ij}$ を取る（添字が足りなければ 1 点空間の因子を足す。$Z_i=\emptyset$ の片は捨ててよい）。$pr_{ij}:=\pi_j\circ h_i$ は連続である。$W_{ij}=\bigcup_{l\in\mathbb N}W_{ijl}$ で、各 $W_{ijl}$ は閉かつ距離化可能とする。
2. $I\subseteq\{1,\dots,k\}$ に対し、$S_I:=\bigcap_{i\in I}Z_i$（$S_\emptyset:=X$）、$S_I^+:=\bigcup_{I'\supsetneq I}S_{I'}$、$Q_I:=S_I\setminus S_I^+$ とおく。$S_I,S_I^+$ は閉である。$Q_I=\{x:\{i:x\in Z_i\}=I\}$ なので、$\{Q_I\}_I$ は $X$ の分割である。
3. [L-0146] の閉集合の σ-CP 準基と、有限個の閉集合 $S_I^+$（残りは $\emptyset$）に [L-0419] を使う。$\tau\times\tau$-連続な距離 $e$ で、全ての $S_I^+$ が $e$-閉となるものが得られる。
4. $f_I:=\min(1,e(\cdot,S_I^+))$ とする（$S_I^+=\emptyset$ なら $f_I\equiv1$）。$f_I$ は $e$-連続で、$f_I^{-1}(0)=S_I^+$ である。

**定義**

5. $I\ne\emptyset$ のとき、$\rho_I$ を、$Q_I$ 上の写像 $\mathrm{id}:Q_I\to(X,e)$ と $pr_{ij}|_{Q_I}$（$i\in I$、$j\le N_i$）の始位相とする。$\rho_\emptyset:=\tau|_{Q_\emptyset}$ とする。どれも $\rho_I\subseteq\tau|_{Q_I}$ である。
6. $\sigma_{\mathbf N}:=\{H\in\tau:\ \text{全ての }I\text{ で }H\cap Q_I\in\rho_I\}$ とする。和と有限交叉は「$\cap Q_I$」と交換するので、これは位相で、$\sigma_{\mathbf N}\subseteq\tau$ である。以下 $\sigma:=\sigma_{\mathbf N}$ と書く。

**二つの事実**

7. $e$-開集合は $\sigma$-開である。実際 $\tau$-開で、各 $Q_I$ への跡は $\rho_I$ に属する（5）。とくに $f_I$ は $(X,\sigma)$ 上で連続である。
8. $i\le k$ とし、$G\subseteq Z_i$ を $pr_{i1},\dots,pr_{iN_i}$ の始位相で開とする。このとき $H_i(G):=X\setminus(Z_i\setminus G)$ は $\sigma$-開である。
   - $Z_i\setminus G$ は $Z_i$ で閉、よって $X$ で閉なので、$H_i(G)\in\tau$。
   - $i\in I$ なら $Q_I\subseteq Z_i$ なので、$H_i(G)\cap Q_I=Q_I\cap G\in\rho_I$。
   - $i\notin I$ なら $Q_I\cap Z_i=\emptyset$ なので、$H_i(G)\cap Q_I=Q_I\in\rho_I$。

**(b)**

9. $p\in O\in\tau$、$I_p:=\{i:p\in Z_i\}$ とする。$i\in I_p$ では、$h_i$ が埋め込みで、積の基本開集合は有限個の座標で決まる。よって $N_i\ge1$ と、8 の形の $G_i$ で $p\in G_i\subseteq O\cap Z_i$ となるものがある。$i\notin I_p$ では $N_i:=1$、$G_i:=\emptyset$ とする。
10. $V:=O\cap\bigcap_{i\le k}H_i(G_i)$ とおく。$V\in\tau$ である。$p\in V$ は、$i\in I_p$ なら $p\in G_i$、$i\notin I_p$ なら $p\notin Z_i$ から出る。$V\subseteq O$ は明らか（定義の第 1 項が $O$）。
11. $V\in\sigma$ を示す。
    - $I\ne\emptyset$ のとき。8 の跡の式より $V\cap Q_I=O\cap Q_I\cap\bigcap_{i\in I}G_i$ である。$G_i\subseteq O$ なので、これは $Q_I\cap\bigcap_{i\in I}G_i\in\rho_I$。
    - $I=\emptyset$ のとき。$V\cap Q_\emptyset=O\cap Q_\emptyset\in\rho_\emptyset$。

**(a)**

12. 次の 2 種類の集合を考える。
    - $I\ne\emptyset$、$s\in\mathbb N$、$\lambda=(\lambda_{ij})_{i\in I,\,j\le N_i}$ に対し、$T:=\{x\in S_I: f_I(x)\ge 2^{-s},\ pr_{ij}x\in W_{ij\lambda_{ij}}\ (i\in I,\ j\le N_i)\}$。
    - $s,n\in\mathbb N$ に対し、$T:=\{x\in M_n: f_\emptyset(x)\ge2^{-s}\}$。

    これらは可算個で、$f_I>0$ より $T\subseteq Q_I$（第 2 種では $I=\emptyset$）である。
13. 被覆。$x\in Q_I$ なら $f_I(x)>0$ である。$I\ne\emptyset$ なら $\lambda$ と $s$ が取れる。$I=\emptyset$ なら $x$ はどの $Z_i$ にも属さないので、ある $M_n$ に属する。
14. $\sigma$-閉性（$I\ne\emptyset$）。$E_i:=\{x\in Z_i: pr_{ij}x\in W_{ij\lambda_{ij}}\ (j\le N_i)\}$ とおく。$Z_i\setminus E_i$ は 8 の形の開集合なので、$X\setminus E_i=H_i(Z_i\setminus E_i)\in\sigma$。$T=\bigcap_{i\in I}E_i\cap\{f_I\ge2^{-s}\}$ は、7 と合わせて $\sigma$-閉である。
15. $\sigma$-閉性（$I=\emptyset$）。$T$ は $\tau$-閉なので $X\setminus T\in\tau$。$J\ne\emptyset$ では $T\cap Q_J=\emptyset$ なので $(X\setminus T)\cap Q_J=Q_J$。$J=\emptyset$ では $\rho_\emptyset=\tau|_{Q_\emptyset}$。よって $X\setminus T\in\sigma$。
16. 距離化可能性（$I=\emptyset$）。$O\in\tau$ に対し $O\setminus\bigcup_iZ_i$ は $\sigma$-開である（$\tau$-開で、$J\ne\emptyset$ の $Q_J$ への跡は空）。よって $\sigma|_T=\tau|_T$ で、$T\subseteq M_n$ だから距離化可能である。
17. 距離化可能性（$I\ne\emptyset$）。$\sigma|_T=\rho_I|_T$ を示す。
    - $\subseteq$：$T\subseteq Q_I$ と $\sigma$ の定義による。
    - $\supseteq$：$\rho_I$ の部分基は 2 種類ある。$e$-開集合の跡は、7 より $\sigma$-開の跡である。$i\in I$、$G=pr_{ij}^{-1}(G')$（$G'\subseteq W_{ij}$ 開、$j\le N_i$）については、$H_i(G)\in\sigma$（8）で、$T\subseteq Z_i$ より $H_i(G)\cap T=G\cap T$。

    $\rho_I|_T$ は、写像 $T\to(T,e)\times\prod_{i\in I,\,j\le N_i}W_{ij\lambda_{ij}}$、$x\mapsto(x,(pr_{ij}x))$ の始位相である。この写像は第 1 成分があるので単射で、行き先は距離化可能空間の有限積である。よって $(T,\rho_I|_T)$ は距離化可能である。∎

### D-L2（定理）
- **主張**：D-L1 の仮定の下で、$X$ は型 $\mathfrak B$ であり、$M_1$ である。
- **依存**：[D-L1]、[L-0423]。
- **証明**：
1. 対角写像 $\Delta:X\to\prod_{\mathbf N}(X,\sigma_{\mathbf N})$ を考える。添字集合 $\mathbb N_{\ge1}^k$ は高々可算である。
2. $\sigma_{\mathbf N}\subseteq\tau$ なので $\Delta$ は連続である。添字集合は空でないので単射である。
3. $p\in O\in\tau$ とする。[D-L1](b) の $\mathbf N,V$ を取る。積の開集合 $\mathrm{proj}_{\mathbf N}^{-1}(V)$ の $\Delta$ による逆像は $V$ で、$p\in V\subseteq O$ である。よって $\Delta$ は像の上への開写像で、埋め込みである。
4. [D-L1](a) より各因子は、距離化可能な閉部分空間の可算和である。よって $X$ は型 $\mathfrak B$ で、台は $X$ なので `Type 0` である。
5. [L-0423](1) より $X$ は $M_1$ である。∎

### D-L3（系）
- **主張**：$X$ は $M_3$（`Type 0`）とする。
  - (1) $X$ が型 $\mathfrak B$ の閉集合有限個の和なら、$X$ は型 $\mathfrak B$（したがって $M_1$）である。
  - (2) $X=\bigcup_nF_n$（$F_n$ は閉で型 $\mathfrak B$）で、有限個を除く $F_n$ が $F_\sigma$-距離化可能なら、$X$ は型 $\mathfrak B$（したがって $M_1$）である。
- **依存**：[D-L2]。
- **証明**：
1. (1) は [D-L2] で $M_n=\emptyset$ とした場合である。
2. (2) では、例外の $F_n$ を $Z_i$ とする。残りの $F_n$ は、$F_n$ の中で閉な距離化可能集合の可算和である。$F_n$ は閉なので、それらは $X$ で閉である。これらを並べて $M_n$ とし、[D-L2] を使う。∎

## 目標の証明（または反例）
段 (1) は [D-L3](1) で、強い形（型 $\mathfrak B$）まで示した。段 (2) と一般の可算和は、[D-L3](2) の場合を除いて示していない。反例も得ていない。

## 行き詰まった箇所（あれば）
型 $\mathfrak B$ の片が無限個ある場合に止まった。

**層の側は通る**。$Y_m:=F_0\cup\dots\cup F_m$、$Q_m:=F_m\setminus Y_{m-1}$ とする。列 $\mathbf N=(N_m)\in\mathbb N^{\mathbb N}$ ごとに、同じ定義（$\tau$-開で、各 $Q_m$ への跡が「$F_m$ の座標 $N_m$ 個と $e$」の始位相で開）で $\sigma_{\mathbf N}$ が作れる。
- [L-0419] で $Y_m$ を $e$-閉にする。
- 片 $T=\{x\in F_m: e(x,Y_{m-1})\ge2^{-s},\ pr\,x\in\text{閉な距離化可能片}\}$ は $Q_m$ に含まれる。
- $T$ は $\sigma$-閉である（$X\setminus T$ の他の層への跡は層全体で、$Q_m$ への跡は座標の意味で開）。
- $\sigma|_T$ は座標の位相である（$\rho_m$-開な $G\subseteq Q_m$ に対し $H:=X\setminus(T\setminus G)$ を使う）。

よって各 $(X,\sigma_{\mathbf N})$ は距離化可能な閉部分空間の可算和である。

**壊れるのは添字の可算性**。$\tau$ を生成するのに使う $\mathbf N$ は、全体では非可算個ある。必要で示せなかった主張は次のとおりである。

> **(C)** $X$ は $M_3$、$F_m$ は閉で型 $\mathfrak B$、$X=\bigcup F_m$ とする。このとき、各 $F_m$ の埋め込みの座標、連続距離 $e$、可算集合 $\mathfrak N\subseteq\mathbb N^{\mathbb N}$ をうまく選ぶと、全ての $p\in O\in\tau$ に対して、ある $\mathbf N\in\mathfrak N$ と $V\in\sigma_{\mathbf N}$ で $p\in V\subseteq O$ となる。

(C) は上の構成で「$X$ は型 $\mathfrak B$」を出すための十分条件である。必要かどうかは調べていない。(C) の真偽は分からない。

**座標の選び方が効く具体例**（反例ではない）。$Z$ を $M_3$ で型 $\mathfrak B$ の非距離化可能空間とする（例：列の扇 [標準: 距離化可能でない可算 Lašnev 空間。$M_3$ 性は層状空間の閉像が層状であること、要確認]）。
- $X=Z\times\bigl(\{0\}\cup\{1/m:m\ge1\}\bigr)$、$F_0=Z\times\{0\}$、$F_m=Z\times\{1/m\}$ とする。
- $F_m$ の座標は、先頭の $m$ 個を定数、次を $Z$ への恒等写像とする。$e=e_Z+|t-t'|$ を使う。
- $e_Z$ の位相は $Z$ の位相より真に粗いので、$p\in G$（開）で、$G$ に含まれる $e_Z$-近傍がない $p,G$ がある。$O=G\times[0,\delta)$ とする。
- 有界な $\mathbf N$（$N_m\le N$）では、$m\ge N$ の $F_m$ の位相が $e_Z$ だけになる。$(p,0)\in V\subseteq O$ の $V$ があると、大きい $m$ で $(p,1/m)\in V$ となり、$G$ に含まれる $e_Z$-近傍ができて矛盾する。

この例の $X$ 自体は、座標を揃えて取れば型 $\mathfrak B$ である。したがって (C) には、片ごとの座標を両立させる選び方（閉部分空間の座標を互いに延長すること）が要ると見ている（推測）。

## 探索の記録（短く）
- **(P★)（[L-0361]）を型 $\mathfrak B$ の片で示す**：族の番号 $j$ と $g(\cdot,j)$ の細かさを同じ番号で合わせる段で、この草稿の方法では示せなかった。
- **[L-0422] の層の貼り合わせを一般化し、[L-0421] を使う**：型 $\mathfrak B$ の層で任意の開集合 $W$ に座標の番号を一様に取る段で、示せなかった。
- **写像の延長（随伴空間）で因子を作る**：有限個の場合は、因子を「$X$ の位相を粗くしたもの」にすれば足りることが分かり、延長も貼り合わせも不要になった。これが本稿の証明である。

## 形式化メモ
- 使う概念：`TopologicalSpace.induced`、`Topology.IsEmbedding`、`Topology.IsEmbedding.metrizableSpace`、`TopologicalSpace.MetrizableSpace`。
- $\sigma_{\mathbf N}$ は `TopologicalSpace X` を構造体として直接定義する（`IsOpen H := IsOpen H ∧ ∀ I, …`）。型クラスのインスタンスが衝突しないよう、型同義語を使うのがよい。
- [D-L1] は `IsM3` を使わず、「$\tau$ より粗い距離位相で、全ての $S_I^+$ が閉となるものがある」を仮定にすると、独立に形式化できる。[D-L2] の型 $\mathfrak B$ の部分もこの仮定だけで済む。
- 層の添字は `Finset (Fin k)` で、分割は $x\mapsto\{i\mid x\in Z_i\}$ の繊維として定義すると扱いやすい。
- 難しいのは形式化されていない依存 [L-0423]（[L-0421]、[L-0422] を経由）の方で、本稿の部分は短い。
