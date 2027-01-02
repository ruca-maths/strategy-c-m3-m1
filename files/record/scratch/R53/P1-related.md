## L-0288 [非形式検証済み/未着手] deps=['L-0002', 'L-0005', 'L-0160', 'L-0188', 'L-0236', 'L-0281', 'L-0285', 'L-0287'] 証明: ledger/proofs/L-0288.md
仮定: ['仮定のない同値である（位相空間は `Type 0`）。']
位相空間は `Type 0` のものとする。$\mathfrak S$ を、clopen 開基を持つ距離空間への連続単射を持つ $M_3$ 空間全体とし、$A_H$ は [L-0188] の定義による。次の 3 命題は互いに同値である。(a) 全ての $M_3$ 空間は $M_1$ 空間である（`SPEC.md` §1 の肯定命題）。(b) 全ての $Y\in\mathfrak S$ は $M_1$ 空間である。(c) 空でない全ての $Y\in\mathfrak S$ で $A_H(Y)\neq\emptyset$。さらに (a) が偽ならば、空でない $C\in\mathfrak S$ で、$A_H(C)=\emptyset$ かつ $C$ の空でない全ての開部分空間が第一類（それ自身の中で）であるものが存在する。（(a)〜(c) のどれが成り立つかは主張しない。）

## L-0306 [非形式検証済み/未着手] deps=['L-0188', 'L-0276'] 証明: ledger/proofs/L-0306.md
仮定: ['(1) p は非孤立点。B_n は clopen で減少し、B_0 = X、共通部分は {p}。分離公理は仮定しない', '(2) h は連続単射、Z は clopen 開基を持つ距離空間']
位相空間の部分集合族が CP とは、任意の部分族の和の閉包が各元の閉包の和に等しいことをいう（単一の閉包保存族）。$A_H(X)$ は [L-0188] の定義による。(1) $X$ を位相空間、$p\in X$ を非孤立点（$\{p\}$ が開でない）とする。$B_0=X\supseteq B_1\supseteq B_2\supseteq\cdots$ を clopen 集合の列で $\bigcap_nB_n=\{p\}$ となるものとし（$B_n$ が $p$ の近傍基であることは仮定しない）、$A_n:=B_n\setminus B_{n+1}$ とおく。このとき次の 2 条件は同値である。(a) $p\in A_H(X)$。(b) 各 $n$ に、$A_n$ に含まれる開集合からなる CP 族 $\mathcal M_n$（空族を許す）があり、$\mathcal M:=\bigcup_n\mathcal M_n$ の全ての元が空でなく、$p$ の任意の開近傍が $\mathcal M$ のある元を含む。(2) $Y$ を位相空間、$h:Y\to Z$ を clopen 開基を持つ距離空間 $Z$ への連続単射、$p\in Y$ とすると、(1) の条件を満たす clopen 列 $(B_n)$（$X=Y$）が存在する。また $p$ が孤立点なら $p\in A_H(Y)$ である。

## L-0603 [非形式検証済み/未着手] deps=['L-0002', 'L-0007', 'L-0034', 'L-0188', 'L-0353'] 証明: ledger/proofs/L-0603.md
仮定: ['(Y, τ_Y) は Type 0 の M_3 空間（SPEC.md §2.6 / Proj.IsM3、Y = ∅ を許す）である。', 'G は [L-0007] により存在する閉層化写像であり、g(m, x) := G({x}, m)（[L-0034]）とする。', '参照補題 [L-0002], [L-0007], [L-0034], [L-0188] は形式検証済み、[L-0353] は非形式検証済み（いずれも台帳ヘッダ上の未検証の前提: なし）。']
ℕ := {0, 1, 2, …} とし、位相空間は Type 0 のものとする。A_H(·) および K_H(Y) := Y ∖ A_H(Y) は [L-0188] の定義による。(Y, τ_Y) を M_3 空間（SPEC.md §2.6 / Proj.IsM3、Y = ∅ を許す）、G を [L-0007] の閉層化写像とし、g(m, x) := G({x}, m)（m ∈ ℕ, x ∈ Y、[L-0034]）とおく。各 p ∈ Y, m ∈ ℕ, k ∈ ℕ に対し、k 段後退 g-球 V_m^{(k)}(p) ⊆ Y を k についての再帰で V_m^{(0)}(p) := {p}、V_m^{(k+1)}(p) := {x ∈ Y : V_m^{(k)}(p) ∩ g(m, x) ≠ ∅} と定める。このとき、すべての p ∈ Y に対し次が成り立つ。(a)（単調性と所属）すべての m, k ∈ ℕ について、p ∈ V_m^{(k)}(p)、V_m^{(k)}(p) ⊆ V_m^{(k+1)}(p)、および V_{m+1}^{(k)}(p) ⊆ V_m^{(k)}(p)（したがって m_1 ≥ m_2 ⇒ V_{m_1}^{(k)}(p) ⊆ V_{m_2}^{(k)}(p) かつ k_1 ≤ k_2 ⇒ V_m^{(k_1)}(p) ⊆ V_m^{(k_2)}(p)）が成り立つ。(b)（閉集合分離と一様収縮）任意の k ∈ ℕ と任意の閉集合 F ⊆ Y（p ∉ F、F = ∅ を許す）に対し、ある M ∈ ℕ が存在して V_M^{(k)}(p) ∩ F = ∅ となる。さらに任意の k ∈ ℕ と任意の開集合 O ∈ τ_Y（p ∈ O）に対し、ある M ∈ ℕ が存在して、すべての m ≥ M について cl_Y(V_m^{(k)}(p)) ⊆ O が成り立つ。(c)（非疎性からの A_H 帰属）ある k ∈ ℕ が存在し、集合 {m ∈ ℕ : int_Y(cl_Y(V_m^{(k)}(p))) ≠ ∅} が無限集合である（同値に、ある k ∈ ℕ についてすべての m ∈ ℕ で int_Y(cl_Y(V_m^{(k)}(p))) ≠ ∅）ならば、p ∈ A_H(Y) である。(d)（K_H 点での疎化障害）p ∈ K_H(Y) であるならば、すべての k ∈ ℕ に対しある m_0 ∈ ℕ が存在して、すべての m ≥ m_0 について int_Y(cl_Y(V_m^{(k)}(p))) = ∅（すなわち V_m^{(k)}(p) は Y で疎）が成り立つ。

## L-0604 [非形式検証済み/未着手] deps=['L-0007', 'L-0034', 'L-0188', 'L-0336'] 証明: ledger/proofs/L-0604.md
仮定: ['(Y, τ_Y) は Type 0 の M_3 空間（SPEC.md §2.6 / Proj.IsM3、Y = ∅ を許す）である。', 'G は [L-0007] の閉層化写像、g(m, x) := G({x}, m)（[L-0034]）とする。', '(b) では A_H(Y) = ∅ を仮定する。', '参照補題 [L-0007], [L-0034], [L-0188] は形式検証済み、[L-0336] は非形式検証済み（いずれも台帳ヘッダ上の未検証の前提: なし）。']
ℕ := {0, 1, 2, …} とし、位相空間は Type 0 のものとする。A_H(·) は [L-0188] の定義による。部分集合 S ⊆ Y が σ-離散であるとは、S が高々可算個の、部分空間位相で離散な集合の和であることをいう。また部分集合 N ⊆ Y が Y で疎（nowhere dense）であるとは int_Y(cl_Y(N)) = ∅ であることをいい、第一類（meager）であるとは高々可算個の疎集合の和であることをいう。(Y, τ_Y) を M_3 空間（SPEC.md §2.6 / Proj.IsM3、Y = ∅ を許す）、G を [L-0007] の閉層化写像、g(m, x) := G({x}, m)（[L-0034]）、および各 m ∈ ℕ に対し Ω_m := {y ∈ Y : ∀ x ∈ Y ∖ {y}, y ∉ g(m, x)}（[L-0336]）とおく。このとき次が成り立つ。(a) すべての m ∈ ℕ に対し、Ω_m は Y の閉集合かつ離散部分空間であり、Ω_m ⊆ Ω_{m+1} を満たす。(b) もし A_H(Y) = ∅ ならば、(i) Y は孤立点を持たず、(ii) Y の任意の離散部分空間 L ⊆ Y は Y で疎（int_Y(cl_Y(L)) = ∅）であり、(iii) Y の任意の σ-離散部分集合 S ⊆ Y は Y で第一類である。

## L-0605 [非形式検証済み/未着手] deps=['L-0002', 'L-0005', 'L-0007', 'L-0034', 'L-0188', 'L-0236', 'L-0266', 'L-0336', 'L-0338', 'L-0604'] 証明: ledger/proofs/L-0605.md
仮定: ['(Y, τ_Y) は Type 0 の M_3 空間（SPEC.md §2.6 / Proj.IsM3、Y = ∅ を許す）である。', '(c) では A_H(Y) = ∅（(iv) ではさらに Y ≠ ∅）を仮定する。', 'ZFC（選択公理 Classical.choice / 可算選択・従属選択および Zorn の補題）を仮定する。', '参照補題ヘッダ確認: [L-0002], [L-0005], [L-0007], [L-0034], [L-0188] は形式検証済み（未検証前提なし）。[L-0336], [L-0338], [L-0604] は非形式検証済み（未検証前提なし）。[L-0236] は非形式検証済み・前提つき合格（ヘッダ未検証前提: AC・Zorn の補題）。[L-0266] は非形式検証済み（ヘッダ未検証前提: [標準: 局所有限族の閉包保存性]、AC・従属選択）。']
ℕ := {0, 1, 2, …} とし、位相空間は Type 0 のものとする。A_H(·), K_H(·) は [L-0188] の定義により、T_s(Z) := {y ∈ Z : Z ∖ {y} の点列 (x_j)_{j ∈ ℕ} で y に収束するものがある} とし、σ-離散・疎・第一類は [L-0604] の定義による。(Y, τ_Y) を Type 0 の M_3 空間（SPEC.md §2.6 / Proj.IsM3、Y = ∅ を許す）とし、順序数 α < ω_1 に対する超限核 (K^{(α)})_{α < ω_1} を [L-0338] の通り K^{(0)} := K_H(Y)、K^{(α+1)} := T_s(K^{(α)})、K^{(λ)} := ⋂_{α < λ} K^{(α)}（λ < ω_1 極限）と定める。このとき次が成り立つ。(a)（開局所化）任意の開集合 O ∈ τ_Y（部分空間位相 τ_O を備え、[L-0005] より M_3）と任意の α < ω_1 に対し、部分空間 O において定めた超限核 K_O^{(α)} は K_O^{(α)} = O ∩ K^{(α)} を満たす。(b)（G_δ 内核の超限列）Type 0 の M_3 空間 Y に対し、減少超限列 (G_α)_{α < ω_1}（β ≤ α < ω_1 ⇒ G_α ⊆ G_β）が存在し、すべての α < ω_1 について次を満たす：(i) G_α は部分空間 K_H(Y) の G_δ 部分集合である；(ii) G_α ⊆ K^{(α)}；(iii) K_H(Y) ∖ G_α は Y で σ-離散である；(iv) G_{α+1} ⊆ T_s(G_α)。さらに、Y が M_1 空間でないならば、すべての α < ω_1 で G_α は σ-離散でない（とくに非可算・非空）。(c)（A_H(Y) = ∅ での構造制約）A_H(Y) = ∅ とする。このとき (b) の列 (G_α)_{α < ω_1} のすべての α < ω_1 に対し、(i) G_α は Y の G_δ 部分集合で、Y ∖ G_α および Y ∖ K^{(α)} は Y で σ-離散かつ第一類である；(ii) 任意の空でない開集合 O ∈ τ_Y に対し、O ∩ G_α および O ∩ K^{(α)} は Y（および O）で σ-離散でない（とくに非可算かつ非空）；(iii) G_α および K^{(α)} は Y で稠密である（とくに G_α は Y の稠密開集合の可算交わりである）；(iv) さらに Y ≠ ∅ ならば、G_α および K^{(α)} はそれぞれ部分空間としてそれ自身の中で第一類空間である。

## L-0620 [非形式検証済み/未着手] deps=['L-0002', 'L-0007', 'L-0188', 'L-0233', 'L-0276'] 証明: ledger/proofs/L-0620.md
仮定: ['(Y, τ_Y) は Type 0 の M_3 空間（Y = ∅ を許す）。', 'ZFC の可算選択公理（Classical.choice：ステップ 4 および (b) で各 r ∈ ℕ に対する開集合 H_r の選択）。']
ℕ := {0, 1, 2, …} とし、位相空間は Type 0 のものとし、A_H(Y) を [L-0188] の定義とする。位相空間 (Y, τ_Y) において部分集合族 𝒞 ⊆ 𝒫(Y) が単一 CP 族であるとは、任意の部分族 𝒮 ⊆ 𝒞 に対し cl_Y(⋃ 𝒮) = ⋃_{C ∈ 𝒮} cl_Y(C) が成り立つことをいう（𝒮 = ∅ では両辺とも ∅）。閉集合族 𝒞 ⊆ 𝒫(Y) に対し ∂(𝒞) := ⋃_{Q ∈ 𝒞} (Q ∖ int_Y(Q)) と定める（𝒞 = ∅ では ∂(∅) = ∅）。いま (Y, τ_Y) を Type 0 の M_3 空間（SPEC.md §2.6 / Proj.IsM3、Y = ∅ を許す）とする。
(a)（σ-CP 閉準基版）𝒬 = ⋃_{n ∈ ℕ} 𝒬_n を (Y, τ_Y) の閉集合からなる任意の σ-CP 準基（各 𝒬_n は閉集合からなる単一 CP 族で空族を許し、任意の x ∈ U ∈ τ_Y に対しある n ∈ ℕ と Q ∈ 𝒬_n で x ∈ int_Y(Q) ⊆ Q ⊆ U を満たす）とする。点 p ∈ Y に対し、各 n ∈ ℕ で
𝒬_n^{(p)} := {Q ∈ 𝒬_n : p ∈ int_Y(Q)}, E_n^{(p)} := ⋃_{r=0}^n cl_Y(∂(𝒬_r^{(p)})), E_n := ⋃_{r=0}^n cl_Y(∂(𝒬_r))
と定める。もし点列 (x_j)_{j ∈ ℕ} in Y が p に収束し、かつ ∀ n ∈ ℕ, ∀ J ∈ ℕ, ∃ j ≥ J, x_j ∉ E_n^{(p)} を満たすならば、p ∈ A_H(Y) である（とくに ∀ n ∈ ℕ, ∀ J ∈ ℕ, ∃ j ≥ J, x_j ∉ E_n ならば p ∈ A_H(Y) である）。
(b)（単一 CP 閉近傍基版）p ∈ Y とし、ℬ_p ⊆ 𝒫(Y) を p の任意の単一 CP 閉近傍基（各 B ∈ ℬ_p は Y の閉集合で p ∈ int_Y(B) を満たし、ℬ_p は単一 CP 族であり、任意の O ∈ τ_Y（p ∈ O）に対しある B ∈ ℬ_p で B ⊆ O を満たす）とする。もし点列 (x_j)_{j ∈ ℕ} in Y が p に収束し、かつ ∀ J ∈ ℕ, ∃ j ≥ J, x_j ∉ cl_Y(∂(ℬ_p)) を満たすならば、p ∈ A_H(Y) である。

## L-0621 [非形式検証済み/未着手] deps=['L-0007', 'L-0188', 'L-0232', 'L-0266', 'L-0281', 'L-0337', 'L-0603', 'L-0620'] 証明: ledger/proofs/L-0621.md
仮定: ['(Y, τ_Y) は Type 0 の M_3 空間（Y = ∅ を許す）。', '本補題は Classical.choice（可算選択）を用い、また (e) が直接依存する（および (d) が [L-0337] を経由して推移的に依存する）[L-0266] の台帳ヘッダ未検証前提は [標準: 局所有限族の閉包保存性] および ZFC の選択公理・従属選択である。']
ℕ := {0, 1, 2, …} とし、位相空間は Type 0 のものとし、A_H(Y), K_H(Y) := Y ∖ A_H(Y) を [L-0188] の通りとする。(Y, τ_Y) を Type 0 の M_3 空間（SPEC.md §2.6 / Proj.IsM3、Y = ∅ を許す）、G を [L-0007] の閉層化写像、V_m^{(k)}(p) を [L-0603] の k 段後退 g-球、T_s(Y) := {y ∈ Y : Y ∖ {y} の点列 (x_j)_{j ∈ ℕ} で y に収束するものがある} を [L-0337] の通りとする。単一 CP 族・∂(𝒞)・𝒬_n^{(p)}・E_n^{(p)}・E_n・単一 CP 閉近傍基 ℬ_p の定義は [L-0620] の通りとし、𝒬 = ⋃_{n ∈ ℕ} 𝒬_n を (Y, τ_Y) の閉集合からなる任意の σ-CP 準基とする。このとき次が成り立つ。
(a)（収束列の共有限捕捉）p ∈ K_H(Y) ならば、p に収束する任意の点列 (x_j)_{j ∈ ℕ} in Y に対し、ある n_0 ∈ ℕ と J_0 ∈ ℕ が存在して、すべての j ≥ J_0 で x_j ∈ E_{n_0}^{(p)} ⊆ E_{n_0} が成り立つ。
(b)（後退 g-球 V_m^{(k)}(p) の一様境界捕捉）p ∈ K_H(Y) ならば、すべての k ∈ ℕ に対し、ある n_0 ∈ ℕ と m_0 ∈ ℕ が存在して、すべての m ≥ m_0 について cl_Y(V_m^{(k)}(p)) ⊆ E_{n_0}^{(p)} ⊆ E_{n_0} が成り立つ（かつ [L-0603](d) と合わせて、十分大きいすべての m で V_m^{(k)}(p) は Y で疎かつ閉包が E_{n_0}^{(p)} に含まれる）。
(c)（単一 CP 閉近傍基版）p ∈ K_H(Y) とし、ℬ_p を p の任意の単一 CP 閉近傍基とする。このとき (i) p に収束する任意の点列 (x_j)_{j ∈ ℕ} in Y に対しある J_0 ∈ ℕ が存在してすべての j ≥ J_0 で x_j ∈ cl_Y(∂(ℬ_p)) が成り立ち、(ii) すべての k ∈ ℕ に対しある m_0 ∈ ℕ が存在してすべての m ≥ m_0 で cl_Y(V_m^{(k)}(p)) ⊆ cl_Y(∂(ℬ_p)) が成り立つ。
(d)（境界脱出クラスでの肯定定理）もしある p ∈ Y が [L-0620](a) または [L-0620](b) の仮定を満たせば A_H(Y) ≠ ∅ であり、さらにすべての p ∈ T_s(Y) が [L-0620](a) の仮定（ある点列 (x_j)_{j ∈ ℕ} in Y が p に収束し ∀ n, J ∈ ℕ, ∃ j ≥ J, x_j ∉ E_n^{(p)}）を満たすならば、T_s(Y) ⊆ A_H(Y) かつ Proj.IsM1(Y) が成り立つ。
(e)（A_H(Y) = ∅ での T_{k, n} 可算被覆と非 σ-離散性）もし A_H(Y) = ∅ ならば、各 k, n ∈ ℕ に対し
T_{k, n} := {p ∈ Y : ∃ m_0 ∈ ℕ, ∀ m ≥ m_0, cl_Y(V_m^{(k)}(p)) ⊆ E_n}
とおくとき、すべての k, n ∈ ℕ で T_{k, n} ⊆ T_{k, n+1}、T_{k+1, n} ⊆ T_{k, n} ⊆ E_n、およびすべての k ∈ ℕ で Y = ⋃_{n ∈ ℕ} T_{k, n} が成り立つ。さらに Y ≠ ∅ ならば、すべての n ∈ ℕ で E_n は Y の第一類閉集合（高々可算個の疎閉集合の和）であり、かつある n_* ∈ ℕ が存在してすべての n ≥ n_* につき E_n は σ-離散でない（とくに非可算）。

## L-0002 [非形式検証済み/形式検証済み] deps=[] 証明: ledger/proofs/L-0002.md
仮定: ['$(X, \\tau)$ は $M_3$ 空間である（SPEC.md §2.6 / Proj.IsM3）。']
任意の位相空間 $(X, \tau)$ が $M_3$ 空間（すなわち $T_1$ 空間であり、かつ各開集合 $U \in \tau$ に開集合列 $\{S(U, n)\}_{n \in \mathbb{N}} \in \tau^{\mathbb{N}}$ を対応させる写像 $S$ で、(i) $U = \bigcup_{n \in \mathbb{N}} S(U, n) = \bigcup_{n \in \mathbb{N}} \overline{S(U, n)}$、(ii) $U \subseteq V \implies \forall n \in \mathbb{N},\ S(U, n) \subseteq S(V, n)$ を満たすものが存在する）であるならば、$(X, \tau)$ は $T_3$ 空間（すなわち $T_1$ 空間かつ正則空間）である。

## L-0005 [非形式検証済み/形式検証済み] deps=[] 証明: ledger/proofs/L-0005.md
仮定: ['$(X, \\tau)$ は $M_3$ 空間である（SPEC.md §2.6 / Proj.IsM3）。', '$Y \\subseteq X$ は部分空間位相 $\\tau_Y = \\{U \\cap Y : U \\in \\tau\\}$ を備える任意の部分集合である。']
任意の位相空間 $(X, \tau)$ が $M_3$ 空間であり、$Y \subseteq X$ が任意の部分集合であるとき、部分空間 $(Y, \tau_Y)$（ここで $\tau_Y := \{U \cap Y : U \in \tau\}$）も $M_3$ 空間である。

## L-0007 [非形式検証済み/形式検証済み] deps=[] 証明: ledger/proofs/L-0007.md
仮定: ['$(X, \\tau)$ は $M_3$ 空間である（SPEC.md §2.6 / Proj.IsM3）。']
$(X, \tau)$ を $M_3$ 空間とする。このとき、各閉集合 $F \subseteq X$ と $n \in \mathbb{N}$ に開集合 $G(F, n) \in \tau$ を対応させる写像 $G$ が存在して、次をすべて満たす：(1) 各 $G(F, n)$ は開集合であり、$F \subseteq G(F, n+1) \subseteq G(F, n)$；(2) 閉集合 $F_1 \subseteq F_2$ に対し、任意の $n \in \mathbb{N}$ で $G(F_1, n) \subseteq G(F_2, n)$；(3) 任意の閉集合 $F$ に対し $F = \bigcap_{n \in \mathbb{N}} G(F, n) = \bigcap_{n \in \mathbb{N}} \overline{G(F, n)}$；(4) 任意の閉集合 $F \subseteq X$ と任意の $x \in X \setminus F$ に対し、ある $n \in \mathbb{N}$ が存在して $x \notin \overline{\bigcup_{y \in F} G(\{y\}, n)}$ が成り立つ（ここで $T_1$ 性より $\{y\}$ は閉集合である）。

## L-0013 [非形式検証済み/形式検証済み] deps=[] 証明: ledger/proofs/L-0013.md
仮定: ['$(X, \\tau)$ は $M_3$ 空間である（SPEC.md §2.6 / Proj.IsM3）。']
任意の $M_3$ 空間 $(X, \tau)$ は完全正規（すべての開集合が $F_\sigma$ 集合、すなわち閉集合の可算和であり、かつ正規空間）であり、さらに単調正規である。すなわち、互いに素な閉集合の組 $(A, B)$ に開集合 $H(A, B) \in \tau$ を割り当てる写像が存在して、(i) $A \subseteq H(A, B) \subseteq \overline{H(A, B)} \subseteq X \setminus B$、(ii) 閉集合の組 $(A, B), (A', B')$ が $A \cap B = \emptyset$, $A' \cap B' = \emptyset$, $A \subseteq A'$, $B' \subseteq B$ を満たせば $H(A, B) \subseteq H(A', B')$ が成り立つ。

## L-0024 [非形式検証済み/形式検証済み] deps=['L-0013'] 証明: ledger/proofs/L-0024.md
仮定: ['$(X, \\tau)$ は $M_3$ 空間（SPEC.md §2.6 / Proj.IsM3）である。', '$\\{F_\\alpha : \\alpha \\in A\\}$ は離散閉集合族であり、各 $\\alpha \\in A$ で $F_\\alpha \\subseteq W_\\alpha \\in \\tau$ である。']
任意の $M_3$ 空間 $(X, \tau)$ は集団正規（collectionwise normal）である。すなわち、添字付けられた任意の離散閉集合族 $\{F_\alpha : \alpha \in A\}$（各 $F_\alpha$ は閉集合であり、任意の $z \in X$ に対し $\{\alpha \in A : O_z \cap F_\alpha \neq \emptyset\}$ の濃度が $\le 1$ となる開近傍 $O_z \in \tau$ が存在する）と、各 $\alpha \in A$ で $F_\alpha \subseteq W_\alpha$ を満たす開集合族 $\{W_\alpha : \alpha \in A\}$ が与えられたとき、添字付けられた離散開集合族 $\{U_\alpha : \alpha \in A\}$（各 $U_\alpha \in \tau$ であり、任意の $z \in X$ に対し $\{\alpha \in A : O'_z \cap U_\alpha \neq \emptyset\}$ の濃度が $\le 1$ となる開近傍 $O'_z \in \tau$ が存在する）であって、すべての $\alpha \in A$ で $F_\alpha \subseteq U_\alpha \subseteq W_\alpha$ を満たすものが存在する。

## L-0025 [非形式検証済み/形式検証済み] deps=['L-0003', 'L-0013'] 証明: ledger/proofs/L-0025.md
仮定: ['$(X, \\tau)$ は $M_3$ 空間（SPEC.md §2.6 / Proj.IsM3）である。']
任意の $M_3$ 空間 $(X, \tau)$ について次が成り立つ：(a)（パラコンパクト性）任意の開被覆 $\mathcal{W} \subseteq \tau$（$\bigcup \mathcal{W} = X$）は、局所有限な開精密化 $\mathcal{O} \subseteq \tau$（$\bigcup \mathcal{O} = X$、各 $O \in \mathcal{O}$ に対しある $W \in \mathcal{W}$ で $O \subseteq W$、かつ任意の $z \in X$ に対し有限個の $O \in \mathcal{O}$ としか交わらない開近傍 $Q_z \in \tau$ が存在）を持つ；(b)（局所有限開拡大）添字付けられた局所有限な部分集合族 $\{D_\alpha : \alpha \in A\}$（任意の $z \in X$ に対し $\{\alpha \in A : P_z \cap D_\alpha \neq \emptyset\}$ が有限となる開近傍 $P_z \in \tau$ が存在）に対し、局所有限な開集合族 $\{W_\alpha : \alpha \in A\}$ であってすべての $\alpha \in A$ で $D_\alpha \subseteq W_\alpha$ を満たすものが存在する。

## L-0188 [非形式検証済み/形式検証済み] deps=['L-0004'] 証明: ledger/proofs/L-0188.md
仮定: ['$(X, \\tau)$ は $T_3$ 空間（`SPEC.md` §2.1、$X = \\emptyset$ を許す）である。', '$Y \\subseteq X$ は任意の部分集合であり、(1)(2) では $p \\in \\operatorname{int}_X(Y)$、(3) では $U \\in \\tau$ である。']
任意の位相空間 $(Z, \tau_Z)$ に対し、$A_H(Z) := \{a \in Z : \text{単一 CP 開族 } \mathcal{W}(a) \subseteq \tau_Z \text{ が存在し、} \forall W \in \mathcal{W}(a),\ a \in \operatorname{cl}_Z(W) \land \forall O \in \tau_Z,\ (a \in O \implies \exists W \in \mathcal{W}(a),\ W \subseteq O)\}$、$K_H(Z) := Z \setminus A_H(Z)$、$C_{\mathrm{CP}}(Z) := \{a \in Z : a \text{ は } Z \text{ で単一 CP 開近傍基を持つ}\}$、$E_{\neg\mathrm{CP}}(Z) := Z \setminus C_{\mathrm{CP}}(Z)$ と定める。いま $(X, \tau)$ を $T_3$ 空間（`SPEC.md` §2.1：$T_1$ かつ正則；$X = \emptyset$ を許す）、$Y \subseteq X$ を部分空間位相 $\tau_Y := \{O \cap Y : O \in \tau\}$ を備える任意の部分集合とし、点 $p \in \operatorname{int}_X(Y)$ とする。このとき次が成り立つ：
(1) $p \in A_H(X) \iff p \in A_H(Y)$（同値に $p \in K_H(X) \iff p \in K_H(Y)$）。
(2) $p \in C_{\mathrm{CP}}(X) \iff p \in C_{\mathrm{CP}}(Y)$（同値に $p \in E_{\neg\mathrm{CP}}(X) \iff p \in E_{\neg\mathrm{CP}}(Y)$）。
(3) とくに任意の開集合 $U \in \tau$（部分空間位相 $\tau_U$）に対して、$A_H(U) = A_H(X) \cap U$、$K_H(U) = K_H(X) \cap U$、$C_{\mathrm{CP}}(U) = C_{\mathrm{CP}}(X) \cap U$、および $E_{\neg\mathrm{CP}}(U) = E_{\neg\mathrm{CP}}(X) \cap U$ が成り立つ。

## L-0232 [非形式検証済み/形式検証済み] deps=['L-0035'] 証明: ledger/proofs/L-0232.md
仮定: ['$(X, \\tau)$ は任意の $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X = \\emptyset$ を許す；Baire 仮定なし）である。', '$\\mathcal{C} \\subseteq \\mathcal{P}(X)$ は閉集合からなる任意の単一 CP 族である（3 端点を許す）。', '(2) ではさらに $(X, \\tau)$ が Baire 空間であることを仮定する。']
以下 $\mathbb{N} := \{0, 1, 2, \dots\}$ とする。位相空間 $(X, \tau)$ において、$K \subseteq X$ が**疎閉集合**であるとは $\operatorname{cl}_X(K) = K$ かつ $\operatorname{int}_X(K) = \emptyset$ を満たすことをいい、$M \subseteq X$ が $X$ の**第一類集合**であるとは疎閉集合列 $\{K_m\}_{m \in \mathbb{N}}$ が存在して $M \subseteq \bigcup_{m \in \mathbb{N}} K_m$ が成り立つことをいう。$(X, \tau)$ が **Baire 空間**であるとは、任意の可算個の稠密開集合列 $\{D_n\}_{n \in \mathbb{N}} \subseteq \tau$ に対し $\bigcap_{n \in \mathbb{N}} D_n$ が $X$ で稠密であることをいう（空空間も空に Baire かつ第一類）。
$(X, \tau)$ を任意の $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X = \emptyset$ を許す；Baire 仮定なし）、$\mathcal{C} \subseteq \mathcal{P}(X)$ を閉集合からなる任意の単一 CP 族（3 端点 $\mathcal{C} = \emptyset$、$X = \emptyset \land \mathcal{C} = \{\emptyset\}$、$X \neq \emptyset \land \mathcal{C} = \{\emptyset\}$ を許す）とする。$$\partial(\mathcal{C}) := \bigcup_{Q \in \mathcal{C}} \bigl(Q \setminus \operatorname{int}_X(Q)\bigr)$$ とおくとき：
1. $\operatorname{cl}_X(\partial(\mathcal{C}))$ は $X$ の第一類集合である。
2. さらに $(X, \tau)$ が Baire 空間ならば、$\operatorname{cl}_X(\partial(\mathcal{C}))$ は $X$ の疎閉集合であり、$X \setminus \operatorname{cl}_X(\partial(\mathcal{C}))$ は $X$ の稠密開集合である。

## L-0281 [非形式検証済み/形式検証済み] deps=['L-0006', 'L-0151', 'L-0178', 'L-0179', 'L-0184', 'L-0188', 'L-0192', 'L-0280'] 証明: ledger/proofs/L-0281.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\\emptyset$ を許す）である。']
$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）とし、$A_H(X)$、$K_H(X)=X\setminus A_H(X)$、$C_{\mathrm{CP}}(X)$ は `[L-0188]`、述語 $I_X(\cdot)$ は `[L-0178]`、残余核 $R_X(X)=X\setminus\bigcup\{W\in\tau:I_X(W)\}$ は `[L-0179]` の定義による。このとき次が成り立つ。
(1) この $X$ について、次の 3 条件は互いに同値である：`Proj.IsM1(X)`（`SPEC.md` §2.4）；$C_{\mathrm{CP}}(X)=X$；$K_H(X)=\emptyset$。
(2) $R_X(X)=\operatorname{cl}_X(K_H(X))$。
（(1) は、与えられた $M_3$ 空間について 3 条件の真偽が一致することを述べるだけで、全ての $M_3$ 空間でこれらが成り立つかどうかは主張しない。$M_1$ 空間は `[L-0006]` より $M_3$ 空間なので、(1) から、$M_1$ 空間の全ての点は単一 CP 開近傍基を持つ。）

## L-0233 [非形式検証済み/未着手] deps=[] 証明: ledger/proofs/L-0233.md
仮定: ['$(X, \\tau)$ は任意の位相空間（$X = \\emptyset$ を許す）である。', '$\\mathcal{C} \\subseteq \\mathcal{P}(X)$ は閉集合からなる任意の単一 CP 族（3 端点許容）である。', '$H \\in \\tau$ は $\\operatorname{cl}_X(H) \\cap \\partial(\\mathcal{C}) = \\emptyset$ を満たす開集合（$H = \\emptyset$ 許容）である。']
$(X, \tau)$ を任意の位相空間（$X = \emptyset$ を許す）、$\mathcal{C} \subseteq \mathcal{P}(X)$ を閉集合からなる任意の単一 CP 族（任意部分族 $\mathcal{S} \subseteq \mathcal{C}$ に対し $\operatorname{cl}_X(\bigcup \mathcal{S}) = \bigcup_{Q \in \mathcal{S}} \operatorname{cl}_X(Q)$；3 端点 $\mathcal{C} = \emptyset$、$X = \emptyset \land \mathcal{C} = \{\emptyset\}$、$X \neq \emptyset \land \mathcal{C} = \{\emptyset\}$ を許す）、$H \in \tau$ を $\operatorname{cl}_X(H) \cap \partial(\mathcal{C}) = \emptyset$（ここで $\partial(\mathcal{C}) := \bigcup_{Q \in \mathcal{C}} (Q \setminus \operatorname{int}_X(Q))$）を満たす開集合（$H = \emptyset$ を許す）とする。このとき集合族 $\mathcal{W}(\mathcal{C}, H) := \{Q \cap H : Q \in \mathcal{C}\}$ は $X$ の開集合からなる単一 CP 族である（したがってその任意の部分族も $X$ の開集合からなる単一 CP 族である）。

## L-0266 [非形式検証済み/未着手] deps=['L-0002', 'L-0005', 'L-0007', 'L-0024', 'L-0151', 'L-0182', 'L-0184', 'L-0188', 'L-0212', 'L-0226', 'L-0254', 'L-0257'] 証明: ledger/proofs/L-0266.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\\emptyset$ を許す）である。', '(1) では $O\\in\\tau$ で $K_H(X)\\cap O$ が $\\sigma$-離散である。(2) では $S$ が $\\sigma$-離散で $X\\setminus S\\subseteq A_H(X)$ である。(3) では $X$ が $M_1$ でなく、$A_H(X)$ が稠密で、$\\operatorname{int}_X(\\operatorname{cl}_X(K_H(X)))\\neq\\emptyset$ である。']
$\mathbb N=\{0,1,2,\dots\}$ とする。空間 $Z$ に対し、$A_H(Z)$、$K_H(Z)=Z\setminus A_H(Z)$、$C_{\mathrm{CP}}(Z)$ は `[L-0184]`・`[L-0188]` の定義による。部分集合 $S\subseteq Z$ が **$\sigma$-離散**とは、$S$ が高々可算個の集合 $L_n$ の和で、各 $L_n$ が部分空間位相で離散であることをいう（高々可算集合は $\sigma$-離散である）。$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）とする。
(1) $O\in\tau$ で $K_H(X)\cap O$ が $\sigma$-離散ならば、$K_H(X)\cap O=\emptyset$、$O\subseteq C_{\mathrm{CP}}(X)$、かつ部分空間 $(O,\tau_O)$ は $M_1$ 空間である。
(2) $S\subseteq X$ が $\sigma$-離散で、$X\setminus S$ の全点が $A_H(X)$ に属する（たとえば $X\setminus S$ の全点で $X$ が第一可算である）ならば、`Proj.IsM1(X)` が成り立つ。$S$ が閉であることも、$S$ の点についての条件も仮定しない。
(3) $X$ が `¬Proj.IsM1(X)`、$\operatorname{cl}_X(A_H(X))=X$、$U:=\operatorname{int}_X(\operatorname{cl}_X(K_H(X)))\neq\emptyset$ を満たす（`[L-0212]`・`[L-0257]` の仮定）ならば、すべての空でない開集合 $O\subseteq U$ で $K_H(X)\cap O$ は $\sigma$-離散でなく、とくに非可算である。したがって、`[L-0257]` の分岐 (1)(2) の $W$ と分岐 (3) の $U$ のどれについても、その空でない開部分空間 $O$ で $K_H(O)$ が $\sigma$-離散になることはない。

## L-0276 [非形式検証済み/未着手] deps=['L-0188'] 証明: ledger/proofs/L-0276.md
仮定: ['$X$ は任意の位相空間、$p\\in X$ である。', '(ii) の族 $\\mathcal L$ の元は、全て空でない開集合である（この条件は外せない。空集合だけの族 $\\{\\emptyset\\}$ は (ii-1)(ii-2) を満たす）。']
位相空間 $X$ の部分集合族 $\mathcal W$ が単一 CP 族とは、任意の部分族 $\mathcal S\subseteq\mathcal W$ で $\operatorname{cl}\bigcup\mathcal S=\bigcup_{W\in\mathcal S}\operatorname{cl}W$ となることをいう。$X$ を任意の位相空間（分離公理は仮定しない）、$p\in X$ とし、$A_H(X)$ は `[L-0188]` の定義による（すなわち $p\in A_H(X)$ は、開集合の単一 CP 族 $\mathcal W$ で、全ての $W\in\mathcal W$ が $p\in\operatorname{cl}W$ を満たし、$p$ の任意の開近傍がある $W\in\mathcal W$ を含むものが存在することをいう）。このとき次の 2 条件は同値である。
(i) $p\in A_H(X)$。
(ii) $X$ の空でない開集合からなる族 $\mathcal L$ で、次の 2 条件を満たすものが存在する。(ii-1) $p$ の任意の開近傍 $O$ に対し、$L\subseteq O$ となる $L\in\mathcal L$ がある。(ii-2) 任意の $\mathcal L'\subseteq\mathcal L$ と、$x\neq p$ を満たす任意の $x\in\operatorname{cl}\bigcup\mathcal L'$ に対し、$x\in\operatorname{cl}L$ となる $L\in\mathcal L'$ がある。
（(ii) では、$p\in\operatorname{cl}L$ も、点 $p$ における閉包保存性も仮定していない。）

## L-0337 [非形式検証済み/未着手] deps=['L-0188', 'L-0266', 'L-0281', 'L-0336'] 証明: ledger/proofs/L-0337.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\\emptyset$ を許す）である。', '(2) では $A_H(X)=\\emptyset$、(3) では $X$ の全ての高々可算な部分集合が閉である。']
空間 $Z$ に対し、$A_H(Z)$ と $K_H(Z)=Z\setminus A_H(Z)$ は [L-0188] の定義による。$T_s(Z)$ は、$Z\setminus\{y\}$ の点列で $y$ に収束するものがある点 $y\in Z$ の全体とする。$\sigma$-離散とは、高々可算個の、部分空間として離散な集合の和であることをいう（[L-0266]）。$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）とする。
(1) `Proj.IsM1(X)` であることと、$T_s(X)\subseteq A_H(X)$ は同値である。
(2) $A_H(X)=\emptyset$ ならば、$X$ の全ての空でない開集合 $O$ で、$O\cap T_s(X)$ は $\sigma$-離散でない（とくに非可算である）。
(3) $X$ の全ての高々可算な部分集合が $X$ で閉ならば、$T_s(X)=\emptyset$ で、`Proj.IsM1(X)` が成り立つ。
（$T_s(X)\not\subseteq A_H(X)$ となる $M_3$ 空間や、$A_H(X)=\emptyset$ となる空でない $M_3$ 空間が存在するかどうかは主張しない。）

## X-0229 行き止まり
決定的（方向全体を閉じる）：`[L-0585]`(2) の Banach 分解を $M := L$（とくに `[L-0582]`(2) の開核 $U := H_q \cap W_B$）自身に適用した分解 $L = B_L \sqcup R_L$ において $B_L \neq \emptyset$（すなわち非距離化可能／非局所 $\mathcal{E}$ な Baire 開核が生じる場合 (i)）が成り立ちうるという想定は偽である。
反例/理由: 任意の空でない `Type 0` の $M_3$ 空間 $L$（$A_H(L) = \emptyset$）における任意の分解 $L = B_L \sqcup R_L$（$B_L \in \tau_L$ かつ $\operatorname{int}_L(\operatorname{cl}_L(B_L)) = \emptyset$）。

## X-0230 行き止まり
決定的（方向全体を閉じる）：`[L-0582]`(1) の非入れ子列 $A := \{a_n : n \in \mathbb{N}\}$ から $q \in \operatorname{cl}_Y(A)$ を得て矛盾を導く路線は、常に $q \notin \operatorname{cl}_Y(A) = A$ であるため偽である。
反例/理由: `[L-0582]`(1) の任意の仮定と witness $(q, \mathcal{S}_q)$・非入れ子列 $A = \{a_n : n \in \mathbb{N}\}$。

## X-0239 行き止まり
方法の限界: M_3 空間 Y の点 p ∈ T_s(Y) ∩ A_H(Y)（さらには Proj.IsM1(Y)）に対しては、ある閉層化写像 G（[L-0007]）、ある k ∈ ℕ、および無限個の m ∈ ℕ について [L-0603] の後退 g-球が int_Y(cl_Y(V_m^{(k)}(p))) ≠ ∅ を満たす。
反例/理由: Arens 空間 S_2（[L-0018]）の点 p = ∞。[L-0018](2)(3) および [L-0281](1) より Proj.IsM3(S_2) ∧ Proj.IsM1(S_2) ∧ ∞ ∈ T_s(S_2) ∩ A_H(S_2) だが、S_2 のいかなる閉層化写像 G を選んでも、すべての k ∈ ℕ と十分大きいすべての m ∈ ℕ について int_{S_2}(cl_{S_2}(V_m^{(k)}(∞))) = ∅ である（R51-P1/D-L5(c)）。

## X-0243 行き止まり
（方法の限界）Type 0 の M_1（とくに M_3 かつ A_H ≠ ∅）空間 Y の任意の閉層化写像 G（[L-0007]）において、ある点 p ∈ Y と k ∈ ℕ が存在し、すべての m ∈ ℕ で int_Y(cl_Y(V_m^{(k)}(p))) ≠ ∅ となる（[L-0603](c) の仮定が一般の肯定証明の必要条件として常に成立する）。
反例/理由: Y_0 := ℝ × C_k(ℙ, {0, 1})（および K_0 := C_k(ℙ, {0, 1})、[L-0504]）。Y_0 は Type 0 の M_3 かつ M_1（A_H(Y_0) = Y_0）空間であるが、いかなる点 p ∈ Y_0 にも p に収束する空でない開集合列が存在せず、いかなる閉層化写像 G・点 p・k ∈ ℕ に対してもある m_0 が存在して全 m ≥ m_0 で int_{Y_0}(cl_{Y_0}(V_m^{(k)}(p))) = ∅ となる。

## X-0244 行き止まり
（方法の限界）空間 Y ∈ 𝔖、減少 clopen 列 B_0 = Y ⊇ B_1 ⊇ ⋯（⋂_n B_n = {p}、殻 A_n := B_n ∖ B_{n+1}）、および p の単一 CP 閉近傍基 ℬ_p において、p ∈ cl_Y(Y ∖ cl_Y(∂(ℬ_p))) が成り立つならば、すべての n で H_n ⊆ A_n かつ cl_Y(H_n) ∩ ∂(ℬ_p) = ∅ かつ p ∈ cl_Y(⋃_n H_n) を満たす開集合列 (H_n)_{n ∈ ℕ} が存在する。
反例/理由: Arens 空間 S_2 = {∞} ∪ {x_i} ∪ {p_{i, j}} ∈ 𝔖（[L-0018]）、clopen 列 B_n := {∞} ∪ {x_i : i ≥ n} ∪ {p_{i, j} : i ≥ n, j ∈ ℕ}（殻 A_n = {x_n} ∪ {p_{n, j} : j ∈ ℕ}）、および単一 CP 閉近傍基 ℬ_∞ := {B(N, M, g) : N ≤ M, g ∈ ℕ^ℕ}（B(N, M, g) := {∞} ∪ {x_i : i ≥ N} ∪ {p_{i, j} : i ≥ M, j ≥ g(i)}）。∂(ℬ_∞) = {x_i}、W' := S_2 ∖ cl_{S_2}(∂(ℬ_∞)) = {p_{i, j}} で ∞ ∈ cl_{S_2}(W') だが、条件を満たす任意の開列 (H_n) は各 n で x_n のある開近傍 {x_n} ∪ {p_{n, j} : j ≥ m_n} と交わらず、U := {∞} ∪ {x_n} ∪ {p_{n, j} : j ≥ m_n} が H_n 全部と素となり ∞ ∉ cl_{S_2}(⋃_n H_n)。

