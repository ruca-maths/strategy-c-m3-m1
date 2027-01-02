# 草稿 R54-P1
## 結果の分類
部分結果

## 目標（明示形）と SPEC との関係
位相空間は `Type 0`。$A_H,K_H$ は [L-0188]、$\mathfrak S$ は [L-0288] の定義による。

- **主目標（L-0288(c)）**：空でない全ての $C\in\mathfrak S$ で $A_H(C)\neq\emptyset$。[L-0288] により SPEC §1 の肯定命題 $(P)$ と同値である。**本草稿では示していない。**
- **中間の主張 (★)**：任意の $M_3$ 空間 $Z$ と、$Z$ の閉集合の列 $(F_n)_{n\in\mathbb N}$ について、全ての $n$ で `Proj.IsM1`$(F_n)$ であり、かつ $K_H(Z)\subseteq\bigcup_nF_n$ ならば、`Proj.IsM1`$(Z)$。$\bigcup_nF_n=Z$ は仮定しない。(★) は $(P)$ から従う（$(P)$ のもとで結論が自明になる）。逆向きの含意は知られていない。ブリーフィングの注意にあるとおり、(★) は L-0288(c) の還元ではない。**(★) そのものも示していない。**

本草稿で示すのは次のとおり（どれも (★) より弱い部分結果か、(★) の反例が満たすべき必要条件である）。
1. [D-L2]（混在被覆定理）：$M_3$ 空間 $X$ が可算個の閉集合 $Y_k$ の和で、各 $Y_k$ が「部分空間として (E) を持つ」または「$Y_k\cap K_H(X)=\emptyset$」を満たすなら、$X$ は $M_1$。$K_H$ と交わらない片には $M_1$ 性も (E) も要らない。これは [L-0439]、[L-0435](iii) を真に拡張する。
2. [D-L3]（(★) の $G_\delta$ 版）：(★) の仮定に加えて、$K_H(Z)\subseteq G\subseteq\bigcup_nF_n$ となる $G_\delta$ 集合 $G$ があれば、$Z$ は $M_1$。とくに $\bigcup_nF_n$ が $G_\delta$ の場合、$K_H(Z)$ が $G_\delta$ の場合、$\operatorname{cl}K_H(Z)\subseteq\bigcup_nF_n$ の場合（ブリーフィングの (ア)）に (★) が成り立つ。
3. [D-L4]（ブリーフィングの (ウ)）：各 $F_n$ の全ての閉部分空間が $M_1$ なら (★) の結論が成り立つ。
4. [D-L5]（(★) の反例の必要条件）：(★) の仮定を満たし $M_1$ でない $Z$ があれば、$Z\setminus\bigcup_nF_n$ は $K_H(Z)$ と交わらないどの $F_\sigma$ 集合にも含まれず、$G_m:=F_0\cup\dots\cup F_m$ について $\operatorname{cl}K_H(Z)=\bigcap_m\operatorname{cl}(K_H(Z)\setminus G_m)$ となる。

## 概略
1. [L-0435] の証明の部分 B（膨張作用素）を、閉 CP 族 $\mathcal D$ に相対的な写像 $M$ の存在として、自己完結した補題 [D-L1] に書き直す（性質 (a)〜(d)）。
2. [L-0275] の証明の再帰では、条件 (e) が片 $Y_k$ の $K_H(X)$ の点だけを制約する。そこで $Y_k\cap K_H(X)=\emptyset$ の片には $M\equiv\emptyset$ を、(E) を持つ片には [D-L1] の写像を使い、[L-0275] の再帰を相対版で走らせる。各点の単一 CP 開近傍基が [L-0205] から得られ、[L-0281](1) で $M_1$ となる（[D-L2]）。
3. X-0173 の停止箇所は「$A:=Z\setminus\bigcup_nF_n$ の点がどの $Z_k$ にも入らない」ことだった。[D-L2] では、$A$ を覆うのに、$K_H(Z)$ と交わらない任意の閉集合を使える。$M_3$ 空間は完全正規なので、これで (★) が $G_\delta$ 条件のもとで出る（[D-L3]）。
4. (★) で残るのは、「$K_H(Z)$ と $\bigcup_nF_n$ の間に $G_\delta$ 集合がない」場合だけである。これは X-0173 とは違う形の停止箇所である（[D-L5]、「行き詰まった箇所」）。
5. L-0288(c) については新しい結果はない。[D-L2] は $A_H(C)=\emptyset$ の $C$ では [L-0439] と同じことしか言わない（$K_H(C)=C$ なので、$K_H$ と交わらない片は空しかない）。

## 補題と証明

以下、閉集合の族が CP であることと、その任意の部分族の和が閉であることは同値である（閉集合 $A_i$ では $\bigcup_J\operatorname{cl}A_i=\bigcup_JA_i$ なので、CP の等式は $\operatorname{cl}\bigcup_JA_i=\bigcup_JA_i$ と同じ）。添字付き族が CP なら、その値の集合族も CP である（値の部分族の和は、ある添字集合 $J$ 上の和に等しい）。逆に、集合族 $\mathcal A$ が CP で各添字の値が $\mathcal A$ に入るなら、その添字付き族も CP である（添字についての部分和は $\mathcal A$ の部分族の和である）。この 2 つの読み替えを「[標準: 添字付き族と集合族の CP の読み替え]」と書く。空間 $Y$ が **(E) を持つ**とは、$Y$ の全ての閉集合が $Y$ で CP 外開基を持つことをいう（[L-0434] の定義）。

### D-L1
**主張**：$(X,\tau)$ を $M_3$ 空間（`Proj.IsM3`、$X=\emptyset$ を許す）、$Y\subseteq X$ を閉集合で部分空間として (E) を持つもの（$Y=\emptyset$ を許す）、$\mathcal D$ を $X$ の閉集合からなる CP 族（集合族）、$\mathfrak F$ を $X$ の閉集合全体とする。このとき写像 $M:\mathcal D\times\mathfrak F\to\mathcal P(X)$ が存在して、次を満たす。
- (a) 全ての $(D,F)$ で $M(D,F)\cap F=\emptyset$。
- (b) 全ての $(D,F)$ で $(D\cap Y)\setminus F\subseteq\operatorname{int}M(D,F)$。
- (c) 添字付き族 $\{D\cup M(D,F)\}_{(D,F)\in\mathcal D\times\mathfrak F}$ は閉集合からなる CP 族である。すなわち、全ての $J\subseteq\mathcal D\times\mathfrak F$ で $\bigcup_{(D,F)\in J}(D\cup M(D,F))$ は閉（$J$ が 1 元なら各 $D\cup M(D,F)$ が閉）。
- (d) 全ての $(D,F)$ で $M(D,F)\cap Y\subseteq\operatorname{cl}\operatorname{int}M(D,F)$。

（$\operatorname{cl},\operatorname{int}$ は断らなければ $X$ でとる。これは [L-0435] の証明の部分 B を、主張の形に書き出したものである。）

**依存**：[L-0002]、[L-0005]、[L-0007]、[L-0009]、[L-0129]、[L-0146]、[L-0270]、[L-0434]

**証明**：
1. （準備）[L-0146] より $X$ は [L-0129](1) の条件 (i)(ii) を満たす開近傍の割当列 $\{V_n\}_{n\in\mathbb N}$ を持つ。すなわち、$z\in V_n(z)\in\tau$、$V_{n+1}(z)\subseteq V_n(z)$、$z'\in V_n(z)\Rightarrow V_n(z')\subseteq V_n(z)$（推移性）、そして閉集合 $K$ と $p\notin K$ に対しある $n$ で $p\notin\operatorname{cl}V_n(K)$ となる。ここで $V_n(K):=\bigcup_{z\in K}V_n(z)$、$V_n(\emptyset)=\emptyset$ である。$G$ を [L-0007] の写像とする。$V_n(F)$ は開で、$F\subseteq V_n(F)$ である（各 $z\in V_n(z)$）。
2. （跡の族）$(D,F)\in\mathcal D\times\mathfrak F$、$n\in\mathbb N$ に対し $B(D,F,n):=(D\cap Y)\setminus V_n(F)$ とおく。$D\cap Y$ は閉、$V_n(F)$ は開なので、$B(D,F,n)$ は閉で $Y$ に含まれる。
3. （跡の族の CP 性）$n$ を固定する。$J\subseteq\mathcal D\times\mathfrak F$ と $x\notin\bigcup_JB(D,F,n)$ をとり、$x$ の開近傍で $\bigcup_JB(D,F,n)$ と交わらないものを作る。
 - $x\notin Y$ のとき：$X\setminus Y$ が求める近傍である（$B\subseteq Y$、$Y$ は閉）。
 - $x\in Y$ のとき：$J_1:=\{(D,F)\in J:x\in V_n(F)\}$、$J_2:=J\setminus J_1$ とおく。$(D,F)\in J_1$ なら、ある $z\in F$ で $x\in V_n(z)$ なので、推移性より $V_n(x)\subseteq V_n(z)\subseteq V_n(F)$、よって $V_n(x)\cap B(D,F,n)=\emptyset$。$(D,F)\in J_2$ なら、$x\in Y$、$x\notin V_n(F)$、$x\notin B(D,F,n)$ より $x\notin D$。$\{D:(D,F)\in J_2\}\subseteq\mathcal D$ は CP 閉族の部分族なので、$O:=X\setminus\bigcup_{(D,F)\in J_2}D$ は $x$ の開近傍である。$V_n(x)\cap O$ は $\bigcup_JB(D,F,n)$ と交わらない。
 
 よって $\bigcup_JB(D,F,n)$ は閉であり、添字付き族 $\{B(D,F,n)\}_{(D,F)}$ は閉集合の CP 族である。各値は $Y$ の部分集合で、$Y$ が閉なので $Y$ の部分集合の閉包は $X$ でとっても $Y$ でとっても同じである。したがって値の集合族 $\mathcal B_n:=\{B(D,F,n):(D,F)\in\mathcal D\times\mathfrak F\}$ は $Y$ の閉集合の CP 族である [標準: 添字付き族と集合族の CP の読み替え]。
4. （$Y$ の中の開集合）$H(D,F,n):=Y\cap(G(D,n)\setminus F)$ は $Y$ の開集合である。[L-0007](1) より $D\subseteq G(D,n)$ なので $B(D,F,n)\subseteq Y\cap G(D,n)$。ステップ 1 の $F\subseteq V_n(F)$ より $B(D,F,n)\cap F=\emptyset$。よって $B(D,F,n)\subseteq H(D,F,n)$。
5. （[L-0434] の適用）[L-0005] より部分空間 $Y$ は $M_3$、仮定より (E) を持つ。各 $n$ で [L-0434] を、空間 $Y$、CP 族 $\mathcal B_n$、添字集合 $\mathcal D\times\mathfrak F$、$B_{(D,F)}:=B(D,F,n)\in\mathcal B_n$、$Y$ の開集合 $H_{(D,F)}:=H(D,F,n)\supseteq B(D,F,n)$ に使う。$Y$ の正則閉集合の添字付き CP 族 $\{W(D,F,n)\}_{(D,F)}$ で、$B(D,F,n)\subseteq\operatorname{int}_YW(D,F,n)$、$W(D,F,n)\subseteq H(D,F,n)$ となるものを得る。
6. （$Y$ の CP 開族）$U(D,F,n):=\operatorname{int}_YW(D,F,n)$ とおく。値の集合族 $\{W(D,F,n)\}$ は $Y$ の正則閉集合の CP 族なので、[L-0009]（空間 $Y$ で使う）より $\mathcal U_n:=\{U(D,F,n):(D,F)\}$ は $Y$ の開集合の CP 族である。$W$ は $Y$ で正則閉なので $\operatorname{cl}_YU(D,F,n)=W(D,F,n)$。$N(D,F,n):=G(D,n)\setminus F$ は $X$ の開集合で、$\operatorname{cl}_YU(D,F,n)=W(D,F,n)\subseteq H(D,F,n)\subseteq N(D,F,n)$。
7. （[L-0270](2) による延長）[L-0270](2) を閉集合 $Y$ と $Y$ の CP 開族 $\mathcal U_n$ に使う。$\Lambda(\mathcal U_n)=\{(U,N)\in\mathcal U_n\times\tau:\operatorname{cl}_YU\subseteq N\}$ に対し、$X$ の閉集合の族 $\{Q(U,N)\}_{(U,N)\in\Lambda(\mathcal U_n)}$ で、$X$ で CP、$Q(U,N)\cap Y=\operatorname{cl}_YU$、$Q(U,N)\subseteq N$、$U\subseteq\operatorname{int}Q(U,N)$ となるものがある。ステップ 6 より $(U(D,F,n),N(D,F,n))\in\Lambda(\mathcal U_n)$ なので、$Q(D,F,n):=Q(U(D,F,n),N(D,F,n))$ とおける。添字付き族 $\{Q(D,F,n)\}_{(D,F)}$ の値は CP 族 $\{Q(U,N)\}$ に入るので、これも閉集合の CP 族である [標準: 添字付き族と集合族の CP の読み替え]。
8. （定義）$M(D,F):=\bigcup_{n\in\mathbb N}Q(D,F,n)$。
9. （(a)）$Q(D,F,n)\subseteq N(D,F,n)\subseteq X\setminus F$ なので、$M(D,F)\cap F=\emptyset$。
10. （(b)）$y\in(D\cap Y)\setminus F$ とする。$F$ は閉で $y\notin F$ なので、ステップ 1 よりある $n$ で $y\notin\operatorname{cl}V_n(F)$、とくに $y\notin V_n(F)$。よって $y\in B(D,F,n)\subseteq\operatorname{int}_YW(D,F,n)=U(D,F,n)\subseteq\operatorname{int}Q(D,F,n)\subseteq\operatorname{int}M(D,F)$。
11. （(d)）$y\in M(D,F)\cap Y$ なら、ある $n$ で $y\in Q(D,F,n)\cap Y=\operatorname{cl}_YU(D,F,n)$。$\operatorname{cl}_YU\subseteq\operatorname{cl}U$ と $U\subseteq\operatorname{int}Q(D,F,n)\subseteq\operatorname{int}M(D,F)$ より、$y\in\operatorname{cl}\operatorname{int}M(D,F)$。
12. （(c)）$J\subseteq\mathcal D\times\mathfrak F$ と $x\notin\bigcup_J(D\cup M(D,F))$ をとる。$S:=\bigcup_{(D,F)\in J}D$ は CP 閉族 $\mathcal D$ の部分族の和なので閉で、$x\notin S$。[L-0007](3) の $S=\bigcap_m\operatorname{cl}G(S,m)$ より、ある $m$ で $x\notin\operatorname{cl}G(S,m)$。
 - $n\ge m$ のとき：[L-0007](1)(2)（$D\subseteq S$）より $Q(D,F,n)\subseteq N(D,F,n)\subseteq G(D,n)\subseteq G(D,m)\subseteq G(S,m)$。
 - $n<m$ のとき：ステップ 7 より $\{Q(D,F,n)\}_{(D,F)}$ は閉 CP 族なので、$P_n:=\bigcup_{(D,F)\in J}Q(D,F,n)$ は閉で、$x\notin P_n$（$x\notin M(D,F)$ より）。
 
 $O:=(X\setminus S)\cap(X\setminus\operatorname{cl}G(S,m))\cap\bigcap_{n<m}(X\setminus P_n)$ は $x$ の開近傍（有限個の開集合の共通部分。$m=0$ なら最後の共通部分は $X$）で、$\bigcup_J(D\cup M(D,F))$ と交わらない。$x$ は任意なので和は閉である。$J$ は任意なので (c) が成り立つ（$J=\emptyset$ では和は $\emptyset$）。∎

### D-L2
**主張**（混在被覆定理）：$(X,\tau)$ を $M_3$ 空間（`Proj.IsM3`、$X=\emptyset$ を許す）とし、$(Y_k)_{k\in\mathbb N}$ を $X$ の閉集合の列（$Y_k=\emptyset$ を許す）で $X=\bigcup_kY_k$ を満たすものとする。各 $k$ について、次の (α) または (β) が成り立つとする（$k$ ごとにどちらでもよい）。
- (α) 部分空間 $Y_k$ は (E) を持つ。
- (β) $Y_k\cap K_H(X)=\emptyset$。

このとき $C_{\mathrm{CP}}(X)=X$ であり、`Proj.IsM1`$(X)$ が成り立つ。

（(β) の片には、$M_1$ 性も (E) も仮定しない。）

**依存**：[D-L1]、[L-0002]、[L-0182]、[L-0188]、[L-0205]、[L-0263]、[L-0281]

**証明**：
1. （記号）$\operatorname{cl},\operatorname{int}$ は $X$ でとる。$Q\subseteq X$ に対し $\Gamma(Q):=\operatorname{cl}(\operatorname{int}Q)\cup\operatorname{cl}(Q\cap A_H(X))$ とおく。$Q\subseteq Q'$ なら $\Gamma(Q)\subseteq\Gamma(Q')$（内部、$A_H(X)$ との交わり、閉包がどれも包含を保つ）。$\mathfrak F$ を $X$ の閉集合全体とする。各 $k$ について (α) が成り立てば $k$ を「型 α」、そうでなければ（このとき (β) が成り立つ）「型 β」と決める。
2. （片の並べ直し）各 $l\in\mathbb N$ を無限回とる写像 $\varepsilon:\mathbb N\to\mathbb N$ をとる（例：$\varepsilon(2^a(2b+1)-1):=a$。$k\mapsto(a,b)$ は $\mathbb N$ から $\mathbb N^2$ への全単射なので、各 $a$ は無限回とられる）。$Z_k:=Y_{\varepsilon(k)}$ とおく。$X=\bigcup_lY_l$ なので、各 $x\in X$ は無限個の $k$ で $x\in Z_k$ を満たす。[L-0263](1) の写像 $\mu$ をとる：$x\in O\in\tau$ に対し $\mu(x,O)$ は開で $x\in\mu(x,O)\subseteq O$、また $\mu(x,O)\cap\mu(y,O')\neq\emptyset$ なら $x\in O'$ または $y\in O$。
3. $X=\emptyset$ なら $C_{\mathrm{CP}}(X)=\emptyset=X$ で、ステップ 13 に進む。以下 $p\in X$ を固定し、$p\in C_{\mathrm{CP}}(X)$ を示す。
4. （$p$ だけで決まる族）$\mathcal D_0$ を [L-0182] による $p$ の単一 CP 閉近傍基とする（閉集合の CP 族で、全ての元 $B$ で $p\in\operatorname{int}B$、$p$ の任意の開近傍はある元を含む）。閉集合の CP 族 $\mathcal D_k$ が定まったとき、写像 $M_k:\mathcal D_k\times\mathfrak F\to\mathcal P(X)$ を次で定める。
 - $\varepsilon(k)$ が型 α のとき：[D-L1] を $Y:=Z_k$（閉で (E) を持つ）、$\mathcal D:=\mathcal D_k$ に使って得た写像 $M$ を $M_k$ とする。
 - $\varepsilon(k)$ が型 β のとき：$M_k(D,F):=\emptyset$。
 
 $\mathcal D_{k+1}:=\{D\cup M_k(D,F):D\in\mathcal D_k,\ F\in\mathfrak F\}$ とおく。これは閉集合の CP 族である：型 α では [D-L1](c) と [標準: 添字付き族と集合族の CP の読み替え] による。型 β では $\mathcal D_{k+1}=\mathcal D_k$（$\mathfrak F\neq\emptyset$）。$\mathcal D_k$ と $M_k$ は $p$ だけで決まり、下で選ぶ近傍 $U$ によらない。
5. （$M_k$ の性質）全ての $k$、$D\in\mathcal D_k$、$F\in\mathfrak F$ について、
 - (a$_k$) $M_k(D,F)\cap F=\emptyset$。型 α は [D-L1](a)、型 β は自明。
 - (e$_k$) $Q:=D\cup M_k(D,F)$ とおくと、$(Q\cap Z_k\cap K_H(X))\setminus F\subseteq\Gamma(Q)$。
 
 (e$_k$) の証明：型 β では $Z_k\cap K_H(X)=\emptyset$ なので左辺は空。型 α では $y\in(Q\cap Z_k)\setminus F$ をとる。$y\in M_k(D,F)$ なら、[D-L1](d) より $y\in\operatorname{cl}\operatorname{int}M_k(D,F)\subseteq\operatorname{cl}\operatorname{int}Q\subseteq\Gamma(Q)$。$y\in D$ なら $y\in(D\cap Z_k)\setminus F$ なので、[D-L1](b) より $y\in\operatorname{int}M_k(D,F)\subseteq\operatorname{int}Q\subseteq\Gamma(Q)$。
6. （近傍 $N_k$）$x\in X$ に対し $N_k(x):=X\setminus\bigcup\{D\in\mathcal D_{k+1}:x\notin D\}$ とおく。$\mathcal D_{k+1}$ は閉 CP 族なので和は閉で、$N_k(x)$ は $x$ の開近傍である。$D\in\mathcal D_{k+1}$、$x\notin D$ なら $N_k(x)\cap D=\emptyset$。$N_k(x)$ は $U$ によらない。
7. （$p$ の近傍 $U$ ごとの列）$p$ の開近傍 $U$ を任意にとる。[L-0002]（$M_3$ 空間は正則）より、開集合 $U_1$ で $p\in U_1\subseteq\operatorname{cl}U_1\subseteq U$ となるものをとる。$D_0\in\mathcal D_0$ を $D_0\subseteq U_1$ となるようにとり、$E_0:=X\setminus\operatorname{cl}U_1$ とおく。帰納的に
 $$D_{k+1}:=D_k\cup M_k(D_k,\operatorname{cl}E_k),\qquad E_{k+1}:=E_k\cup\bigcup_{x\in Z_k\setminus D_{k+1}}\mu(x,N_k(x))$$
 とおく。帰納法で $D_k\in\mathcal D_k$（$D_0\in\mathcal D_0$、$D_{k+1}$ は $\mathcal D_{k+1}$ の定義の形）なので $M_k(D_k,\operatorname{cl}E_k)$ は定義され、$D_k$ は閉、$E_k$ は開で、どちらも $k$ について増大する。（$D_k,E_k$ は $U$ に依存する。）
8. （(I1)：$D_k\cap E_k=\emptyset$）$k=0$：$D_0\subseteq U_1$ と $E_0\cap U_1=\emptyset$ による。$k$ で成り立つとする。(a$_k$) より $M_k(D_k,\operatorname{cl}E_k)\cap E_k=\emptyset$ なので $D_{k+1}\cap E_k=\emptyset$。$x\in Z_k\setminus D_{k+1}$ なら、$D_{k+1}\in\mathcal D_{k+1}$ で $x\notin D_{k+1}$ なので、ステップ 6 より $N_k(x)\cap D_{k+1}=\emptyset$、よって $\mu(x,N_k(x))\cap D_{k+1}=\emptyset$。したがって $D_{k+1}\cap E_{k+1}=\emptyset$。
9. （(I2)：$D_k\cap\operatorname{cl}E_k\cap K_H(X)\subseteq\Gamma(D_k)$）$k=0$：$E_0\cap U_1=\emptyset$ で $U_1$ は開なので $\operatorname{cl}E_0\cap U_1=\emptyset$、よって $D_0\cap\operatorname{cl}E_0=\emptyset$。$k$ で成り立つとし、$y\in D_{k+1}\cap\operatorname{cl}E_{k+1}\cap K_H(X)$ とする。
 - 9a. $y\in\operatorname{cl}E_k$ のとき：(a$_k$) より $y\notin M_k(D_k,\operatorname{cl}E_k)$ なので $y\in D_k$。帰納法の仮定と $\Gamma$ の単調性より $y\in\Gamma(D_k)\subseteq\Gamma(D_{k+1})$。
 - 9b. $y\notin\operatorname{cl}E_k$ のとき：$\operatorname{cl}E_{k+1}=\operatorname{cl}E_k\cup\operatorname{cl}\bigcup_{x\in Z_k\setminus D_{k+1}}\mu(x,N_k(x))$（2 つの集合の和の閉包）なので、$y$ は後者に属する。$H:=\operatorname{cl}(Z_k\setminus D_{k+1})$ とおくと、$Z_k$ は閉なので $H\subseteq Z_k$。$y\notin H$ と仮定すると、$\mu(y,X\setminus H)$ は $y$ の開近傍なので、ある $x\in Z_k\setminus D_{k+1}$ で $\mu(x,N_k(x))$ と交わる。$\mu$ の性質より、$x\in X\setminus H$ または $y\in N_k(x)$。前者は $x\in Z_k\setminus D_{k+1}\subseteq H$ に反する。後者は $y\in D_{k+1}$ と $N_k(x)\cap D_{k+1}=\emptyset$（ステップ 6）に反する。よって $y\in H\subseteq Z_k$。したがって $y\in(D_{k+1}\cap Z_k\cap K_H(X))\setminus\operatorname{cl}E_k$ であり、対 $(D_k,\operatorname{cl}E_k)$ の (e$_k$)（$Q=D_{k+1}$）より $y\in\Gamma(D_{k+1})$。
10. （極限）$D^U:=\bigcup_kD_k$、$E^U:=\bigcup_kE_k$ とおく。(I1) と両者の単調性より $D^U\cap E^U=\emptyset$（$x\in D_i\cap E_j$ なら $x\in D_{\max(i,j)}\cap E_{\max(i,j)}$）。$x\notin D^U$ とすると、$x\in Z_k$ となる全ての $k$ で $x\in Z_k\setminus D_{k+1}$ なので
 $$x\in\mu(x,N_k(x))\subseteq E_{k+1}\subseteq E^U\qquad(\ast)$$
 である。そのような $k$ は存在する（ステップ 2）ので $E^U=X\setminus D^U$ となり、$D^U$ は閉である。$E_0\subseteq E^U$ より $D^U\subseteq X\setminus E_0=\operatorname{cl}U_1\subseteq U$。$p\in\operatorname{int}D_0\subseteq\operatorname{int}D^U$。
11. （$\Gamma$ 条件）$D^U\cap K_H(X)\subseteq\Gamma(D^U)$ を示す。$x\in D^U\cap K_H(X)$ とし、$x\in D_m$ となる $m$ と、$n\ge m$ かつ $x\in Z_n$ となる $n$ をとる（ステップ 2）。$x\in D_n\subseteq D_{n+1}$。$x\in\operatorname{cl}E_n$ なら (I2) より $x\in\Gamma(D_n)$。$x\notin\operatorname{cl}E_n$ なら $x\in(D_{n+1}\cap Z_n\cap K_H(X))\setminus\operatorname{cl}E_n$ なので、対 $(D_n,\operatorname{cl}E_n)$ の (e$_n$) より $x\in\Gamma(D_{n+1})$。どちらでも単調性より $x\in\Gamma(D^U)$。
12. （CP 性）$\mathcal C:=\{D^U:U\text{ は }p\text{ の開近傍}\}$ が閉集合の CP 族であることを示す。部分族 $\mathcal S\subseteq\mathcal C$ をとり、$\mathcal U:=\{U:D^U\in\mathcal S\}$ とおくと $\bigcup\mathcal S=\bigcup_{U\in\mathcal U}D^U$。$x\notin\bigcup_{U\in\mathcal U}D^U$ とし、$k$ を $x\in Z_k$ となる最小の数とする。$k$ と $N_k(x)$ は $U$ によらない（ステップ 4、6）。(∗) と $D^U\cap E^U=\emptyset$ より、全ての $U\in\mathcal U$ で $\mu(x,N_k(x))\cap D^U=\emptyset$。よって $\bigcup\mathcal S$ は閉である。
13. （$p\in C_{\mathrm{CP}}(X)$ と結論）11 より全ての $Q\in\mathcal C$ が $Q\cap K_H(X)\subseteq\Gamma(Q)$ を満たし、12 より $\mathcal C$ は閉集合の CP 族なので、[L-0205] の仮定が満たされる。各 $U$ で $D^U\subseteq U$ なので $(D^U,U)\in\Lambda$。[L-0205](2) より $V_U:=\operatorname{int}\operatorname{cl}W(D^U,U)\in\mathcal V$ は $\operatorname{int}D^U\subseteq V_U\subseteq U$ を満たし、$\mathcal V$ は開集合の CP 族である。$\{V_U\}_U\subseteq\mathcal V$ は CP 族の部分族なので CP（部分族の部分族は $\mathcal V$ の部分族）。$p\in\operatorname{int}D^U\subseteq V_U$ なので、$\{V_U\}_U$ は $p$ の単一 CP 開近傍基である。$p$ は任意なので $C_{\mathrm{CP}}(X)=X$（$X=\emptyset$ でも成り立つ）。[L-0281](1) より `Proj.IsM1`$(X)$。∎

（選択公理を、$\mu$、$\mathcal D_0$、$M_k$、$U_1$、$D_0$ の選択と依存補題の中で使う。）

### D-L3
**主張**（(★) の $G_\delta$ 版）：$Z$ を $M_3$ 空間（`Proj.IsM3`、$Z=\emptyset$ を許す）、$(F_n)_{n\in\mathbb N}$ を $Z$ の閉集合の列で各部分空間 $F_n$ が `Proj.IsM1` を満たすもの（$F_n=\emptyset$ を許す）とする。$K:=K_H(Z)$、$A:=Z\setminus\bigcup_nF_n$ とおく。次の (i)〜(iii) は互いに同値であり、どれかが成り立てば `Proj.IsM1`$(Z)$ である（(i)〜(iii) のどれも $K\subseteq\bigcup_nF_n$ を含意する）。
- (i) $Z$ の $G_\delta$ 集合 $G$ で $K\subseteq G\subseteq\bigcup_nF_n$ となるものがある。
- (ii) $Z$ の $F_\sigma$ 集合 $S$ で $A\subseteq S$、$S\cap K=\emptyset$ となるものがある。
- (iii) $Z$ の閉集合の列 $(Y_k)_{k\in\mathbb N}$ で $Z=\bigcup_kY_k$、かつ各 $k$ である有限集合 $I_k\subseteq\mathbb N$ について $Y_k\cap K\subseteq\bigcup_{n\in I_k}F_n$ となるものがある。

系：さらに $K\subseteq\bigcup_nF_n$（(★) の仮定）とする。次のどれかが成り立てば `Proj.IsM1`$(Z)$：(1) $\bigcup_nF_n$ が $Z$ の $G_\delta$ 集合（とくに閉集合）である。(2) $K$ が $Z$ の $G_\delta$ 集合である。(3) $\operatorname{cl}K\subseteq\bigcup_nF_n$（ブリーフィングの (ア)）。

**依存**：[D-L2]、[L-0007]、[L-0013]、[L-0438]

**証明**：
1. （(i)⇔(ii)）$G=\bigcap_jO_j$（$O_j$ は開）なら $S:=Z\setminus G=\bigcup_j(Z\setminus O_j)$ は $F_\sigma$ で、$K\subseteq G$ より $S\cap K=\emptyset$、$G\subseteq\bigcup_nF_n$ より $A\subseteq S$。逆に (ii) の $S$ に対し $G:=Z\setminus S$ は $G_\delta$ で、$S\cap K=\emptyset$ より $K\subseteq G$、$A\subseteq S$ より $G\subseteq Z\setminus A=\bigcup_nF_n$。
2. （(ii)⇒(iii)）$S=\bigcup_jS_j$（$S_j$ は閉）とする。列 $Y_{2n}:=F_n$、$Y_{2j+1}:=S_j$ をとる。$Z=\bigcup_nF_n\cup A\subseteq\bigcup_kY_k$。$Y_{2n}\cap K\subseteq F_n$（$I_{2n}:=\{n\}$）、$Y_{2j+1}\cap K=\emptyset$（$I_{2j+1}:=\emptyset$）。
3. （(iii)⇒(ii)）$G$ を [L-0007] の写像とする。各 $k$ で $P_k:=\bigcup_{n\in I_k}F_n$（有限和なので閉。$I_k=\emptyset$ なら $\emptyset$）とおき、$S_{k,m}:=Y_k\setminus G(P_k,m)$（$m\in\mathbb N$）とおく。$S_{k,m}$ は閉で、$P_k\subseteq G(P_k,m)$（[L-0007](1)）と $Y_k\cap K\subseteq P_k$ より $S_{k,m}\cap K=\emptyset$。[L-0007](3) より $\bigcap_mG(P_k,m)=P_k$ なので $\bigcup_mS_{k,m}=Y_k\setminus P_k$。$S:=\bigcup_{k,m}S_{k,m}$ は $F_\sigma$ で $S\cap K=\emptyset$。$x\in A$ なら $x\in Y_k$ となる $k$ があり、$x\notin P_k$（$P_k\subseteq\bigcup_nF_n$）なので $x\in Y_k\setminus P_k\subseteq S$。よって $A\subseteq S$。
4. （含意 $K\subseteq\bigcup_nF_n$）(i) から直接。(ii)(iii) は (i) と同値なので同じ。
5. （(ii)⇒`Proj.IsM1`$(Z)$）2 の列 $(Y_k)$ をとる。各 $Y_{2n}=F_n$ は閉で `Proj.IsM1` なので、[L-0438] より $F_n$ の全ての閉集合は $F_n$ で CP 外開基を持つ。すなわち部分空間 $F_n$ は (E) を持ち、[D-L2] の (α) を満たす。各 $Y_{2j+1}=S_j$ は閉で $S_j\cap K=\emptyset$ なので (β) を満たす。$Z=\bigcup_kY_k$。[D-L2] より `Proj.IsM1`$(Z)$。
6. （系 (1)）$K\subseteq\bigcup_nF_n$ より $A\cap K=\emptyset$。$\bigcup_nF_n$ が $G_\delta$ なので $A=Z\setminus\bigcup_nF_n$ は $F_\sigma$。$S:=A$ が (ii) を満たす。閉集合は $G_\delta$ である（[L-0013]：$M_3$ 空間は完全正規で、全ての開集合が $F_\sigma$。その補集合をとる）ので、$\bigcup_nF_n$ が閉の場合も含まれる。
7. （系 (2)）$G:=K$ が (i) を満たす。
8. （系 (3)）$G:=\operatorname{cl}K$ は閉なので、6 と同じ理由で $G_\delta$ であり、$K\subseteq G\subseteq\bigcup_nF_n$。(i) が成り立つ。∎

### D-L4
**主張**（ブリーフィングの (ウ)）：$Z$ を $M_3$ 空間（`Proj.IsM3`、$Z=\emptyset$ を許す）、$(F_n)_{n\in\mathbb N}$ を $Z$ の閉集合の列で $K_H(Z)\subseteq\bigcup_nF_n$ を満たすものとする。各 $n$ について、$F_n$ の全ての閉集合 $E$（部分空間位相）が `Proj.IsM1`$(E)$ を満たすとする。このとき `Proj.IsM1`$(Z)$。

**依存**：[L-0005]、[L-0281]、[L-0285]、[L-0439]

**証明**：
1. $K_H(Z)\neq\emptyset$ と仮定し、$s\in K_H(Z)$ をとる。[L-0285](1) より、$Z$ の閉集合 $C$ で $s\in C\subseteq K_H(Z)$、$A_H(C)=\emptyset$ となるものがある。
2. [L-0005] より部分空間 $C$ は $M_3$。各 $n$ で $C\cap F_n$ は $F_n$ の閉集合なので、仮定より `Proj.IsM1`$(C\cap F_n)$（部分空間位相は $Z$ からとっても $F_n$ からとっても $C$ からとっても同じ）。$C\cap F_n$ は $C$ の閉集合である。
3. $C\subseteq K_H(Z)\subseteq\bigcup_nF_n$ より $C=\bigcup_n(C\cap F_n)$。[L-0439] を空間 $C$ と列 $(C\cap F_n)_n$ に使うと `Proj.IsM1`$(C)$。
4. [L-0281](1) より $K_H(C)=\emptyset$、すなわち $A_H(C)=C\ni s$。これは $A_H(C)=\emptyset$ に反する。
5. よって $K_H(Z)=\emptyset$ で、[L-0281](1) より `Proj.IsM1`$(Z)$。∎

### D-L5
**主張**（(★) の反例の必要条件）：$Z$ を $M_3$ 空間、$(F_n)_{n\in\mathbb N}$ を $Z$ の閉集合の列で各部分空間 $F_n$ が `Proj.IsM1` を満たし、$K:=K_H(Z)\subseteq\bigcup_nF_n$ とする。$A:=Z\setminus\bigcup_nF_n$、$G_m:=F_0\cup\dots\cup F_m$ とおく。
1. 各 $G_m$ は閉で、部分空間として `Proj.IsM1` を満たす。
2. $\operatorname{cl}K=\bigcap_{m\in\mathbb N}\operatorname{cl}(K\setminus G_m)$。
3. `Proj.IsM1`$(Z)$ でないならば、$K\neq\emptyset$ であり、$K$ と交わらないどの $F_\sigma$ 集合も $A$ を含まない。とくに $\bigcup_nF_n$ も $K$ も $G_\delta$ ではなく、$A\cap\operatorname{cl}K\neq\emptyset$ であり、$A\cap\operatorname{cl}K$ の各点 $a$ は全ての $m$ で $a\in\operatorname{cl}(K\setminus G_m)$ を満たす。

**依存**：[D-L3]、[L-0005]、[L-0281]、[L-0356]、[L-0357]

**証明**：
1. $G_m$ は有限個の閉集合の和なので閉。[L-0005] より部分空間 $G_m$ は $M_3$。$F_0,\dots,F_m$ は $G_m$ の閉集合で、部分空間として `Proj.IsM1`、$G_m=F_0\cup\dots\cup F_m$。[L-0357] の「とくに」の部分（有限個の閉 $M_1$ 部分空間の和）を空間 $G_m$ に使うと、`Proj.IsM1`$(G_m)$。
2. $\supseteq$ は $K\setminus G_m\subseteq K$ による。$\subseteq$：$z\in\operatorname{cl}K$ と $m$ をとり、$z\notin\operatorname{cl}(K\setminus G_m)$ と仮定する。開集合 $W\ni z$ で $W\cap(K\setminus G_m)=\emptyset$、すなわち $K\cap W\subseteq G_m$ となるものがある。1 より $G_m$ は閉で `Proj.IsM1` なので、[L-0356](0)（$F:=G_m$）より $K\cap W=\emptyset$。これは $z\in\operatorname{cl}K$ に反する。
3. [L-0281](1) より $K\neq\emptyset$。$K$ と交わらない $F_\sigma$ 集合 $S\supseteq A$ があれば、[D-L3] (ii) より `Proj.IsM1`$(Z)$ となり矛盾。$\bigcup_nF_n$ が $G_\delta$ なら [D-L3] 系 (1)、$K$ が $G_\delta$ なら系 (2) で矛盾。$A\cap\operatorname{cl}K=\emptyset$ なら $\operatorname{cl}K\subseteq\bigcup_nF_n$ となり、系 (3) で矛盾。最後の主張は 2 による。∎

## 目標の証明（または反例）
主目標（L-0288(c)）の証明も反例も得られていない。(★) も示していない。得られたのは [D-L2]〜[D-L5] の部分結果である。

(★) の残りは、[D-L3]・[D-L5] により次の形に絞られる。

> **(★′)**：$Z$ を $M_3$ 空間、$F_n$ を閉 $M_1$ 部分空間、$K_H(Z)\subseteq\bigcup_nF_n$ とし、さらに $K_H(Z)$ と $\bigcup_nF_n$ の間に $G_\delta$ 集合がないとする。このとき $Z$ は $M_1$ か（すなわちこの状況は起こらないか）。

(★) ⇔ (★′) は [D-L3] による（(★′) の仮定を満たさない場合は [D-L3] で $M_1$）。

## 行き詰まった箇所（あれば）
1. **(★′) の場合**：$A:=Z\setminus\bigcup_nF_n$ が、$K_H(Z)$ と交わらないどの $F_\sigma$ 集合にも含まれない場合。[D-L2] の再帰（[L-0275] 型）では、$A$ の点を片 $Z_k$ に入れる必要がある（ステップ 10 で $D^U$ の閉性に、ステップ 12 で CP 性に使う）。$K_H(Z)$ の点を含む閉片には写像 $M_k$ で (e$_k$) を満たさせる必要があり、それを与えるのは今のところ (E) だけである。$A$ の点を含む閉集合 $Y$ は、$\operatorname{cl}K_H(Z)\cap A$ の点を含むとき、一般には $K_H(Z)$ の点も含み、その点で (e) が要る。
   必要だが示せなかった主張（(S1) と (S3) はどちらか一方で (★) が出る。(S2) は参考）：
   - (S1) 全ての $M_3$ 空間 $Z$ で $K_H(Z)$ は $G_\delta$ 集合である（同値に $A_H(Z)$ は $F_\sigma$）。[D-L3] 系 (2) より (S1) ⇒ (★)。真偽は未確認。既知の $M_3$ 空間は全て $M_1$ で $K_H=\emptyset$ なので、(S1) を試す例がない。
   - (S2) （参考。(★) は出ない）片 $Y$ の $K_H(Z)$ の点が有限個の $F_n$ に入る場合は、[D-L3] の (iii) に含まれ、$F_\sigma$ の片に分け直せる（[D-L3] ステップ 3）。したがって、この形の一般化では [D-L3] の仮定より広い場合は扱えない。
   - (S3) (★′) の状況で、$A\cap\operatorname{cl}K_H(Z)$ を覆う可算個の閉集合 $Y_k$ と、各 $Y_k$ についての (a)(c)(e) を満たす相対写像。(e) は $Y_k\cap K_H(Z)$ の点で $Q\cap K_H\subseteq\Gamma(Q)$ を要求するが、(E) を持たない片でこれを作る方法は見つけていない。
2. **L-0288(c)**：[D-L2] は $A_H(C)=\emptyset$ の $C$ では [L-0439] と同じ主張になる（ブリーフィングの注意のとおり）。$C$ への新しい制約は得ていない。
3. X-0173 との違い：X-0173 は「[L-0435] の再帰は $A$ の点に片がないので止まる」だった。[D-L2] により、$A$ の点が $K_H$ と交わらない閉集合に入りさえすれば再帰は通る。停止箇所は「$A$ を $K_H$ と交わらない可算個の閉集合で覆えない」こと（$G_\delta$ 分離の欠如）に移った。指示 (d) の「X-0173 と違う形で特定できた」に当たると考える（判断は計画役に委ねる）。

## 探索の記録（短く）
- (★) ⇒ $(P)$ を狙い、仮想的な反例 $C$（$A_H(C)=\emptyset$）を、[L-0109] 型の $M_1$ 空間 $Y\supseteq C$ に埋めて (★) の仮定を満たす $Z$ を作る案を試した。$Z=\bigcup_nF_n$ の形は [L-0439] で、単一の閉 $M_1$ 集合が $K_H$ を含む形は [L-0271] で、どちらも $M_1$ になり、反例にならない。$A\neq\emptyset$ で $K_H$ の点を作る構成は見つからなかった。
- (★) を閉部分空間に制限する還元（$Z\to\operatorname{cl}K_H(Z)$ など）：$F_n\cap\operatorname{cl}K_H(Z)$ の $M_1$ 性は閉遺伝の問題（[L-0109]）になるので捨てた。開部分空間への制限は (★) の仮定を保つ（[L-0578](1)、[L-0188](3)）が、新しい情報は出ない。
- $\sigma$-離散な $A\cap\operatorname{cl}K_H$ の場合：$T_1$ 空間の離散部分空間は局所閉なので (イ) に入る。[D-L3] とは独立な小さな場合で、[L-0021] の近くにあるため、草稿には入れなかった。
- [L-0275](1) を直接使う案：(E) の片に対し、全ての閉集合の対で定義された写像が必要だが、[L-0435] の構成は CP 族 $\mathcal D$ に相対的なので、そのままでは当てはまらない。[L-0275] の証明を相対版で書き直した（[D-L2]）。

## 形式化メモ
- [D-L1]：[L-0435] の部分 B と同じ。`Proj` の CP（集合族）と添字付き族の行き来の補題が要る。$Y$ の部分空間位相での閉包と $X$ での閉包の一致（$Y$ が閉）に Mathlib の `closure_subtype`、`IsClosed.closure_subset_iff` 系の補題を使う見込み（名前は未検索）。
- [D-L2]：[L-0275] の証明の形式化があれば、写像の定義域を $\mathcal D_k\times\mathfrak F$ に制限する変更で済む。依存先 [L-0205]、[L-0263]、[L-0434] は形式未着手なので、形式化はそれら待ち（条件付きになる）。
- [D-L3]：$G_\delta$ は Mathlib の `IsGδ`、$F_\sigma$ は補集合で扱う。完全正規性 [L-0013] は形式検証済み。
- [D-L4]：部分空間の部分空間（$C\cap F_n$ を $F_n$ の部分型として見るか $C$ の部分型として見るか）の同相を [L-0578](2) で受け渡す必要がある。
- [D-L5]：[L-0356](0)、[L-0357] は形式未着手。
