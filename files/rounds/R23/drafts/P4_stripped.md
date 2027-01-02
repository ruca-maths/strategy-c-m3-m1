# 草稿 R23-P4

## 結果の分類
部分結果（目標の主張は証明も反証もできなかった。反例は構成していない）

## 目標（明示形）と SPEC との関係
用語：$\sigma$-CP $\pi$-基は [L-0284] の定義による。CP は閉包保存。$\mathbb N=\{0,1,2,\dots\}$。
**目標 (T)**：全ての空でない $M_3$ 空間 $Y$ は、$\sigma$-CP $\pi$-基を持つ空でない開部分空間を含む。
SPEC の肯定命題 (P) があれば (T) は出る（$\sigma$-CP 開基は $\sigma$-CP $\pi$-基）。(T) から (P) が出ることは示していない。

得たもの：
1. (T) は、より強い形「全ての $M_3$ 空間（全体）が $\sigma$-CP $\pi$-基を持つ」と、命題として同値（D-L2）。
2. $X$ が Baire なら $\sigma$-離散な $\pi$-基を持つ（D-L3）。
3. $X$ が可算個の閉離散集合の和なら、clopen な $\sigma$-CP **開基**を持つ。したがって $M_1$（D-L4）。第一可算性は仮定しない。
4. (T) が偽の場合、反例は「第一類で、空でない $\sigma$-離散開集合を持たない開部分空間」の中にある（D-L5）。

D-L4 の結論は、文献の「$F_\sigma$-距離化可能な $M_3$ は $M_1$」（Gruenhage 1980 [要確認]、Q-0022。原論文未読）に含まれるはずで、新しい定理とは主張しない。ここでは自己完結した証明を与える（前提には文献を使わない）。

## 概略（5〜10行）
- 開部分空間 $Z$ の $\pi$-基は、$Z$ の層化で層に切り分けると、全空間で CP になる（D-L1）。よって稠密開部分空間の $\pi$-基は全体の $\pi$-基になり、極大互素族の議論で「局所」から「全体」が出る。
- Baire なら、$\sigma$-離散閉ネットワークの元の内部が $\pi$-基になる。
- $\sigma$-閉離散な空間では、点 $z$ ごとの clopen 近傍 $C_z$ を段ごとに入れ子か互素になるように取り、$V(U)=X\setminus\bigcup_{z\notin U}C_z$ とすると CP な開近傍基になる。
- 残るのは第一類で $\sigma$-離散でない部分である。そこでは (T) の真偽は分からない。

## 補題と証明

### D-L1
- 主張: $X$ を $M_3$ 空間、$Z\subseteq X$ を開集合とし、部分空間 $Z$ が $\sigma$-CP $\pi$-基 $\bigcup_n\mathcal B_n$ を持つとする。このとき $X$ の開集合からなる族 $\mathcal B'=\bigcup_{(n,m)}\mathcal B_{n,m}$ で、各 $\mathcal B_{n,m}$ は $X$ で CP、元は $Z$ に含まれ、$Z$ の任意の空でない開集合は $\mathcal B'$ の空でない元を含むものがある。とくに $Z$ が $X$ で稠密なら、$X$ は $\sigma$-CP $\pi$-基を持つ。
- 依存: なし（$M_3$ の定義のみ）
- 証明:
  1. $S$ を $X$ の層化とする（SPEC §2.6）。$Z=\bigcup_mS(Z,m)$ かつ $\operatorname{cl}_XS(Z,m)\subseteq Z$。
  2. $\mathcal B_{n,m}:=\{B\in\mathcal B_n: B\subseteq S(Z,m)\}$ とおく。$Z$ は開なので、各元は $X$ の開集合。
  3. CP 性：$\mathcal S\subseteq\mathcal B_{n,m}$ とする。$\operatorname{cl}_X\bigcup\mathcal S\subseteq\operatorname{cl}_XS(Z,m)\subseteq Z$。よって $\operatorname{cl}_X\bigcup\mathcal S=\operatorname{cl}_Z\bigcup\mathcal S=\bigcup_{B\in\mathcal S}\operatorname{cl}_ZB\subseteq\bigcup_{B\in\mathcal S}\operatorname{cl}_XB$（中の等号は $\mathcal B_n$ の $Z$ での CP 性）。逆の包含は常に成り立つ。
  4. $\pi$-基：$\emptyset\ne U\subseteq Z$ を開集合とする。$x\in U$ と、$x\in S(Z,m)$ となる $m$ をとる。$U\cap S(Z,m)$ は空でない開集合なので、ある $n$ と $\emptyset\ne B\in\mathcal B_n$ で $B\subseteq U\cap S(Z,m)$。この $B$ は $\mathcal B_{n,m}$ の元である。
  5. $Z$ が稠密なら、$X$ の空でない開集合 $U$ に対し $U\cap Z\ne\emptyset$ なので 4 が使える。$\mathbb N^2$ は可算なので番号を付け直せる。∎

### D-L2
- 主張: 次の 2 命題は同値である。(a) 全ての $M_3$ 空間は $\sigma$-CP $\pi$-基を持つ。(b) 全ての空でない $M_3$ 空間は、$\sigma$-CP $\pi$-基を持つ空でない開部分空間を含む。
- 依存: [D-L1], [L-0005]
- 証明:
  1. (a)⇒(b) は開部分空間として全体をとる。
  2. (b)⇒(a)：$X$ を $M_3$ 空間とする（$X=\emptyset$ なら空族でよい）。空でない開集合で、部分空間として $\sigma$-CP $\pi$-基を持つものからなる互素な族のうち、極大なもの $\mathcal V$ をとる（[標準: Zorn の補題]）。$Z:=\bigcup\mathcal V$ とおく。
  3. $Z$ は稠密である。そうでないなら $W:=X\setminus\operatorname{cl}Z\ne\emptyset$ は $M_3$ 空間（[L-0005]）で、(b) より $W$ の中に条件を満たす空でない開集合がある。これは $X$ でも開で $Z$ と互素なので、極大性に反する。
  4. 各 $V\in\mathcal V$ の $\pi$-基を $\bigcup_n\mathcal B^V_n$ とし、$\mathcal B_n:=\bigcup_V\mathcal B^V_n$ とおく。各 $V$ は $Z$ で clopen で互素である。$\mathcal S\subseteq\mathcal B_n$ を $\mathcal S=\bigcup_V\mathcal S_V$ と分けると、$x\in V$ かつ $x\in\operatorname{cl}_Z\bigcup\mathcal S$ ならば、近傍 $V$ は他の $\mathcal S_{V'}$ と交わらないので $x\in\operatorname{cl}_Z\bigcup\mathcal S_V$。$V$ での CP 性より $x$ はある元の閉包に入る。よって $\mathcal B_n$ は $Z$ で CP。
  5. $Z$ の空でない開集合はある $V$ と空でない開集合で交わるので、$\bigcup_n\mathcal B_n$ は $Z$ の $\pi$-基。D-L1 を稠密開集合 $Z$ に使う。∎

（注：(b) を全空間について仮定する形の同値である。一つの空間 $Y$ については、「全ての空でない開集合が条件を満たす開集合を含む」ならば $Y$ 全体が持つ、が 2〜5 で示されている。）

### D-L3
- 主張: $X$ を $M_3$ 空間、$G\subseteq X$ を開集合で、$G$ の空でない開部分集合はどれも $X$ の第一類集合でないとする（$G$ が Baire 空間ならこれを満たす）。このとき $G$ は $\sigma$-CP（実は $\sigma$-離散）な $\pi$-基を持つ。
- 依存: [L-0035]
- 証明:
  1. $\bigcup_r\mathcal N_r$ を [L-0035] の $\sigma$-離散閉ネットワークとし、$\mathcal T_r:=\{\operatorname{int}N: N\in\mathcal N_r,\ N\subseteq G,\ \operatorname{int}N\ne\emptyset\}$ とおく。これは離散な開族の縮小なので、$G$ で CP。
  2. $\emptyset\ne U\subseteq G$ を開集合とし、$F_r:=\bigcup\{N\in\mathcal N_r:N\subseteq U\}$ とおく。離散閉族の和なので $F_r$ は閉で、ネットワーク性より $U=\bigcup_rF_r$。
  3. $U$ は第一類でないので、ある $r$ で $\operatorname{int}F_r\ne\emptyset$。$x\in\operatorname{int}F_r$ と、$\mathcal N_r$ の高々 1 元としか交わらない開近傍 $O_x$ をとる。$x$ は $\mathcal N_r$ のある元 $N\subseteq U$ に入るので、$O_x\cap\operatorname{int}F_r\subseteq N$。よって $x\in\operatorname{int}N$ で、$\operatorname{int}N\in\mathcal T_r$、$\operatorname{int}N\subseteq U$。∎

### D-L4
- 主張: $X$ を $M_3$ 空間とし、$X=\bigcup_{n\in\mathbb N}D_n$（各 $D_n$ は $X$ の閉離散集合）とする。このとき $X$ は clopen 集合からなる $\sigma$-CP 開基を持つ。したがって $X$ は $M_1$ 空間である。
- 依存: [L-0002], [L-0013], [L-0024]
- 証明:
  $D_n$ の部分集合は閉離散なので、$D_n$ は互いに素としてよい。$x\in D_n$ のとき $\lambda(x):=n$。$D_{<n}:=\bigcup_{m<n}D_m$（閉）。$X$ は $T_1$ かつ正規（[L-0002], [L-0013]）。

  **(0) 互いに素な閉集合 $A,B$ は clopen 集合で分離できる。**
  1. 正規性で、開集合 $U_0\supseteq A$、$V_0\supseteq B$ を閉包が互いに素になるように取る。
  2. $U_n,V_n$（閉包が互いに素）があるとする。$E:=\operatorname{cl}U_n\cup(D_n\setminus\operatorname{cl}V_n)$、$F:=\operatorname{cl}V_n$ は互いに素な閉集合である。正規性で、開集合 $U_{n+1}\supseteq E$、$V_{n+1}\supseteq F$ を閉包が互いに素になるように取る。$D_n\subseteq U_{n+1}\cup V_{n+1}$ である。
  3. $\bigcup U_n$、$\bigcup V_n$ は開で、増大列なので互いに素であり、$X$ を覆う。よって clopen で $A,B$ を分離する。
  とくに、$z$ の任意の開近傍は $z$ の clopen 近傍を含む。

  **(1) 単調正規の点版。** [L-0013] の $H$ に対し $H'(A,B):=H(A,B)\setminus\operatorname{cl}H(B,A)$ とおく。$A\subseteq H'(A,B)$（$\operatorname{cl}H(B,A)\cap A=\emptyset$）、$H'$ は開で、同じ単調性を持ち、$H'(A,B)\cap H'(B,A)=\emptyset$。開集合 $W\ni x$ に対し $h(x,W):=H'(\{x\},X\setminus W)$ とおく。これは $x$ を含み $W$ に含まれる開集合である。さらに
  $$x\notin W',\ z\notin U\ (x\in U,\ z\in W')\ \Rightarrow\ h(x,U)\cap h(z,W')=\emptyset$$
  が成り立つ。実際、単調性より $h(x,U)\subseteq H'(\{x\},\{z\})$、$h(z,W')\subseteq H'(\{z\},\{x\})$ である（$x\ne z$ は $z\notin U$ から出る）。

  **(2) $p\in X$ を固定し、$z\in X\setminus\{p\}$ に clopen 近傍 $C_z$ を $\lambda(z)$ について帰納的に作る。** $\lambda(z)=n$ とする。$D_n\setminus\{p\}$ は閉離散なので、[L-0024] より、$z\in O_z$ となる離散開族 $\{O_z:z\in D_n\setminus\{p\}\}$ がある。開集合
  $$h\bigl(z,\ X\setminus(\{p\}\cup D_{<n})\bigr)\ \cap O_z\ \cap\ \bigcap\{C_y:\lambda(y)<n,\ y\ne p,\ z\in C_y\}$$
  は $z$ を含む。（最後の共通部分は、各段 $m<n$ の族が互素なので高々 $n$ 個の集合の共通部分である。空な共通部分は $X$ とする。）(0) により、この中に clopen な $C_z\ni z$ を取る。次が成り立つ。
   - (i) $p\notin C_z$。
   - (ii) $C_z\cap D_m=\emptyset$（$m<\lambda(z)$）で、$C_z\cap D_{\lambda(z)}=\{z\}$（$z'\ne z$ が同じ段なら $z'\in O_{z'}$ で $O_{z'}\cap O_z=\emptyset$。$z'=p$ は (i)）。
   - (iii) 各段の $\{C_z\}$ は離散な clopen 族。
   - (iv) $\lambda(y)<\lambda(z)$ かつ $z\in C_y$ ならば $C_z\subseteq C_y$。

  **(3) $p$ の開近傍 $U$ に対し $V(U):=X\setminus\bigcup\{C_z:z\in X\setminus U\}$ とおく。** $p\in U$ より $z\ne p$ なので定義できる。$z\in C_z$ より $V(U)\subseteq U$。(i) より $p\in V(U)$。

  **(4) $V(U)$ は clopen。** 閉であることは (iii) と開集合の和の補集合だから。開であることを示す。$x\in V(U)$ とする。
   - $x=p$：$z\notin U$ なら、(1) を $W'=X\setminus(\{p\}\cup D_{<\lambda(z)})$ に使うと（$p\notin W'$）、$h(p,U)\cap C_z=\emptyset$。よって $h(p,U)\subseteq V(U)$。
   - $x\ne p$：$z\notin U$ で $\lambda(z)\le\lambda(x)$ のものの $C_z$ は、有限個の離散閉族の元なので、和は閉で $x$ を含まない。$\lambda(z)>\lambda(x)$ のものは、$x\in D_{<\lambda(z)}$ より $x\notin W'$ なので、(1) より $h(x,U)\cap C_z=\emptyset$（$x\in V(U)\subseteq U$）。よって $x$ は $V(U)$ に含まれる近傍を持つ。

  **(5) $\{V(U)\}$ は CP。** $x\in\operatorname{cl}\bigcup_{U\in\mathcal S}V(U)$ とする。$x=p$ なら全ての $U$ で $p\in V(U)$（$\mathcal S\ne\emptyset$）。$x\ne p$ なら、ある $U\in\mathcal S$ で $C_x\cap V(U)\ne\emptyset$。$x\notin V(U)$ と仮定すると、$x\in C_z$ となる $z\notin U$ がある。
   - $z=x$：$C_x$ は $V(U)$ から除かれているので矛盾。
   - $z\ne x$：(ii) より $\lambda(z)<\lambda(x)$。(iv) より $C_x\subseteq C_z$ で、$C_x\cap V(U)=\emptyset$。矛盾。
  よって $x\in V(U)$。

  **(6) 開基。** (3)〜(5) より、各 $p$ は clopen な CP 開近傍基 $\{V_p(U)\}$ を持つ。$n$ ごとに、[L-0024] より $p\in O_p$ となる離散開族 $\{O_p:p\in D_n\}$ を取り、$\mathcal B_n:=\{V_p(U):p\in D_n,\ U\text{ は開},\ p\in U\subseteq O_p\}$ とおく。$V_p(U)\subseteq O_p$ で、$\{O_p\}$ は離散、各 $p$ の族は CP なので、$\mathcal B_n$ は CP。$p\in D_n$ と開近傍 $U$ に対し $p\in V_p(U\cap O_p)\subseteq U$。よって $\bigcup_n\mathcal B_n$ は $\sigma$-CP な clopen 開基である。$X$ は $T_3$（[L-0002]）なので $M_1$。∎

### D-L5（反例側の制約と、$A_H$ への帰結）
- 主張: $X$ を $M_3$ 空間とする。
  (1) $X$ が $\sigma$-CP $\pi$-基を持たないならば、空でない開集合 $R\subseteq X$ で次を満たすものがある：$R$ は第一類である。$R$ の空でない開部分集合はどれも、$\sigma$-CP $\pi$-基を持たず、可算個の閉離散集合の和でもない（とくに $R$ に孤立点はない）。
  (2) $G\subseteq X$ が開で Baire、$p\in\operatorname{int}\operatorname{cl}G$、$\pi_{\mathrm{cl}}(p,X)<\mathfrak d$ ならば、$p\in A_H(X)$。
- 依存: [D-L1], [D-L2], [D-L3], [D-L4], [L-0005], (2) は [L-0284]
- 証明:
  1. (1)：D-L2 の証明の 2〜5 の対偶より、空でない開集合 $R$ で、その空でない開部分集合が一つも $\sigma$-CP $\pi$-基を持たないものがある（具体的には $R=X\setminus\operatorname{cl}Z$）。
  2. $R$ の空でない開部分空間は $M_3$（[L-0005]）である。可算個の閉離散集合の和なら D-L4 より $\sigma$-CP 開基を持つので、1 に反する。
  3. $R$ の空でない開部分集合 $G'$ が Baire なら、D-L3 より $\pi$-基を持つので、1 に反する。よって $R$ の空でない開集合はどれも Baire でなく、それぞれ空でない第一類の開部分集合を含む。互いに素な第一類開集合の極大族の和は、$R$ で稠密な第一類開集合である。その補集合は疎なので、$R$ は第一類である（[標準: Banach の範疇定理]の議論）。
  4. (2)：$W:=\operatorname{int}\operatorname{cl}G$ とする。$G\subseteq W$ は $W$ で稠密な開集合で、D-L3 より $\pi$-基を持つ。$W$ は $M_3$ なので、D-L1 より $W$ は $\sigma$-CP $\pi$-基を持つ。[L-0284](2) より $p\in A_H(X)$。∎

## 目標の証明（または反例）
目標 (T) は証明していない。反例も構成していない。到達点は D-L2（同値な強い形）、D-L3・D-L4（二つのクラスでの肯定）、D-L5（反例があるとすればどこか）である。$\pi_{\mathrm{cl}}\ge\mathfrak d$ の点の型は D-L5(2) でも残るので、主定理は解けていない。

## 行き詰まった箇所
**残る問い**：第一類で、空でない $\sigma$-離散開集合を持たない $M_3$ 空間は、$\sigma$-CP $\pi$-基を持つか。

$\sigma$-閉離散な稠密集合 $D=\bigcup D_n$ は常に取れる。必要なのは、各 $d\in D$ の近傍に小さい開集合を与える $\sigma$-CP 族である。D-L4 の構成を $z\in D$ だけで行い、$V(U):=X\setminus\operatorname{cl}\bigcup_{z\in D\setminus U}C_z$ とする方法を考えた。次は検証していない見立てである。
- $C_z$ の境界を $D$ から外せば、$D$ の点では CP 性が同様に出そうである。
- $D$ の外の点 $x$ が、入れ子の列 $C_{z_1}\supseteq C_{z_2}\supseteq\cdots$ の共通部分にある場合が問題になる。$U_i$ が $z_1,\dots,z_i$ を含み先の $z_m$ を除くと、$x$ は $\bigcup_iV(U_i)$ の閉包に入っても、どの $\operatorname{cl}V(U_i)$ にも入らないことがありうる。

必要だが示せなかった主張（自己完結形）：$M_3$ 空間 $X$ の非孤立点 $p$ に対し、開集合の族 $\mathcal Q=\bigcup_n\mathcal Q_n$（各 $\mathcal Q_n$ は CP）で、$p$ の全ての開近傍 $U$ がある空でない $Q\in\mathcal Q$ を含むものが存在する。
（これが全ての $M_3$ 空間の全ての点で言えれば、$\sigma$-離散稠密集合の点を [L-0024] の離散開族で分けて貼り合わせ、(T) が出る見込みである。貼り合わせは本草稿では補題として立てていない。）

## 探索の記録（短く）
- 環 $A_k$ に分けて再帰する方法：D-L1 の層化による切り分けに置き換わった。再帰は停止条件がなく、使わなかった。
- $\sigma$-離散閉ネットワークの元の内部：第一類の場合は内部が空になりうるので、Baire 部分にしか使えなかった。
- ネットワークの元の開膨張を D-L4 の $C_z$ の代わりにする方法：元が互いに部分的に重なるので、入れ子か互素の条件を作れなかった（不可能とは示していない）。
- [L-0284](1) の $g$ を $\pi_{\mathrm{cl}}\ge\mathfrak d$ の点で取る方法：進展なし。

## 形式化メモ
- D-L1・D-L2 は短い。CP 族の定義と層化だけで書け、D-L2 は `zorn_subset` 型の極大族を使う。
- D-L4 は、[L-0021]（可算の場合、形式検証済み）の拡張にあたる。帰納は段 $n$ についての再帰と各段での選択で書ける。点版の単調正規 $h(x,W)$ を先に補題にするとよい。
- D-L3 は第一類を `IsMeagre` で書ける見込みである（宣言の細部は未確認）。
