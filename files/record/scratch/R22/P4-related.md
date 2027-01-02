## L-0108 [非形式検証済み/未着手] deps=['L-0006', 'L-0107'] 証明: ledger/proofs/L-0108.md
仮定: ['$(X, \\tau)$ は任意の $M_2$ 空間である。']
$(X, \tau)$ を任意の $M_2$ 空間（`SPEC.md` §2.5）とし、$\mathbb{N} := \{0, 1, 2, \dots\}$、$\infty \notin \mathbb{N}$ とする。台集合 $Z := (X \times \{\infty\}) \cup (X \times \mathbb{N})$（互いに素な直和；$X = \emptyset$ なら $Z = \emptyset$）上に、各 $x \in X$、$U \in \tau$（$x \in U$）、$m \in \mathbb{N}$ に対して
$$W(U, m) := (U \times \{\infty\}) \cup \bigcup_{k \ge m} (U \times \{k\})$$
とおき、各点 $p \in Z$ の基本近傍族を
$$\mathcal{N}(p) := \begin{cases} \{\{(y, k)\}\} & (p = (y, k) \in X \times \mathbb{N}), \\ \{W(U, m) : x \in U \in \tau,\ m \in \mathbb{N}\} & (p = (x, \infty) \in X \times \{\infty\}) \end{cases}$$
として $\tau_Z := \{O \subseteq Z : \forall p \in O,\ \exists B \in \mathcal{N}(p),\ B \subseteq O\}$ と定める。このとき次が成り立つ：
1. $\tau_Z$ は $Z$ 上の有効な $T_3$ 位相を定め、写像 $\iota : X \to Z,\ \iota(x) := (x, \infty)$ は像 $F := X \times \{\infty\}$ への位相同型写像である。さらに $F$ は $Z$ の疎閉部分集合（$Z$ で閉集合かつ $\operatorname{int}_Z(F) = \emptyset$）であり、補空間 $Z \setminus F = X \times \mathbb{N}$ のすべての点は $Z$ の孤立点（$\{(y, k)\} \in \tau_Z$）である。
2. $(Z, \tau_Z)$ は $M_1$ 空間（`SPEC.md` §2.4 / `Proj.IsM1(Z)`；とくに `[L-0006]` より `Proj.IsM3(Z)`）である。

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

## L-0168 [非形式検証済み/未着手] deps=['L-0006', 'L-0005', 'L-0035', 'L-0165'] 証明: ledger/proofs/L-0168.md
仮定: ['Z は M₁', 'F は閉部分空間', '𝓑=⋃𝓑ₙ は各層 CP の開基']
Z は M₁、F は閉部分空間、𝓑=⋃𝓑ₙ は各層 CP の開基。K_B=F∩cl_Z B、V_B=int_F K_B、R_B=cl_F V_B、Jₙ(p)={B∈𝓑ₙ:p∈K_B∖R_B}、Eₙ={p∈F:p∈cl_F ⋃_{B∈Jₙ(p)}V_B}、E=cl_F ⋃Eₙ とする。V は F の開基で各層が CP である必要十分条件は対応する Eₙ が空であること。K_B∖R_B⊆cl_Z(B∖F)。Eₙ の点の各近傍は Jₙ(p) 由来の無限個の異なる V_B に当たる。K_B が E と交わらない項だけでも F 内で層ごとに CP かつ F∖E の全点の基を与える。F が非 M₁ なら E は非空で、可算なら F 内の σ-CP 開近傍基を欠く点を含み、E の任意の σ-局所有限閉ネットワークには F 内の σ-CP 開外開基も可算閉近傍基もない非空元がある。

## L-0171 [非形式検証済み/未着手] deps=['L-0146', 'L-0073', 'L-0006', 'L-0005', 'L-0126'] 証明: ledger/proofs/L-0171.md
仮定: ['X は T₃ で閉 σ-CP 準基 𝓠（x∈U 開に x∈int Q⊆Q⊆U）を持つ', 'D は σ-閉離散で各 Q に cl(D∩Q)=Q']
X は T₃ で閉 σ-CP 準基 𝓠（x∈U 開に x∈int Q⊆Q⊆U）を持つ、D は σ-閉離散で各 Q に cl(D∩Q)=Q。Z=(X×{★})∪(D×ℕ)、s(x)=(x,★)、r は第一射影とする。I=D×ℕ を孤立させ、切断上は開 U⊆X と有限 H⊆I について r⁻¹U∖H を基本開集合とする。Z は M₁、s は疎閉埋込、r は完全全射で繊維は {s(x)}∪(({x}∩D)×ℕ)、境界は高々一点。B(Q,H)=(s(int Q)∪((D∩Q)×ℕ))∖H 全てを含む σ-CP 開基があり、繊維全体が B に入る点の集合は int Q∖r(H)。さらに全 M₃ が M₁ であることは、閉切断を持つ M₁ からの完全全射で切断外は孤立、繊維は単点又は収束列型、境界高々一点、非単元繊維の添字集合が σ-閉離散の場合の M₁ 像保存と同値。こうした写像の既約な閉全射制限は同相。孤立補空間を持つ任意の疎閉対（周囲 M₁）に cl B∩F⊆cl_F(B∩F) を全元で満たす σ-CP 開基が存在することも同値。

## L-0179 [非形式検証済み/未着手] deps=['L-0146', 'L-0166', 'L-0178'] 証明: ledger/proofs/L-0179.md
仮定: ['`(X, τ)` は `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）である（`X = ∅` を許す）。']
`(X, τ)` を `M₃` 空間（`SPEC.md` §2.6 / `Proj.IsM3`）とし、`E_{¬CP} := {x ∈ X : x は X において閉包保存（CP）な開近傍基を持たない}` とおく。また部分集合 `A ⊆ X` に対する述語 `I(A)` を「`X` の `σ`-CP 開族 `ℬ = ⋃_{n ∈ ℕ} ℬ_n ⊆ τ` が存在し、任意の `x ∈ A` と開集合 `U ∈ τ`（`x ∈ U`）に対しある `B ∈ ℬ` で `x ∈ B ⊆ U` を満たすこと」（`[L-0178]`）と定義する。このとき次が成り立つ：(1) `I(X ∖ cl_X(E_{¬CP}))` が成り立つ。(2) 任意の部分集合 `A ⊆ X` に対し、`A` において相対閉な部分集合 `R(A) ⊆ A`（具体的には `R(A) := A ∖ ⋃ {W ⊆ A : W は A で相対開かつ I(W)}`）が存在して、`I(A ∖ R(A))` が成り立ち、かつ `R(A)` の任意の空でない相対開部分集合 `V ⊆ R(A)` に対して `I(V)` は偽である。(3) 任意の部分集合 `A ⊆ X` に対し `I(A) ⇔ R(A) = ∅` が成り立つ。さらに `R(X)` は `X` の閉集合であり `R(X) ⊆ cl_X(E_{¬CP})` を満たす。

## L-0189 [非形式検証済み/未着手] deps=['L-0003', 'L-0004', 'L-0005', 'L-0178', 'L-0179'] 証明: ledger/proofs/L-0189.md
仮定: ['$(X, \\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X = \\emptyset$ を許す）である。', '$Y \\in \\tau$ は開部分空間である。']
$(X, \tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X = \emptyset$ を許す）、$Y \in \tau$ を任意の開部分空間（部分空間位相 $\tau_Y := \{U \cap Y : U \in \tau\} = \{U \in \tau : U \subseteq Y\}$ を備え、`[L-0005]` より $M_3$ 空間）とする。空間 $Z \in \{X, Y\}$ に対し、部分集合 $A \subseteq Z$ の述語 $I_Z(A)$ を「$Z$ の $\sigma$-CP 開族 $\mathcal{B} = \bigcup_{n \in \mathbb{N}} \mathcal{B}_n \subseteq \tau_Z$ が存在し、任意の $x \in A$ と開集合 $U \in \tau_Z$（$x \in U$）に対しある $B \in \mathcal{B}$ で $x \in B \subseteq U$ を満たすこと」（`[L-0178]`）、残余核 $R_Z(Z) := Z \setminus \bigcup \{W \in \tau_Z : I_Z(W)\}$（`[L-0179]`）と定める。このとき次が成り立つ：
(1) 任意の部分集合 $A \subseteq Y$ に対して $I_X(A) \iff I_Y(A)$ が成り立つ。
(2) $R_Y(Y) = R_X(X) \cap Y$ が成り立つ。

## L-0199 [非形式検証済み/未着手] deps=['L-0198', 'L-0002', 'L-0004', 'L-0027', 'L-0035', 'L-0146', 'L-0170', 'L-0171', 'L-0178'] 証明: ledger/proofs/L-0199.md
仮定: ['$(X, \\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X = \\emptyset$ を許す）である。', '$\\mathcal{Q} = \\bigcup_{n \\in \\mathbb{N}} \\mathcal{Q}_n$ は $X$ の閉 $\\sigma$-CP 準基、$D = \\bigcup_{m \\in \\mathbb{N}} D_m$ は各 $D_m$ が閉離散で全 $Q \\in \\mathcal{Q}$ につき $\\operatorname{cl}_X(D \\cap Q) = Q$ を満たす集合であり、$Z, s, F, I_Z, r$ は `[L-0171]` の孤立点拡大である。', '$W \\in \\tau$ は任意の開集合である。']
$(X, \tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X = \emptyset$ を許す）、$\mathcal{Q} = \bigcup_{n \in \mathbb{N}} \mathcal{Q}_n$ をその閉 $\sigma$-CP 準基（`[L-0146]`）、$D = \bigcup_{m \in \mathbb{N}} D_m$ を各 $D_m$ が $X$ で閉離散かつすべての $Q \in \mathcal{Q}$ で $\operatorname{cl}_X(D \cap Q) = Q$ を満たす集合（`[L-0002]`・`[L-0035]`・`[L-0170]` より存在）とする。`[L-0171]` の孤立点拡大 $Z := (X \times \{\star\}) \cup (D \times \mathbb{N})$、切断 $s : X \to F := s(X) \subseteq Z$、孤立点集合 $I_Z := D \times \mathbb{N}$、射影 $r : Z \to X$ を考える。また部分集合 $A \subseteq X$ に対し `[L-0178]` の述語 $I(A)$、および $K_H(X) := X \setminus \{a \in X : \text{単一 CP 開族 } \mathcal{W}(a) \subseteq \tau \text{ が存在し、} \forall W \in \mathcal{W}(a),\ a \in \operatorname{cl}_X(W) \land \forall O \in \tau,\ (a \in O \implies \exists W \in \mathcal{W}(a),\ W \subseteq O)\}$、$E_{\mathrm{int}}(\mathcal{Q}_n) := \{p \in X : p \in \operatorname{cl}_X(\bigcup\{\operatorname{int}_X(Q) : Q \in \mathcal{Q}_n,\ p \in Q \setminus \operatorname{cl}_X(\operatorname{int}_X(Q))\})\}$、$F^*(\mathcal{Q}) := \operatorname{cl}_X(\bigcup_{n \in \mathbb{N}} (\operatorname{cl}_X(E_{\mathrm{int}}(\mathcal{Q}_n)) \cap K_H(X)))$ とする。このとき、任意の開集合 $W \in \tau$ について次の 2 条件は同値である：
(a) $X$ において $I(W)$ が成り立つ；
(b) $Z$ において $\sigma$-CP 開集合族 $\mathcal{B} = \bigcup_{n \in \mathbb{N}} \mathcal{B}_n$ が存在して、(i) すべての $B \in \mathcal{B}$ が境界保存条件 $F \cap \operatorname{cl}_Z(B) \subseteq \operatorname{cl}_F(B \cap F)$ を満たし、かつ (ii) 任意の $z \in s(W) \cup I_Z$ と $Z$ の任意の開近傍 $G \ni z$ に対しある $B \in \mathcal{B}$ で $z \in B \subseteq G$ を満たす。
とくに、$W := X \setminus F^*(\mathcal{Q})$ に対して (b) が無条件に成り立ち、もし $F^*(\mathcal{Q}) = \emptyset$ ならば、$Z$ はすべての元で境界保存条件を満たす $\sigma$-CP 開基を持ち、$(X, \tau)$ は $M_1$ 空間（`SPEC.md` §2.4 / `Proj.IsM1`）である。

## L-0236 [非形式検証済み/未着手] deps=['L-0234', 'L-0235', 'L-0002', 'L-0005', 'L-0146', 'L-0184', 'L-0188', 'L-0192'] 証明: ledger/proofs/L-0236.md
仮定: ['$(X, \\tau)$ は任意の $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X = \\emptyset$ を許す）である。', '(1) では $X \\neq \\emptyset \\land A_H(X) = \\emptyset$、(2) では非第一類性、(3) では均質性を仮定する。']
疎閉集合・第一類集合・第一類空間・非第一類空間・Baire 空間は `[L-0232]` の通りとし、$A_H(X), K_H(X), C_{\mathrm{CP}}(X), E_{\neg\mathrm{CP}}(X)$ は `[L-0184]` の通りとする。$(X, \tau)$ を任意の $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`、$X = \emptyset$ を許す）とする。このとき：
1. （クラス (A) 空間は第一類）もし $X \neq \emptyset$ かつ $A_H(X) = \emptyset$（すなわち $K_H(X) = E_{\neg\mathrm{CP}}(X) = X$ かつ $C_{\mathrm{CP}}(X) = \emptyset$）であるならば、$(X, \tau)$ は $X$ において第一類（痩）空間である。したがって、非第一類（とくに空でない Baire）かつ $A_H(X) = \emptyset$ である $M_3$ 空間は存在しない。
2. （Baire 開部分空間への局所還元）もし $(X, \tau)$ が非第一類空間（したがって $X \neq \emptyset$）ならば、空でない開集合 $G \in \tau$（`[L-0235]` の $G(X)$）が存在して、$(G, \tau_G)$ は空でない Baire $M_3$ 空間であり、かつ $C_{\mathrm{CP}}(X) \cap G$ および $A_H(X) \cap G$ は $G$ の稠密 $G_\delta$ 部分集合（$X$ でも $G_\delta$ 集合）を含み、$G$ で稠密かつ補第一類（とくに非空・非第一類）である。
3. （均質 $M_3$ 空間の排他的二分法）もし $(X, \tau)$ が均質（任意の $x, y \in X$ に対し $h(x) = y$ なる自己同相 $h : X \to X$ が存在）ならば、次のいずれか一方のみが成り立つ：(a) $(X, \tau)$ は第一類空間である（$X = \emptyset$ は (a) に属し `Proj.IsM1(∅)`）；(b) $(X, \tau)$ は空でない Baire 空間であり、$C_{\mathrm{CP}}(X) = A_H(X) = X$ かつ `Proj.IsM1(X)` である。

## L-0270 [非形式検証済み/未着手] deps=['L-0007', 'L-0013', 'L-0037', 'L-0129', 'L-0146'] 証明: ledger/proofs/L-0270.md
仮定: ['$(X,\\tau)$ は $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）、$F\\subseteq X$ は任意の閉集合である。$F$ の疎閉性、コンパクト性、開基についての条件は仮定しない。', '(2) では $\\mathcal U$ は $(F,\\tau_F)$ の開集合の CP 族である。']
位相空間の部分集合族が CP（単一の閉包保存族）とは、任意の部分族 $\mathcal S$ で $\operatorname{cl}(\bigcup\mathcal S)=\bigcup_{A\in\mathcal S}\operatorname{cl}(A)$ となることをいう。$(X,\tau)$ を $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）、$F\subseteq X$ を閉集合（$F=\emptyset$、$F=X$、$X=\emptyset$ を許す）とし、$V:=X\setminus F$、$\tau_F$ を $F$ の部分空間位相とする。
(1)（推移的開近傍割当）写像 $W:V\to\tau$ が存在して次を満たす。(1a) 全ての $z\in V$ で $z\in W(z)\subseteq V$。(1b) 全ての $z,z'\in V$ で、$z'\in W(z)$ ならば $W(z')\subseteq W(z)$。(1c) 全ての $x\in F$ と、$x\in G$ を満たす全ての $G\in\tau$ に対し、$x\notin\operatorname{cl}_X\bigl(\bigcup_{z\in V\setminus G}W(z)\bigr)$。
(2)（閉 CP 族への拡張）$\mathcal U\subseteq\tau_F$ を $(F,\tau_F)$ における CP 族とし、$\Lambda(\mathcal U):=\{(U,N)\in\mathcal U\times\tau:\operatorname{cl}_F(U)\subseteq N\}$ とおく。このとき $X$ の閉集合の族 $\{Q(U,N):(U,N)\in\Lambda(\mathcal U)\}$ が存在して、$X$ で CP であり、全ての $(U,N)\in\Lambda(\mathcal U)$ で $Q(U,N)\cap F=\operatorname{cl}_F(U)$、$Q(U,N)\subseteq N$、$U\subseteq\operatorname{int}_X(Q(U,N))$ を満たす。
(3) とくに、$F$ は $X$ で 1-CP 閉近傍基を持つ。すなわち、閉集合の CP 族 $\mathcal C$ で、全ての $C\in\mathcal C$ で $F\subseteq\operatorname{int}_X(C)$ であり、任意の開集合 $N\supseteq F$ に対しある $C\in\mathcal C$ で $C\subseteq N$ となるものが存在する。

## L-0273 [非形式検証済み/未着手] deps=['L-0002', 'L-0005', 'L-0181', 'L-0188', 'L-0189', 'L-0192', 'L-0265', 'L-0266', 'L-0272'] 証明: ledger/proofs/L-0273.md
仮定: ['(1) では $(X,\\tau)$ は $M_1$ でない $M_3$ 空間である。(2) は仮定のない同値である。(3) では、$M_1$ でない $M_3$ 空間が存在すると仮定する。']
空間 $Z$ に対し、$A_H(Z)$、$K_H(Z)=Z\setminus A_H(Z)$ は `[L-0188]` の定義、$R_Z(Z)$ は `[L-0189]` の定義による。$F_\sigma$-距離化可能（部分空間として距離化可能な閉集合の可算和であること）は L-0265、$\sigma$-離散（高々可算個の離散部分空間の和であること）は L-0266 の定義による。空でない $M_3$ 空間（`SPEC.md` §2.6 / `Proj.IsM3`）$Y$ について、次の条件 (N) を考える。
(N) `¬Proj.IsM1(Y)`、$\operatorname{cl}_Y(K_H(Y))=Y$、かつ $Y$ の全ての空でない開集合 $O$ について、部分空間 $O$ は $F_\sigma$-距離化可能でなく、$K_H(Y)\cap O$ は $\sigma$-離散でない（とくに非可算である）。
このとき次が成り立つ。
(1) $(X,\tau)$ が $M_1$ でない $M_3$ 空間ならば、部分空間 $Y:=\operatorname{cl}_X(K_H(X))$ は空でない $M_3$ 空間で (N) を満たす。
(2) $M_1$ でない $M_3$ 空間が存在することと、(N) を満たす空でない $M_3$ 空間が存在することは同値である。
(3) $M_1$ でない $M_3$ 空間が存在するならば、(N) を満たす空でない $M_3$ 空間 $Y$ で、次の (i) または (ii) を満たすものが存在する。(i) $A_H(Y)=\emptyset$。(ii) $\emptyset\neq R_Y(Y)\subseteq\operatorname{cl}_Y(A_H(Y))$。
(N) を満たす空間が存在するかどうかは主張しない。

## L-0274 [非形式検証済み/未着手] deps=['L-0002', 'L-0004', 'L-0005', 'L-0006', 'L-0007', 'L-0037', 'L-0127', 'L-0139', 'L-0146', 'L-0178', 'L-0179', 'L-0184', 'L-0188', 'L-0189', 'L-0216', 'L-0262'] 証明: ledger/proofs/L-0274.md
仮定: ['$(Z,\\tau_Z)$ は $M_2$ 空間（`SPEC.md` §2.5）、$F\\subseteq Z$ は、$Z\\setminus F$ の全点が $Z$ の孤立点である閉集合である（$Z=\\emptyset$、$F=\\emptyset$、$F=Z$ を許す）。', '(3) の後半では、$\\mathcal B=\\bigcup_{n\\in\\mathbb N}\\mathcal B_n$ は $F$ の全点の局所開基をなす、$Z$ の単一 CP 開族の列である。', '(4) ではさらに $Z_0(F)=F$ であり、$E=\\operatorname{cl}_F(\\bigcup_nL_F^{\\mathrm{ess}}(\\mathcal B_n))$ の各点 $p$ が、$\\sigma$-局所有限な開基を持つ相対開近傍 $O_p\\in\\tau_E$ を持つ。']
以下 $\mathbb N:=\{0,1,2,\dots\}$ とし、単一 CP 族・$\sigma$-CP 族・$A_H,K_H,C_{\mathrm{CP}},E_{\neg\mathrm{CP}}$ は `[L-0184]`、$I_F(\cdot)$ は `[L-0178]`、$R_F(F)$ は `[L-0179]`、$Z_0(F)$ は `[L-0216]` の通りに定める。$(Z,\tau_Z)$ を $M_2$ 空間（`SPEC.md` §2.5。`[L-0127]`(1) より $M_3$ 空間でもある。`[L-0006]` と `[L-0146]` より $M_1$ 空間は $M_2$ 空間なので、特別な場合として $M_1$ 空間を含む。$M_2$ 空間が $M_1$ 空間であるとは主張していない）とし、$F\subseteq Z$ を、$Z\setminus F$ の全ての点が $Z$ の孤立点である閉集合とする（$Z=\emptyset$、$F=\emptyset$、$F=Z$ を許す）。`[L-0037]` により写像 $\kappa:\tau_F\to\tau_Z$ を固定する（$\kappa(V)\cap F=V$、$V_1\cap V_2=\emptyset\Rightarrow\kappa(V_1)\cap\kappa(V_2)=\emptyset$、$V_1\subseteq V_2\Rightarrow\kappa(V_1)\subseteq\kappa(V_2)$）。各 $B\in\tau_Z$ に対し $B^\#\in\tau_Z$ を、$B\cap F=\emptyset$ なら $\emptyset$、$B\cap F\neq\emptyset$ なら $B\cap\kappa(B\cap F)$ と定める。$\mathcal B\subseteq\tau_Z$ に対し $\mathcal B^\#:=\{B^\#:B\in\mathcal B\}$、$\mathcal B|_F:=\{B\cap F:B\in\mathcal B\}$ とおき、漏出集合を $\operatorname{Leak}_F(\mathcal B):=\bigcup_{B\in\mathcal B}\bigl((\operatorname{cl}_Z(B)\cap F)\setminus\operatorname{cl}_F(B\cap F)\bigr)$、本質的漏出集合を $L_F^{\mathrm{ess}}(\mathcal B):=\bigcup_{\mathcal S\subseteq\mathcal B}\bigl(\operatorname{cl}_F(\bigcup_{B\in\mathcal S}(B\cap F))\setminus\bigcup_{B\in\mathcal S}\operatorname{cl}_F(B\cap F)\bigr)$ とする。このとき次が成り立つ。
(1)（境界保存性）全ての $B\in\tau_Z$ に対し $B^\#\in\tau_Z$、$B^\#\subseteq B$、$B^\#\cap F=B\cap F$、$\operatorname{cl}_Z(B^\#)\cap F=\operatorname{cl}_F(B^\#\cap F)$。
(2)（収縮の CP 性）任意の $\mathcal B\subseteq\tau_Z$ に対し、次の 3 条件は同値である：$\mathcal B^\#$ が $Z$ で単一 CP 開族である；$\mathcal B|_F$ が $F$ で単一 CP 開族である；$L_F^{\mathrm{ess}}(\mathcal B)=\emptyset$。
(3)（漏出の包含と残余核）任意の単一 CP 開族 $\mathcal B_n\subseteq\tau_Z$ に対し $L_F^{\mathrm{ess}}(\mathcal B_n)\subseteq\operatorname{Leak}_F(\mathcal B_n)\subseteq F$。さらに、$\mathcal B=\bigcup_{n\in\mathbb N}\mathcal B_n\subseteq\tau_Z$（各 $\mathcal B_n$ は $Z$ の単一 CP 開族）が $F$ の全点の局所開基をなす（$\forall x\in F,\ \forall U\in\tau_Z,\ (x\in U\Rightarrow\exists n\in\mathbb N,\ \exists B\in\mathcal B_n,\ x\in B\subseteq U)$）とし、$E:=\operatorname{cl}_F(\bigcup_{n\in\mathbb N}L_F^{\mathrm{ess}}(\mathcal B_n))\subseteq F$ とおくならば、$I_F(F\setminus E)$ が成り立ち $R_F(F)\subseteq E$ である。$E=\emptyset$ の場合には、`Proj.IsM1(F)` が成り立ち、$\mathcal O_n:=\mathcal B_n^\#$ が `[L-0139]`(2)(iv) の条件（各 $\mathcal O_n$ が $Z$ の単一 CP 開族で境界保存 $\operatorname{cl}_Z(O)\cap F\subseteq\operatorname{cl}_F(O\cap F)$ を満たし、$\bigcup_n\mathcal O_n$ が $F$ の全点の局所開基をなす）を満たす。
(4)（零次元の $F$ で漏出が局所距離化可能な場合）(3) の設定で、さらに $Z_0(F)=F$ であり、かつ $E$ が局所的に $\sigma$-局所有限開基を持つ（すなわち $\forall p\in E,\ \exists O_p\in\tau_E,\ p\in O_p$ で、部分空間 $(O_p,\tau_{O_p})$ が $\sigma$-局所有限な開基を持つ）ならば、`Proj.IsM1(F)`、$C_{\mathrm{CP}}(F)=F$、および `[L-0139]`(2)(iv) が成り立つ。

## X-0043 行き止まり
孤立点補空間を持つ $M_2$ 空間（特に既知の非 $M_0$ な $M_1$ 空間 $B, W_I, Z_{\mathrm{adj}}$ 等）$(Z, \tau_Z)$ の閉部分空間 $(F, \tau_F)$ が $M_1$ 空間であるにもかかわらず、$Z$ のいかなる $\sigma$-CP 開基も `[L-0027]` の境界保存条件 $\overline{C}^Z \cap F \subseteq \overline{C \cap F}^F$ を満たさず非保存例を作れる。
反例/理由: 反例は存在しない（孤立点補空間を持つ任意の $M_2$ 空間 $Z$ と閉部分空間 $F \subseteq Z$ に対し、$(F, \tau_F)$ が $M_1$ 空間であることと、$(Z, \tau_Z)$ が `[L-0027]` の境界保存条件を満たす $\sigma$-CP 開基を持つ $M_1$ 空間であることは ZFC で同値である）。

## X-0071 行き止まり
任意の σ-CP 開基の一層を疎閉部分空間に制限し、全項を保持して可算 CP 分割できる。閉包跡の内部やその相対閉包でも同様。
反例/理由: 有限二進列と枝の空間を無限高さに置き有限高さを孤立させた L-0169 の A_a。

## X-0072 行き止まり
完全射影の σ-CP 開基の飽和核全体が開基なら必ず σ-CP である。
反例/理由: L-0172 の区間上の射影。核に Cantor 集合の内部端点 t ごとの [0,t) が含まれる。

## X-0073 行き止まり
切断外孤立と繊維の同相型だけで座標表示された B(X,∅) の核は X になる。
反例/理由: L-0172 の Z に孤立点 p を直和し r(p)=0 とし、元の B は変えない。

## X-0085 行き止まり
非第一類（とくに空でない Baire）かつ $A_H(X) = \emptyset$（クラス (A)）を満たす $M_3$ 空間 $(X, \tau)$ が存在する。
反例/理由: 存在しない。任意の $M_3$ 空間 $(X, \tau)$ と閉 $\sigma$-CP 準基 $\mathcal{Q}$ に対し、$V(\mathcal{Q}) := \bigcap_{n \in \mathbb{N}} (X \setminus \operatorname{cl}_X(\partial(\mathcal{Q}_n)))$ は補第一類であり、Baire・$Z^K$・$Z_0$ の仮定なしで $V(\mathcal{Q}) \subseteq C_{\mathrm{CP}}(X) \subseteq A_H(X)$ が成り立つため、$A_H(X) = \emptyset$ ならば $X = X \setminus V(\mathcal{Q})$ は必ず第一類空間になる。

