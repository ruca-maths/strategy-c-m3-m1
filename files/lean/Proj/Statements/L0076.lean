import Proj.Defs
import Proj.Statements.L0023
import Proj.Statements.L0074
import Proj.Statements.L0075

/-!
# Statement of Lemma `L-0076` (M₁ Reduction via CP Open and σ-CP Closed Neighborhood Bases)

This file states `Proj.L0076.Stmt`, corresponding to ledger lemma `L-0076`.

In a topological space `(X, τ)` (`X : Type`, per G0 decision; `X = ∅` allowed):
- a *CP open neighborhood base* at `p : X` is `Proj.Aux.L0074.IsCPOpenNbhdBase p 𝒰`;
- a *nowhere dense closed set* is a set `M : Set X` with `IsClosed M ∧ interior M = ∅`;
- a *σ-CP closed neighborhood base* of `M : Set X` is `Proj.Aux.L0075.IsSigmaCPClosedNbhdBase M ℬ`;
- a *σ-discrete closed network* is `𝒩seq : ℕ → Set (Set X)` as in `Proj.L0035.Stmt`, using
  `Proj.Aux.L0023.IsDiscreteClosedFamily`.

The lemma states:
1. If `(X, τ)` is an M₃ space (`Proj.IsM3 X`) in which every point admits a CP open
   neighborhood base and every nowhere dense closed set admits a σ-CP closed neighborhood
   base, then `(X, τ)` is an M₁ space (`Proj.IsM1 X`).
2. Contrapositively, if `(X, τ)` is an M₃ space that is not an M₁ space, then at least
   one of the following holds:
   - (i) some point `p : X` admits no CP open neighborhood base (and in particular, by
     `L-0054`, `X` is not first-countable);
   - (ii) for every σ-discrete closed network `𝒩seq` of `X`, there exist `r : ℕ` and
     `N ∈ 𝒩seq r` whose boundary `M := N \ interior N` is a nowhere dense closed set
     admitting no σ-CP closed neighborhood base.
-/

namespace Proj

/-- Ledger `L-0076`:
(1) An M₃ space `X : Type` in which every point admits a CP open neighborhood base and
every nowhere dense closed set admits a σ-CP closed neighborhood base is M₁.
(2) Contrapositively, if an M₃ space `X : Type` is not M₁, then either (i) some point
admits no CP open neighborhood base (and `X` is not first-countable), or (ii) for every
σ-discrete closed network `𝒩seq` of `X`, some member `N ∈ 𝒩seq r` has nowhere dense
closed boundary `M := N \ interior N` admitting no σ-CP closed neighborhood base. -/
abbrev L0076.Stmt : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    (IsM3 X →
      (∀ p : X, ∃ 𝒰 : Set (Set X), Aux.L0074.IsCPOpenNbhdBase p 𝒰) →
      (∀ M : Set X, IsClosed M → interior M = ∅ →
        ∃ ℬ : Set (Set X), Aux.L0075.IsSigmaCPClosedNbhdBase M ℬ) →
      IsM1 X) ∧
    (IsM3 X → ¬ IsM1 X →
      ((∃ p : X, ¬ ∃ 𝒰 : Set (Set X), Aux.L0074.IsCPOpenNbhdBase p 𝒰) ∧
        ¬ FirstCountableTopology X) ∨
      (∀ 𝒩seq : ℕ → Set (Set X),
        (∀ r : ℕ, Aux.L0023.IsDiscreteClosedFamily (𝒩seq r)) →
        (∀ p : X, ∀ U : Set X, IsOpen U → p ∈ U →
          ∃ r : ℕ, ∃ D ∈ 𝒩seq r, p ∈ D ∧ D ⊆ U) →
        ∃ r : ℕ, ∃ N ∈ 𝒩seq r,
          let M : Set X := N \ interior N
          (IsClosed M ∧ interior M = ∅) ∧
          ¬ ∃ ℬ : Set (Set X), Aux.L0075.IsSigmaCPClosedNbhdBase M ℬ))

/-- Nonvacuity witness for part (1): the one-point discrete space `Unit` is M₃, every
point admits the CP open neighborhood base `{Set.univ}`, and every nowhere dense closed
set (necessarily `∅`) admits the σ-CP closed neighborhood base `{∅}`. (Part (2)'s premise
`IsM3 X ∧ ¬ IsM1 X` is the negation of the main open problem `M₃ → M₁`, so no witness is
given for it.) -/
example : ∃ (X : Type) (_ : TopologicalSpace X),
    Nonempty X ∧
    IsM3 X ∧
    (∀ p : X, ∃ 𝒰 : Set (Set X), Aux.L0074.IsCPOpenNbhdBase p 𝒰) ∧
    (∀ M : Set X, IsClosed M → interior M = ∅ →
      ∃ ℬ : Set (Set X), Aux.L0075.IsSigmaCPClosedNbhdBase M ℬ) := by
  let : TopologicalSpace Unit := ⊥
  have hcl : ∀ s : Set Unit, IsClosed s := fun s => isClosed_discrete s
  have hcp : ∀ 𝒜 : Set (Set Unit), IsClosurePreserving 𝒜 := by
    intro 𝒜 𝒜' _
    simp only [IsClosed.closure_eq (hcl _), Set.sUnion_eq_biUnion]
  refine ⟨Unit, inferInstance, ⟨()⟩, ?_, ?_, ?_⟩
  · refine ⟨⟨fun _ => hcl _⟩, fun U _ => U, ?_, fun _ _ _ _ h _ => h⟩
    intro U hU
    exact ⟨fun _ => hU, (Set.iUnion_const U).symm,
      by dsimp only; rw [(hcl U).closure_eq, Set.iUnion_const]⟩
  · intro p
    refine ⟨{Set.univ}, ?_, hcp _, ?_, ?_⟩
    · rintro U rfl; exact isOpen_univ
    · rintro U rfl; trivial
    · intro O _ hp
      refine ⟨Set.univ, rfl, fun y _ => ?_⟩
      exact Subsingleton.elim p y ▸ hp
  · intro M _ hM_int
    have hM_eq : M = ∅ := by
      have : interior M = M := (isOpen_discrete M).interior_eq
      rw [← this, hM_int]
    subst hM_eq
    refine ⟨{∅}, ?_, ⟨fun _ => {∅}, (Set.iUnion_const _).symm, fun _ => hcp _⟩, ?_, ?_⟩
    · rintro B rfl; exact isClosed_empty
    · rintro B rfl; exact Set.empty_subset _
    · intro O _ _
      exact ⟨∅, rfl, Set.empty_subset _⟩

end Proj
