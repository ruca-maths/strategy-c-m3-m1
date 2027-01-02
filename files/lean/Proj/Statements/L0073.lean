import Proj.Defs

/-!
# Statement of Lemma `L-0073` (Dense σ-Closed-Discrete Set Adapted to a CP Closed Family)

This file states `Proj.L0073.Stmt`, corresponding to ledger lemma `L-0073`.

Let `(X, τ)` be an M₃ topological space (`X : Type`, per G0 decision; `X = ∅` allowed)
and `ℬ : Set (Set X)` a closure-preserving family of closed sets (`ℬ = ∅` and, when
`X = ∅`, `ℬ = {∅}` allowed). Then there exists a sequence `D : ℕ → Set X` such that:

1. for every `n : ℕ`, `D n` is closed in `X` and discrete as a subspace
   (`IsClosed (D n) ∧ DiscreteTopology (D n)`),
2. `⋃ n : ℕ, D n` is dense in `X` (`Dense (⋃ n : ℕ, D n)`, equivalently
   `closure (⋃ n : ℕ, D n) = Set.univ`), and
3. for every `B ∈ ℬ`, `closure (B ∩ (⋃ n : ℕ, D n)) = B`.
-/

namespace Proj

/-- Ledger `L-0073`: In an M₃ space `X : Type`, for every closure-preserving family `ℬ`
of closed sets, there exists a sequence `D : ℕ → Set X` of closed discrete subspaces such
that `⋃ n : ℕ, D n` is dense in `X` and `closure (B ∩ (⋃ n : ℕ, D n)) = B` for all
`B ∈ ℬ`. -/
abbrev L0073.Stmt : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsM3 X →
    ∀ ℬ : Set (Set X), (∀ B ∈ ℬ, IsClosed B) → IsClosurePreserving ℬ →
      ∃ D : ℕ → Set X,
        (∀ n : ℕ, IsClosed (D n) ∧ DiscreteTopology (D n)) ∧
        Dense (⋃ n : ℕ, D n) ∧
        (∀ B ∈ ℬ, closure (B ∩ (⋃ n : ℕ, D n)) = B)

/-- Nonvacuity witness: the one-point discrete space `Unit` with the nonempty family
`ℬ = {Set.univ}` satisfies all hypotheses of `L0073.Stmt`. -/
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
