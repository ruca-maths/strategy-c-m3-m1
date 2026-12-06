import Proj.Statements.L0029

/-!
# Proof of Lemma `L-0029` (σ-Cushioned Pair-Base Implies `M₃`)

Formalizes the 5-step proof in `ledger/proofs/L-0029.md`: defining
`S U n := ⋃ p ∈ {p ∈ P n | p.2 ⊆ U}, p.1` and proving openness,
inclusion/covering, closure inclusion, and monotonicity.
-/

namespace Proj

theorem L0029 : L0029.Stmt := by
  rintro X _ hT1 ⟨P, hOpenSub, hBase, hCush⟩
  refine ⟨hT1, ?_⟩
  let S : Set X → ℕ → Set X := fun U n => ⋃ p ∈ {p ∈ P n | p.2 ⊆ U}, p.1
  refine ⟨S, ?_, ?_⟩
  · intro U hU
    refine ⟨?_, ?_, ?_⟩
    · intro n
      refine isOpen_biUnion ?_
      rintro p ⟨hp, -⟩
      exact (hOpenSub n p hp).1
    · refine Set.Subset.antisymm ?_ ?_
      · intro x hx
        obtain ⟨n, p, hp, hxp1, hp2U⟩ := hBase x U hU hx
        exact Set.mem_iUnion.mpr ⟨n, Set.mem_iUnion₂.mpr ⟨p, ⟨hp, hp2U⟩, hxp1⟩⟩
      · refine Set.iUnion_subset fun n => ?_
        refine Set.iUnion₂_subset fun p ⟨hp, hpU⟩ => ?_
        exact (hOpenSub n p hp).2.trans hpU
    · refine Set.Subset.antisymm ?_ ?_
      · intro x hx
        obtain ⟨n, p, hp, hxp1, hp2U⟩ := hBase x U hU hx
        refine Set.mem_iUnion.mpr ⟨n, subset_closure ?_⟩
        exact Set.mem_iUnion₂.mpr ⟨p, ⟨hp, hp2U⟩, hxp1⟩
      · refine Set.iUnion_subset fun n => ?_
        have hsub : {p ∈ P n | p.2 ⊆ U} ⊆ P n := fun p hp => hp.1
        have hc := hCush n {p ∈ P n | p.2 ⊆ U} hsub
        refine hc.trans (Set.iUnion₂_subset fun p ⟨_, hpU⟩ => hpU)
  · intro U V _ _ hUV n
    refine Set.iUnion₂_subset fun p ⟨hp, hpU⟩ => ?_
    exact Set.subset_biUnion_of_mem (u := fun p : Set X × Set X => p.1) ⟨hp, hpU.trans hUV⟩

end Proj
