# 草稿 R22-P1

## 結果の分類
部分結果

標的の主張（$\operatorname{cl}_Y(K_H(Y))=Y$ を満たす全ての空でない $M_3$ 空間 $Y$ に、(a)–(d) を満たす作用素の可算族があること）は**証明できていない**。代替目標 (ア)(イ) も**示せていない**。示したのは次の 3 つである。

- [D-L1]：貼り合わせ `[L-0264]`(1) の仮定 (b)(d) を、$K_H$ の点だけについての 1 条件 (e) に弱めても、同じ結論が出る。弱めた条件は $K_H(X)=\emptyset$ と同値である。
- [D-L2]：$\operatorname{cl}_X(K_H(X))$ が、「$K_H(X)$ との交わりの閉包が距離化可能」な閉集合の可算和なら、$X$ は $M_1$ である。その結果、残る空間 (N) への制約が強くなる。
- [D-L3]：$A_H$ の点の特徴付け。$p\in\operatorname{cl}W$ を求めずに、空でない開集合だけの条件で書ける。

## 目標（明示形）と SPEC との関係

**標的（元の主張）**：任意の空でない $M_3$ 空間 $(Y,\tau)$ について、$\operatorname{cl}_Y(K_H(Y))=Y$ ならば、$Y$ の閉集合の列 $\{Y_k\}_{k\in\mathbb N}$ と写像の列 $\{M^{(k)}\}_{k\in\mathbb N}$ が存在して、$Y=\bigcup_kY_k$ かつ全ての $k$ で $M^{(k)}$ が $Y_k$ に関する (a)–(d) を満たす。

- 標的が真なら、`[L-0264]`(1)、`[L-0151]`(1)（順方向）、`[L-0272]`(4) から SPEC の肯定命題 $(P)$ が従う。逆は調べていない。
- 本草稿で証明するのは、標的より弱い次の 2 種類である。どちらも $(P)$ を証明も反証もしない。
  - 条件 (e) に弱めた貼り合わせ（方向ファイルが許す「(a)–(d) を弱めた条件」に当たる）。
  - その条件が確かめられる空間のクラス（[D-L2]）。

## 概略（5〜10行）

1. `[L-0264]`(1) の証明では、$D^U$ を全ての点で正則閉にするために (b)(d) を使う。しかし `[L-0205]` を使えば、正則閉性に当たる性質は $K_H(X)$ の点だけで足り、しかも $\operatorname{cl}(Q\cap A_H(X))$ に入ることでも足りる。
2. そこで (b)(d) を、$Q:=D\cup M(D,F)$ についての 1 つの条件 (e) に置き換える。貼り合わせの帰納法はそのまま通り、一部は短くなる。
3. $Y_k\cap K_H(X)=\emptyset$ なら $M^{(k)}=\emptyset$ が条件を満たす。したがって $A_H(X)$ に含まれる閉集合には作用素がいらない。
4. $\operatorname{cl}(Y_k\cap K_H(X))$ が距離化可能なら、`[L-0263]`(2) の作用素をその閉包に沿って使えばよい。$Y_k$ 自身の距離化可能性はいらない。
5. この 2 つから [D-L2] が出る。`[L-0265]`(1) の「$F_\sigma$-距離化可能でない」が強められる。
6. $A_H(Y)=\emptyset$ の場合には、この改良は `[L-0264]`(2) を超える情報を与えない。この場合が残る。

## 補題と証明

共通の記法。$\mathbb N=\{0,1,2,\dots\}$。添字付き族 $\{A_i\}_{i\in I}$ が CP とは、全ての $J\subseteq I$ で $\operatorname{cl}\bigcup_{i\in J}A_i=\bigcup_{i\in J}\operatorname{cl}A_i$ となることをいう。閉集合の族では次と同値である。

(CP′) 任意の $J\subseteq I$ と $x\notin\bigcup_{i\in J}A_i$ に対し、$\bigcup_{i\in J}A_i$ と交わらない $x$ の開近傍がある。

### D-L1
- **主張**：$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）とし、$A_H(X)$、$K_H(X)=X\setminus A_H(X)$、$C_{\mathrm{CP}}(X)$ は `[L-0188]` の定義による。$\operatorname{cl},\operatorname{int}$ は $X$ でとる。$Q\subseteq X$ に対し
$$\Gamma(Q):=\operatorname{cl}(\operatorname{int}Q)\cup\operatorname{cl}(Q\cap A_H(X))$$
とおく。閉集合 $Y\subseteq X$ と、$X$ の閉集合の対 $(D,F)$ 全てに $X$ の部分集合 $M(D,F)$ を対応させる写像 $M$ について、次の条件を考える。
  - (a) 全ての $(D,F)$ で $M(D,F)\cap F=\emptyset$。
  - (c) 閉集合の対の族 $\{(D_i,F_i)\}_{i\in I}$ で $\{D_i\}_{i\in I}$ が CP なら、$\{D_i\cup M(D_i,F_i)\}_{i\in I}$ は閉集合からなる CP 族である。
  - (e) 全ての $(D,F)$ で、$Q:=D\cup M(D,F)$ とおくと $(Q\cap Y\cap K_H(X))\setminus F\subseteq\Gamma(Q)$。

  このとき次が成り立つ。
  1. $X$ の閉集合の列 $\{Y_k\}_{k\in\mathbb N}$ で $X=\bigcup_kY_k$ となるものと、各 $k$ で $Y:=Y_k$ について (a)(c)(e) を満たす写像 $M^{(k)}$ が存在するならば、$C_{\mathrm{CP}}(X)=X$ であり、`Proj.IsM1(X)` が成り立つ。
  2. (1) の仮定を満たす $\{Y_k\}$、$\{M^{(k)}\}$ が存在することは、$K_H(X)=\emptyset$ と同値である。
  3. $Y$ について `[L-0264]`(1) の (a)–(d) を満たす写像 $M$ は、$Y$ について (a)(c)(e) を満たす。
- **依存**：`[L-0002]`、`[L-0151]`、`[L-0182]`、`[L-0184]`、`[L-0188]`（定義のみ）、`[L-0205]`、`[L-0263]`
- **証明**：
  1. （$\Gamma$ の性質）$Q\subseteq Q'$ なら $\Gamma(Q)\subseteq\Gamma(Q')$。内部、$A_H(X)$ との交わり、閉包がどれも包含を保つからである。
  2. （(1) の設定）$X=\emptyset$ なら自明。$p\in X$ を固定し、$p\in C_{\mathrm{CP}}(X)$ を示す。各 $l\in\mathbb N$ が無限回現れる写像 $e:\mathbb N\to\mathbb N$ をとり、$Z_k:=Y_{e(k)}$、$M_k:=M^{(e(k))}$ とおく。$X=\bigcup_lY_l$ なので、各 $x\in X$ は無限個の $k$ で $x\in Z_k$ を満たす。`[L-0263]`(1) の写像 $\mu$ をとる：$x\in\mu(x,U)\subseteq U$、$\mu(x,U)$ は開、かつ $\mu(x,U)\cap\mu(y,V)\neq\emptyset$ なら $x\in V$ または $y\in U$。
  3. （$U$ によらない族）$\mathcal D_0$ を `[L-0182]` による $p$ の単一 CP 閉近傍基とし、帰納的に
  $$\mathcal D_{k+1}:=\{D\cup M_k(D,F):D\in\mathcal D_k,\ F\subseteq X\text{ は閉}\}$$
  とおく。各 $\mathcal D_k$ は閉集合からなる CP 族である。$k=0$ は選び方による。$\mathcal D_k$ がそうなら、族 $(D,F)\mapsto D$（$D\in\mathcal D_k$、$F$ は閉）は $\mathcal D_k$ の元を繰り返すだけなので CP で、(c) より $\mathcal D_{k+1}$ もそうである。$x\in X$ に対し
  $$N_k(x):=X\setminus\bigcup\{D\in\mathcal D_{k+1}:x\notin D\}$$
  とおくと、$\mathcal D_{k+1}$ が閉集合の CP 族なので、$N_k(x)$ は $x$ の開近傍である。
  4. （$U$ ごとの列）$p$ の開近傍 $U$ を任意にとる。`[L-0002]` の正則性より、開集合 $U_1$ を $p\in U_1\subseteq\operatorname{cl}U_1\subseteq U$ ととる。$D_0\in\mathcal D_0$ を $D_0\subseteq U_1$ ととり、$E_0:=X\setminus\operatorname{cl}U_1$ とおく。帰納的に
  $$D_{k+1}:=D_k\cup M_k(D_k,\operatorname{cl}E_k),\qquad E_{k+1}:=E_k\cup\bigcup_{x\in Z_k\setminus D_{k+1}}\mu(x,N_k(x))$$
  とおく。$D_k\in\mathcal D_k$ は閉、$E_k$ は開で、どちらも $k$ について増大する。
  5. （不変条件 (I1)）全ての $k$ で $D_k\cap E_k=\emptyset$。$k=0$ は $D_0\subseteq U_1$ による。$k$ で成り立てば、(a) より $D_{k+1}\cap E_k=\emptyset$。$x\in Z_k\setminus D_{k+1}$ なら、$D_{k+1}\in\mathcal D_{k+1}$ と $N_k$ の定義より $N_k(x)\cap D_{k+1}=\emptyset$ なので、$\mu(x,N_k(x))\cap D_{k+1}=\emptyset$。よって $D_{k+1}\cap E_{k+1}=\emptyset$。
  6. （不変条件 (I2)）全ての $k$ で $D_k\cap\operatorname{cl}E_k\cap K_H(X)\subseteq\Gamma(D_k)$。$k=0$：$E_0\subseteq X\setminus U_1$（閉）なので $D_0\cap\operatorname{cl}E_0=\emptyset$。$k$ で成り立つとし、$y\in D_{k+1}\cap\operatorname{cl}E_{k+1}\cap K_H(X)$ とする。
     - $y\in\operatorname{cl}E_k$ のとき：(a) より $y\notin M_k(D_k,\operatorname{cl}E_k)$ なので $y\in D_k$。帰納法の仮定と 1 より $y\in\Gamma(D_k)\subseteq\Gamma(D_{k+1})$。
     - $y\notin\operatorname{cl}E_k$ のとき：$y\in\operatorname{cl}\bigcup_{x\in Z_k\setminus D_{k+1}}\mu(x,N_k(x))$ である。$H:=\operatorname{cl}(Z_k\setminus D_{k+1})$ とおくと、$Z_k$ が閉なので $H\subseteq Z_k$。$y\notin H$ と仮定すると、$\mu(y,X\setminus H)$ は $y$ の開近傍なので、ある $x\in Z_k\setminus D_{k+1}$ で $\mu(x,N_k(x))$ と交わる。$\mu$ の性質より $y\in N_k(x)$ または $x\in X\setminus H$ である。前者は $y\in D_{k+1}$ と $N_k(x)\cap D_{k+1}=\emptyset$ に、後者は $x\in H$ に反する。よって $y\in H\subseteq Z_k$。したがって $y\in(D_{k+1}\cap Z_k\cap K_H(X))\setminus\operatorname{cl}E_k$ で、$(D_k,\operatorname{cl}E_k)$ に対する (e) より $y\in\Gamma(D_{k+1})$。
  7. （極限）$D^U:=\bigcup_kD_k$、$E^U:=\bigcup_kE_k$ とおく。(I1) と単調性より $D^U\cap E^U=\emptyset$。$x\notin D^U$ なら、$x\in Z_k$ となる**どの** $k$ についても $x\in Z_k\setminus D_{k+1}$ なので
  $$\mu(x,N_k(x))\subseteq E_{k+1}\subseteq E^U.\qquad(\ast)$$
  そのような $k$ は存在するので $E^U=X\setminus D^U$ であり、$D^U$ は閉である。$E_0\subseteq E^U$ より $D^U\subseteq\operatorname{cl}U_1\subseteq U$。また $p\in\operatorname{int}D_0\subseteq\operatorname{int}D^U$。
  8. （$K_H$ の点）$D^U\cap K_H(X)\subseteq\Gamma(D^U)$ を示す。$x\in D^U\cap K_H(X)$ とし、$x\in D_m$ となる $m$ と、$n\ge m$ かつ $x\in Z_n$ となる $n$ をとる。$x\in\operatorname{cl}E_n$ なら (I2) より $x\in\Gamma(D_n)$。$x\notin\operatorname{cl}E_n$ なら $x\in(D_{n+1}\cap Z_n\cap K_H(X))\setminus\operatorname{cl}E_n$ なので、(e) より $x\in\Gamma(D_{n+1})$。どちらでも 1 より $x\in\Gamma(D^U)$。
  9. （CP 性）$\mathcal C:=\{D^U:U\text{ は }p\text{ の開近傍}\}$ は閉集合の CP 族である。$p$ の開近傍の集合 $\mathcal U$ と、全ての $U\in\mathcal U$ で $x\notin D^U$ となる $x$ をとる。$k$ を $x\in Z_k$ となる最小の数とする。$k$、$N_k(x)$、$\mu(x,N_k(x))$ は $U$ によらない。(∗) より、全ての $U\in\mathcal U$ で $\mu(x,N_k(x))\cap D^U=\emptyset$。よって (CP′) が成り立つ。
  10. （$p\in C_{\mathrm{CP}}(X)$）8 より、全ての $Q\in\mathcal C$ が `[L-0205]` の仮定（その主張文にある同値な形 $Q\cap K_H(X)\subseteq\operatorname{cl}(\operatorname{int}Q)\cup\operatorname{cl}(Q\cap A_H(X))$）を満たす。$D^U\subseteq U$ なので $(D^U,U)$ は `[L-0205]` の $\Lambda$ に属する。`[L-0205]`(2) より、開集合 $V_U:=\operatorname{int}(\operatorname{cl}W(D^U,U))$ は $p\in\operatorname{int}D^U\subseteq V_U\subseteq U$ を満たし、$\{V_U\}$ は CP 族 $\mathcal V$ の部分族なので CP である。よって $\{V_U\}$ は $p$ の CP 開近傍基である。
  11. （(1) の結論）$p$ は任意だったので $C_{\mathrm{CP}}(X)=X$。`[L-0151]`(1)（全点が CP 開近傍基を持つ $M_3$ 空間は $M_1$、の向き）より `Proj.IsM1(X)`。
  12. （(2)）仮定を満たすものがあれば、(1) と `[L-0184]`(1) の $C_{\mathrm{CP}}(X)\subseteq A_H(X)$ より $K_H(X)=\emptyset$。逆に $K_H(X)=\emptyset$ なら、全ての $k$ で $Y_k:=X$、$M^{(k)}(D,F):=\emptyset$ とおく。(a) は自明、(c) は $\{D_i\}$ が閉集合の CP 族であることそのもの、(e) は左辺が空なので成り立つ。
  13. （(3)）(a)(c) は同じ条件である。(e)：$y\in(Q\cap Y)\setminus F$ とする。$y\in M(D,F)$ なら、(d) より $y\in\operatorname{cl}\operatorname{int}M(D,F)\subseteq\Gamma(Q)$。$y\in D$ なら、(b) より $y\in\operatorname{int}M(D,F)\subseteq\operatorname{int}Q\subseteq\Gamma(Q)$。∎

### D-L2
- **主張**：$A_H$、$K_H$、$C_{\mathrm{CP}}$ は `[L-0188]` の定義による。$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）とし、$K_{\mathrm{cl}}:=\operatorname{cl}_X(K_H(X))$ とおく。
  1. $X$ の閉集合の列 $\{Y_k\}_{k\in\mathbb N}$ が存在して、$K_{\mathrm{cl}}=\bigcup_kY_k$ であり、かつ各 $k$ で部分空間 $\operatorname{cl}_X(Y_k\cap K_H(X))$ が距離化可能（空集合を許す）ならば、$K_H(X)=\emptyset$、$C_{\mathrm{CP}}(X)=X$ であり、`Proj.IsM1(X)` が成り立つ。（$Y_k$ 自身の距離化可能性は仮定しない。）
  2. $W\in\tau$ が $W\cap K_{\mathrm{cl}}\neq\emptyset$ を満たすとする。このとき、$W\cap K_{\mathrm{cl}}=\bigcup_{k\in\mathbb N}Y_k$ となる $W$ の閉集合の列 $\{Y_k\}$ で、全ての $k$ について部分空間 $\operatorname{cl}_W(Y_k\cap K_H(X))$ が距離化可能であるものは存在しない。
  3. $Y$ を空でない $M_3$ 空間で $\operatorname{cl}_Y(K_H(Y))=Y$ を満たすもの（とくに `[L-0273]` の (N) を満たすもの）とし、$O$ を $Y$ の空でない開集合とする。$O\cap A_H(Y)$ が $O$ の $F_\sigma$ 集合（$O$ の閉集合の可算和。空集合を許す）ならば、$O\cap K_H(Y)$ は、部分空間として距離化可能な $O$ の閉集合の可算和には含まれない。
- **依存**：[D-L1]、`[L-0002]`、`[L-0005]`、`[L-0188]`、`[L-0263]`
- **証明**：
  1. （(1)：被覆）$X\setminus K_{\mathrm{cl}}$ は開なので、$M_3$ 空間の定義（`SPEC.md` §2.6 (i)）の写像 $S$ を使うと $X\setminus K_{\mathrm{cl}}=\bigcup_n\operatorname{cl}_X(S(X\setminus K_{\mathrm{cl}})(n))$ となる。右辺の各項 $T_n$ は $X$ の閉集合で、$K_H(X)$ と交わらない。よって $X$ は、閉集合の可算族 $\{Y_k\}_k\cup\{T_n\}_n$ の和である。これを $\mathbb N$ で番号付ける。
  2. （(1)：$T_n$ の作用素）$M(D,F):=\emptyset$ とおく。$T_n\cap K_H(X)=\emptyset$ なので、$Y:=T_n$ についての [D-L1](a)(c)(e) が成り立つ（(c) は $\{D_i\}$ が閉集合の CP 族であることそのもの）。
  3. （(1)：$Y_k$ の作用素）$L_k:=\operatorname{cl}_X(Y_k\cap K_H(X))$ は $X$ の閉集合で距離化可能なので、`[L-0263]`(2) を $Z:=L_k$ に適用して、$L_k$ について (a)–(d) を満たす $M$ をとる。[D-L1](3) より、$M$ は $Y:=L_k$ について (a)(c)(e) を満たす。$Y_k\cap K_H(X)\subseteq L_k\cap K_H(X)$ なので、$M$ は $Y:=Y_k$ についても (e) を満たす。(a)(c) は $Y$ によらない。
  4. （(1)：結論）1〜3 で得た閉被覆と作用素に [D-L1](1)(2) を適用する。
  5. （(2)）そのような列があるとする。$W$ は `[L-0005]` より $M_3$ 空間で、`[L-0188]`(3)（$X$ は `[L-0002]` より $T_3$）より $K_H(W)=K_H(X)\cap W$。$W$ は開なので $\operatorname{cl}_W(K_H(X)\cap W)=W\cap K_{\mathrm{cl}}$。各 $Y_k\subseteq W$ について $Y_k\cap K_H(W)=Y_k\cap K_H(X)$ である。(1) を空間 $W$ に適用すると $K_H(X)\cap W=\emptyset$ となり、$W$ が開なので $W\cap K_{\mathrm{cl}}=\emptyset$。仮定に反する。
  6. （(3)）$O\cap A_H(Y)=\bigcup_jA_j$（$A_j$ は $O$ の閉集合）とし、$O\cap K_H(Y)\subseteq\bigcup_jB_j$（$B_j$ は $O$ の閉集合で距離化可能）と仮定する。$O=\bigcup_jA_j\cup\bigcup_jB_j$ である。$A_j\cap K_H(Y)=\emptyset$ なので $\operatorname{cl}_O(A_j\cap K_H(Y))=\emptyset$。$\operatorname{cl}_O(B_j\cap K_H(Y))\subseteq B_j$ は距離化可能空間の部分空間なので距離化可能である。$\operatorname{cl}_Y(K_H(Y))=Y$ より $O\cap\operatorname{cl}_Y(K_H(Y))=O\neq\emptyset$。よって、(2) を $X:=Y$、$W:=O$ として適用すると矛盾する。∎

**既存の結果との関係**：`[L-0265]`(1) は「$W\cap K_{\mathrm{cl}}$ が距離化可能な閉集合の可算和でない」を述べる。$Y_k$ が距離化可能なら $\operatorname{cl}(Y_k\cap K_H(X))\subseteq Y_k$ も距離化可能なので、[D-L2](2) はそれを含む。$A_H(X)$ の側に距離化可能性を求めない点が新しい。`[L-0266]`(1)（$K_H(X)\cap O$ が $\sigma$-離散の場合）は、$O\cap A_H(X)$ が $F_\sigma$ であることを仮定しないので、[D-L2] には含まれない。

### D-L3
- **主張**：$X$ を任意の位相空間、$p\in X$ とし、$A_H(X)$ は `[L-0188]` の定義による。次の 2 条件は同値である。
  - (i) $p\in A_H(X)$。
  - (ii) $X$ の空でない開集合の族 $\mathcal L$ が存在して、(ii-1) $p$ の任意の開近傍 $O$ に対し $L\subseteq O$ となる $L\in\mathcal L$ があり、(ii-2) 任意の $\mathcal L'\subseteq\mathcal L$ と、$x\neq p$ を満たす任意の $x\in\operatorname{cl}\bigcup\mathcal L'$ に対し、$x\in\operatorname{cl}L$ となる $L\in\mathcal L'$ がある。

  （(ii) では $p\in\operatorname{cl}L$ も、$p$ における閉包保存性も求めない。）
- **依存**：`[L-0188]`（定義のみ）
- **証明**：
  1. （(i)⇒(ii)）$p\in A_H(X)$ を証する CP 開族 $\mathcal W$ をとり、$\mathcal L:=\mathcal W$ とおく。全ての $W\in\mathcal W$ で $p\in\operatorname{cl}W$ なので $W\neq\emptyset$。(ii-1) は $A_H$ の定義、(ii-2) は CP 性による。
  2. （(ii)⇒(i)）$p$ の開近傍 $O$ に対し $W_O:=\bigcup\{L\in\mathcal L:L\subseteq O\}$ とおく。これは開で $W_O\subseteq O$ を満たす。
  3. （$p\in\operatorname{cl}W_O$）$P$ を $p$ の開近傍とする。(ii-1) より $L\subseteq O\cap P$ となる $L\in\mathcal L$ がある。$L\neq\emptyset$ かつ $L\subseteq W_O\cap P$ なので $W_O\cap P\neq\emptyset$。
  4. （CP 性）$\mathcal O$ を $p$ の開近傍の集合とし、$x\in\operatorname{cl}\bigcup_{O\in\mathcal O}W_O$ とする。閉包が空でないので $\mathcal O\neq\emptyset$ である。$x=p$ なら、3 より任意の $O\in\mathcal O$ で $x\in\operatorname{cl}W_O$。$x\neq p$ なら、$\mathcal L':=\{L\in\mathcal L:\exists O\in\mathcal O,\ L\subseteq O\}$ について $\bigcup_{O\in\mathcal O}W_O=\bigcup\mathcal L'$ なので、(ii-2) より $x\in\operatorname{cl}L$ となる $L\in\mathcal L'$ がある。$L\subseteq O$ となる $O\in\mathcal O$ をとると $x\in\operatorname{cl}W_O$。よって $\{W_O\}$ は $p\in A_H(X)$ を証する CP 開族である。∎

**使い道**：$K_H(Y)$ の点 $p$ では、$p$ を除いて閉包保存な開族を何ととっても、その元を 1 つも含まない $p$ の開近傍がある。したがって `[L-0273]`(3)(i) の場合（$A_H(Y)=\emptyset$）を排除するには、ある 1 点 $p$ で (ii) の $\mathcal L$ を作れば足りる。$\mathcal L$ の元が $p$ に近づくことを、元ごとに確かめる必要はない。

## 目標の証明（または反例）
標的の証明も反例もない。標的に対して確定したのは次の点である。

- [D-L1](2) より、$X$ が (a)(c)(e) を満たす作用素の可算族を持つことは $K_H(X)=\emptyset$ と同値である。したがって標的の (b)(d) を (e) に弱めた主張は、「$\operatorname{cl}_Y(K_H(Y))=Y$ を満たす空でない $M_3$ 空間 $Y$ は存在しない」と同値で、`[L-0272]`(5) より「全ての $M_3$ 空間で $K_H=\emptyset$」とも同値である。
- [D-L2](1) は、この弱い条件を実際に確かめられる空間のクラスを与える。
- [D-L2](2)(3) は、非 $M_1$ の例が満たすべき条件を `[L-0273]` の (N) より強くする。

元の (a)–(d) についての逆（$C_{\mathrm{CP}}(X)=X$ なら (a)–(d) の作用素の可算族があるか）は調べていない。

## 行き詰まった箇所（あれば）

**1. $A_H(X)$ が $F_\sigma$ でない場合。** [D-L1] の貼り合わせでは、各 $x\notin D^U$ を、$U$ によらない段階 $k$ で除く必要がある。$x\in A_H(X)$ なら $x$ 自身に正則閉性はいらない。しかし、段階 $k$ で除く点の集合 $R_k\subseteq A_H(X)$ が閉でないと、$\operatorname{cl}(R_k\setminus D_{k+1})$ に $D_{k+1}\cap K_H(X)$ の点 $y$ が入りうる。その $y$ が $\Gamma(D_{k+1})$ に入ることを示せない。足りない主張は次である。

> **（未証明 T）** $(X,\tau)$ が $M_3$ 空間で、$K_H(X)\subseteq\bigcup_{k\in\mathbb N}Y_k$、各 $Y_k$ が $X$ の閉集合で部分空間として距離化可能ならば、$K_H(X)=\emptyset$ である。

`[L-0266]`(1) は、$Y_k$ が閉離散の場合に当たる。[D-L2](3) は、さらに $A_H(X)$ が $F_\sigma$ の場合に当たる。`[L-0266]` の証明の集合 $\mathcal K$ と $T$ の分け方を距離化可能な層に移す方法を考えたが、次の 2 点で止まった。
  - $T\cap Y_k$ が $Y_k$ で閉とは限らず、その点に割り当てる開近傍の族を $X$ で局所有限にできない。閉離散の層では、部分集合が自動的に閉なので問題にならない。
  - $\mathcal K$ の点ごとに選ぶ $y_t$ の集合を、$\mathcal K$ の点で局所有限にできない。

**2. $A_H(Y)=\emptyset$ の場合。** このとき (e) は $(Q\cap Y_k)\setminus F\subseteq\operatorname{cl}(\operatorname{int}Q)$ となり、$K_H$ の点だけに条件を絞る利点がなくなる。距離化可能でない閉集合 $Y_k$ に沿う作用素が本当に必要で、これは作れていない。足りない主張は次である。

> **（未証明 S）** 空でない任意の $M_3$ 空間 $Y$ で $A_H(Y)\neq\emptyset$ である。

[D-L3] より、(S) は「ある $p\in Y$ について、[D-L3] の (ii) を満たす $\mathcal L$ がある」と言い換えられる。

**3. (ア)(イ)。** (ア)（第一可算な $Z$）は示せなかった。障害は R21-P1 と同じで、$x\in Z$ の近くで一様な $j_0$ がとれないことである。(イ) の具体例も得られなかった。

## 探索の記録（短く）
- **$\sigma$-閉離散な稠密集合の点に、CP 閉近傍基の元を次々に足して $D$ を広げる方法**：1 段なら CP 性は保たれる見込みだが、足した近傍の境界に新しい不良点が出る。可算回くり返すと、足した近傍の中心が作る無限の枝 $z^0,z^1,\dots$ の極限点 $x$ で CP 性が失われうる。$x$ がどの段階でも $E$ に入らないからである（詳細は書き下していない）。
- **列型（sequential）の $M_3$ 空間に限る方法**：上の枝の問題が残り、証明に至らなかった。`[L-0184]`(4) により列型空間では $A_H$ は閉なので、この場合に残るのは $A_H=\emptyset$ の場合だと見ているが、そこで $A_H$ の点を作れなかった。
- **$A_H$ が稠密な場合に、$A_H$ の $\sigma$-閉離散部分集合 $\bigcup_nA_n$ を使って $D$ に $\bigcup_n(A_n\cap V_n(D))$ を足す方法**（$V_n$ は `[L-0146]` の割当列）：CP 性は保たれる見込みだが、$D$ の点が足した集合の閉包に入るには「任意の近傍 $O\ni y$ に対し、ある $n$ で $A_n\cap V_n(y)\cap O\neq\emptyset$」が必要で、番号 $n$ がそろわない。`[X-0027]` と同じ型の障害である。
- 計算実験は行っていない。対象が非可算の空間で、有限の計算で確かめられる部分がなかったためである。

## 形式化メモ
- [D-L3] は任意の位相空間で成り立ち、`closure`、`Set.sUnion`、`IsOpen` だけで書ける。`[L-0188]`（形式検証済み）の定義を再利用でき、形式化の候補として最も軽い。
- [D-L1] は、写像 $M^{(k)}$ を仮定として受け取れば、必要なのは列の再帰的定義（$D_k$、$E_k$、$\mathcal D_k$）と、`[L-0263]`(1)、`[L-0182]`、`[L-0205]`、`[L-0151]`(1) である。難所は、$\mathcal D_k$ と $N_k$ が $U$ によらないことを、再帰の定義の順序で表す点である。
- [D-L2] は、`[L-0263]`(2) の形式化（局所有限な精密化と距離化可能性）に依存するので重い。
