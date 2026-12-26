import Proj.Defs

/-!
# Statement of Lemma `L-0033` (`M₁` Criterion via Outer Bases of Closed Networks)

This file states `Proj.L0033.Stmt`, corresponding to ledger lemma `L-0033`.

For a subset `S : Set X` of a topological space `(X, τ)`:
- a *closure-preserving (CP) outer base* of `S` (`Proj.Aux.L0033.IsCPOuterBase S 𝒪`)
  is a closure-preserving family `𝒪` of open sets such that `S ⊆ O` for every
  `O ∈ 𝒪` and every open set `W` containing `S` contains some `O ∈ 𝒪` with
  `S ⊆ O ⊆ W`;
- a *σ-closure-preserving (σ-CP) outer base* of `S`
  (`Proj.Aux.L0033.IsSigmaCPOuterBase S 𝒪`) is a σ-closure-preserving family `𝒪`
  of open sets (equivalently, `𝒪 = ⋃ m : ℕ, 𝒪seq m` with each `𝒪seq m` a CP
  open family) satisfying the same two outer-base conditions.

A family `𝒩 : Set (Set X)` is a *locally finite closed family*
(`Proj.Aux.L0033.IsLocallyFiniteClosedFamily 𝒩`) if every `D ∈ 𝒩` is closed and
every point `z : X` has an open neighborhood `Q` meeting only finitely many
members of `𝒩` (matching the convention of `Proj.L0025.Stmt` and
`Proj.L0026.Stmt`).

The lemma states (with `X : Type`, per G0 decision; `X = ∅` allowed):
1. If a `T₃` space (`T1Space X ∧ RegularSpace X`) admits a countable closed
   network `F : ℕ → Set X` such that every `F n` admits a CP outer base, then
   `IsM1 X`.
2. If an `M₃` space (`IsM3 X`) admits a σ-locally finite (in particular,
   σ-discrete) closed network `𝒩 = ⋃ n : ℕ, 𝒩seq n` such that every `D ∈ 𝒩`
   admits a σ-CP outer base, then `IsM1 X`.
-/

namespace Proj

namespace Aux.L0033

/-- A family `𝒪 : Set (Set X)` is a closure-preserving (CP) outer base of `S : Set X`
if `𝒪` is a closure-preserving family of open sets such that `S ⊆ O` for all `O ∈ 𝒪`
and for every open `W` with `S ⊆ W`, there exists `O ∈ 𝒪` with `S ⊆ O ⊆ W`. -/
def IsCPOuterBase {X : Type*} [TopologicalSpace X] (S : Set X) (𝒪 : Set (Set X)) : Prop :=
  (∀ O ∈ 𝒪, IsOpen O) ∧
  IsClosurePreserving 𝒪 ∧
  (∀ O ∈ 𝒪, S ⊆ O) ∧
  (∀ W : Set X, IsOpen W → S ⊆ W → ∃ O ∈ 𝒪, S ⊆ O ∧ O ⊆ W)

/-- A family `𝒪 : Set (Set X)` is a σ-closure-preserving (σ-CP) outer base of `S : Set X`
if `𝒪` is a σ-closure-preserving family of open sets (equivalently,
`𝒪 = ⋃ m : ℕ, 𝒪seq m` where each `𝒪seq m` is a CP open family) such that `S ⊆ O`
for all `O ∈ 𝒪` and for every open `W` with `S ⊆ W`, there exists `O ∈ 𝒪` with
`S ⊆ O ⊆ W`. -/
def IsSigmaCPOuterBase {X : Type*} [TopologicalSpace X] (S : Set X) (𝒪 : Set (Set X)) : Prop :=
  (∀ O ∈ 𝒪, IsOpen O) ∧
  IsSigmaClosurePreserving 𝒪 ∧
  (∀ O ∈ 𝒪, S ⊆ O) ∧
  (∀ W : Set X, IsOpen W → S ⊆ W → ∃ O ∈ 𝒪, S ⊆ O ∧ O ⊆ W)

/-- A family `𝒩 : Set (Set X)` is a locally finite closed family if every member
is closed and every point `z : X` has an open neighborhood `Q` intersecting only
finitely many members of `𝒩`. -/
def IsLocallyFiniteClosedFamily {X : Type*} [TopologicalSpace X] (𝒩 : Set (Set X)) : Prop :=
  (∀ D ∈ 𝒩, IsClosed D) ∧
  ∀ z : X, ∃ Q : Set X, IsOpen Q ∧ z ∈ Q ∧ {D ∈ 𝒩 | (Q ∩ D).Nonempty}.Finite

end Aux.L0033

/-- Ledger `L-0033`:
(1) A `T₃` space `X : Type` with a countable closed network whose members each admit
a CP outer base is `M₁`.
(2) An `M₃` space `X : Type` with a σ-locally finite closed network whose members each
admit a σ-CP outer base is `M₁`. -/
abbrev L0033.Stmt : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    ((T1Space X ∧ RegularSpace X) →
      ∀ F : ℕ → Set X,
        (∀ n : ℕ, IsClosed (F n)) →
        (∀ x : X, ∀ U : Set X, IsOpen U → x ∈ U → ∃ n : ℕ, x ∈ F n ∧ F n ⊆ U) →
        (∀ n : ℕ, ∃ 𝒪 : Set (Set X), Aux.L0033.IsCPOuterBase (F n) 𝒪) →
        IsM1 X) ∧
    (IsM3 X →
      ∀ 𝒩seq : ℕ → Set (Set X),
        (∀ n : ℕ, Aux.L0033.IsLocallyFiniteClosedFamily (𝒩seq n)) →
        (∀ x : X, ∀ U : Set X, IsOpen U → x ∈ U →
          ∃ n : ℕ, ∃ D ∈ 𝒩seq n, x ∈ D ∧ D ⊆ U) →
        (∀ D ∈ (⋃ n : ℕ, 𝒩seq n), ∃ 𝒪 : Set (Set X), Aux.L0033.IsSigmaCPOuterBase D 𝒪) →
        IsM1 X)

/-- Nonvacuity witness for both parts (1) and (2): the one-point discrete space `Unit`
satisfies both the `T₃` + countable closed network with CP outer bases hypotheses and
the `M₃` + σ-locally finite closed network with σ-CP outer bases hypotheses. -/
example : ∃ (X : Type) (_ : TopologicalSpace X) (_ : Nonempty X),
    (T1Space X ∧ RegularSpace X ∧
      ∃ F : ℕ → Set X,
        (∀ n : ℕ, IsClosed (F n)) ∧
        (∀ x : X, ∀ U : Set X, IsOpen U → x ∈ U → ∃ n : ℕ, x ∈ F n ∧ F n ⊆ U) ∧
        (∀ n : ℕ, ∃ 𝒪 : Set (Set X), Aux.L0033.IsCPOuterBase (F n) 𝒪)) ∧
    (IsM3 X ∧
      ∃ 𝒩seq : ℕ → Set (Set X),
        (∀ n : ℕ, Aux.L0033.IsLocallyFiniteClosedFamily (𝒩seq n)) ∧
        (∀ x : X, ∀ U : Set X, IsOpen U → x ∈ U →
          ∃ n : ℕ, ∃ D ∈ 𝒩seq n, x ∈ D ∧ D ⊆ U) ∧
        (∀ D ∈ (⋃ n : ℕ, 𝒩seq n), ∃ 𝒪 : Set (Set X), Aux.L0033.IsSigmaCPOuterBase D 𝒪)) := by
  let : TopologicalSpace Unit := ⊥
  have : DiscreteTopology Unit := ⟨rfl⟩
  have hcp : IsClosurePreserving ({Set.univ} : Set (Set Unit)) := by
    intro 𝒜' h𝒜'
    by_cases h : Set.univ ∈ 𝒜'
    · have h𝒜eq : 𝒜' = {Set.univ} := by
        ext A
        constructor
        · intro hA; exact h𝒜' hA
        · intro hA; exact hA.symm ▸ h
      subst h𝒜eq
      simp
    · have h𝒜eq : 𝒜' = ∅ := by
        ext A
        simp only [Set.mem_empty_iff_false, iff_false]
        intro hA
        have hAu : A = Set.univ := h𝒜' hA
        exact h (hAu ▸ hA)
      subst h𝒜eq
      simp
  have houter : Aux.L0033.IsCPOuterBase (Set.univ : Set Unit) {Set.univ} := by
    refine ⟨?_, hcp, ?_, ?_⟩
    · intro O hO
      rw [Set.mem_singleton_iff.mp hO]
      exact isOpen_univ
    · intro O hO
      rw [Set.mem_singleton_iff.mp hO]
    · intro W _ hW
      exact ⟨Set.univ, Set.mem_singleton _, Set.Subset.rfl, hW⟩
  have hsouter : Aux.L0033.IsSigmaCPOuterBase (Set.univ : Set Unit) {Set.univ} := by
    refine ⟨houter.1, ?_, houter.2.2.1, houter.2.2.2⟩
    exact ⟨fun _ => {Set.univ}, by simp, fun _ => hcp⟩
  have huniv_of_mem : ∀ (x : Unit) (U : Set Unit), x ∈ U → Set.univ ⊆ U := by
    intro x U hx y _
    have : y = x := Subsingleton.elim y x
    exact this ▸ hx
  have hM3 : IsM3 Unit :=
    ⟨inferInstance, fun U _ => U,
      fun U _ => ⟨fun _ => isOpen_discrete U,
        (Set.iUnion_const U).symm,
        by simp only [(isClosed_discrete U).closure_eq, Set.iUnion_const]⟩,
      fun _ _ _ _ hUV _ => hUV⟩
  refine ⟨Unit, inferInstance, inferInstance, ?_, ?_⟩
  · refine ⟨inferInstance, inferInstance, fun _ => Set.univ,
      fun _ => isClosed_univ,
      fun x U _ hx => ⟨0, trivial, huniv_of_mem x U hx⟩,
      fun _ => ⟨{Set.univ}, houter⟩⟩
  · refine ⟨hM3, fun _ => {Set.univ}, ?_, ?_, ?_⟩
    · intro _
      refine ⟨fun D hD => (Set.mem_singleton_iff.mp hD) ▸ isClosed_univ, ?_⟩
      intro z
      refine ⟨Set.univ, isOpen_univ, trivial, ?_⟩
      exact (Set.finite_singleton Set.univ).subset fun D hD => hD.1
    · intro x U _ hx
      exact ⟨0, Set.univ, Set.mem_singleton _, trivial, huniv_of_mem x U hx⟩
    · intro D hD
      have hDu : D = Set.univ := by
        obtain ⟨_, ⟨_, rfl⟩, hD'⟩ := hD
        exact Set.mem_singleton_iff.mp hD'
      exact ⟨{Set.univ}, hDu ▸ hsouter⟩

end Proj
