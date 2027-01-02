## L-0002 [非形式検証済み/形式検証済み] deps=[] 証明: ledger/proofs/L-0002.md
仮定: ['$(X, \\tau)$ は $M_3$ 空間である（SPEC.md §2.6 / Proj.IsM3）。']
任意の位相空間 $(X, \tau)$ が $M_3$ 空間（すなわち $T_1$ 空間であり、かつ各開集合 $U \in \tau$ に開集合列 $\{S(U, n)\}_{n \in \mathbb{N}} \in \tau^{\mathbb{N}}$ を対応させる写像 $S$ で、(i) $U = \bigcup_{n \in \mathbb{N}} S(U, n) = \bigcup_{n \in \mathbb{N}} \overline{S(U, n)}$、(ii) $U \subseteq V \implies \forall n \in \mathbb{N},\ S(U, n) \subseteq S(V, n)$ を満たすものが存在する）であるならば、$(X, \tau)$ は $T_3$ 空間（すなわち $T_1$ 空間かつ正則空間）である。

## L-0005 [非形式検証済み/形式検証済み] deps=[] 証明: ledger/proofs/L-0005.md
仮定: ['$(X, \\tau)$ は $M_3$ 空間である（SPEC.md §2.6 / Proj.IsM3）。', '$Y \\subseteq X$ は部分空間位相 $\\tau_Y = \\{U \\cap Y : U \\in \\tau\\}$ を備える任意の部分集合である。']
任意の位相空間 $(X, \tau)$ が $M_3$ 空間であり、$Y \subseteq X$ が任意の部分集合であるとき、部分空間 $(Y, \tau_Y)$（ここで $\tau_Y := \{U \cap Y : U \in \tau\}$）も $M_3$ 空間である。

## L-0015 [非形式検証済み/未着手] deps=[] 証明: ledger/proofs/L-0015.md
仮定: ['$\\mathbb{R}$ は実数全体（通常の Euclid 距離と完備性・Baire の範疇定理を備える）であり、$B = \\mathbb{R}^2$ 上に上記基本近傍系が与えられている。']
集合 $B := \mathbb{R}^2$ 上に、各 $(u, v)$（$v \neq 0$）については単元集合 $\{(u, v)\}$ を基本近傍とし、各 $(x, 0)$（$x \in \mathbb{R}$）については $r > 0$ にわたり $T(x, r) := \{(x, 0)\} \cup \{(u, v) \in \mathbb{R}^2 : |u - x| < r,\ |v| < r|u - x|\}$ を基本近傍として生成される位相 $\tau_B$ を入れる（蝶ネクタイ空間）。このとき $(B, \tau_B)$ は以下をすべて満たす：(a) $\tau_B$ は有効な位相であり、第一可算かつ $T_1$ 空間である；(b) $(B, \tau_B)$ は $M_3$ 空間である；(c) $(B, \tau_B)$ は $M_1$ 空間である；(d) $(B, \tau_B)$ は $\sigma$-局所有限開基を持たない（したがって Nagata–Smirnov の距離化定理の下で距離化可能でない）。

## L-0030 [非形式検証済み/未着手] deps=[] 証明: ledger/proofs/L-0030.md
仮定: ['$\\mathbb{P} = \\mathbb{N}^{\\mathbb{N}}$ は離散空間 $\\mathbb{N}$ の可算直積位相を備え、$C_k(\\mathbb{P})$ は $C(\\mathbb{P}, \\mathbb{R})$ にコンパクト開位相 $\\tau_k$ を入れた空間である。']
$C_k(\mathbb{P})$ を連続関数 $f : \mathbb{P} \to \mathbb{R}$（$\mathbb{P} = \mathbb{N}^{\mathbb{N}}$）全体の集合 $C(\mathbb{P})$ にコンパクト開位相 $\tau_k$（準基 $\{W(K, U) : K \subseteq \mathbb{P}\text{ コンパクト},\ U \subseteq \mathbb{R}\text{ 開}\}$、ただし $W(K, U) = \{f \in C(\mathbb{P}) : f(K) \subseteq U\}$）を入れた空間とし、$B(K, \epsilon) := \{g \in C(\mathbb{P}) : \forall x \in K,\ |g(x)| < \epsilon\}$ とおく。このとき：(1) 任意の $f \in C(\mathbb{P})$ に対し $\{f + B(K, \epsilon) : K \in \mathcal{K}^*(\mathbb{P}),\ \epsilon > 0\}$（$\mathcal{K}^*(\mathbb{P})$ は $\mathbb{P}$ の非空コンパクト集合全体）は $f$ における $\tau_k$-開近傍基をなし、$C_k(\mathbb{P})$ は $T_1$ かつ正則（$T_3$）空間である；(2) 各 $s \in \mathbb{N}^{<\mathbb{N}}$ と $p, q \in \mathbb{Q}$（$p < q$）に対する $N(s, p, q) := \{f \in C(\mathbb{P}) : f([s]) \subseteq (p, q)\}$ の有限交わり全体 $\mathcal{N}$ は可算集合であり、$C_k(\mathbb{P})$ の $k$-ネットワーク（任意のコンパクト $\mathcal{F} \subseteq C_k(\mathbb{P})$ と開集合 $W \supseteq \mathcal{F}$ に対し有限個の $N_1, \dots, N_m \in \mathcal{N}$ で $\mathcal{F} \subseteq \bigcup_{j=1}^m N_j \subseteq W$）、特にネットワークをなし、また $\mathcal{F}_{\mathrm{net}} := \{\overline{N} : N \in \mathcal{N}\}$ は可算閉ネットワークをなす；(3) $C_k(\mathbb{P})$ は弧状連結であり、自明でない（$\emptyset$ と全体以外の）clopen 集合を持たない。

## L-0188 [非形式検証済み/形式検証済み] deps=['L-0004'] 証明: ledger/proofs/L-0188.md
仮定: ['$(X, \\tau)$ は $T_3$ 空間（`SPEC.md` §2.1、$X = \\emptyset$ を許す）である。', '$Y \\subseteq X$ は任意の部分集合であり、(1)(2) では $p \\in \\operatorname{int}_X(Y)$、(3) では $U \\in \\tau$ である。']
任意の位相空間 $(Z, \tau_Z)$ に対し、$A_H(Z) := \{a \in Z : \text{単一 CP 開族 } \mathcal{W}(a) \subseteq \tau_Z \text{ が存在し、} \forall W \in \mathcal{W}(a),\ a \in \operatorname{cl}_Z(W) \land \forall O \in \tau_Z,\ (a \in O \implies \exists W \in \mathcal{W}(a),\ W \subseteq O)\}$、$K_H(Z) := Z \setminus A_H(Z)$、$C_{\mathrm{CP}}(Z) := \{a \in Z : a \text{ は } Z \text{ で単一 CP 開近傍基を持つ}\}$、$E_{\neg\mathrm{CP}}(Z) := Z \setminus C_{\mathrm{CP}}(Z)$ と定める。いま $(X, \tau)$ を $T_3$ 空間（`SPEC.md` §2.1：$T_1$ かつ正則；$X = \emptyset$ を許す）、$Y \subseteq X$ を部分空間位相 $\tau_Y := \{O \cap Y : O \in \tau\}$ を備える任意の部分集合とし、点 $p \in \operatorname{int}_X(Y)$ とする。このとき次が成り立つ：
(1) $p \in A_H(X) \iff p \in A_H(Y)$（同値に $p \in K_H(X) \iff p \in K_H(Y)$）。
(2) $p \in C_{\mathrm{CP}}(X) \iff p \in C_{\mathrm{CP}}(Y)$（同値に $p \in E_{\neg\mathrm{CP}}(X) \iff p \in E_{\neg\mathrm{CP}}(Y)$）。
(3) とくに任意の開集合 $U \in \tau$（部分空間位相 $\tau_U$）に対して、$A_H(U) = A_H(X) \cap U$、$K_H(U) = K_H(X) \cap U$、$C_{\mathrm{CP}}(U) = C_{\mathrm{CP}}(X) \cap U$、および $E_{\neg\mathrm{CP}}(U) = E_{\neg\mathrm{CP}}(X) \cap U$ が成り立つ。

## L-0269 [非形式検証済み/未着手] deps=['L-0039', 'L-0047', 'L-0151', 'L-0184', 'L-0268'] 証明: ledger/proofs/L-0269.md
仮定: ['$X=C_k(\\mathbb P,\\mathbb R)$ はコンパクト開位相を持つ。ほかの仮定はない（ZFC）。']
$\mathbb N=\{0,1,2,\dots\}$、$\mathbb P=\mathbb N^{\mathbb N}$、$X=C_k(\mathbb P,\mathbb R)$（コンパクト開位相、`[L-0047]`）とし、$A_H(X)$、$C_{\mathrm{CP}}(X)$ は `[L-0184]` の定義による。このとき次が成り立つ。
(1) 定数関数 $\mathbf 0$ は $X$ で単一 CP 開近傍基を持つ。すなわち、開集合からなる単一の閉包保存族 $\mathcal U$ で、全ての $U\in\mathcal U$ が $\mathbf 0$ を含み、$\mathbf 0$ の任意の開近傍がある $U\in\mathcal U$ を含むものが存在する。
(2) $C_{\mathrm{CP}}(X)=A_H(X)=X$ であり、`Proj.IsM1(X)` が成り立つ。

## L-0281 [非形式検証済み/形式検証済み] deps=['L-0006', 'L-0151', 'L-0178', 'L-0179', 'L-0184', 'L-0188', 'L-0192', 'L-0280'] 証明: ledger/proofs/L-0281.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\\emptyset$ を許す）である。']
$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）とし、$A_H(X)$、$K_H(X)=X\setminus A_H(X)$、$C_{\mathrm{CP}}(X)$ は `[L-0188]`、述語 $I_X(\cdot)$ は `[L-0178]`、残余核 $R_X(X)=X\setminus\bigcup\{W\in\tau:I_X(W)\}$ は `[L-0179]` の定義による。このとき次が成り立つ。
(1) この $X$ について、次の 3 条件は互いに同値である：`Proj.IsM1(X)`（`SPEC.md` §2.4）；$C_{\mathrm{CP}}(X)=X$；$K_H(X)=\emptyset$。
(2) $R_X(X)=\operatorname{cl}_X(K_H(X))$。
（(1) は、与えられた $M_3$ 空間について 3 条件の真偽が一致することを述べるだけで、全ての $M_3$ 空間でこれらが成り立つかどうかは主張しない。$M_1$ 空間は `[L-0006]` より $M_3$ 空間なので、(1) から、$M_1$ 空間の全ての点は単一 CP 開近傍基を持つ。）

## L-0443 [非形式検証済み/未着手] deps=['L-0324'] 証明: ledger/proofs/L-0443.md
仮定: []
$\mathbb P=\mathbb N^{\mathbb N}$、$E=C_k(\mathbb P,\mathbb R)$（コンパクト開位相）とする。可算 k-ネットワークとは、部分集合の高々可算な族 $\mathcal N$ で、任意のコンパクト $\mathcal K$ と開集合 $O\supseteq\mathcal K$ に対し、有限個の元の和 $H$ で $\mathcal K\subseteq H\subseteq O$ となるものがあるもの。可算ネットワークはコンパクト集合を 1 点に限った条件を満たす高々可算な族。
(1) $E$ の全ての部分空間は可算 k-ネットワークと可算ネットワークを持つ。
(2) 命題「可算 k-ネットワークを持つ全ての $M_3$ 空間は $M_1$ である」から「$C_k(\mathbb P,\mathbb R)$ の全ての部分空間は $M_1$ である」が従う。

## L-0446 [非形式検証済み/未着手] deps=['L-0002', 'L-0005', 'L-0006', 'L-0109', 'L-0146', 'L-0188', 'L-0281', 'L-0297', 'L-0299', 'L-0370', 'L-0397', 'L-0400', 'L-0445'] 証明: ledger/proofs/L-0446.md
仮定: ['位相空間はいずれも `Type 0` のもの（空空間を許す）', '(2) においてのみ `[L-0397]` / `[L-0400]`(2)（LLM 検証のみ・形式未着手・文献書き起こし）を仮定する']
`Type 0` の位相空間について、`Proj.IsM1`・`Proj.IsM3` は `SPEC.md` §2.4, §2.6、$A_H$ は `[L-0188]` の定義、性質 (P) は `[L-0370]` の定義とし、次の 8 命題を定める：
- ($\Phi$) すべての $M_3$ 空間は $M_1$ 空間である（`SPEC.md` §1 の肯定命題）。
- ($\mathrm{CL}$) すべての $M_1$ 空間のすべての閉部分空間は $M_1$ 空間である。
- ($\mathrm{RC}$) すべての $M_1$ 空間 $Y$ とすべての $V \in \tau_Y$ について、正則閉部分空間 $\operatorname{cl}_Y(V)$ は $M_1$ 空間である。
- ($\text{P1-M}$) すべての $M_1$ 空間 $Y$、すべての $V \in \tau_Y$、すべての $p \in \operatorname{cl}_Y(V) \setminus V$ について、$(V, p)$ で性質 (P) が成り立つ。
- ($\text{P1-M'}$) すべての $M_1$ 空間 $Y$ とすべての $V \in \tau_Y$ について、$A_H(\operatorname{cl}_Y(V)) = \operatorname{cl}_Y(V)$。
- ($\text{M1-P}$) すべての $M_1$ 空間は性質 (P) を持つ。
- ($\Psi$) 孤立点の全体が稠密である $M_3$ 空間はすべて $M_1$ 空間である。
- ($\Pi$) すべての $M_3$ 空間は性質 (P) を持つ。

このとき次が成り立つ。
1. （`[L-0397]` を仮定しない）$(\Phi) \iff (\mathrm{CL}) \implies (\mathrm{RC}) \implies (\text{P1-M'}) \iff (\text{P1-M}) \iff (\text{M1-P}) \implies (\Psi) \iff (\Pi)$。
2. （`[L-0397]` を仮定する：`[L-0397]` は非形式検証済み［LLM 検証のみ・形式未着手・文献書き起こし］）上記 8 命題すべては互いに同値である。
（8 命題の真偽は主張しない。）

## L-0453 [非形式検証済み/未着手] deps=['L-0107', 'L-0127', 'L-0146'] 証明: ledger/proofs/L-0453.md
仮定: ['$(Y_1, \\tau_1), (Y_2, \\tau_2)$ は `Type 0` の $M_3$ 空間（空を許す）']
$(Y_1, \tau_1), (Y_2, \tau_2) \in \mathrm{Type\ 0}$ がともに $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、空集合を許す）であるならば、直積位相 $\tau_{\mathrm{prod}}$ を備えた直積空間 $Y_1 \times Y_2$ も $M_3$ 空間（`Proj.IsM3`）である。

## L-0458 [非形式検証済み/未着手] deps=['L-0002', 'L-0005', 'L-0100', 'L-0188', 'L-0281', 'L-0290', 'L-0317', 'L-0370', 'L-0397', 'L-0453', 'L-0457'] 証明: ledger/proofs/L-0458.md
仮定: ['$(Y_1, \\tau_1), (M, \\tau_M) \\in \\mathrm{Type\\ 0}$', '`Proj.IsM3(Y_1)` かつ $Y_1$ は Fréchet–Urysohn 空間', '$M$ は第一可算な $M_3$ 空間、または距離化可能空間', '$X \\subseteq Y_1 \\times M$ は任意の部分空間（$X = \\emptyset$ を許す）', '（依存分離注記：(a)(b) は `[L-0397]` に依存しない。(c) のみ `[L-0397]`(b)(c)（非形式検証済み・LLM 検証のみ・形式未着手・文献で既知の定理の書き起こし）に依存する。）']
$(Y_1, \tau_1), (M, \tau_M) \in \mathrm{Type\ 0}$ とし、`Proj.IsM3(Y_1)`、$Y_1$ は Fréchet–Urysohn 空間（任意の $B \subseteq Y_1$ と $a \in \operatorname{cl}_{Y_1}(B)$ に対し $Y_1$ で $a$ に収束する $B$ の点列が存在する）、かつ $M$ は第一可算な $M_3$ 空間または距離化可能空間とする。直積空間 $Y_1 \times M$ の任意の部分空間 $X \subseteq Y_1 \times M$（直積位相からの部分空間位相、$X = \emptyset$ を許す）について、次が成り立つ：(a) `Proj.IsM3(X)` であり、$X$ は性質 (P)（`[L-0370]` の定義）を持つ。(b) $Y \subseteq Y_1 \times M$ が孤立点の全体が稠密な部分空間（部分空間位相、$Y = \emptyset$ を許す）であるならば、`Proj.IsM3(Y)`、$K_H(Y) = \emptyset$（`[L-0188]` の定義）、かつ `Proj.IsM1(Y)` である。(c) `Proj.IsM1(X)` であり、かつ $X$ の全ての閉集合は $X$ で CP 外開基（開集合の CP 族で、全ての元がその閉集合を含み、その閉集合を含む任意の開集合がある元を含むもの）を持つ。

## L-0506 [非形式検証済み/未着手] deps=['L-0001', 'L-0002', 'L-0068', 'L-0071', 'L-0100', 'L-0370', 'L-0503', 'L-0504'] 証明: ledger/proofs/L-0506.md
仮定: ['`Classical.choice`（`[L-0503]`・`[L-0504]`・ステップ 3 の可算開近傍基の選択）']
位相空間 $(F, \tau_F)$ が「境界保存単一 CP 開近傍基性」を満たすとは、すべての $O \in \tau_F$ とすべての $p \in M := \operatorname{cl}_F(O) \setminus O$ に対し、$p$ の開近傍基 $\mathcal{V} \subseteq \tau_F$ が存在して、(i) $\mathcal{V}$ が $F$ で単一 CP 族（任意の部分族 $\mathcal{T} \subseteq \mathcal{V}$ で $\operatorname{cl}_F(\bigcup \mathcal{T}) = \bigcup_{V \in \mathcal{T}} \operatorname{cl}_F(V)$）、(ii) 全 $V \in \mathcal{V}$ で $\operatorname{cl}_F(V) \cap M \subseteq \operatorname{cl}_F(V \cap O)$ を満たすことをいう。また $M_0$ 空間は `[L-0071]` の定義、性質 `(P)` は `[L-0370]` の定義による。このとき次が成り立つ：(1) $\mathbb{P} := \mathbb{N}^{\mathbb{N}}$（離散 $\mathbb{N} := \{0, 1, 2, \dots\}$ の可算直積位相）、$K_0 := C_k(\mathbb{P}, \{0, 1\})$（離散 $\{0, 1\}$ 上のコンパクト開位相）、$Y_0 := \mathbb{R} \times K_0$ は非第一可算かつ非零次元な $M_1$ 空間（かつ $M_3$ 空間）であり、境界保存単一 CP 開近傍基性および性質 `(P)` を満たす。(2) 任意の距離空間 $(X, d)$ と任意の $M_0$ 空間 $K$ の直積 $X \times K$ の任意の部分空間 $F$（$F = \emptyset$ を許す）は境界保存単一 CP 開近傍基性および性質 `(P)` を満たす。(3) 任意の高々可算集合 $I, J$（空・有限・可算無限を許す）、各 $k \in I$ に対する第一可算 $T_3$ 空間 $X_k$、および各 $j \in J$ に対する $M_0$ 空間 $K_j$ に対し、直積 $(\prod_{k \in I} X_k) \times (\prod_{j \in J} K_j)$ の任意の部分空間 $F$（$F = \emptyset$ を許す）は境界保存単一 CP 開近傍基性および性質 `(P)` を満たす。

## L-0540 [非形式検証済み/未着手] deps=['L-0039', 'L-0040', 'L-0049', 'L-0520', 'L-0537'] 証明: ledger/proofs/L-0540.md
仮定: ['$\\mathcal{K} \\subseteq \\mathcal{K}(\\mathbb{P})$ は `[L-0040]` の (a)(b)(c) および条件 $(\\dagger)$ を満たすコンパクトイデアル。', '(1) では $P \\subseteq \\mathbb{P} \\setminus Q_0$ は空でない完全コンパクト集合。', '同ラウンド前提 `[L-0537]`、`Classical.choice`、および `[標準: Baire の範疇定理]`。']
$\mathbb{N} := \{0, 1, 2, \dots\}$、$\mathbb{P} := \mathbb{N}^{\mathbb{N}}$、$Q_0 := \{s^\frown 0^\omega : s \in \mathbb{N}^{<\mathbb{N}}\}$、Cantor–Bendixson 導集合列 $A^{(0)} := A$、$A^{(m+1)} := \{x \in A^{(m)} : x \in \operatorname{cl}_{\mathbb{P}}(A^{(m)} \setminus \{x\})\}$ を `[L-0520]` の定義によるものとする。`[L-0040]` の (a)(b)(c) を満たすコンパクトイデアル $\mathcal{K} \subseteq \mathcal{K}(\mathbb{P})$ が条件
$$(\dagger)\quad \forall L \in \mathcal{K}(\mathbb{P}),\ \bigl(L^{(2)} = \emptyset \implies L \in \mathcal{K}\bigr)$$
を満たすとし、$X := C_{\mathcal{K}}(\mathbb{P}, \mathbb{R})$（基本開近傍 $B(f; K, \varepsilon) := \{g \in C(\mathbb{P}, \mathbb{R}) : \forall x \in K,\ |g(x) - f(x)| < \varepsilon\}$）とおく。さらに $C_{k, j} := [0^k \frown (j+1)]$（$k, j \in \mathbb{N}$）、$P_{\mathrm{fan}} := \{\mathbf{0}\} \cup \{\mathbf{1}_{C_{k, j}} : k, j \in \mathbb{N}\} \subseteq C(\mathbb{P}, \mathbb{R})$（部分空間位相 $\tau_{\mathrm{fan}}$ を $X$ から誘導）とおく。このとき次が成り立つ。
1. $P \subseteq \mathbb{P} \setminus Q_0$ を空でない完全コンパクト集合とし、$\mathcal{I}_{\mathrm{ctbl}}(\mathbb{P}) := \{K \in \mathcal{K}(\mathbb{P}) : K\text{ は高々可算}\}$、$\mathcal{K}_P := \{K \in \mathcal{K}(\mathbb{P}) : K \cap P\text{ は高々可算}\}$、$\mathcal{K}^{(<\omega)} := \{K \in \mathcal{K}(\mathbb{P}) : \exists n \in \mathbb{N},\ K^{(n)} = \emptyset\}$ とおく。$\mathcal{S}_{\mathrm{fn}} = \{C_k(\mathbb{P}, \mathbb{R}),\ C_{\mathcal{I}_{\mathrm{ctbl}}}(\mathbb{P}, \mathbb{R}),\ C_{\mathcal{K}_P}(\mathbb{P}, \mathbb{R}),\ C_{\mathcal{K}^{(<\omega)}}(\mathbb{P}, \mathbb{R})\}$ の全 4 空間のイデアル $\mathcal{K}$ は条件 $(\dagger)$ を満たす。
2. $P_{\mathrm{fan}}$ は $\mathbf{0}$ 以外の全点が孤立点であり、$\mathbf{0}$ において孤立点でなく非第一可算（とくに非距離化可能）であり、$D := P_{\mathrm{fan}} \setminus \{\mathbf{0}\}$ は離散かつ $P_{\mathrm{fan}}$ で稠密である。また $X$ は $P_{\mathrm{fan}}^{\mathbb{N}}$ と同相な閉部分空間 $Y$ を含み、$Y$ は空でない Baire 空間で、$Y$ のいかなる空でない開集合も距離化可能でない。
3. $X$ は $F_\sigma$-距離化可能（部分空間として距離化可能な閉集合の可算和）でない。
4. 完全不連結空間（空でない連結部分集合がすべて 1 点）の任意の族 $\{A_i\}_{i \in S}$（$S$ は空を許す任意集合）と任意の第一可算空間 $B$ に対し、$X$ は $(\prod_{i \in S} A_i) \times B$ に位相埋め込みできない。とくに各 $A_i$ が $M_0$ 空間（`[L-0537]`(3)）である場合も埋め込みできない。

## L-0563 [非形式検証済み/未着手] deps=['L-0002', 'L-0005', 'L-0015', 'L-0100', 'L-0188', 'L-0281', 'L-0453', 'L-0530', 'L-0531', 'L-0560', 'L-0561', 'L-0562'] 証明: ledger/proofs/L-0563.md
仮定: ['$Y_0 := Y(\\mathbb{R}, \\mathbb{Q}, \\mathcal{N}_{\\mathbb{Q}})$ は `[L-0530]`・`[L-0531]` の空間（$\\mathbb{R}$ は標準 Euclid 距離位相）。', '$B = \\mathbb{R}^2$ は `[L-0015]` の蝶ネクタイ空間。', '$X_2 \\in \\{Y_0, \\mathbb{R}, B\\}$、$F \\subseteq Y_0 \\times X_2$ は任意の部分集合。', '`Classical.choice`（`[L-0562]` 経由）。']
$Y_0 := Y(\mathbb{R}, \mathbb{Q}, \mathcal{N}_{\mathbb{Q}}) \in \mathrm{Type\ 0}$（`[L-0531]`、ここで $\mathbb{R}$ は標準 Euclid 距離位相、$\mathcal{N}_{\mathbb{Q}} := \{N \subseteq \mathbb{Q} : \operatorname{int}_{\mathbb{R}}(\operatorname{cl}_{\mathbb{R}}(N)) = \emptyset\}$）、$B \in \mathrm{Type\ 0}$ を `[L-0015]` の蝶ネクタイ空間とする。このときすべての $X_2 \in \{Y_0, \mathbb{R}, B\}$ と直積空間 $W := Y_0 \times X_2$ について次が成り立つ：
1. `Proj.IsM3(W)`。
2. **任意の** 部分集合 $F \subseteq W$（部分空間位相 $\tau_F := \{O \cap F : O \in \tau_W\}$；$F = \emptyset$ および $F = W$ を許す）に対して、`Proj.IsM3(F)`、$C_{\mathrm{CP}}(F) = F$、`Proj.IsM1(F)`、$K_H(F) = \emptyset$、および $A_H(F) = F$（$A_H, K_H, C_{\mathrm{CP}}$ は `[L-0188]` の定義）が成り立つ。
3. 孤立点集合について、$\mathrm{Iso}(Y_0 \times \mathbb{R}) = \emptyset$、$\mathrm{Iso}(Y_0 \times B) = (\mathbb{Q} \times \{1\}) \times \{(u, v) \in \mathbb{R}^2 : v \neq 0\}$（非空かつ真部分集合）、$\mathrm{Iso}(Y_0 \times Y_0) = (\mathbb{Q} \times \{1\}) \times (\mathbb{Q} \times \{1\})$（可算無限かつ真部分集合）である。

## X-0168 行き止まり
方法の限界：R38〜R41 にわたる $C_k(\mathbb{P}, \mathbb{R})$ の閉部分空間の方向（とくに互いに素な有限台線形制約 $L \subseteq E$ のうち、$I_3$ 無限・$\bigcup_n S_n$ 非全疎・$F_3$ がどのコンパクト集合にも含まれず、$L$-剛でない節 $s$ とコンパクト集合 $C$ で $[s] \subseteq \uparrow_R C$ となり、全片が $M_1$ になる可算 clopen 分割も持たないクラス）を、`[L-0464]` の $(\mathrm{S}_L)$・`[L-0465]` の条件 (H)・`[L-0468]` の単調分離・可算 clopen 分割のみから決着させる方針は R41 でも未決着に終わったため、ユーザー方針 6 および `rounds/R40/advisor.json` 助言 1 に従いこの方向を休止する（なお非 $M_1$ 反例の有無自体は未決着）。
反例/理由: 未決着のため反例なし。既知の十分条件 `[L-0467]`(2)(a)(b)・`[L-0482]`(2)・`[L-0483]`(2)(a)(b)・`[L-0486]`(2)(i)(ii) を全て外す具体例として、`R41-P1/D-L4`（$(\mathrm{S}_L)$ 破綻かつ $M_1$）および `R41-P1/D-L5`（非有界重み・$(\mathrm{S}_L)$ 成立かつ $M_1$）がある。

## X-0183 行き止まり
個別の例：$Y = \mathbb{R} \times S_{(0, 1)}$、$p = (0, \infty)$、$O = \bigcup_{\alpha \in (0, 1)} \bigcup_{m \in \mathbb{N}} ((\alpha, 1) \times \{(\alpha, m)\})$ において、基本矩形開近傍 $V = (-r, r) \times W_f$（$r \in (0, 1), f : (0, 1) \to \mathbb{N}$）が $(\text{P3-M})$ の条件 (ii) $\operatorname{cl}_Y(V) \cap M \subseteq \operatorname{cl}_Y(V \cap O)$ を満たすという主張は偽である（また $Y$ 自体を $(\text{P3-M})$ の反例とする候補も `[草稿留保 R42-P3/D-L5]` により否定された）。
反例/理由: 任意の $r \in (0, 1), f : (0, 1) \to \mathbb{N}$ に対する点 $q := (r, (r, f(r))) \in (\operatorname{cl}_Y(V) \cap M) \setminus \operatorname{cl}_Y(V \cap O)$。

## X-0212 行き止まり
決定的（方向全体を閉じる）：Type 0 の第一可算 T_3 空間 (X_1, τ_{X_1}), (X_2, τ_{X_2}) と (J1), (J2), (J3)（∅ ∈ 𝒥_i・有限和閉・単元所属）を満たす族 𝒥_1, 𝒥_2 からなる Y_1 × Y_2 := Y(X_1, D_1, 𝒥_1) × Y(X_2, D_2, 𝒥_2)（とくに Y_0 × Y_0, Y_0 × ℝ, Y_0 × B；Y_0 := Y(ℝ, ℚ, 𝒩_ℚ)、B は蝶ネクタイ空間）の任意の部分空間 F（全空間・閉部分空間・開集合 V ⊆ Iso(W) の正則閉包 cl_W(V) をすべて含む）で K_H(F) ≠ ∅（または C_CP(F) ≠ F）となる反例は存在しない。
反例/理由: 非存在定理：任意の第一可算 T_3 空間 X_1, X_2、(J1), (J2), (J3) 族 𝒥_1, 𝒥_2、および任意部分集合 F ⊆ Y_1 × Y_2 に対して C_CP(F) = F が成り立つ（[L-0562]）。とくに各 X_2 ∈ {Y_0, ℝ, B} と任意部分集合 F ⊆ Y_0 × X_2 に対して Proj.IsM3(F) ∧ C_CP(F) = F ∧ Proj.IsM1(F) ∧ K_H(F) = ∅ ∧ A_H(F) = F（[L-0563]）となり、標的主張 (E_RC)・(E_CL) はともに偽である。

