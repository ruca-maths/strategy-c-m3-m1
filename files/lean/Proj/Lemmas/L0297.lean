import Proj.Statements.L0297

/-!
# Proof of Lemma `L-0297` (Property (P) passes to open and regular closed subspaces)

Ledger dependencies: none.

The formal proof takes the traces `Subtype.val ⁻¹' B` of the whole family on `↥Y`; the
restriction to the members lying inside `Y` (and hence regularity of `X`) is not needed.
-/

namespace Proj

/-- Common final step: the traces on `↥Y` of a closed closure-preserving family of subsets of
`X` whose members `B` satisfy `B = closure (B ∩ val '' O')` form a witness of property (P)
in the subspace. -/
private theorem L0297.aux_restrict {X : Type} [TopologicalSpace X] {Y : Set X}
    {O' : Set Y} {p : Y} {ℬ : Set (Set X)}
    (hcl : ∀ B ∈ ℬ, IsClosed B) (hcp : IsClosurePreserving ℬ)
    (heq : ∀ B ∈ ℬ, B = closure (B ∩ (Subtype.val '' O')))
    (hnb : ∀ U : Set Y, IsOpen U → p ∈ U →
      ∃ B ∈ ℬ, (p : X) ∈ B ∧ (Subtype.val ⁻¹' B : Set Y) ⊆ U) :
    ∃ 𝒞 : Set (Set Y),
      (∀ C ∈ 𝒞, IsClosed C) ∧
      IsClosurePreserving 𝒞 ∧
      (∀ U : Set Y, IsOpen U → p ∈ U → ∃ C ∈ 𝒞, p ∈ C ∧ C ⊆ U) ∧
      (∀ C ∈ 𝒞, C = closure (C ∩ O')) := by
  refine ⟨(fun B : Set X => (Subtype.val ⁻¹' B : Set Y)) '' ℬ, ?_, ?_, ?_, ?_⟩
  · rintro _ ⟨B, hB, rfl⟩
    exact (hcl B hB).preimage continuous_subtypeVal
  · intro 𝒜' h𝒜'
    have hclosed : ∀ A ∈ 𝒜', IsClosed A := by
      intro A hA
      obtain ⟨B, hB, rfl⟩ := h𝒜' hA
      exact (hcl B hB).preimage continuous_subtypeVal
    let 𝒜 : Set (Set X) := {B | B ∈ ℬ ∧ (Subtype.val ⁻¹' B : Set Y) ∈ 𝒜'}
    have h𝒜 : 𝒜 ⊆ ℬ := fun B hB => hB.1
    have hunion : ⋃₀ 𝒜' = (Subtype.val ⁻¹' (⋃₀ 𝒜) : Set Y) := by
      ext y
      constructor
      · rintro ⟨A, hA, hy⟩
        obtain ⟨B, hB, rfl⟩ := h𝒜' hA
        exact ⟨B, ⟨hB, hA⟩, hy⟩
      · rintro ⟨B, hB, hy⟩
        exact ⟨_, hB.2, hy⟩
    have hX : IsClosed (⋃₀ 𝒜) := by
      refine isClosed_of_closure_subset ?_
      rw [hcp 𝒜 h𝒜]
      refine Set.iUnion₂_subset fun B hB => ?_
      rw [(hcl B (h𝒜 hB)).closure_eq]
      exact Set.subset_sUnion_of_mem hB
    have hY : IsClosed (⋃₀ 𝒜') := by
      rw [hunion]
      exact hX.preimage continuous_subtypeVal
    rw [hY.closure_eq, Set.sUnion_eq_biUnion]
    exact Set.iUnion₂_congr fun A hA => (hclosed A hA).closure_eq.symm
  · intro U hU hpU
    obtain ⟨B, hB, hpB, hBU⟩ := hnb U hU hpU
    exact ⟨_, ⟨B, hB, rfl⟩, hpB, hBU⟩
  · rintro _ ⟨B, hB, rfl⟩
    ext y
    have himg : Subtype.val '' ((Subtype.val ⁻¹' B : Set Y) ∩ O') =
        B ∩ (Subtype.val '' O') := by
      rw [Set.inter_comm, Set.image_inter_preimage, Set.inter_comm]
    rw [closure_subtype, himg, ← heq B hB]
    rfl

/-- Ledger `L-0297` (no ledger dependencies). -/
theorem L0297 : L0297.Stmt := by
  intro X _ _ hP Y hY O' hO' p hp
  have hpcl : (p : X) ∈ closure (Subtype.val '' O') := closure_subtype.mp hp.1
  rcases hY with hY | ⟨W, hW, hYW⟩
  · -- `Y` open
    have hO : IsOpen (Subtype.val '' O') := hY.isOpenMap_subtypeVal O' hO'
    have hpnot : (p : X) ∉ Subtype.val '' O' := by
      rintro ⟨q, hq, hqp⟩
      exact hp.2 (Subtype.val_injective hqp ▸ hq)
    obtain ⟨ℬ, hcl, hcp, hnb, heq⟩ := hP _ hO p ⟨hpcl, hpnot⟩
    refine L0297.aux_restrict hcl hcp heq ?_
    intro U hU hpU
    obtain ⟨UX, hUX, hUXU⟩ := isOpen_induced_iff.mp hU
    have hpUX : (p : X) ∈ UX := by
      rw [← hUXU] at hpU
      exact hpU
    obtain ⟨B, hB, hpB, hBsub⟩ := hnb UX hUX hpUX
    refine ⟨B, hB, hpB, ?_⟩
    intro y hy
    rw [← hUXU]
    exact hBsub hy
  · -- `Y` regular closed
    obtain ⟨G, hG, hGO⟩ := isOpen_induced_iff.mp hO'
    have hWY : W ⊆ Y := hYW ▸ subset_closure
    have hOsub : G ∩ W ⊆ Subtype.val '' O' := by
      rintro x ⟨hxG, hxW⟩
      refine ⟨⟨x, hWY hxW⟩, ?_, rfl⟩
      rw [← hGO]
      exact hxG
    have hO'sub : Subtype.val '' O' ⊆ closure (G ∩ W) := by
      rintro _ ⟨q, hq, rfl⟩
      have hqG : (q : X) ∈ G := by
        rw [← hGO] at hq
        exact hq
      have hqW : (q : X) ∈ closure W := hYW ▸ q.property
      exact hG.inter_closure ⟨hqG, hqW⟩
    have hpO : (p : X) ∈ closure (G ∩ W) \ (G ∩ W) := by
      refine ⟨closure_minimal hO'sub isClosed_closure hpcl, fun h => ?_⟩
      obtain ⟨q, hq, hqp⟩ := hOsub h
      exact hp.2 (Subtype.val_injective hqp ▸ hq)
    obtain ⟨ℬ, hcl, hcp, hnb, heq⟩ := hP _ (hG.inter hW) p hpO
    refine L0297.aux_restrict hcl hcp ?_ ?_
    · intro B hB
      refine Set.Subset.antisymm ?_
        (closure_minimal Set.inter_subset_left (hcl B hB))
      calc B = closure (B ∩ (G ∩ W)) := heq B hB
        _ ⊆ closure (B ∩ (Subtype.val '' O')) :=
          closure_mono (Set.inter_subset_inter_right B hOsub)
    · intro U hU hpU
      obtain ⟨UX, hUX, hUXU⟩ := isOpen_induced_iff.mp hU
      have hpUX : (p : X) ∈ UX := by
        rw [← hUXU] at hpU
        exact hpU
      obtain ⟨B, hB, hpB, hBsub⟩ := hnb UX hUX hpUX
      refine ⟨B, hB, hpB, ?_⟩
      intro y hy
      rw [← hUXU]
      exact hBsub hy

end Proj
