import Proj.Statements.L0390

/-!
# Proof of Lemma `L-0390`

Ledger dependency: `Proj.L0007`. The properties of the operator `G` that it provides are
already hypotheses of `Proj.L0390.Stmt`, so `Proj.Lemmas.L0007` is not imported.
-/

namespace Proj

/-- Ledger `L-0390`. Depends on `Proj.L0007` (through the assumed properties of `G`). -/
theorem L0390 : L0390.Stmt := by
  intro X _ _ G hG ι n F U H hF _ hH hsub hlf K hK J hJ
  obtain ⟨h1, h2, h3, _⟩ := hG
  refine isClosed_of_closure_subset fun x hx => ?_
  by_contra hxS
  -- Step 1: separate `x` from `K`
  have hxK : x ∉ K := fun h => hxS (Or.inl h)
  have hN : ∃ N : ℕ, x ∉ closure (G K N) := by
    by_contra hcon
    push Not at hcon
    apply hxK
    rw [(h3 K hK).2]
    exact Set.mem_iInter.2 hcon
  obtain ⟨N, hN⟩ := hN
  have hanti : Antitone (G K) := antitone_nat_of_succ_le fun m => (h1 K hK m).2.2
  -- Step 3: the low levels form a closed set
  let C : Set X := closure (G K N) ∪
    ⋃ m ∈ Set.Iio N, ⋃ i : {i : ι // n i = m}, ⋃ (_ : i.val ∈ J), H i.val
  have hC : IsClosed C := by
    refine isClosed_closure.union ((Set.finite_Iio N).isClosed_biUnion fun m _ => ?_)
    refine LocallyFinite.isClosed_iUnion ((hlf m).subset fun i => ?_)
      (fun i => isClosed_iUnion_of_finite fun _ => hH i.val)
    exact Set.iUnion_subset fun _ => (hsub i.val).trans Set.inter_subset_left
  -- Steps 2 and 4
  have hSC : (K ∪ ⋃ i ∈ J, H i) ⊆ C := by
    refine Set.union_subset ?_ (Set.iUnion₂_subset fun i hi => ?_)
    · intro y hy
      exact Or.inl (subset_closure (hanti (Nat.le_succ N) ((h1 K hK N).2.1 hy)))
    · intro y hy
      by_cases hn : n i < N
      · refine Or.inr (Set.mem_iUnion₂.2 ⟨n i, hn, ?_⟩)
        exact Set.mem_iUnion.2 ⟨⟨i, rfl⟩, Set.mem_iUnion.2 ⟨hi, hy⟩⟩
      · exact Or.inl (subset_closure
          (hanti (not_lt.1 hn) (h2 (F i) K (hF i) hK (hJ i hi) (n i) ((hsub i) hy).2)))
  rcases closure_minimal hSC hC hx with h | h
  · exact hN h
  · obtain ⟨m, _, h⟩ := Set.mem_iUnion₂.1 h
    obtain ⟨i, h⟩ := Set.mem_iUnion.1 h
    obtain ⟨hi, h⟩ := Set.mem_iUnion.1 h
    exact hxS (Or.inr (Set.mem_iUnion₂.2 ⟨i.val, hi, h⟩))

end Proj
