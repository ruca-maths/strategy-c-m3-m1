# 草稿 R35-P2

## 結果の分類

完全な証明（中間の主張 P2-M を肯定で解決する。具体例を構成する。例は可算なので [L-0021] より $M_1$ であり、主定理の反例ではない。主定理の真偽については何も示していない。）

## 目標（明示形）と SPEC との関係

**P2-M**：ある位相空間 $Y$（`Type 0`）が次を全て満たす。
1. $Y$ は $M_3$ 空間（SPEC §2.6）。
2. 孤立点の全体 $I$ は $Y$ で稠密。
3. $\delta'^\infty(I)\ne Y$。

ここで $A\subseteq Y$ に対し $\delta'(A):=A\cup\{p\in Y:\exists E\subseteq A,\ p\in\operatorname{cl}E\subseteq A\cup\{p\}\}$ とする。$\delta'^\infty(I)$ は、$I$ から超限回反復した和である（極限段では和集合をとる）。

SPEC との関係：P2-M は主定理の否定 $\neg P$ より弱い、途中の主張である。下の例は $M_1$ である。

## 概略

- $M$ を、$K=\mathbb Q\times\{0\}$ と、$K$ に集積する格子状の離散点集合 $D$ の和（平面の部分空間）とする。
- $D$ の部分集合 $S$ のうち、$K$ 上の集積点集合が散在集合であるものを「小さい」とする。$x\in K$ の近傍を $B_M(x,\varepsilon)\setminus S$（$S$ は小さい）とした位相 $\tau$ を $Y$ とする。
- $E\subseteq D$ が $Y$ で $x\in K$ に集積することは、$E$ の $M$ での集積点集合 $F$ が $x$ の近傍で常に非散在であることと同値になる。
- そのとき $F$ の中の自己稠密な部分集合の全点が $E$ の集積点になるので、$K$ 内の集積点は無限個ある。よって $\delta'(I)=I\ne Y$。
- $M_3$ 性は、$M$ の距離から取った半径で直接示す。

## 補題と証明

### 記号

$M:=K\cup D\subseteq\mathbb R^2$ とする。$K:=\mathbb Q\times\{0\}$、$D:=\{(k/n,1/n):k\in\mathbb Z,\ n\ge1\}$ である。距離 $d$ は最大値距離とし、$B(x,r):=\{z\in M:d(x,z)<r\}$ とおく。$M$ は可算距離空間である。

空間が**散在**であるとは、空でない部分集合がどれも（部分空間として）孤立点を持つことをいう。
$$\mathcal J:=\{S\subseteq D:\ \operatorname{cl}_MS\cap K\ \text{は散在}\}.$$

### D-L1（$M$ と $\mathcal J$ の性質）

- 主張：(a) $D$ の各点は $M$ の孤立点で、$D$ は $M$ で稠密である。(b) $\mathcal J$ は部分集合と有限和で閉じ、$\emptyset\in\mathcal J$。(c) 任意の $x\in K$、$\varepsilon>0$ で $B(x,\varepsilon)\cap D\notin\mathcal J$。
- 依存：なし
- 証明：
  1. (a) 点 $(k/n,1/n)$ について、同じ高さの他の点は距離 $1/n$ 以上にある。異なる高さ $1/m$ の点は距離 $1/n-1/(n+1)$ 以上にある。$K$ の点は距離 $1/n$ 以上にある。よって孤立点である。また $x=(q,0)$ と $n\ge1$ に対し、$k=\lfloor qn\rfloor$ とすると $d\bigl(x,(k/n,1/n)\bigr)\le 1/n$。
  2. (b) $S\subseteq T\in\mathcal J$ なら $\operatorname{cl}_MS\cap K$ は散在集合の部分集合なので散在である。$\emptyset\in\mathcal J$ は定義から従う。
  3. 有限和：$F_1,F_2$ を $K$ の閉集合で散在とし、$\emptyset\ne A\subseteq F_1\cup F_2$ とする。$A\subseteq F_1$ なら $A$ は孤立点を持つ。そうでなければ $A\setminus F_1$ は $A$ の空でない開集合で、$F_2$ に含まれる。よって $A\setminus F_1$ は孤立点を持ち、それは $A$ の孤立点でもある。$\operatorname{cl}_M(S_1\cup S_2)\cap K$ は対応する二つの閉集合の和なので、結論が従う。
  4. (c) 1 より $B(x,\varepsilon)\cap D$ の $M$ での閉包は $B(x,\varepsilon)\cap K$ を含む。$B(x,\varepsilon)\cap K$ は $\mathbb Q$ の空でない開区間と同相で、孤立点を持たない。∎

### D-L2（位相 $\tau$）

- 主張：$\tau:=\{U\subseteq M:\ \forall x\in U\cap K\ \exists\varepsilon>0\ \exists S\in\mathcal J,\ B(x,\varepsilon)\setminus S\subseteq U\}$ とおき、$Y:=(M,\tau)$ とする。このとき次が成り立つ。
  (a) $\tau$ は位相で、$M$ の位相より細かい。したがって $Y$ は $T_1$ である。
  (b) $x\in K$ の近傍基は $\{B(x,\varepsilon)\setminus S:\varepsilon>0,\ S\in\mathcal J\}$ で、各元は開である。
  (c) $Y$ の孤立点の全体はちょうど $D$ で、$D$ は $Y$ で稠密である。とくに $Y\ne D$。
- 依存：[D-L1]
- 証明：
  1. $\emptyset,M\in\tau$。和で閉じることは定義から直ちに従う。$U_1,U_2\in\tau$、$x\in U_1\cap U_2\cap K$ なら、半径は小さい方をとり、$S:=S_1\cup S_2\in\mathcal J$（[D-L1](b)）とすればよい。
  2. $U$ が $M$ の開集合なら、$S=\emptyset$ で定義の条件を満たす。$M$ は距離空間なので $T_1$ であり、(a) を得る。
  3. $O:=B(x,\varepsilon)\setminus S$（$x\in K$）は開である。$y\in O\cap K$ に対し $B(y,\delta)\subseteq B(x,\varepsilon)$ となる $\delta>0$ をとると $B(y,\delta)\setminus S\subseteq O$。$x\in O$ は $S\subseteq D$ から従う。近傍基であることは $\tau$ の定義から従う。
  4. $d\in D$ に対し $\{d\}$ は条件が空なので開である。$x\in K$ の基本近傍 $B(x,\varepsilon)\setminus S$ は、[D-L1](b)(c) より $B(x,\varepsilon)\cap D\not\subseteq S$ だから $D$ と交わる。よって $D$ は稠密で、$x\in K$ は孤立点でない（$\{x\}$ が開なら $\{x\}$ が $D$ と交わることになる）。$K\ne\emptyset$ である。∎

### D-L3（$Y$ は $M_3$）

- 主張：$Y$ は $M_3$ 空間である。
- 依存：[D-L2]
- 証明：
  1. $U\in\tau$ と $x\in U\cap K$ に対し $r(x,U):=\sup\{r\in(0,1]:B(x,r)\cap K\subseteq U\}$ とおく。[D-L2](b) と $S\subseteq D$ より集合は空でないので $r(x,U)>0$。球の単調和をとると $B(x,r(x,U))\cap K\subseteq U$。$U\subseteq V$ なら $r(x,U)\le r(x,V)$。
  2. $H(x,U):=U\cap B(x,r(x,U)/3)$（$x\in U\cap K$）、$H(x,U):=\{x\}$（$x\in U\cap D$）とおく。$H(x,U)$ は開で、$x\in H(x,U)\subseteq U$、$U$ について単調である（[D-L2](a)(c)）。
  3. $\operatorname{cl}_YH(x,U)\subseteq U$。$x\in D$ なら $\{x\}$ は閉（[D-L2](a)）。$x\in K$ のとき、閉包に属する $D$ の点は孤立点なので $H(x,U)$ の元である。閉包に属する $y\in K$ は、$\tau$ が $M$ の位相より細かいので $\operatorname{cl}_MB(x,r/3)$ に属し、$d(x,y)\le r/3<r$（$r=r(x,U)$）となる。1 より $y\in U$。
  4. $M=\{y_0,y_1,\dots\}$ と番号付けし、$U_n:=\bigcup\{H(y_i,U):i\le n,\ y_i\in U\}$ とおく。$U_n$ は開である。有限和なので $\operatorname{cl}U_n$ は各閉包の和で、3 より $U$ に含まれる。$y_i\in U$ なら $y_i\in U_i$ だから $U=\bigcup_nU_n=\bigcup_n\operatorname{cl}U_n$。2 より $U\subseteq V$ なら $U_n\subseteq V_n$。[D-L2](a) の $T_1$ と合わせて $M_3$ である。∎

### D-L4（$D$ の部分集合の集積点）

- 主張：$E\subseteq D$ とし、$\operatorname{cl}_YE\cap K\ne\emptyset$ とする。このとき $\operatorname{cl}_YE\cap K$ は無限集合である。
- 依存：[D-L1]、[D-L2]
- 証明：$F:=\operatorname{cl}_ME\cap K$ とおく。
  1. $x\in K$ に対し、$x\in\operatorname{cl}_YE$ であることは、全ての $\varepsilon>0$ で $E\cap B(x,\varepsilon)\notin\mathcal J$ であることと同値である。[D-L2](b) より $x\in\operatorname{cl}_YE$ は「全ての $\varepsilon$ と $S\in\mathcal J$ で $E\cap B(x,\varepsilon)\not\subseteq S$」であり、$\mathcal J$ は部分集合で閉じる（[D-L1](b)）。
  2. 1 の条件は、「全ての $\varepsilon>0$ で $F\cap B(x,\varepsilon)$ が非散在」と同値である。$B(x,\varepsilon)$ は開なので $F\cap B(x,\varepsilon)\subseteq\operatorname{cl}_M(E\cap B(x,\varepsilon))\cap K$ であり、左辺が非散在なら右辺も非散在。逆に、ある $\varepsilon$ で $F\cap B(x,\varepsilon)$ が散在なら、$\operatorname{cl}_M(E\cap B(x,\varepsilon/2))\cap K\subseteq F\cap B(x,\varepsilon)$ なので $E\cap B(x,\varepsilon/2)\in\mathcal J$。
  3. $x\in\operatorname{cl}_YE\cap K$ をとる。2 より $F\cap B(x,1)$ は非散在なので、空でなく孤立点を持たない部分集合 $A\subseteq F\cap B(x,1)$ がある。
  4. $a\in A$、$\delta>0$ とする。$A\cap B(a,\delta)$ は $A$ の空でない開集合なので孤立点を持たない。これは $F\cap B(a,\delta)$ に含まれるので、後者は非散在である。2 と 1 より $a\in\operatorname{cl}_YE$。
  5. 空でない有限距離空間は孤立点を持つので $A$ は無限である。4 より $A\subseteq\operatorname{cl}_YE\cap K$。∎

## 目標の証明（または反例）

**定理（P2-M）**：上の $Y$ は、台集合が可算（`Type 0` にとれる）で、次を満たす。$Y$ は $M_3$、$I=D$ は稠密、$\delta'(I)=I$、したがって $\delta'^\infty(I)=I\ne Y$。さらに $Y$ は $M_1$ で、[L-0409] の $\mathfrak S$ に属する。

1. $M_3$ は [D-L3]、$I=D$ が稠密で $I\ne Y$ は [D-L2](c)。
2. $p\in\delta'(I)\setminus I$ があると仮定する。$p\in K$ で、$E\subseteq D$ が $p\in\operatorname{cl}_YE\subseteq D\cup\{p\}$ を満たす。すると $\operatorname{cl}_YE\cap K=\{p\}$ となり、[D-L4] に反する。よって $\delta'(I)=I$。
3. 超限帰納法により全ての段が $I$ に等しい。よって $\delta'^\infty(I)=I\ne Y$。
4. $Y$ は可算な $M_3$ なので [L-0021] より $M_1$。
5. 恒等写像 $Y\to M$ は連続単射である（[D-L2](a)）。$M$ は可算距離空間なので、各点 $x$ で、$x$ からの距離の値にならない任意に小さい $r>0$ がとれ、$B(x,r)$ は clopen である。よって $M$ は clopen 開基を持ち、$Y\in\mathfrak S$。∎

退化の確認：$K\ne\emptyset$、$D$ は無限で $K$ の全点に集積する。定数・1 点・離散の場合には当たらないことを確かめた。

### 付記 1：$\delta'^\infty(I)\subseteq A_H(Y)$ の確認（任意の $M_3$ 空間 $Y$）

方向の文で「未確認」とされた段である。

- 依存：[L-0254](3)、[L-0281](1)
- 証明：
  1. 孤立点 $p$ は、族 $\{\{p\}\}$ により $A_H(Y)$（[L-0188]）に属する。この族は 1 元なので閉包保存で、$p\in\operatorname{cl}\{p\}$ であり、$p$ のどの開近傍も $\{p\}$ を含む。
  2. $A\subseteq A_H(Y)$ とし、$p\in\delta'(A)\setminus A$ とする。$E\subseteq A$ で $p\in\operatorname{cl}E\subseteq A\cup\{p\}$ となるものをとり、$C:=\operatorname{cl}E$ とおく。$C$ は閉で、$C\setminus\{p\}\subseteq A\subseteq A_H(Y)$。$p\notin A$ より $E\subseteq C\setminus\{p\}$ なので $p\in\operatorname{cl}(C\setminus\{p\})$。[L-0254](3) より $p\in A_H(Y)$。
  3. 超限帰納法（極限段は和）により $\delta'^\infty(I)\subseteq A_H(Y)$。∎

したがって $\delta'^\infty(I)=Y$ なら $A_H(Y)=Y$ となり、[L-0281](1) より $Y$ は $M_1$ である。逆向きは成り立たない。上の例は $M_1$ で（よって [L-0281](1) より $A_H(Y)=Y$）、$\delta'^\infty(I)=I\ne Y$ だからである。同じ例では $\delta\subseteq\delta'$ より [L-0376] の反復も $I$ で止まる。よって [L-0376](2) の仮定は、$M_1$ であるための必要条件ではない。

### 付記 2：反例の候補が持つべき形（[L-0356](0) の直接の帰結）

$Y$ を $M_3$ 空間、$I$ を孤立点の全体とする。部分空間 $Y\setminus I$ が $M_1$ ならば、$Y$ は $M_1$ である。

証明：$F:=Y\setminus I$ は閉である。付記 1 の 1 より $K_H(Y)\subseteq F$。[L-0356](0) を $W=Y$ に使うと $K_H(Y)=\emptyset$。[L-0281](1) より $Y$ は $M_1$。∎

したがって、主定理の反例で孤立点が稠密なものでは、閉部分空間 $Y\setminus I$ 自身が $M_1$ でない $M_3$ 空間である。この草稿の型（距離化可能な閉集合の外に孤立点を足し、その上の位相を変えない空間）からは反例が出ない。

## 行き詰まった箇所（あれば）

P2-M については無い。最終の標的（孤立点が稠密で $M_1$ でない $Y$）には進んでいない。付記 2 より、そのような $Y$ を作るには、$Y\setminus I$ に置く $M_1$ でない $M_3$ 空間が要る。その存在は主定理の否定そのものである。

次の枠への示唆（未検証の意見）：$\delta'^\infty(I)\ne Y$ は上の例のような $M_1$ 空間でも起こるので、この条件を手がかりに反例を絞る力は弱いと考える。

## 探索の記録（短く）

- 木 $\omega^{<\omega}$ の位相に孤立点の葉を足す方法：葉の集合が 1 点だけに集積しないようにする条件を、この方法では作れなかった。
- 文献の例 $\mathbb Q\cup\mathbb Q'$（Q-0033 §2）は使っていない。上の構成との関係は調べていない。
- 「小さい集合」を「$M$ での集積点集合が散在」にすると、$Y$ の集積点集合が無限か空になることが直接出た。

## 形式化メモ

- 台は `ℚ ⊕ (ℤ × ℕ+)` などで `Type 0`。距離は $\mathbb R^2$（または $\mathbb Q^2$）の部分型として入れるとよい。
- 散在性は「空でない任意の部分集合 `A` に `∃ a ∈ A, ∃ U` 開、`U ∩ A = {a}`」と直接定義する。Mathlib の対応する宣言は検索していない。
- 位相は `TopologicalSpace` の公理を直接示して定義する。必要なのは「$\mathbb Q$ の空でない開区間が孤立点を持たない」ことと、有限和の補題である。
- 層化は番号付け（`Countable`）を使う [D-L3] の 4 がそのまま書ける。
- P2-M は補助的な例なので、形式化の優先度は高くないと考える。
