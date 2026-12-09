import Proj.Defs

/-!
# Statement of Lemma `L-0005` (Hereditary Property of `M₃` Spaces)

This file states `Proj.L0005.Stmt`, corresponding to ledger lemma `L-0005`:
for every M₃ topological space `(X, τ)` (with `X : Type`, per G0 decision) and
every subset `Y : Set X`, the subspace `↥Y` equipped with the subspace topology
(`Subtype.instTopologicalSpace`) is also an M₃ space (`Proj.IsM3 Y`).
-/

namespace Proj

/-- Ledger `L-0005`: Every subspace `Y : Set X` (equipped with the subspace
topology `Subtype.instTopologicalSpace`) of an M₃ space `X : Type` is an M₃ space. -/
abbrev L0005.Stmt : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (Y : Set X), IsM3 X → IsM3 Y

/-- Nonvacuity witness: there exist a topological space `X : Type` and a subset
`Y : Set X` satisfying the hypothesis `IsM3 X` (e.g., `Empty` with `∅`). -/
example : ∃ (X : Type) (_ : TopologicalSpace X) (_ : Set X), IsM3 X :=
  ⟨Empty, inferInstance, ∅, inferInstance, fun _ _ => ∅,
    fun U _ => by
      have hU : U = ∅ := Set.eq_empty_of_forall_notMem fun x => x.elim
      subst hU
      exact ⟨fun _ => isOpen_empty, by simp, by simp⟩,
    fun _ _ _ _ _ _ => Set.Subset.rfl⟩

end Proj
