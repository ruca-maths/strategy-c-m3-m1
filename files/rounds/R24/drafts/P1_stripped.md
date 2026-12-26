# 草稿 R24-P1

## 結果の分類
失敗報告

目標「空でない全ての $Y\in\mathfrak S$ で $A_H(Y)\neq\emptyset$」は、証明も反証もできなかった。下の D-L1・D-L2 は補助的な小補題で、目標を前進させたとは主張しない。D-L1 は判定条件の言い換え、D-L2 は一つの素朴な近道への反例である。

## 目標（明示形）と SPEC との関係
$$\forall\,(Y,\tau):\ Y\neq\emptyset,\ Y \text{ は } M_3,\ \exists \text{ clopen 開基を持つ距離空間 } Z \text{ と連続単射 } h:Y\to Z\ \Longrightarrow\ A_H(Y)\neq\emptyset .$$
[L-0288]（非形式検証済み）により、SPEC §1 の肯定命題 $(P)$ と同値である。

## 概略（5〜10行）
- $h$ から、点 $p$ に縮む clopen 集合の減少列 $B_n$（$\bigcap_nB_n=\{p\}$）が取れる。ただし $B_n$ は $p$ の近傍基とは限らない。
- D-L1：非孤立点 $p$ では、$p\in A_H(Y)$ は「各円環 $A_n=B_n\setminus B_{n+1}$ に単一 CP 開族 $\mathcal M_n$ を取り、全体が $p$ の π ネットになる」ことと同値である。元の閉包が $p$ を含むことは要らない。
- 各 $A_n$ に $\sigma$-CP の族があるとき、$A_n$ ごとに有限個の層を選ぶと単一 CP になる。しかし、必要な元を含む層の番号が $n$ 以下になることは示せなかった。
- D-L2：CP な閉族の内部を、CP な開族で π 細分することは、$\mathbb R$ でも一般にはできない。
- 反例の候補は構成していない。

## 補題と証明

記法：開集合族 $\mathcal L$ が $p$ の **π ネット** であるとは、全ての元が空でなく、$p$ の任意の開近傍がある $L\in\mathcal L$ を含むことをいう。CP は単一の閉包保存を指す。

### D-L1
- 主張: $X$ を位相空間、$p\in X$ を非孤立点（$\{p\}$ が開でない）とする。$B_0=X\supseteq B_1\supseteq\cdots$ を clopen 集合の列で $\bigcap_nB_n=\{p\}$ となるものとし、$A_n:=B_n\setminus B_{n+1}$ とおく。このとき次は同値である。
  (a) $p\in A_H(X)$。
  (b) 各 $n\in\mathbb N$ に、$A_n$ に含まれる開集合の CP 族 $\mathcal M_n$（空族を許す）があり、$\mathcal M:=\bigcup_n\mathcal M_n$ が $p$ の π ネットである。
- 依存: [L-0276]、[L-0188]
- 証明:
  1. $A_n$ は clopen で $p\notin A_n$、$A_n$ は互いに素で、$\bigcup_nA_n=X\setminus\{p\}$ である。[$B_0=X$、$\bigcap B_n=\{p\}$]
  2. clopen 集合 $A$ と任意の $S\subseteq X$ について $\operatorname{cl}(S\cap A)=\operatorname{cl}S\cap A$ である。[標準: $A$ が開なので $\supseteq$、$A$ が閉なので $\subseteq$]
  3. (a)⇒(b)。[L-0276](ii) の族 $\mathcal L$ を取り、$\mathcal M_n:=\{L\cap A_n: L\in\mathcal L,\ L\cap A_n\neq\emptyset\}$ とおく。
  4. $\mathcal M_n$ は CP である。部分族を $\{L\cap A_n:L\in\mathcal L'\}$（$\mathcal L'\subseteq\mathcal L$）と書き、$x\in\operatorname{cl}\bigcup_{L\in\mathcal L'}(L\cap A_n)$ とする。2 より $x\in A_n$ かつ $x\in\operatorname{cl}\bigcup\mathcal L'$。1 より $x\neq p$。[L-0276](ii-2) より $x\in\operatorname{cl}L$ となる $L\in\mathcal L'$ がある。2 より $x\in\operatorname{cl}(L\cap A_n)$。逆の包含は常に成り立つ。
  5. $\mathcal M$ は π ネットである。$p\in O$ を開とし、[L-0276](ii-1) で $L\subseteq O$ を取る。$L$ は空でない開集合で、$\{p\}$ は開でないので $L\neq\{p\}$。1 より、ある $n$ で $L\cap A_n\neq\emptyset$ であり、$L\cap A_n\subseteq O$。
  6. (b)⇒(a)。$\mathcal M$ の空でない元の全体は (ii-1) を満たす（π ネットの定義）。
  7. (ii-2) を示す。$\mathcal L'\subseteq\mathcal M$、$x\neq p$、$x\in\operatorname{cl}\bigcup\mathcal L'$ とする。$x\notin B_N$ となる $N$ がある。$X\setminus B_N$ は $x$ の開近傍で、$n\ge N$ の $A_n$ と交わらない。よって $x\in\operatorname{cl}\bigcup_{n<N}\bigcup(\mathcal L'\cap\mathcal M_n)$。$N=0$ のときは $B_0=X$ なので起こらない。有限和の閉包は閉包の和なので、ある $n<N$ で $x\in\operatorname{cl}\bigcup(\mathcal L'\cap\mathcal M_n)$。$\mathcal M_n$ は CP だから、$x\in\operatorname{cl}L$ となる $L\in\mathcal L'$ がある。
  8. [L-0276] より $p\in A_H(X)$。∎

**$Y\in\mathfrak S$ への適用。** $h:Y\to Z$ を連続単射とする。$Z$ の clopen 開基から、$h(p)\in C_n$ かつ $C_n$ が $h(p)$ 中心の半径 $1/(n+1)$ の球に含まれる clopen 集合 $C_n$ を取る。$B_0:=Y$、$n\ge1$ で $B_n:=h^{-1}(C_1\cap\dots\cap C_n)$ とおく。$h$ の単射性から $\bigcap_nB_n=\{p\}$ なので、D-L1 の仮定が満たされる。$p$ が孤立点なら、$\{\{p\}\}$ により $p\in A_H(Y)$ である。

### D-L2
- 主張: 通常の位相の $\mathbb R$ に、空でない内部を持つ閉集合の CP 族 $\mathcal Q=\{Q_j:j\ge1\}$ で、次を満たすものがある。どの CP 開族 $\mathcal L$ も、「全ての $j$ で、ある空でない $L\in\mathcal L$ が $L\subseteq\operatorname{int}Q_j$」を満たさない。
- 依存: なし
- 証明:
  1. $Q_j:=\{0\}\cup[1/(2j+1),1/(2j)]$ とおく。区間は互いに素で、$0$ 以外の点の近くでは局所有限である。
  2. $J$ を添字の部分集合とする。$x\neq0$ が $\bigcup_{j\in J}Q_j$ の閉包に入れば、1 の局所有限性より、ある $j\in J$ で $x\in Q_j$。$x=0$ で $J\ne\emptyset$ なら、全ての $Q_j$ が $0$ を含む。$J=\emptyset$ は自明である。よって $\mathcal Q$ は CP である。
  3. $\operatorname{int}Q_j=(1/(2j+1),1/(2j))\ne\emptyset$。
  4. 条件を満たす CP 開族 $\mathcal L$ があるとする。各 $j$ で $L_j\in\mathcal L$（$\emptyset\ne L_j\subseteq\operatorname{int}Q_j$）を選ぶ。$\{L_j\}$ は CP 族の部分族なので CP である。
  5. $\emptyset\ne L_j\subseteq(0,1/(2j))$ より $0\in\operatorname{cl}\bigcup_jL_j$。一方、$\operatorname{cl}L_j\subseteq[1/(2j+1),1/(2j)]\not\ni0$ である。矛盾。∎

**意味。** 閉 $\sigma$-CP 準基の内部を、層ごとに CP な開族へ π 細分するという一般的な手順は使えない。一点 $p$ の CP 閉近傍基 [L-0182] に限った π 細分の可否は、この反例では扱っていない。その可否は [L-0276] により $p\in A_H$ と同値なので、易しくはならない。

## 目標の証明（または反例）
なし。証明も反例も得られていない。

## 行き詰まった箇所（あれば）
**試した道筋。** $Y\in\mathfrak S$、$p$ は非孤立点、$B_n,A_n$ は上の通りとする。[L-0005] より $A_n$ は $M_3$ で、$A_n$ は clopen である。D-L1 により、要るのは各 $A_n$ に CP 開族を一つずつ取ることだけである。

**足りないもの（自己完結した形）。**
> (G) $Y\in\mathfrak S$、$p\in Y$ を非孤立点とする。このとき、各 $n$ に $A_n$ の開集合からなる CP 族 $\mathcal M_n$ があり、$\bigcup_n\mathcal M_n$ は $p$ の π ネットである。

D-L1 より、(G) は「$p\in A_H(Y)$」と同値なので、(G) そのものは新しい足場ではない。

**どこで壊れるか。**
- $A_n$ に $\sigma$-CP の開族 $\bigcup_k\mathcal B_{n,k}$ があるとすると（たとえば $A_n$ が $M_1$ の場合）、$\mathcal M_n:=\bigcup_{k\le n}\mathcal B_{n,k}$ は CP である。
- しかし、開近傍 $O$ に対し、$O\cap A_n$ に含まれる元を持つ層の番号 $k$ が $n$ 以下になる $n$ があるとは言えない。必要な $k$ は $O$ と $n$ の両方に依存しうる。
- なお、各 $A_n$ が $M_1$ の場合は、$Y\setminus\{p\}$ の全点が $A_H$ に入るので、[L-0183] で $p\in A_H(Y)$ が出る（[L-0174] の一点の場合と整合する）。したがって難点は、この対角化そのものではなく、$A_H(Y)=\emptyset$ の型では $A_n$ の中に出発点となる CP 族が一つも保証されないことにある。

**ブリーフィングの問い（$Z$ の clopen 集合が開基でないことの影響）。** この道筋で $Z$ から得られたのは、「$p$ 以外の点で局所有限な円環分割」だけである。円環の内部の位相については、何の情報も得られなかった。

**未解決のまま残した問い。** $M_3$ 空間の点 $p$ に $\sigma$-CP な開 π ネット（$p\in\operatorname{cl}L$ は仮定しない）があるとき、$p\in A_H$ となるか。[L-0286] は $p\in\operatorname{cl}L$ を仮定しており、外せるかは示せなかった（真偽は不明）。$G_n$ で切る方法（[L-0279]）は、$p\notin\operatorname{cl}L$ の元を空にしうるので、そのままでは使えない。

## 探索の記録（短く）
- 閉 $\sigma$-CP 準基 [L-0146] の内部を CP 開族で π 細分する：D-L2 の反例で、一般形は偽。
- Baire 型の議論（ある層 $\mathcal B_{\le k}$ が開集合 $V$ 上で π 基をなせば $V\subseteq A_H$）：第一類の場合には、そのような $V,k$ があるとは言えない。[L-0236](1) より、残る型はちょうど第一類である。
- σ-離散閉ネットワーク [L-0035] と離散開拡大で、局所的な問題に分ける：各ネットワーク元の周りで同じ π 細分の問題が再び現れ、解けなかった。

## 形式化メモ
- D-L1 は [L-0276] の Lean 化の後なら短い。要るのは、`IsClopen` と閉包の交換、有限和の `closure` の分配である。
- D-L2 は $\mathbb R$ の初等的な議論で、行き止まりの記録として残せば足り、形式化の優先度は低い。
