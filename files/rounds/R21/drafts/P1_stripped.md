# 草稿 R21-P1

## 結果の分類
部分結果

（標的「$A_H(Y)=\emptyset\Rightarrow R_Y(Y)=\emptyset$」の全体は証明していない。証明したのは、空間、または $\operatorname{cl}(K_H)$ が、局所的に閉距離化可能集合の可算和になる場合の排除である。）

## 目標（明示形）と SPEC との関係

- **割り当てられた主張（未証明）**：空でない $M_3$ 空間 $(Y,\tau)$ が $A_H(Y)=\emptyset$ を満たすならば $R_Y(Y)=\emptyset$。これは SPEC の肯定命題 $(P)$ の途中の補題であり、`[L-0192]`(3) の分岐 (i) を閉じるものである。
- **この草稿で証明すること**（位相空間が **$F_\sigma$-距離化可能**とは、閉集合の可算和 $\bigcup_{k\in\mathbb N}Y_k$ であって、各 $Y_k$ が部分空間位相で距離化可能であることをいう）：
  - **定理 A**（D-L5）：$F_\sigma$-距離化可能な $M_3$ 空間 $X$ では $C_{\mathrm{CP}}(X)=X$ であり、したがって `Proj.IsM1(X)`。
  - **定理 B**（D-L7）：任意の $M_3$ 空間 $X$ と、$W\cap\operatorname{cl}_X(K_H(X))\neq\emptyset$ を満たす任意の開集合 $W$ に対し、部分空間 $W\cap\operatorname{cl}_X(K_H(X))$ は $F_\sigma$-距離化可能でない。
  - **帰結**（D-L8）：$A_H(Y)=\emptyset$ の $M_3$ 空間 $Y$ の空でない開集合は $F_\sigma$-距離化可能でない。`[L-0252]`(2) と `[L-0246]`(1) の仮定を満たす空間は存在しない。
- SPEC との関係：定理 A は $(P)$ の特殊クラスでの成立であり、$(P)$ より真に弱い主張として扱う。定理 B は非 $M_1$ な $M_3$ 空間が持つべき必要条件である。

## 概略（5〜10行）

1. 点 $p$ の近傍 $U$ ごとに、閉集合の増大列 $D_k$ と開集合の増大列 $E_k$（$D_k\cap E_k=\emptyset$、$X\setminus U\subseteq E_0$）を作り、最後に $D:=\bigcup D_k$、$E:=\bigcup E_k$ とする。
2. 第 $k$ 段では閉距離化可能集合 $Z_k$ の点だけを処理する。$D_k\cap Z_k$ の点のうち $\operatorname{cl}E_k$ に属さないものには、$D$ 側で近傍を与える（D-L3 の作用素 $M$）。$Z_k\setminus D_{k+1}$ の点には、$U$ によらない近傍を $E$ 側で与える（単調正規作用素 $\mu$）。
3. $M$ は $U$ に依存する部分を CP 族の中に収める。ここで $Z_k$ の「直径が 0 に近づく局所有限被覆の列」と、$M_2$ 性から出る推移的近傍割当 $V_n$ を併用する。距離化可能性を使うのはここだけである。
4. 2 の $E$ 側の近傍が $U$ によらないので、$\{D^U\}_U$ は単一の閉 CP 族になる。
5. $E$ 側の近傍を加えても $D_k\cap\operatorname{cl}E_k\subseteq\operatorname{cl}\operatorname{int}D_k$ が保たれる。ここから $D^U$ は正則閉となり、$\{\operatorname{int}D^U\}$ が $p$ の単一 CP 開近傍基になる。
6. 定理 B は、定理 A を $W\cap\operatorname{cl}K_H(X)$ に適用し、検証済みの `[L-0243]`(b) に代入して得る。`[L-0243]`(3) の閉近傍基の仮定は、D-L3 から自動的に従う（D-L6）。

## 補題と証明

**共通の記法**。$\mathbb N=\{0,1,2,\dots\}$。$\operatorname{cl},\operatorname{int}$ は、添字がなければ $X$ でとる。添字付き族 $\{A_i\}_{i\in I}$ が CP（閉包保存）とは、すべての $J\subseteq I$ で $\operatorname{cl}\bigcup_{i\in J}A_i=\bigcup_{i\in J}\operatorname{cl}A_i$ となることをいう。各 $A_i$ が閉のとき、次と同値である。

> (CP′) 任意の $J\subseteq I$ と、$x\notin\bigcup_{i\in J}A_i$ である任意の $x\in X$ に対し、$x$ の開近傍で $\bigcup_{i\in J}A_i$ と交わらないものがある。

添字付き族が CP なら、その像である集合族も CP である（部分族の各元に添字を 1 つずつ選ぶ）。$C_{\mathrm{CP}}(X)$、$A_H(X)$、$K_H(X)=X\setminus A_H(X)$ は `[L-0184]` の定義による。選択公理は自由に使う。

### D-L1（$M_3$ 空間の点型単調正規作用素）
- 主張: $(X,\tau)$ を $M_3$ 空間とする。$x\in U\in\tau$ であるすべての対 $(x,U)$ に開集合 $\mu(x,U)$ を対応させる写像 $\mu$ が存在して、次を満たす。
  - (i) $x\in\mu(x,U)\subseteq U$。
  - (ii) $\mu(x,U)\cap\mu(y,V)\neq\emptyset$ ならば、$x\in V$ または $y\in U$。
- 依存: なし（`SPEC.md` §2.6 の定義のみ）
- 証明:
  1. $S$ を層化写像とし、$U_n:=\bigcup_{k\le n}S(U,k)$ とおく。$U_n$ は開で $n$ について増大し、$U\subseteq V$ なら $U_n\subseteq V_n$ である。閉包は有限和と交換するから $\operatorname{cl}U_n\subseteq U$、また $U=\bigcup_nU_n$ である。
  2. $x\in U$ に対し $n(x,U):=\min\{n:x\in U_n\}$ とおく。$n=n(x,U)$ として $\mu(x,U):=U_n\setminus\operatorname{cl}\bigl((X\setminus\{x\})_n\bigr)$ と定める（$T_1$ 性より $X\setminus\{x\}$ は開）。これは開集合である。$\operatorname{cl}((X\setminus\{x\})_n)\subseteq X\setminus\{x\}$ より $x\in\mu(x,U)$。よって (i)。
  3. (ii) の対偶を示す。$x\notin V$、$y\notin U$ かつ $w\in\mu(x,U)\cap\mu(y,V)$ と仮定する。$n:=n(x,U)$、$m:=n(y,V)$ とおく。主張は $(x,U)$ と $(y,V)$ の入れ替えで不変だから、$n\le m$ としてよい。$y\notin U$ より $U\subseteq X\setminus\{y\}$ なので、$w\in U_n\subseteq(X\setminus\{y\})_n\subseteq(X\setminus\{y\})_m$。これは $w\notin\operatorname{cl}((X\setminus\{y\})_m)$ に反する。∎

### D-L2（使う道具の固定）
- 主張: $(X,\tau)$ を $M_3$ 空間、$Z\subseteq X$ を空でない閉集合で、$(Z,\tau_Z)$ の位相が距離 $d$ から定まるものとする。$\mu$ は D-L1 のものとする。このとき次が存在する。
  - (1) 開近傍割当列 $\{V_n\}_{n\in\mathbb N}$（$x\in V_n(x)\in\tau$）で、(1a) $V_{n+1}(x)\subseteq V_n(x)$、(1b) $x'\in V_n(x)\Rightarrow V_n(x')\subseteq V_n(x)$、(1c) 任意の閉集合 $F$ と $y\notin F$ に対し、ある $n$ で $y\notin\operatorname{cl}V_n(F)$ を満たすもの。ここで $V_n(F):=\bigcup_{z\in F}V_n(z)$。
  - (2) 開集合の減少列 $\{\Omega_j\}_{j\in\mathbb N}$ で $Z\subseteq\Omega_j$、$\bigcap_j\operatorname{cl}\Omega_j=Z$ を満たすもの。
  - (3) 各 $j\in\mathbb N$ に対し、$Z$ の空でない相対開集合からなる添字付き被覆 $\{Q_{j\alpha}\}_{\alpha\in A_j}$ で、$Z$ で局所有限かつ $d$-直径が $2^{-j}$ 以下のもの。
  - (4) 各 $j\in\mathbb N$、$\alpha\in A_j$ に対し、開集合 $R_{j\alpha}\in\tau$ と $P_{j\alpha}:=\operatorname{cl}R_{j\alpha}$ で、次を満たすもの。
    - (4a) $R_{j\alpha}\cap Z=Q_{j\alpha}$、$P_{j\alpha}\cap Z=\operatorname{cl}Q_{j\alpha}$。
    - (4b) $P_{j\alpha}\subseteq\operatorname{cl}\Omega_j$。
    - (4c) 各 $j$ で $\{P_{j\alpha}\}_{\alpha\in A_j}$ は $X$ で局所有限。
    - (4d) $x\in B\subseteq Z$ で $B$ が $Z$ の相対開集合ならば、$x$ の開近傍 $O$ が存在し、$Q_{j\alpha}\cap B=\emptyset$ であるすべての $(j,\alpha)$ で $O\cap P_{j\alpha}=\emptyset$ となる。
- 依存: [D-L1], `[L-0002]`, `[L-0007]`, `[L-0025]`(b), `[L-0129]`(1), `[L-0146]`, [標準: A. H. Stone の定理（距離空間のパラコンパクト性）]
- 証明:
  1. (1)：`[L-0146]` より $X$ は $M_2$、`[L-0002]` より $T_3$。`[L-0129]`(1) の割当列がそのまま (1a)–(1c) を満たす。
  2. (2)：`[L-0007]` の $G$ で $\Omega_j:=G(Z,j)$ とおく（`[L-0007]`(1)(3)）。
  3. (3)：$Z$ を $d$-直径 $2^{-j}$ 以下の開集合で被覆し、[標準: Stone] で局所有限開精密化をとって空集合を除く。
  4. (4) の構成：$\widetilde Q_{j\alpha}:=\bigcup_{z\in Q_{j\alpha}}\mu\bigl(z,X\setminus(Z\setminus Q_{j\alpha})\bigr)$ とおく。$Z\setminus Q_{j\alpha}$ は $Z$ で閉、$Z$ は $X$ で閉だから、$X\setminus(Z\setminus Q_{j\alpha})$ は開で、$z\in Q_{j\alpha}$ を含む。
  5. $\{Q_{j\alpha}\}_\alpha$ は $X$ で局所有限である。実際、$x\notin Z$ では $X\setminus Z$ が、$x\in Z$ では $Z$ での近傍を $X$ の開集合に延ばしたものが、有限個としか交わらない。`[L-0025]`(b) より、局所有限な開集合族 $\{L_{j\alpha}\}_\alpha$ で $Q_{j\alpha}\subseteq L_{j\alpha}$ であるものがとれる。$R_{j\alpha}:=L_{j\alpha}\cap\Omega_j\cap\widetilde Q_{j\alpha}$ とおく。
  6. (4b) は $R_{j\alpha}\subseteq\Omega_j$ から従う。(4c)：開集合 $O$ について $O\cap\operatorname{cl}R\neq\emptyset\iff O\cap R\ne\emptyset$ なので、$\{L_{j\alpha}\}_\alpha$ の局所有限性から従う。
  7. (4d)：$O:=\mu(x,X\setminus(Z\setminus B))$ とおく（$Z\setminus B$ は $X$ で閉、$x\in B$）。$Q_{j\alpha}\cap B=\emptyset$ かつ $O\cap\widetilde Q_{j\alpha}\neq\emptyset$ とする。ある $z\in Q_{j\alpha}$ で $O\cap\mu(z,X\setminus(Z\setminus Q_{j\alpha}))\ne\emptyset$ なので、D-L1(ii) より $x\in X\setminus(Z\setminus Q_{j\alpha})$ または $z\in X\setminus(Z\setminus B)$。$x,z\in Z$ だから $x\in Q_{j\alpha}$ または $z\in B$ となり、どちらも $Q_{j\alpha}\cap B=\emptyset$ に反する（$x\in B$、$z\in Q_{j\alpha}$）。よって $O\cap R_{j\alpha}=\emptyset$ で、$O$ が開だから $O\cap P_{j\alpha}=\emptyset$。
  8. (4a)：$Q_{j\alpha}$ は $L_{j\alpha},\Omega_j,\widetilde Q_{j\alpha}$ のすべてに含まれる。また D-L1(i) より $\widetilde Q_{j\alpha}\cap Z\subseteq Q_{j\alpha}$。よって $R_{j\alpha}\cap Z=Q_{j\alpha}$ であり、$\operatorname{cl}Q_{j\alpha}\subseteq P_{j\alpha}\cap Z$（$Z$ は閉）。逆に $x\in Z\setminus\operatorname{cl}Q_{j\alpha}$ なら、$B:=Z\setminus\operatorname{cl}Q_{j\alpha}$ に (4d) を適用して $x\notin P_{j\alpha}$。∎

### D-L3（閉距離化可能集合に沿う CP 膨張作用素）
- 主張: $(X,\tau)$ を $M_3$ 空間、$Z\subseteq X$ を閉集合で $(Z,\tau_Z)$ が距離化可能なもの（$Z=\emptyset$ を許す）とする。$X$ の閉集合の対 $(D,F)$ すべてに集合 $M(D,F)\subseteq X$ を対応させる写像 $M$（$X$ と $Z$ だけに依存して固定される）が存在して、次を満たす。
  - (a) $M(D,F)\cap F=\emptyset$。
  - (b) $(D\cap Z)\setminus F\subseteq\operatorname{int}M(D,F)$。
  - (c) $\{(D_i,F_i)\}_{i\in I}$ が閉集合の対の任意の族で、$\{D_i\}_{i\in I}$ が CP ならば、$\{D_i\cup M(D_i,F_i)\}_{i\in I}$ は閉集合からなる CP 族である。
  - (d) $M(D,F)\cap Z\subseteq\operatorname{cl}\operatorname{int}M(D,F)$。
- 依存: [D-L2]
- 証明:
  1. $Z=\emptyset$ なら $M(D,F):=\emptyset$ とおく。(a)(b)(d) は自明で、(c) は $\{D_i\}$ の仮定そのものである。以下 $Z\neq\emptyset$ とし、D-L2 の道具を固定する。
  2. 定義：$\Sigma(D,F)$ を、$\operatorname{cl}Q_{j\alpha}\cap D\neq\emptyset$ かつ $\operatorname{cl}Q_{j\alpha}\cap\operatorname{cl}V_n(F)=\emptyset$ を満たす三つ組 $(j,\alpha,n)$（$j,n\in\mathbb N$、$\alpha\in A_j$）の全体とする。
     $$T_{j\alpha n}(F):=\bigl(P_{j\alpha}\cap\operatorname{cl}\Omega_n\bigr)\setminus V_n(F),\qquad M(D,F):=\bigcup_{(j,\alpha,n)\in\Sigma(D,F)}T_{j\alpha n}(F).$$
  3. (a)：$F\subseteq V_n(F)$ だから、各 $T_{j\alpha n}(F)$ は $F$ と交わらない。
  4. (b)：$y\in(D\cap Z)\setminus F$ とする。D-L2(1c) で $y\notin\operatorname{cl}V_n(F)$ となる $n$ をとる。$Z\setminus\operatorname{cl}V_n(F)$ は $y$ の $Z$ での開近傍なので、$B_d(y,2^{-j+1})\subseteq Z\setminus\operatorname{cl}V_n(F)$ となる $j$ がある。$y\in Q_{j\alpha}$ となる $\alpha$ をとる。$\operatorname{cl}Q_{j\alpha}\subseteq Z$ の直径は $2^{-j}$ 以下だから、$\operatorname{cl}Q_{j\alpha}\subseteq B_d(y,2^{-j+1})$ は $\operatorname{cl}V_n(F)$ と交わらない。また $y\in\operatorname{cl}Q_{j\alpha}\cap D$。よって $(j,\alpha,n)\in\Sigma(D,F)$ であり、開集合 $R_{j\alpha}\cap\Omega_n\setminus\operatorname{cl}V_n(F)$ は $y$ を含み、$T_{j\alpha n}(F)\subseteq M(D,F)$ に含まれる。
  5. (d)：$y\in M(D,F)\cap Z$ とし、$y\in T_{j\alpha n}(F)$、$(j,\alpha,n)\in\Sigma(D,F)$ とする。(4a) より $y\in P_{j\alpha}\cap Z=\operatorname{cl}Q_{j\alpha}$ で、$\Sigma$ の定義より $y\notin\operatorname{cl}V_n(F)$。$y$ の任意の開近傍 $O$ に対し、$O\cap\Omega_n\setminus\operatorname{cl}V_n(F)$ は $y$ の開近傍だから $Q_{j\alpha}\subseteq R_{j\alpha}$ と交わる。よって $O$ は開集合 $R_{j\alpha}\cap\Omega_n\setminus\operatorname{cl}V_n(F)\subseteq\operatorname{int}M(D,F)$ と交わる。
  6. (c) の準備：$M_i:=M(D_i,F_i)$、$\Sigma_i:=\Sigma(D_i,F_i)$ とおく。示すべきことは次である。$J\subseteq I$ と、すべての $i\in J$ で $x\notin D_i\cup M_i$ である $x\in X$ に対し、$\bigcup_{i\in J}(D_i\cup M_i)$ と交わらない $x$ の開近傍がある。$J$ が 1 点の場合から各 $D_i\cup M_i$ が閉であることが従い、一般の $J$ から CP が従う。$\{D_i\}$ は閉集合の CP 族だから、$O_1:=X\setminus\bigcup_{i\in J}D_i$ は $x$ の開近傍である。残るのは、$\bigcup_{i\in J}M_i$ と交わらない開近傍を作ることである。
  7. 場合 1：$x\notin Z$。D-L2(2) より $x\notin\operatorname{cl}\Omega_m$ となる $m$ がある。$\Omega$ の減少性と (4b) より、$j\ge m$ または $n\ge m$ ならば $T_{j\alpha n}(F_i)\subseteq\operatorname{cl}\Omega_m$ なので、開近傍 $X\setminus\operatorname{cl}\Omega_m$ はこれらと交わらない。残る $j,n<m$ については、(4c) より $x$ の開近傍 $O_2$ で、$j<m$ かつ $O_2\cap P_{j\alpha}\ne\emptyset$ となる $(j,\alpha)$ が有限個のものがある。それらと $n<m$ からなる有限個の $(j,\alpha,n)$ それぞれについて、次の開近傍をとる。
     - $x\notin P_{j\alpha}\cap\operatorname{cl}\Omega_n$ のとき：$X\setminus(P_{j\alpha}\cap\operatorname{cl}\Omega_n)$。すべての $T_{j\alpha n}(F_i)$ と交わらない。
     - $x\in P_{j\alpha}\cap\operatorname{cl}\Omega_n$ のとき：$V_n(x)$。$i\in J$ で $(j,\alpha,n)\in\Sigma_i$ なら、$x\notin M_i$ より $x\in V_n(F_i)$、つまり $x\in V_n(z)$ となる $z\in F_i$ がある。(1b) より $V_n(x)\subseteq V_n(z)\subseteq V_n(F_i)$ なので、$V_n(x)\cap T_{j\alpha n}(F_i)=\emptyset$。

     以上の有限個の開近傍と $O_2$、$X\setminus\operatorname{cl}\Omega_m$ の共通部分が求めるものである。
  8. 場合 2：$x\in Z$。$O_1\cap Z$ は $x$ の $Z$ での開近傍だから、$B_d(x,\varepsilon)\subseteq O_1\cap Z$ となる $\varepsilon>0$ がある。$2^{-j_0}<\varepsilon/2$ となる $j_0$ をとる。$j\ge j_0$、$i\in J$、$(j,\alpha,n)\in\Sigma_i$ とすると、$\operatorname{cl}Q_{j\alpha}\cap D_i$ の点 $w$ は $d(w,x)\ge\varepsilon$ を満たし、$Q_{j\alpha}$ の各点 $q$ で $d(q,x)\ge\varepsilon-2^{-j}>\varepsilon/2$。よって $Q_{j\alpha}\cap B_d(x,\varepsilon/2)=\emptyset$ である。(4d) を $B:=B_d(x,\varepsilon/2)$ に適用して得る開近傍 $O_3$ は、このような $P_{j\alpha}$ のすべてと交わらない。
  9. 場合 2 の続き：$j<j_0$ については、(4c) より $x$ の開近傍 $O_4$ で、$j<j_0$ かつ $O_4\cap P_{j\alpha}\neq\emptyset$ となる $(j,\alpha)$ が有限個のものがある。そのうち $x\notin P_{j\alpha}$ のものは、近傍 $X\setminus P_{j\alpha}$ で避ける。$x\in P_{j\alpha}$ のものについては、どの $i\in J$、$n\in\mathbb N$ でも $(j,\alpha,n)\notin\Sigma_i$ である。実際、$(j,\alpha,n)\in\Sigma_i$ なら $x\in P_{j\alpha}\cap Z=\operatorname{cl}Q_{j\alpha}$ より $x\notin V_n(F_i)$ であり、$x\in Z\subseteq\Omega_n$ と合わせて $x\in T_{j\alpha n}(F_i)\subseteq M_i$ となって矛盾する。よってこれらは $\bigcup_{i\in J}M_i$ に寄与しない。$O_3$、$O_4$ と有限個の $X\setminus P_{j\alpha}$ の共通部分が求める開近傍である。∎

### D-L4（可算個の閉集合に沿う貼り合わせ）
- 主張: $(X,\tau)$ を $M_3$ 空間、$\{Y_k\}_{k\in\mathbb N}$ を $X$ の閉集合の列で $X=\bigcup_kY_k$ とする。各 $k$ について、$X$ の閉集合の対 $(D,F)$ に $X$ の部分集合を対応させる写像 $M^{(k)}$ が存在して、$Z:=Y_k$、$M:=M^{(k)}$ として次の (a)–(d) を満たすと仮定する。(a) $M(D,F)\cap F=\emptyset$。(b) $(D\cap Z)\setminus F\subseteq\operatorname{int}M(D,F)$。(c) 閉集合の対の族 $\{(D_i,F_i)\}_{i\in I}$ で $\{D_i\}_{i\in I}$ が CP なら、$\{D_i\cup M(D_i,F_i)\}_{i\in I}$ は閉集合からなる CP 族である。(d) $M(D,F)\cap Z\subseteq\operatorname{cl}\operatorname{int}M(D,F)$。このとき $C_{\mathrm{CP}}(X)=X$ である。すなわち、すべての $p\in X$ が単一 CP 開近傍基を持つ。
- 依存: [D-L1], `[L-0002]`, `[L-0053]`(a), `[L-0182]`
- 証明:
  1. （準備）$X=\emptyset$ なら自明。$p\in X$ を固定する。各 $l\in\mathbb N$ が無限回現れる写像 $e:\mathbb N\to\mathbb N$ をとり、$Z_k:=Y_{e(k)}$、$M_k:=M^{(e(k))}$ とおく。各 $x\in X$ は無限個の $k$ で $x\in Z_k$ を満たす。$\mu$ は D-L1 のものとする。
  2. （$U$ によらない族）`[L-0182]` による $p$ の単一 CP 閉近傍基を $\mathcal D_0$ とし、帰納的に
     $$\mathcal D_{k+1}:=\{D\cup M_k(D,F):D\in\mathcal D_k,\ F\subseteq X\text{ 閉}\}$$
     とおく。仮定 (c) を添字集合 $\mathcal D_k\times\{F\subseteq X:\ F\text{ 閉}\}$ の族に適用すると、各 $\mathcal D_k$ は閉集合からなる CP 族である（$(D,F)\mapsto D$ は同じ集合を繰り返すだけなので、CP の仮定は保たれる）。$x\in X$ に対し $N_k(x):=X\setminus\bigcup\{D\in\mathcal D_{k+1}:x\notin D\}$ とおく。CP 性より、これは $x$ の開近傍である。$N_k$ は $k$ だけに依存する。
  3. （$U$ ごとの列）$p$ の開近傍 $U$ を任意にとる。`[L-0002]` より $p\in U_1\subseteq\operatorname{cl}U_1\subseteq U$ となる開集合 $U_1$ がある。$D_0\in\mathcal D_0$ を $D_0\subseteq U_1$ にとり、$E_0:=X\setminus\operatorname{cl}U_1$ とおく。帰納的に
     $$D_{k+1}:=D_k\cup M_k(D_k,\operatorname{cl}E_k),\qquad E_{k+1}:=E_k\cup\bigcup_{x\in Z_k\setminus D_{k+1}}\mu(x,N_k(x))$$
     とおく。$D_k\in\mathcal D_k$ は閉、$E_k$ は開で、どちらも $k$ について増大する。
  4. （不変条件）すべての $k$ で次が成り立つことを、$k$ についての帰納法で示す。
     - (I1) $D_k\cap E_k=\emptyset$。
     - (I2) $D_k\cap\operatorname{cl}E_k\subseteq\operatorname{cl}\operatorname{int}D_k$。
  5. $k=0$：$X\setminus U_1$ は閉で $E_0$ を含むから、$\operatorname{cl}E_0\cap D_0\subseteq(X\setminus U_1)\cap U_1=\emptyset$。よって (I1)(I2)。
  6. (I1) の $k\to k+1$：$D_k\cap E_k=\emptyset$ と (a) より $D_{k+1}\cap E_k=\emptyset$。$x\in Z_k\setminus D_{k+1}$ なら、$D_{k+1}\in\mathcal D_{k+1}$ かつ $x\notin D_{k+1}$ だから $N_k(x)\cap D_{k+1}=\emptyset$ で、D-L1(i) より $\mu(x,N_k(x))\cap D_{k+1}=\emptyset$。
  7. (I2) の $k\to k+1$：$y\in D_{k+1}\cap\operatorname{cl}E_{k+1}$ とする。
     - (ア) $y\in\operatorname{cl}E_k$ のとき：(a) より $y\notin M_k(D_k,\operatorname{cl}E_k)$ なので $y\in D_k\cap\operatorname{cl}E_k$。帰納法の仮定より $y\in\operatorname{cl}\operatorname{int}D_k\subseteq\operatorname{cl}\operatorname{int}D_{k+1}$。
     - (イ) $y\notin\operatorname{cl}E_k$ のとき：$y\in\operatorname{cl}\bigcup_{x\in Z_k\setminus D_{k+1}}\mu(x,N_k(x))$ である。$H:=\operatorname{cl}(Z_k\setminus D_{k+1})\subseteq Z_k$ とおく。まず $y\in H$ を示す。$y\notin H$ なら $\mu(y,X\setminus H)$ は $y$ の開近傍だから、ある $x\in Z_k\setminus D_{k+1}$ で $\mu(x,N_k(x))$ と交わる。D-L1(ii) より $y\in N_k(x)$ または $x\in X\setminus H$。前者は $y\in D_{k+1}$ と $N_k(x)\cap D_{k+1}=\emptyset$ に、後者は $x\in H$ に反する。よって $y\in H\subseteq Z_k$。
       - $y\in D_k$ なら、$y\in(D_k\cap Z_k)\setminus\operatorname{cl}E_k$ と (b) より $y\in\operatorname{int}D_{k+1}$。しかし (I1)（$k+1$）より開集合 $\operatorname{int}D_{k+1}$ は $E_{k+1}$ と交わらないので、$y\notin\operatorname{cl}E_{k+1}$ となり矛盾する。
       - よって $y\in M_k(D_k,\operatorname{cl}E_k)\cap Z_k$ であり、(d) より $y\in\operatorname{cl}\operatorname{int}D_{k+1}$。
  8. （極限）$D^U:=\bigcup_kD_k$、$E^U:=\bigcup_kE_k$ とおく。単調性と (I1) より $D^U\cap E^U=\emptyset$。$x\notin D^U$ なら、$x\in Z_k$ となる $k$ をとると $x\in Z_k\setminus D_{k+1}$ なので $x\in\mu(x,N_k(x))\subseteq E_{k+1}$。よって $E^U=X\setminus D^U$ であり、$D^U$ は閉である。また $X\setminus U\subseteq X\setminus\operatorname{cl}U_1=E_0$ より $D^U\subseteq U$。$p\in\operatorname{int}D_0\subseteq\operatorname{int}D^U$ である。
  9. （$D^U$ は正則閉）$x\in D^U$ とし、$x\in D_m$ とする。$n\ge m$ で $x\in Z_n$ となるものをとると $x\in D_n\cap Z_n$。$x\in\operatorname{cl}E_n$ なら (I2) より $x\in\operatorname{cl}\operatorname{int}D_n\subseteq\operatorname{cl}\operatorname{int}D^U$。$x\notin\operatorname{cl}E_n$ なら (b) より $x\in\operatorname{int}D_{n+1}\subseteq\operatorname{int}D^U$。よって $D^U=\operatorname{cl}\operatorname{int}D^U$。
  10. （$\{D^U\}_U$ は CP）$\mathcal U$ を $p$ の開近傍の任意の族とし、すべての $U\in\mathcal U$ で $x\notin D^U$ とする。$k$ を $x\in Z_k$ となる最小の数とする（$U$ によらない）。手順 8 より、すべての $U\in\mathcal U$ で $\mu(x,N_k(x))\subseteq E^U$、すなわち $\mu(x,N_k(x))\cap D^U=\emptyset$。$\mu(x,N_k(x))$ は $U$ によらない $x$ の開近傍なので、(CP′) が成り立つ。
  11. $\{D^U:U\text{ は }p\text{ の開近傍}\}$ は正則閉集合からなる CP 族だから、`[L-0053]`(a) より $\{\operatorname{int}D^U\}$ は CP 開族である。$p\in\operatorname{int}D^U\subseteq U$ なので、これは $p$ の単一 CP 開近傍基である。∎

### D-L5（定理 A）
- 主張: $(X,\tau)$ が $M_3$ 空間（$X=\emptyset$ を許す）で、$X=\bigcup_{k\in\mathbb N}Y_k$、各 $Y_k$ は $X$ の閉集合で $(Y_k,\tau_{Y_k})$ が距離化可能であるとする（$Y_k=\emptyset$ を許す）。このとき $C_{\mathrm{CP}}(X)=X$ であり、`Proj.IsM1(X)` が成り立つ。
- 依存: [D-L3], [D-L4], `[L-0151]`(1)（「全点が CP 開近傍基を持てば $M_1$」の向き）
- 証明:
  1. D-L3 を各 $Z:=Y_k$ に適用して写像 $M^{(k)}$ を得る。D-L4 の仮定が満たされるので $C_{\mathrm{CP}}(X)=X$。
  2. `[L-0151]`(1) の前半より `Proj.IsM1(X)`。∎

### D-L6（閉距離化可能集合の 1-CP 閉近傍基）
- 主張: $(X,\tau)$ を $M_3$ 空間、$L\subseteq X$ を閉集合で $(L,\tau_L)$ が距離化可能なものとする。このとき $L$ は $X$ で $1$-CP 閉近傍基を持つ。すなわち、閉集合からなる単一 CP 族 $\mathcal B$ で、すべての $B\in\mathcal B$ が $L\subseteq\operatorname{int}B$ を満たし、任意の開集合 $O\supseteq L$ に対し $B\subseteq O$ となる $B\in\mathcal B$ があるものが存在する。
- 依存: [D-L3]
- 証明:
  1. $Z:=L$ として D-L3 の $M$ をとり、$\mathcal B:=\{L\cup M(L,F):F\subseteq X\text{ 閉},\ F\cap L=\emptyset\}$ とおく。$D_i=L$（一定）の族は CP なので、(c) より $\mathcal B$ は閉集合からなる CP 族である。
  2. (b) より $L=(L\cap Z)\setminus F\subseteq\operatorname{int}M(L,F)$。開集合 $O\supseteq L$ に対し $F:=X\setminus O$ とおくと、(a) より $L\cup M(L,F)\subseteq O$。∎

### D-L7（定理 B）
- 主張: $(X,\tau)$ を $M_3$ 空間とし、$K_{\mathrm{cl}}:=\operatorname{cl}_X(K_H(X))$（$K_H(X)=X\setminus A_H(X)$ は `[L-0184]`）とおく。$W\in\tau$ が $W\cap K_{\mathrm{cl}}\neq\emptyset$ を満たすならば、部分空間 $W\cap K_{\mathrm{cl}}$ は $F_\sigma$-距離化可能でない。
- 依存: [D-L5], [D-L6], `[L-0005]`, `[L-0188]`(3), `[L-0243]`(b), [標準: Nagata–Smirnov の距離化定理]
- 証明:
  1. $F:=W\cap K_{\mathrm{cl}}=\bigcup_{k\in\mathbb N}Y_k$、各 $Y_k$ が $F$ で閉かつ距離化可能であると仮定する。`[L-0005]` より $W$ と $F$ は $M_3$ 空間である。$F$ は $W$ で閉なので、各 $Y_k$ は $W$ で閉である。`[L-0188]`(3) より $K_H(W)=K_H(X)\cap W\subseteq F$。
  2. 空間 $W$ と閉集合 $F$ について `[L-0243]` の仮定を確かめる。$I_k$ を 1 点集合とし、$K_{k,\alpha}:=Y_k$ とおく。(1) は $F=\bigcup_kY_k$、(2) は各 $k$ で族が 1 元なので成り立つ。(3)：$Y_k$ は $W$ で閉で、距離化可能だから [標準: Nagata–Smirnov] により $\sigma$-局所有限な開基を持つ。その元 $G$ について、$\operatorname{cl}_{Y_k}(G)$ は $W$ の閉集合で、距離化可能空間の部分空間なので距離化可能である。D-L6 を空間 $W$ に適用して、$\operatorname{cl}_{Y_k}(G)$ は $W$ で $1$-CP 閉近傍基（とくに $\sigma$-CP 閉近傍基）を持つ。
  3. D-L5 を $M_3$ 空間 $F$ に適用して $C_{\mathrm{CP}}(F)=F\supseteq K_H(W)$。`[L-0243]`(b) より $K_H(W)=\emptyset$、すなわち $K_H(X)\cap W=\emptyset$。$W$ は開だから $W\cap K_{\mathrm{cl}}=\emptyset$ となり、仮定に反する。∎

### D-L8（分岐 (i) への帰結）
- 主張:
  - (1) $(Y,\tau)$ が $A_H(Y)=\emptyset$ を満たす $M_3$ 空間ならば、$Y$ の空でない開部分空間はどれも $F_\sigma$-距離化可能でない。
  - (2) $(X,\tau)$ が $M_1$ でない $M_3$ 空間ならば、$R_X(X)\neq\emptyset$（`[L-0179]`）であり、$R_X(X)$ の任意の点の任意の開近傍 $W$ に対し、$W\cap\operatorname{cl}_X(K_H(X))$ は $F_\sigma$-距離化可能でない。
  - (3) $M_3$ 空間 $X$ で $K_{\mathrm{cl}}:=\operatorname{cl}_X(K_H(X))\neq\emptyset$ であるものについて、$F:=K_{\mathrm{cl}}$ が `[L-0243]`(1)–(3) を満たすことはない。したがって `[L-0252]`(2) および `[L-0246]`(1) の仮定を満たす空間は存在しない。
- 依存: [D-L7], `[L-0179]`, `[L-0181]`(1), `[L-0184]`(1), `[L-0002]`, `[L-0004]`, [標準: Nagata–Smirnov の距離化定理], [標準: 局所有限な閉距離化可能部分空間の族で被覆される空間は距離化可能]
- 証明:
  1. (1)：$K_H(Y)=Y$ なので $\operatorname{cl}_Y(K_H(Y))=Y$。空でない開集合 $W$ に D-L7 を適用する。
  2. (2)：`[L-0181]`(1) より $R_X(X)\ne\emptyset$ である。`[L-0179]` より $R_X(X)\subseteq\operatorname{cl}_X(E_{\neg\mathrm{CP}}(X))$ で、`[L-0184]`(1) よりこれは $\operatorname{cl}_X(K_H(X))$ に等しい。よって $W\cap\operatorname{cl}_X(K_H(X))\neq\emptyset$ であり、D-L7 を適用する。
  3. (3)：`[L-0243]`(1)–(3) を満たす $\{K_{k,\alpha}\}$ があるとする。各 $K_{k,\alpha}$ は $T_3$（`[L-0002]` と部分空間への遺伝）で $\sigma$-局所有限開基を持つから、[標準: Nagata–Smirnov] より距離化可能である。$H_k:=\bigcup_{\alpha\in I_k}K_{k,\alpha}$ は局所有限な閉集合族の和なので $X$ で閉であり、[標準] より距離化可能である。よって $K_{\mathrm{cl}}=\bigcup_kH_k$ は $F_\sigma$-距離化可能となり、$W:=X$ とした D-L7 に反する。
  4. `[L-0252]`(2) と `[L-0246]`(1) は、ともに $K_{\mathrm{cl}}$ が空でなく、$F:=K_{\mathrm{cl}}$ が `[L-0243]`(1)–(3) を満たすことを仮定に含む。よって 3 より後半が従う。∎

## 目標の証明（または反例）

割り当てられた主張は証明していない。D-L8 により、分岐 (i) で残るのは次の場合に限られる。

> $Y$ は空でない $M_3$ 空間で、$A_H(Y)=\emptyset$、$R_Y(Y)\neq\emptyset$ であり、$Y$ の空でない開集合はどれも $F_\sigma$-距離化可能でない。

ブリーフィングの「小さな問い」への寄与は次のとおり。
- 問い 3（閉・疎・第一可算集合の可算和）：各集合が**距離化可能**な場合だけ、$A_H\neq\emptyset$（実際には $C_{\mathrm{CP}}$ が全体）を示した。第一可算だが距離化可能でない場合は示していない。この問いの出所である `[L-0252]`(2) の分岐自体は、D-L8(3) により生じない。
- 問い 1、2 には答えていない。

## 行き詰まった箇所（あれば）

D-L4 は、各 $Y_k$ が距離化可能であることを使わず、(a)–(d) を満たす $M^{(k)}$ の存在だけを使う。したがって、分岐 (i) を D-L4 で閉じるために足りないのは次の主張である（**未証明**。真偽も不明）。

> **(未証明 G)** 任意の $M_3$ 空間 $X$ は、閉集合の可算和 $X=\bigcup_kY_k$ であって、各 $Y_k$ に対し D-L4 の (a)–(d) を満たす写像 $M^{(k)}$ が存在するものとして書ける。

(未証明 G) が真なら、D-L4 と `[L-0151]`(1) により $(P)$ 全体が従う。逆（$(P)$ から (G)）は調べていない。

D-L3 の証明が一般の閉集合 $Z$ で止まる箇所は、(c) の場合 2（$x\in Z$、手順 8）である。使っているのは $Z$ の次の性質だけである。

> $Z$ の相対開被覆の列 $\{Q_{j\alpha}\}_{\alpha\in A_j}$（$j\in\mathbb N$、各 $j$ で局所有限）があり、各 $x\in Z$ と $x$ の $Z$ での開近傍 $B$ に対し、$j_0$ と $x$ の $Z$ での開近傍 $B'$ が存在して、$j\ge j_0$ かつ $\operatorname{cl}Q_{j\alpha}\not\subseteq B$ なら $Q_{j\alpha}\cap B'=\emptyset$ となる。

これは $Z$ の展開列（development）に当たる性質であり、パラコンパクトな $Z$ では距離化可能性を含意すると考えている（[標準: Bing の距離化定理] による見込みで、詳細は書いていない）。そのため、距離化可能でない $Z$ には同じ構成は使えず、$Z$ の各点に一様な $j_0$ を求めない別の構成が要る。

最初に試すべき小さな場合は次である（未証明）。

> $X$ が $M_3$ 空間、$Z\subseteq X$ が閉で第一可算のとき、D-L3 の (a)–(d) を満たす $M$ が存在するか。

## 探索の記録（短く）
- 単一の推移的割当 $V$ から $X\setminus V(K)$ の内部をとる方法：$x\in\operatorname{int}\operatorname{cl}V(K)\setminus V(K)$ となる点で内部の族の CP 性が壊れるので捨てた。D-L4 では $D$ と $E$ を交互に広げ、最後に補集合にすることで、この点を避けている。
- 外側の閉集合 $X\setminus U$ の側も CP 族から選ぶ方法：$S_2$ の $\infty$ で不可能である（`[X-0080]` と同じ現象）。D-L4 では、$E_0$ は $U$ に自由に依存し、後から加える近傍だけを $U$ によらなくした。
- $R_X(X)$ が $F_\sigma$-距離化可能という仮定だけで $M_1$ を出す方法：$R_X(X)$ の外の点が $C_{\mathrm{CP}}$ に入る保証がなく、`[L-0243]` が使えないので、$\operatorname{cl}K_H(X)$ についての主張にとどめた。

## 形式化メモ
- D-L1 は層化写像と `Nat.find` だけで書ける。
- D-L4 は D-L3 の結論 (a)–(d) を仮定とする独立した主張なので、先に単独で形式化できる。列 $(D_k,E_k)$ は、対の再帰として `Nat.rec` で定義する。$\mathcal D_k$ を先に固定し、`N k x` が `U` によらないことを型の上で見えるようにする。
- D-L3 で重いのは、局所有限族からの有限共通部分の近傍構成（`LocallyFinite`）と、距離空間のパラコンパクト性である。三つ組の添字は `Σ` 型でそろえる。
- D-L7 は `[L-0243]` に、D-L8(3) は局所有限閉和の距離化可能性に依存するため、形式化は後に回すのがよい。
