import Proj.Defs

/-!
# Statement of Lemma `L-0053`

Regular closed CP family interiors and nowhere dense boundary outer base lifting
(no prior ledger dependencies).
-/

namespace Proj

namespace Aux.L0053

/-- A collection `𝒪 : Set (Set X)` of open sets is a closure-preserving (CP) outer base
of `S : Set X` if `𝒪` is closure-preserving, every member is open and contains `S`, and
every open superset `W` of `S` contains some `O ∈ 𝒪` (so `S ⊆ O ⊆ W`). -/
def IsCPOuterBase {X : Type*} [TopologicalSpace X] (S : Set X) (𝒪 : Set (Set X)) : Prop :=
  IsClosurePreserving 𝒪 ∧
  (∀ O ∈ 𝒪, IsOpen O ∧ S ⊆ O) ∧
  (∀ W : Set X, IsOpen W → S ⊆ W → ∃ O ∈ 𝒪, S ⊆ O ∧ O ⊆ W)

/-- A family `𝒪 : Set (Set X)` of open sets forms a σ-closure-preserving (σ-CP) outer base
of `S : Set X` if `𝒪` is σ-closure-preserving, every member is open and contains `S`, and
every open superset `W` of `S` contains some `O ∈ 𝒪`. -/
def IsSigmaCPOuterBase {X : Type*} [TopologicalSpace X]
    (S : Set X) (𝒪 : Set (Set X)) : Prop :=
  IsSigmaClosurePreserving 𝒪 ∧
  (∀ O ∈ 𝒪, IsOpen O ∧ S ⊆ O) ∧
  (∀ W : Set X, IsOpen W → S ⊆ W → ∃ O ∈ 𝒪, S ⊆ O ∧ O ⊆ W)

end Aux.L0053

/-- Ledger `L-0053`:
(a) If `𝒲` is a closure-preserving family of closed regular-closed sets
(`closure (interior W) = W`), then `interior '' 𝒲` is a closure-preserving family of open sets.
(b) For any closed set `H`, its boundary `M := H \ interior H` is nowhere dense closed
(`IsClosed M ∧ interior M = ∅`), and if `M` admits a CP (resp. σ-CP) outer base, then
`H` also admits a CP (resp. σ-CP) outer base. -/
abbrev L0053.Stmt : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    (∀ (𝒲 : Set (Set X)),
      IsClosurePreserving 𝒲 →
      (∀ W ∈ 𝒲, IsClosed W ∧ closure (interior W) = W) →
      IsClosurePreserving (interior '' 𝒲) ∧ ∀ U ∈ (interior '' 𝒲), IsOpen U) ∧
    (∀ (H : Set X), IsClosed H →
      let M : Set X := H \ interior H
      (IsClosed M ∧ interior M = ∅) ∧
      ((∃ 𝒪 : Set (Set X), Aux.L0053.IsCPOuterBase M 𝒪) →
        (∃ 𝒪H : Set (Set X), Aux.L0053.IsCPOuterBase H 𝒪H)) ∧
      ((∃ 𝒪 : Set (Set X), Aux.L0053.IsSigmaCPOuterBase M 𝒪) →
        (∃ 𝒪H : Set (Set X), Aux.L0053.IsSigmaCPOuterBase H 𝒪H)))

example : L0053.Stmt = L0053.Stmt := rfl

end Proj
