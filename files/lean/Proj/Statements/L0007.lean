import Proj.Defs

/-!
# Statement of Lemma `L-0007` (Closed-Set Neighborhood Operator in `M₃` Spaces)

This file states `Proj.L0007.Stmt`, corresponding to ledger lemma `L-0007`:
every M₃ topological space `(X, τ)` (with `X : Type`, per G0 decision) admits
a map `G : Set X → ℕ → Set X` assigning to each closed set `F` and `n : ℕ`
an open set `G F n` such that:
1. `G F n` is open and `F ⊆ G F (n + 1) ⊆ G F n` for all `n : ℕ`;
2. `G F₁ n ⊆ G F₂ n` for closed sets `F₁ ⊆ F₂` and all `n : ℕ`;
3. `F = ⋂ n, G F n = ⋂ n, closure (G F n)` for every closed set `F`;
4. for every closed set `F` and `x ∉ F`, there exists `n : ℕ` with
   `x ∉ closure (⋃ y ∈ F, G {y} n)`.
-/

namespace Proj

/-- Ledger `L-0007`: Every M₃ topological space `X : Type` admits a closed-set
neighborhood operator `G : Set X → ℕ → Set X` satisfying (1)–(4). -/
abbrev L0007.Stmt : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsM3 X →
    ∃ G : Set X → ℕ → Set X,
      (∀ F : Set X, IsClosed F → ∀ n : ℕ,
        IsOpen (G F n) ∧ F ⊆ G F (n + 1) ∧ G F (n + 1) ⊆ G F n) ∧
      (∀ F₁ F₂ : Set X, IsClosed F₁ → IsClosed F₂ → F₁ ⊆ F₂ →
        ∀ n : ℕ, G F₁ n ⊆ G F₂ n) ∧
      (∀ F : Set X, IsClosed F →
        F = (⋂ n : ℕ, G F n) ∧
        F = (⋂ n : ℕ, closure (G F n))) ∧
      (∀ F : Set X, IsClosed F → ∀ x : X, x ∉ F →
        ∃ n : ℕ, x ∉ closure (⋃ y ∈ F, G {y} n))

/-- Nonvacuity witness: the empty space `Empty` satisfies the hypothesis `IsM3`. -/
example : ∃ (X : Type) (_ : TopologicalSpace X), IsM3 X :=
  ⟨Empty, inferInstance, inferInstance, fun _ _ => ∅,
    fun U _ => by
      have hU : U = ∅ := Set.eq_empty_of_forall_notMem fun x => x.elim
      subst hU
      exact ⟨fun _ => isOpen_empty, by simp, by simp⟩,
    fun _ _ _ _ _ _ => Set.Subset.rfl⟩

end Proj
