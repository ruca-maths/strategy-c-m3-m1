import Proj.Defs

/-!
# Statement of Lemma `L-0002` (`M₃ → T₃`)

This file states `Proj.L0002.Stmt`, corresponding to ledger lemma `L-0002`:
every M₃ topological space `(X, τ)` (with `X : Type`, per G0 decision) is a
T₃ space (i.e., both a T₁ space and a regular space).
-/

namespace Proj

/-- Ledger `L-0002`: Every M₃ topological space `X : Type` is a T₃ space
(i.e., `T1Space X ∧ RegularSpace X`). -/
abbrev L0002.Stmt : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsM3 X → T1Space X ∧ RegularSpace X

/-- Nonvacuity witness: the empty space `Empty` satisfies the hypothesis `IsM3`. -/
example : ∃ (X : Type) (_ : TopologicalSpace X), IsM3 X :=
  ⟨Empty, inferInstance, inferInstance, fun _ _ => ∅,
    fun U _ => by
      have hU : U = ∅ := Set.eq_empty_of_forall_notMem fun x => x.elim
      subst hU
      exact ⟨fun _ => isOpen_empty, by simp, by simp⟩,
    fun _ _ _ _ _ _ => Set.Subset.rfl⟩

end Proj
