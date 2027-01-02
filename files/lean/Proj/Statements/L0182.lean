import Proj.Defs

/-!
# Statement of Lemma `L-0182` (CP Closed Neighborhood Base at a Point in `M₃`)

This file states `Proj.L0182.Stmt`, corresponding to ledger lemma `L-0182`:
in every `M₃` topological space `(X, τ)` (with `X : Type`, per G0 decision;
vacuously true when `X = ∅`), every point `p : X` admits a single
closure-preserving (`Proj.IsClosurePreserving`) closed neighborhood base
`ℬ : Set (Set X)`, i.e.,
1. `∀ B ∈ ℬ, IsClosed B`,
2. `IsClosurePreserving ℬ`,
3. `∀ B ∈ ℬ, p ∈ interior B`, and
4. `∀ O : Set X, IsOpen O → p ∈ O → ∃ B ∈ ℬ, B ⊆ O`.
-/

namespace Proj

/-- Ledger `L-0182`: Every point `p` of an `M₃` topological space `X : Type`
admits a single closure-preserving closed neighborhood base `ℬ`. -/
abbrev L0182.Stmt : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsM3 X →
    ∀ p : X,
      ∃ ℬ : Set (Set X),
        (∀ B ∈ ℬ, IsClosed B) ∧
        IsClosurePreserving ℬ ∧
        (∀ B ∈ ℬ, p ∈ interior B) ∧
        (∀ O : Set X, IsOpen O → p ∈ O → ∃ B ∈ ℬ, B ⊆ O)

/-- Nonvacuity witness: the one-point discrete space `Unit` is nonempty and
satisfies `IsM3 X`, so the hypotheses of `L0182.Stmt` are non-vacuously met. -/
example : ∃ (X : Type) (_ : TopologicalSpace X), IsM3 X ∧ Nonempty X := by
  let : TopologicalSpace Unit := ⊥
  have hcl : ∀ s : Set Unit, IsClosed s := fun s => isClosed_discrete s
  refine ⟨Unit, inferInstance, ⟨⟨fun _ => hcl _⟩, fun U _ => U, ?_, fun _ _ _ _ h _ => h⟩, ⟨()⟩⟩
  intro U hU
  exact ⟨fun _ => hU, (Set.iUnion_const U).symm,
    by dsimp only; rw [(hcl U).closure_eq, Set.iUnion_const]⟩

end Proj
