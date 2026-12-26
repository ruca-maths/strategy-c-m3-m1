import Proj.Statements.L0188

/-!
# Statement of Lemma `L-0349`

This file states `Proj.L0349.Stmt`, corresponding to ledger lemma `L-0349`.

Let `(X, τ)` (with `X : Type`, per G0 decision; `X = ∅` allowed) be an `M₃` space.
If `X` is an `M₁` space, then `C_CP(X) = X`, and hence `K_H(X) = ∅`.

`C_CP` and `K_H` (the complement of `A_H`) are `Proj.Aux.L0188.CCP` and
`Proj.Aux.L0188.KH`, borrowed from the frozen statement file of `L-0188`.

Ledger dependency (to be used in the proof file): `Proj.L0280`.
-/

namespace Proj

open Aux.L0188 in
/-- Ledger `L-0349`: if an `M₃` space `X` is an `M₁` space, then every point of `X`
belongs to `C_CP(X)` (`Proj.Aux.L0188.CCP`), and `K_H(X)` (`Proj.Aux.L0188.KH`) is
empty. -/
abbrev L0349.Stmt : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsM3 X → IsM1 X →
    CCP X = Set.univ ∧ KH X = ∅

/-- Nonvacuity witness: the one-point discrete space `Unit` is both `M₃` and `M₁`. -/
example : ∃ (X : Type) (_ : TopologicalSpace X), Nonempty X ∧ IsM3 X ∧ IsM1 X := by
  let : TopologicalSpace Unit := ⊥
  have : DiscreteTopology Unit := ⟨rfl⟩
  have hcl : ∀ s : Set Unit, IsClosed s := fun s => isClosed_discrete s
  refine ⟨Unit, inferInstance, ⟨()⟩,
    ⟨⟨fun _ => hcl _⟩, fun U _ => U, ?_, fun _ _ _ _ h _ => h⟩,
    ⟨fun _ => hcl _⟩, inferInstance, Set.univ, ⟨fun _ _ => isOpen_discrete _, ?_⟩,
    fun _ => Set.univ, (Set.iUnion_const _).symm, ?_⟩
  · intro U _
    exact ⟨fun _ => isOpen_discrete _, (Set.iUnion_const U).symm,
      by dsimp only; rw [(hcl U).closure_eq, Set.iUnion_const]⟩
  · exact fun _ U _ hx => ⟨U, trivial, hx, subset_rfl⟩
  · intro _ 𝒜' _
    simp only [(hcl _).closure_eq, Set.sUnion_eq_biUnion]

end Proj
