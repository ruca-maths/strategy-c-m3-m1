{
  "defs_lean": "import Mathlib.Topology.Separation.Regular\n\n/-!\n# Definitions for Problem P1 (`M3 → M1`)\n\nThis file formalizes the topological notions required to state `MainStatement`\nin `Proj/Problem.lean`, following `problem/SPEC.md` §2 and the G0 decisions (§10).\n-/\n\nnamespace Proj\n\n/-- SPEC §2.2: A family `𝒜 : Set (Set X)` is *closure-preserving* if for every\nsubfamily `𝒜' ⊆ 𝒜`, the closure of the union equals the union of the closures:\n`closure (⋃₀ 𝒜') = ⋃ A ∈ 𝒜', closure A`. -/\ndef IsClosurePreserving {X : Type*} [TopologicalSpace X] (𝒜 : Set (Set X)) : Prop :=\n  ∀ 𝒜' ⊆ 𝒜, closure (⋃₀ 𝒜') = ⋃ A ∈ 𝒜', closure A\n\n/-- SPEC §2.3: A family `ℬ : Set (Set X)` is *σ-closure-preserving* if there exists\na countable sequence `ℬseq : ℕ → Set (Set X)` of closure-preserving families\n(empty subfamilies allowed) whose union is `ℬ`. -/\ndef IsSigmaClosurePreserving {X : Type*} [TopologicalSpace X] (ℬ : Set (Set X)) : Prop :=\n  ∃ ℬseq : ℕ → Set (Set X), ℬ = (⋃ n : ℕ, ℬseq n) ∧ ∀ n : ℕ, IsClosurePreserving (ℬseq n)\n\n/-- SPEC §2.4: A family `ℬ : Set (Set X)` is an *open base* for `(X, τ)` if\n(i) every member of `ℬ` is open, and\n(ii) for every `x ∈ X` and every open set `U` with `x ∈ U`, there exists `B ∈ ℬ`\nsuch that `x ∈ B` and `B ⊆ U`. -/\ndef IsOpenBase {X : Type*} [TopologicalSpace X] (ℬ : Set (Set X)) : Prop :=\n  (∀ B ∈ ℬ, IsOpen B) ∧\n    ∀ x : X, ∀ U : Set X, IsOpen U → x ∈ U → ∃ B ∈ ℬ, x ∈ B ∧ B ⊆ U\n\n/-- SPEC §2.4 (and §2.1): A topological space `X` is an *M₁ space* if it is a\nT₃ space (i.e., T₁ and regular) and admits a σ-closure-preserving open base. -/\ndef IsM1 (X : Type*) [TopologicalSpace X] : Prop :=\n  T1Space X ∧ RegularSpace X ∧\n    ∃ ℬ : Set (Set X), IsOpenBase ℬ ∧ IsSigmaClosurePreserving ℬ\n\n/-- SPEC §2.6: A topological space `X` is an *M₃ space* (stratifiable space)\nif it is a T₁ space and admits a stratification map `S : Set X → ℕ → Set X`\nassigning to each open set `U` a sequence of open sets `S U n` such that\n(i) `U = ⋃ n, S U n = ⋃ n, closure (S U n)` for every open `U`, and\n(ii) `U ⊆ V → ∀ n, S U n ⊆ S V n` for all open sets `U, V`. -/\ndef IsM3 (X : Type*) [TopologicalSpace X] : Prop :=\n  T1Space X ∧\n    ∃ S : Set X → ℕ → Set X,\n      (∀ U : Set X, IsOpen U →\n        (∀ n : ℕ, IsOpen (S U n)) ∧\n        U = (⋃ n : ℕ, S U n) ∧\n        U = (⋃ n : ℕ, closure (S U n))) ∧\n      (∀ U V : Set X, IsOpen U → IsOpen V → U ⊆ V → ∀ n : ℕ, S U n ⊆ S V n)\n\nend Proj\n",
  "problem_lean": "import Proj.Defs\n\n/-!\n# Problem Statement for P1 (`M3 → M1`)\n\nThis file contains the formal statement `Proj.MainStatement` corresponding to\n`problem/SPEC.md` §1 and §10 (G0 decisions).\n-/\n\nnamespace Proj\n\n/-- SPEC §1 & §10 (G0): Every M₃ (stratifiable) topological space `X : Type`\nis an M₁ space. -/\ndef MainStatement : Prop :=\n  ∀ (X : Type) [TopologicalSpace X], IsM3 X → IsM1 X\n\nend Proj\n",
  "defs_test_lean": "import Proj.Defs\nimport Proj.Problem\nimport Mathlib.Topology.Bases\nimport Mathlib.Topology.MetricSpace.HausdorffDistance\nimport Mathlib.Topology.Instances.Discrete\n\n/-!\n# Tests and Sanity Checks for `Proj.Defs` and `Proj.Problem`\n\nThis file verifies all sanity checks from `problem/SPEC.md` §6,\nequivalences with Mathlib definitions (§2), and nonvacuity of `MainStatement`.\n-/\n\nnamespace ProjTest\n\nopen Proj\n\n/-! ## Helper lemmas for tests -/\n\n/-- Any singleton family `{A}` is closure-preserving. -/\nprivate lemma isClosurePreserving_singleton {X : Type*} [TopologicalSpace X] (A : Set X) :\n    IsClosurePreserving ({A} : Set (Set X)) := by\n  intro 𝒜' h𝒜'\n  by_cases hA : A ∈ 𝒜'\n  · have h_eq : 𝒜' = {A} := by\n      ext B\n      exact ⟨fun hB => h𝒜' hB, fun hB => by rcases hB with rfl; exact hA⟩\n    subst h_eq\n    simp\n  · have h_eq : 𝒜' = ∅ := by\n      ext B\n      simp only [Set.mem_empty_iff_false, iff_false]\n      intro hB\n      have := h𝒜' hB\n      rw [Set.mem_singleton_iff] at this\n      subst this\n      exact hA hB\n    subst h_eq\n    simp\n\n/-- A countable open base is σ-closure-preserving. -/\nprivate lemma isSigmaClosurePreserving_of_countable {X : Type*} [TopologicalSpace X]\n    {ℬ : Set (Set X)} (hcnt : ℬ.Countable) : IsSigmaClosurePreserving ℬ := by\n  by_cases hne : ℬ.Nonempty\n  · obtain ⟨b, hb⟩ := hcnt.exists_eq_range hne\n    refine ⟨fun n => {b n}, ?_, fun n => isClosurePreserving_singleton (b n)⟩\n    rw [hb]\n    ext A\n    simp [Set.mem_range, eq_comm]\n  · rw [Set.not_nonempty_iff_eq_empty] at hne\n    subst hne\n    refine ⟨fun _ => ∅, by simp, fun _ => ?_⟩\n    intro 𝒜' h𝒜'\n    rw [Set.subset_empty_iff.mp h𝒜']\n    simp\n\n/-! ## §2 Equivalence Checks with Mathlib -/\n\n/-- Check equivalence of `IsOpenBase` (SPEC §2.4) and `TopologicalSpace.IsTopologicalBasis`. -/\ntheorem isOpenBase_iff_isTopologicalBasis {X : Type*} [TopologicalSpace X]\n    (ℬ : Set (Set X)) :\n    IsOpenBase ℬ ↔ TopologicalSpace.IsTopologicalBasis ℬ := by\n  constructor\n  · rintro ⟨h_open, h_nhds⟩\n    exact TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds h_open\n      fun a u ha hu => h_nhds a u hu ha\n  · intro hb\n    refine ⟨fun B hB => hb.isOpen hB, fun x U hU hx => ?_⟩\n    obtain ⟨B, hB, hxB, hBU⟩ := hb.exists_subset_of_mem_open hx hU\n    exact ⟨B, hB, hxB, hBU⟩\n\n/-- Check equivalence of Mathlib's `RegularSpace` and SPEC §2.1's disjoint open sets definition. -/\ntheorem regularSpace_iff_disjoint_opens {X : Type*} [TopologicalSpace X] :\n    RegularSpace X ↔\n      ∀ F : Set X, IsClosed F → ∀ x ∉ F,\n        ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ x ∈ U ∧ F ⊆ V ∧ Disjoint U V := by\n  have h4 := (regularSpace_tfae X).out 1 4\n  rw [h4]\n  constructor\n  · intro h F hF x hx\n    have hFc : Fᶜ ∈ nhds x := hF.isOpen_compl.mem_nhds hx\n    obtain ⟨t, ht_nhds, ht_closed, ht_sub⟩ := h x Fᶜ hFc\n    obtain ⟨U, hUt, hU_open, hxU⟩ := mem_nhds_iff.mp ht_nhds\n    refine ⟨U, tᶜ, hU_open, ht_closed.isOpen_compl, hxU,\n      Set.subset_compl_comm.mp ht_sub, ?_⟩\n    exact disjoint_compl_right.mono_left hUt\n  · intro h x s hs\n    obtain ⟨W, hWs, hW_open, hxW⟩ := mem_nhds_iff.mp hs\n    obtain ⟨U, V, hU_open, hV_open, hxU, hWc_sub, hUV⟩ :=\n      h Wᶜ hW_open.isClosed_compl x (Set.notMem_compl_iff.mpr hxW)\n    refine ⟨Vᶜ, mem_nhds_iff.mpr ⟨U, hUV.subset_compl_right, hU_open, hxU⟩,\n      hV_open.isClosed_compl, ?_⟩\n    exact (Set.compl_subset_compl.mpr hWc_sub).trans (by simpa using hWs)\n\n/-- Check equivalence of Mathlib's `T3Space` and SPEC §2.1's `T1Space ∧ RegularSpace`. -/\ntheorem t3Space_iff_t1_and_regular {X : Type*} [TopologicalSpace X] :\n    T3Space X ↔ T1Space X ∧ RegularSpace X :=\n  ⟨fun _ => ⟨inferInstance, inferInstance⟩, fun ⟨_, _⟩ => inferInstance⟩\n\n/-! ## §6 Sanity Check 1: Empty space -/\n\ntheorem empty_isM3 : IsM3 Empty := by\n  refine ⟨inferInstance, fun _ _ => ∅, fun U hU => ?_, fun _ _ _ _ _ _ => Set.Subset.rfl⟩\n  have hU_empty : U = ∅ := Set.eq_empty_of_forall_notMem fun x => x.elim\n  subst hU_empty\n  exact ⟨fun _ => isOpen_empty, by simp, by simp⟩\n\ntheorem empty_isM1 : IsM1 Empty := by\n  refine ⟨inferInstance, inferInstance, ∅, ⟨fun _ h => h.elim, fun x => x.elim⟩, ?_⟩\n  exact isSigmaClosurePreserving_of_countable Set.countable_empty\n\n/-! ## §6 Sanity Check 2 & 3: Discrete spaces and Finite T₁ spaces -/\n\ntheorem discrete_isM3 (X : Type*) [TopologicalSpace X] [DiscreteTopology X] : IsM3 X := by\n  refine ⟨inferInstance, fun U _ => U, fun U hU => ?_, fun _ _ _ _ hUV _ => hUV⟩\n  refine ⟨fun _ => hU, ?_, ?_⟩\n  · ext x; simp\n  · ext x; simp\n\ntheorem discrete_isM1 (X : Type*) [TopologicalSpace X] [DiscreteTopology X] : IsM1 X := by\n  refine ⟨inferInstance, inferInstance, {S : Set X | ∃ x : X, S = {x}}, ?_, ?_⟩\n  · refine ⟨fun B _ => isOpen_discrete B, fun x U _ hx => ⟨{x}, ⟨x, rfl⟩, rfl, ?_⟩⟩\n    exact Set.singleton_subset_iff.mpr hx\n  · refine ⟨fun _ => {S : Set X | ∃ x : X, S = {x}}, by ext; simp, fun _ => ?_⟩\n    intro 𝒜' _\n    have hcl : IsClosed (⋃₀ 𝒜') := isClosed_discrete _\n    rw [hcl.closure_eq]\n    ext y\n    simp only [Set.mem_sUnion, Set.mem_iUnion, exists_prop]\n    constructor\n    · rintro ⟨A, hA, hyA⟩\n      exact ⟨A, hA, subset_closure hyA⟩\n    · rintro ⟨A, hA, hyA⟩\n      refine ⟨A, hA, ?_⟩\n      rwa [(isClosed_discrete A).closure_eq] at hyA\n\nexample : IsM3 Unit := discrete_isM3 Unit\nexample : IsM1 Unit := discrete_isM1 Unit\n\nexample (X : Type*) [Finite X] [TopologicalSpace X] [T1Space X] : IsM3 X :=\n  discrete_isM3 X\n\nexample (X : Type*) [Finite X] [TopologicalSpace X] [T1Space X] : IsM1 X :=\n  discrete_isM1 X\n\nexample : IsM3 ℕ := discrete_isM3 ℕ\nexample : IsM1 ℕ := discrete_isM1 ℕ\n\n/-! ## §6 Sanity Check 4: Metric spaces (`IsM3`) and `ℝ` (`IsM3` and `IsM1`) -/\n\ntheorem metric_isM3 (X : Type*) [MetricSpace X] : IsM3 X := by\n  refine ⟨inferInstance, fun U n =>\n      if U = Set.univ then Set.univ\n      else {x : X | (1 : ℝ) / ((n : ℝ) + 1) < Metric.infDist x Uᶜ}, ?_, ?_⟩\n  · intro U hU\n    by_cases hUniv : U = Set.univ\n    · subst hUniv\n      refine ⟨fun _ => ?_, by ext; simp, by ext; simp⟩\n      simp\n    · have hUc_ne : Uᶜ.Nonempty := Set.nonempty_compl.mpr hUniv\n      have hUc_cl : IsClosed Uᶜ := hU.isClosed_compl\n      refine ⟨fun n => ?_, ?_, ?_⟩\n      · simp only [hUniv, ↓reduceIte]\n        exact isOpen_lt continuous_const (Metric.continuous_infDist_pt Uᶜ)\n      · ext x\n        simp only [hUniv, ↓reduceIte, Set.mem_iUnion]\n        constructor\n        · intro hx\n          have hpos : 0 < Metric.infDist x Uᶜ :=\n            (hUc_cl.notMem_iff_infDist_pos hUc_ne).mp (Set.notMem_compl_iff.mpr hx)\n          obtain ⟨n, hn⟩ := exists_nat_one_div_lt hpos\n          exact ⟨n, hn⟩\n        · rintro ⟨n, hn⟩\n          change (1 : ℝ) / ((n : ℝ) + 1) < Metric.infDist x Uᶜ at hn\n          have hpos : 0 < Metric.infDist x Uᶜ :=\n            lt_trans (by positivity) hn\n          exact Set.notMem_compl_iff.mp ((hUc_cl.notMem_iff_infDist_pos hUc_ne).mpr hpos)\n      · ext x\n        simp only [hUniv, ↓reduceIte, Set.mem_iUnion]\n        constructor\n        · intro hx\n          have hpos : 0 < Metric.infDist x Uᶜ :=\n            (hUc_cl.notMem_iff_infDist_pos hUc_ne).mp (Set.notMem_compl_iff.mpr hx)\n          obtain ⟨n, hn⟩ := exists_nat_one_div_lt hpos\n          exact ⟨n, subset_closure hn⟩\n        · rintro ⟨n, hx⟩\n          have hclosed : IsClosed {y : X | (1 : ℝ) / ((n : ℝ) + 1) ≤ Metric.infDist y Uᶜ} :=\n            isClosed_le continuous_const (Metric.continuous_infDist_pt Uᶜ)\n          have hsub : {y : X | (1 : ℝ) / ((n : ℝ) + 1) < Metric.infDist y Uᶜ} ⊆\n              {y : X | (1 : ℝ) / ((n : ℝ) + 1) ≤ Metric.infDist y Uᶜ} := by\n            intro y hy\n            change (1 : ℝ) / ((n : ℝ) + 1) < Metric.infDist y Uᶜ at hy\n            exact le_of_lt hy\n          have hx_le : (1 : ℝ) / ((n : ℝ) + 1) ≤ Metric.infDist x Uᶜ :=\n            closure_minimal hsub hclosed hx\n          have hpos : 0 < Metric.infDist x Uᶜ :=\n            lt_of_lt_of_le (by positivity) hx_le\n          exact Set.notMem_compl_iff.mp ((hUc_cl.notMem_iff_infDist_pos hUc_ne).mpr hpos)\n  · intro U V _ _ hUV n\n    by_cases hV : V = Set.univ\n    · simp [hV]\n    · have hU : U ≠ Set.univ := fun h => hV (Set.eq_univ_of_univ_subset (h ▸ hUV))\n      simp only [hU, hV, ↓reduceIte]\n      intro x hx\n      change (1 : ℝ) / ((n : ℝ) + 1) < Metric.infDist x Uᶜ at hx\n      change (1 : ℝ) / ((n : ℝ) + 1) < Metric.infDist x Vᶜ\n      have hVc_ne : Vᶜ.Nonempty := Set.nonempty_compl.mpr hV\n      exact lt_of_lt_of_le hx\n        (Metric.infDist_le_infDist_of_subset (Set.compl_subset_compl.mpr hUV) hVc_ne)\n\ntheorem secondCountable_t3_isM1 (X : Type*) [TopologicalSpace X]\n    [T1Space X] [RegularSpace X] [SecondCountableTopology X] : IsM1 X := by\n  obtain ⟨ℬ, hcnt, _, hbasis⟩ := TopologicalSpace.exists_countable_basis X\n  exact ⟨inferInstance, inferInstance, ℬ,\n    (isOpenBase_iff_isTopologicalBasis ℬ).mpr hbasis,\n    isSigmaClosurePreserving_of_countable hcnt⟩\n\nexample : IsM3 ℝ := metric_isM3 ℝ\nexample : IsM1 ℝ := secondCountable_t3_isM1 ℝ\n\n/-! ## §6 Sanity Check 5: Non-T₁ space (Sierpiński space) -/\n\n/-- Sierpiński topology on `Bool`: open sets are `∅`, `{true}`, and `Set.univ`. -/\n@[instance_reducible]\ndef sierpinskiTopology : TopologicalSpace Bool where\n  IsOpen s := s = ∅ ∨ s = {true} ∨ s = Set.univ\n  isOpen_univ := Or.inr (Or.inr rfl)\n  isOpen_inter s t hs ht := by\n    rcases hs with rfl | rfl | rfl <;> rcases ht with rfl | rfl | rfl <;> simp\n  isOpen_sUnion S hS := by\n    by_cases h_univ : Set.univ ∈ S\n    · right; right; exact Set.eq_univ_of_univ_subset (Set.subset_sUnion_of_mem h_univ)\n    · by_cases h_true : ({true} : Set Bool) ∈ S\n      · right; left\n        ext b\n        simp only [Set.mem_sUnion, Set.mem_singleton_iff]\n        constructor\n        · rintro ⟨t, htS, hbt⟩\n          rcases hS t htS with rfl | rfl | rfl\n          · exact hbt.elim\n          · exact hbt\n          · exact False.elim (h_univ htS)\n        · intro hb\n          subst hb\n          exact ⟨{true}, h_true, rfl⟩\n      · left\n        ext b\n        simp only [Set.mem_sUnion, Set.mem_empty_iff_false, iff_false, not_exists, not_and]\n        intro t htS\n        rcases hS t htS with rfl | rfl | rfl\n        · simp\n        · exact False.elim (h_true htS)\n        · exact False.elim (h_univ htS)\n\ntheorem sierpinski_not_t1 : ¬ @T1Space Bool sierpinskiTopology := by\n  let _ := sierpinskiTopology\n  intro hT1\n  have hopen2 : IsOpen ({true}ᶜ : Set Bool) :=\n    (@T1Space.t1 Bool sierpinskiTopology hT1 true).isOpen_compl\n  have hcomp2 : ({true}ᶜ : Set Bool) = {false} := by ext b; cases b <;> simp\n  rw [hcomp2] at hopen2\n  rcases hopen2 with h | h | h\n  · have : false ∈ (∅ : Set Bool) := h ▸ rfl\n    exact this\n  · have : false ∈ ({true} : Set Bool) := h ▸ rfl\n    simp at this\n  · have : true ∈ ({false} : Set Bool) := h.symm ▸ Set.mem_univ true\n    simp at this\n\ntheorem sierpinski_not_isM3 : ¬ @IsM3 Bool sierpinskiTopology :=\n  fun h => sierpinski_not_t1 h.1\n\ntheorem sierpinski_not_isM1 : ¬ @IsM1 Bool sierpinskiTopology :=\n  fun h => sierpinski_not_t1 h.1\n\n/-- Even without the T₁ axiom, the stratification condition fails on Sierpiński space\nbecause `closure {true} = Set.univ ≠ {true}`. -/\ntheorem sierpinski_stratification_fails :\n    ¬ ∃ S : Set Bool → ℕ → Set Bool,\n      ∀ U : Set Bool, @IsOpen Bool sierpinskiTopology U →\n        (∀ n : ℕ, @IsOpen Bool sierpinskiTopology (S U n)) ∧\n        U = (⋃ n : ℕ, S U n) ∧\n        U = (⋃ n : ℕ, @closure Bool sierpinskiTopology (S U n)) := by\n  let _ := sierpinskiTopology\n  rintro ⟨S, hS⟩\n  have hopen : IsOpen ({true} : Set Bool) := Or.inr (Or.inl rfl)\n  obtain ⟨_, h_union, h_cl_union⟩ := hS {true} hopen\n  have htrue : true ∈ (⋃ n : ℕ, S {true} n) := by\n    rw [← h_union]\n    rfl\n  obtain ⟨n, hn⟩ := Set.mem_iUnion.mp htrue\n  have hSn_sub : S {true} n ⊆ {true} := by\n    intro b hb\n    rw [h_union]\n    exact Set.mem_iUnion.mpr ⟨n, hb⟩\n  have hSn_eq : S {true} n = {true} := by\n    ext b\n    exact ⟨fun hb => hSn_sub hb, fun hb => by rw [Set.mem_singleton_iff.mp hb]; exact hn⟩\n  have hfalse_cl : false ∈ closure ({true} : Set Bool) := by\n    rw [mem_closure_iff]\n    intro V hVopen hfalseV\n    rcases hVopen with rfl | rfl | rfl\n    · exact False.elim hfalseV\n    · simp at hfalseV\n    · exact ⟨true, Set.mem_univ true, rfl⟩\n  have hfalse_in : false ∈ (⋃ k : ℕ, closure (S {true} k)) :=\n    Set.mem_iUnion.mpr ⟨n, by rw [hSn_eq]; exact hfalse_cl⟩\n  rw [← h_cl_union] at hfalse_in\n  simp at hfalse_in\n\n/-! ## §6 Sanity Check 6: `IsM3 X` implies `RegularSpace X` (and `T3Space X`) -/\n\ntheorem isM3_implies_regularSpace (X : Type*) [TopologicalSpace X] (h : IsM3 X) :\n    RegularSpace X := by\n  obtain ⟨_, S, hS1, _⟩ := h\n  rw [regularSpace_iff_disjoint_opens]\n  intro F hF x hx\n  have hUopen : IsOpen Fᶜ := hF.isOpen_compl\n  obtain ⟨hSn_open, h_union, h_cl_union⟩ := hS1 Fᶜ hUopen\n  have hxU : x ∈ Fᶜ := hx\n  rw [h_union] at hxU\n  obtain ⟨n, hxn⟩ := Set.mem_iUnion.mp hxU\n  have hcl_sub : closure (S Fᶜ n) ⊆ Fᶜ := by\n    conv_rhs => rw [h_cl_union]\n    exact Set.subset_iUnion (fun k => closure (S Fᶜ k)) n\n  refine ⟨S Fᶜ n, (closure (S Fᶜ n))ᶜ, hSn_open n, isClosed_closure.isOpen_compl,\n    hxn, Set.subset_compl_comm.mp hcl_sub, ?_⟩\n  exact disjoint_compl_right.mono_left subset_closure\n\ntheorem isM3_implies_t3Space (X : Type*) [TopologicalSpace X] (h : IsM3 X) :\n    T3Space X :=\n  haveI : T1Space X := h.1\n  haveI : RegularSpace X := isM3_implies_regularSpace X h\n  inferInstance\n\n/-! ## Nonvacuity of `MainStatement` hypotheses -/\n\n/-- Witness showing that the hypotheses of `MainStatement` are satisfiable\n(in fact, by non-trivial infinite spaces such as `ℝ`). -/\ntheorem nonvacuity_witness_real : ∃ (X : Type) (_ : TopologicalSpace X), IsM3 X :=\n  ⟨ℝ, inferInstance, metric_isM3 ℝ⟩\n\nend ProjTest\n",
  "correspondence": [
    {
      "spec": "SPEC §1 & §10 (A2): 肯定命題 ∀ (X : Type) [TopologicalSpace X], IsM3 X → IsM1 X",
      "lean": "Proj.MainStatement",
      "note": "G0 決定（A2）に従い X の宇宙を Type (= Type 0) に固定。"
    },
    {
      "spec": "SPEC §2.1: T₁ 空間・正則空間・T₃ 空間",
      "lean": "T1Space X, RegularSpace X (Mathlib)",
      "note": "T1Space X は単元集合閉性と定義が一致。RegularSpace X は互いに素な開集合による分離と同値（DefsTest.regularSpace_iff_disjoint_opens で検証）。T₃ は SPEC §2.1 に文字通り合わせて T1Space X ∧ RegularSpace X として表記（T3Space X との同値も DefsTest.t3Space_iff_t1_and_regular で検証）。"
    },
    {
      "spec": "SPEC §2.2: 閉包保存族（closure-preserving family）",
      "lean": "Proj.IsClosurePreserving",
      "note": "∀ 𝒜' ⊆ 𝒜, closure (⋃₀ 𝒜') = ⋃ A ∈ 𝒜', closure A として直接記述。"
    },
    {
      "spec": "SPEC §2.3 & §10 (A7): σ-閉包保存族（σ-closure-preserving family）",
      "lean": "Proj.IsSigmaClosurePreserving",
      "note": "ℕ 添字の集合族列 ℬseq : ℕ → Set (Set X)（空族を許容）の和集合として記述。"
    },
    {
      "spec": "SPEC §2.4: 開基（open base）",
      "lean": "Proj.IsOpenBase",
      "note": "SPEC §2.4 の (i),(ii) に忠実に記述し、Mathlib の TopologicalSpace.IsTopologicalBasis との同値性を DefsTest.isOpenBase_iff_isTopologicalBasis で検証。"
    },
    {
      "spec": "SPEC §2.4: M₁ 空間",
      "lean": "Proj.IsM1",
      "note": "T1Space X ∧ RegularSpace X ∧ ∃ ℬ, IsOpenBase ℬ ∧ IsSigmaClosurePreserving ℬ。"
    },
    {
      "spec": "SPEC §2.6 & §10 (A3, A4, A5): M₃ 空間（層状空間, stratifiable space）",
      "lean": "Proj.IsM3",
      "note": "T₁ のみを課し（A3）、開集合列に単調増大性を課さず（A4）、開集合割当形（A5）を採用。準基・M₂（§2.5）は MainStatement に登場しないため最小限定義原則により Defs.lean から除外。"
    }
  ],
  "choices": [
    {
      "point": "T₃ 空間の表現（Mathlib の T3Space X か、T1Space X ∧ RegularSpace X か）",
      "chosen": "T1Space X ∧ RegularSpace X",
      "alternatives": "T3Space X（Mathlib では extends T0Space X, RegularSpace X）",
      "reason": "SPEC §2.1 は T₃ を『T₁ 空間かつ正則空間』と明示定義しているため、文字通り一致させた。なお数学的には完全に同値であり、DefsTest.t3Space_iff_t1_and_regular で機械的に確認済み。"
    },
    {
      "point": "開基の表現（Mathlib の TopologicalSpace.IsTopologicalBasis か、SPEC の直接定義 IsOpenBase か）",
      "chosen": "IsOpenBase を SPEC §2.4 通りに定義",
      "alternatives": "TopologicalSpace.IsTopologicalBasis ℬ を直接使う",
      "reason": "Mathlib の IsTopologicalBasis は (exists_subset_inter, sUnion_eq, eq_generateFrom) の 3 公理であり、SPEC §2.4 の定義との同値性は自明だが、凍結ファイルでの仕様忠実性を優先した。同値性は DefsTest.isOpenBase_iff_isTopologicalBasis で証明済み。"
    },
    {
      "point": "M₃ 層化写像 S の型（部分型 {U // IsOpen U} → ℕ → {V // IsOpen V} か、全域関数 Set X → ℕ → Set X か）",
      "chosen": "全域関数 S : Set X → ℕ → Set X とし、IsOpen U の条件下でのみ開性・被覆・単調性を課す",
      "alternatives": "{U : Set X // IsOpen U} → ℕ → {V : Set X // IsOpen V}",
      "reason": "部分型を使うと包含 U ⊆ V や合成のたびにサブタイプのキャスト・値取り出しが発生する。非開集合 U に対する S U n の値は定義中で一切参照されないため、全域関数版は古典論理のもとで部分型版と完全に同値。"
    },
    {
      "point": "Defs.lean に M₂ 空間・準基（SPEC §2.5）を含めるか",
      "chosen": "含めない",
      "alternatives": "IsQuasiBase, IsM2 を Defs.lean に追加する",
      "reason": "『定義は最小限にする（主張に必要な定義だけを Defs.lean に置く）』という規則、および G0 決定で副目標候補2（M₃ → M₂）を見送ったことに従った。探索中に必要になれば Lemmas 側で定義できる。"
    }
  ],
  "pitfalls": [
    {
      "item": "自然数の減算",
      "result": "該当なし（自然数の減算を使用していない）"
    },
    {
      "item": "ゼロ除算・Real.log 0・負の数の Real.sqrt",
      "result": "該当なし（Defs.lean / Problem.lean で実数演算・除算・対数・平方根を使用していない；DefsTest.lean の 1 / (n + 1) では分母 n + 1 ≥ 1 > 0）"
    },
    {
      "item": "Finset.range n",
      "result": "該当なし（Finset.range を使用していない；ℕ 上の全称・存在で 0, 1, 2, ... = ω を表現）"
    },
    {
      "item": "型強制の位置",
      "result": "該当なし（Defs.lean / Problem.lean に数値型キャストなし）"
    },
    {
      "item": "量化子の順序・∃ と ∃!",
      "result": "対処済み：MainStatement は ∀ (X : Type) [TopologicalSpace X], IsM3 X → IsM1 X。IsM1 の ℬ や IsM3 の S も一意性不要の通常の ∃ であり、全称は S / ℬ の内側ではなく外側に各条件が掛かるよう括弧を確認済み。"
    },
    {
      "item": "暗黙の型クラス仮定（[Fintype α], [Nonempty α] 等）",
      "result": "対処済み：MainStatement は [TopologicalSpace X] のみを仮定し、Nonempty や Fintype 等を課さないため、Empty や無限空間も対象に含まれる（DefsTest で Empty, ℕ, ℝ を確認）。"
    },
    {
      "item": "Set と Finset・無限大",
      "result": "対処済み：集合族は一貫して Set (Set X)、無限列は ℕ → Set (Set X) および Set X → ℕ → Set X を使用し、有限和や空族も自然に包含されている。"
    },
    {
      "item": "極限や漸近表現",
      "result": "該当なし（極限や漸近記法は不要。RegularSpace は内部でフィルター nhdsSet / nhds を用いるが、SPEC §2.1 の開集合分離定義と同値であることを DefsTest.regularSpace_iff_disjoint_opens で確認済み）"
    }
  ],
  "nonvacuity": "ProjTest.nonvacuity_witness_real（ℝ 上の距離位相が IsM3 を満たすことを構成的に証明。他に Empty, Unit, ℕ, 一般の離散空間 [DiscreteTopology X], 有限 T₁ 空間, および一般の距離空間 [MetricSpace X] でも IsM3 が成立することを DefsTest.lean で証明済み）",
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
    "MainStatement の宇宙レベルが G0 決定（A2）通り X : Type (= Type 0) になっていること。",
    "IsM1 において T₃ 性を T1Space X ∧ RegularSpace X として表記していること（Mathlib の T3Space X が T0Space + RegularSpace で定義されているため SPEC §2.1 に文字通り合わせた；同値性は DefsTest.t3Space_iff_t1_and_regular で確認済み）。",
    "IsOpenBase を SPEC §2.4 に従って自前定義していること（Mathlib の TopologicalSpace.IsTopologicalBasis との同値性は DefsTest.isOpenBase_iff_isTopologicalBasis で確認済み）。",
    "IsM3 の層化写像を部分型ではなく全域関数 S : Set X → ℕ → Set X とし、IsOpen U を前提条件として課していること（非開集合に対する値は参照されない）。",
    "Lean 4.37.0-rc2 の module system に関する警告（Mathlib 側が module 対応であるため `consider adding module` が出る）は意図的に未対応のまま（ビルド・型検査はエラーなく成功）。"
  ]
}