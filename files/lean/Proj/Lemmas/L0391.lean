import Proj.Statements.L0391
import Proj.Lemmas.L0013

/-!
# Proof of Lemma `L-0391`

Formalizes ledger lemma `L-0391` (depends on: `Proj.L0013`).
-/

namespace Proj

/-- Ledger `L-0391`. Depends on `Proj.L0013`. -/
theorem L0391 : L0391.Stmt := by
  intro X _ hM3 M hM
  have : T1Space X := hM3.1
  obtain ⟨H, hH, hH_mono⟩ := (L0013 X hM3).2.2
  -- the symmetrised operator
  let H' : Set X → Set X → Set X := fun A B => H A B \ closure (H B A)
  have hopen : ∀ A B : Set X, IsClosed A → IsClosed B → Disjoint A B →
      IsOpen (H' A B) := fun A B hA hB hAB =>
    (hH A B hA hB hAB).1.sdiff isClosed_closure
  have hsup : ∀ A B : Set X, IsClosed A → IsClosed B → Disjoint A B →
      A ⊆ H' A B := fun A B hA hB hAB x hx =>
    ⟨(hH A B hA hB hAB).2.1 hx, fun h => (hH B A hB hA hAB.symm).2.2 h hx⟩
  have hsub : ∀ A B : Set X, IsClosed A → IsClosed B → Disjoint A B →
      H' A B ⊆ Bᶜ := fun A B hA hB hAB x hx =>
    (hH A B hA hB hAB).2.2 (subset_closure hx.1)
  have hmono : ∀ A B A' B' : Set X,
      IsClosed A → IsClosed B → Disjoint A B →
      IsClosed A' → IsClosed B' → Disjoint A' B' →
      A ⊆ A' → B' ⊆ B → H' A B ⊆ H' A' B' := by
    intro A B A' B' hA hB hAB hA' hB' hAB' hAA' hBB'
    refine Set.sdiff_subset_sdiff ?_ (closure_mono ?_)
    · exact hH_mono A B A' B' hA hB hAB hA' hB' hAB' hAA' hBB'
    · exact hH_mono B' A' B A hB' hA' hAB'.symm hB hA hAB.symm hBB' hAA'
  have hdisj : ∀ A B : Set X, Disjoint (H' A B) (H' B A) := by
    intro A B
    rw [Set.disjoint_left]
    intro y hy1 hy2
    exact hy2.2 (subset_closure hy1.1)
  -- applicability of the operator to the pair ({x}, Oᶜ)
  have hpair : ∀ O : Set X, ∀ x ∈ O, Disjoint ({x} : Set X) Oᶜ := fun O x hx =>
    Set.disjoint_singleton_left.mpr (fun h => h hx)
  let T : Set X → Set X := fun O => ⋃ x ∈ O ∩ M, H' {x} Oᶜ
  have hTsub : ∀ O : Set X, IsOpen O → T O ⊆ O := by
    intro O hO
    refine Set.iUnion₂_subset fun x hx => ?_
    have := hsub {x} Oᶜ isClosed_singleton hO.isClosed_compl (hpair O x hx.1)
    rwa [compl_compl] at this
  refine ⟨T, fun O hO => ⟨?_, hTsub O hO, ?_, ?_⟩, ?_⟩
  · exact isOpen_biUnion fun x hx =>
      hopen {x} Oᶜ isClosed_singleton hO.isClosed_compl (hpair O x hx.1)
  · refine Set.Subset.antisymm (Set.inter_subset_inter_left M (hTsub O hO)) ?_
    intro x hx
    refine ⟨Set.mem_iUnion₂.mpr ⟨x, hx, ?_⟩, hx.2⟩
    exact hsup {x} Oᶜ isClosed_singleton hO.isClosed_compl (hpair O x hx.1) rfl
  · rintro z ⟨hzcl, hzM⟩
    by_contra hzO
    have hzMd : Disjoint ({z} : Set X) M := Set.disjoint_singleton_left.mpr hzM
    have hzW : z ∈ H' {z} M := hsup {z} M isClosed_singleton hM hzMd rfl
    have hWopen : IsOpen (H' {z} M) := hopen {z} M isClosed_singleton hM hzMd
    have hWT : Disjoint (H' {z} M) (T O) := by
      refine Set.disjoint_iUnion₂_right.mpr fun x hx => ?_
      refine (hdisj {z} M).mono_right ?_
      refine hmono {x} Oᶜ M {z} isClosed_singleton hO.isClosed_compl (hpair O x hx.1)
        hM isClosed_singleton hzMd.symm ?_ ?_
      · exact Set.singleton_subset_iff.mpr hx.2
      · exact Set.singleton_subset_iff.mpr hzO
    exact Set.disjoint_left.mp (hWT.closure_right hWopen) hzW hzcl
  · intro O O' hO hO' hOO'
    refine Set.iUnion₂_subset fun x hx => ?_
    have hx' : x ∈ O' ∩ M := ⟨hOO' hx.1, hx.2⟩
    refine Set.Subset.trans ?_ (Set.subset_biUnion_of_mem (u := fun x => H' {x} O'ᶜ) hx')
    exact hmono {x} Oᶜ {x} O'ᶜ isClosed_singleton hO.isClosed_compl (hpair O x hx.1)
      isClosed_singleton hO'.isClosed_compl (hpair O' x hx'.1) Set.Subset.rfl
      (Set.compl_subset_compl.mpr hOO')

end Proj
