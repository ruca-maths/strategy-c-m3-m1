import Proj.Statements.L0394
import Proj.Lemmas.L0393

/-!
# Proof of Lemma `L-0394`

Ledger dependency: `Proj.L0393` (in `Proj.Lemmas.L0393`), applied to the family of traces
`{B ∩ M | B ∈ ℬ}`; then `𝒲 B := {B ∪ W | W ∈ 𝒲' (B ∩ M)}`.
-/

namespace Proj

private lemma L0394.isClosed_sUnion_of_isCP {X : Type*} [TopologicalSpace X]
    {ℬ 𝒜' : Set (Set X)} (hcl : ∀ B ∈ ℬ, IsClosed B) (hcp : IsClosurePreserving ℬ)
    (hsub : 𝒜' ⊆ ℬ) : IsClosed (⋃₀ 𝒜') := by
  have heq : closure (⋃₀ 𝒜') = ⋃₀ 𝒜' := by
    rw [hcp 𝒜' hsub, Set.sUnion_eq_biUnion]
    exact Set.iUnion₂_congr fun A hA => (hcl A (hsub hA)).closure_eq
  exact heq ▸ isClosed_closure

private lemma L0394.isCP_of_isClosed_sUnion {X : Type*} [TopologicalSpace X]
    {ℬ : Set (Set X)} (hcl : ∀ B ∈ ℬ, IsClosed B)
    (hs : ∀ 𝒜' ⊆ ℬ, IsClosed (⋃₀ 𝒜')) : IsClosurePreserving ℬ := by
  intro 𝒜' hsub
  rw [(hs 𝒜' hsub).closure_eq, Set.sUnion_eq_biUnion]
  exact Set.iUnion₂_congr fun A hA => (hcl A (hsub hA)).closure_eq.symm

/-- The traces on a closed set `M` of a closure-preserving family of closed sets form a
closure-preserving family. -/
private lemma L0394.isCP_trace {X : Type*} [TopologicalSpace X] {M : Set X}
    {ℬ : Set (Set X)} (hM : IsClosed M) (hcl : ∀ B ∈ ℬ, IsClosed B)
    (hcp : IsClosurePreserving ℬ) : IsClosurePreserving ((fun B => B ∩ M) '' ℬ) := by
  refine L0394.isCP_of_isClosed_sUnion ?_ ?_
  · rintro _ ⟨B, hB, rfl⟩
    exact (hcl B hB).inter hM
  · intro 𝒜' hsub
    have heq : ⋃₀ 𝒜' = ⋃₀ {B ∈ ℬ | B ∩ M ∈ 𝒜'} ∩ M := by
      ext x
      constructor
      · rintro ⟨A, hA, hx⟩
        obtain ⟨B, hB, rfl⟩ := hsub hA
        exact ⟨⟨B, ⟨hB, hA⟩, hx.1⟩, hx.2⟩
      · rintro ⟨⟨B, hB, hx⟩, hxM⟩
        exact ⟨B ∩ M, hB.2, hx, hxM⟩
    rw [heq]
    exact (L0394.isClosed_sUnion_of_isCP hcl hcp (by rintro B ⟨hB, _⟩; exact hB)).inter hM

/-- Ledger `L-0394`. Depends on `Proj.L0393`, applied to the family of traces
`{B ∩ M | B ∈ ℬ}`. -/
theorem L0394 : L0394.Stmt := by
  intro X _ hM3 hP M hM hdense ℬ hcl hcp
  -- Step 1: apply `L0393` to the traces.
  obtain ⟨𝒲', hWcl, hWcp, hW2, hW3⟩ :=
    L0393 X hM3 hP M hM hdense ((fun B => B ∩ M) '' ℬ)
      (by rintro _ ⟨B, _, rfl⟩; exact Set.inter_subset_right)
      (by rintro _ ⟨B, hB, rfl⟩; exact (hcl B hB).inter hM)
      (L0394.isCP_trace hM hcl hcp)
  have hmem : ∀ B ∈ ℬ, B ∩ M ∈ (fun B => B ∩ M) '' ℬ := fun B hB => ⟨B, hB, rfl⟩
  have hcl' : ∀ B ∈ ℬ, ∀ W ∈ (fun W => B ∪ W) '' 𝒲' (B ∩ M), IsClosed W := by
    rintro B hB _ ⟨W, hW, rfl⟩
    exact (hcl B hB).union (hWcl _ (hmem B hB) W hW)
  refine ⟨fun B => (fun W => B ∪ W) '' 𝒲' (B ∩ M), hcl', ?_, ?_, ?_⟩
  · -- Step 2: (i)
    refine L0394.isCP_of_isClosed_sUnion ?_ ?_
    · intro A hA
      obtain ⟨B, hB, hAB⟩ := Set.mem_iUnion₂.mp hA
      exact hcl' B hB A hAB
    · intro 𝒜' hsub
      have heq : ⋃₀ 𝒜' =
          ⋃₀ {B | B ∈ ℬ ∧ ∃ W ∈ 𝒲' (B ∩ M), B ∪ W ∈ 𝒜'} ∪
            ⋃₀ {W | ∃ B ∈ ℬ, W ∈ 𝒲' (B ∩ M) ∧ B ∪ W ∈ 𝒜'} := by
        ext x
        constructor
        · rintro ⟨A, hA, hx⟩
          obtain ⟨B, hB, W, hW, rfl⟩ := Set.mem_iUnion₂.mp (hsub hA)
          rcases hx with hx | hx
          · exact Or.inl ⟨B, ⟨hB, W, hW, hA⟩, hx⟩
          · exact Or.inr ⟨W, ⟨B, hB, hW, hA⟩, hx⟩
        · rintro (⟨B, ⟨_, W, _, hA⟩, hx⟩ | ⟨W, ⟨B, _, _, hA⟩, hx⟩)
          · exact ⟨_, hA, Or.inl hx⟩
          · exact ⟨_, hA, Or.inr hx⟩
      rw [heq]
      refine (L0394.isClosed_sUnion_of_isCP hcl hcp (by rintro B ⟨hB, _⟩; exact hB)).union
        (L0394.isClosed_sUnion_of_isCP ?_ hWcp ?_)
      · intro W hW
        obtain ⟨C, hC, hWC⟩ := Set.mem_iUnion₂.mp hW
        exact hWcl C hC W hWC
      · rintro W ⟨B, hB, hW, _⟩
        exact Set.mem_iUnion₂.mpr ⟨B ∩ M, hmem B hB, hW⟩
  · -- Step 3: (ii)
    rintro B hB _ ⟨W, hW, rfl⟩
    obtain ⟨hBW, hint⟩ := hW2 _ (hmem B hB) W hW
    refine ⟨Set.subset_union_left, Set.Subset.antisymm ?_ ?_⟩
    · exact Set.inter_subset_inter_left _
        (closure_minimal interior_subset (hcl' B hB _ ⟨W, hW, rfl⟩))
    · rintro x ⟨hx, hxM⟩
      have hxW : x ∈ W := hx.elim (fun h => hBW ⟨h, hxM⟩) id
      have hx' : x ∈ closure (interior W) ∩ M := hint ▸ ⟨hxW, hxM⟩
      exact ⟨closure_mono (interior_mono Set.subset_union_right) hx'.1, hxM⟩
  · -- Step 4: (iii)
    intro B hB U hU hBU
    obtain ⟨W, hW, hWU⟩ := hW3 _ (hmem B hB) U hU (Set.inter_subset_left.trans hBU)
    exact ⟨B ∪ W, ⟨W, hW, rfl⟩, Set.union_subset hBU hWU⟩

end Proj
