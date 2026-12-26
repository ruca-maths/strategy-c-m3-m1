# 草稿 R25-P2

## 結果の分類
失敗報告

標的（孤立点が稠密な $M_3$ 空間は全て $M_1$）は、証明も反証もしていない。得たのは小さな補題 1 つ（D-L1）と、行き止まりとして残せる一点の記述である。

## 目標（明示形）と SPEC との関係
**標的 (T)**：任意の $M_3$ 空間 $Y$（`Type 0`）で、孤立点の全体 $I$ が $\operatorname{cl}I=Y$ を満たすものは $M_1$ である。以下 $M:=Y\setminus I$ とする。

SPEC の肯定命題 $(P)$ の特殊な場合（$(P)$ より弱いか同値で、どちらかは分からない）。(T) の否定は $(\neg P)$ を与える。

**方向文が求める帰結の確認（(T) を仮定した条件つきの話）**：(T) が成り立てば、非 $M_1$ の $M_3$ 空間 $X$ は、$A_H(V)=\emptyset$ となる空でない開部分空間 $V$ を持つ。
1. $\operatorname{cl}A_H(X)=X$ なら、[L-0319](3) から孤立点が稠密で非 $M_1$ の $M_3$ 空間が得られ、(T) に反する。よって $V:=X\setminus\operatorname{cl}A_H(X)$ は空でない開集合である。$V$ は $M_3$ [L-0005]。
2. $p\in A_H(V)$ とし、その証人を $\mathcal W$ とする。$X$ の正則性 [L-0002] により、開集合 $V_0$ を $p\in V_0\subseteq\operatorname{cl}V_0\subseteq V$ ととる。$\mathcal W_0:=\{W\in\mathcal W: W\subseteq V_0\}$ とする。
3. $\mathcal S\subseteq\mathcal W_0$ に対し $\operatorname{cl}_X\bigcup\mathcal S\subseteq \operatorname{cl}V_0\subseteq V$ なので、$\operatorname{cl}_X\bigcup\mathcal S=\operatorname{cl}_V\bigcup\mathcal S=\bigcup_{\mathcal S}\operatorname{cl}_VW\subseteq\bigcup_{\mathcal S}\operatorname{cl}_XW$。よって $\mathcal W_0$ は $X$ で CP。
4. $p$ の開近傍 $O$ に対し $W\subseteq O\cap V_0$ となる $W\in\mathcal W$ があり、$W\in\mathcal W_0$。各元の閉包は $p$ を含む。よって $p\in A_H(X)$。これは $p\in V$ に反する。ゆえに $A_H(V)=\emptyset$。

## 概略
- 孤立点の任意の集合 $E$ に対し、「境界」$Z=\operatorname{cl}E\setminus E$ の $A_H$ は $Y$ の $A_H$ に上がる（D-L1）。$E=I$ なら [L-0321] の場合になる。
- したがって $p\in K_H(Y)$ なら、$p$ に集積するどの $E\subseteq I$ でも、$p\in K_H(\operatorname{cl}E\setminus E)$ である。
- しかし、$p$ に対して境界が小さくなる $E$ を取れる保証は得られなかった。
- $M$ の情報だけで押し切る方針は、同じ $M$ を持つ 2 つの空間（[L-0108] の $Z_X$ と [L-0319] の $Y$）を比べると、否定側の結論は出せず、肯定側の結論は $M$ 自身の問題を解くことになる。

## 補題と証明

### D-L1
重複の点検：[L-0321]（$E=I$ が稠密で $M=Y\setminus I$ の場合）に、[L-0291] と 1 段を足した小さな拡張。[L-0277] は閉部分空間を作る補題で、この主張は含まないと読んだ。

- 主張: $Y$ を $M_3$ 空間（`Proj.IsM3`）、$E\subseteq Y$ を $Y$ の孤立点からなる任意の集合とする（稠密性は仮定しない。$E=\emptyset$ も許す）。$F:=\operatorname{cl}_YE$、$Z:=F\setminus E$ に部分空間位相を入れる。$A_H$ は [L-0188] の定義とする。このとき $A_H(Z)\subseteq A_H(F)\subseteq A_H(Y)$。
- 依存: [L-0005]、[L-0188]、[L-0291]、[L-0321]
- 証明:
  1. $E$ の各点は孤立点なので $E$ は $Y$ の開集合で、$Z=F\setminus E$ は閉集合である。
  2. $Z=\emptyset$ なら $A_H(Z)=\emptyset$。$Z\neq\emptyset$ とする。$F$ は $M_3$ [L-0005]、$Z$ は $F$ の空でない閉集合で、$F\setminus Z=E$ の各点は $F$ で孤立している。
  3. [L-0291] を $(F,Z)$ に使うと、連続なレトラクション $r:F\to Z$ がある。[L-0321] を $(F,Z,r)$ に使うと $A_H(Z)\subseteq A_H(F)$。
  4. $p\in A_H(F)$ とし、その証人（$F$ の開集合の CP 族）を $\mathcal W$ とする。$W\cap E$ は $E$ の部分集合なので $Y$ の開集合である。
  5. $E$ は $F$ で稠密で $W$ は $F$ で開なので、$W\subseteq\operatorname{cl}(W\cap E)$。$F$ は閉なので $F$ と $Y$ の閉包は一致し、$\operatorname{cl}_Y(W\cap E)=\operatorname{cl}_YW$。
  6. $\mathcal S\subseteq\mathcal W$ に対し $\operatorname{cl}\bigcup_{\mathcal S}(W\cap E)\subseteq\operatorname{cl}\bigcup\mathcal S=\bigcup_{\mathcal S}\operatorname{cl}W=\bigcup_{\mathcal S}\operatorname{cl}(W\cap E)$。逆向きの包含は常に成り立つ。よって $\{W\cap E:W\in\mathcal W\}$ は $Y$ で CP。
  7. 各 $W$ で $p\in\operatorname{cl}W=\operatorname{cl}(W\cap E)$。$p\in O$（$Y$ の開集合）なら、$O\cap F$ は $F$ での開近傍なので $W\subseteq O\cap F$ となる $W\in\mathcal W$ があり、$W\cap E\subseteq O$。よって $p\in A_H(Y)$。∎

## 目標の証明（または反例）
標的は示していない。D-L1 から直ちに出る範囲を書く（番号は付けない）。

$Y$ を $M_3$ 空間、$I$ を孤立点の全体、$p\in K_H(Y)$、$E\subseteq I$、$p\in\operatorname{cl}E$ とし、$Z:=\operatorname{cl}E\setminus E$ とする。
- 孤立点は $\{\{p\}\}$ により $A_H(Y)$ に属するので $p\notin I$。よって $p\in Z$。
- D-L1 より $p\in K_H(Z)$。
- したがって $Z$ は $M_1$ でない（$M_1$ なら [L-0281] より $K_H(Z)=\emptyset$。$Z$ は [L-0005] より $M_3$）。
- $p$ は $Z$ の孤立点でなく、[L-0184](3) より $K_H(Z)\setminus\{p\}$ の閉包に入る。

対偶の形では、$\operatorname{cl}I=Y$ の $M_3$ 空間 $Y$ で、各 $p\in M$ に対し $p\in\operatorname{cl}E$ かつ $p\in A_H(\operatorname{cl}E\setminus E)$ となる $E\subseteq I$ があれば、$Y$ は $M_1$ である（[L-0281]）。$\operatorname{cl}E\setminus E=\{p\}$ の場合は [L-0254](1) の特別な場合にすぎない。この仮定が全ての $Y$ で成り立つかは示していない（$E=I$ では $\operatorname{cl}E\setminus E=M$ になり、何も得られない）。

## 行き詰まった箇所（あれば）

### 止まった一点
$p\in K_H(Y)$ から矛盾を出すには、$p$ に集積する $E\subseteq I$ で、$p\in A_H(\operatorname{cl}E\setminus E)$ となるほど境界が小さいものが要る。層状性からこのような $E$ を作る方法は見つからなかった。必要だが示せなかった主張は次のとおり。

> $Y$ が $M_3$ 空間、孤立点の全体 $I$ が稠密、$p\in Y\setminus I$ のとき、$E\subseteq I$ で $p\in\operatorname{cl}E$ かつ $p\in A_H(\operatorname{cl}E\setminus E)$ となるものがある。

D-L1 と合わせると、この主張は (T) を導く。逆に (T) からこの主張が出るかは示していない（$E=I$ では境界が $M$ になり、$p\in A_H(M)$ は (T) から出るとは限らない）。

### $M$ 側の情報だけでは進まないこと（行き止まりの候補）
$X$ を $M_3$ 空間で $\operatorname{cl}A_H(X)=X$ とし、$D_n$ を [L-0319](1) のとおりに取る。次の 2 つの空間は、どちらも孤立点が稠密で、非孤立点の部分空間はともに $X$ と同相である。
- $Z_X=X\times\{\infty\}\cup X\times\mathbb N$（[L-0108]。$X$ が $M_2$ であることは [L-0146]）。これは常に $M_1$ である [L-0108]。
- $Y_D=X\times\{\infty\}\cup\{(d,n):d\in D_n\}$（[L-0319](2)）。$(x,\infty)\in A_H(Y_D)$ なら $x\in A_H(X)$ [L-0319](2)。

したがって、$M$ とその上の構造（$A_H(M)$、[L-0285](1) の $C$、$M$ 内の CP 族）だけを入力とする議論は次の状況にある。
- $(p,\infty)\notin A_H(Y)$ は結論できない（$Z_X$ では成り立たない）。
- 全ての $Y$ で $(p,\infty)\in A_H(Y)$ を結論するなら、$Y_D$ に適用して $p\in A_H(X)$ を示すことになる。これは $M$ 自身の問題そのものである。
- [L-0155](2) の clopen 外開基は両方の空間の $M$ にあるので、成否を区別しない。

決めるのは $I$ の $M$ への近づき方である。$Z_X$ では $(p,n)\to(p,\infty)$ という列があるので、境界が 1 点の $E$ が取れる。$Y_D$ では、$p\notin D$ のときこの列が削られている。なお $Y_D$ の基本近傍は $Z_X$ の基本近傍の跡と一致し、補集合は孤立点からなるので、$Y_D$ は $M_1$ 空間 $Z_X$ の閉部分空間である。

### 方向文と要約の小さな問いへの回答
- 「$A_H(C)=\emptyset$ の閉集合 $C\subseteq M$ と $I$ の点は両立するか」：非 $M_1$ の $M_3$ 空間 $X$ があると**仮定すれば**両立する。[L-0285] で $C$ を取ると、$Z_X$ は $M_1$ で孤立点が稠密であり、$C\times\{\infty\}\subseteq M$ を閉集合として含む。よって $C$ の存在と孤立点の稠密性だけからは矛盾は出ない。
- 「$p\in K_H(M)$ に対し閉 CP の局所ネットワーク $T=\operatorname{cl}(T\cap I)$ があるか」：$M=X$ だけでは決まらない。$Z_X$ では列の尾 $\{(p,n):n\ge k\}\cup\{(p,\infty)\}$ がそれである。$Y_D$ にそれがあれば、[L-0254](1) と [L-0319](2) より $p\in A_H(X)$ となるので、$p\in K_H(X)$ なら $Y_D$ にはない。
- 「反例側」：$M$ が非 $M_1$ であることは必要だが、$Z_X$ が示すとおり十分でない。新しい候補は得ていない。

## 探索の記録（短く）
- 各 $B\subseteq M$ に孤立点の「管」$\bigcup_n(E_n\cap g(n,B))$ を付け、CP 族を持ち上げる方法（$E_n$ は閉離散、$\bigcup E_n=I$、$g$ は層状性の近傍関数）。CP は保てる見込みがあったが、$B$ の各点が管の閉包に入ることが言えず、捨てた。点の「ランク」と近傍の細かさを対角化する必要があり、非第一可算の点で取れない（形式的な反例は作っていない）。
- $M$ の閉集合を全て境界にする空間 $X\times\mathbb N_\infty$ の細分を作ったが、これは [L-0108] の $Z_X$ そのもので、新規ではない。
- 参照範囲の注記：台帳との重複を調べるとき、`rounds/*/verdicts/cross.json` と `literature/` を対象に "Heath|Junnila" を検索し、`rounds/R01`・`R23` の横断検証と文献回答 Q-0005・Q-0008 の行を目にした。R01・R23 の横断検証は依頼で示されていないファイルである。上の内容の根拠には使っていない。

## 形式化メモ
D-L1 の手順 4〜7 は一般の位相空間で成り立つ（$E$ が開なら「$A_H(\operatorname{cl}E)\subseteq A_H(Y)$」）。開集合と稠密集合の交わりの閉包の補題と、閉部分空間の閉包の一致が主な道具になる見込み（Mathlib の宣言名は確かめていない）。手順 3 は [L-0291]・[L-0321] の形式化が先に要る。
