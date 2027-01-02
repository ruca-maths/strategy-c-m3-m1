import Proj.Statements.L0024

/-!
# Proof of Lemma `L-0024` (Collectionwise Normality of `M₃` Spaces)

Formalizes ledger lemma `L-0024` (self-contained, importing only
`Proj.Statements.L0024` to minimize `Proj.*` module dependencies).

The monotone normality operator from ledger lemma `L-0013` (together with the
parts of `L-0003` and `L-0007` it relies on) is inlined as a `private theorem`
inside this file.
-/

namespace Proj

/-- Inlined monotone normality operator from `L-0013` (with the required parts
of `L-0003` and `L-0007`). In fact `H` itself satisfies pairwise disjointness
`Disjoint (H C D) (H D C)` for all closed sets `C, D`. -/
private theorem L0024.aux_monotone_normal {X : Type} [TopologicalSpace X] (hM3 : IsM3 X) :
    ∃ H : Set X → Set X → Set X,
      (∀ C D : Set X, IsOpen (H C D)) ∧
      (∀ C D : Set X, IsClosed C → IsClosed D → Disjoint C D → C ⊆ H C D) ∧
      (∀ C D : Set X, IsClosed C → IsClosed D → Disjoint (H C D) (H D C)) ∧
      (∀ C D : Set X, IsClosed C → IsClosed D → Disjoint C D → closure (H C D) ⊆ Dᶜ) ∧
      (∀ C D C' D' : Set X, IsClosed C → IsClosed D → IsClosed C' → IsClosed D' →
        C ⊆ C' → D' ⊆ D → H C D ⊆ H C' D') := by
  rcases hM3 with ⟨_, S, hS1, hS2⟩
  -- Monotone stratification (from `L-0003`).
  let S' : Set X → ℕ → Set X := fun U n => ⋃ k ∈ Finset.range (n + 1), S U k
  have hS'_open : ∀ U : Set X, IsOpen U → ∀ n : ℕ, IsOpen (S' U n) := by
    intro U hU n
    exact isOpen_biUnion fun k _ => (hS1 U hU).1 k
  have hS'_eq1 : ∀ U : Set X, IsOpen U → U = ⋃ n : ℕ, S' U n := by
    intro U hU
    have h_eq1 := (hS1 U hU).2.1
    apply Set.Subset.antisymm
    · calc
        U = ⋃ n : ℕ, S U n := h_eq1
        _ ⊆ ⋃ n : ℕ, S' U n :=
          Set.iUnion_mono fun n =>
            Set.subset_biUnion_of_mem (u := fun k => S U k)
              (Finset.mem_range.mpr (Nat.lt_succ_self n))
    · refine Set.iUnion_subset fun n => Set.iUnion₂_subset fun k _ => ?_
      calc
        S U k ⊆ ⋃ m : ℕ, S U m := Set.subset_iUnion (fun m => S U m) k
        _ = U := h_eq1.symm
  have hS'_eq2 : ∀ U : Set X, IsOpen U → U = ⋃ n : ℕ, closure (S' U n) := by
    intro U hU
    have h_eq2 := (hS1 U hU).2.2
    apply Set.Subset.antisymm
    · calc
        U = ⋃ n : ℕ, closure (S U n) := h_eq2
        _ ⊆ ⋃ n : ℕ, closure (S' U n) :=
          Set.iUnion_mono fun n => closure_mono <|
            Set.subset_biUnion_of_mem (u := fun k => S U k)
              (Finset.mem_range.mpr (Nat.lt_succ_self n))
    · refine Set.iUnion_subset fun n => ?_
      have h_closed : IsClosed (⋃ k ∈ Finset.range (n + 1), closure (S U k)) :=
        (Finset.range (n + 1)).finite_toSet.isClosed_biUnion fun _ _ => isClosed_closure
      have h_sub_closed : S' U n ⊆ ⋃ k ∈ Finset.range (n + 1), closure (S U k) :=
        Set.iUnion₂_mono fun k _ => subset_closure
      refine (h_closed.closure_subset_iff.mpr h_sub_closed).trans ?_
      refine Set.iUnion₂_subset fun k _ => ?_
      calc
        closure (S U k) ⊆ ⋃ m : ℕ, closure (S U m) :=
          Set.subset_iUnion (fun m => closure (S U m)) k
        _ = U := h_eq2.symm
  have hS'_mono : ∀ U V : Set X, IsOpen U → IsOpen V → U ⊆ V →
      ∀ n : ℕ, S' U n ⊆ S' V n := by
    intro U V hU hV hUV n
    exact Set.iUnion₂_mono fun k _ => hS2 U V hU hV hUV k
  have hS'_inc : ∀ U : Set X, IsOpen U → ∀ n : ℕ, S' U n ⊆ S' U (n + 1) := by
    intro U _ n
    exact Set.biUnion_subset_biUnion_left (Finset.range_mono (Nat.le_succ (n + 1)))
  -- Closed-set neighborhood operator (from `L-0007`).
  let G : Set X → ℕ → Set X := fun F n => (closure (S' Fᶜ n))ᶜ
  have hG_open : ∀ F : Set X, ∀ n : ℕ, IsOpen (G F n) :=
    fun _ _ => isClosed_closure.isOpen_compl
  have hG_sub : ∀ F : Set X, IsClosed F → ∀ n : ℕ, F ⊆ G F n := by
    intro F hF n
    have h_cl_sub : closure (S' Fᶜ n) ⊆ Fᶜ := by
      calc
        closure (S' Fᶜ n) ⊆ ⋃ k : ℕ, closure (S' Fᶜ k) :=
          Set.subset_iUnion (fun k => closure (S' Fᶜ k)) n
        _ = Fᶜ := (hS'_eq2 Fᶜ hF.isOpen_compl).symm
    simpa [G, compl_compl] using Set.compl_subset_compl.mpr h_cl_sub
  have hG_anti : ∀ F : Set X, IsClosed F → ∀ m n : ℕ, m ≤ n → G F n ⊆ G F m := by
    intro F hF m n hmn
    exact antitone_nat_of_succ_le
      (fun k => Set.compl_subset_compl.mpr (closure_mono (hS'_inc Fᶜ hF.isOpen_compl k))) hmn
  have hG_mono : ∀ F₁ F₂ : Set X, IsClosed F₁ → IsClosed F₂ → F₁ ⊆ F₂ →
      ∀ n : ℕ, G F₁ n ⊆ G F₂ n := by
    intro F₁ F₂ hF₁ hF₂ h12 n
    exact Set.compl_subset_compl.mpr <| closure_mono <|
      hS'_mono F₂ᶜ F₁ᶜ hF₂.isOpen_compl hF₁.isOpen_compl (Set.compl_subset_compl.mpr h12) n
  have hG_inter_cl : ∀ F : Set X, IsClosed F → (⋂ n : ℕ, closure (G F n)) ⊆ F := by
    intro F hF
    have h_each : ∀ n : ℕ, closure (G F n) ⊆ (S' Fᶜ n)ᶜ := fun n =>
      (hS'_open Fᶜ hF.isOpen_compl n).isClosed_compl.closure_subset_iff.mpr
        (Set.compl_subset_compl.mpr subset_closure)
    calc
      (⋂ n : ℕ, closure (G F n)) ⊆ ⋂ n : ℕ, (S' Fᶜ n)ᶜ := Set.iInter_mono h_each
      _ = (⋃ n : ℕ, S' Fᶜ n)ᶜ := (Set.compl_iUnion (fun n => S' Fᶜ n)).symm
      _ = (Fᶜ)ᶜ := by rw [← hS'_eq1 Fᶜ hF.isOpen_compl]
      _ = F := compl_compl F
  -- Monotone normality operator (from `L-0013`).
  let H : Set X → Set X → Set X := fun C D => ⋃ n : ℕ, G C n \ closure (G D n)
  have hH_open : ∀ C D : Set X, IsOpen (H C D) := by
    intro C D
    exact isOpen_iUnion fun n => (hG_open C n).inter isClosed_closure.isOpen_compl
  have hH_sub : ∀ C D : Set X, IsClosed C → IsClosed D → Disjoint C D → C ⊆ H C D := by
    intro C D hC hD hCD x hxC
    have hxD : x ∉ D := Set.disjoint_left.mp hCD hxC
    have hx_inter : x ∉ ⋂ n : ℕ, closure (G D n) :=
      fun hx => hxD (hG_inter_cl D hD hx)
    simp only [Set.mem_iInter, not_forall] at hx_inter
    rcases hx_inter with ⟨n, hxn⟩
    exact Set.mem_iUnion.mpr ⟨n, hG_sub C hC n hxC, hxn⟩
  have hH_disj : ∀ C D : Set X, IsClosed C → IsClosed D → Disjoint (H C D) (H D C) := by
    intro C D hC hD
    rw [Set.disjoint_left]
    intro y hy1 hy2
    rcases Set.mem_iUnion.mp hy1 with ⟨n, hyCn, hyDn⟩
    rcases Set.mem_iUnion.mp hy2 with ⟨m, hyDm, hyCm⟩
    rcases le_total n m with hnm | hmn
    · exact hyDn (subset_closure (hG_anti D hD n m hnm hyDm))
    · exact hyCm (subset_closure (hG_anti C hC m n hmn hyCn))
  have hH_cl : ∀ C D : Set X, IsClosed C → IsClosed D → Disjoint C D →
      closure (H C D) ⊆ Dᶜ := by
    intro C D hC hD hCD
    have h_sub_compl : H C D ⊆ (H D C)ᶜ := (hH_disj C D hC hD).subset_compl_right
    have h_cl_sub : closure (H C D) ⊆ (H D C)ᶜ :=
      (hH_open D C).isClosed_compl.closure_subset_iff.mpr h_sub_compl
    exact h_cl_sub.trans (Set.compl_subset_compl.mpr (hH_sub D C hD hC hCD.symm))
  have hH_mono : ∀ C D C' D' : Set X, IsClosed C → IsClosed D → IsClosed C' → IsClosed D' →
      C ⊆ C' → D' ⊆ D → H C D ⊆ H C' D' := by
    intro C D C' D' hC hD hC' hD' hCC' hD'D
    refine Set.iUnion_mono fun n => Set.sdiff_subset_sdiff ?_ ?_
    · exact hG_mono C C' hC hC' hCC' n
    · exact closure_mono (hG_mono D' D hD' hD hD'D n)
  exact ⟨H, hH_open, hH_sub, hH_disj, hH_cl, hH_mono⟩

/-- Ledger `L-0024`: Every M₃ topological space `X : Type` is collectionwise
normal. -/
theorem L0024 : L0024.Stmt := by
  intro X _ hM3 A F W hF_cl hF_disc hW_open hFW
  rcases L0024.aux_monotone_normal hM3 with
    ⟨H, hH_open, hH_sub, hH_disj, hH_cl, hH_mono⟩
  -- Step 2: Unions of subfamilies of a discrete closed family are closed.
  let K : Set A → Set X := fun B => ⋃ α ∈ B, F α
  have hK_cl : ∀ B : Set A, IsClosed (K B) := by
    intro B
    rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
    intro z hz
    rcases hF_disc z with ⟨O, hO_open, hzO, hO_sub⟩
    by_cases hex : ∃ α ∈ B, (O ∩ F α).Nonempty
    · rcases hex with ⟨α₀, hα₀B, hne⟩
      refine ⟨O \ F α₀, ?_, hO_open.inter (hF_cl α₀).isOpen_compl, ?_⟩
      · intro y ⟨hyO, hy_not⟩ hyK
        rcases Set.mem_iUnion₂.mp hyK with ⟨α, _, hyF⟩
        have h_eq : α = α₀ := hO_sub ⟨y, hyO, hyF⟩ hne
        exact hy_not (h_eq ▸ hyF)
      · refine ⟨hzO, fun hzF => hz ?_⟩
        exact Set.mem_iUnion₂.mpr ⟨α₀, hα₀B, hzF⟩
    · refine ⟨O, ?_, hO_open, hzO⟩
      intro y hyO hyK
      rcases Set.mem_iUnion₂.mp hyK with ⟨α, hαB, hyF⟩
      exact hex ⟨α, hαB, y, hyO, hyF⟩
  -- Step 3: Each `F α` is disjoint from `K {α}ᶜ`.
  have hF_disj_K : ∀ α : A, Disjoint (F α) (K {α}ᶜ) := by
    intro α
    rw [Set.disjoint_left]
    intro z hzα hzK
    rcases Set.mem_iUnion₂.mp hzK with ⟨β, hβα, hzβ⟩
    rcases hF_disc z with ⟨O, _, hzO, hO_sub⟩
    exact hβα (hO_sub ⟨z, hzO, hzβ⟩ ⟨z, hzO, hzα⟩)
  -- Steps 4–5: Pairwise disjoint open neighborhoods `Vα α` with `F α ⊆ Vα α ⊆ W α`.
  let Vα : A → Set X := fun α => W α ∩ H (F α) (K {α}ᶜ)
  have hVα_open : ∀ α : A, IsOpen (Vα α) :=
    fun α => (hW_open α).inter (hH_open _ _)
  have hFVα : ∀ α : A, F α ⊆ Vα α :=
    fun α => Set.subset_inter (hFW α) (hH_sub _ _ (hF_cl α) (hK_cl _) (hF_disj_K α))
  have hVαW : ∀ α : A, Vα α ⊆ W α :=
    fun _ => Set.inter_subset_left
  have hVα_disj : ∀ α β : A, α ≠ β → Disjoint (Vα α) (Vα β) := by
    intro α β hαβ
    have hFβ_sub : F β ⊆ K {α}ᶜ :=
      Set.subset_biUnion_of_mem (u := F) (by exact hαβ.symm)
    have hFα_sub : F α ⊆ K {β}ᶜ :=
      Set.subset_biUnion_of_mem (u := F) (by exact hαβ)
    have h_mono : H (F β) (K {β}ᶜ) ⊆ H (K {α}ᶜ) (F α) :=
      hH_mono (F β) (K {β}ᶜ) (K {α}ᶜ) (F α)
        (hF_cl β) (hK_cl _) (hK_cl _) (hF_cl α) hFβ_sub hFα_sub
    have h_disj_H : Disjoint (H (F α) (K {α}ᶜ)) (H (K {α}ᶜ) (F α)) :=
      hH_disj (F α) (K {α}ᶜ) (hF_cl α) (hK_cl _)
    exact (h_disj_H.mono_right h_mono).mono Set.inter_subset_right Set.inter_subset_right
  -- Step 6: Shrink to a discrete open family via `G_set := H E Vᶜ`.
  let E : Set X := K Set.univ
  let V : Set X := ⋃ α : A, Vα α
  have hE_cl : IsClosed E := hK_cl Set.univ
  have hV_open : IsOpen V := isOpen_iUnion hVα_open
  have hEV : E ⊆ V := by
    refine Set.iUnion₂_subset fun α _ => (hFVα α).trans ?_
    exact Set.subset_iUnion Vα α
  have hEV_disj : Disjoint E Vᶜ := Set.disjoint_compl_right_iff_subset.mpr hEV
  let G_set : Set X := H E Vᶜ
  have hG_open : IsOpen G_set := hH_open E Vᶜ
  have hEG : E ⊆ G_set := hH_sub E Vᶜ hE_cl hV_open.isClosed_compl hEV_disj
  have hG_cl : closure G_set ⊆ V := by
    simpa [compl_compl] using hH_cl E Vᶜ hE_cl hV_open.isClosed_compl hEV_disj
  let U : A → Set X := fun α => Vα α ∩ G_set
  refine ⟨U, ?_, ?_, ?_⟩
  · intro α
    exact (hVα_open α).inter hG_open
  -- Step 7: Verify discreteness of `U`.
  · intro z
    by_cases hz : z ∈ V
    · rcases Set.mem_iUnion.mp hz with ⟨α₀, hzα₀⟩
      refine ⟨Vα α₀, hVα_open α₀, hzα₀, ?_⟩
      intro α hα β hβ
      have hα_eq : α = α₀ := by
        by_contra hne
        rcases hα with ⟨y, hy0, hyα, _⟩
        exact Set.disjoint_left.mp (hVα_disj α₀ α (Ne.symm hne)) hy0 hyα
      have hβ_eq : β = α₀ := by
        by_contra hne
        rcases hβ with ⟨y, hy0, hyβ, _⟩
        exact Set.disjoint_left.mp (hVα_disj α₀ β (Ne.symm hne)) hy0 hyβ
      exact hα_eq.trans hβ_eq.symm
    · refine ⟨(closure G_set)ᶜ, isClosed_closure.isOpen_compl, ?_, ?_⟩
      · exact fun hz_cl => hz (hG_cl hz_cl)
      · intro α hα
        rcases hα with ⟨y, hy_compl, _, hyG⟩
        exact (hy_compl (subset_closure hyG)).elim
  · intro α
    refine ⟨?_, ?_⟩
    · refine Set.subset_inter (hFVα α) ?_
      exact (Set.subset_biUnion_of_mem (u := F) (Set.mem_univ α)).trans hEG
    · exact Set.inter_subset_left.trans (hVαW α)

end Proj
