import Proj.Defs
import Proj.Problem
import Mathlib.Topology.MetricSpace.HausdorffDistance
import Mathlib.Topology.MetricSpace.PiNat

/-!
# Sanity checks and definition tests for `Proj.Defs` and `Proj.Problem`

This file checks:
1. Equivalence of the definitions in `Proj.Defs` with Mathlib concepts and
   alternative formulations (no junk-value dependence, quantifier checks).
2. All sanity-check cases from `problem/SPEC.md` §6:
   - Empty space (`Empty`)
   - Finite $T_1$ spaces (`Unit`, `Bool`, and general `[Finite X] [T1Space X]`)
   - Discrete spaces (including infinite `ℕ`)
   - Metric spaces (general `[MetricSpace X] → IsM3 X`, second-countable regular $T_1$ → `IsM1 X`,
     including `ℝ` and Cantor space `ℕ → Bool`)
   - Non-$T_1$ space (Sierpiński space on `Bool`: neither $T_1$ nor stratifiable)
   - $M_3 \implies T_3$ (`T1Space X ∧ RegularSpace X`)
3. Non-vacuity of `Proj.MainStatement` and equivalence of `¬ Proj.MainStatement` with the
   existential negation statement in SPEC §1 / §10.
-/

namespace Proj.Tests

open Set Filter Topology TopologicalSpace

/-! ## 1. Equivalence checks with Mathlib and alternative formulations -/

section Equivalences

example (X : Type*) [TopologicalSpace X] :
    (T1Space X ∧ RegularSpace X) ↔ T3Space X := by
  constructor
  · rintro ⟨_, _⟩
    exact instT3Space
  · intro _
    exact ⟨inferInstance, inferInstance⟩

example (X : Type*) [TopologicalSpace X] :
    RegularSpace X ↔
      ∀ F : Set X, ∀ x : X, IsClosed F → x ∉ F →
        ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ x ∈ U ∧ F ⊆ V ∧ Disjoint U V := by
  constructor
  · intro _ F x hF hx
    have hdisj : Disjoint (𝓝ˢ F) (𝓝 x) := RegularSpace.regular hF hx
    rcases ((hasBasis_nhdsSet F).disjoint_iff (nhds_basis_opens x)).mp hdisj with
      ⟨V, ⟨hVo, hFV⟩, U, ⟨hxU, hUo⟩, hUV⟩
    exact ⟨U, V, hUo, hVo, hxU, hFV, hUV.symm⟩
  · intro h
    refine ⟨fun {F x} hF hx => ?_⟩
    rcases h F x hF hx with ⟨U, V, hUo, hVo, hxU, hFV, hUV⟩
    exact ((hasBasis_nhdsSet F).disjoint_iff (nhds_basis_opens x)).mpr
      ⟨V, ⟨hVo, hFV⟩, U, ⟨hxU, hUo⟩, hUV.symm⟩

example (X : Type*) [TopologicalSpace X] (ℬ : Set (Set X)) :
    IsOpenBase ℬ ↔ IsTopologicalBasis ℬ := by
  constructor
  · rintro ⟨hopen, hnhds⟩
    exact isTopologicalBasis_of_isOpen_of_nhds hopen fun a u ha hu => hnhds a u hu ha
  · intro hB
    refine ⟨fun B hBmem => hB.isOpen hBmem, fun x U hU hx => ?_⟩
    rcases hB.exists_subset_of_mem_open hx hU with ⟨B, hBmem, hxB, hBU⟩
    exact ⟨B, hBmem, hxB, hBU⟩

example (X : Type*) [TopologicalSpace X] (𝒜 : Set (Set X)) :
    IsClosurePreserving 𝒜 ↔
      ∀ 𝒜' ⊆ 𝒜, closure (⋃₀ 𝒜') ⊆ ⋃ A ∈ 𝒜', closure A := by
  refine ⟨fun h 𝒜' h𝒜' => (h 𝒜' h𝒜').subset, fun h 𝒜' h𝒜' => ?_⟩
  refine subset_antisymm (h 𝒜' h𝒜') ?_
  exact iUnion₂_subset fun A hA => closure_mono (subset_sUnion_of_mem hA)

/-- `IsM3` depends only on the values of `S` on open sets (no junk-value leakage). -/
example (X : Type*) [TopologicalSpace X] :
    IsM3 X ↔
      T1Space X ∧
        ∃ S : {U : Set X // IsOpen U} → ℕ → {V : Set X // IsOpen V},
          (∀ U : {U : Set X // IsOpen U}, (U : Set X) = ⋃ n, (S U n : Set X)) ∧
          (∀ U : {U : Set X // IsOpen U}, (U : Set X) = ⋃ n, closure (S U n : Set X)) ∧
          (∀ U V : {U : Set X // IsOpen U}, (U : Set X) ⊆ (V : Set X) →
            ∀ n, (S U n : Set X) ⊆ (S V n : Set X)) := by
  classical
  constructor
  · rintro ⟨hT1, S, hopen, hunion, hclos, hmono⟩
    refine ⟨hT1, fun U n => ⟨S U.val n, hopen U.val U.property n⟩, ?_, ?_, ?_⟩
    · intro U; exact hunion U.val U.property
    · intro U; exact hclos U.val U.property
    · intro U V hUV n; exact hmono U.val V.val U.property V.property hUV n
  · rintro ⟨hT1, S, hunion, hclos, hmono⟩
    refine ⟨hT1, fun U n => if hU : IsOpen U then (S ⟨U, hU⟩ n : Set X) else ∅, ?_, ?_, ?_, ?_⟩
    · intro U hU n
      simp only [hU, ↓reduceDIte]
      exact (S ⟨U, hU⟩ n).property
    · intro U hU
      simp only [hU, ↓reduceDIte]
      exact hunion ⟨U, hU⟩
    · intro U hU
      simp only [hU, ↓reduceDIte]
      exact hclos ⟨U, hU⟩
    · intro U V hU hV hUV n
      simp only [hU, hV, ↓reduceDIte]
      exact hmono ⟨U, hU⟩ ⟨V, hV⟩ hUV n

/-- Equivalence of `¬ MainStatement` with the explicit existential counterexample statement. -/
example :
    (¬ MainStatement) ↔
      ∃ (X : Type) (_ : TopologicalSpace X), IsM3 X ∧ ¬ IsM1 X := by
  simp [MainStatement]

end Equivalences

/-! ## 2. SPEC §6 Sanity Checks -/

section SanityChecks

/-- Any discrete space is both $M_3$ and $M_1$. -/
theorem discrete_isM3_and_isM1 (X : Type*) [TopologicalSpace X] [DiscreteTopology X] :
    IsM3 X ∧ IsM1 X := by
  have hT1 : T1Space X := ⟨fun x => isClosed_discrete {x}⟩
  have hReg : RegularSpace X :=
    ⟨fun {F x} _ hx => by
      refine ((hasBasis_nhdsSet F).disjoint_iff (nhds_basis_opens x)).mpr ?_
      refine ⟨F, ⟨isOpen_discrete F, Subset.rfl⟩, {x}, ⟨mem_singleton x, isOpen_discrete {x}⟩, ?_⟩
      exact disjoint_singleton_right.mpr hx⟩
  refine ⟨⟨hT1, fun U _ => U, ?_, ?_, ?_, ?_⟩, ⟨hT1, hReg, ?_⟩⟩
  · intro U _ _; exact isOpen_discrete U
  · intro U _; exact (iUnion_const U).symm
  · intro U _
    simp only [(isClosed_discrete U).closure_eq]
    exact (iUnion_const U).symm
  · intro U V _ _ hUV _; exact hUV
  · refine ⟨Set.range (fun x : X => ({x} : Set X)), ?_, ?_⟩
    · refine ⟨?_, ?_⟩
      · rintro _ ⟨x, rfl⟩; exact isOpen_discrete {x}
      · intro x U _ hx; exact ⟨{x}, ⟨x, rfl⟩, mem_singleton x, singleton_subset_iff.mpr hx⟩
    · refine ⟨fun _ => Set.range (fun x : X => ({x} : Set X)), ?_, ?_⟩
      · exact (iUnion_const _).symm
      · intro _ 𝒜' _
        rw [(isClosed_discrete (⋃₀ 𝒜')).closure_eq]
        ext y
        simp only [mem_sUnion, mem_iUnion, exists_prop]
        constructor
        · rintro ⟨A, hA, hy⟩
          exact ⟨A, hA, subset_closure hy⟩
        · rintro ⟨A, hA, hy⟩
          rw [(isClosed_discrete A).closure_eq] at hy
          exact ⟨A, hA, hy⟩

/-- Empty space $X = \emptyset$ is $M_3$ and $M_1$. -/
example : IsM3 Empty ∧ IsM1 Empty :=
  discrete_isM3_and_isM1 Empty

/-- One-point space `Unit` is $M_3$ and $M_1$. -/
example : IsM3 Unit ∧ IsM1 Unit :=
  discrete_isM3_and_isM1 Unit

/-- Any finite $T_1$ space is $M_3$ and $M_1$. -/
example (X : Type*) [TopologicalSpace X] [Finite X] [T1Space X] : IsM3 X ∧ IsM1 X := by
  have : DiscreteTopology X := inferInstance
  exact discrete_isM3_and_isM1 X

/-- Concrete finite $T_1$ space `Bool` is $M_3$ and $M_1$. -/
example : IsM3 Bool ∧ IsM1 Bool :=
  discrete_isM3_and_isM1 Bool

/-- Infinite discrete space `ℕ` is $M_3$ and $M_1$. -/
example : @IsM3 ℕ ⊥ ∧ @IsM1 ℕ ⊥ := by
  let _ : TopologicalSpace ℕ := ⊥
  have : @DiscreteTopology ℕ ⊥ := ⟨rfl⟩
  exact discrete_isM3_and_isM1 ℕ

/-- Any metric space is $M_3$ via $U_n = \{x \mid \operatorname{infDist}(x, U^c) > 1/(n+1)\}$
for $U \neq X$ and $U_n = X$ for $U = X$. -/
theorem metric_isM3 (X : Type*) [MetricSpace X] : IsM3 X := by
  classical
  refine ⟨inferInstance,
    fun U n => if U = univ then univ else {x : X | (1 : ℝ) / ((n : ℝ) + 1) < Metric.infDist x Uᶜ},
    ?_, ?_, ?_, ?_⟩
  · intro U _ n
    by_cases hU : U = univ
    · simp [hU]
    · simp only [hU, ↓reduceIte]
      exact isOpen_lt continuous_const (Metric.continuous_infDist_pt Uᶜ)
  · intro U hU
    by_cases hUuniv : U = univ
    · subst hUuniv
      simp only [↓reduceIte]
      exact (iUnion_const (ι := ℕ) univ).symm
    · ext x
      simp only [hUuniv, ↓reduceIte, mem_iUnion, mem_ofPred_eq]
      constructor
      · intro hx
        have hne : Uᶜ.Nonempty := nonempty_compl.mpr hUuniv
        have hpos : 0 < Metric.infDist x Uᶜ :=
          (hU.isClosed_compl.notMem_iff_infDist_pos hne).mp (notMem_compl_iff.mpr hx)
        rcases exists_nat_one_div_lt hpos with ⟨n, hn⟩
        exact ⟨n, hn⟩
      · rintro ⟨n, hn⟩
        have hne : Uᶜ.Nonempty := nonempty_compl.mpr hUuniv
        have hpos : 0 < Metric.infDist x Uᶜ :=
          lt_trans (by positivity) hn
        exact notMem_compl_iff.mp ((hU.isClosed_compl.notMem_iff_infDist_pos hne).mpr hpos)
  · intro U hU
    by_cases hUuniv : U = univ
    · subst hUuniv
      simp only [↓reduceIte, closure_univ]
      exact (iUnion_const (ι := ℕ) univ).symm
    · refine subset_antisymm ?_ ?_
      · intro x hx
        have hne : Uᶜ.Nonempty := nonempty_compl.mpr hUuniv
        have hpos : 0 < Metric.infDist x Uᶜ :=
          (hU.isClosed_compl.notMem_iff_infDist_pos hne).mp (notMem_compl_iff.mpr hx)
        rcases exists_nat_one_div_lt hpos with ⟨n, hn⟩
        refine mem_iUnion.mpr ⟨n, subset_closure ?_⟩
        simp only [hUuniv, ↓reduceIte, mem_ofPred_eq]
        exact hn
      · refine iUnion_subset fun n => ?_
        simp only [hUuniv, ↓reduceIte]
        have hclosed : IsClosed {x : X | (1 : ℝ) / ((n : ℝ) + 1) ≤ Metric.infDist x Uᶜ} :=
          isClosed_le continuous_const (Metric.continuous_infDist_pt Uᶜ)
        have hsub : {x : X | (1 : ℝ) / ((n : ℝ) + 1) < Metric.infDist x Uᶜ} ⊆
            {x : X | (1 : ℝ) / ((n : ℝ) + 1) ≤ Metric.infDist x Uᶜ} :=
          fun _ hx => mem_ofPred_eq.mpr (le_of_lt (mem_ofPred_eq.mp hx))
        refine (closure_minimal hsub hclosed).trans ?_
        intro x hx
        have hne : Uᶜ.Nonempty := nonempty_compl.mpr hUuniv
        have hpos : 0 < Metric.infDist x Uᶜ :=
          lt_of_lt_of_le (by positivity) hx
        exact notMem_compl_iff.mp ((hU.isClosed_compl.notMem_iff_infDist_pos hne).mpr hpos)
  · intro U V _ _ hUV n
    by_cases hV : V = univ
    · simp [hV]
    · have hU : U ≠ univ := fun h => hV (eq_univ_of_univ_subset (h ▸ hUV))
      simp only [hU, hV, ↓reduceIte]
      intro x hx
      have hsub : Vᶜ ⊆ Uᶜ := compl_subset_compl.mpr hUV
      have hne : Vᶜ.Nonempty := nonempty_compl.mpr hV
      exact lt_of_lt_of_le (mem_ofPred_eq.mp hx) (Metric.infDist_le_infDist_of_subset hsub hne)

/-- Any second-countable $T_3$ space is $M_1$. -/
theorem secondCountable_isM1 (X : Type*) [TopologicalSpace X]
    [T1Space X] [RegularSpace X] [SecondCountableTopology X] : IsM1 X := by
  classical
  refine ⟨inferInstance, inferInstance, ?_⟩
  let B : Set (Set X) := countableBasis X
  have hB_basis : IsTopologicalBasis B := isBasis_countableBasis X
  have hB_count : B.Countable := countable_countableBasis X
  refine ⟨B, ⟨fun b hb => hB_basis.isOpen hb, fun x U hU hx => ?_⟩, ?_⟩
  · rcases hB_basis.exists_subset_of_mem_open hx hU with ⟨b, hb, hxb, hbU⟩
    exact ⟨b, hb, hxb, hbU⟩
  · by_cases hBempty : B = ∅
    · refine ⟨fun _ => ∅, by simp [hBempty], fun _ 𝒜' h𝒜' => ?_⟩
      rw [subset_empty_iff.mp h𝒜']
      simp
    · obtain ⟨f, hf⟩ := hB_count.exists_eq_range (ne_empty_iff_nonempty.mp hBempty)
      refine ⟨fun n => {f n}, ?_, ?_⟩
      · rw [hf]
        ext b
        simp
      · intro n 𝒜' h𝒜'
        rcases subset_singleton_iff_eq.mp h𝒜' with rfl | rfl
        · simp
        · simp

/-- `ℝ` is $M_3$ and $M_1$. -/
example : IsM3 ℝ ∧ IsM1 ℝ :=
  ⟨metric_isM3 ℝ, secondCountable_isM1 ℝ⟩

/-- Cantor space `ℕ → Bool` is $M_3$ and $M_1$. -/
example : IsM3 (ℕ → Bool) ∧ IsM1 (ℕ → Bool) := by
  refine ⟨?_, secondCountable_isM1 (ℕ → Bool)⟩
  let _ : MetricSpace (ℕ → Bool) := PiNat.metricSpaceOfDiscreteUniformity fun _ => rfl
  exact metric_isM3 (ℕ → Bool)

/-- Sierpiński space on `Bool` with open sets `∅`, `{true}`, `univ`. -/
@[instance_reducible]
def sierpinskiTop : TopologicalSpace Bool where
  IsOpen s := s = ∅ ∨ s = {true} ∨ s = univ
  isOpen_univ := Or.inr (Or.inr rfl)
  isOpen_inter s t hs ht := by
    rcases hs with rfl | rfl | rfl <;> rcases ht with rfl | rfl | rfl <;> simp
  isOpen_sUnion S hS := by
    by_cases hU : univ ∈ S
    · right; right
      exact subset_antisymm (subset_univ _) (subset_sUnion_of_mem hU)
    · by_cases hT : ({true} : Set Bool) ∈ S
      · right; left
        refine subset_antisymm ?_ (subset_sUnion_of_mem hT)
        intro b hb
        rcases hb with ⟨s, hs, hbs⟩
        rcases hS s hs with rfl | rfl | rfl
        · exact hbs.elim
        · exact hbs
        · exact (hU hs).elim
      · left
        rw [sUnion_eq_empty]
        intro s hs
        rcases hS s hs with rfl | rfl | rfl
        · rfl
        · exact (hT hs).elim
        · exact (hU hs).elim

/-- Sierpiński space is not $T_1$, hence neither $M_3$ nor $M_1$. -/
example :
    ¬ @IsM3 Bool sierpinskiTop ∧ ¬ @IsM1 Bool sierpinskiTop := by
  have hnotT1 : ¬ @T1Space Bool sierpinskiTop := by
    intro h
    have hopen : @IsOpen Bool sierpinskiTop ({true}ᶜ) :=
      (@isClosed_singleton Bool sierpinskiTop h true).isOpen_compl
    change ({true}ᶜ : Set Bool) = ∅ ∨ ({true}ᶜ : Set Bool) = {true} ∨
      ({true}ᶜ : Set Bool) = univ at hopen
    rcases hopen with h1 | h1 | h1
    · have : false ∈ ({true}ᶜ : Set Bool) := by simp
      rw [h1] at this; exact this
    · have : false ∈ ({true}ᶜ : Set Bool) := by simp
      rw [h1] at this; simp at this
    · have : true ∈ ({true}ᶜ : Set Bool) := h1.symm ▸ mem_univ true
      simp at this
  exact ⟨fun h => hnotT1 h.1, fun h => hnotT1 h.1⟩

/-- Even without $T_1$, Sierpiński space admits no stratification map `S`. -/
example :
    ¬ ∃ S : Set Bool → ℕ → Set Bool,
      (∀ U, @IsOpen Bool sierpinskiTop U → ∀ n, @IsOpen Bool sierpinskiTop (S U n)) ∧
      (∀ U, @IsOpen Bool sierpinskiTop U → U = ⋃ n, S U n) ∧
      (∀ U, @IsOpen Bool sierpinskiTop U → U = ⋃ n, @closure Bool sierpinskiTop (S U n)) := by
  let _ := sierpinskiTop
  rintro ⟨S, _, hunion, hclos⟩
  have hU : IsOpen ({true} : Set Bool) := Or.inr (Or.inl rfl)
  have htrue : true ∈ ⋃ n, S {true} n := by
    rw [← hunion {true} hU]
    exact mem_singleton true
  rcases mem_iUnion.mp htrue with ⟨n, hn⟩
  have hsub : S {true} n ⊆ {true} := by
    have heq := hunion {true} hU
    intro x hx
    rw [heq]
    exact mem_iUnion.mpr ⟨n, hx⟩
  have hSn_eq : S {true} n = {true} := by
    ext b
    cases b
    · constructor
      · intro hb
        have := hsub hb
        simp at this
      · intro hb
        simp at hb
    · exact ⟨fun _ => mem_singleton true, fun _ => hn⟩
  have hcl_univ : closure ({true} : Set Bool) = univ := by
    refine eq_univ_iff_forall.mpr fun x => mem_closure_iff.mpr fun U hUo hxU => ?_
    rcases hUo with rfl | rfl | rfl
    · exact hxU.elim
    · exact ⟨true, rfl, rfl⟩
    · exact ⟨true, mem_univ true, rfl⟩
  have hfalse : false ∈ ({true} : Set Bool) := by
    rw [hclos {true} hU]
    refine mem_iUnion.mpr ⟨n, ?_⟩
    rw [hSn_eq, hcl_univ]
    exact mem_univ false
  simp at hfalse

/-- Every $M_3$ space is $T_3$ ($T_1$ and regular). -/
example (X : Type*) [TopologicalSpace X] (h : IsM3 X) : T1Space X ∧ RegularSpace X := by
  rcases h with ⟨hT1, S, hopen, hunion, hclos, _⟩
  refine ⟨hT1, ⟨fun {F x} hF hx => ?_⟩⟩
  have hxF : x ∈ Fᶜ := hx
  have hFc : IsOpen Fᶜ := hF.isOpen_compl
  have hxU : x ∈ ⋃ n, S Fᶜ n := by
    rw [← hunion Fᶜ hFc]
    exact hxF
  rcases mem_iUnion.mp hxU with ⟨n, hxn⟩
  have hcl_sub : closure (S Fᶜ n) ⊆ Fᶜ := by
    calc
      closure (S Fᶜ n) ⊆ ⋃ m, closure (S Fᶜ m) := subset_iUnion (fun m => closure (S Fᶜ m)) n
      _ = Fᶜ := (hclos Fᶜ hFc).symm
  refine ((hasBasis_nhdsSet F).disjoint_iff (nhds_basis_opens x)).mpr ?_
  refine ⟨(closure (S Fᶜ n))ᶜ, ⟨isClosed_closure.isOpen_compl, subset_compl_comm.mp hcl_sub⟩,
    S Fᶜ n, ⟨hxn, hopen Fᶜ hFc n⟩, ?_⟩
  exact disjoint_compl_left.mono_right subset_closure

end SanityChecks

/-! ## 3. Non-vacuity of `MainStatement` -/

section NonVacuity

/-- Witness that the hypotheses of `MainStatement` are satisfiable (empty space). -/
theorem nonvacuity_empty : ∃ (X : Type) (_ : TopologicalSpace X), IsM3 X :=
  ⟨Empty, inferInstance, discrete_isM3_and_isM1 Empty |>.1⟩

/-- Witness that the hypotheses of `MainStatement` are satisfiable (`ℝ`). -/
theorem nonvacuity_real : ∃ (X : Type) (_ : TopologicalSpace X), IsM3 X :=
  ⟨ℝ, inferInstance, metric_isM3 ℝ⟩

end NonVacuity

end Proj.Tests