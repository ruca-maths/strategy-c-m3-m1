import Proj.Statements.L0007
import Proj.Lemmas.L0003

/-!
# Proof of Lemma `L-0007` (Closed-Set Neighborhood Operator in `M₃` Spaces)

Formalizes ledger lemma `L-0007` (depends on: `Proj.L0003`).
-/

namespace Proj

/-- Ledger `L-0007`: Every M₃ topological space `X : Type` admits a closed-set
neighborhood operator `G : Set X → ℕ → Set X` satisfying (1)–(4). -/
theorem L0007 : L0007.Stmt := by
  intro X _ hM3
  have hT1 : T1Space X := hM3.1
  rcases L0003 X hM3 with ⟨S', hS'_prop, hS'_mono, hS'_inc⟩
  let G : Set X → ℕ → Set X := fun F n => (closure (S' Fᶜ n))ᶜ
  refine ⟨G, ?_, ?_, ?_, ?_⟩
  · intro F hF n
    have h_open : IsOpen (G F n) := isClosed_closure.isOpen_compl
    have h_eq2 : Fᶜ = ⋃ k : ℕ, closure (S' Fᶜ k) :=
      (hS'_prop Fᶜ hF.isOpen_compl).2.2
    have h_sub_succ : F ⊆ G F (n + 1) := by
      have h_cl_sub : closure (S' Fᶜ (n + 1)) ⊆ Fᶜ := by
        calc
          closure (S' Fᶜ (n + 1)) ⊆ ⋃ k : ℕ, closure (S' Fᶜ k) :=
            Set.subset_iUnion (fun k => closure (S' Fᶜ k)) (n + 1)
          _ = Fᶜ := h_eq2.symm
      simpa [G, compl_compl] using Set.compl_subset_compl.mpr h_cl_sub
    have h_anti : G F (n + 1) ⊆ G F n := by
      apply Set.compl_subset_compl.mpr
      exact closure_mono (hS'_inc Fᶜ hF.isOpen_compl n)
    exact ⟨h_open, h_sub_succ, h_anti⟩
  · intro F₁ F₂ hF₁ hF₂ h12 n
    apply Set.compl_subset_compl.mpr
    apply closure_mono
    exact hS'_mono F₂ᶜ F₁ᶜ hF₂.isOpen_compl hF₁.isOpen_compl (Set.compl_subset_compl.mpr h12) n
  · intro F hF
    rcases hS'_prop Fᶜ hF.isOpen_compl with ⟨h_open, h_eq1, h_eq2⟩
    have h_sub_G : F ⊆ ⋂ n : ℕ, G F n := by
      refine Set.subset_iInter fun n => ?_
      have h_cl_sub : closure (S' Fᶜ n) ⊆ Fᶜ := by
        calc
          closure (S' Fᶜ n) ⊆ ⋃ k : ℕ, closure (S' Fᶜ k) :=
            Set.subset_iUnion (fun k => closure (S' Fᶜ k)) n
          _ = Fᶜ := h_eq2.symm
      simpa [G, compl_compl] using Set.compl_subset_compl.mpr h_cl_sub
    have h_G_sub_cl : (⋂ n : ℕ, G F n) ⊆ ⋂ n : ℕ, closure (G F n) :=
      Set.iInter_mono fun _ => subset_closure
    have h_cl_sub_F : (⋂ n : ℕ, closure (G F n)) ⊆ F := by
      have h_each : ∀ n : ℕ, closure (G F n) ⊆ (S' Fᶜ n)ᶜ := fun n =>
        (h_open n).isClosed_compl.closure_subset_iff.mpr
          (Set.compl_subset_compl.mpr subset_closure)
      calc
        (⋂ n : ℕ, closure (G F n)) ⊆ ⋂ n : ℕ, (S' Fᶜ n)ᶜ := Set.iInter_mono h_each
        _ = (⋃ n : ℕ, S' Fᶜ n)ᶜ := (Set.compl_iUnion (fun n => S' Fᶜ n)).symm
        _ = (Fᶜ)ᶜ := by rw [← h_eq1]
        _ = F := compl_compl F
    exact ⟨Set.Subset.antisymm h_sub_G (h_G_sub_cl.trans h_cl_sub_F),
      Set.Subset.antisymm (h_sub_G.trans h_G_sub_cl) h_cl_sub_F⟩
  · intro F hF x hx
    rcases hS'_prop Fᶜ hF.isOpen_compl with ⟨h_open, h_eq1, _⟩
    have hx_compl : x ∈ ⋃ n : ℕ, S' Fᶜ n := by
      rw [← h_eq1]
      exact hx
    rcases Set.mem_iUnion.mp hx_compl with ⟨n, hxS⟩
    refine ⟨n, fun hx_cl => ?_⟩
    rcases mem_closure_iff.mp hx_cl (S' Fᶜ n) (h_open n) hxS with ⟨z, hzS, hzU⟩
    rcases Set.mem_iUnion₂.mp hzU with ⟨y, hyF, hzG⟩
    have h_sub_compl : Fᶜ ⊆ ({y} : Set X)ᶜ :=
      Set.compl_subset_compl.mpr (Set.singleton_subset_iff.mpr hyF)
    have hz_S_y : z ∈ S' {y}ᶜ n :=
      hS'_mono Fᶜ {y}ᶜ hF.isOpen_compl isClosed_singleton.isOpen_compl h_sub_compl n hzS
    exact hzG (subset_closure hz_S_y)

end Proj
