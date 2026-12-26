# 草稿 R25-P4

## 結果の分類
部分結果（標的の「可分への帰着」は、証明も反証もしていない。濃度や稠密度の上界を付けた弱い形も示していない）

## 目標（明示形）と SPEC との関係

位相空間は `Type 0` に固定する（SPEC §10）。

- **(T)**：$M_3$ で $M_1$ でない空間が存在するならば、可分な $M_3$ 空間で $M_1$ でないものが存在する。
- 対偶：可分な $M_3$ 空間がすべて $M_1$ ならば、すべての $M_3$ 空間は $M_1$。
- SPEC との関係：(T) は肯定命題 (P) も否定命題 (¬P) も決めない途中の補題で、(P) の量化範囲を可分空間に縮めるものである。
- **(T_c)**（弱い形）：「可分」を「稠密度が $\mathfrak c$ 以下」に替えたもの。

本草稿で得たものは次の3つで、どれも (T)、(T_c) の証明ではない。

1. 初等部分モデル $M$ の空間 $X_M$ は $M_3$ になる（D-L1）。
2. $M_1$ 性は $X$ から $X_M$ へ下りる（D-L2）。(T_c) に要るのは逆向き（上り）である。
3. 無条件の部分的帰着：$A_H(X)$ の可算部分集合の閉包が $A_H(X)$ からはみ出す $M_3$ 空間があれば、可分な非 $M_1$ の $M_3$ 空間がある（[L-0254](1) から直ちに出る）。

## 概略

1. 「小さい空間」の候補として、閉部分空間ではなく $X_M$（点は $X\cap M$、開基は $\{U\cap M: U\in\tau\cap M\}$）を調べる。
2. $X_M$ では、層化写像も閉包保存族も下りてくる。重みは $|M|$ 以下になる。
3. 可算な $M$ では $X_M$ は可算なので [L-0021] により常に $M_1$ である。したがって、非 $M_1$ 性は可算モデルには反映しない。
4. $|M|=\mathfrak c$ で可算列について閉じた $M$ の場合、「$X_M$ が $M_1$ なら $X$ も $M_1$」が示せれば (T_c) が出る。これは示していない。
5. 閉部分空間の側では、$A_H(X)$ の点が稠密にあるときに限り、[L-0254](1) で証拠の族を $X$ へ持ち上げられる。

## 補題と証明

**設定の記法**（各補題の主張に含める）。$(X,\tau)$ を位相空間、$\theta$ を十分大きい正則基数、$M\prec H(\theta)$ を $X,\tau\in M$ である初等部分モデルとする。$\mathcal B_M:=\{U\cap M: U\in\tau\cap M\}$ とおく。初等性より $X\in\tau\cap M$ で、$\tau\cap M$ は有限交叉で閉じるので、$\mathcal B_M$ は集合 $X\cap M$ 上のある位相の開基になる。この位相空間を $X_M$ と書き、その閉包を $\mathrm{cl}_M$ と書く。$X_M$ の位相は、部分空間位相より粗いことがある。この構成は [文献: Junqueira–Tall 1998, "The topology of elementary submodels"][要確認] のもので、以下の証明はその文献の結果を使わない。

### D-L1
- 主張: $(X,\tau)$ を $M_3$ 空間（$T_1$ で層化写像 $S$ を持つ）とし、$M\prec H(\theta)$ は $X,\tau,S\in M$ を満たすとする。このとき $X_M$（点は $X\cap M$、開基は $\{U\cap M:U\in\tau\cap M\}$）は $M_3$ 空間で、重みは $|M|$ 以下である。
- 近い台帳 ID: [L-0005]（部分空間への遺伝）。$X_M$ は一般に部分空間ではないので、新規。
- 依存: [標準: 初等部分モデルの初等性]
- 証明:
  1. 重み：$|\mathcal B_M|\le|M|$。
  2. $T_1$：$x\ne y\in X\cap M$ なら $X\setminus\{y\}\in\tau\cap M$ で、$x$ を含み $y$ を含まない。
  3. $X_M$ の開集合 $V$ と $n\in\mathbb N$ に対し、$S_M(V)(n):=\bigcup\{S(U)(n)\cap M : U\in\tau\cap M,\ U\cap M\subseteq V\}$ と定める。$S,U,n\in M$ より $S(U)(n)\in\tau\cap M$ なので、$S_M(V)(n)$ は $X_M$ の開集合である。
  4. 単調性：$V\subseteq V'$ なら添字の範囲が広がるので、$S_M(V)(n)\subseteq S_M(V')(n)$。
  5. $V\subseteq\bigcup_n S_M(V)(n)$：$x\in V$ なら、$x\in U\cap M\subseteq V$ となる $U\in\tau\cap M$ がある。$U=\bigcup_nS(U)(n)$ なので、ある $n$ で $x\in S(U)(n)$。
  6. $\mathrm{cl}_M S_M(V)(n)\subseteq V$：$x\in (X\cap M)\setminus V$ とする。$Z:=X\setminus\{x\}$ と $O:=X\setminus\mathrm{cl}_X S(Z)(n)$ は $\tau\cap M$ に属する。$\mathrm{cl}_XS(Z)(n)\subseteq Z$ なので $x\in O$ である。$U\in\tau\cap M$ が $U\cap M\subseteq V$ を満たすなら、$x\in M$ かつ $x\notin V$ より $x\notin U$ である。よって $U\subseteq Z$ で、$S(U)(n)\subseteq S(Z)(n)$ となり、これは $O$ と交わらない。したがって $O\cap M$ は $x$ の近傍で、$S_M(V)(n)$ と交わらない。
  7. 3 より各 $S_M(V)(n)\subseteq\mathrm{cl}_MS_M(V)(n)$、6 より右辺は $V$ に含まれる。5 と合わせて $V=\bigcup_nS_M(V)(n)=\bigcup_n\mathrm{cl}_MS_M(V)(n)$。4 と合わせて $S_M$ は層化写像である。∎

### D-L2
- 主張: $(X,\tau)$ を位相空間、$M\prec H(\theta)$ を $X,\tau\in M$ である初等部分モデルとし、$X_M$ を上の通りとする（閉包 $\mathrm{cl}_M$）。
  (1) $A\subseteq X$、$A\in M$ なら $\mathrm{cl}_M(A\cap M)=\mathrm{cl}_X(A)\cap M$。
  (2) $\mathcal A\in M$ が $X$ の閉包保存族なら、$\{A\cap M: A\in\mathcal A\cap M\}$ は $X_M$ の閉包保存族である。
  (3) $(X,\tau)$ がさらに $M_3$ で、層化写像 $S\in M$ をとれ、$X$ が $M_1$ なら、$X_M$ は $M_1$ である。
  (4) $(X,\tau)$、$M$ が (1) の条件を満たし、$p\in A_H(X)\cap M$（$A_H$ は [L-0188] の定義）なら、$p\in A_H(X_M)$。
- 近い台帳 ID: [L-0188]（内点を持つ部分空間との $A_H$ の一致）。$X_M$ についての主張は台帳になく、新規。
- 依存: [D-L1]、[L-0188]（$A_H$ の定義のみ）、[標準: 初等性]
- 証明:
  1. (1) $\supseteq$：$x\in\mathrm{cl}_X(A)\cap M$、$U\in\tau\cap M$、$x\in U$ とする。$U\cap A$ は $M$ に属する空でない集合なので、初等性より $U\cap A\cap M\ne\emptyset$。
  2. (1) $\subseteq$：$x\in X\cap M$ が $x\notin\mathrm{cl}_XA$ を満たすなら、$X\setminus\mathrm{cl}_XA\in\tau\cap M$ の跡は $x$ の $X_M$ での近傍で、$A\cap M$ と交わらない。
  3. (2) $\mathcal S\subseteq\mathcal A\cap M$ を任意の部分族とし（$\mathcal S\in M$ は仮定しない）、$x\in\mathrm{cl}_M\bigcup_{A\in\mathcal S}(A\cap M)$ とする。$\mathcal F:=\{A\in\mathcal A: x\notin\mathrm{cl}_XA\}$ は $\mathcal A,x,\tau$ から定まるので $M$ に属する。閉包保存性より $x\notin\mathrm{cl}_X\bigcup\mathcal F$ である。よって $O:=X\setminus\mathrm{cl}_X\bigcup\mathcal F$ は $x$ を含み、$\tau\cap M$ に属する。$O\cap M$ はある $A\cap M$（$A\in\mathcal S$）と交わるので、$A\notin\mathcal F$、すなわち $x\in\mathrm{cl}_XA$。$A\in M$ なので、(1) より $x\in\mathrm{cl}_M(A\cap M)$。逆向きの包含は常に成り立つ。
  4. (3) 初等性より、$X$ の開基の列 $(\mathcal B_n)_{n\in\mathbb N}$（各 $\mathcal B_n$ は閉包保存）を $M$ の元としてとれる。(2) より各 $\{B\cap M:B\in\mathcal B_n\cap M\}$ は閉包保存で、その元は $X_M$ の開集合である。$x\in U\cap M$（$U\in\tau\cap M$）に対し、ある $n$ と $B\in\mathcal B_n$ で $x\in B\subseteq U$ となる。初等性より $n,B$ は $M$ からとれる。よって和は $X_M$ の開基である。$X_M$ が $T_3$ であることは、[D-L1] と SPEC §6 の「$M_3$ は正則」による。
  5. (4) 初等性より、$p$ の証拠の族 $\mathcal W$ を $M$ の元としてとる。$\mathcal W_M:=\{W\cap M:W\in\mathcal W\cap M\}$ は $X_M$ の開集合の族で、(2) より閉包保存である。(1) より各元の $\mathrm{cl}_M$ は $p$ を含む。$p\in U\cap M$（$U\in\tau\cap M$）に対し、$W\subseteq U$ となる $W\in\mathcal W$ があり、初等性より $W\in M$ にとれる。∎

## 目標の証明（または反例）

目標 (T) は証明していない。以下は、確実に言える範囲である。番号を付けないものは、引用と D-L1、D-L2 の直接の帰結である。

**(a) 可算モデルへは反映しない。** $X$ が $M_3$ で $M$ が可算なら、$X_M$ は可算な $M_3$ 空間である（[D-L1]）。よって $M_1$ である（[L-0021]）。これは $X$ が $M_1$ かどうかによらない。

**(b) (T_c) に足りない一点。** $\mathfrak c$ 個の元を持ち、可算列について閉じ、$X,\tau,S$ を含む $M\prec H(\theta)$ は存在する [標準: 下降 Löwenheim–Skolem の閉包構成]。次の主張を (R) とする。

> (R)：$X$ が $M_3$ で、上の条件の $M$ について $X_M$ が $M_1$ ならば、$X$ は $M_1$。

(R) が成り立てば、[D-L1]（$X_M$ は $M_3$ で重み $\le\mathfrak c$）より (T_c) が出る。(R) は示していないし、反証もしていない。[D-L2](3)(4) は逆向きの含意だけを与える。

**(c) 無条件の部分的帰着（[L-0254](1) から直ちに出る。新しい番号は付けない）。**
$X$ を $M_3$、$D\subseteq A_H(X)$、$Y:=\mathrm{cl}\,D$ とする。このとき $A_H(Y)\subseteq A_H(X)$。
確認：$a\in A_H(Y)$ の証拠を $\mathcal W$ とし、$\mathcal T:=\{\mathrm{cl}\,W: W\in\mathcal W\}$ とおく。$Y$ は閉なので、$\mathcal T$ は $X$ の閉単一 CP 族である。$D$ は $Y$ で稠密で $W$ は $Y$ で開なので、$\mathrm{cl}\,W=\mathrm{cl}(W\cap D)$。$a\in\mathrm{cl}\,W$。$X$ の正則性より、$\mathcal T$ は $a$ の任意の近傍に入る元を持つ。よって [L-0254](1) より $a\in A_H(X)$。
（[L-0277](2) の証明の手順 12 と同じ議論である。）

したがって次が言える。
- $a\in\mathrm{cl}\,D\setminus A_H(X)$ となる可算な $D\subseteq A_H(X)$ を持つ $M_3$ 空間 $X$ があれば、$\mathrm{cl}\,D$ は可分で $M_1$ でない $M_3$ 空間である（[L-0281](1)、[L-0005]）。同じことを基数 $\kappa$ の $D$ で行えば、稠密度 $\kappa$ 以下の非 $M_1$ 空間が得られる。
- 仮定 (H)「可分な $M_3$ 空間はすべて $M_1$」の下では、すべての $M_3$ 空間 $X$ で、$A_H(X)$ は可算部分集合の閉包について閉じている。$X$ の稠密度には条件がない。$X$ がさらに可算緊密度を持てば、$A_H(X)$ は閉集合になる。このとき $K_H(X)$ は開集合で、$A_H(K_H(X))=\emptyset$ である（[L-0188](3)）。

(T) の残りは、(H) の下で次の2つの型を排除することである。
- (i) $A_H(X)=\emptyset$ の型（[L-0285] の型）。(c) は使える点 $D$ がないので何も言わない。
- (ii) $K_H(X)$ の点が、$A_H(X)$ の非可算な部分集合を通してしか $\mathrm{cl}\,A_H(X)$ に入らない型。

## 行き詰まった箇所

1. **(R)（上りの反映）**。$X_M$ の点 $p$ の閉包保存開族 $\mathcal W'$ を $X$ へ持ち上げると、$M$ にない点 $x\in X$ でも閉包保存性を確かめる必要がある。D-L2 の手順 3 の議論は、$\mathcal A\in M$ かつ $x\in M$ を使うので、この向きには使えない。$\mathcal W'$ は一般に $M$ の元ではない。
2. **型 (i)**。閉部分空間 $E$ の証拠の族を $X$ の開族に太らせる手段として、手元にあるのは [L-0254](1) だけで、これは $A_H(X)$ の点を必要とする。必要だが示せていない主張は次の通り。
   > $X$ が $M_3$ で、空でなく、$A_H(X)=\emptyset$ ならば、空でない可分な閉部分空間 $E$ で $A_H(E)\ne E$ となるものがある。
3. (ii) についても、非可算な $D$ を可算な部分に分ける方法は得ていない。

## 探索の記録

- 可算初等部分モデルでの反映：(a) により、$X_M$ の形では不可能である。閉部分空間 $\mathrm{cl}_X(X\cap M)$ の形については、何も示していない。
- $X$ に孤立点を加えて $A_H$ が稠密な空間に変え、型 (i) を [L-0277] の型に移す案：元の点が非 $M_1$ のまま残ることを示せなかった。
- 理論的な反映原理で濃度の上界を得る案：具体的な上界は出ないので捨てた。
- 反例側：$M_1$ でない $M_3$ 空間は構成していない。

## 形式化メモ

- D-L1 と D-L2 は初等部分モデルを使う。Mathlib の `FirstOrder.Language.ElementarySubstructure` は一般の一階構造用で、$H(\theta)$ の初等部分モデルとしてそのまま使うのは重い。形式化するなら、証明で使う閉包条件（有限個の演算と証拠の選択で閉じた部分集合族）を列挙し、その閉包として $M$ を作る方が軽いと考える（確かめていない）。
- (c) は [L-0254] の形式化の後であれば短い。
