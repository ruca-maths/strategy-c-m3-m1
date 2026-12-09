import Proj.Statements.L0006

/-!
# Proof of Lemma `L-0006` (`M₁ → M₃`)

Formalizes ledger lemma `L-0006` (depends on: none).
-/

namespace Proj

/-- Ledger `L-0006`: Every M₁ topological space `X : Type` is an M₃ space. -/
theorem L0006 : L0006.Stmt := by
  intro X _ ⟨hT1, _, ℬ, hBase, ℬseq, hℬeq, hCP⟩
  let S : Set X → ℕ → Set X := fun U n => ⋃₀ {B ∈ ℬseq n | closure B ⊆ U}
  refine ⟨hT1, S, ?_, ?_⟩
  · intro U hU
    have hU_sub : U ⊆ ⋃ n : ℕ, S U n := by
      intro x hx
      rcases (hasBasis_opens_closure x).mem_iff.mp (hU.mem_nhds hx) with ⟨W, ⟨hxW, hW⟩, hWU⟩
      rcases hBase.2 x W hW hxW with ⟨B, hBℬ, hxB, hBW⟩
      rw [hℬeq] at hBℬ
      rcases Set.mem_iUnion.mp hBℬ with ⟨n, hBn⟩
      exact Set.mem_iUnion.mpr ⟨n, Set.mem_sUnion.mpr ⟨B, ⟨hBn, (closure_mono hBW).trans hWU⟩, hxB⟩⟩
    have hS_sub : (⋃ n : ℕ, S U n) ⊆ ⋃ n : ℕ, closure (S U n) :=
      Set.iUnion_mono fun _ => subset_closure
    have hcl_sub : (⋃ n : ℕ, closure (S U n)) ⊆ U := by
      intro x hx
      rcases Set.mem_iUnion.mp hx with ⟨n, hxcl⟩
      have hS_cl : closure (S U n) = ⋃ B ∈ {B ∈ ℬseq n | closure B ⊆ U}, closure B :=
        hCP n {B ∈ ℬseq n | closure B ⊆ U} (fun _ hB => hB.1)
      rw [hS_cl] at hxcl
      rcases Set.mem_iUnion₂.mp hxcl with ⟨B, ⟨_, hBU⟩, hxB⟩
      exact hBU hxB
    refine ⟨?_, Set.Subset.antisymm hU_sub (hS_sub.trans hcl_sub),
      Set.Subset.antisymm (hU_sub.trans hS_sub) hcl_sub⟩
    intro n
    refine isOpen_sUnion fun B hB => ?_
    apply hBase.1
    rw [hℬeq]
    exact Set.mem_iUnion.mpr ⟨n, hB.1⟩
  · intro U V _ _ hUV n
    exact Set.sUnion_subset_sUnion fun _ hB => ⟨hB.1, hB.2.trans hUV⟩

end Proj
