# **草稿 R13-P3**

## **結果の分類**

部分結果

主定理 \\(M_3\Rightarrow M_1\\) の肯定証明および否定命題の反例構成には至っていない。ただし、今回の探索において、以下の二つの候補領域を排除する証明を得た。

1. \\(\mathbb Q,Q_0,Q_1\\) に対する `[L-0141]`(c) の組合せ被覆条件 \\((\*)\\) は成立しない。任意の可算分割および任意のコンパクト集合値写像を対象として否定する。
2. \\(M_0\\) 空間と第一可算 \\(M_3\\) 空間との積は、その任意の部分空間が \\(M_1\\) である。さらに、任意の非空閉集合を一点に縮約した商空間についても、その任意の部分空間が \\(M_1\\) である。縮約集合の境界のコンパクト性は必要としない。

第2の結果により、ブリーフィングで指定された積空間の閉部分空間・閉縮約商による反例探索について、因子の仮定が満たされる場合の非存在を証明する。

## **目標（明示形）と SPEC との関係**

SPEC の主問題を

\\[ (P):\quad \forall (X,\tau),\ \mathrm{IsM3}(X,\tau) \Longrightarrow \mathrm{IsM1}(X,\tau) \\]

とする。

本枠の最終目標は、その否定命題

\\[ (\neg P):\quad \exists (X,\tau),\ \mathrm{IsM3}(X,\tau) \land \neg\mathrm{IsM1}(X,\tau) \\]

を ZFC において証明することである。対象となる空間の宇宙は SPEC §10 に従い `Type 0` に固定する。

ブリーフィングの二つの具体的探索方向に対応して、次の部分目標を設定する。

**目標 A：関数空間候補の決着**

任意の孤立点を持たない非空可算 \\(0\\) 次元可分距離空間 \\(X\\) に対し、

\\[ \neg(\*)\_X \\]

を証明する。ここで \\((\*)\_X\\) は `[L-0141]`(c) の組合せ被覆条件である。

これにより、特に

\\[ X\in\\{\mathbb Q,Q_0,Q_1\\} \\]

に対する

\\[ \neg\mathrm{IsM3}(C_k(X,\\{0,1\\})) \\]

および

\\[ \neg\mathrm{IsM3}(C_k(X,\mathbb R)) \\]

を導き、これらを主定理の反例候補から排除する。

**目標 B：積空間・非コンパクト境界閉縮約商の決着**

\\(M_0\\) 空間とは、clopen 集合からなる \\(\sigma\\)-閉包保存開基を持つ \\(T_3\\) 空間をいう。

任意の \\(M_0\\) 空間 \\(A\\) と任意の第一可算 \\(M_3\\) 空間 \\(B\\) に対し、\\(Z=A\times B\\) とおく。このとき

\\[ \forall F\subseteq Z,\quad \mathrm{IsM1}(F) \\]

および

\\[ \forall M\subseteq Z,\ \left( M\ne\emptyset \land M\text{ は閉集合} \right) \Longrightarrow \left( \forall F\subseteq Z/M,\ \mathrm{IsM1}(F) \right) \\]

を証明する。部分空間には相対位相を、縮約商には商位相を与える。

目標 A、B はいずれも SPEC の主命題そのものではない。しかし、指定された具体的反例候補について、その探索を終了できる非存在結果である。反例探索の割り当ては添付資料 §4 に従う。

Pasted text(3).txt



## **概略（5〜10行）**

1. コンパクト集合族の任意の可算下方閉被覆に対し、ある点の十分小さい近傍内の全コンパクト集合が単一層に属することを対角論法で示す。
2. 条件 \\((\*)\\) の各層を、対応するコンパクト集合値写像に関する証人を持つ下方閉集合族に置き換える。
3. 上記の局所集中原理により、任意の可算分割を局所的な単一層の問題に帰着する。
4. コンパクト集合の疎性と \\(X\\) の可算性を用い、互いに素な clopen 集合列 \\(W_i\\) およびコンパクト証人列 \\(L_i\\) を再帰構成する。
5. \\(V=\bigcup_iW_i\\) を clopen とし、\\(\Phi(V)\\) がすべての \\(W_i\\) と交わることを強制してコンパクト性に矛盾させる。
6. \\(M_0\\) 因子の局所 \\(1\\)-CP clopen 基と第一可算因子の減少開近傍基を組み合わせ、積の任意の部分空間に CP 開近傍基を構成する。
7. 閉縮約商に対して層化写像を直接構成し、縮約点以外の CP 開近傍基を保存する。
8. 縮約点では `[L-0155]`(1) により \\(\sigma\\)-CP 閉近傍基を開近傍基へ変換し、`[L-0165]`(1) を適用して \\(M_1\\) 性を得る。
9. 主定理の反例構成自体は未達成であり、今回排除した領域の外に探索対象を限定する。

## **補題と証明**

### **D-L1**

\- **主張：可算下方閉被覆の局所集中原理**

\\((X,d)\\) を任意の距離空間、\\(D\subseteq X\\) を開集合とする。

\\[ \mathcal K^\*(D) := \\{K\subseteq D:K\ne\emptyset,\ K\text{ はコンパクト}\\} \\]

と定義する。コンパクト性は \\(D\\) の相対位相について考える。

集合族列 \\((\mathcal A_n)\_{n\in\mathbb N}\\) が次の二条件を満たすと仮定する。

(i)

\\[ \mathcal A_n\subseteq\mathcal K^\*(D), \qquad \mathcal K^\*(D)=\bigcup\_{n\in\mathbb N}\mathcal A_n. \\]

(ii) 各 \\(\mathcal A_n\\) は包含関係について下方閉である。すなわち、

\\[ \forall K\in\mathcal A_n\ \forall L\in\mathcal K^\*(D),\quad L\subseteq K\Longrightarrow L\in\mathcal A_n. \\]

このとき、任意の \\(x\in D\\) と任意の \\(X\\) の開集合 \\(G\\) で \\(x\in G\subseteq D\\) を満たすものに対し、ある \\(n\in\mathbb N\\) および開集合 \\(U\\) が存在して

\\[ x\in U\subseteq G, \qquad \mathcal K^\*(U)\subseteq\mathcal A_n \\]

が成り立つ。

さらに、\\(X\\) が clopen 開基を持つならば、\\(U\\) は clopen に選べる。

\- **依存：** `[標準: 距離空間の開球]`、`[標準: コンパクト性の開被覆による定義]`、`[標準: ZFC の可算選択]`。

\- **証明：**

1\. \\(X=\emptyset\\) または \\(D=\emptyset\\) の場合、\\(x\in D\\) が存在しないため主張は空虚に成立する。空コンパクト集合は \\(\mathcal K^\*(D)\\) の定義により除外されている。

\\(X=\\{x\\}\\) かつ \\(D\ne\emptyset\\) の場合、\\(D=G=X\\) である。(i) により \\(\\{x\\}\in\mathcal A_n\\) となる \\(n\\) が存在するので、\\(U=X\\) とすればよい。

以下、一般の場合を考える。\
`[標準: 空集合および単元集合の性質]`

2\. \\(x\in G\subseteq D\\) を固定する。結論が成立しないと仮定する。すると、任意の \\(n\in\mathbb N\\) と任意の開集合 \\(U\\) で \\(x\in U\subseteq G\\) を満たすものに対し、

\\[ \exists K\in\mathcal K^\*(U),\quad K\notin\mathcal A_n \\]

が成立する。\
`[標準: 量化命題の否定]`

3\. \\(n\in\mathbb N\\) に対して

\\[ U_n:=G\cap B_d(x,2^{-n}) \\]

&#x20;  とおく。ここで

\\[ B_d(x,r):=\\{y\in X:d(x,y)\<r\\} \\]

は半径 \\(r\\) の開球である。

ステップ2により、各 \\(n\\) について

\\[ K_n\in\mathcal K^\*(U_n), \qquad K_n\notin\mathcal A_n \\]

を満たす \\(K_n\\) を選べる。各 \\(K_n\\) は \\(D\\) および \\(X\\) においてもコンパクトである。\
`[標準: ZFC の可算選択、部分空間からの包含写像の連続性]`

4\. 集合

\\[ K:=\\{x\\}\cup\bigcup\_{n\in\mathbb N}K_n \\]

を定める。\\(K\subseteq D\\) かつ \\(x\in K\\) なので \\(K\ne\emptyset\\) である。

\\(K\\) がコンパクトであることを示す。

\\(\mathcal V\\) を \\(K\\) の任意の開被覆とする。\\(x\\) を含む被覆元 \\(V\in\mathcal V\\) を選ぶ。相対位相の定義より、ある \\(\varepsilon>0\\) が存在して

\\[ K\cap B_d(x,\varepsilon)\subseteq V \\]

&#x20;  となる。

\\(2^{-N}<\varepsilon\\) となる \\(N\in\mathbb N\\) を取れば、任意の \\(n\ge N\\) について

\\[ K_n\subseteq B_d(x,2^{-n}) \subseteq B_d(x,\varepsilon) \\]

であり、したがって \\(K_n\subseteq V\\) である。

残る \\(K_0,\ldots,K\_{N-1}\\) は有限個のコンパクト集合であり、それぞれ \\(\mathcal V\\) の有限部分族で被覆できる。\\(N=0\\) の場合、この有限個の集合族は空である。

以上より \\(\mathcal V\\) は有限部分被覆を持つ。したがって

\\[ K\in\mathcal K^\*(D). \\]

`[標準: コンパクト性の開被覆による定義]`

5\. 仮定 (i) により、ある \\(m\in\mathbb N\\) について

\\[ K\in\mathcal A_m. \\]

&#x20;  一方、

\\[ K_m\subseteq K,\qquad K_m\in\mathcal K^\*(D) \\]

であるから、下方閉性 (ii) により \\(K_m\in\mathcal A_m\\) となる。これはステップ3の選択に矛盾する。\
`[標準: 背理法、仮定 (i)(ii)]`

6\. よって、ある \\(n\\) および開集合 \\(U\\) が存在して

\\[ x\in U\subseteq G,\qquad \mathcal K^\*(U)\subseteq\mathcal A_n \\]

&#x20;  となる。

\\(X\\) が clopen 開基を持つ場合は、\\(x\in U'\subseteq U\\) なる clopen 集合 \\(U'\\) を取る。このとき

\\[ \mathcal K^\*(U') \subseteq\mathcal K^\*(U) \subseteq\mathcal A_n \\]

&#x20;  である。

したがって clopen 集合による結論も成立する。\
`[標準: 開基の定義、包含関係の推移性]`

\\(\square\\)

### **D-L2**

\- **主張：孤立点を持たない非空可算&#x20;**\\(0\\)**&#x20;次元可分距離空間における条件&#x20;**\\((\*)\\)**&#x20;の否定**

\\((X,d)\\) を孤立点を持たない非空可算 \\(0\\) 次元可分距離空間とする。

以下を定義する。

\\[ \begin{aligned} \mathcal K(X)&:=\\{K\subseteq X:K\text{ はコンパクト}\\},\\\ \mathcal K^\*(X)&:=\mathcal K(X)\setminus\\{\emptyset\\},\\\ \mathcal O^\*(X)&:=\\{V\subseteq X:V\ne\emptyset,\ V\text{ は clopen}\\}. \end{aligned} \\]

任意の可算分割

\\[ \mathcal K^\*(X)=\bigcup\_{n\in\mathbb N}\mathcal K_n \\]

および任意の写像列

\\[ \begin{aligned} \varphi_n&:\mathcal K_n\longrightarrow\mathcal K^\*(X),\\\ \Phi_n&:\mathcal O^\*(X)\longrightarrow\mathcal K(X) \end{aligned} \\]

で

\\[ \forall n\in\mathbb N\ \forall V\in\mathcal O^\*(X),\quad \Phi_n(V)\subseteq V \\]

を満たすものに対し、ある \\(n\in\mathbb N\\)、\\(K\in\mathcal K_n\\)、\\(V\in\mathcal O^\*(X)\\) が存在して

\\[ V\cap K\ne\emptyset, \qquad \varphi_n(K)\cap\Phi_n(V)=\emptyset \\]

となる。

すなわち、`[L-0141]`(c) の条件 \\((\*)\\) は成立しない。

\- **依存：** `[D-L1]`、`[L-0147]`(3a)、`[標準: Hausdorff 空間のコンパクト集合の閉性]`、`[標準: 有限個の疎閉集合の和は疎閉]`、`[標準: ZFC の可算再帰および選択公理]`。

\- **証明：**

#### **第1段階：退化ケースと背理法の設定**

1\. 本補題では \\(X\ne\emptyset\\) および孤立点が存在しないことを仮定する。\\(X=\emptyset\\) では \\(\mathcal K^\*(X)=\mathcal O^\*(X)=\emptyset\\) となり、条件 \\((\*)\\) 自体は空虚に成立する。したがって非空性は除去できない。

また、\\(X\\) が1点空間の場合は、その唯一の点が孤立点である。実際、一般の非空有限距離空間では

\\[ \mathcal K_0=\mathcal K^\*(X),\quad \varphi_0(K)=K,\quad \Phi_0(V)=V \\]

とし、他の層を空とすれば条件 \\((\*)\\) は成立する。

本補題の仮定の下では \\(X\\) は可算無限であるから、重複のない枚挙

\\[ X=\\{q_i:i\in\mathbb N\\} \\]

&#x20;  を固定できる。

`[標準: 有限距離空間の離散性、可算無限集合の枚挙]`

2\. \\(X\\) は仮定により、孤立点を持たない非空可算 \\(0\\) 次元可分距離空間である。これは `[L-0147]`(3a) の全仮定を満たす。

&#x20;  したがって

\\[ \forall L\in\mathcal K(X),\quad L\text{ は閉集合かつ }\operatorname{int}\_X(L)=\emptyset \tag{1} \\]

が成り立つ。\\(L=\emptyset\\) についても成立する。

`[L-0147]`(3a)

3\. 条件 \\((\*)\\) が成立すると仮定する。すなわち、主張に記載した可算分割および写像列で、すべての \\(n\\)、\\(K\in\mathcal K_n\\)、\\(V\in\mathcal O^\*(X)\\) について

\\[ V\cap K\ne\emptyset \Longrightarrow \Phi_n(V)\cap\varphi_n(K)\ne\emptyset \tag{2} \\]

を満たすものが存在すると仮定する。空層 \\(\mathcal K_n=\emptyset\\) は許す。

`[標準: 背理法の仮定]`

#### **第2段階：可算分割を局所的な単一層へ集中させる**

4\. \\(n\in\mathbb N\\)、\\(K,L\in\mathcal K^\*(X)\\) に対して関係

\\[ R_n(K,L) \\]

&#x20;  を

\\[ R_n(K,L) \iff \forall V\in\mathcal O^\*(X),\ \left( V\cap K\ne\emptyset \Longrightarrow \Phi_n(V)\cap L\ne\emptyset \right) \tag{3} \\]

&#x20;  によって定める。

各 \\(n\\) について

\\[ \mathcal A_n := \left\\{ K\in\mathcal K^\*(X): \exists L\in\mathcal K^\*(X),\ R_n(K,L) \right\\} \tag{4} \\]

&#x20;  とおく。

`[標準: 集合および関係の定義]`

5\. \\(K\in\mathcal K_n\\) ならば、(2) により \\(L=\varphi_n(K)\\) が \\(R_n(K,L)\\) を満たす。したがって

\\[ \mathcal K_n\subseteq\mathcal A_n. \\]

元の可算分割は \\(\mathcal K^\*(X)\\) を被覆するので、

\\[ \mathcal K^\*(X)=\bigcup\_{n\in\mathbb N}\mathcal A_n \tag{5} \\]

&#x20;  が成立する。

`[標準: (2)–(4)、集合の包含関係]`

6\. \\(K\in\mathcal A_n\\)、\\(K'\in\mathcal K^\*(X)\\)、\\(K'\subseteq K\\) とする。

\\(R_n(K,L)\\) を満たすコンパクト集合 \\(L\ne\emptyset\\) を取る。

任意の \\(V\in\mathcal O^\*(X)\\) に対し、\\(V\cap K'\ne\emptyset\\) ならば \\(V\cap K\ne\emptyset\\) である。したがって \\(R_n(K',L)\\) が成立し、\\(K'\in\mathcal A_n\\) となる。

よって各 \\(\mathcal A_n\\) は下方閉である。空族の場合にも下方閉性は成立する。

`[標準: (3)(4)、含意の推移性]`

7\. \\(X\\) は非空距離空間であり、clopen 開基を持つ。ステップ5、6により \\((\mathcal A_n)\\) は `[D-L1]` の可算被覆条件と下方閉条件を満たす。

`[D-L1]` を \\(D=G=X\\)、\\(x=q_0\\) に適用する。

ある添字 \\(n\_\*\in\mathbb N\\) と非空 clopen 集合 \\(D_0\subseteq X\\) が存在して

\\[ \mathcal K^\*(D_0)\subseteq\mathcal A\_{n\_\*} \tag{6} \\]

&#x20;  となる。

&#x20;  以後、

\\[ \Phi:=\Phi\_{n\_\*},\qquad R:=R\_{n\_\*} \\]

と固定する。すべての \\(V\in\mathcal O^\*(X)\\) に対して \\(\Phi(V)\subseteq V\\) である。

`[D-L1]`

#### **第3段階：相互干渉を排除した再帰構成**

8\. 次の性質を満たす集合列

\\[ (D_i)\_{i\in\mathbb N},\quad (W_i)\_{i\in\mathbb N},\quad (L_i)\_{i\in\mathbb N} \\]

および点列 \\((y_i)\_{i\in\mathbb N}\\) を構成する。

各 \\(i\in\mathbb N\\) に対して、

\\[ H_i:=\bigcup\_{j\<i}W_j \\]

とおく。特に \\(H_0=\emptyset\\) である。

&#x20;  構成条件は以下の通りである。

\begin{aligned}\
&D_i\ne\emptyset,\quad D_i\text{ は clopen}, \tag{7a}\\\\\
&W_i\ne\emptyset,\quad W_i\text{ は clopen},\quad W_i\subseteq D_i, \tag{7b}\\\\\
&D\_{i+1}\subseteq D_i\setminus(W_i\cup\\{q_i\\}), \tag{7c}\\\\\
&\forall K\in\mathcal K^\*(D_i)\\\
&#x20; \exists L\in\mathcal K^\*(X),\\\\\
&\hspace{35mm}R(K,L)\land L\cap H_i=\emptyset, \tag{7d}\\\\\
&y_i\in W_i,\quad L_i\in\mathcal K^\*(X), \tag{7e}\\\\\
&R(\\{y_i\\},L_i),\quad L_i\cap H_i=\emptyset, \tag{7f}\\\\\
&W_i\cap\bigcup\_{j\<i}L_j=\emptyset. \tag{7g}\
\end{aligned}

`[標準: 自然数に関する再帰構成の指定]`

9\. 初期集合 \\(D_0\\) はステップ7で既に得られている。(6) と \\(\mathcal A\_{n\_\*}\\) の定義により

\\[ \forall K\in\mathcal K^\*(D_0)\ \exists L\in\mathcal K^\*(X),\quad R(K,L) \\]

である。さらに \\(H_0=\emptyset\\) なので \\(L\cap H_0=\emptyset\\) は自動的に成立する。

&#x20;  よって初期段階の (7a)、(7d) が成立する。

`[標準: (4)(6)、空集合との共通部分]`

10\. \\(i\in\mathbb N\\) とする。\\(D_i\\) および \\(j\<i\\) に対する \\(W_j,L_j,y_j\\) が構成済みであり、(7a)、(7d) と既に定義された添字に関する構成条件が成立していると仮定する。

&#x20;   有限和

\\[ P_i:=\bigcup\_{j\<i}L_j \\]

&#x20;   を定める。

各 \\(L_j\\) は非空コンパクト集合であり、(1) により疎閉集合である。したがって \\(P_i\\) も疎閉集合である。

\\(i=0\\) の場合には \\(P_i=\emptyset\\) であり、同じ結論が成立する。

\\(D_i\\) は非空開集合であるから

\\[ D_i\setminus P_i \\]

&#x20;   は非空開集合である。

\\(X\\) の clopen 開基を用いて、非空 clopen 集合 \\(U_i\\) を

\\[ \emptyset\ne U_i\subseteq D_i\setminus P_i \tag{8} \\]

&#x20;   となるように選ぶ。

`[標準: (1)、有限個の疎閉集合の和、clopen 開基の定義]`

11\. \\(X\\) の固定された可算 clopen 開基を \\(\mathcal B\\) とし、

\\[ \mathcal B_i^\* := \\{W\in\mathcal B:\emptyset\ne W\subseteq U_i\\} \\]

と定める。\\(\mathcal B_i^\*\\) は非空かつ高々可算である。

各 \\(W\in\mathcal B_i^\*\\) に対し、

\\[ \mathcal A\_{i,W} := \left\\{ K\in\mathcal K^\*(D_i): \begin{array}{l} \exists L\in\mathcal K^\*(X),\ R(K,L),\\\ L\cap(H_i\cup W)=\emptyset \end{array} \right\\} \tag{9} \\]

&#x20;   と定義する。

`[標準: 可算開基、集合の定義]`

12\. 集合族

\\[ \\{\mathcal A\_{i,W}:W\in\mathcal B_i^\*\\} \\]

が \\(\mathcal K^\*(D_i)\\) を被覆することを示す。

任意に \\(K\in\mathcal K^\*(D_i)\\) を取る。

帰納仮定 (7d) により、ある \\(L\in\mathcal K^\*(X)\\) について

\\[ R(K,L),\qquad L\cap H_i=\emptyset \\]

&#x20;   が成立する。

(1) により \\(L\\) は疎閉集合である。したがって \\(U_i\setminus L\\) は非空開集合である。

開基 \\(\mathcal B\\) から

\\[ \emptyset\ne W\subseteq U_i\setminus L \\]

なる \\(W\\) を選ぶ。すると \\(W\in\mathcal B_i^\*\\) かつ

\\[ L\cap(H_i\cup W)=\emptyset. \\]

よって \\(K\in\mathcal A\_{i,W}\\) である。

&#x20;   以上より

\\[ \mathcal K^\*(D_i) = \bigcup\_{W\in\mathcal B_i^\*}\mathcal A\_{i,W}. \tag{10} \\]

`[標準: (1)(7d)(9)、開基の定義]`

13\. 各 \\(\mathcal A\_{i,W}\\) は下方閉である。

実際、\\(K\in\mathcal A\_{i,W}\\) の証人 \\(L\\) は、任意の非空コンパクト部分集合 \\(K'\subseteq K\\) に対しても \\(R(K',L)\\) を満たす。

\\(L\cap(H_i\cup W)=\emptyset\\) は \\(K\\) の縮小に依存しないので、同じ \\(L\\) が \\(K'\in\mathcal A\_{i,W}\\) の証人になる。

`[標準: (3)(9)、集合の包含関係]`

14\. \\(X\\) は孤立点を持たず、\\(D_i\\) は非空開集合であるから、

\\[ D_i\setminus\\{q_i\\}\ne\emptyset. \\]

また、距離空間は \\(T_1\\) であるので \\(D_i\setminus\\{q_i\\}\\) は開集合である。

&#x20;   点

\\[ x_i\in D_i\setminus\\{q_i\\} \\]

&#x20;   を選ぶ。

(10) とステップ13により、\\((\mathcal A\_{i,W})\_{W\in\mathcal B_i^\*}\\) は \\(\mathcal K^\*(D_i)\\) の高々可算な下方閉被覆である。有限族の場合は空族を追加して自然数添字列とする。

`[D-L1]` の仮定である距離空間性、開集合 \\(D_i\\)、開集合

\\[ G=D_i\setminus\\{q_i\\}, \\]

点 \\(x_i\in G\\)、可算下方閉被覆、および clopen 開基の存在をすべて満たしている。

よって `[D-L1]` により、ある \\(W_i\in\mathcal B_i^\*\\) および非空 clopen 集合 \\(D\_{i+1}\\) が存在して

\\[ x_i\in D\_{i+1}\subseteq D_i\setminus\\{q_i\\} \tag{11} \\]

&#x20;   かつ

\\[ \mathcal K^\*(D\_{i+1}) \subseteq\mathcal A\_{i,W_i} \tag{12} \\]

&#x20;   となる。

`[標準: 孤立点の不存在、T₁ 性]`、`[D-L1]`

15\. \\(D\_{i+1}\cap W_i=\emptyset\\) を示す。

仮に \\(z\in D\_{i+1}\cap W_i\\) とする。

単元集合 \\(\\{z\\}\\) は非空コンパクト集合であるから、(12) によりある \\(L\in\mathcal K^\*(X)\\) が存在して

\\[ R(\\{z\\},L),\qquad L\cap(H_i\cup W_i)=\emptyset \\]

&#x20;   となる。

しかし \\(W_i\cap\\{z\\}\ne\emptyset\\) であり、\\(W_i\in\mathcal O^\*(X)\\) であるから、\\(R\\) の定義より

\\[ \Phi(W_i)\cap L\ne\emptyset. \\]

&#x20;   一方、

\\[ \Phi(W_i)\subseteq W_i, \qquad W_i\cap L=\emptyset \\]

であるため \\(\Phi(W_i)\cap L=\emptyset\\) となり、矛盾する。

&#x20;   したがって

\\[ D\_{i+1}\cap W_i=\emptyset. \tag{13} \\]

&#x20;   (11) と合わせて (7c) が成立する。

`[標準: 単元集合のコンパクト性、(3)(9)(12)、背理法]`

16\. \\(W_i\in\mathcal B_i^\*\\) より

\\[ \emptyset\ne W_i\subseteq U_i\subseteq D_i. \\]

&#x20;   また、(8) により

\\[ W_i\cap P_i=\emptyset. \\]

&#x20;   したがって (7b)、(7g) が成立する。

\\(y_i\in W_i\\) を選ぶ。\\(W_i\subseteq D_i\\) であるから

\\[ \\{y_i\\}\in\mathcal K^\*(D_i). \\]

帰納仮定 (7d) により、ある \\(L_i\in\mathcal K^\*(X)\\) が存在して

\\[ R(\\{y_i\\},L_i), \qquad L_i\cap H_i=\emptyset \\]

&#x20;   となる。

&#x20;   よって (7e)、(7f) が成立する。

`[標準: (7d)(8)、単元集合のコンパクト性]`

17\. 定義より

\\[ H\_{i+1}=H_i\cup W_i. \\]

(12) と (9) により、任意の \\(K\in\mathcal K^\*(D\_{i+1})\\) に対し、ある \\(L\in\mathcal K^\*(X)\\) が存在して

\\[ R(K,L),\qquad L\cap H\_{i+1}=\emptyset. \\]

&#x20;   したがって、次段階の (7d) が成立する。

\\(D\_{i+1}\\) の非空 clopen 性もステップ14で確認済みであるため、帰納構成を継続できる。

ZFC の可算再帰および選択公理により、すべての \\(i\in\mathbb N\\) について (7a)–(7g) を満たす列が存在する。

`[標準: (9)(12)、ZFC の可算再帰および選択公理]`

#### **第4段階：無限 clopen 和による矛盾**

18\. 任意の \\(i\<j\\) に対し、(7c) と (7b) により

\\[ W_j\subseteq D_j \subseteq D\_{i+1} \subseteq X\setminus W_i. \\]

よって \\((W_i)\\) は互いに素な非空 clopen 集合列である。

`[標準: (7b)(7c)、包含関係の推移性]`

19\. 集合

\\[ V:=\bigcup\_{i\in\mathbb N}W_i \tag{14} \\]

&#x20;   を定める。

各 \\(W_i\\) は開集合であり、\\(W_0\ne\emptyset\\) なので \\(V\\) は非空開集合である。

さらに \\(V\\) が閉集合であることを示す。

任意の \\(z\in X\setminus V\\) を取る。\\(X\\) の枚挙により、ある \\(m\in\mathbb N\\) について \\(z=q_m\\) である。

&#x20;   (7c) により

\\[ q_m\notin D\_{m+1}. \\]

また \\(z\notin V\\) なので、特に \\(z\notin W_i\\) がすべての \\(i\le m\\) について成立する。

&#x20;   したがって

\\[ O_z:= X\setminus \left( D\_{m+1}\cup\bigcup\_{i\le m}W_i \right) \\]

は \\(z\\) を含む開集合である。括弧内は有限個の閉集合の和だからである。

\\(i\ge m+1\\) ならば

\\[ W_i\subseteq D_i\subseteq D\_{m+1} \\]

である。よって \\(O_z\\) は \\(i\le m\\) の \\(W_i\\) とも、\\(i\ge m+1\\) の \\(W_i\\) とも交わらない。

&#x20;   したがって

\\[ O_z\cap V=\emptyset. \\]

任意の \\(z\in X\setminus V\\) に対して上記の開近傍が存在するので、\\(X\setminus V\\) は開集合である。\\(X\setminus V=\emptyset\\) の場合もこの結論は成立する。

&#x20;   以上より

\\[ V\in\mathcal O^\*(X). \tag{15} \\]

`[標準: (7a)–(7c)、可算枚挙、閉集合の有限和]`

20\. 任意の \\(i,j\in\mathbb N\\) で \\(j\ne i\\) を満たすものに対して

\\[ L_i\cap W_j=\emptyset \tag{16} \\]

&#x20;   が成立する。

\\(j\<i\\) の場合には、\\(W_j\subseteq H_i\\) と (7f) より成立する。

\\(j>i\\) の場合には、

\\[ L_i\subseteq\bigcup\_{k\<j}L_k \\]

&#x20;   と (7g) より成立する。

二つの場合は \\(j\ne i\\) の全可能性を尽くす。

&#x20;   したがって

\\[ L_i\cap V=L_i\cap W_i. \tag{17} \\]

`[標準: (7f)(7g)(14)、自然数の順序に関する場合分け]`

21\. 任意の \\(i\in\mathbb N\\) に対して

\\[ y_i\in W_i\subseteq V. \\]

(7f) により \\(R(\\{y_i\\},L_i)\\) が成立し、(15) により \\(V\\) は \\(R\\) の定義域に属する。

&#x20;   したがって

\\[ \Phi(V)\cap L_i\ne\emptyset. \\]

\\(\Phi(V)\subseteq V\\) と (17) を用いると

\\[ \Phi(V)\cap W_i\ne\emptyset \qquad (\forall i\in\mathbb N) \tag{18} \\]

&#x20;   が成立する。

特に \\(\Phi(V)\ne\emptyset\\) である。

`[標準: (3)(7e)(7f)(15)(17)、\(\Phi(V)\subseteq V\)]`

22\. 写像 \\(\Phi\\) の値域は \\(\mathcal K(X)\\) であるため、\\(\Phi(V)\\) はコンパクト集合である。

一方、\\(\Phi(V)\subseteq V\\) と (14) により、

\\[ \\{W_i:i\in\mathbb N\\} \\]

は \\(\Phi(V)\\) の開被覆である。

コンパクト性により、ある有限集合 \\(I\subseteq\mathbb N\\) が存在して

\\[ \Phi(V)\subseteq\bigcup\_{i\in I}W_i \tag{19} \\]

&#x20;   となる。

\\(\mathbb N\\) は無限集合なので \\(j\in\mathbb N\setminus I\\) を取れる。ステップ18の互いに素性より

\\[ W_j\cap\bigcup\_{i\in I}W_i=\emptyset. \\]

&#x20;   したがって (19) より

\\[ W_j\cap\Phi(V)=\emptyset. \\]

&#x20;   これは (18) に矛盾する。

`[標準: コンパクト性の開被覆による定義、互いに素な集合族]`

23\. 以上より、条件 \\((\*)\\) が成立するというステップ3の仮定は偽である。

&#x20;   可算分割および写像列は任意であったので、主張の全称量化された否定条件が成立する。

`[標準: 背理法、量化命題の否定]`

\\(\square\\)

### **D-L3**

\- **主張：**\\(\mathbb Q,Q_0,Q_1\\)**&#x20;に由来する関数空間の反例候補からの排除**

次の三つの空間を考える。

\\[ \begin{aligned} \mathbb Q&\subseteq\mathbb R,\\\ Q_0&:=\\{s^\frown0^\omega: s\in\mathbb N^{<\mathbb N}\\} \subseteq\mathbb N^{\mathbb N},\\\ Q_1&:=\\{s^\frown0^\omega: s\in\\{0,1\\}^{<\mathbb N}\\} \subseteq\\{0,1\\}^{\mathbb N}. \end{aligned} \\]

ここで \\(s^\frown0^\omega\\) は有限列 \\(s\\) の後に無限個の \\(0\\) を連結した列であり、各空間には `[L-0147]`(1) に指定された相対位相を与える。

任意の \\(X\in\\{\mathbb Q,Q_0,Q_1\\}\\) と任意の \\(T\in\\{\mathbb R,\\{0,1\\}\\}\\) に対して、\\(\\{0,1\\}\\) には離散位相を与え、関数空間 \\(C_k(X,T)\\) にはコンパクト開位相を与える。

このとき

\\[ \neg(\*)\_X,\qquad \neg\mathrm{IsM3}(C_k(X,T)),\qquad \neg\mathrm{IsM1}(C_k(X,T)) \\]

が成立する。

\- **依存：** `[L-0147]`(1)、`[D-L2]`、`[L-0141]`、`[L-0006]`、`[標準: 含意の対偶]`。

\- **証明：**

1\. \\(X\\) を主張に指定された三空間のいずれかとする。

\\(\mathbb Q\\) には通常の相対位相を、\\(Q_0,Q_1\\) には指定された可算直積空間からの相対位相を与えている。したがって `[L-0147]`(1) の空間および位相に関する仮定を満たす。

`[L-0147]`(1) により、\\(X\\) は孤立点を持たない非空可算 \\(0\\) 次元可分距離空間である。

特に \\(X=\emptyset\\) および1点空間の場合は生じない。

`[L-0147]`(1)

2\. ステップ1は `[D-L2]` の全仮定を満たす。よって

\\[ \neg(\*)\_X \\]

&#x20;  が成立する。

`[D-L2]`

3\. \\(X\\) はステップ1により非空 \\(0\\) 次元可分距離空間である。また、対象の関数空間にはコンパクト開位相を与え、値域 \\(\\{0,1\\}\\) には離散位相を与えている。

したがって `[L-0141]` の全仮定を満たす。

`[L-0141]` より、

\\[ \begin{aligned} \mathrm{IsM3}(C_k(X,\mathbb R)) &\Longleftrightarrow (\*)\_X,\\\ \mathrm{IsM3}(C_k(X,\\{0,1\\})) &\Longleftrightarrow (\*)\_X. \end{aligned} \\]

ステップ2を用いると、両関数空間について \\(M_3\\) 性の否定が従う。

`[L-0141]`、`[標準: 含意の対偶]`

4\. 任意に \\(T\in\\{\mathbb R,\\{0,1\\}\\}\\) を取って \\(Y=C_k(X,T)\\) とおく。

定数 \\(0\\) 関数が存在するため \\(Y\ne\emptyset\\) である。また、定数 \\(1\\) 関数は \\(X\ne\emptyset\\) により定数 \\(0\\) 関数と異なる。したがって \\(Y\\) は1点空間ではない。

仮に \\(\mathrm{IsM1}(Y)\\) が成立するとすれば、\\(Y\\) は `[L-0006]` の仮定である \\(M_1\\) 空間となるため、

\\[ \mathrm{IsM3}(Y) \\]

&#x20;  が従う。これはステップ3に矛盾する。

&#x20;  よって

\\[ \neg\mathrm{IsM1}(Y) \\]

&#x20;  である。

`[L-0006]`、`[標準: 含意の対偶]`

5\. したがってこれらの関数空間はすべて非 \\(M_1\\) であるが、同時に非 \\(M_3\\) でもある。

&#x20;  いずれも

\\[ \mathrm{IsM3}(Y)\land\neg\mathrm{IsM1}(Y) \\]

&#x20;  を満たさない。

`[標準: 命題論理]`

\\(\square\\)

### **D-L4**

\- **主張：**\\(M_0\\)**&#x20;空間と第一可算&#x20;**\\(M_3\\)**&#x20;空間との積の任意部分空間における CP 開近傍基および&#x20;**\\(M_1\\)**&#x20;性**

\\(A\\) を任意の \\(M_0\\) 空間、\\(B\\) を任意の第一可算 \\(M_3\\) 空間とする。積空間

\\[ Z:=A\times B \\]

を考える。

このとき、任意の部分集合 \\(F\subseteq Z\\) に対し、相対位相を備えた \\(F\\) は次の性質を満たす。

(i) \\(F\\) のすべての点は \\(F\\) において CP 開近傍基を持つ。

(ii) \\(F\\) は \\(M_1\\) 空間である。

ここで CP 開近傍基とは、一つの閉包保存族をなす開近傍基であり、単なる \\(\sigma\\)-CP 開近傍基ではない。

\- **依存：** `[L-0006]`、`[L-0005]`、`[L-0157]`(2b)、`[標準: 有限積の位相および閉包公式]`、`[標準: 正則空間における開近傍の縮小]`。

\- **証明：**

#### **第1段階：積空間の&#x20;**\\(M_3\\)**&#x20;性**

1\. \\(A=\emptyset\\) または \\(B=\emptyset\\) の場合、\\(Z=\emptyset\\) であり、任意の \\(F\subseteq Z\\) は空集合である。

空空間は \\(T_3\\) 空間であり、すべての層を空族とした開基により \\(M_1\\) となる。点に関する主張 (i) は空虚に成立する。

\\(F=\emptyset\\) の場合も同様である。

\\(F\\) が1点空間の場合は、唯一の点 \\(p\\) に対して族 \\(\\{\\{p\\}\\}\\) が CP 開近傍基かつ CP 開基であるため、(i)、(ii) が成立する。

以下、\\(A,B,F\\) は非空であり、\\(F\\) が少なくとも2点を持つ場合を考える。

`[標準: SPEC の M₁ および CP の定義]`

2\. \\(A\\) は \\(M_0\\) 空間であるため、clopen 集合からなる \\(\sigma\\)-CP 開基

\\[ \mathcal C=\bigcup\_{n\in\mathbb N}\mathcal C_n \tag{20} \\]

を持つ。各 \\(\mathcal C_n\\) は CP 族である。

また、\\(A\\) は \\(T_3\\) 空間である。

`[標準: M₀ 空間の定義]`

3\. \\(B\\) は第一可算 \\(M_3\\) 空間であり、宇宙は SPEC §10 に従って固定されている。

仮に \\(B\\) が \\(M_1\\) 空間でなければ、\\(B\\) は `[L-0157]`(2b) の仮定

\\[ \mathrm{IsM3}(B)\land\neg\mathrm{IsM1}(B) \\]

&#x20;  を満たす。

&#x20;  同補題によれば、このような空間は第一可算ではない。これは仮定に矛盾する。

したがって \\(B\\) は \\(M_1\\) 空間であり、\\(T_3\\) 空間かつ \\(\sigma\\)-CP 開基

\\[ \mathcal E=\bigcup\_{m\in\mathbb N}\mathcal E_m \tag{21} \\]

&#x20;  を持つ。

`[L-0157]`(2b)、`[標準: 背理法、M₁ 空間の定義]`

4\. 任意の \\(n,m\in\mathbb N\\) に対して

\\[ \mathcal R\_{n,m} := \\{C\times E:C\in\mathcal C_n,\ E\in\mathcal E_m\\} \\]

&#x20;  とおく。

各 \\(\mathcal R\_{n,m}\\) が \\(Z\\) において CP 族となることを示す。

\\(\mathcal R'\subseteq\mathcal R\_{n,m}\\) を任意の部分族とする。空部分族の場合は閉包保存等式が自明に成立する。

\\(\mathcal R'\ne\emptyset\\) とし、

\\[ (a,b)\notin \bigcup\_{R\in\mathcal R'}\overline R^{\\,Z} \\]

&#x20;  と仮定する。

&#x20;  次の部分族を定める。

\\[ \begin{aligned} \mathcal C^-&:= \\{C\in\mathcal C_n:a\notin\overline C^{\\,A}\\},\\\ \mathcal E^-&:= \\{E\in\mathcal E_m:b\notin\overline E^{\\,B}\\}. \end{aligned} \\]

&#x20;  両層の CP 性により、

\\[ \bigcup\_{C\in\mathcal C^-}\overline C^{\\,A}, \qquad \bigcup\_{E\in\mathcal E^-}\overline E^{\\,B} \\]

はそれぞれ \\(A,B\\) の閉集合である。

&#x20;  したがって

\\[ \begin{aligned} U&:=A\setminus\bigcup\_{C\in\mathcal C^-}\overline C^{\\,A},\\\ V&:=B\setminus\bigcup\_{E\in\mathcal E^-}\overline E^{\\,B} \end{aligned} \\]

はそれぞれ \\(a,b\\) の開近傍である。

任意の \\(C\times E\in\mathcal R'\\) について、

\\[ \overline{C\times E}^{\\,Z} = \overline C^{\\,A}\times\overline E^{\\,B}. \\]

よって \\(C\in\mathcal C^-\\) または \\(E\in\mathcal E^-\\) が成立する。したがって

\\[ (U\times V)\cap(C\times E)=\emptyset. \\]

&#x20;  以上より

\\[ (a,b)\notin \overline{\bigcup\_{R\in\mathcal R'}R}^{\\,Z}. \\]

逆向きの包含は閉包の単調性により常に成立するため、\\(\mathcal R\_{n,m}\\) は CP 族である。

`[標準: CP の定義、有限積の閉包公式]`

5\. 集合族

\\[ \mathcal R := \bigcup\_{(n,m)\in\mathbb N^2}\mathcal R\_{n,m} \\]

&#x20;  は積位相の開基である。

\\(\mathbb N^2\\) は可算であり、各 \\(\mathcal R\_{n,m}\\) は CP 族なので、\\(\mathcal R\\) は \\(\sigma\\)-CP 開基である。

また、\\(A,B\\) は \\(T_3\\) 空間である。積は \\(T_1\\) であり、任意の点の開近傍に含まれる基本開矩形を各因子の正則性により縮小することで、積の正則性が従う。

したがって \\(Z\\) は \\(M_1\\) 空間である。

この \\(Z\\) は `[L-0006]` の仮定を満たすので \\(M_3\\) 空間でもある。

`[標準: 有限積の開基、正則性、可算集合の積]`、`[L-0006]`

6\. \\(F\subseteq Z\\) は相対位相を備えた任意の部分空間であり、ステップ5により \\(Z\\) は \\(M_3\\) 空間である。

したがって `[L-0005]` の仮定を満たし、\\(F\\) は \\(M_3\\) 空間である。

`[L-0005]`

#### **第2段階：**\\(M_0\\)**&#x20;因子における単一 CP clopen 近傍基**

7\. \\(p\in A\\) を任意に固定する。各 \\(n\in\mathbb N\\) に対して

\\[ D_n(p) := A\setminus \bigcup\_{k\le n} \bigcup\_{\substack{C\in\mathcal C_k\\\p\notin C}}C \tag{22} \\]

&#x20;  と定める。

\\(\mathcal C_k\\) は clopen 集合からなる CP 族であるため、その任意の部分族の和集合は閉集合である。また、その和集合は開集合でもある。

したがって (22) の括弧内の和集合は有限個の clopen 集合の和であり、\\(D_n(p)\\) は clopen である。

&#x20;  空部分族の和は空集合とする。

&#x20;  定義より

\\[ p\in D\_{n+1}(p)\subseteq D_n(p). \\]

`[標準: CP clopen 族の性質、有限和と補集合]`

8\. 次の等式が成立する。

\\[ \bigcap\_{n\in\mathbb N}D_n(p)=\\{p\\}. \tag{23} \\]

実際、任意の \\(a\in A\setminus\\{p\\}\\) に対して、\\(A\\) の \\(T_1\\) 性により \\(A\setminus\\{p\\}\\) は \\(a\\) の開近傍である。

\\(\mathcal C\\) は開基であるため、ある \\(k\in\mathbb N\\) と \\(C\in\mathcal C_k\\) について

\\[ a\in C\subseteq A\setminus\\{p\\} \\]

&#x20;  が成立する。

(22) により \\(a\notin D_k(p)\\) である。

一方、\\(p\\) はすべての \\(D_n(p)\\) に属する。したがって (23) が成立する。

\\(A=\\{p\\}\\) の場合には \\(D_n(p)=A\\) がすべての \\(n\\) について成立し、(23) はそのまま成立する。

`[標準: T₁ 性、開基の定義、(22)]`

9\. 集合族

\\[ \mathcal U(p) := \bigcup\_{n\in\mathbb N} \\{D_n(p)\cap C:C\in\mathcal C_n,\ p\in C\\} \tag{24} \\]

&#x20;  を定める。

すべての元は \\(p\\) を含む clopen 集合である。

任意の開近傍 \\(W\\) に対して、\\(\mathcal C\\) の開基性より、ある \\(n\\) と \\(C\in\mathcal C_n\\) について

\\[ p\in C\subseteq W. \\]

&#x20;  したがって

\\[ p\in D_n(p)\cap C\subseteq W. \\]

よって \\(\mathcal U(p)\\) は \\(p\\) の clopen 近傍基である。

`[標準: (22)(24)、開基の定義]`

10\. \\(\mathcal U(p)\\) が一つの CP 族であることを示す。

任意の部分族 \\(\mathcal H\subseteq\mathcal U(p)\\) を考える。\\(\mathcal H=\emptyset\\) ならばその和は空集合であり、閉集合である。

\\(\mathcal H\ne\emptyset\\) とする。すべての元が \\(p\\) を含むため、

\\[ p\in\bigcup\mathcal H. \\]

&#x20;   任意の

\\[ a\in A\setminus\bigcup\mathcal H \\]

を取る。このとき \\(a\ne p\\) なので (23) により、ある \\(N\in\mathbb N\\) について \\(a\notin D_N(p)\\) である。

\\(n\ge N\\) の層のすべての元は \\(D_N(p)\\) に含まれる。

一方、各 \\(n\<N\\) に対し、

\\[ H_n:= \bigcup\\{D_n(p)\cap C:    C\in\mathcal C_n,\    p\in C,\    D_n(p)\cap C\in\mathcal H\\} \\]

は clopen 集合である。これは、\\(H_n\\) が \\(D_n(p)\\) と \\(\mathcal C_n\\) の部分族の和との共通部分だからである。

\\(N=0\\) の場合は以下の有限和を空集合とする。

&#x20;   集合

\\[ O_a:= A\setminus \left( D_N(p)\cup\bigcup\_{n\<N}H_n \right) \\]

は \\(a\\) を含む開集合であり、\\(\bigcup\mathcal H\\) と交わらない。

よって \\(\bigcup\mathcal H\\) は閉集合である。

\\(\mathcal H\\) の各元は閉集合であるため、

\\[ \overline{\bigcup\mathcal H}^{\\,A} = \bigcup\mathcal H = \bigcup\_{H\in\mathcal H}\overline H^{\\,A}. \\]

したがって \\(\mathcal U(p)\\) は CP clopen 近傍基である。

`[標準: (22)–(24)、CP の定義]`

#### **第3段階：積の任意部分空間における局所 CP 性**

11\. \\(z=(p,q)\in F\\) を任意に固定する。

\\(B\\) は第一可算かつ \\(T_3\\) 空間であるから、\\(q\\) の可算開近傍基 \\((G_n)\_{n\in\mathbb N}\\) を取れる。

正則性により、開近傍列 \\((V_n)\_{n\in\mathbb N}\\) を

\\[ \begin{aligned} &q\in V_0\subseteq\overline{V_0}^{\\,B}\subseteq G_0,\\\ &q\in V\_{n+1}   \subseteq\overline{V\_{n+1}}^{\\,B}   \subseteq V_n\cap G\_{n+1} \end{aligned} \tag{25} \\]

&#x20;   となるように構成できる。

すると \\((V_n)\\) は \\(q\\) の単調減少開近傍基であり、

\\[ \bigcap\_{n\in\mathbb N}\overline{V_n}^{\\,B}=\\{q\\}. \tag{26} \\]

実際、\\(b\ne q\\) ならば \\(B\setminus\\{b\\}\\) は \\(q\\) の開近傍なので、ある \\(G_n\subseteq B\setminus\\{b\\}\\) が存在し、(25) により \\(b\notin\overline{V_n}^{\\,B}\\) となる。

\\(B=\\{q\\}\\) の場合は、すべての \\(n\\) について \\(V_n=B\\) とすれば (25)(26) が成立する。

`[標準: 第一可算性、T₃ 性、正則性による近傍縮小]`

12\. ステップ9、10で構成した \\(p\\) の CP clopen 近傍基 \\(\mathcal U(p)\\) を用いて、

\\[ \mathcal W(z) := \\{F\cap(U\times V_n):   U\in\mathcal U(p),\   n\in\mathbb N\\} \tag{27} \\]

&#x20;   とおく。

積位相と相対位相の定義により、これは \\(F\\) における \\(z\\) の開近傍基である。

`[標準: 積位相および相対位相の開基]`

13\. \\(\mathcal H\subseteq\mathcal W(z)\\) を任意の部分族とする。空部分族の場合は CP 等式が自明に成立する。

\\(\mathcal H\ne\emptyset\\) とし、

\\[ w=(a,b)\in F\setminus\bigcup\_{H\in\mathcal H}\overline H^{\\,F} \tag{28} \\]

&#x20;   を任意に取る。

\\(w\notin\overline{\bigcup\mathcal H}^{\\,F}\\) を示す。

`[標準: CP 性の逆包含の証明方針]`

14\. **場合1：**\\(b=q\\)**。**

任意の \\(H=F\cap(U\times V_n)\in\mathcal H\\) を考える。

\\(q\in V_n\\) であるため、もし \\(a\in U\\) ならば

\\[ w=(a,q)\in H\subseteq\overline H^{\\,F} \\]

&#x20;   となり、(28) に矛盾する。

したがって \\(\mathcal H\\) の元の表現に現れるすべての \\(U\\) について \\(a\notin U\\) である。

それらの \\(U\\) 全体を \\(\mathcal U'\subseteq\mathcal U(p)\\) とする。ステップ10より \\(\mathcal U(p)\\) は CP clopen 族であるから \\(\bigcup\mathcal U'\\) は閉集合である。

&#x20;   よって

\\[ F\cap \left( \left(A\setminus\bigcup\mathcal U'\right)\times B \right) \\]

は \\(w\\) の \\(F\\) における開近傍であり、\\(\bigcup\mathcal H\\) と交わらない。

&#x20;   したがって

\\[ w\notin\overline{\bigcup\mathcal H}^{\\,F}. \\]

`[標準: (25)(27)(28)、CP clopen 族の性質]`

15\. **場合2：**\\(b\ne q\\)**。**

(26) により、ある \\(N\in\mathbb N\\) が存在して

\\[ b\notin\overline{V_N}^{\\,B}. \tag{29} \\]

\\(n\ge N\\) については、(25) より \\(V_n\subseteq V_N\\) であるから、

\\[ F\cap(U\times V_n) \subseteq F\cap(A\times V_N). \\]

したがって \\(w\\) は、これらすべての元の和集合の閉包に属さない。

`[標準: (25)(26)(29)、閉包の単調性]`

16\. 場合2において、各 \\(n\<N\\) を固定する。

\\[ \begin{aligned} \mathcal U_n' &:= \\{U\in\mathcal U(p):    F\cap(U\times V_n)\in\mathcal H\\},\\\ P_n&:=\bigcup\_{U\in\mathcal U_n'}U \end{aligned} \\]

&#x20;   と定義する。

\\(\mathcal U(p)\\) は CP clopen 族であるため \\(P_n\\) は clopen である。空族の場合は \\(P_n=\emptyset\\) とする。

第 \\(n\\) 層に属する選択された矩形の和は

\\[ H_n := \bigcup\_{U\in\mathcal U_n'}    \left(F\cap(U\times V_n)\right) = F\cap(P_n\times V_n) \tag{30} \\]

&#x20;   である。

仮に \\(w\in\overline{H_n}^{\\,F}\\) とする。

\\(P_n\\) は閉集合であり、\\(H_n\subseteq F\cap(P_n\times B)\\) であるから \\(a\in P_n\\) となる。

よってある \\(U_0\in\mathcal U_n'\\) が存在して \\(a\in U_0\\) である。

\\(F\cap(U_0\times B)\\) は \\(w\\) の開近傍であり、

\\[ \begin{aligned} H_n\cap(F\cap(U_0\times B)) &=F\cap((P_n\cap U_0)\times V_n)\\\ &=F\cap(U_0\times V_n) \end{aligned} \\]

となる。最後の等号は \\(U_0\subseteq P_n\\) による。

したがって \\(w\in\overline{H_n}^{\\,F}\\) ならば

\\[ w\in\overline{F\cap(U_0\times V_n)}^{\\,F} \\]

が成立する。しかし、\\(F\cap(U_0\times V_n)\in\mathcal H\\) なので (28) に矛盾する。

&#x20;   よって

\\[ w\notin\overline{H_n}^{\\,F} \qquad(n\<N). \tag{31} \\]

`[標準: (28)(30)、閉包の近傍による特徴づけ]`

17\. \\(n\<N\\) の層は有限個であり、ステップ16によりその各和集合の閉包は \\(w\\) を含まない。

\\(n\ge N\\) の全層の和集合についても、ステップ15によりその閉包は \\(w\\) を含まない。

\\(N=0\\) の場合は前者の有限和が空集合である。

&#x20;   閉包は有限和と可換であるから、

\\[ w\notin\overline{\bigcup\mathcal H}^{\\,F}. \\]

場合1、2はすべての \\(b\in B\\) を尽くすため、(28) を満たすすべての点について同じ結論が成立する。

&#x20;   逆向きの包含は閉包の単調性により成立する。

&#x20;   したがって

\\[ \overline{\bigcup\mathcal H}^{\\,F} = \bigcup\_{H\in\mathcal H}\overline H^{\\,F}. \\]

\\(\mathcal H\subseteq\mathcal W(z)\\) は任意であったから、\\(\mathcal W(z)\\) は CP 開近傍基である。

`[標準: 閉包の有限和公式、CP の定義]`

#### **第4段階：任意部分空間の&#x20;**\\(M_1\\)**&#x20;性**

18\. \\(z\in F\\) は任意であったので、\\(F\\) の全点が \\(F\\) において CP 開近傍基を持つ。

また、ステップ6により \\(F\\) は \\(M_3\\) 空間である。

仮に \\(F\\) が \\(M_1\\) 空間でないとすれば、

\\[ \mathrm{IsM3}(F)\land\neg\mathrm{IsM1}(F) \\]

&#x20;   が成立する。対象の宇宙も SPEC §10 に従って固定されている。

したがって `[L-0157]`(2b) を適用できる。同補題によれば、このような空間には CP 開近傍基を持たない点が少なくとも一つ存在する。

&#x20;   これはステップ17の結論に矛盾する。

&#x20;   よって

\\[ \mathrm{IsM1}(F). \\]

`[L-0157]`(2b)、`[標準: 背理法]`

\\(\square\\)

### **D-L5**

\- **主張：任意の閉集合の一点縮約による&#x20;**\\(M_3\\)**&#x20;性の保存**

\\(Z\\) を任意の \\(M_3\\) 空間、\\(M\subseteq Z\\) を閉集合とする。

\\(M\ne\emptyset\\) の場合、\\(Y:=Z/M\\) を \\(M\\) の全点を一点に同一視し、他の点は同一視しない商位相空間とする。

\\(M=\emptyset\\) の場合は同一視を行わず \\(Y:=Z\\) とする。

このとき

\\[ \mathrm{IsM3}(Y) \\]

が成立する。さらに \\(M\ne\emptyset\\) の場合、商写像 \\(f:Z\to Y\\) と縮約点 \\(p\_\*=f(M)\\) に対し、

\\[ f|\_{Z\setminus M}: Z\setminus M\longrightarrow Y\setminus\\{p\_\*\\} \\]

は位相同型写像である。

\\(M\\) のコンパクト性および境界のコンパクト性は仮定しない。

\- **依存：** `[標準: SPEC の M₃ の定義]`、`[標準: 商位相、飽和集合、閉写像]`、`[標準: 閉包の有限和公式]`。

\- **証明：**

1\. \\(Z=\emptyset\\) ならば \\(M=\emptyset\\) かつ \\(Y=\emptyset\\) である。空空間に対しては唯一の開集合に空集合列を割り当てれば \\(M_3\\) の定義を満たす。

\\(M=\emptyset\\) の場合は \\(Y=Z\\) であるため結論は仮定から従う。

\\(M=Z\ne\emptyset\\) の場合、\\(Y\\) は1点空間であり、各開集合 \\(U\\) に定数列 \\(U_n=U\\) を割り当てることで \\(M_3\\) 性が成立する。補空間の間の制限写像は空空間同士の位相同型写像である。

\\(M\\) が単元集合の場合には、\\(f\\) は全単射な商写像であるから位相同型写像である。

以下、\\(\emptyset\ne M\subsetneq Z\\) の一般の場合を考える。

`[標準: 商位相、M₃ の定義]`

2\. 任意の閉集合 \\(C\subseteq Z\\) に対して、

\\[ f^{-1}(f(C)) = \begin{cases} C,&C\cap M=\emptyset,\\\ C\cup M,&C\cap M\ne\emptyset. \end{cases} \\]

&#x20;  いずれの場合も右辺は閉集合である。

商位相の定義により \\(f(C)\\) は \\(Y\\) の閉集合である。したがって \\(f\\) は閉連続全射である。

\\(C=\emptyset\\) の場合も同じ等式が成立する。

`[標準: 一点縮約の同値関係、商位相の定義]`

3\. \\(Z\\) は \\(M_3\\) 空間であるため \\(T_1\\) 空間である。

任意の \\(y\in Y\\) に対して、繊維 \\(f^{-1}(\\{y\\})\\) は \\(M\\) または単元集合であり、いずれも \\(Z\\) で閉集合である。

よって商位相の定義により \\(\\{y\\}\\) は \\(Y\\) で閉集合である。したがって \\(Y\\) は \\(T_1\\) 空間である。

また、\\(Z\setminus M\\) は開飽和集合であり、そこへの \\(f\\) の制限は \\(Y\setminus\\{p\_\*\\}\\) への全単射である。

\\(Z\setminus M\\) の任意の開集合は \\(Z\\) でも開集合かつ飽和集合であるため、その像は \\(Y\\) において開集合である。

&#x20;  よって制限写像は連続な開全単射、すなわち位相同型写像である。

`[標準: T₁ 性、商位相、飽和集合]`

4\. \\(Z\\) の層化写像を

\\[ S:\tau_Z\longrightarrow\tau_Z^{\mathbb N} \\]

とし、\\(S_n(W):=S(W)(n)\\) と書く。

&#x20;  SPEC により、

\\[ W=\bigcup_nS_n(W) =\bigcup_n\overline{S_n(W)}^{\\,Z} \tag{32} \\]

&#x20;  および

\\[ W\subseteq W' \Longrightarrow S_n(W)\subseteq S_n(W') \tag{33} \\]

&#x20;  が成立する。

各 \\(S_n(W)\\) を有限和 \\(\bigcup\_{k\le n}S_k(W)\\) に置き換えても、閉包の有限和公式により (32)(33) は保存される。

&#x20;  したがって以下では

\\[ S_n(W)\subseteq S\_{n+1}(W) \tag{34} \\]

&#x20;  を満たす層化写像を固定する。

`[標準: SPEC の M₃ の定義、閉包の有限和公式]`

5\. 開集合 \\(W\subseteq Z\\) で \\(M\subseteq W\\) を満たすものに対して、

\\[ O_M:=Z\setminus M \\]

&#x20;  および

\\[ H(W):= \bigcup\_{n\in\mathbb N} \left( S_n(W)\setminus \overline{S_n(O_M)}^{\\,Z} \right) \tag{35} \\]

&#x20;  を定める。

各和集合の元は開集合と閉集合の補集合との共通部分であるため、\\(H(W)\\) は開集合である。

&#x20;  (32) により

\\[ \overline{S_n(O_M)}^{\\,Z}\subseteq O_M, \\]

したがって \\(\overline{S_n(O_M)}^{\\,Z}\cap M=\emptyset\\) である。

任意の \\(z\in M\subseteq W\\) に対し、(32) よりある \\(n\\) について \\(z\in S_n(W)\\) であるため、\\(z\in H(W)\\) となる。

&#x20;  よって

\\[ M\subseteq H(W)\subseteq W. \tag{36} \\]

`[標準: (32)(35)、開集合および閉集合の性質]`

6\. 次の閉包包含を示す。

\\[ \overline{H(W)}^{\\,Z}\subseteq W. \tag{37} \\]

任意の \\(z\in Z\setminus W\\) を取る。\\(M\subseteq W\\) より \\(z\in O_M\\) である。

(32) により、ある \\(N\in\mathbb N\\) が存在して

\\[ z\in S_N(O_M). \\]

\\(n\ge N\\) の場合は (34) により、

\\[ S_N(O_M) \subseteq S_n(O_M) \subseteq\overline{S_n(O_M)}^{\\,Z}. \\]

したがって \\(S_N(O_M)\\) は (35) の \\(n\ge N\\) のすべての項と交わらない。

\\(n\<N\\) については、(32) より

\\[ \overline{S_n(W)}^{\\,Z}\subseteq W \\]

であるため、これらの閉集合はいずれも \\(z\\) を含まない。

&#x20;  そこで

\\[ G_z := S_N(O_M)\setminus \bigcup\_{n\<N}\overline{S_n(W)}^{\\,Z} \\]

とおく。\\(N=0\\) の場合は除去する有限和を空集合とする。

\\(G_z\\) は \\(z\\) を含む開集合であり、\\(n\<N\\) の項とも \\(n\ge N\\) の項とも交わらない。よって

\\[ G_z\cap H(W)=\emptyset. \\]

したがって \\(z\notin\overline{H(W)}^{\\,Z}\\) である。

\\(Z\setminus W=\emptyset\\) の場合も (37) は自明に成立する。

`[標準: (32)(34)(35)、閉包の近傍による特徴づけ]`

7\. 任意の開集合 \\(W,W'\\) で

\\[ M\subseteq W\subseteq W' \\]

&#x20;  を満たすものについて、(33)(35) より

\\[ H(W)\subseteq H(W'). \tag{38} \\]

ここで除去する閉集合 \\(\overline{S_n(O_M)}^{\\,Z}\\) は \\(W,W'\\) に依存しない。

`[標準: 集合差および和集合の単調性、(33)(35)]`

8\. \\(Y\\) の任意の開集合 \\(U\\) に対して \\(W_U:=f^{-1}(U)\\) とおく。

\\(W_U\\) は開飽和集合であり、

\\[ p\_\*\in U\iff M\subseteq W_U, \qquad p\_\*\notin U\iff M\cap W_U=\emptyset. \\]

各 \\(n\in\mathbb N\\) について

\\[ T_n(U) := \begin{cases} f(S_n(W_U)\cup H(W_U)),&p\_\*\in U,\\\ f(S_n(W_U)),&p\_\*\notin U \end{cases} \tag{39} \\]

&#x20;  と定義する。

第1の場合では \\(S_n(W_U)\cup H(W_U)\\) は開集合であり、(36) により \\(M\\) を含むため飽和集合である。

第2の場合では \\(S_n(W_U)\subseteq W_U\\) は \\(M\\) と交わらない開集合であるため飽和集合である。

したがって \\(T_n(U)\\) は \\(Y\\) の開集合である。

\\(U=\emptyset\\) の場合には (32) より \\(S_n(W_U)=\emptyset\\) であり、\\(T_n(U)=\emptyset\\) となる。

`[標準: (32)(36)、商位相の定義]`

9\. 任意の \\(n\in\mathbb N\\) に対して

\\[ \overline{T_n(U)}^{\\,Y}\subseteq U \tag{40} \\]

&#x20;  が成り立つ。

実際、\\(p\_\*\in U\\) の場合、(32)(37) と閉包の有限和公式により

\\[ \overline{S_n(W_U)\cup H(W_U)}^{\\,Z} \subseteq W_U. \\]

\\(f\\) はステップ2により閉写像であるため、その閉包の像は \\(T_n(U)\\) を含む閉集合であり、\\(f(W_U)=U\\) に含まれる。

&#x20;  よって (40) が成立する。

\\(p\_\*\notin U\\) の場合も、

\\[ \overline{S_n(W_U)}^{\\,Z}\subseteq W_U \\]

&#x20;  と閉写像性により同様に成立する。

`[標準: (32)(37)、閉写像性、閉包の最小閉集合性]`

10\. 任意の \\(y\in U\\) を取る。\\(f\\) の全射性により \\(z\in W_U\\) で \\(f(z)=y\\) を満たすものを取れる。

(32) より、ある \\(n\\) について \\(z\in S_n(W_U)\\) であるため、(39) により \\(y\in T_n(U)\\) となる。

&#x20;   したがって (40) と合わせて

\\[ U=\bigcup_nT_n(U) =\bigcup_n\overline{T_n(U)}^{\\,Y}. \tag{41} \\]

\\(U=\emptyset\\) の場合にも成立する。

`[標準: (32)(39)(40)、全射性]`

11\. 任意の開集合 \\(U\subseteq U'\\) に対して、

\\[ W_U\subseteq W\_{U'} \\]

&#x20;   である。縮約点の所属について次の三場合を考える。

- \\(p\_\*\notin U'\\) の場合は両者とも (39) の第2の場合に属し、(33) により \\(T_n(U)\subseteq T_n(U')\\) である。
- \\(p\_\*\in U\\) の場合は両者とも第1の場合に属し、(33)(38) により同じ包含が成立する。
- \\(p\_\*\notin U\\)、\\(p\_\*\in U'\\) の場合は、(33) と\
  \\[\
  S_n(W\_{U'})\
  \subseteq S_n(W\_{U'})\cup H(W\_{U'})\
  \\]\
  により同じ包含が成立する。

\\(p\_\*\in U\\)、\\(p\_\*\notin U'\\) の場合は \\(U\subseteq U'\\) に反するので生じない。

&#x20;   したがって全場合で

\\[ U\subseteq U' \Longrightarrow T_n(U)\subseteq T_n(U') \qquad(\forall n\in\mathbb N) \tag{42} \\]

&#x20;   が成立する。

`[標準: (33)(38)(39)、集合の包含関係]`

12\. ステップ3により \\(Y\\) は \\(T_1\\) 空間である。また (41)(42) により、写像

\\[ T:\tau_Y\longrightarrow\tau_Y^{\mathbb N}, \qquad T(U)(n):=T_n(U) \\]

&#x20;   は SPEC の層化写像の全条件を満たす。

&#x20;   よって

\\[ \mathrm{IsM3}(Y). \\]

`[標準: SPEC の M₃ の定義]`

\\(\square\\)

### **D-L6**

\- **主張：非 CP 点が高々1点である&#x20;**\\(M_3\\)**&#x20;空間の&#x20;**\\(M_1\\)**&#x20;性**

\\(X\\) を任意の \\(M_3\\) 空間とし、

\\[ E\_{\neg\mathrm{CP}}(X) := \\{x\in X: x\text{ は }X\text{ において CP 開近傍基を持たない}\\} \\]

と定義する。

もし

\\[ |E\_{\neg\mathrm{CP}}(X)|\le 1 \\]

ならば、

\\[ \mathrm{IsM1}(X) \\]

が成立する。

\- **依存：** `[L-0005]`、`[L-0157]`(2b)、`[L-0155]`(1)、`[L-0165]`(1)、`[標準: M₂ 準基および CP の定義]`、`[標準: 閉包の部分空間公式]`。

\- **証明：**

1\. \\(X=\emptyset\\) の場合は、空族を開基とすることで \\(M_1\\) 性が成立する。

\\(X\\) が1点空間の場合は、その単元集合からなる族が CP 開基であり、やはり \\(M_1\\) 性が成立する。

以下、\\(X\\) は少なくとも2点を持つと仮定する。

`[標準: SPEC の M₁ の定義]`

2\. 背理法により、

\\[ \mathrm{IsM3}(X)\land\neg\mathrm{IsM1}(X) \tag{43} \\]

&#x20;  と仮定する。

対象となる宇宙は SPEC §10 に従っているため、(43) により `[L-0157]`(2b) の仮定を満たす。

同補題により、\\(X\\) は \\(M_2\\) 空間であり、さらに

\\[ E\_{\neg\mathrm{CP}}(X)\ne\emptyset \\]

&#x20;  が成立する。

主張の仮定 \\(|E\_{\neg\mathrm{CP}}(X)|\le 1\\) と合わせると、ある \\(p\in X\\) が存在して

\\[ E\_{\neg\mathrm{CP}}(X)=\\{p\\} \tag{44} \\]

&#x20;  となる。

特に \\(E\_{\neg\mathrm{CP}}(X)=\emptyset\\) の場合は、既に矛盾が得られている。

`[L-0157]`(2b)、`[標準: 集合の濃度に関する基本性質]`

3\. \\(M:=\\{p\\}\\) とおく。

\\(X\\) は \\(M_3\\) 空間であるため \\(T_1\\) 空間であり、\\(M\\) は閉集合である。

もし \\(p\\) が孤立点であれば、\\(\\{\\{p\\}\\}\\) が \\(p\\) の CP 開近傍基になる。これは \\(p\in E\_{\neg\mathrm{CP}}(X)\\) に反する。

したがって \\(p\\) は孤立点ではなく、

\\[ \operatorname{int}\_X(M)=\emptyset. \\]

よって \\(M\\) は非空疎閉集合である。

`[標準: T₁ 性、孤立点と CP 開近傍基の定義]`

4\. ステップ2により \\(X\\) は \\(M_2\\) 空間である。したがって \\(\sigma\\)-CP 準基

\\[ \mathcal Q=\bigcup\_{n\in\mathbb N}\mathcal Q_n \\]

&#x20;  が存在する。

各 \\(n\in\mathbb N\\) について、

\\[ \mathcal L_n := \left\\{ \overline Q^{\\,X}: Q\in\mathcal Q_n,\ p\in\operatorname{int}\_X(Q) \right\\} \tag{45} \\]

&#x20;  と定義する。

\\(\mathcal L_n\\) のすべての元は \\(M\\) を含む閉近傍である。

`[標準: M₂ 空間および準基の定義]`

5\. 各 \\(\mathcal L_n\\) は CP 族である。

任意の部分族 \\(\mathcal L'\subseteq\mathcal L_n\\) に対して、

\\[ \mathcal Q' := \left\\{ Q\in\mathcal Q_n: p\in\operatorname{int}\_X(Q),\ \overline Q^{\\,X}\in\mathcal L' \right\\} \\]

&#x20;  とおく。

\\(\mathcal Q_n\\) の CP 性により、

\\[ \begin{aligned} \bigcup\_{L\in\mathcal L'}L &= \bigcup\_{Q\in\mathcal Q'}\overline Q^{\\,X}\\\ &= \overline{\bigcup\_{Q\in\mathcal Q'}Q}^{\\,X}. \end{aligned} \\]

&#x20;  したがって左辺は閉集合である。

各 \\(L\in\mathcal L'\\) 自体も閉集合であるため、CP 等式が成立する。空部分族の場合も両辺は空集合である。

`[標準: CP の定義、(45)]`

6\. \\(\mathcal L:=\bigcup_n\mathcal L_n\\) は \\(M=\\{p\\}\\) の閉近傍基である。

実際、任意の開集合 \\(W\subseteq X\\) で \\(p\in W\\) を満たすものを取る。

\\(X\\) は \\(M_2\\) 空間であり、したがって \\(T_3\\) 空間である。正則性により

\\[ p\in G\subseteq\overline G^{\\,X}\subseteq W \\]

となる開集合 \\(G\\) が存在する。

準基 \\(\mathcal Q\\) の定義より、ある \\(n\\) と \\(Q\in\mathcal Q_n\\) について

\\[ p\in\operatorname{int}\_X(Q) \subseteq Q\subseteq G \\]

&#x20;  が成立する。

&#x20;  したがって

\\[ \overline Q^{\\,X}\in\mathcal L_n, \qquad \overline Q^{\\,X} \subseteq\overline G^{\\,X}\subseteq W. \\]

ステップ5と合わせて、\\(M\\) は \\(X\\) において \\(\sigma\\)-CP 閉近傍基を持つ。

`[標準: T₃ 性、準基の定義、閉包の単調性]`

7\. `[L-0155]`(1) の仮定を照合する。

- \\(X\\) は \\(M_3\\) 空間である。
- \\(M=\\{p\\}\\) はステップ3により疎閉集合である。
- ステップ6により \\(M\\) は \\(\sigma\\)-CP 閉近傍基を持つ。
- (44) により\
  \\[\
  E\_{\neg\mathrm{CP}}(X)\setminus M=\emptyset\
  \\]\
  であるから、\
  \\[\
  \overline{E\_{\neg\mathrm{CP}}(X)\setminus M}^{,X}\
  \cap M\
  \=\emptyset.\
  \\]

以上より `[L-0155]`(1) の全仮定が成立する。

したがって \\(M\\) は \\(X\\) において \\(\sigma\\)-CP 開外開基を持つ。

\\(M=\\{p\\}\\) であるため、これは \\(p\\) の \\(\sigma\\)-CP 開近傍基にほかならない。

`[L-0155]`(1)

8\. \\(G:=X\setminus M\\) とおく。\\(M\\) は閉集合なので \\(G\\) は開部分空間である。

\\(X\\) は \\(M_3\\) 空間であり、\\(G\\) はその部分空間であるため、`[L-0005]` の仮定を満たす。よって \\(G\\) は \\(M_3\\) 空間である。

`[L-0005]`

9\. 任意の \\(x\in G\\) に対して、(44) より \\(x\\) は \\(X\\) において CP 開近傍基 \\(\mathcal U(x)\\) を持つ。

&#x20;  部分族

\\[ \mathcal U_G(x) := \\{U\in\mathcal U(x):U\subseteq G\\} \\]

&#x20;  を考える。

\\(G\\) は開集合であるため、これは \\(G\\) における \\(x\\) の開近傍基である。

任意の部分族 \\(\mathcal H\subseteq\mathcal U_G(x)\\) について、

\\[ \begin{aligned} \overline{\bigcup\mathcal H}^{\\,G} &= G\cap\overline{\bigcup\mathcal H}^{\\,X}\\\ &= G\cap\bigcup\_{H\in\mathcal H}\overline H^{\\,X}\\\ &= \bigcup\_{H\in\mathcal H}   \left(G\cap\overline H^{\\,X}\right)\\\ &= \bigcup\_{H\in\mathcal H}\overline H^{\\,G}. \end{aligned} \\]

第2の等号は \\(\mathcal U(x)\\) の CP 性による。空部分族についても等式は成立する。

したがって \\(G\\) のすべての点は \\(G\\) において CP 開近傍基を持つ。

`[標準: 開部分空間の近傍基、閉包の部分空間公式]`

10\. \\(G=\emptyset\\) の場合は \\(G\\) は \\(M_1\\) 空間である。

\\(G\ne\emptyset\\) の場合、仮に \\(G\\) が非 \\(M_1\\) ならば、ステップ8と固定宇宙の条件により `[L-0157]`(2b) を適用できる。

すると \\(G\\) には CP 開近傍基を持たない点が存在することになるが、これはステップ9に矛盾する。

&#x20;   よって

\\[ \mathrm{IsM1}(X\setminus M). \tag{46} \\]

`[L-0157]`(2b)、`[標準: 背理法]`

11\. `[L-0165]`(1) を \\(E=M=\\{p\\}\\) に適用する。

&#x20;   その全仮定は以下のように満たされる。

- \\(X\\) は \\(M_3\\) 空間である。
- \\(E\\) は \\(X\\) の閉集合である。
- \\(X\setminus E\\) は (46) により \\(M_1\\) 空間である。
- \\(E\\) は単元集合であるため離散部分空間であり、したがって局所 \\(\sigma\\)-離散である。実際、開近傍 \\(X\\) と \\(E\\) との共通部分は一つの離散集合 \\(E\\) である。
- \\(E\\) の唯一の点 \\(p\\) はステップ7により \\(X\\) において \\(\sigma\\)-CP 開近傍基を持つ。

したがって `[L-0165]`(1) より

\\[ \mathrm{IsM1}(X). \\]

&#x20;   これは (43) に矛盾する。

`[L-0165]`(1)、`[標準: 背理法]`

12\. よって

\\[ |E\_{\neg\mathrm{CP}}(X)|\le1 \Longrightarrow \mathrm{IsM1}(X) \\]

&#x20;   が成立する。

`[標準: 背理法]`

\\(\square\\)

### **D-L7**

\- **主張：**\\(M_0\\)**&#x20;空間と第一可算&#x20;**\\(M_3\\)**&#x20;空間との積の任意閉縮約商における遺伝的&#x20;**\\(M_1\\)**&#x20;性**

\\(A\\) を任意の \\(M_0\\) 空間、\\(B\\) を任意の第一可算 \\(M_3\\) 空間とする。

\\[ Z:=A\times B \\]

とおく。\\(M\subseteq Z\\) を任意の閉集合とし、\\(M\ne\emptyset\\) の場合は \\(Y:=Z/M\\)、\\(M=\emptyset\\) の場合は \\(Y:=Z\\) とする。

このとき

\\[ \forall F\subseteq Y,\quad \mathrm{IsM1}(F) \tag{47} \\]

が成立する。

特に \\(M\\) の境界

\\[ \operatorname{Bd}\_Z(M) = M\setminus\operatorname{int}\_Z(M) \\]

が非コンパクトである場合も、結論は成立する。

\- **依存：** `[D-L4]`、`[D-L5]`、`[D-L6]`、`[L-0002]`、`[L-0005]`、`[L-0006]`、`[標準: 位相同型による CP 性の保存]`、`[標準: 正則性および部分空間閉包公式]`。

\- **証明：**

1\. \\(A=\emptyset\\) または \\(B=\emptyset\\) の場合、\\(Z=M=Y=\emptyset\\) となる。任意の \\(F\subseteq Y\\) は空集合であり、空族を開基として \\(M_1\\) 性が成立する。

\\(F=\emptyset\\) の場合も同様である。

\\(M=\emptyset\\) の場合、\\(Y=Z\\) である。\\(A\\) は \\(M_0\\) 空間、\\(B\\) は第一可算 \\(M_3\\) 空間であり、\\(F\subseteq Z\\) は部分空間であるため、`[D-L4]` の全仮定を満たし、\\(F\\) は \\(M_1\\) である。

\\(M=Z\ne\emptyset\\) の場合、\\(Y\\) は1点空間である。したがって \\(F\\) は空空間または1点空間であり、いずれも \\(M_1\\) である。

\\(M\\) が単元集合の場合、商写像は位相同型写像であるため `[D-L4]` に帰着する。

以下、\\(\emptyset\ne M\subsetneq Z\\) の一般の場合を考える。\\(F\\) が1点空間である場合も既に結論は成立するので、\\(F\\) は少なくとも2点を持つとしてよい。

`[標準: 空空間、1点空間、一点縮約の性質]`、`[D-L4]`

2\. \\(A\\) は \\(M_0\\) 空間、\\(B\\) は第一可算 \\(M_3\\) 空間であるから `[D-L4]` の仮定を満たす。

同補題を \\(Z\\) 自身およびその任意の部分空間に適用すると、

\\[ \forall D\subseteq Z,\quad \mathrm{IsM1}(D) \tag{48} \\]

&#x20;  および

\\[ \forall D\subseteq Z\ \forall d\in D,\quad d\text{ は }D\text{ において CP 開近傍基を持つ} \tag{49} \\]

&#x20;  が得られる。

`[D-L4]`

3\. (48) を \\(D=Z\\) に適用すると \\(Z\\) は \\(M_1\\) 空間である。したがって `[L-0006]` の仮定を満たし、\\(Z\\) は \\(M_3\\) 空間である。

また、\\(M\subseteq Z\\) は非空閉集合であるから `[D-L5]` の全仮定が成立する。

よって \\(Y=Z/M\\) は \\(M_3\\) 空間であり、商写像を \\(f:Z\to Y\\)、縮約点を \\(p\_\*\\) とすると、

\\[ f|\_{Z\setminus M}: Z\setminus M\longrightarrow Y\setminus\\{p\_\*\\} \\]

&#x20;  は位相同型写像である。

`[L-0006]`、`[D-L5]`

4\. 任意の部分空間 \\(F\subseteq Y\\) を固定する。

\\(Y\\) はステップ3により \\(M_3\\) 空間であり、\\(F\\) はその相対位相を備えた部分空間である。したがって `[L-0005]` の仮定を満たし、\\(F\\) は \\(M_3\\) 空間である。

さらに `[L-0002]` の仮定である \\(M_3\\) 性を満たすため、\\(F\\) は \\(T_3\\) 空間である。

`[L-0005]`、`[L-0002]`

5\. \\(p\_\*\notin F\\) の場合、\\(F\subseteq Y\setminus\\{p\_\*\\}\\) である。

ステップ3の位相同型写像を制限すると、\\(F\\) は

\\[ D:=f^{-1}(F)\subseteq Z\setminus M \\]

&#x20;  と同相である。

(48) より \\(D\\) は \\(M_1\\) 空間であり、\\(M_1\\) 性は位相同型で保存されるため \\(F\\) も \\(M_1\\) である。

`[標準: 位相同型の部分空間への制限、M₁ 性の位相不変性]`、`[D-L4]`

6\. 以下、\\(p\_\*\in F\\) の場合を考える。

\\[ G:=F\setminus\\{p\_\*\\} \\]

&#x20;  とおく。

\\(F\\) は \\(T_1\\) 空間なので \\(G\\) は \\(F\\) の開部分空間である。

\\(G=\emptyset\\) ならば \\(F=\\{p\_\*\\}\\) は1点空間であり、結論は成立する。以下、\\(G\ne\emptyset\\) とする。

ステップ3の位相同型写像の制限により、\\(G\\) は

\\[ D_G:=f^{-1}(G)\subseteq Z\setminus M \\]

&#x20;  と同相である。

(48)(49) により \\(D_G\\) は \\(M_1\\) 空間であり、その全点が \\(D_G\\) において CP 開近傍基を持つ。

位相同型写像は開集合、閉包、集合族の和を保存するため、\\(G\\) も \\(M_1\\) 空間であり、全点が \\(G\\) において CP 開近傍基を持つ。

`[標準: T₁ 性、位相同型による CP 性の保存]`、`[D-L4]`

7\. 任意の \\(x\in G\\) が、\\(G\\) においてだけではなく、\\(F\\) においても CP 開近傍基を持つことを示す。

ステップ4により \\(F\\) は \\(T_3\\) 空間であり、\\(G\\) は \\(x\\) を含む開集合である。

正則性により、ある \\(F\\) の開集合 \\(W_x\\) が存在して

\\[ x\in W_x\subseteq\overline{W_x}^{\\,F}\subseteq G. \tag{50} \\]

\\(x\\) の \\(G\\) における CP 開近傍基を \\(\mathcal U_G(x)\\) とし、

\\[ \mathcal V_F(x) := \\{U\in\mathcal U_G(x):U\subseteq W_x\\} \tag{51} \\]

&#x20;  とおく。

\\(G\\) は \\(F\\) において開集合であるため、\\(\mathcal V_F(x)\\) の各元は \\(F\\) においても開集合である。

また、任意の \\(F\\) の開近傍 \\(O\\) について \\(O\cap W_x\\) は \\(G\\) における \\(x\\) の開近傍である。したがって、ある \\(U\in\mathcal U_G(x)\\) が

\\[ x\in U\subseteq O\cap W_x \\]

を満たし、この \\(U\\) は \\(\mathcal V_F(x)\\) に属する。

よって \\(\mathcal V_F(x)\\) は \\(F\\) における \\(x\\) の開近傍基である。

`[標準: 正則性、開部分空間の開近傍基]`

8\. \\(\mathcal H\subseteq\mathcal V_F(x)\\) を任意の部分族とする。

&#x20;  (50)(51) により

\\[ \overline{\bigcup\mathcal H}^{\\,F} \subseteq\overline{W_x}^{\\,F} \subseteq G. \\]

&#x20;  したがって部分空間閉包公式より、

\\[ \overline{\bigcup\mathcal H}^{\\,F} = \overline{\bigcup\mathcal H}^{\\,G}. \\]

同様に、任意の \\(H\in\mathcal H\\) について

\\[ \overline H^{\\,F}=\overline H^{\\,G} \\]

&#x20;  が成立する。

ステップ6により \\(\mathcal U_G(x)\\) は CP 族であり、\\(\mathcal H\subseteq\mathcal U_G(x)\\) であるため、

\\[ \begin{aligned} \overline{\bigcup\mathcal H}^{\\,F} &= \overline{\bigcup\mathcal H}^{\\,G}\\\ &= \bigcup\_{H\in\mathcal H}\overline H^{\\,G}\\\ &= \bigcup\_{H\in\mathcal H}\overline H^{\\,F}. \end{aligned} \\]

&#x20;  空部分族の場合にも成立する。

よって \\(\mathcal V_F(x)\\) は \\(F\\) における CP 開近傍基である。

`[標準: 閉包の部分空間公式、CP の定義]`

9\. \\(x\in G\\) は任意であったため、\\(F\\) の非 CP 点集合は

\\[ E\_{\neg\mathrm{CP}}(F) \subseteq F\setminus G =\\{p\_\*\\} \tag{52} \\]

&#x20;  を満たす。

&#x20;  この集合が閉集合であることを一般的に仮定する必要はない。(52) により空集合または単元集合であることだけが従う。

`[標準: 非 CP 点集合の定義]`

10\. ステップ4より \\(F\\) は \\(M_3\\) 空間であり、(52) により

\\[ |E\_{\neg\mathrm{CP}}(F)|\le1. \\]

したがって `[D-L6]` の全仮定が成立する。

&#x20;   同補題より

\\[ \mathrm{IsM1}(F). \\]

`[D-L6]`

11\. \\(F\subseteq Y\\) は任意であった。また、\\(p\_\*\in F\\) と \\(p\_\*\notin F\\) の場合分けはすべての部分空間を尽くす。

&#x20;   したがって

\\[ \forall F\subseteq Y,\quad \mathrm{IsM1}(F) \\]

&#x20;   が成立する。

証明のどの段階においても、\\(M\\) または \\(\operatorname{Bd}\_Z(M)\\) のコンパクト性は仮定していない。

`[標準: 全称量化、場合分けの網羅性]`

\\(\square\\)

## **目標の証明（または反例）**

### **1. 関数空間の探索方向の決着**

`[D-L2]` により、任意の孤立点を持たない非空可算 \\(0\\) 次元可分距離空間 \\(X\\) について、条件 \\((\*)\\) の否定

\\[ \neg(\*)\_X \\]

が証明された。

この否定は特定の選択規則に依存しない。任意の

\\[ \mathcal K^\*(X)=\bigcup_n\mathcal K_n, \qquad (\varphi_n)\_{n\in\mathbb N}, \qquad (\Phi_n)\_{n\in\mathbb N} \\]

を対象とするため、既知の失敗例 `[X-0065]`、`[X-0066]` とは異なる。

`[D-L3]` により、指定された三空間から構成される関数空間について、以下が成立する。

| 定義域 \\(X\\)     | 条件 \\((\*)\_X\\) | \\(C_k(X,\\{0,1\\})\\)  | \\(C_k(X,\mathbb R)\\)  |
| --------------- | ---------------- | ----------------------- | ----------------------- |
| \\(\mathbb Q\\) | 不成立              | 非 \\(M_3\\)、非 \\(M_1\\) | 非 \\(M_3\\)、非 \\(M_1\\) |
| \\(Q_0\\)       | 不成立              | 非 \\(M_3\\)、非 \\(M_1\\) | 非 \\(M_3\\)、非 \\(M_1\\) |
| \\(Q_1\\)       | 不成立              | 非 \\(M_3\\)、非 \\(M_1\\) | 非 \\(M_3\\)、非 \\(M_1\\) |

したがって、ブリーフィングの探索方向 (1) は ZFC 内の証明によって決着した。これらの関数空間は主定理の反例にならない。

証明の核心は、条件 \\((\*)\\) の任意のコンパクト集合値写像から、無限個の互いに素な clopen 集合

\\[ W_0,W_1,W_2,\ldots \\]

と、その和 \\(V\\) に対するコンパクト集合 \\(\Phi(V)\\) を構成し、

\\[ \Phi(V)\cap W_i\ne\emptyset \qquad(\forall i\in\mathbb N) \\]

を強制した点にある。

この構成では、無限和 \\(V\\) の閉性を保証するため、各段階で定義域の点 \\(q_i\\) を残りの構成領域 \\(D\_{i+1}\\) から除外している。したがって、単に無限個の clopen 集合を選ぶだけでは得られない、次の矛盾が成立する。

\\[ \boxed{ \begin{gathered} \Phi(V)\subseteq V=\bigsqcup\_{i\in\mathbb N}W_i,\\\ \Phi(V)\text{ はコンパクト},\\\ \forall i\in\mathbb N,\  \Phi(V)\cap W_i\ne\emptyset. \end{gathered} } \\]

`[L-0149]`(1) の散在的 Polish 空間 \\(X_0\\) は孤立点を持つため、`[D-L2]` の仮定を満たさない。したがって既存の肯定例との矛盾は生じない。

### **2. 積空間および非コンパクト境界閉縮約商の探索方向の決着**

`[D-L4]` および `[D-L7]` により、次の二つの反例非存在定理が得られた。

\\[ \boxed{ \begin{gathered} A:\ M_0,\qquad B:\ \text{第一可算 }M_3\\\ \Longrightarrow\\\ \forall F\subseteq A\times B,\quad \mathrm{IsM1}(F). \end{gathered} } \tag{53} \\]

さらに、

\\[ \boxed{ \begin{gathered} A:\ M_0,\qquad B:\ \text{第一可算 }M_3,\\\ Z=A\times B,\qquad M\subseteq Z:\ \text{非空閉集合}\\\ \Longrightarrow\\\ \forall F\subseteq Z/M,\quad \mathrm{IsM1}(F). \end{gathered} } \tag{54} \\]

(54) は \\(M\\) の境界のコンパクト性に依存しない。

特に、ブリーフィングで指定された

\\[ A_0:= C\_{\mathcal I\_{\mathrm{ctbl}}} (\mathbb P,\\{0,1\\}) \\]

については、ブリーフィング中の `[L-0095]`–`[L-0098]` の確定結果の記載により \\(M_0\\) 性が与えられている。

したがって、任意の第一可算 \\(M_3\\) 空間 \\(B\\) に対し、

\\[ A_0\times B \\]

の任意部分空間、その任意の非空閉集合による縮約商、および当該商の任意部分空間には主定理の反例が存在しない。

蝶ネクタイ空間として指定された特定の \\(B\\) については、ブリーフィングが想定している第一可算 \\(M_3\\) 空間という仮定の下で (54) が適用される。ただし、添付資料には `[L-0015]` の蝶ネクタイ空間の完全な定義および `[L-0162]` の公開主張全文が収録されていないため、当該 \\(B\\) の仮定充足について、その定義まで遡った独立検証は行っていない。

この留保は一般定理 (53)(54) の証明には影響しない。

### **3. 閉縮約商における新たな障害の排除**

本探索では、CP 族を商写像で直接押し出す方法を用いていない。

代わりに、閉縮約商 \\(Y=Z/M\\) において、縮約点 \\(p\_\*\\) 以外の点の CP 開近傍基を保存し、任意の部分空間 \\(F\subseteq Y\\) について

\\[ E\_{\neg\mathrm{CP}}(F) \subseteq\\{p\_\*\\} \\]

を導いた。

その上で `[D-L6]` の

\\[ \boxed{ \mathrm{IsM3}(F) \land |E\_{\neg\mathrm{CP}}(F)|\le1 \Longrightarrow \mathrm{IsM1}(F) } \tag{55} \\]

を適用している。

この方法では、縮約する閉集合の大きさ、コンパクト性、境界のコンパクト性を制御する必要がない。

また、(53)(54) による \\(M_1\\) 空間はそのすべての閉部分空間も \\(M_1\\) である。したがって、これらを始域とする境界コンパクト閉連続全射については、始域の \\(M_1\\) 性、全閉部分空間の \\(M_1\\) 性、および各繊維の境界のコンパクト性を確認できる場合、`[L-0161]`(3a) により像空間も \\(M_1\\) となる。

始域が空の場合は全射性により像も空であり、始域または像が1点空間の場合も反例は生じない。

以上から、今回の積空間候補については、境界非コンパクトな閉縮約商まで含めた直接的な反例探索を終了できる。

ただし、複数の非単元繊維を持つ一般の境界非コンパクト閉連続全射までは排除していない。

### **4. SPEC 主命題に対する到達点**

本草稿で証明したのは、指定された反例候補領域の非存在と、その排除に必要な局所構造である。

したがって、現時点で証明できたのは

\\[ \forall X\in\mathscr C,\quad \neg\left( \mathrm{IsM3}(X)\land\neg\mathrm{IsM1}(X) \right) \\]

という限定された非存在命題である。

ここで \\(\mathscr C\\) は、本草稿で排除した関数空間、積空間、その部分空間および閉縮約商のクラスを表す。

全位相空間を量化する SPEC の主命題 \\(P\\) は証明されていない。また、\\(\neg P\\) を満たす具体的空間も得られていない。

## **行き詰まった箇所（あれば）**

### **1. 一般の非遺伝的&#x20;**\\(M_1\\)**&#x20;空間からの反例構成**

今回の証明により、

\\[ M_0\times\text{第一可算 }M_3 \\]

型空間およびその閉縮約商は、非遺伝的 \\(M_1\\) 空間を探索する候補から除外された。

しかし、一般の \\(M_1\\) 空間 \\(Z\\) においては、

\\[ \forall F\subseteq Z\ \forall x\in F,\quad x\text{ は }F\text{ において CP 開近傍基を持つ} \tag{56} \\]

を示せていない。

D-L4 の証明で本質的に使用したのは、一方の因子における CP clopen 族である。

一般の CP 開集合族 \\(\mathcal U\\) に対しては、

\\[ \bigcup\_{U\in\mathcal U'}U \\]

が閉集合であるとは限らない。保証されるのは

\\[ \bigcup\_{U\in\mathcal U'}\overline U \\]

の閉性である。

この相違のため、部分空間 \\(F\\) に対する

\\[ \overline{U\cap F}^{\\,F} \subseteq \overline U^{\\,Z}\cap F \\]

の包含を逆向きにできない。これが D-L4 の方法を一般の \\(M_1\\) 空間へ適用する際の具体的な障害である。

### **2.&#x20;**`[L-0108]`**&#x20;型の疎閉部分空間に残る障害**

次の条件を満たす具体的な組 \\((Z,F)\\) は得られていない。

- \\(Z\\) は \\(M_1\\) 空間である。
- \\(F\subseteq Z\\) は非空疎閉集合である。
- \\(Z\setminus F\\) のすべての点は \\(Z\\) の孤立点である。
- \\(F\\) は非 \\(M_1\\) 空間である。

\\(Z=\emptyset\\)、\\(F=\emptyset\\)、または \\(F\\) が1点空間である場合は、最後の条件を満たせない。

非退化の場合において、\\(Z\\) が \\(M_1\\) 空間であるため、その開基は準基でもあり、\\(Z\\) は \\(M_2\\) 空間である。また \\(F\\) は閉集合であり、補空間の全点が孤立点である。

したがって `[L-0126]` の全仮定を満たす。

同補題を適用すると、反例構成に必要な境界保存の破壊条件は次のように明示できる。

任意の \\(\sigma\\)-CP 開基

\\[ \mathcal C=\bigcup\_{n\in\mathbb N}\mathcal C_n \\]

で \\(Z\\) の開基となるものについて、

\\[ \exists C\in\mathcal C,\quad \left( \overline C^{\\,Z}\cap F \right) \setminus \overline{C\cap F}^{\\,F} \ne\emptyset. \tag{57} \\]

必要なのは、特定の自然な開基で (57) が成立することではなく、**すべての&#x20;**\\(\sigma\\)**-CP 開基について (57) が成立すること**である。

今回の探索では、この全称条件を保証する具体的な \\(Z,F\\) を構成できなかった。

### **3. 非 CP 点を複数持つ閉連続像への移行**

D-L6 により、任意の主定理の反例 \\(X\\) は

\\[ |E\_{\neg\mathrm{CP}}(X)|\ge2 \tag{58} \\]

を満たさなければならない。

この条件は `[L-0157]`(2b) の非 CP 点の存在条件と合わせて使用できる。

一方、D-L6 の証明において

\\[ E\_{\neg\mathrm{CP}}(X)=\\{p\\} \\]

が成立していたことは本質的である。この条件により、単元集合 \\(M=\\{p\\}\\) に対して

\\[ \overline{E\_{\neg\mathrm{CP}}(X)\setminus M}^{\\,X} \cap M=\emptyset \\]

が直ちに成立した。

一般の非 CP 点集合では、この閉離条件は自動的には成立しない。

特に、複数の非単元繊維を持つ閉連続全射

\\[ f:Z\longrightarrow Y \\]

において、複数の縮約点やそれらの蓄積点に非 CP 点が現れる場合、D-L7 の一点への局在化を適用できない。

今回示せなかった主張は、次である。

> \\(Z\\) の任意の部分空間が \\(M_1\\) 空間であり、さらにその全点が各部分空間において CP 開近傍基を持つとする。任意の閉連続全射 \\(f:Z\to Y\\) について、\\(Y\\) が \\(M_3\\) 空間ならば \\(Y\\) は \\(M_1\\) 空間である。

ここでは繊維および繊維の境界のコンパクト性を仮定しない。

この主張について、今回の一点縮約の場合の証明を一般の閉連続全射へ拡張できていない。また、その否定を満たす具体例も得られていない。

## **探索の記録（短く）**

| 検討した方法                       | 判定  | 理由                                  |
| ---------------------------- | --- | ----------------------------------- |
| 特定の最小添字選択規則                  | 不採用 | `[X-0065]` で破綻済み                    |
| 特定の最短円筒選択規則                  | 不採用 | `[X-0066]` で破綻済み                    |
| コンパクト集合族の可算下方閉被覆への変換         | 成功  | 局所単一層への集中を保証できる                     |
| 任意のコンパクト値選択に対する再帰的 clopen 構成 | 成功  | 非交差条件と無限和の閉性を同時に保証できる               |
| 積の CP 基の単純な部分空間への制限          | 不採用 | 一般には境界保存が保証されない                     |
| CP clopen 近傍基と第一可算近傍基の組合せ    | 成功  | 部分空間内の閉包保存を直接証明できる                  |
| CP 族の閉縮約商への直接押出し             | 不採用 | 非コンパクト繊維に対する被覆・閉包保存に障害がある           |
| 縮約点以外の CP 性保存と単元特異点の処理       | 成功  | 境界コンパクト性を仮定せず閉縮約商の \\(M_1\\) 性を得られる |
| 一般の複数非単元繊維を持つ閉連続像            | 未達成 | 非 CP 点集合を一点に局在化できない                 |

計算実験は実施していない。今回の結果は、有限近似や数値的な探索結果ではなく、すべて無限集合を対象とした ZFC 内の証明である。そのため計算スクリプトは存在しない。

## **形式化メモ**

### **D-L1：可算下方閉被覆の局所集中原理**

必要になる概念は以下である。

- `MetricSpace`
- `IsCompact`
- `IsOpen`
- `Set.Nonempty`
- `Metric.ball`
- 自然数添字の集合族
- 集合の包含に関する下方閉性
- 可算選択およびコンパクト集合の有限和

中心となる形式化対象は、

\\[ K_n\subseteq B_d(x,2^{-n}) \\]

を満たすコンパクト集合列に対する

\\[ \operatorname{IsCompact} \left( \\{x\\}\cup\bigcup_nK_n \right) \\]

の証明である。

開被覆のうち \\(x\\) を含む一つの開集合が十分後方のすべての \\(K_n\\) を被覆し、残る有限個をコンパクト性で処理する方法が直接的である。

距離の実数値、\\(2^{-n}\\) の型、十分大きい自然数 \\(N\\) の存在を明示する必要がある。

### **D-L2：条件&#x20;**\\((\*)\\)**&#x20;の否定**

D-L2 が今回の形式化における主要対象である。

`R_n(K,L)` および下方閉集合族 \\(\mathcal A_n\\) は、コンパクト集合を subtype として扱うよりも、集合と `IsCompact`、`Set.Nonempty` の述語によって定義する方が、部分空間間の型変換を減らせる可能性がある。

再帰構成の状態には、少なくとも次を保持する必要がある。

\\[ \begin{gathered} D_i,\quad (W_j)\_{j\<i},\quad (L_j)\_{j\<i},\\\ H_i=\bigcup\_{j\<i}W_j,\quad P_i=\bigcup\_{j\<i}L_j,\\\ \forall K\in\mathcal K^\*(D_i)\ \exists L\in\mathcal K^\*(X),\ R(K,L)\land L\cap H_i=\emptyset. \end{gathered} \\]

有限列または有限添字集合を用いて再帰状態を管理し、ZFC の選択公理に対応する `Classical.choose` により次段階を構成する方法が考えられる。

形式化上、独立した補助定理とする価値があるのは次の三箇所である。

1. 下方閉なコンパクト集合族に対する局所集中原理。
2. 減少する clopen 集合列 \\(D_i\\) と各点の段階的除外から、対応する無限和 \\(\bigcup_iW_i\\) が閉集合になること。
3. 互いに素な開集合列の和に含まれるコンパクト集合が、その有限個の元によって被覆されること。

最後の矛盾では、コンパクト集合 \\(\Phi(V)\\) の有限部分被覆の添字集合を取得し、その外側の自然数 \\(j\\) を選べばよい。

### **D-L3：具体的関数空間への適用**

`[L-0141]` と `[L-0147]` が形式化されれば、D-L2 の結論を用いた D-L3 は主として論理的な接続になる。

特に `[L-0141]` の同値性を利用している箇所では、

\\[ \mathrm{IsM3}(C_k(X,T)) \Longrightarrow (\*)\_X \\]

の方向を明示的に取り出し、その対偶を適用する。

関数空間の位相と値域の離散位相が台帳の定義と一致していることの確認が必要である。

### **D-L4：積空間および任意部分空間**

必要になる概念は `IsClopen`、`IsTopologicalBasis`、`FirstCountableTopology`、積位相、部分空間位相、閉包公式である。

局所 CP clopen 基の構成では、

\\[ D_n(p) = A\setminus \bigcup\_{k\le n} \bigcup\_{\substack{C\in\mathcal C_k\\\p\notin C}}C \\]

を定義し、以下を順に形式化する。

\\[ \begin{aligned} &\operatorname{IsClopen}(D_n(p)),\\\ &p\in D_n(p),\\\ &D\_{n+1}(p)\subseteq D_n(p),\\\ &\bigcap_nD_n(p)=\\{p\\}. \end{aligned} \\]

その後、\\(\mathcal U(p)\\) の CP 性を直接示す。

任意部分空間 \\(F\subseteq A\times B\\) の局所 CP 性については、CP 性の一般的な遺伝補題を仮定してはならない。D-L4 の場合1、2の証明を部分空間の閉包に対して直接実装する必要がある。

### **D-L5：閉縮約商**

必要になる概念は以下である。

- `Setoid`
- `Quotient`
- `QuotientMap`
- `IsClosedMap`
- `Continuous`
- `Function.Surjective`
- `Homeomorph`
- 商位相における飽和集合

非空閉集合 \\(M\\) を同一視する同値関係は、

\\[ z\sim z' \iff z=z'\ \lor\ (z\in M\land z'\in M) \\]

によって定義できる。

層化写像に関しては、先に任意の層化写像を単調増大な層化写像へ変換する。

続いて (35) の \\(H(W)\\) を定義し、

\\[ M\subseteq H(W) \subseteq\overline{H(W)} \subseteq W \\]

および \\(W\\) に関する単調性を確定する。

商写像の像が開集合になる箇所では、単なる開写像性を仮定するのではなく、対象集合が開飽和集合であることから証明する。

### **D-L6：単元特異点の処理**

形式化に必要な非標準的な依存関係は、

\\[ \texttt{L-0157} \quad\longrightarrow\quad \texttt{L-0155} \quad\longrightarrow\quad \texttt{L-0165} \\]

である。

\\(M_2\\) 準基の各 CP 層から閉包を取った族が CP になることは、独立した一般補題として実装できる。

その後、

\\[ E\_{\neg\mathrm{CP}}(X)=\\{p\\} \\]

によって、

\\[ \overline{E\_{\neg\mathrm{CP}}(X)\setminus\\{p\\}} \cap\\{p\\}=\emptyset \\]

を集合演算として簡約する。

単元集合の疎閉性については、閉性を \\(T_1\\) 性から得て、内部が空であることを \\(p\\) の非孤立性から得る必要がある。

### **D-L7：閉縮約商の任意部分空間**

D-L7 の形式化は、D-L4、D-L5、D-L6 が確定すれば、その接続が主体になる。

特に次の局所的主張が有用である。

\\[ \begin{gathered} F:\ T_3\text{ 空間},\qquad G\subseteq F:\ \text{開集合},\qquad x\in G,\\\ x\text{ が }G\text{ において CP 開近傍基を持つ}\\\ \Longrightarrow x\text{ が }F\text{ において CP 開近傍基を持つ}. \end{gathered} \\]

この主張は、正則性により

\\[ x\in W\subseteq\overline W^{\\,F}\subseteq G \\]

を取り、元の近傍基を \\(W\\) 内に制限することで証明できる。

形式化の優先順位は、反例探索方向 (1) を外部文献なしで決着させる D-L1–D-L3 を最優先とする。次いで D-L4、D-L5 を形式化し、D-L6、D-L7 は依存する台帳補題の形式化状況を確認した上で接続する。

本草稿では Lean コードの生成・実行およびカーネル検証は行っていない。形式トラックの検証済み件数への加算は行わない。
