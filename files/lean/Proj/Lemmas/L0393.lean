import Proj.Statements.L0393
import Mathlib.SetTheory.Cardinal.Order
import Mathlib.Data.Nat.Pairing

/-!
# Proof of Lemma `L-0393`

Formalizes ledger lemma `L-0393` in a self-contained single module importing
only `Proj.Statements.L0393` (and Mathlib modules) to keep the `Proj.*` import
closure minimal (closure size 3: `L0393`, `Statements.L0393`, `Defs`).

Ledger dependencies (`Proj.L0007`, `Proj.L0013`, `Proj.L0024`, `Proj.L0186`,
`Proj.L0390`, `Proj.L0392`, plus the needed parts of `L0002`, `L0003`, `L0023`,
`L0035`, `L0146`, `L0270`) are inlined as `private` declarations.
-/

namespace Proj

/-! ## Basic closure-preserving and discreteness helpers -/

private lemma L0393.isCP_mono {X : Type*} [TopologicalSpace X] {𝒜 ℬ : Set (Set X)}
    (hℬ : IsClosurePreserving ℬ) (hsub : 𝒜 ⊆ ℬ) : IsClosurePreserving 𝒜 :=
  fun 𝒜' h𝒜' => hℬ 𝒜' (h𝒜'.trans hsub)

private lemma L0393.isClosed_sUnion_of_isCP {X : Type*} [TopologicalSpace X]
    {ℬ 𝒜' : Set (Set X)} (hcl : ∀ B ∈ ℬ, IsClosed B) (hcp : IsClosurePreserving ℬ)
    (hsub : 𝒜' ⊆ ℬ) : IsClosed (⋃₀ 𝒜') := by
  have heq : closure (⋃₀ 𝒜') = ⋃₀ 𝒜' := by
    rw [hcp 𝒜' hsub, Set.sUnion_eq_biUnion]
    exact Set.iUnion₂_congr fun A hA => (hcl A (hsub hA)).closure_eq
  exact heq ▸ isClosed_closure

private lemma L0393.isCP_of_isClosed_sUnion {X : Type*} [TopologicalSpace X]
    {ℬ : Set (Set X)} (hcl : ∀ B ∈ ℬ, IsClosed B)
    (hs : ∀ 𝒜' ⊆ ℬ, IsClosed (⋃₀ 𝒜')) : IsClosurePreserving ℬ := by
  intro 𝒜' hsub
  rw [(hs 𝒜' hsub).closure_eq, Set.sUnion_eq_biUnion]
  exact Set.iUnion₂_congr fun A hA => (hcl A (hsub hA)).closure_eq.symm

private def L0393.IsDiscClosed {X : Type*} [TopologicalSpace X] (ℱ : Set (Set X)) : Prop :=
  (∀ F ∈ ℱ, IsClosed F) ∧
    ∀ z : X, ∃ O : Set X, IsOpen O ∧ z ∈ O ∧
      Set.Subsingleton {F ∈ ℱ | (O ∩ F).Nonempty}

private lemma L0393.aux_closedDiscrete {X : Type*} [TopologicalSpace X] [T1Space X]
    (D : Set X) (h : ∀ z : X, ∃ O : Set X, IsOpen O ∧ z ∈ O ∧ (O ∩ D).Subsingleton) :
    IsClosed D ∧ DiscreteTopology D := by
  refine ⟨?_, ?_⟩
  · rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
    intro z hz
    obtain ⟨O, hO, hzO, hsub⟩ := h z
    by_cases hne : (O ∩ D).Nonempty
    · obtain ⟨p, hp⟩ := hne
      refine ⟨O \ {p}, ?_, hO.sdiff isClosed_singleton, hzO, ?_⟩
      · intro y hy hyD
        exact hy.2 (hsub ⟨hy.1, hyD⟩ hp)
      · intro hzp
        exact hz (Set.mem_singleton_iff.mp hzp ▸ hp.2)
    · exact ⟨O, fun y hy hyD => hne ⟨y, hy, hyD⟩, hO, hzO⟩
  · rw [discreteTopology_subtype_iff']
    intro y hy
    obtain ⟨O, hO, hyO, hsub⟩ := h y
    refine ⟨O, hO, Set.Subset.antisymm ?_ ?_⟩
    · intro w hw
      exact hsub hw ⟨hyO, hy⟩
    · rintro w rfl
      exact ⟨hyO, hy⟩

/-! ## Inlined `L-0002`, `L-0003`, `L-0007`, `L-0013`, `L-0024` -/

private theorem L0393.aux_L0002 {X : Type} [TopologicalSpace X] (hM3 : IsM3 X) :
    T1Space X ∧ RegularSpace X := by
  rcases hM3 with ⟨hT1, S, hS_open, _⟩
  refine ⟨hT1, ⟨fun {F x} hF hx => ?_⟩⟩
  let W : Set X := Fᶜ
  have hxW : x ∈ W := hx
  obtain ⟨hS_isOpen, hS_union, hS_closure⟩ := hS_open W hF.isOpen_compl
  obtain ⟨n, hxn⟩ := Set.mem_iUnion.mp (hS_union.subset hxW)
  let U : Set X := S W n
  have hU_closure : closure U ⊆ W :=
    (Set.subset_iUnion (fun k => closure (S W k)) n).trans hS_closure.symm.subset
  let V : Set X := (closure U)ᶜ
  have hFV : F ⊆ V := fun _ hyF hyc => hU_closure hyc hyF
  have hUV_disj : Disjoint V U :=
    Set.disjoint_left.mpr fun _ hyV hyU => hyV (subset_closure hyU)
  exact Filter.disjoint_of_disjoint_of_mem hUV_disj
    (isClosed_closure.isOpen_compl.mem_nhdsSet.mpr hFV)
    ((hS_isOpen n).mem_nhds hxn)

private theorem L0393.aux_L0003 {X : Type} [TopologicalSpace X] (hM3 : IsM3 X) :
    ∃ S' : Set X → ℕ → Set X,
      (∀ U : Set X, IsOpen U →
        (∀ n : ℕ, IsOpen (S' U n)) ∧
        U = (⋃ n : ℕ, S' U n) ∧
        U = (⋃ n : ℕ, closure (S' U n))) ∧
      (∀ U V : Set X, IsOpen U → IsOpen V → U ⊆ V → ∀ n : ℕ, S' U n ⊆ S' V n) ∧
      (∀ U : Set X, IsOpen U → ∀ n : ℕ, S' U n ⊆ S' U (n + 1)) := by
  rcases hM3 with ⟨_, S, hS1, hS2⟩
  let S' : Set X → ℕ → Set X := fun U n => ⋃ k ∈ Finset.range (n + 1), S U k
  refine ⟨S', ?_, ?_, ?_⟩
  · intro U hU
    rcases hS1 U hU with ⟨h_open, h_eq1, h_eq2⟩
    refine ⟨fun n => isOpen_biUnion fun k _ => h_open k, ?_, ?_⟩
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

private theorem L0393.aux_L0007 {X : Type} [TopologicalSpace X] (hM3 : IsM3 X) :
    ∃ G : Set X → ℕ → Set X,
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
  rcases L0393.aux_L0003 hM3 with ⟨S', hS'_prop, hS'_mono, hS'_inc⟩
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
    have h_anti : G F (n + 1) ⊆ G F n :=
      Set.compl_subset_compl.mpr (closure_mono (hS'_inc Fᶜ hF.isOpen_compl n))
    exact ⟨h_open, h_sub_succ, h_anti⟩
  · intro F₁ F₂ hF₁ hF₂ h12 n
    exact Set.compl_subset_compl.mpr <| closure_mono <|
      hS'_mono F₂ᶜ F₁ᶜ hF₂.isOpen_compl hF₁.isOpen_compl (Set.compl_subset_compl.mpr h12) n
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
    obtain ⟨n, hxS⟩ := Set.mem_iUnion.mp (h_eq1.subset hx)
    refine ⟨n, fun hx_cl => ?_⟩
    rcases mem_closure_iff.mp hx_cl (S' Fᶜ n) (h_open n) hxS with ⟨z, hzS, hzU⟩
    rcases Set.mem_iUnion₂.mp hzU with ⟨y, hyF, hzG⟩
    have h_sub_compl : Fᶜ ⊆ ({y} : Set X)ᶜ :=
      Set.compl_subset_compl.mpr (Set.singleton_subset_iff.mpr hyF)
    exact hzG (subset_closure
      (hS'_mono Fᶜ {y}ᶜ hF.isOpen_compl isClosed_singleton.isOpen_compl h_sub_compl n hzS))

private theorem L0393.aux_L0013 {X : Type} [TopologicalSpace X] (hM3 : IsM3 X) :
    ∃ H : Set X → Set X → Set X,
      (∀ C D : Set X, IsClosed C → IsClosed D → IsOpen (H C D)) ∧
      (∀ C D : Set X, IsClosed C → IsClosed D → Disjoint C D → C ⊆ H C D) ∧
      (∀ C D : Set X, IsClosed C → IsClosed D → Disjoint (H C D) (H D C)) ∧
      (∀ C D : Set X, IsClosed C → IsClosed D → Disjoint C D → closure (H C D) ⊆ Dᶜ) ∧
      (∀ C D C' D' : Set X, IsClosed C → IsClosed D → IsClosed C' → IsClosed D' →
        C ⊆ C' → D' ⊆ D → H C D ⊆ H C' D') := by
  rcases L0393.aux_L0007 hM3 with ⟨G, hG_prop, hG_mono, hG_inter, _⟩
  have hG_anti : ∀ F : Set X, IsClosed F → ∀ m n : ℕ, m ≤ n → G F n ⊆ G F m :=
    fun F hF _ _ hmn => antitone_nat_of_succ_le (fun k => (hG_prop F hF k).2.2) hmn
  let H : Set X → Set X → Set X := fun A B => ⋃ n : ℕ, G A n \ closure (G B n)
  have hH_open : ∀ A B : Set X, IsClosed A → IsClosed B → IsOpen (H A B) := fun A _ hA _ =>
    isOpen_iUnion fun n => (hG_prop A hA n).1.inter isClosed_closure.isOpen_compl
  have hH_sub : ∀ A B : Set X, IsClosed A → IsClosed B → Disjoint A B → A ⊆ H A B := by
    intro A B hA hB hAB x hxA
    have hxB : x ∉ B := Set.disjoint_left.mp hAB hxA
    have hx_inter : x ∉ ⋂ n : ℕ, closure (G B n) := by
      rw [← (hG_inter B hB).2]; exact hxB
    simp only [Set.mem_iInter, not_forall] at hx_inter
    rcases hx_inter with ⟨n, hxn⟩
    exact Set.mem_iUnion.mpr ⟨n, (hG_prop A hA n).2.2 ((hG_prop A hA n).2.1 hxA), hxn⟩
  have hH_disj : ∀ A B : Set X, IsClosed A → IsClosed B → Disjoint (H A B) (H B A) := by
    intro A B hA hB
    rw [Set.disjoint_left]
    intro y hy1 hy2
    rcases Set.mem_iUnion.mp hy1 with ⟨n, hyAn, hyBn⟩
    rcases Set.mem_iUnion.mp hy2 with ⟨m, hyBm, hyAm⟩
    rcases le_total n m with hnm | hmn
    · exact hyBn (subset_closure (hG_anti B hB n m hnm hyBm))
    · exact hyAm (subset_closure (hG_anti A hA m n hmn hyAn))
  have hH_cl : ∀ A B : Set X, IsClosed A → IsClosed B → Disjoint A B →
      closure (H A B) ⊆ Bᶜ := by
    intro A B hA hB hAB
    have h_cl_sub : closure (H A B) ⊆ (H B A)ᶜ :=
      (hH_open B A hB hA).isClosed_compl.closure_subset_iff.mpr
        (hH_disj A B hA hB).subset_compl_right
    exact h_cl_sub.trans (Set.compl_subset_compl.mpr (hH_sub B A hB hA hAB.symm))
  refine ⟨H, hH_open, hH_sub, hH_disj, hH_cl, ?_⟩
  intro A B A' B' hA hB hA' hB' hAA' hB'B
  exact Set.iUnion_mono fun n => Set.sdiff_subset_sdiff
    (hG_mono A A' hA hA' hAA' n)
    (closure_mono (hG_mono B' B hB' hB hB'B n))

private theorem L0393.aux_L0024 {X : Type} [TopologicalSpace X] (hM3 : IsM3 X)
    (A : Type) (F W : A → Set X)
    (hF_cl : ∀ α : A, IsClosed (F α))
    (hF_disc : ∀ z : X, ∃ O : Set X, IsOpen O ∧ z ∈ O ∧
      {α : A | (O ∩ F α).Nonempty}.Subsingleton)
    (hW_open : ∀ α : A, IsOpen (W α))
    (hFW : ∀ α : A, F α ⊆ W α) :
    ∃ U : A → Set X,
      (∀ α : A, IsOpen (U α)) ∧
      (∀ z : X, ∃ O' : Set X, IsOpen O' ∧ z ∈ O' ∧
        {α : A | (O' ∩ U α).Nonempty}.Subsingleton) ∧
      (∀ α : A, F α ⊆ U α ∧ U α ⊆ W α) := by
  rcases L0393.aux_L0013 hM3 with ⟨H, hH_open, hH_sub, hH_disj, hH_cl, hH_mono⟩
  let K : Set A → Set X := fun B => ⋃ α ∈ B, F α
  have hK_cl : ∀ B : Set A, IsClosed (K B) := by
    intro B
    rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
    intro z hz
    rcases hF_disc z with ⟨O, hO_open, hzO, hO_sub⟩
    by_cases hex : ∃ α ∈ B, (O ∩ F α).Nonempty
    · rcases hex with ⟨α₀, hα₀B, hne⟩
      refine ⟨O \ F α₀, ?_, hO_open.inter (hF_cl α₀).isOpen_compl,
        hzO, fun hzF => hz (Set.mem_iUnion₂.mpr ⟨α₀, hα₀B, hzF⟩)⟩
      intro y ⟨hyO, hy_not⟩ hyK
      rcases Set.mem_iUnion₂.mp hyK with ⟨α, _, hyF⟩
      exact hy_not ((hO_sub ⟨y, hyO, hyF⟩ hne) ▸ hyF)
    · refine ⟨O, ?_, hO_open, hzO⟩
      intro y hyO hyK
      rcases Set.mem_iUnion₂.mp hyK with ⟨α, hαB, hyF⟩
      exact hex ⟨α, hαB, y, hyO, hyF⟩
  have hF_disj_K : ∀ α : A, Disjoint (F α) (K {α}ᶜ) := by
    intro α
    rw [Set.disjoint_left]
    intro z hzα hzK
    rcases Set.mem_iUnion₂.mp hzK with ⟨β, hβα, hzβ⟩
    rcases hF_disc z with ⟨O, _, hzO, hO_sub⟩
    exact hβα (hO_sub ⟨z, hzO, hzβ⟩ ⟨z, hzO, hzα⟩)
  let Vα : A → Set X := fun α => W α ∩ H (F α) (K {α}ᶜ)
  have hVα_open : ∀ α : A, IsOpen (Vα α) :=
    fun α => (hW_open α).inter (hH_open _ _ (hF_cl α) (hK_cl _))
  have hFVα : ∀ α : A, F α ⊆ Vα α :=
    fun α => Set.subset_inter (hFW α) (hH_sub _ _ (hF_cl α) (hK_cl _) (hF_disj_K α))
  have hVα_disj : ∀ α β : A, α ≠ β → Disjoint (Vα α) (Vα β) := by
    intro α β hαβ
    have h_mono : H (F β) (K {β}ᶜ) ⊆ H (K {α}ᶜ) (F α) :=
      hH_mono (F β) (K {β}ᶜ) (K {α}ᶜ) (F α)
        (hF_cl β) (hK_cl _) (hK_cl _) (hF_cl α)
        (Set.subset_biUnion_of_mem (u := F) hαβ.symm)
        (Set.subset_biUnion_of_mem (u := F) hαβ)
    exact ((hH_disj (F α) (K {α}ᶜ) (hF_cl α) (hK_cl _)).mono_right h_mono).mono
      Set.inter_subset_right Set.inter_subset_right
  let E : Set X := K Set.univ
  let V : Set X := ⋃ α : A, Vα α
  have hE_cl : IsClosed E := hK_cl Set.univ
  have hV_open : IsOpen V := isOpen_iUnion hVα_open
  have hEV_disj : Disjoint E Vᶜ :=
    Set.disjoint_compl_right_iff_subset.mpr <|
      Set.iUnion₂_subset fun α _ => (hFVα α).trans (Set.subset_iUnion Vα α)
  let G_set : Set X := H E Vᶜ
  have hG_open : IsOpen G_set := hH_open E Vᶜ hE_cl hV_open.isClosed_compl
  have hEG : E ⊆ G_set := hH_sub E Vᶜ hE_cl hV_open.isClosed_compl hEV_disj
  have hG_cl : closure G_set ⊆ V := by
    simpa [compl_compl] using hH_cl E Vᶜ hE_cl hV_open.isClosed_compl hEV_disj
  refine ⟨fun α => Vα α ∩ G_set, fun α => (hVα_open α).inter hG_open, ?_, ?_⟩
  · intro z
    by_cases hz : z ∈ V
    · rcases Set.mem_iUnion.mp hz with ⟨α₀, hzα₀⟩
      refine ⟨Vα α₀, hVα_open α₀, hzα₀, fun α hα β hβ => ?_⟩
      have hα_eq : α = α₀ := by
        by_contra hne
        rcases hα with ⟨y, hy0, hyα, _⟩
        exact Set.disjoint_left.mp (hVα_disj α₀ α (Ne.symm hne)) hy0 hyα
      have hβ_eq : β = α₀ := by
        by_contra hne
        rcases hβ with ⟨y, hy0, hyβ, _⟩
        exact Set.disjoint_left.mp (hVα_disj α₀ β (Ne.symm hne)) hy0 hyβ
      exact hα_eq.trans hβ_eq.symm
    · refine ⟨(closure G_set)ᶜ, isClosed_closure.isOpen_compl,
        fun hz_cl => hz (hG_cl hz_cl), fun α hα => ?_⟩
      rcases hα with ⟨y, hy_compl, _, hyG⟩
      exact (hy_compl (subset_closure hyG)).elim
  · intro α
    exact ⟨Set.subset_inter (hFVα α)
        ((Set.subset_biUnion_of_mem (u := F) (Set.mem_univ α)).trans hEG),
      Set.inter_subset_left.trans Set.inter_subset_left⟩

/-! ## Inlined `L-0023`, `L-0035`, adapted cover, `L-0186`, `L-0390` -/

private theorem L0393.aux_L0023 {X : Type} [TopologicalSpace X] (hM3 : IsM3 X)
    (𝒲 : Set (Set X)) (hW_open : ∀ W ∈ 𝒲, IsOpen W) (hW_cover : ⋃₀ 𝒲 = Set.univ) :
    ∃ ℱseq : ℕ → Set (Set X),
      (∀ n : ℕ, L0393.IsDiscClosed (ℱseq n)) ∧
      (⋃ n : ℕ, ⋃₀ ℱseq n) = Set.univ ∧
      (∀ n : ℕ, ∀ F ∈ ℱseq n, ∃ W ∈ 𝒲, F ⊆ W) := by
  obtain ⟨S', hS_props, hS_mono, _⟩ := L0393.aux_L0003 hM3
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
      exact isClosed_closure.sdiff <|
        isOpen_biUnion fun V hV => isOpen_iUnion fun _ => hW_open V hV
    · intro z
      have h_ne : {W ∈ 𝒲 | z ∈ W}.Nonempty := by
        rcases (hW_cover ▸ Set.mem_univ z : z ∈ ⋃₀ 𝒲) with ⟨W, hW, hzW⟩
        exact ⟨W, hW, hzW⟩
      let W₀ := hwf.min {W ∈ 𝒲 | z ∈ W} h_ne
      have hW₀_mem : W₀ ∈ {W ∈ 𝒲 | z ∈ W} := hwf.min_mem {W ∈ 𝒲 | z ∈ W} h_ne
      let C : Set X := closure (⋃ (V ∈ 𝒲) (_ : WellOrderingRel V W₀), S' V n)
      let O : Set X := W₀ \ C
      refine ⟨O, (hW_open W₀ hW₀_mem.1).sdiff isClosed_closure, ⟨hW₀_mem.2, ?_⟩, ?_⟩
      · let U_lt : Set X := ⋃ (V ∈ 𝒲) (_ : WellOrderingRel V W₀), V
        have hU_lt_open : IsOpen U_lt :=
          isOpen_biUnion fun V hV => isOpen_iUnion fun _ => hW_open V hV
        have h_sub_S : (⋃ (V ∈ 𝒲) (_ : WellOrderingRel V W₀), S' V n) ⊆ S' U_lt n := by
          refine Set.iUnion₂_subset fun V hV => Set.iUnion_subset fun hVW => ?_
          refine hS_mono V U_lt (hW_open V hV) hU_lt_open (fun x hx => ?_) n
          exact Set.mem_iUnion.mpr ⟨V, Set.mem_iUnion.mpr ⟨hV, Set.mem_iUnion.mpr ⟨hVW, hx⟩⟩⟩
        have hC_sub : C ⊆ U_lt := (closure_mono h_sub_S).trans <| by
          have h_eq := (hS_props U_lt hU_lt_open).2.2
          conv_rhs => rw [h_eq]
          exact Set.subset_iUnion (fun m => closure (S' U_lt m)) n
        intro hzC
        have hzU : z ∈ U_lt := hC_sub hzC
        simp only [U_lt, Set.mem_iUnion, exists_prop] at hzU
        rcases hzU with ⟨V, hV, hVW₀, hzV⟩
        exact hwf.not_lt_min {W ∈ 𝒲 | z ∈ W} ⟨hV, hzV⟩ hVW₀
      · rintro A ⟨⟨W₁, hW₁, rfl⟩, hOA⟩ B ⟨⟨W₂, hW₂, rfl⟩, hOB⟩
        have h_eq_W₀ : ∀ W ∈ 𝒲, (O ∩ F W n).Nonempty → W = W₀ := by
          intro W hW ⟨y, hyO, hyF⟩
          rcases htrich W W₀ with h_lt | rfl | h_gt
          · exfalso
            have h_sub : S' W n ⊆ ⋃ (V ∈ 𝒲) (_ : WellOrderingRel V W₀), S' V n :=
              (Set.subset_iUnion (fun (_ : WellOrderingRel W W₀) => S' W n) h_lt).trans
                (Set.subset_biUnion_of_mem
                  (u := fun V => ⋃ (_ : WellOrderingRel V W₀), S' V n) hW)
            exact hyO.2 (closure_mono h_sub hyF.1)
          · rfl
          · exfalso
            apply hyF.2
            simp only [Set.mem_iUnion, exists_prop]
            exact ⟨W₀, hW₀_mem.1, h_gt, hyO.1⟩
        rw [h_eq_W₀ W₁ hW₁ hOA, h_eq_W₀ W₂ hW₂ hOB]
  · refine Set.eq_univ_iff_forall.mpr fun x => ?_
    have h_ne : {W ∈ 𝒲 | x ∈ W}.Nonempty := by
      rcases (hW_cover ▸ Set.mem_univ x : x ∈ ⋃₀ 𝒲) with ⟨W, hW, hxW⟩
      exact ⟨W, hW, hxW⟩
    let W₀ := hwf.min {W ∈ 𝒲 | x ∈ W} h_ne
    have hW₀_mem : W₀ ∈ {W ∈ 𝒲 | x ∈ W} := hwf.min_mem {W ∈ 𝒲 | x ∈ W} h_ne
    have hxW₀ : x ∈ ⋃ n : ℕ, S' W₀ n := by
      rw [← (hS_props W₀ (hW_open W₀ hW₀_mem.1)).2.1]; exact hW₀_mem.2
    rcases Set.mem_iUnion.mp hxW₀ with ⟨n, hxn⟩
    refine Set.mem_iUnion.mpr
      ⟨n, Set.mem_sUnion.mpr ⟨F W₀ n, ⟨W₀, hW₀_mem.1, rfl⟩, subset_closure hxn, ?_⟩⟩
    simp only [Set.mem_iUnion, exists_prop]
    rintro ⟨V, hV, hVW₀, hxV⟩
    exact hwf.not_lt_min {W ∈ 𝒲 | x ∈ W} ⟨hV, hxV⟩ hVW₀
  · rintro n A ⟨W, hW, rfl⟩
    refine ⟨W, hW, Set.sdiff_subset.trans ?_⟩
    have h_eq := (hS_props W (hW_open W hW)).2.2
    conv_rhs => rw [h_eq]
    exact Set.subset_iUnion (fun m => closure (S' W m)) n

private theorem L0393.aux_L0035 {X : Type} [TopologicalSpace X] (hM3 : IsM3 X) :
    ∃ 𝒩seq : ℕ → Set (Set X),
      (∀ r : ℕ, L0393.IsDiscClosed (𝒩seq r)) ∧
      (∀ p : X, ∀ U : Set X, IsOpen U → p ∈ U →
        ∃ r : ℕ, ∃ D ∈ 𝒩seq r, p ∈ D ∧ D ⊆ U) := by
  obtain ⟨hT1, hReg⟩ := L0393.aux_L0002 hM3
  have : T1Space X := hT1
  have : RegularSpace X := hReg
  obtain ⟨G, hG1, _, _, hG4⟩ := L0393.aux_L0007 hM3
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
    obtain ⟨N, hN⟩ := hG4 F hW_open.isClosed_compl p (fun h => h hpW)
    let H : Set X := closure (⋃ z ∈ F, G {z} N)
    obtain ⟨M, hM⟩ := hG4 H isClosed_closure p hN
    refine ⟨max N M, fun n hn => ?_⟩
    by_contra hxnW
    have hynH : y n ∈ H :=
      subset_closure (Set.mem_biUnion hxnW
        (hg_anti (x n) (le_trans (le_max_left N M) hn) (hyx n).2))
    exact hM (subset_closure (Set.mem_biUnion hynH
      (hg_anti (y n) (le_trans (le_max_right N M) hn) (hyx n).1)))
  let 𝒲 : ℕ → Set (Set X) := fun m => Set.range (g m)
  have hL23 : ∀ m : ℕ, ∃ ℱseq : ℕ → Set (Set X),
      (∀ k : ℕ, L0393.IsDiscClosed (ℱseq k)) ∧
      (⋃ k : ℕ, ⋃₀ ℱseq k) = Set.univ ∧
      (∀ k : ℕ, ∀ F ∈ ℱseq k, ∃ W ∈ 𝒲 m, F ⊆ W) := fun m =>
    L0393.aux_L0023 hM3 (𝒲 m) (by rintro W ⟨y, rfl⟩; exact hg_open m y)
      (Set.eq_univ_iff_forall.mpr fun x => ⟨g m x, ⟨x, rfl⟩, hg_mem m x⟩)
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
    refine ⟨by rintro D ⟨_, _, rfl, _⟩; exact isClosed_closure, fun z => ?_⟩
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
    subst hF_eq; rfl
  · intro p U hU_open hpU
    obtain ⟨s, hs, t, ht, hst⟩ := Filter.disjoint_iff.mp
      (hReg.regular hU_open.isClosed_compl (fun h => h hpU))
    obtain ⟨V, hVt, hV_open, hpV⟩ := mem_nhds_iff.mp ht
    have hUc_int : Uᶜ ⊆ interior s := subset_interior_iff_mem_nhdsSet.mpr hs
    have hclV_sub_U : closure V ⊆ U := by
      have hclV_sub_compl : closure V ⊆ (interior s)ᶜ :=
        closure_minimal (fun x hxV hxs =>
          Set.disjoint_left.mp hst (interior_subset hxs) (hVt hxV))
          isOpen_interior.isClosed_compl
      intro x hxclV
      by_contra hxU
      exact hclV_sub_compl hxclV (hUc_int hxU)
    have h_cover_p : ∀ m : ℕ, ∃ k : ℕ, ∃ F ∈ ℱseq m k, p ∈ F := by
      intro m
      obtain ⟨k, hk⟩ := Set.mem_iUnion.mp ((hℱ_cover m).symm ▸ Set.mem_univ p)
      obtain ⟨F, hF, hpF⟩ := Set.mem_sUnion.mp hk
      exact ⟨k, F, hF, hpF⟩
    choose k_seq F_seq hF_mem hpF_seq using h_cover_p
    let y_seq : ℕ → X := fun m => Classical.choose (h_rep m (k_seq m) (F_seq m) (hF_mem m))
    have hpy_seq : ∀ m : ℕ, p ∈ g m (y_seq m) := fun m =>
      Classical.choose_spec (h_rep m (k_seq m) (F_seq m) (hF_mem m)) (hpF_seq m)
    have hy_tendsto : Filter.Tendsto y_seq Filter.atTop (nhds p) :=
      hC p y_seq y_seq (fun n => ⟨hpy_seq n, hg_mem n (y_seq n)⟩)
    have hm_exists : ∀ n : ℕ, ∃ m : ℕ, n ≤ m ∧ y_seq m ∈ g n p := by
      intro n
      obtain ⟨N, hN⟩ := Filter.eventually_atTop.mp
        ((tendsto_nhds.mp hy_tendsto) (g n p) (hg_open n p) (hg_mem n p))
      exact ⟨max n N, le_max_left n N, hN (max n N) (le_max_right n N)⟩
    choose m_seq hm_ge hym_mem using hm_exists
    let D_seq : ℕ → Set X :=
      fun n => D_of n (m_seq n) (k_seq (m_seq n)) (F_seq (m_seq n)) (hF_mem (m_seq n))
    have hpD : ∀ n : ℕ, p ∈ D_seq n := fun n =>
      subset_closure ⟨hpF_seq (m_seq n), hym_mem n⟩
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
      have hx_tendsto : Filter.Tendsto x_seq Filter.atTop (nhds p) :=
        hC p (fun n => y_seq (m_seq n)) x_seq (fun n =>
          ⟨hg_anti (y_seq (m_seq n)) (hm_ge n) (hpy_seq (m_seq n)), hxy n⟩)
      obtain ⟨N, hN⟩ := Filter.eventually_atTop.mp
        ((tendsto_nhds.mp hx_tendsto) V hV_open hpV)
      exact hxV N (hN N le_rfl)
    obtain ⟨n, hnU⟩ := h_exists_sub
    refine ⟨Nat.pair (Nat.pair n (m_seq n)) (k_seq (m_seq n)), D_seq n, ?_, hpD n, hnU⟩
    dsimp only [𝒩seq]
    rw [Nat.unpair_pair, Nat.unpair_pair]
    exact ⟨F_seq (m_seq n), hF_mem (m_seq n), rfl, ⟨p, hpD n⟩⟩

/-- Shared σ-discrete closed cover adapted to a closure-preserving closed family `ℬ`
(used by both `aux_L0186` and `aux_L0392`). -/
private theorem L0393.aux_adapted_cover {X : Type} [TopologicalSpace X] (hM3 : IsM3 X)
    (ℬ : Set (Set X)) (hℬ_cl : ∀ B ∈ ℬ, IsClosed B) (hℬ_cp : IsClosurePreserving ℬ) :
    ∃ ℱ : ℕ → Set (Set X),
      (∀ r : ℕ, L0393.IsDiscClosed (ℱ r)) ∧
      (∀ x : X, ∃ r : ℕ, ∃ F ∈ ℱ r, x ∈ F) ∧
      (∀ r : ℕ, ∀ F ∈ ℱ r, ∀ B ∈ ℬ, (F ∩ B).Nonempty → F ⊆ B) := by
  obtain ⟨𝒩, h𝒩_disc, h𝒩_net⟩ := L0393.aux_L0035 hM3
  let U : X → Set X := fun x => (⋃₀ {B ∈ ℬ | x ∉ B})ᶜ
  let K : X → Set X := fun x => ⋂₀ {B ∈ ℬ | x ∈ B}
  have hU_open : ∀ x : X, IsOpen (U x) := by
    intro x
    have hsub : {B ∈ ℬ | x ∉ B} ⊆ ℬ := fun _ hB => hB.1
    exact (L0393.isClosed_sUnion_of_isCP hℬ_cl hℬ_cp hsub).isOpen_compl
  have hU_mem : ∀ x : X, x ∈ U x := fun x ⟨B, ⟨_, hxB⟩, hxB'⟩ => hxB hxB'
  have hU_sub_imp : ∀ x y : X, y ∈ U x → ∀ B ∈ ℬ, y ∈ B → x ∈ B := by
    intro x y hyU B hB hyB
    by_contra hxB
    exact hyU ⟨B, ⟨hB, hxB⟩, hyB⟩
  have hK_closed : ∀ x : X, IsClosed (K x) := fun x =>
    isClosed_sInter fun B hB => hℬ_cl B hB.1
  have hK_mem : ∀ x : X, x ∈ K x := fun x _ hB => hB.2
  let M : Set X → Set X := fun D => {x ∈ D | D ⊆ U x}
  have hK_eq : ∀ D : Set X, ∀ x ∈ M D, ∀ x' ∈ M D, K x = K x' := by
    intro D x ⟨hxD, hDUx⟩ x' ⟨hx'D, hDUx'⟩
    exact congrArg Set.sInter <| Set.ext fun B =>
      ⟨fun ⟨hB, hxB⟩ => ⟨hB, hU_sub_imp x' x (hDUx' hxD) B hB hxB⟩,
       fun ⟨hB, hx'B⟩ => ⟨hB, hU_sub_imp x x' (hDUx hx'D) B hB hx'B⟩⟩
  let ℱ : ℕ → Set (Set X) := fun r => {F | ∃ D ∈ 𝒩 r, ∃ x ∈ M D, F = D ∩ K x}
  refine ⟨ℱ, ?_, ?_, ?_⟩
  · intro r
    refine ⟨by rintro F ⟨D, hD, x, _, rfl⟩; exact ((h𝒩_disc r).1 D hD).inter (hK_closed x),
      fun z => ?_⟩
    obtain ⟨O, hO_open, hzO, hO_sub⟩ := (h𝒩_disc r).2 z
    refine ⟨O, hO_open, hzO, ?_⟩
    rintro F₁ ⟨⟨D₁, hD₁, x₁, hx₁, rfl⟩, ⟨y₁, hy₁O, hy₁D₁, _⟩⟩
           F₂ ⟨⟨D₂, hD₂, x₂, hx₂, rfl⟩, ⟨y₂, hy₂O, hy₂D₂, _⟩⟩
    have hD_eq : D₁ = D₂ := hO_sub ⟨hD₁, y₁, hy₁O, hy₁D₁⟩ ⟨hD₂, y₂, hy₂O, hy₂D₂⟩
    subst hD_eq
    rw [hK_eq D₁ x₁ hx₁ x₂ hx₂]
  · intro x
    obtain ⟨r, D, hD, hxD, hDU⟩ := h𝒩_net x (U x) (hU_open x) (hU_mem x)
    exact ⟨r, D ∩ K x, ⟨D, hD, x, ⟨hxD, hDU⟩, rfl⟩, hxD, hK_mem x⟩
  · rintro r F ⟨D, _, x, ⟨_, hDU⟩, rfl⟩ B hB ⟨y, hyF, hyB⟩ w hw
    exact hw.2 B ⟨hB, hU_sub_imp x y (hDU hyF.1) B hB hyB⟩

private theorem L0393.aux_L0186 {X : Type} [TopologicalSpace X] (hM3 : IsM3 X)
    (ℬ : Set (Set X)) (hℬ_cl : ∀ B ∈ ℬ, IsClosed B) (hℬ_cp : IsClosurePreserving ℬ)
    (S : Set X) :
    ∃ D : ℕ → Set X,
      (∀ n : ℕ, ∀ z : X, ∃ O : Set X, IsOpen O ∧ z ∈ O ∧ (O ∩ D n).Subsingleton) ∧
      (⋃ n : ℕ, D n) ⊆ S ∧
      ∀ B ∈ ℬ, closure (B ∩ ⋃ n : ℕ, D n) = closure (B ∩ S) := by
  classical
  obtain ⟨𝒩, h𝒩_disc, h𝒩_net⟩ := L0393.aux_L0035 hM3
  obtain ⟨ℱ, hℱ_disc, hℱ_cover, hℱ_adapt⟩ := L0393.aux_adapted_cover hM3 ℬ hℬ_cl hℬ_cp
  let ℋ : ℕ → ℕ → Set (Set X) := fun m r =>
    {H | (∃ F ∈ ℱ m, ∃ N ∈ 𝒩 r, H = F ∩ N) ∧ (H ∩ S).Nonempty}
  let E : ℕ → ℕ → Set X := fun m r => {p | ∃ H : Set X, ∃ h : H ∈ ℋ m r, p = h.2.choose}
  have hE_sub : ∀ m r : ℕ, E m r ⊆ S := by
    rintro m r p ⟨H, h, rfl⟩; exact h.2.choose_spec.2
  have hE_loc : ∀ m r : ℕ, ∀ z : X, ∃ O : Set X, IsOpen O ∧ z ∈ O ∧
      (O ∩ E m r).Subsingleton := by
    intro m r z
    obtain ⟨O₁, hO₁, hzO₁, h₁⟩ := (hℱ_disc m).2 z
    obtain ⟨O₂, hO₂, hzO₂, h₂⟩ := (h𝒩_disc r).2 z
    refine ⟨O₁ ∩ O₂, hO₁.inter hO₂, ⟨hzO₁, hzO₂⟩, ?_⟩
    rintro p ⟨hpO, H, h, hp⟩ q ⟨hqO, H', h', hq⟩
    have hpH : p ∈ H := by rw [hp]; exact h.2.choose_spec.1
    have hqH : q ∈ H' := by rw [hq]; exact h'.2.choose_spec.1
    have hHH : H = H' := by
      obtain ⟨F, hF, N, hN, hHeq⟩ := h.1
      obtain ⟨F', hF', N', hN', hHeq'⟩ := h'.1
      rw [hHeq] at hpH; rw [hHeq'] at hqH
      rw [hHeq, hHeq',
        h₁ ⟨hF, p, hpO.1, hpH.1⟩ ⟨hF', q, hqO.1, hqH.1⟩,
        h₂ ⟨hN, p, hpO.2, hpH.2⟩ ⟨hN', q, hqO.2, hqH.2⟩]
    subst hHH; rw [hp, hq]
  refine ⟨fun k => E (Nat.unpair k).1 (Nat.unpair k).2,
    fun k => hE_loc _ _,
    Set.iUnion_subset fun k => hE_sub _ _,
    fun B hB => Set.Subset.antisymm
      (closure_mono (Set.inter_subset_inter_right _ (Set.iUnion_subset fun k => hE_sub _ _)))
      (closure_minimal ?_ isClosed_closure)⟩
  rintro x ⟨hxB, hxS⟩
  rw [mem_closure_iff]
  intro O hO hxO
  obtain ⟨m, F, hF, hxF⟩ := hℱ_cover x
  obtain ⟨r, N, hN, hxN, hNO⟩ := h𝒩_net x O hO hxO
  have hH : F ∩ N ∈ ℋ m r := ⟨⟨F, hF, N, hN, rfl⟩, x, ⟨hxF, hxN⟩, hxS⟩
  have hp : hH.2.choose ∈ F ∩ N := hH.2.choose_spec.1
  have hpB : hH.2.choose ∈ B := hℱ_adapt m F hF B hB ⟨x, hxF, hxB⟩ hp.1
  refine ⟨hH.2.choose, hNO hp.2, hpB, Set.mem_iUnion.mpr ⟨Nat.pair m r, ?_⟩⟩
  rw [Nat.unpair_pair]
  exact ⟨F ∩ N, hH, rfl⟩

private theorem L0393.aux_L0390 {X : Type} [TopologicalSpace X]
    (G : Set X → ℕ → Set X)
    (hG1 : ∀ F : Set X, IsClosed F → ∀ n : ℕ,
      IsOpen (G F n) ∧ F ⊆ G F (n + 1) ∧ G F (n + 1) ⊆ G F n)
    (hG2 : ∀ F₁ F₂ : Set X, IsClosed F₁ → IsClosed F₂ → F₁ ⊆ F₂ →
      ∀ n : ℕ, G F₁ n ⊆ G F₂ n)
    (hG3 : ∀ F : Set X, IsClosed F →
      F = (⋂ n : ℕ, G F n) ∧ F = (⋂ n : ℕ, closure (G F n)))
    (ι : Type) (n : ι → ℕ) (F U H : ι → Set X)
    (hF : ∀ i, IsClosed (F i)) (hH : ∀ i, IsClosed (H i))
    (hsub : ∀ i, H i ⊆ U i ∩ G (F i) (n i))
    (hlf : ∀ m : ℕ, LocallyFinite (fun i : {i : ι // n i = m} => U i.val))
    (K : Set X) (hK : IsClosed K) (J : Set ι) (hJ : ∀ i ∈ J, F i ⊆ K) :
    IsClosed (K ∪ ⋃ i ∈ J, H i) := by
  refine isClosed_of_closure_subset fun x hx => ?_
  by_contra hxS
  have hxK : x ∉ K := fun h => hxS (Or.inl h)
  have hN : ∃ N : ℕ, x ∉ closure (G K N) := by
    by_contra hcon; push Not at hcon
    exact hxK ((hG3 K hK).2 ▸ Set.mem_iInter.2 hcon)
  obtain ⟨N, hN⟩ := hN
  have hanti : Antitone (G K) := antitone_nat_of_succ_le fun m => (hG1 K hK m).2.2
  let C : Set X := closure (G K N) ∪
    ⋃ m ∈ Set.Iio N, ⋃ i : {i : ι // n i = m}, ⋃ (_ : i.val ∈ J), H i.val
  have hC : IsClosed C := by
    refine isClosed_closure.union ((Set.finite_Iio N).isClosed_biUnion fun m _ => ?_)
    refine LocallyFinite.isClosed_iUnion
      ((hlf m).subset fun i => Set.iUnion_subset fun _ => (hsub i.val).trans Set.inter_subset_left)
      (fun i => isClosed_iUnion_of_finite fun _ => hH i.val)
  have hSC : (K ∪ ⋃ i ∈ J, H i) ⊆ C := by
    refine Set.union_subset ?_ (Set.iUnion₂_subset fun i hi => ?_)
    · intro y hy
      exact Or.inl (subset_closure (hanti (Nat.le_succ N) ((hG1 K hK N).2.1 hy)))
    · intro y hy
      by_cases hn : n i < N
      · exact Or.inr (Set.mem_iUnion₂.2 ⟨n i, hn,
          Set.mem_iUnion.2 ⟨⟨i, rfl⟩, Set.mem_iUnion.2 ⟨hi, hy⟩⟩⟩)
      · exact Or.inl (subset_closure
          (hanti (not_lt.1 hn) (hG2 (F i) K (hF i) hK (hJ i hi) (n i) ((hsub i) hy).2)))
  rcases closure_minimal hSC hC hx with h | h
  · exact hN h
  · obtain ⟨m, _, h⟩ := Set.mem_iUnion₂.1 h
    obtain ⟨i, h⟩ := Set.mem_iUnion.1 h
    obtain ⟨hi, h⟩ := Set.mem_iUnion.1 h
    exact hxS (Or.inr (Set.mem_iUnion₂.2 ⟨i.val, hi, h⟩))

/-! ## Inlined `L-0146` (decreasing transitive `V`) via `WellOrderingRel` -/

private theorem L0393.aux_paracompact {X : Type} [TopologicalSpace X] (hM3 : IsM3 X)
    (𝒲 : Set (Set X)) (h𝒲_open : ∀ W ∈ 𝒲, IsOpen W) (h𝒲_cov : ⋃₀ 𝒲 = Set.univ) :
    ∃ 𝒪 : Set (Set X),
      (∀ O ∈ 𝒪, IsOpen O) ∧
      ⋃₀ 𝒪 = Set.univ ∧
      (∀ O ∈ 𝒪, ∃ W ∈ 𝒲, O ⊆ W) ∧
      (∀ z : X, ∃ Q : Set X, IsOpen Q ∧ z ∈ Q ∧ {O ∈ 𝒪 | (Q ∩ O).Nonempty}.Finite) := by
  classical
  obtain ⟨S', hS_props, hS_mono_set, hS_mono_nat⟩ := L0393.aux_L0003 hM3
  have hS_open : ∀ U, IsOpen U → ∀ n, IsOpen (S' U n) := fun U hU => (hS_props U hU).1
  have hS_union : ∀ U, IsOpen U → U = ⋃ n, S' U n := fun U hU => (hS_props U hU).2.1
  have hS_cl_union : ∀ U, IsOpen U → U = ⋃ n, closure (S' U n) := fun U hU => (hS_props U hU).2.2
  have hS_cl_sub : ∀ U, IsOpen U → ∀ n, closure (S' U n) ⊆ U := fun U hU n =>
    (Set.subset_iUnion (fun m => closure (S' U m)) n).trans (hS_cl_union U hU).symm.subset
  have hS_mono_le : ∀ U, IsOpen U → ∀ {m n}, m ≤ n → S' U m ⊆ S' U n := by
    intro U hU m n hmn
    induction hmn with
    | refl => exact Set.Subset.rfl
    | step _ ih => exact ih.trans (hS_mono_nat U hU _)
  have hS_cl_iUnion_sub : ∀ {κ : Type} (U : κ → Set X),
      (∀ i, IsOpen (U i)) → ∀ n, closure (⋃ i, S' (U i) n) ⊆ ⋃ i, U i := by
    intro κ U hU n
    have hV_open : IsOpen (⋃ i, U i) := isOpen_iUnion hU
    have hsub : (⋃ i, S' (U i) n) ⊆ S' (⋃ i, U i) n :=
      Set.iUnion_subset fun i =>
        hS_mono_set (U i) (⋃ j, U j) (hU i) hV_open (Set.subset_iUnion U i) n
    exact (closure_mono hsub).trans (hS_cl_sub _ hV_open n)
  obtain ⟨H, hH_open, hH_sub, hH_disj, hH_cl, hH_mono⟩ := L0393.aux_L0013 hM3
  let ι : Type := {W : Set X // W ∈ 𝒲}
  have hwf : WellFounded (WellOrderingRel : ι → ι → Prop) :=
    (inferInstance : IsWellOrder ι WellOrderingRel).wf
  have htrich : ∀ a b : ι, WellOrderingRel a b ∨ a = b ∨ WellOrderingRel b a := by
    intro a b
    by_cases h1 : WellOrderingRel a b
    · exact Or.inl h1
    · by_cases h2 : WellOrderingRel b a
      · exact Or.inr (Or.inr h2)
      · exact Or.inr (Or.inl
          ((inferInstance : IsWellOrder ι WellOrderingRel).trichotomous a b h1 h2))
  let F : ι → ℕ → Set X := fun α n =>
    closure (S' α.val n) \ ⋃ (β : ι) (_ : WellOrderingRel β α), β.val
  have hF_closed : ∀ α n, IsClosed (F α n) := fun α n =>
    isClosed_closure.sdiff (isOpen_iUnion fun β => isOpen_iUnion fun _ => h𝒲_open β.val β.property)
  have hF_sub : ∀ α n, F α n ⊆ α.val := fun α n =>
    Set.sdiff_subset.trans (hS_cl_sub α.val (h𝒲_open α.val α.property) n)
  have hF_disj : ∀ n {α β : ι}, α ≠ β → Disjoint (F α n) (F β n) := by
    intro n α β hne
    rw [Set.disjoint_left]
    intro x hxα hxβ
    rcases htrich α β with hlt | heq | hgt
    · exact hxβ.2 (Set.mem_iUnion₂.mpr ⟨α, hlt, hF_sub α n hxα⟩)
    · exact hne heq
    · exact hxα.2 (Set.mem_iUnion₂.mpr ⟨β, hgt, hF_sub β n hxβ⟩)
  have hex_min : ∀ x : X, ∃ α₀ : ι, x ∈ α₀.val ∧ ∀ β : ι, WellOrderingRel β α₀ → x ∉ β.val := by
    intro x
    have hne : {α : ι | x ∈ α.val}.Nonempty := by
      rcases Set.mem_sUnion.mp (h𝒲_cov.symm ▸ Set.mem_univ x) with ⟨W, hW, hxW⟩
      exact ⟨⟨W, hW⟩, hxW⟩
    exact ⟨hwf.min _ hne, hwf.min_mem _ hne, fun β hlt hxβ => hwf.not_lt_min _ hxβ hlt⟩
  have hF_cov : ∀ x : X, ∃ n : ℕ, ∃ α : ι, x ∈ F α n := by
    intro x
    obtain ⟨α₀, hxα₀, hmin⟩ := hex_min x
    have hx_cl : x ∈ ⋃ n, closure (S' α₀.val n) := by
      rw [← hS_cl_union α₀.val (h𝒲_open α₀.val α₀.property)]; exact hxα₀
    rcases Set.mem_iUnion.mp hx_cl with ⟨n, hxn⟩
    refine ⟨n, α₀, hxn, fun hx_union => ?_⟩
    rcases Set.mem_iUnion₂.mp hx_union with ⟨β, hlt, hxβ⟩
    exact hmin β hlt hxβ
  have hF_disc : ∀ n : ℕ, ∀ z : X, ∃ P : Set X, IsOpen P ∧ z ∈ P ∧
      ∃ γ₀ : ι, ∀ α : ι, α ≠ γ₀ → Disjoint P (F α n) := by
    intro n z
    obtain ⟨γ₀, hzγ₀, hmin⟩ := hex_min z
    let P : Set X := γ₀.val \ closure (⋃ (β : ι) (_ : WellOrderingRel β γ₀), S' β.val n)
    refine ⟨P, (h𝒲_open γ₀.val γ₀.property).sdiff isClosed_closure, ⟨hzγ₀, ?_⟩, γ₀, ?_⟩
    · intro hz_cl
      have heq_u : (⋃ (β : ι) (_ : WellOrderingRel β γ₀), S' β.val n) =
          ⋃ (β : {β : ι // WellOrderingRel β γ₀}), S' β.val.val n := by
        ext y; simp
      rw [heq_u] at hz_cl
      rcases Set.mem_iUnion.mp
        (hS_cl_iUnion_sub (fun β : {β : ι // WellOrderingRel β γ₀} => β.val.val)
          (fun β => h𝒲_open β.val.val β.val.property) n hz_cl) with ⟨⟨β, hlt⟩, hzβ⟩
      exact hmin β hlt hzβ
    · intro α hne
      rw [Set.disjoint_left]
      intro x hxP hxF
      rcases htrich α γ₀ with hlt | heq | hgt
      · exact hxP.2 (closure_mono (Set.subset_iUnion₂_of_subset α hlt Set.Subset.rfl) hxF.1)
      · exact hne heq
      · exact hxF.2 (Set.mem_iUnion₂.mpr ⟨γ₀, hgt, hxP.1⟩)
  have hF_union_closed : ∀ (n : ℕ) (B : Set ι), IsClosed (⋃ α ∈ B, F α n) := by
    intro n B
    rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
    intro z hz
    obtain ⟨P, hP_open, hzP, γ₀, hP_disj⟩ := hF_disc n z
    by_cases hγ₀ : γ₀ ∈ B
    · refine ⟨P \ F γ₀ n, ?_, hP_open.sdiff (hF_closed γ₀ n), hzP,
        fun hzF => hz (Set.mem_iUnion₂.mpr ⟨γ₀, hγ₀, hzF⟩)⟩
      intro x hx hxU
      rcases Set.mem_iUnion₂.mp hxU with ⟨α, _, hxF⟩
      by_cases hαγ : α = γ₀
      · subst hαγ; exact hx.2 hxF
      · exact Set.disjoint_left.mp (hP_disj α hαγ) hx.1 hxF
    · refine ⟨P, ?_, hP_open, hzP⟩
      intro x hxP hxU
      rcases Set.mem_iUnion₂.mp hxU with ⟨α, hαB, hxF⟩
      exact Set.disjoint_left.mp (hP_disj α (fun h => hγ₀ (h ▸ hαB))) hxP hxF
  let H' : Set X → Set X → Set X := fun C D => H C D \ closure (H D C)
  let E_compl : ℕ → ι → Set X := fun n α => ⋃ β ∈ ({α}ᶜ : Set ι), F β n
  have hE_compl_closed : ∀ n α, IsClosed (E_compl n α) := fun n α => hF_union_closed n {α}ᶜ
  have hF_disj_compl : ∀ n α, Disjoint (F α n) (E_compl n α) := by
    intro n α
    rw [Set.disjoint_left]
    intro x hxF hxE
    rcases Set.mem_iUnion₂.mp hxE with ⟨β, hβα, hxβ⟩
    exact Set.disjoint_left.mp (hF_disj n (fun h => hβα (by simp [h]))) hxF hxβ
  let V_sep : ℕ → ι → Set X := fun n α => α.val ∩ H' (F α n) (E_compl n α)
  have hV_sep_open : ∀ n α, IsOpen (V_sep n α) := fun n α =>
    (h𝒲_open α.val α.property).inter
      ((hH_open _ _ (hF_closed α n) (hE_compl_closed n α)).sdiff isClosed_closure)
  have hF_sub_V_sep : ∀ n α, F α n ⊆ V_sep n α := fun n α =>
    Set.subset_inter (hF_sub α n) fun x hx =>
      ⟨hH_sub _ _ (hF_closed α n) (hE_compl_closed n α) (hF_disj_compl n α) hx,
       fun hxcl => hH_cl _ _ (hE_compl_closed n α) (hF_closed α n) (hF_disj_compl n α).symm hxcl hx⟩
  have hV_sep_disj : ∀ n {α β : ι}, α ≠ β → Disjoint (V_sep n α) (V_sep n β) := by
    intro n α β hne
    rw [Set.disjoint_left]
    intro x hx1 hx2
    have hmono := hH_mono (F α n) (E_compl n α) (E_compl n β) (F β n)
      (hF_closed α n) (hE_compl_closed n α) (hE_compl_closed n β) (hF_closed β n)
      (Set.subset_iUnion₂_of_subset α (by simp [hne]) Set.Subset.rfl)
      (Set.subset_iUnion₂_of_subset β (by simp [hne.symm]) Set.Subset.rfl)
    exact hx2.2.2 (subset_closure (hmono hx1.2.1))
  let E : ℕ → Set X := fun n => ⋃ α ∈ (Set.univ : Set ι), F α n
  have hE_closed : ∀ n, IsClosed (E n) := fun n => hF_union_closed n Set.univ
  let V_star : ℕ → Set X := fun n => ⋃ α : ι, V_sep n α
  have hV_star_open : ∀ n, IsOpen (V_star n) := fun n => isOpen_iUnion (hV_sep_open n)
  have hE_disj_V_star : ∀ n, Disjoint (E n) (V_star n)ᶜ := fun n =>
    Set.disjoint_compl_right_iff_subset.mpr <|
      Set.iUnion₂_subset fun α _ => (hF_sub_V_sep n α).trans (Set.subset_iUnion (V_sep n) α)
  let G_star : ℕ → Set X := fun n => H (E n) (V_star n)ᶜ
  have hG_star_open : ∀ n, IsOpen (G_star n) :=
    fun n => hH_open _ _ (hE_closed n) (hV_star_open n).isClosed_compl
  have hE_sub_G_star : ∀ n, E n ⊆ G_star n :=
    fun n => hH_sub _ _ (hE_closed n) (hV_star_open n).isClosed_compl (hE_disj_V_star n)
  have hcl_G_star_sub : ∀ n, closure (G_star n) ⊆ V_star n := fun n => by
    simpa [compl_compl] using
      hH_cl _ _ (hE_closed n) (hV_star_open n).isClosed_compl (hE_disj_V_star n)
  let U : ℕ → ι → Set X := fun n α => V_sep n α ∩ G_star n
  have hU_open : ∀ n α, IsOpen (U n α) := fun n α => (hV_sep_open n α).inter (hG_star_open n)
  have hF_sub_U : ∀ n α, F α n ⊆ U n α := fun n α =>
    Set.subset_inter (hF_sub_V_sep n α)
      ((Set.subset_iUnion₂_of_subset α (Set.mem_univ α) Set.Subset.rfl).trans (hE_sub_G_star n))
  have hU_disc : ∀ n : ℕ, ∀ z : X, ∃ Q : Set X, IsOpen Q ∧ z ∈ Q ∧
      {α : ι | (Q ∩ U n α).Nonempty}.Subsingleton := by
    intro n z
    by_cases hz : z ∈ V_star n
    · rcases Set.mem_iUnion.mp hz with ⟨α₀, hzα₀⟩
      refine ⟨V_sep n α₀, hV_sep_open n α₀, hzα₀, fun α₁ hα₁ α₂ hα₂ => ?_⟩
      have h1 : α₁ = α₀ := by
        by_contra hne
        rcases hα₁ with ⟨x, hx1, hx2⟩
        exact Set.disjoint_left.mp (hV_sep_disj n (Ne.symm hne)) hx1 hx2.1
      have h2 : α₂ = α₀ := by
        by_contra hne
        rcases hα₂ with ⟨x, hx1, hx2⟩
        exact Set.disjoint_left.mp (hV_sep_disj n (Ne.symm hne)) hx1 hx2.1
      rw [h1, h2]
    · refine ⟨(closure (G_star n))ᶜ, isClosed_closure.isOpen_compl,
        fun h => hz (hcl_G_star_sub n h), fun α₁ hα₁ => ?_⟩
      rcases hα₁ with ⟨x, hx1, hx2⟩
      exact absurd (subset_closure hx2.2) hx1
  let G : ℕ → Set X := fun n => ⋃ α : ι, U n α
  have hG_open : ∀ n, IsOpen (G n) := fun n => isOpen_iUnion (hU_open n)
  have hG_cov : ∀ x : X, ∃ n : ℕ, x ∈ G n := by
    intro x
    obtain ⟨n, α, hxF⟩ := hF_cov x
    exact ⟨n, Set.mem_iUnion.mpr ⟨α, hF_sub_U n α hxF⟩⟩
  let V : ℕ → Set X := fun n => G n \ ⋃ k ∈ Finset.range n, closure (S' (G k) n)
  have hV_open : ∀ n, IsOpen (V n) := fun n =>
    (hG_open n).sdiff (isClosed_biUnion_finset fun _ _ => isClosed_closure)
  have hV_cov : ∀ x : X, ∃ n : ℕ, x ∈ V n := by
    intro x
    refine ⟨Nat.find (hG_cov x), Nat.find_spec (hG_cov x), fun hx_union => ?_⟩
    rcases Set.mem_iUnion₂.mp hx_union with ⟨k, hk_mem, hxk⟩
    exact Nat.find_min (hG_cov x) (Finset.mem_range.mp hk_mem)
      (hS_cl_sub (G k) (hG_open k) _ hxk)
  have hV_lf : ∀ z : X, ∃ S_z : Set X, ∃ N : ℕ, IsOpen S_z ∧ z ∈ S_z ∧
      ∀ n : ℕ, N ≤ n → Disjoint S_z (V n) := by
    intro z
    obtain ⟨k, hzk⟩ := hG_cov z
    have hz_u : z ∈ ⋃ m, S' (G k) m := by rw [← hS_union (G k) (hG_open k)]; exact hzk
    rcases Set.mem_iUnion.mp hz_u with ⟨m, hzm⟩
    refine ⟨S' (G k) m, max (k + 1) m, hS_open (G k) (hG_open k) m, hzm, fun n hn => ?_⟩
    rw [Set.disjoint_left]
    intro x hxS hxV
    exact hxV.2 (Set.mem_iUnion₂.mpr ⟨k,
      Finset.mem_range.mpr (lt_of_lt_of_le (Nat.lt_succ_self k) ((le_max_left _ _).trans hn)),
      subset_closure (hS_mono_le (G k) (hG_open k) ((le_max_right _ _).trans hn) hxS)⟩)
  let 𝒪 : Set (Set X) := {O : Set X | ∃ (n : ℕ) (α : ι), O = V n ∩ U n α}
  refine ⟨𝒪, by rintro O ⟨n, α, rfl⟩; exact (hV_open n).inter (hU_open n α), ?_,
    by rintro O ⟨n, α, rfl⟩; exact ⟨α.val, α.property, Set.inter_subset_right.trans
      (Set.inter_subset_left.trans Set.inter_subset_left)⟩,
    ?_⟩
  · ext x
    simp only [Set.mem_sUnion, Set.mem_univ, iff_true]
    obtain ⟨n, hxV⟩ := hV_cov x
    rcases Set.mem_iUnion.mp hxV.1 with ⟨α, hxU⟩
    exact ⟨V n ∩ U n α, ⟨n, α, rfl⟩, hxV, hxU⟩
  · intro z
    obtain ⟨S_z, N, hS_z_open, hzS_z, hS_z_disj⟩ := hV_lf z
    choose Qn hQn_open hQn_mem hQn_sub using fun n : ℕ => hU_disc n z
    let Q : Set X := S_z ∩ ⋂ n ∈ Finset.range N, Qn n
    refine ⟨Q, hS_z_open.inter (isOpen_biInter_finset fun n _ => hQn_open n),
      ⟨hzS_z, Set.mem_iInter₂.mpr fun n _ => hQn_mem n⟩, ?_⟩
    have hsub : {O ∈ 𝒪 | (Q ∩ O).Nonempty} ⊆
        ⋃ n ∈ Finset.range N,
          (fun α : ι => V n ∩ U n α) '' {α : ι | (Qn n ∩ U n α).Nonempty} := by
      rintro O ⟨⟨n, α, rfl⟩, ⟨x, hxQ, hxV, hxU⟩⟩
      have hn_lt : n < N := by
        by_contra hge; push Not at hge
        exact Set.disjoint_left.mp (hS_z_disj n hge) hxQ.1 hxV
      exact Set.mem_iUnion₂.mpr ⟨n, Finset.mem_range.mpr hn_lt,
        α, ⟨x, Set.mem_iInter₂.mp hxQ.2 n (Finset.mem_range.mpr hn_lt), hxU⟩, rfl⟩
    refine Set.Finite.subset ?_ hsub
    exact (Finset.finite_toSet (Finset.range N)).biUnion fun n _ =>
      (hQn_sub n).finite.image _

private theorem L0393.aux_L0146_V {X : Type} [TopologicalSpace X] (hM3 : IsM3 X) :
    ∃ V : ℕ → X → Set X,
      (∀ n : ℕ, ∀ x : X, IsOpen (V n x) ∧ x ∈ V n x) ∧
      (∀ n : ℕ, ∀ z z' : X,
        V (n + 1) z ⊆ V n z ∧ (z' ∈ V n z → V n z' ⊆ V n z)) ∧
      (∀ K : Set X, ∀ p : X, IsClosed K → p ∉ K →
        ∃ n : ℕ, p ∉ closure (⋃ z ∈ K, V n z)) := by
  classical
  have hT1 : T1Space X := hM3.1
  obtain ⟨G, hG_prop, _, _, hG_cp⟩ := L0393.aux_L0007 hM3
  let g : ℕ → X → Set X := fun n x => G {x} n
  have hg_mem : ∀ n : ℕ, ∀ x : X, IsOpen (g n x) ∧ x ∈ g n x := fun n x => by
    rcases hG_prop {x} isClosed_singleton n with ⟨h_open, h_sub, h_anti⟩
    exact ⟨h_open, h_anti (h_sub (Set.mem_singleton x))⟩
  have hg_anti : ∀ z : X, ∀ m n : ℕ, m ≤ n → g n z ⊆ g m z := fun z _ _ hmn =>
    antitone_nat_of_succ_le (fun k => (hG_prop {z} isClosed_singleton k).2.2) hmn
  have hg_condB : ∀ p : X, ∀ x : ℕ → X, (∀ n : ℕ, p ∈ g n (x n)) →
      ∀ W : Set X, IsOpen W → p ∈ W → ∃ K : ℕ, ∀ n : ℕ, K ≤ n → x n ∈ W := by
    intro p x hpx W hW hpW
    obtain ⟨N, hpN⟩ := hG_cp Wᶜ hW.isClosed_compl p (by simp [hpW])
    obtain ⟨M, hpM⟩ := hG_cp (closure (⋃ z ∈ Wᶜ, g N z)) isClosed_closure p hpN
    refine ⟨max N M, fun n hn => ?_⟩
    by_contra hxnW
    have hxn_H : x n ∈ closure (⋃ z ∈ Wᶜ, g N z) :=
      subset_closure (Set.mem_biUnion hxnW (hg_mem N (x n)).2)
    exact hpM (subset_closure (Set.mem_biUnion hxn_H
      (hg_anti (x n) M n (le_trans (le_max_right N M) hn) (hpx n))))
  let g3 : ℕ → X → Set X := fun n z =>
    {w : X | ∃ y y' : X, y ∈ g n z ∧ y' ∈ g n y ∧ w ∈ g n y'}
  have hg3_cp : ∀ K : Set X, ∀ p : X, IsClosed K → p ∉ K →
      ∃ N : ℕ, p ∉ closure (⋃ z ∈ K, g3 N z) := by
    intro K p hK hpK
    obtain ⟨n₁, hp1⟩ := hG_cp K hK p hpK
    let H₁ : Set X := closure (⋃ z ∈ K, g n₁ z)
    obtain ⟨n₂, hp2⟩ := hG_cp H₁ isClosed_closure p hp1
    let H₂ : Set X := closure (⋃ y ∈ H₁, g n₂ y)
    obtain ⟨n₃, hp3⟩ := hG_cp H₂ isClosed_closure p hp2
    let N : ℕ := max (max n₁ n₂) n₃
    refine ⟨N, fun hp_cl => hp3 ?_⟩
    have hsub : (⋃ z ∈ K, g3 N z) ⊆ closure (⋃ y' ∈ H₂, g n₃ y') := by
      refine Set.iUnion₂_subset fun z hz w ⟨y, y', hy, hy', hw'⟩ => ?_
      have hy_H1 : y ∈ H₁ := subset_closure (Set.mem_biUnion hz
        (hg_anti z n₁ N (le_trans (le_max_left _ _) (le_max_left _ _)) hy))
      have hy'_H2 : y' ∈ H₂ := subset_closure (Set.mem_biUnion hy_H1
        (hg_anti y n₂ N (le_trans (le_max_right _ _) (le_max_left _ _)) hy'))
      exact subset_closure (Set.mem_biUnion hy'_H2
        (hg_anti y' n₃ N (le_max_right _ _) hw'))
    exact isClosed_closure.closure_subset_iff.mpr hsub hp_cl
  have hex_W : ∀ n : ℕ, ∃ Wn : X → Set X,
      (∀ x : X, IsOpen (Wn x) ∧ x ∈ Wn x) ∧
      (∀ x x' : X, x' ∈ Wn x → Wn x' ⊆ Wn x) ∧
      (∀ x : X, Wn x ⊆ g3 n x) := by
    intro n
    let U : X → Set X := g n
    let A : ℕ → Set X := fun m => {p : X | ∀ y : X, p ∈ g m y → y ∈ U p}
    have hA_cov : ∀ p : X, ∃ m : ℕ, p ∈ A m := by
      intro p
      by_contra hp; push Not at hp
      have hex : ∀ m : ℕ, ∃ y : X, p ∈ g m y ∧ y ∉ U p := by
        intro m
        have hm : ¬ ∀ y : X, p ∈ g m y → y ∈ U p := hp m
        push Not at hm; exact hm
      choose y hy_mem hy_not using hex
      obtain ⟨K, hK⟩ := hg_condB p y hy_mem (U p) (hg_mem n p).1 (hg_mem n p).2
      exact hy_not K (hK K le_rfl)
    let F : ℕ → Set X := fun m => closure (A m)
    let H : ℕ → Set X := fun m => ⋃ j ∈ Finset.range m, F j
    have hH_closed : ∀ m : ℕ, IsClosed (H m) := fun _ =>
      isClosed_biUnion_finset fun _ _ => isClosed_closure
    have hF_cov : ∀ x : X, ∃ m : ℕ, x ∈ F m := fun x =>
      let ⟨m, hm⟩ := hA_cov x; ⟨m, subset_closure hm⟩
    have hex_ref : ∀ m : ℕ, ∃ 𝒪m : Set (Set X),
        (∀ O ∈ 𝒪m, IsOpen O) ∧ ⋃₀ 𝒪m = Set.univ ∧
        (∀ O ∈ 𝒪m, ∃ y : X, O ⊆ g m y ∩ U y) ∧
        (∀ z : X, ∃ Q : Set X, IsOpen Q ∧ z ∈ Q ∧ {O ∈ 𝒪m | (Q ∩ O).Nonempty}.Finite) := by
      intro m
      obtain ⟨𝒪m, h1, h2, h3, h4⟩ := L0393.aux_paracompact hM3
        {W : Set X | ∃ y : X, W = g m y ∩ U y}
        (by rintro W ⟨y, rfl⟩; exact (hg_mem m y).1.inter (hg_mem n y).1)
        (by ext x; simp only [Set.mem_sUnion, Set.mem_univ, iff_true]
            exact ⟨g m x ∩ U x, ⟨x, rfl⟩, (hg_mem m x).2, (hg_mem n x).2⟩)
      exact ⟨𝒪m, h1, h2, fun O hO => let ⟨_, ⟨y, rfl⟩, hOW⟩ := h3 O hO; ⟨y, hOW⟩, h4⟩
    choose 𝒪 h𝒪_open h𝒪_cov h𝒪_ref h𝒪_lf using hex_ref
    let 𝒯 : ℕ → Set (Set X) := fun m =>
      {T : Set X | ∃ O ∈ 𝒪 m, O.Nonempty ∧ (O ∩ (F m \ H m)).Nonempty ∧ T = O \ H m}
    let 𝒯_all : Set (Set X) := ⋃ m : ℕ, 𝒯 m
    have h𝒯_open : ∀ T ∈ 𝒯_all, IsOpen T := by
      intro T hT
      rcases Set.mem_iUnion.mp hT with ⟨m, O, hO, _, _, rfl⟩
      exact (h𝒪_open m O hO).sdiff (hH_closed m)
    have h𝒯_cov_min : ∀ x : X, let mx := Nat.find (hF_cov x)
        ∃ O ∈ 𝒪 mx, O \ H mx ∈ 𝒯_all ∧ x ∈ O \ H mx := by
      intro x
      let mx := Nat.find (hF_cov x)
      have hxF : x ∈ F mx := Nat.find_spec (hF_cov x)
      have hx_nH : x ∉ H mx := fun hxH => by
        rcases Set.mem_iUnion₂.mp hxH with ⟨j, hj, hxj⟩
        exact Nat.find_min (hF_cov x) (Finset.mem_range.mp hj) hxj
      rcases Set.mem_sUnion.mp ((h𝒪_cov mx).symm ▸ Set.mem_univ x) with ⟨O, hO, hxO⟩
      exact ⟨O, hO, Set.mem_iUnion.mpr ⟨mx, O, hO, ⟨x, hxO⟩, ⟨x, hxO, hxF, hx_nH⟩, rfl⟩, hxO, hx_nH⟩
    have h𝒯_fin : ∀ x : X, {T ∈ 𝒯_all | x ∈ T}.Finite := by
      intro x
      let mx := Nat.find (hF_cov x)
      have hxF : x ∈ F mx := Nat.find_spec (hF_cov x)
      have hsub : {T ∈ 𝒯_all | x ∈ T} ⊆
          ⋃ m ∈ Finset.range (mx + 1),
            (fun O : Set X => O \ H m) '' {O ∈ 𝒪 m | x ∈ O} := by
        rintro T ⟨hT, hxT⟩
        rcases Set.mem_iUnion.mp hT with ⟨m, O, hO, _, _, rfl⟩
        have hm_le : m ≤ mx := by
          by_contra hgt; push Not at hgt
          exact hxT.2 (Set.mem_iUnion₂.mpr ⟨mx, Finset.mem_range.mpr hgt, hxF⟩)
        exact Set.mem_iUnion₂.mpr ⟨m, Finset.mem_range.mpr (Nat.lt_succ_of_le hm_le),
          O, ⟨hO, hxT.1⟩, rfl⟩
      refine Set.Finite.subset ?_ hsub
      refine (Finset.finite_toSet (Finset.range (mx + 1))).biUnion fun m _ => ?_
      obtain ⟨Q, _, hxQ, hQ_fin⟩ := h𝒪_lf m x
      have hOx_fin : {O ∈ 𝒪 m | x ∈ O}.Finite :=
        hQ_fin.subset fun O hO => ⟨hO.1, x, hxQ, hO.2⟩
      exact hOx_fin.image _
    let Wn : X → Set X := fun x => ⋂ T ∈ {T ∈ 𝒯_all | x ∈ T}, T
    refine ⟨Wn, fun x => ⟨(h𝒯_fin x).isOpen_biInter fun T hT => h𝒯_open T hT.1,
      Set.mem_biInter fun T hT => hT.2⟩,
      fun x x' hx' => Set.biInter_subset_biInter_left fun T hT =>
        ⟨hT.1, Set.mem_iInter₂.mp hx' T hT⟩,
      fun x w hw => ?_⟩
    let mx := Nat.find (hF_cov x)
    obtain ⟨O, hO, hT_mem, hxT⟩ := h𝒯_cov_min x
    have hwO : w ∈ O := (Set.mem_iInter₂.mp hw (O \ H mx) ⟨hT_mem, hxT⟩).1
    obtain ⟨yO, hyO_sub⟩ := h𝒪_ref mx O hO
    obtain ⟨p, ⟨hpO, hpU⟩, hpA⟩ := mem_closure_iff.mp (Nat.find_spec (hF_cov x))
      (O ∩ U x) ((h𝒪_open mx O hO).inter (hg_mem n x).1) ⟨hxT.1, (hg_mem n x).2⟩
    exact ⟨p, yO, hpU, hpA yO (hyO_sub hpO).1, (hyO_sub hwO).2⟩
  choose W hW_mem hW_trans hW_sub using hex_W
  let V : ℕ → X → Set X := fun n z => ⋂ j ∈ Finset.range (n + 1), W j z
  refine ⟨V, fun n x => ⟨isOpen_biInter_finset fun j _ => (hW_mem j x).1,
      Set.mem_iInter₂.mpr fun j _ => (hW_mem j x).2⟩,
    fun n z z' => ⟨Set.biInter_subset_biInter_left (Finset.range_mono (Nat.le_succ (n + 1))),
      fun hz' w hw => Set.mem_iInter₂.mpr fun j hj =>
        hW_trans j z z' (Set.mem_iInter₂.mp hz' j hj) (Set.mem_iInter₂.mp hw j hj)⟩,
    fun K p hK hpK => ?_⟩
  obtain ⟨N, hpN⟩ := hg3_cp K p hK hpK
  refine ⟨N, fun hp_cl => hpN (closure_mono (Set.iUnion₂_mono fun z _ =>
    (Set.biInter_subset_of_mem (Finset.mem_range.mpr (Nat.lt_succ_self N))).trans
      (hW_sub N z)) hp_cl)⟩

/-! ## Inlined `L-0270` part (2.2) (CP closed neighborhood base for a closed set) -/

private theorem L0393.aux_L0270_base {X : Type} [TopologicalSpace X] (hM3 : IsM3 X)
    (F : Set X) (hF : IsClosed F) :
    ∃ 𝒞 : Set (Set X),
      (∀ C ∈ 𝒞, IsClosed C) ∧
      IsClosurePreserving 𝒞 ∧
      (∀ C ∈ 𝒞, F ⊆ interior C) ∧
      (∀ N : Set X, IsOpen N → F ⊆ N → ∃ C ∈ 𝒞, C ⊆ N) := by
  classical
  obtain ⟨S', hS1, _, _⟩ := L0393.aux_L0003 hM3
  obtain ⟨H, hH_open, hH_sub, _, hH_cl, _⟩ := L0393.aux_L0013 hM3
  have hH_sep : ∀ A B : Set X, IsClosed A → IsClosed B → Disjoint A B →
      IsOpen (H A B) ∧ A ⊆ H A B ∧ closure (H A B) ⊆ Bᶜ :=
    fun A B hA hB hAB => ⟨hH_open A B hA hB, hH_sub A B hA hB hAB, hH_cl A B hA hB hAB⟩
  obtain ⟨V, hV1, hV2, hV3⟩ := L0393.aux_L0146_V hM3
  obtain ⟨-, hT1, hT2⟩ := hS1 Fᶜ hF.isOpen_compl
  let T : ℕ → Set X := S' Fᶜ
  have hT_cl : ∀ n, closure (T n) ⊆ Fᶜ := fun n =>
    (Set.subset_iUnion (fun k => closure (S' Fᶜ k)) n).trans hT2.symm.subset
  -- Decreasing open sequence `E` shrinking to `F`
  let E : ℕ → Set X := fun n =>
    Nat.rec Set.univ (fun k A => H F (A ∩ (closure (T k))ᶜ)ᶜ) n
  have hE_key : ∀ n, IsOpen (E n) → F ⊆ E n → IsOpen (E (n + 1)) ∧ F ⊆ E (n + 1) ∧
      closure (E (n + 1)) ⊆ E n ∩ (closure (T n))ᶜ := by
    intro n ho hs
    have h := hH_sep F (E n ∩ (closure (T n))ᶜ)ᶜ hF
      (ho.inter isClosed_closure.isOpen_compl).isClosed_compl
      (Set.disjoint_compl_right_iff_subset.mpr
        (Set.subset_inter hs (Set.subset_compl_comm.mp (hT_cl n))))
    simpa [E, compl_compl] using h
  have hE_b : ∀ n, IsOpen (E n) ∧ F ⊆ E n := by
    intro n
    induction n with
    | zero => exact ⟨isOpen_univ, Set.subset_univ _⟩
    | succ n ih => exact ⟨(hE_key n ih.1 ih.2).1, (hE_key n ih.1 ih.2).2.1⟩
  have hEc : ∀ n, closure (E (n + 1)) ⊆ E n :=
    fun n => (hE_key n (hE_b n).1 (hE_b n).2).2.2.trans Set.inter_subset_left
  have hEi : ∀ z ∉ F, ∃ n, z ∉ E n := by
    intro z hz
    obtain ⟨n, hn⟩ := Set.mem_iUnion.mp (hT1.subset hz)
    exact ⟨n + 1, fun h => ((hE_key n (hE_b n).1 (hE_b n).2).2.2 (subset_closure h)).2
      (subset_closure hn)⟩
  -- Transitive open neighborhood assignment `W` on `Fᶜ`
  have hEa : ∀ m n, m ≤ n → E n ⊆ E m := fun _ _ h =>
    antitone_nat_of_succ_le (fun k => subset_closure.trans (hEc k)) h
  have hVa : ∀ z m n, m ≤ n → V n z ⊆ V m z := fun z _ _ h =>
    antitone_nat_of_succ_le (f := fun k => V k z) (fun k => (hV2 k z z).1) h
  have hn_ex : ∀ z, z ∉ F → ∃ n, z ∈ E n ∧ z ∉ E (n + 1) := by
    intro z hz
    by_contra hcon; push Not at hcon
    obtain ⟨n, hn⟩ := hEi z hz
    have hall : ∀ k, z ∈ E k := fun k => by
      induction k with
      | zero => trivial
      | succ k ih => exact hcon k ih
    exact hn (hall n)
  have hm_ex : ∀ z, z ∉ F → ∃ m, z ∉ closure (E m) ∧ ∀ k < m, z ∈ closure (E k) := by
    intro z hz
    have hex : ∃ m, z ∉ closure (E m) := by
      obtain ⟨n, hn⟩ := hEi z hz
      exact ⟨n + 1, fun h => hn (hEc n h)⟩
    exact ⟨Nat.find hex, Nat.find_spec hex, fun k hk => not_not.mp (Nat.find_min hex hk)⟩
  choose! a ha1 ha2 using hn_ex
  choose! m hm1 hm2 using hm_ex
  let W : X → Set X := fun z => V (a z) z ∩ E (a z) ∩ (closure (E (m z)))ᶜ
  have hW1 : ∀ z ∈ Fᶜ, IsOpen (W z) := fun z _ =>
    ((hV1 _ _).1.inter (hE_b _).1).inter isClosed_closure.isOpen_compl
  have hW2 : ∀ z ∈ Fᶜ, z ∈ W z ∧ W z ⊆ Fᶜ := fun z hz =>
    ⟨⟨⟨(hV1 _ _).2, ha1 z hz⟩, hm1 z hz⟩, fun _ hy hyF => hy.2 (subset_closure ((hE_b _).2 hyF))⟩
  have hW3 : ∀ z ∈ Fᶜ, ∀ z' ∈ Fᶜ, z' ∈ W z → W z' ⊆ W z := by
    intro z hz z' hz' ⟨⟨h1, h2⟩, h3⟩
    have hle : a z ≤ a z' := by
      by_contra hc; exact ha2 z' hz' (hEa (a z' + 1) (a z) (by omega) h2)
    have hle' : m z' ≤ m z := by
      by_contra hc; exact h3 (hm2 z' hz' (m z) (by omega))
    rintro y ⟨⟨y1, y2⟩, y3⟩
    exact ⟨⟨(hV2 _ z z').2 h1 (hVa z' _ _ hle y1), hEa _ _ hle y2⟩,
      fun h => y3 (closure_mono (hEa _ _ hle') h)⟩
  have hW4 : ∀ x ∈ F, ∀ G : Set X, IsOpen G → x ∈ G →
      x ∉ closure (⋃ z ∈ Fᶜ \ G, W z) := by
    intro x hx G hG hxG hcl
    obtain ⟨n, hn⟩ := hV3 Gᶜ x hG.isClosed_compl (fun h => h hxG)
    obtain ⟨y, ⟨hyE, hyT⟩, hyU⟩ := mem_closure_iff.mp hcl
      (E (n + 1) ∩ (closure (⋃ z ∈ Gᶜ, V n z))ᶜ)
      ((hE_b (n + 1)).1.inter isClosed_closure.isOpen_compl) ⟨(hE_b (n + 1)).2 hx, hn⟩
    obtain ⟨z, ⟨hzF, hzG⟩, ⟨⟨y1, _⟩, y3⟩⟩ := Set.mem_iUnion₂.mp hyU
    rcases le_or_gt n (a z) with h | h
    · exact hyT (subset_closure (Set.mem_iUnion₂.mpr ⟨z, hzG, hVa z _ _ h y1⟩))
    · have hzn : z ∉ E n := fun hh => ha2 z hzF (hEa (a z + 1) n h hh)
      have hmn : m z ≤ n + 1 := by
        by_contra hc; exact hzn (hEc n (hm2 z hzF (n + 1) (by omega)))
      exact y3 (subset_closure (hEa (m z) (n + 1) hmn hyE))
  -- Specialize `aux_Q` to `𝒰 = {Set.univ}` and `κ = fun _ => Set.univ`
  let Q : Set X → Set X := fun N => F ∪ {v | v ∉ F ∧ ∀ z ∈ Fᶜ \ N, v ∉ W z}
  have hP_sub : ∀ N : Set X, {v | v ∉ F ∧ ∀ z ∈ Fᶜ \ N, v ∉ W z} ⊆ N := by
    intro N v hv
    by_contra hn
    exact hv.2 v ⟨hv.1, hn⟩ (hW2 v hv.1).1
  let 𝒩 : Set (Set X) := {N | IsOpen N ∧ F ⊆ N}
  have hunion : ∀ A ⊆ 𝒩, IsClosed (⋃ N ∈ A, Q N) := by
    intro A _
    rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
    intro x hx
    by_cases hxF : x ∈ F
    · refine ⟨Set.univ, ?_, isOpen_univ, trivial⟩
      -- If `A` is nonempty, `x ∈ F ⊆ Q N`, contradicting `hx`; otherwise union is empty.
      intro y _ hyS
      obtain ⟨N, hN, _⟩ := Set.mem_iUnion₂.mp hyS
      exact hx (Set.mem_iUnion₂.mpr ⟨N, hN, Or.inl hxF⟩)
    · refine ⟨W x, ?_, hW1 x hxF, (hW2 x hxF).1⟩
      intro y hy hyS
      obtain ⟨N, hN, hyQ⟩ := Set.mem_iUnion₂.mp hyS
      rcases hyQ with hyF | hyP
      · exact (hW2 x hxF).2 hy hyF
      · exact hx (Set.mem_iUnion₂.mpr ⟨N, hN, Or.inr ⟨hxF, fun z hz hxz =>
          hyP.2 z hz (hW3 z hz.1 x hxF hxz hy)⟩⟩)
  have hQ_cl : ∀ N ∈ 𝒩, IsClosed (Q N) := fun N hN => by
    simpa [Set.biUnion_singleton] using hunion {N} (Set.singleton_subset_iff.mpr hN)
  refine ⟨Q '' 𝒩, ?_, ?_, ?_, ?_⟩
  · rintro _ ⟨N, hN, rfl⟩; exact hQ_cl N hN
  · refine L0393.isCP_of_isClosed_sUnion (by rintro _ ⟨N, hN, rfl⟩; exact hQ_cl N hN) fun 𝒮 h𝒮 => ?_
    have heq : ⋃₀ 𝒮 = ⋃ N ∈ {N | N ∈ 𝒩 ∧ Q N ∈ 𝒮}, Q N := by
      ext y
      simp only [Set.mem_sUnion, Set.mem_iUnion, Set.mem_ofPred_eq, exists_prop]
      exact ⟨fun ⟨S, hS, hy⟩ => let ⟨N, hN, hEq⟩ := h𝒮 hS; ⟨N, ⟨hN, hEq ▸ hS⟩, hEq ▸ hy⟩,
        fun ⟨N, ⟨_, hS⟩, hy⟩ => ⟨Q N, hS, hy⟩⟩
    rw [heq]; exact hunion _ fun _ h => h.1
  · rintro _ ⟨N, hN, rfl⟩ x hx
    refine mem_interior.mpr ⟨(closure (⋃ z ∈ Fᶜ \ N, W z))ᶜ, ?_,
      isClosed_closure.isOpen_compl, hW4 x hx N hN.1 (hN.2 hx)⟩
    intro y hy
    by_cases hyF : y ∈ F
    · exact Or.inl hyF
    · exact Or.inr ⟨hyF, fun z hz hyz => hy (subset_closure (Set.mem_iUnion₂.mpr ⟨z, hz, hyz⟩))⟩
  · intro N hN hFN
    exact ⟨Q N, ⟨N, ⟨hN, hFN⟩, rfl⟩, Set.union_subset hFN (hP_sub N)⟩

/-! ## Inlined `L-0392` (the part needed by `L-0393`) -/

private theorem L0393.aux_L0392 {X : Type} [TopologicalSpace X] (hM3 : IsM3 X)
    (M : Set X) (hM : IsClosed M)
    (ℬ : Set (Set X)) (hℬ_cl : ∀ B ∈ ℬ, IsClosed B) (hℬ_cp : IsClosurePreserving ℬ) :
    ∃ 𝒲 : Set X → Set (Set X),
      (∀ B ∈ ℬ, ∀ W ∈ 𝒲 B, IsClosed W) ∧
      IsClosurePreserving (⋃ B ∈ ℬ, 𝒲 B) ∧
      (∀ B ∈ ℬ, ∀ W ∈ 𝒲 B, B ⊆ W ∧ W ∩ M = B ∩ M ∧ B \ M ⊆ interior W) ∧
      (∀ B ∈ ℬ, ∀ U' : Set X, IsOpen U' → U' ⊆ Mᶜ → B \ M ⊆ U' →
        ∃ W ∈ 𝒲 B, W \ M ⊆ U') := by
  let ℬ' : Set (Set X) := insert M ℬ
  have hℬ'_cl : ∀ B ∈ ℬ', IsClosed B := by
    rintro B (rfl | hB)
    · exact hM
    · exact hℬ_cl B hB
  have hℬ'_cp : IsClosurePreserving ℬ' := by
    refine L0393.isCP_of_isClosed_sUnion hℬ'_cl fun 𝒜' h𝒜' => ?_
    have hdiff : 𝒜' \ {M} ⊆ ℬ := fun A hA =>
      (h𝒜' hA.1).resolve_left fun h => hA.2 h
    have hcl_diff := L0393.isClosed_sUnion_of_isCP hℬ_cl hℬ_cp hdiff
    by_cases hMmem : M ∈ 𝒜'
    · have heq : ⋃₀ 𝒜' = M ∪ ⋃₀ (𝒜' \ {M}) := by
        ext x; simp only [Set.mem_sUnion, Set.mem_union, Set.mem_sdiff, Set.mem_singleton_iff]
        exact ⟨fun ⟨A, hA, hx⟩ => if h : A = M then Or.inl (h ▸ hx) else Or.inr ⟨A, ⟨hA, h⟩, hx⟩,
          fun h => h.elim (fun hx => ⟨M, hMmem, hx⟩) (fun ⟨A, ⟨hA, _⟩, hx⟩ => ⟨A, hA, hx⟩)⟩
      rw [heq]; exact hM.union hcl_diff
    · have heq : 𝒜' = 𝒜' \ {M} := by
        ext A; simp only [Set.mem_sdiff, Set.mem_singleton_iff, iff_self_and]
        rintro hA rfl; exact hMmem hA
      rw [heq]; exact hcl_diff
  obtain ⟨ℱseq, hℱ_disc, hℱ_cov, hℱ_adapt⟩ := L0393.aux_adapted_cover hM3 ℬ' hℬ'_cl hℬ'_cp
  let ι : Type := {p : ℕ × Set X // p.2 ∈ ℱseq p.1 ∧ p.2.Nonempty ∧ p.2 ∩ M = ∅}
  let n : ι → ℕ := fun i => i.val.1
  let F : ι → Set X := fun i => i.val.2
  have hF_cl : ∀ i : ι, IsClosed (F i) := fun i => (hℱ_disc (n i)).1 (F i) i.prop.1
  have hU_exists : ∀ k : ℕ, ∃ U_k : ↥(ℱseq k) → Set X,
      (∀ f : ↥(ℱseq k), IsOpen (U_k f)) ∧
      (∀ z : X, ∃ O' : Set X, IsOpen O' ∧ z ∈ O' ∧
        {f : ↥(ℱseq k) | (O' ∩ U_k f).Nonempty}.Subsingleton) ∧
      (∀ f : ↥(ℱseq k), f.val ⊆ U_k f ∧ U_k f ⊆ Set.univ) := fun k =>
    L0393.aux_L0024 hM3 ↥(ℱseq k) Subtype.val (fun _ => Set.univ)
      (fun f => (hℱ_disc k).1 f.val f.prop)
      (fun z => let ⟨O, hO, hzO, hss⟩ := (hℱ_disc k).2 z
        ⟨O, hO, hzO, fun f₁ hf₁ f₂ hf₂ => Subtype.ext (hss ⟨f₁.prop, hf₁⟩ ⟨f₂.prop, hf₂⟩)⟩)
      (fun _ => isOpen_univ) (fun _ => Set.subset_univ _)
  choose U_raw hU_open hU_disc hU_sub using hU_exists
  let U : ι → Set X := fun i => U_raw (n i) ⟨F i, i.prop.1⟩
  have hU_isOpen : ∀ i : ι, IsOpen (U i) := fun i => hU_open (n i) ⟨F i, i.prop.1⟩
  have hF_sub_U : ∀ i : ι, F i ⊆ U i := fun i => (hU_sub (n i) ⟨F i, i.prop.1⟩).1
  have hU_lf : ∀ m : ℕ, LocallyFinite (fun i : {i : ι // n i = m} => U i.val) := by
    intro m z
    obtain ⟨O', hO', hzO', hss⟩ := hU_disc m z
    refine ⟨O', hO'.mem_nhds hzO', Set.Subsingleton.finite ?_⟩
    rintro ⟨⟨⟨k₁, F₁⟩, h₁⟩, hk₁⟩ hne₁ ⟨⟨⟨k₂, F₂⟩, h₂⟩, hk₂⟩ hne₂
    change k₁ = m at hk₁; change k₂ = m at hk₂
    subst k₁; subst k₂
    have hF_eq : F₁ = F₂ := congrArg Subtype.val
      (hss (let ⟨x, hx⟩ := hne₁; ⟨x, hx.2, hx.1⟩) (let ⟨x, hx⟩ := hne₂; ⟨x, hx.2, hx.1⟩))
    subst hF_eq; rfl
  obtain ⟨G, hG⟩ := L0393.aux_L0007 hM3
  obtain ⟨H_mn, hH_open, hH_sub, _, hH_cl, _⟩ := L0393.aux_L0013 hM3
  let O_target : ι → Set X := fun i => (U i ∩ G (F i) (n i)) ∩ Mᶜ
  have hO_open : ∀ i : ι, IsOpen (O_target i) := fun i =>
    ((hU_isOpen i).inter (hG.1 (F i) (hF_cl i) (n i)).1).inter hM.isOpen_compl
  have hF_sub_O : ∀ i : ι, F i ⊆ O_target i := by
    intro i x hx
    refine ⟨⟨hF_sub_U i hx, (hG.1 (F i) (hF_cl i) (n i)).2.2 ((hG.1 (F i) (hF_cl i) (n i)).2.1 hx)⟩,
      fun hxM => ?_⟩
    have : x ∈ F i ∩ M := ⟨hx, hxM⟩
    rw [i.prop.2.2] at this; exact this
  let N : ι → Set X := fun i => H_mn (F i) (O_target i)ᶜ
  have hN_prop : ∀ i : ι, IsOpen (N i) ∧ F i ⊆ N i ∧ closure (N i) ⊆ O_target i := by
    intro i
    have hdisj : Disjoint (F i) (O_target i)ᶜ :=
      Set.disjoint_compl_right_iff_subset.mpr (hF_sub_O i)
    refine ⟨hH_open _ _ (hF_cl i) (hO_open i).isClosed_compl,
      hH_sub _ _ (hF_cl i) (hO_open i).isClosed_compl hdisj, ?_⟩
    simpa [compl_compl] using hH_cl _ _ (hF_cl i) (hO_open i).isClosed_compl hdisj
  have h𝒞_exists : ∀ i : ι, ∃ 𝒞_i : Set (Set X),
      (∀ C ∈ 𝒞_i, IsClosed C) ∧ IsClosurePreserving 𝒞_i ∧
      (∀ C ∈ 𝒞_i, F i ⊆ interior C) ∧ (∀ C ∈ 𝒞_i, C ⊆ closure (N i)) ∧
      (∀ O : Set X, IsOpen O → F i ⊆ O → ∃ C ∈ 𝒞_i, C ⊆ O) := by
    intro i
    obtain ⟨𝒞₀, h𝒞₀_cl, h𝒞₀_cp, h𝒞₀_int, h𝒞₀_base⟩ := L0393.aux_L0270_base hM3 (F i) (hF_cl i)
    refine ⟨{C ∈ 𝒞₀ | C ⊆ closure (N i)},
      fun C hC => h𝒞₀_cl C hC.1, L0393.isCP_mono h𝒞₀_cp (fun _ hC => hC.1),
      fun C hC => h𝒞₀_int C hC.1, fun C hC => hC.2, fun O hO hFO => ?_⟩
    obtain ⟨C, hC, hsub⟩ := h𝒞₀_base (O ∩ N i) (hO.inter (hN_prop i).1)
      (Set.subset_inter hFO (hN_prop i).2.1)
    exact ⟨C, ⟨hC, hsub.trans (Set.inter_subset_right.trans subset_closure)⟩,
      hsub.trans Set.inter_subset_left⟩
  choose 𝒞 h𝒞_cl h𝒞_cp h𝒞_int h𝒞_subN h𝒞_base using h𝒞_exists
  let I_B : Set X → Set ι := fun B => {i : ι | F i ⊆ B}
  let 𝒲 : Set X → Set (Set X) := fun B =>
    {W | ∃ δ : ι → Set X, (∀ i ∈ I_B B, δ i ∈ 𝒞 i) ∧ W = B ∪ ⋃ i ∈ I_B B, δ i}
  have h𝒜'_cl : ∀ 𝒜' ⊆ ⋃ B ∈ ℬ, 𝒲 B, IsClosed (⋃₀ 𝒜') := by
    intro 𝒜' h𝒜'
    have hrep : ∀ W : ↥𝒜', ∃ (B : Set X) (δ : ι → Set X),
        B ∈ ℬ ∧ (∀ i ∈ I_B B, δ i ∈ 𝒞 i) ∧ W.val = B ∪ ⋃ i ∈ I_B B, δ i := fun W => by
      obtain ⟨B, hB, δ, hδ, hW⟩ := Set.mem_iUnion₂.mp (h𝒜' W.prop)
      exact ⟨B, δ, hB, hδ, hW⟩
    choose B_of δ_of hB_mem hδ_mem hW_eq using hrep
    let K : Set X := ⋃ W : ↥𝒜', B_of W
    have hK_cl : IsClosed K := by
      have heq : K = ⋃₀ (Set.range B_of) := by ext x; simp [K]
      rw [heq]
      exact L0393.isClosed_sUnion_of_isCP hℬ_cl hℬ_cp (by rintro _ ⟨W, rfl⟩; exact hB_mem W)
    let J : Set ι := {i : ι | ∃ W : ↥𝒜', i ∈ I_B (B_of W)}
    let 𝒮 : ι → Set (Set X) := fun i =>
      {C | ∃ W : ↥𝒜', i ∈ I_B (B_of W) ∧ C = δ_of W i}
    let H : ι → Set X := fun i => ⋃₀ 𝒮 i
    have h𝒮_sub : ∀ i : ι, 𝒮 i ⊆ 𝒞 i := by rintro i _ ⟨W, hi, rfl⟩; exact hδ_mem W i hi
    have hclosed := L0393.aux_L0390 G hG.1 hG.2.1 hG.2.2.1 ι n F U H hF_cl
      (fun i => L0393.isClosed_sUnion_of_isCP (h𝒞_cl i) (h𝒞_cp i) (h𝒮_sub i))
      (fun i x ⟨C, hC, hxC⟩ => ((hN_prop i).2.2 (h𝒞_subN i C (h𝒮_sub i hC) hxC)).1)
      hU_lf K hK_cl J (by rintro i ⟨W, hi⟩ x hx; exact Set.mem_iUnion.mpr ⟨W, hi hx⟩)
    have heq : ⋃₀ 𝒜' = K ∪ ⋃ i ∈ J, H i := by
      ext x
      constructor
      · rintro ⟨W, hW, hx⟩
        have hWeq := hW_eq ⟨W, hW⟩; dsimp only at hWeq; rw [hWeq] at hx
        rcases hx with hxB | hxU
        · exact Or.inl (Set.mem_iUnion.mpr ⟨⟨W, hW⟩, hxB⟩)
        · obtain ⟨i, hi, hxi⟩ := Set.mem_iUnion₂.mp hxU
          exact Or.inr (Set.mem_iUnion₂.mpr ⟨i, ⟨⟨W, hW⟩, hi⟩,
            δ_of ⟨W, hW⟩ i, ⟨⟨W, hW⟩, hi, rfl⟩, hxi⟩)
      · rintro (hxK | hxH)
        · obtain ⟨W, hxB⟩ := Set.mem_iUnion.mp hxK
          exact ⟨W.val, W.prop, by rw [hW_eq W]; exact Or.inl hxB⟩
        · obtain ⟨i, _, C, ⟨W, hi, rfl⟩, hxC⟩ := Set.mem_iUnion₂.mp hxH
          exact ⟨W.val, W.prop, by rw [hW_eq W]; exact Or.inr (Set.mem_iUnion₂.mpr ⟨i, hi, hxC⟩)⟩
    rwa [heq]
  have h𝒲_cl : ∀ B ∈ ℬ, ∀ W ∈ 𝒲 B, IsClosed W := fun B hB W hW => by
    simpa [Set.sUnion_singleton] using h𝒜'_cl {W}
      (Set.singleton_subset_iff.mpr (Set.mem_iUnion₂.mpr ⟨B, hB, hW⟩))
  refine ⟨𝒲, h𝒲_cl,
    L0393.isCP_of_isClosed_sUnion (fun W hW =>
      let ⟨B, hB, hWB⟩ := Set.mem_iUnion₂.mp hW; h𝒲_cl B hB W hWB) h𝒜'_cl,
    ?_, ?_⟩
  · rintro B hB W ⟨δ, hδ, rfl⟩
    refine ⟨Set.subset_union_left, ?_, ?_⟩
    · ext x; simp only [Set.mem_inter_iff, Set.mem_union, Set.mem_iUnion, exists_prop]
      exact ⟨fun ⟨h, hxM⟩ => h.elim (fun hxB => ⟨hxB, hxM⟩)
          (fun ⟨i, hi, hxi⟩ => (((hN_prop i).2.2 (h𝒞_subN i (δ i) (hδ i hi) hxi)).2 hxM).elim),
        fun ⟨hxB, hxM⟩ => ⟨Or.inl hxB, hxM⟩⟩
    · rintro x ⟨hxB, hxM⟩
      obtain ⟨k, F₀, hF₀k, hxF₀⟩ := hℱ_cov x
      have hF₀B : F₀ ⊆ B := hℱ_adapt k F₀ hF₀k B (Or.inr hB) ⟨x, hxF₀, hxB⟩
      have hF₀M : F₀ ∩ M = ∅ := by
        by_contra hne
        exact hxM (hℱ_adapt k F₀ hF₀k M (Or.inl rfl) (Set.ne_empty_iff_nonempty.mp hne) hxF₀)
      let i : ι := ⟨(k, F₀), hF₀k, ⟨x, hxF₀⟩, hF₀M⟩
      exact interior_mono
        (Set.Subset.trans (Set.subset_biUnion_of_mem (u := δ) hF₀B) Set.subset_union_right)
        (h𝒞_int i (δ i) (hδ i hF₀B) hxF₀)
  · intro B _ U' hU' _ hBMU
    classical
    have hchoose : ∀ i : ι, i ∈ I_B B → ∃ C ∈ 𝒞 i, C ⊆ U' := fun i hi =>
      h𝒞_base i U' hU' fun x hx => hBMU ⟨hi hx, fun hxM => by
        have : x ∈ F i ∩ M := ⟨hx, hxM⟩
        rw [i.prop.2.2] at this; exact this⟩
    let δ : ι → Set X := fun i => if h : i ∈ I_B B then Classical.choose (hchoose i h) else ∅
    refine ⟨B ∪ ⋃ i ∈ I_B B, δ i,
      ⟨δ, fun i h => by
        dsimp only [δ]; rw [dite_eq_left h]
        exact (Classical.choose_spec (hchoose i h)).1, rfl⟩,
      fun x ⟨h, hxM⟩ => h.elim (fun hxB => hBMU ⟨hxB, hxM⟩) fun hxU => by
        obtain ⟨i, hi, hxi⟩ := Set.mem_iUnion₂.mp hxU
        dsimp only [δ] at hxi; rw [dite_eq_left hi] at hxi
        exact (Classical.choose_spec (hchoose i hi)).2 hxi⟩

/-! ## Proof of `Proj.L0393` -/

/-- Ledger `L-0393`. -/
theorem L0393 : L0393.Stmt := by
  classical
  intro X _ hM3 hP M hM_cl hM_dense ℬ hℬ_sub hℬ_cl hℬ_cp
  obtain ⟨hT1, hReg⟩ := L0393.aux_L0002 hM3
  have : T1Space X := hT1
  have : RegularSpace X := hReg
  obtain ⟨G, hG⟩ := L0393.aux_L0007 hM3
  -- Step 1: disjoint σ-closed-discrete set `D = ⋃ n, D' n ⊆ M` with `cl (B ∩ D) = B`.
  obtain ⟨D_raw, hD_raw_loc, hD_raw_sub, hD_raw_dense⟩ :=
    L0393.aux_L0186 hM3 ℬ hℬ_cl hℬ_cp M
  let D' : ℕ → Set X := fun n => D_raw n \ ⋃ k < n, D_raw k
  let D : Set X := ⋃ n : ℕ, D' n
  have hD_eq : D = ⋃ n : ℕ, D_raw n := by
    apply Set.Subset.antisymm
    · exact Set.iUnion_mono fun _ => Set.sdiff_subset
    · intro x hx
      have hex : ∃ n : ℕ, x ∈ D_raw n := Set.mem_iUnion.mp hx
      refine Set.mem_iUnion.mpr ⟨Nat.find hex, Nat.find_spec hex, ?_⟩
      intro hmem
      obtain ⟨k, hkn, hxk⟩ := Set.mem_iUnion₂.mp hmem
      exact Nat.find_min hex hkn hxk
  have hD_sub : D ⊆ M := hD_eq ▸ hD_raw_sub
  have hD_cl_eq : ∀ B ∈ ℬ, closure (B ∩ D) = B := by
    intro B hB
    rw [hD_eq, hD_raw_dense B hB, Set.inter_eq_left.mpr (hℬ_sub B hB), (hℬ_cl B hB).closure_eq]
  have hD'_disj : ∀ {m n : ℕ} {x : X}, x ∈ D' m → x ∈ D' n → m = n := by
    intro m n x hm hn
    by_contra hne
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · exact hn.2 (Set.mem_iUnion₂.mpr ⟨m, hlt, hm.1⟩)
    · exact hm.2 (Set.mem_iUnion₂.mpr ⟨n, hgt, hn.1⟩)
  -- Step 2: discrete open expansion `U_p` and regular open neighborhood `N_p` for each `p ∈ D`.
  have hU_exists : ∀ n : ℕ, ∃ U_n : ↥(D' n) → Set X,
      (∀ p : ↥(D' n), IsOpen (U_n p)) ∧
      (∀ z : X, ∃ O' : Set X, IsOpen O' ∧ z ∈ O' ∧
        {p : ↥(D' n) | (O' ∩ U_n p).Nonempty}.Subsingleton) ∧
      (∀ p : ↥(D' n), ({p.val} : Set X) ⊆ U_n p ∧ U_n p ⊆ Set.univ) := by
    intro n
    refine L0393.aux_L0024 hM3 ↥(D' n) (fun p => {p.val}) (fun _ => Set.univ)
      (fun _ => isClosed_singleton) ?_ (fun _ => isOpen_univ) (fun _ => Set.subset_univ _)
    intro z
    obtain ⟨O, hO, hzO, hss⟩ := hD_raw_loc n z
    refine ⟨O, hO, hzO, ?_⟩
    rintro p₁ ⟨y₁, hy₁O, rfl⟩ p₂ ⟨y₂, hy₂O, rfl⟩
    exact Subtype.ext (hss ⟨hy₁O, p₁.prop.1⟩ ⟨hy₂O, p₂.prop.1⟩)
  choose U_raw hU_open hU_disc hU_sub using hU_exists
  let n_of : ↥D → ℕ := fun p => Classical.choose (Set.mem_iUnion.mp p.prop)
  have hp_mem_D' : ∀ p : ↥D, p.val ∈ D' (n_of p) :=
    fun p => Classical.choose_spec (Set.mem_iUnion.mp p.prop)
  let U_p : ↥D → Set X := fun p => U_raw (n_of p) ⟨p.val, hp_mem_D' p⟩
  have hU_p_open : ∀ p : ↥D, IsOpen (U_p p) := fun p => hU_open (n_of p) ⟨p.val, hp_mem_D' p⟩
  have hU_p_mem : ∀ p : ↥D, p.val ∈ U_p p := fun p =>
    (hU_sub (n_of p) ⟨p.val, hp_mem_D' p⟩).1 rfl
  have hU_lf : ∀ m : ℕ, LocallyFinite (fun p : {p : ↥D // n_of p = m} => U_p p.val) := by
    intro m z
    obtain ⟨O', hO', hzO', hss⟩ := hU_disc m z
    refine ⟨O', hO'.mem_nhds hzO', Set.Subsingleton.finite ?_⟩
    rintro ⟨p₁, hm₁⟩ hne₁ ⟨p₂, hm₂⟩ hne₂
    have h1 : p₁.val ∈ D' m := hm₁ ▸ hp_mem_D' p₁
    have h2 : p₂.val ∈ D' m := hm₂ ▸ hp_mem_D' p₂
    have hU1 : U_p p₁ = U_raw m ⟨p₁.val, h1⟩ := by
      dsimp only [U_p]; generalize_proofs; subst hm₁; rfl
    have hU2 : U_p p₂ = U_raw m ⟨p₂.val, h2⟩ := by
      dsimp only [U_p]; generalize_proofs; subst hm₂; rfl
    change (U_p p₁ ∩ O').Nonempty at hne₁
    change (U_p p₂ ∩ O').Nonempty at hne₂
    rw [hU1] at hne₁; rw [hU2] at hne₂
    have heq : (⟨p₁.val, h1⟩ : ↥(D' m)) = ⟨p₂.val, h2⟩ :=
      hss (let ⟨x, hx⟩ := hne₁; ⟨x, hx.2, hx.1⟩) (let ⟨x, hx⟩ := hne₂; ⟨x, hx.2, hx.1⟩)
    have hval : p₁.val = p₂.val := congrArg (Subtype.val : ↥(D' m) → X) heq
    exact Subtype.ext (Subtype.ext hval)
  have hN_exists : ∀ p : ↥D, ∃ N : Set X,
      IsOpen N ∧ p.val ∈ N ∧ closure N ⊆ U_p p ∩ G {p.val} (n_of p) := by
    intro p
    let W : Set X := U_p p ∩ G {p.val} (n_of p)
    have hW_open : IsOpen W := (hU_p_open p).inter (hG.1 {p.val} isClosed_singleton (n_of p)).1
    have hpW : p.val ∈ W := ⟨hU_p_mem p,
      (hG.1 {p.val} isClosed_singleton (n_of p)).2.2
        ((hG.1 {p.val} isClosed_singleton (n_of p)).2.1 rfl)⟩
    obtain ⟨s, hs, t, ht, hst⟩ := Filter.disjoint_iff.mp
      (hReg.regular hW_open.isClosed_compl (fun h => h hpW))
    obtain ⟨N, hNt, hN_open, hpN⟩ := mem_nhds_iff.mp ht
    have hWc_int : Wᶜ ⊆ interior s := subset_interior_iff_mem_nhdsSet.mpr hs
    refine ⟨N, hN_open, hpN, ?_⟩
    have hcl_sub : closure N ⊆ (interior s)ᶜ :=
      closure_minimal (fun x hxN hxs =>
        Set.disjoint_left.mp hst (interior_subset hxs) (hNt hxN))
        isOpen_interior.isClosed_compl
    intro x hx
    by_contra hxW
    exact hcl_sub hx (hWc_int hxW)
  choose N_p hN_open hN_mem hN_cl using hN_exists
  -- Step 3: apply property (P) at each `p ∈ D` to obtain `𝒢 p`.
  have h𝒢_exists : ∀ p : ↥D, ∃ 𝒢_p : Set (Set X),
      (∀ C ∈ 𝒢_p, IsClosed C) ∧
      IsClosurePreserving 𝒢_p ∧
      (∀ C ∈ 𝒢_p, p.val ∈ C ∧ C ⊆ closure (N_p p)) ∧
      (∀ C ∈ 𝒢_p, C = closure (C ∩ Mᶜ)) ∧
      (∀ V : Set X, IsOpen V → p.val ∈ V → ∃ C ∈ 𝒢_p, p.val ∈ C ∧ C ⊆ V) := by
    intro p
    have hp_bdry : p.val ∈ closure Mᶜ \ Mᶜ :=
      ⟨hM_dense p.val, fun h => h (hD_sub p.prop)⟩
    obtain ⟨ℬ₀, hℬ₀_cl, hℬ₀_cp, hℬ₀_loc, hℬ₀_reg⟩ :=
      hP Mᶜ hM_cl.isOpen_compl p.val hp_bdry
    refine ⟨{C ∈ ℬ₀ | p.val ∈ C ∧ C ⊆ closure (N_p p)},
      fun C hC => hℬ₀_cl C hC.1,
      L0393.isCP_mono hℬ₀_cp (fun _ hC => hC.1),
      fun C hC => hC.2,
      fun C hC => hℬ₀_reg C hC.1,
      fun V hV hpV => ?_⟩
    obtain ⟨C, hC, hpC, hCsub⟩ := hℬ₀_loc (V ∩ N_p p) (hV.inter (hN_open p)) ⟨hpV, hN_mem p⟩
    exact ⟨C, ⟨hC, hpC, hCsub.trans (Set.inter_subset_right.trans subset_closure)⟩,
      hpC, hCsub.trans Set.inter_subset_left⟩
  choose 𝒢 h𝒢_cl h𝒢_cp h𝒢_mem h𝒢_reg h𝒢_loc using h𝒢_exists
  -- Step 4: define `𝒲' B`.
  let I_B : Set X → Set ↥D := fun B => {p : ↥D | p.val ∈ B}
  let 𝒲' : Set X → Set (Set X) := fun B =>
    {W' | ∃ δ : ↥D → Set X, (∀ p ∈ I_B B, δ p ∈ 𝒢 p) ∧ W' = B ∪ ⋃ p ∈ I_B B, δ p}
  -- Step 5: `⋃ B ∈ ℬ, 𝒲' B` is a closure-preserving family of closed sets.
  have h𝒜'_cl : ∀ 𝒜' ⊆ ⋃ B ∈ ℬ, 𝒲' B, IsClosed (⋃₀ 𝒜') := by
    intro 𝒜' h𝒜'
    have hrep : ∀ W' : ↥𝒜', ∃ (B : Set X) (δ : ↥D → Set X),
        B ∈ ℬ ∧ (∀ p ∈ I_B B, δ p ∈ 𝒢 p) ∧ W'.val = B ∪ ⋃ p ∈ I_B B, δ p := fun W' => by
      obtain ⟨B, hB, δ, hδ, hW'⟩ := Set.mem_iUnion₂.mp (h𝒜' W'.prop)
      exact ⟨B, δ, hB, hδ, hW'⟩
    choose B_of δ_of hB_mem hδ_mem hW'_eq using hrep
    let K : Set X := ⋃ W' : ↥𝒜', B_of W'
    have hK_cl : IsClosed K := by
      have heq : K = ⋃₀ (Set.range B_of) := by ext x; simp [K]
      rw [heq]
      exact L0393.isClosed_sUnion_of_isCP hℬ_cl hℬ_cp (by rintro _ ⟨W', rfl⟩; exact hB_mem W')
    let J : Set ↥D := {p : ↥D | ∃ W' : ↥𝒜', p ∈ I_B (B_of W')}
    let 𝒮 : ↥D → Set (Set X) := fun p =>
      {C | ∃ W' : ↥𝒜', p ∈ I_B (B_of W') ∧ C = δ_of W' p}
    let H : ↥D → Set X := fun p => ⋃₀ 𝒮 p
    have h𝒮_sub : ∀ p : ↥D, 𝒮 p ⊆ 𝒢 p := by rintro p _ ⟨W', hp, rfl⟩; exact hδ_mem W' p hp
    have hclosed := L0393.aux_L0390 G hG.1 hG.2.1 hG.2.2.1
      ↥D n_of (fun p => {p.val}) U_p H
      (fun _ => isClosed_singleton)
      (fun p => L0393.isClosed_sUnion_of_isCP (h𝒢_cl p) (h𝒢_cp p) (h𝒮_sub p))
      (fun p x ⟨C, hC, hxC⟩ => hN_cl p ((h𝒢_mem p C (h𝒮_sub p hC)).2 hxC))
      hU_lf K hK_cl J (by rintro p ⟨W', hp⟩ _ rfl; exact Set.mem_iUnion.mpr ⟨W', hp⟩)
    have heq : ⋃₀ 𝒜' = K ∪ ⋃ p ∈ J, H p := by
      ext x
      constructor
      · rintro ⟨W', hW', hx⟩
        have hW'eq := hW'_eq ⟨W', hW'⟩; dsimp only at hW'eq; rw [hW'eq] at hx
        rcases hx with hxB | hxU
        · exact Or.inl (Set.mem_iUnion.mpr ⟨⟨W', hW'⟩, hxB⟩)
        · obtain ⟨p, hp, hxp⟩ := Set.mem_iUnion₂.mp hxU
          exact Or.inr (Set.mem_iUnion₂.mpr ⟨p, ⟨⟨W', hW'⟩, hp⟩,
            δ_of ⟨W', hW'⟩ p, ⟨⟨W', hW'⟩, hp, rfl⟩, hxp⟩)
      · rintro (hxK | hxH)
        · obtain ⟨W', hxB⟩ := Set.mem_iUnion.mp hxK
          exact ⟨W'.val, W'.prop, by rw [hW'_eq W']; exact Or.inl hxB⟩
        · obtain ⟨p, _, C, ⟨W', hp, rfl⟩, hxC⟩ := Set.mem_iUnion₂.mp hxH
          exact ⟨W'.val, W'.prop, by rw [hW'_eq W']; exact Or.inr (Set.mem_iUnion₂.mpr ⟨p, hp, hxC⟩)⟩
    rwa [heq]
  have h𝒲'_cl : ∀ B ∈ ℬ, ∀ W' ∈ 𝒲' B, IsClosed W' := fun B hB W' hW' => by
    simpa [Set.sUnion_singleton] using h𝒜'_cl {W'}
      (Set.singleton_subset_iff.mpr (Set.mem_iUnion₂.mpr ⟨B, hB, hW'⟩))
  let ℬ'' : Set (Set X) := ⋃ B ∈ ℬ, 𝒲' B
  have hℬ''_cl : ∀ W' ∈ ℬ'', IsClosed W' := fun W' hW' => by
    obtain ⟨B, hB, hW'B⟩ := Set.mem_iUnion₂.mp hW'
    exact h𝒲'_cl B hB W' hW'B
  have hℬ''_cp : IsClosurePreserving ℬ'' := L0393.isCP_of_isClosed_sUnion hℬ''_cl h𝒜'_cl
  -- Step 6: every `W' ∈ 𝒲' B` satisfies `W' = closure (W' \ M)`.
  have h𝒲'_reg : ∀ B ∈ ℬ, ∀ W' ∈ 𝒲' B, W' = closure (W' \ M) := by
    rintro B hB W' ⟨δ, hδ, rfl⟩
    let W'set : Set X := B ∪ ⋃ p ∈ I_B B, δ p
    have hW'_isCl : IsClosed W'set := h𝒲'_cl B hB W'set ⟨δ, hδ, rfl⟩
    apply Set.Subset.antisymm
    · have hδ_sub : ∀ p ∈ I_B B, δ p ⊆ closure (W'set \ M) := fun p hp => by
        rw [h𝒢_reg p (δ p) (hδ p hp)]
        refine closure_mono fun x ⟨hxδ, hxM⟩ => ⟨Or.inr (Set.mem_iUnion₂.mpr ⟨p, hp, hxδ⟩), hxM⟩
      have hB_sub : B ⊆ closure (W'set \ M) := by
        rw [← hD_cl_eq B hB]
        refine closure_minimal (fun x ⟨hxB, hxD⟩ => ?_) isClosed_closure
        let p : ↥D := ⟨x, hxD⟩
        exact hδ_sub p hxB (h𝒢_mem p (δ p) (hδ p hxB)).1
      exact Set.union_subset hB_sub (Set.iUnion₂_subset hδ_sub)
    · exact closure_minimal Set.sdiff_subset hW'_isCl
  -- Step 7: for every open `U ⊇ B`, there exists `W' ∈ 𝒲' B` with `W' ⊆ U`.
  have h𝒲'_base : ∀ B ∈ ℬ, ∀ U : Set X, IsOpen U → B ⊆ U → ∃ W' ∈ 𝒲' B, W' ⊆ U := by
    intro B _ U hU hBU
    have hchoose : ∀ p : ↥D, p ∈ I_B B → ∃ C ∈ 𝒢 p, p.val ∈ C ∧ C ⊆ U :=
      fun p hp => h𝒢_loc p U hU (hBU hp)
    let δ : ↥D → Set X := fun p => if h : p ∈ I_B B then Classical.choose (hchoose p h) else ∅
    refine ⟨B ∪ ⋃ p ∈ I_B B, δ p,
      ⟨δ, fun p h => by dsimp only [δ]; rw [dite_eq_left h]; exact (Classical.choose_spec (hchoose p h)).1, rfl⟩,
      Set.union_subset hBU (Set.iUnion₂_subset fun p h => by
        dsimp only [δ]; rw [dite_eq_left h]; exact (Classical.choose_spec (hchoose p h)).2.2)⟩
  -- Step 8: apply `aux_L0392` to `M` and `ℬ''`.
  obtain ⟨𝒲'', h𝒲''_cl, h𝒲''_cp, h𝒲''_ii, h𝒲''_iii⟩ :=
    L0393.aux_L0392 hM3 M hM_cl ℬ'' hℬ''_cl hℬ''_cp
  let 𝒲 : Set X → Set (Set X) := fun B => ⋃ W' ∈ 𝒲' B, 𝒲'' W'
  have hunion_eq : (⋃ B ∈ ℬ, 𝒲 B) = ⋃ W' ∈ ℬ'', 𝒲'' W' := by
    ext W
    simp only [𝒲, ℬ'', Set.mem_iUnion, exists_prop]
    exact ⟨fun ⟨B, hB, W', hW', hW⟩ => ⟨W', ⟨B, hB, hW'⟩, hW⟩,
      fun ⟨W', ⟨B, hB, hW'⟩, hW⟩ => ⟨B, hB, W', hW', hW⟩⟩
  refine ⟨𝒲, ?_, ?_, ?_, ?_⟩
  -- Closedness
  · intro B hB W hW
    obtain ⟨W', hW', hWW'⟩ := Set.mem_iUnion₂.mp hW
    exact h𝒲''_cl W' (Set.mem_iUnion₂.mpr ⟨B, hB, hW'⟩) W hWW'
  -- (i) CP
  · rwa [hunion_eq]
  -- (ii) `B ⊆ W` and `closure (interior W) ∩ M = W ∩ M`
  · intro B hB W hW
    obtain ⟨W', hW'B, hWW'⟩ := Set.mem_iUnion₂.mp hW
    have hW'_mem : W' ∈ ℬ'' := Set.mem_iUnion₂.mpr ⟨B, hB, hW'B⟩
    have hW_isCl : IsClosed W := h𝒲''_cl W' hW'_mem W hWW'
    obtain ⟨hW'W, hWM, hW'_int⟩ := h𝒲''_ii W' hW'_mem W hWW'
    have hBW' : B ⊆ W' := by
      rcases hW'B with ⟨δ, _, rfl⟩; exact Set.subset_union_left
    refine ⟨hBW'.trans hW'W, Set.Subset.antisymm
      (Set.inter_subset_inter_left M (closure_minimal interior_subset hW_isCl)) ?_⟩
    intro x hxWM
    have hxW' : x ∈ W' := (hWM ▸ hxWM).1
    refine ⟨?_, hxWM.2⟩
    rw [h𝒲'_reg B hB W' hW'B] at hxW'
    exact closure_mono hW'_int hxW'
  -- (iii) neighborhood base property
  · intro B hB U hU hBU
    obtain ⟨W', hW'B, hW'U⟩ := h𝒲'_base B hB U hU hBU
    have hW'_mem : W' ∈ ℬ'' := Set.mem_iUnion₂.mpr ⟨B, hB, hW'B⟩
    obtain ⟨W, hWW', hW_sub⟩ := h𝒲''_iii W' hW'_mem (U \ M)
      (hU.sdiff hM_cl) (fun _ h => h.2) (Set.sdiff_subset_sdiff_left hW'U)
    refine ⟨W, Set.mem_iUnion₂.mpr ⟨W', hW'B, hWW'⟩, fun x hxW => ?_⟩
    by_cases hxM : x ∈ M
    · have hWM := (h𝒲''_ii W' hW'_mem W hWW').2.1
      have : x ∈ W' ∩ M := hWM ▸ ⟨hxW, hxM⟩
      exact hW'U this.1
    · exact (hW_sub ⟨hxW, hxM⟩).1

end Proj
