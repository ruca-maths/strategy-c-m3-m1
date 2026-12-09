import Proj.Defs

/-!
# Statement of Lemma `L-0004` (Subspace Closure Formula and Canonical Maximal Open Extension)

This file states `Proj.L0004.Stmt`, corresponding to ledger lemma `L-0004`:
for every topological space `(X, τ)` (with `X : Type`, per G0 decision) and
every subset `Y : Set X` equipped with the subspace topology on `↥Y`:
1. for every `A ⊆ Y`, the closure of `A` in `↥Y` (embedded into `X` via `Subtype.val`)
   equals `closure A ∩ Y`;
2. defining `W̃ := (closure (Y \ W))ᶜ` for `W : Set X`:
   (a) for every `W ⊆ Y`, `W̃` is open in `X`;
   (b) for every `W₁ ⊆ W₂ ⊆ Y`, `W̃₁ ⊆ W̃₂`;
   (c) for every `W ⊆ Y` that is open in `↥Y`, `W̃ ∩ Y = W`.
-/

namespace Proj

/-- Ledger `L-0004`: Subspace closure formula `closure_Y A = closure_X A ∩ Y` and
properties of the canonical maximal open extension `W̃ := X \ closure (Y \ W)` for
any topological space `X : Type` and subset `Y : Set X`. -/
abbrev L0004.Stmt : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (Y : Set X),
    (∀ A : Set X, A ⊆ Y →
      Subtype.val '' closure ((Subtype.val ⁻¹' A) : Set Y) = closure A ∩ Y) ∧
    (let Wtilde : Set X → Set X := fun W => (closure (Y \ W))ᶜ
     (∀ W : Set X, W ⊆ Y → IsOpen (Wtilde W)) ∧
     (∀ W₁ W₂ : Set X, W₁ ⊆ W₂ → W₂ ⊆ Y → Wtilde W₁ ⊆ Wtilde W₂) ∧
     (∀ W : Set X, W ⊆ Y → IsOpen ((Subtype.val ⁻¹' W) : Set Y) → Wtilde W ∩ Y = W))

/-- Nonvacuity witness: there exist a topological space `X : Type` and a subset
`Y : Set X` (e.g., `Bool` with `{true}`). -/
example : ∃ (X : Type) (_ : TopologicalSpace X) (_ : Set X), True :=
  ⟨Bool, inferInstance, {true}, trivial⟩

end Proj
