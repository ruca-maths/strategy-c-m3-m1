import Proj.Statements.L0107

/-!
# Statement of Lemma `L-0146` (`M₃ ⇒ M₂`)

This file states `Proj.L0146.Stmt`, corresponding to ledger lemma `L-0146`:
every `M₃` topological space `(X, τ)` (with `X : Type`, per G0 decision)
1. is an `M₂` space (`Aux.L0107.IsM2 X`, i.e., `T₁`, regular, and admitting a
   `σ`-closure-preserving quasi-base),
2. admits a decreasing transitive sequence of open neighborhood assignments
   `V : ℕ → X → Set X` satisfying `[L-0129]`(1)(i)(ii), and
3. admits a `σ`-closure-preserving quasi-base `𝒬 : Set (Set X)` consisting
   of closed sets (as in `[L-0107]`(1)).
-/

namespace Proj

/-- Ledger `L-0146`: Every `M₃` topological space `X : Type` is an `M₂` space,
admits a decreasing transitive open neighborhood assignment sequence
`V : ℕ → X → Set X` satisfying `[L-0129]`(1)(i)(ii), and admits a
`σ`-closure-preserving quasi-base `𝒬` consisting of closed sets. -/
abbrev L0146.Stmt : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsM3 X →
    Aux.L0107.IsM2 X ∧
    (∃ V : ℕ → X → Set X,
      (∀ n : ℕ, ∀ x : X, IsOpen (V n x) ∧ x ∈ V n x) ∧
      (∀ n : ℕ, ∀ z z' : X,
        V (n + 1) z ⊆ V n z ∧ (z' ∈ V n z → V n z' ⊆ V n z)) ∧
      (∀ K : Set X, ∀ p : X, IsClosed K → p ∉ K →
        ∃ n : ℕ, p ∉ closure (⋃ z ∈ K, V n z))) ∧
    (∃ 𝒬 : Set (Set X),
      Aux.L0107.IsSemiBase 𝒬 ∧ IsSigmaClosurePreserving 𝒬 ∧ ∀ Q ∈ 𝒬, IsClosed Q)

/-- Nonvacuity witness: the one-point discrete space `Unit` satisfies the
hypothesis `IsM3 X` of `L0146.Stmt`. -/
example : ∃ (X : Type) (_ : TopologicalSpace X), IsM3 X := by
  let : TopologicalSpace Unit := ⊥
  have hcl : ∀ s : Set Unit, IsClosed s := fun s => isClosed_discrete s
  refine ⟨Unit, inferInstance, ⟨fun _ => hcl _⟩, fun U _ => U, ?_, fun _ _ _ _ h _ => h⟩
  intro U hU
  exact ⟨fun _ => hU, (Set.iUnion_const U).symm,
    by dsimp only; rw [(hcl U).closure_eq, Set.iUnion_const]⟩

end Proj
