# 草稿 R25-P1

## 結果の分類
部分結果（反例候補の否定）。$X=C_k(J,\mathbb R)$ は $M_3$ かつ $M_1$ である。「$X$ は $M_1$ でない」は偽であり、この空間は主定理の反例にならない。主定理（SPEC の $P$ / $\neg P$）は決着していない。非形式の証明であり、Lean 検証はしていない。

## 目標（明示形）と SPEC との関係
- 与えられた目標：$J$ を可算無限本の線分の距離ハリネズミ、$X=C_k(J,\mathbb R)$ とする。「$X$ は $M_3$ で $M_1$ でない」。偽なら $M_1$ 性を証明し、同じ証明が通る可分完備距離空間の範囲を述べる。
- 本稿の結論：任意の可分完備距離化可能空間 $X$（Polish 空間）について $C_k(X,\mathbb R)$ は $M_3$ かつ $M_1$。$J$ はその例である。
- より一般に、可分ノルム空間 $E$ と、空でない $F\subseteq C(X,E)$ で次の条件 (Γ) を満たすものについて、部分空間 $F\subseteq C_k(X,E)$ は $M_3$ かつ $M_1$。
  - (Γ)：全ての $p,f\in F$ と連続な $t:X\to[0,1]$ に対し $(1-t)p+tf\in F$。
- SPEC との関係：特定の反例候補の類を除外する結果（SPEC §5 副目標 5）。$P$ より弱い。

## 概略
1. $X$ に、可算分岐で直径が 0 に向かう閉集合の系 $F_s$（$s\in\mathbb N^{<\mathbb N}$）を作る。コンパクト集合は有限分岐の部分木で覆える。
2. 連続全射 $q:\mathbb P\to X$（コンパクト被覆）が得られ、$q^*$ で $C_k(X,E)$ は $C_k(\mathbb P,E)$ の部分空間になる。これで $M_3$。
3. $[L\text{-}0268]$ の CP 族の構成を $F_s$ の上で行う。$F_s$ がコンパクトな節では、状態の判定を「$F_s$ 上の最大値」に替える。
4. $F_s$ がコンパクトでない節では、任意のコンパクト集合の外に $F_s$ の点がある。そこで距離から作る連続関数 $t$ で貼り替える。clopen 集合は要らない。
5. 各点 $p$ が単一 CP 開近傍基を持つので、$[L\text{-}0151](1)$ より $M_1$。

## 補題と証明

以下 $\mathbb N=\{0,1,2,\dots\}$、$\mathbb P=\mathbb N^{\mathbb N}$。$\mathbb N^{<\mathbb N}$ は有限列（空列 $\langle\rangle$ を含む）の全体、$|s|$ は長さ、$s\subseteq t$ は「$s$ は $t$ の始切片（等号を含む）」、$x|_n$ は長さ $n$ の始切片、$s^\frown j$ は連結。$\mathbb B$ は非減少列 $b\in\mathbb P$ の全体、$K_b:=\prod_i\{0,\dots,b(i)\}$、$T_b:=\{s:\forall i<|s|,\ s(i)\le b(i)\}$。

### D-L1（コンパクト被覆の系）
重複：新規（台帳の $[L\text{-}0039]$ は $\mathbb P$ 自体の事実）。
- 主張: $(X,d)$ を空でない可分完備距離空間とする。空でない閉集合 $F_s\subseteq X$（$s\in\mathbb N^{<\mathbb N}$）と写像 $q:\mathbb P\to X$ で次を満たすものがある。(a) $F_{\langle\rangle}=X$、$F_s=\bigcup_jF_{s^\frown j}$、$|s|\ge1$ なら $\operatorname{diam}F_s\le 2^{-|s|}$。(b) $\bigcap_nF_{x|_n}=\{q(x)\}$。$q$ は連続。(c) 任意のコンパクト $K\subseteq X$ に対し、$b\in\mathbb B$ で $K\subseteq q(K_b)$ となるものがある。とくに $q$ は全射。
- 依存: なし
- 証明:
 1. 構成。$F_s$ が定まったとき、$F_s$（可分）の稠密列 $(c_j)_{j\in\mathbb N}$（重複可）をとり、$r:=2^{-(|s|+2)}$、$F_{s^\frown j}:=\{y\in F_s:d(y,c_j)\le r\}$ とする。各々は空でない閉集合で直径は $\le 2r=2^{-(|s|+1)}$。稠密性から $F_s=\bigcup_jF_{s^\frown j}$。
 2. (b)。$F_{x|_n}$ は空でない閉集合の減少列で直径が 0 に向かうので、完備性から共通部分は 1 点である [標準: Cantor の共通部分定理]。$x'|_n=x|_n$（$n\ge1$）なら $q(x),q(x')\in F_{x|_n}$ なので $d(q(x),q(x'))\le2^{-n}$。よって連続。
 3. (c)。$K=\emptyset$ は自明。有限集合 $\Sigma_n\subseteq\mathbb N^n$ を帰納的に定める。$\Sigma_0=\{\langle\rangle\}$。各 $s\in\Sigma_n$ で $K\cap F_s$ はコンパクトで、開球 $\{d(\cdot,c_j)<r\}$（1 の $c_j,r$）の全体に覆われる。よって有限集合 $J_s$ で $K\cap F_s\subseteq\bigcup_{j\in J_s}F_{s^\frown j}$ となるものがある。$\Sigma_{n+1}:=\{s^\frown j:s\in\Sigma_n,\ j\in J_s\}$。
 4. $b'(n):=\max(\{0\}\cup\bigcup_{s\in\Sigma_n}J_s)$、$b(n):=\max_{i\le n}b'(i)$ とすると $b\in\mathbb B$。
 5. $y\in K$ に対し、$y\in F_{x|_n}$ かつ $x|_n\in\Sigma_n$ を保って $x(n)\in J_{x|_n}$ を順に選ぶ。$x\in K_b$ で、(b) より $q(x)=y$。全射性は $K=\{y\}$。∎

### D-L2（$M_3$ 性）
重複：$X=\mathbb P$ の場合は $[L\text{-}0047]$・$[L\text{-}0311]$。一般の Polish な定義域は新規。
- 主張: $X$ を可分完備距離化可能空間、$E$ を可分ノルム空間とする。コンパクト開位相の $C_k(X,E)$ は $M_3$ 空間であり、その任意の部分空間も $M_3$ 空間である。
- 依存: [D-L1]、[L-0311]、[L-0062]、[L-0005]
- 証明:
 1. $X=\emptyset$ なら $C_k(X,E)$ は 1 点空間で $M_3$。以下 $X\ne\emptyset$ とし、[D-L1] の $q$ をとり、$q^*g:=g\circ q$ とおく。$q$ は全射なので $q^*:C(X,E)\to C(\mathbb P,E)$ は単射。
 2. 基本近傍は [L-0062](1) のコンパクト上一様近傍 $B(g;K,\varepsilon)$ である。$L\subseteq\mathbb P$ がコンパクトなら $q(L)$ もコンパクトで、$q^*B(g;q(L),\varepsilon)\subseteq B(q^*g;L,\varepsilon)$。よって $q^*$ は連続。
 3. コンパクト $K\subseteq X$ に対し [D-L1](c) より $K\subseteq q(K_b)$。$q^*h\in B(q^*g;K_b,\varepsilon)$ なら $h\in B(g;K,\varepsilon)$。よって $q^*$ は像の上への同相である。
 4. $C_k(\mathbb P,E)$ は [L-0311] より $M_3$（$E$ は可分距離化可能）。[L-0005] より像は $M_3$ で、$M_3$ は同相で保たれる（層化写像を同相で移す）。部分空間は再び [L-0005]。∎

（$E=\mathbb R$ の場合は [L-0311] の代わりに [L-0047] だけでよい。）

### D-L3（Polish な定義域上の CP 族）
重複：$X=\mathbb P$ の場合の類似は $[L\text{-}0268]$・$[L\text{-}0282]$。一般の Polish な定義域は新規。
- 主張: $(X,d)$ を空でない可分完備距離空間、$E$ をノルム空間、$F\subseteq C(X,E)$ を条件 (Γ)（全ての $p,f\in F$ と連続な $t:X\to[0,1]$ で $(1-t)p+tf\in F$）を満たす集合とし、コンパクト開位相の部分空間位相を入れる。$p\in F$、$c>0$ とする。このとき $p$ を含む $F$ の開集合の族 $\{W_b:b\in\mathbb B\}$ で、次を満たすものがある。(1) [D-L1] の $q$ について、$\{f\in F:\|f-p\|<c\text{ が }q(K_b)\text{ 上}\}\subseteq W_b\subseteq\{f\in F:\|f-p\|<2c\text{ が }q(K_b)\text{ 上}\}$。(2) $\{W_b:b\in\mathbb B\}$ は $F$ で閉包保存。
- 依存: [D-L1]、[L-0062]、[L-0267]
- 証明:

**設定。** [D-L1] の $F_s,q$ をとる。$z_s:=q(s^\frown0^\omega)\in F_s$。$F_s$ の可算稠密集合 $D_s$ と、$D_s$ 全体を走る列 $y^s_0,y^s_1,\dots$（重複可）を固定する。$f\in C(X,E)$ に対し $u_f(y):=\|f(y)-p(y)\|/c$。$\theta_k:=2-2^{-k}$、$\eta_k:=2-2^{-(k+1)}$。$s$ と $k$ に対し開集合 $L^k_s,N^k_s\subseteq C(X,E)$ を次で定める。
- $F_s$ がコンパクトでないとき：$L^k_s:=\{f:\exists n,\ u_f(y^s_n)<\tfrac12\land\forall i<n,\ u_f(y^s_i)<\eta_k\}$、$N^k_s:=\{f:\exists n,\ u_f(y^s_n)>\eta_k\land\forall i<n,\ u_f(y^s_i)>\tfrac12\}$。
- $F_s$ がコンパクトのとき：$L^k_s:=\{f:\max_{F_s}u_f<\eta_k\}$、$N^k_s:=\{f:\max_{F_s}u_f>\eta_k\}$。

$\kappa_f(\langle\rangle)=0$、$f\in L_s^{\kappa_f(s)}$ なら $\kappa_f(s^\frown j)=\kappa_f(s)+1$、そうでなければ $\kappa_f(s^\frown j)=\kappa_f(s)$。$\bar\kappa_f(\langle\rangle)=0$、$f\notin N_s^{\bar\kappa_f(s)}$ なら $\bar\kappa_f(s^\frown j)=\bar\kappa_f(s)+1$、そうでなければ $\bar\kappa_f(s)$。$\mathrm{Bad}(f):=\{s:u_f(z_s)>\theta_{\bar\kappa_f(s)}\}$。
$\widetilde W_b$ を次の (W1)(W2) を満たす $f\in C(X,E)$ の全体とし、$W_b:=\widetilde W_b\cap F$ とする。
- (W1) $\forall s\in T_b,\ u_f(z_s)<\theta_{\kappa_f(s)}$。
- (W2) $\forall x\in K_b,\ \exists n,\ u_f(q(x))<\theta_{\kappa_f(x|_n)}$。

**基本事実。**
 1. $L^k_s,N^k_s$ は開。非コンパクト型は有限個の点評価の狭義不等式の可算和である。コンパクト型は $f\mapsto\max_{F_s}u_f$ がコンパクト開位相で連続だからである [L-0062](1)。
 2. $L^k_s\cap N^k_s=\emptyset$。コンパクト型は明らかに、最大値が $\eta_k$ より小かつ大にはならない。非コンパクト型は $L$ の証人 $m$、$N$ の証人 $n$ をとると、$n<m$ なら $u_f(y^s_n)$ が $<\eta_k$ かつ $>\eta_k$、$n>m$ なら $u_f(y^s_m)$ が $<\frac12$ かつ $>\frac12$、$n=m$ なら $\eta_k<u_f(y^s_n)<\frac12$ で、どれも矛盾。
 3. $k\le k'$ なら $L^k_s\subseteq L^{k'}_s$、$N^{k'}_s\subseteq N^k_s$。$s\subseteq t$ なら $\kappa_f(s)\le\kappa_f(t)$、$\bar\kappa_f(s)\le\bar\kappa_f(t)$。
 4. $s\in T_b$ なら $s^\frown0^\omega\in K_b$、$x\in K_b$ なら全ての $n$ で $x|_n\in T_b$。$K_b$ はコンパクトで空でない。

**(1) と開性。**
 5. $q(K_b)$ 上 $u_f<1=\theta_0$ なら、4 より (W1) が成り立ち、(W2) は $n=0$ で成り立つ。(W2) と $\theta_k<2$ より右の包含。$u_p=0$ なので $p\in W_b$。
 6. $f\in\widetilde W_b$ とする。各 $x\in K_b$ に (W2) の $n_x$ をとり $k_x:=\kappa_f(x|_{n_x})$。$u_f\circ q$ の連続性から、$m_x\ge n_x$ と $\delta_x>0$ で、$x'|_{m_x}=x|_{m_x}$ なら $u_f(q(x'))<\theta_{k_x}-\delta_x$ となるものがある。コンパクト性より有限個の $t_i=x_i|_{m_{x_i}}\in T_b$ の円筒 $[t_i]$ が $K_b$ を覆う。$\delta_0:=\min_i\delta_{x_i}$。3 より $q([t_i])$ 上 $u_f<\theta_{\kappa_f(t_i)}-\delta_0$。$H:=\{s:\exists i,\ s\subseteq t_i\}\subseteq T_b$ は始切片で閉じた有限集合。
 7. $f$ の開近傍 $O$ を、全ての $g\in O$ が次を満たすようにとる。(a) $s\in H$ で $f\in L_s^{\kappa_f(s)}$ なら $g\in L_s^{\kappa_f(s)}$。(b) $s\in H$ で $u_g(z_s)<\theta_{\kappa_f(s)}$。(c) $q(K_b)$ 上 $\|g-f\|/c<\delta_0$。
 8. $g\in O$、$s\in H$ なら $\kappa_g(s)\ge\kappa_f(s)$（$|s|$ の帰納法）。空列は自明。$s^\frown j\in H$ とする。$f\in L_s^{\kappa_f(s)}$ なら、(a)、帰納法の仮定、3 より $g\in L_s^{\kappa_g(s)}$ で $\kappa_g(s^\frown j)=\kappa_g(s)+1\ge\kappa_f(s^\frown j)$。そうでなければ $\kappa_g(s^\frown j)\ge\kappa_g(s)\ge\kappa_f(s)=\kappa_f(s^\frown j)$。
 9. (W1)：$s\in H$ は (b) と 8。$s\in T_b\setminus H$ では $s^\frown0^\omega\in K_b$ がある $[t_i]$ に入る。$s$ と $t_i$ は同じ列の始切片で $s\notin H$ なので $t_i\subsetneq s$。よって $u_g(z_s)<u_f(z_s)+\delta_0<\theta_{\kappa_f(t_i)}\le\theta_{\kappa_g(t_i)}\le\theta_{\kappa_g(s)}$。
 10. (W2)：$x\in K_b\cap[t_i]$ なら $u_g(q(x))<u_f(q(x))+\delta_0<\theta_{\kappa_f(t_i)}\le\theta_{\kappa_g(t_i)}$。よって $O\subseteq\widetilde W_b$ で、$\widetilde W_b$ は開。

**悪い節による分離。**
 11. $f\in C(X,E)$、$s\in\mathrm{Bad}(f)$、$s_i:=s|_i$、$k_i:=\bar\kappa_f(s_i)$（$i\le|s|$）とし、$V_s:=\{g:u_g(z_s)>\theta_{k_{|s|}}\}\cap\bigcap\{N^{k_i}_{s_i}:i<|s|,\ f\in N^{k_i}_{s_i}\}$。これは $f$ の開近傍で $b$ によらない。
 12. $g\in V_s$ なら全ての $i\le|s|$ で $\kappa_g(s_i)\le k_i$。$i=0$ は自明。$f\notin N^{k_i}_{s_i}$ なら $k_{i+1}=k_i+1\ge\kappa_g(s_i)+1\ge\kappa_g(s_{i+1})$。$f\in N^{k_i}_{s_i}$ なら $k_{i+1}=k_i$ で、3 より $g\in N^{k_i}_{s_i}\subseteq N^{\kappa_g(s_i)}_{s_i}$、2 より $g\notin L^{\kappa_g(s_i)}_{s_i}$、よって $\kappa_g(s_{i+1})=\kappa_g(s_i)\le k_{i+1}$。
 13. ゆえに $g\in V_s$ なら $u_g(z_s)>\theta_{\kappa_g(s)}$。したがって $s\in T_b$ なら $V_s\cap\widetilde W_b=\emptyset$。
 14. (D1)：$x\in\mathbb P$、$y:=q(x)$ とし、全ての $n$ で $x|_n\notin\mathrm{Bad}(f)$ とすると、ある $n$ で $u_f(y)<\theta_{\bar\kappa_f(x|_n)}$。$k_n:=\bar\kappa_f(x|_n)$ は非減少で増分は高々 1。$u_f(y)<1$ なら $n=0$。$u_f(y)\ge1$ とする。$y\in F_{x|_n}$ かつ直径が 0 に向かうので、ある $n_0$ で $F_{x|_{n_0}}$ 上 $u_f>\frac12$。$(k_n)$ が有界で $n\ge n_1$ で $k_n=k$ とすると $f\in N^k_{x|_n}$ なので、どちらの型でも $F_{x|_n}$ に $u_f>\eta_k$ の点がある。よって $u_f(y)\ge\eta_k$。一方 $u_f(z_{x|_n})\le\theta_k$ で $z_{x|_n}\to y$ だから $u_f(y)\le\theta_k<\eta_k$、矛盾。よって $(k_n)$ は非有界で、ある $n\ge n_0$ で $k_{n+1}=k_n+1$、すなわち $f\notin N^{k_n}_{x|_n}$。
  - $F_{x|_n}$ がコンパクトなら、$\max_{F_{x|_n}}u_f\le\eta_{k_n}$。
  - コンパクトでないなら、$F_{x|_n}$ 上 $u_f>\frac12$ なので、$u_f(y^{x|_n}_i)>\eta_{k_n}$ となる $i$ があれば $f\in N^{k_n}_{x|_n}$ になってしまう。よって $D_{x|_n}$ 上 $u_f\le\eta_{k_n}$、稠密性から $F_{x|_n}$ 上も同じ。

  どちらでも $u_f(y)\le\eta_{k_n}<2$。$\theta_{k_m}\to2$ なので、ある $m$ で $u_f(y)<\theta_{k_m}$。
 15. (D2)：同じ仮定の下で、ある $n$ があり、$x|_n\subseteq s$ なる全ての $s$ は $\mathrm{Bad}(f)$ に属さない。(D1) の $n$ を $n'$、$k:=\bar\kappa_f(x|_{n'})$ とする。連続性と直径から、$n\ge n'$ で $F_{x|_n}$ 上 $u_f<\theta_k$ となるものがある。$x|_n\subseteq s$ なら $z_s\in F_s\subseteq F_{x|_n}$ なので $u_f(z_s)<\theta_k\le\theta_{\bar\kappa_f(s)}$。
 16. 分離：$\mathbb B'\subseteq\mathbb B$ で、全ての $b\in\mathbb B'$ が $T_b\cap\mathrm{Bad}(f)\ne\emptyset$ なら、$f$ の開近傍 $V$ で全ての $b\in\mathbb B'$ に対し $V\cap\widetilde W_b=\emptyset$ となるものがある。15 の対偶より $A=\mathrm{Bad}(f)$ は [L-0267] の条件 (∗)（全ての $n$ で $\{s\in A:x|_n\subseteq s\}$ が無限なら、ある $n$ で $x|_n\in A$）を満たす。[L-0267] の有限集合 $S_0\subseteq A$ をとり $V:=\bigcap_{s\in S_0}V_s$（$S_0=\emptyset$ なら全体）とする。13 より結論を得る。

**閉包に入る十分条件。**
 17. $f\in F$、$T_b\cap\mathrm{Bad}(f)=\emptyset$ ならば $f\in\operatorname{cl}_FW_b$。コンパクト $M_0\subseteq X$ と $\varepsilon>0$ をとり、$g\in W_b\cap B(f;M_0,\varepsilon)$ を作る。$C:=M_0\cup q(K_b)$（空でないコンパクト集合）。
 18. 各 $x\in K_b$ で、全ての $n$ について $x|_n\notin\mathrm{Bad}(f)$。(D1)、連続性、3、コンパクト性から、有限個の $t_i\in T_b$ で、$[t_i]$ が $K_b$ を覆い $q([t_i])$ 上 $u_f<\theta_{\bar\kappa_f(t_i)}$ となるものがある。$H:=\{s:\exists i,\ s\subseteq t_i\}\subseteq T_b$、$j_s:=\bar\kappa_f(s)$、$H_1:=\{s\in H:f\notin N^{j_s}_s\}$。
 19. $s\in H_1$ で $F_s$ が非コンパクトなら、次のどちらかが成り立つ。(α) ある $n_s$ で $u_f(y^s_{n_s})\le\frac12$ かつ $i<n_s$ で $\frac12<u_f(y^s_i)\le\eta_{j_s}$。(β) 全ての $i$ で $\frac12<u_f(y^s_i)\le\eta_{j_s}$。実際 (β) でなければ、$u_f(y^s_i)\notin(\frac12,\eta_{j_s}]$ となる最小の $i$ を $n_s$ とする。$u_f(y^s_{n_s})>\eta_{j_s}$ なら $f\in N^{j_s}_s$ となるので (α)。
 20. (β) の各 $s$ に点 $p_s\in D_s\setminus C$ をとる。存在する理由：$D_s\subseteq C$ なら、$C$ が閉なので $F_s=\overline{D_s}\subseteq C$ となり、閉集合 $F_s$ がコンパクトになって仮定に反する。$n_s$ を $y^s_{n_s}=p_s$ となる最小の番号とする。$P$ をこれら有限個の $p_s$ の集合とする。
 21. 連続な $\varphi:X\to[0,1]$ を、$P=\emptyset$ なら $\varphi\equiv1$、そうでなければ $\varphi(y):=d(y,P)/(d(y,P)+d(y,C))$ と定める（$P\cap C=\emptyset$ で分母は正）。$C$ 上 $\varphi=1$、$P$ 上 $\varphi=0$。$\tau\in(0,1)$ を $\tau\max_C\|f-p\|<\varepsilon$ にとり、$t:=(1-\tau)\varphi$、$g:=(1-t)p+tf$ とする。(Γ) より $g\in F$。
 22. $u_g=t\,u_f$。よって $u_g\le u_f$ で、$u_f(y)>0$ なら $u_g(y)<u_f(y)$。とくに $u_f(y)\le\sigma$、$\sigma>0$ なら $u_g(y)<\sigma$。$C$ 上 $\|g-f\|=\tau\|f-p\|$ なので $g\in B(f;M_0,\varepsilon)$。$P$ 上 $u_g=0$。
 23. $s\in H_1$ なら $g\in L^{j_s}_s$。コンパクト型：$f\notin N^{j_s}_s$ より $F_s$ 上 $u_f\le\eta_{j_s}$。22 より各点で $u_g<\eta_{j_s}$、最大値は達成されるので $\max_{F_s}u_g<\eta_{j_s}$。非コンパクト型：$i<n_s$ では $u_f(y^s_i)\le\eta_{j_s}$ より $u_g(y^s_i)<\eta_{j_s}$。$i=n_s$ では、(α) は $u_f\le\frac12$ と 22、(β) は $u_g(p_s)=0$ より $u_g<\frac12$。
 24. $s\in H$ なら $\kappa_g(s)\ge j_s$（$|s|$ の帰納法）。空列は自明。$s^\frown j\in H$ とする。$s\in H_1$ なら 23 と 3 より $g\in L^{\kappa_g(s)}_s$ で $\kappa_g(s^\frown j)=\kappa_g(s)+1\ge j_s+1=\bar\kappa_f(s^\frown j)$。$s\notin H_1$ なら $\bar\kappa_f(s^\frown j)=j_s\le\kappa_g(s)\le\kappa_g(s^\frown j)$。
 25. (W1)：$s\in H$ では $s\notin\mathrm{Bad}(f)$ より $u_f(z_s)\le\theta_{j_s}$、22 と 24 より $u_g(z_s)<\theta_{j_s}\le\theta_{\kappa_g(s)}$（$\theta_{j_s}>0$）。$s\in T_b\setminus H$ では 9 と同じく $t_i\subsetneq s$ なる $i$ があり、$u_g(z_s)\le u_f(z_s)<\theta_{\bar\kappa_f(t_i)}\le\theta_{\kappa_g(t_i)}\le\theta_{\kappa_g(s)}$。
 26. (W2)：$x\in K_b\cap[t_i]$ なら $u_g(q(x))\le u_f(q(x))<\theta_{\bar\kappa_f(t_i)}\le\theta_{\kappa_g(t_i)}$。よって $g\in W_b$。

**結論。**
 27. $W_b=\widetilde W_b\cap F$ は $F$ の開集合で、(1) は 5。(2)：$\mathbb B'\subseteq\mathbb B$、$f\in F\setminus\bigcup_{b\in\mathbb B'}\operatorname{cl}_FW_b$ とする。17 の対偶より全ての $b\in\mathbb B'$ で $T_b\cap\mathrm{Bad}(f)\ne\emptyset$。16 の $V$ について $V\cap F$ は $\bigcup_{b\in\mathbb B'}W_b$ と交わらない。逆の包含は常に成り立つ。∎

### D-L4（単一 CP 開近傍基と $M_1$）
重複：$X=\mathbb P$ の場合は $[L\text{-}0283](1)(2)$・$[L\text{-}0311]$ と重なる。一般の Polish な定義域は新規。
- 主張: $X$ を可分完備距離化可能空間、$E$ をノルム空間、$F\subseteq C(X,E)$ を条件 (Γ)（全ての $p,f\in F$ と連続な $t:X\to[0,1]$ で $(1-t)p+tf\in F$）を満たす集合とし、コンパクト開位相の部分空間位相を入れる。このとき全ての $p\in F$ が $F$ で単一 CP 開近傍基を持つ。さらに $E$ が可分なら $F$ は $M_3$ かつ $M_1$ である。
- 依存: [D-L1]、[D-L2]、[D-L3]、[L-0062]、[L-0151]
- 証明:
 1. $F=\emptyset$ なら自明（空空間は $M_3$ かつ $M_1$）。$X=\emptyset$ なら $F$ は 1 点で自明。以下どちらも空でないとし、$X$ に完備距離を固定する。$\{d_0,d_1,\dots\}$ を $X$ の稠密列とし、$p\in F$ をとる。
 2. $c=2^{-n}$ に [D-L3] を使った族を $\{W^n_b\}$ とし、$\mathcal U:=\{W^n_b:n\in\mathbb N,\ b\in\mathbb B,\ d_0,\dots,d_n\in q(K_b)\}$ とおく。各元は $p$ を含む開集合。
 3. 近傍基：基本近傍 $B(p;K,\varepsilon)$（[L-0062](1)）に対し $2^{1-n}<\varepsilon$ なる $n$ をとる。[D-L1](c) より $b\in\mathbb B$ で $K\cup\{d_0,\dots,d_n\}\subseteq q(K_b)$。[D-L3](1) より $W^n_b\subseteq B(p;K,\varepsilon)$ で、$W^n_b\in\mathcal U$。
 4. CP 性：$\mathcal S\subseteq\mathcal U$、$f\in\operatorname{cl}_F\bigcup\mathcal S$（このとき $\mathcal S\ne\emptyset$）とし、各元の表示 $(n,b)$ を 1 つ選ぶ。$f=p$ ならどの元も $f$ を含む。$f\ne p$ なら稠密性より $e:=\|f(d_i)-p(d_i)\|>0$ なる $i$ がある。$N\ge i$ を $2^{1-N}<e/2$ にとる。$n\ge N$ の元は $d_i\in q(K_b)$ なので、その点 $g$ は $\|g(d_i)-p(d_i)\|<2^{1-n}<e/2$。よって $f$ の開近傍 $\{g\in F:\|g(d_i)-p(d_i)\|>e/2\}$ はそれらと交わらない。したがって $f$ は $n<N$ の元の和の閉包に属する。有限和の閉包は閉包の和なので、ある 1 つの $n<N$ の元の和の閉包に属し、[D-L3](2) より $\mathcal S$ のある元の閉包に属する。
 5. よって $\mathcal U$ は $p$ の単一 CP 開近傍基。$E$ が可分なら [D-L2] より $F$ は $M_3$ で、[L-0151](1) より `Proj.IsM1(F)`。∎

## 目標の証明（または反例）
**定理。** $X:=C_k(J,\mathbb R)$ は $M_3$ 空間かつ $M_1$ 空間である。したがって目標の「$X$ は $M_1$ でない」は偽である。
1. $J$ は可分完備距離空間である。可分性：有理数の $t$ を持つ点の全体は可算稠密。完備性：$(y_m)$ を Cauchy 列とする。中心に収束しないなら、ある $\delta>0$ があって無限個の $m$ で $y_m$ と中心の距離が $\ge\delta$。Cauchy 性より、十分先のそのような 2 点は距離が $\delta$ 未満なので同じ線分に属する（異なる線分なら距離は $\ge2\delta$）。その線分は閉区間 $[0,1]$ と等長なので部分列が収束し、Cauchy 列全体も収束する。
2. $F=C(J,\mathbb R)$ は (Γ) を満たす。[D-L4]（$E=\mathbb R$）より結論。∎

**同じ証明が通る範囲（定理の形）。** $X$ を可分完備距離化可能空間、$E$ を可分ノルム空間、$F\subseteq C_k(X,E)$ を (Γ) を満たす部分空間とすると、$F$ は $M_3$ かつ $M_1$ で、各点は単一 CP 開近傍基を持つ [D-L4]。(Γ) を満たす例：
- $C_k(X,M)$（$M\subseteq E$ は凸集合）。
- $\{f:\forall x,\ f(x)\in M_x\}$（$M_x\subseteq E$ は任意の凸集合。$x$ への依存に条件はない）。
- $E=\mathbb R$ の順序区間 $\{f:\alpha\le f\le\beta\}$（$\alpha,\beta$ は任意の関数）。

(Γ) を満たさない閉部分空間、非凸で一般の値域 $M$、Polish でない定義域については、示していない。

## 行き詰まった箇所（あれば）
目標（非 $M_1$）は偽だったので、反例は得られていない。次の問いは示していない。
- (Γ) を持たない $C_k(X)$ の閉部分空間の $M_1$ 性。
- 非凸な値域（たとえば円周や $J$）に対する $C_k(J,M)$ の $M_1$ 性。[D-L3] 21 の線形補間がそのままは使えない。

## 探索の記録（短く）
- 開全射 $\mathbb P\to J$ の存在を文献から引く案は使わず、[D-L1] で直接作った（コンパクト被覆まで自己完結する）。
- $C_k(J)\subseteq C_k(\mathbb P)$ からは $M_3$ しか出ないので、$M_1$ は $J$ の上で直接示した。
- $J$ では、コンパクト集合が内点を持つため、「$D_s$ の点をコンパクト集合の外に取る」段が壊れる。$F_s$ がコンパクトな節だけ $L,N$ を最大値で定義して回避した。非コンパクトな節では、この段はそのまま通る。
- clopen 貼り替えは、$E$ 値では凸結合と距離関数で代用できる。[L-0309] の閾値回避は不要になった。

## 形式化メモ
- Mathlib の候補（存在は検索で確かめていない）：`C(X, E)` のコンパクト開位相、`Metric.infDist`、Cantor の共通部分定理。
- 難所は [L-0267] と [D-L3]（状態 $\kappa$ の再帰定義）。[D-L3] では `IsCompact (F s)` による場合分けを古典論理で行う。
- [D-L1] は Mathlib の Polish 空間の $\mathbb N^{\mathbb N}$ 全射とは別に、コンパクト被覆性を示す必要がある。
