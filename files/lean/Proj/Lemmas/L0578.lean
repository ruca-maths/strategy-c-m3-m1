import Proj.Statements.L0578

/-!
# Proof of Lemma `L-0578`

Formalizes ledger lemma `L-0578` (depends on: none).
-/

namespace Proj

/-- Ledger `L-0578`:
If a topological space `Z : Type` (empty spaces allowed) satisfies `Proj.IsM1 Z`, then:
1. every open subspace `U : Set Z` (equipped with the subspace topology) satisfies
   `Proj.IsM1 U`, and
2. for every topological space `W : Type` (empty spaces allowed) and every
   homeomorphism `h : Z ≃ₜ W`, `Proj.IsM1 W` holds. -/
theorem L0578 : L0578.Stmt := by
  intro Z _ ⟨hT1, hReg, ℬ, hBase, ℬseq, hℬeq, hCP⟩
  constructor
  · -- Part 1: Open subspace `U` of `Z` satisfies `IsM1 U`.
    intro U hU
    refine ⟨inferInstance, inferInstance, ?_⟩
    let ℬseqU : ℕ → Set (Set U) := fun n => {V : Set U | (Subtype.val '' V) ∈ ℬseq n}
    let ℬU : Set (Set U) := ⋃ n : ℕ, ℬseqU n
    refine ⟨ℬU, ?_, ℬseqU, rfl, ?_⟩
    · -- `ℬU` is an open base for `U`.
      refine ⟨?_, ?_⟩
      · intro V hV
        rcases Set.mem_iUnion.mp hV with ⟨n, hn⟩
        have hopen : IsOpen (Subtype.val '' V) :=
          hBase.1 _ (hℬeq ▸ Set.mem_iUnion.mpr ⟨n, hn⟩)
        have hpre : (Subtype.val : U → Z) ⁻¹' (Subtype.val '' V) = V :=
          Set.preimage_image_eq V Subtype.val_injective
        rw [← hpre]
        exact hopen.preimage continuous_subtypeVal
      · intro u V hV hu
        have hopenV : IsOpen (Subtype.val '' V) :=
          hU.isOpenMap_subtypeVal V hV
        have huV : u.val ∈ Subtype.val '' V := ⟨u, hu, rfl⟩
        rcases hBase.2 u.val (Subtype.val '' V) hopenV huV with ⟨B, hB, huB, hBsub⟩
        rcases Set.mem_iUnion.mp (hℬeq ▸ hB) with ⟨n, hn⟩
        have hBsubU : B ⊆ Set.range (Subtype.val : U → Z) := by
          intro z hz
          rcases hBsub hz with ⟨v, _, rfl⟩
          exact ⟨v, rfl⟩
        let B' : Set U := (Subtype.val : U → Z) ⁻¹' B
        have himg : Subtype.val '' B' = B := Set.image_preimage_eq_of_subset hBsubU
        refine ⟨B', Set.mem_iUnion.mpr ⟨n, ?_⟩, huB, ?_⟩
        · change Subtype.val '' B' ∈ ℬseq n
          rwa [himg]
        · intro x hx
          rcases hBsub hx with ⟨v, hv, hxv⟩
          have : x = v := Subtype.val_injective hxv.symm
          exact this ▸ hv
    · -- Each `ℬseqU n` is closure-preserving in `U`.
      intro n 𝒜' h𝒜'
      let 𝒜 : Set (Set Z) := (fun V : Set U => Subtype.val '' V) '' 𝒜'
      have h𝒜sub : 𝒜 ⊆ ℬseq n := by
        rintro _ ⟨V, hV, rfl⟩
        exact h𝒜' hV
      have hcl : ∀ S : Set U, closure S = (Subtype.val : U → Z) ⁻¹' closure (Subtype.val '' S) :=
        fun S => Topology.IsInducing.subtypeVal.closure_eq_preimage_closure_image S
      have hsUnion : Subtype.val '' (⋃₀ 𝒜') = ⋃₀ 𝒜 := by
        simp only [𝒜, Set.image_sUnion, Set.sUnion_image]
      rw [hcl (⋃₀ 𝒜'), hsUnion, hCP n 𝒜 h𝒜sub]
      ext u
      simp only [𝒜, Set.mem_preimage, Set.mem_iUnion, Set.mem_image, exists_prop,
        exists_exists_and_eq_and]
      refine exists_congr fun V => and_congr_right fun _ => ?_
      rw [hcl V]
      rfl
  · -- Part 2: Homeomorphic image `W` of `Z` satisfies `IsM1 W`.
    intro W _ h
    have hT1W : T1Space W := h.symm.isEmbedding.t1Space
    have hRegW : RegularSpace W := h.symm.isInducing.regularSpace
    refine ⟨hT1W, hRegW, ?_⟩
    let ℬseqW : ℕ → Set (Set W) := fun n => (fun B : Set Z => h '' B) '' ℬseq n
    let ℬW : Set (Set W) := ⋃ n : ℕ, ℬseqW n
    refine ⟨ℬW, ?_, ℬseqW, rfl, ?_⟩
    · -- `ℬW` is an open base for `W`.
      refine ⟨?_, ?_⟩
      · intro S hS
        rcases Set.mem_iUnion.mp hS with ⟨n, B, hB, rfl⟩
        exact h.isOpenMap B (hBase.1 B (hℬeq ▸ Set.mem_iUnion.mpr ⟨n, hB⟩))
      · intro w O hO hw
        have hwO : h.symm w ∈ h ⁻¹' O := by
          simpa using hw
        rcases hBase.2 (h.symm w) (h ⁻¹' O) (hO.preimage h.continuous) hwO with ⟨B, hB, hwB, hBsub⟩
        rcases Set.mem_iUnion.mp (hℬeq ▸ hB) with ⟨n, hn⟩
        refine ⟨h '' B, Set.mem_iUnion.mpr ⟨n, B, hn, rfl⟩, ?_, ?_⟩
        · exact ⟨h.symm w, hwB, h.apply_symm_apply w⟩
        · rintro _ ⟨z, hz, rfl⟩
          exact hBsub hz
    · -- Each `ℬseqW n` is closure-preserving in `W`.
      intro n 𝒮' h𝒮'
      let 𝒮 : Set (Set Z) := (fun S : Set W => h ⁻¹' S) '' 𝒮'
      have h𝒮sub : 𝒮 ⊆ ℬseq n := by
        rintro _ ⟨S, hS, rfl⟩
        rcases h𝒮' hS with ⟨B, hB, rfl⟩
        simpa [Set.preimage_image_eq B h.injective] using hB
      have hsUnion : h '' (⋃₀ 𝒮) = ⋃₀ 𝒮' := by
        simp only [𝒮, Set.sUnion_image, Set.image_iUnion₂, Set.image_preimage_eq _ h.surjective]
        exact Set.sUnion_eq_biUnion.symm
      rw [← hsUnion, ← h.image_closure, hCP n 𝒮 h𝒮sub, Set.image_iUnion₂]
      simp only [𝒮, Set.mem_image, Set.iUnion_exists, Set.biUnion_and', Set.iUnion_iUnion_eq_right]
      refine Set.iUnion₂_congr fun S _ => ?_
      rw [h.image_closure, Set.image_preimage_eq S h.surjective]

end Proj
