# 当たった補題の主張の全文（順不同でなく番号順ではない）

## L-0005（非形式検証済み/形式検証済み）
任意の位相空間 $(X, \tau)$ が $M_3$ 空間であり、$Y \subseteq X$ が任意の部分集合であるとき、部分空間 $(Y, \tau_Y)$（ここで $\tau_Y := \{U \cap Y : U \in \tau\}$）も $M_3$ 空間である。
仮定: ['$(X, \\tau)$ は $M_3$ 空間である（SPEC.md §2.6 / Proj.IsM3）。', '$Y \\subseteq X$ は部分空間位相 $\\tau_Y = \\{U \\cap Y : U \\in \\tau\\}$ を備える任意の部分集合である。']

## L-0027（非形式検証済み/形式検証済み）
$(X, \tau)$ を $M_1$ 空間、$\mathcal{B} = \bigcup_{n \in \mathbb{N}} \mathcal{B}_n$ をその $\sigma$-閉包保存開基とし、$F \subseteq X$ を任意の部分集合（部分空間位相 $\tau_F$ を備える）とする。もしすべての $B \in \mathcal{B}$ が境界保存条件 $\overline{B}^X \cap F \subseteq \overline{B \cap F}^F$ を満たすならば、部分空間 $(F, \tau_F)$ も $M_1$ 空間である。特に、$M_1$ 空間の任意の開部分空間および任意の稠密部分空間は $M_1$ 空間である。
仮定: ['$(X, \\tau)$ は $M_1$ 空間（SPEC.md §2.4 / Proj.IsM1）であり、$\\mathcal{B} = \\bigcup_{n \\in \\mathbb{N}} \\mathcal{B}_n$ はその $\\sigma$-閉包保存開基である。', '$F \\subseteq X$ は部分空間位相 $\\tau_F$ を備え、すべての $B \\in \\mathcal{B}$ について $\\overline{B}^X \\cap F \\subseteq \\overline{B \\cap F}^F$ が成り立つ。']

## L-0068（非形式検証済み/未着手）
$I$ を任意の高々可算集合（空集合および有限集合を含む）とし、各 $k \in I$ に対して $(X_k, \tau_k)$ が $M_0$ 空間（すなわち $T_3$ 空間であり、かつすべての元が clopen（開かつ閉）集合である $\sigma$-閉包保存開基を持つ空間）であるとする。積位相を備えた積空間 $X := \prod_{k \in I} X_k$ は $M_0$ 空間であり、したがって `Proj.IsM1(X)` かつ `Proj.IsM3(X)` である。
仮定: ['$I$ は高々可算集合（空・有限・可算無限を含む）であり、各 $k \\in I$ に対し $(X_k, \\tau_k)$ は $M_0$ 空間である。']

## L-0146（非形式検証済み/形式検証済み）
任意の `M₃` 空間 `(X, τ)`（`SPEC.md` §2.6 / `Proj.IsM3`）は `M₂` 空間（`SPEC.md` §2.5：`T₃` 空間（`T₁` かつ正則）であり、`σ`-閉包保存（`σ`-CP）準基を持つ位相空間）である。したがって `(X, τ)` は、`[L-0129]`(1) の条件 (i)(ii) を満たす減少推移的開近傍割当列 `{V_n}_{n ∈ ℕ}`、および `[L-0107]`(1) による閉集合からなる `σ`-CP 準基 `𝒬 = ⋃_{n ∈ ℕ} 𝒬_n` を持つ。
仮定: ['`(X, τ)` は任意の `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）である。']

## L-0151（非形式検証済み/未着手）
1. （全点 CP 開近傍基を持つ `M₃` 空間の `M₁` 性および非 `M₁` 空間における点障害の存在）：位相空間 `(X, τ)` において、点 `p ∈ X` の CP 開近傍基とは、開集合からなる閉包保存（CP）族 `𝒰(p) ⊆ τ` であって、(i) すべての `U ∈ 𝒰(p)` に対し `p ∈ U`、および (ii) 任意の開集合 `O ∈ τ`（`p ∈ O`）に対しある `U ∈ 𝒰(p)` が存在して `U ⊆ O` を満たすものをいう。もし `(X, τ)` が `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）であり、すべての点 `p ∈ X` が CP 開近傍基 `𝒰(p) ⊆ τ` を持つならば、`(X, τ)` は `M₁` 空間（`SPEC.md` §2.4 / `Proj.IsM1`）であり、かつ正則閉集合（`W = cl_X(int_X(W))`）からなる `σ`-CP 準基を持つ。対偶として、もし `M₃` 空間 `(X, τ)` が `M₁` 空間でないならば、`(X, τ)` は `M₂` 空間（`SPEC.md` §2.5）であって、しかも CP 開近傍基を持たない点 `p ∈ X` を少なくとも 1 つ含む。
2. （第一可算 `M₃ ⇒ M₁` 定理：`SPEC.md` §5 副目標 3）：すべての第一可算 `M₃` 空間 `(X, τ)` は `M₁` 空間（`Proj.IsM1`）である。さらに `(X, τ)` は正則閉集合からなる `σ`-CP 準基を持ち、任意の部分集合 `Y ⊆ X` に部分空間位相 `τ_Y := {U ∩ Y : U ∈ τ}` を入れた空間 `(Y, τ_Y)` も第一可算 `M₂` 空間かつ `M₁` 空間である。
3. （高々可算閉特異点を持つ `M₃` 空間の `M₁` 性）：点 `p ∈ X` の `σ`-CP 開近傍基とは、各 `𝒰_k(p) ⊆ τ`（`k ∈ ℕ`）が開集合の CP 族であるような列の和 `𝒰(p) = ⋃_{k ∈ ℕ} 𝒰_k(p)` であって、(i) すべての `U ∈ 𝒰(p)` に対し `p ∈ U`、および (ii) 任意の開集合 `O ∈ τ`（`p ∈ O`）に対しある `U ∈ 𝒰(p)` が存在して `U ⊆ O` を満たすものをいう。`(X, τ)` を `M₃` 空間、`E ⊆ X` を高々可算（空、有限、または可算無限）な閉集合とする。もし `X ∖ E` のすべての点 `x ∈ X ∖ E` が `X` において CP 開近傍基を持ち（とくに `X ∖ E` の全点で第一可算である場合を含む）、かつ各 `p ∈ E` が `X` において `σ`-CP 開近傍基を持つならば、`(X, τ)` は `M₁` 空間（`Proj.IsM1`）である。
仮定: ['`(X, τ)` は `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）であり、(1) では全点が CP 開近傍基を持ち（対偶では非 `M₁`）、(2) では第一可算（`Y ⊆ X` は任意部分集合）、(3) では高々可算閉集合 `E ⊆ X` に対し `X ∖ E` の全点が CP 開近傍基かつ `E` の各点が `σ`-CP 開近傍基を持つ。']

## L-0219（非形式検証済み/未着手）
次が成り立つ：
- **(a)（稠密部分空間）**：任意の位相空間 $(X, \tau)$（$X = \emptyset$ を許す）と稠密部分空間 $D \subseteq X$（$\operatorname{cl}_X(D) = X$）に対し、$C_{\mathrm{CP}}(X) \cap D \subseteq C_{\mathrm{CP}}(D)$（とくに $C_{\mathrm{CP}}(X) = X \implies C_{\mathrm{CP}}(D) = D$）。
- **(b)（可算直積）**：$\{(X_j, \tau_j)\}_{j \in \mathbb{N}}$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）の可算列、$X := \prod_{j \in \mathbb{N}} X_j$ を直積位相空間とする。もしすべての $j \in \mathbb{N}$ で $C_{\mathrm{CP}}(X_j) = X_j$ であるならば、$C_{\mathrm{CP}}(X) = X$ である
（ここで $C_{\mathrm{CP}}(Z) := \{a \in Z : \exists\,\text{単一 CP 開族 } \mathcal{U} \subseteq \tau_Z,\ (\forall U \in \mathcal{U},\ a \in U) \land (\forall O \in \tau_Z,\ (a \in O \implies \exists U \in \mathcal{U},\ U \subseteq O))\}$）。
仮定: ['(a) $(X, \\tau)$ は任意の位相空間、$D \\subseteq X$ は稠密部分空間である。', '(b) $\\{(X_j, \\tau_j)\\}_{j \\in \\mathbb{N}}$ はすべて $M_3$ 空間かつ $C_{\\mathrm{CP}}(X_j) = X_j$ を満たす空間列である。']

## L-0437（非形式検証済み/未着手）
位相空間は `Type 0` とする。Lašnev 空間とは、距離化可能空間 $M$ から連続な閉写像 $f$ が全射である空間 $Y$ をいう。$F_\sigma$-距離化可能とは、部分空間として距離化可能な閉集合（空を許す）の可算和であること（分離公理は仮定しない）。このとき次が成り立つ。(1) $Y$ が Lašnev 空間なら、$D':=\{y\in Y:f^{-1}(y)\text{ はコンパクトでない}\}$ は可算個の閉離散集合の和である。(2) 全ての Lašnev 空間（任意の濃度、空を含む）は、可算個の $F_\sigma$-距離化可能空間の積に位相埋め込みできる。(3) $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）が Lašnev 空間の高々可算個の積に位相埋め込みできるなら、$M_1$ 空間（`Proj.IsM1`）である。
仮定: ['Y は距離化可能空間の連続閉写像による像', '(3) では X は Type 0 の M_3 空間で、Lašnev 空間の高々可算積に埋め込める']

## L-0448（非形式検証済み/未着手）
位相空間は `Type 0` のものとする（空空間を許す）。空間が可分とは高々可算な稠密部分集合を持つことをいう。$2^\omega := \{0, 1\}^{\mathbb{N}}$（離散 $\{0, 1\}$ の可算直積位相）、$\mathfrak{S}_{2^\omega}$ を $2^\omega$ への連続単射を持つ可分 $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、空空間を許す）全体とし、$\Pi(\cdot)$・$\sigma$-CP $\pi$-基は `[L-0314]` の定義による。このとき次の 6 命題は互いに同値である（真偽は主張しない）：
- (M1) 空でない全ての可算ネットワークを持つ $M_3$ 空間 $X$ で $\Pi(X) \neq \emptyset$。
- (M2) 空でない全ての可分 $M_3$ 空間 $X$ で $\Pi(X) \neq \emptyset$。
- (M3) 全ての可分な $M_3$ 空間 $X$ は $\sigma$-CP $\pi$-基を持つ。
- (M4) 全ての可分な $M_3$ 空間 $X$ で $\Pi(X) = X$。
- (M5) 空でない全ての $F \in \mathfrak{S}_{2^\omega}$ で $\Pi(F) \neq \emptyset$。
- (M6) 全ての可分 $M_3$ 空間 $X$ と、$X$ の閉集合からなる単一 CP 族 $\mathcal{Q}$ に対し、開集合からなる $\sigma$-CP 族 $\mathcal{L} = \bigcup_{n \in \mathbb{N}} \mathcal{L}_n$ が存在して、$\operatorname{int}_X Q \neq \emptyset$ を満たす全ての $Q \in \mathcal{Q}$ に対し $\emptyset \neq L \subseteq \operatorname{int}_X Q$ となる $L \in \mathcal{L}$ が存在する。
仮定: ['位相空間はいずれも `Type 0` のもの（空空間を許す）', 'ZFC の選択公理（`Classical.choice`）を使用する']

## L-0453（非形式検証済み/未着手）
$(Y_1, \tau_1), (Y_2, \tau_2) \in \mathrm{Type\ 0}$ がともに $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、空集合を許す）であるならば、直積位相 $\tau_{\mathrm{prod}}$ を備えた直積空間 $Y_1 \times Y_2$ も $M_3$ 空間（`Proj.IsM3`）である。
仮定: ['$(Y_1, \\tau_1), (Y_2, \\tau_2)$ は `Type 0` の $M_3$ 空間（空を許す）']

## L-0405（非形式検証済み/未着手）
$\mathbb P=\mathbb N^{\mathbb N}$、$E:=C_k(\mathbb P,\mathbb R)$（コンパクト開位相）とする。$E\times E$ の開集合の族 $\mathcal C$（点を $(s,z)$ と書く）で、次を満たすものがある。
(i) $z\ne0$ の全ての点 $(s,z)$ で閉包保存である：$\mathcal A\subseteq\mathcal C$ かつ $(s,z)\in\overline{\bigcup\mathcal A}$ なら、ある $C\in\mathcal A$ で $(s,z)\in\overline C$。
(ii) 開集合 $U\subseteq E$ と、$U\times\{0\}$ を含む開集合 $V\subseteq E\times E$ に対し、$\mathcal A\subseteq\mathcal C$ で $U\times\{0\}\subseteq\bigcup\mathcal A\subseteq V\cap(U\times E)$ となるものがある。
仮定: ['$E=C_k(\\mathbb N^{\\mathbb N},\\mathbb R)$']

## L-0406（非形式検証済み/未着手）
$E:=C_k(\mathbb N^{\mathbb N},\mathbb R)$（コンパクト開位相）、$I$ を空でない離散空間とし、$Y'$ を、$I\times E\times E$ で各 $x\in E$ について $I\times\{(x,x)\}$ を1点に同一視した商空間とする。このとき $Y'$ の全ての点は、単一の閉包保存（CP）開近傍基（開集合の CP 族で、全ての元がその点を含み、その点の任意の開近傍がある元を含むもの）を持つ。
仮定: ['$E=C_k(\\mathbb N^{\\mathbb N},\\mathbb R)$', '$I$ は空でない離散空間']

## L-0443（非形式検証済み/未着手）
$\mathbb P=\mathbb N^{\mathbb N}$、$E=C_k(\mathbb P,\mathbb R)$（コンパクト開位相）とする。可算 k-ネットワークとは、部分集合の高々可算な族 $\mathcal N$ で、任意のコンパクト $\mathcal K$ と開集合 $O\supseteq\mathcal K$ に対し、有限個の元の和 $H$ で $\mathcal K\subseteq H\subseteq O$ となるものがあるもの。可算ネットワークはコンパクト集合を 1 点に限った条件を満たす高々可算な族。
(1) $E$ の全ての部分空間は可算 k-ネットワークと可算ネットワークを持つ。
(2) 命題「可算 k-ネットワークを持つ全ての $M_3$ 空間は $M_1$ である」から「$C_k(\mathbb P,\mathbb R)$ の全ての部分空間は $M_1$ である」が従う。
仮定: []

## L-0572（非形式検証済み/未着手）
$\mathbb{N} := \{0, 1, 2, \dots\}$、$\mathbb{N}_{\ge 1} := \{1, 2, 3, \dots\}$、$\mathbb{P} := \mathbb{N}^{\mathbb{N}}$（離散 $\mathbb{N}$ の可算直積位相）、$E := C_k(\mathbb{P}, \mathbb{R})$（コンパクト開位相、`[L-0047]`）、蝶ネクタイ空間 $(B, \tau_B)$（`[L-0015]`；$B = \mathbb{R}^2$、$B_0 := \mathbb{R} \times \{0\}$、$B_+ := \{(u, v) \in \mathbb{R}^2 : v \neq 0\}$、各 $(u, v) \in B_+$ は孤立、各 $(x, 0) \in B_0$ の基本近傍は $T(x, r) := \{(x, 0)\} \cup \{(u, v) \in \mathbb{R}^2 : |u - x| < r,\ |v| < r|u - x|\}$ for $r > 0$）、および直積空間 $W := E \times B$（直積位相）とする。また `Proj.IsM1`・`Proj.IsM3` は `SPEC.md` §2.4・§2.6、$A_H, K_H, C_{\mathrm{CP}}$ は `[L-0188]` の定義に従う。このとき次が成り立つ：
- (a)（同相不変性）任意の Type 0 の位相空間 $(Z_1, \tau_1), (Z_2, \tau_2)$ と同相写像 $h : Z_1 \to Z_2$（空空間を許す）に対し、`Proj.IsM3(Z_1) ⇔ Proj.IsM3(Z_2)`、`Proj.IsM1(Z_1) ⇔ Proj.IsM1(Z_2)`、および任意の $z \in Z_1$ で $z \in C_{\mathrm{CP}}(Z_1) \iff h(z) \in C_{\mathrm{CP}}(Z_2)$、$z \in A_H(Z_1) \iff h(z) \in A_H(Z_2)$、$z \in K_H(Z_1) \iff h(z) \in K_H(Z_2)$ が成り立つ。
- (b) `Proj.IsM3(W)` であり、任意の部分集合 $Y \subseteq W$（部分空間位相 $\tau_Y := \{O \cap Y : O \in \tau_W\}$；$Y = \emptyset$ を許す）について `Proj.IsM3(Y)` かつ $Y$ は $T_3$ 空間である。
- (c) $B_0$ は $B$ の閉部分集合であり、写像 $\iota : \mathbb{R} \to B_0,\ x \mapsto (x, 0)$ は標準 Euclid 位相の $\mathbb{R}$ と $(B_0, \tau_{B_0})$ の間の同相写像である。さらに $W_0 := E \times B_0$ は $W$ の閉部分集合であり、写像 $\mathrm{id}_E \times \iota : E \times \mathbb{R} \to W_0$ は直積空間 $E \times \mathbb{R}$ と部分空間 $(W_0, \tau_{W_0})$ の間の同相写像である。
- (d) 各 $n \in \mathbb{N}_{\ge 1}$ に対し $D_n := \{(u, v) \in \mathbb{R}^2 : |v| \ge 1/n\}$ は $B$ の clopen（開かつ閉）かつ離散な部分集合であり、$W_n := E \times D_n$ は $W$ の clopen 部分集合である。また任意の $b \in B_+$ に対し $\{b\}$ は $B$ の clopen 集合であり、$E \times \{b\}$ は $W$ の clopen 部分集合であって、第 1 射影 $(f, b) \mapsto f$ により $E$ と同相である。
- (e) $B = B_0 \cup \bigcup_{n \ge 1} D_n$ かつ $W = W_0 \cup \bigcup_{n \ge 1} W_n$ が成り立つ。
仮定: ['(a) では (Z_1, τ_1), (Z_2, τ_2) は Type 0 の位相空間（空空間を許す）、h : Z_1 → Z_2 は同相写像。', '(b)(c)(d)(e) では E := C_k(ℙ, ℝ)、(B, τ_B) は [L-0015] の蝶ネクタイ空間、W := E × B。']

## L-0573（非形式検証済み/未着手）
$\mathbb{N} := \{0, 1, 2, \dots\}$、$\mathbb{P} := \mathbb{N}^{\mathbb{N}}$（離散 $\mathbb{N}$ の可算直積位相）、$E := C_k(\mathbb{P}, \mathbb{R})$（コンパクト開位相、`[L-0030]`）とし、$\mathbb{R}$ は標準 Euclid 位相を持つものとする。`Proj.IsM1` は `SPEC.md` §2.4 に従う。このとき次が成り立つ：
- (a)（$E \times \mathbb{R}$ の $E$ への閉埋め込み）単射 $j : E \times \mathbb{R} \to E$ が存在して、像 $j(E \times \mathbb{R})$ は $E$ の閉部分集合であり、かつ $j : E \times \mathbb{R} \to j(E \times \mathbb{R})$（部分空間位相）は同相写像である。
- (b)（$M_1$ 空間と $\mathbb{R}$ の部分空間の直積）任意の Type 0 の $M_1$ 空間 $X$ と任意の部分集合 $A \subseteq \mathbb{R}$（部分空間位相；$X = \emptyset$ または $A = \emptyset$ を許す）に対し、直積空間 $X \times A$ は `Proj.IsM1(X × A)` である。
- (c)（互いに素な clopen $M_1$ 被覆）任意の Type 0 の位相空間 $(Z, \tau_Z)$（$Z = \emptyset$ を許す）が、ある添字集合 $I$（空・非可算を許す）にわたる互いに素な clopen 部分集合族 $\{C_i\}_{i \in I}$ により $Z = \bigcup_{i \in I} C_i$ と覆われ、かつすべての $i \in I$ に対し部分空間 $C_i$ が `Proj.IsM1(C_i)` であるならば、`Proj.IsM1(Z)` である。
仮定: ['(a) では E := C_k(ℙ, ℝ)、ℝ は標準 Euclid 位相。', '(b) では X は Type 0 の Proj.IsM1 空間、A ⊆ ℝ（ともに空を許す）。', '(c) では (Z, τ_Z) は Type 0 の位相空間（空を許す）、{C_i}_{i ∈ I} は互いに素な clopen 被覆で全 i ∈ I について Proj.IsM1(C_i)。', 'Classical.choice（(c) での各 C_i の σ-CP 開基選択；なお依存先 `[L-0047]` の内部でも Classical.choice を経由するが、ステップ 4・5 で必要な {B(g; K, ε) : K ∈ 𝒦*(ℙ), ε > 0} の開近傍基性は `[L-0030]`(1) のみで従う）。', '[標準: ℚ² は可算] および [標準: ℕ × ℕ は可算無限]（(b) で使用）。']

## L-0574（非形式検証済み/未着手）
$\mathbb{N} := \{0, 1, 2, \dots\}$、$\mathbb{P} := \mathbb{N}^{\mathbb{N}}$、$E := C_k(\mathbb{P}, \mathbb{R})$（コンパクト開位相）、$B$ を蝶ネクタイ空間（`[L-0572]`；$B_0 = \mathbb{R} \times \{0\}$、$B_+ = \{(u, v) \in \mathbb{R}^2 : v \neq 0\}$）、$W := E \times B$、$W_0 := E \times B_0$ とする。`Proj.IsM1`・`Proj.IsM3` は `SPEC.md` §2.4・§2.6、$A_H, K_H, C_{\mathrm{CP}}$ は `[L-0188]` の定義、$\mathrm{Iso}(Y) := \{y \in Y : \{y\} \in \tau_Y\}$ とする。任意の部分集合 $Y \subseteq W$（部分空間位相、$Y = \emptyset$ を許す）に対し、$Y_0 := Y \cap W_0$、および各 $b \in B_+$ に対し $Y_b := Y \cap (E \times \{b\})$ とおく。
- (1) `Proj.IsM1(Y_0)` かつ $\forall b \in B_+,\ \mathrm{Proj.IsM1}(Y_b)$ が成り立つならば、`Proj.IsM3(Y) ∧ Proj.IsM1(Y) ∧ C_CP(Y) = Y ∧ K_H(Y) = ∅ ∧ A_H(Y) = Y` である。
- (2) とくに、次のいずれかを満たす $Y \subseteq W$ はすべて `Proj.IsM3(Y) ∧ Proj.IsM1(Y) ∧ C_CP(Y) = Y ∧ K_H(Y) = ∅ ∧ A_H(Y) = Y` を満たす：
  - (2a) $Y_0$ が高々可算（空を許す）であり、かつ全 $b \in B_+$ で `Proj.IsM1(Y_b)`（とくに $Y \cap (E \times B_+) \subseteq \mathrm{Iso}(Y)$ のとき）。
  - (2b) $Y_0 = F \times A$（$F \subseteq E$ は `Proj.IsM1(F)` を満たす任意部分集合、$A \subseteq B_0$ は任意；とくに $F = E$、$F = P_{\mathrm{fan}} := \{\mathbf{0}\} \cup \{\mathbf{1}_{[0^k \frown (j+1)]} : k, j \in \mathbb{N}\} \subseteq E$（`[L-0540]`(2)）、および $F = P^*$（`[L-0540]`(2) により $E$ に閉埋め込みされた $P_{\mathrm{fan}}^{\mathbb{N}}$ のコピー）を含む）であり、かつ全 $b \in B_+$ で `Proj.IsM1(Y_b)`（とくに $Y \cap (E \times B_+) \subseteq \mathrm{Iso}(Y)$ のとき）。
  - (2c) $Y_0 = \bigcup_{k \in \mathbb{N}} (F_k \times A_k)$（各 $F_k \times A_k$ が $Y_0$ の閉集合であり、各 $F_k \subseteq E$ が `Proj.IsM1(F_k)`、各 $A_k \subseteq B_0$ が任意）であり、かつ全 $b \in B_+$ で `Proj.IsM1(Y_b)`。
  - (2d) $Y = Y_1 \times Y_2$（$Y_1 \subseteq E$ は `Proj.IsM1(Y_1)` を満たす任意部分集合、$Y_2 \subseteq B$ は任意部分集合）。
仮定: ['Y ⊆ W = C_k(ℙ, ℝ) × B は任意の部分集合（Y = ∅ を許す）。', 'Classical.choice（[L-0573](c) および [L-0439] 経由）。']

## L-0575（非形式検証済み/未着手）
$\mathbb{N} := \{0, 1, 2, \dots\}$、$\mathbb{P} := \mathbb{N}^{\mathbb{N}}$、$E := C_k(\mathbb{P}, \mathbb{R})$（コンパクト開位相）、$B$ を蝶ネクタイ空間（`[L-0572]`；$B_0 = \mathbb{R} \times \{0\}$、$B_+ = \{(u, v) \in \mathbb{R}^2 : v \neq 0\}$）、$W := E \times B$ とし、$\mathbb{R}$ は標準 Euclid 位相を持つものとする。`Proj.IsM1`・`Proj.IsM3` は `SPEC.md` §2.4・§2.6、$A_H, K_H, C_{\mathrm{CP}}$ は `[L-0188]` の定義、$\mathrm{Iso}(Y) := \{y \in Y : \{y\} \in \tau_Y\}$、性質 `(P)` は `[L-0370]` の定義に従う。次の命題を考える：
- (A) $\forall Y \subseteq W,\ \mathrm{Proj.IsM1}(Y)$（`[L-0572]`(b) と `[L-0281]`(1) より各 $Y$ について $C_{\mathrm{CP}}(Y) = Y$ および $K_H(Y) = \emptyset$ と同値）。
- (B) $\forall Y \subseteq W$（$Y$ は $W$ の閉部分空間）, $\mathrm{Proj.IsM1}(Y)$。
- (C) $\forall S \subseteq E,\ \mathrm{Proj.IsM1}(S)$。
- ($\mathrm{C}_1$) $\forall S \subseteq E \times \mathbb{R},\ \mathrm{Proj.IsM1}(S)$。
- (D) $\forall F \subseteq E$（$F$ は $E$ の閉部分空間）, $\mathrm{Proj.IsM1}(F)$。
- (E) $\forall C \subseteq E$（$C$ は $E$ の空でない閉部分空間）, $A_H(C) \neq \emptyset$。
- (F) $\forall Y \subseteq W,\ (\operatorname{cl}_Y(\mathrm{Iso}(Y)) = Y \implies \mathrm{Proj.IsM1}(Y) \land K_H(Y) = \emptyset)$。
- (G) $\forall Y \subseteq W,\ Y$ は性質 `(P)`（`[L-0370]` の定義）を持つ。
- (H) $\forall S \subseteq E,\ (\operatorname{cl}_S(\mathrm{Iso}(S)) = S \implies \mathrm{Proj.IsM1}(S) \land K_H(S) = \emptyset)$。
- ($\mathrm{H}_1$) $\forall S \subseteq E \times \mathbb{R},\ (\operatorname{cl}_S(\mathrm{Iso}(S)) = S \implies \mathrm{Proj.IsM1}(S) \land K_H(S) = \emptyset)$。
- (I) $\forall S \subseteq E,\ S$ は性質 `(P)` を持つ。
- ($\mathrm{RC}_W$) $\forall V \in \tau_W,\ \mathrm{Proj.IsM1}(\operatorname{cl}_W(V))$。
- ($\mathrm{RC}_E$) $\forall U \in \tau_E,\ \mathrm{Proj.IsM1}(\operatorname{cl}_E(U))$。
このとき ZFC 無条件で次がすべて成り立つ：
1. (A) $\iff$ (B) $\iff$ (C) $\iff$ ($\mathrm{C}_1$) $\iff$ (D) $\iff$ (E)。
2. (F) $\iff$ (G)、(H) $\iff$ ($\mathrm{H}_1$) $\iff$ (I)、(A) $\implies$ (F) $\implies$ (H)。
3. (A) $\implies$ ($\mathrm{RC}_W$) $\implies$ ($\mathrm{RC}_E$)。
（各命題の真偽そのものは主張しない。）
仮定: ['E := C_k(ℙ, ℝ)、B は [L-0015] の蝶ネクタイ空間、W := E × B、ℝ は標準 Euclid 位相。', '[標準: 直積空間の閉包公式]（任意の位相空間 X_1, X_2 と部分集合 P ⊆ X_1, Q ⊆ X_2 について cl_{X_1 × X_2}(P × Q) = cl_{X_1}(P) × cl_{X_2}(Q)；(3) で使用）。']

## L-0553（非形式検証済み/未着手）
(X, τ_X) を Type 0 の位相空間（X = ∅ を許す）、I を Type 0 の集合（I = ∅ を許す）、Φ : τ_X → 𝒫(I) を写像、𝒥 ⊆ 𝒫(I) を集合族とし、次の 6 条件を満たすとする：(I1) ∅ ∈ 𝒥；(I2) 下方閉包性 ∀ A, B ⊆ I, (A ⊆ B ∧ B ∈ 𝒥 ⇒ A ∈ 𝒥)；(I3) 有限和閉性 ∀ A, B ∈ 𝒥, A ∪ B ∈ 𝒥；(I4) 非退化性 ∀ U ∈ τ_X, (U ≠ ∅ ⇒ Φ(U) ∉ 𝒥)；(P1) 単調性 ∀ U_1, U_2 ∈ τ_X, (U_1 ⊆ U_2 ⇒ Φ(U_1) ⊆ Φ(U_2))；(P2) 疎性保存 ∀ U_1, U_2 ∈ τ_X, (U_1 ∩ U_2 = ∅ ⇒ Φ(U_1) ∩ Φ(U_2) ∈ 𝒥)。台集合 Z := (X × {0}) ∪ (I × {1}) ∈ Type 0（0 ≠ 1；直和型 X ⊕ I ∈ Type 0 と同一視）上に、U ∈ τ_X と N ⊆ I に対して W_Φ(U, N) := (U × {0}) ∪ ((Φ(U) ∖ N) × {1}) ⊆ Z とおき、族 𝒦 ⊆ 𝒫(I) に対して τ_Φ(X, I, Φ, 𝒦) := {O ⊆ Z : ∀ (x, 0) ∈ O, ∃ U ∈ τ_X, ∃ N ∈ 𝒦, (x ∈ U ∧ W_Φ(U, N) ⊆ O)} を定め、Z_Φ(X, I, Φ, 𝒦) := (Z, τ_Φ(X, I, Φ, 𝒦)) と書く。さらに局所化族 𝒥̂_Φ := {E ⊆ I : ∀ x ∈ X, ∃ U ∈ τ_X, (x ∈ U ∧ Φ(U) ∩ E ∈ 𝒥)} を定める。このとき次が成り立つ：(a) 任意の非空 U ∈ τ_X で Φ(U) ≠ ∅ であり、とくに X ≠ ∅ ⇒ I ≠ ∅。また Φ(∅) ∈ 𝒥。(b) 𝒥 ⊆ 𝒥̂_Φ、𝒥̂_Φ も (I1)〜(I4)・(P1)・(P2) を満たす、かつ (𝒥̂_Φ)̂_Φ = 𝒥̂_Φ。(c) τ_Z := τ_Φ(X, I, Φ, 𝒥) = τ_Φ(X, I, Φ, 𝒥̂_Φ) であり、τ_Z は Z 上の位相をなす。さらに、すべての W_Φ(U, N)（U ∈ τ_X, N ∈ 𝒥̂_Φ）およびすべての {(i, 1)}（i ∈ I）は τ_Z に属する。(d) Iso(Z) = I × {1}、cl_Z(Iso(Z)) = Z、さらに X ≠ ∅ なら Iso(Z) ⊊ Z（ここで Iso(Z) := {z ∈ Z : {z} ∈ τ_Z}）。
仮定: ['(X, τ_X) は Type 0 の位相空間（X = ∅ を許す）、I : Type 0（I = ∅ を許す）。', 'Φ : τ_X → 𝒫(I) および 𝒥 ⊆ 𝒫(I) は (I1)〜(I4)・(P1)・(P2) を満たす。', 'Classical.choice（排中律 Classical.em 経由で (b) の (I4) での非空開集合からの元抽出・(d) の Φ(U) ⊈ N からの元抽出で使用；(a) の Φ(U) ≠ ∅ は直観主義的に従う）。']

## L-0554（非形式検証済み/未着手）
(X, τ_X) を Type 0 の位相空間（X = ∅ を許す）、I : Type 0（I = ∅ を許す）、Φ : τ_X → 𝒫(I)、𝒥 ⊆ 𝒫(I) が [L-0553] の 6 条件 (I1)〜(I4)・(P1)・(P2) を満たすとし、Z := Z_Φ(X, I, Φ, 𝒥) = ((X × {0}) ∪ (I × {1}), τ_Z)、W_Φ(U, N) := (U × {0}) ∪ ((Φ(U) ∖ N) × {1})、𝒥̂_Φ := {E ⊆ I : ∀ x ∈ X, ∃ U ∈ τ_X, (x ∈ U ∧ Φ(U) ∩ E ∈ 𝒥)} とおく。このとき次の 2 条件は同値である：(a) Proj.IsM3(Z)（SPEC.md §2.6）。(b) Proj.IsM3(X) であり、かつある集合列 (F_n)_{n ∈ ℕ}（各 F_n ∈ 𝒥̂_Φ）が存在して I = ⋃_{n ∈ ℕ} F_n。
仮定: ['(X, τ_X), I, Φ, 𝒥 は [L-0553] の 6 条件 (I1)〜(I4)・(P1)・(P2) を満たす。', 'Classical.choice（ステップ 1 での O_x, U, N の選択およびステップ 2 の開性確認での V, N の選択、Classical.em による背理法）。']

## L-0555（非形式検証済み/未着手）
(X, τ_X) を Type 0 の位相空間（X = ∅ を許す）、I : Type 0（I = ∅ を許す）、Φ : τ_X → 𝒫(I)、𝒥 ⊆ 𝒫(I) が [L-0553] の 6 条件 (I1)〜(I4)・(P1)・(P2) を満たすとし、Z := Z_Φ(X, I, Φ, 𝒥) = ((X × {0}) ∪ (I × {1}), τ_Z)、W_Φ(U, N) := (U × {0}) ∪ ((Φ(U) ∖ N) × {1})、𝒥̂_Φ := {E ⊆ I : ∀ x ∈ X, ∃ U ∈ τ_X, (x ∈ U ∧ Φ(U) ∩ E ∈ 𝒥)} とおく。また A_H, K_H, C_CP は [L-0188] の定義、強形 𝒮 := (∃ (Y, τ_Y) : Type 0, Proj.IsM3(Y) ∧ cl_Y(Iso(Y)) = Y ∧ A_H(Y) ⊊ Y ∧ ∀ p ∈ K_H(Y), ∀ E ⊆ A_H(Y), ¬(p ∈ cl_Y(E) ⊆ E ∪ {p}))（[L-0529]）、Ψ_sep^∞ := (∀ (Y, τ_Y) : Type 0, Proj.IsM3(Y) ∧ Iso(Y) が可算無限かつ Y で稠密 ⇒ Proj.IsM1(Y))（[L-0471]）とする。このとき次が成り立つ：(1)（基本近傍の閉包公式）任意の B ∈ τ_X と任意の N ∈ 𝒥̂_Φ に対して、cl_Z(W_Φ(B, N)) ∩ (X × {0}) = cl_X(B) × {0}。(2)（単一 CP 開族の持ち上げ）𝒜 ⊆ τ_X が (X, τ_X) の単一 CP 開族（任意の部分族の和の閉包が各元の閉包の和に等しい族）であるならば、𝒜̃ := {W_Φ(B, N) : B ∈ 𝒜, N ∈ 𝒥̂_Φ} は (Z, τ_Z) の単一 CP 開族である。(3)（各点包含）I × {1} ⊆ C_CP(Z) ⊆ A_H(Z)、A_H(X) × {0} ⊆ A_H(Z)（同値に K_H(Z) ⊆ K_H(X) × {0}）、および C_CP(X) × {0} ⊆ C_CP(Z) が成り立つ。(4)（M_1 基底除外定理）Proj.IsM3(Z) かつ Proj.IsM3(X) かつ K_H(X) = ∅（とくに Proj.IsM3(Z) ∧ Proj.IsM1(X)）であるならば、Proj.IsM1(Z) ∧ K_H(Z) = ∅ ∧ A_H(Z) = Z が成り立つ（したがって Z は強形 𝒮 の実例でも ¬Ψ_sep^∞ の実例でもない）。(5)（対偶）もし Proj.IsM3(Z) ∧ K_H(Z) ≠ ∅（とくに Z が強形 𝒮 の実例）ならば、Proj.IsM3(X) ∧ K_H(X) ≠ ∅ ∧ ¬Proj.IsM1(X) が成り立つ。
仮定: ['(X, τ_X), I, Φ, 𝒥 は [L-0553] の 6 条件 (I1)〜(I4)・(P1)・(P2) を満たす。', '強形 𝒮 の定義は [L-0529]、Ψ_sep^∞ の定義は [L-0471]（[L-0529](2) の [L-0397] 依存部分は不使用）。', "Classical.choice（ステップ 1・2・3 での U, N', A, B_0, N_0, B の抽出および排中律 Classical.em）。"]

## L-0556（非形式検証済み/未着手）
(X, τ_X) を Type 0 の正則空間（SPEC.md §2.1：T_1 は仮定せず、任意の x ∈ X と任意の W ∈ τ_X（x ∈ W）に対し x ∈ U ⊆ cl_X(U) ⊆ W なる U ∈ τ_X が存在すること；X = ∅ を許す）、I : Type 0（I = ∅ を許す）、Φ : τ_X → 𝒫(I) を単調写像（[L-0553] の (P1)）とし、各 x ∈ X に対して集合族 𝒥_x ⊆ 𝒫(I) が次の 6 条件を満たすとする：(J1) ∅ ∈ 𝒥_x；(J2) ∀ A, B ⊆ I, (A ⊆ B ∧ B ∈ 𝒥_x ⇒ A ∈ 𝒥_x)；(J3) ∀ A, B ∈ 𝒥_x, A ∪ B ∈ 𝒥_x；(J4) ∀ U ∈ τ_X, (x ∈ U ⇒ Φ(U) ∉ 𝒥_x)；(J5) 局所整合性：∀ N ∈ 𝒥_x, ∃ U_0 ∈ τ_X, (x ∈ U_0 ∧ ∀ x' ∈ U_0, ∃ V ∈ τ_X, (x' ∈ V ∧ Φ(V) ∩ N ∈ 𝒥_{x'}))；(P2-x) ∀ U_1, U_2 ∈ τ_X, (U_1 ∩ U_2 = ∅ ⇒ Φ(U_1) ∩ Φ(U_2) ∈ 𝒥_x)。Z := (X × {0}) ∪ (I × {1}) ∈ Type 0 と W_Φ(U, N) := (U × {0}) ∪ ((Φ(U) ∖ N) × {1}) は [L-0553] の通りとし、τ_pt := {O ⊆ Z : ∀ (x, 0) ∈ O, ∃ U ∈ τ_X, ∃ N ∈ 𝒥_x, (x ∈ U ∧ W_Φ(U, N) ⊆ O)}、𝒥_glob := {E ⊆ I : ∀ x ∈ X, ∃ U ∈ τ_X, (x ∈ U ∧ Φ(U) ∩ E ∈ 𝒥_x)} と定める。このとき次が成り立つ：(a) 𝒥_glob は [L-0553] の (I1)〜(I4)・(P1)・(P2) を満たし、かつ (𝒥_glob)̂_Φ = 𝒥_glob。(b) τ_pt = τ_Φ(X, I, Φ, 𝒥_glob)（したがって [L-0553](c) より τ_pt は Z 上の位相をなし、[L-0553] と [L-0555] がそのまま適用できる）。(c) とくに Z_pt := (Z, τ_pt) が Proj.IsM3(Z_pt) かつ Proj.IsM1(X) を満たすならば、Proj.IsM1(Z_pt) ∧ K_H(Z_pt) = ∅ ∧ A_H(Z_pt) = Z である（A_H, K_H は [L-0188] の定義）。
仮定: ['(X, τ_X) は Type 0 の正則空間（T_1 不要、X = ∅ を許す）、I : Type 0（I = ∅ を許す）。', 'Φ : τ_X → 𝒫(I) は (P1) を満たし、各 𝒥_x は (J1)〜(J5)・(P2-x) を満たす。', "Classical.em（ステップ 2 での x' ∈ U_0 ∨ x' ∉ U_0 の場合分け；Lean では Classical.choice から導出される。ステップ 1〜2 の U, V, U_0, U_1 の取得は ∃ 除去のみで選択公理は不要）。"]

## L-0450（非形式検証済み/未着手）
$(X, \tau)$ を可算ネットワーク $\mathcal{M}$ を持つ `Type 0` の位相空間（分離公理不要、$X = \emptyset$ を許す）、$\mathcal{Q}$ を $X$ の閉集合からなる単一 CP 族（$\mathcal{Q} = \emptyset$ を許す）とする。各 $x \in X$ に対し $\mathcal{Q}(x) := \{Q \in \mathcal{Q} : x \in Q\}$、$V_{\mathcal{Q}}(x) := X \setminus \bigcup \{Q \in \mathcal{Q} : x \notin Q\}$ とおき、同値関係 $x \sim_{\mathcal{Q}} y \iff \mathcal{Q}(x) = \mathcal{Q}(y)$ の同値類（原子）全体を $P := X / {\sim_{\mathcal{Q}}}$ とする。各原子 $E \in P$ に対し $\mathcal{Q}_E := \mathcal{Q}(x)$（$x \in E$ に依らない）および $H_E := \bigcap \mathcal{Q}_E$（$\mathcal{Q}_E = \emptyset$ のときは $H_E := X$）とおく。このとき：
1. 各 $x \in X$ で $V_{\mathcal{Q}}(x)$ は $x$ を含む開集合であり、全ての $y \in X$ で $y \in V_{\mathcal{Q}}(x) \iff \mathcal{Q}(y) \subseteq \mathcal{Q}(x)$。
2. $P$ は高々可算集合である。
3. 各 $E \in P$ で $H_E$ は $X$ の閉集合、$E = H_E \cap V_{\mathcal{Q}}(x)$（$x \in E$）は局所閉集合（閉集合と開集合の共通部分）である。また各 $Q \in \mathcal{Q}$ に対し $Q = \bigcup \{E \in P : E \subseteq Q\} = \bigcup \{H_E : E \in P,\ E \subseteq Q\}$。
4. さらに $(X, \tau)$ が $M_3$ 空間で $\mathcal{Q} = \bigcup_{n \in \mathbb{N}} \mathcal{Q}_n$ が閉集合からなる $\sigma$-CP 準基であるとする。各 $\mathcal{Q}_n$ の原子全体を $P_n$、各 $E \in P_n$ に対し $H^{(n)}_E := \bigcap \mathcal{Q}_{n, E}$（$\mathcal{Q}_{n, E} = \emptyset$ なら $X$）、$\mathcal{H}_n := \{H^{(n)}_E : E \in P_n,\ \mathcal{Q}_{n, E} \neq \emptyset\}$ とおくと、$\mathcal{H} := \bigcup_{n \in \mathbb{N}} \mathcal{H}_n$ は $X$ の可算閉ネットワークである。また、もし $X \neq \emptyset$ かつ $\Pi(X) = \emptyset$（`[L-0314]` の定義）ならば、空でない開集合 $V \subseteq X$ が存在して、全ての $n \in \mathbb{N}$ と全ての $Q \in \mathcal{Q}_n$（$Q \subseteq V$）について、$\{E \in P_n : E \subseteq Q\}$ の全ての元 $E$ で $H^{(n)}_E$ および $\operatorname{cl}_X E$ が $X$ の疎閉集合であり、さらに $\operatorname{int}_X Q \neq \emptyset$ ならば $\{E \in P_n : E \subseteq Q\}$ は可算無限集合である。
5. 一般の単一閉 CP 族 $\mathcal{Q}$ において、$P$ 上の二項関係 $[x] \le [y] \iff \mathcal{Q}(y) \subseteq \mathcal{Q}(x)$ は半順序であり、上向き集合（$a \in W \land a \le b \implies b \in W$）を開集合とする Alexandrov 位相を $P$ に入れると、自然な射影 $q : X \to P$（$q(x) := [x]$）は連続写像である。さらに $P$ の下向き集合（$b \in D \land a \le b \implies a \in D$）全体の引き戻し族 $\{q^{-1}(D) : D \subseteq P \text{ 下向き}\}$ は $\mathcal{Q}$ を含む $X$ の閉集合からなる単一 CP 族である。また (4) の仮定の下では、$q_n : X \to P_n$ から定まる直積写像 $(q_n)_{n \in \mathbb{N}} : X \to \prod_{n \in \mathbb{N}} P_n$ は連続単射である。
仮定: ['$(X, \\tau)$ は `Type 0` の位相空間で可算ネットワーク $\\mathcal{M}$ を持つ（(4) と (5) 後半ではさらに $M_3$ かつ閉 $\\sigma$-CP 準基 $\\mathcal{Q} = \\bigcup_n \\mathcal{Q}_n$ を持つ）', 'ZFC の選択公理（`Classical.choice`）を使用する']

## L-0525（非形式検証済み/未着手）
位相空間は Type 0（空空間を許す）、mosaical / σ-mosaical および型写像 τ_𝒜(x) := {A ∈ 𝒜 : x ∈ A} は [L-0378] の定義による。(Y, τ_Y) を可算ネットワークを持つ M_3 空間とし、𝒬 ⊆ 𝒫(Y) を閉集合からなる単一 CP 族（𝒬 = ∅ を許す）とする。(1) 𝒬 は [L-0378] の意味で mosaical である。(2) [L-0450](5) の原子半順序 (P, ≤)（P = Y / ~_𝒬）と連続射影 q : Y → P（q(x) := [x]）に対し、上向き集合の引き戻し開族 𝒲_𝒬 := {q^{-1}(W) : W ⊆ P は上向き} ⊆ τ_Y および補集合開族 𝒬^c := {Y ∖ Q : Q ∈ 𝒬} ⊆ τ_Y はいずれも [L-0378] の意味で mosaical である。(3) 可算ネットワークを持つ任意の M_0 空間（T_3 かつ全元 clopen の σ-CP 開基を持つ空間）は σ-mosaical 開基を持ち、[L-0472](c)(b)(a) を満たす。とくに ℙ = ℕ^ℕ 上の C_k(ℙ, {0, 1}) の任意の部分空間（全体を含む）は σ-mosaical 開基を持ち、[L-0472](c)(b)(a) を満たす。
仮定: ['Classical.choice（(1)(2) の代表元選択・逆像選択・可算個の F_σ 集合の和が F_σ であること）。']

## L-0533（非形式検証済み/未着手）
1. 位相空間 $(X, \tau_X), (Y, \tau_Y)$ について同相写像 $f : X \to Y$ が存在するならば、`Proj.IsM3(X)` $\implies$ `Proj.IsM3(Y)` かつ `Proj.IsM1(X)` $\implies$ `Proj.IsM1(Y)` が成り立つ。
2. $\mathbb{N} := \{0, 1, 2, \dots\}$、$\mathbb{P} := \mathbb{N}^{\mathbb{N}}$（離散空間 $\mathbb{N}$ の可算直積位相空間）、$\mathcal{K}(\mathbb{P})$ を $\mathbb{P}$ のコンパクト部分集合全体とする。$\mathcal{K} \subseteq \mathcal{K}(\mathbb{P})$ を `[L-0040]` の (a)(b)(c) を満たすコンパクトイデアル、$h : \mathbb{P} \to \mathbb{P}$ を自己同相写像とし、$h^{-1}(\mathcal{K}) := \{h^{-1}(K) : K \in \mathcal{K}\}$、および各 $L \subseteq \mathbb{P}$ に対し $\varphi_h(L) := h(\varphi(h^{-1}(L)))$（$\varphi : \mathcal{P}(\mathbb{P}) \to \mathcal{P}(\mathbb{P})$ は `[L-0515]` の定義）とおく。このとき、(2a) $h^{-1}(\mathcal{K}) \subseteq \mathcal{K}(\mathbb{P})$ は `[L-0040]` の (a)(b)(c) を満たし、引き戻し $T_h : C_{\mathcal{K}}(\mathbb{P}, \mathbb{R}) \to C_{h^{-1}(\mathcal{K})}(\mathbb{P}, \mathbb{R})$, $g \mapsto g \circ h$ は同相写像である；(2b) もし $\forall K \in \mathcal{K},\ \varphi_h(K) \in \mathcal{K}$ が成り立つならば、$C_{\mathcal{K}}(\mathbb{P}, \mathbb{R})$ は `Proj.IsM3`、`Proj.IsM1`、および $C_{\mathrm{CP}}(C_{\mathcal{K}}(\mathbb{P}, \mathbb{R})) = C_{\mathcal{K}}(\mathbb{P}, \mathbb{R})$（`[L-0188]` の定義）を ZFC で満たす。
仮定: ['(1) では $(X, \\tau_X), (Y, \\tau_Y)$ は位相空間で $f : X \\to Y$ は同相写像。', '(2) では $\\mathcal{K} \\subseteq \\mathcal{K}(\\mathbb{P})$ は `[L-0040]` の (a)(b)(c) を満たすコンパクトイデアル、$h : \\mathbb{P} \\to \\mathbb{P}$ は自己同相写像。', '`Classical.choice`（(1) の `S_Y` 定義における排中律分岐で使用）。']

## L-0504（非形式検証済み/未着手）
$\mathbb{N} := \{0, 1, 2, \dots\}$、$\mathbb{P} := \mathbb{N}^{\mathbb{N}}$（離散位相を持つ $\mathbb{N}$ の可算直積位相空間）、$K_0 := C_k(\mathbb{P}, \{0, 1\})$（離散位相を持つ $\{0, 1\}$ 上のコンパクト開位相空間）、$\mathbf{0} \in K_0$ を定数 $0$ 関数、$Y_0 := \mathbb{R} \times K_0$（$\mathbb{R}$ は標準ユークリッド位相、$Y_0$ は直積位相）とする。このとき次が成り立つ：(1) $K_0$ は $M_0$ 空間（`[L-0071]` の定義：$T_3$ かつ clopen 集合からなる $\sigma$-CP 開基を持つ空間）であり、$Y_0$ は $M_1$ 空間（`SPEC.md` §2.4 / `Proj.IsM1(Y_0)`）かつ $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3(Y_0)`）である；(2) $Y_0$ は点 $(0, \mathbf{0})$ において第一可算でない（可算な開近傍基を持たない）。したがって $Y_0$ は第一可算空間でない；(3) $Y_0$ は点 $(0, \mathbf{0})$ において clopen 集合からなる開近傍基を持たない。したがって $Y_0$ は零次元空間でなく、$M_0$ 空間でもない。
仮定: ['`Classical.choice`（ステップ 4 の $C_{n, i}, S_{n, i}$ とステップ 6 の $F_n$ の選択）']

## L-0505（非形式検証済み/未着手）
$\mathbb{N} := \{0, 1, 2, \dots\}$、$\mathbb{P} := \mathbb{N}^{\mathbb{N}}$（離散位相の可算直積位相空間）、$K_0 := C_k(\mathbb{P}, \{0, 1\})$（離散 $\{0, 1\}$ 上のコンパクト開位相空間）、$Y_0 := \mathbb{R} \times K_0$（直積位相）とし、閉集合 $A_0 := \{0\} \times K_0$ を一点 $\ast$ に縮約した商空間 $Z_0 := Y_0 / A_0$（商写像を $q : Y_0 \to Z_0$ とし、商位相 $\tau_{Z_0} := \{O \subseteq Z_0 : q^{-1}(O) \in \tau_{Y_0}\}$ を備える）を考える。このとき次が成り立つ：(1) $Z_0$ は $M_1$ 空間（`SPEC.md` §2.4 / `Proj.IsM1(Z_0)`）かつ $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3(Z_0)`）である；(2) 点 $\ast \in Z_0$ において、次の 3 条件をすべて満たす開集合列 $\{H_n\}_{n \in \mathbb{N}} \subseteq \tau_{Z_0}$ と部分集合族 $\mathcal{U} \subseteq \mathcal{P}(Z_0)$ の組は存在しない：(i) すべての $n \in \mathbb{N}$ で $\ast \in H_n \in \tau_{Z_0}$ かつ $\operatorname{cl}_{Z_0}(H_{n+1}) \subseteq H_n$；(ii) すべての $U \in \mathcal{U}$ は clopen 集合で $\ast \in U$ を満たし、$\mathcal{U}$ は $Z_0$ において単一 CP 族（任意の部分族 $\mathcal{T} \subseteq \mathcal{U}$ で $\operatorname{cl}_{Z_0}(\bigcup \mathcal{T}) = \bigcup_{U \in \mathcal{T}} \operatorname{cl}_{Z_0}(U)$）である；(iii) 族 $\{H_n \cap U : n \in \mathbb{N},\ U \in \mathcal{U}\}$ は $\ast$ の開近傍基である。
仮定: ['`Classical.choice`（ステップ 4 の $r_n$ の選択）']

## L-0506（非形式検証済み/未着手）
位相空間 $(F, \tau_F)$ が「境界保存単一 CP 開近傍基性」を満たすとは、すべての $O \in \tau_F$ とすべての $p \in M := \operatorname{cl}_F(O) \setminus O$ に対し、$p$ の開近傍基 $\mathcal{V} \subseteq \tau_F$ が存在して、(i) $\mathcal{V}$ が $F$ で単一 CP 族（任意の部分族 $\mathcal{T} \subseteq \mathcal{V}$ で $\operatorname{cl}_F(\bigcup \mathcal{T}) = \bigcup_{V \in \mathcal{T}} \operatorname{cl}_F(V)$）、(ii) 全 $V \in \mathcal{V}$ で $\operatorname{cl}_F(V) \cap M \subseteq \operatorname{cl}_F(V \cap O)$ を満たすことをいう。また $M_0$ 空間は `[L-0071]` の定義、性質 `(P)` は `[L-0370]` の定義による。このとき次が成り立つ：(1) $\mathbb{P} := \mathbb{N}^{\mathbb{N}}$（離散 $\mathbb{N} := \{0, 1, 2, \dots\}$ の可算直積位相）、$K_0 := C_k(\mathbb{P}, \{0, 1\})$（離散 $\{0, 1\}$ 上のコンパクト開位相）、$Y_0 := \mathbb{R} \times K_0$ は非第一可算かつ非零次元な $M_1$ 空間（かつ $M_3$ 空間）であり、境界保存単一 CP 開近傍基性および性質 `(P)` を満たす。(2) 任意の距離空間 $(X, d)$ と任意の $M_0$ 空間 $K$ の直積 $X \times K$ の任意の部分空間 $F$（$F = \emptyset$ を許す）は境界保存単一 CP 開近傍基性および性質 `(P)` を満たす。(3) 任意の高々可算集合 $I, J$（空・有限・可算無限を許す）、各 $k \in I$ に対する第一可算 $T_3$ 空間 $X_k$、および各 $j \in J$ に対する $M_0$ 空間 $K_j$ に対し、直積 $(\prod_{k \in I} X_k) \times (\prod_{j \in J} K_j)$ の任意の部分空間 $F$（$F = \emptyset$ を許す）は境界保存単一 CP 開近傍基性および性質 `(P)` を満たす。
仮定: ['`Classical.choice`（`[L-0503]`・`[L-0504]`・ステップ 3 の可算開近傍基の選択）']

## L-0531（非形式検証済み/未着手）
ℝ（標準 Euclid 距離）において ℚ ⊆ ℝ、𝒩_ℚ := {N ⊆ ℚ : int_ℝ(cl_ℝ(N)) = ∅} とおき、L-0530 の空間 Y_0 := Y(ℝ, ℚ, 𝒩_ℚ) ∈ Type 0 を定める。このとき Y_0 は次を満たす。(1) Proj.IsM3(Y_0)、Iso(Y_0) = ℚ × {1}（可算無限）が Y_0 で稠密、かつ Iso(Y_0) ⊊ Y_0（非可算・可分・非離散）。(2) δ(Iso(Y_0)) = Iso(Y_0)。(3) Y_0 は WAP・逐次・Fréchet–Urysohn・k-空間・第一可算のいずれでもない。(4) Proj.IsM1(Y_0) かつ K_H(Y_0) = ∅（強形 𝒮 の実例ではない）。
仮定: ['なし（ZFC の標準定理と依存補題のみ）。']

## L-0544（非形式検証済み/未着手）
$\mathbb{R}$ を標準 Euclid 距離を備えた `Type 0` の実数直線、$D := \mathbb{Q} \subseteq \mathbb{R}$、$\mathcal{N}_{\mathbb{Q}} := \{N \subseteq \mathbb{Q} : \operatorname{int}_{\mathbb{R}}(\operatorname{cl}_{\mathbb{R}}(N)) = \emptyset\}$、$Q_0 := \{m / 2^k : m \in \mathbb{Z},\ k \in \mathbb{N}\} \subseteq \mathbb{Q}$、$Q_1 := \mathbb{Q} \setminus Q_0$ とし、
$$\mathcal{J}_{**} := \bigl\{A \subseteq \mathbb{Q} : \operatorname{int}_{\mathbb{R}}(\operatorname{cl}_{\mathbb{R}}(A \cap Q_1)) = \emptyset \land \exists \varepsilon > 0,\ \operatorname{int}_{\mathbb{R}}(\operatorname{cl}_{\mathbb{R}}(A \cap Q_0 \cap (-\varepsilon, \varepsilon))) = \emptyset\bigr\}$$
とおく。`[L-0541]` の構成により $Y_* := Y(\mathbb{R}, \mathbb{Q}, \mathcal{J}_{**}) \in \mathrm{Type\ 0}$ とすると、次が成り立つ：
- (a) $Q_0, Q_1$ はともに $\mathbb{R}$ で稠密であり、$\mathcal{J}_{**}$ は `[L-0541]` の (I1)〜(I4) を満たし、かつ $\mathcal{N}_{\mathbb{Q}} \subsetneq \mathcal{J}_{**}$ である。
- (b) `Proj.IsM3(Y_*)`、$\mathrm{Iso}(Y_*) = \mathbb{Q} \times \{1\}$ が $Y_*$ で稠密、かつ $\mathrm{Iso}(Y_*) \subsetneq Y_*$（可算無限稠密孤立点集合と非可算な非孤立点集合 $\mathbb{R} \times \{0\}$ を持つ）。
- (c) $E := Q_0 \times \{1\} \subseteq \mathrm{Iso}(Y_*)$ に対し $\operatorname{cl}_{Y_*}(E) = E \cup \{(0, 0)\}$ が成り立つ。したがって $(0, 0) \in \delta(\mathrm{Iso}(Y_*)) \setminus \mathrm{Iso}(Y_*)$（$\delta(A) := A \cup \{p : \exists E \subseteq A,\ p \in \operatorname{cl}(E) \subseteq E \cup \{p\}\}$ は `[L-0376]` の定義）。
- (d) `Proj.IsM1(Y_*)` かつ $K_H(Y_*) = \emptyset$（$A_H, K_H$ は `[L-0188]` の定義；したがって `[L-0529]` の強形 $\mathcal{S} := (\exists (Z, \tau_Z) : \mathrm{Type\ 0},\ \mathrm{Proj.IsM3}(Z) \land \operatorname{cl}_Z(\mathrm{Iso}(Z)) = Z \land A_H(Z) \subsetneq Z \land \forall p \in K_H(Z),\ \forall E \subseteq A_H(Z),\ \neg(p \in \operatorname{cl}_Z(E) \subseteq E \cup \{p\}))$ の実例ではない）。
仮定: ['$\\mathbb{R}$ は標準 Euclid 距離を備えた `Type 0` の実数直線。', '同ラウンド前提 `[L-0541]`, `[L-0542]`, `[L-0543]`。', '`Classical.choice`（$\\mathbb{R}$ での $\\mathbb{Q}$ 稠密性・アルキメデスの性質と標準実数計算）。']

## L-0563（非形式検証済み/未着手）
$Y_0 := Y(\mathbb{R}, \mathbb{Q}, \mathcal{N}_{\mathbb{Q}}) \in \mathrm{Type\ 0}$（`[L-0531]`、ここで $\mathbb{R}$ は標準 Euclid 距離位相、$\mathcal{N}_{\mathbb{Q}} := \{N \subseteq \mathbb{Q} : \operatorname{int}_{\mathbb{R}}(\operatorname{cl}_{\mathbb{R}}(N)) = \emptyset\}$）、$B \in \mathrm{Type\ 0}$ を `[L-0015]` の蝶ネクタイ空間とする。このときすべての $X_2 \in \{Y_0, \mathbb{R}, B\}$ と直積空間 $W := Y_0 \times X_2$ について次が成り立つ：
1. `Proj.IsM3(W)`。
2. **任意の** 部分集合 $F \subseteq W$（部分空間位相 $\tau_F := \{O \cap F : O \in \tau_W\}$；$F = \emptyset$ および $F = W$ を許す）に対して、`Proj.IsM3(F)`、$C_{\mathrm{CP}}(F) = F$、`Proj.IsM1(F)`、$K_H(F) = \emptyset$、および $A_H(F) = F$（$A_H, K_H, C_{\mathrm{CP}}$ は `[L-0188]` の定義）が成り立つ。
3. 孤立点集合について、$\mathrm{Iso}(Y_0 \times \mathbb{R}) = \emptyset$、$\mathrm{Iso}(Y_0 \times B) = (\mathbb{Q} \times \{1\}) \times \{(u, v) \in \mathbb{R}^2 : v \neq 0\}$（非空かつ真部分集合）、$\mathrm{Iso}(Y_0 \times Y_0) = (\mathbb{Q} \times \{1\}) \times (\mathbb{Q} \times \{1\})$（可算無限かつ真部分集合）である。
仮定: ['$Y_0 := Y(\\mathbb{R}, \\mathbb{Q}, \\mathcal{N}_{\\mathbb{Q}})$ は `[L-0530]`・`[L-0531]` の空間（$\\mathbb{R}$ は標準 Euclid 距離位相）。', '$B = \\mathbb{R}^2$ は `[L-0015]` の蝶ネクタイ空間。', '$X_2 \\in \\{Y_0, \\mathbb{R}, B\\}$、$F \\subseteq Y_0 \\times X_2$ は任意の部分集合。', '`Classical.choice`（`[L-0562]` 経由）。']

## L-0568（非形式検証済み/未着手）
次のいずれかの空間 $(Z, \tau_Z) : \mathrm{Type\ 0}$ と、任意の位相空間 $(Y, \tau_Y) : \mathrm{Type\ 0}$ および任意の閉連続全射 $f : Z \to Y$（繊維のコンパクト性・既約性・離散性を一切仮定しない）に対して、`Proj.IsM3(Y)`、`Proj.IsM1(Y)`、$K_H(Y) = \emptyset$（`[L-0188]`）、および $Y$ の全閉集合の CP 開外開基保有が成り立つ：
1. 任意の第一可算 $M_3$ 空間 $Z$（とくに $B \times \mathbb{N}$；ここで $B$ は `[L-0015]` の蝶ネクタイ空間、$\mathbb{N}$ は離散空間）。
2. 任意の無限集合 $I : \mathrm{Type\ 0}$ に対する CW ハリネズミ $W_I$（`[L-0019]`）。
3. 任意の無限集合 $I : \mathrm{Type\ 0}$ と任意のコンパクト $M_3$ 空間 $K : \mathrm{Type\ 0}$ の直積 $W_I \times K$、ならびに $W_I \times \mathbb{R}$ および $W_\omega \times W_\omega$（$\omega := \mathbb{N}$）。
4. 接着空間 $Z_{\mathrm{adj}}$（`[L-0104]`）。
5. 非 WAP・非逐次・非 Fréchet–Urysohn・非 $k$-空間・非第一可算な `M_1` 空間 $Y_0 := Y(\mathbb{R}, \mathbb{Q}, \mathcal{N}_{\mathbb{Q}})$（`[L-0531]`）。
6. `[L-0108]` の構成 $Z_0(X) := (X \times \{\infty\}) \cup (X \times \mathbb{N})$。ただし $X : \mathrm{Type\ 0}$ は任意の $M_2$ 空間であって、閉部分空間の列 $(E_m)_{m \in \mathbb{N}}$（空を許す）により $X = \bigcup_{m \in \mathbb{N}} E_m$ かつ各 $(E_m, \tau_{E_m})$ が WAP・逐次・Fréchet–Urysohn・$k$-空間・第一可算のいずれかであるもの（とくに $X \in \{\mathbb{R}, B, W_I, Z_{\mathrm{adj}}, Y_0\}$ を含む）。
仮定: ['$(Z, \\tau_Z)$ は主張文 1〜6 のいずれかの Type 0 空間。', '$(Y, \\tau_Y)$ は Type 0 の任意の位相空間、$f : Z \\to Y$ は任意の閉連続全射。', '`Classical.choice`（および `[L-0566]`(2) 経由の `[L-0436]`(2)・`[L-0397]` 依存）。']

## L-0377（非形式検証済み/未着手）
位相空間は `Type 0` のものとする。$\mu$-空間とは [L-0069] の定義（高々可算個のパラコンパクトな $F_\sigma$-距離化可能空間の積に位相埋め込みできる空間）による。次の命題を考える。
(T) 全ての $M_1$ 空間は $\mu$-空間である。
(T3) 全ての $M_3$ 空間は $\mu$-空間である。
(H84) $M_3$ かつ $\mu$ である空間は全て $M_1$ 空間である。
このとき次が成り立つ。
(1) $\mu$-空間の任意の部分空間は $\mu$-空間である。
(2) (T)⇔(T3)。
(3) (H84) を仮定すれば、(T) から「全ての $M_3$ 空間は $M_1$ 空間である」（`SPEC.md` §1 の肯定命題）が出る。
（(T)、(T3)、(H84) の真偽は主張しない。）
仮定: ['(1)(2) に仮定はない。', '(3) だけで (H84)「$M_3$ かつ $\\mu$ である空間は全て $M_1$ 空間である」を仮定する。(H84) は台帳の補題ではない。出典：[文献: Mizokami 1984, Topology Appl. 17][要確認]。原論文は未読（literature/requests/Q-0028.md の二次報告による）。']

## L-0380（非形式検証済み/未着手）
$\mathbb N=\{0,1,2,\dots\}$、$\mathbb P=\mathbb N^{\mathbb N}$、$X=C_k(\mathbb P,\mathbb R)$ とし、$K_b$、$T_b$、$z_s$、$W_b$、$\mathbb B$（非減少列の全体）は [L-0268] の定義による。$x\ne y$ なら $\rho(x,y):=2^{-\min\{i:x(i)\ne y(i)\}}$、$\rho(x,x):=0$ とし、$x\in\mathbb P$ に対し $g_x(y):=1-\tfrac12\rho(x,y)$ とおく。$D=\{d_0,d_1,\dots\}$ と $J=\{(n,b)\in\mathbb N\times\mathbb B:d_0,\dots,d_n\in K_b\}$ は [L-0269] の証明の番号づけと添字集合とし、$\mathcal U:=\{2^{-n}W_b:(n,b)\in J\}$ とする。$\sigma$-mosaical は [L-0378] の定義（mosaical な族の可算和。mosaical とは、$\sigma$-離散な閉被覆で、その各元の上で「点を含む元の全体」が一定になるものがあること）による。このとき次が成り立つ。
(1) $x\mapsto g_x$ は $\mathbb P$ から $X$ への連続写像である。
(2) 全ての $x\in\mathbb P$、$b\in\mathbb B$ で、$g_x\in W_b\iff x\notin K_b$。
(3) $\mathbb B'\subseteq\mathbb B$ で $\bigcup_{b\in\mathbb B'}K_b$ が $\mathbb P$ で痩せていないならば、$\{W_b:b\in\mathbb B'\}$ は $\sigma$-mosaical でない。
(4) $\{W_b:b\in\mathbb B\}$ は $\sigma$-mosaical でない。
(5) $\mathcal U$ は $\sigma$-mosaical でなく、空でない任意の $D'\subseteq X$ について $\{d+U:d\in D',\ U\in\mathcal U\}$ も $\sigma$-mosaical でない。
（$X$ が $\mu$-空間かどうかは主張しない。）
仮定: ['具体的な空間と族についての主張で、ほかの仮定はない。']

## L-0383（非形式検証済み/未着手）
$\sigma$-mosaical は [L-0378] の定義（mosaical な族の可算和）、$\mu$-空間は [L-0069] の定義による。次の (Ta) を仮定する。
(Ta) 全ての $M_3$ 空間 $X$ について、$X$ が $\mu$-空間であることと、$X$ が $\sigma$-mosaical な開基を持つことは同値である。
このとき次が成り立つ。
(1) $\Gamma$ を、可分（高々可算な稠密集合を持つ）な Hausdorff 位相群で、$M_3$ 空間であるものとし、$e$ を単位元とする。$\Gamma$ が $\mu$-空間であることと、$e$ の開近傍からなる $\sigma$-mosaical な族で $e$ の近傍基になるものが存在することは同値である。
(2) $C_k(\mathbb P,\mathbb R)$（$\mathbb P=\mathbb N^{\mathbb N}$、コンパクト開位相）が $\mu$-空間であることと、$\mathbf 0$ の開近傍からなる $\sigma$-mosaical な族で $\mathbf 0$ の近傍基になるものが存在することは同値である。
（どちらの条件が成り立つかは主張しない。）
仮定: ['(Ta)：$M_3$ 空間について、$\\mu$-空間 ⇔ $\\sigma$-mosaical な開基を持つ。台帳の補題ではない。出典：[文献: Tamano 1985, On characterizations of stratifiable μ-spaces, Math. Japon. 30, 743–752][要確認]。原論文は未読（literature/requests/Q-0028.md の二次報告による）。', '(1) では $\\Gamma$ は可分な Hausdorff 位相群で、$M_3$ 空間である。']

## L-0423（非形式検証済み/未着手）
位相空間は `Type 0` のものとする。(1) $X$ を $M_3$ 空間（`SPEC.md` §2.6、空を許す）とする。高々可算集合 $J$ と位相空間の族 $\{W_j\}_{j\in J}$ があり、各 $W_j$ は部分空間として距離化可能な閉集合の可算和（空集合を許す）で、$X$ は $\prod_{j\in J}W_j$ に位相埋め込みできるとする（パラコンパクト性も分離公理も $W_j$ に仮定しない）。このとき $X$ は $M_1$ 空間（`Proj.IsM1`）である。(2) [L-0069] の $\mu$-空間の定義の「$F_\sigma$-距離化可能」を「距離化可能な閉部分空間の可算和」と読むと、$M_3$ である $\mu$-空間は $M_1$ 空間で、$M_3$ である $\mu$-空間の任意の部分空間も $M_1$ 空間である。(3) 同じ読みの下で、命題 (T)「全ての $M_1$ 空間は $\mu$-空間である」を仮定すれば、全ての $M_3$ 空間は $M_1$ 空間である。（(T) の真偽は主張しない。）
仮定: ['X は M_3 空間', 'X は、距離化可能な閉部分空間の可算和である空間の高々可算積に埋め込める']

## L-0441（非形式検証済み/未着手）
位相空間は `Type 0` とする。添字付き族 $\{A_i\}_{i\in I}$ が CP とは、全ての $J\subseteq I$ で $\operatorname{cl}\bigcup_JA_i=\bigcup_J\operatorname{cl}A_i$ となること（集合族では任意の部分族で同じ等式）。空間 $Z$ が (E) を持つとは、$Z$ の全ての閉集合 $H$ が CP 外開基（開集合の CP 族で、全ての元が $H$ を含み、$H$ を含む任意の開集合がある元を含むもの）を持つことをいう。局所閉とは閉集合と開集合の共通部分のこと。$X$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、空を許す）とする。
$X=\bigcup_{k\in\mathbb N}S_k$ で、各 $S_k$ は $X$ の局所閉集合（空を許す）、部分空間として (E) を持つとする。このとき (i) $X$ の閉集合の任意の添字付き CP 族 $\{D_i\}_{i\in I}$ と開集合 $W_i\supseteq D_i$ に対し、正則閉集合の添字付き CP 族 $\{C_i\}_{i\in I}$ で $D_i\subseteq\operatorname{int}C_i$、$C_i\subseteq W_i$ となるものがある。(ii) $X$ は (E) を持つ。(iii) $X$ は $M_1$ 空間（`Proj.IsM1`）である。
さらに次が成り立つ。(iv) $X$ が高々可算個の局所閉な $M_1$ 部分空間で覆われるならば、$X$ は $M_1$ である。(v) $F\subseteq X$ が閉集合で、部分空間 $F$ と $X\setminus F$ がともに $M_1$ ならば、$X$ は $M_1$ である。(vi) $Y$ を $M_1$ 空間、$V\subseteq Y$ を開集合、$Z:=\operatorname{cl}_YV$ とする。部分空間 $Z\setminus V$ が $M_1$ ならば、部分空間 $Z$ は $M_1$ である。
仮定: ['(i)-(iii): X は M_3、X は可算個の局所閉部分空間 S_k の和、各 S_k は部分空間として (E) を持つ', '(iv): X は M_3、局所閉な M_1 部分空間の可算被覆を持つ', '(v): X は M_3、F は閉、F と X∖F は M_1', '(vi): Y は M_1、V は開、cl V ∖ V は M_1']

## L-0432（非形式検証済み/未着手）
位相空間は `Type 0` のものとする。位相空間 $X$ が **WAP** であるとは、$X$ の閉でない任意の部分集合 $A$ に対し、点 $p\in\operatorname{cl}A\setminus A$ と部分集合 $F\subseteq A$ で $\operatorname{cl}F=F\cup\{p\}$ となるものがあることをいう。性質 (P) は [L-0370] の定義（全ての開集合 $O$ と全ての $p\in\operatorname{cl}O\setminus O$ に対し、閉集合からなる閉包保存族 $\mathcal B$ で、$p$ の任意の開近傍 $U$ に $p\in B\subseteq U$ となる $B\in\mathcal B$ があり、全ての $B\in\mathcal B$ が $B=\operatorname{cl}(B\cap O)$ を満たすものが存在する）とする。このとき、WAP である全ての $M_3$ 空間 $X$（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）は、性質 (P) を持ち、かつ $M_1$ 空間（`Proj.IsM1`）である。
仮定: ['$X$ は `Type 0` の $M_3$ 空間', '$X$ は WAP（主張の文の定義）']

## L-0623（非形式検証済み/未着手）
ℕ := {0, 1, 2, …} とし、[L-0622] の空間 (X_nw, τ_{X_nw}) を用い、直積空間 Z_nw := ∏_{k ∈ ℕ} X_nw ∈ Type 0（すべての関数 z : ℕ → X_nw の集合に積位相 τ_{Z_nw} を備えた空間；第 k 射影を π_k : Z_nw → X_nw と書く）を定める。このとき次が成り立つ：
1. Z_nw は非可算であり、孤立点を持たない（有限・1 点・可算・離散のいずれでもない）。
2. Z_nw は M_0 空間（T_3 空間かつ各元が clopen な σ-閉包保存開基を持つ空間）であり、したがって Proj.IsM1(Z_nw) かつ Proj.IsM3(Z_nw)（[L-0002] より T_3）である。
3. （局所自己相似性）任意の非空開集合 U ∈ τ_{Z_nw} に対し、(i) C_Z ⊆ U であって Z_nw で閉かつ (Z_nw, τ_{Z_nw}) と位相同型な部分空間 C_Z、および (ii) C_X ⊆ U であって Z_nw で閉かつ (X_nw, τ_{X_nw}) と位相同型な部分空間 C_X が存在する。
4. Z_nw は Baire 空間（[L-0232] の定義：任意の可算個の稠密開集合列の共通部分が稠密）である。
仮定: ['X_nw は [L-0622] の可算無限 M_0 空間（Type 0）。', 'ZFC の従属選択公理（Classical.choice：ステップ 4 の再帰的シリンダー列構成）。', '[標準: Cantor の定理]（ステップ 1）。']

## L-0624（非形式検証済み/未着手）
ℕ := {0, 1, 2, …} とし、[L-0623] の空間 (Z_nw, τ_{Z_nw}) において、K ⊆ Z_nw を (a) ある非空開集合 U ∈ τ_{Z_nw} を含む部分集合（とくに K = Z_nw）、または (b) (Z_nw, τ_{Z_nw}) と位相同型な部分集合、のいずれかとする。このとき K の閉部分集合列 (F_n)_{n ∈ ℕ}（空集合を許す）であって、(i) K = ⋃_{n ∈ ℕ} F_n、かつ (ii) 各 n ∈ ℕ について部分空間 (F_n, τ_{F_n}) が [L-0559] のクラス ℰ（(e1) WAP［[L-0564] の定義］、(e2) 逐次、(e3) Fréchet–Urysohn、(e4) k-空間、(e5) 第一可算、(e6) 距離化可能、(e7) 可算コンパクトまたは擬コンパクト、のいずれか；n ごとに異なってよい）に属する、というものは存在しない。とくに、閉部分集合列 (F_n)_{n ∈ ℕ}（空集合を許す）で Z_nw = ⋃_{n ∈ ℕ} F_n かつ各 F_n が WAP・逐次・Fréchet–Urysohn・k-空間・第一可算のいずれかを満たすもの（σ-閉 WAP 条件および 5 条件の可算閉被覆条件）は存在しない。
仮定: ['Z_nw は [L-0623] の非可算 M_0・Baire 空間（Type 0）。', '[L-0559] は (1)（クラス ℰ の閉遺伝）のみを使用し、(3c)（Nagata–Smirnov / A. H. Stone 経由）は使用しない。', '[L-0623](4) 経由で Classical.choice（従属選択）を使用する。']

## L-0631（非形式検証済み/未着手）
位相空間は Type 0、ℕ := {0, 1, 2, …}、部分空間位相は τ_A := {G ∩ A : G ∈ τ_X} とする。ℚ には標準 Euclid 距離位相 τ_ℚ、𝒩_ℚ := {N ⊆ ℚ : int_ℚ(cl_ℚ(N)) = ∅}、X_nw := Y(ℚ, ℚ, 𝒩_ℚ)（[L-0622]）、Z_nw := ∏_{k ∈ ℕ} X_nw（積位相、第 k 射影 π_k : Z_nw → X_nw；[L-0623]）、M_iso := {z ∈ Z_nw : ∀ k ∈ ℕ, z(k) ∈ ℚ × {1}} とおく。N ⊆ Z_nw を部分空間（τ_N）、U ∈ τ_{Z_nw} を非空開集合であって U ⊆ cl_{Z_nw}(N) を満たすものとする。このとき次が成り立つ：(1) N は局所コンパクト Hausdorff 空間（[L-0558] の定義）ではない。(2) N が第一可算空間（とくに [L-0571] の定義による完備距離化可能空間）または Čech 完備空間（[L-0558] の定義）であるならば、N ∩ U ⊆ M_iso が成り立つ。
仮定: ['ZFC（Classical.choice を使用）。', '[L-0558] と [L-0571] は定義のみ使用し、Nagata–Smirnov の距離化定理に非依存。']

## L-0632（非形式検証済み/未着手）
位相空間は Type 0、ℕ := {0, 1, 2, …}、部分空間位相は τ_A := {G ∩ A : G ∈ τ_X} とする。X_nw := Y(ℚ, ℚ, 𝒩_ℚ)（[L-0622]）、Z_nw := ∏_{k ∈ ℕ} X_nw（第 k 射影 π_k : Z_nw → X_nw；[L-0623]）とおく。位相空間 (X, τ_X) が可算ネットを持つとは、高々可算な部分集合族 𝒩 ⊆ 𝒫(X) が存在して、任意の x ∈ X と任意の O ∈ τ_X（x ∈ O）に対し x ∈ A ⊆ O を満たす A ∈ 𝒩 が存在することをいう。このとき次が成り立つ：(1) (X, τ_X) が可算ネットを持つならば、(a) 任意の部分空間 S ⊆ X も可算ネットを持つ；(b) 任意の連続全射 g : X → Y の像 Y も可算ネットを持つ；(c) X の任意の開被覆は高々可算な部分被覆を持つ（Lindelöf 性）；(d) X で局所有限な任意の添字付き族 {M_α}_{α ∈ Γ} に対し {α ∈ Γ : M_α ≠ ∅} は高々可算である；(e) X の任意の離散部分空間 D ⊆ X は高々可算である。(2) Z_nw は可算ネットを持つ（したがって (1) の (a)〜(e) をすべて満たす）。(3) もし Z_nw が [L-0594] の表示 Z_nw = F ∪ M（条件 (i)+(ii)、S := Z_nw）を持つならば、Z_nw-閉集合列 (E_m)_{m ∈ ℕ}（空集合を許す、各 E_m は [L-0559] のクラス ℰ に属する）と部分空間列 (N_j)_{j ∈ ℕ}（空集合を許す、各 N_j は Čech 完備・局所コンパクト Hausdorff・完備距離化可能のいずれか）が存在して Z_nw = (⋃_{m ∈ ℕ} E_m) ∪ (⋃_{j ∈ ℕ} N_j) が成り立つ。
仮定: ['ZFC（Classical.choice を使用）。', '[L-0559] は定義と (1) のみ、[L-0571] は定義のみ使用し、Nagata–Smirnov の距離化定理に非依存。']

## L-0633（非形式検証済み/未着手）
位相空間は Type 0、ℕ := {0, 1, 2, …}、部分空間位相は τ_A := {G ∩ A : G ∈ τ_X} とし、X_nw := Y(ℚ, ℚ, 𝒩_ℚ)（[L-0622]）、Z_nw := ∏_{k ∈ ℕ} X_nw（第 k 射影 π_k : Z_nw → X_nw；[L-0623]）とおく。(1) 空間 (Z_nw, τ_{Z_nw}) は [L-0594] のいかなる表示 Z_nw = F ∪ M（条件 (i)+(ii)、S := Z_nw）も持たない。(2) より一般に、Proj.IsM3(Y) を満たす任意の位相空間 (Y, τ_Y) と部分空間 S ⊆ Y について、もし S が S-閉かつ (Z_nw, τ_{Z_nw}) と位相同型な部分空間 C ⊆ S を含むならば、S は [L-0594] のいかなる表示 S = F ∪ M（条件 (i)+(ii)）も持たない（とくに、S が S で局所有限な Čech 完備・局所コンパクト Hausdorff・完備距離化可能部分空間族で被覆されること、すなわち [L-0591](a) の条件も満たさない）。
仮定: ['ZFC（Classical.choice を使用）。', '[L-0559] は定義と (1) のみ、[L-0571] は定義と (1b) のみ使用し、Nagata–Smirnov の距離化定理に非依存。']

## L-0634（非形式検証済み/未着手）
位相空間は Type 0、ℕ := {0, 1, 2, …}、部分空間位相は τ_A := {G ∩ A : G ∈ τ_X} とする。(Z, τ_Z) を Type 0 の M_0 空間（空空間を許す）、(Y, τ_Y) を Type 0 の位相空間、f : Z → Y を閉連続全射とする。S_f := N_open(f) ∩ H'_f（[L-0579]・[L-0590]）、Z_S := f^{-1}(S_f)、f_S := f|_{Z_S} : (Z_S, τ_{Z_S}) → (S_f, τ_{S_f}) とおく。このとき次が成り立つ：(1)（f_S への還元と [L-0591](b) 回避の含意）Proj.IsM3(Y)、S_f は Y-閉かつ K_H(Y) ⊆ S_f、Proj.IsM3(S_f)、Z_S は Z-閉かつ M_0 空間（とくに Proj.IsM1(Z_S)）、f_S : Z_S → S_f は閉連続全射である。また Proj.IsM1(S_f) ⇒ Proj.IsM1(Y) ∧ K_H(Y) = ∅ が成り立ち、したがって K_H(Y) ≠ ∅ ならば、さらに一般に S_f が [L-0591](b) の被覆条件（Y で局所有限な Y-閉 M_1 集合族による被覆）を満たさないならば、Proj.IsM3(S_f) ∧ ¬Proj.IsM1(S_f)（すなわち [L-0281](1) より K_H(S_f) ≠ ∅）が成り立つ。(2)（新崩壊条件：飽和 σ-CP 開基）もし Z_S の閉包保存開集合族の列 {𝒟_r}_{r ∈ ℕ}（⋃_{r ∈ ℕ} 𝒟_r 自体が Z_S の開基である必要はない）が存在して、飽和像族 𝒪_r := {f_S(D) : D ∈ 𝒟_r, f_S^{-1}(f_S(D)) = D} の和 ⋃_{r ∈ ℕ} 𝒪_r が (S_f, τ_{S_f}) の開基をなすならば、Proj.IsM1(S_f)、したがって Proj.IsM1(Y) かつ K_H(Y) = ∅ である。(3)（可算閉片崩壊と可算ネット空間における [L-0591](b) の可算化）もし S_f = ⋃_{n ∈ ℕ} C_n（各 C_n は S_f-閉、空集合を許す）であって、各 n ∈ ℕ に対し Z_S-閉部分集合 K_n ⊆ Z_S で f_S(K_n) = C_n を満たし、制限写像 g_n := f_S|_{K_n} : K_n → C_n が次のいずれか (a) g_n が開写像（とくに、有限群 G が K_n に連続作用し g_n が G-軌道による商である場合を含む）、(b) [L-0566] の可算閉 5 条件被覆条件、(c) [L-0579](4) の N_open(g_n) ∩ H'_{g_n} が σ-離散または散在、(d) [L-0580](a) または (b)、(e) [L-0581] の clopen 分割縮約、を満たすならば、Proj.IsM1(S_f)、したがって Proj.IsM1(Y) かつ K_H(Y) = ∅ である。さらに Z が可算ネットを持つ（[L-0632] の定義；とくに [L-0632](2) より Z = Z_nw（[L-0623]））ならば、Y も可算ネットを持ち、Y における任意の Y-局所有限な Y-閉 M_1 集合族 ℱ の非空元の全体は高々可算である。
仮定: ['ZFC（Classical.choice を使用）。', '[L-0158] は (1) のみ、[L-0281] は (1) のみ、[L-0567] は (1) のみ、[L-0578] は (2) のみ使用。']

## L-0653（非形式検証済み/未着手）
位相空間は Type 0 とする。ω^ω := ℕ^ℕ（ℕ = {0, 1, 2, …}）とし、α ≤ β は「全ての j ∈ ℕ で α(j) ≤ β(j)」を意味する。空間 Z の点 f で条件 (★) が成り立つとは、f の近傍（f を含む開集合を含む集合）からなる族 (N_α)_{α ∈ ω^ω} で、α ≤ β ならば N_β ⊆ N_α であり、f の任意の近傍がある N_α を含むものがあることをいう。可算ネットワークとは、部分集合の高々可算な族 ℳ で、任意の開集合 O と x ∈ O に対し x ∈ M ⊆ O となる M ∈ ℳ があるものをいう。
(1) Z を、T_1 かつ正則で可算ネットワークを持つ空間とする。A ⊆ Z は閉でなく、q ∈ cl(A) ∖ A と F ⊆ A で cl(F) = F ∪ {q} となる組 (q, F) が存在しないとする。このとき、cl(A) ∖ A の全ての点で (★) は成り立たない。
(2) [L-0622] の空間 X_nw（台集合は (ℚ × {0}) ∪ (ℚ × {1})）では、全ての x ∈ ℚ について、点 (x, 0) で (★) は成り立たない。
(3) [L-0531] の空間 Y_0（台集合は (ℝ × {0}) ∪ (ℚ × {1})）では、全ての x ∈ ℝ について、点 (x, 0) で (★) は成り立たない。
仮定: ['(1)：Z は T_1 かつ正則で可算ネットワークを持つ。A は閉でなく、主張の文の組 (q, F) を持たない', '(2)(3)：なし（[L-0622]、[L-0531] の空間の定義のみ）']

## L-0655（非形式検証済み/未着手）
位相空間は Type 0 とする。ℕ := {0, 1, 2, …}、ω^ω := ℕ^ℕ（座標ごとの順序 α ≤ β ⇔ ∀ j ∈ ℕ, α(j) ≤ β(j)）とし、集合 Λ に対し Fin(Λ) を Λ の有限部分集合全体の集合（∅ を含む）に包含関係 ⊆ を入れた半順序集合とする。写像 φ : (P, ≤_P) → (Q, ≤_Q) が単調であるとは α ≤_P β ⇒ φ(α) ≤_Q φ(β)、共終であるとは任意の q ∈ Q に対しある α ∈ P で q ≤_Q φ(α) となることをいう。位相空間 Y の点 p が P-近傍基を持つとは、p の近傍（p を含む開集合を含む集合）からなる族 (N_α)_{α ∈ P} が存在して (i) α ≤ β ⇒ N_β ⊆ N_α、(ii) p の任意の開近傍（同値に任意の近傍）はある N_α を含む、を満たすことをいう（P = ω^ω のとき条件 (★) と呼ぶ）。𝔖 を clopen 集合からなる開基を持つ距離空間（Type 0）への連続単射が存在する M_3 空間（SPEC.md §2.6 / Proj.IsM3）の全体とする。位相空間 Y の可算ネットワークとは、Y の部分集合の高々可算な族 ℳ であって、任意の開集合 O ⊆ Y と x ∈ O に対し x ∈ M ⊆ O となる M ∈ ℳ が存在するものをいう。空間 Y が WAP であるとは、Y の閉でない任意の部分集合 A' に対し q ∈ cl_Y(A') ∖ A' と F ⊆ A' で cl_Y(F) = F ∪ {q} となる組 (q, F) が存在することをいう。
(1) (P, ≤) を半順序集合（Type 0）とし、非可算部分集合 S ⊆ P であって、S の任意の可算無限部分集合 S' が P において上に有界でない（β ∈ P で ∀ s ∈ S', s ≤ β となるものが存在しない）ものが存在するとする。このとき、単調かつ共終な写像 φ : ω^ω → P は存在しない。とくに、任意の非可算集合 Λ（Type 0）に対し、単調かつ共終な写像 φ : ω^ω → (Fin(Λ), ⊆) は存在しない。
(2) 𝔠 := 𝒫(ℕ) ∈ Type 0 とし、X_nw := Y(ℚ, ℚ, 𝒩_ℚ) を [L-0622] の可算無限 M_1 空間、A := ℚ × {1} ⊆ X_nw とおく。このとき次が全て成り立つ。
  (a) X_nw は Type 0 の可算無限・非離散な M_1 空間（かつ M_3・T_3）であり、可算ネットワークを持ち、部分集合列 (U_i)_{i ∈ ℕ}（各 U_i ⊆ X_nw）であって X_nw の相異なる任意の 2 点の順序対 (x, y) に対しある i ∈ ℕ で x ∈ int_{X_nw}(U_i) かつ y ∈ int_{X_nw}(X_nw ∖ U_i) となるものが存在し、さらに X_nw ∈ 𝔖 である。
  (b) X_nw の全ての点 p は Fin(𝔠)-近傍基を持つ（なお、任意の位相空間において条件 (★) を満たす点 p は Fin(𝔠)-近傍基を持つが、(1) より単調共終写像 ω^ω → (Fin(𝔠), ⊆) は存在しない）。
  (c) A は X_nw で閉でなく（cl_{X_nw}(A) ∖ A = ℚ × {0} ≠ ∅）、全ての p ∈ ℚ × {0} で条件 (★) は成り立たず、さらに q ∈ cl_{X_nw}(A) ∖ A かつ F ⊆ A で cl_{X_nw}(F) = F ∪ {q} を満たす組 (q, F) は存在しない（とくに X_nw は WAP でない）。
仮定: ['(1)：(P, ≤) は Type 0 の半順序集合、S ⊆ P は非可算で任意の可算無限部分集合が上に非有界（後半では Λ が Type 0 の非可算集合）', '(2)：なし（[L-0622] の空間 X_nw の定義のみ）', 'ZFC の選択公理（Classical.choice、可算選択・従属選択）および Cantor の定理（𝒫(ℕ) の非可算性）']

## L-0062（非形式検証済み/未着手）
$(X, \tau_X)$ を非空位相空間、$(M, d)$ を距離空間とし、$C(X, M)$ を連続写像全体とする。$X$ の非空コンパクト部分集合族を $\mathcal{K}^*(X)$、すべてのコンパクト部分集合族を $\mathcal{K}(X)$ とするとき次が成り立つ：(1) $M(K, U) := \{f \in C(X, M) : f(K) \subseteq U\}$（$K \in \mathcal{K}(X)$、$U \subseteq M$ 開）を準開基とするコンパクト開位相 $\tau_{\mathrm{co}}(X, M)$ は、各 $f \in C(X, M)$ の基本開近傍系を $\{B_M(f; K, \varepsilon) : K \in \mathcal{K}^*(X),\ \varepsilon > 0\}$（ただし $B_M(f; K, \varepsilon) := \{g \in C(X, M) : \forall x \in K,\ d(f(x), g(x)) < \varepsilon\}$）とする位相 $\tau_{\mathrm{uc}}(X, M)$ と一致する（また $K \in \mathcal{K}^*(X)$ 上の連続関数 $x \mapsto d(f(x), g(x))$ は最大値をとるため $\forall x \in K,\ d(f(x), g(x)) < \varepsilon$ は $\sup_{x \in K} d(f(x), g(x)) < \varepsilon$ と同値である）；(2) 任意の部分空間 $A \subseteq M$ に対し、$C_k(X, A)$ のコンパクト開位相 $\tau_{\mathrm{co}}(X, A)$ は $C_k(X, M)$ からの部分空間位相と一致し、さらに $A$ が $M$ の閉集合ならば $C(X, A)$ は $C_k(X, M)$ の閉部分集合である。
仮定: ['$(X, \\tau_X)$ は非空位相空間であり、$(M, d)$ は距離空間である。']

## L-0071（非形式検証済み/未着手）
$\mathbb{N} := \{0, 1, 2, \dots\}$、$\mathbb{N}_{\ge 1} := \{1, 2, 3, \dots\}$、$\mathbb{P} := \mathbb{N}^{\mathbb{N}}$（離散位相を持つ $\mathbb{N}$ の可算積位相空間）、$Y := C_k(\mathbb{P}, \{0, 1\})$（離散 $\{0, 1\}$ 上のコンパクト開位相）とし、位相空間が $M_0$ 空間であるとは clopen（開かつ閉）集合からなる $\sigma$-閉包保存開基を持つ $T_3$ 空間であることとする。このとき：\n1. **(可算 clopen 開基を持つ $T_1$ 空間上の写像空間)** $M$ を可算な clopen 開基（空および有限個の場合を含む）を持つ任意の $T_1$ 位相空間とするとき、$C_k(\mathbb{P}, M)$（コンパクト開位相）は $M_0$ 空間であり、したがって `Proj.IsM1(C_k(\mathbb{P}, M))` かつ `Proj.IsM3(C_k(\mathbb{P}, M))` である。\n2. **($F_S = C_k(\mathbb{P}, S)$)** $S := \{0\} \cup \{1/m : m \in \mathbb{N}_{\ge 1}\} \subseteq \mathbb{R}$（$\mathbb{R}$ からの部分空間位相）に対して、$F_S := C_k(\mathbb{P}, S)$ は $C_k(\mathbb{P}, \{0, 1\}^{\mathbb{N}_{\ge 1}}) \cong Y^{\mathbb{N}_{\ge 1}}$ の閉部分空間と同相であり、特に $M_0$ 空間、したがって `Proj.IsM1(F_S)` かつ `Proj.IsM3(F_S)` である。
仮定: ['$\\mathbb{P} = \\mathbb{N}^{\\mathbb{N}}$ は離散空間 $\\mathbb{N}$ の可算積位相空間、$\\{0, 1\\}$ は離散位相を備える。', '(1) では $M$ は可算 clopen 開基を持つ $T_1$ 空間であり、(2) では $S = \\{0\\} \\cup \\{1/m : m \\in \\mathbb{N}_{\\ge 1}\\}$ は $\\mathbb{R}$ の部分空間位相を備える。']

## L-0463（非形式検証済み/未着手）
$\mathbb{N} := \{0, 1, 2, \dots\}$、$\mathbb{P} := \mathbb{N}^{\mathbb{N}}$（離散 $\mathbb{N}$ の可算直積位相）、$Z := C_k(\mathbb{P}, \mathbb{R})$（コンパクト開位相、`[L-0047]`(2)）とする。(1)（コンパクトな受け皿を持つ関係制約の $\mathbf{0}$-CP 性）$K \subseteq \mathbb{P}$ を空でない任意のコンパクト集合、$R \subseteq \mathbb{P} \times K$ を任意の関係（非可算・非連続・非レトラクション可）とし、$F_R := \{f \in Z : \forall (x, y) \in R,\ |f(x)| \ge |f(y)|\}$（$Z$ の部分空間位相）とおく。このとき $F_R$ は $Z$ の閉部分空間で `Proj.IsM3(F_R)`、$\mathbf{0} \in F_R$ であり、$\mathbf{0}$ は $M = \mathbb{R}$、$F = F_R$、$n_0 = 0$、$G_n := \{f \in Z : \forall k \in K,\ |f(k)| < \lambda_n/2\}$、$G'_n := \{f \in Z : \forall k \in K,\ |f(k)| \le \lambda_n/2\}$（$\lambda_n$ は $2^{-n}$ 閾値列の初項）として `[L-0340]` の $(R^G_{\mathbf{0}})$ を満たす。したがって $\mathbf{0} \in C_{\mathrm{CP}}(F_R) \subseteq A_H(F_R) \subseteq \Pi(F_R)$ であり、とくに $A_H(F_R) \neq \emptyset$ かつ $\Pi(F_R) \neq \emptyset$。(2)（ゼロ次元値域の除外）$M \subseteq \mathbb{R}$（部分空間位相）が可算な clopen 開基を持つ（例：$\{0, 1\}, \mathbb{Z}, \mathbb{Q}, \{0\} \cup \{1/m : m \ge 1\}$）とき、$C_k(\mathbb{P}, M)$（`[L-0062]`(2) により $Z$ の部分空間位相と一致）の任意の部分空間 $C \subseteq C_k(\mathbb{P}, M)$ は $M_0$ 空間（clopen $\sigma$-CP 開基を持つ $T_3$ 空間）であり、とくに `Proj.IsM1(C)` および `Proj.IsM3(C)` である（したがって $A_H(C) = C_{\mathrm{CP}}(C) = \Pi(C) = C$）。
仮定: ['(1)：$K \\subseteq \\mathbb{P} = \\mathbb{N}^{\\mathbb{N}}$ は空でないコンパクト集合、$R \\subseteq \\mathbb{P} \\times K$ は任意の関係', '(2)：$M \\subseteq \\mathbb{R}$（部分空間位相）は可算な clopen 開基を持つ、$C \\subseteq C_k(\\mathbb{P}, M)$ は任意の部分空間']

## L-0128（非形式検証済み/未着手）
$(B, \tau_B)$ を `[L-0015]` で定義された蝶ネクタイ空間（$B = \mathbb{R}^2$、$v \neq 0$ の点 $(u, v)$ は孤立、$(x, 0)$ の基本近傍は $T(x, r) := \{(x, 0)\} \cup \{(u, v) \in \mathbb{R}^2 : |u - x| < r,\ |v| < r|u - x|\}$ ($r > 0$)）とし、$\mathcal{K}(B) := \{K \subseteq B : K \text{ は空でないコンパクト集合}\}$ に Vietoris 位相 $\tau_V$（基本開集合 $\langle U_1, \dots, U_r \rangle := \{K \in \mathcal{K}(B) : K \subseteq \bigcup_{j=1}^r U_j \land \forall j,\ K \cap U_j \neq \emptyset\}$、$r \in \mathbb{N}_{\ge 1}$、$U_j \in \tau_B$）を入れる。また $K_0 := [0, 1] \times \{0\} \subseteq B$ とおく。このとき次が成り立つ：(1) $(\mathcal{K}(B), \tau_V)$ は有効な $T_3$ 空間であり、$K_0 \in \mathcal{K}(B)$ である（さらに $K_0$ において第一可算でない）；(2) $K_0$ は $(\mathcal{K}(B), \tau_V)$ において $\sigma$-閉包保存（$\sigma$-CP）開近傍基を持たない。したがって $\neg\,\mathrm{Proj.IsM1}(\mathcal{K}(B))$ である；(3) $(\mathcal{K}(B), \tau_V)$ は $\sigma$-クッション対開基（`[L-0012]`(b)）を持たない。したがって $\neg\,\mathrm{Proj.IsM3}(\mathcal{K}(B))$ である。
仮定: ['$(B, \\tau_B)$ は `[L-0015]` の蝶ネクタイ空間であり、$\\mathcal{K}(B)$ は Vietoris 位相 $\\tau_V$ を備える。']

## L-0136（非形式検証済み/未着手）
`(X, τ)` を任意の位相空間とし、`Fin(X) := {F ⊆ X : F は空でない有限集合}` 上に、各 `r ∈ ℕ_{≥ 1}` と開集合 `U₁, ..., U_r ∈ τ` に対する `⟨U₁, ..., U_r⟩ := {F ∈ Fin(X) : F ⊆ ⋃_{j=1}^r U_j ∧ ∀ j ∈ {1, ..., r}, F ∩ U_j ≠ ∅}` を基本開集合とする Vietoris 位相 `τ_V` を入れる（`X = ∅` のとき `Fin(∅) = ∅, τ_V = {∅}`）。このとき次が成り立つ：
1. `(X, τ)` が `T₃` 空間（`T₁` かつ正則）ならば、`(Fin(X), τ_V)` も `T₃` 空間である。また空でない任意の開集合 `U₁, ..., U_r ∈ τ ∖ {∅}` に対し `cl_{Fin(X)}(⟨U₁, ..., U_r⟩) = ⟨cl_X(U₁), ..., cl_X(U_r)⟩`（ただし一般の部分集合 `A₁, ..., A_r ⊆ X` に対しても `⟨A₁, ..., A_r⟩` は同じ式で定義する）；
2. `(X, τ)` が `M₁` 空間（`Proj.IsM1(X)`）ならば、`(Fin(X), τ_V)` も `M₁` 空間（`Proj.IsM1(Fin(X))`、とくに `[L-0006]` より `Proj.IsM3(Fin(X))`）である；
3. `(X, τ)` が `M₃` 空間（`Proj.IsM3(X)`）ならば、`(Fin(X), τ_V)` も `M₃` 空間（`Proj.IsM3(Fin(X))`）である。
仮定: ['`(X, τ)` は位相空間であり、`Fin(X)` は Vietoris 位相 `τ_V` を備える（(1) で `T₃`、(2) で `M₁`、(3) で `M₃` を仮定する）。']

## L-0241（非形式検証済み/未着手）
$\mathbb{N} := \{0, 1, 2, \dots\}$、$\mathbb{N}_{\ge 1} := \{1, 2, \dots\}$、$\mathbb{P} := \mathbb{N}^{\mathbb{N}}$（超距離 $d$ は `[L-0223]`(1)、円筒 $[s] := \{x \in \mathbb{P} : \forall i < |s|,\ x(i) = s(i)\}$、箱 $K_b := \prod_i \{0, \dots, b(i)\}$、$\mathcal{K}(\mathbb{P})$ はコンパクト部分集合族、$\mathcal{K}^*(\mathbb{P}) := \mathcal{K}(\mathbb{P}) \setminus \{\emptyset\}$）、$X := C_k(\mathbb{P}, \mathbb{R})$（`[L-0047]`）、$B(f; K, \varepsilon) := \{g \in C(\mathbb{P}, \mathbb{R}) : \forall x \in K,\ |g(x) - f(x)| < \varepsilon\}$、$\mathbf{0}$ は恒等的に $0$、$\mathbf{1}_{\mathbb{P}}$ は恒等的に $1$ とする。拡大実数 $(0, \infty] := (0, \infty) \cup \{+\infty\}$ に通常の順序を入れ、$-(+\infty) := -\infty$ と定める。任意の部分集合 $L \subseteq \mathbb{P}$、$c \in \mathbb{R}$、関数対 $\psi^+, \psi^- : L \to (0, \infty]$ に対し $$W_{\mathrm{pt}}(c, L, \psi^+, \psi^-) := c\mathbf{1}_{\mathbb{P}} + \{h \in C(\mathbb{P}, \mathbb{R}) : \forall y \in L,\ -\psi^-(y) < h(y) < \psi^+(y)\}$$ とおき、$\mathcal{F}_{\mathrm{pt}} \subseteq \tau_X$ をこの形の表示を持つ $X$ の開集合全体の族とする（全元が $c\mathbf{1}_{\mathbb{P}}$ を含み非空）。このとき、$\mathcal{W} = \bigcup_{j \in \mathbb{N}} \mathcal{W}_j \subseteq \mathcal{F}_{\mathrm{pt}}$ が $\sigma$-CP 開族であって $\forall O \in \tau_X,\ (\mathbf{0} \in O \implies \exists W \in \mathcal{W},\ W \subseteq O)$ を満たすような族 $\mathcal{W}$ は ZFC で存在しない。
**系**：
1. $\mathcal{F}_{\mathrm{pt}}$ の部分族として、$\mathbf{0}$ の $\sigma$-CP（とくに単一 CP）開近傍基も、`[L-0201]`(2) の意味で $\mathbf{0} \in A_H(X)$ を証言する単一 CP 非空開族も存在しない。
2. とくに一般コンパクト開球 $\{B(c\mathbf{1}_{\mathbb{P}}; L, r) : c \in \mathbb{R},\ L \in \mathcal{K}^*(\mathbb{P}),\ r > 0\}$、重み付き上限ノルム開球 $\{g \in X : \forall y \in L,\ w(y)|g(y) - c| < r\}$、および非対称区間開集合 $\{g \in X : \forall y \in L,\ a(y) < g(y) < b(y)\}$（ある $c \in \mathbb{R}$ で全 $y \in L$ につき $a(y) < c < b(y)$）のいずれの開集合族の中にも $\mathbf{0}$ 細分 $\sigma$-CP 族は存在しない。
3. 固定 $r > 0$ と任意の $\le^*$-共終族 $\mathcal{D} \subseteq \mathbb{N}^{\mathbb{N}}$（$\forall b \in \mathbb{N}^{\mathbb{N}},\ \exists d \in \mathcal{D},\ \exists N \in \mathbb{N},\ \forall i \ge N,\ b(i) \le d(i)$；$b \le^* d$ と記す）に対し、$\mathcal{B}_{\mathcal{D}, r} := \{B(\mathbf{0}; K_d, r) : d \in \mathcal{D}\}$ は $X$ で単一 CP 族ではない。
仮定: ['$\\mathbb{P} = \\mathbb{N}^{\\mathbb{N}}$（`[L-0039]`, `[L-0223]`）、$X = C_k(\\mathbb{P}, \\mathbb{R})$（`[L-0047]`）とする。']

## X-0021
{"id": "X-0021", "round": "R04", "statement": "空間 $F_S = C_k(\\mathbb{P}, S)$（$S = \\{0\\} \\cup \\{1/m : m \\in \\mathbb{N}_{\\ge 1}\\}$）、可算 clopen 開基を持つ $T_1$ 空間 $M$ に対する $C_k(\\mathbb{P}, M)$、または $M_0$ 空間（clopen 集合からなる $\\sigma$-閉包保存開基を持つ $T_3$ 空間）の可算積の任意の閉部分空間の中に、$\\neg \\mathrm{Proj.IsM1}$ を満たす反例（すなわち $M_3 \\land \\neg M_1$ 空間）が存在する。", "counterexample": "反例は存在しない（これらの空間はいずれも $M_0$ 空間であり、したがって $\\mathrm{Proj.IsM1}$ を満たす）。", "how_verified": "R04-P4/D-L1〜D-L8 および `[L-0044]` により、$M_0$ 空間の任意部分空間への遺伝性（`D-L1`）、可算積の安定性（`D-L2`, `D-L3`）、$S \\hookrightarrow \\{0, 1\\}^{\\mathbb{N}_{\\ge 1}}$ の閉埋め込みおよび可算 clopen 基 $T_1$ 空間 $M$ の埋め込み（`D-L6`）、ならびに $C_k(\\mathbb{P}, \\{0, 1\\}^{\\mathbb{N}_{\\ge 1}}) \\cong C_k(\\mathbb{P}, \\{0, 1\\})^{\\mathbb{N}_{\\ge 1}}$（`D-L4`, `D-L5`）から、$F_S$、$C_k(\\mathbb{P}, M)$、および $M_0$ 空間の可算積の任意の部分空間がすべて $M_0 \\subseteq \\mathrm{Proj.IsM1}$ であることが証明され、`verdicts/P4.json` で確認された。", "source": "R04-P4/D-L1, D-L3, D-L7, D-L8"}

## X-0022
{"id": "X-0022", "round": "R04", "statement": "関数空間 $C_{\\mathcal{I}_{\\mathrm{ctbl}}}(2^\\omega, \\{0, 1\\})$ またはその可算積 $C_{\\mathcal{I}_{\\mathrm{ctbl}}}(2^\\omega, 2^\\omega)$ は $\\neg \\mathrm{Proj.IsM1}$ を満たす（または $\\mu$-空間でない）反例候補である。", "counterexample": "反例は存在しない（両空間とも $M_0$ 空間すなわち $\\mathrm{Proj.IsM1} \\land \\mathrm{Proj.IsM3}$ かつ $\\mu$-空間である）。", "how_verified": "R04-P3/D-L1〜D-L4 により、$\\Gamma(K) := K \\cup \\{s^\\frown 0^\\omega : [s] \\cap K \\neq \\emptyset\\}$ を用いた基本近傍族 $\\mathcal{U}_\\emptyset := \\{N(\\emptyset; \\Gamma(K)) : K \\in \\mathcal{I}_{\\mathrm{ctbl}}(2^\\omega)\\}$ が閉包保存（CP）であり、可算な clopen 集合族 $\\mathrm{CO}(2^\\omega)$ にわたる対称差同相 $T_A$ による平行移動が $C_{\\mathcal{I}_{\\mathrm{ctbl}}}(2^\\omega, \\{0, 1\\})$ の $\\sigma$-CP clopen 開基を与えること（よって $M_0 \\subseteq \\mathrm{Proj.IsM1}$ かつ可算 $T_3$ よりパラコンパクト $F_\\sigma$-距離化可能・$\\mu$-空間）、さらに可算積閉性により $C_{\\mathcal{I}_{\\mathrm{ctbl}}}(2^\\omega, 2^\\omega)$ も $M_0 \\subseteq \\mathrm{Proj.IsM1}$ かつ $\\mu$-空間であることが証明され、`verdicts/P3.json` および `verdicts/cross.json` で確認された。", "source": "R04-P3/D-L3, D-L4"}

## X-0245
{"id": "X-0245", "round": "R52", "source": "R52-P3/D-L5", "statement": "（個別の例）非可算 M_0 かつ Baire な空間 Z_nw からの非開閉・非 CP・非 1 点消滅・非 clopen 縮約な閉連続全射 f : Z_nw → Y が、[L-0566]・[L-0579](4)・[L-0580](a)(b)・[L-0581]・[L-0591](a) の全除外条件を回避するならば、K_H(Y) ≠ ∅（主定理の反例）となる。", "counterexample": "互いに素な疎閉コピー K_0 := {z ∈ Z_nw : z(0) = (0, 1) ∧ z(1) = (0, 0)} と K_1 := {z ∈ Z_nw : z(0) = (1, 1) ∧ z(1) = (0, 0)} を対合 σ（第 0 座標の (0, 1) と (1, 1) を交換）で貼り合わせた商写像 f : Z_nw → Y := Z_nw / ~。f は 6 除外条件をすべて回避し S_f = E_f = H_f = H'_f = N_open(f) = f(K_0) ≅ Z_nw となるが、単元閉族 {S_f} に [L-0591](b) を適用して Proj.IsM1(Y) かつ K_H(Y) = ∅ に戻る（なお S_f ≅ Z_nw が [L-0594] を回避するかは未検証）。", "how_verified": "R52-P3/D-L5（草稿判定 合格・confidence 0.91）で完全証明（[L-0006] 未使用削除・[L-0530](0) 使用明記・f|_{f^{-1}(W)} の閉性 1 行確認・Γ : Type 0 の指摘を把握済み）。個別の例"}

## X-0247
{"id": "X-0247", "round": "R53", "source": "R53-P3/D-L3", "statement": "決定的（方向全体を閉じる）：Z_nw := X_nw^ℕ（[L-0623]）自身、または Z_nw と位相同型な S-閉部分空間を含む任意の M_3 空間 S（とくに X-0245 の S_f ≅ Z_nw）が、[L-0594] の表示 S = F ∪ M（条件 (i)+(ii)）または [L-0591](a) の局所有限 3 クラス被覆条件を持つという方向。", "counterexample": "Z_nw = (⋃_{m ∈ ℕ} E_m) ∪ (⋃_{j ∈ ℕ} N_j)（各 E_m は閉クラス ℰ、各 N_j は Čech 完備・局所コンパクト Hausdorff・完備距離化可能）と仮定すると、偶数段で [L-0623](3)(ii)・[L-0622](4)・[L-0559](1) により E_m を回避し、奇数段で L-0631（M_iso 包含）と新座標固定 (0, 0) により N_j を回避する入れ子閉シリンダー列 C_t から a^* ∈ ⋂_t C_t ∖ ((⋃_m E_m) ∪ (⋃_j N_j)) が得られる。", "how_verified": "R53-P3/D-L1〜D-L3（R53/verdicts/P3.json 合格、確信度 0.95；L-0631〜L-0633 として抽出）により ZFC で完全否定された。"}

## X-0248
{"id": "X-0248", "round": "R53", "source": "R53-P3/D-L4, D-L5, D-L6", "statement": "個別の例：Z_nw 上の可算無限個の互いに素な疎閉コピー対 (K_{n, 0}, K_{n, 1})（K_{n, i} := {z ∈ Z_nw : (∀ k < m_n, z(k) = p^{(n)}(k)) ∧ z(m_n) = (i, 1) ∧ z(m_n + 1) = (n, 0)}）を稠密対合交換する閉連続全射商 f : Z_nw → Y（S_f = Y かつ [L-0566], [L-0579](4), [L-0580](a)(b), [L-0581], [L-0591](a), [L-0594] の 7 壁を同時回避）が ¬Proj.IsM1(Y) の反例であるという主張。", "counterexample": "ℚ の局所有限開基層 ℬ_r による C 型層と S 型単元層（{(0, 1), (1, 1)} 等）からなる有限積 CP 開族 𝒟(M, 𝐫) の飽和像族 𝒪(M, 𝐫) の可算和 ⋃ 𝒪(M, 𝐫) が Y の σ-CP 開基をなし、Proj.IsM1(Y) ∧ K_H(Y) = ∅ となる。", "how_verified": "R53-P3/D-L4〜D-L6（R53/verdicts/P3.json 合格、確信度 0.93〜0.96；離散ラベル (n, 0) に依存した崩壊機構）。"}

## X-0254
{"id": "X-0254", "round": "R55", "source": "R55-P3（補題外：行き詰まった箇所 2・探索の記録 2）", "statement": "決定的（方向全体を閉じる）：「第一類空間（とくに距離化可能な M_3 空間）E の閉部分空間 F も第一類空間である」（とくに P3 補題外にあった「A_H(E) = ∅ かつ [L-0236](1) より E が第一類空間ならば、K_H(Z_B) ⊆ E × {0} の閉包 K_cl(Z_B) も第一類空間にとどまり [R55-P3/D-L2](b) の反例判定条件を発動できない」）という主張は偽である。", "counterexample": "E := [0, 1] × ℚ（通常 Euclid 位相の積空間；距離化可能ゆえ M_3 空間）および F := [0, 1] × {0} ⊆ E（E の閉部分集合）。E = ⋃_{q ∈ ℚ} ([0, 1] × {q}) は疎閉集合の可算和であるため第一類空間である（各 [0, 1] × {q} は閉で、ℚ に孤立点がないため任意非空開集合 (a, b) × (c, d) が q' ≠ q の点を含み内部空）が、閉部分空間 F は [0, 1] と同相な非空コンパクト Hausdorff 空間ゆえ Baire 空間（非第一類空間）である。", "how_verified": "P3 検証 rounds/R55/verdicts/P3.json issue 1 および横断検証 rounds/R55/verdicts/cross.json で確認。また P2/D-L3(2)・D-L4(1) が示す第一類 M_3 空間 C_cw^{sub} の任意の非空開集合内への Baire 空間 Z_1 の閉コピー埋め込みとも同種の現象である。第一類空間性は開部分空間には遺伝するが閉部分空間には一般には遺伝しない（P3 補題 D-L1〜D-L3 の主張・証明には影響しない）。種別：決定的（方向全体を閉じる）"}

## X-0212
{"id": "X-0212", "round": "R47", "source": "R47-P2", "statement": "決定的（方向全体を閉じる）：Type 0 の第一可算 T_3 空間 (X_1, τ_{X_1}), (X_2, τ_{X_2}) と (J1), (J2), (J3)（∅ ∈ 𝒥_i・有限和閉・単元所属）を満たす族 𝒥_1, 𝒥_2 からなる Y_1 × Y_2 := Y(X_1, D_1, 𝒥_1) × Y(X_2, D_2, 𝒥_2)（とくに Y_0 × Y_0, Y_0 × ℝ, Y_0 × B；Y_0 := Y(ℝ, ℚ, 𝒩_ℚ)、B は蝶ネクタイ空間）の任意の部分空間 F（全空間・閉部分空間・開集合 V ⊆ Iso(W) の正則閉包 cl_W(V) をすべて含む）で K_H(F) ≠ ∅（または C_CP(F) ≠ F）となる反例は存在しない。", "counterexample": "非存在定理：任意の第一可算 T_3 空間 X_1, X_2、(J1), (J2), (J3) 族 𝒥_1, 𝒥_2、および任意部分集合 F ⊆ Y_1 × Y_2 に対して C_CP(F) = F が成り立つ（[L-0562]）。とくに各 X_2 ∈ {Y_0, ℝ, B} と任意部分集合 F ⊆ Y_0 × X_2 に対して Proj.IsM3(F) ∧ C_CP(F) = F ∧ Proj.IsM1(F) ∧ K_H(F) = ∅ ∧ A_H(F) = F（[L-0563]）となり、標的主張 (E_RC)・(E_CL) はともに偽である。", "how_verified": "R47-P2 の D-L1, D-L2, D-L3, D-L4（[L-0560], [L-0561], [L-0562], [L-0563]）で完全証明され、P2.json（verdict: 合格, confidence: 0.94）において非閉・非積部分空間・混在座標・端点ケースの反例攻撃を通過した。決定的（方向全体を閉じる）"}

## X-0213
{"id": "X-0213", "round": "R47", "source": "R47-P2", "statement": "決定的（方向全体を閉じる）：Y_0 := Y(ℝ, ℚ, 𝒩_ℚ) に [L-0174] の M_0 性仮定（clopen 開基）を適用することはできない（Y_0 は M_0 空間ではない）。", "counterexample": "部分空間 ℝ × {0} ⊆ Y_0 は連結空間 ℝ と同相であるため、Y_0 の任意の clopen 集合 C は C ∩ (ℝ × {0}) ∈ {∅, ℝ × {0}} を満たす。よって開集合 W((-1, 1), ∅) ∈ τ_{Y_0} の内部に収まる (0, 0) の clopen 近傍は存在しない。", "how_verified": "R47-P2「目標（明示形）と SPEC との関係」および P2.json issue 5 で確認済み。決定的（方向全体を閉じる）"}

## X-0217
{"id": "X-0217", "round": "R47", "source": "R47-P3", "statement": "決定的（方向全体を閉じる）：Type 0 の M_3 空間 Z からの閉連続全射 f : Z → Y において、f(⋃_{n ∈ ℕ} F_n) = Y を満たす閉部分空間列 (F_n)_{n ∈ ℕ}（各 F_n は WAP・逐次・Fréchet–Urysohn・k-空間・第一可算のいずれか）が存在する場合、繊維の非離散性・非コンパクト性を問わず Proj.IsM3(Y) ∧ Proj.IsM1(Y) ∧ K_H(Y) = ∅ となるため、非 M_1 閉連続全射像（K_H(Y) ≠ ∅）の反例源にはならない。とくに B × ℕ（および全第一可算 M_3 空間）、CW ハリネズミ W_I（任意無限 I）、W_I × K（任意コンパクト M_3 空間 K）、W_I × ℝ、W_ω × W_ω、接着空間 Z_adj、Y_0 := Y(ℝ, ℚ, 𝒩_ℚ)、および任意 σ-閉 WAP/逐次/Fréchet–Urysohn/k/第一可算 M_2 空間 X 上の Z_0(X)（[L-0108]）はすべて除外される。", "counterexample": "非存在定理：閉連続全射による WAP 保存（[L-0564], [L-0565]）と [L-0433], [L-0436](2), [L-0281](1) により常に Proj.IsM1(Y) ∧ K_H(Y) = ∅ が従う（[L-0566], [L-0568]）。", "how_verified": "R47-P3 の D-L2, D-L3, D-L4, D-L6（[L-0564], [L-0565], [L-0566], [L-0568]）で完全証明され、P3.json で全件 verdict: 合格（confidence: 0.94〜0.99）。なお Proj.IsM1(Y) ∧ K_H(Y) = ∅ の部分は [L-0436](2) 経由で [L-0397]（形式検証済み）および非形式検証済みの [L-0432], [L-0433], [L-0435], [L-0436] に依存する。決定的（方向全体を閉じる）"}

## X-0270
{"id": "X-0270", "round": "R58", "source": "R58-P1/D-L3", "statement": "方法の限界：「[L-0650](1) および (2) において条件 (★) の添字半順序 ω^ω を非 σ-有向な半順序 (Fin(𝔠), ⊆)（𝔠 := 𝒫(ℕ)）に置き換えた命題は ZFC で成り立つ」という主張は偽である。", "counterexample": "Z := X_nw = Y(ℚ, ℚ, 𝒩_ℚ)（[L-0622] の可算無限・非離散 M_1 空間）、A := ℚ × {1}、f := (0, 0) ∈ cl_{X_nw}(A) ∖ A。X_nw は T_3・M_1・可算ネットワーク・(S) 条件・X_nw ∈ 𝔖 を満たし全点が Fin(𝔠)-近傍基を持つが、cl_{X_nw}(F) = F ∪ {q}（q ∈ cl_{X_nw}(A) ∖ A, F ⊆ A）となる組 (q, F) は存在せず、X_nw は WAP でない（候補 L-0655(2)）。", "how_verified": "R58-P1/D-L3 を verdicts/P1.json（合格 0.93）が検算し、軽微な記法指摘 3 を反映して L-0655 に収録。なお L-0655 の単独判定合格を登録条件とする。方法の限界"}

## X-0265
{"id": "X-0265", "round": "R57", "source": "R57-P1（D-L6）、R57-P2（系 C2）", "statement": "方法の限界：「孤立点が稠密で、clopen 集合からなる開基を持つ距離空間への連続単射を持つ M_1 空間では、孤立点でない全ての点（または少なくとも 1 つの非孤立点）が、ω^ω で添字づけた単調な近傍基（α ≤ β なら N_β ⊆ N_α で、任意の近傍がある N_α を含む近傍の族）を持つ」という主張は偽である。したがって、ω^ω の座標構造を使う被覆議論（L-0649）を、孤立点が稠密な空間全体にそのまま適用することはできない。", "counterexample": "L-0622 の空間 X_nw。M_1 で、孤立点の全体 ℚ × {1} は稠密、可算で clopen 開基を持つので {0, 1}^ℕ への連続単射がある。しかし、非孤立点 (x, 0)（x ∈ ℚ）のどれも、そのような近傍基を持たない（候補 L-0653(2)）。", "how_verified": "P1/D-L6 を P1.json（合格、0.86）が、P2/C2 を P2.json（合格、0.95）が確かめた。P2.json は、疎集合の性質を使って、ℚ × {0} の全ての点で成り立たないことを草稿と別に確かめている。連続単射の存在は P1/D-L6 の手順 1：相異なる 2 点の順序対を並べ、各対を分ける clopen 集合の指示関数を座標にする。登録の条件：L-0653 の単独判定の合格。方法の限界"}

## X-0210
{"id": "X-0210", "round": "R46", "source": "R46-P3/D-L3(4)", "statement": "決定的（方向全体を閉じる）：Proj.IsM1(X)（より一般に Proj.IsM3(X) ∧ K_H(X) = ∅）を満たす基底空間 X 上で、(I1)〜(I4)・(P1)・(P2) を満たす疎性保存単調作用素型拡張 Z_Φ(X, I, Φ, 𝒥)（または (J1)〜(J5)・(P2-x)・(P1) を満たす正則基底上の点依存イデアル族拡張 Z_pt）により、Proj.IsM3(Z) ∧ K_H(Z) ≠ ∅（とくに強形 𝒮 または ¬Ψ_sep^∞ の実例）を構成できる。", "counterexample": "[L-0555](4) および [L-0556](c)。Proj.IsM3(Z) ∧ Proj.IsM1(X) ⇒ Proj.IsM1(Z) ∧ K_H(Z) = ∅ ∧ A_H(Z) = Z が ZFC 無条件に成り立つため矛盾（L-0541 の Y(X, D, 𝒥)・L-0442(1)・多対一ファイバー型・非射影誘導型 Z_maj をすべて含む）。", "how_verified": "R46-P3/D-L3(4)・D-L4(c) の ZFC 証明および個別判定 R46/verdicts/P3.json（合格, 確信度 0.97〜0.98）。なお非 M_1 基底 X や Z_Φ の枠外の構成は対象外。区分：決定的（方向全体を閉じる）"}

## X-0211
{"id": "X-0211", "round": "R46", "source": "R46-P3 探索の記録", "statement": "個別の例：下 Vietoris 型作用素 X = ℝ, I = Fin*(ℚ), Φ(U) := {F ∈ Fin*(ℚ) : F ∩ U ≠ ∅}, 𝒥 = Fin が疎性保存 (P2) を満たし Z_Φ(ℝ, I, Φ, Fin) が T_2（または Proj.IsM3）になる。", "counterexample": "互いに素な開集合 U_1 := (−1/3, 1/3)、U_2 := (2/3, 4/3) と無限族 {F_n := {1/(n+4), 1 + 1/(n+4)} : n ∈ ℕ}。", "how_verified": "全 n ≥ 0 で 1/(n+4) ∈ (0, 1/4] ⊆ U_1 かつ 1 + 1/(n+4) ∈ (1, 5/4] ⊆ U_2 より F_n ∈ Φ(U_1) ∩ Φ(U_2)（無限集合ゆえ ∉ Fin）。よって (P2) 破綻であり、(0, 0) と (1, 0) が任意の基本開近傍間で F_n を共有して分離できず非 T_2（[L-0002] の対偶より非 M_3；R46-P3 探索の記録・P3 判定で検算済み）。区分：個別の例"}

