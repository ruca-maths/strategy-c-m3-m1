import Proj.Statements.L0023
import Proj.Lemmas.L0003
import Mathlib.SetTheory.Cardinal.Order

/-!
# Proof of Lemma `L-0023` (σ-Discrete Closed Refinement of Open Covers in `M₃` Spaces)

Formalizes ledger lemma `L-0023` (depends on: `Proj.L0003`).
-/

namespace Proj

/-- Ledger `L-0023`: Every open cover `𝒲` of an M₃ topological space `X : Type`
admits a σ-discrete closed refinement `ℱseq : ℕ → Set (Set X)`. -/
theorem L0023 : L0023.Stmt := by
  intro X _ hM3 𝒲 hW_open hW_cover
  obtain ⟨S', hS_props, hS_mono, _⟩ := Proj.L0003 X hM3
  have hwf : WellFounded (WellOrderingRel : Set X → Set X → Prop) :=
    (inferInstance : IsWellOrder (Set X) WellOrderingRel).wf
  have htrich : ∀ a b : Set X, WellOrderingRel a b ∨ a = b ∨ WellOrderingRel b a := by
    intro a b
    by_cases h1 : WellOrderingRel a b
    · exact Or.inl h1
    · by_cases h2 : WellOrderingRel b a
      · exact Or.inr (Or.inr h2)
      · exact Or.inr (Or.inl
          ((inferInstance : IsWellOrder (Set X) WellOrderingRel).trichotomous a b h1 h2))
  let F : Set X → ℕ → Set X :=
    fun W n => closure (S' W n) \ (⋃ (V ∈ 𝒲) (_ : WellOrderingRel V W), V)
  let ℱseq : ℕ → Set (Set X) := fun n => {A | ∃ W ∈ 𝒲, A = F W n}
  refine ⟨ℱseq, ?_, ?_, ?_⟩
  · intro n
    refine ⟨?_, ?_⟩
    · rintro A ⟨W, _, rfl⟩
      refine isClosed_closure.sdiff ?_
      refine isOpen_biUnion fun V hV => ?_
      exact isOpen_iUnion fun _ => hW_open V hV
    · intro z
      have h_ne : {W ∈ 𝒲 | z ∈ W}.Nonempty := by
        have hz : z ∈ ⋃₀ 𝒲 := hW_cover ▸ Set.mem_univ z
        rcases hz with ⟨W, hW, hzW⟩
        exact ⟨W, hW, hzW⟩
      let W₀ := hwf.min {W ∈ 𝒲 | z ∈ W} h_ne
      have hW₀_mem : W₀ ∈ {W ∈ 𝒲 | z ∈ W} := hwf.min_mem {W ∈ 𝒲 | z ∈ W} h_ne
      have hW₀ : W₀ ∈ 𝒲 := hW₀_mem.1
      have hzW₀ : z ∈ W₀ := hW₀_mem.2
      let C : Set X := closure (⋃ (V ∈ 𝒲) (_ : WellOrderingRel V W₀), S' V n)
      let O : Set X := W₀ \ C
      refine ⟨O, (hW_open W₀ hW₀).sdiff isClosed_closure, ⟨hzW₀, ?_⟩, ?_⟩
      · let U_lt : Set X := ⋃ (V ∈ 𝒲) (_ : WellOrderingRel V W₀), V
        have hU_lt_open : IsOpen U_lt :=
          isOpen_biUnion fun V hV => isOpen_iUnion fun _ => hW_open V hV
        have h_sub_S : (⋃ (V ∈ 𝒲) (_ : WellOrderingRel V W₀), S' V n) ⊆ S' U_lt n := by
          refine Set.iUnion₂_subset fun V hV => Set.iUnion_subset fun hVW => ?_
          refine hS_mono V U_lt (hW_open V hV) hU_lt_open ?_ n
          intro x hx
          exact Set.mem_iUnion.mpr ⟨V, Set.mem_iUnion.mpr ⟨hV, Set.mem_iUnion.mpr ⟨hVW, hx⟩⟩⟩
        have hC_sub : C ⊆ U_lt := by
          have h_cl : closure (S' U_lt n) ⊆ U_lt := by
            have h_eq := (hS_props U_lt hU_lt_open).2.2
            conv_rhs => rw [h_eq]
            exact Set.subset_iUnion (fun m => closure (S' U_lt m)) n
          exact (closure_mono h_sub_S).trans h_cl
        intro hzC
        have hzU : z ∈ U_lt := hC_sub hzC
        simp only [U_lt, Set.mem_iUnion, exists_prop] at hzU
        rcases hzU with ⟨V, hV, hVW₀, hzV⟩
        exact hwf.not_lt_min {W ∈ 𝒲 | z ∈ W} ⟨hV, hzV⟩ hVW₀
      · intro A hA B hB
        rcases hA with ⟨⟨W₁, hW₁, rfl⟩, hOA⟩
        rcases hB with ⟨⟨W₂, hW₂, rfl⟩, hOB⟩
        have h_eq_W₀ : ∀ W ∈ 𝒲, (O ∩ F W n).Nonempty → W = W₀ := by
          intro W hW ⟨y, hyO, hyF⟩
          rcases htrich W W₀ with h_lt | rfl | h_gt
          · exfalso
            have h_sub : S' W n ⊆ ⋃ (V ∈ 𝒲) (_ : WellOrderingRel V W₀), S' V n :=
              (Set.subset_iUnion (fun (_ : WellOrderingRel W W₀) => S' W n) h_lt).trans
                (Set.subset_biUnion_of_mem
                  (u := fun V => ⋃ (_ : WellOrderingRel V W₀), S' V n) hW)
            have hF_sub_C : F W n ⊆ C :=
              Set.sdiff_subset.trans (closure_mono h_sub)
            exact hyO.2 (hF_sub_C hyF)
          · rfl
          · exfalso
            have hy_not : y ∉ ⋃ (V ∈ 𝒲) (_ : WellOrderingRel V W), V := hyF.2
            apply hy_not
            simp only [Set.mem_iUnion, exists_prop]
            exact ⟨W₀, hW₀, h_gt, hyO.1⟩
        rw [h_eq_W₀ W₁ hW₁ hOA, h_eq_W₀ W₂ hW₂ hOB]
  · refine Set.eq_univ_iff_forall.mpr fun x => ?_
    have h_ne : {W ∈ 𝒲 | x ∈ W}.Nonempty := by
      have hx : x ∈ ⋃₀ 𝒲 := hW_cover ▸ Set.mem_univ x
      rcases hx with ⟨W, hW, hxW⟩
      exact ⟨W, hW, hxW⟩
    let W₀ := hwf.min {W ∈ 𝒲 | x ∈ W} h_ne
    have hW₀_mem : W₀ ∈ {W ∈ 𝒲 | x ∈ W} := hwf.min_mem {W ∈ 𝒲 | x ∈ W} h_ne
    have hW₀ : W₀ ∈ 𝒲 := hW₀_mem.1
    have hxW₀ : x ∈ W₀ := hW₀_mem.2
    have hx_eq : W₀ = ⋃ n : ℕ, S' W₀ n := (hS_props W₀ (hW_open W₀ hW₀)).2.1
    rw [hx_eq, Set.mem_iUnion] at hxW₀
    rcases hxW₀ with ⟨n, hxn⟩
    refine Set.mem_iUnion.mpr
      ⟨n, Set.mem_sUnion.mpr ⟨F W₀ n, ⟨W₀, hW₀, rfl⟩, subset_closure hxn, ?_⟩⟩
    simp only [Set.mem_iUnion, exists_prop]
    rintro ⟨V, hV, hVW₀, hxV⟩
    exact hwf.not_lt_min {W ∈ 𝒲 | x ∈ W} ⟨hV, hxV⟩ hVW₀
  · rintro n A ⟨W, hW, rfl⟩
    refine ⟨W, hW, Set.sdiff_subset.trans ?_⟩
    have h_eq := (hS_props W (hW_open W hW)).2.2
    conv_rhs => rw [h_eq]
    exact Set.subset_iUnion (fun m => closure (S' W m)) n

end Proj
