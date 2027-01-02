# 草稿 R36-P4

## 結果の分類
完全な証明（2 件。非形式の草稿で、未検証）

- **最終の標的**：そのような反例は**存在しない**ことの証明（D-L6）。実際にはより強く、閉部分空間の片が FU でなく「性質 (P) を持つ」だけでよい。
- **中間の主張 P4-M**：**存在する**ことの構成（D-L10）。その空間は D-L6 により $M_1$ である。
- **主定理は決着していない**。$M_3$ 空間が可算個の閉 WAP 部分空間の和で書けるとは限らない（書けるかどうかは調べていない）。

依存する台帳補題のうち [L-0432]、[L-0433]、[L-0391]〜[L-0396] などは非形式検証のみ（形式未着手）である。使用禁止の Q-0019 と、Q-0034 の可算和定理は、証明のどこにも使っていない。

## 目標（明示形）と SPEC との関係
位相空間は `Type 0`。CP（閉包保存）：添字付き族 $\{A_i\}_{i\in I}$ が全ての $J\subseteq I$ で $\operatorname{cl}\bigcup_JA_i=\bigcup_J\operatorname{cl}A_i$。閉集合の族では「全ての部分和が閉」と同じである。性質 (P) は [L-0370] の定義。

- **T（D-L6）**：$X$ が $M_3$、$X=\bigcup_{n\in\mathbb N}F_n$、各 $F_n$ は閉で、部分空間として (P) を持つ（とくに FU、逐次、k、WAP のどれか）ならば、$X$ は $M_1$。
- **P4-M（D-L10）**：$M_3$ 空間で、可算個の閉 FU 部分空間の和であり、空でないどの開部分空間も、WAP でなく、距離化可能な閉部分空間の可算和でもないものがある。

T は SPEC の肯定命題 $(P)$ を仮定つきで示すもので、$(P)$ より弱い。P4-M は $(P)$ の真偽に影響しない。

## 概略
1. 性質 (E)：「閉 CP 族は、与えた開集合の中の正則閉近傍へ、CP を保って一斉に膨らませられる」を定義する。(E) なら $M_1$（D-L1）。
2. 閉部分空間 $Z$ 上の CP 族を、Dugundji 型の局所有限被覆で $X$ へ延長する（D-L2）。
3. $Z$ が (E) を持てば、[L-0264] の貼り合わせと同じ型の作用素が作れる（D-L3）。要点は、族 $D\setminus V_m(\operatorname{cl}V_n(F))$ が CP のままであること。
4. よって (E) は $M_3$ の中で、閉部分空間の可算和について保たれる（D-L4）。
5. $M_3$ かつ (P) なら (E)（D-L5：[L-0397] の証明の組み立てを、1 個の閉集合から CP 族に変えて書き直す）。
6. P4-M は、(可算な非 WAP 空間の σ-積) × (蝶ネクタイ型の第一可算空間の可算冪)。

## 補題と証明

### 定義 (E) と記号
空間 $Z$ が **(E)** を持つとは、任意の添字集合 $I$、$Z$ の閉集合の CP 族 $\{D_i\}_{i\in I}$、開集合 $W_i\supseteq D_i$ に対して、閉集合 $C_i$ で次を満たすものがあること：$D_i\subseteq\operatorname{int}C_i$、$C_i\subseteq W_i$、$C_i=\operatorname{cl}\operatorname{int}C_i$、$\{C_i\}_{i\in I}$ は CP。

$M_3$ 空間 $X$ では、開近傍 $V_n(z)$（$n\in\mathbb N$）で次を満たすものがある（[L-0146]、[L-0002]、[L-0129](1)）：
- (V1) $V_{n+1}(z)\subseteq V_n(z)$。
- (V2) $z'\in V_n(z)\Rightarrow V_n(z')\subseteq V_n(z)$。
- (V3) $K$ が閉で $p\notin K$ なら、ある $n$ で $p\notin\operatorname{cl}V_n(K)$。ここで $V_n(K):=\bigcup_{z\in K}V_n(z)$。

(V2) より、$x\in V_n(K)$ なら $V_n(x)\subseteq V_n(K)$。(V1) より $V_n(K)$ は $n$ について減少する。

### D-L1
- 主張: $M_3$ 空間 $X$ が (E) を持てば $M_1$。
- 依存: [L-0009]、[L-0151](1)
- 証明:
  1. $p\in X$ を固定し、$I:=\{U:U\text{ は }p\text{ の開近傍}\}$、$D_U:=\{p\}$、$W_U:=U$ とする。どの部分和も $\emptyset$ か $\{p\}$ で、$T_1$ より閉なので、$\{D_U\}$ は閉 CP 族。
  2. (E) より、正則閉の CP 族 $\{C_U\}$ で $p\in\operatorname{int}C_U$、$C_U\subseteq U$ となるものがある。
  3. [L-0009] より $\{\operatorname{int}C_U\}$ は開の CP 族で、$p$ の開近傍基である。$p$ は任意なので、[L-0151](1) より $X$ は $M_1$。∎

### D-L2（閉部分空間からの延長）
- 主張: $X$ を $M_3$ 空間、$Z\subseteq X$ を空でない閉集合、$V^0:=X\setminus Z$ とする。$Z$ の開集合 $U$ に閉集合 $e(U)\subseteq X$ を対応させる写像 $e$ と、各開集合 $U\subseteq Z$ に対する開集合 $R(U)\subseteq X$ で、次を満たすものがある。
  (i) $e(U)=\operatorname{cl}R(U)$、$R(U)\cap Z=U$。
  (ii) $S\subseteq Z$、$x\in Z\setminus\operatorname{cl}S$ なら、$x$ の開近傍 $N$（$x,S$ だけで決まる）があり、全ての開集合 $U\subseteq S$ で $N\cap e(U)=\emptyset$。とくに $e(U)\cap Z=\operatorname{cl}_ZU$。
  (iii) $Z$ の開集合の族 $\{U_i\}$ について、$\{\operatorname{cl}_ZU_i\}$ が CP なら、$\{e(U_i)\}$ は $X$ の閉 CP 族。
- 依存: [L-0005]、[L-0007]、[L-0025](a)、[L-0270](1)
- 証明:
  1. [L-0270](1)（$F=Z$）の $W:V^0\to\tau$ をとる。$v\in W(v)\subseteq V^0$ で、(1c)：$x\in Z$、$x\in H$（開）なら $x\notin\operatorname{cl}\bigcup_{z\in V^0\setminus H}W(z)$。
  2. $V^0$ は $M_3$（[L-0005]）なのでパラコンパクト（[L-0025](a)）。$\{W(v):v\in V^0\}$ の、$V^0$ で局所有限な開精密化 $\mathcal V$（空集合を除く）をとる。各 $P\in\mathcal V$ に $P\subseteq W(v_P)$ となる $v_P$ を選ぶ。
  3. $G$ を [L-0007] の写像とする。$G(\{y\},n)$ は $n$ について減少する。$v\in V^0$ に $N(v):=\{n:v\in\bigcup_{y\in Z}G(\{y\},n)\}$ とおく。[L-0007](4) と単調性より $N(v)$ は有界。$N(v)\ne\emptyset$ なら $k(v):=\max N(v)$ とし、$v\in G(\{a(v)\},k(v))$ となる $a(v)\in Z$ を選ぶ。$N(v)=\emptyset$ なら $a(v)\in Z$ は任意。$a_P:=a(v_P)$。
  4. （主性質）$x\in Z$、$O$ を $x$ の開近傍とする。$x$ の開近傍 $H'$ で、「$P\in\mathcal V$ が $H'$ と交われば $a_P\in O$」となるものがある。
     4a. [L-0007](4) を $K:=X\setminus O$ に使うと、ある $n_0$ で $x\notin\operatorname{cl}B$、$B:=\bigcup_{y\in K}G(\{y\},n_0)$。$H:=G(\{x\},n_0)\setminus\operatorname{cl}B$ は $x$ の開近傍。
     4b. $v\in H\cap V^0$ とする。$x\in Z$ より $n_0\in N(v)$ なので $k(v)\ge n_0$、したがって $v\in G(\{a(v)\},k(v))\subseteq G(\{a(v)\},n_0)$。$a(v)\in K$ なら $v\in B$ で矛盾。よって $a(v)\in O$。
     4c. (1c) より、$x$ の開近傍 $H'$ で、全ての $z\in V^0\setminus H$ の $W(z)$ と交わらないものがある。$P\cap H'\ne\emptyset$ なら $W(v_P)\cap H'\ne\emptyset$ なので $v_P\in H$。4b より $a_P\in O$。
  5. $Z$ の開集合 $U$ に $R(U):=U\cup\bigcup\{P\in\mathcal V:a_P\in U\}$、$e(U):=\operatorname{cl}R(U)$ とおく。$P\subseteq V^0$ なので $R(U)\cap Z=U$。
  6. （$R(U)$ は開）$R(U)\setminus Z$ の点は、開集合 $P\subseteq R(U)$ に含まれる。$x\in U$ では、$U=Z\cap O$（$O$ は $X$ の開集合）とし、4 の $H'$ をとる。$y\in H'\cap O$ が $Z$ にあれば $y\in U$。$y\in V^0$ なら $y$ はある $P\in\mathcal V$ に含まれ、$a_P\in O\cap Z=U$ なので $y\in R(U)$。よって $H'\cap O\subseteq R(U)$。
  7. ((ii)) $O:=X\setminus\operatorname{cl}S$ に 4 を使い、$N:=H'\cap O$ とする。$R(U)\cap Z=U\subseteq S$ は $O$ と交わらない。$P$ が $N$ と交われば $a_P\in O$ なので $a_P\notin U$。よって $N\cap R(U)=\emptyset$ で、$N$ は開だから $N\cap e(U)=\emptyset$。$S=U$ とすれば $e(U)\cap Z\subseteq\operatorname{cl}_ZU$ で、逆の包含は (i) から明らか（$U\subseteq R(U)$ で閉包をとる）。
  8. ((iii)) $J$ を添字の部分集合、$x\notin\bigcup_Je(U_i)$ とする。$\bigcup_JR(U_i)$ と交わらない $x$ の近傍を作ればよい。
     - $x\in V^0$：$x$ の開近傍 $N\subseteq V^0$ で、$\mathcal V$ の有限個の元 $P_1,\dots,P_m$ とだけ交わるものをとる。$N\cap R(U_i)=\bigcup\{N\cap P_l:a_{P_l}\in U_i\}$ は高々 $2^m$ 通り。各通りに代表の $i$ を 1 つ選び、$N\setminus e(U_i)$ の有限個の共通部分をとればよい。
     - $x\in Z$：$x\notin\operatorname{cl}_ZU_i$（$i\in J$）で、CP より $\bigcup_J\operatorname{cl}_ZU_i$ は閉。よって $x\notin\operatorname{cl}S$、$S:=\bigcup_JU_i$。(ii) の $N$ が求めるもの。∎

### D-L3（(E) を持つ閉部分空間に沿う膨張作用素）
- 主張: $X$ を $M_3$ 空間、$Z\subseteq X$ を閉集合で部分空間が (E) を持つもの、$\mathcal D=\{D_j\}_{j\in\Lambda}$ を $X$ の閉 CP 族とする。$\mathfrak F$ を $X$ の閉集合全体とする。このとき $M(j,F)\subseteq X$（$j\in\Lambda$、$F\in\mathfrak F$）で次を満たすものがある。
  (a) $M(j,F)\cap F=\emptyset$。
  (b) $(D_j\cap Z)\setminus F\subseteq\operatorname{int}M(j,F)$。
  (c) $\{D_j\cup M(j,F)\}_{(j,F)\in\Lambda\times\mathfrak F}$ は閉 CP 族。
  (d) $M(j,F)\cap Z\subseteq\operatorname{cl}\operatorname{int}M(j,F)$。
- 依存: [D-L2]、[L-0007]、(V1)〜(V3)
- 証明:
  1. $Z=\emptyset$ なら $M:=\emptyset$ でよい。以下 $Z\ne\emptyset$。
  2. $n,m\in\mathbb N$ に $H_{nm}(F):=V_m(\operatorname{cl}V_n(F))$、$D'_{jFnm}:=(D_j\cap Z)\setminus H_{nm}(F)$ とおく。
  3. **固定した $(n,m)$ で $\{D'_{jFnm}\}_{(j,F)}$ は閉 CP 族。** 各元は閉。$J\subseteq\Lambda\times\mathfrak F$、$x\notin\bigcup_JD'$ とする。$N:=V_m(x)\setminus\bigcup\{D_j:x\notin D_j\}$ は $x$ の開近傍（$\mathcal D$ が CP）。$(j,F)\in J$ で $x\notin D_j$ なら $N\cap D_j=\emptyset$。$x\in D_j$ で $x\in Z$ なら、$x\notin D'$ より $x\in H_{nm}(F)$ なので、(V2) より $V_m(x)\subseteq H_{nm}(F)$、したがって $N\cap D'=\emptyset$。$x\notin Z$ の場合は、$N\setminus Z$ をとれば全ての $D'$（$\subseteq Z$）と交わらない。
  4. $Z$ の開集合 $W'_{jFnm}:=Z\cap(X\setminus\operatorname{cl}V_n(F))\cap V_{n+m}(D_j\cap Z)$ は $D'_{jFnm}$ を含む（$\operatorname{cl}V_n(F)\subseteq H_{nm}(F)$ と $D_j\cap Z\subseteq V_{n+m}(D_j\cap Z)$）。
  5. 固定した $(n,m)$ ごとに、$Z$ の (E) を族 $\{D'_{jFnm}\}_{(j,F)}$ と $\{W'_{jFnm}\}$ に使い、正則閉の CP 族 $\{C_{jFnm}\}$ を得る。$U_{jFnm}:=\operatorname{int}_ZC_{jFnm}$ とおくと $\operatorname{cl}_ZU_{jFnm}=C_{jFnm}$。D-L2(iii) より $\{e(U_{jFnm})\}_{(j,F)}$ は閉 CP 族。
  6. $\Omega_s:=G(Z,s)$（[L-0007]。開で $s$ について減少し、$\bigcap_s\operatorname{cl}\Omega_s=Z$）として
     $$T_{nm}(j,F):=\bigl(e(U_{jFnm})\cap\operatorname{cl}\Omega_{n+m}\bigr)\setminus V_n(F),\qquad M(j,F):=\bigcup_{n,m}T_{nm}(j,F).$$
     各 $T_{nm}$ は閉。
  7. ((a)) $F\subseteq V_n(F)$。
  8. ((b)) $y\in(D_j\cap Z)\setminus F$ とする。(V3) より $y\notin\operatorname{cl}V_n(F)$ となる $n$ があり、さらに閉集合 $\operatorname{cl}V_n(F)$ に (V3) を使って $y\notin\operatorname{cl}H_{nm}(F)$ となる $m$ がある。よって $y\in D'_{jFnm}\subseteq U_{jFnm}$。開集合 $(R(U_{jFnm})\cap\Omega_{n+m})\setminus\operatorname{cl}V_n(F)$ は $y$ を含み、$T_{nm}(j,F)$ に含まれる。
  9. ((d)) $y\in T_{nm}(j,F)\cap Z$ とする。D-L2(ii) より $y\in e(U)\cap Z=\operatorname{cl}_ZU=C_{jFnm}\subseteq W'$ なので $y\notin\operatorname{cl}V_n(F)$。$y$ の任意の開近傍 $O$ に対し、$(O\cap\Omega_{n+m})\setminus\operatorname{cl}V_n(F)$ は $y$ の開近傍で、$U\subseteq R(U)$ の点を含む。よって $O$ は開集合 $(R(U)\cap\Omega_{n+m})\setminus\operatorname{cl}V_n(F)\subseteq T_{nm}$ と交わる。
  10. ((c)) $J\subseteq\Lambda\times\mathfrak F$、全ての $(j,F)\in J$ で $x\notin D_j\cup M(j,F)$ とする。$E:=\bigcup_JD_j$ は閉（CP）で $x\notin E$。$X\setminus E$ は全ての $D_j$ と交わらないので、残りは $\bigcup_JM(j,F)$ を避ける近傍である。(V3) より $x\notin\operatorname{cl}V_{s_0}(E)$ となる $s_0$ をとる。$x\notin Z$ なら $x\notin\operatorname{cl}\Omega_{s_1}$ となる $s_1$ をとり、$x\in Z$ なら $s_1:=0$。$s:=\max(s_0,s_1)$。
  11. （$n+m\ge s$）$x\notin Z$：$T_{nm}\subseteq\operatorname{cl}\Omega_{n+m}\subseteq\operatorname{cl}\Omega_{s_1}$ なので $X\setminus\operatorname{cl}\Omega_{s_1}$ が避ける。$x\in Z$：$U_{jFnm}\subseteq V_{n+m}(D_j\cap Z)\cap Z\subseteq V_{s_0}(E)\cap Z=:S$ で $x\notin\operatorname{cl}S$。D-L2(ii) の $N$ が、これら全ての $e(U_{jFnm})$ を避ける。
  12. （$n+m<s$、有限個の $(n,m)$）各 $(n,m)$ について：$x\notin\operatorname{cl}\Omega_{n+m}$ なら $X\setminus\operatorname{cl}\Omega_{n+m}$ がよい。$x\in\operatorname{cl}\Omega_{n+m}$ のとき、$J_1:=\{(j,F)\in J:x\notin e(U_{jFnm})\}$ については $X\setminus\bigcup_{J_1}e(U_{jFnm})$（開、5 の CP 性）。残りの $(j,F)$ では $x\in e(U)\cap\operatorname{cl}\Omega_{n+m}$ かつ $x\notin T_{nm}$ なので $x\in V_n(F)$。(V2) より $V_n(x)\subseteq V_n(F)$ で、$V_n(x)$ は $T_{nm}(j,F)$ と交わらない。
  13. 10〜12 の有限個の開近傍の共通部分が求めるものである。1 点の $J$ から各 $D_j\cup M(j,F)$ の閉性も出る。∎

### D-L4（(E) の可算閉和定理）
- 主張: $X$ を $M_3$ 空間、$X=\bigcup_{k\in\mathbb N}Y_k$、各 $Y_k$ は閉で (E) を持つとする。このとき $X$ は (E) を持つ。
- 依存: [D-L3]、[L-0263](1)、[L-0013]
- 証明（[L-0264](1) の再帰を、族に依存する作用素で書き直す）:
  1. $\{D_i\}_{i\in I}$ を閉 CP 族、$W_i\supseteq D_i$ を開とする。正規性（[L-0013]）で開集合 $U_i$ を $D_i\subseteq U_i\subseteq\operatorname{cl}U_i\subseteq W_i$ ととる。
  2. 各値を無限回とる $\varepsilon:\mathbb N\to\mathbb N$ をとり $Z_k:=Y_{\varepsilon(k)}$。$\mu$ を [L-0263](1) の写像とする（$x\in\mu(x,O)\subseteq O$、$\mu(x,O)\cap\mu(y,O')\ne\emptyset\Rightarrow x\in O'$ または $y\in O$）。
  3. $\Lambda_0:=I$、$D^0_i:=D_i$。閉 CP 族 $\mathcal D_k=\{D^k_\lambda\}_{\lambda\in\Lambda_k}$ があれば、D-L3（$Z=Z_k$、$\mathcal D=\mathcal D_k$）の $M_k$ をとり、$\Lambda_{k+1}:=\Lambda_k\times\mathfrak F$、$D^{k+1}_{(\lambda,F)}:=D^k_\lambda\cup M_k(\lambda,F)$ とする。D-L3(c) より $\mathcal D_{k+1}$ は閉 CP 族。
  4. $N_k(x):=X\setminus\bigcup\{D^{k+1}_\lambda:x\notin D^{k+1}_\lambda\}$ は $x$ の開近傍で、$i$ によらない。
  5. $i\in I$ ごとに $\lambda_0:=i$、$E_0:=X\setminus\operatorname{cl}U_i$、$\lambda_{k+1}:=(\lambda_k,\operatorname{cl}E_k)$、$D_k:=D^k_{\lambda_k}$、
     $E_{k+1}:=E_k\cup\bigcup_{x\in Z_k\setminus D_{k+1}}\mu(x,N_k(x))$。$D_k$ は閉、$E_k$ は開で、ともに増大する。
  6. (I1) $D_k\cap E_k=\emptyset$。$k=0$ は $D_i\subseteq U_i$ による。帰納：D-L3(a) より $M_k(\lambda_k,\operatorname{cl}E_k)\cap\operatorname{cl}E_k=\emptyset$ なので $D_{k+1}\cap E_k=\emptyset$。$x\in Z_k\setminus D_{k+1}$ なら $N_k(x)\cap D_{k+1}=\emptyset$。
  7. （鍵）$y\in D_{k+1}\cap\operatorname{cl}E_{k+1}$ かつ $y\notin\operatorname{cl}E_k$ なら、$y\in Z_k\setminus D_k$。
     $y\in\operatorname{cl}\bigcup_{x\in Z_k\setminus D_{k+1}}\mu(x,N_k(x))$。$H:=\operatorname{cl}(Z_k\setminus D_{k+1})\subseteq Z_k$。$y\notin H$ なら、$\mu(y,X\setminus H)$ がある $\mu(x,N_k(x))$ と交わり、$y\in N_k(x)$（$y\in D_{k+1}$ に反する）か $x\in X\setminus H$（$x\in H$ に反する）。よって $y\in Z_k$。$y\in D_k$ なら、D-L3(b) より $y\in\operatorname{int}M_k\subseteq\operatorname{int}D_{k+1}$ で、6 より $\operatorname{int}D_{k+1}$ は $E_{k+1}$ と交わらず、$y\in\operatorname{cl}E_{k+1}$ に反する。
  8. (I2) $D_k\cap\operatorname{cl}E_k\subseteq\operatorname{cl}\operatorname{int}D_k$。$k=0$：$E_0$ は開集合 $U_i$ と交わらないので左辺は空。帰納：$y\in D_{k+1}\cap\operatorname{cl}E_{k+1}$。$y\in\operatorname{cl}E_k$ なら D-L3(a) より $y\in D_k$ で、帰納法の仮定。$y\notin\operatorname{cl}E_k$ なら 7 より $y\in M_k\cap Z_k$ で、D-L3(d)。
  9. $C_i:=\bigcup_kD_k$、$E:=\bigcup_kE_k$。単調性と (I1) より交わらない。$x\notin C_i$ なら、$x\in Z_k$ となる**どの** $k$ でも $x\in Z_k\setminus D_{k+1}$ なので $x\in\mu(x,N_k(x))\subseteq E$。よって $E=X\setminus C_i$、$C_i$ は閉。$E_0\subseteq E$ より $C_i\subseteq\operatorname{cl}U_i\subseteq W_i$。
  10. ($D_i\subseteq\operatorname{int}C_i$) 全ての $k$ で $D_0\cap\operatorname{cl}E_k=\emptyset$。$k=0$ は 8 と同じ。帰納：$y\in D_0\cap\operatorname{cl}E_{k+1}$ なら $y\notin\operatorname{cl}E_k$、$y\in D_{k+1}$ なので、7 より $y\notin D_k$ となり $D_0\subseteq D_k$ に反する。そこで $y\in D_0$ と $y\in Z_k$ となる $k$ をとると、D-L3(b) より $y\in\operatorname{int}M_k\subseteq\operatorname{int}C_i$。
  11. (正則閉) $x\in D_m$ とし、$n\ge m$ で $x\in Z_n$ とする。$x\in\operatorname{cl}E_n$ なら (I2) より $x\in\operatorname{cl}\operatorname{int}D_n$。$x\notin\operatorname{cl}E_n$ なら D-L3(b) より $x\in\operatorname{int}D_{n+1}$。
  12. (CP) $J\subseteq I$、全ての $i\in J$ で $x\notin C_i$ とする。$k$ を $x\in Z_k$ となる最小の数とする（$i$ によらない）。9 より $\mu(x,N_k(x))\subseteq X\setminus C_i$。$\mu(x,N_k(x))$ は $i$ によらない $x$ の開近傍である。∎

### D-L5（(P) なら (E)）
- 主張: (P) を持つ $M_3$ 空間 $X$ は (E) を持つ。
- 依存: [L-0002]、[L-0005]、[L-0007]、[L-0013]、[L-0024]、[L-0050]、[L-0186]、[L-0297]、[L-0390]、[L-0391]、[L-0392]、[L-0393]、[L-0396]
- 証明: 手順 2〜13 は [L-0397] の証明の組み立てと同じで、そこでの「1 個の閉集合の近傍基」を任意の閉 CP 族 $\mathcal A$ に変えたものである。台帳の主張文にない内容なので、全て書く。
  0. $\{D_i\}$ を閉 CP 族、$W_i\supseteq D_i$ を開とする。[L-0392]（$M=\emptyset$、$\mathcal B=\{D_i\}$）より、各 $D_i$ の閉近傍基 $\mathcal W(D_i)$（元の内部は $D_i$ を含む）で、和 $\mathcal A:=\bigcup_i\mathcal W(D_i)$ が閉 CP 族であるものがある。各 $i$ で $A^2_i\in\mathcal W(D_i)$ を $A^2_i\subseteq W_i$ ととり、$A^1_i\in\mathcal W(D_i)$ を $A^1_i\subseteq\operatorname{int}A^2_i$ ととる。
  1. **示すこと**：正則閉集合の CP 族 $\mathcal Q$ で、$B_1,B_2\in\mathcal A$、$B_1\subseteq\operatorname{int}B_2$ の全ての対に $Q\in\mathcal Q$、$B_1\subseteq Q\subseteq B_2$ があるもの。これがあれば、$C_i:=$（$(A^1_i,A^2_i)$ に対する $Q$）は $D_i\subseteq\operatorname{int}A^1_i\subseteq\operatorname{int}C_i$、$C_i\subseteq W_i$、正則閉、CP（$\mathcal Q$ の元の繰り返しを許す部分族）で、(E) が出る。
  2. [L-0050] を $\mathcal A$ に使い、閉被覆の層 $\mathcal F(n)$（$n\ge1$、各層は離散）で、タイル $F$ と $A\in\mathcal A$ に $F\cap A\ne\emptyset\Rightarrow F\subseteq A$ となるものをとる。$X'(n):=\bigcup\mathcal F(n)\setminus\bigcup_{k<n}\bigcup\mathcal F(k)$ は $X$ の分割で、$X'_{\le n}=\bigcup_{k\le n}\bigcup\mathcal F(k)$ は閉。$Z(n):=\operatorname{int}X'(n)$、$Z:=\bigcup_nZ(n)$、$Y:=X\setminus\operatorname{cl}Z$、$X(n):=X'(n)\cap Y$。
  3. $Y$ は開なので $M_3$（[L-0005]）で (P) を持つ（[L-0002]、[L-0297]）。$\{X(n)\}$ は $Y$ の分割で、$X_{\le n}=X'_{\le n}\cap Y$ は $Y$ で閉。$x\in X(n)$ の開近傍 $N\subseteq Y$ が $\bigcup_{t>n}X(t)$ と交わらなければ、$N\setminus X'_{\le n-1}$（$X'_{\le0}:=\emptyset$）は $X'(n)$ に含まれる $x$ の開近傍なので $x\in Z(n)$ となり、$x\in Y$ に反する。よって $X(n)\subseteq\operatorname{cl}_Y(Y\setminus X_{\le n})$。
  4. $\operatorname{cl}Z$ は開集合の閉包なので (P) を持つ $M_3$ 空間（[L-0297]、[L-0005]）。$M_0:=\operatorname{cl}Z\setminus Z$ は $\operatorname{cl}Z$ で閉、補集合は稠密。$\{A\cap M_0:A\in\mathcal A\}$ は閉 CP 族なので、$\operatorname{cl}Z$ で [L-0393] を使い族 $\mathcal V(A\cap M_0)$ を得る。
  5. $\Delta:=\{(B_1,B_2)\in\mathcal A^2:B_1\subseteq\operatorname{int}B_2\}$。$\delta\in\Delta$ に、[L-0393](iii) で $W_1\in\mathcal V(B_1\cap M_0)$ を $W_1\subseteq\operatorname{int}B_2\cap\operatorname{cl}Z$ と選び、$E(\delta):=(B_1\cap\operatorname{cl}Z)\cup W_1$。$\{E(\delta)\}$ は閉 CP 族（$\mathcal A$ と $\bigcup\mathcal V$ の CP 性）、$E(\delta)\subseteq\operatorname{cl}Z\cap\operatorname{int}B_2$、$E(\delta)\cap M_0=W_1\cap M_0$。
  6. [L-0186]（$S=\operatorname{cl}Z$）より、閉離散集合 $D_n$（$n\in\mathbb N$。順に前の和を除いて互いに素にする）の和 $D\subseteq\operatorname{cl}Z$ で、全ての $\delta$ で $\operatorname{cl}(E(\delta)\cap D)=E(\delta)$ となるものがある。
  7. $p\in D_n\cap Z$ に対し、$p\in Z(m)$ となる $m$ と $p\in F\in\mathcal F(m)$ は一意。$V(p):=F\cap Z(m)=Z(m)\setminus\bigcup(\mathcal F(m)\setminus\{F\})$ は開。[L-0024] で $D_n$ の点の離散開拡大 $U(p)$ をとり、正則性で開集合 $O(p)$ を $p\in O(p)\subseteq\operatorname{cl}O(p)\subseteq U(p)\cap G(\{p\},n)\cap V(p)$ ととる（$G$ は [L-0007]）。
  8. $R(\delta):=E(\delta)\cup\bigcup\{\operatorname{cl}O(p):p\in D\cap Z\cap E(\delta)\}$。$\{R(\delta)\}$ は閉 CP 族：任意の部分和は、閉集合 $K=\bigcup E(\delta_\alpha)$ と、$p\in K$ なる点のいくつかの $\operatorname{cl}O(p)$ の和で、[L-0390]（$F_p=\{p\}$、$U_p=U(p)$、$H_p=\operatorname{cl}O(p)$）より閉。
  9. $B_1\cap\operatorname{cl}Z\subseteq R(\delta)\subseteq\operatorname{cl}Z\cap B_2$。左は定義。右：$E(\delta)$ は 5。$p\in D\cap Z\cap E(\delta)$ なら $p\in B_2$ なので、$p$ のタイル $F$ は $F\subseteq B_2$、かつ $\operatorname{cl}O(p)\subseteq V(p)\subseteq F\cap Z$。
  10. $R(\delta)$ は正則閉：$\operatorname{cl}O(p)\subseteq\operatorname{cl}\operatorname{int}R(\delta)$ は明らか（$O(p)$ は開で $R(\delta)$ 内）。$E(\delta)=\operatorname{cl}(E(\delta)\cap D)$ なので、$q\in E(\delta)\cap D$ を調べればよい。$q\in Z$ なら $q\in O(q)$。$q\in M_0$ なら $q\in W_1\cap M_0$ で、[L-0393](ii) より $q\in\operatorname{cl}\operatorname{int}_{\operatorname{cl}Z}W_1$。$\operatorname{int}_{\operatorname{cl}Z}W_1=N\cap\operatorname{cl}Z$（$N$ は $X$ の開集合）と書くと、$N\cap Z$ は開で $W_1\subseteq R(\delta)$ に含まれ、$q\in\operatorname{cl}(N\cap\operatorname{cl}Z)\subseteq\operatorname{cl}(N\cap Z)$。
  11. [L-0396] を $Y$、分割 $\{X(n)\}$、閉 CP 族 $\{A\cap Y:A\in\mathcal A\}$ に使い、族 $\mathcal Y(A\cap Y)$（$Y$ で正則閉、全体は $Y$ で CP、内部は $A\cap Y$ を含む、近傍基）を得る。$T$ を閉集合 $\operatorname{cl}Z$ に対する [L-0391] の作用素とする。
      $$\mathcal Q:=\{W\cup R(\delta):\delta=(B_1,B_2)\in\Delta,\ W\in\mathcal Y(B_1\cap Y),\ W\cap\operatorname{cl}T(X\setminus B_1)=\emptyset\}.$$
  12. $\mathcal Q$ は閉 CP 族：部分和 $S=\bigcup(W_\alpha\cup R(\delta_\alpha))$ をとる。$\bigcup R(\delta_\alpha)$ は閉、$\bigcup W_\alpha$ は $Y$ で閉なので、不足する閉包点は $\operatorname{cl}Z$ にしかない。$x\in\operatorname{cl}Z\setminus\bigcup R(\delta_\alpha)$ なら、9 より $x\notin K_1:=\bigcup B_1^\alpha$（閉）。$T(O)\cap\operatorname{cl}Z=O\cap\operatorname{cl}Z$ より $T(X\setminus K_1)$ は $x$ の開近傍で、単調性より $T(X\setminus B_1^\alpha)$ に含まれ、どの $W_\alpha$ とも交わらない。よって $T(X\setminus K_1)\setminus\bigcup R(\delta_\alpha)$ は $S$ と交わらない。
  13. 各 $Q=W\cup R(\delta)$ は正則閉：$Y$ が開なので $W\subseteq\operatorname{cl}\operatorname{int}W$。10 と 12 と合わせる。
  14. $\delta=(B_1,B_2)\in\Delta$ を固定する。$U:=(\operatorname{int}B_2\cap Y)\setminus\operatorname{cl}T(X\setminus B_1)$ は開。$y\in B_1\cap Y$ が $\operatorname{cl}T(X\setminus B_1)$ にあれば、[L-0391](c) より $y\in X\setminus B_1$ となり矛盾するので、$B_1\cap Y\subseteq U$。$W\in\mathcal Y(B_1\cap Y)$ を $W\subseteq U$ ととれば $Q:=W\cup R(\delta)\in\mathcal Q$。$B_1\cap Y\subseteq W$ と 9 より $B_1\subseteq Q\subseteq B_2$。これで 1 が示された。∎

### D-L6（標的の否定：反例はない）
- 主張: $X$ を $M_3$ 空間、$X=\bigcup_{n\in\mathbb N}F_n$、各 $F_n$ は閉で、部分空間として (P) を持つとする。このとき $X$ は (E) を持ち、$M_1$ である。とくに、各 $F_n$ が FU、逐次、k、WAP のどれかであればよい。
- 依存: [D-L1]、[D-L4]、[D-L5]、[L-0005]、[L-0432]、[L-0433]
- 証明:
  1. $F_n$ は $M_3$（[L-0005]）。(P) を持つので D-L5 より (E)。D-L4 より $X$ は (E)。D-L1 より $M_1$。
  2. 「とくに」：$F_n$ が FU、逐次、k のどれかなら [L-0433] より WAP。WAP な $M_3$ は [L-0432] より (P) を持つ。∎

### D-L7（$M_3$ の可算積）
- 主張: $X_k$（$k\in\mathbb N$）が $M_3$ なら $P=\prod_kX_k$ は $M_3$。
- 依存: [L-0007]
- 証明:
  1. $P$ は $T_1$。空なら自明。$G_k$ を $X_k$ の [L-0007] の写像とし、$g(n,z):=\prod_{k<n}G_k(\{z_k\},n)\times\prod_{k\ge n}X_k$（$z$ の開近傍）。
  2. $K\subseteq P$ 閉、$x\notin K$。$K$ と交わらない基本近傍 $\prod_{k<m}O_k\times\prod_{k\ge m}X_k$ をとる。[L-0007](4) より、各 $k<m$ で $n_k$ と $x_k$ の開近傍 $N_k$ があり、$N_k\cap G_k(\{t\},n_k)=\emptyset$（全ての $t\in X_k\setminus O_k$）。$n\ge\max(m,n_k)$ とする。
  3. $z\in K$ はある $k<m$ で $z_k\notin O_k$ なので、$G_k(\{z_k\},n)\subseteq G_k(\{z_k\},n_k)$ は $N_k$ と交わらない。よって $\prod_{k<m}N_k\times\dots$ は全ての $g(n,z)$（$z\in K$）と交わらない。
  4. $G(K,n):=\bigcup_{z\in K}g(n,z)$ は開で $K$ を含み、$K$ について単調で、$x\notin K$ ならある $n$ で $x\notin\operatorname{cl}G(K,n)$。開集合 $O$ に $O_n:=P\setminus\operatorname{cl}G(P\setminus O,n)$ とおくと、$O=\bigcup O_n=\bigcup\operatorname{cl}O_n$ で単調。∎

### D-L8（可算な非 WAP の $M_3$ 空間 $Y$）
- 主張: 次の $Y=\mathbb Q\times\{0,1\}$ は可算な $M_3$ 空間で WAP でない。$(x,1)$ は孤立点、$(x,0)$ の基本近傍は $W(U,N):=(U\times\{0\})\cup((U\setminus N)\times\{1\})$（$U$ は $x$ の $\mathbb Q$ での開近傍、$N\subseteq\mathbb Q$ は疎（nowhere dense））。（X-0148 の例。行き止まりの記録は前提にできないので証明する。）
- 依存: なし
- 証明:
  1. $W(U,N)\cap W(U',N')=W(U\cap U',N\cup N')$ なので開基になる。Hausdorff である。
  2. $K\subseteq Y$ 閉、$K_0:=\{x:(x,0)\in K\}$、$\mathbb Q=\{q_0,q_1,\dots\}$、$B(K_0,r)$ は $\mathbb Q$ の $r$ 近傍（$B(\emptyset,r)=\emptyset$）。
     $G(K,n):=K\cup\bigl[(B(K_0,2^{-n})\times\{0,1\})\setminus\{(q_j,1):j\le n,\ (q_j,1)\notin K\}\bigr]$。
     開である（$(w,0)$ では $w\in B(K_0,2^{-n})$ で、$N=\{q_0,\dots,q_n\}$ の $W$ が入る）。$K$ を含み、$K$ について単調。
  3. $p\notin K$ とする。$p=(q_j,1)$ なら $n\ge j$ で $p\notin G(K,n)$ で、$p$ は孤立。$p=(x,0)$ なら、$W(U,N)\cap K=\emptyset$ で $U=B(x,r)$ としてよい。$2^{-n}<r/2$ なら $B(x,r/2)\cap B(K_0,2^{-n})=\emptyset$（$K_0\cap U=\emptyset$ による）なので $W(B(x,r/2),N)\cap G(K,n)=\emptyset$。
  4. D-L7 の手順 4 と同じ式で層化が得られる。よって $Y$ は $M_3$。
  5. $I:=\mathbb Q\times\{1\}$ は稠密で閉でない。$F=E\times\{1\}\subseteq I$ をとる。$(x,0)\in\operatorname{cl}F$ は「$x$ の全ての開近傍 $U$ で $E\cap U$ が疎でない」と同値（疎なら $N:=E\cap U$ とする）。$E$ が疎なら $F$ は閉。疎でなければ、$E$ はある区間で稠密なので、$\operatorname{cl}F\setminus F$ は無限個の点を含む。よって $\operatorname{cl}F=F\cup\{p\}$、$p\notin F$ となる $F\subseteq I$ はない。$Y$ は WAP でない。∎

### D-L9（第一可算な非距離化可能 $M_3$ 空間 $S$）
- 主張: $D:=\{(a2^{-k},2^{-k}):a\in\mathbb Z,k\ge1\}$、$S:=(\mathbb R\times\{0\})\cup D$ とする。$D$ の点は孤立、$x\in\mathbb R$（点 $(x,0)$）の基本近傍は $B_n(x):=\{(u,0):|u-x|<1/n\}\cup\{(s,t)\in D:|s-x|<1/n,\ t<|s-x|/n\}$（$n\ge1$）。このとき $S$ は第一可算な $M_3$ 空間で、$D$ は稠密、$S$ は距離化可能でない。
- 依存: なし
- 証明:
  1. （開基）$u\ne x$、$(u,0)\in B_n(x)$ とする。$1/m\le\min(|u-x|/(2n),\,|u-x|/2,\,1/n-|u-x|)$ をとる。$(s,t)\in B_m(u)\cap D$ なら $t<1/m^2\le1/m\le|u-x|/(2n)\le|s-x|/n$、$|s-x|<1/n$。よって $B_m(u)\subseteq B_n(x)$。$B_n(x)$ は減少する。Hausdorff と第一可算は明らかに定義から出る（異なる 2 点は、半径を距離の半分以下にすれば分かれる。$D$ の点は孤立）。
  2. （稠密）各 $x,n$ で、十分大きい $k$ と $|a2^{-k}-x|\in[(n+1)2^{-k},(n+2)2^{-k}]$ となる $a$ をとれば、その点は $B_n(x)$ にある。
  3. （$M_3$）閉集合 $K$ に $G(K,n):=(K\cap D)\cup\bigcup_{(z,0)\in K}B_n(z)$。開、$K$ を含み単調。$d=(s,t)\notin K$ は、$d\in B_n(z)$ なら $t<1/n^2$ なので、大きい $n$ で $d\notin G(K,n)$（$d$ は孤立）。$(x,0)\notin K$ なら $B_m(x)\cap K=\emptyset$ とし、$n,k\ge2m$ とする。$(z,0)\in K$ は $|z-x|\ge1/m$ なので、第 1 座標を比べて $B_k(x)\cap B_n(z)=\emptyset$。よって $B_k(x)\cap G(K,n)=\emptyset$。D-L7 の手順 4 と同じく $M_3$。
  4. （非距離化）$S$ は可分。距離化可能なら可算開基 $\{O_j\}$ がある。各 $x\in\mathbb R$ に $j,m$ を $x\in B_m(x)\subseteq O_j\subseteq B_1(x)$ ととる。非可算個の $x$ で $(j,m)$ が共通なので、$x\ne x'$、$|x-x'|<1/(2m)$ でそうなるものがある。大きい $k$ と $|a2^{-k}-x|\le2^{-k-1}$ となる $a$ をとり、$d=(s,t)=(a2^{-k},2^{-k})$ とする。$t>|s-x|$ なので $d\notin B_1(x)$。一方 $|x-x'|/2\le|s-x'|<1/m$、$t<|x-x'|/(2m)\le|s-x'|/m$ なので $d\in B_m(x')$。これは $B_m(x')\subseteq O_j\subseteq B_1(x)$ に反する。∎

### D-L10（P4-M）
- 主張: $e:=(0,0)\in Y$、$\Sigma:=\{y\in Y^{\mathbb N}:\text{有限個の }k\text{ を除き }y_k=e\}$、$H:=S^{\mathbb N}$、$X:=\Sigma\times H$ とする。$X$ は $M_3$ 空間で、可算個の閉 FU 部分空間の和であり、空でない開部分空間 $O$ はどれも、WAP でなく、距離化可能な閉部分空間の可算和でもない。
- 依存: [D-L6]、[D-L7]、[D-L8]、[D-L9]、[L-0005]
- 証明:
  1. $\Sigma$ は $Y^{\mathbb N}$ の部分空間なので $M_3$（D-L7、[L-0005]）。$H$ は $M_3$（D-L7、D-L9）。$X$ は 2 個の積で $M_3$（D-L7。残りの因子は 1 点）。
  2. $\Sigma$ は可算で $T_1$、$H$ は第一可算なので、$X=\bigcup_{\sigma\in\Sigma}\{\sigma\}\times H$ は可算個の閉 FU（第一可算）部分空間の和。
  3. （$H$ は Baire）$G_j$ を稠密開、$V\ne\emptyset$ を開とする。$D$ は $S$ の稠密な開離散集合なので、$V\cap G_0$ は、有限個の座標を $D$ の 1 点に固定した基本開集合 $V_0$ を含む。順に同じ形の $V_{j+1}\subseteq V_j\cap G_{j+1}$ を、固定座標が座標 $0,\dots,j$ を含むようにとる。固定した値を並べた点は全ての $V_j$ に属するので、$V\cap\bigcap_jG_j\ne\emptyset$。
  4. $O\ne\emptyset$ を開集合とする。$O\supseteq U\times V$（$U\subseteq\Sigma$ は最初の $m$ 座標を制限する基本開集合、$V\subseteq H$ は空でない基本開集合）。$y\in U$、$b\in V$ をとる。$C:=\{z\in\Sigma:z_k=y_k\ (k<m),\ z_k=e\ (k>m)\}$（第 $m$ 座標だけが自由）をとる。$C\times\{b\}\subseteq U\times V\subseteq O$ は $X$ で閉で、$Y$ と同相。
  5. （WAP でない）WAP は閉部分空間に遺伝する（$A$ が閉部分空間で閉でなければ全体でも閉でなく、$p$ と $F$ はその閉部分空間に入る）。$O$ が WAP なら $Y$ が WAP となり、D-L8 に反する。
  6. （$F_\sigma$-距離化可能でない）$O=\bigcup_jK_j$（$K_j$ は $O$ で閉で距離化可能）とする。$\{y\}\times V\cong V$ は Baire 空間 $H$ の開集合なので Baire。よって、ある $K_j\cap(\{y\}\times V)$ が内部を持ち、基本開集合 $\{y\}\times V'$ を含む。$V'$ は有限個の座標しか制限しないので、自由な座標に沿う $S$ の同相なコピーを含む。すると $S$ は距離化可能となり、D-L9 に反する。∎
## 目標の証明（または反例）
- **最終の標的**：$M_3$ 空間 $X=\bigcup F_n$（$F_n$ 閉で FU）で $M_1$ でないものは存在しない。D-L6 による。
- **P4-M**：D-L10 の $X=\Sigma\times S^{\mathbb N}$ が例である（達成）。D-L6 により $X$ は $M_1$ である。

副産物（ブリーフィングの小さな問い）：
- 「この形の非可算 $M_3$ で、どの空でない開部分空間も WAP でないもの」はある（D-L10。$H$ は非可算）。
- 「この形で $A_H(X)=\emptyset$ となる空でない空間」はない（D-L6 より $M_1$、[L-0281] より $K_H=\emptyset$）。

## 行き詰まった箇所（あれば）
標的と P4-M については無い。主定理に対して残るものは次のとおり。
- D-L4 により、(E) を持つ $M_3$ のクラスは閉部分空間の可算和で閉じる。一般の $M_3$ 空間が (E) を持つ閉部分空間の可算和で書けるかは分からない。
- 閉部分空間が「$M_1$」だけの可算和定理は、この草稿では示していない。足りないのは「$M_1$ 空間は (E) を持つ」（または (P) を持つ）。

## 探索の記録（短く）
- [L-0263](2) の局所有限タイルを $\sigma$-CP 開基に置き換える方法：大きい添字で、直径に当たる一様性が作れず、捨てた。添字を $(n,m)$ にして、作用素を閉 CP 族への (E) から作る形に変えた。
- Lašnev 片に限り、閉既約写像で (E) を移す方法：D-L5 で不要になったので捨てた。
- 延長の目標に任意の開集合 $N_i$ を使う定義：CP が $X\setminus Z$ で壊れるので、延長には目標を使わず、切り取り（$\operatorname{cl}\Omega_s$、$V_n(F)$）で制御した。
- 計算実験は行っていない。

## 形式化メモ
- D-L4 と D-L3 は集合論的には素直で、添字型は $\Lambda_{k+1}=\Lambda_k\times\{\text{閉集合}\}$ の再帰型になる。
- D-L2 はパラコンパクト性（[L-0025]、形式検証済み）と [L-0270]（形式検証済み）の上に書ける。
- D-L5 は [L-0391]〜[L-0396] の形式化が先に要る。
- 単独判定に出す候補は、D-L2〜D-L4（(E) の可算和定理）と D-L5、D-L6。D-L5 は [L-0397] を一般化したものなので、合格すれば [L-0397](a)〜(c) を含む。
