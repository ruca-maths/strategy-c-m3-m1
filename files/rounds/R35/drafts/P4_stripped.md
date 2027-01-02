# 草稿 R35-P4

## 結果の分類
部分結果

- **最終の標的**（$\Psi_{\mathfrak S}$）：未達。
- **中間の主張 P4-M**：反例がある（[D-L1] と「目標の証明」1。この草稿は未検証）。

## 目標（明示形）と SPEC との関係

- **最終の標的 $\Psi_{\mathfrak S}$**：Type 0 の任意の $M_3$ 空間 $Y$ で、clopen 開基を持つ距離空間への連続単射があり、孤立点全体 $I$ が稠密なものは、$M_1$ である。[L-0409]・[L-0410] により $\Psi$ と同値で、[L-0400] により SPEC の肯定命題 $P$ と同値である。
- **P4-M**：そのような全ての $Y$ で $\delta'^\infty(I)=Y$。$\delta'(A):=A\cup\{p:\exists E\subseteq A,\ p\in\operatorname{cl}E\subseteq A\cup\{p\}\}$ であり、$\delta'^\infty(I)$ は $I$ を含む最小の $\delta'$ 閉集合である。

## 概略

1. 自分自身の中で第一類な $M_3$ 空間 $X$ に対し、Gruenhage–Tamano の例の形の「二重化」$Y(X)=X\times\{0,1\}$ を作る。これが $M_3$ で、孤立点が稠密であることを直接示す。$X$ が $\mathfrak S$ 型なら $Y(X)\in\mathfrak S$。
2. $E\subseteq I$ の $\operatorname{cl}E\setminus E$ は、$X$ の正則閉集合になる。一点にはならないので $\delta'(I)=I$ で、P4-M は偽である（$X=\mathbb Q$、$X=\mathbb Q\times 2^{\mathbb N}$）。
3. さらに $A_H(Y(X))\cap(X\times\{0\})=A_H(X)\times\{0\}$ が成り立つ。したがって $Y(X)$ が $M_1$ であることと、$X$ が $M_1$ であることは同値である。
4. 系として、$X$ が距離化可能なら、上の反例 $Y(X)$ は $M_1$ であり、最終の標的の反例ではない。

## 補題と証明

### 記号（二重化 $Y(X)$）
$X$ を $M_3$ 空間で、**疎集合の可算和**であるもの（$X=\emptyset$ を許す）とする。疎集合とは、閉包の内部が空である集合をいう。互いに素な疎集合 $X_n$ で $X=\bigcup_{n\in\mathbb N}X_n$ と書く（疎集合の部分集合は疎なので、互いに素にできる）。$X$ は $T_1$ で、孤立点を持たない（孤立点を含む集合は疎でないため）。

$Y:=X\times\{0,1\}$ とする。$U$ が $X$ の開集合、$N\subseteq X$ が疎集合のとき
$$W(U,N):=(U\times\{0\})\cup((U\setminus N)\times\{1\})$$
とおく。$G\subseteq Y$ が開であるとは、全ての $(x,0)\in G$ に対し、$x\in U$ と $W(U,N)\subseteq G$ を満たす $U,N$ があることとする。$I:=X\times\{1\}$、$M:=X\times\{0\}$ とする。

### D-L1
- **主張**：上の $Y$ は次を満たす。
  - (a) $Y$ は位相空間で、$M_3$ 空間である。
  - (b) $I$ は $Y$ の孤立点の全体で、稠密である。部分空間 $M$ は $x\mapsto(x,0)$ により $X$ と同相である。
  - (c) $f:X\to Z$ が、clopen 開基を持つ距離空間 $Z$ への連続単射ならば、$Y$ にも、clopen 開基を持つ距離空間への連続単射がある。
  - (d) $E'\subseteq X$、$E:=E'\times\{1\}$ とすると、$\operatorname{cl}_YE\setminus E=\operatorname{cl}_X\operatorname{int}_X\operatorname{cl}_XE'\times\{0\}$。
  - (e) $\delta'(I)=I$。とくに $\delta'^\infty(I)=I$ で、$X\ne\emptyset$ なら $\delta'^\infty(I)\ne Y$。
- **依存**：なし。
- **証明**：
  1. 位相であること。$\emptyset,Y$ と任意の和は明らかに条件を満たす（条件は各点で一つの $W(U,N)$ を要求するだけである）。有限交叉は $W(U,N)\cap W(V,N')=W(U\cap V,N\cup N')$ と、疎集合の有限和が疎であることによる。
  2. $W(U,N)$ は開である（その中の $(u,0)$ には $W(U,N)$ 自身がとれる）。$I$ の各一点集合は、条件が空になるので開である。
  3. $T_1$。$Y\setminus\{(x,1)\}$：点 $(x',0)$ に対し $W(X,\{x\})$ がとれる（$\{x\}$ はある $X_n$ に含まれ疎）。$Y\setminus\{(x,0)\}$：点 $(x',0)$, $x'\ne x$ に対し、$x$ を含まない開集合 $U\ni x'$ をとり（$X$ は $T_1$）、$W(U,\emptyset)$ とする。
  4. (b)。$U$ が空でない開集合なら $U\setminus N\ne\emptyset$ なので、$W(U,N)$ は $I$ と交わる。よって $M$ の点は孤立点でなく、$I$ は稠密である。$W(U,N)\cap M=U\times\{0\}$ と、開集合の定義から、$M$ は $X$ と同相である。
  5. 層化。$S$ を $X$ の層化写像 $U\mapsto(U_n)$ とする（単調で $U=\bigcup U_n=\bigcup\operatorname{cl}U_n$）。$Y$ の開集合 $G$ に対し $G^0:=\{x:(x,0)\in G\}$ は $X$ の開集合である（開の定義より）。$V_n:=(G^0)_n$ とし、
     $$G_n:=\bigl((V_n\times\{0,1\})\cap G\bigr)\cup S_n(G),\qquad S_n(G):=\{(x,1)\in G:x\in X_0\cup\dots\cup X_n\}$$
     とおく。$V_n\times\{0,1\}=W(V_n,\emptyset)\cup(V_n\times\{1\})$ は開なので、$G_n$ は開である。
  6. $S_n(G)$ は閉である。$N:=X_0\cup\dots\cup X_n$ は疎で、$W(X,N)$ は $S_n(G)$ と交わらないので、$M$ の点は閉包に入らない。$I$ の点は孤立点である。
  7. $\operatorname{cl}G_n\subseteq G$。6 より $S_n(G)$ の閉包は $G$ に含まれる。$(V_n\times\{0,1\})\cap G$ の閉包の点で、この集合に属さないものは $M$ の点 $(x,0)$ である。$x\in U$ である全ての開集合 $U$ で $W(U,\emptyset)$ が $V_n\times\{0,1\}$ と交わるので、$x\in\operatorname{cl}_XV_n\subseteq G^0$。よって $(x,0)\in G$。
  8. $\bigcup_nG_n=G$。$(x,0)\in G$ なら $x\in G^0=\bigcup V_n$。$(x,1)\in G$ なら $x$ はある $X_n$ に属し、$(x,1)\in S_n(G)$。7 と合わせて $G=\bigcup G_n=\bigcup\operatorname{cl}G_n$。$G\subseteq H$ なら $V_n(G)\subseteq V_n(H)$、$S_n(G)\subseteq S_n(H)$ なので単調である。(a) が示された。
  9. (c)。$T:=\{0\}\cup\{1/(n+1):n\in\mathbb N\}\subseteq\mathbb R$ とし、$h(x,0):=(fx,0)$、$h(x,1):=(fx,1/(n+1))$（$x\in X_n$）とする。$h$ は単射で、$Z\times T$ は clopen 開基を持つ距離空間である。$I$ の点は孤立点なので、連続性は $(x,0)$ だけ調べればよい。$B$ を $fx$ の開近傍、$\varepsilon>0$ とし、$N:=\bigcup\{X_n:1/(n+1)\ge\varepsilon\}$（有限和なので疎）とすると、$h(W(f^{-1}B,N))\subseteq B\times(T\cap[0,\varepsilon))$。
  10. (d)。$R:=\operatorname{cl}_X\operatorname{int}_X\operatorname{cl}_XE'$ とする。$\operatorname{cl}_YE\setminus E$ は $M$ に含まれる（$I$ の点は孤立点）。$(x,0)\in\operatorname{cl}_YE$ は、「$x\in U$ である全ての開集合 $U$ と全ての疎集合 $N$ で $(U\setminus N)\cap E'\ne\emptyset$」、すなわち「全ての開近傍 $U$ で $U\cap E'$ が疎でない」と同値である。
  11. $x\in R$ なら、$x$ の開近傍 $U$ に対し $O:=U\cap\operatorname{int}\operatorname{cl}E'$ は空でない開集合で、$O\subseteq\operatorname{cl}(E'\cap O)$。よって $U\cap E'$ は疎でない。$x\notin R$ なら、$U:=X\setminus R$ とする。空でない開集合 $O\subseteq\operatorname{cl}(U\cap E')$ があれば $O\subseteq\operatorname{int}\operatorname{cl}E'\subseteq R$ で、$O$ は $U\cap E'$ と交わるので $U\cap R\ne\emptyset$ となり矛盾する。よって $U\cap E'$ は疎である。(d) が示された。
  12. (e)。$E\subseteq I$、$p\notin I$、$p\in\operatorname{cl}E\subseteq I\cup\{p\}$ とする。(d) より、正則閉集合 $R$ が $R\times\{0\}=\{p\}$ を満たす。$R\ne\emptyset$ なら $R$ は空でない開集合を含み、$X$ は $T_1$ で孤立点を持たないので、$R$ は無限集合である。矛盾。∎

### D-L2
- **主張**：$X$ と $Y=Y(X)$ を上の通りとし、$A_H$ は [L-0188] の定義とする。このとき
  $$A_H(Y)=(A_H(X)\times\{0\})\cup(X\times\{1\}).$$
  したがって、$Y$ が $M_1$ であることと、$X$ が $M_1$ であることは同値である。
- **依存**：[D-L1]、[L-0321]、[L-0281](1)。
- **証明**：
  1. $(x,1)\in A_H(Y)$。一元族 $\{\{(x,1)\}\}$ は開集合の CP 族で、$(x,1)$ の証人になる。
  2. $(\supseteq)$。$r(x,i):=(x,0)$ は $Y\to M$ のレトラクションで、開集合 $U\subseteq X$ に対し $r^{-1}(U\times\{0\})=U\times\{0,1\}$ が開なので連続である（[D-L1](b)）。$Y\setminus M=I$ は孤立点からなるので、[L-0321] より $A_H(M)\subseteq A_H(Y)$。$M\cong X$ である。
  3. $(\subseteq)$ の準備。$(p,0)\in A_H(Y)$ とし、証人を $\mathcal W$（$Y$ の開集合の CP 族）とする。$W\in\mathcal W$ に対し $E_W:=\{u:(u,1)\in W\}$、$V_W:=\operatorname{int}_X\operatorname{cl}_XE_W$ とおく。$\{V_W\}$ は $X$ の開集合の族である。
  4. $(u,0)\in W$ なら $u\in V_W$。$u\in U$、$W(U,N)\subseteq W$ をとると $E_W\supseteq U\setminus N$。疎集合の補集合は稠密なので $U\subseteq\operatorname{cl}E_W$、よって $U\subseteq V_W$。
  5. $\mathcal S\subseteq\mathcal W$ とする。$x\in\operatorname{cl}_X\bigcup_{W\in\mathcal S}V_W$ ならば $(x,0)\in\operatorname{cl}_Y\bigcup\mathcal S$。$x\in U$ を満たす任意の $W(U,N)$ に対し、ある $W\in\mathcal S$ で $O:=U\cap V_W\ne\emptyset$。$O\setminus\operatorname{cl}N$ は空でない開集合で $\operatorname{cl}E_W$ に含まれるので、$E_W$ と交わる。その点 $u$ について $(u,1)\in W\cap W(U,N)$。
  6. $(x,0)\in\operatorname{cl}_YW$ ならば $x\in\operatorname{cl}_XV_W$。対偶を示す。$x\notin\operatorname{cl}V_W$ とし、$U:=X\setminus\operatorname{cl}V_W$、$N:=U\cap E_W$ とする。$N$ は疎である。実際、空でない開集合 $O\subseteq\operatorname{cl}N$ があれば、$O$ は $N\subseteq U$ と交わるので $O\cap U\ne\emptyset$ であり、$O\cap U\subseteq\operatorname{int}\operatorname{cl}E_W=V_W$ となって $U\cap V_W=\emptyset$ に反する。そして $W(U,N)\cap W=\emptyset$ である。$I$ の側は $N$ の定義から、$M$ の側は 4 から分かる。
  7. $\{V_W:W\in\mathcal W\}$ は CP 族である。部分族の各元に $W$ を一つずつ選んで $\mathcal S$ とする。$x\in\operatorname{cl}\bigcup_{\mathcal S}V_W$ なら、5 より $(x,0)\in\operatorname{cl}\bigcup\mathcal S$。$\mathcal W$ の CP 性より、ある $W\in\mathcal S$ で $(x,0)\in\operatorname{cl}W$。6 より $x\in\operatorname{cl}V_W$。逆の包含は常に成り立つ。
  8. 全ての $W\in\mathcal W$ で $p\in\operatorname{cl}V_W$（$(p,0)\in\operatorname{cl}W$ と 6）。$p$ の開近傍 $O$ に対し、正則性より $\operatorname{cl}O'\subseteq O$ となる開近傍 $O'$ をとる。$W\subseteq O'\times\{0,1\}$ となる $W\in\mathcal W$ があり、$E_W\subseteq O'$ なので $V_W\subseteq\operatorname{cl}O'\subseteq O$。7 と合わせて $p\in A_H(X)$。
  9. 1、2、8 で等式が示された。よって $K_H(Y)=K_H(X)\times\{0\}$。$X$、$Y$ はともに $M_3$（[D-L1](a)）なので、[L-0281](1) より同値が出る。∎

### D-L3（台帳補題の直接の系。新規とは主張しない）
- **主張**：$Y$ を $M_3$ 空間、$I$ を孤立点の全体で稠密とし、$M:=Y\setminus I$ が部分空間として $M_1$ ならば、$Y$ は $M_1$ である。
- **依存**：[L-0005]、[L-0375](3)、[L-0281](1)。
- **証明**：
  1. $M$ は $M_3$（[L-0005]）で $M_1$ なので、$A_H(M)=M$（[L-0281](1)）。
  2. [L-0375](3) を $E=I$ に適用する。$\operatorname{cl}I=Y$ より $F=Y\setminus I=M$ なので、$M=A_H(M)\subseteq A_H(Y)$。
  3. $I$ の点 $d$ は、族 $\{\{d\}\}$ により $A_H(Y)$ に属する。よって $K_H(Y)=\emptyset$ で、[L-0281](1) より $Y$ は $M_1$。∎

## 目標の証明（または反例）

### 1. P4-M の反例
**$Y=Y(\mathbb Q)$**。$X=\mathbb Q$ は距離化可能なので $M_3$ で、一点集合が疎なので疎集合の可算和である。包含 $\mathbb Q\to\mathbb Q$ の行き先は clopen 開基を持つ距離空間である。[D-L1] より、$Y(\mathbb Q)$ は次を満たす。

- 可算な $M_3$ 空間で、$\mathfrak S$ に属する。
- 孤立点全体 $I$ は稠密である。
- $\delta'^\infty(I)=I\ne Y$。

よって P4-M は偽である。これはブリーフィングの $Z=\mathbb Q\cup\mathbb Q'$ の定義と同じ形の空間であり、$M_3$ 性は文献を使わずに [D-L1] で示した。

**非可算な反例 $Y(\mathbb Q\times 2^{\mathbb N})$**。$X=\mathbb Q\times2^{\mathbb N}$ は距離化可能で clopen 開基を持ち、疎集合 $\{q\}\times2^{\mathbb N}$ の可算和である。同じく [D-L1] が使える。残り $Y\setminus\delta'^\infty(I)=M\cong X$ は非可算な可分距離空間なので、$\sigma$-離散でない（可分距離空間の離散部分集合は可算である）。したがって「残りが $\sigma$-離散なので [L-0266](2) が使える」という修正版も、この例では仮定が満たされない。

どちらの $Y$ も、[D-L3]（または [D-L2]）により $M_1$ である。**最終の標的の反例ではない。**

### 2. 最終の標的
未達である。分かったことは次の通り。

- [D-L1](d) より、$Y(X)$ では全ての $E\subseteq I$ で $\operatorname{cl}E\setminus E$ は $M\cong X$ の正則閉集合であり、$E=I$ で $M$ 全体になる。
- [D-L2] より、$Y(X)$ に対する $\Psi_{\mathfrak S}$ の成否は、$X$ の $M_1$ 性と同じである。
- したがって $\Psi_{\mathfrak S}$ からは、次の (★) が出る。

  (★)「clopen 開基を持つ距離空間への連続単射を持つ $M_3$ 空間で、疎集合の可算和であるものは、全て $M_1$ である。」

## 行き詰まった箇所

- **必要だが示せなかった主張**：上の (★)。この草稿の方法では示せなかった。$Y(X)$ の側で $I$ の部分集合を使って得られるのは $X$ 自身の CP 族（[D-L2] の $V_W$）であり、止まった段は「$X$ の点 $p$ の CP 開族を $X$ の仮定だけから作る」ところである。
- (★) から $\Psi_{\mathfrak S}$ が出るかどうかは分からない。とくに、$X\times\mathbb Q$（$\mathbb Q$ 倍で疎集合の可算和になる）の $M_1$ 性から $X$ の $M_1$ 性が出るかどうかは、調べきれていない。射影 $X\times\mathbb Q\to X$ が閉写像でないので、CP 族をそのまま移す段が通らなかった。
- [L-0234](3) は $K_H(X)$ が第一類であることを述べるが、$X$ 自身が疎集合の可算和のときは、この性質からは $K_H(X)$ の制限が得られない。

## 探索の記録

- 二進木の節点を孤立点、Cantor 集合を残りとし、「節点の疎集合」を例外にする空間も考えた。[D-L1] の $X=\mathbb Q\times2^{\mathbb N}$ で非可算の場合が出るので、記載しなかった。
- 二重化を、疎集合の可算和でない $X$（例：$2^{\mathbb N}$）にそのまま使うと、$I$ が閉集合の可算和にならない。Baire の範疇定理により、$Y$ は層状にならない。このため仮定を置いた。
- 到達の作用素に「$\operatorname{cl}E\setminus E$ の $A_H$」を加える案。$E=I$ で残り全体 $M$ になるので、[D-L3] の形に帰着した。$M$ が一般の $M_3$ 空間の場合は、この案では進まなかった。
- 文献との関係：二重化の形は、ブリーフィングの Gruenhage–Tamano の例 [要確認] に合わせた。台帳一覧を「疎・nowhere・第一類・meager・レトラク」で検索した範囲では、[D-L2] と同じ主張は見つからない。全文の網羅はしていない。

## 形式化メモ

- [D-L1](a)(b)(e) は、`TopologicalSpace (X × Bool)` を直接定義すれば書ける。`IsNowhereDense` と `IsMeagre` を Mathlib で使う想定だが、宣言名の存在は今回検索していない。
- P4-M の否定だけなら $X=\mathbb Q$ で足りる。層化は `Proj.IsM3` の形に直接書き下せる（段 5 の $G_n$）。
- [D-L2] の $(\supseteq)$ は [L-0321]（形式検証済み）をそのまま使える。$(\subseteq)$ は `interior (closure E)` の初等的な操作だけである。
- [D-L3] は [L-0375] と [L-0281] の形式化を待つ。
