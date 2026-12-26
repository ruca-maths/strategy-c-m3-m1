## L-0035 [非形式検証済み/形式検証済み] deps=['L-0002', 'L-0007', 'L-0023'] 証明: ledger/proofs/L-0035.md
仮定: ['$(X, \\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）である。']
任意の $M_3$ 空間 $(X, \tau)$（`Proj.IsM3`）は $\sigma$-離散な閉ネットワーク $\mathcal{N} = \bigcup_{r \in \mathbb{N}} \mathcal{N}_r$ を持つ。すなわち、各 $r \in \mathbb{N}$ に対して $\mathcal{N}_r$ は離散な閉集合族（各 $D \in \mathcal{N}_r$ は閉集合であり、任意の $z \in X$ に対し $\{D \in \mathcal{N}_r : O_z \cap D \neq \emptyset\}$ の濃度が $\le 1$ となる開近傍 $O_z \in \tau$ が存在する）であり、かつ任意の $p \in X$ と任意の開集合 $U \in \tau$（$p \in U$）に対してある $r \in \mathbb{N}$ と $D \in \mathcal{N}_r$ が存在して $p \in D \subseteq U$ を満たす。

## L-0109 [非形式検証済み/未着手] deps=['L-0107', 'L-0108'] 証明: ledger/proofs/L-0109.md
仮定: ['各位相空間は `Type 0`（または任意の固定された宇宙）に属し、$M_1, M_2$ は `SPEC.md` §2.4, §2.5 に従う。']
ZFC において、次の 3 命題は互いに同値である：
- (i) すべての $M_2$ 空間は $M_1$ 空間（`Proj.IsM1`）である；
- (ii) すべての $M_1$ 空間 $(Z, \tau_Z)$ とすべての閉部分空間 $F \subseteq Z$ に対し、$(F, \tau_F)$ は $M_1$ 空間である；
- (iii) すべての $M_1$ 空間 $(Z, \tau_Z)$ と、$Z \setminus F$ のすべての点が $Z$ の孤立点となるすべての疎閉部分空間 $F \subseteq Z$ に対し、$(F, \tau_F)$ は $M_1$ 空間である。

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

## L-0182 [非形式検証済み/未着手] deps=['L-0007', 'L-0146'] 証明: ledger/proofs/L-0182.md
仮定: ['`(X, τ)` は `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）である（`X = ∅` のときは空に真）。']
`(X, τ)` を `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）とする。このとき任意の点 `p ∈ X` は `X` において単一の閉包保存（CP）閉近傍基 `ℬ ⊆ 𝒫(X)`（すなわち、閉集合からなる単一の CP 族 `ℬ` であって、(i) すべての `B ∈ ℬ` で `p ∈ int_X(B)`、かつ (ii) 任意の開集合 `O ∈ τ`（`p ∈ O`）に対しある `B ∈ ℬ` で `B ⊆ O` を満たす族）を持つ。

## L-0217 [非形式検証済み/未着手] deps=['L-0002', 'L-0006', 'L-0027', 'L-0151', 'L-0184', 'L-0188'] 証明: ledger/proofs/L-0217.md
仮定: []
宇宙レベル `Type 0` の位相空間に対する次の 2 命題：
- 命題 (i)：$\forall (X : \mathrm{Type}_0)\ \forall (\tau : \mathrm{TopologicalSpace}\ X),\ \mathrm{Proj.IsM1}(X, \tau) \to C_{\mathrm{CP}}(X) = X$；
- 命題 (ii)：$\forall (X : \mathrm{Type}_0)\ \forall (\tau : \mathrm{TopologicalSpace}\ X),\ X \neq \emptyset \land \mathrm{Proj.IsM1}(X, \tau) \to A_H(X) \neq \emptyset$
（ここで $C_{\mathrm{CP}}(X) := \{a \in X : \exists\,\text{単一 CP 開族 } \mathcal{U} \subseteq \tau,\ (\forall U \in \mathcal{U},\ a \in U) \land (\forall O \in \tau,\ (a \in O \implies \exists U \in \mathcal{U},\ U \subseteq O))\}$、$A_H(X) := \{a \in X : \exists\,\text{単一 CP 開族 } \mathcal{W} \subseteq \tau,\ (\forall W \in \mathcal{W},\ a \in \operatorname{cl}_X(W)) \land (\forall O \in \tau,\ (a \in O \implies \exists W \in \mathcal{W},\ W \subseteq O))\}$、$K_H(X) := X \setminus A_H(X)$）について、次が成り立つ：
1. (i) $\implies$ (ii)；
2. (i) $\iff \forall (X : \mathrm{Type}_0)\ \forall \tau,\ (\mathrm{Proj.IsM3}(X, \tau) \to (\mathrm{Proj.IsM1}(X, \tau) \iff C_{\mathrm{CP}}(X) = X))$；
3. (ii) $\iff \forall (X : \mathrm{Type}_0)\ \forall \tau,\ (\mathrm{Proj.IsM1}(X, \tau) \to \operatorname{cl}_X(A_H(X)) = X)$（後者は $\operatorname{int}_X(K_H(X)) = \emptyset$ と同値）。

## L-0263 [非形式検証済み/未着手] deps=['L-0002', 'L-0007', 'L-0025', 'L-0129', 'L-0146'] 証明: ledger/proofs/L-0263.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）である。', '(2) では $Z\\subseteq X$ は閉集合で、$(Z,\\tau_Z)$ は距離化可能である（$Z=\\emptyset$ を許す）。']
$\mathbb N=\{0,1,2,\dots\}$ とする。位相空間 $X$ の添字付き部分集合族 $\{A_i\}_{i\in I}$ が CP（単一の閉包保存族）とは、すべての $J\subseteq I$ で $\operatorname{cl}\bigcup_{i\in J}A_i=\bigcup_{i\in J}\operatorname{cl}A_i$ となることをいう。$\operatorname{cl},\operatorname{int}$ は $X$ でとる。$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）とする。このとき次が成り立つ。
(1)（点型単調正規作用素）$x\in U\in\tau$ であるすべての対 $(x,U)$ に開集合 $\mu(x,U)$ を対応させる写像 $\mu$ が存在して、(i) $x\in\mu(x,U)\subseteq U$、(ii) $\mu(x,U)\cap\mu(y,V)\neq\emptyset$ ならば $x\in V$ または $y\in U$、を満たす。
(2)（閉距離化可能集合に沿う CP 膨張作用素）$Z\subseteq X$ を閉集合で、部分空間 $(Z,\tau_Z)$ が距離化可能なもの（$Z=\emptyset$ を許す）とする。$X$ の閉集合の対 $(D,F)$ すべてに集合 $M(D,F)\subseteq X$ を対応させる写像 $M$ が存在して、次を満たす。
(a) $M(D,F)\cap F=\emptyset$。
(b) $(D\cap Z)\setminus F\subseteq\operatorname{int}M(D,F)$。
(c) $\{(D_i,F_i)\}_{i\in I}$ が閉集合の対の任意の添字付き族で、$\{D_i\}_{i\in I}$ が CP ならば、$\{D_i\cup M(D_i,F_i)\}_{i\in I}$ は閉集合からなる CP 族である（$\{F_i\}$ には何も仮定しない）。
(d) $M(D,F)\cap Z\subseteq\operatorname{cl}\operatorname{int}M(D,F)$。

## L-0264 [非形式検証済み/未着手] deps=['L-0002', 'L-0053', 'L-0151', 'L-0182', 'L-0263'] 証明: ledger/proofs/L-0264.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\\emptyset$ を許す）である。', '(1) では $X$ は閉集合列 $\\{Y_k\\}$ の和で、各 $Y_k$ に対して (a)–(d) を満たす写像 $M^{(k)}$ が存在する（$Y_k$ の距離化可能性は仮定しない）。', '(2) では $X$ は、部分空間として距離化可能な閉集合の可算和である。']
$\mathbb N=\{0,1,2,\dots\}$ とする。位相空間 $X$ の添字付き部分集合族 $\{A_i\}_{i\in I}$ が CP とは、すべての $J\subseteq I$ で $\operatorname{cl}\bigcup_{i\in J}A_i=\bigcup_{i\in J}\operatorname{cl}A_i$ となることをいう。$C_{\mathrm{CP}}(X)$ は、CP である開近傍基（開集合の CP 族で、全元が $p$ を含み、$p$ の任意の開近傍がその元を含むもの）を持つ点 $p\in X$ の全体とする。$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）とする。
(1)（貼り合わせ）$\{Y_k\}_{k\in\mathbb N}$ を $X$ の閉集合の列で $X=\bigcup_kY_k$ とする。各 $k$ について、$X$ の閉集合の対 $(D,F)$ に $X$ の部分集合を対応させる写像 $M^{(k)}$ が存在して、$Z:=Y_k$、$M:=M^{(k)}$ として次の (a)–(d) を満たすと仮定する。(a) $M(D,F)\cap F=\emptyset$。(b) $(D\cap Z)\setminus F\subseteq\operatorname{int}M(D,F)$。(c) 閉集合の対の族 $\{(D_i,F_i)\}_{i\in I}$ で $\{D_i\}_{i\in I}$ が CP なら、$\{D_i\cup M(D_i,F_i)\}_{i\in I}$ は閉集合からなる CP 族である。(d) $M(D,F)\cap Z\subseteq\operatorname{cl}\operatorname{int}M(D,F)$。このとき $C_{\mathrm{CP}}(X)=X$ である。
(2)（$F_\sigma$-距離化可能な $M_3$ 空間）$X=\bigcup_{k\in\mathbb N}Y_k$ で、各 $Y_k$ が $X$ の閉集合かつ部分空間として距離化可能（$Y_k=\emptyset$ を許す）ならば、$C_{\mathrm{CP}}(X)=X$ であり、`Proj.IsM1(X)` が成り立つ。

## L-0265 [非形式検証済み/未着手] deps=['L-0002', 'L-0005', 'L-0179', 'L-0181', 'L-0184', 'L-0188', 'L-0189', 'L-0243', 'L-0246', 'L-0252', 'L-0263', 'L-0264'] 証明: ledger/proofs/L-0265.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\\emptyset$ を許す）である。', '(1) では $W\\in\\tau$、$W\\cap K_{\\mathrm{cl}}\\neq\\emptyset$。(2) では $A_H(X)=\\emptyset$。(3) では `¬Proj.IsM1(X)`。(4) では $K_{\\mathrm{cl}}\\neq\\emptyset$。']
位相空間が **$F_\sigma$-距離化可能**とは、その空間の閉集合の可算和 $\bigcup_{k\in\mathbb N}Y_k$ として表され、各 $Y_k$ が部分空間位相で距離化可能であることをいう（$Y_k=\emptyset$ を許す）。空間 $Z$ に対し、$A_H(Z)$、$K_H(Z)=Z\setminus A_H(Z)$、$C_{\mathrm{CP}}(Z)$ は `[L-0188]` の定義、残余核 $R_Z(Z)$ は `[L-0179]`（`[L-0189]`）の定義による。$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）とし、$K_{\mathrm{cl}}:=\operatorname{cl}_X(K_H(X))$ とおく。
(1) $W\in\tau$ が $W\cap K_{\mathrm{cl}}\neq\emptyset$ を満たすならば、部分空間 $W\cap K_{\mathrm{cl}}$ は $F_\sigma$-距離化可能でない。
(2) $A_H(X)=\emptyset$ ならば、$X$ の空でない開部分空間はどれも $F_\sigma$-距離化可能でない。
(3) $X$ が $M_1$ 空間でないならば、$R_X(X)\neq\emptyset$ であり、$R_X(X)$ の任意の点の任意の開近傍 $W$ に対し、$W\cap K_{\mathrm{cl}}$ は $F_\sigma$-距離化可能でない。
(4) $K_{\mathrm{cl}}\neq\emptyset$ ならば、$F:=K_{\mathrm{cl}}$ に対して `[L-0243]` の条件 (1)–(3) を満たす族 $\{K_{k,\alpha}:k\in\mathbb N,\ \alpha\in I_k\}$ は存在しない。したがって、`[L-0246]`(1) の仮定と `[L-0252]`(2) の仮定を満たす空間は存在しない。

## L-0270 [非形式検証済み/未着手] deps=['L-0007', 'L-0013', 'L-0037', 'L-0129', 'L-0146'] 証明: ledger/proofs/L-0270.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）、$F\\subseteq X$ は任意の閉集合である。$F$ の疎閉性、コンパクト性、開基についての条件は仮定しない。', '(2) では $\\mathcal U$ は $(F,\\tau_F)$ の開集合の CP 族である。']
位相空間の部分集合族が CP（単一の閉包保存族）とは、任意の部分族 $\mathcal S$ で $\operatorname{cl}(\bigcup\mathcal S)=\bigcup_{A\in\mathcal S}\operatorname{cl}(A)$ となることをいう。$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）、$F\subseteq X$ を閉集合（$F=\emptyset$、$F=X$、$X=\emptyset$ を許す）とし、$V:=X\setminus F$、$\tau_F$ を $F$ の部分空間位相とする。
(1)（推移的開近傍割当）写像 $W:V\to\tau$ が存在して次を満たす。(1a) 全ての $z\in V$ で $z\in W(z)\subseteq V$。(1b) 全ての $z,z'\in V$ で、$z'\in W(z)$ ならば $W(z')\subseteq W(z)$。(1c) 全ての $x\in F$ と、$x\in G$ を満たす全ての $G\in\tau$ に対し、$x\notin\operatorname{cl}_X\bigl(\bigcup_{z\in V\setminus G}W(z)\bigr)$。
(2)（閉 CP 族への拡張）$\mathcal U\subseteq\tau_F$ を $(F,\tau_F)$ における CP 族とし、$\Lambda(\mathcal U):=\{(U,N)\in\mathcal U\times\tau:\operatorname{cl}_F(U)\subseteq N\}$ とおく。このとき $X$ の閉集合の族 $\{Q(U,N):(U,N)\in\Lambda(\mathcal U)\}$ が存在して、$X$ で CP であり、全ての $(U,N)\in\Lambda(\mathcal U)$ で $Q(U,N)\cap F=\operatorname{cl}_F(U)$、$Q(U,N)\subseteq N$、$U\subseteq\operatorname{int}_X(Q(U,N))$ を満たす。
(3) とくに、$F$ は $X$ で 1-CP 閉近傍基を持つ。すなわち、閉集合の CP 族 $\mathcal C$ で、全ての $C\in\mathcal C$ で $F\subseteq\operatorname{int}_X(C)$ であり、任意の開集合 $N\supseteq F$ に対しある $C\in\mathcal C$ で $C\subseteq N$ となるものが存在する。

## L-0272 [非形式検証済み/未着手] deps=['L-0002', 'L-0005', 'L-0178', 'L-0179', 'L-0184', 'L-0188', 'L-0189', 'L-0192', 'L-0271'] 証明: ledger/proofs/L-0272.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\\emptyset$ を許す）である。']
空間 $Z$ に対し、$A_H(Z)$、$K_H(Z)=Z\setminus A_H(Z)$、$C_{\mathrm{CP}}(Z)$ は `[L-0188]` の定義、$R_Z(Z)$ は `[L-0189]` の定義による。$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X=\emptyset$ を許す）とし、$K:=\operatorname{cl}_X(K_H(X))$ に部分空間位相 $\tau_K$ を入れる。このとき次が成り立つ。
(1) $K_H(X)\subseteq K_H(K)$ であり、$\operatorname{cl}_K(K_H(K))=K$、$\operatorname{int}_K(A_H(K))=\operatorname{int}_K(C_{\mathrm{CP}}(K))=\emptyset$。
(2) `¬Proj.IsM1(X)` ならば、$K\neq\emptyset$ かつ `¬Proj.IsM1(K)`。
(3) $R_X(X)\subseteq R_K(K)$。
(4) 次の (a) と (b) は同値である。(a) すべての $M_3$ 空間は $M_1$ 空間である。(b) $\operatorname{cl}_Y(K_H(Y))=Y$ を満たすすべての空でない $M_3$ 空間 $Y$ は $M_1$ 空間である。
(5) 次の (a′) と (b′) は同値である。(a′) すべての $M_3$ 空間 $X$ で $K_H(X)=\emptyset$。(b′) $\operatorname{cl}_Y(K_H(Y))=Y$ を満たす空でない $M_3$ 空間 $Y$ は存在しない。
(4)(5) は同値を述べるだけで、(a)、(b)、(a′)、(b′) のどれが成り立つかは主張しない。

## L-0273 [非形式検証済み/未着手] deps=['L-0002', 'L-0005', 'L-0181', 'L-0188', 'L-0189', 'L-0192', 'L-0265', 'L-0266', 'L-0272'] 証明: ledger/proofs/L-0273.md
仮定: ['(1) では $(X,\\tau)$ は $M_1$ でない $M_3$ 空間である。(2) は仮定のない同値である。(3) では、$M_1$ でない $M_3$ 空間が存在すると仮定する。']
空間 $Z$ に対し、$A_H(Z)$、$K_H(Z)=Z\setminus A_H(Z)$ は `[L-0188]` の定義、$R_Z(Z)$ は `[L-0189]` の定義による。$F_\sigma$-距離化可能（部分空間として距離化可能な閉集合の可算和であること）は L-0265、$\sigma$-離散（高々可算個の離散部分空間の和であること）は L-0266 の定義による。空でない $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）$Y$ について、次の条件 (N) を考える。
(N) `¬Proj.IsM1(Y)`、$\operatorname{cl}_Y(K_H(Y))=Y$、かつ $Y$ の全ての空でない開集合 $O$ について、部分空間 $O$ は $F_\sigma$-距離化可能でなく、$K_H(Y)\cap O$ は $\sigma$-離散でない（とくに非可算である）。
このとき次が成り立つ。
(1) $(X,\tau)$ が $M_1$ でない $M_3$ 空間ならば、部分空間 $Y:=\operatorname{cl}_X(K_H(X))$ は空でない $M_3$ 空間で (N) を満たす。
(2) $M_1$ でない $M_3$ 空間が存在することと、(N) を満たす空でない $M_3$ 空間が存在することは同値である。
(3) $M_1$ でない $M_3$ 空間が存在するならば、(N) を満たす空でない $M_3$ 空間 $Y$ で、次の (i) または (ii) を満たすものが存在する。(i) $A_H(Y)=\emptyset$。(ii) $\emptyset\neq R_Y(Y)\subseteq\operatorname{cl}_Y(A_H(Y))$。
(N) を満たす空間が存在するかどうかは主張しない。

## X-0024 行き止まり
$M_3$ 空間 $(X, \tau)$ の閉集合 $F \subseteq X$ に対し、補空間 $X \setminus F$ 上に単一の局所有限開被覆 $\mathcal{E}$ を固定しておき、$F$ の任意の開近傍 $O \supseteq F$ に対して $\{E \in \mathcal{E} : E \cap (X \setminus O) \neq \emptyset\}$ を用いて $\overline{\bigcup \{E \in \mathcal{E} : E \cap (X \setminus O) \neq \emptyset\}} \cap F = \emptyset$ を保ったまま $X \setminus O$ を分離できる（すなわち $X \setminus \overline{\bigcup \{E \in \mathcal{E} : E \cap (X \setminus O) \neq \emptyset\}}$ が $F$ の外開基を与える）。
反例/理由: まず任意の固定被覆 $\mathcal{E}$ に対しては成り立たない例として $X = \mathbb{R}$、$F = \mathbb{Z}$、$X \setminus O = \{k + 1/k : k \ge 2\}$ において $\mathcal{E} = \{(k, k+1) : k \in \mathbb{Z}\}$ のように $\overline{E} \cap F \neq \emptyset$ を許す局所有限被覆では $\overline{\bigcup \{E \in \mathcal{E} : E \cap (X \setminus O) \neq \emptyset\}} \cap F \neq \emptyset$ となる。さらに $\forall E \in \mathcal{E},\ \overline{E} \cap F = \emptyset$ を課しても、$X = \mathbb{R}^2$、$F = \mathbb{R} \times \{0\}$ 上で $E_k := B((1/k, 1/k), 1/(4k^2)) \cup B((k, 1), 1/4)$（$k \ge 3$）を含む $X \setminus F$ の局所有限開被覆 $\mathcal{E}$ と閉集合 $X \setminus O = \mathbb{R} \times \{1\}$ をとると、各 $E_k$ が $X \setminus O$ と交わり $(1/k, 1/k) \to (0, 0) \in F$ となるため $(0, 0) \in \overline{\bigcup \{E \in \mathcal{E} : E \cap (X \setminus O) \neq \emptyset\}} \cap F$ となり破綻する。

## X-0025 行き止まり
M_3 空間 (X, \tau) の一般の閉集合 M \subseteq X に対し、閉層化 G の各層 G(M, n) 内で局所有限閉集合族 \mathcal{K}_n の任意和族 \mathcal{F}_n = \{\bigcup \mathcal{K}' : \mathcal{K}' \subseteq \mathcal{K}_n\} をとり、任意の開集合 O \supseteq M に対して M \subseteq \bigcup_{n \in \mathbb{N}} \operatorname{int}(F_n) かつ \bigcup_{n \in \mathbb{N}} F_n \subseteq O となるように閉近傍基を構成できれば、M のすべての点 p \in M が X において第一可算（可算開近傍基を持つ）にならねばならない；さらに非第一可算点 M = \{p\}（例：S_\omega の 0）に対しても同じ層化和による局所有限パーツ閉近傍基構成が可能である。
反例/理由: 前半（一般閉集合 M での全点第一可算性）の反例：X = S_\omega（sequential fan）、M = X、各 n \in \mathbb{N} に対し \mathcal{K}_n = \{X\} とおくと、M = X の開近傍は O = X のみであるため仮定をすべて満たすが、0 \in M は S_\omega で可算開近傍基を持たない。後半（非第一可算点での局所有限パーツ構成可能性）の反例：X = S_\omega、M = \{0\}。任意の n で \mathcal{K}_n(0) := \{K \in \mathcal{K}_n : 0 \in K\} が有限ゆえ \operatorname{int}(\bigcup \mathcal{S})（\mathcal{S} \subseteq \mathcal{K}_n(0)）が 0 の可算開近傍基を与えてしまい、0 が非第一可算であることに矛盾する。

## X-0079 行き止まり
一般の M₁ 空間において、σ-CP 開基 ℬ = ⋃_{n ∈ ℕ} ℬ_n と点 x を含む減少開近傍列 {H_n}（clopen とは限らない）に対し、𝒰_x := ⋃_{n ∈ ℕ} {B ∩ H_n : B ∈ ℬ_n, x ∈ B} は単一 CP 開近傍基をなす。
反例/理由: ℝ（通常位相）上で x = 0、H = (-1, 1)、および j ≥ 2 に対して B_j := (-1, 1 - 1/j) ∪ (1, 2) とおく。全元が 0 を含む開集合であり {B_j : j ≥ 2} は単一 CP 族だが、{B_j ∩ H : j ≥ 2} = {(-1, 1 - 1/j) : j ≥ 2} は 1 ∈ cl(⋃_j (B_j ∩ H)) ∖ ⋃_j cl(B_j ∩ H) となり CP 性を失う（j = 1 では 0 ∉ B_1 のため j ≥ 2 に修正済み）。

## X-0080 行き止まり
任意の M₃ 空間 X と点 p ∈ X に対し、X ∖ {p} の任意の局所有限閉被覆 ℱ から作られる単一 CP 開族 𝒰(ℱ) := {X ∖ ⋃ 𝒢 : 𝒢 ⊆ ℱ, p ∉ cl_X(⋃ 𝒢)} は p の外開近傍基をなす。
反例/理由: Arens 空間 S₂ の点 p = ∞。S₂ ∖ {∞} の任意の局所有限閉被覆 ℱ に対し、各 x_n の開近傍が有限個の F ∈ ℱ としか交わらないため鳩の巣原理である F_n ∋ x_n が無限個の p_{n, m} を含む。各 n で y_n ∈ F_n ∩ {p_{n, m}} を選ぶと K := {y_n} は閉かつ ∞ ∉ K だが x_n ∈ st(K, ℱ) → ∞ となり ∞ ∈ cl(st(K, ℱ)) となるため外開基性が破綻する。

## X-0081 行き止まり
閉連続全射 g : Y → X について、Y の単一 CP 開族 {U_n} に対し V(U) := X ∖ g(Y ∖ U) で定める族 {V(U_n)} は X の単一 CP 族である。
反例/理由: Y := [0, 2] ⊔ [0, 2], X := [0, 2], g(t, i) := t (i ∈ {0, 1}), U_n := (([0, 1) ∪ (1 + 1/n, 2]) × {0}) ∪ (([0, 1 - 1/n) ∪ (1, 2]) × {1}) (n ≥ 1)。Y では全 n で (1, 0), (1, 1) ∈ cl_Y(U_n) ゆえ {U_n} は単一 CP 開族だが、V(U_n) = [0, 1 - 1/n) ∪ (1 + 1/n, 2] は 1 ∈ cl(⋃_n V(U_n)) ∖ ⋃_n cl(V(U_n)) となり CP 性を失う。

## X-0082 行き止まり
単一 CP 族 𝒱 の双対族 {X ∖ ⋃_{B ∈ 𝒮} cl_X(B) : 𝒮 ⊆ 𝒱} は単一 CP 族である。
反例/理由: ℝ 上の減少列 A_i := (-1/(2i), 1/(2i)) (i ≥ 1) は単一 CP 族だが、W_i := ℝ ∖ [-1/(2i), 1/(2i)] は 0 ∈ cl(⋃_i W_i) ∖ ⋃_i cl(W_i) となり CP 性を破る。

## X-0087 行き止まり
Baire クラス (B) の $M_3$ 空間 $(U, \tau_U)$ 内の空でない疎閉集合 $M \subseteq U$ に対して、`[L-0155]`(1)(2) または `[L-0164]`(1)(2) の前提条件が成立する。
反例/理由: 存在しない。$E_{\neg\mathrm{CP}}(U)$ が稠密かつ $U$ に孤立点がないため、任意の非空疎閉 $M \subseteq U$ で $E_{\neg\mathrm{CP}}(U) \setminus M$ も稠密となり、$M \subseteq U_0 \in \tau_U$ で $U_0 \setminus M$ は孤立点を持たず $\operatorname{cl}_U((E_{\neg\mathrm{CP}}(U) \setminus M) \cap U_0) = \operatorname{cl}_U(U_0)$ は非可算・非コンパクトとなる。

