import Proj.Defs

/-!
# Statement of Lemma `L-0009`

This file states `Proj.L0009.Stmt`, corresponding to ledger lemma `L-0009`.

Let `(X, τ)` (with `X : Type`, per G0 decision; `X = ∅` allowed) be a topological space and
`𝒬 : Set (Set X)` a closure-preserving family of regular closed sets, i.e. every `Q ∈ 𝒬`
satisfies `Q = closure (interior Q)`. Then `{interior Q : Q ∈ 𝒬}` (`interior '' 𝒬`) is a
closure-preserving family of open sets.

Ledger dependencies: none.
-/

namespace Proj

/-- Ledger `L-0009`: if `𝒬` is a closure-preserving family of regular closed sets
(`Q = closure (interior Q)` for every `Q ∈ 𝒬`), then the family `interior '' 𝒬` of the
interiors of its members consists of open sets and is closure-preserving. -/
abbrev L0009.Stmt : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (𝒬 : Set (Set X)),
    (∀ Q ∈ 𝒬, Q = closure (interior Q)) → IsClosurePreserving 𝒬 →
      (∀ A ∈ interior '' 𝒬, IsOpen A) ∧ IsClosurePreserving (interior '' 𝒬)

/-- Nonvacuity witness: on the one-point discrete space `Unit`, the family `{univ}` is a
nonempty closure-preserving family of regular closed sets. -/
example : ∃ (X : Type) (_ : TopologicalSpace X) (𝒬 : Set (Set X)),
    𝒬.Nonempty ∧ (∀ Q ∈ 𝒬, Q.Nonempty ∧ Q = closure (interior Q)) ∧
      IsClosurePreserving 𝒬 := by
  let : TopologicalSpace Unit := ⊥
  have : DiscreteTopology Unit := ⟨rfl⟩
  have hcl : ∀ s : Set Unit, closure s = s := fun s => (isClosed_discrete s).closure_eq
  refine ⟨Unit, inferInstance, {Set.univ}, Set.singleton_nonempty _, ?_, ?_⟩
  · rintro Q rfl
    exact ⟨Set.univ_nonempty, by rw [interior_univ, closure_univ]⟩
  · intro 𝒜' _
    simp only [hcl, Set.sUnion_eq_biUnion]

end Proj
