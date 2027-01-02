import Proj.Statements.L0188

/-!
# Statement of Lemma `L-0254` (`D`-Trace CP Restoration Theorem)

This file states `Proj.L0254.Stmt`, corresponding to ledger lemma `L-0254`,
reusing `Proj.IsM3`, `Proj.IsClosurePreserving`, and
`Proj.Aux.L0188.{AH, CCP, ENotCP}` (with `Proj.Aux.L0188.KH = (AH X)ᶜ` as in `L-0184`).

Let `(X, τ)` (with `X : Type`, per G0 decision; `X = ∅` allowed) be an `M₃` space
(`Proj.IsM3`). For any subset `D ⊆ A_H(X)` (`D = ∅` allowed) and any `p ∈ X`:

1. (`D`-trace CP restoration theorem) If `𝒯` is a single closure-preserving family
   of closed sets such that
   - (i) `∀ T ∈ 𝒯, T = closure (T ∩ D)`,
   - (ii) `∀ T ∈ 𝒯, p ∈ T`, and
   - (iii) `∀ O, IsOpen O → p ∈ O → ∃ T ∈ 𝒯, T ⊆ O`,
   then `p ∈ AH X`. Moreover, if additionally
   - (ii') `∀ T ∈ 𝒯, p ∈ interior T`,
   then `p ∈ CCP X`.

2. (Complete characterization under dense `D ⊆ A_H(X)`) If in addition
   `closure D = Set.univ`, then for every `p ∈ X`:
   - (2a) `p ∈ AH X` iff there exists a family `𝒜 : Set (Set X)` satisfying
     (a1) `∀ A ∈ 𝒜, p ∈ closure (A ∩ D)`,
     (a2) `∀ O, IsOpen O → p ∈ O → ∃ A ∈ 𝒜, A ⊆ O`, and
     (a3) `{closure (A ∩ D) | A ∈ 𝒜}` is a single closure-preserving closed family;
   - (2b) `p ∈ CCP X` iff there exists a family `𝒜 : Set (Set X)` satisfying
     (a1') `∀ A ∈ 𝒜, p ∈ interior (closure (A ∩ D))`, (a2), and (a3);
   - (2c) if `p ∈ ENotCP X`, then for every closed neighborhood base `ℬ` of `p`
     (not assumed closure-preserving), `{closure (B ∩ D) | B ∈ ℬ}` is not
     closure-preserving; in particular, `p` has no regular closed single
     closure-preserving closed neighborhood base (where regular closed means
     `B = closure (interior B)`).

3. (Recovery of `L-0183`) For every closed `K : Set X` and `p : X`, if
   `K \ {p} ⊆ AH X` and `p ∈ closure (K \ {p})`, then `p ∈ AH X`, and if
   moreover `p ∈ interior K`, then `p ∈ CCP X`.

Ledger dependencies (to be used in the proof file):
`Proj.L0002`, `Proj.L0007`, `Proj.L0024`, `Proj.L0035`, `Proj.L0050`,
`Proj.L0182`, `Proj.L0184`.
-/

namespace Proj

open Aux.L0188 in
/-- Ledger `L-0254`: `D`-trace closure-preserving restoration theorem, complete
characterization of `A_H`, `C_CP`, and `E_¬CP` under a dense `D ⊆ A_H(X)`, and
recovery of `L-0183`, in any `M₃` space `X : Type` (`X = ∅` and `D = ∅` allowed). -/
abbrev L0254.Stmt : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsM3 X →
    (∀ (D : Set X), D ⊆ AH X → ∀ (p : X) (𝒯 : Set (Set X)),
      (∀ T ∈ 𝒯, IsClosed T) →
      IsClosurePreserving 𝒯 →
      (∀ T ∈ 𝒯, T = closure (T ∩ D)) →
      (∀ T ∈ 𝒯, p ∈ T) →
      (∀ O : Set X, IsOpen O → p ∈ O → ∃ T ∈ 𝒯, T ⊆ O) →
      p ∈ AH X ∧ ((∀ T ∈ 𝒯, p ∈ interior T) → p ∈ CCP X)) ∧
    (∀ (D : Set X), D ⊆ AH X → closure D = Set.univ → ∀ p : X,
      (p ∈ AH X ↔
        ∃ 𝒜 : Set (Set X),
          (∀ A ∈ 𝒜, p ∈ closure (A ∩ D)) ∧
          (∀ O : Set X, IsOpen O → p ∈ O → ∃ A ∈ 𝒜, A ⊆ O) ∧
          (∀ T ∈ (fun A => closure (A ∩ D)) '' 𝒜, IsClosed T) ∧
          IsClosurePreserving ((fun A => closure (A ∩ D)) '' 𝒜)) ∧
      (p ∈ CCP X ↔
        ∃ 𝒜 : Set (Set X),
          (∀ A ∈ 𝒜, p ∈ interior (closure (A ∩ D))) ∧
          (∀ O : Set X, IsOpen O → p ∈ O → ∃ A ∈ 𝒜, A ⊆ O) ∧
          (∀ T ∈ (fun A => closure (A ∩ D)) '' 𝒜, IsClosed T) ∧
          IsClosurePreserving ((fun A => closure (A ∩ D)) '' 𝒜)) ∧
      (p ∈ ENotCP X →
        (∀ ℬ : Set (Set X),
          (∀ B ∈ ℬ, IsClosed B) →
          (∀ B ∈ ℬ, p ∈ interior B) →
          (∀ O : Set X, IsOpen O → p ∈ O → ∃ B ∈ ℬ, B ⊆ O) →
          ¬ IsClosurePreserving ((fun B => closure (B ∩ D)) '' ℬ)) ∧
        (¬ ∃ ℬ : Set (Set X),
          (∀ B ∈ ℬ, IsClosed B) ∧
          (∀ B ∈ ℬ, B = closure (interior B)) ∧
          IsClosurePreserving ℬ ∧
          (∀ B ∈ ℬ, p ∈ interior B) ∧
          (∀ O : Set X, IsOpen O → p ∈ O → ∃ B ∈ ℬ, B ⊆ O)))) ∧
    (∀ (K : Set X) (p : X),
      IsClosed K →
      K \ {p} ⊆ AH X →
      p ∈ closure (K \ {p}) →
      p ∈ AH X ∧ (p ∈ interior K → p ∈ CCP X))

/-- Nonvacuity witness: the discrete space `Bool` is a nonempty `M₃` space, and
`D = Set.univ`, `p = true`, `𝒯 = {{true}}` satisfy all hypotheses of (1)
(including (ii')) as well as the density hypothesis `closure D = Set.univ` of (2). -/
example : ∃ (X : Type) (_ : TopologicalSpace X) (D : Set X) (p : X) (𝒯 : Set (Set X)),
    IsM3 X ∧ D ⊆ Aux.L0188.AH X ∧ closure D = Set.univ ∧
    (∀ T ∈ 𝒯, IsClosed T) ∧
    IsClosurePreserving 𝒯 ∧
    (∀ T ∈ 𝒯, T = closure (T ∩ D)) ∧
    (∀ T ∈ 𝒯, p ∈ T) ∧
    (∀ T ∈ 𝒯, p ∈ interior T) ∧
    (∀ O : Set X, IsOpen O → p ∈ O → ∃ T ∈ 𝒯, T ⊆ O) := by
  have hM3 : IsM3 Bool :=
    ⟨inferInstance, fun U _ => U,
      fun U _ => ⟨fun _ => isOpen_discrete U,
        (Set.iUnion_const U).symm,
        by simp [Set.iUnion_const]⟩,
      fun _ _ _ _ hUV _ => hUV⟩
  have hD_sub : (Set.univ : Set Bool) ⊆ Aux.L0188.AH Bool := by
    intro a _
    have hcp : IsClosurePreserving ({{a}} : Set (Set Bool)) := fun 𝒜' h => by
      rcases Set.subset_singleton_iff_eq.mp h with rfl | rfl <;> simp
    exact ⟨{{a}}, fun _ _ => isOpen_discrete _, hcp,
      fun _ h => by subst h; exact subset_closure rfl,
      fun O _ hO => ⟨{a}, rfl, Set.singleton_subset_iff.mpr hO⟩⟩
  have hcpT : IsClosurePreserving ({{true}} : Set (Set Bool)) := fun 𝒜' h => by
    rcases Set.subset_singleton_iff_eq.mp h with rfl | rfl <;> simp
  refine ⟨Bool, inferInstance, Set.univ, true, {{true}}, hM3, hD_sub, by simp,
    fun _ _ => isClosed_discrete _, hcpT, ?_, ?_, ?_, ?_⟩
  · rintro _ rfl; simp
  · rintro _ rfl; rfl
  · rintro _ rfl; exact subset_interior_iff_isOpen.mpr (isOpen_discrete _) rfl
  · exact fun O _ hO => ⟨{true}, rfl, Set.singleton_subset_iff.mpr hO⟩

/-- Edge-case witness: `X = Empty` and `D = ∅` satisfy `IsM3 X`, `D ⊆ AH X`, and
`closure D = Set.univ`. -/
example : IsM3 Empty ∧ (∅ : Set Empty) ⊆ Aux.L0188.AH Empty ∧
    closure (∅ : Set Empty) = Set.univ := by
  refine ⟨⟨inferInstance, fun _ _ => ∅,
    fun U _ => by
      have hU : U = ∅ := Set.eq_empty_of_forall_notMem fun x => x.elim
      subst hU
      exact ⟨fun _ => isOpen_empty, by simp, by simp⟩,
    fun _ _ _ _ _ _ => Set.Subset.rfl⟩,
    Set.empty_subset _,
    Set.eq_univ_of_forall fun x => x.elim⟩

end Proj
