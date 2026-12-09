import Proj.Defs

/-!
# Statement of Lemma `L-0020` (Clopen Separation in Countable Normal Spaces)

This file states `Proj.L0020.Stmt`, corresponding to ledger lemma `L-0020`:
for any topological space `(X, τ)` (with `X : Type`, per G0 decision) whose
underlying set is countable (`∃ f : X → ℕ, Function.Injective f`) and which is
normal (for any two disjoint closed sets `C, D : Set X`, there exist disjoint
open sets `U, V : Set X` with `C ⊆ U` and `D ⊆ V`), any two disjoint closed
sets `A, B : Set X` can be separated by a clopen set `L : Set X` satisfying
`A ⊆ L` and `L ⊆ Bᶜ`.
-/

namespace Proj

/-- Ledger `L-0020`: In any countable normal topological space `X : Type`,
for any two disjoint closed sets `A, B : Set X`, there exists a clopen set
`L : Set X` such that `A ⊆ L` and `L ⊆ Bᶜ`. -/
abbrev L0020.Stmt : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    (∃ f : X → ℕ, Function.Injective f) →
    (∀ C D : Set X, IsClosed C → IsClosed D → Disjoint C D →
      ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ C ⊆ U ∧ D ⊆ V ∧ Disjoint U V) →
    ∀ A B : Set X, IsClosed A → IsClosed B → Disjoint A B →
      ∃ L : Set X, IsClopen L ∧ A ⊆ L ∧ L ⊆ Bᶜ

/-- Nonvacuity witness: the empty space `Empty` satisfies both countability and
normality hypotheses of `L0020.Stmt`. -/
example : ∃ (X : Type) (_ : TopologicalSpace X),
    (∃ f : X → ℕ, Function.Injective f) ∧
    (∀ C D : Set X, IsClosed C → IsClosed D → Disjoint C D →
      ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ C ⊆ U ∧ D ⊆ V ∧ Disjoint U V) :=
  ⟨Empty, inferInstance,
    ⟨Empty.elim, fun x => x.elim⟩,
    fun _ _ _ _ _ => ⟨∅, ∅, isOpen_empty, isOpen_empty,
      fun x => x.elim, fun x => x.elim, Set.disjoint_left.mpr fun x => x.elim⟩⟩

end Proj
