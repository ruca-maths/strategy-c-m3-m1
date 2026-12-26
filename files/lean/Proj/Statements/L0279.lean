import Proj.Defs

/-!
# Statement of Lemma `L-0279`

This file states `Proj.L0279.Stmt`, corresponding to ledger lemma `L-0279`.

Let `(X, τ)` (with `X : Type`, per G0 decision) be an `M₃` space, `𝒞` a single
closure-preserving family of open sets (`𝒞 = ∅` and `∅ ∈ 𝒞` are allowed), and
`p ∈ G` with `G` open. Then there is an open set `E` with `p ∈ E ⊆ G` such that
`closure C ∩ closure E = closure (C ∩ E)` for every `C ∈ 𝒞`; moreover, for this
`E` the family `{C ∩ E : C ∈ 𝒞}` consists of open sets and is
closure-preserving.

`p ∈ C` is not assumed, and it is not claimed that `E` can be taken equal to the
given `G`.
-/

namespace Proj

/-- Ledger `L-0279`: in an `M₃` space, for a closure-preserving family `𝒞` of
open sets and a point `p` of an open set `G`, there is an open `E` with
`p ∈ E ⊆ G`, `closure C ∩ closure E = closure (C ∩ E)` for all `C ∈ 𝒞`, and
`{C ∩ E : C ∈ 𝒞}` is a closure-preserving family of open sets. -/
abbrev L0279.Stmt : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsM3 X →
    ∀ 𝒞 : Set (Set X), (∀ C ∈ 𝒞, IsOpen C) → IsClosurePreserving 𝒞 →
      ∀ (p : X) (G : Set X), IsOpen G → p ∈ G →
        ∃ E : Set X, IsOpen E ∧ p ∈ E ∧ E ⊆ G ∧
          (∀ C ∈ 𝒞, closure C ∩ closure E = closure (C ∩ E)) ∧
          (∀ D ∈ (fun C => C ∩ E) '' 𝒞, IsOpen D) ∧
          IsClosurePreserving ((fun C => C ∩ E) '' 𝒞)

/-- Nonvacuity witness: the one-point discrete space `Unit` with
`𝒞 = {Set.univ}`, `p = ()` and `G = Set.univ` satisfies all hypotheses of
`L0279.Stmt`. -/
example : ∃ (X : Type) (_ : TopologicalSpace X) (𝒞 : Set (Set X)) (p : X) (G : Set X),
    IsM3 X ∧ 𝒞.Nonempty ∧ (∀ C ∈ 𝒞, IsOpen C) ∧ IsClosurePreserving 𝒞 ∧
      IsOpen G ∧ p ∈ G := by
  let : TopologicalSpace Unit := ⊥
  have hcl : ∀ s : Set Unit, IsClosed s := fun s => isClosed_discrete s
  refine ⟨Unit, inferInstance, {Set.univ}, (), Set.univ,
    ⟨⟨fun _ => hcl _⟩, fun U _ => U, ?_, fun _ _ _ _ h _ => h⟩,
    Set.singleton_nonempty _, fun _ _ => isOpen_discrete _, ?_, isOpen_univ, trivial⟩
  · intro U _
    exact ⟨fun _ => isOpen_discrete _, (Set.iUnion_const U).symm,
      by dsimp only; rw [(hcl U).closure_eq, Set.iUnion_const]⟩
  · intro 𝒜' _
    simp only [(hcl _).closure_eq, Set.sUnion_eq_biUnion]

end Proj
