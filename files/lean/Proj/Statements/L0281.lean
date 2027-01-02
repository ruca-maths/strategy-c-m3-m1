import Proj.Statements.L0188

/-!
# Statement of Lemma `L-0281`

This file defines the auxiliary predicate `Proj.Aux.L0281.IX` (matching `I_X(A)`
in ledger lemma `L-0178`) and residual kernel `Proj.Aux.L0281.RX` (matching
`R_X(X)` in ledger lemma `L-0179`), and states `Proj.L0281.Stmt`, corresponding
to ledger lemma `L-0281`.

Let `(X, τ)` (with `X : Type`, per G0 decision; `X = ∅` allowed) be an `M₃`
space (`Proj.IsM3`). With `A_H`, `K_H`, `C_CP` from `Proj.Aux.L0188`:
1. The three conditions `IsM1 X`, `CCP X = Set.univ`, and `KH X = ∅` are
   mutually equivalent.
2. `RX X = closure (KH X)`.
-/

namespace Proj

namespace Aux.L0281

/-- Ledger `L-0178`: `I_X(A)` holds if there exists a σ-closure-preserving family
`ℬ = ⋃ n, ℬseq n` of open sets in `X` (empty subfamilies allowed) such that for
every `x ∈ A` and every open set `U` containing `x`, there is `B ∈ ℬ` with
`x ∈ B` and `B ⊆ U`. -/
def IX {X : Type*} [TopologicalSpace X] (A : Set X) : Prop :=
  ∃ ℬseq : ℕ → Set (Set X),
    (∀ n, ∀ B ∈ ℬseq n, IsOpen B) ∧
    (∀ n, IsClosurePreserving (ℬseq n)) ∧
    ∀ x ∈ A, ∀ U : Set X, IsOpen U → x ∈ U → ∃ B ∈ ⋃ n : ℕ, ℬseq n, x ∈ B ∧ B ⊆ U

/-- Ledger `L-0179`: the residual kernel `R_X(X) := X \ ⋃ {W ∈ τ : I_X(W)}`. -/
def RX (X : Type*) [TopologicalSpace X] : Set X :=
  (⋃₀ {W : Set X | IsOpen W ∧ IX W})ᶜ

end Aux.L0281

open Aux.L0188 Aux.L0281 in
/-- Ledger `L-0281`: for every `M₃` space `X : Type` (`X = ∅` allowed),
(1) `IsM1 X`, `C_CP(X) = X`, and `K_H(X) = ∅` are mutually equivalent;
(2) `R_X(X) = cl_X(K_H(X))`. -/
abbrev L0281.Stmt : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsM3 X →
    ((IsM1 X ↔ CCP X = Set.univ) ∧ (CCP X = Set.univ ↔ KH X = ∅)) ∧
    RX X = closure (KH X)

/-- Nonvacuity witness: the one-point discrete space `Unit` is an `M₃` space
(satisfying the hypothesis of `L0281.Stmt`), and the empty space `Empty` is
also `M₃` (`X = ∅` is allowed). -/
example : ∃ (X : Type) (_ : TopologicalSpace X), IsM3 X ∧ Nonempty X := by
  let : TopologicalSpace Unit := ⊥
  have hcl : ∀ s : Set Unit, IsClosed s := fun s => isClosed_discrete s
  refine ⟨Unit, inferInstance,
    ⟨⟨fun _ => hcl _⟩, fun U _ => U, ?_, fun _ _ _ _ h _ => h⟩, ⟨()⟩⟩
  intro U _
  exact ⟨fun _ => isOpen_discrete _, (Set.iUnion_const U).symm,
    by dsimp only; rw [(hcl U).closure_eq, Set.iUnion_const]⟩

/-- The empty space also satisfies `IsM3`. -/
example : ∃ (X : Type) (_ : TopologicalSpace X), IsM3 X ∧ IsEmpty X := by
  let : TopologicalSpace Empty := ⊥
  refine ⟨Empty, inferInstance,
    ⟨inferInstance, fun _ _ => ∅, ?_, fun _ _ _ _ _ _ => Set.Subset.rfl⟩, inferInstance⟩
  intro U _
  have hU : U = ∅ := Set.eq_empty_of_isEmpty U
  exact ⟨fun _ => isOpen_empty, by simp [hU], by simp [hU]⟩

end Proj
