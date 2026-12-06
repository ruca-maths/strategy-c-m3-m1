import Proj.Defs

/-!
# Statement of `L0039`
-/

namespace Proj

namespace Aux.L0039

def cylinder (s : List ℕ) : Set (ℕ → ℕ) :=
  {x | ∀ (i : ℕ) (hi : i < s.length), x i = s[i]}

def restrict (x : ℕ → ℕ) (m : ℕ) : List ℕ :=
  List.ofFn (fun i : Fin m => x i)

end Aux.L0039

abbrev L0039.Stmt : Prop :=
  ∀ [TopologicalSpace ℕ], DiscreteTopology ℕ →
    (∀ s : List ℕ, IsClopen (Aux.L0039.cylinder s)) ∧
    (IsOpenBase (Set.range Aux.L0039.cylinder) ∧
      (Set.range Aux.L0039.cylinder).Countable) ∧
    (∀ s t : List ℕ,
      (Aux.L0039.cylinder s ∩ Aux.L0039.cylinder t).Nonempty →
        (s.length ≤ t.length → Aux.L0039.cylinder t ⊆ Aux.L0039.cylinder s) ∧
        (t.length ≤ s.length → Aux.L0039.cylinder s ⊆ Aux.L0039.cylinder t)) ∧
    (∀ F W : Set (ℕ → ℕ), IsClosed F → IsOpen W → F ⊆ W →
      ∃ V : Set (ℕ → ℕ), IsClopen V ∧ F ⊆ V ∧ V ⊆ W) ∧
    (∀ K : Set (ℕ → ℕ),
      IsCompact K ↔
        IsClosed K ∧ ∃ b : ℕ → ℕ, K ⊆ Set.univ.pi (fun i => Set.Iic (b i)))

example : ∃ (_ : TopologicalSpace ℕ), DiscreteTopology ℕ :=
  ⟨⊥, ⟨rfl⟩⟩

end Proj
