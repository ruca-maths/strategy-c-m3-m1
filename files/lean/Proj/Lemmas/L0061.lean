import Proj.Statements.L0061
import Proj.Lemmas.L0006

/-!
# Proof of Lemma `L-0061` (Hereditability of M₀ spaces)

Formalizes ledger lemma `L-0061` (depends on: `Proj.L0006`).
-/

namespace Proj

/-- Ledger `L-0061`: Every subspace `F : Set X` of an M₀ space `X : Type`
(equipped with the subspace topology) is an M₀ space, and in particular
satisfies `IsM1 F` and `IsM3 F`.
Depends on `Proj.L0006`. -/
theorem L0061 : L0061.Stmt := by
  rintro X _ ⟨hT1, hReg, ℬ, hBase, ⟨ℬseq, hℬ_eq, hℬ_cp⟩, hClopen⟩ F
  have hT1F : T1Space F := inferInstance
  have hRegF : RegularSpace F := inferInstance
  let 𝒞seq : ℕ → Set (Set F) := fun n => (fun B : Set X => Subtype.val ⁻¹' B) '' (ℬseq n ∩ ℬ)
  let 𝒞 : Set (Set F) := ⋃ n : ℕ, 𝒞seq n
  have h𝒞_clopen : ∀ C ∈ 𝒞, IsClopen C := by
    rintro C hC
    rw [Set.mem_iUnion] at hC
    rcases hC with ⟨n, B, ⟨_, hBℬ⟩, rfl⟩
    exact (hClopen B hBℬ).preimage continuous_subtypeVal
  have h𝒞_base : IsOpenBase 𝒞 := by
    refine ⟨fun C hC => (h𝒞_clopen C hC).isOpen, ?_⟩
    intro x U hU hx
    rw [isOpen_induced_iff] at hU
    rcases hU with ⟨V, hV, rfl⟩
    obtain ⟨B, hBℬ, hxB, hBV⟩ := hBase.2 x.val V hV hx
    have hB_mem : B ∈ ⋃ n : ℕ, ℬseq n := hℬ_eq ▸ hBℬ
    rw [Set.mem_iUnion] at hB_mem
    rcases hB_mem with ⟨n, hBn⟩
    refine ⟨Subtype.val ⁻¹' B, Set.mem_iUnion.mpr ⟨n, B, ⟨hBn, hBℬ⟩, rfl⟩, hxB, ?_⟩
    exact Set.preimage_mono hBV
  have h𝒞_sigma : IsSigmaClosurePreserving 𝒞 := by
    refine ⟨𝒞seq, rfl, fun n 𝒜'' h𝒜'' => ?_⟩
    refine Set.Subset.antisymm ?_
      (Set.iUnion₂_subset fun C hC => closure_mono (Set.subset_sUnion_of_mem hC))
    let 𝒜' : Set (Set X) := {B ∈ ℬseq n ∩ ℬ | Subtype.val ⁻¹' B ∈ 𝒜''}
    have h𝒜'_sub : 𝒜' ⊆ ℬseq n := fun B hB => hB.1.1
    have h_union : ⋃₀ 𝒜'' = Subtype.val ⁻¹' (⋃₀ 𝒜') := by
      ext x
      constructor
      · rintro ⟨C, hC, hxC⟩
        obtain ⟨B, hB, rfl⟩ := h𝒜'' hC
        exact ⟨B, ⟨hB, hC⟩, hxC⟩
      · rintro ⟨B, ⟨_, hB𝒜''⟩, hxB⟩
        exact ⟨Subtype.val ⁻¹' B, hB𝒜'', hxB⟩
    have h_img_sub : Subtype.val '' (⋃₀ 𝒜'') ⊆ ⋃₀ 𝒜' := by
      rw [h_union]
      exact Set.image_preimage_subset _ _
    have h_cl_eq : closure (⋃₀ 𝒜') = ⋃₀ 𝒜' := by
      rw [hℬ_cp n 𝒜' h𝒜'_sub]
      ext y
      simp only [Set.mem_iUnion, Set.mem_sUnion, exists_prop]
      constructor
      · rintro ⟨B, hB, hy⟩
        rw [(hClopen B hB.1.2).isClosed.closure_eq] at hy
        exact ⟨B, hB, hy⟩
      · rintro ⟨B, hB, hy⟩
        exact ⟨B, hB, subset_closure hy⟩
    intro x hx
    rw [(Topology.IsInducing.subtypeVal).closure_eq_preimage_closure_image] at hx
    have hx1 : x ∈ Subtype.val ⁻¹' closure (⋃₀ 𝒜') :=
      Set.preimage_mono (closure_mono h_img_sub) hx
    rw [h_cl_eq, ← h_union] at hx1
    obtain ⟨C, hC, hxC⟩ := hx1
    exact Set.mem_iUnion₂.mpr ⟨C, hC, subset_closure hxC⟩
  have hM0F : Aux.L0061.IsM0 F := ⟨hT1F, hRegF, 𝒞, h𝒞_base, h𝒞_sigma, h𝒞_clopen⟩
  have hM1F : IsM1 F := ⟨hT1F, hRegF, 𝒞, h𝒞_base, h𝒞_sigma⟩
  have hM3F : IsM3 F := L0006 F hM1F
  exact ⟨hM0F, hM1F, hM3F⟩

end Proj
