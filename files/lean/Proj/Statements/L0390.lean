import Proj.Defs
import Mathlib.Topology.LocallyFinite

/-!
# Statement of Lemma `L-0390`

This file states `Proj.L0390.Stmt`, corresponding to ledger lemma `L-0390`.

Let `X` be an `M₃` space (`X : Type`, per G0 decision; `X = ∅` allowed) and let `G` be
a closed-set neighborhood operator as in `[L-0007]`, i.e. any `G : Set X → ℕ → Set X`
satisfying the four conditions of `Proj.L0007.Stmt`. Suppose that for every `i` in an
index type `ι` (possibly empty) we are given `n i : ℕ`, a closed set `F i`, an open set
`U i`, and a closed set `H i ⊆ U i ∩ G (F i) (n i)`, such that for every `m : ℕ` the
indexed family `{U i : n i = m}` is locally finite. Then for every closed set `K` and
every `J ⊆ {i | F i ⊆ K}`, the set `K ∪ ⋃ i ∈ J, H i` is closed.

Ledger dependency: `Proj.L0007` (it provides an operator `G` satisfying the four
conditions assumed here).
-/

namespace Proj

/-- Ledger `L-0390`: in an `M₃` space `X : Type` with a closed-set neighborhood operator
`G` as in `[L-0007]` (`Proj.L0007`), let `H i ⊆ U i ∩ G (F i) (n i)` be closed sets, with
`U i` open, `F i` closed, and each level `{U i : n i = m}` locally finite. Then
`K ∪ ⋃ i ∈ J, H i` is closed for every closed `K` and every `J ⊆ {i | F i ⊆ K}`. -/
abbrev L0390.Stmt : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsM3 X →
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
    ∀ (ι : Type) (n : ι → ℕ) (F U H : ι → Set X),
      (∀ i : ι, IsClosed (F i)) →
      (∀ i : ι, IsOpen (U i)) →
      (∀ i : ι, IsClosed (H i)) →
      (∀ i : ι, H i ⊆ U i ∩ G (F i) (n i)) →
      (∀ m : ℕ, LocallyFinite (fun i : {i : ι // n i = m} => U i.val)) →
      ∀ K : Set X, IsClosed K →
        ∀ J : Set ι, (∀ i ∈ J, F i ⊆ K) →
          IsClosed (K ∪ ⋃ i ∈ J, H i)

/-- Nonvacuity witness: the one-point discrete space `Unit` with `G F n := F`, the
one-element index type, and `F i = U i = H i = univ` satisfies all the hypotheses of
`L0390.Stmt`. -/
example : ∃ (X : Type) (_ : TopologicalSpace X) (_ : Nonempty X), IsM3 X ∧
    ∃ G : Set X → ℕ → Set X,
      ((∀ F : Set X, IsClosed F → ∀ n : ℕ,
        IsOpen (G F n) ∧ F ⊆ G F (n + 1) ∧ G F (n + 1) ⊆ G F n) ∧
      (∀ F₁ F₂ : Set X, IsClosed F₁ → IsClosed F₂ → F₁ ⊆ F₂ →
        ∀ n : ℕ, G F₁ n ⊆ G F₂ n) ∧
      (∀ F : Set X, IsClosed F →
        F = (⋂ n : ℕ, G F n) ∧
        F = (⋂ n : ℕ, closure (G F n))) ∧
      (∀ F : Set X, IsClosed F → ∀ x : X, x ∉ F →
        ∃ n : ℕ, x ∉ closure (⋃ y ∈ F, G {y} n))) ∧
    ∃ (ι : Type) (_ : Nonempty ι) (n : ι → ℕ) (F U H : ι → Set X),
      (∀ i : ι, IsClosed (F i)) ∧
      (∀ i : ι, IsOpen (U i)) ∧
      (∀ i : ι, IsClosed (H i)) ∧
      (∀ i : ι, H i ⊆ U i ∩ G (F i) (n i)) ∧
      (∀ m : ℕ, LocallyFinite (fun i : {i : ι // n i = m} => U i.val)) := by
  let : TopologicalSpace Unit := ⊥
  have : DiscreteTopology Unit := ⟨rfl⟩
  have hcl : ∀ s : Set Unit, IsClosed s := fun s => isClosed_discrete s
  refine ⟨Unit, inferInstance, inferInstance,
    ⟨⟨fun _ => hcl _⟩, fun U _ => U,
      fun U _ => ⟨fun _ => isOpen_discrete U, (Set.iUnion_const U).symm,
        by dsimp only; rw [(hcl U).closure_eq, Set.iUnion_const]⟩,
      fun _ _ _ _ h _ => h⟩,
    fun F _ => F, ⟨?_, ?_, ?_, ?_⟩,
    Unit, inferInstance, fun _ => 0, fun _ => Set.univ, fun _ => Set.univ,
    fun _ => Set.univ, fun _ => hcl _, fun _ => isOpen_discrete _, fun _ => hcl _,
    fun _ => by simp, fun _ => locallyFinite_of_finite _⟩
  · exact fun F _ _ => ⟨isOpen_discrete F, subset_rfl, subset_rfl⟩
  · exact fun _ _ _ _ h _ => h
  · exact fun F _ => ⟨(Set.iInter_const F).symm,
      by dsimp only; rw [(hcl F).closure_eq, Set.iInter_const]⟩
  · intro F _ x hx
    exact ⟨0, by rwa [(hcl _).closure_eq, Set.biUnion_of_singleton]⟩

end Proj
