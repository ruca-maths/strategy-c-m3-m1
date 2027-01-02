import Proj.Defs
import Proj.Statements.L0023
import Proj.Statements.L0074
import Proj.Statements.L0075
import Proj.Statements.L0105

/-!
# Statement of Lemma `L-0106` (General Obstruction Criterion for `L-0076`(2))

This file states `Proj.L0106.Stmt`, corresponding to ledger lemma `L-0106`
(in the corrected form of 2026-12-24).

In a topological space `(X, τ)` (`X : Type`, per G0 decision; `X = ∅` and `M = ∅` allowed):
- a *CP open neighborhood base* at `p : X` is `Proj.Aux.L0074.IsCPOpenNbhdBase p 𝒰`;
- a *1-CP closed neighborhood base* of `M : Set X` is `Proj.Aux.L0105.IsOneCPClosedNbhdBase M ℬ`;
- a *σ-CP closed neighborhood base* of `M : Set X` is `Proj.Aux.L0075.IsSigmaCPClosedNbhdBase M ℬ`;
- a *σ-CP open outer base* of `M : Set X` is `Proj.Aux.L0075.IsSigmaCPOpenOuterBase M 𝒪`;
- a *transitive open neighborhood assignment* on `X \ M` is
  `Proj.Aux.L0105.IsTransitiveOpenNbhdAssignment M W`, and the sequence of `L-0105`(B) is
  `Proj.Aux.L0105.IsSigmaNbhdAssignment M W`;
- a *σ-discrete closed network* is `𝒩seq : ℕ → Set (Set X)` as in `Proj.L0035.Stmt`, using
  `Proj.Aux.L0023.IsDiscreteClosedFamily`.

Among the two existing (equivalent) σ-CP definitions, only the one of `Proj.Aux.L0075` is used
here, as in `Proj.L0075.Stmt` and `Proj.L0076.Stmt`; `Proj.Aux.L0105.IsSigmaCPClosedNbhdBase`
does not occur.

The lemma states:
1. Let `X` be T₃ and `p : X`. If `𝒰` is a CP open neighborhood base at `p`, then
   `{closure U | U ∈ 𝒰}` is a 1-CP closed neighborhood base of `{p}` all of whose members are
   regular closed; in particular there is a transitive open neighborhood assignment `W` on
   `X \ {p}` with `p ∉ closure (⋃ z ∈ K, W z)` for every closed `K ⊆ X \ {p}`.
   Contrapositively, if every transitive open neighborhood assignment `W` on `X \ {p}` has a
   closed `K ⊆ X \ {p}` with `p ∈ closure (⋃ z ∈ K, W z)`, then `p` has no CP open
   neighborhood base.
2. If `X` is normal and T₁ (in particular, if `X` is M₃) and `M` is closed with a σ-CP open
   outer base, then `M` has a σ-CP closed neighborhood base. If `X` is an M₃ space in which
   every point has a CP open neighborhood base, then for every closed `M` the following are
   equivalent: (a) `M` has a σ-CP open outer base; (b) `M` has a σ-CP closed neighborhood
   base; (c) `M` has a sequence of assignments as in `L-0105`(B).
3. If `X` is M₃ but not M₁, then at least one of the following holds:
   - (i) some point `p` has no CP open neighborhood base (and `X` is not first-countable at
     `p`, hence not first-countable);
   - (ii) for every σ-discrete closed network `𝒩seq`, some member `N ∈ 𝒩seq r` has a nonempty
     nowhere dense closed boundary `M := N \ interior N` such that every sequence `W` of
     transitive open neighborhood assignments on `X \ M` admits a closed `K ⊆ X \ M` with
     `M ∩ closure (⋃ z ∈ K, W n z) ≠ ∅` for all `n`.
-/

namespace Proj

/-- Ledger `L-0106`:
(1) in a T₃ space, the closures of a CP open neighborhood base at `p` form a 1-CP closed
neighborhood base of `{p}` by regular closed sets, so `X \ {p}` has a transitive open
neighborhood assignment separating `p` from closed sets; and the contrapositive;
(2) in a normal T₁ space (in particular, an M₃ space), a closed set with a σ-CP open outer
base has a σ-CP closed neighborhood base; in an M₃ space whose points all have CP open
neighborhood bases, these two properties and condition (B) of `L-0105` are equivalent for
every closed set;
(3) an M₃ space that is not M₁ either (i) has a point without a CP open neighborhood base (at
which it is not first-countable), or (ii) every σ-discrete closed network has a member whose
boundary is a nonempty nowhere dense closed set for which every sequence of transitive open
neighborhood assignments fails condition (B) of `L-0105`. -/
abbrev L0106.Stmt : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    -- (1)
    (T1Space X → RegularSpace X → ∀ p : X,
      (∀ 𝒰 : Set (Set X), Aux.L0074.IsCPOpenNbhdBase p 𝒰 →
        Aux.L0105.IsOneCPClosedNbhdBase {p} {B : Set X | ∃ U ∈ 𝒰, B = closure U} ∧
        (∀ U ∈ 𝒰, closure U = closure (interior (closure U))) ∧
        (∃ W : X → Set X, Aux.L0105.IsTransitiveOpenNbhdAssignment {p} W ∧
          ∀ K : Set X, IsClosed K → K ⊆ {p}ᶜ → p ∉ closure (⋃ z ∈ K, W z))) ∧
      ((∀ W : X → Set X, Aux.L0105.IsTransitiveOpenNbhdAssignment {p} W →
          ∃ K : Set X, IsClosed K ∧ K ⊆ {p}ᶜ ∧ p ∈ closure (⋃ z ∈ K, W z)) →
        ¬ ∃ 𝒰 : Set (Set X), Aux.L0074.IsCPOpenNbhdBase p 𝒰)) ∧
    -- (2), first half: normal T₁ spaces, and in particular M₃ spaces
    (((T1Space X ∧ NormalSpace X) ∨ IsM3 X) → ∀ M : Set X, IsClosed M →
      (∃ 𝒪 : Set (Set X), Aux.L0075.IsSigmaCPOpenOuterBase M 𝒪) →
      ∃ ℬ : Set (Set X), Aux.L0075.IsSigmaCPClosedNbhdBase M ℬ) ∧
    -- (2), second half: (a) ↔ (b) and (b) ↔ (c)
    (IsM3 X →
      (∀ p : X, ∃ 𝒰 : Set (Set X), Aux.L0074.IsCPOpenNbhdBase p 𝒰) →
      ∀ M : Set X, IsClosed M →
        ((∃ 𝒪 : Set (Set X), Aux.L0075.IsSigmaCPOpenOuterBase M 𝒪) ↔
          (∃ ℬ : Set (Set X), Aux.L0075.IsSigmaCPClosedNbhdBase M ℬ)) ∧
        ((∃ ℬ : Set (Set X), Aux.L0075.IsSigmaCPClosedNbhdBase M ℬ) ↔
          (∃ W : ℕ → X → Set X, Aux.L0105.IsSigmaNbhdAssignment M W))) ∧
    -- (3)
    (IsM3 X → ¬ IsM1 X →
      ((∃ p : X, (¬ ∃ 𝒰 : Set (Set X), Aux.L0074.IsCPOpenNbhdBase p 𝒰) ∧
          ¬ (nhds p).IsCountablyGenerated) ∧
        ¬ FirstCountableTopology X) ∨
      (∀ 𝒩seq : ℕ → Set (Set X),
        (∀ r : ℕ, Aux.L0023.IsDiscreteClosedFamily (𝒩seq r)) →
        (∀ p : X, ∀ U : Set X, IsOpen U → p ∈ U →
          ∃ r : ℕ, ∃ D ∈ 𝒩seq r, p ∈ D ∧ D ⊆ U) →
        ∃ r : ℕ, ∃ N ∈ 𝒩seq r,
          let M : Set X := N \ interior N
          M = frontier N ∧
          (IsClosed M ∧ interior M = ∅) ∧
          M.Nonempty ∧
          ∀ W : ℕ → X → Set X,
            (∀ n : ℕ, Aux.L0105.IsTransitiveOpenNbhdAssignment M (W n)) →
            ∃ K : Set X, IsClosed K ∧ K ⊆ Mᶜ ∧
              ∀ n : ℕ, (M ∩ closure (⋃ z ∈ K, W n z)).Nonempty))

/-- Nonvacuity witness for parts (1) and (2): the two-point discrete space `Bool` is T₁,
regular, normal and M₃, every point `p` has the CP open neighborhood base `{{p}}`, and the
nonempty closed set `M = {true}` (with nonempty complement) has the σ-CP open outer base
`{{true}}`. (Part (3)'s premise `IsM3 X ∧ ¬ IsM1 X` is the negation of the main open problem
`M₃ → M₁`, and the premise of the contrapositive in part (1) requires a point without a CP
open neighborhood base, so no witness is given for these.) -/
example : ∃ (X : Type) (_ : TopologicalSpace X) (M : Set X),
    T1Space X ∧ RegularSpace X ∧ NormalSpace X ∧
    IsM3 X ∧
    (∀ p : X, ∃ 𝒰 : Set (Set X), Aux.L0074.IsCPOpenNbhdBase p 𝒰) ∧
    IsClosed M ∧ M.Nonempty ∧ Mᶜ.Nonempty ∧
    (∃ 𝒪 : Set (Set X), Aux.L0075.IsSigmaCPOpenOuterBase M 𝒪) := by
  let : TopologicalSpace Bool := ⊥
  have : DiscreteTopology Bool := ⟨rfl⟩
  have hcl : ∀ s : Set Bool, IsClosed s := fun s => isClosed_discrete s
  have hcp : ∀ 𝒜 : Set (Set Bool), IsClosurePreserving 𝒜 := by
    intro 𝒜 𝒜' _
    simp only [IsClosed.closure_eq (hcl _), Set.sUnion_eq_biUnion]
  refine ⟨Bool, inferInstance, {true}, inferInstance, inferInstance, inferInstance, ?_, ?_,
    hcl _, Set.singleton_nonempty _, ⟨false, by simp⟩, ?_⟩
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
  · refine ⟨{{true}}, ?_, ⟨fun _ => {{true}}, (Set.iUnion_const _).symm, fun _ => hcp _⟩,
      ?_, ?_⟩
    · rintro U rfl; exact isOpen_discrete _
    · rintro U rfl; exact Set.Subset.rfl
    · intro O _ hO
      exact ⟨{true}, rfl, hO⟩

end Proj
