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

## L-0139 [非形式検証済み/未着手] deps=['L-0002', 'L-0007', 'L-0033', 'L-0035', 'L-0053', 'L-0105', 'L-0107', 'L-0126', 'L-0127', 'L-0129'] 証明: ledger/proofs/L-0139.md
仮定: ['(1) では `(X, τ)` は `M₂` 空間、(2) では `(Z, τ_Z)` は `M₂` 空間かつ `F ⊆ Z` は `Z ∖ F` の全点が `Z` で孤立点となる閉集合である。']
1. （`M₂` 空間における非コンパクト閉集合の余コンパクト一様分離と正則閉 `σ`-CP 準基十分条件）：`(X, τ)` を `M₂` 空間（`SPEC.md` §2.5）とし、`[L-0129]`(1) による減少推移的開近傍割当列を `{V_n}_{n ∈ ℕ}` とする。
   - (a) 閉集合 `M ⊆ X`（非コンパクトを許す）が余コンパクト一様分離条件「`∀ K ⊆ X ∖ M`（閉）, `∃ C ⊆ M`（コンパクト）, `∃ n₀ ∈ ℕ`, `(M ∖ C) ∩ cl_X(⋃_{z ∈ K} (V_{n₀}(z) ∖ M)) = ∅`」を満たすならば、`W_n(z) := V_n(z) ∩ (X ∖ M)`（`z ∈ X ∖ M`）は `[L-0105]`(B) の推移的開近傍割当列をなし、したがって `M` は `X` で `σ`-CP 閉近傍基を持つ。
   - (b) 非コンパクト疎閉境界を持ち得る任意の `M₂` 空間 `(X, τ)` について、次の 2 条件は同値である：(i) `(X, τ)` は `M₁` 空間（`Proj.IsM1`；同値に `[L-0127]`(2) より正則閉集合からなる `σ`-CP 準基を持つ）である；(ii) ある閉集合からなる `σ`-CP 準基 `𝒬 = ⋃_{n ∈ ℕ} 𝒬_n` と各 `n ∈ ℕ` に対する CP 開集合族 `𝒪_n ⊆ τ` が存在して、`∀ n ∈ ℕ, ∀ Q ∈ 𝒬_n, ∀ O ∈ τ, (Q ⊆ O ⇒ ∃ U ∈ 𝒪_n, int(Q) ⊆ U ⊆ O)` が成り立つ。さらに、`[L-0127]`(1) と `[L-0035]` により存在するある `σ`-離散閉ネットワーク `𝒩 = ⋃_{r ∈ ℕ} 𝒩_r` のすべての元 `N ∈ 𝒩` の疎閉境界 `Bd(N)` が `σ`-CP 開外開基を持つならば、(i), (ii) が成り立つ。
2. （孤立点補空間 `M₂`／`M₁` 空間の疎閉部分空間上での境界保存 `σ`-CP 開基の 4 条件同値還元）：`(Z, τ_Z)` を `M₂` 空間とし、`F ⊆ Z` を閉部分集合であって補空間 `Z ∖ F` のすべての点が `Z` の孤立点であるものとする（`F` は非コンパクト・疎閉を許す）。このとき ZFC において次の 4 条件は互いに同値である：
   - (i) `(F, τ_F)` は `M₁` 空間である；
   - (ii) `(Z, τ_Z)` は `M₁` 空間であり、かつすべての元 `C ∈ 𝒞` について `[L-0027]` の境界保存条件 `cl_Z(C) ∩ F ⊆ cl_F(C ∩ F)` を満たす `σ`-CP 開基 `𝒞` を持つ；
   - (iii) `(F, τ_F)` は正則閉集合（`W = cl_F(int_F(W))`）からなる `σ`-CP 準基を持つ；
   - (iv) `(Z, τ_Z)` において開集合族列 `{𝒪_n}_{n ∈ ℕ}`（各 `𝒪_n ⊆ τ_Z`）が存在して、(a) 各 `𝒪_n` は `Z` で CP であり、(b) すべての `O ∈ ⋃_{n ∈ ℕ} 𝒪_n` で境界保存条件 `cl_Z(O) ∩ F ⊆ cl_F(O ∩ F)` を満たし、(c) 任意の `x ∈ F` と `U ∈ τ_Z`（`x ∈ U`）に対しある `n ∈ ℕ` と `O ∈ 𝒪_n` が存在して `x ∈ O ⊆ U` を満たす。

## L-0146 [非形式検証済み/形式検証済み] deps=['L-0002', 'L-0007', 'L-0025', 'L-0034', 'L-0107', 'L-0129'] 証明: ledger/proofs/L-0146.md
仮定: ['`(X, τ)` は任意の `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）である。']
任意の `M₃` 空間 `(X, τ)`（`SPEC.md` §2.6 / `Proj.IsM3`）は `M₂` 空間（`SPEC.md` §2.5：`T₃` 空間（`T₁` かつ正則）であり、`σ`-閉包保存（`σ`-CP）準基を持つ位相空間）である。したがって `(X, τ)` は、`[L-0129]`(1) の条件 (i)(ii) を満たす減少推移的開近傍割当列 `{V_n}_{n ∈ ℕ}`、および `[L-0107]`(1) による閉集合からなる `σ`-CP 準基 `𝒬 = ⋃_{n ∈ ℕ} 𝒬_n` を持つ。

## L-0151 [非形式検証済み/未着手] deps=['L-0002', 'L-0054', 'L-0143', 'L-0146'] 証明: ledger/proofs/L-0151.md
仮定: ['`(X, τ)` は `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）であり、(1) では全点が CP 開近傍基を持ち（対偶では非 `M₁`）、(2) では第一可算（`Y ⊆ X` は任意部分集合）、(3) では高々可算閉集合 `E ⊆ X` に対し `X ∖ E` の全点が CP 開近傍基かつ `E` の各点が `σ`-CP 開近傍基を持つ。']
1. （全点 CP 開近傍基を持つ `M₃` 空間の `M₁` 性および非 `M₁` 空間における点障害の存在）：位相空間 `(X, τ)` において、点 `p ∈ X` の CP 開近傍基とは、開集合からなる閉包保存（CP）族 `𝒰(p) ⊆ τ` であって、(i) すべての `U ∈ 𝒰(p)` に対し `p ∈ U`、および (ii) 任意の開集合 `O ∈ τ`（`p ∈ O`）に対しある `U ∈ 𝒰(p)` が存在して `U ⊆ O` を満たすものをいう。もし `(X, τ)` が `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）であり、すべての点 `p ∈ X` が CP 開近傍基 `𝒰(p) ⊆ τ` を持つならば、`(X, τ)` は `M₁` 空間（`SPEC.md` §2.4 / `Proj.IsM1`）であり、かつ正則閉集合（`W = cl_X(int_X(W))`）からなる `σ`-CP 準基を持つ。対偶として、もし `M₃` 空間 `(X, τ)` が `M₁` 空間でないならば、`(X, τ)` は `M₂` 空間（`SPEC.md` §2.5）であって、しかも CP 開近傍基を持たない点 `p ∈ X` を少なくとも 1 つ含む。
2. （第一可算 `M₃ ⇒ M₁` 定理：`SPEC.md` §5 副目標 3）：すべての第一可算 `M₃` 空間 `(X, τ)` は `M₁` 空間（`Proj.IsM1`）である。さらに `(X, τ)` は正則閉集合からなる `σ`-CP 準基を持ち、任意の部分集合 `Y ⊆ X` に部分空間位相 `τ_Y := {U ∩ Y : U ∈ τ}` を入れた空間 `(Y, τ_Y)` も第一可算 `M₂` 空間かつ `M₁` 空間である。
3. （高々可算閉特異点を持つ `M₃` 空間の `M₁` 性）：点 `p ∈ X` の `σ`-CP 開近傍基とは、各 `𝒰_k(p) ⊆ τ`（`k ∈ ℕ`）が開集合の CP 族であるような列の和 `𝒰(p) = ⋃_{k ∈ ℕ} 𝒰_k(p)` であって、(i) すべての `U ∈ 𝒰(p)` に対し `p ∈ U`、および (ii) 任意の開集合 `O ∈ τ`（`p ∈ O`）に対しある `U ∈ 𝒰(p)` が存在して `U ⊆ O` を満たすものをいう。`(X, τ)` を `M₃` 空間、`E ⊆ X` を高々可算（空、有限、または可算無限）な閉集合とする。もし `X ∖ E` のすべての点 `x ∈ X ∖ E` が `X` において CP 開近傍基を持ち（とくに `X ∖ E` の全点で第一可算である場合を含む）、かつ各 `p ∈ E` が `X` において `σ`-CP 開近傍基を持つならば、`(X, τ)` は `M₁` 空間（`Proj.IsM1`）である。

## L-0155 [非形式検証済み/未着手] deps=['L-0002', 'L-0004', 'L-0005', 'L-0007', 'L-0013', 'L-0022', 'L-0024', 'L-0035', 'L-0053', 'L-0073', 'L-0077', 'L-0127', 'L-0129', 'L-0139', 'L-0146'] 証明: ledger/proofs/L-0155.md
仮定: ['(1) では `Proj.IsM3(X)`、`M ⊆ X` は疎閉集合、`cl_X(E_{¬CP} ∖ M) ∩ M = ∅`、`M` は `σ`-CP（resp. `1`-CP）閉近傍基を持つ。', '(2) では `(X, τ)` は正規 `T₁` 空間（後半は `Proj.IsM3(X)`）、`M ⊆ X` は閉集合である。', '(3) では `(X, τ)` は `M₂` 空間（または `Proj.IsM3(X)`）である。']
1. （非 CP 点閉離条件の下での疎閉境界における `σ`-CP / `1`-CP 閉近傍基から開外開基への変換）：`(X, τ)` を `M₃` 空間（`Proj.IsM3(X)`）、`M ⊆ X` を疎閉集合（閉集合かつ `int_X(M) = ∅`）とし、`E_{¬CP} := {p ∈ X : p は X において CP 開近傍基を持たない}` とおく。もし `cl_X(E_{¬CP} ∖ M) ∩ M = ∅`（とくに `E_{¬CP} ⊆ M` の場合、および `E_{¬CP}` が `X` で閉離散集合や有限集合の場合を含む）であり、かつ `M` が `X` において `σ`-CP 閉近傍基（resp. `1`-CP 閉近傍基）を持つならば、`M` は `X` において `σ`-CP 開外開基（resp. `1`-CP 開外開基）を持つ。
2. （局所孤立補空間条件による `1`-CP clopen 外開基の無条件構成）：`(X, τ)` を正規 `T₁` 空間（とくに `[L-0013]` より任意の `M₃` 空間）、`M ⊆ X` を閉集合とする。もし `M` を含む開集合 `U₀ ∈ τ` が存在して `U₀ ∖ M` のすべての点が `X` の孤立点である（同値に、非孤立点集合 `X' := {x ∈ X : {x} ∉ τ}` に対し `cl_X(X' ∖ M) ∩ M = ∅`）ならば、`M` はすべての元が clopen 集合である `1`-CP 開外開基を持つ。とくに、非孤立点集合 `X'` が閉離散部分空間である任意の `M₃` 空間 `(X, τ)`（非可算・非第一可算点を許す）においては、すべての点 `p ∈ X` が clopen 集合からなる `1`-CP 開近傍基を持ち、したがって `[L-0022]`(2)(3) より `Proj.IsM1(X)` である。
3. （非第一可算点を許容する `M₂`・`M₃` 空間の `M₁` 新十分条件）：`(X, τ)` を `M₂` 空間（`[L-0146]` より任意の `M₃` 空間）とする。もし `[L-0127]`(1) と `[L-0035]` により存在するある `σ`-離散閉ネットワーク `𝒩` のすべての元 `N ∈ 𝒩` について、疎閉境界 `M := Bd(N) = N ∖ int_X(N)` が `cl_X(E_{¬CP} ∖ M) ∩ M = ∅` を満たし、かつ `M` がコンパクトであるかまたは `[L-0139]`(1)(a) の余コンパクト一様分離条件を満たすならば、`(X, τ)` は `Proj.IsM1(X)` である。とくに `E_{¬CP}` が `X` の閉離散部分空間（有限集合・高々 1 点集合を含む）であり、ある `σ`-離散閉ネットワーク `𝒩` の全元 `N ∈ 𝒩` の境界 `Bd(N)` がコンパクトまたは `[L-0139]`(1)(a) を満たすならば、`Proj.IsM1(X)` である。

## L-0164 [非形式検証済み/未着手] deps=['L-0002', 'L-0004', 'L-0005', 'L-0007', 'L-0013', 'L-0021', 'L-0024', 'L-0026', 'L-0033', 'L-0035', 'L-0039', 'L-0053', 'L-0054', 'L-0073', 'L-0077', 'L-0100', 'L-0110', 'L-0129', 'L-0139', 'L-0143', 'L-0146', 'L-0155'] 証明: ledger/proofs/L-0164.md
仮定: ['`(X, τ)` は `Proj.IsM3(X)` を満たす（`X = ∅` を含む）。', '(1), (2), (3b) はそれぞれ上記の疎閉境界 `M`・ネットワーク `𝒩` に関する仮定を満たし、(3a) では `I` は任意の非可算離散空間である。']
`(X, τ)` を `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3(X)`）とし、`E_{¬CP} := {p ∈ X : p は X において CP 開近傍基を持たない}` とおく。
1. （局所高々可算コンパクト許容型・疎閉境界 `σ`-CP 開外開基変換定理）：`M ⊆ X` を疎閉集合（閉集合かつ `int_X(M) = ∅`）とし、`M` は `X` において `σ`-CP 閉近傍基を持つと仮定する（とくに `[L-0129]`(2)(a) および `[L-0146]` より `M` がコンパクトである場合は自動成立）。もし `M` を含む開集合 `U₀ ∈ τ` が存在して、閉集合 `K := cl_X((E_{¬CP} ∖ M) ∩ U₀)` が高々可算かつコンパクトであり（`cl_X(E_{¬CP} ∖ M) ∩ M = ∅` を仮定しない）、かつすべての `p ∈ K` が `X` において `σ`-CP 開近傍基を持つならば、`M` は `X` において `σ`-CP 開外開基を持つ。
2. （疎境界密度許容型・疎閉境界 `σ`-CP / `1`-CP 開外開基変換定理）：`M ⊆ X` を疎閉集合とし、`F_bad := cl_X(E_{¬CP} ∖ M)` が `X` で疎閉（`int_X(F_bad) = ∅`；したがって開集合 `Y := X ∖ (M ∪ F_bad)` は `X` で稠密）であるとする（`cl_X(E_{¬CP} ∖ M) ∩ M = ∅` を仮定しない）。もし `M` が `X` において `σ`-CP（resp. `1`-CP）閉近傍基 `ℬ = ⋃_{m ∈ ℕ} ℬ_m` であってすべての `B ∈ ℬ` につき `B ∩ (F_bad ∖ M) ⊆ cl_X(B ∩ Y)` を満たすものを持つならば、`M` は `X` において `σ`-CP（resp. `1`-CP）開外開基を持つ。
3. （非 `k_ω`・非可算 `σ`-離散閉特異点具体例および境界変換接続）：
   - (3a) 任意の非可算離散空間 `I` に対し、`X := (I × S_ω) ⊔ ℙ`（`[L-0077]`(3) の sequential fan `S_ω`、および `[L-0039]`・`[L-0110]`(a)・`[L-0100]` の `ℙ = ℕ^ℕ`）は非空・非 `k_ω` な `M₃` 空間であり、非可算離散閉部分集合 `E := I × {0}` の各点が clopen `σ`-CP 開近傍基を持ち `X ∖ E` が `M₁` 空間であるため、`[L-0143]`(3)・`[L-0024]`・`[L-0026]`(a)（および直和分解）により `Proj.IsM1(X)` を満たす。
   - (3b) `[L-0035]` によるある `σ`-離散閉ネットワーク `𝒩 = ⋃_{r ∈ ℕ} 𝒩_r` のすべての元 `N ∈ 𝒩` の疎閉境界 `M := Bd_X(N)` が `[L-0155]`(1)・(2) または上記 (1) または (2) の条件を満たす（とくに全 `M` がコンパクトまたは `[L-0139]`(1)(a) を満たしかつ各 `M` 上で (1) または (2) を満たす）ならば、`Proj.IsM1(X)` である。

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

## L-0438 [非形式検証済み/未着手] deps=['L-0006', 'L-0155', 'L-0270', 'L-0280'] 証明: ledger/proofs/L-0438.md
仮定: ['X は M_1 空間（T_1 かつ正則で σ-CP 開基を持つ）', 'M は X の閉集合']
位相空間の部分集合族 $\mathcal A$ が CP（閉包保存）とは、任意の部分族 $\mathcal S\subseteq\mathcal A$ で $\operatorname{cl}\bigcup\mathcal S=\bigcup_{S\in\mathcal S}\operatorname{cl}S$ となることをいう。部分集合 $M\subseteq X$ の CP 外開基とは、開集合からなる CP 族 $\mathcal O$ で、全ての $O\in\mathcal O$ が $M\subseteq O$ を満たし、$M\subseteq W$ となる任意の開集合 $W$ に対し $O\subseteq W$ となる $O\in\mathcal O$ があるものをいう。主張：$X$ を $M_1$ 空間（`SPEC.md` §2.4 / `Proj.IsM1`：$T_1$ かつ正則で、$\sigma$-CP 開基を持つ空間。$X=\emptyset$ を許す）とし、$M\subseteq X$ を任意の閉集合（$M=\emptyset$、$M=X$ を許す）とする。このとき $M$ は $X$ において CP 外開基を持つ。

## L-0442 [非形式検証済み/未着手] deps=['L-0005', 'L-0006', 'L-0107', 'L-0108', 'L-0146', 'L-0333'] 証明: ledger/proofs/L-0442.md
仮定: ['(1): X は M_3 で可算ネットワークを持つ（k-ネットワークの部分では可算 k-ネットワークを持つ）']
位相空間は `Type 0` とする。可算ネットワークとは、部分集合の高々可算な族 $\mathcal M$ で、任意の開集合 $O$ と $p\in O$ に対し $p\in M\subseteq O$ となる $M\in\mathcal M$ があるもの。可算 k-ネットワークとは、部分集合の高々可算な族 $\mathcal N$ で、任意のコンパクト $K$ と開集合 $O\supseteq K$ に対し、有限個の元の和 $H$ で $K\subseteq H\subseteq O$ となるものがあるもの。
(1) $X$ を可算ネットワークを持つ $M_3$ 空間とする。高々可算な $D\subseteq X$ があって次が成り立つ。$X\times(\mathbb N\cup\{\infty\})$ を台とし、$X\times\mathbb N$ の点を孤立点、$(x,\infty)$ の基本近傍を $W(U,m)=U\times(\{\infty\}\cup\{k:k\ge m\})$（$x\in U$ 開、$m\in\mathbb N$）とする空間（[L-0108] の構成）の部分空間 $Y:=X\times\{\infty\}\cup D\times\mathbb N$ は、可算ネットワークを持つ $M_1$ 空間で、$X\times\{\infty\}$ は $Y$ の閉部分空間で $X$ と同相、$D\times\mathbb N$ の各点は $Y$ の孤立点である。$X$ が可算 k-ネットワークを持てば $Y$ も持つ。
(2) 次の 2 命題は同値である。(T) 可算 k-ネットワークを持つ全ての $M_3$ 空間は $M_1$ である。(T') 可算 k-ネットワークを持つ $M_1$ 空間の閉部分空間は全て $M_1$ である。
(3) 次の 3 命題は互いに同値である。(N) 可算ネットワークを持つ全ての $M_3$ 空間は $M_1$ である。(N') 可算ネットワークを持つ $M_1$ 空間の閉部分空間は全て $M_1$ である。(S) 全ての可分な $M_3$ 空間は $M_1$ である。
(4) (T') と (N') は、閉部分空間を「補集合が高々可算個の孤立点であるもの」に限った命題に置き換えても、それぞれ (T)、(N) と同値である。
（(T)、(N)、(S) の真偽は主張しない。）

## L-0443 [非形式検証済み/未着手] deps=['L-0324'] 証明: ledger/proofs/L-0443.md
仮定: []
$\mathbb P=\mathbb N^{\mathbb N}$、$E=C_k(\mathbb P,\mathbb R)$（コンパクト開位相）とする。可算 k-ネットワークとは、部分集合の高々可算な族 $\mathcal N$ で、任意のコンパクト $\mathcal K$ と開集合 $O\supseteq\mathcal K$ に対し、有限個の元の和 $H$ で $\mathcal K\subseteq H\subseteq O$ となるものがあるもの。可算ネットワークはコンパクト集合を 1 点に限った条件を満たす高々可算な族。
(1) $E$ の全ての部分空間は可算 k-ネットワークと可算ネットワークを持つ。
(2) 命題「可算 k-ネットワークを持つ全ての $M_3$ 空間は $M_1$ である」から「$C_k(\mathbb P,\mathbb R)$ の全ての部分空間は $M_1$ である」が従う。

## L-0445 [非形式検証済み/未着手] deps=['L-0002', 'L-0007', 'L-0108', 'L-0146'] 証明: ledger/proofs/L-0445.md
仮定: ['$(X, \\tau)$ は `Type 0` の $M_3$ 空間（`Proj.IsM3`、$X = \\emptyset$ を許す）', '孤立点全体 $D := \\{x \\in X : \\{x\\} \\in \\tau\\}$ が $\\operatorname{cl}_X(D) = X$ を満たす']
$(X, \tau)$ を `Type 0` の $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X = \emptyset$ を許す）とし、孤立点の全体 $D := \{x \in X : \{x\} \in \tau\}$ が $X$ で稠密（$\operatorname{cl}_X(D) = X$）であるとする。このとき、`Type 0` の $M_1$ 空間 $(Z, \tau_Z)$（`SPEC.md` §2.4 / `Proj.IsM1`）と開集合 $V \in \tau_Z$ が存在して、正則閉部分空間 $R := \operatorname{cl}_Z(V)$（部分空間位相 $\tau_R := \{O \cap R : O \in \tau_Z\}$）は $(X, \tau)$ と同相である。

## L-0448 [非形式検証済み/未着手] deps=['L-0004', 'L-0005', 'L-0107', 'L-0146', 'L-0287', 'L-0312', 'L-0314', 'L-0332'] 証明: ledger/proofs/L-0448.md
仮定: ['位相空間はいずれも `Type 0` のもの（空空間を許す）', 'ZFC の選択公理（`Classical.choice`）を使用する']
位相空間は `Type 0` のものとする（空空間を許す）。空間が可分とは高々可算な稠密部分集合を持つことをいう。$2^\omega := \{0, 1\}^{\mathbb{N}}$（離散 $\{0, 1\}$ の可算直積位相）、$\mathfrak{S}_{2^\omega}$ を $2^\omega$ への連続単射を持つ可分 $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、空空間を許す）全体とし、$\Pi(\cdot)$・$\sigma$-CP $\pi$-基は `[L-0314]` の定義による。このとき次の 6 命題は互いに同値である（真偽は主張しない）：
- (M1) 空でない全ての可算ネットワークを持つ $M_3$ 空間 $X$ で $\Pi(X) \neq \emptyset$。
- (M2) 空でない全ての可分 $M_3$ 空間 $X$ で $\Pi(X) \neq \emptyset$。
- (M3) 全ての可分な $M_3$ 空間 $X$ は $\sigma$-CP $\pi$-基を持つ。
- (M4) 全ての可分な $M_3$ 空間 $X$ で $\Pi(X) = X$。
- (M5) 空でない全ての $F \in \mathfrak{S}_{2^\omega}$ で $\Pi(F) \neq \emptyset$。
- (M6) 全ての可分 $M_3$ 空間 $X$ と、$X$ の閉集合からなる単一 CP 族 $\mathcal{Q}$ に対し、開集合からなる $\sigma$-CP 族 $\mathcal{L} = \bigcup_{n \in \mathbb{N}} \mathcal{L}_n$ が存在して、$\operatorname{int}_X Q \neq \emptyset$ を満たす全ての $Q \in \mathcal{Q}$ に対し $\emptyset \neq L \subseteq \operatorname{int}_X Q$ となる $L \in \mathcal{L}$ が存在する。

## L-0449 [非形式検証済み/未着手] deps=['L-0039', 'L-0312', 'L-0314'] 証明: ledger/proofs/L-0449.md
仮定: ['位相空間は `Type 0` のもの', '(a) 任意位相空間と高々可算開族 $\\mathcal{T}$', '(b) 空でない可算ネットワーク $M_3$ 空間で $\\Pi(X) = \\emptyset$、可算閉ネットワーク $\\mathcal{M}$', '(c) 空でない位相空間 $(F, \\tau_F)$ で $\\Pi(F) = \\emptyset$、連続写像 $\\iota : F \\to 2^\\omega$']
位相空間は `Type 0` のものとする。$\Pi(\cdot)$ は `[L-0314]`（一般位相空間では `[L-0312]`）の定義による。$2^\omega := \{0, 1\}^{\mathbb{N}}$（離散 $\{0, 1\}$ の可算直積位相）とする。
- (a) $(X, \tau)$ を任意の位相空間（分離公理不要、$X = \emptyset$ を許す）、$\mathcal{T} \subseteq \tau$ を高々可算な開集合族とする。$G(\mathcal{T}) := \{p \in X : \forall O \in \tau,\ (p \in O \implies \exists T \in \mathcal{T},\ \emptyset \neq T \subseteq O)\}$ とおくと $G(\mathcal{T}) \subseteq \Pi(X)$。また $\Pi(X) = \emptyset$ ならば、任意の $p \in X$ に対しある $V_p \in \tau$（$p \in V_p$）が存在して、$\mathcal{T}$ の空でないどの元も $V_p$ に含まれない。
- (b) $(X, \tau)$ を空でない可算ネットワークを持つ $M_3$ 空間で $\Pi(X) = \emptyset$ を満たすものとし、$\mathcal{M}$ を $X$ の任意の可算閉ネットワーク（全ての元が閉集合である高々可算なネットワーク）とする。このとき空でない開集合 $V \subseteq X$ が存在して、$\mathcal{M}_V := \{M \in \mathcal{M} : M \subseteq V\}$ は部分空間 $V$ の可算閉ネットワークであり、かつ全ての $M \in \mathcal{M}_V$ は $X$ および $V$ において疎閉集合（閉集合かつ内部が空）である。
- (c) $(F, \tau_F)$ を空でない任意の位相空間で $\Pi(F) = \emptyset$ を満たし、連続写像 $\iota : F \to 2^\omega$ を持つものとし、$\tau_0 := \{\iota^{-1}(W) : W \subseteq 2^\omega \text{ 開}\} \subseteq \tau_F$ を $\iota$ により誘導される位相とする。このとき、(i) 任意の空でない $U \in \tau_F$ と任意の $p \in U$ に対し、$p \in W_p \subseteq U$ を満たす $W_p \in \tau_F$ が存在して、全ての $W \in \tau_F$（$W \subseteq W_p$）は $(U, \tau_0|_U)$ において内部が空（同値に $U \setminus W$ は $(U, \tau_0|_U)$ で稠密）である。(ii) 恒等写像 $\mathrm{id} : (F, \tau_0) \to (F, \tau_F)$ は至る所不連続である。

## L-0450 [非形式検証済み/未着手] deps=['L-0107', 'L-0146', 'L-0314', 'L-0449'] 証明: ledger/proofs/L-0450.md
仮定: ['$(X, \\tau)$ は `Type 0` の位相空間で可算ネットワーク $\\mathcal{M}$ を持つ（(4) と (5) 後半ではさらに $M_3$ かつ閉 $\\sigma$-CP 準基 $\\mathcal{Q} = \\bigcup_n \\mathcal{Q}_n$ を持つ）', 'ZFC の選択公理（`Classical.choice`）を使用する']
$(X, \tau)$ を可算ネットワーク $\mathcal{M}$ を持つ `Type 0` の位相空間（分離公理不要、$X = \emptyset$ を許す）、$\mathcal{Q}$ を $X$ の閉集合からなる単一 CP 族（$\mathcal{Q} = \emptyset$ を許す）とする。各 $x \in X$ に対し $\mathcal{Q}(x) := \{Q \in \mathcal{Q} : x \in Q\}$、$V_{\mathcal{Q}}(x) := X \setminus \bigcup \{Q \in \mathcal{Q} : x \notin Q\}$ とおき、同値関係 $x \sim_{\mathcal{Q}} y \iff \mathcal{Q}(x) = \mathcal{Q}(y)$ の同値類（原子）全体を $P := X / {\sim_{\mathcal{Q}}}$ とする。各原子 $E \in P$ に対し $\mathcal{Q}_E := \mathcal{Q}(x)$（$x \in E$ に依らない）および $H_E := \bigcap \mathcal{Q}_E$（$\mathcal{Q}_E = \emptyset$ のときは $H_E := X$）とおく。このとき：
1. 各 $x \in X$ で $V_{\mathcal{Q}}(x)$ は $x$ を含む開集合であり、全ての $y \in X$ で $y \in V_{\mathcal{Q}}(x) \iff \mathcal{Q}(y) \subseteq \mathcal{Q}(x)$。
2. $P$ は高々可算集合である。
3. 各 $E \in P$ で $H_E$ は $X$ の閉集合、$E = H_E \cap V_{\mathcal{Q}}(x)$（$x \in E$）は局所閉集合（閉集合と開集合の共通部分）である。また各 $Q \in \mathcal{Q}$ に対し $Q = \bigcup \{E \in P : E \subseteq Q\} = \bigcup \{H_E : E \in P,\ E \subseteq Q\}$。
4. さらに $(X, \tau)$ が $M_3$ 空間で $\mathcal{Q} = \bigcup_{n \in \mathbb{N}} \mathcal{Q}_n$ が閉集合からなる $\sigma$-CP 準基であるとする。各 $\mathcal{Q}_n$ の原子全体を $P_n$、各 $E \in P_n$ に対し $H^{(n)}_E := \bigcap \mathcal{Q}_{n, E}$（$\mathcal{Q}_{n, E} = \emptyset$ なら $X$）、$\mathcal{H}_n := \{H^{(n)}_E : E \in P_n,\ \mathcal{Q}_{n, E} \neq \emptyset\}$ とおくと、$\mathcal{H} := \bigcup_{n \in \mathbb{N}} \mathcal{H}_n$ は $X$ の可算閉ネットワークである。また、もし $X \neq \emptyset$ かつ $\Pi(X) = \emptyset$（`[L-0314]` の定義）ならば、空でない開集合 $V \subseteq X$ が存在して、全ての $n \in \mathbb{N}$ と全ての $Q \in \mathcal{Q}_n$（$Q \subseteq V$）について、$\{E \in P_n : E \subseteq Q\}$ の全ての元 $E$ で $H^{(n)}_E$ および $\operatorname{cl}_X E$ が $X$ の疎閉集合であり、さらに $\operatorname{int}_X Q \neq \emptyset$ ならば $\{E \in P_n : E \subseteq Q\}$ は可算無限集合である。
5. 一般の単一閉 CP 族 $\mathcal{Q}$ において、$P$ 上の二項関係 $[x] \le [y] \iff \mathcal{Q}(y) \subseteq \mathcal{Q}(x)$ は半順序であり、上向き集合（$a \in W \land a \le b \implies b \in W$）を開集合とする Alexandrov 位相を $P$ に入れると、自然な射影 $q : X \to P$（$q(x) := [x]$）は連続写像である。さらに $P$ の下向き集合（$b \in D \land a \le b \implies a \in D$）全体の引き戻し族 $\{q^{-1}(D) : D \subseteq P \text{ 下向き}\}$ は $\mathcal{Q}$ を含む $X$ の閉集合からなる単一 CP 族である。また (4) の仮定の下では、$q_n : X \to P_n$ から定まる直積写像 $(q_n)_{n \in \mathbb{N}} : X \to \prod_{n \in \mathbb{N}} P_n$ は連続単射である。

## X-0139 行き止まり
$M_3$ 空間 $Y$（孤立点全体 $I$ 稠密）と非孤立点 $p \in Y \setminus I$ の clopen 殻 $A_n = B_n \setminus B_{n+1}$ において、$p \in \operatorname{int}(Q)$ を満たす閉集合の CP 族 $\mathcal{Q}$ の内部を単純に $I \cap A_n$ に制限した族 $\{I \cap \operatorname{int}(Q) \cap A_n : Q \in \mathcal{Q},\ I \cap \operatorname{int}(Q) \cap A_n \neq \emptyset\}$ は常に CP 族である。
反例/理由: Arens 空間 $S_2$（`[L-0018]`）で $p = \infty$、$B_1 = \{\infty\} \cup \{x_i : i \ge 1\} \cup \{p_{i, j} : i \ge 1, j \in \mathbb{N}\}$、$A_0 = S_2 \setminus B_1 = \{x_0\} \cup \{p_{0, j} : j \in \mathbb{N}\}$、$Q_m := B_1 \cup \{x_0, p_{0, m}\}$、$\mathcal{Q} := \{Q_m : m \in \mathbb{N}\}$。任意の部分族 $\mathcal{S} \subseteq \mathcal{Q}$ の和の補集合は $\{p_{0, j} : Q_j \notin \mathcal{S}\} \subseteq I$ で開ゆえ $\mathcal{Q}$ は閉 CP 族であり、$\infty \in B_1 \subseteq \operatorname{int}(Q_m)$ を満たす。しかし $\operatorname{int}(Q_m) = B_1 \cup \{p_{0, m}\}$ ゆえ $I \cap \operatorname{int}(Q_m) \cap A_0 = \{p_{0, m}\}$ となり、族 $\{\{p_{0, m}\} : m \in \mathbb{N}\}$ は $x_0 \in \operatorname{cl}(\bigcup_m \{p_{0, m}\}) \setminus \bigcup_m \operatorname{cl}(\{p_{0, m}\})$ で CP 性を破る（`[X-0003]`・`[X-0126]` の $S_2$ 殻内版）。

## X-0142 行き止まり
位相空間（さらに $\mathbb{R}$）上の単一の CP 開集合族 $\mathcal{M}$ に対し、自己交差族 $\{M_1 \cap M_2 : M_1, M_2 \in \mathcal{M}\}$ は常に CP である。
反例/理由: $\mathbb{R}$（標準位相）において $M_n := (-1, 0) \cup (\frac{1}{2n}, \frac{1}{n})$（$n \ge 1$）、$N := (0, 1)$、$\mathcal{M} := \{N\} \cup \{M_n : n \ge 1\}$。任意の部分族 $\mathcal{S} \subseteq \mathcal{M}$ の和の閉包は各元の閉包の和と一致するため $\mathcal{M}$ は CP であるが、$M_n \cap N = (\frac{1}{2n}, \frac{1}{n})$ の族は $0 \in \operatorname{cl}(\bigcup_{n \ge 1} (M_n \cap N)) \setminus \bigcup_{n \ge 1} \operatorname{cl}(M_n \cap N)$ となり CP でない（`[X-0008]` の単一 CP 族自己交差版）。

## X-0157 行き止まり
可算ネットワークを持つ $M_3$ 空間 $X$ において、`[L-0129]`(1) の推移的開近傍割当列 $\{V_n(x)\}_{n \in \mathbb{N}, x \in X}$ をとれば、各 $n$ で族 $\{V_n(x) : x \in X\}$ は閉包保存（CP）である。
反例/理由: 収束点列 $X := \{0\} \cup \{1/k : k \ge 1\}$（通常位相、コンパクト距離空間ゆえ可算ネットワークを持つ $M_3$ 空間）上で $V_n(0) := \{0\} \cup \{1/k : k \ge n+1\}$、$V_n(1/k) := \{1/k\}$ とおくと `[L-0129]`(1) の推移性・単調減少性・閉集合分離条件をすべて満たすが、各 $n$ で $\{V_n(1/k) : k \ge 1\} = \{\{1/k\} : k \ge 1\}$ について $0 \in \operatorname{cl}_X(\bigcup_{k \ge 1} \{1/k\}) \setminus \bigcup_{k \ge 1} \operatorname{cl}_X(\{1/k\})$ となり CP でない。

