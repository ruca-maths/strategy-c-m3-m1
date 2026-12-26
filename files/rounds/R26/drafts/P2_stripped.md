# 草稿 R26-P2

## 結果の分類
部分結果（主張 S は証明も反証もしていない。(ア)（稠密度 $\le\mathfrak c$）も示していない。(イ)（反例の構成）もしていない。得たのは、$M_1$ 性の判定を「非自明な収束点列の極限点」に限ってよいという無条件の特徴付け（D-L3）と、その系として、主張 S の仮定が空になる型（可算集合が全て閉）の処理である。）

## 目標（明示形）と SPEC との関係

位相空間は `Type 0` に固定する（SPEC §10）。$A_H$、$K_H=X\setminus A_H$ は [L-0188] の定義による。

- **主張 S**：$(X,\tau)$ が $M_3$ 空間（SPEC §2.6）で、$X\neq\emptyset$ かつ $A_H(X)=\emptyset$ ならば、$X$ の閉集合 $E$ で、$E\neq\emptyset$、部分空間 $E$ が可分（可算な稠密部分集合を持つ）、かつ $A_H(E)\neq E$ となるものが存在する。
- SPEC との関係：S は途中の補題である。ブリーフィングの通り、S と「可分な $M_3$ 空間は全て $M_1$」から ([L-0285](3)、[L-0005]、[L-0281](1) により) 肯定命題 (P) が出る。S は可分への還元の十分条件であり、必要条件ではない。
- 本草稿で示したもの（S とは別の主張）：
  - D-L3(1)：任意の $M_3$ 空間 $X$ で、$X$ が $M_1$ $\iff$ $T_s(X)\subseteq A_H(X)$。ここで $T_s(X)$ は、$X\setminus\{y\}$ の点列で $y$ に収束するものがある点 $y$ の全体。
  - D-L3(2)(3)：$A_H(X)=\emptyset$ の型、および非 $M_1$ の型の構造上の制約。
  - D-L3(4)：可算部分集合が全て閉な $M_3$ 空間は $M_1$（S の仮定「可分な閉部分空間が全て $M_1$」が自動的に成り立つ型で、S の結論側が実際に成り立つことの確認）。
  これらは S を含意しない。

## 概略

1. 層化 $S$ から $g(n,x):=X\setminus\operatorname{cl}S'(X\setminus\{x\})(n)$ を作ると、「全 $n$ で $y\in g(n,x_n)$ なら $x_n\to y$」が成り立つ（D-L1。$S'$ は $S$ の累積和）。
2. よって、非自明な収束点列の極限でない点 $y$ には、全ての $x\neq y$ で $y\notin g(n,x)$ となる $n$ がある。その $n$ ごとの点の集合は離散部分空間なので、$X\setminus T_s(X)$ は $\sigma$-離散（D-L2）。
3. [L-0266](2)（$\sigma$-離散集合の外が全て $A_H$ なら $M_1$）に $S:=X\setminus T_s(X)$ を入れると D-L3(1) が出る。
4. $A_H(X)=\emptyset$ なら、[L-0266](1) と D-L2 から、全ての空でない開集合 $O$ で $O\cap T_s(X)$ は $\sigma$-離散でない（D-L3(2)）。
5. 非 $M_1$ なら、$K_H(X)$ の中で $K_H(X)$ の点列の極限になる点の集合（を可算回反復したもの）が $\sigma$-離散でない（D-L3(3)）。
6. 主張 S そのものについては、$T_s$ の点 $y$ の局所構造を可分閉集合 $E$ に写したとき $y\in K_H(E)$ が保たれることを示す手段がなく、止まった（「行き詰まった箇所」）。

## 補題と証明

記法（各補題で共通に使うが、主張の中で改めて定義する）：$\mathbb N=\{0,1,2,\dots\}$。点列 $(x_n)_{n\in\mathbb N}$ が $y$ に収束する（$x_n\to y$）とは、$y$ の任意の開近傍 $U$ に対しある $m$ があり、全ての $n\ge m$ で $x_n\in U$ となることをいう。部分集合 $L\subseteq X$ が離散部分空間とは、部分空間位相が離散であること、すなわち各 $x\in L$ に開集合 $W\ni x$ で $W\cap L=\{x\}$ となるものがあることをいう。$\sigma$-離散は [L-0266] と同じく、高々可算個の離散部分空間の和であることをいう（空集合を許す）。

### D-L1（累積層化から作る $g$ 関数と収束）
- 主張: $(X,\tau)$ を $M_3$ 空間（SPEC §2.6、$X=\emptyset$ を許す）とし、$S$ をその層化写像とする。開集合 $U$ と $n\in\mathbb N$ に対し $S'(U)(n):=\bigcup_{k\le n}S(U)(k)$ とおき、$x\in X$、$n\in\mathbb N$ に対し
  $$g(n,x):=X\setminus\operatorname{cl}\bigl(S'(X\setminus\{x\})(n)\bigr)$$
  とおく。このとき (a) $g(n,x)$ は $x$ を含む開集合である。(b) $y\in X$ と点列 $(x_n)_{n\in\mathbb N}$ が、全ての $n\in\mathbb N$ で $y\in g(n,x_n)$ を満たすならば、$x_n\to y$。
- 近い台帳 ID: [L-0007]（閉集合に開近傍列を割り当てる層化。[L-0266] の証明 (F2) はそこから $g(n,x)$ を作るが、(b) の収束の性質は使っていない）。(b) は台帳になく、新規。古典的な Heath の $g$ 関数による層状空間の特徴付けと同種の議論と思われるが、出典は確かめていない [要確認]。
- 依存: [標準: SPEC §2.6 の定義]、SPEC §3 A4 の注（累積和の性質。下のステップ 1 で直接示す）
- 証明:
  1. （$S'$ の性質）開集合 $U$ と $n$ について：$S'(U)(n)$ は開集合の有限和なので開。各 $k$ で $\operatorname{cl}S(U)(k)\subseteq\bigcup_j\operatorname{cl}S(U)(j)=U$（SPEC §2.6(i)）なので、$\operatorname{cl}S'(U)(n)=\bigcup_{k\le n}\operatorname{cl}S(U)(k)\subseteq U$（有限和の閉包は閉包の有限和）。$m\le n$ なら $S'(U)(m)\subseteq S'(U)(n)$。$U\subseteq V$（$V$ 開）なら SPEC §2.6(ii) より各 $k$ で $S(U)(k)\subseteq S(V)(k)$ なので $S'(U)(n)\subseteq S'(V)(n)$。$\bigcup_nS'(U)(n)=\bigcup_kS(U)(k)=U$。
  2. （(a)）$X$ は $T_1$（SPEC §2.6）なので $X\setminus\{x\}$ は開。ステップ 1 より $\operatorname{cl}S'(X\setminus\{x\})(n)\subseteq X\setminus\{x\}$ なので、$g(n,x)$ は閉集合の補集合として開で、$x$ を含む。
  3. （(b)）$U$ を $y$ の開近傍とする。ステップ 1 より $y\in\bigcup_mS'(U)(m)$ なので、$y\in S'(U)(m)$ となる $m$ をとる。$n\ge m$ とし、$x_n\notin U$ と仮定する。すると $U\subseteq X\setminus\{x_n\}$ なので、ステップ 1 の単調性より $y\in S'(U)(m)\subseteq S'(U)(n)\subseteq S'(X\setminus\{x_n\})(n)\subseteq\operatorname{cl}S'(X\setminus\{x_n\})(n)$、すなわち $y\notin g(n,x_n)$。仮定に反する。よって全ての $n\ge m$ で $x_n\in U$。$U$ は任意なので $x_n\to y$。∎

### D-L2（非自明な収束点列の極限でない点は $\sigma$-離散）
- 主張: $(X,\tau)$ を $M_3$ 空間（SPEC §2.6、$X=\emptyset$ を許す）とし、
  $$T_s(X):=\{y\in X:\ \text{点列 }(x_n)_{n\in\mathbb N}\text{ で、全ての }n\text{ で }x_n\neq y\text{、かつ }x_n\to y\text{ となるものが存在する}\}$$
  とおく。このとき $X\setminus T_s(X)$ は $X$ の $\sigma$-離散な部分集合である。より詳しく、D-L1 の $g$ を使って $\Omega_n:=\{y\in X:\ \text{全ての }x\in X\setminus\{y\}\text{ で }y\notin g(n,x)\}$ とおくと、各 $\Omega_n$ は離散部分空間で、$X\setminus T_s(X)\subseteq\bigcup_{n\in\mathbb N}\Omega_n$。
- 近い台帳 ID: [L-0022]（$\sigma$-離散の言い換え）、[L-0266]（$\sigma$-離散な $K_H$）。新規。
- 依存: [D-L1]
- 証明:
  1. （包含）$y\notin\bigcup_n\Omega_n$ とする。各 $n$ で $y\notin\Omega_n$ なので、$x_n\neq y$ かつ $y\in g(n,x_n)$ となる $x_n$ を選べる（可算選択）。D-L1(b) より $x_n\to y$。よって $y\in T_s(X)$。対偶をとって $X\setminus T_s(X)\subseteq\bigcup_n\Omega_n$。
  2. （$\Omega_n$ の離散性）$y\in\Omega_n$ とする。$g(n,y)$ は $y$ を含む開集合である（D-L1(a)）。$z\in\Omega_n$、$z\neq y$ なら、$z\in\Omega_n$ の定義を $x:=y\in X\setminus\{z\}$ に使って $z\notin g(n,y)$。よって $g(n,y)\cap\Omega_n=\{y\}$。$y$ は任意なので $\Omega_n$ は離散部分空間。
  3. （結論）離散部分空間の部分集合は、部分空間位相でやはり離散である（ステップ 2 の開集合 $g(n,y)$ がそのまま使える）。$X\setminus T_s(X)=\bigcup_n\bigl(\Omega_n\cap(X\setminus T_s(X))\bigr)$（ステップ 1）なので、$X\setminus T_s(X)$ は高々可算個の離散部分空間の和、すなわち $\sigma$-離散。$X=\emptyset$ のときも空集合として成り立つ。∎

### D-L3（$M_1$ 性は収束点列の極限点で決まる）
- 主張: $(X,\tau)$ を $M_3$ 空間（SPEC §2.6、$X=\emptyset$ を許す）とし、$A_H$、$K_H$ は [L-0188] の定義、$T_s(\cdot)$ は D-L2 の定義（部分空間に対しては部分空間位相でとる）、$\sigma$-離散は [L-0266] の定義による。
  (1) `Proj.IsM1(X)` $\iff$ $T_s(X)\subseteq A_H(X)$。
  (2) $A_H(X)=\emptyset$ ならば、$X$ の全ての空でない開集合 $O$ で、$O\cap T_s(X)$ は $\sigma$-離散でない（とくに非可算で、空でない）。
  (3) $K^{(0)}:=K_H(X)$、$K^{(\alpha+1)}:=T_s(K^{(\alpha)})$（部分空間 $K^{(\alpha)}$ でとる）、極限順序数 $\lambda$ で $K^{(\lambda)}:=\bigcap_{\alpha<\lambda}K^{(\alpha)}$ とおく。全ての可算順序数 $\alpha<\omega_1$ で $K_H(X)\setminus K^{(\alpha)}$ は $\sigma$-離散である。したがって、$X$ が $M_1$ でなければ、全ての $\alpha<\omega_1$ で $K^{(\alpha)}$ は $\sigma$-離散でない（とくに空でない）。
  (4) $X$ の全ての可算部分集合が $X$ で閉ならば、$T_s(X)=\emptyset$ で、`Proj.IsM1(X)` が成り立つ。
- 近い台帳 ID: [L-0266](1)(2)。(1)(2)(4) は [L-0266] と D-L2 の組合せ、(3) は [L-0266](2) と D-L2 を部分空間に繰り返し使ったもの。台帳に同じ主張はなく、新規。
- 依存: [D-L2]、[L-0266](1)(2)、[L-0281](1)、[L-0005]
- 証明:
  1. （(1) $\Rightarrow$）$X$ が $M_1$ なら、[L-0281](1) より $K_H(X)=\emptyset$、すなわち $A_H(X)=X\supseteq T_s(X)$。
  2. （(1) $\Leftarrow$）$S:=X\setminus T_s(X)$ とおく。D-L2 より $S$ は $\sigma$-離散。$X\setminus S=T_s(X)\subseteq A_H(X)$。[L-0266](2) より `Proj.IsM1(X)`。
  3. （(2)）$A_H(X)=\emptyset$ とし、$O$ を空でない開集合で、$O\cap T_s(X)$ が $\sigma$-離散だと仮定する。$O\setminus T_s(X)\subseteq X\setminus T_s(X)$ は D-L2 より $\sigma$-離散（$\sigma$-離散集合の部分集合は $\sigma$-離散。D-L2 のステップ 3 と同じ理由）。高々可算個の $\sigma$-離散集合の和は $\sigma$-離散（添字 $\mathbb N\times\mathbb N$ を $\mathbb N$ に並べ直す）なので、$O=(O\cap T_s(X))\cup(O\setminus T_s(X))$ は $\sigma$-離散。$K_H(X)=X$ より $K_H(X)\cap O=O$ が $\sigma$-離散なので、[L-0266](1) より $K_H(X)\cap O=\emptyset$、すなわち $O=\emptyset$。矛盾。高々可算集合は $\sigma$-離散（単元集合は離散部分空間）なので、$O\cap T_s(X)$ は非可算。
  4. （(3) の帰納法）$\alpha<\omega_1$ についての超限帰納法で示す。$\alpha=0$：$K_H(X)\setminus K^{(0)}=\emptyset$。後続 $\alpha+1$：部分空間 $K^{(\alpha)}$ は [L-0005] より $M_3$ 空間なので、D-L2 を空間 $K^{(\alpha)}$ に使うと $K^{(\alpha)}\setminus T_s(K^{(\alpha)})$ は部分空間 $K^{(\alpha)}$ の中で $\sigma$-離散。$K^{(\alpha)}$ の部分集合 $L$ が部分空間 $K^{(\alpha)}$ の離散部分空間であることと、$X$ の離散部分空間であることは同じ（$L$ 上の部分空間位相はどちらでも同じ）なので、$X$ でも $\sigma$-離散。よって $K_H(X)\setminus K^{(\alpha+1)}=(K_H(X)\setminus K^{(\alpha)})\cup(K^{(\alpha)}\setminus T_s(K^{(\alpha)}))$ は $\sigma$-離散集合 2 つの和で $\sigma$-離散。極限 $\lambda<\omega_1$：$K_H(X)\setminus K^{(\lambda)}=\bigcup_{\alpha<\lambda}(K_H(X)\setminus K^{(\alpha)})$ は、$\lambda$ が可算なので高々可算個の $\sigma$-離散集合の和で、$\sigma$-離散（各 $\alpha$ の分解の選択に可算選択を使う）。
  5. （(3) の結論）$X$ が $M_1$ でないとし、ある $\alpha<\omega_1$ で $K^{(\alpha)}$ が $\sigma$-離散だと仮定する。ステップ 4 より $K_H(X)=(K_H(X)\setminus K^{(\alpha)})\cup K^{(\alpha)}$ は $\sigma$-離散。$S:=K_H(X)$ とすると $X\setminus S=A_H(X)$ なので、[L-0266](2) より `Proj.IsM1(X)`。矛盾。
  6. （(4)）$y\in T_s(X)$ とし、$x_n\neq y$、$x_n\to y$ とする。$C:=\{x_n:n\in\mathbb N\}$ は可算なので仮定より閉で、$y\notin C$。よって $X\setminus C$ は $y$ の開近傍で、どの $x_n$ も含まない。$x_n\to y$ に反する。したがって $T_s(X)=\emptyset\subseteq A_H(X)$ で、(1) より `Proj.IsM1(X)`。∎

### 注（番号なし。D-L3(4) の型が空でないことの確認）
可算部分集合が全て閉で、離散でない $M_3$ 空間は存在する。$D:=\omega_1\times\mathbb N$、$\mathcal I:=\{A\subseteq D:\ \exists n,\ A\setminus(\omega_1\times\{0,\dots,n\})\text{ は高々可算}\}$ とおく（$\mathcal I$ は部分集合と有限和で閉じ、全ての高々可算集合と全ての $D_n:=\omega_1\times\{0,\dots,n\}$ を含み、$D\notin\mathcal I$）。$X:=D\cup\{p\}$ に、$D$ の点を孤立点とし、$p$ の近傍基を $\{\{p\}\cup(D\setminus A):A\in\mathcal I\}$ とする位相を入れる。
- $T_1$：単元集合は閉（$\{d\}\in\mathcal I$）。
- 開集合は、$D$ の任意の部分集合と、$\{p\}\cup(D\setminus A)$ を含む集合（$A\in\mathcal I$）。$p$ を含む開集合は、補集合が $D$ に含まれ開なので閉でもある。
- 層化：$p\in U$ なら $S(U)(n):=U$。$p\notin U$ なら $S(U)(n):=U\cap D_n$。後者は $\mathcal I$ に属するので $p$ を閉包に含まず閉。$U=\bigcup_nS(U)(n)=\bigcup_n\operatorname{cl}S(U)(n)$。単調性：$U\subseteq V$ で、$p\in U$ なら $p\in V$ で $U\subseteq V$；$p\notin U$、$p\in V$ なら $U\cap D_n\subseteq V$；$p\notin V$ なら $U\cap D_n\subseteq V\cap D_n$。よって SPEC §2.6 の $M_3$ 空間。
- 可算部分集合 $C$：$C\cap D\in\mathcal I$ なので $p\notin\operatorname{cl}(C\setminus\{p\})$、よって $C$ は閉。$D\notin\mathcal I$ なので $p$ は孤立点でない。
この空間では、空でない可分な閉部分空間はどれも可算な離散空間である（$p$ はそれに含まれても孤立点）。したがって、点 $p$ の近傍の構造は可分な閉部分空間に全く反映しない。主張 S を「与えられた点 $p\in K_H(X)$ について、$p\in K_H(E)$ となる可分閉集合 $E\ni p$ を作る」という点ごとの形で示す方針は、$p\notin T_s(X)$ の点では使えないことがこの例から分かる（この例自身は D-L3(4) より $M_1$ で、$p\in A_H(X)$ なので、点ごとの形の反例ではない）。D-L3(1) により、$M_1$ 性の判定には $T_s(X)$ の点だけを見ればよいので、この障害は回避できる。

## 目標の証明（または反例）

主張 S は証明していない。反例も構成していない。番号のない以下の記述は、D-L2・D-L3 と引用からの直接の帰結である。

1. **S の失敗点の位置**：可分な閉部分空間 $E$ について $A_H(E)\neq E$ となるなら、D-L3(1) を空間 $E$（[L-0005] より $M_3$）に使うと $K_H(E)\cap T_s(E)\neq\emptyset$。$T_s(E)\subseteq T_s(X)\cap E$（$E$ の点列は $X$ の点列で、$E$ での収束と $X$ での収束は同じ）。したがって S の $E$ は、$X$ の非自明な収束点列の極限点で失敗を含むものでなければならない。
2. **S の仮定が空になる型**：$X$ の可算部分集合が全て閉なら、$X$ の空でない可分な閉部分空間は可算離散空間で、S の対偶の仮定（可分な閉部分空間が全て $M_1$）は自動的に成り立つ。この型では D-L3(4) により $X$ は $M_1$ なので、$A_H(X)=X\neq\emptyset$ で、S は（仮定 $A_H(X)=\emptyset$ が成り立たないため）空に真である。S の反例 (イ) はこの型からは出ない。
3. **(イ) の候補が満たすべき条件**：S の反例 $X$（$A_H(X)=\emptyset$ で可分な閉部分空間が全て $M_1$ の空でない $M_3$ 空間）があれば、D-L3(2) より全ての空でない開集合 $O$ で $O\cap T_s(X)$ は $\sigma$-離散でなく、D-L3(3) より全ての $\alpha<\omega_1$ で $K^{(\alpha)}=X^{(\alpha)}$（$K_H(X)=X$ なので）は $\sigma$-離散でない。とくに、非自明な収束点列の極限点が、どの空でない開集合の中にも非可算個ある。
4. **S を完成させるのに必要な残り**（S と同値ではない十分条件）：次の (S_T) が示せれば、D-L3(1) より $X$ は $M_1$ になり、$A_H(X)=X$ なので S の対偶が出る（$X\neq\emptyset$）。
   > (S_T)：$X$ が $M_3$ 空間で、$X$ の可分な閉部分空間が全て $M_1$ ならば、$T_s(X)\subseteq A_H(X)$。
   (S_T) は、「可分な閉部分空間が全て $M_1$ なら $X$ は $M_1$」と D-L3(1) により同値であり、S より強い。D-L3 は S の難しさを減らしたとは言えず、失敗の起こりうる点を $T_s(X)$ に限定しただけである。

## 行き詰まった箇所

1. **点 $y\in T_s(X)\cap K_H(X)$ から可分な閉集合へ**。$y$ に収束する点列 $C$ をとっても、$E=\operatorname{cl}(C\cup\{y\})$ はコンパクト可算で $M_1$ であり、$y$ の失敗を何も保たない。失敗を保つ $E$ を作るには、$y$ における「証人の不在」（任意の CP 開族 $\mathcal W$ で $y\in\operatorname{cl}W$ の全 $W$ について、ある近傍が $\mathcal W$ の元を含まない）を可算個の点に写す必要があるが、この命題は大きさの制限のない族全体についての全称命題で、可分集合への反映の手段がない。必要だが示せなかった主張は次の通り（S より強い）。
   > (S_T)：$X$ が $M_3$ 空間で、$X$ の可分な閉部分空間が全て $M_1$ ならば、$X\setminus\{y\}$ の点列の極限になる点 $y$ はすべて $A_H(X)$ に属する。
2. **持ち上げ**。$E$ が $M_1$ なら、[L-0270](2) で $E$ の CP 開族を $X$ の閉 CP 族 $Q(U,N)$ に拡張でき、$p\in E$ ごとに $X$ での $\sigma$-CP 閉近傍基（$p\in\operatorname{int}_XQ$）が得られる（ステップは [L-0270](2) の直接の帰結で、番号を付けない）。しかし閉 CP 準基は $M_3$ 空間では [L-0146] によりもともと存在するので、これは新しい情報を与えない。残るのは内部の CP 性で、[X-0003]・[X-0104] の障害そのものである。
3. **可算緊密度を仮定した場合の観察**（番号なし、S の証明ではない）：$X$ が可算緊密（$x\in\operatorname{cl}A$ なら可算な $C\subseteq A$ で $x\in\operatorname{cl}C$）なら、$X$ の部分集合の族 $\mathcal W$ について、「全ての可分閉部分空間 $E$ で痕跡族 $\{W\cap E\}$ が $E$ で CP」ならば $\mathcal W$ は $X$ で CP である（$x\in\operatorname{cl}\bigcup\mathcal S\setminus\bigcup_{\mathcal S}\operatorname{cl}W$ なら、可算な $C\subseteq\bigcup\mathcal S$ で $x\in\operatorname{cl}C$ をとり $E:=\operatorname{cl}(C\cup\{x\})$ とすれば、$E$ での痕跡が CP でない）。しかし、各 $E$ ごとに存在する証人族を全ての $E$ について同時に良い一つの族に貼り合わせる手段がなく、ここで止まった。$M_3$ 空間は一般に可算緊密でない（上の注の空間で $p\in\operatorname{cl}D$ だが、可算な $C\subseteq D$ で $p\in\operatorname{cl}C$ となるものはない）。

## 探索の記録（短く）

- 初等部分モデル $M$（$|M|=\mathfrak c$、可算列で閉じる）で $E:=\operatorname{cl}_X(X\cap M)$ とする (ア) 案：$E$ の $\sigma$-CP 基を $M$ の元（または $M$ の元から定まる族）としてとれる保証がなく（可分な $M_3$ 空間でも第二可算とは限らない。例えば可算な列状扇は第一可算でない）、$M$ が知る「$p\notin A_H(X)$」と結びつかなかった。R25-P4 の (R) と同じ所で止まった。
- [L-0270](2) で $E$ の証人を $X$ の閉 CP 族に拡張する案：上の「行き詰まった箇所」2 の通り、閉 CP 準基しか得られず捨てた。
- 点ごとの反映（$p\in K_H(X)$ から $p\in K_H(E)$）：注の例で、$p\notin T_s(X)$ の点では原理的に不可能と分かった。そこで「どの点で判定すれば足りるか」に方向を変え、D-L1〜D-L3 を得た。
- 反例側：$M_1$ でない $M_3$ 空間は構成していない。

## 形式化メモ

- D-L1：`IsM3` の層化 `S : Set X → ℕ → Set X` から `S' U n := ⋃ k ≤ n, S U k`（`Finset.range (n+1)` 上の和）を作る。有限和の閉包は `closure_iUnion₂`／`Set.Finite.closure_biUnion` 系の補題（名前は検索で確かめていない）。収束は `Filter.Tendsto x Filter.atTop (nhds y)` で、`(nhds y).HasBasis` を通して開近傍で書くのが楽と思われる。
- D-L2：離散部分空間は `DiscreteTopology ↥L` で書けるが、[L-0266] の $\sigma$-離散の Lean 上の定義（台帳に Statements ファイルがあればそれ）に合わせる必要がある。「$\forall y\in L,\exists W$ 開, $W\cap L=\{y\}$」の初等的な形で書くのが最も安全。
- D-L3(1)(2)(4)：[L-0266] と [L-0281] が形式化されれば短い。現状ともに形式未着手なので、D-L3 は「条件付き」止まりになる。
- D-L3(3)：超限帰納は `Ordinal` 上の再帰で重い。$\omega_1$ 未満に限ることも含めて、形式化の優先度は低い。(1)(2)(4) と D-L1・D-L2 だけで主な内容は足りる。
- 注の例：$\omega_1$ を `Cardinal.ord (aleph 1)` などで扱う必要があり、優先度は低い。
