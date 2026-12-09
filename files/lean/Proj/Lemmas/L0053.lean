import Proj.Statements.L0053

/-!
# Proof of Lemma `L-0053`

Regular closed CP family interiors and nowhere dense boundary outer base lifting
(no prior ledger dependencies).
-/

namespace Proj

private lemma cp_union_const_open {X : Type*} [TopologicalSpace X]
    {𝒪 : Set (Set X)} (hCP : IsClosurePreserving 𝒪) (U₀ : Set X) :
    IsClosurePreserving {V : Set X | ∃ O ∈ 𝒪, V = O ∪ U₀} := by
  intro 𝒜 h𝒜
  rcases Set.eq_empty_or_nonempty 𝒜 with rfl | ⟨V₀, hV₀⟩
  · simp
  let 𝒪' : Set (Set X) := {O ∈ 𝒪 | O ∪ U₀ ∈ 𝒜}
  have h𝒪'sub : 𝒪' ⊆ 𝒪 := fun _ hO => hO.1
  rcases h𝒜 hV₀ with ⟨O₀, hO₀, rfl⟩
  have hsU : ⋃₀ 𝒜 = ⋃₀ 𝒪' ∪ U₀ := by
    ext x
    simp only [Set.mem_sUnion, Set.mem_union, Set.mem_ofPred_eq, 𝒪']
    constructor
    · rintro ⟨V, hV𝒜, hxV⟩
      rcases h𝒜 hV𝒜 with ⟨O, hO𝒪, rfl⟩
      rcases hxV with hxO | hxU
      · exact Or.inl ⟨O, ⟨hO𝒪, hV𝒜⟩, hxO⟩
      · exact Or.inr hxU
    · rintro (⟨O, ⟨hO𝒪, hOU𝒜⟩, hxO⟩ | hxU)
      · exact ⟨O ∪ U₀, hOU𝒜, Or.inl hxO⟩
      · exact ⟨O₀ ∪ U₀, hV₀, Or.inr hxU⟩
  apply Set.Subset.antisymm
  · rw [hsU, closure_union, hCP 𝒪' h𝒪'sub]
    intro x hx
    rcases hx with hx1 | hx2
    · simp only [Set.mem_iUnion, exists_prop] at hx1
      rcases hx1 with ⟨O, ⟨_, hOU𝒜⟩, hxO⟩
      refine Set.mem_biUnion hOU𝒜 ?_
      rw [closure_union]
      exact Or.inl hxO
    · refine Set.mem_biUnion hV₀ ?_
      rw [closure_union]
      exact Or.inr hx2
  · exact Set.iUnion₂_subset fun V hV𝒜 => closure_mono (Set.subset_sUnion_of_mem hV𝒜)

/-- Ledger `L-0053`: Regular closed CP family interiors and boundary outer base lifting. -/
theorem L0053 : L0053.Stmt := by
  intro X _
  constructor
  · intro 𝒲 hCP hReg
    refine ⟨?_, ?_⟩
    · intro 𝒰 h𝒰
      let 𝒲' : Set (Set X) := {W ∈ 𝒲 | interior W ∈ 𝒰}
      have h𝒲'sub : 𝒲' ⊆ 𝒲 := fun _ hW => hW.1
      have hsub : ⋃₀ 𝒰 ⊆ ⋃₀ 𝒲' := by
        refine Set.sUnion_subset ?_
        intro U hU
        rcases h𝒰 hU with ⟨W, hW𝒲, rfl⟩
        exact Set.Subset.trans interior_subset (Set.subset_sUnion_of_mem ⟨hW𝒲, hU⟩)
      apply Set.Subset.antisymm
      · calc
          closure (⋃₀ 𝒰) ⊆ closure (⋃₀ 𝒲') := closure_mono hsub
          _ = ⋃ W ∈ 𝒲', closure W := hCP 𝒲' h𝒲'sub
          _ ⊆ ⋃ U ∈ 𝒰, closure U := by
            refine Set.iUnion₂_subset ?_
            intro W hW
            rw [(hReg W hW.1).1.closure_eq, ← (hReg W hW.1).2]
            exact Set.subset_biUnion_of_mem hW.2
      · exact Set.iUnion₂_subset fun U hU => closure_mono (Set.subset_sUnion_of_mem hU)
    · rintro U ⟨W, _, rfl⟩
      exact isOpen_interior
  · intro H hH
    dsimp only
    set M : Set X := H \ interior H
    have hMclosed : IsClosed M := hH.sdiff isOpen_interior
    have hMint : interior M = ∅ := by
      refine Set.eq_empty_iff_forall_notMem.mpr ?_
      intro x hx
      have h1 : x ∈ interior H := interior_mono Set.sdiff_subset hx
      have h2 : x ∈ H \ interior H := interior_subset hx
      exact h2.2 h1
    refine ⟨⟨hMclosed, hMint⟩, ?_, ?_⟩
    · rintro ⟨𝒪, h𝒪CP, h𝒪open, h𝒪base⟩
      refine ⟨{V : Set X | ∃ O ∈ 𝒪, V = O ∪ interior H},
        cp_union_const_open h𝒪CP (interior H), ?_, ?_⟩
      · rintro V ⟨O, hO, rfl⟩
        refine ⟨(h𝒪open O hO).1.union isOpen_interior, ?_⟩
        intro x hxH
        by_cases hxint : x ∈ interior H
        · exact Or.inr hxint
        · exact Or.inl ((h𝒪open O hO).2 ⟨hxH, hxint⟩)
      · intro W hWopen hHW
        have hMW : M ⊆ W := Set.sdiff_subset.trans hHW
        rcases h𝒪base W hWopen hMW with ⟨O, hO, _, hOW⟩
        refine ⟨O ∪ interior H, ⟨O, hO, rfl⟩, ?_,
          Set.union_subset hOW (interior_subset.trans hHW)⟩
        intro x hxH
        by_cases hxint : x ∈ interior H
        · exact Or.inr hxint
        · exact Or.inl ((h𝒪open O hO).2 ⟨hxH, hxint⟩)
    · rintro ⟨𝒪, ⟨𝒪seq, rfl, h𝒪seqCP⟩, h𝒪open, h𝒪base⟩
      let 𝒪Hseq : ℕ → Set (Set X) := fun n => {V : Set X | ∃ O ∈ 𝒪seq n, V = O ∪ interior H}
      refine ⟨⋃ n : ℕ, 𝒪Hseq n, ⟨𝒪Hseq, rfl, ?_⟩, ?_, ?_⟩
      · intro n
        exact cp_union_const_open (h𝒪seqCP n) (interior H)
      · intro V hV
        rw [Set.mem_iUnion] at hV
        rcases hV with ⟨n, O, hO, rfl⟩
        have hOmem : O ∈ ⋃ k : ℕ, 𝒪seq k := Set.mem_iUnion.mpr ⟨n, hO⟩
        refine ⟨(h𝒪open O hOmem).1.union isOpen_interior, ?_⟩
        intro x hxH
        by_cases hxint : x ∈ interior H
        · exact Or.inr hxint
        · exact Or.inl ((h𝒪open O hOmem).2 ⟨hxH, hxint⟩)
      · intro W hWopen hHW
        have hMW : M ⊆ W := Set.sdiff_subset.trans hHW
        rcases h𝒪base W hWopen hMW with ⟨O, hOmem, _, hOW⟩
        rcases Set.mem_iUnion.mp hOmem with ⟨n, hO⟩
        refine ⟨O ∪ interior H, Set.mem_iUnion.mpr ⟨n, O, hO, rfl⟩, ?_,
          Set.union_subset hOW (interior_subset.trans hHW)⟩
        intro x hxH
        by_cases hxint : x ∈ interior H
        · exact Or.inr hxint
        · exact Or.inl ((h𝒪open O hOmem).2 ⟨hxH, hxint⟩)

end Proj
