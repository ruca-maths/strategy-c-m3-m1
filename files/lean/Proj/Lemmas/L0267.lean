import Proj.Statements.L0267
import Mathlib.Data.Set.Finite.Lattice
import Mathlib.Order.Monotone.Basic

/-!
# Proof of Lemma `L-0267`

Informal proof: `ledger/proofs/L-0267.md`. Ledger dependencies: none.
No other `Proj.*` file is imported (to keep the kernel replay within memory).

The formal proof reorganizes the informal one. Call `u` *good* if some finite
`F ⊆ A` meets every `T b` (`b` nondecreasing) that contains a member of `A`
extending `u`. If `u ++ [n]` is good for all `n`, then `u` is good (this is the
argument of case 2 of the informal proof). So if `[]` is not good, there is an `x`
none of whose initial segments is good, which contradicts (∗).
-/

namespace Proj

open Aux.L0267

/-- `T b` is closed under initial segments. -/
theorem L0267.aux_T_prefix {b : ℕ → ℕ} {s t : List ℕ} (h : s <+: t) (ht : t ∈ T b) :
    s ∈ T b := by
  obtain ⟨r, rfl⟩ := h
  intro i hi
  have h1 := ht i (by rw [List.length_append]; omega)
  rwa [List.getElem_append_left hi] at h1

/-- The entries of a finite sequence are bounded. -/
theorem L0267.aux_bound (a : List ℕ) : ∃ c : ℕ, ∀ y ∈ a, y ≤ c := by
  induction a with
  | nil => exact ⟨0, by simp⟩
  | cons z l ih =>
    obtain ⟨c, hc⟩ := ih
    refine ⟨z + c, fun y hy => ?_⟩
    rcases List.mem_cons.1 hy with rfl | hy
    · omega
    · have := hc y hy
      omega

/-- `u` is good: a finite `F ⊆ A` handles all members of `A` extending `u`. -/
def L0267.Good (A : Set (List ℕ)) (u : List ℕ) : Prop :=
  ∃ F : Set (List ℕ), F.Finite ∧ F ⊆ A ∧
    ∀ b : ℕ → ℕ, (∀ i : ℕ, b i ≤ b (i + 1)) →
      ∀ s ∈ A, u <+: s → s ∈ T b → (T b ∩ F).Nonempty

/-- A member of `A` is good. -/
theorem L0267.aux_good_of_mem {A : Set (List ℕ)} {u : List ℕ} (hu : u ∈ A) :
    L0267.Good A u :=
  ⟨{u}, Set.finite_singleton u, Set.singleton_subset_iff.2 hu,
    fun _ _ _ _ hus hs => ⟨u, L0267.aux_T_prefix hus hs, rfl⟩⟩

/-- If all one-step extensions of `u` are good, then `u` is good. -/
theorem L0267.aux_good_step {A : Set (List ℕ)} {u : List ℕ}
    (h : ∀ n : ℕ, L0267.Good A (u ++ [n])) : L0267.Good A u := by
  by_cases hu : u ∈ A
  · exact L0267.aux_good_of_mem hu
  by_cases hex : ∃ a ∈ A, u <+: a
  · obtain ⟨a, haA, r, rfl⟩ := hex
    obtain ⟨c, hc⟩ := L0267.aux_bound (u ++ r)
    choose F hFfin hFA hF using h
    refine ⟨{u ++ r} ∪ ⋃ n ∈ Set.Iio c, F n,
      (Set.finite_singleton _).union ((Set.finite_lt_nat c).biUnion fun n _ => hFfin n),
      Set.union_subset (Set.singleton_subset_iff.2 haA)
        (Set.iUnion₂_subset fun n _ => hFA n), ?_⟩
    rintro b hb s hsA ⟨t, rfl⟩ hs
    cases t with
    | nil => exact absurd (by simpa using hsA) hu
    | cons n t =>
      by_cases hn : n < c
      · obtain ⟨w, hwT, hwF⟩ := hF n b hb _ hsA ⟨t, by simp⟩ hs
        exact ⟨w, hwT, Or.inr (Set.mem_biUnion (show n ∈ Set.Iio c from hn) hwF)⟩
      · refine ⟨u ++ r, ?_, Or.inl rfl⟩
        intro i hi
        by_cases hiu : i < u.length
        · have h1 := hs i (by rw [List.length_append]; omega)
          rw [List.getElem_append_left hiu] at h1
          rwa [List.getElem_append_left hiu]
        · have h1 := hs u.length (by simp)
          have h2 : n ≤ b u.length := by simpa using h1
          have h3 : b u.length ≤ b i := monotone_nat_of_le_succ hb (not_lt.1 hiu)
          have h4 := hc _ (List.getElem_mem hi)
          omega
  · exact ⟨∅, Set.finite_empty, Set.empty_subset _,
      fun b _ s hsA hus _ => absurd ⟨s, hsA, hus⟩ hex⟩

/-- Ledger `L-0267`. Depends on no other ledger lemma. -/
theorem L0267 : L0267.Stmt := by
  intro A hA
  suffices h : L0267.Good A [] by
    obtain ⟨F, hfin, hFA, hF⟩ := h
    exact ⟨F, hfin, hFA, fun b hb ⟨s, hsT, hsA⟩ => hF b hb s hsA List.nil_prefix hsT⟩
  by_contra h0
  have hstep : ∀ u : List ℕ, ∃ n : ℕ, ¬ L0267.Good A u → ¬ L0267.Good A (u ++ [n]) := by
    intro u
    by_cases hu : L0267.Good A u
    · exact ⟨0, fun h => absurd hu h⟩
    · by_contra hcon
      exact hu (L0267.aux_good_step fun n =>
        by_contra fun h => hcon ⟨n, fun _ => h⟩)
  choose f hf using hstep
  let g : ℕ → List ℕ := fun n => Nat.rec [] (fun _ u => u ++ [f u]) n
  have hseg : ∀ n, seg (fun k => f (g k)) n = g n := by
    intro n
    induction n with
    | zero => rfl
    | succ n ih =>
      have h1 : seg (fun k => f (g k)) (n + 1)
          = seg (fun k => f (g k)) n ++ [f (g n)] := by
        simp [seg, List.range_succ]
      rw [h1, ih]
  have hbad : ∀ n, ¬ L0267.Good A (g n) := by
    intro n
    induction n with
    | zero => exact h0
    | succ n ih => exact hf _ ih
  obtain ⟨n, hn⟩ := hA (fun k => f (g k)) (by
    intro n hfin
    rw [hseg] at hfin
    exact hbad n ⟨_, hfin, fun s hs => hs.1, fun b _ s hsA hus hs => ⟨s, hs, hsA, hus⟩⟩)
  rw [hseg] at hn
  exact hbad n (L0267.aux_good_of_mem hn)

end Proj
