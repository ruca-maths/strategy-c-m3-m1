import Proj.Defs

/-!
# Statement of Lemma `L-0027`

Conditional hereditary M₁ property under boundary preservation of a σ-CP open base,
with open and dense subspaces as corollaries (no prior ledger dependencies).
-/

namespace Proj

/-- Ledger `L-0027`: If `(X, τ)` is an `M₁` space and `F ⊆ X` satisfies the boundary
preservation condition `closure B ∩ F ⊆ closure_F (B ∩ F)` for some σ-CP open base `ℬ`
of `X`, then the subspace `(↥F, τ_F)` is `M₁`. In particular, every open subspace and
every dense subspace of an `M₁` space is `M₁`. -/
abbrev L0027.Stmt : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (F : Set X),
    (IsM1 X →
      (∃ ℬ : Set (Set X),
        IsOpenBase ℬ ∧ IsSigmaClosurePreserving ℬ ∧
        ∀ B ∈ ℬ,
          closure B ∩ F ⊆ Subtype.val '' closure ((Subtype.val ⁻¹' B) : Set F)) →
      IsM1 (↥F)) ∧
    (IsM1 X → IsOpen F → IsM1 (↥F)) ∧
    (IsM1 X → Dense F → IsM1 (↥F))

example : L0027.Stmt = L0027.Stmt := rfl

end Proj
