import Proj.Defs
import Proj.Statements.L0023
import Proj.Statements.L0074
import Proj.Statements.L0336

/-!
# Statement of Lemma `L-0022` (σ-Discrete `M₃` Spaces with CP Neighborhood Bases are `M₁`)

This file states `Proj.L0022.Stmt`, corresponding to ledger lemma `L-0022`.

For an M₃ space `(X, τ)` (`X : Type`, per G0 decision; `X = ∅` allowed):
- a subset `S : Set X` is *σ-discrete* if `Proj.Aux.L0336.IsSigmaDiscrete S`, i.e. it is a
  countable union of sets that are discrete in the subspace topology;
- a subset `S : Set X` is *σ-closed-discrete* if `Proj.Aux.L0022.IsSigmaClosedDiscrete S`,
  i.e. it is a countable union of closed subsets of `X` that are discrete in the subspace
  topology;
- `Proj.Aux.L0022.isolatedPoints X` is the set `I = {x | {x} is open}`;
- a *CP open neighborhood base* at `p : X` is `Proj.Aux.L0074.IsCPOpenNbhdBase p 𝒰`;
- a *discrete closed family* is `Proj.Aux.L0023.IsDiscreteClosedFamily`.

The lemma states:
1. `X` is σ-closed-discrete if and only if `X` is σ-discrete; moreover a set `F : Set X` is
   closed and discrete in the subspace topology if and only if `{{y} | y ∈ F}` is a discrete
   closed family.
2. `I` is σ-closed-discrete.
3. If every point of `X` has a CP open neighborhood base (in particular, if `X` is
   first-countable), and `X` or `X \ I` is σ-discrete, then `X` is an M₁ space.
-/

namespace Proj

namespace Aux.L0022

/-- A subset `S : Set X` is *σ-closed-discrete* if `S = ⋃ k : ℕ, F k` for some sequence of
closed subsets `F k` of `X`, each discrete in the subspace topology (`F k = ∅` allowed). -/
def IsSigmaClosedDiscrete {X : Type*} [TopologicalSpace X] (S : Set X) : Prop :=
  ∃ F : ℕ → Set X, (∀ k : ℕ, IsClosed (F k) ∧ DiscreteTopology ↥(F k)) ∧ S = ⋃ k : ℕ, F k

/-- The set `I = {x : X | {x} is open}` of isolated points of `X`. -/
def isolatedPoints (X : Type*) [TopologicalSpace X] : Set X :=
  {x : X | IsOpen ({x} : Set X)}

end Aux.L0022

/-- Ledger `L-0022`: for every M₃ space `X : Type`,
(1) `X` is a countable union of closed discrete subsets iff it is a countable union of
discrete subspaces, where a subset `F` is closed and discrete iff `{{y} | y ∈ F}` is a
discrete closed family;
(2) the set of isolated points of `X` is σ-closed-discrete;
(3) if every point of `X` has a CP open neighborhood base, or `X` is first-countable (which
implies the former), and if `X` or the set of non-isolated points of `X` is σ-discrete, then
`X` is an M₁ space. -/
abbrev L0022.Stmt : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsM3 X →
    -- (1)
    ((Aux.L0022.IsSigmaClosedDiscrete (Set.univ : Set X) ↔
        Aux.L0336.IsSigmaDiscrete (Set.univ : Set X)) ∧
      (∀ F : Set X, (IsClosed F ∧ DiscreteTopology ↥F) ↔
        Aux.L0023.IsDiscreteClosedFamily {A : Set X | ∃ y ∈ F, A = {y}})) ∧
    -- (2)
    Aux.L0022.IsSigmaClosedDiscrete (Aux.L0022.isolatedPoints X) ∧
    -- (3)
    ((FirstCountableTopology X →
        ∀ p : X, ∃ 𝒰 : Set (Set X), Aux.L0074.IsCPOpenNbhdBase p 𝒰) ∧
      (((∀ p : X, ∃ 𝒰 : Set (Set X), Aux.L0074.IsCPOpenNbhdBase p 𝒰) ∨
          FirstCountableTopology X) →
        (Aux.L0336.IsSigmaDiscrete (Set.univ : Set X) ∨
          Aux.L0336.IsSigmaDiscrete (Aux.L0022.isolatedPoints X)ᶜ) →
        IsM1 X))

/-- Nonvacuity witness: the nonempty discrete space `Bool` is M₃ and satisfies every
hypothesis of part (3) of `L0022.Stmt` (both alternatives in each disjunction). -/
example : ∃ (X : Type) (_ : TopologicalSpace X),
    Nonempty X ∧
    IsM3 X ∧
    (∀ p : X, ∃ 𝒰 : Set (Set X), Aux.L0074.IsCPOpenNbhdBase p 𝒰) ∧
    FirstCountableTopology X ∧
    Aux.L0336.IsSigmaDiscrete (Set.univ : Set X) ∧
    Aux.L0336.IsSigmaDiscrete (Aux.L0022.isolatedPoints X)ᶜ := by
  let : TopologicalSpace Bool := ⊥
  have : DiscreteTopology Bool := ⟨rfl⟩
  have hcl : ∀ s : Set Bool, IsClosed s := fun s => isClosed_discrete s
  have hcp : ∀ 𝒜 : Set (Set Bool), IsClosurePreserving 𝒜 := by
    intro 𝒜 𝒜' _
    simp only [IsClosed.closure_eq (hcl _), Set.sUnion_eq_biUnion]
  refine ⟨Bool, inferInstance, ⟨true⟩, ?_, ?_, inferInstance,
    ⟨fun _ => Set.univ, fun _ => inferInstance, (Set.iUnion_const _).symm⟩,
    ⟨fun _ => (Aux.L0022.isolatedPoints Bool)ᶜ, fun _ => inferInstance,
      (Set.iUnion_const _).symm⟩⟩
  · refine ⟨inferInstance, fun U _ => U, ?_, fun _ _ _ _ h _ => h⟩
    intro U hU
    exact ⟨fun _ => hU, (Set.iUnion_const U).symm,
      by dsimp only; rw [(hcl U).closure_eq, Set.iUnion_const]⟩
  · intro p
    refine ⟨{{p}}, ?_, hcp _, ?_, ?_⟩
    · rintro U rfl; exact isOpen_discrete _
    · rintro U rfl; exact Set.mem_singleton p
    · intro O _ hp
      exact ⟨{p}, rfl, Set.singleton_subset_iff.mpr hp⟩

end Proj
