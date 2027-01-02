## L-0606 [非形式検証済み/未着手] deps=['L-0013', 'L-0047', 'L-0188', 'L-0385', 'L-0386', 'L-0387', 'L-0388'] 証明: ledger/proofs/L-0606.md
仮定: ['ℙ := ℕ^ℕ は離散 ℕ の可算直積位相空間、E := C_k(ℙ, ℝ) はコンパクト開位相（[L-0047](2)）、A(E) := (A_a(E), τ_T) は [L-0385] の自由 Abel 位相群。', 'E は空でない（定数 0 関数 𝟎 ∈ E）。[L-0047](2) より E は M_3 かつ T_3、[L-0013] より正規、よって [標準: Urysohn の補題] より Tychonoff であり T_1 かつ正則ゆえ Hausdorff である。', '参照補題ヘッダ確認: [L-0013], [L-0188] は形式検証済み（未検証前提なし）。[L-0385], [L-0386], [L-0387], [L-0388] は非形式検証済み（ヘッダ未検証前提: なし）。[L-0047] は非形式検証済み（ヘッダ未検証前提: 選択公理（可算選択 / Classical.choice：ステップ 2））。']
ℕ := {0, 1, 2, …}、ℙ := ℕ^ℕ（離散空間 ℕ の可算直積位相空間）、E := C_k(ℙ, ℝ)（コンパクト開位相、[L-0047](2)）、A(E) := (A_a(E), τ_T) を E 上の自由 Abel 群に標準写像 η : E → A_a(E)（η(x) = [x]）を連続にする最も細かい群位相 τ_T を入れた Abel 位相群（[L-0385](1)(4)）とする。supp, deg, S_{≤ n} は [L-0387] の通りとし、Y_{3,1} := S_{≤ 3} ∩ deg^{-1}(1) ⊆ A(E)、Y_{2,d} := S_{≤ 2} ∩ deg^{-1}(d) ⊆ A(E)（d ∈ ℤ；いずれも A(E) の部分空間位相）とおく。また C_CP(·), A_H(·) は [L-0188] の定義による。このとき次が成り立つ。(a) A(E) は Hausdorff かつ正則（したがって T_3）である。よって A(E) の任意の部分空間（とくに Y_{3,1}, Y_{3,1} ∖ S_{≤ 2}, Y_{3,1} ∖ η(E)）は Hausdorff かつ T_3 である。(b) η(E) = S_{≤ 1} ∩ deg^{-1}(1) および Y_{2,1} = S_{≤ 2} ∩ deg^{-1}(1) は Y_{3,1} の閉集合である。また任意の d ∈ ℤ ∖ {0} に対し η_d : E → Y_{2,d}, η_d(x) := d[x] は E から η_d(E) = S_{≤ 1} ∩ Y_{2,d} への位相同型であり、η_d(E) は Y_{2,d} の閉集合である。(c) 任意の x_0 ∈ E に対し、写像 x ↦ [x + x_0] を延ばす群準同型 T_{x_0} : A(E) → A(E) は A(E) の自己同相写像であり、S_{≤ n} と deg を保存する。したがって T_{x_0}|_{Y_{3,1}} は [𝟎] を [x_0] に移す Y_{3,1} の自己同相写像である。とくに、すべての x_0 ∈ E について [x_0] ∈ C_CP(Y_{3,1}) ⇔ [𝟎] ∈ C_CP(Y_{3,1}) および [x_0] ∈ A_H(Y_{3,1}) ⇔ [𝟎] ∈ A_H(Y_{3,1}) が成り立つ。

## L-0607 [非形式検証済み/未着手] deps=['L-0013', 'L-0047', 'L-0385', 'L-0387', 'L-0401'] 証明: ledger/proofs/L-0607.md
仮定: ['E := C_k(ℙ, ℝ)（[L-0047](2) より T_1 かつ T_3、[L-0013] より正規）、A(E) は [L-0385] の自由 Abel 位相群。', 'r ≥ 1、x_1, …, x_r ∈ E は相異なり、V_1, …, V_r ⊆ E は x_i ∈ V_i なる互いに素な開集合。', '参照補題ヘッダ確認: [L-0013] は形式検証済み（未検証前提なし）。[L-0385], [L-0401] は非形式検証済み（ヘッダ未検証前提: なし）。[L-0047] は非形式検証済み（ヘッダ未検証前提: 選択公理（可算選択 / Classical.choice：ステップ 2））。']
ℕ := {0, 1, 2, …}、ℙ := ℕ^ℕ（離散空間 ℕ の可算直積位相空間）、E := C_k(ℙ, ℝ)（コンパクト開位相、[L-0047](2)）、A(E) := (A_a(E), τ_T) を [L-0385] の自由 Abel 位相群、𝒲(E), U(W) を [L-0385] の通り、supp を [L-0387] の通りとする。r ≥ 1 とし、x_1, …, x_r ∈ E を相異なる点、V_1, …, V_r ⊆ E をそれぞれ x_i ∈ V_i を満たす互いに素な開集合とする。(1) 連続関数 φ_1, …, φ_r : E → [0, 1] で φ_i(x_i) = 0 かつ φ_i|_{E ∖ V_i} = 1 を満たすものが存在する。このとき ρ(u, v) := ∑_{i=1}^r |φ_i(u) - φ_i(v)| は E 上の連続擬距離であり、(a) i ≠ j なら ρ(x_i, x_j) = 2、(b) 任意の u ∈ E と i ∈ {1, …, r} で ρ(u, x_i) < 1 ⇒ u ∈ V_i が成り立つ。(2) W_k := {(u, v) ∈ E × E : ρ(u, v) < 4^{-k}}（k ≥ 1）とおくと、W = (W_k)_{k ≥ 1} ∈ 𝒲(E) かつ各 W_k は対称である。任意の w ∈ U(W) に対し、ある L ≥ 1 と (a_s, b_s) ∈ W_s（1 ≤ s ≤ L）で w = ∑_{s=1}^L ([a_s] - [b_s]) と表される。このとき {a_s, b_s : 1 ≤ s ≤ L} ∪ supp w を含む任意の有限頂点集合 V 上の無向多重グラフ（辺は s ∈ {1, …, L} に対する {a_s, b_s}）において、同じ連結成分に属する任意の 2 頂点 u, v ∈ V は ρ(u, v) < 1/3 を満たす。(3) とくに g = ∑_{i=1}^r a_i[x_i]（a_i ∈ ℤ ∖ {0}）、h = ∑_v h_v[v] ∈ A(E) が w := h - g ∈ U(W) を満たすとき、上の有限頂点集合 V が supp g ∪ supp h も含むとすれば、x_1, …, x_r は相異なる r 個の連結成分 C_1, …, C_r に属し、各 i で C_i ⊆ V_i かつ ∑_{v ∈ C_i} h_v = a_i（とくに C_i ∩ supp h ≠ ∅）が成り立ち、その他の任意の連結成分 C では ∑_{v ∈ C} h_v = 0 が成り立つ。

## L-0608 [非形式検証済み/未着手] deps=['L-0005', 'L-0047', 'L-0188', 'L-0269', 'L-0281', 'L-0385', 'L-0387', 'L-0578', 'L-0606', 'L-0607'] 証明: ledger/proofs/L-0608.md
仮定: ['ℙ := ℕ^ℕ は離散 ℕ の可算直積位相空間、E := C_k(ℙ, ℝ)（[L-0047](2)）、A(E) := (A_a(E), τ_T)（[L-0385]）、Y_{3,1} := S_{≤ 3} ∩ deg^{-1}(1) ⊆ A(E)。', '参照補題ヘッダ確認: [L-0005], [L-0188], [L-0281] は形式検証済み（未検証前提なし）。[L-0385], [L-0578], [L-0606], [L-0607] は非形式検証済み（[L-0047] 経由 AC 以外なし）。[L-0047] ヘッダ未検証前提: AC（ステップ 2）。[L-0269] ヘッダ未検証前提: 同ラウンド候補 L-0268（[L-0268] ヘッダに L-0267 あり）。']
ℕ := {0, 1, 2, …}、ℙ := ℕ^ℕ（離散 ℕ の可算直積位相空間）、E := C_k(ℙ, ℝ)（コンパクト開位相、[L-0047](2)）、A(E) := (A_a(E), τ_T) を [L-0385] の自由 Abel 位相群、supp, deg, S_{≤ n} を [L-0387] の通り、Y_{3,1} := S_{≤ 3} ∩ deg^{-1}(1) ⊆ A(E)（部分空間位相）、C_CP(·), A_H(·) を [L-0188] の通りとする。このとき次が成り立つ。(1) E^3 は E と同相であり、Proj.IsM3(E^3)、Proj.IsM1(E^3)、かつ C_CP(E^3) = E^3 である。(2) U_3 := {(x_1, x_2, x_3) ∈ E^3 : x_1, x_2, x_3 は相異なる} は E^3 の開部分空間であり、Proj.IsM3(U_3)、Proj.IsM1(U_3)、かつ C_CP(U_3) = U_3 である。(3) ℐ^* := {(a_1, a_2, a_3) ∈ (ℤ ∖ {0})^3 : a_1 + a_2 + a_3 = 1} とし、各 a ∈ ℐ^* に対し Φ_a : U_3 → Y_{3,1} ∖ S_{≤ 2}, Φ_a(x_1, x_2, x_3) := a_1[x_1] + a_2[x_2] + a_3[x_3] と定める。このとき Φ_a は連続かつ開写像であり、O_a := Φ_a(U_3) は Y_{3,1} の開集合である。とくに、Y_{3,1} ∖ S_{≤ 2} は Y_{3,1} の開部分空間であり、Proj.IsM3(Y_{3,1} ∖ S_{≤ 2})、Proj.IsM1(Y_{3,1} ∖ S_{≤ 2})、および Y_{3,1} ∖ S_{≤ 2} ⊆ C_CP(Y_{3,1}) ⊆ A_H(Y_{3,1}) を満たす。

## L-0609 [非形式検証済み/未着手] deps=['L-0005', 'L-0047', 'L-0385', 'L-0387', 'L-0408', 'L-0578', 'L-0606', 'L-0607'] 証明: ledger/proofs/L-0609.md
仮定: ['E := C_k(ℙ, ℝ)（[L-0047](2)）、A(E) := (A_a(E), τ_T)（[L-0385]）。', '(1) では d ∈ ℤ ∖ {0}、P ⊆ E は開集合（P = ∅ を許す）。(2) では m_0 ∈ ℤ ∖ {0, 1}、P, R ⊆ E は互いに素な開集合（空集合を許す）。', '参照補題ヘッダ確認: [L-0005] は形式検証済み（未検証前提なし）。[L-0385], [L-0408], [L-0578] は非形式検証済み（ヘッダ未検証前提: なし）。[L-0606], [L-0607] は [L-0047] 経由 AC あり。']
ℕ := {0, 1, 2, …}、ℙ := ℕ^ℕ（離散 ℕ の可算直積位相空間）、E := C_k(ℙ, ℝ)（[L-0047](2)）、A(E) := (A_a(E), τ_T)（[L-0385]）、supp, deg, S_{≤ n}（[L-0387]）、Y_{3,1} := S_{≤ 3} ∩ deg^{-1}(1)、Y_{2,d} := S_{≤ 2} ∩ deg^{-1}(d)、η_d(x) := d[x]（[L-0606](b)）とする。d ∈ ℤ ∖ {0} と開集合 P ⊆ E に対し、Y_{2,d}(P) := {g ∈ Y_{2,d} : supp g ⊆ P}（Y_{2,d} の部分空間位相）および η_d(P) := {d[x] : x ∈ P} ⊆ Y_{2,d}(P) とおく。(1) Y_{2,d}(P) は Y_{2,d} の開部分空間であり、Proj.IsM3(Y_{2,d}(P)) かつ Proj.IsM1(Y_{2,d}(P)) である。また η_d(P) は Y_{2,d}(P) の閉集合であり、η_d|_P : P → η_d(P) は位相同型である。(2) m_0 ∈ ℤ ∖ {0, 1} と互いに素な開集合 P, R ⊆ E に対し、Z(m_0; P, R) := (Y_{2, m_0}(P) × η_{1-m_0}(R)) ∪ (η_{m_0}(P) × Y_{2, 1-m_0}(R)) ⊆ Y_{2, m_0}(P) × Y_{2, 1-m_0}(R)（直積空間の部分空間位相）および O(m_0; P, R) := {h_1 + h_2 : (h_1, h_2) ∈ Z(m_0; P, R)} ⊆ Y_{3,1} とおく。このとき O(m_0; P, R) は Y_{3,1} の開集合であり、加法写像 α : Z(m_0; P, R) → O(m_0; P, R), α(h_1, h_2) := h_1 + h_2 は位相同型である。(3) とくに任意の g = m_0[x_0] + (1 - m_0)[y_0] ∈ Y_{2,1} ∖ η(E)（x_0 ≠ y_0, m_0 ∈ ℤ ∖ {0, 1}）と互いに素な開近傍 P ∋ x_0, R ∋ y_0 in E に対し、g ∈ O(m_0; P, R) である。

## L-0610 [非形式検証済み/未着手] deps=['L-0002', 'L-0004', 'L-0005', 'L-0047', 'L-0188', 'L-0269', 'L-0281', 'L-0385', 'L-0402', 'L-0405', 'L-0453', 'L-0606', 'L-0608', 'L-0609'] 証明: ledger/proofs/L-0610.md
仮定: ['E := C_k(ℙ, ℝ)（[L-0047](2)）、A(E) := (A_a(E), τ_T)（[L-0385]）。', 'm_0 ∈ ℤ ∖ {0, 1}、P, R ⊆ E は互いに素な開集合（空集合を許す）。', '参照補題ヘッダ確認: [L-0002], [L-0004], [L-0005], [L-0188], [L-0281] は形式検証済み（未検証前提なし）。[L-0385], [L-0402], [L-0405], [L-0453] は非形式検証済み（ヘッダ未検証前提: なし）。[L-0047] ヘッダ未検証前提: AC（ステップ 2）。[L-0269] ヘッダ未検証前提: 同ラウンド候補 L-0268（[L-0268] ヘッダに L-0267 あり）。本証明ステップ 2・4 でも添字族上の選択公理を使用。']
ℕ := {0, 1, 2, …}、ℙ := ℕ^ℕ（離散 ℕ の可算直積位相空間）、E := C_k(ℙ, ℝ)（[L-0047](2)）、A(E) := (A_a(E), τ_T)（[L-0385]）、Y_{2,d}(P), η_d(P), Z(m_0; P, R) を [L-0609] の通り、C_CP(·) を [L-0188] の通りとする。任意の m_0 ∈ ℤ ∖ {0, 1} および互いに素な開集合 P, R ⊆ E に対し、空間 Z(m_0; P, R) は Proj.IsM3(Z(m_0; P, R))、Proj.IsM1(Z(m_0; P, R))、および C_CP(Z(m_0; P, R)) = Z(m_0; P, R) を満たす。

## L-0611 [非形式検証済み/未着手] deps=['L-0004', 'L-0005', 'L-0006', 'L-0012', 'L-0013', 'L-0029', 'L-0030', 'L-0047', 'L-0188', 'L-0281', 'L-0385', 'L-0387', 'L-0578', 'L-0606', 'L-0608', 'L-0609', 'L-0610'] 証明: ledger/proofs/L-0611.md
仮定: ['E := C_k(ℙ, ℝ)（[L-0047](2)）、A(E) := (A_a(E), τ_T)（[L-0385]）、Y_{3,1} := S_{≤ 3} ∩ deg^{-1}(1) ⊆ A(E)。', '参照補題ヘッダ確認: [L-0004], [L-0005], [L-0006], [L-0013], [L-0188], [L-0281] は形式検証済み（未検証前提なし）。[L-0012], [L-0030], [L-0578] は非形式検証済み（ヘッダ未検証前提: なし）。[L-0606], [L-0608], [L-0609], [L-0610] は同バッチ候補（[L-0047] 経由 AC および [L-0269] 経由 L-0268/L-0267 あり）。本証明ステップ 1 で添字族上の選択公理を使用。']
ℕ := {0, 1, 2, …}、ℙ := ℕ^ℕ（離散 ℕ の可算直積位相空間）、E := C_k(ℙ, ℝ)（[L-0047](2)）、A(E) := (A_a(E), τ_T)（[L-0385]）、supp, deg, S_{≤ n}（[L-0387]）、Y_{3,1} := S_{≤ 3} ∩ deg^{-1}(1)、Y_{2,d} := S_{≤ 2} ∩ deg^{-1}(d)、η : E → A(E)（η(x) = [x]）とし、C_CP(·), E_{¬CP}(·), A_H(·), K_H(·) は [L-0188] の定義による。開部分空間 X := Y_{3,1} ∖ η(E) は Proj.IsM3(X) かつ Proj.IsM1(X) を満たす。したがって K_H(Y_{3,1}) ⊆ E_{¬CP}(Y_{3,1}) ⊆ η(E) = {[x] : x ∈ E} が成り立つ。さらに、E_{¬CP}(Y_{3,1}) = ∅（同値に [𝟎] ∈ C_CP(Y_{3,1})、および C_CP(Y_{3,1}) = Y_{3,1}）または E_{¬CP}(Y_{3,1}) = η(E)（同値に [𝟎] ∉ C_CP(Y_{3,1})、このときとくに ¬Proj.IsM1(Y_{3,1})）のいずれかが成り立つ。

## L-0385 [非形式検証済み/未着手] deps=[] 証明: ledger/proofs/L-0385.md
仮定: ['$X$ は空でない位相空間である（$X=\\emptyset$ なら $U(W)=\\emptyset$ となり $0$ を含まないので除く）。', '(3) の $H$ は Abel 位相群である。', '(5) の $G$ は Abel 位相群である（Abel を外すと (5) は偽である）。']
$X$ を空でない位相空間（分離公理は仮定しない）、$A_a(X)$ を集合 $X$ 上の自由 Abel 群、$\eta:X\to A_a(X)$ を標準的な写像とする。$\mathcal W(X)$ を、$X\times X$ の対角線 $\Delta_X$ を含む開集合の列 $W=(W_i)_{i\ge1}$ の全体とする。$R\subseteq X\times X$ に対し $R^{-1}:=\{(b,a):(a,b)\in R\}$、$R^{\pm}:=\{\eta(a)-\eta(b):(a,b)\in R\cup R^{-1}\}$ とし、$W\in\mathcal W(X)$ に対し $$U(W):=\bigcup_{n\ge1}(W_1^{\pm}+W_2^{\pm}+\dots+W_n^{\pm})\subseteq A_a(X)$$ とおく。このとき次が成り立つ。
(1) $A_a(X)$ 上の群位相 $\tau_T$ で、$\{U(W):W\in\mathcal W(X)\}$ を $0$ の近傍基とするものがただ1つある。各 $U(W)$ は $\tau_T$ で開で、$U(W)=-U(W)$ である。
(2) $\eta:X\to(A_a(X),\tau_T)$ は連続である。
(3) $H$ を Abel 位相群（分離公理は仮定しない）、$f:X\to H$ を連続写像とすると、$f$ を延ばす準同型 $\hat f:A_a(X)\to H$（$\hat f\circ\eta=f$）は $\tau_T$ について連続である。
(4) $\tau_T$ は、$\eta$ を連続にする $A_a(X)$ 上の群位相のうち最も細かいものである。
(5) Abel 位相群 $G$ が $X$ を部分空間として含み、「$X$ から任意の Abel 位相群 $H$ への連続写像は、連続準同型 $G\to H$ に一意に延びる」を満たすならば、包含 $X\subseteq G$ を延ばす準同型 $(A_a(X),\tau_T)\to G$ は位相群の同型である。
(6) $\mathcal O$ を、$\Delta_X$ を含む $X\times X$ の開集合の族で、$\Delta_X$ を含む任意の開集合が $\mathcal O$ のある元を含むものとする。このとき $\{U(W):W\in\mathcal O^{\mathbb N_{\ge1}}\}$ も $\tau_T$ での $0$ の近傍基である。

## L-0386 [非形式検証済み/未着手] deps=[] 証明: ledger/proofs/L-0386.md
仮定: ['(1) では $x\\neq y$、$n\\ge1$ とし、$a_s=b_s$ となる $s$ や、同じ組の繰り返しを許す。', '(2) の $\\mathcal N$ の元は対称である。']
(1) $X$ を集合、$A_a(X)$ を $X$ 上の自由 Abel 群とし、$X$ の点とその生成元を同じ文字で書く。$x\ne y$ を $X$ の点、$n\ge1$、$(a_s,b_s)_{s=1}^{L}$ を $X\times X$ の有限列とし、$A_a(X)$ で $n(x-y)=\sum_{s=1}^{L}(a_s-b_s)$ とする。このとき、$\{1,\dots,L\}$ の互いに素な空でない部分集合 $\Sigma_1,\dots,\Sigma_n$ と、各 $\Sigma_k$ の元の並べ方 $s^k_1,\dots,s^k_{L_k}$（$\Sigma_k$ の各元がちょうど1回現れる）で、$a_{s^k_1}=x$、$b_{s^k_l}=a_{s^k_{l+1}}$（$1\le l<L_k$）、$b_{s^k_{L_k}}=y$ を満たすものがある。
(2) $G$ を Abel 位相群（加法で書く）、$S\subseteq G$、$\mathcal N$ を $V=-V$ を満たす集合からなる $0$ の近傍基とすると、$\operatorname{cl}S=\bigcap_{V\in\mathcal N}(S+V)$ である。

## L-0387 [非形式検証済み/未着手] deps=['L-0385'] 証明: ledger/proofs/L-0387.md
仮定: ['$X$ は空でない Tychonoff 空間である。', '(5) だけで、$X$ が孤立点を持たないことを仮定する。']
$X$ を空でない Tychonoff 空間（$T_1$ かつ完全正則）、$A(X)$ を、$X$ 上の自由 Abel 群 $A_a(X)$ に、標準写像 $\eta:X\to A_a(X)$ を連続にする最も細かい群位相を入れたもの（L-0385 の $\tau_T$）とする。$X$ の点とその生成元を同じ文字で書く。$g\in A(X)$ の既約表示 $g=\sum_{i\le m}n_ix_i$（$x_i$ は相異なり、$n_i\in\mathbb Z\setminus\{0\}$。$g=0$ なら $m=0$）に対し、$\operatorname{supp}g:=\{x_1,\dots,x_m\}$、$\deg g:=\sum_in_i$ とし、$n\ge0$ に対し $S_{\le n}:=\{g:|\operatorname{supp}g|\le n\}$ とおく。このとき次が成り立つ。
(1) $A(X)$ は Hausdorff である。
(2) $\eta$ は位相的埋め込みで、$\eta(X)$ は $A(X)$ の閉集合である。
(3) 全ての $n\ge0$ で $S_{\le n}$ は $A(X)$ の閉集合である。
(4) $\deg:A(X)\to\mathbb Z$（離散位相）は連続である。
(5) $X$ が孤立点を持たないならば、全ての $n\ge0$ で $S_{\le n}$ の内部は空であり、$A(X)=\bigcup_nS_{\le n}$ は第一類空間（それ自身の中で内部が空な閉集合の可算和）で、Baire 空間でない。

## L-0388 [非形式検証済み/未着手] deps=['L-0002', 'L-0006', 'L-0013', 'L-0025', 'L-0047', 'L-0140', 'L-0151', 'L-0188', 'L-0261', 'L-0269', 'L-0385', 'L-0386', 'L-0387'] 証明: ledger/proofs/L-0388.md
仮定: ['$X$ は空でない $M_3$ 空間である。', '(2) では、$X\\times X$ が $M_3$ 空間で、その全ての点が単一 CP 開近傍基を持つ。', '(3) の後半では、$X$ が $M_1$ 空間である。', '結論は部分空間 $T_0$、$S_{\\le1}$ についてのもので、$A(X)$ の開集合の族の CP 性については何も主張しない。$A(X)$ が $M_3$ であることは仮定しない。']
$X$ を空でない $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）とし、$A(X)$ を、$X$ 上の自由 Abel 群に、標準写像を連続にする最も細かい群位相を入れたもの（L-0385 の $\tau_T$）とする。$\operatorname{supp}$、$\deg$、$S_{\le n}$（台が $n$ 点以下の元の全体）は L-0387 の通りとする。$\Delta_X$ は $X\times X$ の対角線、$\mathbb N_{\ge1}$ は離散空間、$C_{\mathrm{CP}}(\cdot)$ は [L-0188] の定義（単一 CP 開近傍基を持つ点の全体）による。
$$T_0:=S_{\le2}\cap\deg^{-1}(0)=\{0\}\cup\{n(x-y):n\ge1,\ x,y\in X,\ x\ne y\}$$ とおき、部分空間位相を入れる。このとき次が成り立つ。
(1) $T_0$ は $A(X)$ の閉集合である。$Z_0:=\mathbb N_{\ge1}\times X\times X$、$F:=\mathbb N_{\ge1}\times\Delta_X$ とし、$F$ を1点 $p_F$ につぶした商空間を $Z_0/F$（[L-0140] の構成）とすると、$(n,x,y)\mapsto n(x-y)$ は同相写像 $Z_0/F\to T_0$ を導き、$p_F$ は $0$ に移る。
(2) $X\times X$ が $M_3$ 空間で $C_{\mathrm{CP}}(X\times X)=X\times X$ ならば、$T_0$ は $M_1$ 空間（`Proj.IsM1`）で、$C_{\mathrm{CP}}(T_0)=T_0$ である（$0$ を含む全ての点が、部分空間 $T_0$ で単一 CP 開近傍基を持つ）。
(3) $S_{\le1}$ は、1点空間と $(\mathbb Z\setminus\{0\})\times X$（$\mathbb Z\setminus\{0\}$ は離散）の直和と同相である。$X$ が $M_1$ 空間ならば $S_{\le1}$ も $M_1$ 空間である。
(4) $X=C_k(\mathbb N^{\mathbb N},\mathbb R)$（コンパクト開位相）は (2) と (3) の仮定を満たす。したがって $T_0$ と $S_{\le1}$ は $M_1$ 空間である。

## L-0389 [非形式検証済み/未着手] deps=['L-0002', 'L-0013', 'L-0039', 'L-0047', 'L-0362', 'L-0385', 'L-0387'] 証明: ledger/proofs/L-0389.md
仮定: ['ほかの仮定はない（ZFC）。$A(E)$ が $M_3$ であることは仮定しない。']
$\mathbb N=\{0,1,2,\dots\}$、$\mathbb P=\mathbb N^{\mathbb N}$、$E:=C_k(\mathbb P,\mathbb R)$（コンパクト開位相）とし、$A(E)$ を、$E$ 上の自由 Abel 群に、標準写像を連続にする最も細かい群位相を入れたもの（L-0385 の $\tau_T$）とする。位相空間が $F_\sigma$-距離化可能とは、部分空間として距離化可能な閉集合（空集合を許す）の可算和で表されることをいう（[L-0265]）。$k_\omega$ 空間とは、コンパクト集合の増大列 $(K_n)$ の和で、全ての $K_n$ との共通部分が $K_n$ で閉である集合が閉になる空間をいう。このとき次が成り立つ。
(1) $E$ は $F_\sigma$-距離化可能でない。
(2) $A(E)$ は第一類空間で、Baire 空間でない。
(3) $A(E)$ は $F_\sigma$-距離化可能でない。
(4) $A(E)$ は $\sigma$-コンパクトでなく、$k_\omega$ 空間でもない。
(5) $A(E)$ はどの点でも第一可算でない。
(6) $A(E)$ は、有限個の $F_\sigma$-距離化可能空間と高々可算個の距離化可能空間の積に位相埋め込みできない。

## L-0401 [非形式検証済み/未着手] deps=[] 証明: ledger/proofs/L-0401.md
仮定: ['$X$ は集合（位相は使わない）', '$L\\ge0$ は有限で、$w$ は $L$ 個の差 $[a_i]-[b_i]$ の和である']
$X$ を集合とし、$X$ 上の自由 Abel 群の中で $w=\sum_{i=1}^{L}([a_i]-[b_i])=\sum_{v}c_v[v]$（$a_i,b_i\in X$、$[v]$ は $v\in X$ の生成元）とする。$\{a_i,b_i:i\le L\}$ と $\{v:c_v\ne0\}$ を含む有限集合を頂点集合、$a_i\to b_i$（番号 $i$）を辺とする有向多重グラフを考える。このとき次が成り立つ。
(a) 辺の向きを忘れた各連結成分 $C$ で $\sum_{v\in C}c_v=0$。
(b) $N:=\sum_{c_v>0}c_v$ とすると、どの2本も辺を共有しない有向の路（1本の路の中でも辺は重複しない。頂点の再訪は許す）が $N$ 本とれて、$c_v>0$ の各頂点 $v$ からちょうど $c_v$ 本が出て、$c_v<0$ の各頂点 $v$ にちょうど $|c_v|$ 本が着く。

## L-0402 [非形式検証済み/未着手] deps=['L-0002', 'L-0013', 'L-0025', 'L-0385', 'L-0401'] 証明: ledger/proofs/L-0402.md
仮定: ['$X$ は空でない $M_3$ 空間', '$d$ は 0 でない整数']
$X$ を空でない $M_3$ 空間（`SPEC.md` §2.6）とし、$A(X)$ を、$X$ 上の自由 Abel 群に、標準写像 $x\mapsto[x]$ を連続にする最も細かい群位相を入れたもの（L-0385 の $\tau_T$）とする。整数 $d\ne0$ に対し、$Y_{2,d}$ を、台が高々 2 点で係数和が $d$ である元全体に $A(X)$ の部分空間位相を入れた空間とする。$I:=\mathbb Z\setminus\{0,d\}$（離散）とし、$Q:I\times X\times X\to Y_{2,d}$ を $Q(m,x,y)=q_m(x,y):=m[x]+(d-m)[y]$ で定める。このとき次が成り立つ。
(1) $Q$ は商写像である。
(2) $Y'$ を、$I\times X\times X$ で各 $x\in X$ について $I\times\{(x,x)\}$ を1点に同一視した商空間とする。$(m,x,y)\mapsto(d-m,y,x)$ は $Y'$ の対合 $\sigma$（同相写像）を導き、$Q$ は同相写像 $Y'/\langle\sigma\rangle\to Y_{2,d}$ を導く。

## L-0405 [非形式検証済み/未着手] deps=['L-0047', 'L-0269'] 証明: ledger/proofs/L-0405.md
仮定: ['$E=C_k(\\mathbb N^{\\mathbb N},\\mathbb R)$']
$\mathbb P=\mathbb N^{\mathbb N}$、$E:=C_k(\mathbb P,\mathbb R)$（コンパクト開位相）とする。$E\times E$ の開集合の族 $\mathcal C$（点を $(s,z)$ と書く）で、次を満たすものがある。
(i) $z\ne0$ の全ての点 $(s,z)$ で閉包保存である：$\mathcal A\subseteq\mathcal C$ かつ $(s,z)\in\overline{\bigcup\mathcal A}$ なら、ある $C\in\mathcal A$ で $(s,z)\in\overline C$。
(ii) 開集合 $U\subseteq E$ と、$U\times\{0\}$ を含む開集合 $V\subseteq E\times E$ に対し、$\mathcal A\subseteq\mathcal C$ で $U\times\{0\}\subseteq\bigcup\mathcal A\subseteq V\cap(U\times E)$ となるものがある。

## L-0407 [非形式検証済み/未着手] deps=['L-0047', 'L-0385'] 証明: ledger/proofs/L-0407.md
仮定: ['$E=C_k(\\mathbb N^{\\mathbb N},\\mathbb R)$', '$d\\ne0$、$n\\ge3$']
$\mathbb P=\mathbb N^{\mathbb N}$、$E:=C_k(\mathbb P,\mathbb R)$（コンパクト開位相）とし、$A(E)$ を、$E$ 上の自由 Abel 群に、標準写像を連続にする最も細かい群位相を入れたものとする。整数 $d\ne0$、$n\ge3$ に対し、$Y_{n,d}$ を、台が高々 $n$ 点で係数和が $d$ の元全体（部分空間位相）とする。$\mathcal I:=\{a\in\mathbb Z^n:\sum_ia_i=d\}$（離散）、$Q_n:\mathcal I\times E^n\to Y_{n,d}$、$Q_n(a,x):=\sum_ia_i[x_i]$ とする。このとき $Q_n$ は連続な全射であるが、商写像でない。

## L-0408 [非形式検証済み/未着手] deps=['L-0006', 'L-0047', 'L-0151', 'L-0269', 'L-0387', 'L-0388', 'L-0402', 'L-0404', 'L-0406'] 証明: ledger/proofs/L-0408.md
仮定: ['$E=C_k(\\mathbb N^{\\mathbb N},\\mathbb R)$']
$E:=C_k(\mathbb N^{\mathbb N},\mathbb R)$（コンパクト開位相）とし、$A(E)$ を、$E$ 上の自由 Abel 群に、標準写像を連続にする最も細かい群位相を入れたものとする。$S_{\le2}$ を台が高々 2 点の元全体、$\deg$ を係数和、$Y_{2,d}:=S_{\le2}\cap\deg^{-1}(d)$（部分空間位相）とする。このとき次が成り立つ。(1) 全ての $d\in\mathbb Z$ で $Y_{2,d}$ は $M_3$ 空間かつ $M_1$ 空間である。(2) $S_{\le2}$ は $M_3$ 空間かつ $M_1$ 空間である。

## L-0047 [非形式検証済み/未着手] deps=['L-0030', 'L-0039', 'L-0040'] 証明: ledger/proofs/L-0047.md
仮定: ['$\\mathbb{P} = \\mathbb{N}^{\\mathbb{N}}$ は離散空間 $\\mathbb{N}$ の可算直積空間であり、$C_k(\\mathbb{P}, \\mathbb{R})$ はコンパクト開位相 $\\tau_k$ を備える。']
$\mathbb{P} := \mathbb{N}^{\mathbb{N}}$（離散位相を持つ $\mathbb{N} = \{0, 1, 2, \dots\}$ の可算直積位相空間）、$\mathcal{K}(\mathbb{P})$ を $\mathbb{P}$ のコンパクト部分集合全体、$\mathcal{K}^*(\mathbb{P}) := \mathcal{K}(\mathbb{P}) \setminus \{\emptyset\}$、$\mathcal{O}^*(\mathbb{P})$ を $\mathbb{P}$ の非空な開かつ閉（clopen）部分集合全体とする。連続関数全体の集合 $C(\mathbb{P}, \mathbb{R})$ において、各 $f \in C(\mathbb{P}, \mathbb{R})$、$K \in \mathcal{K}(\mathbb{P})$、$\varepsilon > 0$ に対し $B(f; K, \varepsilon) := \{g \in C(\mathbb{P}, \mathbb{R}) : \forall x \in K,\ |g(x) - f(x)| < \varepsilon\}$ とおき、$\{B(f; K, \varepsilon) : K \in \mathcal{K}(\mathbb{P}),\ \varepsilon > 0\}$ を $f$ の基本開近傍系とする位相空間を $C_{\mathcal{K}(\mathbb{P})}(\mathbb{P}, \mathbb{R})$ と書く。また $C_k(\mathbb{P}, \mathbb{R})$ を $C(\mathbb{P}, \mathbb{R})$ にコンパクト開位相 $\tau_k$（準基 $\{W(K, U) : K \in \mathcal{K}(\mathbb{P}),\ U \subseteq \mathbb{R}\text{ 開}\}$、$W(K, U) := \{f \in C(\mathbb{P}, \mathbb{R}) : f(K) \subseteq U\}$）を入れた空間とし、$\mathbf{0} \in C(\mathbb{P}, \mathbb{R})$ を恒等的に $0$ をとる定数関数とする。また位相空間が非 $\sigma$-離散であるとは、可算個の離散部分空間の和として表せないことをいう。各 $K \in \mathcal{K}^*(\mathbb{P})$ に対し累積最大値列 $\tilde{b}_K(i) := \max_{0 \le j \le i} \max_{x \in K} x(j)$ により $\varphi(K) := \{y \in \mathbb{P} : \forall i \in \mathbb{N},\ y(i) \le \tilde{b}_K(i)\}$ とおくと、次が成り立つ：(1) $\varphi : \mathcal{K}^*(\mathbb{P}) \to \mathcal{K}^*(\mathbb{P})$ は well-defined（$K \subseteq \varphi(K) \in \mathcal{K}^*(\mathbb{P})$）であり、さらに有限木 $T_V$ から構成される非空有限集合値写像 $\Phi : \mathcal{O}^*(\mathbb{P}) \to \mathcal{K}^*(\mathbb{P})$ であって、すべての $V \in \mathcal{O}^*(\mathbb{P})$ で $\Phi(V) \subseteq V$ かつすべての $K \in \mathcal{K}^*(\mathbb{P})$ で $V \cap K \neq \emptyset \implies \varphi(K) \cap \Phi(V) \neq \emptyset$ を満たすものが存在する；(2) したがって $C_k(\mathbb{P}, \mathbb{R})$ は $C_{\mathcal{K}(\mathbb{P})}(\mathbb{P}, \mathbb{R})$ と位相が一致し、非可算・非 $\sigma$-離散・$\mathbf{0}$ において非第一可算な $T_3$ 空間であり、かつ $M_3$ 空間（`Proj.IsM3`）である。

## L-0030 [非形式検証済み/未着手] deps=[] 証明: ledger/proofs/L-0030.md
仮定: ['$\\mathbb{P} = \\mathbb{N}^{\\mathbb{N}}$ は離散空間 $\\mathbb{N}$ の可算直積位相を備え、$C_k(\\mathbb{P})$ は $C(\\mathbb{P}, \\mathbb{R})$ にコンパクト開位相 $\\tau_k$ を入れた空間である。']
$C_k(\mathbb{P})$ を連続関数 $f : \mathbb{P} \to \mathbb{R}$（$\mathbb{P} = \mathbb{N}^{\mathbb{N}}$）全体の集合 $C(\mathbb{P})$ にコンパクト開位相 $\tau_k$（準基 $\{W(K, U) : K \subseteq \mathbb{P}\text{ コンパクト},\ U \subseteq \mathbb{R}\text{ 開}\}$、ただし $W(K, U) = \{f \in C(\mathbb{P}) : f(K) \subseteq U\}$）を入れた空間とし、$B(K, \epsilon) := \{g \in C(\mathbb{P}) : \forall x \in K,\ |g(x)| < \epsilon\}$ とおく。このとき：(1) 任意の $f \in C(\mathbb{P})$ に対し $\{f + B(K, \epsilon) : K \in \mathcal{K}^*(\mathbb{P}),\ \epsilon > 0\}$（$\mathcal{K}^*(\mathbb{P})$ は $\mathbb{P}$ の非空コンパクト集合全体）は $f$ における $\tau_k$-開近傍基をなし、$C_k(\mathbb{P})$ は $T_1$ かつ正則（$T_3$）空間である；(2) 各 $s \in \mathbb{N}^{<\mathbb{N}}$ と $p, q \in \mathbb{Q}$（$p < q$）に対する $N(s, p, q) := \{f \in C(\mathbb{P}) : f([s]) \subseteq (p, q)\}$ の有限交わり全体 $\mathcal{N}$ は可算集合であり、$C_k(\mathbb{P})$ の $k$-ネットワーク（任意のコンパクト $\mathcal{F} \subseteq C_k(\mathbb{P})$ と開集合 $W \supseteq \mathcal{F}$ に対し有限個の $N_1, \dots, N_m \in \mathcal{N}$ で $\mathcal{F} \subseteq \bigcup_{j=1}^m N_j \subseteq W$）、特にネットワークをなし、また $\mathcal{F}_{\mathrm{net}} := \{\overline{N} : N \in \mathcal{N}\}$ は可算閉ネットワークをなす；(3) $C_k(\mathbb{P})$ は弧状連結であり、自明でない（$\emptyset$ と全体以外の）clopen 集合を持たない。

## L-0267 [非形式検証済み/形式検証済み] deps=[] 証明: ledger/proofs/L-0267.md
仮定: ['$A\\subseteq\\mathbb N^{<\\mathbb N}$ は条件 (∗) を満たす。', '$b$ は非減少列に限る（この制限は外せない。`[X-0096]` を参照）。']
$\mathbb N=\{0,1,2,\dots\}$、$\mathbb N^{<\mathbb N}$ を $\mathbb N$ の有限列全体（空列を含む）とする。有限列 $s$ の長さを $|s|$、$x\in\mathbb N^{\mathbb N}$ の長さ $n$ の始切片を $x|_n$ と書き、$s\subseteq t$ は「$s$ は $t$ の始切片である」（等号を含む）を意味する。$\mathbb B:=\{b\in\mathbb N^{\mathbb N}:\forall i,\ b(i)\le b(i+1)\}$（非減少列）とし、$b\in\mathbb B$ に対し $T_b:=\{s\in\mathbb N^{<\mathbb N}:\forall i<|s|,\ s(i)\le b(i)\}$ とおく。$A\subseteq\mathbb N^{<\mathbb N}$ が次の条件 (∗) を満たすとする。
(∗) 任意の $x\in\mathbb N^{\mathbb N}$ に対し、すべての $n\in\mathbb N$ で $\{s\in A:x|_n\subseteq s\}$ が無限集合ならば、ある $n\in\mathbb N$ で $x|_n\in A$。
このとき、有限集合 $F\subseteq A$ が存在して、すべての $b\in\mathbb B$ について $T_b\cap A\neq\emptyset\Rightarrow T_b\cap F\neq\emptyset$ が成り立つ。

## L-0268 [非形式検証済み/未着手] deps=['L-0039', 'L-0047', 'L-0267'] 証明: ledger/proofs/L-0268.md
仮定: ['$X=C_k(\\mathbb P,\\mathbb R)$ はコンパクト開位相を持つ（`[L-0047]`(2) より $\\{B(f;K,\\varepsilon):K\\subseteq\\mathbb P\\text{ コンパクト},\\ \\varepsilon>0\\}$ が $f$ の基本近傍系をなす）。', '$b$ は非減少列 $\\mathbb B$ を動く。各 $D_s$ の番号づけは固定する。']
**記号。** $\mathbb N=\{0,1,2,\dots\}$、$\mathbb P=\mathbb N^{\mathbb N}$、$X=C_k(\mathbb P,\mathbb R)$、$B(f;K,\varepsilon)=\{g\in X:\forall x\in K,\ |g(x)-f(x)|<\varepsilon\}$（`[L-0047]`）。$\mathbb N^{<\mathbb N}$、$|s|$、$[s]$、$x|_n$、$K_b=\prod_i\{0,\dots,b(i)\}$ は `[L-0039]` の通り。$\langle\rangle$ は空列、$s^\frown j$ は連結、$s\subseteq t$ は「$s$ は $t$ の始切片」（等号を含む）。$z_s:=s^\frown0^\omega\in[s]$、$D:=\{z_s:s\in\mathbb N^{<\mathbb N}\}$、$D_s:=D\cap[s]$（可算無限集合）とし、各 $s$ に対し単射な番号づけ $D_s=\{y^s_0,y^s_1,\dots\}$ を固定する（どの番号づけでもよい）。$\theta_k:=2-2^{-k}$、$\eta_k:=2-2^{-(k+1)}$（$k\in\mathbb N$）とし、
$$L_s^k:=\{f\in X:\exists n,\ |f(y^s_n)|<\tfrac12\ \land\ \forall i<n,\ |f(y^s_i)|<\eta_k\}$$
とおく。$f\in X$ の状態 $\kappa_f:\mathbb N^{<\mathbb N}\to\mathbb N$ を、$\kappa_f(\langle\rangle)=0$、$f\in L_s^{\kappa_f(s)}$ のとき $\kappa_f(s^\frown j)=\kappa_f(s)+1$、それ以外のとき $\kappa_f(s^\frown j)=\kappa_f(s)$、で定める。$\mathbb B:=\{b\in\mathbb N^{\mathbb N}:\forall i,\ b(i)\le b(i+1)\}$、$b\in\mathbb B$ に対し $T_b:=\{s:\forall i<|s|,\ s(i)\le b(i)\}$ とし、$W_b$ を次の 2 条件を満たす $f\in X$ の全体とする。
(W1) $\forall s\in T_b,\ |f(z_s)|<\theta_{\kappa_f(s)}$。
(W2) $\forall x\in K_b,\ \exists n\in\mathbb N,\ |f(x)|<\theta_{\kappa_f(x|_n)}$。
**主張。** (1) 任意の $b\in\mathbb B$ に対し、$W_b$ は $X$ の開集合で、$B(\mathbf 0;K_b,1)\subseteq W_b\subseteq B(\mathbf 0;K_b,2)$。(2) $\{W_b:b\in\mathbb B\}$ は $X$ で単一の閉包保存（CP）族である。すなわち、すべての $\mathbb B'\subseteq\mathbb B$ で $\operatorname{cl}_X\bigcup_{b\in\mathbb B'}W_b=\bigcup_{b\in\mathbb B'}\operatorname{cl}_X(W_b)$。

## L-0269 [非形式検証済み/未着手] deps=['L-0039', 'L-0047', 'L-0151', 'L-0184', 'L-0268'] 証明: ledger/proofs/L-0269.md
仮定: ['$X=C_k(\\mathbb P,\\mathbb R)$ はコンパクト開位相を持つ。ほかの仮定はない（ZFC）。']
$\mathbb N=\{0,1,2,\dots\}$、$\mathbb P=\mathbb N^{\mathbb N}$、$X=C_k(\mathbb P,\mathbb R)$（コンパクト開位相、`[L-0047]`）とし、$A_H(X)$、$C_{\mathrm{CP}}(X)$ は `[L-0184]` の定義による。このとき次が成り立つ。
(1) 定数関数 $\mathbf 0$ は $X$ で単一 CP 開近傍基を持つ。すなわち、開集合からなる単一の閉包保存族 $\mathcal U$ で、全ての $U\in\mathcal U$ が $\mathbf 0$ を含み、$\mathbf 0$ の任意の開近傍がある $U\in\mathcal U$ を含むものが存在する。
(2) $C_{\mathrm{CP}}(X)=A_H(X)=X$ であり、`Proj.IsM1(X)` が成り立つ。

## L-0012 [非形式検証済み/未着手] deps=[] 証明: ledger/proofs/L-0012.md
仮定: ['$(X, \\tau)$ は $M_3$ 空間である（SPEC.md §2.6 / Proj.IsM3）。']
位相空間 $(X, \tau)$ が $M_3$ 空間ならば、次が成り立つ：(a) 各閉集合 $F \subseteq X$ と各 $n \in \mathbb{N}$ に開集合 $G(F, n) \in \tau$ を対応させる写像 $G$ であって、(i) $F \subseteq G(F, n)$ かつ $G(F, n+1) \subseteq G(F, n)$、(ii) $F = \bigcap_{n \in \mathbb{N}} G(F, n) = \bigcap_{n \in \mathbb{N}} \overline{G(F, n)}$、(iii) 閉集合 $F_1 \subseteq F_2 \implies \forall n \in \mathbb{N},\ G(F_1, n) \subseteq G(F_2, n)$ を満たすものが存在する；(b) $(X, \tau)$ は $\sigma$-クッション対開基（$\sigma$-cushioned pair-base）を持つ。すなわち列 $\{\mathcal{P}_n\}_{n \in \mathbb{N}}$（各 $\mathcal{P}_n \subseteq \tau \times \tau$）が存在して、(i) すべての $(P_1, P_2) \in \bigcup_{n \in \mathbb{N}} \mathcal{P}_n$ で $P_1 \subseteq P_2$、(ii) 任意の $x \in U \in \tau$ に対し $x \in P_1 \subseteq P_2 \subseteq U$ となる $(P_1, P_2) \in \bigcup_{n \in \mathbb{N}} \mathcal{P}_n$ が存在、(iii) 各 $n \in \mathbb{N}$ と任意の部分族 $\mathcal{P}' \subseteq \mathcal{P}_n$ に対し $\overline{\bigcup_{(P_1, P_2) \in \mathcal{P}'} P_1} \subseteq \bigcup_{(P_1, P_2) \in \mathcal{P}'} P_2$ が成り立つ。

## L-0029 [非形式検証済み/形式検証済み] deps=[] 証明: ledger/proofs/L-0029.md
仮定: ['$(X, \\tau)$ は $T_1$ 位相空間であり、条件 (i)(ii)(iii) を満たす対族列 $\\{\\mathcal{P}_n\\}_{n \\in \\mathbb{N}}$（各 $\\mathcal{P}_n \\subseteq \\tau \\times \\mathcal{P}(X)$）を持つ。']
$(X, \tau)$ を $T_1$ 位相空間とする。$(X, \tau)$ が $\sigma$-クッション対開基（$\sigma$-cushioned pair-base）、すなわち列 $\{\mathcal{P}_n\}_{n \in \mathbb{N}}$（各 $\mathcal{P}_n \subseteq \tau \times \mathcal{P}(X)$）であって次の3条件を満たすものを持つならば、$(X, \tau)$ は $M_3$ 空間（SPEC.md §2.6 / Proj.IsM3）である：(i) すべての $n \in \mathbb{N}$ と $(P_1, P_2) \in \mathcal{P}_n$ に対して $P_1 \in \tau$ かつ $P_1 \subseteq P_2$；(ii) 任意の $x \in X$ と任意の $U \in \tau$（$x \in U$）に対して、ある $n \in \mathbb{N}$ と $(P_1, P_2) \in \mathcal{P}_n$ が存在して $x \in P_1 \subseteq P_2 \subseteq U$；(iii) すべての $n \in \mathbb{N}$ と任意の部分族 $\mathcal{P}' \subseteq \mathcal{P}_n$ に対して、$\overline{\bigcup_{(P_1, P_2) \in \mathcal{P}'} P_1} \subseteq \bigcup_{(P_1, P_2) \in \mathcal{P}'} P_2$。

## L-0281 [非形式検証済み/形式検証済み] deps=['L-0006', 'L-0151', 'L-0178', 'L-0179', 'L-0184', 'L-0188', 'L-0192', 'L-0280'] 証明: ledger/proofs/L-0281.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\\emptyset$ を許す）である。']
$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）とし、$A_H(X)$、$K_H(X)=X\setminus A_H(X)$、$C_{\mathrm{CP}}(X)$ は `[L-0188]`、述語 $I_X(\cdot)$ は `[L-0178]`、残余核 $R_X(X)=X\setminus\bigcup\{W\in\tau:I_X(W)\}$ は `[L-0179]` の定義による。このとき次が成り立つ。
(1) この $X$ について、次の 3 条件は互いに同値である：`Proj.IsM1(X)`（`SPEC.md` §2.4）；$C_{\mathrm{CP}}(X)=X$；$K_H(X)=\emptyset$。
(2) $R_X(X)=\operatorname{cl}_X(K_H(X))$。
（(1) は、与えられた $M_3$ 空間について 3 条件の真偽が一致することを述べるだけで、全ての $M_3$ 空間でこれらが成り立つかどうかは主張しない。$M_1$ 空間は `[L-0006]` より $M_3$ 空間なので、(1) から、$M_1$ 空間の全ての点は単一 CP 開近傍基を持つ。）

## L-0005 [非形式検証済み/形式検証済み] deps=[] 証明: ledger/proofs/L-0005.md
仮定: ['$(X, \\tau)$ は $M_3$ 空間である（SPEC.md §2.6 / Proj.IsM3）。', '$Y \\subseteq X$ は部分空間位相 $\\tau_Y = \\{U \\cap Y : U \\in \\tau\\}$ を備える任意の部分集合である。']
任意の位相空間 $(X, \tau)$ が $M_3$ 空間であり、$Y \subseteq X$ が任意の部分集合であるとき、部分空間 $(Y, \tau_Y)$（ここで $\tau_Y := \{U \cap Y : U \in \tau\}$）も $M_3$ 空間である。

## L-0453 [非形式検証済み/未着手] deps=['L-0107', 'L-0127', 'L-0146'] 証明: ledger/proofs/L-0453.md
仮定: ['$(Y_1, \\tau_1), (Y_2, \\tau_2)$ は `Type 0` の $M_3$ 空間（空を許す）']
$(Y_1, \tau_1), (Y_2, \tau_2) \in \mathrm{Type\ 0}$ がともに $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、空集合を許す）であるならば、直積位相 $\tau_{\mathrm{prod}}$ を備えた直積空間 $Y_1 \times Y_2$ も $M_3$ 空間（`Proj.IsM3`）である。

## L-0188 [非形式検証済み/形式検証済み] deps=['L-0004'] 証明: ledger/proofs/L-0188.md
仮定: ['$(X, \\tau)$ は $T_3$ 空間（`SPEC.md` §2.1、$X = \\emptyset$ を許す）である。', '$Y \\subseteq X$ は任意の部分集合であり、(1)(2) では $p \\in \\operatorname{int}_X(Y)$、(3) では $U \\in \\tau$ である。']
任意の位相空間 $(Z, \tau_Z)$ に対し、$A_H(Z) := \{a \in Z : \text{単一 CP 開族 } \mathcal{W}(a) \subseteq \tau_Z \text{ が存在し、} \forall W \in \mathcal{W}(a),\ a \in \operatorname{cl}_Z(W) \land \forall O \in \tau_Z,\ (a \in O \implies \exists W \in \mathcal{W}(a),\ W \subseteq O)\}$、$K_H(Z) := Z \setminus A_H(Z)$、$C_{\mathrm{CP}}(Z) := \{a \in Z : a \text{ は } Z \text{ で単一 CP 開近傍基を持つ}\}$、$E_{\neg\mathrm{CP}}(Z) := Z \setminus C_{\mathrm{CP}}(Z)$ と定める。いま $(X, \tau)$ を $T_3$ 空間（`SPEC.md` §2.1：$T_1$ かつ正則；$X = \emptyset$ を許す）、$Y \subseteq X$ を部分空間位相 $\tau_Y := \{O \cap Y : O \in \tau\}$ を備える任意の部分集合とし、点 $p \in \operatorname{int}_X(Y)$ とする。このとき次が成り立つ：
(1) $p \in A_H(X) \iff p \in A_H(Y)$（同値に $p \in K_H(X) \iff p \in K_H(Y)$）。
(2) $p \in C_{\mathrm{CP}}(X) \iff p \in C_{\mathrm{CP}}(Y)$（同値に $p \in E_{\neg\mathrm{CP}}(X) \iff p \in E_{\neg\mathrm{CP}}(Y)$）。
(3) とくに任意の開集合 $U \in \tau$（部分空間位相 $\tau_U$）に対して、$A_H(U) = A_H(X) \cap U$、$K_H(U) = K_H(X) \cap U$、$C_{\mathrm{CP}}(U) = C_{\mathrm{CP}}(X) \cap U$、および $E_{\neg\mathrm{CP}}(U) = E_{\neg\mathrm{CP}}(X) \cap U$ が成り立つ。

## X-0135 行き止まり
$\mathbb P=\mathbb N^{\mathbb N}$、$E=C_k(\mathbb P,\mathbb R)$（コンパクト開位相）とし、$A(E)$ を $E$ 上の自由 Abel 位相群とする。$\Delta_E$ を含む $E\times E$ の開集合の列 $W=(W_i)_{i\ge1}$ に対し、$W_i^{\pm}:=\{a-b:(a,b)\in W_i\cup W_i^{-1}\}$、$U(W):=\bigcup_n(W_1^{\pm}+\dots+W_n^{\pm})$ とおく。主張：$\Delta_E$ の任意の CP 開外開基 $\mathcal O$（$\Delta_E$ を含む開集合の閉包保存族で、$\Delta_E$ を含む任意の開集合がある元を含むもの）に対し、$\{U(W):W\in\mathcal O^{\mathbb N_{\ge1}}\}$ は $A(E)$ で CP である。【偽なのはこの全称の主張だけである。$A(E)$ が $M_1$ かどうかは未決着で、この反例は $A(E)$ が $M_1$ でないことの根拠にならない。$\mathcal O$ をうまく選べば CP になるかどうかも、何も示していない。】
反例/理由: $k_0\ne t$ を $\mathbb P$ の点、$\varphi\in E$ を $\varphi(k_0)=0$、$\varphi(t)=1$ とし、$d_0(z,z'):=|z(k_0)-z'(k_0)|$、$o$ を零関数とする。$A:=\{d_0<1\}$、$N:=\{d_0<\tfrac12\}$、$N_m:=\{d_0<2^{-m}\}$（$m\ge1$）。$i\ge1$ に対し $p_i:=(1+\tfrac1i)\mathbf 1+i\varphi$、$x_i:=\tfrac2i\mathbf 1$、$r:=10\cdot\mathbf 1$、$G_i:=\{z:|z(k_0)-p_i(k_0)|<\tfrac1{2i},\ |z(t)-p_i(t)|<\tfrac13\}$、$H:=\{z:|z(k_0)-10|<1\}$、$B_i:=N\cup(G_i\times H)$ とする。$\mathcal O_0:=\{A\}\cup\{B_i:i\ge1\}\cup\{N_m:m\ge1\}$ とし、$\mathcal O_1$ を $\Delta_E$ の任意の CP 開外開基、$\mathcal O:=\mathcal O_0\cup\mathcal O_1$ とする。$2^{-m_i}\le\tfrac1{8i}$ となる $m_i$ をとり、$W^{(i)}:=(A,B_i,N_{m_i+1},N_{m_i+2},\dots)\in\mathcal O^{\mathbb N_{\ge1}}$ とおく。部分族 $\{U(W^{(i)}):i\ge1\}$ の CP 性は、点 $o-r$（$o$ と $r$ は $E$ の点としての生成元）で壊れる。

## X-0137 行き止まり
「$E=C_k(\mathbb N^{\mathbb N},\mathbb R)$、$d\ne0$、$n\ge3$ のとき、$A(E)$ の部分空間 $Y_{n,d}$（台が高々 $n$ 点、係数和 $d$）は、写像 $Q_n:\bigsqcup_{a}E^n\to Y_{n,d}$、$(a,x)\mapsto\sum a_i[x_i]$（$\sum a_i=d$）による商位相を持つ」は偽である。したがって $Y_{2,d}$ の商の記述（[L-0402]）は、この形のままでは $n\ge3$ に延びない。$Y_{n,d}$ が $M_1$ でないことや $M_3$ でないことは、これからは出ない。
反例/理由: $C_k=\{t:t(0)=k\}$、$M=|d|+1$、$h_{k,l}=d[l\cdot1_{C_k}]+M[k\mathbf 1]-M[(k+1/l)\mathbf 1]$（$k,l\ge1$）、$F=\{h_{k,l}\}$。$d[0]\notin F$ は $F$ の閉包に属するが、各シートで $Q_n^{-1}(F)$ は閉である。よって $Q_n^{-1}(Y_{n,d}\setminus F)$ は開なのに $Y_{n,d}\setminus F$ は開でない。

## X-0238 行き止まり
個別の例: E := C_k(ℙ, ℝ) 上の自由 Abel 群の分裂閉部分空間 M := {[x] + [y] - [z] : x, y, z ∈ E} ⊆ Y_{3,1} において、平行移動自己同相 T_{x_0}（[L-0606](c)）および ([𝟎] + U(W)) ∩ Y_{3,1} ⊆ N(G_1 - x_0, (O'_m))（R51-P2/D-L7）から ([x_0] + U(W)) ∩ M ⊆ T_{x_0}(N(G_1 - x_0, (O'_m))) ∩ M が成り立つ。
反例/理由: x_0 := 2·𝟏、G_0 := B(2·𝟏; {0^ω}, 1)、G_1 := B(2·𝟏; {0^ω}, 1/2)、V_0 := T_1（O_0 = E^2）、H := G_1 - x_0 = B(𝟎; {0^ω}, 1/2)、O_1 := G_0^2 ∪ (E ∖ cl_E(G_1))^2、O'_m := {(y - x_0, z - x_0) : (y, z) ∈ O_1} = B(𝟎; {0^ω}, 1)^2 ∪ (E ∖ cl_E(H))^2（全 m ≥ 1）、φ(f) := min(1, 2|f(0^ω)|)、ψ_0(f) := min(1, max(0, 4(|f(0^ω)| - 1/2)))、V_k := {(a, b) ∈ E^2 : |φ(a) - φ(b)| < 4^{-(k+1)} ∧ |ψ_0(a) - ψ_0(b)| < 4^{-k}}（k ≥ 0）、W_i := V_i（i ≥ 1）とおく。すると ([𝟎] + U(W)) ∩ Y_{3,1} ⊆ N(H, (O'_m)) を満たすが、h := [4·𝟏] ∈ M は (4·𝟏, 2·𝟏) ∈ V_1 = W_1 より h ∈ ([x_0] + U(W)) ∩ M である一方、4·𝟏 ∉ G_1 であり (N1)・(N3)・(N4)・(N2)(m ≥ 2) は支持 1 の元を G_1 内の点に限り (N2)(m = 1) の [4·𝟏] は (4·𝟏, x) ∈ O_1（x ∈ G_1）に反するため h ∉ T_{x_0}(N(G_1 - x_0, (O'_m)))。

## X-0240 行き止まり
決定的（方向全体を閉じる）: E := C_k(ℙ, ℝ) 上の自由 Abel 群の分裂閉部分空間 M := {[x] + [y] - [z] : x, y, z ∈ E} ⊆ Y_{3,1} への自然な連続全射 q : E^3 → M, q(x, y, z) := [x] + [y] - [z] は商写像である。
反例/理由: C_k := {t ∈ ℙ : t(0) = k}（k ≥ 1）、F_1 := {[l·𝟏_{C_k}] + [k·𝟏] - [(k + 1/l)·𝟏] : k, l ≥ 1} ⊆ M。q^{-1}(F_1) = A_1 ∪ A_2（A_1 := {(l·𝟏_{C_k}, k·𝟏, (k + 1/l)·𝟏)}, A_2 := {(k·𝟏, l·𝟏_{C_k}, (k + 1/l)·𝟏)}）は E^3 で閉集合であるが、[𝟎] ∈ cl_M(F_1) ∖ F_1 ゆえ M ∖ F_1 は開でない。

