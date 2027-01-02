## L-0576 [非形式検証済み/未着手] deps=['L-0002', 'L-0005', 'L-0006', 'L-0021', 'L-0039', 'L-0068', 'L-0269', 'L-0540'] 証明: ledger/proofs/L-0576.md
仮定: ['ℙ := ℕ^ℕ は離散 ℕ の可算直積位相、P_fan ⊆ C_k(ℙ, ℝ) はコンパクト開位相からの部分空間位相、Z_1 := P_fan^ℕ は積位相。']
$\mathbb{N} := \{0, 1, 2, \dots\}$、$\mathbb{P} := \mathbb{N}^{\mathbb{N}}$（離散 $\mathbb{N}$ の可算直積位相）、基本円筒集合 $[s] := \{x \in \mathbb{P} : \forall i < |s|,\ x(i) = s(i)\}$（`[L-0039]`(1)）、$C_{k, j} := [0^k \frown (j+1)] \subseteq \mathbb{P}$（$k, j \in \mathbb{N}$；ここで $0^k$ は長さ $k$ の $0$ 列、$\frown$ は列の連接）、$\mathbf{0} \in C(\mathbb{P}, \mathbb{R})$ を定数 $0$ 関数、$p_{k, j} := \mathbf{1}_{C_{k, j}}$（$C_{k, j}$ 上で $1$、外で $0$ の指示関数）、$P_{\mathrm{fan}} := \{\mathbf{0}\} \cup \{p_{k, j} : k, j \in \mathbb{N}\}$（コンパクト開位相空間 $C_k(\mathbb{P}, \mathbb{R})$ からの部分空間位相 $\tau_{\mathrm{fan}}$）、$D := P_{\mathrm{fan}} \setminus \{\mathbf{0}\}$、$Z_1 := P_{\mathrm{fan}}^{\mathbb{N}}$（積位相）とする。さらに各 $b \in \mathbb{N}^{\mathbb{N}}$ に対し
$$U_b := \{\mathbf{0}\} \cup \{p_{k, j} : k, j \in \mathbb{N},\ j + 1 > b(k)\}$$
とおく。このとき次が成り立つ：
1. 写像 $(k, j) \mapsto p_{k, j}$ は $\mathbb{N} \times \mathbb{N}$ から $D$ への全単射であり、$P_{\mathrm{fan}}$ は可算集合である。
2. 各 $U_b$（$b \in \mathbb{N}^{\mathbb{N}}$）は $P_{\mathrm{fan}}$ の clopen 集合であり、$\{U_b : b \in \mathbb{N}^{\mathbb{N}}\}$ は $\mathbf{0}$ の $P_{\mathrm{fan}}$ における開近傍基をなす。
3. $(x^{(r)})_{r \in \mathbb{N}}$ を $D$ の点列とし $x^{(r)} = p_{k^{(r)}, j^{(r)}}$ と一意に表す。もし $x^{(r)} \to \mathbf{0}$（$P_{\mathrm{fan}}$ において）ならば、(i) $\{k^{(r)} : r \in \mathbb{N}\}$ は有限集合であり、(ii) $\{r \in \mathbb{N} : k^{(r)} = k\}$ が無限となる任意の $k \in \mathbb{N}$ および任意の $M \in \mathbb{N}$ に対し、ある $R \in \mathbb{N}$ が存在してすべての $r \ge R$ で $(k^{(r)} = k \implies j^{(r)} > M)$ が成り立つ。また逆に、$\{k^{(r)} : r \in \mathbb{N}\}$ が無限集合であるならば、$(x^{(r)})_{r \in \mathbb{N}}$ は $P_{\mathrm{fan}}$ のいかなる点 $y \in P_{\mathrm{fan}}$ にも収束しない。
4. $P_{\mathrm{fan}}$ および $Z_1 = P_{\mathrm{fan}}^{\mathbb{N}}$ はいずれも $M_0$ 空間（$T_3$ かつ各元が clopen な $\sigma$-閉包保存開基を持つ空間）であり、とくに `Proj.IsM1` かつ `Proj.IsM3`（したがって `[L-0002]` より $T_1$ かつ正則、とくに Hausdorff）を満たす。

## L-0577 [非形式検証済み/未着手] deps=['L-0433', 'L-0540', 'L-0566', 'L-0576'] 証明: ledger/proofs/L-0577.md
仮定: ['P_fan, D, Z_1 := P_fan^ℕ は [L-0576] の定義による。']
$P_{\mathrm{fan}} := \{\mathbf{0}\} \cup \{p_{k, j} : k, j \in \mathbb{N}\} \subseteq C_k(\mathbb{P}, \mathbb{R})$（`[L-0576]` の定義および部分空間位相 $\tau_{\mathrm{fan}}$）、$D := P_{\mathrm{fan}} \setminus \{\mathbf{0}\}$、$Z_1 := P_{\mathrm{fan}}^{\mathbb{N}}$（積位相）とする。このとき $Z_1$ は逐次空間・Fréchet–Urysohn 空間・$k$-空間・第一可算空間のいずれでもない（逐次・Fréchet–Urysohn・$k$-空間の定義は `[L-0433]`、第一可算の定義は `[L-0566]` による）。

## L-0583 [非形式検証済み/未着手] deps=['L-0002', 'L-0005', 'L-0006', 'L-0030', 'L-0040', 'L-0047', 'L-0232', 'L-0269', 'L-0540', 'L-0558', 'L-0559', 'L-0564', 'L-0566', 'L-0576', 'L-0577'] 証明: ledger/proofs/L-0583.md
仮定: ['ℕ, ℝ, ℙ, P_fan, Z_1, Z_2, Z_3 は Type 0 の位相空間。', 'Baire 空間は [L-0232] の定義、クラス ℰ（(e1), (e2), (e3), (e4), (e5), (e6), (e7)）は [L-0559] の定義、WAP は [L-0564] の定義（[L-0432]・[L-0559](e1) と同一）。', '[標準: 距離空間の開球族は可算開近傍基]（(e6) 距離化可能から第一可算への帰着で使用）。']
ℕ := {0, 1, 2, …}、ℙ := ℕ^ℕ（離散 ℕ の可算直積位相）、P_fan := {𝟎} ∪ {p_{k, j} : k, j ∈ ℕ} ⊆ C_k(ℙ, ℝ)（[L-0576] の定義および部分空間位相 τ_fan）、Z_1 := P_fan^ℕ（積位相）、Z_2 := C_k(ℙ, ℝ)（コンパクト開位相）、Z_3 := C_k(ℙ, ℝ) × ℕ（ℕ は離散位相、積位相）とする。また位相空間が σ-閉 WAP であるとは、閉部分空間の列 (F_m)_{m ∈ ℕ}（空集合を許す）が存在して全空間 = ⋃_{m ∈ ℕ} F_m かつ各 (F_m, τ_{F_m}) が [L-0564] の意味で WAP（閉でない任意の部分集合 A に対し p ∈ cl(A) ∖ A と F ⊆ A で cl(F) = F ∪ {p} となるものが存在）となることをいう。このとき次が成り立つ：
1. Z_1 は空でない Baire 空間であり、Z_1 のいかなる空でない開集合 V（積位相）も、Z_1 と同相な Z_1 の閉部分空間 C ⊆ V を含む。
2. Z_1 が σ-閉 WAP であることと、Z_1 自身が WAP であることは同値である。また、もし Z_1 が WAP でないならば、Z_2 および Z_3 も σ-閉 WAP ではない。
3. Z ∈ {Z_1, Z_2, Z_3} のいずれも、Z = ⋃_{m ∈ ℕ} F_m（各 F_m は Z の閉部分集合、空集合を許す）であって各 (F_m, τ_{F_m}) が逐次空間・Fréchet–Urysohn 空間・k-空間・第一可算空間・距離化可能空間・可算コンパクト空間・擬コンパクト空間（定義は [L-0558], [L-0559]）のいずれか 1 つ（m ごとに異なってよい）を満たすという表示を持たない。とくに Z_1, Z_2, Z_3 はいずれも [L-0566] の仮定における逐次・Fréchet–Urysohn・k-空間・第一可算の σ-閉被覆を持たない。

## L-0589 [非形式検証済み/未着手] deps=['L-0039', 'L-0576'] 証明: ledger/proofs/L-0589.md
仮定: ['ℙ, P_fan, D, Z_1, U_b は [L-0576] の定義による（Type 0）。', '(f_n)_{n ∈ ℕ} は各 f_n : ℕ → ℕ の任意の関数列。', 'Classical.choice および [標準: 可算集合の有限直積および可算和は可算]。']
ℕ := {0, 1, 2, …}、ℙ := ℕ^ℕ（離散 ℕ の可算直積位相）、C_{k, j} := [0^k ⌢ (j+1)] ⊆ ℙ（[L-0039](1)）、p_{k, j} := 𝟏_{C_{k, j}}、P_fan := {𝟎} ∪ {p_{k, j} : k, j ∈ ℕ} ⊆ C_k(ℙ, ℝ)（部分空間位相 τ_fan）、D := P_fan ∖ {𝟎}、Z_1 := P_fan^ℕ（積位相）、U_b := {𝟎} ∪ {p_{k, j} : k, j ∈ ℕ, j + 1 > b(k)}（[L-0576] の定義）とし、[L-0576](1) の全単射 (k, j) ↦ p_{k, j} の逆写像の成分を k, j : D → ℕ（各 d ∈ D が d = p_{k(d), j(d)} と一意に表される）と書く。任意の関数列 (f_n)_{n ∈ ℕ}（各 f_n : ℕ → ℕ）に対し
A_{(f_n)} := {x ∈ D^ℕ : ∀ n ∈ ℕ, j(x(n)) ≤ f_n(k(x(n+1)))} ⊆ Z_1
と定める（とくに f_n(k) := k のときは A_0 := {x ∈ D^ℕ : ∀ n ∈ ℕ, k(x(n+1)) > j(x(n))} ⊆ A_{(f_n)} である）。このとき、任意の部分集合 A ⊆ A_{(f_n)} と任意の点 p ∈ cl_{Z_1}(A) ∖ A に対して、高々可算な部分集合 F^* ⊆ A が存在して cl_{Z_1}(F^*) = F^* ∪ {p} を満たす。したがって A_{(f_n)} のいかなる部分集合 A も WAP(Z_1)（ここで WAP(Z_1) は「Z_1 で閉でない任意の A ⊆ Z_1 に対し ∃ p ∈ cl_{Z_1}(A) ∖ A, ∃ F ⊆ A, cl_{Z_1}(F) = F ∪ {p}」）の反例（すなわち ¬WAP(Z_1) の証人）ではない。

## L-0564 [非形式検証済み/未着手] deps=[] 証明: ledger/proofs/L-0564.md
仮定: ['$(Z, \\tau_Z), (Y, \\tau_Y)$ は Type 0 の任意の位相空間（空空間を許す）。', '$f : Z \\to Y$ は閉連続全射。', '$(Z, \\tau_Z)$ は WAP（主張文の定義）。']
位相空間 $(X, \tau)$ が **WAP** であるとは、$X$ で閉でない任意の部分集合 $A \subseteq X$ に対し、点 $p \in \operatorname{cl}_X(A) \setminus A$ と部分集合 $F \subseteq A$ が存在して $\operatorname{cl}_X(F) = F \cup \{p\}$ を満たすことをいう。いま $(Z, \tau_Z), (Y, \tau_Y) : \mathrm{Type\ 0}$（空空間を許す）を位相空間、$f : Z \to Y$ を閉連続全射とする。もし $(Z, \tau_Z)$ が WAP であるならば、$(Y, \tau_Y)$ も WAP である。（$T_1$ 性・`Proj.IsM3`・繊維のコンパクト性／既約性／離散性・選択公理はいずれも不要。）

## L-0565 [非形式検証済み/未着手] deps=['L-0564'] 証明: ledger/proofs/L-0565.md
仮定: ['$(Z, \\tau_Z), (Y, \\tau_Y)$ は Type 0 の任意の位相空間（空空間を許す）。', '$f : Z \\to Y$ は閉連続全射。', '$(F_n)_{n \\in \\mathbb{N}}$ は $Z$ の閉部分集合列（空集合を許す）で $f(\\bigcup_{n \\in \\mathbb{N}} F_n) = Y$ かつ各 $(F_n, \\tau_{F_n})$ は WAP。']
$(Z, \tau_Z), (Y, \tau_Y) : \mathrm{Type\ 0}$（空空間を許す）を位相空間、$f : Z \to Y$ を閉連続全射とする。$Z$ の閉部分集合の列 $(F_n)_{n \in \mathbb{N}}$（空集合を許す）であって、(i) $f(\bigcup_{n \in \mathbb{N}} F_n) = Y$（特に $Z = \bigcup_{n \in \mathbb{N}} F_n$ の場合を含む）、かつ (ii) 各 $n \in \mathbb{N}$ について部分空間 $(F_n, \tau_{F_n})$ が WAP（`[L-0564]` の定義）であるものが存在するとする。このとき、各 $n \in \mathbb{N}$ について像 $E_n := f(F_n)$ は $Y$ の閉集合であり、部分空間 $(E_n, \tau_{E_n})$ は WAP であり、かつ $Y = \bigcup_{n \in \mathbb{N}} E_n$ が成り立つ。

## L-0566 [非形式検証済み/未着手] deps=['L-0002', 'L-0005', 'L-0006', 'L-0025', 'L-0158', 'L-0188', 'L-0281', 'L-0397', 'L-0432', 'L-0433', 'L-0435', 'L-0436', 'L-0565'] 証明: ledger/proofs/L-0566.md
仮定: ['$(Z, \\tau_Z), (Y, \\tau_Y)$ は Type 0 の位相空間（空空間を許す）。', '$f : Z \\to Y$ は閉連続全射、`Proj.IsM3(Z)`（`[L-0006]` より `Proj.IsM1(Z)` の場合を含む）。', '$(F_n)_{n \\in \\mathbb{N}}$ は $Z$ の閉部分集合列（空集合を許す）で $f(\\bigcup_{n \\in \\mathbb{N}} F_n) = Y$ かつ各 $F_n$ は WAP・逐次・Fréchet–Urysohn・$k$-空間・第一可算のいずれか。', '`Classical.choice`（補足 (a) および `[L-0158]`(3) 等を経由）。', '項 (1) は `[L-0436]`・`[L-0397]` に非依存。項 (2) で用いる `[L-0436]`(2) は証明手順 2 の `[L-0397]`(b) および手順 4 の `[L-0432]`（さらに `[L-0397]`(c)）を通じて `[L-0397]`（形式検証済み）に依存し、手順 3 で `[L-0435]` も使用する。']
$(Z, \tau_Z), (Y, \tau_Y) : \mathrm{Type\ 0}$（空空間を許す）を位相空間、$f : Z \to Y$ を閉連続全射、`Proj.IsM3(Z)`（特に `[L-0006]` より `Proj.IsM1(Z)` の場合を含む）とする。$Z$ の閉部分集合の列 $(F_n)_{n \in \mathbb{N}}$（空集合を許す）であって、(i) $f(\bigcup_{n \in \mathbb{N}} F_n) = Y$（特に $Z = \bigcup_{n \in \mathbb{N}} F_n$ の場合を含む）、かつ (ii) 各 $n \in \mathbb{N}$ について部分空間 $(F_n, \tau_{F_n})$ が（$n$ ごとに違ってよい）次の 5 条件のいずれか 1 つを満たすものが存在するとする：
- WAP（閉でない任意の $A$ に対し $p \in \operatorname{cl}(A) \setminus A$ と $F \subseteq A$ で $\operatorname{cl}(F) = F \cup \{p\}$ となるものがある）
- 逐次（列閉な部分集合はすべて閉、`[L-0433]` の定義）
- Fréchet–Urysohn（$x \in \operatorname{cl}(B)$ ならば $B$ の点列で $x$ に収束するものがある、`[L-0433]` の定義）
- $k$-空間（すべてのコンパクト部分集合 $C$ で $A \cap C$ が $C$ で閉ならば $A$ は閉、`[L-0433]` の定義）
- 第一可算（各点が可算開近傍基を持つ）
このとき次が成り立つ：
1. `Proj.IsM3(Y)`（`[L-0002]` より $T_3$ かつ `[L-0025]` よりパラコンパクト）であり、$Y = \bigcup_{n \in \mathbb{N}} f(F_n)$ の各 $f(F_n)$ は $Y$ の閉集合かつ WAP である（`[L-0397]` 非依存）。
2. `Proj.IsM1(Y)`、$K_H(Y) = \emptyset$（`[L-0188]` の定義）、かつ $Y$ のすべての閉集合は $Y$ において CP 開外開基を持つ（`[L-0436]`(2) 経由で `[L-0397]` 依存）。
補足として、(a) 第一可算空間は逐次空間であり（空空間を許す）、(b) 逐次空間の任意の商空間は逐次空間である。

## L-0559 [非形式検証済み/未着手] deps=['L-0002', 'L-0005', 'L-0184', 'L-0188', 'L-0232', 'L-0236', 'L-0265', 'L-0266', 'L-0281', 'L-0432', 'L-0433', 'L-0436', 'L-0558'] 証明: ledger/proofs/L-0559.md
仮定: ['クラス $\\mathcal{E}$ は主張文 (e1)〜(e7) の定義の通り（WAP は `[L-0432]`、逐次・Fréchet–Urysohn・$k$-空間は `[L-0433]`、可算コンパクト・擬コンパクトは `[L-0558]`）。', '(2) では $(C, \\tau_C)$ は Type 0 の $M_3$ 空間で $K_H(C) \\neq \\emptyset$。', '(3) では $(L, \\tau_L)$ は空でない Type 0 の $M_3$ 空間で $A_H(L) = \\emptyset$。', '`Classical.choice` および `[標準: 距離空間の開球族は可算開近傍基]`。なお `(3c)` の `[L-0265]`(2) は台帳上で推移的に Nagata–Smirnov の距離化定理および A. H. Stone の定理に依存する（前提つき合格）。また `(2a)` の `[L-0436]`(2) は台帳上で `[L-0397]`（形式検証済み）および `[L-0435]` に依存する。']
位相空間 $(Z, \tau_Z)$ がクラス **$\mathcal{E}$** に属するとは、次の (e1)〜(e7) のうち少なくとも 1 つを満たすことをいう：
- (e1) WAP（`[L-0432]` の定義）；
- (e2) 逐次空間（`[L-0433]`(a) の定義）；
- (e3) Fréchet–Urysohn 空間（`[L-0433]`(b) の定義）；
- (e4) $k$-空間（`[L-0433]`(c) の定義；`[L-0558]`(1)(2) よりコンパクト Hausdorff・局所コンパクト Hausdorff・Čech 完備空間をすべて含む）；
- (e5) 第一可算；
- (e6) 距離化可能；
- (e7) 可算コンパクト、または擬コンパクト（定義は `[L-0558]` の通り）。
また $K_H(Z), A_H(Z), C_{\mathrm{CP}}(Z)$ は `[L-0188]` の定義（`[L-0184]` と一致）、`Proj.IsM3`・`Proj.IsM1` は `SPEC.md` §2.6・§2.4 とする。このとき次が成り立つ：
1. （閉部分空間への遺伝）(e1), (e2), (e3), (e4), (e5), (e6), および (e7) の可算コンパクト性は任意の位相空間の閉部分空間に遺伝する。さらに周囲空間 $(Z, \tau_Z)$ が Type 0 の $M_3$ 空間であれば、(e7) の擬コンパクト性も閉部分空間に遺伝する（すなわち $Z$ が $M_3$ 空間かつクラス $\mathcal{E}$ ならば、$Z$ の任意の閉部分空間もクラス $\mathcal{E}$ である）。
2. （$K_H(C) \neq \emptyset$ な $M_3$ 空間からの除外）$(C, \tau_C)$ を Type 0 の $M_3$ 空間とし、$K_H(C) \neq \emptyset$（とくに $C \neq \emptyset$）とする。このとき：
- (2a) $C = \bigcup_{n \in \mathbb{N}} M_n$ であって各 $M_n$ が $C$ の閉集合かつクラス $\mathcal{E}$ に属する（$M_n = \emptyset$ を許し、(e1)〜(e7) のどれを満たすかは $n$ ごとに異なってよい）という表示は存在しない。
- (2b) $C$ は $\sigma$-コンパクト、$\sigma$-可算コンパクト、$\sigma$-擬コンパクトのいずれでもない（各片が $C$ で閉であることも仮定しない）。
- (2c) $C$ は $\sigma$-離散（`[L-0266]` の定義：高々可算個の離散部分空間の和；とくに有限集合・高々可算集合・離散空間）ではない。
3. （$A_H(L) = \emptyset$ な空でない $M_3$ 空間からの強除外）$(L, \tau_L)$ を空でない Type 0 の $M_3$ 空間とし、$A_H(L) = \emptyset$（すなわち $K_H(L) = L$）とする。このとき (2a), (2b), (2c) が $C := L$ で成立することに加えて：
- (3a) いかなる点 $x \in L$ においても $L$ は第一可算でない（とくに $L$ は第一可算・距離化可能・局所距離化可能のいずれでもない）。
- (3b) いかなる点 $x \in L$ も、クラス $\mathcal{E}$ に属する $L$ での近傍（閉近傍である必要はない）を持たない（とくに $L$ はいかなる点でも局所コンパクト・局所 Čech 完備・局所 $k$-空間・局所逐次・局所 Fréchet–Urysohn・局所 WAP でない）。
- (3c) $L$ のいかなる空でない開部分空間 $W \subseteq L$ も $F_\sigma$-距離化可能（`[L-0265]` の定義：相対閉な距離化可能部分空間の可算和）ではない（とくに $L$ 自身も $F_\sigma$-距離化可能でない）。
- (3d) $L$ は $L$ において第一類（痩）空間であり、$L$ のいかなる空でない開部分空間 $W \subseteq L$ も、$W$ で稠密かつ Baire な部分空間 $M \subseteq W$ を含まない（第一類・Baire の定義は `[L-0232]`・`[L-0236]` に従う）。

## L-0039 [非形式検証済み/形式検証済み] deps=[] 証明: ledger/proofs/L-0039.md
仮定: ['$\\mathbb{P} = \\mathbb{N}^{\\mathbb{N}}$ は離散空間 $\\mathbb{N}$ の可算積位相空間である。']
$\mathbb{P} := \mathbb{N}^{\mathbb{N}}$ を離散位相を持つ $\mathbb{N} = \{0, 1, 2, \dots\}$ の可算直積空間とし、有限列集合 $\mathbb{N}^{<\mathbb{N}} := \bigcup_{n \in \mathbb{N}} \mathbb{N}^n$（長さ $0$ の空列を $\langle\rangle$ と記す）の各元 $s \in \mathbb{N}^{<\mathbb{N}}$（長さ $|s| \in \mathbb{N}$）に対し基本円筒集合を $[s] := \{x \in \mathbb{P} : \forall i < |s|,\ x(i) = s(i)\}$（とくに $[\langle\rangle] = \mathbb{P}$）とおく。各 $x \in \mathbb{P}$ と $m \in \mathbb{N}$ に対し $x|_m := (x(0), \dots, x(m-1)) \in \mathbb{N}^m$（$x|_0 := \langle\rangle$）とおく。このとき以下が成り立つ：(1) 各 $[s]$（$s \in \mathbb{N}^{<\mathbb{N}}$）は $\mathbb{P}$ の clopen（開かつ閉）集合であり、$\{[s] : s \in \mathbb{N}^{<\mathbb{N}}\}$ は $\mathbb{P}$ の可算開基をなす。また任意の $s, t \in \mathbb{N}^{<\mathbb{N}}$ に対し $[s] \cap [t] \neq \emptyset$ ならば $|s| \le |t| \implies [t] \subseteq [s]$ かつ $|t| \le |s| \implies [s] \subseteq [t]$ が成り立つ；(2)（clopen 分離定理）$\mathbb{P}$ の任意の閉集合 $F$ と開集合 $W$ が $F \subseteq W$ を満たすならば、clopen 集合 $V \subseteq \mathbb{P}$ が存在して $F \subseteq V \subseteq W$ が成り立つ；(3)（コンパクト性特徴付け）部分集合 $K \subseteq \mathbb{P}$ がコンパクトであることと、$K$ が $\mathbb{P}$ の閉集合かつある $b \in \mathbb{N}^{\mathbb{N}}$ が存在して $K \subseteq K_b := \prod_{i \in \mathbb{N}} \{0, \dots, b(i)\}$ となることは同値である。

## X-0220 行き止まり
決定的（方向全体を閉じる）：空間 $Z_1 := P_{\mathrm{fan}}^{\mathbb{N}}$（`[L-0576]` の定義による）は逐次空間・Fréchet–Urysohn 空間・$k$-空間・第一可算空間のいずれかである。
反例/理由: 部分集合 $A := \{x \in D^{\mathbb{N}} : \forall n \in \mathbb{N},\ k(x(n+1)) > j(x(n))\} \subseteq Z_1$（ここで $D = P_{\mathrm{fan}} \setminus \{\mathbf{0}\}$、$y = p_{k(y), j(y)}$ の一意表示）は $Z_1$ において列閉であるが閉でない（$\mathbf{0}^{\mathbb{N}} \in \operatorname{cl}_{Z_1}(A) \setminus A$）。

## X-0221 行き止まり
個別の例：有限積 $P_{\mathrm{fan}}^2$ は非逐次空間（したがって非 WAP の反例候補）である。
反例/理由: $P_{\mathrm{fan}}^2$ の任意の列閉部分集合 $A \subseteq P_{\mathrm{fan}}^2$ は閉集合である（とくに $(\mathbf{0}, \mathbf{0}) \notin A$ ならば $J_k := \{j : (p_{k, j}, \mathbf{0}) \in A\}$・$L_m := \{l : (\mathbf{0}, p_{m, l}) \in A\}$・$A'_{k, m} := \{(j, l) : j \notin J_k \land l \notin L_m \land (p_{k, j}, p_{m, l}) \in A\}$ がいずれも有限集合となる）。

## X-0222 行き止まり
個別の例：$Z_1 = P_{\mathrm{fan}}^{\mathbb{N}}$ の列閉・非閉集合 $A := \{x \in D^{\mathbb{N}} : \forall n \in \mathbb{N},\ k(x(n+1)) > j(x(n))\}$ は $\neg\mathrm{WAP}(Z_1)$ の反例になる。
反例/理由: 非点列的証人部分集合 $F^* := \{x \in A : k(x(0)) = 0 \land \forall i \ge j(x(0)) + 1,\ j(x(i)) = 0\} \subseteq A$ が $\operatorname{cl}_{Z_1}(F^*) = F^* \cup \{\mathbf{0}^{\mathbb{N}}\}$ を満たす。

## X-0223 行き止まり
個別の例：$Z_1 = P_{\mathrm{fan}}^{\mathbb{N}}$ 上の閉集合族 $F_n := \{x \in Z_1 : x(0) = p_{0, n} \land x(1) = \mathbf{0}\}$（$n \in \mathbb{N}$）は離散族である。
反例/理由: 点列 $x^{(n)} := (p_{0, n}, \mathbf{0}, \mathbf{0}, \dots) \in F_n$ は $n \to \infty$ で $\mathbf{0}^{\mathbb{N}}$ に収束するため、$\mathbf{0}^{\mathbb{N}}$ の任意の開近傍が無限個の $F_n$ と交わる。

