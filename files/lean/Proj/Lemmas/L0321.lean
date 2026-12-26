import Proj.Statements.L0321

/-!
# Proof of Lemma `L-0321`

Ledger dependency: `L-0188`, used only through the definition `Proj.Aux.L0188.AH`
(the theorem `Proj.L0188` itself is not needed).
-/

namespace Proj

/-- Ledger `L-0321`. See `Proj.L0321.Stmt`. -/
theorem L0321 : L0321.Stmt := by
  rintro Y _ M hiso r hr hrM _ ⟨p, ⟨𝒱, hVo, hVcp, hVp, hVn⟩, rfl⟩
  -- Step 1: `V ⊆ r⁻¹(V) ∩ G`
  have hsub : ∀ (V : Set ↥M) (G : Set Y), V ⊆ Subtype.val ⁻¹' G →
      Subtype.val '' V ⊆ r ⁻¹' V ∩ G := by
    rintro V G hVG _ ⟨m, hm, rfl⟩
    exact ⟨by rw [Set.mem_preimage, hrM]; exact hm, hVG hm⟩
  -- Step 2: closures in `M` are contained in closures in `Y`
  have hcl : ∀ (V : Set ↥M) (G : Set Y), V ⊆ Subtype.val ⁻¹' G →
      ∀ m : ↥M, m ∈ closure V → (m : Y) ∈ closure (r ⁻¹' V ∩ G) := fun V G hVG m hm =>
    closure_mono (hsub V G hVG)
      (image_closure_subset_closure_image continuous_subtypeVal ⟨m, hm, rfl⟩)
  refine ⟨{U | ∃ V ∈ 𝒱, ∃ G : Set Y, IsOpen G ∧ V ⊆ Subtype.val ⁻¹' G ∧ U = r ⁻¹' V ∩ G},
    ?_, ?_, ?_, ?_⟩
  · rintro _ ⟨V, hV, G, hG, -, rfl⟩
    exact ((hVo V hV).preimage hr).inter hG
  · -- Step 4: closure preservation
    intro 𝒰 h𝒰
    apply Set.Subset.antisymm
    · intro z hz
      by_cases hzM : z ∈ M
      · have hmaps : Set.MapsTo r (⋃₀ 𝒰) (⋃₀ {V | V ∈ 𝒱 ∧ ∃ G : Set Y,
            V ⊆ Subtype.val ⁻¹' G ∧ r ⁻¹' V ∩ G ∈ 𝒰}) := by
          rintro y ⟨U, hU, hyU⟩
          obtain ⟨V, hV, G, -, hVG, rfl⟩ := h𝒰 hU
          exact ⟨V, ⟨hV, G, hVG, hU⟩, hyU.1⟩
        have h1 := map_mem_closure hr hz hmaps
        have hs : {V | V ∈ 𝒱 ∧ ∃ G : Set Y,
            V ⊆ Subtype.val ⁻¹' G ∧ r ⁻¹' V ∩ G ∈ 𝒰} ⊆ 𝒱 := fun V hV => hV.1
        rw [hVcp _ hs, hrM ⟨z, hzM⟩] at h1
        obtain ⟨V, ⟨-, G, hVG, hU⟩, hzV⟩ := Set.mem_iUnion₂.mp h1
        exact Set.mem_iUnion₂.mpr ⟨_, hU, hcl V G hVG ⟨z, hzM⟩ hzV⟩
      · obtain ⟨y, hy, U, hU, hyU⟩ := mem_closure_iff.mp hz {z} (hiso z hzM) rfl
        obtain rfl : y = z := hy
        exact Set.mem_iUnion₂.mpr ⟨U, hU, subset_closure hyU⟩
    · exact Set.iUnion₂_subset fun U hU => closure_mono (Set.subset_sUnion_of_mem hU)
  · rintro _ ⟨V, hV, G, -, hVG, rfl⟩
    exact hcl V G hVG p (hVp V hV)
  · -- Step 3: smallness
    intro Q hQ hpQ
    obtain ⟨V, hV, hVQ⟩ := hVn (Subtype.val ⁻¹' Q) (hQ.preimage continuous_subtypeVal) hpQ
    exact ⟨_, ⟨V, hV, Q, hQ, hVQ, rfl⟩, Set.inter_subset_right⟩

end Proj
