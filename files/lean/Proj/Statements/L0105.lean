import Proj.Defs

/-!
# Statement of Lemma `L-0105` (Characterization of σ-CP and 1-CP Closed Neighborhood Bases)

This file defines the auxiliary notions in `Proj.Aux.L0105` and states `Proj.L0105.Stmt`,
corresponding to ledger lemma `L-0105`: for any topological space `(X, τ)` (`X : Type`)
and any closed subset `M ⊆ X`:
1. `M` admits a σ-CP closed neighborhood base in `X` iff there exists a sequence of
   transitive open neighborhood assignments `W : ℕ → X → Set X` on `X \ M` satisfying
   the closed-set separation condition;
2. `M` admits a 1-CP closed neighborhood base in `X` iff there exists a single
   transitive open neighborhood assignment `W : X → Set X` on `X \ M` satisfying
   the closed-set separation condition.
-/

namespace Proj

namespace Aux.L0105

/-- A family `ℬ : Set (Set X)` is a *σ-CP closed neighborhood base* of `M` in `X` if
`ℬ = ⋃ n : ℕ, ℬseq n` where each `ℬseq n` is a closure-preserving family of closed
sets, `(i)` `M ⊆ interior B` for every `B ∈ ℬ`, and `(ii)` for every open set `O`
with `M ⊆ O`, there exists `B ∈ ℬ` with `B ⊆ O`. -/
def IsSigmaCPClosedNbhdBase {X : Type*} [TopologicalSpace X]
    (M : Set X) (ℬ : Set (Set X)) : Prop :=
  (∃ ℬseq : ℕ → Set (Set X),
    ℬ = (⋃ n : ℕ, ℬseq n) ∧
    ∀ n : ℕ, IsClosurePreserving (ℬseq n) ∧ ∀ B ∈ ℬseq n, IsClosed B) ∧
  (∀ B ∈ ℬ, M ⊆ interior B) ∧
  (∀ O : Set X, IsOpen O → M ⊆ O → ∃ B ∈ ℬ, B ⊆ O)

/-- A family `ℬ : Set (Set X)` is a *1-CP closed neighborhood base* of `M` in `X` if
it is a closure-preserving family of closed sets (equivalently, a σ-CP closed
neighborhood base with `ℬ_n = ∅` for `n ≥ 1`), `(i)` `M ⊆ interior B` for every
`B ∈ ℬ`, and `(ii)` for every open set `O` with `M ⊆ O`, there exists `B ∈ ℬ` with
`B ⊆ O`. -/
def IsOneCPClosedNbhdBase {X : Type*} [TopologicalSpace X]
    (M : Set X) (ℬ : Set (Set X)) : Prop :=
  IsClosurePreserving ℬ ∧
  (∀ B ∈ ℬ, IsClosed B) ∧
  (∀ B ∈ ℬ, M ⊆ interior B) ∧
  (∀ O : Set X, IsOpen O → M ⊆ O → ∃ B ∈ ℬ, B ⊆ O)

/-- A *transitive open neighborhood assignment* on `X \ M` (`Mᶜ`) assigns to each
point `z ∉ M` an open set `W z` with `z ∈ W z ⊆ Mᶜ` such that for all `z, z' ∉ M`,
`z' ∈ W z → W z' ⊆ W z`. -/
def IsTransitiveOpenNbhdAssignment {X : Type*} [TopologicalSpace X]
    (M : Set X) (W : X → Set X) : Prop :=
  (∀ z : X, z ∉ M → IsOpen (W z) ∧ z ∈ W z ∧ W z ⊆ Mᶜ) ∧
  (∀ z z' : X, z ∉ M → z' ∉ M → z' ∈ W z → W z' ⊆ W z)

/-- Condition (B) of `L-0105` for a sequence `W : ℕ → X → Set X`: each `W n` is a
transitive open neighborhood assignment on `Mᶜ`, and for every closed set `K ⊆ Mᶜ`
(including `K = ∅`, where `⋃ z ∈ K, W n z = ∅`), there exists `n : ℕ` such that
`M ∩ closure (⋃ z ∈ K, W n z) = ∅`. -/
def IsSigmaNbhdAssignment {X : Type*} [TopologicalSpace X]
    (M : Set X) (W : ℕ → X → Set X) : Prop :=
  (∀ n : ℕ, IsTransitiveOpenNbhdAssignment M (W n)) ∧
  (∀ K : Set X, IsClosed K → K ⊆ Mᶜ →
    ∃ n : ℕ, M ∩ closure (⋃ z ∈ K, W n z) = ∅)

/-- The 1-CP counterpart of `IsSigmaNbhdAssignment` for a single assignment
`W : X → Set X`: `W` is a transitive open neighborhood assignment on `Mᶜ`, and for
every closed set `K ⊆ Mᶜ` (including `K = ∅`), `M ∩ closure (⋃ z ∈ K, W z) = ∅`. -/
def IsOneNbhdAssignment {X : Type*} [TopologicalSpace X]
    (M : Set X) (W : X → Set X) : Prop :=
  IsTransitiveOpenNbhdAssignment M W ∧
  (∀ K : Set X, IsClosed K → K ⊆ Mᶜ →
    M ∩ closure (⋃ z ∈ K, W z) = ∅)

end Aux.L0105

/-- Ledger `L-0105`: For any topological space `(X, τ)` (`X : Type`) and any closed
set `M : Set X`, `M` admits a σ-CP closed neighborhood base iff `M` admits a
sequence of transitive open neighborhood assignments on `X \ M` satisfying the
closed-set separation condition; moreover, `M` admits a 1-CP closed neighborhood
base iff `M` admits a single transitive open neighborhood assignment on `X \ M`
satisfying the closed-set separation condition. -/
abbrev L0105.Stmt : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (M : Set X), IsClosed M →
    ((∃ ℬ : Set (Set X), Aux.L0105.IsSigmaCPClosedNbhdBase M ℬ) ↔
      (∃ W : ℕ → X → Set X, Aux.L0105.IsSigmaNbhdAssignment M W)) ∧
    ((∃ ℬ : Set (Set X), Aux.L0105.IsOneCPClosedNbhdBase M ℬ) ↔
      (∃ W : X → Set X, Aux.L0105.IsOneNbhdAssignment M W))

/-- Nonvacuity witness: the empty subset of `Empty` is closed. -/
example : ∃ (X : Type) (_ : TopologicalSpace X) (M : Set X), IsClosed M :=
  ⟨Empty, inferInstance, ∅, isClosed_empty⟩

end Proj
