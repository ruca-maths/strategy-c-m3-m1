import Proj.Defs

/-!
# Statement of Lemma `L-0392`

This file states `Proj.L0392.Stmt`, corresponding to ledger lemma `L-0392`.

Let `X` be an `M₃` space (`X : Type`, per G0 decision; `X = ∅` allowed),
`M ⊆ X` a closed subset (`M = ∅` and `M = X` allowed), and `ℬ` a
closure-preserving family of closed subsets of `X` (`ℬ = ∅` allowed).
Then there is an assignment `𝒲 : Set X → Set (Set X)` associating to each
`B ∈ ℬ` a family `𝒲 B` of closed subsets of `X` (values of `𝒲 B` for `B ∉ ℬ`
are unconstrained) such that:
- (i) `⋃ B ∈ ℬ, 𝒲 B` is closure-preserving in `X`;
- (ii) for all `B ∈ ℬ` and `W ∈ 𝒲 B`, `B ⊆ W`, `W ∩ M = B ∩ M`, and
  `B \ M ⊆ interior W` (with `interior` taken in `X`);
- (iii) for all `B ∈ ℬ` and every open set `U ⊆ X \ M` with `B \ M ⊆ U`,
  there exists `W ∈ 𝒲 B` with `W \ M ⊆ U`;
- (iv) for all `B ∈ ℬ`, `𝒲 B` is nonempty, `{W \ M : W ∈ 𝒲 B}` is a closed
  neighborhood base of `B \ M` in the subspace `X \ M` (`↥Mᶜ`, encoded via
  preimages along `Subtype.val : ↥Mᶜ → X` since `x.val ∉ M` for all `x : ↥Mᶜ`),
  and `{W ∩ M : W ∈ 𝒲 B} = {B ∩ M}`.

Ledger dependencies (to be used in the proof file): `Proj.L0007`, `Proj.L0013`,
`Proj.L0024`, `Proj.L0050` (which already imports `L0007`, `L0013`, `L0024`),
`Proj.L0270`, `Proj.L0390`.
-/

namespace Proj

/-- Ledger `L-0392`: given a closed set `M` and a closure-preserving family `ℬ`
of closed sets in an `M₃` space `X : Type`, each `B ∈ ℬ` can be assigned a
nonempty family `𝒲 B` of closed sets in `X` satisfying (i)–(iv). -/
abbrev L0392.Stmt : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsM3 X →
    ∀ M : Set X, IsClosed M →
      ∀ ℬ : Set (Set X), (∀ B ∈ ℬ, IsClosed B) → IsClosurePreserving ℬ →
        ∃ 𝒲 : Set X → Set (Set X),
          (∀ B ∈ ℬ, ∀ W ∈ 𝒲 B, IsClosed W) ∧
          IsClosurePreserving (⋃ B ∈ ℬ, 𝒲 B) ∧
          (∀ B ∈ ℬ, ∀ W ∈ 𝒲 B,
            B ⊆ W ∧ W ∩ M = B ∩ M ∧ B \ M ⊆ interior W) ∧
          (∀ B ∈ ℬ, ∀ U : Set X, IsOpen U → U ⊆ Mᶜ → B \ M ⊆ U →
            ∃ W ∈ 𝒲 B, W \ M ⊆ U) ∧
          (∀ B ∈ ℬ,
            (𝒲 B).Nonempty ∧
            (∀ W ∈ 𝒲 B, IsClosed ((Subtype.val : ↥Mᶜ → X) ⁻¹' W)) ∧
            (∀ W ∈ 𝒲 B,
              (Subtype.val : ↥Mᶜ → X) ⁻¹' B ⊆ interior ((Subtype.val : ↥Mᶜ → X) ⁻¹' W)) ∧
            (∀ U : Set ↥Mᶜ, IsOpen U → (Subtype.val : ↥Mᶜ → X) ⁻¹' B ⊆ U →
              ∃ W ∈ 𝒲 B, (Subtype.val : ↥Mᶜ → X) ⁻¹' W ⊆ U) ∧
            (fun W => W ∩ M) '' 𝒲 B = {B ∩ M})

/-- Nonvacuity witness: the discrete space `Bool` is `M₃`, `M = {true}` is a
nonempty proper closed subset, and `ℬ = {Set.univ}` is a nonempty
closure-preserving family of closed sets with both `B ∩ M` and `B \ M` nonempty. -/
example : ∃ (X : Type) (_ : TopologicalSpace X) (M : Set X) (ℬ : Set (Set X)),
    IsM3 X ∧ IsClosed M ∧ M.Nonempty ∧ Mᶜ.Nonempty ∧
    ℬ.Nonempty ∧ (∀ B ∈ ℬ, IsClosed B) ∧ IsClosurePreserving ℬ ∧
    ∃ B ∈ ℬ, (B ∩ M).Nonempty ∧ (B \ M).Nonempty := by
  let : TopologicalSpace Bool := ⊥
  have hcl : ∀ s : Set Bool, IsClosed s := fun s => isClosed_discrete s
  refine ⟨Bool, inferInstance, {true}, {Set.univ}, ?_, hcl _,
    Set.singleton_nonempty true, ⟨false, by simp⟩,
    Set.singleton_nonempty _, ?_, ?_,
    Set.univ, rfl, ⟨true, by simp⟩, ⟨false, by simp⟩⟩
  · refine ⟨⟨fun _ => hcl _⟩, fun U _ => U, ?_, fun _ _ _ _ h _ => h⟩
    intro U hU
    exact ⟨fun _ => hU, (Set.iUnion_const U).symm,
      by dsimp only; rw [(hcl U).closure_eq, Set.iUnion_const]⟩
  · rintro B rfl
    exact hcl _
  · intro 𝒜' h
    rcases Set.subset_singleton_iff_eq.mp h with rfl | rfl <;>
      simp

end Proj
