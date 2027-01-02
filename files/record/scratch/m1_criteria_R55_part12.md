# M_1 判定に関わる一般の補題（R55 part12）
（主張は全文。索引は m1_criteria_R55_index.md）

## L-0556 [非形式検証済み/未着手]
(X, τ_X) を Type 0 の正則空間（SPEC.md §2.1：T_1 は仮定せず、任意の x ∈ X と任意の W ∈ τ_X（x ∈ W）に対し x ∈ U ⊆ cl_X(U) ⊆ W なる U ∈ τ_X が存在すること；X = ∅ を許す）、I : Type 0（I = ∅ を許す）、Φ : τ_X → 𝒫(I) を単調写像（[L-0553] の (P1)）とし、各 x ∈ X に対して集合族 𝒥_x ⊆ 𝒫(I) が次の 6 条件を満たすとする：(J1) ∅ ∈ 𝒥_x；(J2) ∀ A, B ⊆ I, (A ⊆ B ∧ B ∈ 𝒥_x ⇒ A ∈ 𝒥_x)；(J3) ∀ A, B ∈ 𝒥_x, A ∪ B ∈ 𝒥_x；(J4) ∀ U ∈ τ_X, (x ∈ U ⇒ Φ(U) ∉ 𝒥_x)；(J5) 局所整合性：∀ N ∈ 𝒥_x, ∃ U_0 ∈ τ_X, (x ∈ U_0 ∧ ∀ x' ∈ U_0, ∃ V ∈ τ_X, (x' ∈ V ∧ Φ(V) ∩ N ∈ 𝒥_{x'}))；(P2-x) ∀ U_1, U_2 ∈ τ_X, (U_1 ∩ U_2 = ∅ ⇒ Φ(U_1) ∩ Φ(U_2) ∈ 𝒥_x)。Z := (X × {0}) ∪ (I × {1}) ∈ Type 0 と W_Φ(U, N) := (U × {0}) ∪ ((Φ(U) ∖ N) × {1}) は [L-0553] の通りとし、τ_pt := {O ⊆ Z : ∀ (x, 0) ∈ O, ∃ U ∈ τ_X, ∃ N ∈ 𝒥_x, (x ∈ U ∧ W_Φ(U, N) ⊆ O)}、𝒥_glob := {E ⊆ I : ∀ x ∈ X, ∃ U ∈ τ_X, (x ∈ U ∧ Φ(U) ∩ E ∈ 𝒥_x)} と定める。このとき次が成り立つ：(a) 𝒥_glob は [L-0553] の (I1)〜(I4)・(P1)・(P2) を満たし、かつ (𝒥_glob)̂_Φ = 𝒥_glob。(b) τ_pt = τ_Φ(X, I, Φ, 𝒥_glob)（したがって [L-0553](c) より τ_pt は Z 上の位相をなし、[L-0553] と [L-0555] がそのまま適用できる）。(c) とくに Z_pt := (Z, τ_pt) が Proj.IsM3(Z_pt) かつ Proj.IsM1(X) を満たすならば、Proj.IsM1(Z_pt) ∧ K_H(Z_pt) = ∅ ∧ A_H(Z_pt) = Z である（A_H, K_H は [L-0188] の定義）。

## L-0557 [非形式検証済み/未着手]
位相空間は Type 0 とし、部分空間位相は $\tau_S := \{O \cap S : O \in \tau_Y\}$、$M_3$ 空間（`Proj.IsM3`）と $M_1$ 空間（`Proj.IsM1`）は `SPEC.md` §2.6・§2.4、$A_H(Z)$ および $K_H(Z) := Z \setminus A_H(Z)$ は `[L-0188]`（`[L-0184]` と字義どおり一致）の定義とする。$(Y, \tau_Y)$ を Type 0 の $M_3$ 空間（$Y = \emptyset$ を許す）とする。
1. $E \subseteq A_H(Y)$ とし、$H := \operatorname{cl}_Y(E) \setminus E \subseteq K_H(Y)$ とおく。このとき、任意の $s \in H$ に対し、部分集合 $F \subseteq H$ が存在して、$F$ は $Y$ の閉集合、$s \in F$、部分空間 $(F, \tau_F)$ は空でない $M_3$ 空間、かつ $A_H(F) = \emptyset$（同値に $K_H(F) = F$）を満たす（$Y = \emptyset$ や $H = \emptyset$ のときは空に真）。
2. $p \in K_H(Y)$ および $U \in \tau_Y$（$p \in U$）とする。このとき次が成り立つ：
- (2a) 部分集合 $C \subseteq K_H(Y) \cap U$ が存在して、$C$ は $Y$ の閉集合（したがって $K_H(Y) \cap U$ および $\operatorname{cl}_Y(K_H(Y)) \cap U$ の閉集合）、$p \in C$、$(C, \tau_C)$ は空でない $M_3$ 空間、かつ $p \in K_H(C)$（とくに $K_H(C) \neq \emptyset$ かつ $\neg\mathrm{Proj.IsM1}(C)$）を満たす。
- (2b) 部分空間 $L \subseteq K_H(Y) \cap U$ が存在して、$p \in L$、$(L, \tau_L)$ は空でない $M_3$ 空間、かつ $A_H(L) = \emptyset$（同値に $K_H(L) = L$）を満たす。さらに $p \in \operatorname{cl}_Y(A_H(Y))$ のときは $L$ を $K_H(Y) \cap U$ の閉集合にとることができ、$p \notin \operatorname{cl}_Y(A_H(Y))$ のときは $L$ を $Y$ の開集合（したがって $K_H(Y) \cap U$ の開集合）にとることができる。

## L-0559 [非形式検証済み/未着手]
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

## L-0567 [非形式検証済み/未着手]
$(Z, \tau_Z), (Y, \tau_Y) : \mathrm{Type\ 0}$（空空間を許す）を位相空間、`Proj.IsM1(Z)`、$f : Z \to Y$ を閉連続全射とする。
1. （大域版）もし $f$ がさらに**開写像**（任意の $U \in \tau_Z$ に対し $f(U) \in \tau_Y$）であるならば、`Proj.IsM3(Y)`、`Proj.IsM1(Y)`、および $K_H(Y) = \emptyset$（`[L-0188]`）が成り立つ。
2. （局所版）$O_{\mathrm{open}}(f) := \{y \in Y : \exists W \in \tau_Y,\ y \in W \land f|_{f^{-1}(W)} : (f^{-1}(W), \tau_{f^{-1}(W)}) \to (W, \tau_W)\text{ は開写像}\}$ と定めると、$O_{\mathrm{open}}(f) \subseteq C_{\mathrm{CP}}(Y) \subseteq A_H(Y)$（`[L-0188]` の定義）であり、したがって $K_H(Y) \subseteq Y \setminus O_{\mathrm{open}}(f)$ が成り立つ。
（`[L-0397]` に依存しない。また繊維のコンパクト性・既約性・離散性を一切仮定しない。）

## L-0570 [非形式検証済み/未着手]
位相空間はすべて Type 0 とし、$\mathbb{N} := \{0, 1, 2, \dots\}$、部分空間位相は $\tau_S := \{O \cap S : O \in \tau_Y\}$、$\operatorname{Iso}(Z) := \{z \in Z : \{z\} \in \tau_Z\}$ とする。$A_H, K_H, C_{\mathrm{CP}}$ は `[L-0188]` の定義、`Proj.IsM3`・`Proj.IsM1` は `SPEC.md` §2.6・§2.4、性質 (P) は `[L-0370]` の定義、クラス $\mathcal{E}$ は `[L-0559]` の定義（(e1), (e2), (e3), (e4), (e5), (e6), (e7)）に従う。
1. **(非孤立部分空間 $F$ に対する混在可算閉和除外)**：$(F, \tau_F)$ を空でない Type 0 の $M_3$ 空間（とくに、孤立点全体が稠密な Type 0 の $M_3$ 空間 $(Z, \tau_Z)$ において $F := Z \setminus \operatorname{Iso}(Z) \neq \emptyset$ とおいたもの）とする。次のいずれかが成り立つならば、`Proj.IsM1(F)` および $K_H(F) = \emptyset$（すなわち $A_H(F) = F \neq \emptyset$）が成り立つ（したがって $A_H(F) = \emptyset$ とは矛盾する）：
- (1a) $F$ が、$F$ で局所有限な閉集合族 $\mathcal{F}$（とくに $F = F_0 \cup F_1$ の有限和）で被覆され、各 $M \in \mathcal{F}$ が部分空間として `Proj.IsM1(M)` を満たす（`[L-0397]`・`[L-0435]` 非依存）。
- (1b) $F = \bigcup_{k \in \mathbb{N}} F_k$ であって、各 $F_k$ が $F$ の閉集合（$F_k = \emptyset$ を許す）かつ部分空間として `Proj.IsM1(F_k)` を満たす（`[L-0397]` 非依存）。
- (1c) $F = \bigcup_{k \in \mathbb{N}} F_k$ であって、各 $F_k$ が $F$ の閉集合（$F_k = \emptyset$ を許す）かつ部分空間として (i) `Proj.IsM1(F_k)`、(ii) 性質 (P)、(iii) クラス $\mathcal{E}$ のいずれか（$k$ ごとに異なってよい）を満たす。
2. **($K_{\mathrm{cl}} \cap U$ に対する無遺伝仮定の拡張除外)**：$(Y, \tau_Y)$ を Type 0 の $M_3$ 空間、$p \in K_H(Y)$、$U \in \tau_Y$（$p \in U$）とし、$S_{\mathrm{cl}} := \operatorname{cl}_Y(K_H(Y)) \cap U$ に部分空間位相を入れる。このとき $S_{\mathrm{cl}} \neq \emptyset$、$\mathrm{Proj.IsM3}(S_{\mathrm{cl}})$、かつ $\neg\mathrm{Proj.IsM1}(S_{\mathrm{cl}})$ である。したがって $S_{\mathrm{cl}}$ は、(1a) の局所有限閉 $M_1$ 被覆、(1b) の可算閉 $M_1$ 和、(1c) の可算閉 $\mathrm{M_1} \cup \mathrm{(P)} \cup \mathcal{E}$ 和のいずれでも表せない（`M_1` や `(P)` の閉部分空間への遺伝性は一切用いない）。

## L-0578 [非形式検証済み/形式検証済み]
$(Z, \tau_Z)$ および $(W, \tau_W)$ を Type 0 の位相空間（空空間を許す）とし、`Proj.IsM1(Z)`（`SPEC.md` §2.4）とする。
1. 任意の開部分空間 $U \in \tau_Z$（部分空間位相 $\tau_U := \{V \cap U : V \in \tau_Z\}$）は `Proj.IsM1(U)` を満たす。
2. $h : Z \to W$ が位相同型（連続全単射で逆写像も連続）であるならば `Proj.IsM1(W)` が成り立つ。

## L-0579 [非形式検証済み/未着手]
$(Z, \tau_Z), (Y, \tau_Y)$ を Type 0 の位相空間（空空間を許す）、`Proj.IsM1(Z)`、$f : Z \to Y$ を閉連続全射とする。$A_H, K_H, C_{\mathrm{CP}}$ は `[L-0188]` の定義、`Proj.IsM3`・`Proj.IsM1` は `SPEC.md` §2.6・§2.4、$\sigma$-離散（高々可算個の離散部分空間の和）は `[L-0266]` の定義に従い、部分集合 $S \subseteq Y$ が **散在**であるとは任意の空でない部分集合 $T \subseteq S$ が $T$ の部分空間位相における孤立点を持つことをいう。
$$E_f := \{y \in Y : |f^{-1}(\{y\})| \ge 2\},\quad H_f := \operatorname{cl}_Y(E_f),\quad H_f' := \{y \in H_f : y \in \operatorname{cl}_Y(H_f \setminus \{y\})\},$$
および $N_{\mathrm{open}}(f) := Y \setminus O_{\mathrm{open}}(f)$（ここで $O_{\mathrm{open}}(f)$ は `[L-0567]`(2) の局所開域）と定める。このとき次が成り立つ（直接引用した主張には `[L-0397]` は含まれない）：
1. `Proj.IsM3(Y)` であり、とくに $(Y, \tau_Y)$ は $T_3$ 空間である。
2. $H_f \setminus H_f' \subseteq C_{\mathrm{CP}}(Y) \subseteq A_H(Y)$ であり、したがって $K_H(Y) \subseteq N_{\mathrm{open}}(f) \cap H_f'$ が成り立つ。
3. もし $K_H(Y) \neq \emptyset$ ならば、$K_H(Y)$ は部分空間として孤立点を持たず、さらに $K_H(Y) \cap O \neq \emptyset$ を満たす任意の開集合 $O \in \tau_Y$ に対して $K_H(Y) \cap O$ は $\sigma$-離散でない（とくに非可算である）。
4. もし $N_{\mathrm{open}}(f) \cap H_f'$ が $\sigma$-離散であるか、または散在であるならば、`Proj.IsM1(Y)` かつ $K_H(Y) = \emptyset$ が成り立つ。

## L-0580 [非形式検証済み/未着手]
$(Z, \tau_Z)$ を Type 0 の $M_1$ 空間（`Proj.IsM1(Z)`、空空間を許す）、$\Lambda : \mathrm{Type\ 0}$ を任意の添字集合（空・有限・可算無限・非可算を許す）、$\mathcal{F} = \{F_\alpha\}_{\alpha \in \Lambda}$ を $Z$ の互いに素（$\alpha \neq \beta \implies F_\alpha \cap F_\beta = \emptyset$）な非空閉集合族とする。$Z$ 上の同値関係 $\sim$ を $z \sim z' \iff (z = z') \lor (\exists \alpha \in \Lambda,\ z, z' \in F_\alpha)$ で定め、商空間 $Y := Z / {\sim}$（商位相 $\tau_Y := \{W \subseteq Y : q^{-1}(W) \in \tau_Z\}$、標準全射 $q : Z \to Y$）および各 $\alpha \in \Lambda$ に対する像点 $p_\alpha := q(z)$（$z \in F_\alpha$、非空性・同値性より一意）とおく。次のいずれかが成り立つならば、$q : Z \to Y$ は閉連続全射であり、かつ `Proj.IsM3(Y)`、`Proj.IsM1(Y)`、および $K_H(Y) = \emptyset$（`[L-0188]`）が成り立つ（直接引用した主張には `[L-0397]` は含まれない）：
- **(a)（閉包保存閉族縮約）** 族 $\mathcal{F} = \{F_\alpha\}_{\alpha \in \Lambda}$ が $Z$ で閉包保存である（任意の部分集合 $S \subseteq \Lambda$ に対し $\operatorname{cl}_Z(\bigcup_{\alpha \in S} F_\alpha) = \bigcup_{\alpha \in S} \operatorname{cl}_Z(F_\alpha)$；とくに $\mathcal{F}$ が局所有限または離散である場合を含む）。
- **(b)（1 点消滅閉族縮約）** 点 $z_0 \in Z$ が存在して、すべての $\alpha \in \Lambda$ で $z_0 \notin F_\alpha$ であり、かつ $z_0$ の任意の開近傍 $U \in \tau_Z$ に対して $\{\alpha \in \Lambda : F_\alpha \not\subseteq U\}$ が有限集合である。

## L-0581 [非形式検証済み/未着手]
(Z, τ_Z) : Type 0（空空間を許す）を M_0 空間（SPEC.md §2.1 の T_3 空間であって、clopen 集合のみからなる σ-CP 開基 ℬ = ⋃_{n ∈ ℕ} ℬ_n を持つ空間）とする。{U_α}_{α ∈ A}（A : Type 0、空集合を許す）を Z の互いに素な非空 clopen 集合族とし、R := Z ∖ ⋃_{α ∈ A} U_α とおく。各 U_α を相異なる新点 d_α ∉ R へ潰し R 上は恒等となる台集合 Y := R ∪ {d_α : α ∈ A} 上の全射 q : Z → Y に商位相 τ_Y := {W ⊆ Y : q^{-1}(W) ∈ τ_Z} を入れる。もし q が閉写像であるならば、q は開閉連続全射であり、(Y, τ_Y) は再び M_0 空間（特に Proj.IsM3(Y)、Proj.IsM1(Y)、かつ K_H(Y) = ∅［K_H は [L-0188] の定義、Proj.IsM1/Proj.IsM3 は SPEC.md §2.4・§2.6］）である。

## L-0591 [非形式検証済み/未着手]
(Y, τ_Y) を Type 0 の M_3 空間（Proj.IsM3(Y)、空空間を許す）、S ⊆ Y を K_H(Y) ⊆ S（[L-0188] の定義）を満たす任意の部分集合とする（とくに、Proj.IsM1(Z) なる Type 0 空間 Z からの閉連続全射 f : Z → Y に対しては、[L-0579](1)(2) および [L-0590](3) より S := S_f := N_open(f) ∩ H_f' をとれる）。Čech 完備・局所コンパクトは [L-0558]、完備距離化可能は [L-0571]、局所有限は各点 y ∈ S が有限個の α ∈ Γ の M_α としか交わらない S-開近傍を持つことの定義による。次のいずれかが成り立つならば、Proj.IsM1(Y) かつ K_H(Y) = ∅ である：
- (a) S が、S で局所有限な部分空間族 {M_α}_{α ∈ Γ}（Γ : Type 0、各 M_α ⊆ S の S-閉性は仮定しない）で被覆され（S = ⋃_{α ∈ Γ} M_α）、各 M_α（Y からの部分空間位相 τ_{M_α}）が Čech 完備・局所コンパクト Hausdorff・完備距離化可能のいずれか（α ごとに異なってよい）を満たす。
- (b) S が、Y で局所有限な Y-閉集合族 ℱ（濃度は任意、空族を許す）で被覆され（S ⊆ ⋃ ℱ）、各 F ∈ ℱ が部分空間として Proj.IsM1(F) を満たす。

## L-0593 [非形式検証済み/未着手]
$(L, \tau_L)$ を空でない `Type 0` の $M_3$ 空間（`Proj.IsM3(L)`）とし、$A_H(L) = \emptyset$（すなわち $K_H(L) = L \neq \emptyset$；`[L-0188]` の定義）とする。また $\mathbb{N} := \{0, 1, 2, \dots\}$、部分空間位相は $\tau_S := \{O \cap S : O \in \tau_L\}$、クラス $\mathcal{E}$ は `[L-0559]` の定義（(e1) WAP, (e2) 逐次, (e3) Fréchet–Urysohn, (e4) $k$-空間, (e5) 第一可算, (e6) 距離化可能, (e7) 可算コンパクトまたは擬コンパクト）、局所クラス $\mathcal{E}$・局所有限は `[L-0584]` の定義、局所コンパクト・Čech 完備は `[L-0558]` の定義、完備距離化可能は `[L-0571]` の定義、疎閉集合・Baire 空間は `[L-0232]` の定義に従う。このとき次が成り立つ：
1. （$L$-局所有限 Baire 族の閉包和の疎性）$\{N_\beta\}_{\beta \in \Delta}$（$\Delta : \mathrm{Type\ 0}$、$\Delta = \emptyset$ および $N_\beta = \emptyset$ を許す）を $L$ で局所有限な部分空間族（各 $N_\beta \subseteq L$ の $L$-閉性・$F_\sigma$ 性・クラス $\mathcal{E}$ 性は仮定しない）とし、すべての $\beta \in \Delta$ について $N_\beta$ が Baire 空間であるとする。このとき $K := \bigcup_{\beta \in \Delta} \operatorname{cl}_L(N_\beta)$ は $L$ の疎閉集合（$\operatorname{cl}_L(K) = K$ かつ $\operatorname{int}_L(K) = \emptyset$）であり、$V := L \setminus K \in \tau_L$ は空でない稠密開集合であって `Proj.IsM3(V)` および $A_H(V) = \emptyset$（すなわち $K_H(V) = V \neq \emptyset$）を満たす。
2. （混在被覆の統一除外）$L$ は次の形 $L = F_1 \cup F_2 \cup M$ のいかなる表示も持たない：
   - (i) $F_1 = \bigcup_{n \in \mathbb{N}} \bigcup_{\alpha \in \Gamma_n} M_{n, \alpha}$（各 $\Gamma_n : \mathrm{Type\ 0}$、$\Gamma_n = \emptyset$ および $M_{n, \alpha} = \emptyset$ を許す）であって、各 $n \in \mathbb{N}$ で添字付き族 $\{M_{n, \alpha}\}_{\alpha \in \Gamma_n}$ が $L$ で局所有限であり、各 $(n, \alpha)$（$n \in \mathbb{N},\ \alpha \in \Gamma_n$）ごとに独立に、(a) $M_{n, \alpha}$ が $L$ の $F_\sigma$ 集合かつ部分空間として局所クラス $\mathcal{E}$、または (b) $M_{n, \alpha}$ が（$L$-閉性も $F_\sigma$ 性も局所閉性も仮定せず）部分空間として局所コンパクト、のいずれかが成り立つ。
   - (ii) $F_2 = \bigcup_{k \in \mathbb{N}} H_k$（$H_k = \emptyset$ を許す）であって、すべての $k \in \mathbb{N}$ に対し $H_k$ が $L$ の閉集合かつ部分空間として `Proj.IsM1(H_k)` を満たす。
   - (iii) $M \subseteq L$ は $\operatorname{int}_L(\operatorname{cl}_L(M)) = \emptyset$（疎）を満たす（とくに、(1) により、任意の $L$-局所有限 Baire 部分空間族 $\{N_\beta\}_{\beta \in \Delta}$ の和 $M := \bigcup_{\beta \in \Delta} N_\beta$ を含み、さらに `[L-0571]`(1b) により各 $N_\beta$ が Čech 完備・局所コンパクト Hausdorff・完備距離化可能のいずれかである場合を含む）。

## L-0621 [非形式検証済み/未着手]
ℕ := {0, 1, 2, …} とし、位相空間は Type 0 のものとし、A_H(Y), K_H(Y) := Y ∖ A_H(Y) を [L-0188] の通りとする。(Y, τ_Y) を Type 0 の M_3 空間（SPEC.md §2.6 / Proj.IsM3、Y = ∅ を許す）、G を [L-0007] の閉層化写像、V_m^{(k)}(p) を [L-0603] の k 段後退 g-球、T_s(Y) := {y ∈ Y : Y ∖ {y} の点列 (x_j)_{j ∈ ℕ} で y に収束するものがある} を [L-0337] の通りとする。単一 CP 族・∂(𝒞)・𝒬_n^{(p)}・E_n^{(p)}・E_n・単一 CP 閉近傍基 ℬ_p の定義は [L-0620] の通りとし、𝒬 = ⋃_{n ∈ ℕ} 𝒬_n を (Y, τ_Y) の閉集合からなる任意の σ-CP 準基とする。このとき次が成り立つ。
(a)（収束列の共有限捕捉）p ∈ K_H(Y) ならば、p に収束する任意の点列 (x_j)_{j ∈ ℕ} in Y に対し、ある n_0 ∈ ℕ と J_0 ∈ ℕ が存在して、すべての j ≥ J_0 で x_j ∈ E_{n_0}^{(p)} ⊆ E_{n_0} が成り立つ。
(b)（後退 g-球 V_m^{(k)}(p) の一様境界捕捉）p ∈ K_H(Y) ならば、すべての k ∈ ℕ に対し、ある n_0 ∈ ℕ と m_0 ∈ ℕ が存在して、すべての m ≥ m_0 について cl_Y(V_m^{(k)}(p)) ⊆ E_{n_0}^{(p)} ⊆ E_{n_0} が成り立つ（かつ [L-0603](d) と合わせて、十分大きいすべての m で V_m^{(k)}(p) は Y で疎かつ閉包が E_{n_0}^{(p)} に含まれる）。
(c)（単一 CP 閉近傍基版）p ∈ K_H(Y) とし、ℬ_p を p の任意の単一 CP 閉近傍基とする。このとき (i) p に収束する任意の点列 (x_j)_{j ∈ ℕ} in Y に対しある J_0 ∈ ℕ が存在してすべての j ≥ J_0 で x_j ∈ cl_Y(∂(ℬ_p)) が成り立ち、(ii) すべての k ∈ ℕ に対しある m_0 ∈ ℕ が存在してすべての m ≥ m_0 で cl_Y(V_m^{(k)}(p)) ⊆ cl_Y(∂(ℬ_p)) が成り立つ。
(d)（境界脱出クラスでの肯定定理）もしある p ∈ Y が [L-0620](a) または [L-0620](b) の仮定を満たせば A_H(Y) ≠ ∅ であり、さらにすべての p ∈ T_s(Y) が [L-0620](a) の仮定（ある点列 (x_j)_{j ∈ ℕ} in Y が p に収束し ∀ n, J ∈ ℕ, ∃ j ≥ J, x_j ∉ E_n^{(p)}）を満たすならば、T_s(Y) ⊆ A_H(Y) かつ Proj.IsM1(Y) が成り立つ。
(e)（A_H(Y) = ∅ での T_{k, n} 可算被覆と非 σ-離散性）もし A_H(Y) = ∅ ならば、各 k, n ∈ ℕ に対し
T_{k, n} := {p ∈ Y : ∃ m_0 ∈ ℕ, ∀ m ≥ m_0, cl_Y(V_m^{(k)}(p)) ⊆ E_n}
とおくとき、すべての k, n ∈ ℕ で T_{k, n} ⊆ T_{k, n+1}、T_{k+1, n} ⊆ T_{k, n} ⊆ E_n、およびすべての k ∈ ℕ で Y = ⋃_{n ∈ ℕ} T_{k, n} が成り立つ。さらに Y ≠ ∅ ならば、すべての n ∈ ℕ で E_n は Y の第一類閉集合（高々可算個の疎閉集合の和）であり、かつある n_* ∈ ℕ が存在してすべての n ≥ n_* につき E_n は σ-離散でない（とくに非可算）。

## L-0636 [非形式検証済み/未着手]
位相空間は Type 0 とする。添字付き部分集合族 {A_i}_{i∈I} が CP（閉包保存）とは、全ての J ⊆ I で cl ⋃_{i∈J} A_i = ⋃_{i∈J} cl A_i となることをいう（集合族では、任意の部分族で同じ等式が成り立つこと）。空間 Z が (E) を持つとは、Z の全ての閉集合 H が Z で CP 外開基（開集合の CP 族で、全ての元が H を含み、H を含む任意の開集合がある元を含むもの）を持つことをいう（[L-0434] の定義と同じ）。(X, τ) を M_3 空間（SPEC.md §2.6 / Proj.IsM3、X = ∅ を許す）、Y ⊆ X を閉集合で部分空間として (E) を持つもの（Y = ∅ を許す）、𝒟 を X の閉集合からなる CP 族（集合族）、𝔉 を X の閉集合全体とする。cl, int は X でとる。このとき写像 M : 𝒟 × 𝔉 → 𝒫(X) が存在して、次の (a)〜(d) を満たす。(a) 全ての (D, F) ∈ 𝒟 × 𝔉 で M(D, F) ∩ F = ∅。(b) 全ての (D, F) ∈ 𝒟 × 𝔉 で (D ∩ Y) ∖ F ⊆ int M(D, F)。(c) 添字付き族 {D ∪ M(D, F)}_{(D, F) ∈ 𝒟 × 𝔉} は閉集合からなる CP 族である。すなわち、全ての J ⊆ 𝒟 × 𝔉 で ⋃_{(D, F) ∈ J} (D ∪ M(D, F)) は閉集合である。(d) 全ての (D, F) ∈ 𝒟 × 𝔉 で M(D, F) ∩ Y ⊆ cl int M(D, F)。

