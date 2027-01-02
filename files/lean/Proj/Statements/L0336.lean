import Proj.Defs
import Mathlib.Topology.Defs.Sequences

/-!
# Statement of Lemma `L-0336` (Discrete Decomposition of `X \ T_s(X)` in `M₃` Spaces)

This file defines `Proj.Aux.L0336.{Ts, Omega, IsSigmaDiscrete}` and states
`Proj.L0336.Stmt`, corresponding to ledger lemma `L-0336`.

Let `(X, τ)` be an `M₃` topological space (`Proj.IsM3`, `X : Type` per G0 decision;
`X = ∅` allowed). Define
- `T_s(X) := {y ∈ X | ∃ x : ℕ → X, (∀ n, x n ≠ y) ∧ x n → y}`,
- for a closed-set neighborhood operator `G : Set X → ℕ → Set X` satisfying the four
  conditions of `[L-0007]` (with `g(n, x) := G({x}, n)` from `[L-0034]`),
  `Ω_n := {y ∈ X | ∀ x ∈ X \ {y}, y ∉ g(n, x)}`.

Then:
1. each `Ω_n` is discrete in the subspace topology (`DiscreteTopology ↥(Ω_n)`),
2. `X \ T_s(X) ⊆ ⋃ n : ℕ, Ω_n`, and
3. in particular, `X \ T_s(X)` is σ-discrete (a union of at most countably many sets
   that are discrete in the subspace topology).

Ledger dependencies (to be used in the proof file): `Proj.L0007`, `Proj.L0034`.
-/

namespace Proj

namespace Aux.L0336

/-- The set `T_s(X)` of points `y : X` that are the limit of some sequence
`(x_n)_{n ∈ ℕ}` in `X \ {y}`. -/
def Ts (X : Type*) [TopologicalSpace X] : Set X :=
  {y : X | ∃ x : ℕ → X, (∀ n : ℕ, x n ≠ y) ∧ Filter.Tendsto x Filter.atTop (nhds y)}

/-- Given `G : Set X → ℕ → Set X` (with `g(n, x) := G {x} n`) and `n : ℕ`,
`Ω_n := {y ∈ X | ∀ x ∈ X \ {y}, y ∉ G {x} n}`. -/
def Omega {X : Type*} (G : Set X → ℕ → Set X) (n : ℕ) : Set X :=
  {y : X | ∀ x : X, x ≠ y → y ∉ G {x} n}

/-- A subset `S : Set X` is *σ-discrete* if it is a union of at most countably
many sets each discrete in the subspace topology. Because `∅` is discrete in
the subspace topology, this is equivalent to `∃ D : ℕ → Set X,
(∀ n : ℕ, DiscreteTopology ↥(D n)) ∧ S = ⋃ n : ℕ, D n`. -/
def IsSigmaDiscrete {X : Type*} [TopologicalSpace X] (S : Set X) : Prop :=
  ∃ D : ℕ → Set X, (∀ n : ℕ, DiscreteTopology ↥(D n)) ∧ S = ⋃ n : ℕ, D n

end Aux.L0336

/-- Ledger `L-0336`: In any `M₃` topological space `X : Type` (`X = ∅` allowed),
for any closed-set neighborhood operator `G : Set X → ℕ → Set X` satisfying the
four conditions of `[L-0007]` (with `g n x := G {x} n` as in `[L-0034]`):
1. each `Ω_n = Aux.L0336.Omega G n` is discrete in the subspace topology,
2. `(Aux.L0336.Ts X)ᶜ ⊆ ⋃ n : ℕ, Aux.L0336.Omega G n`, and
3. `(Aux.L0336.Ts X)ᶜ` is σ-discrete (`Aux.L0336.IsSigmaDiscrete`). -/
abbrev L0336.Stmt : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsM3 X →
    ∀ G : Set X → ℕ → Set X,
      ((∀ F : Set X, IsClosed F → ∀ n : ℕ,
        IsOpen (G F n) ∧ F ⊆ G F (n + 1) ∧ G F (n + 1) ⊆ G F n) ∧
      (∀ F₁ F₂ : Set X, IsClosed F₁ → IsClosed F₂ → F₁ ⊆ F₂ →
        ∀ n : ℕ, G F₁ n ⊆ G F₂ n) ∧
      (∀ F : Set X, IsClosed F →
        F = (⋂ n : ℕ, G F n) ∧
        F = (⋂ n : ℕ, closure (G F n))) ∧
      (∀ F : Set X, IsClosed F → ∀ x : X, x ∉ F →
        ∃ n : ℕ, x ∉ closure (⋃ y ∈ F, G {y} n))) →
      (∀ n : ℕ, DiscreteTopology ↥(Aux.L0336.Omega G n)) ∧
      ((Aux.L0336.Ts X)ᶜ ⊆ ⋃ n : ℕ, Aux.L0336.Omega G n) ∧
      Aux.L0336.IsSigmaDiscrete (Aux.L0336.Ts X)ᶜ

/-- Nonvacuity witness: the nonempty discrete space `Bool` with `G F _ := F`
satisfies both `IsM3` and all four `[L-0007]` operator hypotheses of `L0336.Stmt`. -/
example : ∃ (X : Type) (_ : TopologicalSpace X),
    Nonempty X ∧
    IsM3 X ∧
    ∃ G : Set X → ℕ → Set X,
      (∀ F : Set X, IsClosed F → ∀ n : ℕ,
        IsOpen (G F n) ∧ F ⊆ G F (n + 1) ∧ G F (n + 1) ⊆ G F n) ∧
      (∀ F₁ F₂ : Set X, IsClosed F₁ → IsClosed F₂ → F₁ ⊆ F₂ →
        ∀ n : ℕ, G F₁ n ⊆ G F₂ n) ∧
      (∀ F : Set X, IsClosed F →
        F = (⋂ n : ℕ, G F n) ∧
        F = (⋂ n : ℕ, closure (G F n))) ∧
      (∀ F : Set X, IsClosed F → ∀ x : X, x ∉ F →
        ∃ n : ℕ, x ∉ closure (⋃ y ∈ F, G {y} n)) := by
  let : TopologicalSpace Bool := ⊥
  have : DiscreteTopology Bool := ⟨rfl⟩
  have hM3 : IsM3 Bool :=
    ⟨inferInstance, fun U _ => U,
      fun U _ => ⟨fun _ => isOpen_discrete U,
        (Set.iUnion_const U).symm,
        by simp [Set.iUnion_const]⟩,
      fun _ _ _ _ hUV _ => hUV⟩
  refine ⟨Bool, inferInstance, ⟨true⟩, hM3, fun F _ => F, ?_, ?_, ?_, ?_⟩
  · intro F _ _
    exact ⟨isOpen_discrete F, Set.Subset.rfl, Set.Subset.rfl⟩
  · intro _ _ _ _ h12 _
    exact h12
  · intro F _
    exact ⟨(Set.iInter_const F).symm,
      by simp [Set.iInter_const]⟩
  · intro F _ x hx
    refine ⟨0, ?_⟩
    simpa [Set.biUnion_of_singleton, (isClosed_discrete F).closure_eq] using hx

end Proj
