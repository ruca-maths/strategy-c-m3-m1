# 草稿 R37-P1

## 結果の分類
部分結果

- 最終の標的（Type 0 の可算 k-ネットワークを持つ $M_3$ 空間は全て $M_1$）：**未達**。反例も得ていない。
- P1-M（$C_k(\mathbb P)$ の全部分空間は $M_1$）：**未達**。反例も得ていない。
- 得たもの：両者の言い換え（下の定理 A〜D）。外部の定理は仮定していない。どれも標的の真偽は決めない。

## 目標（明示形）と SPEC との関係

$\mathbb N=\{0,1,2,\dots\}$、$\mathbb P=\mathbb N^{\mathbb N}$。空間は `Type 0` とする。
- **可算ネットワーク**：部分集合の高々可算な族 $\mathcal M$ で、任意の開集合 $O$ と $p\in O$ に対し $p\in M\subseteq O$ となる $M\in\mathcal M$ があるもの。
- **可算 k-ネットワーク**：部分集合の高々可算な族 $\mathcal N$ で、任意のコンパクト $K$ と開集合 $O\supseteq K$ に対し、有限個の元の和 $F$ で $K\subseteq F\subseteq O$ となるものがあるもの。

標的 (T)：$M_3$ で可算 k-ネットワークを持つ全ての空間は $M_1$。これは SPEC の肯定命題 $(P)$ の特殊な場合で、(T) の否定は $(\neg P)$ を与える。P1-M は D-L6 と [L-0324] により (T) から出る（定理 C）。逆向き（P1-M から (T)）は調べていない。

この草稿で示す主張は次のとおり。

- **定理 A**：$M_3$ で可算ネットワークを持つ $X$ は、$M_1$ で可算ネットワークを持つ空間 $Y$ の閉部分空間で、$Y\setminus X$ は高々可算個の孤立点にできる。$X$ が可算 k-ネットワークを持てば $Y$ も持つ。
- **定理 B**：(T) ⇔「可算 k-ネットワークを持つ $M_1$ 空間の閉部分空間は全て $M_1$」。可算ネットワーク版も同じ。
- **定理 C**：(T) ⇒ P1-M。
- **定理 D**：次の 4 つは同値。(1) $C_k(\mathbb P)$ の全部分空間が $M_1$。(2) 全閉部分空間が $M_1$。(3) $C_k(\mathbb P)$ の閉部分空間で $M_1$ であるもの $Y$ の閉部分空間は全て $M_1$。(4) 空でない全閉部分空間 $C$ で $A_H(C)\ne\emptyset$。

## 概略
1. 可算ネットワークがあれば、閉集合からなる CP 族の全ての元の中で同時に稠密になる可算集合 $D$ がある（D-L1）。
2. [L-0108] の空間 $X\times(\mathbb N\cup\{\infty\})$ の部分空間 $Y=X\times\{\infty\}\cup D\times\mathbb N$ を取る。[L-0146] の閉準基から $Y$ の σ-CP 開基が作れる（D-L2）。
3. $X\subseteq C_k(\mathbb P)$ の場合、この $Y$ は $C_k(\mathbb P)$ の中に実現でき、$X$ が閉なら $Y$ も閉にできる（D-L4）。
4. $M_1$ は稠密部分空間に遺伝する（D-L5）ので、P1-M は閉部分空間の場合に帰着する。
5. 台帳との関係：[L-0109] は可算性を課さない場合の同値で、空間 $X\times\mathbb N$ 型を使う。可算性を保つには D-L1 が要点になる。literature/requests/Q-0036.md の「関係 1」は定理 B に近い未検証の推論で、[GT] の補題を仮定していた。D-L1 はその仮定を使わない直接の証明である。

## 補題と証明

### D-L1
- 主張: $X$ を可算ネットワーク $\mathcal M$ を持つ位相空間（分離公理は不要、空を許す）、$\mathcal B_n$（$n\in\mathbb N$）を閉集合からなる CP 族とする。高々可算な $D\subseteq X$ で、全ての $n$、全ての $B\in\mathcal B_n$ に対し $B\subseteq\operatorname{cl}(B\cap D)$ となるものがある。
- 依存: なし
- 証明:
  1. $n$ を固定する。$y\in X$ に対し $V_y:=X\setminus\bigcup\{B\in\mathcal B_n: y\notin B\}$ とおく。$\mathcal B_n$ は閉集合の CP 族なので、除いている和は閉集合である。よって $V_y$ は $y$ を含む開集合。[標準: CP の定義]
  2. 定義から、$z\in V_y$ かつ $z\in B\in\mathcal B_n$ ならば $y\in B$ である。
  3. 組 $(N,M)\in\mathcal M^2$ のうち、「$d\in M$ かつ $N\subseteq V_d$」を満たす $d$ があるものについて、そのような $d=d_{N,M}$ を 1 つ選ぶ。選んだ点の全体を $D_n$ とする。$D_n$ は高々可算。[標準: 可算選択]
  4. $y\in B\in\mathcal B_n$ とし、$W$ を $y$ の開近傍とする。$y\in M\subseteq W$ となる $M\in\mathcal M$ と、$y\in N\subseteq V_y$ となる $N\in\mathcal M$ を取る。
  5. $d=y$ が 3 の条件を満たすので $d:=d_{N,M}$ は定義されている。$d\in M\subseteq W$ で、$y\in N\subseteq V_d$。
  6. ステップ 2 を $z=y$、基点 $d$ に適用すると、$y\in V_d$ と $y\in B$ から $d\in B$。よって $d\in D_n\cap B\cap W$。
  7. $D:=\bigcup_nD_n$ とする。∎

### D-L2
- 主張: $X$ を $M_3$ 空間で可算ネットワークを持つものとする。[L-0108] の空間 $Z=X\times\{\infty\}\cup X\times\mathbb N$ を取る。高々可算な $D\subseteq X$ があり、部分空間 $Y:=X\times\{\infty\}\cup D\times\mathbb N\subseteq Z$ は $M_1$ である。$X\times\{\infty\}$ は $Y$ の閉部分空間で $X$ と同相、$D\times\mathbb N$ の各点は孤立点である。
- 依存: [L-0146], [L-0107], [L-0108], [D-L1]
- 証明:
  1. [L-0146] より $X$ は $M_2$ で、閉集合からなる CP 族 $\mathcal Q_n$ の和が準基になる（[L-0107](1)）。[D-L1] を $\mathcal Q_n$ に適用して $D$ を得る。
  2. $Z$ の位相は、$X\times\mathbb N$ の点が孤立点で、$(x,\infty)$ の基本近傍が $W(U,m)=U\times(\{\infty\}\cup\{k\ge m\})$（$x\in U$ 開）である。[L-0108] より $Z$ は $T_3$ で、$x\mapsto(x,\infty)$ は閉部分空間への同相。よって $Y$ は $T_3$ で、残りの主張も従う。
  3. $Q\in\mathcal Q_n$ と $m\in\mathbb N$ に対し
     $$O(Q,m):=\operatorname{int}_XQ\times\{\infty\}\ \cup\ (Q\cap D)\times\{k\ge m\},\quad H(Q,m):=Q\times\{\infty\}\ \cup\ (Q\cap D)\times\{k\ge m\}$$
     とおく。$O(Q,m)$ は $Y$ の開集合である。$(x,\infty)\in O(Q,m)$ なら $W(\operatorname{int}Q,m)\cap Y\subseteq O(Q,m)$ で、他の点は孤立点。
  4. $\operatorname{cl}_YO(Q,m)=H(Q,m)$。まず $H(Q,m)$ は閉：$x\notin Q$ なら $W(X\setminus Q,0)$ は $H(Q,m)$ と交わらず、$Y\setminus H(Q,m)$ の残りの点は孤立点。次に $x\in Q$ で $W(U,j)$ を $(x,\infty)$ の近傍とすると、[D-L1] より $d\in D\cap Q\cap U$ があり、$k\ge\max(j,m)$ の $(d,k)$ は $O(Q,m)\cap W(U,j)$ に入る。
  5. $n,m$ を固定し、$\mathcal S\subseteq\mathcal Q_n$ とする。$\bigcup_{Q\in\mathcal S}H(Q,m)$ は、ステップ 3 の $H(Q,m)$ の定義式で $Q$ を $\bigcup\mathcal S$ に替えた集合に等しい。$\bigcup\mathcal S$ は閉なので、4 の前半と同じ理由でこの和は $Y$ の閉集合である。よって
     $$\operatorname{cl}\bigcup_{\mathcal S}O(Q,m)\subseteq\bigcup_{\mathcal S}H(Q,m)=\bigcup_{\mathcal S}\operatorname{cl}O(Q,m).$$
     したがって $\{O(Q,m):Q\in\mathcal Q_n\}$ は CP。
  6. 開基性。$(x,\infty)\in G$（$G$ は $Y$ の開集合）なら $W(U,m)\cap Y\subseteq G$ となる $U,m$ がある。$x\in\operatorname{int}Q\subseteq Q\subseteq U$ となる $Q\in\mathcal Q_n$ を取れば $(x,\infty)\in O(Q,m)\subseteq G$。孤立点には一点集合を使う。
  7. 5 の族は $(n,m)$ の可算個、一点集合 $\{(d,k)\}$ は可算個の一元族である。よって $Y$ は σ-CP 開基を持つ。∎

### D-L3
- 主張: [D-L2] の $X,Y$ について、$Y$ は可算ネットワークを持つ。$X$ が可算 k-ネットワークを持てば $Y$ も持つ。
- 依存: [D-L2]
- 証明:
  1. $\mathcal M$ を $X$ の可算ネットワークとする。$\{M\times\{\infty\}:M\in\mathcal M\}$ と $D\times\mathbb N$ の一点集合全体は $Y$ の可算ネットワークである。
  2. $\mathcal N$ を $X$ の可算 k-ネットワークとする。族 $(N\times(\{\infty\}\cup\{k\ge m\}))\cap Y$（$N\in\mathcal N$、$m\in\mathbb N$）と一点集合 $\{(d,k)\}$ を合わせた可算族を考える。
  3. $K\subseteq G$（$K$ コンパクト、$G$ 開、$Y$ 内）とする。$K_0:=K\cap(X\times\{\infty\})$ はコンパクト。各点の基本近傍を有限個取り、開集合の和を $V$、$m$ の最大を改めて $m$ とすると、$T:=W(V,m)\cap Y$ は $K_0\subseteq T\subseteq G$ を満たす開集合になる。
  4. $E:=K\setminus T$ はコンパクトで孤立点だけからなるので有限。$E$ の各点は $K$ で開なので $K\cap T=K\setminus E$ はコンパクト。
  5. 第 1 射影 $\pi:Y\to X$ は連続なので、$\pi(K\cap T)$ は $V$ に含まれるコンパクト集合。有限個の $N_i\in\mathcal N$ で $\pi(K\cap T)\subseteq\bigcup N_i\subseteq V$ となるものを取る。
  6. $K\cap T$ の点の第 2 座標は $\infty$ か $m$ 以上なので、$K\subseteq\bigcup_i\big((N_i\times(\{\infty\}\cup\{k\ge m\}))\cap Y\big)\cup E\subseteq G$。∎

### D-L4
- 主張: $E:=C_k(\mathbb P,\mathbb R)$、$X\subseteq E$ を部分空間とする。$M_1$ の部分空間 $Y\subseteq E$ で、$X$ と同相な閉部分空間 $X'$ を持ち $Y\setminus X'$ が高々可算個の孤立点であるものがある。$X$ が $E$ の閉集合なら $Y$ も $E$ の閉集合にできる。
- 依存: [L-0324], [D-L2]
- 証明:
  1. $X=\emptyset$ なら $Y=\emptyset$。以下 $X\ne\emptyset$。[L-0324] より $X$ は $M_3$。
  2. $E$ は可算ネットワークを持ち（[D-L6]。D-L6 は D-L1〜D-L5 を使わない）、$X$ も持つ。[D-L2] の $D$ と $Y_0=X\times\{\infty\}\cup D\times\mathbb N$ を取る。$D$ の単射な番号付け $d_i$（$i\in I\subseteq\mathbb N$）を固定する。
  3. $\mathbb R^{\mathbb N}$ の標準単位列を $e_k$ とし、$T:=\{0\}\cup\{(i+1)e_k:i,k\in\mathbb N\}$ とする。$T$ の 0 以外の点は、第 $k$ 座標の条件 $|q_k-(i+1)|<1/2$ により $T$ の孤立点である。
  4. $T$ は $\mathbb R^{\mathbb N}$ で閉。$T$ の点列 $q^{(j)}\to q$ を考える。無限個の $j$ で $q^{(j)}=(i_j+1)e_k$ となる同じ添字 $k$ があるなら、その部分列では $q^{(j)}_k$ の収束から $i$ が最終的に一定で、$q\in T$。そうでなければ各座標は最終的に 0 で、$q=0$。
  5. $Y_1:=X\times\{0\}\cup\{(d_i,(i+1)e_k):i\in I,k\in\mathbb N\}\subseteq E\times\mathbb R^{\mathbb N}$ とし、$h:Y_0\to Y_1$ を $(x,\infty)\mapsto(x,0)$、$(d_i,k)\mapsto(d_i,(i+1)e_k)$ とする。$h$ は全単射。
  6. $h$ は同相。$Y_1$ の点 $(d_i,(i+1)e_k)$ は、第 2 座標が $T$ の孤立点で $(i,k)$ を決めるので孤立点。$(x,0)$ について：$x\in U$ と $m$ に対し、近傍 $U\times\{q:|q_k|<1/2\ (k<m)\}$ の跡は $h(W(U,m)\cap Y_0)$ に含まれる（$k<m$ の点は第 $k$ 座標が 1 以上）。逆に $\mathbb R^{\mathbb N}$ の 0 の近傍は有限個の座標 $k<m$ だけを制限する集合を含むので、$U\times$（その近傍）の跡は $h(W(U,m)\cap Y_0)$ を含む。
  7. $X$ が $E$ で閉なら $Y_1$ は $E\times\mathbb R^{\mathbb N}$ で閉。$(y,q)\in\operatorname{cl}Y_1$ とする。4 より $q\in T$。$q\ne0$ なら $(i,k)$ が決まり、$q$ の近くの $Y_1$ の点は第 2 座標が $q$ に限られるので $y=d_i$（$i\in I$。$E$ は Hausdorff）。$q=0$ なら、$Y_1$ の点の第 1 座標は全て $X$ に属するので $y\in\operatorname{cl}_EX=X$。
  8. $E\times\mathbb R^{\mathbb N}$ は $E$ の閉部分空間に埋め込める。$\mathbb P\cong\mathbb N\times\mathbb P$ で、$\mathbb N\times\mathbb P$ のコンパクト集合は有限個の切片に含まれるので $E\cong E^{\mathbb N}$。よって $E\times E^{\mathbb N}\cong E$。定数関数の全体は $E$ の閉部分空間で $\mathbb R$ と同相なので、$E\times\mathbb R^{\mathbb N}$ は $E\times E^{\mathbb N}$ の閉部分空間である。
  9. 8 の埋め込みによる $Y_1$ の像を $Y$、$X\times\{0\}$ の像を $X'$ とする。∎

### D-L5
- 主張: $M_1$ 空間 $Z$ の稠密部分空間 $G$ は $M_1$。
- 依存: なし
- 証明:
  1. $G$ は $T_3$。$\bigcup_n\mathcal B_n$ を $Z$ の σ-CP 開基とすると、$\{B\cap G:B\in\mathcal B_n\}$ の和は $G$ の開基。
  2. 開集合 $O\subseteq Z$ では $\operatorname{cl}_Z(O\cap G)=\operatorname{cl}_ZO$（$G$ は稠密）。
  3. $\mathcal S\subseteq\mathcal B_n$ に対し、2 と CP 性より
     $$\operatorname{cl}_G\bigcup_{\mathcal S}(B\cap G)=\operatorname{cl}_Z\Big(\bigcup\mathcal S\Big)\cap G=\bigcup_{\mathcal S}(\operatorname{cl}_ZB\cap G)=\bigcup_{\mathcal S}\operatorname{cl}_G(B\cap G).$$
     ∎

（[L-0219](a) は点ごとの版。ここでは σ-CP 開基の形で直接示した。）

### D-L6
- 主張: $E=C_k(\mathbb P,\mathbb R)$ は可算 k-ネットワークを持つ。したがって全ての部分空間も可算 k-ネットワークと可算ネットワークを持つ。
- 依存: なし
- 証明:
  1. 記号。$\mathfrak B$ を筒集合 $[s]$ の有限和の全体、$\mathfrak I$ を有理端点の開区間の有限和の全体、$M(B,J):=\{f:f(B)\subseteq J\}$ とする。$\mathcal N$ を $M(B,J)$（$B\in\mathfrak B$、$J\in\mathfrak I$）の有限交叉の全体とする。$\mathcal N$ は可算。
  2. $\mathcal K\subseteq E$ コンパクト、$C\subseteq\mathbb P$ コンパクト、$V\subseteq\mathbb R$ 開で、$\mathcal K\subseteq[C,V]=\{f:f(C)\subseteq V\}$ とする。$C\subseteq B$、$J\subseteq V$、$\mathcal K\subseteq M(B,J)$ となる $B\in\mathfrak B$、$J\in\mathfrak I$ がある。$C=\emptyset$ または $\mathcal K=\emptyset$ なら、それぞれ $B=\emptyset$、または $B$ を $C$ の有限筒被覆にすればよい。
  3. 以下は両方空でない場合。$(f,c)\mapsto f(c)$ は $E\times C$ 上で連続なので、$\mathcal K(C):=\{f(c)\}$ はコンパクトで $V$ に含まれる。$\mathcal K(C)\subseteq J\subseteq V$ となる $J\in\mathfrak I$ を取る。
  4. $B_k:=\bigcup_{c\in C}[c|k]$ は $C$ のコンパクト性から有限和で、$\mathfrak B$ に属し $C$ を含む。全ての $k$ で $f_k\in\mathcal K$、$x_k\in B_k$、$f_k(x_k)\notin J$ があると仮定する。
  5. $x_k|k=c_k|k$ となる $c_k\in C$ を取り、部分列で $c_k\to c\in C$ とすると $x_k\to c$。$L:=C\cup\{x_k\text{（部分列）}\}$ はコンパクト。
  6. 制限写像 $E\to C(L)$（上限ノルム）は連続なので、$\mathcal K$ の像はコンパクト距離空間。さらに部分列を取ると、ある $f\in\mathcal K$ に対し $f_k|_L\to f|_L$ が一様収束する。よって $f_k(x_k)\to f(c)\in J$。$J$ は開なので $f_k(x_k)\notin J$ に反する。
  7. 一般の $\mathcal K\subseteq O$（$O$ 開）。各点は $O$ に含まれる有限交叉 $\bigcap_r[C_r,V_r]$ を近傍に持つ。$\mathcal K$ はコンパクト Hausdorff なので、有限個のコンパクト集合 $\mathcal K_j$ に分け、$\mathcal K_j\subseteq W_j=\bigcap_r[C_{jr},V_{jr}]\subseteq O$ とできる。
  8. 2 を各 $(\mathcal K_j,C_{jr},V_{jr})$ に適用して交叉を取ると、$\mathcal K_j\subseteq N_j\subseteq W_j$ となる $N_j\in\mathcal N$ を得る。$\mathcal K\subseteq\bigcup_jN_j\subseteq O$。
  9. 部分空間には跡を取る。一点のコンパクト集合に適用すれば可算ネットワークにもなる。∎

## 目標の証明（または反例）

(T) と P1-M の証明は得ていない。示したのは次の言い換えである。

**定理 A**。[D-L2] と [D-L3]。∎

**定理 B**。可算 k-ネットワークの版。
- (⇒)：$F$ を、可算 k-ネットワークを持つ $M_1$ 空間 $Z$ の閉部分空間とする。[L-0107](2) と [L-0127](1) より $F$ は $M_3$。$\mathcal N$ の跡は $F$ の k-ネットワーク。よって (T) より $F$ は $M_1$。
- (⇐)：$X$ を $M_3$ で可算 k-ネットワークを持つものとする。一点コンパクト集合に適用すると可算ネットワークを持つ。定理 A の $Y$ は $M_1$ で可算 k-ネットワークを持ち、$X$ はその閉部分空間。

可算ネットワーク版も同じ証明である。[L-0333] と合わせると、「全ての可分な $M_3$ は $M_1$」は「可算ネットワークを持つ $M_1$ の閉部分空間は全て $M_1$」と同値になる。閉部分空間は、補集合が高々可算個の孤立点であるものに限ってよい。∎

**定理 C**。(T) を仮定し、$X\subseteq C_k(\mathbb P)$ とする。[L-0324] より $X$ は $M_3$、[D-L6] より可算 k-ネットワークを持つ。よって $X$ は $M_1$。∎

**定理 D**。
- (1)⇒(2)：(2) は (1) の特殊な場合。
- (2)⇒(1)：$X$ は $\operatorname{cl}X$ の稠密部分空間。[D-L5]。
- (2)⇒(3)：$Y$ の閉部分空間は $C_k(\mathbb P)$ の閉部分空間。
- (3)⇒(2)：$F\subseteq C_k(\mathbb P)$ を閉とする。[D-L4] で閉な $M_1$ 部分空間 $Y$ と、$F$ と同相な閉部分空間 $F'\subseteq Y$ を得る。(3) より $F'$ は $M_1$。
- (2)⇔(4)：[L-0324] より $C_k(\mathbb P)$ は $M_3$。[L-0285](2)（非形式検証済み・形式未着手）。∎

## 行き詰まった箇所

定理 B・D により、残るのは閉部分空間への遺伝である。必要だが示せなかった主張を、次の形で書く。

> **(H)** $Y$ を可算ネットワークを持つ $M_1$ 空間、$F\subseteq Y$ を閉集合で $Y\setminus F$ が孤立点だけであるものとする。このとき $F$ は $M_1$。

- [L-0343] により、(H) は各 $p\in F$ で、閉包と $F$ の交わりの条件 (c) を満たす開族を作る問題になる。
- D-L1 の $D$ は、閉集合の族の中で稠密な点を与える。この草稿の方法では、開集合の CP 族の跡を $F$ で CP にする段を作れなかった。
- P1-M については、空でない閉部分空間 $C\subseteq C_k(\mathbb P)$ に単一 CP 開近傍基を持つ点があるかを、一般には示せなかった。

## 探索の記録（短く）

- 標的が台帳から直ちに同値な言い換えになるかを先に調べた。[L-0109] は可算性を課さない版で、そのままでは $X\times\mathbb N$ が非可算になる。D-L1 で可算な $D$ に置き換えた。
- [GT] の Lemma 3.2（Q-0036 の構成で使用）は、D-L1 で置き換えられたので使っていない。
- (H) の直接の攻撃（$Y$ の開基の跡を取る）は、[X-0098] の形の問題に当たるので進めなかった。
- 一覧は「C_k」「ネットワーク」「稠密部分」などの語で検索し、関連する補題の全文を一部読んだ。定理 A〜D と同じ主張は、その範囲では見つからない。台帳の全件は読んでいない。
- 計算実験はしていない。

## 形式化メモ

- D-L1：`TopologicalSpace` だけで書ける。可算ネットワークの定義と `Set.Countable`、可算選択を使う。形式化は短い。
- D-L2：[L-0146] が形式検証済みなので、`Proj.IsM3` から閉準基を取って $Z$ の部分型を作る。$Z$ の位相（[L-0108]）の定義を先に用意する。
- D-L5：`Dense.closure_eq` 型の補題で短く書ける（宣言名は未確認）。
- D-L4・D-L6：`ContinuousMap` のコンパクト開位相を使う。$\mathbb P\cong\mathbb N\times\mathbb P$ の同相と、$C(\mathbb N\times\mathbb P,\mathbb R)\cong C(\mathbb P,\mathbb R)^{\mathbb N}$ の位相の一致が手間になる見込み。
