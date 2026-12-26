# 草稿 R34-P4

## 結果の分類
部分結果

## 目標（明示形）と SPEC との関係
- **空間の定義**：$\mathbb N := \{0,1,2,\dots\}$、$\mathbb P := \mathbb N^{\mathbb N}$（離散空間 $\mathbb N$ の可算直積位相）、$E := C_k(\mathbb P, \mathbb R)$（コンパクト開位相、`[L-0047]`）。$A(E)$ を、$E$ 上の自由 Abel 群に、標準写像 $\eta : E \to A(E)$（$x \mapsto [x]$）を連続にする最も細かい群位相 $\tau_T$（`[L-0385]`）を入れたものとする。$Y_{3,1} := S_{\le 3} \cap \deg^{-1}(1) \subseteq A(E)$ に部分空間位相を入れる（$S_{\le n}, \deg$ は `[L-0387]`）。$p := 1 \cdot [\mathbf 0] \in Y_{3,1}$（$\mathbf 0 \in E$ は恒等的に $0$ の定数関数）。
- **中間目標 P4-M**：
  - **(a)** $p \in C_{\mathrm{CP}}(Y_{3,1})$ であるか（すなわち、$Y_{3,1}$ の開集合からなる単一の閉包保存族 $\mathcal V$ で、全ての $V \in \mathcal V$ が $p \in V$ を満たし、$p$ の $Y_{3,1}$ における任意の開近傍がある $V \in \mathcal V$ を含むものが存在するか、`[L-0188]` の定義）を判定する。
    - **結果：達成（肯定・無条件証明）**。$p \in C_{\mathrm{CP}}(Y_{3,1})$ を ZFC のみで証明する（仮定 (S93) も Q-0031 も不要）。
  - **(b)** $Y_{3,1}$ または $A(E)$ が型 $\mathfrak B$（`[L-0423]`(1)・`[L-0425]` の意味：高々可算個の空間 $W_j$ があり、各 $W_j$ が部分空間として距離化可能な閉集合の可算和で、$\prod_j W_j$ に位相埋め込みできること）であるかを判定する。
    - **結果：未判定**。遺伝性による還元 $A(E)\text{ 型 }\mathfrak B \implies Y_{3,1}\text{ 型 }\mathfrak B \implies E\text{ 型 }\mathfrak B$ と、`[L-0389]`(1)(3)(6) が排除する範囲（有限個の $F_\sigma$-距離化可能因子＋高々可算個の距離化可能因子）および `Q-0028` の状況（$E$ が $\mu$-空間かどうかも確認範囲では未解決）を整理する。
- **補助ふるい（Q-0031：開いた magnetic 基 (S)）**：
  - Cains–Junnila–Nyikos 2015（`Q-0031`、**原論文未読の仮定**）による必要条件ふるいを試みる。
  - **結果：未判定**。$E$ の閉部分空間 $P_{\mathrm{fan}}$（`[L-0389]`）および $P_{\mathrm{fan}} \times S$（$S=\{0\}\cup\{1/n:n\ge 1\}$）はいずれも開いた magnetic 基 (S) を持つことを確認し、これらからは $E, Y_{3,1}, A(E)$ を除外できなかった。
- **最終の標的**：$Y_{3,1}$ が $M_1$ でないこと（自力で $M_3$ 性を示せれば無条件反例、できなければ仮定 (S93)「Sipacheva 1993, *Topology Proc.* 18, 271–311、**原論文未読の仮定**、Q-0028 zbMATH 二次報告のみ」付きの条件付き反例）、または $Y_{3,1}$ が $M_1$ であることの証明。
  - **結果：未達**。ただし、本草稿の P4-M(a) の証明により、商写像 $Q_3$ の破綻点（`[L-0407]`、`[X-0137]`）であった $p = 1\cdot[\mathbf 0]$ は $C_{\mathrm{CP}}(Y_{3,1})$ に属することが確定した。$Y_{3,1}$ の $M_3$ 性（無条件）、$Y_{2,1}$ の点における $C_{\mathrm{CP}}(Y_{3,1})$ 性、および $Y_{3,1}$ 全体の $M_1$ 性はいずれも未達である。
- **SPEC との関係**：P4-M(a) は否定命題 $(\neg P)$ 候補 $Y_{3,1}$ の局所構造に関する部分結果であり、`SPEC.md` §1 の $(P)$ / $(\neg P)$ のいずれもまだ決定しない。

## 概略（5〜10行）
$Y_{3,1}$ の元を既約表示の符号・台サイズにより 5 つの型（Type 1: $[x]$、Type 2: $m[x]+(1-m)[y]$、Type 3: $[x]+m([y]-[z])$、Type 4: $(m+r)[x_1]-r[x_2]+(1-m)[y]$、Type 5: $m[x]+r[y_2]-(m+r-1)[y_1]$）に完全分類する（D-L1）。
$[\mathbf 0]$ の基本開近傍 $U(W)$ に対し、$\alpha=(U,(O_m)_{m\ge 1})$（$U\in\mathcal H$、$O_m$ は $\Delta_E$ の対称開近傍の減少列）で添字づけられた目標集合 $K(\alpha)\subseteq ([\mathbf 0]+U(W))\cap Y_{3,1}$ を定める（D-L4）。
$E$ の単一 CP 近傍基 $\mathcal H$・$\sigma$-CP 開基 $\mathcal B=\bigcup_{k\ge 1}\mathcal B_k$・可算稠密集合 $\{e_i\}_{i\ge 1}$・$G_k$（`[L-0269]`、`[L-0417]`）から、3 種類の単一 CP テンプレート（$\mathcal F_3$・$\mathcal E^{(2)}_{\mathrm{pair}}$・$\mathcal G_3$ と $\mathcal E^{(1)}$）を構成し（D-L2）、Type 1〜5 の全境界を覆う 26 個の開な部分片の和 $V(\alpha)$ を定義する（D-L3）。
各部分片は (i) $V(\alpha)\subseteq K(\alpha)$（よって全近傍を細分）、(ii) $[\mathbf 0]\in V(\alpha)$、(iii) パラコンパクト性を用いた帰納的局所有限被覆（D-L5）により $V(\alpha)$ は $Y_{3,1}$ で開（D-L6）、(iv) D-L2 と連続準同型 $\widehat{\mathrm{id}_E}:A(E)\to E$（$m=1$ の Type 3 の支持 1 極限処理）により $\{V(\alpha)\}$ は $Y_{3,1}$ で単一 CP（D-L7）、を満たす。
よって $p=1\cdot[\mathbf 0]\in C_{\mathrm{CP}}(Y_{3,1})$ が無条件に成り立つ（定理 1）。
一方、型 $\mathfrak B$ 性および開いた magnetic 基 (S) によるふるい、ならびに $Y_{3,1}$ 全体の $M_3$・$M_1$ 性は未判定／未達である（注記 1・2、および参考補題 D-L8）。

## 補題と証明

以下、$\mathbb P = \mathbb N^{\mathbb N}$、$E = C_k(\mathbb P, \mathbb R)$、$A(E)$ は `[L-0385]` の位相 $\tau_T$ を持つ自由 Abel 位相群とする。$E$ は `[L-0047]`(2) より $C_{\mathcal K(\mathbb P)}(\mathbb P, \mathbb R)$（基本近傍 $B(f; K, \varepsilon)$）と一致し、$M_3$ 空間ゆえ $T_3$（`[L-0002]`）・正規（`[L-0013]`）・パラコンパクト（`[L-0025]`(a)）・Tychonoff [標準: Urysohn の補題] である。また三角不等式より加法・減法は連続、単元集合 $\{t\}$ はコンパクトゆえ各点評価 $\mathrm{ev}_t : E \to \mathbb R$ は連続、$f + \frac{1}{k}\mathbf 1 \to f$（$f + \frac{1}{k}\mathbf 1 \neq f$, $k \ge 1$）より $E$ は孤立点を持たない（したがって任意の空でない開集合は無限集合である）。`[L-0387]` より $A(E)$ は Hausdorff、$S_{\le n}$ は閉、$\deg$ は連続である。以下 $x \in E$ の生成元 $\eta(x)$ を $[x]$ と記す。

---

### D-L1（$Y_{3,1}$ の分類・一般フロー分解・星細分・局所分離）
- **主張**:
  1. **（$Y_{3,1}$ の完全分類）** $Y_{3,1} := S_{\le 3} \cap \deg^{-1}(1)$ の任意の元 $g$ は、次の 5 つの互いに素な型のいずれか 1 つに属する（各点の関数は相異なるものとし、$m, r$ は整数とする）：
     - **Type 1**（$|\operatorname{supp} g| = 1$）：$g = [x]$（$x \in E$）。
     - **Type 2**（$|\operatorname{supp} g| = 2$）：$g = m[x] + (1-m)[y]$（$m \ge 2$、$x \neq y$）。表現は一意。
     - **Type 3**（$|\operatorname{supp} g| = 3$）：$g = [x] + m([y] - [z])$（$m \ge 1$、$x, y, z$ 相異なる）。$m \ge 2$ なら一意、$m = 1$ なら $(x, y)$ の入れ替えを除き一意。
     - **Type 4**（$|\operatorname{supp} g| = 3$）：$g = (m+r)[x_1] - r[x_2] + (1-m)[y]$（$m \ge 2, r \ge 1$、$x_1, x_2, y$ 相異なる）。$r \neq m-1$ なら一意、$r = m-1$ なら $(x_2, y)$ の入れ替えを除き一意。
     - **Type 5**（$|\operatorname{supp} g| = 3$）：$g = m[x] + r[y_2] - (m+r-1)[y_1]$（$m, r \ge 2$、$x, y_1, y_2$ 相異なる）。$m \neq r$ なら一意、$m = r$ なら $(x, y_2)$ の入れ替えを除き一意。
  2. **（一般フロー分解と連結成分和 0）** $h = \sum_{v \in E} c_v [v] \in A(E)$（既約表示、$c_v \in \mathbb Z \setminus \{0\}$）が $\deg h = 0$ を満たし、有限列 $(a_s, b_s)_{s=1}^L$（$a_s, b_s \in E$）により $h = \sum_{s=1}^L ([a_s] - [b_s])$ と書けるとする。頂点集合 $\operatorname{supp} h \cup \{a_s, b_s : 1 \le s \le L\}$ 上に有向辺 $a_s \to b_s$（$s = 1, \dots, L$）を入れた有向多重グラフ（以下、対応する無向グラフの連結成分を単に成分という）について次が成り立つ：
     - (2a) 各成分 $K$ 上で $\sum_{v \in K \cap \operatorname{supp} h} c_v = 0$。
     - (2b) $h \neq 0$ とし、$P := \{v : c_v > 0\}$、$N := \{v : c_v < 0\}$、$T := \sum_{v \in P} c_v = \sum_{v \in N} (-c_v) \ge 1$ とおく。このとき $\{1, \dots, L\}$ の互いに素な空でない部分集合 $\Sigma_1, \dots, \Sigma_T$ と各 $\Sigma_t$ の全単射な並べ方が存在し、各 $\Sigma_t$ はある $u_t \in P$ からある $v_t \in N$ への有向道になり、各 $u \in P$ はちょうど $c_u$ 本の道の始点、各 $v \in N$ はちょうど $-c_v$ 本の道の終点となる。
     - (2c) さらに $a_s, b_s$ が相異なる正整数 $i_s$ に対する対称開集合 $W_{i_s} \supseteq \Delta_E$ に属する（すなわち $(a_s, b_s) \in W_{i_s}$）とき、$u \in P$ から $v \in N$ への道が $k \ge 1$ 本以上あれば、そのうち少なくとも 1 本は用いる全ての番号 $i_s$ が $k$ 以上である。
  3. **（対角線近傍の縮小と鎖の評価）** $R \circ R' := \{(a, b) : \exists c \in E,\ (a, c) \in R \land (c, b) \in R'\}$ とする。$\Delta_E$ を含む任意の開集合 $O \subseteq E^2$ に対し、$\Delta_E$ を含む対称な開集合の減少列 $(V_k)_{k \ge 0}$ で $V_0 \subseteq O$ かつ $V_{k+1} \circ V_{k+1} \circ V_{k+1} \subseteq V_k$（全 $k \ge 0$）を満たすものが存在する。このとき、相異なる整数 $i_1, \dots, i_l \ge k+1$（順序任意、$l \ge 1$）に対して $V_{i_1} \circ \dots \circ V_{i_l} \subseteq V_k$ が成り立つ。とくに、$W_i \subseteq V_{i-s+1}$（$i \ge s$）ならば、用いる番号 $i$ が全て $s$ 以上の相異なる正整数である任意の有向道（長さ $\ge 1$）の始点・終点の組 $(u, v)$ は $V_0 \subseteq O$ に属する。
  4. **（$Y_{3,1}$ での局所分離）** $g_0 = \sum_{l=1}^d c_l [p_l] \in Y_{3,1}$（$d \in \{1, 2, 3\}$、$p_l$ 相異なる、$c_l \in \mathbb Z \setminus \{0\}$、$\sum_l c_l = 1$）と、$p_1, \dots, p_d$ の互いに素な開近傍 $W_1, \dots, W_d \subseteq E$ を与える。各 $l$ に対し連続関数 $\varphi_l : E \to [0, 1]$ を $\varphi_l(p_l) = 0$、$\varphi_l|_{E \setminus W_l} = 1$ にとり、$\rho(a, b) := \sum_{l=1}^d |\varphi_l(a) - \varphi_l(b)|$ とおく。さらに $W'_i \subseteq \{(a, b) \in E^2 : \rho(a, b) < 4^{-i}\}$（$i \ge 1$）なる対称開集合 $W'_i \supseteq \Delta_E$ をとり $Q := (g_0 + U(W')) \cap Y_{3,1}$ とおく。このとき任意の $g \in Q$ と任意の表現 $g - g_0 = \sum_{s=1}^L ([a_s] - [b_s])$（$(a_s, b_s) \in W'_{i_s}$、$i_s$ 相異なる）について次が成り立つ：
     - (4a) $p_1, \dots, p_d$ を含む成分 $K_1, \dots, K_d$ は互いに素であり、各 $l$ で $K_l \subseteq W_l$ かつ $\sum_{v \in K_l \cap \operatorname{supp} g} (\text{$g$ の $v$ での係数}) = c_l$（とくに $K_l \cap \operatorname{supp} g \neq \emptyset$）。
     - (4b) $d = 3$ ならば $|\operatorname{supp} g| = 3$ で、各 $l \in \{1, 2, 3\}$ に対し $K_l \cap \operatorname{supp} g = \{q_l\}$（$q_l \in W_l$）、$g = c_1[q_1] + c_2[q_2] + c_3[q_3]$。
     - (4c) $d = 2$ ならば $\operatorname{supp} g \subseteq K_1 \cup K_2 \subseteq W_1 \cup W_2$。
     - (4d) $d = 1$ ならば $\operatorname{supp} g \subseteq K_1 \subseteq W_1$ であるか、または $|\operatorname{supp} g \cap K_1| = 1$ かつ $\operatorname{supp} g \setminus K_1$ は互いに異なる 2 点からなり、その係数の和は $0$（すなわち $g = [x] + m([y] - [z])$ の形で $x \in W_1, y, z \notin K_1, m \ge 1$）。
  5. **（支持 1 への収束の強制）** $p_0 \in E$ とし、$W_1 \subseteq E$ を $p_0$ の任意の開近傍とする。(4) で $d = 1, g_0 = [p_0]$ として得た開近傍 $Q$ について、任意の $g \in Q$ は次を満たす：$g$ が Type 2, Type 4, Type 5 のいずれか、または $m \ge 2$ の Type 3（$g = [x] + m([y] - [z])$）ならば、$g$ の台の全ての点（Type 3 で $m \ge 2$ の場合は少なくとも $x$）が $W_1$ に属する。

- **依存**: `[L-0002]`, `[L-0013]`, `[L-0025]`, `[L-0047]`, `[L-0385]`, `[L-0387]`
- **証明**:
  1. （(1)）$0 \notin Y_{3,1}$（$\deg 0 = 0 \neq 1$）。$|\operatorname{supp} g| = 1$ は係数和 $1$ より Type 1。$|\operatorname{supp} g| = 2$（$a[x]+b[y], a+b=1, a,b \neq 0$）は同符号不可ゆえ一方が正・他方が負で、正を $m \ge 2$ とおけば Type 2（一意）。$|\operatorname{supp} g| = 3$（$a[x]+b[y]+c[z], a+b+c=1, a,b,c \neq 0$）は全正（和 $\ge 3$）・全負（和 $\le -3$）が不可。正が 1 個・負が 2 個のとき、負を $-r, 1-m$（$r \ge 1, m \ge 2$）とおけば正は $m+r$ で Type 4。正が 2 個・負が 1 個のとき、小さい方の正が $1$ なら他方を $m \ge 1$、負を $-m$ とおいて Type 3；両方 $2$ 以上なら $m, r \ge 2$、負を $-(m+r-1)$ とおいて Type 5。各型の係数の正負の個数と最小正係数の値から 5 型は互いに素であり、一意性・対称性も自由 Abel 群の既約表示の一意性から従う。
  2. （(2a)(2b)）$A(E)$ の自由性より各頂点 $v$ で $\mathrm{out}(v) - \mathrm{in}(v) = c_v$（$v \notin \operatorname{supp} h$ なら $0$）。成分 $K$ にわたり和をとると、各辺の両端が同じ成分にあるため $\sum_{v \in K} (\mathrm{out}(v) - \mathrm{in}(v)) = 0$ となり (2a) を得る。(2b) は $T$ についての帰納法で示す。$h \neq 0$ ゆえ $T \ge 1$。$u \in P$（$c_u \ge 1$）から出発し、未使用の有向辺をたどり初めて $N$ の点に着いたところで止める。途中の点 $w \notin N$ では、$w \neq u$ なら使用済みの入る辺が使用済みの出る辺より $1$ 本多く $\mathrm{out}(w) \ge \mathrm{in}(w)$、$w = u$ なら使用済みの入る辺と出る辺の本数が等しく $\mathrm{out}(u) > \mathrm{in}(u)$ であるから、いずれも未使用の出る辺がある。辺は有限個なので必ず $v \in N$ に着き、空でない道 $\Sigma_1$ を得る。$\Sigma_1$ の辺を除くと $h$ は $h - ([u] - [v])$ に変わり、総供給が $T - 1$ になる。$T - 1 = 0$ なら終了、$T - 1 \ge 1$ なら帰納法の仮定を使う。(2c) は、$k$ 本の道の最小番号が相異なる $k$ 個の正整数なので、その最大が $k$ 以上であることによる。
  3. （(3)）$Q \supseteq \Delta_E$ を開集合とするとき、対称な開集合 $V \supseteq \Delta_E$ で $V \circ V \subseteq Q$ となるものが存在する：$E$ は $T_3$ かつパラコンパクトゆえ、各 $x$ に $G_x \times G_x \subseteq Q$ なる開近傍 $G_x$ と $x \in G'_x \subseteq \operatorname{cl} G'_x \subseteq G_x$ なる開集合 $G'_x$ をとり、$\{G'_x\}$ の局所有限開細分 $\{O_\gamma\}$（$\operatorname{cl} O_\gamma \subseteq G_{x(\gamma)}$）をとる。$V_z := \bigcap\{G_{x(\gamma)} : z \in \operatorname{cl} O_\gamma\} \setminus \bigcup\{\operatorname{cl} O_\gamma : z \notin \operatorname{cl} O_\gamma\}$ は局所有限性より $z$ の開近傍であり、$V := \bigcup_{z \in E} V_z \times V_z$ は対称開集合で $\Delta_E \subseteq V$ かつ $V \circ V \subseteq Q$（$(a, c), (c, b) \in V$ に対し $c \in \operatorname{cl} O_\gamma$ なる $\gamma$ をとれば $c \in V_z \implies z \in \operatorname{cl} O_\gamma \implies V_z \subseteq G_{x(\gamma)}$ なので $a, b \in G_{x(\gamma)}$）。これを 2 回繰り返せば 4 個の合成、とくに $\Delta_E \subseteq V_{k+1}$ より $V_{k+1}^3 \subseteq V_{k+1}^4 \subseteq V_k$ となる対称開集合の減少列 $(V_k)_{k \ge 0}$ を $V_0 := O \cap O^{-1}$ から帰納的に作れる。$i_1, \dots, i_l \ge k+1$ が相異なれば $V_{i_1} \circ \dots \circ V_{i_l} \subseteq V_k$ は $l \ge 1$ に関する帰納法で従う（$l = 1$ は減少性、$l \ge 2$ では最小番号 $j = i_p$ の左右の合成が長さ $< l$ で番号 $\ge j+1$ ゆえ帰納法の仮定より $V_j$ に含まれ、全体が $V_j^3 \subseteq V_{j-1} \subseteq V_k$ に入る）。最後の文は $k = 0$ の場合で、番号 $i \ge s$ について $i - s + 1 \ge 1$ が相異なることによる。
  4. （(4)）Tychonoff 性より $\varphi_l$ が存在し、$\rho$ は連続擬距離である。$l \neq l'$ では $W_l \cap W_{l'} = \emptyset$ より $\varphi_l(p_{l'}) = 1, \varphi_{l'}(p_l) = 1$ なので $\rho(p_l, p_{l'}) = 2$。同じ成分の任意の 2 点は相異なる辺からなる道で結べるため $\rho$-距離が $\sum_{i \ge 1} 4^{-i} = 1/3$ 未満である。$2 > 1/3$ ゆえ成分 $K_1, \dots, K_d$ は互いに素で、$q \in K_l$ なら $\varphi_l(q) \le \rho(q, p_l) < 1/3 < 1$ より $q \in W_l$。(2a) を $h = g - g_0$ に適用すると $\sum_{v \in K_l \cap \operatorname{supp} g} (\text{$g$ の係数}) = c_l \neq 0$、よって $|K_l \cap \operatorname{supp} g| \ge 1$。これが (4a)。$d = 3$ なら $|\operatorname{supp} g| \le 3$ と $K_l$ の非交性から各 $|K_l \cap \operatorname{supp} g| = 1$ かつ外は空となり (4b)。$d = 2$ なら $\operatorname{supp} g \setminus (K_1 \cup K_2)$ の点数は高々 $1$ で係数和は $1 - (c_1 + c_2) = 0$ ゆえ空となり (4c)。$d = 1$ なら $\operatorname{supp} g \setminus K_1$ の点数は高々 $2$ で係数和は $1 - 1 = 0$ ゆえ点数 $0$ または $2$（後者は異符号等絶対値 $m, -m$）となり (4d)。
  5. （(5)）(4d) の 2 番目の場合のみ非自明で、$g = [x] + m([y] - [z])$（$x \in K_1 \subseteq W_1$、$y, z \notin K_1$、$m \ge 1$）となる。Type 2, 4, 5 および $m \ge 2$ の Type 3 では、係数 $1$ の点は $m \ge 2$ の Type 3 の $x$ のみであり、それ以外は $\operatorname{supp} g \subseteq K_1 \subseteq W_1$ となる。∎

---

### D-L2（$E$ 上の $\mathcal H, \mathcal B_k, G_k, \mathcal C$ と $E^3$ 上の単一 CP テンプレート）
- **主張**: `[L-0269]` により $\mathbf 0 \in E$ の単一 CP 開近傍基 $\mathcal H$ と $E$ の $\sigma$-CP 開基 $\mathcal B = \bigcup_{k \ge 1} \mathcal B_k$（各 $\mathcal B_k$ は CP 開族）を固定し、`[L-0417]` と同様に可算稠密集合 $\{e_i\}_{i \ge 1} \subseteq \mathbb P$（最終的に $0$ の列の番号づけ）、$G_k := \{w \in E : \forall i \le k,\ |w(e_i)| < 1/k\}$、$\mathrm{box}(M, H) := \{(a, b) \in E^2 : a \in M,\ a - b \in H\}$、$\mathcal C_k := \{\mathrm{box}(M, H) : M \in \mathcal B_k,\ H \in \mathcal H,\ H \subseteq G_k\}$、$\mathcal C := \bigcup_{k \ge 1} \mathcal C_k$、$\mathcal F_3 := \{U' \times C : \exists k \ge 1,\ U' \in \mathcal B_k,\ C = \mathrm{box}(M, H) \in \mathcal C,\ H \subseteq G_k\}$ を固定する。また $P^{-1} := \{(b, a) : (a, b) \in P\}$ と書く。このとき次が成り立つ。
  1. （$G_k$ の遮断性）任意の $w_0 \in E \setminus \{\mathbf 0\}$ に対し、ある $N \ge 1$ と $w_0$ の開近傍 $O_{w_0} \subseteq E$ が存在して、全ての $k \ge N$ で $O_{w_0} \cap G_k = \emptyset$。
  2. （$\mathcal C$ と $\mathcal C^{-1}$ の CP 性）$\mathcal C$ および $\mathcal C^{-1} := \{C^{-1} : C \in \mathcal C\}$ はともに、$a_0 \neq b_0$ である全ての点 $(a_0, b_0) \in E^2$ で CP（`[L-0417]`(1) の意味）である。
  3. （$\mathcal F_3$ の CP 性）$\mathcal F_3$ は、$b_0 \neq c_0$ である全ての点 $(a_0, b_0, c_0) \in E^3$ で CP である。
  4. （$\mathcal E^{(1)}$ の CP 性）$\mathcal E^{(1)} := \{M \times H_1 \times H_2 \subseteq E^3 : \exists k \ge 1,\ M \in \mathcal B_k,\ H_1, H_2 \in \mathcal H,\ H_1 \subseteq G_k\}$ は、$u_0 \neq \mathbf 0$ である全ての点 $(a_0, u_0, v_0) \in E^3$ で CP である。
  5. （添字付き $\mathcal E^{(2)}$ の CP 性）任意の添字集合 $\Lambda$ と各 $\lambda \in \Lambda$ に対する組 $(k_\lambda, j_\lambda, M'_\lambda, H_{1,\lambda}, H_{2,\lambda})$（$k_\lambda, j_\lambda \ge 1$、$M'_\lambda \in \mathcal B_{j_\lambda}$、$H_{1,\lambda}, H_{2,\lambda} \in \mathcal H$、$H_{1,\lambda} \subseteq G_{k_\lambda}$、$H_{2,\lambda} \subseteq G_{j_\lambda}$）について、$(a_0, u_0, v_0) \in \operatorname{cl}_{E^3} \bigcup_{\lambda \in \Lambda} (M'_\lambda \times H_{1,\lambda} \times H_{2,\lambda})$ かつ $u_0 \neq \mathbf 0$ かつ $v_0 \neq \mathbf 0$ ならば、ある $\lambda \in \Lambda$ で $(a_0, u_0, v_0) \in \operatorname{cl}_{E^3}(M'_\lambda \times H_{1,\lambda} \times H_{2,\lambda})$。
  6. （$\mathcal E^{(3)}$ の CP 性）$\mathcal E^{(3)} := \{M' \times M_0 \times H_0 \subseteq E^3 : \exists j, k \ge 1,\ M' \in \mathcal B_j,\ M_0 \in \mathcal B_k,\ H_0 \in \mathcal H,\ H_0 \subseteq G_j \cap G_k\}$ は、$v_0 \neq \mathbf 0$ である全ての点 $(a_0, b_0, v_0) \in E^3$ で CP である。
- **依存**: `[L-0047]`, `[L-0269]`, `[L-0417]`
- **証明**:
  1. $w_0 \neq \mathbf 0$ より $w_0(t) \neq 0$ なる $t \in \mathbb P$ がある。連続性より $\{s \in \mathbb P : |w_0(s)| > |w_0(t)|/2\}$ は非空開集合で、$\{e_i\}$ の稠密性より $c := |w_0(e_i)| > 0$ なる $i \ge 1$ がある。$N \ge i$ を $2/N < c$ にとり $O_{w_0} := \{w \in E : |w(e_i)| > c/2\}$（評価写像の連続性より開近傍）とおく。$k \ge N$ なら任意の $w \in G_k$ は $|w(e_i)| < 1/k \le 1/N < c/2$ ゆえ $O_{w_0} \cap G_k = \emptyset$。
  2. $\mathcal C$ は `[L-0417]`(2a) そのもの。$\mathcal C^{-1}$ は自己同相 $(a, b) \mapsto (b, a)$ による像ゆえ同じ点で CP。
  3. `[L-0417]`(2) そのもの。
  4. （選択公理）部分族 $\mathcal S \subseteq \mathcal E^{(1)}$ が $(a_0, u_0, v_0) \in \operatorname{cl}_{E^3} \bigcup \mathcal S$（$u_0 \neq \mathbf 0$）を満たすとし、各 $B \in \mathcal S$ に証人 $(k_B, M_B, H_{1,B}, H_{2,B})$ を 1 組選ぶ。1 を $w_0 = u_0$ に適用して $N \ge 1$ と $O_{u_0}$ を得ると、$E \times O_{u_0} \times E$ は $k_B \ge N$ なる全 $B \in \mathcal S$ と交わらない。有限和の閉包よりある $k$（$1 \le k < N$）で $(a_0, u_0, v_0) \in \operatorname{cl}_{E^3} \bigcup \{B \in \mathcal S : k_B = k\}$。$\mathcal B_k, \mathcal H, \mathcal H$ はいずれも CP 族ゆえ `[L-0417]`(1) を 2 回適用して、ある $B \in \mathcal S$ で $(a_0, u_0, v_0) \in \operatorname{cl}_{E^3} B$。
  5. 1 を $u_0 \neq \mathbf 0$ と $v_0 \neq \mathbf 0$ に適用し、それぞれ $(N_1, O_{u_0})$、$(N_2, O_{v_0})$ を得る。$E \times O_{u_0} \times O_{v_0}$ は $k_\lambda \ge N_1$ または $j_\lambda \ge N_2$ なる全項と交わらない。有限和の閉包よりある組 $(k, j) \in [1, N_1) \times [1, N_2)$ で $(a_0, u_0, v_0) \in \operatorname{cl}_{E^3} \bigcup \{M'_\lambda \times H_{1,\lambda} \times H_{2,\lambda} : k_\lambda = k,\ j_\lambda = j\}$。固定した $(k, j)$ について $\mathcal B_j, \mathcal H, \mathcal H$ に `[L-0417]`(1) を 2 回適用して結論を得る。
  6. 4 と同様に、$B \in \mathcal S \subseteq \mathcal E^{(3)}$ ごとに証人 $(j_B, k_B, M'_B, M_{0,B}, H_{0,B})$ を選び、1 を $v_0 \neq \mathbf 0$ に適用した $(N, O_{v_0})$ により $E \times E \times O_{v_0}$ が $\max(j_B, k_B) \ge N$ なる全項と交わらないことから、有限個の組 $(j, k) \in [1, N) \times [1, N)$ のうち 1 つに絞り、`[L-0417]`(1) を 2 回適用して結論を得る。∎

---

### D-L3（$[\mathbf 0]$ の基本近傍族 $V(\alpha)$ の定義と目標集合 $K(\alpha)$ への包含・細分）
- **主張**: D-L2 の $\mathcal H, \mathcal B_k, G_k, \mathcal C, \mathcal F_3$ および `[L-0417]`(3) の $D(U, O_d)$ を固定する。添字集合 $\mathcal A$ を、組 $\alpha = (U, (O_m)_{m \ge 1})$ であって、
  - $U \in \mathcal H$、
  - 各 $m \ge 1$ について $O_m \subseteq E^2$ は $\Delta_E$ を含む対称な（$O_m = O_m^{-1}$）開集合で、$O_1 \supseteq O_2 \supseteq O_3 \supseteq \dots$
  を満たすものの全体とする。

  各 $\alpha = (U, (O_m)_{m \ge 1}) \in \mathcal A$ に対し、次のように 26 個の開部分集合族・部分集合 $P_1(\alpha), \dots, P_{26}(\alpha) \subseteq Y_{3,1}$ を定め、$V(\alpha) := \bigcup_{\ell=1}^{26} P_\ell(\alpha)$ とおく。以下、$Y_3^\circ := Y_{3,1} \setminus Y_{2,1}$（台がちょうど 3 点の元全体；`[L-0387]`(3) より $Y_{3,1}$ で開）と略記し、連続写像を次で定める：
  - $\Phi^{(2)}_m(x, y) := m[x] + (1-m)[y]$（$m \ge 2$）
  - $\Phi^{(3)}_m(x, y, z) := [x] + m([y] - [z])$（$m \ge 1$）
  - $\Phi^{(4)}_{m, r}(x_1, x_2, y) := (m+r)[x_1] - r[x_2] + (1-m)[y]$（$m \ge 2, r \ge 1$）
  - $\Phi^{(5)}_{m, r}(x, y_1, y_2) := m[x] + r[y_2] - (m+r-1)[y_1]$（$m, r \ge 2$）

  また各 $m \ge 2$ に対し
  $$\mathcal P_2^+(\alpha, m) := \{\mathrm{box}(M, H) \in \mathcal C : M \neq \emptyset,\ M \subseteq U,\ M - H \subseteq U,\ M + H \subseteq U,\ M - H - H \subseteq U,\ \mathrm{box}(M, H) \subseteq O_{m-1}\},$$
  $$\mathcal P_2^-(\alpha, m) := \{C^{-1} : C \in \mathcal P_2^+(\alpha, m)\}, \qquad S_2^\pm(\alpha, m) := \bigcup \mathcal P_2^\pm(\alpha, m), \qquad S_2(\alpha, m) := S_2^+(\alpha, m) \cup S_2^-(\alpha, m)$$
  とおく。$O_{m-1}$ が対称なので $C \subseteq O_{m-1} \iff C^{-1} \subseteq O_{m-1}$ である。

  **(Type 1：1 片)**
  - $V_1(\alpha) := \{[x] : x \in U\}$。

  **(Type 2：2 片)**
  - $V_2^\pm(\alpha) := \bigcup_{m \ge 2} \bigl(\Phi^{(2)}_m(S_2^\pm(\alpha, m)) \cap (Y_{2,1} \setminus Y_{1,1})\bigr)$、$V_2(\alpha) := V_2^+(\alpha) \cup V_2^-(\alpha)$。

  **(Type 3：7 片。すべて $\Phi^{(3)}_m(\cdot) \cap Y_3^\circ$ の像)**
  - $V_{3a}^{(1)}(\alpha) := \Phi^{(3)}_1(D(U, O_1)) \cap Y_3^\circ$（`[L-0417]`(3) の $D(U, O_1)$）。
  - $V_{3a}^{(\ge 2)}(\alpha) := \bigcup_{m \ge 2} \bigl(\Phi^{(3)}_m(\bigcup \mathcal P_{3a}(\alpha, m)) \cap Y_3^\circ\bigr)$、ここで
    $$\mathcal P_{3a}(\alpha, m) := \{U' \times C \in \mathcal F_3 : \exists k \ge 1,\ U' \in \mathcal B_k,\ C = \mathrm{box}(M, H) \in \mathcal C,\ H \subseteq G_k,\ U' \subseteq U,\ C \subseteq O_m\}.$$
  - $V_{3b}(\alpha) := \bigcup_{m \ge 2} \bigl(\Phi^{(3)}_m(\bigcup \mathcal P_{3b}(\alpha, m)) \cap Y_3^\circ\bigr)$、ここで $\mathcal P_{3b}(\alpha, m)$ は
    $$B = \{(x, y, z) \in E^3 : y \in M',\ y - z \in H_1,\ x - z \in H_2\}$$
    の形の集合で、ある $j \ge 1$, $M' \in \mathcal B_j$, $H_1, H_2 \in \mathcal H$ が存在し $H_1 \subseteq G_j$, $M' \subseteq U$, $\mathrm{box}(M', H_1) \subseteq O_{m-1}$, かつ全ての $(x, y, z) \in B$ で $x \in U \land (x, z) \in O_1$ を満たすもの全体。
  - $V_{3c}^{(1)}(\alpha)$（$m=1$）および $V_{3c}^{(\ge 2)}(\alpha) := \bigcup_{m \ge 2} \bigl(\Phi^{(3)}_m(\bigcup \mathcal P_{3c}(\alpha, m)) \cap Y_3^\circ\bigr)$（$V_{3c}^{(1)}(\alpha) := \Phi^{(3)}_1(\bigcup \mathcal P_{3c}(\alpha, 1)) \cap Y_3^\circ$）、ここで $\mathcal P_{3c}(\alpha, m)$ は
    $$B = \{(x, y, z) \in E^3 : z \in M',\ y \in M_0,\ y - x \in H_0\}$$
    の形の集合で、ある $j_0, k \ge 1$, $M' \in \mathcal B_{j_0}$, $M_0 \in \mathcal B_k$, $H_0 \in \mathcal H$, $C_1 \in \mathcal P_2^+(\alpha, m+1)$ が存在し $H_0 \subseteq G_{j_0} \cap G_k$, $M' \times M_0 \subseteq C_1$, かつ全ての $(x, y, z) \in B$ で $x \in U$（$m=1$ のときはさらに $x + y - z \in U$）を満たすもの全体。
  - $V_{3b'}^+(\alpha) := \bigcup_{m \ge 2} \bigl(\Phi^{(3)}_m(\bigcup \mathcal P_{3b'}^+(\alpha, m)) \cap Y_3^\circ\bigr)$ および $V_{3b'}^-(\alpha) := \bigcup_{m \ge 2} \bigl(\Phi^{(3)}_m(\bigcup \mathcal P_{3b'}^-(\alpha, m)) \cap Y_3^\circ\bigr)$、ここで $\mathcal P_{3b'}^\pm(\alpha, m)$ は
    $$B = \{(x, y, z) \in E^3 : y \in M',\ z \in M_0,\ z - x \in H_0\}$$
    の形の集合で、ある $j_0, k \ge 1$, $M' \in \mathcal B_{j_0}$, $M_0 \in \mathcal B_k$, $H_0 \in \mathcal H$, $C_1 \in \mathcal P_2^+(\alpha, m)$ が存在し $H_0 \subseteq G_{j_0} \cap G_k$, $M' \times M_0 \subseteq C_1$（$+$ のとき）または $M_0 \times M' \subseteq C_1$（$-$ のとき）, かつ全ての $(x, y, z) \in B$ で $x \in U \land (x, z) \in O_1$ を満たすもの全体。

  **(Type 4：6 片。すべて $\Phi^{(4)}_{m, r}(\cdot) \cap Y_3^\circ$（$m \ge 2, r \ge 1$）の像)**
  - $V_{4a}(\alpha) := \bigcup_{m \ge 2, r \ge 1} (\Phi^{(4)}_{m, r}(\bigcup \mathcal P_{4a}(\alpha, m, r)) \cap Y_3^\circ)$：$\mathcal P_{4a}(\alpha, m, r)$ は $B = \{(x_1, x_2, y) : x_1 \in M',\ x_1 - y \in H_1,\ x_1 - x_2 \in H_2\}$ で、ある $k, j \ge 1$, $M_1 \in \mathcal B_k$, $M' \in \mathcal B_j$, $H_1, H_2 \in \mathcal H$ が存在し $M' \subseteq M_1$, $H_1 \subseteq G_k$, $H_2 \subseteq G_j$, $\mathrm{box}(M_1, H_1) \in \mathcal P_2^+(\alpha, m)$, $\mathrm{box}(M', H_2) \in \mathcal P_2^+(\alpha, r+1)$。
  - $V_{4b}(\alpha)$：$\mathcal P_{4b}(\alpha, m, r)$ は同じ形の $B$ で、ある $k, j \ge 1$, $M' \in \mathcal B_k$, $M_2 \in \mathcal B_j$, $H_1, H_2 \in \mathcal H$ が存在し $M' \subseteq M_2$, $H_1 \subseteq G_k$, $H_2 \subseteq G_j$, $\mathrm{box}(M', H_1) \in \mathcal P_2^+(\alpha, m)$, $\mathrm{box}(M_2, H_2) \in \mathcal P_2^+(\alpha, r+1)$。
  - $V_{4c}(\alpha)$：$\mathcal P_{4c}(\alpha, m, r)$ は $B = \{(x_1, x_2, y) : y \in M',\ x_1 \in M_0,\ x_1 - x_2 \in H_0\}$ で、ある $j_0, k \ge 1$, $M' \in \mathcal B_{j_0}$, $M_0 \in \mathcal B_k$, $H_0 \in \mathcal H$, $C_1 \in \mathcal P_2^+(\alpha, m)$ が存在し $H_0 \subseteq G_{j_0} \cap G_k$, $M' \times M_0 \subseteq C_1$, $\mathrm{box}(M_0, H_0) \in \mathcal P_2^+(\alpha, r+1)$。
  - $V_{4d}(\alpha)$：$\mathcal P_{4d}(\alpha, m, r)$ は $B = \{(x_1, x_2, y) : x_2 \in M',\ x_1 \in M_0,\ x_1 - y \in H_0\}$ で、ある $j_0, k \ge 1$, $M' \in \mathcal B_{j_0}$, $M_0 \in \mathcal B_k$, $H_0 \in \mathcal H$, $C_2 \in \mathcal P_2^+(\alpha, r+1)$ が存在し $H_0 \subseteq G_{j_0} \cap G_k$, $M' \times M_0 \subseteq C_2$, $\mathrm{box}(M_0, H_0) \in \mathcal P_2^+(\alpha, m)$。
  - $V_{4e}^\pm(\alpha)$：$\mathcal P_{4e}^\pm(\alpha, m, r)$ は $B = \{(x_1, x_2, y) : x_1 \in M',\ x_2 \in M_0,\ x_2 - y \in H_0\}$ で、ある $j_0, k \ge 1$, $M' \in \mathcal B_{j_0}$, $M_0 \in \mathcal B_k$, $H_0 \in \mathcal H$, $C_1 \in \mathcal P_2^+(\alpha, m+r)$ が存在し $H_0 \subseteq G_{j_0} \cap G_k$, $M' \times M_0 \subseteq C_1$（$+$）または $M_0 \times M' \subseteq C_1$（$-$）, かつ全ての $(x_1, x_2, y) \in B$ で $x_1 \in U \land (x_1, y) \in O_{m-1} \land (x_1, x_2) \in O_r$。

  **(Type 5：10 片。すべて $\Phi^{(5)}_{m, r}(\cdot) \cap Y_3^\circ$（$m, r \ge 2$）の像)**
  - $V_{5a_1}(\alpha)$：$\mathcal P_{5a_1}(\alpha, m, r)$ は $B = \{(x, y_1, y_2) : y_1 \in M',\ y_1 - x \in H_1,\ y_1 - y_2 \in H_2\}$ で、ある $k, j \ge 1$, $M_1 \in \mathcal B_k$, $M' \in \mathcal B_j$, $H_1, H_2 \in \mathcal H$ が存在し $M' \subseteq M_1$, $H_1 \subseteq G_k$, $H_2 \subseteq G_j$, $\mathrm{box}(M_1, H_1) \in \mathcal P_2^+(\alpha, m)$, $\mathrm{box}(M', H_2) \in \mathcal P_2^+(\alpha, r+1)$。
  - $V_{5b_1}(\alpha)$：同じ形の $B$ で、ある $k, j \ge 1$, $M' \in \mathcal B_k$, $M_2 \in \mathcal B_j$, $H_1, H_2 \in \mathcal H$ が存在し $M' \subseteq M_2$, $H_1 \subseteq G_k$, $H_2 \subseteq G_j$, $\mathrm{box}(M', H_1) \in \mathcal P_2^+(\alpha, m)$, $\mathrm{box}(M_2, H_2) \in \mathcal P_2^+(\alpha, r+1)$。
  - $V_{5a_2}(\alpha)$：同じ形の $B$ で、ある $k, j \ge 1$, $M_1 \in \mathcal B_k$, $M' \in \mathcal B_j$, $H_1, H_2 \in \mathcal H$ が存在し $M' \subseteq M_1$, $H_1 \subseteq G_k$, $H_2 \subseteq G_j$, $\mathrm{box}(M_1, H_1) \in \mathcal P_2^+(\alpha, r)$, $\mathrm{box}(M', H_2) \in \mathcal P_2^+(\alpha, m+1)$。
  - $V_{5b_2}(\alpha)$：同じ形の $B$ で、ある $k, j \ge 1$, $M' \in \mathcal B_k$, $M_2 \in \mathcal B_j$, $H_1, H_2 \in \mathcal H$ が存在し $M' \subseteq M_2$, $H_1 \subseteq G_k$, $H_2 \subseteq G_j$, $\mathrm{box}(M', H_1) \in \mathcal P_2^+(\alpha, r)$, $\mathrm{box}(M_2, H_2) \in \mathcal P_2^+(\alpha, m+1)$。
  - $V_{5c}^\pm(\alpha)$：$\mathcal P_{5c}^\pm(\alpha, m, r)$ は $B = \{(x, y_1, y_2) : x \in M',\ y_1 \in M_0,\ y_1 - y_2 \in H_0\}$ で、ある $j_0, k \ge 1$, $M' \in \mathcal B_{j_0}$, $M_0 \in \mathcal B_k$, $H_0 \in \mathcal H$, $C_1 \in \mathcal P_2^+(\alpha, m)$ が存在し $H_0 \subseteq G_{j_0} \cap G_k$, $M' \times M_0 \subseteq C_1$（$+$）または $M_0 \times M' \subseteq C_1$（$-$）, $\mathrm{box}(M_0, H_0) \in \mathcal P_2^+(\alpha, r+1)$。
  - $V_{5d}^\pm(\alpha)$：$\mathcal P_{5d}^\pm(\alpha, m, r)$ は $B = \{(x, y_1, y_2) : y_2 \in M',\ y_1 \in M_0,\ y_1 - x \in H_0\}$ で、ある $j_0, k \ge 1$, $M' \in \mathcal B_{j_0}$, $M_0 \in \mathcal B_k$, $H_0 \in \mathcal H$, $C_2 \in \mathcal P_2^+(\alpha, r)$ が存在し $H_0 \subseteq G_{j_0} \cap G_k$, $M' \times M_0 \subseteq C_2$（$+$）または $M_0 \times M' \subseteq C_2$（$-$）, $\mathrm{box}(M_0, H_0) \in \mathcal P_2^+(\alpha, m+1)$。
  - $V_{5e}^\pm(\alpha)$：$\mathcal P_{5e}^\pm(\alpha, m, r)$ は $B = \{(x, y_1, y_2) : y_1 \in M',\ x \in M_0,\ x - y_2 \in H_0\}$ で、ある $j_0, k \ge 1$, $M' \in \mathcal B_{j_0}$, $M_0 \in \mathcal B_k$, $H_0 \in \mathcal H$, $C_1 \in \mathcal P_2^+(\alpha, m+r)$ が存在し $H_0 \subseteq G_{j_0} \cap G_k$, $M_0 \times M' \subseteq C_1$（$+$）または $M' \times M_0 \subseteq C_1$（$-$）, かつ全ての $(x, y_1, y_2) \in B$ で $x \in U \land (x, y_1) \in O_{m-1} \land (y_2, y_1) \in O_r$。

  （注：$V_{5a_2}, V_{5b_2}$ の $B$ の定義は $y_1 - y_2 \in H_1,\ y_1 - x \in H_2$ とする。）

  このとき次が成り立つ。
  1. 全ての $\alpha \in \mathcal A$ で $p = [\mathbf 0] \in V(\alpha)$。
  2. 任意の $W = (W_i)_{i \ge 1} \in \mathcal W(E)$ に対し、ある $\alpha \in \mathcal A$ が存在して $V(\alpha) \subseteq ([\mathbf 0] + U(W)) \cap Y_{3,1}$。

- **依存**: `[L-0385]`, `[L-0417]`
- **証明**:
  1. $\mathcal H$ は $\mathbf 0$ の近傍基ゆえ $\mathbf 0 \in U$、よって $[\mathbf 0] \in V_1(\alpha) \subseteq V(\alpha)$。
  2. $W_i$ を対称開集合 $\widetilde W_i := W_i \cap W_i^{-1}$ に置き換えてよい（$U(\widetilde W) \subseteq U(W)$）。$U \in \mathcal H$ を $U \subseteq \{x \in E : (x, \mathbf 0) \in \widetilde W_1\}$ にとり、各 $m \ge 1$ に対し $O_m := \bigcap_{i=2}^{2m+1} \widetilde W_i$ とおく。各 $O_m$ は $\Delta_E$ を含む対称開集合で $O_1 \supseteq O_2 \supseteq \dots$ だから $\alpha := (U, (O_m)_{m \ge 1}) \in \mathcal A$。各 $g \in V(\alpha)$ について $g - [\mathbf 0] \in U(\widetilde W)$ を 26 片すべてで確認する（$\widetilde W_i$ の対称性より $\widetilde W_i^\pm = \{[a] - [b] : (a, b) \in \widetilde W_i\}$）：
     - $V_1$：$x \in U \implies g - [\mathbf 0] = [x] - [\mathbf 0] \in \widetilde W_1^\pm$。
     - $V_2^\pm$（$m \ge 2$）：$(x, y) \in S_2(\alpha, m)$ より $x \in U$ かつ $(x, y) \in O_{m-1} \subseteq \bigcap_{j=1}^{m-1} \widetilde W_{2j}$（$2 \le 2j \le 2m - 2 < 2m - 1$）。よって $g - [\mathbf 0] = ([x] - [\mathbf 0]) + \sum_{j=1}^{m-1} ([x] - [y]) \in \widetilde W_1^\pm + \sum_{j=1}^{m-1} \widetilde W_{2j}^\pm \subseteq U(\widetilde W)$。
     - $V_{3a}^{(1)}, V_{3a}^{(\ge 2)}, V_{3c}^{(1)}, V_{3c}^{(\ge 2)}$（$m \ge 1$）：いずれでも $x \in U$（$V_{3a}^{(1)}$ は `[L-0417]`(3a)）かつ $(y, z) \in O_m \subseteq \bigcap_{j=1}^m \widetilde W_{2j+1}$（$3 \le 2j+1 \le 2m+1$、対称性により $(z, y) \in O_m \iff (y, z) \in O_m$）。よって $g - [\mathbf 0] = ([x] - [\mathbf 0]) + \sum_{j=1}^m ([y] - [z]) \in \widetilde W_1^\pm + \sum_{j=1}^m \widetilde W_{2j+1}^\pm \subseteq U(\widetilde W)$。
     - $V_{3b}, V_{3b'}^\pm$（$m \ge 2$）：いずれでも $y \in U$、$(y, z) \in O_{m-1} \subseteq \bigcap_{j=1}^{m-1} \widetilde W_{2j}$、$(x, z) \in O_1 \subseteq \widetilde W_3$。よって $g - [\mathbf 0] = ([y] - [\mathbf 0]) + \sum_{j=1}^{m-1} ([y] - [z]) + ([x] - [z]) \in \widetilde W_1^\pm + \sum_{j=1}^{m-1} \widetilde W_{2j}^\pm + \widetilde W_3^\pm \subseteq U(\widetilde W)$（添字 $\{1\}, \{2,4,\dots,2m-2\}, \{3\}$ は互いに素）。
     - $V_{4a}, V_{4b}, V_{4c}, V_{4d}, V_{4e}^\pm$（$m \ge 2, r \ge 1$）：いずれでも $x_1 \in U$（$4a, 4b, 4c, 4d$ では $\mathcal P_2^+(\alpha, \cdot)$ の $M \subseteq U$ および $M - H \subseteq U$ による）、$(x_1, y) \in O_{m-1} \subseteq \bigcap_{j=1}^{m-1} \widetilde W_{2j}$、$(x_1, x_2) \in O_r \subseteq \bigcap_{j=1}^r \widetilde W_{2j+1}$。よって $g - [\mathbf 0] = ([x_1] - [\mathbf 0]) + \sum_{j=1}^{m-1} ([x_1] - [y]) + \sum_{j=1}^r ([x_1] - [x_2]) \in \widetilde W_1^\pm + \sum_{j=1}^{m-1} \widetilde W_{2j}^\pm + \sum_{j=1}^r \widetilde W_{2j+1}^\pm \subseteq U(\widetilde W)$。
     - $V_{5a_1}, V_{5b_1}, V_{5c}^\pm, V_{5e}^\pm$（$m, r \ge 2$）：いずれでも $x \in U$、$(x, y_1) \in O_{m-1} \subseteq \bigcap_{j=1}^{m-1} \widetilde W_{2j}$、$(y_2, y_1) \in O_r \subseteq \bigcap_{j=1}^r \widetilde W_{2j+1}$。よって $g - [\mathbf 0] = ([x] - [\mathbf 0]) + \sum_{j=1}^{m-1} ([x] - [y_1]) + \sum_{j=1}^r ([y_2] - [y_1]) \in \widetilde W_1^\pm + \sum_{j=1}^{m-1} \widetilde W_{2j}^\pm + \sum_{j=1}^r \widetilde W_{2j+1}^\pm \subseteq U(\widetilde W)$。
     - $V_{5a_2}, V_{5b_2}, V_{5d}^\pm$（$m, r \ge 2$）：$(m, x)$ と $(r, y_2)$ を入れ替えて $y_2 \in U$、$(y_2, y_1) \in O_{r-1}$、$(x, y_1) \in O_m$ が成り立ち、$g - [\mathbf 0] = ([y_2] - [\mathbf 0]) + \sum_{j=1}^{r-1} ([y_2] - [y_1]) + \sum_{j=1}^m ([x] - [y_1]) \in \widetilde W_1^\pm + \sum_{j=1}^{r-1} \widetilde W_{2j}^\pm + \sum_{j=1}^m \widetilde W_{2j+1}^\pm \subseteq U(\widetilde W)$。

     （注意：$V_{5a_1}, V_{5b_1}$ の $\mathrm{box}(M_1, H_1) \in \mathcal P_2^+(\alpha, m)$ から $x \in M_1 - H_1 \subseteq U$ かつ $(x, y_1) \in O_{m-1}$、$\mathrm{box}(\cdot, H_2) \in \mathcal P_2^+(\alpha, r+1)$ から $(y_2, y_1) \in O_r$ が従う。$V_{5a_2}, V_{5b_2}$ も同様。）∎

---

### D-L4（$D(U, O_d)$ と $S_2^+(\alpha, m)$ の一様覆い）
- **主張**: $\alpha = (U, (O_m)_{m \ge 1}) \in \mathcal A$、$x_0 \in U$ とする。このとき $x_0$ の開近傍 $U_* \subseteq U$（$\alpha$ の $U$ と $x_0$ のみに依存し、列 $(O_m)$ には依存しない）が存在し、次を全て満たす。
  1. 任意の $m \ge 1$ に対し、$\Delta_E$ を含む開集合 $A_m^{(3)} \subseteq E^2$ が存在して $U_* \times A_m^{(3)} \subseteq D(U, O_m)$（とくに $m \ge 2$ で $U_* \times A_m^{(3)} \subseteq \bigcup \mathcal P_{3a}(\alpha, m)$）。
  2. 任意の $m \ge 2$ に対し、$\Delta_E$ を含む開集合 $A_m^{(2)} \subseteq E^2$ が存在して $(U_* \times E) \cap A_m^{(2)} \subseteq S_2^+(\alpha, m)$。
- **依存**: `[L-0002]`, `[L-0047]`, `[L-0417]`, `[D-L2]`, `[D-L3]`
- **証明**:
  1. 加法・減法の連続性と $x_0 \pm \mathbf 0 = x_0 \in U$ より、$x_0$ の開近傍 $V_0 \subseteq U$ と $\mathbf 0$ の開近傍 $H_0 \subseteq E$ を $V_0 - H_0 \subseteq U$, $V_0 + H_0 \subseteq U$, $V_0 - H_0 - H_0 \subseteq U$ となるようにとる。$\mathcal B$ は開基ゆえ、ある $k_0 \ge 1$ と $U' \in \mathcal B_{k_0}$ で $x_0 \in U' \subseteq V_0$。$E$ の正則性（`[L-0002]`）より開集合 $U_*$ を $x_0 \in U_* \subseteq \operatorname{cl} U_* \subseteq U'$ にとる。$U_*$ は $(O_m)$ に依存しない。
  2. （(1)）$m \ge 1$ を固定する。$H_1 := H_0 \cap G_{k_0}$（$\mathbf 0$ の開近傍）、$O' := O_m \cap \{(y, z) \in E^2 : y - z \in H_1\}$（$\Delta_E$ を含む開集合）とおく。`[L-0417]`(2b) より $\mathcal A' \subseteq \mathcal C$ で $\Delta_E \subseteq \bigcup \mathcal A' \subseteq O'$ となるものがあり、空集合を除いた $\mathcal A'' := \{C \in \mathcal A' : C \neq \emptyset\}$ について $A_m^{(3)} := \bigcup \mathcal A''$ は $\Delta_E$ を含む開集合である。各 $C = \mathrm{box}(M, H) \in \mathcal A''$ では $M \neq \emptyset, H \neq \emptyset$ であり、$y_1 \in M$ をとれば全 $w \in H$ で $(y_1, y_1 - w) \in C \subseteq O'$ より $w \in H_1 = H_0 \cap G_{k_0}$。よって $H \subseteq G_{k_0}$, $U' + H \subseteq V_0 + H_0 \subseteq U$, $U' \subseteq U$, $C \subseteq O_m$ だから $U' \times C \in \mathcal P(U, O_m)$（`[L-0417]`(3)）。したがって $U_* \times A_m^{(3)} \subseteq U' \times A_m^{(3)} \subseteq D(U, O_m)$。また $\mathcal P(U, O_m) \subseteq \mathcal P_{3a}(\alpha, m)$ なので $m \ge 2$ の括弧内も成り立つ。
  3. （(2)）$m \ge 2$ を固定する。$O'' := O_{m-1} \cap \{(x, y) \in E^2 : x - y \in H_0\}$（$\Delta_E$ を含む開集合）とおく。各 $x \in U'$ に対し $(x, x) \in O''$ より、$x \in M_x \subseteq U'$（開）と $\mathbf 0 \in H'_x$（開）を $\mathrm{box}(M_x, H'_x) \subseteq O''$ にとり、$\mathcal B$ が開基ゆえ $k_x \ge 1$ と $M^{(x)} \in \mathcal B_{k_x}$ で $x \in M^{(x)} \subseteq M_x$、$\mathcal H$ が $\mathbf 0$ の近傍基ゆえ $H^{(x)} \in \mathcal H$ で $H^{(x)} \subseteq H'_x \cap H_0 \cap G_{k_x}$ をとる。すると $\mathrm{box}(M^{(x)}, H^{(x)}) \in \mathcal C$ かつ $M^{(x)} \subseteq V_0$, $H^{(x)} \subseteq H_0$, $\mathrm{box}(M^{(x)}, H^{(x)}) \subseteq O_{m-1}$ より $\mathrm{box}(M^{(x)}, H^{(x)}) \in \mathcal P_2^+(\alpha, m)$。$A_m^{(2)} := \bigl(\bigcup_{x \in U'} \mathrm{box}(M^{(x)}, H^{(x)})\bigr) \cup \bigl((E \setminus \operatorname{cl} U_*) \times E\bigr)$ は $\Delta_E$ を含む開集合で、$(U_* \times E) \cap A_m^{(2)} \subseteq S_2^+(\alpha, m)$ である。∎

---

### D-L5（帰納的局所有限被覆）
- **主張**: $E$ の開集合 $V_1, U'_3$ が $\operatorname{cl} U'_3 \subseteq V_1$ を満たし、各 $s \ge 1$ に対して $\Delta_E$ を含む開集合 $O_s \subseteq E^2$ および $V_1$ 上の条件「各 $x \in V_1$ と任意の開近傍 $I \ni x$（$I \subseteq V_1$）に対し、$k \ge 1$, $M \in \mathcal B_k$, $H \in \mathcal H$ が存在し、$x \in M \subseteq I$, $H \subseteq G_k$, $\mathrm{box}(M, H) \subseteq O_s$ かつ $M, H$ が追加条件 $(\star_s)$（$x$ と $s$ に依存し、$M$ をより小さい開近傍に・$H$ をより小さい $\mathbf 0$ の近傍に縮めても保たれる単調な条件）を満たす」が成り立つとする。このとき、各 $s \ge 1$ について次の (1)〜(3) を満たす、$E$ の局所有限な開被覆 $\{Q_\gamma^{(s)}\}_{\gamma \in \Gamma_s}$、部分集合 $\Gamma_s^{\mathrm{good}} \subseteq \Gamma_s$、各 $\gamma \in \Gamma_s^{\mathrm{good}}$ に対する $(x_\gamma^{(s)}, k_\gamma^{(s)}, M_\gamma^{(s)}, H_\gamma^{(s)})$、および $\Delta_E$ を含む対称開集合 $V_0^{(s)} \subseteq E^2$ の列が存在する。
  1. $V_0^{(1)} \supseteq V_0^{(2)} \supseteq \dots$。各 $\gamma \in \Gamma_s^{\mathrm{good}}$ で $Q_\gamma^{(s)} \subseteq M_\gamma^{(s)} \in \mathcal B_{k_\gamma^{(s)}}$, $H_\gamma^{(s)} \in \mathcal H$, $H_\gamma^{(s)} \subseteq G_{k_\gamma^{(s)}}$, $\mathrm{box}(M_\gamma^{(s)}, H_\gamma^{(s)}) \subseteq O_s$ かつ $(\star_s)$ を満たす。各 $\gamma \in \Gamma_s \setminus \Gamma_s^{\mathrm{good}}$ で $Q_\gamma^{(s)} \subseteq E \setminus \operatorname{cl} U'_3$。
  2. 任意の $s \ge 1$、任意の $a \in U'_3$ に対し、ある $\gamma \in \Gamma_s^{\mathrm{good}}$ で $a \in Q_\gamma^{(s)} \subseteq M_\gamma^{(s)}$。さらに $(a, b) \in V_0^{(s)}$ ならば、$a \in \operatorname{cl} Q_\gamma^{(s)}$ を満たす**全ての** $\gamma \in \Gamma_s^{\mathrm{good}}$ で $a - b \in H_\gamma^{(s)}$。
  3. 任意の $1 \le t < s$、任意の $a \in U'_3$、任意の $\gamma \in \Gamma_s^{\mathrm{good}}$ に対し、$a \in Q_\gamma^{(s)}$ ならばある $\gamma' \in \Gamma_t^{\mathrm{good}}$ が存在し、$a \in M_\gamma^{(s)} \subseteq Q_{\gamma'}^{(t)} \subseteq M_{\gamma'}^{(t)}$（したがって $(a, b) \in V_0^{(t)}$ なら $a - b \in H_{\gamma'}^{(t)}$）。
- **依存**: `[L-0025]`, `[L-0269]`, `[D-L2]`
- **証明**:
  1. $s \ge 1$ に関する帰納法で構成する。$s \ge 1$ において、$1 \le t < s$ の組は構成済みとする（$s = 1$ では空）。各 $x \in V_1$ に対し、$1 \le t < s$ の各 $t$ で $x \in Q_{\gamma_t(x)}^{(t)}$ なる $\gamma_t(x) \in \Gamma_t$ を 1 つ選び、$I_s(x) := V_1 \cap \bigcap_{1 \le t < s} Q_{\gamma_t(x)}^{(t)}$（$s = 1$ では $V_1$）とおく。$I_s(x)$ は $x$ の開近傍で $I_s(x) \subseteq V_1$ である。仮定により $k_x^{(s)} \ge 1$, $M_x^{(s)} \in \mathcal B_{k_x^{(s)}}$, $H_x^{(s)} \in \mathcal H$ を $x \in M_x^{(s)} \subseteq I_s(x)$, $H_x^{(s)} \subseteq G_{k_x^{(s)}}$, $\mathrm{box}(M_x^{(s)}, H_x^{(s)}) \subseteq O_s$ かつ $(\star_s)$ を満たすように選ぶ。
  2. $\mathcal U_s := \{M_x^{(s)} : x \in V_1\} \cup \{E \setminus \operatorname{cl} U'_3\}$ は $E$ の開被覆である（$\operatorname{cl} U'_3 \subseteq V_1$）。$E$ のパラコンパクト性（`[L-0025]`(a)）より局所有限な開細分 $\{Q_\gamma^{(s)}\}_{\gamma \in \Gamma_s}$ をとる。各 $\gamma \in \Gamma_s$ について、$Q_\gamma^{(s)} \subseteq M_x^{(s)}$ なる $x \in V_1$ が存在すれば $\gamma \in \Gamma_s^{\mathrm{good}}$ としてその 1 つを $x_\gamma^{(s)}$ とし、$(k_\gamma^{(s)}, M_\gamma^{(s)}, H_\gamma^{(s)}) := (k_x^{(s)}, M_x^{(s)}, H_x^{(s)})$ と定める。そうでなければ $\gamma \notin \Gamma_s^{\mathrm{good}}$ とし、細分の定義より $Q_\gamma^{(s)} \subseteq E \setminus \operatorname{cl} U'_3$ である。
  3. 局所有限な族の閉包をとった族 $\{\operatorname{cl} Q_\gamma^{(s)}\}_{\gamma \in \Gamma_s}$ も局所有限である。集合
     $$L_s := \{(a, b) \in E^2 : \forall \gamma \in \Gamma_s^{\mathrm{good}},\ a \in \operatorname{cl} Q_\gamma^{(s)} \implies a - b \in H_\gamma^{(s)}\}$$
     が $\Delta_E$ を含む開集合であることを示す。$\Delta_E \subseteq L_s$ は $\mathbf 0 \in H_\gamma^{(s)}$ による。任意の $a_0 \in E$ に対し、局所有限性より $a_0 \in \operatorname{cl} Q_\gamma^{(s)}$ なる $\gamma \in \Gamma_s^{\mathrm{good}}$ は有限個（その集合を $F_{a_0}$ とおく）であり、$K_{a_0} := \bigcup \{\operatorname{cl} Q_\gamma^{(s)} : \gamma \in \Gamma_s^{\mathrm{good}} \setminus F_{a_0}\}$ は閉集合で $a_0 \notin K_{a_0}$ である。$H_* := \bigcap_{\gamma \in F_{a_0}} H_\gamma^{(s)}$（$F_{a_0} = \emptyset$ なら $E$）は $\mathbf 0$ の開近傍であり、$\{(a, b) \in E^2 : a \in E \setminus K_{a_0},\ a - b \in H_*\}$ は $(a_0, a_0)$ の開近傍として $L_s$ に含まれる。そこで $V_0^{(s)} := L_s \cap L_s^{-1}$（$s \ge 2$ ではさらに $V_0^{(s-1)}$ との共通部分）とおくと、$V_0^{(s)}$ は $\Delta_E$ を含む対称開集合で (1) と (2) を満たす（$a \in U'_3$ なら $a \notin E \setminus \operatorname{cl} U'_3$ ゆえ $a$ を含む $Q_\gamma^{(s)}$ は $\gamma \in \Gamma_s^{\mathrm{good}}$ に属する）。
  4. （(3)）$1 \le t < s$, $a \in U'_3$, $\gamma \in \Gamma_s^{\mathrm{good}}$, $a \in Q_\gamma^{(s)}$ とする。構成より $a \in Q_\gamma^{(s)} \subseteq M_\gamma^{(s)} \subseteq I_s(x_\gamma^{(s)}) \subseteq Q_{\gamma'}^{(t)}$（ただし $\gamma' := \gamma_t(x_\gamma^{(s)}) \in \Gamma_t$）。もし $\gamma' \notin \Gamma_t^{\mathrm{good}}$ ならば $a \in Q_{\gamma'}^{(t)} \subseteq E \setminus \operatorname{cl} U'_3$ となり $a \in U'_3$ に矛盾する。よって $\gamma' \in \Gamma_t^{\mathrm{good}}$ であり、$M_\gamma^{(s)} \subseteq Q_{\gamma'}^{(t)} \subseteq M_{\gamma'}^{(t)}$。さらに $a \in Q_{\gamma'}^{(t)} \subseteq \operatorname{cl} Q_{\gamma'}^{(t)}$ なので (2) より $(a, b) \in V_0^{(t)} \implies a - b \in H_{\gamma'}^{(t)}$。∎

---

### D-L6（$V(\alpha)$ の開性）
- **主張**: 全ての $\alpha = (U, (O_m)_{m \ge 1}) \in \mathcal A$ について、$V(\alpha)$ は $Y_{3,1}$ の開集合である。
- **依存**: `[L-0002]`, `[L-0047]`, `[L-0385]`, `[L-0387]`, `[L-0417]`, `[D-L1]`, `[D-L2]`, `[D-L3]`, `[D-L4]`, `[D-L5]`
- **証明**:
  任意の $g_0 \in V(\alpha)$ をとり、$V(\alpha)$ が $g_0$ の $Y_{3,1}$ における近傍を含むことを示す。$|\operatorname{supp} g_0|$ で 3 つの場合に分ける。

  **場合 1：$|\operatorname{supp} g_0| = 3$。**
  $g_0$ は $V_3, V_4, V_5$ のいずれかの片の $\Phi(B) \cap Y_3^\circ$ に属する（$\Phi$ は $\Phi^{(3)}_m, \Phi^{(4)}_{m,r}, \Phi^{(5)}_{m,r}$ のいずれか、$B$ は $E^3$ の開集合）。$g_0 = \Phi(p_1, p_2, p_3)$（$p_1, p_2, p_3$ 相異なる）となる $(p_1, p_2, p_3) \in B$ をとる。$B$ は開集合ゆえ互いに素な開近傍 $W_1 \ni p_1, W_2 \ni p_2, W_3 \ni p_3$ を $W_1 \times W_2 \times W_3 \subseteq B$ にとれる。D-L1(4b) の開近傍 $Q$ の任意の元 $g$ は $\Phi(q_1, q_2, q_3)$（$q_l \in W_l$）の形なので $g \in \Phi(B) \cap Y_3^\circ \subseteq V(\alpha)$。

  **場合 2：$|\operatorname{supp} g_0| = 1$（すなわち $g_0 = [x_0] \in V_1(\alpha)$, $x_0 \in U$）。**
  1. D-L4 の $U_* \ni x_0$ と $A_m^{(3)}$（$m \ge 1$）、$A_m^{(2)}$（$m \ge 2$）をとる。$x_0 \in U_* \subseteq U$。
  2. （$V_{3b}$ 用の $Z_0, V_0, H_{2,0}$）$(x_0, x_0) \in \Delta_E \subseteq O_1$（開）かつ $x_0 \in U$（開）より、$x_0 \in Z_0 \subseteq U$ なる開集合 $Z_0$ を $Z_0 \times Z_0 \subseteq O_1$ にとる。加減法の連続性より $x_0$ の開近傍 $V_0 \subseteq Z_0$ と $H_{2,0} \in \mathcal H$ を $V_0 - H_{2,0} \subseteq Z_0$ かつ $(V_0 - H_{2,0}) + H_{2,0} \subseteq Z_0$ にとる。
  3. （D-L5 の適用）$V_1 \subseteq V_0 \cap U_*$（開、$x_0 \in V_1$）と $H_1 \in \mathcal H$（$H_1 \subseteq H_{2,0}$）を $V_1 \pm H_1 \subseteq U$ かつ $V_1 - H_1 - H_1 \subseteq U$ にとり、正則性より開集合 $U'_3, U_3$ を $x_0 \in U_3 \subseteq \operatorname{cl} U_3 \subseteq U'_3 \subseteq \operatorname{cl} U'_3 \subseteq V_1$ にとる。各 $s \ge 1$ について追加条件 $(\star_s)$ を「$M \subseteq V_1$ かつ $H \subseteq H_1$」（単調条件）とし、D-L5 を適用して $\{Q_\gamma^{(s)}\}$, $\Gamma_s^{\mathrm{good}}$, $(k_\gamma^{(s)}, M_\gamma^{(s)}, H_\gamma^{(s)})$, $V_0^{(s)}$（$s \ge 1$）を得る。各 $\gamma \in \Gamma_s^{\mathrm{good}}$ について $\mathrm{box}(M_\gamma^{(s)}, H_\gamma^{(s)}) \in \mathcal P_2^+(\alpha, s+1)$ である（$M_\gamma^{(s)} \subseteq V_1$, $H_\gamma^{(s)} \subseteq H_1$, $\mathrm{box} \subseteq O_s$ による）。
  4. （$s = 0$ の近傍）$x_0 \in U_3 \subseteq \operatorname{cl} U_3 \subseteq U'_3$ に対し連続関数 $\psi : E \to [0, 1]$ を $\psi|_{\operatorname{cl} U_3} = 0$, $\psi|_{E \setminus U'_3} = 1$ にとり、また $x_0 \in U_3$ に対し連続関数 $\varphi : E \to [0, 1]$ を $\varphi(x_0) = 0$, $\varphi|_{E \setminus U_3} = 1$ にとる。$\widetilde V_0^{(0)} := \{(a, b) \in E^2 : |\varphi(a) - \varphi(b)| < 1/2,\ |\psi(a) - \psi(b)| < 1/2,\ a - b \in H_{2,0},\ b - a \in H_{2,0}\} \cap A_1^{(3)} \cap (A_1^{(3)})^{-1}$ とおき、各 $s \ge 1$ で $\widetilde V_0^{(s)} := \widetilde V_0^{(0)} \cap V_0^{(s)} \cap A_s^{(3)} \cap (A_s^{(3)})^{-1} \cap A_{s+1}^{(2)} \cap (A_{s+1}^{(2)})^{-1}$ とおく。各 $\widetilde V_0^{(s)}$ は $\Delta_E$ を含む対称開集合で減少列をなす。とくに $(a, x_0) \in \widetilde V_0^{(0)} \implies a \in U_3$、$u \in U_3 \land (u, v) \in \widetilde V_0^{(0)} \implies v \in U'_3$ である。
  5. （$W'$ の構成）各 $s \ge 0$ に対し D-L1(3) を $O := \widetilde V_0^{(s)}$ に適用して対称開集合列 $(\widetilde V_k^{(s)})_{k \ge 0}$ をとり、$i \ge 1$ で $W'_i := \bigcap_{0 \le s \le i} \widetilde V_{i-s+1}^{(s)}$ とおく。$W' \in \mathcal W(E)$ は対称で、D-L1(3) より「番号が全て $s$ 以上（$s \ge 1$、または $s = 0$ で全て $1$ 以上）の相異なる正整数である有向道の両端は $\widetilde V_0^{(s)}$ に属する」。
  6. （$([x_0] + U(W')) \cap Y_{3,1} \subseteq V(\alpha)$ の検証）$g \in ([x_0] + U(W')) \cap Y_{3,1}$ をとり、$h := g - [x_0] = \sum_{l=1}^L ([a_l] - [b_l])$（$(a_l, b_l) \in W'_{i_l}$, $i_l$ 相異なる）に D-L1(2b)(2c) のフロー分解を適用する（$g = [x_0]$ なら $g \in V_1(\alpha)$）。D-L1(1) の 5 型すべてを確認する：
     - **Type 1**（$g = [x], x \neq x_0$）：1 本の道 $x \to x_0$（番号 $\ge 1$）より $(x, x_0) \in \widetilde V_0^{(0)} \implies x \in U_3 \subseteq U \implies g \in V_1(\alpha)$。
     - **Type 2**（$g = m[x] + (1-m)[y], m \ge 2, x \neq y$）：
       - $x_0 \notin \{x, y\}$：$x \to x_0$（$\ge 1$）より $x \in U_3 \subseteq U_*$；$x \to y$ が $m - 1$ 本より $(x, y) \in \widetilde V_0^{(m-1)} \subseteq A_m^{(2)}$。
       - $x_0 = x$：$x \in U_*$、$x \to y$ が $m - 1$ 本より $(x, y) \in A_m^{(2)}$。
       - $x_0 = y$：$x \to x_0$ が $m \ge 1$ 本より $(x, x_0) \in \widetilde V_0^{(m)} \subseteq \widetilde V_0^{(0)} \cap \widetilde V_0^{(m-1)}$、よって $x \in U_3 \subseteq U_*$ かつ $(x, y) \in A_m^{(2)}$。
       いずれでも D-L4(2) より $(x, y) \in S_2^+(\alpha, m)$、よって $g \in V_2^+(\alpha) \subseteq V(\alpha)$。
     - **Type 3**（$g = [x] + m([y] - [z]), m \ge 1$, $x, y, z$ 相異なる）：
       - $m = 1$：$x_0 \notin \{x, y, z\}$ なら $(x, y)$ の入れ替えで $x \to x_0$ と $y \to z$ の 2 本になり、一方の最小番号 $\ge 1$・他方 $\ge 2$ ゆえどちらも $\widetilde V_0^{(0)}$ に属し、$x \in U_3 \subseteq U_*$ かつ $(y, z) \in A_1^{(3)}$。$x_0 = x$ は $x \in U_*$ かつ $(y, z) \in \widetilde V_0^{(0)} \subseteq A_1^{(3)}$。$x_0 = y$ は $(x, y)$ を入れ替えて同じ。$x_0 = z$ は $x \to x_0$ と $y \to x_0$ の 2 本より $x \in U_3 \subseteq U_*$ かつ $(y, z) \in A_1^{(3)}$。D-L4(1) より $(x, y, z) \in D(U, O_1)$、よって $g \in V_{3a}^{(1)}(\alpha)$。
       - $m \ge 2$：$x_0 \notin \{x, y, z\}$ なら (i) $x \to x_0$（$\ge 1$）と $y \to z$（$m$ 本）のとき $x \in U_3 \subseteq U_*$ かつ $(y, z) \in \widetilde V_0^{(m)} \subseteq A_m^{(3)}$、D-L4(1) より $g \in V_{3a}^{(\ge 2)}(\alpha)$；(ii) $y \to x_0$（$\ge 1$）、$x \to z$（$\ge 1$）、$y \to z$（$m - 1$ 本）のとき $y \in U_3 \subseteq U'_3$、$(x, z) \in \widetilde V_0^{(0)}$（よって $x - z \in H_{2,0}$）、$(y, z) \in \widetilde V_0^{(m-1)} \subseteq V_0^{(m-1)}$。D-L5(2) より $\gamma \in \Gamma_{m-1}^{\mathrm{good}}$ で $y \in M_\gamma^{(m-1)}$ かつ $y - z \in H_\gamma^{(m-1)}$。ここで $M_\gamma^{(m-1)} \subseteq V_1 \subseteq V_0 \cap U$、$H_\gamma^{(m-1)} \subseteq H_1 \subseteq H_{2,0}$、$\mathrm{box}(M_\gamma^{(m-1)}, H_\gamma^{(m-1)}) \subseteq O_{m-1}$ であり、任意の $(x', y', z')$（$y' \in M_\gamma^{(m-1)}, y' - z' \in H_\gamma^{(m-1)}, x' - z' \in H_{2,0}$）について $z' \in V_0 - H_{2,0} \subseteq Z_0$、$x' \in (V_0 - H_{2,0}) + H_{2,0} \subseteq Z_0 \subseteq U$、$(x', z') \in Z_0 \times Z_0 \subseteq O_1$ が成り立つので $g \in V_{3b}(\alpha)$。$x_0 = x$ と $x_0 = z$ は (i) と同様に $V_{3a}^{(\ge 2)}(\alpha)$、$x_0 = y$ は (ii) と同様に $V_{3b}(\alpha)$ に入る。
     - **Type 4**（$g = (m+r)[x_1] - r[x_2] + (1-m)[y], m \ge 2, r \ge 1$, $x_1, x_2, y$ 相異なる）：$a := m - 1 \ge 1, b := r \ge 1$ とおく。フロー分解は $x_0$ の位置に関わらず $x_1 \in U'_3$（$x_0 = x_1$ は自明、$x_0 \notin \{x_1, x_2, y\}$ は $x_1 \to x_0$ より $x_1 \in U_3 \subseteq U'_3$、$x_0 = y$ は $x_1 \to x_0$ が $m$ 本ゆえ $\widetilde V_0^{(m)} \subseteq \widetilde V_0^{(0)}$ より $x_1 \in U_3 \subseteq U'_3$、$x_0 = x_2$ は $x_1 \to x_0$ が $r+1$ 本ゆえ同様に $x_1 \in U_3 \subseteq U'_3$）、$(x_1, y) \in \widetilde V_0^{(a)} \subseteq V_0^{(a)}$、および $(x_1, x_2) \in \widetilde V_0^{(b)} \subseteq V_0^{(b)}$ を与える。
       - $a \le b$ のとき：D-L5(2) より $x_1 \in Q_\gamma^{(b)} \subseteq M_\gamma^{(b)}$ かつ $x_1 - x_2 \in H_\gamma^{(b)}$ なる $\gamma \in \Gamma_b^{\mathrm{good}}$ がある。$a = b$ なら $x_1 \in \operatorname{cl} Q_\gamma^{(a)}$ より $x_1 - y \in H_\gamma^{(a)}$ なので $M_1 := M' := M_\gamma^{(a)}, H_1 := H_2 := H_\gamma^{(a)}$ とおく。$a < b$ なら D-L5(3) より $x_1 \in M_\gamma^{(b)} \subseteq Q_{\gamma'}^{(a)} \subseteq M_{\gamma'}^{(a)}$ かつ $x_1 - y \in H_{\gamma'}^{(a)}$ なる $\gamma' \in \Gamma_a^{\mathrm{good}}$ があるので $M_1 := M_{\gamma'}^{(a)}, M' := M_\gamma^{(b)}, H_1 := H_{\gamma'}^{(a)}, H_2 := H_\gamma^{(b)}$ とおく。いずれでも $\mathrm{box}(M_1, H_1) \in \mathcal P_2^+(\alpha, m)$、$\mathrm{box}(M', H_2) \in \mathcal P_2^+(\alpha, r+1)$ なので $g \in V_{4a}(\alpha)$。
       - $b < a$ のとき：$a$ と $b$ の役割を入れ替え、D-L5(2)(3) から $\gamma \in \Gamma_a^{\mathrm{good}}, \gamma' \in \Gamma_b^{\mathrm{good}}$ を得て $M' := M_\gamma^{(a)} \subseteq M_2 := M_{\gamma'}^{(b)}, H_1 := H_\gamma^{(a)}, H_2 := H_{\gamma'}^{(b)}$ とおくと $g \in V_{4b}(\alpha)$。
     - **Type 5**（$g = m[x] + r[y_2] - (m+r-1)[y_1], m, r \ge 2$, $x, y_1, y_2$ 相異なる）：フロー分解は次の 2 つのいずれかになる。
       - (5-I) $y_1 \in U'_3$、$(y_1, x) \in \widetilde V_0^{(m-1)} \subseteq V_0^{(m-1)}$、$(y_1, y_2) \in \widetilde V_0^{(r)} \subseteq V_0^{(r)}$（これは $x_0 = y_1$、$x_0 = x$、および $x_0 \notin \{x, y_1, y_2\}$ で $x \to x_0$ の場合に起こる；後二者では $x \in U_3$ と $(x, y_1) \in \widetilde V_0^{(m-1)} \subseteq \widetilde V_0^{(0)}$ から $y_1 \in U'_3$ が従う）。$a := m - 1, b := r$ に対し Type 4 と全く同様に D-L5(2)(3) を適用すれば、$a \le b$ で $g \in V_{5a_1}(\alpha)$、$b < a$ で $g \in V_{5b_1}(\alpha)$ を得る。
       - (5-II) $y_1 \in U'_3$、$(y_1, y_2) \in \widetilde V_0^{(r-1)} \subseteq V_0^{(r-1)}$、$(y_1, x) \in \widetilde V_0^{(m)} \subseteq V_0^{(m)}$（$x_0 = y_2$ および $x_0 \notin \{x, y_1, y_2\}$ で $y_2 \to x_0$ の場合；$y_2 \in U_3$ と $(y_2, y_1) \in \widetilde V_0^{(r-1)} \subseteq \widetilde V_0^{(0)}$ から $y_1 \in U'_3$）。$a := r - 1, b := m$ に対し D-L5(2)(3) を適用すれば、$a \le b$ で $g \in V_{5a_2}(\alpha)$、$b < a$ で $g \in V_{5b_2}(\alpha)$ を得る。

  **場合 3：$|\operatorname{supp} g_0| = 2$（すなわち $g_0 = m[x_0] + (1-m)[y_0] \in V_2^\pm(\alpha)$, $m \ge 2$, $x_0 \neq y_0$）。**
  $(x_0, y_0) \in C_0^{\pm 1}$（$C_0 = \mathrm{box}(M_1, H_1) \in \mathcal P_2^+(\alpha, m)$）とする（符号 $\sigma \in \{+, -\}$ で $g_0 \in V_2^\sigma(\alpha)$ とする）。
  1. $x_0, y_0$ の互いに素な開近傍 $W_1 \ni x_0, W_2 \ni y_0$ を次の有限個の条件すべてを満たすようにとる（各条件の成立を 1 行ずつ確かめる）：
     - **(c0)** $W_1 \times W_2 \subseteq C_0$（$\sigma = +$）または $W_2 \times W_1 \subseteq C_0$（$\sigma = -$）（$C_0^{\pm 1}$ は開）。よって $(x, y) \in W_1 \times W_2 \implies \Phi^{(2)}_m(x, y) \in V_2^\sigma(\alpha)$。
     - **(c1)** $W_1 \subseteq U$ かつ $W_2 \subseteq U$（$M_1 \subseteq U$ かつ $M_1 - H_1 \subseteq U$）。
     - **(c2)** $a_1 = 1, a_2 = m - 1$ について：$\sigma = +$ なら $W_1 \subseteq M_1$ かつ $W_1 \times W_2 \subseteq C_0$ とし、$m = 2$ では $M_1 \times C_0 \in \mathcal P(U, O_1)$（$M_1 \subseteq U, M_1 + H_1 \subseteq U, C_0 \subseteq O_1$）より $W_1 \times W_1 \times W_2 \subseteq D(U, O_1)$、$m \ge 3$ では $M_1 \times C_0 \in \mathcal P_{3a}(\alpha, m-1)$ より $W_1 \times W_1 \times W_2 \subseteq \bigcup \mathcal P_{3a}(\alpha, m-1)$。$\sigma = -$ なら $x_0 \in M_1 - H_1 \subseteq U$, $y_0 \in M_1 \subseteq U$, $2x_0 - y_0 \in M_1 - H_1 - H_1 \subseteq U$ より、開 $W_a \ni y_0$（$W_a \subseteq M_1$）, $W_b \ni x_0$（$W_b \subseteq U$）, $H'_0 \ni \mathbf 0$ を $W_a \times W_b \subseteq C_0$, $W_b - H'_0 \subseteq U$,（$m=2$ ならさらに $(W_b - H'_0) + W_b - W_a \subseteq U$）にとり、$M' \in \mathcal B_{j_0}$ ($y_0 \in M' \subseteq W_a$), $M_0 \in \mathcal B_k$ ($x_0 \in M_0 \subseteq W_b$), $H_0 \in \mathcal H$ ($H_0 \subseteq H'_0 \cap G_{j_0} \cap G_k$) をとって $W_1 \subseteq M_0, W_2 \subseteq M', W_1 - W_1 \subseteq H_0$ とすれば $W_1 \times W_1 \times W_2 \subseteq \bigcup \mathcal P_{3c}(\alpha, m-1)$。
     - **(c3)** $r' = 1$ の Type 3（$g = [y_2] + m([x] - [y_1])$）について：$(x_0, y_0, y_0)$ に対し $x_0, y_0 \in U$, $(y_0, y_0) \in \Delta_E \subseteq O_1$ なので、(c2) の $\sigma = -$ と全く同様に $B \in \mathcal P_{3b'}^\sigma(\alpha, m)$ を $(x_0, y_0, y_0) \in \{(x, y_1, y_2) : (x, y_1, y_2) \in B\text{（座標順 }(y_2, x, y_1)\text{）}\}$ となるようにとり（すなわち $W_a \ni x_0, W_b \ni y_0, H'_0 \ni \mathbf 0$ で $W_a \times W_b \subseteq C_0$（$\sigma=+$）または $W_b \times W_a \subseteq C_0$（$\sigma=-$）、$W_b - H'_0 \subseteq U$, $(W_b - H'_0) \times W_b \subseteq O_1$）、$W_1 \subseteq M', W_2 \subseteq M_0, W_2 - W_2 \subseteq H_0$ とする。
     - **(c4)** $a_1, a_2 \ge 2$ で $a_1 + a_2 = m$ なる有限個の組 $(a_1, a_2)$ それぞれ（Type 5 で $(m', r') = (a_1, a_2)$）：$a_1 - 1 < m - 1$ かつ $a_2 < m - 1$（$a_1 \ge 2$ ゆえ）なので $O_{m-1} \subseteq O_{a_1 - 1} \cap O_{a_2}$、よって $(x_0, y_0) \in O_{a_1 - 1} \cap O_{a_2}$。$W_a \ni x_0$（$W_a \subseteq U$）, $W_b \ni y_0$, $H'_0 \ni \mathbf 0$ を $W_a \times W_b \subseteq C_0$（$\sigma=+$）または $W_b \times W_a \subseteq C_0$（$\sigma=-$）、$W_a \times W_b \subseteq O_{a_1 - 1}$, $(W_a - H'_0) \times W_b \subseteq O_{a_2}$ にとり、$M_0 \in \mathcal B_k$ ($x_0 \in M_0 \subseteq W_a$), $M' \in \mathcal B_{j_0}$ ($y_0 \in M' \subseteq W_b$), $H_0 \in \mathcal H$ ($H_0 \subseteq H'_0 \cap G_k \cap G_{j_0}$) を選んで $W_1 \subseteq M_0, W_2 \subseteq M', W_1 - W_1 \subseteq H_0$ とすれば、$g \in V_{5e}^\sigma(\alpha)$。
     - **(c5)** $p, q \ge 1$ で $p + q = m - 1$ なる有限個の組 $(p, q)$ それぞれ（Type 4 で $(m', r') = (p+1, q)$, $m' + r' = m$）：$p < m - 1$ かつ $q < m - 1$ なので $O_{m-1} \subseteq O_p \cap O_q$。$W_a \ni x_0$（$W_a \subseteq U$）, $W_b \ni y_0$, $H'_0 \ni \mathbf 0$ を $W_a \times W_b \subseteq C_0$（$\sigma=+$）または $W_b \times W_a \subseteq C_0$（$\sigma=-$）、$W_a \times (W_b - H'_0) \subseteq O_p$, $W_a \times W_b \subseteq O_q$ にとり、$M' \in \mathcal B_{j_0}$ ($x_0 \in M' \subseteq W_a$), $M_0 \in \mathcal B_k$ ($y_0 \in M_0 \subseteq W_b$), $H_0 \in \mathcal H$ ($H_0 \subseteq H'_0 \cap G_{j_0} \cap G_k$) を選んで $W_1 \subseteq M', W_2 \subseteq M_0, W_2 - W_2 \subseteq H_0$ とすれば、$g \in V_{4e}^\sigma(\alpha)$。
     - **(c6)** 無限族 $V_{4a}$/ $V_{4c}$ 用の固定枠：
       - $\sigma = +$ のとき：開 $W_1^0 \ni x_0$ を $\operatorname{cl} W_1^0 \subseteq M_1$ かつ $W_1^0 \times W_2 \subseteq C_0$ にとり（$W_1 \subseteq W_1^0$ とする）。
       - $\sigma = -$ のとき：開 $M_0^{(4)} \ni x_0$（$M_0^{(4)} \subseteq U$）と開 $W_2'^{(4)} \ni y_0$（$W_2'^{(4)} \subseteq M_1$）を $W_2'^{(4)} \times M_0^{(4)} \subseteq C_0$ にとり、$j_0^{(4)} \ge 1$ と $N_2^{(4)} \in \mathcal B_{j_0^{(4)}}$ を $y_0 \in N_2^{(4)} \subseteq W_2'^{(4)}$ にとる。開 $W_1^0 \ni x_0$ を $\operatorname{cl} W_1^0 \subseteq M_0^{(4)}$ にとり、$W_1 \subseteq W_1^0$, $W_2 \subseteq N_2^{(4)}$ とする。
     - **(c7)** 無限族 $V_{5c}^\sigma$ 用の固定枠：
       - $j_0^{(5)} \ge 1$, $M'^{(5)} \in \mathcal B_{j_0^{(5)}}$ ($x_0 \in M'^{(5)} \subseteq U$) および開 $W_2'^{(5)} \ni y_0$ ($W_2'^{(5)} \subseteq U$) を $M'^{(5)} \times W_2'^{(5)} \subseteq C_0$（$\sigma=+$）または $W_2'^{(5)} \times M'^{(5)} \subseteq C_0$（$\sigma=-$）にとり、開 $W_2^0 \ni y_0$ を $\operatorname{cl} W_2^0 \subseteq W_2'^{(5)}$ にとり、$W_1 \subseteq M'^{(5)}$, $W_2 \subseteq W_2^0$ とする。
  2. （各 $r \ge 1$ に対する $\Delta_E$ の対称開近傍 $V^{(r)}$ の構成）
     - **(Type 4 用)**：$E_4 := M_1$（$\sigma=+$）または $E_4 := M_0^{(4)}$（$\sigma=-$）とおく。$\operatorname{cl} W_1 \subseteq \operatorname{cl} W_1^0 \subseteq E_4$。各 $r \ge 1$ について D-L5（$s = r$ の 1 段分だけ、すなわちパラコンパクト細分）を $E_4, W_1$ および $O_r$ に適用し、$\mathrm{box}(M, H) \in \mathcal P_2^+(\alpha, r+1)$（$M \subseteq E_4$、$\sigma = -$ のときはさらに $H \subseteq G_{j_0^{(4)}}$）となる局所有限被覆から対称開集合 $V_4^{(r)} \supseteq \Delta_E$ を作る。すると $x_1 \in W_1 \land (x_1, x_2) \in V_4^{(r)} \implies$ ある $k \ge 1, M_0 \in \mathcal B_k, H_0 \in \mathcal H$ で $x_1 \in M_0 \subseteq E_4$, $x_1 - x_2 \in H_0$, $H_0 \subseteq G_k$（$\sigma=-$ ならさらに $H_0 \subseteq G_{j_0^{(4)}}$）, $\mathrm{box}(M_0, H_0) \in \mathcal P_2^+(\alpha, r+1)$ が成り立つ。
     - **(Type 5 用)**：各 $r \ge 2$ について同様に $W_2'^{(5)}, W_2, O_r$ にパラコンパクト細分を適用し、$\mathrm{box}(M, H) \in \mathcal P_2^+(\alpha, r+1)$（$M \subseteq W_2'^{(5)}$, $H \subseteq G_{j_0^{(5)}}$）となる被覆から対称開集合 $V_5^{(r)} \supseteq \Delta_E$ を作る。すると $y_1 \in W_2 \land (y_1, y_2) \in V_5^{(r)} \implies$ ある $k \ge 1, M_0 \in \mathcal B_k, H_0 \in \mathcal H$ で $y_1 \in M_0 \subseteq W_2'^{(5)}$, $y_1 - y_2 \in H_0$, $H_0 \subseteq G_k \cap G_{j_0^{(5)}}$, $\mathrm{box}(M_0, H_0) \in \mathcal P_2^+(\alpha, r+1)$ が成り立つ。
     - （$V^{(r)}$ の統合）$\varphi_1, \varphi_2 : E \to [0, 1]$ を $\varphi_1(x_0) = 0, \varphi_1|_{E \setminus W_1} = 1, \varphi_2(y_0) = 0, \varphi_2|_{E \setminus W_2} = 1$、$\rho(a, b) := |\varphi_1(a) - \varphi_1(b)| + |\varphi_2(a) - \varphi_2(b)|$ とし、$V^{(0)} := \{\rho < 1/4\}$、各 $r \ge 1$ で $V^{(r)} := V^{(0)} \cap V_4^{(r)} \cap V_5^{(r)}$（$r=1$ では $V_5^{(1)} := E^2$）とおく。D-L1(3) により各 $r \ge 0$ に対し $(\widetilde V_k^{(r)})_{k \ge 0}$ を $\widetilde V_0^{(r)} \subseteq V^{(r)}$ にとり、$W'_i := \{\rho < 4^{-i}\} \cap \bigcap_{0 \le r \le i} \widetilde V_{i-r+1}^{(r)}$（$i \ge 1$）とおく。$Q := (g_0 + U(W')) \cap Y_{3,1}$ は $g_0$ の $Y_{3,1}$ における開近傍である。
  3. （$Q \subseteq V(\alpha)$ の確認）任意の $g \in Q$ に対し、D-L1(4c) より $\operatorname{supp} g \subseteq K_1 \cup K_2 \subseteq W_1 \cup W_2$（$K_1, K_2$ は相異なる成分）で、$K_1$ 上の係数和は $m$、$K_2$ 上の係数和は $1 - m$。
     - $|\operatorname{supp} g| = 2$：$g = m[x] + (1-m)[y]$（$x \in W_1, y \in W_2$）。(c0) より $g \in V_2^\sigma(\alpha)$。
     - $|K_1 \cap \operatorname{supp} g| = 2, |K_2 \cap \operatorname{supp} g| = 1$：$g = a_1[x_1] + a_2[x_2] + (1-m)[y]$（$x_1, x_2 \in K_1 \subseteq W_1, y \in K_2 \subseteq W_2, a_1 + a_2 = m, a_1, a_2 \neq 0$）。
       - $a_1, a_2 > 0$ のとき：(c2)（一方が $1$ のとき）または (c4)（両方 $\ge 2$ のとき）により $g \in V(\alpha)$。
       - 異符号のとき：WLOG $a_2 = -r$（$r \ge 1$）, $a_1 = m + r$。成分 $K_1$ 上の $g - g_0$ の辺のみをとり D-L1(2b)(2c) を適用すると、$K_1$ 上で供給 $m + r$（$x_1$）、需要 $m$（$x_0$）および $r$（$x_2$）ゆえ $x_1 \to x_2$ の道が $r$ 本あり、$(x_1, x_2) \in \widetilde V_0^{(r)} \subseteq V_4^{(r)}$。$x_1 \in W_1$ より上の (Type 4 用) から $M_0, H_0$ を得ると、$\sigma = +$ なら $g \in V_{4a}(\alpha)$（$M_0 \subseteq M_1$, $x_1 \in W_1, y \in W_2 \implies x_1 - y \in H_1$）、$\sigma = -$ なら $g \in V_{4c}(\alpha)$（$N_2^{(4)} \times M_0 \subseteq W_2'^{(4)} \times M_0^{(4)} \subseteq C_0$, $H_0 \subseteq G_{j_0^{(4)}} \cap G_k$）。
     - $|K_1 \cap \operatorname{supp} g| = 1, |K_2 \cap \operatorname{supp} g| = 2$：$g = m[x] + b_1[y_1] + b_2[y_2]$（$x \in K_1 \subseteq W_1, y_1, y_2 \in K_2 \subseteq W_2, b_1 + b_2 = 1 - m, b_1, b_2 \neq 0$）。
       - $b_1, b_2 < 0$ のとき：(c5) により $g \in V_{4e}^\sigma(\alpha)$。
       - 異符号のとき：WLOG $b_2 = r$（$r \ge 1$）, $b_1 = 1 - m - r$。$r = 1$ なら (c3) により $g \in V_{3b'}^\sigma(\alpha)$。$r \ge 2$ なら成分 $K_2$ 上の $g - g_0$ の辺（供給 $m-1$（$y_0$）および $r$（$y_2$）、需要 $m+r-1$（$y_1$））に D-L1(2b)(2c) を適用すると $y_2 \to y_1$ の道が $r$ 本あり、$(y_1, y_2) \in \widetilde V_0^{(r)} \subseteq V_5^{(r)}$（対称性）。$y_1 \in W_2$ より上の (Type 5 用) から $M_0, H_0$ を得ると、$M'^{(5)} \times M_0 \subseteq C_0$（$\sigma=+$）または $M_0 \times M'^{(5)} \subseteq C_0$（$\sigma=-$）、$H_0 \subseteq G_{j_0^{(5)}} \cap G_k$ より $g \in V_{5c}^\sigma(\alpha)$。

  以上で全 3 場合が示された。∎

---

### D-L7（$\{V(\alpha) : \alpha \in \mathcal A\}$ の閉包保存性）
- **主張**: 任意の添字集合 $\Lambda \subseteq \mathcal A$、任意の $g_0 \in Y_{3,1}$ に対し、
  $$g_0 \in \operatorname{cl}_{Y_{3,1}} \bigcup_{\alpha \in \Lambda} V(\alpha) \implies \exists \alpha \in \Lambda,\ g_0 \in \operatorname{cl}_{Y_{3,1}} V(\alpha).$$
  したがって集合族 $\mathcal V := \{V(\alpha) : \alpha \in \mathcal A\}$ は $Y_{3,1}$ で閉包保存（CP）である。
- **依存**: `[L-0385]`, `[L-0387]`, `[L-0417]`, `[D-L1]`, `[D-L2]`, `[D-L3]`
- **証明**:
  $V(\alpha) = \bigcup_{\ell=1}^{26} P_\ell(\alpha)$ は有限個の和であり、有限和の閉包は閉包の和なので、各片 $P_\ell$ について
  $$(\dagger) \qquad g_0 \in \operatorname{cl}_{Y_{3,1}} \bigcup_{\alpha \in \Lambda} P_\ell(\alpha) \implies \exists \alpha \in \Lambda,\ g_0 \in \operatorname{cl}_{Y_{3,1}} V(\alpha)$$
  を示せばよい（さらに集合族 $\mathcal S \subseteq \mathcal V$ に対しては各 $V \in \mathcal S$ に 1 つの $\alpha_V \in \mathcal A$ を選んで $\Lambda := \{\alpha_V : V \in \mathcal S\}$ に適用すれば $\operatorname{cl}_{Y_{3,1}} \bigcup \mathcal S \subseteq \bigcup_{V \in \mathcal S} \operatorname{cl}_{Y_{3,1}} V$ を得、逆包含は自明である）。

  （注意：以下の各段で、開集合 $B \subseteq E^3$ について $(p_1, p_2, p_3) \in \operatorname{cl}_{E^3} B$ かつ $\Phi(p_1, p_2, p_3) = g_0$ が得られたとき、$E$ が $T_1$ で孤立点を持たないため任意の空でない開集合は無限集合であることから、$B \cap \{(a, b, c) : a, b, c\text{ 相異なる}\}$ は $B$ で稠密であり、連続写像 $\Phi$ により $g_0 \in \operatorname{cl}_{Y_{3,1}}(\Phi(B) \cap Y_3^\circ) \subseteq \operatorname{cl}_{Y_{3,1}} V(\alpha)$ が従う。$E^2$ の開集合 $C$ と $\Phi^{(2)}_m$ についても同様に $C \cap \{a \neq b\}$ が $C$ で稠密ゆえ $g_0 \in \operatorname{cl}_{Y_{3,1}} V_2(\alpha)$ が従う。）

  各 $P_\ell$ を展開して、$g_0 \in \operatorname{cl}_{Y_{3,1}} \bigcup_{\iota \in I} \Phi_\iota(B_\iota)$（$B_\iota$ は各片の定義の単一の開集合、$\alpha_\iota \in \Lambda$）とおく。

  1. **$V_1$**：$g_0 \in \operatorname{cl}_{Y_{3,1}} \bigcup_{\alpha \in \Lambda} V_1(\alpha)$。$V_1(\alpha) \subseteq \eta(E)$（閉集合、`[L-0387]`(2)）かつ $\eta$ は埋め込みなので $g_0 = [p_0]$ かつ $p_0 \in \operatorname{cl}_E \bigcup_{\alpha \in \Lambda} U_\alpha$。$\mathcal H$ は CP ゆえある $\alpha \in \Lambda$ で $p_0 \in \operatorname{cl}_E U_\alpha$、連続性より $g_0 \in \operatorname{cl}_{Y_{3,1}} V_1(\alpha) \subseteq \operatorname{cl}_{Y_{3,1}} V(\alpha)$。

  2. **$V_2^+$ と $V_2^-$**：
     - $g_0 = [p_0]$（$|\operatorname{supp} g_0| = 1$）：$g_0$ の D-L1(5) の開近傍 $Q$（$W_1 \ni p_0$ 任意）に入る $g = \Phi^{(2)}_{m_\iota}(x, y) \in \Phi^{(2)}_{m_\iota}(C_\iota)$ では $x \in W_1$。かつ $x \in U_{\alpha_\iota}$ なので $p_0 \in \operatorname{cl}_E \bigcup_{\iota \in I} U_{\alpha_\iota}$。$\mathcal H$ の CP 性よりある $\iota$ で $p_0 \in \operatorname{cl}_E U_{\alpha_\iota}$、よって $g_0 \in \operatorname{cl}_{Y_{3,1}} V_1(\alpha_{\iota}) \subseteq \operatorname{cl}_{Y_{3,1}} V(\alpha_\iota)$。
     - $g_0 = q[p_1] + (1-q)[p_2]$（$q \ge 2, p_1 \neq p_2$）：D-L1(4c) より、$p_1, p_2$ の互いに素な開近傍 $W_1, W_2$ に対し十分近い $\Phi^{(2)}_{m_\iota}(x, y)$ は $x \in W_1, y \in W_2, m_\iota = q$ を満たす（$m_\iota \ge 2 > 0$ より $x \in W_2, y \in W_1$ は不可）。よって $(p_1, p_2) \in \operatorname{cl}_{E^2} \bigcup_{m_\iota = q} C_\iota$。$C_\iota \in \mathcal C$（$V_2^+$）または $\mathcal C^{-1}$（$V_2^-$）かつ $p_1 \neq p_2$ ゆえ D-L2(2) よりある $\iota$ で $(p_1, p_2) \in \operatorname{cl}_{E^2} C_\iota$、よって $g_0 \in \operatorname{cl}_{Y_{3,1}} V_2(\alpha_\iota)$。
     - $|\operatorname{supp} g_0| = 3$：$Y_{2,1}$ は閉集合（`[L-0387]`(3)）なので起こらない。

  3. **Type 3 の 7 片（$V_{3a}^{(1)}, V_{3a}^{(\ge 2)}, V_{3b}, V_{3c}^{(1)}, V_{3c}^{(\ge 2)}, V_{3b'}^+, V_{3b'}^-$）**：
     - **支持 1 極限 $g_0 = [p_0]$**：
       - $m = 1$（$V_{3a}^{(1)}, V_{3c}^{(1)}$）：$\mathrm{id}_E : E \to E$ は連続で $E$ は Abel 位相群ゆえ、`[L-0385]`(3) により準同型 $\widehat{\mathrm{id}_E} : A(E) \to E$（$\sum n_i [x_i] \mapsto \sum n_i x_i$）は連続である。任意の $g = [x] + [y] - [z] \in \Phi^{(3)}_1(B_\iota)$ について $\widehat{\mathrm{id}_E}(g) = x + y - z \in U_{\alpha_\iota}$（$V_{3a}^{(1)}$ は `[L-0417]`(3a)、$V_{3c}^{(1)}$ は定義による）。よって $p_0 = \widehat{\mathrm{id}_E}(g_0) \in \operatorname{cl}_E \bigcup_{\iota \in I} U_{\alpha_\iota}$。$\mathcal H$ の CP 性よりある $\iota$ で $p_0 \in \operatorname{cl}_E U_{\alpha_\iota}$、よって $g_0 \in \operatorname{cl}_{Y_{3,1}} V_1(\alpha_\iota)$。
       - $m \ge 2$（$V_{3a}^{(\ge 2)}, V_{3b}, V_{3c}^{(\ge 2)}, V_{3b'}^\pm$）：D-L1(5) より任意の $W_1 \ni p_0$ に対し十分近い $g = [x] + m_\iota([y] - [z])$ は $x \in W_1$ を満たし、全 5 片で $x \in U_{\alpha_\iota}$ が成り立つ（$V_{3a}^{(\ge 2)}$ は $U' \subseteq U$、他 4 片は定義の「全ての $(x, y, z) \in B$ で $x \in U$」）。よって $p_0 \in \operatorname{cl}_E \bigcup_\iota U_{\alpha_\iota}$ となり $\mathcal H$ の CP 性から $g_0 \in \operatorname{cl}_{Y_{3,1}} V_1(\alpha_\iota)$。
     - **支持 2 極限 $g_0 = q[p_1] + (1-q)[p_2]$（$q \ge 2, p_1 \neq p_2$）**：D-L1(4c) より、任意の互いに素な開近傍 $W_1 \ni p_1, W_2 \ni p_2$ に対し十分近い $g = [x] + m_\iota([y] - [z])$ は次の 2 通りのいずれかに分かれる（$y, z \in W_2, x \in W_1$ は係数和 $1 \neq q$ で不可；$x, y \in W_2, z \in W_1$ は係数 $-m_\iota \neq q$ で不可；$x, z \in W_1, y \in W_2$ は係数 $-m_\iota \neq 1-q$... すなわち $m_\iota = q - 1$ かつ $x, z \in W_1, y \in W_2$ は $W_2$ の係数が $+m_\iota > 0 > 1-q$ で不可）：
       - **(T3-2a)** $x, y \in W_1, z \in W_2$（よって $m_\iota = q - 1$ 一定、極限 $(x, y, z) \to (p_1, p_1, p_2)$）。
       - **(T3-2b)** $x, z \in W_2, y \in W_1$（よって $m_\iota = q \ge 2$ 一定、極限 $(x, y, z) \to (p_2, p_1, p_2)$；$m=1$ の片では起こらない）。
     - **支持 3 極限 $g_0 = c_1[p_1] + c_2[p_2] + c_3[p_3]$（$p_1, p_2, p_3$ 相異なる）**：D-L1(4b) により $(x, y, z)$ と $(p_1, p_2, p_3)$ の対応（高々 6 通り）と係数 $m_\iota$ が固定され、ある相異なる 3 点組 $(q_1, q_2, q_3) \in E^3$ について $(q_1, q_2, q_3) \in \operatorname{cl}_{E^3} \bigcup_{\iota \in I'} B_\iota$ となる。
       以上を踏まえ、各片の支持 2・3 極限を D-L2 で閉じる（添字の有限分割は有限和の閉包による）：
       - $V_{3a}^{(1)}, V_{3a}^{(\ge 2)}$：$B_\iota \in \mathcal F_3$。全 3 場合（(T3-2a) の $(p_1, p_1, p_2)$、(T3-2b) の $(p_2, p_1, p_2)$、支持 3 の $(q_1, q_2, q_3)$）で第 2 座標 $\neq$ 第 3 座標なので D-L2(3) よりある $\iota$ で極限点が $\operatorname{cl}_{E^3} B_\iota$ に属し、$g_0 \in \operatorname{cl}_{Y_{3,1}} V(\alpha_\iota)$。
       - $V_{3b}$：自己同相 $(x, y, z) \mapsto (y, y - z, x - z)$ で $B_\iota$ は $M'_\iota \times H_{1,\iota} \times H_{2,\iota} \in \mathcal E^{(1)}$ に移る。全 3 場合で $y - z$ の極限が非零（(T3-2a) は $p_1 - p_2$、(T3-2b) は $p_1 - p_2$、支持 3 は $q_2 - q_3$）なので D-L2(4) よりある $\iota$ で極限点が $\operatorname{cl}_{E^3} B_\iota$ に属し、$g_0 \in \operatorname{cl}_{Y_{3,1}} V(\alpha_\iota)$。
       - $V_{3c}^{(1)}, V_{3c}^{(\ge 2)}$：自己同相 $(x, y, z) \mapsto (z, y, y - x)$ で $B_\iota$ は $M'_\iota \times M_{0,\iota} \times H_{0,\iota} \in \mathcal E^{(3)}$ に移る。(T3-2b) と支持 3 では $y - x$ の極限が非零（$p_1 - p_2$ と $q_2 - q_1$）なので D-L2(6) よりある $\iota$ で $g_0 \in \operatorname{cl}_{Y_{3,1}} V(\alpha_\iota)$。(T3-2a) では $m_\iota = q - 1$ 一定で $(z, y) \to (p_2, p_1)$。$M'_\iota \times M_{0,\iota} \subseteq C_{1,\iota} \in \mathcal P_2^+(\alpha_\iota, q)$ より $(p_2, p_1) \in \operatorname{cl}_{E^2} \bigcup C_{1,\iota}$、$p_2 \neq p_1$ と D-L2(2) よりある $\iota$ で $(p_1, p_2) \in \operatorname{cl}_{E^2} C_{1,\iota}^{-1} \subseteq \operatorname{cl}_{E^2} S_2^-(\alpha_\iota, q)$、よって $g_0 \in \operatorname{cl}_{Y_{3,1}} V_2^-(\alpha_\iota) \subseteq \operatorname{cl}_{Y_{3,1}} V(\alpha_\iota)$。
       - $V_{3b'}^+, V_{3b'}^-$：自己同相 $(x, y, z) \mapsto (y, z, z - x)$ で $B_\iota$ は $M'_\iota \times M_{0,\iota} \times H_{0,\iota} \in \mathcal E^{(3)}$ に移る。(T3-2a) と支持 3 では $z - x$ の極限が非零（$p_2 - p_1$ と $q_3 - q_1$）なので D-L2(6) よりある $\iota$ で $g_0 \in \operatorname{cl}_{Y_{3,1}} V(\alpha_\iota)$。(T3-2b) では $m_\iota = q \ge 2$ 一定で $(y, z) \to (p_1, p_2)$。$M'_\iota \times M_{0,\iota} \subseteq C_{1,\iota}$（$+$）または $M_{0,\iota} \times M'_\iota \subseteq C_{1,\iota}$（$-$）より $(p_1, p_2) \in \operatorname{cl}_{E^2} \bigcup C_{1,\iota}^{\pm 1}$、$p_1 \neq p_2$ と D-L2(2) よりある $\iota$ で $(p_1, p_2) \in \operatorname{cl}_{E^2} S_2^\pm(\alpha_\iota, q)$、よって $g_0 \in \operatorname{cl}_{Y_{3,1}} V_2^\pm(\alpha_\iota)$。

  4. **Type 4 の 6 片（$V_{4a}, V_{4b}, V_{4c}, V_{4d}, V_{4e}^+, V_{4e}^-$）**：
     - **支持 1 極限 $g_0 = [p_0]$**：D-L1(5) より $x_1 \to p_0$ かつ全 6 片で $x_1 \in U_{\alpha_\iota}$。$\mathcal H$ の CP 性よりある $\iota$ で $g_0 \in \operatorname{cl}_{Y_{3,1}} V_1(\alpha_\iota)$。
     - **支持 2 極限 $g_0 = q[p_1] + (1-q)[p_2]$（$q \ge 2, p_1 \neq p_2$）**：D-L1(4c) より、正の係数 $m_\iota + r_\iota \ge 3$・負の係数 $-r_\iota \le -1, 1 - m_\iota \le -1$ から可能な分割は次の 3 つのみ（他は符号矛盾）：
       - **(T4-2a)** $x_1, x_2 \in W_1, y \in W_2$（$m_\iota = q$ 一定、極限 $(x_1, x_2, y) \to (p_1, p_1, p_2)$）。
       - **(T4-2b)** $x_1, y \in W_1, x_2 \in W_2$（$r_\iota = q - 1$ 一定、極限 $(x_1, x_2, y) \to (p_1, p_2, p_1)$）。
       - **(T4-2d)** $x_1 \in W_1, x_2, y \in W_2$（$m_\iota + r_\iota = q$；$(m_\iota, r_\iota)$ は**有限通り**、極限 $(x_1, x_2, y) \to (p_1, p_2, p_2)$）。
     - **支持 3 極限 $g_0$**：D-L1(4b) により高々 6 通りの対応と $(m_\iota, r_\iota)$ が固定され、$(q_1, q_2, q_3) \in \operatorname{cl}_{E^3} \bigcup B_\iota$（$q_1, q_2, q_3$ 相異なる）。
       各片を D-L2 で閉じる（(T4-2d) では $(m_\iota, r_\iota)$ の有限個の値に分ける）：
       - $V_{4a}, V_{4b}$：自己同相 $(x_1, x_2, y) \mapsto (x_1, x_1 - y, x_1 - x_2)$ で $B_\iota$ は $M'_\iota \times H_{1,\iota} \times H_{2,\iota}$ に移る。(T4-2d) と支持 3 では $x_1 - y$ と $x_1 - x_2$ の両方の極限が非零ゆえ D-L2(5) よりある $\iota$ で $g_0 \in \operatorname{cl}_{Y_{3,1}} V(\alpha_\iota)$。(T4-2a) では $m_\iota = q$ 一定、$(x_1, x_1 - y) \in M'_\iota \times H_{1,\iota} \subseteq M_{1,\iota} \times H_{1,\iota}$（$V_{4a}$）または $M'_\iota \times H_{1,\iota}$（$V_{4b}$）なので D-L2(2) より $(p_1, p_2) \in \operatorname{cl}_{E^2} S_2^+(\alpha_\iota, q)$、よって $g_0 \in \operatorname{cl}_{Y_{3,1}} V_2^+(\alpha_\iota)$。(T4-2b) では $r_\iota = q - 1$ 一定、$(x_1, x_1 - x_2) \in M'_\iota \times H_{2,\iota}$（$V_{4a}$）または $M_{2,\iota} \times H_{2,\iota}$（$V_{4b}$）で $\mathrm{box} \in \mathcal P_2^+(\alpha_\iota, r_\iota + 1) = \mathcal P_2^+(\alpha_\iota, q)$ なので D-L2(2) より $g_0 \in \operatorname{cl}_{Y_{3,1}} V_2^+(\alpha_\iota)$。
       - $V_{4c}$：自己同相 $(x_1, x_2, y) \mapsto (y, x_1, x_1 - x_2)$ で $\mathcal E^{(3)}$ に移る。(T4-2b), (T4-2d), 支持 3 は $x_1 - x_2$ の極限が非零ゆえ D-L2(6) で閉じる。(T4-2a) は $m_\iota = q$ 一定で $(y, x_1) \in M'_\iota \times M_{0,\iota} \subseteq C_{1,\iota} \in \mathcal P_2^+(\alpha_\iota, q)$ より D-L2(2) で $(p_1, p_2) \in \operatorname{cl}_{E^2} S_2^-(\alpha_\iota, q)$、よって $g_0 \in \operatorname{cl}_{Y_{3,1}} V_2^-(\alpha_\iota)$。
       - $V_{4d}$：自己同相 $(x_1, x_2, y) \mapsto (x_2, x_1, x_1 - y)$ で $\mathcal E^{(3)}$ に移る。(T4-2a), (T4-2d), 支持 3 は $x_1 - y$ の極限が非零ゆえ D-L2(6) で閉じる。(T4-2b) は $r_\iota = q - 1$ 一定で $(x_2, x_1) \in M'_\iota \times M_{0,\iota} \subseteq C_{2,\iota} \in \mathcal P_2^+(\alpha_\iota, q)$ より D-L2(2) で $(p_1, p_2) \in \operatorname{cl}_{E^2} S_2^-(\alpha_\iota, q)$、よって $g_0 \in \operatorname{cl}_{Y_{3,1}} V_2^-(\alpha_\iota)$。
       - $V_{4e}^+, V_{4e}^-$：自己同相 $(x_1, x_2, y) \mapsto (x_1, x_2, x_2 - y)$ で $\mathcal E^{(3)}$ に移る。(T4-2a), (T4-2b), 支持 3 は $x_2 - y$ の極限が非零（$p_1 - p_2, p_2 - p_1, q_2 - q_3$）ゆえ D-L2(6) で閉じる。(T4-2d) は $m_\iota + r_\iota = q$ 一定で $(x_1, x_2) \to (p_1, p_2)$、$M'_\iota \times M_{0,\iota} \subseteq C_{1,\iota}$（$+$）または $M_{0,\iota} \times M'_\iota \subseteq C_{1,\iota}$（$-$）（$C_{1,\iota} \in \mathcal P_2^+(\alpha_\iota, q)$）より D-L2(2) で $(p_1, p_2) \in \operatorname{cl}_{E^2} S_2^\pm(\alpha_\iota, q)$、よって $g_0 \in \operatorname{cl}_{Y_{3,1}} V_2^\pm(\alpha_\iota)$。

  5. **Type 5 の 10 片（$V_{5a_1}, V_{5b_1}, V_{5a_2}, V_{5b_2}, V_{5c}^\pm, V_{5d}^\pm, V_{5e}^\pm$）**：
     - **支持 1 極限 $g_0 = [p_0]$**：D-L1(5) より $x, y_1, y_2$ 全てが $p_0$ に近づき、全 10 片で少なくとも $x \in U_{\alpha_\iota}$ または $y_1 \in U_{\alpha_\iota}$ または $y_2 \in U_{\alpha_\iota}$ が成り立つ。$\mathcal H$ の CP 性よりある $\iota$ で $g_0 \in \operatorname{cl}_{Y_{3,1}} V_1(\alpha_\iota)$。
     - **支持 2 極限 $g_0 = q[p_1] + (1-q)[p_2]$（$q \ge 2, p_1 \neq p_2$）**：D-L1(4c) より、正の係数 $m_\iota, r_\iota \ge 2$・負の係数 $-(m_\iota + r_\iota - 1) \le -3$ から可能な分割は次の 3 つのみ（他は符号矛盾）：
       - **(T5-2a)** $x \in W_1, y_1, y_2 \in W_2$（$m_\iota = q$ 一定、極限 $(x, y_1, y_2) \to (p_1, p_2, p_2)$）。
       - **(T5-2b)** $y_2 \in W_1, x, y_1 \in W_2$（$r_\iota = q$ 一定、極限 $(x, y_1, y_2) \to (p_2, p_2, p_1)$）。
       - **(T5-2c)** $x, y_2 \in W_1, y_1 \in W_2$（$m_\iota + r_\iota = q$；**有限通り**、極限 $(x, y_1, y_2) \to (p_1, p_2, p_1)$）。
     - **支持 3 極限 $g_0$**：高々 6 通りの対応と $(m_\iota, r_\iota)$ が固定され、$(q_1, q_2, q_3) \in \operatorname{cl}_{E^3} \bigcup B_\iota$。
       各片を D-L2 で閉じる（なお $O_q \subseteq O_{q-1}$ より $\mathcal P_2^+(\alpha, q+1) \subseteq \mathcal P_2^+(\alpha, q)$ に注意）：
       - $V_{5a_1}, V_{5b_1}$：自己同相 $(x, y_1, y_2) \mapsto (y_1, y_1 - x, y_1 - y_2)$ で D-L2(5) により (T5-2c) と支持 3 が閉じる。(T5-2a) は $m_\iota = q$ 一定で $(y_1, y_1 - x) \in M_{1,\iota} \times H_{1,\iota}$（または $M'_\iota \times H_{1,\iota}$）より D-L2(2) で $(p_1, p_2) \in \operatorname{cl}_{E^2} S_2^-(\alpha_\iota, q)$。(T5-2b) は $r_\iota = q$ 一定で $(y_1, y_1 - y_2) \in M'_\iota \times H_{2,\iota}$（または $M_{2,\iota} \times H_{2,\iota}$）が $\Phi(\mathcal P_2^+(\alpha_\iota, q+1)) \subseteq \Phi(\mathcal P_2^+(\alpha_\iota, q))$ に入り D-L2(2) で $(p_1, p_2) \in \operatorname{cl}_{E^2} S_2^-(\alpha_\iota, q)$。
       - $V_{5a_2}, V_{5b_2}$：$(m, x)$ と $(r, y_2)$ を入れ替えて全く同じ。
       - $V_{5c}^+, V_{5c}^-$：自己同相 $(x, y_1, y_2) \mapsto (x, y_1, y_1 - y_2)$ で $\mathcal E^{(3)}$ に移る。(T5-2b), (T5-2c), 支持 3 は $y_1 - y_2$ の極限が非零ゆえ D-L2(6) で閉じる。(T5-2a) は $m_\iota = q$ 一定で $(x, y_1) \in M'_\iota \times M_{0,\iota} \subseteq C_{1,\iota}$（$+$）または $M_{0,\iota} \times M'_\iota \subseteq C_{1,\iota}$（$-$）（$C_{1,\iota} \in \mathcal P_2^+(\alpha_\iota, q)$）より D-L2(2) で $(p_1, p_2) \in \operatorname{cl}_{E^2} S_2^\pm(\alpha_\iota, q)$。
       - $V_{5d}^+, V_{5d}^-$：自己同相 $(x, y_1, y_2) \mapsto (y_2, y_1, y_1 - x)$ で $\mathcal E^{(3)}$ に移る。(T5-2a), (T5-2c), 支持 3 は $y_1 - x$ の極限が非零ゆえ D-L2(6) で閉じる。(T5-2b) は $r_\iota = q$ 一定で $(y_2, y_1) \in C_{2,\iota}^{\pm 1} \subseteq S_2^\pm(\alpha_\iota, q)$ より D-L2(2) で閉じる。
       - $V_{5e}^+, V_{5e}^-$：自己同相 $(x, y_1, y_2) \mapsto (y_1, x, x - y_2)$ で $\mathcal E^{(3)}$ に移る。(T5-2a), (T5-2b), 支持 3 は $x - y_2$ の極限が非零（$p_1 - p_2, p_2 - p_1, q_1 - q_3$）ゆえ D-L2(6) で閉じる。(T5-2c) は $m_\iota + r_\iota = q$ 一定で $(x, y_1) \in M_{0,\iota} \times M'_\iota \subseteq C_{1,\iota}$（$+$）または $M'_\iota \times M_{0,\iota} \subseteq C_{1,\iota}$（$-$）（$C_{1,\iota} \in \mathcal P_2^+(\alpha_\iota, q)$）より D-L2(2) で $(p_1, p_2) \in \operatorname{cl}_{E^2} S_2^\pm(\alpha_\iota, q)$。

  以上 1〜5 により全 26 片で $(\dagger)$ が成り立つ。∎

---

### D-L8（参考：Q-0031 ふるい確認：$P_{\mathrm{fan}}$ と $P_{\mathrm{fan}} \times S$ の開いた magnetic 基 (S)）
- **主張**: $P_{\mathrm{fan}} = \{\mathbf 0\} \cup \{a_{k,j} : k, j \in \mathbb N\}$（$a_{k,j} := \mathbf 1_{C_{k,j}}$、`[L-0389]`）および収束列 $S := \{0\} \cup \{1/n : n \in \mathbb N_{\ge 1}\} \subseteq \mathbb R$（通常位相）とする。このとき $P_{\mathrm{fan}}$ および積空間 $P_{\mathrm{fan}} \times S$（いずれも $E$ の閉部分空間と同相）は、開いた magnetic 基 (S)（`Q-0031` の定義：各点 $x$ の開近傍基 $\mathcal B_x$ で、任意の $B_x \in \mathcal B_x, B_y \in \mathcal B_y$ に対し $B_x \cap B_y \neq \emptyset \implies x \in B_y \lor y \in B_x$）を持つ。
- **依存**: `[L-0389]`
- **証明**:
  1. （$P_{\mathrm{fan}}$）$\mathcal B_{a_{k,j}} := \{\{a_{k,j}\}\}$（`[L-0389]` ステップ 4 より孤立点）、$\mathcal B_{\mathbf 0} := \{U : U \subseteq P_{\mathrm{fan}}\text{ 開}, \mathbf 0 \in U\}$ とおく。相異なる 2 点 $x, y$ で $B_x \cap B_y \neq \emptyset$ なら少なくとも一方が孤立点（WLOG $y$）で $B_y = \{y\}$、よって $y \in B_x$。
  2. （$P_{\mathrm{fan}} \times S$）各 $n \ge 1$ に対し $K_n := \{x \in \mathbb P : \forall i \in \mathbb N,\ x(i) \le n\}$ はコンパクト（`[L-0039]`(3)）なので、$U_n := B(\mathbf 0; K_n, 1/2) \cap P_{\mathrm{fan}} = \{\mathbf 0\} \cup \{a_{k,j} : j \ge n\}$ は $\mathbf 0$ の開近傍である（$C_{k,j} = [0^k{}^\frown(j+1)]$ と $K_n$ が交わるのは $j + 1 \le n$、すなわち $j < n$ のときに限る）。次のように各点の開近傍基を定める：
     - $(a_{k,j}, 1/n)$（孤立点）：$\{\{(a_{k,j}, 1/n)\}\}$。
     - $(\mathbf 0, 1/n)$：$\{U \times \{1/n\} : U \subseteq U_n\text{ 開}, \mathbf 0 \in U\}$。
     - $(a_{k,j}, 0)$：$\{\{a_{k,j}\} \times (\{0\} \cup \{1/m : m \ge N\}) : N > j\}$。
     - $(\mathbf 0, 0)$：$\{U \times (\{0\} \cup \{1/m : m \ge N\}) : U \subseteq P_{\mathrm{fan}}\text{ 開}, \mathbf 0 \in U, N \ge 1\}$。
     各族は開近傍基である。相異なる 2 点 $x, y$ と $B_x \in \mathcal B_x, B_y \in \mathcal B_y$ で $B_x \cap B_y \neq \emptyset$ とする：
     - 一方が孤立点 $(a_{k,j}, 1/n)$ なら、その点は他方の開集合に属する。
     - $x = (\mathbf 0, 0)$ なら、$y = (\mathbf 0, 1/n)$ のとき $n \ge N$ ゆえ $y \in B_x$；$y = (a_{k,j}, 0)$ のとき $a_{k,j} \in U$ ゆえ $y \in B_x$。
     - $x = (\mathbf 0, 1/n)$ と $y = (a_{k,j}, 0)$ のとき：共通部分があれば $(a_{k,j}, 1/n) \in B_x \cap B_y$ なので、$a_{k,j} \in U_n$ より $j \ge n$、かつ $n \ge N > j$ となり矛盾（この組は決して交わらない）。
     - 同じ種類（$(\mathbf 0, 1/n)$ と $(\mathbf 0, 1/n')$、または $(a_{k,j}, 0)$ と $(a_{k',j'}, 0)$）で相異なれば互いに素。
     よって (S) が成り立つ。∎
  （$P_{\mathrm{fan}}$ と $S = \{\mathbf 0\} \cup \{\frac{1}{n}\mathbf 1 : n \ge 1\}$ が $E$ の閉部分空間であり、$E \cong E \times E$ は `[L-0388]`(4) の証明にあるとおりだが、本補題は $E$ や $Y_{3,1}$ や $A(E)$ が (S) を満たすかどうかは主張しない。）

---

## 目標の証明（または反例）

### 1. 中間目標 P4-M(a)：$p := 1\cdot[\mathbf 0] \in C_{\mathrm{CP}}(Y_{3,1})$【達成・無条件証明】
**定理 1**：$\mathcal V := \{V(\alpha) : \alpha \in \mathcal A\}$（`[D-L3]`）は、$Y_{3,1}$ において $p = [\mathbf 0]$ の単一 CP 開近傍基である。したがって $p \in C_{\mathrm{CP}}(Y_{3,1})$ である（仮定 (S93)・Q-0031 なし）。
- **証明**：
  1. 全ての $V \in \mathcal V$ が $Y_{3,1}$ の開集合であることは `[D-L6]` による。
  2. 全ての $V \in \mathcal V$ が $p = [\mathbf 0]$ を含むことは `[D-L3]`(1) による。
  3. $O \subseteq Y_{3,1}$ を $p$ の任意の開近傍とする。`[L-0385]`(1) より、ある $W \in \mathcal W(E)$ で $([\mathbf 0] + U(W)) \cap Y_{3,1} \subseteq O$。`[D-L3]`(2) より、ある $\alpha \in \mathcal A$ で $V(\alpha) \subseteq ([\mathbf 0] + U(W)) \cap Y_{3,1} \subseteq O$。
  4. $\mathcal V$ が $Y_{3,1}$ の閉包保存族であることは `[D-L7]` による。
  5. 1〜4 より `[L-0188]` の定義のとおり $p \in C_{\mathrm{CP}}(Y_{3,1})$ である。∎

### 2. 中間目標 P4-M(b)：$Y_{3,1}$・$A(E)$ の型 $\mathfrak B$ 性【未判定】
- 型 $\mathfrak B$（`[L-0423]`(1)・`[L-0425]`：距離化可能な閉部分空間の可算和である空間の高々可算積へ位相埋め込み可能）は任意の部分空間に遺伝する（埋め込み写像の制限）。
- `[L-0387]`(2) より $E \cong \eta(E) = S_{\le 1} \cap \deg^{-1}(1) \subseteq Y_{3,1} \subseteq A(E)$ であるから、
  $$A(E)\text{ が型 }\mathfrak B \implies Y_{3,1}\text{ が型 }\mathfrak B \implies E = C_k(\mathbb P, \mathbb R)\text{ が型 }\mathfrak B.$$
- しかし、`[L-0389]`(1)(3)(6) が排除するのは「有限個の $F_\sigma$-距離化可能空間と高々可算個の距離化可能空間の積への埋め込み」までであり、可算無限個の $F_\sigma$-距離化可能因子を許す型 $\mathfrak B$ の否定は、この草稿の方法では示せなかった（また `[L-0389]` の部分空間 $P_{\mathrm{fan}}^{\mathbb N}$ は、$P_{\mathrm{fan}}$ が可算 $T_1$ すなわち 1 点閉集合の可算和で $F_\sigma$-距離化可能であるため、$P_{\mathrm{fan}}^{\mathbb N}$ 自身は型 $\mathfrak B$ であり、この部分空間だけからは型 $\mathfrak B$ を反証できない）。
- 文献二次報告 `Q-0028`（**原論文未読**）によれば、$C_k(\mathbb P, \mathbb R)$ が $\mu$-空間（パラコンパクト $F_\sigma$-距離化可能空間の可算積への埋め込み）かどうかも Tamano–Todorčević (2005) のレビュー（Zbl 1063.54016）で未解決とされている。型 $\mathfrak B$ はパラコンパクト性を落とすため、$E$・$Y_{3,1}$・$A(E)$ の型 $\mathfrak B$ 性はいずれも**未判定**である。
- なお、`[L-0425]`(2) の適用（$K := \operatorname{cl}_{Y_{3,1}} K_H(Y_{3,1})$ が型 $\mathfrak B$ なら $Y_{3,1}$ は $M_1$）には $Y_{3,1}$ の $M_3$ 性（および $K$ の型 $\mathfrak B$ 性）が必要だが、いずれも未確立である。本草稿の定理 1 により $p \in C_{\mathrm{CP}}(Y_{3,1}) \subseteq A_H(Y_{3,1})$（`[L-0188]` の定義で $p \in V \implies p \in \operatorname{cl} V$）が分かったため、少なくとも $p \notin K_H(Y_{3,1})$ である。

### 3. 補助ふるい：Q-0031 の開いた magnetic 基 (S)【未判定】
- Cairns–Junnila–Nyikos (2015) の定理「開いた magnetic 基 (S) を持つ $M_3$ 空間は $M_1$」（`Q-0031`、**原論文未読の仮定**）は部分空間遺伝性を持つため、$E$ の閉部分空間が (S) を持たなければ $E, Y_{3,1}, A(E)$ も (S) を持たないことになる。
- しかし `[D-L8]` のとおり、代表的な非第一可算閉部分空間 $P_{\mathrm{fan}}$ および $P_{\mathrm{fan}} \times S$ はいずれも開いた magnetic 基 (S) を持つため、これらからのふるい落としは成立しなかった。$E, Y_{3,1}, A(E)$ の (S) 性は**未判定**である。

### 4. 最終の標的：$Y_{3,1}$ の $M_1$ 性・$M_3$ 性【未達】
- **未達**。$Y_{3,1}$ が $M_3$ であることの無条件証明も、仮定 (S93)（Sipacheva 1993, *Topology Proc.* 18, 271–311、**原論文未読の仮定**、Q-0028 zbMATH 二次報告のみ）の下での $Y_{3,1}$ の $M_1$ 性／非 $M_1$ 性の確定も達成していない。
- なお、`[L-0387]`(3) と本草稿の定理 1 の枠組みから次の見通しが残っている（いずれも**未証明**）：
  - 支持 3 の点 $g \in Y_3^\circ$ は $Y_{3,1}$ の開集合 $Y_3^\circ$ に属し、D-L1(4b) により局所的に $E^3 \cong E$ と同相なので、$C_{\mathrm{CP}}(E) = E$（`[L-0269]`(2)）から $Y_3^\circ \subseteq C_{\mathrm{CP}}(Y_{3,1})$ となる見込みが高い（$T_3$ 性があれば `[L-0188]`(2) で直ちに従う；仮定 (S93) 下では $Y_{3,1}$ は $M_3$ ゆえ $T_3$）。
  - 支持 1 の点 $[x_0]$（$x_0 \in E$）にも定理 1 と全く同じ構成（$\mathcal H$ を $x_0 + \mathcal H$ に置換）がそのまま適用できそうである（未検証）。
  - 残るは支持 2 の点 $g_0 = m[x_0] + (1-m)[y_0] \in Y_{2,1} \setminus Y_{1,1}$ である。仮定 (S93) 下で $Y_{2,1} \setminus Y_{1,1} \subseteq C_{\mathrm{CP}}(Y_{3,1})$ も示せれば `[L-0281]`(1) より $Y_{3,1}$ は $M_1$ となり、$Y_{3,1}$ は反例候補から外れる。逆に $Y_{2,1} \setminus Y_{1,1}$ に $E_{\neg\mathrm{CP}}(Y_{3,1})$ の点が残るかどうかは調べていない。

## 行き詰まった箇所（あれば）
1. **最終標的（$Y_{3,1}$ の $M_3$ 性・$M_1$ 性）**：
   - 本草稿の P4-M(a) は支持 1 の点 $p = [\mathbf 0]$ のみで $C_{\mathrm{CP}}(Y_{3,1})$ を示した。
   - **未証明だが次に直撃すべき主張 A（$Y_{3,1}$ の全点 $C_{\mathrm{CP}}$ 性）**：$Y_{3,1}$ の任意の支持 2 の点 $g_0 = m[x_0] + (1-m)[y_0]$（$m \ge 2, x_0 \neq y_0$）が $C_{\mathrm{CP}}(Y_{3,1})$ に属するか（あるいは反例があるか）。支持 2 の点の近傍には「遠方へ逃げるペア」が存在しない（D-L1(4c)）ため、P4-M(a) より単純な構成で決着する見込みがある。支持 1（全 $[x_0]$）は本草稿の平行移動版、支持 3（$Y_3^\circ$）は局所同相 $E^3 \cong E$ で済む可能性が高い。もし全点 $C_{\mathrm{CP}}(Y_{3,1})$ が示せれば、仮定 (S93)（$Y_{3,1}$ は $M_3$）のもとで `[L-0281]`(1) より $Y_{3,1}$ は $M_1$ になる。
   - **未証明の主張 B（$Y_{3,1}$ の無条件 $M_3$ 性）**：仮定 (S93) を使わずに $Y_{3,1}$ が $M_3$ であることを自力証明すること。
2. **P4-M(b)（型 $\mathfrak B$ 性）**：
   - 必要だが示せなかった主張：$E = C_k(\mathbb P, \mathbb R)$ が型 $\mathfrak B$ であるか、または型 $\mathfrak B$ でないか。$E$ が $\mu$-空間であるかどうかも `Q-0028`（二次報告）で未解決とされている。`[L-0389]` の $P_{\mathrm{fan}}^{\mathbb N}$ はそれ自身が型 $\mathfrak B$ であるため、非型 $\mathfrak B$ 性の証拠にはならない。
3. **Q-0031（開いた magnetic 基 (S)）**：
   - $E, Y_{3,1}, A(E)$ が開いた magnetic 基 (S) を持たないことの証明（`[D-L8]` により $P_{\mathrm{fan}}$ と $P_{\mathrm{fan}} \times S$ は (S) を満たすため、より大きな部分空間または $E$ 自体を調べる必要がある）。

## 探索の記録（短く）
1. **$p \notin C_{\mathrm{CP}}(Y_{3,1})$ を目指す対角化探索**：`[X-0135]` の反例を $r = 1.5\mathbf 1$ に縮めて $G_1 = \{|w(e_1)| < 1\}$ と両立させたが、これは特定の $\Delta_E$-外開基 $\mathcal O$ を含む族が $2[\mathbf 0] - [r]$ で CP 性を破ることに留まった。任意の単一 CP 近傍基 $\mathcal V$ に対しては、`[X-0135]` と同様に $V_i \subseteq [\mathbf 0] + U(W^{(i)})$ へ強制的に $h_i \in V_i$ を入れることができず、破綻した。
2. **自己交差を含む対称箱 $B(M_1, M_2, H) := \{(x, y) : x \in M_1, y \in M_2, x - y \in H\}$**：`[X-0142]` と同様に $M_{1,n} = (-1, 0) \cup (\frac{1}{2n}, \frac{1}{n})$, $M_2 = (1, 2)$, $H = (-1, 0)$ の例（$(0, 1)$ で破綻）で CP 性が壊れるため捨てた。
3. **単一 $\mathcal H$ のみを第 2 座標に使う $V_{4a}$/$V_{5c}$ 構成**：$x_0 - y_0 \neq \mathbf 0$ のまわりで $H_1$ を縮小できず開性が壊れた。代わりに $M' \in \mathcal B_{j_0}, M_0 \in \mathcal B_k, H_0 \in \mathcal H$（$H_0 \subseteq G_{j_0} \cap G_k$）とするテンプレート $\mathcal E^{(3)}$ を導入して解消した。
4. **$V_{3a}^{(1)}$ で $x \in U$ と $(y, z) \in O_1$ のみを課す構成**：$g_n = [x_n] + [p_0] - [z_n] \to [p_0]$（$p_0 \notin \operatorname{cl} U_n$）が起き得ることに気づき、`[L-0417]`(3a) の $x + y - z \in U$ と連続準同型 $\widehat{\mathrm{id}_E} : A(E) \to E$（`[L-0385]`(3)）で解消した。
5. **Q-0031 の (S) ふるいを $P_{\mathrm{fan}} \times S$ で否定する試み**：実際に開近傍基を書き下したところ `[D-L8]` のとおり (S) が成立してしまい、ふるいに使えないことが分かり捨てた。

## 形式化メモ
- **必要になりそうな概念 / 補題**：
  - 自由 Abel 群 `FreeAbelianGroup E`（あるいは `Finsupp E ℤ`）上の有向多重グラフのフロー分解（D-L1(2b)）：`[L-0386]` の Lean 形式化と合流させると簡潔。
  - 準同型 `FreeAbelianGroup.lift id : A(E) →+ E`（`[L-0385]`(3) により連続）。
  - `ParacompactSpace`（`[L-0025]`(a) は形式検証済み）による D-L5 の帰納的局所有限細分（`ℕ` 上の `Nat.rec`）。
  - `[L-0269]` と `[L-0417]` が現在「形式: 未着手」であるため、本草稿の定理 1 を形式化する前には `[L-0269]`（および依存 `[L-0268]`）・`[L-0417]`・`[L-0385]`・`[L-0387]` の形式化が前提となる。
- **形式化で難しそうな箇所**：
  - 26 個の片の統一化。形式化の際は、D-L3 の片を 4 つの抽象テンプレート（$\mathcal F_3$ 型・$\mathcal E^{(1)}$ 型・$\mathcal E^{(2)}_{\mathrm{pair}}$ 型・$\mathcal E^{(3)}$ 型）の共通構造体として定義し、D-L7 の CP 判定を 4 つの汎用補題にまとめると、コード量とバグ混入を大きく減らせる。
  - D-L6 場合 3 の `(c0)〜(c7)` の有限個の開近傍の交わりと、支持 2 の 3 パターンの網羅性確認。
