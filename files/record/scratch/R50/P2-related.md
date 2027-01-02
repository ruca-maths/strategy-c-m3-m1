## L-0575 [非形式検証済み/未着手] deps=['L-0005', 'L-0015', 'L-0047', 'L-0188', 'L-0281', 'L-0290', 'L-0317', 'L-0370', 'L-0444', 'L-0572', 'L-0573', 'L-0574'] 証明: ledger/proofs/L-0575.md
仮定: ['E := C_k(ℙ, ℝ)、B は [L-0015] の蝶ネクタイ空間、W := E × B、ℝ は標準 Euclid 位相。', '[標準: 直積空間の閉包公式]（任意の位相空間 X_1, X_2 と部分集合 P ⊆ X_1, Q ⊆ X_2 について cl_{X_1 × X_2}(P × Q) = cl_{X_1}(P) × cl_{X_2}(Q)；(3) で使用）。']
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

## L-0586 [非形式検証済み/未着手] deps=['L-0006', 'L-0030', 'L-0039', 'L-0047', 'L-0188', 'L-0232', 'L-0269', 'L-0281', 'L-0559'] 証明: ledger/proofs/L-0586.md
仮定: ['ℙ := ℕ^ℕ は離散 ℕ の可算直積位相、E := C_k(ℙ, ℝ) はコンパクト開位相（Type 0）。', '部分空間位相は τ_C := {O ∩ C : O ∈ τ_E}。', 'Classical.choice（(a) での y_n の選択）。']
ℕ := {0, 1, 2, …}、ℙ := ℕ^ℕ（離散 ℕ の可算直積位相）、E := C_k(ℙ, ℝ)（コンパクト開位相；[L-0030](1) および [L-0047](2) により基本開近傍系は {B(f; K, ε) : K ∈ 𝒦(ℙ), ε > 0}、ただし B(f; K, ε) := {g ∈ C(ℙ, ℝ) : ∀ x ∈ K, |g(x) − f(x)| < ε}）、K_b := ∏_{i ∈ ℕ} {0, …, b(i)}（b ∈ ℕ^ℕ）、[s] := {x ∈ ℙ : ∀ i < |s|, x(i) = s(i)}、x|_n := (x(0), …, x(n−1))（x|_0 := ⟨⟩）とする。部分集合 C ⊆ E（部分空間位相 τ_C）が条件 (EB)（escaping bump 条件）を満たすとは、ある点 x_0 ∈ ℙ と実数 δ > 0 が存在して、任意の f ∈ C、任意の b ∈ ℕ^ℕ、任意の n ∈ ℕ に対し、g ∈ C と y ∈ [x_0|_n] ∖ K_b で
(1) ∀ x ∈ K_b, g(x) = f(x),   (2) g(x_0) = f(x_0),   (3) |g(y) − f(x_0)| > δ
を満たすものが存在することをいう。このとき次が成り立つ：
- (a) C ⊆ E が (EB) を満たすならば、C は C において第一類空間（疎閉集合の可算和；[L-0232] の定義）であり、C のいかなる非空開部分集合 W ∈ τ_C も W で稠密な Baire 部分空間（[L-0232] の定義）を含まない（C = ∅ でも空に成立）。
- (b) E 自身（および C_gap(M) := {f ∈ E : f(0^ω) = 0 ∧ ∀ x ∈ ℙ, f(x) ∈ M}；ただし M ⊆ ℝ は 0 ∈ M かつ M ∩ [1, ∞) ≠ ∅ なる任意の部分集合）は x_0 = 0^ω、δ = 1/2 で (EB) を満たし、したがって第一類空間であり、いかなる非空開部分集合も稠密 Baire 部分空間を含まない。とくに E は Proj.IsM1(E)（[L-0269](2)）かつ A_H(E) = E ≠ ∅（[L-0006], [L-0281](1)）であるため、[L-0559](3d) の条件は E の非空閉 M_1 部分空間でも成立し得る。

## L-0587 [非形式検証済み/未着手] deps=['L-0005', 'L-0030', 'L-0039', 'L-0047', 'L-0188', 'L-0232', 'L-0559', 'L-0571'] 証明: ledger/proofs/L-0587.md
仮定: ['ℙ := ℕ^ℕ は離散 ℕ の可算直積位相、E := C_k(ℙ, ℝ) はコンパクト開位相（Type 0）。', '(a) では C ⊆ E は空でない部分空間、各 (M_n, d_n) は空でない Type 0 の完備距離化可能空間。', '(b) では (r_n)_{n ∈ ℕ} は各 r_n ≥ 1 の正整数列。', 'Classical.choice（(a) の完備性での極限選択および非空直積の非空性）。']
ℕ := {0, 1, 2, …}、ℙ := ℕ^ℕ（離散 ℕ の可算直積位相）、E := C_k(ℙ, ℝ)（コンパクト開位相）とする。完備距離化可能の定義は [L-0571] の通りとする。
- (a)（稠密完備距離化可能可算積による肯定除外定理）C ⊆ E（部分空間位相 τ_C）を空でない Type 0 の部分集合とする。もし非空開集合 W ∈ τ_C、空でない Type 0 の完備距離化可能空間の列 {(M_n, d_n)}_{n ∈ ℕ}、および W で稠密な部分空間 M ⊆ W が存在して、M が直積位相を備えた可算直積 ∏_{n ∈ ℕ} M_n に同相であるならば、M は空でない Baire 空間（[L-0232]）であり、かつ A_H(C) ≠ ∅（[L-0188]）である。
- (b)（非線形・非凸な閉部分空間例 C_supp の除外）正整数列 (r_n)_{n ∈ ℕ}（各 r_n ≥ 1）を固定し、σ_n : ℙ → ℙ を σ_n(x) := ⟨n⟩ ⌢ x、C_{k, j} := [0^k ⌢ (j+1)]（k, j ∈ ℕ）とおく。各 n ∈ ℕ に対し
  Y_n := {h ∈ C(ℙ, ℝ) : h(0^ω) = 0 ∧ (∀ k, j ∈ ℕ, h|_{C_{k, j}} は定数) ∧ |{(k, j) ∈ ℕ² : h|_{C_{k, j}} ≠ 0}| ≤ r_n}
  （E からの部分空間位相）および C_supp := {f ∈ E : ∀ n ∈ ℕ, f ∘ σ_n ∈ Y_n} と定める。このとき C_supp は E の空でない閉部分空間であり、非線形・非凸・非退化であり、C_supp は (a) の仮定（W := C_supp）を満たし、したがって Baire 空間かつ A_H(C_supp) ≠ ∅ である。

## L-0588 [非形式検証済み/未着手] deps=['L-0002', 'L-0005', 'L-0030', 'L-0039', 'L-0040', 'L-0047', 'L-0328', 'L-0540', 'L-0558', 'L-0559', 'L-0576', 'L-0577', 'L-0586'] 証明: ledger/proofs/L-0588.md
仮定: ['ℙ := ℕ^ℕ は離散 ℕ の可算直積位相、E := C_k(ℙ, ℝ) はコンパクト開位相（Type 0）。', 'P_fan, Z_1 := P_fan^ℕ は [L-0576] の定義。', 'Classical.choice（(c) での K_n, ε_n, b^{(n)} の選択）。']
ℕ := {0, 1, 2, …}、ℙ := ℕ^ℕ（離散 ℕ の可算直積位相）、E := C_k(ℙ, ℝ)（コンパクト開位相）とする。ℙ 上の座標ごとの半順序を x ≤ y :⇔ ∀ i ∈ ℕ, x(i) ≤ y(i) で定め、
C_cw := {f ∈ E : ∀ x, y ∈ ℙ, x ≤ y ⇒ f(x) ≤ f(y)}
（E からの部分空間位相 τ_cw）と定義する。また P_fan ⊆ E（部分空間位相 τ_fan）および Z_1 := P_fan^ℕ（積位相）は [L-0576] の定義に従う。このとき次が成り立つ：
- (a) C_cw は E の空でない閉部分空間であり、Proj.IsM3(C_cw) である。また C_cw は退化せず、非線形（−f で閉じない）・非対称・clopen 貼合せ非閉包（[L-0328] の性質 (P) を満たさない）な閉凸錐である。
- (b) C_cw は [L-0586] の条件 (EB) を満たす（x_0 = 0^ω, δ = 1/2）。したがって C_cw は第一類空間であり、いかなる非空開部分集合 W ∈ τ_cw も W で稠密な Baire 部分空間を含まない（[L-0559](3d) の条件を充足）。
- (c) C_cw はいかなる点 f ∈ C_cw においても第一可算ではない（[L-0559](3a) の条件を充足）。
- (d) 任意の非空開集合 W ∈ τ_cw は、Z_1 = P_fan^ℕ と同相な C_cw の閉部分空間を含む。したがって W は F_σ-距離化可能でなく（[L-0559](3c) の条件を充足）、またいかなる点 f ∈ C_cw も [L-0559] の (e2) 逐次・(e3) Fréchet–Urysohn・(e4) k-空間・(e5) 第一可算・(e6) 距離化可能・(e7) 可算コンパクトまたは擬コンパクトのいずれかを満たす近傍を持たない（クラス ℰ のうち (e1) WAP のみ未確認）。

## L-0281 [非形式検証済み/形式検証済み] deps=['L-0006', 'L-0151', 'L-0178', 'L-0179', 'L-0184', 'L-0188', 'L-0192', 'L-0280'] 証明: ledger/proofs/L-0281.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\\emptyset$ を許す）である。']
$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）とし、$A_H(X)$、$K_H(X)=X\setminus A_H(X)$、$C_{\mathrm{CP}}(X)$ は `[L-0188]`、述語 $I_X(\cdot)$ は `[L-0178]`、残余核 $R_X(X)=X\setminus\bigcup\{W\in\tau:I_X(W)\}$ は `[L-0179]` の定義による。このとき次が成り立つ。
(1) この $X$ について、次の 3 条件は互いに同値である：`Proj.IsM1(X)`（`SPEC.md` §2.4）；$C_{\mathrm{CP}}(X)=X$；$K_H(X)=\emptyset$。
(2) $R_X(X)=\operatorname{cl}_X(K_H(X))$。
（(1) は、与えられた $M_3$ 空間について 3 条件の真偽が一致することを述べるだけで、全ての $M_3$ 空間でこれらが成り立つかどうかは主張しない。$M_1$ 空間は `[L-0006]` より $M_3$ 空間なので、(1) から、$M_1$ 空間の全ての点は単一 CP 開近傍基を持つ。）

## L-0030 [非形式検証済み/未着手] deps=[] 証明: ledger/proofs/L-0030.md
仮定: ['$\\mathbb{P} = \\mathbb{N}^{\\mathbb{N}}$ は離散空間 $\\mathbb{N}$ の可算直積位相を備え、$C_k(\\mathbb{P})$ は $C(\\mathbb{P}, \\mathbb{R})$ にコンパクト開位相 $\\tau_k$ を入れた空間である。']
$C_k(\mathbb{P})$ を連続関数 $f : \mathbb{P} \to \mathbb{R}$（$\mathbb{P} = \mathbb{N}^{\mathbb{N}}$）全体の集合 $C(\mathbb{P})$ にコンパクト開位相 $\tau_k$（準基 $\{W(K, U) : K \subseteq \mathbb{P}\text{ コンパクト},\ U \subseteq \mathbb{R}\text{ 開}\}$、ただし $W(K, U) = \{f \in C(\mathbb{P}) : f(K) \subseteq U\}$）を入れた空間とし、$B(K, \epsilon) := \{g \in C(\mathbb{P}) : \forall x \in K,\ |g(x)| < \epsilon\}$ とおく。このとき：(1) 任意の $f \in C(\mathbb{P})$ に対し $\{f + B(K, \epsilon) : K \in \mathcal{K}^*(\mathbb{P}),\ \epsilon > 0\}$（$\mathcal{K}^*(\mathbb{P})$ は $\mathbb{P}$ の非空コンパクト集合全体）は $f$ における $\tau_k$-開近傍基をなし、$C_k(\mathbb{P})$ は $T_1$ かつ正則（$T_3$）空間である；(2) 各 $s \in \mathbb{N}^{<\mathbb{N}}$ と $p, q \in \mathbb{Q}$（$p < q$）に対する $N(s, p, q) := \{f \in C(\mathbb{P}) : f([s]) \subseteq (p, q)\}$ の有限交わり全体 $\mathcal{N}$ は可算集合であり、$C_k(\mathbb{P})$ の $k$-ネットワーク（任意のコンパクト $\mathcal{F} \subseteq C_k(\mathbb{P})$ と開集合 $W \supseteq \mathcal{F}$ に対し有限個の $N_1, \dots, N_m \in \mathcal{N}$ で $\mathcal{F} \subseteq \bigcup_{j=1}^m N_j \subseteq W$）、特にネットワークをなし、また $\mathcal{F}_{\mathrm{net}} := \{\overline{N} : N \in \mathcal{N}\}$ は可算閉ネットワークをなす；(3) $C_k(\mathbb{P})$ は弧状連結であり、自明でない（$\emptyset$ と全体以外の）clopen 集合を持たない。

## L-0039 [非形式検証済み/形式検証済み] deps=[] 証明: ledger/proofs/L-0039.md
仮定: ['$\\mathbb{P} = \\mathbb{N}^{\\mathbb{N}}$ は離散空間 $\\mathbb{N}$ の可算積位相空間である。']
$\mathbb{P} := \mathbb{N}^{\mathbb{N}}$ を離散位相を持つ $\mathbb{N} = \{0, 1, 2, \dots\}$ の可算直積空間とし、有限列集合 $\mathbb{N}^{<\mathbb{N}} := \bigcup_{n \in \mathbb{N}} \mathbb{N}^n$（長さ $0$ の空列を $\langle\rangle$ と記す）の各元 $s \in \mathbb{N}^{<\mathbb{N}}$（長さ $|s| \in \mathbb{N}$）に対し基本円筒集合を $[s] := \{x \in \mathbb{P} : \forall i < |s|,\ x(i) = s(i)\}$（とくに $[\langle\rangle] = \mathbb{P}$）とおく。各 $x \in \mathbb{P}$ と $m \in \mathbb{N}$ に対し $x|_m := (x(0), \dots, x(m-1)) \in \mathbb{N}^m$（$x|_0 := \langle\rangle$）とおく。このとき以下が成り立つ：(1) 各 $[s]$（$s \in \mathbb{N}^{<\mathbb{N}}$）は $\mathbb{P}$ の clopen（開かつ閉）集合であり、$\{[s] : s \in \mathbb{N}^{<\mathbb{N}}\}$ は $\mathbb{P}$ の可算開基をなす。また任意の $s, t \in \mathbb{N}^{<\mathbb{N}}$ に対し $[s] \cap [t] \neq \emptyset$ ならば $|s| \le |t| \implies [t] \subseteq [s]$ かつ $|t| \le |s| \implies [s] \subseteq [t]$ が成り立つ；(2)（clopen 分離定理）$\mathbb{P}$ の任意の閉集合 $F$ と開集合 $W$ が $F \subseteq W$ を満たすならば、clopen 集合 $V \subseteq \mathbb{P}$ が存在して $F \subseteq V \subseteq W$ が成り立つ；(3)（コンパクト性特徴付け）部分集合 $K \subseteq \mathbb{P}$ がコンパクトであることと、$K$ が $\mathbb{P}$ の閉集合かつある $b \in \mathbb{N}^{\mathbb{N}}$ が存在して $K \subseteq K_b := \prod_{i \in \mathbb{N}} \{0, \dots, b(i)\}$ となることは同値である。

## L-0047 [非形式検証済み/未着手] deps=['L-0030', 'L-0039', 'L-0040'] 証明: ledger/proofs/L-0047.md
仮定: ['$\\mathbb{P} = \\mathbb{N}^{\\mathbb{N}}$ は離散空間 $\\mathbb{N}$ の可算直積空間であり、$C_k(\\mathbb{P}, \\mathbb{R})$ はコンパクト開位相 $\\tau_k$ を備える。']
$\mathbb{P} := \mathbb{N}^{\mathbb{N}}$（離散位相を持つ $\mathbb{N} = \{0, 1, 2, \dots\}$ の可算直積位相空間）、$\mathcal{K}(\mathbb{P})$ を $\mathbb{P}$ のコンパクト部分集合全体、$\mathcal{K}^*(\mathbb{P}) := \mathcal{K}(\mathbb{P}) \setminus \{\emptyset\}$、$\mathcal{O}^*(\mathbb{P})$ を $\mathbb{P}$ の非空な開かつ閉（clopen）部分集合全体とする。連続関数全体の集合 $C(\mathbb{P}, \mathbb{R})$ において、各 $f \in C(\mathbb{P}, \mathbb{R})$、$K \in \mathcal{K}(\mathbb{P})$、$\varepsilon > 0$ に対し $B(f; K, \varepsilon) := \{g \in C(\mathbb{P}, \mathbb{R}) : \forall x \in K,\ |g(x) - f(x)| < \varepsilon\}$ とおき、$\{B(f; K, \varepsilon) : K \in \mathcal{K}(\mathbb{P}),\ \varepsilon > 0\}$ を $f$ の基本開近傍系とする位相空間を $C_{\mathcal{K}(\mathbb{P})}(\mathbb{P}, \mathbb{R})$ と書く。また $C_k(\mathbb{P}, \mathbb{R})$ を $C(\mathbb{P}, \mathbb{R})$ にコンパクト開位相 $\tau_k$（準基 $\{W(K, U) : K \in \mathcal{K}(\mathbb{P}),\ U \subseteq \mathbb{R}\text{ 開}\}$、$W(K, U) := \{f \in C(\mathbb{P}, \mathbb{R}) : f(K) \subseteq U\}$）を入れた空間とし、$\mathbf{0} \in C(\mathbb{P}, \mathbb{R})$ を恒等的に $0$ をとる定数関数とする。また位相空間が非 $\sigma$-離散であるとは、可算個の離散部分空間の和として表せないことをいう。各 $K \in \mathcal{K}^*(\mathbb{P})$ に対し累積最大値列 $\tilde{b}_K(i) := \max_{0 \le j \le i} \max_{x \in K} x(j)$ により $\varphi(K) := \{y \in \mathbb{P} : \forall i \in \mathbb{N},\ y(i) \le \tilde{b}_K(i)\}$ とおくと、次が成り立つ：(1) $\varphi : \mathcal{K}^*(\mathbb{P}) \to \mathcal{K}^*(\mathbb{P})$ は well-defined（$K \subseteq \varphi(K) \in \mathcal{K}^*(\mathbb{P})$）であり、さらに有限木 $T_V$ から構成される非空有限集合値写像 $\Phi : \mathcal{O}^*(\mathbb{P}) \to \mathcal{K}^*(\mathbb{P})$ であって、すべての $V \in \mathcal{O}^*(\mathbb{P})$ で $\Phi(V) \subseteq V$ かつすべての $K \in \mathcal{K}^*(\mathbb{P})$ で $V \cap K \neq \emptyset \implies \varphi(K) \cap \Phi(V) \neq \emptyset$ を満たすものが存在する；(2) したがって $C_k(\mathbb{P}, \mathbb{R})$ は $C_{\mathcal{K}(\mathbb{P})}(\mathbb{P}, \mathbb{R})$ と位相が一致し、非可算・非 $\sigma$-離散・$\mathbf{0}$ において非第一可算な $T_3$ 空間であり、かつ $M_3$ 空間（`Proj.IsM3`）である。

## L-0005 [非形式検証済み/形式検証済み] deps=[] 証明: ledger/proofs/L-0005.md
仮定: ['$(X, \\tau)$ は $M_3$ 空間である（SPEC.md §2.6 / Proj.IsM3）。', '$Y \\subseteq X$ は部分空間位相 $\\tau_Y = \\{U \\cap Y : U \\in \\tau\\}$ を備える任意の部分集合である。']
任意の位相空間 $(X, \tau)$ が $M_3$ 空間であり、$Y \subseteq X$ が任意の部分集合であるとき、部分空間 $(Y, \tau_Y)$（ここで $\tau_Y := \{U \cap Y : U \in \tau\}$）も $M_3$ 空間である。

## L-0006 [非形式検証済み/形式検証済み] deps=[] 証明: ledger/proofs/L-0006.md
仮定: ['$(X, \\tau)$ は $M_1$ 空間である（SPEC.md §2.4 / Proj.IsM1）。']
任意の位相空間 $(X, \tau)$ が $M_1$ 空間（すなわち $T_3$ 空間（$T_1$ かつ正則）であり、かつ $\sigma$-閉包保存な開基 $\mathcal{B}$ を持つ空間）であるならば、$(X, \tau)$ は $M_3$ 空間である。

## L-0188 [非形式検証済み/形式検証済み] deps=['L-0004'] 証明: ledger/proofs/L-0188.md
仮定: ['$(X, \\tau)$ は $T_3$ 空間（`SPEC.md` §2.1、$X = \\emptyset$ を許す）である。', '$Y \\subseteq X$ は任意の部分集合であり、(1)(2) では $p \\in \\operatorname{int}_X(Y)$、(3) では $U \\in \\tau$ である。']
任意の位相空間 $(Z, \tau_Z)$ に対し、$A_H(Z) := \{a \in Z : \text{単一 CP 開族 } \mathcal{W}(a) \subseteq \tau_Z \text{ が存在し、} \forall W \in \mathcal{W}(a),\ a \in \operatorname{cl}_Z(W) \land \forall O \in \tau_Z,\ (a \in O \implies \exists W \in \mathcal{W}(a),\ W \subseteq O)\}$、$K_H(Z) := Z \setminus A_H(Z)$、$C_{\mathrm{CP}}(Z) := \{a \in Z : a \text{ は } Z \text{ で単一 CP 開近傍基を持つ}\}$、$E_{\neg\mathrm{CP}}(Z) := Z \setminus C_{\mathrm{CP}}(Z)$ と定める。いま $(X, \tau)$ を $T_3$ 空間（`SPEC.md` §2.1：$T_1$ かつ正則；$X = \emptyset$ を許す）、$Y \subseteq X$ を部分空間位相 $\tau_Y := \{O \cap Y : O \in \tau\}$ を備える任意の部分集合とし、点 $p \in \operatorname{int}_X(Y)$ とする。このとき次が成り立つ：
(1) $p \in A_H(X) \iff p \in A_H(Y)$（同値に $p \in K_H(X) \iff p \in K_H(Y)$）。
(2) $p \in C_{\mathrm{CP}}(X) \iff p \in C_{\mathrm{CP}}(Y)$（同値に $p \in E_{\neg\mathrm{CP}}(X) \iff p \in E_{\neg\mathrm{CP}}(Y)$）。
(3) とくに任意の開集合 $U \in \tau$（部分空間位相 $\tau_U$）に対して、$A_H(U) = A_H(X) \cap U$、$K_H(U) = K_H(X) \cap U$、$C_{\mathrm{CP}}(U) = C_{\mathrm{CP}}(X) \cap U$、および $E_{\neg\mathrm{CP}}(U) = E_{\neg\mathrm{CP}}(X) \cap U$ が成り立つ。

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

## X-0168 行き止まり
方法の限界：R38〜R41 にわたる $C_k(\mathbb{P}, \mathbb{R})$ の閉部分空間の方向（とくに互いに素な有限台線形制約 $L \subseteq E$ のうち、$I_3$ 無限・$\bigcup_n S_n$ 非全疎・$F_3$ がどのコンパクト集合にも含まれず、$L$-剛でない節 $s$ とコンパクト集合 $C$ で $[s] \subseteq \uparrow_R C$ となり、全片が $M_1$ になる可算 clopen 分割も持たないクラス）を、`[L-0464]` の $(\mathrm{S}_L)$・`[L-0465]` の条件 (H)・`[L-0468]` の単調分離・可算 clopen 分割のみから決着させる方針は R41 でも未決着に終わったため、ユーザー方針 6 および `rounds/R40/advisor.json` 助言 1 に従いこの方向を休止する（なお非 $M_1$ 反例の有無自体は未決着）。
反例/理由: 未決着のため反例なし。既知の十分条件 `[L-0467]`(2)(a)(b)・`[L-0482]`(2)・`[L-0483]`(2)(a)(b)・`[L-0486]`(2)(i)(ii) を全て外す具体例として、`R41-P1/D-L4`（$(\mathrm{S}_L)$ 破綻かつ $M_1$）および `R41-P1/D-L5`（非有界重み・$(\mathrm{S}_L)$ 成立かつ $M_1$）がある。

## X-0227 行き止まり
個別の例：E := C_k(ℙ, ℝ) の逆向き鎖制約部分空間 C_chain^{rev} := {f ∈ E : ∀ n ∈ ℕ, ∀ x ∈ ℙ, f(n ⌢ x) = ϕ(f((n+1) ⌢ x))}（ϕ : ℝ → ℝ）は、一般の clopen 貼合せで閉じており [L-0328] により常に M_1 空間になる。
反例/理由: ϕ := id_ℝ のときの C_chain^{rev} において、f := 𝟎, g := 𝟏 ∈ C_chain^{rev} を clopen 集合 U := [⟨0⟩] ⊆ ℙ で貼り合わせた関数 h := 𝟏_{[⟨0⟩]} ∈ E をとると、h(0 ⌢ 0^ω) = 1 ≠ 0 = id_ℝ(h(1 ⌢ 0^ω)) となり h ∉ C_chain^{rev}。

