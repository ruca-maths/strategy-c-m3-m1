import Proj.Defs

/-!
# Statement of Lemma `L-0037` (Monotone Extension Operator from Closed Subspaces in `M₃` Spaces)

This file states `Proj.L0037.Stmt`, corresponding to ledger lemma `L-0037`:
for any M₃ topological space `(X, τ)` (with `X : Type`, per G0 decision) and any
closed subset `F : Set X` with subspace topology
`τF := {V : Set X | ∃ U : Set X, IsOpen U ∧ V = U ∩ F}`, there exists a map
`κ : Set X → Set X` sending each `V ∈ τF` to an open set `κ V` (`IsOpen (κ V)`)
such that:
1. `κ V ∩ F = V` for all `V ∈ τF`;
2. `V₁ ∩ V₂ = ∅ → κ V₁ ∩ κ V₂ = ∅` for all `V₁, V₂ ∈ τF`;
3. `V₁ ⊆ V₂ → κ V₁ ⊆ κ V₂` for all `V₁, V₂ ∈ τF`.
-/

namespace Proj

/-- Ledger `L-0037`: For every M₃ topological space `X : Type` and every closed
subset `F : Set X`, there exists a map `κ : Set X → Set X` taking each
subspace-open set `V ∈ τF` to an open set `κ V` in `X` satisfying extension
(`κ V ∩ F = V`), disjointness preservation, and monotonicity. -/
abbrev L0037.Stmt : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsM3 X →
    ∀ F : Set X, IsClosed F →
      let τF : Set (Set X) := {V : Set X | ∃ U : Set X, IsOpen U ∧ V = U ∩ F}
      ∃ κ : Set X → Set X,
        (∀ V ∈ τF, IsOpen (κ V)) ∧
        (∀ V ∈ τF, κ V ∩ F = V) ∧
        (∀ V₁ ∈ τF, ∀ V₂ ∈ τF, V₁ ∩ V₂ = ∅ → κ V₁ ∩ κ V₂ = ∅) ∧
        (∀ V₁ ∈ τF, ∀ V₂ ∈ τF, V₁ ⊆ V₂ → κ V₁ ⊆ κ V₂)

/-- Nonvacuity witness: the empty space `Empty` with `F := ∅` satisfies both
`IsM3` and `IsClosed F`. -/
example : ∃ (X : Type) (_ : TopologicalSpace X) (F : Set X), IsM3 X ∧ IsClosed F :=
  ⟨Empty, inferInstance, ∅,
    ⟨inferInstance, fun _ _ => ∅,
      fun U _ => by
        have hU : U = ∅ := Set.eq_empty_of_forall_notMem fun x => x.elim
        subst hU
        exact ⟨fun _ => isOpen_empty, by simp, by simp⟩,
      fun _ _ _ _ _ _ => Set.Subset.rfl⟩,
    isClosed_empty⟩

end Proj
