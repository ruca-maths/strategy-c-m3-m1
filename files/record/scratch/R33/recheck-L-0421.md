# L-0421

## 主張
$X$ を $M_3$ 空間（`SPEC.md` §2.6）、$F\subseteq X$ を閉集合、$\mathcal P$ を $F$ を含む開集合の族、$\mathcal H_t$（$t\in\mathbb N=\{0,1,2,\dots\}$）を離散な閉集合族とし、$\mathcal H:=\bigcup_t\mathcal H_t$ とする。全ての $p\in X\setminus F$ と全ての $\mathcal P'\subseteq\mathcal P$ で次の (α)(β) が成り立つとする（空の $\mathcal P'$ では和は $\emptyset$、共通部分は $X$）。(α) $p\notin\bigcup\mathcal P'$ ならば、ある $H\in\mathcal H$ で $p\in H$、$H\cap\bigcup\mathcal P'=\emptyset$。(β) $p\in\bigcap\mathcal P'$ ならば、ある $H\in\mathcal H$ で $p\in H\subseteq\bigcap\mathcal P'$。このとき各 $P\in\mathcal P$ に開集合 $V_P$（$F\subseteq V_P\subseteq P$）を対応させて、全ての開集合 $G\supseteq F$ に対し族 $\{V_P\cap G\}_{P\in\mathcal P}$ が CP（任意の部分族の和の閉包が各元の閉包の和に等しい）になるようにできる。

## 仮定
- X は M_3 空間
- F は閉集合、P は F を含む開集合の族
- H_t は離散閉族
- (α)(β) が X∖F の全ての点と全ての部分族で成り立つ

## 依存補題
- [L-0013]
- [L-0025]

## 未検証の前提
なし

## 証明
1. [L-0013] の単調正規作用素 $D(\cdot,\cdot)$（互いに素な閉集合 $H,K$ に $H\subseteq D(H,K)\subseteq\operatorname{cl}D(H,K)\subseteq X\setminus K$、$H\subseteq H'$ かつ $K\supseteq K'$ なら $D(H,K)\subseteq D(H',K')$）をとる。[L-0025](b) で各 $t$ の局所有限な開拡大 $\{O_{t,H}\}_{H\in\mathcal H_t}$（$H\subseteq O_{t,H}$）をとる。
2. $H\in\mathcal H_t$、$H\cap F=\emptyset$ に対し $K_{t,H}:=F\cup\bigcup\{H'\in\mathcal H_{t'}:t'\le t,\ H'\cap H=\emptyset\}$（閉で $H$ と交わらない）、$V_{t,H}:=O_{t,H}\cap D(H,K_{t,H})$ とおく。$H\subseteq V_{t,H}$ で、各 $t$ で $\{V_{t,H}\}$ は局所有限。
3. $I_P:=\{(t,H):H\in\mathcal H_t,\ H\cap P=\emptyset\}$（このとき $H\cap F=\emptyset$）、$E_P:=\bigcup_{(t,H)\in I_P}V_{t,H}$、$V_P:=X\setminus\operatorname{cl}E_P$ とする。
4. $V_P\subseteq P$：$y\notin P$ なら $y\notin F$ で、(α) を $\{P\}$ に使い $y\in H\in\mathcal H_t$、$H\cap P=\emptyset$。$y\in V_{t,H}\subseteq E_P$。
5. $F\subseteq V_P$：$(t,H)\in I_P$ なら $H\subseteq X\setminus P$、$F\subseteq K_{t,H}$ なので、単調性より $V_{t,H}\subseteq D(X\setminus P,F)$。その閉包は $F$ と交わらない。
6. CP 性。$\mathcal P_0\subseteq\mathcal P$、$y\in\operatorname{cl}\bigcup_{P\in\mathcal P_0}(V_P\cap G)$ とし、ある $P\in\mathcal P_0$ で $y\in\operatorname{cl}(V_P\cap G)$ を示す（逆の包含は自明）。$\mathcal P_0\ne\emptyset$。$y\in F$ ならどの $P$ でも $y\in V_P\cap G$。以下 $y\notin F$。
7. $\mathcal P_2:=\{P\in\mathcal P_0:y\notin P\}$、$\mathcal P_1:=\mathcal P_0\setminus\mathcal P_2$。$\mathcal P_2\ne\emptyset$ なら、(α) より $H_2\in\mathcal H_{t_2}$ で $y\in H_2$、$H_2\cap\bigcup\mathcal P_2=\emptyset$（とくに $H_2\cap F=\emptyset$）。全ての $P\in\mathcal P_2$ で $V_{t_2,H_2}\subseteq E_P$ なので、$y$ の開近傍 $V_{t_2,H_2}$ は $V_P$ と交わらない。よって $y\in\operatorname{cl}\bigcup_{\mathcal P_1}(V_P\cap G)$（$\mathcal P_2=\emptyset$ なら自明）。
8. (β) より $H_1\in\mathcal H_n$ で $y\in H_1\subseteq\bigcap\mathcal P_1$。$\Lambda:=\{(t,H):t\le n,\ H\in\mathcal H_t,\ H\cap F=\emptyset,\ y\in\operatorname{cl}V_{t,H}\}$ は局所有限性より有限。$O':=X\setminus\bigcup\{\operatorname{cl}V_{t,H}:t\le n,\ (t,H)\notin\Lambda\}$ は $y$ の開近傍。
9. $I_P\cap\Lambda$ の値は有限通りで、閉包は有限和と交換するので、ある $S\subseteq\Lambda$ について $\mathcal P_S:=\{P\in\mathcal P_1:I_P\cap\Lambda=S\}$ が $y\in\operatorname{cl}\bigcup_{\mathcal P_S}(V_P\cap G)$ を満たす。$Q_S:=O'\setminus\operatorname{cl}\bigcup_{(t,H)\in S}V_{t,H}$ とする。$P\in\mathcal P_S$ なら $\bigcup_SV_{t,H}\subseteq E_P$ なので $V_P\cap O'\subseteq Q_S$。よって $y\in\operatorname{cl}(Q_S\cap G)$。
10. $P\in\mathcal P_S$ を1つとる。$E_P^+:=\bigcup\{V_{t,H}:(t,H)\in I_P,\ t>n\}$。そのような $(t,H)$ では、$H_1\subseteq P$ より $H_1\cap H=\emptyset$、$n<t$ より $H_1\subseteq K_{t,H}$、また $H\subseteq X\setminus P$。単調性より $V_{t,H}\subseteq D(X\setminus P,H_1)$。よって $\operatorname{cl}E_P^+$ は $H_1$ と交わらず、$M:=X\setminus\operatorname{cl}E_P^+$ は $y$ の開近傍。
11. $Q_S\cap M\subseteq V_P$：$E_P$ は、$S$ の元、$t\le n$ で $\Lambda$ に属さない $I_P$ の元、$E_P^+$ の三つの和である。$z\in Q_S\cap M$ は順に $Q_S$、$O'$（と局所有限性）、$M$ の定義により、三つのどの閉包にも属さない。よって $z\notin\operatorname{cl}E_P$。
12. 9 と 11 より $y\in\operatorname{cl}(Q_S\cap G\cap M)\subseteq\operatorname{cl}(V_P\cap G)$。∎



## 依存先の主張（台帳）

### [L-0013]（非形式検証済み）
任意の $M_3$ 空間 $(X, \tau)$ は完全正規（すべての開集合が $F_\sigma$ 集合、すなわち閉集合の可算和であり、かつ正規空間）であり、さらに単調正規である。すなわち、互いに素な閉集合の組 $(A, B)$ に開集合 $H(A, B) \in \tau$ を割り当てる写像が存在して、(i) $A \subseteq H(A, B) \subseteq \overline{H(A, B)} \subseteq X \setminus B$、(ii) 閉集合の組 $(A, B), (A', B')$ が $A \cap B = \emptyset$, $A' \cap B' = \emptyset$, $A \subseteq A'$, $B' \subseteq B$ を満たせば $H(A, B) \subseteq H(A', B')$ が成り立つ。

### [L-0025]（非形式検証済み）
任意の $M_3$ 空間 $(X, \tau)$ について次が成り立つ：(a)（パラコンパクト性）任意の開被覆 $\mathcal{W} \subseteq \tau$（$\bigcup \mathcal{W} = X$）は、局所有限な開精密化 $\mathcal{O} \subseteq \tau$（$\bigcup \mathcal{O} = X$、各 $O \in \mathcal{O}$ に対しある $W \in \mathcal{W}$ で $O \subseteq W$、かつ任意の $z \in X$ に対し有限個の $O \in \mathcal{O}$ としか交わらない開近傍 $Q_z \in \tau$ が存在）を持つ；(b)（局所有限開拡大）添字付けられた局所有限な部分集合族 $\{D_\alpha : \alpha \in A\}$（任意の $z \in X$ に対し $\{\alpha \in A : P_z \cap D_\alpha \neq \emptyset\}$ が有限となる開近傍 $P_z \in \tau$ が存在）に対し、局所有限な開集合族 $\{W_\alpha : \alpha \in A\}$ であってすべての $\alpha \in A$ で $D_\alpha \subseteq W_\alpha$ を満たすものが存在する。

