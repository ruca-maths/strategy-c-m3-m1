import Proj.Defs
import Proj.Statements.L0007

/-!
# Statement of Lemma `L-0077` (CP-Family Construction and Sequential Fan Obstruction)

This file states `Proj.L0077.Stmt`, corresponding to ledger lemma `L-0077`:
let `(X, τ)` be an `M₃` space (`Proj.IsM3`, `X : Type`), `G` a closed-set
neighborhood operator as in `[L-0007]` (`Proj.L0007.Stmt`, captured by
`Proj.Aux.L0077.IsClosedLayerMap`), and `M ⊆ X` a closed set. Then:
1. If for each `n : ℕ`, `ℱ n` is a closure-preserving family of closed sets with
   `F ⊆ G M n` for every `F ∈ ℱ n`, then
   `ℬ := {M ∪ ⋃ n, Fseq n | ∀ n, Fseq n ∈ ℱ n}` is a closure-preserving family of
   closed sets.
2. For a singleton closed set `M = {p}` (`p : X`), if each `ℱ n` is the arbitrary
   union family `unionFamily (𝒦 n) := {⋃₀ 𝒦' | 𝒦' ⊆ 𝒦 n}` of a locally finite
   closed family `𝒦 n` and satisfies the open-neighborhood approximation condition
   (`Proj.Aux.L0077.ApproximatesOpenNhds p ℱ`), then `p` admits a countable open
   neighborhood base (`Proj.Aux.L0077.HasCountableOpenNhdBase p`).
3. In particular, the sequential fan `S_ω := {0} ∪ (ℕ × ℕ≥1)`
   (`Proj.Aux.L0077.SeqFan`, with every `(k, m) ∈ ℕ × ℕ≥1` isolated and basic open
   neighborhoods `U(f) := {0} ∪ {(k, m) | m ≥ f k}` at `0`) is an `M₃` space whose
   wedge point `0` has no countable open neighborhood base, and no locally finite
   part construction of the type in (2) exists for `M = {0}`.

Ledger dependency (to be used in the proof file): `Proj.L0007`.
-/

namespace Proj

namespace Aux.L0077

/-- The four conditions of `Proj.L0007.Stmt` on a closed-set neighborhood operator
`G : Set X → ℕ → Set X` (called a closed layering map in `L-0077`). -/
def IsClosedLayerMap {X : Type*} [TopologicalSpace X] (G : Set X → ℕ → Set X) : Prop :=
  (∀ F : Set X, IsClosed F → ∀ n : ℕ,
    IsOpen (G F n) ∧ F ⊆ G F (n + 1) ∧ G F (n + 1) ⊆ G F n) ∧
  (∀ F₁ F₂ : Set X, IsClosed F₁ → IsClosed F₂ → F₁ ⊆ F₂ →
    ∀ n : ℕ, G F₁ n ⊆ G F₂ n) ∧
  (∀ F : Set X, IsClosed F →
    F = (⋂ n : ℕ, G F n) ∧
    F = (⋂ n : ℕ, closure (G F n))) ∧
  (∀ F : Set X, IsClosed F → ∀ x : X, x ∉ F →
    ∃ n : ℕ, x ∉ closure (⋃ y ∈ F, G {y} n))

/-- A family `𝒦 : Set (Set X)` is a locally finite closed family if every member
is closed and every point `z : X` has an open neighborhood `Q` intersecting only
finitely many members of `𝒦`. -/
def IsLocallyFiniteClosedFamily {X : Type*} [TopologicalSpace X] (𝒦 : Set (Set X)) : Prop :=
  (∀ K ∈ 𝒦, IsClosed K) ∧
  ∀ z : X, ∃ Q : Set X, IsOpen Q ∧ z ∈ Q ∧ {K ∈ 𝒦 | (Q ∩ K).Nonempty}.Finite

/-- The family of arbitrary unions of subfamilies of `𝒦`:
`{⋃ 𝒦' : 𝒦' ⊆ 𝒦}`. -/
def unionFamily {X : Type*} (𝒦 : Set (Set X)) : Set (Set X) :=
  {F : Set X | ∃ 𝒦' ⊆ 𝒦, F = ⋃₀ 𝒦'}

/-- The open-neighborhood approximation condition in `L-0077`(2) at `p : X`:
for every open neighborhood `O` of `p`, there exists a sequence `Fseq` with
`Fseq n ∈ ℱ n` for all `n : ℕ`, `p ∈ ⋃ n, interior (Fseq n)`, and
`⋃ n, Fseq n ⊆ O`. -/
def ApproximatesOpenNhds {X : Type*} [TopologicalSpace X]
    (p : X) (ℱ : ℕ → Set (Set X)) : Prop :=
  ∀ O : Set X, IsOpen O → p ∈ O →
    ∃ Fseq : ℕ → Set X,
      (∀ n : ℕ, Fseq n ∈ ℱ n) ∧
      p ∈ (⋃ n : ℕ, interior (Fseq n)) ∧
      (⋃ n : ℕ, Fseq n) ⊆ O

/-- `p : X` has a countable (at most countable) open neighborhood base. -/
def HasCountableOpenNhdBase {X : Type*} [TopologicalSpace X] (p : X) : Prop :=
  ∃ 𝒰 : Set (Set X),
    𝒰.Countable ∧
    (∀ U ∈ 𝒰, IsOpen U ∧ p ∈ U) ∧
    (∀ V : Set X, IsOpen V → p ∈ V → ∃ U ∈ 𝒰, U ⊆ V)

/-- Positive natural numbers `ℕ≥1 := {m : ℕ // 1 ≤ m}`. -/
abbrev PosNat : Type := {m : ℕ // 1 ≤ m}

/-- Carrier of the sequential fan `S_ω := {0} ∪ (ℕ × ℕ≥1)`. -/
def SeqFan : Type := Option (ℕ × PosNat)

/-- The wedge point `0 ∈ S_ω`. -/
def SeqFan.zero : SeqFan := none

/-- A leaf point `(k, m) ∈ ℕ × ℕ≥1` of `S_ω`. -/
def SeqFan.leaf (k : ℕ) (m : PosNat) : SeqFan := some (k, m)

/-- Basic open neighborhood `U(f) := {0} ∪ {(k, m) : m ≥ f k}` of `0` in `S_ω`. -/
def SeqFan.basicNhd (f : ℕ → PosNat) : Set SeqFan :=
  {x | match x with
    | none => True
    | some (k, m) => (f k).val ≤ m.val}

/-- Topology on `S_ω`: every point `(k, m) ∈ ℕ × ℕ≥1` is isolated, and a set
containing `0` is open iff it contains `U(f)` for some `f : ℕ → ℕ≥1`. -/
instance SeqFan.instTopologicalSpace : TopologicalSpace SeqFan where
  IsOpen U := SeqFan.zero ∈ U → ∃ f : ℕ → PosNat, SeqFan.basicNhd f ⊆ U
  isOpen_univ := fun _ => ⟨fun _ => ⟨1, le_rfl⟩, Set.subset_univ _⟩
  isOpen_inter := by
    intro U V hU hV h0
    rcases hU h0.1 with ⟨f, hf⟩
    rcases hV h0.2 with ⟨g, hg⟩
    refine ⟨fun k => ⟨max (f k).val (g k).val, le_trans (f k).property (le_max_left _ _)⟩, ?_⟩
    intro x hx
    cases x with
    | none => exact h0
    | some p =>
      rcases p with ⟨k, m⟩
      change max (f k).val (g k).val ≤ m.val at hx
      exact ⟨hf (show (f k).val ≤ m.val from le_trans (le_max_left _ _) hx),
        hg (show (g k).val ≤ m.val from le_trans (le_max_right _ _) hx)⟩
  isOpen_sUnion := by
    intro 𝒮 h𝒮 h0
    rcases Set.mem_sUnion.mp h0 with ⟨U, hU𝒮, h0U⟩
    rcases h𝒮 U hU𝒮 h0U with ⟨f, hf⟩
    exact ⟨f, hf.trans (Set.subset_sUnion_of_mem hU𝒮)⟩

end Aux.L0077

/-- Sanity check: `Aux.L0077.IsClosedLayerMap` agrees definitionally with the
four conditions in `Proj.L0007.Stmt`. -/
example : L0007.Stmt ↔
    ∀ (X : Type) [TopologicalSpace X], IsM3 X →
      ∃ G : Set X → ℕ → Set X, Aux.L0077.IsClosedLayerMap G :=
  Iff.rfl

/-- Ledger `L-0077`:
(1) Closure-preserving closed-family construction using `G M n`.
(2) For a singleton `M = {p}`, a locally finite arbitrary-union construction
approximating all open neighborhoods of `p` forces a countable open neighborhood
base at `p`.
(3) The sequential fan `S_ω` is an `M₃` space with a non-first-countable point `0`,
and admits no construction of the type in (2) for `M = {0}`. -/
abbrev L0077.Stmt : Prop :=
  (∀ (X : Type) [TopologicalSpace X], IsM3 X →
    ∀ G : Set X → ℕ → Set X, Aux.L0077.IsClosedLayerMap G →
      ∀ M : Set X, IsClosed M →
        (∀ ℱ : ℕ → Set (Set X),
          (∀ n : ℕ, (∀ F ∈ ℱ n, IsClosed F) ∧ IsClosurePreserving (ℱ n)) →
          (∀ n : ℕ, ∀ F ∈ ℱ n, F ⊆ G M n) →
          let ℬ : Set (Set X) :=
            {B : Set X | ∃ Fseq : ℕ → Set X,
              (∀ n : ℕ, Fseq n ∈ ℱ n) ∧ B = M ∪ ⋃ n : ℕ, Fseq n}
          (∀ B ∈ ℬ, IsClosed B) ∧ IsClosurePreserving ℬ) ∧
        (∀ p : X, M = {p} →
          ∀ 𝒦 : ℕ → Set (Set X),
            (∀ n : ℕ, Aux.L0077.IsLocallyFiniteClosedFamily (𝒦 n)) →
            Aux.L0077.ApproximatesOpenNhds p (fun n => Aux.L0077.unionFamily (𝒦 n)) →
            Aux.L0077.HasCountableOpenNhdBase p)) ∧
  (IsM3 Aux.L0077.SeqFan ∧
    ¬ Aux.L0077.HasCountableOpenNhdBase Aux.L0077.SeqFan.zero ∧
    ∀ 𝒦 : ℕ → Set (Set Aux.L0077.SeqFan),
      (∀ n : ℕ, Aux.L0077.IsLocallyFiniteClosedFamily (𝒦 n)) →
      ¬ Aux.L0077.ApproximatesOpenNhds Aux.L0077.SeqFan.zero
          (fun n => Aux.L0077.unionFamily (𝒦 n)))

/-- Nonvacuity witness for the hypotheses of parts (1) and (2): the one-point
discrete space `Unit` with `G F n := F`, `M = {()} = Set.univ`, and
`ℱ n = 𝒦 n = {Set.univ}` satisfies all hypotheses of both (1) and (2). -/
example : ∃ (X : Type) (_ : TopologicalSpace X) (p : X),
    IsM3 X ∧
    ∃ G : Set X → ℕ → Set X, Aux.L0077.IsClosedLayerMap G ∧
      IsClosed ({p} : Set X) ∧
      (∃ ℱ : ℕ → Set (Set X),
        (∀ n : ℕ, (∀ F ∈ ℱ n, IsClosed F) ∧ IsClosurePreserving (ℱ n)) ∧
        (∀ n : ℕ, ∀ F ∈ ℱ n, F ⊆ G {p} n)) ∧
      (∃ 𝒦 : ℕ → Set (Set X),
        (∀ n : ℕ, Aux.L0077.IsLocallyFiniteClosedFamily (𝒦 n)) ∧
        Aux.L0077.ApproximatesOpenNhds p (fun n => Aux.L0077.unionFamily (𝒦 n))) := by
  let : TopologicalSpace Unit := ⊥
  have : DiscreteTopology Unit := ⟨rfl⟩
  have hcl : ∀ s : Set Unit, IsClosed s := fun s => isClosed_discrete s
  have hsing : ({()} : Set Unit) = Set.univ := by
    ext x
    simp [Subsingleton.elim x ()]
  have hcp : IsClosurePreserving ({Set.univ} : Set (Set Unit)) := by
    intro 𝒜' h𝒜'
    by_cases h : Set.univ ∈ 𝒜'
    · have hEq : 𝒜' = {Set.univ} := by
        ext A
        exact ⟨fun hA => h𝒜' hA, fun hA => hA.symm ▸ h⟩
      subst hEq
      simp
    · have hEq : 𝒜' = ∅ := by
        ext A
        exact ⟨fun hA => (h (Set.mem_singleton_iff.mp (h𝒜' hA) ▸ hA)).elim, False.elim⟩
      subst hEq
      simp
  refine ⟨Unit, inferInstance, (), ?_, fun F _ => F, ⟨?_, ?_, ?_, ?_⟩, hcl _, ?_, ?_⟩
  · exact ⟨⟨fun _ => hcl _⟩, fun U _ => U,
      fun U _ => ⟨fun _ => isOpen_discrete U, (Set.iUnion_const U).symm,
        by dsimp only; rw [(hcl U).closure_eq, Set.iUnion_const]⟩,
      fun _ _ _ _ h _ => h⟩
  · exact fun F _ _ => ⟨isOpen_discrete F, subset_rfl, subset_rfl⟩
  · exact fun _ _ _ _ h _ => h
  · exact fun F _ => ⟨(Set.iInter_const F).symm,
      by dsimp only; rw [(hcl F).closure_eq, Set.iInter_const]⟩
  · intro F _ x hx
    exact ⟨0, by rwa [(hcl _).closure_eq, Set.biUnion_of_singleton]⟩
  · refine ⟨fun _ => {Set.univ}, ?_, ?_⟩
    · intro _
      exact ⟨fun F hF => (Set.mem_singleton_iff.mp hF) ▸ isClosed_univ, hcp⟩
    · intro _ F hF
      rw [Set.mem_singleton_iff.mp hF, hsing]
  · refine ⟨fun _ => {Set.univ}, ?_, ?_⟩
    · intro _
      refine ⟨fun K hK => (Set.mem_singleton_iff.mp hK) ▸ isClosed_univ, ?_⟩
      intro z
      refine ⟨Set.univ, isOpen_univ, trivial, ?_⟩
      exact (Set.finite_singleton Set.univ).subset fun K hK => hK.1
    · intro O _ hO
      have hOuniv : O = Set.univ := by
        ext x
        simp only [Set.mem_univ, iff_true]
        exact Subsingleton.elim () x ▸ hO
      refine ⟨fun _ => Set.univ, fun _ => ⟨{Set.univ}, subset_rfl, by simp⟩, ?_, ?_⟩
      · simp [interior_univ]
      · simp [hOuniv]

end Proj
