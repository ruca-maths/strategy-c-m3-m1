# 草稿 R35-P3

## 結果の分類
部分結果

- 中間の主張 (P3-M)（$E=C_k(\mathbb P,\mathbb R)$ が (W) 基を持つか）は **未決**。
- 最終の標的（全 `Type 0` の $M_3$ が (W) 基を持つ、または持たない $M_3$ を作る）は **未達**。
- 得たもの：(W) 基を作る十分条件（交わらないか入れ子になる開集合の族を使う）、(W) を持つ空間の広いクラス（距離化可能空間、その閉既約像、$\sigma$-閉離散な $M_1$ 空間）、この十分条件が $E$ には使えないことの証明。

## 目標（明示形）と SPEC との関係
(W) 型の開いた magnetic 基の定義は [L-0428] の主張文による。各 $x$ に $x$ の開近傍基 $\mathcal B_x$ があり、全ての $x,y$、$B\in\mathcal B_x$、$B'\in\mathcal B_y$ で
$$B\cap B'\ne\emptyset\Rightarrow x\in\operatorname{cl}B'\ \lor\ y\in\operatorname{cl}B .$$
以下これを「(W) 基」と呼ぶ。

SPEC との関係：[L-0427](1) により、「全 `Type 0` の $M_3$ が (W) 基を持つ」は $(P)$ を導く十分条件である。逆向き（$(P)$ からこの主張が出るか）はこの草稿では調べていない（D-L5 は $\sigma$-閉離散の場合にだけ $M_1$ から (W) を出す）。台帳の [L-0427]〜[L-0430] の主張文の範囲では、(W) と同値な言い換えは見つからない。

## 概略
1. 開集合の族 $\mathcal T$ が「交わる二元は一方が他方を含む」を満たすとする。各点の近傍を「その点に接する $\mathcal T$ の元が稠密に入る開集合」に取れれば、(W) は 3 行で出る (D-L1)。
2. 距離化可能空間ではそのような $\mathcal T$ が作れる。しかも点だけでなく閉集合の近傍についても作れる (D-L2)。
3. よって距離化可能空間の閉既約像は (W) 基を持つ (D-L3)。第一可算でなく非可算な例を含む (D-L4)。
4. 別の方法で、点集合が $\sigma$-閉離散な $M_1$ の $M_3$ 空間（可算 $M_3$ 空間は全て）も (W) 基を持つ (D-L5)。
5. $E$ には D-L1 型の族 $\mathcal T$ が存在しない (D-L6)。これは方法の障害であり、$E$ の (W) 性の否定ではない。

## 補題と証明

用語：位相空間 $X$ の開集合の族 $\mathcal T$ が **層状** (laminar) とは、$Q,R\in\mathcal T$、$Q\cap R\ne\emptyset$ ならば $Q\subseteq R$ または $R\subseteq Q$ となることをいう。$A\subseteq X$ に対し、開集合 $B$ が **$A$-適合** であるとは
$$B\subseteq\operatorname{cl}\bigcup\{Q\in\mathcal T: Q\subseteq B,\ \operatorname{cl}Q\cap A\ne\emptyset\}$$
となることをいう。

### D-L1
- 主張: $X$ を任意の位相空間、$\mathcal T$ を層状な開集合族、$A,A'\subseteq X$、$B$ を $A$-適合な開集合、$B'$ を $A'$-適合な開集合とする。$B\cap B'\ne\emptyset$ ならば $A\cap\operatorname{cl}B'\ne\emptyset$ または $A'\cap\operatorname{cl}B\ne\emptyset$。とくに、$X$ の各点 $x$ が $\{x\}$-適合な開集合からなる近傍基を持てば、$X$ は (W) 基を持つ。
- 依存: なし
- 証明:
  1. $O:=B\cap B'$ は空でない開集合である。
  2. $O\subseteq B$ と $A$-適合性より、$Q\in\mathcal T$ で $Q\subseteq B$、$\operatorname{cl}Q\cap A\ne\emptyset$、$Q\cap O\ne\emptyset$ となるものがある。
  3. $Q\cap O$ は空でない開集合で $B'$ に含まれる。$A'$-適合性より、$R\in\mathcal T$ で $R\subseteq B'$、$\operatorname{cl}R\cap A'\ne\emptyset$、$R\cap Q\cap O\ne\emptyset$ となるものがある。
  4. $Q\cap R\ne\emptyset$ だから層状性より $Q\subseteq R$ または $R\subseteq Q$。
  5. $Q\subseteq R$ なら $\operatorname{cl}Q\subseteq\operatorname{cl}R\subseteq\operatorname{cl}B'$ なので、ステップ 2 より $A\cap\operatorname{cl}B'\ne\emptyset$。$R\subseteq Q$ なら同じく $\operatorname{cl}R\subseteq\operatorname{cl}Q\subseteq\operatorname{cl}B$ で $A'\cap\operatorname{cl}B\ne\emptyset$。
  6. 「とくに」の部分は、$\mathcal B_x$ をその近傍基とし、$A=\{x\}$、$A'=\{y\}$ とすればよい。∎

### D-L2
- 主張: $X$ を距離化可能空間（空を許す）とする。層状な開集合族 $\mathcal T$ があって、全ての閉集合 $F$ と全ての開集合 $V\supseteq F$ に対し、$F\subseteq B\subseteq V$ となる $F$-適合な開集合 $B$ がある。したがって $X$ は (W) 基を持つ。
- 依存: D-L1
- 証明: $X$ の位相を与える距離 $d$ を固定する。
  1. $n\in\mathbb N$ について帰納的に、空でない開集合の族 $\mathcal P_n$ で次を満たすものを作る：局所有限、互いに素、和集合が稠密、各元の直径 $\le 2^{-n}$、$n\ge1$ なら各元は $\mathcal P_{n-1}$ のある元に含まれる。
  2. 距離化可能空間はパラコンパクトである [標準: Stone の定理]。半径 $2^{-n-1}$ の開球による被覆の局所有限開細分 $\{U_\alpha\}_{\alpha<\kappa}$ を整列して取り、$W_\alpha:=U_\alpha\setminus\operatorname{cl}\bigcup_{\beta<\alpha}U_\beta$ とする。$W_\alpha$ は開、互いに素、局所有限で、直径 $\le2^{-n}$。
  3. $\bigcup_\alpha W_\alpha$ は稠密である：$z\in X$ に対し、$z\in\operatorname{cl}U_\alpha$ となる最小の $\alpha$ を取る（$z$ を含む $U_\alpha$ があるので存在する）。局所有限性より $\operatorname{cl}\bigcup_{\beta<\alpha}U_\beta=\bigcup_{\beta<\alpha}\operatorname{cl}U_\beta$ で、これは $z$ を含まない閉集合である。よって $z$ の十分小さい開近傍はこれと交わらず $U_\alpha$ と交わるので、$W_\alpha$ と交わる。
  4. $n=0$ では $\mathcal P_0:=\{W_\alpha\ne\emptyset\}$。$n\ge1$ では $\mathcal P_n:=\{W_\alpha\cap P\ne\emptyset: P\in\mathcal P_{n-1}\}$。互いに素と局所有限は二つの族の性質から出る。和集合は二つの稠密開集合の交わりなので稠密である。
  5. $\mathcal T:=\bigcup_n\mathcal P_n$ は層状である：$Q\in\mathcal P_n$、$R\in\mathcal P_m$、$n\le m$、$Q\cap R\ne\emptyset$ とする。ステップ 1 の入れ子性より $R\subseteq R'$ となる $R'\in\mathcal P_n$ がある（$n=m$ なら $R'=R$）。$Q\cap R'\ne\emptyset$ と互いに素から $Q=R'$、よって $R\subseteq Q$。
  6. $F,V$ を与える。$x\in F$ ごとに、開球 $U(x,3\cdot2^{-n_x})\subseteq V$ となる $n_x$ を取る。$\mathcal P_{n_x}$ の局所有限性より、$x$ の開近傍 $N_x$ で、$N_x$ と交わる $Q\in\mathcal P_{n_x}$ は全て $x\in\operatorname{cl}Q$ となるものがある（有限個にしか交わらない近傍から、$x\notin\operatorname{cl}Q$ である有限個の $\operatorname{cl}Q$ を除く）。
  7. $\mathcal S_x:=\{Q\in\mathcal P_{n_x}:x\in\operatorname{cl}Q\}$ とする。直径の条件より各 $Q\in\mathcal S_x$ は $U(x,3\cdot2^{-n_x})\subseteq V$ に含まれる。$\bigcup\mathcal P_{n_x}$ の稠密性と $N_x$ の取り方より $N_x\subseteq\operatorname{cl}\bigcup\mathcal S_x$。
  8. $B:=\bigcup_{x\in F}\Big(\bigcup\mathcal S_x\ \cup\ (N_x\cap U(x,2^{-n_x}))\Big)$ とおく。$B$ は開で $F\subseteq B\subseteq V$。$\mathcal S_x$ の各元は $B$ に含まれ、閉包が $F$ と交わり、$\mathcal T$ に属する。ステップ 7 より $B\subseteq\operatorname{cl}\bigcup_{x\in F}\bigcup\mathcal S_x$ なので、$B$ は $F$-適合である。$F=\emptyset$ なら $B=\emptyset$。
  9. 最後の主張：$F=\{x\}$ とすると D-L1 の仮定が満たされる。∎

### D-L3
- 主張: $M$ を距離化可能空間、$f:M\to Y$ を連続な閉全射で既約（$M$ の真の閉部分集合 $C$ は $f(C)\ne Y$）とする。このとき $Y$ は (W) 基を持つ。
- 依存: D-L1, D-L2
- 証明:
  1. $M$ は $T_1$ で $f$ は閉全射だから $Y$ は $T_1$。よって $F_y:=f^{-1}(y)$ は閉集合である。
  2. 開集合 $W\subseteq M$ に対し $f^\#W:=Y\setminus f(M\setminus W)$ とおく。これは開集合である。
  3. $f(\operatorname{cl}W)\subseteq\operatorname{cl}f^\#W$ である：$p\in\operatorname{cl}W$、$O$ を $f(p)$ の開近傍とする。$G:=f^{-1}(O)\cap W$ は空でない開集合。既約性より $f(M\setminus G)\ne Y$ なので $f^\#G\ne\emptyset$。全射性より $f^\#G\subseteq O\cap f^\#W$。
  4. D-L2 の $\mathcal T$ を取り、$\mathcal B_y:=\{f^\#B: B\text{ は }F_y\text{-適合な開集合で }F_y\subseteq B\}$ とする。各元は開で $y$ を含む。
  5. 近傍基性：$y\in V$（$V$ 開）なら D-L2 より $F_y\subseteq B\subseteq f^{-1}V$ となる適合な $B$ があり、全射性より $f^\#B\subseteq V$。
  6. (W)：$z\in f^\#B\cap f^\#B'$（$f^\#B\in\mathcal B_y$、$f^\#B'\in\mathcal B_{y'}$）とする。全射性より $f(p)=z$ となる $p$ があり、$p\in B\cap B'$。D-L1 より $F_y\cap\operatorname{cl}B'\ne\emptyset$ または $F_{y'}\cap\operatorname{cl}B\ne\emptyset$。前者なら $y\in f(\operatorname{cl}B')\subseteq\operatorname{cl}f^\#B'$（ステップ 3）。後者も同じ理由で $y'\in\operatorname{cl}f^\#B$。∎

### D-L4（D-L3 が距離化可能な場合を超えること）
- 主張: $H:=\mathbb R^2$、$L:=\mathbb R\times\{0\}$ とし、$Y:=H/L$（$L$ を 1 点 $*$ に潰した商空間）とする。$Y$ は (W) 基を持ち、点 $*$ で第一可算でなく、$\sigma$-閉離散でない（点集合が可算個の閉離散集合の和でない）。
- 依存: D-L3
- 証明:
  1. 商写像 $q$ は閉写像である：閉集合 $C$ の飽和は $C$ か $C\cup L$ で、どちらも閉。
  2. 既約である：$C\subsetneq H$ が閉なら、$H\setminus C$ は空でない開集合で $L$ に含まれないので、$p\in(H\setminus C)\setminus L$ がある。$q^{-1}q(p)=\{p\}$ だから $q(p)\notin q(C)$。よって D-L3 が使える。
  3. 第一可算でない：$*$ の近傍の列 $O_k$ を与える。$q^{-1}O_k$ は $(k,0)$ を含む開集合なので、$0<t_k$ で $(k,t_k)\in q^{-1}O_k$ となるものがある。$\{(k,t_k):k\in\mathbb N\}$ は $H$ の閉離散集合で $L$ と交わらない。その補集合 $G$ は $L$ を含む開集合で、$q(G)$ は $*$ の開近傍だがどの $O_k$ も含まない。
  4. $\sigma$-閉離散でない：$Y\setminus\{*\}$ は $H\setminus L$ と同相で第二可算だから、その中の離散部分集合は可算である。$Y\setminus\{*\}$ は非可算なので、可算個の閉離散集合の和にならない。∎

### D-L5
- 主張: $X$ を $M_3$ 空間で $M_1$ でもあるとし、$X=\bigcup_{n\in\mathbb N}D_n$（各 $D_n$ は $X$ の閉離散部分集合、空を許す）とする。このとき $X$ は (W) 基を持つ。とくに可算な $M_3$ 空間は全て (W) 基を持つ。
- 依存: [L-0021], [L-0025], [L-0026], [L-0281], [L-0403]
- 証明:
  1. 閉離散集合の部分集合は閉離散なので、$D_n$ は互いに素としてよい。
  2. [L-0281](1) より $X$ の各点 $x$ は単一 CP 開近傍基 $\mathcal U_x$ を持つ。
  3. $x\in D_n$ に開近傍 $G_x$ を、$\{G_x\}_{x\in D_n}$ が局所有限かつ互いに素になるように取る。[L-0025](b) で局所有限な開膨張 $\{G'_x\}$ を取る。$V_x:=X\setminus(D_n\setminus\{x\})$ は開で、[L-0403] の $H$ を使い $G_x:=G'_x\cap H(x,V_x)$ とする。$x\ne y$ で $G_x\cap G_y\ne\emptyset$ なら [L-0403](iii) より $y\in V_x$ または $x\in V_y$ となり矛盾する。
  4. $n$ について帰納的に $\mathcal B_x$（$x\in D_n$）を定め、$\mathcal A_n:=\bigcup_{x\in D_n}\mathcal B_x$ とおく。
     $$Z_x:=\bigcup_{m<n}\operatorname{cl}\bigcup\{U'\in\mathcal A_m: x\notin\operatorname{cl}U'\},\qquad\mathcal B_x:=\{U\in\mathcal U_x: U\subseteq G_x\setminus Z_x\}.$$
  5. $m<n$ の $\mathcal A_m$ は CP である：各 $\mathcal B_y$ は $\mathcal U_y$ の部分族なので CP で、元は $G_y$ に含まれるから [L-0026](a) が使える。
  6. よって $x\notin Z_x$（CP 性より閉包は各 $\operatorname{cl}U'$ の和）。$Z_x$ は閉なので $G_x\setminus Z_x$ は $x$ の開近傍で、$\mathcal B_x$ は $x$ の開近傍基である。
  7. (W)：$x\in D_n$、$y\in D_m$、$U\in\mathcal B_x$、$U'\in\mathcal B_y$、$U\cap U'\ne\emptyset$、対称性より $m\le n$。$m=n$ で $x\ne y$ なら $G_x\cap G_y=\emptyset$ に反するので $x=y$ であり、$x\in U'\subseteq\operatorname{cl}U'$。$m<n$ で $x\notin\operatorname{cl}U'$ とすると $U'\subseteq Z_x$ だが $U\cap Z_x=\emptyset$ に反する。よって $x\in\operatorname{cl}U'$。
  8. 可算の場合：$X$ が可算な $M_3$ なら [L-0021] と [L-0002] より $M_1$ であり、点は可算個で $T_1$ だから一点集合の $D_n$ に分かれる。∎

### D-L6
- 主張: $E=C_k(\mathbb P,\mathbb R)$ には、層状な開集合族で $\pi$-基（全ての空でない開集合が、族の空でない元を含む）となるものがない。したがって、層状な開集合族 $\mathcal T$ であって $E$ の各点 $x$ が $\{x\}$-適合な開近傍基を持つものはない（D-L1 の「とくに」の仮定は、どの $\mathcal T$ でも満たされない）。
- 依存: [L-0030], [L-0047]
- 証明:
  1. $\mathcal T$ を層状な $\pi$-基とし、空元を除く。[L-0030](2) より $E$ は可算ネットワーク $\mathcal N$ を持つ。
  2. 空でない $N\in\mathcal N$ に対し $\mathcal C_N:=\{Q\in\mathcal T:N\subseteq Q\}$ は、層状性より包含に関する鎖である。各 $Q\in\mathcal T$ は点を含み、ネットワーク性よりある空でない $N$ を含む。よって $\mathcal T=\bigcup_N\mathcal C_N$。
  3. 開集合の鎖 $\mathcal C$ には、可算な $\mathcal D\subseteq\mathcal C$ で「各 $Q\in\mathcal C$ がある $D\in\mathcal D$ を含む」ものがある。$\mathcal C=\emptyset$ なら自明。$S:=\bigcup_{Q\in\mathcal C}(E\setminus Q)$ とする。可算ネットワークを持つ空間は遺伝的可分なので [標準]、可算な $S_0\subseteq S$ で $S\subseteq\operatorname{cl}S_0$ となるものがある。各 $s\in S_0$ に $s\notin Q_s$ となる $Q_s\in\mathcal C$ を選ぶ。ある $Q^*\in\mathcal C$ がどの $Q_s$ も含まないなら、鎖なので全ての $s$ で $Q^*\subseteq Q_s$。よって閉集合 $E\setminus Q^*$ は $S_0$ を含み、従って $S$ を含むので、$Q^*$ は $\mathcal C$ の最小元である。このときは $\mathcal D=\{Q^*\}$、そうでなければ $\mathcal D=\{Q_s:s\in S_0\}$ とする（$S_0=\emptyset$ なら $S=\emptyset$ で全 $Q=E$ なので $\mathcal D=\mathcal C$）。
  4. 各 $\mathcal C_N$ に可算な $\mathcal D_N$ を取ると、$\bigcup_N\mathcal D_N$ は $E$ の可算 $\pi$-基 $\{P_k\}$ になる。
  5. $E$ は位相群である [標準: $C_k$ は位相線形空間]。$0$ の開近傍 $U$ に対し開近傍 $V$ を $V-V\subseteq U$ と取り、$P_k\subseteq V$ とすると、$P_k-P_k$ は $0$ の開近傍で $U$ に含まれる。よって $E$ は $0$ で第一可算となり、[L-0047](2) に反する。
  6. 後半：各点が $\{x\}$-適合な近傍基を持てば、空でない開 $V$ と $x\in V$ に対し適合な $B$（$x\in B\subseteq V$）があり、$B\ne\emptyset$ は適合性より空でない $Q\in\mathcal T$（$Q\subseteq B$）を含む。よって $\mathcal T$ は $\pi$-基となり、前半に反する。∎

## 目標の証明（または反例）
目標は証明も反証もしていない。今回分かったことを標的ごとに分けて書く。

- **中間 (P3-M)**：未決。D-L1 の方法は $E$ には適用できない（D-L6）。D-L5 の仮定も [L-0047] により $E$ では満たされない（$E$ は非 $\sigma$-離散）。
- **最終**：未決。(W) 基を持たない $M_3$ 空間があるとすれば、次のどれにも当たらない：距離化可能空間の閉既約像 (D-L3)、$\sigma$-閉離散な $M_1$ の $M_3$ 空間 (D-L5)、可算 $M_3$ 空間 (D-L5)。また非 $M_1$ の $M_3$ は [L-0427] により (W) 基を持たないが、そのような空間は構成していない。
- ブリーフィングの小問 3（全点に単一 CP 開近傍基があることと (W) の差）：$\sigma$-閉離散な $M_3$ 空間では差がない（D-L5 と [L-0427]）。一般の場合は分からない。

閉既約とは限らない閉像（Lašnev 空間一般）について：「距離化可能空間の閉像は、距離化可能空間の閉既約像として表せる」という Lašnev の定理 [文献: Lašnev 1965] [要確認]（原論文は未読）を**仮定**すれば、D-L3 により全ての Lašnev 空間が (W) 基を持つ。この系は仮定付きであり、上の D-L1〜D-L6 はこの仮定を使わない。

## 行き詰まった箇所
$E$ の (W) 性。必要で示せなかったのは次のどちらかである。

- (肯定側) $E$ の各点 $f$ に開近傍基 $\mathcal B_f$ を与え、(W) を満たすこと。
- (否定側) $E$ の任意の開近傍基の割当に対し、(W) を破る $f,g$ があることを示す不変量。

否定側について一つ言い換えを記す。$x$ を固定し、他の点 $y$ に $x\notin\operatorname{cl}C_y$ となる開近傍 $C_y$ を一つずつ与える。このとき (W) は、$x$ の基の元 $B$ に「$C_y\cap B\ne\emptyset$（$C_y$ が $y$ の基の元のとき）ならば $y\in\operatorname{cl}B$」を要求する。一点 $x$ だけに関するこの要求は、$x$ の CP 開近傍基があれば満たせる（D-L5 ステップ 6 と同じ閉包の計算）。$E$ の全点はそのような基を持つ [L-0269] ので、この草稿の方法では、障害は非可算個の点の基を同時に両立させる段にある、というところまでしか絞れなかった。

D-L1 の開いたタイルの代わりに、開でない層状族（各 $z\in B$ を含み $x$ に接するタイルで $B$ を覆う形）を使えるかは調べていない。D-L6 の証明は開集合であることを使っているので、その形には及ばない。

## 探索の記録
- 平行移動不変な基 $f+U$：$\mathbb R$ ですら $U+V\subseteq\operatorname{cl}U\cup\operatorname{cl}V$ が有界な $U,V$ で破れる（例 $U=V=(-1,1)$）。非有界な選び方は近傍基にならないので、$\mathbb R$ では使えない。$E$ での平行移動型については何も示していない。
- $E$ に二進区間型のタイル（コンパクト集合上で値を区切る）を入れる案：異なるコンパクト集合のタイルが入れ子にならない。調べた結果、D-L6 によりどの層状な開族でも同じ用途には使えないと分かった。
- $\mathbb R$ の二進区間の構成 [L-0429] を距離化可能空間へ一般化：成功 (D-L2)。閉集合の近傍にも適用できる形にしたことで D-L3 が出た。

## 形式化メモ
- D-L1 は位相の基本事項だけで書ける。`IsOpen`、`closure`、`Set.Nonempty`、開集合が閉包に交われば集合に交わること（`mem_closure_iff`）。
- D-L2 はパラコンパクト性と整列順序が必要。距離化可能空間のパラコンパクト性は Mathlib にあると記憶するが、宣言名は未確認。
- D-L6 は可算ネットワークから遺伝的可分、位相群の平行移動が要点。`SecondCountableTopology` ではなくネットワークを使う点に注意。
