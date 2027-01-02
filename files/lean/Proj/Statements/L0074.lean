import Proj.Defs

/-!
# Statement of Lemma `L-0074` (CP Open Family for CP Closed Family Interiors)

This file states `Proj.L0074.Stmt`, corresponding to ledger lemma `L-0074`.

Let `(X, τ)` be an M₃ topological space (`X : Type`, per G0 decision; `X = ∅` allowed)
in which every point `p : X` admits a closure-preserving (CP) open neighborhood base
`𝒰(p)` (`Proj.Aux.L0074.IsCPOpenNbhdBase p 𝒰`). Then for every closure-preserving family
`ℬ : Set (Set X)` of closed sets (`ℬ = ∅` and `ℬ = {∅}` allowed), there exists a
closure-preserving family `𝒪 : Set (Set X)` of open sets such that for every `B ∈ ℬ`
and every open set `O` with `B ⊆ O`, there exists `U ∈ 𝒪` satisfying
`interior B ⊆ U ∧ U ⊆ O`.
-/

namespace Proj

namespace Aux.L0074

/-- A family `𝒰 : Set (Set X)` is a closure-preserving (CP) open neighborhood base
at `p : X` if every member of `𝒰` is open, `𝒰` is closure-preserving, every member
of `𝒰` contains `p`, and every open set `O` containing `p` includes some `U ∈ 𝒰`. -/
def IsCPOpenNbhdBase {X : Type*} [TopologicalSpace X] (p : X) (𝒰 : Set (Set X)) : Prop :=
  (∀ U ∈ 𝒰, IsOpen U) ∧
  IsClosurePreserving 𝒰 ∧
  (∀ U ∈ 𝒰, p ∈ U) ∧
  (∀ O : Set X, IsOpen O → p ∈ O → ∃ U ∈ 𝒰, U ⊆ O)

end Aux.L0074

/-- Ledger `L-0074`: In an M₃ space `X : Type` where every point `p : X` admits a
CP open neighborhood base, for every CP family `ℬ` of closed sets there exists a
CP family `𝒪` of open sets such that whenever `B ∈ ℬ`, `IsOpen O`, and `B ⊆ O`,
there exists `U ∈ 𝒪` with `interior B ⊆ U ∧ U ⊆ O`. -/
abbrev L0074.Stmt : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsM3 X →
    (∀ p : X, ∃ 𝒰 : Set (Set X), Aux.L0074.IsCPOpenNbhdBase p 𝒰) →
    ∀ ℬ : Set (Set X), (∀ B ∈ ℬ, IsClosed B) → IsClosurePreserving ℬ →
      ∃ 𝒪 : Set (Set X),
        (∀ U ∈ 𝒪, IsOpen U) ∧
        IsClosurePreserving 𝒪 ∧
        (∀ B ∈ ℬ, ∀ O : Set X, IsOpen O → B ⊆ O → ∃ U ∈ 𝒪, interior B ⊆ U ∧ U ⊆ O)

/-- Nonvacuity witness: the one-point discrete space `Unit` with `𝒰 _ = {Set.univ}` and
the nonempty family `ℬ = {Set.univ}` satisfies all hypotheses of `L0074.Stmt`. -/
example : ∃ (X : Type) (_ : TopologicalSpace X) (ℬ : Set (Set X)),
    Nonempty X ∧
    IsM3 X ∧
    (∀ p : X, ∃ 𝒰 : Set (Set X), Aux.L0074.IsCPOpenNbhdBase p 𝒰) ∧
    ℬ.Nonempty ∧
    (∀ B ∈ ℬ, IsClosed B) ∧
    IsClosurePreserving ℬ := by
  let : TopologicalSpace Unit := ⊥
  have hcl : ∀ s : Set Unit, IsClosed s := fun s => isClosed_discrete s
  have hcp : ∀ 𝒜 : Set (Set Unit), IsClosurePreserving 𝒜 := by
    intro 𝒜 𝒜' _
    simp only [IsClosed.closure_eq (hcl _), Set.sUnion_eq_biUnion]
  refine ⟨Unit, inferInstance, {Set.univ}, ⟨()⟩, ?_, ?_, Set.singleton_nonempty _, ?_, hcp _⟩
  · refine ⟨⟨fun _ => hcl _⟩, fun U _ => U, ?_, fun _ _ _ _ h _ => h⟩
    intro U hU
    exact ⟨fun _ => hU, (Set.iUnion_const U).symm,
      by dsimp only; rw [(hcl U).closure_eq, Set.iUnion_const]⟩
  · intro p
    refine ⟨{Set.univ}, ?_, hcp _, ?_, ?_⟩
    · rintro U rfl; exact isOpen_univ
    · rintro U rfl; trivial
    · intro O _ hp
      refine ⟨Set.univ, rfl, fun y _ => ?_⟩
      exact Subsingleton.elim p y ▸ hp
  · rintro B rfl; exact hcl _

end Proj
