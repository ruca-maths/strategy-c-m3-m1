import Proj.Statements.L0182
import Proj.Lemmas.L0007
import Proj.Lemmas.L0146

/-!
# Proof of Lemma `L-0182` (CP Closed Neighborhood Base at a Point in `M₃`)

Formalizes ledger lemma `L-0182` (depends on: `Proj.L0007`, `Proj.L0146`).
-/

namespace Proj

/-- Ledger `L-0182`: Every point `p` of an `M₃` topological space `X : Type`
admits a single closure-preserving closed neighborhood base `ℬ`. -/
theorem L0182 : L0182.Stmt := by
  intro X _ hM3 p
  have : T1Space X := hM3.1
  obtain ⟨_, _, 𝒬, h𝒬_sb, ⟨𝒬seq, h𝒬_eq, h𝒬_cp⟩, h𝒬_closed⟩ := L0146 X hM3
  obtain ⟨G, hG1, _, hG3, _⟩ := L0007 X hM3
  have hp_cl : IsClosed ({p} : Set X) := isClosed_singleton
  have hG_open : ∀ n : ℕ, IsOpen (G {p} n) := fun n => (hG1 {p} hp_cl n).1
  have hG_mem : ∀ n : ℕ, p ∈ G {p} n := fun n =>
    (hG1 {p} hp_cl n).2.2 ((hG1 {p} hp_cl n).2.1 rfl)
  have hG_anti : Antitone (G {p}) :=
    antitone_nat_of_succ_le (fun n => (hG1 {p} hp_cl n).2.2)
  have hG_cl_inter : ({p} : Set X) = ⋂ n : ℕ, closure (G {p} n) := (hG3 {p} hp_cl).2
  have h𝒬seq_cl : ∀ n : ℕ, ∀ Q ∈ 𝒬seq n, IsClosed Q := by
    intro n Q hQ
    apply h𝒬_closed
    rw [h𝒬_eq]
    exact Set.mem_iUnion.mpr ⟨n, hQ⟩
  let ℬseq : ℕ → Set (Set X) :=
    fun n => {B | ∃ Q ∈ 𝒬seq n, p ∈ interior Q ∧ B = Q ∩ closure (G {p} n)}
  let ℬ : Set (Set X) := ⋃ n : ℕ, ℬseq n
  have hℬ_closed : ∀ B ∈ ℬ, IsClosed B := by
    intro B hB
    obtain ⟨n, Q, hQ, _, rfl⟩ := Set.mem_iUnion.mp hB
    exact (h𝒬seq_cl n Q hQ).inter isClosed_closure
  have hℬ_int : ∀ B ∈ ℬ, p ∈ interior B := by
    intro B hB
    obtain ⟨n, Q, _, hpQ, rfl⟩ := Set.mem_iUnion.mp hB
    have hsub : interior Q ∩ G {p} n ⊆ Q ∩ closure (G {p} n) :=
      Set.inter_subset_inter interior_subset subset_closure
    have hopen : IsOpen (interior Q ∩ G {p} n) := isOpen_interior.inter (hG_open n)
    exact interior_maximal hsub hopen ⟨hpQ, hG_mem n⟩
  have hℬ_base : ∀ O : Set X, IsOpen O → p ∈ O → ∃ B ∈ ℬ, B ⊆ O := by
    intro O hO hpO
    obtain ⟨Q, hQ, hpQ, hQO⟩ := h𝒬_sb p O hO hpO
    have hQ' : Q ∈ ⋃ n : ℕ, 𝒬seq n := h𝒬_eq ▸ hQ
    obtain ⟨n, hQn⟩ := Set.mem_iUnion.mp hQ'
    exact ⟨Q ∩ closure (G {p} n), Set.mem_iUnion.mpr ⟨n, Q, hQn, hpQ, rfl⟩,
      Set.inter_subset_left.trans hQO⟩
  have hℬ_cp : IsClosurePreserving ℬ := by
    intro 𝒮 h𝒮
    have hrhs : (⋃ B ∈ 𝒮, closure B) = ⋃₀ 𝒮 := by
      rw [Set.sUnion_eq_biUnion]
      refine Set.iUnion₂_congr fun B hB => (hℬ_closed B (h𝒮 hB)).closure_eq
    rw [hrhs]
    refine Set.Subset.antisymm ?_ subset_closure
    by_cases h𝒮_empty : 𝒮 = ∅
    · simp [h𝒮_empty]
    have h𝒮_ne : 𝒮.Nonempty := Set.ne_empty_iff_nonempty.mp h𝒮_empty
    let 𝒜 : ℕ → Set (Set X) :=
      fun n => {Q ∈ 𝒬seq n | p ∈ interior Q ∧ Q ∩ closure (G {p} n) ∈ 𝒮}
    let T : ℕ → Set X := fun n => (⋃₀ 𝒜 n) ∩ closure (G {p} n)
    have hT_closed : ∀ n : ℕ, IsClosed (T n) := by
      intro n
      have h𝒜_sub : 𝒜 n ⊆ 𝒬seq n := fun _ hQ => hQ.1
      have h𝒜_cl : IsClosed (⋃₀ 𝒜 n) := by
        rw [← closure_eq_iff_isClosed, h𝒬_cp n (𝒜 n) h𝒜_sub, Set.sUnion_eq_biUnion]
        exact Set.iUnion₂_congr fun Q hQ => (h𝒬seq_cl n Q hQ.1).closure_eq
      exact h𝒜_cl.inter isClosed_closure
    have hT_sub : ∀ n : ℕ, T n ⊆ ⋃₀ 𝒮 := by
      intro n x ⟨⟨Q, hQ, hxQ⟩, hxG⟩
      exact ⟨Q ∩ closure (G {p} n), hQ.2.2, hxQ, hxG⟩
    have h𝒮_sub_T : ⋃₀ 𝒮 ⊆ ⋃ n : ℕ, T n := by
      intro x ⟨B, hB, hxB⟩
      obtain ⟨n, Q, hQn, hpQ, rfl⟩ := Set.mem_iUnion.mp (h𝒮 hB)
      exact Set.mem_iUnion.mpr ⟨n, ⟨Q, ⟨hQn, hpQ, hB⟩, hxB.1⟩, hxB.2⟩
    intro y hy
    by_contra hy_not
    have hp_mem : p ∈ ⋃₀ 𝒮 := by
      obtain ⟨B₀, hB₀⟩ := h𝒮_ne
      exact ⟨B₀, hB₀, interior_subset (hℬ_int B₀ (h𝒮 hB₀))⟩
    have hyp : y ∉ ({p} : Set X) := by
      rintro rfl
      exact hy_not hp_mem
    have hy_not_inter : y ∉ ⋂ n : ℕ, closure (G {p} n) := hG_cl_inter ▸ hyp
    obtain ⟨N, hN⟩ : ∃ N : ℕ, y ∉ closure (G {p} N) := by
      simpa using hy_not_inter
    let C : Set X := (⋃ n ∈ Set.Iio N, T n) ∪ closure (G {p} N)
    have hC_closed : IsClosed C :=
      ((Set.finite_lt_nat N).isClosed_biUnion fun n _ => hT_closed n).union isClosed_closure
    have h𝒮_sub_C : ⋃₀ 𝒮 ⊆ C := by
      intro x hx
      obtain ⟨n, hxn⟩ := Set.mem_iUnion.mp (h𝒮_sub_T hx)
      by_cases hlt : n < N
      · exact Or.inl (Set.mem_biUnion hlt hxn)
      · exact Or.inr (closure_mono (hG_anti (Nat.le_of_not_lt hlt)) hxn.2)
    have hyC : y ∈ C := hC_closed.closure_eq ▸ closure_mono h𝒮_sub_C hy
    rcases hyC with hy_lt | hy_ge
    · obtain ⟨n, _, hyn⟩ := Set.mem_iUnion₂.mp hy_lt
      exact hy_not (hT_sub n hyn)
    · exact hN hy_ge
  exact ⟨ℬ, hℬ_closed, hℬ_cp, hℬ_int, hℬ_base⟩

end Proj
