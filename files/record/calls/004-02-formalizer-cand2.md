{
  "defs_lean": "import Mathlib.Topology.Separation.Regular\n\n/-!\n# Definitions for the $M_3 \\implies M_1$ problem (SPEC §2)\n\nThis file defines the topological concepts appearing in `Proj.MainStatement`:\nclosure-preserving families, $\\sigma$-closure-preserving families, open bases,\n$M_1$ spaces, and $M_3$ (stratifiable) spaces, following `problem/SPEC.md` §2 and §10.\n-/\n\nnamespace Proj\n\nopen Set\n\nsection Families\n\nvariable {X : Type*} [TopologicalSpace X]\n\n/--\nA family `𝒜 : Set (Set X)` is **closure-preserving** if for every subfamily `𝒜' ⊆ 𝒜`,\nthe closure of the union equals the union of the closures:\n`closure (⋃₀ 𝒜') = ⋃ A ∈ 𝒜', closure A`.\nCorresponds to SPEC §2.2.\n-/\ndef IsClosurePreserving (𝒜 : Set (Set X)) : Prop :=\n  ∀ 𝒜' ⊆ 𝒜, closure (⋃₀ 𝒜') = ⋃ A ∈ 𝒜', closure A\n\n/--\nA family `ℬ : Set (Set X)` is **$\\sigma$-closure-preserving** if there exists a sequence\n`ℬ_seq : ℕ → Set (Set X)` of closure-preserving families (empty families allowed) such that\n`ℬ = ⋃ n, ℬ_seq n`.\nCorresponds to SPEC §2.3 (and G0 choice A7).\n-/\ndef IsSigmaClosurePreserving (ℬ : Set (Set X)) : Prop :=\n  ∃ ℬ_seq : ℕ → Set (Set X), ℬ = ⋃ n, ℬ_seq n ∧ ∀ n, IsClosurePreserving (ℬ_seq n)\n\n/--\nA family `ℬ : Set (Set X)` is an **open base** of `X` if every `B ∈ ℬ` is open and for every\n`x : X` and open set `U` with `x ∈ U`, there exists `B ∈ ℬ` with `x ∈ B` and `B ⊆ U`.\nCorresponds to SPEC §2.4 (open base).\n-/\ndef IsOpenBase (ℬ : Set (Set X)) : Prop :=\n  (∀ B ∈ ℬ, IsOpen B) ∧\n  (∀ x : X, ∀ U : Set X, IsOpen U → x ∈ U → ∃ B ∈ ℬ, x ∈ B ∧ B ⊆ U)\n\nend Families\n\nsection Spaces\n\n/--\nA topological space `X` is an **$M_1$ space** if it is $T_3$ (i.e., $T_1$ and regular) and\nadmits a $\\sigma$-closure-preserving open base.\nCorresponds to SPEC §2.1 ($T_1$, regular, $T_3$) and §2.4 ($M_1$).\n-/\ndef IsM1 (X : Type*) [TopologicalSpace X] : Prop :=\n  T1Space X ∧ RegularSpace X ∧\n    ∃ ℬ : Set (Set X), IsOpenBase ℬ ∧ IsSigmaClosurePreserving ℬ\n\n/--\nA topological space `X` is an **$M_3$ space** (stratifiable space) if it is $T_1$ and there exists\na map `S : Set X → ℕ → Set X` assigning to each open set `U` a sequence of open sets `S U n`\nsuch that:\n1. for every open set `U`, `U = ⋃ n, S U n` and `U = ⋃ n, closure (S U n)`;\n2. for all open sets `U, V` with `U ⊆ V`, `S U n ⊆ S V n` for all `n : ℕ`.\nCorresponds to SPEC §2.6 ($M_3$) and G0 choices A3, A4, A5.\n-/\ndef IsM3 (X : Type*) [TopologicalSpace X] : Prop :=\n  T1Space X ∧\n    ∃ S : Set X → ℕ → Set X,\n      (∀ U, IsOpen U → ∀ n, IsOpen (S U n)) ∧\n      (∀ U, IsOpen U → U = ⋃ n, S U n) ∧\n      (∀ U, IsOpen U → U = ⋃ n, closure (S U n)) ∧\n      (∀ U V, IsOpen U → IsOpen V → U ⊆ V → ∀ n, S U n ⊆ S V n)\n\nend Spaces\n\nend Proj",
  "problem_lean": "import Proj.Defs\n\n/-!\n# Main Statement (SPEC §1 and §10)\n\nThis file states the affirmative proposition $(P)$: every $M_3$ (stratifiable) space\nis an $M_1$ space, quantified over topological spaces on `X : Type` (Type 0, per G0 A2).\n-/\n\nnamespace Proj\n\n/--\n**Affirmative proposition $(P)$**: Every $M_3$ (stratifiable) topological space `X : Type`\nis an $M_1$ space.\nCorresponds to SPEC §1 (affirmative proposition $(P)$) and §10 (G0 decision A2).\n-/\ndef MainStatement : Prop :=\n  ∀ (X : Type) [TopologicalSpace X], IsM3 X → IsM1 X\n\nend Proj",
  "defs_test_lean": "import Proj.Defs\nimport Proj.Problem\nimport Mathlib.Topology.MetricSpace.HausdorffDistance\nimport Mathlib.Topology.MetricSpace.PiNat\n\n/-!\n# Sanity checks and definition tests for `Proj.Defs` and `Proj.Problem`\n\nThis file checks:\n1. Equivalence of the definitions in `Proj.Defs` with Mathlib concepts and\n   alternative formulations (no junk-value dependence, quantifier checks).\n2. All sanity-check cases from `problem/SPEC.md` §6:\n   - Empty space (`Empty`)\n   - Finite $T_1$ spaces (`Unit`, `Bool`, and general `[Finite X] [T1Space X]`)\n   - Discrete spaces (including infinite `ℕ`)\n   - Metric spaces (general `[MetricSpace X] → IsM3 X`, second-countable regular $T_1$ → `IsM1 X`,\n     including `ℝ` and Cantor space `ℕ → Bool`)\n   - Non-$T_1$ space (Sierpiński space on `Bool`: neither $T_1$ nor stratifiable)\n   - $M_3 \\implies T_3$ (`T1Space X ∧ RegularSpace X`)\n3. Non-vacuity of `Proj.MainStatement` and equivalence of `¬ Proj.MainStatement` with the\n   existential negation statement in SPEC §1 / §10.\n-/\n\nnamespace Proj.Tests\n\nopen Set Filter Topology TopologicalSpace\n\n/-! ## 1. Equivalence checks with Mathlib and alternative formulations -/\n\nsection Equivalences\n\nexample (X : Type*) [TopologicalSpace X] :\n    (T1Space X ∧ RegularSpace X) ↔ T3Space X := by\n  constructor\n  · rintro ⟨_, _⟩\n    exact instT3Space\n  · intro _\n    exact ⟨inferInstance, inferInstance⟩\n\nexample (X : Type*) [TopologicalSpace X] :\n    RegularSpace X ↔\n      ∀ F : Set X, ∀ x : X, IsClosed F → x ∉ F →\n        ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ x ∈ U ∧ F ⊆ V ∧ Disjoint U V := by\n  constructor\n  · intro _ F x hF hx\n    have hdisj : Disjoint (𝓝ˢ F) (𝓝 x) := RegularSpace.regular hF hx\n    rcases ((hasBasis_nhdsSet F).disjoint_iff (nhds_basis_opens x)).mp hdisj with\n      ⟨V, ⟨hVo, hFV⟩, U, ⟨hxU, hUo⟩, hUV⟩\n    exact ⟨U, V, hUo, hVo, hxU, hFV, hUV.symm⟩\n  · intro h\n    refine ⟨fun {F x} hF hx => ?_⟩\n    rcases h F x hF hx with ⟨U, V, hUo, hVo, hxU, hFV, hUV⟩\n    exact ((hasBasis_nhdsSet F).disjoint_iff (nhds_basis_opens x)).mpr\n      ⟨V, ⟨hVo, hFV⟩, U, ⟨hxU, hUo⟩, hUV.symm⟩\n\nexample (X : Type*) [TopologicalSpace X] (ℬ : Set (Set X)) :\n    IsOpenBase ℬ ↔ IsTopologicalBasis ℬ := by\n  constructor\n  · rintro ⟨hopen, hnhds⟩\n    exact isTopologicalBasis_of_isOpen_of_nhds hopen fun a u ha hu => hnhds a u hu ha\n  · intro hB\n    refine ⟨fun B hBmem => hB.isOpen hBmem, fun x U hU hx => ?_⟩\n    rcases hB.exists_subset_of_mem_open hx hU with ⟨B, hBmem, hxB, hBU⟩\n    exact ⟨B, hBmem, hxB, hBU⟩\n\nexample (X : Type*) [TopologicalSpace X] (𝒜 : Set (Set X)) :\n    IsClosurePreserving 𝒜 ↔\n      ∀ 𝒜' ⊆ 𝒜, closure (⋃₀ 𝒜') ⊆ ⋃ A ∈ 𝒜', closure A := by\n  refine ⟨fun h 𝒜' h𝒜' => (h 𝒜' h𝒜').subset, fun h 𝒜' h𝒜' => ?_⟩\n  refine subset_antisymm (h 𝒜' h𝒜') ?_\n  exact iUnion₂_subset fun A hA => closure_mono (subset_sUnion_of_mem hA)\n\n/-- `IsM3` depends only on the values of `S` on open sets (no junk-value leakage). -/\nexample (X : Type*) [TopologicalSpace X] :\n    IsM3 X ↔\n      T1Space X ∧\n        ∃ S : {U : Set X // IsOpen U} → ℕ → {V : Set X // IsOpen V},\n          (∀ U : {U : Set X // IsOpen U}, (U : Set X) = ⋃ n, (S U n : Set X)) ∧\n          (∀ U : {U : Set X // IsOpen U}, (U : Set X) = ⋃ n, closure (S U n : Set X)) ∧\n          (∀ U V : {U : Set X // IsOpen U}, (U : Set X) ⊆ (V : Set X) →\n            ∀ n, (S U n : Set X) ⊆ (S V n : Set X)) := by\n  classical\n  constructor\n  · rintro ⟨hT1, S, hopen, hunion, hclos, hmono⟩\n    refine ⟨hT1, fun U n => ⟨S U.val n, hopen U.val U.property n⟩, ?_, ?_, ?_⟩\n    · intro U; exact hunion U.val U.property\n    · intro U; exact hclos U.val U.property\n    · intro U V hUV n; exact hmono U.val V.val U.property V.property hUV n\n  · rintro ⟨hT1, S, hunion, hclos, hmono⟩\n    refine ⟨hT1, fun U n => if hU : IsOpen U then (S ⟨U, hU⟩ n : Set X) else ∅, ?_, ?_, ?_, ?_⟩\n    · intro U hU n\n      simp only [hU, ↓reduceDIte]\n      exact (S ⟨U, hU⟩ n).property\n    · intro U hU\n      simp only [hU, ↓reduceDIte]\n      exact hunion ⟨U, hU⟩\n    · intro U hU\n      simp only [hU, ↓reduceDIte]\n      exact hclos ⟨U, hU⟩\n    · intro U V hU hV hUV n\n      simp only [hU, hV, ↓reduceDIte]\n      exact hmono ⟨U, hU⟩ ⟨V, hV⟩ hUV n\n\n/-- Equivalence of `¬ MainStatement` with the explicit existential counterexample statement. -/\nexample :\n    (¬ MainStatement) ↔\n      ∃ (X : Type) (_ : TopologicalSpace X), IsM3 X ∧ ¬ IsM1 X := by\n  simp [MainStatement]\n\nend Equivalences\n\n/-! ## 2. SPEC §6 Sanity Checks -/\n\nsection SanityChecks\n\n/-- Any discrete space is both $M_3$ and $M_1$. -/\ntheorem discrete_isM3_and_isM1 (X : Type*) [TopologicalSpace X] [DiscreteTopology X] :\n    IsM3 X ∧ IsM1 X := by\n  have hT1 : T1Space X := ⟨fun x => isClosed_discrete {x}⟩\n  have hReg : RegularSpace X :=\n    ⟨fun {F x} _ hx => by\n      refine ((hasBasis_nhdsSet F).disjoint_iff (nhds_basis_opens x)).mpr ?_\n      refine ⟨F, ⟨isOpen_discrete F, Subset.rfl⟩, {x}, ⟨mem_singleton x, isOpen_discrete {x}⟩, ?_⟩\n      exact disjoint_singleton_right.mpr hx⟩\n  refine ⟨⟨hT1, fun U _ => U, ?_, ?_, ?_, ?_⟩, ⟨hT1, hReg, ?_⟩⟩\n  · intro U _ _; exact isOpen_discrete U\n  · intro U _; exact (iUnion_const U).symm\n  · intro U _\n    simp only [(isClosed_discrete U).closure_eq]\n    exact (iUnion_const U).symm\n  · intro U V _ _ hUV _; exact hUV\n  · refine ⟨Set.range (fun x : X => ({x} : Set X)), ?_, ?_⟩\n    · refine ⟨?_, ?_⟩\n      · rintro _ ⟨x, rfl⟩; exact isOpen_discrete {x}\n      · intro x U _ hx; exact ⟨{x}, ⟨x, rfl⟩, mem_singleton x, singleton_subset_iff.mpr hx⟩\n    · refine ⟨fun _ => Set.range (fun x : X => ({x} : Set X)), ?_, ?_⟩\n      · exact (iUnion_const _).symm\n      · intro _ 𝒜' _\n        rw [(isClosed_discrete (⋃₀ 𝒜')).closure_eq]\n        ext y\n        simp only [mem_sUnion, mem_iUnion, exists_prop]\n        constructor\n        · rintro ⟨A, hA, hy⟩\n          exact ⟨A, hA, subset_closure hy⟩\n        · rintro ⟨A, hA, hy⟩\n          rw [(isClosed_discrete A).closure_eq] at hy\n          exact ⟨A, hA, hy⟩\n\n/-- Empty space $X = \\emptyset$ is $M_3$ and $M_1$. -/\nexample : IsM3 Empty ∧ IsM1 Empty :=\n  discrete_isM3_and_isM1 Empty\n\n/-- One-point space `Unit` is $M_3$ and $M_1$. -/\nexample : IsM3 Unit ∧ IsM1 Unit :=\n  discrete_isM3_and_isM1 Unit\n\n/-- Any finite $T_1$ space is $M_3$ and $M_1$. -/\nexample (X : Type*) [TopologicalSpace X] [Finite X] [T1Space X] : IsM3 X ∧ IsM1 X := by\n  have : DiscreteTopology X := inferInstance\n  exact discrete_isM3_and_isM1 X\n\n/-- Concrete finite $T_1$ space `Bool` is $M_3$ and $M_1$. -/\nexample : IsM3 Bool ∧ IsM1 Bool :=\n  discrete_isM3_and_isM1 Bool\n\n/-- Infinite discrete space `ℕ` is $M_3$ and $M_1$. -/\nexample : @IsM3 ℕ ⊥ ∧ @IsM1 ℕ ⊥ := by\n  let _ : TopologicalSpace ℕ := ⊥\n  have : @DiscreteTopology ℕ ⊥ := ⟨rfl⟩\n  exact discrete_isM3_and_isM1 ℕ\n\n/-- Any metric space is $M_3$ via $U_n = \\{x \\mid \\operatorname{infDist}(x, U^c) > 1/(n+1)\\}$\nfor $U \\neq X$ and $U_n = X$ for $U = X$. -/\ntheorem metric_isM3 (X : Type*) [MetricSpace X] : IsM3 X := by\n  classical\n  refine ⟨inferInstance,\n    fun U n => if U = univ then univ else {x : X | (1 : ℝ) / ((n : ℝ) + 1) < Metric.infDist x Uᶜ},\n    ?_, ?_, ?_, ?_⟩\n  · intro U _ n\n    by_cases hU : U = univ\n    · simp [hU]\n    · simp only [hU, ↓reduceIte]\n      exact isOpen_lt continuous_const (Metric.continuous_infDist_pt Uᶜ)\n  · intro U hU\n    by_cases hUuniv : U = univ\n    · subst hUuniv\n      simp only [↓reduceIte]\n      exact (iUnion_const (ι := ℕ) univ).symm\n    · ext x\n      simp only [hUuniv, ↓reduceIte, mem_iUnion, mem_ofPred_eq]\n      constructor\n      · intro hx\n        have hne : Uᶜ.Nonempty := nonempty_compl.mpr hUuniv\n        have hpos : 0 < Metric.infDist x Uᶜ :=\n          (hU.isClosed_compl.notMem_iff_infDist_pos hne).mp (notMem_compl_iff.mpr hx)\n        rcases exists_nat_one_div_lt hpos with ⟨n, hn⟩\n        exact ⟨n, hn⟩\n      · rintro ⟨n, hn⟩\n        have hne : Uᶜ.Nonempty := nonempty_compl.mpr hUuniv\n        have hpos : 0 < Metric.infDist x Uᶜ :=\n          lt_trans (by positivity) hn\n        exact notMem_compl_iff.mp ((hU.isClosed_compl.notMem_iff_infDist_pos hne).mpr hpos)\n  · intro U hU\n    by_cases hUuniv : U = univ\n    · subst hUuniv\n      simp only [↓reduceIte, closure_univ]\n      exact (iUnion_const (ι := ℕ) univ).symm\n    · refine subset_antisymm ?_ ?_\n      · intro x hx\n        have hne : Uᶜ.Nonempty := nonempty_compl.mpr hUuniv\n        have hpos : 0 < Metric.infDist x Uᶜ :=\n          (hU.isClosed_compl.notMem_iff_infDist_pos hne).mp (notMem_compl_iff.mpr hx)\n        rcases exists_nat_one_div_lt hpos with ⟨n, hn⟩\n        refine mem_iUnion.mpr ⟨n, subset_closure ?_⟩\n        simp only [hUuniv, ↓reduceIte, mem_ofPred_eq]\n        exact hn\n      · refine iUnion_subset fun n => ?_\n        simp only [hUuniv, ↓reduceIte]\n        have hclosed : IsClosed {x : X | (1 : ℝ) / ((n : ℝ) + 1) ≤ Metric.infDist x Uᶜ} :=\n          isClosed_le continuous_const (Metric.continuous_infDist_pt Uᶜ)\n        have hsub : {x : X | (1 : ℝ) / ((n : ℝ) + 1) < Metric.infDist x Uᶜ} ⊆\n            {x : X | (1 : ℝ) / ((n : ℝ) + 1) ≤ Metric.infDist x Uᶜ} :=\n          fun _ hx => mem_ofPred_eq.mpr (le_of_lt (mem_ofPred_eq.mp hx))\n        refine (closure_minimal hsub hclosed).trans ?_\n        intro x hx\n        have hne : Uᶜ.Nonempty := nonempty_compl.mpr hUuniv\n        have hpos : 0 < Metric.infDist x Uᶜ :=\n          lt_of_lt_of_le (by positivity) hx\n        exact notMem_compl_iff.mp ((hU.isClosed_compl.notMem_iff_infDist_pos hne).mpr hpos)\n  · intro U V _ _ hUV n\n    by_cases hV : V = univ\n    · simp [hV]\n    · have hU : U ≠ univ := fun h => hV (eq_univ_of_univ_subset (h ▸ hUV))\n      simp only [hU, hV, ↓reduceIte]\n      intro x hx\n      have hsub : Vᶜ ⊆ Uᶜ := compl_subset_compl.mpr hUV\n      have hne : Vᶜ.Nonempty := nonempty_compl.mpr hV\n      exact lt_of_lt_of_le (mem_ofPred_eq.mp hx) (Metric.infDist_le_infDist_of_subset hsub hne)\n\n/-- Any second-countable $T_3$ space is $M_1$. -/\ntheorem secondCountable_isM1 (X : Type*) [TopologicalSpace X]\n    [T1Space X] [RegularSpace X] [SecondCountableTopology X] : IsM1 X := by\n  classical\n  refine ⟨inferInstance, inferInstance, ?_⟩\n  let B : Set (Set X) := countableBasis X\n  have hB_basis : IsTopologicalBasis B := isBasis_countableBasis X\n  have hB_count : B.Countable := countable_countableBasis X\n  refine ⟨B, ⟨fun b hb => hB_basis.isOpen hb, fun x U hU hx => ?_⟩, ?_⟩\n  · rcases hB_basis.exists_subset_of_mem_open hx hU with ⟨b, hb, hxb, hbU⟩\n    exact ⟨b, hb, hxb, hbU⟩\n  · by_cases hBempty : B = ∅\n    · refine ⟨fun _ => ∅, by simp [hBempty], fun _ 𝒜' h𝒜' => ?_⟩\n      rw [subset_empty_iff.mp h𝒜']\n      simp\n    · obtain ⟨f, hf⟩ := hB_count.exists_eq_range (ne_empty_iff_nonempty.mp hBempty)\n      refine ⟨fun n => {f n}, ?_, ?_⟩\n      · rw [hf]\n        ext b\n        simp\n      · intro n 𝒜' h𝒜'\n        rcases subset_singleton_iff_eq.mp h𝒜' with rfl | rfl\n        · simp\n        · simp\n\n/-- `ℝ` is $M_3$ and $M_1$. -/\nexample : IsM3 ℝ ∧ IsM1 ℝ :=\n  ⟨metric_isM3 ℝ, secondCountable_isM1 ℝ⟩\n\n/-- Cantor space `ℕ → Bool` is $M_3$ and $M_1$. -/\nexample : IsM3 (ℕ → Bool) ∧ IsM1 (ℕ → Bool) := by\n  refine ⟨?_, secondCountable_isM1 (ℕ → Bool)⟩\n  let _ : MetricSpace (ℕ → Bool) := PiNat.metricSpaceOfDiscreteUniformity fun _ => rfl\n  exact metric_isM3 (ℕ → Bool)\n\n/-- Sierpiński space on `Bool` with open sets `∅`, `{true}`, `univ`. -/\n@[instance_reducible]\ndef sierpinskiTop : TopologicalSpace Bool where\n  IsOpen s := s = ∅ ∨ s = {true} ∨ s = univ\n  isOpen_univ := Or.inr (Or.inr rfl)\n  isOpen_inter s t hs ht := by\n    rcases hs with rfl | rfl | rfl <;> rcases ht with rfl | rfl | rfl <;> simp\n  isOpen_sUnion S hS := by\n    by_cases hU : univ ∈ S\n    · right; right\n      exact subset_antisymm (subset_univ _) (subset_sUnion_of_mem hU)\n    · by_cases hT : ({true} : Set Bool) ∈ S\n      · right; left\n        refine subset_antisymm ?_ (subset_sUnion_of_mem hT)\n        intro b hb\n        rcases hb with ⟨s, hs, hbs⟩\n        rcases hS s hs with rfl | rfl | rfl\n        · exact hbs.elim\n        · exact hbs\n        · exact (hU hs).elim\n      · left\n        rw [sUnion_eq_empty]\n        intro s hs\n        rcases hS s hs with rfl | rfl | rfl\n        · rfl\n        · exact (hT hs).elim\n        · exact (hU hs).elim\n\n/-- Sierpiński space is not $T_1$, hence neither $M_3$ nor $M_1$. -/\nexample :\n    ¬ @IsM3 Bool sierpinskiTop ∧ ¬ @IsM1 Bool sierpinskiTop := by\n  have hnotT1 : ¬ @T1Space Bool sierpinskiTop := by\n    intro h\n    have hopen : @IsOpen Bool sierpinskiTop ({true}ᶜ) :=\n      (@isClosed_singleton Bool sierpinskiTop h true).isOpen_compl\n    change ({true}ᶜ : Set Bool) = ∅ ∨ ({true}ᶜ : Set Bool) = {true} ∨\n      ({true}ᶜ : Set Bool) = univ at hopen\n    rcases hopen with h1 | h1 | h1\n    · have : false ∈ ({true}ᶜ : Set Bool) := by simp\n      rw [h1] at this; exact this\n    · have : false ∈ ({true}ᶜ : Set Bool) := by simp\n      rw [h1] at this; simp at this\n    · have : true ∈ ({true}ᶜ : Set Bool) := h1.symm ▸ mem_univ true\n      simp at this\n  exact ⟨fun h => hnotT1 h.1, fun h => hnotT1 h.1⟩\n\n/-- Even without $T_1$, Sierpiński space admits no stratification map `S`. -/\nexample :\n    ¬ ∃ S : Set Bool → ℕ → Set Bool,\n      (∀ U, @IsOpen Bool sierpinskiTop U → ∀ n, @IsOpen Bool sierpinskiTop (S U n)) ∧\n      (∀ U, @IsOpen Bool sierpinskiTop U → U = ⋃ n, S U n) ∧\n      (∀ U, @IsOpen Bool sierpinskiTop U → U = ⋃ n, @closure Bool sierpinskiTop (S U n)) := by\n  let _ := sierpinskiTop\n  rintro ⟨S, _, hunion, hclos⟩\n  have hU : IsOpen ({true} : Set Bool) := Or.inr (Or.inl rfl)\n  have htrue : true ∈ ⋃ n, S {true} n := by\n    rw [← hunion {true} hU]\n    exact mem_singleton true\n  rcases mem_iUnion.mp htrue with ⟨n, hn⟩\n  have hsub : S {true} n ⊆ {true} := by\n    have heq := hunion {true} hU\n    intro x hx\n    rw [heq]\n    exact mem_iUnion.mpr ⟨n, hx⟩\n  have hSn_eq : S {true} n = {true} := by\n    ext b\n    cases b\n    · constructor\n      · intro hb\n        have := hsub hb\n        simp at this\n      · intro hb\n        simp at hb\n    · exact ⟨fun _ => mem_singleton true, fun _ => hn⟩\n  have hcl_univ : closure ({true} : Set Bool) = univ := by\n    refine eq_univ_iff_forall.mpr fun x => mem_closure_iff.mpr fun U hUo hxU => ?_\n    rcases hUo with rfl | rfl | rfl\n    · exact hxU.elim\n    · exact ⟨true, rfl, rfl⟩\n    · exact ⟨true, mem_univ true, rfl⟩\n  have hfalse : false ∈ ({true} : Set Bool) := by\n    rw [hclos {true} hU]\n    refine mem_iUnion.mpr ⟨n, ?_⟩\n    rw [hSn_eq, hcl_univ]\n    exact mem_univ false\n  simp at hfalse\n\n/-- Every $M_3$ space is $T_3$ ($T_1$ and regular). -/\nexample (X : Type*) [TopologicalSpace X] (h : IsM3 X) : T1Space X ∧ RegularSpace X := by\n  rcases h with ⟨hT1, S, hopen, hunion, hclos, _⟩\n  refine ⟨hT1, ⟨fun {F x} hF hx => ?_⟩⟩\n  have hxF : x ∈ Fᶜ := hx\n  have hFc : IsOpen Fᶜ := hF.isOpen_compl\n  have hxU : x ∈ ⋃ n, S Fᶜ n := by\n    rw [← hunion Fᶜ hFc]\n    exact hxF\n  rcases mem_iUnion.mp hxU with ⟨n, hxn⟩\n  have hcl_sub : closure (S Fᶜ n) ⊆ Fᶜ := by\n    calc\n      closure (S Fᶜ n) ⊆ ⋃ m, closure (S Fᶜ m) := subset_iUnion (fun m => closure (S Fᶜ m)) n\n      _ = Fᶜ := (hclos Fᶜ hFc).symm\n  refine ((hasBasis_nhdsSet F).disjoint_iff (nhds_basis_opens x)).mpr ?_\n  refine ⟨(closure (S Fᶜ n))ᶜ, ⟨isClosed_closure.isOpen_compl, subset_compl_comm.mp hcl_sub⟩,\n    S Fᶜ n, ⟨hxn, hopen Fᶜ hFc n⟩, ?_⟩\n  exact disjoint_compl_left.mono_right subset_closure\n\nend SanityChecks\n\n/-! ## 3. Non-vacuity of `MainStatement` -/\n\nsection NonVacuity\n\n/-- Witness that the hypotheses of `MainStatement` are satisfiable (empty space). -/\ntheorem nonvacuity_empty : ∃ (X : Type) (_ : TopologicalSpace X), IsM3 X :=\n  ⟨Empty, inferInstance, discrete_isM3_and_isM1 Empty |>.1⟩\n\n/-- Witness that the hypotheses of `MainStatement` are satisfiable (`ℝ`). -/\ntheorem nonvacuity_real : ∃ (X : Type) (_ : TopologicalSpace X), IsM3 X :=\n  ⟨ℝ, inferInstance, metric_isM3 ℝ⟩\n\nend NonVacuity\n\nend Proj.Tests",
  "correspondence": [
    {
      "spec": "SPEC §1 肯定命題 (P) / §10 G0 A2",
      "lean": "Proj.MainStatement",
      "note": "∀ (X : Type) [TopologicalSpace X], IsM3 X → IsM1 X（X : Type は Type 0 固定）"
    },
    {
      "spec": "SPEC §1 否定命題 (¬P)",
      "lean": "¬ Proj.MainStatement",
      "note": "DefsTest.lean にて ∃ (X : Type) (_ : TopologicalSpace X), IsM3 X ∧ ¬ IsM1 X との同値性を確認済み"
    },
    {
      "spec": "SPEC §2.1 T1 空間",
      "lean": "T1Space X (Mathlib)",
      "note": "Mathlib の T1Space は ∀ x, IsClosed ({x} : Set X) であり SPEC と完全一致"
    },
    {
      "spec": "SPEC §2.1 正則空間 (regular)",
      "lean": "RegularSpace X (Mathlib)",
      "note": "Mathlib の RegularSpace (Disjoint (𝓝ˢ s) (𝓝 a)) と SPEC の閉集合・点開分離定義の同値性を DefsTest.lean で確認済み"
    },
    {
      "spec": "SPEC §2.1 T3 空間",
      "lean": "T1Space X ∧ RegularSpace X",
      "note": "SPEC の「T1 空間かつ正則空間」を直接記述。Mathlib の T3Space X との同値性を DefsTest.lean で確認済み"
    },
    {
      "spec": "SPEC §2.2 閉包保存族",
      "lean": "Proj.IsClosurePreserving",
      "note": "∀ 𝒜' ⊆ 𝒜, closure (⋃₀ 𝒜') = ⋃ A ∈ 𝒜', closure A"
    },
    {
      "spec": "SPEC §2.3 σ-閉包保存族 / §3 A7",
      "lean": "Proj.IsSigmaClosurePreserving",
      "note": "∃ ℬ_seq : ℕ → Set (Set X), ℬ = ⋃ n, ℬ_seq n ∧ ∀ n, IsClosurePreserving (ℬ_seq n)（空族を許す）"
    },
    {
      "spec": "SPEC §2.4 開基 (open base)",
      "lean": "Proj.IsOpenBase",
      "note": "SPEC の2条件を直接記述。Mathlib の TopologicalSpace.IsTopologicalBasis との同値性を DefsTest.lean で確認済み"
    },
    {
      "spec": "SPEC §2.4 M1 空間",
      "lean": "Proj.IsM1",
      "note": "T1Space X ∧ RegularSpace X ∧ ∃ ℬ, IsOpenBase ℬ ∧ IsSigmaClosurePreserving ℬ"
    },
    {
      "spec": "SPEC §2.6 M3 空間（層状空間）/ §3 A3, A4, A5",
      "lean": "Proj.IsM3",
      "note": "T1Space X と開集合列割当 S : Set X → ℕ → Set X の存在（IsOpen 前提付き、単調増大性なし）。部分型写像との同値性を DefsTest.lean で確認済み"
    }
  ],
  "choices": [
    {
      "point": "IsM3 の層化写像 S の型",
      "chosen": "全域写像 S : Set X → ℕ → Set X とし、各条件に IsOpen U（および IsOpen V）の仮定を明示",
      "alternatives": "部分型上の写像 {U : Set X // IsOpen U} → ℕ → {V : Set X // IsOpen V}",
      "reason": "部分型キャストを避けて集合の包含・和を取り扱いやすくするため。非開集合上のジャンク値に依存しない同値性を DefsTest.lean で証明済み"
    },
    {
      "point": "T3 空間の表現",
      "chosen": "T1Space X ∧ RegularSpace X を IsM1 内で直接記述",
      "alternatives": "Mathlib の T3Space X（extends T0Space, RegularSpace）を使用、または IsT3 を別途定義",
      "reason": "SPEC §2.1 の文言「T1 空間かつ正則空間」に文字通り一致させ、T0+Regular→T1 の自明でない推論を経由しないようにするため（T3Space X との同値性も DefsTest.lean で確認済み）"
    },
    {
      "point": "開基の定義",
      "chosen": "SPEC §2.4 に忠実な Proj.IsOpenBase を定義",
      "alternatives": "Mathlib の TopologicalSpace.IsTopologicalBasis を直接使用",
      "reason": "IsTopologicalBasis は generateFrom による位相の一致を公理に含むため、SPEC の直接表現と比べ仕様確認の負荷が下がる。IsTopologicalBasis との同値性は DefsTest.lean で確認済み"
    },
    {
      "point": "M2 空間・準基の定義を Defs.lean に含めるか",
      "chosen": "含めない（MainStatement に必要な定義のみを Defs.lean に配置）",
      "alternatives": "SPEC §2.5 の IsQuasiBase, IsM2 も Defs.lean に含める",
      "reason": "「定義は最小限にする：主張に必要な定義だけを Defs.lean に置く」原則および G0 の M3→M2 見送り判断に沿うため（探索時に必要になれば Lemmas/ 側で定義可能）"
    },
    {
      "point": "Defs.lean における宇宙レベル",
      "chosen": "Defs.lean の各定義は宇宙多相 {X : Type*}、Problem.lean の MainStatement は G0 A2 に従い (X : Type) に固定",
      "alternatives": "Defs.lean もすべて (X : Type) に固定",
      "reason": "Defs.lean の汎用性を保ちつつ、凍結対象の MainStatement で A2 の決定を厳密に反映するため"
    }
  ],
  "pitfalls": [
    {
      "item": "自然数の減算",
      "result": "該当なし（Defs.lean / Problem.lean に自然数減算は出現しない）"
    },
    {
      "item": "ゼロ除算・Real.log 0・負数の Real.sqrt",
      "result": "該当なし（実数演算・除算・log・sqrt は出現しない）"
    },
    {
      "item": "Finset.range n",
      "result": "該当なし（ℕ 全体の iUnion ⋃ n のみを使用）"
    },
    {
      "item": "型強制の位置",
      "result": "該当なし（数値型強制は出現しない）"
    },
    {
      "item": "量化子の順序と ∃ / ∃!",
      "result": "対処済み：IsOpenBase、IsM1、IsM3、IsClosurePreserving、IsSigmaClosurePreserving の全称・存在量化子の順序を SPEC §2 と照合し、すべて ∃ であることを確認した"
    },
    {
      "item": "暗黙の型クラス仮定による弱化",
      "result": "対処済み：MainStatement は [TopologicalSpace X] のみを型クラス仮定とし、Nonempty / Finite / SecondCountableTopology 等は課していない。T1Space と RegularSpace も命題内の述語として記述した"
    },
    {
      "item": "Set と Finset の使い分け・無限大の扱い",
      "result": "対処済み：任意濃度の部分集合および集合族を扱うため Set X と Set (Set X) を使用した"
    },
    {
      "item": "ジャンク値（非開集合上の層化写像 S）",
      "result": "対処済み：IsM3 の全条件に IsOpen U / IsOpen V 仮定を付し、部分型 {U // IsOpen U} → ℕ → {V // IsOpen V} との同値性を DefsTest.lean で証明した"
    },
    {
      "item": "極限や漸近の表現",
      "result": "該当なし"
    }
  ],
  "nonvacuity": "Proj.Tests.nonvacuity_empty, Proj.Tests.nonvacuity_real",
  "triviality_probe": [
    {"tactic": "simp", "target": "MainStatement", "result": "閉じない"},
    {"tactic": "decide", "target": "MainStatement", "result": "閉じない"},
    {"tactic": "aesop", "target": "MainStatement", "result": "閉じない"},
    {"tactic": "trivial", "target": "MainStatement", "result": "閉じない"},
    {"tactic": "simp", "target": "¬MainStatement", "result": "閉じない"},
    {"tactic": "decide", "target": "¬MainStatement", "result": "閉じない"},
    {"tactic": "aesop", "target": "¬MainStatement", "result": "閉じない"},
    {"tactic": "trivial", "target": "¬MainStatement", "result": "閉じない"}
  ],
  "compile": "ok",
  "human_attention": [
    "G0 の決定 A2 に従い、Problem.lean の MainStatement は X : Type（Type 0）に固定しています。将来的に宇宙多相 (X : Type*) が必要ないか最終確認してください。",
    "IsM1 の T3 条件は SPEC §2.1 に直接沿って T1Space X ∧ RegularSpace X と記述しています（Mathlib の T3Space X は T0Space X ∧ RegularSpace X であり、両者が同値であることは DefsTest.lean で確認済みです）。",
    "IsM3 の層化写像 S は部分型キャストを避けるため全域関数 S : Set X → ℕ → Set X とし IsOpen U 仮定を付けています（部分型版との同値性は DefsTest.lean で証明済みです）。",
    "M2 空間・準基は MainStatement に現れないため Defs.lean には入れていません（必要であれば補題フェーズで追加できます）。"
  ]
}