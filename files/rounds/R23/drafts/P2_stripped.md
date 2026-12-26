# 草稿 R23-P2

## 結果の分類
部分結果

性質 (P) を持たない $M_3$ 空間は**構成していない**（反例も候補もない）。示したのは、(P) が成り立つための十分条件と、そこから出る反例への必要条件である。

## 目標（明示形）と SPEC との関係

記号：$\mathbb N=\{0,1,2,\dots\}$、閉包 $\overline{A}$。$\mathrm{CP}$ は閉包保存。開集合 $O\subseteq X$ に対し $\partial O:=\overline O\setminus O$（閉集合）。点 $p$ の **CP 開近傍基**とは、開集合の単一の CP 族で、全ての元が $p$ を含み、$p$ の任意の開近傍がある元を含むものをいう。

**(P) at $(O,p)$**（$p\in\partial O$）：閉集合の CP 族 $\mathcal B$ で、$p$ の任意の開近傍 $W$ に対し $p\in B\subseteq W$ となる $B\in\mathcal B$ があり、全ての $B\in\mathcal B$ で $B=\overline{B\cap O}$ となるものが存在する。

割り当ての目標：(P) を持たない $M_3$ 空間の存在。本稿の主結果（D-T）：

> $X$ が $M_3$、$O$ が開、$p\in\partial O$ で、**部分空間 $\partial O$ において** $p$ が CP 開近傍基を持てば、$(O,p)$ で (P) が成り立つ。

SPEC との関係：D-T の対偶と [L-0281] から「(P) がどこかで壊れる $M_3$ 空間があれば、非 $M_1$ の $M_3$ 空間（その $\partial O$）がある」、すなわち**割り当ての目標は SPEC の否定命題を含意する**（D-C1）。逆向きは本稿では示していない。

## 概略

1. 任意の開集合 $O$ に対し、$O$ の中で閉離散な $D\subseteq O$ で $\overline D=D\cup\partial O$ となるものがある（D-L1）。
2. $M_3$ 空間 $Y$ で、閉集合 $M$ の外の点が全て孤立点なら、$M$ は $Y$ のレトラクトである（D-L2）。
3. レトラクション $r$ があると、$M$ での点 $p$ の CP 開近傍基は $r^{-1}$ で $Y$ の CP 開近傍基に持ち上がる（D-L3）。
4. $Y=D\cup\partial O$ に 2 と 3 を使い、閉包をとると (P) の族が得られる（D-T）。
5. 帰結：反例の $(O,p)$ では $\partial O$ が非 $M_1$（D-C1）。$M$ が $M_1$ の孤立点拡大は $M_1$（D-C2）。具体例 $Z(M)$（D-L4）。

## 補題と証明

### 記法（単調正規作用素）

$X$ を $M_3$ 空間とし、$H$ を [L-0013] の作用素とする。互いに素な閉集合 $A,B$ に $H'(A,B):=H(A,B)\setminus\overline{H(B,A)}$ とおき、開集合 $U$ と $x\in U$ に $\mu(x,U):=H'(\{x\},X\setminus U)$ とおく（$\{x\}$ は $T_1$ より閉）。次が成り立つ。

- (μ1) $\mu(x,U)$ は開で、$x\in\mu(x,U)\subseteq U$。
- (μ2) $\mu(x,U)\cap\mu(y,V)\ne\emptyset$ ならば $x\in V$ または $y\in U$。

根拠：(μ1) は [L-0013](i) による（$\overline{H(X\setminus U,\{x\})}\subseteq X\setminus\{x\}$ なので $x$ は除かれない）。(μ2)：$x\notin V$ かつ $y\notin U$ とする。このとき $x\ne y$（$y\in V$）。[L-0013](ii) の単調性から $H'(A,B)$ も $A$ について増大、$B$ について減少する。$\{y\}\subseteq X\setminus U$ より $\mu(x,U)\subseteq H'(\{x\},\{y\})$、$\{x\}\subseteq X\setminus V$ より $\mu(y,V)\subseteq H'(\{y\},\{x\})$。定義より $H'(A,B)\cap H'(B,A)=\emptyset$ なので、交わりは空である。

### D-L1（境界はある閉離散集合の極限点の全体になる）
- 主張: $X$ を $M_3$、$O\subseteq X$ を開とする。$O$ の部分空間で閉離散な $D\subseteq O$ で、$\overline D=D\cup\partial O$ となるものがある。さらに $D$ の各点は部分空間 $D\cup\partial O$ の孤立点で、$D$ はそこで稠密である。
- 依存: [L-0002], [L-0005], [L-0013], [L-0035], [L-0170]
- 証明:
  1. $O=\emptyset$ なら $\partial O=\emptyset$ で、$D=\emptyset$ でよい。以下 $O\neq\emptyset$。
  2. 部分空間 $O$ は $M_3$ [L-0005]、したがって $T_1$ [L-0002] で、$\sigma$-離散な閉ネットワークを持つ [L-0035]。
  3. $d\in O$ に対し $N_d:=\mu(d,X\setminus\partial O)\cap O$ とおく（$d\in X\setminus\partial O$）。これは $O$ での $d$ の開近傍である。[L-0170] より、$O$ で閉離散な $D\subseteq O$ で $\bigcup_{d\in D}N_d=O$ となるものがある。
  4. $\partial O\subseteq\overline D$：$s\in\partial O$ と開集合 $Q\ni s$ をとる。$s\in\overline O$ より $a\in\mu(s,Q)\cap O$ がある。3 より $a\in N_d$ となる $d\in D$ がある。$\mu(s,Q)\cap\mu(d,X\setminus\partial O)\ne\emptyset$ なので、(μ2) より $s\in X\setminus\partial O$ または $d\in Q$。前者は偽だから $d\in Q$。
  5. $\overline D\subseteq D\cup\partial O$：$\overline D\subseteq\overline O$ で、$D$ は $O$ で閉だから $\overline D\cap O=D$。
  6. 4、5 と $D\subseteq\overline D$ より $\overline D=D\cup\partial O$。$d\in D$ には、$D$ の離散性より開集合 $Q\subseteq O$ で $Q\cap D=\{d\}$ となるものがあり、$Q\cap\partial O=\emptyset$。よって $d$ は $D\cup\partial O$ の孤立点である。稠密性は $\overline D=D\cup\partial O$ から従う。∎

### D-L2（孤立点を付けた $M_3$ 空間のレトラクション）
- 主張: $Y$ を $M_3$、$M\subseteq Y$ を空でない閉集合で、$Y\setminus M$ の全ての点が $Y$ の孤立点であるとする。このとき連続写像 $r:Y\to M$ で $r|_M=\mathrm{id}_M$ となるものがある。
- 依存: [L-0007]
- 証明:
  1. $G$ を [L-0007] の写像（$Y$ でのもの）とする。$y_0\in M$ を固定する。$r(y):=y$（$y\in M$）とする。
  2. $d\in Y\setminus M$ に対し $N_d:=\{n\in\mathbb N:\exists y\in M,\ d\in G(\{y\},n)\}$ とおく。[L-0007](3) より $M=\bigcap_n G(M,n)$ なので、$d\notin G(M,n_0)$ となる $n_0$ がある。(1)(2) より $n\ge n_0$ と $y\in M$ で $G(\{y\},n)\subseteq G(M,n)\subseteq G(M,n_0)$。よって $N_d$ は有界である。
  3. $N_d\ne\emptyset$ なら $n(d):=\max N_d$ とし、$d\in G(\{y\},n(d))$ となる $y\in M$ を選んで $r(d):=y$ とする。$N_d=\emptyset$ なら $r(d):=y_0$。
  4. $Y\setminus M$ の点は孤立点なので、そこでの連続性は自明である。
  5. $x\in M$ での連続性：$W$ を $M$ の開集合で $x\in W$ とし、$W=\tilde W\cap M$（$\tilde W$ は $Y$ の開集合）と書く。$F:=M\setminus W$ は $Y$ の閉集合で $x\notin F$。[L-0007](3) より $x\notin\overline{G(F,N)}$ となる $N$ がある。$Q:=G(\{x\},N)\cap\tilde W\setminus\overline{G(F,N)}$ は $x$ の開近傍である。
  6. $z\in Q\cap M$ なら $r(z)=z\in\tilde W\cap M=W$。
  7. $d\in Q\setminus M$ なら、$d\in G(\{x\},N)$ より $N\in N_d$ なので $n(d)\ge N$。$y:=r(d)$ は $d\in G(\{y\},n(d))\subseteq G(\{y\},N)$ を満たす。$y\in F$ なら $G(\{y\},N)\subseteq G(F,N)$ となり $d\in Q$ に反する。よって $y\in W$。
  8. 以上より $r(Q)\subseteq W$。∎

### D-L3（CP 開近傍基の持ち上げ）
- 主張: $Y$ を位相空間、$M\subseteq Y$ を部分空間で $Y\setminus M$ の全点が $Y$ の孤立点、$r:Y\to M$ を $r|_M=\mathrm{id}$ の連続写像とする。$p\in M$ が $M$ で CP 開近傍基 $\mathcal V$ を持てば、$p$ は $Y$ で CP 開近傍基を持つ。
- 依存: なし
- 証明:
  1. $\mathcal U:=\{r^{-1}(V)\cap G: V\in\mathcal V,\ G\text{ は }Y\text{ の開集合で }V\subseteq G\}$ とおく。
  2. 各元は開である。$r|_M=\mathrm{id}$ と $V\subseteq G$ より $V\subseteq r^{-1}(V)\cap G$。特に各元は $p$ を含む。
  3. 基であること：$W$ を $p$ の $Y$ での開近傍とする。$V\in\mathcal V$ を $V\subseteq W\cap M$ ととり、$G:=W$ とすると、$r^{-1}(V)\cap W\in\mathcal U$ で、$W$ に含まれる。
  4. CP：$U_i=r^{-1}(V_i)\cap G_i$（$i\in I$）とし、$x\in\overline{\bigcup_iU_i}$ をとる（$I=\emptyset$ なら自明）。$x\notin M$ なら $x$ は孤立点なので $x\in\bigcup U_i$。
  5. $x\in M$ なら、$r$ の連続性と $r(\bigcup_iU_i)\subseteq\bigcup_iV_i$ より $x=r(x)\in\mathrm{cl}_M\bigcup_iV_i$。$\mathcal V$ は $M$ で CP なので、ある $j$ で $x\in\mathrm{cl}_MV_j$。
  6. $V_j\subseteq U_j$（2）より $x\in\mathrm{cl}_YV_j\subseteq\overline{U_j}$。よって $\overline{\bigcup U_i}=\bigcup\overline{U_i}$（逆向きの包含は常に成り立つ）。∎

### D-L4（具体例 $Z(M)$）
- 主張: $M$ を $M_3$ 空間とする。集合 $M\times(\mathbb N\cup\{\infty\})$ に、「$(x,n)$（$n\in\mathbb N$）は孤立点、$(x,\infty)$ の基本近傍は $U\times[m,\infty]$（$U$ は $x$ の開近傍、$m\in\mathbb N$、$[m,\infty]=\{n\in\mathbb N:n\ge m\}\cup\{\infty\}$）」という位相を入れた空間 $Z(M)$ は $M_3$ である。$M\times\{\infty\}$ は $M$ と同相な閉部分空間で、その外の点は全て孤立点である。
- 依存: [L-0007]（証明のステップ 1 の形の層化）
- 証明:
  1. 後半は定義から直接従う。$T_1$ 性：$(x,n)$ の補集合は、$(y,\infty)$ の近傍として $M\times[n+1,\infty]$ を含むので開。$(x,\infty)$ の補集合は、$y\ne x$ の $(y,\infty)$ の近傍として $(M\setminus\{x\})\times[0,\infty]$ を含むので開。
  2. $S$ を $M$ の層化で $k$ について増大するものとする（有限和に置き換えれば得られる）。$Z(M)$ の開集合 $W$ と $m\in\mathbb N$ に、$W_m:=\bigcup\{U\subseteq M\text{ 開}:U\times[m,\infty]\subseteq W\}$ とおく。$W_m$ は $m$ と $W$ について増大し、$\bigcup_mW_m=\{x:(x,\infty)\in W\}$。
  3. $S_Z(W,k):=\{(x,n)\in W:n\le k\}\cup\big(S(W_k,k)\times[k+1,\infty]\big)$。右辺の 2 つの部分はいずれも $W$ に含まれる。$(x,\infty)\in S_Z(W,k)$ なら $S(W_k,k)\times[k+1,\infty]$ がその近傍なので、$S_Z(W,k)$ は開。
  4. $\{(x,n)\in W:n\le k\}$ は、各 $(y,\infty)$ の近傍 $M\times[k+1,\infty]$ と交わらないので閉。また $F\subseteq M$ が閉なら $F\times[k+1,\infty]$ は閉。よって $\overline{S_Z(W,k)}\subseteq\{(x,n)\in W:n\le k\}\cup(\overline{S(W_k,k)}\times[k+1,\infty])\subseteq W$。
  5. $(x,n)\in W$（$n\in\mathbb N$）は $k\ge n$ で $S_Z(W,k)$ に入る。$(x,\infty)\in W$ なら $x\in S(W_m,j)$ となる $m,j$ があり、$k\ge\max(m,j)$ で $x\in S(W_k,k)$。よって $W=\bigcup_kS_Z(W,k)$ で、4 より閉包の和も $W$。
  6. $W\subseteq W'$ なら $W_k\subseteq W'_k$ なので $S_Z(W,k)\subseteq S_Z(W',k)$。∎

## 目標の証明（または反例）

反例はない。以下は部分結果である。

### D-T（境界による十分条件）
- 主張: $X$ を $M_3$、$O$ を開、$p\in\partial O$ とする。部分空間 $\partial O$ で $p$ が CP 開近傍基 $\mathcal V$ を持てば、$(O,p)$ で (P) が成り立つ。
- 依存: [D-L1], [D-L2], [D-L3], [L-0002], [L-0005]
- 証明:
  1. [D-L1] の $D$ をとり、$Y:=D\cup\partial O=\overline D$、$M:=\partial O$ とおく。$Y$ は $X$ の閉部分空間で、$M_3$ [L-0005]。$M$ は $Y$ の閉集合で $p$ を含み、$Y\setminus M=D$ の点は $Y$ の孤立点である。
  2. [D-L2] のレトラクションと [D-L3] より、$p$ は $Y$ で CP 開近傍基 $\mathcal U$ を持つ。
  3. $\mathcal B:=\{\overline U:U\in\mathcal U\}$ とする（$Y$ は閉なので、閉包は $X$ でとっても $Y$ でとっても同じ）。
  4. CP：任意の部分族で $\overline{\bigcup\overline{U_i}}=\overline{\bigcup U_i}=\bigcup\overline{U_i}$。
  5. 局所ネットワーク：$p$ の開近傍 $W$ に対し、正則性 [L-0002] で開集合 $V$ を $p\in V\subseteq\overline V\subseteq W$ ととる。$U\in\mathcal U$ を $U\subseteq V\cap Y$ ととると、$p\in\overline U\subseteq W$。
  6. $B=\overline{B\cap O}$：$B=\overline U$ とする。$D$ は $Y$ で稠密、$U$ は $Y$ で開なので $U\subseteq\overline{U\cap D}$。$U\cap D\subseteq B\cap O$ より $B=\overline U\subseteq\overline{B\cap O}\subseteq B$。∎

D-T の仮定が成り立つ場合の例（いずれも $M:=\partial O$ について）：
- $M$ が $p$ で第一可算（減少する可算開近傍基は CP。部分族の和は最小添字の元になる）。
- $M$ が $M_1$（[L-0281](1) より全点が単一 CP 開近傍基を持つ。$M$ は [L-0005] より $M_3$）。
- $M$ が $\sigma$-離散（[L-0266](1) を $M$ に使うと $M$ は $M_1$）。可算の場合もこれに含まれる（[L-0021]）。
- $M$ が $F_\sigma$-距離化可能（$M$ が非 $M_1$ なら [L-0265](3) に反する。閉部分空間も $F_\sigma$-距離化可能だから）。

### D-C1（反例が満たすべき条件）
- 主張: $X$ が $M_3$ で $(O,p)$ の (P) が壊れるなら、$\partial O$ は非 $M_1$ の $M_3$ 空間であり、$p$ は $\partial O$ で CP 開近傍基を持たない。さらに $p\in R_{\partial O}(\partial O)$ であり、$p$ の $\partial O$ での任意の開近傍 $W$ について $W\cap\mathrm{cl}_{\partial O}K_H(\partial O)$ は $F_\sigma$-距離化可能でない。
- 依存: [D-T], [L-0005], [L-0184], [L-0265], [L-0281]
- 証明:
  1. [D-T] の対偶より、$p$ は $M:=\partial O$ で CP 開近傍基を持たない。すなわち $p\notin C_{\mathrm{CP}}(M)$。
  2. $M$ は $M_3$ [L-0005]。$M$ が $M_1$ なら [L-0281](1) より $C_{\mathrm{CP}}(M)=M$ となり 1 に反する。
  3. [L-0184](1) より $M\setminus C_{\mathrm{CP}}(M)\subseteq\mathrm{cl}_MK_H(M)$ で、[L-0281](2) より右辺は $R_M(M)$。
  4. 最後の主張は [L-0265](3) を $M$ に使う。∎

**帰結**：「(P) を持たない $M_3$ 空間がある」⇒「非 $M_1$ の $M_3$ 空間がある」。未読の文献（Mizokami の定理）は使っていない。また全ての閉疎部分空間が $M_1$ である $M_3$ 空間は、全ての $(O,p)$ で (P) を持つ。

### D-C2（$M_1$ 空間への孤立点の追加）と具体例
- 主張: $Y$ が $M_3$、$M$ が閉、$Y\setminus M$ の点が全て孤立点で、$M$ が $M_1$ ならば、$Y$ は $M_1$。特に $Z(C_k(\mathbb P,\mathbb R))$（$\mathbb P=\mathbb N^{\mathbb N}$）は $M_1$。
- 依存: [D-L2], [D-L3], [D-L4], [L-0006], [L-0151], [L-0269], [L-0281]
- 証明:
  1. $M=\emptyset$ なら $Y$ は離散で、$M_1$。以下 $M\ne\emptyset$。
  2. $Y\setminus M$ の点 $d$ は CP 開近傍基 $\{\{d\}\}$ を持つ。$x\in M$ は、$M$ で CP 開近傍基を持つ（[L-0281](1)）ので、[D-L2] と [D-L3] より $Y$ でも持つ。
  3. [L-0151](1) より $Y$ は $M_1$。
  4. $C_k(\mathbb P,\mathbb R)$ は $M_1$ [L-0269] なので $M_3$ [L-0006]。[D-L4] と 1–3 より $Z(C_k(\mathbb P,\mathbb R))$ は $M_1$。∎

（[L-0126] は周囲が $M_2$ の場合の同値を与えている。D-C2 は周囲が $M_3$ の場合で、(P) については何も述べない。）

### 調べた具体空間の一覧
| 空間 | (P) の状況 | 根拠 |
|---|---|---|
| $Z(M)$、$M$ は $M_1$（例 $M=C_k(\mathbb P,\mathbb R)$） | $M_1$ 空間。(P) は、$p$ が $\partial O$ で CP 開近傍基を持つ場合に D-T から従う。全ての $(O,p)$ で成り立つかは示せていない | D-C2、D-T |
| $Z(M)$、$M$ は任意の $M_3$、$p=(x,\infty)$ で $O$ が $\{x\}\times\mathbb N$ の無限個の点を含む | (P) が成り立つ | 下の 1 行 |

2 行目の理由：$T_W:=W\cap O\cap(\{x\}\times\mathbb N)$ とし、$\mathcal B:=\{T_W\cup\{p\}:W\text{ は }p\text{ の開近傍}\}$ とする。$(\{x\}\times\mathbb N)\cup\{p\}$ の $p$ を含む部分集合は全て $Z(M)$ の閉集合なので、$\mathcal B$ は CP で閉。$W\cap O$ は $\{x\}\times\mathbb N$ の点を無限個含むので（$W$ はある $m$ 以上の $(x,n)$ を全て含む）、$T_W$ は無限で $p\in\overline{T_W}$。$T_W\cup\{p\}\subseteq W$ であり、$T_W\subseteq O$ より $B=\overline{B\cap O}$。$M$ が何であっても成り立つ。

同じ理由は一般の空間でも使える：$D\subseteq O$ で $\overline D=D\cup\{p\}$、$D$ が離散なら、$\{(W\cap D)\cup\{p\}\}$ が (P) の族になる。

## 行き詰まった箇所

1. **(P) を持たない例はない。** D-C1 より、例には「非 $M_1$ の $M_3$ 空間（$\partial O$）」が必要である。そのような空間の存在は分かっていない。
2. **D-T の仮定は十分条件で、必要とは示していない。** $\partial O$ の点 $p$ が CP 開近傍基を持たない場合に (P) が壊れるかは分からない。次の問いが残る。
   > (Q) $M$ を $M_3$ 空間、$p\in M$ が $M$ で CP 開近傍基を持たないとする。$M$ を閉部分空間とし、他の点が全て孤立点である $M_3$ 空間 $Y$ で、$(Y\setminus M,p)$ の (P) が壊れるものがあるか。
   
   $Y=Z(M)$ で $O=M\times\mathbb N$ をとる場合は、上の表の 2 行目より (P) が成り立つので、この $Y$ と $O$ の組は例にならない。
3. 「$M_1$ 空間は必ず (P) を持つか」は未解決のまま（$M_1$ 空間の $\partial O$ が $M_1$ かどうかは分からない）。

## 探索の記録
- 離散な $D\subseteq O$ を、互いに素な開集合の極大族で作る方法：$p\in\overline D$ は出るが、$D$ の他の極限点を制御できなかった。[L-0170] に置き換えて解決した（D-L1）。
- 一般の $\overline O$ で直接レトラクション $\overline O\to\partial O$ を作る方法：$\overline O\setminus\partial O$ が孤立点でないと、D-L3 のステップ 4 が使えない。$D\cup\partial O$ に縮めて回避した。
- $\{\overline{U\cap O}\}$（$U$ は CP 開近傍基）：境界上の点 $x$ で、$x\in\overline{U_j}$ から $x\in\overline{U_j\cap O}$ が出ず、CP 性が示せなかった（[X-0079] の型）。$Z(M)$（$M$ は $M_1$）で全ての $(O,p)$ の (P) を示す試みも同じ箇所で止まった。

## 形式化メモ
- D-L2、D-L3、D-T は短い。使うのは [L-0007] の $G$、部分空間位相、連続写像の閉包の像（Mathlib: `image_closure_subset_closure_image`）、`mem_closure_iff`。CP 族は自前定義を使う。
- D-L1 は [L-0170]（Lean は未着手）の形式化が先に必要。(μ2) には [L-0013] の単調性だけを使う。
- D-L4 の台集合は `M × ℕ∞` に独自の位相を入れるか、`M × Option ℕ` で定義する。
- D-C1、D-C2 は [L-0281]、[L-0265] などの未形式化の長い依存を持つ。形式化の優先は D-L2、D-L3、D-T がよい。
