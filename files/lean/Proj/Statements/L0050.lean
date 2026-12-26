import Proj.Statements.L0023

/-!
# Statement of Lemma `L-0050` (σ-Discrete Closed Cover Adapted to a CP Closed Family)

This file states `Proj.L0050.Stmt`, corresponding to ledger lemma `L-0050`.

Let `(X, τ)` be an M₃ topological space (`X : Type`, per G0 decision; `X = ∅` allowed)
and `ℬ : Set (Set X)` a closure-preserving family of closed sets (`ℬ = ∅` allowed;
together with `∀ B ∈ ℬ, IsClosed B`, `IsClosurePreserving ℬ` gives
`closure (⋃₀ ℬ') = ⋃ B ∈ ℬ', closure B = ⋃₀ ℬ'` for every `ℬ' ⊆ ℬ`).
Then there exist a closed family `ℱstar : Set (Set X)` and a map `V : Set X → Set X`
(representing `V : ℱ* → τ`; values of `V` outside `ℱstar` are never constrained or used,
which is semantically equivalent to a function on the subtype `↥ℱstar`) such that:

1. `ℱstar` is a σ-discrete closed cover of `X`: there exists `ℱseq : ℕ → Set (Set X)`
   with `ℱstar = ⋃ k : ℕ, ℱseq k`, each `ℱseq k` is a discrete closed family
   (`Proj.Aux.L0023.IsDiscreteClosedFamily (ℱseq k)`), and `⋃₀ ℱstar = Set.univ`.
2. `𝒱 := V '' ℱstar` is a point-finite σ-discrete open cover of `X` with
   `F ⊆ V F` for all `F ∈ ℱstar`:
   - `∀ F ∈ ℱstar, IsOpen (V F)` and `∀ F ∈ ℱstar, F ⊆ V F` (which together with
     `⋃₀ ℱstar = Set.univ` imply `⋃₀ (V '' ℱstar) = Set.univ`);
   - for each `k : ℕ` and each `z : X`, there is an open neighborhood `O` of `z` such that
     `{F ∈ ℱseq k | (O ∩ V F).Nonempty}.Subsingleton` (indexed discreteness along `ℱseq`,
     matching step 13 of the proof via `L-0024`; this implies set-family σ-discreteness
     of `V '' ℱstar` via `𝒱seq k := V '' ℱseq k`);
   - for every `x : X`, `{F ∈ ℱstar | x ∈ V F}.Finite` (which implies point-finiteness
     `{U ∈ V '' ℱstar | x ∈ U}.Finite` of `V '' ℱstar`).
3. For every `F ∈ ℱstar` and every `B ∈ ℬ`:
   `(F ∩ B).Nonempty → F ⊆ B` and `F ∩ B = ∅ → V F ∩ B = ∅`.

Note: reuses `Proj.Aux.L0023.IsDiscreteClosedFamily` from `Proj.Statements.L0023`,
which matches the definition of a discrete closed family in ledger `L-0050` verbatim.
-/

namespace Proj

/-- Ledger `L-0050`: Given an M₃ space `X : Type` and a closure-preserving family `ℬ`
of closed sets, there exist a σ-discrete closed cover `ℱstar = ⋃ k, ℱseq k` and an open
expansion `V : Set X → Set X` (used only on `ℱstar`) such that `{V F : F ∈ ℱseq k}` is
an indexed discrete open family for each `k`, `F ⊆ V F` for all `F ∈ ℱstar`,
`{F ∈ ℱstar | x ∈ V F}` is finite for all `x : X`, and for all `F ∈ ℱstar` and `B ∈ ℬ`,
`(F ∩ B).Nonempty → F ⊆ B` and `F ∩ B = ∅ → V F ∩ B = ∅`. -/
abbrev L0050.Stmt : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsM3 X →
    ∀ ℬ : Set (Set X), (∀ B ∈ ℬ, IsClosed B) → IsClosurePreserving ℬ →
      ∃ (ℱstar : Set (Set X)) (V : Set X → Set X),
        (∀ F ∈ ℱstar, IsClosed F) ∧
        (∀ F ∈ ℱstar, IsOpen (V F)) ∧
        (∃ ℱseq : ℕ → Set (Set X),
          ℱstar = (⋃ k : ℕ, ℱseq k) ∧
          (∀ k : ℕ, Aux.L0023.IsDiscreteClosedFamily (ℱseq k)) ∧
          (∀ k : ℕ, ∀ z : X, ∃ O : Set X, IsOpen O ∧ z ∈ O ∧
            Set.Subsingleton {F ∈ ℱseq k | (O ∩ V F).Nonempty})) ∧
        ⋃₀ ℱstar = Set.univ ∧
        (∀ F ∈ ℱstar, F ⊆ V F) ∧
        (∀ x : X, {F ∈ ℱstar | x ∈ V F}.Finite) ∧
        (∀ F ∈ ℱstar, ∀ B ∈ ℬ,
          ((F ∩ B).Nonempty → F ⊆ B) ∧ (F ∩ B = ∅ → V F ∩ B = ∅))

/-- Nonvacuity witness: the one-point discrete space `Unit` with the nonempty family
`ℬ = {Set.univ}` satisfies all hypotheses of `L0050.Stmt`. -/
example : ∃ (X : Type) (_ : TopologicalSpace X) (ℬ : Set (Set X)),
    IsM3 X ∧ ℬ.Nonempty ∧ (∀ B ∈ ℬ, IsClosed B) ∧ IsClosurePreserving ℬ := by
  let : TopologicalSpace Unit := ⊥
  have hcl : ∀ s : Set Unit, IsClosed s := fun s => isClosed_discrete s
  refine ⟨Unit, inferInstance, {Set.univ}, ?_, Set.singleton_nonempty _, ?_, ?_⟩
  · refine ⟨⟨fun _ => hcl _⟩, fun U _ => U, ?_, fun _ _ _ _ h _ => h⟩
    intro U hU
    exact ⟨fun _ => hU, (Set.iUnion_const U).symm,
      by dsimp only; rw [(hcl U).closure_eq, Set.iUnion_const]⟩
  · rintro B rfl
    exact hcl _
  · intro 𝒜' _
    simp only [IsClosed.closure_eq (hcl _), Set.sUnion_eq_biUnion]

end Proj
