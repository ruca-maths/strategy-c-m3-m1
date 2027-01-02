import Proj.Defs

/-!
# Statement of Lemma `L-0024` (Collectionwise Normality of `M₃` Spaces)

This file states `Proj.L0024.Stmt`, corresponding to ledger lemma `L-0024`:
every M₃ topological space `(X, τ)` (with `X : Type`, per G0 decision) is
collectionwise normal. That is, given any indexed discrete family of closed sets
`F : A → Set X` (with `A : Type`) and any indexed family of open sets
`W : A → Set X` satisfying `F α ⊆ W α` for all `α : A`, there exists an indexed
discrete family of open sets `U : A → Set X` such that `F α ⊆ U α ∧ U α ⊆ W α`
for all `α : A`.

Here discreteness of an indexed family `ℱ : A → Set X` means that for every
`z : X`, there exists an open set `O : Set X` with `z ∈ O` such that
`{α : A | (O ∩ ℱ α).Nonempty}.Subsingleton` (i.e., has cardinality at most `1`).
-/

namespace Proj

/-- Ledger `L-0024`: Every M₃ topological space `X : Type` is collectionwise
normal: for every indexed discrete family `F : A → Set X` of closed sets
(`A : Type`) and every indexed family `W : A → Set X` of open sets with
`F α ⊆ W α` for all `α`, there exists an indexed discrete family `U : A → Set X`
of open sets with `F α ⊆ U α ∧ U α ⊆ W α` for all `α`. -/
abbrev L0024.Stmt : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsM3 X →
    ∀ (A : Type) (F W : A → Set X),
      (∀ α : A, IsClosed (F α)) →
      (∀ z : X, ∃ O : Set X, IsOpen O ∧ z ∈ O ∧ {α : A | (O ∩ F α).Nonempty}.Subsingleton) →
      (∀ α : A, IsOpen (W α)) →
      (∀ α : A, F α ⊆ W α) →
      ∃ U : A → Set X,
        (∀ α : A, IsOpen (U α)) ∧
        (∀ z : X, ∃ O' : Set X, IsOpen O' ∧ z ∈ O' ∧ {α : A | (O' ∩ U α).Nonempty}.Subsingleton) ∧
        (∀ α : A, F α ⊆ U α ∧ U α ⊆ W α)

/-- Nonvacuity witness: the one-point space `Unit` with a singleton family
`F _ = W _ = Set.univ` satisfies all hypotheses of `L0024.Stmt`. -/
example : ∃ (X : Type) (_ : TopologicalSpace X) (A : Type) (F W : A → Set X),
    IsM3 X ∧
    (∀ α : A, IsClosed (F α)) ∧
    (∀ z : X, ∃ O : Set X, IsOpen O ∧ z ∈ O ∧ {α : A | (O ∩ F α).Nonempty}.Subsingleton) ∧
    (∀ α : A, IsOpen (W α)) ∧
    (∀ α : A, F α ⊆ W α) := by
  let : TopologicalSpace Unit := ⊥
  have hcl : ∀ s : Set Unit, IsClosed s := fun s => isClosed_discrete s
  refine ⟨Unit, inferInstance, Unit, fun _ => Set.univ, fun _ => Set.univ, ?_,
    fun _ => hcl _,
    fun _ => ⟨Set.univ, isOpen_univ, trivial, Set.subsingleton_of_subsingleton⟩,
    fun _ => isOpen_univ,
    fun _ => Set.Subset.rfl⟩
  refine ⟨⟨fun _ => hcl _⟩, fun U _ => U, ?_, fun _ _ _ _ h _ => h⟩
  intro U hU
  exact ⟨fun _ => hU, (Set.iUnion_const U).symm,
    by dsimp only; rw [(hcl U).closure_eq, Set.iUnion_const]⟩

end Proj
