import Proj.Defs

/-!
# Statement of Lemma `L-0029` (σ-Cushioned Pair-Base Implies `M₃`)

This file states `Proj.L0029.Stmt`, corresponding to ledger lemma `L-0029`:
any `T₁` topological space `(X, τ)` (with `X : Type`, per G0 decision) that
admits a σ-cushioned pair-base `P : ℕ → Set (Set X × Set X)`—satisfying
(i) `IsOpen p.1 ∧ p.1 ⊆ p.2` for all `n : ℕ` and `p ∈ P n`,
(ii) for every `x : X` and open `U` with `x ∈ U`, there exist `n : ℕ` and
`p ∈ P n` with `x ∈ p.1` and `p.2 ⊆ U`, and
(iii) for every `n : ℕ` and `P' ⊆ P n`,
`closure (⋃ p ∈ P', p.1) ⊆ ⋃ p ∈ P', p.2`—is an `M₃` space (`Proj.IsM3 X`).
-/

namespace Proj

/-- Ledger `L-0029`: Any `T₁` topological space `X : Type` admitting a
σ-cushioned pair-base `P : ℕ → Set (Set X × Set X)` is an `M₃` space. -/
abbrev L0029.Stmt : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T1Space X →
    (∃ P : ℕ → Set (Set X × Set X),
      (∀ n : ℕ, ∀ p ∈ P n, IsOpen p.1 ∧ p.1 ⊆ p.2) ∧
      (∀ x : X, ∀ U : Set X, IsOpen U → x ∈ U →
        ∃ n : ℕ, ∃ p ∈ P n, x ∈ p.1 ∧ p.2 ⊆ U) ∧
      (∀ n : ℕ, ∀ P' ⊆ P n,
        closure (⋃ p ∈ P', p.1) ⊆ ⋃ p ∈ P', p.2)) →
    IsM3 X

/-- Nonvacuity witness: the empty space `Empty` satisfies both `T1Space` and
the existence of a σ-cushioned pair-base `P : ℕ → Set (Set Empty × Set Empty)`. -/
example : ∃ (X : Type) (_ : TopologicalSpace X),
    T1Space X ∧
    ∃ P : ℕ → Set (Set X × Set X),
      (∀ n : ℕ, ∀ p ∈ P n, IsOpen p.1 ∧ p.1 ⊆ p.2) ∧
      (∀ x : X, ∀ U : Set X, IsOpen U → x ∈ U →
        ∃ n : ℕ, ∃ p ∈ P n, x ∈ p.1 ∧ p.2 ⊆ U) ∧
      (∀ n : ℕ, ∀ P' ⊆ P n,
        closure (⋃ p ∈ P', p.1) ⊆ ⋃ p ∈ P', p.2) :=
  ⟨Empty, inferInstance, inferInstance,
    fun _ => ∅,
    fun _ _ hp => False.elim hp,
    fun x => x.elim,
    fun _ _ _ x => x.elim⟩

end Proj
