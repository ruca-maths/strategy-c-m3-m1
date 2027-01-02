import Proj.Statements.L0188
import Mathlib.SetTheory.Ordinal.Arithmetic

/-!
# Statement of Lemma `L-0376`

This file defines the auxiliary sets and operator in `Proj.Aux.L0376`
and states `Proj.L0376.Stmt`, corresponding to ledger lemma `L-0376`.

Let `Y : Type` (`Y = ∅` allowed) be an `M₃` space (`Proj.IsM3`).
With `A_H(Y)` from `Proj.Aux.L0188.AH`, let `I` be the set of isolated points of `Y`.
For `A : Set Y`, define
`delta A := A ∪ {p ∈ Y | ∃ E ⊆ A, p ∈ closure E ∧ closure E ⊆ E ∪ {p}}`.
By transfinite recursion on `Ordinal.{0}`, define:
- `iterA Y 0 = I`,
- `iterA Y (α + 1) = delta (iterA Y α)`,
- `iterA Y β = ⋃ γ < β, iterA Y γ` for limit ordinals `β`.

Then:
1. For every ordinal `α : Ordinal.{0}`, `iterA Y α ⊆ AH Y`.
2. If there exists an ordinal `α : Ordinal.{0}` with `iterA Y α = Set.univ`, then `IsM1 Y`.
-/

namespace Proj

namespace Aux.L0376

/-- The set of isolated points of a topological space `Y`: points `x` whose singleton `{x}`
is open. -/
def isolated (Y : Type*) [TopologicalSpace Y] : Set Y :=
  {x : Y | IsOpen ({x} : Set Y)}

/-- The transfinite expansion operator
`δ(A) := A ∪ {p ∈ Y : ∃ E ⊆ A, p ∈ cl(E) ⊆ E ∪ {p}}`. -/
def delta {Y : Type*} [TopologicalSpace Y] (A : Set Y) : Set Y :=
  A ∪ {p : Y | ∃ E : Set Y, E ⊆ A ∧ p ∈ closure E ∧ closure E ⊆ E ∪ {p}}

/-- The transfinite sequence `A_α` indexed by `α : Ordinal.{0}`:
`A_0 := isolated Y`, `A_{α + 1} := delta A_α`, and `A_β := ⋃_{γ < β} A_γ`
for limit ordinals `β`. -/
noncomputable def iterA (Y : Type*) [TopologicalSpace Y] (α : Ordinal.{0}) : Set Y :=
  Ordinal.limitRecOn (motive := fun _ => Set Y) α
    (isolated Y)
    (fun _ A => delta A)
    (fun β _ f => ⋃ (γ : Ordinal.{0}) (_ : γ < β), f γ ‹_›)

end Aux.L0376

open Aux.L0188 Aux.L0376 in
/-- Ledger `L-0376`: for every `M₃` space `Y : Type` (`Y = ∅` allowed),
(1) `A_α ⊆ A_H(Y)` for every ordinal `α : Ordinal.{0}`;
(2) if `A_α = Y` for some ordinal `α : Ordinal.{0}`, then `Y` is an `M₁` space. -/
abbrev L0376.Stmt : Prop :=
  ∀ (Y : Type) [TopologicalSpace Y], IsM3 Y →
    (∀ α : Ordinal.{0}, iterA Y α ⊆ AH Y) ∧
    ((∃ α : Ordinal.{0}, iterA Y α = Set.univ) → IsM1 Y)

/-- Nonvacuity witness: the discrete space `Bool` is a nonempty `M₃` space satisfying
`iterA Bool 0 = Set.univ`, and `iterA` satisfies the defining recursion equations. -/
example : IsM3 Bool ∧ Aux.L0376.iterA Bool 0 = Set.univ ∧
    (∀ α : Ordinal.{0}, Aux.L0376.iterA Bool (α + 1) =
      Aux.L0376.delta (Aux.L0376.iterA Bool α)) := by
  refine ⟨⟨inferInstance, fun U _ => U,
    fun U _ => ⟨fun _ => isOpen_discrete U,
      (Set.iUnion_const U).symm,
      by simp [Set.iUnion_const]⟩,
    fun _ _ _ _ hUV _ => hUV⟩, ?_, ?_⟩
  · simp [Aux.L0376.iterA, Aux.L0376.isolated, isOpen_discrete]
  · intro α
    simp [Aux.L0376.iterA]

/-- Edge-case witness: the empty space `Empty` satisfies `IsM3 Empty` and
`iterA Empty 0 = Set.univ` (`Y = ∅` is allowed). -/
example : IsM3 Empty ∧ Aux.L0376.iterA Empty 0 = Set.univ := by
  refine ⟨⟨inferInstance, fun _ _ => ∅,
    fun U _ => by
      have hU : U = ∅ := Set.eq_empty_of_isEmpty U
      subst hU
      exact ⟨fun _ => isOpen_empty, by simp, by simp⟩,
    fun _ _ _ _ _ _ => Set.Subset.rfl⟩,
    Set.eq_univ_of_forall fun x => x.elim⟩

end Proj
