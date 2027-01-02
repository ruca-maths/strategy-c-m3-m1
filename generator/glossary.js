// Strategy C モニター: 補題・行き止まりに出てくる概念の定義（用語集）
// CONCEPTS はマップに節点として出す派生概念、TERMS は用語集だけに出す基本用語。
// re: 主張文中の言及を見つける正規表現 / uses: 組み立てに使う定義・概念 / def: 定義（Markdown + TeX）
// src: 標準的な出典 / ref: このワークスペースでその概念を導入している補題
// 定義文はこのモニター用に書き下ろしたもの。SPEC.md の凍結された定義（第2節）は別扱い（server.js の DEFS）。
'use strict';
const R = String.raw;

const CONCEPTS = [
  { id: 'C:M0', label: 'M₀ 空間', re: /M_\{?0\}?(?![0-9])|M₀/, uses: ['D:T3', 'D:SCP', 'D:BASE', 'C:CLOPEN'],
    def: R`$T_3$ 空間（正則な $T_1$ 空間）であって、clopen（開かつ閉）集合だけからなる σ-閉包保存な開基を持つもの。clopen 集合の族は開基でもあるので、$M_0$ 空間は $M_1$ 空間である。`,
    src: 'Ceder (1961) の M₀' },
  { id: 'C:FC', label: '第一可算', re: /第一可算/, uses: [],
    def: R`各点 $x$ が高々可算な近傍基を持つこと。すなわち $x$ の近傍の列 $V_0, V_1, \dots$ で、$x$ を含む任意の開集合 $W$ に対しある $n$ で $V_n \subseteq W$ となるものがある。`,
    src: '位相空間論の標準的な定義' },
  { id: 'C:SDISC', label: 'σ-離散', re: /(\\sigma|σ)\$?\s*-?\s*(閉)?離散/, uses: [],
    def: R`集合族 $\mathcal{A}$ が**離散**であるとは、各点がたかだか 1 個の元としか交わらない近傍を持つこと。**σ-離散**な族とは、可算個の離散族の和集合として書ける族。集合 $A$ が **σ-閉離散**であるとは、可算個の閉離散部分集合（集積点を持たない部分集合）の和集合であること。`,
    src: '位相空間論の標準的な定義' },
  { id: 'C:LF', label: '局所有限', re: /局所有限/, uses: [],
    def: R`集合族 $\mathcal{A}$ が局所有限であるとは、各点が $\mathcal{A}$ の有限個の元としか交わらない近傍を持つこと。**σ-局所有限**は可算個の局所有限族の和集合。局所有限族は閉包保存族である。`,
    src: '位相空間論の標準的な定義' },
  { id: 'C:CLOPEN', label: 'clopen 集合', re: /clopen|開かつ閉/, uses: [],
    def: R`開集合であり、同時に閉集合でもある集合。$\mathbb{P} = \mathbb{N}^{\mathbb{N}}$ では基本円筒集合 $[s]$ がすべて clopen。`,
    src: '位相空間論の標準的な定義' },
  { id: 'C:METR', label: '距離化可能', re: /距離化/, uses: [],
    def: R`位相がある距離から導かれる空間。Nagata–Smirnov の距離化定理により、正則な $T_1$ 空間が距離化可能であることと σ-局所有限な開基を持つことは同値。局所有限族は閉包保存なので、距離化可能空間は $M_1$ 空間である。

**$F_\sigma$-距離化可能**：距離化可能な閉部分空間の可算個の和集合として書ける空間。`,
    src: 'Nagata–Smirnov の距離化定理' },
  { id: 'C:NORM', label: '正規空間', re: /(?<!完全|単調|集団)正規/, uses: [],
    def: R`互いに素な 2 つの閉集合が、互いに素な開集合で分離できる空間（$T_1$ を含めて定義する文献もある）。`,
    src: '位相空間論の標準的な定義' },
  { id: 'C:OUTER', label: '外開基', re: /外開基/, uses: ['D:BASE'],
    def: R`部分集合 $S \subseteq X$ の**外開基**とは、$S$ を含む開集合からなる族 $\mathcal{O}$ で、$S$ を含む任意の開集合 $W$ に対し $S \subseteq O \subseteq W$ となる $O \in \mathcal{O}$ があるもの（$S = \{x\}$ なら $x$ の開近傍基）。閉包保存な外開基を **CP 外開基**と呼ぶ。`,
    src: '一般距離空間論の用語', ref: 'L-0033' },
  { id: 'C:PARA', label: 'パラコンパクト', re: /パラコンパクト/, uses: [],
    def: R`Hausdorff 空間であって、任意の開被覆が局所有限な開細分を持つもの。開被覆 $\mathcal{V}$ が $\mathcal{U}$ の**細分**であるとは、$\mathcal{V}$ の各元が $\mathcal{U}$ のどれかの元に含まれること。`,
    src: '位相空間論の標準的な定義' },
  { id: 'C:STRAT', label: '層化写像', re: /層化/, uses: [],
    def: R`$M_3$ 空間の定義（SPEC 第6項）に現れる写像 $S : \tau \to \tau^{\mathbb{N}}$。各開集合 $U$ に対し $U = \bigcup_n S(U,n) = \bigcup_n \overline{S(U,n)}$ となり、$U \subseteq V$ なら各 $n$ で $S(U,n) \subseteq S(V,n)$ となるもの。

補題では次の変形も使う。
- **単調増大**版：さらに各 $n$ で $S(U,n) \subseteq S(U,n+1)$ を満たすもの（L-0003）
- **弱**版：$T_1$ を課さないもの
- **閉層化**：閉集合 $F$ に開集合列 $G(F,n)$ を対応させる双対版。$F = \bigcap_n G(F,n) = \bigcap_n \overline{G(F,n)}$ を満たす（L-0007, L-0012）`,
    src: 'Ceder (1961), Borges (1966) の stratification', ref: 'L-0003' },
  { id: 'C:CK', label: 'C_k(ℙ) 系の空間', re: /C_\{?k\}?/, uses: [],
    def: R`$\mathbb{P} = \mathbb{N}^{\mathbb{N}}$ 上の実数値連続関数全体 $C(\mathbb{P})$ に**コンパクト開位相**を入れた空間。$f$ の基本近傍は
$B(f; K, \varepsilon) = \{g : \forall x \in K,\ |g(x) - f(x)| < \varepsilon\}$（$K$ はコンパクト集合、$\varepsilon > 0$）。`,
    src: '関数空間論の標準的な定義', ref: 'L-0030' },
  { id: 'C:CPP', label: 'C_p(ℙ)', re: /C_\{?p\}?\s*\(/, uses: [],
    def: R`$C(\mathbb{P})$ に**各点収束位相**を入れた空間。基本近傍は $B(f; K, \varepsilon)$ で $K$ を有限集合に限ったもの。`,
    src: '関数空間論の標準的な定義' },
  { id: 'C:ICTBL', label: '中間位相 C_𝓘(ℙ)', re: /ctbl|コンパクトイデアル|中間位相/, uses: ['C:CPP', 'C:CK'],
    def: R`**コンパクトイデアル**：$\mathbb{P}$ のコンパクト部分集合の族 $\mathcal{K}$ で、単元集合をすべて含み、有限個の和集合と閉集合との共通部分をとる操作で閉じているもの。$C_{\mathcal{K}}(\mathbb{P})$ は、$C(\mathbb{P})$ に基本近傍 $B(f; K, \varepsilon)$（$K \in \mathcal{K}$）で位相を入れた空間。

この研究で中心になるのは $\mathcal{I}_{\mathrm{ctbl}}$（高々可算なコンパクト集合全体）の場合。その位相は各点収束位相とコンパクト開位相の真に中間にある（L-0042）。`,
    src: 'このワークスペースで導入', ref: 'L-0042' },
  { id: 'C:CB', label: 'Cantor–Bendixson 導集合', re: /Cantor–Bendixson|CB 階数|導集合/, uses: [],
    def: R`集合 $K$ の**導集合** $K'$ は $K$ の集積点全体。$K^{(0)} = K$、$K^{(m+1)} = (K^{(m)})'$ と繰り返したものが Cantor–Bendixson 導集合列で、$K^{(n)} = \emptyset$ となる最小の $n$ を（有限の）CB 階数という。高々可算なコンパクト集合では、超限回まで続けると導集合列はいつか空になる。`,
    src: '記述集合論の標準的な定義', ref: 'L-0045' },
  { id: 'C:NET', label: 'ネットワーク', re: /ネットワーク|閉ネット/, uses: [],
    def: R`族 $\mathcal{N}$ が空間 $X$ の**ネットワーク**であるとは、任意の点 $x$ と $x$ を含む開集合 $U$ に対し $x \in N \subseteq U$ となる $N \in \mathcal{N}$ があること（開基と違い、元は開集合でなくてよい）。元がすべて閉集合なら**閉ネットワーク**。

点 $p$ の**局所ネットワーク**とは、$p$ を含む集合からなる族で、$p$ を含む任意の開集合 $W$ に対し $N \subseteq W$ となる元 $N$ があるもの。`,
    src: '一般距離空間論の用語', ref: 'L-0035' },
  { id: 'C:CUSH', label: 'σ-クッション対開基', re: /クッション|cushioned/, uses: [],
    def: R`開集合の対 $(P_1, P_2)$（$P_1 \subseteq P_2$）の族の列 $\mathcal{P}_0, \mathcal{P}_1, \dots$ で、次の 2 条件を満たすもの。
- 任意の点 $x$ と $x$ を含む開集合 $U$ に対し、$x \in P_1 \subseteq P_2 \subseteq U$ となる対がどれかの $\mathcal{P}_n$ にある。
- 各 $n$ と任意の部分族 $\mathcal{P}' \subseteq \mathcal{P}_n$ に対し、$\overline{\bigcup \{P_1 : (P_1,P_2) \in \mathcal{P}'\}} \subseteq \bigcup \{P_2 : (P_1,P_2) \in \mathcal{P}'\}$ が成り立つ（「クッション」性）。`,
    src: 'Ceder (1961)', ref: 'L-0012' },
  { id: 'C:MU', label: 'μ-空間', re: /\\mu\$?\s*-?\s*空間|μ-空間|mu-空間/, uses: ['C:PARA', 'C:METR'],
    def: R`高々可算個のパラコンパクトな $F_\sigma$-距離化可能空間の積空間に、位相的に埋め込める空間。`,
    src: 'Nagami の μ-space', ref: 'L-0069' },
  { id: 'C:BOW', label: '蝶ネクタイ空間', re: /蝶ネクタイ/, uses: [],
    def: R`平面 $\mathbb{R}^2$ で、$v \neq 0$ の点 $(u, v)$ を孤立点とし、$x$ 軸上の点 $(x, 0)$ の基本近傍を
$T(x, r) = \{(x,0)\} \cup \{(u,v) : |u-x| < r,\ |v| < r|u-x|\}$（$r > 0$）とした空間。
$(x,0)$ を頂点とする「蝶ネクタイ」形の近傍を持つ。$M_1$ 空間だが距離化可能でない例として使われる。`,
    src: '一般距離空間論の古典的な例', ref: 'L-0015' },
  { id: 'C:MICHAEL', label: 'Michael 直線', re: /Michael 直線/, uses: [],
    def: R`実数直線 $\mathbb{R}$ で、無理数をすべて孤立点にし、有理数には通常の開区間を基本近傍として残した空間。`,
    src: '位相空間論の古典的な例', ref: 'L-0017' },
  { id: 'C:HEATH', label: 'Heath の V 空間', re: /Heath の \$?V/, uses: [],
    def: R`上半平面 $\mathbb{R} \times [0, \infty)$ で、$v > 0$ の点を孤立点にし、$(x, 0)$ の基本近傍を、そこから左右斜め 45° に伸びる 2 本の線分
$V_\varepsilon(x) = \{(x,0)\} \cup \{(x \pm t, t) : 0 < t < \varepsilon\}$ とした空間。`,
    src: '位相空間論の古典的な例', ref: 'L-0017' },
  { id: 'C:ARENS', label: 'Arens 空間 S₂', re: /Arens/, uses: [],
    def: R`点 $\infty$、点列 $x_0, x_1, \dots$、各 $x_i$ に収束する点列 $p_{i,0}, p_{i,1}, \dots$ からなる空間。$p_{i,j}$ は孤立点。$x_i$ の近傍は $p_{i,j}$ を有限個を除いてすべて含む。$\infty$ の近傍は、有限個を除くすべての $i$ について $x_i$ とその近傍を含む。$\infty$ で第一可算でない。`,
    src: '位相空間論の古典的な例', ref: 'L-0018' },
  { id: 'C:SINGULAR', label: '1点特異点モデル', re: /特異点/, uses: [],
    def: R`距離化可能な空間 $Y$ に 1 点 $p_0$ を付け加え、$p_0$ の近傍だけを特別に定めた空間。L-0031 の $X_1$〜$X_4$ がその例。
たとえば $X_2 = \{p_0\} \cup (\mathbb{P} \times (0,1])$ では、連続関数 $f : \mathbb{P} \to (0,1]$ ごとに $U(f) = \{p_0\} \cup \{(x,t) : t < f(x)\}$ を $p_0$ の基本近傍とする。`,
    src: 'このワークスペースで導入', ref: 'L-0031' },
  { id: 'C:BAIRE', label: 'Baire の範疇定理', re: /Baire/, uses: [],
    def: R`完備距離空間（または局所コンパクト Hausdorff 空間）では、可算個の稠密開集合の共通部分は稠密である。言い換えると、空でない開集合は可算個の疎集合の和集合にはならない。

なお $\mathbb{P} = \mathbb{N}^{\mathbb{N}}$ は「Baire 空間」とも呼ばれる（範疇定理の Baire 空間とは別の用法）。`,
    src: '位相空間論の標準的な定理' },
];

// 用語集だけに出す基本用語（マップの節点にはしない）
const TERMS = [
  { id: 'T:CLOSURE', label: '閉包・内部', re: /閉包|\\overline|\\operatorname\{int\}|内部/,
    def: R`集合 $A$ の閉包 $\overline{A}$ は $A$ を含む最小の閉集合。内部 $\operatorname{int}(A)$ は $A$ に含まれる最大の開集合。` },
  { id: 'T:SUBSP', label: '部分空間位相', re: /部分空間/,
    def: R`$Y \subseteq X$ に $\tau_Y = \{U \cap Y : U \in \tau\}$ で入れる位相。` },
  { id: 'T:PROD', label: '積位相（直積位相）', re: /積位相|直積|積空間/,
    def: R`積 $\prod_i X_i$ の位相で、各 $U_i$ が $X_i$ の開集合で、有限個を除く $i$ では $U_i = X_i$ となる $\prod_i U_i$ を基本開集合とするもの。` },
  { id: 'T:NBASE', label: '近傍基（開近傍基・閉近傍基）', re: /近傍基/,
    def: R`点 $x$ の近傍の族 $\mathcal{B}$ で、$x$ を含む任意の開集合 $W$ に対し $B \subseteq W$ となる $B \in \mathcal{B}$ があるもの。元が開集合なら**開近傍基**、閉集合（$x$ を内部に含む）なら**閉近傍基**。` },
  { id: 'T:COMPACT', label: 'コンパクト', re: /コンパクト/,
    def: R`任意の開被覆が有限部分被覆を持つこと。` },
  { id: 'T:ISOL', label: '孤立点・完全集合', re: /孤立|完全コンパクト|完全集合/,
    def: R`$\{x\}$ が開集合となる点 $x$ を孤立点という。孤立点を持たない（空でない）閉集合を完全集合という。「完全コンパクト集合」は孤立点を持たない空でないコンパクト集合。` },
  { id: 'T:DENSE', label: '稠密', re: /稠密/,
    def: R`$A \subseteq X$ が稠密であるとは $\overline{A} = X$ となること。` },
  { id: 'T:NOWHERE', label: '疎集合・疎閉集合', re: /疎/,
    def: R`$A$ が疎集合であるとは $\operatorname{int}(\overline{A}) = \emptyset$ となること。疎閉集合は、内部が空の閉集合。` },
  { id: 'T:SEP', label: '可分', re: /可分/,
    def: R`高々可算な稠密部分集合を持つこと。` },
  { id: 'T:CTBL', label: '高々可算・非可算', re: /高々可算|非可算/,
    def: R`集合が高々可算であるとは、有限または可算無限であること。そうでないとき非可算。` },
  { id: 'T:FSIGMA', label: 'F_σ 集合', re: /F_\\sigma|F_σ/,
    def: R`可算個の閉集合の和集合として書ける集合。` },
  { id: 'T:T2', label: 'Hausdorff（T₂）', re: /Hausdorff|T_\{?2\}?(?![0-9])/,
    def: R`異なる 2 点が、互いに素な開集合で分離できる空間。` },
  { id: 'T:NORMVAR', label: '完全正規・単調正規・集団正規', re: /完全正規|単調正規|集団正規|collectionwise/,
    def: R`- **完全正規**：正規であって、すべての開集合が $F_\sigma$ 集合であるもの。
- **単調正規**：互いに素な閉集合の組 $(A, B)$ に開集合 $H(A, B)$ を対応させる写像 $H$ があるもの。条件は、$A \subseteq H(A,B) \subseteq \overline{H(A,B)} \subseteq X \setminus B$ と、$A \subseteq A'$, $B' \subseteq B$ のとき $H(A,B) \subseteq H(A',B')$ となること（L-0013）。
- **集団正規**：離散な閉集合族 $\{F_\alpha\}$ に対し、互いに素な開集合 $U_\alpha \supseteq F_\alpha$ をまとめて選べるもの。` },
  { id: 'T:EMBED', label: '同相写像・位相埋め込み', re: /埋め込|同相/,
    def: R`同相写像は、連続な全単射で逆写像も連続なもの。位相埋め込みは、像の上への同相写像になる連続単射。` },
  { id: 'T:SEQ', label: '点列の収束', re: /点列|収束/,
    def: R`点列 $(x_n)$ が $p$ に収束するとは、$p$ を含む任意の開集合 $W$ に対し、十分大きいすべての $n$ で $x_n \in W$ となること。` },
  { id: 'T:BAIRESP', label: 'ℙ = ℕ^ℕ（Baire 空間）', re: /\\mathbb\{P\}|ℙ/,
    def: R`離散空間 $\mathbb{N}$ の可算個の積 $\mathbb{N}^{\mathbb{N}}$。自然数列全体で、位相は積位相。この研究の関数空間の定義域。` },
  { id: 'T:CYL', label: '有限列・基本円筒集合', re: /円筒|\\mathbb\{N\}\^\{<\\mathbb\{N\}\}|\\frown/,
    def: R`$\mathbb{N}^{<\mathbb{N}}$ は自然数の有限列全体。$s^\frown t$ は列の連接。基本円筒集合は $[s] = \{x \in \mathbb{P} : x \text{ は } s \text{ で始まる}\}$ で、$\mathbb{P}$ の clopen な開基をなす。` },
  { id: 'T:CUMMAX', label: '累積最大値箱型写像', re: /累積最大値/,
    def: R`空でないコンパクト集合 $K \subseteq \mathbb{P}$ に、積集合 $\varphi(K) = \prod_i \{0, \dots, \max_{j \le i} \max_{x \in K} x(j)\}$ を対応させる写像。` , ref: 'L-0042' },
  { id: 'T:GFUNC', label: 'g-関数・Heath–Hodel 条件', re: /Heath–Hodel|g\(n,\s*x\)/,
    def: R`$g : \mathbb{N} \times X \to \tau$ で $x \in g(n+1, x) \subseteq g(n, x)$ を満たすものを g-関数という。Heath–Hodel の条件 (C) は、$p \in g(n, y_n)$ かつ $y_n \in g(n, x_n)$ がすべての $n$ で成り立てば $(x_n)$ が $p$ に収束する、という条件。` , ref: 'L-0034' },
  { id: 'T:BDRY', label: '境界保存条件', re: /境界保存/,
    def: R`部分空間 $F$ と開集合 $B$ について $\overline{B}^X \cap F \subseteq \overline{B \cap F}^F$ が成り立つこと（$\overline{\cdot}^F$ は $F$ での閉包）。` , ref: 'L-0027' },
];

module.exports = { CONCEPTS, TERMS };
