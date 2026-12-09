import Proj.Statements.L0084

/-!
# Statement of Lemma `L-0086`

This file defines the auxiliary predicate `Proj.Aux.L0086.IsOpenNbhdBaseAt` and states
`Proj.L0086.Stmt`, corresponding to ledger lemma `L-0086`:
for any zero-dimensional separable metric space `X : Type`, any admissible compact family `𝒦`
on `X` (in the sense of `Aux.L0084.IsCompactFamily`), and the `C_𝒦(X, ℝ)` topology `τ` on
`C(X, ℝ)` (`Aux.L0084.IsCKTopology 𝒦 τ`), if `C(X, ℝ)` admits a σ-closure-preserving open
neighborhood base `ℬ` at the constant `0` function (`ContinuousMap.const X (0 : ℝ)`), then `ℬ`
can be written as a countable union `ℬ = ⋃ j : ℕ, 𝒞 j` of closure-preserving families `𝒞 j`
each having a common positive lower-bound radius `r j > 0`: for every `U ∈ 𝒞 j`, there exists
`L ∈ 𝒦` such that `B(0; L, r j) ⊆ U`.
-/

namespace Proj

section
open scoped Topology

namespace Aux.L0086

/-- A family `ℬ : Set (Set Z)` is an *open neighborhood base* at `z : Z` with respect to
the topology `τ` on `Z` if every `U ∈ ℬ` is `τ`-open and contains `z`, and every `τ`-open
set `W` containing `z` contains some `U ∈ ℬ`. -/
def IsOpenNbhdBaseAt {Z : Type*} (τ : TopologicalSpace Z) (z : Z)
    (ℬ : Set (Set Z)) : Prop :=
  (∀ U ∈ ℬ, IsOpen[τ] U ∧ z ∈ U) ∧
    ∀ W : Set Z, IsOpen[τ] W → z ∈ W → ∃ U ∈ ℬ, U ⊆ W

end Aux.L0086

/-- Ledger `L-0086`: For any zero-dimensional separable metric space `X : Type`, any compact
family `𝒦` containing `∅` and singletons and closed under finite unions and closed subsets,
and the `C_𝒦(X, ℝ)` topology `τ` on `C(X, ℝ)`, if `ℬ` is a σ-closure-preserving open
neighborhood base at `0` (`ContinuousMap.const X (0 : ℝ)`), then there exist
`𝒞 : ℕ → Set (Set C(X, ℝ))` and `r : ℕ → ℝ` such that `ℬ = ⋃ j : ℕ, 𝒞 j`, each `𝒞 j` is
`τ`-closure-preserving, each `r j > 0`, and for every `j : ℕ` and `U ∈ 𝒞 j` there is `L ∈ 𝒦`
with `B(0; L, r j) ⊆ U`. -/
abbrev L0086.Stmt : Prop :=
  ∀ (X : Type) [MetricSpace X], Aux.L0084.IsZeroDimSeparable X →
    ∀ (𝒦 : Set (Set X)), Aux.L0084.IsCompactFamily 𝒦 →
      ∀ (τ : TopologicalSpace C(X, ℝ)), Aux.L0084.IsCKTopology 𝒦 τ →
        ∀ (ℬ : Set (Set C(X, ℝ))),
          Aux.L0086.IsOpenNbhdBaseAt τ (ContinuousMap.const X (0 : ℝ)) ℬ →
          @IsSigmaClosurePreserving C(X, ℝ) τ ℬ →
          ∃ (𝒞 : ℕ → Set (Set C(X, ℝ))) (r : ℕ → ℝ),
            ℬ = (⋃ j : ℕ, 𝒞 j) ∧
            (∀ j : ℕ, @IsClosurePreserving C(X, ℝ) τ (𝒞 j)) ∧
            (∀ j : ℕ, 0 < r j) ∧
            (∀ j : ℕ, ∀ U ∈ 𝒞 j, ∃ L ∈ 𝒦,
              Aux.L0084.ballOn (ContinuousMap.const X (0 : ℝ)) L (r j) ⊆ U)

/-- Nonvacuity witness: the empty space `Empty` satisfies all hypotheses of `L0086.Stmt`. -/
example : ∃ (X : Type) (_ : MetricSpace X) (𝒦 : Set (Set X))
    (τ : TopologicalSpace C(X, ℝ)) (ℬ : Set (Set C(X, ℝ))),
    Aux.L0084.IsZeroDimSeparable X ∧
    Aux.L0084.IsCompactFamily 𝒦 ∧
    Aux.L0084.IsCKTopology 𝒦 τ ∧
    Aux.L0086.IsOpenNbhdBaseAt τ (ContinuousMap.const X (0 : ℝ)) ℬ ∧
    @IsSigmaClosurePreserving C(X, ℝ) τ ℬ := by
  let m0 : MetricSpace Empty :=
    MetricSpace.induced (fun x : Empty => (x.elim : ℝ)) (fun x => x.elim) inferInstance
  let m : MetricSpace Empty :=
    @MetricSpace.replaceTopology Empty inferInstance m0 (by
      refine TopologicalSpace.ext_iff.mpr fun U => ?_
      have hU : U = ∅ := Set.eq_empty_of_forall_notMem fun x _ => x.elim
      subst hU
      simp)
  refine ⟨Empty, m, Set.univ, ⊤, {Set.univ}, ?_, ?_, ?_, ?_, ?_⟩
  · refine ⟨⟨∅, Set.countable_empty, by simp [Set.ext_iff]⟩, ∅,
      ⟨fun _ h => h.elim, fun x => x.elim⟩, Set.countable_empty, fun _ h => h.elim⟩
  · refine ⟨fun K _ => ?_, Set.mem_univ _, fun x => x.elim,
      fun _ _ _ => Set.mem_univ _, fun _ _ _ _ => Set.mem_univ _⟩
    have hK : K = ∅ := Set.eq_empty_of_forall_notMem fun x _ => x.elim
    rw [hK]
    exact isCompact_empty
  · intro U
    constructor
    · intro hU f hf
      refine ⟨∅, Set.mem_univ _, 1, one_pos, fun g _ => ?_⟩
      rcases (@TopologicalSpace.isOpen_top_iff _ U).mp hU with rfl | rfl
      · exact hf.elim
      · exact Set.mem_univ g
    · intro _
      by_cases hne : U.Nonempty
      · have hUuniv : U = Set.univ := by
          ext g
          refine ⟨fun _ => Set.mem_univ g, fun _ => ?_⟩
          rcases hne with ⟨f, hf⟩
          have hfg : g = f := DFunLike.ext g f fun x => x.elim
          rwa [hfg]
        rw [hUuniv]
        exact @isOpen_univ _ ⊤
      · rw [Set.not_nonempty_iff_eq_empty.mp hne]
        exact @isOpen_empty _ ⊤
  · constructor
    · intro U hU
      rcases Set.mem_singleton_iff.mp hU with rfl
      exact ⟨@isOpen_univ _ ⊤, Set.mem_univ _⟩
    · intro W _ h0W
      refine ⟨Set.univ, Set.mem_singleton _, fun g _ => ?_⟩
      have hg0 : g = ContinuousMap.const Empty (0 : ℝ) :=
        DFunLike.ext g (ContinuousMap.const Empty (0 : ℝ)) fun x => x.elim
      rwa [hg0]
  · refine ⟨fun _ => {Set.univ}, (Set.iUnion_const _).symm, fun _ 𝒜' h𝒜' => ?_⟩
    rcases Set.subset_singleton_iff_eq.mp h𝒜' with rfl | rfl
    · simp only [Set.sUnion_empty, Set.mem_empty_iff_false, Set.iUnion_of_empty,
        Set.iUnion_empty]
      exact @closure_empty _ ⊤
    · simp only [Set.sUnion_singleton, Set.mem_singleton_iff, Set.iUnion_iUnion_eq_left]

end

end Proj
