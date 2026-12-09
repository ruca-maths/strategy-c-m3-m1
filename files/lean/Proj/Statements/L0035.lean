import Proj.Statements.L0023

/-!
# Statement of Lemma `L-0035` (σ-Discrete Closed Network in `M₃` Spaces)

This file states `Proj.L0035.Stmt`, corresponding to ledger lemma `L-0035`:
every M₃ topological space `(X, τ)` (with `X : Type`, per G0 decision) admits a
σ-discrete closed network `𝒩 = ⋃ r : ℕ, 𝒩seq r`, i.e., a sequence
`𝒩seq : ℕ → Set (Set X)` such that:
1. for every `r : ℕ`, `𝒩seq r` is a discrete closed family
   (`Proj.Aux.L0023.IsDiscreteClosedFamily (𝒩seq r)`: every `D ∈ 𝒩seq r` is
   closed, and every `z : X` has an open neighborhood `O` intersecting at most
   one member of `𝒩seq r`), and
2. for every `p : X` and every open set `U : Set X` with `p ∈ U`, there exist
   `r : ℕ` and `D ∈ 𝒩seq r` such that `p ∈ D` and `D ⊆ U`.
-/

namespace Proj

/-- Ledger `L-0035`: Every M₃ topological space `X : Type` admits a σ-discrete
closed network `𝒩seq : ℕ → Set (Set X)`. -/
abbrev L0035.Stmt : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsM3 X →
    ∃ 𝒩seq : ℕ → Set (Set X),
      (∀ r : ℕ, Aux.L0023.IsDiscreteClosedFamily (𝒩seq r)) ∧
      (∀ p : X, ∀ U : Set X, IsOpen U → p ∈ U →
        ∃ r : ℕ, ∃ D ∈ 𝒩seq r, p ∈ D ∧ D ⊆ U)

/-- Nonvacuity witness: the empty space `Empty` satisfies the hypothesis `IsM3`. -/
example : ∃ (X : Type) (_ : TopologicalSpace X), IsM3 X :=
  ⟨Empty, inferInstance, inferInstance, fun _ _ => ∅,
    fun U _ => by
      have hU : U = ∅ := Set.eq_empty_of_forall_notMem fun x => x.elim
      subst hU
      exact ⟨fun _ => isOpen_empty, by simp, by simp⟩,
    fun _ _ _ _ _ _ => Set.Subset.rfl⟩

end Proj
