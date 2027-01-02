import Proj.Defs
import Mathlib.Topology.Constructions.SumProd

namespace Proj

/-- L-0026. Local gluing, gluing along a closed-set operator as in L-0007,
and products of closure-preserving families. -/
abbrev L0026.Stmt : Prop :=
  (∀ (X : Type) [TopologicalSpace X] (ι : Type) (W : ι → Set X) (𝒞 : ι → Set (Set X)),
    (∀ z : X, ∃ Q : Set X, IsOpen Q ∧ z ∈ Q ∧ {i | (Q ∩ W i).Nonempty}.Finite) →
    (∀ i, IsClosurePreserving (𝒞 i)) →
    (∀ i, ∀ C ∈ 𝒞 i, C ⊆ W i) →
    IsClosurePreserving (⋃ i, 𝒞 i)) ∧
  (∀ (X : Type) [TopologicalSpace X], IsM3 X →
    ∀ F : Set X, IsClosed F → ∀ G : Set X → ℕ → Set X,
    ((∀ K : Set X, IsClosed K → ∀ n : ℕ,
        IsOpen (G K n) ∧ K ⊆ G K (n + 1) ∧ G K (n + 1) ⊆ G K n) ∧
      (∀ K L : Set X, IsClosed K → IsClosed L → K ⊆ L → ∀ n : ℕ, G K n ⊆ G L n) ∧
      (∀ K : Set X, IsClosed K →
        K = (⋂ n : ℕ, G K n) ∧ K = (⋂ n : ℕ, closure (G K n))) ∧
      (∀ K : Set X, IsClosed K → ∀ x : X, x ∉ K →
        ∃ n : ℕ, x ∉ closure (⋃ y ∈ K, G {y} n))) →
    ∀ 𝒞 : ℕ → Set (Set X), (∀ n, IsClosurePreserving (𝒞 n)) →
    (∀ n, ∀ U ∈ 𝒞 n, IsOpen U ∧ U ⊆ G F n) →
    let 𝒪 : Set (Set X) := {O | ∃ C : ℕ → Set X,
      (∀ n, C n ∈ 𝒞 n) ∧ F ⊆ (⋃ n, C n) ∧ O = (⋃ n, C n)}
    IsClosurePreserving 𝒪 ∧ ∀ O ∈ 𝒪, IsOpen O) ∧
  (∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y]
    (𝒜 : Set (Set X)) (ℬ : Set (Set Y)),
    IsClosurePreserving 𝒜 → IsClosurePreserving ℬ →
    IsClosurePreserving {P : Set (X × Y) | ∃ A ∈ 𝒜, ∃ B ∈ ℬ, P = Set.prod A B})

end Proj
