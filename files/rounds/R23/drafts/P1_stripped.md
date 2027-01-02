# 草稿 R23-P1
## 結果の分類
部分結果

目標の主張 T は、証明も反証もできなかった（真偽は不明）。得たのは、T の言い換え (D-L1)、反例があるとすれば満たす性質 (D-L2)、そして主定理の側の還元 (D-L3〜D-L5) である。D-L3〜D-L5 は T を前進させるものではなく、ブリーフィングの「主定理への接続」の問いへの部分回答である。

## 目標（明示形）と SPEC との関係
記号：$A_H, K_H$ は [L-0188] の定義。部分集合には部分空間位相を入れる。空間は `Type 0` のもの（SPEC §10）。
- $\mathfrak C_0$：clopen 集合からなる開基を持つ $M_3$ 空間の全体。
- $\mathfrak S$：ある距離空間 $Z$（clopen 開基を持つもの）への連続単射を持つ $M_3$ 空間の全体。
- **T**：$\forall X\in\mathfrak C_0$, $X$ は $M_1$。
- **P**：SPEC §1 の肯定命題。P ⇒ T は定義から出る。T ⇒ P は示せなかった（真偽は不明）。
- **P_𝔖**：$\forall X\in\mathfrak S$, $X$ は $M_1$。D-L4 で P と P_𝔖 が同値であることを示す。

$\mathfrak C_0$ と $\mathfrak S$ の包含関係は、どちら向きも示せなかった。

## 概略（5〜10行）
1. $\mathfrak C_0$ は部分空間で閉じる。そのため [L-0285](1) から、T は「空でない $X\in\mathfrak C_0$ は $A_H(X)\neq\emptyset$」と同値になる（方向の指示の「読み」は正しい）。
2. この条件を破る $X$ は、空でないどの開部分空間も第一類である（[L-0236](1)）。
3. 任意の $M_3$ 空間 $X$ は、距離化可能な粗い位相を持つ。零次元距離空間からの完全写像を引き戻すと、$X$ は $F\in\mathfrak S$ の既約完全像になる。
4. $F$ は全分離（異なる 2 点を clopen 集合で分けられる）だが、clopen 開基を持つことは示せなかった。
5. したがって P ⇔ P_𝔖 である。T から P を出すのに足りない主張を (Q) として書き出す。

## 補題と証明

### D-L1
- 主張: T は次の命題と同値である。「空でない全ての $X\in\mathfrak C_0$ で $A_H(X)\neq\emptyset$」。
- 依存: [L-0005], [L-0281], [L-0285]
- 証明:
 1. $\mathfrak C_0$ は部分空間で閉じる。$M_3$ 性は [L-0005] による。$\mathcal B$ が $X$ の clopen 開基なら、$\{B\cap Y:B\in\mathcal B\}$ は $Y$ の clopen 開基である。
 2. (⇒) 空でない $X\in\mathfrak C_0$ は T より $M_1$ である。[L-0281](1) より $A_H(X)=X\neq\emptyset$。
 3. (⇐) $X\in\mathfrak C_0$ が $M_1$ でないとする。[L-0281](1) より $s\in K_H(X)$ がある。[L-0285](1) より、閉集合 $C\ni s$ で $A_H(C)=\emptyset$ となるものがある。1 より $C\in\mathfrak C_0$ で $C\neq\emptyset$ なので、仮定に反する。∎

### D-L2
- 主張: T が偽なら、空でない $C\in\mathfrak C_0$ で次を満たすものがある。(a) $A_H(C)=\emptyset$。(b) $C$ の空でない全ての開部分空間 $U$ は第一類である。(c) $C$ は孤立点を持たず、どの点も可算な近傍基を持たない。
- 依存: [D-L1], [L-0188], [L-0236]
- 証明:
 1. D-L1 の否定から、(a) を満たす空でない $C\in\mathfrak C_0$ がある。
 2. (b)：$U$ は $M_3$ 空間（[L-0005]）で、[L-0188](3) より $A_H(U)=A_H(C)\cap U=\emptyset$。[L-0236](1) より $U$ は第一類である。
 3. (c)：$a$ が可算な近傍基を持つとする。減少する開近傍基 $O_0\supseteq O_1\supseteq\cdots$ がとれる。族 $\{O_n\}$ は CP である。実際、無限部分族の和は、その最小添字の元に等しい（添字集合を $J$ とすると $\bigcup_{n\in J}O_n=O_{\min J}$）。有限部分族と空族では自明である。各 $O_n$ は $a$ を含み、$\{O_n\}$ は近傍基なので $a\in A_H(C)$ となり、(a) に反する。孤立点は可算な近傍基を持つ。∎

### D-L3
- 主張: 任意の $M_3$ 空間 $X$ に対し、$F\in\mathfrak S$ と既約な完全写像（連続・閉・全射で、各ファイバーがコンパクト）$\pi:F\to X$ がある。
- 依存: [L-0005], [L-0013], [L-0024], [L-0025], [L-0035]
- 証明: $X=\emptyset$ なら $F=\emptyset$ でよい。以下 $X\neq\emptyset$ とする。

**（段階 A：$X$ から距離空間への連続単射）**
 1. [L-0035] の $\sigma$-離散閉ネットワーク $\bigcup_{r\in\mathbb N}\mathcal N_r$ をとる。
 2. [L-0024] より、各 $r$ で離散開族 $\{U_N:N\in\mathcal N_r\}$（$N\subseteq U_N$）がある。
 3. [L-0013] より $X$ は完全正規である。よって各 $N\in\mathcal N_r$ に、連続関数 $f_N:X\to[0,1]$ で $f_N^{-1}(1)=N$、かつ $U_N$ の外で $0$ となるものがある [標準: 完全正規空間では閉集合は零集合（Vedenisov）]。
 4. $J_r$ を、$\mathcal N_r$ を足の添字とする距離的ハリネズミとする。点は中心 $0$ と $(N,t)$（$t\in(0,1]$）。距離は、同じ足なら $|t-t'|$、異なる足なら $t+t'$、中心と $(N,t)$ の間は $t$ である。
 5. $h_r:X\to J_r$ を、$x\in U_N$ かつ $f_N(x)>0$ なら $h_r(x)=(N,f_N(x))$、それ以外は $0$ と定める。各点は、高々 1 つの $U_N$ と交わる近傍を持つ。その近傍上で $h_r$ は、$f_N$ を足に沿わせたもの（該当する $N$ がなければ定値 $0$）なので、連続である。
 6. $h:=(h_r)_r:X\to H:=\prod_rJ_r$ は連続で、$H$ は距離化可能である。
 7. $h$ は単射である。$x\neq y$ とする。開集合 $X\setminus\{y\}$ に対し、$x\in N\subseteq X\setminus\{y\}$ となる $N\in\mathcal N_r$ がある。このとき $h_r(x)=(N,1)$。$h_r(y)=(N,1)$ なら $f_N(y)=1$、すなわち $y\in N$ となり矛盾する。
 8. $M:=h(X)$ に $H$ の部分距離を入れる。$h:X\to M$ は連続全単射である（同相とは限らない）。

**（段階 B：零次元距離空間からの完全写像。森田の定理 [標準] を自己完結に書いたもの）**
 9. 各 $n\in\mathbb N$ で、直径 $\le 2^{-n}$ の集合からなる $M$ の局所有限閉被覆 $\{F_{n,\lambda}:\lambda\in\Lambda_n\}$ をとる。距離空間はパラコンパクトなので、半径 $2^{-n-2}$ の開球による被覆の局所有限開細分をとり、その閉包をとればよい [標準: Stone の定理]。
 10. $Z:=\{\lambda\in\prod_n\Lambda_n:\bigcap_nF_{n,\lambda_n}\neq\emptyset\}$（$\Lambda_n$ は離散、積位相の部分空間）とする。$Z$ は距離化可能で、筒集合 $[s]=\{\lambda\in Z:\lambda|_k=s\}$（$s\in\prod_{n<k}\Lambda_n$）が clopen 開基になる。
 11. $g(\lambda)$ を $\bigcap_nF_{n,\lambda_n}$ の唯一の点とする（直径が $0$ に収束するので唯一）。各 $F_n$ 族は被覆なので、$g:Z\to M$ は全射である。$\lambda'|_{n+1}=\lambda|_{n+1}$ なら $d(g\lambda',g\lambda)\le 2^{-n}$ なので、連続である。
 12. ファイバー：$\Lambda_n(m):=\{\lambda\in\Lambda_n:m\in F_{n,\lambda}\}$ は有限で、空でない。$g^{-1}(m)=\prod_n\Lambda_n(m)$ はコンパクトである。
 13. 閉性：$A\subseteq Z$ を閉集合、$m\in\operatorname{cl}g(A)$ とする。$a^k\in A$ を $g(a^k)\to m$ となるようにとる。局所有限な閉族なので、各 $n$ に $m$ の近傍 $N_n$ で、交わる $F_{n,\lambda}$ がすべて $m$ を含むものがある。大きい $k$ では $g(a^k)\in N_n\cap F_{n,a^k_n}$ なので、$a^k_n\in\Lambda_n(m)$（有限集合）。対角線論法により、部分列で各座標がいずれ一定値 $\sigma_n\in\Lambda_n(m)$ になる。$m\in\bigcap_nF_{n,\sigma_n}$ より $\sigma\in Z$、$g(\sigma)=m$。部分列は $\sigma$ に収束するので $\sigma\in A$。よって $m\in g(A)$。

**（段階 C：$X\times Z$ は $M_3$）**
 14. $X\times Z$ は $T_1$ である。$S_X$ を $X$ の層化とする。開集合 $W\subseteq X\times Z$ と、空でない筒 $[s]$ に対し、$W_s$ を $O\times[s]\subseteq W$ となる開集合 $O\subseteq X$ 全ての和とする。このとき $W=\bigcup_sW_s\times[s]$ である。
 15. $k,j\in\mathbb N$ に対し $S(W,k,j):=\bigcup_{|s|=k,\,[s]\neq\emptyset}S_X(W_s,j)\times[s]$ とおく。
 16. 長さ $k$ の空でない筒は $Z$ の開分割なので、$\operatorname{cl}S(W,k,j)=\bigcup_{|s|=k}\operatorname{cl}S_X(W_s,j)\times[s]\subseteq W$。
 17. $(x,z)\in W$ なら、ある $k$ と開 $O$ で $(x,z)\in O\times[z|_k]\subseteq W$。よって $x\in W_{z|_k}$ で、ある $j$ で $x\in S_X(W_{z|_k},j)$。したがって $W=\bigcup_{k,j}S(W,k,j)$。
 18. $W\subseteq W'$ なら $W_s\subseteq W'_s$ なので、$S(W,k,j)\subseteq S(W',k,j)$。$(k,j)$ を $\mathbb N$ で番号づければ、SPEC §2.6 の層化になる。

**（段階 D：引き戻し）**
 19. $Y:=\{(x,z)\in X\times Z:h(x)=g(z)\}$ とする。$M$ はハウスドルフなので $Y$ は閉で、[L-0005] より $M_3$ である。
 20. 第 2 射影 $Y\to Z$ は単射である。$h(x)=g(z)=h(x')$ なら、7 より $x=x'$。よって $Y\in\mathfrak S$。
 21. 第 1 射影 $p:Y\to X$ は、11 の全射性から全射である。ファイバー $\{x\}\times g^{-1}(h(x))$ はコンパクトである。
 22. $p$ は閉写像である。$A\subseteq Y$ を閉集合、$x\notin p(A)$ とし、$K:=g^{-1}(h(x))$ とする。各 $z\in K$ に、開近傍の箱 $U_z\times V_z$ で $A$ と交わらないものがある。$K$ の有限部分被覆 $V_{z_1},\dots,V_{z_q}$ をとり（$K\neq\emptyset$ なので $q\ge1$）、$V:=\bigcup V_{z_i}$、$U:=\bigcap U_{z_i}$ とする。$g$ は閉なので、$G:=M\setminus g(Z\setminus V)$ は $h(x)$ の開近傍で、$g^{-1}(G)\subseteq V$。$U':=U\cap h^{-1}(G)$ は $x$ の近傍である。$(x',z')\in Y$ で $x'\in U'$ なら $z'\in V$ なので、ある $i$ で $(x',z')\in U_{z_i}\times V_{z_i}$。よって $(x',z')\notin A$。

**（段階 E：既約化）**
 23. $\mathfrak F:=\{E\subseteq Y:E\text{ は閉},\ p(E)=X\}\ni Y$ とする。空でない鎖 $\{E_\alpha\}$ と $x\in X$ に対し、$E_\alpha\cap p^{-1}(x)$ はコンパクト集合の空でない閉部分集合の鎖なので、交わりは空でない。よって $\bigcap E_\alpha\in\mathfrak F$。
 24. Zorn の補題より極小元 $F$ がある。$F$ は $M_3$（[L-0005]）で、20 の単射を制限できるので $F\in\mathfrak S$。$\pi:=p|_F$ は完全全射である。$F$ の真の閉部分集合は $Y$ でも閉なので、極小性より $X$ 全体には写らない。よって $\pi$ は既約である。∎

### D-L4
- 主張: P と P_𝔖 は同値である。
- 依存: [D-L3], [L-0160]
- 証明:
 1. (⇒) $\mathfrak S$ の元は $M_3$ 空間なので、明らかに P から出る（定義による）。
 2. (⇐) $X$ を $M_3$ 空間とし、D-L3 の $\pi:F\to X$ をとる。P_𝔖 より $F$ は $M_1$ である。[L-0160](1) より $X$ は $M_1$ である。∎

### D-L5
- 主張: P は次の命題と同値である。「空でない全ての $Y\in\mathfrak S$ で $A_H(Y)\neq\emptyset$」。さらに P が偽なら、空でない $C\in\mathfrak S$ で、$A_H(C)=\emptyset$、かつ空でない全ての開部分空間が第一類であるものがある。
- 依存: [D-L4], [L-0005], [L-0188], [L-0236], [L-0281], [L-0285]
- 証明:
 1. (⇒) [L-0281](1) より、P の下では $A_H(Y)=Y\neq\emptyset$。
 2. (⇐) P が偽なら、D-L4 より $M_1$ でない $Y\in\mathfrak S$ がある。[L-0281](1) と [L-0285](1) より、空でない閉集合 $C\subseteq Y$ で $A_H(C)=\emptyset$ となるものがある。
 3. $\mathfrak S$ は部分空間で閉じる（[L-0005] と単射の制限）ので $C\in\mathfrak S$ である。これは右辺の命題に反する。
 4. 第一類性は、D-L2 の手順 2 と同じく [L-0188](3) と [L-0236](1) による。∎

### 注意（T から P への接続で足りないもの）
次の **(Q)** は示せなかった（真偽は不明）。
> (Q) 任意の $F\in\mathfrak S$ は、ある $W\in\mathfrak C_0$ の完全像である。

(Q) と T が両方成り立てば P が出る。D-L3 の段階 E の議論（23、24）を $W\to F$ に使い、閉集合 $W'\subseteq W$ への制限を既約にする。$W'\in\mathfrak C_0$ なので T より $M_1$ である。[L-0160](1) より $F$ は $M_1$ であり、D-L4 より P が出る。

## 目標の証明（または反例）
T の証明も反例も得られなかった。得られた範囲は D-L1、D-L2（T について）と、D-L3〜D-L5（P について）である。

ブリーフィングの小問への回答は次のとおり。
- 「任意の $M_3$ 空間は clopen 開基つき $M_3$ 空間の既約完全像か」：示せなかった。全分離で、零次元距離化可能な粗い位相を持つ $M_3$ 空間の既約完全像であることは示した（D-L3）。
- 「clopen 開基と σ-CP 準基から正則閉 σ-CP 準基が得られるか」：一般には示せなかった。ただし、与えられた準基の各元を $\operatorname{cl}\operatorname{int}$ に置き換えるだけの操作は、距離空間でも CP 性を保つとは限らない。例は次のとおり。$2^\omega$ で $z=000\cdots$、$I_k=[0^k1]$、$B_k=\{z\}\cup I_k$ とする。閉族 $\{B_k\}$ は CP である（$z$ 以外の点は、高々 1 つの $I_k$ と交わる近傍を持ち、$z$ は全ての $B_k$ に属する）。一方 $\operatorname{cl}\operatorname{int}B_k=I_k$ で、$z\in\operatorname{cl}\bigcup I_k\setminus\bigcup I_k$。$\{B_k\}$ はどの σ-CP 閉準基にも 1 層として追加できる。この例は、別の準基を選ぶ方法を否定しない。

## 行き詰まった箇所（あれば）
**T 本体。** 必要だが示せなかった主張は次のとおり。
> 空でない $X\in\mathfrak C_0$ は、$A_H(X)$ の点を持つ。

反例があるなら、D-L2 より、どこでも第一類で、どの点も可算近傍基を持たない空間である。

- clopen 開基があると、clopen 集合で切っても CP 性は保たれる（$\operatorname{cl}(A\cap E)=\operatorname{cl}A\cap E$）。
- しかしこれは、与えられた CP 開族を扱う道具である。点 $p$ に集まる CP 開族を最初に作る手段にはならなかった。
- 閉 σ-CP 準基の元 $B$（$p\in\operatorname{int}B\subseteq B\subseteq O$）から開集合を作るには、次のようにする。$B$ と交わる σ-離散な点集合 $D$ の各点 $a$ に、小さな開集合 $H^B_a$ を付けて和をとる。
- このとき同じ $a$ が非可算個の $B$ に属しうる。$\{H^B_a\}_B$ が $a$ で CP になるようにするには、$a$ 自身の CP 族が必要になる。これは [L-0254] の仮定（$D\subseteq A_H(X)$）の形に戻る。
- $H^B_a$ を $B$ によらず 1 つに固定すると、$B\subseteq O$ のとき和が $O$ に入ることを保証できなかった。

**P への接続。** (Q) が必要である。D-L3 の $Y\subseteq X\times Z$ の点 $(x,z)$ で clopen 近傍基を作るには、$X$ の開集合の内側に clopen を入れる必要がある。$Z$ の筒集合は $Z$ の座標しか切らないので、$x$ で $X$ の位相が $M$ の位相より細かいところでは使えない。

## 探索の記録（短く）
- 非第一類なら $A_H\neq\emptyset$（σ-離散ネットワークの境界を除く議論）を考えたが、[L-0236](1) に既にあった。
- $D\subseteq A_H$ から CP 族を復元する議論を再導出したが、[L-0254](1) に既にあった。
- $H_a$ を点ごとに 1 つ固定して $B\mapsto\bigcup_{a\in D\cap B}H_a$ とする方法は、$O$ に含まれることが保証できず捨てた。
- (Q) に絶対（Gleason 被覆）を使う方法は不適である。$[0,1]$ の絶対は無限の極端不連結コンパクト空間で、距離化できない [標準]。一方、コンパクト $M_3$ 空間は距離化可能（[L-0157](1)）なので、$M_3$ でない。
- 関数空間 $C(\cdot,\{0,1\})$ 型は、[X-0021]・[X-0032] により候補にしなかった。

## 形式化メモ
- D-L3 の段階 C（$X\times Z$ の層化、$Z$ は離散空間の可算積の部分空間）は短く、単独で形式化しやすい。
- 段階 B は `PiNat` 型の距離と、局所有限閉被覆を使う。パラコンパクト性には `ParacompactSpace` がある（宣言の詳細は未確認）。
- 段階 E は `zorn_subset` 型の議論とコンパクト性の有限交叉性を使う（宣言名は未確認）。
- 段階 A のハリネズミ空間が Mathlib にあるかは未確認である。代わりに $\ell^1(\mathcal N_r)$ へ $(f_N(x))_N$ で写してもよい。各点で非零成分は高々 1 個である。
- D-L1、D-L4、D-L5 は、引用する補題が形式化されれば短い。
