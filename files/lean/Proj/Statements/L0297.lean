import Proj.Defs

/-!
# Statement of Lemma `L-0297` (Property (P) passes to open and regular closed subspaces)

This file states `Proj.L0297.Stmt`, corresponding to ledger lemma `L-0297`.

A space `X` has *property (P)* (`Proj.Aux.L0297.HasPropertyP`) if for every open `O` and every
`p ∈ closure O \ O` there is a closure-preserving family `ℬ` of closed sets such that
every open neighbourhood `U` of `p` contains some `B ∈ ℬ` with `p ∈ B`, and
`B = closure (B ∩ O)` for every `B ∈ ℬ`.

The lemma: let `X : Type` (per G0 decision; `X = ∅` allowed) be a regular space
(`T1` is not assumed) with property (P), and let `Y : Set X` be open or regular closed
(`Y = closure W` for some open `W`). Then the subspace `↥Y` has property (P).
-/

namespace Proj

namespace Aux.L0297

/-- Property (P): for every open set `O` and every point `p ∈ closure O \ O`, there is a
closure-preserving family `ℬ` of closed sets which contains, for every open neighbourhood `U`
of `p`, a member `B` with `p ∈ B ⊆ U`, and all of whose members satisfy
`B = closure (B ∩ O)`. -/
def HasPropertyP (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ O : Set X, IsOpen O → ∀ p ∈ closure O \ O,
    ∃ ℬ : Set (Set X),
      (∀ B ∈ ℬ, IsClosed B) ∧
      IsClosurePreserving ℬ ∧
      (∀ U : Set X, IsOpen U → p ∈ U → ∃ B ∈ ℬ, p ∈ B ∧ B ⊆ U) ∧
      (∀ B ∈ ℬ, B = closure (B ∩ O))

end Aux.L0297

/-- Ledger `L-0297`: if a regular space `X : Type` has property (P), then every subspace `↥Y`
with `Y` open, or regular closed (`Y = closure W` with `W` open), has property (P). -/
abbrev L0297.Stmt : Prop :=
  ∀ (X : Type) [TopologicalSpace X], RegularSpace X → Aux.L0297.HasPropertyP X →
    ∀ Y : Set X, (IsOpen Y ∨ ∃ W : Set X, IsOpen W ∧ Y = closure W) →
      Aux.L0297.HasPropertyP Y

/-- Nonvacuity witness: the one-point discrete space `Unit` is regular and has property (P),
and `Y = Set.univ` is open. -/
example : ∃ (X : Type) (_ : TopologicalSpace X) (Y : Set X),
    RegularSpace X ∧ Aux.L0297.HasPropertyP X ∧ Y.Nonempty ∧ IsOpen Y := by
  let : TopologicalSpace Unit := ⊥
  have hcl : ∀ s : Set Unit, IsClosed s := fun s => isClosed_discrete s
  have : DiscreteTopology Unit := ⟨rfl⟩
  refine ⟨Unit, inferInstance, Set.univ, inferInstance, ?_, Set.univ_nonempty, isOpen_univ⟩
  intro O _ p hp
  rw [(hcl O).closure_eq] at hp
  exact absurd hp.1 hp.2

end Proj
