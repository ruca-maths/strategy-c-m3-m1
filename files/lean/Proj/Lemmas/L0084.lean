import Proj.Statements.L0084

/-!
# Proof of Lemma `L-0084`

Formalizes ledger lemma `L-0084` (depends on: none).
-/

namespace Proj

section
open scoped Topology

theorem L0084 : L0084.Stmt := by
  intro X _ hX 𝒦 h𝒦 τ hτ U hU h0U r hr
  refine ⟨?_, ?_, ?_⟩
  · have hKr_closed : IsClosed (Aux.L0084.Kr U r) := by
      have hKr_eq : Aux.L0084.Kr U r = ⋂ g ∈ U, {x : X | |g x| ≤ r} := by
        ext x
        simp [Aux.L0084.Kr]
      rw [hKr_eq]
      refine isClosed_biInter fun g _ => ?_
      exact isClosed_Iic.preimage g.continuous.abs
    obtain ⟨L, hL𝒦, ε, hε, hLsub⟩ := (hτ U).mp hU (ContinuousMap.const X (0 : ℝ)) h0U
    have hKr_sub : Aux.L0084.Kr U r ⊆ L := by
      intro x hxKr
      by_contra hxL
      have hLclosed : IsClosed L := (h𝒦.1 L hL𝒦).isClosed
      obtain ⟨ℬ, hℬbase, _, hℬclopen⟩ := hX.2
      obtain ⟨V, hVℬ, hxV, hVL⟩ := hℬbase.2 x Lᶜ hLclosed.isOpen_compl hxL
      have hVclopen : IsClopen V := hℬclopen V hVℬ
      classical
      let gFun : X → ℝ := fun y => if y ∈ V then r + 1 else 0
      have hg_cont : Continuous gFun := by
        refine continuous_def.mpr fun s _ => ?_
        by_cases hr1 : r + 1 ∈ s <;> by_cases h0 : (0 : ℝ) ∈ s
        · have hpre : gFun ⁻¹' s = Set.univ := by
            ext y
            simp only [Set.mem_preimage, Set.mem_univ, iff_true, gFun]
            split_ifs <;> assumption
          rw [hpre]
          exact isOpen_univ
        · have hpre : gFun ⁻¹' s = V := by
            ext y
            simp only [Set.mem_preimage, gFun]
            split_ifs <;> simp_all
          rw [hpre]
          exact hVclopen.isOpen
        · have hpre : gFun ⁻¹' s = Vᶜ := by
            ext y
            simp only [Set.mem_preimage, Set.mem_compl_iff, gFun]
            split_ifs <;> simp_all
          rw [hpre]
          exact hVclopen.isClosed.isOpen_compl
        · have hpre : gFun ⁻¹' s = ∅ := by
            ext y
            simp only [Set.mem_preimage, Set.mem_empty_iff_false, iff_false, gFun]
            split_ifs <;> assumption
          rw [hpre]
          exact isOpen_empty
      let g : C(X, ℝ) := ⟨gFun, hg_cont⟩
      have hg_ball : g ∈ Aux.L0084.ballOn (ContinuousMap.const X (0 : ℝ)) L ε := by
        intro y hyL
        have hyV : y ∉ V := fun hyV => hVL hyV hyL
        simpa [g, gFun, hyV] using hε
      have hgU : g ∈ U := hLsub hg_ball
      have hgx : |g x| ≤ r := hxKr g hgU
      have hgx_val : g x = r + 1 := by simp [g, gFun, hxV]
      rw [hgx_val] at hgx
      have hpos : 0 ≤ r + 1 := by linarith
      rw [abs_of_nonneg hpos] at hgx
      linarith
    have hKr_eq : Aux.L0084.Kr U r = L ∩ Aux.L0084.Kr U r :=
      (Set.inter_eq_right.mpr hKr_sub).symm
    rw [hKr_eq]
    exact h𝒦.2.2.2.2 L hL𝒦 (Aux.L0084.Kr U r) hKr_closed
  · intro K _ hUsub x hxK g hgU
    have hg := hUsub hgU x hxK
    simp only [ContinuousMap.const_apply, sub_zero] at hg
    exact hg.le
  · intro f hf x hxKr
    by_contra hle
    have hlt : r < |f x| := lt_of_not_ge hle
    set δ : ℝ := |f x| - r
    have hδ : 0 < δ := sub_pos.mpr hlt
    let B : Set C(X, ℝ) := Aux.L0084.ballOn f ({x} : Set X) δ
    have hB_open : IsOpen[τ] B := by
      rw [hτ]
      intro g hgB
      have hgx : |g x - f x| < δ := hgB x (Set.mem_singleton x)
      refine ⟨{x}, h𝒦.2.2.1 x, δ - |g x - f x|, sub_pos.mpr hgx, fun h hh y hy => ?_⟩
      have hyx : y = x := Set.mem_singleton_iff.mp hy
      rw [hyx]
      have hhy : |h x - g x| < δ - |g x - f x| := hh x (Set.mem_singleton x)
      calc |h x - f x| = |(h x - g x) + (g x - f x)| := by ring_nf
        _ ≤ |h x - g x| + |g x - f x| := abs_add_le _ _
        _ < (δ - |g x - f x|) + |g x - f x| := by linarith
        _ = δ := by ring
    have hfB : f ∈ B := fun y hy => by
      have hyx : y = x := Set.mem_singleton_iff.mp hy
      rw [hyx]
      simpa [sub_self, abs_zero] using hδ
    have hne : (B ∩ U).Nonempty :=
      (@mem_closure_iff C(X, ℝ) τ f U).mp hf B hB_open hfB
    rcases hne with ⟨g, hgB, hgU⟩
    have hgx : |g x - f x| < δ := hgB x (Set.mem_singleton x)
    have hgKr : |g x| ≤ r := hxKr g hgU
    have hfx_le : |f x| ≤ |f x - g x| + |g x| := by
      calc |f x| = |(f x - g x) + g x| := by ring_nf
        _ ≤ |f x - g x| + |g x| := abs_add_le _ _
    rw [abs_sub_comm] at hfx_le
    linarith

end

end Proj
