import Mathlib.Topology.CompactOpen
import Mathlib.Topology.Algebra.Ring.Real
import Proj.Defs

/-!
# Statement of `L0042`
-/

namespace Proj

namespace Aux.L0042

set_option linter.concreteInstances false in
/-- The family of countable compact subsets of `ℕ → ℕ`. -/
def I_ctbl [TopologicalSpace ℕ] : Set (Set (ℕ → ℕ)) :=
  {K : Set (ℕ → ℕ) | IsCompact K ∧ K.Countable}

set_option linter.concreteInstances false in
/-- Open-ball neighborhood around `f : C((ℕ → ℕ), ℝ)` of radius `ε` on `K`. -/
def ballOn [TopologicalSpace ℕ]
    (f : C((ℕ → ℕ), ℝ)) (K : Set (ℕ → ℕ)) (ε : ℝ) : Set C((ℕ → ℕ), ℝ) :=
  {g : C((ℕ → ℕ), ℝ) | ∀ x ∈ K, |g x - f x| < ε}

set_option linter.concreteInstances false in
/-- The topology of pointwise convergence on `C((ℕ → ℕ), ℝ)`,
induced by the product topology on `(ℕ → ℕ) → ℝ`. -/
@[instance_reducible]
def tauPointwise [TopologicalSpace ℕ] : TopologicalSpace C((ℕ → ℕ), ℝ) :=
  TopologicalSpace.induced (fun f : C((ℕ → ℕ), ℝ) => (f : (ℕ → ℕ) → ℝ)) Pi.topologicalSpace

/-- Supremum of the `j`-th coordinate over `K : Set (ℕ → ℕ)`. -/
noncomputable def coordSup (K : Set (ℕ → ℕ)) (j : ℕ) : ℕ :=
  sSup ((fun x : ℕ → ℕ => x j) '' K)

/-- Cumulative maximum of coordinates `0 ≤ j ≤ i` over `K : Set (ℕ → ℕ)`. -/
noncomputable def cumMax (K : Set (ℕ → ℕ)) (i : ℕ) : ℕ :=
  sSup ((fun j : ℕ => coordSup K j) '' Set.Iic i)

/-- Cumulative-maximum box `∏ i, {0, ..., cumMax K i}` associated to `K`. -/
noncomputable def cumMaxBox (K : Set (ℕ → ℕ)) : Set (ℕ → ℕ) :=
  Set.univ.pi (fun i => Set.Iic (cumMax K i))

end Aux.L0042

set_option linter.concreteInstances false in
open scoped Topology in
abbrev L0042.Stmt : Prop :=
  ∀ [TopologicalSpace ℕ], DiscreteTopology ℕ →
    (∀ x : ℕ → ℕ, ({x} : Set (ℕ → ℕ)) ∈ Aux.L0042.I_ctbl) ∧
    (∀ S : Set (Set (ℕ → ℕ)), S.Finite → S ⊆ Aux.L0042.I_ctbl →
      ⋃₀ S ∈ Aux.L0042.I_ctbl) ∧
    (∀ K ∈ Aux.L0042.I_ctbl, ∀ F : Set (ℕ → ℕ), IsClosed F →
      K ∩ F ∈ Aux.L0042.I_ctbl) ∧
    ((∅ : Set (ℕ → ℕ)) ∈ Aux.L0042.I_ctbl) ∧
    (∃! τ : TopologicalSpace C((ℕ → ℕ), ℝ),
      (∀ U : Set C((ℕ → ℕ), ℝ),
        IsOpen[τ] U ↔
          ∀ f ∈ U, ∃ K ∈ Aux.L0042.I_ctbl, ∃ ε : ℝ, 0 < ε ∧
            Aux.L0042.ballOn f K ε ⊆ U) ∧
      (∀ f : C((ℕ → ℕ), ℝ), ∀ K ∈ Aux.L0042.I_ctbl, ∀ ε : ℝ, 0 < ε →
        IsOpen[τ] (Aux.L0042.ballOn f K ε)) ∧
      @T1Space C((ℕ → ℕ), ℝ) τ ∧
      @RegularSpace C((ℕ → ℕ), ℝ) τ ∧
      ((∀ U : Set C((ℕ → ℕ), ℝ),
          IsOpen[Aux.L0042.tauPointwise] U → IsOpen[τ] U) ∧
        ∃ U : Set C((ℕ → ℕ), ℝ),
          IsOpen[τ] U ∧ ¬ IsOpen[Aux.L0042.tauPointwise] U) ∧
      ((∀ U : Set C((ℕ → ℕ), ℝ),
          IsOpen[τ] U → IsOpen[ContinuousMap.compactOpen] U) ∧
        ∃ U : Set C((ℕ → ℕ), ℝ),
          IsOpen[ContinuousMap.compactOpen] U ∧ ¬ IsOpen[τ] U)) ∧
    (∀ K : Set (ℕ → ℕ), IsCompact K → K.Nonempty →
      (∀ j : ℕ, Aux.L0042.coordSup K j ∈ (fun x : ℕ → ℕ => x j) '' K ∧
        ∀ x ∈ K, x j ≤ Aux.L0042.coordSup K j) ∧
      (∀ i : ℕ, (∃ j ≤ i, Aux.L0042.coordSup K j = Aux.L0042.cumMax K i) ∧
        ∀ j ≤ i, ∀ x ∈ K, x j ≤ Aux.L0042.cumMax K i) ∧
      IsCompact (Aux.L0042.cumMaxBox K) ∧ (Aux.L0042.cumMaxBox K).Nonempty) ∧
    (∃ K ∈ Aux.L0042.I_ctbl, K.Nonempty ∧ Aux.L0042.cumMaxBox K ∉ Aux.L0042.I_ctbl) ∧
    (let one : ℕ → ℕ := fun _ => 1;
      ({one} : Set (ℕ → ℕ)) ∈ Aux.L0042.I_ctbl ∧
      ({one} : Set (ℕ → ℕ)).Nonempty ∧
      Aux.L0042.cumMaxBox {one} = Set.univ.pi (fun _ : ℕ => ({0, 1} : Set ℕ)) ∧
      Aux.L0042.cumMaxBox {one} ∉ Aux.L0042.I_ctbl)

example : ∃ (_ : TopologicalSpace ℕ), DiscreteTopology ℕ :=
  ⟨⊥, ⟨rfl⟩⟩

end Proj
