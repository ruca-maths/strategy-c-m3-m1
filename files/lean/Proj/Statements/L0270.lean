import Proj.Defs

/-!
# Statement of Lemma `L-0270` (Extension of closure-preserving families from closed subspaces)

This file defines `Proj.Aux.L0270.Lam` and states `Proj.L0270.Stmt`, corresponding to
ledger lemma `L-0270`. Let `X : Type` be an `M₃` space and `F : Set X` a closed set
(`F = ∅`, `F = X`, `X = ∅` allowed); `↥F` carries the subspace topology.
1. There is an open neighborhood assignment `W` on `Fᶜ` with (1a) `z ∈ W z ⊆ Fᶜ`,
   (1b) `z' ∈ W z → W z' ⊆ W z`, and (1c) for `x ∈ F` and open `G ∋ x`,
   `x ∉ closure (⋃ z ∈ Fᶜ \ G, W z)`.
2. For every closure-preserving family `𝒰` of open subsets of `↥F` there are closed sets
   `Q (U, N)` of `X`, for `U ∈ 𝒰` and `N` open in `X` with `cl_F U ⊆ N`, which form a
   closure-preserving family in `X` and satisfy `Q (U, N) ∩ F = cl_F U`, `Q (U, N) ⊆ N`,
   `U ⊆ interior (Q (U, N))`.
3. `F` has a single closure-preserving closed neighborhood base in `X`.

The map `W` is written as a total function `X → Set X`, and `Q` as a total function on
pairs; their values outside `Fᶜ` and `Lam F 𝒰`, respectively, are unconstrained.

Ledger dependencies (to be used in the proof file): `Proj.L0007`, `Proj.L0013`,
`Proj.L0037`, `Proj.L0146` (which also provides the sequence of `L-0129`(1)).
-/

namespace Proj

namespace Aux.L0270

/-- `Λ(𝒰)`: the pairs `(U, N)` with `U ∈ 𝒰`, `N` open in `X`, and `cl_F U ⊆ N`, where
`cl_F U` is the closure of `U` in the subspace `↥F`, regarded as a subset of `X`. -/
def Lam {X : Type*} [TopologicalSpace X] (F : Set X) (𝒰 : Set (Set ↥F)) :
    Set (Set ↥F × Set X) :=
  {p | p.1 ∈ 𝒰 ∧ IsOpen p.2 ∧ Subtype.val '' closure p.1 ⊆ p.2}

end Aux.L0270

open Aux.L0270 in
/-- Ledger `L-0270`: for every `M₃` space `X : Type` and every closed `F : Set X`,
(1) `Fᶜ` has a transitive open neighborhood assignment whose unions stay away from the
points of `F` as in (1c); (2) every closure-preserving family of open sets of `↥F` extends
to a closure-preserving family of closed sets of `X` indexed by `Lam F 𝒰`; (3) `F` has a
closure-preserving closed neighborhood base in `X`. -/
abbrev L0270.Stmt : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsM3 X → ∀ F : Set X, IsClosed F →
    (∃ W : X → Set X,
      (∀ z ∈ Fᶜ, IsOpen (W z)) ∧
      (∀ z ∈ Fᶜ, z ∈ W z ∧ W z ⊆ Fᶜ) ∧
      (∀ z ∈ Fᶜ, ∀ z' ∈ Fᶜ, z' ∈ W z → W z' ⊆ W z) ∧
      (∀ x ∈ F, ∀ G : Set X, IsOpen G → x ∈ G →
        x ∉ closure (⋃ z ∈ Fᶜ \ G, W z))) ∧
    (∀ 𝒰 : Set (Set ↥F), (∀ U ∈ 𝒰, IsOpen U) → IsClosurePreserving 𝒰 →
      ∃ Q : Set ↥F × Set X → Set X,
        (∀ p ∈ Lam F 𝒰, IsClosed (Q p)) ∧
        IsClosurePreserving (Q '' Lam F 𝒰) ∧
        (∀ p ∈ Lam F 𝒰,
          Q p ∩ F = Subtype.val '' closure p.1 ∧
          Q p ⊆ p.2 ∧
          Subtype.val '' p.1 ⊆ interior (Q p))) ∧
    (∃ 𝒞 : Set (Set X),
      (∀ C ∈ 𝒞, IsClosed C) ∧
      IsClosurePreserving 𝒞 ∧
      (∀ C ∈ 𝒞, F ⊆ interior C) ∧
      (∀ N : Set X, IsOpen N → F ⊆ N → ∃ C ∈ 𝒞, C ⊆ N))

/-- Nonvacuity witness: the discrete space `Bool` is `M₃`, `F := {true}` is closed and
proper, `{univ}` is a closure-preserving family of open sets of `↥F`, and `Lam` contains
`(univ, {true})`. -/
example : IsM3 Bool ∧ IsClosed ({true} : Set Bool) ∧
    (∀ U ∈ ({Set.univ} : Set (Set ↥({true} : Set Bool))), IsOpen U) ∧
    IsClosurePreserving ({Set.univ} : Set (Set ↥({true} : Set Bool))) ∧
    (Set.univ, {true}) ∈ Aux.L0270.Lam ({true} : Set Bool) {Set.univ} := by
  refine ⟨⟨inferInstance, fun U _ => U, fun U hU => ⟨fun _ => hU, ?_, ?_⟩,
    fun _ _ _ _ h _ => h⟩, isClosed_discrete _, fun _ _ => isOpen_discrete _,
    fun 𝒜' h => ?_, rfl, isOpen_discrete _, ?_⟩
  · exact (Set.iUnion_const U).symm
  · dsimp only; rw [(isClosed_discrete U).closure_eq, Set.iUnion_const]
  · rcases Set.subset_singleton_iff_eq.mp h with rfl | rfl <;> simp
  · rintro _ ⟨x, _, rfl⟩; exact x.property

end Proj
