# 草稿 R29-P3

## 結果の分類
失敗報告（部分結果つき）

標的「$A(E)$ は $M_1$ でない」は、証明も反証もできなかった。代わりに次を示した（いずれも草稿、未検証）。
- [D-L1] 任意の空間 $X$ で、$A(X)$ の $0$ の開近傍基を、対角線の開近傍の列 $W=(W_i)$ から作る集合 $U(W)$ で書き下した（$U(W)$ は開）。
- [D-L3]・[D-L4] $A(E)$ は第一類空間で、$F_\sigma$-距離化可能でも $k_\omega$ でも第一可算でもない。そのため、ブリーフィングの一覧の補題のうち [L-0236](3)、[L-0358](3)、[L-0357] は、$A(E)$ が $M_1$ かどうかを決めない（各補題について理由を書いた）。
- [D-L6] 台が 2 点以下で次数が $0$ の層 $T_0:=S_{\le2}\cap\deg^{-1}(0)$ は $A(E)$ の閉集合で、$M_1$ であり、$0$ は $T_0$ で単一 CP 開近傍基を持つ（[L-0261](2a) を使う）。
- [D-L7] 自然な候補族 $\{U(W):W\in\mathcal O^{\mathbb N}\}$（$\mathcal O$ は $\Delta_E$ の CP 開外開基）は、$\mathcal O$ の選び方によっては CP にならない。壊れるのは**項数 2 の段**で、中間の点が打ち消し合い、その点が無限遠に逃げる具体的な列で起きる。同じ構成は $\mathbb R^2$ でもそのまま通るので、この壊れ方は非 $M_1$ 性の根拠にならない。

## 目標（明示形）と SPEC との関係
**記号。** $\mathbb P=\mathbb N^{\mathbb N}$、$E:=C_k(\mathbb P,\mathbb R)$（コンパクト開位相）。空間 $X$ に対し、$A_a(X)$ を集合 $X$ 上の自由 Abel 群、$\eta:X\to A_a(X)$ を標準的な写像とする。$A(X)=(A_a(X),\tau_A)$ で、$\tau_A$ は「$\eta$ を連続にする群位相のうち最も細かいもの」とする（[D-L1](4) で、これがブリーフィングの普遍性による定義と同じ群を与えることを示す）。$X$ の点 $x$ と群の元 $\eta(x)$ は同じ文字で書く。$E$ の零関数（$E$ の点）は $o$ と書き、群の単位元 $0$ と区別する。

**目標（ブリーフィング）。** $A(E)$ は `Proj.IsM1` を満たさない。
$A(E)$ が $M_3$ であること（Sipacheva 1993、以下 (S93)）を仮定すると、[L-0281](1)・[L-0192](1) より、目標は「$0\notin C_{\mathrm{CP}}(A(E))$」とも「$A_H(A(E))=\emptyset$」とも同値になる（[D-L5]）。

**SPEC との関係。** 目標と (S93) がともに成り立てば、$A(E)$ は否定命題 $(\neg P)$ の証人になる。この草稿は目標を決めておらず、SPEC の主張には寄与しない。得た部分結果は途中の補題で、主張は $A(E)$ と、一般の空間 $X$ 上の $A(X)$ についてのものである。

## 概略（5〜10行）
1. 任意の空間 $X$ で、$0$ の開近傍基は $U(W)=\bigcup_n\sum_{i\le n}W_i^{\pm}$（$W_i$ は対角線の開近傍、$W^{\pm}=\{a-b:(a,b)\in W\cup W^{-1}\}$）で与えられる。普遍性もここから出る（[D-L1]）。
2. 元 $x-y$ が有限和 $\sum(a_s-b_s)$ で書けることは、「辺 $a_s\to b_s$ をたどる $x$ から $y$ への道」で言い換えられる（[D-L2]、Euler の議論）。閉包は $\operatorname{cl}S=\bigcap_W(S+U(W))$ なので、閉包の判定は有限の道の存在に帰着する。
3. 台の大きさが $n$ 以下の元の集合 $S_{\le n}$ は閉で、内部が空なので、$A(E)$ は第一類。$E$ は $A(E)$ の閉部分空間（[D-L3]）。これで既知の型と一覧の補題を1つずつ確かめた（[D-L4]・[D-L5]）。
4. $T_0=S_{\le2}\cap\deg^{-1}(0)$ は、$\mathbb N_{\ge1}\times E\times E$ の閉集合 $\mathbb N_{\ge1}\times\Delta$ を 1 点につぶした商と同相になる。そのため [L-0261](2a) により $M_1$ になる（[D-L6]）。ここで $E$ のパラコンパクト性を使う。
5. 台が 3 点以上の層では、退化した配置が $0$ ではなく低い層に落ちるので、1 点につぶす商にならず、4 の方法は止まる。さらに、$0$ の開近傍はどれも全ての層にまたがる（[D-L3](2)）。
6. 自然な族 $\{U(W)\}$ は、2 項の和 $(x_i-p_i)+(p_i-r)$（$p_i$ は無限遠に逃げる）で CP 性が壊れる。この例は $\mathbb R^2$ でも同じに作れる（[D-L7]）。

## 補題と証明

### D-L1（$A(X)$ の $0$ の開近傍基。$X$ は任意の空でない位相空間）
- 主張: $\mathcal W(X)$ を、$X\times X$ の対角線 $\Delta_X$ を含む開集合の列 $W=(W_i)_{i\ge1}$ の全体とする。$R\subseteq X\times X$ に対し $R^{\pm}:=\{\eta(a)-\eta(b):(a,b)\in R\cup R^{-1}\}\subseteq A_a(X)$、
$$U(W):=\bigcup_{n\ge1}\bigl(W_1^{\pm}+W_2^{\pm}+\dots+W_n^{\pm}\bigr)$$
とおく。$\mathcal N:=\{U(W):W\in\mathcal W(X)\}$ とする。
 (1) $\mathcal N$ を $0$ の近傍基とする群位相 $\tau_T$ が $A_a(X)$ 上にあり、各 $U(W)$ は $\tau_T$ で開である。
 (2) $\eta:X\to(A_a(X),\tau_T)$ は連続である。
 (3) $H$ を Abel 位相群（分離公理は仮定しない）、$f:X\to H$ を連続写像とすると、$f$ を延ばす準同型 $\hat f:A_a(X)\to H$ は $\tau_T$ について連続である。とくに $\tau_T=\tau_A$（$\eta$ を連続にする群位相のうち最も細かいもの）である。
 (4) 位相群 $G$ が $X$ を部分空間として含み、「$X$ から任意の Abel 位相群への連続写像は、連続準同型 $G\to H$ に一意に延びる」を満たすなら、包含 $X\subseteq G$ を延ばす準同型 $(A_a(X),\tau_T)\to G$ は位相群の同型である（ブリーフィングの定義と同じ群になる）。ただし、$(A_a(X),\tau_T)$ が $X$ を部分空間として含むことは (4) では仮定する。$X$ が Tychonoff なら [D-L3](0) で示す。
 (5) $\mathcal O$ を $\Delta_X$ の開外開基（$\Delta_X$ を含む開集合の族で、$\Delta_X$ を含む任意の開集合がある元を含むもの）とすると、$\{U(W):W\in\mathcal O^{\mathbb N}\}$ も $0$ の近傍基である。
- 依存: [標準: Abel 群上の部分集合族 $\mathcal N$ が、$0$ を含む集合からなるフィルター基で、(a) $\forall U\,\exists V\in\mathcal N:\ V+V\subseteq U$、(b) $\forall U\,\exists V:\ -V\subseteq U$ を満たせば、$\mathcal N$ を $0$ の近傍基とする群位相がただ1つある。文献: Arhangel'skii–Tkachenko 2008, *Topological Groups and Related Structures*, Thm 1.3.12 [要確認]]
- 証明:
 1. （$0\in U(W)$）$X\ne\emptyset$ なので、$z\in X$ をとると $(z,z)\in W_1$、$0=z-z\in W_1^{\pm}$。また、どの $W_k^{\pm}$ も $0$ を含む。
 2. （フィルター基）$W,W'\in\mathcal W(X)$ に対し $W\wedge W':=(W_i\cap W'_i)_i\in\mathcal W(X)$（開集合の有限個の共通部分）で、$(W_i\cap W'_i)^{\pm}\subseteq W_i^{\pm}\cap W_i'^{\pm}$ より $U(W\wedge W')\subseteq U(W)\cap U(W')$。
 3. （(a)）$W'_i:=W_{2i-1}\cap W_{2i}$ とおく。$g=\sum_{i\le n}a_i$、$h=\sum_{i\le m}b_i$（$a_i,b_i\in W_i'^{\pm}$）なら、$a_i$ を番号 $2i-1$、$b_i$ を番号 $2i$ に置き、使わない番号には $0\in W_k^{\pm}$（ステップ 1）を置く。すると $g+h\in\sum_{k\le 2\max(n,m)}W_k^{\pm}\subseteq U(W)$。
 4. （(b)）$R^{\pm}=-R^{\pm}$ なので $-U(W)=U(W)$。
 5. （群位相）2–4 と [標準: 上記] より、$\tau_T$ がある。
 6. （$U(W)$ が開）$g\in U(W)$ をとり、$g\in\sum_{i\le n}W_i^{\pm}$ とする。$W^{[n]}:=(W_{n+1},W_{n+2},\dots)$ とおくと、$g+\sum_{j\le m}W_{n+j}^{\pm}\subseteq\sum_{i\le n+m}W_i^{\pm}$ なので $g+U(W^{[n]})\subseteq U(W)$。よって $U(W)$ は各点の近傍で、開である。(1) が示された。
 7. （(2)）$x\in X$ と $W$ をとる。$W_1$ は開で $(x,x)$ を含むので、開集合 $V\ni x$ で $V\times V\subseteq W_1$ となるものがある。$y\in V$ なら $y-x\in W_1^{\pm}\subseteq U(W)$。よって $\eta(V)\subseteq\eta(x)+U(W)$。
 8. （(3)：近傍の列）$O$ を $H$ の $0$ の近傍とする。$H$ の $0$ の対称な開近傍 $O_k$（$k\ge1$）を、$O_1\subseteq O$、$O_{k+1}+O_{k+1}\subseteq O_k$ となるようにとる。$O_k+O_{k+1}+\dots+O_n\subseteq O_{k-1}$（$2\le k\le n$）を $k$ について下向きに示す：$k=n$ では $O_n\subseteq O_n+O_n\subseteq O_{n-1}$（$0\in O_n$）。$k+1$ で成り立てば、$O_k+(O_{k+1}+\dots+O_n)\subseteq O_k+O_k\subseteq O_{k-1}$。よって $\sum_{k=2}^{n+1}O_k\subseteq O_1\subseteq O$（全ての $n$）。
 9. （(3)：結論）$W_i:=\{(x,y):f(x)-f(y)\in O_{i+1}\}$ とおく。$(x,y)\mapsto f(x)-f(y)$ は連続なので $W_i$ は開で、$\Delta_X$ を含み、対称である。$\hat f(W_i^{\pm})\subseteq O_{i+1}$ なので、8 より $\hat f(U(W))\subseteq O$。準同型は $0$ で連続なら連続である [標準]。
 10. （$\tau_T=\tau_A$）2 で $\tau_T$ は $\eta$ を連続にする群位相なので、$\tau_T\subseteq\tau_A$（$\tau_A$ の最大性）。逆に、$\tau'$ を $\eta$ を連続にする任意の群位相とし、9 を $H=(A_a(X),\tau')$、$f=\eta$ に使う。$\hat f=\mathrm{id}$ なので、$\tau'$ の $0$ の近傍はどれもある $U(W)$ を含み、平行移動で $\tau'\subseteq\tau_T$。よって $\tau_T$ は最大で、$\tau_A$ の存在もここから出る。
 11. （(4)）$\iota:X\to G$ を包含、$\psi:(A_a(X),\tau_T)\to G$ を (3) による連続準同型（$\psi\circ\eta=\iota$）とする。$G$ の性質より、$\eta:X\to(A_a(X),\tau_T)$ は連続準同型 $\varphi:G\to A_a(X)$ に延びる。$\varphi\circ\psi$ は生成元上で恒等なので恒等写像。$\psi\circ\varphi:G\to G$ は $\iota$ を延ばす連続準同型で、$\mathrm{id}_G$ もそうなので、一意性より $\psi\circ\varphi=\mathrm{id}_G$。
 12. （(5)）$W\in\mathcal W(X)$ に対し、$O_i\in\mathcal O$ を $O_i\subseteq W_i\cap W_i^{-1}$ ととる（$W_i\cap W_i^{-1}$ は $\Delta_X$ を含む開集合）。$O_i\cup O_i^{-1}\subseteq W_i$ なので $O_i^{\pm}\subseteq W_i^{\pm}$、$U((O_i))\subseteq U(W)$。∎

（注：(1)–(3) は $X$ のパラコンパクト性を使わない。ブリーフィングの「まだ答えの出ていない問い 1」への答えは、近傍基を書くこと自体には $E$ の性質は要らない、である。パラコンパクト性は [D-L6] で、合成の制御に初めて使う。）

### D-L2（道の補題と閉包の判定）
- 主張: $X$ を空でない空間とする。
 (1) $x\ne y$ を $X$ の点、$(a_s,b_s)_{s=1}^L$ を $X\times X$ の有限列とし、$A_a(X)$ で $n(x-y)=\sum_{s\le L}(a_s-b_s)$（$n\ge1$）とする。このとき、$\{1,\dots,L\}$ の互いに素な部分集合 $\Sigma_1,\dots,\Sigma_n$ と、各 $\Sigma_k$ の並べ方 $s^k_1,\dots,s^k_{L_k}$ で、$a_{s^k_1}=x$、$b_{s^k_l}=a_{s^k_{l+1}}$、$b_{s^k_{L_k}}=y$ となるものがある（$n$ 本の、辺を共有しない $x$ から $y$ への道）。
 (2) 任意の位相群 $G$ と $S\subseteq G$、$0$ の対称な近傍からなる近傍基 $\mathcal N$ に対し、$\operatorname{cl}S=\bigcap_{V\in\mathcal N}(S+V)$。
- 依存: なし（自己完結）
- 証明:
 1. 頂点を $X$ の点、辺を $s$（$a_s\to b_s$ の向き）とする有限の有向多重グラフ $\Gamma$ を考える。$A_a(X)$ は $X$ 上の自由 Abel 群なので、点 $v$ の係数を比べると、$\mathrm{out}(v)-\mathrm{in}(v)=n[v=x]-n[v=y]$（自己ループ $a_s=b_s$ は両辺に $1$ ずつ数える）。
 2. $n\ge1$ なら、$x$ から始めて、未使用の辺を 1 本ずつたどる。$x,y$ 以外の点 $v$ に入ったとき、$v$ で使った入る辺の数は使った出る辺の数より 1 多く、$\mathrm{out}(v)=\mathrm{in}(v)$ なので、未使用の出る辺がある。$x$ に戻ったときは、$\mathrm{out}(x)=\mathrm{in}(x)+n>\mathrm{in}(x)$ なので、未使用の出る辺がある。辺は有限個なので、歩みは $y$ で止まる。その辺の集合を $\Sigma_1$ とする。
 3. $\Sigma_1$ を取り除くと、残りのグラフは 1 の等式を $n-1$ で満たす。帰納法で $\Sigma_2,\dots,\Sigma_n$ を得る。(1) が示された。
 4. （(2)）$g\in\operatorname{cl}S$ ⟺ 全ての $V\in\mathcal N$ で $(g+V)\cap S\ne\emptyset$ ⟺ $g\in S-V=S+V$（$V=-V$）。∎

### D-L3（層 $S_{\le n}$ と、$E$ の閉埋め込み。$X$ は Tychonoff）
- 主張: $X$ を空でない Tychonoff 空間とする。$g\in A_a(X)$ の既約表示 $g=\sum_{i\le m}n_ix_i$（$x_i$ は相異なり、$n_i\in\mathbb Z\setminus\{0\}$）に対し、$\operatorname{supp}g:=\{x_1,\dots,x_m\}$、$\deg g:=\sum_in_i$、$S_{\le n}:=\{g:|\operatorname{supp}g|\le n\}$ とおく。
 (0) $A(X)$ は Hausdorff で、$\eta$ は位相的埋め込み、$\eta(X)$ は閉である。
 (1) 各 $S_{\le n}$ は閉、$\deg:A(X)\to\mathbb Z$ は連続（各 $\deg^{-1}(d)$ は開かつ閉）である。
 (2) $X$ が孤立点を持たなければ、各 $S_{\le n}$ の内部は空で、$A(X)=\bigcup_nS_{\le n}$ は第一類空間である。とくに、$A(X)$ の空でない開集合は、どの $S_{\le n}$ にも含まれない。
- 依存: [D-L1]、[標準: Tychonoff 空間の有限個の相異なる点は、互いに素な開集合で分離でき、各点に、その点で $1$、与えた開近傍の外で $0$ となる連続関数 $X\to[0,1]$ がある]
- 証明:
 1. （$\hat f$）$f\in C(X,\mathbb R)$ の延長 $\hat f:A(X)\to\mathbb R$ は連続準同型 [D-L1](3)。$\hat f(g)=\sum n_if(x_i)$。
 2. （Hausdorff）$g\ne0$ なら、$f(x_1)=1$、$f(x_i)=0$（$i\ge2$）となる $f$ をとると $\hat f(g)=n_1\ne0=\hat f(0)$。よって $\{0\}$ は閉。位相群で $\{0\}$ が閉なら Hausdorff [標準]。
 3. （埋め込み）$\eta$ は連続 [D-L1](2)。$x\in V$（$X$ の開集合）に、$f(x)=1$、$V$ の外で $f=0$ となる $f:X\to[0,1]$ をとると、$\{h:\hat f(h)>1/2\}\cap\eta(X)=\eta(\{y:f(y)>1/2\})\subseteq\eta(V)$。$\eta$ は単射なので、埋め込みである。
 4. （(1)：$S_{\le n}$ が閉）$|\operatorname{supp}g|=m>n$ とする。互いに素な開集合 $U_i\ni x_i$ と、$f_i(x_i)=1$、$U_i$ の外で $f_i=0$ となる $f_i$ をとる。$f_i(x_l)=0$（$l\ne i$）なので $\hat f_i(g)=n_i\ne0$。$N:=\bigcap_{i\le m}\hat f_i^{-1}(\mathbb R\setminus\{0\})$ は $g$ の開近傍である。$h\in N$ なら $\hat f_i(h)\ne0$ なので、$h$ は $U_i$ に台の点を持つ。$U_i$ は互いに素なので $|\operatorname{supp}h|\ge m>n$。よって $N\cap S_{\le n}=\emptyset$。
 5. （$\deg$）$f\equiv1$ なら $\hat f=\deg$ で、値は整数。$\deg^{-1}(d)=\deg^{-1}((d-\tfrac12,d+\tfrac12))$ は開かつ閉。
 6. （$\eta(X)$ が閉）$\eta(X)=\{g\in S_{\le1}:\deg g=1\}$：$|\operatorname{supp}g|\le1$、$\deg g=1$ なら $g=1\cdot x$。4・5 より閉。
 7. （(2)）$X$ は $T_1$ で孤立点を持たないので、空でない開集合は無限集合である（有限なら、ほかの点を除いた開集合が 1 点になる）。$S_{\le n}$ が空でない開集合を含むとすると、ある $g$ と $W\in\mathcal W(X)$ で $g+U(W)\subseteq S_{\le n}$（[D-L1](1)）。$M:=n+1$ とし、$i=1,\dots,M$ の順に、$a_i\notin F_i:=\operatorname{supp}g\cup\{a_l,b_l:l<i\}$ をとり、$W_i\supseteq V\times V$ となる $a_i$ の開近傍 $V$ をとり、$b_i\in V\setminus(F_i\cup\{a_i\})$ をとる。$h:=\sum_{i\le M}(a_i-b_i)\in U(W)$ で、$2M$ 個の点 $a_i,b_i$ は相異なり $\operatorname{supp}g$ の外にあるので、$|\operatorname{supp}(g+h)|\ge2M>n$。これは矛盾である。$A(X)$ の元の台は有限なので $A(X)=\bigcup_nS_{\le n}$。4 と合わせて、第一類である。∎

### D-L4（$A(E)$ が既知の型に落ちるか）
- 主張:
 (0) $E\cong E\times E$（同相）。$E$ は孤立点を持たない Tychonoff 空間である。
 (1) $A(E)$ は第一類空間で、Baire 空間でない。
 (2) $A(E)$ は $F_\sigma$-距離化可能でない。
 (3) $A(E)$ は $\sigma$-コンパクトでない。とくに $k_\omega$ でない。
 (4) $A(E)$ は第一可算でない。
 (5) $A(E)$ が $k$-空間か、逐次空間か、$\mu$-空間かは、この草稿では確かめていない。
- 依存: [D-L3]、[X-0097]、[L-0269]、[L-0047]、[L-0039]
- 証明:
 1. （(0)）$h:\mathbb P\to\{0,1\}\times\mathbb P$、$h(x)=(x(0)\bmod2,\ (\lfloor x(0)/2\rfloor,x(1),x(2),\dots))$ は同相（座標ごとに連続な全単射で、逆も座標ごとに連続）。$C_k$ は定義域の同相で同相に移り、$C_k(\{0,1\}\times\mathbb P)\cong C_k(\mathbb P)\times C_k(\mathbb P)$（$f\mapsto(f(0,\cdot),f(1,\cdot))$。$\{0,1\}\times\mathbb P$ のコンパクト集合は $\{0,1\}\times K$（$K$ はコンパクト）に含まれるので、基本近傍が対応する）[標準]。$E$ は Hausdorff 位相線形空間なので Tychonoff [標準]。任意の $z$ に対し $z+\tfrac1k\mathbf 1\to z$（$z+\tfrac1k\mathbf 1\ne z$）なので、孤立点はない。
 2. （(1)）[D-L3](2) と 1 より第一類。空でない第一類空間は Baire でない（$A(E)\setminus S_{\le n}$ は稠密開集合で、共通部分は空）。
 3. （(2)）$A(E)$ が距離化可能な閉集合 $Y_k$ の可算和なら、閉部分空間 $E$（[D-L3](0)）は距離化可能な閉集合 $E\cap Y_k$ の可算和になり、[X-0097]（$E$ は $F_\sigma$-距離化可能でない）に反する。
 4. （(3)）$C_j:=[\langle j\rangle]$（$j\in\mathbb N$）は $\mathbb P$ の互いに素な開閉集合で、$\mathbb P$ を覆う。$\Theta:\mathbb R^{\mathbb N}\to E$、$\Theta(a)=\sum_ja_j\mathbf 1_{C_j}$ は連続（コンパクト集合は有限個の $C_j$ としか交わらない）。像は「各 $C_j$ 上で定数」な関数の全体で、各点評価の連続性から閉。逆写像は点 $\langle j\rangle^\frown0^\omega$ での評価なので連続。よって $\mathbb R^{\mathbb N}$ は $E$ の閉部分空間と同相、したがって $A(E)$ の閉部分空間と同相。$\mathbb R^{\mathbb N}$ は完備距離化可能（Baire）で、そのコンパクト集合は内部が空（$\mathbb R^{\mathbb N}$ は局所コンパクトでない）ので、$\sigma$-コンパクトでない。閉部分空間が $\sigma$-コンパクトでないので、$A(E)$ も $\sigma$-コンパクトでない。$k_\omega$ 空間は $\sigma$-コンパクト [標準: 定義から]。
 5. （(4)）$E$ が $o$ で第一可算と仮定し、基本近傍 $B(o;K_n,1/n)$ からなる可算近傍基をとる（[L-0047](2)）。$K_n\subseteq K_{b_n}$ となる $b_n$ をとり（[L-0039] の記法。コンパクト集合は座標ごとに有界）、$b(i):=b_i(i)+1$ とおく。$x\in K_b$ で $x(n)=b(n)$ となる点 $x$ は、どの $K_{b_n}$ にも入らない（$n$ 番目の座標が大きすぎる）。$B(o;K_n,1/n)\subseteq B(o;K_b,1)$ となる $n$ があるが、$x\in K_b\setminus K_n$ に対し、$K_n$ 上で $0$、$x$ で $2$ となる関数（$\mathbb P$ は距離化可能）は左辺に入り右辺に入らない。矛盾。$E$ は $A(E)$ の部分空間なので、$A(E)$ も第一可算でない。
 6. （(5)）$A(E)$ が $k$-空間（逐次空間、$\mu$-空間）なら、閉部分空間 $E$ も同じ性質を持つ。$E$ がこれらを持つかは確かめていない。$\mu$ については、Q-0029 (2b) が「$C_k(\mathbb P)$ が $\mu$ かは決着した文献が見つからない」と報告している。∎

### D-L5（一覧の補題との照合。(S93) を仮定）
- 主張: (S93)「$A(E)$ は $M_3$」を仮定する。
 (1) 次は同値：(i) $A(E)$ は $M_1$；(ii) $0\in C_{\mathrm{CP}}(A(E))$；(iii) $0\in A_H(A(E))$；(iv) 開集合の族 $\mathcal L=\bigcup_n\mathcal L_n$（各 $\mathcal L_n$ は CP）で、全ての $L$ が $0\in\operatorname{cl}L$ を満たし、全ての $W\in\mathcal W(E)$ に対し $L\subseteq U(W)$ となる $L\in\mathcal L$ があるものが存在する。
 (2) $A(E)$ が $M_1$ でなければ $K_H(A(E))=A(E)$。
 (3) [L-0236](3)、[L-0358](3)、[L-0357]、[L-0364]、[L-0159](2)、[L-0264](2) は、$A(E)$ が $M_1$ であることを導かない（理由は証明の中に 1 行ずつ書く）。
 (4) $S_{\le n}$（$n\in\mathbb N$）がどれも部分空間として (P★) を満たせば、$A(E)$ は $M_1$ である。
- 依存: [L-0281](1)、[L-0192](1)、[L-0286]、[L-0361](2)、[D-L1]、[D-L3]、[D-L4]
- 証明:
 1. （均質性）平行移動 $g\mapsto g+h$ は同相なので、$A(E)$ は均質である。
 2. （(1)）(i)⇔(ii)：[L-0281](1) と 1（$C_{\mathrm{CP}}$ は同相で保たれる）。(ii)⇒(iii)：定義から。(iii)⇒(i)：[L-0192](1)（均質で $A_H\ne\emptyset$）。(iii)⇔(iv)：[L-0286] と、$\{U(W)\}$ が $0$ の近傍基であること [D-L1](1)。
 3. （(2)）$K_H$ は同相で保たれるので、$K_H\ne\emptyset$ なら 1 より全体。$K_H\ne\emptyset$ は [L-0281](1)。
 4. （(3)）
 - [L-0236](3)：$A(E)$ は第一類（[D-L4](1)）なので、分岐 (a) に入り、結論はない。
 - [L-0358](3)：$\operatorname{cl}K_H$ は $\emptyset$ か $A(E)$（3）。$A(E)$ は Baire でない（[D-L4](1)）ので、Baire という仮定が成り立つのは $K_H=\emptyset$、すなわち $M_1$ のときだけである。
 - [L-0357]：$M_1$ でなければ $K_H=A(E)$ で、その証明（ステップ 1–5）から、$M_1$ な閉集合の局所有限族が $A(E)$ を覆うことはない。したがって仮定が成り立つのは $M_1$ のときだけである。$\{S_{\le n}\}$ は増大列なので、点有限でもない。
 - [L-0364]：結論に第一可算性を含むが、$A(E)$ は第一可算でない（[D-L4](4)）。
 - [L-0159](2)：$A(E)$ は $k_\omega$ でない（[D-L4](3)）。
 - [L-0264](2)：$A(E)$ は $F_\sigma$-距離化可能でない（[D-L4](2)）。
 - [L-0362](2)：仮定が成り立てば、部分空間 $E$ はパラコンパクトな $F_\sigma$-距離化可能空間の可算積に埋め込まれ、$\mu$-空間になる（因子は $F_\sigma$-距離化可能な $M_3$ 空間か距離化可能空間で、どちらもパラコンパクト [L-0025]）。$E$ が $\mu$ かは確かめていない（[D-L4](5)）ので、この補題が使えるかは分からない。
 - [L-0185](1)：$A(E)$ が逐次空間かを確かめていない（[D-L4](5)）。
 5. （(4)）$S_{\le n}$ は閉（[D-L3](1)）で $A(E)=\bigcup_nS_{\le n}$。[L-0361](2)。∎

### D-L6（台が 2 点以下で次数 0 の層は $M_1$）
- 主張: $T_0:=S_{\le2}\cap\deg^{-1}(0)=\{0\}\cup\{n(x-y):n\ge1,\ x\ne y\in E\}$ は $A(E)$ の閉集合で、部分空間として $M_1$ であり、$0$ は $T_0$ で単一 CP 開近傍基を持つ。同様に $S_{\le1}\cong\{\ast\}\sqcup(\mathbb Z\setminus\{0\})\times E$ も $M_1$ である。
- 依存: [D-L1]、[D-L2](1)、[D-L3]、[D-L4](0)、[L-0025](a)、[L-0269]、[L-0261](2a)、[L-0140](1)、[L-0006]、[標準: パラコンパクト Hausdorff 空間の開被覆は開星細分を持つ。文献: Engelking 1989, *General Topology*, Thm 5.1.12 [要確認]]
- 証明:
 1. （$T_0$ の形と閉性）$|\operatorname{supp}g|\le2$、$\deg g=0$ なら、$g=0$ か $g=n x+m y$（$n+m=0$）で、向きを替えて $n\ge1$ にできる。表示 $n(x-y)$（$n\ge1$、$x\ne y$）は一意である（自由性）。閉性は [D-L3](1)。
 2. （連鎖の補題）$O\subseteq E\times E$ を $\Delta_E$ を含む開集合とする。$E$ は $M_3$（[L-0269]、[L-0006]）なのでパラコンパクト（[L-0025](a)）で Hausdorff。主張：$\Delta_E$ を含む対称な開集合の列 $V_0\subseteq O$、$V_{k+1}\circ V_{k+1}\circ V_{k+1}\subseteq V_k$ がある。実際、$\Delta_E$ を含む開集合 $Q$ に対し、各 $x$ に $G_x\times G_x\subseteq Q$ となる開集合 $G_x\ni x$ をとり、$\{G_x\}$ の開星細分 $\mathcal V$ をとり、$V:=\bigcup_{H\in\mathcal V}H\times H$ とおくと、$V$ は対称で開、$\Delta_E$ を含み、$V\circ V\subseteq Q$（$(a,c),(c,b)\in V$ なら $a,b\in\operatorname{St}(c,\mathcal V)\subseteq G_x$）。これを 2 回使い、$V^3\subseteq V^4\subseteq Q$（$\Delta\subseteq V$）。$V_0:=O\cap O^{-1}$。
 3. （相異なる番号の合成）2 の列について、相異なる番号 $i_1,\dots,i_m\ge k+1$（順序は任意）の合成 $V_{i_1}\circ\dots\circ V_{i_m}\subseteq V_k$ を $m$ についての帰納法で示す。$m=1$：$V_i\subseteq V_{k+1}\subseteq V_{k+1}^3\subseteq V_k$（$V$ は減少）。$m\ge2$：最小の番号 $j=i_p$ の左右の合成 $L$、$R$（空なら $\Delta$）は番号 $\ge j+1$ で長さ $<m$ なので、帰納法の仮定（$k$ を $j$ に替える）で $L,R\subseteq V_j$。よって合成 $\subseteq V_j^3\subseteq V_{j-1}\subseteq V_k$（$j-1\ge k$）。
 4. （商との対応）$Z_0:=\mathbb N_{\ge1}\times E\times E$（$\mathbb N_{\ge1}$ は離散）、$F:=\mathbb N_{\ge1}\times\Delta_E$（空でない閉集合）、$Y_F:=Z_0/F$、$q:Z_0\to Y_F$ を [L-0140] の商とする。$\Phi(n,x,y):=n(x-y)$ は連続で $F$ 上 $0$ なので、連続な全単射 $\bar\Phi:Y_F\to T_0$ を induce する（1）。
 5. （$\bar\Phi^{-1}$ の $0$ での連続性）$G\ni p_F$ を $Y_F$ の開集合とすると、$q^{-1}(G)\cap(\{n\}\times E\times E)=\{n\}\times O_n$、$O_n\supseteq\Delta_E$ は開。各 $n$ に 2 の列 $V^{(n)}_k$ をとり（$O:=O_n$）、$W_i:=\bigcap_{n\le i}V^{(n)}_{i-n+1}$ とおく（対称な開集合で $\Delta_E$ を含む）。$h=n(x-y)\in U(W)\cap T_0$（$x\ne y$）とすると、$h=\sum_{i\le N}(a_i-b_i)$、$(a_i,b_i)\in W_i$。[D-L2](1) より、辺を共有しない $n$ 本の道があり、各道の番号集合は互いに素なので、最小番号が $n$ 以上の道が 1 本ある（相異なる $n$ 個の正整数の最大は $n$ 以上）。その道の番号 $i\ge n$ で $W_i\subseteq V^{(n)}_{i-n+1}$、番号 $i-n+1\ge1$ は相異なるので、3 より $(x,y)\in V^{(n)}_0\subseteq O_n$、$h\in\bar\Phi(G)$。よって $U(W)\cap T_0\subseteq\bar\Phi(G)$。
 6. （$\bar\Phi^{-1}$ の他の点での連続性）$T_0$ の有向点族 $h_\alpha\to n(x-y)$（$n\ge1$、$x\ne y$）をとる。$x$ の開近傍 $U'\not\ni y$ と、$\varphi(x)=1$、$U'$ の外で $0$ の $\varphi:E\to[0,1]$ をとると、$\hat\varphi(h_\alpha)\to n\ge1$ なので、十分先で $h_\alpha\ne0$。$h_\alpha=m_\alpha(a_\alpha-b_\alpha)$（$m_\alpha\ge1$）と書くと、$m_\alpha(\varphi(a_\alpha)-\varphi(b_\alpha))>0$ から $\varphi(a_\alpha)>0$、$a_\alpha\in U'$。同様に $y$ の側で $b_\alpha\to y$（$\hat\psi(h_\alpha)\to-n$）。さらに、$x$ の近くで $1$、$y$ の近くで $0$ の $f:E\to[0,1]$（$f_0(x)=1,f_0(y)=0$ から $f=\max(0,\min(1,3f_0-1))$）をとると、十分先で $\hat f(h_\alpha)=m_\alpha\to n$、よって $m_\alpha=n$。したがって $(m_\alpha,a_\alpha,b_\alpha)\to(n,x,y)$。$q$ は $Z_0\setminus F$ 上で開部分空間 $Y_F\setminus\{p_F\}$ への同相なので、$\bar\Phi^{-1}$ はこの点で連続。
 7. （$M_1$ 性）[D-L4](0) と [L-0269](2) より $E\times E$ の全ての点は単一 CP 開近傍基を持ち、$E\times E$ は $M_1$。$Z_0$ は開閉な複製の可算和なので、$M_1$（各複製の σ-CP 開基の和）で、$C_{\mathrm{CP}}(Z_0)=Z_0$、すなわち $E_{\neg\mathrm{CP}}(Z_0)=\emptyset\subseteq F$。[L-0261](2a) より $Y_F$ は $M_1$ で $C_{\mathrm{CP}}(Y_F)=Y_F$。4–6 より $T_0\cong Y_F$。
 8. （$S_{\le1}$）$S_{\le1}\cap\deg^{-1}(d)$ は $d=0$ で $\{0\}$、$d\ne0$ で $dE$。$x\mapsto dx$ は連続な単射で、逆は $\hat f(dx)/d=f(x)$（$f\in C(E)$）が連続なので連続（$E$ の位相は $C(E)$ の始位相）。$\deg^{-1}(d)$ は開閉（[D-L3](1)）。∎

（$S_{\le2}$ 全体が $M_1$ かは調べていない。$\deg\ne0$ の部分では、退化した配置 $(a,a)$ が $0$ ではなく $d\cdot a$ に移るので、1 点につぶす商にならず、[L-0261] がそのまま使えない。）

### D-L7（自然な候補族は項数 2 の段で CP でなくなる）
- 主張: $\Delta_E$ の CP 開外開基 $\mathcal O$ で、$\{U(W):W\in\mathcal O^{\mathbb N}\}$ が $A(E)$ で CP でないものがある。具体的には、下の族 $\mathcal O_0$ を含む任意の族 $\mathcal O$ でそうなる。また、$\mathcal O_0$ を含む CP 開外開基がある。
- 依存: [D-L1]、[D-L2]、[D-L4](0)、[L-0269]、[L-0261](2b)、[L-0026]（または [標準: 局所有限族は CP、有限個の CP 族の和は CP]）
- 構成: $k_0\ne t$ を $\mathbb P$ の点とし、$\varphi\in E$ を $\varphi(k_0)=0$、$\varphi(t)=1$ ととる。$d_0(z,z'):=|z(k_0)-z'(k_0)|$。
 - $A:=\{d_0<1\}$、$N:=\{d_0<\tfrac12\}$、$N_m:=\{d_0<2^{-m}\}$（$m\ge1$）。
 - $p_i:=(1+\tfrac1i)\mathbf 1+i\varphi$、$x_i:=\tfrac2i\mathbf 1$、$r:=10\cdot\mathbf 1$（$i\ge1$）。
 - $G_i:=\{z:|z(k_0)-p_i(k_0)|<\tfrac1{2i},\ |z(t)-p_i(t)|<\tfrac13\}$、$H:=\{z:|z(k_0)-10|<1\}$、$B_i:=N\cup(G_i\times H)$。
 - $\mathcal O_0:=\{A\}\cup\{B_i:i\ge1\}\cup\{N_m:m\ge1\}$。
 - $m_i$ を $2^{-m_i}\le\frac1{8i}$ ととり、$W^{(i)}:=(A,B_i,N_{m_i+1},N_{m_i+2},\dots)$。
- 証明:
 1. （$\mathcal O_0$ の元）$d_0$ は連続なので、全ての元は $\Delta_E$ を含む開集合。
 2. （$\{G_i\}$ は局所有限）$p_i(t)=i+1+\tfrac1i$ は $p_{i+1}(t)-p_i(t)=1+\tfrac1{i+1}-\tfrac1i\ge\tfrac12$ を満たす。$z$ の近傍 $\{z':|z'(t)-z(t)|<\tfrac13\}$ が $G_i$ と交われば $|z(t)-p_i(t)|<\tfrac23$ で、そのような $i$ は高々 3 個。よって $\{G_i\times H\}$ は $E\times E$ で局所有限、したがって CP。
 3. （$\mathcal O_0$ は CP）$I\ne\emptyset$ なら $\operatorname{cl}\bigl(N\cup\bigcup_{i\in I}(G_i\times H)\bigr)=\operatorname{cl}N\cup\bigcup_{i\in I}\operatorname{cl}(G_i\times H)=\bigcup_{i\in I}\operatorname{cl}B_i$（2）。$\{N_m\}$ は減少列なので、部分族の和は番号最小の元で、CP。$\{A\}$ も CP。有限個の CP 族の和は CP（閉包は有限和と交換する）。
 4. （CP 開外開基の存在）$E\times E\cong E$（[D-L4](0)）は $M_3$ で、[L-0269](2) より $E_{\neg\mathrm{CP}}(E\times E)=\emptyset$。$\Delta_E$ は空でない閉集合なので、[L-0261](2b) より CP 開外開基 $\mathcal O_1$ を持つ。$\mathcal O:=\mathcal O_1\cup\mathcal O_0$ は CP（3）で、開外開基である。
 5. （和の閉包に入る）$(x_i,p_i)\in A$（$d_0=1-\tfrac1i<1$）、$(p_i,r)\in G_i\times H\subseteq B_i$。よって $x_i-r=(x_i-p_i)+(p_i-r)\in A^{\pm}+B_i^{\pm}\subseteq U(W^{(i)})$。$x_i\to o$（$E$ で一様収束）なので $x_i-r\to o-r$。よって $o-r\in\operatorname{cl}\bigcup_iU(W^{(i)})$。
 6. （各元の閉包には入らない）$i$ を固定し、$W':=(N_{m_i+1},N_{m_i+2},\dots)$ とおく。[D-L2](2) より、$o-r\notin U(W^{(i)})+U(W')$ を示せばよい。$o-r=\sum_s(a_s-b_s)$ で、各 $s$ には相異なる「枠」（$W^{(i)}$ の番号か $W'$ の番号）があり、$(a_s,b_s)$ はその枠の関係 $R$ について $R\cup R^{-1}$ に属するとする。[D-L2](1)（$n=1$）より、$o=z_0,z_1,\dots,z_L=r$ で、各段 $(z_{l-1},z_l)$ が相異なる枠の関係に属する道がある。$d_0$ で長さを測る：$A$ の段は $<1$、$N_m$ の段の合計は $<2\cdot2^{-m_i}\le\frac1{4i}$、$B_i$ の段（高々 1 回）は $N$ に属すれば $<\tfrac12$。
 - $B_i$ の段が $G_i\times H$ にも $H\times G_i$ にも属さなければ、三角不等式で $10=d_0(o,r)<1+\tfrac12+\tfrac1{4i}$。矛盾。
 - $(z_{l-1},z_l)\in G_i\times H$ なら、それより前の段は $A$ と $N_m$ だけなので $d_0(o,z_{l-1})<1+\frac1{4i}$。ところが $z_{l-1}\in G_i$ なので $|z_{l-1}(k_0)|>1+\tfrac1i-\tfrac1{2i}=1+\tfrac1{2i}$。矛盾。
 - $(z_{l-1},z_l)\in H\times G_i$ なら、同様に $d_0(o,z_{l-1})<1+\frac1{4i}$ だが $|z_{l-1}(k_0)|>9$。矛盾。
 7. （結論）$\{U(W^{(i)}):i\ge1\}\subseteq\{U(W):W\in\mathcal O^{\mathbb N}\}$ は、点 $o-r$ で CP 性が壊れる。CP は部分族に遺伝するので、全体も CP でない。∎

**位置づけ（[X-0125] と同じ型）。** 壊れているのは、項数 2 の和で中間の点 $p_i$ が打ち消され、$p_i$ が無限遠に逃げる（$p_i(t)\to\infty$）段である。構成は評価写像 $z\mapsto(z(k_0),z(t))$ を通してしか $E$ を使わないので、$X=\mathbb R^2$ でもそのまま同じ例が作れる（$p_i=(1+\tfrac1i,\ i+1+\tfrac1i)$ など）。$A(\mathbb R^2)$ は、$X$ が距離化可能なら $A(X)$ は $M_1$ という報告（Q-0029 (3b)、既知の定理の組み合わせ。原論文は未読）によれば $M_1$ である。したがって、この壊れ方は $A(E)$ の非 $M_1$ 性の根拠にならない（ブリーフィングの注意どおり）。

## 目標の証明（または反例）
得られなかった。示せたのは上の部分結果だけである。

## 行き詰まった箇所
1. **非 $M_1$ 性の側。** 示すべきことは [D-L5](1)(iv) の否定：「開集合の σ-CP 族 $\mathcal L$ で、全ての $L$ が $0\in\operatorname{cl}L$ を満たし、全ての $U(W)$ がある $L$ を含むものは存在しない」。$\mathcal L$ の元は $0$ を含まなくてよいので、[D-L7] のような特定の族の失敗からは出ない。具体的な $M_3$ 空間について非 $M_1$ 性を示す方法を、この草稿では見つけられなかった。
2. **$M_1$ 性の側。** [D-L6] の方法（退化した配置を 1 点につぶす商として層を書く）は $T_0$ までで止まる。台が 3 点以上の層では、退化した配置（2 点が一致）が $0$ ではなく低い層に移るので、[L-0261] の形の商にならない。また、層ごとに $M_1$ が分かっても、[D-L5](3) のとおり、閉集合の可算和から $M_1$ を出す一覧の補題は $A(E)$ には使えない。使えるのは [L-0361](2) で、そのためには次が必要である。
 > **必要だが示せなかった主張（自己完結形）。** 各 $n\ge1$ について、$A(E)$ の閉部分空間 $S_{\le n}$（台が $n$ 点以下の元の全体）は (P★) を満たす。
 $n=1$ は $S_{\le1}\cong\{\ast\}\sqcup(\mathbb Z\setminus\{0\})\times E$ なので、「$E$ は (P★) を満たすか」（ブリーフィングの問い 3）と同じである。これも答えが出ていない。
3. **問い 5（CP 性が壊れる段）への答え。** (a) $A(E)$ の空でない開集合はどの $S_{\le n}$ にも含まれない（[D-L3](2)）。したがって、項数が有限の段では開集合そのものが作れず、開族の CP 性は必ず全ての層にまたがる和で問われる。(b) ただし閉包の判定は有限の道の存在に帰着する（[D-L2]）ので、壊れることを見せる証拠（[D-L7]）は項数 2 で作れる。(c) 項数 1 の段（$T_0$）では、$0$ は CP 開近傍基を持つ（[D-L6]）。

## 探索の記録（短く）
- 対角線の CP 開外開基 $\mathcal O$ から族 $\{U(W):W\in\mathcal O^{\mathbb N}\}$ を作り、CP 性を示そうとした。項数 2 で、打ち消された中間の点が逃げる例（[D-L7]）があり、$\mathcal O$ を任意にとる限り示せないと分かった。$\mathcal O$ の元を「小さい」集合に制限すれば CP になるかは調べていない。
- 第一類であることから [L-0236](3) で分岐を決める案は、$A(E)$ が第一類（[D-L4](1)）なので使えなかった。
- [L-0358](3)・[L-0357] で層の可算和から $M_1$ を出す案は、非 $M_1$ のとき $\operatorname{cl}K_H=A(E)$ が Baire でないことから使えなかった（[D-L5](3)）。
- 台が 3 点以上の層を商で書く案は、つぶす集合が 1 点にならないので止めた。

## 形式化メモ
- [D-L1] は Mathlib の `FreeAbelianGroup` と `TopologicalAddGroup`、群位相の近傍基からの構成（`AddGroupFilterBasis` / `TopologicalAddGroup.of_nhds_zero`）で書けそうである（名前は検索で確かめていない）。$\tau_A$ を「最も細かい群位相」として定義するには、群位相の上限（`sSup`）が群位相であることが要る。
- [D-L2](1) の Euler の議論は、有限多重グラフの扱いが重い。`Finsupp` で係数を比べ、辺の有限集合についての強い帰納法で書くのが現実的だろう。
- [D-L6] は商位相、$C_k$ の同相 $E\cong E\times E$、パラコンパクト空間の星細分が必要で、形式化の負担が大きい。
- [D-L7] は、評価写像と $d_0$ による初等的な不等式なので、形式化しやすい（ただし [D-L1]・[D-L2] に依存する）。
