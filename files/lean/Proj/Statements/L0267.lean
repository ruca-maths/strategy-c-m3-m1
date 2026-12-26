import Mathlib.Data.Set.Finite.Basic
import Mathlib.Data.Set.Finite.Range

/-!
# Statement of Lemma `L-0267`

This file states `Proj.L0267.Stmt`, corresponding to ledger lemma `L-0267`.

Finite sequences of natural numbers are modelled as `List ℕ` (the empty list
included), and "`s` is an initial segment of `t`" (equality allowed) is the
list prefix relation `s <+: t`.

Let `A` be a set of finite sequences satisfying the condition

(∗) for every `x : ℕ → ℕ`, if for all `n` the set `{s ∈ A | x|ₙ <+: s}` is
infinite, then `x|ₙ ∈ A` for some `n`.

Then there is a finite `F ⊆ A` such that for every nondecreasing `b : ℕ → ℕ`,
if `T_b ∩ A` is nonempty then `T_b ∩ F` is nonempty, where `T_b` is the set of
finite sequences bounded termwise by `b`.

The lemma has no ledger dependencies and uses no topological definitions, so
`Proj.Defs` is not imported.
-/

namespace Proj

namespace Aux.L0267

/-- The initial segment `x|ₙ = [x 0, …, x (n - 1)]` of length `n` of
`x : ℕ → ℕ`. -/
def seg (x : ℕ → ℕ) (n : ℕ) : List ℕ := (List.range n).map x

/-- `T b`: the finite sequences `s` with `s(i) ≤ b(i)` for all `i < |s|`. -/
def T (b : ℕ → ℕ) : Set (List ℕ) :=
  {s | ∀ (i : ℕ) (hi : i < s.length), s[i] ≤ b i}

/-- Condition (∗): for every `x : ℕ → ℕ`, if every initial segment of `x` is an
initial segment of infinitely many members of `A`, then some initial segment of
`x` belongs to `A`. -/
def SegCond (A : Set (List ℕ)) : Prop :=
  ∀ x : ℕ → ℕ, (∀ n : ℕ, {s ∈ A | seg x n <+: s}.Infinite) → ∃ n : ℕ, seg x n ∈ A

end Aux.L0267

open Aux.L0267 in
/-- Ledger `L-0267`: if `A` satisfies (∗) (`Proj.Aux.L0267.SegCond`), then there is
a finite `F ⊆ A` such that for every nondecreasing `b : ℕ → ℕ`, `T b ∩ A ≠ ∅`
implies `T b ∩ F ≠ ∅`. The set `F` is chosen before `b`. -/
abbrev L0267.Stmt : Prop :=
  ∀ A : Set (List ℕ), SegCond A →
    ∃ F : Set (List ℕ), F.Finite ∧ F ⊆ A ∧
      ∀ b : ℕ → ℕ, (∀ i : ℕ, b i ≤ b (i + 1)) →
        (T b ∩ A).Nonempty → (T b ∩ F).Nonempty

open Aux.L0267 in
/-- Sanity check: `seg x n` has length `n` and its `i`-th entry is `x i`. -/
example (x : ℕ → ℕ) (n : ℕ) :
    (seg x n).length = n ∧ ∀ (i : ℕ) (hi : i < (seg x n).length), (seg x n)[i] = x i := by
  simp [seg]

open Aux.L0267 in
/-- Nonvacuity witness: the infinite set `A` of all sequences of length one
satisfies (∗) (every `x` has `x|₁ ∈ A`), and `T b ∩ A` is nonempty
for the nondecreasing sequence `b = 0`. -/
example : ∃ A : Set (List ℕ), A.Infinite ∧ SegCond A ∧
    ∃ b : ℕ → ℕ, (∀ i, b i ≤ b (i + 1)) ∧ (T b ∩ A).Nonempty := by
  refine ⟨Set.range fun k : ℕ => [k], Set.infinite_range_of_injective ?_, ?_,
    fun _ => 0, fun _ => le_rfl, [0], ?_, 0, rfl⟩
  · intro a b h
    simpa using h
  · intro x _
    exact ⟨1, x 0, by simp [seg]⟩
  · intro i hi
    have : i = 0 := by simpa using hi
    subst this
    simp

end Proj
