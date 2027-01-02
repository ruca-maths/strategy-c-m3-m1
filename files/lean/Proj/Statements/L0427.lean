import Proj.Statements.L0188

/-!
# Statement of Lemma `L-0427` (`M₃` Spaces with Magnetic Open Bases)

This file states `Proj.L0427.Stmt`, corresponding to ledger lemma `L-0427`.

For a topological space `(X, τ)` and an assignment `ℬ : X → Set (Set X)`
(`ℬ x` is the family `ℬ_x`):
- `Proj.Aux.L0427.IsOpenMagneticBaseBasic ℬ` is (B1) every `B ∈ ℬ x` contains `x` and
  is open, and (B2) every open `V` containing `x` contains some `B ∈ ℬ x` with `x ∈ B`;
- `Proj.Aux.L0427.IsOpenMagneticBaseW ℬ` (type (W)) is (B1), (B2) and
  (W) `Bx ∩ By ≠ ∅ → x ∈ closure By ∨ y ∈ closure Bx`;
- `Proj.Aux.L0427.IsOpenMagneticBaseS ℬ` (type (S)) is (B1), (B2) and
  (S) `Bx ∩ By ≠ ∅ → x ∈ By ∨ y ∈ Bx`;
- `Proj.Aux.L0427.IsCPOpenNbhdBase x 𝒲` says that `𝒲` is a single closure-preserving
  open neighborhood base of `x` (the property defining `C_CP(X)` in `L-0188`).

`C_CP` is `Proj.Aux.L0188.CCP`, borrowed from the frozen statement file of `L-0188`.

The lemma states (with `X : Type`, per G0 decision; `X = ∅` allowed):
1. If an `M₃` space `X` has an open magnetic base `ℬ` of type (W), then every `ℬ x` is
   a single CP open neighborhood base of `x`, `C_CP(X) = X`, and `X` is `M₁`.
2. If an `M₃` space `X` has an open magnetic base `ℬ` of type (S), then `C_CP(X) = X`,
   `X` is `M₁`, and every subspace `Y : Set X` of `X` is `M₁`.

Ledger dependencies (used in the proof file): `L-0002`, `L-0005`, `L-0025`,
`L-0026`, `L-0035`, `L-0188`.
-/

namespace Proj

namespace Aux.L0427

/-- Conditions (B1) and (B2): for every `x`, each member of `ℬ x` is an open set
containing `x`, and every open set containing `x` includes a member of `ℬ x`
containing `x`. -/
def IsOpenMagneticBaseBasic {X : Type*} [TopologicalSpace X] (ℬ : X → Set (Set X)) : Prop :=
  (∀ x : X, ∀ B ∈ ℬ x, x ∈ B ∧ IsOpen B) ∧
  (∀ x : X, ∀ V : Set X, IsOpen V → x ∈ V → ∃ B ∈ ℬ x, x ∈ B ∧ B ⊆ V)

/-- An open magnetic base of type (W): (B1), (B2), and whenever `Bx ∈ ℬ x` and
`By ∈ ℬ y` intersect, `x ∈ closure By` or `y ∈ closure Bx`. -/
def IsOpenMagneticBaseW {X : Type*} [TopologicalSpace X] (ℬ : X → Set (Set X)) : Prop :=
  IsOpenMagneticBaseBasic ℬ ∧
  ∀ x y : X, ∀ Bx ∈ ℬ x, ∀ By ∈ ℬ y,
    (Bx ∩ By).Nonempty → x ∈ closure By ∨ y ∈ closure Bx

/-- An open magnetic base of type (S): (B1), (B2), and whenever `Bx ∈ ℬ x` and
`By ∈ ℬ y` intersect, `x ∈ By` or `y ∈ Bx`. -/
def IsOpenMagneticBaseS {X : Type*} [TopologicalSpace X] (ℬ : X → Set (Set X)) : Prop :=
  IsOpenMagneticBaseBasic ℬ ∧
  ∀ x y : X, ∀ Bx ∈ ℬ x, ∀ By ∈ ℬ y,
    (Bx ∩ By).Nonempty → x ∈ By ∨ y ∈ Bx

/-- `𝒲` is a single closure-preserving open neighborhood base of `x`: a
closure-preserving family of open sets, each containing `x`, such that every open set
containing `x` includes a member of `𝒲`. -/
def IsCPOpenNbhdBase {X : Type*} [TopologicalSpace X] (x : X) (𝒲 : Set (Set X)) : Prop :=
  (∀ W ∈ 𝒲, IsOpen W) ∧
  IsClosurePreserving 𝒲 ∧
  (∀ W ∈ 𝒲, x ∈ W) ∧
  (∀ O : Set X, IsOpen O → x ∈ O → ∃ W ∈ 𝒲, W ⊆ O)

end Aux.L0427

open Aux.L0188 Aux.L0427 in
/-- Ledger `L-0427`:
(1) if an `M₃` space `X : Type` has an open magnetic base `ℬ` of type (W), then each
`ℬ x` is a single CP open neighborhood base of `x`, `C_CP(X) = X`, and `X` is `M₁`;
(2) if an `M₃` space `X : Type` has an open magnetic base `ℬ` of type (S), then
`C_CP(X) = X`, `X` is `M₁`, and every subspace of `X` is `M₁`. -/
abbrev L0427.Stmt : Prop :=
  (∀ (X : Type) [TopologicalSpace X], IsM3 X →
    ∀ ℬ : X → Set (Set X), IsOpenMagneticBaseW ℬ →
      (∀ x : X, IsCPOpenNbhdBase x (ℬ x)) ∧ CCP X = Set.univ ∧ IsM1 X) ∧
  (∀ (X : Type) [TopologicalSpace X], IsM3 X →
    ∀ ℬ : X → Set (Set X), IsOpenMagneticBaseS ℬ →
      CCP X = Set.univ ∧ IsM1 X ∧ ∀ Y : Set X, IsM1 ↥Y)

/-- Nonvacuity witness: the one-point discrete space `Unit` is `M₃` and `ℬ x = {univ}`
is an open magnetic base of type (S) and of type (W). -/
example : ∃ (X : Type) (_ : TopologicalSpace X) (ℬ : X → Set (Set X)),
    Nonempty X ∧ IsM3 X ∧ Aux.L0427.IsOpenMagneticBaseS ℬ ∧
      Aux.L0427.IsOpenMagneticBaseW ℬ := by
  let : TopologicalSpace Unit := ⊥
  have : DiscreteTopology Unit := ⟨rfl⟩
  have hcl : ∀ s : Set Unit, IsClosed s := fun s => isClosed_discrete s
  have hM3 : IsM3 Unit := by
    refine ⟨⟨fun _ => hcl _⟩, fun U _ => U, fun U _ => ?_, fun _ _ _ _ h _ => h⟩
    exact ⟨fun _ => isOpen_discrete _, (Set.iUnion_const U).symm,
      by dsimp only; rw [(hcl U).closure_eq, Set.iUnion_const]⟩
  have hbasic : Aux.L0427.IsOpenMagneticBaseBasic (fun _ : Unit => {Set.univ}) := by
    refine ⟨fun _ B hB => ?_, fun x V _ hx => ⟨Set.univ, rfl, trivial, fun y _ => ?_⟩⟩
    · rw [Set.mem_singleton_iff.mp hB]
      exact ⟨trivial, isOpen_univ⟩
    · exact Subsingleton.elim x y ▸ hx
  refine ⟨Unit, inferInstance, fun _ => {Set.univ}, ⟨()⟩, hM3, ⟨hbasic, ?_⟩, ⟨hbasic, ?_⟩⟩
  · intro x _ _ _ By hBy _
    rw [Set.mem_singleton_iff.mp hBy]
    exact Or.inl trivial
  · intro x _ _ _ By hBy _
    rw [Set.mem_singleton_iff.mp hBy]
    exact Or.inl (subset_closure trivial)

end Proj
