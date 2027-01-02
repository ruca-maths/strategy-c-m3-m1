# L-0420

## 主張
$(L,d)$ を距離空間（空を許す）、$\mathcal C_r$（$r\in\mathbb N=\{0,1,2,\dots\}$）を $L$ の局所有限な閉被覆で各元の直径が $2^{-r}$ 以下のもの、$\mathfrak D$ を $L$ の閉集合からなる CP 族（任意の部分族の和の閉包が各元の閉包の和に等しい族）とする。閉集合 $A$ と開集合 $W$ で $A\subseteq W$ なるものと $z\in L\setminus W$ に対し、$r_A(z):=\min\{r:2^{-r}<d(z,A)/4\}$（$d(z,\emptyset)=\infty$。このとき $r_A(z)=0$）とし、$Q(A,W):=\bigcup_{z\in L\setminus W}\bigcup\{C\in\mathcal C_{r_A(z)}:z\in C\}$、$U(A,W):=L\setminus Q(A,W)$ とおく。このとき次が成り立つ。(1) $U(A,W)$ は開で $A\subseteq U(A,W)\subseteq W$。(2) $L$ の離散閉族の可算和 $\mathcal H_L$（$\mathcal C_r$ と $\mathfrak D$ だけから決まり、下の $F_0$ と添字族によらない）があって、次が成り立つ。$F_0\subseteq L$ を閉集合とし、$\{(A_\alpha,W_\alpha)\}_{\alpha\in\Lambda}$ を、$A_\alpha=F_0\cup\bigcup\mathfrak D_\alpha$（$\mathfrak D_\alpha\subseteq\mathfrak D$）、$W_\alpha$ は開、$A_\alpha\subseteq W_\alpha$ である族（$\Lambda=\emptyset$ を許す）とし、$U_\alpha:=U(A_\alpha,W_\alpha)$、$p\in L\setminus F_0$ とする。全ての $\alpha$ で $p\in U_\alpha$ ならば、ある $H\in\mathcal H_L$ で $p\in H$ かつ全ての $\alpha$ で $H\subseteq U_\alpha$。全ての $\alpha$ で $p\notin U_\alpha$ ならば、ある $H\in\mathcal H_L$ で $p\in H$ かつ $H\cap\bigcup_\alpha U_\alpha=\emptyset$。

## 仮定
- (L,d) は距離空間
- C_r は局所有限な閉被覆で直径 2^{-r} 以下
- D は閉集合の CP 族

## 依存補題
- [L-0050]
- [L-0100]

## 未検証の前提
なし

## 証明
0. $A_\alpha$ は $\mathfrak D$ が閉 CP 族なので閉である。
1. $L\setminus W\subseteq Q(A,W)$：$z\in L\setminus W$ は $\mathcal C_{r_A(z)}$ のある元に属する（$z\notin A$ で $A$ は閉なので $d(z,A)>0$ となり $r_A(z)$ は定まる）。よって $U\subseteq W$。
2. $Q\cap A=\emptyset$：$x\in A\cap C$、$z\in C\in\mathcal C_{r_A(z)}$、$z\notin W$ なら $d(x,z)\le 2^{-r_A(z)}<d(z,A)/4\le d(z,x)/4$ で矛盾。
3. 主張 E：$x\in L$、$0<\delta\le d(x,A)$、$\delta<\infty$ とし、$R$ を $2^{-R}<\delta/10$ となる最小の数とする。$y\in C$、$d(x,y)<\delta/2$、$z\in C\in\mathcal C_{r_A(z)}$、$z\notin W$ ならば $r_A(z)\le R$。$A=\emptyset$ なら $r_A(z)=0$。$A\ne\emptyset$ なら $d(y,A)>\delta/2$、$d(y,z)\le 2^{-r_A(z)}<d(z,A)/4$ なので $d(z,A)\ge d(y,A)-d(y,z)>\delta/2-d(z,A)/4$、よって $d(z,A)>2\delta/5$、$d(z,A)/4>\delta/10>2^{-R}$。
4. $Q$ は閉。$x\notin Q$ とする。(ア) $x\in A$：$B(x,\varepsilon)\subseteq W$ をとる。$y\in B(x,\varepsilon/2)\cap C$、$z\in C\in\mathcal C_{r_A(z)}$、$z\notin W$ があるとすると、$d(z,y)<d(z,A)/4\le d(z,x)/4\le(d(z,y)+\varepsilon/2)/4$ より $d(z,y)<\varepsilon/6$、$d(z,x)<\varepsilon$ となり $z\in W$ で矛盾。(イ) $x\notin A$：$A\ne\emptyset$ なら $\delta:=d(x,A)$ と 3 の $R$ をとり $N:=B(x,\delta/2)$、$A=\emptyset$ なら $R:=0$、$N:=L$ とする。$N$ に交わる、$Q$ の定義で使われる元は、$\bigcup_{r\le R}\mathcal C_r$ に属する（3）。この族は局所有限な閉族で、使われる元は $x$ を含まない。よって $x$ に $Q$ と交わらない近傍がある。以上で (1)。
5. $R\in\mathbb N$ ごとに $\mathcal B_R:=\mathfrak D\cup\mathcal C_0\cup\dots\cup\mathcal C_R$ は閉 CP 族である（局所有限な閉族は CP で、CP 族の有限個の和は CP）。距離空間は $M_3$ [L-0100] なので、[L-0050] により離散閉族の可算和である閉被覆 $\mathcal E_R$ で「$E\in\mathcal E_R$、$B\in\mathcal B_R$、$E\cap B\ne\emptyset$ ならば $E\subseteq B$」を満たすものがある。$\mathcal H_L:=\bigcup_R\mathcal E_R$ とする。$p\in E\in\mathcal E_R$ なら $p\in C\in\mathcal C_R$ があるので $E\subseteq C$、とくにここから $\operatorname{diam}E\le 2^{-R}$。
6. (2)。$\Lambda':=\{\alpha:p\notin A_\alpha\}$、$S:=\bigcup_{\alpha\in\Lambda'}A_\alpha$（$\Lambda'=\emptyset$ なら $S=\emptyset$）。$S$ は $\emptyset$ か $F_0\cup\bigcup(\bigcup_{\Lambda'}\mathfrak D_\alpha)$ なので閉で、$p\notin S$。$\delta:=d(p,S)$ とし、$\delta<\infty$ なら $R$ を 3 のとおりに、$\delta=\infty$ なら $R:=0$ とする。$H\in\mathcal E_R$ を $p\in H$ にとる。$\alpha\in\Lambda'$ では $d(p,A_\alpha)\ge\delta$。
7. 全ての $\alpha$ で $p\in U_\alpha$ の場合。$\alpha\notin\Lambda'$ なら $p\in A_\alpha\setminus F_0$ なので、ある $D\in\mathfrak D_\alpha$ が $p$ を含み、$H\subseteq D\subseteq A_\alpha\subseteq U_\alpha$。$\alpha\in\Lambda'$ なら、$q\in H\cap Q(A_\alpha,W_\alpha)$ があるとする：$q\in C\in\mathcal C_r$、$z\in C\setminus W_\alpha$、$r=r_{A_\alpha}(z)$。$\delta<\infty$ なら $d(p,q)\le 2^{-R}<\delta/2$ なので 3 より $r\le R$。$\delta=\infty$ なら $A_\alpha=\emptyset$ で $r=0=R$。よって $C\in\mathcal B_R$、$H\cap C\ne\emptyset$ より $H\subseteq C$、$p\in C\subseteq Q(A_\alpha,W_\alpha)$ となり $p\in U_\alpha$ に反する。ゆえに $H\subseteq U_\alpha$。
8. 全ての $\alpha$ で $p\notin U_\alpha$ の場合。$A_\alpha\subseteq U_\alpha$ より全ての $\alpha$ が $\Lambda'$ に属する。$p\in Q(A_\alpha,W_\alpha)$ なので $p\in C\in\mathcal C_r$、$z\in C\setminus W_\alpha$、$r=r_{A_\alpha}(z)$ がある。7 と同じく（$y=p$ として）$r\le R$、$C\in\mathcal B_R$。$p\in H\cap C$ より $H\subseteq C\subseteq Q(A_\alpha,W_\alpha)$。$\Lambda=\emptyset$ の場合はどちらの結論も自明。∎



## 依存先の主張（台帳）

### [L-0050]（非形式検証済み）
$(X, \tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）とし、$\mathcal{B} \subseteq \mathcal{P}(X)$ を閉集合からなる閉包保存（CP）族とする（各 $B \in \mathcal{B}$ は閉集合であり、任意の $\mathcal{B}' \subseteq \mathcal{B}$ に対し $\overline{\bigcup \mathcal{B}'} = \bigcup_{B \in \mathcal{B}'} \overline{B} = \bigcup \mathcal{B}'$ が成り立つ）。このとき、閉集合族 $\mathcal{F}^* \subseteq \mathcal{P}(X)$ と写像 $V : \mathcal{F}^* \to \tau$ が存在して、次をすべて満たす：1. $\mathcal{F}^*$ は $X$ の $\sigma$-離散閉被覆である（すなわち $\mathcal{F}^* = \bigcup_{k \in \mathbb{N}} \mathcal{F}_k^*$ であり、各 $\mathcal{F}_k^*$ は離散閉族（各元が閉集合かつ任意の $z \in X$ に対し高々 1 個の元としか交わらない開近傍が存在）かつ $\bigcup \mathcal{F}^* = X$）。2. $\mathcal{V} := \{V(F) : F \in \mathcal{F}^*\}$ は $X$ の点有限かつ $\sigma$-離散な開被覆であり、すべての $F \in \mathcal{F}^*$ に対して $F \subseteq V(F)$（より強く、任意の $x \in X$ に対し $\{F \in \mathcal{F}^* : x \in V(F)\}$ は有限集合である）。3. すべての $F \in \mathcal{F}^*$ とすべての $B \in \mathcal{B}$ に対して、$F \cap B \neq \emptyset \implies F \subseteq B$ かつ $F \cap B = \emptyset \implies V(F) \cap B = \emptyset$。

### [L-0100]（非形式検証済み）
任意の距離空間 $(X, d)$（台集合 $X$ は空集合でもよい）は `problem/SPEC.md` §2.6 の意味で $M_3$ 空間（`Proj.IsM3(X)`）である。

