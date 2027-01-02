## L-0146 [非形式検証済み/形式検証済み] deps=['L-0002', 'L-0007', 'L-0025', 'L-0034', 'L-0107', 'L-0129'] 証明: ledger/proofs/L-0146.md
仮定: ['`(X, τ)` は任意の `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）である。']
任意の `M₃` 空間 `(X, τ)`（`SPEC.md` §2.6 / `Proj.IsM3`）は `M₂` 空間（`SPEC.md` §2.5：`T₃` 空間（`T₁` かつ正則）であり、`σ`-閉包保存（`σ`-CP）準基を持つ位相空間）である。したがって `(X, τ)` は、`[L-0129]`(1) の条件 (i)(ii) を満たす減少推移的開近傍割当列 `{V_n}_{n ∈ ℕ}`、および `[L-0107]`(1) による閉集合からなる `σ`-CP 準基 `𝒬 = ⋃_{n ∈ ℕ} 𝒬_n` を持つ。

## L-0281 [非形式検証済み/未着手] deps=['L-0006', 'L-0151', 'L-0178', 'L-0179', 'L-0184', 'L-0188', 'L-0192', 'L-0280'] 証明: ledger/proofs/L-0281.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\\emptyset$ を許す）である。']
$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）とし、$A_H(X)$、$K_H(X)=X\setminus A_H(X)$、$C_{\mathrm{CP}}(X)$ は `[L-0188]`、述語 $I_X(\cdot)$ は `[L-0178]`、残余核 $R_X(X)=X\setminus\bigcup\{W\in\tau:I_X(W)\}$ は `[L-0179]` の定義による。このとき次が成り立つ。
(1) この $X$ について、次の 3 条件は互いに同値である：`Proj.IsM1(X)`（`SPEC.md` §2.4）；$C_{\mathrm{CP}}(X)=X$；$K_H(X)=\emptyset$。
(2) $R_X(X)=\operatorname{cl}_X(K_H(X))$。
（(1) は、与えられた $M_3$ 空間について 3 条件の真偽が一致することを述べるだけで、全ての $M_3$ 空間でこれらが成り立つかどうかは主張しない。$M_1$ 空間は `[L-0006]` より $M_3$ 空間なので、(1) から、$M_1$ 空間の全ての点は単一 CP 開近傍基を持つ。）

## L-0307 [非形式検証済み/未着手] deps=[] 証明: ledger/proofs/L-0307.md
仮定: []
通常の位相の $\mathbb R$ に、内部が空でない閉集合の可算族 $\mathcal Q=\{Q_j:j\ge1\}$ で閉包保存（CP：任意の部分族の和の閉包が閉包の和に等しい）であり、次を満たすものがある：開集合の CP 族 $\mathcal L$ で「全ての $j\ge1$ に対し、空でない $L\in\mathcal L$ が $L\subseteq\operatorname{int}Q_j$ を満たして存在する」ものはない。

## L-0313 [非形式検証済み/未着手] deps=['L-0024', 'L-0035'] 証明: ledger/proofs/L-0313.md
仮定: ['X は M₃ 空間', 'E⊆Π(X)（空でもよい）']
$X$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）とする。CP とは、任意の部分族の和の閉包が各元の閉包の和に等しいことをいう。$\Pi(X)$ を次を満たす点 $p$ の全体とする：開集合の族 $\bigcup_{n\in\mathbb N}\mathcal Q_n$（各 $\mathcal Q_n$ は CP）があり、$p$ の全ての開近傍が空でない元を含む。$E\subseteq\Pi(X)$ とする。このとき開集合の族 $\mathcal C=\bigcup_{(r,n)\in\mathbb N^2}\mathcal C_{r,n}$（各 $\mathcal C_{r,n}$ は $X$ で CP）で、$E$ と交わる全ての開集合 $U$ に対し $\emptyset\neq C\subseteq U$ となる $C\in\mathcal C$ があるものが存在する。

## L-0314 [非形式検証済み/未着手] deps=['L-0188', 'L-0313'] 証明: ledger/proofs/L-0314.md
仮定: ['X は M₃ 空間（空でもよい）']
$X$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）とする。CP とは、任意の部分族の和の閉包が各元の閉包の和に等しいことをいう。$\sigma$-CP $\pi$-基とは、開集合の族 $\bigcup_{n\in\mathbb N}\mathcal B_n$（各 $\mathcal B_n$ は CP）で、全ての空でない開集合が空でない元を含むものをいう。$\Pi(X)$ を次を満たす点 $p$ の全体とする：開集合の族 $\bigcup_n\mathcal Q_n$（各 $\mathcal Q_n$ は CP）があり、$p$ の全ての開近傍が空でない元を含む。$A_H(X)$ は [L-0188] の定義とする。このとき次が成り立つ。
(1) $\Pi(X)$ は閉集合である。
(2) $\operatorname{cl}A_H(X)\subseteq\Pi(X)$。
(3) 次の 3 条件は同値である：$X$ が $\sigma$-CP $\pi$-基を持つ；$\Pi(X)=X$；$\Pi(X)$ が $X$ で稠密。
とくに $A_H(X)$ が稠密ならば $X$ は $\sigma$-CP $\pi$-基を持つ。

## L-0448 [非形式検証済み/未着手] deps=['L-0004', 'L-0005', 'L-0107', 'L-0146', 'L-0287', 'L-0312', 'L-0314', 'L-0332'] 証明: ledger/proofs/L-0448.md
仮定: ['位相空間はいずれも `Type 0` のもの（空空間を許す）', 'ZFC の選択公理（`Classical.choice`）を使用する']
位相空間は `Type 0` のものとする（空空間を許す）。空間が可分とは高々可算な稠密部分集合を持つことをいう。$2^\omega := \{0, 1\}^{\mathbb{N}}$（離散 $\{0, 1\}$ の可算直積位相）、$\mathfrak{S}_{2^\omega}$ を $2^\omega$ への連続単射を持つ可分 $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、空空間を許す）全体とし、$\Pi(\cdot)$・$\sigma$-CP $\pi$-基は `[L-0314]` の定義による。このとき次の 6 命題は互いに同値である（真偽は主張しない）：
- (M1) 空でない全ての可算ネットワークを持つ $M_3$ 空間 $X$ で $\Pi(X) \neq \emptyset$。
- (M2) 空でない全ての可分 $M_3$ 空間 $X$ で $\Pi(X) \neq \emptyset$。
- (M3) 全ての可分な $M_3$ 空間 $X$ は $\sigma$-CP $\pi$-基を持つ。
- (M4) 全ての可分な $M_3$ 空間 $X$ で $\Pi(X) = X$。
- (M5) 空でない全ての $F \in \mathfrak{S}_{2^\omega}$ で $\Pi(F) \neq \emptyset$。
- (M6) 全ての可分 $M_3$ 空間 $X$ と、$X$ の閉集合からなる単一 CP 族 $\mathcal{Q}$ に対し、開集合からなる $\sigma$-CP 族 $\mathcal{L} = \bigcup_{n \in \mathbb{N}} \mathcal{L}_n$ が存在して、$\operatorname{int}_X Q \neq \emptyset$ を満たす全ての $Q \in \mathcal{Q}$ に対し $\emptyset \neq L \subseteq \operatorname{int}_X Q$ となる $L \in \mathcal{L}$ が存在する。

## L-0449 [非形式検証済み/未着手] deps=['L-0039', 'L-0312', 'L-0314'] 証明: ledger/proofs/L-0449.md
仮定: ['位相空間は `Type 0` のもの', '(a) 任意位相空間と高々可算開族 $\\mathcal{T}$', '(b) 空でない可算ネットワーク $M_3$ 空間で $\\Pi(X) = \\emptyset$、可算閉ネットワーク $\\mathcal{M}$', '(c) 空でない位相空間 $(F, \\tau_F)$ で $\\Pi(F) = \\emptyset$、連続写像 $\\iota : F \\to 2^\\omega$']
位相空間は `Type 0` のものとする。$\Pi(\cdot)$ は `[L-0314]`（一般位相空間では `[L-0312]`）の定義による。$2^\omega := \{0, 1\}^{\mathbb{N}}$（離散 $\{0, 1\}$ の可算直積位相）とする。
- (a) $(X, \tau)$ を任意の位相空間（分離公理不要、$X = \emptyset$ を許す）、$\mathcal{T} \subseteq \tau$ を高々可算な開集合族とする。$G(\mathcal{T}) := \{p \in X : \forall O \in \tau,\ (p \in O \implies \exists T \in \mathcal{T},\ \emptyset \neq T \subseteq O)\}$ とおくと $G(\mathcal{T}) \subseteq \Pi(X)$。また $\Pi(X) = \emptyset$ ならば、任意の $p \in X$ に対しある $V_p \in \tau$（$p \in V_p$）が存在して、$\mathcal{T}$ の空でないどの元も $V_p$ に含まれない。
- (b) $(X, \tau)$ を空でない可算ネットワークを持つ $M_3$ 空間で $\Pi(X) = \emptyset$ を満たすものとし、$\mathcal{M}$ を $X$ の任意の可算閉ネットワーク（全ての元が閉集合である高々可算なネットワーク）とする。このとき空でない開集合 $V \subseteq X$ が存在して、$\mathcal{M}_V := \{M \in \mathcal{M} : M \subseteq V\}$ は部分空間 $V$ の可算閉ネットワークであり、かつ全ての $M \in \mathcal{M}_V$ は $X$ および $V$ において疎閉集合（閉集合かつ内部が空）である。
- (c) $(F, \tau_F)$ を空でない任意の位相空間で $\Pi(F) = \emptyset$ を満たし、連続写像 $\iota : F \to 2^\omega$ を持つものとし、$\tau_0 := \{\iota^{-1}(W) : W \subseteq 2^\omega \text{ 開}\} \subseteq \tau_F$ を $\iota$ により誘導される位相とする。このとき、(i) 任意の空でない $U \in \tau_F$ と任意の $p \in U$ に対し、$p \in W_p \subseteq U$ を満たす $W_p \in \tau_F$ が存在して、全ての $W \in \tau_F$（$W \subseteq W_p$）は $(U, \tau_0|_U)$ において内部が空（同値に $U \setminus W$ は $(U, \tau_0|_U)$ で稠密）である。(ii) 恒等写像 $\mathrm{id} : (F, \tau_0) \to (F, \tau_F)$ は至る所不連続である。

## L-0450 [非形式検証済み/未着手] deps=['L-0107', 'L-0146', 'L-0314', 'L-0449'] 証明: ledger/proofs/L-0450.md
仮定: ['$(X, \\tau)$ は `Type 0` の位相空間で可算ネットワーク $\\mathcal{M}$ を持つ（(4) と (5) 後半ではさらに $M_3$ かつ閉 $\\sigma$-CP 準基 $\\mathcal{Q} = \\bigcup_n \\mathcal{Q}_n$ を持つ）', 'ZFC の選択公理（`Classical.choice`）を使用する']
$(X, \tau)$ を可算ネットワーク $\mathcal{M}$ を持つ `Type 0` の位相空間（分離公理不要、$X = \emptyset$ を許す）、$\mathcal{Q}$ を $X$ の閉集合からなる単一 CP 族（$\mathcal{Q} = \emptyset$ を許す）とする。各 $x \in X$ に対し $\mathcal{Q}(x) := \{Q \in \mathcal{Q} : x \in Q\}$、$V_{\mathcal{Q}}(x) := X \setminus \bigcup \{Q \in \mathcal{Q} : x \notin Q\}$ とおき、同値関係 $x \sim_{\mathcal{Q}} y \iff \mathcal{Q}(x) = \mathcal{Q}(y)$ の同値類（原子）全体を $P := X / {\sim_{\mathcal{Q}}}$ とする。各原子 $E \in P$ に対し $\mathcal{Q}_E := \mathcal{Q}(x)$（$x \in E$ に依らない）および $H_E := \bigcap \mathcal{Q}_E$（$\mathcal{Q}_E = \emptyset$ のときは $H_E := X$）とおく。このとき：
1. 各 $x \in X$ で $V_{\mathcal{Q}}(x)$ は $x$ を含む開集合であり、全ての $y \in X$ で $y \in V_{\mathcal{Q}}(x) \iff \mathcal{Q}(y) \subseteq \mathcal{Q}(x)$。
2. $P$ は高々可算集合である。
3. 各 $E \in P$ で $H_E$ は $X$ の閉集合、$E = H_E \cap V_{\mathcal{Q}}(x)$（$x \in E$）は局所閉集合（閉集合と開集合の共通部分）である。また各 $Q \in \mathcal{Q}$ に対し $Q = \bigcup \{E \in P : E \subseteq Q\} = \bigcup \{H_E : E \in P,\ E \subseteq Q\}$。
4. さらに $(X, \tau)$ が $M_3$ 空間で $\mathcal{Q} = \bigcup_{n \in \mathbb{N}} \mathcal{Q}_n$ が閉集合からなる $\sigma$-CP 準基であるとする。各 $\mathcal{Q}_n$ の原子全体を $P_n$、各 $E \in P_n$ に対し $H^{(n)}_E := \bigcap \mathcal{Q}_{n, E}$（$\mathcal{Q}_{n, E} = \emptyset$ なら $X$）、$\mathcal{H}_n := \{H^{(n)}_E : E \in P_n,\ \mathcal{Q}_{n, E} \neq \emptyset\}$ とおくと、$\mathcal{H} := \bigcup_{n \in \mathbb{N}} \mathcal{H}_n$ は $X$ の可算閉ネットワークである。また、もし $X \neq \emptyset$ かつ $\Pi(X) = \emptyset$（`[L-0314]` の定義）ならば、空でない開集合 $V \subseteq X$ が存在して、全ての $n \in \mathbb{N}$ と全ての $Q \in \mathcal{Q}_n$（$Q \subseteq V$）について、$\{E \in P_n : E \subseteq Q\}$ の全ての元 $E$ で $H^{(n)}_E$ および $\operatorname{cl}_X E$ が $X$ の疎閉集合であり、さらに $\operatorname{int}_X Q \neq \emptyset$ ならば $\{E \in P_n : E \subseteq Q\}$ は可算無限集合である。
5. 一般の単一閉 CP 族 $\mathcal{Q}$ において、$P$ 上の二項関係 $[x] \le [y] \iff \mathcal{Q}(y) \subseteq \mathcal{Q}(x)$ は半順序であり、上向き集合（$a \in W \land a \le b \implies b \in W$）を開集合とする Alexandrov 位相を $P$ に入れると、自然な射影 $q : X \to P$（$q(x) := [x]$）は連続写像である。さらに $P$ の下向き集合（$b \in D \land a \le b \implies a \in D$）全体の引き戻し族 $\{q^{-1}(D) : D \subseteq P \text{ 下向き}\}$ は $\mathcal{Q}$ を含む $X$ の閉集合からなる単一 CP 族である。また (4) の仮定の下では、$q_n : X \to P_n$ から定まる直積写像 $(q_n)_{n \in \mathbb{N}} : X \to \prod_{n \in \mathbb{N}} P_n$ は連続単射である。

## X-0104 行き止まり
通常の位相の $\mathbb R$（とくに一般の $M_3$ 空間）において、内部が空でない閉集合の CP 族には、常にその内部を π 細分する CP 開族がある（全ての元 $Q$ に対し、空でない開集合 $L\subseteq\operatorname{int}Q$ を族の中に持つ）。
反例/理由: $Q_j=\{0\}\cup[1/(2j+1),1/(2j)]$（$j\ge1$）は CP の閉族だが、$\emptyset\ne L_j\subseteq\operatorname{int}Q_j$ と選ぶと $0\in\operatorname{cl}\bigcup_jL_j$ かつ $0\notin\operatorname{cl}L_j$ なので、そのような CP 開族はない（候補 L-0307）。否定されるのは与えられた閉族の内部を扱う一般手順だけで、準基をうまく選ぶ方法や、可算個の CP 開族での π 細分は否定されない。

## X-0157 行き止まり
可算ネットワークを持つ $M_3$ 空間 $X$ において、`[L-0129]`(1) の推移的開近傍割当列 $\{V_n(x)\}_{n \in \mathbb{N}, x \in X}$ をとれば、各 $n$ で族 $\{V_n(x) : x \in X\}$ は閉包保存（CP）である。
反例/理由: 収束点列 $X := \{0\} \cup \{1/k : k \ge 1\}$（通常位相、コンパクト距離空間ゆえ可算ネットワークを持つ $M_3$ 空間）上で $V_n(0) := \{0\} \cup \{1/k : k \ge n+1\}$、$V_n(1/k) := \{1/k\}$ とおくと `[L-0129]`(1) の推移性・単調減少性・閉集合分離条件をすべて満たすが、各 $n$ で $\{V_n(1/k) : k \ge 1\} = \{\{1/k\} : k \ge 1\}$ について $0 \in \operatorname{cl}_X(\bigcup_{k \ge 1} \{1/k\}) \setminus \bigcup_{k \ge 1} \operatorname{cl}_X(\{1/k\})$ となり CP でない。

## X-0159 行き止まり
`[L-0442]`(1) の空間 $Y = (F \times \{\infty\}) \cup (D \times \mathbb{N})$（$F \in \mathfrak{S}_{2^\omega}$、$M := F \times \{\infty\}$）と $Y$ の $\sigma$-CP 開基 $\mathcal{B} = \bigcup_{k \in \mathbb{N}} \mathcal{B}_k$ について、(a) $B \cap M = \emptyset$ の項に限っても $\operatorname{int}_M(\operatorname{cl}_Y(B) \cap M) \neq \emptyset$ となる元が常に存在する、(b) 単一層 $\mathcal{B}_0$ に対し $\{V_B : B \in \mathcal{B}_0\}$ や $\{B \cap M : B \in \mathcal{B}_0\}$ は常に $M$ で CP である、または $\mathcal{C}_0 = \{\operatorname{cl}_Y(B) \cap M : B \in \mathcal{B}_0\}$ の内部 $V_B$ を単一 CP 開族で $\pi$-細分できる。
反例/理由: $F = 2^\omega \in \mathfrak{S}_{2^\omega}$、$D = \{x \in 2^\omega : \exists m,\ \forall i \ge m,\ x(i) = 0\}$ 上の $Y = (2^\omega \times \{\infty\}) \cup (D \times \mathbb{N})$ に対し、(a) は可算 clopen 開基 $\mathcal{B}^{\mathrm{std}} = \{W([s], m) \cap Y\} \cup \{\{(d, k)\}\}$（各層 1 元族）において $B \cap M = \emptyset$ を満たす全項が閉単元集合 $\{(d, k)\}$ となり $\operatorname{cl}_Y(B) \cap M = \emptyset$、(b) は $C_j := [0^j{}^\frown 1]$, $Q_j := \{0^\omega\} \cup C_j$, $B_j := (C_j \times \{\infty\}) \cup ((Q_j \cap D) \times \{k \ge j\})$ からなる層 $\mathcal{B}_0 := \{B_j : j \in \mathbb{N}\}$ を $\mathcal{B}^{\mathrm{std}}$ に加えた $\sigma$-CP 開基において $(0^\omega, \infty) \in E_0$、$\{V_B\}$・$\{B \cap M\}$ が非 CP、かつ 1-CP 開 $\pi$-細分が存在しない（`R39-P3/D-L2`）。

