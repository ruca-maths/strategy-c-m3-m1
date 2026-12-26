import Proj.Statements.L0349
import Mathlib.SetTheory.Cardinal.Order
import Mathlib.Data.Nat.Pairing

/-!
# Proof of Lemma `L-0349`

Informal proof: `ledger/proofs/L-0349.md`. The `Proj.*` import closure is only
`Proj.Defs`, `Proj.Statements.L0188`, `Proj.Statements.L0349` and this file (to keep
the kernel replay within memory). Ledger dependencies are therefore inlined as
`private` lemmas:
- `L-0280`: `aux_ccp` (copy of the proof in `Proj/Lemmas/L0280.lean`).
- `L-0279`: `aux_cut`, with its helpers `aux_strat`, `aux_G`, `aux_monotone_normal`,
  `aux_cwn`, `aux_t3`, `aux_refine`, `aux_network` (copies of the proofs in
  `Proj/Lemmas/L0279.lean`).
-/

namespace Proj

private def L0349.IsDisc {X : Type} [TopologicalSpace X] (ℱ : Set (Set X)) : Prop :=
  (∀ F ∈ ℱ, IsClosed F) ∧
  (∀ z : X, ∃ O : Set X, IsOpen O ∧ z ∈ O ∧ Set.Subsingleton {F ∈ ℱ | (O ∩ F).Nonempty})

/-- Copy of ledger `L-0003` (`Proj/Lemmas/L0003.lean`): monotone stratification. -/
private theorem L0349.aux_strat (X : Type) [TopologicalSpace X] (hM3 : IsM3 X) :
    ∃ S' : Set X → ℕ → Set X,
      (∀ U : Set X, IsOpen U →
        (∀ n : ℕ, IsOpen (S' U n)) ∧
        U = (⋃ n : ℕ, S' U n) ∧
        U = (⋃ n : ℕ, closure (S' U n))) ∧
      (∀ U V : Set X, IsOpen U → IsOpen V → U ⊆ V → ∀ n : ℕ, S' U n ⊆ S' V n) ∧
      (∀ U : Set X, IsOpen U → ∀ n : ℕ, S' U n ⊆ S' U (n + 1)) := by
  obtain ⟨_, S, hS1, hS2⟩ := hM3
  let S' : Set X → ℕ → Set X := fun U n => ⋃ k ∈ Finset.range (n + 1), S U k
  refine ⟨S', ?_, ?_, ?_⟩
  · intro U hU
    rcases hS1 U hU with ⟨h_open, h_eq1, h_eq2⟩
    refine ⟨?_, ?_, ?_⟩
    · intro n
      exact isOpen_biUnion fun k _ => h_open k
    · apply Set.Subset.antisymm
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
    · apply Set.Subset.antisymm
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
  · intro U V hU hV hUV n
    exact Set.iUnion₂_mono fun k _ => hS2 U V hU hV hUV k
  · intro U _ n
    exact Set.biUnion_subset_biUnion_left (Finset.range_mono (Nat.le_succ (n + 1)))

/-- Copy of ledger `L-0007` (`Proj/Lemmas/L0007.lean`): closed-set neighborhood operator. -/
private theorem L0349.aux_G (X : Type) [TopologicalSpace X] (hM3 : IsM3 X) :
    ∃ G : Set X → ℕ → Set X,
      (∀ (F : Set X) (n : ℕ), IsOpen (G F n)) ∧
      (∀ F : Set X, IsClosed F → ∀ n : ℕ,
        IsOpen (G F n) ∧ F ⊆ G F (n + 1) ∧ G F (n + 1) ⊆ G F n) ∧
      (∀ F₁ F₂ : Set X, IsClosed F₁ → IsClosed F₂ → F₁ ⊆ F₂ →
        ∀ n : ℕ, G F₁ n ⊆ G F₂ n) ∧
      (∀ F : Set X, IsClosed F →
        F = (⋂ n : ℕ, G F n) ∧
        F = (⋂ n : ℕ, closure (G F n))) ∧
      (∀ F : Set X, IsClosed F → ∀ x : X, x ∉ F →
        ∃ n : ℕ, x ∉ closure (⋃ y ∈ F, G {y} n)) := by
  have hT1 : T1Space X := hM3.1
  rcases L0349.aux_strat X hM3 with ⟨S', hS'_prop, hS'_mono, hS'_inc⟩
  let G : Set X → ℕ → Set X := fun F n => (closure (S' Fᶜ n))ᶜ
  refine ⟨G, fun _ _ => isClosed_closure.isOpen_compl, ?_, ?_, ?_, ?_⟩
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

/-- Monotone normality operator (copy of the helper in `Proj/Lemmas/L0024.lean`). -/
private theorem L0349.aux_monotone_normal {X : Type} [TopologicalSpace X] (hM3 : IsM3 X) :
    ∃ H : Set X → Set X → Set X,
      (∀ C D : Set X, IsOpen (H C D)) ∧
      (∀ C D : Set X, IsClosed C → IsClosed D → Disjoint C D → C ⊆ H C D) ∧
      (∀ C D : Set X, IsClosed C → IsClosed D → Disjoint (H C D) (H D C)) ∧
      (∀ C D : Set X, IsClosed C → IsClosed D → Disjoint C D → closure (H C D) ⊆ Dᶜ) ∧
      (∀ C D C' D' : Set X, IsClosed C → IsClosed D → IsClosed C' → IsClosed D' →
        C ⊆ C' → D' ⊆ D → H C D ⊆ H C' D') := by
  obtain ⟨G, hG_open, hG1, hG_mono, hG3, _⟩ := L0349.aux_G X hM3
  have hG_sub : ∀ F : Set X, IsClosed F → ∀ n : ℕ, F ⊆ G F n :=
    fun F hF n => (hG1 F hF n).2.1.trans (hG1 F hF n).2.2
  have hG_anti : ∀ F : Set X, IsClosed F → ∀ m n : ℕ, m ≤ n → G F n ⊆ G F m :=
    fun F hF m n hmn => antitone_nat_of_succ_le (f := fun k => G F k)
      (fun k => (hG1 F hF k).2.2) hmn
  have hG_inter_cl : ∀ F : Set X, IsClosed F → (⋂ n : ℕ, closure (G F n)) ⊆ F :=
    fun F hF => (hG3 F hF).2.symm.subset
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

/-- Copy of ledger `L-0024` (`Proj/Lemmas/L0024.lean`): collectionwise normality. -/
private theorem L0349.aux_cwn (X : Type) [TopologicalSpace X] (hM3 : IsM3 X) :
    ∀ (A : Type) (F W : A → Set X),
      (∀ α : A, IsClosed (F α)) →
      (∀ z : X, ∃ O : Set X, IsOpen O ∧ z ∈ O ∧ {α : A | (O ∩ F α).Nonempty}.Subsingleton) →
      (∀ α : A, IsOpen (W α)) →
      (∀ α : A, F α ⊆ W α) →
      ∃ U : A → Set X,
        (∀ α : A, IsOpen (U α)) ∧
        (∀ z : X, ∃ O' : Set X, IsOpen O' ∧ z ∈ O' ∧ {α : A | (O' ∩ U α).Nonempty}.Subsingleton) ∧
        (∀ α : A, F α ⊆ U α ∧ U α ⊆ W α) := by
  intro A F W hF_cl hF_disc hW_open hFW
  rcases L0349.aux_monotone_normal hM3 with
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

private theorem L0349.aux_t3 (X : Type) [TopologicalSpace X] (hM3 : IsM3 X) :
    T1Space X ∧ RegularSpace X := by
  revert hM3
  intro ⟨hT1, S, hS_open, _⟩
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

private theorem L0349.aux_refine (X : Type) [TopologicalSpace X] (hM3 : IsM3 X)
    (𝒲 : Set (Set X)) (hW_open : ∀ W ∈ 𝒲, IsOpen W) (hW_cover : ⋃₀ 𝒲 = Set.univ) :
    ∃ ℱseq : ℕ → Set (Set X),
      (∀ n : ℕ, L0349.IsDisc (ℱseq n)) ∧
      (⋃ n : ℕ, ⋃₀ ℱseq n) = Set.univ ∧
      (∀ n : ℕ, ∀ F ∈ ℱseq n, ∃ W ∈ 𝒲, F ⊆ W) := by
  obtain ⟨S', hS_props, hS_mono, _⟩ := L0349.aux_strat X hM3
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

private theorem L0349.aux_network (X : Type) [TopologicalSpace X] (hM3 : IsM3 X) :
    ∃ 𝒩seq : ℕ → Set (Set X),
      (∀ r : ℕ, L0349.IsDisc (𝒩seq r)) ∧
      (∀ p : X, ∀ U : Set X, IsOpen U → p ∈ U →
        ∃ r : ℕ, ∃ D ∈ 𝒩seq r, p ∈ D ∧ D ⊆ U) := by
  obtain ⟨hT1, hReg⟩ := L0349.aux_t3 X hM3
  have : T1Space X := hT1
  have : RegularSpace X := hReg
  obtain ⟨G, _, hG1, _, _, hG4⟩ := L0349.aux_G X hM3
  let g : ℕ → X → Set X := fun n x => G {x} n
  have hg_open : ∀ n : ℕ, ∀ x : X, IsOpen (g n x) :=
    fun n x => (hG1 {x} isClosed_singleton n).1
  have hg_mem : ∀ n : ℕ, ∀ x : X, x ∈ g n x := fun n x =>
    (hG1 {x} isClosed_singleton n).2.2 ((hG1 {x} isClosed_singleton n).2.1 rfl)
  have hg_anti : ∀ x : X, ∀ {m n : ℕ}, n ≤ m → g m x ⊆ g n x := by
    intro x m n hnm
    induction hnm with
    | refl => exact Set.Subset.rfl
    | @step k _ ih => exact (hG1 {x} isClosed_singleton k).2.2.trans ih
  have hC : ∀ (p : X) (y x : ℕ → X),
      (∀ n : ℕ, p ∈ g n (y n) ∧ y n ∈ g n (x n)) →
      Filter.Tendsto x Filter.atTop (nhds p) := by
    intro p y x hyx
    rw [tendsto_nhds]
    intro W hW_open hpW
    rw [Filter.mem_atTop_sets]
    let F : Set X := Wᶜ
    have hF_closed : IsClosed F := hW_open.isClosed_compl
    have hpF : p ∉ F := fun h => h hpW
    obtain ⟨N, hN⟩ := hG4 F hF_closed p hpF
    let H : Set X := closure (⋃ z ∈ F, G {z} N)
    have hH_closed : IsClosed H := isClosed_closure
    obtain ⟨M, hM⟩ := hG4 H hH_closed p hN
    refine ⟨max N M, fun n hn => ?_⟩
    by_contra hxnW
    have hxnF : x n ∈ F := hxnW
    have hyn_mem : y n ∈ g N (x n) :=
      hg_anti (x n) (le_trans (le_max_left N M) hn) (hyx n).2
    have hynH : y n ∈ H :=
      subset_closure (Set.mem_biUnion hxnF hyn_mem)
    have hp_mem : p ∈ g M (y n) :=
      hg_anti (y n) (le_trans (le_max_right N M) hn) (hyx n).1
    exact hM (subset_closure (Set.mem_biUnion hynH hp_mem))
  have hB : ∀ (p : X) (x : ℕ → X),
      (∀ n : ℕ, p ∈ g n (x n)) →
      Filter.Tendsto x Filter.atTop (nhds p) := by
    intro p x hpx
    exact hC p x x (fun n => ⟨hpx n, hg_mem n (x n)⟩)
  let 𝒲 : ℕ → Set (Set X) := fun m => Set.range (g m)
  have hL23 : ∀ m : ℕ, ∃ ℱseq : ℕ → Set (Set X),
      (∀ k : ℕ, L0349.IsDisc (ℱseq k)) ∧
      (⋃ k : ℕ, ⋃₀ ℱseq k) = Set.univ ∧
      (∀ k : ℕ, ∀ F ∈ ℱseq k, ∃ W ∈ 𝒲 m, F ⊆ W) := by
    intro m
    refine L0349.aux_refine X hM3 (𝒲 m) ?_ ?_
    · rintro W ⟨y, rfl⟩
      exact hg_open m y
    · exact Set.eq_univ_iff_forall.mpr fun x => ⟨g m x, ⟨x, rfl⟩, hg_mem m x⟩
  choose ℱseq hℱ_disc hℱ_cover hℱ_ref using hL23
  have h_rep : ∀ (m k : ℕ) (F : Set X), F ∈ ℱseq m k → ∃ y : X, F ⊆ g m y := by
    intro m k F hF
    obtain ⟨W, ⟨y, rfl⟩, hFW⟩ := hℱ_ref m k F hF
    exact ⟨y, hFW⟩
  let D_of : ∀ (n m k : ℕ) (F : Set X), F ∈ ℱseq m k → Set X :=
    fun n m k F hF => closure (F ∩ {x : X | Classical.choose (h_rep m k F hF) ∈ g n x})
  let 𝒩tilde : ℕ → ℕ → ℕ → Set (Set X) :=
    fun n m k => {D | ∃ (F : Set X) (hF : F ∈ ℱseq m k), D = D_of n m k F hF ∧ D.Nonempty}
  let 𝒩seq : ℕ → Set (Set X) := fun r =>
    let p1 := Nat.unpair r
    let p2 := Nat.unpair p1.1
    𝒩tilde p2.1 p2.2 p1.2
  refine ⟨𝒩seq, ?_, ?_⟩
  · intro r
    dsimp only [𝒩seq]
    set p1 := Nat.unpair r
    set p2 := Nat.unpair p1.1
    refine ⟨?_, ?_⟩
    · rintro D ⟨F, hF, rfl, _⟩
      exact isClosed_closure
    · intro z
      obtain ⟨O, hO_open, hzO, hO_sub⟩ := (hℱ_disc p2.2 p1.2).2 z
      refine ⟨O, hO_open, hzO, ?_⟩
      rintro D₁ ⟨⟨F₁, hF₁, rfl, _⟩, ⟨w₁, hw₁O, hw₁D⟩⟩
        D₂ ⟨⟨F₂, hF₂, rfl, _⟩, ⟨w₂, hw₂O, hw₂D⟩⟩
      have hD₁_sub : D_of p2.1 p2.2 p1.2 F₁ hF₁ ⊆ F₁ :=
        closure_minimal Set.inter_subset_left ((hℱ_disc p2.2 p1.2).1 F₁ hF₁)
      have hD₂_sub : D_of p2.1 p2.2 p1.2 F₂ hF₂ ⊆ F₂ :=
        closure_minimal Set.inter_subset_left ((hℱ_disc p2.2 p1.2).1 F₂ hF₂)
      have hF_eq : F₁ = F₂ :=
        hO_sub ⟨hF₁, ⟨w₁, hw₁O, hD₁_sub hw₁D⟩⟩ ⟨hF₂, ⟨w₂, hw₂O, hD₂_sub hw₂D⟩⟩
      subst hF_eq
      rfl
  · intro p U hU_open hpU
    have hdisj : Disjoint (nhdsSet Uᶜ) (nhds p) :=
      hReg.regular hU_open.isClosed_compl (fun h => h hpU)
    obtain ⟨s, hs, t, ht, hst⟩ := Filter.disjoint_iff.mp hdisj
    obtain ⟨V, hVt, hV_open, hpV⟩ := mem_nhds_iff.mp ht
    have hUc_int : Uᶜ ⊆ interior s := subset_interior_iff_mem_nhdsSet.mpr hs
    have hclV_sub_U : closure V ⊆ U := by
      have hV_sub_compl : V ⊆ (interior s)ᶜ := fun x hxV hxs =>
        Set.disjoint_left.mp hst (interior_subset hxs) (hVt hxV)
      have hclV_sub_compl : closure V ⊆ (interior s)ᶜ :=
        closure_minimal hV_sub_compl isOpen_interior.isClosed_compl
      intro x hxclV
      by_contra hxU
      exact hclV_sub_compl hxclV (hUc_int hxU)
    have h_cover_p : ∀ m : ℕ, ∃ k : ℕ, ∃ F ∈ ℱseq m k, p ∈ F := by
      intro m
      have hp_univ : p ∈ ⋃ k : ℕ, ⋃₀ ℱseq m k := (hℱ_cover m).symm ▸ Set.mem_univ p
      obtain ⟨k, hk⟩ := Set.mem_iUnion.mp hp_univ
      obtain ⟨F, hF, hpF⟩ := Set.mem_sUnion.mp hk
      exact ⟨k, F, hF, hpF⟩
    choose k_seq F_seq hF_mem hpF_seq using h_cover_p
    let y_seq : ℕ → X := fun m => Classical.choose (h_rep m (k_seq m) (F_seq m) (hF_mem m))
    have hpy_seq : ∀ m : ℕ, p ∈ g m (y_seq m) := fun m =>
      Classical.choose_spec (h_rep m (k_seq m) (F_seq m) (hF_mem m)) (hpF_seq m)
    have hy_tendsto : Filter.Tendsto y_seq Filter.atTop (nhds p) := hB p y_seq hpy_seq
    have hm_exists : ∀ n : ℕ, ∃ m : ℕ, n ≤ m ∧ y_seq m ∈ g n p := by
      intro n
      have h_ev : ∀ᶠ m in Filter.atTop, y_seq m ∈ g n p :=
        (tendsto_nhds.mp hy_tendsto) (g n p) (hg_open n p) (hg_mem n p)
      obtain ⟨N, hN⟩ := Filter.eventually_atTop.mp h_ev
      exact ⟨max n N, le_max_left n N, hN (max n N) (le_max_right n N)⟩
    choose m_seq hm_ge hym_mem using hm_exists
    let D_seq : ℕ → Set X :=
      fun n => D_of n (m_seq n) (k_seq (m_seq n)) (F_seq (m_seq n)) (hF_mem (m_seq n))
    have hpD : ∀ n : ℕ, p ∈ D_seq n := fun n =>
      subset_closure ⟨hpF_seq (m_seq n), hym_mem n⟩
    have hD_mem_tilde : ∀ n : ℕ, D_seq n ∈ 𝒩tilde n (m_seq n) (k_seq (m_seq n)) := fun n =>
      ⟨F_seq (m_seq n), hF_mem (m_seq n), rfl, ⟨p, hpD n⟩⟩
    have h_exists_sub : ∃ n : ℕ, D_seq n ⊆ U := by
      by_contra h_all
      push Not at h_all
      have hx_exists : ∀ n : ℕ, ∃ x : X,
          x ∈ F_seq (m_seq n) ∧ y_seq (m_seq n) ∈ g n x ∧ x ∉ V := by
        intro n
        by_contra h_none
        push Not at h_none
        have h_sub_V : F_seq (m_seq n) ∩ {x : X | y_seq (m_seq n) ∈ g n x} ⊆ V :=
          fun x ⟨hx1, hx2⟩ => h_none x hx1 hx2
        exact h_all n ((closure_mono h_sub_V).trans hclV_sub_U)
      choose x_seq hxF hxy hxV using hx_exists
      have hx_tendsto : Filter.Tendsto x_seq Filter.atTop (nhds p) := by
        refine hC p (fun n => y_seq (m_seq n)) x_seq (fun n => ⟨?_, hxy n⟩)
        exact hg_anti (y_seq (m_seq n)) (hm_ge n) (hpy_seq (m_seq n))
      have h_ev : ∀ᶠ n in Filter.atTop, x_seq n ∈ V :=
        (tendsto_nhds.mp hx_tendsto) V hV_open hpV
      obtain ⟨N, hN⟩ := Filter.eventually_atTop.mp h_ev
      exact hxV N (hN N le_rfl)
    obtain ⟨n, hnU⟩ := h_exists_sub
    refine ⟨Nat.pair (Nat.pair n (m_seq n)) (k_seq (m_seq n)), D_seq n, ?_, hpD n, hnU⟩
    dsimp only [𝒩seq]
    rw [Nat.unpair_pair, Nat.unpair_pair]
    exact hD_mem_tilde n

/-- Copy of ledger `L-0279` (`Proj/Lemmas/L0279.lean`): cutting a closure-preserving
family of open sets by an open `E`. -/
private theorem L0349.aux_cut :
  ∀ (X : Type) [TopologicalSpace X], IsM3 X →
    ∀ 𝒞 : Set (Set X), (∀ C ∈ 𝒞, IsOpen C) → IsClosurePreserving 𝒞 →
      ∀ (p : X) (G : Set X), IsOpen G → p ∈ G →
        ∃ E : Set X, IsOpen E ∧ p ∈ E ∧ E ⊆ G ∧
          (∀ C ∈ 𝒞, closure C ∩ closure E = closure (C ∩ E)) ∧
          (∀ D ∈ (fun C => C ∩ E) '' 𝒞, IsOpen D) ∧
          IsClosurePreserving ((fun C => C ∩ E) '' 𝒞) := by
  intro X _ hM3 𝒞 h𝒞o h𝒞cp p G hGo hpG
  obtain ⟨_, hReg⟩ := L0349.aux_t3 X hM3
  have : T1Space X := hM3.1
  obtain ⟨Gop, _, hG1, _, _, hG4⟩ := L0349.aux_G X hM3
  let g : ℕ → X → Set X := fun n x => Gop {x} n
  have hg_mem : ∀ n x, x ∈ g n x := fun n x =>
    (hG1 {x} isClosed_singleton n).2.2 ((hG1 {x} isClosed_singleton n).2.1 rfl)
  have hg_open : ∀ n x, IsOpen (g n x) := fun n x => (hG1 {x} isClosed_singleton n).1
  have hg_anti : ∀ x {m n : ℕ}, n ≤ m → g m x ⊆ g n x := by
    intro x m n hnm
    exact antitone_nat_of_succ_le (f := fun k => g k x)
      (fun k => (hG1 {x} isClosed_singleton k).2.2) hnm
  -- (E2): neighborhoods `Nb a`
  let Nb : X → Set X := fun a => (⋃ C ∈ {C ∈ 𝒞 | a ∉ closure C}, closure C)ᶜ
  have hNb_open : ∀ a, IsOpen (Nb a) := by
    intro a
    have h := h𝒞cp {C ∈ 𝒞 | a ∉ closure C} (fun C hC => hC.1)
    exact (h ▸ isClosed_closure :
      IsClosed (⋃ C ∈ {C ∈ 𝒞 | a ∉ closure C}, closure C)).isOpen_compl
  have hNb_mem : ∀ a, a ∈ Nb a := by
    intro a ha
    obtain ⟨C, hC, haC⟩ := Set.mem_iUnion₂.mp ha
    exact hC.2 haC
  have hNb : ∀ a y, y ∈ Nb a → ∀ C ∈ 𝒞, y ∈ closure C → a ∈ closure C := by
    intro a y hy C hC hyC
    by_contra h
    exact hy (Set.mem_iUnion₂.mpr ⟨C, ⟨hC, h⟩, hyC⟩)
  -- regular shrinking
  have hshr : ∀ (a : X) (W : Set X), ∃ V : Set X,
      IsOpen W → a ∈ W → IsOpen V ∧ a ∈ V ∧ closure V ⊆ W := by
    intro a W
    by_cases h : IsOpen W ∧ a ∈ W
    · obtain ⟨t, ht, htc, htW⟩ := exists_mem_nhds_isClosed_subset (h.1.mem_nhds h.2)
      refine ⟨interior t, fun _ _ => ⟨isOpen_interior, mem_interior_iff_mem_nhds.mpr ht, ?_⟩⟩
      exact (closure_minimal interior_subset htc).trans htW
    · exact ⟨∅, fun h1 h2 => (h ⟨h1, h2⟩).elim⟩
  choose Vf hVf using hshr
  -- network and the sets `S D`
  obtain ⟨N, hNdisc, hNnet⟩ := L0349.aux_network X hM3
  let S : Set X → Set X := fun D =>
    {y | y ∈ D ∧ ∀ z ∈ D, ∀ C ∈ 𝒞, z ∈ closure C → y ∈ closure C}
  have hS : ∀ x (O : Set X), IsOpen O → x ∈ O → ∃ r, ∃ D ∈ N r, x ∈ S D ∧ S D ⊆ O ∧
      ∀ C ∈ 𝒞, x ∈ closure C → S D ⊆ closure C := by
    intro x O hO hxO
    obtain ⟨r, D, hD, hxD, hDsub⟩ :=
      hNnet x (O ∩ Nb x) (hO.inter (hNb_open x)) ⟨hxO, hNb_mem x⟩
    refine ⟨r, D, hD, ⟨hxD, ?_⟩, fun y hy => (hDsub hy.1).1, ?_⟩
    · intro z hz C hC hzC
      exact hNb x z (hDsub hz).2 C hC hzC
    · intro C hC hxC y hy
      exact hy.2 x hxD C hC hxC
  -- the discrete families of chosen points
  let Idx : ℕ → Set X → Type := fun r K => {D : Set X // D ∈ N r ∧ (S D ∩ K).Nonempty}
  let pt : ∀ r K, Idx r K → X := fun r K α => α.2.2.choose
  have hpt : ∀ r K (α : Idx r K), pt r K α ∈ S α.1 ∩ K := fun r K α => α.2.2.choose_spec
  have hexp : ∀ r K, ∃ U : Idx r K → Set X,
      (∀ α, IsOpen (U α)) ∧
      (∀ z : X, ∃ O : Set X, IsOpen O ∧ z ∈ O ∧ {α | (O ∩ U α).Nonempty}.Subsingleton) ∧
      (∀ α, pt r K α ∈ U α) := by
    intro r K
    have hdisc : ∀ z : X, ∃ O : Set X, IsOpen O ∧ z ∈ O ∧
        {α : Idx r K | (O ∩ {pt r K α}).Nonempty}.Subsingleton := by
      intro z
      obtain ⟨O, hO, hzO, hsub⟩ := (hNdisc r).2 z
      refine ⟨O, hO, hzO, ?_⟩
      have key : ∀ α : Idx r K, (O ∩ {pt r K α}).Nonempty →
          α.1 ∈ {F ∈ N r | (O ∩ F).Nonempty} := by
        rintro α ⟨y, hyO, hy⟩
        rw [Set.mem_singleton_iff] at hy
        subst hy
        exact ⟨α.2.1, _, hyO, (hpt r K α).1.1⟩
      intro α hα β hβ
      exact Subtype.ext (hsub (key α hα) (key β hβ))
    obtain ⟨U, hUo, hUd, hUs⟩ := L0349.aux_cwn X hM3 (Idx r K) (fun α => {pt r K α})
      (fun _ => Set.univ) (fun _ => isClosed_singleton) hdisc (fun _ => isOpen_univ)
      (fun _ => Set.subset_univ _)
    exact ⟨U, hUo, hUd, fun α => (hUs α).1 rfl⟩
  choose Uf hUo hUd hUm using hexp
  -- the tree
  let Node : Type := {ν : ℕ × X × Set X // IsOpen ν.2.2 ∧ ν.2.1 ∈ ν.2.2}
  let V : Node → Set X := fun ν => Vf ν.1.2.1 ν.1.2.2
  have hV : ∀ ν : Node, IsOpen (V ν) ∧ ν.1.2.1 ∈ V ν ∧ closure (V ν) ⊆ ν.1.2.2 :=
    fun ν => hVf _ _ ν.2.1 ν.2.2
  let K : Node → Set X := fun ν => closure (V ν) \ V ν
  have hK : ∀ ν, IsClosed (K ν) := fun ν => isClosed_closure.sdiff (hV ν).1
  have hch : ∀ (ν : Node) (r : ℕ) (α : Idx r (K ν)), ∃ W : Set X,
      IsOpen W ∧ pt r (K ν) α ∈ W ∧
        closure W ⊆ Uf r (K ν) α ∩ Nb (pt r (K ν) α) ∩ g (r + ν.1.1 + 1) (pt r (K ν) α) ∩
          ν.1.2.2 := by
    intro ν r α
    have haW : pt r (K ν) α ∈ ν.1.2.2 := (hV ν).2.2 (hpt r (K ν) α).2.1
    have hO : IsOpen (Uf r (K ν) α ∩ Nb (pt r (K ν) α) ∩ g (r + ν.1.1 + 1) (pt r (K ν) α) ∩
        ν.1.2.2) := (((hUo _ _ α).inter (hNb_open _)).inter (hg_open _ _)).inter ν.2.1
    have hmem : pt r (K ν) α ∈ Uf r (K ν) α ∩ Nb (pt r (K ν) α) ∩
        g (r + ν.1.1 + 1) (pt r (K ν) α) ∩ ν.1.2.2 :=
      ⟨⟨⟨hUm _ _ α, hNb_mem _⟩, hg_mem _ _⟩, haW⟩
    obtain ⟨t, ht, htc, htW⟩ := exists_mem_nhds_isClosed_subset (hO.mem_nhds hmem)
    exact ⟨interior t, isOpen_interior, mem_interior_iff_mem_nhds.mpr ht,
      (closure_minimal interior_subset htc).trans htW⟩
  choose Wc hWco hWcm hWcc using hch
  let child : (ν : Node) → (r : ℕ) → Idx r (K ν) → Node := fun ν r α =>
    ⟨(ν.1.1 + 1, pt r (K ν) α, Wc ν r α), hWco ν r α, hWcm ν r α⟩
  let Desc : Node → Node → Prop :=
    Relation.ReflTransGen (fun ν μ : Node => ∃ r α, μ = child ν r α)
  let Et : Node → Set X := fun ν => ⋃ μ ∈ {μ | Desc ν μ}, V μ
  have hVEt : ∀ ν μ, Desc ν μ → V μ ⊆ Et ν := fun ν μ h =>
    Set.subset_biUnion_of_mem (u := V) (s := {μ | Desc ν μ}) h
  have hsnoc : ∀ ν μ r α, Desc ν μ → Desc ν (child μ r α) := fun ν μ r α h =>
    Relation.ReflTransGen.tail h ⟨r, α, rfl⟩
  have hEto : ∀ ν, IsOpen (Et ν) := fun ν => isOpen_biUnion fun μ _ => (hV μ).1
  have hWsub : ∀ ν μ, Desc ν μ → μ.1.2.2 ⊆ ν.1.2.2 := by
    intro ν μ h
    induction h with
    | refl => exact Set.Subset.rfl
    | tail _ hstep ih =>
      obtain ⟨r, α, rfl⟩ := hstep
      exact (subset_closure.trans ((hWcc _ r α).trans Set.inter_subset_right)).trans ih
  have hEtW : ∀ ν, Et ν ⊆ ν.1.2.2 := fun ν => Set.iUnion₂_subset fun μ h =>
    (subset_closure.trans (hV μ).2.2).trans (hWsub ν μ h)
  have hEtdec : ∀ ν, Et ν ⊆ V ν ∪ ⋃ r, ⋃ α : Idx r (K ν), Et (child ν r α) := by
    intro ν y hy
    obtain ⟨μ, hμ, hyμ⟩ := Set.mem_iUnion₂.mp hy
    rcases Relation.ReflTransGen.cases_head hμ with rfl | ⟨c, ⟨r, α, rfl⟩, hc⟩
    · exact Or.inl hyμ
    · exact Or.inr (Set.mem_iUnion.mpr ⟨r, Set.mem_iUnion.mpr ⟨α, hVEt _ _ hc hyμ⟩⟩)
  let root : Node := ⟨(0, p, G), hGo, hpG⟩
  let E : Set X := Et root
  have hEo : IsOpen E := hEto root
  -- the main equality
  have hmain : ∀ C ∈ 𝒞, closure C ∩ closure E = closure (C ∩ E) := by
    intro C hC
    refine Set.Subset.antisymm ?_
      (Set.subset_inter (closure_mono Set.inter_subset_left) (closure_mono Set.inter_subset_right))
    rintro x ⟨hxC, hxE⟩
    rw [mem_closure_iff]
    intro O hO hxO
    -- it suffices to find a point of `closure C ∩ O` in some `V μ`
    have hfin : ∀ (μ : Node) (y : X), Desc root μ → y ∈ V μ → y ∈ O → y ∈ closure C →
        (O ∩ (C ∩ E)).Nonempty := by
      intro μ y hμ hyV hyO hyC
      obtain ⟨z, ⟨hzO, hzV⟩, hzC⟩ :=
        mem_closure_iff.mp hyC (O ∩ V μ) (hO.inter (hV μ).1) ⟨hyO, hyV⟩
      exact ⟨z, hzO, hzC, hVEt _ _ hμ hzV⟩
    by_cases hcase : ∃ ν, Desc root ν ∧ x ∈ closure (V ν)
    · obtain ⟨ν, hν, hxν⟩ := hcase
      by_cases hxV : x ∈ V ν
      · exact hfin ν x hν hxV hxO hxC
      · have hxK : x ∈ K ν := ⟨hxν, hxV⟩
        obtain ⟨r, D, hD, hxS, hSO, hSC⟩ := hS x O hO hxO
        let α : Idx r (K ν) := ⟨D, hD, x, hxS, hxK⟩
        have ha := (hpt r (K ν) α).1
        exact hfin (child ν r α) (pt r (K ν) α) (hsnoc _ _ r α hν) (hV (child ν r α)).2.1
          (hSO ha) (hSC C hC hxC ha)
    · have hstep : ∀ ν : Node, Desc root ν → x ∈ closure (Et ν) →
          ∃ r α, x ∈ closure (Et (child ν r α)) := by
        intro ν hν hxν
        have hxV : x ∉ closure (V ν) := fun h => hcase ⟨ν, hν, h⟩
        obtain ⟨n, hn⟩ := hG4 (K ν) (hK ν) x (fun h => hxV h.1)
        let T : Set X := ⋃ y ∈ K ν, g n y
        have hsub : Et ν ⊆ (V ν ∪ T) ∪
            ⋃ r ∈ Set.Iio n, ⋃ α : Idx r (K ν), Et (child ν r α) := by
          intro y hy
          rcases hEtdec ν hy with h | h
          · exact Or.inl (Or.inl h)
          · obtain ⟨r, hr⟩ := Set.mem_iUnion.mp h
            obtain ⟨α, hα⟩ := Set.mem_iUnion.mp hr
            by_cases hrn : r < n
            · exact Or.inr (Set.mem_biUnion (show r ∈ Set.Iio n from hrn)
                (Set.mem_iUnion.mpr ⟨α, hα⟩))
            · refine Or.inl (Or.inr (Set.mem_biUnion (hpt r (K ν) α).2 ?_))
              have h1 : y ∈ Wc ν r α := hEtW (child ν r α) hα
              have h2 := (hWcc ν r α (subset_closure h1)).1.2
              exact hg_anti _ (by omega) h2
        have h1 := closure_mono hsub hxν
        rw [closure_union, closure_union, (Set.finite_Iio n).closure_biUnion] at h1
        rcases h1 with (h1 | h1) | h1
        · exact (hxV h1).elim
        · exact (hn h1).elim
        · obtain ⟨r, _, hr⟩ := Set.mem_iUnion₂.mp h1
          have hlf : LocallyFinite (fun α : Idx r (K ν) => Et (child ν r α)) := by
            intro z
            obtain ⟨O', hO', hzO', hsub'⟩ := hUd r (K ν) z
            refine ⟨O', hO'.mem_nhds hzO', Set.Subsingleton.finite ?_⟩
            have key : ∀ α : Idx r (K ν), (Et (child ν r α) ∩ O').Nonempty →
                (O' ∩ Uf r (K ν) α).Nonempty := by
              rintro α ⟨y, hy, hyO⟩
              have h1 : y ∈ Wc ν r α := hEtW (child ν r α) hy
              exact ⟨y, hyO, (hWcc ν r α (subset_closure h1)).1.1.1⟩
            intro α hα β hβ
            exact hsub' (key α hα) (key β hβ)
          rw [hlf.closure_iUnion] at hr
          obtain ⟨α, hα⟩ := Set.mem_iUnion.mp hr
          exact ⟨r, α, hα⟩
      let Good : Type := {ν : Node // Desc root ν ∧ x ∈ closure (Et ν)}
      have hnext : ∀ ν : Good, ∃ μ : Good, ∃ r α, μ.1 = child ν.1 r α := by
        rintro ⟨ν, hν, hxν⟩
        obtain ⟨r, α, h⟩ := hstep ν hν hxν
        exact ⟨⟨child ν r α, hsnoc _ _ r α hν, h⟩, r, α, rfl⟩
      choose next hnext using hnext
      let seq : ℕ → Good := fun j =>
        Nat.rec ⟨root, Relation.ReflTransGen.refl, hxE⟩ (fun _ ν => next ν) j
      have hseq : ∀ j, ∃ r α, (seq (j + 1)).1 = child (seq j).1 r α := fun j => hnext (seq j)
      have hdepth : ∀ j, (seq j).1.1.1 = j := by
        intro j
        induction j with
        | zero => rfl
        | succ j ih =>
          obtain ⟨r, α, h⟩ := hseq j
          rw [h]
          exact congrArg (· + 1) ih
      let a : ℕ → X := fun j => (seq j).1.1.2.1
      have haj : ∀ j, x ∈ Nb (a (j + 1)) ∧ x ∈ g (j + 1) (a (j + 1)) := by
        intro j
        obtain ⟨r, α, h⟩ := hseq j
        have hx := closure_mono (hEtW (seq (j + 1)).1) (seq (j + 1)).2.2
        change x ∈ Nb (seq (j + 1)).1.1.2.1 ∧ x ∈ g (j + 1) (seq (j + 1)).1.1.2.1
        rw [h] at hx ⊢
        have h2 := hWcc (seq j).1 r α hx
        rw [hdepth j] at h2
        exact ⟨h2.1.1.2, hg_anti _ (by omega) h2.1.2⟩
      have haC : ∀ j, a (j + 1) ∈ closure C := fun j => hNb _ _ (haj j).1 C hC hxC
      have haO : ∃ j, a (j + 1) ∈ O := by
        by_contra hno
        push Not at hno
        obtain ⟨n, hn⟩ := hG4 Oᶜ hO.isClosed_compl x (fun h => h hxO)
        apply hn
        exact subset_closure (Set.mem_biUnion (x := a (n + 1)) (hno n)
          (hg_anti _ (Nat.le_succ n) (haj n).2))
      obtain ⟨j, hj⟩ := haO
      exact hfin (seq (j + 1)).1 (a (j + 1)) (seq (j + 1)).2.1 (hV _).2.1 hj (haC j)
  refine ⟨E, hEo, hVEt root root Relation.ReflTransGen.refl (hV root).2.1, hEtW root,
    hmain, ?_, ?_⟩
  · rintro D ⟨C, hC, rfl⟩
    exact (h𝒞o C hC).inter hEo
  · intro 𝒜' h𝒜'
    refine Set.Subset.antisymm ?_
      (Set.iUnion₂_subset fun A hA => closure_mono (Set.subset_sUnion_of_mem hA))
    intro x hx
    let 𝒮 : Set (Set X) := {C ∈ 𝒞 | C ∩ E ∈ 𝒜'}
    have h1 : ⋃₀ 𝒜' ⊆ ⋃₀ 𝒮 ∩ E := by
      rintro y ⟨A, hA, hyA⟩
      obtain ⟨C, hC, rfl⟩ := h𝒜' hA
      exact ⟨⟨C, ⟨hC, hA⟩, hyA.1⟩, hyA.2⟩
    have h2 := closure_mono h1 hx
    have h3 : x ∈ closure (⋃₀ 𝒮) := closure_mono Set.inter_subset_left h2
    have h4 : x ∈ closure E := closure_mono Set.inter_subset_right h2
    rw [h𝒞cp 𝒮 (fun C hC => hC.1)] at h3
    obtain ⟨C, hC, hxC⟩ := Set.mem_iUnion₂.mp h3
    have h5 : x ∈ closure (C ∩ E) := hmain C hC.1 ▸ ⟨hxC, h4⟩
    exact Set.mem_iUnion₂.mpr ⟨C ∩ E, hC.2, h5⟩

open Aux.L0188 in
/-- Copy of ledger `L-0280` (`Proj/Lemmas/L0280.lean`): a σ-closure-preserving open local
network at `p` gives `p ∈ C_CP(X)`. -/
private theorem L0349.aux_ccp :
  ∀ (X : Type) [TopologicalSpace X], IsM3 X →
    ∀ (p : X) (𝒞seq : ℕ → Set (Set X)),
      (∀ n : ℕ, ∀ C ∈ 𝒞seq n, IsOpen C) →
      (∀ n : ℕ, IsClosurePreserving (𝒞seq n)) →
      (∀ O : Set X, IsOpen O → p ∈ O → ∃ C ∈ ⋃ n : ℕ, 𝒞seq n, p ∈ C ∧ C ⊆ O) →
      p ∈ CCP X := by
  intro X _ hM3 p 𝒞seq h𝒞o h𝒞cp hnet
  have hT1 : T1Space X := hM3.1
  -- Step 1: decreasing open neighborhoods `G N` of `p` whose closures meet only in `p`.
  obtain ⟨S, hS, _⟩ := hM3.2
  have hU : IsOpen ({p}ᶜ : Set X) := isClosed_singleton.isOpen_compl
  obtain ⟨hSo, hS1, hS2⟩ := hS _ hU
  let G : ℕ → Set X := fun N => ⋂ k ∈ Set.Iic N, (closure (S {p}ᶜ k))ᶜ
  have hGo : ∀ N, IsOpen (G N) := fun N =>
    (Set.finite_Iic N).isOpen_biInter fun _ _ => isClosed_closure.isOpen_compl
  have hpG : ∀ N, p ∈ G N := by
    intro N
    refine Set.mem_iInter₂.mpr fun k _ hp => ?_
    have h : p ∈ ⋃ n, closure (S {p}ᶜ n) := Set.mem_iUnion.mpr ⟨k, hp⟩
    rw [← hS2] at h
    exact h rfl
  have hGanti : ∀ {N n : ℕ}, N ≤ n → G n ⊆ G N := by
    intro N n hNn
    exact Set.biInter_subset_biInter_left (Set.Iic_subset_Iic.mpr hNn)
  have hGsep : ∀ x, x ≠ p → ∃ N, x ∉ closure (G N) := by
    intro x hx
    have h : x ∈ ({p}ᶜ : Set X) := hx
    rw [hS1] at h
    obtain ⟨N, hN⟩ := Set.mem_iUnion.mp h
    refine ⟨N, fun hcl => ?_⟩
    have hsub : G N ⊆ (S {p}ᶜ N)ᶜ := fun y hy hyS =>
      Set.mem_iInter₂.mp hy N (Set.mem_Iic.mpr le_rfl) (subset_closure hyS)
    exact closure_minimal hsub (hSo N).isClosed_compl hcl hN
  -- Step 2: cut each family (restricted to members containing `p`) by `E n`.
  let 𝒟 : ℕ → Set (Set X) := fun n => {C ∈ 𝒞seq n | p ∈ C}
  have h𝒟o : ∀ n, ∀ C ∈ 𝒟 n, IsOpen C := fun n C hC => h𝒞o n C hC.1
  have h𝒟cp : ∀ n, IsClosurePreserving (𝒟 n) := fun n 𝒜' h =>
    h𝒞cp n 𝒜' (h.trans (Set.sep_subset _ _))
  have hE : ∀ n, ∃ E : Set X, IsOpen E ∧ p ∈ E ∧ E ⊆ G n ∧
      (∀ C ∈ 𝒟 n, closure C ∩ closure E = closure (C ∩ E)) ∧
      (∀ D ∈ (fun C => C ∩ E) '' 𝒟 n, IsOpen D) ∧
      IsClosurePreserving ((fun C => C ∩ E) '' 𝒟 n) := fun n =>
    L0349.aux_cut X hM3 (𝒟 n) (h𝒟o n) (h𝒟cp n) p (G n) (hGo n) (hpG n)
  choose E _ hpE hEG _ hUo hUcp using hE
  let 𝒰 : ℕ → Set (Set X) := fun n => (fun C => C ∩ E n) '' 𝒟 n
  have hpU : ∀ A ∈ ⋃ n, 𝒰 n, p ∈ A := by
    intro A hA
    obtain ⟨n, C, hC, rfl⟩ := Set.mem_iUnion.mp hA
    exact ⟨hC.2, hpE n⟩
  refine ⟨⋃ n, 𝒰 n, ?_, ?_, hpU, ?_⟩
  · intro A hA
    obtain ⟨n, hn⟩ := Set.mem_iUnion.mp hA
    exact hUo n A hn
  · -- Step 4: closure preservation.
    intro 𝒜 h𝒜
    refine Set.Subset.antisymm ?_
      (Set.iUnion₂_subset fun A hA => closure_mono (Set.subset_sUnion_of_mem hA))
    intro x hx
    by_cases hxp : x = p
    · rcases 𝒜.eq_empty_or_nonempty with h | ⟨A, hA⟩
      · simp [h] at hx
      · exact Set.mem_iUnion₂.mpr ⟨A, hA, subset_closure (hxp ▸ hpU A (h𝒜 hA))⟩
    · obtain ⟨N, hN⟩ := hGsep x hxp
      have hsub : ⋃₀ 𝒜 ⊆ (⋃ n ∈ Set.Iio N, ⋃₀ (𝒜 ∩ 𝒰 n)) ∪ G N := by
        rintro y ⟨A, hA, hyA⟩
        obtain ⟨n, hn⟩ := Set.mem_iUnion.mp (h𝒜 hA)
        by_cases hnN : n < N
        · exact Or.inl (Set.mem_biUnion (show n ∈ Set.Iio N from hnN) ⟨A, ⟨hA, hn⟩, hyA⟩)
        · obtain ⟨C, _, rfl⟩ := hn
          exact Or.inr (hGanti (not_lt.mp hnN) (hEG n hyA.2))
      have h1 := closure_mono hsub hx
      rw [closure_union, (Set.finite_Iio N).closure_biUnion] at h1
      rcases h1 with h1 | h1
      · obtain ⟨n, _, hn⟩ := Set.mem_iUnion₂.mp h1
        rw [hUcp n (𝒜 ∩ 𝒰 n) Set.inter_subset_right] at hn
        obtain ⟨A, hA, hxA⟩ := Set.mem_iUnion₂.mp hn
        exact Set.mem_iUnion₂.mpr ⟨A, hA.1, hxA⟩
      · exact (hN h1).elim
  · -- Step 3: neighborhood base.
    intro O hO hpO
    obtain ⟨C, hC, hpC, hCO⟩ := hnet O hO hpO
    obtain ⟨n, hn⟩ := Set.mem_iUnion.mp hC
    exact ⟨C ∩ E n, Set.mem_iUnion.mpr ⟨n, C, ⟨hn, hpC⟩, rfl⟩,
      Set.inter_subset_left.trans hCO⟩

/-- Ledger `L-0349`. See `Proj.L0349.Stmt`. The dependency `L-0280` is inlined as
`L0349.aux_ccp`. -/
theorem L0349 : L0349.Stmt := by
  intro X _ hM3 hM1
  obtain ⟨_, _, ℬ, ⟨hBo, hBbase⟩, ℬseq, rfl, hBcp⟩ := hM1
  -- Step 1: every point lies in `C_CP(X)`, by `L-0280` applied to the base.
  have h1 : ∀ p : X, p ∈ Aux.L0188.CCP X := fun p =>
    L0349.aux_ccp X hM3 p ℬseq
      (fun n C hC => hBo C (Set.mem_iUnion.mpr ⟨n, hC⟩)) hBcp
      (fun O hO hp => hBbase p O hO hp)
  -- Step 2: `C_CP(X) ⊆ A_H(X)`, with the same family.
  have h2 : Aux.L0188.CCP X ⊆ Aux.L0188.AH X := by
    rintro p ⟨𝒰, hUo, hUcp, hpU, hUnet⟩
    exact ⟨𝒰, hUo, hUcp, fun U hU => subset_closure (hpU U hU), hUnet⟩
  -- Step 3: hence `K_H(X) = ∅`.
  exact ⟨Set.eq_univ_of_forall h1,
    Set.eq_empty_of_forall_notMem fun p hp => hp (h2 (h1 p))⟩

end Proj
