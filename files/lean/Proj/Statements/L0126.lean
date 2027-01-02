import Proj.Defs
import Proj.Statements.L0107

/-!
# Statement of Lemma `L-0126` (`M₁` Property across a Closed Set with Isolated Complement)

This file states `Proj.L0126.Stmt`, corresponding to ledger lemma `L-0126`.

Let `(Z, τ)` be an M₂ space (`Proj.Aux.L0107.IsM2 Z`, i.e. a T₃ space with a
σ-closure-preserving quasi-base; `Z : Type`, per G0 decision; `Z = ∅` allowed), and let
`F : Set Z` be a closed subset (`F = ∅` and `F = Z` allowed) such that every point of
`Z \ F` is isolated in `Z`. Then the following are equivalent:
1. `↥F` with the subspace topology is an M₁ space;
2. `Z` is an M₁ space, and there is a σ-closure-preserving open base `𝒞` of `Z` all of whose
   members `C` satisfy the boundary preservation condition of `L-0027`:
   `closure C ∩ F ⊆ closure_F (C ∩ F)`.

The closure `closure_F (C ∩ F)` in the subspace is written, exactly as in `Proj.L0027.Stmt`,
as `Subtype.val '' closure ((Subtype.val ⁻¹' C) : Set F)`.

The ledger remarks that the hypothesis on `Z` covers "in particular every M₁ space". Since an
open base is a quasi-base, `IsM1 Z` implies `Proj.Aux.L0107.IsM2 Z`, so this case is already
included in the M₂ hypothesis and is not a separate clause of `L0126.Stmt`. The implication
is checked by the first `example` below.
-/

namespace Proj

/-- Ledger `L-0126`: for every M₂ space `Z : Type` and every closed `F : Set Z` such that all
points of `Z \ F` are isolated in `Z`, the subspace `↥F` is M₁ if and only if `Z` is M₁ and
has a σ-closure-preserving open base `𝒞` with
`closure C ∩ F ⊆ closure_F (C ∩ F)` for every `C ∈ 𝒞`. -/
abbrev L0126.Stmt : Prop :=
  ∀ (Z : Type) [TopologicalSpace Z], Aux.L0107.IsM2 Z →
    ∀ F : Set Z, IsClosed F → (∀ y ∈ Fᶜ, IsOpen ({y} : Set Z)) →
      (IsM1 (↥F) ↔
        (IsM1 Z ∧
          ∃ 𝒞 : Set (Set Z),
            IsOpenBase 𝒞 ∧ IsSigmaClosurePreserving 𝒞 ∧
            ∀ C ∈ 𝒞,
              closure C ∩ F ⊆ Subtype.val '' closure ((Subtype.val ⁻¹' C) : Set F)))

/-- Every M₁ space is an M₂ space, so `L0126.Stmt` applies to every M₁ space `Z`. -/
example (Z : Type) [TopologicalSpace Z] (h : IsM1 Z) : Aux.L0107.IsM2 Z := by
  obtain ⟨h1, hr, ℬ, ⟨hopen, hbase⟩, hcp⟩ := h
  refine ⟨h1, hr, ℬ, fun z U hU hz => ?_, hcp⟩
  obtain ⟨B, hB, hzB, hBU⟩ := hbase z U hU hz
  exact ⟨B, hB, by rwa [(hopen B hB).interior_eq], hBU⟩

/-- Nonvacuity witness: the discrete space `Bool` with `F = {true}` satisfies every hypothesis
of `L0126.Stmt`, both `F` and `Fᶜ` are nonempty, and condition (1) holds. -/
example : ∃ (Z : Type) (_ : TopologicalSpace Z) (F : Set Z),
    Aux.L0107.IsM2 Z ∧ IsClosed F ∧ (∀ y ∈ Fᶜ, IsOpen ({y} : Set Z)) ∧
    F.Nonempty ∧ Fᶜ.Nonempty ∧ IsM1 (↥F) := by
  have hcp : ∀ (X : Type) [TopologicalSpace X] [DiscreteTopology X],
      IsSigmaClosurePreserving (Set.univ : Set (Set X)) := by
    intro X _ _
    refine ⟨fun _ => Set.univ, (Set.iUnion_const _).symm, fun _ 𝒜' _ => ?_⟩
    simp only [(isClosed_discrete _).closure_eq, Set.sUnion_eq_biUnion]
  refine ⟨Bool, inferInstance, {true}, ?_, isClosed_discrete _, fun _ _ => isOpen_discrete _,
    ⟨true, rfl⟩, ⟨false, by simp⟩, ?_⟩
  · exact ⟨inferInstance, inferInstance, Set.univ,
      fun z U hU hz => ⟨U, Set.mem_univ U, by rwa [hU.interior_eq], subset_rfl⟩, hcp _⟩
  · exact ⟨inferInstance, inferInstance, Set.univ,
      ⟨fun _ _ => isOpen_discrete _, fun _ U _ hx => ⟨U, Set.mem_univ U, hx, subset_rfl⟩⟩,
      hcp _⟩

end Proj
