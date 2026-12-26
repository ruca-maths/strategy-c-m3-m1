import Proj.Statements.L0027

/-!
# Proof of Lemma `L-0027`

Conditional hereditary M₁ property under boundary preservation, plus open and dense
subspaces of M₁ spaces (no prior ledger dependencies).
-/

namespace Proj

private lemma isM1_subtype_of_boundary {X : Type} [TopologicalSpace X] {F : Set X}
    (hM1 : IsM1 X) {ℬ : Set (Set X)}
    (hBase : IsOpenBase ℬ) (hSigma : IsSigmaClosurePreserving ℬ)
    (hBdry : ∀ B ∈ ℬ,
      closure B ∩ F ⊆ Subtype.val '' closure ((Subtype.val ⁻¹' B) : Set F)) :
    IsM1 (↥F) := by
  rcases hM1 with ⟨hT1, hReg, _⟩
  let _ : T1Space X := hT1
  let _ : RegularSpace X := hReg
  refine ⟨inferInstance, inferInstance, ?_⟩
  let restrict : Set X → Set F := fun B => (Subtype.val ⁻¹' B : Set F)
  let ℬF : Set (Set F) := restrict '' ℬ
  rcases hSigma with ⟨ℬseq, hℬeq, hCP⟩
  let ℬFseq : ℕ → Set (Set F) := fun n => restrict '' ℬseq n
  refine ⟨ℬF, ⟨?_, ?_⟩, ⟨ℬFseq, ?_, ?_⟩⟩
  · rintro _ ⟨B, hB, rfl⟩
    exact (hBase.1 B hB).preimage continuous_subtypeVal
  · intro ⟨x, hxF⟩ W hWopen hxW
    rw [isOpen_induced_iff] at hWopen
    rcases hWopen with ⟨U, hUopen, rfl⟩
    rcases hBase.2 x U hUopen hxW with ⟨B, hB, hxB, hBU⟩
    refine ⟨restrict B, ⟨B, hB, rfl⟩, hxB, ?_⟩
    intro z hz
    exact hBU hz
  · ext A
    simp only [ℬF, ℬFseq, hℬeq, Set.mem_image, Set.mem_iUnion]
    constructor
    · rintro ⟨B, ⟨n, hBn⟩, rfl⟩
      exact ⟨n, B, hBn, rfl⟩
    · rintro ⟨n, B, hBn, rfl⟩
      exact ⟨B, ⟨n, hBn⟩, rfl⟩
  · intro n 𝒜' h𝒜'
    let 𝒜 : Set (Set X) := {B ∈ ℬseq n | restrict B ∈ 𝒜'}
    have h𝒜sub : 𝒜 ⊆ ℬseq n := fun _ hB => hB.1
    have himg : Subtype.val '' (⋃₀ 𝒜') ⊆ ⋃₀ 𝒜 := by
      rintro _ ⟨⟨y, hyF⟩, ⟨A, hA𝒜', hyA⟩, rfl⟩
      rcases h𝒜' hA𝒜' with ⟨B, hBn, rfl⟩
      exact ⟨B, ⟨hBn, hA𝒜'⟩, hyA⟩
    apply Set.Subset.antisymm
    · intro z hz
      have hzX : (z : X) ∈ Subtype.val '' closure (⋃₀ 𝒜') := ⟨z, hz, rfl⟩
      have h1 : (z : X) ∈ closure (Subtype.val '' (⋃₀ 𝒜')) :=
        image_closure_subset_closure_image continuous_subtypeVal hzX
      have h2 : (z : X) ∈ closure (⋃₀ 𝒜) := closure_mono himg h1
      rw [hCP n 𝒜 h𝒜sub] at h2
      simp only [Set.mem_iUnion, exists_prop] at h2
      rcases h2 with ⟨B, hB𝒜, hzB⟩
      have hBℬ : B ∈ ℬ := by
        rw [hℬeq]
        exact Set.mem_iUnion.mpr ⟨n, hB𝒜.1⟩
      have hsub : (z : X) ∈ Subtype.val '' closure (restrict B) :=
        hBdry B hBℬ ⟨hzB, z.property⟩
      rcases hsub with ⟨w, hwcl, hwval⟩
      have hw : w = z := Subtype.val_injective hwval
      subst hw
      exact Set.mem_biUnion hB𝒜.2 hwcl
    · exact Set.iUnion₂_subset fun A hA => closure_mono (Set.subset_sUnion_of_mem hA)

/-- Ledger `L-0027`: Conditional hereditary M₁ property and open / dense subspaces. -/
theorem L0027 : L0027.Stmt := by
  intro X _ F
  refine ⟨?_, ?_, ?_⟩
  · rintro hM1 ⟨ℬ, hBase, hSigma, hBdry⟩
    exact isM1_subtype_of_boundary hM1 hBase hSigma hBdry
  · intro hM1 hOpen
    rcases hM1 with ⟨hT1, hReg, ℬ, hBase, hSigma⟩
    refine isM1_subtype_of_boundary ⟨hT1, hReg, ℬ, hBase, hSigma⟩ hBase hSigma ?_
    intro B _ x ⟨hxcl, hxF⟩
    refine ⟨⟨x, hxF⟩, ?_, rfl⟩
    rw [mem_closure_iff]
    intro W hWopen hxW
    rw [isOpen_induced_iff] at hWopen
    rcases hWopen with ⟨U, hUopen, rfl⟩
    have hUOopen : IsOpen (U ∩ F) := hUopen.inter hOpen
    have hne : ((U ∩ F) ∩ B).Nonempty := (mem_closure_iff.mp hxcl) (U ∩ F) hUOopen ⟨hxW, hxF⟩
    rcases hne with ⟨y, ⟨hyU, hyF⟩, hyB⟩
    exact ⟨⟨y, hyF⟩, hyU, hyB⟩
  · intro hM1 hDense
    rcases hM1 with ⟨hT1, hReg, ℬ, hBase, hSigma⟩
    refine isM1_subtype_of_boundary ⟨hT1, hReg, ℬ, hBase, hSigma⟩ hBase hSigma ?_
    intro B hB x ⟨hxcl, hxF⟩
    refine ⟨⟨x, hxF⟩, ?_, rfl⟩
    rw [mem_closure_iff]
    intro W hWopen hxW
    rw [isOpen_induced_iff] at hWopen
    rcases hWopen with ⟨U, hUopen, rfl⟩
    have hUBnonempty : (U ∩ B).Nonempty := (mem_closure_iff.mp hxcl) U hUopen hxW
    have hne : ((U ∩ B) ∩ F).Nonempty :=
      hDense.inter_open_nonempty (U ∩ B) (hUopen.inter (hBase.1 B hB)) hUBnonempty
    rcases hne with ⟨y, ⟨hyU, hyB⟩, hyF⟩
    exact ⟨⟨y, hyF⟩, hyU, hyB⟩

end Proj
