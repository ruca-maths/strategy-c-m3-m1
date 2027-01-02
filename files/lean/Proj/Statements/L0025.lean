import Proj.Defs

/-!
# Statement of Lemma `L-0025` (Paracompactness and Locally Finite Open Expansion for `M₃` Spaces)

This file states `Proj.L0025.Stmt`, corresponding to ledger lemma `L-0025`:
for every M₃ topological space `(X, τ)` (with `X : Type`, per G0 decision):
- (a) (Paracompactness) every open cover `𝒲` of `X` admits a locally finite open
  refinement `𝒪` covering `X`;
- (b) (Locally finite open expansion) every indexed locally finite family
  `D : A → Set X` (with `A : Type`) admits a locally finite family of open sets
  `W : A → Set X` such that `D α ⊆ W α` for all `α : A`.
-/

namespace Proj

/-- Ledger `L-0025`: Every M₃ topological space `X : Type` is paracompact
(every open cover admits a locally finite open refinement) and admits locally
finite open expansions of indexed locally finite families of subsets. -/
abbrev L0025.Stmt : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsM3 X →
    (∀ 𝒲 : Set (Set X), (∀ W ∈ 𝒲, IsOpen W) → ⋃₀ 𝒲 = Set.univ →
      ∃ 𝒪 : Set (Set X),
        (∀ O ∈ 𝒪, IsOpen O) ∧
        ⋃₀ 𝒪 = Set.univ ∧
        (∀ O ∈ 𝒪, ∃ W ∈ 𝒲, O ⊆ W) ∧
        (∀ z : X, ∃ Q : Set X, IsOpen Q ∧ z ∈ Q ∧ {O ∈ 𝒪 | (Q ∩ O).Nonempty}.Finite)) ∧
    (∀ (A : Type) (D : A → Set X),
      (∀ z : X, ∃ P : Set X, IsOpen P ∧ z ∈ P ∧ {α : A | (P ∩ D α).Nonempty}.Finite) →
      ∃ W : A → Set X,
        (∀ α : A, IsOpen (W α)) ∧
        (∀ α : A, D α ⊆ W α) ∧
        (∀ z : X, ∃ Q : Set X, IsOpen Q ∧ z ∈ Q ∧ {α : A | (Q ∩ W α).Nonempty}.Finite))

/-- Nonvacuity witness: the empty space `Empty` satisfies `IsM3`. -/
example : ∃ (X : Type) (_ : TopologicalSpace X), IsM3 X :=
  ⟨Empty, inferInstance, inferInstance, fun _ _ => ∅,
    fun U _ => by
      have hU : U = ∅ := Set.eq_empty_of_forall_notMem fun x => x.elim
      subst hU
      exact ⟨fun _ => isOpen_empty, by simp, by simp⟩,
    fun _ _ _ _ _ _ => Set.Subset.rfl⟩

end Proj
