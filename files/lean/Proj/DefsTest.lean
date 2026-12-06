import Proj.Defs
import Proj.Problem
import Mathlib.Topology.Bases
import Mathlib.Topology.MetricSpace.HausdorffDistance
import Mathlib.Topology.Instances.Discrete

/-!
# Tests and Sanity Checks for `Proj.Defs` and `Proj.Problem`

This file verifies all sanity checks from `problem/SPEC.md` §6,
equivalences with Mathlib definitions (§2), and nonvacuity of `MainStatement`.
-/

namespace ProjTest

open Proj

/-! ## Helper lemmas for tests -/

/-- Any singleton family `{A}` is closure-preserving. -/
private lemma isClosurePreserving_singleton {X : Type*} [TopologicalSpace X] (A : Set X) :
    IsClosurePreserving ({A} : Set (Set X)) := by
  intro 𝒜' h𝒜'
  by_cases hA : A ∈ 𝒜'
  · have h_eq : 𝒜' = {A} := by
      ext B
      exact ⟨fun hB => h𝒜' hB, fun hB => by rcases hB with rfl; exact hA⟩
    subst h_eq
    simp
  · have h_eq : 𝒜' = ∅ := by
      ext B
      simp only [Set.mem_empty_iff_false, iff_false]
      intro hB
      have := h𝒜' hB
      rw [Set.mem_singleton_iff] at this
      subst this
      exact hA hB
    subst h_eq
    simp

/-- A countable open base is σ-closure-preserving. -/
private lemma isSigmaClosurePreserving_of_countable {X : Type*} [TopologicalSpace X]
    {ℬ : Set (Set X)} (hcnt : ℬ.Countable) : IsSigmaClosurePreserving ℬ := by
  by_cases hne : ℬ.Nonempty
  · obtain ⟨b, hb⟩ := hcnt.exists_eq_range hne
    refine ⟨fun n => {b n}, ?_, fun n => isClosurePreserving_singleton (b n)⟩
    rw [hb]
    ext A
    simp [Set.mem_range, eq_comm]
  · rw [Set.not_nonempty_iff_eq_empty] at hne
    subst hne
    refine ⟨fun _ => ∅, by simp, fun _ => ?_⟩
    intro 𝒜' h𝒜'
    rw [Set.subset_empty_iff.mp h𝒜']
    simp

/-! ## §2 Equivalence Checks with Mathlib -/

/-- Check equivalence of `IsOpenBase` (SPEC §2.4) and `TopologicalSpace.IsTopologicalBasis`. -/
theorem isOpenBase_iff_isTopologicalBasis {X : Type*} [TopologicalSpace X]
    (ℬ : Set (Set X)) :
    IsOpenBase ℬ ↔ TopologicalSpace.IsTopologicalBasis ℬ := by
  constructor
  · rintro ⟨h_open, h_nhds⟩
    exact TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds h_open
      fun a u ha hu => h_nhds a u hu ha
  · intro hb
    refine ⟨fun B hB => hb.isOpen hB, fun x U hU hx => ?_⟩
    obtain ⟨B, hB, hxB, hBU⟩ := hb.exists_subset_of_mem_open hx hU
    exact ⟨B, hB, hxB, hBU⟩

/-- Check equivalence of Mathlib's `RegularSpace` and SPEC §2.1's disjoint open sets definition. -/
theorem regularSpace_iff_disjoint_opens {X : Type*} [TopologicalSpace X] :
    RegularSpace X ↔
      ∀ F : Set X, IsClosed F → ∀ x ∉ F,
        ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ x ∈ U ∧ F ⊆ V ∧ Disjoint U V := by
  have h4 := (regularSpace_tfae X).out 1 4
  rw [h4]
  constructor
  · intro h F hF x hx
    have hFc : Fᶜ ∈ nhds x := hF.isOpen_compl.mem_nhds hx
    obtain ⟨t, ht_nhds, ht_closed, ht_sub⟩ := h x Fᶜ hFc
    obtain ⟨U, hUt, hU_open, hxU⟩ := mem_nhds_iff.mp ht_nhds
    refine ⟨U, tᶜ, hU_open, ht_closed.isOpen_compl, hxU,
      Set.subset_compl_comm.mp ht_sub, ?_⟩
    exact disjoint_compl_right.mono_left hUt
  · intro h x s hs
    obtain ⟨W, hWs, hW_open, hxW⟩ := mem_nhds_iff.mp hs
    obtain ⟨U, V, hU_open, hV_open, hxU, hWc_sub, hUV⟩ :=
      h Wᶜ hW_open.isClosed_compl x (Set.notMem_compl_iff.mpr hxW)
    refine ⟨Vᶜ, mem_nhds_iff.mpr ⟨U, hUV.subset_compl_right, hU_open, hxU⟩,
      hV_open.isClosed_compl, ?_⟩
    exact (Set.compl_subset_compl.mpr hWc_sub).trans (by simpa using hWs)

/-- Check equivalence of Mathlib's `T3Space` and SPEC §2.1's `T1Space ∧ RegularSpace`. -/
theorem t3Space_iff_t1_and_regular {X : Type*} [TopologicalSpace X] :
    T3Space X ↔ T1Space X ∧ RegularSpace X :=
  ⟨fun _ => ⟨inferInstance, inferInstance⟩, fun ⟨_, _⟩ => inferInstance⟩

/-! ## §6 Sanity Check 1: Empty space -/

theorem empty_isM3 : IsM3 Empty := by
  refine ⟨inferInstance, fun _ _ => ∅, fun U hU => ?_, fun _ _ _ _ _ _ => Set.Subset.rfl⟩
  have hU_empty : U = ∅ := Set.eq_empty_of_forall_notMem fun x => x.elim
  subst hU_empty
  exact ⟨fun _ => isOpen_empty, by simp, by simp⟩

theorem empty_isM1 : IsM1 Empty := by
  refine ⟨inferInstance, inferInstance, ∅, ⟨fun _ h => h.elim, fun x => x.elim⟩, ?_⟩
  exact isSigmaClosurePreserving_of_countable Set.countable_empty

/-! ## §6 Sanity Check 2 & 3: Discrete spaces and Finite T₁ spaces -/

theorem discrete_isM3 (X : Type*) [TopologicalSpace X] [DiscreteTopology X] : IsM3 X := by
  refine ⟨inferInstance, fun U _ => U, fun U hU => ?_, fun _ _ _ _ hUV _ => hUV⟩
  refine ⟨fun _ => hU, ?_, ?_⟩
  · ext x; simp
  · ext x; simp

theorem discrete_isM1 (X : Type*) [TopologicalSpace X] [DiscreteTopology X] : IsM1 X := by
  refine ⟨inferInstance, inferInstance, {S : Set X | ∃ x : X, S = {x}}, ?_, ?_⟩
  · refine ⟨fun B _ => isOpen_discrete B, fun x U _ hx => ⟨{x}, ⟨x, rfl⟩, rfl, ?_⟩⟩
    exact Set.singleton_subset_iff.mpr hx
  · refine ⟨fun _ => {S : Set X | ∃ x : X, S = {x}}, by ext; simp, fun _ => ?_⟩
    intro 𝒜' _
    have hcl : IsClosed (⋃₀ 𝒜') := isClosed_discrete _
    rw [hcl.closure_eq]
    ext y
    simp only [Set.mem_sUnion, Set.mem_iUnion, exists_prop]
    constructor
    · rintro ⟨A, hA, hyA⟩
      exact ⟨A, hA, subset_closure hyA⟩
    · rintro ⟨A, hA, hyA⟩
      refine ⟨A, hA, ?_⟩
      rwa [(isClosed_discrete A).closure_eq] at hyA

example : IsM3 Unit := discrete_isM3 Unit
example : IsM1 Unit := discrete_isM1 Unit

example (X : Type*) [Finite X] [TopologicalSpace X] [T1Space X] : IsM3 X :=
  discrete_isM3 X

example (X : Type*) [Finite X] [TopologicalSpace X] [T1Space X] : IsM1 X :=
  discrete_isM1 X

example : IsM3 ℕ := discrete_isM3 ℕ
example : IsM1 ℕ := discrete_isM1 ℕ

/-! ## §6 Sanity Check 4: Metric spaces (`IsM3`) and `ℝ` (`IsM3` and `IsM1`) -/

theorem metric_isM3 (X : Type*) [MetricSpace X] : IsM3 X := by
  refine ⟨inferInstance, fun U n =>
      if U = Set.univ then Set.univ
      else {x : X | (1 : ℝ) / ((n : ℝ) + 1) < Metric.infDist x Uᶜ}, ?_, ?_⟩
  · intro U hU
    by_cases hUniv : U = Set.univ
    · subst hUniv
      refine ⟨fun _ => ?_, by ext; simp, by ext; simp⟩
      simp
    · have hUc_ne : Uᶜ.Nonempty := Set.nonempty_compl.mpr hUniv
      have hUc_cl : IsClosed Uᶜ := hU.isClosed_compl
      refine ⟨fun n => ?_, ?_, ?_⟩
      · simp only [hUniv, ↓reduceIte]
        exact isOpen_lt continuous_const (Metric.continuous_infDist_pt Uᶜ)
      · ext x
        simp only [hUniv, ↓reduceIte, Set.mem_iUnion]
        constructor
        · intro hx
          have hpos : 0 < Metric.infDist x Uᶜ :=
            (hUc_cl.notMem_iff_infDist_pos hUc_ne).mp (Set.notMem_compl_iff.mpr hx)
          obtain ⟨n, hn⟩ := exists_nat_one_div_lt hpos
          exact ⟨n, hn⟩
        · rintro ⟨n, hn⟩
          change (1 : ℝ) / ((n : ℝ) + 1) < Metric.infDist x Uᶜ at hn
          have hpos : 0 < Metric.infDist x Uᶜ :=
            lt_trans (by positivity) hn
          exact Set.notMem_compl_iff.mp ((hUc_cl.notMem_iff_infDist_pos hUc_ne).mpr hpos)
      · ext x
        simp only [hUniv, ↓reduceIte, Set.mem_iUnion]
        constructor
        · intro hx
          have hpos : 0 < Metric.infDist x Uᶜ :=
            (hUc_cl.notMem_iff_infDist_pos hUc_ne).mp (Set.notMem_compl_iff.mpr hx)
          obtain ⟨n, hn⟩ := exists_nat_one_div_lt hpos
          exact ⟨n, subset_closure hn⟩
        · rintro ⟨n, hx⟩
          have hclosed : IsClosed {y : X | (1 : ℝ) / ((n : ℝ) + 1) ≤ Metric.infDist y Uᶜ} :=
            isClosed_le continuous_const (Metric.continuous_infDist_pt Uᶜ)
          have hsub : {y : X | (1 : ℝ) / ((n : ℝ) + 1) < Metric.infDist y Uᶜ} ⊆
              {y : X | (1 : ℝ) / ((n : ℝ) + 1) ≤ Metric.infDist y Uᶜ} := by
            intro y hy
            change (1 : ℝ) / ((n : ℝ) + 1) < Metric.infDist y Uᶜ at hy
            exact le_of_lt hy
          have hx_le : (1 : ℝ) / ((n : ℝ) + 1) ≤ Metric.infDist x Uᶜ :=
            closure_minimal hsub hclosed hx
          have hpos : 0 < Metric.infDist x Uᶜ :=
            lt_of_lt_of_le (by positivity) hx_le
          exact Set.notMem_compl_iff.mp ((hUc_cl.notMem_iff_infDist_pos hUc_ne).mpr hpos)
  · intro U V _ _ hUV n
    by_cases hV : V = Set.univ
    · simp [hV]
    · have hU : U ≠ Set.univ := fun h => hV (Set.eq_univ_of_univ_subset (h ▸ hUV))
      simp only [hU, hV, ↓reduceIte]
      intro x hx
      change (1 : ℝ) / ((n : ℝ) + 1) < Metric.infDist x Uᶜ at hx
      change (1 : ℝ) / ((n : ℝ) + 1) < Metric.infDist x Vᶜ
      have hVc_ne : Vᶜ.Nonempty := Set.nonempty_compl.mpr hV
      exact lt_of_lt_of_le hx
        (Metric.infDist_le_infDist_of_subset (Set.compl_subset_compl.mpr hUV) hVc_ne)

theorem secondCountable_t3_isM1 (X : Type*) [TopologicalSpace X]
    [T1Space X] [RegularSpace X] [SecondCountableTopology X] : IsM1 X := by
  obtain ⟨ℬ, hcnt, _, hbasis⟩ := TopologicalSpace.exists_countable_basis X
  exact ⟨inferInstance, inferInstance, ℬ,
    (isOpenBase_iff_isTopologicalBasis ℬ).mpr hbasis,
    isSigmaClosurePreserving_of_countable hcnt⟩

example : IsM3 ℝ := metric_isM3 ℝ
example : IsM1 ℝ := secondCountable_t3_isM1 ℝ

/-! ## §6 Sanity Check 5: Non-T₁ space (Sierpiński space) -/

/-- Sierpiński topology on `Bool`: open sets are `∅`, `{true}`, and `Set.univ`. -/
@[instance_reducible]
def sierpinskiTopology : TopologicalSpace Bool where
  IsOpen s := s = ∅ ∨ s = {true} ∨ s = Set.univ
  isOpen_univ := Or.inr (Or.inr rfl)
  isOpen_inter s t hs ht := by
    rcases hs with rfl | rfl | rfl <;> rcases ht with rfl | rfl | rfl <;> simp
  isOpen_sUnion S hS := by
    by_cases h_univ : Set.univ ∈ S
    · right; right; exact Set.eq_univ_of_univ_subset (Set.subset_sUnion_of_mem h_univ)
    · by_cases h_true : ({true} : Set Bool) ∈ S
      · right; left
        ext b
        simp only [Set.mem_sUnion, Set.mem_singleton_iff]
        constructor
        · rintro ⟨t, htS, hbt⟩
          rcases hS t htS with rfl | rfl | rfl
          · exact hbt.elim
          · exact hbt
          · exact False.elim (h_univ htS)
        · intro hb
          subst hb
          exact ⟨{true}, h_true, rfl⟩
      · left
        ext b
        simp only [Set.mem_sUnion, Set.mem_empty_iff_false, iff_false, not_exists, not_and]
        intro t htS
        rcases hS t htS with rfl | rfl | rfl
        · simp
        · exact False.elim (h_true htS)
        · exact False.elim (h_univ htS)

theorem sierpinski_not_t1 : ¬ @T1Space Bool sierpinskiTopology := by
  let _ := sierpinskiTopology
  intro hT1
  have hopen2 : IsOpen ({true}ᶜ : Set Bool) :=
    (@T1Space.t1 Bool sierpinskiTopology hT1 true).isOpen_compl
  have hcomp2 : ({true}ᶜ : Set Bool) = {false} := by ext b; cases b <;> simp
  rw [hcomp2] at hopen2
  rcases hopen2 with h | h | h
  · have : false ∈ (∅ : Set Bool) := h ▸ rfl
    exact this
  · have : false ∈ ({true} : Set Bool) := h ▸ rfl
    simp at this
  · have : true ∈ ({false} : Set Bool) := h.symm ▸ Set.mem_univ true
    simp at this

theorem sierpinski_not_isM3 : ¬ @IsM3 Bool sierpinskiTopology :=
  fun h => sierpinski_not_t1 h.1

theorem sierpinski_not_isM1 : ¬ @IsM1 Bool sierpinskiTopology :=
  fun h => sierpinski_not_t1 h.1

/-- Even without the T₁ axiom, the stratification condition fails on Sierpiński space
because `closure {true} = Set.univ ≠ {true}`. -/
theorem sierpinski_stratification_fails :
    ¬ ∃ S : Set Bool → ℕ → Set Bool,
      ∀ U : Set Bool, @IsOpen Bool sierpinskiTopology U →
        (∀ n : ℕ, @IsOpen Bool sierpinskiTopology (S U n)) ∧
        U = (⋃ n : ℕ, S U n) ∧
        U = (⋃ n : ℕ, @closure Bool sierpinskiTopology (S U n)) := by
  let _ := sierpinskiTopology
  rintro ⟨S, hS⟩
  have hopen : IsOpen ({true} : Set Bool) := Or.inr (Or.inl rfl)
  obtain ⟨_, h_union, h_cl_union⟩ := hS {true} hopen
  have htrue : true ∈ (⋃ n : ℕ, S {true} n) := by
    rw [← h_union]
    rfl
  obtain ⟨n, hn⟩ := Set.mem_iUnion.mp htrue
  have hSn_sub : S {true} n ⊆ {true} := by
    intro b hb
    rw [h_union]
    exact Set.mem_iUnion.mpr ⟨n, hb⟩
  have hSn_eq : S {true} n = {true} := by
    ext b
    exact ⟨fun hb => hSn_sub hb, fun hb => by rw [Set.mem_singleton_iff.mp hb]; exact hn⟩
  have hfalse_cl : false ∈ closure ({true} : Set Bool) := by
    rw [mem_closure_iff]
    intro V hVopen hfalseV
    rcases hVopen with rfl | rfl | rfl
    · exact False.elim hfalseV
    · simp at hfalseV
    · exact ⟨true, Set.mem_univ true, rfl⟩
  have hfalse_in : false ∈ (⋃ k : ℕ, closure (S {true} k)) :=
    Set.mem_iUnion.mpr ⟨n, by rw [hSn_eq]; exact hfalse_cl⟩
  rw [← h_cl_union] at hfalse_in
  simp at hfalse_in

/-! ## §6 Sanity Check 6: `IsM3 X` implies `RegularSpace X` (and `T3Space X`) -/

theorem isM3_implies_regularSpace (X : Type*) [TopologicalSpace X] (h : IsM3 X) :
    RegularSpace X := by
  obtain ⟨_, S, hS1, _⟩ := h
  rw [regularSpace_iff_disjoint_opens]
  intro F hF x hx
  have hUopen : IsOpen Fᶜ := hF.isOpen_compl
  obtain ⟨hSn_open, h_union, h_cl_union⟩ := hS1 Fᶜ hUopen
  have hxU : x ∈ Fᶜ := hx
  rw [h_union] at hxU
  obtain ⟨n, hxn⟩ := Set.mem_iUnion.mp hxU
  have hcl_sub : closure (S Fᶜ n) ⊆ Fᶜ := by
    conv_rhs => rw [h_cl_union]
    exact Set.subset_iUnion (fun k => closure (S Fᶜ k)) n
  refine ⟨S Fᶜ n, (closure (S Fᶜ n))ᶜ, hSn_open n, isClosed_closure.isOpen_compl,
    hxn, Set.subset_compl_comm.mp hcl_sub, ?_⟩
  exact disjoint_compl_right.mono_left subset_closure

theorem isM3_implies_t3Space (X : Type*) [TopologicalSpace X] (h : IsM3 X) :
    T3Space X :=
  haveI : T1Space X := h.1
  haveI : RegularSpace X := isM3_implies_regularSpace X h
  inferInstance

/-! ## Nonvacuity of `MainStatement` hypotheses -/

/-- Witness showing that the hypotheses of `MainStatement` are satisfiable
(in fact, by non-trivial infinite spaces such as `ℝ`). -/
theorem nonvacuity_witness_real : ∃ (X : Type) (_ : TopologicalSpace X), IsM3 X :=
  ⟨ℝ, inferInstance, metric_isM3 ℝ⟩

end ProjTest
