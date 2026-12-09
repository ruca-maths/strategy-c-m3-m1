import Proj.Defs

/-!
# Statement of Lemma `L-0107` (Closed σ-CP Quasi-Bases and Subspace Heritability of `M₂`)

This file defines the auxiliary notions `IsSemiBase` and `IsM2` in `Proj.Aux.L0107`
and states `Proj.L0107.Stmt`, corresponding to ledger lemma `L-0107`:
1. Every `M₂` space `(Z, τ_Z)` (`Z : Type`) admits a σ-closure-preserving quasi-base `𝒬`
   consisting of closed sets.
2. For every `M₂` space `Z : Type` and every subset `Y : Set Z` equipped with the
   subspace topology, `↥Y` is an `M₂` space. In particular, every subspace `↥Y` of
   an `M₁` space `X : Type` is an `M₂` space.
-/

namespace Proj

namespace Aux.L0107

/-- SPEC §2.5: A family `𝒬 : Set (Set Z)` is a *quasi-base* (semi-base) for `(Z, τ)`
if for every `z : Z` and every open set `U` with `z ∈ U`, there exists `Q ∈ 𝒬`
such that `z ∈ interior Q` and `Q ⊆ U` (note `interior Q ⊆ Q` holds unconditionally).
Members of `𝒬` are not required to be open or closed. -/
def IsSemiBase {Z : Type*} [TopologicalSpace Z] (𝒬 : Set (Set Z)) : Prop :=
  ∀ z : Z, ∀ U : Set Z, IsOpen U → z ∈ U → ∃ Q ∈ 𝒬, z ∈ interior Q ∧ Q ⊆ U

/-- SPEC §2.5: A topological space `Z` is an *M₂ space* if it is a T₃ space
(i.e., `T1Space Z` and `RegularSpace Z`) and admits a σ-closure-preserving
quasi-base. -/
def IsM2 (Z : Type*) [TopologicalSpace Z] : Prop :=
  T1Space Z ∧ RegularSpace Z ∧
    ∃ ℬ : Set (Set Z), IsSemiBase ℬ ∧ IsSigmaClosurePreserving ℬ

end Aux.L0107

/-- Ledger `L-0107`:
1. Every `M₂` space `Z : Type` admits a σ-closure-preserving quasi-base `𝒬`
   consisting of closed sets.
2. Every subspace `↥Y` (`Y : Set Z`) of an `M₂` space `Z : Type` is an `M₂` space.
   In particular, every subspace `↥Y` (`Y : Set X`) of an `M₁` space `X : Type` is
   an `M₂` space. -/
abbrev L0107.Stmt : Prop :=
  (∀ (Z : Type) [TopologicalSpace Z], Aux.L0107.IsM2 Z →
    (∃ 𝒬 : Set (Set Z),
      Aux.L0107.IsSemiBase 𝒬 ∧ IsSigmaClosurePreserving 𝒬 ∧ ∀ Q ∈ 𝒬, IsClosed Q) ∧
    (∀ Y : Set Z, Aux.L0107.IsM2 Y)) ∧
  (∀ (X : Type) [TopologicalSpace X], IsM1 X → ∀ Y : Set X, Aux.L0107.IsM2 Y)

/-- Nonvacuity witness: `Empty` is both an `M₂` space and an `M₁` space, and admits
a subset `∅ : Set Empty`. -/
example : ∃ (Z : Type) (_ : TopologicalSpace Z) (_ : Set Z),
    Aux.L0107.IsM2 Z ∧ IsM1 Z := by
  refine ⟨Empty, inferInstance, ∅, ?_, ?_⟩
  · refine ⟨inferInstance, inferInstance, ∅, fun z => z.elim,
      fun _ => ∅, by simp, fun _ 𝒜' h𝒜' => ?_⟩
    have h : 𝒜' = ∅ := Set.subset_empty_iff.mp h𝒜'
    subst h
    simp
  · refine ⟨inferInstance, inferInstance, ∅, ⟨fun _ h => h.elim, fun x => x.elim⟩,
      fun _ => ∅, by simp, fun _ 𝒜' h𝒜' => ?_⟩
    have h : 𝒜' = ∅ := Set.subset_empty_iff.mp h𝒜'
    subst h
    simp

end Proj
