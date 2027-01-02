# 草稿 R30-P3

## 結果の分類
部分結果。標的の最初の場合（$n=2$）は**否定側**です。全ての $d\in\mathbb Z$ で $Y_{2,d}$ は $M_3$ かつ $M_1$ であり、$S_{\le2}$ 全体も $M_1$ です（草稿の段階で、未検証）。仮定 (S93) は使いません。$n\ge3$ と $A(E)$ 全体の $M_1$ 性は、どちらも示していません。主定理は解決していません。

## 目標（明示形）と SPEC との関係
$\mathbb P=\mathbb N^{\mathbb N}$、$E=C_k(\mathbb P,\mathbb R)$、$A(E)$ は L-0385 の位相を持つ自由 Abel 群、$Y_{n,d}=S_{\le n}\cap\deg^{-1}(d)$（部分空間位相）とします。点 $x\in E$ の生成元を $[x]$ と書き、$E$ の零関数を $0$、$A(E)$ の零元を $0_A$ と書きます。

- 標的：「ある $n,d$ で $Y_{n,d}$ は $M_1$ でない」。これが $M_3$ 性と合わせて示せれば、SPEC の $\neg P$ になります。
- この草稿で示すこと：$n\le2$ では全ての $d$ で $Y_{n,d}$ は $M_3$ かつ $M_1$ です。したがって $n\le2$ の空間は反例になりません。標的の存在主張（$n\ge3$ を含む）は未決着です。
- 付随して示すこと：$n\ge3$、$d\ne0$ では、証明の要の段（$Y_{n,d}$ が $E^n$ の直和の商であること）が成り立ちません。

## 概略
1. $d\ne0$ の $Y_{2,d}$ は、$\mathbb Z\setminus\{0,d\}$ 枚の $E\times E$ を対角線に沿ってファイバーごとに貼った商 $Y'$ を、位数 2 の対合で割った空間です（D-L2）。
2. $Y'$ は $M_3$ です（D-L3、D-L4）。
3. $E\times E$ の座標を $(s,z)=(y,x-y)$ とすると、対角線は $z=0$ です。$E$ の $\sigma$-CP 開基の元 $M$ と $0$ の CP 開近傍基の元 $H$ の箱 $M\times H$ を、レベルを合わせて集めると、$z\ne0$ の全点で CP で、対角線の各点の開基を含む族になります（D-L5）。
4. 各シートの近傍を箱の和にすると、シートが無限枚あっても $Y'$ の対角線の点で CP 開近傍基ができます（D-L6）。
5. $n\ge3$ では、$d[0]$ に閉包で集積し、どの $E^n$ への引き戻しも閉である集合があります（D-L7）。

## 補題と証明

### D-L1（鎖への分解）
- 主張：$X$ を集合とし、自由 Abel 群で $w=\sum_{i=1}^{L}([a_i]-[b_i])=\sum_v c_v[v]$ とする。頂点集合が $\{a_i,b_i\}$ と任意の有限個の点、辺が $a_i\to b_i$（番号 $i$）の有向多重グラフを考える。
  - (a) 向きを忘れた各連結成分 $C$ で $\sum_{v\in C}c_v=0$。
  - (b) 辺の集合が互いに素な有向の路（辺の重複なし）が $N=\sum_{c_v>0}c_v$ 本とれて、各 $v$（$c_v>0$）からちょうど $c_v$ 本が出て、各 $v$（$c_v<0$）にちょうど $|c_v|$ 本が着く。
- 依存：なし
- 証明：
  1. (a)：各辺は両端とも $C$ に入るか、両端とも入らないかです。したがって $\sum_{v\in C}c_v=\sum_i([a_i\in C]-[b_i\in C])=0$。
  2. (b)：各頂点で $c_v$ は出次数から入次数を引いた値です。$N$ に関する帰納法を使います。$N=0$ は自明です。
  3. $N>0$ なら $c_v>0$ の頂点から、未使用の辺を順にたどります。辺は有限なので止まります。始点に戻った時点では、そこに未使用の出る辺が残るので止まりません。始点以外の頂点 $u$ で止まるとき、使った入る辺は使った出る辺より 1 本多く、出る辺は使い切っています。よって $c_u<0$ です。
  4. この路の辺を除くと、$w$ は $w-([v]-[u])$ に変わり、$N$ は 1 減ります。帰納法で終わります。∎

### D-L2（$Y_{2,d}$ の位相）
- 主張：$d\ne0$、$I:=\mathbb Z\setminus\{0,d\}$（離散）、$q_m(x,y):=m[x]+(d-m)[y]$、$Q:I\times E\times E\to Y_{2,d}$、$Q(m,x,y)=q_m(x,y)$ とする。$Q$ は商写像である。
- 依存：L-0385、L-0047、D-L1
- 証明：
  1. $Q$ は連続です（L-0385(2) と群演算の連続性）。全射です。実際、$d[x]=q_m(x,x)$ で、2 点の元 $a[x]+b[y]$（$a+b=d$、$a,b\ne0$）は $a\in I$ です。$d\ne0$ なので $0_A\notin Y_{2,d}$ です。
  2. $O\subseteq Y_{2,d}$ で $Q^{-1}O$ が開とし、$W_m:=q_m^{-1}O\subseteq E^2$（開）とおきます。$g\in O$ に対し、$(g+U(W'))\cap Y_{2,d}\subseteq O$ となる $W'$ を作ります。$w\in U(W')$ は $w=\sum_{i\le L}([a_i]-[b_i])$、$(a_i,b_i)\in W'_i$ と書けます（下の $W'_i$ は対称です）。

  **場合 A：$g=d[x_0]$。**

  3. $G:=\{x:d[x]\in O\}$ は開で（$x\mapsto d[x]$ は連続で、$Q^{-1}O$ の定義と合う）、$x_0\in G$ です。$x\in G$ なら全ての $m$ で $(x,x)\in W_m$ です。開集合 $G_1$ を $x_0\in G_1\subseteq\overline{G_1}\subseteq G$ にとります。$R_m:=W_m\cup(E^2\setminus(\overline{G_1})^2)$ は対角線 $\Delta_E$ の開近傍です。
  4. $I$ を $|m|$ の非減少順に $m_1,m_2,\dots$ と並べます。$m=m_j$ なら $j\le 2|m|+1$ です。
  5. $E$ は $M_3$（L-0047）なのでパラコンパクト Hausdorff です [文献: Ceder 1961][要確認]。よって $\Delta_E$ の開近傍の全体は一様構造をなします [文献: Kelley, General Topology, Problem 6.L][要確認]。一様構造の距離化の補題 [文献: Kelley, Thm 6.12][要確認] から、連続擬距離 $\rho_0$ で、全ての $k$ で $\{\rho_0<2^{-k}\}\subseteq\bigcap_{j\le k}R_{m_j}$ となるものがあります。
  6. 連続な $\varphi:E\to[0,1]$ を $\varphi(x_0)=0$、$\varphi|_{E\setminus G_1}=1$ にとり、$\rho(a,b):=\rho_0(a,b)+|\varphi(a)-\varphi(b)|$ とします。$c:=4^{-(2|d|+2)}$、$r_i:=c\,4^{-i}$（$i\ge1$）、$r:=\sum r_i=c/3$、$W'_i:=\{\rho<r_i\}$ とおきます。
  7. $h=q_m(x,y)$ で $w:=h-d[x_0]\in U(W')$ とします。D-L1 のグラフに $x,y,x_0$ を頂点として入れます。
  8. $\rho(x,x_0),\rho(y,x_0)\le r$ を示します。$x=y$ で $x\ne x_0$ なら $c_x=d\ne0$ なので、D-L1(a) より $x$ の成分は $x_0$ を含みます。$x\ne y$ で $x$ の成分が $x_0$ を含まないとすると、その成分の係数和は $m$（$y$ を含まないとき）か $d$（含むとき）で、どちらも $0$ でありません。これは D-L1(a) に反します。$y$ も同じです（$d-m\ne0$）。同じ成分の 2 点は辺が相異なる道で結ばれるので、$\rho$ 距離は $r$ 以下です。
  9. $r<1$ なので $x,y\in G_1$ です。$x=y$ なら $h=d[x]\in O$ です。
  10. $x\ne y$、$|m|\le 2|d|$ のとき、$m$ の番号は $4|d|+1$ 以下で、$\rho(x,y)\le 2r<c=2^{-(4|d|+4)}$ です。よって $(x,y)\in R_m$ です。
  11. $x\ne y$、$m>|d|$ のとき、$c_x>0$、$c_y<0$ で、$x$ から $y$ への互いに素な路が $m-|d|$ 本以上あります。理由は次の通りです。$x_0\notin\{x,y\}$ なら $x$ から出る $m$ 本のうち $x_0$ に着くのは $|d|$ 本以下です。$x_0=x$ なら $m-d$ 本、$x_0=y$ なら $m$ 本が全て $y$ に着きます。
  12. $m<-|d|$ のときは $(m,x,y)$ を $(d-m,y,x)$ に替えると同じ $h$ です。$d-m\ge|m|-|d|$ なので、$|m|>2|d|$ なら、どちらの符号でも $x,y$ を一方向に結ぶ互いに素な路が $k:=|m|-2|d|\ge1$ 本以上あります。
  13. 各路の最小の辺番号は相異なるので、ある路の辺番号は全て $k$ 以上です。よって $\rho(x,y)\le\sum_{i\ge k}r_i=\tfrac43c\,4^{2|d|-|m|}=\tfrac1{12}4^{-|m|}<2^{-(2|m|+1)}$。ゆえに $(x,y)\in R_m$ です。
  14. 9、10、13 より $(x,y)\in R_m\cap G_1^2\subseteq W_m$、すなわち $h\in O$ です。

  **場合 B：$g=m_0[x_0]+(d-m_0)[y_0]$、$x_0\ne y_0$、$m_0\in I$。**

  15. 互いに素な開集合 $P\ni x_0$、$R\ni y_0$ を $P\times R\subseteq W_{m_0}$ にとります。連続な $\varphi_1,\varphi_2:E\to[0,1]$ を、$\varphi_1(x_0)=0$、$\varphi_1|_{E\setminus P}=1$、$\varphi_2(y_0)=0$、$\varphi_2|_{E\setminus R}=1$ にとります。$\rho(a,b):=|\varphi_1a-\varphi_1b|+|\varphi_2a-\varphi_2b|$、$W'_i:=\{\rho<4^{-i}\}$ とします。
  16. $h=m[x]+(d-m)[y]$（$m\in I$）で $h-g\in U(W')$ とします。同じ成分の 2 点の距離は $1/3$ 以下です。$\rho(x_0,y_0)\ge1$ なので $x_0,y_0$ は別の成分です。
  17. $x=y$ のとき、$x_0$ の成分の係数和は $-m_0$ か $d-m_0$ で、$0$ でありません。よって $x\ne y$ です。$x_0$ の成分は $m_0\ne0$ より $x$ か $y$ を含み、$y_0$ の成分も同様です。2 成分は別なので、必要なら $(m,x,y)\to(d-m,y,x)$ と替えて、$x$ は $x_0$ の成分、$y$ は $y_0$ の成分にあるとできます。
  18. $x_0$ の成分の係数和は $m-m_0$（$x=x_0$ でも同じ）なので $m=m_0$ です。$x\in P$、$y\in R$ だから $h\in q_{m_0}(P\times R)\subseteq O$ です。∎

**座標と $Y'$。** $(x,y)\mapsto(s,z):=(y,x-y)$ は $E^2$ の同相で、$x=y$ と $z=0$ が対応します。$Y'$ を、$I\times E\times E$（座標 $(m,s,z)$）で各 $s$ ごとに $I\times\{(s,0)\}$ を 1 点 $\delta(s)$ につぶした商とし、$\pi$ を商写像とします。$(m,x,y)\mapsto(d-m,y,x)$ は $Y'$ の対合 $\tau$ を与えます。$x\ne y$ なら $q_m(x,y)=q_{m'}(x',y')$ は $(m',x',y')$ が $(m,x,y)$ か $(d-m,y,x)$ のときに限ります。$q_m(x,x)=d[x]$ です。したがって D-L2 より $Y'/\langle\tau\rangle\cong Y_{2,d}$ です。以下 $\Delta:=E\times\{0\}\subseteq E^2$（$(s,z)$ 座標）とします。

### D-L3（単調正規の作用素）
- 主張：$Z$ を $M_3$ 空間とする。点 $a$ と開集合 $V\ni a$ に開集合 $H(a,V)$ を対応させて、(i) $a\in H(a,V)\subseteq V$、(ii) $V\subseteq V'$ なら $H(a,V)\subseteq H(a,V')$、(iii) $H(a,V)\cap H(b,U)\ne\emptyset$ なら $b\in V$ または $a\in U$、とできる。
- 依存：$M_3$ の定義
- 証明：
  1. 層化 $V\mapsto V_n$ は $n$ について増大にとれます（有限和をとる。SPEC A4）。
  2. $H(a,V):=\bigcup_n\bigl(V_n\setminus\overline{(Z\setminus\{a\})_n}\bigr)$ とおきます。(ii) は層化の単調性です。
  3. (i)：$a\in V_n$ となる $n$ があり、$\overline{(Z\setminus\{a\})_n}\not\ni a$ です。
  4. (iii)：$b\notin V$ かつ $a\notin U$ とし、$p$ が $n$ 番目と $k$ 番目の項に入るとします。$n\le k$ なら $p\in V_n\subseteq V_k\subseteq(Z\setminus\{b\})_k$ ですが、$p$ は $\overline{(Z\setminus\{b\})_k}$ の外です。矛盾です。$k<n$ の場合は、$a\notin U$ を使う同じ計算です。∎

### D-L4（$Y'$ と $Y_{2,d}$ は $M_3$）
- 主張：$Y'$ と $Y_{2,d}$（$d\ne0$）は $M_3$ 空間である。
- 依存：L-0047、D-L2、D-L3
- 証明：
  1. $E^2\cong C_k(\mathbb P\sqcup\mathbb P)\cong E$（$\mathbb P\sqcup\mathbb P\cong\mathbb P$）なので、$E^2$ は $M_3$ です。$E$ の層化を $G\mapsto G_n$、$E^2$ の層化を $V\mapsto S(V)_n$ とし、$E^2$ に D-L3 の $H$ をとります。
  2. $Y'$ は $T_1$ です（点の逆像は閉）。
  3. 開集合 $O\subseteq Y'$ に対し、$V_m:=\{(s,z):\pi(m,s,z)\in O\}$、$G:=\{s:\delta(s)\in O\}$ とおきます。全ての $m$ で $V_m\cap\Delta=G\times\{0\}$ です。$H(V):=\bigcup_{a\in V\cap\Delta}H(a,V)$ は $V$ について単調です。
  4. $P_{m,n}:=(G_n\times E)\cap H(V_m)$、$R_{m,n}:=S(V_m\setminus\Delta)_n$ とし、$O_n:=\pi\bigl(\bigcup_m\{m\}\times(P_{m,n}\cup R_{m,n})\bigr)$ とおきます。
  5. $P_{m,n}\cup R_{m,n}$ の $\Delta$ 上の跡は、全ての $m$ で $G_n\times\{0\}$ です。よって逆像は飽和していて、$O_n$ は開です。$O_n$ は $O$ について単調です。
  6. $\bigcup_nO_n=O$：$\delta(s)$（$s\in G$）は $G_n$ の部分で覆われます。$\Delta$ 外の点は $R_{m,n}$ で覆われます。逆の包含は $H(V_m)\subseteq V_m$ によります。
  7. $D:=\delta(\overline{G_n})\cup\pi\bigl(\bigcup_m\{m\}\times(\overline{P_{m,n}}\cup\overline{R_{m,n}})\bigr)$ とおきます。$\overline{R_{m,n}}\subseteq V_m\setminus\Delta$ で、$\overline{P_{m,n}}\cap\Delta\subseteq\overline{G_n}\times\{0\}$ です。よって $D$ のシート $m$ の逆像は $\overline{P_{m,n}}\cup\overline{R_{m,n}}\cup(\overline{G_n}\times\{0\})$ で閉じ、跡は $m$ によりません。ゆえに $D$ は閉で、$O_n\subseteq D$ です。
  8. $D\subseteq O$：$p\notin V_m\cup\Delta$ なら、D-L3(iii) より $H(p,E^2\setminus\Delta)$ はどの $H(a,V_m)$（$a\in V_m\cap\Delta$）とも交わりません。よって $\overline{H(V_m)}\subseteq V_m\cup\Delta$ です。$\Delta$ 側は $\overline{G_n}\times\{0\}\subseteq G\times\{0\}\subseteq V_m$ です。
  9. 以上で $Y'$ は $M_3$ です。軌道写像 $\pi_\tau:Y'\to Y_{2,d}$ は開かつ閉です。$T_1$ は明らかに遺伝します（軌道は有限閉集合）。開集合 $N\subseteq Y_{2,d}$ に $\pi_\tau\bigl((\pi_\tau^{-1}N)_n\bigr)$ を割り当てると、開で単調、和は $N$ で、閉包は $\pi_\tau$ が閉なので $\pi_\tau\bigl(\overline{(\pi_\tau^{-1}N)_n}\bigr)\subseteq N$ です。∎

### D-L5（箱の族）
- 主張：$E^2$ の開集合の族 $\mathcal C$ で、次を満たすものがある。(i) $z\ne0$ の全ての点 $(s,z)$ で CP（$\mathcal A\subseteq\mathcal C$ かつ $(s,z)\in\overline{\bigcup\mathcal A}$ なら、ある $C\in\mathcal A$ で $(s,z)\in\overline C$）。(ii) 開集合 $U\subseteq E$ と開集合 $V\supseteq U\times\{0\}$ に対し、$\mathcal A\subseteq\mathcal C$ で $U\times\{0\}\subseteq\bigcup\mathcal A\subseteq V\cap(U\times E)$ となるものがある。
- 依存：L-0269
- 証明：
  1. $\mathcal B=\bigcup_{k\ge1}\mathcal B_k$ を $E$ の $\sigma$-CP 開基（L-0269(2)）、$\mathcal H$ を $0$ の単一 CP 開近傍基（L-0269(1)）とします。$\{e_i\}$ を $\mathbb P$ の可算稠密集合、$G_k:=\{z:\forall i\le k,\ |z(e_i)|<1/k\}$ とします。
  2. $\mathcal C:=\bigcup_k\mathcal C_k$、$\mathcal C_k:=\{M\times H:M\in\mathcal B_k,\ H\in\mathcal H,\ H\subseteq G_k\}$。
  3. （CP 族の箱は CP）$\mathcal M,\mathcal N$ が CP 族、$S\subseteq\mathcal M\times\mathcal N$、$(s,z)\in\overline{\bigcup_S M\times H}$ とします。$s\notin\overline M$ となる組の全体では、$\bigcup M$ の閉包が $s$ を含みません。$z\notin\overline H$ となる組も同様です。よって残る組があり、$(s,z)\in\overline{M\times H}$ です。
  4. (i)：$z\ne0$ なら $z(e_i)\ne0$ となる $i$ があります。$N\ge i$ を $2/N<|z(e_i)|$ にとると、$k\ge N$ の $\mathcal C_k$ の元は開集合 $\{(s',z'):|z'(e_i)|>|z(e_i)|/2\}$ と交わりません。残りは有限個の $\mathcal C_k$（$k<N$）で、3 より各々 CP です。
  5. (ii)：$\mathcal A:=\{C=M\times H\in\mathcal C:M\subseteq U,\ C\subseteq V\}$ とします。$s\in U$ に対し、$M_0\times H_0\subseteq V$ となる $(s,0)$ の積近傍をとります。まず $s\in M\subseteq M_0\cap U$、$M\in\mathcal B_k$ を選び、**その $k$ に対して** $H\in\mathcal H$ を $H\subseteq H_0\cap G_k$ に選びます。$M\times H\in\mathcal A$ は $(s,0)$ を含みます。∎

### D-L6（$Y'$ の全点は単一 CP 開近傍基を持つ）
- 依存：L-0269、D-L5
- 証明：
  1. **$\Delta$ 外の点 $\pi(m,s_0,z_0)$（$z_0\ne0$）。** $(s_0+\mathcal H)\times(z_0+\mathcal H)$ は D-L5 の 3 より $E^2$ で CP です。そのうち $E\times(E\setminus\{0\})$ に含まれる元は $(s_0,z_0)$ の開近傍基です。シート $\pi(\{m\}\times E^2)$ は $Y'$ に閉に埋め込まれ、$z\ne0$ の部分は $Y'$ で開です。よってこの族は $Y'$ で CP な開近傍基です。
  2. **点 $\delta(x_0)$。** 添字 $\alpha=(U,(\mathcal A_m)_{m\in I})$ を、$U\in x_0+\mathcal H$、$\mathcal A_m\subseteq\mathcal C$、$U\times\{0\}\subseteq\bigcup\mathcal A_m\subseteq U\times E$ を満たすものとし、$W_\alpha:=\pi\bigl(\bigcup_m\{m\}\times\bigcup\mathcal A_m\bigr)$ とおきます。
  3. 跡は全ての $m$ で $U\times\{0\}$ なので、$W_\alpha$ は開で $\delta(x_0)$ を含みます。
  4. **開近傍基。** $N\ni\delta(x_0)$ を開とし、$V_m$、$G$ を D-L4 の 3 と同じ記号にします。$U\in x_0+\mathcal H$ を $U\subseteq G$ にとり、各 $m$ で D-L5(ii) を $(U,V_m)$ に使うと、$W_\alpha\subseteq N$ です。
  5. **CP（$\Delta$ 外の点）。** $p=\pi(m,s,z)$、$z\ne0$ が $\overline{\bigcup_{\alpha\in\Lambda}W_\alpha}$ に入るとします。$(s,z)$ は $\bigcup\bigl(\bigcup_{\alpha\in\Lambda}\mathcal A_{\alpha,m}\bigr)$ の閉包に入ります。D-L5(i) より、ある $\alpha$ と $C\in\mathcal A_{\alpha,m}$ で $(s,z)\in\overline C$、よって $p\in\overline{W_\alpha}$ です。
  6. **CP（$\Delta$ の点）。** 全ての $\alpha\in\Lambda$ で $\delta(s)\notin\overline{W_\alpha}$ とします。$\delta$ は連続で $\delta(U_\alpha)\subseteq W_\alpha$ なので、$s\notin\overline{U_\alpha}$ です。$x_0+\mathcal H$ は CP なので、$s$ の開近傍 $M$ で全ての $U_\alpha$ と交わらないものがあります。$\pi(I\times M\times E)$ は $\delta(s)$ の開近傍で、どの $W_\alpha\subseteq\pi(I\times U_\alpha\times E)$ とも交わりません。∎

## 目標の証明（または反例）

**定理。** 全ての $d\in\mathbb Z$ で $Y_{2,d}$ は $M_3$ かつ $M_1$ であり、$S_{\le2}$ も $M_1$ である。

1. $d=0$：$Y_{2,0}=T_0$ なので、[L-0388](4) より $M_1$ です（$M_1\Rightarrow M_3$ は L-0006）。
2. $d\ne0$：$g\in Y_{2,d}$ の上の点 $p'\in Y'$ をとり、D-L6 の CP 開近傍基 $\mathcal O$ をとります。$\pi_\tau$ は開なので $\pi_\tau\mathcal O$ は $g$ の開近傍基です。$\pi_\tau$ は閉連続なので CP 性が保たれます（$\overline{\bigcup\pi_\tau O}=\pi_\tau\overline{\bigcup O}=\bigcup\pi_\tau\overline O=\bigcup\overline{\pi_\tau O}$、和は任意の部分族）。
3. D-L4 と合わせて、[L-0151]（全点が単一 CP 開近傍基を持つ $M_3$ 空間は $M_1$）より $Y_{2,d}$ は $M_1$ です。
4. $\deg$ は連続で $\mathbb Z$ は離散なので（L-0387(4)）、$S_{\le2}=\bigsqcup_dY_{2,d}$ は位相和です。$M_3$ 性と $M_1$ 性は位相和で保たれます（層化は成分ごと、CP 開基は番号ごとに和をとる）。∎

$S_{\le1}$ と $Y_{1,d}$ は [L-0388](3) で扱われています。

### D-L7（$n\ge3$ では商の記述が成り立たない）
- 主張：$d\ne0$、$n\ge3$ とする。$Q_n:\bigsqcup_{a}E^n\to Y_{n,d}$、$Q_n(a,x)=\sum a_i[x_i]$（$a$ は $\sum a_i=d$ を満たす $a\in\mathbb Z^n$ の全体）は商写像でない（$Q_n$ は $Y_{n,d}$ への連続全射である）。
- 依存：L-0385
- 証明：
  1. $C_k:=\{x\in\mathbb P:x(0)=k\}$（clopen、非空）、$\mathbf 1$ を定数 $1$ の関数とします。$M:=|d|+1$、$w_{k,l}:=l\cdot 1_{C_k}$、$u_k:=k\mathbf 1$、$v_{k,l}:=(k+1/l)\mathbf 1$（$k,l\ge1$）とし、
     $$h_{k,l}:=d[w_{k,l}]+M[u_k]-M[v_{k,l}],\qquad F:=\{h_{k,l}\}.$$
     3 点は相異なります（$w_{k,l}$ は定数でない）。係数 $d,M,-M$ は $0$ でなく相異なります。よって $F\subseteq Y_{3,d}$ で $d[0]\notin F$ です。
  2. **$d[0]\in\overline F$。** $0_A$ の近傍 $U$ と、$U_1+U_1\subseteq U$ となる近傍 $U_1$ をとります。$G:=\{w:d([w]-[0])\in U_1\}$ は $0\in E$ の開近傍、$R:=\{(u,v):M([u]-[v])\in U_1\}$ は $\Delta_E$ の開近傍です。$B(0;K,\varepsilon)\subseteq G$ となるコンパクトな $K$ をとります。$k>\max_{x\in K}x(0)$ なら $K\cap C_k=\emptyset$ なので、**全ての** $l$ で $w_{k,l}\in G$ です。その $k$ を固定して $l$ を大きくすると $(u_k,v_{k,l})\in R$ です。よって $h_{k,l}\in d[0]+U$ です。
  3. **各シートの逆像は閉。** $a$ を固定します。$Q_n(a,x)=h_{k,l}$ なら、座標の値が等しいものをまとめた $\{1,\dots,n\}$ の分割で、3 つのブロックが $w_{k,l},u_k,v_{k,l}$ をとり（係数和は $d,M,-M$）、残りのブロックは係数和 $0$ で値は任意です。分割と 3 ブロックの指定は有限通りなので、1 通りについて $(k,l)$ を動かした和が閉であることを示せば足ります。
  4. その和の中のネットが収束するとします。$u$ のブロックの座標の、1 点 $x^*\in\mathbb P$ での値は整数 $k$ で収束するので、やがて $k$ は一定です。次に $w$ のブロックの座標の、$C_k$ の 1 点での値は整数 $l$ で収束するので、やがて $l$ も一定です。残る条件（同じブロックの座標が等しい）は閉条件なので、極限も和に入ります。
  5. したがって $Q_n^{-1}(Y_{n,d}\setminus F)$ は開ですが、$Y_{n,d}\setminus F$ は $d[0]$ の近傍でありません。∎

**意味。** D-L2 は $n=3$ に延びません。$d[0]$ の近傍は、遠くにある零和の対 $M([u]-[v])$ の小ささを、近くの点 $w$ によらず一様に要求します（2 の $G$ と $R$ の積の形）。$E^n$ の直和の商では、対の小ささが $w$ に依存できます。D-L7 は $Y_{n,d}$ が $M_1$ でないことの根拠になりません。位相が商より粗いことを述べるだけです。

## 行き詰まった箇所（あれば）
$n\ge3$ は扱えていません。次の段で必要になる主張は次の通りです。

> **(Q3)** $d\ne0$ のとき、$Y_{3,d}$ の点 $d[0]$ は単一 CP 開近傍基を持つ。

- $d[0]$ の近くの点は 2 種類あります。(α) 3 点とも $0$ の近くにあるもの。(β) $d[w]+m([u]-[v])$ で、$w$ は $0$ の近く、$u,v$ は互いに近いが位置は任意のもの。
- (β) の部分は積 $E\times T_0$ の形になると**推測**します（証明していません）。そうであれば CP 族の箱が使えます。(α) の 3 点のシートとの貼り合わせは、この草稿の方法では示せていません。止まった段は、(β) で要る「$w$ に一様な」近傍と、D-L5 の「点ごとに選ぶ」箱を両立させる所です。
- $d=0$、$n\ge3$ は調べていません（D-L7 は $d\ne0$ の主張です）。
- $A(E)$ 全体では、有限層の $M_1$ 性から $M_1$ 性は出るかどうか分かりません。

方向ファイルの問いへの回答は次の通りです。
- (1) $Y_{2,d}$ の $M_3$ 性は (S93) なしで示しました（D-L4）。
- (2) $Y_{2,d}$ は、L-0140 の 1 点縮約ではなく、ファイバーごとの縮約です。これをそのまま $M_1$ とする補題は、ブリーフィングの一覧の範囲では見つからないので、直接示しました。
- (3) $n=2$ は反証（$M_1$）です。通らない最初の段は、$n=3$ の D-L2 にあたる商の記述です（D-L7 の具体的な点列）。

## 探索の記録（短く）
- $Y'$ を積 $E\times(\text{扇})$ とみなす方法は捨てました。積の位相では、横方向の近傍が $s$ によらず、$Y'$ の位相より粗いからです。
- 対角線の CP 開外開基と $U\times E$ の交わりをとる方法は捨てました。2 つの CP 族の交わりの CP 性は自動では出ません。CP な箱の族の部分族の和にすると、この問題が消えます。
- シートの枚数（係数 $m$ の非有界性）は、CP 性には影響しませんでした。CP の判定が 1 枚ごとに分かれるためです（D-L6 の 5 と 6）。影響するのは D-L2 の位相の記述だけです。

## 形式化メモ
- 必要な概念：自由 Abel 群の群位相 $U(W)$、商位相（`Topology.IsQuotientMap`）、パラコンパクト空間の一様構造と擬距離化（Mathlib にあるかは未検索）。
- D-L1 は有限有向多重グラフの路分解で、自前で書くことになる見込みです。
- D-L3、D-L5 の 3、D-L6 は一般位相だけで書けます。D-L5 は「正則空間の $\sigma$-CP 開基と、可算擬指標の点の CP 開近傍基」の形に一般化して先に形式化するのが扱いやすいと考えます（一般化した形はこの草稿では述べていません）。
