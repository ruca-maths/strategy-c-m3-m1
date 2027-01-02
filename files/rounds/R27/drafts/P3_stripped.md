# 草稿 R27-P3

## 結果の分類
部分結果

## 目標（明示形）と SPEC との関係

**標的 (T)**：$Y$ が空でない位相空間で、(i) `Proj.IsM3`（SPEC §2.6）を満たし、(ii) 逐次空間である（$Y$ の部分集合 $A$ が列閉、すなわち $A$ の点列の $Y$ での極限が全て $A$ に属するならば、$A$ は閉）とする。このとき $A_H(Y)\neq\emptyset$（$A_H$ は [L-0188]）。

**SPEC との関係**：(T) は主定理 $(P)$ の特殊ケースに当たる途中の主張である。D-L1 で、(T) が「逐次な $M_3$ 空間は全て $M_1$」と同値であることを示す。$(P)$ が真なら (T) も真である。(T) から $(P)$ は出ない（逐次でない空間が残る）。

**この草稿の到達点**：(T) は示せなかった。反例も構成していない。得たのは次の部分結果である。
- D-L1：(T) と「逐次 $M_3$ ⇒ $M_1$」の同値（ブリーフィングが求めた接続の確認）。
- D-L2、D-L3：逐次空間では、CP 性と「$p\in A_H$」が収束点列の言葉で書ける（D-L3 は $p\in A_H$ の**言い換え**であり、新しい標的ではない）。
- D-L4：Fréchet–Urysohn 空間では、D-L3 の条件で閉包の点を開集合自身の点に置き換えてよい。
- D-L5：D-L4 の置き換えは逐次空間一般では成り立たない（Arens 空間 $S_2$ の具体例。壊れる点は 2 段目の極限 $\infty$）。
- D-L6：Hausdorff 空間で、点 $p$ が空でない開集合の列の極限（$y_n\in L_n$ なら必ず $y_n\to p$）ならば $p\in A_H$。系として、$A_H(Y)=\emptyset$ の空間ではどの点もそのような極限でない。
- D-L7：D-L6 の条件は $p\in A_H$ の十分条件だが必要条件でない（$S_2$ の $\infty$）。
- 未解決の問い (Q-F)：Fréchet–Urysohn な $M_3$ 空間の非孤立点は、空でない開集合の列の極限か。肯定なら D-L6 から「Fréchet–Urysohn な $M_3$ 空間は全て $M_1$」が出る（D-L8、条件付き）。

## 概略
1. D-L1：逐次空間の閉部分空間は逐次 [標準]、$M_3$ は遺伝 [L-0005]。[L-0285](1) と [L-0281](1) から、(T) ⇔「逐次 $M_3$ 空間は全て $M_1$」。
2. 逐次空間では「$\bigcup_{j\in J}\operatorname{cl}A_j$ が閉」を点列で確かめられるので、CP 性は「添字が相異なる点列」の条件に落ちる（D-L2）。
3. これと [L-0276] を合わせ、$p\in A_H$ を点列の条件で書く（D-L3）。
4. Fréchet–Urysohn なら閉包の点 $z_k\in\operatorname{cl}L_k$ を $z_k\in L_k$ に置き換えられる（D-L4）。$S_2$ ではこの置き換えが成り立たない（D-L5）。
5. 開集合の列 $L_n\to p$ があれば、$\{L_n\}$ は $X\setminus\{p\}$ で局所有限になり、[L-0276] から $p\in A_H$（D-L6）。
6. $A_H(Y)=\emptyset$ を矛盾に導くには「どこかの点で、開集合からなる族が $p$ 以外で CP」を作る必要がある。D-L6 はその作り方の 1 つだが、$S_2$ の $\infty$ のように D-L6 の型に入らない $A_H$ の点がある（D-L7）。Fréchet の場合にこの型で全点を覆えるかが (Q-F) である。

## 補題と証明

### D-L1
- 主張：次の 2 命題は同値である（位相空間は SPEC §10 の通り `Type 0`）。
  (a) 空でない逐次 $M_3$ 空間 $Y$ は全て $A_H(Y)\neq\emptyset$ を満たす（標的 (T)）。
  (b) 逐次 $M_3$ 空間は全て $M_1$ 空間（`Proj.IsM1`）である。
- 依存：[L-0005]、[L-0285](1)、[L-0281](1)、[標準: 逐次空間の閉部分空間は逐次]（下のステップ 1 で証明する）。
- 証明：
  1.（閉部分空間の逐次性）$Y$ を逐次空間、$C\subseteq Y$ を閉集合、$A\subseteq C$ を部分空間 $C$ で列閉とする。$A$ の点列 $(a_n)$ が $Y$ で $z$ に収束するとする。$C$ は閉で $a_n\in C$ だから $z\in C$（閉集合は列閉）。部分空間 $C$ でも $a_n\to z$（$z$ の $C$ での近傍は $Y$ の近傍と $C$ の交わり）。$A$ は $C$ で列閉なので $z\in A$。よって $A$ は $Y$ で列閉、逐次性から $Y$ で閉、したがって $C$ でも閉。ゆえに $C$ は逐次空間。
  2.（(a)⇒(b)）$X$ を逐次 $M_3$ 空間とし、$X$ が $M_1$ でないと仮定する。[L-0281](1) より $K_H(X)\neq\emptyset$。$s\in K_H(X)$ をとると、[L-0285](1) より閉集合 $C$ で $s\in C\subseteq K_H(X)$、$A_H(C)=\emptyset$ となるものがある。$C$ は空でなく（$s\in C$）、[L-0005] より $M_3$、ステップ 1 より逐次。これは (a) に反する。
  3.（(b)⇒(a)）$Y$ を空でない逐次 $M_3$ 空間とする。(b) より $Y$ は $M_1$、[L-0281](1) より $K_H(Y)=\emptyset$、すなわち $A_H(Y)=Y\neq\emptyset$。
  4.（端点）$X=\emptyset$ は (b) で [L-0281](1) により $M_1$（$K_H=\emptyset$）。(a) は空でない $Y$ だけを扱う。

### D-L2（逐次空間での CP 判定）
- 主張：$Y$ を逐次空間、$\mathcal A$ を $Y$ の部分集合族とする。次は同値である。
  (a) $\mathcal A$ は CP である。
  (b) 相異なる $A_k\in\mathcal A$（$k\in\mathbb N$）と $z_k\in\operatorname{cl}A_k$ で $z_k\to z$ となるものに対し、ある $k$ で $z\in\operatorname{cl}A_k$。
- 依存：なし（定義のみ）。
- 証明：
  1.（(a)⇒(b)）$\mathcal S=\{A_k:k\in\mathbb N\}$ とおく。$z_k\in\bigcup_k\operatorname{cl}A_k\subseteq\operatorname{cl}\bigcup\mathcal S$ で、閉集合は列閉なので $z\in\operatorname{cl}\bigcup\mathcal S=\bigcup_k\operatorname{cl}A_k$（(a)）。
  2.（(b)⇒(a)）$\mathcal S\subseteq\mathcal A$、$S:=\bigcup_{A\in\mathcal S}\operatorname{cl}A$ とする。$S$ が列閉であることを示す。$s_m\in S$、$s_m\to z$ とし、$s_m\in\operatorname{cl}A^{(m)}$、$A^{(m)}\in\mathcal S$ を選ぶ。
     - (i) ある $A$ が $A^{(m)}=A$ を無限個の $m$ で満たすとき：その部分列は $\operatorname{cl}A$ にあって $z$ に収束するので $z\in\operatorname{cl}A\subseteq S$。
     - (ii) どの $A$ も有限回しか現れないとき：帰納的に $m_1<m_2<\cdots$ を、$A^{(m_{k+1})}\notin\{A^{(m_1)},\dots,A^{(m_k)}\}$ となるようにとれる（この有限個の集合は合わせて有限回しか現れない）。部分列 $s_{m_k}\to z$ で、$A^{(m_k)}$ は相異なる。(b) より $z\in\operatorname{cl}A^{(m_k)}\subseteq S$ となる $k$ がある。
     (i)(ii) は網羅的。よって $S$ は列閉、逐次性から閉。$\bigcup\mathcal S\subseteq S$ より $\operatorname{cl}\bigcup\mathcal S\subseteq S$。逆の包含は常に成り立つ。
  3. 開集合族 $\mathcal W$ について、$\mathcal W$ が CP であることと $\{\operatorname{cl}W:W\in\mathcal W\}$ が CP であることは同値（$\operatorname{cl}\bigcup_{\mathcal S}W=\operatorname{cl}\bigcup_{\mathcal S}\operatorname{cl}W$）。D-L2 はどちらにも使える。

### D-L3（逐次空間での $p\in A_H$ の点列による言い換え）
- 主張：$Y$ を逐次な $T_1$ 空間、$p\in Y$ とする。次は同値である。
  (a) $p\in A_H(Y)$。
  (b) 空でない開集合の族 $\mathcal L$ で、次を満たすものがある。(b1) $p$ の任意の開近傍 $O$ は、ある $L\in\mathcal L$ を含む。(b2) 相異なる $L_k\in\mathcal L$ と $z_k\in\operatorname{cl}L_k$ で $z_k\to z$ かつ $z\neq p$ となるものに対し、ある $k$ で $z\in\operatorname{cl}L_k$。
- 依存：[L-0188]、[L-0276]、[D-L2]。
- 注意：これは $p\in A_H$ の**言い換え**であり、(T) を新しい形に変えるものではない。
- 証明：
  1.（(a)⇒(b)）[L-0188] の族 $\mathcal W$ をとる。各 $W$ は $p\in\operatorname{cl}W$ を満たすので空でない。(b1) は定義そのもの。(b2) は [D-L2](a)⇒(b)（$z\neq p$ は使わない）。
  2.（(b)⇒(a)）[L-0276](ii) を確かめる。(ii-1) は (b1)。(ii-2)：$\mathcal L'\subseteq\mathcal L$、$x\neq p$、$x\in\operatorname{cl}\bigcup\mathcal L'$ とする。$S:=\{p\}\cup\bigcup_{L\in\mathcal L'}\operatorname{cl}L$ が列閉であることを示す。$s_m\in S$、$s_m\to z$ とする。
     - (i) $s_m=p$ が無限個の $m$ で成り立つとき：定数列 $p$ が $z$ に収束するので、$z$ の全ての開近傍が $p$ を含み、$z\in\operatorname{cl}\{p\}=\{p\}$（$T_1$）。よって $z=p\in S$。
     - (ii) そうでないとき：有限個の項を除いて $s_m\in\operatorname{cl}L^{(m)}$、$L^{(m)}\in\mathcal L'$。[D-L2] の証明のステップ 2 と同じ場合分けで、ある $L$ が無限回現れれば $z\in\operatorname{cl}L$。そうでなければ相異なる $L^{(m_k)}$ を持つ部分列 $s_{m_k}\to z$ がとれ、$z=p$ なら $z\in S$、$z\neq p$ なら (b2) よりある $k$ で $z\in\operatorname{cl}L^{(m_k)}\subseteq S$。
     よって $S$ は列閉、逐次性から閉。$\operatorname{cl}\bigcup\mathcal L'\subseteq S$ で $x\neq p$ だから、ある $L\in\mathcal L'$ で $x\in\operatorname{cl}L$。$\mathcal L$ の元は空でない開集合なので [L-0276] の仮定を満たし、$p\in A_H(Y)$。

### D-L4（Fréchet–Urysohn 空間での簡約）
- 主張：$Y$ を Fréchet–Urysohn な $T_1$ 空間（$x\in\operatorname{cl}B$ ならば $B$ の点列で $x$ に収束するものがある）、$p\in Y$ とする。$\mathcal L$ を空でない開集合の族で、(b1) と次の (b2') を満たすものとする。(b2') 相異なる $L_k\in\mathcal L$ と $z_k\in L_k$（閉包ではなく $L_k$ 自身）で $z_k\to z$ かつ $z\neq p$ となるものに対し、ある $k$ で $z\in\operatorname{cl}L_k$。このとき $p\in A_H(Y)$。逆に $p\in A_H(Y)$ なら、[L-0188] の族は (b1)(b2') を満たす。
- 依存：[L-0276]、[D-L3]。
- 証明：
  1.（逆向き）[D-L3](a)⇒(b) で得た族は (b2) を満たし、$L_k\subseteq\operatorname{cl}L_k$ なので (b2') も満たす。
  2.（順向き）[L-0276](ii-2) を確かめる。$\mathcal L'\subseteq\mathcal L$、$x\neq p$、$x\in\operatorname{cl}\bigcup\mathcal L'$ とする。Fréchet–Urysohn 性より $w_m\in\bigcup\mathcal L'$、$w_m\to x$ がある。$w_m\in L^{(m)}\in\mathcal L'$ を選ぶ。
     - ある $L$ が無限回現れれば、その部分列は $L$ にあって $x$ に収束し、$x\in\operatorname{cl}L$。
     - そうでなければ、[D-L2] のステップ 2(ii) と同様に、相異なる $L^{(m_k)}$ を持つ部分列 $w_{m_k}\to x$ がとれ、(b2') よりある $k$ で $x\in\operatorname{cl}L^{(m_k)}$。
  3. (ii-1) は (b1)。[L-0276] より $p\in A_H(Y)$。

### D-L5（D-L4 の簡約は逐次空間一般では成り立たない）
- 主張：$X=S_2$ を [L-0018] の Arens 空間（点 $\infty$、$x_i$、$p_{i,j}$）とし、$L_i:=\{p_{i,j}:j\in\mathbb N\}$（$i\in\mathbb N$）、$\mathcal L:=\{L_i:i\in\mathbb N\}$ とおく。このとき
  (1) $X$ は逐次な $M_3$ 空間（かつ $M_1$）である。
  (2) 各 $L_i$ は空でない開集合で、$\operatorname{cl}L_i=L_i\cup\{x_i\}$。
  (3) $\mathcal L$ は、どの $p\in X$ についても (b2') を満たす。さらに強く、相異なる $L_{i_k}$ から $z_k\in L_{i_k}$ を選んだ点列は、どの点にも収束しない。
  (4) $\mathcal L$ は CP でない。具体的には $\infty\in\operatorname{cl}\bigcup\mathcal L$ だが、どの $i$ でも $\infty\notin\operatorname{cl}L_i$。とくに、$p\neq\infty$ のどの $p$ についても、$\mathcal L$ は [L-0276](ii-2) と (b2) を満たさない（$z_k:=x_k\in\operatorname{cl}L_k$、$x_k\to\infty$）。
- 依存：[L-0018]。
- 証明：
  1.（(1) の逐次性）$A\subseteq X$ を列閉とし、$X\setminus A$ の各点がその内点であることを示す。$p_{i,j}$ は孤立点。$x_i\notin A$ のとき、$A$ が無限個の $p_{i,j}$ を含むと、それらは（$j$ の増加順に並べて）[L-0018](b) により $x_i$ に収束し、$x_i\in A$ となって矛盾。よって $\{j:p_{i,j}\in A\}$ は有限で、$X\setminus A$ は [L-0018](b) の条件を $x_i$ で満たす。$\infty\notin A$ のとき、$\{i:x_i\in A\}$ が無限なら、その $x_i$ の列は [L-0018](c) により $\infty$ に収束し（$\infty$ の開近傍は有限個を除く全ての $x_i$ を含む）、$\infty\in A$ となって矛盾。よって $\{i:x_i\in A\}$ は有限。$x_i\notin A$ の $i$ では上で示したように $\{j:p_{i,j}\in A\}$ は有限。したがって [L-0018](c) の「悪い $i$」は有限個で、$X\setminus A$ は $\infty$ でも条件を満たす。各点で条件を満たすので $X\setminus A\in\tau$。$M_3$ 性と $M_1$ 性は [L-0018](2)(3)。
  2.（(2)）$L_i$ は孤立点の和なので開。$x_i\in\operatorname{cl}L_i$ は [L-0018](b)。$x_{i'}$（$i'\neq i$）は開近傍 $\{x_{i'}\}\cup L_{i'}$ を持ち、$L_i$ と交わらない（[L-0018](b) を満たす）。$\infty$ は開近傍 $X\setminus L_i$ を持つ（$X\setminus L_i$ は $\infty$ と各 $x_{i'}$ で条件 (b)(c) を満たす。悪い添字は $i$ の 1 つだけ）。$p_{i',j}$（$i'\ne i$）は孤立点。
  3.（(3)）$i_k$ を相異なる添字、$z_k=p_{i_k,j_k}$ とする。$\infty$ への収束：$U:=X\setminus\{z_k:k\in\mathbb N\}$ は各行から高々 1 点しか除かないので、[L-0018](b)(c) により $\infty$ と各 $x_i$ を含む開集合であり、$z_k$ をどれも含まない。$x_i$ への収束：開近傍 $\{x_i\}\cup L_i$ に入る $z_k$ は $i_k=i$ となる高々 1 項。$p_{i,j}$ への収束：$\{p_{i,j}\}$ が開で、$z_k=p_{i,j}$ は高々 1 項。よってどの点にも収束せず、(b2') は空虚に成り立つ。
  4.（(4)）$x_k\in\operatorname{cl}L_k$（ステップ 2）で、$x_k\to\infty$（[L-0018](c)）。ゆえに $\infty\in\operatorname{cl}\bigcup_k\operatorname{cl}L_k=\operatorname{cl}\bigcup\mathcal L$。一方ステップ 2 より $\infty\notin\operatorname{cl}L_i$。$p\neq\infty$ なら $x=\infty$ が [L-0276](ii-2) を破り、$z_k=x_k$、$z=\infty$ が (b2) を破る。
- 意味：逐次空間で「2 段以上の極限」があると、開集合の点だけを見た条件 (b2') は CP 性を保証しない。壊れる点は 2 段目の極限 $\infty$ で、壊す点列は 1 段目の点 $x_k\in\operatorname{cl}L_k\setminus L_k$ である（ブリーフィングの問い 2・3 への具体的な答え）。$S_2$ は $M_1$ なので主定理の反例ではない。

### D-L6（開集合の列の極限は $A_H$ に属する）
- 主張：$X$ を Hausdorff 空間、$p\in X$ とし、空でない開集合 $L_n$（$n\in\mathbb N$）が「$y_n\in L_n$（全ての $n$）なる任意の点列 $(y_n)$ は $p$ に収束する」を満たすとする。このとき $p\in A_H(X)$。
- 依存：[L-0276]。
- 証明：
  1.（尾部の包含）$p$ の任意の開近傍 $O$ について、ある $N$ で $n\ge N$ なら $L_n\subseteq O$。実際、$L_n\not\subseteq O$ となる $n$ が無限個あれば、その $n$ では $y_n\in L_n\setminus O$、それ以外の $n$ では $y_n\in L_n$ を任意に選ぶ（$L_n\neq\emptyset$）。仮定より $y_n\to p$ だが、無限個の項が $O$ の外にあり矛盾。
  2.（(ii-1)）ステップ 1 より $O\supseteq L_N$。
  3.（(ii-2)）$\mathcal L:=\{L_n:n\in\mathbb N\}$（集合族）、$\mathcal L'\subseteq\mathcal L$、$x\neq p$、$x\in\operatorname{cl}\bigcup\mathcal L'$ とする。Hausdorff 性から、互いに素な開集合 $V\ni x$、$O\ni p$ をとる。ステップ 1 の $N$ について $\mathcal L'_b:=\{L\in\mathcal L':L\subseteq O\}$、$\mathcal L'_a:=\mathcal L'\setminus\mathcal L'_b$ とおくと、$\mathcal L'_a\subseteq\{L_0,\dots,L_{N-1}\}$ は有限。$\bigcup\mathcal L'_b\subseteq O$ は $V$ と交わらないので、$x\in\operatorname{cl}\bigcup\mathcal L'_a$（$x$ の任意の開近傍 $V'$ について $V'\cap V$ が $\bigcup\mathcal L'$ と交わり、その点は $\bigcup\mathcal L'_a$ にある）。有限和の閉包は閉包の和なので、ある $L\in\mathcal L'_a$ で $x\in\operatorname{cl}L$。$\mathcal L'_a=\emptyset$ のときは $x\in\operatorname{cl}\emptyset$ となり起こらない。
  4. $\mathcal L$ の元は空でない開集合。[L-0276] より $p\in A_H(X)$。
- 系 D-L6'：$Y$ が Hausdorff で $A_H(Y)=\emptyset$ ならば、$Y$ のどの点も空でない開集合の列の極限でない。また孤立点 $q$ は定数列 $L_n=\{q\}$ の極限なので（[L-0184](3) の帰結と整合）、$A_H(Y)=\emptyset$ なら $Y$ に孤立点はない。
- 台帳との関係：一覧（`ledger_view_R27.txt`）と、「局所有限」と「$A_H$」を両方含む証明ファイルの主張の範囲では、同じ主張は見つからない。[L-0201](4c) は $A_H=\emptyset$ のときの CP 開族についての別の言い方であり、D-L6' と近いが同一ではない（[L-0201](4c) は CP 開族を対象とし、D-L6' は可算列を対象とする）。

### D-L7（D-L6 の条件は必要条件でない）
- 主張：$S_2$（[L-0018]）の点 $\infty$ は $A_H(S_2)$ に属するが、空でない開集合の列の極限ではない。
- 依存：[L-0018](3)、[L-0281](1)。
- 証明：
  1. [L-0018](3) より $S_2$ は $M_1$、[L-0281](1) より $A_H(S_2)=S_2\ni\infty$。
  2. 空でない開集合は必ずある $p_{i,j}$ を含む（$x_i$ を含む開集合は (b) より $p_{i,j}$ を含み、$\infty$ を含む開集合は (c) より $x_i$ を含む）。開集合 $U_n\neq\emptyset$ が $\infty$ に収束する列だと仮定し、$p_{i_n,j_n}\in U_n$ を選ぶ。仮定よりこの列は $\infty$ に収束する。
  3. ある対 $(i,j)$ が無限回現れると、定数列 $p_{i,j}$ の部分列が $\infty$ に収束し、$\infty\in\operatorname{cl}\{p_{i,j}\}=\{p_{i,j}\}$ となって矛盾。よって相異なる対からなる部分列がとれる。ある行 $i$ に無限個の項があれば、その項の列（相異なる $j$）は $x_i$ に収束し（(b)）、Hausdorff 性（$T_1$ 正則、[L-0018]）から $\infty$ に収束しない。部分列の部分列も $\infty$ に収束するはずなので矛盾。よって各行には有限個の項しかなく、$U:=X\setminus\{p_{i_n,j_n}\}$ は (b)(c) を満たす $\infty$ の開近傍で、どの項も含まない。矛盾。

### D-L8（条件付き：Fréchet の場合への帰着）
- 主張：次の (Q-F) を**仮定**すると、Fréchet–Urysohn な $M_3$ 空間は全て $M_1$ である。
  (Q-F) Fréchet–Urysohn な $M_3$ 空間 $Y$ の非孤立点 $p$ は、空でない開集合の列の極限である（D-L6 の意味で）。
- 依存：[D-L6]、[L-0281](1)、(Q-F)（**仮定**。真偽は分からない）。
- 証明：$Y$ の孤立点 $q$ は $L_n=\{q\}$ の極限、非孤立点は (Q-F) により開集合の列の極限。$M_3$ 空間は $T_1$ 正則なので Hausdorff。D-L6 より $A_H(Y)=Y$、[L-0281](1) より $M_1$。
- 注意：D-L7 により、(Q-F) を「逐次空間」に広げた主張は偽である（$S_2$ は逐次 $M_3$ で、$\infty$ は非孤立点だが開集合の列の極限でない）。したがって D-L8 の方法は、逐次だが Fréchet でない場合には使えない。この場合には、別の種類の $A_H$ の証人（$S_2$ の $\infty$ のような点で働くもの）が必要になる。

## 目標の証明（または反例）
標的 (T) は示せなかった。反例も得ていない。D-L1 により、(T) は「逐次 $M_3$ ⇒ $M_1$」と同値である。

止まった段：$A_H(Y)=\emptyset$ の逐次 $M_3$ 空間 $Y$ で、ある点 $p$ に D-L3(b) の族を作る段。D-L6' により、そのような $Y$ ではどの点も開集合の列の極限ではなく、D-L6 型の証人は使えない。D-L3(b) の族を作る別の材料（[L-0182] の閉 CP 近傍基の内部など）は、[X-0003] の型の「棘」で壊れる。具体的には、[L-0182] の族 $\mathcal B$ から $\mathcal L=\{\operatorname{int}B\}$ をとると、D-L3(b2) が破れるのは、相異なる $B_k$ と $z_k\in\operatorname{cl}\operatorname{int}B_k$ が $z\neq p$ に収束する場合で、そのとき $\mathcal B$ の CP 性から $z\in\bigcup_kB_k$、すなわち $z\in\bigcup_k(B_k\setminus\operatorname{cl}\operatorname{int}B_k)$ となる（壊れる点は閉近傍の「内部の閉包からはみ出た部分」にある）。この棘を取り除きながら CP 性を保つ方法は、この草稿では見つからなかった。

## 行き詰まった箇所
1. 必要だが示せなかった主張 (Q-F)：「Fréchet–Urysohn な $M_3$ 空間の非孤立点 $p$ には、空でない開集合 $L_n$ で、$y_n\in L_n$ なら必ず $y_n\to p$ となるものがある」。示せれば D-L8 で Fréchet の場合の $M_3\Rightarrow M_1$ が出る。試した道：$x_k\to p$（$x_k\neq p$）をとり、$L_k\subseteq P_k(x_k):=\{y: x_k\in g(k,y)\}$（$g$ は [L-0034]）と選べれば、[L-0007](4) を $F=Y\setminus O$ に使って $L_k\subseteq O$（$k$ 大）が出る。しかし $\operatorname{int}P_k(x_k)\neq\emptyset$ を保証する手段がない。$p$ 自身についても $P_n(p):=\{y:p\in g(n,y)\}$ は [L-0034](3) により「$P_n(p)$ は最終的に $p$ の任意の近傍に含まれる」を満たすが、内部が空になりうる（sequential fan の頂点では、孤立点 $y$ に $g(n,y)=\{y\}$ をとれば $P_n(p)=\{p\}$）。
2. 逐次だが Fréchet でない場合：D-L7 により D-L6 型の証人はこの場合に足りない。$S_2$ の $\infty$ で $A_H$ を与える族（例：$\{p_{i,j}\}$ の単点族を使う [L-0184](4) 型の伝播）は、近くに $A_H$ の点があることを前提にしており、$A_H=\emptyset$ の中では出発点がない（ブリーフィングの指摘どおり）。

## 探索の記録（短く）
- [L-0182] の閉 CP 近傍基の内部を D-L3 に入れる道：破れる点は $B\setminus\operatorname{cl}\operatorname{int}B$ に限られると分かったが、棘の除去で [X-0003]、[X-0104] と同じ型に戻ったので打ち切った。
- 収束点列 $x_n\to p$ のまわりに $Y\setminus\{p\}$ で離散な開集合 $U_n$ をとり、$U_n$ の中で $x_n$ の $A_H$ 証人を使う道：これは [L-0184](4) の証明と同じ構造で、$A_H=\emptyset$ では出発点がない。
- 点型単調正規作用素 [L-0263](1) で $L_k\to p$ を作る道：$\mu(y,Y\setminus\{p\})\cap\mu(p,O)=\emptyset$（$y\notin O$）は出るが、$L_k$ を $O$ に依存せずに選ぶ段で止まった。
- 計算実験は行っていない（無限空間の位相的性質で、有限の打ち切りでは判定に意味がないため）。

## 形式化メモ
- D-L2、D-L3、D-L4、D-L6 は一般位相の初等的な議論で、Mathlib の `SequentialSpace`、`FrechetUrysohnSpace`、`IsSeqClosed`、`Filter.Tendsto` で書ける見込み（宣言名は検索で確かめていない。形式化の前に確認が必要）。
- D-L2 の「相異なる添字の部分列をとる」段は、`Nat` 上の帰納的選択で書く必要があり、手間がかかる。
- D-L5、D-L7 は [L-0018] の $S_2$ の位相を Lean で定義する必要がある（現状 [L-0018] は形式化未着手）。
- D-L1 は [L-0285]、[L-0281] がどちらも形式化未着手なので、それらが先に必要。
