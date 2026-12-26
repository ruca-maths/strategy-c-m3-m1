# 草稿 R21-P2

## 結果の分類
部分結果

- 標的（$A_H$ と $K_H$ がともに稠密な $M_3$ 空間の存在、さらに非 $M_1$ な例）は**示していない**。
- `[L-0257]` の分岐 (1)(2)(3) のどれについても、**完全な排除は示していない**。
- 示したこと：任意の $M_3$ 空間で、$K_H(X)$ が $\sigma$-離散（とくに高々可算）なら $K_H(X)=\emptyset$ であり、$X$ は $M_1$ である。稠密性、Baire 性、$K_H$ の閉性は仮定しない。したがって `[L-0257]` の 3 分岐のどれでも、$K_H$ が（局所的にでも）$\sigma$-離散である場合は起こらない。

## 目標（明示形）と SPEC との関係
**割り当てられた標的**：ZFC で、`Proj.IsM3(X)` かつ $A_H(X)$, $K_H(X)$ がともに $X$ で稠密な $X\neq\emptyset$ が存在する。さらに `¬Proj.IsM1(X)` を満たすものを作る。できない場合は、`[L-0257]` の分岐の 1 つを排除する。

**本草稿で証明する主張（D-L4）**：任意の $M_3$ 空間 $(X,\tau)$ と任意の $O\in\tau$ について、$K_H(X)\cap O$ が高々可算個の離散部分空間の和であるならば、$K_H(X)\cap O=\emptyset$ かつ $O\subseteq C_{\mathrm{CP}}(X)$ であり、部分空間 $O$ は $M_1$ である。

**SPEC との関係**：肯定命題 $(P)$ の特殊ケース（$K_H$ が $\sigma$-離散な $M_3$ 空間）であり、$(P)$ より弱い。反例の側から見れば必要条件で、反例 $X$ の $K_H(X)$ は $\sigma$-離散ではありえない（とくに非可算）。

## 概略（5〜10行）
1. $s\in K_H(X)$ と仮定し、$K_H(X)\subseteq D=\bigcup_i D_i$（各 $D_i$ は閉離散）とする。$s$ の単一 CP 閉近傍基 $\mathcal B$ から、各 $y$ の開近傍 $N_y:=X\setminus\bigcup\{B\in\mathcal B:y\notin B\}$ を作る。$B\in\mathcal B$ が $N_y$ と交われば $y\in B$ である。
2. $D$ を 2 つに分ける。$\mathcal K$ は「いくらでも近くに、$t\in N_y$ となる $y\notin D$ がある」点 $t$ の全体、$T:=D\setminus\mathcal K$ とする。
3. $\mathcal K$ の点は、$D$ と交わらない 1 つの集合 $F^*$ でまとめて処理できる。$\mathcal K\subseteq\bigcup_{y\in F^*}N_y$ かつ $\operatorname{cl}F^*\cap\mathcal K=\emptyset$ とする（D-L1）。
4. $T$ の点には、番号順に小さな閉近傍を足していく。得られる閉近傍 $E(O)$ は $T\cap E(O)\subseteq\operatorname{int}E(O)$ を満たし、族 $\{E(O)\}$ は単一 CP になる（D-L2）。CP 性が壊れるとすれば無限の鎖 $t_1,t_2,\dots$ が $y\notin D$ に集積するときだけで、そのときある $k$ で $t_k\in N_y$ となり、$t_k\in T$ に反する。
5. $\operatorname{cl}F^*\cap E(O)$（または $E(O)$ 自身）は $A_H$ の跡の閉包に一致するので、`[L-0254]`(1) より $s\in A_H(X)$ となって矛盾する（D-L3）。

## 補題と証明

**共通の記号（各補題の主張で参照する）**。$\mathbb N=\{0,1,2,\dots\}$。$A_H(X),K_H(X)=X\setminus A_H(X),C_{\mathrm{CP}}(X)$ は `[L-0184]` の定義による。「単一 CP 族」は閉包保存族、「離散族」は添字付きの族 $\{Z_\alpha\}$ で、各点が高々 1 つの添字 $\alpha$ の $Z_\alpha$ としか交わらない開近傍を持つものをいう。「閉離散集合」は、すべての部分集合が $X$ で閉である集合をいう（$T_1$ 空間では、単元集合の族が離散であることと同値）。次の 3 つの事実を使う。

- **(F1)** 離散族 $\{Z_\alpha\}$ について $\operatorname{cl}\bigcup_\alpha Z_\alpha=\bigcup_\alpha\operatorname{cl}Z_\alpha$。[標準: 局所有限族の閉包保存性]
- **(F2)** $M_3$ 空間 $X$ で `[L-0007]` の $G$ を固定し、$g(n,x):=G(\{x\},n)$ とおく。$g(n,x)$ は $x$ の開近傍で、$n$ について減少する。閉集合 $A$ と $y\notin A$ に対し、ある $n$ で $y\notin\operatorname{cl}\bigcup_{a\in A}g(n,a)$ となる（`[L-0007]`(1)(4)）。
- **(F3)** $\mathcal C$ が閉集合の単一 CP 族で $H$ が閉なら、$\{C\cap H:C\in\mathcal C\}$ も閉集合の単一 CP 族である。理由：$\mathcal C'\subseteq\mathcal C$, $x\in\operatorname{cl}\bigcup_{C\in\mathcal C'}(C\cap H)$ なら $x\in H$ かつ $x\in\operatorname{cl}\bigcup\mathcal C'=\bigcup\mathcal C'$ なので、ある $C\in\mathcal C'$ で $x\in C\cap H$。

**設定 (S)**。$(X,\tau)$ は $M_3$ 空間、$s\in X$。$D=\bigcup_{i\in\mathbb N}D_i\subseteq X$ で、各 $D_i$ は $X$ の閉離散集合（空でもよい）、$D_i$ は互いに素、$D_0=\{s\}$。$\mathcal B$ は $s$ の単一 CP 閉近傍基（全 $B\in\mathcal B$ で $s\in\operatorname{int}B$；`[L-0182]` より存在）。$y\in X$ と $F\subseteq X$ に対し
$$N_y:=X\setminus\bigcup\{B\in\mathcal B:y\notin B\},\qquad N[F]:=\bigcup_{y\in F}N_y,$$
$$\mathcal K:=\{t\in D:\ \forall V\in\tau\ (t\in V\Rightarrow\exists y\in V\setminus D,\ t\in N_y)\},\qquad T:=D\setminus\mathcal K,\quad T_i:=T\cap D_i .$$

設定 (S) から直ちに次が従う。

- **(S1)** $N_y$ は $y$ の開近傍である。理由：$\mathcal B$ は閉集合の CP 族なので、$\bigcup\{B\in\mathcal B:y\notin B\}$ は閉で $y$ を含まない。
- **(S2)** $B\in\mathcal B$ が $B\cap N[F]\ne\emptyset$ を満たせば $B\cap F\neq\emptyset$。理由：$x\in B\cap N_y$, $y\in F$ とする。$y\notin B$ なら $N_y\cap B=\emptyset$ となって矛盾するので、$y\in B$。
- **(S3)** $s\in T$、すなわち $T_0=\{s\}$。理由：$s\in\mathcal K$ なら、ある $y\in X\setminus D$（よって $y\ne s$）で $s\in N_y$。$T_1$ 性より $B\subseteq X\setminus\{y\}$ となる $B\in\mathcal B$ があるが、$y\notin B\ni s$ なので $s\notin N_y$ となり矛盾。
- **(S4)** 各 $t\in T$ に対し、開集合 $V_t\ni t$ で「すべての $y\in V_t\setminus D$ で $t\notin N_y$」となるものがある（$\mathcal K$ の定義の否定）。

### D-L1
- 主張: 設定 (S) の下で、$F^*\subseteq X\setminus D$ が存在して、(a) $\mathcal K\subseteq N[F^*]$、(b) $\operatorname{cl}_X(F^*)\cap\mathcal K=\emptyset$ を満たす（$\mathcal K=\emptyset$ なら $F^*=\emptyset$ でよい）。
- 依存: `[L-0002]`, `[L-0024]`
- 証明:
  1. 各 $i$ で、$\{\{t\}:t\in D_i\}$ は離散閉族なので、離散な開族 $\{U_t:t\in D_i\}$（$t\in U_t$）がとれる `[L-0024]`。
  2. $i=0,1,2,\dots$ の順に、集合 $Y_i\subseteq X\setminus D$ と、各 $t\in\mathcal K\cap D_i$ の開近傍 $P_t$ を選ぶ。$F_{<i}:=\bigcup_{j<i}Y_j$、$\Pi_j:=\bigcup_{t\in\mathcal K\cap D_j}\operatorname{cl}P_t$ とおき、次を帰納法の仮定とする：全 $j<i$ で、$\Pi_j$ は閉で $\Pi_j\subseteq N[F_{<j+1}]$。
  3. $M_i:=(\mathcal K\cap D_i)\setminus N[F_{<i}]$ とおく。$t\in M_i$ なら、$j<i$ で $\Pi_j\subseteq N[F_{<j+1}]\subseteq N[F_{<i}]$ なので $t\notin\Pi_j$。よって $V:=U_t\setminus\bigcup_{j<i}\Pi_j$ は $t$ の開近傍で（有限個の閉集合を除いただけ）、$t\in\mathcal K$ より $y_t\in V\setminus D$ で $t\in N_{y_t}$ となるものを選べる。$Y_i:=\{y_t:t\in M_i\}$ とする。
  4. 各 $t\in\mathcal K\cap D_i$ は $N[F_{<i+1}]$ に属する（$t\notin M_i$ なら $t\in N[F_{<i}]$、$t\in M_i$ なら $t\in N_{y_t}$）。正則性 `[L-0002]` より、開集合 $P_t$ を $t\in P_t\subseteq\operatorname{cl}P_t\subseteq U_t\cap N[F_{<i+1}]$ ととる。$\{\operatorname{cl}P_t\}$ は離散族 $\{U_t\}$ の元に含まれるので離散で、(F1) より $\Pi_i$ は閉。帰納法が進む。
  5. $F^*:=\bigcup_iY_i\subseteq X\setminus D$ とおく。ステップ 4 より (a) が成り立つ。
  6. (b)：$t\in\mathcal K\cap D_i$ とする。$j>i$ の $Y_j$ の点は $\Pi_i\supseteq P_t$ の外から選んだので、$P_t\cap\bigcup_{j>i}Y_j=\emptyset$。$j\le i$ の $Y_j$ は、$y_{t'}\in U_{t'}$ より離散な単元族の和なので閉で、$D$ と交わらないから $t\notin Y_j$。よって $P_t\setminus\bigcup_{j\le i}Y_j$ は $F^*$ と交わらない $t$ の開近傍であり、$t\notin\operatorname{cl}F^*$。∎

### D-L2
- 主張: 設定 (S) の下で、$s$ の各開近傍 $O$ に集合 $E(O)\subseteq O$ を対応させて、(a) 族 $\{E(O):s\in O\in\tau\}$ は閉集合の単一 CP 族、(b) $s\in\operatorname{int}E(O)$、(c) $T\cap E(O)\subseteq\operatorname{int}E(O)$ が成り立つようにできる。
- 依存: `[L-0002]`, `[L-0007]`, `[L-0024]`, `[L-0182]`
- 証明:
  1. **（固定するデータ）** D-L1 のステップ 1 と同じ離散開族 $\{U_t:t\in D_i\}$ をとる。離散族の元は互いに素なので $U_t\cap D_i=\{t\}$。各 $t\in T$ に (S4) の $V_t$ と、$t$ の単一 CP 閉近傍基 $\mathcal B_t$ `[L-0182]` を固定し、$\mathcal B_s:=\mathcal B$ とする。
  2. **（$R_t$ の選択）** $i\ge1$ について帰納的に、各 $t\in T_i$ の開近傍 $R_t$ を次を満たすように選ぶ。
     - (r1) $\operatorname{cl}R_t\subseteq U_t\cap V_t\cap g(i,t)\setminus\bigcup_{j<i}D_j$
     - (r2) $1\le j<i$, $u\in T_j$, $t\in R_u$ ならば $R_t\subseteq R_u$

     $R_u\subseteq U_u$ なので、各 $j$ で (r2) の条件に当たる $u\in T_j$ は高々 1 つ、全体で有限個である。$\bigcup_{j<i}D_j$ は閉で $t$ を含まない。よって条件は $t$ の開近傍 1 つに $\operatorname{cl}R_t$ を含めることに帰着し、正則性より選べる。
  3. **（$E(O)$ の構成）** $E_0(O)=C_s(O)\in\mathcal B$ を $C_s(O)\subseteq O$ ととる。$i\ge1$ で $E_{i-1}(O)\subseteq O$ が決まったら、各 $t\in T_i\cap E_{i-1}(O)$ に $C_t(O)\in\mathcal B_t$ を $C_t(O)\subseteq O\cap R_t$ となるように選び（$t\in O$ なので可能）、
     $$E_i(O):=E_{i-1}(O)\cup\bigcup\{C_t(O):t\in T_i\cap E_{i-1}(O)\},\qquad E(O):=\bigcup_iE_i(O)$$
     とする。$s$ と、上で $C_t(O)$ を選んだ $t$ を「$O$ で活性」と呼ぶ。$E(O)\subseteq O$ である。
  4. **（(b)(c)）** (b) は $E(O)\supseteq C_s(O)\in\mathcal B$ による。(c)：$t\in T_j\cap E(O)$ とする。$j=0$ なら (b)。$j\ge1$ とし、$t\in E_m(O)$ となる最小の $m$ をとる。$m\ge j$ なら、ある $u\in T_m$ で $t\in C_u(O)\subseteq R_u$。$m>j$ は (r1) の $R_u\cap D_j=\emptyset$ に反する。$m=j$ なら $R_u\cap D_j\subseteq U_u\cap D_j=\{u\}$ より $u=t$ で、$t\in E_{j-1}(O)$ となり $m$ の最小性に反する。よって $m\le j-1$ で、$t\in E_{j-1}(O)$ は活性となり、$t\in\operatorname{int}C_t(O)\subseteq\operatorname{int}E(O)$。
  5. **（子孫）** $O$ で活性な $t\in T_i$, $u\in T_{i'}$ について、$i<i'$ かつ $u\in C_t(O)$ のとき $t\to_Ou$ と書く。
     - $t\in T_i$ が活性で $u\in T_{i'}\cap C_t(O)$, $i'>i$ ならば、$u\in E_i(O)\subseteq E_{i'-1}(O)$ なので $u$ は自動的に活性である。
     - $E^t(O)$ を、$t$ から $\to_O$ の有限列（長さ 0 を含む）で到達できる $v$ すべてについての $C_v(O)$ の和とする。定義より
     $$E^t(O)=C_t(O)\cup\bigcup\{E^u(O):t\to_Ou\}.\tag{1}$$
     - $E^s(O)=E(O)$。理由：活性な $t\in T_i$（$i\ge1$）は $E_{i-1}(O)$ に属するので、番号が $i$ より小さい活性な $u$ で $t\in C_u(O)$ となるものがある。これを繰り返すと $s$ に達する。
     - $t\ne s$ なら $E^t(O)\subseteq R_t$。理由：$t\to_Ou$ なら $u\in C_t(O)\subseteq R_t$ なので (r2) より $R_u\subseteq R_t$。これを列に沿って繰り返すと、到達できる $v$ すべてで $C_v(O)\subseteq R_v\subseteq R_t$。
  6. **（(a) の証明：鎖の構成）** $\mathcal O$ を $s$ の開近傍の任意の空でない集合とし、$y\in\operatorname{cl}\bigcup_{O\in\mathcal O}E(O)$ とする。ある $O\in\mathcal O$ で $y\in E(O)$ となることを示せばよい（$\mathcal O=\{O\}$ の場合が $E(O)$ の閉性を与える）。そうでないと仮定する。$t_0:=s$, $\mathcal O_0:=\mathcal O$ から始めて、次を満たす $t_k\in T_{i_k}$, $\mathcal O_k$ を帰納的に作る：$i_0<i_1<\cdots$、$\mathcal O_{k}\subseteq\mathcal O_{k-1}$（$k\ge1$）、$t_k$ は全 $O\in\mathcal O_k$ で活性、$y\in\operatorname{cl}\bigcup_{O\in\mathcal O_k}E^{t_k}(O)$。
     - $A:=\bigcup_{O\in\mathcal O_k}C_{t_k}(O)$ は、$\mathcal B_{t_k}$ の部分族の和なので閉。$C_{t_k}(O)\subseteq E(O)\not\ni y$ より $y\notin A$。
     - (F2) より、$y\notin\operatorname{cl}\bigcup_{a\in A}g(n,a)$ となる $n$ をとる。$O\in\mathcal O_k$, $t_k\to_Ou\in T_i$, $i\ge n$ なら、$u\in A$ かつ $E^u(O)\subseteq R_u\subseteq g(i,u)\subseteq g(n,u)$。
     - したがって (1) と $y\notin A=\operatorname{cl}A$ より、$y$ は、$i_k<i<n$ の有限個の $i$ についての $\bigcup_{u\in T_i}\bigcup\{E^u(O):O\in\mathcal O_k,\ t_k\to_Ou\}$ の和の閉包に属し、よってある 1 つの $i$ の分の閉包に属する。$E^u(O)\subseteq U_u$ と $\{U_u:u\in D_i\}$ の離散性から、(F1) より、ある 1 つの $u\in T_i$ で $y\in\operatorname{cl}\bigcup\{E^u(O):O\in\mathcal O_k,\ t_k\to_Ou\}$ となる。
     - $t_{k+1}:=u$, $\mathcal O_{k+1}:=\{O\in\mathcal O_k:t_k\to_Ou\}$ とする。閉包が空でないので $\mathcal O_{k+1}\neq\emptyset$。
  7. **（矛盾）** 全 $k\ge1$ で $y\in\operatorname{cl}R_{t_k}$。(r1) と $i_k\to\infty$ より $y\notin D$、また $y\in V_{t_k}$。
     - ある $k\ge1$ で $t_k\in N_y$ である。理由：そうでないなら、閉集合 $A':=X\setminus N_y$ が全 $t_k$（$k\ge1$）を含み、(S1) より $y\notin A'$。(F2) より $y\notin\operatorname{cl}\bigcup_{a\in A'}g(n,a)$ となる $n$ がある。$i_k\ge n$ となる $k\ge1$ をとると $y\in\operatorname{cl}R_{t_k}\subseteq\operatorname{cl}g(i_k,t_k)\subseteq\operatorname{cl}g(n,t_k)$ となって矛盾。
     - この $k$ で $y\in V_{t_k}\setminus D$ かつ $t_k\in N_y$ となり、(S4) に反する。

     よって (a) が成り立つ。∎

### D-L3
- 主張: $(X,\tau)$ を $M_3$ 空間とし、$K_H(X)$（`[L-0184]`）が、高々可算個の $X$ の閉離散集合の和に含まれるとする。このとき $K_H(X)=\emptyset$。
- 依存: `[D-L1]`, `[D-L2]`, `[L-0005]`, `[L-0182]`, `[L-0184]`, `[L-0188]`, `[L-0226]`, `[L-0254]`
- 証明:
  1. $s\in K_H(X)$ と仮定する。$K_H(X)\subseteq\bigcup_{i\ge1}D'_i$（$D'_i$ は閉離散）とし、$D_0:=\{s\}$、$D_i:=D'_i\setminus(D_0\cup\bigcup_{1\le j<i}D'_j)$（$i\ge1$）とおく。閉離散集合の部分集合は閉離散なので、設定 (S) が満たされ、$K_H(X)\subseteq D$、すなわち $X\setminus D\subseteq A_H(X)$。D-L1 の $F^*$ と D-L2 の $E(O)$ をとる。
  2. **（$A_H(X)$ は稠密）** 空でない開集合 $W\subseteq K_H(X)$ があるとすると、$W\subseteq D$ より $W$ は離散部分空間 $D_i\cap W$ の可算和で、$M_3$ である `[L-0005]`。`[L-0226]`(3) より $C_{\mathrm{CP}}(W)=W$、`[L-0188]`(3) と `[L-0184]`(1) より $W\subseteq C_{\mathrm{CP}}(X)\subseteq A_H(X)$ となり矛盾。
  3. **（場合 1：$s\in\operatorname{cl}\mathcal K$）** $H:=\operatorname{cl}F^*$ とする。各 $B\in\mathcal B$ は $s$ の近傍なので $\mathcal K$ と交わり、D-L1(a) より $N[F^*]$ と交わる。(S2) より $B\cap F^*\ne\emptyset$。$\mathcal B$ は $s$ の近傍基なので $s\in H$。$s$ の全開近傍 $O$ について $Z(O):=H\cap E(O)$ とおき、$Z(O)=\operatorname{cl}(Z(O)\cap A_H(X))$ を示す。
     - $\supseteq$ は $Z(O)$ が閉であることによる。$x\in Z(O)$ とする。$x\notin D$ なら $x\in A_H(X)$。
     - $x\in D$ なら、D-L1(b) より $x\notin\mathcal K$、すなわち $x\in T$ で、D-L2(c) より $x\in\operatorname{int}E(O)$。$x\in\operatorname{cl}F^*$ なので $x\in\operatorname{cl}(F^*\cap\operatorname{int}E(O))$。$F^*\subseteq H\setminus D\subseteq A_H(X)$ より、右辺は $\operatorname{cl}(Z(O)\cap A_H(X))$ に含まれる。
  4. **（場合 2：$s\notin\operatorname{cl}\mathcal K$）** $O_0:=X\setminus\operatorname{cl}\mathcal K$ とし、$O\subseteq O_0$ である $s$ の開近傍 $O$ だけについて $Z(O):=E(O)$ とおく。$x\in Z(O)\setminus D$ なら $x\in A_H(X)$。$x\in Z(O)\cap D$ なら、$x\in O_0\cap D\subseteq T$ より $x\in\operatorname{int}E(O)$ で、ステップ 2 より $x\in\operatorname{cl}(\operatorname{int}E(O)\cap A_H(X))$。よって $Z(O)=\operatorname{cl}(Z(O)\cap A_H(X))$。
  5. どちらの場合も、$\mathcal T:=\{Z(O)\}$ は閉集合の単一 CP 族である（D-L2(a)、場合 1 ではさらに (F3)）。全 $O$ で $s\in Z(O)\subseteq O$ であり、$s$ の任意の開近傍 $O'$ に対し $Z(O')$（場合 2 では $Z(O'\cap O_0)$）が $O'$ に含まれる。`[L-0254]`(1) を、その主張の $D$ として $A_H(X)$、$p$ として $s$ をとって適用すると、$s\in A_H(X)$。$s\in K_H(X)$ に矛盾する。∎

### D-L4
- 主張: $(X,\tau)$ を $M_3$ 空間、$O\in\tau$ とする（$A_H,K_H,C_{\mathrm{CP}}$ は `[L-0184]`）。
  1. $K_H(X)\cap O$ が高々可算個の離散部分空間の和（とくに高々可算集合）ならば、$K_H(X)\cap O=\emptyset$、$O\subseteq C_{\mathrm{CP}}(X)$、かつ部分空間 $(O,\tau_O)$ は $M_1$ である。
  2. とくに、$X$ の部分集合 $S$ が高々可算個の離散部分空間の和で、$X\setminus S$ の全点が $A_H(X)$ に属する（たとえば $X$ で第一可算である）ならば、$X$ は `Proj.IsM1` を満たす。$S$ が閉であることも、$S$ の点についての条件も仮定しない。
- 依存: `[D-L3]`, `[L-0002]`, `[L-0005]`, `[L-0007]`, `[L-0151]`, `[L-0184]`, `[L-0188]`
- 証明:
  1. **（離散部分空間は閉離散集合の可算和）** $Y$ を $M_3$ 空間、$L\subseteq Y$ を離散部分空間とする。各 $x\in L$ に開集合 $W_x$ で $W_x\cap L=\{x\}$ となるものをとり、$W:=\bigcup_{x\in L}W_x$ とおく。任意の $L'\subseteq L$ で $\operatorname{cl}L'\cap W=L'$ である（$z\in\operatorname{cl}L'\cap W_x$ なら、$W_x\cap L'\subseteq\{x\}$ と $T_1$ 性より $z=x\in L'$）。`[L-0007]` の $G$ で $S_n:=Y\setminus G(Y\setminus W,n)$ とおくと、$S_n$ は閉で、`[L-0007]`(3) より $W=\bigcup_nS_n$。任意の $L'\subseteq L\cap S_n$ は $L'=\operatorname{cl}L'\cap S_n$ を満たす（$\operatorname{cl}L'\cap S_n\subseteq\operatorname{cl}L'\cap W=L'$）ので閉。よって $L\cap S_n$ は $Y$ の閉離散集合で、$L=\bigcup_n(L\cap S_n)$。
  2. (1)：$Y:=O$ は $M_3$ で `[L-0005]`、$K_H(O)=K_H(X)\cap O$ `[L-0188]`(3)。ステップ 1 より $K_H(O)$ は $O$ の閉離散集合の可算和なので、D-L3 より $K_H(O)=\emptyset$、すなわち $A_H(O)=O$。`[L-0184]`(1) を空間 $O$ に使うと $O=\operatorname{int}_O(A_H(O))\subseteq C_{\mathrm{CP}}(O)$。`[L-0188]`(3) より $O\subseteq C_{\mathrm{CP}}(X)$、`[L-0151]`(1) より $O$ は $M_1$。
  3. (2)：$K_H(X)\subseteq S$ で、離散部分空間の部分集合も離散なので、(1) を $O:=X$ に使う。第一可算点 $x$ は $A_H(X)$ に属する。理由：$x$ の減少する可算開近傍基 $\{O_n\}$ は単一 CP 族である。$z\in\operatorname{cl}\bigcup_{n\in J}O_n$（$J\neq\emptyset$）なら、$n_0:=\min J$ で $\bigcup_{n\in J}O_n=O_{n_0}$ だから $z\in\operatorname{cl}O_{n_0}$。∎

### D-L5
- 主張: $(X,\tau)$ を `Proj.IsM3(X)`、`¬Proj.IsM1(X)`、$\operatorname{cl}_X(A_H(X))=X$、$U:=\operatorname{int}_X(\operatorname{cl}_X(K_H(X)))\neq\emptyset$ を満たす空間とする（クラス (B)、`[L-0212]`）。このとき、すべての空でない開集合 $O\subseteq U$ で、$K_H(X)\cap O$ は高々可算個の離散部分空間の和ではなく、とくに非可算である。したがって `[L-0257]` の (1)(2) の $W$ と (3) の $U$ の、どの空でない開部分空間でも $K_H$ は $\sigma$-離散でない。
- 依存: `[D-L4]`, `[L-0257]`
- 証明:
  1. $\emptyset\ne O\subseteq U\subseteq\operatorname{cl}_X(K_H(X))$ なので $K_H(X)\cap O\neq\emptyset$。$\sigma$-離散なら D-L4(1) より $K_H(X)\cap O=\emptyset$ となり矛盾する。高々可算集合は単元集合の可算和なので $\sigma$-離散である。
  2. `[L-0257]` の $W$ は $U$ の開集合なので、ステップ 1 がそのまま当てはまる。∎

## 目標の証明（または反例）
割り当てられた標的の証明も反例の構成も**得ていない**。得たのは D-L4 と D-L5 である。

**ブリーフィングの小問 1 への答えの範囲**：可算稠密な $K$ と第二可算な稠密 $G_\delta$ 集合を持つ Baire $M_3$ 空間 $U$ について、
- $K_H(U)=K$ となることはない（D-L4(1)）。$U\setminus K$ の全点が $U$ で第一可算なら、$K_H(U)=\emptyset$ で $U$ は $M_1$ である（D-L4(2)）。
- $K\subseteq K_H(U)$ で、$K_H(U)$ が $K$ より真に大きい場合は**未解決**である。D-L4(1) からわかるのは、その場合 $K_H(U)$ が $\sigma$-離散でないことだけである。

**反例の設計図への影響**：反例では、可算個（または $\sigma$-離散個）の「悪い点」を用意し、残りの点をすべて $A_H$ に入れる設計は使えない。

## 行き詰まった箇所（あれば）
1. **$\sigma$-離散でない $K_H$**。`[L-0234]`(3) より $K_H(X)$ はつねに疎閉集合の可算和 $\bigcup_iF_i$ に含まれる。D-L3 の証明を $D_i$ の代わりに一般の $F_i$ で行うには、次の 2 点が足りない。
   - (i) D-L2(c) の代わりに、$F_i\cap E$ の必要な点をすべて内点にする閉近傍を、CP 性を保って足す方法。$F_i$ がコンパクトでも、足した近傍の境界が $F_i$ の中に新しい境界点を作る。
   - (ii) (S4) の $V_t$ を、点 $t$ でなく $F_i$ の小片に対して一様にとる方法。小片 $r$ と $y$ について $r\cap N_y\ne\emptyset$ となるとき、交わりの点が $V_t$ を選んだ点 $t$ と一致しないので、ステップ 7 の矛盾が出ない。

   必要だが示せなかった主張（最も簡単な形）：
   > $(X,\tau)$ を $M_3$ 空間とし、$K_H(X)\subseteq\bigcup_{i\in\mathbb N}Q_i$（各 $Q_i\subseteq X$ はコンパクトかつ零次元）とする。このとき $K_H(X)=\emptyset$ である。
2. **濃度だけの条件**。$\aleph_1\le|K_H(X)\cap O|<2^{\aleph_0}$ で $\sigma$-離散でない場合は扱えていない。
3. **分岐の排除**。`[L-0257]` の (1)(2)(3) は、どれも $K_H$ が $\sigma$-離散でない場合が残る。

## 探索の記録（短く）
- **木 $\omega^{\le\omega}$ 上の空間**：有限列 $s$ の近傍を「ほとんどすべての子を含む」形で、無限列 $y$ の近傍を $[y|n]$ で定める。無限列の全体は第一可算な稠密集合になる。しかし、極大でない節点の階数についての帰納法で、有限列の点が単一 CP 閉近傍基を持てないことがわかり、$M_3$ でないと判断して捨てた（スケッチのみで、証明としては書いていない）。この矛盾の仕組みが、D-L1 の $N_y$ による分割の着想になった。
- **同じ木で、$y$ の近傍を $y|m$ を避ける枝の和に替える案**：可算ネットワークの存在から、無限列の全体が、分岐が高々 2 の集合の可算和になり、Baire 性が失われるので捨てた（スケッチのみ）。
- **$D$ の各点の近傍を固定して $E$ から取り除く方法**：$D$ が稠密だと取り除く集合が局所有限にならず、CP 性が保てない。
- **$D$ の全点に閉近傍を足す方法（$\mathcal K$ と $T$ に分けない版）**：無限の鎖 $t_1,t_2,\dots$ が $y\notin D$ に集積すると CP 性が壊れる。この失敗を分析して、$\mathcal K$ を別に処理する D-L1 と D-L2 の組にした。

## 形式化メモ
- 使う既存の形式検証済み補題：`[L-0002]`, `[L-0007]`, `[L-0024]`。`[L-0182]`, `[L-0188]`, `[L-0226]`, `[L-0254]` は形式側が未着手で、先に必要になる。
- D-L2 は、$i$ についての 2 つの再帰（$R_t$ と $E_i(O)$）と、鎖 $(t_k,\mathcal O_k)$ の従属選択を含む。$\to_O$ の到達可能性は `Relation.ReflTransGen` で書ける見込み（宣言名は未検索）。
- 難しそうな箇所は、(r2) の「各 $j$ で該当する $u$ は高々 1 つ」から有限交叉が開であることを導く部分と、D-L1 の同時再帰。
- $D_i$ の添字は、点から番号への関数 $\operatorname{idx}:D\to\mathbb N$（$D_i=\operatorname{idx}^{-1}(i)$）にすると、互いに素であることが自動になる。
