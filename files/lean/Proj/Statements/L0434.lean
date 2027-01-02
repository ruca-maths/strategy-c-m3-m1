import Proj.Statements.L0033

/-!
# Statement of Lemma `L-0434` (Regular Closed CP Expansion in `M₃` Spaces with Property (E))

This file defines `Proj.Aux.L0434.{IsIndexedCP, HasE}` and states `Proj.L0434.Stmt`,
corresponding to ledger lemma `L-0434`.

Definitions:
- An indexed family `A : ι → Set X` is *closure-preserving (CP)*
  (`Proj.Aux.L0434.IsIndexedCP A`) if `closure (⋃ i ∈ J, A i) = ⋃ i ∈ J, closure (A i)`
  for every `J : Set ι`. This is the indexed counterpart of `Proj.IsClosurePreserving`
  (which is about set families `𝒜 : Set (Set X)`); the two are related by
  `IsIndexedCP A ↔ IsClosurePreserving (Set.range A)`, checked in an `example` below.
- A *CP outer base* of `H` is `Proj.Aux.L0033.IsCPOuterBase H 𝒪` (reused from
  `Proj.Statements.L0033`): a closure-preserving family `𝒪` of open sets, all containing
  `H`, such that every open `W ⊇ H` contains some `O ∈ 𝒪`.
- A space `Z` *has (E)* (`Proj.Aux.L0434.HasE Z`) if every closed subset of `Z` has a CP
  outer base in `Z`. For a subspace `S : Set X`, write `HasE ↥S`.

The lemma: let `Z : Type` be an `M₃` space (`Proj.IsM3`; `Z = ∅` allowed) with (E), `ℬ` a
closure-preserving family of closed sets (`ℬ = ∅` allowed), `A : Type` any index type
(`A` empty allowed), and for each `α : A` let `B α ∈ ℬ` (`B` need not be injective) and
let `H α ⊇ B α` be open. Then there is an indexed CP family `W : A → Set Z` of regular
closed sets (`W α = closure (interior (W α))`, which implies `IsClosed (W α)`) with
`B α ⊆ interior (W α)` and `W α ⊆ H α` for all `α`.

Universe of `A`: as in `Proj.L0024.Stmt`, `A : Type`. This covers index types built from
`Z : Type`, e.g. `Λ × Set Z × ℕ` with `Λ : Type`.

Ledger dependencies (to be used in the proof file): `Proj.L0007`, `Proj.L0013`,
`Proj.L0024`, `Proj.L0050`.
-/

namespace Proj

namespace Aux.L0434

/-- An indexed family `A : ι → Set X` is *closure-preserving (CP)* if for every set
`J : Set ι` of indices, the closure of `⋃ i ∈ J, A i` equals `⋃ i ∈ J, closure (A i)`.
Equivalent to `Proj.IsClosurePreserving (Set.range A)`. -/
def IsIndexedCP {X : Type*} [TopologicalSpace X] {ι : Type*} (A : ι → Set X) : Prop :=
  ∀ J : Set ι, closure (⋃ i ∈ J, A i) = ⋃ i ∈ J, closure (A i)

/-- Property (E) of a topological space `Z`: every closed set `H` of `Z` (including `∅`
and `Set.univ`) has a closure-preserving outer base in `Z`. -/
def HasE (Z : Type*) [TopologicalSpace Z] : Prop :=
  ∀ H : Set Z, IsClosed H → ∃ 𝒪 : Set (Set Z), Aux.L0033.IsCPOuterBase H 𝒪

end Aux.L0434

/-- Ledger `L-0434`: Let `Z : Type` be an `M₃` space with property (E), `ℬ` a
closure-preserving family of closed sets of `Z`, and `A : Type` any index type with sets
`B α ∈ ℬ` (repetitions allowed) and open sets `H α ⊇ B α`. Then there is an indexed
closure-preserving family `W : A → Set Z` of regular closed sets such that
`B α ⊆ interior (W α)` and `W α ⊆ H α` for every `α : A`. -/
abbrev L0434.Stmt : Prop :=
  ∀ (Z : Type) [TopologicalSpace Z], IsM3 Z → Aux.L0434.HasE Z →
    ∀ ℬ : Set (Set Z), (∀ B ∈ ℬ, IsClosed B) → IsClosurePreserving ℬ →
      ∀ (A : Type) (B H : A → Set Z),
        (∀ α : A, B α ∈ ℬ) →
        (∀ α : A, IsOpen (H α)) →
        (∀ α : A, B α ⊆ H α) →
        ∃ W : A → Set Z,
          (∀ α : A, W α = closure (interior (W α))) ∧
          Aux.L0434.IsIndexedCP W ∧
          (∀ α : A, B α ⊆ interior (W α) ∧ W α ⊆ H α)

/-- Sanity check: the indexed notion `IsIndexedCP` agrees with `Proj.IsClosurePreserving`
of the range (repetitions of members do not matter). -/
example {X : Type*} [TopologicalSpace X] {ι : Type*} (A : ι → Set X) :
    Aux.L0434.IsIndexedCP A ↔ IsClosurePreserving (Set.range A) := by
  constructor
  · intro h 𝒜' h𝒜'
    have h𝒜eq : 𝒜' = A '' (A ⁻¹' 𝒜') := (Set.image_preimage_eq_of_subset h𝒜').symm
    have hJ := h (A ⁻¹' 𝒜')
    rw [h𝒜eq, Set.sUnion_image, Set.biUnion_image]
    exact hJ
  · intro h J
    have hJ := h (A '' J) (Set.image_subset_range A J)
    rwa [Set.sUnion_image, Set.biUnion_image] at hJ

/-- Nonvacuity witness: the two-point discrete space `Bool`, with `ℬ` the family of all
subsets, and the non-injective indexed family `B α = H α = {α.1}` (`α : Bool × Bool`),
satisfies all hypotheses of `L0434.Stmt`. -/
example : ∃ (Z : Type) (_ : TopologicalSpace Z) (ℬ : Set (Set Z))
    (A : Type) (B H : A → Set Z),
    Nonempty Z ∧ Nonempty A ∧ ¬ Function.Injective B ∧
    IsM3 Z ∧ Aux.L0434.HasE Z ∧
    (∀ B ∈ ℬ, IsClosed B) ∧ IsClosurePreserving ℬ ∧
    (∀ α : A, B α ∈ ℬ) ∧
    (∀ α : A, IsOpen (H α)) ∧
    (∀ α : A, B α ⊆ H α) := by
  let : TopologicalSpace Bool := ⊥
  have : DiscreteTopology Bool := ⟨rfl⟩
  have hcp : ∀ 𝒜 : Set (Set Bool), IsClosurePreserving 𝒜 := by
    intro 𝒜 𝒜' _
    simp only [(isClosed_discrete _).closure_eq, Set.sUnion_eq_biUnion]
  have hM3 : IsM3 Bool :=
    ⟨inferInstance, fun U _ => U,
      fun U _ => ⟨fun _ => isOpen_discrete U,
        (Set.iUnion_const U).symm,
        by simp only [(isClosed_discrete U).closure_eq, Set.iUnion_const]⟩,
      fun _ _ _ _ hUV _ => hUV⟩
  refine ⟨Bool, inferInstance, Set.univ, Bool × Bool, fun α => {α.1}, fun α => {α.1},
    ⟨true⟩, ⟨(true, true)⟩, ?_, hM3, ?_, fun _ _ => isClosed_discrete _, hcp _,
    fun _ => Set.mem_univ _, fun _ => isOpen_discrete _, fun _ => Set.Subset.rfl⟩
  · intro hinj
    have h : ((true, true) : Bool × Bool) = (true, false) := hinj rfl
    simp at h
  · intro H _
    refine ⟨{H}, fun _ _ => isOpen_discrete _, hcp _, ?_, ?_⟩
    · intro O hO
      rw [Set.mem_singleton_iff.mp hO]
    · intro W _ hW
      exact ⟨H, Set.mem_singleton _, Set.Subset.rfl, hW⟩

end Proj
