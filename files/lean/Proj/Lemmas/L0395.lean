import Proj.Statements.L0395
import Proj.Lemmas.L0394

/-!
# Proof of Lemma `L-0395`

Formalizes ledger lemma `L-0395`.

Only `Proj.Statements.L0395` and `Proj.Lemmas.L0394` are imported to keep the `Proj.*`
import closure small; the needed facts from `L-0004`, `L-0005`, `L-0297` (open case;
regularity from `L-0002` is not needed), `L-0007`, `L-0013`, and `L-0391` are inlined
as `private` helpers below.
-/

namespace Proj

private lemma L0395.isClosed_sUnion_of_isCP {X : Type*} [TopologicalSpace X]
    {ℬ 𝒜' : Set (Set X)} (hcl : ∀ B ∈ ℬ, IsClosed B) (hcp : IsClosurePreserving ℬ)
    (hsub : 𝒜' ⊆ ℬ) : IsClosed (⋃₀ 𝒜') := by
  have heq : closure (⋃₀ 𝒜') = ⋃₀ 𝒜' := by
    rw [hcp 𝒜' hsub, Set.sUnion_eq_biUnion]
    exact Set.iUnion₂_congr fun A hA => (hcl A (hsub hA)).closure_eq
  exact heq ▸ isClosed_closure

private lemma L0395.isCP_of_isClosed_sUnion {X : Type*} [TopologicalSpace X]
    {ℬ : Set (Set X)} (hcl : ∀ B ∈ ℬ, IsClosed B)
    (hs : ∀ 𝒜' ⊆ ℬ, IsClosed (⋃₀ 𝒜')) : IsClosurePreserving ℬ := by
  intro 𝒜' hsub
  rw [(hs 𝒜' hsub).closure_eq, Set.sUnion_eq_biUnion]
  exact Set.iUnion₂_congr fun A hA => (hcl A (hsub hA)).closure_eq.symm

/-- Inline of `L-0004` + `L-0005`: any subspace of an `M₃` space is `M₃`. -/
private lemma L0395.aux_subspace_M3 {X : Type} [TopologicalSpace X] (Y : Set X)
    (hM3 : IsM3 X) : IsM3 Y := by
  rcases hM3 with ⟨hT1, S, hS1, hS2⟩
  let Wtilde : Set X → Set X := fun W => (closure (Y \ W))ᶜ
  have hWopen_tilde : ∀ W : Set X, IsOpen (Wtilde W) := fun _ => isClosed_closure.isOpen_compl
  have hWmono_tilde : ∀ W₁ W₂ : Set X, W₁ ⊆ W₂ → Wtilde W₁ ⊆ Wtilde W₂ := fun _ _ h12 =>
    Set.compl_subset_compl.mpr (closure_mono (Set.sdiff_subset_sdiff_right h12))
  have hWeq_tilde : ∀ W : Set X, W ⊆ Y → IsOpen (Subtype.val ⁻¹' W : Set Y) →
      Wtilde W ∩ Y = W := by
    intro W hWY hWopen
    rw [isOpen_induced_iff] at hWopen
    rcases hWopen with ⟨U, hUopen, hUeq⟩
    ext x
    constructor
    · rintro ⟨hxcl, hxY⟩
      by_contra hxnW
      exact hxcl (subset_closure ⟨hxY, hxnW⟩)
    · intro hxW
      have hxY : x ∈ Y := hWY hxW
      have hsub : Y \ W ⊆ Uᶜ := by
        rintro y ⟨hyY, hynW⟩ hyU
        have hy' : (⟨y, hyY⟩ : Y) ∈ Subtype.val ⁻¹' U := hyU
        rw [hUeq] at hy'
        exact hynW hy'
      have hcl : closure (Y \ W) ⊆ Uᶜ := closure_minimal hsub hUopen.isClosed_compl
      have hxU : (⟨x, hxY⟩ : Y) ∈ Subtype.val ⁻¹' U := by
        rw [hUeq]
        exact hxW
      exact ⟨fun hxcl => hcl hxcl hxU, hxY⟩
  have hcl_sub : ∀ A : Set Y, closure A ⊆ Subtype.val ⁻¹' closure (Subtype.val '' A) := by
    intro A
    exact closure_minimal (fun z hz => subset_closure ⟨z, hz, rfl⟩)
      (isClosed_closure.preimage continuous_subtypeVal)
  refine ⟨inferInstance, fun W n => Subtype.val ⁻¹' S (Wtilde (Subtype.val '' W)) n, ?_, ?_⟩
  · intro W hWopen
    have hWt_open : IsOpen (Wtilde (Subtype.val '' W)) := hWopen_tilde _
    rcases hS1 (Wtilde (Subtype.val '' W)) hWt_open with ⟨hSn_open, hSunion, hScl_union⟩
    have hpre_eq : Subtype.val ⁻¹' (Wtilde (Subtype.val '' W)) = W := by
      have hWeq : Wtilde (Subtype.val '' W) ∩ Y = Subtype.val '' W :=
        hWeq_tilde (Subtype.val '' W) (Subtype.coe_image_subset Y W) (by
          simpa [Subtype.val_injective.preimage_image] using hWopen)
      ext y
      constructor
      · intro hy
        have hy' : y.val ∈ Wtilde (Subtype.val '' W) ∩ Y := ⟨hy, y.property⟩
        rw [hWeq] at hy'
        rcases hy' with ⟨z, hzW, hzy⟩
        exact Subtype.ext hzy ▸ hzW
      · intro hyW
        have hy' : y.val ∈ Subtype.val '' W := ⟨y, hyW, rfl⟩
        rw [← hWeq] at hy'
        exact hy'.1
    have hUnion : W = ⋃ n : ℕ, Subtype.val ⁻¹' S (Wtilde (Subtype.val '' W)) n := by
      rw [← Set.preimage_iUnion, ← hSunion, hpre_eq]
    refine ⟨fun n => (hSn_open n).preimage continuous_subtypeVal, hUnion, ?_⟩
    apply Set.Subset.antisymm
    · intro y hy
      rw [hUnion, Set.mem_iUnion] at hy
      rcases hy with ⟨n, hn⟩
      exact Set.mem_iUnion.mpr ⟨n, subset_closure hn⟩
    · intro y hy
      rw [Set.mem_iUnion] at hy
      rcases hy with ⟨n, hyn⟩
      let S_Wn : Set X := S (Wtilde (Subtype.val '' W)) n
      have hy_cl : y.val ∈ closure S_Wn :=
        closure_mono (Set.image_preimage_subset _ _) (hcl_sub (Subtype.val ⁻¹' S_Wn) hyn)
      have hy_Wt : y.val ∈ Wtilde (Subtype.val '' W) := by
        rw [hScl_union, Set.mem_iUnion]
        exact ⟨n, hy_cl⟩
      rw [← hpre_eq]
      exact hy_Wt
  · intro W₁ W₂ _ _ h12 n
    exact Set.preimage_mono
      (hS2 _ _ (hWopen_tilde _) (hWopen_tilde _) (hWmono_tilde _ _ (Set.image_mono h12)) n)

/-- Inline of the open-subspace case of `L-0297` (regularity is not needed). -/
private lemma L0395.aux_open_hasPropP {X : Type} [TopologicalSpace X] {Y : Set X}
    (hY : IsOpen Y) (hP : Aux.L0393.HasPropP X) : Aux.L0393.HasPropP Y := by
  intro O' hO' p hp
  have hpcl : (p : X) ∈ closure (Subtype.val '' O') := closure_subtype.mp hp.1
  have hO : IsOpen (Subtype.val '' O') := hY.isOpenMap_subtypeVal O' hO'
  have hpnot : (p : X) ∉ Subtype.val '' O' := by
    rintro ⟨q, hq, hqp⟩
    exact hp.2 (Subtype.val_injective hqp ▸ hq)
  obtain ⟨ℬ, hcl, hcp, hnb, heq⟩ := hP _ hO p ⟨hpcl, hpnot⟩
  refine ⟨(fun B : Set X => (Subtype.val ⁻¹' B : Set Y)) '' ℬ, ?_, ?_, ?_, ?_⟩
  · rintro _ ⟨B, hB, rfl⟩
    exact (hcl B hB).preimage continuous_subtypeVal
  · refine L0395.isCP_of_isClosed_sUnion ?_ ?_
    · rintro _ ⟨B, hB, rfl⟩
      exact (hcl B hB).preimage continuous_subtypeVal
    · intro 𝒜' h𝒜'
      let 𝒜 : Set (Set X) := {B | B ∈ ℬ ∧ (Subtype.val ⁻¹' B : Set Y) ∈ 𝒜'}
      have hunion : ⋃₀ 𝒜' = (Subtype.val ⁻¹' (⋃₀ 𝒜) : Set Y) := by
        ext y
        constructor
        · rintro ⟨A, hA, hy⟩
          obtain ⟨B, hB, rfl⟩ := h𝒜' hA
          exact ⟨B, ⟨hB, hA⟩, hy⟩
        · rintro ⟨B, hB, hy⟩
          exact ⟨_, hB.2, hy⟩
      rw [hunion]
      exact (L0395.isClosed_sUnion_of_isCP hcl hcp (by rintro B ⟨hB, _⟩; exact hB)).preimage
        continuous_subtypeVal
  · intro U hU hpU
    obtain ⟨UX, hUX, hUXU⟩ := isOpen_induced_iff.mp hU
    have hpUX : (p : X) ∈ UX := by
      rw [← hUXU] at hpU
      exact hpU
    obtain ⟨B, hB, hpB, hBsub⟩ := hnb UX hUX hpUX
    refine ⟨_, ⟨B, hB, rfl⟩, hpB, ?_⟩
    intro y hy
    rw [← hUXU]
    exact hBsub hy
  · rintro _ ⟨B, hB, rfl⟩
    ext y
    have himg : Subtype.val '' ((Subtype.val ⁻¹' B : Set Y) ∩ O') =
        B ∩ (Subtype.val '' O') := by
      rw [Set.inter_comm, Set.image_inter_preimage, Set.inter_comm]
    rw [closure_subtype, himg, ← heq B hB]
    rfl

/-- Inline of `L-0007` + `L-0013` + `L-0391`: monotone open expansion operator `T` for a
closed subset `X₁` of an `M₃` space. -/
private lemma L0395.aux_T {X : Type} [TopologicalSpace X] (hM3 : IsM3 X)
    {X₁ : Set X} (hX₁ : IsClosed X₁) :
    ∃ T : Set X → Set X,
      (∀ O : Set X, IsOpen O →
        IsOpen (T O) ∧ T O ⊆ O ∧ T O ∩ X₁ = O ∩ X₁ ∧ closure (T O) \ X₁ ⊆ O) ∧
      (∀ O O' : Set X, IsOpen O → IsOpen O' → O ⊆ O' → T O ⊆ T O') := by
  rcases hM3 with ⟨hT1, S, hS_prop, hS_mono⟩
  -- Closed-set neighborhood operator `G` (simplified from `L-0007`).
  let G : Set X → ℕ → Set X := fun F n => (⋃ k ∈ Finset.range (n + 1), closure (S Fᶜ k))ᶜ
  have hG_open : ∀ F : Set X, ∀ n : ℕ, IsOpen (G F n) := fun F n =>
    (isClosed_biUnion_finset fun _ _ => isClosed_closure).isOpen_compl
  have hG_sup : ∀ F : Set X, IsClosed F → ∀ n : ℕ, F ⊆ G F n := by
    intro F hF n
    have hcl_sub : (⋃ k ∈ Finset.range (n + 1), closure (S Fᶜ k)) ⊆ Fᶜ :=
      (Set.iUnion₂_subset fun k _ => Set.subset_iUnion (fun k => closure (S Fᶜ k)) k).trans
        (hS_prop Fᶜ hF.isOpen_compl).2.2.symm.subset
    simpa [G, compl_compl] using Set.compl_subset_compl.mpr hcl_sub
  have hG_anti : ∀ F : Set X, ∀ m n : ℕ, m ≤ n → G F n ⊆ G F m := by
    intro F m n hmn
    refine Set.compl_subset_compl.mpr ?_
    exact Set.biUnion_subset_biUnion_left fun k hk =>
      Finset.mem_range.mpr (lt_of_lt_of_le (Finset.mem_range.mp hk) (Nat.add_le_add_right hmn 1))
  have hG_mono : ∀ F₁ F₂ : Set X, IsClosed F₁ → IsClosed F₂ → F₁ ⊆ F₂ →
      ∀ n : ℕ, G F₁ n ⊆ G F₂ n := by
    intro F₁ F₂ hF₁ hF₂ h12 n
    refine Set.compl_subset_compl.mpr (Set.iUnion₂_mono fun k _ => closure_mono ?_)
    exact hS_mono F₂ᶜ F₁ᶜ hF₂.isOpen_compl hF₁.isOpen_compl (Set.compl_subset_compl.mpr h12) k
  have hG_inter : ∀ F : Set X, IsClosed F → (⋂ n : ℕ, closure (G F n)) ⊆ F := by
    intro F hF
    rcases hS_prop Fᶜ hF.isOpen_compl with ⟨hopen, hU, _⟩
    have heach : ∀ n : ℕ, closure (G F n) ⊆ (S Fᶜ n)ᶜ := fun n =>
      (hopen n).isClosed_compl.closure_subset_iff.mpr <|
        Set.compl_subset_compl.mpr fun x hx =>
          Set.mem_biUnion (Finset.mem_range.mpr (Nat.lt_succ_self n)) (subset_closure hx)
    calc
      (⋂ n : ℕ, closure (G F n)) ⊆ ⋂ n : ℕ, (S Fᶜ n)ᶜ := Set.iInter_mono heach
      _ = (⋃ n : ℕ, S Fᶜ n)ᶜ := (Set.compl_iUnion _).symm
      _ = Fᶜᶜ := by rw [← hU]
      _ = F := compl_compl F
  -- Monotone normality operator `H` (from `L-0013`).
  let H : Set X → Set X → Set X := fun A B => ⋃ n : ℕ, G A n \ closure (G B n)
  have hH_open : ∀ A B : Set X, IsOpen (H A B) := fun A B =>
    isOpen_iUnion fun n => (hG_open A n).inter isClosed_closure.isOpen_compl
  have hH_sup : ∀ A B : Set X, IsClosed A → IsClosed B → Disjoint A B → A ⊆ H A B := by
    intro A B hA hB hAB x hxA
    have hxB : x ∉ B := Set.disjoint_left.mp hAB hxA
    have hx_not : x ∉ ⋂ n : ℕ, closure (G B n) := fun h => hxB (hG_inter B hB h)
    simp only [Set.mem_iInter, not_forall] at hx_not
    rcases hx_not with ⟨n, hxn⟩
    exact Set.mem_iUnion.mpr ⟨n, hG_sup A hA n hxA, hxn⟩
  have hH_disj : ∀ A B : Set X, Disjoint (H A B) (H B A) := by
    intro A B
    rw [Set.disjoint_left]
    intro y hy1 hy2
    rcases Set.mem_iUnion.mp hy1 with ⟨n, hyAn, hyBn⟩
    rcases Set.mem_iUnion.mp hy2 with ⟨m, hyBm, hyAm⟩
    rcases le_total n m with hnm | hmn
    · exact hyBn (subset_closure (hG_anti B n m hnm hyBm))
    · exact hyAm (subset_closure (hG_anti A m n hmn hyAn))
  have hH_cl : ∀ A B : Set X, IsClosed A → IsClosed B → Disjoint A B →
      closure (H A B) ⊆ Bᶜ := by
    intro A B hA hB hAB
    exact ((hH_open B A).isClosed_compl.closure_subset_iff.mpr
      (hH_disj A B).subset_compl_right).trans
      (Set.compl_subset_compl.mpr (hH_sup B A hB hA hAB.symm))
  have hH_mono : ∀ A B A' B' : Set X,
      IsClosed A → IsClosed B → IsClosed A' → IsClosed B' →
      A ⊆ A' → B' ⊆ B → H A B ⊆ H A' B' := by
    intro A B A' B' hA hB hA' hB' hAA' hB'B
    exact Set.iUnion_mono fun n =>
      Set.sdiff_subset_sdiff (hG_mono A A' hA hA' hAA' n)
        (closure_mono (hG_mono B' B hB' hB hB'B n))
  -- Expansion operator `T` (from `L-0391`).
  have hpair : ∀ O : Set X, ∀ x ∈ O, Disjoint ({x} : Set X) Oᶜ := fun O x hx =>
    Set.disjoint_singleton_left.mpr fun h => h hx
  let T : Set X → Set X := fun O => ⋃ x ∈ O ∩ X₁, H {x} Oᶜ
  have hTsub : ∀ O : Set X, IsOpen O → T O ⊆ O := by
    intro O hO
    refine Set.iUnion₂_subset fun x hx => ?_
    have hsub : H {x} Oᶜ ⊆ (Oᶜ)ᶜ :=
      subset_closure.trans (hH_cl {x} Oᶜ isClosed_singleton hO.isClosed_compl (hpair O x hx.1))
    rwa [compl_compl] at hsub
  refine ⟨T, fun O hO => ⟨?_, hTsub O hO, ?_, ?_⟩, ?_⟩
  · exact isOpen_biUnion fun x _ => hH_open {x} Oᶜ
  · refine Set.Subset.antisymm (Set.inter_subset_inter_left X₁ (hTsub O hO)) ?_
    intro x hx
    exact ⟨Set.mem_iUnion₂.mpr ⟨x, hx,
      hH_sup {x} Oᶜ isClosed_singleton hO.isClosed_compl (hpair O x hx.1) rfl⟩, hx.2⟩
  · rintro z ⟨hzcl, hzX₁⟩
    by_contra hzO
    have hzMd : Disjoint ({z} : Set X) X₁ := Set.disjoint_singleton_left.mpr hzX₁
    have hzW : z ∈ H {z} X₁ := hH_sup {z} X₁ isClosed_singleton hX₁ hzMd rfl
    have hWopen : IsOpen (H {z} X₁) := hH_open {z} X₁
    have hWT : Disjoint (H {z} X₁) (T O) := by
      refine Set.disjoint_iUnion₂_right.mpr fun x hx => ?_
      refine (hH_disj {z} X₁).mono_right ?_
      exact hH_mono {x} Oᶜ X₁ {z} isClosed_singleton hO.isClosed_compl hX₁ isClosed_singleton
        (Set.singleton_subset_iff.mpr hx.2) (Set.singleton_subset_iff.mpr hzO)
    exact Set.disjoint_left.mp (hWT.closure_right hWopen) hzW hzcl
  · intro O O' hO hO' hOO'
    refine Set.iUnion₂_subset fun x hx => ?_
    have hx' : x ∈ O' ∩ X₁ := ⟨hOO' hx.1, hx.2⟩
    refine Set.Subset.trans ?_ (Set.subset_biUnion_of_mem (u := fun x => H {x} O'ᶜ) hx')
    exact hH_mono {x} Oᶜ {x} O'ᶜ isClosed_singleton hO.isClosed_compl isClosed_singleton
      hO'.isClosed_compl Set.Subset.rfl (Set.compl_subset_compl.mpr hOO')

/-- Ledger `L-0395`. -/
theorem L0395 : L0395.Stmt := by
  intro X _ hM3 hP X₁ M hX₁M hX₁ hM hdense_hyp ℬ hcl hcp
  -- Step 1: work in the open subspace `Y := X₁ᶜ`.
  let Y : Set X := X₁ᶜ
  have hY_open : IsOpen Y := hX₁.isOpen_compl
  have hM3_Y : IsM3 Y := L0395.aux_subspace_M3 Y hM3
  have hP_Y : Aux.L0393.HasPropP Y := L0395.aux_open_hasPropP hY_open hP
  let Mstar : Set Y := Subtype.val ⁻¹' M
  have hMstar_cl : IsClosed Mstar := hM.preimage continuous_subtypeVal
  have hMstar_dense : Dense Mstarᶜ := by
    intro y
    rw [closure_subtype]
    have himg : Subtype.val '' (Mstarᶜ : Set Y) = Mᶜ := by
      ext x
      constructor
      · rintro ⟨z, hz, rfl⟩; exact hz
      · intro hx
        exact ⟨⟨x, fun hx₁ => hx (hX₁M hx₁)⟩, hx, rfl⟩
    rw [himg]
    by_cases hyM : y.val ∈ M
    · exact hdense_hyp ⟨hyM, y.property⟩
    · exact subset_closure hyM
  let ℬstar : Set (Set Y) := (fun B : Set X => (Subtype.val ⁻¹' B : Set Y)) '' ℬ
  have hℬstar_cl : ∀ C ∈ ℬstar, IsClosed C := by
    rintro _ ⟨B, hB, rfl⟩
    exact (hcl B hB).preimage continuous_subtypeVal
  have hℬstar_cp : IsClosurePreserving ℬstar := by
    refine L0395.isCP_of_isClosed_sUnion hℬstar_cl ?_
    intro 𝒜' h𝒜'
    let 𝒜 : Set (Set X) := {B | B ∈ ℬ ∧ (Subtype.val ⁻¹' B : Set Y) ∈ 𝒜'}
    have hunion : ⋃₀ 𝒜' = (Subtype.val ⁻¹' (⋃₀ 𝒜) : Set Y) := by
      ext y
      constructor
      · rintro ⟨A, hA, hy⟩
        obtain ⟨B, hB, rfl⟩ := h𝒜' hA
        exact ⟨B, ⟨hB, hA⟩, hy⟩
      · rintro ⟨B, hB, hy⟩
        exact ⟨_, hB.2, hy⟩
    rw [hunion]
    exact (L0395.isClosed_sUnion_of_isCP hcl hcp (by rintro B ⟨hB, _⟩; exact hB)).preimage
      continuous_subtypeVal
  obtain ⟨𝒲', hW'cl, hW'cp, hW'2, hW'3⟩ :=
    L0394 Y hM3_Y hP_Y Mstar hMstar_cl hMstar_dense ℬstar hℬstar_cl hℬstar_cp
  -- Step 2: take the operator `T` for `X₁` and define `𝒲`.
  obtain ⟨T, hT, hTmono⟩ := L0395.aux_T hM3 hX₁
  have hmem_star : ∀ B ∈ ℬ, (Subtype.val ⁻¹' B : Set Y) ∈ ℬstar := fun B hB => ⟨B, hB, rfl⟩
  let 𝒲 : Set X → Set (Set X) := fun B =>
    {A | ∃ W ∈ 𝒲' (Subtype.val ⁻¹' B),
      Disjoint (Subtype.val '' W) (closure (T Bᶜ)) ∧ A = B ∪ Subtype.val '' W}
  -- Step 3: every subfamily of `⋃ B ∈ ℬ, 𝒲 B` has closed union.
  have hS_closed : ∀ 𝒜' ⊆ ⋃ B ∈ ℬ, 𝒲 B, IsClosed (⋃₀ 𝒜') := by
    intro 𝒜' h𝒜'
    let ℬ' : Set (Set X) :=
      {B | B ∈ ℬ ∧ ∃ W ∈ 𝒲' (Subtype.val ⁻¹' B),
        Disjoint (Subtype.val '' W) (closure (T Bᶜ)) ∧ B ∪ Subtype.val '' W ∈ 𝒜'}
    let 𝒲'' : Set (Set Y) :=
      {W | ∃ B ∈ ℬ, W ∈ 𝒲' (Subtype.val ⁻¹' B) ∧
        Disjoint (Subtype.val '' W) (closure (T Bᶜ)) ∧ B ∪ Subtype.val '' W ∈ 𝒜'}
    let K : Set X := ⋃₀ ℬ'
    let L : Set Y := ⋃₀ 𝒲''
    have hunion : ⋃₀ 𝒜' = K ∪ Subtype.val '' L := by
      ext x
      constructor
      · rintro ⟨A, hA, hx⟩
        obtain ⟨B, hB, W, hW, hdisj, rfl⟩ := Set.mem_iUnion₂.mp (h𝒜' hA)
        rcases hx with hxB | hxW
        · exact Or.inl ⟨B, ⟨hB, W, hW, hdisj, hA⟩, hxB⟩
        · obtain ⟨y, hyW, rfl⟩ := hxW
          exact Or.inr ⟨y, ⟨W, ⟨B, hB, hW, hdisj, hA⟩, hyW⟩, rfl⟩
      · rintro (⟨B, ⟨_, W, _, _, hA⟩, hxB⟩ | ⟨y, ⟨W, ⟨B, _, _, _, hA⟩, hyW⟩, rfl⟩)
        · exact ⟨_, hA, Or.inl hxB⟩
        · exact ⟨_, hA, Or.inr ⟨y, hyW, rfl⟩⟩
    have hK_cl : IsClosed K :=
      L0395.isClosed_sUnion_of_isCP hcl hcp fun B hB => hB.1
    have hL_cl : IsClosed L := by
      refine L0395.isClosed_sUnion_of_isCP ?_ hW'cp ?_
      · intro W hW
        obtain ⟨C, hC, hWC⟩ := Set.mem_iUnion₂.mp hW
        exact hW'cl C hC W hWC
      · rintro W ⟨B, hB, hW, _, _⟩
        exact Set.mem_iUnion₂.mpr ⟨Subtype.val ⁻¹' B, hmem_star B hB, hW⟩
    refine isClosed_of_closure_subset ?_
    rw [hunion, closure_union, hK_cl.closure_eq]
    rintro x (hxK | hxL)
    · exact Or.inl hxK
    · by_cases hxX₁ : x ∈ X₁
      · by_cases hxK' : x ∈ K
        · exact Or.inl hxK'
        · exfalso
          have hxTK : x ∈ T Kᶜ := by
            have heq := (hT Kᶜ hK_cl.isOpen_compl).2.2.1
            have : x ∈ Kᶜ ∩ X₁ := ⟨hxK', hxX₁⟩
            exact (heq ▸ this).1
          have hTK_open : IsOpen (T Kᶜ) := (hT Kᶜ hK_cl.isOpen_compl).1
          rcases mem_closure_iff.mp hxL (T Kᶜ) hTK_open hxTK with ⟨z, hzTK, y, hyL, hyz⟩
          obtain ⟨W, ⟨B, hB, hW, hdisj, hA⟩, hyW⟩ := hyL
          have hBK : B ⊆ K := Set.subset_sUnion_of_mem ⟨hB, W, hW, hdisj, hA⟩
          have hz_TB : z ∈ closure (T Bᶜ) :=
            subset_closure (hTmono Kᶜ Bᶜ hK_cl.isOpen_compl (hcl B hB).isOpen_compl
              (Set.compl_subset_compl.mpr hBK) hzTK)
          exact Set.disjoint_left.mp hdisj ⟨y, hyW, hyz⟩ hz_TB
      · right
        have hycl : (⟨x, hxX₁⟩ : Y) ∈ closure L := closure_subtype.mpr hxL
        have hyL : (⟨x, hxX₁⟩ : Y) ∈ L := hL_cl.closure_eq ▸ hycl
        exact ⟨⟨x, hxX₁⟩, hyL, rfl⟩
  have hW_cl : ∀ B ∈ ℬ, ∀ A ∈ 𝒲 B, IsClosed A := by
    intro B hB A hA
    have hsub : ({A} : Set (Set X)) ⊆ ⋃ B ∈ ℬ, 𝒲 B :=
      Set.singleton_subset_iff.mpr (Set.mem_iUnion₂.mpr ⟨B, hB, hA⟩)
    simpa [Set.sUnion_singleton] using hS_closed {A} hsub
  refine ⟨𝒲, hW_cl, ?_, ?_, ?_⟩
  · -- (i) closure-preserving
    refine L0395.isCP_of_isClosed_sUnion ?_ hS_closed
    intro A hA
    obtain ⟨B, hB, hAB⟩ := Set.mem_iUnion₂.mp hA
    exact hW_cl B hB A hAB
  · -- (ii) inclusion, trace on `X₁`, and regular-closure property on `M \ X₁`
    rintro B hB A hA
    obtain ⟨W, hW, hdisj, rfl⟩ := hA
    have hAcl : IsClosed (B ∪ Subtype.val '' W) := hW_cl B hB _ ⟨W, hW, hdisj, rfl⟩
    obtain ⟨hBW, hint⟩ := hW'2 _ (hmem_star B hB) W hW
    refine ⟨Set.subset_union_left, ?_, ?_⟩
    · ext x
      constructor
      · rintro ⟨hxB | ⟨y, _, rfl⟩, hxX₁⟩
        · exact ⟨hxB, hxX₁⟩
        · exact absurd hxX₁ y.property
      · rintro ⟨hxB, hxX₁⟩
        exact ⟨Or.inl hxB, hxX₁⟩
    · refine Set.Subset.antisymm ?_ ?_
      · exact Set.inter_subset_inter_left _ (closure_minimal interior_subset hAcl)
      · rintro x ⟨hx, hxM, hxX₁⟩
        let y : Y := ⟨x, hxX₁⟩
        have hyW : y ∈ W := by
          rcases hx with hxB | ⟨z, hzW, hzx⟩
          · exact hBW hxB
          · have hzy : z = y := Subtype.ext hzx
            exact hzy ▸ hzW
        have hycl : y ∈ closure (interior W) := (hint.symm.subset ⟨hyW, hxM⟩).1
        have hopen_int : IsOpen (Subtype.val '' interior W) :=
          hY_open.isOpenMap_subtypeVal (interior W) isOpen_interior
        have hsub_int : Subtype.val '' interior W ⊆ interior (B ∪ Subtype.val '' W) :=
          interior_maximal
            ((Set.image_mono interior_subset).trans Set.subset_union_right) hopen_int
        have hxcl_img : x ∈ closure (Subtype.val '' interior W) := closure_subtype.mp hycl
        exact ⟨closure_mono hsub_int hxcl_img, hxM, hxX₁⟩
  · -- (iii) neighborhood property outside `X₁`
    intro B hB O hO hBO
    let O' : Set X := O \ (X₁ ∪ closure (T Bᶜ))
    have hO'_open : IsOpen O' := hO.sdiff (hX₁.union isClosed_closure)
    have hBsub : (Subtype.val ⁻¹' B : Set Y) ⊆ Subtype.val ⁻¹' O' := by
      intro y hyB
      refine ⟨hBO ⟨hyB, y.property⟩, ?_⟩
      rintro (hyX₁ | hycl)
      · exact y.property hyX₁
      · exact (hT Bᶜ (hcl B hB).isOpen_compl).2.2.2 ⟨hycl, y.property⟩ hyB
    obtain ⟨W, hW, hWU⟩ := hW'3 _ (hmem_star B hB) (Subtype.val ⁻¹' O')
      (hO'_open.preimage continuous_subtypeVal) hBsub
    have hW_O' : Subtype.val '' W ⊆ O' := by
      rintro _ ⟨y, hyW, rfl⟩
      exact hWU hyW
    have hdisj : Disjoint (Subtype.val '' W) (closure (T Bᶜ)) := by
      rw [Set.disjoint_left]
      intro x hxW hxcl
      exact (hW_O' hxW).2 (Or.inr hxcl)
    refine ⟨B ∪ Subtype.val '' W, ⟨W, hW, hdisj, rfl⟩, ?_⟩
    rintro x ⟨hxB | hxW, hxX₁⟩
    · exact hBO ⟨hxB, hxX₁⟩
    · exact (hW_O' hxW).1

end Proj
