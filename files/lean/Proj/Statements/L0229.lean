import Mathlib.Topology.Algebra.Ring.Real
import Proj.Defs

/-!
# Statement of Lemma `L-0229` (Countable Closed-Set Separating Function in `M₃` Spaces)

This file states `Proj.L0229.Stmt`, corresponding to ledger lemma `L-0229`:
Let `(X, τ)` be an `M₃` space (`SPEC.md` §2.6 / `Proj.IsM3`, `ℕ = {0, 1, 2, ...}`),
`x : X`, `O : Set X` an open neighborhood of `x`, and `D : ℕ → Set X` a sequence of
closed subsets of `X` with `x ∉ D n` for every `n : ℕ` (`D n = ∅` allowed).
Then there exists a continuous function `f : X → ℝ` with values in `Set.Icc (0 : ℝ) 1`
such that:
1. `f ⁻¹' {(0 : ℝ)} = {x}`;
2. `f '' Oᶜ ⊆ {(1 : ℝ)}`;
3. `∀ n : ℕ, f '' D n ⊆ Set.Icc ((2 : ℝ) ^ (-(n : ℤ))) 1`
   (which in particular implies `f '' D n ⊆ Set.Icc ((2 : ℝ) ^ (-((n + 1 : ℕ) : ℤ))) 1`).
-/

namespace Proj

/-- Ledger `L-0229`:
In every `M₃` space `X : Type`, given a point `x : X`, an open set `O` with `x ∈ O`,
and a sequence `D : ℕ → Set X` of closed sets not containing `x` (`D n = ∅` allowed),
there exists a continuous map `f : X → ℝ` into `[0, 1]` such that:
1. `f ⁻¹' {0} = {x}`;
2. `f '' Oᶜ ⊆ {1}`;
3. for every `n : ℕ`, `f '' D n ⊆ [2^(-n), 1]`. -/
abbrev L0229.Stmt : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsM3 X →
    ∀ (x : X) (O : Set X), IsOpen O → x ∈ O →
    ∀ (D : ℕ → Set X), (∀ n : ℕ, IsClosed (D n)) → (∀ n : ℕ, x ∉ D n) →
    ∃ f : X → ℝ,
      Continuous f ∧
      (∀ y : X, f y ∈ Set.Icc (0 : ℝ) 1) ∧
      f ⁻¹' {(0 : ℝ)} = {x} ∧
      f '' Oᶜ ⊆ {(1 : ℝ)} ∧
      ∀ n : ℕ, f '' D n ⊆ Set.Icc ((2 : ℝ) ^ (-(n : ℤ))) 1

/-- Nonvacuity witness (nonempty space, degenerate endpoint `O = Set.univ`, `D n = ∅`):
the one-point discrete space `Unit` satisfies all hypotheses of `L0229.Stmt`. -/
example : ∃ (X : Type) (_ : TopologicalSpace X),
    IsM3 X ∧
    ∃ (x : X) (O : Set X), IsOpen O ∧ x ∈ O ∧
    ∃ (D : ℕ → Set X), (∀ n : ℕ, IsClosed (D n)) ∧ (∀ n : ℕ, x ∉ D n) := by
  let : TopologicalSpace Unit := ⊥
  have hcl : ∀ s : Set Unit, IsClosed s := fun s => isClosed_discrete s
  refine ⟨Unit, inferInstance, ?_, (), Set.univ, isOpen_univ, Set.mem_univ (),
    fun _ => ∅, fun _ => isClosed_empty, fun _ h => h⟩
  refine ⟨⟨fun _ => hcl _⟩, fun U _ => U, ?_, fun _ _ _ _ h _ => h⟩
  intro U hU
  exact ⟨fun _ => hU, (Set.iUnion_const U).symm,
    by dsimp only; rw [(hcl U).closure_eq, Set.iUnion_const]⟩

/-- Nonvacuity witness (nondegenerate `O ≠ Set.univ` and `D n ≠ ∅`):
the two-point discrete space `Bool` with `x = false`, `O = {false}`, and
`D n = {true}` satisfies all hypotheses of `L0229.Stmt`. -/
example : ∃ (X : Type) (_ : TopologicalSpace X),
    IsM3 X ∧
    ∃ (x : X) (O : Set X), IsOpen O ∧ x ∈ O ∧ O ≠ Set.univ ∧
    ∃ (D : ℕ → Set X), (∀ n : ℕ, IsClosed (D n)) ∧ (∀ n : ℕ, x ∉ D n) ∧
      (∀ n : ℕ, (D n).Nonempty) := by
  let : TopologicalSpace Bool := ⊥
  have hcl : ∀ s : Set Bool, IsClosed s := fun s => isClosed_discrete s
  refine ⟨Bool, inferInstance, ?_, false, {false}, isOpen_discrete _, Set.mem_singleton false,
    ?_, fun _ => {true}, fun _ => isClosed_discrete _, ?_, fun _ => Set.singleton_nonempty true⟩
  · refine ⟨⟨fun _ => hcl _⟩, fun U _ => U, ?_, fun _ _ _ _ h _ => h⟩
    intro U hU
    exact ⟨fun _ => hU, (Set.iUnion_const U).symm,
      by dsimp only; rw [(hcl U).closure_eq, Set.iUnion_const]⟩
  · intro h
    have hmem : true ∈ ({false} : Set Bool) := h ▸ Set.mem_univ true
    exact Bool.noConfusion hmem
  · intro _ h
    exact Bool.noConfusion h

end Proj
