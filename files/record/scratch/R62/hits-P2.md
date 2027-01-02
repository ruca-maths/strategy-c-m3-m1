## L-0588（非形式検証済み/未着手）
ℕ := {0, 1, 2, …}、ℙ := ℕ^ℕ（離散 ℕ の可算直積位相）、E := C_k(ℙ, ℝ)（コンパクト開位相）とする。ℙ 上の座標ごとの半順序を x ≤ y :⇔ ∀ i ∈ ℕ, x(i) ≤ y(i) で定め、
C_cw := {f ∈ E : ∀ x, y ∈ ℙ, x ≤ y ⇒ f(x) ≤ f(y)}
（E からの部分空間位相 τ_cw）と定義する。また P_fan ⊆ E（部分空間位相 τ_fan）および Z_1 := P_fan^ℕ（積位相）は [L-0576] の定義に従う。このとき次が成り立つ：
- (a) C_cw は E の空でない閉部分空間であり、Proj.IsM3(C_cw) である。また C_cw は退化せず、非線形（−f で閉じない）・非対称・clopen 貼合せ非閉包（[L-0328] の性質 (P) を満たさない）な閉凸錐である。
- (b) C_cw は [L-0586] の条件 (EB) を満たす（x_0 = 0^ω, δ = 1/2）。したがって C_cw は第一類空間であり、いかなる非空開部分集合 W ∈ τ_cw も W で稠密な Baire 部分空間を含まない（[L-0559](3d) の条件を充足）。
- (c) C_cw はいかなる点 f ∈ C_cw においても第一可算ではない（[L-0559](3a) の条件を充足）。
- (d) 任意の非空開集合 W ∈ τ_cw は、Z_1 = P_fan^ℕ と同相な C_cw の閉部分空間を含む。したがって W は F_σ-距離化可能でなく（[L-0559](3c) の条件を充足）、またいかなる点 f ∈ C_cw も [L-0559] の (e2) 逐次・(e3) Fréchet–Urysohn・(e4) k-空間・(e5) 第一可算・(e6) 距離化可能・(e7) 可算コンパクトまたは擬コンパクトのいずれかを満たす近傍を持たない（クラス ℰ のうち (e1) WAP のみ未確認）。
仮定: ['ℙ := ℕ^ℕ は離散 ℕ の可算直積位相、E := C_k(ℙ, ℝ) はコンパクト開位相（Type 0）。', 'P_fan, Z_1 := P_fan^ℕ は [L-0576] の定義。', 'Classical.choice（(c) での K_n, ε_n, b^{(n)} の選択）。']

## L-0595（非形式検証済み/未着手）
$\mathbb{N} := \{0, 1, 2, \dots\}$、$\mathbb{P} := \mathbb{N}^{\mathbb{N}}$（離散 $\mathbb{N}$ の可算直積位相）、$E := C_k(\mathbb{P}, \mathbb{R})$（コンパクト開位相；$\mathbb{P}$ 上で `[L-0047]`(2) により $C_k(\mathbb{P}, \mathbb{R}) = C_{\mathcal{K}(\mathbb{P})}(\mathbb{P}, \mathbb{R})$、各 $f \in E$ の基本開近傍系は $\{B(f; K, \varepsilon) : K \in \mathcal{K}(\mathbb{P}),\ \varepsilon > 0\}$、ただし $B(f; K, \varepsilon) := \{g \in E : \forall x \in K,\ |g(x) - f(x)| < \varepsilon\}$；非空 $K \in \mathcal{K}^*(\mathbb{P})$ については `[L-0030]`(1) の $f + B(K, \varepsilon)$ と一致）、$C_{\mathrm{cw}} := \{f \in E : \forall x, y \in \mathbb{P},\ x \le y \Rightarrow f(x) \le f(y)\}$（部分空間位相 $\tau_{\mathrm{cw}}$、ただし $x \le y :\Leftrightarrow \forall i \in \mathbb{N},\ x(i) \le y(i)$）とし、$K_b := \prod_{i \in \mathbb{N}} \{0, \dots, b(i)\}$（$b \in \mathbb{N}^{\mathbb{N}}$）、$0^\omega \in \mathbb{P}$ をすべての $i \in \mathbb{N}$ で $0^\omega(i) = 0$ を満たす定数 $0$ 列、$\mathcal{K}(\mathbb{P})$ を $\mathbb{P}$ のコンパクト部分集合全体、$\mathcal{K}^*(\mathbb{P}) := \mathcal{K}(\mathbb{P}) \setminus \{\emptyset\}$ とおく。また各 $\eta \in (0, 1/2)$ に対し $\tilde{\phi}_\eta : \mathbb{R} \to \mathbb{R}$ を
$$\tilde{\phi}_\eta(t) := (1 - \eta) t + 6\eta \max(0, t - 2)$$
と定める。このとき次が成り立つ：
1. 任意の $z \in \mathbb{P}$ における評価写像 $f \mapsto f(z)$ は $E$ 上連続である。また任意の $b \in \mathbb{N}^{\mathbb{N}}$、$f \in C_{\mathrm{cw}}$、$x \in K_b$ に対し $f(0^\omega) \le f(x) \le f(b)$ が成り立つ（とくに $f(0^\omega) \le f(x)$ はすべての $x \in \mathbb{P}$ で成り立つ）。
2. 各 $\eta \in (0, 1/2)$ について、$\tilde{\phi}_\eta$ は連続・狭義単調増加・凸関数であり、次を満たす：
   - (i) $\tilde{\phi}_\eta(0) = 0$。
   - (ii) $\forall t \in \mathbb{R},\ |\tilde{\phi}_\eta(t) - t| \le 5\eta \max(2, |t|)$。
   - (iii) $\forall t \ge -1,\ \tilde{\phi}_\eta(t) \ge -(1 - \eta) > -1$。
   - (iv) $\forall u \in (0, 2],\ \forall t \le u,\ \tilde{\phi}_\eta(t) \le (1 - \eta) u < u$。
   - (v) $\forall t \ge 3,\ \tilde{\phi}_\eta(t) \ge 3 + 3\eta > 3$。
   - (vi) 任意の $a, b \ge 0$ に対し $\tilde{\phi}_\eta(a + b) \ge \tilde{\phi}_\eta(a) + \tilde{\phi}_\eta(b)$。
3. 任意の $f \in C_{\mathrm{cw}}$ と $\eta \in (0, 1/2)$ に対し $\tilde{\phi}_\eta \circ f \in C_{\mathrm{cw}}$。また任意の $c > 0$ と部分集合 $C' \subseteq C_{\mathrm{cw}}$ が $\forall f \in C_{\mathrm{cw}},\ (f \in C' \iff cf \in C')$ を満たすとき（$c > 0$ より $f \in C_{\mathrm{cw}} \iff cf \in C_{\mathrm{cw}}$ ゆえ $\forall f \in E,\ (f \in C' \iff cf \in C')$ と同値）、写像 $m_c : C' \to C'$, $f \mapsto cf$ は $C'$ の自己同相写像であり、任意の $f \in C', K \in \mathcal{K}(\mathbb{P}), \varepsilon > 0$ で $m_c(B(f; K, \varepsilon) \cap C') = B(cf; K, c\varepsilon) \cap C'$ を満たす。
仮定: ['$\\mathbb{P} := \\mathbb{N}^{\\mathbb{N}}$（離散 $\\mathbb{N}$ の可算直積位相）である', '$E := C_k(\\mathbb{P}, \\mathbb{R}) = C_{\\mathcal{K}(\\mathbb{P})}(\\mathbb{P}, \\mathbb{R})$（`[L-0030]`(1)・`[L-0047]`(2)）である']

## L-0596（非形式検証済み/未着手）
$\mathbb{N}, \mathbb{P}, E, C_{\mathrm{cw}}, K_b, \tilde{\phi}_\eta$ は `[L-0595]` の通りとし（$E = C_k(\mathbb{P}, \mathbb{R}) = C_{\mathcal{K}(\mathbb{P})}(\mathbb{P}, \mathbb{R})$；`[L-0030]`(1)・`[L-0047]`(2)）、$\mathbb{B} := \{b \in \mathbb{N}^{\mathbb{N}} : \forall i \in \mathbb{N},\ b(i) \le b(i+1)\}$、$T_b := \{s \in \mathbb{N}^{<\mathbb{N}} : \forall i < |s|,\ s(i) \le b(i)\}$、$[s] := \{x \in \mathbb{P} : \forall i < |s|,\ x(i) = s(i)\}$、$x|_n := (x(0), \dots, x(n-1))$（$x|_0 := \langle\rangle$、`[L-0039]`）、$z_s := s^\frown 0^\omega \in [s]$、$D := \{z_s : s \in \mathbb{N}^{<\mathbb{N}}\}$、$D_s := D \cap [s]$ とおく。各 $s \in \mathbb{N}^{<\mathbb{N}}$ に対し全単射な番号づけ $D_s = \{y_0^s, y_1^s, \dots\}$（$\mathbb{N} \to D_s$ の全単射）を固定し、$\theta_k := 2 - 2^{-k}$、$\eta_k := 2 - 2^{-(k+1)}$（$k \in \mathbb{N}$）とおく。

部分集合 $C' \subseteq C_{\mathrm{cw}}$（部分空間位相 $\tau_{C'}$）が次の 3 条件 (M0), (M2), (M3) を満たすとする：
- (M0) $\mathbf{0} \in C'$。
- (M2) $\forall \eta \in (0, 1/2),\ \forall f \in C',\ \tilde{\phi}_\eta \circ f \in C'$。
- (M3) $\forall f \in C',\ \forall m \in \mathbb{N},\ \forall M \in \mathbb{N}_{\ge 1},\ \exists h \in C_{\mathrm{cw}},\ f + h \in C' \land (\forall x \in \mathbb{P},\ h(x) \ge 0) \land (\forall x \in \mathbb{P},\ x(m) < M \Rightarrow h(x) = 0) \land (\forall x \in \mathbb{P},\ x(m) \ge M \Rightarrow h(x) \ge 5)$。

各 $s \in \mathbb{N}^{<\mathbb{N}}$ と $k \in \mathbb{N}$ に対し
$$L_s^k := \{f \in C' : \exists n \in \mathbb{N},\ f(y_n^s) > 3 \ \land\ \forall i < n,\ f(y_i^s) < \eta_k\},$$
$$N_s^k := \{f \in C' : \exists n \in \mathbb{N},\ f(y_n^s) > \eta_k \ \land\ \forall i \le n,\ f(y_i^s) < 3\}$$
とおき、各 $f \in C'$ に対し状態 $\kappa_f : \mathbb{N}^{<\mathbb{N}} \to \mathbb{N}$ を、$\kappa_f(\langle\rangle) := 0$、$f \in L_s^{\kappa_f(s)}$ なら $\kappa_f(s^\frown j) := \kappa_f(s) + 1$、それ以外なら $\kappa_f(s^\frown j) := \kappa_f(s)$ で帰納的に定める。各 $b \in \mathbb{B}$ に対し、$W_b^{C'}$ を次の 3 条件を満たす $f \in C'$ の全体とする：
- (W0) $f(0^\omega) > -1$。
- (W1) $\forall s \in T_b,\ f(z_s) < \theta_{\kappa_f(s)}$。
- (W2) $\forall x \in K_b,\ \exists n \in \mathbb{N},\ f(x) < \theta_{\kappa_f(x|_n)}$。

このとき次が成り立つ：
1. 任意の $b \in \mathbb{B}$ に対し、$W_b^{C'} \in \tau_{C'}$ であり、かつ $B(\mathbf{0}; K_b, 1) \cap C' \subseteq W_b^{C'} \subseteq B(\mathbf{0}; K_b, 2) \cap C'$ が成り立つ。
2. $\{W_b^{C'} : b \in \mathbb{B}\}$ は $(C', \tau_{C'})$ における単一の閉包保存（CP）族である。すなわち、任意の $\mathbb{B}' \subseteq \mathbb{B}$ に対し $\operatorname{cl}_{C'}\!\left(\bigcup_{b \in \mathbb{B}'} W_b^{C'}\right) = \bigcup_{b \in \mathbb{B}'} \operatorname{cl}_{C'}(W_b^{C'})$。
仮定: ['$\\mathbb{N}, \\mathbb{P}, E, C_{\\mathrm{cw}}, K_b, \\tilde{\\phi}_\\eta$ は `[L-0595]`（および `[L-0030]`(1)・`[L-0047]`(2)）の通りである', "部分集合 $C' \\subseteq C_{\\mathrm{cw}}$ は条件 (M0), (M2), (M3) を満たす", 'ZFC の選択公理（`Classical.choice`）を使用する']

## L-0597（非形式検証済み/未着手）
`[L-0595]` および `[L-0596]` の記号のもと（とくに $E := C_k(\mathbb{P}, \mathbb{R}) = C_{\mathcal{K}(\mathbb{P})}(\mathbb{P}, \mathbb{R})$；`[L-0030]`(1)・`[L-0047]`(2)）、部分集合 $C' \subseteq C_{\mathrm{cw}}$（部分空間位相 $\tau_{C'}$）が `[L-0596]` の条件 (M0), (M2), (M3) および
- (M1) $\forall c > 0,\ \forall f \in C',\ cf \in C'$
を満たすならば、$\mathbf{0}$ は $(C', \tau_{C'})$ において単一 CP 開近傍基を持ち、したがって $\mathbf{0} \in C_{\mathrm{CP}}(C') \subseteq A_H(C')$（`[L-0188]` の定義）が成り立つ。とくに $C_{\mathrm{cw}}$ は (M0), (M1), (M2), (M3) を満たし、$\mathbf{0} \in C_{\mathrm{CP}}(C_{\mathrm{cw}}) \subseteq A_H(C_{\mathrm{cw}})$（さらにすべての定数 $c \in \mathbb{R}$ に対し定数関数 $c \cdot \mathbf{1} \in C_{\mathrm{CP}}(C_{\mathrm{cw}}) \subseteq A_H(C_{\mathrm{cw}})$）が成り立つ。
仮定: ["$\\mathbb{N}, \\mathbb{P}, E, C_{\\mathrm{cw}}, K_b, \\tilde{\\phi}_\\eta, \\mathbb{B}, z_s, D, W_b^{C'}$ は `[L-0595]`・`[L-0596]`（および `[L-0030]`(1)・`[L-0047]`(2)）の通りである", "部分集合 $C' \\subseteq C_{\\mathrm{cw}}$ は条件 (M0), (M1), (M2), (M3) を満たす", 'ZFC の選択公理（`Classical.choice`）を使用する']

## L-0598（非形式検証済み/未着手）
`[L-0595]` の記号 $\mathbb{N}, \mathbb{P}, E, C_{\mathrm{cw}}, K_b$ のもと（$E = C_k(\mathbb{P}, \mathbb{R}) = C_{\mathcal{K}(\mathbb{P})}(\mathbb{P}, \mathbb{R})$；`[L-0030]`(1)・`[L-0047]`(2)）、$\mathbb{B} := \{b \in \mathbb{N}^{\mathbb{N}} : \forall i \in \mathbb{N},\ b(i) \le b(i+1)\}$、$T_b := \{s \in \mathbb{N}^{<\mathbb{N}} : \forall i < |s|,\ s(i) \le b(i)\}$、$[s] := \{x \in \mathbb{P} : \forall i < |s|,\ x(i) = s(i)\}$、$x|_n := (x(0), \dots, x(n-1))$（$x|_0 := \langle\rangle$、`[L-0039]`）、$z_s := s^\frown 0^\omega$ とおき、閾値制限部分空間
$$C_{\mathrm{cw}}^{\mathrm{gap}} := \{f \in C_{\mathrm{cw}} : f(0^\omega) = 0 \ \land\ \forall x \in \mathbb{P},\ f(x) \in \{0\} \cup [1, \infty)\}$$
（$E$ からの部分空間位相 $\tau_{\mathrm{gap}}$）に対し、各 $b \in \mathbb{B}$ で $O_b := \{f \in C_{\mathrm{cw}}^{\mathrm{gap}} : f(b) = 0\}$ と定める。このとき $\{O_b : b \in \mathbb{B}\}$ は $\mathbf{0}$ における $(C_{\mathrm{cw}}^{\mathrm{gap}}, \tau_{\mathrm{gap}})$ の単一 CP clopen 近傍基であり、したがって $\mathbf{0} \in C_{\mathrm{CP}}(C_{\mathrm{cw}}^{\mathrm{gap}}) \subseteq A_H(C_{\mathrm{cw}}^{\mathrm{gap}})$（`[L-0188]` の定義）が成り立つ。
仮定: ['$\\mathbb{N}, \\mathbb{P}, E, C_{\\mathrm{cw}}, K_b$ は `[L-0595]`（および `[L-0030]`(1)・`[L-0047]`(2)）の通りである', 'ZFC の選択公理（`Classical.choice`；証明 3 での $s_n \\in A$ の選択）を使用する（$\\mathbb{N}^{<\\mathbb{N}}$ の明示的整列でも回避可）']

## L-0599（非形式検証済み/未着手）
`[L-0595]`, `[L-0597]`, `[L-0598]` の記号のもと（$E := C_k(\mathbb{P}, \mathbb{R}) = C_{\mathcal{K}(\mathbb{P})}(\mathbb{P}, \mathbb{R})$、`[L-0030]`(1)・`[L-0047]`(2)；$C_{\mathrm{CP}}, A_H$ は `[L-0188]` の定義）、次の 3 つの真部分集合（いずれも $E$ からの部分空間位相を付与）を考える：
- $C_{\mathrm{cw}}^0 := \{f \in C_{\mathrm{cw}} : f(0^\omega) = 0\}$、
- $C_{\mathrm{cw}}^{\mathrm{sup}} := \{f \in C_{\mathrm{cw}}^0 : \forall x, y \in \mathbb{P},\ f(x + y) \ge f(x) + f(y)\}$（座標ごとの和 $(x+y)(i) := x(i) + y(i)$）、
- $C_{\mathrm{cw}}^{\mathrm{gap}} := \{f \in C_{\mathrm{cw}}^0 : \forall x \in \mathbb{P},\ f(x) \in \{0\} \cup [1, \infty)\}$。
このとき次が成り立つ：
1. $C_{\mathrm{cw}}^0$ は $C_{\mathrm{cw}}$ の真の非空閉・非退化（非可算・非離散）・尖錐（$C_{\mathrm{cw}}^0 \cap (-C_{\mathrm{cw}}^0) = \{\mathbf{0}\}$）・非線形・非対称・`[L-0328]` の `(P)` 非充足な閉凸錐であり、`Proj.IsM3(C_{\mathrm{cw}}^0)`、`[L-0586]` の条件 `(EB)`（よって `[L-0559]`(3d) の第一類・稠密 Baire なしおよび `[L-0587]`(a) の仮定不成立）、全点非第一可算（`[L-0559]`(3a)）、およびすべての非空開集合が非 $F_\sigma$-距離化可能（`[L-0559]`(3c)）をすべて満たす。しかも `[L-0597]` の条件 (M0), (M1), (M2), (M3) を満たすため、`[L-0597]` より $\mathbf{0} \in C_{\mathrm{CP}}(C_{\mathrm{cw}}^0) \subseteq A_H(C_{\mathrm{cw}}^0)$ である。
2. $C_{\mathrm{cw}}^{\mathrm{sup}}$ は $C_{\mathrm{cw}}^0$ の真の非空閉・非退化・尖錐・非線形・非対称・`[L-0328]` の `(P)` 非充足な閉凸錐であり、`Proj.IsM3(C_{\mathrm{cw}}^{\mathrm{sup}})`、`(EB)`（よって `[L-0559]`(3d) および `[L-0587]`(a) の仮定不成立）、全点非第一可算（`[L-0559]`(3a)）を満たす。しかも (M0), (M1), (M2), (M3) を満たすため、`[L-0597]` より $\mathbf{0} \in C_{\mathrm{CP}}(C_{\mathrm{cw}}^{\mathrm{sup}}) \subseteq A_H(C_{\mathrm{cw}}^{\mathrm{sup}})$ である。
3. $C_{\mathrm{cw}}^{\mathrm{gap}}$ は $C_{\mathrm{cw}}^0$ の真の非空閉・非退化・非線形・非凸・`[L-0328]` の `(P)` 非充足な閾値制限部分空間であり、`Proj.IsM3(C_{\mathrm{cw}}^{\mathrm{gap}})`、`(EB)`（よって `[L-0559]`(3d) および `[L-0587]`(a) の仮定不成立）、全点非第一可算（`[L-0559]`(3a)）、および各非空開集合が $Z_1 = P_{\mathrm{fan}}^{\mathbb{N}}$（`[L-0576]`）の閉コピーを含み非 $F_\sigma$-距離化可能（`[L-0559]`(3c)）かつ `(e2), (e3), (e4), (e5), (e6), (e7)` 近傍なしをすべて満たす。しかも `[L-0598]` より $\mathbf{0} \in C_{\mathrm{CP}}(C_{\mathrm{cw}}^{\mathrm{gap}}) \subseteq A_H(C_{\mathrm{cw}}^{\mathrm{gap}})$ である。
仮定: ['$\\mathbb{N}, \\mathbb{P}, E, C_{\\mathrm{cw}}, K_b, \\tilde{\\phi}_\\eta$ は `[L-0595]`（および `[L-0030]`(1)・`[L-0047]`(2)）の通りである', '$C_{\\mathrm{CP}}, A_H$ は `[L-0188]` の定義である', 'ZFC の選択公理（`Classical.choice`）を使用する']

## L-0648（非形式検証済み/未着手）
背景理論は ZFC（選択公理 Classical.choice を含む）とする。ℕ := {0, 1, 2, ...}、ℕ_{≥ 1} := {n ∈ ℕ : n ≥ 1}、ℙ := ℕ^ℕ（離散位相を持つ ℕ の可算直積空間）、0^ω ∈ ℙ をすべての i ∈ ℕ で 0^ω(i) = 0 を満たす列とする。ℙ 上の座標ごとの半順序を x ≤ y :⇔ ∀ i ∈ ℕ, x(i) ≤ y(i)、座標ごとの和を (x + y)(i) := x(i) + y(i)、射影を π_m(x) := x(m)（m ∈ ℕ）とする。有限列集合を ℕ^{<ℕ} := ⋃_{n ∈ ℕ} ℕ^n、s ∈ ℕ^n の長さを |s| := n、空列を ⟨⟩、始切片関係を s ⊆ t :⇔ |s| ≤ |t| ∧ (∀ i < |s|, s(i) = t(i))、真始切片を s ⊊ t :⇔ s ⊆ t ∧ |s| < |t|、連接を s⌢j ∈ ℕ^{|s|+1}（i < |s| で s(i)、i = |s| で j）、切り詰めを s|_i := (s(0), ..., s(i-1))（0 ≤ i ≤ |s|、s|_0 := ⟨⟩）および x|_n := (x(0), ..., x(n-1))（x ∈ ℙ、n ∈ ℕ、x|_0 := ⟨⟩）とする。基本円筒集合を [s] := {x ∈ ℙ : ∀ i < |s|, x(i) = s(i)}（[L-0039]）、点 z_s ∈ ℙ を i < |s| で s(i)、i ≥ |s| で 0 をとる点とする。𝔹 := {b ∈ ℕ^ℕ : ∀ i ∈ ℕ, b(i) ≤ b(i+1)}、各 b ∈ ℕ^ℕ に対し K_b := ∏_{i ∈ ℕ} {0, ..., b(i)}、各 b ∈ 𝔹 に対し T_b := {s ∈ ℕ^{<ℕ} : ∀ i < |s|, s(i) ≤ b(i)} とおく。𝒦(ℙ) を ℙ のコンパクト部分集合全体、E := C_k(ℙ, ℝ)（コンパクト開位相 τ_E）、𝟎 ∈ E を恒等的に 0 をとる定数関数とし、各 f ∈ E, K ∈ 𝒦(ℙ), ε > 0 に対し B(f; K, ε) := {g ∈ E : ∀ x ∈ K, |g(x) - f(x)| < ε} とおく（[L-0047](2)）。C_cw := {f ∈ E : ∀ x, y ∈ ℙ, x ≤ y ⇒ f(x) ≤ f(y)}、および劣加法部分集合 C_cw^{sub} := {f ∈ C_cw : f(0^ω) = 0 ∧ (∀ x, y ∈ ℙ, f(x + y) ≤ f(x) + f(y))} に E からの部分空間位相 τ_{sub} := {O ∩ C_cw^{sub} : O ∈ τ_E} を与える。C_cw^{sub} における閉包を cl_{C_cw^{sub}}(·)、c ∈ ℝ と W ⊆ E に対し cW := {cg : g ∈ W}、C_CP(·) と A_H(·) は [L-0188] の定義による。主張：𝟎 ∈ C_CP(C_cw^{sub})（したがって [L-0188] の定義より 𝟎 ∈ A_H(C_cw^{sub})）。すなわち、(C_cw^{sub}, τ_{sub}) において定数関数 𝟎 は単一の閉包保存（CP）開近傍基を持つ。
仮定: ['背景理論は ZFC（選択公理 Classical.choice：[L-0047] ステップ 2 経由（[L-0595] も [L-0047] に依存）、補助事実 (S2) ステップ 4 の有限ブロック全単射 β_t 固定、および主証明ステップ 4 の表示 (n_U, b_U) 選択）']

## L-0652（非形式検証済み/未着手）
ℕ := {0, 1, 2, …}、ℙ := ℕ^ℕ（離散空間 ℕ の可算直積位相）、E := C_k(ℙ, ℝ)（連続関数 ℙ → ℝ の全体にコンパクト開位相を入れた空間）とする。α, β ∈ ℕ^ℕ について α ≤ β は「全ての i ∈ ℕ で α(i) ≤ β(i)」を意味する。次が成り立つ。
(1) 全ての f ∈ E に対し、f の近傍からなる族 (N_α)_{α ∈ ℕ^ℕ} で、α ≤ β ならば N_β ⊆ N_α であり、f の任意の近傍がある N_α を含むものがある。
(2) E の全ての部分空間 Y は WAP である。すなわち、Y の閉でない任意の部分集合 A に対し、q ∈ cl_Y(A) ∖ A と F ⊆ A で cl_Y(F) = F ∪ {q} となるものがある。
(3) E の全ての部分空間は M_1 空間（SPEC.md §2.4 / Proj.IsM1）である。
仮定: ['なし（ZFC と依存補題のみ）']

## L-0423（非形式検証済み/未着手）
位相空間は `Type 0` のものとする。(1) $X$ を $M_3$ 空間（`SPEC.md` §2.6、空を許す）とする。高々可算集合 $J$ と位相空間の族 $\{W_j\}_{j\in J}$ があり、各 $W_j$ は部分空間として距離化可能な閉集合の可算和（空集合を許す）で、$X$ は $\prod_{j\in J}W_j$ に位相埋め込みできるとする（パラコンパクト性も分離公理も $W_j$ に仮定しない）。このとき $X$ は $M_1$ 空間（`Proj.IsM1`）である。(2) [L-0069] の $\mu$-空間の定義の「$F_\sigma$-距離化可能」を「距離化可能な閉部分空間の可算和」と読むと、$M_3$ である $\mu$-空間は $M_1$ 空間で、$M_3$ である $\mu$-空間の任意の部分空間も $M_1$ 空間である。(3) 同じ読みの下で、命題 (T)「全ての $M_1$ 空間は $\mu$-空間である」を仮定すれば、全ての $M_3$ 空間は $M_1$ 空間である。（(T) の真偽は主張しない。）
仮定: ['X は M_3 空間', 'X は、距離化可能な閉部分空間の可算和である空間の高々可算積に埋め込める']

## L-0380（非形式検証済み/未着手）
$\mathbb N=\{0,1,2,\dots\}$、$\mathbb P=\mathbb N^{\mathbb N}$、$X=C_k(\mathbb P,\mathbb R)$ とし、$K_b$、$T_b$、$z_s$、$W_b$、$\mathbb B$（非減少列の全体）は [L-0268] の定義による。$x\ne y$ なら $\rho(x,y):=2^{-\min\{i:x(i)\ne y(i)\}}$、$\rho(x,x):=0$ とし、$x\in\mathbb P$ に対し $g_x(y):=1-\tfrac12\rho(x,y)$ とおく。$D=\{d_0,d_1,\dots\}$ と $J=\{(n,b)\in\mathbb N\times\mathbb B:d_0,\dots,d_n\in K_b\}$ は [L-0269] の証明の番号づけと添字集合とし、$\mathcal U:=\{2^{-n}W_b:(n,b)\in J\}$ とする。$\sigma$-mosaical は [L-0378] の定義（mosaical な族の可算和。mosaical とは、$\sigma$-離散な閉被覆で、その各元の上で「点を含む元の全体」が一定になるものがあること）による。このとき次が成り立つ。
(1) $x\mapsto g_x$ は $\mathbb P$ から $X$ への連続写像である。
(2) 全ての $x\in\mathbb P$、$b\in\mathbb B$ で、$g_x\in W_b\iff x\notin K_b$。
(3) $\mathbb B'\subseteq\mathbb B$ で $\bigcup_{b\in\mathbb B'}K_b$ が $\mathbb P$ で痩せていないならば、$\{W_b:b\in\mathbb B'\}$ は $\sigma$-mosaical でない。
(4) $\{W_b:b\in\mathbb B\}$ は $\sigma$-mosaical でない。
(5) $\mathcal U$ は $\sigma$-mosaical でなく、空でない任意の $D'\subseteq X$ について $\{d+U:d\in D',\ U\in\mathcal U\}$ も $\sigma$-mosaical でない。
（$X$ が $\mu$-空間かどうかは主張しない。）
仮定: ['具体的な空間と族についての主張で、ほかの仮定はない。']

## L-0328（非形式検証済み/未着手）
$\mathbb P=\mathbb N^{\mathbb N}$ とし、$M$ を可分距離化可能空間（$M=\emptyset$ を許す）、$F\subseteq C_k(\mathbb P,M)$（コンパクト開位相、部分空間位相を入れる）を次の性質 (P) を持つ任意の部分集合（閉でなくてよい、空でもよい）とする。(P)：全ての $f,g\in F$ と clopen 集合 $U\subseteq\mathbb P$ に対し、$U$ 上 $g$、$\mathbb P\setminus U$ 上 $f$ である写像は $F$ に属する。このとき $F$ は $M_3$ 空間かつ $M_1$ 空間（`Proj.IsM3` かつ `Proj.IsM1`）である。とくに、任意の部分集合の族 $S_x\subseteq M$（$x\in\mathbb P$。閉性も $x$ についての正則性も仮定しない）に対し、$\{f\in C_k(\mathbb P,M):\forall x,\ f(x)\in S_x\}$ は $M_1$ 空間である。
仮定: ['M は可分距離化可能空間', 'F は C_k(P,M) の部分集合で、clopen 集合上の貼り合わせ (P) で閉じている']

## X-0233
{"id": "X-0233", "round": "R50", "source": "R50-P2", "statement": "方法の限界：非定数点 $f_0 \\in C_{\\mathrm{cw}}$ に対する単純平行移動シフト $g := f_0 + \\tilde{\\phi}_\\eta \\circ (f - f_0)$ を用いて `L-0596` の接近条件（$g(x) - f_0(x) > 3$ かつ $g(y) - f_0(y) < 2$）を $C_{\\mathrm{cw}}$ 内で同時に満たせるという主張は偽である。", "counterexample": "$x := 0^\\omega \\le y := 1 \\frown 0^\\omega$、$f_0 := \\mathbf{1}_{\\{z \\in \\mathbb{P} : z(0) \\ge 1\\}} \\in C_{\\mathrm{cw}}$（$f_0(x) = 0,\\ f_0(y) = 1$）、$f := 3 \\cdot \\mathbf{1} \\in C_{\\mathrm{cw}}$（$f(x) = 3,\\ f(y) = 3$）とおくと $u := f - f_0$ は $u(x) = 3,\\ u(y) = 2$。任意の $g \\in C_{\\mathrm{cw}}$ に対して $g(x) - f_0(x) > 3$（すなわち $g(x) > 3$）と $g(y) - f_0(y) < 2$（すなわち $g(y) < 3$）は $3 < g(x) \\le g(y) < 3$ となり両立しない。", "how_verified": "`R50-P2` 行き詰まった箇所 2 で構成し、`rounds/R50/verdicts/P2.json` で検算確認。方法の限界"}

## X-0234
{"id": "X-0234", "round": "R50", "source": "R50-P2", "statement": "方法の限界：`[L-0268]` の $W_b$ における下方向切断（$g = (1-\\eta) f \\cdot \\mathbf{1}_{\\mathbb{P} \\setminus U}$）をそのまま $C_{\\mathrm{cw}}$ に制限した (β) 接近論法は偽である。", "counterexample": "$s \\in \\mathbb{N}^{<\\mathbb{N}}$、$z_s := s^\\frown 0^\\omega$、$y \\in [s]$ とおくと $z_s \\le y$ が成り立つため、$f \\in C_{\\mathrm{cw}}$ が $f(z_s) > 1/2$ を満たすとき、$g(z_s) > 1/2$ を保ったまま $g(y) < 1/2$ に落とすことは $g \\in C_{\\mathrm{cw}}$ の座標単調性に反する。", "how_verified": "`R50-P2` 探索の記録 1 で確認（下方向切断を上方閉 clopen 集合上の上方向加算に反転した `L-0596` で解決済み）。方法の限界"}

## X-0258
{"id": "X-0258", "round": "R56", "source": "R56-P2", "statement": "決定的（方向全体を閉じる）：空間 C_cw^{sub} := {f ∈ C_k(ℕ^ℕ, ℝ) : f(0^ω) = 0 ∧ 単調 ∧ 劣加法}（部分空間位相 τ_{sub}）において、定数関数 𝟎 が 𝟎 ∉ C_CP(C_cw^{sub})（したがって K_H(C_cw^{sub}) = {𝟎} 型の反例候補になる）という主張は偽である。", "counterexample": "L-0648（R56-P2 の定理）が ZFC で 𝟎 ∈ C_CP(C_cw^{sub})（および [L-0188] の定義より 𝟎 ∈ A_H(C_cw^{sub})、したがって 𝟎 ∉ K_H(C_cw^{sub})）を自己完結に証明した。なお C_cw^{sub} 全体の Proj.IsM1 性自体は未確定である。", "how_verified": "R56-P2 の全証明を P2.json（合格, confidence: 0.94）および cross.json（支持）が独立検算し、R55 cross.json の疑義（X-0255）が完全解消されたことを確認した。決定的（方向全体を閉じる）"}

## X-0259
{"id": "X-0259", "round": "R56", "source": "R56-P2 / cross.json", "statement": "決定的（方向全体を閉じる）：E := C_k(ℕ^ℕ, ℝ) の単調・凸・劣加法型部分空間から 𝟎 ∉ C_CP となる M_3 ∧ ¬M_1 反例を構成する探索路線（R56-P2 計画 (d) の継続条件に該当）。", "counterexample": "既知の [L-0597]（C_cw）・[L-0598]（C_cw^{gap}）・[L-0599]（C_cw^0, C_cw^{sup}）に加え、残る最後の反例候補 C_cw^{sub} でも L-0648 により 𝟎 ∈ C_CP(C_cw^{sub}) が確立された。また L-0645(1)（P_3(Y, O) = C_CP(R) ∩ M）との組み合わせにより、仮に C_cw^{sub} と同相な空間を M_1 空間の正則閉部分空間 R = cl_Y(O) として埋め込めても 𝟎 の像は自動的に P_3(Y, O) に属するため、𝟎 を特異点とする (P1-M) 反例も C_cw^{sub} からは作れない。", "how_verified": "R56-P2 検証判定（P2.json target_match_note）が計画 (d) の「E の部分空間の反例探索路線を行き止まりとして閉じる」条件の充足を確認し、cross.json も L-0648 + L-0645(1) の組合せによる事前除外を確認した。決定的（方向全体を閉じる）"}

