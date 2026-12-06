import Proj.Statements.L0013
import Proj.Lemmas.L0007

/-!
# Proof of Lemma `L-0013` (Perfect and Monotone Normality of `M₃` Spaces)

Formalizes ledger lemma `L-0013` (depends on: `Proj.L0007`).
-/

namespace Proj

/-- Ledger `L-0013`: Every M₃ topological space `X : Type` is perfectly normal
and monotonically normal. -/
theorem L0013 : L0013.Stmt := by
  intro X _ hM3
  rcases L0007 X hM3 with ⟨G, hG_prop, hG_mono, hG_inter, _⟩
  have hG_anti : ∀ F : Set X, IsClosed F → ∀ m n : ℕ, m ≤ n → G F n ⊆ G F m := by
    intro F hF m n hmn
    exact antitone_nat_of_succ_le (fun k => (hG_prop F hF k).2.2) hmn
  let H : Set X → Set X → Set X := fun A B => ⋃ n : ℕ, G A n \ closure (G B n)
  have hH_open : ∀ A B : Set X, IsClosed A → IsClosed B → IsOpen (H A B) := by
    intro A B hA hB
    exact isOpen_iUnion fun n => (hG_prop A hA n).1.inter isClosed_closure.isOpen_compl
  have hH_sub : ∀ A B : Set X, IsClosed A → IsClosed B → Disjoint A B → A ⊆ H A B := by
    intro A B hA hB hAB x hxA
    have hxB : x ∉ B := Set.disjoint_left.mp hAB hxA
    have hx_inter : x ∉ ⋂ n : ℕ, closure (G B n) := by
      rw [← (hG_inter B hB).2]
      exact hxB
    simp only [Set.mem_iInter, not_forall] at hx_inter
    rcases hx_inter with ⟨n, hxn⟩
    have hxA_n : x ∈ G A n := (hG_prop A hA n).2.2 ((hG_prop A hA n).2.1 hxA)
    exact Set.mem_iUnion.mpr ⟨n, hxA_n, hxn⟩
  have hH_disj : ∀ A B : Set X, IsClosed A → IsClosed B → Disjoint (H A B) (H B A) := by
    intro A B hA hB
    rw [Set.disjoint_left]
    intro y hy1 hy2
    rcases Set.mem_iUnion.mp hy1 with ⟨n, hyAn, hyBn⟩
    rcases Set.mem_iUnion.mp hy2 with ⟨m, hyBm, hyAm⟩
    rcases le_total n m with hnm | hmn
    · exact hyBn (subset_closure (hG_anti B hB n m hnm hyBm))
    · exact hyAm (subset_closure (hG_anti A hA m n hmn hyAn))
  have hH_cl : ∀ A B : Set X, IsClosed A → IsClosed B → Disjoint A B →
      closure (H A B) ⊆ Bᶜ := by
    intro A B hA hB hAB
    have h_sub_compl : H A B ⊆ (H B A)ᶜ := (hH_disj A B hA hB).subset_compl_right
    have h_cl_sub : closure (H A B) ⊆ (H B A)ᶜ :=
      (hH_open B A hB hA).isClosed_compl.closure_subset_iff.mpr h_sub_compl
    exact h_cl_sub.trans (Set.compl_subset_compl.mpr (hH_sub B A hB hA hAB.symm))
  refine ⟨?_, ?_, ?_⟩
  · refine ⟨fun A B hA hB hAB => ?_⟩
    exact ⟨H A B, H B A, hH_open A B hA hB, hH_open B A hB hA,
      hH_sub A B hA hB hAB, hH_sub B A hB hA hAB.symm, hH_disj A B hA hB⟩
  · intro U hU
    rcases hM3.2 with ⟨S, hS_prop, _⟩
    exact ⟨fun n => closure (S U n), fun _ => isClosed_closure, (hS_prop U hU).2.2⟩
  · refine ⟨H, ?_, ?_⟩
    · intro A B hA hB hAB
      exact ⟨hH_open A B hA hB, hH_sub A B hA hB hAB, hH_cl A B hA hB hAB⟩
    · intro A B A' B' hA hB _ hA' hB' _ hAA' hB'B
      refine Set.iUnion_mono fun n => Set.sdiff_subset_sdiff ?_ ?_
      · exact hG_mono A A' hA hA' hAA' n
      · exact closure_mono (hG_mono B' B hB' hB hB'B n)

end Proj
