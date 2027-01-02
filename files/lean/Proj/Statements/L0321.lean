import Proj.Statements.L0188

/-!
# Statement of Lemma `L-0321`

This file states `Proj.L0321.Stmt`, corresponding to ledger lemma `L-0321`.

Let `Y` be a topological space (`Y : Type`, per G0 decision; no separation axiom is
assumed), let `M ⊆ Y` be a subspace such that every point of `Y \ M` is an isolated
point of `Y`, and let `r : Y → M` be a continuous map with `r|_M = id_M`.
Then `A_H(M) ⊆ A_H(Y)`.

`A_H` is `Proj.Aux.L0188.AH`, borrowed from the frozen statement file of `L-0188`.
`A_H(M)` is formed in the subspace `↥M` and embedded into `Y` via `Subtype.val`.

Ledger dependency: `L-0188` (only for the definition of `A_H`).
-/

namespace Proj

open Aux.L0188 in
/-- Ledger `L-0321`: let `Y` be an arbitrary topological space and `M ⊆ Y` a subset such
that `{y}` is open in `Y` for every `y ∉ M`. If `r : Y → ↥M` is continuous and `r m = m`
for every `m : ↥M`, then the image in `Y` of `A_H(↥M)` is contained in `A_H(Y)`
(`Proj.Aux.L0188.AH`). -/
abbrev L0321.Stmt : Prop :=
  ∀ (Y : Type) [TopologicalSpace Y] (M : Set Y),
    (∀ y : Y, y ∉ M → IsOpen ({y} : Set Y)) →
    ∀ r : Y → ↥M, Continuous r → (∀ m : ↥M, r (m : Y) = m) →
      Subtype.val '' AH ↥M ⊆ AH Y

/-- Nonvacuity witness: in the discrete space `Bool`, the proper subset `M = {true}` with
the constant map `r` satisfies all hypotheses of `L0321.Stmt`, and `A_H(↥M)` is
nonempty. -/
example : ∃ (Y : Type) (_ : TopologicalSpace Y) (M : Set Y) (r : Y → ↥M),
    (∃ y : Y, y ∉ M) ∧ (∀ y : Y, y ∉ M → IsOpen ({y} : Set Y)) ∧
      Continuous r ∧ (∀ m : ↥M, r (m : Y) = m) ∧ (Aux.L0188.AH ↥M).Nonempty := by
  refine ⟨Bool, inferInstance, {true}, fun _ => ⟨true, rfl⟩, ⟨false, by simp⟩,
    fun _ _ => isOpen_discrete _, continuous_const, fun m => Subtype.ext m.property.symm,
    ⟨true, rfl⟩, {Set.univ}, ?_, ?_, ?_, ?_⟩
  · rintro _ rfl; exact isOpen_univ
  · intro 𝒜' h
    rcases Set.subset_singleton_iff_eq.mp h with rfl | rfl <;> simp
  · rintro _ rfl; exact subset_closure trivial
  · intro O _ hO
    exact ⟨Set.univ, rfl, fun x _ => (Subtype.ext x.property : x = ⟨true, rfl⟩) ▸ hO⟩

end Proj
