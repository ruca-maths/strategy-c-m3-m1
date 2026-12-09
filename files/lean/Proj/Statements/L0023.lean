import Proj.Defs

/-!
# Statement of Lemma `L-0023` (σ-Discrete Closed Refinement of Open Covers in `M₃` Spaces)

This file defines `Proj.Aux.L0023.IsDiscreteClosedFamily` and states `Proj.L0023.Stmt`,
corresponding to ledger lemma `L-0023`: for every M₃ topological space `(X, τ)`
(`X : Type`, per G0 decision) and every open cover `𝒲` of `X`, there exists a
sequence `ℱseq : ℕ → Set (Set X)` such that:
(1) for every `n : ℕ`, `ℱseq n` is a discrete family of closed sets (every member
    is closed, and every `z : X` has an open neighborhood `O` intersecting at most
    one `F ∈ ℱseq n`),
(2) `(⋃ n : ℕ, ⋃₀ ℱseq n) = Set.univ`, and
(3) for every `n : ℕ` and every `F ∈ ℱseq n`, there exists `W ∈ 𝒲` with `F ⊆ W`.
-/

namespace Proj

namespace Aux.L0023

/-- A family `ℱ : Set (Set X)` is a *discrete closed family* if every `F ∈ ℱ` is
closed and every point `z : X` has an open neighborhood `O` intersecting at most
one member of `ℱ` (i.e., `{F ∈ ℱ | (O ∩ F).Nonempty}` is a subsingleton). -/
def IsDiscreteClosedFamily {X : Type*} [TopologicalSpace X] (ℱ : Set (Set X)) : Prop :=
  (∀ F ∈ ℱ, IsClosed F) ∧
  (∀ z : X, ∃ O : Set X, IsOpen O ∧ z ∈ O ∧ Set.Subsingleton {F ∈ ℱ | (O ∩ F).Nonempty})

end Aux.L0023

/-- Ledger `L-0023`: Every open cover `𝒲` of an M₃ topological space `X : Type`
admits a σ-discrete closed refinement `ℱseq : ℕ → Set (Set X)`. -/
abbrev L0023.Stmt : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsM3 X →
    ∀ 𝒲 : Set (Set X), (∀ W ∈ 𝒲, IsOpen W) → ⋃₀ 𝒲 = Set.univ →
      ∃ ℱseq : ℕ → Set (Set X),
        (∀ n : ℕ, Aux.L0023.IsDiscreteClosedFamily (ℱseq n)) ∧
        (⋃ n : ℕ, ⋃₀ ℱseq n) = Set.univ ∧
        (∀ n : ℕ, ∀ F ∈ ℱseq n, ∃ W ∈ 𝒲, F ⊆ W)

/-- Nonvacuity witness: the empty space `Empty` with the empty open cover `∅`
satisfies the hypotheses of `L0023.Stmt`. -/
example : ∃ (X : Type) (_ : TopologicalSpace X) (𝒲 : Set (Set X)),
    IsM3 X ∧ (∀ W ∈ 𝒲, IsOpen W) ∧ ⋃₀ 𝒲 = Set.univ :=
  ⟨Empty, inferInstance, ∅,
    ⟨inferInstance, fun _ _ => ∅,
      fun U _ => by
        have hU : U = ∅ := Set.eq_empty_of_forall_notMem fun x => x.elim
        subst hU
        exact ⟨fun _ => isOpen_empty, by simp, by simp⟩,
      fun _ _ _ _ _ _ => Set.Subset.rfl⟩,
    fun _ hW => hW.elim,
    Set.eq_univ_iff_forall.mpr fun x => x.elim⟩

end Proj
