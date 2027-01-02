import Proj.Statements.L0188

/-!
# Statement of Lemma `L-0286`

This file states `Proj.L0286.Stmt`, corresponding to ledger lemma `L-0286`.

Let `(X, τ)` (with `X : Type`, per G0 decision) be an `M₃` space and `p : X`.
The following are equivalent:

(i) `p ∈ A_H(X)`, i.e. there is a single closure-preserving family `𝒲` of open
sets such that `p ∈ closure W` for every `W ∈ 𝒲`, and every open `O`
containing `p` includes some `W ∈ 𝒲`;

(ii) there is a family `ℒ = ⋃ n, ℒseq n` of open sets, each `ℒseq n` a single
closure-preserving family (empty families are allowed), such that
`p ∈ closure L` for every `L ∈ ℒ`, and every open `O` containing `p` includes
some `L ∈ ℒ`.

It is not claimed that the condition `p ∈ closure L` can be dropped from (ii).

`A_H` is `Proj.Aux.L0188.AH`, borrowed from the frozen statement file of
`L-0188`.
-/

namespace Proj

open Aux.L0188 in
/-- Ledger `L-0286`: in an `M₃` space, `p ∈ A_H(X)` (`Proj.Aux.L0188.AH`) holds
if and only if there is a sequence `ℒseq` of closure-preserving families of open
sets such that every `L ∈ ⋃ n, ℒseq n` has `p ∈ closure L`, and every open
`O ∋ p` includes some `L ∈ ⋃ n, ℒseq n`. -/
abbrev L0286.Stmt : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsM3 X →
    ∀ p : X,
      p ∈ AH X ↔
        ∃ ℒseq : ℕ → Set (Set X),
          (∀ n : ℕ, ∀ L ∈ ℒseq n, IsOpen L) ∧
          (∀ n : ℕ, IsClosurePreserving (ℒseq n)) ∧
          (∀ L ∈ ⋃ n : ℕ, ℒseq n, p ∈ closure L) ∧
          (∀ O : Set X, IsOpen O → p ∈ O → ∃ L ∈ ⋃ n : ℕ, ℒseq n, L ⊆ O)

/-- Nonvacuity witness: the one-point discrete space `Unit` with `p = ()` is
`M₃`, and `ℒseq n = {Set.univ}` satisfies condition (ii) of `L0286.Stmt`. -/
example : ∃ (X : Type) (_ : TopologicalSpace X) (p : X) (ℒseq : ℕ → Set (Set X)),
    IsM3 X ∧ (∀ n, (ℒseq n).Nonempty) ∧ (∀ n, ∀ L ∈ ℒseq n, IsOpen L) ∧
      (∀ n, IsClosurePreserving (ℒseq n)) ∧
      (∀ L ∈ ⋃ n, ℒseq n, p ∈ closure L) ∧
      (∀ O : Set X, IsOpen O → p ∈ O → ∃ L ∈ ⋃ n, ℒseq n, L ⊆ O) := by
  let : TopologicalSpace Unit := ⊥
  have hcl : ∀ s : Set Unit, IsClosed s := fun s => isClosed_discrete s
  refine ⟨Unit, inferInstance, (), fun _ => {Set.univ},
    ⟨⟨fun _ => hcl _⟩, fun U _ => U, ?_, fun _ _ _ _ h _ => h⟩,
    fun _ => Set.singleton_nonempty _, fun _ _ _ => isOpen_discrete _, ?_, ?_, ?_⟩
  · intro U _
    exact ⟨fun _ => isOpen_discrete _, (Set.iUnion_const U).symm,
      by dsimp only; rw [(hcl U).closure_eq, Set.iUnion_const]⟩
  · intro _ 𝒜' _
    simp only [(hcl _).closure_eq, Set.sUnion_eq_biUnion]
  · intro L hL
    obtain ⟨_, rfl⟩ := Set.mem_iUnion.mp hL
    exact subset_closure trivial
  · intro O _ hp
    exact ⟨Set.univ, Set.mem_iUnion.mpr ⟨0, rfl⟩, fun _ _ => hp⟩

end Proj
