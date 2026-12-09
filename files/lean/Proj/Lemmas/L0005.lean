import Proj.Statements.L0005
import Proj.Lemmas.L0004

/-!
# Proof of Lemma `L-0005` (Hereditary Property of `M₃` Spaces)

Formalizes ledger lemma `L-0005`, reusing `Proj.L0004` for the subspace closure
formula and canonical maximal open extension `W̃`.
-/

namespace Proj

/-- Ledger `L-0005`: Every subspace `Y : Set X` (equipped with the subspace
topology `Subtype.instTopologicalSpace`) of an M₃ space `X : Type` is an M₃ space. -/
theorem L0005 : L0005.Stmt := by
  intro X _ Y hM3
  rcases hM3 with ⟨hT1, S, hS1, hS2⟩
  rcases L0004 X Y with ⟨hcl, hWopen_tilde, hWmono_tilde, hWeq_tilde⟩
  let Wtilde : Set X → Set X := fun W => (closure (Y \ W))ᶜ
  refine ⟨inferInstance, ?_⟩
  refine ⟨fun W n => Subtype.val ⁻¹' S (Wtilde (Subtype.val '' W)) n, ?_, ?_⟩
  · intro W hWopen
    have hWt_open : IsOpen (Wtilde (Subtype.val '' W)) :=
      hWopen_tilde (Subtype.val '' W) (Subtype.coe_image_subset Y W)
    rcases hS1 (Wtilde (Subtype.val '' W)) hWt_open with ⟨hSn_open, hSunion, hScl_union⟩
    have hpre_eq : Subtype.val ⁻¹' (Wtilde (Subtype.val '' W)) = W := by
      have hWeq : Wtilde (Subtype.val '' W) ∩ Y = Subtype.val '' W :=
        hWeq_tilde (Subtype.val '' W) (Subtype.coe_image_subset Y W) (by
          simpa [Subtype.val_injective.preimage_image] using hWopen)
      ext y
      constructor
      · intro hy
        have hy' : y.val ∈ Wtilde (Subtype.val '' W) ∩ Y := ⟨hy, y.property⟩
        rw [hWeq] at hy'
        rcases hy' with ⟨z, hzW, hzy⟩
        exact Subtype.ext hzy ▸ hzW
      · intro hyW
        have hy' : y.val ∈ Subtype.val '' W := ⟨y, hyW, rfl⟩
        rw [← hWeq] at hy'
        exact hy'.1
    have hUnion : W = ⋃ n : ℕ, Subtype.val ⁻¹' S (Wtilde (Subtype.val '' W)) n := by
      rw [← Set.preimage_iUnion, ← hSunion, hpre_eq]
    refine ⟨fun n => (hSn_open n).preimage continuous_subtypeVal, hUnion, ?_⟩
    apply Set.Subset.antisymm
    · intro y hy
      rw [hUnion, Set.mem_iUnion] at hy
      rcases hy with ⟨n, hn⟩
      exact Set.mem_iUnion.mpr ⟨n, subset_closure hn⟩
    · intro y hy
      rw [Set.mem_iUnion] at hy
      rcases hy with ⟨n, hyn⟩
      let S_Wn : Set X := S (Wtilde (Subtype.val '' W)) n
      have hcl_sub : closure ((Subtype.val ⁻¹' S_Wn) : Set Y) ⊆
          Subtype.val ⁻¹' closure S_Wn := by
        have hsub : Subtype.val '' ((Subtype.val ⁻¹' S_Wn) : Set Y) ⊆ Y :=
          Subtype.coe_image_subset Y _
        have hcl_eq := hcl _ hsub
        intro z hz
        have hz' : z.val ∈ (Subtype.val : Y → X) '' closure (Subtype.val ⁻¹'
            ((Subtype.val : Y → X) '' ((Subtype.val ⁻¹' S_Wn) : Set Y))) := by
          rw [Subtype.val_injective.preimage_image]
          exact ⟨z, hz, rfl⟩
        rw [hcl_eq] at hz'
        exact closure_mono (Set.image_preimage_subset _ _) hz'.1
      have hy_cl : y.val ∈ closure S_Wn := hcl_sub hyn
      have hy_Wt : y.val ∈ Wtilde (Subtype.val '' W) := by
        rw [hScl_union, Set.mem_iUnion]
        exact ⟨n, hy_cl⟩
      rw [← hpre_eq]
      exact hy_Wt
  · intro W₁ W₂ _ _ h12 n
    have hWt_1 : IsOpen (Wtilde (Subtype.val '' W₁)) :=
      hWopen_tilde _ (Subtype.coe_image_subset Y W₁)
    have hWt_2 : IsOpen (Wtilde (Subtype.val '' W₂)) :=
      hWopen_tilde _ (Subtype.coe_image_subset Y W₂)
    have hWt_sub : Wtilde (Subtype.val '' W₁) ⊆ Wtilde (Subtype.val '' W₂) :=
      hWmono_tilde _ _ (Set.image_mono h12) (Subtype.coe_image_subset Y W₂)
    exact Set.preimage_mono (hS2 _ _ hWt_1 hWt_2 hWt_sub n)

end Proj
