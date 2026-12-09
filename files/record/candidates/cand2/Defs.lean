import Mathlib.Topology.Separation.Regular

/-!
# Definitions for the $M_3 \implies M_1$ problem (SPEC §2)

This file defines the topological concepts appearing in `Proj.MainStatement`:
closure-preserving families, $\sigma$-closure-preserving families, open bases,
$M_1$ spaces, and $M_3$ (stratifiable) spaces, following `problem/SPEC.md` §2 and §10.
-/

namespace Proj

open Set

section Families

variable {X : Type*} [TopologicalSpace X]

/--
A family `𝒜 : Set (Set X)` is **closure-preserving** if for every subfamily `𝒜' ⊆ 𝒜`,
the closure of the union equals the union of the closures:
`closure (⋃₀ 𝒜') = ⋃ A ∈ 𝒜', closure A`.
Corresponds to SPEC §2.2.
-/
def IsClosurePreserving (𝒜 : Set (Set X)) : Prop :=
  ∀ 𝒜' ⊆ 𝒜, closure (⋃₀ 𝒜') = ⋃ A ∈ 𝒜', closure A

/--
A family `ℬ : Set (Set X)` is **$\sigma$-closure-preserving** if there exists a sequence
`ℬ_seq : ℕ → Set (Set X)` of closure-preserving families (empty families allowed) such that
`ℬ = ⋃ n, ℬ_seq n`.
Corresponds to SPEC §2.3 (and G0 choice A7).
-/
def IsSigmaClosurePreserving (ℬ : Set (Set X)) : Prop :=
  ∃ ℬ_seq : ℕ → Set (Set X), ℬ = ⋃ n, ℬ_seq n ∧ ∀ n, IsClosurePreserving (ℬ_seq n)

/--
A family `ℬ : Set (Set X)` is an **open base** of `X` if every `B ∈ ℬ` is open and for every
`x : X` and open set `U` with `x ∈ U`, there exists `B ∈ ℬ` with `x ∈ B` and `B ⊆ U`.
Corresponds to SPEC §2.4 (open base).
-/
def IsOpenBase (ℬ : Set (Set X)) : Prop :=
  (∀ B ∈ ℬ, IsOpen B) ∧
  (∀ x : X, ∀ U : Set X, IsOpen U → x ∈ U → ∃ B ∈ ℬ, x ∈ B ∧ B ⊆ U)

end Families

section Spaces

/--
A topological space `X` is an **$M_1$ space** if it is $T_3$ (i.e., $T_1$ and regular) and
admits a $\sigma$-closure-preserving open base.
Corresponds to SPEC §2.1 ($T_1$, regular, $T_3$) and §2.4 ($M_1$).
-/
def IsM1 (X : Type*) [TopologicalSpace X] : Prop :=
  T1Space X ∧ RegularSpace X ∧
    ∃ ℬ : Set (Set X), IsOpenBase ℬ ∧ IsSigmaClosurePreserving ℬ

/--
A topological space `X` is an **$M_3$ space** (stratifiable space) if it is $T_1$ and there exists
a map `S : Set X → ℕ → Set X` assigning to each open set `U` a sequence of open sets `S U n`
such that:
1. for every open set `U`, `U = ⋃ n, S U n` and `U = ⋃ n, closure (S U n)`;
2. for all open sets `U, V` with `U ⊆ V`, `S U n ⊆ S V n` for all `n : ℕ`.
Corresponds to SPEC §2.6 ($M_3$) and G0 choices A3, A4, A5.
-/
def IsM3 (X : Type*) [TopologicalSpace X] : Prop :=
  T1Space X ∧
    ∃ S : Set X → ℕ → Set X,
      (∀ U, IsOpen U → ∀ n, IsOpen (S U n)) ∧
      (∀ U, IsOpen U → U = ⋃ n, S U n) ∧
      (∀ U, IsOpen U → U = ⋃ n, closure (S U n)) ∧
      (∀ U V, IsOpen U → IsOpen V → U ⊆ V → ∀ n, S U n ⊆ S V n)

end Spaces

end Proj