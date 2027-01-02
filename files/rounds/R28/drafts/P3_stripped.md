# 草稿 R28-P3
## 結果の分類
失敗報告（部分結果つき）

主張「台空間が $M_3$ の位相群は $M_1$」は、証明も反証もできなかった。示せたのは、目標の帰着の確認 [D-L1]、群演算で CP 性を保つ 2 つの補題 [D-L2][D-L3]、固定した開集合を掛ける操作が CP 性を壊す距離群の例 [D-L4]、平行移動と両立する g 関数があれば第一可算になること [D-L5]（ブリーフィングの小さな問い 3 への答え）である。

## 目標（明示形）と SPEC との関係
**目標 T。** $(G,\cdot,\tau)$ を位相群（乗法 $G\times G\to G$ と逆元 $G\to G$ が連続）とし、$(G,\tau)$ が `Proj.IsM3` を満たすとする。このとき $(G,\tau)$ は `Proj.IsM1` を満たす。

- 量化子：すべての位相群 $G$（`Type 0`）について。分離公理は $M_3$ から出る $T_3$ だけを使う。
- SPEC との関係：SPEC の肯定命題 $(P)$ を位相群の台空間に制限したもので、$(P)$ から出る（より弱い）。T の否定（$M_3$ で $M_1$ でない位相群の存在）は $(\neg P)$ を導く。T から $(P)$ が出るかどうかは分からない。
- [D-L1] により、T は「各 $M_3$ 位相群で $e\in A_H(G)$」と同値で、残るのは $G$ が第一類の場合だけである。この帰着は成果と数えない（ブリーフィングの指定）。
- 文献：「層状（stratifiable）位相群は $M_1$ か」は、一般位相の問題集に未解決問題として載っていると記憶している [文献: Gartside 2002, "Generalized metric spaces, Part I", Recent Progress in General Topology II, 問題の節][要確認]。この記憶は証明のどこにも使わない。

## 概略（5〜10行）
1. [D-L1]：平行移動で $G$ は均質なので、[L-0192](1) と [L-0281](1) から「$G$ が $M_1$ ⇔ $e\in A_H(G)$」、[L-0236](3) から「第一類でなければ $M_1$」。
2. [D-L2]：コンパクト集合 $K$ を掛ける写像 $(x,k)\mapsto xk$ は閉写像なので、任意の CP 族 $\{A_i\}$ について $\{A_iK\}$、$\{KA_i\}$ は CP。
3. [D-L3]：$\operatorname{cl}V$ がコンパクトな開集合 $V$ なら、任意の CP 族 $\{B_i\}$ について開集合の族 $\{B_iV\}$ は CP。
4. [D-L4]：$\ell^2$（距離群なので T の仮定を満たす）では、閉離散集合の 1 点集合からなる CP 族に開単位球を足すと CP でなくなる。T で問題になる群（非距離化可能）は局所コンパクトでないので [D-L3] は使えず、[D-L4] の型の破れが起こりうる。
5. [D-L5]：(B) を満たす $g$ 関数が $g(n,x)\supseteq xU_n$ を満たす近傍 $U_n$ を持てば $G$ は第一可算で、$M_1$。よって第一可算でない $M_3$ 群では、どの $g$ 関数も平行移動の形の近傍を下から含むことはできない。
6. $e$ の CP 閉近傍基から $e$ に集積する開集合の CP 族を群演算で作る試みは、内部をとる段、または開集合を掛けて開にする段で止まった（「行き詰まった箇所」）。

## 補題と証明
以下、$G$ は位相群、$e$ は単位元。$AB:=\{ab:a\in A,b\in B\}$。$\operatorname{cl}$ は $G$（または明記した空間）での閉包。族の CP 性は SPEC §2.2 の意味（添字付き族では、全ての部分添字集合 $S$ で $\operatorname{cl}\bigcup_{i\in S}A_i=\bigcup_{i\in S}\operatorname{cl}A_i$）。

### D-L1
- 主張: $G$ を位相群で、台空間が $M_3$ であるものとする。(a) $G$ は均質である。(b) `Proj.IsM1(G)` $\iff e\in A_H(G)$。(c) $G$ が第一類空間でなければ `Proj.IsM1(G)`。
- 依存: [L-0192](1)、[L-0281](1)、[L-0236](3)、[標準: 位相群の左平行移動は同相写像]
- 証明:
  1. $g\in G$ に対し $\lambda_g(x)=gx$ は連続で、逆写像 $\lambda_{g^{-1}}$ も連続なので同相。$x,y\in G$ に対し $h:=\lambda_{yx^{-1}}$ は $h(x)=y$ を満たす。よって (a)。[標準]
  2. (b) の ⇒：`Proj.IsM1(G)` なら [L-0281](1) より $K_H(G)=\emptyset$、すなわち $A_H(G)=G\ni e$。
  3. (b) の ⇐：$e\in A_H(G)$ なら $A_H(G)\neq\emptyset$。$G$ は $M_3$ かつ均質（1）なので [L-0192](1) より `Proj.IsM1(G)`。
  4. (c)：$G$ は $M_3$ かつ均質（1）なので [L-0236](3) より (a) 第一類 か (b) 空でない Baire かつ `Proj.IsM1` の一方が成り立つ。第一類でなければ (b) で、`Proj.IsM1(G)`。$G\neq\emptyset$（$e\in G$）なので空集合の場合は起こらない。
  5. 以上から、T は「第一類の $M_3$ 位相群 $G$ で $e\in A_H(G)$」と同値である。∎

### D-L2
- 主張: $G$ を Hausdorff 位相群、$K\subseteq G$ をコンパクト集合、$\{A_i\}_{i\in I}$ を $G$ の部分集合の CP 族（任意の添字集合。$I=\emptyset$ と $K=\emptyset$ を許す）とする。このとき $\{A_iK\}_{i\in I}$ と $\{KA_i\}_{i\in I}$ はともに CP 族で、全ての $A\subseteq G$ で $\operatorname{cl}(AK)=(\operatorname{cl}A)K$。
- 依存: [標準: コンパクト空間 $K$ について射影 $G\times K\to G$ は閉写像（管状近傍の補題）]、[標準: 積集合の閉包 $\operatorname{cl}(A\times B)=\operatorname{cl}A\times\operatorname{cl}B$]
- 証明:
  1. $K=\emptyset$ なら全ての $A_iK=\emptyset$ で自明。以下 $K\neq\emptyset$。$K$ に部分空間位相を入れ、$Y:=G\times K$（積位相）とおく。
  2. $h:Y\to Y$、$h(x,k)=(xk,k)$ は連続（乗法の連続性）で、逆写像 $(y,k)\mapsto(yk^{-1},k)$ も連続（乗法と逆元の連続性）。$xk\in G$、$k\in K$ なので $h$ は $Y$ の自己同相である。
  3. $\pi:Y\to G$ を第 1 射影とすると、$K$ がコンパクトなので $\pi$ は閉写像 [標準]。よって $\varphi:=\pi\circ h:Y\to G$、$\varphi(x,k)=xk$、は連続な閉写像。
  4. 連続な閉写像 $\varphi$ と任意の $S\subseteq Y$ で $\operatorname{cl}_G\varphi(S)=\varphi(\operatorname{cl}_YS)$。⊇ は連続性、⊆ は $\varphi(\operatorname{cl}_YS)$ が $\varphi(S)$ を含む閉集合であることによる。
  5. $\varphi(A\times K)=AK$。4 と [標準: 積の閉包]（$K$ は $Y$ の第 2 因子全体なので $\operatorname{cl}_Y(A\times K)=\operatorname{cl}_GA\times K$）から $\operatorname{cl}(AK)=\varphi(\operatorname{cl}A\times K)=(\operatorname{cl}A)K$。
  6. $J\subseteq I$ を任意にとる。$\operatorname{cl}_Y\bigcup_{i\in J}(A_i\times K)=\operatorname{cl}_Y\bigl((\bigcup_{J}A_i)\times K\bigr)=\operatorname{cl}(\bigcup_JA_i)\times K=(\bigcup_J\operatorname{cl}A_i)\times K=\bigcup_J\operatorname{cl}_Y(A_i\times K)$（3 番目の等号が $\{A_i\}$ の CP 性）。
  7. 4、6 より $\operatorname{cl}\bigcup_JA_iK=\operatorname{cl}\varphi(\bigcup_J A_i\times K)=\varphi(\bigcup_J\operatorname{cl}_Y(A_i\times K))=\bigcup_J\varphi(\operatorname{cl}_Y(A_i\times K))=\bigcup_J\operatorname{cl}(A_iK)$。よって $\{A_iK\}$ は CP。
  8. $\{KA_i\}$ は、$(k,x)\mapsto(k,kx)$ を $K\times G$ の自己同相として同じ議論をする（左右を入れ替えるだけで、使う事実は 2〜7 と同じ）。∎
  （注：$M_3$ 群は $T_3$ なので Hausdorff で、この補題が適用できる。Hausdorff 性は 3 では使っておらず、$K$ のコンパクト性だけで $\pi$ は閉。）

### D-L3
- 主張: $G$ を Hausdorff 位相群、$V\subseteq G$ を開集合で $\operatorname{cl}V$ がコンパクトなもの、$\{B_i\}_{i\in I}$ を $G$ の部分集合の CP 族とする。このとき $\{B_iV\}_{i\in I}$ は開集合からなる CP 族である。$\{VB_i\}$ も同じ。
- 依存: [D-L2]
- 証明:
  1. $B_iV=\bigcup_{b\in B_i}bV$ は開集合の和なので開。
  2. 全ての $i$ で $B_i\operatorname{cl}V\subseteq\operatorname{cl}(B_iV)$：$b\in B_i$ について $b\operatorname{cl}V=\operatorname{cl}(bV)$（$\lambda_b$ が同相）$\subseteq\operatorname{cl}(B_iV)$。
  3. $J\subseteq I$ に対し、[D-L2] を $K=\operatorname{cl}V$ に適用して $\operatorname{cl}\bigcup_JB_iV\subseteq\operatorname{cl}\bigcup_JB_i\operatorname{cl}V=\bigcup_J\operatorname{cl}(B_i\operatorname{cl}V)\subseteq\bigcup_J\operatorname{cl}(B_iV)$。最後の包含は 2 の両辺の閉包をとったもの。逆の包含は常に成り立つ。∎
- 適用範囲の注意：$M_3$ 位相群で、ある空でない開集合の閉包がコンパクトなら、$G$ は局所コンパクトで、コンパクト $M_3$ 空間は距離化可能 [標準: コンパクトな層状空間は距離化可能][要確認: 台帳番号は探していない] なので、$G$ は第一可算で $M_1$（[L-0054]、[L-0281](1)）。したがって T で問題になる群には [D-L3] の仮定をみたす $V$ は存在しない。[D-L3] は、次の [D-L4] の破れがどこから来るかを示すための補題である。

### D-L4（$\ell^2$ の例：固定した開集合を掛けると CP が壊れる）
- 主張: $G=\ell^2$（加法群、ノルム位相）とし、$(e_k)_{k\in\mathbb N}$ を標準正規直交系、$q:=3e_0$、$p_i:=q+(1+\tfrac1i)e_i$（$i\ge1$）、$B_i:=\{p_i\}$、$V:=\{x:\|x\|<1\}$ とする。このとき $\{B_i\}_{i\ge1}$ は閉集合からなる CP 族だが、開集合の族 $\{B_i+V\}_{i\ge1}$ は CP でない。$G$ は距離化可能な位相群なので T の仮定（位相群で $M_3$）を満たす。
- 依存: [標準: 距離空間は $M_3$]（SPEC §6 の健全性チェック）、[計算: record/scratch/R28/P3-l2check.py]（有限次元に切り詰めた有理数での確認。証明には使わない）
- 証明:
  1. $i\neq j$ なら $\|p_i-p_j\|^2=(1+\tfrac1i)^2+(1+\tfrac1j)^2\ge2$。よって $P:=\{p_i\}$ の任意の部分集合 $P'$ は閉：$x\in\operatorname{cl}P'$ なら $x$ を中心とする半径 $\tfrac{\sqrt2}{2}$ の開球は $P$ の点を高々 1 つしか含まないので、$x\in P'$。ゆえに $\operatorname{cl}\bigcup_{i\in J}B_i=\bigcup_{i\in J}B_i=\bigcup_J\operatorname{cl}B_i$ で、$\{B_i\}$ は CP。
  2. $\operatorname{cl}(B_i+V)=\{x:\|x-p_i\|\le1\}$。$\|q-p_i\|=1+\tfrac1i>1$ なので、全ての $i$ で $q\notin\operatorname{cl}(B_i+V)$。
  3. $i\ge2$ で $y_i:=q+\tfrac2ie_i$ とおくと $\|y_i-p_i\|=1+\tfrac1i-\tfrac2i=1-\tfrac1i<1$ なので $y_i\in B_i+V$。$\|y_i-q\|=\tfrac2i\to0$ なので $q\in\operatorname{cl}\bigcup_{i\ge1}(B_i+V)$。
  4. 2、3 より $\operatorname{cl}\bigcup_i(B_i+V)\neq\bigcup_i\operatorname{cl}(B_i+V)$。∎
- 確かめた退化しない点：$B_i$ は全て空でなく相異なり、$V$ は $0$ の開近傍。例を「固定した開近傍を掛ける操作は CP を保つ」という主張の否定に使うとき、$\ell^2$ がその主張の仮定（$M_3$ 位相群、CP 族、$e$ の開近傍）を全て満たすことは上で確かめた。
- [D-L3] との比較：[D-L3] の証明では $q$ のような点を $B_i\operatorname{cl}V$ の点として捕まえる。$\ell^2$ では $\operatorname{cl}V$ がコンパクトでなく、$q$ への距離の下限 1 が $\operatorname{cl}V$ の点で達成されない。

### D-L5（平行移動と両立する g 関数は第一可算を強いる）
- 主張: $G$ を位相群で台空間が $M_3$ のものとする。写像 $g:\mathbb N\times G\to\tau$ が、全ての $n,x$ で $x\in g(n,x)$ を満たし、条件 (B)（任意の点列 $(x_n)$ について、全ての $n$ で $e\in g(n,x_n)$ ならば $x_n\to e$）を $p=e$ について満たすとする。さらに $e$ の開近傍 $U_n$（$n\in\mathbb N$）と $e$ の近傍 $N$ が存在して、全ての $n$ と全ての $x\in N$ で $xU_n\subseteq g(n,x)$ とする。このとき $\{U_n^{-1}\cap\operatorname{int}N\}_{n\in\mathbb N}$ は $e$ の開近傍基（$N=G$ なら $\{U_n^{-1}\}_{n\in\mathbb N}$ が開近傍基）であり、$G$ は第一可算で `Proj.IsM1(G)` が成り立つ。右平行移動 $U_nx\subseteq g(n,x)$ の場合も同じ。
- 依存: [L-0034](3)（$M_3$ 空間の $g$ 関数は (B) を満たす。存在の保証として使う）、[L-0054]、[L-0281](1)、[D-L1](a)
- 証明:
  1. $U_n^{-1}$ は開（逆元写像は同相）で $e$ を含む。
  2. $O$ を $e$ の開近傍とし、全ての $n$ で $U_n^{-1}\cap N\not\subseteq O$ と仮定する。$x_n\in(U_n^{-1}\cap N)\setminus O$ をとる。$x_n^{-1}\in U_n$ なので $e=x_nx_n^{-1}\in x_nU_n\subseteq g(n,x_n)$（$x_n\in N$ を使う）。
  3. (B) より $x_n\to e$ で、ある $K$ 以降 $x_n\in O$。2 の選び方 $x_n\notin O$ に矛盾。よってある $n$ で $U_n^{-1}\cap N\subseteq O$。
  4. 3 は $e$ の全ての開近傍 $O$ で成り立つ。$O\cap\operatorname{int}N$ に 3 を適用すると、ある $n$ で $U_n^{-1}\cap N\subseteq O\cap \operatorname{int}N$、したがって $U_n^{-1}\cap\operatorname{int}N=U_n^{-1}\cap N\cap\operatorname{int}N\subseteq O$。よって可算族 $\{U_n^{-1}\cap\operatorname{int}N\}_n$（各元は $e$ を含む開集合）は $e$ の開近傍基。$N=G$ なら $\{U_n^{-1}\}$ 自体が開近傍基。
  5. 平行移動 $\lambda_x$（[D-L1](a)）で $x$ に可算開近傍基が移るので $G$ は第一可算。[L-0054] より全ての点が単一 CP 開近傍基を持ち、$C_{\mathrm{CP}}(G)=G$。[L-0281](1) より `Proj.IsM1(G)`。
  6. 右平行移動では $e=x_n^{-1}x_n\in U_nx_n$ を使い、2〜5 と同じ。∎
- 系（対偶）：第一可算でない $M_3$ 位相群 $G$ では、(B) を満たすどの $g$ と、$e$ の開近傍のどの列 $(U_n)$、$e$ のどの近傍 $N$ についても、ある $n$ と $x\in N$ で $xU_n\not\subseteq g(n,x)$ となる。とくに [L-0034] の $g$ を $g(n,x)=xU_n$ の形にとることはできない（ブリーフィングの小さな問い 3 の推論はこの補題で確かめられた）。
- 注意：[L-0054] の主張の全文は確かめていない（ブリーフィングの要約「第一可算なら全点が CP 開近傍基を持つ」だけを使った）。代わりに [標準: Birkhoff–Kakutani の定理（第一可算 $T_0$ 位相群は距離化可能）][文献: Birkhoff 1936; Kakutani 1936][要確認] と、距離空間が $M_1$ であること（SPEC §6）を使っても 5 は出る。

## 目標の証明（または反例）
得られなかった。T の証明にも反例にもなっていない。[D-L1] により残るのは「第一類の $M_3$ 位相群で $e\in A_H(G)$ か」であり、これは示せなかった。

## 行き詰まった箇所
1. **内部をとる段。** [L-0182]（[L-0270](3) で $F=\{e\}$）の CP 閉近傍基 $\mathcal B$ から $\{\operatorname{int}B\}$ をとると CP 性が壊れうる（[X-0003]）。群演算で直す候補として $B\mapsto BV_B$（$V_B$ は $B$ ごとの開近傍）を考えたが、
   - $V_B=V$ を固定すると、$\{BV\}$ は全て $V$ を含むので $e$ の近傍基にならない（$G$ が離散でない限り）。CP 性も、$\operatorname{cl}V$ がコンパクトなら保たれる [D-L3] が、一般には壊れる [D-L4]。
   - $V_B$ を $B$ ごとに小さくとると近傍基にはなるが、CP 性を示す手段が見つからなかった。[D-L3] の証明の段 3 は族全体に共通のコンパクト集合 $\operatorname{cl}V$ を使っており、$V_B$ が動く場合にこれに代わるものは見つからなかった。
2. **必要だが示せなかった主張（自己完結形）。**
   (Q) $G$ を第一類の $M_3$ 位相群、$\mathcal B$ を $e$ の閉集合からなる CP 近傍基とする。このとき開集合の族 $\mathcal W=\bigcup_n\mathcal W_n$（各 $\mathcal W_n$ は CP）で、全ての $W\in\mathcal W$ で $e\in\operatorname{cl}W$、$e$ の全ての開近傍がある $W\in\mathcal W$ を含むものが存在する。
   （[L-0286] により、(Q) の結論は $e\in A_H(G)$ と同値。(Q) は [D-L1] と合わせて T と同値。）
3. **反例側。** 第一類の $M_3$ 位相群で、台帳の「$M_1$ と分かっている型」に入らないものを、この草稿では 1 つも確定できなかった。候補として、層状空間 $X$ 上の自由可換位相群 $A(X)$ が層状になるという結果があったと記憶している [文献: Sipacheva 1993, "On the stratifiability of free Abelian topological groups", Topology Proc. 18][要確認]。もしこれが正しければ、$X$ は $A(X)$ の閉部分空間 [標準: Markov–Graev][要確認] なので、「$M_3$ 群は $M_1$」（T）と「$M_1$ 空間の閉部分空間は $M_1$」（[L-0109](ii)）を合わせると $(P)$ が出る。後者は [L-0109] により $(P)$ と同値なので、この観察からは新しい帰着は得られなかった。$A(X)$ が $M_1$ かどうかは調べていない。

## 探索の記録（短く）
- $\{\operatorname{int}B\}$ を群演算で直す：$B\mapsto BV$（固定）は近傍基にならない。$B\mapsto BV_B$（可変）は CP 性の証明が止まった（上の 1）。
- $\{BK\}$（$K$ はコンパクト、たとえば $e$ に収束する点列と $e$）：[D-L2] で CP だが閉集合で、内部は $\operatorname{int}(B)K$ 程度しか保証されず、開集合の族が得られない。捨てた。
- 平行移動不変な $g$ 関数・近傍割当：[D-L5] で第一可算の場合に限られると分かった。点型単調正規作用素 $\mu$ を平行移動不変にとる案（$\mu(x,xU)=x\nu(U)$）は、条件 [L-0263](1)(ii) が $\nu(W)\nu(U)^{-1}\subseteq W\cup U^{-1}$ を全ての $U,W$ で要求する形になることまで計算した。非第一可算群でこれが満たせるかは調べていない。
- [L-0269] の $C_k(\mathbb P,\mathbb R)$ の構成（[L-0268]）は、$D_s$ への番号づけ、状態関数 $\kappa_f$、clopen 集合での切り落とし（E の 18〜19）といった $\mathbb P$ の木構造と零次元性に依存しており、群演算だけに抽象化する道は見つからなかった。

## 形式化メモ
- [D-L2]：`IsClosedMap` と `isClosedMap_fst_of_compactSpace`（名前は検索していない。要確認）、`Homeomorph` で $(x,k)\mapsto(xk,k)$ を作る。`closure_prod_eq`（要確認）。
- [D-L4]：`EuclideanSpace` ではなく `lp (fun _ : ℕ => ℝ) 2` を使う必要があり、正規直交系の距離計算が面倒。有限次元 $\mathbb R^3$ では同じ例は作れない（[D-L3] により局所コンパクト群では CP が保たれる）ので、無限次元が要る。
- [D-L5]：主に初等的。`TopologicalGroup`、`Filter.HasCountableBasis` / `FirstCountableTopology`（名前は検索していない）。[L-0054]、[L-0281] の形式状態に依存する。
