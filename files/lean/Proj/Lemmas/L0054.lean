import Proj.Statements.L0054

/-!
# Proof of Lemma `L-0054` (Closure-Preserving Open Neighborhood Basis in First-Countable Spaces)

Formalizes ledger lemma `L-0054` (depends on: none).
-/

namespace Proj

/-- Ledger `L-0054`: In any first-countable topological space `X : Type` (in
particular, any first-countable `M₃` space), every point `x : X` admits a
closure-preserving open neighborhood basis `𝒰 : Set (Set X)`. -/
theorem L0054 : L0054.Stmt := by
  intro X _ _ x
  obtain ⟨u, hu⟩ := (nhds x).exists_antitone_basis
  let U : ℕ → Set X := fun n => interior (u n)
  have hU_open : ∀ n, IsOpen (U n) := fun _ => isOpen_interior
  have hU_mem : ∀ n, x ∈ U n := fun n => mem_interior_iff_mem_nhds.mpr (hu.mem n)
  have hU_anti : Antitone U := fun _ _ h => interior_mono (hu.antitone h)
  refine ⟨Set.range U, ?_, ?_, ?_⟩
  · rintro _ ⟨n, rfl⟩
    exact ⟨hU_open n, hU_mem n⟩
  · intro O hO hxO
    obtain ⟨n, hn⟩ := hu.mem_iff.mp (hO.mem_nhds hxO)
    exact ⟨U n, ⟨n, rfl⟩, interior_subset.trans hn⟩
  · intro 𝒜' h𝒜'
    by_cases hne : 𝒜'.Nonempty
    · classical
      have hex : ∃ n, U n ∈ 𝒜' := by
        obtain ⟨A, hA⟩ := hne
        obtain ⟨n, rfl⟩ := h𝒜' hA
        exact ⟨n, hA⟩
      let m := Nat.find hex
      have hm_mem : U m ∈ 𝒜' := Nat.find_spec hex
      have hm_sup : ∀ A ∈ 𝒜', A ⊆ U m := by
        intro A hA
        obtain ⟨n, rfl⟩ := h𝒜' hA
        exact hU_anti (Nat.find_min' hex hA)
      have h_sUnion : ⋃₀ 𝒜' = U m := by
        apply Set.Subset.antisymm
        · exact Set.sUnion_subset hm_sup
        · exact Set.subset_sUnion_of_mem hm_mem
      rw [h_sUnion]
      apply Set.Subset.antisymm
      · exact Set.subset_biUnion_of_mem hm_mem
      · exact Set.iUnion₂_subset fun A hA => closure_mono (hm_sup A hA)
    · rw [Set.not_nonempty_iff_eq_empty.mp hne]
      simp

end Proj
