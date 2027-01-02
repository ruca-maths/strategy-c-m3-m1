import Proj.Statements.L0376
import Proj.Lemmas.L0254
import Proj.Lemmas.L0281

/-!
# Proof of Lemma `L-0376`

Ledger dependencies (to be used in the proof):
`Proj.Aux.L0188.AH`, `Proj.L0254`, `Proj.L0281`.
-/

namespace Proj

open Aux.L0188 Aux.L0376 in
theorem L0376 : L0376.Stmt := by
  intro Y _ hM3
  have h_iso : isolated Y ⊆ AH Y := by
    intro d hd
    have hcp : IsClosurePreserving ({{d}} : Set (Set Y)) := fun 𝒜' h𝒜' => by
      rcases Set.subset_singleton_iff_eq.mp h𝒜' with rfl | rfl <;> simp
    exact ⟨{{d}},
      fun _ h => by rwa [Set.mem_singleton_iff.mp h],
      hcp,
      fun _ h => by rw [Set.mem_singleton_iff.mp h]; exact subset_closure rfl,
      fun O _ hO => ⟨{d}, rfl, Set.singleton_subset_iff.mpr hO⟩⟩
  have h_delta : ∀ {A : Set Y}, A ⊆ AH Y → delta A ⊆ AH Y := by
    intro A hA p hp
    by_cases hpA : p ∈ A
    · exact hA hpA
    · rcases hp with hpA' | ⟨E, hEA, hp_clE, hclE_sub⟩
      · exact absurd hpA' hpA
      · have hpE : p ∉ E := fun h => hpA (hEA h)
        have hdiff : closure E \ {p} = E := by
          ext x
          constructor
          · rintro ⟨hxK, hxp⟩
            rcases hclE_sub hxK with hxE | hx_eq
            · exact hxE
            · exact absurd hx_eq hxp
          · intro hxE
            exact ⟨subset_closure hxE, fun hxp => hpE (hxp ▸ hxE)⟩
        have hsub' : closure E \ {p} ⊆ AH Y := by rw [hdiff]; exact hEA.trans hA
        have hcl' : p ∈ closure (closure E \ {p}) := by rw [hdiff]; exact hp_clE
        exact ((Proj.L0254 Y hM3).2.2 (closure E) p isClosed_closure hsub' hcl').1
  have hsub : ∀ α : Ordinal.{0}, iterA Y α ⊆ AH Y := by
    intro α
    induction α using Ordinal.limitRecOn with
    | zero =>
      simpa [iterA] using h_iso
    | add_one β ih =>
      simpa [iterA] using h_delta ih
    | limit β hβ ih =>
      simp only [iterA, Ordinal.limitRecOn_limit _ _ _ _ hβ]
      exact Set.iUnion₂_subset fun γ hγ => ih γ hγ
  refine ⟨hsub, ?_⟩
  rintro ⟨α, hα⟩
  have hAH : AH Y = Set.univ := Set.eq_univ_of_univ_subset (hα ▸ hsub α)
  have hKH : KH Y = ∅ := by simp [KH, hAH]
  have h1 := (Proj.L0281 Y hM3).1
  exact h1.1.mpr (h1.2.mpr hKH)

end Proj
