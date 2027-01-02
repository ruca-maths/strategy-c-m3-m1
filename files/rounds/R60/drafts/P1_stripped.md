# 草稿 R60-P1

## 結果の分類

完全な証明（標的 T-A を**否定**で決める。$E=C_k(\mathbb N^{\mathbb N},\mathbb R)$ は $\sigma$-FCP な準基を持たない）。

主定理（SPEC の主張）を決めるものではない。

## 目標（明示形）と SPEC との関係

**記号。** $\mathbb N=\{0,1,2,\dots\}$、$\mathbb P:=\mathbb N^{\mathbb N}$（離散空間の可算直積）、$E:=C_k(\mathbb P,\mathbb R)$（コンパクト開位相）。$f\in E$、コンパクト $K\subseteq\mathbb P$、$\varepsilon>0$ に対し $B(f;K,\varepsilon):=\{g\in E:\forall x\in K,\ |g(x)-f(x)|<\varepsilon\}$ とする。これらは $f$ の基本近傍系をなす `[L-0047]`。$\mathbf 0$ は零関数。族 $\mathcal A$ に対し $\mathcal A^*:=\bigcup\mathcal A$。

**FCP**（Ohta 1989, Def. 2.1）：空間 $X$ の部分集合の族 $\mathcal A$ が点 $x$ で FCP とは、任意の $\mathcal A'\subseteq\mathcal A$ に対し、$x$ の近傍 $U$ と有限部分族 $\mathcal B\subseteq\mathcal A'$ で $(\mathcal A')^*\cap U\subseteq\operatorname{cl}_X(\mathcal B^*)$ となるものがあること。全ての点で FCP のとき、$X$ で FCP という。$\sigma$-FCP は、$X$ で FCP な族の可算和であること。

> **定理 D-T。** $E$ の部分集合の族の列 $(\mathcal Q_n)_{n\in\mathbb N}$ が次の (N) を満たすならば、ある $n$ とある $f\in E$ が存在して、$\mathcal Q_n$ は $f$ で FCP でない。
> (N) 任意の空でないコンパクト集合 $K\subseteq\mathbb P$ に対し、$Q\in\bigcup_n\mathcal Q_n$ で $\mathbf 0\in\operatorname{int}_EQ\subseteq Q\subseteq B(\mathbf 0;K,1)$ となるものがある。

> **系 D-C1（T-A の否定）。** $E$ は $\sigma$-FCP な準基を持たない。

準基は $x=\mathbf 0$、$U=B(\mathbf 0;K,1)$ への適用で (N) を満たすので、D-T は T-A の否定より強い（$\mathbf 0$ での条件しか使わない）。SPEC との関係：T-A は主定理とは別の主張で、D-T は主定理を肯定も否定もしない。

## 概略（5〜10行）

1. $\sigma$-FCP な準基があれば、各 $b\in\mathbb N^{\mathbb N}$ に $\mathbf 0$ の近傍 $Q_b\subseteq B(\mathbf 0;K_b,1)$ を選ぶ。「$\le^*$-有界」の $\sigma$-イデアルに属さない $Y\subseteq\mathbb N^{\mathbb N}$ の上で、$Q_b$ は 1 つの FCP 族 $\mathcal Q_n$ に入る。
2. 有限集合 $C\subseteq Y$ に対し $O_C:=\operatorname{int}\operatorname{cl}\bigcup_{b\in C}Q_b$ とおく。有限集合の増大列 $C_0\subseteq C_1\subseteq\cdots$ と、一様収束列 $q_i\to f$ で $q_i\in O_{C_{i+1}}\setminus O_{C_i}$ となるものを作る。これは $f$ での FCP に反する（D-L3）。
3. 構成の各段階では、clopen 集合 $R$ の上で $q\equiv v$ とし、変更は $R$ の中で値 $[v,\mu]$ に限る。「$q$ は多くの $b$ の組を足すと $O$ に入る」(S1) と、「$R$ の中で値が $\mu$ に達する変更は、達した場所を見ている $b$ をほとんど何個足しても $O$ に入らない」(S2) を保つ。
4. 区間 $[v,\mu]$ は、(S1)(S2) を保ったまま半分にできる（D-L5、二分法）。これで一様収束が出る。
5. $b$ の組を $C$ に加える段階（D-L6）では、加える $b$ は見ているが、残る多くの $b$ の組には見えない円筒 $[s]$ で、値を $\mu$ に上げる。$\mathbb P$ がどこでも局所コンパクトでないことと、非有界性を使う。
6. $O_C$ を有限和の $\operatorname{int}\operatorname{cl}$ で定めるので、「入る」と「入らない」が正確に互いの否定になる。

## 補題と証明

### 共通の記号

- $\mathbb N^{<\mathbb N}$ は有限列の全体、$|s|$ は長さ、$[s]:=\{x\in\mathbb P:x|_{|s|}=s\}$、$s^\frown j$ は連結、$0^\omega$ は値 0 の無限列。$[s]$ は clopen で、$\{[s]\}$ は $\mathbb P$ の可算開基である `[L-0039]`。
- $b\in\mathbb N^{\mathbb N}$ に対し $K_b:=\prod_i\{0,\dots,b(i)\}$、$T_b:=\{s\in\mathbb N^{<\mathbb N}:\forall i<|s|,\ s(i)\le b(i)\}$（$b$ は非減少とは限らない）。$K_b$ は空でないコンパクト集合で、任意のコンパクト集合はある $K_b$ に含まれる `[L-0039]`。$b\le b'$（各点）なら $K_b\subseteq K_{b'}$。$s\in T_b$ なら $s^\frown0^\omega\in K_b\cap[s]$。
- $\mathcal I$ は、$Z\subseteq\mathbb N^{\mathbb N}$ で、ある $h\in\mathbb N^{\mathbb N}$ が存在して、全ての $b\in Z$ について有限個を除く全ての $i$ で $b(i)\le h(i)$ となるものの全体とする。
- $D\subseteq\mathbb N^{\mathbb N}$ と述語 $\varphi$ に対し、
 $\exists^+b\in D\,\varphi(b)$ は $\{b\in D:\varphi(b)\}\notin\mathcal I$ を、
 $\forall^{\rm a}b\in D\,\varphi(b)$ は $\{b\in D:\neg\varphi(b)\}\in\mathcal I$ を意味する。
 $k\ge1$、$D_1,\dots,D_k\subseteq\mathbb N^{\mathbb N}$ に対し、$\exists^+\vec b\in\prod_jD_j\,\Phi(\vec b)$ は $\exists^+b_1\in D_1\cdots\exists^+b_k\in D_k\,\Phi(b_1,\dots,b_k)$ の略記とする。$\forall^{\rm a}\vec b$ も同様に、$b_1$ を最も外側とする反復である。$k=0$ のときは、どちらも $\Phi(\text{空組})$ そのものとする。
- 組 $\vec b=(b_1,\dots,b_k)$ を、集合 $\{b_1,\dots,b_k\}$ とも書く（$C\cup\vec b$ など）。

### D-L1（量化子の規則）

- 主張: $\mathcal I$ は $\mathbb N^{\mathbb N}$ 上の $\sigma$-イデアル（部分集合と可算和で閉じる）で、$\mathbb N^{\mathbb N}\notin\mathcal I$。さらに $k\ge0$、$D_j,D_j'\subseteq\mathbb N^{\mathbb N}$（$1\le j\le k$）、$(\mathbb N^{\mathbb N})^k$ 上の述語 $\Phi,\Psi,\Phi_n$（$n$ は可算集合 $N$ を動く）について、次が成り立つ。
 - (i) $\neg\exists^+\vec b\in\prod D_j\,\Phi\iff\forall^{\rm a}\vec b\in\prod D_j\,\neg\Phi$。
 - (ii) $D_j\subseteq D'_j$ で、$\prod D_j$ の上で $\Phi\Rightarrow\Psi$ なら、$\exists^+\vec b\in\prod D_j\,\Phi\Rightarrow\exists^+\vec b\in\prod D_j'\,\Psi$、かつ $\forall^{\rm a}\vec b\in\prod D'_j\,\Phi\Rightarrow\forall^{\rm a}\vec b\in\prod D_j\,\Psi$。
 - (iii) $\exists^+\vec b\in\prod D_j\,\exists n\in N\,\Phi_n\Rightarrow\exists n\in N\,\exists^+\vec b\in\prod D_j\,\Phi_n$。また $(\forall n\in N\,\forall^{\rm a}\vec b\in\prod D_j\,\Phi_n)\Rightarrow\forall^{\rm a}\vec b\in\prod D_j\,\forall n\in N\,\Phi_n$。
 - (iv) $\exists^+\vec b\in\prod D_j\,\Phi$ かつ $\forall^{\rm a}\vec b\in\prod D_j\,\Psi$ なら、$\exists^+\vec b\in\prod D_j\,(\Phi\wedge\Psi)$。
 - (v) $\exists^+\vec b\in\prod D_j\,\Phi$ なら、$\Phi(\vec b)$ となる $\vec b\in\prod D_j$ が存在する。
- 依存: なし
- 証明:
 1. 部分集合で閉じることは定義から。$Z_n\in\mathcal I$ の証人を $h_n$ とし、$h(i):=\max_{n\le i}h_n(i)$ とおく。$b\in Z_n$ なら、$i\ge n$ かつ有限個を除いて $b(i)\le h_n(i)\le h(i)$。よって $\bigcup_nZ_n\in\mathcal I$。任意の $h$ に対し $b:=h+1$ は全ての $i$ で $b(i)>h(i)$ なので、$\mathbb N^{\mathbb N}\notin\mathcal I$。
 2. $k=0$ では (i)〜(v) は自明な命題論理である。$k=1$ の (i) は定義、(ii) は $\mathcal I$ が部分集合で閉じることから出る。(iii) の前半は $\{b\in D:\exists n\,\Phi_n\}=\bigcup_n\{b\in D:\Phi_n\}$ と $\sigma$-イデアル性による。後半は前半と (i) による（対偶）。(iv) は、$\{b\in D:\Phi\}\subseteq\{b\in D:\Phi\wedge\Psi\}\cup\{b\in D:\neg\Psi\}$ で、左辺が $\mathcal I$ に属さず、右辺の第 2 項が属すことによる。(v) は $\emptyset\in\mathcal I$ による。
 3. $k\ge2$ は、内側の $b_2,\dots,b_k$ についての $k-1$ の場合を各 $b_1$ に適用し、次に外側の $b_1$ に $k=1$ の場合を適用する帰納法による。例えば (iii) の前半は、$\exists^+b_1\,\exists^+(b_2,\dots)\,\exists n\,\Phi_n\Rightarrow\exists^+b_1\,\exists n\,\exists^+(b_2,\dots)\,\Phi_n\Rightarrow\exists n\,\exists^+b_1\,\exists^+(b_2,\dots)\,\Phi_n$。(iv) は、述語 $\Phi'(b_1):=\exists^+(b_2,\dots)\Phi$ と $\Psi'(b_1):=\forall^{\rm a}(b_2,\dots)\Psi$ に $k=1$ の場合を使い、$\Phi'\wedge\Psi'$ に帰納法の仮定を使う。(i)(ii)(v) も同じ 2 段階である。∎

### D-L2（非有界な座標）

- 主張: $k\ge1$、$D_1,\dots,D_k\subseteq\mathbb N^{\mathbb N}$、$l_1,\dots,l_k\in\mathbb N$ とし、$\exists^+\vec b\in\prod D_j\,\Phi(\vec b)$ とする。このとき $m_1,\dots,m_k\in\mathbb N$ で、$m_j\ge l_j$ かつ、全ての $\kappa\in\mathbb N$ について $\exists^+\vec b\in\prod_jD_j^{\kappa}\,\Phi(\vec b)$ となるものがある。ただし $D_j^{\kappa}:=\{b\in D_j:b(m_j)>\kappa\}$。
- 依存: [D-L1]
- 証明:
 1. $k=1$。$Z:=\{b\in D_1:\Phi(b)\}\notin\mathcal I$。結論が偽なら、各 $m\ge l_1$ に対し $\kappa_m$ で $Z_m:=\{b\in Z:b(m)>\kappa_m\}\in\mathcal I$ となるものがある。$Z\setminus\bigcup_{m\ge l_1}Z_m$ の元 $b$ は、全ての $m\ge l_1$ で $b(m)\le\kappa_m$ を満たすので、この差集合は $\mathcal I$ に属す。[D-L1] より $Z\in\mathcal I$ となり矛盾する。
 2. $k\ge2$。$Z:=\{b_1\in D_1:\exists^+(b_2,\dots,b_k)\in\prod_{j\ge2}D_j\,\Phi\}\notin\mathcal I$。各 $b_1\in Z$ に帰納法の仮定を使い、$(m_2,\dots,m_k)$ を得る。その候補は可算個なので、[D-L1](iii) より、ある $(m_2,\dots,m_k)$ が $\mathcal I$ に属さない $Z'\subseteq Z$ の全ての元に共通に使える。
 3. $Z'$ に 1 を適用して $m_1\ge l_1$ をとる。各 $\kappa$ で $\{b_1\in Z':b_1(m_1)>\kappa\}\notin\mathcal I$ で、その各元 $b_1$ について $\exists^+(b_2,\dots,b_k)\in\prod_{j\ge2}D_j^\kappa\,\Phi$ である。これが結論である。∎

### D-L3（FCP と収束列）

- 主張: $X$ を位相空間、$(Q_b)_{b\in Y}$ を $X$ の部分集合の族とし、有限集合 $C\subseteq Y$ に対し $O_C:=\operatorname{int}_X\operatorname{cl}_X\bigcup_{b\in C}Q_b$（$O_\emptyset=\emptyset$）とおく。$Y$ の有限部分集合の列 $C_0\subseteq C_1\subseteq\cdots$、$X$ の点列 $(q_i)$、$f\in X$ が、$q_i\to f$ と、全ての $i$ で $q_i\in O_{C_{i+1}}\setminus O_{C_i}$ を満たすとする。このとき、集合族 $\{Q_b:b\in Y\}$ は $f$ で FCP でない。
- 依存: なし
- 証明:
 1. FCP と仮定し、$\mathcal A':=\{Q_b:b\in\bigcup_iC_i\}$ に適用する。$f$ の近傍 $U$（内部に替えて開としてよい。$U$ を小さくしても条件は保たれる）と有限な $\mathcal B\subseteq\mathcal A'$ で $(\mathcal A')^*\cap U\subseteq\operatorname{cl}\mathcal B^*$ となるものがある。
 2. $\mathcal B$ の各元に、それを表す添字を 1 つ選ぶ。$C_i$ は増大列なので、ある $N$ で $\mathcal B\subseteq\{Q_b:b\in C_N\}$。
 3. $U$ は開なので $\operatorname{cl}((\mathcal A')^*)\cap U\subseteq\operatorname{cl}((\mathcal A')^*\cap U)\subseteq\operatorname{cl}\mathcal B^*$。
 4. $i\ge N$ を $q_i\in U$ となるようにとる。$G:=U\cap O_{C_{i+1}}$ は $q_i$ を含む開集合で、3 より $G\subseteq U\cap\operatorname{cl}((\mathcal A')^*)\subseteq\operatorname{cl}\mathcal B^*\subseteq\operatorname{cl}\bigcup_{b\in C_i}Q_b$。
 5. よって $q_i\in O_{C_i}$ となり、仮定に矛盾する。∎

### 設定（D-L4〜D-L6 で共通）

次を固定する。

- $Y\subseteq\mathbb N^{\mathbb N}$、$Y\notin\mathcal I$。各 $b\in Y$ に $Q_b\subseteq E$ があり、$\mathbf 0\in\operatorname{int}_EQ_b$、$Q_b\subseteq B(\mathbf 0;K_b,1)$。
- 有限な $C\subseteq Y$ に対し $O_C:=\operatorname{int}_E\operatorname{cl}_E\bigcup_{b\in C}Q_b$。$O_C$ は開で、$C\subseteq C'$ なら $O_C\subseteq O_{C'}$、$O_\emptyset=\emptyset$。
- $\mathcal R$ は、$\{[s]:s\in\mathbb N^{<\mathbb N}\}$ が生成する $\mathbb P$ の集合代数。可算で、全ての元は clopen。
- $S$ は、有限個の値だけをとり、その値が全て二進有理数（$a/2^n$、$a\in\mathbb Z$、$n\in\mathbb N$）で、全ての値の逆像が $\mathcal R$ に属す関数 $\mathbb P\to\mathbb R$ の全体。$S$ は可算で $S\subseteq E$。
- $R\in\mathcal R$ に対し $D(R):=\{b\in Y:K_b\cap R\neq\emptyset\}$。$R\subseteq R'$ なら $D(R)\subseteq D(R')$。
- $q\in S$、$R\in\mathcal R$、二進有理数 $v<\mu$ に対し、
$$\operatorname{Ext}(q,R,v,\mu):=\{q'\in S:\ q'=q\text{ on }\mathbb P\setminus R,\ \ v\le q'\le\mu\text{ on }R\}.$$

**状態**とは、組 $(C,q,R,v,\mu)$ で、$C\subseteq Y$ は有限、$q\in S$、$R\in\mathcal R$、$v<\mu$ は二進有理数、$R$ 上 $q\equiv v$ で、次を満たすものをいう。

- (S1) ある $k\ge1$ で、$\exists^+\vec b\in D(R)^k:\ q\in O_{C\cup\vec b}$。
- (S2) 全ての $q'\in\operatorname{Ext}(q,R,v,\mu)$ と全ての $k\ge0$ で、$\forall^{\rm a}\vec b\in D(R\cap\{q'=\mu\})^k:\ q'\notin O_{C\cup\vec b}$。

ここで $\{q'=\mu\}:=\{x\in\mathbb P:q'(x)=\mu\}\in\mathcal R$。(S2) の $k=0$ は「全ての $q'\in\operatorname{Ext}(q,R,v,\mu)$ で $q'\notin O_C$」という意味である。$q\in\operatorname{Ext}(q,R,v,\mu)$ なので、とくに $q\notin O_C$。

### D-L4（初期状態）

- 主張: $(\emptyset,\mathbf 0,\mathbb P,0,1)$ は状態である。
- 依存: [L-0047]
- 証明:
 1. $D(\mathbb P)=Y\notin\mathcal I$ で、全ての $b\in Y$ で $\mathbf 0\in\operatorname{int}Q_b\subseteq O_{\{b\}}$。よって (S1) が $k=1$ で成り立つ。
 2. (S2)。$k=0$ は $O_\emptyset=\emptyset$ による。$k\ge1$ とし、$q'\in\operatorname{Ext}(\mathbf 0,\mathbb P,0,1)$、$b_1,\dots,b_k\in D(\{q'=1\})$ を任意にとる（例外なしに示す）。$y_j\in K_{b_j}$ で $q'(y_j)=1$ となるものをとる。
 3. 点での値は $E$ 上連続なので、$\operatorname{cl}Q_{b_j}\subseteq\{g:\forall x\in K_{b_j},\ |g(x)|\le1\}$。$\delta>0$ に対し $q'+\delta$ は $y_j$ で値 $1+\delta>1$ をとるので、$q'+\delta\notin\bigcup_j\operatorname{cl}Q_{b_j}=\operatorname{cl}\bigcup_jQ_{b_j}$。
 4. $\delta\to0$ で $q'+\delta\to q'$（一様、ゆえに $E$ で）なので、$q'\notin O_{\{b_1,\dots,b_k\}}$。∎

### D-L5（二分）

- 主張: $(C,q,R,v,\mu)$ を状態とし、$m:=(v+\mu)/2$ とおく。次の少なくとも一方が成り立つ。
 - (A) $(C,q,R,v,m)$ は状態である。
 - (B) ある $q'\in\operatorname{Ext}(q,R,v,m)$ が存在し、$R':=R\cap\{q'=m\}$ とおくと $(C,q',R',m,\mu)$ は状態である。
- 依存: [D-L1]
- 証明:
 1. $(C,q,R,v,m)$ について (S2) が成り立つなら、(S1) は $v$ の側の条件だけで $\mu$ によらないので、(A) が成り立つ。
 2. (S2) が成り立たないとする。[D-L1](i) より、$q'\in\operatorname{Ext}(q,R,v,m)$ と $k\ge0$ で、$\exists^+\vec b\in D(R\cap\{q'=m\})^k:\ q'\in O_{C\cup\vec b}$ となるものがある。$\operatorname{Ext}(q,R,v,m)\subseteq\operatorname{Ext}(q,R,v,\mu)$ と元の (S2)（$k=0$）より $q'\notin O_C$ なので、$k\ge1$ である。
 3. $R'=R\cap\{q'=m\}\in\mathcal R$ の上で $q'\equiv m$ で、2 は $(C,q',R',m,\mu)$ についての (S1) そのものである。
 4. $(C,q',R',m,\mu)$ についての (S2)。$q''\in\operatorname{Ext}(q',R',m,\mu)$ とする。$\mathbb P\setminus R$ 上では $q''=q'=q$、$R\setminus R'$ 上では $q''=q'\in[v,m]$、$R'$ 上では $q''\in[m,\mu]$。よって $q''\in\operatorname{Ext}(q,R,v,\mu)$。$D(R'\cap\{q''=\mu\})\subseteq D(R\cap\{q''=\mu\})$ なので、元の (S2) と [D-L1](ii) から従う。∎

### D-L6（添字の追加）

- 主張: $(C,q,R,v,\mu)$ を状態とする。このとき、有限集合 $C_+$（$C\subseteq C_+\subseteq Y$）、$q_+\in\operatorname{Ext}(q,R,v,\mu)$、$R_+\in\mathcal R$（$R_+\subseteq R$）が存在して、$(C_+,q_+,R_+,v,\mu)$ は状態で、$q\in O_{C_+}$。
- 依存: [D-L1]、[D-L2]、[L-0039]、[L-0047]
- 証明:
 1. （見える節の固定）(S1) の $k\ge1$ をとり、$\Phi(\vec b)$ を「$q\in O_{C\cup\vec b}$」とする。$b\in D(R)$ なら、$x\in K_b\cap R$ をとり、$R$ が開なので $[x|_n]\subseteq R$ となる $n$ をとると、$t:=x|_n$ は $[t]\subseteq R$、$t\in T_b$ を満たす。有限列の $k$ 個の組は可算個なので、[D-L1](iii)(ii) より、$t_1,\dots,t_k$ で、$[t_j]\subseteq R$ かつ、$D_j:=\{b\in Y:t_j\in T_b\}$ について
 $$\exists^+\vec b\in\textstyle\prod_jD_j:\ \Phi(\vec b)\qquad(1)$$
 となるものがある。
 2. （コンパクトな証人）$\Phi(\vec b)$ を満たす各 $\vec b\in\prod_jD_j$ に対し、$h_{\vec b}\in\mathbb N^{\mathbb N}$ を、全ての $j$ で $h_{\vec b}\ge b_j$（各点）、かつ「$g\in E$ が $K_{h_{\vec b}}$ 上で $q$ に等しければ $g\in O_{C\cup\vec b}$」となるように選ぶ。$O_{C\cup\vec b}$ は $q$ を含む開集合なので、ある $B(q;K,\varepsilon)$ を含む。$K\subseteq K_h$ となる $h$ をとり、$b_1,\dots,b_k$ との各点の最大値に替えればよい。
 3. （座標）(1) と [D-L2]（$l_j:=|t_j|$）より、$m_j\ge|t_j|$（$1\le j\le k$）で、全ての $\kappa\in\mathbb N$ について
 $$\exists^+\vec b\in\textstyle\prod_jD_j^\kappa:\ \Phi(\vec b),\qquad D_j^\kappa:=\{b\in D_j:b(m_j)>\kappa\}\qquad(2)$$
 となるものがある。
 4. （$\kappa$ の固定）(1) と [D-L1](iii) より、ある $\kappa\in\mathbb N$ で
 $$\exists^+\vec b\in\textstyle\prod_jD_j:\ \Phi(\vec b)\wedge\forall j\le k,\ h_{\vec b}(m_j)\le\kappa.\qquad(3)$$
 以後この $\kappa$ を使う。
 5. （上げる場所）$s_j:=t_j{}^\frown0^{m_j-|t_j|}{}^\frown(\kappa+1)$ とおく。$|s_j|=m_j+1$、$[s_j]\subseteq[t_j]\subseteq R$。$\Sigma:=\bigcup_{j\le k}[s_j]\in\mathcal R$、$R_+:=R\setminus\Sigma\in\mathcal R$ とし、$q_+$ を $\Sigma$ 上で $\mu$、$\mathbb P\setminus\Sigma$ 上で $q$ と定める。$q_+\in\operatorname{Ext}(q,R,v,\mu)$ で、$R_+$ 上 $q_+\equiv v$ である。
 6. （(3) の組には $\Sigma$ が見えない）$\vec b$ が (3) の条件を満たすとする。$x\in[s_j]$ なら $x(m_j)=\kappa+1>h_{\vec b}(m_j)$ なので、$K_{h_{\vec b}}\cap\Sigma=\emptyset$。よって $K_{h_{\vec b}}$ 上 $q_+=q$ で、2 より $q_+\in O_{C\cup\vec b}$。また $t_j{}^\frown0^\omega\in K_{b_j}\cap R$ で、$K_{b_j}\subseteq K_{h_{\vec b}}$ は $\Sigma$ と交わらないので、この点は $R_+$ に属し、$b_j\in D(R_+)$。(3) と [D-L1](ii) から
 $$\exists^+\vec b\in D(R_+)^k:\ q_+\in O_{C\cup\vec b}.\qquad(4)$$
 7. （拡張の比較）$q'\in\operatorname{Ext}(q_+,R_+,v,\mu)$ とする。$\mathbb P\setminus R$ 上 $q'=q_+=q$、$\Sigma$ 上 $q'=\mu$、$R_+$ 上 $q'\in[v,\mu]$ なので、$q'\in\operatorname{Ext}(q,R,v,\mu)$ で $\Sigma\subseteq R\cap\{q'=\mu\}$。$b\in D_j^\kappa$ なら、$t_j\in T_b$ と $b(m_j)\ge\kappa+1$ より $s_j\in T_b$ なので、$K_b\cap[s_j]\ne\emptyset$。よって $D_j^\kappa\subseteq D(R\cap\{q'=\mu\})$。
 8. （加える組の選択）各 $q'\in\operatorname{Ext}(q_+,R_+,v,\mu)$ と $k'\ge0$ に対し、元の (S2) を長さ $k+k'$ で使う。7 と [D-L1](ii) で、初めの $k$ 個の量化子の範囲を $\prod_jD_j^\kappa$ に、残りの範囲を $D(R_+\cap\{q'=\mu\})$ に狭めると、
 $$\forall^{\rm a}\vec b\in\textstyle\prod_jD_j^\kappa\ \ \forall^{\rm a}\vec b'\in D(R_+\cap\{q'=\mu\})^{k'}:\ q'\notin O_{C\cup\vec b\cup\vec b'}.$$
 $(q',k')$ は可算個なので、[D-L1](iii) より
 $$\forall^{\rm a}\vec b\in\textstyle\prod_jD_j^\kappa\ \ \forall q'\,\forall k'\ \ \forall^{\rm a}\vec b'\in D(R_+\cap\{q'=\mu\})^{k'}:\ q'\notin O_{C\cup\vec b\cup\vec b'}.\qquad(5)$$
 9. (2) と (5) に [D-L1](iv)(v) を使い、$\Phi(\vec b^*)$ と、(5) の $\forall^{\rm a}\vec b$ の後ろの条件の両方を満たす $\vec b^*\in\prod_jD_j^\kappa$ をとる。$C_+:=C\cup\vec b^*$ とおく。$\Phi(\vec b^*)$ は $q\in O_{C_+}$ である。
 10. $(C_+,q_+,R_+,v,\mu)$ は状態である。(S1) は、(4) と $O_{C\cup\vec b}\subseteq O_{C_+\cup\vec b}$ による。(S2) は、9 で $\vec b^*$ が満たす条件そのものである。∎

## 目標の証明（または反例）

### D-T の証明

- 依存: [D-L1]、[D-L3]、[D-L4]、[D-L5]、[D-L6]、[L-0039]、[L-0047]

1. (N) を満たす列 $(\mathcal Q_n)$ で、全ての $\mathcal Q_n$ が $E$ の全ての点で FCP であるものがあると仮定して、矛盾を導く。
2. 各 $b\in\mathbb N^{\mathbb N}$ に対し、(N) を $K=K_b$ に使い、$Q_b\in\bigcup_n\mathcal Q_n$ で $\mathbf 0\in\operatorname{int}Q_b\subseteq Q_b\subseteq B(\mathbf 0;K_b,1)$ となるものを選ぶ。$\mathbb N^{\mathbb N}=\bigcup_n\{b:Q_b\in\mathcal Q_n\}$ なので、[D-L1] より、ある $n$ で $Y:=\{b:Q_b\in\mathcal Q_n\}\notin\mathcal I$。この $Y$ と $(Q_b)_{b\in Y}$ で「設定」の条件が成り立つ。
3. 状態の列 $\sigma_i=(C_i,q_i,R_i,v_i,\mu_i)$（$i\in\mathbb N$）を作る。$\sigma_0$ は [D-L4] の状態とする。$\sigma_i$ に [D-L6] を使って状態 $(C_+,q_+,R_+,v_i,\mu_i)$ を得て、それに [D-L5] を使い、得られた状態を $\sigma_{i+1}$ とする。[D-L5] は $C$ を変えないので、$C_{i+1}=C_+$。
4. [D-L6] より $q_i\in O_{C_{i+1}}$。$\sigma_i$ の (S2)（$k=0$）より $q_i\notin O_{C_i}$。また $C_i\subseteq C_{i+1}$。
5. $\mu_i-v_i=2^{-i}$ である。さらに $q_{i+1}\in\operatorname{Ext}(q_i,R_i,v_i,\mu_i)$ である。実際、$q_+$ はこの集合に属し、[D-L5](B) の場合の $q'$ は、$R_+\subseteq R_i$ の外で $q_+$ に等しく、$R_+$ 上で $[v_i,\mu_i]$ に値をとる。$R_i$ 上 $q_i\equiv v_i$ なので、$\sup_{x\in\mathbb P}|q_{i+1}(x)-q_i(x)|\le2^{-i}$。
6. よって $(q_i)$ は一様 Cauchy 列で、ある連続関数 $f\in E$ に一様収束する `[標準: 連続関数の一様極限は連続]`。一様収束はコンパクト開位相での収束を導くので、$E$ で $q_i\to f$。
7. 4、6 と [D-L3] より、$\{Q_b:b\in Y\}$ は $f$ で FCP でない。一方 $\{Q_b:b\in Y\}\subseteq\mathcal Q_n$ で、FCP の定義は任意の部分族についての条件なので、FCP は部分族に遺伝する。よって $\mathcal Q_n$ は $f$ で FCP でなく、1 の仮定に矛盾する。∎

### D-C1 の証明（T-A の否定）

1. $\mathcal Q=\bigcup_n\mathcal Q_n$ を $E$ の $\sigma$-FCP な準基とし、各 $\mathcal Q_n$ は $E$ で FCP とする。
2. 空でないコンパクト集合 $K$ に対し、$B(\mathbf 0;K,1)$ は $\mathbf 0$ の近傍なので、準基の定義から (N) が成り立つ。
3. [D-T] より、ある $\mathcal Q_n$ は $E$ で FCP でない。矛盾する。∎

### D-C2（(M2) の答え：$\{W_b\}$ は FCP でない）

- 主張: `[L-0268]` の族 $\{W_b:b\in\mathbb B\}$（$\mathbb B$ は非減少列の全体）は、$E$ のある点で FCP でない。
- 依存: [D-T]、[L-0039]、[L-0268]
- 証明:
 1. $\mathcal Q_n:=\{\frac12W_b:b\in\mathbb B\}$（全ての $n$ で同じ族）とおく。$W_b$ は開で、$B(\mathbf 0;K_b,1)\subseteq W_b\subseteq B(\mathbf 0;K_b,2)$ `[L-0268]` なので、$\frac12W_b$ は $\mathbf 0$ を含む開集合で、$B(\mathbf 0;K_b,1)$ に含まれる。
 2. 任意の空でないコンパクト集合 $K$ は、ある $K_{b'}$ に含まれ、$b(i):=\max_{j\le i}b'(j)$ とおくと $b\in\mathbb B$、$K\subseteq K_b$。よって (N) が成り立つ。
 3. [D-T] より $\{\frac12W_b\}$ はある点 $f$ で FCP でない。$g\mapsto2g$ は $E$ の自己同相写像で FCP を保つので、$\{W_b\}$ は $2f$ で FCP でない。∎
- 注意: 破れる点は具体的に与えていない。ブリーフィングの候補 $f=\mathbf 1$ の計算は、この草稿では確かめておらず、使ってもいない。

### 各主張で決まること、残ること（1 文ずつ）

- **T-A**：D-C1 により否定で決まり、T-A については何も残らない（検証待ち）。
- **(M1)**：「$\sigma$-FCP 準基を持つ」と「$\mathbf 0$ が単一 FCP 族の開近傍基を持つ」は、D-T によりどちらも $E$ で偽なので、同値は自明に成り立つ。一般の空間での同値は扱っていない。
- **(M2)**：D-C2 により否定で決まるが、破れる点と部分族の具体形は与えていない。
- **(M3)**：D-T により、$\mathbf 0$ の $\sigma$-FCP な近傍基（元は開でなくてよい）は 1 つもないので、クラスの制限は要らない。

### 帰結（注意。標的の外）

- `[L-0269]` より $E$ は $M_1$ である。D-C1 と合わせると、$E$ は「$M_1$ だが $\sigma$-FCP な準基を持たない」空間になり、[文献: Ohta 1989, p. 288, 問い (1)]（全ての $M_1$ 空間は strong $M_1$ か）への否定の答えになる。この帰結は `[L-0269]`（非形式検証済み）に依存する。D-T と D-C1 自身は `[L-0269]` を使わない。
- [文献: Ohta 1989, Prop. 2.2]（ALF ⇒ FCP）と合わせると、$E$ は $\sigma$-almost locally finite な開基を持たない。$M_1$ 性（`[L-0269]`）と合わせると、[文献: Itô–Tamano 1983, Question 3.10]（B を満たさない $M_1$ 空間はあるか）への肯定の答えになる。
- [文献: Ohta 1989, Thm 3.4(1)] と合わせると、$E$ を部分空間として含む空間はどれも $\sigma$-FCP な準基を持たない。
- これらの問いが文献で既に解決されているかどうかは、この枠では調べていない（Q-0051 は「見つからない、未読の論文が 1 本ある」としている）。

## 行き詰まった箇所（あれば）

T-A については無い。次は示していない。

- $\{W_b\}$ が FCP でない点の具体形（$f=\mathbf 1$ かどうか）。

## 探索の記録（短く）

- $\mathbf 0$ から始めて節ごとに閾値を決める FCP 近傍基の設計（肯定側）：枝 $x$ に沿って閾値が増大し、$f(x)$ がその極限になる $f$ をとると、$x$ に集積する脇の節の全てが臨界になる。どの設計でも避けられず、否定側に移った。
- 定義域を可算な閉集合 $\{0^\omega\}\cup\{0^m{}^\frown j^\frown0^\omega\}$ に制限して否定を示す方法：定義域が $\sigma$-コンパクトになり、肯定的な既知結果と衝突するので捨てた。集積点を先に固定してはいけないことが分かった。
- 1 つの $b$ ごとに $\operatorname{cl}Q_b$ と $\operatorname{int}\operatorname{cl}Q_b$ を使い分ける方法：「入る」と「入らない」の間に隙間が残り、コンパクト集合の外での大きな摂動を制御できなかった。有限和の $O_C$ と反復量化子 $\exists^+$、$\forall^{\rm a}$ に替えて解消した。
- 計算実験は行っていない。

## 形式化メモ

- 必要な概念：`C(ℕ → ℕ, ℝ)` のコンパクト開位相、`interior (closure _)`、$\le^*$-有界集合の $\sigma$-イデアル、反復量化子。
- 反復量化子は、`List` か `Fin k → (ℕ → ℕ)` の上の再帰で定義するのがよい。補集合が $\mathcal I$ に属す集合のフィルターを作れば、$\forall^{\rm a}$ は `Filter.Eventually`、$\exists^+$ は `Filter.Frequently` で表せる見込みがある（範囲 $D$ は含意や連言で入れる。宣言名は検索で確かめていない）。可算共通部分で閉じる性質が D-L1(iii) にあたる。
- 難しそうな箇所：D-L6（長さの違う組の連結と、量化子の範囲の制限）。位相の部分は、D-L3、D-L4 のステップ 3〜4、D-L6 のステップ 2 だけで、どれも短い。
- D-L1〜D-L3 は $E$ によらない独立した補題として、先に形式化できる。
