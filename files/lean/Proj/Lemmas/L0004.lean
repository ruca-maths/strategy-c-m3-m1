import Proj.Statements.L0004

/-!
# Proof of Lemma `L-0004` (Subspace Closure Formula and Canonical Maximal Open Extension)

Formalizes ledger lemma `L-0004` (depends on: none).
-/

namespace Proj

/-- Ledger `L-0004`: Subspace closure formula `closure_Y A = closure_X A ∩ Y` and
properties of the canonical maximal open extension `W̃ := X \ closure (Y \ W)` for
any topological space `X : Type` and subset `Y : Set X`. -/
theorem L0004 : L0004.Stmt := by
  intro X _ Y
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro A hAY
    ext x
    constructor
    · rintro ⟨⟨y, hyY⟩, hy, rfl⟩
      refine ⟨?_, hyY⟩
      have hcl : closure ((Subtype.val ⁻¹' A) : Set Y) ⊆ Subtype.val ⁻¹' closure A :=
        closure_minimal (fun z hz => subset_closure hz)
          (isClosed_closure.preimage continuous_subtypeVal)
      exact hcl hy
    · rintro ⟨hxA, hxY⟩
      refine ⟨⟨x, hxY⟩, ?_, rfl⟩
      have hopen : IsOpen ((closure ((Subtype.val ⁻¹' A) : Set Y))ᶜ) :=
        isClosed_closure.isOpen_compl
      rw [isOpen_induced_iff] at hopen
      rcases hopen with ⟨U, hUopen, hUeq⟩
      have hsub : A ⊆ Uᶜ := by
        intro a ha haU
        have ha' : (⟨a, hAY ha⟩ : Y) ∈ Subtype.val ⁻¹' U := haU
        rw [hUeq] at ha'
        exact ha' (subset_closure ha)
      have hcl : closure A ⊆ Uᶜ := closure_minimal hsub hUopen.isClosed_compl
      have hxnU : (⟨x, hxY⟩ : Y) ∉ Subtype.val ⁻¹' U := hcl hxA
      rw [hUeq] at hxnU
      simpa using hxnU
  · intro W _
    exact isClosed_closure.isOpen_compl
  · intro W₁ W₂ h12 _
    exact Set.compl_subset_compl.mpr (closure_mono (Set.sdiff_subset_sdiff_right h12))
  · intro W hWY hWopen
    rw [isOpen_induced_iff] at hWopen
    rcases hWopen with ⟨U, hUopen, hUeq⟩
    ext x
    constructor
    · rintro ⟨hxcl, hxY⟩
      by_contra hxnW
      exact hxcl (subset_closure ⟨hxY, hxnW⟩)
    · intro hxW
      have hxY : x ∈ Y := hWY hxW
      have hsub : Y \ W ⊆ Uᶜ := by
        rintro y ⟨hyY, hynW⟩ hyU
        have hy' : (⟨y, hyY⟩ : Y) ∈ Subtype.val ⁻¹' U := hyU
        rw [hUeq] at hy'
        exact hynW hy'
      have hcl : closure (Y \ W) ⊆ Uᶜ := closure_minimal hsub hUopen.isClosed_compl
      have hxU : (⟨x, hxY⟩ : Y) ∈ Subtype.val ⁻¹' U := by
        rw [hUeq]
        exact hxW
      exact ⟨fun hxcl => hcl hxcl hxU, hxY⟩

end Proj
