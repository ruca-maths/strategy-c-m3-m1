## L-0021 [非形式検証済み/形式検証済み] deps=['L-0002', 'L-0007', 'L-0013'] 証明: ledger/proofs/L-0021.md
仮定: ['$(X, \\tau)$ は台集合 $X$ が可算（単射 $f : X \\to \\mathbb{N}$ が存在）な $M_3$ 空間（SPEC.md §2.6 / Proj.IsM3）である。']
台集合 $X$ が可算（有限または可算無限、すなわち単射 $f : X \to \mathbb{N}$ が存在）である任意の $M_3$ 空間 $(X, \tau)$ は、各元が clopen（開かつ閉）集合である $\sigma$-閉包保存開基 $\mathcal{B} = \bigcup_{n \in \mathbb{N}} \mathcal{B}_n$ を持ち、したがって $M_1$ 空間である。

## L-0029 [非形式検証済み/形式検証済み] deps=[] 証明: ledger/proofs/L-0029.md
仮定: ['$(X, \\tau)$ は $T_1$ 位相空間であり、条件 (i)(ii)(iii) を満たす対族列 $\\{\\mathcal{P}_n\\}_{n \\in \\mathbb{N}}$（各 $\\mathcal{P}_n \\subseteq \\tau \\times \\mathcal{P}(X)$）を持つ。']
$(X, \tau)$ を $T_1$ 位相空間とする。$(X, \tau)$ が $\sigma$-クッション対開基（$\sigma$-cushioned pair-base）、すなわち列 $\{\mathcal{P}_n\}_{n \in \mathbb{N}}$（各 $\mathcal{P}_n \subseteq \tau \times \mathcal{P}(X)$）であって次の3条件を満たすものを持つならば、$(X, \tau)$ は $M_3$ 空間（SPEC.md §2.6 / Proj.IsM3）である：(i) すべての $n \in \mathbb{N}$ と $(P_1, P_2) \in \mathcal{P}_n$ に対して $P_1 \in \tau$ かつ $P_1 \subseteq P_2$；(ii) 任意の $x \in X$ と任意の $U \in \tau$（$x \in U$）に対して、ある $n \in \mathbb{N}$ と $(P_1, P_2) \in \mathcal{P}_n$ が存在して $x \in P_1 \subseteq P_2 \subseteq U$；(iii) すべての $n \in \mathbb{N}$ と任意の部分族 $\mathcal{P}' \subseteq \mathcal{P}_n$ に対して、$\overline{\bigcup_{(P_1, P_2) \in \mathcal{P}'} P_1} \subseteq \bigcup_{(P_1, P_2) \in \mathcal{P}'} P_2$。

## L-0051 [非形式検証済み/未着手] deps=['L-0002'] 証明: ledger/proofs/L-0051.md
仮定: ['$(X, \\tau)$ は第一可算な $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）である。']
$(X, \tau)$ を第一可算な $M_3$ 空間（各点 $x \in X$ が可算開近傍基を持つ `Proj.IsM3` 空間）とする。任意の開集合 $O \in \tau$ と任意の点 $p \in \operatorname{Bd}(O) := \overline{O} \setminus O$ に対し、次の 3 条件を満たす閉集合族 $\mathcal{B} \subseteq \mathcal{P}(X)$ が存在する：1. $\mathcal{B}$ は閉包保存（CP）な閉集合族である；2. $\mathcal{B}$ は点 $p$ における局所ネットワークである（すなわち任意の $B \in \mathcal{B}$ に対し $p \in B$ であり、任意の $p \in W \in \tau$ に対し $B \subseteq W$ となる $B \in \mathcal{B}$ が存在する）；3. すべての $B \in \mathcal{B}$ に対し $\overline{B \cap O} = B$ である。

## L-0109 [非形式検証済み/未着手] deps=['L-0107', 'L-0108'] 証明: ledger/proofs/L-0109.md
仮定: ['各位相空間は `Type 0`（または任意の固定された宇宙）に属し、$M_1, M_2$ は `SPEC.md` §2.4, §2.5 に従う。']
ZFC において、次の 3 命題は互いに同値である：
- (i) すべての $M_2$ 空間は $M_1$ 空間（`Proj.IsM1`）である；
- (ii) すべての $M_1$ 空間 $(Z, \tau_Z)$ とすべての閉部分空間 $F \subseteq Z$ に対し、$(F, \tau_F)$ は $M_1$ 空間である；
- (iii) すべての $M_1$ 空間 $(Z, \tau_Z)$ と、$Z \setminus F$ のすべての点が $Z$ の孤立点となるすべての疎閉部分空間 $F \subseteq Z$ に対し、$(F, \tau_F)$ は $M_1$ 空間である。

## L-0126 [非形式検証済み/未着手] deps=['L-0004', 'L-0022', 'L-0027', 'L-0029', 'L-0037', 'L-0107'] 証明: ledger/proofs/L-0126.md
仮定: ['$(Z, \\tau_Z)$ は $M_2$ 空間であり、$F \\subseteq Z$ は補空間 $Z \\setminus F$ の全点が $Z$ で孤立点となる閉部分集合である。']
$(Z, \tau_Z)$ を $M_2$ 空間（`SPEC.md` §2.5：$T_3$ 空間かつ $\sigma$-閉包保存準基を持つ位相空間；特に任意の $M_1$ 空間）とし、$F \subseteq Z$ を閉部分集合（部分空間位相 $\tau_F := \{U \cap F : U \in \tau_Z\}$ を備える）であって、補空間 $Z \setminus F$ のすべての点が $Z$ の孤立点（すなわち $\forall y \in Z \setminus F,\ \{y\} \in \tau_Z$）であるとする。このとき、ZFC において次の 2 条件は同値である：(1) $(F, \tau_F)$ は $M_1$ 空間（`SPEC.md` §2.4 / `Proj.IsM1(F)`）である；(2) $(Z, \tau_Z)$ は $M_1$ 空間（`Proj.IsM1(Z)`）であり、かつすべての元 $C \in \mathcal{C}$ について `[L-0027]` の境界保存条件 $\overline{C}^Z \cap F \subseteq \overline{C \cap F}^F$ を満たす $\sigma$-閉包保存（$\sigma$-CP）開基 $\mathcal{C} = \bigcup_{n \in \mathbb{N}} \mathcal{C}_n$ を持つ。

## L-0127 [非形式検証済み/形式検証済み] deps=['L-0029', 'L-0053', 'L-0107'] 証明: ledger/proofs/L-0127.md
仮定: ['(1) では $(X, \\tau)$ は任意の $M_2$ 空間、(2) では任意の $T_3$ 空間である。']
(1) 任意の $M_2$ 空間 $(X, \tau)$（`SPEC.md` §2.5：$T_3$ 空間かつ $\sigma$-閉包保存準基を持つ位相空間）は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3(X)`）である。(2) 任意の $T_3$ 空間 $(X, \tau)$（`SPEC.md` §2.1：$T_1$ かつ正則）について、次の 2 条件は同値である：(a) $(X, \tau)$ は $M_1$ 空間（`SPEC.md` §2.4 / `Proj.IsM1(X)`）である；(b) $(X, \tau)$ は、すべての元 $W \in \mathcal{W}$ が正則閉集合（すなわち $W = \overline{\operatorname{int}(W)}$）であるような $\sigma$-閉包保存（$\sigma$-CP）準基 $\mathcal{W} = \bigcup_{n \in \mathbb{N}} \mathcal{W}_n$ を持つ。(3) したがって ZFC において、正則閉集合からなる $\sigma$-CP 準基を持たない $M_2$ 空間が存在することと、$\exists (X, \tau),\ \mathrm{Proj.IsM2}(X) \land \neg\,\mathrm{Proj.IsM1}(X)$ が成り立つことは同値であり（そのような空間は (1) より特に $\mathrm{Proj.IsM3}(X) \land \neg\,\mathrm{Proj.IsM1}(X)$ を満たす）。

## L-0151 [非形式検証済み/未着手] deps=['L-0002', 'L-0054', 'L-0143', 'L-0146'] 証明: ledger/proofs/L-0151.md
仮定: ['`(X, τ)` は `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）であり、(1) では全点が CP 開近傍基を持ち（対偶では非 `M₁`）、(2) では第一可算（`Y ⊆ X` は任意部分集合）、(3) では高々可算閉集合 `E ⊆ X` に対し `X ∖ E` の全点が CP 開近傍基かつ `E` の各点が `σ`-CP 開近傍基を持つ。']
1. （全点 CP 開近傍基を持つ `M₃` 空間の `M₁` 性および非 `M₁` 空間における点障害の存在）：位相空間 `(X, τ)` において、点 `p ∈ X` の CP 開近傍基とは、開集合からなる閉包保存（CP）族 `𝒰(p) ⊆ τ` であって、(i) すべての `U ∈ 𝒰(p)` に対し `p ∈ U`、および (ii) 任意の開集合 `O ∈ τ`（`p ∈ O`）に対しある `U ∈ 𝒰(p)` が存在して `U ⊆ O` を満たすものをいう。もし `(X, τ)` が `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）であり、すべての点 `p ∈ X` が CP 開近傍基 `𝒰(p) ⊆ τ` を持つならば、`(X, τ)` は `M₁` 空間（`SPEC.md` §2.4 / `Proj.IsM1`）であり、かつ正則閉集合（`W = cl_X(int_X(W))`）からなる `σ`-CP 準基を持つ。対偶として、もし `M₃` 空間 `(X, τ)` が `M₁` 空間でないならば、`(X, τ)` は `M₂` 空間（`SPEC.md` §2.5）であって、しかも CP 開近傍基を持たない点 `p ∈ X` を少なくとも 1 つ含む。
2. （第一可算 `M₃ ⇒ M₁` 定理：`SPEC.md` §5 副目標 3）：すべての第一可算 `M₃` 空間 `(X, τ)` は `M₁` 空間（`Proj.IsM1`）である。さらに `(X, τ)` は正則閉集合からなる `σ`-CP 準基を持ち、任意の部分集合 `Y ⊆ X` に部分空間位相 `τ_Y := {U ∩ Y : U ∈ τ}` を入れた空間 `(Y, τ_Y)` も第一可算 `M₂` 空間かつ `M₁` 空間である。
3. （高々可算閉特異点を持つ `M₃` 空間の `M₁` 性）：点 `p ∈ X` の `σ`-CP 開近傍基とは、各 `𝒰_k(p) ⊆ τ`（`k ∈ ℕ`）が開集合の CP 族であるような列の和 `𝒰(p) = ⋃_{k ∈ ℕ} 𝒰_k(p)` であって、(i) すべての `U ∈ 𝒰(p)` に対し `p ∈ U`、および (ii) 任意の開集合 `O ∈ τ`（`p ∈ O`）に対しある `U ∈ 𝒰(p)` が存在して `U ⊆ O` を満たすものをいう。`(X, τ)` を `M₃` 空間、`E ⊆ X` を高々可算（空、有限、または可算無限）な閉集合とする。もし `X ∖ E` のすべての点 `x ∈ X ∖ E` が `X` において CP 開近傍基を持ち（とくに `X ∖ E` の全点で第一可算である場合を含む）、かつ各 `p ∈ E` が `X` において `σ`-CP 開近傍基を持つならば、`(X, τ)` は `M₁` 空間（`Proj.IsM1`）である。

## L-0265 [非形式検証済み/未着手] deps=['L-0002', 'L-0005', 'L-0179', 'L-0181', 'L-0184', 'L-0188', 'L-0189', 'L-0243', 'L-0246', 'L-0252', 'L-0263', 'L-0264'] 証明: ledger/proofs/L-0265.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\\emptyset$ を許す）である。', '(1) では $W\\in\\tau$、$W\\cap K_{\\mathrm{cl}}\\neq\\emptyset$。(2) では $A_H(X)=\\emptyset$。(3) では `¬Proj.IsM1(X)`。(4) では $K_{\\mathrm{cl}}\\neq\\emptyset$。']
位相空間が **$F_\sigma$-距離化可能**とは、その空間の閉集合の可算和 $\bigcup_{k\in\mathbb N}Y_k$ として表され、各 $Y_k$ が部分空間位相で距離化可能であることをいう（$Y_k=\emptyset$ を許す）。空間 $Z$ に対し、$A_H(Z)$、$K_H(Z)=Z\setminus A_H(Z)$、$C_{\mathrm{CP}}(Z)$ は `[L-0188]` の定義、残余核 $R_Z(Z)$ は `[L-0179]`（`[L-0189]`）の定義による。$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）とし、$K_{\mathrm{cl}}:=\operatorname{cl}_X(K_H(X))$ とおく。
(1) $W\in\tau$ が $W\cap K_{\mathrm{cl}}\neq\emptyset$ を満たすならば、部分空間 $W\cap K_{\mathrm{cl}}$ は $F_\sigma$-距離化可能でない。
(2) $A_H(X)=\emptyset$ ならば、$X$ の空でない開部分空間はどれも $F_\sigma$-距離化可能でない。
(3) $X$ が $M_1$ 空間でないならば、$R_X(X)\neq\emptyset$ であり、$R_X(X)$ の任意の点の任意の開近傍 $W$ に対し、$W\cap K_{\mathrm{cl}}$ は $F_\sigma$-距離化可能でない。
(4) $K_{\mathrm{cl}}\neq\emptyset$ ならば、$F:=K_{\mathrm{cl}}$ に対して `[L-0243]` の条件 (1)–(3) を満たす族 $\{K_{k,\alpha}:k\in\mathbb N,\ \alpha\in I_k\}$ は存在しない。したがって、`[L-0246]`(1) の仮定と `[L-0252]`(2) の仮定を満たす空間は存在しない。

## L-0269 [非形式検証済み/未着手] deps=['L-0039', 'L-0047', 'L-0151', 'L-0184', 'L-0268'] 証明: ledger/proofs/L-0269.md
仮定: ['$X=C_k(\\mathbb P,\\mathbb R)$ はコンパクト開位相を持つ。ほかの仮定はない（ZFC）。']
$\mathbb N=\{0,1,2,\dots\}$、$\mathbb P=\mathbb N^{\mathbb N}$、$X=C_k(\mathbb P,\mathbb R)$（コンパクト開位相、`[L-0047]`）とし、$A_H(X)$、$C_{\mathrm{CP}}(X)$ は `[L-0184]` の定義による。このとき次が成り立つ。
(1) 定数関数 $\mathbf 0$ は $X$ で単一 CP 開近傍基を持つ。すなわち、開集合からなる単一の閉包保存族 $\mathcal U$ で、全ての $U\in\mathcal U$ が $\mathbf 0$ を含み、$\mathbf 0$ の任意の開近傍がある $U\in\mathcal U$ を含むものが存在する。
(2) $C_{\mathrm{CP}}(X)=A_H(X)=X$ であり、`Proj.IsM1(X)` が成り立つ。

## L-0281 [非形式検証済み/未着手] deps=['L-0006', 'L-0151', 'L-0178', 'L-0179', 'L-0184', 'L-0188', 'L-0192', 'L-0280'] 証明: ledger/proofs/L-0281.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\\emptyset$ を許す）である。']
$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）とし、$A_H(X)$、$K_H(X)=X\setminus A_H(X)$、$C_{\mathrm{CP}}(X)$ は `[L-0188]`、述語 $I_X(\cdot)$ は `[L-0178]`、残余核 $R_X(X)=X\setminus\bigcup\{W\in\tau:I_X(W)\}$ は `[L-0179]` の定義による。このとき次が成り立つ。
(1) この $X$ について、次の 3 条件は互いに同値である：`Proj.IsM1(X)`（`SPEC.md` §2.4）；$C_{\mathrm{CP}}(X)=X$；$K_H(X)=\emptyset$。
(2) $R_X(X)=\operatorname{cl}_X(K_H(X))$。
（(1) は、与えられた $M_3$ 空間について 3 条件の真偽が一致することを述べるだけで、全ての $M_3$ 空間でこれらが成り立つかどうかは主張しない。$M_1$ 空間は `[L-0006]` より $M_3$ 空間なので、(1) から、$M_1$ 空間の全ての点は単一 CP 開近傍基を持つ。）

## L-0285 [非形式検証済み/未着手] deps=['L-0002', 'L-0005', 'L-0188', 'L-0271', 'L-0277', 'L-0281'] 証明: ledger/proofs/L-0285.md
仮定: ['(1)(2) では $(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\\emptyset$ を許す）である。', '(1) では $s\\in K_H(X)$ である。', '(3) は仮定のない同値である。']
空間 $Z$ に対し、$A_H(Z)$ と $K_H(Z)=Z\setminus A_H(Z)$ は `[L-0188]` の定義による。部分集合には部分空間位相を入れる。$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）とする。
(1) 各 $s\in K_H(X)$ に対し、$X$ の閉集合 $C$ で、$s\in C\subseteq K_H(X)$ かつ $A_H(C)=\emptyset$ となるものが存在する（$A_H(C)$ は部分空間 $C$ についてとる。$C$ は `[L-0005]` より空でない $M_3$ 空間である）。
(2) この $X$ について、次の 2 条件は同値である。(a) $X$ の全ての閉部分空間が $M_1$ 空間（`Proj.IsM1`）である。(b) $X$ の空でない全ての閉部分空間 $C$ で $A_H(C)\neq\emptyset$。
(3) 次の 2 命題は同値である（位相空間は `SPEC.md` §10 の通り `Type 0` に固定する）。(a) 全ての $M_3$ 空間は $M_1$ 空間である（`SPEC.md` §1 の肯定命題）。(b) 空でない全ての $M_3$ 空間 $Y$ で $A_H(Y)\neq\emptyset$。
（(2) と (3) は同値を述べるだけで、(a)、(b) のどれが成り立つかは主張しない。$K_H(X)\neq\emptyset$ となる $M_3$ 空間や、$A_H(Y)=\emptyset$ となる空でない $M_3$ 空間 $Y$ が存在するかどうかも主張しない。）

## X-0003 行き止まり
閉包保存な閉集合族 $\mathcal{F}$ に対し、その内部の族 $\{\operatorname{int}(F) : F \in \mathcal{F}\}$ や正則閉包の族 $\{\overline{\operatorname{int}(F)} : F \in \mathcal{F}\}$ も常に閉包保存である。
反例/理由: 標準位相の $\mathbb{R}$ 上の閉集合族 $\mathcal{F} = \{\{0\} \cup [1/k, 1] : k \in \mathbb{N}_{\ge 1}\}$（または $\mathcal{Q} = \{\{0\} \cup [1/(m+1), 1/m] : m \ge 1\}$）は閉包保存だが、$\bigcup_{k \ge 2} \overline{\operatorname{int}(F_k)} = (0, 1]$ の閉包が $0$ を含む一方、どの $k$ でも $0 \notin \overline{\operatorname{int}(F_k)}$ である。

## X-0044 行き止まり
任意の距離空間を閉接着して得られる可算反復接着空間の帰納的極限 $X = \varinjlim_{k \in \mathbb{N}} X_k$（$M_1$ 空間 $X_0$ を起点とし非可分・非 $0$ 次元・非局所コンパクト距離空間の接着を含む）、閉埋め込みで結ばれた距離空間列の可算帰納的極限 $\varinjlim Y_k$（$\mathbb{R}^\infty, \mathbb{P}^\infty, \ell_2^\infty, \ell_2(\kappa)^\infty$ 等）、または任意の濃度のセルを持つ CW 複体 $K = \varinjlim K^{(k)}$ の中に、`Proj.IsM3(X) ∧ ¬Proj.IsM1(X)` を満たす反例空間が存在する。
反例/理由: 反例は存在しない（これらの空間はいずれも ZFC において常に `Proj.IsM3` かつ `Proj.IsM1` を満たす）。

## X-0057 行き止まり
全点 CP 開近傍基を持つ `M₂` 空間（とくに第一可算 `M₂` 空間）、第一可算 `M₁` 空間の部分空間、またはコンパクト `M₃` 空間の中に、`Proj.IsM3(X) ∧ ¬ Proj.IsM1(X)` を満たす反例空間が存在する。
反例/理由: 反例は存在しない（全点 CP 開近傍基を持つすべての `M₂` 空間・第一可算 `M₂` 空間・第一可算 `M₁` 空間の任意部分空間はすべて `Proj.IsM1 ∧ Proj.IsM3` であり、任意のコンパクト `M₃` 空間は可算閉ネットワークと正規性から第一可算となり `[L-0129]` の確認なしには直ちには `M₂` でないが、とくにコンパクト `M₂` 空間は第一可算かつ `M₁` となるため、`M₂ ∧ ¬ M₁` 反例は必ず非コンパクトかつ非第一可算である）。

## X-0070 行き止まり
局所コンパクト `M₃` 空間（およびその完全像）や `k_ω` な `M₃` 空間（およびその閉連続全射像）のクラスの中に、`Proj.IsM3 ∧ ¬Proj.IsM1` を満たす反例が存在する。
反例/理由: 反例は存在しない（局所コンパクト `M₃` 空間およびその完全像は距離化可能かつ `Proj.IsM1` であり、`k_ω` な `M₃` 空間およびその閉連続全射像は `[L-0135]` 型帰納的極限と同相となり常に `Proj.IsM1` を満たす）。

## X-0094 行き止まり
$X:=C_k(\mathbb P,\mathbb R)$（$\mathbb P=\mathbb N^{\mathbb N}$、コンパクト開位相）は $M_1$ 空間でない（`¬Proj.IsM1(C_k(ℙ,ℝ))`）。したがって $X$ は、$M_3$ であって $M_1$ でない空間の例である。
反例/理由: 主張の否定に証明がある。$X$ は $M_3$ 空間（`[L-0047]`(2)）で、かつ `Proj.IsM1(X)` が成り立つ。証明は候補 L-0269（依存：L-0267、L-0268）にある。関数 $f$ の値に応じて閾値 $\theta_{\kappa_f(s)}$ が変わる開集合 $W_b$（$b$ は非減少列）の族 $\{W_b\}$ が CP であり、縮小 $2^{-n}W_b$ から $\mathbf 0$ の単一 CP 開近傍基が得られる。

## X-0095 行き止まり
$A_H(C_k(\mathbb P,\mathbb R))=\emptyset$、すなわち、$C_k(\mathbb P,\mathbb R)$ のどの点 $a$ についても、全ての元の閉包が $a$ を含み、$a$ の任意の開近傍がその元を含むような単一 CP 開族は存在しない。
反例/理由: 主張の否定に証明がある。$\mathbf 0\in A_H(C_k(\mathbb P,\mathbb R))$ であり、平行移動により $A_H(C_k(\mathbb P,\mathbb R))=C_k(\mathbb P,\mathbb R)$ となる。証明は候補 L-0269 にある。証拠となる族は $\{2^{-n}W_b:d_0,\dots,d_n\in K_b\}$ で、全ての元が $\mathbf 0$ 自身を含む。

## X-0099 行き止まり
$C_k(\mathbb P,\mathbb R)$ の閉部分空間 $F_{[0,1]}=\{f:\forall x\in\mathbb P,\ 0\le f(x)\le1\}$ は $M_1$ 空間でない（`¬Proj.IsM1`）。
反例/理由: 主張の否定に証明がある。$F_{[0,1]}$ は全ての点 $p$ で条件 $(S_p)$（$r=\infty$、$g=p+(1-\eta)(f-p)\mathbf 1_{\mathbb P\setminus U}$）を満たすので、全ての点が単一 CP 開近傍基を持ち、$M_1$ 空間である。同じ議論で、空でない $\{f:\alpha\le f\le\beta\}$（$\alpha,\beta:\mathbb P\to[-\infty,\infty]$ は任意の関数）は全て $M_1$ である。

