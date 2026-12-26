# 草稿 R28-P4

## 結果の分類
部分結果

## 目標（明示形）と SPEC との関係

**目標（割り当て）**：$\mathbb N=\{0,1,2,\dots\}$、CP は単一の閉包保存族とする。全ての $M_1$ 空間 $Y$（`Proj.IsM1`、$Y=\emptyset$ を許す）について、次の (i)(ii)(iii) を満たす $g$ と $\{\mathcal B_j\}_{j\in\mathbb N}$ が存在する（条件 (P★)、[L-0361] の定義）。
- (i) $g$ は $Y$ の各閉集合 $E$ と $j$ に開集合 $g(E,j)$ を対応させる。$E\subseteq g(E,j+1)\subseteq g(E,j)$ を満たし、$E_1\subseteq E_2\Rightarrow g(E_1,j)\subseteq g(E_2,j)$ を満たし、$x\notin E$ ならある $m$ で $x\notin\operatorname{cl}g(E,m)$ となる。
- (ii) 各 $\mathcal B_j$ は開集合からなる CP 族である。
- (iii) 全ての $y\in Y$ と、$y\in W$ を満たす全ての開集合 $W$ に対し、ある $j$ と $U\in\mathcal B_j$ で $y\in U\subseteq\operatorname{cl}U\subseteq W\cap g(\{y\},j)$ となる。

**SPEC との関係**：途中の補題である。主定理（$M_3\Rightarrow M_1$）とは別の命題で、示せた場合も [L-0361](2) を通して「$M_1$ な閉部分空間の可算和である $M_3$ 空間は $M_1$」が出るだけである。

**この草稿で示したこと**：目標そのものは示せず、反証もできなかった。示したのは次の部分結果である。
1. 目標を同値な形に書き換えた（D-L1、D-L2）。$M_1$ 空間について、(P★) は、開集合の族を含まない条件 (Q★) および (T★) と同値である。
2. (Q★) は任意の部分空間に遺伝する（D-L3）。
3. 特別な場合の (P★)：可算な $M_1$ 空間（ZFC で、D-L4 系）、濃度が $\mathfrak d$ 未満の $M_1$ 空間（D-L4 系）、蝶ネクタイ空間（D-L5。ブリーフィングの小さな問い 1 への答え）。

(ア)（第一可算 $M_3$）と (イ)（$C_k(\mathbb P,\mathbb R)$）の成否は決められなかった（「行き詰まった箇所」に書く）。

## 概略
1. (P★) の開 CP 族 $\mathcal B_j$ を、閉集合の CP 族 $\mathcal Q_j$（準基の層）に取り替えた条件を (Q★) とする。$\mathcal B_j\mapsto\{\operatorname{cl}U\}$ で (P★)⇒(Q★) が出る。$M_1$ 空間では、逆向きが [L-0074]（閉 CP 族から開 CP 族を作る補題）で出る（D-L2）。
2. (Q★) は、推移的近傍割当 $U_j$ の言葉で (T★) と言い換えられる（D-L1。[L-0129](1) の構成と同じ型）。
3. (Q★) は、閉集合を $\operatorname{cl}_Y$ で持ち上げ、閉 CP 族を跡に制限すれば、任意の部分空間に遺伝する（D-L3）。
4. $M_3$ 空間には、[L-0146] による推移的近傍割当の減少列 $V_n$ がある。$g:=V_{\kappa(j)}[\cdot]$（$\kappa$ はゆっくり増える）、$U_j:=V_j$ とおくと、(T★) は関数族 $\{F_y\}_{y\in X}\subseteq\mathbb N^{\mathbb N}$ が支配族でないという条件に帰着する（D-L4）。可算族は支配族でないので、可算な $M_1$ 空間は (P★) を満たす。
5. 蝶ネクタイ空間では、[L-0015] の CP 族 $\mathcal B_{I,k}$ を幅 $2^{-j-2}$ の区間で局所有限に並べ、$g$ を $T(x,2^{-j})$ からとれば (P★) が成り立つ（D-L5）。
6. 一般の場合に残る一点は、「$y$ を $g(\{y\},j)$ の外から切り離すのに要る層の深さ」と $j$ を、全ての $y$ で同時に合わせることである（「行き詰まった箇所」）。

## 補題と証明

以下、空間はすべて $T_1$ とする（$g(\{y\},j)$ が意味を持つため。$M_3$ 空間とその部分空間は $T_1$ である [L-0002]）。開集合 $U$ と集合 $A$ について、$U_j[A]:=\bigcup_{z\in A}U_j(z)$ と書く（$U_j[\emptyset]=\emptyset$）。

**定義（推移的近傍割当）**：写像 $U:X\to\tau$ が推移的近傍割当であるとは、全ての $z$ で $z\in U(z)$ であり、$z'\in U(z)\Rightarrow U(z')\subseteq U(z)$ が成り立つことをいう（減少性も分離性も課さない）。

**定義 (Q★)**：$T_1$ 空間 $X$ が (Q★) を満たすとは、(i) を満たす $g$ と、閉集合からなる CP 族の列 $\{\mathcal Q_j\}_{j\in\mathbb N}$（空族を許す）があり、次が成り立つことをいう。
$$\forall y\in X\ \forall W\in\tau\ (y\in W)\ \exists j\ \exists Q\in\mathcal Q_j:\ y\in\operatorname{int}Q\subseteq Q\subseteq W\cap g(\{y\},j).$$

**定義 (T★)**：$T_1$ 空間 $X$ が (T★) を満たすとは、(i) を満たす $g$ と、推移的近傍割当の列 $\{U_j\}_{j\in\mathbb N}$ があり、次が成り立つことをいう。
$$\forall y\in X\ \forall W\in\tau\ (y\in W)\ \exists j:\ y\notin\operatorname{cl}U_j\bigl[X\setminus(W\cap g(\{y\},j))\bigr].$$

### D-L1
- 主張: $T_1$ 空間 $X$ と (i) を満たす $g$ を固定する。このとき、同じ $g$ で (Q★) を満たす $\{\mathcal Q_j\}$ が存在することと、同じ $g$ で (T★) を満たす $\{U_j\}$ が存在することは同値である。
- 依存: なし（[L-0129](1) の証明のステップ 2 と 5 の構成を、減少性なしで使う）。
- 証明:
  1. （(T★)⇒(Q★)）各 $j$ で $\mathcal Q_j:=\{X\setminus U_j[K]:K\subseteq X\}$ とおく。$U_j[K]$ は開集合の和なので開であり、各元は閉である。
  2. $\mathcal Q_j$ は CP である。部分族 $\mathcal Q'$ と $x\in\operatorname{cl}\bigcup\mathcal Q'$ をとり、どの $Q\in\mathcal Q'$ にも $x\notin Q$ と仮定する。各 $Q$ に表示 $Q=X\setminus U_j[K_Q]$ を 1 つ選ぶ。$x\in U_j[K_Q]$ なので $x\in U_j(z_Q)$ となる $z_Q\in K_Q$ がある。推移性から $U_j(x)\subseteq U_j(z_Q)\subseteq U_j[K_Q]=X\setminus Q$ である。よって開近傍 $U_j(x)$ は $\bigcup\mathcal Q'$ と交わらず、$x\in\operatorname{cl}\bigcup\mathcal Q'$ に反する。$\mathcal Q'=\emptyset$ なら自明である。ゆえに $\operatorname{cl}\bigcup\mathcal Q'=\bigcup\mathcal Q'=\bigcup_{Q\in\mathcal Q'}\operatorname{cl}Q$ となる。
  3. $y\in W$ とし、(T★) の $j$ をとる。$O:=W\cap g(\{y\},j)$、$K:=X\setminus O$、$Q:=X\setminus U_j[K]\in\mathcal Q_j$ とおく。反射性 $z\in U_j(z)$ から $K\subseteq U_j[K]$ なので、$Q\subseteq O$ である。(T★) より $y\notin\operatorname{cl}U_j[K]$ なので、$y\in X\setminus\operatorname{cl}U_j[K]$ である。この集合は開で、$Q$ に含まれるから、$y\in\operatorname{int}Q$ となる。
  4. （(Q★)⇒(T★)）各 $j$、$z$ について $U_j(z):=X\setminus\bigcup\{Q\in\mathcal Q_j:z\notin Q\}$ とおく。$\mathcal Q_j$ は閉集合の CP 族なので、部分族の和は閉であり（$\operatorname{cl}\bigcup=\bigcup\operatorname{cl}Q=\bigcup Q$）、$U_j(z)$ は開である。定義から $z\in U_j(z)$ である。$z'\in U_j(z)$ なら、$z$ を含まない全ての $Q\in\mathcal Q_j$ は $z'$ も含まない。よって $\{Q:z\notin Q\}\subseteq\{Q:z'\notin Q\}$ となり、$U_j(z')\subseteq U_j(z)$ である。
  5. $y\in W$ とし、(Q★) の $j$ と $Q\in\mathcal Q_j$ をとる。$O:=W\cap g(\{y\},j)$ とおく。$z\notin O$ なら $z\notin Q$ なので、$U_j(z)\cap Q=\emptyset$ である。よって $U_j[X\setminus O]\cap\operatorname{int}Q=\emptyset$ であり、$\operatorname{int}Q$ は $y$ の開近傍だから、$y\notin\operatorname{cl}U_j[X\setminus O]$ となる。∎

### D-L2
- 主張: (a) $T_1$ 空間が (P★) を満たすなら、同じ $g$ で (Q★) を満たす。(b) $Y$ が $M_1$ 空間（`Proj.IsM1`、$Y=\emptyset$ を許す）で (Q★) を $g,\{\mathcal Q_j\}$ で満たすなら、同じ $g$ と、ある開 CP 族の列 $\{\mathcal B_j\}$ で (P★) を満たす。したがって $M_1$ 空間について、(P★)、(Q★)、(T★) は互いに同値である。
- 依存: [L-0006]（$M_1\Rightarrow M_3$、形式検証済み）、[L-0349]（$M_1$ な $M_3$ 空間の全ての点は単一 CP 開近傍基を持つ）、[L-0074]、[L-0013]（単調正規、形式検証済み）、[D-L1]。
- 証明:
  1. （(a)）$\mathcal Q_j:=\{\operatorname{cl}U:U\in\mathcal B_j\}$ とおく。各元は閉である。部分族 $\{\operatorname{cl}U_i\}$ について、$\bigcup U_i\subseteq\bigcup\operatorname{cl}U_i\subseteq\operatorname{cl}\bigcup U_i$ から $\operatorname{cl}\bigcup\operatorname{cl}U_i=\operatorname{cl}\bigcup U_i=\bigcup\operatorname{cl}U_i$ となる（最後の等号は $\mathcal B_j$ の CP 性）。よって $\mathcal Q_j$ は CP である。(iii) の $U$ について $Q:=\operatorname{cl}U$ とおくと、$y\in U\subseteq\operatorname{int}Q$ かつ $Q\subseteq W\cap g(\{y\},j)$ である。
  2. （(b)）$Y=\emptyset$ なら $\mathcal B_j:=\emptyset$ で自明である。以下 $Y\neq\emptyset$ とする。[L-0006] より $Y$ は $M_3$ であり、[L-0349] より全ての点が CP 開近傍基を持つ。よって [L-0074] の仮定が成り立つ。
  3. 各 $j$ で、閉 CP 族 $\mathcal Q_j$ に [L-0074] を使い、開集合の CP 族 $\mathcal O_j$ を得る。$\mathcal O_j$ は「$B\in\mathcal Q_j$、$O\in\tau$、$B\subseteq O$ なら、ある $U\in\mathcal O_j$ で $\operatorname{int}B\subseteq U\subseteq O$」を満たす（$j$ ごとに 1 つ選ぶ。可算選択）。$\mathcal B_j:=\mathcal O_j$ とおく。(ii) が成り立つ。
  4. (iii)：$y\in W$ とし、(Q★) の $j$ と $Q\in\mathcal Q_j$ をとる。$O_0:=W\cap g(\{y\},j)$ は開で、$Q\subseteq O_0$ である。$O_0=Y$ なら $O:=Y$ とおく。そうでなければ $Q$（$y$ を含むので空でない）と $Y\setminus O_0$ は互いに素な閉集合なので、[L-0013] の $O:=H(Q,Y\setminus O_0)$ をとる。どちらの場合も $Q\subseteq O\subseteq\operatorname{cl}O\subseteq O_0$ となる。
  5. 3 より、$U\in\mathcal B_j$ で $\operatorname{int}Q\subseteq U\subseteq O$ となるものがある。このとき $y\in\operatorname{int}Q\subseteq U$、$\operatorname{cl}U\subseteq\operatorname{cl}O\subseteq W\cap g(\{y\},j)$ である。$g$ は変えていないので (i) も成り立つ。
  6. 最後の同値は (a)、(b)、[D-L1] による。∎

### D-L3
- 主張: $T_1$ 空間 $Y$ が (Q★) を満たすなら、任意の部分集合 $S\subseteq Y$（部分空間位相。$S=\emptyset$ を許す）も (Q★) を満たす。系：$Y$ が (P★) を満たす $M_1$ 空間なら、$Y$ の部分空間で $M_1$ であるものは全て (P★) を満たす。
- 依存: [D-L2]。
- 証明:
  1. $S$ は $T_1$ である。$S$ の閉集合 $E$ に対し $g_S(E,j):=g(\operatorname{cl}_YE,j)\cap S$ とおく。これは $S$ で開である。$E\subseteq\operatorname{cl}_YE\cap S\subseteq g_S(E,j+1)\subseteq g_S(E,j)$ が成り立つ。$E_1\subseteq E_2$ なら $\operatorname{cl}_YE_1\subseteq\operatorname{cl}_YE_2$ なので、$g_S$ は単調である。
  2. 分離：$x\in S\setminus E$ とする。$E$ は $S$ で閉なので $E=\operatorname{cl}_YE\cap S$ であり、$x\notin\operatorname{cl}_YE$ となる。$g$ の (i) から、$x\notin\operatorname{cl}_Yg(\operatorname{cl}_YE,m)$ となる $m$ がある。$\operatorname{cl}_Sg_S(E,m)\subseteq\operatorname{cl}_Yg(\operatorname{cl}_YE,m)\cap S$ なので、$x\notin\operatorname{cl}_Sg_S(E,m)$ である。
  3. $Y$ は $T_1$ なので $\operatorname{cl}_Y\{y\}=\{y\}$ であり、$g_S(\{y\},j)=g(\{y\},j)\cap S$ となる。
  4. $\mathcal Q^S_j:=\{Q\cap S:Q\in\mathcal Q_j\}$ とおく。各元は $S$ で閉である。部分族の各元 $Q_i\cap S$ に代表 $Q_i\in\mathcal Q_j$ を 1 つ選ぶ。$\operatorname{cl}_S\bigcup(Q_i\cap S)\subseteq\operatorname{cl}_Y(\bigcup Q_i)\cap S=(\bigcup Q_i)\cap S=\bigcup(Q_i\cap S)$ が成り立つ（中央の等号は、$\mathcal Q_j$ が閉集合の CP 族であることによる）。よって $\mathcal Q^S_j$ は CP である。
  5. $y\in S$ と、$S$ の開集合 $W_S\ni y$ をとる。$Y$ の開集合 $W$ で $W_S=W\cap S$ となるものをとる。(Q★) の $j$ と $Q$ について、$\operatorname{int}_YQ\cap S$ は $S$ で開で、$Q\cap S$ に含まれる。したがって $y\in\operatorname{int}_S(Q\cap S)$ であり、$Q\cap S\subseteq W\cap g(\{y\},j)\cap S=W_S\cap g_S(\{y\},j)$ となる。
  6. 系：[D-L2](a) より $Y$ は (Q★) を満たし、1–5 より $S$ も (Q★) を満たす。$S$ は $M_1$ なので、[D-L2](b) より $S$ は (P★) を満たす。∎

### D-L4
- 主張: $(X,\tau)$ を $M_3$ 空間（$X=\emptyset$ を許す）とする。$\{V_n\}_{n\in\mathbb N}$ を、[L-0146] が与える [L-0129](1) の (i)(ii) を満たす割当列とする。すなわち、各 $V_n$ は推移的近傍割当で $V_{n+1}(z)\subseteq V_n(z)$ を満たし、さらに (ii) 閉集合 $K$ と $p\notin K$ に対し、ある $n$ で $p\notin\operatorname{cl}V_n[K]$ となる。$y\in X$、$c\in\mathbb N$ に対し
$$F_y(c):=\min\{n\in\mathbb N:\ y\notin\operatorname{cl}V_n[X\setminus V_c(y)]\}$$
とおく。$\mathbb N^{\mathbb N}$ の族 $\mathcal F$ が支配族であるとは、全ての $d\in\mathbb N^{\mathbb N}$ に対し、ある $f\in\mathcal F$ で、有限個を除く全ての $c$ について $d(c)\le f(c)$ となることをいう。このとき、$\{F_y:y\in X\}$ が支配族でなければ、$X$ は (Q★) と (T★) を満たす。
  - 系 1（ZFC）：可算な（有限・空を含む）$M_3$ 空間は (Q★) を満たす。可算な $M_1$ 空間は (P★) を満たす。
  - 系 2：$\mathfrak d$ を支配族の最小濃度とする [標準: 支配数 $\mathfrak d$ の定義]。$|X|<\mathfrak d$ なる $M_3$ 空間は (Q★) を満たし、$|Y|<\mathfrak d$ なる $M_1$ 空間は (P★) を満たす。
- 依存: [L-0146]、[L-0129](1)（[L-0146] の主張の中で引かれる性質だけを使う）、[D-L1]、[D-L2]、[L-0002]。
- 証明:
  1. $F_y(c)$ は定義できる。$V_c(y)$ は開なので、$K:=X\setminus V_c(y)$ は閉で、$y\notin K$ である。(ii) から集合 $\{n:\dots\}$ は空でない。さらに $n\le n'$ なら $V_{n'}[K]\subseteq V_n[K]$（減少性）なので、$n\ge F_y(c)$ を満たす全ての $n$ で $y\notin\operatorname{cl}V_n[X\setminus V_c(y)]$ となる（単調性 (M)）。
  2. 仮定から、ある $d\in\mathbb N^{\mathbb N}$ が存在して、全ての $y$ について $\{c:F_y(c)<d(c)\}$ は無限集合になる（支配族でないことの否定形を展開した）。$a(0):=0$、$a(c+1):=\max(a(c)+1,d(c))$ とおく。$a$ は狭義増加で非有界なので、区間 $[a(c),a(c+1))$ は $\mathbb N$ を分割する。$n\in[a(c),a(c+1))$ のとき $\kappa(n):=c$ とおく。$\kappa$ は非減少で、$\kappa(a(c))=c$ である。
  3. $X$ の閉集合 $E$ に対し $g(E,j):=V_{\kappa(j)}[E]$ とおく（$g(\emptyset,j)=\emptyset$）。(i) を確かめる。開集合の和なので開である。反射性から $E\subseteq g(E,j+1)$ である。$\kappa(j)\le\kappa(j+1)$ と $V$ の減少性から $g(E,j+1)\subseteq g(E,j)$ である。$E$ について単調なのは定義から明らかである。分離：$x\notin E$ なら、(ii) から $x\notin\operatorname{cl}V_k[E]$ となる $k$ がある。$m:=a(k)$ とおけば $\kappa(m)=k$ で、$g(E,m)=V_k[E]$ となる。$g(\{y\},j)=V_{\kappa(j)}(y)$ である（$X$ は $T_1$ [L-0002]）。
  4. $U_j:=V_j$ とおく。各 $U_j$ は推移的近傍割当である。(T★) を示す。$y\in W\in\tau$ とする。$X\setminus W$ は閉で $y$ を含まないので、(ii) と (M) と同じ理由から、$n_0$ で、全ての $n\ge n_0$ について $y\notin\operatorname{cl}V_n[X\setminus W]$ となるものがある。
  5. 2 から、$F_y(c)<d(c)$ かつ $a(c+1)-1\ge n_0$ となる $c$ をとる。$\{c:F_y(c)<d(c)\}$ は無限集合で、$a(c+1)\to\infty$ なので、このような $c$ はある。$j:=a(c+1)-1$ とおく。$a(c)\le a(c+1)-1<a(c+1)$ なので $\kappa(j)=c$ である。$F_y(c)<d(c)\le a(c+1)$ から $j\ge F_y(c)$ であり、さらに $j\ge n_0$ である。
  6. $X\setminus(W\cap V_c(y))=(X\setminus W)\cup(X\setminus V_c(y))$ であり、$V_j[A\cup B]=V_j[A]\cup V_j[B]$、有限和の閉包は閉包の和である。4 と 1(M) より、$y\notin\operatorname{cl}V_j[X\setminus W]$ かつ $y\notin\operatorname{cl}V_j[X\setminus V_c(y)]$ である。よって $y\notin\operatorname{cl}U_j[X\setminus(W\cap g(\{y\},j))]$ となる。これで (T★) が示された。[D-L1] より (Q★) も成り立つ。
  7. 系 1：$X$ が可算なら $\{F_y\}$ も可算で、$F_{y_0},F_{y_1},\dots$ と並べられる（有限・空なら繰り返すか、$X=\emptyset$ のとき空族は支配族でない）。$d(c):=1+\max_{i\le c}F_{y_i}(c)$ とおくと、各 $i$ について $c\ge i$ で $F_{y_i}(c)<d(c)$ となる。よって支配族でない。可算な $M_1$ 空間 $Y$ は [L-0006] より $M_3$ なので (Q★) を満たし、[D-L2](b) より (P★) を満たす。
  8. 系 2：$|\{F_y\}|\le|X|<\mathfrak d$ なので、$\mathfrak d$ の定義から $\{F_y\}$ は支配族でない。$M_1$ の場合は 7 と同様に [D-L2](b) による。∎
- 注：系 1 の後半は、[L-0349] の各点の CP 開近傍基 $\mathcal U(y_j)$ を $\mathcal B_j$ にとるだけでも直接示せる（正則性から $W\cap g(\{y_j\},j)$ の中に閉包が入る元がとれる）。D-L4 は、この直接の議論では扱えない非可算な場合の機構を示すために置いた。

### D-L5
- 主張: [L-0015] の蝶ネクタイ空間 $(B,\tau_B)$（第一可算、$M_3$、$M_1$、σ-局所有限開基を持たない）は (P★) を満たす。
- 依存: [L-0015]（位相の定義、ステップ 5 の $\mathcal B^{(1)}_n$ の CP 性、ステップ 6 の $B(x,I,k)$ の開性と $\mathcal B_{I,k}$ の CP 性）、[L-0026](a)（局所有限な貼り合わせ）。[計算: record/scratch/R28/P4-bowtie.py] は 5・7 の不等式を乱数で点検しただけで、証明の根拠には使わない。
- 証明:
  1. （$h$ と $g$）$v\neq0$ のとき $h((u,v),j):=\{(u,v)\}$、$h((x,0),j):=T(x,2^{-j})$ とおく。どれも開で、$p\in h(p,j+1)\subseteq h(p,j)$ を満たす。閉集合 $E$ に対し $g(E,j):=\bigcup_{p\in E}h(p,j)$ とおく。$g$ は開で、$E\subseteq g(E,j+1)\subseteq g(E,j)$ を満たし、$E$ について単調で、$g(\{p\},j)=h(p,j)$ である。
  2. （分離、孤立点）$q=(u,v)$、$v\neq0$、$q\notin E$ とする。$\{q\}$ は開なので、$q\in\operatorname{cl}g(E,m)$ は $q\in g(E,m)$ と同値である。$p\in E$ が孤立点なら $h(p,m)=\{p\}\not\ni q$ である。$p=(x,0)$ のとき $q\in T(x,2^{-m})$ なら $|v|<2^{-m}|u-x|<4^{-m}$ となる。$4^{-m}\le|v|$ となる $m$ をとれば、$q\notin g(E,m)$ である。
  3. （分離、軸上の点）$q=(z,0)\notin E$ とする。$E$ は閉なので、$T(z,r)\cap E=\emptyset$ となる $r>0$ がある。$2^{-m}\le r/2$ とし、$T(z,r/2)\cap g(E,m)=\emptyset$ を示す。$E$ の孤立点 $p$ は $T(z,r)$ の外にある。$(x,0)\in E$ なら $x\neq z$ で、$(x,0)\notin T(z,r)$ より $|x-z|\ge r$ である。$w\in T(x,2^{-m})$ が $w=(x,0)$ なら、$w\notin T(z,r/2)$ である。$w=(u,v)$、$|u-x|<2^{-m}\le r/2$ なら、$|u-z|>r/2$ なので $w\notin T(z,r/2)$ である。よって $q\notin\operatorname{cl}g(E,m)$ となり、(i) が成り立つ。
  4. （$\mathcal B_j$）$\delta_j:=2^{-j-3}$、$I_{j,i}:=(i\delta_j,(i+2)\delta_j)$（$i\in\mathbb Z$、端点は有理数）、$k_j:=2^j$ とおく。$\mathcal B_j:=\mathcal B^{(1)}_{j+1}\cup\bigcup_{i\in\mathbb Z}\mathcal B_{I_{j,i},k_j}$ と定める。ここで $\mathcal B^{(1)}_n=\{\{(u,v)\}:|v|\ge1/n\}$ であり、$\mathcal B_{I,k}=\{B(x,I,k):x\in I\}$、$B(x,(p,q),k)=((p,q)\times\{0\})\cup\{(u,v):u\in(p,q),\,0<|v|<\tfrac1k\min(|u-x|,u-p,q-u)\}$ である（[L-0015] ステップ 6）。
  5. （CP 性）$\mathcal B_{I_{j,i},k_j}$ の元は帯 $S_i:=I_{j,i}\times\mathbb R$ に含まれる。$\{S_i\}_i$ は $\tau_B$ で局所有限である。$(z,0)$ の近傍 $T(z,1)\subseteq(z-1,z+1)\times\mathbb R$ は有限個の $S_i$ としか交わらず、孤立点 $\{p\}$ も有限個の $S_i$ としか交わらないからである。各 $\mathcal B_{I,k}$ は CP なので [L-0015]、[L-0026](a) から $\bigcup_i\mathcal B_{I_{j,i},k_j}$ は CP である。$\mathcal B^{(1)}_{j+1}$ は CP であり [L-0015]、CP 族 2 つの和は CP である [標準: 2 集合の和の閉包は閉包の和]。よって (ii) が成り立つ。
  6. （(iii)、孤立点）$p=(u,v)$、$v\neq0$、$p\in W$ とする。$j+1\ge1/|v|$ となる $j$ をとると $\{p\}\in\mathcal B_j$ であり、$\operatorname{cl}\{p\}=\{p\}=W\cap h(p,j)\cap\{p\}$ となる（$T_1$）。
  7. （(iii)、軸上の点）$p=(x,0)\in W$ とする。$T(x,r)\subseteq W$ となる $r>0$ と、$2^{-j}\le r$ となる $j$ をとる。$x\in I_{j,i}=:(p_0,q_0)$ となる $i$ をとり、$U:=B(x,I_{j,i},2^j)\in\mathcal B_j$ とおく。$p\in U$ である。区間の長さは $2^{-j-2}$ なので、$[p_0,q_0]\subseteq[x-2^{-j-2},x+2^{-j-2}]$ である。
     - $\operatorname{cl}U\subseteq U\cup([p_0,q_0]\times\{0\})$：孤立点は閉包に入るなら $U$ に入る。$z\notin[p_0,q_0]$ なら $T(z,\operatorname{dist}(z,[p_0,q_0]))$ は $I\times\mathbb R$ と交わらない。
     - $U\subseteq T(x,2^{-j})$：$(u,0)$（$u\in I$、$u\neq x$）は $|u-x|<2^{-j}$ かつ $0<2^{-j}|u-x|$ を満たす。$(u,v)$（$0<|v|<2^{-j}\min(\cdots)\le2^{-j}|u-x|$）も同様である。
     - $[p_0,q_0]\times\{0\}\subseteq T(x,2^{-j})$：$|z-x|\le2^{-j-2}$ による（$z=x$ なら $(x,0)$ 自身）。
     
     よって $\operatorname{cl}U\subseteq T(x,2^{-j})=h(p,j)=g(\{p\},j)$ であり、$T(x,2^{-j})\subseteq T(x,r)\subseteq W$ である。∎
- 注：蝶ネクタイ空間は、閉集合 $\mathbb R\times\{0\}$（部分空間として $\mathbb R$）と閉離散集合 $\{|v|\ge1/n\}$ の可算和なので、$F_\sigma$-距離化可能である。したがって D-L5 は、主定理の側では [L-0264](2) を超える情報を与えない。小さな問い 1 に答え、第一可算で距離化可能でない (P★) の例を与えるだけである。

## 目標の証明（または反例）

目標（全ての $M_1$ 空間が (P★) を満たす）は、示せず、反証もできなかった。得られたのは次の 3 つである。

**(1) 同値な言い換え**（[D-L1]、[D-L2]）：$M_1$ 空間 $Y$ について
$$\text{(P★)}\iff\text{(Q★)}\iff\text{(T★)}.$$
(Q★) と (T★) は開集合の CP 族を含まず、$M_3$（$=M_2$）空間の閉準基と推移的近傍割当の言葉で書ける。したがって次が成り立つ。
- 「全ての $M_3$ 空間は (Q★) を満たす」が真なら、目標は真である（$M_1$ 空間は $M_3$ なので、[L-0006]、[D-L2](b)）。これは十分条件である。必要かどうかは調べていない。
- 目標が真なら、[D-L3] より、$M_1$ 空間の全ての部分空間が (Q★) を満たす。対偶として、ある $M_1$ 空間の部分空間で (Q★) を満たさないものを 1 つ見つければ、その $M_1$ 空間で (P★) が破れ、目標は反証される。

**(2) 特別な場合の (P★)**：可算な $M_1$ 空間（ZFC、[D-L4] 系 1）、$|Y|<\mathfrak d$ なる $M_1$ 空間（[D-L4] 系 2）、蝶ネクタイ空間（[D-L5]）。より一般に、$M_3$ 空間 $X$ について、ある割当列 $V$ に対する $\{F^V_y\}$ が支配族でなければ (Q★) が成り立つ（[D-L4]）。

**(3) 主定理への帰結**（[L-0361](2) と [D-L2] の組み合わせ）：$M_3$ 空間 $X=\bigcup_kY_k$ で、各 $Y_k$ が閉で、部分空間として $M_1$ かつ (Q★) を満たすなら、$X$ は $M_1$ である。証明：[D-L2](b) より各 $Y_k$ は (P★) を満たすので、[L-0361](2) を使う。(Q★) を満たす片の例として、(P★) を満たす $M_1$ 空間の $M_1$ 部分空間（[D-L3]）や、濃度 $<\mathfrak d$ の $M_1$ 空間がある。ただし可算な片と蝶ネクタイ空間の片は $F_\sigma$-距離化可能なので、[L-0264](2) ですでに扱われている。濃度 $<\mathfrak d$ の非可算な $M_1$ 空間が $F_\sigma$-距離化可能かどうかは調べていない。したがって、主定理の側で新しく扱える場合があるかどうかは確かめていない。

**(ア)・(イ)**：どちらも成否を決められなかった（元の主張とは別の命題である）。
- (ア) 第一可算な $M_3$ 空間：個別の例として蝶ネクタイ空間で成り立つ（[D-L5]）。一般の場合の止まった段は、下の「行き詰まった箇所」の (b) に書く。
- (イ) $C_k(\mathbb P,\mathbb R)$：濃度は $\mathfrak c$ であり、$\mathfrak d\le\mathfrak c$ [標準: $\mathfrak d$ は $\mathbb N^{\mathbb N}$ の部分族の濃度] なので、[D-L4] 系 2 は使えない。この空間で $\{F^V_y\}$ が支配族になるかどうかは調べていない。

## 行き詰まった箇所

**(a) 一般の場合の一点（自己完結した形）**。次の主張を示せず、反例も作れなかった。

> (T★) の普遍性：全ての $M_3$ 空間 $X$（少なくとも全ての $M_1$ 空間）について、(i) を満たす $g$ と推移的近傍割当の列 $U_j$ で、全ての $y\in W\in\tau$ に対しある $j$ で $y\notin\operatorname{cl}U_j[X\setminus W]\cup\operatorname{cl}U_j[X\setminus g(\{y\},j)]$ となるものが存在する。

第 1 項は (ii) 型の分離なので、大きい $j$ で成り立つ。止まったのは第 2 項である。(i) の分離を満たすように $g(\{y\},j)$ を $j$ とともに小さくすると、$X\setminus g(\{y\},j)$ を $y$ から切り離すのに使う $U$ の深さ（D-L4 の $F_y$）が大きくなる。この深さと添字 $j$ を、全ての $y$ について 1 つの $g$ と 1 つの列 $U_j$ で合わせる方法が見つからなかった。[D-L4] の方式（$U_j=V_j$、$g=V_{\kappa(j)}$）では、$\{F_y\}$ が支配族でないことを十分条件として使った。この方式で支配族の場合に失敗するかどうかは確かめていない（点 $y$ ごとに $n_0(y,W)$ が有界な場合があり、逆向きの計算は詰めていない）。$U_j$ を $V$ 以外から選ぶ方式（推移的近傍割当は有限個の共通部分で閉じる。可算個については調べていない）で支配族の障害を避けられるかどうかは分からない。

**(b) (ア) で止まった段**。第一可算な $M_3$ 空間では、[L-0014] の $W_k$ を使うと $h(y,j):=W_j(y)$ が (S)（$x\notin E\Rightarrow\exists m$、$x\notin\operatorname{cl}\bigcup_{y\in E}W_m(y)$）を満たす。また、$N_j(y):=V_j(y)\cap B'(y,j)$（$B'$ は減少局所基）とおくと、「全ての $W$ に対しある $j$ で $\{z:V_j(z)\cap N_j(y)\neq\emptyset\}\subseteq W$」は、(ii) と点列の議論で示せた（点列 $x_j\in N_j(y)$ は $y$ に収束し、$x_j\in V_m[X\setminus W]$ が全ての $m$ で成り立つことになって (ii) に反する）。止まったのは、この $N_j$ から $g$ を作るときに要る裾の条件である。

> $E$ が閉で $x\notin E$ なら、ある $m$ で $x\notin\operatorname{cl}\bigcup_{j\ge m}\bigcup_{y\in E}\{z:V_j(z)\cap N_j(y)\neq\emptyset\}$。

背理法で点列をとると、推移性からは「各 $m'$ について、十分大きい $m$ で $V_{m'}(x)\cap V_m[E]\neq\emptyset$」までしか出なかった。矛盾にするために使おうとしたのは、$V$ についての [L-0014] 型の対称な分離（$x\notin E\Rightarrow\exists m$、$V_m(x)\cap V_m[E]=\emptyset$）である。この対称な分離を満たす推移的な $V$ があるかどうかは分からない。[L-0146] の構成に局所基との共通部分を入れると、3 重合成 $g^3_n$ が局所基にならない可能性があり、確かめられなかった。

## 探索の記録（短く）
- 層を累積し、$g$ に Ceder 型の双対 $g(\{y\},j)=Y\setminus\bigcup\{\operatorname{cl}B:B\in\mathcal C_{\le j},y\notin\operatorname{cl}B\}$ を使う方法は捨てた。$\mathbb R$ で $\mathcal C=\{(-1,1),(1/2,2)\}$、$y=0$ とすると $\operatorname{cl}(-1,1)\not\subseteq g(\{0\},j)$ となり、この $g$ と層の組では (iii) が破れる（この組だけの反例で、(P★) の反例ではない）。
- $g$ を一様に遅くする（$g(E,j)=G(E,\psi(j))$）方法は、D-L4 の支配族の条件に吸収された。
- 1 つの層に各点の局所基をまとめる方法は捨てた。$\mathcal C_k$ が集合 $A$ の全ての点で局所基を含めば、$A$ は閉離散になる（$z\in\operatorname{cl}(A\setminus\{z\})$ なら、$a\in A\setminus\{z\}$ ごとに $z\notin\operatorname{cl}U_a$ となる $U_a\in\mathcal C_k$ をとると CP 性に反する）。これで扱えるのは σ-閉離散な空間に限られ、[L-0264](2) の範囲に入る。
- CP 開族と小さい開被覆の共通部分を層にする方法は、[X-0026] により一般には CP にならないので使わなかった。
- $C_k(\mathbb P,\mathbb R)$ で (P★) を直接作る方法：[L-0268] の $W_b$ の構成を $g$ の各段に合わせるところまでは進まず、試していない。

## 形式化メモ
- D-L1、D-L3 は集合演算と閉包だけで書ける。推移的近傍割当は `U : X → Set X` に `∀ z, IsOpen (U z) ∧ z ∈ U z` と `∀ z z', z' ∈ U z → U z' ⊆ U z` を付ける。CP は既存の `Proj` の定義（`Defs.lean` の閉包保存族）を使う。部分空間は `Subtype` と `closure_subtype` 系の補題（名前は未検索）を使う見込みである。
- D-L2(b) は、[L-0074]（形式は未着手）に依存するので、形式化では [L-0074] が律速になる。
- D-L4 は $\mathbb N^{\mathbb N}$ の支配族を自前で定義する（Mathlib に `Cardinal` の支配数があるかは検索していない）。系 1 の対角化は `Finset.sup` で書ける。区間 $[a(c),a(c+1))$ による $\kappa$ の定義は `Nat.find` で書くのが簡単である。
- D-L5 は $\mathbb R^2$ 上の具体的な不等式で、`linarith`/`nlinarith` で処理できる見込みである。ただし [L-0015] が形式化されていないので、位相の定義から作ることになる。
