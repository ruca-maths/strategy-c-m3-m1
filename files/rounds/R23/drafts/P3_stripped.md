# 草稿 R23-P3

## 結果の分類
部分結果

- 主張 A（(P) を持つ $M_3$ は $M_1$）は、全体としては示せていない。「$A_H$ に入らない点の集合が疎」の場合は示した（D-L4(3)）。一般の場合は「空でない開集合を 1 つ $A_H$ の中に見つける」ことと同値であるところまで還元した（D-L6）。
- 主張 B（全ての $M_3$ は (P)）は示せていない。点ごとの十分条件（D-L7）だけがある。

## 目標（明示形）と SPEC との関係

**定義。** 族 $\mathcal F\subseteq\mathcal P(X)$ が CP とは、任意の $\mathcal F'\subseteq\mathcal F$ で $\overline{\bigcup\mathcal F'}=\bigcup_{F\in\mathcal F'}\overline F$ となること。

$A_H(X)$ は [L-0188] の定義による。$a\in A_H(X)$ は、開集合の CP 族 $\mathcal U_a$ で、全ての $W\in\mathcal U_a$ が $a\in\overline W$ を満たし、$a$ の任意の開近傍がある $W\in\mathcal U_a$ を含むものがあることをいう。$K_H=X\setminus A_H$ とする。

$(O,p)$（$O$ は開、$p\in\overline O\setminus O$）で **(P) が成り立つ**とは、閉集合の CP 族 $\mathcal B$ で次を満たすものがあることをいう。
- 全ての $B\in\mathcal B$ が $p\in B$ かつ $B=\overline{B\cap O}$ を満たす。
- $p$ の任意の開近傍 $U$ に、$B\subseteq U$ となる $B\in\mathcal B$ がある。

全ての $(O,p)$ で成り立つとき、$X$ は (P) を持つという。

- 主張 A：$M_3$ かつ (P) なら $M_1$。
- 主張 B：$M_3$ なら (P)。

A と B の両方が成り立てば SPEC の肯定命題になる。A、B はそれぞれ単独では途中の補題である。

## 概略

1. $M_3$ 空間の閉 CP 族 $\mathcal B$ と任意の集合 $O$ に対し、$O$ の中の $\sigma$-閉離散集合 $D$ で、全ての $B\in\mathcal B$ について $B\cap D$ が $B\cap O$ で稠密になるものを作る（D-L2）。
2. $p$ の閉 CP 局所ネットワーク $\mathcal B$ が $B=\overline{B\cap A_H}$ を満たせば $p\in A_H$（D-L3）。$D$ の各点 $d$ に $A_H$ の証人の元を置き、その和を開集合とする。段が高い部分は層化で抑え、低い段は離散性で抑える。
3. (P) と合わせると $\overline{\operatorname{int}A_H}\subseteq A_H$ になる。よって $K_H$ が疎なら $M_1$（[L-0281] を使う）。
4. (P) は開部分空間と正則閉部分空間に遺伝する（D-L5）。
5. 残る場合は、$K_H$ が稠密な空でない (P) 付き $M_3$ 空間である。

## 補題と証明

**記号。** $X$ が $M_3$ のとき、層化 $S$ から $S'(U,n):=\bigcup_{k\le n}S(U,k)$ とおく。$S'$ は $n$ と $U$ について単調で、$\overline{S'(U,n)}\subseteq U$、$\bigcup_nS'(U,n)=U$ を満たす（[標準: 有限和と閉包の交換]）。$G$ は [L-0007] の閉層化写像とする。

### D-L1（閉離散集合の離散開拡大）
- 主張: $X$ を $M_3$ 空間、$D\subseteq X$ を閉離散集合（$D$ の全ての部分集合が $X$ で閉）とする。このとき開集合 $\Delta(d)\ni d$（$d\in D$）で、族 $\{\Delta(d)\}_{d\in D}$ が離散なもの（各 $x\in X$ に、高々 1 つの $\Delta(d)$ としか交わらない近傍がある）が存在する。
- 依存: なし（定義のみ）。
- 証明:
  1. $d\in D$ に対し $\Delta_0(d):=\bigcup_n\bigl(S'(X\setminus(D\setminus\{d\}),n)\setminus\overline{S'(X\setminus\{d\},n)}\bigr)$ とおく。これは開集合である（$D\setminus\{d\}$ は閉、$T_1$ より $\{d\}$ も閉）。
  2. $d\in\Delta_0(d)$。ある $n$ で $d\in S'(X\setminus(D\setminus\{d\}),n)$ となる。一方 $\overline{S'(X\setminus\{d\},n)}\subseteq X\setminus\{d\}$ である。
  3. $d\ne e$ なら $\Delta_0(d)\cap\Delta_0(e)=\emptyset$。$z$ が両方に属し、証人の添字がそれぞれ $n,m$ で $n\le m$ とする（$n>m$ なら $d,e$ を入れ替える）。$e\in D\setminus\{d\}$ なので $X\setminus(D\setminus\{d\})\subseteq X\setminus\{e\}$。よって $z\in S'(X\setminus\{e\},m)$ となり、$z\notin\overline{S'(X\setminus\{e\},m)}$ に反する。
  4. $X$ は正規である。互いに素な閉集合 $P,Q$ に対し $\bigcup_n\bigl(S'(X\setminus Q,n)\setminus\overline{S'(X\setminus P,n)}\bigr)$ と、$P,Q$ を入れ替えた集合をとる。2 と 3 と同じ計算で、それぞれ $P,Q$ を含み、互いに素になる。
  5. 4 より開集合 $\Gamma$ で $D\subseteq\Gamma\subseteq\overline\Gamma\subseteq\bigcup_{d}\Delta_0(d)$ となるものをとり、$\Delta(d):=\Delta_0(d)\cap\Gamma$ とおく。
  6. 離散性。$x\in\overline\Gamma$ なら $x$ はある $\Delta_0(e)$ に属し、この近傍は 3 より $\Delta(e)$ 以外と交わらない。$x\notin\overline\Gamma$ なら $X\setminus\overline\Gamma$ はどれとも交わらない。$D=\emptyset$ のときは主張は空に成り立つ。∎

### D-L2（閉 CP 族に沿った $\sigma$-閉離散な稠密集合）
- 主張: $X$ を $M_3$ 空間、$\mathcal B$ を閉集合の CP 族、$O\subseteq X$ を任意の部分集合とする。このとき $X$ の閉離散集合 $D_r\subseteq O$（$r\in\mathbb N$）があり、$D:=\bigcup_rD_r$ は全ての $B\in\mathcal B$ で $B\cap O\subseteq\overline{B\cap D}$ を満たす。
- 依存: [L-0007]。
- 証明:
  1. $y\in X$ に対し $V(y):=X\setminus\bigcup\{B\in\mathcal B:y\notin B\}$ とおく。$\mathcal B$ は閉 CP 族なので $V(y)$ は開で、$y\in V(y)$。
  2. $k\in\mathbb N$、$y\in O$ に対し $h_k(y):=G(\{y\},k)\cap V(y)$ とおく。これは $y$ の開近傍である。
  3. $A_{k,n}:=\{y\in O: y\in\overline{S'(h_k(y),n)}\}$ とおく。$y\in h_k(y)=\bigcup_nS'(h_k(y),n)$ なので $\bigcup_nA_{k,n}=O$。
  4. $A_{k,n}$ を整列し、超限帰納法で $D_{k,n}\subseteq A_{k,n}$ を作る（選択公理）。順に $y$ を見て、それまでに選んだ $d$ の $h_k(d)$ のどれにも $y$ が属さないときに $y$ を選ぶ。すると (a) $A_{k,n}\subseteq\bigcup_{d\in D_{k,n}}h_k(d)$ が成り立つ。(b) 後に選んだ点は、先に選んだ点 $d$ の $h_k(d)$ に属さない。
  5. $D_{k,n}$ は閉離散である。$x\in X$ を任意にとる。
     - $x\in\bigcup_{d\in D_{k,n}}h_k(d)$ の場合。$x\in h_k(d_0)$ となる最初の $d_0$ をとる。$U_1:=\bigcup\{h_k(d):d\in D_{k,n},\,d<d_0\}$ とすると $x\notin U_1$。各 $d<d_0$ は $d\in\overline{S'(h_k(d),n)}\subseteq\overline{S'(U_1,n)}$ を満たし、$\overline{S'(U_1,n)}\subseteq U_1$。したがって $x$ の近傍 $h_k(d_0)\setminus\overline{S'(U_1,n)}$ は、4(b) より $D_{k,n}$ と高々 $\{d_0\}$ でしか交わらない。
     - それ以外の場合。$U_1:=\bigcup_{d\in D_{k,n}}h_k(d)$ とする。$X\setminus\overline{S'(U_1,n)}$ は $x$ の近傍で、$D_{k,n}$ と交わらない。
     
     各点に $D_{k,n}$ と高々 1 点で交わる近傍があり、$X$ は $T_1$ なので、$D_{k,n}$ の全ての部分集合は閉である。
  6. 稠密性。$B\in\mathcal B$、$y\in B\cap O$、$N$ を $y$ の開近傍とする。[L-0007](4) を閉集合 $X\setminus N$ に使うと、ある $k$ で $y\notin\overline{\bigcup_{z\in X\setminus N}G(\{z\},k)}$。3 と 4(a) より、ある $n$ と $d\in D_{k,n}$ で $y\in h_k(d)$。$y\in G(\{d\},k)$ だから $d\in N$。$y\in V(d)$ かつ $y\in B$ だから $d\in B$（$d\notin B$ なら $B$ は $V(d)$ の定義で除かれる和に含まれる）。よって $d\in B\cap D_{k,n}\cap N$。
  7. $\{D_{k,n}\}_{k,n}$ を $\mathbb N$ で並べ直して $\{D_r\}$ とする。∎

### D-L3（$A_H$ は閉 CP ネットワークに沿って伝わる）
- 主張: $X$ を $M_3$ 空間、$p\in X$ とする。閉集合の CP 族 $\mathcal B$ が次を満たすとする。
  - 全ての $B\in\mathcal B$ が $p\in B$ を含む。
  - $p$ の任意の開近傍はある $B\in\mathcal B$ を含む。
  - 全ての $B\in\mathcal B$ が $B\subseteq\overline{B\cap A_H(X)}$ を満たす。

  このとき $p\in A_H(X)$。
- 依存: D-L1、D-L2、[L-0007]。
- 証明:
  1. D-L2 を $O:=A_H(X)$ に使い、$D_r\subseteq A_H(X)$ と $D=\bigcup_rD_r$ を得る。$B\cap A_H\subseteq\overline{B\cap D}$ なので、仮定より $B=\overline{B\cap D}$。
  2. 各 $r$ に D-L1 で離散開族 $\{\Delta_r(d)\}_{d\in D_r}$ をとる。各 $d\in D$ に $A_H$ の証人 $\mathcal U_d$ を固定する。
  3. $I:=\{(B,U):B\in\mathcal B,\ U\text{ は開},\ B\subseteq U\}$ とする。$i=(B,U)\in I$、$r\in\mathbb N$、$d\in D_r\cap B$ に対し、$U\cap\Delta_r(d)\cap G(\{d\},r)$ は $d$ の開近傍である（$d\in B\subseteq U$）。そこに含まれる $W_{i,r,d}\in\mathcal U_d$ を選ぶ。
  4. $V_i:=\bigcup_r\bigcup_{d\in D_r\cap B}W_{i,r,d}$ とおく。$V_i$ は開で $V_i\subseteq U$。
  5. $B\subseteq\overline{V_i}$。$d\in B\cap D_r$ なら $d\in\overline{W_{i,r,d}}\subseteq\overline{V_i}$ であり、1 より $B=\overline{B\cap D}\subseteq\overline{V_i}$。とくに $p\in\overline{V_i}$。
  6. $p$ の任意の開近傍 $U$ に対し、$B\subseteq U$ となる $B\in\mathcal B$ があり、$V_{(B,U)}\subseteq U$ となる。
  7. $\{V_i:i\in I\}$ は CP である。$J\subseteq I$、$x\in\overline{\bigcup_{i\in J}V_i}$ とし、$i=(B_i,U_i)$ と書く。$H:=\bigcup_{i\in J}B_i$ は閉である（$\mathcal B$ の CP 性）。
     - (a) $x\in H$ の場合。ある $j\in J$ で $x\in B_j$ となり、5 より $x\in\overline{V_j}$。
     - (b) $x\notin H$ の場合。[L-0007](4) よりある $m$ で $x\notin\overline{\bigcup_{y\in H}G(\{y\},m)}$。$r\ge m$、$d\in D_r\cap B_i$ なら $W_{i,r,d}\subseteq G(\{d\},r)\subseteq G(\{d\},m)$ で、$d\in H$。よって段 $r\ge m$ の和の閉包は $x$ を含まない。残る段は有限個なので、ある $r<m$ で $x\in\overline{\bigcup_{i\in J}\bigcup_{d\in D_r\cap B_i}W_{i,r,d}}$（$m=0$ なら残る段は 0 個で、この場合は起こらない）。
     - $\Delta_r$ の離散性より、$x$ のある近傍はただ 1 つの $\Delta_r(d_0)$ としか交わらない（どれとも交わらなければ上の所属に反する）。よって $x\in\overline{\bigcup\{W_{i,r,d_0}:i\in J,\ d_0\in B_i\}}$。これは $\mathcal U_{d_0}$ の部分族なので、CP 性よりある $j$ で $x\in\overline{W_{j,r,d_0}}\subseteq\overline{V_j}$。
  8. 4〜7 より $\{V_i\}$ は $p$ における $A_H$ の証人である。∎

**注（$\sigma$-CP 版）。** $\mathcal B=\bigcup_m\mathcal B_m$（各 $\mathcal B_m$ は閉 CP 族、他の条件は同じ）でも結論は成り立つ。$\mathcal B_m$ ごとに 1〜5 と 7 を行うと、CP 開族 $\{V_i\}$ が得られ、各元の閉包は $p$ を含む。それらの和は $p$ の任意の開近傍の中に元を持つので、[L-0286] の (ii)⇒(i) より $p\in A_H(X)$。以下の D-L4〜D-L7 ではこの注を使わない。

### D-L4（(P) の下での $K_H$ の形）
- 主張: $X$ を $M_3$ 空間とし、$W_0:=\operatorname{int}A_H(X)$ と全ての $p\in\overline{W_0}\setminus W_0$ について $(W_0,p)$ で (P) が成り立つとする（$X$ が (P) を持てば満たされる）。このとき次が成り立つ。
  1. $\overline{\operatorname{int}A_H(X)}\subseteq A_H(X)$。
  2. $K_H(X)\subseteq\operatorname{int}\overline{K_H(X)}$。
  3. $K_H(X)$ が疎なら $X$ は $M_1$。とくに、CP 開近傍基を持たない点の集合が疎なら $M_1$。
- 依存: D-L3。3 だけ [L-0281]。
- 証明:
  1. $p\in\overline{W_0}$ とする。$p\in W_0$ なら明らかに $p\in A_H$（$W_0\subseteq A_H$）。そうでなければ (P) の族 $\mathcal B$ は $B=\overline{B\cap W_0}\subseteq\overline{B\cap A_H}$ を満たすので、D-L3 より $p\in A_H$。
  2. $W_0=X\setminus\overline{K_H}$ である。$p\in K_H$ なら 1 より $p\notin\overline{X\setminus\overline{K_H}}$、すなわち $p\in\operatorname{int}\overline{K_H}$。
  3. $\operatorname{int}\overline{K_H}=\emptyset$ なら 2 より $K_H=\emptyset$。[L-0281](1) より $M_1$。後半は、CP 開近傍基を持つ点は $A_H$ に属する（基の元は点を含むので、閉包も点を含む）ので、$K_H$ がその疎な集合に含まれることによる。∎

**注。** 後半（CP 開近傍基を持たない点の集合 $E$ が疎）では、$O=X\setminus\overline E$ の場合の (P) だけで足りる。$M:=\overline E$ とすると、これは $\partial O$ の点で $B=\overline{B\setminus M}$ を要求する条件である。証明は D-L3 をそのまま使う（$X\setminus M\subseteq A_H$）。

### D-L5（(P) の遺伝）
- 主張: $X$ を (P) を持つ正則空間とする。$Y$ が開部分空間か、正則閉部分空間（$Y=\overline{W}$、$W$ は開）なら、$Y$ も (P) を持つ。
- 依存: なし。
- 証明:
  1. $Y$ が開の場合。$O'\subseteq Y$ を開、$p\in Y\cap\overline{O'}\setminus O'$ とし、$X$ で $(O',p)$ の族 $\mathcal B$ をとる。正則性より開集合 $V$ で $p\in V\subseteq\overline V\subseteq Y$ となるものをとる。$\mathcal B_Y:=\{B\in\mathcal B:B\subseteq\overline V\}$ は CP な閉族で、各元は $p$ を含み、$B=\overline{B\cap O'}$。$p$ の $Y$ での開近傍 $U$ に対し、$B\subseteq U\cap V$ となる $B\in\mathcal B$ は $\mathcal B_Y$ に属する。
  2. $Y=\overline W$ の場合。$O'$ を $Y$ の開集合（$O'=Y\cap G$、$G$ は $X$ の開集合）、$p\in\overline{O'}\setminus O'$ とする。$O:=O'\cap W=G\cap W$ は $X$ の開集合である。$x\in O'$ の任意の近傍 $N$ について、$N\cap G$ は $x\in\overline W$ の近傍なので $W$ と交わる。よって $O'\subseteq\overline O$。したがって $p\in\overline O\setminus O$。
  3. $X$ で $(O,p)$ の族 $\mathcal B$ をとると、$B=\overline{B\cap O}\subseteq\overline W=Y$。また $B\cap O\subseteq B\cap O'$ なので $B=\overline{B\cap O'}$。よって $\mathcal B$ がそのまま $Y$ で条件を満たす。∎

### D-L6（主張 A の還元）
- 主張: 次の 2 命題は同値である。
  - (a) (P) を持つ全ての $M_3$ 空間は $M_1$。
  - (b) (P) を持つ空でない全ての $M_3$ 空間 $Y$ で $\operatorname{int}A_H(Y)\ne\emptyset$。

  また (a) の反例があれば、空でない $M_3$ 空間で、(P) を持ち、$K_H$ が稠密なものがある。
- 依存: D-L4、D-L5、[L-0005]、[L-0188](3)、[L-0281]。
- 証明:
  1. (a)⇒(b)。$Y$ は $M_1$ なので [L-0281](1) より $A_H(Y)=Y\ne\emptyset$。
  2. $X$ が (a) の反例なら $K_H(X)\ne\emptyset$（[L-0281](1)）。$Y:=\operatorname{int}\overline{K_H(X)}$ とおくと、D-L4(2) より $K_H(X)\subseteq Y$ で、$Y\ne\emptyset$。
  3. $Y$ は $M_3$（[L-0005]）で、(P) を持つ（D-L5）。[L-0188](3) より $K_H(Y)=K_H(X)\cap Y=K_H(X)$。$Y\subseteq\overline{K_H(X)}$ なので、これは $Y$ で稠密である。
  4. よって $\operatorname{int}A_H(Y)=\emptyset$ となり (b) に反する。これで (b)⇒(a) も従う。∎

### D-L7（主張 B 側の点ごとの判定）
- 主張: $X$ を $M_3$ 空間、$O$ を開、$p\in\overline O\setminus O$、$Z:=\overline O$ とする。
  1. $p\in A_H(Z)$ なら $(O,p)$ で (P) が成り立つ。
  2. さらに $O\subseteq A_H(X)$ なら逆も成り立つ。また、このとき $(O,p)$ の (P) から $p\in A_H(X)$ も従う。
- 依存: D-L3、[L-0005]、[L-0188](1)。
- 証明:
  1. $\mathcal W$ を $Z$ における $p$ の証人とし、$\mathcal B:=\{\overline W:W\in\mathcal W\}$ とする（$Z$ は閉なので閉包は $X$ でとっても同じ）。
     - CP 性：$\overline{\bigcup\overline{W}}=\overline{\bigcup W}=\bigcup\overline W$。
     - 各元は $p$ を含む。
     - 局所ネットワーク：開近傍 $U\ni p$ に対し、正則性より $p\in V\subseteq\overline V\subseteq U$ となる開集合 $V$ をとる。$W\subseteq V\cap Z$ となる $W\in\mathcal W$ で $\overline W\subseteq U$。
     - $W$ は $Z$ の開集合で $O$ は $Z$ で稠密なので、$\overline W=\overline{W\cap O}\subseteq\overline{\overline W\cap O}\subseteq\overline W$。
  2. (P) の族 $\mathcal B$ は $B=\overline{B\cap O}\subseteq Z$ を満たす。$O\subseteq\operatorname{int}_XZ$ なので [L-0188](1) より $O\subseteq A_H(Z)$。$Z$ は $M_3$（[L-0005]）で、$Z$ の中で D-L3 の仮定が成り立つから $p\in A_H(Z)$。$X$ の中でも D-L3 の仮定が成り立つから $p\in A_H(X)$。∎

## 目標の証明（または反例）

主張 A、B とも、完全な証明はない。

- A について示したのは、D-L4(3)（$K_H$ が疎な場合）と D-L6（残る場合の形）である。
- B について示したのは、D-L7(1) の十分条件である。$A_H$ の版なので、Q-0023 の未検証の [D-L1]（CP 開近傍基の版）より仮定が弱い。

## 行き詰まった箇所

**必要だが示せなかった主張（主張 A と同値。D-L6）。**

> (G) $Y$ が空でない $M_3$ 空間で (P) を持てば、空でない開集合 $U\subseteq A_H(Y)$ がある。

- D-L3 の構成は、$B$ の中で稠密な $\sigma$-閉離散集合を $A_H$ の中にとれることを使う。$K_H$ が稠密な場合、(P) の $O$ は開集合なので、$A_H$ の中だけに制限する選び方は得られなかった。
- $D$ の点 $d$ が $K_H$ に属すると、$d$ の周りに置く開集合の族の CP 性を保証するものがない。$d$ で (P) をもう一度使っても得られるのは閉族だけで、開集合は出なかった。反復して極限をとる方法では、極限の段で CP 性を保てなかった（真偽は不明）。
- **B の側。** $p\notin A_H(\overline O)$ となる $(O,p)$ で閉 CP 族を作る方法は見つからなかった。

## 探索の記録

- (P) の族に閉近傍をかぶせて正則閉包をとる方法：CP 性を示せなかった（X-0003 の形）。
- $X\setminus\{p\}$ の局所有限な開族で $p$ の証人を作る方法：$p$ の任意の近傍に元が入る族を作れなかった。
- 原子分解と離散開拡大で閉 CP 族を開 CP 族に広げる方法：$B$ の小ささ（$U$ への依存）と両立させるには、各点の CP 族が要った。これが D-L3 になった。
- D-L3 では開集合 $V_i$ が $B$ を含む必要はなく、$B\subseteq\overline{V_i}$ で足りる。閉近傍基の CP 拡大（解説稿の L1.3 型）は使っていない。
- 文献（Mizokami らの定理、解説稿の補題）は前提にしていない。

## 形式化メモ

- D-L1〜D-L3 は [L-0007] と層化の定義だけで書ける。必要なのは超限帰納（`WellFounded.fix`、または Zorn の補題による極大集合）と、離散族の扱いである。
- D-L2 の 4 は、整列順序を使い「$y$ が選ばれる ⇔ より小さい選ばれた $d$ の $h_k(d)$ のどれにも属さない」を整礎再帰で定義すればよい。
- D-L3 の CP 性は、添字付き族 $V : I\to \mathrm{Set}\,X$ の形で示し、像の部分族に移すのが簡単である。
- 台帳に入れる場合の候補は、D-L3（依存 [L-0007]、D-L1、D-L2）と D-L4(3)（depends_on に [L-0281] を含める）である。
