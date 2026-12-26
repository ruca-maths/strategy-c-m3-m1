import Proj.Statements.L0188

/-!
# Statement of Lemma `L-0280`

This file states `Proj.L0280.Stmt`, corresponding to ledger lemma `L-0280`.

Let `(X, τ)` (with `X : Type`, per G0 decision) be an `M₃` space and `p : X`.
Let `𝒞 = ⋃ n, 𝒞seq n` where each `𝒞seq n` is a single closure-preserving family
of open sets (empty families are allowed), and suppose that for every open `O`
containing `p` there is `C ∈ 𝒞` with `p ∈ C ⊆ O`. Then `p ∈ C_CP(X)`, i.e. `p`
has a single closure-preserving open neighborhood base.

It is not assumed that every member of `𝒞` contains `p`.

`C_CP` is `Proj.Aux.L0188.CCP`, borrowed from the frozen statement file of
`L-0188`.
-/

namespace Proj

open Aux.L0188 in
/-- Ledger `L-0280`: in an `M₃` space, if a point `p` has a σ-closure-preserving
open "local network with `p` inside" (`𝒞 = ⋃ n, 𝒞seq n`, each `𝒞seq n` a
closure-preserving family of open sets, and every open `O ∋ p` admits `C ∈ 𝒞`
with `p ∈ C ⊆ O`), then `p ∈ C_CP(X)` (`Proj.Aux.L0188.CCP`). -/
abbrev L0280.Stmt : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsM3 X →
    ∀ (p : X) (𝒞seq : ℕ → Set (Set X)),
      (∀ n : ℕ, ∀ C ∈ 𝒞seq n, IsOpen C) →
      (∀ n : ℕ, IsClosurePreserving (𝒞seq n)) →
      (∀ O : Set X, IsOpen O → p ∈ O → ∃ C ∈ ⋃ n : ℕ, 𝒞seq n, p ∈ C ∧ C ⊆ O) →
      p ∈ CCP X

/-- Nonvacuity witness: the one-point discrete space `Unit` with
`𝒞seq n = {Set.univ}` and `p = ()` satisfies all hypotheses of `L0280.Stmt`. -/
example : ∃ (X : Type) (_ : TopologicalSpace X) (p : X) (𝒞seq : ℕ → Set (Set X)),
    IsM3 X ∧ (∀ n, (𝒞seq n).Nonempty) ∧ (∀ n, ∀ C ∈ 𝒞seq n, IsOpen C) ∧
      (∀ n, IsClosurePreserving (𝒞seq n)) ∧
      (∀ O : Set X, IsOpen O → p ∈ O → ∃ C ∈ ⋃ n, 𝒞seq n, p ∈ C ∧ C ⊆ O) := by
  let : TopologicalSpace Unit := ⊥
  have hcl : ∀ s : Set Unit, IsClosed s := fun s => isClosed_discrete s
  refine ⟨Unit, inferInstance, (), fun _ => {Set.univ},
    ⟨⟨fun _ => hcl _⟩, fun U _ => U, ?_, fun _ _ _ _ h _ => h⟩,
    fun _ => Set.singleton_nonempty _, fun _ _ _ => isOpen_discrete _, ?_, ?_⟩
  · intro U _
    exact ⟨fun _ => isOpen_discrete _, (Set.iUnion_const U).symm,
      by dsimp only; rw [(hcl U).closure_eq, Set.iUnion_const]⟩
  · intro _ 𝒜' _
    simp only [(hcl _).closure_eq, Set.sUnion_eq_biUnion]
  · intro O _ hp
    exact ⟨Set.univ, Set.mem_iUnion.mpr ⟨0, rfl⟩, trivial, fun _ _ => hp⟩

end Proj
