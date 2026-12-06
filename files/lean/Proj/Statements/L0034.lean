import Proj.Defs

/-!
# Statement of Lemma `L-0034` (g-Function Properties and Heath–Hodel Conditions (B), (C))

This file states `Proj.L0034.Stmt`, corresponding to ledger lemma `L-0034`:
for any M₃ topological space `(X, τ)` (with `X : Type`, per G0 decision) and any
closed-set neighborhood operator `G : Set X → ℕ → Set X` satisfying the four
conditions of `[L-0007]`, setting `g n x := G {x} n` gives:
1. for all `n : ℕ` and `x : X`, `IsOpen (g n x)` and `x ∈ g (n + 1) x ⊆ g n x`;
2. (Heath–Hodel Condition (C)) for any `p : X` and sequences `y x : ℕ → X`
   with `p ∈ g n (y n)` and `y n ∈ g n (x n)` for all `n : ℕ`, the sequence
   `x` converges to `p` (for every open `W` with `p ∈ W`, there exists `K : ℕ`
   such that `x n ∈ W` for all `n ≥ K`);
3. (Corollary: Condition (B)) for any `p : X` and sequence `x : ℕ → X` with
   `p ∈ g n (x n)` for all `n : ℕ`, the sequence `x` converges to `p`.
-/

namespace Proj

/-- Ledger `L-0034`: In any M₃ topological space `X : Type`, the function
`g n x := G {x} n` induced by a closed-set neighborhood operator `G` from
`[L-0007]` satisfies basic open-neighborhood monotonicity (1), Heath–Hodel
Condition (C) (2), and Condition (B) (3). -/
abbrev L0034.Stmt : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsM3 X →
    ∀ G : Set X → ℕ → Set X,
      ((∀ F : Set X, IsClosed F → ∀ n : ℕ,
        IsOpen (G F n) ∧ F ⊆ G F (n + 1) ∧ G F (n + 1) ⊆ G F n) ∧
      (∀ F₁ F₂ : Set X, IsClosed F₁ → IsClosed F₂ → F₁ ⊆ F₂ →
        ∀ n : ℕ, G F₁ n ⊆ G F₂ n) ∧
      (∀ F : Set X, IsClosed F →
        F = (⋂ n : ℕ, G F n) ∧
        F = (⋂ n : ℕ, closure (G F n))) ∧
      (∀ F : Set X, IsClosed F → ∀ x : X, x ∉ F →
        ∃ n : ℕ, x ∉ closure (⋃ y ∈ F, G {y} n))) →
      let g : ℕ → X → Set X := fun n x => G {x} n
      (∀ n : ℕ, ∀ x : X, IsOpen (g n x) ∧ x ∈ g (n + 1) x ∧ g (n + 1) x ⊆ g n x) ∧
      (∀ p : X, ∀ y x : ℕ → X,
        (∀ n : ℕ, p ∈ g n (y n) ∧ y n ∈ g n (x n)) →
        ∀ W : Set X, IsOpen W → p ∈ W → ∃ K : ℕ, ∀ n : ℕ, K ≤ n → x n ∈ W) ∧
      (∀ p : X, ∀ x : ℕ → X,
        (∀ n : ℕ, p ∈ g n (x n)) →
        ∀ W : Set X, IsOpen W → p ∈ W → ∃ K : ℕ, ∀ n : ℕ, K ≤ n → x n ∈ W)

/-- Nonvacuity witness: the empty space `Empty` with `G := fun _ _ => ∅`
satisfies both `IsM3` and the four `[L-0007]` operator hypotheses of `L0034.Stmt`. -/
example : ∃ (X : Type) (_ : TopologicalSpace X),
    IsM3 X ∧
    ∃ G : Set X → ℕ → Set X,
      (∀ F : Set X, IsClosed F → ∀ n : ℕ,
        IsOpen (G F n) ∧ F ⊆ G F (n + 1) ∧ G F (n + 1) ⊆ G F n) ∧
      (∀ F₁ F₂ : Set X, IsClosed F₁ → IsClosed F₂ → F₁ ⊆ F₂ →
        ∀ n : ℕ, G F₁ n ⊆ G F₂ n) ∧
      (∀ F : Set X, IsClosed F →
        F = (⋂ n : ℕ, G F n) ∧
        F = (⋂ n : ℕ, closure (G F n))) ∧
      (∀ F : Set X, IsClosed F → ∀ x : X, x ∉ F →
        ∃ n : ℕ, x ∉ closure (⋃ y ∈ F, G {y} n)) :=
  ⟨Empty, inferInstance,
    ⟨inferInstance, fun _ _ => ∅,
      fun U _ => by
        have hU : U = ∅ := Set.eq_empty_of_forall_notMem fun x => x.elim
        subst hU
        exact ⟨fun _ => isOpen_empty, by simp, by simp⟩,
      fun _ _ _ _ _ _ => Set.Subset.rfl⟩,
    fun _ _ => ∅,
    fun F _ n => by
      have hF : F = ∅ := Set.eq_empty_of_forall_notMem fun x => x.elim
      subst hF
      exact ⟨isOpen_empty, Set.Subset.rfl, Set.Subset.rfl⟩,
    fun _ _ _ _ _ _ => Set.Subset.rfl,
    fun F _ => by
      have hF : F = ∅ := Set.eq_empty_of_forall_notMem fun x => x.elim
      subst hF
      exact ⟨by simp [Set.iInter_const], by simp [Set.iInter_const]⟩,
    fun _ _ x => x.elim⟩

end Proj
