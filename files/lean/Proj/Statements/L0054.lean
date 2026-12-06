import Proj.Defs

/-!
# Statement of Lemma `L-0054` (Closure-Preserving Open Neighborhood Basis in First-Countable Spaces)

This file states `Proj.L0054.Stmt`, corresponding to ledger lemma `L-0054`:
in any first-countable topological space `(X, τ)` (with `X : Type`, per G0
decision)—in particular, in any first-countable `M₃` space—every point `x : X`
admits a closure-preserving open neighborhood basis `𝒰 : Set (Set X)`:
1. every `U ∈ 𝒰` is open (`IsOpen U`) and contains `x` (`x ∈ U`);
2. for every open set `O` with `x ∈ O`, there exists `U ∈ 𝒰` with `U ⊆ O`;
3. `𝒰` is closure-preserving (`Proj.IsClosurePreserving 𝒰`).
-/

namespace Proj

/-- Ledger `L-0054`: In any first-countable topological space `X : Type` (in
particular, any first-countable `M₃` space), every point `x : X` admits a
closure-preserving open neighborhood basis `𝒰 : Set (Set X)`. -/
abbrev L0054.Stmt : Prop :=
  ∀ (X : Type) [TopologicalSpace X], FirstCountableTopology X →
    ∀ x : X, ∃ 𝒰 : Set (Set X),
      (∀ U ∈ 𝒰, IsOpen U ∧ x ∈ U) ∧
      (∀ O : Set X, IsOpen O → x ∈ O → ∃ U ∈ 𝒰, U ⊆ O) ∧
      IsClosurePreserving 𝒰

/-- Nonvacuity witness: the empty space `Empty` satisfies `FirstCountableTopology`. -/
example : ∃ (X : Type) (_ : TopologicalSpace X), FirstCountableTopology X :=
  ⟨Empty, inferInstance, ⟨fun x => x.elim⟩⟩

end Proj
