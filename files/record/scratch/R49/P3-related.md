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

## L-0578 [非形式検証済み/未着手] deps=[] 証明: ledger/proofs/L-0578.md
仮定: ['(Z, τ_Z), (W, τ_W) は Type 0 の位相空間（空空間を許す）で Proj.IsM1(Z)。']
$(Z, \tau_Z)$ および $(W, \tau_W)$ を Type 0 の位相空間（空空間を許す）とし、`Proj.IsM1(Z)`（`SPEC.md` §2.4）とする。
1. 任意の開部分空間 $U \in \tau_Z$（部分空間位相 $\tau_U := \{V \cap U : V \in \tau_Z\}$）は `Proj.IsM1(U)` を満たす。
2. $h : Z \to W$ が位相同型（連続全単射で逆写像も連続）であるならば `Proj.IsM1(W)` が成り立つ。

## L-0579 [非形式検証済み/未着手] deps=['L-0002', 'L-0006', 'L-0158', 'L-0188', 'L-0266', 'L-0281', 'L-0440', 'L-0567', 'L-0578'] 証明: ledger/proofs/L-0579.md
仮定: ['(Z, τ_Z), (Y, τ_Y) は Type 0 の位相空間（空空間を許す）、Proj.IsM1(Z)、f : Z → Y は閉連続全射。']
$(Z, \tau_Z), (Y, \tau_Y)$ を Type 0 の位相空間（空空間を許す）、`Proj.IsM1(Z)`、$f : Z \to Y$ を閉連続全射とする。$A_H, K_H, C_{\mathrm{CP}}$ は `[L-0188]` の定義、`Proj.IsM3`・`Proj.IsM1` は `SPEC.md` §2.6・§2.4、$\sigma$-離散（高々可算個の離散部分空間の和）は `[L-0266]` の定義に従い、部分集合 $S \subseteq Y$ が **散在**であるとは任意の空でない部分集合 $T \subseteq S$ が $T$ の部分空間位相における孤立点を持つことをいう。
$$E_f := \{y \in Y : |f^{-1}(\{y\})| \ge 2\},\quad H_f := \operatorname{cl}_Y(E_f),\quad H_f' := \{y \in H_f : y \in \operatorname{cl}_Y(H_f \setminus \{y\})\},$$
および $N_{\mathrm{open}}(f) := Y \setminus O_{\mathrm{open}}(f)$（ここで $O_{\mathrm{open}}(f)$ は `[L-0567]`(2) の局所開域）と定める。このとき次が成り立つ（直接引用した主張には `[L-0397]` は含まれない）：
1. `Proj.IsM3(Y)` であり、とくに $(Y, \tau_Y)$ は $T_3$ 空間である。
2. $H_f \setminus H_f' \subseteq C_{\mathrm{CP}}(Y) \subseteq A_H(Y)$ であり、したがって $K_H(Y) \subseteq N_{\mathrm{open}}(f) \cap H_f'$ が成り立つ。
3. もし $K_H(Y) \neq \emptyset$ ならば、$K_H(Y)$ は部分空間として孤立点を持たず、さらに $K_H(Y) \cap O \neq \emptyset$ を満たす任意の開集合 $O \in \tau_Y$ に対して $K_H(Y) \cap O$ は $\sigma$-離散でない（とくに非可算である）。
4. もし $N_{\mathrm{open}}(f) \cap H_f'$ が $\sigma$-離散であるか、または散在であるならば、`Proj.IsM1(Y)` かつ $K_H(Y) = \emptyset$ が成り立つ。

## L-0580 [非形式検証済み/未着手] deps=['L-0002', 'L-0006', 'L-0188', 'L-0266', 'L-0579'] 証明: ledger/proofs/L-0580.md
仮定: ['(Z, τ_Z) は Type 0 の Proj.IsM1 空間（空空間を許す）。', 'Λ : Type 0 は任意の添字集合、{F_α}_{α ∈ Λ} は互いに素な非空閉集合族。']
$(Z, \tau_Z)$ を Type 0 の $M_1$ 空間（`Proj.IsM1(Z)`、空空間を許す）、$\Lambda : \mathrm{Type\ 0}$ を任意の添字集合（空・有限・可算無限・非可算を許す）、$\mathcal{F} = \{F_\alpha\}_{\alpha \in \Lambda}$ を $Z$ の互いに素（$\alpha \neq \beta \implies F_\alpha \cap F_\beta = \emptyset$）な非空閉集合族とする。$Z$ 上の同値関係 $\sim$ を $z \sim z' \iff (z = z') \lor (\exists \alpha \in \Lambda,\ z, z' \in F_\alpha)$ で定め、商空間 $Y := Z / {\sim}$（商位相 $\tau_Y := \{W \subseteq Y : q^{-1}(W) \in \tau_Z\}$、標準全射 $q : Z \to Y$）および各 $\alpha \in \Lambda$ に対する像点 $p_\alpha := q(z)$（$z \in F_\alpha$、非空性・同値性より一意）とおく。次のいずれかが成り立つならば、$q : Z \to Y$ は閉連続全射であり、かつ `Proj.IsM3(Y)`、`Proj.IsM1(Y)`、および $K_H(Y) = \emptyset$（`[L-0188]`）が成り立つ（直接引用した主張には `[L-0397]` は含まれない）：
- **(a)（閉包保存閉族縮約）** 族 $\mathcal{F} = \{F_\alpha\}_{\alpha \in \Lambda}$ が $Z$ で閉包保存である（任意の部分集合 $S \subseteq \Lambda$ に対し $\operatorname{cl}_Z(\bigcup_{\alpha \in S} F_\alpha) = \bigcup_{\alpha \in S} \operatorname{cl}_Z(F_\alpha)$；とくに $\mathcal{F}$ が局所有限または離散である場合を含む）。
- **(b)（1 点消滅閉族縮約）** 点 $z_0 \in Z$ が存在して、すべての $\alpha \in \Lambda$ で $z_0 \notin F_\alpha$ であり、かつ $z_0$ の任意の開近傍 $U \in \tau_Z$ に対して $\{\alpha \in \Lambda : F_\alpha \not\subseteq U\}$ が有限集合である。

## L-0569 [非形式検証済み/未着手] deps=['L-0005', 'L-0182', 'L-0184', 'L-0188', 'L-0194', 'L-0254', 'L-0272', 'L-0277', 'L-0281', 'L-0375', 'L-0397', 'L-0400', 'L-0446', 'L-0529', 'L-0559'] 証明: ledger/proofs/L-0569.md
仮定: ['すべての位相空間は Type 0 とする。', '(1) では (Y, τ_Y) は Proj.IsM3(Y) かつ cl_Y(Iso(Y)) = Y（後半の Φ ⇔ Ψ への接続でのみ [L-0400](2) または [L-0397] 仮定の [L-0446](2) を用いる）。', '(2)(3) では (Y, τ_Y) は Proj.IsM3(Y) ∧ cl_Y(A_H(Y)) = Y ∧ K_H(Y) ≠ ∅。', 'Classical.choice（(2i) での点 q の選択および [L-0182]・[L-0254]・[L-0277] 等の内部）。']
位相空間はすべて Type 0 とし、$\mathbb{N} := \{0, 1, 2, \dots\}$、部分空間位相は $\tau_S := \{O \cap S : O \in \tau_Y\}$、$\operatorname{Iso}(Y) := \{y \in Y : \{y\} \in \tau_Y\}$ とする。$A_H(Y), K_H(Y) := Y \setminus A_H(Y), C_{\mathrm{CP}}(Y), E_{\neg\mathrm{CP}}(Y) := Y \setminus C_{\mathrm{CP}}(Y)$ は `[L-0188]` の定義（`[L-0184]` と字義どおり一致）、`Proj.IsM3`・`Proj.IsM1` は `SPEC.md` §2.6・§2.4、強形 $\mathcal{S} := (\exists (Y, \tau_Y) : \mathrm{Type\ 0},\ \mathrm{Proj.IsM3}(Y) \land \operatorname{cl}_Y(\operatorname{Iso}(Y)) = Y \land A_H(Y) \subsetneq Y \land \forall p \in K_H(Y),\ \forall E \subseteq A_H(Y),\ \neg(p \in \operatorname{cl}_Y(E) \subseteq E \cup \{p\}))$ は `[L-0529]` の定義に従う（`[L-0529]` のうち `[L-0397]` 依存部分は不使用）。
1. **(疎 $K_{\mathrm{cl}}$ の自動成立と命題同値性)**：$(Y, \tau_Y)$ を Type 0 の $M_3$ 空間（`Proj.IsM3(Y)`）とし、$I := \operatorname{Iso}(Y)$、$K_{\mathrm{cl}} := \operatorname{cl}_Y(K_H(Y))$ とおく。もし $\operatorname{cl}_Y(I) = Y$ ならば、$I \subseteq C_{\mathrm{CP}}(Y) \subseteq A_H(Y)$、$\operatorname{cl}_Y(A_H(Y)) = Y$、$K_{\mathrm{cl}} \subseteq Y \setminus I$、および $\operatorname{int}_Y(K_{\mathrm{cl}}) = \emptyset$ が成り立つ。とくに $K_H(Y) \neq \emptyset$（なお仮定 $\operatorname{cl}_Y(I) = Y$ の下で強形 $\mathcal{S}$ の witness 空間であることは `[L-0529]`(1) および $A_H(Y) \subsetneq Y \iff K_H(Y) \neq \emptyset$ により $K_H(Y) \neq \emptyset$ と同値である）ならば、$Y$ は `[L-0194]`(3) のクラス (II) に属し、`[L-0272]`(1)(2) より $\operatorname{cl}_{K_{\mathrm{cl}}}(K_H(K_{\mathrm{cl}})) = K_{\mathrm{cl}} \neq \emptyset$ かつ $\neg\mathrm{Proj.IsM1}(K_{\mathrm{cl}})$ である。したがって命題
$$\Psi_{\mathrm{nd}} := \bigl(\forall (Y, \tau_Y) : \mathrm{Type\ 0},\ \mathrm{Proj.IsM3}(Y) \land \operatorname{cl}_Y(\operatorname{Iso}(Y)) = Y \land \operatorname{int}_Y(\operatorname{cl}_Y(K_H(Y))) = \emptyset \implies K_H(Y) = \emptyset\bigr)$$
は $\Psi := \bigl(\forall (Y, \tau_Y) : \mathrm{Type\ 0},\ \mathrm{Proj.IsM3}(Y) \land \operatorname{cl}_Y(\operatorname{Iso}(Y)) = Y \implies \mathrm{Proj.IsM1}(Y)\bigr)$ と無条件同値である（`[L-0529]`(2) より $\neg\mathcal{S}$ とも同値；さらに `[L-0400]`(2) または `[L-0397]` を仮定した `[L-0446]`(2) の下では主定理 $\Phi := (\forall (X, \tau) : \mathrm{Type\ 0},\ \mathrm{Proj.IsM3}(X) \implies \mathrm{Proj.IsM1}(X))$ と同値である）。
2. **(CP 痕跡破綻の明示的 witness と無限共通家族)**：$(Y, \tau_Y)$ を Type 0 の位相空間とし、$\mathrm{Proj.IsM3}(Y) \land \operatorname{cl}_Y(A_H(Y)) = Y \land K_H(Y) \neq \emptyset$ を満たすとする（(1) より強形 $\mathcal{S}$ を満たすすべての空間がこれを満たす）。このとき、任意の $p \in K_H(Y)$、$Y$ における $p$ の任意の単一 CP 閉近傍基 $\mathcal{B}_p$（`[L-0182]` より存在；閉集合の単一 CP 族で全 $B \in \mathcal{B}_p$ で $p \in \operatorname{int}_Y(B)$ かつ任意 $U \in \tau_Y$（$p \in U$）に対しある $B \in \mathcal{B}_p$ で $B \subseteq U$）、および任意の開近傍 $O \in \tau_Y$（$p \in O$）に対し、点 $q \in (K_H(Y) \cap O) \setminus \{p\}$ と無限部分族 $\mathcal{S}_q \subseteq \{B \in \mathcal{B}_p : B \subseteq O\}$ が存在し、$F_q := \bigcup \mathcal{S}_q$、$E_q := F_q \cap A_H(Y)$、$\mathcal{T}_q := \{\operatorname{cl}_Y(B \cap A_H(Y)) : B \in \mathcal{S}_q\}$ とおくと次が成り立つ：
- (2i) $F_q$ は $Y$ の閉集合で $F_q \subseteq O$、$E_q \subseteq A_H(Y) \cap O$、$\mathcal{T}_q$ は無限族、かつ $q \in \operatorname{cl}_Y(E_q) \setminus \bigcup \mathcal{T}_q \subseteq \operatorname{cl}_Y(E_q) \setminus E_q \subseteq K_H(Y) \cap O$。
- (2ii) すべての $B \in \mathcal{S}_q$ に対し、$p \in \operatorname{int}_Y(B) \subseteq \operatorname{cl}_Y(\operatorname{int}_Y(B)) \subseteq \operatorname{cl}_Y(B \cap A_H(Y)) \subseteq B \subseteq O$ および $q \in (B \setminus \operatorname{cl}_Y(B \cap A_H(Y))) \cap K_H(Y) \cap O$ が成り立つ。とくに $W_B := Y \setminus \operatorname{cl}_Y(B \cap A_H(Y)) \in \tau_Y$ は $q$ の開近傍であり、$W_B \cap B$ は $B$ の空でない相対開集合であって $W_B \cap B \subseteq K_H(Y) \cap O$（$A_H(Y)$ および $\operatorname{cl}_Y(\operatorname{int}_Y(B))$ と互いに素）を満たす。
- (2iii) とくに、任意の $p \in K_H(Y)$ とその任意の単一 CP 閉近傍基 $\mathcal{B}_p$ に対し、
$$p \in \operatorname{cl}_Y\Bigl((K_H(Y) \setminus \{p\}) \cap \bigcup_{B \in \mathcal{B}_p} \bigl(B \setminus \operatorname{cl}_Y(B \cap A_H(Y))\bigr)\Bigr) \subseteq \operatorname{cl}_Y\Bigl((K_H(Y) \setminus \{p\}) \cap \bigcup_{B \in \mathcal{B}_p} \bigl(B \setminus \operatorname{cl}_Y(\operatorname{int}_Y(B))\bigr)\Bigr).$$
3. **($K_{\mathrm{cl}}$ 内の $A_H = \emptyset$ 閉核被覆構造)**：(2) と同じ仮定の下で、任意の $p \in K_H(Y)$ に対し、$Y$ の閉集合 $F_p$ が存在して $p \in F_p \subseteq K_H(Y) \subseteq K_{\mathrm{cl}}$、$(F_p, \tau_{F_p})$ は空でない $M_3$ 空間、かつ $A_H(F_p) = \emptyset$（同値に $K_H(F_p) = F_p$）を満たす（とくに $K_H(Y) = \bigcup_{p \in K_H(Y)} F_p$）。各 $F_p$ は孤立点を持たず、`[L-0559]`(2)(3) のすべての除外条件（(2a), (2b), (2c), (3a), (3b), (3c), (3d)）を満たす。

## L-0570 [非形式検証済み/未着手] deps=['L-0002', 'L-0005', 'L-0188', 'L-0272', 'L-0281', 'L-0357', 'L-0370', 'L-0397', 'L-0432', 'L-0433', 'L-0435', 'L-0438', 'L-0439', 'L-0558', 'L-0559'] 証明: ledger/proofs/L-0570.md
仮定: ['すべての位相空間は Type 0 とする。', '(1) では (F, τ_F) は空でない Proj.IsM3(F) 空間。', '(2) では (Y, τ_Y) は Proj.IsM3(Y) 空間、p ∈ K_H(Y)、U ∈ τ_Y（p ∈ U）。', 'Classical.choice（(1c) の (e5) での点列選択および引用補題内部）。', '[標準: 距離空間の開球族は可算開近傍基]（(1c) の (e6) で使用）。']
位相空間はすべて Type 0 とし、$\mathbb{N} := \{0, 1, 2, \dots\}$、部分空間位相は $\tau_S := \{O \cap S : O \in \tau_Y\}$、$\operatorname{Iso}(Z) := \{z \in Z : \{z\} \in \tau_Z\}$ とする。$A_H, K_H, C_{\mathrm{CP}}$ は `[L-0188]` の定義、`Proj.IsM3`・`Proj.IsM1` は `SPEC.md` §2.6・§2.4、性質 (P) は `[L-0370]` の定義、クラス $\mathcal{E}$ は `[L-0559]` の定義（(e1), (e2), (e3), (e4), (e5), (e6), (e7)）に従う。
1. **(非孤立部分空間 $F$ に対する混在可算閉和除外)**：$(F, \tau_F)$ を空でない Type 0 の $M_3$ 空間（とくに、孤立点全体が稠密な Type 0 の $M_3$ 空間 $(Z, \tau_Z)$ において $F := Z \setminus \operatorname{Iso}(Z) \neq \emptyset$ とおいたもの）とする。次のいずれかが成り立つならば、`Proj.IsM1(F)` および $K_H(F) = \emptyset$（すなわち $A_H(F) = F \neq \emptyset$）が成り立つ（したがって $A_H(F) = \emptyset$ とは矛盾する）：
- (1a) $F$ が、$F$ で局所有限な閉集合族 $\mathcal{F}$（とくに $F = F_0 \cup F_1$ の有限和）で被覆され、各 $M \in \mathcal{F}$ が部分空間として `Proj.IsM1(M)` を満たす（`[L-0397]`・`[L-0435]` 非依存）。
- (1b) $F = \bigcup_{k \in \mathbb{N}} F_k$ であって、各 $F_k$ が $F$ の閉集合（$F_k = \emptyset$ を許す）かつ部分空間として `Proj.IsM1(F_k)` を満たす（`[L-0397]` 非依存）。
- (1c) $F = \bigcup_{k \in \mathbb{N}} F_k$ であって、各 $F_k$ が $F$ の閉集合（$F_k = \emptyset$ を許す）かつ部分空間として (i) `Proj.IsM1(F_k)`、(ii) 性質 (P)、(iii) クラス $\mathcal{E}$ のいずれか（$k$ ごとに異なってよい）を満たす。
2. **($K_{\mathrm{cl}} \cap U$ に対する無遺伝仮定の拡張除外)**：$(Y, \tau_Y)$ を Type 0 の $M_3$ 空間、$p \in K_H(Y)$、$U \in \tau_Y$（$p \in U$）とし、$S_{\mathrm{cl}} := \operatorname{cl}_Y(K_H(Y)) \cap U$ に部分空間位相を入れる。このとき $S_{\mathrm{cl}} \neq \emptyset$、$\mathrm{Proj.IsM3}(S_{\mathrm{cl}})$、かつ $\neg\mathrm{Proj.IsM1}(S_{\mathrm{cl}})$ である。したがって $S_{\mathrm{cl}}$ は、(1a) の局所有限閉 $M_1$ 被覆、(1b) の可算閉 $M_1$ 和、(1c) の可算閉 $\mathrm{M_1} \cup \mathrm{(P)} \cup \mathcal{E}$ 和のいずれでも表せない（`M_1` や `(P)` の閉部分空間への遺伝性は一切用いない）。

## L-0571 [非形式検証済み/未着手] deps=['L-0002', 'L-0005', 'L-0013', 'L-0188', 'L-0232', 'L-0265', 'L-0557', 'L-0558', 'L-0559'] 証明: ledger/proofs/L-0571.md
仮定: ['すべての位相空間は Type 0 とする。', '(2) では (L, τ_L) は空でない Proj.IsM3(L) 空間で A_H(L) = ∅。', '(3) では (Y, τ_Y) は Proj.IsM3(Y) 空間、U ∈ τ_Y；ケース (i) では E ⊆ A_H(Y)、H := cl_Y(E) ∖ E、H ⊆ K_H(Y)、S := H ∩ U ≠ ∅；ケース (ii) では S := K_H(Y) ∩ U ≠ ∅。', 'Classical.choice（(1b) の正則性・再帰選択）。', '[標準: 距離空間の開球族は可算開近傍基]（(2a) で使用）。']
位相空間はすべて Type 0 とし、$\mathbb{N} := \{0, 1, 2, \dots\}$、部分空間位相は $\tau_S := \{O \cap S : O \in \tau_Y\}$ とする。Čech 完備・局所コンパクトは `[L-0558]` の定義、Baire 空間は `[L-0232]` の定義、$A_H, K_H$ は `[L-0188]` の定義に従う。位相空間 $(Z, \tau_Z)$ が **完備距離化可能**であるとは、$\tau_Z$ を誘導する距離関数 $d : Z \times Z \to [0, \infty)$（標準の距離公理：非負性・非退化性・対称性・三角不等式を満たす）が存在して、$(Z, d)$ の任意の Cauchy 列が $Z$ のある点に収束することをいう（$Z = \emptyset$ は空に完備距離化可能）。このとき次が成り立つ：
1. **(Baire 性の開遺伝と 3 クラスの Baire 性)**：
- (1a) Baire 空間の任意の開部分空間は Baire 空間である。
- (1b) 任意の Čech 完備空間、任意の局所コンパクト Hausdorff 空間、および任意の完備距離化可能空間は Baire 空間である。さらに完備距離化可能性は任意の閉部分空間に遺伝する。
2. **($A_H(L) = \emptyset$ な空でない $M_3$ 空間での除外)**：$(L, \tau_L)$ を空でない Type 0 の $M_3$ 空間とし、$A_H(L) = \emptyset$ とする。このとき：
- (2a) $L$ の任意の距離化可能部分空間 $M \subseteq L$ について $\operatorname{int}_L(M) = \emptyset$ である。
- (2b) $L = \bigcup_{n \in \mathbb{N}} M_n$ であって、各 $M_n \subseteq L$ が部分空間として距離化可能かつ $L$ の $F_\sigma$ 集合（とくに各 $M_n$ が $L$ で局所閉、すなわちある $U_n \in \tau_L$ と $L$-閉集合 $K_n$ で $M_n = U_n \cap K_n$ となるもの）であるという表示は存在しない。
- (2c) $L$ の任意の Baire 部分空間 $M \subseteq L$（とくに任意の Čech 完備・局所コンパクト Hausdorff・完備距離化可能部分空間）について $\operatorname{int}_L(\operatorname{cl}_L(M)) = \emptyset$（疎）である。したがって $L$ は、$L$ で局所有限な（とくに有限個の）Baire 部分空間の族 $\{M_\alpha\}_{\alpha \in \Gamma}$（各 $M_\alpha$ の $L$-閉性は仮定しない）では被覆できない。
3. **($H \cap U$ および $K_H(Y) \cap U$ への系)**：$(Y, \tau_Y)$ を Type 0 の $M_3$ 空間、$U \in \tau_Y$ とし、$S$ は (i) $E \subseteq A_H(Y)$、$H := \operatorname{cl}_Y(E) \setminus E$ とおいて $H \subseteq K_H(Y)$ を仮定し、$S := H \cap U \neq \emptyset$、または (ii) $S := K_H(Y) \cap U \neq \emptyset$ のいずれかとする。このとき：
- (3a) $S = \bigcup_{n \in \mathbb{N}} M_n$ であって各 $M_n \subseteq S$ が距離化可能かつ $S$ の $F_\sigma$ 集合（とくに $S$ で局所閉）であるという表示は存在しない。
- (3b) $S$ は、$S$ で局所有限な（とくに有限個の）部分空間族 $\{M_\alpha\}_{\alpha \in \Gamma}$（各 $M_\alpha$ の $S$-閉性は仮定しない）であって各 $M_\alpha$ が Čech 完備・局所コンパクト Hausdorff・完備距離化可能のいずれか（$\alpha$ ごとに異なってよい）を満たすものでは被覆できない。

## L-0564 [非形式検証済み/未着手] deps=[] 証明: ledger/proofs/L-0564.md
仮定: ['$(Z, \\tau_Z), (Y, \\tau_Y)$ は Type 0 の任意の位相空間（空空間を許す）。', '$f : Z \\to Y$ は閉連続全射。', '$(Z, \\tau_Z)$ は WAP（主張文の定義）。']
位相空間 $(X, \tau)$ が **WAP** であるとは、$X$ で閉でない任意の部分集合 $A \subseteq X$ に対し、点 $p \in \operatorname{cl}_X(A) \setminus A$ と部分集合 $F \subseteq A$ が存在して $\operatorname{cl}_X(F) = F \cup \{p\}$ を満たすことをいう。いま $(Z, \tau_Z), (Y, \tau_Y) : \mathrm{Type\ 0}$（空空間を許す）を位相空間、$f : Z \to Y$ を閉連続全射とする。もし $(Z, \tau_Z)$ が WAP であるならば、$(Y, \tau_Y)$ も WAP である。（$T_1$ 性・`Proj.IsM3`・繊維のコンパクト性／既約性／離散性・選択公理はいずれも不要。）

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

## L-0567 [非形式検証済み/未着手] deps=['L-0002', 'L-0006', 'L-0158', 'L-0188', 'L-0281'] 証明: ledger/proofs/L-0567.md
仮定: ['$(Z, \\tau_Z), (Y, \\tau_Y)$ は Type 0 の位相空間（空空間を許す）。', '`Proj.IsM1(Z)` かつ $f : Z \\to Y$ は閉連続全射。', '(1) ではさらに $f$ は開写像。', "`Classical.choice`（任意部分族 $\\mathcal{O}' \\subseteq \\mathcal{O}_n$ の代表 $B_O$ 選択および `[L-0158]` 経由）。"]
$(Z, \tau_Z), (Y, \tau_Y) : \mathrm{Type\ 0}$（空空間を許す）を位相空間、`Proj.IsM1(Z)`、$f : Z \to Y$ を閉連続全射とする。
1. （大域版）もし $f$ がさらに**開写像**（任意の $U \in \tau_Z$ に対し $f(U) \in \tau_Y$）であるならば、`Proj.IsM3(Y)`、`Proj.IsM1(Y)`、および $K_H(Y) = \emptyset$（`[L-0188]`）が成り立つ。
2. （局所版）$O_{\mathrm{open}}(f) := \{y \in Y : \exists W \in \tau_Y,\ y \in W \land f|_{f^{-1}(W)} : (f^{-1}(W), \tau_{f^{-1}(W)}) \to (W, \tau_W)\text{ は開写像}\}$ と定めると、$O_{\mathrm{open}}(f) \subseteq C_{\mathrm{CP}}(Y) \subseteq A_H(Y)$（`[L-0188]` の定義）であり、したがって $K_H(Y) \subseteq Y \setminus O_{\mathrm{open}}(f)$ が成り立つ。
（`[L-0397]` に依存しない。また繊維のコンパクト性・既約性・離散性を一切仮定しない。）

## X-0217 行き止まり
決定的（方向全体を閉じる）：Type 0 の M_3 空間 Z からの閉連続全射 f : Z → Y において、f(⋃_{n ∈ ℕ} F_n) = Y を満たす閉部分空間列 (F_n)_{n ∈ ℕ}（各 F_n は WAP・逐次・Fréchet–Urysohn・k-空間・第一可算のいずれか）が存在する場合、繊維の非離散性・非コンパクト性を問わず Proj.IsM3(Y) ∧ Proj.IsM1(Y) ∧ K_H(Y) = ∅ となるため、非 M_1 閉連続全射像（K_H(Y) ≠ ∅）の反例源にはならない。とくに B × ℕ（および全第一可算 M_3 空間）、CW ハリネズミ W_I（任意無限 I）、W_I × K（任意コンパクト M_3 空間 K）、W_I × ℝ、W_ω × W_ω、接着空間 Z_adj、Y_0 := Y(ℝ, ℚ, 𝒩_ℚ)、および任意 σ-閉 WAP/逐次/Fréchet–Urysohn/k/第一可算 M_2 空間 X 上の Z_0(X)（[L-0108]）はすべて除外される。
反例/理由: 非存在定理：閉連続全射による WAP 保存（[L-0564], [L-0565]）と [L-0433], [L-0436](2), [L-0281](1) により常に Proj.IsM1(Y) ∧ K_H(Y) = ∅ が従う（[L-0566], [L-0568]）。

## X-0218 行き止まり
決定的（方向全体を閉じる）：Proj.IsM1(Z) からの開閉連続全射 f : Z → Y（繊維任意）、および M_0 空間 Z の互いに素な非空 clopen 集合族 {U_α} を各 1 点に潰す閉商 q : Z → Y（補集合上は単元繊維）からは、Proj.IsM3(Y) ∧ K_H(Y) ≠ ∅ なる空間は決して得られない（後者は q が自動的に開写像となり Y は再び M_0 空間となる）。
反例/理由: 非存在定理：開閉連続全射は σ-CP 開基を直接保存し Proj.IsM1(Y) ∧ K_H(Y) = ∅（[L-0567]）；互いに素な clopen 族縮約閉商は q^{-1}(q(V)) = V ∪ ⋃{U_α : U_α ∩ V ≠ ∅} ∈ τ_Z より開写像となり、q^#(B) の clopen CP 族と [L-0035] の孤立点族により M_0 を保存する（R47-P3/D-L7）。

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

## X-0224 行き止まり
個別の例：稠密部分集合 $D$ と補集合 $K = Y_0 \setminus D$ を持つ $T_3$（$M_3$）空間 $Y_0$ において、1 つの固定した単一 CP 閉近傍基 $\mathcal{B}_p$ が `[L-0569]`(2) と同形の破綻 witness $(q, \mathcal{S}_q)$（$q \in \operatorname{cl}(E_q) \setminus \bigcup \mathcal{T}_q$, $W_B \cap B \subseteq K$, $W_B \cap \operatorname{cl}(\operatorname{int}(B)) = \emptyset$）および非入れ子列 $a_k \in (B_k \cap D) \setminus \bigcup_{j < k} B_j$ を持てば、$p \notin C_{\mathrm{CP}}(Y_0)$（または $K_H(Y_0) \neq \emptyset$）が従う。
反例/理由: $Y_0 := \mathbb{R}^2$（Euclid 位相）、$p := (0, 0)$、$D := \mathbb{R}^2 \setminus (\mathbb{R} \times \{0\})$、$K := \mathbb{R} \times \{0\}$、および $B_{n, m} := \overline{B(0, 1/n)} \cup \{(x, x/m) : 0 \le x \le 2/n\} \cup ([0, 2/n] \times \{0\})$（$n, m \ge 1$）からなる族 $\mathcal{B}_p := \{B_{n, m} : n, m \ge 1\}$。

