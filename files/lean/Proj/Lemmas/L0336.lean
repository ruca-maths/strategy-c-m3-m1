import Proj.Statements.L0336
import Proj.Lemmas.L0007
import Proj.Lemmas.L0034

/-!
# Proof of Lemma `L-0336`

Formalizes ledger lemma `L-0336`.
Ledger dependencies:
- `Proj.L0007` (`Proj.Lemmas.L0007`)
- `Proj.L0034` (`Proj.Lemmas.L0034`)
-/

namespace Proj

/-- Ledger `L-0336`: In any `M₃` topological space `X : Type` (`X = ∅` allowed),
for any closed-set neighborhood operator `G : Set X → ℕ → Set X` satisfying the
four conditions of `[L-0007]` (with `g n x := G {x} n` as in `[L-0034]`):
1. each `Ω_n = Aux.L0336.Omega G n` is discrete in the subspace topology,
2. `(Aux.L0336.Ts X)ᶜ ⊆ ⋃ n : ℕ, Aux.L0336.Omega G n`, and
3. `(Aux.L0336.Ts X)ᶜ` is σ-discrete (`Aux.L0336.IsSigmaDiscrete`). -/
theorem L0336 : L0336.Stmt := by
  intro X _ hM3 G hG
  rcases L0034 X hM3 G hG with ⟨h1, _, h3⟩
  have hdisc_sub : ∀ (n : ℕ) (S : Set X),
      S ⊆ Aux.L0336.Omega G n → DiscreteTopology ↥S := by
    intro n S hS
    rw [discreteTopology_iff_isOpen_singleton]
    intro y
    rw [isOpen_induced_iff]
    refine ⟨G {y.val} n, (h1 n y.val).1, ?_⟩
    ext z
    simp only [Set.mem_preimage, Set.mem_singleton_iff]
    constructor
    · intro hz
      by_contra hzy
      have hne : y.val ≠ z.val := fun h => hzy (Subtype.ext h.symm)
      exact hS z.property y.val hne hz
    · intro hzy
      rw [hzy]
      exact (h1 n y.val).2.2 (h1 n y.val).2.1
  have hsub : (Aux.L0336.Ts X)ᶜ ⊆ ⋃ n : ℕ, Aux.L0336.Omega G n := by
    intro y hy
    by_contra hnot
    simp only [Set.mem_iUnion, not_exists] at hnot
    have hex : ∀ n : ℕ, ∃ x : X, x ≠ y ∧ y ∈ G {x} n := by
      intro n
      have hny := hnot n
      simp only [Aux.L0336.Omega, Set.mem_ofPred_eq] at hny
      push Not at hny
      exact hny
    choose x hx_ne hx_mem using hex
    have htend : Filter.Tendsto x Filter.atTop (nhds y) := by
      rw [(nhds_basis_opens y).tendsto_right_iff]
      intro W hW
      rcases h3 y x hx_mem W hW.2 hW.1 with ⟨K, hK⟩
      exact Filter.eventually_atTop.mpr ⟨K, hK⟩
    exact hy ⟨x, hx_ne, htend⟩
  refine ⟨fun n => hdisc_sub n (Aux.L0336.Omega G n) Set.Subset.rfl, hsub, ?_⟩
  refine ⟨fun n => Aux.L0336.Omega G n ∩ (Aux.L0336.Ts X)ᶜ,
    fun n => hdisc_sub n _ Set.inter_subset_left, ?_⟩
  ext y
  simp only [Set.mem_iUnion, Set.mem_inter_iff]
  constructor
  · intro hy
    rcases Set.mem_iUnion.mp (hsub hy) with ⟨n, hn⟩
    exact ⟨n, hn, hy⟩
  · rintro ⟨_, _, hy⟩
    exact hy

end Proj
