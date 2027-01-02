import Proj.Defs
import Proj.Statements.L0074
import Proj.Statements.L0075
import Proj.Statements.L0105
import Proj.Statements.L0107

/-!
# Statement of Lemma `L-0129` (Transitive Open Neighborhood Assignments and Compact Sets)

This file defines `Proj.Aux.L0129.IsSeparatingNbhdSeq` and states `Proj.L0129.Stmt`,
corresponding to ledger lemma `L-0129`. Here `X : Type` (per G0 decision); `X = ∅`, `M = ∅`
and `K = ∅` are allowed. Notions reused from other statement files:
- M₂ space: `Proj.Aux.L0107.IsM2`;
- condition (B) of `L-0105`: `Proj.Aux.L0105.IsSigmaNbhdAssignment`;
- σ-CP closed neighborhood base: `Proj.Aux.L0105.IsSigmaCPClosedNbhdBase`;
- CP open neighborhood base at a point: `Proj.Aux.L0074.IsCPOpenNbhdBase`;
- σ-CP open outer base: `Proj.Aux.L0075.IsSigmaCPOpenOuterBase`.
-/

namespace Proj

namespace Aux.L0129

/-- `V : ℕ → X → Set X` assigns to each `n : ℕ` and `z : X` an open set `V n z` containing
`z`, such that
(i) for all `n`, `z`, `z'`: `V (n + 1) z ⊆ V n z`, and `z' ∈ V n z` implies
`V n z' ⊆ V n z`;
(ii) for every closed set `K` and every point `p ∉ K` there is `n` with
`p ∉ closure (⋃ z ∈ K, V n z)`. -/
def IsSeparatingNbhdSeq {X : Type*} [TopologicalSpace X] (V : ℕ → X → Set X) : Prop :=
  (∀ (n : ℕ) (z : X), IsOpen (V n z) ∧ z ∈ V n z) ∧
  (∀ (n : ℕ) (z z' : X), V (n + 1) z ⊆ V n z ∧ (z' ∈ V n z → V n z' ⊆ V n z)) ∧
  (∀ K : Set X, IsClosed K → ∀ p : X, p ∉ K → ∃ n : ℕ, p ∉ closure (⋃ z ∈ K, V n z))

end Aux.L0129

/-- Ledger `L-0129`:
(1) a T₃ space `X` is M₂ if and only if it has a sequence `V` with
`Aux.L0129.IsSeparatingNbhdSeq V`;
(2) for an M₂ space `X` and a compact set `M`:
(a) `M` is closed; for every `V` with `Aux.L0129.IsSeparatingNbhdSeq V`, the sequence
`W n z = V n z ∩ Mᶜ` satisfies condition (B) of `L-0105` (which only concerns the values at
`z ∉ M`); and `M` has a σ-CP closed neighborhood base;
(b) if moreover `X` is M₃ and every point has a CP open neighborhood base, then `M` has a σ-CP
open outer base; in particular this conclusion holds if `X` is M₃ and first-countable. -/
abbrev L0129.Stmt : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    -- (1)
    (T1Space X → RegularSpace X →
      (Aux.L0107.IsM2 X ↔ ∃ V : ℕ → X → Set X, Aux.L0129.IsSeparatingNbhdSeq V)) ∧
    -- (2)
    (Aux.L0107.IsM2 X → ∀ M : Set X, IsCompact M →
      -- (a)
      (IsClosed M ∧
        (∀ V : ℕ → X → Set X, Aux.L0129.IsSeparatingNbhdSeq V →
          Aux.L0105.IsSigmaNbhdAssignment M (fun n z => V n z ∩ Mᶜ)) ∧
        (∃ ℬ : Set (Set X), Aux.L0105.IsSigmaCPClosedNbhdBase M ℬ)) ∧
      -- (b)
      (IsM3 X → (∀ p : X, ∃ 𝒰 : Set (Set X), Aux.L0074.IsCPOpenNbhdBase p 𝒰) →
        ∃ 𝒪 : Set (Set X), Aux.L0075.IsSigmaCPOpenOuterBase M 𝒪) ∧
      -- (b), the first-countable case
      (IsM3 X → FirstCountableTopology X →
        ∃ 𝒪 : Set (Set X), Aux.L0075.IsSigmaCPOpenOuterBase M 𝒪))

/-- The definitions of a σ-CP closed neighborhood base in `Proj.Aux.L0105` and `Proj.Aux.L0075`
agree. -/
example (X : Type) [TopologicalSpace X] (M : Set X) (ℬ : Set (Set X)) :
    Aux.L0105.IsSigmaCPClosedNbhdBase M ℬ ↔ Aux.L0075.IsSigmaCPClosedNbhdBase M ℬ := by
  constructor
  · rintro ⟨⟨s, rfl, hs⟩, h1, h2⟩
    refine ⟨fun B hB => ?_, ⟨s, rfl, fun n => (hs n).1⟩, h1, h2⟩
    obtain ⟨n, hn⟩ := Set.mem_iUnion.mp hB
    exact (hs n).2 B hn
  · rintro ⟨hc, ⟨s, rfl, hs⟩, h1, h2⟩
    exact ⟨⟨s, rfl, fun n => ⟨hs n, fun B hB => hc B (Set.mem_iUnion.mpr ⟨n, hB⟩)⟩⟩, h1, h2⟩

/-- Nonvacuity witness: the discrete space `Bool` with `M = {true}` and `V n z = {z}` satisfies
every hypothesis of `L0129.Stmt`, and both `M` and `Mᶜ` are nonempty. -/
example : ∃ (X : Type) (_ : TopologicalSpace X) (M : Set X) (V : ℕ → X → Set X),
    T1Space X ∧ RegularSpace X ∧ Aux.L0107.IsM2 X ∧ IsM3 X ∧ FirstCountableTopology X ∧
    (∀ p : X, ∃ 𝒰 : Set (Set X), Aux.L0074.IsCPOpenNbhdBase p 𝒰) ∧
    Aux.L0129.IsSeparatingNbhdSeq V ∧ IsCompact M ∧ M.Nonempty ∧ Mᶜ.Nonempty := by
  have hcl : ∀ s : Set Bool, IsClosed s := fun s => isClosed_discrete s
  have hcp : ∀ 𝒜 : Set (Set Bool), IsClosurePreserving 𝒜 := by
    intro 𝒜 𝒜' _
    simp only [IsClosed.closure_eq (hcl _), Set.sUnion_eq_biUnion]
  refine ⟨Bool, inferInstance, {true}, fun _ z => {z}, inferInstance, inferInstance, ?_, ?_,
    inferInstance, ?_, ?_, isCompact_singleton, Set.singleton_nonempty _, ⟨false, by simp⟩⟩
  · exact ⟨inferInstance, inferInstance, Set.univ,
      fun z U hU hz => ⟨U, Set.mem_univ U, by rwa [hU.interior_eq], subset_rfl⟩,
      fun _ => Set.univ, (Set.iUnion_const _).symm, fun _ => hcp _⟩
  · refine ⟨inferInstance, fun U _ => U, ?_, fun _ _ _ _ h _ => h⟩
    intro U hU
    exact ⟨fun _ => hU, (Set.iUnion_const U).symm,
      by dsimp only; rw [(hcl U).closure_eq, Set.iUnion_const]⟩
  · intro p
    refine ⟨{{p}}, fun _ _ => isOpen_discrete _, hcp _, ?_, ?_⟩
    · rintro U rfl; exact Set.mem_singleton p
    · intro O _ hp
      exact ⟨{p}, rfl, Set.singleton_subset_iff.mpr hp⟩
  · refine ⟨fun _ z => ⟨isOpen_discrete _, Set.mem_singleton z⟩,
      fun _ z z' => ⟨subset_rfl, fun h => Set.singleton_subset_iff.mpr h⟩,
      fun K _ p hp => ⟨0, ?_⟩⟩
    rwa [(hcl _).closure_eq, Set.biUnion_of_singleton]

end Proj
