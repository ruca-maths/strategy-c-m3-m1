import Proj.Defs

/-!
# Statement of Lemma `L-0013` (Perfect and Monotone Normality of `M₃` Spaces)

This file states `Proj.L0013.Stmt`, corresponding to ledger lemma `L-0013`:
every M₃ topological space `(X, τ)` (with `X : Type`, per G0 decision) is:
1. perfectly normal, i.e., `NormalSpace X` and every open set `U : Set X` is
   an Fσ set (a countable union `⋃ n : ℕ, F n` of closed sets `F n`); and
2. monotonically normal, i.e., there exists an operator `H : Set X → Set X → Set X`
   such that:
   - for disjoint closed sets `A, B`, `H A B` is open with `A ⊆ H A B` and
     `closure (H A B) ⊆ Bᶜ`;
   - for disjoint closed pairs `(A, B)` and `(A', B')` with `A ⊆ A'` and
     `B' ⊆ B`, we have `H A B ⊆ H A' B'`.
-/

namespace Proj

/-- Ledger `L-0013`: Every M₃ topological space `X : Type` is perfectly normal
(`NormalSpace X` and every open set is a countable union of closed sets) and
monotonically normal. -/
abbrev L0013.Stmt : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsM3 X →
    NormalSpace X ∧
    (∀ U : Set X, IsOpen U →
      ∃ F : ℕ → Set X, (∀ n : ℕ, IsClosed (F n)) ∧ U = ⋃ n : ℕ, F n) ∧
    (∃ H : Set X → Set X → Set X,
      (∀ A B : Set X, IsClosed A → IsClosed B → Disjoint A B →
        IsOpen (H A B) ∧ A ⊆ H A B ∧ closure (H A B) ⊆ Bᶜ) ∧
      (∀ A B A' B' : Set X,
        IsClosed A → IsClosed B → Disjoint A B →
        IsClosed A' → IsClosed B' → Disjoint A' B' →
        A ⊆ A' → B' ⊆ B → H A B ⊆ H A' B'))

/-- Nonvacuity witness: the empty space `Empty` satisfies the hypothesis `IsM3`. -/
example : ∃ (X : Type) (_ : TopologicalSpace X), IsM3 X :=
  ⟨Empty, inferInstance, inferInstance, fun _ _ => ∅,
    fun U _ => by
      have hU : U = ∅ := Set.eq_empty_of_forall_notMem fun x => x.elim
      subst hU
      exact ⟨fun _ => isOpen_empty, by simp, by simp⟩,
    fun _ _ _ _ _ _ => Set.Subset.rfl⟩

end Proj
