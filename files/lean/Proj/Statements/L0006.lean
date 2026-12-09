import Proj.Defs

/-!
# Statement of Lemma `L-0006` (`M₁ → M₃`)

This file states `Proj.L0006.Stmt`, corresponding to ledger lemma `L-0006`:
every M₁ topological space `(X, τ)` (with `X : Type`, per G0 decision) is an
M₃ space.
-/

namespace Proj

/-- Ledger `L-0006`: Every M₁ topological space `X : Type` is an M₃ space. -/
abbrev L0006.Stmt : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsM1 X → IsM3 X

/-- Nonvacuity witness: the empty space `Empty` satisfies the hypothesis `IsM1`. -/
example : ∃ (X : Type) (_ : TopologicalSpace X), IsM1 X :=
  ⟨Empty, inferInstance, inferInstance, inferInstance, ∅,
    ⟨fun _ h => h.elim, fun x => x.elim⟩,
    ⟨fun _ => ∅, by simp, fun _ 𝒜' h𝒜' => by
      have h : 𝒜' = ∅ := Set.subset_empty_iff.mp h𝒜'
      subst h
      simp⟩⟩

end Proj
