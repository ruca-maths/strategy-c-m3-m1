import Proj.Statements.L0127
import Proj.Lemmas.L0029
import Proj.Lemmas.L0053
import Proj.Lemmas.L0107

/-!
# Proof of Lemma `L-0127`

Formalizes ledger lemma `L-0127`
(depends on: `Proj.L0029`, `Proj.L0053`, `Proj.L0107`).
-/

namespace Proj

/-- Ledger `L-0127`: `M₂ ⇒ M₃`, regular-closed σ-CP semi-base characterization of `M₁`,
and equivalence to `M₂ ⇏ M₁`. -/
theorem L0127 : L0127.Stmt := by
  have h1 : ∀ (X : Type) [TopologicalSpace X], Aux.L0107.IsM2 X → IsM3 X := by
    intro X _ hM2
    have hT1 : T1Space X := hM2.1
    obtain ⟨⟨𝒬, hSemi, ⟨𝒬seq, rfl, hCP⟩, hClosed⟩, _⟩ := Proj.L0107.1 X hM2
    let P : ℕ → Set (Set X × Set X) := fun n => {p | ∃ Q ∈ 𝒬seq n, p = (interior Q, Q)}
    refine Proj.L0029 X hT1 ⟨P, ?_, ?_, ?_⟩
    · rintro n p ⟨Q, _, rfl⟩
      exact ⟨isOpen_interior, interior_subset⟩
    · intro x U hU hxU
      rcases hSemi x U hU hxU with ⟨Q, hQ, hxint, hQU⟩
      rcases Set.mem_iUnion.mp hQ with ⟨n, hQn⟩
      exact ⟨n, (interior Q, Q), ⟨Q, hQn, rfl⟩, hxint, hQU⟩
    · intro n P' hP'
      let 𝒬' : Set (Set X) := {Q ∈ 𝒬seq n | (interior Q, Q) ∈ P'}
      have h𝒬'sub : 𝒬' ⊆ 𝒬seq n := fun _ hQ => hQ.1
      have hsub1 : (⋃ p ∈ P', p.1) ⊆ ⋃₀ 𝒬' := by
        refine Set.iUnion₂_subset ?_
        intro p hp
        rcases hP' hp with ⟨Q, hQn, rfl⟩
        exact Set.Subset.trans interior_subset (Set.subset_sUnion_of_mem ⟨hQn, hp⟩)
      calc
        closure (⋃ p ∈ P', p.1) ⊆ closure (⋃₀ 𝒬') := closure_mono hsub1
        _ = ⋃ Q ∈ 𝒬', closure Q := hCP n 𝒬' h𝒬'sub
        _ ⊆ ⋃ p ∈ P', p.2 := by
          refine Set.iUnion₂_subset ?_
          intro Q hQ
          have hQclosed : IsClosed Q := hClosed Q (Set.mem_iUnion.mpr ⟨n, hQ.1⟩)
          rw [hQclosed.closure_eq]
          exact Set.subset_biUnion_of_mem (u := fun p : Set X × Set X => p.2) hQ.2
  have h2 : ∀ (X : Type) [TopologicalSpace X], T1Space X → RegularSpace X →
      (IsM1 X ↔
        ∃ 𝒲 : Set (Set X),
          IsSigmaClosurePreserving 𝒲 ∧
          Aux.L0107.IsSemiBase 𝒲 ∧
          ∀ W ∈ 𝒲, closure (interior W) = W) := by
    intro X _ hT1 hReg
    constructor
    · rintro ⟨_, _, ℬ, ⟨hℬopen, hℬbase⟩, ⟨ℬseq, rfl, hℬCP⟩⟩
      let 𝒲seq : ℕ → Set (Set X) := fun n => closure '' ℬseq n
      refine ⟨⋃ n : ℕ, 𝒲seq n, ⟨𝒲seq, rfl, ?_⟩, ?_, ?_⟩
      · intro n 𝒲' h𝒲'
        let ℬ' : Set (Set X) := {B ∈ ℬseq n | closure B ∈ 𝒲'}
        have hℬ'sub : ℬ' ⊆ ℬseq n := fun _ hB => hB.1
        have hsub : ⋃₀ 𝒲' ⊆ closure (⋃₀ ℬ') := by
          refine Set.sUnion_subset ?_
          intro W hW
          rcases h𝒲' hW with ⟨B, hBn, rfl⟩
          exact closure_mono (Set.subset_sUnion_of_mem ⟨hBn, hW⟩)
        apply Set.Subset.antisymm
        · calc
            closure (⋃₀ 𝒲') ⊆ closure (closure (⋃₀ ℬ')) := closure_mono hsub
            _ = closure (⋃₀ ℬ') := closure_closure
            _ = ⋃ B ∈ ℬ', closure B := hℬCP n ℬ' hℬ'sub
            _ ⊆ ⋃ W ∈ 𝒲', closure W := by
              refine Set.iUnion₂_subset ?_
              intro B hB
              rw [← closure_closure]
              exact Set.subset_biUnion_of_mem hB.2
        · exact Set.iUnion₂_subset fun W hW => closure_mono (Set.subset_sUnion_of_mem hW)
      · intro x U hU hxU
        obtain ⟨V, ⟨hxV, hVopen⟩, hVcl⟩ :=
          (hasBasis_opens_closure x).mem_iff.mp (hU.mem_nhds hxU)
        rcases hℬbase x V hVopen hxV with ⟨B, hBmem, hxB, hBV⟩
        rcases Set.mem_iUnion.mp hBmem with ⟨n, hBn⟩
        have hBopen : IsOpen B := hℬopen B hBmem
        refine ⟨closure B, Set.mem_iUnion.mpr ⟨n, B, hBn, rfl⟩, ?_, ?_⟩
        · exact (hBopen.subset_interior_iff.mpr subset_closure) hxB
        · exact (closure_mono hBV).trans hVcl
      · intro W hW
        rcases Set.mem_iUnion.mp hW with ⟨n, B, hBn, rfl⟩
        have hBopen : IsOpen B := hℬopen B (Set.mem_iUnion.mpr ⟨n, hBn⟩)
        apply Set.Subset.antisymm
        · exact (closure_mono interior_subset).trans (by rw [closure_closure])
        · exact closure_mono (hBopen.subset_interior_iff.mpr subset_closure)
    · rintro ⟨𝒲, ⟨𝒲seq, rfl, h𝒲CP⟩, h𝒲semi, h𝒲reg⟩
      let 𝒪seq : ℕ → Set (Set X) := fun n => interior '' 𝒲seq n
      have hL53 : ∀ n : ℕ, IsClosurePreserving (𝒪seq n) ∧ ∀ U ∈ 𝒪seq n, IsOpen U := by
        intro n
        refine (Proj.L0053 X).1 (𝒲seq n) (h𝒲CP n) ?_
        intro W hWn
        have hregW := h𝒲reg W (Set.mem_iUnion.mpr ⟨n, hWn⟩)
        refine ⟨?_, hregW⟩
        rw [← hregW]
        exact isClosed_closure
      refine ⟨hT1, hReg, ⋃ n : ℕ, 𝒪seq n, ⟨?_, ?_⟩, ⟨𝒪seq, rfl, fun n => (hL53 n).1⟩⟩
      · intro U hU
        rcases Set.mem_iUnion.mp hU with ⟨n, hUn⟩
        exact (hL53 n).2 U hUn
      · intro x U hU hxU
        rcases h𝒲semi x U hU hxU with ⟨W, hWmem, hxint, hWU⟩
        rcases Set.mem_iUnion.mp hWmem with ⟨n, hWn⟩
        exact ⟨interior W, Set.mem_iUnion.mpr ⟨n, W, hWn, rfl⟩, hxint, interior_subset.trans hWU⟩
  refine ⟨h1, h2, ⟨?_, ?_⟩⟩
  · constructor
    · rintro ⟨X, inst, hM2, hno⟩
      refine ⟨X, inst, hM2, ?_⟩
      intro hM1
      exact hno ((h2 X hM2.1 hM2.2.1).mp hM1)
    · rintro ⟨X, inst, hM2, hnotM1⟩
      refine ⟨X, inst, hM2, ?_⟩
      intro hW
      exact hnotM1 ((h2 X hM2.1 hM2.2.1).mpr hW)
  · intro X _ hM2 hnotM1
    exact ⟨h1 X hM2, hnotM1⟩

end Proj
