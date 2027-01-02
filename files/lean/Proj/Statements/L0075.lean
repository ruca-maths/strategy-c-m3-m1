import Proj.Defs
import Proj.Statements.L0074

/-!
# Statement of Lemma `L-0075` (From (σ-)CP Closed Neighborhood Bases to (σ-)CP Open Outer Bases)

This file states `Proj.L0075.Stmt`, corresponding to ledger lemma `L-0075`.

Let `(X, τ)` be an M₃ topological space (`X : Type`; `X = ∅` allowed) in which every point
`p : X` admits a closure-preserving (CP) open neighborhood base
(`Proj.Aux.L0074.IsCPOpenNbhdBase p 𝒰`), and let `M : Set X` be closed (`M = ∅` allowed).
1. If `M` admits a CP closed neighborhood base, then `M` admits a CP open outer base.
2. If `M` admits a σ-CP closed neighborhood base, then `M` admits a σ-CP open outer base.
-/

namespace Proj

namespace Aux.L0075

/-- A family `ℬ : Set (Set X)` is a *CP closed neighborhood base* of `M : Set X` if it is a
closure-preserving family of closed sets such that `M ⊆ interior B` for every `B ∈ ℬ`, and
every open set `O` with `M ⊆ O` includes some `B ∈ ℬ`. -/
def IsCPClosedNbhdBase {X : Type*} [TopologicalSpace X] (M : Set X) (ℬ : Set (Set X)) : Prop :=
  (∀ B ∈ ℬ, IsClosed B) ∧
  IsClosurePreserving ℬ ∧
  (∀ B ∈ ℬ, M ⊆ interior B) ∧
  (∀ O : Set X, IsOpen O → M ⊆ O → ∃ B ∈ ℬ, B ⊆ O)

/-- A family `ℬ : Set (Set X)` is a *σ-CP closed neighborhood base* of `M : Set X` if it is a
σ-closure-preserving family of closed sets such that `M ⊆ interior B` for every `B ∈ ℬ`, and
every open set `O` with `M ⊆ O` includes some `B ∈ ℬ`. -/
def IsSigmaCPClosedNbhdBase {X : Type*} [TopologicalSpace X]
    (M : Set X) (ℬ : Set (Set X)) : Prop :=
  (∀ B ∈ ℬ, IsClosed B) ∧
  IsSigmaClosurePreserving ℬ ∧
  (∀ B ∈ ℬ, M ⊆ interior B) ∧
  (∀ O : Set X, IsOpen O → M ⊆ O → ∃ B ∈ ℬ, B ⊆ O)

/-- A family `𝒪 : Set (Set X)` is a *CP open outer base* of `M : Set X` if it is a
closure-preserving family of open sets such that `M ⊆ U` for every `U ∈ 𝒪`, and every open
set `O` with `M ⊆ O` includes some `U ∈ 𝒪`. -/
def IsCPOpenOuterBase {X : Type*} [TopologicalSpace X] (M : Set X) (𝒪 : Set (Set X)) : Prop :=
  (∀ U ∈ 𝒪, IsOpen U) ∧
  IsClosurePreserving 𝒪 ∧
  (∀ U ∈ 𝒪, M ⊆ U) ∧
  (∀ O : Set X, IsOpen O → M ⊆ O → ∃ U ∈ 𝒪, U ⊆ O)

/-- A family `𝒪 : Set (Set X)` is a *σ-CP open outer base* of `M : Set X` if it is a
σ-closure-preserving family of open sets such that `M ⊆ U` for every `U ∈ 𝒪`, and every open
set `O` with `M ⊆ O` includes some `U ∈ 𝒪`. -/
def IsSigmaCPOpenOuterBase {X : Type*} [TopologicalSpace X]
    (M : Set X) (𝒪 : Set (Set X)) : Prop :=
  (∀ U ∈ 𝒪, IsOpen U) ∧
  IsSigmaClosurePreserving 𝒪 ∧
  (∀ U ∈ 𝒪, M ⊆ U) ∧
  (∀ O : Set X, IsOpen O → M ⊆ O → ∃ U ∈ 𝒪, U ⊆ O)

end Aux.L0075

/-- Ledger `L-0075`: In an M₃ space `X : Type` where every point admits a CP open
neighborhood base, let `M : Set X` be closed. If `M` admits a CP (resp. σ-CP) closed
neighborhood base, then `M` admits a CP (resp. σ-CP) open outer base. -/
abbrev L0075.Stmt : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsM3 X →
    (∀ p : X, ∃ 𝒰 : Set (Set X), Aux.L0074.IsCPOpenNbhdBase p 𝒰) →
    ∀ M : Set X, IsClosed M →
      ((∃ ℬ : Set (Set X), Aux.L0075.IsCPClosedNbhdBase M ℬ) →
        ∃ 𝒪 : Set (Set X), Aux.L0075.IsCPOpenOuterBase M 𝒪) ∧
      ((∃ ℬ : Set (Set X), Aux.L0075.IsSigmaCPClosedNbhdBase M ℬ) →
        ∃ 𝒪 : Set (Set X), Aux.L0075.IsSigmaCPOpenOuterBase M 𝒪)

/-- Nonvacuity witness: the one-point discrete space `Unit` with `M = Set.univ` satisfies all
hypotheses of `L0075.Stmt`, including both the CP and the σ-CP premise
(with `ℬ = {Set.univ}`). -/
example : ∃ (X : Type) (_ : TopologicalSpace X) (M : Set X),
    IsM3 X ∧
    (∀ p : X, ∃ 𝒰 : Set (Set X), Aux.L0074.IsCPOpenNbhdBase p 𝒰) ∧
    M.Nonempty ∧
    IsClosed M ∧
    (∃ ℬ : Set (Set X), Aux.L0075.IsCPClosedNbhdBase M ℬ) ∧
    (∃ ℬ : Set (Set X), Aux.L0075.IsSigmaCPClosedNbhdBase M ℬ) := by
  let : TopologicalSpace Unit := ⊥
  have hcl : ∀ s : Set Unit, IsClosed s := fun s => isClosed_discrete s
  have hcp : ∀ 𝒜 : Set (Set Unit), IsClosurePreserving 𝒜 := by
    intro 𝒜 𝒜' _
    simp only [IsClosed.closure_eq (hcl _), Set.sUnion_eq_biUnion]
  have hint : ∀ B ∈ ({Set.univ} : Set (Set Unit)), Set.univ ⊆ interior B := by
    rintro B rfl
    rw [interior_univ]
  have hbase : ∀ O : Set Unit, IsOpen O → Set.univ ⊆ O →
      ∃ B ∈ ({Set.univ} : Set (Set Unit)), B ⊆ O := fun O _ hO => ⟨Set.univ, rfl, hO⟩
  refine ⟨Unit, inferInstance, Set.univ, ?_, ?_, Set.univ_nonempty, hcl _,
    ⟨{Set.univ}, fun B _ => hcl B, hcp _, hint, hbase⟩,
    ⟨{Set.univ}, fun B _ => hcl B,
      ⟨fun _ => {Set.univ}, (Set.iUnion_const _).symm, fun _ => hcp _⟩, hint, hbase⟩⟩
  · refine ⟨⟨fun _ => hcl _⟩, fun U _ => U, ?_, fun _ _ _ _ h _ => h⟩
    intro U hU
    exact ⟨fun _ => hU, (Set.iUnion_const U).symm,
      by dsimp only; rw [(hcl U).closure_eq, Set.iUnion_const]⟩
  · intro p
    refine ⟨{Set.univ}, ?_, hcp _, ?_, ?_⟩
    · rintro U rfl; exact isOpen_univ
    · rintro U rfl; trivial
    · intro O _ hp
      refine ⟨Set.univ, rfl, fun y _ => ?_⟩
      exact Subsingleton.elim p y ▸ hp

end Proj
