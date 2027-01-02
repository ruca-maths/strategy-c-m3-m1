import Proj.Defs

/-!
# Statement of Lemma `L-0564` (Preservation of WAP under Closed Continuous Surjections)

This file defines `Proj.Aux.L0564.IsWAP` and states `Proj.L0564.Stmt`,
corresponding to ledger lemma `L-0564`.

A topological space `(X, τ)` is *WAP* if for every subset `A : Set X` that is not
closed in `X`, there exist a point `p ∈ closure A \ A` and a subset `F : Set X`
with `F ⊆ A` such that `closure F = F ∪ {p}`.

For any topological spaces `Z, Y : Type` (empty spaces allowed) and any closed
continuous surjection `f : Z → Y`, if `Z` is WAP then `Y` is WAP.
No separation axiom (`T₁`, `IsM3`), fiber assumption, or Axiom of Choice is required.

Ledger dependencies (used in the proof file): none.
-/

namespace Proj

namespace Aux.L0564

/-- A topological space `X` is *WAP* if for every non-closed subset `A : Set X`,
there exist a point `p ∈ closure A \ A` and a subset `F ⊆ A` such that
`closure F = F ∪ {p}`. -/
def IsWAP (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ A : Set X, ¬ IsClosed A →
    ∃ p ∈ closure A \ A, ∃ F : Set X, F ⊆ A ∧ closure F = F ∪ {p}

end Aux.L0564

/-- Ledger `L-0564`:
For any topological spaces `Z, Y : Type` (empty spaces allowed) and any closed
continuous surjection `f : Z → Y`, if `Z` is WAP then `Y` is WAP. -/
abbrev L0564.Stmt : Prop :=
  ∀ (Z : Type) [TopologicalSpace Z] (Y : Type) [TopologicalSpace Y]
    (f : Z → Y), IsClosedMap f → Continuous f → Function.Surjective f →
    Aux.L0564.IsWAP Z → Aux.L0564.IsWAP Y

/-- Nonvacuity witness: `Bool` with the indiscrete topology `⊤` is a nonempty WAP
space admitting non-closed subsets, and `id : Bool → Bool` is a closed continuous
surjection. -/
example : ∃ (Z : Type) (_ : TopologicalSpace Z) (Y : Type) (_ : TopologicalSpace Y)
    (f : Z → Y), Nonempty Z ∧ Nonempty Y ∧ (∃ A : Set Z, ¬ IsClosed A) ∧
      IsClosedMap f ∧ Continuous f ∧ Function.Surjective f ∧ Aux.L0564.IsWAP Z := by
  let : TopologicalSpace Bool := ⊤
  have hclosed_iff : ∀ s : Set Bool, IsClosed s ↔ s = ∅ ∨ s = Set.univ := by
    intro s
    rw [← isOpen_compl_iff, TopologicalSpace.isOpen_top_iff]
    simp only [Set.compl_empty_iff, Set.compl_univ_iff, or_comm]
  have hcl_of_ne : ∀ s : Set Bool, s.Nonempty → closure s = Set.univ := by
    intro s ⟨x, hx⟩
    have hcl := (hclosed_iff (closure s)).mp isClosed_closure
    rcases hcl with he | hu
    · exact absurd (he ▸ subset_closure hx : x ∈ (∅ : Set Bool)) id
    · exact hu
  have hnotcl : ¬ IsClosed ({true} : Set Bool) := by
    rw [hclosed_iff]
    rintro (h | h)
    · exact (Set.singleton_nonempty true).ne_empty h
    · have : false ∈ ({true} : Set Bool) := by rw [h]; trivial
      exact Bool.false_ne_true this
  have hWAP : Aux.L0564.IsWAP Bool := by
    intro A hA
    have hne : A.Nonempty := by
      by_contra h
      rw [Set.not_nonempty_iff_eq_empty] at h
      exact hA ((hclosed_iff A).mpr (Or.inl h))
    have hA_ne_univ : A ≠ Set.univ := fun h => hA ((hclosed_iff A).mpr (Or.inr h))
    have hcompl_ne : Aᶜ.Nonempty := by
      rw [Set.nonempty_compl]
      exact hA_ne_univ
    rcases hne with ⟨a, ha⟩
    rcases hcompl_ne with ⟨p, hp⟩
    have hAp : A ∪ {p} = Set.univ := by
      ext b
      constructor
      · intro _; trivial
      · intro _
        cases b <;> cases a <;> cases p <;> simp_all
    refine ⟨p, ⟨by rw [hcl_of_ne A ⟨a, ha⟩]; trivial, hp⟩, A, Set.Subset.rfl, ?_⟩
    rw [hcl_of_ne A ⟨a, ha⟩, hAp]
  exact ⟨Bool, inferInstance, Bool, inferInstance, id, ⟨true⟩, ⟨true⟩,
    ⟨{true}, hnotcl⟩, IsClosedMap.id, continuous_id, Function.surjective_id, hWAP⟩

end Proj
