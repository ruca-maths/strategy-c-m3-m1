import Proj.Statements.L0037
import Proj.Lemmas.L0013

/-!
# Proof of Lemma `L-0037` (Monotone Extension Operator from Closed Subspaces in `M₃` Spaces)

Formalizes ledger lemma `L-0037` (depends on: `Proj.L0013`).
-/

namespace Proj

/-- Ledger `L-0037`: For every M₃ topological space `X : Type` and every closed
subset `F : Set X`, there exists a map `κ : Set X → Set X` taking each
subspace-open set `V ∈ τF` to an open set `κ V` in `X` satisfying extension
(`κ V ∩ F = V`), disjointness preservation, and monotonicity. -/
theorem L0037 : L0037.Stmt := by
  intro X _ hM3 F hF
  have : T1Space X := hM3.1
  rcases L0013 X hM3 with ⟨_, _, H, hH_sep, hH_mono⟩
  let H' : Set X → Set X → Set X := fun A B => H A B \ closure (H B A)
  have hH'_open : ∀ A B : Set X, IsClosed A → IsClosed B → Disjoint A B →
      IsOpen (H' A B) := by
    intro A B hA hB hAB
    exact (hH_sep A B hA hB hAB).1.sdiff isClosed_closure
  have hH'_sub : ∀ A B : Set X, IsClosed A → IsClosed B → Disjoint A B →
      A ⊆ H' A B := by
    intro A B hA hB hAB x hxA
    refine ⟨(hH_sep A B hA hB hAB).2.1 hxA, ?_⟩
    intro hx_cl
    exact (hH_sep B A hB hA hAB.symm).2.2 hx_cl hxA
  have hH'_compl : ∀ A B : Set X, IsClosed A → IsClosed B → Disjoint A B →
      H' A B ⊆ Bᶜ := by
    intro A B hA hB hAB x hx
    exact (hH_sep A B hA hB hAB).2.2 (subset_closure hx.1)
  have hH'_mono : ∀ A B A' B' : Set X,
      IsClosed A → IsClosed B → Disjoint A B →
      IsClosed A' → IsClosed B' → Disjoint A' B' →
      A ⊆ A' → B' ⊆ B → H' A B ⊆ H' A' B' := by
    intro A B A' B' hA hB hAB hA' hB' hAB' hAA' hB'B
    refine Set.sdiff_subset_sdiff ?_ ?_
    · exact hH_mono A B A' B' hA hB hAB hA' hB' hAB' hAA' hB'B
    · exact closure_mono (hH_mono B' A' B A hB' hA' hAB'.symm hB hA hAB.symm hB'B hAA')
  have hH'_disj : ∀ A B : Set X, H' A B ∩ H' B A = ∅ := by
    intro A B
    rw [Set.eq_empty_iff_forall_notMem]
    intro y ⟨hy1, hy2⟩
    exact hy2.2 (subset_closure hy1.1)
  let τF : Set (Set X) := {V : Set X | ∃ U : Set X, IsOpen U ∧ V = U ∩ F}
  have hV_sub_F : ∀ V ∈ τF, V ⊆ F := by
    intro V ⟨U, _, hV⟩
    rw [hV]
    exact Set.inter_subset_right
  have hFV_closed : ∀ V ∈ τF, IsClosed (F \ V) := by
    intro V ⟨U, hU, hV⟩
    have h_eq : F \ V = F \ U := by
      rw [hV]
      ext x
      exact ⟨fun ⟨hxF, hx⟩ => ⟨hxF, fun hxU => hx ⟨hxU, hxF⟩⟩,
        fun ⟨hxF, hxU⟩ => ⟨hxF, fun ⟨h1, _⟩ => hxU h1⟩⟩
    rw [h_eq]
    exact hF.sdiff hU
  let κ : Set X → Set X := fun V => ⋃ x ∈ V, H' {x} (F \ V)
  refine ⟨κ, ?_, ?_, ?_, ?_⟩
  · intro V hV
    refine isOpen_biUnion fun x hx => ?_
    exact hH'_open {x} (F \ V) isClosed_singleton (hFV_closed V hV)
      (Set.disjoint_singleton_left.mpr fun h => h.2 hx)
  · intro V hV
    ext x
    constructor
    · intro ⟨hxκ, hxF⟩
      rw [Set.mem_iUnion₂] at hxκ
      rcases hxκ with ⟨y, hyV, hxy⟩
      have hx_not : x ∉ F \ V :=
        hH'_compl {y} (F \ V) isClosed_singleton (hFV_closed V hV)
          (Set.disjoint_singleton_left.mpr fun h => h.2 hyV) hxy
      by_contra hxV
      exact hx_not ⟨hxF, hxV⟩
    · intro hxV
      refine ⟨Set.mem_iUnion₂.mpr ⟨x, hxV, ?_⟩, hV_sub_F V hV hxV⟩
      exact hH'_sub {x} (F \ V) isClosed_singleton (hFV_closed V hV)
        (Set.disjoint_singleton_left.mpr fun h => h.2 hxV) (Set.mem_singleton x)
  · intro V₁ hV1 V₂ hV2 h12
    rw [Set.eq_empty_iff_forall_notMem]
    intro y ⟨hy1, hy2⟩
    rw [Set.mem_iUnion₂] at hy1 hy2
    rcases hy1 with ⟨x₁, hx1, hy1⟩
    rcases hy2 with ⟨x₂, hx2, hy2⟩
    have hx1_not : x₁ ∉ V₂ := fun h => by
      have : x₁ ∈ V₁ ∩ V₂ := ⟨hx1, h⟩
      rw [h12] at this
      exact this
    have hx2_not : x₂ ∉ V₁ := fun h => by
      have : x₂ ∈ V₁ ∩ V₂ := ⟨h, hx2⟩
      rw [h12] at this
      exact this
    have hsub : H' {x₁} (F \ V₁) ⊆ H' (F \ V₂) {x₂} := by
      refine hH'_mono {x₁} (F \ V₁) (F \ V₂) {x₂}
        isClosed_singleton (hFV_closed V₁ hV1)
        (Set.disjoint_singleton_left.mpr fun h => h.2 hx1)
        (hFV_closed V₂ hV2) isClosed_singleton
        (Set.disjoint_singleton_right.mpr fun h => h.2 hx2)
        (Set.singleton_subset_iff.mpr ⟨hV_sub_F V₁ hV1 hx1, hx1_not⟩)
        (Set.singleton_subset_iff.mpr ⟨hV_sub_F V₂ hV2 hx2, hx2_not⟩)
    have hy_in : y ∈ H' (F \ V₂) {x₂} ∩ H' {x₂} (F \ V₂) := ⟨hsub hy1, hy2⟩
    rw [hH'_disj] at hy_in
    exact hy_in
  · intro V₁ hV1 V₂ hV2 h12 y hy
    rw [Set.mem_iUnion₂] at hy ⊢
    rcases hy with ⟨x, hx1, hyx⟩
    refine ⟨x, h12 hx1, ?_⟩
    refine hH'_mono {x} (F \ V₁) {x} (F \ V₂)
      isClosed_singleton (hFV_closed V₁ hV1)
      (Set.disjoint_singleton_left.mpr fun h => h.2 hx1)
      isClosed_singleton (hFV_closed V₂ hV2)
      (Set.disjoint_singleton_left.mpr fun h => h.2 (h12 hx1))
      Set.Subset.rfl (Set.sdiff_subset_sdiff_right h12) hyx

end Proj
