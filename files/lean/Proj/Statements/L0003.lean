import Proj.Defs

/-!
# Statement of Lemma `L-0003` (Monotone Stratification for `M₃` Spaces)

This file states `Proj.L0003.Stmt`, corresponding to ledger lemma `L-0003`:
every M₃ topological space `(X, τ)` (with `X : Type`, per G0 decision) admits
a stratification map `S' : Set X → ℕ → Set X` satisfying the M₃ conditions (i)
and (ii) together with monotonicity in `n`, namely `S' U n ⊆ S' U (n + 1)` for
every open set `U` and `n : ℕ`.
-/

namespace Proj

/-- Ledger `L-0003`: Every M₃ topological space `X : Type` admits a monotone
stratification map `S' : Set X → ℕ → Set X`. -/
abbrev L0003.Stmt : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsM3 X →
    ∃ S' : Set X → ℕ → Set X,
      (∀ U : Set X, IsOpen U →
        (∀ n : ℕ, IsOpen (S' U n)) ∧
        U = (⋃ n : ℕ, S' U n) ∧
        U = (⋃ n : ℕ, closure (S' U n))) ∧
      (∀ U V : Set X, IsOpen U → IsOpen V → U ⊆ V → ∀ n : ℕ, S' U n ⊆ S' V n) ∧
      (∀ U : Set X, IsOpen U → ∀ n : ℕ, S' U n ⊆ S' U (n + 1))

/-- Nonvacuity witness: the empty space `Empty` satisfies the hypothesis `IsM3`. -/
example : ∃ (X : Type) (_ : TopologicalSpace X), IsM3 X :=
  ⟨Empty, inferInstance, inferInstance, fun _ _ => ∅,
    fun U _ => by
      have hU : U = ∅ := Set.eq_empty_of_forall_notMem fun x => x.elim
      subst hU
      exact ⟨fun _ => isOpen_empty, by simp, by simp⟩,
    fun _ _ _ _ _ _ => Set.Subset.rfl⟩

end Proj
