import Mathlib.Topology.Separation.Regular

/-!
# Definitions for Problem P1 (`M3 → M1`)

This file formalizes the topological notions required to state `MainStatement`
in `Proj/Problem.lean`, following `problem/SPEC.md` §2 and the G0 decisions (§10).
-/

namespace Proj

/-- SPEC §2.2: A family `𝒜 : Set (Set X)` is *closure-preserving* if for every
subfamily `𝒜' ⊆ 𝒜`, the closure of the union equals the union of the closures:
`closure (⋃₀ 𝒜') = ⋃ A ∈ 𝒜', closure A`. -/
def IsClosurePreserving {X : Type*} [TopologicalSpace X] (𝒜 : Set (Set X)) : Prop :=
  ∀ 𝒜' ⊆ 𝒜, closure (⋃₀ 𝒜') = ⋃ A ∈ 𝒜', closure A

/-- SPEC §2.3: A family `ℬ : Set (Set X)` is *σ-closure-preserving* if there exists
a countable sequence `ℬseq : ℕ → Set (Set X)` of closure-preserving families
(empty subfamilies allowed) whose union is `ℬ`. -/
def IsSigmaClosurePreserving {X : Type*} [TopologicalSpace X] (ℬ : Set (Set X)) : Prop :=
  ∃ ℬseq : ℕ → Set (Set X), ℬ = (⋃ n : ℕ, ℬseq n) ∧ ∀ n : ℕ, IsClosurePreserving (ℬseq n)

/-- SPEC §2.4: A family `ℬ : Set (Set X)` is an *open base* for `(X, τ)` if
(i) every member of `ℬ` is open, and
(ii) for every `x ∈ X` and every open set `U` with `x ∈ U`, there exists `B ∈ ℬ`
such that `x ∈ B` and `B ⊆ U`. -/
def IsOpenBase {X : Type*} [TopologicalSpace X] (ℬ : Set (Set X)) : Prop :=
  (∀ B ∈ ℬ, IsOpen B) ∧
    ∀ x : X, ∀ U : Set X, IsOpen U → x ∈ U → ∃ B ∈ ℬ, x ∈ B ∧ B ⊆ U

/-- SPEC §2.4 (and §2.1): A topological space `X` is an *M₁ space* if it is a
T₃ space (i.e., T₁ and regular) and admits a σ-closure-preserving open base. -/
def IsM1 (X : Type*) [TopologicalSpace X] : Prop :=
  T1Space X ∧ RegularSpace X ∧
    ∃ ℬ : Set (Set X), IsOpenBase ℬ ∧ IsSigmaClosurePreserving ℬ

/-- SPEC §2.6: A topological space `X` is an *M₃ space* (stratifiable space)
if it is a T₁ space and admits a stratification map `S : Set X → ℕ → Set X`
assigning to each open set `U` a sequence of open sets `S U n` such that
(i) `U = ⋃ n, S U n = ⋃ n, closure (S U n)` for every open `U`, and
(ii) `U ⊆ V → ∀ n, S U n ⊆ S V n` for all open sets `U, V`. -/
def IsM3 (X : Type*) [TopologicalSpace X] : Prop :=
  T1Space X ∧
    ∃ S : Set X → ℕ → Set X,
      (∀ U : Set X, IsOpen U →
        (∀ n : ℕ, IsOpen (S U n)) ∧
        U = (⋃ n : ℕ, S U n) ∧
        U = (⋃ n : ℕ, closure (S U n))) ∧
      (∀ U V : Set X, IsOpen U → IsOpen V → U ⊆ V → ∀ n : ℕ, S U n ⊆ S V n)

end Proj
