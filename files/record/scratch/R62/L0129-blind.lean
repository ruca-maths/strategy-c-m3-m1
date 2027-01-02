-- file: Defs.lean
import Mathlib.Topology.Separation.Regular

namespace Proj

def IsClosurePreserving {X : Type*} [TopologicalSpace X] (𝒜 : Set (Set X)) : Prop :=
  ∀ 𝒜' ⊆ 𝒜, closure (⋃₀ 𝒜') = ⋃ A ∈ 𝒜', closure A

def IsSigmaClosurePreserving {X : Type*} [TopologicalSpace X] (ℬ : Set (Set X)) : Prop :=
  ∃ ℬseq : ℕ → Set (Set X), ℬ = (⋃ n : ℕ, ℬseq n) ∧ ∀ n : ℕ, IsClosurePreserving (ℬseq n)

def IsOpenBase {X : Type*} [TopologicalSpace X] (ℬ : Set (Set X)) : Prop :=
  (∀ B ∈ ℬ, IsOpen B) ∧
    ∀ x : X, ∀ U : Set X, IsOpen U → x ∈ U → ∃ B ∈ ℬ, x ∈ B ∧ B ⊆ U

def IsM1 (X : Type*) [TopologicalSpace X] : Prop :=
  T1Space X ∧ RegularSpace X ∧
    ∃ ℬ : Set (Set X), IsOpenBase ℬ ∧ IsSigmaClosurePreserving ℬ

def IsM3 (X : Type*) [TopologicalSpace X] : Prop :=
  T1Space X ∧
    ∃ S : Set X → ℕ → Set X,
      (∀ U : Set X, IsOpen U →
        (∀ n : ℕ, IsOpen (S U n)) ∧
        U = (⋃ n : ℕ, S U n) ∧
        U = (⋃ n : ℕ, closure (S U n))) ∧
      (∀ U V : Set X, IsOpen U → IsOpen V → U ⊆ V → ∀ n : ℕ, S U n ⊆ S V n)

end Proj

-- file: L0074.lean
import Proj.Defs

namespace Proj

namespace Aux.L0074

def IsCPOpenNbhdBase {X : Type*} [TopologicalSpace X] (p : X) (𝒰 : Set (Set X)) : Prop :=
  (∀ U ∈ 𝒰, IsOpen U) ∧
  IsClosurePreserving 𝒰 ∧
  (∀ U ∈ 𝒰, p ∈ U) ∧
  (∀ O : Set X, IsOpen O → p ∈ O → ∃ U ∈ 𝒰, U ⊆ O)

end Aux.L0074

abbrev L0074.Stmt : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsM3 X →
    (∀ p : X, ∃ 𝒰 : Set (Set X), Aux.L0074.IsCPOpenNbhdBase p 𝒰) →
    ∀ ℬ : Set (Set X), (∀ B ∈ ℬ, IsClosed B) → IsClosurePreserving ℬ →
      ∃ 𝒪 : Set (Set X),
        (∀ U ∈ 𝒪, IsOpen U) ∧
        IsClosurePreserving 𝒪 ∧
        (∀ B ∈ ℬ, ∀ O : Set X, IsOpen O → B ⊆ O → ∃ U ∈ 𝒪, interior B ⊆ U ∧ U ⊆ O)

end Proj

-- file: L0075.lean
import Proj.Defs
import Proj.Statements.L0074

namespace Proj

namespace Aux.L0075

def IsCPClosedNbhdBase {X : Type*} [TopologicalSpace X] (M : Set X) (ℬ : Set (Set X)) : Prop :=
  (∀ B ∈ ℬ, IsClosed B) ∧
  IsClosurePreserving ℬ ∧
  (∀ B ∈ ℬ, M ⊆ interior B) ∧
  (∀ O : Set X, IsOpen O → M ⊆ O → ∃ B ∈ ℬ, B ⊆ O)

def IsSigmaCPClosedNbhdBase {X : Type*} [TopologicalSpace X]
    (M : Set X) (ℬ : Set (Set X)) : Prop :=
  (∀ B ∈ ℬ, IsClosed B) ∧
  IsSigmaClosurePreserving ℬ ∧
  (∀ B ∈ ℬ, M ⊆ interior B) ∧
  (∀ O : Set X, IsOpen O → M ⊆ O → ∃ B ∈ ℬ, B ⊆ O)

def IsCPOpenOuterBase {X : Type*} [TopologicalSpace X] (M : Set X) (𝒪 : Set (Set X)) : Prop :=
  (∀ U ∈ 𝒪, IsOpen U) ∧
  IsClosurePreserving 𝒪 ∧
  (∀ U ∈ 𝒪, M ⊆ U) ∧
  (∀ O : Set X, IsOpen O → M ⊆ O → ∃ U ∈ 𝒪, U ⊆ O)

def IsSigmaCPOpenOuterBase {X : Type*} [TopologicalSpace X]
    (M : Set X) (𝒪 : Set (Set X)) : Prop :=
  (∀ U ∈ 𝒪, IsOpen U) ∧
  IsSigmaClosurePreserving 𝒪 ∧
  (∀ U ∈ 𝒪, M ⊆ U) ∧
  (∀ O : Set X, IsOpen O → M ⊆ O → ∃ U ∈ 𝒪, U ⊆ O)

end Aux.L0075

abbrev L0075.Stmt : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsM3 X →
    (∀ p : X, ∃ 𝒰 : Set (Set X), Aux.L0074.IsCPOpenNbhdBase p 𝒰) →
    ∀ M : Set X, IsClosed M →
      ((∃ ℬ : Set (Set X), Aux.L0075.IsCPClosedNbhdBase M ℬ) →
        ∃ 𝒪 : Set (Set X), Aux.L0075.IsCPOpenOuterBase M 𝒪) ∧
      ((∃ ℬ : Set (Set X), Aux.L0075.IsSigmaCPClosedNbhdBase M ℬ) →
        ∃ 𝒪 : Set (Set X), Aux.L0075.IsSigmaCPOpenOuterBase M 𝒪)

end Proj

-- file: L0105.lean
import Proj.Defs

namespace Proj

namespace Aux.L0105

def IsSigmaCPClosedNbhdBase {X : Type*} [TopologicalSpace X]
    (M : Set X) (ℬ : Set (Set X)) : Prop :=
  (∃ ℬseq : ℕ → Set (Set X),
    ℬ = (⋃ n : ℕ, ℬseq n) ∧
    ∀ n : ℕ, IsClosurePreserving (ℬseq n) ∧ ∀ B ∈ ℬseq n, IsClosed B) ∧
  (∀ B ∈ ℬ, M ⊆ interior B) ∧
  (∀ O : Set X, IsOpen O → M ⊆ O → ∃ B ∈ ℬ, B ⊆ O)

def IsOneCPClosedNbhdBase {X : Type*} [TopologicalSpace X]
    (M : Set X) (ℬ : Set (Set X)) : Prop :=
  IsClosurePreserving ℬ ∧
  (∀ B ∈ ℬ, IsClosed B) ∧
  (∀ B ∈ ℬ, M ⊆ interior B) ∧
  (∀ O : Set X, IsOpen O → M ⊆ O → ∃ B ∈ ℬ, B ⊆ O)

def IsTransitiveOpenNbhdAssignment {X : Type*} [TopologicalSpace X]
    (M : Set X) (W : X → Set X) : Prop :=
  (∀ z : X, z ∉ M → IsOpen (W z) ∧ z ∈ W z ∧ W z ⊆ Mᶜ) ∧
  (∀ z z' : X, z ∉ M → z' ∉ M → z' ∈ W z → W z' ⊆ W z)

def IsSigmaNbhdAssignment {X : Type*} [TopologicalSpace X]
    (M : Set X) (W : ℕ → X → Set X) : Prop :=
  (∀ n : ℕ, IsTransitiveOpenNbhdAssignment M (W n)) ∧
  (∀ K : Set X, IsClosed K → K ⊆ Mᶜ →
    ∃ n : ℕ, M ∩ closure (⋃ z ∈ K, W n z) = ∅)

def IsOneNbhdAssignment {X : Type*} [TopologicalSpace X]
    (M : Set X) (W : X → Set X) : Prop :=
  IsTransitiveOpenNbhdAssignment M W ∧
  (∀ K : Set X, IsClosed K → K ⊆ Mᶜ →
    M ∩ closure (⋃ z ∈ K, W z) = ∅)

end Aux.L0105

abbrev L0105.Stmt : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (M : Set X), IsClosed M →
    ((∃ ℬ : Set (Set X), Aux.L0105.IsSigmaCPClosedNbhdBase M ℬ) ↔
      (∃ W : ℕ → X → Set X, Aux.L0105.IsSigmaNbhdAssignment M W)) ∧
    ((∃ ℬ : Set (Set X), Aux.L0105.IsOneCPClosedNbhdBase M ℬ) ↔
      (∃ W : X → Set X, Aux.L0105.IsOneNbhdAssignment M W))

end Proj

-- file: L0107.lean
import Proj.Defs

namespace Proj

namespace Aux.L0107

def IsSemiBase {Z : Type*} [TopologicalSpace Z] (𝒬 : Set (Set Z)) : Prop :=
  ∀ z : Z, ∀ U : Set Z, IsOpen U → z ∈ U → ∃ Q ∈ 𝒬, z ∈ interior Q ∧ Q ⊆ U

def IsM2 (Z : Type*) [TopologicalSpace Z] : Prop :=
  T1Space Z ∧ RegularSpace Z ∧
    ∃ ℬ : Set (Set Z), IsSemiBase ℬ ∧ IsSigmaClosurePreserving ℬ

end Aux.L0107

abbrev L0107.Stmt : Prop :=
  (∀ (Z : Type) [TopologicalSpace Z], Aux.L0107.IsM2 Z →
    (∃ 𝒬 : Set (Set Z),
      Aux.L0107.IsSemiBase 𝒬 ∧ IsSigmaClosurePreserving 𝒬 ∧ ∀ Q ∈ 𝒬, IsClosed Q) ∧
    (∀ Y : Set Z, Aux.L0107.IsM2 Y)) ∧
  (∀ (X : Type) [TopologicalSpace X], IsM1 X → ∀ Y : Set X, Aux.L0107.IsM2 Y)

end Proj

-- file: L0129.lean
import Proj.Defs
import Proj.Statements.L0074
import Proj.Statements.L0075
import Proj.Statements.L0105
import Proj.Statements.L0107

namespace Proj

namespace Aux.L0129

def IsSeparatingNbhdSeq {X : Type*} [TopologicalSpace X] (V : ℕ → X → Set X) : Prop :=
  (∀ (n : ℕ) (z : X), IsOpen (V n z) ∧ z ∈ V n z) ∧
  (∀ (n : ℕ) (z z' : X), V (n + 1) z ⊆ V n z ∧ (z' ∈ V n z → V n z' ⊆ V n z)) ∧
  (∀ K : Set X, IsClosed K → ∀ p : X, p ∉ K → ∃ n : ℕ, p ∉ closure (⋃ z ∈ K, V n z))

end Aux.L0129

abbrev L0129.Stmt : Prop :=
  ∀ (X : Type) [TopologicalSpace X],

    (T1Space X → RegularSpace X →
      (Aux.L0107.IsM2 X ↔ ∃ V : ℕ → X → Set X, Aux.L0129.IsSeparatingNbhdSeq V)) ∧

    (Aux.L0107.IsM2 X → ∀ M : Set X, IsCompact M →

      (IsClosed M ∧
        (∀ V : ℕ → X → Set X, Aux.L0129.IsSeparatingNbhdSeq V →
          Aux.L0105.IsSigmaNbhdAssignment M (fun n z => V n z ∩ Mᶜ)) ∧
        (∃ ℬ : Set (Set X), Aux.L0105.IsSigmaCPClosedNbhdBase M ℬ)) ∧

      (IsM3 X → (∀ p : X, ∃ 𝒰 : Set (Set X), Aux.L0074.IsCPOpenNbhdBase p 𝒰) →
        ∃ 𝒪 : Set (Set X), Aux.L0075.IsSigmaCPOpenOuterBase M 𝒪) ∧

      (IsM3 X → FirstCountableTopology X →
        ∃ 𝒪 : Set (Set X), Aux.L0075.IsSigmaCPOpenOuterBase M 𝒪))

end Proj

