import Proj.Defs
import Proj.Statements.L0107

/-!
# Statement of Lemma `L-0127`

`M₂ ⇒ M₃`, regular-closed σ-CP semi-base characterization of `M₁`,
and equivalence to `M₂ ⇏ M₁` (`SPEC.md` §2, §10 `Type 0` fixed),
reusing `Proj.Aux.L0107.IsSemiBase` and `Proj.Aux.L0107.IsM2`.
-/

namespace Proj

/-- Ledger `L-0127`:
(1) Every `M₂` space (`Proj.Aux.L0107.IsM2 X`) is an `M₃` space (`Proj.IsM3 X`).
(2) For any `T₃` space (`T1Space X` and `RegularSpace X`), `IsM1 X` holds iff
`X` admits a σ-CP semi-base (`Proj.Aux.L0107.IsSemiBase`) of regular-closed sets
(`closure (interior W) = W`).
(3) In `Type 0`, the existence of an `M₂` space admitting no regular-closed σ-CP
semi-base is equivalent to `∃ (X : Type) (_ : TopologicalSpace X), IsM2 X ∧ ¬ IsM1 X`,
and any such space satisfies `IsM3 X ∧ ¬ IsM1 X`. -/
abbrev L0127.Stmt : Prop :=
  (∀ (X : Type) [TopologicalSpace X], Aux.L0107.IsM2 X → IsM3 X) ∧
  (∀ (X : Type) [TopologicalSpace X], T1Space X → RegularSpace X →
    (IsM1 X ↔
      ∃ 𝒲 : Set (Set X),
        IsSigmaClosurePreserving 𝒲 ∧
        Aux.L0107.IsSemiBase 𝒲 ∧
        ∀ W ∈ 𝒲, closure (interior W) = W)) ∧
  (((∃ (X : Type) (_ : TopologicalSpace X),
      Aux.L0107.IsM2 X ∧
      ¬ (∃ 𝒲 : Set (Set X),
          IsSigmaClosurePreserving 𝒲 ∧
          Aux.L0107.IsSemiBase 𝒲 ∧
          ∀ W ∈ 𝒲, closure (interior W) = W)) ↔
    (∃ (X : Type) (_ : TopologicalSpace X), Aux.L0107.IsM2 X ∧ ¬ IsM1 X)) ∧
   (∀ (X : Type) [TopologicalSpace X], Aux.L0107.IsM2 X → ¬ IsM1 X → IsM3 X ∧ ¬ IsM1 X))

example : L0127.Stmt = L0127.Stmt := rfl

end Proj
