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

## L-0582 [非形式検証済み/未着手] deps=['L-0002', 'L-0005', 'L-0007', 'L-0184', 'L-0188', 'L-0557', 'L-0559', 'L-0569', 'L-0571'] 証明: ledger/proofs/L-0582.md
仮定: ['(Y, τ_Y) は Type 0 の M_3 空間で cl_Y(A_H(Y)) = Y かつ K_H(Y) ≠ ∅。', 'p ∈ K_H(Y)、ℬ_p は p の単一 CP 閉近傍基、O ∈ τ_Y（p ∈ O）、(q, 𝒮_q) は [L-0569](2) の witness。', 'G は [L-0007] が与える Y の閉層化写像。', '部分空間位相は τ_S := {U ∩ S : U ∈ τ_Y}。', 'Classical.choice（(1) での (a_n, B_n) の再帰選択）。']
(Y, τ_Y) を Type 0 の M_3 空間（Proj.IsM3(Y)）とし、cl_Y(A_H(Y)) = Y かつ K_H(Y) ≠ ∅ とする（ここで A_H, K_H は [L-0188] の定義）。p ∈ K_H(Y)、ℬ_p を Y における p の単一 CP 閉近傍基、O ∈ τ_Y（p ∈ O）とし、(q, 𝒮_q) を [L-0569](2) が与える witness（F_q := ⋃ 𝒮_q, E_q := F_q ∩ A_H(Y), W_B := Y ∖ cl_Y(B ∩ A_H(Y)) ∈ τ_Y）とする。また G を [L-0007] が与える Y の閉層化写像とする。このとき次が成り立つ：
1. （非入れ子列の抽出と収束制限）相異なる元からなる列 {B_n}_{n ∈ ℕ} ⊆ 𝒮_q（m ≠ n ⇒ B_m ≠ B_n）と点列 {a_n}_{n ∈ ℕ} が存在して、すべての n ∈ ℕ に対し a_n ∈ (B_n ∩ A_H(Y) ∩ G({q}, n)) ∖ ⋃_{k < n} B_k を満たす（n = 0 のときの空和は ∅）。さらに、(1a) (a_n)_{n ∈ ℕ} の Y における任意の集積点（任意の開近傍 V と任意の m ∈ ℕ に対し a_n ∈ V なる n ≥ m が存在する点）は q に等しく、(1b) (a_n)_{n ∈ ℕ} のいかなる部分列も q に収束しない。
2. （各 W_B 内の非退化 A_H = ∅ 核）Y の閉集合 H_q ⊆ cl_Y(E_q) ∖ E_q ⊆ K_H(Y) ∩ O が存在して、q ∈ H_q、(H_q, τ_{H_q}) は空でない M_3 空間、かつ A_H(H_q) = ∅ を満たす。さらに任意の B ∈ 𝒮_q に対し、H_q ∩ W_B は H_q の空でない開部分空間（cl_Y(B ∩ A_H(Y)) および cl_Y(int_Y(B)) と互いに素）であって A_H(H_q ∩ W_B) = ∅ を満たし、孤立点を持たず、[L-0559](2), [L-0559](3) および [L-0571](2) のすべての除外条件を満たす。

## L-0584 [非形式検証済み/未着手] deps=['L-0002', 'L-0005', 'L-0013', 'L-0025', 'L-0188', 'L-0281', 'L-0357', 'L-0432', 'L-0433', 'L-0439', 'L-0557', 'L-0558', 'L-0559', 'L-0570'] 証明: ledger/proofs/L-0584.md
仮定: ['すべての位相空間および添字集合 Γ_n は Type 0 とする。', '(1) では (X, τ_X) は Hausdorff 空間、M ⊆ X は局所コンパクト部分空間（∅ 許容）。', '(2) では (C, τ_C) は Proj.IsM3(C) かつ K_H(C) ≠ ∅。', '(3) では (Y, τ_Y) は Proj.IsM3(Y)、U ∈ τ_Y、S ⊆ Y は (i), (ii), (iii), (iv) のいずれか。', 'Classical.choice、[標準: 距離空間 (Z, d) の各点 x に対し半径 1/(n+1) (n ∈ ℕ) の開球族は高々可算な開近傍基である]、[標準: ℕ × ℕ は可算無限]。', '[L-0559] は定義と (1) の閉遺伝のみを用い、Nagata–Smirnov 定理を経由する (3c) は不使用。']
位相空間はすべて Type 0 とし、ℕ := {0, 1, 2, …}、部分空間位相を τ_S := {O ∩ S : O ∈ τ_X}、Iso(X) := {x ∈ X : {x} ∈ τ_X} とする。A_H, K_H := X ∖ A_H は [L-0188] の定義、Proj.IsM3・Proj.IsM1 は SPEC.md §2.6・§2.4、クラス ℰ は [L-0559] の定義（(e1) WAP, (e2) 逐次, (e3) Fréchet–Urysohn, (e4) k-空間, (e5) 第一可算, (e6) 距離化可能, (e7) 可算コンパクトまたは擬コンパクト）、局所コンパクト・Čech 完備は [L-0558] の定義に従う。位相空間 (Z, τ_Z) が局所クラス ℰ であるとは、任意の z ∈ Z に対し部分空間としてクラス ℰ に属する Z の近傍 N_z ⊆ Z（∃ V ∈ τ_Z, z ∈ V ⊆ N_z）が存在することをいう（Z = ∅ は空に局所クラス ℰ）。また添字付き族 {A_α}_{α ∈ Γ} が X で局所有限であるとは、任意の x ∈ X に対し {α ∈ Γ : Q_x ∩ A_α ≠ ∅} が有限となる開近傍 Q_x ∈ τ_X が存在することをいう。このとき次が成り立つ：
1. （局所コンパクト部分空間の自動局所閉性）任意の Type 0 の Hausdorff 空間 (X, τ_X) において、任意の局所コンパクト部分空間 M ⊆ X（M = ∅ を許す）は X で局所閉である。すなわち、ある開集合 U ∈ τ_X が存在して M = U ∩ cl_X(M) が成り立つ。
2. （K_H(C) ≠ ∅ な M_3 空間での除外 — Nagata–Smirnov 非依存・閉部分空間への M_1 遺伝不使用）(C, τ_C) を Type 0 の M_3 空間（Proj.IsM3(C)）とし、K_H(C) ≠ ∅（とくに C ≠ ∅）とする。このとき次のいずれの表示も存在しない：
   - (2a) C = ⋃_{n ∈ ℕ} ⋃_{α ∈ Γ_n} M_{n, α}（各 Γ_n は Type 0 の添字集合、Γ_n = ∅ および M_{n, α} = ∅ を許す）であって、各 n ∈ ℕ に対し添字付き族 {M_{n, α}}_{α ∈ Γ_n} が C で局所有限（とくに可算和 C = ⋃_{n ∈ ℕ} M_n を含む）であり、かつすべての n ∈ ℕ と α ∈ Γ_n に対し M_{n, α} ⊆ C が C の F_σ 集合（とくに C で局所閉）かつ部分空間として局所クラス ℰ（とくにクラス ℰ、局所 WAP、局所逐次、局所 Fréchet–Urysohn、局所 k-空間、局所 Čech 完備、局所コンパクト、局所第一可算、局所距離化可能）を満たす。
   - (2b) C = ⋃_{n ∈ ℕ} ⋃_{α ∈ Γ_n} M_{n, α}（各 Γ_n は Type 0 の添字集合、Γ_n = ∅ および M_{n, α} = ∅ を許す）であって、各 n ∈ ℕ に対し添字付き族 {M_{n, α}}_{α ∈ Γ_n} が C で局所有限（とくに可算和 C = ⋃_{n ∈ ℕ} M_n、すなわち非相対閉・非 F_σ・非局所閉な σ-局所コンパクト被覆を含む）であり、かつすべての n ∈ ℕ と α ∈ Γ_n に対し M_{n, α} ⊆ C が（C-閉性も F_σ 性も局所閉性も仮定せず）部分空間として局所コンパクトである。
3. （F・H ∩ U・K_H(Y) ∩ U・cl_Y(K_H(Y)) ∩ U への統一系）(Y, τ_Y) を Type 0 の M_3 空間、U ∈ τ_Y とし、部分空間 S ⊆ Y が次のいずれかであるとする：(i) S は空でない M_3 空間で A_H(S) = ∅（とくに孤立点全体が稠密な Type 0 の M_3 空間 (Z, τ_Z) において F := Z ∖ Iso(Z) ≠ ∅ かつ A_H(F) = ∅ の場合）；(ii) E ⊆ A_H(Y)、H := cl_Y(E) ∖ E とおいて H ⊆ K_H(Y) を仮定し、S := H ∩ U ≠ ∅；(iii) S := K_H(Y) ∩ U ≠ ∅；(iv) p ∈ K_H(Y) ∩ U が存在し、S := cl_Y(K_H(Y)) ∩ U。このとき S には (2a) および (2b) のいずれの表示（C を S に置き換えたもの）も存在しない。

## L-0585 [非形式検証済み/未着手] deps=['L-0002', 'L-0007', 'L-0188', 'L-0232', 'L-0571'] 証明: ledger/proofs/L-0585.md
仮定: ['(L, τ_L) は空でない Type 0 の M_3 空間で A_H(L) = ∅。', '部分空間位相は τ_S := {O ∩ S : O ∈ τ_L}。', 'Classical.choice および [標準: Zorn の補題]。', '[L-0571] は (1b) と (2c) のみ使用し、Nagata–Smirnov 経由の (2b) は不使用。']
(L, τ_L) を空でない Type 0 の M_3 空間とし、A_H(L) = ∅（[L-0188] の定義）とする。位相空間 (M, τ_M) が完備距離化可能であるとは、τ_M を誘導する距離関数 d : M × M → [0, ∞)（標準の距離公理：非負性・非退化性・対称性・三角不等式を満たす）が存在して、(M, d) の任意の Cauchy 列が M のある点に収束することをいう（M = ∅ は空に完備距離化可能）。また Baire 空間・第一類集合・疎閉集合は [L-0232] の定義に従う。このとき次が成り立つ：
1. （完備距離化可能部分空間の G_δ 性・疎性）任意の完備距離化可能部分空間 M ⊆ L（M = ∅ を許す）は、cl_L(M) の G_δ 集合であり、かつ L 自身の G_δ 集合（開集合の可算交わり）であり、さらに int_L(cl_L(M)) = ∅（疎）である。
2. （任意の M ⊆ L の Baire–第一類分解）任意の部分集合 M ⊆ L（M = ∅ を許す）に対し、M の開集合 B ∈ τ_M と閉集合 R := M ∖ B が存在して次をすべて満たす（なお分解の一意性は主張しない）：(i) B は Baire 空間かつ int_L(cl_L(B)) = ∅（L で疎）；(ii) R の任意の開集合 W ∈ τ_R は R（および W 自身）において第一類である（とくに R のいかなる空でない開集合も Baire 空間でない）。

## L-0590 [非形式検証済み/未着手] deps=['L-0002', 'L-0188', 'L-0567', 'L-0579'] 証明: ledger/proofs/L-0590.md
仮定: ['(Z, τ_Z), (Y, τ_Y) は Type 0 の位相空間（空空間を許す）。', 'Proj.IsM1(Z) かつ f : Z → Y は閉連続全射。']
(Z, τ_Z), (Y, τ_Y) を Type 0 の位相空間（空空間を許す）、Proj.IsM1(Z)（SPEC.md §2.4）、f : Z → Y を閉連続全射とする。O_open(f) を [L-0567](2) の局所開域、E_f, H_f, H_f', N_open(f) := Y ∖ O_open(f) を [L-0579] の定義、K_H を [L-0188] の定義によるものとする。このとき：
1. O_open(f) は Y の開集合であり、したがって N_open(f) は Y の閉集合である。
2. H_f' は Y の閉集合である。
3. S_f := N_open(f) ∩ H_f' は Y の閉集合であり、cl_Y(K_H(Y)) ⊆ S_f が成り立つ。

## L-0591 [非形式検証済み/未着手] deps=['L-0002', 'L-0005', 'L-0188', 'L-0232', 'L-0281', 'L-0357', 'L-0558', 'L-0569', 'L-0571', 'L-0579', 'L-0590'] 証明: ledger/proofs/L-0591.md
仮定: ['(Y, τ_Y) は Type 0 の M_3 空間（空空間を許す）、S ⊆ Y は K_H(Y) ⊆ S を満たす任意の部分集合。', '(a) の Γ は Type 0 の添字集合。', '直接引用する補題の主張に [L-0570] 等は含まれない（ただし [L-0569] 台帳エントリ全体は [L-0397] を、[L-0571] 台帳エントリ全体は Nagata–Smirnov 定理をそれぞれ依存／未検証前提欄に含む）。']
(Y, τ_Y) を Type 0 の M_3 空間（Proj.IsM3(Y)、空空間を許す）、S ⊆ Y を K_H(Y) ⊆ S（[L-0188] の定義）を満たす任意の部分集合とする（とくに、Proj.IsM1(Z) なる Type 0 空間 Z からの閉連続全射 f : Z → Y に対しては、[L-0579](1)(2) および [L-0590](3) より S := S_f := N_open(f) ∩ H_f' をとれる）。Čech 完備・局所コンパクトは [L-0558]、完備距離化可能は [L-0571]、局所有限は各点 y ∈ S が有限個の α ∈ Γ の M_α としか交わらない S-開近傍を持つことの定義による。次のいずれかが成り立つならば、Proj.IsM1(Y) かつ K_H(Y) = ∅ である：
- (a) S が、S で局所有限な部分空間族 {M_α}_{α ∈ Γ}（Γ : Type 0、各 M_α ⊆ S の S-閉性は仮定しない）で被覆され（S = ⋃_{α ∈ Γ} M_α）、各 M_α（Y からの部分空間位相 τ_{M_α}）が Čech 完備・局所コンパクト Hausdorff・完備距離化可能のいずれか（α ごとに異なってよい）を満たす。
- (b) S が、Y で局所有限な Y-閉集合族 ℱ（濃度は任意、空族を許す）で被覆され（S ⊆ ⋃ ℱ）、各 F ∈ ℱ が部分空間として Proj.IsM1(F) を満たす。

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

## L-0184 [非形式検証済み/形式検証済み] deps=['L-0002', 'L-0183'] 証明: ledger/proofs/L-0184.md
仮定: ['`(X, τ)` は `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）である（`X = ∅` を許す）。']
`(X, τ)` を `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）とし、`A_H := {a ∈ X : 単一 CP 開族 𝒲(a) ⊆ τ が存在し、∀ W ∈ 𝒲(a), a ∈ cl_X(W) かつ ∀ O ∈ τ, (a ∈ O ⇒ ∃ W ∈ 𝒲(a), W ⊆ O)}`、`K_H := X ∖ A_H`、`C_{CP} := {a ∈ X : a は X において単一 CP 開近傍基を持つ}`、`E_{¬CP} := X ∖ C_{CP}` とおく。このとき次が成り立つ：(1) `int_X(A_H) ⊆ C_{CP} ⊆ A_H` および同値に `K_H ⊆ E_{¬CP} ⊆ cl_X(K_H)` が成り立つ（したがって `cl_X(E_{¬CP}) = cl_X(K_H)` かつ `int_X(A_H) = int_X(C_{CP}) = X ∖ cl_X(K_H)`）。(2) 任意の閉集合 `F ⊆ X` と任意の点 `p ∈ K_H ∩ F` に対し、`p` が部分空間 `F` で非孤立点（すなわち `p ∈ cl_X(F ∖ {p})`）ならば、`p ∈ cl_X((K_H ∩ F) ∖ {p})` が成り立つ。(3) とくに `K_H` は孤立点を持たない（任意の `p ∈ K_H` で `p ∈ cl_X(K_H ∖ {p})`）。(4) `A_H` は `X` において列閉（sequentially closed）である（すなわち `A_H` 内の点列 `(a_n)_{n ∈ ℕ}` が `p ∈ X` に収束すれば `p ∈ A_H` であり、同値に `K_H` の点に収束する `X` の点列は最終的に `K_H` に属する）。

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

## X-0214 行き止まり
決定的（方向全体を閉じる）：Type 0 の M_3 空間 Y において、E ⊆ A_H(Y) の空でない高次 δ 境界 H := cl_Y(E) ∖ E ⊆ K_H(Y)（または空でない H ∩ U、U ∈ τ_Y）、および任意の p ∈ K_H(Y) と U ∈ τ_Y（p ∈ U）に対する局所領域 K_H(Y) ∩ U のいずれも、クラス ℰ（WAP・逐次・Fréchet–Urysohn・k-空間［コンパクト Hausdorff・局所コンパクト Hausdorff・Čech 完備を含む］・第一可算・距離化可能・可算コンパクト・擬コンパクト）の相対閉部分空間の可算和・σ-コンパクト・σ-可算コンパクト・σ-擬コンパクト・σ-離散（有限・高々可算・閉離散を含む）・相対閉 F_σ-距離化可能・1 点でも第一可算・1 点でも ℰ 近傍を持つ空間のいずれにもなり得ない。
反例/理由: 非存在定理：S := H ∩ U または S := K_H(Y) ∩ U から [L-0557] により A_H(F) = ∅ の閉核 F または K_H(C) ≠ ∅ の閉核 C を抽出し、[L-0558], [L-0559] により上記全クラスと矛盾する（なお非相対閉な距離化可能可算和や一般の非クラス ℰ な閉 M_1 2 個の和は本結果の範囲外）。

## X-0215 行き止まり
方法の限界：強形 𝒮 の下に追加仮定として「K_cl := cl_Y(K_H(Y)) が疎閉集合（int_Y(K_cl) = ∅）である」ことを課すだけでは元の問題 Ψ から狭まらない。
反例/理由: 任意の Type 0 の M_3 空間 Y で cl_Y(Iso(Y)) = Y ならば Iso(Y) ⊆ C_CP(Y) ⊆ A_H(Y) かつ Iso(Y) は開集合ゆえ K_cl ⊆ Y ∖ Iso(Y)、よって int_Y(K_cl) ⊆ int_Y(Y ∖ Iso(Y)) = Y ∖ cl_Y(Iso(Y)) = ∅ が自動的に成立するため、疎 K_cl 版命題 Ψ_nd は Ψ と無条件同値である。

## X-0216 行き止まり
方法の限界：強形 𝒮 空間の CP 痕跡破綻 witness 構成（R47-P1/D-L6(2)）において、[L-0254](2c) の稠密集合 D として A_H(Y) ではなく Iso(Y) を選ぶ方法では、破綻点 q が K_H(Y) に属すること（q ∈ K_H(Y)）を導けない。
反例/理由: D := Iso(Y) を選ぶと q ∈ cl_Y(E_q) ∖ E_q ⊆ Y ∖ Iso(Y) までしか従わず、q ∈ A_H(Y) ∖ Iso(Y) に落ちる可能性を排除できない（R47-P1 では D := A_H(Y) に切り替えることで q ∈ K_H(Y) を得ている）。

## X-0224 行き止まり
個別の例：稠密部分集合 $D$ と補集合 $K = Y_0 \setminus D$ を持つ $T_3$（$M_3$）空間 $Y_0$ において、1 つの固定した単一 CP 閉近傍基 $\mathcal{B}_p$ が `[L-0569]`(2) と同形の破綻 witness $(q, \mathcal{S}_q)$（$q \in \operatorname{cl}(E_q) \setminus \bigcup \mathcal{T}_q$, $W_B \cap B \subseteq K$, $W_B \cap \operatorname{cl}(\operatorname{int}(B)) = \emptyset$）および非入れ子列 $a_k \in (B_k \cap D) \setminus \bigcup_{j < k} B_j$ を持てば、$p \notin C_{\mathrm{CP}}(Y_0)$（または $K_H(Y_0) \neq \emptyset$）が従う。
反例/理由: $Y_0 := \mathbb{R}^2$（Euclid 位相）、$p := (0, 0)$、$D := \mathbb{R}^2 \setminus (\mathbb{R} \times \{0\})$、$K := \mathbb{R} \times \{0\}$、および $B_{n, m} := \overline{B(0, 1/n)} \cup \{(x, x/m) : 0 \le x \le 2/n\} \cup ([0, 2/n] \times \{0\})$（$n, m \ge 1$）からなる族 $\mathcal{B}_p := \{B_{n, m} : n, m \ge 1\}$。

## X-0225 行き止まり
個別の例：位相空間 M の Banach カテゴリ分解（M = B ⊔ R であって、B が M-開かつ Baire 空間、R が M-閉かつ至る所第一類［任意の W ∈ τ_R が R で第一類］）は常に一意に定まる。
反例/理由: 通常位相を備えた ℝ² の部分空間 M := (ℝ × (0, 1]) ∪ (ℚ × {0})。第 1 分解 (B, R) := (M, ∅) と第 2 分解 (B', R') := (ℝ × (0, 1], ℚ × {0}) はともに条件を満たすが (B, R) ≠ (B', R') である。

## X-0226 行き止まり
個別の例：R49-P1/D-L3(2iii) の診断モデル Y_3 := (S_2^* × 2^ω, τ_3) において構成された非入れ子列 a_n = (p_{i_n, j_n}, y_{k, m_n})（m_0 < m_1 < …、i_n ∈ I_{m_n}、I_m は互いに素）の集積点集合は単元集合 {q}（q = (∞, y^*_k)）に等しい（すなわち q が実際に (a_n) の集積点である）。
反例/理由: R49-P1/D-L3(2iii) で構成された点列 (a_n) 自身。m_0 < m_1 < … が狭義単調増加で I_m が互いに素ゆえ第 1 座標の添字 i_n ∈ I_{m_n} は相異なる。f' : ℕ → ℕ を f'(i_n) := j_n + 1（n ∈ ℕ）、それ以外の i で f'(i) := 0 と定めると、V(0, f') × 2^ω は q の開近傍であり全 n ∈ ℕ で j_n < f'(i_n) より a_n ∉ V(0, f') × 2^ω を満たすため、q は (a_n) の集積点ではない（実際の集積点集合は ∅ であり、D-L3(2iii) の主張文「任意の集積点は q に等しく」は空真として成立）。

