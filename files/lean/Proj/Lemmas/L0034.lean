import Proj.Statements.L0034

/-!
# Proof of Lemma `L-0034` (g-Function Properties and Heath–Hodel Conditions (B), (C))

Formalizes ledger lemma `L-0034`.
-/

namespace Proj

/-- Ledger `L-0034`: In any M₃ topological space `X : Type`, the function
`g n x := G {x} n` induced by a closed-set neighborhood operator `G` from
`[L-0007]` satisfies basic open-neighborhood monotonicity (1), Heath–Hodel
Condition (C) (2), and Condition (B) (3). -/
theorem L0034 : L0034.Stmt := by
  intro X _ hM3 G hG
  have : T1Space X := hM3.1
  rcases hG with ⟨hG_prop, _, _, hG_cp⟩
  dsimp only
  let g : ℕ → X → Set X := fun n x => G {x} n
  have h1 : ∀ n : ℕ, ∀ x : X, IsOpen (g n x) ∧ x ∈ g (n + 1) x ∧ g (n + 1) x ⊆ g n x := by
    intro n x
    rcases hG_prop {x} isClosed_singleton n with ⟨h_open, h_sub, h_anti⟩
    exact ⟨h_open, h_sub (Set.mem_singleton x), h_anti⟩
  have hg_anti : ∀ z : X, ∀ m n : ℕ, m ≤ n → g n z ⊆ g m z := by
    intro z m n hmn
    exact antitone_nat_of_succ_le (fun k => (h1 k z).2.2) hmn
  have h2 : ∀ p : X, ∀ y x : ℕ → X,
      (∀ n : ℕ, p ∈ g n (y n) ∧ y n ∈ g n (x n)) →
      ∀ W : Set X, IsOpen W → p ∈ W → ∃ K : ℕ, ∀ n : ℕ, K ≤ n → x n ∈ W := by
    intro p y x hyx W hW hpW
    let F : Set X := Wᶜ
    have hF : IsClosed F := hW.isClosed_compl
    have hpF : p ∉ F := by simp [F, hpW]
    rcases hG_cp F hF p hpF with ⟨N, hpN⟩
    let H : Set X := closure (⋃ z ∈ F, G {z} N)
    have hH : IsClosed H := isClosed_closure
    rcases hG_cp H hH p hpN with ⟨M, hpM⟩
    refine ⟨max N M, fun n hn => ?_⟩
    by_contra hxnW
    have hxnF : x n ∈ F := hxnW
    have hN : N ≤ n := le_trans (le_max_left N M) hn
    have hM : M ≤ n := le_trans (le_max_right N M) hn
    have hyn_gN : y n ∈ G {x n} N := hg_anti (x n) N n hN (hyx n).2
    have hyn_H : y n ∈ H := subset_closure (Set.mem_biUnion hxnF hyn_gN)
    have hp_gM : p ∈ G {y n} M := hg_anti (y n) M n hM (hyx n).1
    exact hpM (subset_closure (Set.mem_biUnion hyn_H hp_gM))
  have h3 : ∀ p : X, ∀ x : ℕ → X,
      (∀ n : ℕ, p ∈ g n (x n)) →
      ∀ W : Set X, IsOpen W → p ∈ W → ∃ K : ℕ, ∀ n : ℕ, K ≤ n → x n ∈ W := by
    intro p x hpx W hW hpW
    exact h2 p x x (fun n => ⟨hpx n, (h1 n (x n)).2.2 (h1 n (x n)).2.1⟩) W hW hpW
  exact ⟨h1, h2, h3⟩

end Proj
