import Proj.Statements.L0086

/-!
# Proof of Lemma `L-0086`

Formalizes ledger lemma `L-0086` (depends on: none).
-/

namespace Proj

theorem L0086 : L0086.Stmt := by
  intro X _ _ 𝒦 _ τ hτ ℬ hℬ hσ
  rcases hσ with ⟨ℬseq, hℬeq, hcp⟩
  let r : ℕ → ℝ := fun j => 1 / ((Nat.unpair j).2 + 1 : ℝ)
  let 𝒞 : ℕ → Set (Set C(X, ℝ)) := fun j =>
    {U ∈ ℬseq (Nat.unpair j).1 |
      ∃ L ∈ 𝒦, Aux.L0084.ballOn (ContinuousMap.const X (0 : ℝ)) L (r j) ⊆ U}
  refine ⟨𝒞, r, ?_, ?_, ?_, ?_⟩
  · ext U
    constructor
    · intro hU
      have hU_seq : ∃ n : ℕ, U ∈ ℬseq n := by
        have hU' : U ∈ ⋃ n : ℕ, ℬseq n := hℬeq ▸ hU
        exact Set.mem_iUnion.mp hU'
      rcases hU_seq with ⟨n, hUn⟩
      rcases hℬ.1 U hU with ⟨hUopen, h0U⟩
      rcases (hτ U).mp hUopen (ContinuousMap.const X (0 : ℝ)) h0U with
        ⟨L, hL, ε, hε, hball⟩
      rcases exists_nat_one_div_lt hε with ⟨m, hm⟩
      refine Set.mem_iUnion.mpr ⟨Nat.pair n m, ?_⟩
      refine ⟨?_, L, hL, fun g hg => hball ?_⟩
      · simpa [Nat.unpair_pair] using hUn
      · intro x hx
        have hgx : |g x - ContinuousMap.const X (0 : ℝ) x| < r (Nat.pair n m) := hg x hx
        have hr_lt : r (Nat.pair n m) < ε := by
          simpa [r, Nat.unpair_pair] using hm
        exact lt_trans hgx hr_lt
    · intro hU
      rcases Set.mem_iUnion.mp hU with ⟨j, hj⟩
      rw [hℬeq]
      exact Set.mem_iUnion.mpr ⟨(Nat.unpair j).1, hj.1⟩
  · intro j 𝒜' h𝒜'
    exact hcp (Nat.unpair j).1 𝒜' (fun U hU => (h𝒜' hU).1)
  · intro j
    dsimp [r]
    positivity
  · intro j U hU
    exact hU.2

end Proj
