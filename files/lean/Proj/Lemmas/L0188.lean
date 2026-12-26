import Proj.Statements.L0188

/-!
# Proof of Lemma `L-0188` (Locality of `A_H`, `K_H`, `C_CP`, `E_¬CP`)

The subspace closure formula is used through Mathlib's `closure_subtype`.
-/

namespace Proj

open Aux.L0188

/-- Subspace closure formula, in membership form. -/
private theorem L0188.aux_closure {X : Type} [TopologicalSpace X] {Y A : Set X} (hA : A ⊆ Y)
    (x : ↥Y) : x ∈ closure (Subtype.val ⁻¹' A : Set ↥Y) ↔ (x : X) ∈ closure A := by
  rw [closure_subtype, Subtype.image_preimage_coe, Set.inter_eq_right.mpr hA]

/-- Restricting a closure-preserving local family from `X` to `Y`. -/
private theorem L0188.aux_down {X : Type} [TopologicalSpace X] {Y V : Set X} (hV : IsOpen V)
    (hVY : V ⊆ Y) (p : ↥Y) (hp : (p : X) ∈ V) (𝒲 : Set (Set X))
    (ho : ∀ W ∈ 𝒲, IsOpen W) (hcp : IsClosurePreserving 𝒲)
    (hr : ∀ O : Set X, IsOpen O → (p : X) ∈ O → ∃ W ∈ 𝒲, W ⊆ O) :
    ∃ 𝒰 : Set (Set ↥Y), (∀ B ∈ 𝒰, IsOpen B) ∧ IsClosurePreserving 𝒰 ∧
      (∀ O : Set ↥Y, IsOpen O → p ∈ O → ∃ B ∈ 𝒰, B ⊆ O) ∧
      ∀ B ∈ 𝒰, Subtype.val '' B ∈ 𝒲 := by
  refine ⟨{B | Subtype.val '' B ∈ 𝒲}, ?_, ?_, ?_, fun B hB => hB⟩
  · intro B hB
    have h := (ho _ hB).preimage (continuous_subtypeVal (p := (· ∈ Y)))
    rwa [Set.preimage_image_eq _ Subtype.val_injective] at h
  · intro S hS
    ext x
    have h := hcp ((fun B : Set ↥Y => Subtype.val '' B) '' S)
      (by rintro _ ⟨B, hB, rfl⟩; exact hS hB)
    rw [closure_subtype, Set.sUnion_eq_biUnion, Set.image_iUnion₂]
    rw [Set.sUnion_image] at h
    rw [h]
    simp only [Set.mem_iUnion, Set.biUnion_image, closure_subtype]
  · intro O hO hpO
    obtain ⟨G, hG, rfl⟩ := isOpen_induced_iff.mp hO
    obtain ⟨W, hW, hWO⟩ := hr (G ∩ V) (hG.inter hV) ⟨hpO, hp⟩
    refine ⟨Subtype.val ⁻¹' W, ?_, fun x hx => (hWO hx).1⟩
    change Subtype.val '' (Subtype.val ⁻¹' W : Set ↥Y) ∈ 𝒲
    rwa [Subtype.image_preimage_coe,
      Set.inter_eq_right.mpr fun x hx => hVY (hWO hx).2]

/-- Extending a closure-preserving local family from `Y` to `X`. -/
private theorem L0188.aux_up {X : Type} [TopologicalSpace X] {Y V : Set X} (hV : IsOpen V)
    (hVY : closure V ⊆ Y) (p : ↥Y) (hp : (p : X) ∈ V) (𝒰 : Set (Set ↥Y))
    (ho : ∀ B ∈ 𝒰, IsOpen B) (hcp : IsClosurePreserving 𝒰)
    (hr : ∀ O : Set ↥Y, IsOpen O → p ∈ O → ∃ B ∈ 𝒰, B ⊆ O) :
    ∃ 𝒲 : Set (Set X), (∀ W ∈ 𝒲, IsOpen W) ∧ IsClosurePreserving 𝒲 ∧
      (∀ O : Set X, IsOpen O → (p : X) ∈ O → ∃ W ∈ 𝒲, W ⊆ O) ∧
      ∀ W ∈ 𝒲, W ⊆ Y ∧ (Subtype.val ⁻¹' W : Set ↥Y) ∈ 𝒰 := by
  have hVY' : V ⊆ Y := subset_closure.trans hVY
  refine ⟨{W | W ⊆ V ∧ (Subtype.val ⁻¹' W : Set ↥Y) ∈ 𝒰}, ?_, ?_, ?_,
    fun W hW => ⟨hW.1.trans hVY', hW.2⟩⟩
  · rintro W ⟨hWV, hW⟩
    obtain ⟨G, hG, hGW⟩ := isOpen_induced_iff.mp (ho _ hW)
    have : W = G ∩ V := by
      ext x
      constructor
      · intro hx
        have : (⟨x, hVY' (hWV hx)⟩ : ↥Y) ∈ (Subtype.val ⁻¹' G : Set ↥Y) := by
          rw [hGW]; exact hx
        exact ⟨this, hWV hx⟩
      · rintro ⟨hxG, hxV⟩
        have : (⟨x, hVY' hxV⟩ : ↥Y) ∈ (Subtype.val ⁻¹' W : Set ↥Y) := by
          rw [← hGW]; exact hxG
        exact this
    rw [this]
    exact hG.inter hV
  · intro S hS
    apply Set.Subset.antisymm
    · intro x hx
      have hSV : ⋃₀ S ⊆ V := Set.sUnion_subset fun W hW => (hS hW).1
      have hxY : x ∈ Y := hVY (closure_mono hSV hx)
      have hx' := (L0188.aux_closure (hSV.trans hVY') ⟨x, hxY⟩).mpr hx
      have h := hcp ((fun W : Set X => (Subtype.val ⁻¹' W : Set ↥Y)) '' S)
        (by rintro _ ⟨W, hW, rfl⟩; exact (hS hW).2)
      rw [Set.sUnion_image, ← Set.preimage_iUnion₂, ← Set.sUnion_eq_biUnion] at h
      rw [h, Set.biUnion_image] at hx'
      obtain ⟨W, hW, hxW⟩ := Set.mem_iUnion₂.mp hx'
      exact Set.mem_iUnion₂.mpr
        ⟨W, hW, (L0188.aux_closure ((hS hW).1.trans hVY') ⟨x, hxY⟩).mp hxW⟩
    · exact Set.iUnion₂_subset fun W hW => closure_mono (Set.subset_sUnion_of_mem hW)
  · intro O hO hpO
    obtain ⟨B, hB, hBO⟩ := hr (Subtype.val ⁻¹' (O ∩ V))
      ((hO.inter hV).preimage continuous_subtypeVal) ⟨hpO, hp⟩
    refine ⟨Subtype.val '' B, ⟨?_, ?_⟩, ?_⟩
    · rintro _ ⟨x, hx, rfl⟩; exact (hBO hx).2
    · rwa [Set.preimage_image_eq _ Subtype.val_injective]
    · rintro _ ⟨x, hx, rfl⟩; exact (hBO hx).1

private theorem L0188.aux_nhd {X : Type} [TopologicalSpace X] [RegularSpace X] {Y : Set X}
    {p : X} (hp : p ∈ interior Y) : ∃ V : Set X, IsOpen V ∧ p ∈ V ∧ closure V ⊆ Y := by
  obtain ⟨C, ⟨hC, hCc⟩, hCY⟩ :=
    (closed_nhds_basis p).mem_iff.mp (mem_interior_iff_mem_nhds.mp hp)
  exact ⟨interior C, isOpen_interior, mem_interior_iff_mem_nhds.mpr hC,
    (closure_minimal interior_subset hCc).trans hCY⟩

private theorem L0188.aux_AH {X : Type} [TopologicalSpace X] [RegularSpace X] (Y : Set X)
    (p : X) (hp : p ∈ interior Y) :
    p ∈ AH X ↔ (⟨p, interior_subset hp⟩ : ↥Y) ∈ AH ↥Y := by
  obtain ⟨V, hV, hpV, hVY⟩ := L0188.aux_nhd hp
  constructor
  · rintro ⟨𝒲, ho, hcp, hm, hr⟩
    obtain ⟨𝒰, ho', hcp', hr', h⟩ := L0188.aux_down hV (subset_closure.trans hVY)
      ⟨p, interior_subset hp⟩ hpV 𝒲 ho hcp hr
    exact ⟨𝒰, ho', hcp', fun B hB => closure_subtype.mpr (hm _ (h B hB)), hr'⟩
  · rintro ⟨𝒰, ho, hcp, hm, hr⟩
    obtain ⟨𝒲, ho', hcp', hr', h⟩ := L0188.aux_up hV hVY
      ⟨p, interior_subset hp⟩ hpV 𝒰 ho hcp hr
    exact ⟨𝒲, ho', hcp', fun W hW =>
      (L0188.aux_closure (h W hW).1 _).mp (hm _ (h W hW).2), hr'⟩

private theorem L0188.aux_CCP {X : Type} [TopologicalSpace X] [RegularSpace X] (Y : Set X)
    (p : X) (hp : p ∈ interior Y) :
    p ∈ CCP X ↔ (⟨p, interior_subset hp⟩ : ↥Y) ∈ CCP ↥Y := by
  obtain ⟨V, hV, hpV, hVY⟩ := L0188.aux_nhd hp
  constructor
  · rintro ⟨𝒲, ho, hcp, hm, hr⟩
    obtain ⟨𝒰, ho', hcp', hr', h⟩ := L0188.aux_down hV (subset_closure.trans hVY)
      ⟨p, interior_subset hp⟩ hpV 𝒲 ho hcp hr
    refine ⟨𝒰, ho', hcp', fun B hB => ?_, hr'⟩
    exact (Function.Injective.mem_set_image Subtype.val_injective).mp (hm _ (h B hB))
  · rintro ⟨𝒰, ho, hcp, hm, hr⟩
    obtain ⟨𝒲, ho', hcp', hr', h⟩ := L0188.aux_up hV hVY
      ⟨p, interior_subset hp⟩ hpV 𝒰 ho hcp hr
    exact ⟨𝒲, ho', hcp', fun W hW => hm _ (h W hW).2, hr'⟩

private theorem L0188.aux_trace {X : Type} {U : Set X} {A : Set X} {B : Set ↥U}
    (h : ∀ x : ↥U, (x : X) ∈ A ↔ x ∈ B) : Subtype.val '' B = A ∩ U := by
  ext x
  constructor
  · rintro ⟨y, hy, rfl⟩; exact ⟨(h y).mpr hy, y.property⟩
  · rintro ⟨hx, hxU⟩; exact ⟨⟨x, hxU⟩, (h ⟨x, hxU⟩).mp hx, rfl⟩

theorem L0188 : L0188.Stmt := by
  intro X _ _ _
  refine ⟨fun Y p hp => ⟨⟨L0188.aux_AH Y p hp, not_congr (L0188.aux_AH Y p hp)⟩,
    ⟨L0188.aux_CCP Y p hp, not_congr (L0188.aux_CCP Y p hp)⟩⟩, fun U hU => ?_⟩
  have hi : ∀ x : ↥U, (x : X) ∈ interior U := fun x => by rw [hU.interior_eq]; exact x.property
  have hA : ∀ x : ↥U, (x : X) ∈ AH X ↔ x ∈ AH ↥U := fun x => L0188.aux_AH U x (hi x)
  have hC : ∀ x : ↥U, (x : X) ∈ CCP X ↔ x ∈ CCP ↥U := fun x => L0188.aux_CCP U x (hi x)
  exact ⟨L0188.aux_trace hA, L0188.aux_trace fun x => not_congr (hA x),
    L0188.aux_trace hC, L0188.aux_trace fun x => not_congr (hC x)⟩

end Proj
