# 草稿 R22-P4

## 結果の分類
部分結果（標的の主張は証明も反証もしていない。$A_H(Y)=\emptyset$ である空でない $M_3$ 空間の存在・非存在も決めていない）

## 目標（明示形）と SPEC との関係

**標的 (T)**：全ての空でない $M_3$ 空間 $(Y,\tau)$ について、$A_H(Y)=\emptyset$ ならば $R_Y(Y)=\emptyset$（したがって `Proj.IsM1(Y)`）。

- $A_H$ は `[L-0184]`・`[L-0188]`、$I_Y(\cdot)$ は `[L-0178]`、$R_Y(Y)$ は `[L-0179]`・`[L-0189]` の定義による。
- (T) は SPEC の肯定命題 $(P)$ の特別な場合であり、$(P)$ より弱い（$(P)$ ならば (T)）。`[L-0273]`(3) の場合 (i) を閉じるための主張である。
- 本稿で示すのは (T) ではなく、次の必要条件である：(T) が正しければ、$A_H(Y)=\emptyset$ を満たす空でない $M_3$ 空間 $Y$ には、$0$ 次元の点も、下で定める基数 $\pi_{\mathrm{cl}}(p,Y)$ が $\mathfrak d$ 未満の点（とくに指標が $\mathfrak d$ 未満の点）も存在しない。

## 概略（5〜10行）

1. CP 族の部分族の和をいくつ集めても CP 族である。そこで $\sigma$-CP 開基（$\sigma$-CP な $\pi$-基で足りる）の元を、点 $p$ のまわりの互いに素な開環 $A_k$ の**内側に収まるものだけ**集めて和をとると、環の境界で CP が壊れない（D-L1）。
2. この構成が $p\in A_H$ の証人になるかどうかは、関数 $g:\mathbb N\to\mathbb N$ を一つ選んで、$p$ の全ての開近傍に「どこかの $k$ で」勝てるかという問題になる。考えるべき近傍の数が支配数 $\mathfrak d$ より少なければ、そのような $g$ がある（D-L2）。
3. したがって $K_H$ の点で $\pi_{\mathrm{cl}}<\mathfrak d$ のものは、必ず $R$ に入る（D-L3）。零次元の点についても `[L-0216]` から同じことが言える。
4. 帰結として、$A_H(Y)=\emptyset$ の $Y$ にこの種の点 $p$ があれば、$Z$ のどの $\sigma$-CP 開基でも、$p$ は漏出の閉包に入る（D-L4）。点ごとに開基を選び直しても避けられない。
5. この種の点を持つ $Y$ が存在するかどうかは示していない。$\pi_{\mathrm{cl}}\ge\mathfrak d$ かつ非零次元の点だけからなる場合には、本稿の方法は何も与えない。

## 補題と証明

**共通の記法**。$\mathbb N=\{0,1,2,\dots\}$。CP は単一の閉包保存族（SPEC §2.2）。位相空間 $X$ と $p\in X$ について：

- $X$ の **$\sigma$-CP $\pi$-基**とは、開集合の族 $\mathcal B=\bigcup_{n\in\mathbb N}\mathcal B_n$（各 $\mathcal B_n$ は CP）で、全ての空でない開集合 $U$ に対し $\emptyset\ne B\subseteq U$ を満たす $B\in\mathcal B$ があるものをいう。$\sigma$-CP 開基は $\sigma$-CP $\pi$-基である（$U$ の点を一つとればよい）。
- $\pi_{\mathrm{cl}}(p,X)$ を、次を満たす開集合の族 $\mathcal P$ の濃度の最小値とする：全ての $P\in\mathcal P$ で $p\in\operatorname{cl}_X(P)$、かつ全ての開集合 $O\ni p$ に対しある $P\in\mathcal P$ で $P\subseteq O$。（$A_H$ の定義から CP の要求を除いたもの。$p$ の開近傍基はこの条件を満たすので、$\pi_{\mathrm{cl}}(p,X)\le\chi(p,X)$。）
- $\mathfrak d$ は、$\mathbb N^{\mathbb N}$ の支配的な族の最小濃度。$\mathcal D\subseteq\mathbb N^{\mathbb N}$ が支配的とは、全ての $h\in\mathbb N^{\mathbb N}$ に対し、ある $\psi\in\mathcal D$ が有限個を除く全ての $k$ で $h(k)\le\psi(k)$ を満たすこと。$\aleph_1\le\mathfrak d\le2^{\aleph_0}$ `[標準: 支配数の定義と対角線論法]`（この不等式は証明には使わない）。

### D-L1
- **主張**: $(X,\tau)$ を $M_3$ 空間、$\mathcal B=\bigcup_n\mathcal B_n$ を $X$ の $\sigma$-CP $\pi$-基、$p\in X$ を孤立点でない点とする。このとき、互いに素な開集合の列 $(A_k)_{k\in\mathbb N}$ が存在して次が成り立つ。
  - (a) $p\notin A_k$ であり、全ての $x\in X\setminus\{p\}$ は、有限個の $A_k$ としか交わらない開近傍を持つ。
  - (b) $P\in\tau$ が $p\in\operatorname{cl}_X(P)$ を満たすならば、$\{k:P\cap A_k\neq\emptyset\}$ は無限集合である。
  - (c) $n\in\mathbb N$、$U\in\tau$ に対し $H_n(U):=\bigcup\{B\in\mathcal B_0\cup\dots\cup\mathcal B_n:B\subseteq U\}$ とし、$g\in\mathbb N^{\mathbb N}$ と開集合 $O\ni p$ に対し $W_g(O):=\bigcup_kH_{g(k)}(O\cap A_k)$ とおく。もし**一つの** $g$ について、全ての開集合 $O\ni p$ で $W_g(O)\ne\emptyset$ ならば、$p\in A_H(X)$ である（証人は $\{W_g(O):p\in O\in\tau\}$）。
- **依存**: `[L-0002]`、`[L-0007]`、$A_H$ の定義は `[L-0184]`
- **証明**:
  1. `[L-0007]` の $G$ をとり、$G_0:=X$ とする。$X$ は正則 `[L-0002]` なので、帰納的に、$p\in G_{k+1}$ かつ $\operatorname{cl}(G_{k+1})\subseteq G_k\cap G(\{p\},k)$ を満たす開集合 $G_{k+1}$ がとれる。`[L-0007]`(3) より $\bigcap_k\operatorname{cl}(G_k)=\{p\}$。$A_k:=G_k\setminus\operatorname{cl}(G_{k+1})$ とおく。これは開集合である。$i<k$ なら $A_k\subseteq G_k\subseteq G_{i+1}$ なので $A_i\cap A_k=\emptyset$。また $p\in G_{k+1}$ より $p\notin A_k$。
  2. (a)：$x\ne p$ なら、ある $j$ で $x\notin\operatorname{cl}(G_j)$。開近傍 $X\setminus\operatorname{cl}(G_j)$ は、$k\ge j$ の $A_k\subseteq G_j$ と交わらない。
  3. (b)：$k_0\in\mathbb N$ とする。$P\cap G_{k_0}$ は、$p\in\operatorname{cl}(P)$ より空でない開集合である。$p$ は孤立点でないので、$P\cap G_{k_0}\ne\{p\}$。よって $x\in P\cap G_{k_0}$、$x\neq p$ がとれる。$x\notin\operatorname{cl}(G_j)$ となる $j$ をとると、$j>k_0$（$j\le k_0$ なら $x\in G_{k_0}\subseteq G_j$ となるため）。
  4. $U:=P\cap G_{k_0}\setminus\operatorname{cl}(G_j)$ は空でない開集合である。$\operatorname{cl}(G_i)\setminus G_i$（$i\le j$）は疎閉集合で、有限個の疎閉集合の和は疎閉なので、どの $i\le j$ についても $y\notin\operatorname{cl}(G_i)\setminus G_i$ となる $y\in U$ がある。
  5. $y\in G_{k_0}$、$y\notin G_j$ だから、$y\in G_i$ となる最大の $i$ が $k_0\le i<j$ の範囲にある（$G_k$ は減少列）。$y\notin G_{i+1}$ とステップ4より $y\notin\operatorname{cl}(G_{i+1})$。よって $y\in P\cap A_i$ で $i\ge k_0$。$k_0$ は任意なので (b) が従う。
  6. (c)：$\mathcal B_n':=\mathcal B_0\cup\dots\cup\mathcal B_n$ は CP である（部分族を $n+1$ 個に分けると、有限和の閉包は閉包の有限和になる）。定義から、$W_g(O)$ は開集合で $W_g(O)\subseteq O$、かつ $O'\subseteq O$ ならば $W_g(O')\subseteq W_g(O)$。
  7. 仮定の下で、$p\in\operatorname{cl}(W_g(O))$ である。実際、開集合 $O'\ni p$ に対し $\emptyset\neq W_g(O\cap O')\subseteq W_g(O)\cap O'$。
  8. $\{W_g(O)\}$ が CP であることを示す。$\mathcal S$ を $p$ の開近傍の空でない集合とし（空なら自明）、$x\in\operatorname{cl}(\bigcup_{O\in\mathcal S}W_g(O))$ とする。$x=p$ ならステップ7より、どの $O\in\mathcal S$ でも $x\in\operatorname{cl}(W_g(O))$。
  9. $x\neq p$ とする。(a) の開近傍 $N$ が交わる $A_k$ の番号を $k\in e$（$e$ は有限）とする。$H_{g(k)}(O\cap A_k)\subseteq A_k$ なので、$x\in\operatorname{cl}\bigl(\bigcup_{k\in e}\bigcup_{O\in\mathcal S}H_{g(k)}(O\cap A_k)\bigr)$。$e$ は有限なので、ある $k\in e$ で $x\in\operatorname{cl}\bigl(\bigcup_{O\in\mathcal S}H_{g(k)}(O\cap A_k)\bigr)$。
  10. この和は、$\mathcal B'_{g(k)}$ の部分族 $\{B:\exists O\in\mathcal S,\ B\subseteq O\cap A_k\}$ の和である。$\mathcal B_{g(k)}'$ は CP なので、ある $O\in\mathcal S$ と $B\subseteq O\cap A_k$ で $x\in\operatorname{cl}(B)\subseteq\operatorname{cl}(W_g(O))$。
  11. ステップ6〜10より、$\{W_g(O):p\in O\in\tau\}$ は `[L-0184]` の $A_H$ の証人である。∎

### D-L2
- **主張**: $(X,\tau)$ を $M_3$ 空間、$p\in X$、$W$ を $p$ の開近傍とする。部分空間 $W$ が $\sigma$-CP $\pi$-基を持ち（共通の記法の定義）、かつ $\pi_{\mathrm{cl}}(p,X)<\mathfrak d$ ならば、$p\in A_H(X)$ である。
- **依存**: `[D-L1]`、`[L-0002]`、`[L-0005]`、`[L-0188]`(1)
- **証明**:
  1. $W$ は $M_3$ 空間である `[L-0005]`。$X$ は $T_3$ `[L-0002]` で $p\in\operatorname{int}_X(W)$ なので、`[L-0188]`(1) より $p\in A_H(W)$ を示せばよい。
  2. $\pi_{\mathrm{cl}}(p,W)\le\pi_{\mathrm{cl}}(p,X)$ である。$X$ での族 $\mathcal P$ に対し $\{P\cap W:P\in\mathcal P\}$ をとる。$W$ は $p$ の開近傍なので $p\in\operatorname{cl}_W(P\cap W)$。開集合 $O\subseteq W$、$p\in O$ に対し、$P\subseteq O$ となる $P\in\mathcal P$ は $P\cap W=P\subseteq O$ を満たす。
  3. 以下 $W$ の中で考え、$\mathcal B=\bigcup_n\mathcal B_n$ を $W$ の $\sigma$-CP $\pi$-基、$\mathcal P$ を $|\mathcal P|<\mathfrak d$ で $\pi_{\mathrm{cl}}(p,W)$ の定義の条件を満たす族とする。$p$ が $W$ の孤立点なら、$\{\{p\}\}$ が証人で $p\in A_H(W)$。以下、孤立点でないとし、`[D-L1]` の $(A_k)$ と $H_n(\cdot)$、$W_g(\cdot)$ を $W$ に対してとる。
  4. $P\in\mathcal P$ に対し、$S_P:=\{k:P\cap A_k\ne\emptyset\}$ は `[D-L1]`(b) より無限集合である。$k\in S_P$ に対し $\mu_P(k):=\min\{n:H_n(P\cap A_k)\neq\emptyset\}$ とおく（$\mathcal B$ は $\pi$-基なので有限の値になる）。$k\in\mathbb N$ に対し $k^P:=\min(S_P\cap[k,\infty))$、$\psi_P(k):=\mu_P(k^P)$ とおく。
  5. $|\{\psi_P:P\in\mathcal P\}|<\mathfrak d$ なので、この族は支配的でない。よって、ある $h\in\mathbb N^{\mathbb N}$ が、全ての $P\in\mathcal P$ について、無限個の $k$ で $h(k)>\psi_P(k)$ を満たす。$g(k):=\max_{i\le k}h(i)$ とおく。
  6. 開集合 $O\ni p$ を任意にとる。$P\subseteq O$ となる $P\in\mathcal P$ をとり、$h(k)>\psi_P(k)$ となる $k$ を一つとる。$k':=k^P\ge k$ とすると、$g(k')\ge h(k)>\mu_P(k')$。$H_n$ は $n$ と開集合について単調なので、$\emptyset\ne H_{g(k')}(P\cap A_{k'})\subseteq H_{g(k')}(O\cap A_{k'})\subseteq W_g(O)$。
  7. $g$ は $O$ によらないので、`[D-L1]`(c) より $p\in A_H(W)$。∎

### D-L3
- **主張**: $(X,\tau)$ を $M_3$ 空間とし、$K_H(X)=X\setminus A_H(X)$、$C_{\mathrm{CP}}(X)$ は `[L-0184]`、$R_X(X)$ は `[L-0189]`、$Z_0(X)$（clopen 近傍基を持つ点の集合）は `[L-0216]` の定義、$\pi_{\mathrm{cl}}$、$\mathfrak d$ は共通の記法の定義とする。
  - (1) $K_H(X)\cap\bigl(\{p\in X:\pi_{\mathrm{cl}}(p,X)<\mathfrak d\}\cup Z_0(X)\bigr)\subseteq R_X(X)$。
  - (2) 全ての $p\in X$ で $\pi_{\mathrm{cl}}(p,X)<\mathfrak d$ ならば、$R_X(X)=\operatorname{cl}_X(K_H(X))$ であり、`Proj.IsM1(X)`、$A_H(X)=X$、$C_{\mathrm{CP}}(X)=X$ は互いに同値である。
- **依存**: `[D-L2]`、`[L-0002]`、`[L-0005]`、`[L-0179]`(1)(3)、`[L-0184]`(1)、`[L-0188]`(3)、`[L-0189]`(1)、`[L-0216]`
- **証明**:
  1. (1)：$p\in X\setminus R_X(X)$ とする。$R_X(X)$ の定義より、$p\in W\in\tau$ で $I_X(W)$ を満たす $W$ がある。`[L-0189]`(1)（$A=Y=W$）より $I_W(W)$、すなわち $W$ は $\sigma$-CP 開基を持つ。$W$ は `[L-0005]` と `[L-0002]` より $T_3$ なので、`Proj.IsM1(W)` である。
  2. $\pi_{\mathrm{cl}}(p,X)<\mathfrak d$ の場合：$\sigma$-CP 開基は $\sigma$-CP $\pi$-基なので、`[D-L2]` より $p\in A_H(X)$。
  3. $p\in Z_0(X)$ の場合：$W$ に含まれる $X$ の clopen 集合は $W$ でも clopen なので、$p\in Z_0(W)$。`[L-0216]` より $p\in A_H(W)$、`[L-0188]`(3) より $p\in A_H(X)$。
  4. どちらの場合も $p\notin K_H(X)$。対偶をとって (1) を得る。
  5. (2)：(1) より $K_H(X)\subseteq R_X(X)$ で、$R_X(X)$ は閉集合なので `[L-0179]`(3)、$\operatorname{cl}(K_H(X))\subseteq R_X(X)$。逆の包含は、`[L-0179]`(3) の $R_X(X)\subseteq\operatorname{cl}(E_{\neg\mathrm{CP}})$ と `[L-0184]`(1) の $\operatorname{cl}(E_{\neg\mathrm{CP}})=\operatorname{cl}(K_H)$ による。
  6. `Proj.IsM1(X)` は $I_X(X)$ と同値（$X$ は $T_3$ なので定義そのもの）で、`[L-0179]`(3) より $R_X(X)=\emptyset$ と、ステップ5より $K_H(X)=\emptyset$ と同値である。
  7. $A_H(X)=X$ ならば、`[L-0184]`(1) の $\operatorname{int}(A_H)\subseteq C_{\mathrm{CP}}$ より $C_{\mathrm{CP}}(X)=X$。逆は $C_{\mathrm{CP}}\subseteq A_H$ による。∎

### D-L4
- **主張**: $(Y,\tau)$ を空でない $M_3$ 空間で $A_H(Y)=\emptyset$ を満たすものとし、$T(Y):=Z_0(Y)\cup\{p\in Y:\pi_{\mathrm{cl}}(p,Y)<\mathfrak d\}$ とおく（記号の定義元は `[D-L3]` と同じ）。
  - (1) $\operatorname{cl}_Y(T(Y))\subseteq R_Y(Y)$。とくに $T(Y)\ne\emptyset$ ならば `¬Proj.IsM1(Y)` である。
  - (2) $(Z,\tau_Z)$ を $M_2$ 空間、$F\subseteq Z$ を、$Z\setminus F$ の全点が $Z$ の孤立点である閉集合とし、$\theta:Y\to F$ を同相写像とする。$\mathcal B=\bigcup_n\mathcal B_n$（各 $\mathcal B_n$ は $Z$ の CP 開族）が $F$ の全点の $Z$ での局所開基をなすならば、$\theta(\operatorname{cl}_Y(T(Y)))\subseteq\operatorname{cl}_F(\bigcup_nL_F^{\mathrm{ess}}(\mathcal B_n))$ である（$L_F^{\mathrm{ess}}$ は `[L-0274]` の定義）。
  - (3) 標的 (T) が正しいならば、$A_H(Y)=\emptyset$ を満たす全ての空でない $M_3$ 空間 $Y$ で $T(Y)=\emptyset$、すなわち、全ての $p\in Y$ が clopen 近傍基を持たず、$\chi(p,Y)\ge\pi_{\mathrm{cl}}(p,Y)\ge\mathfrak d$ を満たす。
- **依存**: `[D-L3]`(1)、`[L-0179]`(3)、`[L-0274]`(3)
- **証明**:
  1. (1)：$K_H(Y)=Y$ なので `[D-L3]`(1) より $T(Y)\subseteq R_Y(Y)$。$R_Y(Y)$ は閉集合である `[L-0179]`(3)。$T(Y)\ne\emptyset$ なら $R_Y(Y)\ne\emptyset$ なので、`[L-0179]`(3) より $I_Y(Y)$ は偽で、$Y$ は $\sigma$-CP 開基を持たない。
  2. (2)：$R$ は位相だけで定義されるので、$\theta(R_Y(Y))=R_F(F)$。`[L-0274]`(3) の $R_F(F)\subseteq\operatorname{cl}_F(\bigcup_nL_F^{\mathrm{ess}}(\mathcal B_n))$ と (1) を合わせる。
  3. (3)：(T) と (1) より $\operatorname{cl}_Y(T(Y))\subseteq R_Y(Y)=\emptyset$。∎
- **注意**: (1) の `¬Proj.IsM1(Y)` は、$A_H(Y)=\emptyset$ だけからではなく、$T(Y)\neq\emptyset$ という追加の仮定から出している。$T(Y)\ne\emptyset$ かつ $A_H(Y)=\emptyset$ となる $Y$ が存在するとは主張していない。

## 目標の証明（または反例）

(T) の証明も反例も得ていない。得たのは D-L4 である。(T) を証明するには、少なくとも次の主張 (N1) を証明する必要がある。

> (N1) $A_H(Y)=\emptyset$ を満たす空でない $M_3$ 空間 $Y$ には、clopen 近傍基を持つ点も、$\pi_{\mathrm{cl}}(p,Y)<\mathfrak d$ の点も存在しない。

(N1) は開基の構成ではなく、空間の非存在についての主張である。D-L4(2) より、$T(Y)$ の点については、$Z$ の開基を点ごとに選び直しても漏出の閉包から外せない。つまり、標的の十分条件の方針は、$T(Y)$ の点を持つ $Y$ が存在すれば、そこで必ず失敗する。

## 行き詰まった箇所

1. **$\pi_{\mathrm{cl}}(p,Y)\ge\mathfrak d$ の点**。D-L1(c) に足りないのは次の主張である。
   > $X$ が $M_1$ 空間、$p\in X$ が孤立点でないとき、ある $\sigma$-CP $\pi$-基 $\mathcal B$、`[D-L1]` の列 $(A_k)$、$g\in\mathbb N^{\mathbb N}$ について、全ての開集合 $O\ni p$ で $W_g(O)\ne\emptyset$ となる。

   これが失敗するとは、どの $\mathcal B$、$(A_k)$、$g$ についても、全ての環で「$g(k)$ 層までの空でない元を含まない」ほど薄い近傍 $O$ があることである。この主張が真なら `[L-0217]` の命題 (ii) が従う。命題 (ii) は台帳で未解決のままなので、証明は試みたが閉じていない。
2. **$\sigma$-CP $\pi$-基の存在**。D-L2 は $\sigma$-CP $\pi$-基しか使わない。したがって次の主張があれば、$\pi_{\mathrm{cl}}<\mathfrak d$ の点はどの $M_3$ 空間でも $A_H$ に入り、$A_H(Y)=\emptyset$ となる $Y$ では全点で $\pi_{\mathrm{cl}}\ge\mathfrak d$ になる。
   > 全ての $M_3$ 空間は $\sigma$-CP $\pi$-基を持つ。

   示せなかった。真偽は不明である。
3. $A_H(Y)=\emptyset$ となる空でない $M_3$ 空間の構成も、不存在の証明も得ていない。

## 探索の記録（短く）

- **閉 $\sigma$-CP 準基から $\sigma$-CP $\pi$-基を作る試み**：閉 CP 族 $\mathcal Q_n$ に対し $N_n:=\operatorname{cl}(\bigcup_{Q\in\mathcal Q_n}(Q\setminus\operatorname{int}Q))$ とおく。$X\setminus N_n$ では各 $Q$ が clopen になるので、$\operatorname{cl}(G)\cap N_n=\emptyset$ を満たす開集合 $G$ による $\{Q\cap G\}$ は CP 開族になる。$N_n$ が全て疎なら、これで $\pi$-基が得られる。しかし $N_n$ は疎とは限らない。$\mathbb Q=\{q_0,q_1,\dots\}$ の $\{\{q_0,\dots,q_n\}:n\in\mathbb N\}$ は閉 CP 族（無限部分族の和は $\mathbb Q$）で、$N=\mathbb Q$ となる。$A_H(Y)=\emptyset$ なら $Y$ は第一類（`[L-0236]`(1)）なので、疎であることを Baire の議論から出すことはできない。捨てた。
- **$\{B\cap G\}$ を直接使う試み**：$y\in\partial G$ で、$B_i$ が $G$ の外側からだけ $y$ に触れる場合に CP が壊れる。D-L1 で「環の内側に収まる元の和」に替えて避けたが、代わりに層の番号が $O$ に依存し、$g$ の選択の問題が残った。
- **普通の $\pi$-指標で $\mathfrak d$ の議論をする試み**：$p\notin\operatorname{cl}(P)$ だと $P$ が有限個の $A_k$ としか交わらないことがあり、D-L2 ステップ5が使えない。このため $p\in\operatorname{cl}(P)$ を課した $\pi_{\mathrm{cl}}$ を使った。

## 形式化メモ

- D-L1 は、有限和の CP 性、部分族の和、局所有限性だけなので、比較的短く形式化できる見込みである（推測）。$A_H$、CP は台帳の既存の定義を使う。
- D-L2 の $\mathfrak d$ は、基数を定義せず、「族 $\{\psi_P\}$ が支配的でない」ことを仮定に置く形にすると、基数論を避けられる。Mathlib に支配数の定義があるかは調べていない。
- 難しそうなのは、D-L1(b) の最大の $i$ の選択と、部分空間 $W$ への移行（`[L-0188]` は形式検証済み、`[L-0189]` は形式化が未着手）である。
