# 草稿 R38-P4

## 結果の分類
部分結果

## 目標（明示形）と SPEC との関係
- **最終標的**：`Type 0` の全ての Fréchet–Urysohn な $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）が型 $\mathfrak B$（`[L-0423]`(1) の意味：部分空間として距離化可能な閉集合の可算和である位相空間の高々可算積に位相埋め込み可能；各因子に分離公理・パラコンパクト性は課さない）である、または型 $\mathfrak B$ でない Fréchet–Urysohn な $M_3$ 空間を構成する。
  $$\bigl(\forall (Y,\tau)\in\mathrm{Type\ 0},\ \mathrm{Proj.IsM3}(Y)\land Y\text{ は Fréchet–Urysohn}\implies Y\text{ は型 }\mathfrak B\bigr)\ \lor\ \bigl(\exists (Y,\tau)\in\mathrm{Type\ 0},\ \mathrm{Proj.IsM3}(Y)\land Y\text{ は Fréchet–Urysohn}\land Y\text{ は型 }\mathfrak B\text{ でない}\bigr).$$
  - **SPEC との関係**：主定理（`SPEC.md` §1 の肯定命題 $\forall X\in\mathrm{Type\ 0},\ \mathrm{Proj.IsM3}(X)\implies \mathrm{Proj.IsM1}(X)$）の部分クラスに対する十分条件（型 $\mathfrak B$ 性が出れば `[L-0423]`(1) により高々可算積の全部分空間が $M_1$）の確定。
- **中間主張（P4-M、今回証明する標的）**：
  $$\forall (Y_1,\tau_1),(M,\tau_M)\in\mathrm{Type\ 0},\quad \bigl(\mathrm{Proj.IsM3}(Y_1)\land Y_1\text{ は Fréchet–Urysohn}\land M\text{ は距離化可能}\implies \forall X\subseteq Y_1\times M,\ \mathrm{Proj.IsM1}(X)\bigr).$$
  ここで $Y_1\times M$ には直積位相、$X$ には部分空間位相を入れる（$Y_1,M,X$ は空集合を許す）。
  - **定義の明示**：位相空間 $(Z,\tau_Z)$ が **Fréchet–Urysohn** であるとは、任意の部分集合 $B\subseteq Z$ と任意の点 $a\in\operatorname{cl}_Z(B)$ に対し、$B$ の点列 $(a_k)_{k\in\mathbb N}$ で $Z$ において $a$ に収束するもの（すなわち任意の $O\in\tau_Z$（$a\in O$）に対しある $K\in\mathbb N$ で $\forall k\ge K,\ a_k\in O$）が存在することをいう。**第一可算** であるとは、任意の $q\in Z$ に対し、開近傍の可算族 $\{U_n\}_{n\in\mathbb N}\subseteq\tau_Z$（$\forall n,\ q\in U_n$ かつ $\forall O\in\tau_Z,\ q\in O\implies\exists n,\ U_n\subseteq O$）が存在することをいう。
  - **実際に示す結果（P4-M のわずかな一般化）**：$M$ を距離化可能ではなく、**第一可算な $M_3$ 空間**としても同じ結論（全部分空間 $X\subseteq Y_1\times M$ が性質 (P) を持ち、かつ `Proj.IsM1(X)` である）が成り立つことを示す（`[D-L4]`）。さらに $Y_1$ が高々可算個の局所閉 Fréchet–Urysohn 部分空間で覆われる $M_3$ 空間である場合にも拡張する（`[D-L5]`）。
  - **依存状態の透明性**：`[D-L4]`(a)（全部分空間が性質 (P) を持つ）および `[D-L4]`(b)（孤立点が稠密な部分空間は $K_H=\emptyset$ で $M_1$）は `[L-0397]` を**使わない**。`[D-L4]`(c)（`P4-M` の結論 `Proj.IsM1(X)`）は非形式検証済み・形式未着手（LLM 検証のみ）の `[L-0397]`(b)(c) を使用する。`[D-L5]` はさらに非形式検証済み・形式未着手の `[L-0441]`(iv) を使用する。
  - **未達の範囲**：最終標的（全ての Fréchet–Urysohn $M_3$ 空間が型 $\mathfrak B$ か否か）および Fréchet–Urysohn $M_3$ 空間 2 つの積 $Y_1\times Y_2$ の全部分空間の $M_1$ 性は、本草稿では未解決である。

## 概略（5〜10行）
1. 標的 `P4-M` は、台帳補題 `[L-0281]`(1)・`[L-0290]`・`[L-0317]`(1)・`[L-0397]`(c) を用いると、「$Y_1\times M$ の任意の部分空間 $Y$ で孤立点の集合 $D$ が稠密なものについて、全ての $p\in Y\setminus D$ が $A_H(Y)$（`[L-0188]` の定義）に属する」という命題と同値になる（`[D-L4]` の冒頭・証明参照）。
2. まず $M_3$ 空間 2 つの直積は $M_2$ 経由で $M_3$ であることを示す（`[D-L1]`）。したがって $Y_1\times M$ の任意の部分空間は $M_3$ である。
3. 孤立点集合 $D\subseteq Y$ に $p$ へ収束する点列があれば、尾部集合族 $\{W_m\}_{m\in\mathbb N}$ が $p\in A_H(Y)$ を証する（`[D-L2]`）。
4. $p=(x,y)\in Y\setminus D$ に対し、$M$ の第一可算・$T_3$ 性で $\operatorname{cl}_M(V_{n+1})\subseteq V_n$、$V_0=M$、$\bigcap_n\operatorname{cl}_M(V_n)=\{y\}$ となる開近傍基 $\{V_n\}$ をとり、$D_\infty:=D\cap(Y_1\times\{y\})$、$E_n:=D\cap(Y_1\times(V_n\setminus V_{n+1}))$、$A_n:=\pi_1(E_n)$ と分解する（`[D-L3]`）。
5. (i) $p\in\operatorname{cl}_Y(D_\infty)$ なら $Y_1$ の Fréchet–Urysohn 性で $p$ に収束する $D_\infty$ の点列が得られ `[D-L2]` で決着。(ii) $p\notin\operatorname{cl}_Y(D_\infty)$ で $S:=\{n\in\mathbb N:x\in\operatorname{cl}_{Y_1}(A_n)\}$ が無限なら、`[L-0007]` の閉層化 $G(\{x\},n)$ 内に各 $n\in S$ で $x$ に収束する点列 $(x_{n,k})_k$（$d_{n,k}=(x_{n,k},y_{n,k})\in E_n$）を選び、尾部和 $W_{N,f}:=\bigcup_{n\in S,n\ge N}\{d_{n,k}:k\ge f(n)\}$ の全体 $\mathcal W$ が単一 CP 開族をなすことを示す（$z\ne p$ のときは $V_{M_0}$ または $G(\{x\},M_0)$ で $n\ge M_0$ を一様に避け、有限個の $n<M_0$ と $\min f_W(n)$ に帰着）。(iii) $S$ が有限なら十分大きい $N_0$ で $\bigcup_{n\ge N_0}A_n$ の点列が $x$ に収束し、各 $A_n$（$n\ge N_0$）は $x$ を閉包に含まないため添字 $n_k\to\infty$ となり $d_k\to p$、再び `[D-L2]` で決着する。
6. 以上から全部分空間 $X\subseteq Y_1\times M$ が性質 (P) を持ち、`[L-0397]`(c) により $M_1$ である（`[D-L4]`）。さらに `[L-0441]`(iv) を組み合わせて、$Y_1$ が局所閉 Fréchet–Urysohn 部分空間の可算被覆を持つ $M_3$ 空間の場合に拡張する（`[D-L5]`）。

## 補題と証明

### D-L1
- **主張**: $(Y_1,\tau_1),(Y_2,\tau_2)\in\mathrm{Type\ 0}$ がともに $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、空を許す）であるならば、直積位相 $\tau_{\mathrm{prod}}$ を備えた直積空間 $Y_1\times Y_2$ も $M_3$ 空間（`Proj.IsM3`）である。
- **依存**: `[L-0146]`（形式検証済み）、`[L-0107]`(1)（計画にない・形式検証済み）、`[L-0127]`(1)（計画にない・形式検証済み）。
- **証明**:
  1. $Y_1=\emptyset$ または $Y_2=\emptyset$ のとき、$Y_1\times Y_2=\emptyset$ である。空空間は $T_1$ 性が空に成り立ち、$S(\emptyset,n):=\emptyset$ により `Proj.IsM3` を満たす。以下 $Y_1\ne\emptyset$ かつ $Y_2\ne\emptyset$ とする。
  2. `[L-0146]` により各 $Y_i$（$i\in\{1,2\}$）は $M_2$ 空間（$T_3$ かつ $\sigma$-CP 準基を持つ）である。`[L-0107]`(1) により、各 $Y_i$ は閉集合からなる $\sigma$-CP 準基 $\mathcal Q^{(i)}=\bigcup_{n\in\mathbb N}\mathcal Q^{(i)}_n$ を持つ（各 $\mathcal Q^{(i)}_n$ は $Y_i$ の閉集合からなる CP 族で、任意の $a\in U\in\tau_i$ に対しある $n\in\mathbb N$ と $Q\in\mathcal Q^{(i)}_n$ が存在して $a\in\operatorname{int}_{Y_i}(Q)\subseteq Q\subseteq U$）。
  3. **($T_3$ 性)**：相異なる $(a,b),(a',b')\in Y_1\times Y_2$ について、$a\ne a'$ なら $Y_1$ の $T_1$ 性より $a\in U_1,a'\notin U_1$ なる $U_1\in\tau_1$ をとれば $U_1\times Y_2\in\tau_{\mathrm{prod}}$ が $(a,b)$ を含み $(a',b')$ を含まない；$b\ne b'$ のときも $Y_1\times U_2$ で同様。よって $Y_1\times Y_2$ は $T_1$ 空間である。正則性について、$(a,b)\in W\in\tau_{\mathrm{prod}}$ とすると直積位相の定義より $(a,b)\in U_1\times U_2\subseteq W$ となる $U_1\in\tau_1,U_2\in\tau_2$ がある。各 $Y_i$ の正則性（`SPEC.md` §2.1）より $a\in V_1\subseteq\operatorname{cl}_{Y_1}(V_1)\subseteq U_1$ なる $V_1\in\tau_1$ と $b\in V_2\subseteq\operatorname{cl}_{Y_2}(V_2)\subseteq U_2$ なる $V_2\in\tau_2$ をとる。一般に閉集合 $F_1\subseteq Y_1,F_2\subseteq Y_2$ の積 $F_1\times F_2$ は補集合 $((Y_1\setminus F_1)\times Y_2)\cup(Y_1\times(Y_2\setminus F_2))$ が開集合ゆえ閉集合である。よって $(a,b)\in V_1\times V_2\subseteq\operatorname{cl}(V_1\times V_2)\subseteq\operatorname{cl}_{Y_1}(V_1)\times\operatorname{cl}_{Y_2}(V_2)\subseteq U_1\times U_2\subseteq W$。したがって $Y_1\times Y_2$ は $T_3$ 空間である。
  4. **($\sigma$-CP 準基の構成)**：各 $(m,n)\in\mathbb N\times\mathbb N$ に対し $\mathcal R_{m,n}:=\{Q_1\times Q_2:Q_1\in\mathcal Q^{(1)}_m,\ Q_2\in\mathcal Q^{(2)}_n\}$ とおく。全単射 $\varphi:\mathbb N\to\mathbb N\times\mathbb N$ を1つ固定し、$\mathcal R:=\bigcup_{k\in\mathbb N}\mathcal R_{\varphi(k)}$ とおく。
  5. **(各 $\mathcal R_{m,n}$ の CP 性)**：任意の部分族 $\mathcal A'\subseteq\mathcal R_{m,n}$ をとる。ステップ 3 の注意より各 $R\in\mathcal A'$ は閉集合ゆえ、$\bigcup_{R\in\mathcal A'}\operatorname{cl}(R)=\bigcup\mathcal A'\subseteq\operatorname{cl}(\bigcup\mathcal A')$。逆包含を示すため $\bigcup\mathcal A'$ が閉であることを確かめる。任意の $(a,b)\in(Y_1\times Y_2)\setminus\bigcup\mathcal A'$ をとる（$\mathcal A'=\emptyset$ のときも $\bigcup\mathcal A'=\emptyset$ で以下の論証がそのまま通る）。
     $$\mathcal A_1:=\{Q_1\in\mathcal Q^{(1)}_m:a\notin Q_1\},\qquad \mathcal A_2:=\{Q_2\in\mathcal Q^{(2)}_n:b\notin Q_2\}$$
     とおく。$\mathcal Q^{(1)}_m,\mathcal Q^{(2)}_n$ は閉集合の CP 族であるから、$\bigcup\mathcal A_1$ は $Y_1$ で閉、$\bigcup\mathcal A_2$ は $Y_2$ で閉であり（空族の和は空集合ゆえ閉）、かつ $a\notin\bigcup\mathcal A_1$、$b\notin\bigcup\mathcal A_2$ である。よって $O_1:=Y_1\setminus\bigcup\mathcal A_1\in\tau_1$、$O_2:=Y_2\setminus\bigcup\mathcal A_2\in\tau_2$ に対し $O_1\times O_2$ は $(a,b)$ の開近傍である。もし $(u,v)\in(O_1\times O_2)\cap(Q_1\times Q_2)$ となる $Q_1\times Q_2\in\mathcal A'$（$Q_1\in\mathcal Q^{(1)}_m,Q_2\in\mathcal Q^{(2)}_n$）があれば、$u\in O_1\cap Q_1$ より $Q_1\notin\mathcal A_1$ すなわち $a\in Q_1$ であり、同様に $v\in O_2\cap Q_2$ より $Q_2\notin\mathcal A_2$ すなわち $b\in Q_2$ となって $(a,b)\in Q_1\times Q_2\subseteq\bigcup\mathcal A'$ に矛盾する。したがって $(O_1\times O_2)\cap\bigcup\mathcal A'=\emptyset$ となり、$\bigcup\mathcal A'$ は閉である。ゆえに各 $\mathcal R_{\varphi(k)}$ は CP 族である。
  6. **(準基性)**：任意の $(a,b)\in W\in\tau_{\mathrm{prod}}$ をとる。$(a,b)\in U_1\times U_2\subseteq W$ となる $U_1\in\tau_1,U_2\in\tau_2$ をとる。ステップ 2 より $m,n\in\mathbb N$ と $Q_1\in\mathcal Q^{(1)}_m,Q_2\in\mathcal Q^{(2)}_n$ が存在して $a\in\operatorname{int}_{Y_1}(Q_1)\subseteq Q_1\subseteq U_1$ かつ $b\in\operatorname{int}_{Y_2}(Q_2)\subseteq Q_2\subseteq U_2$。開集合 $\operatorname{int}_{Y_1}(Q_1)\times\operatorname{int}_{Y_2}(Q_2)$ は $Q_1\times Q_2$ に含まれるので、
     $$(a,b)\in\operatorname{int}_{Y_1}(Q_1)\times\operatorname{int}_{Y_2}(Q_2)\subseteq\operatorname{int}(Q_1\times Q_2)\subseteq Q_1\times Q_2\subseteq U_1\times U_2\subseteq W.$$
     $\varphi$ の全射性より $Q_1\times Q_2\in\mathcal R$ である。
  7. ステップ 3, 5, 6 より $Y_1\times Y_2$ は $M_2$ 空間（`SPEC.md` §2.5）であり、`[L-0127]`(1) により $M_3$ 空間である。∎

### D-L2
- **主張**: $(Y,\tau_Y)\in\mathrm{Type\ 0}$ を任意の位相空間（分離公理は仮定しない）、$D\subseteq Y$ を全ての $d\in D$ が $\{d\}\in\tau_Y$ を満たす部分集合、$p\in Y$ を点とする。$D$ の点列 $(d_k)_{k\in\mathbb N}$ が $Y$ において $p$ に収束するならば、$p\in A_H(Y)$（`[L-0188]` の定義）である。
- **依存**: `[L-0188]`（計画にない・形式検証済み；$A_H$ の定義の参照のみ）。
- **証明**:
  1. 各 $m\in\mathbb N$ に対し $W_m:=\{d_k:k\in\mathbb N,\ k\ge m\}$ とおき、$\mathcal W:=\{W_m:m\in\mathbb N\}$ と定める（$p\in D$ や $d_k$ の相異性は仮定しない）。
  2. **(開性)**：各 $m\in\mathbb N$ について $W_m\subseteq D$ であり、仮定より各 $d\in D$ で $\{d\}\in\tau_Y$ なので、$W_m=\bigcup_{k\ge m}\{d_k\}\in\tau_Y$。
  3. **(閉包所属)**：任意の $m\in\mathbb N$ と任意の $O\in\tau_Y$（$p\in O$）をとる。$d_k\to p$ よりある $K\in\mathbb N$ が存在して $\forall k\ge K,\ d_k\in O$。$k:=\max(m,K)$ とおくと $d_k\in W_m\cap O$ である。よって $p\in\operatorname{cl}_Y(W_m)$。
  4. **(細分性)**：任意の $O\in\tau_Y$（$p\in O$）に対し、$d_k\to p$ よりある $m\in\mathbb N$ が存在して $\forall k\ge m,\ d_k\in O$、すなわち $W_m\subseteq O$。
  5. **(CP 性)**：任意の部分族 $\mathcal W'\subseteq\mathcal W$ をとる。包含 $\bigcup_{W\in\mathcal W'}\operatorname{cl}_Y(W)\subseteq\operatorname{cl}_Y(\bigcup\mathcal W')$ は常に成り立つ。$\mathcal W'=\emptyset$ なら $\operatorname{cl}_Y(\emptyset)=\emptyset$ より逆包含も成り立つ。$\mathcal W'\ne\emptyset$ のとき、集合 $I:=\{m\in\mathbb N:W_m\in\mathcal W'\}$ は空でない（$\mathcal W'\subseteq\mathcal W$ による）ので最小元 $m_0:=\min I$ を持つ。任意の $W\in\mathcal W'$ に対し $W=W_m$ となる $m\in I$ があり、$m\ge m_0$ より $W_m\subseteq W_{m_0}$。また $W_{m_0}\in\mathcal W'$ ゆえ $\bigcup\mathcal W'=W_{m_0}$。したがって $\operatorname{cl}_Y(\bigcup\mathcal W')=\operatorname{cl}_Y(W_{m_0})\subseteq\bigcup_{W\in\mathcal W'}\operatorname{cl}_Y(W)$。
  6. ステップ 2〜5 より、単一 CP 開族 $\mathcal W$ が `[L-0188]` の $A_H(Y)$ の条件を $p$ において満たすので $p\in A_H(Y)$ である。∎

### D-L3
- **主張**: $(Y_1,\tau_1),(M,\tau_M)\in\mathrm{Type\ 0}$ とし、次を仮定する。
  - `Proj.IsM3(Y_1)` かつ $(Y_1,\tau_1)$ は Fréchet–Urysohn 空間；
  - $(M,\tau_M)$ は $T_3$ 空間（`SPEC.md` §2.1：$T_1$ かつ正則）かつ第一可算空間；
  - $Y\subseteq Y_1\times M$ に直積位相 $\tau_{\mathrm{prod}}$ からの部分空間位相 $\tau_Y$ を入れ、$D\subseteq Y$ が (i) $\forall d\in D,\ \{d\}\in\tau_Y$ および (ii) $\operatorname{cl}_Y(D)=Y$ を満たす；
  - $p=(x,y)\in Y\setminus D$。
  このとき $p\in A_H(Y)$（`[L-0188]` の定義）である。
- **依存**: `[L-0002]`（計画にない・形式検証済み）、`[L-0007]`（計画にない・形式検証済み）、`[L-0188]`（計画にない・形式検証済み；定義のみ）、`[D-L2]`。（選択公理 `Classical.choice` を使用する。）
- **証明**:
  なお $p=(x,y)\in Y\subseteq Y_1\times M$ および $p\in\operatorname{cl}_Y(D)$ より、$Y_1,M,Y,D$ はいずれも空でない。$\pi_1:Y_1\times M\to Y_1$ を第1座標射影とする。
  1. **($M$ における近傍基 $\{V_n\}$ の構成)**：$M$ の第一可算性より $y$ の可算開近傍基 $\{U_n\}_{n\in\mathbb N}\subseteq\tau_M$ をとる。$V_0:=M$ とし、$V_n\in\tau_M$（$y\in V_n$）が定まったとき、$M$ の正則性（`SPEC.md` §2.1）を開近傍 $V_n\cap U_n\ni y$ に適用して、
     $$y\in V_{n+1}\subseteq\operatorname{cl}_M(V_{n+1})\subseteq V_n\cap U_n$$
     を満たす $V_{n+1}\in\tau_M$ を選ぶ（可算選択）。帰納法により全 $n\in\mathbb N$ で $y\in V_n\in\tau_M$ かつ $m\le n\implies V_n\subseteq V_m$ である。
     - (V1) 任意の $O\in\tau_M$（$y\in O$）に対しある $n\in\mathbb N$ で $U_n\subseteq O$、ゆえに $V_{n+1}\subseteq U_n\subseteq O$。
     - (V2) $\bigcap_{n\in\mathbb N}\operatorname{cl}_M(V_n)=\{y\}$（したがって $\bigcap_{n\in\mathbb N}V_n=\{y\}$）。実際、$y\in V_n\subseteq\operatorname{cl}_M(V_n)$。逆に $b\in M\setminus\{y\}$ なら $M$ の $T_1$ 性より $M\setminus\{b\}\in\tau_M$ が $y$ を含むので、(V1) よりある $n\in\mathbb N$ で $V_n\subseteq M\setminus\{b\}$、ゆえに $\operatorname{cl}_M(V_{n+1})\subseteq V_n\subseteq M\setminus\{b\}$ となり $b\notin\operatorname{cl}_M(V_{n+1})$。
     - (V3) 任意の $N\in\mathbb N$ に対し $V_N\setminus\{y\}=\bigcup_{n\ge N}(V_n\setminus V_{n+1})$（右辺の各項は互いに素）。実際、右辺 $\subseteq$ 左辺は $n\ge N\implies V_n\subseteq V_N$ と $y\in V_{n+1}$ による。互いに素なことは $N\le n_1<n_2\implies V_{n_2}\subseteq V_{n_1+1}$ による。左辺 $\subseteq$ 右辺について、$u\in V_N\setminus\{y\}$ とすると (V2) より $\{m\in\mathbb N:u\notin V_m\}$ は非空で最小元 $m_0$ を持つ。$k\le N$ では $u\in V_N\subseteq V_k$ なので $m_0\ge N+1$。$n:=m_0-1\ge N$ とおけば $u\in V_n\setminus V_{n+1}$。
  2. **($Y_1$ における層化近傍列 $\{G_n\}$ の構成)**：`Proj.IsM3(Y_1)` より $Y_1$ は $T_1$（`[L-0002]`）なので $\{x\}$ は $Y_1$ の閉集合である。`[L-0007]` を $Y_1$ に適用して得られる写像 $G$ に対し $G_n:=G(\{x\},n)$（$n\in\mathbb N$）とおく。`[L-0007]`(1)(3) より、各 $G_n\in\tau_1$、$x\in G_{n+1}\subseteq G_n$（ゆえに $m\le n\implies G_n\subseteq G_m$）、かつ $\bigcap_{n\in\mathbb N}\operatorname{cl}_{Y_1}(G_n)=\{x\}$。
  3. **($D$ の分割と場合分け)**：
     $$D_\infty:=D\cap(Y_1\times\{y\}),\qquad E_n:=D\cap\bigl(Y_1\times(V_n\setminus V_{n+1})\bigr)\quad(n\in\mathbb N),$$
     $$A_n:=\pi_1(E_n)\subseteq Y_1\quad(n\in\mathbb N),\qquad S:=\{n\in\mathbb N:x\in\operatorname{cl}_{Y_1}(A_n)\}$$
     とおく。次の3つの場合に分ける（これらは排他的かつ網羅的である）。
  4. **(Case 1: $p\in\operatorname{cl}_Y(D_\infty)$)**：$A_\infty:=\pi_1(D_\infty)\subseteq Y_1$ とおく。任意の $U_1\in\tau_1$（$x\in U_1$）に対し $(U_1\times M)\cap Y\in\tau_Y$ が $p$ を含むので、$p\in\operatorname{cl}_Y(D_\infty)$ よりある $(a,b)\in D_\infty\cap(U_1\times M)$ があり、$a\in A_\infty\cap U_1$。よって $x\in\operatorname{cl}_{Y_1}(A_\infty)$。$Y_1$ の Fréchet–Urysohn 性より $A_\infty$ の点列 $(x_k)_{k\in\mathbb N}$ で $x_k\to x$（$Y_1$ において）となるものがある。$d_k:=(x_k,y)$ とおく。$x_k\in\pi_1(D_\infty)$ かつ $D_\infty$ の第2座標は常に $y$ なので、各 $d_k\in D_\infty\subseteq D$ である。任意の $O\in\tau_Y$（$p\in O$）に対し $(U_1\times U_2)\cap Y\subseteq O$ となる $U_1\in\tau_1$（$x\in U_1$）と $U_2\in\tau_M$（$y\in U_2$）をとると、$x_k\to x\in U_1$ よりある $K\in\mathbb N$ で $\forall k\ge K,\ x_k\in U_1$、ゆえに $d_k=(x_k,y)\in(U_1\times U_2)\cap Y\subseteq O$。よって $d_k\to p$（$Y$ において）となり、`[D-L2]` より $p\in A_H(Y)$。
  5. **(Case 2: $p\notin\operatorname{cl}_Y(D_\infty)$ かつ $S$ が無限集合)**：各 $n\in S$ について、$x\in\operatorname{cl}_{Y_1}(A_n)$ かつ $x\in G_n\in\tau_1$ である。任意の $U_1\in\tau_1$（$x\in U_1$）に対し $U_1\cap G_n\in\tau_1$ が $x$ を含むので $(U_1\cap G_n)\cap A_n=U_1\cap(A_n\cap G_n)\ne\emptyset$、すなわち $x\in\operatorname{cl}_{Y_1}(A_n\cap G_n)$。$Y_1$ の Fréchet–Urysohn 性（および選択公理）により、各 $n\in S$ に対して $A_n\cap G_n$ の点列 $(x_{n,k})_{k\in\mathbb N}$ で $x_{n,k}\to x$（$Y_1$ において、$k\to\infty$）となるものを選び、さらに各 $(n,k)\in S\times\mathbb N$ について $x_{n,k}\in A_n=\pi_1(E_n)$ より $y_{n,k}\in V_n\setminus V_{n+1}$ を $d_{n,k}:=(x_{n,k},y_{n,k})\in E_n\subseteq D$ となるように選ぶ。全 $(n,k)\in S\times\mathbb N$ で $d_{n,k}\in D$、$x_{n,k}\in G_n$、$y_{n,k}\in V_n$ が成り立つ。
     各 $N\in\mathbb N$ と各写像 $f:S\to\mathbb N$（$f\in\mathbb N^S$）に対し、
     $$W_{N,f}:=\bigcup_{\substack{n\in S\\ n\ge N}}\{d_{n,k}:k\in\mathbb N,\ k\ge f(n)\}$$
     とおき、単一の族 $\mathcal W:=\{W_{N,f}:N\in\mathbb N,\ f\in\mathbb N^S\}$ を定める。以下、`[L-0188]` の $A_H(Y)$ の4条件を検証する。
     - **5a (開性)**：全ての $W_{N,f}$ は $D$ の部分集合であるから、仮定 (i) より $W_{N,f}=\bigcup_{d\in W_{N,f}}\{d\}\in\tau_Y$。
     - **5b (閉包所属)**：$N\in\mathbb N$、$f\in\mathbb N^S$、および $O\in\tau_Y$（$p\in O$）を任意にとる。$(U_1\times U_2)\cap Y\subseteq O$ となる $U_1\in\tau_1$（$x\in U_1$）と $U_2\in\tau_M$（$y\in U_2$）をとる。(V1) より $V_{N_1}\subseteq U_2$ となる $N_1\in\mathbb N$ がある。$S\subseteq\mathbb N$ は無限集合なので $n\ge\max(N,N_1)$ を満たす $n\in S$ が存在する。$x_{n,k}\to x\in U_1$ よりある $K\in\mathbb N$ で $\forall k\ge K,\ x_{n,k}\in U_1$。$k:=\max(f(n),K)$ とおけば $x_{n,k}\in U_1$、$y_{n,k}\in V_n\subseteq V_{N_1}\subseteq U_2$、$d_{n,k}\in D\subseteq Y$ ゆえ $d_{n,k}\in W_{N,f}\cap O$。よって $p\in\operatorname{cl}_Y(W_{N,f})$。
     - **5c (細分性)**：任意の $O\in\tau_Y$（$p\in O$）に対し、$(U_1\times U_2)\cap Y\subseteq O$ となる $U_1\in\tau_1$（$x\in U_1$）と $U_2\in\tau_M$（$y\in U_2$）をとる。(V1) より $V_N\subseteq U_2$ となる $N\in\mathbb N$ を選ぶ。各 $n\in S$ について $x_{n,k}\to x\in U_1$ より $\{K\in\mathbb N:\forall k\ge K,\ x_{n,k}\in U_1\}$ は空でないので、その元（たとえば最小元）を $f(n)$ と定める。これで写像 $f\in\mathbb N^S$ が定まる。任意の $u\in W_{N,f}$ を $u=d_{n,k}$（$n\in S,n\ge N,k\ge f(n)$）と書けば、$x_{n,k}\in U_1$、$y_{n,k}\in V_n\subseteq V_N\subseteq U_2$、$u\in D\subseteq Y$ より $u\in(U_1\times U_2)\cap Y\subseteq O$。よって $W_{N,f}\subseteq O$。
     - **5d (CP 性)**：任意の部分族 $\mathcal W'\subseteq\mathcal W$ をとる。包含 $\bigcup_{W\in\mathcal W'}\operatorname{cl}_Y(W)\subseteq\operatorname{cl}_Y(\bigcup\mathcal W')$ は常に成り立つ。逆包含を示すため、任意の $z=(a,b)\in\operatorname{cl}_Y(\bigcup\mathcal W')$ をとる。$\operatorname{cl}_Y(\emptyset)=\emptyset$ より $\mathcal W'\ne\emptyset$ である。
       - $z=p$ のとき：$\mathcal W'$ の元 $W$ を1つとれば、5b より $z=p\in\operatorname{cl}_Y(W)\subseteq\bigcup_{W\in\mathcal W'}\operatorname{cl}_Y(W)$。
       - $z\ne p$ のとき：$b\ne y$ または（$b=y$ かつ）$a\ne x$ である。
         - $b\ne y$ なら (V2) より $b\notin\operatorname{cl}_M(V_{M_0})$ となる $M_0\in\mathbb N$ があり、$Q:=Y_1\times(M\setminus\operatorname{cl}_M(V_{M_0}))$ は $Y_1\times M$ の開集合で $z\in Q$ を満たす。任意の $n\in S$（$n\ge M_0$）と任意の $k\in\mathbb N$ に対し $y_{n,k}\in V_n\subseteq V_{M_0}\subseteq\operatorname{cl}_M(V_{M_0})$ ゆえ $d_{n,k}\notin Q$。
         - $b=y$ かつ $a\ne x$ ならステップ 2 の $\bigcap_n\operatorname{cl}_{Y_1}(G_n)=\{x\}$ より $a\notin\operatorname{cl}_{Y_1}(G_{M_0})$ となる $M_0\in\mathbb N$ があり、$Q:=(Y_1\setminus\operatorname{cl}_{Y_1}(G_{M_0}))\times M$ は $Y_1\times M$ の開集合で $z\in Q$ を満たす。任意の $n\in S$（$n\ge M_0$）と任意の $k\in\mathbb N$ に対し $x_{n,k}\in G_n\subseteq G_{M_0}\subseteq\operatorname{cl}_{Y_1}(G_{M_0})$ ゆえ $d_{n,k}\notin Q$。
         いずれの場合も $Q\cap Y\in\tau_Y$ は $z$ を含み、任意の $O\in\tau_Y$（$z\in O$）で $O\cap Q\cap Y\in\tau_Y$ が $z$ を含むため $(O\cap Q\cap Y)\cap\bigcup\mathcal W'=O\cap(Q\cap\bigcup\mathcal W')\ne\emptyset$、すなわち $z\in\operatorname{cl}_Y(Q\cap\bigcup\mathcal W')$。
         各 $W\in\mathcal W'$ に対し $W=W_{N_W,f_W}$ となる表現 $(N_W,f_W)\in\mathbb N\times\mathbb N^S$ を1つずつ選ぶ（選択公理）。$F:=\{n\in S:n<M_0\}$（有限集合；$M_0=0$ なら $F=\emptyset$）とし、各 $n\in F$ に対し
         $$R_n:=\bigcup\bigl\{\{d_{n,k}:k\in\mathbb N,\ k\ge f_W(n)\}:W\in\mathcal W',\ N_W\le n\bigr\}$$
         とおく。任意の $u\in Q\cap\bigcup\mathcal W'$ に対し $u\in W=W_{N_W,f_W}$ となる $W\in\mathcal W'$ をとれば、$u=d_{n,k}$（$n\in S,n\ge N_W,k\ge f_W(n)$）と書け、$u\in Q$ より $n<M_0$ ゆえ $n\in F$ となり $u\in R_n$。よって $Q\cap\bigcup\mathcal W'\subseteq\bigcup_{n\in F}R_n$。$F$ は有限なので（$F=\emptyset$ でも $\operatorname{cl}_Y(\emptyset)=\emptyset$ より）
         $$z\in\operatorname{cl}_Y\Bigl(\bigcup_{n\in F}R_n\Bigr)=\bigcup_{n\in F}\operatorname{cl}_Y(R_n).$$
         したがってある $n_0\in F$ で $z\in\operatorname{cl}_Y(R_{n_0})$ となる。とくに $R_{n_0}\ne\emptyset$ ゆえ $K:=\{f_W(n_0):W\in\mathcal W',\ N_W\le n_0\}\subseteq\mathbb N$ は空でなく、最小元 $m_0:=\min K$ を持つ。$N_{W_0}\le n_0$ かつ $f_{W_0}(n_0)=m_0$ を満たす $W_0\in\mathcal W'$ を1つとる。$N_W\le n_0$ を満たす全ての $W\in\mathcal W'$ で $f_W(n_0)\ge m_0$ ゆえ $\{d_{n_0,k}:k\ge f_W(n_0)\}\subseteq\{d_{n_0,k}:k\ge m_0\}$ であり、よって
         $$R_{n_0}\subseteq\{d_{n_0,k}:k\ge m_0\}=\{d_{n_0,k}:k\ge f_{W_0}(n_0)\}\subseteq W_{N_{W_0},f_{W_0}}=W_0$$
         （最後の包含は $n_0\in F\subseteq S$ および $N_{W_0}\le n_0$ による）。したがって $z\in\operatorname{cl}_Y(R_{n_0})\subseteq\operatorname{cl}_Y(W_0)\subseteq\bigcup_{W\in\mathcal W'}\operatorname{cl}_Y(W)$。
     以上 5a〜5d より $p\in A_H(Y)$。
  6. **(Case 3: $p\notin\operatorname{cl}_Y(D_\infty)$ かつ $S$ が有限集合)**：$S=\emptyset$ なら $N_0:=0$、$S\ne\emptyset$ なら $N_0:=\max S+1$ とおくと、全ての $n\ge N_0$ で $n\notin S$、すなわち $x\notin\operatorname{cl}_{Y_1}(A_n)$ である。
     - **6a ($p\in\operatorname{cl}_Y(\bigcup_{n\ge N_0}E_n)$)**：任意の $O\in\tau_Y$（$p\in O$）をとる。$p\notin\operatorname{cl}_Y(D_\infty)$ より $O'\cap D_\infty=\emptyset$ なる $O'\in\tau_Y$（$p\in O'$）がある。$(U_1\times U_2)\cap Y\subseteq O\cap O'$ なる $U_1\in\tau_1$（$x\in U_1$）と $U_2\in\tau_M$（$y\in U_2$）をとり、(V1) より $V_{N_1}\subseteq U_2$ なる $N_1\in\mathbb N$ を選ぶ。$N_2:=\max(N_0,N_1)$ とおくと $(U_1\times V_{N_2})\cap Y\in\tau_Y$ は $p$ を含み $V_{N_2}\subseteq V_{N_1}\subseteq U_2$。仮定 (ii) より $d=(a,b)\in D\cap((U_1\times V_{N_2})\cap Y)$ が存在する。$d\in O'$ より $d\notin D_\infty$ なので $b\ne y$、よって $b\in V_{N_2}\setminus\{y\}$。(V3) より $n\ge N_2\ge N_0$ で $b\in V_n\setminus V_{n+1}$ となる $n$ があり、$d\in E_n\subseteq\bigcup_{m\ge N_0}E_m$ かつ $d\in O$。よって $p\in\operatorname{cl}_Y(\bigcup_{n\ge N_0}E_n)$。
     - **6b ($x\in\operatorname{cl}_{Y_1}(\bigcup_{n\ge N_0}A_n)$)**：任意の $U_1\in\tau_1$（$x\in U_1$）に対し $(U_1\times M)\cap Y\in\tau_Y$ が $p$ を含むので、6a よりある $(a,b)\in(U_1\times M)\cap\bigcup_{n\ge N_0}E_n$ があり、$a\in U_1\cap\bigcup_{n\ge N_0}A_n$。
     - **6c (点列 $d_k\to p$ の構成)**：$Y_1$ の Fréchet–Urysohn 性より $\bigcup_{n\ge N_0}A_n$ の点列 $(x_k)_{k\in\mathbb N}$ で $x_k\to x$（$Y_1$ において）となるものをとる。各 $k\in\mathbb N$ について、$n_k\ge N_0$ と $y_k\in V_{n_k}\setminus V_{n_k+1}$ を $x_k\in A_{n_k}$ かつ $d_k:=(x_k,y_k)\in E_{n_k}\subseteq D$ となるように選ぶ（可算選択）。
       全ての $M_0\in\mathbb N$ に対しある $K_0\in\mathbb N$ で $\forall k\ge K_0,\ n_k\ge M_0$ であることを示す。背理法で、ある $M_0\in\mathbb N$ に対し $J:=\{k\in\mathbb N:n_k<M_0\}$ が無限集合とする。全 $k\in\mathbb N$ で $n_k\ge N_0$ なので $J=\bigcup_{n\in\mathbb N,\,N_0\le n<M_0}\{k\in\mathbb N:n_k=n\}$ は有限和である（とくに $M_0\le N_0$ なら $J=\emptyset$ で矛盾）。よってある $n^*\in\mathbb N$（$N_0\le n^*<M_0$）で $J^*:=\{k\in\mathbb N:n_k=n^*\}$ が無限集合となる。任意の $U_1\in\tau_1$（$x\in U_1$）に対し $x_k\to x$ よりある $K\in\mathbb N$ で $\forall k\ge K,\ x_k\in U_1$ であり、$J^*$ の無限性から $k\ge K$ なる $k\in J^*$ をとれば $x_k\in U_1\cap A_{n^*}$。したがって $x\in\operatorname{cl}_{Y_1}(A_{n^*})$ となり、$n^*\ge N_0$ による $x\notin\operatorname{cl}_{Y_1}(A_{n^*})$ に矛盾する。
       最後に $d_k\to p$（$Y$ において）を確かめる。任意の $O\in\tau_Y$（$p\in O$）に対し $(U_1\times U_2)\cap Y\subseteq O$ なる $U_1\in\tau_1$（$x\in U_1$）と $U_2\in\tau_M$（$y\in U_2$）をとる。$x_k\to x\in U_1$ よりある $K_1\in\mathbb N$ で $\forall k\ge K_1,\ x_k\in U_1$。(V1) より $V_{M_0}\subseteq U_2$ なる $M_0\in\mathbb N$ をとり、上の事実からある $K_2\in\mathbb N$ で $\forall k\ge K_2,\ n_k\ge M_0$。すると全 $k\ge\max(K_1,K_2)$ で $x_k\in U_1$、$y_k\in V_{n_k}\subseteq V_{M_0}\subseteq U_2$、$d_k\in D\subseteq Y$ より $d_k\in(U_1\times U_2)\cap Y\subseteq O$。よって $d_k\to p$（$Y$ において）。
     - `[D-L2]` により $p\in A_H(Y)$。
  7. 以上 Case 1〜3 のすべてで $p\in A_H(Y)$ が成り立つ。∎

### D-L4
- **主張**: $(Y_1,\tau_1),(M,\tau_M)\in\mathrm{Type\ 0}$ とし、`Proj.IsM3(Y_1)`、$Y_1$ は Fréchet–Urysohn、かつ $M$ は第一可算な $M_3$ 空間（とくに任意の距離化可能空間 $M$ を含む）とする。直積空間 $Y_1\times M$ の任意の部分空間 $X\subseteq Y_1\times M$（部分空間位相、$X=\emptyset$ を許す）について、次が成り立つ。
  - (a) `Proj.IsM3(X)` であり、$X$ は性質 (P)（`[L-0370]` の定義）を持つ。
  - (b) $Y\subseteq Y_1\times M$ が孤立点の全体が稠密な部分空間であるならば、$K_H(Y)=\emptyset$ であり、かつ `Proj.IsM1(Y)` である。
  - (c) `Proj.IsM1(X)` であり、かつ $X$ の全ての閉集合は $X$ で CP 外開基を持つ。
  （注：(a) と (b) は `[L-0397]` を用いない。(c) は非形式検証済み・形式未着手の `[L-0397]`(b)(c) を用いる。$M$ の距離化可能性から第一可算 $M_3$ 性を出す段では非形式検証済み・形式未着手の `[L-0100]` を用いる。）
- **依存**: `[D-L1]`、`[D-L3]`、`[L-0002]`（計画にない・形式検証済み）、`[L-0005]`（計画にない・形式検証済み）、`[L-0100]`（計画にない・非形式検証済み・形式未着手；距離化可能 $M$ への特殊化のみ）、`[L-0188]`（計画にない・形式検証済み）、`[L-0281]`(1)（非形式検証済み・形式未着手）、`[L-0290]`（計画にない・非形式検証済み・形式未着手）、`[L-0317]`(1)（計画にない・非形式検証済み・形式未着手）、`[L-0370]`（計画にない・非形式検証済み・形式未着手；定義のみ）、`[L-0397]`(b)(c)（計画にない・非形式検証済み・形式未着手、R31 独立再検証済み；(c) のみ）。
- **証明**:
  1. **(距離化可能 $M$ の場合の確認)**：$M$ が距離 $d_M$ を持つ距離化可能空間ならば、`[L-0100]` より `Proj.IsM3(M)` である。また任意の $q\in M$ に対し可算開球族 $\{B_M(q,1/(n+1))\}_{n\in\mathbb N}$（$B_M(q,r):=\{u\in M:d_M(q,u)<r\}$）は $q$ の開近傍基をなす（任意の開近傍 $O\ni q$ に対し $B_M(q,r)\subseteq O$ となる $r>0$ があり、$1/(n+1)<r$ なる $n\in\mathbb N$ で $B_M(q,1/(n+1))\subseteq O$）ため $M$ は第一可算である（$M=\emptyset$ のときは空に成立）。
  2. **(全部分空間の $M_3$ 性)**：`[D-L1]` より `Proj.IsM3(Y_1 × M)` であり、`[L-0005]` より任意の部分空間 $X\subseteq Y_1\times M$ について `Proj.IsM3(X)` が成り立つ。また `[L-0002]` より $M$ は $T_3$ 空間である。
  3. **((b) の証明)**：$Y\subseteq Y_1\times M$ の孤立点の全体 $D^*:=\{d\in Y:\{d\}\in\tau_Y\}$ が $\operatorname{cl}_Y(D^*)=Y$ を満たすとする（$Y=\emptyset$ のときは $K_H(\emptyset)=\emptyset$ かつ空の開基で `Proj.IsM1(∅)` が成り立つ）。任意の $p\in Y$ をとる。
     - $p\in D^*$ のとき：$\{p\}\in\tau_Y$ であるから、単元族 $\mathcal W:=\{\{p\}\}$ は開集合の CP 族（部分族は $\emptyset$ と $\{\{p\}\}$ のみ）、$p\in\{p\}\subseteq\operatorname{cl}_Y(\{p\})$、かつ $p$ の任意の開近傍は $\{p\}$ を含む。よって $p\in A_H(Y)$。
     - $p\in Y\setminus D^*$ のとき：`[D-L3]` を $(Y,D^*,p)$ に適用して $p\in A_H(Y)$。
     したがって $A_H(Y)=Y$、すなわち $K_H(Y)=Y\setminus A_H(Y)=\emptyset$。ステップ 2 より `Proj.IsM3(Y)` なので、`[L-0281]`(1) より `Proj.IsM1(Y)` である。
  4. **((a) の証明)**：背理法で、ある部分空間 $X\subseteq Y_1\times M$（ステップ 2 より `Proj.IsM3(X)`）が性質 (P)（`[L-0370]`）を持たないとする（$X=\emptyset$ では性質 (P) は空に成り立つ）。するとある開集合 $O\subseteq X$ とある点 $p\in\operatorname{cl}_X(O)\setminus O$ が存在して $(O,p)$ で (P) が成り立たない。`[L-0290]` により部分空間 $O$ の閉離散部分集合 $D\subseteq O$ で $\operatorname{cl}_X(D)=D\cup(\operatorname{cl}_X(O)\setminus O)$ を満たすものが存在する。$Y:=\operatorname{cl}_X(D)$ に $X$ からの部分空間位相を入れる。$Y\subseteq X\subseteq Y_1\times M$ なので、$Y$ の $X$ からの部分空間位相は $Y_1\times M$ からの部分空間位相と一致する（任意の $U\in\tau_{\mathrm{prod}}$ で $(U\cap X)\cap Y=U\cap Y$）。`[L-0317]`(1) により、$Y$ は孤立点の全体が稠密な $M_3$ 空間であり、かつ $p\in K_H(Y)=Y\setminus A_H(Y)$ である。ところが (b) により $K_H(Y)=\emptyset$ であり矛盾。よって $X$ は性質 (P) を持つ。
  5. **((c) の証明)**：(a) より $X$ は性質 (P) を持つ $M_3$ 空間であるから、`[L-0397]`(b)(c) により `Proj.IsM1(X)` であり、かつ $X$ の全ての閉集合は $X$ で CP 外開基を持つ。∎

### D-L5（系：局所閉 Fréchet–Urysohn 可算被覆への拡張）
- **主張**: $(Y_1,\tau_1),(M,\tau_M)\in\mathrm{Type\ 0}$ とし、`Proj.IsM3(Y_1)`、$Y_1=\bigcup_{k\in\mathbb N}S_k$（各 $S_k$ は $Y_1$ の局所閉集合で空集合を許し、部分空間として Fréchet–Urysohn）、かつ $M$ は第一可算な $M_3$ 空間（とくに任意の距離化可能空間）とする。このとき $Y_1\times M$ の任意の部分空間 $X\subseteq Y_1\times M$ は `Proj.IsM1(X)` である。
- **依存**: `[D-L1]`、`[D-L4]`(c)、`[L-0005]`（計画にない・形式検証済み）、`[L-0441]`(iv)（非形式検証済み・形式未着手）。
- **証明**:
  1. `[D-L1]` と `[L-0005]` より `Proj.IsM3(X)` である。
  2. 各 $k\in\mathbb N$ について、$S_k=C_k\cap O_k$（$C_k$ は $Y_1$ の閉集合、$O_k$ は $Y_1$ の開集合）と書ける。$X_k:=X\cap(S_k\times M)$ とおくと $X_k=(X\cap(C_k\times M))\cap(X\cap(O_k\times M))$ であり、$X\cap(C_k\times M)$ は $X$ で閉（補集合 $X\cap((Y_1\setminus C_k)\times M)$ が $X$ で開）、$X\cap(O_k\times M)$ は $X$ で開なので、$X_k$ は $X$ の局所閉部分集合である。また $Y_1=\bigcup_{k\in\mathbb N}S_k$ より $X=\bigcup_{k\in\mathbb N}X_k$。
  3. 各 $k\in\mathbb N$ について、$S_k$ の部分空間位相と $\tau_M$ の直積位相は $Y_1\times M$ の部分空間 $S_k\times M$ としての位相と一致する（基本開集合 $(U_1\cap S_k)\times U_2=(U_1\times U_2)\cap(S_k\times M)$ が一致するため）。よって $X_k$ が $X$ から受け継ぐ部分空間位相は $S_k\times M$（直積位相）から受け継ぐ部分空間位相と一致する。
  4. 各 $k\in\mathbb N$ で、`[L-0005]` より `Proj.IsM3(S_k)` であり、仮定より $S_k$ は Fréchet–Urysohn である。よって `[D-L4]`(c) を $(S_k,M,X_k)$ に適用して `Proj.IsM1(X_k)` を得る。
  5. 以上より `Proj.IsM3(X)` が高々可算個の局所閉 $M_1$ 部分空間 $\{X_k\}_{k\in\mathbb N}$ で覆われるので、`[L-0441]`(iv) により `Proj.IsM1(X)` である。∎

## 目標の証明（または反例）
- **中間主張 `P4-M` の証明**：`[D-L4]`(c)（ステップ 1 の距離化可能 $M$ への特殊化を含む）により、
  $$\forall (Y_1,\tau_1),(M,\tau_M)\in\mathrm{Type\ 0},\quad \bigl(\mathrm{Proj.IsM3}(Y_1)\land Y_1\text{ は Fréchet–Urysohn}\land M\text{ は距離化可能}\implies \forall X\subseteq Y_1\times M,\ \mathrm{Proj.IsM1}(X)\bigr)$$
  が成り立つ。さらに `[D-L4]`(a)(b) により `[L-0397]` を仮定せずとも、$Y_1\times M$ の全部分空間が性質 (P) を持つこと、および孤立点が稠密な全部分空間が $K_H=\emptyset$ で $M_1$ であることが成り立つ。また `[D-L5]` により、$Y_1$ が局所閉 Fréchet–Urysohn 部分空間の可算和である $M_3$ 空間の場合へ拡張される。
- **言い換えの注意（`notes-12` 項目 1 への回答）**：`P4-M` は、`[D-L1]`・`[L-0005]`・`[L-0281]`(1)・`[L-0290]`・`[L-0317]`(1)・`[L-0397]`(c) の下で、「$Y_1\times M$ の孤立点が稠密な任意の部分空間 $Y$ と $p\in Y\setminus D^*$ に対し $p\in A_H(Y)$」と同値である（$(\Leftarrow)$ は `[D-L4]` の証明、$(\Rightarrow)$ は $Y$ が $M_3$ かつ $M_1$ なら `[L-0281]`(1) より $K_H(Y)=\emptyset$ すなわち $A_H(Y)=Y$ となることによる）。
- **最終標的（未解決）**：全ての `Type 0` の Fréchet–Urysohn $M_3$ 空間が型 $\mathfrak B$（`[L-0423]`(1)）であるか否か、および型 $\mathfrak B$ でない Fréchet–Urysohn $M_3$ 空間の存在／不存在については、本草稿では証明も反例構成も行っていない。

## 行き詰まった箇所（あれば）
1. **最終標的（全ての Fréchet–Urysohn $M_3$ 空間は型 $\mathfrak B$ か）**：
   本草稿では `P4-M` を型 $\mathfrak B$ 埋め込みを経由せずに直接（$A_H(Y)$ の構成によって）示したため、最終標的そのものには着手しなかった。`[L-0437]`(2)（Lašnev 空間の型 $\mathfrak B$ 埋め込み）の議論は「非コンパクトファイバーの像 $D'$ が $\sigma$-閉離散で、補空間 $Y\setminus D'$ が距離化可能」という構造に依拠しているが、一般の Fréchet–Urysohn $M_3$ 空間で「補空間が距離化可能となる $\sigma$-閉離散集合が存在するかどうか」は調べていない。
2. **2 つの Fréchet–Urysohn $M_3$ 空間の積 $Y_1\times Y_2$ の全部分空間の $M_1$ 性**：
   この草稿の方法（`[D-L3]`）では示せなかった。止まった段は次の通りである：第2因子 $M$ が第一可算でない場合、点 $y\in Y_2$ において可算減少開近傍基 $\{V_n\}$ をとることができず、
   - Case 2 において「$\mathcal W$ の任意の部分族の closure を $z\ne p$ の近傍で有限個の層 $n<M_0$ に切り詰める」段（ステップ 5d）、および
   - Case 3 において「$n_k\to\infty$ から $y_k\to y$ を結論する」段（ステップ 6c）
   が、そのままの形では適用できなかった。
   （必要だが示せなかった主張の候補：$(Y_1,\tau_1),(Y_2,\tau_2)\in\mathrm{Type\ 0}$ がともに Fréchet–Urysohn な $M_3$ 空間で、$Y\subseteq Y_1\times Y_2$ が孤立点の全体 $D$ が稠密な部分空間、$p\in Y\setminus D$ であるとき、$p\in A_H(Y)$ である。）
3. **第1因子を逐次・$k$-空間・WAP な $M_3$ 空間に緩めること**：
   この草稿の方法では示せなかった。止まった段は `[D-L3]` の Case 1・Case 2・Case 3 で、「$x\in\operatorname{cl}_{Y_1}(B)$ ならば $B$ の点列が**まさに同じ点 $x$** に収束する」ことを直接使った点である（WAP や逐次性から得られる極限点 $x'$ は $x$ と一致する保証がこの草稿の方法からは得られなかった）。

## 探索の記録（短く）
- **単一 CP 開近傍基 $C_{\mathrm{CP}}(X)=X$ の直接構成（`[L-0174]` ステップ 4 の模倣）**：$x\in Y_1$ の CP 開近傍基 $\mathcal U$ と $y\in M$ の減少開近傍基 $\{V_n\}$ の矩形の跡 $(U\times V_n)\cap X$ を考えたが、$U$ が clopen ではないため、$b\in\operatorname{cl}_M(V_n)$ かつ $a\in\operatorname{cl}_{Y_1}(U_i)\setminus U_i$ となる点 $(a,b)\in\operatorname{cl}_X(\bigcup_i((U_i\times V_n)\cap X))$ で単一の $(U_i\times V_n)\cap X$ の閉包への所属を示す段が通らなかったため捨てた。その後、`[L-0290]`・`[L-0317]`(1) で孤立点稠密部分空間 $Y$ における $p\in A_H(Y)$ に帰着させたところ、点列の尾部和 $W_{N,f}$ がそのまま単一 CP 開族となり解決した。
- **反例探索（$S_\omega\times[0,1]$ の部分空間など）**：当初 $S_\omega\times[0,1]$ の孤立点集合 $D=\{((n,m),t_{n,m})\}$（$t_{n,m}$ が $[1/(n+2),1/(n+1)]$ で稠密）が $A_H(Y)$ の反例候補になるか試したが、各 $n$ で $1$ つの収束部分列 $t_{n,m_k}\to c_n$ を選んで尾部和をとると $W_{N,f}$ が単一 CP 開族になることが分かり、これが `[D-L3]` の Case 2 の原型となった。
- **文献 Q-0036 §(3) / Q-0037 §(1) の経路（free L-space・Ohta 1989）**：原論文が未読のため前提には使わなかった（もし「仮定（原論文未読）：全ての Fréchet–Urysohn $M_3$ 空間は free L-space である」を置けば `P4-M` と最終標的の両方が出るが、この仮定は Q-0037 §(1) でも未確認であり、その仮定を外すと残るのは本草稿の `P4-M` の直接証明 `[D-L4]` と `[D-L5]` である）。

## 形式化メモ
- **依存する既形式化補題**：`[L-0002]`、`[L-0005]`、`[L-0007]`、`[L-0107]`、`[L-0127]`、`[L-0146]`、`[L-0188]` はいずれも形式検証済みである。
- **未形式化だが初等的な補題**：`[D-L1]`・`[D-L2]`・`[D-L3]` は、既存の形式検証済み補題と標準的な位相の性質（直積位相・部分空間位相・有限和と閉包の交換・`Nat.find` による最小元・`Classical.choice`）だけで直接形式化できる見込みが高い。
  - `[D-L1]` の $\varphi:\mathbb N\to\mathbb N\times\mathbb N$ は Mathlib の `Nat.pair` / `Nat.unpair` または `Encodable` / `Countable` 系の同値で書ける（宣言名は未検索）。
  - `[D-L3]` の Case 2 で各 $W\in\mathcal W'$ に表現 $(N_W,f_W)$ を選ぶ代わりに、最初から添字付き族（`I := ℕ × (S → ℕ)`）の CP 性として示し、最後に集合族の CP 性に移す書き方にすると Lean で扱いやすい。
  - `Fréchet–Urysohn`（`Tendsto` と `closure` の組合せ）および `FirstCountableTopology`（Mathlib にある可能性が高いが宣言名未検索）は、仕様書に合わせて明示定義するか同値補題を用意する。
- **形式化のボトルネック**：`[D-L4]`(c) の形式化には `[L-0397]`(c)（および `[L-0100]`、`[L-0281]`、`[L-0290]`、`[L-0317]`）の形式化が、`[D-L5]` にはさらに `[L-0441]`(iv) の形式化が必要である。一方 `[D-L4]`(a)（性質 (P)）と `[D-L4]`(b)（$K_H(Y)=\emptyset$）は `[L-0397]` を経由しないため、先に `[L-0290]`・`[L-0317]`(1)（および `[L-0281]`(1)）と合わせて形式化できる。
