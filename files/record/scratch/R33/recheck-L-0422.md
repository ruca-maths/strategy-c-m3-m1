# L-0422

## 主張
$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6）、$N\ge 1$ とし、$pr_j:X\to W_j$（$1\le j\le N$）を連続写像とする。各 $W_j$ は、部分空間として距離化可能な閉集合 $Z_{j,k}$（$k\in\mathbb N$、空を許す）の和であるとする。このとき $X$ の位相 $\sigma\subseteq\tau$ と次のデータがある。(a) 全ての $pr_j$ は $\sigma$ について連続。(b) $\sigma$-閉集合からなる $\tau$-離散な族 $\mathfrak F_k$（$k\in\mathbb N$）で、$p\in O\in\sigma$ ならば、ある $F\in\bigcup_k\mathfrak F_k$ で $p\in F\subseteq O$。(c) $\tau$-離散な $\tau$-閉集合族の可算和 $\mathcal H$ と、全ての $\sigma$-閉集合 $F$ と $\sigma$-開集合 $V\supseteq F$ に対する $\tau$-開集合 $P(F,V)$ で、$F\subseteq P(F,V)\subseteq V$ を満たし、さらに全ての $\sigma$-閉集合 $F$、全ての $p\in X\setminus F$、$F$ を含む $\sigma$-開集合の全ての族 $\mathcal V'$ について次が成り立つもの：(α) $p\notin\bigcup_{V\in\mathcal V'}P(F,V)$ ならば、ある $H\in\mathcal H$ で $p\in H$ かつ $H\cap\bigcup_{V\in\mathcal V'}P(F,V)=\emptyset$。(β) 全ての $V\in\mathcal V'$ で $p\in P(F,V)$ ならば、ある $H\in\mathcal H$ で $p\in H$ かつ全ての $V\in\mathcal V'$ で $H\subseteq P(F,V)$。

## 仮定
- X は M_3 空間
- pr_j (j≤N) は連続
- 各 W_j は距離化可能な閉部分空間の可算和（閉であることを使う）

## 依存補題
- [L-0419]
- [L-0420]
- [L-0025]
- [L-0035]
- [L-0100]
- [L-0146]

## 未検証の前提
なし

## 証明
1. [L-0146] により、閉集合の CP 族 $C_i$（$i\in\mathbb N$）で $\bigcup C_i$ が準基（$x\in O\in\tau$ なら、ある $D\in C_i$ で $x\in\operatorname{int}_\tau D\subseteq D\subseteq O$）のものを固定する。
2. $\kappa\in\mathbb N^N$ に対し $K_\kappa:=\bigcap_{j\le N}pr_j^{-1}(Z_{j,\kappa_j})$ は $\tau$-閉で、全体で $X$ を覆う。$K_1,K_2,\dots$ と並べ、$Y_0:=\emptyset$、$Y_m:=K_1\cup\dots\cup K_m$ とする。
3. [L-0419] を $C_i$ と閉集合列 $\{Y_m\}\cup\{K_m\}$ に適用して距離 $e$ を得る。$\sigma$ を $pr_1,\dots,pr_N$ と恒等写像 $X\to(X,e)$ の始位相とする。$\sigma\subseteq\tau$ で (a) が成り立ち、各 $\mathcal D\subseteq C_i$ の和と各 $Y_m,K_m$ は $\sigma$-閉。$x\mapsto(pr_1x,\dots,pr_Nx,x)$ は $(X,\sigma)$ から $\prod_jW_j\times(X,e)$ への埋め込みで、$K_\kappa$ を $\prod_jZ_{j,\kappa_j}\times(X,e)$ に写す。よって $(K_m,\sigma)$ は距離化可能で、$L_m:=Y_m\setminus Y_{m-1}\subseteq K_m$（$m\ge1$）も距離化可能。
4. $m\ge1$ で $g_m:=\min(1,e(\cdot,Y_m))$、$G_{m,i}:=\{g_m<2^{-i}\}$（$Y_m=\emptyset$ なら $G_{m,i}:=\emptyset$）、$G_{0,i}:=\emptyset$ とする。$G_{m,i}$ は $Y_m$ を含む $\sigma$-開集合で $i$ について減少し、$\operatorname{cl}_\sigma G_{m,i}\subseteq\{g_m\le 2^{-i}\}$ と $Y_m$ の $e$-閉性より $\bigcap_i\operatorname{cl}_\sigma G_{m,i}=Y_m$。
5. $K_{m,s}:=Y_m\setminus G_{m-1,s}$（$m\ge1$）は $\sigma$-閉で、$G_{m-1,s}\supseteq Y_{m-1}$ より $K_{m,s}\subseteq L_m$、4 より $\bigcup_sK_{m,s}=L_m$。$\mathcal E$ が $(L_m,\sigma)$ の離散閉族なら $\{E\cap K_{m,s}:E\in\mathcal E\}$ は $X$ の $\sigma$-離散な $\sigma$-閉集合族（したがって $\tau$-離散な閉集合族）である。閉性：$E=E'\cap L_m$（$E'$ は $\sigma$-閉）と書くと $E\cap K_{m,s}=E'\cap K_{m,s}$。離散性：$z\in K_{m,s}$ では $L_m$ の近傍を $X$ の $\sigma$-開集合に延ばし、$z\notin K_{m,s}$ では $X\setminus K_{m,s}$ をとる。
6. (b)。距離空間は $M_3$ [L-0100] なので、[L-0035] により $(L_m,\sigma)$ は離散閉族 $\mathcal N_{m,k}$（$k\in\mathbb N$）の和である閉ネットワークを持つ（$L_m=\emptyset$ を含む）。$\{E\cap K_{m,s}:E\in\mathcal N_{m,k}\}$ を全ての $(m,k,s)$ について並べて $\mathfrak F$ の列とする。$p\in O\in\sigma$、$p\in L_m$ なら、$p\in K_{m,s}$ となる $s$ と、$p\in E\subseteq O\cap L_m$ となる $E\in\mathcal N_{m,k}$ があり、$p\in E\cap K_{m,s}\subseteq O$。
7. $\mathfrak D_m:=\{D\cap\operatorname{cl}_\sigma G_{j,i}\cap L_m:1\le j<m,\ i\in\mathbb N,\ D\in C_i\}$ は $(L_m,\sigma)$ の閉 CP 族である。各元は 3 より閉。部分族の各元に表示 $(j,i,D)$ を1つ選び、$z\in L_m$ がその和に属さないとする。$j<m$ では $z\notin Y_j$ なので、4 の単調性と共通部分の式より、ある $k$ で全ての $j<m$ に対し $z\notin\operatorname{cl}_\sigma G_{j,k}$。$i\ge k$ の元は閉集合 $\bigcup_{j<m}\operatorname{cl}_\sigma G_{j,k}$ に含まれる。$i<k$、$j<m$ の組は有限個で、各組の元の和は $(\bigcup D)\cap\operatorname{cl}_\sigma G_{j,i}\cap L_m$（$D$ は $C_i$ の部分族を動く）なので閉。よって $z$ は和の閉包に属さない。
8. $\sigma|L_m$ を与える距離 $d_m$ をとる。[L-0025](a)（距離空間は $M_3$）で半径 $2^{-r-2}$ の開球の被覆の局所有限な開精密化をとり、閉包をとると、直径 $2^{-r}$ 以下の局所有限閉被覆 $\mathcal C_{m,r}$ が得られる。[L-0420] を $(L_m,d_m,\mathcal C_{m,r},\mathfrak D_m)$ に適用して $\mathcal H_{L_m}$（離散閉族 $\mathcal E$ の可算和）を得る。5 の族 $\{E\cap K_{m,s}:E\in\mathcal E\}$ 全体を $\mathcal H$ とする。$p\in E\in\mathcal H_{L_m}$ なら、ある $s$ で $p\in E\cap K_{m,s}\subseteq E$。
9. $P(F,V)$。$m=1,2,\dots$ の順に、$L_m$ の部分集合 $U_m$ と $x\in U_m$ ごとの $D_x$ を定める。$A_m:=(F\cap L_m)\cup\bigcup\{D_x\cap L_m:x\in U_j,\ j<m\}$。$D_x\cap L_m\in\mathfrak D_m$（下の形）なので $A_m$ は $L_m$ で閉（7）、また $A_m\subseteq V\cap L_m$。$U_m:=U(A_m,V\cap L_m)$（[L-0420]）。$x\in U_m$ に対し $O_x:=V\setminus(Y_m\setminus U_m)$ とする。$U_m$ は $L_m$ で開、$L_m$ は $Y_m$ で開なので $Y_m\setminus U_m$ は $\sigma$-閉で、$O_x$ は $x$ を含む $\sigma$-開集合（とくに $\tau$-開）。準基より、ある $i$ と $D\in C_i$ で $x\in\operatorname{int}_\tau D\subseteq D\subseteq O_x$。$D_x:=D\cap\operatorname{cl}_\sigma G_{m,i}$ とする。$x\in Y_m\subseteq G_{m,i}$ だから $x\in\operatorname{int}_\tau D_x$。また $D_x\subseteq V$、$D_x\cap Y_m\subseteq U_m$。
10. $P(F,V):=\bigcup_{m\ge1}U_m$。$L_m$ は互いに素なので $P\cap L_m=U_m$。$F\cap L_m\subseteq A_m\subseteq U_m\subseteq V$ より $F\subseteq P\subseteq V$。
11. $P$ は $\tau$-開：$x\in U_m$ に対し $D_x\subseteq P$ を示せばよい。$y\in D_x\cap L_{m'}$ とする。$m'\le m$ なら $y\in D_x\cap Y_m\subseteq U_m$。$m'>m$ なら $y\in D_x\cap L_{m'}\subseteq A_{m'}\subseteq U_{m'}$。
12. (α)(β)。$p\in L_m\setminus F$ とする。各 $V\in\mathcal V'$ で $P(F,V)\cap L_m=U(A_m^V,V\cap L_m)$、$A_m^V=(F\cap L_m)\cup\bigcup\mathfrak D_V$（$\mathfrak D_V\subseteq\mathfrak D_m$）。[L-0420](2) を $F_0=F\cap L_m$、添字集合 $\mathcal V'$ で適用して $E\in\mathcal H_{L_m}$（$p\in E$）を得、8 のとおり $H:=E\cap K_{m,s}\ni p$ をとる。$H\subseteq L_m$ なので、(α)(β) の結論が出る。∎



## 依存先の主張（台帳）

### [L-0419]（非形式検証済み）
$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）とする。CP 族とは、任意の部分族の和の閉包が各元の閉包の和に等しい族をいう。$C_i$（$i\in\mathbb N=\{0,1,2,\dots\}$）を閉集合からなる CP 族で、$\bigcup_iC_i$ が次の意味の準基であるものとする：$x\in O\in\tau$ ならば、ある $i$ と $D\in C_i$ で $x\in\operatorname{int}D\subseteq D\subseteq O$。$T_m$（$m\in\mathbb N$）を閉集合とする。このとき $X$ 上の距離 $e$ で、$\tau\times\tau$ について連続で、次を満たすものがある。(i) 各 $i$ と各 $\mathcal D\subseteq C_i$ に対し $\bigcup\mathcal D$ は $e$ の位相で閉である。(ii) 各 $T_m$ は $e$ の位相で閉である。

### [L-0420]（非形式検証済み）
$(L,d)$ を距離空間（空を許す）、$\mathcal C_r$（$r\in\mathbb N=\{0,1,2,\dots\}$）を $L$ の局所有限な閉被覆で各元の直径が $2^{-r}$ 以下のもの、$\mathfrak D$ を $L$ の閉集合からなる CP 族（任意の部分族の和の閉包が各元の閉包の和に等しい族）とする。閉集合 $A$ と開集合 $W$ で $A\subseteq W$ なるものと $z\in L\setminus W$ に対し、$r_A(z):=\min\{r:2^{-r}<d(z,A)/4\}$（$d(z,\emptyset)=\infty$。このとき $r_A(z)=0$）とし、$Q(A,W):=\bigcup_{z\in L\setminus W}\bigcup\{C\in\mathcal C_{r_A(z)}:z\in C\}$、$U(A,W):=L\setminus Q(A,W)$ とおく。このとき次が成り立つ。(1) $U(A,W)$ は開で $A\subseteq U(A,W)\subseteq W$。(2) $L$ の離散閉族の可算和 $\mathcal H_L$（$\mathcal C_r$ と $\mathfrak D$ だけから決まり、下の $F_0$ と添字族によらない）があって、次が成り立つ。$F_0\subseteq L$ を閉集合とし、$\{(A_\alpha,W_\alpha)\}_{\alpha\in\Lambda}$ を、$A_\alpha=F_0\cup\bigcup\mathfrak D_\alpha$（$\mathfrak D_\alpha\subseteq\mathfrak D$）、$W_\alpha$ は開、$A_\alpha\subseteq W_\alpha$ である族（$\Lambda=\emptyset$ を許す）とし、$U_\alpha:=U(A_\alpha,W_\alpha)$、$p\in L\setminus F_0$ とする。全ての $\alpha$ で $p\in U_\alpha$ ならば、ある $H\in\mathcal H_L$ で $p\in H$ かつ全ての $\alpha$ で $H\subseteq U_\alpha$。全ての $\alpha$ で $p\notin U_\alpha$ ならば、ある $H\in\mathcal H_L$ で $p\in H$ かつ $H\cap\bigcup_\alpha U_\alpha=\emptyset$。

### [L-0025]（非形式検証済み）
任意の $M_3$ 空間 $(X, \tau)$ について次が成り立つ：(a)（パラコンパクト性）任意の開被覆 $\mathcal{W} \subseteq \tau$（$\bigcup \mathcal{W} = X$）は、局所有限な開精密化 $\mathcal{O} \subseteq \tau$（$\bigcup \mathcal{O} = X$、各 $O \in \mathcal{O}$ に対しある $W \in \mathcal{W}$ で $O \subseteq W$、かつ任意の $z \in X$ に対し有限個の $O \in \mathcal{O}$ としか交わらない開近傍 $Q_z \in \tau$ が存在）を持つ；(b)（局所有限開拡大）添字付けられた局所有限な部分集合族 $\{D_\alpha : \alpha \in A\}$（任意の $z \in X$ に対し $\{\alpha \in A : P_z \cap D_\alpha \neq \emptyset\}$ が有限となる開近傍 $P_z \in \tau$ が存在）に対し、局所有限な開集合族 $\{W_\alpha : \alpha \in A\}$ であってすべての $\alpha \in A$ で $D_\alpha \subseteq W_\alpha$ を満たすものが存在する。

### [L-0035]（非形式検証済み）
任意の $M_3$ 空間 $(X, \tau)$（`Proj.IsM3`）は $\sigma$-離散な閉ネットワーク $\mathcal{N} = \bigcup_{r \in \mathbb{N}} \mathcal{N}_r$ を持つ。すなわち、各 $r \in \mathbb{N}$ に対して $\mathcal{N}_r$ は離散な閉集合族（各 $D \in \mathcal{N}_r$ は閉集合であり、任意の $z \in X$ に対し $\{D \in \mathcal{N}_r : O_z \cap D \neq \emptyset\}$ の濃度が $\le 1$ となる開近傍 $O_z \in \tau$ が存在する）であり、かつ任意の $p \in X$ と任意の開集合 $U \in \tau$（$p \in U$）に対してある $r \in \mathbb{N}$ と $D \in \mathcal{N}_r$ が存在して $p \in D \subseteq U$ を満たす。

### [L-0100]（非形式検証済み）
任意の距離空間 $(X, d)$（台集合 $X$ は空集合でもよい）は `problem/SPEC.md` §2.6 の意味で $M_3$ 空間（`Proj.IsM3(X)`）である。

### [L-0146]（非形式検証済み）
任意の `M₃` 空間 `(X, τ)`（`SPEC.md` §2.6 / `Proj.IsM3`）は `M₂` 空間（`SPEC.md` §2.5：`T₃` 空間（`T₁` かつ正則）であり、`σ`-閉包保存（`σ`-CP）準基を持つ位相空間）である。したがって `(X, τ)` は、`[L-0129]`(1) の条件 (i)(ii) を満たす減少推移的開近傍割当列 `{V_n}_{n ∈ ℕ}`、および `[L-0107]`(1) による閉集合からなる `σ`-CP 準基 `𝒬 = ⋃_{n ∈ ℕ} 𝒬_n` を持つ。

