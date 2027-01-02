import Proj.Defs

/-!
# Statement of Lemma `L-0578` (Open Subspace and Homeomorphism Invariance of `M₁`)

This file states `Proj.L0578.Stmt`, corresponding to ledger lemma `L-0578`.

Let `(Z, τ_Z)` be a topological space in `Type` (empty spaces allowed) satisfying
`Proj.IsM1 Z`.
1. Every open subspace `U : Set Z` (with the subspace topology on `↥U`) satisfies
   `Proj.IsM1 U`.
2. For any topological space `(W, τ_W)` in `Type` (empty spaces allowed) and any
   homeomorphism `h : Z ≃ₜ W`, `Proj.IsM1 W` holds.

Ledger dependencies (used in the proof file): none.
-/

namespace Proj

/-- Ledger `L-0578`:
If a topological space `Z : Type` (empty spaces allowed) satisfies `Proj.IsM1 Z`, then:
1. every open subspace `U : Set Z` (equipped with the subspace topology) satisfies
   `Proj.IsM1 U`, and
2. for every topological space `W : Type` (empty spaces allowed) and every
   homeomorphism `h : Z ≃ₜ W`, `Proj.IsM1 W` holds. -/
abbrev L0578.Stmt : Prop :=
  ∀ (Z : Type) [TopologicalSpace Z], IsM1 Z →
    (∀ (U : Set Z), IsOpen U → IsM1 U) ∧
    (∀ (W : Type) [TopologicalSpace W], (Z ≃ₜ W) → IsM1 W)

/-- Nonvacuity witness: `Bool` with the discrete topology `⊥` is a nonempty `M₁`
space, `U := {true}` is a nonempty proper open subset of `Bool`, and
`Homeomorph.refl Bool : Bool ≃ₜ Bool` is a homeomorphism. -/
example : ∃ (Z : Type) (_ : TopologicalSpace Z) (U : Set Z)
    (W : Type) (_ : TopologicalSpace W) (_ : Z ≃ₜ W),
    Nonempty Z ∧ Nonempty U ∧ U ≠ Set.univ ∧ IsOpen U ∧ IsM1 Z := by
  let : TopologicalSpace Bool := ⊥
  have : DiscreteTopology Bool := ⟨rfl⟩
  have hM1 : IsM1 Bool := by
    refine ⟨inferInstance, inferInstance, Set.univ, ?_, ?_⟩
    · refine ⟨fun _ _ => isOpen_discrete _, fun x U _ hx => ⟨U, Set.mem_univ U, hx, Set.Subset.rfl⟩⟩
    · refine ⟨fun _ => Set.univ, (Set.iUnion_const _).symm, fun _ 𝒜' _ => ?_⟩
      rw [(isClosed_discrete (⋃₀ 𝒜')).closure_eq, Set.sUnion_eq_biUnion]
      refine Set.iUnion₂_congr fun A _ => ?_
      exact (isClosed_discrete A).closure_eq.symm
  have hneU : Nonempty ({true} : Set Bool) := ⟨⟨true, rfl⟩⟩
  have hU_ne_univ : ({true} : Set Bool) ≠ Set.univ := by
    intro h
    have : false ∈ ({true} : Set Bool) := by rw [h]; trivial
    exact Bool.false_ne_true this
  exact ⟨Bool, inferInstance, {true}, Bool, inferInstance, Homeomorph.refl Bool,
    ⟨true⟩, hneU, hU_ne_univ, isOpen_discrete _, hM1⟩

end Proj
