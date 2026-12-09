{
  "defs_lean": "import Mathlib.Topology.Separation.Regular\n\n/-!\n# Defs: M₁ 空間と M₃ 空間（層状空間）の定義\n\n`SPEC.md` 第2節および第10節（G0 決定）に基づく、`MainStatement` の定式化に必要な最小限の定義群。\nT₁ 空間および正則空間には Mathlib の `T1Space`・`RegularSpace` を用い、\n閉包保存族・σ-閉包保存族・開基・M₁ 空間・M₃ 空間を以下に定義する。\n-/\n\nnamespace Proj\n\n/-- SPEC §2.2: 部分集合族 `𝒜 : Set (Set X)` が閉包保存（closure-preserving）であるとは、\n任意の部分族 `𝒜' ⊆ 𝒜` に対して `closure (⋃₀ 𝒜') = ⋃ A ∈ 𝒜', closure A` が成り立つことである。 -/\ndef IsClosurePreserving {X : Type*} [TopologicalSpace X] (𝒜 : Set (Set X)) : Prop :=\n  ∀ 𝒜' ⊆ 𝒜, closure (⋃₀ 𝒜') = ⋃ A ∈ 𝒜', closure A\n\n/-- SPEC §2.3, §3 A7: 部分集合族 `ℬ : Set (Set X)` が σ-閉包保存（σ-closure-preserving）\nであるとは、`ℕ` 添字の族の列 `ℬₙ : ℕ → Set (Set X)` が存在して、`ℬ = ⋃ n, ℬₙ n` かつ\nすべての `n : ℕ` に対して `IsClosurePreserving (ℬₙ n)` が成り立つことである。 -/\ndef IsSigmaClosurePreserving {X : Type*} [TopologicalSpace X] (ℬ : Set (Set X)) : Prop :=\n  ∃ ℬₙ : ℕ → Set (Set X), ℬ = (⋃ n, ℬₙ n) ∧ ∀ n : ℕ, IsClosurePreserving (ℬₙ n)\n\n/-- SPEC §2.4: 部分集合族 `ℬ : Set (Set X)` が開基（open base）であるとは、\n(i) すべての `B ∈ ℬ` が開集合であり、かつ\n(ii) 任意の `x : X` と `x ∈ U` を満たす任意の開集合 `U : Set X` に対して、\n`x ∈ B ∧ B ⊆ U` を満たす `B ∈ ℬ` が存在することである。 -/\ndef IsOpenBase {X : Type*} [TopologicalSpace X] (ℬ : Set (Set X)) : Prop :=\n  (∀ B ∈ ℬ, IsOpen B) ∧\n  (∀ x : X, ∀ U : Set X, IsOpen U → x ∈ U → ∃ B ∈ ℬ, x ∈ B ∧ B ⊆ U)\n\n/-- SPEC §2.1, §2.4: 位相空間 `X` が M₁ 空間であるとは、\n`X` が T₃ 空間（T₁ 空間 `T1Space X` かつ正則空間 `RegularSpace X`）であり、\nかつ σ-閉包保存な開基 `ℬ : Set (Set X)` を持つことである。 -/\ndef IsM1 (X : Type*) [TopologicalSpace X] : Prop :=\n  T1Space X ∧ RegularSpace X ∧\n    ∃ ℬ : Set (Set X), IsOpenBase ℬ ∧ IsSigmaClosurePreserving ℬ\n\n/-- SPEC §2.6, §3 A3–A5: 位相空間 `X` が M₃ 空間（層状空間, stratifiable space）であるとは、\n`X` が T₁ 空間（`T1Space X`）であり、かつ各開集合 `U` に開集合列 `S U : ℕ → Set X` を\n対応させる写像 `S : Set X → ℕ → Set X` が存在して、\n(i) 任意の開集合 `U` に対して `U = (⋃ n, S U n)` かつ `U = (⋃ n, closure (S U n))`、および\n(ii) 任意の開集合 `U, V` に対して `U ⊆ V → ∀ n, S U n ⊆ S V n`\nを満たすことである。 -/\ndef IsM3 (X : Type*) [TopologicalSpace X] : Prop :=\n  T1Space X ∧\n    ∃ S : Set X → ℕ → Set X,\n      (∀ U : Set X, IsOpen U → ∀ n : ℕ, IsOpen (S U n)) ∧\n      (∀ U : Set X, IsOpen U → U = (⋃ n, S U n) ∧ U = (⋃ n, closure (S U n))) ∧\n      (∀ U V : Set X, IsOpen U → IsOpen V → U ⊆ V → ∀ n : ℕ, S U n ⊆ S V n)\n\nend Proj",
  "problem_lean": "import Proj.Defs\n\n/-!\n# Problem: 主張（M₃ 空間ならば M₁ 空間であるか）\n\n`SPEC.md` 第1節および第10節（G0 決定：宇宙レベル `X : Type`）に基づく主定理の主張。\n-/\n\nnamespace Proj\n\n/-- SPEC §1, §10 A2: 任意の位相空間 `(X : Type)` に対し、`X` が M₃ 空間（層状空間）\nであるならば、`X` は M₁ 空間である。 -/\ndef MainStatement : Prop :=\n  ∀ (X : Type) [TopologicalSpace X], IsM3 X → IsM1 X\n\nend Proj",
  "defs_test_lean": "import Proj.Problem\nimport Mathlib.Topology.Instances.Discrete\nimport Mathlib.Topology.MetricSpace.HausdorffDistance\nimport Mathlib.Topology.Instances.Real.Lemmas\n\n/-!\n# DefsTest: 定義の健全性テスト・同値性検査・非空虚性\n\n`SPEC.md` §6（健全性チェック）および §2 の各定義の意図通りの振る舞いを検証する。\n-/\n\nnamespace Proj\n\nopen Set\n\n/-! ## 1. 閉包保存族・開基の基本性質と同値性 -/\n\n/-- 有限族は閉包保存である（空族・単元集合族を含む）。 -/\ntheorem isClosurePreserving_of_finite {X : Type*} [TopologicalSpace X]\n    {𝒜 : Set (Set X)} (h𝒜 : 𝒜.Finite) : IsClosurePreserving 𝒜 := by\n  intro 𝒜' h𝒜'\n  exact (h𝒜.subset h𝒜').closure_sUnion\n\nexample {X : Type*} [TopologicalSpace X] : IsClosurePreserving (∅ : Set (Set X)) :=\n  isClosurePreserving_of_finite finite_empty\n\nexample {X : Type*} [TopologicalSpace X] (A : Set X) : IsClosurePreserving ({A} : Set (Set X)) :=\n  isClosurePreserving_of_finite (finite_singleton A)\n\n/-- SPEC §2.4 の `IsOpenBase` は Mathlib の `TopologicalSpace.IsTopologicalBasis` と同値である。 -/\ntheorem isOpenBase_iff_isTopologicalBasis {X : Type*} [TopologicalSpace X] (ℬ : Set (Set X)) :\n    IsOpenBase ℬ ↔ TopologicalSpace.IsTopologicalBasis ℬ := by\n  constructor\n  · rintro ⟨h_open, h_nhds⟩\n    exact TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds h_open\n      fun a u ha hu => h_nhds a u hu ha\n  · intro hB\n    refine ⟨fun B hB' => hB.isOpen hB', fun x U hU hx => ?_⟩\n    exact hB.exists_subset_of_mem_open hx hU\n\n/-- SPEC §2.1 の正則空間の表現（開集合分離形）と Mathlib の `RegularSpace` の同値性。 -/\ntheorem regularSpace_iff_open_separation (X : Type*) [TopologicalSpace X] :\n    RegularSpace X ↔\n      ∀ F : Set X, ∀ x : X, IsClosed F → x ∉ F →\n        ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ x ∈ U ∧ F ⊆ V ∧ Disjoint U V := by\n  constructor\n  · intro hReg F x hF hx\n    have hdisj := hReg.regular hF hx\n    rw [Filter.disjoint_iff] at hdisj\n    rcases hdisj with ⟨V', hV', U', hU', hUV⟩\n    rcases mem_nhdsSet_iff_exists.mp hV' with ⟨V, hVo, hFV, hVV'⟩\n    rcases mem_nhds_iff.mp hU' with ⟨U, hUU', hUo, hxU⟩\n    exact ⟨U, V, hUo, hVo, hxU, hFV, hUV.symm.mono hUU' hVV'⟩\n  · intro h\n    refine ⟨fun {F x} hF hx => ?_⟩\n    rcases h F x hF hx with ⟨U, V, hUo, hVo, hxU, hFV, hUV⟩\n    exact Filter.disjoint_iff.mpr ⟨V, hVo.mem_nhdsSet.mpr hFV, U, hUo.mem_nhds hxU, hUV.symm⟩\n\n/-- SPEC §2.1 の T₃ 空間 (`T1Space ∧ RegularSpace`) と Mathlib の `T3Space` の同値性。 -/\ntheorem t3Space_iff_t1_and_regular (X : Type*) [TopologicalSpace X] :\n    T3Space X ↔ T1Space X ∧ RegularSpace X := by\n  constructor\n  · intro _\n    exact ⟨inferInstance, inferInstance⟩\n  · rintro ⟨_, hReg⟩\n    exact @instT3Space X _ inferInstance hReg\n\n/-! ## 2. 離散空間（空空間・有限 T₁ 空間・無限離散空間）に対する健全性チェック -/\n\n/-- 任意の離散空間は M₃ 空間である。 -/\ntheorem isM3_of_discrete (X : Type*) [TopologicalSpace X] [DiscreteTopology X] : IsM3 X := by\n  refine ⟨inferInstance, fun U _ => U, ?_, ?_, ?_⟩\n  · intro U _ _\n    exact isOpen_discrete U\n  · intro U _\n    refine ⟨(iUnion_const U).symm, ?_⟩\n    simp_rw [(isClosed_discrete U).closure_eq]\n    exact (iUnion_const U).symm\n  · intro U V _ _ hUV _\n    exact hUV\n\n/-- 任意の離散空間は M₁ 空間である。 -/\ntheorem isM1_of_discrete (X : Type*) [TopologicalSpace X] [DiscreteTopology X] : IsM1 X := by\n  refine ⟨inferInstance, inferInstance, range singleton, ?_, ?_⟩\n  · refine ⟨fun B _ => isOpen_discrete B, fun x U _ hx => ?_⟩\n    exact ⟨{x}, mem_range_self x, mem_singleton x, singleton_subset_iff.mpr hx⟩\n  · refine ⟨fun _ => range singleton, (iUnion_const _).symm, fun _ => ?_⟩\n    intro 𝒜' _\n    rw [(isClosed_discrete (⋃₀ 𝒜')).closure_eq]\n    ext x\n    simp only [mem_sUnion, mem_iUnion, exists_prop]\n    constructor\n    · rintro ⟨A, hA, hxA⟩\n      exact ⟨A, hA, subset_closure hxA⟩\n    · rintro ⟨A, hA, hxA⟩\n      rw [(isClosed_discrete A).closure_eq] at hxA\n      exact ⟨A, hA, hxA⟩\n\n-- 空空間 X = ∅\nexample : IsM3 Empty := isM3_of_discrete Empty\nexample : IsM1 Empty := isM1_of_discrete Empty\n\n-- 空空間に対する SPEC §6 の明示的構成（ℬ = ∅, ℬₙ = ∅）\nexample : IsOpenBase (∅ : Set (Set Empty)) ∧ IsSigmaClosurePreserving (∅ : Set (Set Empty)) := by\n  refine ⟨⟨fun _ h => h.elim, fun x => x.elim⟩, fun _ => ∅, (iUnion_const ∅).symm, ?_⟩\n  intro _\n  exact isClosurePreserving_of_finite finite_empty\n\n-- 有限 T₁ 空間（一点空間・二点空間）\nexample : IsM3 Unit := isM3_of_discrete Unit\nexample : IsM1 Unit := isM1_of_discrete Unit\nexample : IsM3 Bool := isM3_of_discrete Bool\nexample : IsM1 Bool := isM1_of_discrete Bool\n\n-- 無限離散空間（ℕ の離散位相）\nexample : IsM3 ℕ := isM3_of_discrete ℕ\nexample : IsM1 ℕ := isM1_of_discrete ℕ\n\n/-! ## 3. 距離空間・ℝ に対する健全性チェック -/\n\nopen scoped Classical in\n/-- 任意の距離空間は M₃ 空間である（SPEC §6 距離空間ケース）。 -/\ntheorem isM3_of_metric (X : Type*) [MetricSpace X] : IsM3 X := by\n  refine ⟨inferInstance,\n    fun U n => if U = univ then univ else {x : X | 1 / ((n : ℝ) + 1) < Metric.infDist x Uᶜ},\n    ?_, ?_, ?_⟩\n  · intro U _ n\n    by_cases hU : U = univ\n    · simp [hU]\n    · simp only [hU, ↓reduceIte]\n      exact isOpen_lt continuous_const (Metric.continuous_infDist_pt Uᶜ)\n  · intro U hU\n    by_cases hUuniv : U = univ\n    · subst hUuniv\n      simp [iUnion_const]\n    · have hne : Uᶜ.Nonempty := by\n        rw [nonempty_compl]\n        exact hUuniv\n      have hsub : ∀ n : ℕ, {x : X | 1 / ((n : ℝ) + 1) < Metric.infDist x Uᶜ} ⊆ U := by\n        intro n x hx\n        by_contra hxU\n        have hmem : x ∈ Uᶜ := hxU\n        have hzero : Metric.infDist x Uᶜ = 0 := Metric.infDist_zero_of_mem hmem\n        change 1 / ((n : ℝ) + 1) < Metric.infDist x Uᶜ at hx\n        rw [hzero] at hx\n        linarith [show (0 : ℝ) < 1 / ((n : ℝ) + 1) by positivity]\n      have hcl_sub : ∀ n : ℕ,\n          closure {x : X | 1 / ((n : ℝ) + 1) < Metric.infDist x Uᶜ} ⊆ U := by\n        intro n x hx\n        have hcl_le :\n            closure {y : X | 1 / ((n : ℝ) + 1) < Metric.infDist y Uᶜ} ⊆\n              {y : X | 1 / ((n : ℝ) + 1) ≤ Metric.infDist y Uᶜ} := by\n          refine closure_minimal (fun y (hy : 1 / ((n : ℝ) + 1) < Metric.infDist y Uᶜ) =>\n            le_of_lt hy) ?_\n          exact isClosed_le continuous_const (Metric.continuous_infDist_pt Uᶜ)\n        have hx' : 1 / ((n : ℝ) + 1) ≤ Metric.infDist x Uᶜ := hcl_le hx\n        by_contra hxU\n        have hzero : Metric.infDist x Uᶜ = 0 := Metric.infDist_zero_of_mem hxU\n        rw [hzero] at hx'\n        linarith [show (0 : ℝ) < 1 / ((n : ℝ) + 1) by positivity]\n      simp only [hUuniv, ↓reduceIte]\n      constructor\n      · refine Subset.antisymm (fun x hxU => ?_) (iUnion_subset hsub)\n        have hpos : 0 < Metric.infDist x Uᶜ :=\n          (hU.isClosed_compl.notMem_iff_infDist_pos hne).mp (notMem_compl_iff.mpr hxU)\n        obtain ⟨n, hn⟩ := exists_nat_one_div_lt hpos\n        exact mem_iUnion.mpr ⟨n, hn⟩\n      · refine Subset.antisymm (fun x hxU => ?_) (iUnion_subset hcl_sub)\n        have hpos : 0 < Metric.infDist x Uᶜ :=\n          (hU.isClosed_compl.notMem_iff_infDist_pos hne).mp (notMem_compl_iff.mpr hxU)\n        obtain ⟨n, hn⟩ := exists_nat_one_div_lt hpos\n        exact mem_iUnion.mpr ⟨n, subset_closure hn⟩\n  · intro U V _ _ hUV n\n    by_cases hV : V = univ\n    · simp [hV]\n    · have hU : U ≠ univ := fun h => hV (univ_subset_iff.mp (h ▸ hUV))\n      simp only [hU, ↓reduceIte, hV]\n      have hVne : Vᶜ.Nonempty := nonempty_compl.mpr hV\n      intro x hx\n      have hle : Metric.infDist x Uᶜ ≤ Metric.infDist x Vᶜ :=\n        Metric.infDist_le_infDist_of_subset (compl_subset_compl.mpr hUV) hVne\n      exact lt_of_lt_of_le (show 1 / ((n : ℝ) + 1) < Metric.infDist x Uᶜ from hx) hle\n\n/-- 第二可算 T₃ 空間（したがって ℝ）は M₁ 空間である。 -/\ntheorem isM1_of_secondCountable_t3 (X : Type*) [TopologicalSpace X]\n    [T1Space X] [RegularSpace X] [SecondCountableTopology X] : IsM1 X := by\n  obtain ⟨b, hb⟩ := TopologicalSpace.exists_seq_basis X\n  refine ⟨inferInstance, inferInstance, range b, (isOpenBase_iff_isTopologicalBasis _).mpr hb, ?_⟩\n  refine ⟨fun n => {b n}, ?_, fun n => isClosurePreserving_of_finite (finite_singleton (b n))⟩\n  ext A\n  simp [mem_range]\n\nexample : IsM3 ℝ := isM3_of_metric ℝ\nexample : IsM1 ℝ := isM1_of_secondCountable_t3 ℝ\n\n/-! ## 4. M₃ 条件からの正則性・T₃ 性の導出（SPEC §6 最終行） -/\n\n/-- SPEC §6: M₃ 空間は自動的に正則空間（したがって T₃ 空間）である。 -/\ntheorem regularSpace_of_isM3 (X : Type*) [TopologicalSpace X] (h : IsM3 X) : RegularSpace X := by\n  obtain ⟨_, S, hopen, hcov, _⟩ := h\n  rw [regularSpace_iff_open_separation]\n  intro F x hF hx\n  have hxF : x ∈ Fᶜ := hx\n  obtain ⟨n, hn⟩ := mem_iUnion.mp ((hcov Fᶜ hF.isOpen_compl).1 ▸ hxF)\n  have hcl_sub : closure (S Fᶜ n) ⊆ Fᶜ :=\n    (subset_iUnion (fun k => closure (S Fᶜ k)) n).trans (hcov Fᶜ hF.isOpen_compl).2.symm.subset\n  refine ⟨S Fᶜ n, (closure (S Fᶜ n))ᶜ, hopen Fᶜ hF.isOpen_compl n, isClosed_closure.isOpen_compl,\n    hn, subset_compl_comm.mp hcl_sub, ?_⟩\n  exact disjoint_compl_right.mono_left subset_closure\n\nexample (X : Type*) [TopologicalSpace X] (h : IsM3 X) : T3Space X := by\n  have : T1Space X := h.1\n  have : RegularSpace X := regularSpace_of_isM3 X h\n  exact inferInstance\n\n/-! ## 5. 非 T₁ 空間（Sierpiński 空間）に対する健全性チェック（SPEC §6） -/\n\n/-- Sierpiński 空間の位相（台集合 `Bool` 上で `∅, {true}, univ` のみを開集合とする）。 -/\n@[instance_reducible]\ndef sierpinskiTop : TopologicalSpace Bool where\n  IsOpen s := s = ∅ ∨ s = {true} ∨ s = univ\n  isOpen_univ := Or.inr (Or.inr rfl)\n  isOpen_inter s t hs ht := by\n    rcases hs with rfl | rfl | rfl <;> rcases ht with rfl | rfl | rfl <;> simp\n  isOpen_sUnion S hS := by\n    by_cases hU : univ ∈ S\n    · exact Or.inr (Or.inr (eq_univ_iff_forall.mpr fun x => mem_sUnion.mpr ⟨univ, hU, mem_univ x⟩))\n    · by_cases hT : ({true} : Set Bool) ∈ S\n      · refine Or.inr (Or.inl (Subset.antisymm ?_ (subset_sUnion_of_mem hT)))\n        intro x hx\n        rcases mem_sUnion.mp hx with ⟨A, hAS, hxA⟩\n        rcases hS A hAS with rfl | rfl | rfl\n        · exact hxA.elim\n        · exact hxA\n        · exact (hU hAS).elim\n      · refine Or.inl (eq_empty_iff_forall_notMem.mpr fun x hx => ?_)\n        rcases mem_sUnion.mp hx with ⟨A, hAS, hxA⟩\n        rcases hS A hAS with rfl | rfl | rfl\n        · exact hxA.elim\n        · exact hT hAS\n        · exact hU hAS\n\n/-- Sierpiński 空間は T₁ 空間ではなく、したがって M₃ 空間でも M₁ 空間でもない。 -/\ntheorem sierpinski_not_t1 : @T1Space Bool sierpinskiTop → False := by\n  intro hT1\n  have hcl : @IsClosed Bool sierpinskiTop {true} := @isClosed_singleton Bool sierpinskiTop hT1 true\n  have hop : @IsOpen Bool sierpinskiTop ({true}ᶜ) := hcl.isOpen_compl\n  have hcompl : ({true}ᶜ : Set Bool) = {false} := by\n    ext b\n    cases b <;> simp\n  rw [hcompl] at hop\n  rcases hop with h1 | h2 | h3\n  · have : (false : Bool) ∈ (∅ : Set Bool) := h1 ▸ mem_singleton false\n    exact this\n  · have : (false : Bool) ∈ ({true} : Set Bool) := h2 ▸ mem_singleton false\n    simp at this\n  · have : (true : Bool) ∈ ({false} : Set Bool) := h3.symm ▸ mem_univ true\n    simp at this\n\nexample : ¬ @IsM3 Bool sierpinskiTop := fun h => sierpinski_not_t1 h.1\nexample : ¬ @IsM1 Bool sierpinskiTop := fun h => sierpinski_not_t1 h.1\n\n/-- Sierpiński 空間では T₁ 条件を外しても層化条件 (i) が成り立たない（SPEC §6）。 -/\nexample : ¬ ∃ S : Set Bool → ℕ → Set Bool,\n    (∀ U : Set Bool, @IsOpen Bool sierpinskiTop U → ∀ n : ℕ, @IsOpen Bool sierpinskiTop (S U n)) ∧\n    (∀ U : Set Bool, @IsOpen Bool sierpinskiTop U →\n      U = (⋃ n, S U n) ∧ U = (⋃ n, @closure Bool sierpinskiTop (S U n))) := by\n  rintro ⟨S, hopen, hcov⟩\n  have hUopen : @IsOpen Bool sierpinskiTop {true} := Or.inr (Or.inl rfl)\n  obtain ⟨hcov1, hcov2⟩ := hcov {true} hUopen\n  have htrue : (true : Bool) ∈ (⋃ n, S {true} n) := hcov1 ▸ mem_singleton true\n  obtain ⟨n, hn⟩ := mem_iUnion.mp htrue\n  have hSn_sub : S {true} n ⊆ {true} :=\n    (subset_iUnion (fun k => S {true} k) n).trans hcov1.symm.subset\n  have hSn_eq : S {true} n = {true} := by\n    rcases hopen {true} hUopen n with h0 | h1 | h2\n    · rw [h0] at hn\n      exact hn.elim\n    · exact h1\n    · have : (false : Bool) ∈ ({true} : Set Bool) := hSn_sub (h2.symm ▸ mem_univ false)\n      simp at this\n  have hcl_sub : @closure Bool sierpinskiTop (S {true} n) ⊆ {true} :=\n    (subset_iUnion (fun k => @closure Bool sierpinskiTop (S {true} k)) n).trans hcov2.symm.subset\n  have hfalse_cl : (false : Bool) ∈ @closure Bool sierpinskiTop {true} := by\n    let : TopologicalSpace Bool := sierpinskiTop\n    rw [mem_closure_iff]\n    intro o ho hfo\n    rcases ho with rfl | rfl | rfl\n    · exact hfo.elim\n    · simp at hfo\n    · exact ⟨true, mem_univ true, mem_singleton true⟩\n  rw [hSn_eq] at hcl_sub\n  have : (false : Bool) ∈ ({true} : Set Bool) := hcl_sub hfalse_cl\n  simp at this\n\n/-! ## 6. 空虚性の否定（仮定を満たす空間の存在） -/\n\n/-- `MainStatement` の仮定（`IsM3 X`）を満たす `(X : Type)` が存在する。 -/\ntheorem nonvacuity_witness : ∃ (X : Type) (_ : TopologicalSpace X), IsM3 X :=\n  ⟨Unit, inferInstance, isM3_of_discrete Unit⟩\n\nexample : ∃ (X : Type) (_ : TopologicalSpace X), IsM3 X ∧ IsM1 X :=\n  ⟨ℝ, inferInstance, isM3_of_metric ℝ, isM1_of_secondCountable_t3 ℝ⟩\n\nend Proj",
  "correspondence": [
    {
      "spec": "SPEC §1, §10 A2: 肯定命題 (P) ∀ (X, τ), IsM3(X, τ) ⇒ IsM1(X, τ)（X : Type）",
      "lean": "Proj.MainStatement",
      "note": "Type 0 上の任意の型 X と位相 [TopologicalSpace X] に対する全称命題として定式化。"
    },
    {
      "spec": "SPEC §2.1: T₁ 空間",
      "lean": "T1Space",
      "note": "Mathlib の T1Space は各単元集合 {x} が閉集合であることとして定義されており、SPEC §2.1 と定義上一致する。"
    },
    {
      "spec": "SPEC §2.1: 正則空間（regular）",
      "lean": "RegularSpace",
      "note": "Mathlib の RegularSpace はフィルター Disjoint (𝓝ˢ s) (𝓝 a) で定義されている。SPEC §2.1 の開集合分離形との同値性を DefsTest.lean の regularSpace_iff_open_separation で証明済み。"
    },
    {
      "spec": "SPEC §2.1: T₃ 空間（T₁ かつ正則）",
      "lean": "T1Space X ∧ RegularSpace X",
      "note": "SPEC §2.1 の文言に直接一致する形を使用。Mathlib の T3Space（T0Space ∧ RegularSpace）との同値性を DefsTest.lean の t3Space_iff_t1_and_regular で証明済み。"
    },
    {
      "spec": "SPEC §2.2: 閉包保存族",
      "lean": "Proj.IsClosurePreserving",
      "note": "任意の部分族 𝒜' ⊆ 𝒜 に対する closure (⋃₀ 𝒜') = ⋃ A ∈ 𝒜', closure A。"
    },
    {
      "spec": "SPEC §2.3, §3 A7: σ-閉包保存族",
      "lean": "Proj.IsSigmaClosurePreserving",
      "note": "ℕ 添字列 ℬₙ : ℕ → Set (Set X) の和集合としての表現（空族を許す）。"
    },
    {
      "spec": "SPEC §2.4: 開基",
      "lean": "Proj.IsOpenBase",
      "note": "SPEC §2.4 (i),(ii) を直接記述。Mathlib の IsTopologicalBasis との同値性を DefsTest.lean の isOpenBase_iff_isTopologicalBasis で証明済み。"
    },
    {
      "spec": "SPEC §2.4: M₁ 空間",
      "lean": "Proj.IsM1",
      "note": "T₁ かつ正則（すなわち T₃）であり、σ-閉包保存な開基を持つこと。"
    },
    {
      "spec": "SPEC §2.6, §3 A3–A5: M₃ 空間（層状空間）",
      "lean": "Proj.IsM3",
      "note": "T1Space X かつ単調増大性を課さない開集合列写像 S : Set X → ℕ → Set X の存在。"
    },
    {
      "spec": "SPEC §2.5: 準基・M₂ 空間",
      "lean": "未定義（除外）",
      "note": "MainStatement の定式化に不要であり、SPEC §10 で M₃ → M₂ の完全形式化も見送られたため、定義を最小限にする方針に従い Defs.lean には含めなかった。"
    }
  ],
  "choices": [
    {
      "point": "T₃ 空間の表現（T1Space X ∧ RegularSpace X vs T3Space X）",
      "chosen": "T1Space X ∧ RegularSpace X",
      "alternatives": "Mathlib の T3Space X（extends T0Space, RegularSpace）を用いる",
      "reason": "SPEC §2.1 は「T₁ 空間かつ正則空間」と定義しており、Mathlib の T3Space は T0Space + RegularSpace で定義されている（数学的には同値）。仕様文言との直接の一致と可読性を優先し T1Space X ∧ RegularSpace X を選び、t3Space_iff_t1_and_regular で同値性を確認した。"
    },
    {
      "point": "開基の表現（IsOpenBase vs TopologicalSpace.IsTopologicalBasis）",
      "chosen": "SPEC §2.4 の2条件を直接記述する Proj.IsOpenBase",
      "alternatives": "Mathlib の TopologicalSpace.IsTopologicalBasis を直接使う",
      "reason": "Mathlib の IsTopologicalBasis は (exists_subset_inter, sUnion_eq, eq_generateFrom) の3公理で定義されており SPEC §2.4 と形が異なる。IsOpenBase を直接定義し、isOpenBase_iff_isTopologicalBasis で Mathlib との橋渡しを行う方が仕様監査が容易。"
    },
    {
      "point": "M₃ 空間の層化写像 S の定義域と値域",
      "chosen": "全域関数 S : Set X → ℕ → Set X に開集合仮定を付す",
      "alternatives": "部分型 {U : Set X // IsOpen U} → ℕ → {V : Set X // IsOpen V}",
      "reason": "部分型を使うと U ⊆ V や ⋃₀ 等で型キャストが煩雑になる。全域関数にしつつ開集合条件・被覆条件・単調性条件のすべてに IsOpen U, IsOpen V 仮定を付すことでジャンク値の影響を完全に排除できる。"
    },
    {
      "point": "定義の宇宙レベル",
      "chosen": "Defs.lean の補助述語は {X : Type*}、MainStatement は (X : Type)",
      "alternatives": "MainStatement も宇宙多相 ∀ {u} (X : Type u) にする",
      "reason": "SPEC §10 A2（G0 決定）により MainStatement は X : Type (Type 0) に固定されたためそれに従い、補助述語のみ柔軟性のため Type* とした。"
    },
    {
      "point": "準基・M₂ 空間の定義の有無",
      "chosen": "Defs.lean に含めない",
      "alternatives": "SPEC §2.5 の IsQuasiBase・IsM2 も Defs.lean に定義する",
      "reason": "「定義は最小限にする：主張に必要な定義だけを Defs.lean に置きます」の指針および SPEC §10（M₃→M₂ 副目標の見送り）に従った。"
    }
  ],
  "pitfalls": [
    {
      "item": "自然数の減算",
      "result": "該当なし（Defs.lean・Problem.lean では不使用；DefsTest.lean の距離関数でも 1 / ((n : ℝ) + 1) を用い減算を回避）"
    },
    {
      "item": "ゼロ除算・Real.log 0・負の数の Real.sqrt",
      "result": "該当なし（Defs.lean・Problem.lean では不使用；DefsTest.lean の 1 / ((n : ℝ) + 1) も分母が正）"
    },
    {
      "item": "Finset.range n",
      "result": "該当なし（不使用）"
    },
    {
      "item": "型強制の位置",
      "result": "該当なし（Defs.lean・Problem.lean では不使用）"
    },
    {
      "item": "量化子の順序・∃ と ∃! の違い",
      "result": "対処済み：IsClosurePreserving, IsSigmaClosurePreserving, IsOpenBase, IsM1, IsM3, MainStatement のすべてで SPEC の量化子順序および通常の存在量化 ∃ を厳密に保持し、⋃ n の結合順位の曖昧さを括弧で排除した"
    },
    {
      "item": "暗黙の型クラス仮定",
      "result": "対処済み：MainStatement は ∀ (X : Type) [TopologicalSpace X], IsM3 X → IsM1 X とし、Nonempty・Fintype・SecondCountableTopology 等の余分な型クラス仮定を一切課していない"
    },
    {
      "item": "Set と Finset の使い分け・無限大の扱い",
      "result": "対処済み：部分集合族を Set (Set X) で表現し、空族・有限族・無限族を統一的に扱った（EReal/ℝ≥0∞ は不使用）"
    },
    {
      "item": "極限や漸近の表現",
      "result": "該当なし（不使用）"
    },
    {
      "item": "全域関数 S のジャンク値（IsM3）",
      "result": "対処済み：IsM3 の開集合性・被覆条件・単調性のすべてに IsOpen U および IsOpen V 仮定を明示し、非開集合上の S の値には依存しないようにした"
    }
  ],
  "nonvacuity": "Proj.nonvacuity_witness",
  "triviality_probe": [
    {
      "tactic": "simp",
      "target": "MainStatement",
      "result": "閉じない"
    },
    {
      "tactic": "decide",
      "target": "MainStatement",
      "result": "閉じない"
    },
    {
      "tactic": "aesop",
      "target": "MainStatement",
      "result": "閉じない"
    },
    {
      "tactic": "trivial",
      "target": "MainStatement",
      "result": "閉じない"
    },
    {
      "tactic": "simp",
      "target": "¬MainStatement",
      "result": "閉じない"
    },
    {
      "tactic": "decide",
      "target": "¬MainStatement",
      "result": "閉じない"
    },
    {
      "tactic": "aesop",
      "target": "¬MainStatement",
      "result": "閉じない"
    },
    {
      "tactic": "trivial",
      "target": "¬MainStatement",
      "result": "閉じない"
    }
  ],
  "compile": "ok",
  "human_attention": [
    "MainStatement は肯定命題 ∀ (X : Type) [TopologicalSpace X], IsM3 X → IsM1 X として定式化されており、その否定 ¬ MainStatement は古典論理のもとで反例の存在 ∃ (X : Type) (_ : TopologicalSpace X), IsM3 X ∧ ¬ IsM1 X と同値となる点を確認してください。",
    "IsM3 の層化写像 S は部分型ではなく全域関数 Set X → ℕ → Set X（開集合仮定付き）で定義しています。非開集合上の値は条件に関与しませんが、SPEC §2.6 の意図と合致しているか確認してください。",
    "IsM1 の T₃ 条件は SPEC §2.1 の文言どおり T1Space X ∧ RegularSpace X と書きました（Mathlib の T3Space との同値性は DefsTest.lean で確認済み）。",
    "lake build 時に Mathlib の module system に由来する `consider adding module to the start of this file` 警告が出ますが、凍結ファイルの定義展開の容易さを優先して `module` 宣言は付けていません。"
  ]
}