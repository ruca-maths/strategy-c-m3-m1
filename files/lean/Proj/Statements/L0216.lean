import Proj.Defs

/-!
# Statement of Lemma `L-0216` (Points of `Z₀(X)` Lie in `C_CP(X)` and `A_H(X)`)

This file defines the auxiliary sets `Z₀`, `C_CP`, `A_H`, `E_notCP`, and `K_H`
in `Proj.Aux.L0216` and states `Proj.L0216.Stmt`, corresponding to ledger lemma
`L-0216`:
1. In every `M₁` topological space `(X, τ)` (`X : Type`, `X = ∅` allowed),
   `Z₀ X ⊆ C_CP X ⊆ A_H X` (and hence `Z₀ X ∩ E_notCP X = ∅` and
   `Z₀ X ∩ K_H X = ∅`).
2. In particular, every zero-dimensional `M₁` space (`Z₀ X = Set.univ`) satisfies
   `C_CP X = Set.univ ∧ A_H X = Set.univ`.
3. Every countable `M₃` space (`∃ f : X → ℕ, Function.Injective f`) satisfies
   `C_CP X = Set.univ ∧ A_H X = Set.univ`.
-/

namespace Proj

namespace Aux.L0216

/-- The set `Z₀(X)` of points of `X` having a neighborhood base of clopen sets:
`∀ O, IsOpen O → x ∈ O → ∃ H, IsOpen H ∧ IsOpen Hᶜ ∧ x ∈ H ∧ H ⊆ O`. -/
def Z₀ (X : Type*) [TopologicalSpace X] : Set X :=
  {x : X | ∀ O : Set X, IsOpen O → x ∈ O →
    ∃ H : Set X, IsOpen H ∧ IsOpen Hᶜ ∧ x ∈ H ∧ H ⊆ O}

/-- The set `C_CP(X)` of points `a ∈ X` admitting a single closure-preserving
family `𝒰` of open neighborhoods of `a` such that every open neighborhood `O`
of `a` contains some `U ∈ 𝒰`. -/
def C_CP (X : Type*) [TopologicalSpace X] : Set X :=
  {a : X | ∃ 𝒰 : Set (Set X),
    (∀ U ∈ 𝒰, IsOpen U) ∧
    IsClosurePreserving 𝒰 ∧
    (∀ U ∈ 𝒰, a ∈ U) ∧
    (∀ O : Set X, IsOpen O → a ∈ O → ∃ U ∈ 𝒰, U ⊆ O)}

/-- The set `A_H(X)` of points `a ∈ X` admitting a single closure-preserving
family `𝒲` of open sets whose closures contain `a` such that every open
neighborhood `O` of `a` contains some `W ∈ 𝒲`. -/
def A_H (X : Type*) [TopologicalSpace X] : Set X :=
  {a : X | ∃ 𝒲 : Set (Set X),
    (∀ W ∈ 𝒲, IsOpen W) ∧
    IsClosurePreserving 𝒲 ∧
    (∀ W ∈ 𝒲, a ∈ closure W) ∧
    (∀ O : Set X, IsOpen O → a ∈ O → ∃ W ∈ 𝒲, W ⊆ O)}

/-- The complement `E_¬CP(X) := X \ C_CP(X)`. -/
def E_notCP (X : Type*) [TopologicalSpace X] : Set X :=
  (C_CP X)ᶜ

/-- The complement `K_H(X) := X \ A_H(X)`. -/
def K_H (X : Type*) [TopologicalSpace X] : Set X :=
  (A_H X)ᶜ

end Aux.L0216

/-- Ledger `L-0216`:
1. Every `M₁` space `X : Type` (`X = ∅` allowed) satisfies
   `Z₀ X ⊆ C_CP X ⊆ A_H X` and therefore
   `Z₀ X ∩ E_notCP X = ∅ ∧ Z₀ X ∩ K_H X = ∅`.
2. Every zero-dimensional `M₁` space (`Z₀ X = Set.univ`) satisfies
   `C_CP X = Set.univ ∧ A_H X = Set.univ`.
3. Every countable `M₃` space (`∃ f : X → ℕ, Function.Injective f`) satisfies
   `C_CP X = Set.univ ∧ A_H X = Set.univ`. -/
abbrev L0216.Stmt : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    (IsM1 X →
      Aux.L0216.Z₀ X ⊆ Aux.L0216.C_CP X ∧
      Aux.L0216.C_CP X ⊆ Aux.L0216.A_H X ∧
      Aux.L0216.Z₀ X ∩ Aux.L0216.E_notCP X = ∅ ∧
      Aux.L0216.Z₀ X ∩ Aux.L0216.K_H X = ∅) ∧
    (IsM1 X →
      Aux.L0216.Z₀ X = Set.univ →
      Aux.L0216.C_CP X = Set.univ ∧ Aux.L0216.A_H X = Set.univ) ∧
    (IsM3 X →
      (∃ f : X → ℕ, Function.Injective f) →
      Aux.L0216.C_CP X = Set.univ ∧ Aux.L0216.A_H X = Set.univ)

/-- Nonvacuity witness (degenerate case): the empty space `Empty` satisfies
`IsM1 X`, `Z₀ X = Set.univ`, `IsM3 X`, and countability. -/
example : ∃ (X : Type) (_ : TopologicalSpace X),
    IsM1 X ∧ Aux.L0216.Z₀ X = Set.univ ∧
    IsM3 X ∧ (∃ f : X → ℕ, Function.Injective f) := by
  refine ⟨Empty, inferInstance, ?_, ?_, ?_, ⟨Empty.elim, fun x => x.elim⟩⟩
  · refine ⟨inferInstance, inferInstance, ∅, ⟨fun _ h => h.elim, fun x => x.elim⟩,
      fun _ => ∅, by simp, fun _ 𝒜' h𝒜' => ?_⟩
    have h : 𝒜' = ∅ := Set.subset_empty_iff.mp h𝒜'
    subst h
    simp
  · exact Set.eq_univ_of_forall fun x => x.elim
  · refine ⟨inferInstance, fun _ _ => ∅, ?_, fun _ _ _ _ _ _ => Set.Subset.rfl⟩
    intro U _
    have hU : U = ∅ := Set.eq_empty_of_forall_notMem fun x => x.elim
    subst hU
    exact ⟨fun _ => isOpen_empty, by simp, by simp⟩

/-- Nonvacuity witness (nonempty case): the one-point discrete space `Unit`
satisfies `IsM1 X`, `Z₀ X = Set.univ`, `IsM3 X`, and countability. -/
example : ∃ (X : Type) (_ : TopologicalSpace X),
    IsM1 X ∧ Aux.L0216.Z₀ X = Set.univ ∧
    IsM3 X ∧ (∃ f : X → ℕ, Function.Injective f) := by
  let : TopologicalSpace Unit := ⊥
  have hcl : ∀ s : Set Unit, IsClosed s := fun s => isClosed_discrete s
  have hopen : ∀ s : Set Unit, IsOpen s := fun s => isOpen_discrete s
  refine ⟨Unit, inferInstance, ?_, ?_, ?_,
    ⟨fun _ => 0, fun a b _ => Subsingleton.elim a b⟩⟩
  · refine ⟨⟨fun _ => hcl _⟩, inferInstance, {Set.univ}, ?_, ?_⟩
    · refine ⟨fun B _ => hopen B, fun x U _ hxU => ?_⟩
      refine ⟨Set.univ, Set.mem_singleton _, Set.mem_univ x, ?_⟩
      intro y _
      have hy : y = x := Subsingleton.elim y x
      exact hy ▸ hxU
    · refine ⟨fun _ => {Set.univ}, (Set.iUnion_const _).symm, fun _ 𝒜' h𝒜' => ?_⟩
      have hfin : 𝒜'.Finite := (Set.finite_singleton Set.univ).subset h𝒜'
      rw [hfin.closure_sUnion]
  · refine Set.eq_univ_of_forall fun x O hO hxO => ?_
    exact ⟨O, hO, (hcl O).isOpen_compl, hxO, Set.Subset.rfl⟩
  · refine ⟨⟨fun _ => hcl _⟩, fun U _ => U, ?_, fun _ _ _ _ h _ => h⟩
    intro U hU
    exact ⟨fun _ => hU, (Set.iUnion_const U).symm,
      by dsimp only; rw [(hcl U).closure_eq, Set.iUnion_const]⟩

end Proj
