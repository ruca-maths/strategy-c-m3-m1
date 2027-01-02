import Proj.Defs
import Mathlib.Topology.Bases

/-!
# Statement of Lemma `L-0332` (Separable `M₃` Spaces)

This file defines `Proj.Aux.L0332.IsCountableNetwork` and states `Proj.L0332.Stmt`,
corresponding to ledger lemma `L-0332`.

A *countable network* for a topological space `Z` is an at most countable family
`ℳ : Set (Set Z)` such that for every open set `O : Set Z` and every `p ∈ O`, there
exists `M ∈ ℳ` with `p ∈ M` and `M ⊆ O` (members are not required to be closed or open).
A space is *separable* if it has an at most countable dense subset
(`TopologicalSpace.SeparableSpace`).

For every separable `M₃` topological space `Y : Type` (`Y = ∅` allowed):
- (a) every open cover of `Y` admits an at most countable subcover;
- (b) `Y` admits a countable network consisting only of closed sets;
- (c) every subspace `A : Set Y` admits a countable network and is separable.

Moreover, without assuming `M₃`:
- (d) for every topological space `Z : Type` admitting a countable network, every
  subspace `A : Set Z` admits a countable network and is separable.

Ledger dependencies (to be used in the proof file): `Proj.L0025`, `Proj.L0035`.
-/

namespace Proj

namespace Aux.L0332

/-- A family `ℳ : Set (Set Z)` is a *countable network* for a topological space `Z`
if `ℳ` is at most countable (`ℳ.Countable`) and for every open set `O : Set Z` and
every `p ∈ O`, there exists `M ∈ ℳ` such that `p ∈ M` and `M ⊆ O`.
Members of `ℳ` are not required to be closed (or open). -/
def IsCountableNetwork {Z : Type*} [TopologicalSpace Z] (ℳ : Set (Set Z)) : Prop :=
  ℳ.Countable ∧
  ∀ O : Set Z, IsOpen O → ∀ p ∈ O, ∃ M ∈ ℳ, p ∈ M ∧ M ⊆ O

end Aux.L0332

/-- Ledger `L-0332`:
- For every separable `M₃` space `Y : Type` (`Y = ∅` allowed):
  (a) every open cover of `Y` admits an at most countable subcover;
  (b) `Y` admits a countable network consisting solely of closed sets;
  (c) every subspace `↥A` of `Y` admits a countable network and is separable.
- (d) For every topological space `Z : Type` (with no separation axiom assumed)
  admitting a countable network, every subspace `↥A` of `Z` admits a countable network
  and is separable. -/
abbrev L0332.Stmt : Prop :=
  (∀ (Y : Type) [TopologicalSpace Y], IsM3 Y → TopologicalSpace.SeparableSpace Y →
    (∀ 𝒲 : Set (Set Y), (∀ W ∈ 𝒲, IsOpen W) → ⋃₀ 𝒲 = Set.univ →
      ∃ 𝒲' : Set (Set Y), 𝒲' ⊆ 𝒲 ∧ 𝒲'.Countable ∧ ⋃₀ 𝒲' = Set.univ) ∧
    (∃ 𝒩 : Set (Set Y), Aux.L0332.IsCountableNetwork 𝒩 ∧ ∀ N ∈ 𝒩, IsClosed N) ∧
    (∀ A : Set Y,
      (∃ ℳA : Set (Set ↥A), Aux.L0332.IsCountableNetwork ℳA) ∧
      TopologicalSpace.SeparableSpace ↥A)) ∧
  (∀ (Z : Type) [TopologicalSpace Z],
    (∃ ℳ : Set (Set Z), Aux.L0332.IsCountableNetwork ℳ) →
    ∀ A : Set Z,
      (∃ ℳA : Set (Set ↥A), Aux.L0332.IsCountableNetwork ℳA) ∧
      TopologicalSpace.SeparableSpace ↥A)

/-- Nonvacuity witness: the one-point discrete space `Unit` is a nonempty separable
`M₃` space, and `{Set.univ}` is a countable network on it. -/
example : ∃ (Y : Type) (_ : TopologicalSpace Y),
    Nonempty Y ∧ IsM3 Y ∧ TopologicalSpace.SeparableSpace Y ∧
    ∃ ℳ : Set (Set Y), Aux.L0332.IsCountableNetwork ℳ := by
  let : TopologicalSpace Unit := ⊥
  have : DiscreteTopology Unit := ⟨rfl⟩
  have hcl : ∀ s : Set Unit, IsClosed s := fun s => isClosed_discrete s
  have hM3 : IsM3 Unit := by
    refine ⟨⟨fun _ => hcl _⟩, fun U _ => U, fun U _ => ?_, fun _ _ _ _ h _ => h⟩
    exact ⟨fun _ => isOpen_discrete _, (Set.iUnion_const U).symm,
      by dsimp only; rw [(hcl U).closure_eq, Set.iUnion_const]⟩
  have hSep : TopologicalSpace.SeparableSpace Unit :=
    ⟨⟨Set.univ, Set.countable_univ, dense_univ⟩⟩
  have hNet : Aux.L0332.IsCountableNetwork ({Set.univ} : Set (Set Unit)) :=
    ⟨Set.countable_singleton _, fun _ _ p _ => ⟨Set.univ, rfl, trivial, fun q _ => by
      have : p = q := Subsingleton.elim p q
      subst this; assumption⟩⟩
  exact ⟨Unit, inferInstance, ⟨()⟩, hM3, hSep, {Set.univ}, hNet⟩

end Proj
