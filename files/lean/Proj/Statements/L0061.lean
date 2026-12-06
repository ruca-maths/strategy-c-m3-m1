import Proj.Defs

/-!
# Statement of Lemma `L-0061` (Hereditability of M₀ spaces)

This file defines `Proj.Aux.L0061.IsM0` and states `Proj.L0061.Stmt`,
corresponding to ledger lemma `L-0061`: every subspace `F` of an M₀ space `X`
(a T₃ space admitting a σ-closure-preserving open base of clopen sets) is an M₀
space, and in particular satisfies `Proj.IsM1 F` and `Proj.IsM3 F`.
-/

namespace Proj

namespace Aux.L0061

/-- An *M₀ space* is a T₃ space (`T1Space X ∧ RegularSpace X`) admitting a
σ-closure-preserving open base `ℬ` whose members are all clopen (`IsClopen B`). -/
def IsM0 (X : Type*) [TopologicalSpace X] : Prop :=
  T1Space X ∧ RegularSpace X ∧
    ∃ ℬ : Set (Set X), IsOpenBase ℬ ∧ IsSigmaClosurePreserving ℬ ∧ ∀ B ∈ ℬ, IsClopen B

end Aux.L0061

/-- Ledger `L-0061`: Every subspace `F : Set X` of an M₀ space `X : Type`
(equipped with the subspace topology) is an M₀ space, and in particular
satisfies `IsM1 F` and `IsM3 F`. -/
abbrev L0061.Stmt : Prop :=
  ∀ (X : Type) [TopologicalSpace X], Aux.L0061.IsM0 X → ∀ (F : Set X),
    Aux.L0061.IsM0 F ∧ IsM1 F ∧ IsM3 F

/-- Nonvacuity witness: `Empty` is an M₀ space and admits a subset `F : Set Empty`. -/
example : ∃ (X : Type) (_ : TopologicalSpace X) (_ : Set X), Aux.L0061.IsM0 X :=
  ⟨Empty, inferInstance, ∅, inferInstance, inferInstance, ∅,
    ⟨fun _ h => h.elim, fun x => x.elim⟩,
    ⟨fun _ => ∅, by simp, fun _ 𝒜' h𝒜' => by
      have h : 𝒜' = ∅ := Set.subset_empty_iff.mp h𝒜'
      subst h
      simp⟩,
    fun _ h => h.elim⟩

end Proj
