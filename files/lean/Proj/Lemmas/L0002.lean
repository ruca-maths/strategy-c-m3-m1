import Proj.Statements.L0002

/-!
# Proof of Lemma `L-0002` (`M₃ → T₃`)

Formalizes ledger lemma `L-0002` (depends on: none).
-/

namespace Proj

/-- Ledger `L-0002`: Every M₃ topological space `X : Type` is a T₃ space
(i.e., `T1Space X ∧ RegularSpace X`). -/
theorem L0002 : L0002.Stmt := by
  intro X _ ⟨hT1, S, hS_open, _⟩
  refine ⟨hT1, ⟨fun {F x} hF hx => ?_⟩⟩
  let W : Set X := Fᶜ
  have hW_open : IsOpen W := hF.isOpen_compl
  have hxW : x ∈ W := hx
  obtain ⟨hS_isOpen, hS_union, hS_closure⟩ := hS_open W hW_open
  have hx_union : x ∈ ⋃ n : ℕ, S W n := hS_union ▸ hxW
  obtain ⟨n, hxn⟩ := Set.mem_iUnion.mp hx_union
  let U : Set X := S W n
  have hU_open : IsOpen U := hS_isOpen n
  have hU_closure : closure U ⊆ W := by
    rw [hS_closure]
    exact Set.subset_iUnion (fun k => closure (S W k)) n
  let V : Set X := (closure U)ᶜ
  have hV_open : IsOpen V := isClosed_closure.isOpen_compl
  have hFV : F ⊆ V := fun _ hyF hyc => (hU_closure hyc) hyF
  have hUV_disj : Disjoint V U :=
    Set.disjoint_left.mpr fun _ hyV hyU => hyV (subset_closure hyU)
  exact Filter.disjoint_of_disjoint_of_mem hUV_disj
    (hV_open.mem_nhdsSet.mpr hFV) (hU_open.mem_nhds hxn)

end Proj
