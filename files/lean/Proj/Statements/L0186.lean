import Proj.Defs

/-!
# Statement of Lemma `L-0186` (Relatively Dense σ-Closed-Discrete Subsets)

This file states `Proj.L0186.Stmt`, corresponding to ledger lemma `L-0186`.

Let `(X, τ)` be an M₃ topological space (`X : Type`, per G0 decision; `X = ∅` allowed),
`ℬ : Set (Set X)` a single closure-preserving family of closed sets (`ℬ = ∅` and, when
`X = ∅`, `ℬ = {∅}` allowed), and `S : Set X` an arbitrary subset. Then there is a sequence
`D : ℕ → Set X` such that

1. every `D k` is closed in `X` and discrete as a subspace,
2. `(⋃ k, D k) ⊆ S`, and
3. `closure (B ∩ ⋃ k, D k) = closure (B ∩ S)` for every `B ∈ ℬ`.

The sequence `D` is chosen after `ℬ` and `S`, and is the same for all `B ∈ ℬ`.
-/

namespace Proj

/-- Ledger `L-0186`: in an M₃ space `X : Type`, for every closure-preserving family `ℬ`
of closed sets and every `S : Set X`, there are closed discrete sets `D k` (`k : ℕ`)
with `⋃ k, D k ⊆ S` and `closure (B ∩ ⋃ k, D k) = closure (B ∩ S)` for all `B ∈ ℬ`. -/
abbrev L0186.Stmt : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsM3 X →
    ∀ ℬ : Set (Set X), (∀ B ∈ ℬ, IsClosed B) → IsClosurePreserving ℬ →
      ∀ S : Set X,
        ∃ D : ℕ → Set X,
          (∀ k : ℕ, IsClosed (D k) ∧ DiscreteTopology (D k)) ∧
          (⋃ k : ℕ, D k) ⊆ S ∧
          (∀ B ∈ ℬ, closure (B ∩ ⋃ k : ℕ, D k) = closure (B ∩ S))

/-- Nonvacuity witness: the one-point discrete space `Unit` with the nonempty family
`ℬ = {Set.univ}` satisfies all hypotheses of `L0186.Stmt` (`S` is arbitrary). -/
example : ∃ (X : Type) (_ : TopologicalSpace X) (ℬ : Set (Set X)),
    IsM3 X ∧ ℬ.Nonempty ∧ (∀ B ∈ ℬ, IsClosed B) ∧ IsClosurePreserving ℬ := by
  let : TopologicalSpace Unit := ⊥
  have hcl : ∀ s : Set Unit, IsClosed s := fun s => isClosed_discrete s
  refine ⟨Unit, inferInstance, {Set.univ}, ?_, Set.singleton_nonempty _, ?_, ?_⟩
  · refine ⟨⟨fun _ => hcl _⟩, fun U _ => U, ?_, fun _ _ _ _ h _ => h⟩
    intro U hU
    exact ⟨fun _ => hU, (Set.iUnion_const U).symm,
      by dsimp only; rw [(hcl U).closure_eq, Set.iUnion_const]⟩
  · rintro B rfl
    exact hcl _
  · intro 𝒜' _
    simp only [IsClosed.closure_eq (hcl _), Set.sUnion_eq_biUnion]

end Proj
