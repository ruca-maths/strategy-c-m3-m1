import Proj.Defs

namespace Proj

abbrev L0279.Stmt : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsM3 X →
    ∀ 𝒞 : Set (Set X), (∀ C ∈ 𝒞, IsOpen C) → IsClosurePreserving 𝒞 →
      ∀ (p : X) (G : Set X), IsOpen G → p ∈ G →
        ∃ E : Set X, IsOpen E ∧ p ∈ E ∧ E ⊆ G ∧
          (∀ C ∈ 𝒞, closure C ∩ closure E = closure (C ∩ E)) ∧
          (∀ D ∈ (fun C => C ∩ E) '' 𝒞, IsOpen D) ∧
          IsClosurePreserving ((fun C => C ∩ E) '' 𝒞)

example : ∃ (X : Type) (_ : TopologicalSpace X) (𝒞 : Set (Set X)) (p : X) (G : Set X),
    IsM3 X ∧ 𝒞.Nonempty ∧ (∀ C ∈ 𝒞, IsOpen C) ∧ IsClosurePreserving 𝒞 ∧
      IsOpen G ∧ p ∈ G := by
  let : TopologicalSpace Unit := ⊥
  have hcl : ∀ s : Set Unit, IsClosed s := fun s => isClosed_discrete s
  refine ⟨Unit, inferInstance, {Set.univ}, (), Set.univ,
    ⟨⟨fun _ => hcl _⟩, fun U _ => U, ?_, fun _ _ _ _ h _ => h⟩,
    Set.singleton_nonempty _, fun _ _ => isOpen_discrete _, ?_, isOpen_univ, trivial⟩
  · intro U _
    exact ⟨fun _ => isOpen_discrete _, (Set.iUnion_const U).symm,
      by dsimp only; rw [(hcl U).closure_eq, Set.iUnion_const]⟩
  · intro 𝒜' _
    simp only [(hcl _).closure_eq, Set.sUnion_eq_biUnion]

end Proj
