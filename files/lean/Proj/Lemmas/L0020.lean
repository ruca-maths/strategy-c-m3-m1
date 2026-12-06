import Proj.Statements.L0020

/-!
# Proof of Lemma `L-0020` (Clopen Separation in Countable Normal Spaces)

Formalizes ledger lemma `L-0020` (depends on: none).
-/

namespace Proj

/-- Ledger `L-0020`: In any countable normal topological space `X : Type`,
for any two disjoint closed sets `A, B : Set X`, there exists a clopen set
`L : Set X` such that `A ⊆ L` and `L ⊆ Bᶜ`. -/
theorem L0020 : L0020.Stmt := by
  intro X _ ⟨f, hf⟩ hnorm A B hA hB hAB
  classical
  have hsep : ∀ C V : Set X, IsClosed C → IsOpen V → C ⊆ V →
      ∃ U : Set X, IsOpen U ∧ C ⊆ U ∧ closure U ⊆ V := by
    intro C V hC hV hCV
    obtain ⟨U, W, hU, hW, hCU, hVW, hUW⟩ :=
      hnorm C Vᶜ hC hV.isClosed_compl (Set.disjoint_left.mpr fun _ hx hnx => hnx (hCV hx))
    refine ⟨U, hU, hCU, ?_⟩
    have hUWc : U ⊆ Wᶜ := hUW.subset_compl_right
    have hcl : closure U ⊆ Wᶜ := closure_minimal hUWc hW.isClosed_compl
    exact hcl.trans fun _ hx => by_contra fun hnx => hx (hVW hnx)
  let State := { p : Set X × Set X // IsClosed p.1 ∧ IsOpen p.2 ∧ p.1 ⊆ p.2 }
  let step (k : ℕ) (s : State) : State :=
    if h : ∃ y : X, f y = k then
      let y := Classical.choose h
      let hU_ex := hsep s.val.1 s.val.2 s.property.1 s.property.2.1 s.property.2.2
      let U := Classical.choose hU_ex
      let hU := Classical.choose_spec hU_ex
      let hW_ex := hsep (closure U) s.val.2 isClosed_closure s.property.2.1 hU.2.2
      let W := Classical.choose hW_ex
      let hW := Classical.choose_spec hW_ex
      if hy : y ∈ closure U then
        ⟨(closure W, s.val.2), isClosed_closure, s.property.2.1, hW.2.2⟩
      else
        ⟨(s.val.1, U), s.property.1, hU.1, hU.2.1⟩
    else s
  have hstep_mono : ∀ (k : ℕ) (s : State),
      s.val.1 ⊆ (step k s).val.1 ∧ (step k s).val.2 ⊆ s.val.2 := by
    intro k s
    dsimp only [step]
    split_ifs with h hy
    · refine ⟨?_, Set.Subset.rfl⟩
      have hU := Classical.choose_spec
        (hsep s.val.1 s.val.2 s.property.1 s.property.2.1 s.property.2.2)
      have hW := Classical.choose_spec
        (hsep (closure (Classical.choose
          (hsep s.val.1 s.val.2 s.property.1 s.property.2.1 s.property.2.2)))
          s.val.2 isClosed_closure s.property.2.1 hU.2.2)
      exact hU.2.1.trans (subset_closure.trans (hW.2.1.trans subset_closure))
    · refine ⟨Set.Subset.rfl, ?_⟩
      have hU := Classical.choose_spec
        (hsep s.val.1 s.val.2 s.property.1 s.property.2.1 s.property.2.2)
      exact hU.2.2.trans' subset_closure
    · exact ⟨Set.Subset.rfl, Set.Subset.rfl⟩
  have hstep_decide : ∀ (k : ℕ) (s : State) (x : X), f x = k →
      (∃ W : Set X, IsOpen W ∧ x ∈ W ∧ W ⊆ (step k s).val.1) ∨
        x ∉ closure (step k s).val.2 := by
    intro k s x hfx
    dsimp only [step]
    split_ifs with hex hy
    · have hy_eq : Classical.choose hex = x := hf ((Classical.choose_spec hex).trans hfx.symm)
      left
      set hU_ex := hsep s.val.1 s.val.2 s.property.1 s.property.2.1 s.property.2.2
      set U := Classical.choose hU_ex
      set hU := Classical.choose_spec hU_ex
      set hW_ex := hsep (closure U) s.val.2 isClosed_closure s.property.2.1 hU.2.2
      set W := Classical.choose hW_ex
      set hW := Classical.choose_spec hW_ex
      refine ⟨W, hW.1, ?_, subset_closure⟩
      rw [← hy_eq]
      exact hW.2.1 hy
    · have hy_eq : Classical.choose hex = x := hf ((Classical.choose_spec hex).trans hfx.symm)
      right
      rw [← hy_eq]
      exact hy
    · exact absurd ⟨x, hfx⟩ hex
  let seq : ℕ → State := Nat.rec
    ⟨(A, Bᶜ), hA, hB.isOpen_compl, hAB.subset_compl_right⟩
    (fun k s => step k s)
  have hseq_mono : ∀ {m n : ℕ}, m ≤ n →
      (seq m).val.1 ⊆ (seq n).val.1 ∧ (seq n).val.2 ⊆ (seq m).val.2 := by
    intro m n hmn
    induction hmn with
    | refl => exact ⟨Set.Subset.rfl, Set.Subset.rfl⟩
    | @step n _ ih =>
      obtain ⟨h1, h2⟩ := hstep_mono n (seq n)
      exact ⟨ih.1.trans h1, h2.trans ih.2⟩
  let L : Set X := ⋃ k : ℕ, (seq k).val.1
  have hL_sub_V : ∀ m : ℕ, L ⊆ (seq m).val.2 := by
    intro m x hx
    rw [Set.mem_iUnion] at hx
    obtain ⟨k, hk⟩ := hx
    have h1 := (hseq_mono (le_max_left k m)).1 hk
    have h2 := (seq (max k m)).property.2.2 h1
    exact (hseq_mono (le_max_right k m)).2 h2
  refine ⟨L, ⟨?_, ?_⟩, ?_, ?_⟩
  · -- IsClosed L
    rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
    intro x hx
    refine ⟨(closure (seq (f x + 1)).val.2)ᶜ, ?_, isClosed_closure.isOpen_compl, ?_⟩
    · intro y hy hyL
      exact hy (subset_closure (hL_sub_V (f x + 1) hyL))
    · rcases hstep_decide (f x) (seq (f x)) x rfl with ⟨W, _, hxW, hWsub⟩ | hnot
      · exfalso
        exact hx (Set.mem_iUnion.mpr ⟨f x + 1, hWsub hxW⟩)
      · exact hnot
  · -- IsOpen L
    rw [isOpen_iff_forall_mem_open]
    intro x hx
    rcases hstep_decide (f x) (seq (f x)) x rfl with ⟨W, hWopen, hxW, hWsub⟩ | hnot
    · refine ⟨W, ?_, hWopen, hxW⟩
      intro y hyW
      exact Set.mem_iUnion.mpr ⟨f x + 1, hWsub hyW⟩
    · exfalso
      exact hnot (subset_closure (hL_sub_V (f x + 1) hx))
  · -- A ⊆ L
    intro x hx
    exact Set.mem_iUnion.mpr ⟨0, hx⟩
  · -- L ⊆ Bᶜ
    exact hL_sub_V 0

end Proj
