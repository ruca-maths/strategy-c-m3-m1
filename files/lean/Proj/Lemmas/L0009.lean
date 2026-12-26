import Proj.Statements.L0009

/-!
# Proof of Lemma `L-0009`

Ledger dependencies: none.
-/

namespace Proj

/-- Ledger `L-0009`: the interiors of the members of a closure-preserving family of regular
closed sets form a closure-preserving family of open sets. -/
theorem L0009 : L0009.Stmt := by
  intro X _ 𝒬 hreg hcp
  refine ⟨?_, ?_⟩
  · rintro A ⟨Q, -, rfl⟩
    exact isOpen_interior
  · intro 𝒜' h𝒜'
    set 𝒬' : Set (Set X) := {Q | Q ∈ 𝒬 ∧ interior Q ∈ 𝒜'} with h𝒬'
    have hsub : 𝒬' ⊆ 𝒬 := fun Q hQ => hQ.1
    refine Set.Subset.antisymm ?_ ?_
    · have h1 : ⋃₀ 𝒜' ⊆ ⋃₀ 𝒬' := by
        rintro x ⟨A, hA, hxA⟩
        obtain ⟨Q, hQ, rfl⟩ := h𝒜' hA
        exact ⟨Q, ⟨hQ, hA⟩, interior_subset hxA⟩
      refine (closure_mono h1).trans ?_
      rw [hcp 𝒬' hsub]
      refine Set.iUnion₂_subset fun Q hQ => ?_
      have hQeq : Q = closure (interior Q) := hreg Q hQ.1
      have hQc : IsClosed Q := by
        rw [hQeq]
        exact isClosed_closure
      rw [hQc.closure_eq]
      intro x hx
      rw [hQeq] at hx
      exact Set.mem_iUnion₂.2 ⟨interior Q, hQ.2, hx⟩
    · exact Set.iUnion₂_subset fun A hA =>
        closure_mono (Set.subset_sUnion_of_mem hA)

end Proj
