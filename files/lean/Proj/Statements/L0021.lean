import Proj.Defs

/-!
# Statement of Lemma `L-0021` (Countable `M₃` Spaces Are `M₁`)

This file states `Proj.L0021.Stmt`, corresponding to ledger lemma `L-0021`:
every M₃ topological space `(X, τ)` (with `X : Type`, per G0 decision) whose
underlying set is countable (`∃ f : X → ℕ, Function.Injective f`) admits a
σ-closure-preserving open base `⋃ n : ℕ, ℬ n` consisting of clopen sets, and
therefore is an M₁ space (`Proj.IsM1 X`).
-/

namespace Proj

/-- Ledger `L-0021`: Every countable M₃ topological space `X : Type` admits a
σ-closure-preserving open base `⋃ n : ℕ, ℬ n` consisting of clopen sets, and
therefore is an M₁ space. -/
abbrev L0021.Stmt : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsM3 X →
    (∃ f : X → ℕ, Function.Injective f) →
    (∃ ℬ : ℕ → Set (Set X),
      (∀ n : ℕ, ∀ A ∈ ℬ n, IsClopen A) ∧
      (∀ n : ℕ, IsClosurePreserving (ℬ n)) ∧
      IsOpenBase (⋃ n : ℕ, ℬ n)) ∧
    IsM1 X

/-- Nonvacuity witness: the empty space `Empty` satisfies both the `M₃` and
countability hypotheses of `L0021.Stmt`. -/
example : ∃ (X : Type) (_ : TopologicalSpace X),
    IsM3 X ∧ (∃ f : X → ℕ, Function.Injective f) :=
  ⟨Empty, inferInstance,
    ⟨inferInstance, fun _ _ => ∅,
      fun U _ => by
        have hU : U = ∅ := Set.eq_empty_of_forall_notMem fun x => x.elim
        subst hU
        exact ⟨fun _ => isOpen_empty, by simp, by simp⟩,
      fun _ _ _ _ _ _ => Set.Subset.rfl⟩,
    ⟨Empty.elim, fun x => x.elim⟩⟩

end Proj
