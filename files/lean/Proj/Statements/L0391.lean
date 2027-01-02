import Proj.Defs

/-!
# Statement of Lemma `L-0391`

This file states `Proj.L0391.Stmt`, corresponding to ledger lemma `L-0391`.

Let `X` be an `M₃` space (`X : Type`, per G0 decision) and `M ⊆ X` a closed set
(possibly empty or all of `X`). Then there is a map `T` from open sets to open sets
such that for all open `O, O'`:
(a) `T O ⊆ O`;
(b) `T O ∩ M = O ∩ M`;
(c) `closure (T O) \ M ⊆ O`;
(d) `O ⊆ O'` implies `T O ⊆ T O'`.

The map `τ → τ` is encoded as a total function `T : Set X → Set X` that sends open
sets to open sets; its values on non-open sets are unconstrained.

Ledger dependency: `Proj.L0013` (monotone normality of `M₃` spaces).
-/

namespace Proj

/-- Ledger `L-0391`: for a closed subset `M` of an `M₃` space `X : Type` there is a
monotone map `T` from open sets to open sets with `T O ⊆ O`, `T O ∩ M = O ∩ M` and
`closure (T O) \ M ⊆ O`. -/
abbrev L0391.Stmt : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsM3 X →
    ∀ M : Set X, IsClosed M →
      ∃ T : Set X → Set X,
        (∀ O : Set X, IsOpen O →
          IsOpen (T O) ∧
          T O ⊆ O ∧
          T O ∩ M = O ∩ M ∧
          closure (T O) \ M ⊆ O) ∧
        (∀ O O' : Set X, IsOpen O → IsOpen O' → O ⊆ O' → T O ⊆ T O')

/-- Nonvacuity witness: the one-point discrete space `Unit` is a nonempty `M₃` space,
and `M = univ` is a closed subset of it. -/
example : ∃ (X : Type) (_ : TopologicalSpace X) (_ : Nonempty X), IsM3 X ∧
    ∃ M : Set X, IsClosed M ∧ M.Nonempty := by
  let : TopologicalSpace Unit := ⊥
  have : DiscreteTopology Unit := ⟨rfl⟩
  have hcl : ∀ s : Set Unit, IsClosed s := fun s => isClosed_discrete s
  exact ⟨Unit, inferInstance, inferInstance,
    ⟨⟨fun _ => hcl _⟩, fun U _ => U,
      fun U _ => ⟨fun _ => isOpen_discrete U, (Set.iUnion_const U).symm,
        by dsimp only; rw [(hcl U).closure_eq, Set.iUnion_const]⟩,
      fun _ _ _ _ h _ => h⟩,
    Set.univ, hcl _, Set.univ_nonempty⟩

end Proj
