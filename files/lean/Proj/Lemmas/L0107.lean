import Proj.Statements.L0107
import Proj.Lemmas.L0004

/-!
# Proof of Lemma `L-0107` (Closed σ-CP Quasi-Bases and Subspace Heritability of `M₂`)

Formalizes ledger lemma `L-0107` (depends on: `Proj.L0004`).
-/

namespace Proj

/-- Ledger `L-0107`:
1. Every `M₂` space `Z : Type` admits a σ-closure-preserving quasi-base `𝒬`
   consisting of closed sets.
2. Every subspace `↥Y` (`Y : Set Z`) of an `M₂` space `Z : Type` is an `M₂` space.
   In particular, every subspace `↥Y` (`Y : Set X`) of an `M₁` space `X : Type` is
   an `M₂` space.

Depends on `Proj.L0004`. -/
theorem L0107 : L0107.Stmt := by
  have hpart1 : ∀ (Z : Type) [TopologicalSpace Z], Aux.L0107.IsM2 Z →
      (∃ 𝒬 : Set (Set Z),
        Aux.L0107.IsSemiBase 𝒬 ∧ IsSigmaClosurePreserving 𝒬 ∧ ∀ Q ∈ 𝒬, IsClosed Q) := by
    intro Z _ ⟨_, _, ℬ, hℬ_sb, ℬseq, hℬ_eq, hℬ_cp⟩
    let 𝒬seq : ℕ → Set (Set Z) := fun n => closure '' ℬseq n
    let 𝒬 : Set (Set Z) := ⋃ n, 𝒬seq n
    have h𝒬_closed : ∀ Q ∈ 𝒬, IsClosed Q := by
      intro Q hQ
      rcases Set.mem_iUnion.mp hQ with ⟨n, B, _, rfl⟩
      exact isClosed_closure
    have h𝒬_scp : IsSigmaClosurePreserving 𝒬 := by
      refine ⟨𝒬seq, rfl, fun n 𝒬' h𝒬' => ?_⟩
      let ℬ' : Set (Set Z) := {B ∈ ℬseq n | closure B ∈ 𝒬'}
      have hU_eq : ⋃₀ 𝒬' = ⋃ B ∈ ℬ', closure B := by
        ext z
        simp only [Set.mem_sUnion, Set.mem_iUnion, exists_prop]
        constructor
        · rintro ⟨Q, hQ, hz⟩
          rcases h𝒬' hQ with ⟨B, hB, rfl⟩
          exact ⟨B, ⟨hB, hQ⟩, hz⟩
        · rintro ⟨B, ⟨_, hB⟩, hz⟩
          exact ⟨closure B, hB, hz⟩
      have hcl_eq : closure (⋃₀ ℬ') = ⋃ B ∈ ℬ', closure B :=
        hℬ_cp n ℬ' (fun B hB => hB.1)
      have hU_closed : IsClosed (⋃₀ 𝒬') := by
        rw [hU_eq, ← hcl_eq]
        exact isClosed_closure
      rw [hU_closed.closure_eq]
      ext z
      simp only [Set.mem_sUnion, Set.mem_iUnion, exists_prop]
      constructor
      · rintro ⟨Q, hQ, hz⟩
        exact ⟨Q, hQ, subset_closure hz⟩
      · rintro ⟨Q, hQ, hz⟩
        have hQ_closed : IsClosed Q := h𝒬_closed Q (Set.mem_iUnion.mpr ⟨n, h𝒬' hQ⟩)
        rw [hQ_closed.closure_eq] at hz
        exact ⟨Q, hQ, hz⟩
    have h𝒬_sb : Aux.L0107.IsSemiBase 𝒬 := by
      intro z U hUopen hzU
      obtain ⟨V, ⟨hzV, hVopen⟩, hVcl⟩ := (hasBasis_opens_closure z).mem_iff.mp (hUopen.mem_nhds hzU)
      obtain ⟨B, hB, hzB, hBV⟩ := hℬ_sb z V hVopen hzV
      rw [hℬ_eq] at hB
      rcases Set.mem_iUnion.mp hB with ⟨n, hBn⟩
      refine ⟨closure B, Set.mem_iUnion.mpr ⟨n, B, hBn, rfl⟩, ?_, ?_⟩
      · exact interior_mono subset_closure hzB
      · exact (closure_mono hBV).trans hVcl
    exact ⟨𝒬, h𝒬_sb, h𝒬_scp, h𝒬_closed⟩
  have hpart2 : ∀ (Z : Type) [TopologicalSpace Z], Aux.L0107.IsM2 Z →
      ∀ Y : Set Z, Aux.L0107.IsM2 Y := by
    intro Z _ hZ Y
    have : T1Space Z := hZ.1
    have : RegularSpace Z := hZ.2.1
    obtain ⟨𝒬, h𝒬_sb, ⟨𝒬seq, h𝒬_eq, h𝒬_cp⟩, h𝒬_closed⟩ := hpart1 Z hZ
    let 𝒬Yseq : ℕ → Set (Set Y) := fun n => (fun Q : Set Z => (Subtype.val ⁻¹' Q : Set Y)) '' 𝒬seq n
    let 𝒬Y : Set (Set Y) := ⋃ n, 𝒬Yseq n
    refine ⟨inferInstance, inferInstance, 𝒬Y, ?_, 𝒬Yseq, rfl, fun n 𝒬' h𝒬' => ?_⟩
    · intro y U hUopen hyU
      rw [isOpen_induced_iff] at hUopen
      rcases hUopen with ⟨UZ, hUZopen, hUZeq⟩
      have hyUZ : y.val ∈ UZ := by
        change y ∈ Subtype.val ⁻¹' UZ
        rw [hUZeq]
        exact hyU
      obtain ⟨Q, hQ, hyQ, hQUZ⟩ := h𝒬_sb y.val UZ hUZopen hyUZ
      rw [h𝒬_eq] at hQ
      rcases Set.mem_iUnion.mp hQ with ⟨n, hQn⟩
      refine ⟨Subtype.val ⁻¹' Q, Set.mem_iUnion.mpr ⟨n, Q, hQn, rfl⟩, ?_, ?_⟩
      · have hpre : (Subtype.val ⁻¹' interior Q : Set Y) ⊆ interior (Subtype.val ⁻¹' Q) :=
          interior_maximal (Set.preimage_mono interior_subset)
            (isOpen_interior.preimage continuous_subtypeVal)
        exact hpre hyQ
      · rw [← hUZeq]
        exact Set.preimage_mono hQUZ
    · let 𝒬Z' : Set (Set Z) := {Q ∈ 𝒬seq n | (Subtype.val ⁻¹' Q : Set Y) ∈ 𝒬'}
      have hU_eq : ⋃₀ 𝒬' = Subtype.val ⁻¹' (⋃₀ 𝒬Z') := by
        ext y
        simp only [Set.mem_sUnion, Set.mem_preimage]
        constructor
        · rintro ⟨R, hR, hyR⟩
          rcases h𝒬' hR with ⟨Q, hQ, rfl⟩
          exact ⟨Q, ⟨hQ, hR⟩, hyR⟩
        · rintro ⟨Q, ⟨_, hQ⟩, hyQ⟩
          exact ⟨Subtype.val ⁻¹' Q, hQ, hyQ⟩
      have hZ_closed : IsClosed (⋃₀ 𝒬Z') := by
        have h1 : closure (⋃₀ 𝒬Z') = ⋃ Q ∈ 𝒬Z', closure Q :=
          h𝒬_cp n 𝒬Z' (fun Q hQ => hQ.1)
        have h2 : ⋃ Q ∈ 𝒬Z', closure Q = ⋃₀ 𝒬Z' := by
          ext z
          simp only [Set.mem_iUnion, Set.mem_sUnion, exists_prop]
          constructor
          · rintro ⟨Q, hQ, hz⟩
            have hQc : IsClosed Q := h𝒬_closed Q (h𝒬_eq ▸ Set.mem_iUnion.mpr ⟨n, hQ.1⟩)
            rw [hQc.closure_eq] at hz
            exact ⟨Q, hQ, hz⟩
          · rintro ⟨Q, hQ, hz⟩
            exact ⟨Q, hQ, subset_closure hz⟩
        rw [← h2, ← h1]
        exact isClosed_closure
      have hY_closed : IsClosed (⋃₀ 𝒬') := by
        rw [hU_eq]
        exact hZ_closed.preimage continuous_subtypeVal
      rw [hY_closed.closure_eq]
      ext y
      simp only [Set.mem_sUnion, Set.mem_iUnion, exists_prop]
      constructor
      · rintro ⟨R, hR, hy⟩
        exact ⟨R, hR, subset_closure hy⟩
      · rintro ⟨R, hR, hy⟩
        rcases h𝒬' hR with ⟨Q, hQ, rfl⟩
        have hQc : IsClosed Q := h𝒬_closed Q (h𝒬_eq ▸ Set.mem_iUnion.mpr ⟨n, hQ⟩)
        have hRc : IsClosed (Subtype.val ⁻¹' Q : Set Y) := hQc.preimage continuous_subtypeVal
        rw [hRc.closure_eq] at hy
        exact ⟨Subtype.val ⁻¹' Q, hR, hy⟩
  refine ⟨fun Z _ hZ => ⟨hpart1 Z hZ, hpart2 Z hZ⟩, ?_⟩
  intro X _ ⟨hT1, hReg, ℬ, hℬ_ob, hℬ_scp⟩ Y
  have hX_M2 : Aux.L0107.IsM2 X := by
    refine ⟨hT1, hReg, ℬ, ?_, hℬ_scp⟩
    intro x U hUopen hxU
    obtain ⟨B, hB, hxB, hBU⟩ := hℬ_ob.2 x U hUopen hxU
    refine ⟨B, hB, ?_, hBU⟩
    rw [(hℬ_ob.1 B hB).interior_eq]
    exact hxB
  exact hpart2 X hX_M2 Y

end Proj
