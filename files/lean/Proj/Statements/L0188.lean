import Proj.Defs

/-!
# Statement of Lemma `L-0188` (Locality of `A_H`, `K_H`, `C_CP`, `E_¬CP`)

This file defines the auxiliary sets in `Proj.Aux.L0188` and states `Proj.L0188.Stmt`,
corresponding to ledger lemma `L-0188`:
Let `X` be a `T₃` space (`T₁` and regular, `SPEC.md` §2.1; `X = ∅` allowed).
For every subset `Y : Set X` with the subspace topology on `↥Y` and every
`p ∈ interior Y`:
1. `p ∈ A_H(X) ↔ p ∈ A_H(Y)`, and `p ∈ K_H(X) ↔ p ∈ K_H(Y)`;
2. `p ∈ C_CP(X) ↔ p ∈ C_CP(Y)`, and `p ∈ E_¬CP(X) ↔ p ∈ E_¬CP(Y)`.
3. For every open `U : Set X`, each of the four sets formed in `↥U` (embedded into `X`
   via `Subtype.val`) equals the corresponding set of `X` intersected with `U`.

Ledger dependency (to be used in the proof file): `Proj.L0004`.
-/

namespace Proj

namespace Aux.L0188

/-- `A_H(Z)`: the points `a : Z` for which there is a single closure-preserving family `𝒲`
of open sets such that `a ∈ closure W` for every `W ∈ 𝒲`, and every open `O` containing
`a` includes some `W ∈ 𝒲`. (`a ∈ W` is not required.) -/
def AH (Z : Type*) [TopologicalSpace Z] : Set Z :=
  {a | ∃ 𝒲 : Set (Set Z), (∀ W ∈ 𝒲, IsOpen W) ∧ IsClosurePreserving 𝒲 ∧
    (∀ W ∈ 𝒲, a ∈ closure W) ∧
    ∀ O : Set Z, IsOpen O → a ∈ O → ∃ W ∈ 𝒲, W ⊆ O}

/-- `K_H(Z) := Z \ A_H(Z)`. -/
def KH (Z : Type*) [TopologicalSpace Z] : Set Z := (AH Z)ᶜ

/-- `C_CP(Z)`: the points `a : Z` having a single closure-preserving open neighborhood
base, i.e. a closure-preserving family `𝒲` of open sets such that `a ∈ W` for every
`W ∈ 𝒲`, and every open `O` containing `a` includes some `W ∈ 𝒲`. -/
def CCP (Z : Type*) [TopologicalSpace Z] : Set Z :=
  {a | ∃ 𝒲 : Set (Set Z), (∀ W ∈ 𝒲, IsOpen W) ∧ IsClosurePreserving 𝒲 ∧
    (∀ W ∈ 𝒲, a ∈ W) ∧
    ∀ O : Set Z, IsOpen O → a ∈ O → ∃ W ∈ 𝒲, W ⊆ O}

/-- `E_¬CP(Z) := Z \ C_CP(Z)`. -/
def ENotCP (Z : Type*) [TopologicalSpace Z] : Set Z := (CCP Z)ᶜ

end Aux.L0188

open Aux.L0188 in
/-- Ledger `L-0188`: for every `T₃` space `X : Type` (`X = ∅` allowed),
(1)(2) membership of a point `p ∈ interior Y` in `A_H`, `K_H`, `C_CP`, `E_¬CP` is the same
in `X` and in the subspace `↥Y`, for an arbitrary subset `Y`;
(3) for every open `U`, the four sets of the subspace `↥U` are the traces on `U` of the
four sets of `X`. -/
abbrev L0188.Stmt : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T1Space X → RegularSpace X →
    (∀ (Y : Set X) (p : X) (hp : p ∈ interior Y),
      ((p ∈ AH X ↔ (⟨p, interior_subset hp⟩ : ↥Y) ∈ AH ↥Y) ∧
        (p ∈ KH X ↔ (⟨p, interior_subset hp⟩ : ↥Y) ∈ KH ↥Y)) ∧
      ((p ∈ CCP X ↔ (⟨p, interior_subset hp⟩ : ↥Y) ∈ CCP ↥Y) ∧
        (p ∈ ENotCP X ↔ (⟨p, interior_subset hp⟩ : ↥Y) ∈ ENotCP ↥Y))) ∧
    (∀ U : Set X, IsOpen U →
      Subtype.val '' AH ↥U = AH X ∩ U ∧
      Subtype.val '' KH ↥U = KH X ∩ U ∧
      Subtype.val '' CCP ↥U = CCP X ∩ U ∧
      Subtype.val '' ENotCP ↥U = ENotCP X ∩ U)

/-- Nonvacuity witness: the discrete space `Bool` is `T₁` and regular, the proper subset
`{true}` is open with `true` in its interior, and `true` lies in both `A_H` and `C_CP`. -/
example : T1Space Bool ∧ RegularSpace Bool ∧ IsOpen ({true} : Set Bool) ∧
    true ∈ interior ({true} : Set Bool) ∧
    true ∈ Aux.L0188.AH Bool ∧ true ∈ Aux.L0188.CCP Bool := by
  have hcp : IsClosurePreserving ({{true}} : Set (Set Bool)) := fun 𝒜' h => by
    rcases Set.subset_singleton_iff_eq.mp h with rfl | rfl <;> simp
  refine ⟨inferInstance, inferInstance, isOpen_discrete _,
    subset_interior_iff_isOpen.mpr (isOpen_discrete _) rfl,
    ⟨{{true}}, fun _ _ => isOpen_discrete _, hcp, ?_, ?_⟩,
    ⟨{{true}}, fun _ _ => isOpen_discrete _, hcp, ?_, ?_⟩⟩
  · rintro _ rfl; exact subset_closure rfl
  · exact fun O _ h => ⟨{true}, rfl, Set.singleton_subset_iff.mpr h⟩
  · rintro _ rfl; rfl
  · exact fun O _ h => ⟨{true}, rfl, Set.singleton_subset_iff.mpr h⟩

/-- The empty space satisfies the `T₃` hypotheses (`X = ∅` is allowed). -/
example : T1Space Empty ∧ RegularSpace Empty := ⟨inferInstance, inferInstance⟩

end Proj
